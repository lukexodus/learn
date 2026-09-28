## Real vs Nominal Cash Flows

### Overview

The distinction between real and nominal cash flows determines whether inflation is explicitly embedded in projected figures or stripped out to reflect constant purchasing power. In TCO and Make-or-Buy analysis, maintaining internal consistency between cash flow treatment and discount rate treatment is essential — mixing real cash flows with a nominal discount rate (or vice versa) is one of the most common and distorting errors in multi-year financial modeling.

**Key Points**

- **Nominal cash flows** include the expected effects of future inflation — they represent the actual dollar amounts expected to be paid or received in each future period.
- **Real cash flows** are expressed in constant (today's) purchasing power terms, with inflation effects removed.
- The discount rate must match the cash flow basis: nominal cash flows require a nominal discount rate; real cash flows require a real discount rate. Mismatching the two is a fundamental modeling error.

### The Fisher Equation

The relationship between nominal and real rates is defined by the Fisher equation:

$$(1 + r_{nominal}) = (1 + r_{real})(1 + i)$$

Solving for the real rate:

$$r_{real} = \frac{1 + r_{nominal}}{1 + i} - 1$$

Where $i$ is the expected inflation rate.

**Key Points**

- A common simplified approximation, $r_{real} \approx r_{nominal} - i$, is reasonably accurate for low inflation rates but introduces increasing error as inflation rises — the exact Fisher formula should be used whenever precision matters or inflation is elevated. [Unverified — the acceptable approximation error threshold depends on the specific rates involved and the analysis's precision requirements.]
- WACC, as typically calculated from market data (bond yields, equity risk premiums), is a **nominal** rate by default, since market interest rates and required returns already embed inflation expectations.

### Consistency Rule

$$\boxed{\text{Nominal Cash Flows} \rightarrow \text{discount at } r_{nominal}}$$



$$\boxed{\text{Real Cash Flows} \rightarrow \text{discount at } r_{real}}$$

Both approaches, applied correctly and consistently, yield the **same NPV** — they are mathematically equivalent representations of the same underlying economics, differing only in whether inflation is carried explicitly in the cash flows or stripped out of both cash flows and discount rate together.

```mermaid
flowchart TD
    A[Are cost estimates projected
with expected future inflation?] -->|Yes, nominal cash flows| B[Use nominal discount rate
e.g. market-based WACC]
    A -->|No, real/constant-dollar cash flows| C[Convert discount rate to real
via Fisher equation]
    B --> D[Compute NPV/EAC
using nominal basis consistently]
    C --> D
    D --> E{Cash flow basis matches
discount rate basis?}
    E -- No --> F[Modeling error: correct
before proceeding]
    E -- Yes --> G[NPV result is valid]
```

### Worked Example — Demonstrating Equivalence

Assume a Make-or-Buy cost of $100,000 expected one year from now in today's (real) purchasing power terms, with expected inflation $i = 3\%$ and nominal discount rate $r_{nominal} = 9\%$.

**Step 1 — Derive the real discount rate:**

$$r_{real} = \frac{1.09}{1.03} - 1 = 1.0583 - 1 = 5.83\%$$

**Approach A — Nominal basis:**

Convert the real cost to its nominal (inflated) dollar equivalent:

$$Nominal\ CF_1 = 100{,}000 \times (1.03) = 103{,}000$$

Discount at the nominal rate:

$$PV = \frac{103{,}000}{1.09} = 94{,}495$$

**Approach B — Real basis:**

Keep the cash flow in real terms and discount at the real rate:

$$PV = \frac{100{,}000}{1.0583} = 94{,}491$$

**Output**

Both approaches converge to approximately **$94,500** (small rounding differences aside), confirming the mathematical equivalence of correctly-matched real and nominal treatments.

### Why This Matters for Make-or-Buy Analysis

TCO models frequently combine cost categories with **different natural inflation sensitivities**, making the real/nominal distinction operationally significant rather than merely theoretical:

| Cost Category | Typical Inflation Behavior |
| --- | --- |
| Internal labor (Make option) | Often tracks wage inflation / merit increase cycles, which may exceed general CPI |
| Fixed-price vendor contracts (Buy option) | Fixed in nominal terms for the contract term; may include explicit CPI escalation clauses |
| Energy/utility costs | Can be volatile and diverge significantly from general inflation |
| Software licensing (SaaS) | Often has vendor-set annual price increases independent of general inflation |
| Raw materials/hardware | May experience deflation (e.g., computing hardware) or inflation depending on category |

**Key Points**

- Because Make (internal) and Buy (vendor) cost streams often have **different underlying inflation drivers**, applying a single blanket inflation assumption to both can materially misstate the comparison — labor cost inflation and vendor contract escalation clauses should be modeled with their own category-specific assumptions where material.
- Vendor contracts with explicit CPI-escalation clauses effectively "convert" what looks like a fixed nominal contract into a cash flow stream that should be modeled with inflation assumptions matching the contract's specific escalation formula, not a generic assumption.

### Common Implementation Errors

#### Error 1: Nominal Cash Flows Discounted at a Real Rate

This double-counts the inflation *discount* — the analyst has already reduced the future dollar value's purchasing power via the real discount rate, but the cash flow itself was never adjusted to reflect that its nominal dollars will buy less in the future. This tends to **understate** the true present value of a cost (making an option look cheaper than it is).

#### Error 2: Real Cash Flows Discounted at a Nominal Rate

This over-discounts a cash flow that was never inflated in the first place, since the nominal rate embeds an inflation premium that has no corresponding cash flow inflation to offset it. This tends to **overstate** the apparent present value cost reduction, understating the true cost of the option.

**Key Points**

- Both mismatches bias the analysis, but in opposite directions — there is no "safe" direction to err, making explicit basis-tracking a required modeling discipline rather than an optional refinement.
- A practical safeguard is to explicitly label every cash flow line and every discount rate assumption in the model as "Real" or "Nominal," and to build in a consistency check before finalizing NPV/EAC outputs.

### Handling Escalation Clauses and Category-Specific Inflation

For Make-or-Buy models with material cost-escalation provisions (e.g., a 5-year vendor contract with a 3% annual price escalator, or internal labor costs tied to an assumed 4% annual merit increase), the most defensible approach is to model these cash flows explicitly in **nominal** terms using the specific escalation rate for that category, then discount using a nominal rate — rather than attempting to strip out a blended, generic inflation rate and work in real terms.

$$CF_t^{nominal} = CF_0 \times (1 + g)^t$$

Where $g$ is the category-specific nominal growth/escalation rate (which may differ from general CPI inflation $i$).

**Key Points**

- When category-specific escalation rates ($g$) differ from general inflation ($i$), the cash flow is experiencing **real growth or decline** (in addition to general inflation) — e.g., a vendor escalator of 5% against 3% general inflation implies the vendor's real (inflation-adjusted) price is rising by roughly 2% annually.
- Explicitly modeling nominal cash flows with category-specific escalators, discounted at a nominal rate, is generally more transparent and auditable than attempting a blended real-rate shortcut when cost categories have heterogeneous inflation exposure.

### Common Pitfalls

- **Mixing real and nominal treatment within the same model** — the single most common and consequential error in this domain.
- **Applying a single blanket inflation rate to all cost categories** when Make and Buy options have materially different underlying cost escalation drivers (labor vs. vendor contract terms).
- **Using the approximation $r_{real} \approx r_{nominal} - i$ under high-inflation conditions**, introducing avoidable error versus the exact Fisher equation.
- **Failing to explicitly model contractual escalation clauses**, understating the true future cost of a "fixed-price" vendor contract that in fact has an embedded annual price increase.
- **Not labeling cash flow lines and discount rates as real or nominal in the model**, making consistency errors difficult to detect during review.

### Conclusion

The real vs. nominal distinction is not a matter of preference but a consistency requirement: cash flows and discount rates must be matched on the same basis, or the resulting NPV will be systematically biased in one direction or the other. For Make-or-Buy analysis specifically, the added complexity that internal labor costs and vendor contract escalators often follow different inflation trajectories makes explicit, category-specific nominal modeling generally preferable to a single blended real-rate shortcut whenever escalation differences are material to the decision.

**Related Topics**

- Discount Rate Selection for Cash Flows of Differing Risk
- Net Present Value (NPV) as Primary Decision Criterion
- Equivalent Annual Cost and Annualized Comparisons
- Contract Escalation Clauses and Vendor Price Modeling
- Labor Cost Inflation and Wage Escalation Assumptions
- Weighted Average Cost of Capital and Hurdle Rates
- Sensitivity Analysis on Inflation Assumptions