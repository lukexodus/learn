## Audit Evidence, Confirmations, and Analytical Procedures


### Scope and Fraud-Context Orientation

Audit evidence is the information an auditor uses to reach the conclusions that support the audit opinion. Confirmations and analytical procedures are two of the main ways that evidence is obtained. In a fraud context, the question changes from "Is this evidence enough?" to "Could this evidence itself have been fabricated, intercepted, or engineered by someone who understands how auditors test?"

Four concepts recur throughout this topic:

- **Professional skepticism** is a questioning mind plus critical assessment of evidence, applied throughout the audit.
- **The fraud triangle** is the combination of pressure or incentive, perceived opportunity, and rationalization that is present when fraud occurs.
- **Management override of controls** is management's ability to circumvent controls that otherwise appear to operate effectively. It is present in every entity and cannot be eliminated.
- **Reasonable assurance** is a high but not absolute level of assurance. Collusion, forgery, and concealment are inherent limitations that mean a properly planned audit can still miss a material fraud.

**Key Points**

- Evidence quality depends on its source, form, and the circumstances under which it was produced. Under fraud conditions, those circumstances may be controlled by the perpetrator.
- Confirmations give strong evidence of existence, but only if the auditor controls the entire request-and-response channel.
- Analytical procedures are the main tool for spotting where fraud may be hiding. They are weak evidence by themselves when the numbers have been managed to look plausible.
- For significant risks, including the presumed fraud risk in revenue recognition, standards require procedures specifically responsive to the risk. Analytics alone are not an adequate response.

### Authoritative Framework

| Topic | PCAOB (US issuers) | AICPA (US non-issuers) | IAASB (international) |
| --- | --- | --- | --- |
| Audit evidence | AS 1105 | AU-C 500 | ISA 500 |
| External confirmations | AS 2310 | AU-C 505 | ISA 505 |
| Analytics in risk assessment | AS 2110 | AU-C 315, 520 | ISA 315 (Revised 2019), ISA 520 |
| Substantive analytical procedures | AS 2305 | AU-C 520 | ISA 520 |
| Overall review analytics | AS 2810 | AU-C 520 | ISA 520 |
| Fraud consideration | AS 2401 | AU-C 240 | ISA 240 |
| Responses to assessed risks | AS 2301 | AU-C 330 | ISA 330 |
| Audit sampling | AS 2315 | AU-C 530 | ISA 530 |
| Documentation | AS 1215 | AU-C 230 | ISA 230 |

**Currency Notes** (standards change, so verify against current text before relying on them)

- The PCAOB's amendments to AS 1105 and AS 2301 on technology-assisted analysis apply to audits of fiscal years beginning on or after December 15, 2025. They are therefore in effect for current-cycle audits. [federalregister](https://public-inspection.federalregister.gov/2024-18986.pdf)
- ISA 240 (Revised) is effective for audits of financial statements for periods beginning on or after December 15, 2026. It adds a stronger "fraud lens" to risk identification and response. Early adoption is encouraged, and it is designed to be applied together with the revised going-concern standard. [iaasb](https://www.iaasb.org/news-events/2025-07/iaasb-revises-fraud-standard-enhance-public-trust)
- The AICPA exposure draft of a fraud-related SAS and the PCAOB's proposed AS 2305 amendments were in process at the time of the sources reviewed. [Unverified] whether either has been finalized.

### Audit Evidence

#### Sufficiency and Appropriateness

- **Sufficiency** is the quantity of evidence. It rises with assessed risk of material misstatement and with the amount of uncertainty in the estimate.
- **Appropriateness** is the quality of evidence, made up of relevance and reliability.
  - **Relevance** means the evidence bears on the specific assertion and the direction of potential misstatement. For example, testing recorded sales for existence does not detect unrecorded sales.
  - **Reliability** means the evidence can be depended on, given its source and nature.
- Higher-quality evidence reduces the quantity needed. It cannot fully compensate for evidence that is irrelevant or unreliable.

The audit risk model links evidence to risk:

$$AR = IR \times CR \times DR \quad\Rightarrow\quad DR = \frac{AR}{IR \times CR}$$

Here $AR$ is audit risk, $IR$ is inherent risk, $CR$ is control risk, and $DR$ is detection risk, the risk that the auditor's procedures miss a material misstatement.

**Example**: With $AR = 5\%$, $IR = 100\%$ (assumed maximum), and $CR = 50\%$, the allowable detection risk is $DR = 0.05 / (1.00 \times 0.50) = 10\%$. For a presumed fraud risk, the auditor does not rely on controls. With $CR = 100\%$, $DR$ falls to $5\%$, so more or higher-quality evidence is required.

#### Assertions

Assertions are management's implicit or explicit representations about the financial statements. Each procedure should be linked to the assertions it addresses.

| Category | Assertion (ISA/AICPA terminology) | Fraud scheme it helps address |
| --- | --- | --- |
| Transactions | Occurrence | Fictitious revenue, ghost employees, fake vendors |
| Transactions | Completeness | Unrecorded liabilities, skimming of unrecorded sales |
| Transactions | Accuracy | Price or quantity manipulation |
| Transactions | Cutoff | Premature revenue, bill-and-hold, deferred expenses |
| Transactions | Classification | Capitalizing operating expenses |
| Balances | Existence | Fictitious cash, receivables, inventory |
| Balances | Rights and obligations | Pledged or consigned assets, side agreements |
| Balances | Completeness | Hidden debt, off-balance-sheet obligations |
| Balances | Valuation and allocation | Overstated receivables, inventory, goodwill, estimates |
| Presentation | Occurrence, completeness, classification, accuracy, understandability | Undisclosed related parties, misleading segment data |

PCAOB standards group these into existence or occurrence, completeness, valuation or allocation, rights and obligations, and presentation and disclosure.

#### Audit Procedures for Obtaining Evidence

| Procedure | Description | Fraud-context caution |
| --- | --- | --- |
| Inspection | Examining records, documents, or tangible assets | Documents can be forged or altered. Physical inspection by the auditor is stronger than inspecting documents. |
| Observation | Watching a process or procedure | Behavior may change when the auditor is present. Unannounced observation is stronger. |
| Inquiry | Seeking information from knowledgeable persons | Alone, it is never sufficient evidence. Perpetrators may give plausible but false explanations. |
| Confirmation | Direct written response from a third party | Strong for existence, but vulnerable to interception and forgery. |
| Recalculation | Checking mathematical accuracy | Confirms arithmetic, not truth of inputs. |
| Reperformance | Independently executing a procedure or control | Strong when inputs are independent. |
| Analytical procedures | Evaluating relationships among data | Identify anomalies. They rarely prove fraud and can be defeated by managed numbers. |

#### Reliability Generalizations

These are general tendencies and are not absolute rules. They are among the factors the standards direct the auditor to weigh.

- Evidence from independent external sources is more reliable than evidence from internal sources.
- Internal evidence is more reliable when the related controls are effective. The auditor cannot assume that for override-prone areas.
- Evidence the auditor obtains directly (observation, reperformance) is more reliable than evidence obtained indirectly or by inference.
- Evidence in documentary form is more reliable than oral representation.
- Original documents are more reliable than photocopies, scans, or faxes.
- Evidence consistent across independent sources is more persuasive than evidence from a single source.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<title>Evidence Reliability Continuum (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Evidence Reliability Continuum (svg_diagram)</text>
<rect x="60" y="46" width="640" height="36" rx="4" fill="#1b5e20" />
<text x="380" y="69" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">1. Direct auditor evidence (own observation, reperformance, physical count)</text>
<rect x="85" y="89" width="590" height="36" rx="4" fill="#33691e" />
<text x="380" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">2. External evidence received directly by auditor (controlled confirmations)</text>
<rect x="110" y="132" width="540" height="36" rx="4" fill="#827717" />
<text x="380" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">3. External documents held by the client (statements, contracts)</text>
<rect x="135" y="175" width="490" height="36" rx="4" fill="#e65100" />
<text x="380" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">4. Internal records produced under effective controls</text>
<rect x="160" y="218" width="440" height="36" rx="4" fill="#bf360c" />
<text x="380" y="241" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">5. Internal records with weak controls or override exposure</text>
<rect x="185" y="261" width="390" height="36" rx="4" fill="#b71c1c" />
<text x="380" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">6. Uncorroborated oral responses to inquiry</text>
<text x="380" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Generalization only: under fraud conditions even external evidence can be forged or intercepted.</text>
</svg>

#### Information Produced by the Entity and Technology-Assisted Analysis

Information produced by the entity (IPE) includes system reports, ledgers, subledgers, spreadsheets, and extracted data sets. When the auditor uses IPE as evidence, or as the input to an analytical procedure or sample selection, the auditor must evaluate whether it is complete, accurate, and sufficiently precise and detailed for the purpose.

The PCAOB's technology-assisted analysis amendments to AS 1105 and AS 2301 emphasize several points (consult the adopted text for exact wording):

- The reliability of company-provided information must be evaluated, including its accuracy and completeness. Where it is used in technology-assisted analysis, this includes the controls over its preparation.
- External information that the company maintains in electronic form requires consideration of its source and of whether the company has modified it.
- The level of disaggregation or detail must suit the procedure. Highly aggregated data can mask the anomalies a fraud procedure needs to find.
- Items identified by an analysis, such as exceptions or outliers, must be investigated.

Typical IPE tests include:

- Reconciling extracted data to the general ledger and trial balance.
- Re-running the report with independent parameters.
- Comparing record counts and control totals.
- Testing report logic.
- Testing relevant general IT controls.

#### Fraud-Specific Evidential Challenges

**Authenticity.** Auditors are not trained as document authentication experts. Standards generally allow the auditor to accept records as genuine unless something suggests otherwise. Where conditions suggest a document may not be authentic, or its terms may have been modified, the auditor must investigate further. Examples include confirming with the purported issuer or involving a specialist.

**Document-level red flags**

- Only photocopies, scans, or faxes are available, and originals are "lost" or delayed.
- Handwritten corrections, mismatched fonts, or inconsistent formatting within one document.
- Missing signatures, dates on non-business days, or out-of-sequence numbering.
- Terms that deviate from the entity's standard contracts.
- Unusual pressure for the auditor to accept documents without independent follow-up.

**Responses to assessed fraud risk** are organized by nature, timing, and extent, with an element of unpredictability:

| Dimension | Example response |
| --- | --- |
| Nature | Replace inspection of internal documents with external confirmation, physical observation, or data-analytic testing of entire populations |
| Timing | Test at or near period end, perform unannounced procedures, extend testing to interim periods |
| Extent | Larger samples, targeted selections, 100% testing with technology |
| Unpredictability | Vary locations, selection methods, and confirmation populations from year to year |

**Revenue presumption.** Standards presume that improper revenue recognition is a fraud risk in most audits. The auditor must conclude whether a presumption is rebutted and, if not, treat revenue as a significant risk with specific responses.

**Contradictory evidence.** When evidence from one source is inconsistent with another, or there is doubt about the reliability of information, the auditor must determine what modifications or additions to procedures are needed. The auditor must also consider the effect on other aspects of the audit, including the fraud risk assessment.

#### Audit Evidence Compared with Forensic Evidence

| Dimension | Financial statement audit | Forensic investigation |
| --- | --- | --- |
| Objective | Opinion on whether statements are free of material misstatement | Establish whether a specific act occurred, quantify loss, identify perpetrators |
| Assurance level | Reasonable (not absolute) | Evidence to a legal standard, which varies by forum |
| Scope | Risk-based, material misstatement | Allegation-driven, often exhaustive for the relevant population |
| Selection | Sampling, risk-targeted testing | Targeted and often 100% of relevant items |
| Handling | Retained in working papers | Chain of custody, forensic imaging, admissibility considerations |
| Interviews | Inquiry of management and staff | Structured interviews, possibly under legal privilege |

**Example: Evidence Map for a Presumed Revenue Fraud Risk**

| Assertion | Procedure | Reliability | Notes |
| --- | --- | --- | --- |
| Occurrence | Confirm contract terms and balances directly with customers | High if channel controlled | Include questions about side agreements |
| Occurrence | Trace shipment to carrier records and proof of delivery | Moderate to high | Carrier data independent of the company |
| Cutoff | Inspect shipping documents and terms near period end | Moderate | Test returns and credits after period end |
| Accuracy | Recalculate price × quantity against approved price lists | Moderate | Inputs from internal sources |
| Whole population | Journal-entry analytics for manual, round, or period-end entries | Moderate | Targets override |
| Inquiry | Ask sales and finance about unusual terms | Low | Only valuable when corroborated |

### Confirmations

#### Definition and Purpose

An external confirmation is audit evidence obtained as a direct written response to the auditor from a third party (the confirming party). The response can be on paper, in electronic form, or by other means. Confirmation procedures are most effective at addressing existence and rights and obligations. They are less effective for completeness and valuation.

- **Existence**: strong. For example, a customer confirms it owes the balance.
- **Completeness**: weak, because the sample is drawn from recorded items. Omitted items are not tested. Auditors address this with zero-balance and closed-account confirmations and by confirming with parties not on the recorded list.
- **Valuation**: weak. A customer can confirm that a balance is owed without saying whether it can or will pay.

#### Confirmation Types

| Type | Description | Use in fraud-risk environments |
| --- | --- | --- |
| Positive, with balance | Party states whether it agrees with the information stated | Standard approach |
| Positive, blank form | Party fills in the amount | Stronger, since it prevents "rubber stamping", but yields lower response rates |
| Negative | Party responds only if it disagrees | Weak evidence. Not appropriate as the response to a significant fraud risk |
| Terms-based | Confirms contract terms, rights of return, extended payment arrangements, contingencies | Key for revenue fraud involving side agreements |

Standards limit negative confirmations. They are acceptable as a sole substantive procedure only when all of the following hold:

- Risk of material misstatement is assessed as low and supported by tests of controls.
- The population consists of a large number of small, homogeneous balances.
- A very low exception rate is expected.
- There is no reason to believe recipients will disregard the request.

#### Confirmation Process

```mermaid
flowchart TD
    A["Define objective and assertion"] --> B["Select items: key, unusual, zero-balance, random"]
    B --> C["Design request: positive or blank, add terms questions"]
    C --> D["Independently verify confirming party address and contact"]
    D --> E["Auditor controls sending and receipt"]
    E --> F{"Response received?"}
    F -->|"Yes"| G{"Reliability concerns?"}
    F -->|"No"| H["Follow up, send second request, then alternative procedures"]
    G -->|"No"| I{"Exception or difference?"}
    G -->|"Yes"| J["Authenticate source, obtain further evidence, evaluate fraud risk"]
    I -->|"No"| K["Document and conclude"]
    I -->|"Yes"| L["Investigate cause: timing, error, dispute, or fraud indicator"]
    H --> M{"Alternative procedures sufficient?"}
    M -->|"Yes"| K
    M -->|"No"| N["Extend procedures, communicate, consider opinion implications"]
    J --> L
    L --> O["Project misstatement, reassess risk of fraud"]
```

#### Maintaining Control of the Confirmation Process

The central rule is that the auditor maintains control over selecting, sending, and receiving confirmations. Control failures, not the confirmation technique, are the main way confirmation fraud succeeds.

- Select the items and prepare the requests yourself, or review the client's preparation against independent records.
- Verify addresses, phone numbers, and email domains from independent sources, not from the client's master file.
- Mail or send requests directly. Do not allow client personnel to handle, hold, or "help" with them.
- Provide return addresses that go directly to the auditor, not to the client or a client-controlled mailbox.
- For email or portal responses, validate the sender domain and identity, for example by a call-back to an independently obtained number.
- Be alert to patterns. Examples include several confirming parties responding from the same address, IP address, or signatory, responses arriving identically formatted, or unusually fast responses.
- Prefer secure third-party confirmation platforms where the auditor can validate the confirming party's identity.
- Do not accept oral responses as final. Obtain written confirmation.

**Response reliability factors** to evaluate:

- Was the response received directly from the intended confirming party?
- Is the confirming party competent, independent, and authorized to respond?
- Does the response contain disclaimers (for example, "for information only") or restrictions that limit reliance?
- Is the confirming party a related party or economically dependent on the client?

#### Non-Responses and Alternative Procedures

A non-response requires follow-up and, if still unresolved, alternative procedures. Alternative procedures should be designed to provide evidence for the same assertion the confirmation was meant to address.

| Account | Alternative procedures |
| --- | --- |
| Accounts receivable | Subsequent cash receipts matched to specific invoices, shipping documents, customer purchase orders, contract and credit approval files |
| Accounts payable | Subsequent disbursements, vendor statements, receiving reports |
| Bank or loan balances | Direct inquiry through other channels, review of bank statements obtained from independent sources, third-party data validation |

Cautions:

- Alternative procedures that rely only on client-generated documents are weaker. In a fraud context, a non-response may itself be an indicator, particularly where non-responses cluster by customer, region, or sales representative.
- Subsequent cash receipts are strong evidence only when the source of the cash is independent and identifiable. Fictitious receivables are sometimes "collected" with cash recycled from the company or its affiliates.

#### Management Refusal to Allow Confirmation

If management refuses to allow the auditor to send a request, the auditor should:

1. Ask management for the reasons and evaluate their validity and reasonableness.
2. Consider the implications for the assessment of fraud risk and for the nature, timing, and extent of other procedures.
3. Perform alternative procedures to obtain relevant and reliable evidence.
4. If the refusal is unreasonable and no sufficient alternative evidence can be obtained, communicate with those charged with governance and consider the implications for the audit opinion.

An unexplained or implausible refusal should raise fraud risk, not simply trigger a workaround.

#### Exceptions

Each exception must be investigated. It may reflect a timing difference (cash or goods in transit), a recording error, a customer dispute, or fraud. Fraud-related exception patterns include:

- Customers disputing or denying a balance, or saying goods were not ordered or were returned.
- Differences concentrated in the last days of the period (cutoff manipulation).
- Payments made but not credited, which may suggest **lapping**, where later receipts are applied to earlier accounts to conceal a theft.
- Confirmations that reveal return rights, consignment, or conditional payment terms not reflected in the accounting.

#### Confirmation Applications

| Area | What to confirm | Fraud-focused consideration |
| --- | --- | --- |
| Bank balances | All accounts, including zero-balance and accounts closed during the period | Standard bank forms request deposit and loan balances. Add requests about guarantees, letters of credit, derivatives, and pledged assets. |
| Receivables | Balance and invoice-level terms | Include zero-balance and recently closed accounts, unusual and related-party customers, and customers with large period-end sales. |
| Payables | Statement balance from vendors, including zero-balance suppliers | Unrecorded liabilities and fictitious vendors |
| Debt and lenders | Principal, interest, covenants, collateral | Off-balance-sheet obligations |
| Inventory held by others | Quantity and condition at warehouses or consignees | Phantom inventory, double-counted goods |
| Investments, custodians | Existence, ownership, liens | Asset misappropriation, pledged assets |
| Contract terms | Right of return, extended payment terms, side agreements | Revenue fraud |
| Insurance | Policies, cash surrender values, claims | Misstated assets and liabilities |

Attorney inquiry letters are a related but distinct procedure that addresses litigation, claims, and assessments. They do not replace external confirmation of balances and terms.

#### Sample Selection and Evaluation

For a receivables population, a standard approach combines items selected individually (high-value, aged, disputed, related-party, unusual) with a representative sample of the remainder using monetary unit sampling (MUS).

Sample size under MUS:

$$n = \frac{BV \times RF}{TM - (EM \times EF)}$$

Here $BV$ is the book value of the population, $RF$ the reliability factor, $TM$ tolerable misstatement, $EM$ expected misstatement, and $EF$ the expansion factor.

**Example**: $BV = \$20{,}000{,}000$, $TM = \$600{,}000$, $EM = \$100{,}000$, $RF = 3.0$, $EF = 1.6$ (95% confidence, standard tables):

$$n = \frac{20{,}000{,}000 \times 3.0}{600{,}000 - (100{,}000 \times 1.6)} = \frac{60{,}000{,}000}{440{,}000} \approx 136.4 \rightarrow 137$$

The sampling interval is $\$20{,}000{,}000 / 137 \approx \$146{,}000$. Every item above that value is selected automatically.

**Projecting an exception**: If a sampled receivable has a book value of $50,000 and the confirmation supports $40,000, the tainting is $\$10{,}000 / \$50{,}000 = 20\%$. The projected misstatement for that item is $20\% \times \$146{,}000 = \$29{,}200$. The auditor adds all projected misstatements and an allowance for sampling risk, then compares the total to tolerable misstatement.

Statistical conclusions do not replace qualitative evaluation. A single confirmed fictitious balance can indicate fraud even when the projected amount is below tolerable misstatement.

**Example: Sample Positive Confirmation Request (Text Template)**

> We are auditing the financial statements of [Client Name] as of [date]. Our records show that your account balance as of that date was $[amount]. Please confirm directly to our auditors at [auditor address/portal] whether this balance is correct. If you disagree, please state the amount and the reason. Please also indicate whether any of the following exist: (a) right of return, rebate, or price adjustment not reflected in the invoices; (b) extended or contingent payment terms; (c) goods held on consignment; (d) agreements, written or oral, that modify the terms of the transactions. *This is not a request for payment.*

#### Confirmation Failure Patterns

| Pattern | Mechanism | Defense |
| --- | --- | --- |
| Interception | Client staff collect or alter returned requests | Auditor-controlled addresses and receipt |
| Forgery | Fabricated bank or customer letters | Independent contact verification, call-back, platform authentication |
| Collusion | Genuine third party gives false confirmation | Terms-based questions, corroboration, evaluation of confirming party independence |
| Substitution | Fake addresses or email domains | Independent verification of contact data |
| Population manipulation | Fictitious customers omitted from sample frame | Zero-balance accounts, sampling from independent data |

**Publicly Reported Case Illustrations** (details vary by source)

- **Parmalat (2003)**: A document purporting to confirm roughly €3.9 billion held at a major bank was found to be forged. The episode is a standard illustration of the need to control confirmation channels.
- **Satyam (2009)**: The chairman admitted to overstating cash and bank balances by approximately ₹5,040 crore. Regulatory action against the audit firm's network involved failures to maintain control of the confirmation process.
- **Wirecard (2020)**: Approximately €1.9 billion purportedly held in accounts in Asia could not be verified. Public accounts describe reliance on evidence routed through third-party trustees, not obtained directly from banks.

### Analytical Procedures

#### Definition and Purpose

Analytical procedures are evaluations of financial information through analysis of plausible relationships among financial and nonfinancial data. They include the investigation of identified fluctuations or relationships that are inconsistent with other relevant information or deviate significantly from predicted amounts.

| Phase | Requirement | Purpose |
| --- | --- | --- |
| Risk assessment (planning) | Required | Identify unusual items, relationships, and areas of higher risk |
| Substantive | Optional | Obtain evidence about assertions |
| Overall review (near completion) | Required | Evaluate whether the financial statements as a whole are consistent with the auditor's understanding |

In the fraud context, both the planning and overall review stages are expected to consider unusual or unexpected relationships, particularly in revenue accounts, as potential indicators of fraud risk.

#### Developing Expectations

A valid analytical procedure compares recorded amounts to an independently developed expectation, not to prior-year numbers by default.

Factors that determine whether a substantive analytical procedure will be effective:

- **Nature of the assertion** and the relationship being tested.
- **Plausibility and predictability** of the relationship (high-volume, stable relationships work best).
- **Availability and reliability of data**, including its independence from the account being tested.
- **Precision of the expectation**, meaning how narrowly the auditor can predict the recorded amount.

The **threshold** is the difference the auditor will accept without further investigation. It is set relative to performance materiality. It should be lower when the analytic is the principal substantive procedure, when risk is higher, and when more assurance is needed. When the risk is a significant one, analytics alone do not suffice. Under PCAOB standards, substantive procedures specifically responsive to significant risks must include tests of details.

```mermaid
flowchart TD
    A["Define objective, assertion, and risk"] --> B["Develop independent expectation"]
    B --> C["Evaluate reliability of data used"]
    C --> D["Set investigation threshold"]
    D --> E["Compare recorded amount to expectation"]
    E -->|"Within threshold"| F["Document and conclude"]
    E -->|"Exceeds threshold"| G["Investigate and corroborate explanations"]
    G --> H{"Explanation corroborated?"}
    H -->|"Yes"| F
    H -->|"No"| I["Extend procedures and reassess fraud risk"]
```

#### Techniques

| Technique | Description | Fraud use |
| --- | --- | --- |
| Trend analysis | Compare changes over time | Unusual growth, margin shifts, spikes in the final quarter |
| Ratio analysis | Relate accounts to each other | Receivable days, inventory turnover, gross margin, accrual ratios |
| Reasonableness tests | Build expectation from drivers | Payroll, rent, interest, commissions, revenue by unit |
| Regression analysis | Statistically model a relationship | Expected expense given volume or sales |
| Common-size and benchmarking | Compare to peers or industry | Outliers relative to competitors |
| Nonfinancial corroboration | Compare to physical, operational, or external data | Headcount, tonnage, store traffic, energy use, shipments |
| Digital analysis | Examine digit patterns, duplicates, gaps | Fabricated or manipulated transactions |

#### Core Ratios

$$DSO = \frac{\text{Accounts receivable}}{\text{Revenue}} \times 365$$



$$\text{Gross margin} = \frac{\text{Revenue} - \text{Cost of sales}}{\text{Revenue}}$$



$$\text{Inventory turnover} = \frac{\text{Cost of sales}}{\text{Average inventory}}$$



$$\text{Total accruals to assets} = \frac{\text{Net income} - \text{Cash flow from operations}}{\text{Total assets}}$$

**Example: Receivables Ratio Signal**

| Metric | Year 1 | Year 2 |
| --- | --- | --- |
| Revenue | $100.0M | $130.0M |
| Receivables | $12.0M | $26.0M |
| DSO | $365 \times 12/100 = 43.8$ days | $365 \times 26/130 = 73.0$ days |

Revenue grew 30%, but receivables more than doubled. Possible explanations include aggressive credit terms, premature recognition, channel stuffing, or fictitious sales. The analytic points to the question. It does not provide the answer.

#### Worked Substantive Analytical Procedure

**Example: Hotel Room Revenue**

Expectation built from independent drivers:

$$\text{Expected revenue} = \text{Rooms} \times \text{Days} \times \text{Occupancy} \times \text{ADR}$$

With 200 rooms, 365 days, 72% occupancy (from the independent reservation system), and an average daily rate (ADR) of $140:

$$200 \times 365 \times 0.72 \times \$140 = \$7{,}358{,}400$$

Recorded revenue is $7,910,000, a difference of $551,600 (7.5%). If the threshold is $250,000, the difference exceeds it and must be investigated. Acceptable corroboration might include ADR by room class, group-booking contracts, and a reconciliation to payment-processor settlements. Management's assertion that "business was strong" is not sufficient.

#### Regression-Based Expectations

$$\hat{Y} = \beta_0 + \beta_1 X$$

The auditor can build an expectation interval:

$$\hat{Y} \pm t \times s_e$$

where $s_e$ is the standard error of the estimate.

**Example**: A model predicts monthly commission expense of $412,000 with $s_e = \$18{,}000$ and $t \approx 2.0$ (about 95%). The interval is $376,000 to $448,000. Recorded expense is $471,000, which is $23,000 outside the interval and warrants investigation. Behavior depends on model fit, sample size, and data quality, so verify the assumptions before relying on regression output.

#### Beneish M-Score

The Beneish M-Score is a statistical model that estimates the probability of earnings manipulation from eight financial statement indices:

$$M = -4.84 + 0.920\,DSRI + 0.528\,GMI + 0.404\,AQI + 0.892\,SGI + 0.115\,DEPI - 0.172\,SGAI + 4.679\,TATA - 0.327\,LVGI$$

| Index | Meaning | Manipulation signal |
| --- | --- | --- |
| DSRI | Days' sales in receivables index | Rising index suggests inflated revenue |
| GMI | Gross margin index | Deteriorating margin raises pressure |
| AQI | Asset quality index | Increased non-current "other" assets, possible cost capitalization |
| SGI | Sales growth index | High growth raises pressure and opportunity |
| DEPI | Depreciation index | Slower depreciation boosts income |
| SGAI | SG&A expense index | Declining efficiency |
| TATA | Total accruals to total assets | High accruals relative to cash earnings |
| LVGI | Leverage index | Increased debt, covenant pressure |

Each index compares a ratio in year $t$ to the same ratio in year $t-1$. For instance, $DSRI = \dfrac{AR_t / Sales_t}{AR_{t-1} / Sales_{t-1}}$.

**Example**: Using the receivables data above, $DSRI = (26/130)/(12/100) = 0.200/0.120 \approx 1.667$ and $SGI = 130/100 = 1.30$. With hypothetical values $GMI = 0.976$, $AQI = 1.10$, $DEPI = 1.00$, $SGAI = 0.95$, $TATA = 0.08$, and $LVGI = 1.05$:

$$M \approx -4.84 + 1.533 + 0.515 + 0.444 + 1.160 + 0.115 - 0.163 + 0.374 - 0.343 \approx -1.20$$

This is above the commonly cited cutoff of $-1.78$, so the company would be flagged as a possible manipulator. The model is a screening device, not a conclusion. False-positive rates are high, thresholds depend on the sample and industry the model was calibrated on, and some accounting settings (for example, financial institutions) are poorly suited to it.

#### Digital Analysis: Benford's Law

In many naturally occurring numerical data sets spanning several orders of magnitude, the expected frequency of leading digit $d$ is:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right)$$

| Digit | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Expected | 30.1% | 17.6% | 12.5% | 9.7% | 7.9% | 6.7% | 5.8% | 5.1% | 4.6% |

For one digit, the z-statistic is:

$$Z = \frac{|p_o - p_e| - \frac{1}{2n}}{\sqrt{p_e(1-p_e)/n}}$$

**Example**: In 2,000 invoices, digit 1 appears 24.0% of the time against 30.1% expected:

$$Z = \frac{0.061 - 0.00025}{\sqrt{0.301 \times 0.699 / 2000}} = \frac{0.06075}{0.01026} \approx 5.92$$

This exceeds 1.96, the 5% two-sided critical value. The conclusion is that the leading-digit distribution is unlikely to be due to chance. It is not evidence of fraud on its own.

An overall conformity measure is the mean absolute deviation (MAD). Commonly cited first-digit guidance treats MAD up to 0.006 as close conformity, 0.006 to 0.012 as acceptable, 0.012 to 0.015 as marginal, and above 0.015 as nonconformity. Benford testing is not appropriate for assigned numbers (such as check or invoice numbers), data bounded in a narrow range, or amounts constrained by approval thresholds.

Related forensic analytics include:

- Round-number and repeated-amount tests.
- Duplicate invoice and payment detection.
- Sequence gaps.
- Transactions just below approval limits.
- Postings on weekends, holidays, or outside business hours.
- Vendor and employee master-file overlaps (shared addresses, bank accounts, or phone numbers).
- Journal-entry analytics for manual, late, and period-end entries.

#### Nonfinancial Corroboration

Fraud often leaves a mismatch between financial and operational data. Useful independent checks include:

- Energy, water, or fuel consumption against production or occupancy.
- Shipping and carrier volumes against recorded sales.
- Headcount and payroll against building access and badge data.
- Web traffic, store traffic, or app activity against reported customer counts.
- Industry data on prices and volumes.

#### Limits of Analytical Procedures Under Fraud

- Perpetrators often manage the numbers so that ratios stay plausible, defeating analytics based on prior-year or budget comparisons.
- Data used to form expectations may itself be manipulated. Independence of the expectation's inputs is essential.
- Management explanations are not evidence until corroborated. Evasive, inconsistent, or implausible explanations are themselves red flags.
- Highly aggregated data hides anomalies. Disaggregation by product, region, customer, period, or entry type is often needed.
- Low-precision analytics with wide thresholds cannot detect fraud that is small relative to materiality but still significant.

**Publicly Reported Illustration: WorldCom** An often-cited analytic indicator was a ratio of line costs to revenue that declined while operating conditions did not obviously support the improvement. The company had capitalized operating costs, with roughly $3.8 billion initially identified. The case is a standard example of a ratio that should have prompted deeper corroboration.

#### Overall Review

Near the end of the audit, analytical procedures evaluate whether the financial statements as a whole are consistent with the auditor's understanding of the entity. In a fraud context, the overall review should:

- Look for unusual or unexpected relationships not previously identified, such as revenue rising without corresponding cash flow.
- Examine quarterly patterns, including final-quarter spikes and subsequent reversals.
- Reassess whether the conclusions on fraud risk remain appropriate.
- Evaluate whether new indicators require additional procedures.

#### Technology-Assisted Analysis in Analytical Work

Data analytics can scale analytical procedures to entire populations. The PCAOB amendments reinforce that technology does not relax evidence requirements. Key considerations are:

- Test the completeness and accuracy of the extracted data before analysis.
- Define the analysis objective (risk assessment, test of controls, or substantive) and the assertion addressed.
- Choose an appropriate level of disaggregation.
- Investigate all items identified, including how exceptions were selected and resolved.
- Where the analysis supports a substantive conclusion, assess whether it constitutes a test of details, an analytical procedure, or both, and apply the corresponding requirements.
- Retain the code, parameters, input data, and output in the documentation.

### Integrating Evidence, Confirmations, and Analytics

| Fraud scheme | Analytic red flag | Evidence and confirmation response |
| --- | --- | --- |
| Fictitious revenue | Revenue and receivables rising faster than cash, high DSO, unusual customers | Controlled terms-based confirmations, shipping and carrier evidence, subsequent receipts from independent sources |
| Premature recognition, bill-and-hold | Period-end revenue spikes, subsequent returns and credits | Cutoff testing, confirmation of terms, inspection of delivery evidence |
| Channel stuffing | Distributor inventory growth, high returns after period end | Confirm sell-through and return rights with distributors |
| Round-tripping | Revenue and purchases with the same counterparties | Confirm both directions, evaluate business substance |
| Lapping | Aging anomalies, customer disputes, delayed postings | Confirmation of balances including zero-balance accounts, cash application review |
| Fake cash balances | Interest income inconsistent with reported cash | Direct bank confirmation of all accounts, independent verification of institutions |
| Ghost employees | Payroll growth inconsistent with headcount, duplicate bank accounts | Physical payout observation, master-file analytics |
| Fictitious vendors | Vendor-employee address matches, round-dollar invoices | Vendor confirmation, existence checks, master-file analytics |
| Inventory overstatement | Turnover decline, margin anomalies | Observation, third-party confirmation of goods held by others |
| Cost capitalization | Falling cost ratios, rising asset quality index | Test capitalization policies, inspect supporting contracts |
| Understated liabilities | Expenses low relative to activity | Search for unrecorded liabilities, confirm with lenders and counterparties |

**Example: Integrated Case (Hypothetical)**

Northgate Distribution reports revenue growth of 30%. Analytics performed in planning show DSO rising from 44 to 73 days and a high DSRI. The auditor treats revenue as a significant fraud risk and responds:

1. **Nature**: Terms-based positive confirmations to the 40 largest customers, plus a MUS sample of the rest, plus zero-balance and closed accounts. Addresses are independently verified.
2. **Control**: Requests are sent directly by the audit team and returned to an auditor-controlled address.
3. **Results**: Two large customers respond that they hold a right to return unsold goods, which is not recorded. Five other customers do not respond. Cash received after year-end on the unresponsive accounts comes from a related-party account.
4. **Evaluation**: The auditor treats the undisclosed return rights and related-party cash as indicators of fraud, not routine exceptions. The auditor expands testing, reassesses the fraud risk, communicates with those charged with governance, and considers the implications for the opinion and for management integrity.
5. **Overall review**: Final analytics on revenue by month and customer are re-run on the corrected data to confirm consistency.

### Evaluation, Documentation, and Communication

**Evaluating sufficiency and appropriateness**

- Consider all evidence, corroborating and contradicting, before concluding.
- If the evidence is insufficient or inappropriate, obtain more or consider a scope limitation.
- Treat any identified misstatement as a potential indicator of fraud. Consider whether it is isolated or points to a pattern, and whether it implicates senior management.

**Documentation** should record:

- The risk, assertion, and objective addressed.
- Selection rationale and populations, including how completeness of the population was established.
- Confirmation control steps and responses, including alternative procedures for non-responses.
- Analytical expectations, data sources, thresholds, results, and corroboration of explanations.
- Conclusions and the effect on the fraud risk assessment.

**Communication**

- Fraud involving management, or fraud causing material misstatement, must be communicated to the appropriate level of management and to those charged with governance, such as the audit committee.
- For issuers, legal and regulatory requirements (for example, Section 10A of the US Securities Exchange Act of 1934) may impose additional obligations on the auditor when illegal acts are identified.
- ISA 240 (Revised) adds enhanced communication and key-audit-matter considerations relating to fraud.

**Common Pitfalls**

- Accepting management's explanation of an analytical variance without corroboration.
- Letting the client handle confirmation requests or accepting responses from non-independent channels.
- Treating negative confirmations as adequate for a significant risk.
- Failing to confirm zero-balance, closed, or omitted accounts.
- Using data produced by the entity without testing completeness and accuracy.
- Setting thresholds so wide that fraud-sized misstatements pass unchallenged.
- Treating a failed confirmation or non-response as only a logistical problem.
- Relying on prior-year amounts as an "expectation" when prior-year numbers may have been manipulated.

**Conclusion**

Audit evidence in a fraud context requires an attitude that every piece of evidence has a source, a channel, and a possible adversary. Confirmations provide strong evidence of existence when the auditor controls the request and response, and they lose their value when that control breaks down. Analytical procedures are most valuable for locating risk and focusing effort, and they need independent expectations, reliable data, appropriate disaggregation, and corroboration of explanations. Together with targeted tests of details, these procedures form the foundation for both audit conclusions and forensic follow-up. Applicable requirements vary by standard setter and version, so confirm against the current text of the relevant standard before applying them.

**Related Topics**

- Fraud risk assessment and the presumption of improper revenue recognition
- Journal entry testing and management override procedures
- Audit sampling for fraud detection, including monetary unit sampling
- Data analytics and forensic data mining in audits
- Revenue recognition schemes (channel stuffing, bill-and-hold, round-tripping)
- Cash and bank fraud schemes, including kiting and lapping
- Beneish, Dechow F-score, and accrual-based earnings manipulation models
- Digital analysis and Benford's Law applications
- Interviewing techniques and management representations
- Evidence handling, chain of custody, and forensic imaging
- Auditor responsibilities for communicating fraud and illegal acts to governance bodies
- ISA 240 (Revised) and PCAOB AS 2401 implementation