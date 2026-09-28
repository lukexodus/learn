## Equivalent Annual Cost and Annualized Comparisons

### Overview

Equivalent Annual Cost (EAC) converts the total present value of an asset's or option's costs into a single, hypothetical equal annual payment over its useful life, expressed at an equivalent economic value. In TCO and Make-or-Buy analysis, EAC is the essential tool for comparing alternatives with **unequal time horizons** — a situation where raw NPV comparison is misleading because it does not account for differing asset lifespans or contract durations.

**Key Points**

- EAC answers: "what constant annual cost, over this option's useful life, is economically equivalent to its total discounted cost stream?"
- EAC is required whenever comparing Make and Buy alternatives with different useful lives (e.g., a 7-year internal system build vs. a 3-year renewable vendor contract).
- Comparing raw NPVs of options with different time horizons without annualizing is one of the most common and consequential errors in Make-or-Buy financial analysis.

### The Unequal-Life Problem

Comparing the NPV of a 3-year contract directly against the NPV of a 7-year asset inherently favors the shorter-life option, because its total cost stream simply covers fewer years — it is not a fair comparison of cost *efficiency* over time. EAC resolves this by normalizing both options to a common "per year" basis.

### Formula

$$EAC = \frac{NPV_{costs} \times r}{1 - (1+r)^{-n}} = \frac{NPV_{costs}}{Annuity\ Factor(r, n)}$$

Where:

- $NPV_{costs}$ = present value of the total cost stream for the option (typically a negative value, or treated as an absolute magnitude)
- $r$ = discount rate
- $n$ = useful life (number of periods) of that specific option
- $Annuity\ Factor(r, n) = \frac{1 - (1+r)^{-n}}{r}$ = present value of a $1 annuity for $n$ periods at rate $r$

This formula converts the lump-sum present value into the level annual payment that has the same present value when discounted at $r$ over $n$ periods.

**Key Points**

- The annuity factor (also called the present value interest factor of an annuity, PVIFA) is the same building block used in loan amortization and lease payment calculations.
- Each option's own useful life $n$ is used in its own EAC calculation — this is precisely what allows fair comparison across different asset lives.

### Worked Example

**Option A (Buy): 3-year vendor contract**

- NPV of total contract costs over 3 years, discounted at 7%: $540,000

$$Annuity\ Factor(7\%, 3) = \frac{1 - (1.07)^{-3}}{0.07} = \frac{1 - 0.8163}{0.07} = 2.624$$



$$EAC_{Buy} = \frac{540{,}000}{2.624} \approx \$205{,}790\ per\ year$$

**Option B (Make): 7-year internal system**

- NPV of total cost stream (upfront capex + annual opex) over 7 years, discounted at 7%: $1,150,000

$$Annuity\ Factor(7\%, 7) = \frac{1 - (1.07)^{-7}}{0.07} = \frac{1 - 0.6227}{0.07} = 5.389$$



$$EAC_{Make} = \frac{1{,}150{,}000}{5.389} \approx \$213{,}400\ per\ year$$

**Output**

| Option | Total NPV (raw) | Useful Life | EAC (per year) |
| --- | --- | --- | --- |
| Buy (3-yr contract) | $540,000 | 3 years | $205,790 |
| Make (7-yr system) | $1,150,000 | 7 years | $213,400 |

Comparing raw NPV would incorrectly suggest Buy is dramatically cheaper ($540,000 vs. $1,150,000) simply because it covers less than half the time horizon. Once annualized, the true cost-efficiency gap narrows substantially: Buy costs approximately **$205,790/year** versus Make's **$213,400/year** — a difference of roughly $7,600/year (about 3.7%), a far more meaningful and fair basis for comparison than the raw totals suggest.

### Decision Process

```mermaid
flowchart TD
    A[Identify Make option:
cash flows and useful life n1] --> B[Compute NPV of Make
cost stream]
    C[Identify Buy option:
cash flows and useful life n2] --> D[Compute NPV of Buy
cost stream]
    B --> E{n1 equal to n2?}
    D --> E
    E -- Yes --> F[Compare raw NPVs directly;
EAC not required]
    E -- No --> G[Compute EAC for Make
using n1 and discount rate]
    E -- No --> H[Compute EAC for Buy
using n2 and discount rate]
    G --> I[Compare EAC values;
lower EAC per year preferred]
    H --> I
```

**Key Points**

- EAC is unnecessary — and raw NPV comparison is valid — only when both options share the exact same useful life/time horizon.
- Whenever asset lives, contract terms, or replacement cycles differ between Make and Buy alternatives, EAC (or an equivalent common-horizon replacement-chain method) is required for a defensible comparison.

### Alternative: Replacement Chain (Common Horizon) Method

An alternative to EAC is explicitly modeling a **common analysis horizon** by chaining repeated replacements of the shorter-life option until both reach a common multiple of their respective lives (e.g., comparing a 3-year contract renewed twice, for 6 years total, against a hypothetical extension or partial year of a 7-year asset — often requiring a least-common-multiple horizon or an explicit terminal value assumption for the partially-used longer-life asset).

**Key Points**

- The replacement chain method produces mathematically equivalent rankings to EAC when replacement cash flows are assumed constant (i.e., the contract or asset can be renewed/replaced on identical terms indefinitely).
- EAC is generally preferred in practice because it avoids the need to find a common multiple of very different life spans (e.g., a 3-year and 7-year comparison would require a 21-year common horizon under strict replacement chaining) and avoids compounding uncertainty from assuming identical future replacement terms far into the future.
- When future replacement costs are expected to differ materially from current costs (e.g., due to anticipated technology cost declines or vendor price escalation), the replacement chain method with explicitly varied future cash flows is more accurate than EAC's implicit assumption of identical repeating cash flows.

### EAC for Perpetual/Indefinite Comparisons

When an option is expected to be replaced indefinitely on similar terms (a common assumption for steady-state operational infrastructure), EAC can be interpreted as an annualized cost applicable in perpetuity, useful for long-run steady-state cost comparisons independent of the specific finite horizon initially modeled.

$$EAC_{perpetuity\ interpretation} \approx EAC$$

(The EAC figure itself already represents the constant annual payment; treating it as continuing indefinitely is a reasonable simplification when replacement on similar terms is expected, but should be flagged as an assumption.)

**Key Points**

- This interpretation is an assumption, not a guarantee — real-world replacement costs, vendor pricing, and technology costs evolve over time and may not remain constant across future replacement cycles. [Inference — actual future replacement economics depend on market and technology trends specific to the asset class being analyzed.]

### Common Pitfalls

- **Comparing raw NPVs of options with different useful lives directly**, systematically favoring the shorter-horizon option regardless of true annual cost efficiency.
- **Using the wrong annuity factor period** — applying the Buy option's life to the Make option's NPV (or vice versa) rather than each option's own useful life.
- **Assuming identical replacement costs indefinitely** without flagging this as a simplifying assumption when real-world price escalation or technology change is likely.
- **Mixing nominal and real cash flows** within the same EAC calculation (see Discount Rate Selection for the real vs. nominal distinction).
- **Ignoring terminal/salvage value** in the Make option's NPV before annualizing, which understates the true annualized cost advantage of an option with meaningful residual asset value.

### Conclusion

Equivalent Annual Cost is the standard, defensible method for comparing Make-or-Buy alternatives with different useful lives or contract terms, converting each option's total discounted cost into a comparable per-year figure. Skipping this normalization step — comparing raw NPVs of unequal-life options directly — is one of the most common and financially consequential errors in TCO-based Make-or-Buy analysis, frequently biasing decisions toward shorter-horizon options regardless of their true annualized cost efficiency.

**Related Topics**

- Net Present Value (NPV) as Primary Decision Criterion
- Discount Rate Selection for Cash Flows of Differing Risk
- Replacement Chain / Common Horizon Analysis
- Annuity and Perpetuity Valuation Fundamentals
- Terminal Value and Salvage Value Estimation
- Lease-vs-Buy Financial Modeling
- Real vs. Nominal Cash Flow Treatment