## Contract Costs, Contract Balances, and Disclosures


### Foundations and Scope

IFRS 15 and ASC 606 (the converged revenue standards) address three linked areas beyond the core five-step revenue model: **contract costs** (when costs to obtain or fulfil a contract are capitalized as assets), **contract balances** (the presentation of contract assets, contract liabilities, and receivables), and **disclosures** (the quantitative and qualitative information needed to understand the nature, amount, timing, and uncertainty of revenue and cash flows).

Refresher on foundational terms:

- A **performance obligation (PO)** is a promise in a contract to transfer a distinct good or service to a customer.
- The **transaction price** is the consideration an entity expects to be entitled to in exchange for transferring promised goods or services.
- A **receivable** is an entity's **unconditional** right to consideration (only the passage of time is required before payment is due).
- A **contract asset** is an entity's right to consideration in exchange for goods or services already transferred when that right is conditional on something other than the passage of time (for example, future performance).
- A **contract liability** is an entity's obligation to transfer goods or services for which the entity has received consideration (or the amount is due) from the customer.

Primary references (section level; confirm exact wording against the current text):

| Topic | IFRS 15 | ASC 606 / ASC 340-40 |
| --- | --- | --- |
| Incremental costs of obtaining a contract | 91–94 | 340-40-25-1 to 25-4 |
| Costs to fulfil a contract | 95–98 | 340-40-25-5 to 25-8 |
| Amortization and impairment of contract cost assets | 99–104 | 340-40-35-1 to 35-6 |
| Contract assets, liabilities, receivables | 105–109 | 606-10-45-1 to 45-4 |
| Disclosure objective and general requirements | 110–113 | 606-10-50-1 to 50-3 |
| Disaggregation, contract balances, POs, transaction price | 114–122 | 606-10-50-5 to 50-16 |
| Significant judgments | 123–126 | 606-10-50-17 to 50-20 |
| Contract cost assets disclosures | 127–128 | 340-40-50 |
| Practical expedients disclosure | 129 | 606-10-50-14, 50-14A, 340-40-25-4 |

**Key Points**

- Contract cost guidance is a **cost capitalization** model that sits outside the five-step model. It applies only when no other standard (inventory, PP&E, intangibles) governs the cost.
- Only **incremental** costs of obtaining a contract are capitalized, meaning costs that would not have been incurred if the contract had not been obtained.
- Costs to fulfil are capitalized only if they relate directly to a contract, generate or enhance resources used to satisfy future POs, and are expected to be recovered.
- Capitalized costs are amortized on a systematic basis consistent with the **pattern of transfer** of the related goods or services, and tested for **impairment**.
- Contract balances are presented at the **contract level (net)**, and the distinction between a receivable and a contract asset rests on whether the right is conditional only on the passage of time.
- Contract assets are subject to impairment under the financial instruments standards (IFRS 9 / ASC 326 CECL).
- Disclosure requirements are extensive, and several turn on significant judgments and estimates, which makes them central to forensic review.
- Paragraph references are at section level, and application behavior may vary by standard version, jurisdiction, and entity facts.

```mermaid
flowchart TD
    A["Cost incurred in connection with a customer contract"] --> B{"Within scope of another standard? inventory, PP&E, intangibles"}
    B -- Yes --> C["Apply the other standard"]
    B -- No --> D{"Cost to obtain or cost to fulfil?"}
    D -- "Obtain" --> E{"Incremental? Would not have been incurred if the contract had not been obtained"}
    E -- Yes --> F{"Expected to be recovered?"}
    F -- Yes --> G["Capitalize as contract cost asset"]
    F -- No --> H["Expense as incurred"]
    E -- No --> I{"Explicitly chargeable to customer regardless of obtaining the contract?"}
    I -- Yes --> G
    I -- No --> H
    D -- "Fulfil" --> J{"Relates directly to a contract? Generates or enhances resources? Expected to be recovered?"}
    J -- "All yes" --> G
    J -- "Any no" --> H
    G --> K["Amortize consistent with transfer pattern of related goods or services"]
    K --> L["Test for impairment: carrying amount versus remaining consideration less costs to provide"]
```

### Contract Costs

#### Incremental Costs of Obtaining a Contract

**Incremental costs of obtaining a contract** are costs the entity incurs to obtain a contract with a customer that it would not have incurred if the contract had not been obtained (IFRS 15.92; ASC 340-40-25-1). They are recognized as an asset if the entity expects to recover them.

| Cost | Typically capitalized? | Reason |
| --- | --- | --- |
| Sales commission payable only on winning a contract | Yes | Incremental: triggered by obtaining the contract |
| Commission on a renewal that is **not commensurate** with the initial commission | Judgment. Often the initial commission relates to a longer period than the renewal term | Affects the amortization period |
| Legal fees for due diligence or bid preparation | No | Incurred whether or not the contract is won |
| Travel costs for a sales pitch | No | Incurred regardless of outcome |
| Salaries of sales staff (fixed) | No | Not incremental to a specific contract |
| Bonuses based on overall company profit or other metrics not tied to specific contracts | Generally no | Not incremental to obtaining a contract |
| Costs explicitly chargeable to the customer regardless of whether the contract is obtained | Yes, if they qualify | Recovered separately |

Key points on commissions:

- A commission that is **contingent on subsequent events** (for example, clawback if the customer cancels, or additional commission on contract renewal or volume thresholds) requires analysis of when the cost is incurred and whether it is incremental to the initial contract.
- Where commissions are paid on **both initial and renewal** contracts and are not commensurate, the initial commission is generally amortized over a period longer than the initial term, which may include **anticipated renewals** (IFRS 15.99; ASC 340-40-35-1).
- Costs of obtaining a contract that are **not** incremental are expensed as incurred, unless explicitly chargeable to the customer.

#### Practical Expedient for Short Amortization Periods

An entity may recognize incremental costs of obtaining a contract as an expense when incurred if the amortization period of the asset that would otherwise be recognized is **one year or less** (IFRS 15.94; ASC 340-40-25-4). Entities that elect this expedient apply it consistently and disclose its use.

#### Costs to Fulfil a Contract

If costs to fulfil a contract are not within the scope of another standard (such as inventory, PP&E, or intangible assets), they are recognized as an asset only if **all three** of the following are met (IFRS 15.95; ASC 340-40-25-5):

| Criterion | Meaning | Examples |
| --- | --- | --- |
| (a) Relate directly to a contract (or an anticipated contract) | Costs specifically identifiable to the contract | Direct labor, direct materials, allocation of costs that relate directly to the contract (for example, contract management and supervision, insurance, depreciation of tools), costs explicitly chargeable to the customer, other costs incurred only because the entity entered into the contract |
| (b) Generate or enhance resources used in satisfying future POs | The cost creates a resource, not merely a cost of performing | Set-up costs for a hosted service, mobilization of equipment and personnel, design costs for a platform used to deliver services |
| (c) Expected to be recovered | Recovery is expected through contract consideration or margin | Covered by contractual price |

Costs that are **expensed as incurred** (IFRS 15.98; ASC 340-40-25-8):

- General and administrative costs not explicitly chargeable to the customer
- Costs of wasted materials, labor, or other resources not reflected in the contract price
- Costs that relate to **satisfied (or partially satisfied) POs**, meaning costs related to past performance
- Costs for which the entity cannot distinguish between those relating to unsatisfied POs and those relating to satisfied POs

Costs to fulfil that fall in other standards:

| Cost type | Governing standard |
| --- | --- |
| Inventory, work in process | IAS 2 / ASC 330 |
| Equipment and tools | IAS 16 / ASC 360 |
| Software and technology | IAS 38 / ASC 350 or ASC 985 |
| Leased assets | IFRS 16 / ASC 842 |

#### Amortization

A capitalized contract cost asset is amortized on a **systematic basis consistent with the pattern of transfer** of the goods or services to which the asset relates (IFRS 15.99; ASC 340-40-35-1). The goods or services may include anticipated contracts that the entity can specifically identify (for example, services to be provided under a renewal).

$$\text{Amortization}_t = \text{Capitalized cost} \times \frac{\text{Revenue pattern for period } t}{\text{Total expected revenue pattern}}$$

For a service transferred evenly, straight-line amortization is usually appropriate. When the pattern of transfer changes significantly, the entity updates the amortization to reflect the change, and the change is accounted for as a **change in accounting estimate** (IFRS 15.100; ASC 340-40-35-1 and the estimates guidance).

#### Impairment

At each reporting date, an entity recognizes an impairment loss in profit or loss to the extent that the **carrying amount** of the contract cost asset exceeds (IFRS 15.101; ASC 340-40-35-3):

$$\text{Impairment} = \max\left(0,\ \text{Carrying amount} - \left(\text{Remaining expected consideration} - \text{Costs directly related to providing those goods or services that have not been recognized as expenses}\right)\right)$$

- The remaining consideration is determined using the principles for the transaction price (including the constraint on variable consideration, but with adjustments for credit risk).
- Before testing contract cost assets, the entity first recognizes any impairment on **other assets** related to the contract under other standards (for example, inventory, PP&E), then applies the contract-cost impairment test.
- An impairment loss is **reversed** in part or in full (up to the amount that would have been recognized, net of amortization, had no impairment occurred) when the conditions that caused it no longer exist (IFRS 15.104; US GAAP does not permit reversal, ASC 340-40-35-6).

#### Worked Example: Capitalizing and Amortizing a Sales Commission

**Example**

An entity signs a 3-year service contract with a customer for $300,000 per year, and pays its salesperson a commission of $90,000 on obtaining the contract. The entity pays an additional commission of 5% on any renewal ($15,000 on a one-year renewal at $300,000). The entity expects the customer to renew on average once, giving an expected relationship of 4 years. The initial commission of $90,000 is not commensurate with the renewal commission of $15,000.

Assessment:

- The $90,000 is an incremental cost of obtaining the contract, and it is expected to be recovered.
- Because the renewal commission is not commensurate with the initial commission, the initial commission relates partly to the renewal period. The amortization period extends over the **expected 4-year relationship**.

$$\text{Annual amortization} = \frac{90{,}000}{4} = \$22{,}500$$

**Output**

The entity capitalizes $90,000 and amortizes $22,500 per year over 4 years. The renewal commission of $15,000, if paid, is capitalized separately and amortized over the one-year renewal period (or expensed under the one-year practical expedient).

```text
At contract inception
Dr Contract cost asset (commission)      90,000
   Cr Cash / Commission payable                   90,000

Each year (Years 1 to 4)
Dr Amortization expense (selling)        22,500
   Cr Contract cost asset                         22,500
```

If the entity had used a 3-year amortization period, annual amortization would be $30,000, so the judgment on the amortization period directly affects reported earnings.

#### Worked Example: Capitalizing Set-Up Costs (Costs to Fulfil)

**Example**

An outsourcing provider signs a 5-year contract to run a customer's payroll processing for $1,000,000 per year. Before delivering services, it incurs $400,000 of set-up costs (system configuration, data migration, and training) that do not transfer a separate good or service to the customer (the set-up activities are not a distinct PO). The costs are expected to be recovered through the contract price.

Assessment:

- (a) The costs relate directly to the contract.
- (b) The costs generate resources (configured systems, trained staff) used to satisfy future performance.
- (c) The costs are expected to be recovered.

**Output**

The entity capitalizes $400,000 and amortizes it over the 5-year service period, which is $80,000 per year, assuming straight-line transfer.

Impairment test at the end of Year 2 (illustrative): carrying amount is $400{,}000 - 160{,}000 = \$240{,}000$. If remaining expected consideration is $3,000,000 and remaining unexpensed costs directly related to providing the services total $2,900,000, the recoverable amount is $3{,}000{,}000 - 2{,}900{,}000 = \$100{,}000$, which is below the carrying amount, so an impairment loss of $140,000 is recognized. [Inference] The remaining cost estimates would need to be supportable, and the calculation excludes any costs expensed as incurred.

### Contract Balances

#### Receivable, Contract Asset, and Contract Liability

| Item | Definition | Key test | Impairment model |
| --- | --- | --- | --- |
| **Receivable** | Unconditional right to consideration | Only passage of time required before payment is due | IFRS 9 expected credit loss (ECL) or ASC 326 CECL |
| **Contract asset** | Right to consideration for goods or services transferred, conditional on something other than passage of time | Conditional on future performance or another event (for example, completion of another PO in the contract) | Same as receivables |
| **Contract liability** | Obligation to transfer goods or services for which consideration has been received or is due | Payment received or due **before** performance | Not applicable |

An entity presents a contract in its statement of financial position as a **contract asset** or **contract liability** depending on the relationship between the entity's performance and the customer's payment, and presents these on a **net basis at the contract level** (IFRS 15.105; ASC 606-10-45-1). It does not net contract assets from one contract against contract liabilities from another contract.

```mermaid
flowchart TD
    S["Contract with customer"] --> Q1{"Entity performed before customer paid?"}
    Q1 -- Yes --> Q2{"Right to payment conditional on anything other than passage of time?"}
    Q2 -- Yes --> CA["Contract asset"]
    Q2 -- No --> R["Receivable"]
    Q1 -- No --> Q3{"Customer paid or payment due before entity performs?"}
    Q3 -- Yes --> CL["Contract liability"]
    Q3 -- "No, performance and payment aligned" --> N["No contract balance"]
    CA --> T["Billing converts contract asset to receivable"]
    T --> R
    R --> C["Cash received settles receivable"]
```

#### Receivable versus Contract Asset: The "Unconditional" Test

A right is unconditional if nothing other than the passage of time is required before payment is due (IFRS 15.108; ASC 606-10-45-4). Examples:

| Scenario | Classification |
| --- | --- |
| Goods delivered, invoice issued, payment due in 30 days | Receivable |
| Goods delivered but payment depends on delivery of a second, separate item in the contract | Contract asset |
| Revenue recognized over time on a construction contract ahead of milestone billing | Contract asset |
| Retention or holdback payable only after final acceptance or a performance test | Contract asset (while conditional on performance) |
| Right to payment is conditional only on the passage of time (for example, a retention released after 12 months with no performance condition) | Receivable |
| Payment due on a fixed date regardless of further performance | Receivable |

The terminology "contract asset" and "contract liability" is not mandated, and entities may use alternative descriptions (for example, "unbilled receivables," "deferred revenue," "customer advances") provided the distinction between receivables and contract assets is clear (IFRS 15.109; ASC 606-10-45-5).

#### Contract Liabilities and Advance Payments

A contract liability arises when the customer pays (or payment is due) before the entity transfers goods or services. Examples include:

- Upfront subscription fees
- Customer deposits and prepayments
- Deferred revenue on loyalty points, service-type warranties, and unexercised customer options (material rights)
- Non-refundable upfront fees that relate to future goods or services
- Gift cards and prepaid products (with breakage considerations)

A contract liability is recognized when the earlier of **payment** or **the payment being due** (an unconditional right to receive consideration) occurs. If the right to consideration is unconditional and not yet paid, the entity presents a receivable and a contract liability, not a net balance of nil (IFRS 15.106; ASC 606-10-45-2).

#### Significant Financing Component and Contract Balances

When the timing of payments gives the customer or the entity a significant financing benefit, the transaction price is adjusted for the time value of money, and the financing component is presented separately as **interest income or interest expense**, not as revenue (IFRS 15.60–65; ASC 606-10-32-15 to 32-20). A practical expedient applies when the period between transfer and payment is **one year or less**. This affects the measurement of contract assets and liabilities, which accrete interest over time.

#### Worked Example: Contract Asset, Receivable, and Contract Liability

**Example**

An entity enters into a contract to deliver two products for $1,000, where Product A has SSP $600 and Product B has SSP $400. The contract states that payment for both products is due only after Product B is delivered. Product A is delivered in Month 1 and Product B in Month 3. The entity also receives a $100 non-refundable prepayment on a separate contract in Month 1 for services to be delivered in Month 4.

**Output**

| Date | Contract 1 event | Contract 1 balance | Contract 2 event | Contract 2 balance |
| --- | --- | --- | --- | --- |
| Month 1 | Product A delivered (revenue $600). Payment conditional on delivering Product B | Contract asset $600 | $100 prepayment received | Contract liability $100 |
| Month 3 | Product B delivered (revenue $400). Right to $1,000 now unconditional | Contract asset reclassified to receivable $1,000 | No change | Contract liability $100 |
| Month 4 | Payment received | Receivable settled | Services delivered (revenue $100) | Contract liability released |

```text
Month 1
Dr Contract asset                        600
   Cr Revenue                                     600
Dr Cash                                  100
   Cr Contract liability                          100

Month 3
Dr Receivable                          1,000
   Cr Contract asset                              600
   Cr Revenue                                     400

Month 4
Dr Contract liability                    100
   Cr Revenue                                     100
```

#### Roll-Forward of Contract Balances

An entity can reconcile contract balances using a roll-forward:

$$\text{Closing contract liability} = \text{Opening} + \text{Cash received or amounts billed in advance} - \text{Revenue recognized from the balance} \pm \text{Other}$$

The roll-forward connects to the disclosure requirement to explain the significant changes in the balances and to report revenue recognized in the period that was included in the opening contract liability.

### Disclosures

#### Objective

The disclosure objective is to enable users of financial statements to understand the **nature, amount, timing, and uncertainty** of revenue and cash flows arising from contracts with customers (IFRS 15.110; ASC 606-10-50-1). The entity considers the level of detail needed and how much emphasis to place on each requirement, and it neither obscures useful information by aggregating nor includes immaterial detail.

#### Required Disclosure Areas

| Area | Content | IFRS 15 | ASC 606 |
| --- | --- | --- | --- |
| **Revenue and impairment** | Revenue from contracts with customers separately from other revenue, and impairment losses on receivables and contract assets | 113 | 50-4 |
| **Disaggregation of revenue** | Categories that depict how economic factors affect the nature, amount, timing, and uncertainty of revenue (for example, type of good or service, geography, market, contract type, contract duration, timing of transfer, sales channel), and the relationship to segment disclosures | 114–115, B87–B89 | 50-5 to 50-7 |
| **Contract balances** | Opening and closing balances of receivables, contract assets, and contract liabilities (if not otherwise presented), revenue recognized from the opening contract liability, revenue from POs satisfied in prior periods, and an explanation of significant changes | 116–118 | 50-8 to 50-10 |
| **Performance obligations** | When POs are typically satisfied, significant payment terms, nature of goods or services, obligations for returns, refunds, and warranties, and principal versus agent arrangements | 119 | 50-12 |
| **Remaining performance obligations** | Aggregate transaction price allocated to unsatisfied (or partially unsatisfied) POs and when it is expected to be recognized | 120–122 | 50-13 to 50-15 |
| **Significant judgments** | Judgments in determining timing of satisfaction of POs, transaction price, and allocation | 123–126 | 50-17 to 50-20 |
| **Assets from contract costs** | Closing balances by category, amortization and impairment recognized, and judgments in determining costs to obtain and fulfil and the amortization method | 127–128 | 340-40-50-1 to 50-3 |
| **Practical expedients** | Disclosure of any practical expedients used | 129 | 50-14, 340-40-50-5 |

#### Disaggregation of Revenue

The categories selected should reflect the information used for other communications, such as investor presentations, management reports, and segment information. Common categories:

| Category | Example |
| --- | --- |
| Type of good or service | Products versus services versus licenses |
| Geography | Revenue by country or region |
| Market or customer type | Government versus commercial |
| Contract type | Fixed-price versus time-and-materials |
| Contract duration | Short-term versus long-term |
| Timing of transfer | Point in time versus over time |
| Sales channel | Direct versus through distributors |

#### Contract Balance Disclosures

- **Opening and closing balances** of receivables, contract assets, and contract liabilities.
- **Revenue recognized in the period that was included in the opening contract liability balance**, which connects the deferred revenue roll-forward to reported revenue.
- **Revenue recognized from POs satisfied (or partially satisfied) in previous periods**, such as changes in transaction price estimates (IFRS 15.116(c); ASC 606-10-50-8(b)).
- **Explanation of significant changes**, which may include business combinations, cumulative catch-up adjustments from changes in progress measures or transaction price, impairment of contract assets, a change in the time frame for a right to become unconditional, or a change in the time frame for a PO to be satisfied (IFRS 15.118; ASC 606-10-50-10).
- **Timing of satisfaction relative to payment**: an explanation of how the timing of satisfaction of POs relates to the typical timing of payment and the effect on the balances.

#### Remaining Performance Obligations (Backlog)

The entity discloses the aggregate transaction price allocated to POs unsatisfied (or partially unsatisfied) at the end of the reporting period, and an explanation of when it expects to recognize that amount, either on a quantitative time-band basis or by using qualitative information.

Practical expedients allow the entity to omit this disclosure when (IFRS 15.121; ASC 606-10-50-14, 50-14A):

- The PO is part of a contract with an **original expected duration of one year or less** (ASC: IFRS also available).
- Revenue is recognized using the **right-to-invoice** practical expedient.
- Variable consideration is allocated entirely to a wholly unsatisfied PO or to a wholly unsatisfied distinct service in a series, and the allocation meets the allocation objective.
- Consideration is a sales-based or usage-based royalty promised in exchange for a license of IP.

The entity discloses which expedients it applies, and the nature of the information excluded.

#### Significant Judgments and Estimates

| Area | Typical judgments to disclose |
| --- | --- |
| Timing of satisfaction | Methods used to recognize revenue over time, why the method faithfully depicts transfer, and the significant judgments for point-in-time recognition |
| Transaction price | Methods, inputs, and assumptions for estimating variable consideration, assessing the constraint, measuring significant financing components, and noncash consideration |
| Allocation | Methods, inputs, and assumptions used to estimate standalone selling prices, and allocation of discounts and variable consideration |
| Contract costs | Judgments in determining capitalized amounts and amortization periods |
| Principal versus agent | Basis for gross or net conclusions |

#### Contract Cost Asset Disclosures

- **Closing balances** of assets recognized from costs to obtain or fulfil, by main category (for example, costs to obtain contracts, pre-contract costs, set-up costs).
- **Amortization and impairment losses** recognized in the period.
- **Judgments** used in determining the amount of costs capitalized and the method used to determine amortization for each reporting period.

#### Interim Reporting

An entity discloses information about revenue (including disaggregation) in interim financial statements, with additional disclosures in IAS 34.16A(l) for IFRS, and in ASC 270 for US GAAP, subject to the interim context.

### Worked Example: Disclosure Tables

**Example**

An entity reports the following for the year (amounts in thousands):

| Item | Opening | Closing |
| --- | --- | --- |
| Receivables | 1,200 | 1,500 |
| Contract assets | 300 | 450 |
| Contract liabilities | 800 | 950 |

During the year, the entity recognized revenue of 640 that was included in the opening contract liability balance. Revenue disaggregated by timing was 6,000 over time and 2,000 at a point in time. Remaining POs are 4,200, expected to be recognized 2,100 in the next year, 1,500 in the following year, and 600 thereafter.

**Output**

A compliant disclosure would present:

- A contract balances table with opening and closing receivables, contract assets, and contract liabilities.
- A statement that 640 of revenue recognized in the year was included in the opening contract liability, leaving 160 of the opening balance to be recognized in later periods or released otherwise.
- Disaggregation: over time 6,000 (75.0% of 8,000 total) and point in time 2,000 (25.0%).
- RPO of 4,200 with a time band split.

Verification: of the 800 opening contract liability, $800 - 640 = 160$ remains (not yet recognized). New additions of $950 - 160 = 790$ increased the closing balance if no other adjustments occurred. [Inference] The actual composition depends on the entity's billing and other adjustments, and the entity would explain significant changes.

### Interactions Among Contract Costs, Balances, and Disclosures

| Interaction | Consideration |
| --- | --- |
| Contract costs and revenue pattern | Amortization follows the pattern of transfer, so a change in the revenue pattern (for example, a change in progress measurement) changes the amortization |
| Contract costs and the leases, inventory, and PP&E standards | Costs in scope of other standards are excluded from the contract-cost guidance |
| Contract balances and over-time recognition | Progress ahead of billing creates contract assets, and billing ahead of progress creates contract liabilities |
| Contract balances and credit losses | Contract assets and receivables are subject to ECL or CECL, so impairment changes the carrying value |
| Contract balances and significant financing | Long deferral or advance payments can add interest accretion to contract balances |
| Contract balances and loyalty, warranties, and options | Deferred amounts for material rights and service-type warranties are contract liabilities |
| Disclosure and remaining POs | RPO disclosures interact with variable consideration, contract modifications, and renewals |
| Disclosure and non-GAAP measures | Metrics such as backlog, bookings, annual recurring revenue, and billings sit outside the financial statements and are subject to non-GAAP or alternative performance measure rules |
| Contract costs and tax | Capitalized contract costs create deductible temporary differences when tax deduction timing differs from book amortization |

### IFRS 15 versus ASC 606 / ASC 340-40

| Area | IFRS 15 | ASC 606 / ASC 340-40 |
| --- | --- | --- |
| Contract cost capitalization | IFRS 15.91–98 | ASC 340-40-25 (substantially converged) |
| Short amortization period expedient | Present | Present |
| Impairment of contract cost assets | Recognized when carrying amount exceeds remaining consideration less costs | Same measurement |
| Reversal of impairment | Permitted (up to the amount that would have been recognized net of amortization) | Not permitted |
| Presentation of contract balances | Contract-level net presentation | Contract-level net presentation |
| Disclosure for non-public entities | Same required disclosures | Certain disclosures are reduced for nonpublic entities (for example, disaggregation, RPO, and some contract balance explanations) |
| Interim disclosures | IAS 34.16A(l) | ASC 270 |
| Cost-related policy elections | Fewer | Shipping and handling, sales taxes, immaterial promised goods, and others |
| Location of cost guidance | Within IFRS 15 | In ASC 340-40, separate from ASC 606 |

The frameworks are substantially converged, and the main differences are impairment reversal, reduced disclosures for nonpublic entities under US GAAP, policy elections, and codification structure. Confirm the current text and local guidance.

### Forensic Accounting Perspective

Contract costs, contract balances, and disclosures give management levers to shift expense between periods, smooth revenue, and obscure the quality of earnings. Capitalization moves costs from the income statement to the balance sheet. Contract-balance classification affects working capital metrics. Disclosures can understate risk.

#### Manipulation Schemes

**Contract costs**

- **Over-capitalization of costs to obtain a contract**, such as capitalizing non-incremental selling costs, fixed salaries, or marketing costs.
- **Over-capitalization of fulfilment costs**, for example capitalizing general overheads, rework, inefficiencies, or costs of past performance as "set-up costs."
- **Extending the amortization period** beyond the supportable customer relationship (for example, assuming renewals that history does not support) to reduce annual expense.
- **Failing to test for impairment**, or using optimistic remaining-consideration estimates, to avoid write-downs.
- **Reclassifying costs** between cost of revenue, selling expense, and capitalized assets to flatter margins or operating income.
- **Cost deferral on loss-making contracts**, hiding loss indicators in the capitalized asset.

**Contract balances**

- **Understating contract liabilities** by recognizing deferred revenue early, or releasing contract liabilities without performance.
- **Overstating contract assets or unbilled receivables** by recognizing revenue ahead of performance or billing rights.
- **Misclassifying contract assets as receivables** (or the reverse) to improve perceived collectability or working capital ratios.
- **Netting across contracts** to hide large contract liabilities or contract assets.
- **Billing and prepayment timing manipulation** to shift cash flows into or out of a period (for example, accelerating invoicing to inflate operating cash flow).
- **Failure to impair contract assets** under ECL or CECL.

**Disclosures**

- **Aggregating disaggregation categories** so that high-risk or declining streams are not visible.
- **Omitting or minimizing explanation of significant changes** in contract balances, especially large catch-up adjustments.
- **Using unaudited operating metrics** (backlog, bookings, billings, annual recurring revenue, remaining performance obligations) that diverge from reported measures and are not reconciled.
- **Selective use of RPO expedients** to withhold backlog information.
- **Boilerplate judgments disclosure** that does not describe the actual estimates used.

Enforcement actions by securities regulators have addressed improper capitalization of costs, aggressive deferral of expenses, and misleading disclosure of key metrics. Verify any specific matter against primary releases before relying on it.

#### Worked Forensic Example: Aggressive Commission Capitalization

**Example**

A software company pays $12,000,000 in sales commissions in a year and capitalizes all of it, amortizing over 7 years based on an assumption that customers renew on average for 6 years beyond a 1-year initial term. Historical data show actual customer lifetimes of about 3 years, and the renewal commission is 10% of the initial commission, which is not commensurate.

Management's amortization:

$$\frac{12{,}000{,}000}{7} \approx \$1{,}714{,}286 \text{ per year}$$

Supportable amortization over a 3-year period of benefit:

$$\frac{12{,}000{,}000}{3} = \$4{,}000{,}000 \text{ per year}$$

**Output**

Year 1 expense is understated by $4{,}000{,}000 - 1{,}714{,}286 = \$2{,}285{,}714$, and pre-tax income is overstated by the same amount. The capitalized asset is overstated at the end of the year by the same amount, and future years would carry the effect through a larger asset balance that requires impairment later. Red flags include the contract cost asset growing faster than revenue and an amortization period that exceeds supported customer retention.

#### Worked Forensic Example: Contract Asset Build-Up

**Example**

A construction contractor reports revenue of $80,000,000, up 25%, with contract assets rising from $10,000,000 to $26,000,000 while billings and cash collections are flat. Management attributes the increase to "timing of milestones."

- Growth in contract assets: $\frac{26{,}000{,}000 - 10{,}000{,}000}{10{,}000{,}000} = 160\%$
- Increase in contract assets as a share of revenue growth: revenue increased by $16,000,000, which equals the increase in contract assets.

**Output**

Every dollar of revenue growth sits in unbilled contract assets, with no matching increase in billings or cash. This pattern is consistent with premature or aggressive progress measurement, unsupported change orders or claims in the transaction price, or understated estimates of cost to complete. It is an indicator, and it is not proof of manipulation. A forensic reviewer would test cost-to-complete estimates, unapproved change orders, and subsequent billing and collection.

#### Red Flags and Analytical Procedures

| Indicator | Why it matters |
| --- | --- |
| Contract cost assets growing faster than revenue or commissions paid | Over-capitalization |
| Amortization period longer than historical customer life | Understated expense |
| Capitalized set-up costs with no corresponding distinct service or resource | Capitalizing costs of past performance or general costs |
| Contract cost assets with no impairment on loss-making or weakening contracts | Failure to test for impairment |
| Contract assets or unbilled receivables rising faster than revenue and cash | Premature revenue |
| Days sales outstanding or unbilled days rising | Aggressive recognition |
| Contract liabilities (deferred revenue) falling while billings or bookings are reported as growing | Early release of deferred revenue |
| Operating cash flow weaker than earnings | Accrual-driven earnings |
| Large revenue recognized from opening deferred revenue with no billing growth | Pulling forward deferred revenue |
| RPO or backlog that does not reconcile to contract data | Overstated or unreliable backlog |
| Disaggregation categories that change or merge between periods | Obscuring trends |
| Frequent cumulative catch-up adjustments near period-end | Estimate management |
| Reclassification between receivables and contract assets | Presentation manipulation |
| Large unexplained changes in selling expense ratios after adopting capitalization | Shifting costs to the balance sheet |

A useful analytical measure is the share of earnings that is not backed by cash. One variant is the **total accruals to total assets** ratio from the Beneish M-Score model:

$$TATA = \frac{\Delta \text{Current assets} - \Delta \text{Cash} - \Delta \text{Current liabilities} + \Delta \text{Current debt} - \text{Depreciation and amortization}}{\text{Total assets}}$$

A higher value is a screening indicator of accrual-based earnings, and it is not proof of manipulation.

#### Audit and Investigation Procedures

1. **Capitalization testing.** Select capitalized commissions and set-up costs, and confirm they were incremental or directly related to a contract, expected to be recovered, and not within the scope of other standards.
2. **Amortization period support.** Compare the amortization period with historical customer retention, renewal rates, technology life, and the commensurate-commission analysis.
3. **Impairment testing.** Recompute the recoverable amount using remaining consideration and remaining costs, and test assumptions against forecasts and recent outcomes.
4. **Contract-level balance analysis.** Roll forward receivables, contract assets, and contract liabilities by contract, and test the unconditional-right classification.
5. **Cutoff and billing testing.** Test invoices and cash receipts around period-end, and review conditions that make a right conditional (retentions, milestones, acceptance).
6. **Unbilled and unapproved items.** Review support for unbilled amounts, unapproved change orders, and claims, including customer acknowledgment.
7. **Deferred revenue roll-forward.** Reconcile opening balance, billings, revenue recognized, and closing balance, and test revenue released from the opening balance against performance evidence.
8. **Backlog and RPO reconciliation.** Tie RPO to contract-level data, test expedient use, and confirm time bands.
9. **Disclosure review.** Compare disaggregation categories with management reports and segment data, evaluate judgments disclosures for specificity, and check the reconciliation of non-GAAP metrics.
10. **Communications review.** Search for language such as "capitalize," "defer the cost," "extend the life," "unbilled," "pull from deferred," and "backlog target."

#### Data Analytics Illustration

The following Python sketch recomputes commission amortization under management's period and an independent period, and flags variances. Behavior depends on the data structure and should be adapted to the engagement's data.

```python
import pandas as pd

def commission_amortization_screen(df: pd.DataFrame, tolerance: float = 0.05) -> pd.DataFrame:
    """
    Expected columns:
      cohort, capitalized_amount, mgmt_life_years, indep_life_years,
      years_elapsed, reported_cum_amortization
    """
    df = df.copy()
    df["mgmt_cum_amort"] = (
        df["capitalized_amount"] * (df["years_elapsed"] / df["mgmt_life_years"]).clip(upper=1.0)
    )
    df["indep_cum_amort"] = (
        df["capitalized_amount"] * (df["years_elapsed"] / df["indep_life_years"]).clip(upper=1.0)
    )
    df["variance"] = df["indep_cum_amort"] - df["reported_cum_amortization"]
    df["variance_pct_of_cost"] = df["variance"] / df["capitalized_amount"]
    df["flag"] = df["variance_pct_of_cost"].abs() > tolerance
    df["asset_overstatement"] = df["variance"].where(df["flag"], 0)
    return df

data = pd.DataFrame({
    "cohort": ["Year 1"],
    "capitalized_amount": [12_000_000],
    "mgmt_life_years": [7],
    "indep_life_years": [3],
    "years_elapsed": [1],
    "reported_cum_amortization": [1_714_286],
})

print(commission_amortization_screen(data)[
    ["cohort", "mgmt_cum_amort", "indep_cum_amort", "variance", "flag"]
])
```

**Output** (illustrative): the cohort shows an independent cumulative amortization of $4,000,000 against a reported $1,714,286, a variance of $2,285,714 (about 19.0% of the capitalized cost), which exceeds the 5% tolerance and is flagged. The conclusion depends on evidence for the customer relationship period.

### Practical Expedients and Policy Elections

- **Incremental costs of obtaining a contract** may be expensed when the amortization period is **one year or less**.
- **Significant financing component expedient** when the period between transfer and payment is **one year or less**.
- **Right-to-invoice expedient** for output-method recognition, which also supports the RPO disclosure expedient.
- **RPO disclosure expedients** for contracts of one year or less, right-to-invoice revenue, certain variable consideration allocations, and sales-based or usage-based royalties on licenses.
- **Portfolio approach** for similar contracts or costs, where the effect is not materially different from applying the guidance to individual contracts.
- **US GAAP elections** for shipping and handling after control transfer, sales taxes, and immaterial promised goods or services, with reduced disclosures available to some nonpublic entities.
- **Disclosure of expedients used** is required, so entities state which expedients they apply.

### Documentation Checklist

| Element | Evidence to retain |
| --- | --- |
| Cost classification | Analysis of obtain versus fulfil, and whether each cost is incremental, directly related, or governed by another standard |
| Commission plans | Plan documents, payment triggers, clawbacks, and renewal commission terms |
| Amortization period | Retention data, renewal rates, technology and product life, and the commensurate analysis |
| Impairment testing | Remaining consideration, remaining cost forecasts, and the assumptions used |
| Contract balance classification | Contract-level analysis of conditional versus unconditional rights |
| Roll-forwards | Reconciliations of contract assets, contract liabilities, and receivables to the ledger and subledger |
| Disaggregation | Rationale for categories and reconciliation to segment and management reporting |
| RPO | Contract-level data, expedients used, and time-band assumptions |
| Judgments | Support for estimates and methods disclosed |

### Common Errors

- Capitalizing costs that are not incremental (for example, fixed salaries, bid costs, or bonuses tied to company-wide results).
- Applying contract cost capitalization to costs already governed by the inventory, PP&E, or intangibles standards.
- Using an amortization period that is unsupported by customer retention or the relationship the cost relates to.
- Not applying the one-year practical expedient consistently, or applying it without disclosure.
- Failing to test contract cost assets for impairment, or overlooking the sequence (other assets first).
- Misclassifying conditional rights as receivables, or unconditional rights as contract assets.
- Netting contract assets and liabilities across different contracts.
- Omitting the revenue recognized from the opening contract liability.
- Disaggregating revenue in ways that do not match management reporting or hide trends.
- Failing to disclose the expedients used, or the significant judgments and estimates.
- Ignoring credit loss allowances on contract assets.

**Conclusion**

Contract costs, contract balances, and disclosures translate the revenue model into balance sheet assets and liabilities and explanatory information. Incremental costs to obtain and direct costs to fulfil are capitalized only when specific criteria are met, amortized in line with the transfer pattern, and tested for impairment. Contract balances are classified by whether the right to consideration is unconditional (receivable), conditional (contract asset), or whether performance is owed (contract liability), and are presented net at the contract level. Disclosures expose disaggregation, balances, performance obligations, backlog, and the judgments behind estimates. From a forensic standpoint, risk concentrates in over-capitalization and long amortization periods, contract asset build-up and early release of deferred revenue, and selective or unreconciled disclosures. Effective review combines cost-level testing, contract-level roll-forwards, independent recomputation of amortization and impairment, analytical comparison of balances with revenue and cash, and a critical reading of disclosures against internal management information.

**Related Topics**

- Identifying performance obligations and distinct goods or services
- Allocation of transaction price and standalone selling prices
- Variable consideration and the constraint
- Significant financing components
- Over time versus point in time recognition
- Principal versus agent assessment
- Licensing, warranties, options, and loyalty programs
- Bill-and-hold, consignment, and repurchase arrangements
- Expected credit losses on receivables and contract assets
- Segment reporting and disaggregation of revenue
- Non-GAAP measures and key performance indicators such as backlog and ARR
- Earnings quality models and accrual-based indicators
- SEC enforcement patterns in revenue recognition fraud