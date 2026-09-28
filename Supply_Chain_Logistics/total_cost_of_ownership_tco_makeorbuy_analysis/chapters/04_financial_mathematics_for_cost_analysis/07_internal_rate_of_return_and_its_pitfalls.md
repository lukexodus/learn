## Internal Rate of Return and Its Pitfalls

### Overview

Internal Rate of Return (IRR) is the discount rate at which the Net Present Value (NPV) of a cash flow stream equals zero. It is widely used as an intuitive, percentage-based capital budgeting metric. However, IRR has well-documented mathematical and interpretive limitations that make it a hazardous primary criterion for TCO and Make-or-Buy analysis, particularly when comparing cost-only cash flow streams or options with unconventional cash flow patterns.

**Key Points**

- IRR is the rate $r$ that solves $NPV = 0$ for a given cash flow series.
- IRR is intuitive to communicate ("this investment returns 18%") but can produce misleading or undefined results in several common scenarios.
- For Make-or-Buy cost comparisons, NPV or Equivalent Annual Cost (EAC) is generally the more reliable primary criterion, with IRR used only as a supplementary check where applicable.

### Formula

IRR solves:

$$0 = \sum_{t=0}^{n} \frac{CF_t}{(1+IRR)^t}$$

There is no closed-form algebraic solution for $IRR$ in most cases; it is found numerically via iterative methods (Newton-Raphson, bisection, or spreadsheet functions such as `IRR()` or `XIRR()` for irregular period spacing).

**Key Points**

- IRR calculation requires at least one sign change in the cash flow series (an initial outflow followed by inflows, or vice versa); a stream with no sign change has no real IRR.
- `XIRR` should be used instead of `IRR` whenever cash flows do not occur at regular, equally spaced intervals — a common situation in phased Make-or-Buy implementation timelines.

### Decision Rule and Its Assumptions

Standard IRR decision rule: accept a project if $IRR > $ hurdle rate (cost of capital).

This rule implicitly assumes:

1. A conventional cash flow pattern (single sign change).
2. Interim cash flows are reinvested at the IRR itself (the **reinvestment rate assumption**).
3. A single, well-defined hurdle rate exists for comparison.

**Key Points**

- Assumption 2 is frequently unrealistic — reinvesting interim cash flows at a high IRR (e.g., 35%) is rarely achievable in practice, which inflates the apparent attractiveness of high-IRR projects relative to their true economic value.
- Modified Internal Rate of Return (MIRR) was developed specifically to correct the reinvestment rate assumption by using an explicit, separate reinvestment rate and financing rate.

### Pitfall 1: No Meaningful IRR for Cost-Only Cash Flow Streams

In Make-or-Buy TCO analysis, cash flows are frequently **all negative** (pure cost streams, e.g., ongoing vendor payments or internal operating costs with no revenue offset). Since IRR requires a sign change to solve $NPV=0$, an all-negative stream has **no real IRR** — there is no discount rate that will make the sum of only-negative discounted values equal zero (short of $r \to \infty$, which is not economically meaningful).

**Key Points**

- This is the single most common reason IRR is inapplicable to a pure Make-or-Buy cost comparison — analysts should default to NPV or EAC in this case.
- If one option involves an upfront investment (outflow) followed by cost savings (relative inflows versus the alternative), IRR can be computed on the *differential* cash flow stream (Make minus Buy, or vice versa) rather than on either option's raw cost stream — but this reframes IRR as an incremental-analysis tool, not a standalone metric for either option.

### Pitfall 2: Multiple IRRs (Non-Conventional Cash Flows)

When a cash flow series changes sign more than once (e.g., initial outflow, followed by inflows, followed by a large late outflow such as decommissioning or remediation cost), the polynomial defining $NPV(r) = 0$ can have multiple real roots, producing **multiple valid IRRs**.

**Example**

Consider a Make option: $100,000 initial investment, generates $230,000 net benefit in year 1, but requires a $132,000 decommissioning/remediation outflow in year 2 (e.g., environmental cleanup, license termination penalty, or equipment disposal cost).

$$CF_0 = -100{,}000, \quad CF_1 = +230{,}000, \quad CF_2 = -132{,}000$$

This cash flow sequence changes sign twice (negative → positive → negative), which by **Descartes' Rule of Signs** can yield up to two positive real roots for IRR. Depending on the exact values, this stream can solve to $NPV=0$ at two different discount rates (e.g., roughly 10% and 20% in illustrative cases), leaving the "accept if IRR > hurdle rate" rule ambiguous or contradictory. [Inference — exact root values depend on precise cash flow figures and must be solved numerically for any real case; the qualitative multiple-root phenomenon for twice-sign-changing streams is a well-established mathematical result.]

**Key Points**

- Any decommissioning, warranty liability, remediation, or contract-termination outflow occurring after a period of positive net cash flow creates the conditions for multiple IRRs.
- When multiple IRRs are suspected, plot the NPV profile across a range of discount rates to visually confirm how many times it crosses zero before relying on any single IRR output from spreadsheet software (which typically returns only one root, silently, without warning the analyst that others exist).

```mermaid
flowchart TD
    A[Cash flow series has
more than one sign change?] -->|No| B[Single IRR likely reliable
conventional cash flow pattern]
    A -->|Yes| C[Potential for multiple IRRs
Descartes Rule of Signs applies]
    C --> D[Plot NPV profile across
range of discount rates]
    D --> E{NPV curve crosses
zero more than once?}
    E -- Yes --> F[Multiple IRRs confirmed:
abandon IRR as decision rule,
use NPV or MIRR instead]
    E -- No --> G[Single IRR confirmed reliable
despite sign changes]
```

### Pitfall 3: Scale Insensitivity (Ranking Mutually Exclusive Projects)

IRR is a percentage/ratio metric and ignores the absolute scale of the investment. A small investment with a very high IRR can have a smaller absolute NPV than a larger investment with a modest IRR.

**Example**

| Option | Initial Outlay | IRR | NPV @ 8% |
| --- | --- | --- | --- |
| A | $10,000 | 40% | $3,200 |
| B | $500,000 | 14% | $68,000 |

Option A has a dramatically higher IRR, but Option B creates far more absolute value. For mutually exclusive Make-or-Buy alternatives (only one can be chosen), ranking by IRR alone would incorrectly favor Option A.

**Key Points**

- When comparing mutually exclusive options of different scale, NPV should govern the decision, not IRR ranking.
- IRR is more defensible as a **screening** tool (is this above our minimum threshold?) than as a **ranking** tool among mutually exclusive alternatives of different sizes.

### Pitfall 4: Reinvestment Rate Assumption Distortion

As noted above, IRR implicitly assumes interim positive cash flows are reinvested at the IRR itself. For a project with a 35% IRR, this assumes the firm can continually redeploy interim cash inflows at 35% returns — rarely realistic. This upward bias makes high-IRR projects look more attractive than they truly are relative to the firm's actual reinvestment opportunities (typically closer to WACC).

**Modified Internal Rate of Return (MIRR)** corrects this by specifying:

- A **finance rate** for discounting outflows (typically cost of capital)
- A **reinvestment rate** for compounding inflows forward to the terminal period (typically WACC or a realistic reinvestment rate)

$$MIRR = \left(\frac{FV(inflows, reinvestment\ rate)}{PV(outflows, finance\ rate)}\right)^{1/n} - 1$$

**Key Points**

- MIRR always produces a single, unique value, eliminating the multiple-IRR problem by construction.
- MIRR is generally considered a more defensible metric than IRR when a percentage-based metric is specifically required for stakeholder communication.

### Pitfall 5: Timing and Period Irregularity

Using standard `IRR()` functions on cash flows that are not evenly spaced (e.g., a Make-or-Buy implementation with milestone payments at irregular intervals) produces incorrect results, since the function assumes equal period spacing.

**Key Points**

- Always use `XIRR()` (or equivalent date-based IRR calculation) for irregularly spaced cash flows.
- Verify that all cash flows are dated consistently and that the function's date-handling matches the actual payment schedule.

### When IRR Remains Useful in Make-or-Buy Context

- **Incremental IRR on differential cash flows**: computing IRR on the *difference* between Make and Buy cash flow streams can indicate the implied rate of return on "switching" from one option to the other — useful as a supplementary sanity check alongside NPV, provided the differential stream is conventional (single sign change).
- **Communicating results to non-technical stakeholders**: a percentage figure is often more intuitive than a dollar NPV figure for executive communication, provided its limitations are disclosed.
- **Screening against a minimum threshold**: as a go/no-go filter when combined with, not substituted for, NPV-based ranking.

### Common Pitfalls (Summary)

- **Computing IRR on an all-negative (pure cost) cash flow stream**, which has no real solution.
- **Accepting a spreadsheet's single IRR output without checking for multiple roots** when cash flows change sign more than once.
- **Ranking mutually exclusive, differently-scaled options by IRR** rather than NPV.
- **Ignoring the unrealistic reinvestment rate assumption** embedded in standard IRR, particularly for high-IRR projects.
- **Applying `IRR()` to irregularly spaced cash flows** instead of `XIRR()`.

### Conclusion

IRR's intuitive appeal as a single percentage figure makes it a tempting shorthand for Make-or-Buy financial communication, but its mathematical fragility — particularly its inapplicability to pure cost streams, vulnerability to multiple roots, scale insensitivity, and unrealistic reinvestment assumption — means it should be treated as a supplementary diagnostic at most. NPV (or Equivalent Annual Cost when comparing unequal-life alternatives) remains the primary, theoretically sound criterion for Make-or-Buy decision-making.

**Related Topics**

- Net Present Value (NPV) as Primary Decision Criterion
- Modified Internal Rate of Return (MIRR) Calculation
- Equivalent Annual Cost for Unequal Asset Lives
- Incremental Cash Flow Analysis for Mutually Exclusive Alternatives
- Descartes' Rule of Signs and Polynomial Root-Finding in Finance
- Capital Rationing and Profitability Index
- Sensitivity Analysis and NPV Profiles