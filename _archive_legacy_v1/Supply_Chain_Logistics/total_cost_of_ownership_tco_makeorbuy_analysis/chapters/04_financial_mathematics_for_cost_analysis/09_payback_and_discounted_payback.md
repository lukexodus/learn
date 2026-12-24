## Payback and Discounted Payback

### Overview

Payback period and discounted payback period measure how long it takes for a project's cumulative cash flows to recover its initial investment. These metrics are widely used in TCO and Make-or-Buy analysis as liquidity-oriented screening tools, valued for their simplicity and intuitive communication, but they carry significant theoretical limitations that make them unsuitable as a sole decision criterion.

**Key Points**

- Payback period measures time to recoup investment using **undiscounted** cash flows; discounted payback applies the time value of money using a specified discount rate.
- Both metrics answer "how quickly do we get our money back?" rather than "how much value does this create?" — a fundamentally different question than NPV addresses.
- Payback metrics are best used as a supplementary risk/liquidity screen alongside NPV, not as the primary Make-or-Buy decision criterion.

### Payback Period Formula

For even (uniform) annual cash flows:

$$Payback\ Period = \frac{Initial\ Investment}{Annual\ Cash\ Flow}$$

For uneven cash flows, payback is found by accumulating cash flows period by period until the cumulative sum equals or exceeds the initial investment:

$$Payback\ Period = A + \frac{B}{C}$$

Where:

- $A$ = last period with a negative cumulative cash flow
- $B$ = absolute value of cumulative cash flow at the end of period $A$
- $C$ = cash flow occurring during the period following $A$

### Worked Example — Simple Payback

**Make option:** $300,000 upfront investment, generating net savings of $120,000/year versus outsourcing.

| Year | Cash Flow | Cumulative Cash Flow |
| --- | --- | --- |
| 0 | -300,000 | -300,000 |
| 1 | +120,000 | -180,000 |
| 2 | +120,000 | -60,000 |
| 3 | +120,000 | +60,000 |
| 4 | +120,000 | +180,000 |

Payback occurs between year 2 and year 3:

$$Payback = 2 + \frac{60{,}000}{120{,}000} = 2.5\ years$$

**Output**

The Make option recovers its initial investment in **2.5 years** under simple (undiscounted) payback.

### Discounted Payback Period

Discounted payback applies the discount rate to each period's cash flow before accumulating, addressing the core weakness of simple payback (ignoring the time value of money).

$$PV(CF_t) = \frac{CF_t}{(1+r)^t}$$

Using the same example with $r = 9\%$:

| Year | Cash Flow | Discount Factor | Discounted CF | Cumulative Discounted CF |
| --- | --- | --- | --- | --- |
| 0 | -300,000 | 1.0000 | -300,000 | -300,000 |
| 1 | +120,000 | 0.9174 | +110,088 | -189,912 |
| 2 | +120,000 | 0.8417 | +101,004 | -88,908 |
| 3 | +120,000 | 0.7722 | +92,664 | +3,756 |
| 4 | +120,000 | 0.7084 | +85,008 | +88,764 |

Discounted payback occurs between year 2 and year 3:

$$Discounted\ Payback = 2 + \frac{88{,}908}{92{,}664} \approx 2.96\ years$$

**Output**

The discounted payback period is approximately **2.96 years** — notably longer than the simple payback of 2.5 years, since discounting reduces the effective value of each future cash inflow used to recover the initial outlay.

**Key Points**

- Discounted payback will always be equal to or longer than simple payback for any project with a conventional cash flow pattern, since discounting reduces the present value of future recovery cash flows.
- If a project's cumulative discounted cash flows never turn positive within the analysis horizon, the project has an infinite discounted payback period — equivalent to saying its NPV over that horizon is negative.

### Payback as a Screening Threshold

Many organizations set a maximum acceptable payback period (e.g., "no capital project may exceed a 3-year payback") as a portfolio-wide risk-management policy, particularly for Make-or-Buy capital investments where liquidity and capital availability are constraints.

```mermaid
flowchart TD
    A[Estimate period-by-period
cash flows for Make option] --> B[Compute simple payback period]
    A --> C[Apply discount rate to
each period's cash flow]
    C --> D[Compute discounted payback period]
    B --> E{Payback within
organizational threshold?}
    D --> E
    E -- Yes --> F[Passes liquidity screen;
proceed to NPV/MIRR evaluation]
    E -- No --> G[Flag for further review;
may still proceed if
strategic NPV justifies it]
```

**Key Points**

- Payback thresholds are a risk-management heuristic, not a value-maximization rule — a project rejected on payback grounds may still have a strongly positive NPV, and vice versa.
- Industries or firms facing significant liquidity constraints, capital rationing, or high technology obsolescence risk often weight payback more heavily than NPV-optimal theory would suggest, as a deliberate risk-management choice.

### Comparing Payback Metrics to NPV-Based Methods

| Characteristic | Simple Payback | Discounted Payback | NPV |
| --- | --- | --- | --- |
| Time value of money | Ignored | Incorporated | Fully incorporated |
| Cash flows beyond payback point | Ignored entirely | Ignored entirely | Fully included |
| Output unit | Time (years) | Time (years) | Currency ($) |
| Value-maximization basis | No | No | Yes |
| Liquidity/risk insight | Strong, intuitive | Strong, more rigorous | Indirect |
| Ease of stakeholder communication | Very high | High | Moderate |

**Key Points**

- Both payback variants share the critical flaw of **ignoring all cash flows occurring after the payback point**, which can favor a project with a fast initial payback but poor long-term economics over a project with slower payback but substantially higher lifetime value.
- Discounted payback improves on simple payback by incorporating time value of money but does not resolve the fundamental "ignores post-payback cash flows" limitation.

### Application to Make-or-Buy Comparison

When comparing Make and Buy options with payback logic, the metric is often reframed as: **"how long until the cumulative savings from Make exceed the incremental upfront cost versus Buy?"** — i.e., payback computed on the *differential* cash flow stream, analogous to the differential framing used for IRR/MIRR.

$$\Delta CF_t = Cost_{Buy,t} - Cost_{Make,t}$$

If Make requires a larger upfront investment than Buy but generates lower ongoing costs, the differential payback tells decision-makers how many years of operation are needed before the "Make premium" is recovered through lower operating costs — a figure often more intuitive to non-financial stakeholders than an NPV dollar comparison.

**Key Points**

- Differential payback is particularly relevant when decision-makers have an explicit maximum tolerance for how long they are willing to carry the additional upfront risk of the Make option.
- As with differential IRR/MIRR, differential payback should be a supplementary communication tool rather than the primary basis for the Make-or-Buy recommendation.

### Common Pitfalls

- **Using payback as the sole decision criterion**, ignoring value created (or destroyed) by cash flows occurring after the payback threshold — this can lead to systematically rejecting high-NPV, longer-horizon Make investments in favor of short-payback Buy options with lower total value.
- **Using simple (undiscounted) payback as if it accounts for the time value of money.**
- **Applying an arbitrary payback threshold** without linking it to an actual liquidity constraint, capital rationing limit, or risk policy rationale.
- **Comparing payback periods across options with materially different total lifespans** without also comparing terminal value or total NPV over a common horizon.
- **Treating "faster payback" as equivalent to "better decision"** when the faster-payback option may have significantly lower total value creation.

### Conclusion

Payback and discounted payback offer intuitive, liquidity-focused perspectives on Make-or-Buy alternatives and remain popular for their communicability and simplicity, with discounted payback offering a meaningful improvement by incorporating the time value of money. However, because both metrics disregard all value created after the payback point, they should be used as a supplementary risk/liquidity screen alongside — never as a replacement for — NPV-based analysis when making the final Make-or-Buy recommendation.

**Related Topics**

- Net Present Value (NPV) as Primary Decision Criterion
- Internal Rate of Return and Its Pitfalls
- Modified Internal Rate of Return
- Capital Rationing and Liquidity Constraints in Capital Budgeting
- Equivalent Annual Cost for Unequal Asset Lives
- Differential (Incremental) Cash Flow Analysis
- Risk-Adjusted Discount Rate Selection