## AML Lookbacks, Remediation, and Independent Monitors


### Overview and Definitions

An **AML lookback** is a structured, retrospective review of historical activity, decisions, and records. Its purpose is to find conduct that a deficient anti-money laundering (AML) program failed to detect, investigate, or report. Typical findings include unfiled or late Suspicious Activity Reports (SARs), missed Currency Transaction Reports (CTRs), customers with inadequate due diligence, and sanctions-screening gaps. **Remediation** is the corrective work that fixes the underlying program weaknesses and shows the fix is durable. An **independent consultant** or **independent monitor** is a third party, outside the institution's management and normal audit function, who reviews the work and reports to a regulator or prosecutor (or both).

The terms are often used loosely, so the distinctions matter:

| Term | Who requires it | Who the reviewer reports to | Typical focus |
| --- | --- | --- | --- |
| Lookback | Regulator order, prosecutor agreement, or management decision | Regulator and institution (when mandated) | Historical activity, missed reporting |
| Independent consultant (regulatory) | Bank regulators (OCC, Federal Reserve, FDIC, NCUA), FinCEN, state regulators | Regulator and institution | Program assessment, lookback validation, remediation review |
| Corporate (compliance) monitor | Prosecutors in a deferred prosecution agreement (DPA), non-prosecution agreement (NPA), or plea | The prosecuting authority (and often a regulator) | Whether the compliance program is reasonably designed, implemented, and working |
| Internal audit | Institution (third line of defense) | Audit committee | Ongoing assurance |
| Independent testing | Regulation (for example 31 C.F.R. §1020.210) | Board or senior management | Periodic program testing |
| Validation | Institution or order | Management, board, regulator | Confirmation that remediation is complete and effective |

**Key Points**

- A lookback answers *"what did we miss?"*, remediation answers *"why, and how do we fix it?"*, and a monitor or consultant answers *"can the authority trust the fix?"*
- Lookback scope, period, and sampling are usually negotiated with the regulator. The regulator can often require expansion if error rates are high.
- Remediation is a program-management discipline as well as a compliance task. Commitments need owners, deadlines, evidence, and independent validation.
- Forensic accountants appear on every side of this work: as consultant or monitor team members, as advisors to the institution, and as investigators for authorities.

---

### Triggers and Legal Basis

#### Common Triggers

- **Supervisory findings**: Matters Requiring Attention (MRAs) and, at some regulators, Matters Requiring Immediate Attention, with deadlines for response.
- **Formal enforcement**: consent orders, cease-and-desist orders, and civil money penalties from the OCC, Federal Reserve, FDIC, NCUA, FinCEN, or state regulators.
- **Criminal or sanctions resolutions**: DPAs, NPAs, or pleas with the Department of Justice (DOJ), sometimes coordinated with OFAC and FinCEN.
- **Self-identified issues**: a monitoring scenario that never ran, a data feed that dropped a product, an alert backlog, a late-discovered coding error, or a whistleblower report.
- **Transactions and integration**: mergers, system migrations, and new partnerships (for example, fintech or payment-processor programs) that exposed gaps.
- **Correspondent or counterparty requests**: another institution demands evidence of remediation as a condition of continuing the relationship.

#### Legal and Regulatory Foundations

| Source | Relevance |
| --- | --- |
| Bank Secrecy Act, 31 U.S.C. §5318 and implementing regulations | Requires AML programs, SARs, CTRs, recordkeeping |
| 12 U.S.C. §1818(b), (i), (s) | Cease-and-desist and civil penalty authority; (s) requires cease-and-desist action for certain BSA program failures |
| 31 U.S.C. §§5321, 5322 | BSA civil and criminal penalties |
| Money laundering statutes (18 U.S.C. §§1956, 1957) | Criminal exposure for institutions and individuals |
| IEEPA and OFAC regulations | Sanctions violations; extended limitation period and recordkeeping (see below) |
| U.S. Sentencing Guidelines §8B2.1 | Elements of an effective compliance and ethics program |
| DOJ Evaluation of Corporate Compliance Programs | Prosecutors' framework for judging compliance programs |
| NYDFS 3 NYCRR Part 504 | Transaction monitoring and filtering program requirements with annual certification for covered New York institutions |

**Limitation periods affect lookback length.** BSA civil penalties generally carry a six-year limitation period and most federal criminal offenses five years, with exceptions. For IEEPA and TWEA sanctions violations, legislation in 2024 lengthened the period from five to ten years, and OFAC extended certain recordkeeping requirements from five to ten years to match. Sanctions lookbacks therefore often reach back further than AML lookbacks. Confirm current periods with counsel. [mondaq](https://www.mondaq.com/unitedstates/export-controls-trade-investment-sanctions/1607144/us-treasury-extends-recordkeeping-requirement-for-economic-sanctions-compliance-to-10-years)[aba](https://bankingjournal.aba.com/2025/03/ofac-finalizes-rule-extending-time-limit-for-keeping-certain-foreign-transaction-records)

#### Regulatory Direction in 2026

In April 2026 FinCEN published a proposed rule described as the most significant reform of BSA compliance program requirements since the AML Act of 2020, with parallel proposals from the OCC, FDIC, and NCUA. The proposal keeps SAR and CTR filing obligations in place. It also contemplates that only significant or systemic failures to implement an established program would support formal enforcement. If adopted in that form, it would affect when lookbacks and monitors are required. Final rule text and timing should be verified. [compliancehub](https://compliancehub.wiki/aml-bsa-joint-nprm-april-2026-financial-institution-compliance/)

---

### Regulatory Escalation Path

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" role="img" aria-label="Regulatory escalation path">
<title>Regulatory Escalation Path (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Regulatory Escalation Path (svg_diagram)</text>
<rect x="20" y="190" width="140" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="90" y="210" text-anchor="middle" font-size="11" fill="currentColor">1. Self-identified</text>
<text x="90" y="226" text-anchor="middle" font-size="11" fill="currentColor">issue</text>
<text x="90" y="242" text-anchor="middle" font-size="11" fill="currentColor">internal fix</text>
<rect x="165" y="160" width="140" height="100" fill="none" stroke="currentColor" stroke-width="2" />
<text x="235" y="180" text-anchor="middle" font-size="11" fill="currentColor">2. Exam finding</text>
<text x="235" y="196" text-anchor="middle" font-size="11" fill="currentColor">(MRA or MRIA)</text>
<text x="235" y="212" text-anchor="middle" font-size="11" fill="currentColor">supervisory follow-up</text>
<rect x="310" y="130" width="140" height="130" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="150" text-anchor="middle" font-size="11" fill="currentColor">3. Formal order</text>
<text x="380" y="166" text-anchor="middle" font-size="11" fill="currentColor">consent order,</text>
<text x="380" y="182" text-anchor="middle" font-size="11" fill="currentColor">consultant, lookback</text>
<rect x="455" y="100" width="140" height="160" fill="none" stroke="currentColor" stroke-width="2" />
<text x="525" y="120" text-anchor="middle" font-size="11" fill="currentColor">4. Resolution</text>
<text x="525" y="136" text-anchor="middle" font-size="11" fill="currentColor">DPA, NPA, or plea,</text>
<text x="525" y="152" text-anchor="middle" font-size="11" fill="currentColor">monitor, penalties</text>
<rect x="600" y="70" width="140" height="190" fill="none" stroke="currentColor" stroke-width="2" />
<text x="670" y="90" text-anchor="middle" font-size="11" fill="currentColor">5. Business limits</text>
<text x="670" y="106" text-anchor="middle" font-size="11" fill="currentColor">growth restrictions,</text>
<text x="670" y="122" text-anchor="middle" font-size="11" fill="currentColor">activity limits</text>
<text x="380" y="288" text-anchor="middle" font-size="11" fill="currentColor">Illustrative only: not every matter escalates, and steps can occur together</text>
</svg>

---

### Types of Lookbacks

| Lookback type | Question answered | Typical population | Typical deliverable |
| --- | --- | --- | --- |
| **SAR lookback** | Did the institution fail to file, file late, or file inaccurately? | Alerts, cases, closed-no-SAR decisions, filed SARs | Additional or corrected SARs, error-rate analysis |
| **CTR lookback** | Were reportable cash transactions aggregated and filed correctly? | Cash transaction data, exemption designations | Late or corrected CTRs |
| **Transaction monitoring coverage lookback** | Which products, channels, or customers were never monitored, or were monitored with defective logic? | Unmonitored or mis-mapped transactions | Retroactive alert generation and investigation |
| **Alert and case disposition lookback** | Were closed alerts and no-SAR decisions supportable? | Closed alerts and cases | Re-opened cases, quality findings |
| **KYC and CDD lookback** | Are customer risk ratings, beneficial ownership, and due diligence files complete and current? | Customer files, especially high-risk | Refreshed files, exits or restrictions |
| **Sanctions lookback** | Were transactions or relationships with blocked persons or prohibited activity missed? | Customer and payment data re-screened against **point-in-time** lists | Potential voluntary self-disclosure and OFAC reports |
| **Wire and cross-border lookback** | Did foreign currency or correspondent flows contain unreported suspicious activity? | International payments, nested correspondent activity | SARs and enhanced controls |

---

### Lookback Methodology

```mermaid
flowchart TD
    A["Trigger: order, agreement, or self-identified gap"] --> B["Define mandate, scope, period, and governance"]
    B --> C["Agree work plan with regulator or authority"]
    C --> D["Build populations and reconcile data to control totals"]
    D --> E["Design sampling and analytics, set expansion triggers"]
    E --> F["Surge investigation: reperform monitoring, review cases"]
    F --> G["Quality control: second review and consultant validation"]
    G --> H{"Findings"}
    H -- "Unreported suspicious activity" --> I["Late SAR filing with explanatory narrative"]
    H -- "Inaccurate prior SAR" --> J["Amend or correct SAR"]
    H -- "No issue" --> K["Document rationale"]
    I --> L["Error-rate analysis and root cause"]
    J --> L
    K --> L
    L --> M{"Error rate above tolerance?"}
    M -- "Yes" --> N["Expand period or population"]
    N --> D
    M -- "No" --> O["Final report to regulator and board"]
```

#### Step 1: Mandate, Scope, and Governance

- Identify the legal source of the lookback (order paragraph, agreement, or internal decision) and the exact obligations it creates.
- Define the **period**. A risk-based starting point is the date the deficiency began (for example, when a product launched without monitoring, or a system change took effect). Regulators often do not fix an end date in advance, and they often retain the right to expand after seeing results. In one 2026 OCC order, the public order did not fix a historical period for the initial lookback, and the OCC kept the ability to expand the review after considering its results. [haynesboone](https://www.haynesboone.com/news/alerts/joint-occ-federal-reserve-actions-highlights-aml-enforcement-priorities.pdf)
- Establish governance: a steering committee, an accountable executive, a reporting cadence, and a conflicts-of-interest check for reviewers who previously worked on the underlying decisions.
- Decide how legal privilege and **confidential supervisory information (CSI)** will be handled. Regulators restrict who may receive CSI, and consultants usually need to be covered by confidentiality terms. Where a SAR is involved, institutional agents may access SAR information, but sharing should follow the order, agreements, and counsel's advice.

#### Step 2: Populations and Data Integrity

1. Identify every system that holds the relevant data (core banking, payments, trade, cards, case management, the SAR filing system).
2. **Reconcile** record counts and dollar totals to general-ledger or source control totals. An incomplete population invalidates the sampling that follows.
3. Test field mapping, time zones, currency conversion, and customer-to-account linkage.
4. Document data gaps (missing years, purged archives) and how they were handled. Retention failures can themselves be findings.

#### Step 3: Review Standard

A common lookback challenge is **hindsight bias**. Reviewers know how the story ended. Control this by:

- Applying the legal and policy standards **in effect when the activity occurred**, and separately noting whether the current standard would produce a different outcome.
- Using structured decision criteria (the "knows, suspects, or has reason to suspect" standard and its four prongs) rather than reviewer intuition.
- Calibrating reviewers with shared examples and re-reviewing a sample of each reviewer's work.

Regulatory expectations also change over time. The October 2025 FinCEN SAR FAQs, for example, state that continuing-activity SARs need not be filed at fixed 90-day intervals and that the timeline is extended to 150 days after detection, and documenting decisions not to file a SAR is optional. A reviewer testing periods *before* those clarifications should consider the guidance that applied then, and should not treat later flexibility as retroactive proof that earlier conduct was acceptable. [vinciworks](https://vinciworks.com/blog/us-treasury-announces-significant-change-to-sar-process/)[amlwatcher](https://amlwatcher.com/blog/how-to-write-sar-narrative/)

#### Step 4: Sampling and Analytics

Combine three approaches:

- **Full-population analytics**: re-run rules or models across all history to produce *retroactive alerts*, then triage.
- **Statistical sampling**: estimate error rates in large populations (for example, closed alerts).
- **Judgmental (risk-based) selection**: select the highest-risk customers, largest values, or known red-flag typologies.

**Attribute sample size** (proportion estimation), with confidence $z$, expected error rate $p$, and precision $e$:

$$n = \frac{z^2\, p\,(1 - p)}{e^2}, \qquad n_{adj} = \frac{n}{1 + \dfrac{n - 1}{N}}$$

**Example**

For 95% confidence ($z = 1.96$), an expected error rate of 5% ($p = 0.05$), and precision of 3 percentage points ($e = 0.03$):

$$n = \frac{1.96^2 \times 0.05 \times 0.95}{0.03^2} \approx 202.75 \;\Rightarrow\; 203$$

For a population of $N = 2{,}000$ closed alerts, the finite-population adjustment gives $n_{adj} = 203 / (1 + 202/2000) \approx 184.4$, so sample **185**.

**Projecting results.** If 9 of 185 sampled decisions are unsupportable:

$$\hat{p} = \frac{9}{185} \approx 4.86\%, \qquad \text{Projected population errors} \approx 0.0486 \times 2{,}000 \approx 97$$

A one-sided 95% upper confidence limit using a normal approximation is about 7.47%, or roughly 149 decisions. If the pre-agreed tolerable error rate is 5%, the upper limit exceeds it, which is a reasonable basis to **expand** the review. For small samples or low error counts, an exact binomial (Clopper–Pearson) interval is more defensible than a normal approximation.

**Discovery sampling** is appropriate when the goal is to find *any* critical error (for example, a sanctions hit). The sample size needed to find at least one error with confidence $C$ if the true rate is at least $p$ is:

$$n = \frac{\ln(1 - C)}{\ln(1 - p)}$$

For $C = 99\%$ and $p = 1\%$, $n \approx 458.2$, so sample 459.

#### Step 5: Rule Back-Testing

Re-running the *current* scenario logic over history, and comparing it with the logic that actually ran, identifies activity that was never alerted. This sketch is illustrative and depends on the institution's data and rules.

**Example**

```python
import math
import pandas as pd

def sample_size(z=1.96, p=0.05, e=0.03, N=None):
    n = (z ** 2 * p * (1 - p)) / e ** 2
    if N:
        n = n / (1 + (n - 1) / N)
    return math.ceil(n)

def upper_limit(x, n, z=1.645):
    p = x / n
    se = math.sqrt(p * (1 - p) / n)
    return p, p + z * se

print(sample_size())
print(sample_size(N=2000))
p, ucl = upper_limit(9, 185)
print(round(p, 4), round(ucl, 4), round(p * 2000))

tx = pd.DataFrame({
    "cust": ["C1"] * 4 + ["C2"] * 3 + ["C3"] * 3,
    "date": pd.to_datetime(["2025-01-03", "2025-01-04", "2025-01-06", "2025-01-07",
                            "2025-01-10", "2025-01-12", "2025-01-14",
                            "2025-01-05", "2025-01-06", "2025-01-07"]),
    "amount": [9800, 9700, 9900, 9600, 9100, 9200, 9300, 9950, 9900, 9800],
})

def run_rule(tx, lo, hi, window_days, min_events):
    flagged = {}
    band = tx[(tx.amount >= lo) & (tx.amount <= hi)].sort_values("date")
    for cust, g in band.groupby("cust"):
        d = g["date"].tolist()
        for start in d:
            n = sum(1 for x in d if start <= x < start + pd.Timedelta(days=window_days))
            if n >= min_events:
                flagged[cust] = str(start.date())
                break
    return flagged

old = run_rule(tx, 9500, 9999, 3, 3)   # logic that actually ran
new = run_rule(tx, 9000, 9999, 5, 3)   # current, corrected logic
print("old rule:", old)
print("current rule:", new)
print("lookback candidates:", sorted(set(new) - set(old)))
```

**Output**



```
203
185
0.0486 0.0747 97
old rule: {'C3': '2025-01-05'}
current rule: {'C1': '2025-01-03', 'C2': '2025-01-10', 'C3': '2025-01-05'}
lookback candidates: ['C1', 'C2']
```

The historic rule caught only C3. C1 (four deposits across five days) and C2 (deposits in a lower band) were never alerted and become lookback cases. These are retroactive *candidates*, not conclusions. Each still needs investigation to decide whether a SAR is warranted.

#### Step 6: Investigation and Quality Control

For each retroactive alert or sampled case, test the following attributes:

1. Was the activity detected, and was an alert generated?
2. Was the alert investigated within policy timelines, with a documented, supportable rationale?
3. Did the investigation consider the full customer profile (due diligence, prior alerts, related parties)?
4. Was a SAR filed when the legal standard was met, within the 30-day (up to 60-day) detection window, with all subjects and complete narrative facts?
5. For filed SARs: were amounts, dates, subjects, and typology classifications accurate, and was continuing activity handled consistently with guidance at the time?
6. Were confidentiality and recordkeeping requirements met?

Use a **two-tier review** (investigator, then senior reviewer), a QA sample on every reviewer, and, where an independent consultant is involved, consultant validation of a sample or of all high-risk decisions.

#### Resource and Cost Modeling

**Example (SAR lookback surge)**

An institution estimates 6,000 retroactive alerts needing review.

- Investigation: $6{,}000 \times 2.5 \text{ hours} \times \$85 = \$1{,}275{,}000$.
- QA at 20% of the effort at a senior rate of $110/hour: $0.20 \times 6{,}000 \times 2.5 \times \$110 = \$330{,}000$.
- Total labor ≈ $1,605,000, before technology, project management, legal, and consultant fees.

**Example (customer file refresh)**

| Risk tier | Files | Hours per file | Hours |
| --- | --- | --- | --- |
| High | 12,000 | 4.0 | 48,000 |
| Medium | 36,000 | 1.5 | 54,000 |
| Low | 72,000 | 0.25 | 18,000 |
| **Total** | **120,000** |  | **120,000** |

At roughly 1,700 productive hours per full-time equivalent (FTE) per year, that is about 70.6 FTE-years. Over an 18-month program that implies about 47 FTEs. These figures are planning assumptions, and actual productivity varies with data quality and tooling.

---

### Lookback Outcomes and Regulatory Filings

#### Handling Findings

| Finding | Typical action |
| --- | --- |
| Suspicious activity that met the SAR standard but was not reported | File a SAR as soon as practicable, with a narrative that explains the activity and identifies that it was identified through a lookback |
| Late SAR | File with explanation of the delay and corrective action |
| Filed SAR with material inaccuracy or omission | Amend or correct through the SAR correction process, and record the reason |
| CTR missed or incorrect | File or correct the CTR and fix aggregation logic |
| Sanctions violation indicated | Escalate to counsel and the sanctions officer, assess blocking, reporting, and voluntary self-disclosure to OFAC |
| Customer relationship that does not meet risk appetite | Restrict, exit, or enhance monitoring in line with policy and legal advice (including any law enforcement "keep open" request) |

**SAR timing in a lookback** is a nuanced topic. Many institutions treat the date a reviewer first identifies the facts as the "detection" date for the 30-day clock, but document the historical delay. Confirm treatment with counsel and the regulator, and avoid any appearance of back-dating.

#### Reporting to the Regulator

A final lookback report usually covers scope and methodology, population reconciliation, sampling design, results and error rates, filing counts, root cause, remediation actions, and limitations. Interim status reports track progress and any triggers for expansion. Disagreements about scope or findings are usually raised early and resolved with the authority that mandated the review.

---

### Remediation Programs

#### Root Cause Analysis

A lookback finds *symptoms*. Remediation depends on identifying *root causes*, which generally fall into five categories:

| Category | Example root causes |
| --- | --- |
| Governance | Weak board oversight, unclear accountability, incentives rewarding growth over control |
| People | Understaffing, inadequate expertise, high turnover, insufficient training |
| Process | Missing procedures, inconsistent alert handling, weak escalation, poor quality assurance |
| Technology | Scenario gaps, mis-mapped data, unsupported legacy systems, poor case management |
| Data | Incomplete customer data, poor entity resolution, missing beneficial ownership, lineage issues |

Methods such as "five whys," fishbone diagrams, and control-gap mapping to typologies help show *why* the failure happened and why existing controls did not catch it.

#### Remediation Lifecycle

```mermaid
flowchart TD
    A["Assess: gap analysis and root cause"] --> B["Plan: roadmap, owners, budget, milestones"]
    B --> C["Design: policies, procedures, scenarios, data model"]
    C --> D["Implement: build, configure, train, migrate"]
    D --> E["Validate: independent testing and effectiveness review"]
    E --> F{"Meets closure criteria?"}
    F -- "No" --> G["Rework and retest"]
    G --> D
    F -- "Yes" --> H["Transition to business as usual"]
    H --> I["Sustain: monitoring, KRIs, periodic review"]
    I --> A
```

#### Typical Workstreams

| Workstream | Examples of remediation actions |
| --- | --- |
| Governance and oversight | Board committee on compliance, clear accountability, management reporting, independent compliance leadership |
| Risk assessment | Enterprise-wide AML and sanctions risk assessment, methodology, linkage to controls |
| Customer due diligence | File refresh, beneficial ownership, risk-rating methodology, enhanced due diligence triggers |
| Transaction monitoring | Scenario coverage mapped to typologies, threshold tuning with above- and below-the-line testing, data mapping fixes |
| Sanctions screening | List ingestion, matching logic, ownership analysis, alert disposition standards |
| Investigations and SAR | Case management, narrative standards, QA, timeliness metrics |
| Data and technology | Data lineage, reconciliations, system upgrades, model validation |
| Training and staffing | Skills assessment, hiring, role-based training, staff augmentation plan |
| Independent testing | Scope matched to risk, qualified testers, issue tracking |
| Third-party and partnership risk | Oversight of fintech partners, payment processors, and agents |

#### Program Management Discipline

- **Commitment register**: list every regulatory commitment (order paragraph, MRA, agreement term) with the action, accountable owner, due date, status, closure evidence, and validator.
- **Closure criteria**: define in advance what evidence demonstrates a gap is closed (design effectiveness *and* operating effectiveness over a sustained period).
- **Independent validation** before closure. "Done" means validated, not merely implemented.
- **Dependencies and sequencing**: data fixes precede scenario tuning, and tuning precedes lookback scoping that relies on reliable alerts.
- **RAID logging** (risks, assumptions, issues, dependencies), budget tracking, and regular reporting to the board and the regulator.
- **Sustainability**: embed controls into business-as-usual with defined owners, key risk indicators (KRIs), and periodic testing, so that fixes do not decay once oversight ends.

#### Illustrative Key Metrics

| Metric | Purpose |
| --- | --- |
| Percentage of commitments validated as closed | Program progress |
| Lookback cases reviewed versus plan | Delivery pace |
| Error rate by lookback tier | Whether expansion is needed |
| Alert backlog and age | Operational control |
| SAR timeliness after remediation | Process effectiveness |
| Seeded-test detection rate (monitoring and screening) | Detection effectiveness |
| Staff vacancy and turnover in compliance | Capacity risk |
| Remediation spend versus budget | Cost control |

#### Common Anti-Patterns

- Treating remediation as a one-time project rather than a sustained change.
- Fixing the visible symptoms (clearing an alert backlog) without addressing causes (staffing, data, design).
- Declaring closure on implementation, not validation.
- Over-reliance on outside consultants without building internal capability.
- Tuning thresholds to reduce alert volume without testing what is being missed.
- Weak change control, leading to remediation work breaking existing controls.

---

### Independent Consultants and Monitors

#### Consultant versus Monitor

| Dimension | Regulatory independent consultant | DOJ-style corporate monitor |
| --- | --- | --- |
| Source of obligation | Consent order or regulatory agreement | DPA, NPA, plea, or settlement |
| Selection | Institution proposes, regulator approves or has no objection | Institution proposes candidates, prosecutor selects through an internal committee and approval process |
| Reports to | Regulator and institution | Prosecutor (and sometimes regulators) |
| Typical scope | BSA/AML program assessment, lookbacks, remediation review | Whether the compliance program is reasonably designed, implemented, and effective |
| Duration | Defined by order, often until the regulator is satisfied | Fixed term in the agreement, commonly two to three years, subject to extension or early termination |
| Consequence of poor progress | Additional order terms, growth restrictions, penalties | Extended term, breach finding, possible prosecution |

The same institution can have both. For example, an institution may face an OCC-approved independent consultant for a program review and a DOJ-appointed monitor for the criminal resolution.

#### DOJ Policy on Monitors

DOJ policy has moved through several memoranda (2008 Morford, 2018 Benczkowski, 2023 Monaco). The Criminal Division's current approach is in a memorandum issued in May 2025. On May 12, 2025, the Criminal Division issued a memorandum revising its policies on the imposition and selection of independent compliance monitors in corporate resolutions. That memorandum supersedes earlier monitorship memoranda from 2009, 2018, and 2023, and caps the hourly rates monitors may charge. [troutman](https://www.troutman.com/insights/dojs-latest-compliance-monitor-policy-update-aims-to-keep-scope-and-costs-in-check.html)[mondaq](https://webiis08.mondaq.com/unitedstates/white-collar-crime-anti-corruption-fraud/1636064/the-exception-not-the-rule-dojs-updated-corporate-compliance-monitorship-guidance)

Key features reported by practitioners:

- **Narrow tailoring**: any monitorship should be tailored to the specific issues that required it, minimizing cost and interference with business operations. [troutman](https://www.troutman.com/insights/dojs-latest-compliance-monitor-policy-update-aims-to-keep-scope-and-costs-in-check/)
- **Balancing factors**: prosecutors weigh factors including the risk of recurrence of criminal conduct and whether costs are proportionate to the severity of the conduct, the company's profits, and its current size and risk profile. [jdsupra](https://production.jdsupra.com/legalnews/the-exception-not-the-rule-doj-s-4159322)
- **Disfavored in some situations**: prosecutors are likely to disfavor monitorships for highly regulated entities, for conduct not involving national interests, and for companies that voluntarily engage third-party compliance consultants. This matters for banks, where the primary regulator already supervises AML compliance. [mondaq](https://webiis08.mondaq.com/unitedstates/white-collar-crime-anti-corruption-fraud/1636064/the-exception-not-the-rule-dojs-updated-corporate-compliance-monitorship-guidance)
- **Budget and oversight**: the Criminal Division must approve a budget estimate, including team composition and expected hours, before the monitor begins. The memorandum requires tripartite meetings among the company, monitor, and Criminal Division at least twice a year. [beneschlaw](https://www.beneschlaw.com/insight/the-exception-not-the-rule-dojs-updated-corporate-compliance-monitorship-guidance/pdf/)[morganlewis](https://www.morganlewis.com/pubs/2025/05/us-department-of-justice-releases-new-corporate-monitor-policy)
- **Approval and review**: any decision to impose a monitor needs high-level approval within the Criminal Division, and DOJ committed to reviewing existing monitorships. DOJ leadership said that some monitorships were continued and others terminated where companies could reach compliance on their own, and that companies often described the monitor relationship as adversarial. [proskauer](https://www.proskauer.com/insights/get-pdf/28922)[womblebonddickinson](https://www.womblebonddickinson.com/us/node/16135)
- **Candidate pool**: companies subject to a monitorship may recommend a pool of preferred candidates for the selection process. [jdsupra](https://production.jdsupra.com/legalnews/the-exception-not-the-rule-doj-s-4159322)

These policies apply to Criminal Division matters. Other DOJ components, other agencies, and state authorities may follow different practices, and policy can change. Verify the current policy for any specific matter.

#### Monitor Selection and Independence

Independence is the central requirement. Considerations include:

- **Conflicts of interest**: prior or current engagements with the institution (audit, advisory, or legal) can disqualify a candidate. Agreements commonly include a post-engagement cooling-off period that restricts the monitor and its firm from taking work with the institution.
- **Qualifications**: experience in AML program design, forensic accounting, data analytics, and regulatory expectations, plus a team with relevant language and jurisdiction skills.
- **Resources and cost discipline**: ability to staff efficiently, meet budget estimates, and avoid scope creep.
- **Objectivity and process**: transparent methodology, documented evidence, and fairness to management.
- **Fee structure**: no contingent compensation, and rates within any policy caps.

#### Monitorship Lifecycle

```mermaid
flowchart TD
    A["Resolution: DPA, NPA, or plea with monitor provision"] --> B["Candidate nomination and government selection"]
    B --> C["Engagement, conflict checks, budget approval"]
    C --> D["Work plan and initial risk assessment"]
    D --> E["Review year: documents, interviews, testing, site visits"]
    E --> F["Report to government with recommendations"]
    F --> G["Company response and remediation of recommendations"]
    G --> H["Follow-up reviews and testing"]
    H --> I{"Program reasonably designed and working?"}
    I -- "No" --> J["Extension or additional measures"]
    J --> H
    I -- "Yes" --> K["Certification by company, monitor conclusion"]
    K --> L["Termination of monitorship"]
```

#### What the Monitor or Consultant Does

- Reviews policies, risk assessments, governance records, and committee minutes.
- Interviews executives, the compliance function, front-line staff, and technology teams.
- Tests controls and transactions, often with its own data analytics.
- Benchmarks against peer practices and regulatory expectations.
- Issues written reports with findings and recommendations, to which the company responds in writing.
- Assesses sustainability, including whether the institution can test and improve itself without external help.

#### Managing the Engagement (Institution Perspective)

1. **Prepare early**: assemble a data room, assign a senior liaison, and complete a candid self-assessment before the monitor arrives.
2. **Follow the "no surprises" principle**: raise issues proactively and keep the government informed through the agreed channels.
3. **Control scope and cost**: align on the work plan, track hours against the approved budget, and use the escalation path for disputes.
4. **Document responses**: for each recommendation, record the decision (accept, modify, or decline with rationale), owner, and completion evidence.
5. **Protect independence**: do not attempt to influence findings, retaliate against employees who speak candidly, or restrict access.
6. **Plan the exit**: build the internal testing and QA capabilities that must persist once the monitor leaves.

---

### Forensic Accounting Perspective

Forensic accountants and investigators contribute in several roles:

- **On the consultant or monitor team**: designing sampling, performing data analytics, reperforming controls, and reviewing source documents.
- **For the institution**: supporting lookback execution, building defensible methodologies, and advising on root cause and quantification.
- **For prosecutors and regulators**: tracing funds, quantifying exposure, and analyzing the institution's monitoring failures and customer activity.
- **In disputes**: serving as experts on error rates, causation, and penalty calculations.

Typical techniques include:

- **Population completeness testing**: reconcile transactions across systems and flag unmonitored channels.
- **Retroactive scenario execution** and peer-group outlier analysis (for example, deposits clustering just below reporting thresholds).
- **Network and link analysis** to identify related parties, shell structures, and funnel accounts.
- **Time-series and velocity analysis** to detect rapid movement of funds.
- **Cash-intensive business reasonableness tests**, such as reconstructing plausible revenue from purchases, utilities, and inventory.
- **Point-in-time sanctions re-screening**, using list versions effective on each historical date and checking current-list exposure separately.
- **Document-based testing** of SAR narratives and supporting evidence.

For a cluster-detection test on deposit amounts, a forensic accountant can compare a customer's share of deposits within a narrow band to a peer baseline $p_0$:

$$z = \frac{\hat{p} - p_0}{\sqrt{\dfrac{p_0(1 - p_0)}{n}}}$$

With small expected counts, an exact binomial test is more reliable than the normal approximation. The result is an indicator for investigation rather than proof of intent.

---

### Governance, Reporting, and Closure

- **Board oversight**: orders often require a board or management-level compliance committee, regular reporting, and board approval of action plans. Directors should challenge timelines, resource adequacy, and validation evidence.
- **Management accountability**: assign named executives for each workstream, and consider the incentive and accountability implications of repeated failures.
- **Regulator communication**: maintain a single, consistent narrative across regulators and authorities. Differences in what is told to FinCEN, the OCC, the Federal Reserve, DOJ, OFAC, and state authorities create risk.
- **Closure**: for regulatory orders, termination typically requires the regulator to determine that the institution is in compliance, with sustained evidence. For DOJ agreements, closure typically follows a monitor's conclusion and company certification, though extensions are possible if goals are not met.
- **Cost transparency**: remediation is expensive and prolonged. The costs include consultants, staff, technology, and business restrictions.

---

### Recent Developments and Case Illustrations

The matters below are illustrative of current practice. Facts should be verified against the primary orders.

#### TD Bank

In October 2024 the OCC imposed a $434 billion asset cap on the bank's U.S. retail banking operations. DOJ and FinCEN required the bank to appoint a monitor, whose costs are paid from a pool of roughly $500 million earmarked for compliance work. The OCC order required the bank to engage an OCC-approved independent consultant for an end-to-end review of its BSA/AML framework, with quarterly progress reports. Management has described moving into a validation phase, with 2026 remediation expenses rising to about $550 million, mainly because of a lookback exercise and accelerated management actions. This case shows multiple authorities, overlapping consultants and monitors, and the shift from remediation to validation and lookbacks. [www.bankingdive.com +3](https://www.bankingdive.com/news/td-asset-cap-3b-penalty-aml-woes-doj-occ-fed-fincen/729506/)

#### UBS Financial Services (FinCEN, 2026)

UBS Financial Services Inc. agreed to a 2026 consent order with FinCEN for willful BSA violations, resulting in a $125 million civil penalty. The order required an independent consultant to conduct a SAR lookback, with the review potentially requiring additional SAR filings, and a second, FinCEN-approved consultant to conduct a multi-phase review of the AML program's effectiveness. The order was based largely on the firm's failure to implement changes after a 2018 consent order. The lesson is that unfinished remediation commitments are treated as aggravating, and that regulators expect remediation to be completed and sustained. [fincen imposes 125 million civil penalty against ubsfs continued anti money laundering +2](https://www.millerchevalier.com/index%2Ephp/publication/fincen-imposes-125-million-civil-penalty-against-ubsfs-continued-anti-money-laundering)

#### American Express National Bank (OCC and Federal Reserve, 2026)

The OCC order coupled a $350 million penalty with extensive remediation and an independent third-party SAR lookback. The consultant must review historical monitoring, investigation, decisions, and reporting to determine whether unreported activity should have produced SARs and whether filed SARs need correction. [haynesboone](https://www.haynesboone.com/news/alerts/joint-occ-federal-reserve-actions-highlights-aml-enforcement-priorities)[haynesboone](https://www.haynesboone.com/news/alerts/joint-occ-federal-reserve-actions-highlights-aml-enforcement-priorities.pdf)

#### Community Banks and Fintech Partnerships

In April 2026 the OCC issued a consent order against a New York federal savings association requiring a compliance committee, an action plan, a consultant to conduct a BSA-program assessment, and a consultant-led SAR lookback. The central failure was that the bank significantly expanded its payment processing operations without commensurate controls. Smaller institutions with partnership models are exposed to the same remediation tools as large banks. [gibsondunn](https://www.gibsondunn.com/mid-year-developments-in-anti-money-laundering-in-2026/)[jdsupra](https://www.jdsupra.com/legalnews/the-occ-s-recent-consent-order-is-a-9422725/)

#### State and Non-Bank Matters

In a 2026 Texas and Colorado action, a money transmitter agreed to engage an independent compliance consultant within 90 days, with quarterly reviews of corrective actions. Quarterly progress reports were required for up to two years. State regulators use similar consultants and reporting cadences. [orrick](https://infobytes.orrick.com/2026-07-17/texas-and-colorado-fine-money-transmitter-200k-over-alleged-bsa-aml-program-failures/)[natlawreview](https://natlawreview.com/article/texas-and-colorado-enter-joint-aml-enforcement-action-against-money-transmitter)

---

### International Approaches

| Jurisdiction | Mechanism | Notes |
| --- | --- | --- |
| United Kingdom | "Skilled person" reviews under section 166 of the Financial Services and Markets Act 2000, requested or required by the Financial Conduct Authority | Skilled person reports go to the regulator, and the firm typically bears the cost |
| Australia | External compliance auditor that AUSTRAC may require under the AML/CTF Act | Often used to assess and track remediation |
| Singapore | Independent reviewers directed by the Monetary Authority of Singapore | Used for control weaknesses and remediation validation |
| Canada | Compliance agreements and administrative penalties by FINTRAC | Remediation and monitoring commitments |
| European Union | National supervisors; the EU Anti-Money Laundering Authority is being established | Harmonization is ongoing |

Cross-border programs must also address data-sharing restrictions (data protection laws, bank secrecy laws, and SAR-secrecy rules), which can limit how historical data can be moved to consultants. Confirm requirements early.

---

### Pitfalls and Practical Checklist

**Common Pitfalls**

- Underscoping the lookback and then being forced to expand after high error rates.
- Poor data reconciliation, so that populations are incomplete.
- Inconsistent reviewer standards and hindsight bias.
- Treating late SAR filings as administrative rather than as substantive reports to law enforcement.
- Failing to track commitments with owners, dates, and closure evidence.
- Declaring remediation complete before independent validation.
- Weak independence in consultants or monitors, or an adversarial relationship that slows progress.
- Neglecting sustainability, so the institution reverts once oversight ends.

**Checklist**

1. Read the order or agreement and list every obligation, deadline, and approval requirement.
2. Establish governance, privilege and CSI handling, and conflict checks for all reviewers.
3. Define lookback period, populations, sampling design, and expansion triggers, and agree them with the authority.
4. Reconcile data and document gaps.
5. Standardize review criteria, train and calibrate reviewers, and apply layered QA.
6. File SARs, CTRs, and corrections promptly, with clear narratives, and escalate sanctions findings.
7. Conduct root cause analysis and build a remediation roadmap tied to commitments.
8. Maintain a commitment register with closure evidence and independent validation.
9. Manage consultants and monitors through a work plan, budget, and regular touchpoints.
10. Build sustainability: KRIs, testing, training, and clear ownership.
11. Report consistently to the board and to all authorities.
12. Plan for exit by building internal testing and QA capacity.

**Conclusion**

Lookbacks, remediation, and independent oversight form a connected sequence. The lookback quantifies what the old program missed, remediation fixes why it happened, and consultants or monitors test whether the fix works and will last. Strong programs treat the sequence as a single managed effort: reconciled data, defensible sampling, consistent decisions, honest root cause analysis, validated closure, and a plan for operating without outside oversight. Forensic accountants add the most value by making the numbers reliable, the methodology defensible, and the conclusions traceable to evidence.

**Related Topics**

- SAR Quality, Narratives, and Continuing Activity Reporting
- Transaction Monitoring Scenario Design and Tuning
- Above-the-Line and Below-the-Line Testing
- Customer Due Diligence and Beneficial Ownership Remediation
- Sanctions Lookbacks and Voluntary Self-Disclosure
- DOJ Corporate Enforcement Policy and Evaluation of Corporate Compliance Programs
- FinCEN and OCC Enforcement Actions and Penalty Factors
- Model Risk Management for AML Systems
- Regulatory Examination Management and MRA Response
- Whistleblower Programs and Internal Investigations