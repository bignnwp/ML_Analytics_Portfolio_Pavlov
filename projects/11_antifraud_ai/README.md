# Antifraud AI — Fraud Detection with Explainable AI and LLM

[English](README.md) | [Русский](README.ru.md)

**Focus:** Applied Machine Learning · Explainable AI · ML Engineering  
**Stack:** Python, Pandas, NumPy, scikit-learn, ExtraTrees, SHAP, FastAPI, Pydantic, Prometheus, Pytest, Docker

## Problem

Build an educational service that scores transactions on synthetic data, exposes the factors behind each prediction, and produces a readable explanation for an analyst.

## Implemented

- Feature preparation and transaction classification with `ExtraTreesClassifier`.
- Prediction interpretation using TreeSHAP.
- FastAPI REST API with input validation.
- Optional LLM layer that verbalizes already calculated factors; a local fallback is used when the provider is disabled or unavailable.
- Tests for the API, model artifact, explanations, LLM configuration, and observability.
- Documentation for a proposed AI-agent architecture based on course webinar 14.

## Experiment results

| Metric | Validation | Test |
|---|---:|---:|
| PR-AUC | 0.342852 | 0.237103 |
| ROC-AUC | 0.803479 | 0.697491 |

The final demo model is an `ExtraTreesClassifier` with 200 trees, `max_depth=4`, and `min_samples_leaf=6`. It uses 13 original and 7 derived features. The synthetic dataset contains 7,000 rows, split into 5,000 / 1,000 / 1,000.

The lower test metrics are reported explicitly. This experiment does not establish performance on real banking data.

## Architecture

```mermaid
flowchart LR
    A[Transaction] --> B[FastAPI]
    B --> C[Validation and features]
    C --> D[ExtraTrees v4]
    D --> E[TreeSHAP]
    E --> F[LLM explanation or fallback]
    F --> G[Analyst response]
```

The classical ML model scores risk. TreeSHAP explains feature contributions. The LLM does not calculate the score or change the model decision; it only verbalizes verified factors.

## AI agent and webinar 14

`docs/14_AI_agent.md` describes a proposed fraud-analyst assistant: goal, tools, data sources, memory, planning, success metrics, risks, and a ReAct cycle. This is an architectural design, not an implemented autonomous agent. Banking database integrations, persistent agent memory, and a planner are not present in the current code.

## Run and tests

See the main [`README.md`](README.md) for setup instructions. Run tests with:

```bash
PYTHONPATH=src python -m pytest -q
```

The latest recorded local run: **78 passed, 6 skipped**. Skipped tests depend on external CSV files that are not included.

## Limitations

- Data is synthetic; performance on real banking data has not been evaluated.
- The score is not calibrated as a real-world fraud probability.
- SHAP describes feature contributions, not causality.
- A successful external LLM request has not been verified with a user's live API key.
- The autonomous agent and production deployment are not implemented.
