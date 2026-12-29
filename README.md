# enterprise-ai-governance-portfolio
# Enterprise AI Governance Portfolio â€” Kaveri FinServe & Retail Ltd.

**Author:** Vandhiyathdevan A ([GitHub](https://github.com/vandhiyathd) | [LinkedIn](https://linkedin.com/in/vandhiyath-devan-a-a68612239))  
**Core Frameworks:** ISO/IEC 42001 (AIMS) â€¢ NIST AI Risk Management Framework (AI RMF 1.0) â€¢ EU AI Act â€¢ India Digital Personal Data Protection (DPDP) Act 2023

---

## Executive Overview

This repository demonstrates a practical, audit-ready **AI Management System (AIMS)** and enterprise governance baseline designed for a fictional mid-sized digital lending and omnichannel retail enterprise: **Kaveri FinServe & Retail Ltd.** (headquartered in Chennai, India, with cross-border customer operations in the European Union and GCC).

Rather than treating AI ethics as abstract policy statements, this portfolio operationalizes regulatory compliance into structured registers, risk triage classifications, control matrices, and autonomous agent guardrailsâ€”paired directly with technical algorithmic auditing via my companion repository, **[Fairness Audit Workbench](https://github.com/vandhiyathd/fairness-audit-workbench)**.

---

## Repository Architecture

```text
enterprise-ai-governance-portfolio/
â”œâ”€â”€ README.md                              # Program scope, governance operating model & quickstart
â”œâ”€â”€ 01-ai-system-inventory/
â”‚   â””â”€â”€ ai_system_register.csv             # Central inventory of 6 production & pilot AI/Agent systems
â”œâ”€â”€ 02-risk-and-impact-assessments/
â”‚   â”œâ”€â”€ eu_ai_act_risk_classification.md   # High-Risk vs. Limited-Risk statutory triage
â”‚   â””â”€â”€ dpdp_2023_data_privacy_impact.md   # Lawful consent, purpose limitation & DPIA checks
â”œâ”€â”€ 03-iso42001-nist-rmf-mapping/
â”‚   â””â”€â”€ control_matrix_iso42001_nist.csv   # ISO/IEC 42001 & NIST AI RMF control mapping & evidence
â””â”€â”€ 04-incident-and-agent-guardrails/
    â””â”€â”€ ai_agent_operational_sop.md        # Human-in-the-loop (HITL), kill-switch & escalation SOP
```

---

## Governance Operating Model (Three Lines of Defense)

1. **First Line (Business & Engineering Owners):** Maintain accurate entries in `ai_system_register.csv`, execute pre-deployment fairness/explainability tests (`Fairlearn` + `SHAP`), and enforce runtime agent guardrails.
2. **Second Line (AI Governance & Risk Function):** Conduct independent regulatory risk triage (EU AI Act & India DPDP Act 2023), validate ISO/IEC 42001 control evidence, and approve High-Risk deployments prior to production release.
3. **Third Line (Internal / External Audit):** Perform periodic assurance reviews against the `control_matrix_iso42001_nist.csv` audit trail and verify incident response readiness.

---

## Summary of Inventoried AI Systems

| System ID | System Name | Architecture | EU AI Act Tier | DPDP Act 2023 Scope | Current Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **AI-SYS-001** | MSME Credit Underwriting Engine | Tabular ML (XGBoost) | **High-Risk** (Annex III) | In-Scope (Financial PII) | Production (Conditional) |
| **AI-SYS-002** | TalentScreen Resume Classifier | Tabular ML (Random Forest) | **High-Risk** (Annex III) | In-Scope (Applicant PII) | Pre-Prod Audit |
| **AI-SYS-003** | KaveriCare Multilingual Support Bot | LLM + RAG Pipeline | **Limited-Risk** (Art. 50) | In-Scope (Chat Logs) | Production |
| **AI-SYS-004** | CreatorReach Campaign Outreach Agent | Multi-Agent LLM Workflow | **Limited-Risk** (Art. 50) | Partial (Creator Contact Data) | Pilot (HITL Gated) |
| **AI-SYS-005** | UPI & Card Fraud Anomaly Detector | Graph + Isolation Forest | **Minimal-Risk** (Exempt) | In-Scope (Transaction Metadata) | Production |
| **AI-SYS-006** | DevSec Internal Code Assistant | Fine-Tuned Code LLM | **Minimal-Risk** | Out-of-Scope (No PII) | Production |

---

## Companion Technical Tooling

Quantitative fairness and explainability metrics referenced in the register (Demographic Parity Difference, Disparate Impact 80% rule, Equalized Odds, and SHAP feature attributions) are generated using the **[Fairness Audit Workbench](https://github.com/vandhiyathd/fairness-audit-workbench)**.
