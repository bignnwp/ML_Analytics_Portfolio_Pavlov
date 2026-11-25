# Итоговая сдача: Antifraud AI

## 1. Кейс и постановка задачи
Сервис получает структурированные признаки банковской транзакции, рассчитывает модельный risk score, маршрутизирует операцию на одобрение или ручную проверку и возвращает локальное объяснение факторов. Пользователь — аналитик антифрод-подразделения. Вход: сумма, время, канал, страна, агрегаты истории операций и характеристики устройства. Выход: score, decision, версия модели и top SHAP factors.

Цель учебного прототипа — продемонстрировать сквозной жизненный цикл ML-сервиса. Он не подключён к платёжному процессингу, не блокирует реальные операции и не предназначен для финансовых решений.

## 2. Реализованные компоненты
- FastAPI: `POST /v1/score`, `GET /health`, `GET /v1/model-info`, `GET /metrics`, Swagger `/docs`.
- ExtraTrees v4: артефакт `extratrees-v4-artifact.zip`; preprocessing, engineered features, scaling и TreeSHAP.
- XAI: аддитивные вклады TreeSHAP в единицах вероятности класса; base value + вклады реконструируют score с численной погрешностью.
- LLM: опциональный текст по allowlist подтверждённых факторов; при выключении, отсутствии ключа, сетевой ошибке или неверном JSON — локальный fallback.
- Наблюдаемость: Prometheus counter/histogram, JSON-логи без transaction_id/user_id и сырых входных данных.
- Контейнеризация: Dockerfile и docker-compose; CI workflows и pytest.

## 3. Модель и эксперименты
Финальный кандидат — `ExtraTreesClassifier(n_estimators=200, max_depth=4, min_samples_leaf=6, random_state=42)`. Модель обучена на синтетическом v3: 7 000 размеченных строк, временное разбиение 5 000/1 000/1 000. 32 конфигурации (16 семейств × base/engineered) сравнивались по validation PR-AUC; бюджет поиска различался, поэтому это screening, а не исчерпывающая оптимизация.

| Показатель | Validation | Test |
|---|---:|---:|
| PR-AUC | 0.342852 | 0.237103 |
| ROC-AUC | 0.803479 | 0.697491 |
| Размер выборки | 1 000 | 1 000 |

Порог ручной проверки `0.0492474` выбран на validation при FPR ≤ 10% (validation FPR 7.61%, recall 53.66%). Это учебный operating point, а не банковский порог. Test не использовался для выбора модели/порога.

## 4. Архитектура и поток
```mermaid
flowchart LR
 A["Клиент / HTML UI / Swagger"] --> B["FastAPI + Pydantic"]
 B --> C["Проверка схемы и инвариантов"]
 C --> D["Feature engineering + preprocessing"]
 D --> E["ExtraTrees v4"]
 E --> F["TreeSHAP: локальные факторы"]
 F --> G["LLM (опционально, только факторы)"]
 G --> H["Score + approve/review + объяснение"]
 B --> I["Prometheus / JSON logs"]
```
Режим обработки — синхронный request/response: аналитик отправляет одну операцию и сразу получает ответ. Высоконагруженная промышленная система может дополнить API очередью событий и асинхронным аудитом.

## 5. API-контракт
`POST /v1/score`. Запрос включает `transaction_id`, `user_id`, `amount > 0`, timezone-aware `timestamp`, агрегаты истории, `device_age_days`, `is_new_device`, `is_night_tx`, `channel`, `country`. В artifact-mode обязательны `avg_amount_30d`, `is_new_device`, `is_night_tx`. API проверяет derived features относительно timestamp/device age и инварианты счётчиков.

Пример:
```json
{
 "transaction_id":"demo-001","user_id":"demo-user","amount":45000,
 "timestamp":"2026-11-21T22:00:00Z","avg_amount_30d":5000,
 "tx_count_24h":8,"tx_count_7d":15,"distinct_merchants_7d":5,
 "distinct_countries_30d":2,"device_age_days":2,"is_new_device":1,
 "is_night_tx":0,"channel":"mobile","country":"RU"
}
```
Ответ содержит `risk_score`, `decision` (`approve`/`review`), `model_version`, `top_factors`, `shap_base_value`, `shap_all_factors`, `explanation_method`, `demo_only`. Некорректная схема или противоречивые признаки — 422; отсутствие артефакта в обязательном режиме — 503.

## 6. Данные и валидация
Данные v3 синтетические; 321 fraud из 7 000 (4.59%). Проверяются обязательные поля, пропуски, дубликаты, диапазоны, бинарные поля, час/день недели относительно timestamp и согласованность счётчиков истории. Отдельный намеренно проблемный CSV для практики В06 — другой набор данных: pandas-аудит обнаружил 1 124 строки (22.48%) с хотя бы одним из двух семантических противоречий. Эти строки не относятся к v3 и не использовались для обучения. Great Expectations в текущем окружении не подтверждён.

## 7. Тестирование
Покрыты контракт API, артефакт и метаданные, повторяемость скоринга с допуском float, аддитивность TreeSHAP, LLM allowlist/fallback, observability и drift helper. Запуск:
```bash
python -m pip install -r requirements.txt
PYTHONPATH=src pytest -q
```
Результат повторного прогона фиксируется в `docs/TEST_RESULTS.md`. Тесты с отсутствующими локальными CSV могут быть skipped; skip не считается pass.

## 8. Деплой и запуск
```bash
python -m pip install -r requirements.txt
mkdir -p /tmp/antifraud-v4
python - <<'PY'
import zipfile
with zipfile.ZipFile("extratrees-v4-artifact.zip") as z: z.extractall("/tmp/antifraud-v4")
PY
export PYTHONPATH=src
export ANTIFRAUD_MODEL_DIR=/tmp/antifraud-v4/extratrees-v4
export ANTIFRAUD_MODEL_KIND=extratrees_v4
export ANTIFRAUD_REQUIRE_ARTIFACT=1
uvicorn antifraud.app:app --host 0.0.0.0 --port 8000
```
Проверить `/health`, `/v1/model-info`, `/docs`, `/metrics`. Dockerfile описывает контейнерный маршрут; production/cloud deployment не заявляется.

## 9. Мониторинг
Технические метрики: requests, доля 5xx, latency histogram, health. Метрики данных/модели: нарушения схемы, missingness, PSI/KS по числовым признакам, PR-AUC/Recall/FPR после поступления подтверждённых меток. Условие алерта: PSI > 0.20 — расследование; HTTP 5xx > 1% за 10 минут — остановить rollout и проверить сервис. PSI/KS сигнализируют о data drift, но не доказывают concept drift. Автоматические retraining и rollback не реализованы.

## 10. Использование ИИ-ассистентов
ИИ применялся для черновиков документации, шаблонов тестов и обсуждения архитектуры. Материалы сверялись с кодом, API и тестами. В ходе доработки обнаружены устаревшие ожидания тестов по LLM-ответу и точному сравнению float; тесты приведены к действующему контракту и машинной точности. Ответственность за итоговую проверку лежит на авторе проекта.

## 11. Ограничения и развитие
- Синтетические данные не отражают реальную структуру банковского фрода.
- Risk score не калиброван как вероятность; порог — учебная маршрутизация.
- SHAP объясняет вклад в прогноз, но не причинность и не факт мошенничества.
- LLM может ошибаться; она не управляет score/decision, получает только подтверждённые факторы.
- Перед реальным применением нужны privacy review, контроль доступа, аудит fairness, независимый временной holdout и human-in-the-loop.
- Следующий шаг: версионированное обучение, MLflow tracking, абляция device features и калибровка на подтверждённых данных.

## 12. Роли
Перед сдачей проверьте, что авторство и описание личного вклада в отчёте и презентации соответствуют фактически выполненной работе. Не указывайте вымышленные имена или вклад.
