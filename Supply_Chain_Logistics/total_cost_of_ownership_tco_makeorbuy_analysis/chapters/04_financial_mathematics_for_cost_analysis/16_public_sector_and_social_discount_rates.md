## Public Sector and Social Discount Rates


### Overview

Public sector and social discount rates apply distinct methodologies from private-sector WACC-based approaches when evaluating Make-or-Buy decisions within government agencies, regulated utilities, non-profits, or public-private partnership arrangements. Because public investments are typically evaluated on societal welfare grounds rather than shareholder return, official guidance bodies (such as the U.S. Office of Management and Budget and the UK's HM Treasury) prescribe specific discount rate frameworks that differ meaningfully from private capital markets-based WACC.

**Key Points**

- Social discount rates reflect society's time preference for consumption and the opportunity cost of displaced private investment, rather than a specific firm's cost of capital.
- Official guidance rates are periodically revised, so any specific figure used in a public-sector Make-or-Buy analysis should be checked against the current version of the relevant governing circular or guidance document at the time of analysis.
- Public sector Make-or-Buy decisions (e.g., insourcing vs. outsourcing a government service) are typically required to use the officially mandated rate rather than an agency-specific or project-specific WACC.

### U.S. Federal Guidance: OMB Circular A-4 and A-94

The U.S. government prescribes different discount rate frameworks depending on the type of analysis:

#### Circular A-4 (Regulatory Analysis)

Per the OMB Circular A-4 Appendix (revised November 2023, valid through 2026), this appendix is updated every three years, with the current version valid until a subsequent update is released in 2026. The appendix provides a full discount factor table rather than a single flat rate, reflecting a declining discount rate schedule over long time horizons. [reginfo](https://www.reginfo.gov/public/jsp/EO/fedRegReview/CircularA4Appendix.pdf)

#### Circular A-94 (Benefit-Cost and Lease-Purchase Analysis)

Under the framework described in Circular A-94 Appendix D, the real risk-free rate used in calculating the real social discount rate is set at 2.0 percent, based on inflation as measured by the personal consumption expenditure index. OMB's default risk premium for covered analyses is 1.1 percent, calculated using a consumption capital asset pricing model that multiplies the market risk premium by the correlation between market risk and net government investment benefits. The resulting social discount rate is 2.0 percent for certainty-equivalent valuations, or 3.1 percent when certainty equivalents are not calculated and no project-specific risk premium applies. [CircularA 94AppendixD +2](https://bidenwhitehouse.archives.gov/wp-content/uploads/2023/11/CircularA-94AppendixD.pdf)

For lease-purchase and cost-effectiveness analyses specifically, OMB Circular A-94 Appendix C discount rates are updated annually as interest rate and inflation assumptions in the federal Budget change, with the 2026 rates issued via a March 2026 OMB memorandum. These Appendix C rates apply specifically to lease-purchase and cost-effectiveness analyses, not to regulatory analysis or public investment benefit-cost analysis — a critical distinction for public-sector Make-or-Buy practitioners, since a government lease-vs-buy decision (a direct Make-or-Buy analog) falls under this specific, annually-updated rate rather than the broader regulatory analysis rate. [whitehouse](https://www.whitehouse.gov/wp-content/uploads/2026/03/M-26-09-2026-Discount-Rates-for-OMB-Circular-No.-A-94.pdf)[whitehouse](https://www.whitehouse.gov/wp-content/uploads/2026/03/M-26-09-2026-Discount-Rates-for-OMB-Circular-No.-A-94.pdf)

**Key Points**

- Public-sector analysts must identify which specific OMB circular governs their analysis type (regulatory, general benefit-cost, or lease-purchase/cost-effectiveness), since each carries a different discount rate and update cadence.
- Because these rates are revised periodically (Appendix A-4 every three years; Appendix C annually), analysts should always verify the current rate against the latest published guidance rather than relying on a previously cited figure, particularly for lease-purchase Make-or-Buy comparisons in government contexts.

### UK Guidance: HM Treasury Green Book

The UK's public sector appraisal framework, known as the Green Book, prescribes a **Social Time Preference Rate (STPR)**. As of the February 2026 Green Book, the STPR is set at 3.5% in real terms for short-term proposals with a time horizon of up to 30 years, comprising a time preference component and a wealth effect component. [service](https://assets.publishing.service.gov.uk/media/698488ab2df808759a7bd70f/Green_Book_supplementary_guidance_-_discounting.pdf)

However, a subsequent independent review commissioned by HM Treasury has recommended changes: the Green Book Discount Rate Review, dated June 30, 2026, recommends applying a real discount rate of 3% for maturities up to 30 years, comprised of a 2% risk-free rate and a 1% adjustment for project systematic risk, applied uniformly across project types including health and environment, unless an exceptional case is made for a project-specific risk premium or for projects with significant social insurance properties. [service](https://assets.publishing.service.gov.uk/media/6a43915e7ac6fd9c6a94abbe/Findings_and_Recommendations_-_Green_Book_Discount_Rate_Review.pdf)

**Key Points**

- This review's recommendations were not stated as official HM Treasury policy at publication — the report explicitly states it does not represent HM Treasury's views or constitute HM Treasury policy — so analysts should confirm whether the Green Book has been formally updated to reflect these recommendations before applying a 3% (rather than 3.5%) rate. [service](https://assets.publishing.service.gov.uk/media/6a43915e7ac6fd9c6a94abbe/Findings_and_Recommendations_-_Green_Book_Discount_Rate_Review.pdf)
- The STPR's two-component structure (time preference plus wealth effect) reflects a theoretically distinct rationale from WACC — it is built from assumptions about societal consumption growth and utility, not from capital market pricing of risk and return.

### Comparison: Social Discount Rate vs. Private-Sector WACC

| Characteristic | Private-Sector WACC | Social Discount Rate |
| --- | --- | --- |
| Basis | Capital markets: cost of equity and debt | Societal time preference and opportunity cost of displaced investment |
| Typical magnitude | Often 7–12% nominal, firm-specific | Typically lower, often 2–4% real (varies by jurisdiction and guidance) |
| Governing authority | Firm's own capital structure and market data | Government/treasury circular or guidance document |
| Update frequency | Continuous (market-driven) | Periodic, formal revision cycle (e.g., every 1–3 years) |
| Real vs. nominal convention | Often nominal by default | Frequently specified in real terms |
| Risk treatment | Embedded in beta/credit spread | Explicit separate risk premium component in some frameworks |

**Key Points**

- The social discount rate is materially lower than typical private-sector WACC figures, reflecting the different objective (societal welfare vs. shareholder return) and the government's generally lower cost of borrowing and broader risk-pooling capacity.
- A private contractor bidding on a Make-or-Buy decision *for* a government agency should generally use the officially mandated public-sector rate for the analysis submitted to that agency, even if the contractor's own internal capital budgeting uses a different (typically higher) WACC-based rate for its own investment decisions.

### Application Framework for Public-Sector Make-or-Buy Analysis

```mermaid
flowchart TD
    A[Public sector or regulated entity
Make-or-Buy decision] --> B[Identify governing jurisdiction
and analysis type]
    B --> C{US federal analysis?}
    C -- Yes, lease-purchase/
cost-effectiveness --> D[Use current OMB Circular A-94
Appendix C rate, updated annually]
    C -- Yes, general benefit-cost --> E[Use current OMB Circular A-94
Appendix D social discount rate]
    C -- Yes, regulatory analysis --> F[Use current OMB Circular A-4
Appendix discount factor table]
    B --> G{UK public sector
analysis?}
    G -- Yes --> H[Use current HM Treasury
Green Book STPR]
    D --> I[Verify rate against most
recent published guidance]
    E --> I
    F --> I
    H --> I
    I --> J[Apply rate consistently to
real or nominal cash flows
per guidance convention]
```

**Key Points**

- Because both U.S. and UK frameworks are under periodic review or revision (as evidenced by the pending independent Green Book review), analysts should treat any specific rate as time-bound and re-verify it against the latest official publication before finalizing a public-sector Make-or-Buy analysis.
- Most public-sector guidance specifies rates in **real** terms, requiring analysts to ensure cash flow projections are also expressed in real (constant-dollar) terms for consistency, or to convert appropriately via the Fisher equation if working with nominal projections.

### Why Public-Sector Rates Matter for Make-or-Buy Decisions

- **Insourcing vs. outsourcing government services**: A government agency deciding whether to build internal capability (Make) or contract externally (Buy) must generally apply the mandated social/public discount rate to both options' cash flow streams, not a market-based WACC.
- **Lease-purchase decisions**: Government lease-vs-buy analysis for equipment or facilities falls specifically under lease-purchase discount rate guidance (e.g., OMB Circular A-94 Appendix C in the U.S.), which is distinct from the general social discount rate used for broader benefit-cost analysis.
- **Public-private partnerships (PPPs)**: When a government entity evaluates a PPP structure against direct public provision, the discount rate choice can materially affect apparent value-for-money, and improper use of a private-sector WACC (typically higher than the social discount rate) can bias the comparison toward the PPP/outsourced option by understating the true present value of the public-provision alternative's long-term costs.

**Key Points**

- Because the social discount rate is typically lower than private-sector WACC, using the wrong rate systematically biases Make-or-Buy comparisons — applying too high a rate undervalues long-term costs and benefits of the "Make" (in-house/direct provision) option relative to what official guidance would produce.
- This dynamic has been a subject of ongoing methodological debate, particularly regarding whether public agencies should apply a single risk premium framework or differentiate by project risk profile.

### Common Pitfalls

- **Using a private-sector WACC** for a government or public-sector Make-or-Buy analysis where official guidance mandates a specific social discount rate.
- **Applying an outdated rate** without checking the current version of the governing circular or Green Book guidance, given periodic formal revisions.
- **Confusing the general social discount rate with the lease-purchase-specific rate**, when U.S. federal guidance distinguishes between these for different analysis types.
- **Mixing real-rate guidance with nominal cash flow projections** without appropriate conversion via the Fisher equation.
- **Treating a proposed independent review's recommendations as already-adopted official policy**, when such reviews may not yet reflect confirmed guidance changes.

### Conclusion

Public sector and social discount rate frameworks diverge fundamentally from private-sector WACC-based approaches, reflecting societal time preference and the opportunity cost of displaced investment rather than a specific firm's capital structure and market-priced risk. Given that governing bodies such as OMB and HM Treasury periodically revise these rates and methodologies — and that independent reviews may propose further changes — practitioners conducting public-sector Make-or-Buy or TCO analysis should verify the current, officially adopted rate for their specific jurisdiction and analysis type before finalizing any comparison.

**Related Topics**

- Discount Rate Selection for Cash Flows of Differing Risk
- Weighted Average Cost of Capital and Hurdle Rates
- Real vs Nominal Cash Flows
- Public-Private Partnership (PPP) Value-for-Money Analysis
- Lease-vs-Buy Financial Modeling
- Net Present Value (NPV) as Primary Decision Criterion
- Cost-Effectiveness Analysis in Government Procurement