## Weighted Average Cost of Capital and Hurdle Rates


### Overview

Weighted Average Cost of Capital (WACC) is the blended rate of return a firm must generate on its assets to satisfy both debt and equity providers. In TCO and Make-or-Buy analysis, WACC (and derived hurdle rates) serves as the benchmark discount rate against which project NPVs are evaluated and against which the relative attractiveness of internal investment ("Make") versus external procurement ("Buy") is judged.

**Key Points**

- WACC represents the opportunity cost of capital for investments of average firm risk.
- A hurdle rate is the minimum acceptable rate of return for a specific decision, often derived from WACC plus a risk adjustment.
- Both concepts are foundational for capital budgeting screens applied to Make-or-Buy capital expenditure decisions.

### WACC Formula and Components

$$WACC = \frac{E}{V} \cdot r_e + \frac{D}{V} \cdot r_d \cdot (1 - T_c)$$

Where:

- $E$ = market value of equity
- $D$ = market value of debt
- $V = E + D$ (total capital)
- $r_e$ = cost of equity
- $r_d$ = pre-tax cost of debt
- $T_c$ = marginal corporate tax rate

#### Cost of Equity ($r_e$) via CAPM

$$r_e = r_f + \beta (r_m - r_f)$$

Where:

- $r_f$ = risk-free rate (typically long-term government bond yield)
- $\beta$ = equity beta, measuring systematic risk relative to the market
- $r_m - r_f$ = equity market risk premium

#### Cost of Debt ($r_d$)

Typically estimated from:

- Yield to maturity on outstanding traded debt, or
- Interest coverage ratio mapped to a synthetic credit rating and corresponding default spread, or
- The firm's actual weighted average interest rate on current borrowings

The after-tax adjustment $(1 - T_c)$ reflects the tax deductibility of interest expense, which reduces the effective cost of debt financing relative to equity.

**Key Points**

- Market values, not book values, should be used for $E$ and $D$ weights wherever obtainable.
- Beta should reflect the risk of the business being financed, not necessarily the parent company's consolidated beta, when evaluating a specific division or project.

### Worked Example

Assume:

- Market value of equity $E$ = $700M
- Market value of debt $D$ = $300M
- Risk-free rate $r_f$ = 4%
- Equity beta $\beta$ = 1.2
- Market risk premium = 5.5%
- Pre-tax cost of debt $r_d$ = 6%
- Corporate tax rate $T_c$ = 25%

Step 1 — Cost of equity:

$$r_e = 4\% + 1.2 \times 5.5\% = 10.6\%$$

Step 2 — After-tax cost of debt:

$$r_d(1 - T_c) = 6\% \times (1 - 0.25) = 4.5\%$$

Step 3 — Weights:

$$\frac{E}{V} = 0.70, \quad \frac{D}{V} = 0.30$$

Step 4 — WACC:

$$WACC = (0.70 \times 10.6\%) + (0.30 \times 4.5\%) = 7.42\% + 1.35\% = 8.77\%$$

**Output**

The firm's WACC is approximately **8.77%**, which serves as the baseline discount rate for average-risk projects, including a general-purpose Make-or-Buy evaluation with firm-typical risk.

### From WACC to Hurdle Rates

A hurdle rate is not always equal to WACC. It is frequently WACC adjusted for:

1. **Project-specific risk** — projects riskier than firm-average operations warrant a premium; less risky, contractually secured cash flows warrant a discount.
2. **Strategic risk buffers** — many firms add 100–500 basis points to WACC as a MARR (Minimum Acceptable Rate of Return) to absorb estimation error, optionality costs, and capital rationing preferences. [Unverified — buffer size is a firm-specific policy choice and varies widely by industry and capital budgeting philosophy.]
3. **Divisional or business-unit risk differentials** — a diversified firm may maintain multiple hurdle rates for divisions with materially different risk profiles (e.g., a stable services division vs. a volatile R&D division).

$$HurdleRate = WACC + RiskPremium_{project}$$

**Key Points**

- Applying a single firm-wide hurdle rate to all projects systematically over-invests in high-risk projects and under-invests in low-risk projects — a well-documented capital budgeting bias.
- In Make-or-Buy decisions, the "Make" option often carries higher execution/operational risk than a "Buy" option with contractually fixed vendor terms, justifying a higher discount rate for Make cash flows.

### Risk-Adjustment Methods for Project-Specific Hurdle Rates

#### Pure-Play Method

Identify comparable publicly traded firms whose primary business matches the risk profile of the project being evaluated; use their unlevered beta, then re-lever it to the evaluating firm's capital structure.

$$\beta_{unlevered} = \frac{\beta_{levered}}{1 + (1 - T_c)\frac{D}{E}}$$



$$\beta_{relevered} = \beta_{unlevered} \times \left[1 + (1 - T_c)\frac{D}{E}\right]_{target firm}$$

#### Build-Up Method

Start from the risk-free rate and add successive risk premiums (equity market premium, size premium, industry premium, company-specific/execution risk premium) — commonly used for private companies or internal divisions lacking traded equity.

#### Scenario/Category-Based Hurdle Rates

Many firms use a simplified risk-tiered hurdle rate table:

| Risk Category | Example | Typical Hurdle Rate Basis |
| --- | --- | --- |
| Cost reduction / efficiency (low risk) | Automating an existing process | WACC or WACC − 100bps |
| Capacity expansion (moderate risk) | Adding a new production line | WACC |
| New product/market (high risk) | New technology platform build | WACC + 300–500bps |
| Regulatory/mandatory compliance | Safety system upgrade | Often evaluated outside NPV screen (mandatory) |

**Key Points**

- Category-based tables trade theoretical precision for practical consistency across a large capital budgeting portfolio.
- Make-or-Buy decisions for mature, well-understood processes typically sit in the low-to-moderate risk tier; decisions involving unproven internal capability sit higher.

### Applying WACC and Hurdle Rates in Make-or-Buy NPV Screening

```mermaid
flowchart TD
    A[Estimate cash flows: Make option] --> B[Assess risk tier of Make cash flows]
    C[Estimate cash flows: Buy option] --> D[Assess risk tier of Buy cash flows]
    B --> E[Select Make discount rate
WACC + risk premium if applicable]
    D --> F[Select Buy discount rate
often cost of debt or WACC]
    E --> G[Compute NPV Make]
    F --> H[Compute NPV Buy]
    G --> I{Compare NPV Make vs NPV Buy}
    H --> I
    I --> J[Select lower-cost option
subject to sensitivity check]
```

### Common Pitfalls

- **Using book value weights** instead of market value weights for $E$ and $D$, which distorts WACC when a firm's stock has appreciated or declined significantly from book value.
- **Applying parent-company WACC to a subsidiary or project with a materially different risk profile.**
- **Forgetting the after-tax adjustment on cost of debt**, overstating WACC.
- **Treating the hurdle rate as fixed across all decision types**, ignoring that Make-or-Buy options frequently carry asymmetric risk.
- **Circular reference errors** in spreadsheet models when equity value depends on the valuation being computed (common when using market cap derived from a DCF that itself uses WACC).

### Conclusion

WACC provides the theoretically grounded baseline discount rate for firm-average-risk decisions, while hurdle rates translate that baseline into a practical, risk-differentiated screening threshold for individual capital allocation decisions. In Make-or-Buy analysis specifically, correctly differentiating the hurdle rate applied to internal execution risk versus external contractual certainty is often more decision-relevant than the precision of the base WACC calculation itself.

**Related Topics**

- Capital Asset Pricing Model (CAPM) Deep Dive
- Beta Estimation and Unlevering/Relevering Techniques
- Capital Structure and Optimal Debt-Equity Mix
- Risk-Adjusted NPV vs. Certainty-Equivalent Methods
- Real Options Valuation in Make-or-Buy Decisions
- Divisional Cost of Capital Allocation
- Capital Rationing and Project Ranking under Multiple Hurdle Rates