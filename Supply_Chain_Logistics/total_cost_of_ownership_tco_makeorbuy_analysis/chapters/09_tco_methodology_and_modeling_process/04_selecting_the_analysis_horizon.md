## Selecting the Analysis Horizon

### Overview

Selecting the analysis horizon is the process of determining the specific time period — the study period or planning horizon — over which a TCO or life cycle cost analysis will project and sum costs. This decision was introduced as one dimension of scope under Scoping and Boundary Setting (the "temporal boundary") and connects directly to the useful life concepts developed under Economic Life vs. Physical Life vs. Technological Life; this topic treats horizon selection as its own methodological step, examining the specific criteria, trade-offs, and common errors involved in choosing a defensible study period.

### The Core Tension in Horizon Selection

**Key Points**

- A longer analysis horizon captures more of an asset's full life cycle cost, reducing the risk of a comparison that is distorted by which stage of the asset life cycle each alternative happens to be in at the point the analysis is cut off — but longer horizons also compound estimation uncertainty, since cost projections further into the future rely on more speculative assumptions.
- A shorter analysis horizon reduces estimation uncertainty and often better matches a specific decision-relevant constraint (a budget cycle, a contract term), but risks an incomplete or misleading comparison if it excludes cost differences that would only emerge later in the alternatives' life cycles — for example, if one alternative has lower near-term cost but substantially higher cost beyond the study period's cutoff.
- This tension does not have a universal correct resolution; the appropriate horizon depends on the decision context (as established under Defining Decision Context and Objectives) and should be explicitly justified rather than defaulted to an arbitrary round number.

```mermaid
flowchart TD
    A["Selecting the Analysis Horizon (svg_diagram)"] --> B{Primary Driver?}
    B -->|Asset useful life known/estimable| C[Use Binding Useful Life Constraint]
    B -->|Decision context imposes fixed period| D[Use Budget Cycle / Contract Term]
    B -->|Alternatives have unequal lives| E[Use Common Horizon Method]
```

### Approaches to Setting the Horizon

- **Useful-life-based horizon**: set the study period to match the binding constraint among physical, economic, and technological life, as discussed under Economic Life vs. Physical Life vs. Technological Life — this is the most life-cycle-complete approach and is generally preferred when no other constraint overrides it.
- **Decision-context-imposed horizon**: set the study period to match an external constraint relevant to the decision itself — a multi-year budget appropriation cycle, a contract term, a strategic planning horizon, or a regulatory review period — even if this is shorter than the asset's full useful life, as discussed under Scoping and Boundary Setting.
- **Common horizon (equal analysis period) method**: when comparing alternatives with different useful lives, extend the analysis to a common time horizon — often the least common multiple of the alternatives' respective useful lives, using a "repeated replacement" assumption where a shorter-lived alternative is assumed to be replaced with an identical option at the end of its life to reach the common horizon.
- **Rolling/indefinite horizon via equivalent annual cost**: rather than choosing a fixed finite horizon at all, use the equivalent annual cost (EAC) method, introduced under Optimal Replacement Timing and Levelized Cost Methods, which normalizes each alternative to a per-year cost figure and sidesteps the need to select a common finite horizon directly.

**Key Points**

- The common horizon method is most useful when alternatives have meaningfully different natural useful lives (e.g., comparing a 5-year system against a 10-year system) and a single, shared finite horizon is needed for methodological reasons — but it requires an assumption about repeated replacement cost, which introduces its own estimation uncertainty for the "future" replacement cycles beyond the first.
- The equivalent annual cost approach is often the cleaner solution to the unequal-useful-life problem, since it avoids constructing a speculative repeated-replacement cost stream extending potentially decades into the future — this is one of the primary reasons EAC is the standard tool in engineering economy literature for comparing alternatives with different lifespans.

### Common Errors in Horizon Selection

- **Arbitrary round-number horizons**: defaulting to a horizon of 5 or 10 years simply because it is a conventional round number, without checking whether it aligns with the actual useful life or decision-relevant constraint — this can systematically bias results if the arbitrary horizon happens to fall before or after a material cost event (a planned replacement, an obsolescence-driven forced upgrade) for one alternative but not another.
- **Inconsistent horizons across alternatives**: applying a different implicit horizon to each alternative (often because each alternative's own natural life differs and the analyst simply uses each one's own life as its horizon) — this violates the comparability principle established under Scoping and Boundary Setting and produces a comparison where the alternative with the naturally longer horizon may appear to have proportionally higher total cost simply because more years of cost are being summed for it.
- **Horizon truncation bias**: choosing a horizon that ends just before a known, foreseeable major cost event for one alternative (a planned major maintenance cycle, a licensing renewal) while including the analogous point for another alternative — whether done deliberately or through oversight, this asymmetry misrepresents the true comparative cost.
- **Ignoring the horizon's interaction with residual value**: failing to account for residual value at the horizon's endpoint (as discussed under Residual Value and Secondary Market Considerations) when the horizon is shorter than an alternative's full useful life, effectively treating the asset's remaining value at the cutoff as zero when it is not.

**Key Points**

- Horizon truncation bias is one of the more subtle and consequential errors in TCO comparisons, since it can be introduced unintentionally simply by defaulting to a convenient round-number horizon without checking each alternative's specific cost timeline for foreseeable major events near that cutoff.

### Sensitivity Analysis on Horizon Length

**Key Points**

- Because the choice of horizon can itself materially affect which alternative appears preferable — particularly when alternatives have different cost timing profiles (e.g., one alternative front-loaded with acquisition cost and low ongoing cost, another with lower upfront cost but higher ongoing cost) — it is good practice to test the sensitivity of the comparison's conclusion to reasonable variation in the horizon length, rather than presenting results for a single horizon as though the conclusion were insensitive to that choice.
- If the preferred alternative changes depending on whether a 3-year, 5-year, or 7-year horizon is used, this is itself an important finding to disclose, since it indicates the decision is more sensitive to the assumed horizon (and therefore to the underlying useful life or decision-context assumptions driving that horizon) than a single-horizon analysis would suggest.

### Interaction with Discounting

**Key Points**

- Longer horizons interact with the choice of discount rate in a specific way: because costs further in the future are discounted more heavily, the marginal contribution of each additional year to the present-value total diminishes as the horizon extends, meaning that extending an already-long horizon further often has a smaller effect on the total present-value comparison than extending a short horizon by the same number of years.
- This diminishing-marginal-effect property means that horizon selection matters most for near- to medium-term comparisons, and that disputes over exactly how many additional years to include become progressively less consequential to the bottom-line comparison as the horizon lengthens, particularly at higher discount rates — though this should be verified for the specific cost profile in question rather than assumed universally, since a large, distant cost event (a planned major replacement) can still materially affect the comparison even after discounting if it is large enough.

### Example: LGU Document Management System

Applying analysis horizon selection to a document management system (DMS) replacement decision for a local government unit:

- **Useful-life-based consideration**: the LGU's IT office notes that the candidate replacement system's hardware has an estimated technological life of approximately 5-7 years (per the binding-constraint logic from Economic Life vs. Physical Life vs. Technological Life), suggesting a horizon in that range would capture a complete life cycle.
- **Decision-context constraint**: the LGU's capital budget appropriation cycle operates on a defined multi-year planning period, which may impose a shorter, decision-relevant horizon than the hardware's full technological life — the analysis explicitly notes this constraint and its implication for the chosen horizon, consistent with the decision-context-imposed horizon approach.
- **Unequal useful lives across alternatives**: if the custom in-house development alternative is expected to have a different natural replacement cycle than the commercial off-the-shelf alternative, the LGU applies the equivalent annual cost method rather than constructing a speculative common horizon with assumed repeated replacement cycles decades into the future.
- **Horizon truncation check**: the LGU checks whether either alternative has a foreseeable major cost event (a planned hardware refresh, a licensing renewal) falling just outside the chosen horizon, and adjusts the horizon or explicitly notes the omitted event if such a mismatch is found.
- **Sensitivity check**: the LGU tests whether the preferred alternative changes under a shorter (3-year) or longer (7-year) horizon, disclosing in the final analysis whether the recommendation is robust to this choice or sensitive to it.

### Practical Guidance

1. Default to the useful-life-based horizon (the binding constraint among physical, economic, and technological life) unless a specific decision-context constraint (budget cycle, contract term) overrides it, and document explicitly which driver determined the chosen horizon.
2. Use the equivalent annual cost method rather than a common-horizon/repeated-replacement construction when comparing alternatives with meaningfully different natural useful lives, to avoid compounding uncertainty from speculative future replacement cost assumptions.
3. Check each alternative's cost timeline for foreseeable major cost events near the chosen horizon's cutoff, and either extend the horizon or explicitly disclose the omission to avoid horizon truncation bias.
4. Apply the same horizon consistently across every alternative being compared, never allowing each alternative's own natural life to implicitly set a different horizon for itself.
5. Run sensitivity analysis on horizon length and disclose whether the comparison's conclusion is robust to reasonable variation in the chosen horizon, particularly when alternatives have meaningfully different cost timing profiles.

**Next Steps**

- Scoping and Boundary Setting
- Economic Life vs. Physical Life vs. Technological Life
- Optimal Replacement Timing and Equivalent Annual Cost
- Levelized Cost Methods
- Discounting Future Costs and Net Present Value in Life Cycle Costing
- Sensitivity Analysis Techniques for Life Cycle Cost Models