<div align="center">

# 🤖 Oracle Fusion AI Agents

**Enterprise AI agents I designed and built in Oracle Fusion Cloud AI Agent Studio for finance, procurement and sales teams.**

![Oracle Fusion](https://img.shields.io/badge/Oracle%20Fusion-AI%20Agent%20Studio-F80000?style=for-the-badge&logo=oracle&logoColor=white)
![REST](https://img.shields.io/badge/Oracle-REST%20APIs-0A66C2?style=for-the-badge)
![BIP](https://img.shields.io/badge/BI%20Publisher-Reports-C74634?style=for-the-badge&logo=oracle&logoColor=white)
![Python](https://img.shields.io/badge/Python-FastAPI%20·%20XGBoost-3776AB?style=for-the-badge&logo=python&logoColor=white)

</div>

---

## 📌 At a glance

| 🏭 Supplier Creation | 📈 Sales Analytics | 💰 Cash Monitoring |
|:---:|:---:|:---:|
| Form → supplier → approval → BU setup, fully automatic | Plain-English sales questions → SQL, forecasts, pandas analysis | One chat for AP, AR, bank balances, transfers and cash forecast |
| **Live in production** | XGBoost forecasting via FastAPI | 6 intent branches |

<p align="center">
  <img src="agents/supplier-creation-agent/assets/supplier_creation_demo.gif" alt="Supplier Creation Agent demo" width="100%">
  <br><sub>🎬 Supplier Creation Agent running in Agent Studio with a test supplier form</sub>
</p>

---

## 🧩 The agents

| Agent | What it does | Highlights | Built with |
|---|---|---|---|
| [**🏭 Supplier Creation Agent**](agents/supplier-creation-agent) | Reads a supplier registration form and creates the supplier end to end: header, addresses, contacts, sites and bank accounts. It then routes the supplier for approval and finishes BU and liability setup after approval | Approver approves once; creates missing foreign banks and branches for any country; custom approval notification; **live in PROD** | Agent Studio · Suppliers REST APIs · BI Publisher |
| [**📈 Sales Analytics Agent**](agents/sales-analytics-agent) | Answers sales and dispatch questions in plain English, forecasts volume, and runs deeper analysis. It powers a sales dashboard app with chat | 3 tools: Oracle SQL, XGBoost forecast (FastAPI), pandas sandbox; fixed a platform parameter-binding bug | Agent Studio · Oracle SQL · FastAPI · XGBoost · pandas |
| [**💰 Cash Monitoring Agent**](agents/cash-monitoring-agent) | Routes each cash question by intent and returns a short summary. Intents: AP outflow, AR inflow, bank balance, transfers, external transactions, cash forecast | Same reusable pattern in every branch; worked around REST tool limits; heavy branches moved to BI Publisher SQL | Agent Studio · Financials REST APIs · BI Publisher |

---

## 🧠 How I build agents

```mermaid
flowchart LR
    U[💬 User request] --> E[Extract intent<br>and parameters]
    E --> R{Router}
    R --> T1[REST tools]
    R --> T2[BI Publisher<br>SQL data models]
    R --> T3[External services<br>FastAPI · ML models]
    T1 & T2 & T3 --> C[Code nodes<br>validate · aggregate · format]
    C --> L[LLM writes the answer]
    L --> A[✅ Action or answer<br>+ approval where needed]
```

- **The LLM reasons, code does the maths.** Numbers are aggregated in code nodes or SQL, and the model only explains them.
- **Approval-aware.** Actions that change master data go through the same approval hierarchy as the Oracle UI.
- **TEST → PROD.** Every change is tested in the TEST pod before it is promoted.
- **Verified APIs.** Resource and field names come from the official Oracle REST reference, and platform quirks are documented and worked around.

---

## 📦 What's in this repository

These agents were built as part of my role as **AI Engineer at Artistic Milliners**. Each agent folder has a design write-up and a **cleaned copy of the Oracle AI Agent Studio export**: workflows (`.wf`), tools (`.tool`), business objects (`.bo`) and agentic app definitions. You can read the full LLM prompts, routing logic and JavaScript code nodes.

| Folder | Contents |
|---|---|
| [`agents/supplier-creation-agent/agent-studio-export`](agents/supplier-creation-agent/agent-studio-export) | Supplier Creation workflow, chat-based Supplier Management workflow, 12 business objects, 8 tools, deep link |
| [`agents/sales-analytics-agent/agent-studio-export`](agents/sales-analytics-agent/agent-studio-export) | Sales agent + sales analytics workflows, SQL / forecast / Python tools, agentic app |
| [`agents/sales-analytics-agent/forecast-api`](agents/sales-analytics-agent/forecast-api) | XGBoost volume forecast service (FastAPI, Docker, retraining, drift tracking), runs on fake sample data |
| [`agents/cash-monitoring-agent/agent-studio-export`](agents/cash-monitoring-agent/agent-studio-export) | Cash Monitoring agent, cash forecast and cash position dashboard workflows, BI Publisher tools, agentic app |

### 🔒 What was removed

The exports were cleaned before publishing:
- Oracle pod addresses → `your-pod.fa.ocs.oraclecloud.com` placeholders
- BI Publisher credentials → `{{BIP_USERNAME}}` / `{{BIP_PASSWORD}}`
- Sample REST responses (real supplier records) → removed
- Internal Oracle IDs → fake IDs (`999000…`)
- Company, legal entity, supplier and people names, emails and internal paths → placeholders
- Real sales history and trained models → replaced with a generated fake dataset

To import a workflow into your own Agent Studio, zip an agent's `src` folder and replace the placeholders first.

---

## 👩‍💻 Author

**Aysha** — AI Engineer

[LinkedIn](https://www.linkedin.com/in/aysha-nazir-1bab46265/) · [GitHub](https://github.com/AYSHA0021)
