# 💰 Cash Monitoring Agent

**One chat for treasury: money going out, money coming in, bank balances, transfers and a simple cash forecast — straight from Oracle Fusion.**

![Oracle Fusion](https://img.shields.io/badge/Oracle%20Fusion-AI%20Agent%20Studio-F80000?logo=oracle&logoColor=white)
![REST](https://img.shields.io/badge/Oracle%20Financials-REST%20APIs-0A66C2)
![BIP](https://img.shields.io/badge/BI%20Publisher-SQL%20data%20models-C74634?logo=oracle&logoColor=white)

---

## ❗ The problem

To see the company's cash position, finance has to open several Payables, Receivables and Cash Management screens and add things up by hand. There is no single place to ask *"What do we owe this week, what are we expecting in, and where does that leave us?"*

## ✅ What the agent does

A user asks a question in plain English. The agent works out the **intent**, pulls the right data, adds it up and replies with a short summary:

| Intent | What it answers |
|---|---|
| `AP_OUTFLOW` | Unpaid supplier invoices and what is due, by due date |
| `AR_INFLOW` | Open customer receivables expected to come in |
| `BANK_BALANCE` | Current balances across bank accounts |
| `BANK_TRANSFER` | Transfers between the company's own bank accounts |
| `EXTERNAL_TRANSACTION` | External cash transactions |
| `CASH_FORECAST` | Projected cash flow: expected AR inflows minus AP outflows |

It also powers a **Cash Monitor agentic app** with a dashboard on top of the agent.

---

## 🧠 Flow

```mermaid
flowchart TD
    Q[💬 Cash question] --> X[Extract request + filters]
    X --> R{Route by intent}
    R --> AP[AP outflow]
    R --> AR[AR inflow]
    R --> BB[Bank balance]
    R --> BT[Bank transfers]
    R --> ET[External transactions]
    R --> CF[Cash forecast<br>AR in − AP out]
    AP & AR & BB & BT & ET & CF --> D[Build query filter → REST tool /<br>BI Publisher data model]
    D --> G[Aggregate in code node]
    G --> L[LLM writes the summary]
    L --> O[📊 Answer]
```

Every branch follows the same pattern: **router → query filter → data call → aggregate → LLM → answer**. This makes new branches quick to add.

---

## 🔧 Engineering highlights

- **Worked around platform limits**: Agent Studio silently ignored `expand`, `fields` and `limit` on REST tools. Built a per-invoice loop with a second tool to read invoice installments (due date, unpaid amount, hold flag).
- **Moved heavy branches to BI Publisher SQL data models**: AP outflow and cash forecast went from many paginated REST calls to a single call each.
- **Fixed silent sandbox bugs**: number formatting with locale options failed quietly in code nodes, so I wrote a custom amount formatter used across nodes.
- **Verified field names against the official Oracle Financials REST reference** instead of guessing (invoice installments, receivables invoices, bank account transfers, external transactions).

### Roadmap

- [ ] General Ledger branch with missing-value handling
- [ ] Risk engine (early warnings on cash gaps)
- [ ] Executive summary across all branches

---

## 🛠 Built with

Oracle Fusion AI Agent Studio · Oracle Financials REST APIs (Payables, Receivables, Cash Management) · BI Publisher · Agent Studio workflows (router, loop and code nodes)

## 👥 Team

Built by **Aysha** (AI Engineer).

## 📦 Files

- [`agent-studio-export/cash_monitoring_agent`](agent-studio-export/cash_monitoring_agent): the intent-router agent workflow, BI Publisher and REST tools, business objects
- [`agent-studio-export/cash_forecast_dashboard`](agent-studio-export/cash_forecast_dashboard) and [`cash_position_dashboard`](agent-studio-export/cash_position_dashboard): dashboard workflows
- [`agent-studio-export/CASH_MONITOR_APP.json`](agent-studio-export/CASH_MONITOR_APP.json): agentic app definition

> Enterprise work for Artistic Milliners, published as a **cleaned copy**: server addresses, credentials, internal IDs, sample REST responses, company / supplier / people names and real business data were removed or replaced with placeholders. See the [main README](../../README.md#-what-was-removed) for the full list.
