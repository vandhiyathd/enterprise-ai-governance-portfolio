# Standard Operating Procedure (SOP): AI Agent Guardrails & Incident Response
**Document ID:** SOP-AIG-004  
**Organization:** Kaveri FinServe & Retail Ltd.  
**Applicable Systems:** `AI-SYS-004` (CreatorReach Multi-Agent Outreach), `AI-SYS-003` (KaveriCare RAG Bot), and all future agentic workflows  
**Aligned Frameworks:** ISO/IEC 42001 (Clause 8.4, 9.1, 10.1) | NIST AI RMF (MANAGE 2.4, 4.1)

---

## 1. Purpose & Agentic Risk Scope

Autonomous and multi-agent LLM workflows introduce operational risks beyond static tabular models - including infinite delegation loops, prompt injection, duplicate external communications, unauthorized tool execution, and runaway API token spend. This SOP defines mandatory runtime guardrails, Human-in-the-Loop (HITL) gates, and incident kill-switch procedures.

---

## 2. Mandatory Runtime Guardrails (Pre-Production Gate)

No agentic workflow may move from **Pilot** to **Production** without passing all five technical controls:

1. **Central Agent Registry & Least-Privilege Tool Scoping:**
   * Every sub-agent (`Discovery`, `Scoring`, `Drafting`, `Deduplication`) is registered with an explicit tool allow-list. Read-only research agents are strictly blocked from calling external email, payment, or CRM write APIs.
2. **Idempotency & Deduplication Lock:**
   * Outbound actions (e.g., creator outreach emails in `AI-SYS-004`) require a deterministic hash check (`creator_id + campaign_id`) against the Central Outreach Ledger to guarantee **0.0% duplicate outreach** and enforce real-time opt-out suppression.
3. **Token Budget & Recursion Circuit-Breakers:**
   * Hard execution caps enforced at the orchestrator gateway: maximum **6 reasoning steps per task**, **15,000 tokens per workflow run**, and daily API spend alerts at **75%** with automatic throttling at **100%**.
4. **Prompt Injection & PII Output Filtering:**
   * Untrusted external text (creator bios, web pages, customer chat inputs) is wrapped in delimiter tags and scanned by an input/output guardrail classifier to block indirect prompt injection and prevent leakage of internal system prompts or customer PII.
5. **Immutable Audit Trail Logging:**
   * Every agent step logs `timestamp`, `agent_id`, `tool_invoked`, `token_count`, `confidence_score`, and `human_approver_id` to an append-only audit store retained for 12 months.

---

## 3. Human-in-the-Loop (HITL) Approval Matrix

| Action Category | Autonomy Level | Mandatory Human Gate |
| :--- | :--- | :--- |
| Internal research, creator discovery & brand-fit scoring | **Autonomous** | Post-hoc weekly quality sampling (10% of runs) |
| Customer FAQ responses grounded in verified RAG knowledge base | **Human-on-the-Loop** | Auto-handoff to live agent if confidence < 0.78 or negative sentiment detected |
| First-time external partner/creator outreach emails (`AI-SYS-004`) | **Human-in-the-Loop** | **Mandatory Campaign Lead approval** before email dispatch |
| Contract terms, pricing commitments, or credit limit changes | **Prohibited for Agents** | Strictly human-executed; agents may only prepare draft summaries |

---

## 4. AI Incident Severity Tiers & Kill-Switch Protocol

| Severity | Trigger Examples | Containment SLA | Required Action & Escalation |
| :--- | :--- | :--- | :--- |
| **SEV-1 (Critical)** | PII leakage in LLM output; unauthorized external action; prompt injection bypass; severe bias threshold breach (`Disparate Impact < 0.75`) | **Immediate (< 5 mins)** | Trigger **API Gateway Kill-Switch** (revoke agent tool tokens & route traffic to manual fallback); notify CISO, Data Protection Officer (DPO), and AI Governance Lead within 30 mins. |
| **SEV-2 (High)** | RAG hallucination rate > 3%; duplicate outreach incident; sudden feature drift alert in credit/hiring model | **< 30 mins** | Pause automated batch queue; switch system to full HITL review mode; initiate root-cause audit within 24 hours. |
| **SEV-3 (Medium)** | Token budget spike (> 85% daily cap); latency degradation; minor transparency banner UI bug | **< 4 hours** | Apply rate-limit throttle; log remediation ticket for next sprint review. |

---

## 5. Post-Incident Review & Regulatory Reporting

* Within **72 hours** of any SEV-1 or SEV-2 incident, the System Owner and AI Governance Lead must complete a blameless **Post-Incident Root Cause Analysis (RCA)** and update `control_matrix_iso42001_nist.csv`.
* If a SEV-1 incident involves unauthorized personal data disclosure affecting Indian Data Principals or EU residents, the DPO initiates statutory breach notification workflows under **India DPDP Act 2023 (Section 8(6))** and **EU GDPR / EU AI Act (Article 73)**.
