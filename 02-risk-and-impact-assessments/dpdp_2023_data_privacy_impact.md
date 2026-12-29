# India DPDP Act 2023 — Data Privacy Impact & Compliance Matrix
**Organization:** Kaveri FinServe & Retail Ltd. (Data Fiduciary)  
**Applicable Law:** Digital Personal Data Protection (DPDP) Act, 2023 & DPDP Rules  
**Scope:** Digital personal data collected from Data Principals in India (online or digitized offline records).

---

## 1. Core Statutory Obligations Mapped to AI Pipelines

Under India's DPDP Act 2023, Kaveri FinServe acts as a **Data Fiduciary** (Section 2(i)) and remains legally accountable under **Section 8(1)** even when inference or hosting is outsourced to third-party LLM/cloud **Data Processors**:

* **Section 5 & Section 6 (Itemized Notice & Free, Specific, Informed Consent):** Data Principals must receive clear notice detailing what personal data is ingested by AI models, the specific purpose, and how to withdraw consent or file a grievance.
* **Section 7 (Certain Legitimate Uses):** Voluntary data provision, legal compliance, and fraud/security prevention.
* **Section 8(3) & 8(5) (Data Accuracy & Reasonable Security Safeguards):** Mandatory accuracy checks when personal data feeds automated decisions affecting individuals, backed by encryption, tokenization, and access controls.
* **Section 8(7) & 8(8) (Purpose Limitation & Mandatory Erasure):** Personal data must be erased once the specified purpose is no longer served (unless retention is mandated by RBI/tax law).
* **Section 11, 12 & 13 (Data Principal Rights):** Right to access processing summaries, right to correction/erasure, and accessible Grievance Redressal mechanism.

---

## 2. System-Level Privacy & Lawful Basis Assessment

| System ID | System Name | Lawful Basis (Sec. 6 / Sec. 7) | Data Minimization & Security Safeguards (Sec. 8) | Retention & Erasure Policy (Sec. 8(7)) |
| :--- | :--- | :--- | :--- | :--- |
| **AI-SYS-001** | MSME Credit Underwriting Engine | **Sec. 6 Explicit Consent** via digital loan application notice | • PAN & account numbers tokenized in feature store.<br>• Protected demographic attributes excluded from model training inputs and used solely in isolated bias audits. | Retained per RBI digital lending & PMLA statutory recordkeeping norms; purged upon statutory expiry. |
| **AI-SYS-002** | TalentScreen Resume Classifier | **Sec. 6 Explicit Consent** at job portal submission | • Location pin code stripped to prevent indirect socio-economic profiling.<br>• Role-based access control (RBAC) restricted to HR screening team. | Unsuccessful candidate resumes auto-deleted after **90 days** unless candidate opts into talent pool. |
| **AI-SYS-003** | KaveriCare Multilingual Support Bot | **Sec. 7(a) Voluntary Provision** + Sec. 5 Privacy Notice | • Regex + NER PII redaction layer masks phone numbers, Aadhaar/PAN strings, and card digits before prompts reach external LLM APIs.<br>• Zero model training on customer chat logs. | Raw conversation transcripts purged after **180 days** post-ticket closure. |
| **AI-SYS-004** | CreatorReach Campaign Outreach Agent | **Publicly Available Data** (Sec. 3(c)(ii)) & Business Contact Notice | • Processes only business/public creator handles and opt-in media kits.<br>• Synced with real-time suppression list to honor opt-out requests immediately. | Inactive creator outreach records purged after **12 months**; opt-out suppression hash retained. |
| **AI-SYS-005** | UPI & Card Fraud Anomaly Detector | **Sec. 7(b) / Sec. 17(1)(c)** *(Fraud prevention & legal compliance)* | • Device IDs and IP subnets hashed prior to graph scoring.<br>• Encrypted in transit (TLS 1.3) and at rest (AES-256). | Transaction security logs retained per RBI payment security guidelines. |
| **AI-SYS-006** | DevSec Internal Code Assistant | **Out-of-Scope** *(No personal data processed)* | • Pre-prompt Data Loss Prevention (DLP) filter blocks API keys, customer records, and PII from leaving internal IDE.<br>• Zero-Data-Retention (ZDR) vendor contract active. | Zero prompt/completion storage on vendor servers. |

---

## 3. Cross-Border Data Transfer Verification (Section 16)

For systems utilizing cloud/LLM APIs (`AI-SYS-003`, `AI-SYS-004`, `AI-SYS-006`), endpoints are pinned to **India (Mumbai)** or **EU (Frankfurt)** regions, verified against Government of India restricted-country notifications under **Section 16**, and governed by executed Data Processing Agreements (DPAs) prohibiting secondary model training.
