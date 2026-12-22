## Airline and Healthcare Provider Accounting


This reference covers the accounting, measurement, disclosure, and forensic-risk characteristics of two capital-intensive, heavily regulated service industries. Airlines combine prepaid, perishable-capacity revenue with large fleets, leases, fuel exposure, and loyalty programs. Healthcare providers combine multi-payer pricing, estimated net revenue, government program settlements, and strict fraud-and-abuse regimes. Standards citations reflect US GAAP and IFRS as generally understood; verify current codification text, effective dates, and CMS or DOT/IATA rules before applying them to an engagement.

### 1. Reporting Frameworks at a Glance

| Topic | US GAAP | IFRS |
| --- | --- | --- |
| Revenue from contracts | ASC 606 | IFRS 15 |
| Leases | ASC 842 | IFRS 16 |
| Property, plant and equipment | ASC 360 | IAS 16 (mandatory component approach) |
| Impairment of long-lived assets | ASC 360 (recoverability test, then fair value) | IAS 36 (recoverable amount; reversals permitted, excluding goodwill) |
| Provisions and contingencies | ASC 450 | IAS 37 |
| Derivatives and hedging | ASC 815 (ASU 2017-12) | IFRS 9 |
| Capitalized interest | ASC 835-20 | IAS 23 |
| Government assistance | ASC 832 (disclosure), grant analogies (ASC 958-605 or IAS 20) | IAS 20 |
| Health care entities | ASC 954; ASC 958 for not-for-profits | No industry standard; IFRS 15, IFRS 9, IAS 37, IAS 20 apply |
| Credit losses | ASC 326 (CECL) | IFRS 9 expected credit loss |

**Key Points**

- Both industries rely on estimates (breakage, implicit price concessions, claims liabilities, useful lives), which makes them high-value targets for earnings management.
- Both industries sit in regimes where non-accounting violations (safety, kickbacks, false claims) create accounting consequences (provisions, restatements, disclosures).

---

### Part A: Airline Accounting

#### A.1 Economic Model and Operating Metrics

Airlines sell perishable capacity (a seat on a specific flight), carry high fixed costs (aircraft, crews, airport leases), and are exposed to fuel prices and exchange rates. Management and analysts use unit metrics that also serve as forensic benchmarks.

| Metric | Definition |
| --- | --- |
| ASM (Available Seat Miles) | Seats available × miles flown |
| RPM (Revenue Passenger Miles) | Paying passengers × miles flown |
| Yield | Passenger revenue ÷ RPM |
| PRASM / TRASM | Passenger (or total) revenue ÷ ASM |
| CASM / CASM-ex | Operating expenses ÷ ASM; the "ex" form excludes fuel and often special items |
| Breakeven load factor | Load factor at which operating revenue equals operating cost |

$$\text{Load Factor}=\frac{\text{RPM}}{\text{ASM}}$$



$$\text{PRASM}=\frac{\text{Passenger Revenue}}{\text{ASM}}=\text{Yield}\times\text{Load Factor}$$



$$\text{CASM}=\frac{\text{Operating Expenses}}{\text{ASM}}$$



$$\text{Breakeven Load Factor}\approx\frac{\text{CASM}}{\text{Yield}}$$

**Example**

Assume ASM = 20.0 billion, RPM = 16.4 billion, passenger revenue = $2.46 billion, operating expenses = $2.2 billion, of which fuel = $0.6 billion.

- Load factor = 16.4 ÷ 20.0 = 82.0%
- Yield = 2.46B ÷ 16.4B = 15.0 cents
- PRASM = 15.0 × 0.82 = 12.3 cents
- CASM = 2.2B ÷ 20.0B = 11.0 cents
- CASM-ex fuel = (2.2B − 0.6B) ÷ 20.0B = 8.0 cents
- Breakeven load factor ≈ 11.0 ÷ 15.0 = 73.3% (ignores ancillary and cargo revenue)

#### A.2 Passenger Revenue and the Air Traffic Liability

Under ASC 606 and IFRS 15, a ticket sale creates a contract with a performance obligation to provide air transportation. Cash received before the flight is a **contract liability**, historically and commonly titled **Air Traffic Liability (ATL)**. Revenue is recognized when transportation is provided (over time within a flight, in practice at flight completion or departure, depending on policy) or when the right to travel expires unused.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 250" width="740" height="250" font-family="Arial, sans-serif" font-size="13">
<title>Air Traffic Liability Lifecycle (svg_diagram)</title>
<text x="370" y="18" text-anchor="middle" font-weight="bold" fill="#111111">Air Traffic Liability Lifecycle (svg_diagram)</text>
<rect x="20" y="102" width="140" height="60" rx="6" fill="#eef3f8" stroke="#355" />
<text x="90" y="128" text-anchor="middle" fill="#111111">Ticket sold</text>
<text x="90" y="148" text-anchor="middle" fill="#111111">Dr Cash</text>
<rect x="210" y="102" width="170" height="60" rx="6" fill="#fdf3e1" stroke="#355" />
<text x="295" y="128" text-anchor="middle" fill="#111111">Air Traffic Liability</text>
<text x="295" y="148" text-anchor="middle" fill="#111111">(contract liability)</text>
<rect x="470" y="34" width="250" height="44" rx="6" fill="#e6f4ea" stroke="#355" />
<text x="595" y="61" text-anchor="middle" fill="#111111">Flown: passenger revenue</text>
<rect x="470" y="110" width="250" height="44" rx="6" fill="#f8e8e8" stroke="#355" />
<text x="595" y="137" text-anchor="middle" fill="#111111">Refunded: cash outflow</text>
<rect x="470" y="186" width="250" height="44" rx="6" fill="#e6f4ea" stroke="#355" />
<text x="595" y="213" text-anchor="middle" fill="#111111">Unused or expired: breakage revenue</text>
<line x1="160" y1="132" x2="208" y2="132" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="380" y1="132" x2="468" y2="56" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="380" y1="132" x2="468" y2="132" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="380" y1="132" x2="468" y2="208" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
</svg>

**Key accounting issues**

- **Taxes and fees collected for governments** (for example, federal excise tax, passenger facility charges) are generally excluded from the transaction price (ASC 606-10-32-2A election in the US) and recorded as a liability to the taxing authority.
- **Breakage** (tickets that expire unused) is recognized as revenue under the ASC 606 breakage guidance, either in proportion to the pattern of rights exercised (when a reliable estimate exists) or when the likelihood of exercise becomes remote. Estimates are constrained to avoid significant reversal.
- **Change and cancellation fees:** practice varies. Some entities treat a change as a contract modification and defer the fee into the revised transportation obligation, while others recognize it when the change occurs if the fee is distinct. Policies must be disclosed.
- **Ancillary revenue** (checked bags, seat selection, priority boarding) is usually recognized when the related flight occurs. Wi-Fi and onboard sales are recognized when the service is provided.
- **Principal versus agent:** on codeshare, interline, and third-party sales, the airline determines whether it controls the service before transfer. The operating carrier generally recognizes revenue for the segments it flies, with interline settlement through clearing mechanisms (for example, IATA BSP or Clearing House processes).
- **Passes and subscriptions** are recognized over the access period or as flights are consumed, depending on the pattern of transfer.
- **Flight credits and vouchers** are contract liabilities. Their current versus non-current classification depends on expiry terms and expected redemption timing.

**Example: Ticket sale and flight**

A passenger buys a $500 ticket on 1 November for travel on 10 December. Of the amount, $60 is government-imposed taxes and fees.



```
1 Nov   Dr Cash                          500
          Cr Air traffic liability               440
          Cr Passenger taxes payable (agent)      60

10 Dec  Dr Air traffic liability         440
          Cr Passenger revenue                   440

On remittance of taxes:
        Dr Passenger taxes payable        60
          Cr Cash                                 60
```

**Example: ATL roll-forward (USD millions)**

| Line | Amount |
| --- | --- |
| Beginning ATL | 4,000 |
| Add: tickets and passes sold (net of taxes) | 20,000 |
| Less: revenue recognized on flown segments | (18,500) |
| Less: refunds | (900) |
| Less: breakage recognized | (150) |
| **Ending ATL** | **4,450** |

An analyst or forensic examiner reconciles this roll-forward to reported revenue and checks that the ending balance is reasonable relative to forward bookings and seasonality.

#### A.3 Loyalty Programs

Frequent-flyer programs are multiple-element arrangements. The airline accounts for (1) miles earned by customers on flights and (2) miles sold to third parties, mainly co-brand credit card partners. IFRIC 13 (IFRS) and EITF 01-9 (US GAAP) have been superseded by IFRS 15 and ASC 606, respectively.

**Flight-earned miles:** a portion of the ticket price is allocated to the miles as a separate performance obligation, based on relative standalone selling price (SSP). That portion is deferred until redemption (or breakage).

**Co-brand agreements:** consideration from the bank is allocated among elements, typically:

1. Travel awards (miles), deferred and recognized on redemption
2. Marketing and brand access, recognized as the marketing service is delivered
3. Other benefits (lounge access, bag waivers, companion benefits), recognized as provided

**Allocation formula:**

$$A_i=P\times\frac{SSP_i}{\sum_j SSP_j}$$

where $P$ is total consideration and $SSP_i$ is the standalone selling price of element $i$.

**Redemption recognition (proportional method with breakage):**

$$\text{Revenue}_t=\text{Deferred Amount}\times\frac{\text{Miles Redeemed}_t}{\text{Expected Total Redemptions}}$$

**Example**

A bank pays $100.0 million for a co-brand package that awards 5.0 billion miles. SSP estimates are $70.0 million for the miles and $35.0 million for marketing and other elements.

- Allocation to miles = 100 × 70 ÷ 105 = $66.667 million
- Allocation to marketing = 100 × 35 ÷ 105 = $33.333 million
- Expected breakage = 12%, so expected redemptions = 5.0B × 88% = 4.4 billion miles
- Revenue per redeemed mile = 66.667M ÷ 4.4B ≈ 1.515 cents
- Redemptions in the period = 1.1 billion miles, so revenue = 1.1 ÷ 4.4 × 66.667M = $16.667 million



```
Receipt of bank payment:
  Dr Cash                               100.000
    Cr Deferred revenue - loyalty (miles)        66.667
    Cr Marketing revenue (as earned)             33.333*
(* shown fully earned for simplicity; recognize over service period in practice)

Period redemptions:
  Dr Deferred revenue - loyalty          16.667
    Cr Passenger revenue (loyalty redemption)    16.667
```

**Forensic sensitivity:** the breakage rate, SSP of miles, and redemption-pattern assumptions directly shift revenue timing. A change from 12% to 18% breakage reduces expected redemptions to 4.1 billion and raises per-mile revenue, accelerating recognition.

#### A.4 Fleet, Component Depreciation, and Maintenance

**Components.** Aircraft are made up of significant components (airframe, engines, major inspections or "heavy checks," cabin interiors, landing gear, avionics) with different lives. IAS 16 requires depreciating significant parts separately. US GAAP permits but does not require it; practice varies but many airlines apply component-like approaches.

**Example: Component depreciation (USD millions)**

An aircraft costs $100 million at delivery: airframe $70M (25 years, 10% residual), engines $20M (15 years, nil residual), and initial heavy check $10M (6 years, nil residual).

- Airframe: (70 − 7) ÷ 25 = 2.520
- Engines: 20 ÷ 15 = 1.333
- Heavy check: 10 ÷ 6 = 1.667
- **Total annual depreciation = 5.520**

**Maintenance accounting methods (US GAAP).**

- **Direct expense:** maintenance is expensed as incurred.
- **Built-in overhaul:** a portion of the aircraft cost is allocated to the overhaul component and depreciated.
- **Deferral:** overhaul costs are capitalized and amortized to the next overhaul.
- **Accrue-in-advance:** prohibited for planned major maintenance (AICPA Airline Guide FSP AUG AIR-1).

**IFRS approach:** a major inspection is capitalized as a separate component and the carrying amount of the previous inspection is derecognized.

**Power-by-the-hour (PBH) engine contracts** are typically expensed as flight hours or cycles are incurred, and the supplier bears maintenance event risk.

**Rotables and expendables.** Rotable spare parts are capitalized and depreciated. Expendable parts are inventory (ASC 330) at cost with an obsolescence allowance.

**Manufacturer incentives and credits.** Concessions from aircraft manufacturers are generally treated as reductions of aircraft cost (or of related cost), reducing future depreciation rather than being recognized as immediate income.

**Pre-delivery payments (PDPs).** Progress payments on aircraft on order are capitalized and attract capitalized interest during construction (ASC 835-20; IAS 23).

**Impairment.** US GAAP tests asset groups (often by fleet type) for recoverability using undiscounted cash flows, then measures impairment at fair value. IFRS tests cash-generating units at recoverable amount (higher of value in use and fair value less costs of disposal). Fleet groundings, route network changes, and fuel-price shifts are triggering events.

#### A.5 Leases

Aircraft are often leased. Under ASC 842 and IFRS 16, lessees recognize a right-of-use (ROU) asset and lease liability at commencement, measured as the present value of lease payments discounted at the rate implicit in the lease or, if not readily determinable, the incremental borrowing rate (IBR).

**Key differences**

- **IFRS 16:** single lessee model. All leases follow a finance-lease-like pattern (depreciation plus interest).
- **ASC 842:** dual model. Finance leases follow depreciation plus interest; operating leases show a single straight-line lease cost within operating expenses.

**Example: Lease liability**

An airline leases an aircraft for 10 years with annual payments of $6.0 million in arrears. The IBR is 6%.

$$\text{PV}=6.0\times\frac{1-1.06^{-10}}{0.06}\approx 6.0\times 7.3601\approx 44.16$$

| Year | Opening liability | Interest at 6% | Payment | Principal | Closing liability |
| --- | --- | --- | --- | --- | --- |
| 1 | 44.160 | 2.650 | 6.000 | 3.350 | 40.810 |
| 2 | 40.810 | 2.449 | 6.000 | 3.551 | 37.259 |

Under a finance lease (or IFRS 16), year-1 expense = depreciation 4.416 (44.16 ÷ 10) + interest 2.650 = 7.066, which is front-loaded relative to the 6.000 cash payment. Under an ASC 842 operating lease, year-1 expense is approximately 6.000 straight-line.

**Further lease topics**

- **Maintenance reserves and return conditions:** payments to lessors for engine or airframe reserves may be treated as deposits (if the lessee expects reimbursement) or as lease expense (if non-refundable and not reimbursable). Obligations to return aircraft in a specified condition may generate provisions (IAS 37) or accruals under US GAAP; the timing of recognition varies by lease terms and policy. [Inference: US GAAP practice is less uniform than IFRS on when return-condition costs are accrued.]
- **Variable payments** linked to flight hours or CPI are generally excluded from the initial liability and expensed as incurred.
- **Sale-leasebacks:** under ASC 842-40, the seller-lessee must first determine whether control transferred (ASC 606 criteria). If it did not, the transaction is a financing. If sale price differs from fair value, adjustments reflect prepaid rent or additional financing. IFRS 16 recognizes only the gain related to rights transferred.
- **Enhanced equipment trust certificates (EETCs)** and similar structures require analysis of consolidation (variable interest entities) and debt classification.
- **Lease modifications and rent concessions** require judgment on whether a modification has occurred and how to reassess the liability.

#### A.6 Fuel Costs and Hedging

Fuel is typically a top-two operating cost. Airlines hedge with swaps, options, and collars on jet fuel or proxy commodities (crude oil, heating oil, Brent), which creates basis risk.

**Hedge accounting under ASC 815 (ASU 2017-12) and IFRS 9:** cash flow hedge accounting defers the effective portion of gains and losses in other comprehensive income and reclassifies it into fuel expense when the hedged fuel is consumed. Under ASU 2017-12, the entire change in fair value of the hedging instrument included in the effectiveness assessment is recorded in OCI (no separate ineffectiveness recognition for US GAAP). IFRS 9 recognizes ineffectiveness in profit or loss. If forecast fuel purchases are no longer probable, amounts in AOCI are reclassified to earnings.

**Example**

An airline swaps 10 million gallons at $2.50 per gallon. Average spot price for the hedged period is $2.80 per gallon.

- Hedge settlement gain = (2.80 − 2.50) × 10,000,000 = $3,000,000



```
During the period (fair value change):
  Dr Derivative asset                  3,000,000
    Cr OCI - cash flow hedge reserve           3,000,000

When fuel is consumed and expense recognized:
  Dr AOCI / hedge reserve              3,000,000
    Cr Fuel expense                            3,000,000
```

Unhedged fuel is expensed at market, so reported fuel expense is approximately $2.50 per gallon on the hedged volume after reclassification.

**Disclosure and forensic points:** fair-value hierarchy level, counterparty credit risk, hedge ratio, and the policy for "economic hedges" that do not qualify for hedge accounting (changes flow through earnings, often presented outside operating expenses or in a separate line).

#### A.7 Other Airline-Specific Accounting Topics

- **Foreign currency:** revenue and costs in multiple currencies, foreign-currency-denominated aircraft debt or leases, and remeasurement gains and losses. Functional currency determination drives where gains and losses appear.
- **Government assistance:** pandemic-era payroll support programs generally comprised grants, loans, and warrants. Entities typically accounted for grants as reductions of related expense (by IAS 20 analogy for business entities), loans as debt, and warrants as equity or liability depending on terms (ASC 815-40 and ASC 480). ASC 832 requires disclosure by business entities about material government assistance in annual periods.
- **Customer compensation regimes** (for example, EU Regulation 261/2004 and similar rules) create provisions or revenue reductions for delay or cancellation compensation. Classification practice varies.
- **Pensions, profit sharing, and union contracts:** long-term obligations with actuarial assumptions (discount rate, mortality, expected return) and profit-sharing accruals tied to pre-tax earnings, which interact with non-GAAP targets.
- **Aircraft grounding events:** groundings may trigger impairment tests, supplier compensation claims (gain contingency recognized only when realized or realizable under US GAAP; IAS 37 permits recognition of a reimbursement when virtually certain), and additional storage and maintenance costs.
- **Non-GAAP reporting:** CASM-ex, adjusted EBITDAR, and adjusted pre-tax margin exclude special items, fuel, or profit-sharing. Regulators scrutinize exclusion of normal recurring cash operating expenses.

#### A.8 Airline Forensic Risk Areas

| Area | Typical manipulation or error | Forensic procedures |
| --- | --- | --- |
| ATL and breakage | Raising breakage rates or accelerating recognition of expired tickets; cut-off errors around period end | ATL roll-forward, compare breakage rate trend, test expiry-date logic in the reservation system, compare to forward booking data |
| Loyalty liability | Understating SSP of miles; overstating breakage; inconsistent redemption assumptions | Recompute allocation, compare redemption curves to historical cohorts, verify co-brand contract terms |
| Maintenance capitalization | Capitalizing routine repairs; extending component lives | Analyze ratio of capitalized to expensed maintenance, compare CASM-ex vs. peers, vouch major events to work orders |
| Depreciation estimates | Lengthening lives or raising residual values to lift earnings | Compute earnings impact of changes, compare to peers and fleet retirement history |
| Leases and sale-leasebacks | Gains booked on inflated sale prices; side agreements | Compare transaction price to appraisals, read side letters, test control-transfer analysis |
| Fuel hedging | Late designation, missing documentation, de-designating losing hedges | Verify contemporaneous documentation, test effectiveness, reconcile counterparty confirmations |
| Interline and codeshare | Round-tripping, inflated settlements | Reconcile settlement statements, analyze net settlement by partner |
| Non-GAAP | Excluding recurring costs, aggressive "special items" | Reconcile to GAAP, test for recurring pattern of "one-time" charges |

**Example: Impact of lengthening aircraft life**

A carrier owns 300 narrowbody aircraft, each costing $100 million with a 10\% residual. Extending useful life from 25 to 30 years changes annual depreciation per aircraft from (100 − 10) ÷ 25 = $3.6 million to (100 − 10) ÷ 30 = $3.0 million, a reduction of $0.6 million per aircraft. Fleet-wide, annual depreciation falls by $180 million. A forensic analyst compares this change to retirement experience, maintenance spend trends, and whether the change coincided with missed earnings targets. A change in estimate is accounted for prospectively but requires disclosure of its effect.

---

### Part B: Healthcare Provider Accounting

#### B.1 Industry Model and Reporting Framework

Healthcare providers include hospitals and health systems, physician groups, skilled nursing and post-acute facilities, home health and hospice agencies, behavioral health centers, ambulatory surgery centers, and senior living and continuing care retirement communities. Providers in the US may be investor-owned (reporting under ASC 954 as for-profit health care entities), not-for-profit (ASC 954 plus ASC 958), or governmental (GASB standards). Not-for-profit hospitals present a **performance indicator** (such as "excess of revenues over expenses") and classify net assets as with or without donor restrictions (ASU 2016-14), with liquidity and availability disclosures.

#### B.2 Patient Service Revenue Recognition

Chargemaster prices ("gross charges") rarely reflect what the provider will collect. Under ASC 606 (which superseded ASU 2011-07 presentation of bad debts as a revenue deduction for most providers), net patient service revenue is measured at the **transaction price**, which the provider estimates after considering:

- **Contractual adjustments:** negotiated or statutory differences between charges and payer-allowed amounts.
- **Explicit price concessions:** discounts for uninsured patients or prompt payment under written policy.
- **Implicit price concessions:** amounts the provider expects not to collect due to patient inability or unwillingness to pay, even though the stated price is not formally reduced.
- **Charity care:** services provided without expectation of payment under a published policy. Charity care is not recognized as revenue and is disclosed (policy, cost or charges forgone).

**Performance obligations and timing.** Inpatient stays are generally performance obligations satisfied over time (revenue recognized over the stay, often measured by days or patient-days). Outpatient visits, emergency visits, and clinic procedures are generally satisfied at a point in time or over a short period. A **portfolio approach** (ASC 606-10-10-4) lets providers estimate by payer class or patient type when results do not differ materially from contract-by-contract accounting.

**Payment methodologies**

| Payment type | Description | Accounting implication |
| --- | --- | --- |
| Medicare IPPS (DRG-based) | Fixed payment per discharge: base rate × DRG weight (plus add-ons) | Estimate net revenue by DRG; outlier and adjustment components are variable |
| Medicare OPPS (APC-based) | Per-service ambulatory payment classification | Point-in-time recognition at service |
| Per diem or per case commercial | Contracted rate per day or case | Contract-specific allowances |
| Percent of charges | Discount from chargemaster | High sensitivity to charge increases and payer disputes |
| Capitation | Fixed amount per member per month to be available to treat | Stand-ready obligation; revenue ratable, with claims liabilities for services referred out |
| Value-based and ACO programs | Shared savings, bundled payments, quality bonuses and penalties | Variable consideration subject to the constraint |
| Supplemental Medicaid programs | State-directed payments, disproportionate share (DSH), upper payment limit payments | Recognize when conditions are met and amounts are determinable; provider tax interactions |

**Example: Net patient service revenue waterfall (USD)**

| Payer | Gross charges | Contractual and policy discounts | Implicit price concessions | Charity care excluded | Net revenue |
| --- | --- | --- | --- | --- | --- |
| Medicare | 40,000 | 31,200 | 0 | 0 | 8,800 |
| Medicaid | 15,000 | 12,750 | 0 | 0 | 2,250 |
| Commercial | 30,000 | 20,400 | 600 | 0 | 9,000 |
| Self-pay | 11,000 | 3,050 | 6,000 | 0 | 1,950 |
| Charity care | 4,000 | 0 | 0 | 4,000 | 0 |
| **Total** | **100,000** | **67,400** | **6,600** | **4,000** | **22,000** |



```
Dr Patient accounts receivable (net expected)     22,000
  Cr Net patient service revenue                          22,000
(Charity care of 4,000 is not recorded as revenue or receivable.)
```

Some providers record gross charges and contra-accounts internally for operational reporting, but external presentation reports net patient service revenue.

#### B.3 Patient Receivables, Credit Losses, and Revenue Cycle

(svg_diagram not used here; the revenue cycle is shown as a Mermaid flowchart.)

```mermaid
flowchart LR
    A["Registration and eligibility"] --> B["Charge capture"]
    B --> C["Coding: ICD-10, CPT, DRG"]
    C --> D["Claim submission"]
    D --> E["Payer adjudication"]
    E -->|Paid| F["Remittance and posting"]
    E -->|Denied| G["Denial management and appeal"]
    G --> D
    F --> H["Contractual adjustment"]
    F --> I["Patient responsibility"]
    I --> J["Collections"]
    J --> K["Implicit price concession or credit loss"]
```

**Accounting notes**

- Under ASC 606, the initial assessment of collectibility is built into the transaction price through implicit price concessions. Subsequent changes attributable to deterioration in credit risk are generally presented as credit losses (bad debt expense), whereas changes arising from revised price expectations adjust revenue. Practice and presentation vary; entities should document policy.
- Accounts receivable aging, payer mix shifts, and denial trends drive reserve estimates. ASC 326 (CECL) applies to financial assets in scope, such as certain non-patient receivables.
- **Contract assets** may arise for services rendered but not yet billable (for example, unbilled inpatient accounts at period end).

**Key metrics**

$$\text{Days in A/R}=\frac{\text{Net Patient A/R}}{\text{Net Patient Revenue}/365}$$



$$\text{Days Cash on Hand}=\frac{\text{Cash and Short-term Investments}}{(\text{Operating Expenses}-\text{Depreciation and Other Noncash})/365}$$



$$\text{Operating Margin}=\frac{\text{Operating Income}}{\text{Total Operating Revenue}}$$



$$\text{Debt Service Coverage}=\frac{\text{Excess of Revenues over Expenses}+\text{Depreciation}+\text{Interest}}{\text{Maximum Annual Debt Service}}$$

**Example**

Net patient A/R = $48 million; net patient service revenue = $400 million.

- Days in A/R = 48 ÷ (400 ÷ 365) = 48 ÷ 1.0959 ≈ 43.8 days

Cash and short-term investments = $120 million; operating expenses = $380 million; depreciation = $30 million.

- Cash operating expenses per day = (380 − 30) ÷ 365 ≈ $0.959 million
- Days cash on hand = 120 ÷ 0.959 ≈ 125.1 days

Bond covenants often include days cash on hand and debt service coverage tests, which creates an incentive to manage reserves and revenue estimates.

#### B.4 Third-Party Settlements and Cost Reports

Medicare and Medicaid reimburse certain provider types through interim payments reconciled via annual cost reports (for example, for critical access hospitals, pass-through costs, graduate medical education, bad-debt reimbursement, and disproportionate share). Differences between interim payments and final amounts create settlement receivables or payables.

**Accounting treatment**

- Treat estimated settlements as **variable consideration**, applying the constraint so that cumulative revenue is not subject to significant reversal.
- Recognize adjustments as estimates change, with disclosure of the effect on revenue.
- Reserve for audit risk (Medicare Administrative Contractors, Recovery Audit Contractors, OIG, and state Medicaid audits) under ASC 450 when a loss is probable and estimable, or under ASC 606 constraint principles when the issue relates to payment for services rendered. Judgment is needed in selecting the framework.
- The Medicare **60-day overpayment rule** requires reporting and returning identified overpayments within the prescribed timeline. The standard for when an overpayment is "identified" was refined in recent CMS rulemaking, so confirm current regulatory text. Retained overpayments can become "obligations" under the False Claims Act (reverse false claims).
- Cost report errors, unallowable cost reporting, and reclassifications between cost centers are common audit findings.

**Example: Settlement accrual**

A hospital received interim payments of $30.0 million for a cost-reporting year. Management estimates the final settlement will be $31.2 million but, applying the constraint, records only the amount it considers not subject to significant reversal, $30.8 million.



```
Dr Estimated third-party settlements receivable     0.8
  Cr Net patient service revenue                           0.8
(Amounts in USD millions; the remaining 0.4 is not recognized until the uncertainty resolves.)
```

#### B.5 Charity Care, Community Benefit, and Tax-Exempt Requirements

- **Charity care** is measured and disclosed (policy, and typically cost or charges forgone) but excluded from revenue.
- Tax-exempt hospitals in the US must satisfy IRC Section 501(r): written financial assistance policy, limits on charges to eligible patients (amounts generally billed), emergency care policy, and billing and collection restrictions. Schedule H of Form 990 reports community benefit.
- **Bad debt versus charity care:** charity care is determined from patient financial information or policy eligibility, and is recognized as such at or near the time of service. Bad debt reflects an unwillingness or inability to pay without an assistance determination. Misclassification between the two affects reported revenue, regulatory reporting, and Medicare bad-debt reimbursement claims.

#### B.6 Managed Care Risk, IBNR, and Professional Liability

**Capitation and risk contracts.** Providers that accept risk for downstream services (specialty, hospital, pharmacy) record claims liabilities including **incurred but not reported (IBNR)** claims. A completion factor approach estimates ultimate cost:

$$\text{Ultimate Claims}=\frac{\text{Claims Paid to Date}}{\text{Completion Factor}}$$



$$\text{IBNR}=\text{Ultimate Claims}-\text{Claims Paid to Date}-\text{Case Reserves}$$

**Example**

For a service month, claims paid to date are $600,000 and the historical completion factor at this maturity is 75%.

- Ultimate claims = 600,000 ÷ 0.75 = $800,000
- IBNR (assuming no case reserves) = 800,000 − 600,000 = $200,000

**Professional and general liability (malpractice).** Providers accrue for reported claims and IBNR claims based on actuarial estimates (ASC 954-450). Discounting is permitted if consistently applied and disclosed. ASU 2010-24 requires gross presentation of the liability and the related insurance recovery receivable. Self-insurance and captive insurers add consolidation and funding considerations.

**Example: Discounted claims liability**

Expected malpractice payouts of $5.0 million occur in about 4 years. At a 3% discount rate:

$$\text{PV}=\frac{5.0}{1.03^{4}}\approx 4.442$$

The liability is approximately $4.442 million. Insurance recoveries expected under a policy are recorded separately as a receivable when recovery is probable.

#### B.7 Assets, Acquisitions, Funds, and Special Items

- **Electronic health records (EHR) and software:** implementation costs for internal-use software are capitalized under ASC 350-40; implementation costs of cloud computing arrangements that are service contracts are capitalized as prepaid or other assets and amortized over the hosting term (ASU 2018-15).
- **Physician practice acquisitions:** business combination accounting under ASC 805. Goodwill, medical licenses, payer contracts, and noncompete agreements require valuation. Purchase price must reflect fair market value consistent with anti-kickback and Stark constraints; over-payment for referrals is both a compliance and accounting risk.
- **Physician compensation:** employment and professional service agreements must reflect fair market value and commercial reasonableness. Compensation tied to referral volume is a red flag.
- **Investments of not-for-profits:** measured at fair value with changes in the performance indicator or nonoperating section depending on policy. Donor-restricted funds require tracking release from restriction.
- **Supplies and 340B:** inventory valuation at cost or net realizable value. 340B drug pricing program savings, contract pharmacy arrangements, and rebates from group purchasing organizations (vendor consideration) require careful classification and compliance monitoring.
- **Emergency relief funding:** provider relief funds and similar grants were generally accounted for by analogy to contribution guidance (ASC 958-605) or grant guidance (IAS 20), recognized when conditions were substantially met, with extensive reporting requirements. Advance Medicare payments were contract liabilities or loans, depending on terms.
- **Leases:** hospitals and clinics lease space and equipment extensively under ASC 842. Related-party leases between physician owners and the facility require careful fair-value assessment.
- **Certificate-of-need, licensure, and regulatory assets** may be intangible assets subject to impairment tests.

#### B.8 Healthcare Forensic Risk Areas

**Fraud-and-abuse laws**

- **False Claims Act (FCA):** liability for knowingly submitting or causing false claims; treble damages plus per-claim penalties (inflation-adjusted annually). Qui tam provisions allow whistleblowers to sue on behalf of the government.
- **Anti-Kickback Statute (AKS):** criminalizes remuneration to induce or reward referrals of federally reimbursable business.
- **Stark Law (physician self-referral):** strict-liability prohibition on certain designated health service referrals to entities with a financial relationship, absent an exception.

**Common schemes and detection**

| Scheme | Description | Analytic or procedural tests |
| --- | --- | --- |
| Upcoding and DRG creep | Assigning higher-paying diagnosis or procedure codes than documented | Case mix index trend vs. peers, DRG pair analysis (with vs. without complication), documentation sample review |
| Unbundling | Billing separately for components of a bundled service | Edit-based analysis (NCCI edits), same-day billing patterns, modifier 25 and 59 usage rates |
| Phantom or duplicate billing | Billing for services never performed or billing twice | Claims for deceased patients, duplicate claim detection, provider hours exceeding 24 per day, patient-visit matching to scheduling and badge data |
| Medically unnecessary services | Services lacking medical necessity | Peer benchmarking, clinical review samples, utilization outlier analysis |
| Kickbacks and Stark violations | Payments to induce referrals through sham contracts or inflated compensation | Fair market value benchmarking, referral-versus-compensation correlation, vendor and consulting payment review |
| Medicare Advantage risk adjustment | Unsupported diagnosis coding to raise capitation (HCC) | Compare HCC capture rates to peers, validate diagnoses to encounter documentation |
| Cost report manipulation | Misallocating costs, claiming unallowable costs, inflated bad-debt claims | Reconcile cost report to general ledger, review cost allocation statistics, test bad-debt documentation |
| Reserve manipulation ("cookie jar") | Over- or under-stating contractual allowances and price concessions to smooth earnings | Roll-forward analysis, subsequent cash collections testing, aging trend, compare estimate to realized collections |
| A/R aging manipulation | Rebilling or reclassifying old balances to appear current | Compare original date of service to aging bucket, review rebill and adjustment activity |

**Example: Case mix creep**

Medicare payment per discharge is approximately base rate × DRG weight, so average weight (case mix index) drives revenue:

$$\text{CMI}=\frac{\sum(\text{DRG Weight}\times\text{Discharges})}{\sum\text{Discharges}}$$

A hospital has 10,000 Medicare discharges and a blended base rate of $7,000. CMI rises from 1.50 to 1.52.

- Incremental revenue ≈ 10,000 × 0.02 × 7,000 = $1.4 million per year

An examiner asks whether the increase corresponds to a genuine change in service mix (new service lines, clinician recruitment, documentation improvement programs that reflect actual acuity) or to unsupported coding. Review samples of high-weight DRGs against clinical documentation.

**Example: Statistical sampling of overpayments**

An audit samples 100 paid claims from a universe of 5,000. The mean overpayment per sampled claim is $42.00 with a standard deviation of $150.00.

- Standard error ≈ 150 ÷ √100 = 15.00 (finite population correction ignored)
- One-sided 90% critical value (t, df = 99) ≈ 1.29
- Lower bound of mean = 42.00 − 1.29 × 15.00 ≈ 22.65
- Extrapolated point estimate = 42.00 × 5,000 = $210,000
- Extrapolated lower-bound estimate = 22.65 × 5,000 ≈ $113,250

Government contractors commonly use the lower limit of a one-sided 90% confidence interval for recoupment, though methodology and acceptable procedures vary by program and jurisdiction. Providers and forensic accountants should review the sampling frame, randomization, stratification, and extrapolation validity, since flawed sampling can be challenged.

**Publicly reported cases (verify primary sources).** Enforcement actions and public settlements involving large hospital companies (for example, Columbia/HCA's multi-year Medicare billing investigations and settlements reported at well over $1 billion in aggregate) and accounting-fraud cases (for example, the HealthSouth matter in the early 2000s, publicly described as involving earnings inflation through manipulated accounts, including revenue allowances and fixed assets) illustrate how reserve estimates, cost reporting, and asset accounts can be abused. Consult SEC, DOJ, and court records for specific facts.

---

### Part C: Comparative Analysis

| Dimension | Airlines | Healthcare providers |
| --- | --- | --- |
| Revenue timing | Cash before service; liability until flown | Service before cash; revenue estimated net of concessions |
| Key estimates | Breakage, loyalty SSP and redemption, useful lives, residual values, maintenance | Implicit price concessions, contractual allowances, settlements, IBNR, malpractice reserves |
| Asset base | Aircraft, engines, rotables, ROU assets | Buildings, equipment, EHR systems, goodwill from practice acquisitions |
| Financing | Aircraft debt, EETCs, leases | Tax-exempt bonds, leases, covenants |
| Regulatory regime | Aviation safety, consumer protection, tax and customs | CMS, OIG, FCA, AKS, Stark, HIPAA, state licensure |
| Principal manipulation targets | ATL and breakage, maintenance capitalization, depreciation estimates | Revenue reserves, coding intensity, cost reports, A/R valuation |
| Key non-financial data | Seat and mileage statistics, booking systems | Claims data, coding records, clinical documentation |
| Typical liquidity metric | Unrestricted cash and available liquidity | Days cash on hand, days in A/R |

**Conclusion**

Airline accounting is dominated by timing and estimation of prepaid revenue (ATL, breakage, loyalty), long-lived asset policies (components, leases, maintenance), and derivative hedging of fuel. Healthcare provider accounting is dominated by net revenue estimation (price concessions, contractual adjustments, settlements), liability estimates for claims and malpractice, and the legal consequences of coding and billing practices. For forensic work in both sectors, reconcile operational data (flown segments, miles redeemed, claims, encounters, payer remittances) to the general ledger, test estimate changes for timing against earnings pressure, and benchmark unit metrics against peers. Specific accounting treatments, thresholds, and rates cited should be confirmed against the current authoritative text and regulation applicable to the reporting period and jurisdiction.

**Related Topics**

- Principal versus agent considerations in distribution and interline settlement
- ASC 842 and IFRS 16 sale-leaseback and lease modification accounting
- Cash flow hedge documentation and effectiveness testing for commodity risk
- Variable consideration and the constraint in ASC 606
- Medicare cost report preparation and audit
- False Claims Act damages computation and qui tam investigations
- Statistical sampling, extrapolation, and RAT-STATS methodology
- Not-for-profit financial reporting under ASC 958 and ASU 2016-14
- Healthcare M&A valuation, Stark and Anti-Kickback fair market value
- Data analytics for claims anomaly detection and coding intensity
- Non-GAAP measure disclosure and SEC comment letter trends