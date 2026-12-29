# EU AI Act Risk Classification & Statutory Triage
**Organization:** Kaveri FinServe & Retail Ltd.  
**Applicable Regulation:** Regulation (EU) 2024/1689 (EU AI Act) & Digital Omnibus Updates (2026)  
**Scope:** Cross-border digital lending, recruitment, customer support, and creator-commerce operations serving EU residents or affecting EU markets.

---

## 1. Risk Classification Methodology

Under the EU AI Act's risk-based pyramid, every AI system in `01-ai-system-inventory/ai_system_register.csv` is evaluated across four statutory tiers prior to deployment:

1. **Unacceptable Risk (Article 5 - Prohibited):** Social scoring, subliminal manipulation, untargeted facial scraping, and workplace/educational emotion recognition. *(Zero systems permitted at Kaveri FinServe).*
2. **High-Risk (Article 6 & Annex III):** Systems impacting fundamental rights, access to essential private services (creditworthiness), or employment decisions. Subject to Chapter III obligations: Risk Management System (Art. 9), Data Governance (Art. 10), Technical Documentation (Art. 11), Record-Keeping/Logging (Art. 12), Transparency to Deployers (Art. 13), Human Oversight (Art. 14), and Accuracy/Robustness/Cybersecurity (Art. 15).
3. **Limited-Risk (Article 50 - Transparency Obligations):** Conversational chatbots, synthetic content generators, and automated outreach tools requiring clear disclosure at or before first user interaction.
4. **Minimal-Risk:** Fraud anomaly detectors (covered under statutory fraud-prevention exemptions) and internal developer productivity assistants.

---

## 2. System-by-System Statutory Triage

| System ID | System Name | Statutory Citation | Assigned Tier | Mandatory Compliance Obligations & Current Evidence |
| :--- | :--- | :--- | :--- | :--- |
| **AI-SYS-001** | MSME Credit Underwriting Engine | Annex III, Point 5(b) *(Creditworthiness evaluation)* | **High-Risk** | • **Art. 10 (Data Governance):** Audited training/validation splits via Fairness Audit Workbench (`Disparate Impact = 0.86`).<br>• **Art. 13 & 86 (Explainability):** SHAP local feature attributions logged per applicant to support right to explanation.<br>• **Art. 14 (Human Oversight):** Mandatory credit officer review for all rejections and limits > INR 10L. |
| **AI-SYS-002** | TalentScreen Resume Classifier | Annex III, Point 4(a) *(Recruitment & candidate filtering)* | **High-Risk** | • **Art. 9 & 10 (Bias Remediation):** Geographic pin-code feature removed after SHAP proxy audit revealed regional skew; Equalized Odds re-verification underway prior to production release.<br>• **Art. 14 (Human Oversight):** Recruiter sign-off required before any candidate is filtered out. |
| **AI-SYS-003** | KaveriCare Multilingual Support Bot | Article 50(1) *(Direct human-AI interaction)* | **Limited-Risk** | • **Art. 50(1) & 50(5):** Persistent disclosure banner (*"You are chatting with KaveriCare AI Assistant"*) displayed prior to first message across English, Tamil, and Hindi.<br>• **Fallback:** Immediate escalation to human agent on complaint or negative sentiment. |
| **AI-SYS-004** | CreatorReach Campaign Outreach Agent | Article 50(1) & 50(2) *(AI-generated outreach text)* | **Limited-Risk** | • **Art. 50 Transparency:** Outbound pitches clearly identify automated assistance and undergo mandatory human campaign-lead review before dispatch.<br>• **Guardrail:** Deduplication lock prevents repeated automated messaging to the same creator. |
| **AI-SYS-005** | UPI & Card Fraud Anomaly Detector | Annex III, Point 5(b) Exemption *(Fraud detection)* | **Minimal-Risk** | • **Statutory Exemption:** Explicitly carved out from High-Risk credit scoring under Annex III Point 5(b) because it is used strictly to detect financial fraud.<br>• **Control:** Automated soft-blocks reviewed by fraud analysts within 15 minutes. |
| **AI-SYS-006** | DevSec Internal Code Assistant | Recital 27 / Internal Tooling | **Minimal-Risk** | • **Voluntary Governance:** Governed under internal Acceptable Use Policy; Zero-Data-Retention (ZDR) API enforced and peer review mandatory before merging code. |

---

## 3. Article 6(3) Non-High-Risk Exception Check

For systems listed in Annex III (`AI-SYS-001` and `AI-SYS-002`), Kaveri FinServe does **not** claim an Article 6(3) narrow-procedural-task exemption because both models perform substantive profiling of natural persons/sole proprietors that materially influences financial or employment outcomes. Both systems remain strictly governed under full Chapter III High-Risk controls.
