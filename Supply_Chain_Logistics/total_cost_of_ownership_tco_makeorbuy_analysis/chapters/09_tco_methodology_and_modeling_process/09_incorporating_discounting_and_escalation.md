## Incorporating Discounting and Escalation

### Definition and Purpose

Discounting and escalation are two distinct time-based adjustments applied to cost figures in a Total Cost of Ownership (TCO) model. **Escalation** adjusts a cost's nominal magnitude across future periods to reflect expected price growth (e.g., inflation, labor rate increases, energy price trends). **Discounting** adjusts the *economic weight* of a cost occurring in a future period to reflect the time value of money, converting a future cash flow into its present-day equivalent. These two adjustments operate in sequence and serve different purposes: escalation answers "how much will this cost in year $t$?" while discounting answers "what is that future cost worth today?" Conflating the two, or applying one without the other, is a frequent source of TCO modeling error.

### Escalation: Projecting Future Nominal Costs

#### Core Formula

A cost element escalated at a constant annual rate follows a compound growth formula:

$$C_t = C_0 \times (1 + g)^t$$

where $C_0$ is the base-year cost, $g$ is the escalation rate, and $t$ is the number of periods elapsed.

#### Category-Specific Escalation Rates

A common modeling error is applying a single blanket inflation rate (e.g., general CPI) to every cost element. In practice, cost categories escalate at materially different rates, and mature TCO models apply category-specific escalation:

| Cost Category | Typical Escalation Driver | Notes |
| --- | --- | --- |
| Labor | Wage inflation, collective bargaining agreements | Often tracked via labor market indices specific to the role/region |
| Energy | Commodity/utility price trends | Can be highly volatile; historical averages may understate short-term risk |
| Raw materials | Commodity indices | Subject to supply chain and geopolitical volatility |
| Software licensing/SaaS | Vendor contractual escalation clauses | Frequently fixed contractually (e.g., 3–5% annual increase) rather than market-driven |
| Facilities/rent | Lease escalation clauses or local real estate indices | Often contractually fixed |
| General overhead | Broad consumer/producer price indices | Reasonable default when no category-specific data exists |

[Inference] The appropriate escalation rate for a given cost category is organization- and market-specific; the categories above indicate *which driver* is typically most relevant, not a universal numeric rate, and should be sourced from current market data or contractual terms rather than assumed from historical general inflation figures.

#### Sourcing Escalation Rates

- **Contractual rates**: taken directly from vendor or lease agreements (highest confidence)
- **Published indices**: government or industry statistical series for labor, energy, or materials specific to the relevant category and region
- **Historical internal trend**: the organization's own multi-year actual cost trend, extrapolated forward
- **Expert/market forecast**: analyst or industry forecasts for volatile categories, used with appropriate uncertainty disclosure

### Discounting: Converting Future Costs to Present Value

#### Core Formula

The present value of a stream of future costs is:

$$PV = \sum_{t=0}^{n} \frac{C_t}{(1+r)^t}$$

where $C_t$ is the (potentially already-escalated) net cost in period $t$, $r$ is the discount rate, and $n$ is the total number of periods in the analysis horizon.

#### Selecting the Discount Rate

The discount rate should reflect the opportunity cost of capital relevant to the decision, not an arbitrary or convenient figure. Common approaches:

| Approach | Description | When Used |
| --- | --- | --- |
| Weighted Average Cost of Capital (WACC) | The organization's blended cost of debt and equity financing | Standard default for corporate capital investment decisions |
| Risk-free rate | Government bond yield for the relevant horizon | Used when cash flows are considered low-risk or contractually certain |
| Risk-adjusted rate | WACC or risk-free rate plus a premium reflecting project-specific risk | Used when one alternative carries materially different risk than another |
| Organization-mandated hurdle rate | A rate set by finance policy, often above WACC to build in a margin | Common in capital budgeting governance frameworks |

**Key Points**

- The discount rate must be applied consistently across every alternative being compared; varying it between alternatives to reflect differential risk is a legitimate but distinct technique (risk-adjusted discounting) and must be explicitly disclosed, not applied inadvertently.
- Discounting only meaningfully affects a comparison when alternatives have different cash flow *timing* — if two alternatives have identical annual cost profiles, discounting will scale both totals down proportionally without changing their relative ranking.
- The choice of discount rate should be confirmed against organizational finance policy; using an internally inconsistent or unsanctioned rate undermines the credibility of the analysis with finance stakeholders.

### Combining Escalation and Discounting

The standard sequence is: first escalate the nominal cost forward to reflect expected future price levels, then discount that escalated nominal figure back to present value.

$$PV = \sum_{t=0}^{n} \frac{C_0 \times (1+g)^t}{(1+r)^t}$$

This simplifies to:

$$PV = C_0 \times \sum_{t=0}^{n} \left(\frac{1+g}{1+r}\right)^t$$

When the escalation rate $g$ equals the discount rate $r$, the two effects exactly offset and the present value collapses to $C_0 \times (n+1)$ — a useful sanity check when validating model logic, since it isolates whether the escalation and discounting formulas have been implemented correctly relative to one another.

**Example**

A support contract costs $50,000 in year 1, escalates at 4% annually (contractual clause), and the organization applies a 7% discount rate (approximating its WACC) over a 5-year horizon.

| Year | Nominal Cost (escalated) | Discount Factor | Present Value |
| --- | --- | --- | --- |
| 1 | $50,000 | 1/(1.07)¹ = 0.935 | $46,729 |
| 2 | $52,000 | 1/(1.07)² = 0.873 | $45,415 |
| 3 | $54,080 | 1/(1.07)³ = 0.816 | $44,127 |
| 4 | $56,243 | 1/(1.07)⁴ = 0.763 | $42,899 |
| 5 | $58,493 | 1/(1.07)⁵ = 0.713 | $41,706 |
| **Total** | **$270,816** | — | **$220,876** |

Note the divergence between the undiscounted nominal total ($270,816) and the present-value total ($220,876) — a difference of roughly 18% purely attributable to time-value treatment, illustrating why disclosing which figure is being reported (nominal vs. present value) is essential when presenting TCO results.

### Process Flow

```mermaid
flowchart TD
    A[Base-Year Cost per Element] --> B{Category-Specific Escalation Rate Identified?}
    B -->|Yes| C[Apply Category-Specific Escalation]
    B -->|No| D[Apply General Inflation Rate as Default, Flag as Provisional]
    C --> E[Nominal Cost by Period]
    D --> E
    E --> F{Analysis Requires Present Value?}
    F -->|No| G[Report Nominal Total TCO]
    F -->|Yes| H[Select Discount Rate per Finance Policy]
    H --> I[Apply Discount Factor per Period]
    I --> J[Sum to Present Value TCO]
    G --> K[Disclose Basis: Nominal]
    J --> L[Disclose Basis: Present Value, Rate Used]
```

### Real vs. Nominal Treatment

An alternative to explicitly escalating and then discounting is to conduct the entire analysis in **real (constant) terms**, using a real discount rate that already nets out general inflation:

$$r_{real} \approx r_{nominal} - \pi$$

where $\pi$ is the general inflation rate (Fisher equation approximation).

- **Nominal approach**: escalate costs with inflation, discount with a nominal rate — necessary when cost categories escalate at different rates relative to each other (the more common and more accurate case)
- **Real approach**: hold costs constant in today's currency terms, discount with a real rate — simpler, but only valid when all cost categories are assumed to escalate at the same general rate, which is rarely true across a full cost element list

[Inference] Because TCO models typically span multiple cost categories with materially different escalation drivers (labor, energy, contractual licensing), the nominal approach with category-specific escalation rates is generally more defensible for TCO purposes than a blanket real-terms simplification, though the real approach remains acceptable for high-level or preliminary estimates where category-level escalation data is not yet available.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Discounting without first escalating | Understates future nominal cost growth, especially for long horizons |
| Escalating without discounting | Overstates the economic burden of distant costs relative to near-term costs |
| Mixing nominal escalated costs with a real discount rate | Produces an internally inconsistent, distorted present value |
| Using a single blanket escalation rate for all cost categories | Misrepresents relative cost growth (e.g., understating energy cost growth, overstating flat-fee software costs) |
| Failing to disclose whether reported TCO is nominal or present value | Readers may misinterpret the basis of the headline number |
| Applying different discount rates to different alternatives without disclosure | Introduces an unstated bias into the comparison |

### Sensitivity Considerations

Because both the escalation rate and the discount rate are estimates rather than certainties, they are natural candidates for sensitivity analysis: re-running the model across a plausible range for each (e.g., discount rate ±2 percentage points, escalation rate ±1.5 percentage points) reveals how much the headline TCO comparison depends on these two assumptions specifically, which is often disproportionately large relative to their apparent modeling simplicity.

**Related Topics**

- Building the Cost Element List
- Model Architecture and Structure
- Documenting Assumptions
- Normalizing Alternatives for Fair Comparison
- Sensitivity Analysis and Scenario Modeling
- Risk-Adjusted Costing and Contingency Reserves
- Cost Estimation Techniques