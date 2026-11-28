# Архитектура данных

## Поток данных

```mermaid
flowchart LR
    A[Синтетическая выгрузка CSV] --> B[Python loader]
    B --> C[(PostgreSQL: raw)]
    C --> D[dbt staging]
    D --> E[dbt core: dimensions + fact]
    E --> F1[mart_sales_daily]
    E --> F2[mart_customer_360]
    E --> F3[mart_product_performance]
    E --> F4[mart_store_monthly]
    F1 --> G[BI / аналитические запросы]
    F2 --> G
    F3 --> G
    F4 --> G
```


## Теоретическая основа Data Mart

Витрина данных (Data Mart) — это тематически ограниченный, очищенный и структурированный набор данных для конкретной бизнес-задачи или группы пользователей. В отличие от корпоративного DWH, которое интегрирует данные всей организации, витрина ориентирована на предметную область: например, продажи, клиентов, ассортимент или работу магазинов. Она располагается между источниками/централизованным хранилищем и BI-инструментами и предоставляет подготовленные показатели, классификаторы и признаки для аналитики.

По способу формирования выделяют зависимые витрины (на основе централизованного DWH), независимые (напрямую из операционных, внешних источников или файлов) и гибридные (из центральных и локальных источников). В RetailFlow поток `raw → staging → core → marts` означает, что витрины формируются из единого слоя `core`, а не напрямую из CSV. Поэтому проект следует описывать как реализацию зависимого от центрального аналитического слоя паттерна внутри учебного хранилища; отдельного корпоративного DWH в проекте нет.

В `core` используется схема «звезда»: одна центральная таблица фактов `fct_sales` связана с пятью измерениями. Схема «снежинка» отличалась бы дополнительной нормализацией измерений в связанные справочники. Таблицы `marts` — это плоские тематические выходы с заранее определённым зерном, а не самостоятельные «звёзды» или «снежинки».

Назначение витрин: `mart_sales_daily` — ежедневная аналитика продаж; `mart_customer_360` — клиентские признаки и snapshot; `mart_product_performance` — эффективность ассортимента; `mart_store_monthly` — сравнение магазинов по месяцам. Такое разделение поддерживает единые правила расчёта и повторное использование данных в BI и SQL-аналитике.

Теоретические материалы: [Beeline Big Data](https://bigdata.beeline.ru/blog/articles/data-mart-vitryna-dannyh), [DecoSystems](https://www.decosystems.ru/data-mart/), [IBS Analytics](https://ibs-analytics.ru/glosarii/vitrina-dannykh/), [Yandex Cloud](https://yandex.cloud/ru/docs/glossary/datamart), [Kokoc](https://kokoc.com/blog/data-mart/).

## Слои

| Слой | Схема | Назначение | Реализация |
|---|---|---|---|
| Raw | `raw` | Исходная выгрузка без бизнес-агрегаций | PostgreSQL table |
| Staging | `staging` | Типизация, очистка пробелов и базовые расчёты | dbt views |
| Core | `core` | Звезда: факт продаж и измерения | dbt tables |
| Marts | `marts` | Бизнес-ориентированные агрегаты | dbt tables |

## Зерно факта

`core.fct_sales` содержит одну запись на одну товарную позицию заказа (`order_line_id`). Поэтому выручка, скидка, себестоимость и валовая прибыль рассчитываются на уровне строки и затем агрегируются в витринах. Количество заказов считается через `count(distinct order_id)`, а не через количество строк факта.

## Модель «звезда»

```mermaid
erDiagram
    DIM_DATE ||--o{ FCT_SALES : date_key
    DIM_CUSTOMER ||--o{ FCT_SALES : customer_id
    DIM_PRODUCT ||--o{ FCT_SALES : product_id
    DIM_STORE ||--o{ FCT_SALES : store_id
    DIM_PAYMENT_METHOD ||--o{ FCT_SALES : payment_method_key
    DIM_DATE { int date_key PK }
    DIM_CUSTOMER { string customer_id PK }
    DIM_PRODUCT { string product_id PK }
    DIM_STORE { string store_id PK }
    DIM_PAYMENT_METHOD { string payment_method_key PK }
    FCT_SALES { string order_line_id PK string order_id int date_key string customer_id string product_id string store_id string payment_method_key numeric net_sales numeric gross_profit }
```

## Аналитические витрины

| Витрина | Зерно | Основные потребители | Примеры вопросов |
|---|---|---|---|
| `marts.mart_sales_daily` | Дата × магазин × категория | Руководитель продаж, BI | Как меняются продажи? Какие категории формируют выручку? |
| `marts.mart_customer_360` | Клиент | CRM, маркетинг | Кто покупает часто? Кого пора возвращать? |
| `marts.mart_product_performance` | Товар | Категорийный менеджер | Какие товары лидируют и насколько они маржинальны? |
| `marts.mart_store_monthly` | Месяц × магазин | Операционный менеджер | Какие магазины растут и где снижается маржа? |
