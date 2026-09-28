## Modified Internal Rate of Return

### Overview

Modified Internal Rate of Return (MIRR) addresses the two most significant mathematical weaknesses of standard IRR — the unrealistic reinvestment rate assumption and the possibility of multiple or undefined roots — by explicitly separating the rate used to discount outflows from the rate used to compound inflows. In TCO and Make-or-Buy analysis, MIRR is most useful when a single percentage-return figure is required for stakeholder communication but the underlying cash flow stream is non-conventional or the analyst wants to avoid the reinvestment-rate distortion inherent in IRR.

**Key Points**

- MIRR always produces exactly one real solution, eliminating the multiple-IRR problem by mathematical construction.
- MIRR uses two separate, explicitly chosen rates: a **finance rate** for outflows and a **reinvestment rate** for inflows, rather than assuming both occur at the same (often unrealistic) implied rate.
- MIRR is a refinement of IRR, not a replacement for NPV as the primary decision criterion.

### Formula

$$MIRR = \left( \frac{FV_{inflows}}{PV_{outflows}} \right)^{\frac{1}{n}} - 1$$

Where:

$$FV_{inflows} = \sum_{t=0}^{n} CF_t^{+} (1 + r_{reinvest})^{n-t}$$



$$PV_{outflows} = \sum_{t=0}^{n} \frac{CF_t^{-}}{(1 + r_{finance})^{t}}$$

- $CF_t^{+}$ = positive cash flows (inflows) at time $t$
- $CF_t^{-}$ = negative cash flows (outflows) at time $t$
- $r_{finance}$ = rate used to discount outflows to present value (typically cost of debt or WACC)
- $r_{reinvest}$ = rate used to compound inflows forward to the terminal period (typically WACC or a realistic achievable reinvestment rate, not the project's own IRR)
- $n$ = total number of periods

**Key Points**

- Choosing $r_{finance} = r_{reinvest} = WACC$ is a common simplification when a firm does not wish to model separate financing and reinvestment assumptions.
- The reinvestment rate should reflect what the firm can realistically earn on interim cash, which is typically much closer to WACC or a short-term investment rate than to a high project-specific IRR.

### Step-by-Step Calculation Process

```mermaid
flowchart TD
    A[List all cash flows CF_t
by period] --> B[Separate into outflows
and inflows]
    B --> C[Discount all outflows to
present value at finance rate]
    B --> D[Compound all inflows to
terminal value at reinvestment rate]
    C --> E[Sum to get PV of outflows]
    D --> F[Sum to get FV of inflows]
    E --> G[Compute MIRR =
 FV inflows / PV outflows ^ 1/n - 1]
    F --> G
```

### Worked Example

Consider the ambiguous multiple-IRR cash flow stream from a prior analysis: an internal ("Make") project requiring $100,000 initial investment, generating $230,000 net benefit in year 1, followed by a $132,000 decommissioning outflow in year 2.

$$CF_0 = -100{,}000, \quad CF_1 = +230{,}000, \quad CF_2 = -132{,}000$$

Assume $r_{finance} = 6\%$ (cost of debt, appropriate for discounting known contractual-style outflows) and $r_{reinvest} = 9\%$ (WACC, appropriate for reinvestment of interim inflows).

**Step 1 — Present value of outflows:**

$$PV_{outflows} = \frac{100{,}000}{(1.06)^0} + \frac{132{,}000}{(1.06)^2} = 100{,}000 + 117{,}470 = 217{,}470$$

(Both outflows are discounted back to $t=0$; $CF_0$ requires no discounting since it already occurs at $t=0$.)

**Step 2 — Future value of inflows (compounded to $t=2$, the terminal period):**

$$FV_{inflows} = 230{,}000 \times (1.09)^{2-1} = 230{,}000 \times 1.09 = 250{,}700$$

**Step 3 — Compute MIRR:**

$$MIRR = \left(\frac{250{,}700}{217{,}470}\right)^{\frac{1}{2}} - 1 = (1.1528)^{0.5} - 1 \approx 1.0737 - 1 = 7.37\%$$

**Output**

$$MIRR \approx 7.37\%$$

This single, unambiguous figure replaces the two conflicting IRR values (roughly 10% and 20% in the prior illustrative example) that the same cash flow stream produced under standard IRR, and it reflects a realistic 9% reinvestment assumption rather than an inflated implied reinvestment rate.

### Comparing MIRR to Standard IRR

| Characteristic | IRR | MIRR |
| --- | --- | --- |
| Number of solutions | Can have zero, one, or multiple real roots | Always exactly one real root |
| Reinvestment assumption | Implicitly assumes reinvestment at IRR itself | Explicit, separately specified reinvestment rate |
| Applicability to all-negative cost streams | Undefined (no sign change) | Still requires at least one inflow and one outflow to be meaningful |
| Sensitivity to cash flow sign changes | High — vulnerable to multiple roots | Immune — construction guarantees a unique answer |
| Realism for high-return projects | Overstates attractiveness via reinvestment assumption | More conservative, realistic terminal value |

**Key Points**

- MIRR is strictly more robust than IRR whenever the cash flow stream includes multiple sign changes.
- MIRR still requires at least one inflow to compound and at least one outflow to discount; a pure cost-only stream (all outflows) remains undefined for MIRR just as it is for IRR, since the ratio $FV_{inflows}/PV_{outflows}$ requires a non-zero, positive $FV_{inflows}$.

### Applying MIRR in Make-or-Buy Differential Analysis

Because pure Make-or-Buy cost streams (all-negative) cannot produce a meaningful MIRR any more than a meaningful IRR, MIRR is most applicable to Make-or-Buy analysis when computed on the **differential cash flow stream** between the two options (e.g., Buy costs minus Make costs, period by period), which typically does produce a genuine sign change (upfront differential investment followed by differential savings, or vice versa).

**Example application logic:**

1. Compute the period-by-period difference: $\Delta CF_t = Cost_{Buy,t} - Cost_{Make,t}$.
2. If $\Delta CF_t$ shows an initial relative outflow (e.g., Make requires more upfront investment than Buy) followed by relative savings in later periods, this stream is suitable for IRR/MIRR analysis as an "incremental investment" framing — i.e., "the return on investing extra capital in Make instead of Buy."
3. Compare the resulting MIRR against the firm's hurdle rate: if the incremental MIRR exceeds the hurdle rate, the additional upfront investment in Make is justified by its later savings.

**Key Points**

- This differential framing is more defensible than attempting to compute IRR/MIRR on either option's raw all-cost cash flow stream directly.
- The primary decision should still be validated against differential NPV, with incremental MIRR used as a supplementary, stakeholder-friendly communication metric.

### Sensitivity to Rate Assumptions

Because MIRR depends on two analyst-chosen rates rather than being derived purely from the cash flows themselves (as IRR is), it is important to disclose and, where relevant, sensitize both $r_{finance}$ and $r_{reinvest}$.

**Key Points**

- Using an unrealistically high reinvestment rate for interim inflows can reintroduce some of the same optimism bias MIRR was designed to correct — the choice of $r_{reinvest}$ should be defensible and grounded in the firm's actual achievable returns.
- Sensitivity tables showing MIRR across a small range of plausible finance/reinvestment rate combinations improve the credibility of the reported figure to reviewers and auditors.

### Common Pitfalls

- **Setting the reinvestment rate too optimistically** (e.g., using the project's own high IRR rather than a realistic WACC-based rate), which undermines the entire purpose of using MIRR over IRR.
- **Attempting to compute MIRR on a pure cost-only stream** with no inflows, which remains mathematically undefined just as with IRR.
- **Treating MIRR as a full substitute for NPV** in decision-making rather than as a supplementary, more robust percentage metric.
- **Using the same rate for both financing and reinvestment without justification**, when the firm's actual cost of debt and achievable reinvestment return genuinely differ.
- **Failing to disclose the chosen finance and reinvestment rates** when presenting MIRR results, obscuring a key analytical assumption from reviewers.

### Conclusion

MIRR resolves the two most damaging technical flaws of standard IRR — the unrealistic implicit reinvestment assumption and the possibility of multiple or undefined roots — by explicitly specifying separate, realistic rates for discounting outflows and compounding inflows. For Make-or-Buy analysis, MIRR is most defensibly applied to the differential cash flow stream between competing options, serving as a robust, single-valued percentage metric to complement — not replace — the NPV-based primary decision criterion.

**Related Topics**

- Net Present Value (NPV) as Primary Decision Criterion
- Internal Rate of Return and Its Pitfalls
- Incremental (Differential) Cash Flow Analysis for Mutually Exclusive Alternatives
- Equivalent Annual Cost for Unequal Asset Lives
- Discount Rate Selection for Finance vs. Reinvestment Legs
- Sensitivity Analysis and Two-Variable Data Tables
- Profitability Index and Capital Rationing