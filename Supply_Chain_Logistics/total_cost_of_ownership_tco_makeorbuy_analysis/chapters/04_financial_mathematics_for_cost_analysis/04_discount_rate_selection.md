## Discount Rate Selection

### Overview

Discount rate selection determines how future cash flows are converted into present-value terms within a Total Cost of Ownership (TCO) or Make-or-Buy analysis. The discount rate encodes the time value of money, the risk profile of the cash flows, and the opportunity cost of capital. An incorrectly chosen discount rate can reverse the outcome of a make-or-buy decision even when the underlying cash flow estimates are accurate.

**Key Points**

- The discount rate reflects the return that could be earned on an alternative investment of equivalent risk.
- Selecting a rate that is too low overstates the present value of future costs/savings; too high understates them.
- The rate chosen must match the risk and financing structure of the specific cash flows being discounted, not simply a corporate default.

### Time Value of Money Foundation

The present value $PV$ of a future cash flow $CF_t$ received at time $t$, given discount rate $r$, is:

$$PV = \frac{CF_t}{(1+r)^t}$$

For a stream of cash flows over $n$ periods:

$$NPV = \sum_{t=0}^{n} \frac{CF_t}{(1+r)^t}$$

In TCO analysis, $CF_t$ typically represents net cost outflows (acquisition, maintenance, disposal) rather than revenue-generating cash flows, so the NPV of a TCO stream is usually interpreted as a "cost NPV" — lower (less negative) is better.

**Key Points**

- Small changes in $r$ compound geometrically over long asset lifespans (e.g., 10–20 year equipment or infrastructure).
- Discounting is most consequential for decisions with long time horizons and back-loaded costs (e.g., decommissioning, warranty liabilities).

### Common Discount Rate Methodologies

#### 1. Weighted Average Cost of Capital (WACC)

The most common corporate default, WACC blends the cost of equity and after-tax cost of debt:

$$WACC = \frac{E}{V} \cdot r_e + \frac{D}{V} \cdot r_d \cdot (1 - T_c)$$

Where:

- $E$ = market value of equity, $D$ = market value of debt, $V = E + D$
- $r_e$ = cost of equity (often via CAPM), $r_d$ = cost of debt
- $T_c$ = corporate tax rate

WACC is appropriate when the project or asset under evaluation has risk characteristics similar to the firm's average operations. It is a poor choice for evaluating a single IT system or outsourcing decision whose risk profile diverges meaningfully from the firm's overall business risk.

#### 2. Cost of Capital (Project-Specific / Risk-Adjusted)

When the cash flows under analysis carry different risk than the firm average (e.g., a novel technology deployment vs. a mature core business), a project-specific hurdle rate is used, often derived by adjusting WACC up or down for relative risk (pure-play or build-up method).

#### 3. Weighted Average Cost of Debt (Cost of Debt Only)

Used when the asset acquisition is financed entirely and specifically through debt (e.g., an equipment loan or lease) and the decision is a pure financing/timing choice rather than a capital-allocation choice under uncertainty. Using cost of debt alone is common in lease-vs-buy sub-analyses.

#### 4. Risk-Free Rate / Government Bond Yield

Appropriate only when cash flows are contractually certain (e.g., fixed lease payments with no performance risk). Using the risk-free rate for uncertain operational savings understates risk and overstates the attractiveness of the option with more uncertain future costs — a common analytical error in Make-or-Buy studies that favor "Make" scenarios with optimistic in-house savings projections.

#### 5. Hurdle Rate / Minimum Acceptable Rate of Return (MARR)

An internally mandated threshold (often WACC plus a risk premium buffer) used for capital budgeting screening. Many organizations set a MARR of WACC + 200–500 basis points to account for estimation error and strategic risk appetite.

#### 6. Social Discount Rate

Used in public-sector or regulated-utility TCO analyses (e.g., government infrastructure Make-or-Buy decisions), reflecting societal time preference rather than private capital cost. Typically lower than private-sector WACC (commonly cited ranges of 3–7% in public policy guidance, though rates vary by jurisdiction). [Unverified — consult current jurisdiction-specific guidance, as social discount rates are periodically revised by treasury/finance ministries.]

**Key Points**

- Match the discount rate methodology to the financing structure and risk profile of the specific decision, not a single enterprise-wide number applied indiscriminately.
- Public-sector and private-sector analyses use fundamentally different rate philosophies.

### Selecting the Appropriate Rate for Make-or-Buy Analysis

| Cash Flow Characteristic | Suggested Rate Basis |
| --- | --- |
| Firm-average risk operational costs | WACC |
| Debt-financed asset purchase (lease vs. buy) | After-tax cost of debt |
| Contractually fixed vendor payments | Rate close to risk-free / cost of debt |
| Uncertain in-house operational savings | WACC or risk-adjusted hurdle rate |
| High-uncertainty/strategic technology bet | WACC + risk premium |
| Public sector / regulated infrastructure | Social discount rate per government guidance |

A frequent methodological pitfall in Make-or-Buy TCO models is applying **asymmetric discounting** — using a low rate (e.g., cost of debt) for the "Buy" option's contractual payments while implicitly using an even lower or zero effective rate for "Make" option's projected in-house savings. Consistency requires that cash flows of comparable certainty be discounted at comparable rates.

**Example**

A company compares outsourcing IT support (Buy: fixed annual fee of $500,000 for 5 years) versus building an internal team (Make: projected net cost of $450,000/year, but with execution risk on hiring and productivity ramp-up).

- Buy cash flows are contractually fixed → discount at cost of debt, e.g., 5%.
- Make cash flows are uncertain (ramp-up risk, turnover risk) → discount at WACC, e.g., 9%, or WACC + risk premium (e.g., 11%) to reflect execution uncertainty.

$$PV_{Buy} = \sum_{t=1}^{5} \frac{500{,}000}{(1.05)^t} \approx 2{,}164{,}740$$



$$PV_{Make} = \sum_{t=1}^{5} \frac{450{,}000}{(1.11)^t} \approx 1{,}663{,}930$$

Even though Make appears cheaper on undiscounted totals ($2,250,000 vs $2,500,000), the risk-adjusted comparison still favors Make in this case — but the gap narrows substantially versus using a single flat rate for both, illustrating why differentiated discounting changes decision sensitivity, not just magnitude.

### Sensitivity Analysis on Discount Rate

Because discount rate selection involves judgment, best practice requires testing decision robustness across a range of plausible rates rather than relying on a single point estimate.

```mermaid
flowchart LR
    A[Identify cash flow streams] --> B[Assess risk/certainty of each stream]
    B --> C[Select base rate methodology]
    C --> D[WACC / Cost of Debt / Risk-Free / Social Rate]
    D --> E[Compute NPV at base rate]
    E --> F[Run sensitivity: rate ± 200-400 bps]
    F --> G{Decision reverses under
plausible rate range?}
    G -- Yes --> H[Flag decision as rate-sensitive;
seek additional data or
qualitative tiebreakers]
    G -- No --> I[Decision robust to
discount rate assumption]
```

**Key Points**

- A decision that flips sign (Make vs. Buy) within a plausible discount rate band (e.g., 5%–12%) should be flagged as high-uncertainty rather than reported as a clean recommendation.
- Sensitivity tables (rate vs. NPV) are the standard deliverable for presenting this risk to decision-makers.

### Inflation and Real vs. Nominal Rates

Discount rates and cash flows must be consistently either nominal (including inflation) or real (excluding inflation). Mixing them is a common error.

The Fisher equation relates the two:

$$(1 + r_{nominal}) = (1 + r_{real})(1 + i)$$

Where $i$ is the expected inflation rate. If TCO cash flows are projected in nominal (inflated) dollars, the nominal discount rate must be used; if projected in constant/real dollars, the real rate must be used.

**Key Points**

- TCO models spanning long horizons (>5 years) should explicitly state whether cash flows and the discount rate are nominal or real.
- Inconsistent treatment silently biases NPV comparisons, particularly for Make-or-Buy decisions where cost escalation assumptions differ between internal labor (often wage-inflation linked) and vendor contracts (often fixed or CPI-indexed).

### Common Pitfalls

- **Using a single corporate hurdle rate for all decisions** regardless of actual risk, ignoring that vendor contracts and in-house execution carry different risk profiles.
- **Ignoring tax effects** on the cost of debt component when computing WACC.
- **Failing to run sensitivity analysis**, presenting a single NPV figure as if discount rate were a known constant rather than an assumption.
- **Mixing real and nominal cash flows** with a mismatched discount rate.
- **Applying private-sector WACC to public-sector or non-profit decisions**, where a social discount rate is more appropriate.

### Next Steps

- **Weighted Average Cost of Capital (WACC) Calculation** — deep-dive into CAPM-based cost of equity estimation
- **Net Present Value (NPV) and Internal Rate of Return (IRR) in TCO Models**
- **Real vs. Nominal Cash Flow Modeling**
- **Sensitivity and Scenario Analysis Techniques**
- **Risk-Adjusted Discount Rates and the Build-Up Method**
- **Lease-vs-Buy Financial Modeling**
- **Inflation Forecasting for Multi-Year Cost Projections**