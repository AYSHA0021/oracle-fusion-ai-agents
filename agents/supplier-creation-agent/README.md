# 🏭 Supplier Creation Agent

**Turns a supplier registration form into a fully set-up, approval-routed supplier in Oracle Fusion Cloud — no manual data entry.**

![Oracle Fusion](https://img.shields.io/badge/Oracle%20Fusion-AI%20Agent%20Studio-F80000?logo=oracle&logoColor=white)
![REST](https://img.shields.io/badge/Oracle%20REST%20APIs-Suppliers-0A66C2)
![Status](https://img.shields.io/badge/Status-Live%20in%20production-2ea44f)

<p align="center">
  <img src="assets/supplier_creation_demo.gif" alt="Supplier Creation Agent running in Oracle Fusion AI Agent Studio" width="100%">
  <br><sub>🎬 Demo with a test supplier form: the agent reads the PDF, extracts the details, sets up bank and sites, and returns a link to the new supplier.</sub>
</p>

---

## ❗ The problem

Creating a supplier in Oracle Fusion by hand means typing the header, addresses, contacts, sites, bank accounts and business-unit assignments from a PDF form — slow, error-prone, and easy to get wrong for foreign suppliers whose banks don't exist in the system yet.

## ✅ What the agent does

1. 📄 **Reads the supplier form** and extracts the supplier details (header, addresses, contacts, sites, bank details).
2. 🏗️ **Creates the supplier as Spend Authorized** through Oracle Fusion REST APIs.
3. 🌍 **Handles foreign bank accounts for any country** — creates missing banks and branches automatically instead of leaving it to finance.
4. ✅ **Routes the supplier to the approval hierarchy**, the same way a supplier created in the Oracle UI would. The approver sees one custom notification with the extracted details, the sites that will be added after approval, and a link to the supplier's PDF.
5. ⚙️ **After approval, finishes the setup automatically** — an approval-triggered workflow adds the Procurement BU sites and liability / prepayment distributions. Sites are created only in business units that have a configured mapping.

The approver approves **once**; everything else is automatic.

---

## 🧠 Flow

```mermaid
flowchart TD
    A[📄 Supplier form] --> B[Agent extracts details]
    B --> C[Create Spend Authorized supplier<br>header · addresses · contacts · sites]
    C --> D{Foreign bank<br>exists?}
    D -- no --> E[Create bank + branch]
    D -- yes --> F[Add bank account]
    E --> F
    F --> G[📨 Approval request<br>custom notification + PDF link]
    G --> H{Approved?}
    H -- yes --> I[Post-approval workflow<br>BU sites + liability / prepayment]
    I --> J[✅ Supplier fully active]
```

---

## 🔧 Engineering highlights

- Found that suppliers created through the REST API **skipped approval**, unlike the UI. Designed the flow so agent-created suppliers go through the same approval hierarchy as manual ones.
- **Two workflows**: creation, and an approval-triggered setup workflow. A marker field links them, so nothing is re-uploaded after approval.
- **BU-aware site creation**: only business units with a liability / prepayment mapping get sites, avoiding half-configured records.
- **Customised approval notification** (BI Publisher) so the approver reviews everything in one place before approving.
- Tested in TEST first, then promoted to PROD, where it is **live end to end**.

---

## 🛠 Built with

Oracle Fusion AI Agent Studio · Oracle Fusion Suppliers REST APIs · Agent Studio workflows (code nodes, REST tools, schedules) · BI Publisher

## 👥 Team

Built by **Aysha** (AI Engineer) with **Mubashir**.

## 📦 Files

- [`agent-studio-export/src/workflows`](agent-studio-export/src/workflows): `supplier_creation_agent_final_update.wf` (this agent) and `chat_based_supplier_management_agent.wf` (chat agent for updating existing suppliers)
- [`agent-studio-export/src/businessObjects`](agent-studio-export/src/businessObjects): Suppliers, sites, addresses, contacts, payees and bank instrument REST business objects
- [`agent-studio-export/src/tools`](agent-studio-export/src/tools): spend authorization submit, site / BU assignment, supplier lookup, multi-file processor
- [`agent-studio-export/src/deeplinks`](agent-studio-export/src/deeplinks): "View Supplier" deep link

> Enterprise work for Artistic Milliners, published as a **cleaned copy**: server addresses, credentials, internal IDs, sample REST responses, company / supplier / people names and real business data were removed or replaced with placeholders. See the [main README](../../README.md#-what-was-removed) for the full list.
