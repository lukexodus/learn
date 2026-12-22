## Science Based Targets and Net Zero Pathways


### Overview

A **science-based target (SBT)** is a greenhouse gas (GHG) emissions reduction target whose scale and timing are consistent with what climate science indicates is necessary to limit global warming to 1.5°C (or, in older frameworks, well-below 2°C) above pre-industrial levels, in line with the Paris Agreement. A **net-zero pathway** is the trajectory by which an organization moves from its baseline emissions to a state where remaining (residual) emissions are small and are counterbalanced by permanent carbon removals.

In supply chain architecture, targets set at the buyer level are only achievable if they cascade through the tiers. A manufacturer's Scope 1 (direct) and Scope 2 (purchased energy) emissions are often a minor share of its footprint. Most emissions sit in **Scope 3**, the indirect value-chain emissions, including purchased goods (Category 1), transport, and product use. Target setting therefore becomes a supply chain design problem, linking corporate ambition to supplier requirements, product footprints, sourcing criteria, and verified data exchange.

**Key Points**

- Targets are expressed per scope (Scope 1, 2, 3) against a **base year**, with near-term milestones and a long-term end state.
- Corporate net zero in the SBTi sense requires deep reductions in the value chain first. Removals address only the residual and do not substitute for decarbonization.
- The SBTi Corporate Net-Zero Standard has recently undergone a major revision, and transition dates apply. Verify current rules directly from the SBTi before committing to a validation route.
- Scope 3 targets depend on supplier action, so supplier engagement, product carbon footprints (PCFs), and procurement mechanisms are part of the target architecture.
- Pathway arithmetic (linear versus compound rates, volume growth, base-year recalculation) frequently causes errors. Explicit formulas and gap analysis reduce them.

### Scientific Foundations

**Temperature and cumulative CO₂.** Global warming responds approximately linearly to cumulative CO₂ emissions, a relationship expressed through the transient climate response to cumulative emissions (TCRE):

$$\Delta T \approx TCRE \times E_{cum}$$

where $\Delta T$ is additional warming and $E_{cum}$ is cumulative net CO₂ emitted. The IPCC Sixth Assessment Report gives a central TCRE of roughly 0.45°C per 1,000 GtCO₂ with a wide uncertainty range. Two consequences matter for target design:

- A finite carbon budget exists for any temperature limit, and it shrinks with each year of emissions. Earlier reductions consume less budget than later ones for the same end state.
- Reaching a stable temperature requires net-zero CO₂ globally, with other GHGs reduced substantially.

**Global scenarios.** IPCC scenarios that limit warming to 1.5°C with no or limited overshoot show global GHG emissions falling by roughly 43% by 2030 and 60% by 2035 relative to 2019, with net-zero CO₂ around the early 2050s. Exact figures depend on the scenario and the report. Corporate pathways are derived from such scenarios, as well as from sector scenarios such as those of the International Energy Agency.

**Why corporate targets use pathways rather than budgets.** Companies do not hold carbon budgets. Frameworks translate global or sector pathways into company-level reduction rates or intensity trajectories using allocation methods, described in the next section.

### Terminology Refresher

| Term | Definition |
| --- | --- |
| Scope 1 | Direct GHG emissions from owned or controlled sources |
| Scope 2 | Indirect emissions from purchased electricity, steam, heat, and cooling |
| Scope 3 | All other indirect value-chain emissions, upstream and downstream (15 categories in the GHG Protocol) |
| Base year | The reference year against which targets and progress are measured |
| Absolute contraction | Target defined as a reduction in total emissions |
| Intensity target | Target defined as emissions per unit of activity or output |
| Near-term target | A target typically set over a 5 to 10 year horizon |
| Long-term target | An end-state target, generally by 2050 or sooner |
| Residual emissions | Emissions that remain after all feasible reductions at the net-zero point |
| Neutralization | Balancing residual emissions with permanent removals of an equivalent amount |
| Beyond value chain mitigation (BVCM) | Climate action outside the company's own inventory, such as funding mitigation or removals |
| Transition plan | A documented plan describing how a company will achieve its targets |

### Target-Setting Methods

| Method | Logic | Typical use |
| --- | --- | --- |
| Absolute Contraction Approach (ACA) | Every company reduces absolute emissions by the same minimum annual rate from the base year | Cross-sector default for Scope 1, 2, and 3 |
| Sectoral Decarbonization Approach (SDA) | Company intensity converges to a sector pathway intensity in a target year | Homogeneous sectors with a defined sector pathway (such as power, cement, steel) |
| Economic intensity | Emissions per unit of value added, maintained or reduced along a defined trajectory | Used in some frameworks for Scope 3 |
| Supplier or customer engagement or alignment | Commitment that a share of suppliers or customers (by emissions) adopt their own validated targets | Scope 3, particularly purchased goods |
| Physical or volume alignment | Alignment of the product or activity mix with a low-carbon reference | Specific activities with defined pathways |

**Absolute contraction (linear form).** For a minimum annual linear reduction rate $r$ applied to base-year emissions $E_0$:

$$E_t = E_0 \left(1 - r \cdot t\right)$$

Legacy SBTi criteria set indicative minimums of about 4.2% per year for a 1.5°C-aligned Scope 1 and 2 target and about 2.5% per year for the minimum Scope 3 ambition [Unverified: verify against the current criteria version].

**Linear versus compound rates.** A total reduction fraction $X$ over $n$ years corresponds to a linear annual rate of $X/n$ of base-year emissions and a compound annual rate of:

$$r_c = 1 - (1-X)^{1/n}$$

A 42% reduction over 10 years is 4.2% per year linearly, but 5.30% per year compounded. A 90% reduction over 30 years is 3.0% per year linearly and 7.39% per year compounded. Confusing the two is a frequent source of misreported ambition.

**Sectoral convergence.** One common form of an intensity convergence pathway sets the company intensity $I_{c,t}$ so that it reaches the sector 2050 intensity $I_{s,T}$ while following the shape of the sector pathway:

$$I_{c,t} = I_{s,T} + \left(I_{c,0} - I_{s,T}\right)\frac{I_{s,t}-I_{s,T}}{I_{s,0}-I_{s,T}}$$

where $I_{c,0}$ is the company base-year intensity and $I_{s,0}$, $I_{s,t}$ are sector intensities in the base year and year $t$ [Inference: published tools may implement the convergence with differing details]. Because intensity pathways permit absolute emissions to grow if output grows, absolute emissions must be monitored alongside intensity.

### The SBTi Corporate Net-Zero Standard

**Legacy structure (versions 1.x).** The first version, published in 2021 and revised in non-substantive updates through version 1.3, required a near-term target (typically 5 to 10 years), a long-term target by 2050 involving at least a 90% reduction in emissions from the base year, and neutralization of residual emissions through permanent removals when the long-term target is reached. Coverage thresholds applied to Scope 1 and 2 and to Scope 3 [Unverified: exact coverage percentages and boundaries should be verified in the version in force].

**Version 2.0.** The following points summarize the final version of the Corporate Net-Zero Standard V2.0 as reported by secondary sources. Confirm each against the SBTi standard text before use in a validation submission.

- The final version was published on 11 June 2026, drawing on updated climate science such as IPCC AR6 and IEA net-zero scenarios, after two public consultations during 2025. [climatepartner](https://www.climatepartner.com/index.php/en/knowledge/blog/sbti-net-zero-standard-v2)
- Companies may continue to use version 1.3.1 and the near-term criteria version 5.3.1 until 31 January 2028, after which new targets must follow version 2, and voluntary validation under version 2 is available from February 2027. A law firm summary likewise states that the standard becomes mandatory from 31 January 2028. The Rödl summary describes the Corporate Net-Zero Standard 2.0 as final and mandatory from 2028-01-31. [watershed](https://watershed.com/en-GB/blog/sbti-cnzs-2)[roedl](https://www.roedl.com/en/insights/science-based-targets-the-new-corporate-net-zero-standard-version-2-0-is-here-our-action-recommendations/)
- Existing near-term targets remain valid until the end of their target period or the mandatory five-year review, whichever comes first. [watershed](https://watershed.com/en-GB/blog/sbti-cnzs-2)
- Requirements are tiered into Category A and Category B companies according to size and geography, with different ambition levels for each. Category A companies must provide a transition plan within 15 months of validation, while for Category B companies net-zero ambition and transition plans are optional. [watershed](https://watershed.com/en-GB/blog/sbti-cnzs-2)[climatepartner](https://www.climatepartner.com/index.php/en/knowledge/blog/sbti-net-zero-standard-v2)
- Targets must be based on the most recent year of emissions using a physical rather than market-based inventory, while market-based instruments can be used to demonstrate progress. [watershed](https://watershed.com/en-GB/blog/sbti-cnzs-2)
- Scope 1, 2, and 3 targets are disclosed separately. Scope 1 options include absolute contraction, sector-specific intensity, and a new asset transition target. [watershed](https://watershed.com/en-GB/blog/sbti-cnzs-2)
- For Scope 2, companies can choose absolute contraction or a low-carbon electricity alignment target tied to a threshold of 0.048 kgCO₂e per kWh, with hourly matching reporting for large electricity users and an absolute target required where annual electricity consumption grows by more than 20%. [watershed](https://watershed.com/en-GB/blog/sbti-cnzs-2)
- For Scope 3, the available target types include absolute reduction, intensity reduction, supplier or customer alignment, volume alignment, and product alignment, and larger companies must cover all major categories that each exceed 5% of Scope 3 emissions. [watershed](https://watershed.com/en-GB/blog/sbti-cnzs-2)
- Scope 1 and 2 footprints are reported annually, with a five-year end-of-cycle report that includes a complete Scope 1 to 3 footprint, and long-term targets are recommended rather than required. [watershed](https://watershed.com/en-GB/blog/sbti-cnzs-2)
- Ongoing emissions are addressed through an integrated framework combining beyond value chain mitigation, removals, and neutralization, with tiered recognition levels, and Category A companies must neutralize 1% of Scope 1 to 3 emissions by 2035, rising to 100% by the net-zero year. [watershed](https://watershed.com/en-GB/blog/sbti-cnzs-2)
- The standard also recognizes "best efforts" so that companies acting in good faith but missing targets can continue on the net-zero trajectory. [watershed](https://watershed.com/en-GB/blog/sbti-cnzs-2)
- The GHG Protocol is revising its corporate, Scope 2, Scope 3, market instruments, and product standards, and SBTi has committed to align with those updates as they are finalized. [watershed](https://watershed.com/en-GB/blog/sbti-cnzs-2)

```mermaid
timeline
    title SBTi Corporate Net-Zero Standard Milestones
    2021 : Version 1.0 published
    2023 : Version 1.1
    2024 : Version 1.2
    2025 : Version 1.3 non-substantive revision, two public consultations on V2
    2026 : Final Version 2.0 published in June
    2027 : Voluntary validation to V2 from February, last date to commit under V1 rules (31 January)
    2028 : New targets must follow V2 after 31 January
```

The dates in the timeline follow secondary sources and should be verified against the SBTi's own publications.

### Net-Zero Pathway Architecture

A corporate net-zero pathway has four structural parts:

1. **Baseline.** A defined base year and boundary (consolidation approach, scopes, categories, GHG gases covered).
2. **Near-term trajectory.** Milestones, typically over 5 to 10 years, with ambition set per scope.
3. **Long-term trajectory.** A path to the deep-decarbonization end state, with residual emissions limited to what cannot feasibly be eliminated.
4. **Neutralization and ongoing responsibility.** Permanent removals that balance residual emissions at the net-zero point, with interim responsibility for emissions that persist on the way.

**Net-zero condition.** At the target year $T$:

$$E_{residual,T} - R_{permanent,T} \le 0$$

where $E_{residual,T}$ is residual gross emissions and $R_{permanent,T}$ is the quantity of durable removals. Under the legacy standard, $E_{residual,T} \le 0.10\,E_0$. Version 2.0 revises how long-term targets and residual treatment work, so verify the quantitative treatment in the applicable version.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 360" width="940" height="360" role="img" aria-labelledby="t3">
<title id="t3">Net-Zero Pathway: Illustrative Corporate Emissions Trajectory (svg_diagram)</title>
<rect x="0" y="0" width="940" height="360" fill="#ffffff" stroke="#e5e7eb" />
<text x="470" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111827">Net-Zero Pathway: Illustrative Corporate Emissions Trajectory (svg_diagram)</text>
<text x="210" y="52" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1d4ed8">Near-term (base year to 2030)</text>
<text x="600" y="52" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#15803d">Long-term (2030 to 2050)</text>
<line x1="80" y1="60" x2="340" y2="60" stroke="#1d4ed8" stroke-width="2" />
<line x1="345" y1="60" x2="860" y2="60" stroke="#15803d" stroke-width="2" />
<line x1="80" y1="80" x2="880" y2="80" stroke="#e5e7eb" />
<line x1="80" y1="190" x2="880" y2="190" stroke="#e5e7eb" />
<line x1="80" y1="300" x2="880" y2="300" stroke="#6b7280" stroke-width="1.5" />
<line x1="80" y1="80" x2="80" y2="300" stroke="#6b7280" stroke-width="1.5" />
<text x="72" y="84" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">500k</text>
<text x="72" y="194" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">250k</text>
<text x="72" y="304" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0</text>
<text x="30" y="190" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151" transform="rotate(-90 30 190)">tCO2e per year</text>
<line x1="80" y1="80" x2="860" y2="80" stroke="#9ca3af" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="500" y="74" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#6b7280">Flat baseline (no action)</text>
<polyline points="80,80 210,109 340,139 470,174 600,208 730,243 860,278" fill="none" stroke="#1d4ed8" stroke-width="3" />
<circle cx="80" cy="80" r="4" fill="#1d4ed8" />
<circle cx="210" cy="109" r="4" fill="#1d4ed8" />
<circle cx="340" cy="139" r="4" fill="#1d4ed8" />
<circle cx="470" cy="174" r="4" fill="#1d4ed8" />
<circle cx="600" cy="208" r="4" fill="#1d4ed8" />
<circle cx="730" cy="243" r="4" fill="#1d4ed8" />
<circle cx="860" cy="278" r="4" fill="#b45309" />
<text x="92" y="100" font-family="Arial, sans-serif" font-size="11" fill="#111827">500,000</text>
<text x="352" y="132" font-family="Arial, sans-serif" font-size="11" fill="#111827">366,500 (73.3%)</text>
<text x="872" y="270" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#b45309">50,000 residual (10%)</text>
<rect x="846" y="278" width="28" height="22" fill="#fde68a" stroke="#b45309" />
<text x="840" y="292" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#b45309">neutralized with permanent removals</text>
<text x="80" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">2020</text>
<text x="210" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">2025</text>
<text x="340" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">2030</text>
<text x="470" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">2035</text>
<text x="600" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">2040</text>
<text x="730" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">2045</text>
<text x="860" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">2050</text>
<text x="470" y="346" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#6b7280">Illustrative total of Scope 1, 2, and 3 emissions for the worked example in this document</text>
</svg>

### Scope-Specific Considerations

| Scope | Primary levers | Target design considerations |
| --- | --- | --- |
| Scope 1 | Process efficiency, electrification, fuel switching, process redesign, asset retirement | Asset lifetimes and capital cycles drive the feasible pace. Asset-specific plans may suit capital-intensive operators. |
| Scope 2 | Efficiency, on-site generation, renewable electricity procurement, grid-aligned sourcing | Location-based and market-based accounting give different values. Instrument quality and temporal and geographic matching affect credibility. |
| Scope 3 upstream (such as Category 1) | Supplier engagement, supplier targets, product redesign, material substitution, recycled content | Largely outside direct control. Depends on supplier data quality and product-level footprints. |
| Scope 3 downstream (such as use of sold products) | Product efficiency, design for energy performance, customer engagement | Use-phase scenarios and grid assumptions strongly influence the result. |

**Scope 3 category materiality.** A screening step ranks categories by share of Scope 3 emissions. Categories above a materiality threshold must be covered, while low-impact or low-influence activities may be excluded under defined rules.

**Alignment-type targets.** Supplier-alignment targets commit that suppliers representing a stated share of emissions will adopt validated targets by a set date. Coverage is calculated as:

$$C = \frac{\sum_{s \in V} E_s}{E_{cat1}}$$

where $V$ is the set of suppliers with validated targets and $E_s$ is the Category 1 emissions allocated to supplier $s$.

### Ongoing Emissions, Neutralization, and Removals

| Element | Description | Quality considerations |
| --- | --- | --- |
| Neutralization | Permanent removal and storage balancing residual emissions at the net-zero point | Durability, measurement, additionality, avoidance of double counting |
| Interim removals and beyond value chain mitigation | Climate action before the net-zero point | Must not be used to delay value-chain reductions |
| Emissions avoidance credits | Credits for avoided emissions elsewhere | Generally do not count toward in-inventory reductions |

**Removal quality dimensions.** Permanence (storage duration and reversal risk), measurability, additionality, and net accounting (including lifecycle emissions of the removal activity) differ widely between removal types. Biological removals (afforestation, soil carbon) and engineered removals (direct air capture with storage, bioenergy with carbon capture and storage) have different permanence and cost profiles.

### Worked Example: Pathway and Gap Analysis

**Scenario.** A manufacturer has a 2020 base year with Scope 1 and 2 emissions of 50,000 tCO₂e and Scope 3 emissions of 450,000 tCO₂e. Assumed targets: Scope 1 and 2 reduced by 4.2% of base-year emissions per year, Scope 3 by 2.5% of base-year emissions per year to 2030, and a 90% total reduction from the base year by 2050 on each scope. The 2030 to 2050 segment is interpolated linearly. These assumptions are illustrative and do not represent an SBTi validation outcome.

```python
BASE_YEAR, NT_YEAR, LT_YEAR = 2020, 2030, 2050
BASE = {"scope12": 50_000.0, "scope3": 450_000.0}    # tCO2e
RATE = {"scope12": 0.042, "scope3": 0.025}             # linear annual rate vs. base-year emissions
LT_REDUCTION = 0.90                                    # long-term cut vs. base year

def target(scope, year):
    e0 = BASE[scope]
    nt = e0 * (1 - RATE[scope] * (NT_YEAR - BASE_YEAR))
    lt = e0 * (1 - LT_REDUCTION)
    if year <= NT_YEAR:
        return e0 * (1 - RATE[scope] * (year - BASE_YEAR))
    return nt + (lt - nt) * (year - NT_YEAR) / (LT_YEAR - NT_YEAR)

print(f"{'Year':<6}{'Scope 1+2':>11}{'Scope 3':>11}{'Total':>11}{'% of base':>11}")
base_total = sum(BASE.values())
for y in range(2020, 2051, 5):
    s12, s3 = target("scope12", y), target("scope3", y)
    print(f"{y:<6}{s12:>11,.0f}{s3:>11,.0f}{s12+s3:>11,.0f}{100*(s12+s3)/base_total:>11.1f}")

# Gap analysis against 2025 actuals
ACTUAL_2025 = {"scope12": 38_000.0, "scope3": 420_000.0}
print()
print(f"{'Scope':<10}{'2025 path':>11}{'2025 actual':>13}{'Gap':>9}{'2030 target':>13}{'Req. cut/yr':>13}{'Req. CAGR %':>13}")
for sc in ("scope12", "scope3"):
    path25 = target(sc, 2025); act = ACTUAL_2025[sc]; t30 = target(sc, 2030)
    req_abs = (act - t30) / 5
    req_cagr = 1 - (t30 / act) ** (1 / 5)
    print(f"{sc:<10}{path25:>11,.0f}{act:>13,.0f}{act-path25:>+9,.0f}{t30:>13,.0f}{req_abs:>13,.0f}{100*req_cagr:>13.2f}")

# Cumulative emissions along the pathway vs. flat baseline (trapezoid on annual values)
yrs = list(range(2020, 2051))
tot = [target("scope12", y) + target("scope3", y) for y in yrs]
cum = sum((tot[i] + tot[i+1]) / 2 for i in range(len(tot) - 1))
flat = base_total * (len(yrs) - 1)
print()
print(f"Cumulative 2020-2050 along pathway: {cum:,.0f} tCO2e vs flat baseline {flat:,.0f} tCO2e ({100*cum/flat:.1f}%)")
print(f"Residual in 2050: {tot[-1]:,.0f} tCO2e (neutralization requirement)")
print(f"Compound-equivalent rates: 42% in 10y = {100*(1-(0.58)**(1/10)):.2f}%/yr; 90% in 30y = {100*(1-(0.10)**(1/30)):.2f}%/yr")
```

**Output**

```text
Year    Scope 1+2    Scope 3      Total  % of base
2020       50,000    450,000    500,000      100.0
2025       39,500    393,750    433,250       86.7
2030       29,000    337,500    366,500       73.3
2035       23,000    264,375    287,375       57.5
2040       17,000    191,250    208,250       41.6
2045       11,000    118,125    129,125       25.8
2050        5,000     45,000     50,000       10.0

Scope       2025 path  2025 actual      Gap  2030 target  Req. cut/yr  Req. CAGR %
scope12        39,500       38,000   -1,500       29,000        1,800         5.26
scope3         393,750      420,000  +26,250       337,500       16,500         4.28

Cumulative 2020-2050 along pathway: 8,497,500 tCO2e vs flat baseline 15,000,000 tCO2e (56.6%)
Residual in 2050: 50,000 tCO2e (neutralization requirement)
Compound-equivalent rates: 42% in 10y = 5.30%/yr; 90% in 30y = 7.39%/yr
```

**Interpretation**

- Scope 1 and 2 are 1,500 tCO₂e ahead of the 2025 path, so no acceleration is needed beyond the planned rate, though 1,800 tCO₂e of annual absolute reduction must still be sustained through 2030.
- Scope 3 is 26,250 tCO₂e behind the 2025 path. Closing the gap by 2030 requires 16,500 tCO₂e per year of absolute reduction, a 4.28% compound annual decline from the 2025 actual, against the 2.5% linear rate in the original path. Scope 3 shortfalls typically require supplier-side action, not internal measures.
- Cumulative emissions along the pathway are about 56.6% of those of a flat baseline. Because temperature depends on cumulative emissions, the timing of reductions matters in addition to the end state.
- The 50,000 tCO₂e residual in 2050 sets the scale of neutralization demand, which is a procurement and financing item in its own right.

### Target Cascade in the Supply Chain

A buyer's Scope 3 target translates into supplier requirements. If the buyer plans to reduce Category 1 emissions by a fraction $X$ while the volume of purchased goods grows by a fraction $g$, the average supplier emission intensity must fall by:

$$1 - \frac{1-X}{1+g}$$

For $X = 25\%$ and $g = 20\%$, the required intensity reduction is $1 - 0.75/1.20 = 37.5\%$. Growth therefore raises the burden on suppliers substantially.

```mermaid
flowchart TD
    A["Corporate net-zero ambition and target boundary"] --> B["Scope 3 category screening and materiality"]
    B --> C["Category 1 target type: absolute, intensity, or supplier alignment"]
    C --> D["Supplier segmentation by emissions share and influence"]
    D --> E["Supplier requirements: disclosure, targets, PCFs"]
    E --> F["Data exchange: supplier-specific emissions and PCFs"]
    F --> G["Progress tracking: volume vs intensity decomposition"]
    G --> H{"On path?"}
    H -->|"yes"| I["Annual reporting and verification"]
    H -->|"no"| J["Corrective actions: sourcing criteria, co-investment, design change"]
    J --> E
    I --> K["Five-year review and target update"]
    K --> B
```

**Supply chain mechanisms that support target delivery**

| Mechanism | Role in target delivery |
| --- | --- |
| Supplier-specific data and PCFs | Replace spend-based or average-data estimates so that supplier improvements appear in reported Scope 3 |
| Supplier alignment targets | Provide an accountable route for emissions outside direct control |
| Sourcing criteria and scorecards | Link award decisions to supplier decarbonization performance |
| Co-investment and finance | Fund capital-intensive abatement at suppliers |
| Product redesign and material substitution | Reduce embodied emissions at the design stage |
| Internal carbon price | Embeds carbon cost in investment and sourcing decisions |
| Low-carbon material offtake | Provides demand certainty for decarbonized production |

### Transition Planning and Governance

A credible transition plan connects targets to funded actions.

| Component | Content |
| --- | --- |
| Baseline and trajectory | Base year, boundary, pathway by scope |
| Decarbonization levers | Quantified actions with abatement, timing, cost, and dependencies (a marginal abatement cost curve is a typical tool) |
| Capital allocation | Capex and opex commitments aligned with the trajectory |
| Value chain engagement | Supplier and customer programs, requirements, and incentives |
| Governance | Board oversight, executive accountability, incentive linkage |
| Risk and dependency | Technology readiness, energy and material availability, policy assumptions |
| Neutralization strategy | Planned removals, quality criteria, sourcing, and timing |
| Reporting and verification | KPIs, assurance, disclosure cadence |

**Typical governance elements:** a board or committee with climate oversight, a named executive owner, integration of climate KPIs into executive remuneration, a cross-functional steering group (procurement, operations, engineering, finance, legal, sustainability), and a documented process for base-year recalculation.

### Inventory, Validation, and Recalculation

- **Base-year recalculation.** A recalculation policy handles structural changes (acquisitions, divestments, outsourcing), methodology changes, and error corrections. Policies commonly define a significance threshold, often around 5% of base-year emissions, above which recalculation is triggered [Unverified: verify the threshold in the applicable SBTi or GHG Protocol guidance].
- **Validation.** Targets are submitted to the SBTi for assessment against the criteria in force. Under the revised standard, validation operates in cycles with periodic reviews rather than as a single event.
- **Reporting cadence.** Annual reporting of progress, with fuller multi-scope reporting at intervals.
- **Assurance.** Independent verification of emissions data supports target credibility.
- **Accounting standard alignment.** Revisions underway to GHG Protocol standards (including Scope 2, Scope 3, and market instruments) may change measurement rules for targets [Unverified: timing and content of final revisions].

### Related Frameworks and Interoperability

| Framework | Relationship to science-based targets and net zero |
| --- | --- |
| GHG Protocol standards | Provide inventory methodology that underpins targets |
| ISO 14068-1 | Carbon neutrality requirements, with a management hierarchy that prioritizes reductions over compensation |
| ISO net zero guidelines (IWA 42) | International workshop agreement on net-zero principles |
| SBTi sector guidance and tools | Provide sector pathways and tools for specific industries |
| SBTi financial institutions framework | Applies to financed emissions of banks, insurers, and investors |
| Disclosure regimes (ISSB IFRS S2, EU CSRD/ESRS E1, CDP, and national regimes) | Require or encourage disclosure of targets, transition plans, and progress [Unverified: current scope and timing of specific regimes] |
| Product-level standards (ISO 14067, GHG Protocol Product Standard, PACT, Catena-X) | Supply product-level data that supports Scope 3 targets |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Confusing linear and compound rates | Misstated ambition | State the method explicitly and show both |
| Ignoring volume growth when cascading targets | Suppliers face an unrealistic intensity requirement or buyers miss targets | Model activity growth in the cascade formula |
| Relying on spend-based Scope 3 estimates | Reported emissions do not respond to supplier action | Move key suppliers to supplier-specific data |
| Using removals or credits to offset incomplete reductions | Weak credibility, noncompliance with net-zero criteria | Treat removals as neutralization of residual emissions only |
| Inconsistent base-year or boundary changes | Distorted progress | Apply a documented recalculation policy |
| Mixing location-based and market-based Scope 2 | Inconsistent trends and target tests | Separate them, and follow the basis required by the framework in force |
| Targets without funded plans | Missed milestones | Tie targets to capital plans and governance |
| Treating reduction in reported figures as real-world reduction | Reductions due to supplier switching, outsourcing, or reclassification | Track real-world change separately from accounting shifts |
| Missing transition dates | Invalid or expiring targets | Track the review trigger and version deadlines |
| Overlooking supplier capacity | Non-response or poor data | Use graduated requirements and enablement support |

**Conclusion**

Science-based targets and net-zero pathways give organizations an externally referenced way to align corporate ambition with climate science. The arithmetic of pathways, the structure of the standard in force, and the way ambition cascades through supplier tiers determine whether targets are achievable. Because most emissions lie in the value chain, targets only translate into reductions when supplier data, product footprints, sourcing decisions, and funding mechanisms are designed to carry them. The SBTi standard is in a transition period, so teams should confirm the rules, dates, and quantitative requirements that apply to them before committing to a validation route.

**Related Topics**

- Scope 3 Category Screening and Materiality Assessment
- Absolute Contraction and Sectoral Decarbonization Approaches
- Supplier Alignment Targets and Engagement Coverage
- Transition Plan Design and Marginal Abatement Cost Curves
- Scope 2 Accounting: Location-Based, Market-Based, and Hourly Matching
- Carbon Removal Quality and Neutralization Strategy
- Beyond Value Chain Mitigation
- Base-Year Recalculation and Inventory Governance
- Internal Carbon Pricing
- GHG Protocol Standards Revision
- Climate Disclosure Regimes and Target Reporting
- Product Carbon Footprint Exchange for Scope 3 Tracking