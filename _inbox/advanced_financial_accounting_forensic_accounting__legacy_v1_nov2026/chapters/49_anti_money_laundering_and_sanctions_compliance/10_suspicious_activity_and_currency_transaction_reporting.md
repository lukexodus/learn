## Suspicious Activity and Currency Transaction Reporting


### Overview and Purpose

Suspicious Activity Reports (SARs) and Currency Transaction Reports (CTRs) are the two main reporting mechanisms of the U.S. **Bank Secrecy Act (BSA)**. The BSA is the 1970 statute, codified at 31 U.S.C. §5311 et seq. and implemented through 31 C.F.R. Chapter X. It requires financial institutions to keep records and file reports that help detect and prosecute money laundering, terrorist financing, tax evasion, and other financial crime. The **Financial Crimes Enforcement Network (FinCEN)** administers the BSA, collects the filings, and makes them available to law enforcement and regulators.

The two reports work differently:

| Attribute | Currency Transaction Report (CTR) | Suspicious Activity Report (SAR) |
| --- | --- | --- |
| Trigger | Objective: currency transactions totaling more than $10,000 in one business day | Subjective: the institution knows, suspects, or has reason to suspect illicit activity |
| Judgment required | Low (rule-based, aggregation logic) | High (investigation and narrative) |
| Form | FinCEN Form 112 | FinCEN SAR (Form 111) |
| Filing deadline | 15 calendar days after the transaction | 30 calendar days after initial detection (up to 60 if no suspect is identified) |
| Customer notification | Not prohibited | Strictly prohibited (confidentiality) |
| Record retention | 5 years | 5 years from filing |
| Liability protection | None needed | Statutory safe harbor, 31 U.S.C. §5318(g)(3) |

**Key Points**

- A CTR is a *volume-based* report on cash movement. It does not allege wrongdoing.
- A SAR is a *judgment-based* report on behavior, and it is confidential.
- **Structuring** (breaking up cash transactions to evade a CTR) is itself a federal crime, whether or not the money is from a lawful source.
- Forensic accountants use these filings, and the underlying records, as leads, as evidence of concealment, and as benchmarks for testing an institution's compliance program.

---

### Legal and Regulatory Framework

#### Core Statutes

- **31 U.S.C. §5313**: authorizes currency transaction reporting.
- **31 U.S.C. §5318(g)**: authorizes SAR filing and imposes the confidentiality (anti-"tipping off") rule. §5318(g)(3) provides the safe harbor.
- **31 U.S.C. §5324**: prohibits structuring.
- **31 U.S.C. §§5321, 5322**: civil and criminal penalties for BSA violations.
- **USA PATRIOT Act (2001)**: expanded the BSA, including information sharing under Section 314.
- **Anti-Money Laundering Act of 2020 (AMLA)**: directs FinCEN to review reporting thresholds and forms, strengthens penalties for repeat violators, and created a whistleblower program (31 U.S.C. §5323).

#### Implementing Regulations by Institution Type

| Institution | CTR rule | SAR rule | SAR threshold |
| --- | --- | --- | --- |
| Banks | 31 C.F.R. §1010.311 | §1020.320 | $5,000 (see tiers below) |
| Casinos and card clubs | §1021.311 | §1021.320 | $5,000 |
| Money services businesses (MSBs) | §1022.311 | §1022.320 | $2,000 |
| Broker-dealers | §1023.311 | §1023.320 | $5,000 |
| Mutual funds | §1024.311 | §1024.320 | $5,000 |
| Insurance companies | n/a (SAR rule applies to covered products) | §1025.320 | $5,000 |
| Futures commission merchants and introducing brokers | §1026.311 | §1026.320 | $5,000 |
| Loan or finance companies | n/a | §1029.320 | $5,000 |

Banks also file under their primary federal regulator's rule, for example 12 C.F.R. §21.11 (OCC), §208.62 (Federal Reserve), §353 (FDIC), and §748.1(c) (NCUA).

#### Related Reporting Obligations

| Obligation | Threshold or trigger | Form or record |
| --- | --- | --- |
| Cash received in a trade or business (non-financial institutions) | More than $10,000 in cash, 26 U.S.C. §6050I and 31 U.S.C. §5331 | Form 8300 |
| Cross-border transport of currency or monetary instruments | More than $10,000 | FinCEN Form 105 (CMIR) |
| Foreign bank account reporting | Aggregate foreign accounts above $10,000 | FinCEN Form 114 (FBAR) |
| Sale of monetary instruments for currency | $3,000 to $10,000 | Monetary instrument log, 31 C.F.R. §1010.415 |
| Funds transfer recordkeeping and Travel Rule | $3,000 or more | 31 C.F.R. §1010.410 |
| Geographic Targeting Orders (GTOs) | FinCEN may temporarily lower thresholds for specified areas or transaction types under 31 U.S.C. §5326 | Order-specific. Current GTOs change frequently, so verify. |

---

### Currency Transaction Reporting

#### What Is "Currency"?

For CTR purposes, currency means the coin and paper money of the United States or of any other country that is designated as legal tender and circulates as a medium of exchange. Checks, wires, money orders, cashier's checks, and (as the rule is currently written) virtual currency are **not** currency for CTR purposes.

#### Reporting Trigger

A financial institution must report each deposit, withdrawal, exchange of currency, or other payment or transfer involving **more than $10,000** in currency. The comparison is "more than," so a transaction of exactly $10,000 is not reportable. The test applies to a single person, or a transaction on behalf of a single person, in **one business day**.

$$\sum_{i=1}^{n} c_i^{\,in} > 10{,}000 \quad \text{or} \quad \sum_{j=1}^{m} c_j^{\,out} > 10{,}000$$

#### Aggregation Rules

- Multiple currency transactions are treated as a single transaction if the institution has knowledge that they are by or on behalf of the same person and total more than $10,000 in one business day.
- Aggregation spans branches, ATMs, teller lines, night depositories, and any other channel the institution operates.
- **Cash-in** and **cash-out** are aggregated separately and are **not netted** against each other.
- Aggregation applies both to the person conducting the transaction and to the person on whose behalf it is conducted. A courier depositing cash for three business accounts generates reporting on the courier *and* on each beneficiary.
- For banks, a "business day" is the day the institution routinely posts transactions to customer accounts.

#### Filing Mechanics

1. Complete FinCEN Form 112 electronically through BSA E-Filing.
2. File within **15 calendar days** after the transaction date.
3. Verify and record the identity of the individual conducting the transaction (government-issued ID, with the ID number captured).
4. Retain a copy for **5 years** from the filing date.
5. Customers may be told that a CTR is being filed. The confidentiality rule applies only to SARs.

The form has three parts: Part I (person involved, which includes both the conductor and the person on whose behalf the transaction is conducted), Part II (amount and type of transaction), and Part III (the filing institution).

#### Exemptions for Banks

Banks may designate certain customers as **exempt persons** by filing FinCEN Form 110 (Designation of Exempt Person) within 30 days of the first reportable transaction that they wish to exempt.

- **Phase I exempt persons**: banks, federal or state government agencies, entities listed on major U.S. exchanges, and majority-owned subsidiaries of listed entities.
- **Phase II exempt persons**: non-listed businesses and payroll customers, subject to eligibility conditions such as a minimum relationship period, frequent reportable transactions, and a limit on revenue from ineligible business types. Ineligible types include, for example, certain professional services, vehicle sales, pawn brokerage, and gaming.
- Exempt persons require periodic eligibility review. Some designations also require biennial renewal, so confirm the current schedule in §1020.315.
- Exemptions do **not** relieve the bank of its SAR obligations. Unusual activity by an exempt customer must still be monitored and reported.

#### Worked Example: CTR Aggregation

**Example**

| Customer | Date | Branch | Direction | Amount |
| --- | --- | --- | --- | --- |
| C1 | Mar 2 | A | Cash-in | $6,500 |
| C1 | Mar 2 | B | Cash-in | $4,200 |
| C1 | Mar 3 | A | Cash-in | $3,000 |
| C2 | Mar 2 | A | Cash-in | $8,000 |
| C2 | Mar 2 | A | Cash-out | $7,000 |

- **C1, Mar 2**: $6,500 + $4,200 = $10,700 in cash-in, which exceeds $10,000, so a CTR is required. It is due within 15 calendar days, by **Mar 17**. The $3,000 on Mar 3 is a new business day and is not reportable on its own.
- **C2, Mar 2**: $8,000 cash-in and $7,000 cash-out are each below the threshold and are not netted or combined (the combined $15,000 is irrelevant). No CTR is required. A SAR is not automatically required either, but the pattern may deserve review if it recurs.

---

### Structuring

#### Definition and Law

**Structuring** is the act of conducting or attempting to conduct one or more transactions, in any amount, at one or more institutions, on one or more days, **for the purpose of evading** a CTR requirement. It is prohibited under 31 U.S.C. §5324 and defined at 31 C.F.R. §1010.100(xx).

- The funds need not come from an illegal source. Structuring lawfully earned cash is still a violation.
- In *Ratzlaf v. United States* (1994), the Supreme Court held that the prior statute required proof the defendant knew structuring was unlawful. Congress then amended the law in 1994 to remove that requirement. Today the prosecution must prove intent to evade the reporting requirement.
- Criminal penalties include up to 5 years of imprisonment, and up to 10 years where the violation occurs alongside another federal offense or as part of a pattern of illegal activity involving more than $100,000 in a 12-month period. Civil forfeiture under 18 U.S.C. §981 may also apply. Federal policy has at times narrowed the use of forfeiture in "structuring-only" cases, so enforcement practice varies.
- An institution, employee, or third party that assists a customer in structuring may also be liable.

#### Red Flags

- Repeated cash deposits just below $10,000 (for example $9,000 to $9,900).
- Multiple same-day deposits at different branches or ATMs that together exceed $10,000.
- A customer who reduces a cash amount or abandons a transaction after being told a CTR will be filed.
- Use of multiple individuals ("smurfs") to deposit cash into the same account.
- Purchases of monetary instruments in amounts just under recordkeeping thresholds (for example $2,900 to $3,000).
- Sudden changes in deposit size and frequency that do not fit the stated business model.

#### Statistical Screening for Structuring

A forensic accountant can test whether a customer's cash deposits cluster abnormally in a band just below the threshold. Compare the customer's observed proportion $\hat{p}$ with a peer baseline $p_0$:

$$z = \frac{\hat{p} - p_0}{\sqrt{\dfrac{p_0(1 - p_0)}{n}}}$$

**Example**: A customer makes $n = 40$ cash deposits, and 18 fall between $9,000 and $9,999. The peer baseline for that band is $p_0 = 0.05$.

$$\hat{p} = \frac{18}{40} = 0.45, \qquad z = \frac{0.45 - 0.05}{\sqrt{0.05 \times 0.95 / 40}} \approx 11.6$$

The deviation is very large. However, $n p_0 = 2$ is below the usual rule-of-thumb of 5 for the normal approximation, so an **exact binomial test** is the more defensible choice in a report. In either case, the result is an *indicator* that supports investigation, not proof of intent.

---

### Suspicious Activity Reporting

#### The Legal Standard

A bank must file a SAR for a transaction (or pattern of transactions) conducted or attempted by, at, or through the bank that meets a dollar threshold and where the bank **knows, suspects, or has reason to suspect** one of the following:

1. The transaction involves funds from illegal activity, or is intended to hide such funds.
2. The transaction is designed to evade BSA requirements, including through structuring.
3. The transaction has no business or apparent lawful purpose, or is not the sort in which the customer would normally engage, and the bank knows of no reasonable explanation after examining the available facts.
4. The transaction involves use of the bank to facilitate criminal activity.

#### Dollar Thresholds for Banks

| Situation | Threshold |
| --- | --- |
| Insider abuse involving any amount | Any amount |
| Violations where a suspect can be identified | Aggregate $5,000 or more |
| Violations where no suspect can be identified | Aggregate $25,000 or more |
| Potential money laundering or BSA violations | Aggregate $5,000 or more |

Institutions may also file a **voluntary SAR** below these thresholds. Voluntary SARs receive the same safe harbor and confidentiality protection.

#### Filing Clock

- **Day 0**: the institution detects facts that may constitute a basis for filing.
- **Day 30**: the SAR is due. If no suspect has been identified, the institution may take an extra 30 days to try to identify one, but the SAR may not be delayed **more than 60 days** from detection.
- **Ongoing violations** that require immediate attention (for example, an active scheme or terrorist financing) should be reported to law enforcement by telephone *in addition to* filing a timely SAR.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 200" role="img" aria-label="SAR filing timeline">
<title>SAR Filing Timeline (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">SAR Filing Timeline (svg_diagram)</text>
<line x1="40" y1="100" x2="680" y2="100" stroke="currentColor" stroke-width="2" />
<line x1="40" y1="92" x2="40" y2="108" stroke="currentColor" stroke-width="2" />
<line x1="160" y1="92" x2="160" y2="108" stroke="currentColor" stroke-width="2" />
<line x1="280" y1="92" x2="280" y2="108" stroke="currentColor" stroke-width="2" />
<line x1="520" y1="92" x2="520" y2="108" stroke="currentColor" stroke-width="2" />
<line x1="640" y1="92" x2="640" y2="108" stroke="currentColor" stroke-width="2" />
<text x="40" y="132" text-anchor="start" font-size="12" fill="currentColor">Day 0: detection</text>
<text x="160" y="76" text-anchor="middle" font-size="12" fill="currentColor">Day 30: initial SAR due</text>
<text x="280" y="132" text-anchor="middle" font-size="12" fill="currentColor">Day 60: outer limit if no suspect</text>
<text x="520" y="76" text-anchor="middle" font-size="12" fill="currentColor">Day 120: 90-day period ends</text>
<text x="640" y="132" text-anchor="middle" font-size="12" fill="currentColor">Day 150: continuing SAR</text>
</svg>

#### Continuing Activity

Prior FinCEN guidance suggested that institutions file a continuing-activity SAR at least every 90 days, and many examiners treated this as an expectation. In October 2025, FinCEN and the federal banking agencies issued four FAQs to relieve some of this burden.

- FinCEN clarified that institutions are not required to conduct a separate review of a customer or account after filing a SAR to determine whether suspicious activity has continued. Ongoing risk-based monitoring still applies. [mayerbrown](https://www.mayerbrown.com/ja/insights/publications/2025/11/fincen-publishes-faqs-to-reduce-certain-compliance-burdens-associated-with-sar-filings)
- Institutions that **choose** to follow the prior continuing-activity approach use this timeline: initial SAR on day 30, the 90-day review period ends on day 120, and the continuing-activity SAR is filed by day 150. The old 120-day deadline was replaced by a 150-day window, and continuing SARs do not need to be filed at fixed 90-day intervals. [orrick](https://www.orrick.com/fr-FR/Insights/2025/10/FinCEN-Issues-FAQs-Clarifying-SAR-Reporting-Requirements)[vinciworks](https://vinciworks.com/blog/us-treasury-announces-significant-change-to-sar-process/)
- When a continuing-activity SAR is filed, the date range for the suspicious activity should cover the entire review period it reports.

#### Structuring and Near-Threshold Activity

A SAR is required for structuring-related activity only where the institution knows, suspects, or has reason to suspect that the transactions are designed to evade CTR reporting. Transactions near the $10,000 level do not automatically indicate structuring and do not by themselves create a SAR obligation. Alert logic should therefore look for intent indicators (patterns, customer behavior, explanations) rather than a mechanical dollar band alone. [kslaw](https://www.kslaw.com/insights/articles/fincen-relaxes-suspicious-activity-reporting-requirements-via-four-new-faqs)[wolterskluwer](https://www.wolterskluwer.com/nb-no/expert-insights/bsa-aml-in-2025-2026)

#### Decisions Not to File

The October 2025 FAQs also addressed documentation of decisions not to file. Documenting no-SAR decisions is treated as optional rather than mandatory. Many institutions still document them because the record helps defend the decision in an examination or litigation. This is a risk-management judgment, not a legal requirement. [amlwatcher](https://amlwatcher.com/blog/how-to-write-sar-narrative/)

#### SAR Form Structure

| Part | Content |
| --- | --- |
| Part I | Subject information (individuals or entities, identifiers, addresses, relationships to the institution) |
| Part II | Suspicious activity information: dates, amounts, instrument types, and activity categories (structuring, money laundering, fraud, cyber event, terrorist financing, and others) |
| Part III | Information about the institution where the activity occurred |
| Part IV | Filing institution contact information |
| Part V | Narrative |

#### Writing the Narrative

The narrative is the most valuable and most frequently criticized part of a SAR. A sound narrative covers the classic **who, what, when, where, why, and how**:

- **Who**: subjects, roles, relationships, and account holders.
- **What**: the instruments, products, and amounts.
- **When**: dates or ranges, and whether the activity is ongoing.
- **Where**: branches, channels, jurisdictions, and counterparties.
- **Why**: the reason the activity is suspicious, including why it departs from the customer's profile.
- **How**: the mechanics of the scheme (for example, funnel account, layering through shell companies, or trade-based manipulation).

**Example (sanitized SAR narrative extract)**

> Between 2 March and 6 March, the subject, a retail restaurant owner, made four cash deposits of $9,500, $9,400, $9,600, and $9,300 (total $37,800) at two branches. The subject's stated monthly cash receipts are approximately $12,000. Deposits were made by the subject and by an unidentified second individual. When asked by a teller whether the $9,600 deposit would be reportable, the subject asked to reduce the amount and returned later that day. The pattern is inconsistent with the stated business profile and appears designed to avoid CTR reporting.

#### Confidentiality and the Safe Harbor

- **Confidentiality**: A SAR, and any information that would reveal its existence, may not be disclosed to the subject or to any person involved in the transaction. This restriction is statutory (31 U.S.C. §5318(g)(2)) and also appears in each SAR regulation. Unauthorized disclosure can lead to civil and criminal liability.
- **Permitted sharing**: SARs may be shared with FinCEN, law enforcement, and federal or state supervisors. Within a corporate structure, FinCEN guidance permits sharing with certain parents and affiliates for purposes consistent with the BSA.
- **Underlying facts** (transaction records, account documents) are not protected by the SAR confidentiality rule and may be produced in response to subpoenas.
- **Safe harbor**: The institution and its directors, officers, employees, and agents are protected from civil liability under any federal or state law, including contractual and arbitration agreements, for filing a SAR or for not notifying the subject.
- **Record retention**: The SAR and its supporting documentation must be kept for 5 years from the filing date. Supporting documentation is deemed filed with the SAR and must be provided on request to FinCEN, law enforcement, and supervisors.

---

### SAR Lifecycle and Program Design

```mermaid
flowchart TD
    A["Data ingestion: transactions, KYC, CDD"] --> B["Monitoring: rules, scenarios, models"]
    B --> C["Alert generated"]
    C --> D{"Alert triage: false positive?"}
    D -- "Yes" --> E["Close alert with rationale"]
    D -- "No" --> F["Case opened: investigation"]
    F --> G["Review customer profile, counterparties, account history"]
    G --> H{"Know, suspect, or reason to suspect?"}
    H -- "No" --> I["Close case, optional no-SAR documentation"]
    H -- "Yes" --> J["Draft SAR narrative"]
    J --> K["Quality assurance and SAR committee review"]
    K --> L["E-file via BSA E-Filing within 30/60 days"]
    L --> M["Post-filing: board notice, account action, retention"]
    M --> N["Continuing activity assessment via ongoing monitoring"]
```

```mermaid
flowchart TD
    A["Cash transaction at institution"] --> B{"Currency involved?"}
    B -- "No" --> Z["Not a CTR event"]
    B -- "Yes" --> C["Aggregate by person and direction for the business day"]
    C --> D{"Total more than 10,000?"}
    D -- "No" --> E["No CTR. Screen for structuring indicators"]
    D -- "Yes" --> F{"Customer is a valid exempt person?"}
    F -- "Yes" --> G["No CTR. Continue SAR monitoring"]
    F -- "No" --> H["File Form 112 within 15 calendar days"]
    H --> I["Retain copy for 5 years"]
```

#### Core Program Components

- **Monitoring and detection**: rule-based scenarios (structuring, rapid movement of funds, funnel accounts), customer-segmented thresholds, and, increasingly, machine-learning models. Models fall under model-risk-management expectations (for example, SR 11-7 and OCC 2011-12).
- **Case management**: documented triage, investigation steps, evidence, and disposition rationale.
- **SAR governance**: a SAR committee or equivalent decision body, with escalation criteria. Banks must notify the board of directors (or a designated committee) of SAR filings as required by their regulator.
- **Quality assurance**: independent review of sampled SARs for timeliness, completeness, and narrative quality.
- **Independent testing**: periodic audit of the whole reporting process, including CTR aggregation logic and exemption lists.
- **Training**: role-specific training for tellers, relationship managers, investigators, and management.
- **Data integrity**: customer identification data, entity resolution, and cash-channel mapping directly determine whether CTR aggregation is correct.

#### Program Metrics

Conversion rates help evaluate monitoring effectiveness.

**Example**: An institution generates 12,000 alerts, opens 1,800 cases, and files 360 SARs.

$$\text{Alert-to-case} = \frac{1{,}800}{12{,}000} = 15\%, \qquad \text{Case-to-SAR} = \frac{360}{1{,}800} = 20\%, \qquad \text{Alert-to-SAR} = \frac{360}{12{,}000} = 3\%$$

A very low conversion rate may point to over-alerting and wasted effort. A very high one may point to under-alerting that only catches obvious cases. Neither number alone proves the program is good or bad, so compare against peers and the institution's risk profile.

---

### Typologies and Red Flags

| Typology | Typical indicators | Forensic analytic procedures |
| --- | --- | --- |
| Structuring | Repeated deposits just below $10,000, multiple depositors, multiple branches | Daily aggregation, band-frequency test, depositor link analysis |
| Funnel accounts | Cash deposited in one geography, withdrawn in another, rapid turnover | Geographic deposit and withdrawal mapping, velocity analysis |
| Shell company layering | No operations, pass-through transfers, nominee owners | Beneficial ownership tracing, counterparty graph analysis |
| Trade-based money laundering | Over- or under-invoicing, phantom shipments, mismatched goods and prices | Price benchmarking, customs data reconciliation |
| Cash-intensive business abuse | Deposits exceed plausible sales | Reconstruct revenue from purchases, utilities, and inventory (cash-expenditures and bank-deposits methods) |
| Elder financial exploitation | Unusual withdrawals, new signers, sudden transfers | Timeline reconstruction, signer and beneficiary review |
| Virtual currency | Use of mixers, high-risk exchanges, rapid conversion to fiat | Blockchain tracing, exchange and wallet attribution |
| Insider abuse | Employee overriding controls, exceptions for particular customers | Access-log review, exception analysis |

---

### Forensic Accounting Perspective

#### How Forensic Accountants Use the Reporting Regime

- **Compliance lookbacks and remediation**: reviewing historical alerts, cases, and filings to find missed or late SARs and incorrect CTRs, often at the direction of counsel or under a regulatory order.
- **Litigation and investigation support**: reconstructing cash flows using the **bank deposits method**, the **net worth method**, or the **cash expenditures method** to show unexplained income. Cash patterns in CTR-eligible ranges frequently support these analyses.
- **Law enforcement support**: BSA data are an investigative lead source. FinCEN makes SARs and CTRs available to law enforcement through FinCEN Query. A SAR is not itself evidence at trial. Investigators build the case from the underlying records.
- **Expert testimony**: explaining aggregation, structuring patterns, and normal versus abnormal cash behavior.

#### Information Sharing

- **Section 314(a)**: lets federal law enforcement, through FinCEN, request that institutions search their records for named subjects. Institutions search accounts held in the preceding 12 months and transactions in the preceding 6 months, and respond within 14 days.
- **Section 314(b)**: allows participating institutions to share information with each other about possible money laundering or terrorist financing. It carries a safe harbor, provided the institution has filed the required notice with FinCEN.

#### Testing SAR Program Quality

A common forensic engagement is a sample-based review of SAR files. Define attributes such as:

1. Filed within the 30/60-day limit.
2. Complete subject and account information.
3. Narrative answers who, what, when, where, why, and how.
4. Supporting documents are retained.
5. Board notification was documented.
6. Continuing activity was considered through monitoring.

For **discovery sampling**, the sample size needed to have confidence $C$ of finding at least one deviation when the true deviation rate is at least $p$ is:

$$n = \frac{\ln(1 - C)}{\ln(1 - p)}$$

For $C = 95\%$ and $p = 5\%$: $n = \ln(0.05)/\ln(0.95) \approx 58.4$, so sample **59** files.

#### Code Example: CTR Aggregation and Structuring Screen

Behavior in production depends on data quality, entity resolution, and the institution's own definitions, so treat this as a teaching sketch rather than a production control.

**Example**

```python
import pandas as pd

CTR_THRESHOLD = 10_000

tx = pd.DataFrame({
    "customer_id": ["C1", "C1", "C1", "C2", "C2", "C3", "C3", "C3", "C3"],
    "date": pd.to_datetime([
        "2026-03-02", "2026-03-02", "2026-03-03", "2026-03-02", "2026-03-02",
        "2026-03-02", "2026-03-03", "2026-03-04", "2026-03-05",
    ]),
    "branch": ["A", "B", "A", "A", "A", "A", "A", "B", "A"],
    "direction": ["cash_in", "cash_in", "cash_in", "cash_in", "cash_out",
                  "cash_in", "cash_in", "cash_in", "cash_in"],
    "amount": [6500, 4200, 3000, 8000, 7000, 9500, 9400, 9600, 9300],
})

# 1) CTR candidates: aggregate by person, business day, and direction (no netting)
daily = (
    tx.groupby(["customer_id", "date", "direction"], as_index=False)["amount"].sum()
)
ctr_candidates = daily[daily["amount"] > CTR_THRESHOLD]
print(ctr_candidates)

# 2) Structuring screen: repeated cash-ins just below threshold within a short window
def structuring_flags(tx, lo=9_000, hi=10_000, window_days=5, min_events=3):
    near = tx[(tx.direction == "cash_in") & (tx.amount >= lo) & (tx.amount < hi)]
    flags = []
    for cid, g in near.groupby("customer_id"):
        g = g.sort_values("date")
        dates, amts = g["date"].tolist(), g["amount"].tolist()
        for d in dates:
            window = [a for dd, a in zip(dates, amts)
                      if d <= dd <= d + pd.Timedelta(days=window_days - 1)]
            if len(window) >= min_events:
                flags.append({"customer_id": cid, "window_start": d.date(),
                              "events": len(window), "total": sum(window)})
                break
    return pd.DataFrame(flags)

print(structuring_flags(tx))
```

**Output**



```
  customer_id       date direction  amount
0          C1 2026-03-02   cash_in   10700

  customer_id window_start  events  total
0          C3   2026-03-02       4  37800
```

The equivalent SQL for CTR aggregation (assuming a table `currency_transactions` with a resolved `person_id`):

```sql
SELECT person_id, business_date, direction, SUM(amount) AS total_currency
FROM currency_transactions
GROUP BY person_id, business_date, direction
HAVING SUM(amount) > 10000;
```

---

### Enforcement Lessons

The following cases are commonly cited for the reporting failures involved. Dollar figures are rounded from public announcements.

| Institution (year) | Core failures relevant to SAR/CTR |
| --- | --- |
| Riggs Bank (2004) | Failure to file SARs on large, unusual transactions tied to foreign embassy accounts, and weak monitoring |
| Wachovia (2010) | Failure to monitor and report suspicious activity connected to remittance and cash-shipment businesses, with large deferred-prosecution and penalty outcomes |
| HSBC (2012) | Inadequate monitoring of high-risk correspondent and cash flows, leading to a multi-billion-dollar resolution |
| Capital One (2021) | Failure to file SARs on suspicious transactions of check-cashing customers, with a civil money penalty from FinCEN |
| TD Bank (2024) | Systemic monitoring gaps in which large volumes of transactions went unmonitored, producing guilty pleas and combined penalties of roughly $3 billion |

**Common deficiencies**

- Late or missing SARs after alerts were closed without adequate investigation.
- Aggregation failures leading to missed or inaccurate CTRs (for example, across branches or related accounts).
- Poor narratives that do not explain why the activity is suspicious.
- Over-broad CTR exemptions that were never reviewed.
- Backlogs of unworked alerts.
- Tipping off or improper disclosure of SAR information.

---

### Recent and Emerging Developments

Regulatory settings in this area are changing, so verify current status with FinCEN, the Federal Register, and your regulator.

- **October 2025 SAR FAQs**: FinCEN released four FAQs on October 9, 2025, addressing structuring SARs, continuing activity reviews after a SAR, and documentation of decisions not to file. They were issued to clarify existing requirements and focus resources on the most useful reporting. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2025/11/fincen-publishes-faqs-to-reduce-certain-compliance-burdens-associated-with-sar-filings)
- **April 2026 AML/CFT program NPRM**: FinCEN published a proposed rule in April 2026 as a major reform of BSA program requirements, with parallel proposals from the OCC, FDIC, and NCUA. The proposal leaves SAR and CTR filing obligations in place while encouraging a more risk-based allocation of effort. [compliancehub](https://compliancehub.wiki/aml-bsa-joint-nprm-april-2026-financial-institution-compliance/)
- **Threshold reform pressure**: House Financial Services Committee Republicans in June 2026 urged FinCEN to raise CTR and SAR thresholds, noting they have not changed in decades. Legislation such as the STREAMLINE Act would raise the CTR threshold from $10,000 to $30,000 and reform SAR thresholds. Reporting in July 2026 indicated senior Treasury officials may take steps to raise these thresholds. At the time of this research, the CTR threshold remained $10,000. [Back to homepage +2](https://infobytes.orrick.com/2026-06-26/house-financial-services-committee-republicans-urge-fincen-to-finalize-bsa-rule-with-reduced-compliance-burdens/)
- **Stablecoin issuers**: A joint FinCEN and OFAC proposal under the GENIUS Act would give permitted payment stablecoin issuers SAR obligations with a $5,000 threshold, excluding secondary market transactions. [natlawreview](https://natlawreview.com/article/fincen-and-ofac-propose-amlcft-sanctions-framework-payment-stablecoin-issuers-under)
- **Form modernization**: industry commentators have called for simplifying CTR and SAR fields to reduce low-value data entry and give investigators cleaner data.

---

### Comparative International Regimes

| Jurisdiction | Suspicious report | Large cash report | Notes |
| --- | --- | --- | --- |
| United States | SAR (FinCEN) | CTR over $10,000 | Confidential SARs; statutory safe harbor |
| United Kingdom | SAR (National Crime Agency, UKFIU) under the Proceeds of Crime Act 2002 | No routine cash report | Consent ("defence against money laundering") regime; tipping-off offenses |
| European Union | Suspicious transaction report to national FIU | Varies by Member State | The EU AML Authority (AMLA) is being established; harmonization ongoing |
| Canada | STR (FINTRAC) | LCTR for CAD 10,000 or more | Also reports electronic funds transfers |
| Australia | SMR (AUSTRAC) | TTR for AUD 10,000 or more | Also reports international funds transfer instructions |
| Philippines | STR (Anti-Money Laundering Council) | Covered transaction report above PHP 500,000 in one banking day | Reporting periods and thresholds are set by the AMLC's rules and are subject to amendment, so confirm current issuances |

---

### Practical Compliance Checklist

1. Map every cash channel (branches, ATMs, night depositories, armored-car pickups) into the CTR aggregation engine.
2. Resolve customer identities so that related accounts and beneficiaries aggregate correctly.
3. Review exempt-person designations on the required schedule.
4. Calibrate structuring alerts to intent indicators and customer context, not a single dollar band.
5. Track SAR clocks from the date of *detection*, not the date of case assignment.
6. Maintain narrative templates and a QA rubric tied to who, what, when, where, why, and how.
7. Restrict SAR access and train staff on tipping-off rules.
8. Retain filings and supporting documents for 5 years and be able to produce them quickly.
9. Test the program independently and document remediation.
10. Monitor regulatory changes (thresholds, forms, FAQs) and update procedures promptly.

**Conclusion**

CTRs give regulators and law enforcement a standardized record of large cash movements, and SARs capture an institution's judgment about behavior that looks like crime. Strong programs get the mechanical parts right (aggregation, exemptions, deadlines) and invest in investigation quality and narrative clarity. For forensic accountants, understanding how these reports are triggered, what they omit, and how the underlying records can be reconstructed is central to both compliance reviews and fraud or money-laundering investigations.

**Related Topics**

- Customer Due Diligence and Beneficial Ownership
- Transaction Monitoring Models and Model Risk Management
- Know Your Customer and Customer Identification Programs
- Section 314(a) and 314(b) Information Sharing
- Net Worth, Bank Deposits, and Cash Expenditures Methods
- Trade-Based Money Laundering
- Virtual Asset Service Provider Compliance
- OFAC Sanctions Screening and Blocking Reports
- FinCEN Enforcement Actions and Penalty Calculation
- AML Whistleblower Program under the AMLA