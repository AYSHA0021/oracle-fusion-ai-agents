# 📈 Sales Analytics Agent

**Ask sales questions in plain English — get SQL-backed answers, tables, forecasts and deeper analysis inside Oracle Fusion.**

![Oracle Fusion](https://img.shields.io/badge/Oracle%20Fusion-AI%20Agent%20Studio-F80000?logo=oracle&logoColor=white)
![XGBoost](https://img.shields.io/badge/XGBoost-Forecasting-EB5B2D)
![FastAPI](https://img.shields.io/badge/FastAPI-Model%20service-009688?logo=fastapi&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-Analysis-150458?logo=pandas&logoColor=white)

---

## ❗ The problem

Sales and dispatch numbers live in the ERP, but getting an answer such as *"Which customers grew the most this quarter?"* or *"What volume should we expect next month?"* needs someone to write SQL, export data and build a forecast by hand.

## ✅ What the agent does

The agent has three tools and picks the right one for each question:

| Tool | Job |
|---|---|
| `executeSalesQuery` | Writes and runs Oracle SQL on the sales / dispatch data, then returns clean HTML tables |
| `getVolumeForecast` | Calls an **XGBoost** volume-forecasting model served through **FastAPI** |
| `runPythonCode` | Runs **pandas** code in a sandbox for deeper analysis (trends, rankings, comparisons) |

It also powers a **Sales Intelligence agentic app**: dashboard panels with charts that refresh daily, plus a chat with the agent.

---

## 🧠 Flow

```mermaid
flowchart LR
    Q[💬 Sales question] --> A[Sales Analytics Agent]
    A -->|data question| S[executeSalesQuery<br>Oracle SQL]
    A -->|what will happen| F[getVolumeForecast<br>XGBoost via FastAPI]
    A -->|deep dive| P[runPythonCode<br>pandas sandbox]
    S --> R[📊 Answer + HTML table]
    F --> R
    P --> R
    R --> D[Agentic app dashboard + chat]
```

---

## 🔧 Engineering highlights

- **Fixed a platform bug**: Agent Studio was not binding GET query parameters for the forecast tool, so the tool was switched to POST.
- **Robust SQL generation**: added prompt rules for reserved-word aliases, `UNION ALL` bracketing and identifier quoting, which removed broken queries and malformed JSON.
- **Prompt engineering**: the agent prompt was restructured and compressed several times to make tool choice more reliable.
- **Multi-agent setup**: works standalone, under a supervisor agent, and inside a larger sales workflow.
- **Planned speed-up**: Redis caching for repeated SQL results and forecasts in the FastAPI service.

---

## 🛠 Built with

Oracle Fusion AI Agent Studio · Oracle SQL · Python · FastAPI · XGBoost · pandas · HTML / CSS rendering

## 👥 Team

Built by **Aysha** (AI Engineer) with **Rameen**.

## 📦 Files

- [`agent-studio-export/src/workflows`](agent-studio-export/src/workflows): `sales_agent_workflow.wf` and `sales_analytics_workflow.wf`
- [`agent-studio-export/src/tools`](agent-studio-export/src/tools): `sales_query_executor_v2`, `volume_forecast_tool`, `run_python_on_sales_data`
- [`agent-studio-export/SALES_AGENTIC_APP.json`](agent-studio-export/SALES_AGENTIC_APP.json): agentic app (dashboard) definition
- [`forecast-api/`](forecast-api): the XGBoost forecast service behind `getVolumeForecast`. Runs on **fake sample data**: `python make_sample_data.py && python train_and_save_models.py && uvicorn app:app`

> Enterprise work for Artistic Milliners, published as a **cleaned copy**: server addresses, credentials, internal IDs, sample REST responses, company / supplier / people names and real business data were removed or replaced with placeholders. See the [main README](../../README.md#-what-was-removed) for the full list.
