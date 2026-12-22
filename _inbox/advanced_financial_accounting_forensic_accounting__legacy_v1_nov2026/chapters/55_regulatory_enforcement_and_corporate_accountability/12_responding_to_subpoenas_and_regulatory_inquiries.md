## Responding to Subpoenas and Regulatory Inquiries


Corporate finance, accounting, and compliance teams routinely receive compulsory demands and informal requests from enforcement authorities. These include the US Securities and Exchange Commission (SEC), the US Department of Justice (DOJ), grand juries, and the Public Company Accounting Oversight Board (PCAOB). In the UK they include the Serious Fraud Office (SFO), the Financial Conduct Authority (FCA), and the Financial Reporting Council (FRC). How an organisation handles the first days of a request often decides its eventual exposure, its cooperation credit, and the accuracy of its financial statements.

This reference covers request types, immediate triage, evidence preservation, scoping and production, privilege, individual rights, cooperation and resolution, and financial reporting consequences. The position is stated as of 17 November 2026. Agency policies are changing, and some items below are policies rather than law. Verify current primary sources. This is educational material, not legal advice.

**Key Points**

- Treat every authority request as potentially adversarial, even if it is labelled "voluntary" or "informal."
- Preserve evidence before anything else. Destruction after notice can create liability that is worse than the underlying conduct.
- Route communications through counsel, and use counsel to retain forensic accountants so that analytical work product has the best chance of privilege protection.
- Production quality (completeness, reconciliation, defensible methodology) is itself an evidentiary matter and a cooperation signal.
- Accounting consequences (loss contingencies, disclosures, internal control evaluation, auditor communications) run in parallel with the legal response and have their own deadlines.

### Taxonomy of Requests

Not every request carries the same compulsion. Identify the issuer, legal authority, scope, and return date first.

| Request | Issuer and authority | Compulsion | Key response points |
| --- | --- | --- | --- |
| Voluntary or informal request | SEC staff, FCA supervisors, DOJ prosecutors | None legally, but refusal is noted | Treat as potentially leading to compulsory process. Cooperation is evaluated. |
| SEC formal-order subpoena | SEC under Exchange Act s21(b) after a formal order of investigation | Enforceable in federal court | Review the formal order for scope. Testimony and documents may be sought. |
| Grand jury subpoena | Federal grand jury (Fed. R. Crim. P. 17 and 6) | Enforceable by court, contempt | Criminal exposure is likely. Secrecy rules bind the government, not the recipient. |
| Civil Investigative Demand (CID) | DOJ (for example, False Claims Act) and certain agencies | Enforceable by court petition | Petition to modify or set aside has short deadlines. |
| PCAOB request | PCAOB under Sarbanes-Oxley s105 | Registered firms must comply | Principally affects audit firms and their clients' information. |
| Civil litigation subpoena (third party) | Court-issued, Rule 45 | Enforceable by court | May be used by private parties to reach regulator-related material. |
| SFO section 2 notice | SFO under Criminal Justice Act 1987 s2 | Criminal offence not to comply, subject to privilege | Can compel documents and answers. Statements are use-restricted in later criminal proceedings. |
| FCA information requirements and investigations | FCA under FSMA ss165–168 | Failure to comply can be an offence or contempt | Skilled person reports (s166) and appointed investigators are separate tools. |
| FRC information requests | FRC under the Audit Enforcement Procedure and professional schemes | Compelled for auditors and members within its jurisdiction | Routes include Constructive Engagement and formal investigation. |

### Current Enforcement Posture

**United States: SEC.** On 24 February 2026 the SEC announced major updates to its Enforcement Manual, incorporating reforms announced the previous year, including Wells process changes, simultaneous consideration of settlement offers and waiver requests, and updates to the formal order process. A "Formal Order" is the Commission document that authorises staff to issue subpoenas for documents and testimony. Before a formal order, staff is limited to voluntary requests. Staff must now describe the conduct and potential violations in a memo, obtain Director's Office approval, and submit the proposed formal order to the full Commission for a vote. Subpoena authority exists only after Commission approval. The Manual also addresses less formal "Matters Under Inquiry" that precede full investigations. [updated sec enforcement manual emphasizes engagement and transparency +3](https://investigations.cooley.com/2026/02/27/updated-sec-enforcement-manual-emphasizes-engagement-and-transparency/)

The "Wells process" is the stage where staff tells a potential respondent it has preliminarily decided to recommend enforcement and invites a written response. The revised Manual sets a default four-week period for a Wells submission, up from two weeks. It also tells staff to inform recipients of the "salient, probative evidence" gathered. Settlement offers must now be made in a separate document. The Manual also incorporates a June 2025 policy on criminal referrals to DOJ issued under Executive Order 14294. The Manual is internal guidance and does not have the force of law, and its practical effect depends on implementation by staff. [SEC Revises Enforcement Manual for the First Time Since 2017 +4](https://www.afslaw.com/perspectives/alerts/sec-revises-enforcement-manual-the-first-time-2017)

**United States: DOJ.** On 10 March 2026 the DOJ released its first department-wide Corporate Enforcement and Voluntary Self-Disclosure Policy (CEP), covering all corporate criminal matters except antitrust and superseding component-specific policies. It provides for declination where a company self-discloses, fully cooperates, timely remediates, and no aggravating circumstances exist. It also covers "near miss" cases, where full cooperation and remediation occur but the disclosure did not qualify as voluntary or aggravating factors exist. The policy discusses a maximum fine reduction of 50% off the Sentencing Guidelines range for non-declination outcomes. It also warns that companies that delay investigation, disclosure, and remediation after a credible whistleblower report may lose eligibility for declination. [Department of Justice Issues First Department-Wide Corporate Criminal Enforcement and Voluntary Self-Disclosure Policy +4](https://www.jdsupra.com/legalnews/department-of-justice-issues-first-8143249/)

**United Kingdom.** The SFO's October 2026 guidance update lets a company's lawyers contact the SFO's Director of Legal Services directly before making a formal self-report. The self-report threshold remains reasonable suspicion of wrongdoing. A Deferred Prosecution Agreement (DPA), meaning a court-supervised settlement where charges are filed then suspended on agreed terms, remains discretionary. The FCA generally announces investigations into regulated firms only in exceptional circumstances. It can reactively confirm investigations already in the public domain, and can announce investigations without naming firms. The FRC's revised Audit Enforcement Procedure (in force 1 July 2026) includes Constructive Engagement and Published Constructive Engagement, which carry no sanctions, and an Accelerated Procedure that can lead to sanctions. [sfo introduces a new self reporting channel and consults on a whistleblower reward scheme +3](https://www.regulationtomorrow.com/2026/10/sfo-introduces-a-new-self-reporting-channel-and-consults-on-a-whistleblower-reward-scheme/)

### Response Workflow

```mermaid
flowchart TD
    A["Request received"] --> B["Authenticate request and log receipt"]
    B --> C["Escalate to General Counsel and outside counsel"]
    C --> D["Issue legal hold and freeze auto-deletion"]
    D --> E{"Compulsory or voluntary?"}
    E -->|"Compulsory"| F["Calendar return date and challenge deadlines"]
    E -->|"Voluntary"| G["Treat as potentially compulsory; set scope dialogue"]
    F --> H["Retain forensic accountants through counsel"]
    G --> H
    H --> I["Scope, custodians, data map, negotiate with authority"]
    I --> J["Collect, process, review, privilege log"]
    J --> K["Reconcile completeness, quality control, produce on rolling basis"]
    K --> L{"Accounting and disclosure impact?"}
    L -->|"Yes"| M["Loss contingency, disclosure, internal control, auditor communication"]
    L -->|"No"| N["Monitor and maintain hold"]
    M --> O["Cooperation, remediation, resolution strategy"]
    N --> O
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="780" height="250" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Response Timeline (svg_diagram)</title>
<rect x="0" y="0" width="780" height="250" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Response Timeline (svg_diagram)</text>
<line x1="40" y1="110" x2="740" y2="110" stroke="#444444" stroke-width="2" />
<circle cx="70" cy="110" r="8" fill="#a03a63" />
<circle cx="220" cy="110" r="8" fill="#a03a63" />
<circle cx="400" cy="110" r="8" fill="#a03a63" />
<circle cx="570" cy="110" r="8" fill="#a03a63" />
<circle cx="710" cy="110" r="8" fill="#a03a63" />
<text x="70" y="90" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Hours 0-24</text>
<text x="70" y="140" text-anchor="middle" font-size="11" fill="#111111">Authenticate</text>
<text x="70" y="156" text-anchor="middle" font-size="11" fill="#111111">Escalate</text>
<text x="70" y="172" text-anchor="middle" font-size="11" fill="#111111">Legal hold</text>
<text x="220" y="90" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Days 2-7</text>
<text x="220" y="140" text-anchor="middle" font-size="11" fill="#111111">Data mapping</text>
<text x="220" y="156" text-anchor="middle" font-size="11" fill="#111111">Counsel and</text>
<text x="220" y="172" text-anchor="middle" font-size="11" fill="#111111">forensic retention</text>
<text x="400" y="90" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Weeks 2-4</text>
<text x="400" y="140" text-anchor="middle" font-size="11" fill="#111111">Scope negotiation</text>
<text x="400" y="156" text-anchor="middle" font-size="11" fill="#111111">First rolling</text>
<text x="400" y="172" text-anchor="middle" font-size="11" fill="#111111">production</text>
<text x="570" y="90" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Months 2-6</text>
<text x="570" y="140" text-anchor="middle" font-size="11" fill="#111111">Review, testimony,</text>
<text x="570" y="156" text-anchor="middle" font-size="11" fill="#111111">interim reporting,</text>
<text x="570" y="172" text-anchor="middle" font-size="11" fill="#111111">auditor updates</text>
<text x="710" y="90" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Ongoing</text>
<text x="710" y="140" text-anchor="middle" font-size="11" fill="#111111">Resolution,</text>
<text x="710" y="156" text-anchor="middle" font-size="11" fill="#111111">remediation,</text>
<text x="710" y="172" text-anchor="middle" font-size="11" fill="#111111">disclosure</text>
<text x="390" y="220" text-anchor="middle" font-size="11" fill="#555555">Illustrative sequence only; actual deadlines are set by the request and applicable law.</text>
</svg>

### First 72 Hours: Triage

1. **Authenticate and log.** Record the issuer, statute, scope, return date, recipient, and delivery method. Confirm authenticity independently by calling the agency through a publicly listed number, since fraudulent "subpoenas" exist.
2. **Escalate.** Notify the General Counsel and Chief Compliance Officer, and engage outside counsel experienced with the relevant authority. Do not answer substantive questions informally, including calls to employees' homes.
3. **Issue a legal hold.** Preservation duties are triggered by the request and often earlier, when an investigation is reasonably anticipated. See the next section.
4. **Establish the privilege structure.** Counsel should direct the internal review and retain forensic accountants. Consider whether a board or audit committee special committee should oversee the response, particularly where senior management may be implicated.
5. **Assess disclosure and insurance.** Evaluate securities-law disclosure, loss-contingency accounting, directors and officers (D&O) insurance notice, and lender covenant notifications.
6. **Set communications rules.** Limit written commentary, avoid speculation in email or chat, and designate a single point of contact for the authority.
7. **Address individuals.** Identify employees who may need separate counsel, review indemnification and advancement obligations, and ensure employees are told, without any suggestion of retaliation, that they may speak with regulators.

### Legal Hold and Evidence Preservation

A legal hold is a written instruction to suspend deletion and preserve potentially relevant information. In a financial investigation the relevant universe is broader than email.

| Data source | Preservation action | Notes |
| --- | --- | --- |
| ERP general ledger, subledgers, sales and procurement modules | Snapshot database, preserve audit trail and change logs | Retain user IDs, timestamps, and posting dates, since they support journal entry testing |
| Spreadsheets and models | Preserve native files with metadata | Version histories can show changes to estimates |
| Email and archives | Place mailboxes on hold, suspend retention policies | Include shared mailboxes |
| Chat (for example Teams, Slack) and text messages | Suspend ephemeral settings, export threads | Regulators routinely ask about off-channel communications |
| Mobile devices and personal messaging apps | Forensic imaging where business use is likely | Address privacy and employment law constraints |
| Bank, treasury, and payment records | Request and retain statements, SWIFT and ACH logs | Needed for tracing |
| Backups and legacy systems | Suspend rotation for relevant sets | Decide scope with counsel |
| Third-party custodians (auditors, service providers) | Send preservation letters | Contract rights vary |

**Obstruction risk.** In the US, destroying or falsifying records with intent to impede a federal investigation can violate 18 U.S.C. §1519 (up to 20 years' imprisonment), and related provisions such as §1512(c) address corrupt interference with proceedings. In the UK, concealing or destroying documents known or suspected to be relevant to an SFO investigation is an offence under Criminal Justice Act 1987 s2(16), and FSMA s177 has parallel offences for FCA investigations. Perverting the course of justice is a common-law offence. Behaviour that is innocent in isolation, such as routine auto-deletion, can become culpable after notice.

**Practical example: hash manifest.** Hash values prove that collected files were not altered after collection. The sketch below builds a manifest for a collected folder. Adapt it to the organisation's forensic tooling, and note that behaviour varies by operating system and file system.

```python
import hashlib, os, json
import datetime as dt

def sha256_file(path, chunk=1024 * 1024):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(chunk), b""):
            h.update(block)
    return h.hexdigest()

def build_manifest(root, collector, matter_id):
    entries = []
    for dirpath, _, files in os.walk(root):
        for name in sorted(files):
            p = os.path.join(dirpath, name)
            st = os.stat(p)
            entries.append({
                "path": os.path.relpath(p, root),
                "bytes": st.st_size,
                "sha256": sha256_file(p),
                "modified_utc": dt.datetime.fromtimestamp(
                    st.st_mtime, dt.timezone.utc).isoformat(),
            })
    return {
        "matter": matter_id,
        "collected_by": collector,
        "manifest_created_utc": dt.datetime.now(dt.timezone.utc).isoformat(),
        "file_count": len(entries),
        "entries": entries,
    }

manifest = build_manifest("/evidence/collection_001", "J. Analyst", "MATTER-2026-014")
print(json.dumps({k: manifest[k] for k in ("matter", "file_count")}, indent=2))
```

**Output**

```text
{
  "matter": "MATTER-2026-014",
  "file_count": 1842
}
```

The file count is illustrative.

### Scoping, Negotiation, and Production

#### Negotiating Scope

Authorities generally expect a dialogue. Typical negotiable items include custodians, date ranges, search terms, data sources, production sequence, and format. Document each agreement in writing to the authority. Priorities:

- Press for rolling productions, with the most probative financial records first.
- Offer a data map and ask the authority to prioritise, which tends to be viewed as cooperative.
- Raise burden and proportionality objections early and specifically. Late, generic objections carry little weight.
- Confirm production specifications. The SEC publishes data delivery standards covering formats, load files, and metadata fields.
- In the US, request confidential treatment of produced material, including under SEC Rule 83 (17 C.F.R. §200.83), by marking pages and submitting a written request. This helps in responding to later freedom-of-information requests but does not prevent the agency from using the material in enforcement.

#### Technology-Assisted Review and Validation

Large productions often use technology-assisted review (TAR), meaning machine-learning classification supported by human review. Validation is how the organisation demonstrates a defensible process. Two common measures:

$$\text{Recall} = \frac{TP}{TP + FN}, \qquad \text{Elusion} = \frac{FN}{FN + TN}$$

where $TP$ are relevant documents correctly identified, $FN$ are relevant documents missed, and $TN$ are non-relevant documents correctly excluded.

**Example**

The review set classified 9,000 documents as relevant. The null set (documents classified non-relevant) contains 120,000 documents. A random sample of 1,500 from the null set contains 3 relevant documents.

$$\text{Elusion} = \frac{3}{1500} = 0.002 = 0.2\%$$

Estimated missed relevant documents in the null set: $120{,}000 \times 0.002 = 240$.

$$\text{Recall} \approx \frac{9000}{9000 + 240} \approx 0.974$$

**Output**

Estimated recall about 97.4% (point estimate). A small sample has a wide confidence interval, so counsel should calculate and document intervals, and may sample more heavily if the authority raises concerns.

#### Privilege

- **US.** The attorney–client privilege protects confidential communications for legal advice, and work-product protection covers materials prepared in anticipation of litigation. Under *Upjohn Co. v. United States* (1981), the privilege can extend to employee communications with company counsel. The organisation is also protected where consultants (such as forensic accountants) are retained by counsel to assist in giving legal advice, following *United States v. Kovel* (2d Cir. 1961). Producing privileged material to a government authority generally waives privilege as against third parties in most federal circuits, because selective waiver is widely rejected. Counsel should therefore negotiate non-waiver terms with care and understand their limits.
- **UK.** Legal advice privilege is construed narrowly as to who is the "client" within a corporation (the *Three Rivers (No 5)* line of authority). Litigation privilege can apply to internal investigation material where criminal proceedings are reasonably in contemplation and the dominant purpose test is met, as illustrated in *SFO v ENRC* [2018] EWCA Civ 2006. FSMA s413 protects certain communications from FCA compulsion. Section 2 notices cannot override legal professional privilege. Privilege assertions are typically reviewed by independent counsel when disputes arise.

Maintain a privilege log that identifies each withheld document, author, recipients, date, and basis, without revealing the privileged content. Inconsistent privilege calls undermine credibility with the authority.

#### Cross-Border Data

Production often involves data located abroad. Consider data protection law (such as the EU and UK GDPR transfer rules), banking secrecy, state secrets and data security laws, and blocking statutes (for example, the French blocking statute). Possible approaches include requesting that the authority use mutual legal assistance channels, seeking consent or anonymisation, and relying on legally available derogations where they genuinely apply. For UK section 2 notices, the UK Supreme Court held in *R (KBR Inc) v Director of the SFO* [2021] UKSC 2 that section 2(3) can reach documents held overseas by a foreign company that has a sufficient connection with the UK. Do not assume that foreign location alone defeats a request.

### Forensic Accounting Workstream

Forensic accountants provide three core services during a response: scoping the financial data, ensuring completeness and accuracy of financial productions, and analysing the underlying events.

**Completeness reconciliation.** Before producing ledger extracts, tie them to the audited or filed financial statements. A basic check set:

- journal totals balance: $\sum \text{Debits} = \sum \text{Credits}$ for each period,
- general ledger account totals reconcile to the trial balance,
- trial balance reconciles to the financial statements,
- record counts and control totals agree between source system and extract.

```python
import pandas as pd

def reconcile_gl_to_tb(gl: pd.DataFrame, tb: pd.DataFrame, tol: float = 0.01):
    """Return accounts where the GL extract does not agree to the trial balance."""
    gl_tot = gl.groupby("account")["amount"].sum().rename("gl_total")
    merged = (tb.set_index("account")[["balance"]]
                .join(gl_tot, how="outer")
                .fillna(0.0))
    merged["diff"] = merged["balance"] - merged["gl_total"]
    return merged[merged["diff"].abs() > tol]

def check_je_balance(je: pd.DataFrame, tol: float = 0.01):
    """Return journal IDs whose debits and credits differ."""
    g = je.groupby("je_id").agg(dr=("debit", "sum"), cr=("credit", "sum"))
    g["diff"] = g["dr"] - g["cr"]
    return g[g["diff"].abs() > tol]
```

Any unreconciled differences should be explained before production, or the production letter should disclose them. Unexplained gaps can be read as concealment.

**Methodology discipline.**

- Document every analytical step so that another expert could reproduce it. Preserve queries, scripts, parameters, and data versions.
- Keep a clear boundary between factual extraction and opinion. If the work could later support expert testimony, the standard for admissibility (Federal Rule of Evidence 702 in US federal courts) will examine method and reliability.
- Decide with counsel whether work is consulting-only (privileged) or may be shared with the authority. Dual-purpose work, such as a report prepared both for legal advice and for the auditor, risks losing protection.

### Individuals: Interviews, Testimony, and Rights

- **Warnings.** Company counsel conducting interviews gives *Upjohn* warnings: counsel represents the company, the privilege belongs to the company, and the company may disclose what is said to authorities.
- **Separate counsel.** Employees whose interests may diverge from the company's should be offered independent counsel. Review indemnification and advancement terms under bylaws, contracts, and applicable law.
- **Privilege against self-incrimination (US).** Corporations have no Fifth Amendment privilege, and a custodian of corporate records cannot refuse production on personal Fifth Amendment grounds (*Braswell v. United States*). Individuals can assert the privilege for their own testimony and, in limited circumstances, for the act of production of personal documents (*Fisher*, *Hubbell*). In civil proceedings, an adverse inference may be drawn from invocation (*Baxter v. Palmigiano*).
- **Compelled statements (UK).** Answers compelled under SFO section 2 are generally not admissible against the speaker in criminal proceedings, with exceptions such as inconsistent evidence at trial (s2(8)). FSMA s174 restricts the use of statements compelled by FCA investigators in criminal proceedings, though they can be used in regulatory proceedings. Voluntary interviews under caution (under the Police and Criminal Evidence Act framework) carry different consequences, so individuals should take advice before choosing.
- **Whistleblowers.** Do not impede communication with authorities. In the US, SEC Rule 21F-17 prohibits actions that impede individuals from communicating with the SEC, including through confidentiality agreements, and Sarbanes-Oxley s806 (18 U.S.C. §1514A) protects against retaliation. In the UK, the Public Interest Disclosure Act 1998 protects qualifying disclosures. A retaliation allegation can transform an accounting inquiry into a more serious enforcement matter.

### Cooperation, Self-Reporting, and Resolution

| Regime | Mechanism | Practical note |
| --- | --- | --- |
| SEC | Cooperation credit assessed under the framework in the Seaboard Report (2001) and the Enforcement Manual | The Manual encourages staff to consider including a summary of cooperation and remedial steps in orders or charging documents where that would serve the purpose of publicising benefits. |
| DOJ | Corporate Enforcement and Voluntary Self-Disclosure Policy, plus the Justice Manual's principles on prosecuting organisations | All declinations under the policy will be made public. |
| SFO | Corporate cooperation guidance, self-reporting, DPAs under Crime and Courts Act 2013 Sch 17 | A DPA requires court approval and is discretionary even after self-report. |
| FCA | Settlement discount (30% on the financial penalty under its penalty framework), cooperation credit | Consider early settlement dialogue once the facts are understood. |
| FRC | Constructive Engagement, Published Constructive Engagement, Accelerated Procedure, settlement discounts | Publication of sanctions remains mandatory. [SEC Revises Enforcement Manual for the First Time Since 2017 +2](https://www.jdsupra.com/legalnews/sec-revises-enforcement-manual-for-the-9283636/) |

**Remediation elements regulators look for:** root-cause analysis; discipline of culpable individuals; recovery of compensation where required (for example under SEC Rule 10D-1 clawback listing standards and equivalent contractual rights); control redesign with testing evidence; and board oversight of the remediation plan.

**Limitation periods and tolling.** US federal limitation periods can influence timing. Civil penalties generally face a five-year limit under 28 U.S.C. §2462. For SEC disgorgement, the statute applies five years generally and ten years for violations requiring scienter, following 2021 legislation. Authorities often request tolling agreements, and the revised SEC Enforcement Manual includes updated guidance on statutes of limitations and tolling agreements. Weigh any request carefully, because tolling extends the period of uncertainty. [afslaw](https://www.afslaw.com/perspectives/alerts/sec-revises-enforcement-manual-the-first-time-2017)

**Parallel proceedings.** A single set of facts may be investigated by criminal and civil authorities simultaneously. The SEC Manual narrows the circumstances in which staff can withhold a Wells notice because of a parallel criminal investigation. Coordinate positions so that statements made to one authority are consistent with those made to others, and assume the authorities share information. [mondaq](https://www.mondaq.com/unitedstates/securities/1756302/what-you-need-to-know-about-the-secs-enforcement-manual-update)

### Financial Reporting and Disclosure Consequences

#### Loss Contingencies

A pending or threatened enforcement matter can create a loss contingency.

- **US GAAP (ASC 450-20).** Accrue when a loss is probable and reasonably estimable. If a range exists with no best estimate, accrue the low end of the range. If a loss is at least reasonably possible, disclose the nature of the contingency and an estimate of the possible loss or range, or state that an estimate cannot be made.
- **IFRS (IAS 37).** Recognise a provision when there is a present obligation, an outflow is probable, and a reliable estimate can be made. Where a range exists and each point is equally likely, IAS 37 uses the midpoint. Contingent liabilities are disclosed unless the outflow is remote. IAS 37 permits omission of details only in extremely rare cases where disclosure would seriously prejudice the entity's position in a dispute.
- **UK GAAP (FRS 102 Section 21)** follows a similar recognition framework.

**Example**

An entity estimates its probable penalty and disgorgement outcome as a range of USD 8 million to USD 20 million. No amount in the range is a better estimate than another.

- US GAAP: accrue USD 8 million, and disclose the reasonably possible additional loss of up to USD 12 million.
- IFRS (IAS 37): if each point in the range is equally likely, the midpoint applies.

$$\frac{8 + 20}{2} = 14$$

**Output**

US GAAP accrual USD 8 million with disclosure of up to USD 12 million additional possible loss. IFRS provision USD 14 million. The difference illustrates that equivalent facts can produce different measurements under different frameworks.

#### Other Reporting Considerations

- **Securities disclosure.** Regulation S-K Item 103 covers legal proceedings, including some proceedings known to be contemplated by governmental authorities. Risk factors, management's discussion of known uncertainties, and subsequent events (ASC 855) can also be affected. A subpoena by itself does not always require disclosure, so judgement on materiality is required. Selective disclosure and insider trading controls should be addressed, for example by trading blackouts.
- **Certifications and internal control.** Chief executive and chief financial officer certifications and the assessment of internal control over financial reporting should consider whether the allegations indicate control deficiencies, including potential material weaknesses.
- **Auditor communications.** In the US, Exchange Act section 10A requires auditors who become aware of information indicating a possible illegal act to determine whether it occurred, assess its effect on the financial statements, and ensure appropriate escalation to management and the audit committee, with possible reporting to the SEC if remedial action is not taken. PCAOB standard AS 2405 addresses illegal acts by clients. In the UK, ISA (UK) 250 Section B covers auditors' duty to report to regulators of regulated entities. Management representation letters and the scope of audit procedures may change as a result. Early, candid communication with the auditor generally avoids later conflict.
- **Governance.** Directors have oversight duties. Under Delaware law, the *Caremark* line of cases (including *Marchand v. Barnhill*) addresses failures of board-level oversight. Board and committee minutes should reflect informed and timely oversight of the response.

### Readiness Matrix

| Control | Owner | Evidence of operation |
| --- | --- | --- |
| Regulatory request intake and escalation protocol | General Counsel | Log of requests with timestamps and escalation records |
| Standing legal hold templates and distribution lists | Legal and IT | Hold notices, acknowledgements, and release records |
| Data map of financial systems, retention periods, and owners | IT and Finance | Maintained inventory, reviewed periodically |
| Messaging and mobile device policy consistent with record-keeping duties | Compliance | Policy, attestations, and monitoring results |
| Pre-approved panel of counsel and forensic accountants | General Counsel | Engagement terms with privilege-preserving structure |
| Disclosure committee procedure for enforcement matters | CFO and General Counsel | Meeting minutes and materiality memoranda |
| Whistleblower and anti-retaliation process | Compliance and HR | Case-handling records and trend reporting |
| Training for finance and executive staff on responding to contact from authorities | Compliance | Training records and test results |

### Common Pitfalls

- **Delayed preservation.** Waiting for counsel's scope decision before suspending deletion. Preserve first, narrow later.
- **Informal answers.** Finance or treasury staff answering an agent's questions on the spot without counsel, creating unprivileged and sometimes inaccurate statements.
- **Incomplete extracts.** Producing ledger data that does not reconcile to filed financial statements, or omitting system fields such as user ID and posting date.
- **Privilege leakage.** Sharing counsel-directed analyses with the auditor, lenders, or insurers without considering waiver.
- **Over-redaction or over-withholding.** Aggressive privilege or confidentiality calls that erode credibility and invite compulsory process.
- **Inconsistent narratives.** Different explanations to the SEC, DOJ, the auditor, and investors.
- **Neglecting individuals.** Failing to offer separate counsel or mishandling advancement can lead to uncooperative witnesses and later disputes.
- **Treating policy as law.** Enforcement Manual provisions and the DOJ CEP are policy documents. They guide discretion but do not bind the authorities in every case.
- **Ignoring accounting consequences.** Late recognition of a loss contingency or disclosure obligation can create a separate restatement or reporting issue.

### Conclusion

Responding well to a subpoena or regulatory inquiry is a coordinated exercise across law, forensic accounting, information governance, financial reporting, and governance. Preserve first, authenticate and scope the request, route work through counsel with a clear privilege structure, produce complete and reconciled financial data, and keep the accounting and disclosure analysis moving in parallel. Current policy trends reward early engagement and credible cooperation. The SEC's revised process offers more structure and transparency, the DOJ's department-wide policy sets out clearer incentives for self-disclosure, and UK authorities are widening channels for early dialogue. The incentives work only for organisations that already have a tested response capability, so build and rehearse it before it is needed.

**Related Topics**

- Internal investigations: planning, interviewing, and reporting
- Legal professional privilege and work-product doctrine in financial investigations
- Electronic discovery and technology-assisted review validation
- Whistleblower programs, anti-retaliation rules, and reward schemes
- Deferred prosecution agreements, non-prosecution agreements, and monitorships
- Loss contingency accounting under ASC 450 and IAS 37
- Auditor responsibilities for illegal acts and fraud (Exchange Act s10A, ISA (UK) 250, PCAOB AS 2405)
- Cross-border investigations, data protection, and mutual legal assistance
- Board oversight duties and special committee governance
- Evidence handling, chain of custody, and expert testimony standards