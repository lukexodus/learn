## Accelerated Depreciation and Tax Schemes

### Overview

Accelerated depreciation and statutory tax schemes allow businesses to recognize a disproportionate share of a capital asset's depreciation expense in its early years, front-loading the associated tax shield relative to straight-line depreciation. For Make-or-Buy analysis, these schemes are highly consequential because they can substantially increase the present value of a capital-intensive Make option's after-tax cash flows — and because they are frequently subject to legislative change, current provisions must be verified against up-to-date guidance rather than assumed static.

**Key Points**

- Accelerated depreciation schemes exist primarily as deliberate government tax policy tools to incentivize capital investment, not merely as accounting conventions.
- Statutory bonus depreciation and immediate expensing provisions (such as U.S. Section 179 and Section 168(k)) are subject to frequent legislative revision, phase-in/phase-out schedules, and retroactive changes — figures cited in any analysis should be checked against current law at the time of the decision. [Unverified — as of this content's preparation, published sources present conflicting figures regarding the current bonus depreciation percentage in effect, reflecting an active and recently-changed legislative environment; the applicable rate must be confirmed against current IRS guidance or equivalent authority for the relevant jurisdiction and placed-in-service date before use in any actual analysis.]
- These provisions can shift a Make option's after-tax NPV meaningfully compared to standard MACRS or straight-line schedules, making their correct, current-law treatment a material input rather than a minor refinement.

### U.S. Statutory Schemes: MACRS, Bonus Depreciation, and Section 179

#### Modified Accelerated Cost Recovery System (MACRS)

MACRS is the standard statutory tax depreciation system for most U.S. tangible property, assigning each asset class a prescribed recovery period (e.g., 5-year, 7-year, 15-year property) and applying a prescribed declining-balance-based percentage table (often 200% or 150% declining balance with a switch to straight-line) rather than requiring taxpayers to calculate declining balance schedules from first principles.

**Key Points**

- MACRS asset class lives are prescribed by statute and do not necessarily match the asset's actual economic useful life — a piece of equipment with a 10-year expected economic life might fall into a 7-year MACRS class, for example.
- Because MACRS uses standardized percentage tables rather than a pure formulaic declining balance calculation, analysts should reference the applicable IRS-published MACRS percentage table for the specific asset class rather than attempting to derive the schedule independently.

#### Bonus Depreciation (Section 168(k))

Bonus depreciation allows immediate expensing of a specified percentage of an asset's cost in the year it is placed in service, on top of (or instead of) standard MACRS depreciation for the remaining basis. This provision has undergone substantial legislative change: a scheduled phase-down from 100% was previously enacted, but subsequent legislation (referenced in current sources as the "One Big Beautiful Bill Act," OBBBA) is reported to have restored 100% first-year bonus depreciation for qualifying property acquired after January 19, 2025, reversing the prior phase-down schedule.

**Key Points**

- Given the reported legislative reversal, the specific current bonus depreciation percentage, its effective dates, and its interaction with any class-by-class opt-out elections should be verified directly against current IRS guidance before being used in a live Make-or-Buy analysis, since sources reflect a genuinely volatile and recently-revised statutory environment.
- Bonus depreciation, unlike Section 179, is not limited by the taxpayer's net taxable income for the year and can create or increase a net operating loss, making it usable even for less profitable Make investments in their early years.
- Once an opt-out election is made for a given asset class and tax year under the relevant statutory election mechanism, it is generally irrevocable for that class/year even if the law is subsequently changed to restore a more favorable rate — a modeling and tax-planning trap that should be flagged when scenario-planning around pending or uncertain legislation.

#### Section 179 Immediate Expensing

Section 179 allows a business to elect to immediately expense the cost of qualifying property, up to a statutory dollar limit, rather than depreciating it over time. For 2026, the Section 179 deduction limit for qualifying equipment purchases is $2,560,000, with a phase-out threshold beginning at $4,090,000 of total qualifying property placed in service during the year.

**Key Points**

- Section 179, unlike bonus depreciation, cannot be used to create or increase a net operating loss — it is limited to the taxpayer's net active trade-or-business income for the year, with any excess carried forward to future years.
- Section 179 and bonus depreciation are not mutually exclusive and are commonly used together, with many practitioners applying Section 179 first to specific priority assets (such as those that qualify for 179 but not bonus depreciation, e.g., certain non-residential real property improvements like roofs, HVAC, and security systems) before applying bonus depreciation to the remaining basis.

### UK and Other Jurisdictions: Analogous Schemes

Other jurisdictions maintain their own accelerated capital allowance regimes (e.g., the UK's capital allowances regime, including full expensing or annual investment allowance provisions), which similarly permit accelerated or immediate deduction of qualifying capital expenditure but differ in eligible asset categories, statutory limits, and effective dates.

**Key Points**

- Jurisdiction-specific accelerated depreciation/capital allowance regimes should never be assumed to mirror U.S. provisions in structure, eligible asset classes, or statutory limits — each jurisdiction's current guidance must be consulted independently for cross-border Make-or-Buy comparisons. [Unverified — specific current provisions for non-U.S. jurisdictions were not verified in this content and should be confirmed against the relevant national tax authority's current guidance.]

### Modeling Accelerated Depreciation in Make-or-Buy Analysis

```mermaid
flowchart TD
    A[Capital asset in
Make option] --> B[Determine jurisdiction and
asset class placed-in-service date]
    B --> C[Verify current statutory
depreciation scheme against
official guidance]
    C --> D{Bonus depreciation or
immediate expensing available?}
    D -- Yes, fully eligible --> E[Model full or partial
immediate expensing in
year of acquisition]
    D -- Partial/capped --> F[Model statutory percentage
applied to eligible basis]
    D -- Not available/opted out --> G[Model standard MACRS or
applicable declining balance
schedule]
    E --> H[Compute resulting tax shield
timing and present value]
    F --> H
    G --> H
    H --> I[Incorporate into Make option
after-tax cash flow stream]
```

### Worked Example — Illustrative Impact of Immediate Expensing

**Make option:** $800,000 in qualifying equipment, $T_c = 25\%$, discount rate $r = 8\%$, versus a standard 7-year MACRS schedule.

**Scenario A — Full immediate expensing (illustrative, assuming 100% eligible bonus/Section 179 treatment):**

$$Tax\ Shield_{t=0} = 800{,}000 \times 0.25 = 200{,}000\ (realized\ immediately, no\ discounting\ needed)$$

**Scenario B — Standard MACRS 7-year schedule (illustrative simplified percentages):**

| Year | MACRS % (illustrative) | Depreciation | Tax Shield (25%) | PV Factor (8%) | PV |
| --- | --- | --- | --- | --- | --- |
| 1 | 14.29% | 114,320 | 28,580 | 0.9259 | 26,462 |
| 2 | 24.49% | 195,920 | 48,980 | 0.8573 | 41,999 |
| 3 | 17.49% | 139,920 | 34,980 | 0.7938 | 27,772 |
| 4 | 12.49% | 99,920 | 24,980 | 0.7350 | 18,360 |
| 5 | 8.93% | 71,440 | 17,860 | 0.6806 | 12,157 |
| 6 | 8.92% | 71,360 | 17,840 | 0.6302 | 11,243 |
| 7 | 8.93% | 71,440 | 17,860 | 0.5835 | 10,421 |
| 8 (half-year) | 4.46% | 35,680 | 8,920 | 0.5403 | 4,820 |
| **Total** |  |  |  |  | **153,234** |

**Output**

$$Tax\ Shield\ PV_{Immediate\ Expensing} = \$200{,}000 \qquad Tax\ Shield\ PV_{Standard\ MACRS} \approx \$153{,}234$$

Immediate expensing produces a present value tax shield approximately **$46,766 higher** than the standard 7-year MACRS schedule for the same total depreciable amount, purely from accelerating the tax shield's timing — a substantial improvement to the Make option's after-tax NPV that would be missed entirely by an analyst unaware of, or failing to verify, currently applicable accelerated provisions.

**Key Points**

- This example uses illustrative MACRS percentages for demonstration; actual applicable percentages must be sourced from the current official MACRS percentage tables for the correct asset class and depreciation convention (half-year, mid-quarter, or mid-month).
- The magnitude of the benefit from full immediate expensing versus standard depreciation scales with the asset's cost, the tax rate, and the discount rate — larger, longer-lived assets and higher discount rates amplify the present value advantage of accelerated schemes.

### Common Pitfalls

- **Assuming a specific bonus depreciation percentage without verifying current law**, given the demonstrated volatility and legislative reversals affecting this provision in recent years.
- **Applying Section 179 beyond the taxpayer's net active trade-or-business income limit**, which is not permitted (unlike bonus depreciation, which has no such income limitation).
- **Ignoring the interaction between Section 179 and bonus depreciation**, missing opportunities to sequence the two elections for optimal tax outcomes on qualifying priority assets.
- **Treating an irrevocable opt-out election as reversible** if more favorable legislation is later enacted, when statutory election mechanisms typically lock in the choice for that asset class and tax year.
- **Applying U.S.-specific statutory schemes (Section 179, MACRS, bonus depreciation) to non-U.S. jurisdiction analyses** without verifying the actual applicable local capital allowance or accelerated depreciation regime.

### Conclusion

Accelerated depreciation and statutory tax schemes such as bonus depreciation, Section 179, and MACRS can materially increase the present value of a capital-intensive Make option's after-tax cash flows by front-loading the depreciation tax shield, sometimes into full immediate expensing in the year of acquisition. Because these provisions are subject to frequent legislative change — as illustrated by the demonstrated recent volatility in U.S. bonus depreciation rates — any Make-or-Buy analysis incorporating accelerated depreciation assumptions should explicitly verify the currently applicable statutory rates, limits, and eligibility rules for the relevant jurisdiction and placed-in-service date rather than relying on previously cited figures.

**Related Topics**

- Straight Line and Declining Balance Depreciation
- Depreciation Tax Shield Present Value Calculation
- Depreciation Recapture and Asset Disposal Tax Treatment
- Net Operating Loss Carryforward Treatment
- Net Present Value (NPV) as Primary Decision Criterion
- Jurisdiction-Specific Corporate Tax Rate Considerations
- After-Tax Cash Flow Modeling for Capital Assets