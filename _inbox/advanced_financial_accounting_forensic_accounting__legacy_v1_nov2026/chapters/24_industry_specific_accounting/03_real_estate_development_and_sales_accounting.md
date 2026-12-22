## Real Estate Development and Sales Accounting


### Scope and Purpose

This reference covers the accounting for acquiring land, entitling it, developing infrastructure, constructing improvements, marketing, and selling real estate (residential, commercial, mixed-use, and master-planned). It addresses US GAAP and IFRS, and closes with the forensic accounting view: how misstatement and fraud arise in this industry and how they are detected.

**Key Points**

- Real estate developers have long production cycles, large capitalized cost pools, and heavy management judgment. These are the same characteristics that create forensic risk.
- Two judgments drive most outcomes: (1) when revenue is recognized (over time or at a point in time), and (2) which costs are capitalized and how they are allocated to units sold.
- Paragraph-level citations, local-GAAP adaptations, and regulator-specific relief differ by jurisdiction and standard version. Treatment also depends on contract terms and local property law. Verify against current authoritative text before relying on any conclusion.

### Business Models and Classification

| Model | Intent | US GAAP framework | IFRS framework |
| --- | --- | --- | --- |
| Develop-for-sale (homebuilder, condominium, lot developer) | Sell units in the ordinary course | ASC 970 (costs), ASC 606 (revenue), ASC 360-10 (impairment) | IAS 2 (inventory), IFRS 15 |
| Develop-to-hold (rental, income property) | Earn rent or appreciation | ASC 360 property (cost model), ASC 842 lessor accounting | IAS 40 (cost or fair value model) or IAS 16, IFRS 16 lessor |
| Land development and lot sales | Sell improved lots to builders or consumers | ASC 970, ASC 606, ASC 976 (retail land) | IAS 2, IFRS 15 |
| Fee development or construction management | Perform services for a customer-owner | ASC 606 (plus legacy ASC 605-35 loss-provision concepts where applicable) | IFRS 15, IAS 37 (onerous contracts) |
| Timeshare or vacation ownership | Sell interval interests | ASC 978 | IFRS 15, IAS 2 |
| Mixed-use or phased master plan | Combination | Separate by phase or component | Separate by phase or component |

Intent at each reporting date drives classification. Under IFRS, property intended for sale in the ordinary course is IAS 2 inventory. Property held to earn rentals or capital appreciation, including property under construction for that future use, is IAS 40. A change in use, evidenced for example by the start of an operating lease to another party, triggers a transfer. Under IAS 40.57, an inventory-to-investment-property transfer is measured at fair value, with the difference recognized in profit or loss. US GAAP has no fair value model for investment property, so transfers occur at carrying amount.

### Governing Standards

| Topic | US GAAP | IFRS |
| --- | --- | --- |
| Customer revenue | ASC 606 (five-step model), ASC 340-40 (contract costs) | IFRS 15 |
| Project cost capitalization | ASC 970-340 (preacquisition, indirect, amenity, abandonment costs) | IAS 2 (cost; abnormal waste excluded), IAS 16 |
| Cost allocation | ASC 970 (specific identification, relative sales value, area methods) | IAS 2 (cost formulas and allocation) |
| Interest | ASC 835-20 (capitalization of interest) | IAS 23 (borrowing costs) |
| Valuation | ASC 360-10 (impairment and disposal) | IAS 2 net realizable value; IAS 36 for owned property |
| Gains on non-ordinary sales | ASC 610-20 | IFRS 15 control principles, IAS 16 / IAS 40 derecognition |
| Legacy profit recognition | ASC 360-20 (largely superseded by ASC 606 and ASC 610-20) | IAS 11, IAS 18, IFRIC 15 (superseded or withdrawn by IFRS 15) |
| Warranties and guarantees | ASC 460, ASC 450, ASC 606-10-55-30 to 55-35 | IAS 37, IFRS 15 |
| Joint ventures and VIEs | ASC 323, ASC 810 | IFRS 10, IFRS 11, IAS 28, IFRS 12 |
| Leases (ground leases, sale-leasebacks) | ASC 842 (including 842-40) | IFRS 16 |

### Development Lifecycle and Accounting Touchpoints

```mermaid
flowchart LR
    A["Site selection and due diligence"] --> B["Land acquisition or option"]
    B --> C["Entitlements and permits"]
    C --> D["Horizontal infrastructure"]
    D --> E["Vertical construction"]
    E --> F["Presales and marketing"]
    F --> G["Closing or handover"]
    G --> H["Warranty and defect period"]
    A -.-> A1["Preacquisition costs: capitalize only if acquisition is probable"]
    B -.-> B1["Land cost, closing costs, option payments"]
    C -.-> C1["Entitlement costs and carrying costs capitalized"]
    D -.-> D1["Infrastructure and common improvements form cost pools"]
    E -.-> E1["Direct and indirect costs, capitalized interest"]
    F -.-> F1["Deposits as contract liabilities, selling costs"]
    G -.-> G1["Revenue, cost of sales, contract cost amortization"]
    H -.-> H1["Warranty and construction defect provisions"]
```

### Land Acquisition and Preacquisition Costs

#### Land Cost Components

- Purchase price, brokerage fees, legal fees, title insurance, survey costs, transfer taxes, and stamp duties.
- Assumed liabilities, such as special assessments or deferred taxes that run with the land, are included in the cost of the land.
- Environmental remediation required to prepare the land for its intended use is generally capitalized. Remediation of contamination caused by the entity's own operations is evaluated as a liability under ASC 410-30 or IAS 37. Treatment depends on the facts.
- Seller financing at below-market rates requires imputed interest. The land is recorded at the present value of the payments (ASC 835-30), and the discount is accreted to interest cost.
- Land acquired through a landowner joint development or revenue-share arrangement (the owner contributes land in exchange for units or a share of proceeds) is measured at the fair value of the land or of the consideration given, depending on the structure. The landowner's entitlement is a liability or consideration, not a free asset.

#### Options and Preacquisition Costs

Preacquisition costs, such as feasibility studies, architectural plans, zoning applications, and option payments, are capitalized only if all three conditions hold:

1. They relate to a specific property.
2. They are reasonably expected to be recovered through sale or operation.
3. Acquisition of the property is probable.

If acquisition later becomes improbable, the capitalized costs are expensed unless they are recoverable through another property or in a sale. Non-refundable option deposits are capitalized only while exercise remains probable. Land option contracts can also be variable interests under ASC 810 (see the joint ventures section).

### Capitalization of Project Costs

#### Costs That Are Capitalized

- Land and land improvements: grading, utilities, roads, drainage, and entitlements.
- Direct construction costs: materials, subcontractor charges, direct labor, and permits.
- Indirect project costs that clearly relate to the project: construction supervision, project accounting, architectural and engineering fees, insurance, and security during development.
- Real estate taxes and insurance during active development.
- Capitalized interest on qualifying expenditures.
- Selling costs that meet specific criteria: tangible assets used throughout the selling period (model units, sales offices) and services performed to obtain regulatory approval of sales, provided recovery is reasonably expected.

#### Costs That Are Expensed

- General and administrative costs not clearly related to a specific project.
- Advertising and promotional costs, which are expensed as incurred or when the advertising first takes place under ASC 720-35.
- Abnormal waste of materials, labor, or other resources (IAS 2.16). Under US GAAP, wasted costs are not capitalized because they do not add value.
- Carrying costs (taxes, insurance, interest) after the project is substantially completed and held available for occupancy. Practice generally treats this point as no later than about one year after major construction activity ceases [version and policy details may vary].
- Costs of abandoned projects, unless allocable to other phases.

#### Incidental Operations and Amenities

- Income from incidental operations during development (for example, interim rent) reduces capitalized project costs to the extent it exceeds incremental costs of the operation.
- Amenity costs (clubhouses, parks, pools) are capitalized as common costs when they will be transferred to buyers or an association, or operated by the developer for the benefit of unit owners. Operating losses on amenities after sellout are generally expensed.

#### Capitalization Period

Capitalization begins when activities necessary to ready the asset for intended use are underway, expenditures are being made, and borrowing costs are being incurred. It is suspended during extended interruptions in development, other than brief or externally imposed delays, and it ends when the asset is substantially complete.

### Capitalized Interest and Borrowing Costs

#### US GAAP: ASC 835-20

Interest is capitalized on qualifying assets, such as real estate projects being developed for sale or lease. The amount capitalized is the lesser of avoidable interest and actual interest cost.

Weighted-average accumulated expenditures:

$$WAAE=\sum_{i=1}^{n}E_i\times\frac{m_i}{12}$$

where $E_i$ is each expenditure and $m_i$ is the number of months it is outstanding in the period.

Avoidable interest:

$$AI=r_s\times\min(WAAE,\,D_s)+r_g\times\max(WAAE-D_s,\,0)$$

where $r_s$ is the specific borrowing rate, $D_s$ is the specific borrowing balance, and $r_g$ is the weighted-average rate on the entity's other outstanding borrowings.

#### IFRS: IAS 23

Borrowing costs directly attributable to a qualifying asset (one that takes a substantial period to get ready for intended use or sale) are capitalized. For specific borrowings, actual borrowing costs are capitalized, less investment income earned on temporary investment of the proceeds. For general borrowings, a capitalization rate is applied to expenditures on the asset. A 2019 IFRS Interpretations Committee agenda decision on over-time transfer of constructed goods concluded that where revenue on a unit is recognized over time, the related inventory work-in-progress is generally not a qualifying asset, so borrowing costs on it are not capitalized. Jurisdictional transition relief has varied.

**Example**

A developer starts a project on January 1 with a calendar-year reporting period. Expenditures are $3,000,000 on January 1, $2,000,000 on April 1, $4,000,000 on July 1, and $3,000,000 on October 1. A construction loan of $5,000,000 at 6\% was drawn on January 1. Other borrowings average $20,000,000 at 8%.

| Expenditure date | Amount | Months outstanding | Weighted amount |
| --- | --- | --- | --- |
| January 1 | $3,000,000 | 12 | $3,000,000 |
| April 1 | $2,000,000 | 9 | $1,500,000 |
| July 1 | $4,000,000 | 6 | $2,000,000 |
| October 1 | $3,000,000 | 3 | $750,000 |
| **WAAE** |  |  | **$7,250,000** |

- Specific-loan portion: $5,000,000 × 6\% = $300,000
- Excess expenditures: ($7,250,000 − $5,000,000) × 8% = $180,000
- Avoidable interest: $480,000
- Actual interest: $300,000 + ($20,000,000 × 8% = $1,600,000) = $1,900,000
- Interest capitalized: the lesser of the two, $480,000

Journal entry:

| Account | Debit | Credit |
| --- | --- | --- |
| Real estate under development | $480,000 |  |
| Interest expense |  | $480,000 |

```python
expenditures = [(3_000_000, 12), (2_000_000, 9), (4_000_000, 6), (3_000_000, 3)]  # (amount, months outstanding)
waae = sum(amount * months / 12 for amount, months in expenditures)
specific_debt, specific_rate, general_rate = 5_000_000, 0.06, 0.08
avoidable = specific_rate * min(waae, specific_debt) + general_rate * max(waae - specific_debt, 0)
actual_interest = 5_000_000 * 0.06 + 20_000_000 * 0.08
capitalized = min(avoidable, actual_interest)
print(waae, avoidable, capitalized)
```

**Output**

```plaintext
7250000.0 480000.0 480000.0
```

(Floating-point display may vary slightly by environment.)

### Cost Allocation to Units and Phases

Common costs (land, infrastructure, amenities) must be allocated to saleable units so that cost of sales matches revenue.

| Method | When appropriate | Weakness |
| --- | --- | --- |
| Specific identification | Distinguishable units with traceable costs (custom homes, individual condo units) | Susceptible to cherry-picking which units absorb high-cost items |
| Relative sales value | Units with different prices or characteristics; the most common method for common costs | Depends on sales price forecasts, which management controls |
| Area or frontage | Units of comparable value (similar lots) | Misallocates cost if value per unit differs |

Relative sales value allocation:

$$AC_j=TC\times\frac{SV_j}{\sum_{k}SV_k}$$

where $TC$ is total common cost and $SV_j$ is the estimated total sales value of component $j$.

**Example**

Common land and infrastructure cost is $12,000,000.

| Phase | Lots | Price per lot | Sales value | Share | Allocated cost | Cost per lot |
| --- | --- | --- | --- | --- | --- | --- |
| A | 40 | $150,000 | $6,000,000 | 20% | $2,400,000 | $60,000 |
| B | 60 | $200,000 | $12,000,000 | 40% | $4,800,000 | $80,000 |
| C | 50 | $240,000 | $12,000,000 | 40% | $4,800,000 | $96,000 |

Selling 10 lots in Phase A relieves $600,000 from inventory to cost of sales. Estimated sales values and remaining costs should be reassessed when pricing, mix, or budgets change. If improvements remain to be completed when units are sold, the estimated cost to complete is accrued and charged to cost of sales as the units are sold.

### Revenue Recognition on Sales

#### Applying the Five-Step Model

The ASC 606 and IFRS 15 five-step model requires the entity to (1) identify the contract, (2) identify performance obligations, (3) determine the transaction price, (4) allocate the price, and (5) recognize revenue when or as each performance obligation is satisfied.

**Step 1, contract.** A sale and purchase agreement is a contract when it is approved, rights and payment terms are identifiable, it has commercial substance, and collection is probable. The buyer's deposit and financing evidence support commitment and collectibility. Statutory cooling-off or rescission periods (for example, under US federal ILSA a seven-day revocation right for covered lot sales; local rules vary) affect when an enforceable contract exists. Contracts with the same customer entered at or near the same time may need to be combined (for example, a lot sale and a linked construction contract).

**Step 2, performance obligations.** The unit (land, construction, and integrated common infrastructure) is usually a single performance obligation because the developer provides an integrated service. Separate performance obligations may exist for distinct promises such as service-type warranties, furniture packages, club memberships, or property management services.

**Step 3, transaction price.** Consider:

- Incentives such as upgrades, closing-cost credits, and mortgage buydowns. Closing-cost credits and buydowns are typically reductions of the transaction price (consideration payable to a customer), not selling expenses.
- Variable consideration such as price escalation, profit-share, and liquidated damages for late delivery.
- A significant financing component when payments are received well before or after transfer. Long presale payment schedules before handover can embed financing, resulting in interest expense and higher revenue. A practical expedient applies when the gap between payment and transfer is one year or less.
- Noncash consideration, for example units or land exchanged in joint development arrangements, measured at fair value.

**Step 4, allocation.** Allocate the price to performance obligations by relative stand-alone selling price.

#### Over-Time or Point-in-Time

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 420" width="820" height="420" role="img" aria-label="Revenue timing decision path (svg_diagram)">
<title>Revenue Timing Decision Path (svg_diagram)</title>
\<style\>
text{fill:currentColor;stroke:none;font-family:sans-serif;font-size:13px}
.t{font-weight:bold;font-size:15px}
rect{fill:none;stroke:currentColor;stroke-width:1.5}
line{stroke:currentColor;stroke-width:1.5}
\</style\>
<text class="t" x="340" y="22" text-anchor="middle">Revenue Timing Decision Path (svg_diagram)</text>
<rect x="180" y="36" width="320" height="40" />
<text x="340" y="61" text-anchor="middle">Contract to sell a real estate unit or lot</text>
<line x1="340" y1="76" x2="340" y2="100" marker-end="url(#ah)" />
<rect x="60" y="100" width="560" height="52" />
<text x="340" y="122" text-anchor="middle">Q1: Does the customer receive and consume the benefit as the entity performs?</text>
<text x="340" y="140" text-anchor="middle">IFRS 15.35(a) | ASC 606-10-25-27(a)</text>
<line x1="340" y1="152" x2="340" y2="188" marker-end="url(#ah)" />
<text x="350" y="174">no</text>
<rect x="60" y="188" width="560" height="52" />
<text x="340" y="210" text-anchor="middle">Q2: Does the work create or enhance an asset the customer controls?</text>
<text x="340" y="228" text-anchor="middle">IFRS 15.35(b) | ASC 606-10-25-27(b)</text>
<line x1="340" y1="240" x2="340" y2="276" marker-end="url(#ah)" />
<text x="350" y="262">no</text>
<rect x="60" y="276" width="560" height="64" />
<text x="340" y="296" text-anchor="middle">Q3: Is there no alternative use to the entity AND an enforceable</text>
<text x="340" y="313" text-anchor="middle">right to payment for work completed to date?</text>
<text x="340" y="330" text-anchor="middle">IFRS 15.35(c) | ASC 606-10-25-27(c)</text>
<line x1="340" y1="340" x2="340" y2="368" marker-end="url(#ah)" />
<text x="350" y="358">no</text>
<rect x="140" y="368" width="400" height="40" />
<text x="340" y="393" text-anchor="middle">Point in time: recognize when control transfers</text>
<rect x="680" y="100" width="130" height="240" />
<text x="745" y="200" text-anchor="middle">Over time:</text>
<text x="745" y="218" text-anchor="middle">recognize revenue</text>
<text x="745" y="236" text-anchor="middle">as work is performed</text>
<text x="745" y="254" text-anchor="middle">(cost-to-cost or</text>
<text x="745" y="272" text-anchor="middle">output method)</text>
<line x1="620" y1="126" x2="680" y2="126" marker-end="url(#ah)" />
<text x="640" y="120">yes</text>
<line x1="620" y1="214" x2="680" y2="214" marker-end="url(#ah)" />
<text x="640" y="208">yes</text>
<line x1="620" y1="308" x2="680" y2="308" marker-end="url(#ah)" />
<text x="640" y="302">yes</text>
</svg>

**Criterion (c) in practice.**

- *Alternative use* is assessed at contract inception. A contractual restriction (the customer can enforce its rights to the specific unit) or a practical limitation (redirecting the unit would cause significant economic loss) removes alternative use (IFRS 15.B6 to B8; ASC 606-10-55-8 to 55-10).
- *Enforceable right to payment* means the entity is entitled, at all times through the contract term, to payment for performance completed to date if the customer terminates for reasons other than the entity's failure to perform. The amount must at least cover costs plus a reasonable margin, or a reasonable proportion of the expected margin (IFRS 15.B9 to B13; ASC 606-10-55-11 to 55-15).
- The conclusion depends on local property and contract law, including the buyer's default remedies and whether the developer can keep a deposit, retain the unit, and sue for damages. Many US single-family homebuilders conclude point in time because a defaulting buyer typically forfeits only the deposit. Many condominium developers in jurisdictions with strongly enforceable presale contracts conclude over time [practice varies; legal analysis is required].

#### Measuring Progress (Over Time)

Methods are input methods (cost-to-cost, labor hours) or output methods (surveys of performance, appraisals of milestones achieved, units completed). Cost-to-cost progress:

$$P_t=\frac{C_t}{EAC_t}\qquad R_t=P_t\times TP\qquad \text{Period revenue}=R_t-R_{t-1}$$

where $C_t$ is cumulative cost incurred, $EAC_t$ is estimated total cost at completion, and $TP$ is the transaction price.

Adjustments are required so that the measure depicts the transfer of control: costs that do not reflect progress (wasted costs) are excluded, and uninstalled materials may require adjustment (ASC 606-10-55-21; IFRS 15.B19). Whether land and capitalized interest enter the numerator and denominator is a policy judgment. It should be applied consistently, because land acquired up front can distort progress. A change in the measure of progress is accounted for as a change in estimate with a cumulative catch-up (ASC 606-10-25-35).

**Example**

A single sale contract has a transaction price of $10,000,000. The initial estimate of total cost is $7,500,000.

| Year | Cumulative cost | EAC | Progress | Cumulative revenue | Period revenue | Period cost | Period gross profit |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | $1,500,000 | $7,500,000 | 20.0% | $2,000,000 | $2,000,000 | $1,500,000 | $500,000 |
| 2 | $5,400,000 | $8,000,000 | 67.5% | $6,750,000 | $4,750,000 | $3,900,000 | $850,000 |
| 3 | $8,000,000 | $8,000,000 | 100.0% | $10,000,000 | $3,250,000 | $2,600,000 | $650,000 |

Total gross profit is $2,000,000 ($10,000,000 − $8,000,000). The Year 2 cost revision is reflected through the cumulative catch-up, which reduces the margin earned on the portion already completed.

**Units signed after construction starts.** If a unit is contracted at $400,000 when the project is 60\% complete and the criteria are met, revenue of $240,000 is recognized at signing (the catch-up for work already performed), with cost of sales recognized on a consistent basis.

#### Contract Balances

- Revenue recognized in excess of amounts billed or received is a contract asset (or a receivable if the right to payment is unconditional). With cumulative revenue of $6,750,000 and cash received of $5,000,000, the net contract asset is $1,750,000.
- Cash received before performance is a contract liability. Customer deposits for presold units are contract liabilities until revenue is recognized, and contract assets and liabilities are generally netted at the contract level.
- Deposits held in regulated escrow or trust accounts are restricted cash, and the related obligation remains on the balance sheet.

#### Point-in-Time Recognition

Control indicators include present right to payment, legal title, physical possession, transfer of significant risks and rewards, and customer acceptance (ASC 606-10-25-30; IFRS 15.38). For residential sales these usually coincide with closing: deed or title transfer, receipt of the balance of the price, and handover of keys, often after an occupancy permit. Cut-off matters because a sale that has not closed by period end remains a deposit in contract liabilities.

**Example: Point-in-Time Sale**

A buyer pays a $50,000 deposit into escrow. The unit later closes at $500,000. Allocated cost is $380,000. The sales commission is $15,000, and warranty is estimated at $3,000.

| Event | Entry |
| --- | --- |
| Deposit received | Dr Cash held in escrow (restricted) $50,000; Cr Customer deposits (contract liability) $50,000 |
| Closing, price | Dr Cash $450,000; Dr Customer deposits $50,000; Cr Revenue $500,000 |
| Closing, cost | Dr Cost of sales $380,000; Cr Real estate inventory $380,000 |
| Commission (point-in-time, ≤ 1 year) | Dr Selling expense $15,000; Cr Cash or commissions payable $15,000 |
| Warranty | Dr Cost of sales $3,000; Cr Warranty reserve $3,000 |

#### Contract Costs (ASC 340-40; IFRS 15.91 to 98)

Incremental costs of obtaining a contract (for example, commissions payable only if the sale occurs) are capitalized if the amortization period exceeds one year, with a practical expedient to expense if one year or less. Costs that are incurred whether or not the contract is obtained, such as model units and general marketing, are not incremental. They follow other guidance, as described under project costs.

#### Cancellations and Forfeitures

- Deposit forfeited on termination is recognized as revenue only when the contract is cancelled and the developer has no obligation to refund, subject to local legal and regulatory refund rules.
- For over-time contracts, cancellation requires reversal or derecognition of the contract asset (or refund of the contract liability) and a return of the unit to inventory at the lower of cost and net realizable value or recoverable amount.

#### Land and Lot Sales

Bulk lot sales to builders and sales of improved parcels are generally recognized at the point when control transfers (closing). If the developer must complete roads or utilities after closing, evaluate whether that promise is a separate performance obligation and whether estimated costs to complete should be accrued [Inference: practice varies and depends on whether remaining obligations are significant]. Retail land sales to consumers on installment terms (ASC 976) require careful collectibility and cancellation-experience analysis.

#### Sales With Continuing Involvement

- *Forward or call option on the unit.* The customer has not obtained control. The arrangement is a lease or a financing.
- *Put option or guaranteed buyback.* The outcome depends on the customer's economic incentive to exercise (ASC 606-10-55-66 onward).
- *Guaranteed rental yields.* Evaluate as variable consideration, a separate promise, or a guarantee.
- *Sale-leaseback.* Apply ASC 842-40 or IFRS 16. If control of the asset does not transfer to the buyer-lessor, treat as a financing.

#### Legacy Real Estate Sales Methods

ASC 360-20 historically prescribed profit-recognition methods that remain useful for interpreting older financial statements and for forensic analysis of historical practice. It is superseded by ASC 606 and ASC 610-20 for entities that have adopted them.

| Method | Condition summary |
| --- | --- |
| Full accrual | Sale consummated, adequate buyer initial and continuing investment, seller receivable not subordinated, risks and rewards transferred, no continuing involvement |
| Installment | Recovery of cost assured but collectibility of price uncertain; profit recognized as cash is collected |
| Cost recovery | Profit deferred until cash received exceeds cost |
| Deposit | Used when sale not consummated; payments recorded as deposits |
| Reduced profit | Used when the seller will receive annual payments less than amortization on a typical financing for the property |

#### Sales Outside Ordinary Activities (ASC 610-20)

When a developer sells land or a building not held for sale in the ordinary course, ASC 610-20 applies the ASC 606 control and measurement principles. A full gain or loss is recognized when control transfers, and any retained noncontrolling interest is measured at fair value.

### Inventory Valuation and Impairment

#### US GAAP

- *Held-for-sale* real estate meeting the held-for-sale criteria is measured at the lower of carrying amount or fair value less costs to sell, and is not depreciated.
- *Real estate under development or held and used* (including community-level for-sale projects until held-for-sale criteria are met [practice varies]) follows a two-step test: if carrying amount exceeds undiscounted future net cash flows, the asset is written down to fair value (ASC 360-10). Reversals are not permitted.

#### IFRS (IAS 2)

Inventory is measured at the lower of cost and net realizable value:

$$NRV=\text{Estimated selling price}-\text{costs to complete}-\text{costs necessary to make the sale}$$

Write-downs are reversed when conditions improve, up to the original cost (IAS 2.33). Owned property classified as PPE or investment property cost model is tested under IAS 36.

**Example**

A project has a carrying amount of $25,000,000. Undiscounted net cash flows (after costs to complete and sell) are $24,000,000. Fair value, based on a discounted cash flow measurement with unobservable inputs, is $20,500,000.

| Framework | Test | Result |
| --- | --- | --- |
| US GAAP (held and used) | $24,000,000 < $25,000,000, so not recoverable; write down to fair value | Impairment $4,500,000 |
| IFRS (IAS 2) | NRV ≈ $24,000,000 vs cost $25,000,000 | Write-down $1,000,000 |

Entry under US GAAP: Dr Impairment loss (cost of sales) $4,500,000; Cr Real estate inventory $4,500,000.

The two frameworks reach different results because they use different measurement bases (fair value versus NRV) and different triggers.

**Impairment indicators:** declining prices or absorption, rising cost to complete, entitlement or zoning setbacks, interest rate or cap-rate increases, significant incentives, cancellation surges, and legal or environmental claims.

### Warranties, Construction Defects, and Guarantees

- *Assurance-type* warranties (that the product meets agreed specifications) are accrued under ASC 460 / ASC 450 (or IAS 37) at the time of sale, estimated from claims history. *Service-type* warranties are separate performance obligations (ASC 606-10-55-30 to 55-35; IFRS 15.B28 to B33).
- Construction defect claims are accrued when a loss is probable and estimable. Long statutes of repose in some jurisdictions create a long tail. Insurance recoveries are recognized as separate assets only when realization is probable or virtually certain under the applicable standard, and are generally not netted against the liability.
- Completion guarantees, loan repayment guarantees, and performance bonds to lenders or municipalities are evaluated under ASC 460 and ASC 450 (or IFRS 9 / IAS 37 depending on type) and disclosed.

**Example: Warranty Reserve Rollforward**

| Item | Amount |
| --- | --- |
| Opening reserve | $4,200,000 |
| Provisions for current-period closings | $1,800,000 |
| Claims paid | ($1,500,000) |
| Adjustments to pre-existing estimates | $300,000 |
| Closing reserve | $4,800,000 |

Large unexplained adjustments or releases from the reserve are a classic earnings-management indicator (see forensic section).

### Joint Ventures, Land Banking, and Other Structures

| Structure | Accounting issue | Forensic concern |
| --- | --- | --- |
| Joint ventures with landowners or partners | Equity method (ASC 323 / IAS 28) or consolidation; contributions of property for an interest measured under ASC 610-20 with retained interest at fair value; under IFRS the interaction of IFRS 10 and IAS 28 for contributions has not been resolved and practice varies | Inflated contributed-asset values, premature gain recognition, off-balance-sheet debt |
| Land options and land banking | Option deposits can be variable interests; if the developer is the primary beneficiary of a VIE, it may need to consolidate land as inventory not owned. A seller's repurchase right or the developer's obligation to buy back can make the arrangement a financing | Concealed leverage, deferral of land costs |
| Special assessment or community development district bonds | If the developer is obligated for debt service until homes are sold, a liability and capitalized infrastructure cost may arise; if obligations pass to homeowners, treatment differs | Omitted liabilities or understated capitalized costs |
| Fee development and construction management | Agent versus principal; revenue gross versus net | Gross-up of revenue, pass-through cost misclassification |
| Landowner revenue-share arrangements | Landowner consideration may be noncash consideration or a liability, affecting transaction price and cost | Understated land cost, concealed profit sharing |

### Presentation, Cash Flow, and Disclosure

- *Balance sheet.* Real estate companies may present an unclassified balance sheet. Inventories are commonly split into land and land under development, homes under construction, completed units, and model homes. Contract assets, contract liabilities, and restricted cash for customer escrow are shown separately or disclosed.
- *Cash flow.* Expenditures on inventory for sale are operating cash flows. Acquisition and development of property held to earn rent is typically investing. Restricted cash must be reconciled to the statement of cash flows (ASC 230).
- *Revenue disclosures.* Disaggregation of revenue (by product, region, timing), contract balances and changes, remaining performance obligations (backlog), significant judgments about timing and progress, and capitalized contract costs.
- *Other disclosures.* Capitalized interest, impairment charges and key assumptions, warranty rollforward, commitments (land purchase contracts, option contracts), VIEs and joint ventures, guarantees, and segment information.

### Income Tax and Indirect Tax Considerations

Tax rules differ materially from financial reporting and by jurisdiction; this summary is general and not tax advice.

- In the US, UNICAP (IRC §263A) governs cost capitalization for tax. Long-term contract rules (IRC §460) apply to certain construction contracts, with exceptions for qualifying home construction contracts. The installment method (IRC §453) is not available to dealers in real property. Tax methods and book methods commonly create deferred taxes (ASC 740 / IAS 12).
- Property transfer taxes, stamp duties, VAT or GST on sales, withholding taxes, and local land value taxes affect cost, price, and contract analysis.

### Forensic Accounting Perspective

Real estate development combines long production cycles, subjective estimates, large related-party dealings, complex financing, and significant cash received from buyers before delivery. These conditions give management multiple levers to misstate results.

#### Fraud and Misstatement Taxonomy

| Scheme | Mechanism | Principal red flags | Key procedures |
| --- | --- | --- | --- |
| Premature revenue recognition | Recognizing sales before closing, handover, or satisfaction of criteria; booking unclosed or rescindable sales | Revenue spikes at period end; sales without recorded deeds; high post-period cancellations | Reconcile revenue to closing statements, deed records, and bank receipts; subsequent cancellation review |
| Progress inflation (cost-to-cost) | Understating EAC, front-loading costs, prepaying materials, or recording uninstalled materials | Progress percentage exceeds physical progress; EAC remains flat while costs surge; unusual year-end vendor payments | Independent engineer or quantity surveyor certification; site visits; vendor confirmations |
| Cost shifting between projects | Moving costs from loss-making to profitable or later-phase projects | Cost anomalies by project; unusual intercompany or journal entries | Project-level cost testing; invoice-to-site matching |
| Improper capitalization | Capitalizing G&A, marketing, abandoned-project costs, interest after completion, or excess interest | Capitalized interest above avoidable interest; capitalization continuing on idle land | Recompute WAAE and avoidable interest; review activity evidence |
| Allocation manipulation | Inflating future sales values or deferring costs to future phases | Margin shifts across phases; unaccrued cost to complete | Reperform relative sales value; compare to market comparables |
| Concealed concessions and straw buyers | Seller-funded down payments, side letters, hidden incentives inflating prices and appraisals | Buyers with undisclosed related party links; sale prices above appraisal-supported comparables | Closing disclosure review; buyer verification; side-agreement search |
| Deposit and escrow misuse | Using deposits from new projects to fund old projects (Ponzi-like), commingling, unrecorded liabilities | Cash shortfalls against deposit obligations; delayed refunds | Escrow and trust account reconciliations; project-level cash flow tracing |
| Impairment avoidance | Delaying write-downs; optimistic absorption and price assumptions; unsupported appraisals | Slow sales with stable carrying values; appraisals above transactions | Challenge assumptions; compare to subsequent sales |
| Off-balance-sheet structures | Using JVs, VIEs, or land banks to avoid consolidation or hide debt | Guarantees not disclosed; related-party counterparties | Agreement review; consolidation analysis; guarantee confirmation |
| Related-party land transactions | Land sold to affiliates at inflated values to book gains | Rapid flips; non-arm's-length pricing; thinly capitalized buyers | Title chain review; independent valuation |
| Construction loan and contractor fraud | False draw requests, inflated change orders, kickbacks, phantom invoices, bid rigging | Draws not matched to inspection; duplicate invoices; missing lien waivers | Draw reconciliation, lien waiver and title review, inspection reports |
| Reserve manipulation | Releasing warranty or defect reserves to smooth earnings | Reserve falls as closings rise | Rollforward and claims analysis |

#### Red Flags by Category

- *Revenue:* closing volumes diverging from deed recordings; increased bill-and-hold style transfers; abnormal fourth-quarter closings with first-quarter cancellations; revenue recognized at signing for contracts lacking enforceable payment rights.
- *Cost and capitalization:* EAC unchanged for long periods; sudden EAC reductions that increase margin; capitalized costs rising faster than physical progress; capitalized interest approaching total interest cost.
- *Balance sheet:* growing contract assets without cash conversion; declining customer deposit balances alongside rising sales; restricted cash below deposit liabilities.
- *Structure and related parties:* many special-purpose entities; counterparties with shared addresses or officers; unusual land deals with affiliates.
- *Governance and behavior:* management bonuses tied to sales or margins; dominant executive; frequent changes in estimation policy; weak project controls; reluctance to permit site visits.

#### Analytical Procedures

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Cancellation rate | Cancellations ÷ Gross orders | Spikes after period end suggest premature revenue [Inference] |
| Backlog conversion | Closings in period ÷ Beginning backlog | Falling conversion with rising revenue is suspicious |
| EAC drift | (EAC at date − Initial EAC) ÷ Initial EAC | Flat EAC despite change orders suggests understated costs |
| Progress gap | Reported % complete − Independent certified % | Positive gap indicates overstated progress |
| Gross margin by project | (Revenue − Cost) ÷ Revenue | Outliers versus peers or budget indicate allocation or shifting |
| Capitalized interest ratio | Capitalized interest ÷ Total interest incurred | Persistently near 100% warrants review |
| Revenue-to-cash conversion | Cash collected ÷ Revenue | Persistent shortfall suggests unsupported revenue |
| Deposit coverage | Restricted escrow cash ÷ Customer deposit liability | Less than 100% suggests misuse |
| Incentive intensity | Incentives ÷ Gross price | Rising intensity with stable reported prices suggests hidden concessions |

Revenue ledger versus closing documents:

$$V=\sum \text{Revenue}_{\text{ledger}}-\sum \text{Price}_{\text{closing documents}}$$

Progress overstatement exposure:

$$\text{Overstatement}=(P_{\text{reported}}-P_{\text{certified}})\times TP$$

General models such as the Beneish M-score may be used as a screen, though inventory-heavy, accrual-intensive real estate can produce false positives [Inference]:

$$M=-4.84+0.920\,DSRI+0.528\,GMI+0.404\,AQI+0.892\,SGI+0.115\,DEPI-0.172\,SGAI+4.679\,TATA-0.327\,LVGI$$

#### Evidence Sources and Testing Procedures

- Closing or settlement statements, recorded deeds, title company reports, and escrow statements.
- Sales contracts, addenda, side letters, cancellation notices, and customer correspondence.
- Bank and escrow confirmations; construction loan draw packages; lender inspection reports.
- Independent engineer or quantity surveyor progress certificates; site visits; satellite or drone imagery; building permit and utility connection data.
- Vendor and subcontractor confirmations; lien waivers; change order logs.
- Appraisals and comparable sales; market databases.
- Public records: corporate filings, property ownership records, litigation dockets.
- ERP and project-management data, including journal entries posted near period end or by senior personnel.

#### Worked Forensic Example: Progress Inflation

A developer reports a contract with a transaction price of $10,000,000 and EAC of $7,500,000. True cost incurred to date is $4,500,000, which is 60\% progress ($4.5/7.5$). Management records an additional $1,200,000 of materials prepaid and stored off-site, not installed, as incurred cost.

- Reported progress: $5.7/7.5=76\%$
- Overstatement of progress: 16 percentage points
- Revenue overstatement: $0.16\times\$10{,}000{,}000=\$1{,}600{,}000$ in cumulative revenue

The uninstalled-materials adjustment should have excluded these costs from the measure of progress (subject to the specific conditions of the standard), so the overstatement is a misapplication of the measure, and potentially an intentional manipulation if documented as installed.

#### SQL Reconciliation Example

The schema below is hypothetical, and date-difference syntax varies by database system.

```sql
SELECT
    l.unit_id,
    l.revenue_posting_date,
    l.revenue_amount,
    d.deed_recorded_date,
    d.consideration_amount,
    l.revenue_amount - d.consideration_amount AS amount_variance,
    DATEDIFF(day, l.revenue_posting_date, d.deed_recorded_date) AS days_recorded_after_posting
FROM gl_revenue l
LEFT JOIN county_deed_records d
       ON d.unit_id = l.unit_id
WHERE d.unit_id IS NULL
   OR d.deed_recorded_date > l.revenue_posting_date
   OR ABS(l.revenue_amount - d.consideration_amount) > 1000
ORDER BY days_recorded_after_posting DESC;
```

**Output** (illustrative only)

| unit_id | revenue_posting_date | revenue_amount | deed_recorded_date | consideration_amount | amount_variance | days_recorded_after_posting |
| --- | --- | --- | --- | --- | --- | --- |
| T3-0412 | 2025-12-29 | $520,000 | 2026-02-18 | $505,000 | $15,000 | 51 |
| T3-0430 | 2025-12-30 | $610,000 | NULL | NULL | NULL | NULL |

Items without recorded deeds, or recorded materially after posting, require follow-up on cut-off, rescission rights, and undisclosed concessions.

#### Construction Loan Draw and Contractor Fraud

- *Draw fraud:* requests for funds against work not performed, duplicated invoices, or inflated percentage complete. Reconcile each draw to lender inspection, schedule of values, and lien waivers.
- *Change order abuse:* unapproved or backdated change orders inflating cost and margin. Compare to approvals and field records.
- *Bid rigging and kickbacks:* repeated awards to related vendors, round-number invoices, and vendors lacking physical presence.
- *Retention and holdback manipulation:* timing of retention releases to shift costs between periods.

```mermaid
flowchart TD
    A["Allegation or indicator"] --> B["Scope, legal hold, privilege"]
    B --> C["Data acquisition: ledger, sub-ledgers, contract database, escrow, bank, ERP"]
    C --> D["Independent progress verification"]
    D --> E["Contract-level re-performance of revenue and cost"]
    E --> F["Cut-off and closing reconciliation"]
    F --> G["Related-party and flow-of-funds analysis"]
    G --> H["Quantify misstatement"]
    H --> I["Report, remediation, and controls recommendations"]
```

#### Public Enforcement Illustration

Publicly reported regulator findings in 2024 alleged that China Evergrande's principal onshore subsidiary recognized property-sale revenue early, overstating revenue for 2019 and 2020 by several hundred billion yuan [Unverified: confirm figures and details against primary regulator documents]. The pattern, recognizing revenue on presold units before criteria were met, is consistent with the taxonomy above.

**Key Points**

- Revenue timing turns on enforceable rights and control transfer, not on contract signing.
- Capitalization is limited to costs that are clearly project-related, and capitalization must stop when development ends.
- Cost allocation methods rely on forecasts, so assumptions must be challenged.
- Interest capitalization follows a mechanical formula that can be recomputed and tested.
- US GAAP impairment and IFRS NRV tests produce different results from the same facts.
- Customer deposits are liabilities and are often regulated. Their use to fund other projects is a major fraud risk.
- Forensic work should triangulate ledger data against external evidence: deeds, escrow, inspection, and bank records.

**Conclusion**

Real estate development and sales accounting combines project costing, revenue timing, valuation, and financing structure questions in a setting where management discretion is high and evidence is partly external (title records, escrow, engineering certification). Correct reporting depends on rigorous contract-level analysis and cost accumulation, while forensic analysis exploits the gap between recorded results and independently verifiable facts. Because standards, local law, and contract terms interact, conclusions should be tied to the specific facts and verified against current authoritative guidance.

**Related Topics**

- Construction contract accounting and long-term contract revenue
- ASC 606 and IFRS 15 principal-versus-agent and contract modification analysis
- ASC 810 variable interest entity consolidation analysis
- Lease accounting for ground leases and sale-leasebacks
- Fair value measurement of real estate (ASC 820, IFRS 13)
- Real estate investment trust (REIT) accounting
- Mortgage and appraisal fraud schemes
- Financial statement fraud detection models and data analytics
- Escrow, trust account, and customer deposit forensic tracing
- Tax accounting for real estate developers