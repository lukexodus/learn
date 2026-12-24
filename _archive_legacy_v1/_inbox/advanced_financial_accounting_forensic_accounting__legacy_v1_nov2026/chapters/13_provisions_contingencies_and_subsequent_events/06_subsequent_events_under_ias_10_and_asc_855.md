## Subsequent Events under IAS 10 and ASC 855


### Overview and Scope

A **subsequent event** is an event or transaction that occurs after the balance sheet date but before the financial statements are issued (US GAAP) or authorized for issue (IFRS). Because financial statements are a snapshot at a point in time, the accounting question is whether later information refines the measurement of conditions that existed at the balance sheet date (a **recognized**, or **adjusting**, event) or reflects conditions that arose afterward (a **nonrecognized**, or **non-adjusting**, event).

The two frameworks use the same core idea but differ in terminology, in the cut-off date for evaluation, and in several specific rules, most notably the treatment of dividends and going concern deterioration.

Why the topic matters in forensic and advanced financial accounting:

- Post-period evidence is often the best objective test of period-end estimates (litigation accruals, receivable allowances, inventory valuations, guarantee payments).
- Management has an incentive to classify unfavorable post-period events as nonrecognized and favorable ones as recognized, depending on the earnings target.
- The window between the balance sheet date and the issuance date is a common place for backdated agreements, cut-off manipulation, and concealed information.

*Application depends on the framework version in force, jurisdiction, and the facts. Confirm against the current IAS 10 (Events after the Reporting Period), IAS 1, IAS 8, IAS 37, IFRS 3, and ASC 855 (Subsequent Events), ASC 450, ASC 205-40, ASC 740, ASC 805, ASC 810, ASC 360, ASC 330 before applying.*

### Core Terminology

| Term | Meaning |
| --- | --- |
| Balance sheet date / reporting date | The end of the reporting period, for example 31 December 20X1 |
| Events after the reporting period (IAS 10.3) | Favorable and unfavorable events occurring between the end of the reporting period and the date the financial statements are authorized for issue |
| Subsequent events (ASC 855-10-20) | Events or transactions that occur after the balance sheet date but before financial statements are issued or are available to be issued |
| Adjusting event (IAS 10) | An event providing evidence of conditions that existed at the end of the reporting period |
| Recognized subsequent event (ASC 855) | Event providing additional evidence about conditions that existed at the balance sheet date, including estimates inherent in preparing the statements |
| Non-adjusting event (IAS 10) / Nonrecognized subsequent event (ASC 855) | Event indicative of conditions that arose after the balance sheet date |
| Date of authorization for issue (IAS 10.5–6) | The date management or the board authorizes the statements for issue; the date after which events are not considered |
| Date financial statements are issued (ASC 855-10-20) | The date the statements are widely distributed to shareholders and other users in a form and format that complies with GAAP and, where applicable, are filed with the SEC |
| Date available to be issued (ASC 855-10-20) | The date the statements are complete, in a form and format that complies with GAAP, and have all approvals necessary for issuance |
| SEC filer | An entity required to file or furnish financial statements with the SEC (or an entity with securities traded on an exchange or over-the-counter market, subject to the definitions in ASC 855-10-20) |
| Conduit bond obligor | An entity with debt securities traded in a public market but with the obligation arising for another party's benefit; evaluated using the evaluation date rules for non-SEC filers |
| Reissuance | Reissuing previously issued financial statements, typically in a registration statement or a transaction document |
| Type I / Type II events | Common informal labels for recognized and nonrecognized events respectively [practitioner shorthand, not codified terms] |

### Subsequent Events Period

The evaluation period starts at the balance sheet date and ends at a framework-specific cut-off date.

| Dimension | IAS 10 | ASC 855 |
| --- | --- | --- |
| Period end | Date financial statements are authorized for issue (IAS 10.3, 10.4–6) | SEC filers: date financial statements are issued. Non-SEC filers: date financial statements are available to be issued |
| Who authorizes | Management or the board; where shareholders or an outside supervisory body can amend the statements after issue, the date is the one on which management authorizes them for issue, not the later approval (IAS 10.5) | Management's issuance or availability; SEC filers do not disclose the date through which events were evaluated |
| Disclosure of cut-off date | Required: the date of authorization for issue and who gave it (IAS 10.17) | SEC filers: not required. Non-SEC filers: required, the date through which subsequent events have been evaluated and whether that is the issued or available-to-be-issued date (ASC 855-10-50-1) |
| Events after authorization but before the shareholders' meeting | Not reflected; disclosed in a supplement or only if the statements are revised (IAS 10.18–19) | Not reflected unless reissuance occurs |

#### Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 340" width="820" height="340" role="img">
<title>Subsequent Events Window (svg_diagram)</title>
<text x="410" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Subsequent Events Window (svg_diagram)</text>
<line x1="40" y1="150" x2="780" y2="150" stroke="currentColor" stroke-width="3" marker-end="url(#arrowSE)" />
<circle cx="120" cy="150" r="9" fill="currentColor" />
<circle cx="520" cy="150" r="9" fill="currentColor" />
<circle cx="700" cy="150" r="9" fill="currentColor" />
<text x="120" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Balance sheet date</text>
<text x="120" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">e.g., 31 Dec 20X1</text>
<text x="520" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Cut-off date</text>
<text x="520" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Authorized (IAS 10) / issued or available (ASC 855)</text>
<text x="700" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">After cut-off</text>
<text x="700" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Not evaluated unless reissued</text>
<rect x="120" y="215" width="400" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="320" y="237" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Subsequent events evaluation period</text>
<text x="320" y="255" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Recognize or disclose based on nature of the event</text>
<text x="410" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Events before the balance sheet date are ordinary period events, not subsequent events.</text>
</svg>

### Classification: Recognized versus Nonrecognized

#### Core Test

Ask whether the event provides **additional evidence about conditions that existed at the balance sheet date** or whether it reflects **new conditions that arose after** that date. The date the event occurs is not the test; the date the underlying **condition** arose is.

```mermaid
flowchart TD
    A["Event occurs after balance sheet date, before cut-off"] --> B{"Does it provide evidence of a condition that existed at the balance sheet date?"}
    B -->|"Yes"| C["Recognized / adjusting event: adjust amounts in the financial statements"]
    B -->|"No"| D{"Is it material and of a nature that nondisclosure would mislead users?"}
    D -->|"Yes"| E["Nonrecognized / non-adjusting event: disclose nature and estimate of financial effect, or state that estimate cannot be made"]
    D -->|"No"| F["No action required"]
    C --> G{"Going concern basis still appropriate?"}
    E --> G
    G -->|"IFRS: deterioration after period end that makes going concern inappropriate"| H["IAS 10.14-16: do not prepare on going concern basis"]
    G -->|"US GAAP: substantial doubt"| I["ASC 205-40: evaluate and disclose"]
    G -->|"No concern"| J["Complete subsequent events procedures"]
```

#### Comparison of Classification Rules

| Dimension | IAS 10 | ASC 855 |
| --- | --- | --- |
| Recognized events | Adjust for adjusting events (IAS 10.8) | Recognize events that provide additional evidence about conditions at the balance sheet date, including estimates inherent in the preparation process (ASC 855-10-25-1) |
| Nonrecognized events | Do not adjust; disclose if material (IAS 10.10, 10.21) | Do not recognize; disclose if the event is of such a nature that disclosure is necessary to keep the financial statements from being misleading (ASC 855-10-25-3, 50-2) |
| Disclosure content | Nature of event and estimate of financial effect, or statement that such an estimate cannot be made (IAS 10.21) | Same: nature and an estimate of its financial effect, or a statement that such an estimate cannot be made |
| Pro forma information | Not required | Encouraged in some circumstances, to be presented as supplementary information (ASC 855-10-50-4) |

### Common Recognized (Adjusting) Events

| Event | Why it is recognized | Typical adjustment |
| --- | --- | --- |
| Court settlement after the balance sheet date confirming a present obligation at the balance sheet date | The settlement confirms the obligation existed (IAS 10.9(a); ASC 855-10-55-1(a)) | Adjust or recognize a provision or accrual (IAS 37 / ASC 450) |
| Customer bankruptcy after the balance sheet date | Usually indicates the customer's financial deterioration existed at the balance sheet date (IAS 10.9(b)(i); ASC 855-10-55-1(b)) | Increase allowance for credit losses or write off the receivable |
| Sale of inventory after the balance sheet date at a price below cost | Provides evidence of net realizable value at the balance sheet date (IAS 10.9(b)(ii); ASC 330-10-35) | Write inventory down to net realizable value |
| Determination of the purchase price or sale price of assets bought or sold before the balance sheet date | Confirms a transaction that had occurred (IAS 10.9(c)) | Adjust cost or proceeds |
| Determination of profit-sharing or bonus payments for service already rendered before the balance sheet date | Confirms a present obligation (IAS 10.9(d)) | Adjust accrual |
| Discovery of fraud or errors showing the financial statements were incorrect | Shows errors existed at the balance sheet date (IAS 10.9(e)) | Correct under IAS 8 or ASC 250 as an error, which may mean restatement |
| Settlement of an insurance claim for a loss that occurred before the balance sheet date | Confirms the recovery (subject to gain contingency or loss recovery rules) | Recognize recovery only where the applicable recovery threshold is met |
| Resolution of an income tax uncertainty (audit conclusion) after the balance sheet date | Provides evidence about the amount of tax payable at the balance sheet date; US GAAP treatment under ASC 740 follows the recognition and measurement model (for example, new information after the balance sheet date is generally recognized in the period in which the new information arises unless it relates to conditions at the balance sheet date) [Inference: classification depends on facts and the ASC 740-10-25 guidance] | Adjust current and deferred tax balances |

### Common Nonrecognized (Non-Adjusting) Events

| Event | Why it is not recognized | Disclosure |
| --- | --- | --- |
| Business combination after the balance sheet date | The transaction arose after the date (ASC 805-10-50-4; IFRS 3.B66) | Disclose the acquisition details |
| Major disposal or announcement of a plan to discontinue an operation | Decision after the balance sheet date | Disclose nature and effects |
| Major purchase or disposal of assets, or expropriation of major assets by government | New transaction or event | Disclose |
| Destruction of a major production plant by fire or natural disaster after the balance sheet date | New condition | Disclose |
| Announcement or commencement of a major restructuring | Obligating event or announcement occurred after the date (IAS 37) | Disclose |
| Major ordinary share transactions and potential ordinary share transactions after the reporting period | New transaction | Disclose (IAS 10.22(f)) |
| Abnormally large changes in asset prices or foreign exchange rates after the balance sheet date | Reflect new market conditions | Disclose |
| Changes in tax rates or tax laws enacted or announced after the balance sheet date | Effects are recognized when enacted or substantively enacted (IAS 12; ASC 740-10-25-47) | Disclose if material (IAS 10.22(h)) |
| Significant commitments or contingent liabilities arising after the balance sheet date, such as issuing significant guarantees | New obligation | Disclose |
| Commencement of major litigation arising solely from events occurring after the balance sheet date | The cause arose later | Disclose |
| Issuance of debt or equity securities, entering a debt refinancing arrangement | New transaction | Disclose (ASC 855-10-55-2) |
| Loss on a receivable resulting from a customer's casualty (for example, a fire or flood) occurring after the balance sheet date | The loss-causing event is later | Disclose (ASC 855-10-55-2(b)) |
| Changes in the fair value of investments or in market prices after the balance sheet date | Reflect conditions that arose after | Disclose if material |

### Special Rules

#### Dividends

| Framework | Rule |
| --- | --- |
| IAS 10.12–13 | Dividends declared after the end of the reporting period on equity instruments are **not** recognized as a liability at the reporting date, because no obligation exists then. Disclose as a non-adjusting item (IAS 1.137(a)) |
| ASC 855 / ASC 505-20 | Cash dividends declared after the balance sheet date are not recognized as a liability; disclosure of the declaration is common practice. Stock dividends and stock splits declared after the balance sheet date but before issuance are disclosed, and **earnings per share calculations are retroactively restated** for stock dividends and splits (ASC 260-10-55-12) |

#### Going Concern

- **IFRS.** If, after the reporting period, management determines it intends to liquidate the entity, cease trading, or has no realistic alternative, the financial statements are **not** prepared on a going concern basis. This is a pervasive change in the basis of accounting and is not just a non-adjusting event (IAS 10.14–16). A deterioration in operating results and financial position after period end can require this change.
- **US GAAP.** ASC 205-40 requires management to evaluate whether conditions or events raise substantial doubt about the entity's ability to continue as a going concern within one year after the date the financial statements are issued (or available to be issued). Conditions arising after the balance sheet date but before that cut-off are part of the evaluation. Liquidation basis accounting under ASC 205-30 applies when liquidation is imminent.

#### Debt Covenants and Classification

- **IFRS.** A refinancing, waiver of a covenant breach, or grant of a grace period obtained after the reporting period does **not** change the classification of the liability at the reporting date. An entity classifies a liability as non-current only if it has the right to defer settlement at the end of the reporting period (IAS 1.69–76; amendments effective for annual periods beginning on or after 1 January 2024 further tie classification to covenants that must be complied with on or before the reporting date). The post-period events are disclosed (IAS 1.76).
- **US GAAP.** ASC 470-10-45 and 470-10-55 provide specific rules. A refinancing on a long-term basis, or a covenant waiver obtained after the balance sheet date but before issuance, can in some cases support non-current classification (for example, the intent and ability to refinance demonstrated by a post-balance sheet date financing agreement under ASC 470-10-45-14). This is a key difference from IFRS. [Inference: the outcome depends on the specific facts and the ASC 470 criteria.]
- The two frameworks reach different results on the same facts, so debt classification is a high-risk area for cross-framework comparison.

#### Subsequent Events and Business Combinations

- Business combinations that close after the balance sheet date are nonrecognized events with required disclosures (ASC 805-10-50-4; IFRS 3.59–60 and B66).
- A business combination whose acquisition date falls on or before the balance sheet date but whose initial accounting is incomplete is reported using **provisional amounts**, with a measurement period of up to one year (ASC 805-10-25-13 to 25-19; IFRS 3.45–50).

#### Material Errors Discovered After Issuance

- If the financial statements have already been issued and an error is found, evaluate under IAS 8 or ASC 250 whether a restatement or a reissue is needed. This is distinct from the subsequent events period and can involve "Big R" restatements (reissuance restatements) or "little r" revisions under ASC 250 / SEC guidance. [Inference: terminology "Big R" and "little r" is practitioner usage.]

### Reissuance of Financial Statements

| Framework | Treatment |
| --- | --- |
| ASC 855-10-25-4 to 25-5 | An entity **shall not recognize** events or transactions occurring after the original issuance date in reissued financial statements, unless required by GAAP or regulatory requirements (for example, to reflect a change required to conform to a new reporting basis). Disclose the nature of events occurring after the original issuance if a nondisclosure would be misleading |
| ASC 855-10-50-4 | An entity must disclose in reissued statements both the date through which subsequent events have been evaluated in the issued statements and the date through which they have been evaluated in the reissued statements, if different |
| IAS 10 | IAS 10 does not contain a distinct reissuance concept; where an entity revises its financial statements after authorization (for example, on the request of regulators or shareholders), the revised statements carry a new authorization date and events are evaluated through that date. Consult local regulation. [Inference] |
| SEC practice | Reissuance in registration statements: SEC staff expect updated subsequent event evaluation and disclosure, and audit reports may be dual-dated |

### Disclosure Requirements

| Source | Disclosure |
| --- | --- |
| IAS 10.17 | The date when the financial statements were authorized for issue and who gave that authorization. If the owners or others have the power to amend the financial statements after issue, disclose that fact |
| IAS 10.19 | Update disclosures about conditions existing at the end of the reporting period in light of new information received after the period end |
| IAS 10.21 | For each material category of non-adjusting event: nature of the event and an estimate of its financial effect, or a statement that such an estimate cannot be made |
| ASC 855-10-50-1 | Non-SEC filers: the date through which subsequent events were evaluated and whether it is the issuance date or the date available to be issued |
| ASC 855-10-50-2 | Nonrecognized subsequent events: the nature of the event, and an estimate of its financial effect or a statement that such an estimate cannot be made |
| ASC 855-10-50-3 | Disclosure of the nature and effect of recognized subsequent events is not required but recommended in some cases, especially unusual events |
| ASC 450-20-50 | Loss contingencies from subsequent events: nature, an estimate of possible loss or range, or that an estimate cannot be made |
| SEC Regulation S-K Item 303 (MD&A) | Known trends, events, and uncertainties after period end that are reasonably likely to affect liquidity or results. Verify the current text |

### Framework Comparison

| Dimension | IAS 10 | ASC 855 |
| --- | --- | --- |
| Cut-off date | Date authorized for issue | SEC filers: date issued; non-SEC filers: date available to be issued |
| Disclosure of the cut-off date | Always required | Not required for SEC filers; required for non-SEC filers |
| Recognized events | Adjusting events | Recognized subsequent events |
| Nonrecognized events | Non-adjusting events | Nonrecognized subsequent events |
| Dividends | Not a liability at the reporting date, disclosed | Not a liability, disclosed; stock dividends and splits retroactively affect EPS |
| Going concern | Deterioration after period end can change the basis of preparation (pervasive effect) | Assessed under ASC 205-40 for the look-forward period of one year after the issuance date |
| Refinancing or waiver after period end affecting debt classification | Does not change classification at the reporting date (IAS 1) | May support non-current classification in specific circumstances (ASC 470-10-45) |
| Reissuance | No specific standard concept; evaluated under the facts | Specific guidance: do not recognize later events unless required |
| Updated disclosure when new information about period-end conditions arrives | Required (IAS 10.19) | Covered through recognition or disclosure under ASC 450 and other topics |
| Term for event types | Adjusting / non-adjusting | Recognized / nonrecognized (often called Type I / Type II) |

### Procedures for Management and Auditors

#### Management

1. Establish a subsequent events procedure with a clear owner (controller, CFO, disclosure committee).
2. Define the cut-off date precisely (authorization for issue, issuance, or availability).
3. Review minutes of board, audit committee, and shareholder meetings held after the balance sheet date.
4. Read interim and monthly financial statements, budgets, and cash flow forecasts for the post-period.
5. Inquire of legal counsel about litigation, claims, and assessments.
6. Review journal entries, credit memos, and bank activity after period end.
7. Evaluate financing transactions, covenant compliance, and waivers.
8. Evaluate the effect of events on estimates (impairment, allowances, provisions, fair value).
9. Document the assessment and obtain a management representation letter.

#### Auditor Procedures (US: AS 2801 / AU-C 560; International: ISA 560)

- Perform procedures designed to identify events between the balance sheet date and the date of the auditor's report that require adjustment or disclosure (the "subsequent events period" for the auditor).
- Read the latest interim financial statements and compare them with the audited statements.
- Inquire of management about unusual adjustments, changes in capital, debt, working capital, and contingencies.
- Obtain a **legal letter update** from external counsel as of a date close to the audit report date.
- Obtain written representations from management on subsequent events.
- **Facts discovered after the report date but before issuance** require the auditor to consider whether the financial statements need to be amended. **Facts discovered after issuance** may require the auditor to take actions, including advising users not to rely on the report (AS 2905 / AU-C 560.A18; ISA 560.14–17). [Inference: exact obligations depend on the jurisdiction and standard.]
- **Dual dating** the audit report applies when a subsequent event is disclosed in the financial statements after the original report date, limiting the auditor's responsibility for that specific event.

### Worked Examples

#### Example 1: Customer Bankruptcy (Recognized Event)

**Example**

Entity E has a balance sheet date of 31 December 20X1. At that date, it holds a receivable of USD 800,000 from Customer C, with an allowance of USD 40,000. On 15 February 20X2, before the statements are authorized for issue, C files for bankruptcy. E's review shows C's liquidity problems existed at 31 December 20X1, and the expected recovery is USD 200,000.

**Analysis**

C's bankruptcy provides evidence about the credit condition at the balance sheet date, so this is a recognized (adjusting) event.

```text
Required allowance at 31 Dec 20X1:   800,000 - 200,000 = 600,000
Existing allowance:                                      40,000
Additional allowance required:                          560,000

  Dr Credit loss expense                    560,000
      Cr Allowance for credit losses                560,000
```

**Output**

| Item | Before adjustment | After adjustment |
| --- | --- | --- |
| Gross receivable | 800,000 | 800,000 |
| Allowance | (40,000) | (600,000) |
| Net receivable | 760,000 | 200,000 |

If the bankruptcy had been caused solely by an event after the balance sheet date (for example, a fire at C's factory on 10 February 20X2 with no prior financial deterioration), the event would be nonrecognized and only disclosed. [Inference: the classification turns on the evidence about when C's financial difficulties arose.]

#### Example 2: Litigation Settlement (Recognized Event)

**Example**

Entity F recognized no provision at 31 December 20X1 for a lawsuit filed in 20X1 concerning product defects shipped in 20X1. On 20 February 20X2, the court orders F to pay USD 1,500,000. The statements are authorized on 15 March 20X2.

**Analysis**

The lawsuit arose from conditions existing at the balance sheet date, and the settlement confirms a present obligation. The event is recognized or adjusting.

```text
  Dr Litigation expense                   1,500,000
      Cr Provision / accrued liability            1,500,000
```

**Output**

The provision is recorded at the amount determined by the court, adjusted for any amount that was previously accrued. The tax effect is recognized at the applicable rate. If the amount is uncertain, the framework's measurement rules for provisions or loss contingencies apply (IAS 37 best estimate; ASC 450-20 best estimate or low end of the range).

#### Example 3: Inventory Sold Below Cost (Recognized Event)

**Example**

At 31 December 20X1, Entity G carries inventory at cost of USD 500,000. In January 20X2, G sells all of the inventory for USD 420,000, less selling costs of USD 20,000.

**Analysis**

The post-period sale provides evidence about net realizable value at the balance sheet date.

$$NRV = 420{,}000 - 20{,}000 = 400{,}000$$



$$\text{Write-down} = 500{,}000 - 400{,}000 = 100{,}000$$

```text
  Dr Cost of sales (inventory write-down)   100,000
      Cr Inventory                                  100,000
```

**Output**

Inventory is reported at USD 400,000 at 31 December 20X1. If the price decline were due to a market collapse that began only in January 20X2, the event would be nonrecognized and disclosed. [Inference: this requires evidence about when the market decline began.]

#### Example 4: Acquisition After Year-End (Nonrecognized Event)

**Example**

On 10 February 20X2, Entity H signs and closes a purchase of 100% of Target T for USD 20,000,000. The statements for the year ended 31 December 20X1 are issued on 15 March 20X2.

**Analysis**

The acquisition occurred after the balance sheet date, so it is a nonrecognized event. No adjustment is made, but the transaction is disclosed. ASC 805-10-50-4 and IFRS 3.B66 require the acquisition-related disclosures that would otherwise be given, unless the initial accounting is incomplete, in which case the entity states which disclosures could not be made and why.

**Output**

| Required disclosure | Content |
| --- | --- |
| Nature | Acquisition of 100% of T on 10 February 20X2 |
| Consideration | USD 20,000,000 |
| Financial effect | Estimate of effect on future results, or a statement that it cannot be made |
| Initial accounting | Disclosed to the extent available; otherwise, an explanation |

#### Example 5: Dividend Declared After Year-End

**Example**

On 25 January 20X2, the board of Entity J declares a cash dividend of USD 600,000 for the year ended 31 December 20X1.

**Analysis**

No obligation existed at 31 December 20X1. Under both IAS 10.12 and US GAAP, the dividend is not recognized as a liability.

```text
No entry at 31 December 20X1.
On declaration date (January 20X2):
  Dr Retained earnings                      600,000
      Cr Dividends payable                          600,000
```

**Output**

J discloses the declaration in the notes as a non-adjusting event. If the dividend had been a **stock dividend or split**, US GAAP requires retroactive restatement of earnings per share (ASC 260-10-55-12) and disclosure of the event.

#### Example 6: Debt Covenant Breach and Post-Period Waiver

**Example**

Entity K has a USD 10,000,000 term loan. At 31 December 20X1, K breaches a financial covenant, which gives the lender the right to demand immediate repayment. On 20 January 20X2, the lender grants a waiver. The statements are issued on 28 February 20X2.

**Analysis**

| Framework | Classification at 31 December 20X1 |
| --- | --- |
| IFRS (IAS 1.74) | Current, because K did not have the right at the reporting date to defer settlement for at least 12 months. The post-period waiver is disclosed (IAS 1.76). Under amendments effective 2024 onward, only covenants that must be complied with on or before the reporting date affect classification |
| US GAAP (ASC 470-10-45-11 and 45-14) | Current unless the lender waived the right to demand repayment for more than one year (or until the covenant violation would not recur within the next 12 months), or it is probable the entity will cure the violation within the grace period. A waiver obtained before issuance may support non-current classification if it meets the criteria [Inference: check the specific waiver terms against ASC 470-10-45 and 470-10-55-4] |

**Output**

The same facts can lead to different balance sheet classification and different current ratios. This difference is an important point when comparing entities reporting under different frameworks.

#### Example 7: Natural Disaster After Year-End (Nonrecognized Event)

**Example**

On 5 February 20X2, a flood destroys one of Entity L's two plants. The plant had a carrying amount of USD 4,000,000. Insurance coverage is expected to cover about half of the loss.

**Analysis**

The flood occurred after the balance sheet date, so it is a nonrecognized event. L discloses the nature of the event and an estimate of its financial effect.

| Disclosure element | Example content |
| --- | --- |
| Nature | Flood at the plant on 5 February 20X2 |
| Estimated effect | Asset write-off of about USD 4,000,000, insurance recovery expected of about USD 2,000,000, net loss of about USD 2,000,000 (not recognized in 20X1) |
| Going concern | Management evaluates whether the loss of the plant raises substantial doubt or makes going concern inappropriate (IAS 10.14; ASC 205-40) |

**Output**

No entry is made at 31 December 20X1. The insurance recovery is not a recognized asset until the applicable recovery threshold is met.

### Forensic Accounting Perspective

#### Why the Subsequent Events Period Is a Fraud and Error Risk

- Management knows the post-period results and can classify events to favor a desired outcome.
- Backdated or post-dated contracts and settlements can be used to shift gains or losses between periods.
- Information may be concealed from auditors during the window between fieldwork and issuance.
- Pressure from lenders, regulators, or capital markets increases incentives to avoid recognizing unfavorable post-period evidence.

#### Scheme Taxonomy

| Scheme | Mechanism | Standards breached | Red flags | Core procedures |
| --- | --- | --- | --- | --- |
| Misclassifying adjusting events as non-adjusting | Evidence of a period-end condition treated as a new event to avoid an expense | IAS 10.8–9 / ASC 855-10-25-1 | Customer or litigation deterioration timeline predates the balance sheet date; narrative emphasizes the "sudden" nature of the event | Reconstruct the timeline of conditions using emails, credit files, and correspondence |
| Backdating contracts or settlements | Agreement dated before the balance sheet date to claim a gain or avoid a loss, though executed afterward | IAS 10 / ASC 855; revenue and gain contingency rules | Signature dates conflict with metadata or counterparty records; unusual wording | Document metadata review; counterparty confirmations; email and fax timestamps |
| Window dressing around the balance sheet date | Transactions timed just before period end and reversed shortly after | IAS 1 / ASC 205 / disclosure and substance principles | Large entries immediately before the date and reversals within days after | Analyze entries and cash movements for several days on each side of the balance sheet date |
| Concealed post-period losses or claims | Customer returns, credit notes, or legal claims omitted from the subsequent events review | IAS 10 / ASC 855; ASC 450 | Credit memos or returns concentrated just after year-end for sales recorded just before | Subsequent returns and credit memo testing; sales cut-off testing |
| Delayed issuance or shifting the cut-off date | Authorization date pushed to capture favorable events or avoid unfavorable ones | IAS 10.5–6; ASC 855 | Unexplained delays in authorization; changing dates in drafts | Review board minutes, approval records, and communications about timing |
| Going concern deterioration ignored | Post-period liquidity collapse or lender default not reflected in the basis of preparation | IAS 10.14–16 / ASC 205-40 | Cash flow forecasts not updated; waivers absent or contingent | Obtain post-period cash and covenant data; test forecasts independently |
| Undisclosed financing or guarantees after year-end | New debt, pledges, or guarantees not disclosed | IAS 10.21 / ASC 855-10-50-2; related party rules | Lender or bank confirmations show post-period activity; board minutes reference them | Confirmations; review legal and treasury files |
| Selective subsequent events search | Procedures limited to favorable evidence | Auditor and management responsibilities | No documentation of procedures; boilerplate representation letter | Independent subsequent events checklist; interviews with operations, sales, and legal |
| Premature recognition of favorable post-period events | Post-period favorable ruling or cash receipt booked into the prior period | ASC 450-30 / IAS 37.31–35; IAS 10 | Gain recognized in the prior period based on events arising after | Evaluate whether the condition existed at the balance sheet date and whether realization criteria were met |

#### Pattern Illustrations

*Simplified characterizations. Consult primary sources before relying on specific facts.*

- **Channel stuffing followed by returns:** Revenue recorded at period end is followed by returns, credit notes, or price concessions in the following weeks. Post-period returns are classic evidence that the revenue and allowance were misstated at the balance sheet date.
- **Delayed loss recognition:** Customers or counterparties that fail shortly after year-end, with no allowance recorded, indicate that conditions known or knowable at the balance sheet date were ignored.
- **Backdated side agreements:** Documents dated before period end but signed after it, used to claim a gain or to support a revenue or recovery recognition.

#### Quantitative Screening Metrics

**Post-period returns ratio:**

$$PRR = \frac{\text{Returns and credit memos in first } n \text{ days after year-end related to prior-year sales}}{\text{Sales in last } m \text{ days before year-end}}$$

**Post-period credit loss ratio:**

$$PCL = \frac{\text{Write-offs in first } n \text{ days after year-end on balances existing at year-end}}{\text{Allowance at year-end}}$$

A $PCL$ materially above 1.0 suggests that the year-end allowance was understated.

**Cut-off intensity:**

$$CI = \frac{\text{Revenue recorded in last } m \text{ days of the period}}{\text{Total period revenue}}$$

Compare $CI$ with prior periods and with the company's typical seasonal pattern.

**Subsequent adjustment ratio:**

$$SAR = \frac{\text{Adjustments recorded after the balance sheet date but before issuance}}{\text{Pre-tax income before adjustments}}$$

These measures guide where to look and are not conclusive evidence of misstatement. [Inference: thresholds vary by industry and company.]

#### Evidence Sources and Search Terms

- **Governance records:** board, audit committee, and shareholder minutes after the balance sheet date; management and disclosure committee materials.
- **Financial records:** post-period general ledger, cash receipts and disbursements, bank statements, credit memos, returns logs, write-off schedules.
- **Legal records:** counsel letters (updated close to the issuance date), court dockets, settlement agreements, regulator correspondence.
- **Lender and treasury records:** covenant compliance certificates, waiver letters, refinancing term sheets, lender correspondence.
- **Operations records:** customer complaints, warranty claims, supplier disputes, plant or system outage logs, insurance notices.
- **Email and document keyword searches:** subsequent event, post year-end, after period-end, credit memo, return, waiver, covenant, side letter, backdate, effective as of, true-up, settlement, bankruptcy, insolvency, impairment, material adverse.
- **General ledger analytics:**
  - Entries posted after the balance sheet date but dated before it (backdated posting)
  - Manual journal entries during the close period affecting reserves and accruals
  - Reversals of year-end entries within the first days of the new period
  - Unusual activity with related parties immediately after period end
- **Specialists:** forensic IT for metadata and timestamp analysis, legal specialists for contract interpretation, valuation specialists for post-period fair value evidence.

#### Investigative Workflow

1. **Fix the cut-off date and the period.** Determine the balance sheet date and the issuance, authorization, or availability date under the applicable framework.
2. **Assemble post-period evidence.** Collect ledgers, minutes, legal letters, bank data, lender correspondence, and customer information for the whole period.
3. **Classify each event.** Determine when the underlying condition arose, and whether the event is recognized or nonrecognized.
4. **Test the measurement of recognized events.** Recompute allowances, provisions, impairments, and valuation adjustments with the post-period evidence.
5. **Test disclosure of nonrecognized events.** Verify nature, estimated financial effect, and consistency with other disclosures.
6. **Assess going concern and debt classification.** Test forecasts, covenants, waivers, and refinancing.
7. **Assess intent and pattern.** Look for backdating, window dressing, delayed authorization, and concealment (journal entry testing, AS 2401; related parties, AS 2410).

### Common Pitfalls

- Using the date of the event rather than the date the **underlying condition** arose to classify it.
- Treating a post-period customer bankruptcy as nonrecognized without evaluating whether financial difficulty existed at the balance sheet date.
- Recognizing dividends declared after year-end as a liability at the balance sheet date.
- Overlooking the retroactive EPS effect of stock dividends and splits declared after the balance sheet date under US GAAP.
- Applying the US GAAP waiver and refinancing guidance to an IFRS reporting entity when classifying debt, or the reverse.
- Assuming that disclosure of the evaluation date is always required (it is not for SEC filers under ASC 855).
- Ignoring going concern implications of a post-period event.
- Failing to update legal letters and representation letters to a date near issuance.
- Recognizing a favorable post-period event in the prior period without satisfying the gain contingency or recovery thresholds.
- Failing to update the subsequent events review when financial statements are reissued.

**Key Points**

- Subsequent events are evaluated between the balance sheet date and the authorization (IAS 10) or issuance or availability (ASC 855) date.
- The classification test is whether the event provides evidence about **conditions existing at the balance sheet date** (recognized or adjusting) or **conditions arising afterward** (nonrecognized or non-adjusting).
- Dividends declared after the reporting period are not liabilities at the reporting date, but stock dividends and splits affect EPS retroactively under US GAAP.
- A post-period deterioration that makes going concern inappropriate changes the basis of preparation under IFRS (IAS 10.14–16); US GAAP uses the ASC 205-40 substantial doubt evaluation.
- Frameworks can differ on debt classification after a post-period waiver or refinancing, which can lead to different balance sheet presentation.
- Forensic work emphasizes reconstructing the timeline of conditions, testing cut-off and window dressing, detecting backdating, and comparing disclosures with post-period evidence.

**Conclusion**

Subsequent events accounting links the measurement of period-end estimates to the information that emerges before the financial statements are released. Correct application requires fixing the cut-off date under the applicable framework, identifying when the underlying conditions arose, and recognizing or disclosing events accordingly. Forensic accountants use the post-period window as a source of independent evidence on management's estimates and as a place to detect backdating, concealment, and misclassification.

**Related Topics**

- Loss contingencies and ASC 450 / IAS 37 recognition thresholds
- Contingent assets and gain contingencies
- Guarantees and indemnifications
- Going concern evaluation (ASC 205-40, IAS 1)
- Classification of debt as current or non-current (IAS 1, ASC 470)
- Revenue cut-off, returns, and channel stuffing
- Allowance for credit losses and inventory valuation
- Error correction, restatement, and reissuance (IAS 8, ASC 250)
- Business combinations after the reporting date and measurement period adjustments
- Legal letters, management representations, and dual dating of audit reports
- Forensic data analytics and journal entry testing