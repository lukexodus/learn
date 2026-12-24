## Base Year, Recalculation and Uncertainty


### Definition and Scope

A **base year** is a specific historical period against which an organization's GHG emissions are tracked over time, and against which reduction targets are usually measured. **Base year recalculation** is the process of restating base year emissions (and the intervening time series) when the organization or its methods change in ways that would otherwise make comparisons misleading. **Uncertainty** is a quantitative or qualitative expression of how far a reported figure may differ from the true value, owing to imperfect data, factors, and models.

| Concept | Purpose | Main Source of Guidance |
| --- | --- | --- |
| Base year | Anchor for tracking performance and setting targets | GHG Protocol Corporate Standard (Chapter 5), Scope 3 Standard, ISO 14064-1 |
| Recalculation policy | Keeps comparisons consistent when structure, methods, or data change | GHG Protocol Corporate Standard (Chapter 5) |
| Significance threshold | Organization-defined cut-off above which a change triggers recalculation | Set in the organization's recalculation policy |
| Uncertainty assessment | Characterizes reliability and guides data-quality priorities | GHG Protocol Corporate Standard (Chapter 7), GHG Protocol uncertainty guidance, IPCC 2006 Guidelines (Volume 1, Chapter 3), ISO 14064-1 |

In a **Digital Maturity and Sustainability** context, these topics govern the integrity of the emissions time series. Without effective-dated organizational data, versioned emission factors, and a documented restatement workflow, a company cannot show whether emissions fell because of real actions or because of boundary and method changes.

### Why a Base Year Matters

The basic performance measure is the relative change between a reporting year $t$ and the base year $b$:

$$\Delta_t = \frac{E_t - E_b}{E_b}$$

The measure is only meaningful if $E_t$ and $E_b$ are calculated on a **consistent basis**: the same organizational boundary, the same operational boundary, and comparable methods. Recalculation adjusts $E_b$ (and other historical years) so that the comparison reflects real performance and not structural or methodological artefacts.

### Selecting a Base Year

#### Selection Criteria

- **Verifiable data:** The year must have emissions data that can be documented and, ideally, verified.
- **Representativeness:** Avoid anomalous years (for example, major plant outages, economic shocks, or pandemic-affected operations) unless adjusted or averaged.
- **Completeness:** Cover all relevant scopes and categories, or document gaps explicitly.
- **Stability:** Prefer a year that reflects an organizational structure the company expects to retain, which reduces future recalculations.
- **Alignment with target frameworks:** Many target programs set their own conditions on the base year.
- **Documentation:** State and justify the choice publicly, because the GHG Protocol requires disclosure of the reasons for choosing the base year.

#### Base Year Approaches

| Approach | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **Fixed single year** | One historical year held constant, with recalculation as needed | Simple, transparent, strong comparability | Can become unrepresentative as the company changes |
| **Multi-year average** | Average of consecutive years (for example, three) | Smooths one-off anomalies | Needs data for several years |
| **Rolling base year** | The base year moves forward (for example, compares to the previous year or previous period) | Always reflects current structure | Weakens long-run comparability and makes cumulative progress harder to show |
| **Target base year** | The year used to set and measure a specific target, which may differ from the inventory base year | Aligns targets with the latest data | Needs clear separation from the inventory base year, plus disclosure |

#### Scope 3 Considerations

Scope 3 data is often unavailable for earlier years. Organizations may set a Scope 3 base year later than the Scope 1 and 2 base year, and may improve Scope 3 data quality over time (which in turn can trigger recalculation). The GHG Protocol Scope 3 Standard sets separate guidance for Scope 3 base year selection and recalculation.

### Base Year Recalculation

#### What Triggers Recalculation

| Trigger | Examples | Typical Treatment |
| --- | --- | --- |
| **Structural changes** | Mergers, acquisitions, divestments, outsourcing, insourcing | Recalculate to include or exclude the affected activities across the time series |
| **Methodology changes** | Better calculation approach, move from spend-based to supplier-specific data, improved emission factors or activity data, change of GWP values | Recalculate when the change is significant and applied consistently to all years |
| **Error discovery** | Discovery of significant calculation or data errors | Correct the base year and affected years |
| **Boundary changes** | Change of consolidation approach, new categories or scopes included | Recalculate or disclose, depending on whether past data can be built |

#### What Does Not Trigger Recalculation

- **Organic growth or decline:** Changes in production output, product mix, or business activity levels in units the company owns or controls.
- **Opening or closing of operations as part of normal growth** [verify how the standard and your target framework treat new operations that did not exist in the base year].
- **Changes in emissions that reflect real performance**, such as efficiency improvements or fuel switching.

#### Significance Threshold

The GHG Protocol requires organizations to set and disclose a **significance threshold** in their recalculation policy, but it does not prescribe a number. Practice varies, and thresholds should be justified.

- Application can be **individual** (each change tested separately) or **cumulative** (the net or absolute sum of changes tested together).
- A common test compares the change with the base year total:

$$\frac{\left|\Delta E_{b}\right|}{E_{b}} \ge \tau$$

where $\Delta E_b$ is the change in base year emissions caused by the event and $\tau$ is the threshold.

- Published corporate policies illustrate the range. One company policy defines a significant change as a 5% change in total emissions, while another applies a 1% threshold per reported indicator.
- The significance threshold for recalculation is different from the materiality threshold used in assurance. Keep them separate in policy documents.

#### Recalculation Workflow

```mermaid
flowchart TD
    A["Event or finding identified"] --> B{"Type of change"}
    B -- "Organic growth, output or product mix change" --> N["No recalculation: reflect in current year"]
    B -- "Structural, methodology, boundary change, or error" --> C{"Data available to restate the base year?"}
    C -- "No" --> D["Document limitation, disclose, consider approximation or boundary note"]
    C -- "Yes" --> E{"Impact at or above significance threshold (individual or cumulative)?"}
    E -- "No" --> F["No recalculation: log event and estimated impact"]
    E -- "Yes" --> G["Recalculate base year and affected time series, adjust target level"]
    G --> H["Review, assure, and disclose reason, effect, and approach"]
    D --> H
    F --> I["Re-test cumulatively at next reporting cycle"]
```

#### Mechanics

1. **Identify the change** and the period to which it applies.
2. **Quantify the effect on each historical year**, not only the base year. A consistent time series requires all comparison years to be restated on the same basis.
3. **Apply consistently:** If a methodology change is adopted, use it for all years where data allow. If historical data are not available, document the limitation.
4. **Time-weight structural changes in the current year:** Report acquired operations from the date of acquisition (or as the standard prescribes) and restate earlier years on a like-for-like basis. [Verify treatment of operations that did not exist in the base year, and any pro-rating rules.]
5. **Adjust targets:** If the target is expressed as a percentage reduction $r$, the absolute target level moves with the recalculated base:

$$T' = (1 - r)\,E_b'$$

For intensity targets, recalculate the denominator (for example revenue or production) on the same boundary basis.

#### Recalculated Base Year

$$E_b' = E_b + \sum_{k} \Delta_k$$

where $\Delta_k$ are the adjustments for each qualifying change $k$ (structural, methodological, error).

**Example**

An organization's 2019 base year emissions are 100,000 tCO₂e. Its 2025 emissions are 98,000 tCO₂e, and that figure includes a company acquired in 2024. The significance threshold is 5%. Three events affect the base year:

- Acquisition of an entity whose 2019 emissions were 12,000 tCO₂e.
- A methodology improvement that raises 2019 Scope 3 emissions by 3,000 tCO₂e (and is already applied to 2025).
- An error correction that lowers 2019 emissions by 500 tCO₂e.

The organization has a 30% reduction target by 2030.

```python
base_year, base_emissions = 2019, 100_000.0
current_year, current_emissions = 2025, 98_000.0   # includes the acquired entity
threshold = 0.05                                    # organization-defined significance threshold
target_reduction = 0.30

changes = {
    "Acquisition (structural)": 12_000.0,
    "Methodology improvement": 3_000.0,
    "Error correction": -500.0,
}

for name, delta in changes.items():
    print(f"Change: {name}: {delta:+,.1f} tCO2e ({delta / base_emissions:.1%} of base)")

cumulative = sum(changes.values())
print(f"Cumulative net change: {cumulative:+,.1f} tCO2e ({cumulative / base_emissions:.1%} of base)")

triggered = (
    any(abs(d) / base_emissions >= threshold for d in changes.values())
    or abs(cumulative) / base_emissions >= threshold
)
print(f"Recalculation triggered: {triggered}")

recalculated_base = base_emissions + cumulative if triggered else base_emissions
print(f"Recalculated base year emissions ({base_year}): {recalculated_base:,.1f} tCO2e")

print(f"Change vs original base: {(current_emissions - base_emissions) / base_emissions:.1%}")
print(f"Change vs recalculated base: {(current_emissions - recalculated_base) / recalculated_base:.1%}")

print(f"Target level original: {base_emissions * (1 - target_reduction):,.1f} tCO2e")
print(f"Target level recalculated: {recalculated_base * (1 - target_reduction):,.1f} tCO2e")
```

**Output**

```text
Change: Acquisition (structural): +12,000.0 tCO2e (12.0% of base)
Change: Methodology improvement: +3,000.0 tCO2e (3.0% of base)
Change: Error correction: -500.0 tCO2e (-0.5% of base)
Cumulative net change: +14,500.0 tCO2e (14.5% of base)
Recalculation triggered: True
Recalculated base year emissions (2019): 114,500.0 tCO2e
Change vs original base: -2.0%
Change vs recalculated base: -14.4%
Target level original: 70,000.0 tCO2e
Target level recalculated: 80,150.0 tCO2e
```

**Key Points**

- Without recalculation, the comparison would show only a 2.0% decline, because the acquisition added emissions to the current year but not to the base. After restating the base on a like-for-like basis, the decline is 14.4%.
- The percentage target is unchanged, but the absolute target level moves from 70,000 to 80,150 tCO₂e. Disclose the change clearly so that stakeholders can see that the ambition was preserved and not relaxed.
- The acquisition alone (12.0%) exceeds the threshold. The methodology change (3.0%) and the error correction (0.5%) would not trigger recalculation on their own, but together with the acquisition they are restated consistently.

Base year recalculation effect (svg_diagram):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="100%" role="img" aria-label="Bar chart comparing original base year emissions of 100,000, recalculated base year of 114,500 with adjustments, and current year emissions of 98,000">
<rect width="760" height="420" fill="#ffffff" stroke="#d1d5db" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Base Year Recalculation Effect (svg_diagram)</text>
<line x1="80" y1="60" x2="80" y2="330" stroke="#374151" stroke-width="2" />
<line x1="80" y1="330" x2="720" y2="330" stroke="#374151" stroke-width="2" />
<text transform="rotate(-90 30 195)" x="30" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">tCO2e</text>
<rect x="130" y="146.7" width="110" height="183.3" fill="#93c5fd" stroke="#1d4ed8" />
<text x="185" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">100,000</text>
<text x="185" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">2019 base (original)</text>
<rect x="300" y="146.7" width="110" height="183.3" fill="#93c5fd" stroke="#1d4ed8" />
<rect x="300" y="120.1" width="110" height="26.6" fill="#fdba74" stroke="#b45309" />
<text x="355" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">114,500</text>
<text x="355" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7c2d12">+14,500 adjustments</text>
<text x="355" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">2019 base (recalculated)</text>
<rect x="470" y="150.3" width="110" height="179.7" fill="#86efac" stroke="#15803d" />
<text x="525" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">98,000</text>
<text x="525" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">2025 (incl. acquisition)</text>
<line x1="130" y1="146.7" x2="580" y2="146.7" stroke="#6b7280" stroke-width="1" stroke-dasharray="4 4" />
<text x="640" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">vs original base: -2.0%</text>
<text x="640" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">vs recalculated base: -14.4%</text>
<text x="380" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Blue: original base. Orange: structural, methodological, and error adjustments. Green: current year.</text>
</svg>

#### Recalculation Policy Contents

A policy should state:

- The base year (or target base year) and why it was chosen.
- The organizational and operational boundaries, and the consolidation approach.
- The types of change that trigger recalculation, and the types that do not.
- The significance threshold, how it is applied (individual or cumulative), and its rationale.
- Which years are restated (base year, intervening years, or all comparative years).
- Handling when historical data are unavailable (approximations, disclosure, or exclusion).
- Roles and approvals (who proposes, reviews, and signs off), and how the effect is disclosed.
- Rules for emission factor updates and GWP changes (for example, update all years together at defined intervals).

### Uncertainty

#### Types of Uncertainty

The GHG Protocol distinguishes three broad types:

| Type | Description | Examples |
| --- | --- | --- |
| **Parameter uncertainty** | Imprecision in data inputs | Meter error, estimation of activity data, emission factor variability |
| **Scenario uncertainty** | Uncertainty from methodological choices | Allocation rules, boundary choices, choice of GWP set, market- versus location-based electricity |
| **Model uncertainty** | Imperfect representation of reality in the calculation model | Simplified emission factors, spend-based models, extrapolation |

Uncertainty is not the same as inaccuracy or error. A figure can be uncertain and still unbiased, and an organization can reduce uncertainty by better data, methods, and verification.

#### Quantification Approaches

**Approach 1: Error propagation (analytical)**

Following IPCC and GHG Protocol conventions, uncertainty is typically expressed as the half-width of a 95% confidence interval divided by the mean (a relative figure). For independent inputs:

- Product of terms (activity data $A$ and emission factor $EF$):

$$U_E = \sqrt{U_A^2 + U_{EF}^2}$$

- Sum of sources $E_i$ with relative uncertainties $U_i$:

$$U_{total} = \frac{\sqrt{\sum_i (U_i E_i)^2}}{\left|\sum_i E_i\right|}$$

Approach 1 is approximate. It assumes independence, roughly symmetric distributions, and moderate uncertainties (large uncertainties and strong skew reduce accuracy). Correlated inputs (for example the same emission factor reused across sources) need explicit treatment.

**Approach 2: Monte Carlo simulation**

Assign probability distributions to inputs, sample repeatedly, and compute the distribution of the output. This handles skewed distributions, correlations, and nonlinear models, but it needs more modelling effort and documentation of assumptions.

**Qualitative approaches**

Where quantitative data is limited, use data quality indicators (technological, temporal, and geographical representativeness, completeness, and reliability) and a documented rating scheme to describe confidence and rank improvement opportunities.

**Example**

An inventory has four sources. Uncertainties are expressed as relative 95% confidence half-widths.

```python
import math

sources = [
    # name, emissions (tCO2e), activity data uncertainty, emission factor uncertainty (relative)
    ("Natural gas combustion", 4000, 0.03, 0.05),
    ("Purchased electricity", 3000, 0.02, 0.10),
    ("Fleet fuel", 1000, 0.05, 0.04),
    ("Purchased goods (spend-based)", 20000, 0.10, 0.60),
]

def variance(e, ua, uef):
    return (e ** 2) * (ua ** 2 + uef ** 2)

def combine(subset):
    e_tot = sum(s[1] for s in subset)
    var = sum(variance(s[1], s[2], s[3]) for s in subset)
    return e_tot, math.sqrt(var), var

e12, sd12, _ = combine(sources[:3])
print(f"Scope 1 and 2: {e12:,.0f} +/- {sd12:,.1f} tCO2e ({sd12 / e12:.1%})")

e_all, sd_all, var_all = combine(sources)
print(f"Total with Scope 3 estimate: {e_all:,.0f} +/- {sd_all:,.1f} tCO2e ({sd_all / e_all:.1%})")

for name, e, ua, uef in sources:
    print(f"Variance share, {name}: {variance(e, ua, uef) / var_all:.1%}")
```

**Output**

```text
Scope 1 and 2: 8,000 +/- 390.0 tCO2e (4.9%)
Total with Scope 3 estimate: 28,000 +/- 12,171.8 tCO2e (43.5%)
Variance share, Natural gas combustion: 0.0%
Variance share, Purchased electricity: 0.1%
Variance share, Fleet fuel: 0.0%
Variance share, Purchased goods (spend-based): 99.9%
```

**Key Points**

- Uncertainty is dominated by the spend-based Scope 3 source, which accounts for 99.9% of the combined variance. Improving the metering of gas or electricity would barely change the overall uncertainty, whereas moving that Scope 3 line to supplier-specific data would reduce it substantially.
- Variance shares make a useful prioritization tool for data improvement programs.
- Results are for illustration, and the uncertainty values are assumptions and not measured quantities.

#### Trend Uncertainty

The uncertainty of a *change* between years is different from the uncertainty of each year's level. Systematic errors (for example, a biased emission factor used in both years) largely cancel in the change, while random errors do not.

For a source with activity $A_0$ and $A_1$, a constant emission factor $EF$ shared between years (fully correlated), activity uncertainty $U_A$ (independent between years), and factor uncertainty $U_{EF}$:

$$\sigma_{\Delta} = \sqrt{\left(U_{EF}\cdot EF\cdot \Delta A\right)^2 + \left(U_A\cdot EF\right)^2\left(A_0^2 + A_1^2\right)}$$

**Example**

$A_0 = 1{,}000$, $A_1 = 900$ units, $EF = 1.0$ tCO₂e per unit, $U_A = 2\%$, $U_{EF} = 10\%$. The change is $\Delta E = -100$ tCO₂e.

- Treating the factor as correlated: $\sigma_\Delta = \sqrt{10^2 + 724} = \sqrt{824} \approx 28.7$.
- Treating the factor as independent in each year: level uncertainties are about ±102 and ±91.8 tCO₂e, so $\sigma_\Delta = \sqrt{102^2 + 91.8^2} \approx 137$.

**Output**

The change of −100 tCO₂e has an uncertainty of about ±29 tCO₂e (±29% of the change) if the emission factor is treated as correlated, and about ±137 tCO₂e (±137%) if it is wrongly treated as independent. Correlation treatment determines whether a reduction can be statistically distinguished from noise.

#### Uncertainty and Target Tracking

- If inventory uncertainty is larger than the annual reduction being pursued, year-on-year changes may be statistically indistinguishable from noise. Use trend uncertainty, consistent methods, and activity-based indicators to demonstrate progress.
- Uncertainty should inform data improvement priorities and the choice of calculation method, but it is not a reason to avoid reporting.
- Methodology improvements that reduce uncertainty may change the central estimate, which is one of the triggers for recalculation, so plan improvements with the recalculation policy in mind.

### Standards and Developments

#### GHG Protocol Corporate Standard Revision

- Working group minutes from May 2025 show discussion of whether to keep the rolling base year option in the Corporate Standard, with some support for eliminating it as currently defined.
- The same discussion considered distinguishing an inventory base year, which may remain fixed over time, from a target base year, and members noted that SBTi's draft already makes a similar distinction.
- Members were divided on whether the standard should set a prescriptive quantitative significance threshold for recalculation.
- [Unverified: the minutes reflect working-group discussion and not final requirements, so verify the status of the revised standard before relying on any of this.]

#### SBTi Corporate Net-Zero Standard Version 2.0

- SBTi published the final Version 2.0 on 11 June 2026, a full rewrite of the standard since 2021.
- For each new target cycle, a company must select the most recent year with comprehensive data as the target base year for near-term targets, so the target base year reflects current company structure and emissions. Under the earlier version, companies could choose any year from 2015 onward.
- Companies must obtain independent third-party assurance of the target base year inventory and the required metrics. Category A companies need at least limited assurance of the base year inventory before validation, while base year assurance is optional for Category B.
- Companies must recalculate the target base year inventory in response to significant structural or methodological changes. One summary states that the rules on re-baselining were clarified and strengthened, and an earlier consultation draft explored whether data quality improvements should also trigger recalculation. [Verify the final treatment of data quality triggers in the standard text.]

#### Other Frameworks

- **ISO 14064-1:2018:** Requires an organization to establish a base year, set an approach for recalculation, and assess uncertainty. [Verify clause details.]
- **ESRS E1 and IFRS S2:** Target disclosures state the base year or base period and base value, and require explanation of material changes. [Version-dependent: the ESRS are under revision, so verify the current texts.]
- **Assurance standards (ISAE 3410, ISSA 5000):** Assurance providers examine the base year inventory, the recalculation policy, and the application of the policy.

**Note:** Standards and program rules evolve, so check current texts and the rules of any target validation program that applies.

### Governance and Digital Implementation

| Component | Capability | Controls |
| --- | --- | --- |
| Organizational master data | Entity hierarchy with effective dates and ownership percentages, so that boundary at any date can be reconstructed | Change approval, audit trail |
| Base year register | Immutable record of the original base year, plus versioned recalculated base years with reason codes, approver, and effective date | Version control, link to evidence |
| Time series store | Both "as originally reported" and "as restated" values for every period | Never overwrite, store both views |
| Emission factor library | Versioned factors with source, year, GWP set, and uncertainty | Controlled updates, impact analysis before adoption |
| Recalculation engine | Automated tests for individual and cumulative significance, scenario runs to estimate the effect of changes | Test cases, reproducible runs |
| Uncertainty module | Fields for activity and factor uncertainty, distribution type, and correlation groups, with analytic and Monte Carlo methods | Documented assumptions, expert review |
| Target tracker | Recalculated target levels and progress, with transparent bridges between original and restated figures | Reconciliation, board visibility |
| Disclosure and assurance pack | Recalculation memo, bridge tables, uncertainty summary | Evidence retention, assurance access |

**Design points:**

- Keep events (acquisitions, divestments, method changes, error corrections) as structured records that drive recalculation, and not as spreadsheet edits.
- Use **bridge tables** that reconcile original and restated figures by reason, so readers can see exactly what changed.
- Define a regular **recalculation review cycle** (for example, at each reporting close) that tests cumulative changes against the threshold.

### Disclosure and Assurance

- **Disclose** the base year, the reason for its selection, the recalculation policy (including the threshold), each recalculation (reason, size, years affected), and the restated figures.
- **Disclose uncertainty** at a level that matches the use of the data: qualitative description for most users, quantitative ranges for key totals and targets where feasible.
- **Assurance** typically covers the base year inventory and the application of the recalculation policy. Where target programs require base year assurance, plan it early, because later restatement of an assured base year needs fresh assurance.
- **Consistency:** Make sure public statements (reports, regulatory filings, target validation submissions) use the same base year and restated values.

### Common Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Recalculating for organic growth | Restating the base year for real changes in activity | Distinguish structural from organic changes in the policy |
| Not recalculating after acquisitions | Apparent reductions or increases caused by boundary changes | Event register, M&A integration checklist |
| Restating only the base year | Intervening years not updated, so trends are inconsistent | Restate the whole affected series |
| Ad hoc thresholds | Applying different thresholds at different times | Documented threshold and consistent application |
| Threshold gaming | Splitting changes to stay below the threshold | Cumulative test and periodic review |
| Overwriting history | Losing the original figures | Store as-reported and restated values |
| Anomalous base year | Choosing an unrepresentative year because it gives an easier target | Documented criteria, multi-year average where suitable |
| Treating factor updates as free | Updating factors for current years only | Update all years consistently or document the break |
| Ignoring correlation in uncertainty | Overstating the uncertainty of changes | Model shared factors explicitly, use trend formulas |
| Uncertainty used as an excuse | Using high uncertainty to avoid reporting | Report with ranges, plan data improvements |
| False precision | Reporting figures to more digits than the data support | Round appropriately, describe uncertainty |

### Implementation Roadmap

1. **Define governance:** Assign ownership of the base year, the recalculation policy, and the uncertainty methodology, and secure approval at an appropriate level.
2. **Fix boundaries:** Document the organizational and operational boundaries, the consolidation approach, and the Scope 3 categories in scope.
3. **Select the base year:** Apply the selection criteria, check data availability, test representativeness, and record the rationale.
4. **Write the recalculation policy:** Include triggers, the threshold and its application, restated years, and approvals, and align it with any target program.
5. **Build the data foundation:** Implement effective-dated entity data, versioned factors, and as-reported and as-restated storage.
6. **Quantify uncertainty:** Start with qualitative data quality ratings, then add quantitative estimates for the largest sources, and adopt a documented method (analytic or Monte Carlo).
7. **Operate the cycle:** At each close, check events against the policy, run the significance test, restate when required, and update targets.
8. **Disclose and assure:** Publish bridge tables and uncertainty information, and prepare evidence for assurance.
9. **Improve:** Use variance contributions to target data quality improvements, and plan method changes together with recalculation.

### Key Indicators

| Category | Indicators |
| --- | --- |
| Base year integrity | Share of base year inventory covered by assured data, number of unresolved data gaps |
| Recalculation | Number of recalculations per period, cumulative restatement as a percentage of base year emissions, time to complete a restatement |
| Policy compliance | Share of events assessed against the policy within the reporting cycle, number of policy exceptions |
| Uncertainty | Relative uncertainty of Scope 1, 2, and 3 totals, share of emissions with quantified uncertainty, top contributors to variance |
| Data quality | Share of emissions from primary data, share of factors on current versions |
| Target tracking | Progress against the original and recalculated target levels, size of the bridge between them |

### Limitations

- **No universal threshold:** Thresholds and policies are organization-specific, which limits comparability between companies.
- **Historical data constraints:** Restating the past may be impossible where records do not exist, so approximations and disclosures are needed.
- **Uncertainty approximations:** Analytic methods rest on simplifying assumptions, and expert judgement drives many inputs.
- **Program differences:** Target validation programs may have their own rules on base year selection and recalculation that differ from general guidance.
- **Behavior may vary:** Examples and numbers in this material are illustrative, and real inventories need entity-specific data and professional judgement.

### Conclusion

A base year gives a GHG inventory its reference point, recalculation keeps that reference point comparable as the organization and its methods change, and uncertainty analysis shows how much confidence a reader can place in the numbers and in the changes between them. Together they determine whether reported progress reflects real decarbonization. Robust practice combines a well-justified base year, a documented policy with a defined significance threshold, restated time series that preserve original records, transparent bridges and targets that move with the base, and uncertainty estimates that direct data improvement to where it matters most. Standards continue to evolve, with discussion of fixed versus rolling base years, target base years tied to the latest data, and mandatory assurance of base year inventories, so organizations benefit from systems that can restate, version, and explain their emissions history.

### Related Topics

- Organizational and Operational Boundaries (Equity Share, Financial Control, Operational Control)
- Scope 3 Base Year Setting and Data Quality Improvement
- Emission Factors, GWP Values, and Methodology Change Management
- Monte Carlo Methods for GHG Inventory Uncertainty
- Science-Based Targets: Base Year, Target Cycles, and Recalculation
- Mergers, Acquisitions, and Divestments in GHG Accounting
- Assurance of GHG Statements (ISAE 3410, ISO 14064-3)
- Intensity Targets and Denominator Normalization
- Data Quality Indicators and Estimation Hierarchies
- Time Series Consistency and Restatement Disclosure