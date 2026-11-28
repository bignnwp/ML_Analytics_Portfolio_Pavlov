[English](README.md) | [Русский](README.ru.md)

# Портфолио Data Science и Machine Learning

**Сергей Павлов | Data Science · Machine Learning · ML Engineering**

Разрабатываю прикладные проекты в области анализа данных и машинного обучения: от исследовательского анализа и статистических проверок до предиктивного моделирования, NLP, компьютерного зрения, прогнозирования временных рядов и создания ML-сервисов.

[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-ML-F7931E?logo=scikitlearn&logoColor=white)](https://scikit-learn.org/)
[![YOLOv8](https://img.shields.io/badge/Computer_Vision-YOLOv8-00FFFF)](https://github.com/ultralytics/ultralytics)
[![FastAPI](https://img.shields.io/badge/API-FastAPI-009688?logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com/)
[![Power BI](https://img.shields.io/badge/BI-Power_BI-F2C811?logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)

---

## Навигация

- [Технические навыки](#технические-навыки)
- [Избранные проекты](#избранные-проекты)
- [Все проекты](#все-проекты)
- [Структура репозитория](#структура-репозитория)
- [Как изучить и запустить проекты](#как-изучить-и-запустить-проекты)
- [Воспроизводимость](#воспроизводимость)
- [Контакты](#контакты)

## Технические навыки

| Направление | Инструменты и методы |
|---|---|
| Programming and data | Python, Pandas, NumPy, SciPy, SQL, PostgreSQL, dbt |
| Machine Learning | scikit-learn, XGBoost, LightGBM, CatBoost, imbalanced-learn |
| Интерпретация моделей | SHAP, важность признаков, classification report |
| Статистика | t-тест Уэлча, χ²-тест, размеры эффекта, поправка на множественные сравнения |
| Временные ряды | statsmodels, StatsForecast, лаговые и скользящие признаки, временная валидация |
| Компьютерное зрение | YOLOv8, OpenCV, ByteTrack |
| NLP | TF-IDF, символьные n-граммы, LinearSVC |
| Визуализация и BI | Matplotlib, Seaborn, Plotly, Power BI |
| Analytics Engineering | SQL, PostgreSQL, dbt Core, аналитические витрины, тесты качества данных |
| ML Engineering / MLOps | FastAPI, Docker, Kubernetes, GitHub Actions, Evidently, Prometheus, Pytest |
| Инструменты | Git, Jupyter, Google Colab |

## Избранные проекты

### 1. Прогнозирование оттока клиентов банка

**Направление:** классическое машинное обучение  
**Инструменты:** Python, Pandas, scikit-learn, XGBoost, SMOTE, SHAP

- Проведён исследовательский анализ клиентских данных и подготовка признаков для классификации.
- Сравнивались Logistic Regression, Random Forest, XGBoost и Decision Tree.
- Для работы с дисбалансом классов применялся SMOTE, для интерпретации прогнозов — SHAP.
- В README проекта указано значение **Recall = 0.85** для Decision Tree + SMOTE.

Проект: [`projects/01_bank_churn/`](projects/01_bank_churn/) · [Google Colab](https://colab.research.google.com/drive/1p40UtKlxW2FZkX7xY11Acabu92LQJ6VH)

### 2. Анализ продаж супермаркета и проверка гипотез

**Направление:** аналитика данных · статистика · Business Intelligence  
**Инструменты:** Python, Pandas, SciPy, Power BI

- Создан дашборд Power BI для анализа продаж, филиалов, клиентских сегментов и способов оплаты.
- Использовались t-тест Уэлча, Cohen's d, χ²-тест, V Крамера и поправка Holm.
- После поправки Holm ни одна из проверяемых гипотез не достигла статистической значимости при **α = 0.05**.
- Наблюдаемая разница среднего чека между Member и Normal составила около 3%; доверительный интервал включает ноль.

Проект: [`projects/04_supermarket_analysis/`](projects/04_supermarket_analysis/) · [Ноутбук](projects/04_supermarket_analysis/notebooks/supermarket_hypothesis_testing.ipynb) · [Файл Power BI](projects/04_supermarket_analysis/powerbi/supermarket_sales_dashboard.pbix)

### 3. Трекинг автомобилей и анализ транспортного потока

**Направление:** компьютерное зрение  
**Инструменты:** Python, YOLOv8, ByteTrack, OpenCV, NumPy

- Реализован трекинг нескольких объектов с сохранением постоянных ID.
- Добавлен подсчёт автомобилей при пересечении виртуальной линии.
- Предусмотрены визуализация траекторий и построение тепловой карты плотности движения.
- Логика обработки разделена на отдельные классы для объектов, транспортной аналитики, генерации тепловой карты и обработки видео.

Проект: [`projects/06_vehicle_tracking/`](projects/06_vehicle_tracking/) · [Google Colab](https://colab.research.google.com/drive/1RSpXRFbK59RMsZOWblsOnoqfbBILgCQP) · [Входное видео](https://disk.yandex.ru/i/hjHdsy6pXZMcYA)

### 4. Production-сервис для прогнозирования оттока клиентов

**Направление:** ML Engineering / MLOps  
**Инструменты:** Python, scikit-learn, FastAPI, Docker, Kubernetes, GitHub Actions, Evidently, Prometheus, Pytest

- Модель прогнозирования оттока клиентов банка оформлена в виде сопровождаемого Python-сервиса: обучение отделено от инференса, прогнозы доступны через REST API на FastAPI.
- Добавлены автоматизированные тесты, проверки качества кода и CI на GitHub Actions; подготовлены конфигурации развёртывания в Docker и Kubernetes.
- Реализован контур мониторинга с Evidently для обнаружения Data Drift и анализа изменений распределений признаков и целевой переменной.
- Добавлена оценка Fairness по атрибуту `sex`, а метрика F1 экспортируется в Prometheus; для мониторинга настроены правила алертов.
- Дополнительно реализовано отдельное практическое упражнение на датасете German Credit (`credit-g`): симулируется сдвиг возраста на +5 лет и изменение распределения целевых классов. Этот эксперимент демонстрирует компоненты мониторинга и не подменяет датасет и модель основного сервиса прогнозирования банковского оттока.

[Открыть production-репозиторий](https://github.com/bignnwp/churn_ml_production) · Описание: [`projects/05_churn_production/`](projects/05_churn_production/) · [Презентация Evidently](projects/05_churn_production/docs/Evidently_AI_Deep_Dive.pptx)

### 5. Прогнозирование среднесуточной температуры в Дели

**Направление:** прогнозирование временных рядов  
**Инструменты:** Python, statsmodels, StatsForecast, scikit-learn, XGBoost, LightGBM

- Исследованы тренд, сезонность, стационарность и автокорреляция с помощью декомпозиции, ADF, ACF и PACF.
- Статистические методы прогнозирования сравнивались с ML-моделями на основе лаговых, скользящих и календарных признаков.
- В README проекта для Random Forest на тестовом горизонте 30 дней указаны **MAE = 1.241** и **RMSE = 1.636**.

Проект: [`projects/09_delhi_temperature/`](projects/09_delhi_temperature/) · [Google Colab](https://colab.research.google.com/drive/1xYQmNzH5UFD2ZAxfF8VdweLd3cStbBzO)

### 6. Определение авторства текстов

**Направление:** обработка естественного языка (NLP)  
**Инструменты:** Python, TF-IDF, символьные n-граммы, scikit-learn, LinearSVC

- Создан эксперимент по классификации текстов на шесть классов по стилистическим признакам.
- Исходные тексты разбивались на непересекающиеся фрагменты; сравнивались LinearSVC, Logistic Regression и Random Forest.
- В README проекта для LinearSVC указаны **Accuracy = 94.91%** и **Macro F1 = 94.60%**.

Проект: [`projects/07_authorship_attribution/`](projects/07_authorship_attribution/) · [Google Colab](https://colab.research.google.com/drive/1I6CeNTaHwFCc4JJNfxrU_KRRlbilzE-1)


### 6. HR Analytics SQL Project

**Направление:** Data Analytics · SQL Engineering  
**Инструменты:** PostgreSQL, оконные функции, массивы, CTE, представления

- Спроектирована реалистичная HR-схема с историей окладов, проектами, грейдами и оргструктурой.
- Реализованы продакшен-стиль запросы по вакансиям, точным повышениям на 25%, текущему окладу и загрузке проектов.
- Создано переиспользуемое представление `employee_info`, которое корректно берёт текущий оклад из истории и учитывает руководителей проектов.
- Добавлена дополнительная аналитика: траектории зарплат, нагрузка руководителей, распределение по грейдам и стоимость проекта на человека.

Проект: [`projects/10_hr_analytics_sql/`](projects/10_hr_analytics_sql/)

### 7. Antifraud AI — обнаружение подозрительных транзакций с XAI и LLM

**Направление:** Applied ML · Explainable AI · ML Engineering  
**Инструменты:** Python, scikit-learn, ExtraTrees, TreeSHAP, FastAPI, Pydantic, Prometheus, Pytest

- Разработан учебный API-сервис оценки риска транзакций на синтетических данных.
- Реализованы ExtraTrees v4, TreeSHAP-объяснения и необязательный LLM-слой с локальным fallback.
- Описана архитектура ассистента аналитика по ReAct на основе вебинара №14; автономный агент пока не реализован.
- На тестовой выборке получены PR-AUC = **0.237** и ROC-AUC = **0.697**; результаты не переносятся на реальные банковские данные.

Проект: [`projects/11_antifraud_ai/`](projects/11_antifraud_ai/) · [README проекта](projects/11_antifraud_ai/README.ru.md)

### 8. Retail Analytics Marts — аналитическое хранилище и BI для розничной торговли

**Направление:** Analytics Engineering · Data Engineering · Business Intelligence  
**Инструменты:** PostgreSQL 16, dbt Core 1.11, Docker Compose, Python, SQL, Power BI, DAX

- Построен сквозной аналитический конвейер со слоями raw → staging → core → marts.
- Разработаны 13 dbt-моделей: факты, измерения и четыре бизнес-витрины — ежедневные продажи, Customer 360, эффективность товаров и месячные показатели магазинов.
- Добавлено 60 dbt-тестов; итоговая сборка завершилась результатом **73 PASS, 0 WARN, 0 ERROR**.
- Выполнена построчная сверка финансовых показателей и проверка модели Power BI и взаимодействия фильтров между измерениями и витринами.
- Подготовлены интерактивный отчёт Power BI и документация dbt с графом зависимостей моделей.

Проект: [`projects/12_retail_analytics_marts/`](projects/12_retail_analytics_marts/) · [README проекта](projects/12_retail_analytics_marts/README.md)

## Все проекты

В репозитории собраны 12 учебных и прикладных проектов.

| № | Проект | Направление | Код / описание |
|---:|---|---|---|
| 01 | Прогнозирование оттока клиентов банка | Классификация, SMOTE, SHAP | [Проект](projects/01_bank_churn/) · [Colab](https://colab.research.google.com/drive/1p40UtKlxW2FZkX7xY11Acabu92LQJ6VH) |
| 02 | Анализ цен на квартиры в Москве | Очистка данных, EDA, цена за м² | [Проект](projects/02_moscow_flats/) · [Colab](https://colab.research.google.com/drive/1XDvNfTG9iemcfQMTIgv5-kosJW-uY8n_?usp=sharing) |
| 03 | Прогнозирование сердечно-сосудистых заболеваний | Классификация, оценка моделей, SHAP | [Проект](projects/03_heart_disease/) · [Colab](https://colab.research.google.com/drive/1BK5wZVz1gSiwCjOp_dZ-dzG_UmwDS47D) |
| 04 | Анализ продаж супермаркета | Power BI, проверка гипотез, размеры эффекта | [Проект](projects/04_supermarket_analysis/) |
| 05 | Production-сервис прогнозирования оттока | FastAPI, Docker, Kubernetes, CI, Evidently, Prometheus | [Проект](projects/05_churn_production/) · [Репозиторий](https://github.com/bignnwp/churn_ml_production) · [Презентация](projects/05_churn_production/docs/Evidently_AI_Deep_Dive.pptx) |
| 06 | Трекинг автомобилей | YOLOv8, ByteTrack, OpenCV | [Проект](projects/06_vehicle_tracking/) · [Colab](https://colab.research.google.com/drive/1RSpXRFbK59RMsZOWblsOnoqfbBILgCQP) |
| 07 | Определение авторства текстов | NLP, TF-IDF, символьные n-граммы | [Проект](projects/07_authorship_attribution/) · [Colab](https://colab.research.google.com/drive/1I6CeNTaHwFCc4JJNfxrU_KRRlbilzE-1) |
| 08 | Прогнозирование направления цены | OHLCV, бинарная классификация, time-series CV | [Проект](projects/08_price_direction/) · [Colab](https://colab.research.google.com/drive/1DsQn-OnVZa8gE4AQB_5nznn45KgdhXxO) |
| 09 | Прогнозирование температуры в Дели | Временные ряды, статистические и ML-модели | [Проект](projects/09_delhi_temperature/) · [Colab](https://colab.research.google.com/drive/1xYQmNzH5UFD2ZAxfF8VdweLd3cStbBzO) |
| 10 | HR Analytics SQL | PostgreSQL, оконные функции, представления, история окладов | [Проект](projects/10_hr_analytics_sql/) |
| 11 | Antifraud AI | ExtraTrees, TreeSHAP, FastAPI, LLM | [Проект](projects/11_antifraud_ai/) |
| 12 | Retail Analytics Marts | PostgreSQL, dbt, Docker, Power BI, тесты качества данных | [Проект](projects/12_retail_analytics_marts/) |

### Дополнительные результаты

**Прогнозирование направления цены** сравнивает модели с простыми baseline и использует хронологическую валидацию. В README проекта для лучшей модели Random Forest указаны тестовые значения **Accuracy = 0.518**, **F1 = 0.522** и **ROC-AUC = 0.515**. Вывод намеренно сдержанный: измеренный предсказательный сигнал слабый, а эксперимент не позиционируется как торговая стратегия.

**Анализ цен на квартиры в Москве** включает очистку данных, удаление дубликатов, подготовку признаков, анализ цены за квадратный метр и визуальное исследование данных.

**Прогнозирование сердечно-сосудистых заболеваний** сравнивает Logistic Regression, Random Forest и Gradient Boosting, оценивает несколько классификационных метрик и использует SHAP для интерпретации. Это учебный ML-проект, а не медицинский диагностический инструмент.

## Структура репозитория

```text
.
├── README.md
├── README.ru.md
├── LICENSE
├── .gitignore
├── requirements.txt
└── projects/
    ├── 01_bank_churn/
    ├── 02_moscow_flats/
    ├── 03_heart_disease/
    ├── 04_supermarket_analysis/
    ├── 05_churn_production/
    │   └── docs/Evidently_AI_Deep_Dive.pptx
    ├── 06_vehicle_tracking/
    ├── 07_authorship_attribution/
    ├── 08_price_direction/
    ├── 09_delhi_temperature/
    ├── 10_hr_analytics_sql/
    ├── 11_antifraud_ai/
    └── 12_retail_analytics_marts/
```

## Как изучить и запустить проекты

1. Откройте папку проекта, чтобы прочитать README и посмотреть доступные данные и материалы.
2. Для экспериментов, размещённых в Google Colab, используйте ссылку в описании соответствующего проекта.
3. Для анализа супермаркета откройте ноутбук `projects/04_supermarket_analysis/notebooks/`.
4. Чтобы посмотреть дашборд, откройте `supermarket_sales_dashboard.pbix` в Power BI Desktop.
5. Для production-сервиса следуйте инструкции по запуску в [отдельном репозитории](https://github.com/bignnwp/churn_ml_production).

Корневой `requirements.txt` содержит общий набор Python-зависимостей портфолио. Для отдельных проектов может потребоваться дополнительная настройка — перед запуском изучите README конкретного проекта. Доступность датасетов и условия их использования определяются исходными источниками данных.

## Воспроизводимость

Портфолио устроено так, чтобы эксперименты можно было изучить и, по возможности, перезапустить с минимальными усилиями. Текущее состояние:

| Компонент | Статус | Комментарий |
|---|---|---|
| Общие зависимости | Есть | Корневой `requirements.txt` покрывает базовый Python-стек |
| Локальные датасеты | Частично | CSV / XLSX-файлы лежат в `projects/*/data/` для большинства проектов |
| Ноутбуки | Смешанный | Один ноутбук хранится в репозитории (`04_supermarket_analysis`); остальные эксперименты размещены в Google Colab и указаны в README проектов |
| Production-сервис | Полностью воспроизводим | Отдельный репозиторий с Poetry, Docker, Pytest, CI и явной инструкцией по запуску |
| Случайные зерна / протокол валидации | Описаны в проектах | См. README каждого проекта: способ разбиения, метрики, использование seed |

### Как воспроизвести эксперимент

1. **Клонируйте репозиторий** и установите общие зависимости:
   ```bash
   git clone https://github.com/bignnwp/ML_Analytics_Portfolio_Pavlov.git
   cd ML_Analytics_Portfolio_Pavlov
   python -m venv .venv
   source .venv/bin/activate   # Windows: .venv\Scripts\activate
   pip install -r requirements.txt
   ```
2. **Откройте папку проекта** и прочитайте README: расположение данных, определения метрик, дополнительные пакеты.
3. **Для проектов в Colab**: откройте ссылку на ноутбук, при необходимости загрузите локальные файлы из `projects/<name>/data/` и выполните ячейки по порядку.
4. **Для анализа супермаркета**: запустите ноутбук в `projects/04_supermarket_analysis/notebooks/` на CSV из папки `data/` того же проекта.
5. **Для production-сервиса оттока**: следуйте инструкции в отдельном репозитории (Poetry / Docker / Pytest).

### Известные ограничения

- Большинство модельных ноутбуков сейчас находятся в Google Colab, а не в этом репозитории. Ссылки на Colab могут требовать аккаунт Google и со временем меняться.
- Случайные зерна и полные пространства гиперпараметров описаны внутри ноутбуков; единый конфигурационный файл пока не вынесен.
- Результаты компьютерного зрения (обработанное видео, тепловые карты) описаны в README проекта, но не включены в архив из-за размера.
- Лицензии датасетов определяются исходными источниками; распространение данных за пределами портфолио может потребовать дополнительной проверки.

В планах — перенести ключевые ноутбуки в репозиторий и добавить зафиксированные файлы окружения (`environment.yml` / lock-файлы).

## Контакты

- **Email:** [spavlov117@gmail.com](mailto:spavlov117@gmail.com)
- **GitHub:** [bignnwp](https://github.com/bignnwp)
- **Резюме:** [Открыть CV](https://disk.yandex.ru/i/qeSncQ0nCpalLA)

---

*Это портфолио объединяет учебные и инженерные проекты. Метрики приведены по документации соответствующих проектов; для понимания протокола валидации, предположений и ограничений обращайтесь к README каждого проекта.*
