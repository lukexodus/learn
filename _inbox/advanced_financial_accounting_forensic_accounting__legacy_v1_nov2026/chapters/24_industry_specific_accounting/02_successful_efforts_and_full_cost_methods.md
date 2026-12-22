## Successful Efforts and Full Cost Methods


### Scope and Purpose

Oil and gas producers capitalize large, uncertain exploration outlays and recover them through production. Two accepted methods govern which costs are capitalized and how they are amortized and tested for impairment.

- **Successful efforts (SE):** Only costs that successfully find reserves stay on the balance sheet. Geological and geophysical (G&G) costs and the costs of unsuccessful exploratory wells are expensed.
- **Full cost (FC):** All costs of finding reserves in a geographic cost center are capitalized, whether or not any individual effort succeeded. The pool is amortized over the cost center's reserves and capped by a ceiling test.

Both methods spend the same cash. They differ in when costs reach earnings and in how impairment is detected, so reported profit, total assets, operating cash flow and leverage depend on the method. That makes the choice, and how it is applied, a recurring forensic focus.

This reference covers US GAAP (FASB ASC 932 and SEC Regulation S-X Rule 4-10) as the principal source of detailed rules. It also compares IFRS practice and gives forensic procedures for both methods. Rules and thresholds can change, so confirm against current standard and regulation text before relying on any figure.

| Dimension | Successful efforts | Full cost |
| --- | --- | --- |
| Philosophy | Cost-to-result matching: capitalize only successful efforts | Cost-pool recovery: all costs are the cost of finding reserves |
| Unit of account | Field or reservoir (common geological structure or stratigraphic condition) | Cost center (generally a country) |
| Exploration failures | Expensed | Capitalized in the pool |
| Impairment | Asset-level test (ASC 360 for proved properties; periodic assessment for unproved) | Cost-center ceiling test using discounted proved reserve values |
| Reversal of impairment | Not permitted under US GAAP | Not permitted |
| Typical filers | Larger integrated and many independent producers | Many smaller and mid-sized independents |

### Authoritative Framework

| Source | Content |
| --- | --- |
| FASB ASC 932 (Extractive Activities: Oil and Gas) | Recognition, measurement and disclosure for oil and gas producing activities (the successful efforts rules originate in the legacy standard SFAS 19) |
| ASC 932-360 | Property, plant and equipment: capitalization, one-year rule for exploratory wells, amortization, impairment |
| ASC 932-235 | Supplemental disclosures: reserve quantities, capitalized costs, costs incurred, standardized measure |
| SEC Regulation S-X Rule 4-10 | Full cost method rules, ceiling test, definitions of proved reserves and the pricing basis |
| SEC Regulation S-K Subpart 1200 | Reserves and property disclosures outside the financial statements |
| ASC 360-10 | Impairment of long-lived assets, applied to proved properties under successful efforts |
| ASC 410-20 | Asset retirement obligations |
| ASC 835-20 | Capitalization of interest |
| ASC 250 | Accounting changes (changing from one method to the other requires justification as preferable) |
| IFRS 6, IAS 36 | Exploration and evaluation assets and impairment under IFRS, where either policy family can be used if it meets IFRS requirements |

**Reserve pricing basis.** For both reserve estimates and the full cost ceiling test, the SEC rules use the unweighted arithmetic average of the first-day-of-the-month price for each month in the preceding 12 months, unless prices are defined by contractual arrangements. Discounting uses a 10% rate, and the resulting present value is commonly called **PV-10**.

### Cost Treatment Under Each Method

| Cost | Successful efforts | Full cost |
| --- | --- | --- |
| Acquisition of leases and mineral rights | Capitalize as unproved property; assess for impairment periodically (individually significant properties separately, insignificant ones in groups) | Capitalize; costs not yet evaluated are generally excluded from amortization until evaluated |
| Geological and geophysical (G&G) | Expense | Capitalize |
| Exploratory wells | Capitalize pending determination of whether reserves are found; expense if dry | Capitalize |
| Dry-hole costs | Expense | Capitalize |
| Development wells (including dry development wells) | Capitalize | Capitalize |
| Support equipment and facilities | Capitalize | Capitalize |
| Carrying costs on unproved property (delay rentals, property taxes) | Expense | Generally capitalizable during evaluation |
| Directly attributable internal costs | Capitalize costs directly tied to acquisition, drilling and development; general overhead expensed | Same principle: directly related costs capitalized, overhead expensed |
| Capitalized interest | Eligible under ASC 835-20 for qualifying assets | Interest on unevaluated properties and major development in progress is capitalized under the full cost rules |
| Production (lifting) costs | Expense | Expense |
| Asset retirement obligations (ARO) | Capitalize with the related asset | Capitalize; include in the amortization base and consider in the ceiling test |

#### Successful Efforts: The One-Year Rule

An exploratory well that has found a sufficient quantity of reserves to justify completion as a producing well stays capitalized beyond one year after drilling only if both conditions are met: the well found sufficient reserves, and the entity is making sufficient progress assessing reserves and the project's economic and operating viability. Otherwise the cost is expensed. This rule originates in the guidance now codified in ASC 932-360 (formerly FSP FAS 19-1).

```mermaid
flowchart TD
    A["Exploratory well drilled: capitalize cost pending determination"] --> B{"Sufficient reserves found to justify completion?"}
    B -- "No" --> C["Expense as dry-hole cost"]
    B -- "Yes" --> D{"Within 12 months of drilling completion?"}
    D -- "Yes" --> E["Keep capitalized while progress continues"]
    D -- "No" --> F{"Sufficient progress on reserve assessment and project viability?"}
    F -- "Yes" --> E
    F -- "No" --> C
    E --> G{"Proved reserves assigned?"}
    G -- "Yes" --> H["Reclassify to proved properties; depreciate, deplete and amortize with production"]
    G -- "No" --> D
```

### Amortization (DD&A)

Both methods use the units-of-production approach. Let $Q$ be period production and $R$ be proved reserves at period end:

$$\text{DD\&A} = \text{Amortization base} \times \frac{Q}{Q + R}$$

| Feature | Successful efforts | Full cost |
| --- | --- | --- |
| Level | Field or reservoir | Cost center |
| Base | Capitalized cost of the field | Capitalized costs subject to amortization plus estimated future development costs, less estimated salvage and similar items |
| Reserve denominator | Proved reserves for acquisition costs; proved developed reserves for development costs | Total proved reserves |
| Unevaluated costs | Held in unproved property until proved or impaired | Excluded from the base until evaluated, then added |

#### Worked Example: Capitalization in the Exploration Year

An entity acquires leases for USD 20.0m, shoots seismic for USD 6.0m, drills eight exploratory wells at USD 5.0m each, three of which succeed, and spends USD 45.0m on development drilling for the successful discoveries. Figures are in USD millions.

| Item | Successful efforts | Full cost |
| --- | --- | --- |
| Lease acquisition | Capitalize 20.0 | Capitalize 20.0 |
| Seismic (G&G) | Expense 6.0 | Capitalize 6.0 |
| Successful exploratory wells (3 × 5.0) | Capitalize 15.0 | Capitalize 15.0 |
| Dry exploratory wells (5 × 5.0) | Expense 25.0 | Capitalize 25.0 |
| Development drilling | Capitalize 45.0 | Capitalize 45.0 |
| **Total spend** | 111.0 | 111.0 |
| **Capitalized** | **80.0** | **111.0** |
| **Expensed** | **31.0** | **0.0** |
| Capitalization rate | 72.1% | 100% |

$$\text{Capitalization rate} = \frac{\text{Capitalized}}{\text{Total spend}} = \frac{80.0}{111.0} = 72.1\%$$

```plaintext
Successful efforts entries:
  Dr Unproved properties                           20.0
  Dr Exploration expense: G&G                       6.0
  Dr Wells in progress (exploratory)               40.0
      Cr Cash                                              66.0 ... (aggregate shown below)

Determination of well results:
  Dr Exploration expense: dry hole costs           25.0
      Cr Wells in progress                                 25.0
  Dr Proved properties (successful wells)          15.0
      Cr Wells in progress                                 15.0
```

The total outflow is 111.0 under both methods. Under full cost, year-one pre-tax profit is 31.0 higher, total assets are 31.0 higher, and operating cash flow is 31.0 higher if expensed exploration costs are classified as operating under successful efforts [capitalized costs are generally investing outflows; expensed costs flow through operating activities].

#### Worked Example: DD&A Under Each Method

**Full cost.** The cost center has capitalized costs of USD 111.0m, of which USD 20.0m is unevaluated and excluded from the base, so costs subject to amortization are 91.0. Estimated future development costs are 30.0. Production is 5 MMboe and year-end proved reserves are 40 MMboe.

$$\text{Rate} = \frac{5}{5+40} = 11.11\%, \qquad \text{Base} = 91.0 + 30.0 = 121.0, \qquad \text{DD\&A} = 121.0 \times 11.11\% = 13.44$$

**Successful efforts (single field, illustrative separate data).** Field A has capitalized cost of USD 35.0m, production of 4 MMboe and year-end proved reserves of 21 MMboe.

$$\text{Rate} = \frac{4}{4+21} = 16.0\%, \qquad \text{DD\&A} = 35.0 \times 16.0\% = 5.6$$

Because the successful efforts base is field-specific while the full cost base is pooled, the two methods produce different expense patterns even for identical economics. Producing fields with high capitalized cost per unit of reserves carry higher DD&A under successful efforts, while the full cost pool spreads costs, including those of dry holes, across all reserves in the cost center.

### Impairment

#### Full Cost: The Ceiling Test

At each reporting date, net capitalized costs in each cost center are compared with a ceiling. Under the SEC rule, the ceiling is the sum of:

1. The PV-10 of estimated future net revenues from proved reserves, using the 12-month average price.
2. The costs of properties not being amortized.
3. The lower of cost or estimated fair value of unproven properties included in the costs being amortized.
4. Less the income tax effects related to differences between book and tax basis of those properties.

$$\text{Ceiling} = PV_{10} + C_{\text{not amortized}} + \min(C,\ FV)_{\text{unproved in pool}} - T$$



$$\text{Write-down} = \max\big(0,\ NCC - \text{Ceiling}\big)$$

Here $NCC$ denotes net capitalized costs, net of accumulated DD&A and related deferred income taxes. The write-down is recognized in earnings and cannot be reversed in later periods even if prices recover.

**Example (tax effects ignored for clarity)**

The cost center has gross capitalized costs of 150.0 and accumulated DD&A of 40.0, so $NCC = 110.0$, which includes 20.0 of unevaluated costs. PV-10 of proved reserves is 85.0.

| Scenario | PV-10 | Ceiling (PV-10 + 20.0) | Write-down |
| --- | --- | --- | --- |
| Base | 85.0 | 105.0 | 110.0 − 105.0 = **5.0** |
| Price decline | 60.0 | 80.0 | 110.0 − 80.0 = **30.0** |

```plaintext
Recognition (base scenario):
  Dr Impairment of oil and gas properties (ceiling test write-down)    5.0
      Cr Accumulated DD&A and impairment (cost center)                        5.0
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" role="img" aria-label="Full cost ceiling test under two price scenarios">
<title>Full Cost Ceiling Test Scenarios (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Full Cost Ceiling Test Scenarios (svg_diagram) - USD millions</text>
<rect x="470" y="40" width="14" height="14" fill="#4c78a8" />
<text x="490" y="52" font-size="12" fill="currentColor">Net capitalized costs</text>
<rect x="610" y="40" width="14" height="14" fill="#59a14f" />
<text x="630" y="52" font-size="12" fill="currentColor">Ceiling</text>
<line x1="60" y1="320" x2="680" y2="320" stroke="#888" stroke-width="1" />
<rect x="100" y="80" width="70" height="240" fill="#4c78a8" />
<text x="135" y="72" text-anchor="middle" font-size="13" fill="currentColor">110.0</text>
<rect x="190" y="90.9" width="70" height="229.1" fill="#59a14f" />
<text x="225" y="83" text-anchor="middle" font-size="13" fill="currentColor">105.0</text>
<text x="180" y="345" text-anchor="middle" font-size="13" fill="currentColor">Base: write-down 5.0</text>
<rect x="400" y="80" width="70" height="240" fill="#4c78a8" />
<text x="435" y="72" text-anchor="middle" font-size="13" fill="currentColor">110.0</text>
<rect x="490" y="145.5" width="70" height="174.5" fill="#59a14f" />
<text x="525" y="137" text-anchor="middle" font-size="13" fill="currentColor">80.0</text>
<text x="480" y="345" text-anchor="middle" font-size="13" fill="currentColor">Price decline: write-down 30.0</text>
<text x="360" y="368" text-anchor="middle" font-size="12" fill="currentColor">Write-down = excess of net capitalized costs over the ceiling; no later reversal</text>
</svg>

```mermaid
flowchart TD
    A["Quarter-end: compute net capitalized costs per cost center"] --> B["Estimate PV-10 of proved reserves using 12-month average price"]
    B --> C["Add unevaluated costs and lower of cost or fair value of unproved properties in pool"]
    C --> D["Deduct related income tax effects: ceiling"]
    D --> E{"Net capitalized costs greater than ceiling?"}
    E -- "No" --> F["No write-down"]
    E -- "Yes" --> G["Recognize write-down for the excess; no future reversal"]
```

#### Successful Efforts: Asset-Level Impairment

Proved properties are tested under ASC 360 at the level where cash flows are largely independent (usually the field or a group of fields). The test has two steps:

1. **Recoverability:** Compare the carrying amount with the undiscounted expected future net cash flows (often including risk-adjusted probable and possible reserves where policy permits).
2. **Measurement:** If the carrying amount exceeds the undiscounted cash flows, write the asset down to fair value (often a discounted cash flow estimate).

**Example**

Field B carries USD 60.0m, and its fair value (discounted cash flow) is USD 48.0m.

| Case | Undiscounted cash flows | Outcome |
| --- | --- | --- |
| Recoverable | 65.0 | Passes step 1 (65.0 > 60.0); no impairment, although fair value is below carrying amount |
| Not recoverable | 55.0 | Fails step 1 (55.0 < 60.0); impair to fair value: 60.0 − 48.0 = **12.0** |

Unproved properties are assessed periodically. Individually significant properties are tested individually, and impairment is recognized when, for example, a lease is expected to expire without drilling. Individually insignificant properties are commonly grouped and provided against based on experience.

**Key Points**

- The full cost test is a **discounted, pool-wide** test against current-price reserves, so it can fire when the asset-level successful efforts test does not.
- Successful efforts tests at a **finer unit of account**, so a poor field can be written down even when the portfolio as a whole is healthy.
- US GAAP prohibits reversing either kind of write-down. IFRS differs (see the comparison below).

### Dispositions

**Full cost.** Sale proceeds are normally credited to the cost center's pool without recognizing a gain or loss, unless the sale significantly alters the relationship between capitalized costs and proved reserves. The SEC rule treats a sale of 25% or more of the cost center's proved reserves as significant.

| Case | Reserves sold | Share of cost center (40 MMboe) | Proceeds | Treatment |
| --- | --- | --- | --- | --- |
| A | 6 MMboe | 15% | 30.0 | Credit pool by 30.0 (net capitalized cost falls from 110.0 to 80.0); no gain |
| B | 12 MMboe | 30% | 40.0 | Significant; allocated cost = 110.0 × 30% = 33.0, gain = 40.0 − 33.0 = **7.0** |

```plaintext
Case A (full cost, below threshold):
  Dr Cash                                   30.0
      Cr Oil and gas properties (pool)              30.0

Case B (full cost, significant sale):
  Dr Cash                                   40.0
      Cr Oil and gas properties (allocated cost)    33.0
      Cr Gain on sale                                7.0
```

**Successful efforts.** A gain or loss is generally recognized on the sale of a proved property, measured against that property's carrying amount. Partial interest sales and sales of unproved property can be treated as recoveries of cost where there is significant uncertainty about the consideration [Inference: policy and facts dependent].

### Reserve Estimates, Disclosure and Analytics

Reserve estimates drive DD&A (through the denominator), full cost ceiling tests (through PV-10) and impairment assessments. Key terms:

- **Proved reserves:** Quantities that geoscience and engineering data show with reasonable certainty to be economically producible under existing conditions. The SEC's modernized rules permit reliable technologies in establishing reasonable certainty.
- **Proved undeveloped reserves (PUDs):** Generally must be scheduled for development within five years of booking unless specific circumstances justify a longer period.
- **Standardized measure of discounted future net cash flows:** A disclosure under ASC 932-235 using the same 12-month average price and 10% discount rate, but including income taxes.

Useful analytics:

$$\text{Reserve replacement ratio} = \frac{\text{Reserve additions}}{\text{Production}}$$



$$\text{Finding and development cost} = \frac{\text{Exploration and development costs incurred}}{\text{Reserve additions}}$$



$$\text{DD\&A per unit} = \frac{\text{DD\&A}}{\text{Production}}$$

Analysts compare producers using **EBITDAX** (earnings before interest, taxes, DD&A and exploration expense), which neutralizes the difference between expensed exploration under successful efforts and capitalized exploration under full cost. The capitalized costs and costs-incurred tables in the supplemental disclosures are the main sources for adjusting between the two methods.

### Comparison With IFRS

| Topic | US GAAP and SEC rules | IFRS |
| --- | --- | --- |
| Method choice | Successful efforts or full cost | IFRS 6 lets an entity continue an existing policy, provided IAS 8 paragraph 10 relevance and reliability are met; successful-efforts-like and area-of-interest approaches are common, and a pure full-cost pool may need reconciliation with IFRS 6 reclassification and IAS 36 [Inference: practice varies] |
| Capitalization of G&G | SE: expense; FC: capitalize | Policy choice within IFRS 6 |
| Amortization of exploration costs | Not applicable until proved (SE); FC amortizes the pool with evaluated costs | Exploration and evaluation assets are not amortized until reclassified |
| Impairment | SE: ASC 360 two-step; FC: ceiling test | IAS 36 with exploration-specific indicators, recoverable amount is the higher of fair value less costs of disposal and value in use |
| Reversal | Not permitted | Permitted under IAS 36 for assets other than goodwill, up to the amount that would have been recognized without impairment |
| Reserve pricing basis | 12-month average for SEC reserves and ceiling test | Management's price assumptions for value in use |

### Forensic Accounting Applications

#### Risk Matrix

| Area | Scheme | Indicators |
| --- | --- | --- |
| Dry holes under successful efforts | Dry or uneconomic wells left capitalized past one year | Wells in progress balance growing; no reserve bookings or sanction; repeated "awaiting evaluation" explanations |
| G&G disguised as well costs | Seismic capitalized into well costs under SE | Exploration expense low relative to peers; G&G invoices coded to wells |
| Reserve inflation | Overstated proved reserves lowers DD&A and raises ceiling | Reserve revisions concentrated in the year-end; reserve reports from non-independent engineers; PUDs aged beyond five years |
| Price assumptions | Prices that differ from the 12-month average rule in the ceiling test | Ceiling test inputs not reconcilable to published price indices |
| Unevaluated costs | Parking costs in the excluded pool to avoid amortization or to raise the ceiling | Unevaluated balance rising with no drilling plan; slow transfers to the amortization base |
| Future development costs | Understated costs lower the FC amortization base | Development cost per boe declining against actual spend |
| Cost center definition | Changing cost center boundaries to dilute write-downs | Cost center changes without business rationale |
| Disposals | Credit to the pool without applying the 25% significance test | Large sales with no gain recognized and no significance analysis |
| Capitalized overhead and interest | Overhead, bonuses or non-qualifying interest capitalized | Capitalized G&A growing faster than activity; capitalized interest exceeding eligible cost |
| Hedge effects | Including hedge gains in ceiling test prices improperly | Ceiling test benefits from derivatives not designated or not eligible |
| Asset retirement obligations | Understated ARO | Estimates not updated for well count or abandonment cost inflation |
| Method changes | Switching method to improve results | Change in a year of weak results without a preferability rationale |

**Illustrative public cases (details as publicly reported and approximate)**

- **Shell (2004):** A large downward recategorization of proved reserves led to regulatory action, showing how reserve overstatement affects amortization and impairment.
- **El Paso (2004):** The company announced a substantial downward revision of proved reserves (publicly reported at about 41%), prompting regulatory scrutiny of reserve controls.
- **2015 to 2016:** Many full cost filers recorded large ceiling test write-downs as prices fell, illustrating how the full cost test concentrates impairment in downturns.

#### Core Forensic Procedures

1. **Reconstruct capitalization policy.** Obtain the written policy, map every cost code to capitalized or expensed treatment, and compare against the cost tables in the financial statements.
2. **Trace samples to source.** Agree capitalized costs to authorizations for expenditure, joint interest billings, invoices and well files.
3. **Age exploratory wells.** For successful efforts filers, list wells capitalized more than 12 months, and test for reserve bookings, sanction and drilling or appraisal plans.
4. **Recompute DD&A.** Rebuild the base and reserve denominator by field or cost center, and agree reserve quantities to the independent engineering report.
5. **Recompute the ceiling test.** For full cost filers, rebuild PV-10 from the reserve report using the 12-month average price, then rebuild the ceiling and compare the result with the recorded write-down.
6. **Test reserve integrity.** Assess reserve auditor independence, review PUD aging, examine year-end revisions and reconcile to production and capital spent.
7. **Review unevaluated costs.** Obtain the plan for each unevaluated property, test the timing of transfers to the amortization base, and test for impairment indicators such as lease expiry.
8. **Test dispositions.** Re-perform the significance test, check the pooling entries, and compare against the sale agreement and reserve allocation.
9. **Check capitalized interest and overhead.** Recompute eligible interest and test internal costs against timesheets and project coding.
10. **Normalize across methods.** Convert peers to a common basis (for example, EBITDAX, finding and development cost) before comparing profitability or efficiency.

#### Example: Aged Capitalized Exploratory Wells (SQL)

```sql
-- Flag exploratory wells capitalized for more than 12 months without
-- reserves booked or a development sanction.
-- Table and column names are illustrative; adapt to the entity's ledger.
SELECT w.well_id,
       w.field_id,
       w.drilling_complete_date,
       w.capitalized_cost,
       w.reserves_booked_flag,
       w.sanction_date,
       CURRENT_DATE - w.drilling_complete_date AS days_capitalized
FROM   exploratory_wells w
WHERE  w.status = 'CAPITALIZED_PENDING'
  AND  (CURRENT_DATE - w.drilling_complete_date) > 365
  AND  (w.reserves_booked_flag = FALSE OR w.sanction_date IS NULL)
ORDER  BY w.capitalized_cost DESC;
```

#### Example: Recomputing the Ceiling Test (Python)

```python
import pandas as pd

# Columns (illustrative): cost_center, period, gross_cost, acc_dda,
# deferred_tax_on_costs, pv10, unevaluated_cost, unproved_in_pool_lcfv,
# tax_effect_on_ceiling, reported_writedown
cc = pd.read_csv("cost_centers.csv")

cc["ncc"] = cc["gross_cost"] - cc["acc_dda"] - cc["deferred_tax_on_costs"]
cc["ceiling"] = (cc["pv10"] + cc["unevaluated_cost"]
                 + cc["unproved_in_pool_lcfv"] - cc["tax_effect_on_ceiling"])
cc["expected_writedown"] = (cc["ncc"] - cc["ceiling"]).clip(lower=0)
cc["shortfall"] = cc["expected_writedown"] - cc["reported_writedown"]

# Flag periods where the recomputed write-down exceeds the reported one
flags = cc[cc["shortfall"] > 0.01]
print(flags[["cost_center", "period", "ncc", "ceiling",
             "expected_writedown", "reported_writedown", "shortfall"]])
```

**Output** (illustrative format only; values depend on the data supplied)

```plaintext
  cost_center  period    ncc  ceiling  expected_writedown  reported_writedown  shortfall
0  US-Onshore  2026Q3  110.0    105.0                 5.0                 0.0        5.0
```

A shortfall can arise from legitimate differences in price inputs, tax effects or reserve revisions, so each flag is a lead requiring reconciliation of inputs to the reserve report and the SEC pricing rule, not a conclusion of misstatement. Column names and structure depend on the entity's data and should be adapted accordingly.

#### Control Framework

| Risk | Control | Test |
| --- | --- | --- |
| Capitalization of non-qualifying cost | Cost code mapping approved by accounting policy owner; project authorization | Sample to authorization and invoices; test overhead against timesheets |
| Exploratory well accounting | Quarterly well review by finance and technical staff | Re-perform the one-year assessment; agree to reserve and sanction evidence |
| Reserves | Independent reserve engineer; reserves committee; PUD aging report | Test independence, reconcile reports to booked reserves |
| Ceiling test or asset impairment | Documented model with review by a second preparer | Recompute from reserve report and price source |
| Unevaluated costs | Periodic review of drilling plans and lease expiries | Compare plan to lease schedule; test timing of transfers |
| Disposals | Significance test included in the transaction checklist | Recompute 25% test and entries |
| Method and policy changes | Technical accounting memo; audit committee review | Inspect preferability support and retrospective application |

**Conclusion**

Successful efforts and full cost agree on cash but disagree on timing. Successful efforts pushes exploration failures through earnings at the moment of failure and tests assets at a granular level. Full cost defers those costs into a pool, smooths earnings, and relies on a discounted ceiling test that can trigger sharp, irreversible write-downs when prices fall. Both methods depend heavily on reserve estimates, which drive amortization rates and impairment results. For forensic work, the highest-value procedures are to recompute amortization and impairment from source reserve data, to age capitalized exploratory costs against technical evidence, and to normalize results across methods before comparing companies.

**Related Topics**

- Reserve estimation and classification (SEC definitions, PRMS) and reserve auditing
- Standardized measure of discounted future net cash flows and PV-10 reconciliation
- Asset retirement obligations in oil and gas
- Capitalization of interest and internal costs in extractive industries
- IFRS 6 exploration and evaluation assets and IAS 36 impairment
- Joint operating agreements, joint interest billings and partner audits
- Hedge accounting interactions with ceiling tests
- Oil and gas M&A accounting: asset acquisitions versus business combinations
- Fraud in reserve reporting and analytics for reserve revisions
- Mining exploration cost accounting compared with oil and gas methods