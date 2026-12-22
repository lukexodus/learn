## Grant Accounting and Single Audit Requirements


### Overview

Government and not-for-profit entities receive a large share of their resources through **grants**: awards of money or property from a federal, state, local, or private provider to carry out a public or charitable purpose. Grants raise two kinds of questions. The first is **accounting**: when to recognize revenue or expense, how to classify net position, fund balance, or donor restrictions, and how to report advances, receivables, and conditions. The second is **compliance and assurance**: whether the money was spent as the award terms allow, and whether an independent auditor has tested that. For recipients of federal awards, the second question is answered by a **Single Audit** under the Single Audit Act and Subpart F of the Uniform Guidance (2 CFR Part 200).

Three frameworks interact:

- **Government recipients** follow GASB standards on nonexchange transactions (Statements No. 33 and 36), pass-through grants (Statement No. 24), deferred inflows and outflows (Statements No. 63 and 65), and custodial funds (Statement No. 84).
- **Not-for-profit recipients** follow FASB ASC 958-605 (contributions received), as clarified by ASU 2018-08 on conditional contributions and exchange transactions, with ASC 606 for exchange transactions.
- **All recipients of federal awards** follow the Uniform Guidance for administration, cost principles, subrecipient monitoring, and audits, plus the annual OMB Compliance Supplement for audit procedures.

Prerequisite refreshers. **Modified accrual** is the basis of accounting for governmental funds. It recognizes revenue when it is measurable and available (collectible within the current period or soon enough after to pay current liabilities; 60 days is common practice) and recognizes expenditures when the fund liability is incurred. **Full accrual** is used in government-wide, proprietary, and fiduciary statements and by not-for-profits. It recognizes revenue when earned or when eligibility is satisfied, regardless of cash timing.

Thresholds, rates, and effective dates have changed recently and may change again. Verify against the current eCFR text of 2 CFR Part 200, the applicable Compliance Supplement, and the current GASB and FASB codifications.

**Key Points**

- A grant is either a **nonexchange** transaction (resource provider receives no commensurate value) or an **exchange** transaction. The classification drives the accounting model.
- Governments recognize nonexchange grant revenue when **all eligibility requirements are met**. Purpose restrictions affect classification (restricted net position or fund balance), not timing.
- In governmental funds, revenue also has to be **available**. Receivables not collected within the availability period become **deferred inflows of resources** (unavailable revenue).
- Not-for-profits recognize a grant as revenue only after any **barrier** and **right of return or release** conditions are overcome. Cash received earlier is a **refundable advance**.
- A Single Audit is required when a non-federal entity expends $750,000 or more of federal awards in fiscal years starting before October 1, 2024, and $1,000,000 or more in fiscal years starting on or after October 1, 2024. [fac](https://support.fac.gov/hc/en-us/articles/18792372809101-Is-my-organization-required-to-conduct-a-Single-Audit)
- The audit covers the entire entity's federal programs through a **risk-based major program determination**, not every grant.
- The Schedule of Expenditures of Federal Awards (SEFA) is the foundation of the audit. Errors or omissions in it distort the audit scope.
- Single Audits are compliance and financial audits, not fraud examinations, but they produce findings that often start forensic work.

### Standards and Authority Map

| Source | Subject |
| --- | --- |
| Single Audit Act (31 U.S.C. 7501-7507) | Statutory basis for entity-wide audits of federal awards |
| 2 CFR Part 200, Subparts A-D | Definitions, general provisions, pre-award, post-award requirements |
| 2 CFR Part 200, Subpart E | Cost principles (allowable, allocable, reasonable costs; indirect costs) |
| 2 CFR Part 200, Subpart F | Audit requirements (applicability, SEFA, major programs, reporting, findings) |
| OMB Compliance Supplement | Annual audit procedures by program and by type of compliance requirement |
| Government Auditing Standards (GAGAS, the Yellow Book) | Auditor independence, competence, and reporting; required for Single Audits |
| AICPA AU-C Section 935 | Auditor responsibilities for compliance audits |
| GASB Statements 24, 33, 36, 63, 65, 84 | Government recipient and grantor accounting |
| FASB ASC 958-605 (ASU 2018-08), ASC 606 | Not-for-profit contributions and exchange transactions |
| 2 CFR Part 25, 170, 180 | Unique entity registration, subaward reporting, suspension and debarment |

### Grant Fundamentals

#### Types of Awards and Funding Arrangements

| Dimension | Types | Accounting relevance |
| --- | --- | --- |
| Source | Federal direct, federal pass-through (through a state or other entity), state, local, private foundation, corporate | Determines the compliance regime. Federal funds, including pass-through funds, count toward the Single Audit threshold |
| Payment method | Cost-reimbursement (expenditure-driven), advance payment, fixed-amount, formula (entitlement), block grant | Cost-reimbursement awards are earned as qualifying costs are incurred. Advances create liabilities or deferred inflows until earned |
| Purpose | Operating, capital, research, program-specific, general support | Determines program revenue classification and net position restrictions |
| Competition | Competitive (discretionary), formula, earmarked | Affects documentation of award terms |
| Relationship | Subaward (to a **subrecipient**) vs. procurement contract (with a **contractor**) | Subrecipients are monitored and may be audited. Contractors are procured and monitored differently |

#### Grant Lifecycle

```mermaid
flowchart TD
    A["Funding opportunity and application: UEI and SAM registration, budget, match commitment"] --> B["Award: notice of award, terms and conditions, period of performance"]
    B --> C["Set up: separate fund or project code, budget, cost allocation plan, time and effort system"]
    C --> D["Implementation: incur allowable costs, procure goods and services, monitor subrecipients"]
    D --> E["Draw funds or bill: reimbursement requests, advances, cash management"]
    E --> F["Reporting: financial reports, performance reports, subaward reports"]
    F --> G["Annual audit: SEFA, Single Audit if the threshold is met"]
    G --> H["Closeout: final report, return unspent funds, equipment disposition, record retention"]
    D --> E
```

#### Key Terms

| Term | Definition |
| --- | --- |
| Non-federal entity | A state, local government, Indian tribe, institution of higher education, or nonprofit organization that carries out a federal award as a recipient or subrecipient |
| Recipient (auditee) | A non-federal entity that receives a federal award directly from a federal agency |
| Pass-through entity | A non-federal entity that provides a subaward to a subrecipient to carry out part of a federal program |
| Subrecipient | A non-federal entity that receives a subaward to carry out part of a program. It makes programmatic decisions and is subject to the award's compliance requirements |
| Contractor | An entity that provides goods or services to the recipient under a procurement relationship |
| Assistance Listing number | The five-character identifier (formerly the CFDA number) of a federal program, for example 14.218 |
| Period of performance | The dates during which the recipient may incur costs and carry out the project |
| Questioned cost | A cost the auditor questions because of a violation of law or award terms, lack of documentation, or unreasonableness |
| Program income | Gross income earned by the recipient that is directly generated by the supported activity |
| Maintenance of effort / supplanting | Requirements that the recipient keep its own spending at a baseline and not replace its own funds with federal funds |

### Federal Award Administration Under the Uniform Guidance

#### Cost Principles

A cost charged to a federal award must be **necessary, reasonable, allocable, and consistently treated**, conform to GAAP and award limits, and be adequately documented. It must not be charged to another federal award for the same purpose or used to meet a cost-sharing requirement on another federal award, unless law permits. Selected controls the Compliance Supplement tests regularly:

- **Time and effort**: Salaries are supported by records that reasonably reflect the actual activity of each employee, with after-the-fact confirmation, not budget estimates alone.
- **Procurement**: Documented procurement procedures, competition appropriate to the dollar amount, cost or price analysis where required, and suspension and debarment checks.
- **Cash management**: Advances limited to minimum amounts needed and timed to actual immediate cash needs. Interest earned above the permitted small amount is remitted.
- **Period of performance**: Costs incurred outside the period of performance are unallowable unless authorized.
- **Equipment and real property**: Held, inventoried, and disposed of under the award's rules.
- **Program income**: Reported and used per the award terms.
- **Matching and cost sharing**: Verified, documented, allowable, and not double-counted.

#### Indirect Costs and the De Minimis Rate

A recipient may recover indirect (facilities and administration) costs through a negotiated indirect cost rate agreement (NICRA) or through the de minimis rate. For federal awards made on or after October 1, 2024, the de minimis rate rose to 15% of modified total direct costs (MTDC). The same revision raised the equipment definition threshold from $5,000 to $10,000 and the subaward amount included in MTDC from $25,000 to $50,000. Some agencies and states phase in these changes, so check the award terms. [hawkinsash](https://www.hawkinsash.cpa/?p=24472)[ca](https://www.cde.ca.gov/fg/ac/ic/uniformguidance2425ltr.asp)

$$MTDC=DC-EQ-CAP-OTH-\sum_{i}\max(0,\,S_i-50{,}000)$$

where $DC$ is total direct costs, $EQ$ is equipment, $CAP$ is capital expenditures, $OTH$ is other excluded items (for example patient care, rental costs, tuition, scholarships, and participant support costs), and $S_i$ is the amount of subaward $i$. Only the first $50,000 of each subaward stays in the base.

$$IDC=r\times MTDC$$

**Example**

A nonprofit with a $600,000 direct-cost budget elects the 15% de minimis rate on a new award.

| Direct cost | Amount | In MTDC? |
| --- | --- | --- |
| Salaries and fringe | $400,000 | Yes |
| Supplies | $50,000 | Yes |
| Equipment (unit cost above the equipment threshold) | $30,000 | No |
| Subaward to a partner | $120,000 | First $50,000 only |
| **Total direct costs** | **$600,000** |  |

$$MTDC=600{,}000-30{,}000-(120{,}000-50{,}000)=500{,}000$$



$$IDC=0.15\times500{,}000=75{,}000$$

**Output**: Total award budget is $675,000. A recipient that applied 15\% to the full $600,000 would claim $90,000 and over-recover $15,000, which would be a questioned cost.

#### Subrecipient Monitoring

A pass-through entity must determine whether an arrangement is a **subaward or a contract**, evaluate each subrecipient's risk, communicate required award information, monitor activities and compliance, verify that subrecipients meeting the audit threshold obtained audits, and issue a **management decision** on audit findings within the required period after the audit report is accepted. A pass-through entity may be cited in its own audit when it fails to monitor.

#### Record Retention, Closeout, and Mandatory Disclosure

- Records are generally kept for three years from the date of the final financial report, with longer periods for litigation, claims, or audit resolution.
- Closeout requires final financial and performance reports and the return of unobligated or improperly used funds within the prescribed time.
- Recipients must **promptly disclose** to the awarding agency and Inspector General credible evidence of certain federal criminal law violations involving fraud, bribery, or gratuities connected to the award, and must report significant noncompliance in other required channels.

### Government Recipient Accounting

#### Classes of Nonexchange Transactions (GASB 33)

| Class | Description | Examples |
| --- | --- | --- |
| Derived tax revenues | Assessments on exchange transactions | Sales and income taxes |
| Imposed nonexchange revenues | Assessments on nongovernmental entities, not arising from exchange | Property taxes, fines |
| Government-mandated nonexchange transactions | A government requires another government to provide resources for a specified purpose | Federal mandates funded by federal grants to states |
| Voluntary nonexchange transactions | Legislative or contractual agreements entered into willingly by the parties | Most competitive and formula grants, private donations |

Most grants discussed here are **government-mandated or voluntary nonexchange transactions**. A pass-through grant is treated as a grant to the final recipient, with a separate analysis for the pass-through entity.

#### Eligibility Requirements Versus Purpose Restrictions

Revenue timing depends on **eligibility requirements**, not **purpose restrictions**:

| Element | Examples | Effect |
| --- | --- | --- |
| Required characteristics of recipients | Must be a school district below an income level | Revenue cannot be recognized until the characteristics are met |
| **Time requirements** | Resources are for a specific future period | Revenue recognized in the specified period. Resources received earlier are reported as a **deferred inflow of resources** |
| **Expenditure-driven (reimbursement) requirements** | Provider reimburses allowable costs incurred | Revenue recognized as qualifying expenditures are incurred. Cash received before then is a **liability** (unearned revenue or advance) |
| Contingencies | Provider approval or performance milestones outside the recipient's control | Revenue not recognized until the contingency is resolved |
| **Purpose restrictions** | Funds must be used for road construction | Does **not** delay revenue. Net position or fund balance is reported as restricted until the purpose is satisfied |

#### Revenue Recognition Decision Flow

```mermaid
flowchart TD
    A["Grant award or cash received by a government"] --> B{"Exchange or exchange-like transaction?"}
    B -->|Yes| C["Recognize under exchange rules: revenue when goods or services are provided"]
    B -->|No, nonexchange| D{"All eligibility requirements met?"}
    D -->|"No, cash received early"| E{"Which requirement is unmet?"}
    E -->|"Time requirement only"| F["Deferred inflow of resources"]
    E -->|"Expenditure-driven, recipient characteristic, or contingency"| G["Liability: unearned revenue or advance"]
    D -->|Yes| H{"Government-wide or proprietary statements?"}
    H -->|Yes| I["Recognize revenue and a receivable if cash is not yet received"]
    H -->|"No, governmental fund"| J{"Measurable and available within the availability period?"}
    J -->|Yes| K["Recognize revenue"]
    J -->|No| L["Record receivable and a deferred inflow of resources: unavailable revenue"]
    I --> M["Purpose restriction: report restricted net position until spent"]
    K --> N["Purpose restriction: report restricted fund balance until spent"]
```

#### Recognition Formulas

For an expenditure-driven grant with award amount $A$ and qualifying costs incurred $Q$:

$$R_{GW}=\min(Q,\,A)$$



$$R_{fund}=C_{cash}+C_{avail}$$



$$DI_{unavail}=R_{GW}-R_{fund}$$

where $R_{GW}$ is government-wide revenue, $R_{fund}$ is governmental fund revenue, $C_{cash}$ is cash received for the qualifying costs, $C_{avail}$ is receivables collectible within the availability period, and $DI_{unavail}$ is unavailable revenue reported as a deferred inflow in the fund statements.

#### Pass-Through Grants (GASB 24 as Amended by GASB 84)

| Situation | Treatment by the government receiving and passing on funds |
| --- | --- |
| The government has **administrative or direct financial involvement** (for example, it selects recipients, monitors, or is liable for disallowed costs) | Report grant revenue and the corresponding expenditure or expense |
| The government is only a **conduit** with no such involvement | Report the activity in a custodial fund, in the fiduciary fund statements, not in its own revenues and expenditures |

#### Classification in the Statements

- **Statement of Activities**: Grants restricted to a function or program are **program revenues** (operating grants and contributions or capital grants and contributions). Unrestricted formula grants and shared revenues are **general revenues**.
- **Governmental fund statements**: Grants typically sit in special revenue funds (operating grants) or capital projects funds (capital grants).
- **Net position and fund balance**: Unspent grant resources subject to external restrictions are restricted. Unrecognized advances appear as liabilities or deferred inflows, not as net position.
- **Capital grants**: Capital outlay is an expenditure in the governmental fund. The government-wide statements capitalize the asset and recognize depreciation.

#### Worked Example: Government Grant Accounting

**Example**

The City of Aldridge has a fiscal year ending June 30, 2026, and a 60-day availability period. It reports these grant events.

| Ref | Grant | Terms | Events during FY2026 |
| --- | --- | --- | --- |
| G1 | Federal community development grant (direct, 14.218) | Cost-reimbursement | Qualifying costs of $900,000 incurred. $850,000 reimbursed before year-end. $50,000 collected in August |
| G2 | Federal highway funds passed through the State Department of Transportation (20.205) | Cost-reimbursement, capital | Qualifying costs of $1,500,000 incurred. $1,000,000 reimbursed. $500,000 collected 90 days after year-end |
| G3 | Federal disaster public assistance passed through the state (97.036) | Cost-reimbursement | Qualifying costs of $2,600,000 incurred. $1,800,000 reimbursed. $800,000 collected within 45 days |
| G4 | State-funded program grant (non-federal) | Provided for the program year starting July 1, 2026 | $300,000 received in June 2026 |
| G5 | State-funded grant (non-federal) | Cost-reimbursement, advance paid | $200,000 advance received. $120,000 of qualifying costs incurred |

**Governmental fund journal entries (modified accrual)**

```text
G1 (Community Development Special Revenue Fund):
    Dr Expenditures                                      900,000
        Cr Cash / Accounts Payable                                  900,000
    Dr Cash                                              850,000
    Dr Grants Receivable                                  50,000
        Cr Revenues - Federal Grants                                900,000

G2 (Capital Projects Fund):
    Dr Expenditures - Capital Outlay                   1,500,000
        Cr Cash / Accounts Payable                                1,500,000
    Dr Cash                                            1,000,000
    Dr Grants Receivable                                 500,000
        Cr Revenues - Intergovernmental                           1,000,000
        Cr Deferred Inflows - Unavailable Grants                    500,000

G3 (Disaster Recovery Special Revenue Fund):
    Dr Expenditures                                    2,600,000
        Cr Cash / Accounts Payable                                2,600,000
    Dr Cash                                            1,800,000
    Dr Grants Receivable                                 800,000
        Cr Revenues - Intergovernmental                           2,600,000

G4 (time requirement not yet met):
    Dr Cash                                              300,000
        Cr Deferred Inflows - Grants Received for Future Period     300,000

G5 (expenditure-driven grant with advance):
    Dr Cash                                              200,000
        Cr Unearned Revenue                                         200,000
    Dr Expenditures                                      120,000
        Cr Cash / Accounts Payable                                  120,000
    Dr Unearned Revenue                                  120,000
        Cr Revenues - State Grants                                  120,000
```

**Government-wide differences (full accrual)**

```text
G2 additional entry to recognize the unavailable portion:
    Dr Deferred Inflows (fund) removed;  government-wide: revenue 1,500,000
    Government-wide: Dr Capital Assets / Construction in Progress 1,500,000 (capitalized, not expensed)
```

**Output**

| Grant | Fund-statement revenue | Deferred inflow or liability at 6/30/26 | Government-wide revenue |
| --- | --- | --- | --- |
| G1 | $900,000 | $0 | $900,000 |
| G2 | $1,000,000 | $500,000 deferred inflow | $1,500,000 |
| G3 | $2,600,000 | $0 | $2,600,000 |
| G4 | $0 | $300,000 deferred inflow (time requirement) | $0 |
| G5 | $120,000 | $80,000 unearned revenue (liability) | $120,000 |

The reconciliation from governmental fund results to the statement of activities includes **+$500,000** for G2 revenue recognized under full accrual but unavailable in the fund. The $1,500,000 of road expenditures is also removed and capitalized.

### Not-for-Profit Recipient Accounting (ASC 958-605 and ASU 2018-08)

#### Step 1: Exchange or Contribution?

A resource provider receives **commensurate value** when it directly receives goods or services of equivalent value, for example a fee-for-service contract. A government agency that funds a program for the **general public benefit** does not receive commensurate value. Then the grant is a **contribution** (ASC 958-605). If the grant is an exchange, apply ASC 606: recognize revenue as performance obligations are satisfied.

#### Step 2: Conditional or Unconditional?

A contribution is **conditional** when the agreement includes both:

1. a **barrier** that the recipient must overcome (a measurable performance-related barrier, limited discretion on how to conduct the activity, or stipulations related to the purpose of the agreement), **and**
2. a **right of return** of assets transferred or a **right of release** of the promisor's obligation.

| Status | Recognition |
| --- | --- |
| Unconditional | Recognize revenue when the promise is received. Multiyear promises are recognized at present value if material |
| Conditional | Do not recognize until the barrier is overcome. Cash received earlier is a **refundable advance** (liability) |

Cost-reimbursement federal grants usually include a barrier (incurring allowable costs) and a right of release (the funder is released from reimbursing unspent amounts), so they are typically **conditional**.

#### Step 3: Donor Restrictions

Revenue recognized from a grant with purpose or time restrictions is reported as **with donor restrictions**. An entity may elect a policy to report revenue as **without donor restrictions** when restrictions are met in the same period the revenue is recognized (a simultaneous release policy). The policy must be applied consistently and disclosed.

#### Disclosure Highlights

- Amount and nature of **conditional contributions** not yet recognized, including the nature of the conditions.
- Refundable advance balances.
- Policy for classifying restrictions met in the same period.
- Nature of restrictions on net assets with donor restrictions.
- Federal award reliance and concentration, with other risk disclosures where applicable.

#### Worked Example: Not-for-Profit Cost-Reimbursement Grant

**Example**

Hope Community Services has a December 31, 2026 year-end. It receives a federal pass-through grant of $600,000 for calendar 2026 under a cost-reimbursement agreement. The funder advances $500,000. Hope incurs $420,000 of allowable costs by year-end. Hope elected the simultaneous release policy.

```text
Receipt of advance:
    Dr Cash                                              500,000
        Cr Refundable Advance                                       500,000

Allowable costs incurred (barrier overcome):
    Dr Program Expenses                                  420,000
        Cr Cash / Accounts Payable                                  420,000
    Dr Refundable Advance                                420,000
        Cr Grant Revenue - Without Donor Restrictions               420,000
```

**Output**

| Item | Amount |
| --- | --- |
| Grant revenue recognized | $420,000 |
| Refundable advance at year-end | $80,000 |
| Conditional award not yet recognized (disclosed) | $600,000 − $420,000 = $180,000 |
| Federal expenditures for the SEFA | $420,000 |

If Hope had instead received a purely unconditional $600,000 award for use in the following year, it would record revenue **with donor restrictions** of $600,000 immediately (time restriction), with no refundable advance. The SEFA, which measures expenditures of federal awards, would report $0 for that year.

### Single Audit Requirements

#### Applicability and Threshold

A Single Audit is an **entity-wide audit** of financial statements, the SEFA, internal control over major federal programs, and compliance with the direct and material requirements of major programs. Applicability turns on expenditures during the entity's fiscal year, not awards received or authorized.

- The threshold is $1,000,000 for fiscal years starting on or after October 1, 2024, and $750,000 for years starting before that date. [fac](https://support.fac.gov/hc/en-us/articles/18792372809101-Is-my-organization-required-to-conduct-a-Single-Audit)
- Expenditures include cash spent on grants, the value of **noncash assistance** (such as donated commodities and property), **loans and loan guarantees** (expenditures include loans made in the period and certain outstanding loan balances where continuing compliance requirements exist), and **pass-through awards**.
- State and local awards without federal funds are **not** counted.
- Payments to **contractors** for goods or services are not federal awards. Payments to **subrecipients** are.
- Entities below the threshold are exempt from Subpart F audits but must make records available to the awarding agency, pass-through entity, and GAO.
- An entity that expends federal awards under only one federal program, and whose program does not require a financial statement audit, may elect a program-specific audit instead of a full Single Audit. [peasebell](https://www.peasebell.com/?p=1414)
- Some governments are permitted **biennial audits** under state law. Such entities do not qualify as low-risk auditees (explained below).
- Single Audit costs are generally allowable in proportion to federal awards, but audits not required by Subpart F generally are not chargeable to federal awards. [Unverified] Confirm current allowability conditions in the cost principles and award terms.

#### Audit Process Flow

```mermaid
flowchart TD
    A["Fiscal year ends"] --> B["Auditee compiles the SEFA by program and by clusters"]
    B --> C{"Federal awards expended at or above the threshold?"}
    C -->|No| D["No Single Audit required: keep records available for oversight"]
    C -->|Yes| E{"Only one federal program and no financial statement audit requirement?"}
    E -->|Yes| F["Program-specific audit may be elected"]
    E -->|No| G["Single Audit: financial statements and SEFA audited under GAGAS"]
    G --> H["Auditor determines major programs using the risk-based approach"]
    H --> I["Auditor tests internal control and compliance for each major program"]
    I --> J["Auditor issues reports and the schedule of findings and questioned costs"]
    F --> J
    J --> K["Auditee prepares corrective action plan and summary schedule of prior findings"]
    K --> L["Data collection form and reporting package submitted to the Federal Audit Clearinghouse"]
    L --> M["Pass-through entities issue management decisions on subrecipient findings"]
```

#### Schedule of Expenditures of Federal Awards (SEFA)

The auditee prepares the SEFA for the same period as the financial statements. It lists individual federal programs by federal agency, with clusters of programs grouped. For each program it shows:

- the federal agency and program name,
- the **Assistance Listing number**,
- for pass-through awards, the **pass-through entity and identifying number**,
- amounts **passed through to subrecipients**,
- total federal expenditures,

and it includes notes on the basis of presentation, whether the **de minimis indirect cost rate** was elected, and noncash assistance and loans. The auditor opines on the SEFA **in relation to** the financial statements as a whole.

Common SEFA reconciliation (federal revenue to federal expenditures):

$$SEFA=FR_{fund}+DI_{unavail}\pm \text{timing and basis differences}$$

where $FR_{fund}$ is federal revenue per the fund statements and $DI_{unavail}$ is federal receivables deferred as unavailable. Other reconciling items include unearned advances, loan activity, noncash assistance, and non-federal match.

#### Auditor Responsibilities and Reports

The auditor must follow GAGAS and the Compliance Supplement for the period. A Single Audit produces:

1. An opinion on the **financial statements** (GAAP or the applicable basis).
2. An opinion on the **SEFA** in relation to the financial statements.
3. A **GAGAS report on internal control over financial reporting and compliance** based on the financial statement audit.
4. An opinion on **compliance for each major program** and a report on **internal control over compliance** (with reported deficiencies and material weaknesses).
5. A **schedule of findings and questioned costs**.

The Compliance Supplement organizes audit procedures around types of compliance requirements: activities allowed or unallowed, allowable costs and cost principles, cash management, eligibility, equipment and real property management, matching, level of effort and earmarking, period of performance, procurement and suspension and debarment, program income, reporting, subrecipient monitoring, and special tests and provisions. The auditor tests only those that are **direct and material** to each major program.

#### Major Program Determination

The auditor uses a four-step risk-based approach.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" role="img" aria-labelledby="majpg">
<title id="majpg">Major Program Determination, Four-Step Approach (svg_diagram)</title>
<rect x="0" y="0" width="900" height="340" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Major Program Determination, Four-Step Approach (svg_diagram)</text>
<rect x="20" y="60" width="195" height="130" rx="8" fill="#eef3fb" stroke="#3a5fa0" stroke-width="2" />
<text x="117" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Step 1</text>
<text x="117" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Classify programs</text>
<text x="117" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Type A: at or above the</text>
<text x="117" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Type A threshold</text>
<text x="117" y="159" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Type B: below it</text>
<rect x="245" y="60" width="195" height="130" rx="8" fill="#e9f6ec" stroke="#2e7d46" stroke-width="2" />
<text x="342" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Step 2</text>
<text x="342" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Identify low-risk Type A</text>
<text x="342" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Audited as major recently,</text>
<text x="342" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">no findings in the latest</text>
<text x="342" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">period, no high-risk factors</text>
<rect x="470" y="60" width="195" height="130" rx="8" fill="#fdf1e3" stroke="#b86a14" stroke-width="2" />
<text x="567" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Step 3</text>
<text x="567" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Identify high-risk Type B</text>
<text x="567" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Risk-assess Type B programs</text>
<text x="567" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">above the de minimis level;</text>
<text x="567" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">select high-risk ones</text>
<rect x="695" y="60" width="185" height="130" rx="8" fill="#f3ecfa" stroke="#6b3fa0" stroke-width="2" />
<text x="787" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Step 4</text>
<text x="787" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Coverage rule</text>
<text x="787" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Majors must cover at least</text>
<text x="787" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">40% of total federal</text>
<text x="787" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">expenditures (20% if low-risk)</text>
<line x1="215" y1="125" x2="243" y2="125" stroke="#555555" stroke-width="2" marker-end="url(#arrm)" />
<line x1="440" y1="125" x2="468" y2="125" stroke="#555555" stroke-width="2" marker-end="url(#arrm)" />
<line x1="665" y1="125" x2="693" y2="125" stroke="#555555" stroke-width="2" marker-end="url(#arrm)" />
<rect x="20" y="225" width="860" height="90" rx="8" fill="#f2f2f2" stroke="#555555" />
<text x="450" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Outcome</text>
<text x="450" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Major programs = all high-risk Type A + selected high-risk Type B + additional programs needed to meet coverage</text>
<text x="450" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Clusters are treated as one program. Type A programs that are low-risk may be skipped if coverage is met.</text>
</svg>

**Type A threshold** (the auditor's dividing line) depends on total federal awards expended ($FAE$):

$$T_A=\begin{cases}1{,}000{,}000 & 1{,}000{,}000\le FAE\le 34{,}000{,}000\\ 0.03\times FAE & 34{,}000{,}000<FAE\le 100{,}000{,}000\\ 3{,}000{,}000 & 100{,}000{,}000<FAE\le 1{,}000{,}000{,}000\\ 0.003\times FAE & 1{,}000{,}000{,}000<FAE\le 10{,}000{,}000{,}000\\ 30{,}000{,}000 & 10{,}000{,}000{,}000<FAE\le 20{,}000{,}000{,}000\\ 0.0015\times FAE & FAE>20{,}000{,}000{,}000\end{cases}$$

For total federal awards from $1,000,000 to $34 million, the Type A threshold is $1,000,000. Between $34 million and $100 million it is 3\% of total federal awards expended, and between $100 million and $1 billion it is $3 million. Above $1 billion up to $10 billion it is 0.3% of total awards, from $10 billion to $20 billion it is $30 million, and above $20 billion it is 0.15% of total awards. [Site Feedback +2](https://www.ecfr.gov/current/title-2/subtitle-A/chapter-II/part-200/subpart-F/subject-group-ECFRea73e47c9a286e6/section-200.518)

**Coverage rule**:

$$C=\frac{\sum_{m\in M}E_m}{FAE}\ge p,\qquad p=\begin{cases}0.20&\text{low-risk auditee}\\0.40&\text{otherwise}\end{cases}$$

where $M$ is the set of major programs and $E_m$ is expenditures of major program $m$. The coverage requirement was reduced from 50% to 40% for auditees that are not low-risk, and from 25% to 20% for low-risk auditees. [ou](https://ors.ou.edu/Omni_Circular/Resources/COFAR-Uniform-Guidance-Audit-Requirements-Public.pdf)

**Other determination rules**

- Type B programs below a de minimis level (25% of the Type A threshold) need not be considered in the risk assessment. [Unverified] Confirm the current regulatory text.
- Risk factors include current and prior audit findings, program complexity, oversight by federal agencies or pass-through entities, program size, newness, and the effectiveness of the auditee's internal control and personnel turnover.
- The auditor must document the risk assessment and the basis for each major program determination.

**Low-risk auditee criteria**

To qualify as a low-risk auditee, an entity must meet all of the criteria in the regulation for each of the two preceding audit periods. An entity with biennial audits does not qualify. The conditions include meeting the reporting submission deadline for each of the two preceding audit periods. Other criteria cover annual single audits, unmodified opinions on the financial statements and the SEFA, no going-concern doubt, no material weaknesses, and no modified compliance opinions or specified findings on major programs. [cornell](https://www.law.cornell.edu/cfr/text/2/200.520)[ohioauditor](https://ohioauditor.gov/ipa/correspondence/2024-07/2024-07-02_DEW_Interpretation-Date_of_Receipt.pdf)

#### Audit Findings

The auditor reports in the schedule of findings and questioned costs, among other matters:

- significant deficiencies and material weaknesses in internal control over major programs,
- material noncompliance with laws, regulations, and award terms for major programs,
- **known questioned costs** above a dollar threshold (currently $25,000 per type of compliance requirement for a major program) and similar thresholds for nonmajor programs, [Unverified] confirm current thresholds and conditions,
- known or suspected fraud affecting a federal award,
- the failure to address prior audit findings.

Each finding follows a five-element structure: **criteria** (the requirement), **condition** (what was found), **cause**, **effect** (including questioned costs), and **recommendation**, with the auditee's response.

#### Auditee Responsibilities After the Audit

| Requirement | Detail |
| --- | --- |
| Corrective action plan | Management states for each finding the planned corrective action, responsible person, and completion date, or explains disagreement |
| Summary schedule of prior audit findings | Status of every finding from prior audits (corrected, partially corrected, or not corrected with reasons) |
| Submission | The data collection form and reporting package are due to the Federal Audit Clearinghouse by the earlier of 30 calendar days after receiving the auditor's reports or nine months after the end of the audit period. The cognizant or oversight agency can approve a longer period in advance |
| Public availability | The Federal Audit Clearinghouse makes reports publicly available |
| Management decision (pass-through entity) | Pass-through entities issue a decision on audit findings affecting their subawards within the prescribed period after the report is accepted |
| Follow-up | Federal agencies may require corrective action and can withhold or disallow funds [ohioauditor](https://ohioauditor.gov/ipa/correspondence/07-July_2024/Dept_of_Ed_Date_of_Receipt.pdf) |

Consequences of noncompliance include disallowance of costs, repayment, temporary withholding of payments, special conditions on future awards, suspension or termination, and suspension or debarment. Late filing also prevents low-risk auditee status.

#### Summary of 2024 Revisions Relevant to This Topic

| Area | Before | After (as stated by the sources reviewed) |
| --- | --- | --- |
| Single Audit threshold | $750,000 | $1,000,000 for fiscal years beginning on or after October 1, 2024 |
| Minimum Type A threshold | $750,000 | $1,000,000, with the range for that tier extended to $34 million of total awards |
| De minimis indirect rate | 10% of MTDC | 15% of MTDC for awards made on or after October 1, 2024 |
| Equipment threshold | $5,000 | $10,000 |
| Subaward amount included in MTDC | First $25,000 | First $50,000 |

State single audit laws and agency award terms may adopt these changes on different timelines. [Unverified] Confirm any state-specific effective dates.

### Worked Example: Single Audit Scoping and Reporting

**Example**

The City of Aldridge (fiscal year ended June 30, 2026, a year beginning after October 1, 2024) has these federal expenditures from the grant activity above and other programs. It is a **low-risk auditee** that filed annual audits on time for the last two years. Assume its other nonmajor programs' revenue equals expenditures.

| Program | Assistance Listing | Pass-through | Expenditures | Passed to subrecipients |
| --- | --- | --- | --- | --- |
| Community Development Block Grants | 14.218 | Direct (HUD) | $900,000 | $250,000 |
| Highway Planning and Construction | 20.205 | State DOT | $1,500,000 | $0 |
| Public Health Emergency Preparedness | 93.069 | State Health Department | $350,000 | $0 |
| Disaster Grants, Public Assistance | 97.036 | State Emergency Management | $2,600,000 | $0 |
| Program A (other) | Various | Various | $180,000 | $0 |
| Program B (other) | Various | Various | $95,000 | $0 |
| Program C (other) | Various | Various | $60,000 | $0 |
| **Total federal awards expended** |  |  | **$5,685,000** | **$250,000** |

**Step 0. Is a Single Audit required?**

$5,685,000 is at or above the $1,000,000 threshold, so a Single Audit is required.

**SEFA reconciliation to the fund statements**

| Item | Amount |
| --- | --- |
| Federal revenue per governmental fund statements (900,000 + 1,000,000 + 2,600,000 + 350,000 + 335,000) | $5,185,000 |
| Add: federal receivable deferred as unavailable (highway reimbursement collected after 60 days) | $500,000 |
| **Total federal awards expended per SEFA** | **$5,685,000** |

**Step 1. Type A threshold**

Total expenditures fall in the $1 million to $34 million tier, so $T_A=1{,}000{,}000$.

| Program | Expenditures | Type |
| --- | --- | --- |
| 97.036 | $2,600,000 | A |
| 20.205 | $1,500,000 | A |
| 14.218 | $900,000 | B |
| 93.069 | $350,000 | B |
| Programs A, B, C | $180,000, $95,000, $60,000 | B, below 25\% of $1,000,000 ($250,000), so not considered further |

**Step 2. Low-risk Type A programs**

Assume 97.036 is new and large, with a prior finding, so it is **high-risk** and major. Assume 20.205 was audited as major last year with no findings, so it is **low-risk**.

**Step 3. High-risk Type B programs**

The auditor risk-assesses 14.218 ($900,000) and 93.069 ($350,000). Assume 14.218 is high-risk because of subrecipient pass-throughs and staff turnover. Assume 93.069 is low-risk. The minimum number of high-risk Type B programs to select depends on the count of low-risk Type A programs, and the auditor uses judgment. Here the auditor selects 14.218.

**Step 4. Coverage**

$$p=0.20,\qquad 0.20\times5{,}685{,}000=1{,}137{,}000$$



$$C=\frac{2{,}600{,}000+900{,}000}{5{,}685{,}000}=\frac{3{,}500{,}000}{5{,}685{,}000}\approx61.6\%$$

Coverage of 61.6% exceeds the 20% minimum, so the auditor does not need to add 20.205. If the City were not low-risk, the 40% requirement would be $2,274,000, which the same major programs still exceed.

**Output: Audit Scope**

| Major program | Compliance areas the auditor is likely to test |
| --- | --- |
| 97.036 Disaster Grants | Allowable costs, procurement, period of performance, reporting, special tests |
| 14.218 CDBG | Allowable costs, eligibility, subrecipient monitoring ($250,000 passed through), reporting, program income |

**Example finding (CDBG)**

| Element | Content |
| --- | --- |
| Criteria | Salary charges must be supported by records that reasonably reflect actual work |
| Condition | The City charged $18,400 of staff time to CDBG using budgeted percentages without after-the-fact confirmation |
| Cause | The timekeeping system lacks a grant coding module |
| Effect | Questioned costs of $18,400 (below the $25,000 questioned-cost reporting level but reported as a significant deficiency in internal control over compliance) |
| Recommendation | Implement periodic certifications or activity-based timekeeping |

**Filing deadline**

If the auditor's report is received on February 10, 2027:

- 30 days after receipt = March 12, 2027.
- Nine months after the fiscal year end = March 31, 2027.
- The earlier date, **March 12, 2027**, is the due date for the data collection form and reporting package.

### Analytical Measures

| Measure | Formula | Purpose |
| --- | --- | --- |
| Federal reliance | Federal grant revenue ÷ total revenue | Concentration and dependency risk |
| Reimbursement lag | Grants receivable ÷ (grant revenue ÷ 365) | Days to collect. Rising lag suggests cash flow strain or disputed costs |
| Unspent advance ratio | Unearned revenue and refundable advances ÷ cash | Cash held for others |
| Questioned cost rate | Questioned costs ÷ federal expenditures | Compliance quality |
| Findings trend | Findings per year and repeat findings | Control environment and low-risk status |
| Match compliance | Actual match ÷ required match | Cost-sharing compliance |
| Indirect cost reasonableness | Indirect costs claimed ÷ MTDC (versus the approved or de minimis rate) | Over-recovery detection |
| Subrecipient share | Subaward expenditures ÷ total award | Monitoring exposure |
| SEFA completeness | SEFA total ÷ federal revenue and receivable activity in the ledger | Unreported awards |

### Forensic Accounting Considerations

Grant funds are restricted, cost-reimbursed, and often managed by small teams, which creates opportunities for fraud. A Single Audit tests compliance through sampling and risk assessment, and is **not designed to detect all fraud**. Examiners add procedures and analytics.

| Risk or scheme | Mechanism | Red flags and procedures |
| --- | --- | --- |
| Fictitious or ineligible beneficiaries | Falsified applications, ghost participants, or inflated service counts to draw funds | Match participants to independent records, test attendance logs, interview beneficiaries, and review unusually uniform records |
| Fictitious subrecipients or vendors | Shell entities set up to receive grant funds | Verify registration, addresses, and bank accounts, and compare to employee and officer data |
| Time and effort fraud | Charging salaries to grants for staff who did not work on them, or charging the same hours to two grants | Compare timesheets, payroll, badge or system logs, and multiple grant charges for the same person and period |
| Cost shifting between awards | Moving unallowable or overrun costs to awards with unspent funds | Compare cost patterns near budget limits and end of period, and trace reclassification entries |
| Double billing | Charging the same cost to two funders, or charging a grant for costs already paid by program income or match | Cross-check invoices and ledgers across funders, and test match documentation |
| Inflated indirect costs | Applying the rate to an excluded base or applying a rate not approved | Recompute the base and compare to the approved rate or de minimis election |
| Procurement fraud | Bid rigging, kickbacks, split purchases, related-party vendors | Analyze award patterns, review conflicts of interest, and test competition files |
| Misuse of advances and cash | Drawing more cash than needed and diverting funds | Compare drawdowns to expenditures and test bank reconciliations for restricted accounts |
| Unreported program income | Diverting fees or sales generated by the project | Compare expected income to deposits and test cash controls |
| False certifications | Misstated reports or certifications to funders | Reconcile reports to the ledger and supporting documents |
| Incomplete SEFA | Omitted programs, understated expenditures, or misclassified contractor and subrecipient payments | Reconcile to revenue accounts, pass-through letters, and cash receipts from federal and state agencies |
| Manipulation of availability or cutoff (governments) | Stretching the availability window to pull grant receivables into current revenue | Test subsequent receipts for accrued grants and compare the policy to practice |
| Conditional grant revenue acceleration (not-for-profits) | Recognizing revenue before barriers are overcome | Review award terms for conditions and compare revenue to qualifying costs |

**Legal exposure.** Grant fraud can involve the federal False Claims Act (31 U.S.C. 3729 et seq.), statutes on theft or bribery concerning programs receiving federal funds (18 U.S.C. 666), false statements, and wire and mail fraud. Debarment can follow. Publicly reported prosecutions of large child nutrition program fraud in Minnesota involving federal funds are an example of the scale such schemes can reach. [Unverified] Confirm case details before citing them.

**Analytical tests commonly used by examiners**

- Reconcile grant revenue, receivables, advances, and the SEFA by program, and investigate unexplained differences.
- Compare payroll charged to grants against HR, timekeeping, and leave records. Test for the same hours charged to multiple awards.
- Examine **period-end spikes** in grant charges, especially near the end of the period of performance.
- Look for **duplicate payments**, split invoices just under procurement thresholds, round-dollar invoices, and vendors that share addresses, bank accounts, or phone numbers with employees.
- Run **Benford's Law** tests on invoice and reimbursement amounts. The expected leading-digit frequency is $P(d)=\log_{10}\left(1+\frac{1}{d}\right)$. Deviations are screening signals that need follow-up. [Inference] The test's usefulness depends on data characteristics such as approval thresholds and fixed-price contracts.
- Compare subrecipient budgets and reports to their own audited financial statements and Single Audit filings.
- Review auditor-reported findings for **repeat findings**, which signal weak management response.

**Auditor and management duties.** Auditors have responsibilities to consider fraud risk and to report fraud and noncompliance. Management must maintain internal control over compliance, and the mandatory disclosure rules in the Uniform Guidance require timely reporting of credible evidence of certain violations to the awarding agency and Inspector General.

### Common Errors

- Applying purpose restrictions as eligibility requirements, which defers revenue when it should be recognized.
- Recognizing revenue for an expenditure-driven grant when the award is signed rather than as qualifying costs are incurred.
- Treating a deferred inflow (time requirement) and a liability (unmet expenditure-driven or other eligibility requirement) as the same thing.
- In governmental funds, recognizing grant revenue that is not available within the availability period.
- Treating a nonprofit's conditional cost-reimbursement grant as an unconditional contribution.
- Omitting required disclosure of conditional awards not yet recognized.
- Reporting pass-through grants as the government's own revenue when it only acts as a conduit.
- Including state-only or contractor payments in the SEFA, or excluding subrecipient payments and noncash assistance.
- Measuring the Single Audit threshold by awards received instead of federal awards **expended**.
- Applying the old $750,000 threshold or 10% de minimis rate to periods and awards covered by the 2024 revisions.
- Applying the de minimis rate to a base that includes equipment or the part of subawards above the exclusion amount.
- Misclassifying a subrecipient as a contractor and skipping monitoring (or the reverse).
- Missing the reporting deadline, which loses low-risk auditee status and may cause sanctions.
- Submitting a corrective action plan that does not address root causes, resulting in repeat findings.

**Conclusion**

Grant accounting and the Single Audit rest on the same question: did the recipient earn the resources and use them as the award requires? Governments answer through eligibility requirements, the availability criterion, and the split between fund and government-wide reporting. Not-for-profits answer through the contribution-versus-exchange and conditional-versus-unconditional tests. For federal awards, the Uniform Guidance adds cost principles, subrecipient monitoring, and an annual risk-based audit anchored by the SEFA. Mastery requires fluency in recognition timing, reconciliation among the ledger, the financial statements, and the SEFA, the major program determination mechanics, and the fraud schemes that exploit weak documentation, time-and-effort systems, and subrecipient oversight.

**Related Topics**

- Modified accrual basis and the current financial resources measurement focus
- Governmental, proprietary, and fiduciary funds, including custodial funds
- Budgetary accounting and encumbrances for grant-funded projects
- Not-for-profit contributions, donor restrictions, and net asset classification
- Cost allocation plans, indirect cost rate proposals, and negotiated rate agreements
- Procurement standards and suspension and debarment under the Uniform Guidance
- Subrecipient risk assessment and monitoring programs
- Government Auditing Standards (Yellow Book) and compliance audit procedures under AU-C 935
- Fraud risk assessment, data analytics, and False Claims Act exposure in grant programs
- Financial condition analysis and dependency on intergovernmental revenue