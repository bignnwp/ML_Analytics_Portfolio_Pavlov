[English](README.md) | [Русский](README.ru.md)

# Data Science & Machine Learning Portfolio

**Sergey Pavlov | Data Science · Machine Learning · ML Engineering**

I build applied data science and machine learning projects, covering exploratory data analysis, statistical testing, predictive modeling, NLP, computer vision, time-series forecasting, and production-oriented ML services.

[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-ML-F7931E?logo=scikitlearn&logoColor=white)](https://scikit-learn.org/)
[![YOLOv8](https://img.shields.io/badge/Computer_Vision-YOLOv8-00FFFF)](https://github.com/ultralytics/ultralytics)
[![FastAPI](https://img.shields.io/badge/API-FastAPI-009688?logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com/)
[![Power BI](https://img.shields.io/badge/BI-Power_BI-F2C811?logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)

---

## Navigation

- [Technical Skills](#technical-skills)
- [Featured Projects](#featured-projects)
- [All Projects](#all-projects)
- [Repository Structure](#repository-structure)
- [How to Explore the Projects](#how-to-explore-the-projects)
- [Reproducibility](#reproducibility)
- [Contact](#contact)

## Technical Skills

| Area | Tools and methods |
|---|---|
| Programming and data | Python, Pandas, NumPy, SciPy, SQL, PostgreSQL, dbt |
| Machine Learning | scikit-learn, XGBoost, LightGBM, CatBoost, imbalanced-learn |
| Model interpretation | SHAP, feature importance, classification reports |
| Statistics | Welch's t-test, chi-square test, effect sizes, multiple-testing correction |
| Time Series | statsmodels, StatsForecast, lag and rolling features, time-based validation |
| Computer Vision | YOLOv8, OpenCV, ByteTrack |
| NLP | TF-IDF, character n-grams, LinearSVC |
| Visualization and BI | Matplotlib, Seaborn, Plotly, Power BI |
| Analytics Engineering | SQL, PostgreSQL, dbt Core, data marts, data quality tests |
| ML Engineering / MLOps | FastAPI, Docker, Kubernetes, GitHub Actions, Evidently, Prometheus, Pytest |
| Workflow | Git, Jupyter, Google Colab |

## Featured Projects

### 1. Customer Churn Prediction — Bank Customers

**Area:** Tabular Machine Learning  
**Tools:** Python, Pandas, scikit-learn, XGBoost, SMOTE, SHAP

- Explored customer data and prepared features for classification.
- Compared Logistic Regression, Random Forest, XGBoost, and Decision Tree models.
- Addressed class imbalance with SMOTE and interpreted model predictions with SHAP.
- The project README reports **Recall = 0.85** for Decision Tree + SMOTE.

Project: [`projects/01_bank_churn/`](projects/01_bank_churn/) · [Google Colab](https://colab.research.google.com/drive/1p40UtKlxW2FZkX7xY11Acabu92LQJ6VH)

### 2. Supermarket Sales Analysis and Hypothesis Testing

**Area:** Data Analytics · Statistics · Business Intelligence  
**Tools:** Python, Pandas, SciPy, Power BI

- Built a Power BI dashboard for sales, branches, customer segments, and payment methods.
- Applied Welch's t-test, Cohen's d, chi-square test, Cramér's V, and Holm correction.
- After Holm correction, none of the tested hypotheses was statistically significant at **α = 0.05**.
- The observed average-check difference between Member and Normal customers was approximately 3%; its confidence interval included zero.

Project: [`projects/04_supermarket_analysis/`](projects/04_supermarket_analysis/) · [Notebook](projects/04_supermarket_analysis/notebooks/supermarket_hypothesis_testing.ipynb) · [Power BI file](projects/04_supermarket_analysis/powerbi/supermarket_sales_dashboard.pbix)

### 3. Vehicle Tracking and Traffic Flow Analysis

**Area:** Computer Vision  
**Tools:** Python, YOLOv8, ByteTrack, OpenCV, NumPy

- Implemented multi-object tracking with persistent object IDs.
- Added vehicle counting when tracked objects cross a virtual line.
- Designed trajectory visualization and traffic-density heatmap generation.
- Organized the processing logic into separate classes for detection results, traffic analytics, heatmap generation, and video processing.

Project: [`projects/06_vehicle_tracking/`](projects/06_vehicle_tracking/) · [Google Colab](https://colab.research.google.com/drive/1RSpXRFbK59RMsZOWblsOnoqfbBILgCQP) · [Input video](https://disk.yandex.ru/i/hjHdsy6pXZMcYA)

### 4. Production-Oriented Customer Churn Service

**Area:** ML Engineering / MLOps  
**Tools:** Python, scikit-learn, FastAPI, Docker, Kubernetes, GitHub Actions, Evidently, Prometheus, Pytest

- Packaged the bank customer-churn model as a maintainable Python service: training and inference are separated, and predictions are exposed through a FastAPI REST API.
- Added automated tests, code-quality checks and CI with GitHub Actions; prepared Docker and Kubernetes deployment configurations.
- Implemented a monitoring workflow with Evidently to detect data drift and assess changes in the data and target distributions.
- Added a fairness assessment by the `sex` attribute and exported the F1 metric to Prometheus with alert rules.
- Included a separate monitoring exercise based on the German Credit (`credit-g`) dataset: it simulates an age shift of +5 years and a change in target-class distribution. This experiment demonstrates the monitoring components and is distinct from the bank churn model's training dataset and inference pipeline.

[Open the production repository](https://github.com/bignnwp/churn_ml_production) · Project notes: [`projects/05_churn_production/`](projects/05_churn_production/) · [Evidently presentation](projects/05_churn_production/docs/Evidently_AI_Deep_Dive.pptx)

### 5. Delhi Daily Temperature Forecasting

**Area:** Time-Series Forecasting  
**Tools:** Python, statsmodels, StatsForecast, scikit-learn, XGBoost, LightGBM

- Examined trend, seasonality, stationarity, and autocorrelation using decomposition, ADF, ACF, and PACF.
- Compared statistical forecasting methods with machine-learning models using lag, rolling, and calendar features.
- The project README reports **MAE = 1.241** and **RMSE = 1.636** for Random Forest on the 30-day test horizon.

Project: [`projects/09_delhi_temperature/`](projects/09_delhi_temperature/) · [Google Colab](https://colab.research.google.com/drive/1xYQmNzH5UFD2ZAxfF8VdweLd3cStbBzO)

### 6. Authorship Attribution

**Area:** Natural Language Processing  
**Tools:** Python, TF-IDF, character n-grams, scikit-learn, LinearSVC

- Built a six-class text classification experiment based on writing-style features.
- Split source texts into non-overlapping chunks and compared LinearSVC, Logistic Regression, and Random Forest.
- The project README reports **94.91% Accuracy** and **94.60% Macro F1** for LinearSVC.

Project: [`projects/07_authorship_attribution/`](projects/07_authorship_attribution/) · [Google Colab](https://colab.research.google.com/drive/1I6CeNTaHwFCc4JJNfxrU_KRRlbilzE-1)


### 6. HR Analytics SQL Project

**Area:** Data Analytics · SQL Engineering  
**Tools:** PostgreSQL, window functions, arrays, CTEs, views

- Designed a realistic HR schema with salary history, projects, grades and org structure.
- Implemented production-style queries for vacancies, exact 25% raises, current salary derivation and project staffing.
- Built a reusable `employee_info` view that correctly handles current salary from history and includes project managers.
- Added extra analytics: salary trajectories, manager workload, grade distribution and cost-per-employee.

Project: [`projects/10_hr_analytics_sql/`](projects/10_hr_analytics_sql/)

### 7. Antifraud AI — Fraud Detection with XAI and LLM

**Area:** Applied ML · Explainable AI · ML Engineering  
**Tools:** Python, scikit-learn, ExtraTrees, TreeSHAP, FastAPI, Pydantic, Prometheus, Pytest

- Built an educational transaction-risk API using synthetic data.
- Implemented ExtraTrees v4, TreeSHAP explanations, and an optional LLM layer with a local fallback.
- Designed a ReAct-based fraud-analyst assistant architecture from course webinar 14; the autonomous agent itself is not implemented.
- Test results: PR-AUC = **0.237**, ROC-AUC = **0.697**. These results do not establish performance on real banking data.

Project: [`projects/11_antifraud_ai/`](projects/11_antifraud_ai/) · [Project README](projects/11_antifraud_ai/README.md)

### 8. Retail Analytics Marts — Retail Data Warehouse and BI

**Area:** Analytics Engineering · Data Engineering · Business Intelligence  
**Tools:** PostgreSQL 16, dbt Core 1.11, Docker Compose, Python, SQL, Power BI, DAX

- Built an end-to-end analytical pipeline with layered data models: raw → staging → core → marts.
- Developed 13 dbt models, including fact and dimension tables and four business-facing marts: daily sales, customer 360, product performance, and monthly store performance.
- Added 60 dbt tests; the final build completed with **73 PASS, 0 WARN, 0 ERROR**.
- Reconciled financial metrics at row level and validated the Power BI model and cross-filtering between dimensions and marts.
- Prepared an interactive Power BI report and dbt documentation with a model DAG.

Project: [`projects/12_retail_analytics_marts/`](projects/12_retail_analytics_marts/) · [Project README](projects/12_retail_analytics_marts/README.md)

## All Projects

The repository contains 12 applied and educational projects.

| # | Project | Focus | Code / Details |
|---:|---|---|---|
| 01 | Bank Customer Churn Prediction | Classification, SMOTE, SHAP | [Project](projects/01_bank_churn/) · [Colab](https://colab.research.google.com/drive/1p40UtKlxW2FZkX7xY11Acabu92LQJ6VH) |
| 02 | Moscow Apartment Price EDA | Data cleaning, exploratory analysis, price per m² | [Project](projects/02_moscow_flats/) · [Colab](https://colab.research.google.com/drive/1XDvNfTG9iemcfQMTIgv5-kosJW-uY8n_?usp=sharing) |
| 03 | Heart Disease Prediction | Classification, model evaluation, SHAP | [Project](projects/03_heart_disease/) · [Colab](https://colab.research.google.com/drive/1BK5wZVz1gSiwCjOp_dZ-dzG_UmwDS47D) |
| 04 | Supermarket Sales Analysis | Power BI, hypothesis testing, effect sizes | [Project](projects/04_supermarket_analysis/) |
| 05 | Production Churn Prediction Service | FastAPI, Docker, Kubernetes, CI, Evidently, Prometheus | [Project](projects/05_churn_production/) · [Repository](https://github.com/bignnwp/churn_ml_production) · [Presentation](projects/05_churn_production/docs/Evidently_AI_Deep_Dive.pptx) |
| 06 | Vehicle Tracking | YOLOv8, ByteTrack, OpenCV | [Project](projects/06_vehicle_tracking/) · [Colab](https://colab.research.google.com/drive/1RSpXRFbK59RMsZOWblsOnoqfbBILgCQP) |
| 07 | Authorship Attribution | NLP, TF-IDF, character n-grams | [Project](projects/07_authorship_attribution/) · [Colab](https://colab.research.google.com/drive/1I6CeNTaHwFCc4JJNfxrU_KRRlbilzE-1) |
| 08 | Financial Price Direction Prediction | OHLCV, binary classification, time-series CV | [Project](projects/08_price_direction/) · [Colab](https://colab.research.google.com/drive/1DsQn-OnVZa8gE4AQB_5nznn45KgdhXxO) |
| 09 | Delhi Temperature Forecasting | Time series, statistical and ML models | [Project](projects/09_delhi_temperature/) · [Colab](https://colab.research.google.com/drive/1xYQmNzH5UFD2ZAxfF8VdweLd3cStbBzO) |
| 10 | HR Analytics SQL | PostgreSQL, window functions, views, salary history | [Project](projects/10_hr_analytics_sql/) |
| 11 | Antifraud AI | ExtraTrees, TreeSHAP, FastAPI, LLM | [Project](projects/11_antifraud_ai/) |
| 12 | Retail Analytics Marts | PostgreSQL, dbt, Docker, Power BI, data quality tests | [Project](projects/12_retail_analytics_marts/) |

### Selected additional results

**Financial Price Direction Prediction** compares model results with simple baselines and uses chronological validation. The project README reports the best Random Forest test results as **Accuracy = 0.518**, **F1 = 0.522**, and **ROC-AUC = 0.515**. The conclusion is intentionally conservative: the measured predictive signal is weak and the experiment is not presented as a trading strategy.

**Moscow Apartment Price EDA** focuses on data cleaning, duplicate removal, feature preparation, price-per-square-meter analysis, and exploratory visualization.

**Heart Disease Prediction** compares Logistic Regression, Random Forest, and Gradient Boosting, evaluates several classification metrics, and uses SHAP for model interpretation. This is an educational modeling project, not a clinical diagnostic tool.

## Repository Structure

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

## How to Explore the Projects

1. Open a project folder to read its README and see the available data or artifacts.
2. For experiments hosted in Google Colab, use the Colab link in the project description.
3. For the supermarket analysis, open the notebook in `projects/04_supermarket_analysis/notebooks/`.
4. To view the dashboard, open `supermarket_sales_dashboard.pbix` with Power BI Desktop.
5. For the production service, follow the setup instructions in the [dedicated repository](https://github.com/bignnwp/churn_ml_production).

The root `requirements.txt` contains a shared set of Python dependencies for the portfolio. Individual projects may require additional setup; check each project's documentation before running it. Dataset availability and usage terms remain subject to the original data sources.

## Reproducibility

This portfolio is designed so that experiments can be inspected and, where possible, re-run with minimal friction. The current setup is as follows:

| Component | Status | Notes |
|---|---|---|
| Shared dependencies | Available | Root `requirements.txt` covers the common Python stack |
| Local datasets | Partially available | CSV / XLSX files are included for most projects under `projects/*/data/` |
| Notebooks | Mixed | One notebook is stored in the repository (`04_supermarket_analysis`); the remaining experiments are hosted in Google Colab and linked from each project README |
| Production service | Fully reproducible | Separate repository with Poetry, Docker, Pytest, CI and explicit setup instructions |
| Random seeds / validation protocol | Documented per project | See individual project READMEs for split strategy, metrics and any seed usage |

### How to reproduce an experiment

1. **Clone the repository** and install the shared dependencies:
   ```bash
   git clone https://github.com/bignnwp/ML_Analytics_Portfolio_Pavlov.git
   cd ML_Analytics_Portfolio_Pavlov
   python -m venv .venv
   source .venv/bin/activate   # Windows: .venv\Scripts\activate
   pip install -r requirements.txt
   ```
2. **Open the project folder** and read its README for data location, metric definitions and any extra packages.
3. **For Colab-based projects**: open the linked notebook, upload the local data files from `projects/<name>/data/` if they are not already mounted, and run the cells in order.
4. **For the supermarket analysis**: run the notebook in `projects/04_supermarket_analysis/notebooks/` against the CSV in the same project’s `data/` folder.
5. **For the production churn service**: follow the instructions in the dedicated repository (Poetry / Docker / Pytest).

### Known limitations

- Most modelling notebooks currently live in Google Colab rather than in this repository. Colab links may require a Google account and can change over time.
- Random seeds and full hyperparameter search spaces are documented inside the notebooks; they are not yet centralised in a single configuration file.
- Computer-vision outputs (processed video, heatmaps) are described in the project README but are not stored in the archive because of size.
- Dataset licensing remains governed by the original sources; redistributing the data outside this portfolio may require additional checks.

Improving in-repository notebook coverage and adding pinned environment files (`environment.yml` / lock files) is planned as a next step.

## Contact

- **Email:** [spavlov117@gmail.com](mailto:spavlov117@gmail.com)
- **GitHub:** [bignnwp](https://github.com/bignnwp)
- **Resume:** [View CV](https://disk.yandex.ru/i/qeSncQ0nCpalLA)
