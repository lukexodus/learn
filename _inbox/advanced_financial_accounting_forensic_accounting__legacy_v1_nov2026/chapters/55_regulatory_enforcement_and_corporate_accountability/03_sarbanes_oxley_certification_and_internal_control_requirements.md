## Sarbanes Oxley Certification and Internal Control Requirements


### Overview and Scope

The **Sarbanes-Oxley Act of 2002 (SOX)** created two linked obligations for U.S. public companies:

1. **Certification:** The CEO and CFO personally certify the accuracy of periodic reports and the soundness of the processes behind them (Sections 302 and 906).
2. **Internal control reporting:** Management assesses, and for many issuers an external auditor independently attests to, the effectiveness of **internal control over financial reporting (ICFR)** (Section 404).

For forensic and financial accounting practitioners, these provisions matter because:

- Control failures are a frequent precursor and companion to misstatements, and they carry independent liability for issuers and executives.
- A false certification can support SEC, criminal, and private claims even where the underlying error is modest.
- Control deficiency evaluation requires judgment about likelihood, magnitude, and fraud risk, which is the core of forensic analysis.
- Remediation, look-back reviews, and root cause analysis after a material weakness or restatement are common forensic engagements.

**Scope note:** The framework is U.S.-centric and changes frequently. Several 2026 rule proposals discussed below may or may not be adopted in their proposed form, so verify current rules, filer-status thresholds, and effective dates with counsel before relying on any statement. Legal citations are summarized, and enforcement outcomes vary by facts.

---

### Statutory and Regulatory Framework

| Authority | Subject |
| --- | --- |
| SOX § 302 (15 U.S.C. § 7241); Exchange Act Rules 13a-14(a), 15d-14(a); Reg S-K Item 601(b)(31) | Officer certifications of periodic reports (Exhibit 31) |
| SOX § 906 (18 U.S.C. § 1350); Item 601(b)(32) | Criminal certification of periodic reports (Exhibit 32) |
| SOX § 404(a) (15 U.S.C. § 7262(a)); Reg S-K Item 308(a), (c) | Management's annual report on ICFR; disclosure of changes in ICFR |
| SOX § 404(b); Item 308(b); PCAOB AS 2201 | Auditor attestation on ICFR (integrated audit) |
| Exchange Act Rules 13a-15 and 15d-15 | Maintaining and evaluating disclosure controls and ICFR |
| Exchange Act § 13(b)(2)(A)–(B), § 13(b)(5), § 13(b)(7); Rules 13b2-1, 13b2-2 | Books and records, internal accounting controls, falsification, misleading auditors |
| Reg S-K Item 307 | Disclosure of conclusions on disclosure controls and procedures |
| SOX § 301; Exchange Act Rule 10A-3 | Audit committee independence, authority, complaint procedures |
| SOX § 303 | Improper influence on conduct of audits |
| SOX § 304 (15 U.S.C. § 7243) | Forfeiture of bonuses and profits after misconduct-driven restatement |
| SOX §§ 201–206 | Auditor independence: prohibited services, partner rotation, cooling-off |
| SOX § 407; Item 407(d)(5) | Audit committee financial expert disclosure |
| SOX § 802; 18 U.S.C. §§ 1519, 1520 | Records destruction and retention |
| SOX § 806 (18 U.S.C. § 1514A) | Whistleblower retaliation protection |
| Dodd-Frank § 954; Rule 10D-1 | Compensation recovery policies (listing standards) |
| Dodd-Frank § 989G; JOBS Act of 2012 | Permanent § 404(b) exemption for non-accelerated filers; temporary exemption for emerging growth companies |

**Key SEC guidance:** Release No. 33-8124 (2002, certification and disclosure controls), Release No. 33-8238 (2003, final management report rules), and Release No. 33-8810 (2007, management guidance on assessing ICFR using a top-down, risk-based approach).

---

### Conceptual Foundations

#### Disclosure Controls and Procedures versus ICFR

**Disclosure controls and procedures (DC&P)** are controls designed so that information required in Exchange Act reports is recorded, processed, summarized, and reported within the required time periods, and is communicated to management (including the certifying officers) to allow timely disclosure decisions (Rule 13a-15(e)). **ICFR** is a process designed by or under the supervision of the principal executive and financial officers to provide reasonable assurance about the reliability of financial reporting and the preparation of external financial statements under GAAP (Rule 13a-15(f)).

| Feature | DC&P | ICFR |
| --- | --- | --- |
| Scope | All Exchange Act disclosure (financial and non-financial) | Reliability of financial statements |
| Evaluation by management | Quarterly, with conclusions on effectiveness | Annual assessment, plus quarterly disclosure of material changes |
| Auditor attestation | None | Section 404(b) for covered filers |
| Overlap | ICFR is a subset of DC&P to the extent it supplies financial information | Weaknesses in ICFR often imply DC&P is ineffective |

[Inference] Management usually cannot conclude DC&P are effective while reporting a material weakness in ICFR without a clear explanation, because the weakness affects the reliability of financial information flowing to disclosure decisions.

#### Reasonable Assurance and the Statutory Internal Control Standard

Exchange Act § 13(b)(2)(B) requires issuers to maintain a system of **internal accounting controls** sufficient to provide reasonable assurance that:

1. Transactions are executed in accordance with management's authorization.
2. Transactions are recorded as necessary to prepare GAAP financial statements and maintain accountability for assets.
3. Access to assets is permitted only with management's authorization.
4. Recorded assets are compared with existing assets at reasonable intervals, with differences addressed.

**Reasonable assurance** under § 13(b)(7) means a level of detail and degree of assurance that would satisfy prudent officials in the conduct of their own affairs. Section 13(b)(2)(B) applies to all registrants regardless of size or filer status. It has no scienter element for issuer liability, and it does not depend on a misstatement having occurred. This is why narrowing auditor attestation does not remove the legal duty to maintain effective controls.

#### The COSO Internal Control Framework (2013)

Management must use a suitable, recognized framework. Most issuers use the **COSO 2013 Internal Control: Integrated Framework**, which defines five components and 17 principles.

| Component | Principles |
| --- | --- |
| Control Environment | 1 Integrity and ethical values; 2 Board independence and oversight; 3 Structure, authority, responsibility; 4 Commitment to competence; 5 Accountability |
| Risk Assessment | 6 Suitable objectives; 7 Risk identification and analysis; 8 **Fraud risk assessment**; 9 Significant change assessment |
| Control Activities | 10 Selection of control activities; 11 General controls over technology; 12 Policies and procedures |
| Information and Communication | 13 Quality information; 14 Internal communication; 15 External communication |
| Monitoring Activities | 16 Ongoing and separate evaluations; 17 Evaluation and communication of deficiencies |

A component must be present and functioning, and the components must operate together, for ICFR to be effective.

---

### Certification Requirements

#### Section 302 Certification (Exhibits 31.1 and 31.2)

The principal executive officer and principal financial officer each sign a certification for each annual report (Form 10-K) and quarterly report (Form 10-Q). Foreign private issuers and registered investment companies have parallel certification requirements on their own forms.

| Paragraph | Content | Evidence Typically Supporting the Certification |
| --- | --- | --- |
| 1 | Officer has reviewed the report | Review file, comment history, draft tracking |
| 2 | No untrue statement of material fact or misleading omission | Disclosure committee minutes, legal and technical accounting reviews |
| 3 | Financial statements and other financial information fairly present, in all material respects, financial condition, results of operations, and cash flows | Close process documentation, accounting memos, auditor communications |
| 4(a)–(d) | Officers are responsible for DC&P and ICFR; designed DC&P; designed ICFR (or caused it to be designed); evaluated DC&P and presented conclusions; disclosed changes in ICFR during the quarter that materially affected, or are reasonably likely to materially affect, ICFR | Control matrices, testing results, SOX program reports |
| 5(a)–(b) | Disclosed to the auditors and audit committee all significant deficiencies and material weaknesses, and any fraud (material or not) involving management or employees with a significant role in ICFR | Deficiency log, audit committee presentations, hotline and investigation reports |

**"Fairly present" is not limited to GAAP compliance.** The SEC's 2002 certification release states that the fair presentation standard in paragraph 3 is broader than technical GAAP conformity, so an officer cannot rely solely on the existence of a GAAP-compliant presentation.

**Amendments.** A 10-K/A that includes financial statements requires new certifications. Amendments that omit financial statements use a shortened form. [Verify] Confirm the form of certification for each amendment type.

#### Section 906 Certification (Exhibit 32)

The CEO and CFO certify that the periodic report **fully complies** with the requirements of Exchange Act § 13(a) or § 15(d) and that the information in it **fairly presents, in all material respects**, the financial condition and results of operations of the issuer. Key features:

- **Criminal liability:** Knowing violation carries fines up to $1,000,000 and imprisonment up to 10 years. Willful violation carries fines up to $5,000,000 and imprisonment up to 20 years.
- **Furnished, not filed:** Exhibit 32 is furnished with the report and is not subject to Exchange Act § 18 liability by virtue of being "filed."
- **Mental state:** Liability requires knowledge (or willfulness for the higher tier) that the report did not comply or did not fairly present.

#### Section 302 Compared with Section 906

| Feature | § 302 | § 906 |
| --- | --- | --- |
| Nature | Civil and administrative exposure (SEC enforcement of Rule 13a-14), plus use as evidence in private actions | Criminal statute |
| Subject of certification | Report accuracy, controls, and disclosure to auditors and audit committee | Compliance with § 13(a)/15(d) and fair presentation |
| Mental state for liability | Violation of the rule; SEC need not show scienter to charge a Rule 13a-14 violation [Inference: as with other issuer reporting provisions] | Knowing or willful |
| Filing status | Filed as exhibit | Furnished as exhibit |

#### Liability Patterns

- **SEC enforcement:** The SEC charges Rule 13a-14 violations alongside antifraud and reporting provisions when officers certify reports they knew, or were reckless in not knowing, were false. SEC-recommended remedies can include officer and director bars and compensation clawback.
- **Private litigation:** Courts commonly treat signed certifications as relevant to scienter allegations in securities class actions, and courts have generally declined to recognize a private right of action directly under § 302 or § 906 [Inference: varies by court].
- **Reliance on subordinates:** Executives remain responsible even if they rely on sub-certifications. Sub-certification programs are a common best practice but are not required by statute.
- **Whistleblower dimension:** The paragraph 5(b) fraud-disclosure duty links certification to internal reporting channels.

#### Section 304 Clawback

SOX § 304 requires the CEO and CFO of an issuer that must restate due to **misconduct** to reimburse (1) bonuses and other incentive or equity compensation and (2) profits from stock sales received during the 12 months following first public issuance or filing of the noncompliant document. Courts have held that the executive need not personally have engaged in the misconduct (*SEC v. Jensen*, 835 F.3d 1100 (9th Cir. 2016)). Only the SEC may enforce § 304, and there is no private right of action.

**Refresher: Rule 10D-1 recovery policies.** Under Dodd-Frank § 954 and Rule 10D-1, listing standards require issuers to adopt policies to recover erroneously awarded incentive-based compensation from current and former executive officers after an accounting restatement, on a no-fault, pre-tax basis. This differs from § 304, which requires misconduct and applies only to the CEO and CFO.

---

### Section 404: Internal Control Reporting

#### Management's Report (Section 404(a))

Item 308(a) of Regulation S-K requires management's annual report to include:

1. A statement of management's responsibility for establishing and maintaining adequate ICFR.
2. Identification of the evaluation framework used (generally COSO).
3. Management's assessment of ICFR effectiveness **as of the end of the fiscal year**, including disclosure of any material weaknesses.
4. A statement that the registered public accounting firm has issued an attestation report (if applicable).

Management **cannot conclude ICFR is effective if any material weakness exists**. Management must also disclose in each periodic report any change in ICFR during the most recent quarter that materially affected, or is reasonably likely to materially affect, ICFR (Item 308(c)).

#### Auditor Attestation (Section 404(b)) and PCAOB AS 2201

PCAOB Auditing Standard 2201 governs the **integrated audit**, in which the auditor performs an audit of financial statements and an audit of ICFR together. Key features:

- **Direct opinion on ICFR effectiveness** (the auditor does not opine on management's process).
- **Top-down, risk-based approach:** Start with entity-level controls, identify significant accounts and relevant assertions, and focus on controls that address meaningful risks, including fraud risk.
- **Walkthroughs and testing of design and operating effectiveness.**
- **Use of the work of others** (internal audit, management testing) with attention to competence and objectivity.
- **Indicators of material weakness** include identification of fraud by senior management, restatement of previously issued financial statements to correct a material misstatement, a material misstatement the company's controls did not detect, and ineffective audit committee oversight.
- **Reporting:** The ICFR opinion is unqualified only if no material weaknesses exist. Otherwise the opinion is adverse, and scope limitations can lead to a disclaimer.

The PCAOB's published standards listing shows AS 2201 among the standards with conforming amendments effective December 15, 2026, tied to the new quality control standard. [Inference] Check whether the conforming changes alter engagement-level procedures or only cross-references.

#### Who Is Covered: Current Rules and 2026 Proposals

| Filer Category (Current Rules) | Public Float | Management Report (404(a)) | Auditor Attestation (404(b)) |
| --- | --- | --- | --- |
| Large accelerated filer | $700 million or more | Required | Required |
| Accelerated filer | $75 million to under $700 million, excluding companies with annual revenue under $100 million that qualify as smaller reporting companies | Required | Required |
| Non-accelerated filer (including smaller reporting companies under the revenue test) | Under $75 million, or $75 million to under $700 million with revenue under $100 million | Required | Exempt |
| Emerging growth company | Up to five years after IPO, subject to loss-of-status triggers | Required after the initial transition period | Exempt while EGC status lasts |
| Newly public company | First annual report after IPO | Not required in the first annual report | Not required in the first annual report |

**May 2026 filer status proposal.**

- On May 19, 2026, the SEC issued proposed rules to overhaul the public-company reporting framework, including the accelerated filer and smaller reporting company categories. [deloitte](https://dart.deloitte.com/USDART/home/publications/deloitte/heads-up/2026/sec-proposes-public-company-reporting-framework?id=us)
- The proposal would leave two principal classifications, large accelerated filer and non-accelerated filer, and would raise the large accelerated filer public float threshold from $700 million to $2 billion. [wsgr](https://www.wsgr.com/en/insights/sec-proposes-streamlining-filer-status-framework-and-broadening-availability-of-scaled-disclosures.html)
- Large accelerated filer status would also require 60 months of Exchange Act reporting history, and Section 404(b) attestation would be limited to large accelerated filers, so newly public companies generally could not face attestation during their first five years. [nortonrosefulbright](https://www.nortonrosefulbright.com/en/knowledge/publications/8d952328/sec-proposes-significant-reforms-to-registered-offering-and-public-company-reporting-frameworks)
- Under the SEC's fact sheet, only 19.2% of current reporting companies would qualify as large accelerated filers (down from 35.4%), with the rest becoming non-accelerated filers exempt from auditor attestation. [uniqus](https://uniqus.com/?p=55294)
- Management's Section 404(a) assessment would stay in place for all filers, and the comment period ended July 20, 2026. [frazierdeeter](https://frazierdeeter.com/?p=6132)
- Even without 404(b), the auditor would still perform the financial statement audit and consider ICFR as part of it. What would disappear is the separate attestation opinion. [uniqus](https://uniqus.com/?p=55294)
- One late-2026 source reported that the rulemaking docket still listed the proposal as a proposed rule, with no final rule or compliance date. [Inference] Commentators suggested final rules could be adopted by the end of 2026. Treat the proposal as not in force until adopted, and verify its status. [governancedocs](https://governancedocs.com/sec-filer-status-changes/)[finrep](https://www.finrep.ai/blog/sec-accelerated-filer-requirements-2026-rules-thresholds-and-the-proposed-overha)

**May 2026 semiannual reporting proposal.**

- On May 5, 2026, the SEC proposed allowing domestic public companies to elect one semiannual report on a new Form 10-S in place of three quarterly Forms 10-Q. [securities-law-blog](https://securities-law-blog.com/2026/05/19/sec-proposes-semi-annual-reporting/)
- CEO and CFO certifications and disclosure of changes in ICFR would continue to apply. [jdsupra](https://www.jdsupra.com/legalnews/sec-proposes-amendments-to-permit-2832195/)
- The election would be optional, made annually on the Form 10-K cover page, and reversible. [carltonfields](https://www.carltonfields.com/insights/publications/2026/sec-proposes-optional-semiannual-reporting-for-public-companies)
- The comment period ended July 6, 2026, and one law firm summary reported that a majority of submitted comments opposed the framework. [manatt](https://www.manatt.com/insights/newsletters/client-alert/sec-proposes-optional-semiannual-reporting-for-public-companies-in-make-ipos-great-again-agenda)
- [Inference] If adopted, semiannual filers would give fewer interim certifications, and disclosure committee and sub-certification calendars would need recalibration. Confirm the final text before redesigning processes.

#### Evaluating Control Deficiencies

Definitions (Exchange Act Rule 12b-2; PCAOB AS 2201):

| Term | Meaning |
| --- | --- |
| Control deficiency | A control's design or operation does not allow management or employees, in the normal course of performing assigned functions, to prevent or detect misstatements on a timely basis |
| Significant deficiency | A deficiency, or combination, less severe than a material weakness yet important enough to merit the attention of those responsible for oversight of financial reporting |
| Material weakness | A deficiency, or combination, such that there is a **reasonable possibility** that a material misstatement of the annual or interim financial statements will not be prevented or detected on a timely basis |

Severity depends on (1) whether there is a reasonable possibility the control will fail to prevent or detect a misstatement, and (2) the magnitude of the potential misstatement, **not whether a misstatement actually occurred**. Evaluators must:

- Aggregate deficiencies affecting the same account, assertion, or component.
- Consider compensating controls only if they operate at a level of precision that would prevent or detect a material misstatement.
- Treat any identified fraud by senior management, regardless of amount, as a strong indicator of a material weakness.
- Assess risk factors such as account susceptibility to fraud, subjectivity, interaction with other controls, and the number of transactions affected.

```mermaid
flowchart TD
    A["Control deficiency identified"] --> B{"Reasonable possibility the control fails to prevent or detect a misstatement?"}
    B -- "No" --> C["Control deficiency: document and monitor"]
    B -- "Yes" --> D["Estimate magnitude of potential misstatement, including aggregated deficiencies"]
    D --> E{"Reasonably possible that a material misstatement could occur and not be caught?"}
    E -- "Yes" --> F["Material weakness: management cannot conclude ICFR effective"]
    E -- "No" --> G{"Important enough to merit attention of those overseeing reporting?"}
    G -- "Yes" --> H["Significant deficiency: report to audit committee and auditor"]
    G -- "No" --> C
    F --> I["Disclose, remediate, retest, and consider restatement implications"]
```

#### Control Design and Testing Elements

| Area | Examples of Key Controls | Typical Failure Points |
| --- | --- | --- |
| Entity-level | Tone at the top, code of conduct, anti-fraud program, whistleblower hotline, audit committee oversight | Executive override, unaddressed hotline complaints |
| Period-end close | Account reconciliations, journal entry review and approval, consolidation, top-side adjustments | Manual overrides, unreviewed spreadsheets, late adjustments |
| Revenue | Contract review, cutoff, credit memo approval, price changes | Side agreements, nonstandard terms, bypassed approvals |
| Estimates | Reserve, impairment, fair value, and tax provision reviews (management review controls) | Insufficient precision of review, unsupported assumptions |
| Information technology general controls (ITGCs) | Access management, change management, operations, backup | Excessive privileged access, unauthorized changes |
| Information produced by the entity (IPE) | Completeness and accuracy checks for reports used in controls | Unvalidated report logic |
| Service organizations | SOC 1 Type 2 report review, complementary user entity controls | Unreviewed exceptions, unmapped controls |
| End-user computing | Spreadsheet change control, input and formula protection | Hardcoded overrides, version-control gaps |

**Illustrative testing sample guidelines.** Practice ranges vary by firm and risk and are not regulatory requirements:

| Control Frequency | Common Sample Range |
| --- | --- |
| Annual | 1 |
| Quarterly | 2 |
| Monthly | 2 to 5 |
| Weekly | 5 to 15 |
| Daily | 20 to 40 |
| Multiple times per day | 25 to 60 |

Probability of detecting at least one deviation, given sample size $n$ and a true deviation rate $p$:

$$P_{detect} = 1 - (1 - p)^{n}$$

Small samples have limited power to detect low deviation rates, which is why judgment and risk drive the extent of testing.

---

### Roles and Governance

| Party | Responsibility |
| --- | --- |
| CEO and CFO | Certify reports, establish and maintain DC&P and ICFR, disclose deficiencies and fraud to auditors and audit committee |
| Disclosure committee | Not required by statute, but widely used to review draft filings, evaluate disclosure judgments, and support certifications |
| Control owners and sub-certifiers | Perform and attest to controls and raise exceptions |
| Internal audit | Independent testing and monitoring, often supports management's assessment (COSO monitoring principle 16–17) |
| Audit committee | Oversees financial reporting and the external auditor, establishes complaint procedures (Rule 10A-3), oversees remediation |
| External auditor | Financial statement audit and, where required, ICFR audit; communications with the audit committee; independence constraints under SOX §§ 201–206 |
| PCAOB | Sets auditing standards, inspects firms, disciplines auditors |
| SEC | Rulemaking, filing review, enforcement of reporting, controls, and certification provisions |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" aria-label="Certification and control reporting chain (svg_diagram)">
<title>Certification and Control Reporting Chain (svg_diagram)</title>
<rect x="0" y="0" width="760" height="270" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Certification and Control Reporting Chain (svg_diagram)</text>
<rect x="20" y="70" width="120" height="84" rx="8" fill="#e8f0fe" stroke="#1a56b0" />
<text x="80" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Control owners</text>
<text x="80" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">perform controls</text>
<text x="80" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">sub-certifications</text>
<rect x="170" y="70" width="120" height="84" rx="8" fill="#e8f0fe" stroke="#1a56b0" />
<text x="230" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Disclosure</text>
<text x="230" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">committee</text>
<text x="230" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">and SOX program</text>
<rect x="320" y="70" width="120" height="84" rx="8" fill="#fff4e0" stroke="#b06a1a" />
<text x="380" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">CEO and CFO</text>
<text x="380" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Section 302 and 906</text>
<text x="380" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">certifications</text>
<rect x="470" y="70" width="120" height="84" rx="8" fill="#fff4e0" stroke="#b06a1a" />
<text x="530" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Audit committee</text>
<text x="530" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">oversight and</text>
<text x="530" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">auditor dialogue</text>
<rect x="620" y="70" width="120" height="84" rx="8" fill="#e9f7e9" stroke="#2a7a2a" />
<text x="680" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Filing and audit</text>
<text x="680" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">10-K or 10-Q,</text>
<text x="680" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">auditor ICFR opinion</text>
<line x1="140" y1="112" x2="168" y2="112" stroke="#444444" stroke-width="2" marker-end="url(#soxArrow)" />
<line x1="290" y1="112" x2="318" y2="112" stroke="#444444" stroke-width="2" marker-end="url(#soxArrow)" />
<line x1="440" y1="112" x2="468" y2="112" stroke="#444444" stroke-width="2" marker-end="url(#soxArrow)" />
<line x1="590" y1="112" x2="618" y2="112" stroke="#444444" stroke-width="2" marker-end="url(#soxArrow)" />

<text x="80" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Quarterly</text>

<text x="230" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Before filing</text>

<text x="380" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Each report</text>

<text x="530" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Each quarter</text>

<text x="680" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Annual attestation</text>

<text x="380" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#555555`">Deficiencies and fraud flow upward; paragraph 5 disclosures go to the audit committee and auditor.</text>

</svg>

---

### The Annual Assessment Cycle

```mermaid
flowchart LR
    A["Scoping: materiality, significant accounts, locations"] --> B["Risk assessment: fraud risk, relevant assertions"]
    B --> C["Document processes and key controls"]
    C --> D["Evaluate design effectiveness: walkthroughs"]
    D --> E["Test operating effectiveness: interim and roll-forward"]
    E --> F["Evaluate deficiencies: aggregate, compensating controls"]
    F --> G["Remediate and retest"]
    G --> H["Management conclusion and report (404 a)"]
    H --> I["Auditor ICFR opinion where required (404 b)"]
    I --> J["Certifications and audit committee reporting"]
    F -. "Material weakness" .-> K["Disclose and report change in ICFR"]
```

---

### Enforcement, Liability, and Current Developments

#### Common Charging Theories

| Theory | Provisions | Notes |
| --- | --- | --- |
| Failure to maintain internal accounting controls | Exchange Act § 13(b)(2)(B) | Issuer liability without scienter; need not show a misstatement |
| Failure to maintain DC&P or ICFR | Rules 13a-15(a), 15d-15(a) | Often charged with other reporting violations |
| False or unsupported management ICFR conclusion | § 13(a), Item 308 | Concluding "effective" despite known material weaknesses |
| False certification | Rule 13a-14(a) | Officer liability, often with antifraud and Rule 13b2-1 |
| Falsifying records, circumventing controls | § 13(b)(5), Rule 13b2-1 | Individual liability |
| Misleading auditors | Rule 13b2-2 | Officers and directors |
| Compensation recovery | SOX § 304 | CEO and CFO, SEC action only |
| Auditor failures on ICFR audits | Rule 102(e) of the Rules of Practice, PCAOB rules | Evidence, scoping, and skepticism failures |
| Criminal | 18 U.S.C. § 1350 (§ 906), § 1348, § 1519 | Knowing or willful conduct |

**Refresher: Rule 102(e).** Rule 102(e) lets the SEC censure, suspend, or bar accountants and attorneys from practicing before it, including for improper professional conduct in audits.

#### Whistleblower and Retaliation

SOX § 806 protects employees of public companies who report suspected securities or fraud violations internally or to authorities. In *Murray v. UBS Securities*, 601 U.S. 23 (2024), the Supreme Court held that a § 806 plaintiff need not prove retaliatory intent and need only show the protected activity was a contributing factor. Dodd-Frank anti-retaliation protection requires reporting to the SEC (*Digital Realty Trust v. Somers*, 583 U.S. 149 (2018)).

#### Current Enforcement and Standards Developments

- On August 5, 2026, the SEC announced a Financial Reporting and Accounting Unit within the Division of Enforcement focused on accounting and financial reporting fraud as well as accounting and auditing misconduct. Reporting indicates that in March 2026 the SEC posted supervisory positions in a newly formed SOX group within Enforcement. One commentary reads the new unit as signaling tougher enforcement of accounting fraud, auditor misconduct, and SOX violations. [Unverified] Confirm how the SOX group and the new unit divide responsibilities. [SEC Establishes New Accounting Fraud Unit: What Public Companies, Auditors, and Executives Need to Know +2](https://www.quarles.com/newsroom/publications/sec-establishes-new-accounting-fraud-unit-what-public-companies-auditors-and-executives-need-to-know)
- The PCAOB adopted amendments to its quality control standard QC 1000 in September 2026 without changing the December 15, 2026 effective date. The SEC approved the targeted amendments, and the effective date remains December 15, 2026. Because audit firm quality control affects ICFR audit performance, firms are expected to be implementing QC 1000 systems during the next audit cycle. [pcaobus](https://pcaobus.org/news-events/news-releases/news-release-detail/pcaob-adopts-amendments-to-its-quality-control-standard)[pcaobus](https://pcaobus.org/news-events/news-releases/news-release-detail/pcaob-chairman-logothetis-statement-on-sec-approval-of-amendments-to-qc-1000)
- **Cybersecurity and controls.** A federal district court in 2024 declined to read "internal accounting controls" to cover cybersecurity controls in an SEC case. [Unverified] Subsequent history of that case and how courts treat the issue elsewhere should be verified before relying on it.

---

### Forensic Accounting Applications

| Task | Application |
| --- | --- |
| Fraud risk assessment | Map fraud schemes to controls (COSO principle 8), identify override opportunities, and test management review controls for precision |
| Deficiency evaluation support | Quantify potential misstatement exposure, aggregate related deficiencies, and assess compensating control precision |
| Root cause analysis after a material weakness or restatement | Determine whether the cause was design, operation, competence, culture, systems, or deliberate override |
| Independent investigation | When the audit committee commissions an investigation, forensic accountants reconstruct transactions, test journal entries, and review communications, with counsel directing the work for privilege |
| Look-back reviews | Re-examine prior periods for similar errors and quantify cumulative effects |
| Remediation validation | Test whether remediated controls operate over a sufficient period and at sufficient frequency |
| Certification support and defense | Reconstruct what certifying officers knew, what sub-certifications said, and how deficiencies were reported (paragraph 5) |
| Expert testimony | Assess whether controls met "reasonable assurance" and whether deficiencies were reasonably possible to cause material misstatement |
| Data analytics | Journal entry testing (unusual users, timing, round amounts, post-close entries), segregation-of-duties conflict analysis, access log review |

**Root cause analysis steps:** (1) define the failure event and period, (2) trace the control path from transaction to financial statement, (3) interview control owners and reviewers, (4) test whether the control was designed to detect the specific error, (5) identify why it did not operate, (6) assess whether the cause was isolated or systemic, (7) link to culture, incentives, and resources, (8) design and validate remediation.

---

### Worked Examples

#### Worked Example 1: Aggregating Deficiencies to a Material Weakness

**Facts:** Overall financial statement materiality is 5% of pre-tax income of $60 million, or $3.0 million. Two deficiencies affect revenue:

| Deficiency | Description | Potential Misstatement |
| --- | --- | --- |
| A | Credit memos above a threshold approved by one person without independent review | $1.8 million |
| B | Revenue cutoff review performed without verifying shipping documents | $1.5 million |

| Evaluation | Amount | Result |
| --- | --- | --- |
| A alone | $1.8M vs. $3.0M materiality | Significant deficiency |
| B alone | $1.5M vs. $3.0M materiality | Significant deficiency |
| A + B (same account and assertion) | $3.3M vs. $3.0M materiality | Reasonably possible material misstatement: **material weakness** |

**Conclusion:** Neither deficiency alone reaches materiality, but the combination affecting the same account does. Unless a compensating control operates at sufficient precision, management cannot conclude ICFR is effective, and the certifying officers must disclose the weakness to the auditors and audit committee under paragraph 5 of the certification.

#### Worked Example 2: Power of Small Control Test Samples

**Facts:** Test whether a sample would detect a control that fails at a given true rate.

| Sample Size | True Deviation Rate 2% | True Deviation Rate 10% |
| --- | --- | --- |
| 5 | $1 - 0.98^{5} \approx 9.6\%$ | $1 - 0.90^{5} \approx 41.0\%$ |
| 25 | $1 - 0.98^{25} \approx 39.7\%$ | $1 - 0.90^{25} \approx 92.8\%$ |

**Conclusion:** A sample of five misses a 10% failure rate more than half the time. Testing extent should rise with risk and with the frequency of the control, and the absence of observed deviations in a small sample is weak evidence that deviations are rare.

#### Worked Example 3: Effect of the 2026 Filer Status Proposal on Attestation Coverage

**Facts:** The SEC fact sheet figures reported by commentators indicate 35.4% of reporting companies are currently large accelerated filers and 19.2% would be under the proposal. One commentary reports percentages computed on a base of 5,976 registrants. [Inference] The arithmetic below uses that base for illustration and is not an SEC estimate.

| Measure | Calculation | Result |
| --- | --- | --- |
| Current large accelerated filers | 35.4% × 5,976 | about 2,116 |
| Large accelerated filers under proposal | 19.2% × 5,976 | about 1,147 |
| Difference | 2,116 − 1,147 | about 968 registrants |

**Conclusion:** If the proposal were adopted as proposed and attestation applied only to large accelerated filers, roughly 970 fewer companies of that base would face a separate 404(b) opinion. They would still need management's 404(a) assessment, Section 302 and 906 certifications, DC&P, and § 13(b)(2)(B) internal accounting controls.

---

### Code Example

**Example**

A simplified filer-status comparison for Section 404(b) coverage under current and proposed thresholds, a deficiency aggregation helper, and a sample-detection probability calculator. The filer-status function ignores seasoning details, two-year tests, transition rules, and EGC status, so it is for illustration and not compliance determinations.

```python
def current_status(float_m, revenue_m, months_reporting):
    if months_reporting < 12:
        return "NAF"
    if float_m >= 700:
        return "LAF"
    if 75 <= float_m < 700 and revenue_m >= 100:
        return "AF"
    return "NAF"

def proposed_status(float_m, months_reporting):
    return "LAF" if (float_m >= 2000 and months_reporting >= 60) else "NAF"

companies = {
    "A": dict(float_m=3000, revenue_m=900, months=120),
    "B": dict(float_m=1200, revenue_m=400, months=90),
    "C": dict(float_m=300,  revenue_m=250, months=80),
    "D": dict(float_m=400,  revenue_m=60,  months=60),
    "E": dict(float_m=2500, revenue_m=700, months=24),
}

for name, c in companies.items():
    cur = current_status(c["float_m"], c["revenue_m"], c["months"])
    prop = proposed_status(c["float_m"], c["months"])
    cur_req = cur in ("LAF", "AF")
    prop_req = prop == "LAF"
    print(f"{name}: current={cur} 404(b)={cur_req} | proposed={prop} 404(b)={prop_req}")

def classify(potential_misstatement, materiality, sd_fraction=0.25):
    """Illustrative thresholds only; real evaluation is judgment-based."""
    if potential_misstatement >= materiality:
        return "material weakness"
    if potential_misstatement >= sd_fraction * materiality:
        return "significant deficiency"
    return "control deficiency"

materiality = 3.0
a, b = 1.8, 1.5
print(f"A alone: {classify(a, materiality)}")
print(f"B alone: {classify(b, materiality)}")
print(f"A + B combined: {classify(a + b, materiality)}")

for n in (5, 25):
    for p in (0.02, 0.10):
        print(f"n={n}, true deviation rate={p:.0%}: P(detect >=1)={1 - (1 - p) ** n:.1%}")
```

**Output**

```plaintext
A: current=LAF 404(b)=True | proposed=LAF 404(b)=True
B: current=LAF 404(b)=True | proposed=NAF 404(b)=False
C: current=AF 404(b)=True | proposed=NAF 404(b)=False
D: current=NAF 404(b)=False | proposed=NAF 404(b)=False
E: current=LAF 404(b)=True | proposed=NAF 404(b)=False
A alone: significant deficiency
B alone: significant deficiency
A + B combined: material weakness
n=5, true deviation rate=2%: P(detect >=1)=9.6%
n=5, true deviation rate=10%: P(detect >=1)=41.0%
n=25, true deviation rate=2%: P(detect >=1)=39.7%
n=25, true deviation rate=10%: P(detect >=1)=92.8%
```

Company E illustrates the proposed five-year seasoning rule, which would remove attestation for a recent IPO regardless of float. Company D shows a revenue-test smaller company that is exempt under current rules as well.

---

### Practitioner Cautions

- A narrower 404(b) scope does not narrow the legal duty to maintain internal accounting controls (§ 13(b)(2)(B)), to maintain DC&P, to provide management's 404(a) assessment, or to certify under §§ 302 and 906.
- Certification risk concentrates in paragraphs 3 (fair presentation) and 5 (disclosure of deficiencies and fraud), where documentation of what the officers knew and when matters.
- Management review controls are a frequent source of deficiencies because precision, completeness of inputs, and evidence of review are hard to demonstrate.
- Sub-certifications can create a record. Unreviewed exceptions, boilerplate responses, and late certifications can be used against officers.
- Behavior of enforcement and standards can shift with leadership, rulemaking, and court decisions, so confirm current positions before advising.

---

**Key Points**

- SOX pairs personal officer accountability (Sections 302 and 906) with institutional control reporting (Section 404). Both depend on effective ICFR and disclosure controls.
- Section 302 covers report accuracy, controls, and disclosure of deficiencies and fraud to auditors and the audit committee. Section 906 adds criminal exposure for knowing or willful false certifications.
- Management must assess ICFR annually using a suitable framework (generally COSO 2013), and cannot conclude ICFR is effective if a material weakness exists. Auditor attestation under 404(b) and PCAOB AS 2201 currently applies to accelerated and large accelerated filers.
- Deficiency severity turns on reasonable possibility and potential magnitude, with aggregation and compensating control precision as key judgments.
- The SEC's May 2026 filer status proposal would restrict 404(b) attestation to large accelerated filers with a $2 billion float and five years of reporting history, while leaving management's assessment, certifications, and statutory internal accounting controls in place. It was still a proposal in the latest sources reviewed.
- The SEC's May 2026 semiannual reporting proposal would let issuers elect Form 10-S in place of Forms 10-Q, with certifications and ICFR change disclosures continuing. Its adoption and final form remain open.
- Enforcement uses controls and certification provisions even without a misstatement, and the SEC's new accounting-focused unit and SOX group point to continued attention.
- Forensic accountants contribute through fraud risk assessment, deficiency evaluation, root cause analysis, investigations, remediation validation, and expert testimony.

**Related Topics**

- COSO Internal Control Framework implementation and fraud risk management
- PCAOB auditing standards, inspections, and AS 2201 integrated audits
- Financial statement restatements and error correction (ASC 250)
- Management review control design and precision
- IT general controls, automated controls, and AI in financial reporting
- Audit committee governance and Rule 10A-3 complaint procedures
- SOX § 304 and Rule 10D-1 compensation recovery
- SEC filer status, semiannual reporting, and emerging growth company rules
- Whistleblower programs and SOX § 806 retaliation claims
- Auditor independence and non-audit services (SOX §§ 201–206)
- Internal investigations and privilege management
- Cybersecurity disclosure and its relationship to disclosure controls