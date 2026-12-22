## Discounting, Prejudgment Interest, and Tax Effects


### Overview

A loss estimated in nominal dollars across several years is not yet a damages figure. Three adjustments connect the economic loss to a lump-sum award at a single date:

1. **Prejudgment interest** (or accumulation) compensates the claimant for the time value of money on losses already suffered but not yet paid.
2. **Discounting** converts losses expected in the future into their present value at the valuation date, so the award does not overcompensate.
3. **Tax effects** determine whether the figure should be stated before or after tax, and whether the award must be adjusted because the award and the lost income are taxed differently.

Each adjustment can move a damages figure by tens of percent, even when the underlying loss forecast is unchanged. Each also rests on a choice (rate, compounding, valuation date, tax basis) that must be consistent with the others.

**Key Points**

- **Valuation date** divides the loss into **past losses** (before the date, accumulated forward with interest) and **future losses** (after the date, discounted back to present value).
- Prejudgment interest is governed mainly by law (statute, contract, or judicial discretion). The expert supplies the calculation but usually does not choose the legal rate. Counsel determines the governing law.
- The discount rate should reflect the **risk of the specific cash flows** being discounted. Rates, cash flows, inflation, and taxes must be on matching bases (nominal with nominal, real with real, pre-tax with pre-tax, after-tax with after-tax).
- Probability-weighted (expected) cash flows paired with a high risk premium can penalize the same uncertainty twice. A conservative forecast discounted at a risk-free rate can understate it.
- **Tax equivalence principle:** if the award is taxed the same way as the lost income would have been, a pre-tax damages figure leaves the claimant in the same after-tax position. Departures (an excluded personal-injury award, a lump sum taxed at a higher bracket, different tax character) call for adjustment or a gross-up, depending on the jurisdiction.
- The legal treatment of interest, discount rates, hindsight, and taxes varies by jurisdiction and claim type. Statutory rates and tax rules change, so verify them for the relevant dates. This material is not legal or tax advice.

### Conceptual Foundation

#### The Damages Timeline

**Refresher: valuation date.** The valuation date is the date as of which the award is stated, commonly the trial or judgment date, though a statute, contract, or court may select another. It is the pivot between accumulation and discounting.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 330" width="680" role="img" aria-labelledby="tvTitle">
<title id="tvTitle">Damages Timeline: Accumulate Forward, Discount Back (svg_diagram)</title>
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Damages Timeline: Accumulate Forward, Discount Back (svg_diagram)</text>
<rect x="60" y="64" width="280" height="196" fill="#4C78A8" fill-opacity="0.08" />
<rect x="340" y="64" width="280" height="196" fill="#54A24B" fill-opacity="0.08" />
<line x1="60" y1="200" x2="620" y2="200" stroke="currentColor" stroke-width="1" />
<line x1="340" y1="56" x2="340" y2="260" stroke="currentColor" stroke-dasharray="5 4" />
<text x="340" y="50" text-anchor="middle" font-size="12" fill="currentColor">Valuation date (judgment)</text>
<rect x="100" y="168" width="30" height="32" fill="#4C78A8" stroke="currentColor" />
<rect x="180" y="152" width="30" height="48" fill="#4C78A8" stroke="currentColor" />
<rect x="260" y="160" width="30" height="40" fill="#4C78A8" stroke="currentColor" />
<rect x="400" y="164" width="30" height="36" fill="#54A24B" stroke="currentColor" />
<rect x="480" y="172" width="30" height="28" fill="#54A24B" stroke="currentColor" />
<rect x="560" y="180" width="30" height="20" fill="#54A24B" stroke="currentColor" />
<text x="115" y="218" text-anchor="middle" font-size="12" fill="currentColor">2024</text>
<text x="195" y="218" text-anchor="middle" font-size="12" fill="currentColor">2025</text>
<text x="275" y="218" text-anchor="middle" font-size="12" fill="currentColor">2026</text>
<text x="415" y="218" text-anchor="middle" font-size="12" fill="currentColor">2027</text>
<text x="495" y="218" text-anchor="middle" font-size="12" fill="currentColor">2028</text>
<text x="575" y="218" text-anchor="middle" font-size="12" fill="currentColor">2029</text>
<line x1="110" y1="124" x2="330" y2="124" stroke="currentColor" stroke-width="2" marker-end="url(#ah)" />
<text x="200" y="112" text-anchor="middle" font-size="12" fill="currentColor">Past losses: accumulate with interest</text>
<line x1="570" y1="124" x2="350" y2="124" stroke="currentColor" stroke-width="2" marker-end="url(#ah)" />
<text x="480" y="112" text-anchor="middle" font-size="12" fill="currentColor">Future losses: discount to present value</text>
<text x="200" y="244" text-anchor="middle" font-size="12" fill="currentColor">Prejudgment interest (legal or economic rate)</text>
<text x="480" y="244" text-anchor="middle" font-size="12" fill="currentColor">Risk-adjusted discount rate</text>
<text x="340" y="296" text-anchor="middle" font-size="12" fill="currentColor">Both segments use one consistent tax basis (pre-tax or after-tax) and one inflation basis.</text>
</svg>

#### Core Formulas

For a loss $L_t$ in period $t$ and valuation date $V$, the date-$V$ value of the loss is:

$$D_V=\sum_{t\le V}L_t\,(1+i_t)^{V-t}\;+\;\sum_{t>V}\frac{L_t}{(1+r)^{t-V}}$$

where $i_t$ is the prejudgment interest rate applied to past losses and $r$ is the discount rate applied to future losses. The two rates need not be equal. They answer different questions: $i$ is usually set by law or by the claimant's lost opportunity, while $r$ reflects the risk of cash flows that have not yet occurred.

Tax can be added with an equivalence factor $\kappa$ (derived below):

$$D_V^{adj}=\kappa\,D_V,\qquad \kappa=\frac{1-\tau^{BF}}{1-\tau^{A}}$$

#### Past Versus Future Losses

| Feature | Past Losses (before $V$) | Future Losses (after $V$) |
| --- | --- | --- |
| Direction | Accumulated forward | Discounted back |
| Certainty | Occurred, measured with hindsight data | Forecast, uncertain |
| Rate source | Statute, contract, court discretion, or economic opportunity cost | Cost of capital or risk-free rate matched to cash-flow risk |
| Dominant risk | Choice of rate, simple versus compound, start date | Choice of rate, cash-flow forecast, duration |
| Typical dispute | Whether interest is recoverable and at what rate | Whether the rate double-counts risk or mismatches inflation |

### Prejudgment Interest

#### Purpose and Legal Frameworks

Prejudgment interest compensates for the loss of use of money between the date the loss was incurred and the date of judgment. In many jurisdictions it is treated as part of making the claimant whole. Availability, rate, start date, compounding, and the claims it applies to differ widely.

| Source | General Substance | Notes |
| --- | --- | --- |
| Federal-question cases | Awarded in the court's discretion, commonly where needed to provide full compensation | In patent cases, interest is ordinarily awarded absent justification for withholding it (*General Motors Corp. v. Devex Corp.*, 1983). Rate and compounding are chosen by the court, and circuits differ |
| Federal Employers' Liability Act | Prejudgment interest not available | *Monessen Southwestern Railway Co. v. Morgan* (1988) |
| State-law claims (including diversity cases) | State law governs availability and rate | Often tied to whether the claim is liquidated or the amount is ascertainable |
| Statutory rates | Fixed or formula rates, commonly applied from breach or injury | Examples: New York CPLR §§5001 and 5004 (a fixed rate that has been 9% simple for many claims, with exceptions); California Civil Code §§3287 and 3289 (a default contract rate of 10% where none is stipulated); Delaware 6 Del. C. §2301 (a legal rate set at a margin over the Federal Reserve discount rate). Verify the current text and rate |
| Contract | Parties may stipulate an interest rate or waive interest | A contractual rate usually governs where valid |
| Employment (Title VII, back pay) | Interest on back pay commonly awarded | Courts often use the IRS underpayment rate under IRC §6621 or a Treasury-based rate [Inference: practice varies by circuit] |
| Punitive or exemplary damages | Generally not subject to prejudgment interest | Varies by jurisdiction |
| Post-judgment interest | Statutory | In federal court, 28 U.S.C. §1961 sets the rate at the weekly average one-year constant maturity Treasury yield for the week before judgment, compounded annually |

Under some state regimes, interest runs as of right on liquidated sums and is discretionary for unliquidated claims. Lost-profit claims often fall into the second category.

#### Rate Selection

When the law leaves the rate to the court, experts commonly present one or more economic benchmarks:

| Rate Basis | Rationale | Typical Challenge |
| --- | --- | --- |
| Statutory or contract rate | Set by law or agreement | None, if applicable |
| Treasury bill or note yield | Risk-free compensation for delay | Understates the claimant's real borrowing or investment cost |
| Prime rate | Proxy for a creditworthy borrower's cost of funds. Often accepted in patent cases | May overstate for a firm that did not borrow |
| IRS underpayment rate (IRC §6621) | Administratively defined, published quarterly | Tied to tax, not to the claimant's economics |
| Claimant's actual borrowing rate | Shows the cost the claimant actually bore because funds were unavailable | Requires proof that the borrowing was caused by the loss |
| Claimant's cost of capital or return on investment | Reflects what the claimant would have earned reinvesting the funds | Risk and reinvestment assumptions are contestable. Overlaps with the loss if the lost profits already include a return |
| Defendant's cost of funds or benefit | Measures the defendant's gain from keeping the money (restitution) | Not compensatory in the strict sense |

Selection should follow the claim's theory: a lender's lost interest is the contract rate, while a business deprived of working capital may point to its borrowing or investment return.

#### Simple Versus Compound; Compounding Frequency

$$\text{Simple: } FV=L\,(1+i\,n),\qquad
\text{Compound: } FV=L\left(1+\frac{i}{m}\right)^{mn},\qquad
\text{Effective annual rate: } \left(1+\frac{i}{m}\right)^{m}-1$$

Here $n$ is years and $m$ is compounding periods per year. Whether the rate is compounded, and how often, is often fixed by law. Where it is not, compounding is typically supported on the ground that the claimant could have reinvested interest, and it is opposed on the ground that the statute or tradition contemplates simple interest. Over short periods the choice matters little. Over long periods it can be material.

**Time-varying rates.** When the benchmark floats (T-bill yield, prime rate), the accumulation factor is the product of period-specific growth factors:

$$\prod_{k=t}^{V-1}\left(1+i_k\right)$$

**Timing within the period.** If losses arise evenly through a year, interest accumulates on the average loss from the **mid-point** of that year. Applying interest from the first day overstates the interest, while applying it from year-end understates it. State the convention.

#### Start Date, Interest on Interest, and Overlap

- **Start date:** the date of each loss, the date of breach, the date of demand, or the date of filing, depending on law. Interest from the date each loss was incurred is a common economic approach.
- **Interest on interest:** accrued interest is added to principal when compounding applies. Courts differ on whether it is allowed.
- **Overlap with the loss measure:** if lost profits already include a return on a lost investment, or the loss is measured as the **value at the date of breach** and then interest is added, the stream should not also be separately credited with interest for the same period. Choose either value-at-breach plus interest, or period-by-period loss accumulated forward, and reconcile the two.
- **Double counting with discounting:** if a future loss is discounted back to the valuation date, no prejudgment interest runs on it. Interest applies only to losses already incurred.
- **Overlapping periods of loss and interest:** a loss that was only recoverable on a later date (for example, contract payments due in installments) accrues interest from its own due date.

#### Post-Judgment Interest

Post-judgment interest is separate from prejudgment interest. It runs from entry of judgment under statutes such as 28 U.S.C. §1961 in federal court and state statutes in state courts. It is generally not the expert's calculation, but the expert may be asked to estimate the effect of a delay on the economic value of the award, for example in an appeal bond context.

### Discounting Future Losses

#### Why Discount

A lump-sum award paid at the valuation date can be invested. Future losses are therefore worth less than their nominal amounts at that date:

$$PV=\sum_{t=1}^{T}\frac{CF_t}{(1+r)^{t}}$$

The central question is which rate $r$ matches the **risk** of the stream. Using the wrong rate is among the most common reasons future-damages opinions are attacked.

#### Timing Conventions

| Convention | Treatment | Effect |
| --- | --- | --- |
| Year-end | Each year's loss is received at year-end | Lowest PV, simple |
| Mid-year | Loss is spread evenly, so on average it occurs mid-year: $PV=CF_t/(1+r)^{t-0.5}$ | Raises PV by a factor of $(1+r)^{0.5}$ relative to year-end |
| Continuous | $PV=\int CF(t)e^{-\rho t}\,dt$ with $\rho=\ln(1+r)$ | Mathematically smooth, close to mid-year |
| Monthly or quarterly | Matches actual loss timing | Appropriate for seasonal businesses |

**Perpetuity and terminal value.** When the loss continues beyond a finite forecast, the value at the end of year $T$ using constant growth $g$ is:

$$TV_T=\frac{CF_{T+1}}{r-g}$$

This requires $r>g$, and terminal growth above long-run economic growth is generally hard to support. Where the impairment is permanent, a diminution-in-value claim may be more appropriate than a long loss stream. Claiming both for the same period double counts.

#### Selecting the Discount Rate

| Setting | Typical Basis | Considerations |
| --- | --- | --- |
| Lost profits of an established operating business | Cost of equity (for equity cash flows) or WACC (for firm cash flows), adjusted for company-specific risk | Rate should match the risk of the lost cash flows, not the risk of the company's overall operations if they differ |
| New or unproven business | Venture-stage required returns, higher than mature-company rates | High rates are often paired with optimistic forecasts. Avoid mixing a high rate with an already-conservative forecast |
| Contractual payments with low uncertainty | Risk-free rate plus a credit spread reflecting the counterparty | Cash flows are contractual, so the risk is credit risk |
| Future lost earnings (personal injury, wrongful death, employment) | Treasury-based rates, often as a **net discount rate** relative to wage growth | Court and jurisdiction rules may prescribe the method or rate. Some require the total offset method |
| Lost business value | Rate used to value the business, matching the cash-flow basis | Align with the valuation date |
| Royalty streams | Rate reflecting the licensee's or the technology's risk | Often higher than the licensee's WACC if the asset is riskier than the firm |
| Pension and benefit losses | Matched-duration Treasury yields or the plan's actuarial assumptions | Follow the statute, plan, or actuarial standard, where applicable |

**Capital asset pricing model and build-up.** For equity cash flows:

$$r_e=r_f+\beta\,(ERP)+SP+\alpha$$

where $r_f$ is the risk-free rate, $\beta$ measures systematic risk, $ERP$ is the equity risk premium, $SP$ is a size premium, and $\alpha$ is any company-specific risk adjustment. These components, particularly the size premium and company-specific adjustment, are judgmental and frequently challenged. For firm cash flows:

$$WACC=\frac{E}{V}r_e+\frac{D}{V}\,r_d\,(1-\tau)$$

The after-tax cost of debt $r_d(1-\tau)$ means WACC is commonly an after-tax rate.

**Term structure.** Use a risk-free rate with a maturity similar to the stream (a 20-year Treasury for a 20-year stream). For a stream with changing maturity, discount each cash flow at the spot rate for its own maturity, or use a single rate matched to the average duration. Rates observed at the valuation date reflect information available then, which is typically consistent with a valuation as of that date.

#### Real Versus Nominal Consistency

**Fisher relationship.**

$$1+r_{nom}=(1+r_{real})(1+\pi)$$

Nominal cash flows (including inflation) must be discounted at a nominal rate, and real cash flows (in constant dollars) at a real rate. Mixing them is a persistent error. Treasury Inflation-Protected Securities (TIPS) yields are often used as an observable real rate.

**Net discount rate.** When earnings grow at rate $g$ and the nominal discount rate is $r$, a single rate captures both:

$$r_{net}=\frac{1+r}{1+g}-1\approx r-g$$

Present value is then the sum of base-year earnings, restated as a constant amount, discounted at $r_{net}$. In *Jones & Laughlin Steel Corp. v. Pfeifer* (1983), the U.S. Supreme Court recognized that courts may use either an explicit forecast of inflation and wage growth with a nominal rate, or a real (inflation-neutral) approach, and that the total offset method (treating growth as offsetting discount) is permissible in the federal maritime and FELA context. Treatment elsewhere varies by jurisdiction.

#### Risk Consistency: Avoiding Double Counting

| Cash Flow Basis | Appropriate Discount Rate |
| --- | --- |
| Expected (probability-weighted) cash flows | Rate reflecting systematic (non-diversifiable) risk |
| Optimistic management forecast (best case) | Higher rate reflecting forecast bias and risk, but stated and supported |
| Conservative or downside forecast | Lower rate, as a high rate would penalize risk twice |
| Contractually fixed cash flows | Risk-free rate plus credit spread |

**[Inference]** Disputes about discount rates are frequently disputes about whether uncertainty was already reflected in the cash flows. When scenarios are probability-weighted, a rate that includes a large company-specific premium risks double counting. When forecasts are management plans, a rate that includes forecast-risk premiums can be justified. State which approach is used.

#### Valuation Date Choices

| Approach | Description | Considerations |
| --- | --- | --- |
| Judgment date | Accumulate past losses to the judgment date and discount future losses to the same date | Most common. Requires prejudgment interest on past losses |
| Date of breach (or injury) | Estimate the value of all losses as of the wrong, then add interest to judgment | Common in contract and business-valuation settings. Raises hindsight questions |
| Alternative date | Date set by statute, contract, or court | Follow the governing rule |

Courts differ on whether information after the wrong (actual results, later events) may inform a valuation as of the earlier date. State the information date used and test results under alternatives where it matters.

### Tax Effects

#### Tax Equivalence Principle

**Refresher: but-for scenario.** The but-for scenario is the financial position the claimant would have occupied had the wrongful conduct not occurred. Damages seek to restore the claimant's **after-tax** position to that scenario.

Let $L$ be the pre-tax loss. The but-for after-tax amount is $L(1-\tau^{BF})$. If the award $D$ is taxed at $\tau^{A}$, the claimant receives $D(1-\tau^{A})$. Equating the two:

$$D=L\cdot\frac{1-\tau^{BF}}{1-\tau^{A}}$$

When $\tau^{A}=\tau^{BF}$, $D=L$. This is why pre-tax damages are standard for taxable business losses. Where the award is tax-free and the lost income would have been taxed, $\tau^{A}=0$ and $D=L(1-\tau^{BF})$, which is the after-tax loss. Where the award is taxed more heavily than the lost income would have been, $D>L$ (a **gross-up**).

```mermaid
flowchart TD
    A["Identify the damages component and its tax character"] --> B{"Would the lost income have been taxable?"}
    B -- "Yes" --> C{"Will the award be taxed like the lost income?"}
    B -- "No" --> D{"Is the award taxable?"}
    C -- "Yes: same rate, character, timing" --> E["Pre-tax damages: tax equivalence holds"]
    C -- "No: higher rate, lump-sum bunching, different character" --> F["Gross-up factor: (1 - BF rate) / (1 - award rate), if the jurisdiction allows"]
    D -- "No: award excluded" --> G["Pre-tax and after-tax coincide"]
    D -- "Yes" --> H["Gross-up so after-tax award equals after-tax but-for amount"]
    E --> I["Check: jurisdiction's rule on pre-tax vs after-tax and on tax evidence to juries"]
    F --> I
    G --> I
    H --> I
    I --> J["Apply one tax basis to cash flows and discount rate"]
```

#### When Each Basis Is Used

| Situation | Typical Measure | Rationale and Caveats |
| --- | --- | --- |
| Business lost profits, award taxable as ordinary income | Pre-tax | Award and lost income taxed alike (origin-of-claim principle, e.g., *Raytheon Production Corp. v. Commissioner*, 1st Cir. 1944, which treated recovery of lost profits as ordinary income) |
| Personal physical injury, award excluded from income under IRC §104(a)(2) | After-tax lost earnings in some jurisdictions. Pre-tax in others | Excluded award versus taxed earnings. The U.S. Supreme Court permitted evidence of income taxes in FELA wrongful death in *Norfolk & Western Railway Co. v. Liepelt* (1980). State rules differ and some prohibit tax evidence |
| Employment back pay or discrimination awards, taxable | Pre-tax, plus possible gross-up for lump-sum effects | Courts have split on gross-ups. *Eshelman v. Agere Systems* (3d Cir. 2009) held a district court may award a tax-component adjustment. Other courts have declined, and *Commissioner v. Schleier* (1995) confirms that many employment recoveries are taxable |
| Diminution in business value, recovery of capital | Depends on basis and character | A recovery may first reduce tax basis, with any excess taxed as gain, so the equivalence must be modeled |
| Interest on damages | Interest is taxable income (not excluded even in a physical-injury case) | Interest usually is not grossed up. State the assumption |
| Disgorgement, restitution | Defendant's gain, usually pre-tax | Tax considerations of the claimant rarely drive the measure |
| Punitive damages | Taxable | Generally not part of a compensatory tax adjustment |

Which basis applies, and whether the jury hears about taxes, is a legal question that varies by jurisdiction. Counsel decides. The expert's role is to compute the figure on the requested basis and to state the assumed rates.

#### Gross-Up With a Progressive Schedule

Because the gross-up is itself taxed, and because a larger award can push income into higher brackets, the gross-up must be solved so that the **after-tax award** equals the after-tax but-for amount:

$$D-T(D)=L\,(1-\tau^{BF})$$

where $T(\cdot)$ is the tax function for the award year (including state tax and any phase-outs). With a flat rate this has the closed form above. With a progressive schedule it is solved by iteration. The effective rate on the award depends on the claimant's other income, filing status, and deductions, so an effective-rate assumption needs support.

#### Tax Elements Beyond Rate

| Element | Treatment |
| --- | --- |
| Lump-sum acceleration | Several years of lost income paid in one year can push income into higher brackets. Gross-up or a deferred or structured payment can offset this |
| Taxes on income from investing the award | In personal-injury and some future-earnings analyses, the discount rate is applied on an after-tax basis: $r_{AT}=r\,(1-\tau_{inv})$. Jurisdictional practice varies |
| Attorney fees | In *Commissioner v. Banks* (2005), the U.S. Supreme Court held that contingent-fee amounts are generally included in the plaintiff's gross income. IRC §62(a)(20) provides an above-the-line deduction for fees in certain employment-related and whistleblower claims. Limitations on other miscellaneous itemized deductions have been in place in recent years. Verify the rules for the tax year |
| Structured or periodic payments | Periodic payments for personal physical injury can be excluded under the tax code. Tax treatment depends on structure |
| State and local taxes | Add to federal rates where applicable |
| Corporate losses and carryforwards | Net operating losses, credits, and timing differences can make the corporate effective rate differ from the statutory rate |
| Tax effect on the defendant | Deductibility of damages payments is generally not part of the claimant's measure |
| Payroll taxes | Back-pay awards may carry employee and employer payroll taxes. The employer-side cost is a defendant-side issue, and the employee-side tax affects the claimant's net |

#### Tax Consistency With the Discount Rate

| Cash Flows | Discount Rate | Status |
| --- | --- | --- |
| After-tax | After-tax (for example, WACC with after-tax debt cost, or an after-tax net discount rate) | Consistent |
| Pre-tax | Pre-tax rate | Consistent, but a pre-tax rate must be derived with care |
| Pre-tax | After-tax rate | Inconsistent. Overstates PV if the rate is after-tax and understates the discounting effect |
| After-tax | Pre-tax rate | Inconsistent. Understates PV |

Converting an after-tax rate to a pre-tax rate by dividing by $(1-\tau)$ is exact only under restrictive conditions (for example, a perpetuity with no tax timing differences). Many practitioners instead forecast after-tax cash flows, discount at an after-tax rate, and then apply the tax equivalence factor. Practice differs, so state the approach.

### Integrated Workflow

```mermaid
flowchart TD
    A["Obtain legal inputs from counsel: valuation date, interest rule, tax rule, jurisdiction"] --> B["Build loss series by period (pre-tax and, if needed, after-tax)"]
    B --> C["Split at valuation date: past and future"]
    C --> D["Past: select interest rate, simple or compound, timing convention"]
    C --> E["Future: select discount rate, nominal or real, timing convention"]
    D --> F["Accumulate past losses to valuation date"]
    E --> G["Discount future losses to valuation date"]
    F --> H["Sum and apply tax equivalence factor if required"]
    G --> H
    H --> I["Sensitivity: rate, compounding, valuation date, tax basis"]
    I --> J["Reconcile to scope: no double counting between interest, discounting, and lost value"]
    J --> K["Document assumptions and report"]
```

1. **Collect legal inputs.** Valuation date, whether prejudgment interest is available, its rate and start date, whether the award is pre-tax or after-tax, and whether tax evidence is admissible.
2. **Build the loss series** by period at the level of detail that matches timing conventions (annual, quarterly, monthly).
3. **Choose conventions** (year-end, mid-period, compounding) and keep them consistent between the interest and discounting segments.
4. **Select rates** and document their source, date, and why they match the claim.
5. **Compute** past accumulation, future present value, and any tax adjustment.
6. **Test sensitivity** to rates and conventions, and report a range if the law leaves the rate open.
7. **Reconcile** against overlaps: interest on the same dollars already reflected in lost value, risk counted in both the forecast and the rate, and tax adjustments applied twice.

### Worked Examples

#### Example 1: Past Losses With Prejudgment Interest, Future Losses Discounted

**Example**

A claimant's pre-tax lost profits ($ millions, year-end timing as a simplification) are: 2024, 0.80; 2025, 1.20; 2026, 1.00; and projected 2027, 0.90; 2028, 0.70; 2029, 0.50. Liability and causation are assumed. The valuation date is December 31, 2026. Prejudgment interest is 5% compounded annually. Future losses are discounted at 12%, with 8% and 16% as sensitivities.

```python
past = {2024: 0.80, 2025: 1.20, 2026: 1.00}
future = {2027: 0.90, 2028: 0.70, 2029: 0.50}
V, i = 2026, 0.05

past_acc = sum(l * (1 + i) ** (V - y) for y, l in past.items())
print(f"Past losses accumulated to {V}: {past_acc:.3f}")
for r in (0.08, 0.12, 0.16):
    fpv = sum(l / (1 + r) ** (y - V) for y, l in future.items())
    print(f"r = {r:.0%}: future PV = {fpv:.3f}; total = {past_acc + fpv:.3f}")
```

**Output**

```text
Past losses accumulated to 2026: 3.142
r = 8%: future PV = 1.830; total = 4.972
r = 12%: future PV = 1.717; total = 4.859
r = 16%: future PV = 1.616; total = 4.758
```

**Interpretation.** The base case is about $4.86M. Moving the discount rate from 8\% to 16\% changes the total by about $0.21M. Using a 9% simple prejudgment rate instead of 5% compound raises the past component from $3.142M to $3.252M, a difference of about $0.11M. Using the mid-year convention instead of year-end for the future losses raises the future PV at 12\% by a factor of $1.12^{0.5}\approx1.0583$, from $1.717M to about $1.818M. None of these differences comes from the loss forecast. They come from legal and economic choices that need support.

#### Example 2: Tax Gross-Up for a Lump-Sum Taxable Award

**Example**

An employee's back pay is $300,000, which would have been earned over three years and taxed at a 24\% marginal rate. The award is paid as a taxable lump sum in one year. On the award, an illustrative schedule applies: 24\% on the first $100,000, 32% on the next $150,000 (to $250,000), and 35% above $250,000. The target is to leave the claimant with the same after-tax amount as the but-for scenario. The rates are illustrative.

```python
TIERS = [(100_000, 0.24), (250_000, 0.32), (float("inf"), 0.35)]

def tax(d):
    total, lo = 0.0, 0.0
    for hi, rate in TIERS:
        if d > lo:
            total += (min(d, hi) - lo) * rate
        lo = hi
    return total

award = 300_000
target = award * (1 - 0.24)          # but-for after-tax position

lo, hi = 0.0, 5_000_000.0            # solve D - tax(D) = target by bisection
for _ in range(200):
    mid = (lo + hi) / 2
    if mid - tax(mid) < target:
        lo = mid
    else:
        hi = mid

print(f"But-for after-tax position: {target:,.2f}")
print(f"After-tax value of unadjusted award: {award - tax(award):,.2f}")
print(f"Flat-rate award (32%): {target / (1 - 0.32):,.2f}")
print(f"Progressive-schedule award: {hi:,.2f} (gross-up {hi - award:,.2f})")
```

**Output**

```text
But-for after-tax position: 228,000.00
After-tax value of unadjusted award: 210,500.00
Flat-rate award (32%): 335,294.12
Progressive-schedule award: 326,923.08 (gross-up 26,923.08)
```

**Interpretation.** Without an adjustment the claimant is $17,500 short of the but-for after-tax position ($228,000 versus $210,500). The gross-up is larger than the shortfall ($26,923 versus $17,500) because the additional dollars are themselves taxed at 35\%: $17{,}500/0.65\approx26{,}923$. A flat 32\% assumption gives a different answer ($335,294) because it does not reflect the actual brackets. Whether a gross-up is allowed at all is a legal question that courts answer differently, and the effective rate depends on facts about the claimant's other income.

#### Example 3: Matching Inflation and Discount Rate, and the Net Discount Rate

**Example**

A claimant's future loss is $100,000 per year in constant (real) dollars for five years. The nominal discount rate is 7\% and expected inflation is 2.5\%. Separately, future earnings start at $80,000 in year 1, grow 3% a year for 10 years, and are discounted at a nominal 5%.

```python
cf_real, n, r_nom, infl = 100_000, 5, 0.07, 0.025
r_real = (1 + r_nom) / (1 + infl) - 1

pv_real = sum(cf_real / (1 + r_real) ** t for t in range(1, n + 1))
pv_nom = sum(cf_real * (1 + infl) ** t / (1 + r_nom) ** t for t in range(1, n + 1))
pv_mis = sum(cf_real / (1 + r_nom) ** t for t in range(1, n + 1))
print(f"Real rate: {r_real:.4%}")
print(f"PV, real flows at real rate: {pv_real:,.0f}")
print(f"PV, nominal flows at nominal rate: {pv_nom:,.0f}")
print(f"PV, real flows at nominal rate (mismatch): {pv_mis:,.0f}")
print(f"Understatement from mismatch: {pv_real - pv_mis:,.0f}")

w0, g, r, T = 80_000, 0.03, 0.05, 10
pv_growing = sum(w0 * (1 + g) ** (t - 1) / (1 + r) ** t for t in range(1, T + 1))
print(f"Net discount rate: {(1 + r) / (1 + g) - 1:.4%}")
print(f"PV of growing earnings: {pv_growing:,.0f}")
```

**Output**

```text
Real rate: 4.3902%
PV, real flows at real rate: 440,344
PV, nominal flows at nominal rate: 440,344
PV, real flows at nominal rate (mismatch): 410,020
Understatement from mismatch: 30,324
Net discount rate: 1.9417%
PV of growing earnings: 699,808
```

**Interpretation.** Discounting real flows at a nominal rate understates the present value by about $30,324, or roughly 6.9\%, because inflation is removed from the numerator but not the denominator. The two consistent approaches give the same value ($440,344). For the growing stream, the net discount rate of 1.9417% reflects the 3% growth and 5% discount rate in one number. The present value equals the first-year amount divided by $(1+g)$, which is $80,000/1.03, applied as a 10-year annuity at the net discount rate. Some jurisdictions prescribe or prohibit particular approaches, and the choice of growth rate and discount rate is typically the focus of dispute.

#### Example 4: Prejudgment Interest Rate and Compounding Choices

**Example**

A single $1,000,000 loss occurred on January 1, 2022 and judgment is entered on December 31, 2026 (five years). Compare alternative interest conventions. Variable rates by year are illustrative.

```python
L, years = 1_000_000, 5
cases = {
    "5% simple": L * (1 + 0.05 * years),
    "5% compounded annually": L * 1.05 ** years,
    "8% compounded monthly": L * (1 + 0.08 / 12) ** (12 * years),
    "9% simple": L * (1 + 0.09 * years),
    "12% compounded annually": L * 1.12 ** years,
}
for label, value in cases.items():
    print(f"{label}: {value:,.0f}")

rates = [0.02, 0.05, 0.055, 0.05, 0.04]
factor = 1.0
for x in rates:
    factor *= 1 + x
print(f"Variable annual rates (2%, 5%, 5.5%, 5%, 4%) compounded: {L * factor:,.0f}")
print(f"Effective annual rate of 8% monthly: {(1 + 0.08 / 12) ** 12 - 1:.4%}")
```

**Output**

```text
5% simple: 1,250,000
5% compounded annually: 1,276,282
8% compounded monthly: 1,489,846
9% simple: 1,450,000
12% compounded annually: 1,762,342
Variable annual rates (2%, 5%, 5.5%, 5%, 4%) compounded: 1,233,856
Effective annual rate of 8% monthly: 8.3000%
```

**Interpretation.** The interest component ranges from about $234,000 (variable Treasury-style rates) to about $762,000 (12% compounded, a claimant cost-of-capital basis). Compounding alone changes a 5% rate by about $26,000 over five years, while the rate basis changes the result by hundreds of thousands. Where law dictates the rate, the expert applies it. Where it does not, the choice needs a rationale tied to the claim (the claimant's actual borrowing, a market benchmark, or a statutory analog), and the report should show the alternatives.

### Validation and Reporting

| Check | Purpose |
| --- | --- |
| Legal-input confirmation | Confirm interest rate, start date, compounding, valuation date, and tax basis with counsel |
| Rate documentation | Record source, date, and maturity of every rate (Treasury series, prime, statutory, CAPM inputs) |
| Convention consistency | Same timing convention across the model, and consistent period-end dates |
| Real versus nominal check | Verify the cash flows and the rate share an inflation basis |
| Tax basis check | Verify cash flows, discount rate, and the award are on a consistent tax basis |
| Overlap check | Test for interest on already-discounted amounts, interest embedded in value-at-breach measures, and risk counted in both forecast and rate |
| Reasonableness | Compare implied present-value factors, implied terminal multiples, and implied returns with market evidence |
| Sensitivity analysis | Vary the discount rate, interest rate, compounding, valuation date, and tax rate, and show the range |
| Reproducibility | Retain the model, rate sources, and version history |

**Reporting.** In U.S. federal civil cases, Fed. R. Civ. P. 26(a)(2)(B) requires a report with a complete statement of opinions and their basis, the facts or data considered, and exhibits. Under Fed. R. Evid. 702 (as amended effective December 1, 2023), the proponent must show that the opinion rests on sufficient facts or data, uses reliable methods, and reflects a reliable application of those methods to the facts. Rate selection and tax assumptions are frequent subjects of challenge. State the assumed legal rules, who supplied them, and the effect on the result.

### Common Errors

| Error | Consequence | Remedy |
| --- | --- | --- |
| Applying interest to future losses | Overstated award | Accumulate only losses incurred before the valuation date. Discount later losses |
| Using a rate unrelated to the claim's economics | Credibility attack | Tie the rate to statute, contract, the claimant's borrowing, or a documented benchmark |
| Ignoring compounding rules | Misstated interest | Confirm the governing rule and show alternatives where permitted |
| Applying interest from the wrong start date | Over- or understated interest | Confirm whether interest runs from each loss, breach, demand, or filing |
| Mixing real and nominal | Misstated present value (about 6.9% in Example 3) | Use nominal with nominal and real with real, or a net discount rate |
| Discounting at a risk-free rate a stream of speculative cash flows | Overstated present value | Match the rate to the risk of the cash flows |
| Double counting risk | Understated present value | Pair probability-weighted cash flows with a systematic-risk rate, not a large specific premium |
| Using a 10-year rate for a 30-year stream without comment | Duration mismatch | Match maturity or use a term structure |
| Mixing pre-tax cash flows and after-tax rates | Inconsistent measure | Keep cash flows and rate on the same tax basis |
| Treating all awards as taxable or non-taxable | Misstated net recovery | Analyze each component's tax character |
| Assuming a gross-up is always allowed | Opinion beyond legal scope | Confirm the jurisdiction's rule and present the adjustment as an alternative |
| Stacking lost-profit stream and lost-value claims with interest | Overlapping recovery | Choose one consistent measure or reconcile explicitly |
| Ignoring the valuation date's effect on rates and information | Inconsistent timing | Use rates and data as of the stated valuation date and state any hindsight data used |

**Conclusion**

Discounting, prejudgment interest, and tax adjustments convert an economic loss into an award at a stated date. Past losses are accumulated forward at a rate set by law or supported by the claim's economics. Future losses are discounted at a rate that matches the risk, inflation basis, and tax basis of the cash flows. Taxes require an explicit view of how the award and the lost income are each taxed, and a gross-up or after-tax measure where the two differ and the jurisdiction allows it. The arithmetic is simple. The credibility of the result depends on documenting the legal inputs, keeping all conventions internally consistent, avoiding overlaps between interest, discounting, and value measures, and showing how sensitive the figure is to each assumption.

**Related Topics**

- Cost of capital estimation (CAPM, build-up, WACC) for litigation
- Business valuation as a damages measure
- Lost profits quantification and incremental cost analysis
- But-for scenario construction and counterfactual modeling
- Mitigation analysis and avoidable consequences
- Personal injury and wrongful death economic damages (net discount rate, work-life expectancy)
- Employment damages: back pay, front pay, and tax gross-ups
- Pension, benefit, and structured-settlement valuation
- Tax character of damages awards and settlements
- Sensitivity, scenario, and Monte Carlo analysis for litigation models
- Admissibility standards for damages experts and expert report preparation