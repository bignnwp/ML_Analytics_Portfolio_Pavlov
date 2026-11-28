# RetailFlow — аналитические витрины розничной сети

**Analytics Engineering / BI portfolio project** на PostgreSQL, dbt Core, Docker Compose, Python и Power BI. На синтетических данных розничной сети реализован путь от CSV-источника до проверенных аналитических витрин и интерактивного BI-отчёта.

> Все данные синтетические. Реальные персональные и коммерческие данные не используются.

## Результат

- 22 968 строк продаж, 8 000 заказов, 1 199 клиентов, 120 товаров и 8 магазинов.
- Архитектура слоёв `raw → staging → core → marts`.
- 13 dbt-моделей: 1 staging-модель, 8 моделей core и 4 бизнес-витрины.
- 60 dbt-тестов качества и согласованности данных.
- Последняя проверенная полная сборка: **73 PASS, 0 WARN, 0 ERROR**.
- Power BI-файл `powerbi/Data-Mart-1.pbix` с двумя страницами: «Обзор» и «Продажи».

## Архитектура

```mermaid
flowchart LR
    A[Синтетический CSV] --> B[Python loader]
    B --> C[(PostgreSQL raw)]
    C --> D[dbt staging]
    D --> E[dbt core: факт и измерения]
    E --> F[dbt marts]
    F --> G[Power BI]
```

Основной факт `core.fct_sales` имеет зерно **одна строка на товарную позицию заказа**. Он связан с измерениями даты, клиента, товара, магазина и способа оплаты. Отдельные измерения месяца и категории поддерживают соответствующие витрины.

## Технологии

| Технология | Назначение | Проверенная версия |
|---|---|---:|
| Python | Генерация данных и загрузка CSV | 3.12.0 |
| PostgreSQL | Хранилище | 16.16 |
| Docker Compose | Локальная инфраструктура PostgreSQL | Docker Compose v2 |
| dbt Core | SQL-трансформации, тесты и документация | 1.11.17 |
| dbt-postgres | Адаптер PostgreSQL для dbt | 1.11.0 |
| Power BI Desktop | Семантическая модель и отчёт | PBIX включён |
| GitHub Actions | CI-проверки | Workflow в `.github/workflows/` |

## Структура

```text
12_retail_analytics_marts/
├── analysis/                 # аналитические SQL-запросы
├── data/raw/                 # синтетический исходный CSV
├── docs/                     # архитектура, бизнес-кейс, словари
├── infra/postgres/init/      # инициализация raw-слоя
├── macros/                   # настройки dbt-схем
├── models/
│   ├── staging/              # подготовка источника
│   ├── core/                 # факт и измерения
│   └── marts/                # четыре аналитические витрины
├── powerbi/
│   ├── Data-Mart-1.pbix       # редактируемый Power BI-отчёт
│   ├── exports/              # CSV-экспорты факта, измерений и витрин
│   ├── measures.dax          # числовые и отображаемые DAX-меры
│   └── theme.json             # тема Power BI
├── profiles/profiles.yml     # локальный demo-профиль dbt
├── scripts/                  # генерация и загрузка данных
├── tests/                    # пользовательские SQL-тесты
├── docker-compose.yml
├── dbt_project.yml
├── requirements.txt
└── README.md
```

## Аналитические витрины

| Витрина | Зерно | Назначение |
|---|---|---|
| `marts.mart_sales_daily` | День × магазин × категория | Динамика и структура продаж |
| `marts.mart_customer_360` | Клиент | Давность, частота и ценность покупок |
| `marts.mart_product_performance` | Товар | Выручка, прибыль, скидки и позиции внутри категории |
| `marts.mart_store_monthly` | Месяц × магазин | Сравнение магазинов во времени |

Подробные описания: [`docs/architecture.md`](docs/architecture.md), [`docs/data_dictionary.md`](docs/data_dictionary.md), [`docs/metrics_dictionary.md`](docs/metrics_dictionary.md).

## Финансовая сверка

Все суммы рассчитаны на уровне строк факта и сверены с четырьмя витринами.

| Показатель | Контрольное значение |
|---|---:|
| Валовые продажи | 9 619 917,80 ₽ |
| Скидки | 353 829,04 ₽ |
| Чистая выручка | 9 266 088,76 ₽ |
| Себестоимость | 6 239 047,36 ₽ |
| Валовая прибыль | 3 027 041,40 ₽ |
| Валовая маржа | 32,67% |
| Средний чек | 1 158,26 ₽ |

Проверка `net_sales = gross_sales − discount_amount` дала **0 расхождений** по 22 968 строкам. Проверка `gross_profit = net_sales − cost_amount` также дала 0 расхождений. Итоговые суммы `net_sales` и `gross_profit` каждой из четырёх витрин совпадают с фактом.

## Запуск локально

Требуются Docker Desktop с Docker Compose, Python 3.12+ и доступ к интернету для установки пакетов.

### 1. Настроить локальное окружение и запустить PostgreSQL

Windows PowerShell:

```powershell
Copy-Item .env.example .env
 docker compose up -d --wait
```

При необходимости измените локальные значения в `.env`. Не публикуйте `.env` и реальные пароли.

### 2. Создать виртуальное окружение и установить зависимости

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

### 3. Подготовить raw-слой и загрузить данные

```powershell
python scripts/init_db.py
python scripts/generate_data.py
python scripts/load_data.py
```

Генератор поддерживает изменение количества заказов и seed, например:

```powershell
python scripts/generate_data.py --orders 12000 --seed 42
```

### 4. Проверить подключение, собрать модели и выполнить тесты

```powershell
dbt debug --project-dir . --profiles-dir profiles
dbt build --project-dir . --profiles-dir profiles
```

Для dbt Docs:

```powershell
dbt docs generate --project-dir . --profiles-dir profiles
dbt docs serve --project-dir . --profiles-dir profiles
```

### 5. Остановить PostgreSQL

```powershell
docker compose down
```

Команда `docker compose down -v` дополнительно удаляет том с данными PostgreSQL; используйте её только при намеренном сбросе базы.

## Power BI

В `powerbi/Data-Mart-1.pbix` находится редактируемый отчёт с двумя страницами — «Обзор» и «Продажи». В `powerbi/exports/` лежат CSV-источники. После распаковки архива на другом компьютере может потребоваться переназначить пути CSV в Power Query на локальную папку `powerbi/exports` и выполнить обновление.

Подробности модели, связей, мер и контрольных значений: [`powerbi/README.md`](powerbi/README.md). Числовые меры и дополнительные меры форматирования: [`powerbi/measures.dax`](powerbi/measures.dax).

## CI и качество данных

Workflow `.github/workflows/quality.yml` поднимает PostgreSQL, создаёт исходные данные и запускает dbt build. В dbt-тестах проверяются ключи, обязательные поля, допустимые значения скидок и количеств, ссылочная целостность, финансовая сверка и зерно агрегированных витрин.

## Бизнес-вопросы

Примеры SQL-запросов находятся в [`analysis/business_questions.sql`](analysis/business_questions.sql). Бизнес-кейс и тезисы для обсуждения проекта на интервью:

- [`docs/business_case.md`](docs/business_case.md)
- [`docs/portfolio_talking_points.md`](docs/portfolio_talking_points.md)

## Идеи дальнейшего развития

- инкрементальная загрузка и контроль watermark;
- SCD Type 2 для истории атрибутов клиентов и товаров;
- расписание ELT через Airflow;
- витрина складских остатков и оборачиваемости.

Эти пункты — возможные расширения, а не заявленные функции текущей версии.
