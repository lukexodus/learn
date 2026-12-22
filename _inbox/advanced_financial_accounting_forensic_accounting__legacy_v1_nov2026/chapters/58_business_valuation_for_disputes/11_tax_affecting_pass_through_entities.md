## Tax Affecting Pass Through Entities


**Note on figures:** All amounts, rates, and percentages are hypothetical and illustrative unless a source is named. Currency in worked examples is stated in USD thousands unless otherwise shown. Tax rates, statutory provisions, and court treatment of tax affecting change over time and differ by jurisdiction, standard of value, and valuation date. Confirm the governing law, contract language, and professional standards before relying on any treatment shown here.

### Overview

**Tax affecting** is the practice of reducing the pre-tax earnings or cash flows of a pass-through entity by a hypothetical income tax charge, so that the subject's earnings can be valued on a basis comparable to the after-tax earnings of C corporations. It arises when an S corporation, partnership, or limited liability company taxed as a partnership is valued with inputs derived from C corporation evidence.

A **pass-through entity** (also called a *flow-through* or *conduit* entity) generally pays no federal income tax at the entity level. Its income, deductions, and credits are allocated to the owners, who report them on their own returns whether or not cash is distributed. A **C corporation** pays entity-level tax on its income, and its shareholders pay a second tax on dividends and on gains from sale.

The valuation problem is one of consistency:

- Guideline public company multiples (such as price to earnings) are computed from companies that pay corporate income tax.
- Discount rates built from public equity market data (for example, the capital asset pricing model) are required returns on investments in companies that pay corporate income tax.
- The subject pass-through entity reports earnings that have not been reduced by entity-level income tax.

If the pre-tax earnings of the subject are capitalized at a rate or multiple derived from after-entity-tax evidence, the result can overstate value, because the buyer's cash flow would be burdened by income taxes that the entity's earnings do not reflect. The opposing view is that a pass-through's tax status confers real economic benefits (a single level of tax, a basis step-up on retained earnings, tax-free distributions to the extent of basis), and that a full deduction for hypothetical corporate tax ignores those benefits.

**Key Points**

- Tax affecting is not a tax computation for filing purposes. It is a valuation adjustment designed to make the subject's cash flows and the benchmark evidence tax-comparable.
- The central principle is **matching**: the tax basis of the cash flow being valued must correspond to the tax basis embedded in the discount rate, multiple, or other benchmark.
- There are at least three schools of thought: no tax affecting, tax affecting at a hypothetical C corporation rate, and tax affecting combined with an adjustment for pass-through tax benefits. Each is supported by some authority and criticized by others.
- The adjustment can move value by 15% to 30% or more, so it is among the most litigated valuation judgments for closely held entities.
- The governing standard of value, statute, case law, and contract language often dictate the answer. A technically sound method can still be inadmissible or unpersuasive if it conflicts with the controlling legal framework.

### Pass-Through Entities and Their Tax Mechanics

| Feature | C corporation | S corporation | Partnership or LLC taxed as partnership |
| --- | --- | --- | --- |
| Entity-level federal income tax | Yes | Generally no (exceptions include tax on certain built-in gains and passive income) | No |
| Owner-level tax on income | On dividends and on gain at sale | On allocated pro rata share of income, whether or not distributed | On allocated share of income, whether or not distributed |
| Tax on distributions | Dividends taxed to the extent of earnings and profits | Generally tax-free to the extent of stock basis | Generally tax-free to the extent of outside basis |
| Effect of retained earnings on owner basis | None | Basis increases by allocated income, reducing gain on sale | Basis increases by allocated income, reducing gain on sale |
| Ownership restrictions | None | Eligible shareholders only, one class of stock, maximum number of shareholders | Flexible, with special allocations permitted |
| Self-employment tax | Not on dividends | Not on distributions, but reasonable wages are required | Generally applies to active members' and general partners' earnings, with exceptions |
| Basis step-up on sale of interest | Only through an asset-level election | Available through certain elections for the buyer (for example, a Section 338(h)(10) election) | Available through a Section 754 election and Section 743(b) adjustment |
| Typical valuation concern | Embedded corporate tax in benchmarks | Whether to deduct hypothetical corporate tax and recognize tax benefits | Same, plus tax distribution provisions and allocation terms |

**Federal rate environment (illustrative, confirm current law).** The 2017 Tax Cuts and Jobs Act reduced the federal C corporation rate to a flat 21% and introduced the Section 199A deduction of up to 20% of qualified business income for eligible pass-through owners, narrowing the gap between corporate and individual rates compared with the prior regime. Legislation enacted in 2025 reportedly made the Section 199A deduction and the individual rate structure permanent with modifications, and changed the state and local tax deduction cap for individuals. [Unverified: confirm current provisions, thresholds, and applicability to the valuation date.]

**Section 199A limits.** The deduction is subject to limitations based on taxable income thresholds, W-2 wages, qualified property, and whether the business is a specified service trade or business, which includes many professional practices. The effective benefit therefore varies by owner and by entity.

**State pass-through entity tax elections.** Many states allow pass-through entities to elect to pay state income tax at the entity level, which may allow a federal deduction at the entity level notwithstanding the individual deduction cap. [Unverified: confirm the state's current election rules.] Some jurisdictions also impose entity-level taxes on S corporations or partnerships, such as a franchise tax on S corporations in California. [Unverified]

### Why the Question Arises

#### Benchmark Inputs Are Often C-Corporation Based

| Valuation input | Typical tax basis | Implication for a pass-through subject |
| --- | --- | --- |
| Guideline public company price to earnings (P/E) multiple | After corporate tax | Apply to tax-affected subject net income |
| Guideline public company multiples of invested capital to EBITDA or EBIT | Pre-tax (before income tax) | Tax status is not directly embedded, so no tax affecting of the earnings measure. Debate remains whether the resulting value reflects pass-through benefits |
| CAPM or build-up cost of equity | Required return on public equity of taxpaying companies | Pairs with after-entity-tax cash flows |
| Weighted average cost of capital (WACC) | Uses an after-tax cost of debt and a tax shield assumption | Embeds an entity-level tax rate assumption |
| Guideline transaction multiples | Depends on the target's tax status and deal structure | Requires review of each transaction's tax structure |
| Restricted stock or pre-IPO marketability studies | Public company or IPO-bound company data | Not directly affected by tax status |

#### The Matching Principle and the Rate Gross-Up

If a discount rate $r$ is an after-entity-tax required return, the consistent treatment is to apply it to after-entity-tax cash flow. Tax-affected capitalization of next-period cash flow $CF_1$ at growth $g$ is:

$$V = \frac{CF_1\,(1-\tau_e)}{r-g}$$

Where $\tau_e$ is the hypothetical entity-level tax rate. An equivalent approach leaves the cash flow untaxed and grosses up the capitalization rate:

$$r_{pre}-g = \frac{r-g}{1-\tau_e}$$

Where $r_{pre}$ is the pre-tax discount rate. The two approaches give the same answer for a constant tax rate and a full cash flow stream. Analysts who refuse to tax-affect but use an unadjusted public-market rate are, in effect, assuming $\tau_e = 0$.

#### Hypothetical Entity-Level Tax Rate

The hypothetical C corporation rate combines federal and state taxes, with the state tax deductible against the federal tax:

$$\tau_e = \tau_f + \tau_s\,(1-\tau_f)$$

**Example:** with a 21% federal rate and a 6% state rate, $\tau_e = 0.21 + 0.06 \times 0.79 = 25.7\%$. The examples below round to 25%.

#### Combined Burden on a C Corporation Distribution

$$\tau_{DT} = 1-(1-\tau_e)(1-\tau_d)$$

Where $\tau_d$ is the owner-level tax rate on dividends. With $\tau_e = 25\%$ and $\tau_d = 23.8\%$ (a 20% federal rate plus 3.8% net investment income tax), the combined burden on fully distributed earnings is $1 - 0.75 \times 0.762 = 42.85\%$.

### Governing Frameworks and Authorities

| Source | Relevance |
| --- | --- |
| AICPA Statement on Standards for Valuation Services No. 1 (VS Section 100) | Requires consideration of all approaches and documented, supportable judgments, including tax assumptions |
| NACVA and ASA professional standards | Parallel requirements for documented analysis and consistent application of inputs |
| Revenue Ruling 59-60 | Lists factors in valuing closely held stock for tax purposes. Does not prescribe tax affecting, so earnings capacity and the economic outlook govern |
| Treas. Reg. §20.2031-1(b) and §25.2512-1 | Fair market value standard (hypothetical willing buyer and seller) for estate and gift purposes |
| IRC §1361 to §1379 (Subchapter S) | Eligibility, election, termination, pass-through treatment, and the built-in gains tax of §1374 |
| IRC §1362(f) | Relief for inadvertently invalid or terminated S elections |
| IRC §701 to §761 (Subchapter K) | Partnership taxation, basis, and Section 754 elections |
| IRC §199A | Qualified business income deduction for pass-through owners |
| IRC §338(h)(10) and §336(e) | Elections treating a stock sale as an asset sale for tax purposes, relevant to the buyer's basis step-up |
| IRC §197 | 15-year amortization of acquired goodwill and certain intangibles |
| ASC 820 (Fair Value Measurement) | Market-participant assumptions. The tax status of the entity and the tax attributes market participants could obtain are considered |
| Statutory fair value statutes and case law | State-specific treatment in appraisal and oppression proceedings |
| Federal Rule of Evidence 702 and *Daubert v. Merrell Dow Pharmaceuticals, Inc.*, 509 U.S. 579 (1993) | Admissibility of expert valuation opinions |

### Competing Positions

#### Positions and Their Logic

| Position | Description | Core argument | Principal criticism |
| --- | --- | --- | --- |
| **No tax affecting** | Capitalize or discount the pre-entity-tax earnings with an unadjusted rate | The entity pays no entity-level tax, and the buyer would receive pre-tax earnings. Pass-through status is a real source of value | Compares pre-tax cash flows with after-tax benchmarks, which is an apples-to-oranges mismatch. Ignores the owner's personal tax on allocated income |
| **Tax affecting at the C corporation rate** | Deduct a hypothetical entity-level tax at the C corporation rate and use public-market discount rates | Makes the cash flows comparable to the benchmark evidence. A hypothetical buyer values after-tax cash flow | Ignores the benefit of avoiding the second layer of tax and the effect of basis increases. May understate value for S corporations with high distribution rates |
| **Tax affecting at the owner's individual rate** | Deduct the individual income tax on allocated income | Reflects the tax the owner actually bears on the income | Requires an after-personal-tax discount rate for consistency. Public-market rates are not stated on that basis. Individual circumstances do not fit a hypothetical buyer |
| **Tax affecting with a pass-through benefit adjustment** | Tax-affect at a C corporation rate, then increase value for the incremental after-tax cash flow available to a pass-through owner, or compute an equivalent entity-level rate | Recognizes both the need for comparability and the real economic benefit of the single level of tax | Depends on assumptions about payout, holding period, tax rates, and buyer eligibility, which can be contested |

#### Arguments Commonly Offered For and Against

**Supporting tax affecting**

- Public company evidence reflects corporate tax, so consistency requires placing the subject on the same basis.
- A hypothetical buyer would evaluate after-tax cash flows and would not ignore the tax burden on the income.
- The tax status of a pass-through may be lost, for example on a sale to an ineligible buyer, so entity-level tax may be a more realistic assumption.
- Failing to tax-affect can overstate value in an appraisal and benefit the party receiving the payment.

**Opposing tax affecting**

- The entity does not pay entity-level tax, and the pass-through status is a feature of the asset that a buyer would value.
- The owner's personal tax on allocated income is not a corporate tax, and deducting a corporate rate overstates the burden.
- The valuation date should not depend on hypothetical tax assumptions that do not match actual cash flows.
- Courts and the taxing authorities have sometimes been skeptical of expert adjustments that substantially reduce value without direct market evidence.

### Case Law Landscape

The authorities below illustrate the range of outcomes and do not form a uniform rule. [Unverified: confirm the holding, current authority, and the controlling jurisdiction for each citation before relying on it.]

| Authority | General treatment |
| --- | --- |
| *Gross v. Commissioner*, T.C. Memo. 1999-254, aff'd 272 F.3d 333 (6th Cir. 2001); *Wall v. Commissioner*, T.C. Memo. 2001-75; *Estate of Heck v. Commissioner*, T.C. Memo. 2002-34; *Adams v. United States*, 218 F.3d 383 (5th Cir. 2000) | A line of estate and gift decisions in which courts declined to reduce S corporation earnings for hypothetical corporate tax or found the supporting evidence insufficient |
| *Estate of Gallagher v. Commissioner*, T.C. Memo. 2011-148 | The Tax Court accepted tax affecting of S corporation earnings, finding that a hypothetical buyer would consider the tax burden on income |
| *Delaware Open MRI Radiology Associates, P.A. v. Kessler*, 898 A.2d 290 (Del. Ch. 2006) | The Delaware Court of Chancery applied tax affecting at the C corporation rate in a statutory appraisal of a pass-through entity, reasoning that ignoring the tax burden would overstate value |
| *Kress v. United States*, 382 F. Supp. 3d 820 (E.D. Wis. 2019) | A federal district court addressed tax affecting in a gift tax refund case, accepting the principle while considering the benefits of pass-through status |

**Observations**

- Many cases turn on the quality and consistency of the expert's analysis rather than on a categorical rule.
- Courts tend to view unsupported, mechanical applications of either extreme skeptically. The strongest analyses explain how the tax assumptions match the discount rate and benchmark data.
- The governing statute or contract can override the general valuation debate.

### Effect of the Standard of Value

| Standard | Typical treatment | Notes |
| --- | --- | --- |
| Fair market value (tax, general commercial) | Hypothetical buyer and seller. Tax affecting considered if the hypothetical buyer would bear tax on the income | Buyer eligibility to maintain S status and available basis step-ups matter |
| Fair value (financial reporting, ASC 820) | Market-participant assumptions. Tax status and tax attributes market participants would obtain are considered | Common in purchase price allocation and compensation valuations |
| Statutory fair value (appraisal and oppression) | Varies by state. Some courts follow a going-concern, enterprise-level approach and apply tax affecting to place the subject on a comparable basis | Confirm state case law |
| Investment value | Specific buyer's tax profile and structure | The actual tax circumstances of the buyer may be considered |
| Contractual value (buy-sell agreements) | The agreement controls. It may specify whether value is before or after entity-level tax | Silence leads to disputes |
| Intrinsic or going-concern value to the owner | Often uses the owner's actual tax profile | Not a market-participant measure |

### Quantitative Framework

#### Shareholder-Level After-Tax Valuation

A general framework values the interest as the present value of after-owner-tax distributions plus after-tax exit proceeds, discounted at the owner's required return $k$:

$$V = \sum_{t=1}^{N}\frac{CF_t^{AT}}{(1+k)^t} + \frac{P_N - T_N}{(1+k)^N}$$

Where $CF_t^{AT}$ is the after-owner-tax cash flow in year $t$, $P_N$ is the sale price at the end of the holding period $N$, and $T_N$ is the tax on exit gain.

**C corporation shareholder**

$$CF_t^{C} = D_t\,(1-\tau_d), \qquad T_N = \tau_g\,(P_N - B_0)$$

Where $D_t$ is the dividend, $\tau_g$ is the tax rate on capital gains, and $B_0$ is the shareholder's original basis (basis does not change with retained earnings).

**Pass-through owner**

$$CF_t^{S} = D_t - \tau_p\,E_t, \qquad B_N = B_0 + \sum_{t=1}^{N}(E_t - D_t), \qquad T_N = \tau_g\,(P_N - B_N)$$

Where $E_t$ is the entity's allocated income, $\tau_p$ is the owner's tax rate on allocated income, and $B_N$ is the owner's basis after holding period $N$. Retained income is taxed currently and increases basis, which reduces gain at exit. [Inference: this is a simplified relationship that ignores losses, separately stated items, and basis limitations.]

**Qualitative behavior of the comparison** [Inference]

| Driver | Effect on the pass-through benefit relative to a C corporation |
| --- | --- |
| Higher distribution rate | Larger benefit, because the second layer of tax on dividends is avoided |
| Low or no distributions with a long holding period | Smaller benefit, and the owner may bear tax on income without receiving cash ("phantom income") |
| Wider gap between individual and corporate rates | Smaller benefit |
| Availability of the Section 199A deduction | Larger benefit |
| State tax differences and the cap on state tax deductions | Can increase or reduce the benefit |
| Likelihood of a basis step-up at sale | Larger benefit, through a tax amortization benefit |

#### Relative After-Tax Cash Flow (Full Payout, Perpetuity)

Assume the entity distributes all earnings and the owner's required return is the same under either structure. The value of the pass-through relative to a tax-affected C corporation is the ratio of after-owner-tax cash flows:

$$\frac{V_S}{V_C} = \frac{1-\tau_p}{(1-\tau_e)(1-\tau_d)}$$

Substituting $V_C = \dfrac{CF_1(1-\tau_e)}{r-g}$ gives:

$$V_S = \frac{CF_1\,(1-\tau_p)}{(1-\tau_d)(r-g)}$$

This is equivalent to tax affecting at an **implied equivalent entity-level rate**:

$$\tau_{eq} = 1-\frac{1-\tau_p}{1-\tau_d}$$

The equivalent rate does not depend on the hypothetical corporate rate $\tau_e$, because the corporate tax cancels out of the ratio.

#### Effective Individual Rate

$$\tau_p = \tau_{ord}\,(1-q) + \tau_{state}$$

Where $\tau_{ord}$ is the top federal ordinary rate, $q$ is the Section 199A deduction percentage where available, and $\tau_{state}$ is the state tax rate on the income. This simplification ignores deductibility of state taxes, the net investment income tax for passive owners, and limits on the 199A deduction.

**Example:** $\tau_p = 37\% \times (1 - 0.20) + 5\% = 29.6\% + 5\% = 34.6\%$.

#### Named Models in Practice

Several published models formalize pass-through benefit adjustments, including those associated with Treharne, Van Vleet, Mercer, Grabowski, and Fannon and Gesell. They differ in assumptions about payout ratios, holding periods, the tax rates applied to dividends and gains, and whether basis step-up benefits are captured, and in whether the result is expressed as a premium to a tax-affected value or as an equivalent entity rate. [Unverified: confirm each model's authorship, publication, and current form from the original sources.] The shareholder-level framework above is the common logical core. Any model used should be disclosed with its inputs and tested for sensitivity.

### Valuation Workflow

```mermaid
flowchart TD
    A["Define standard of value, valuation date, interest, and governing jurisdiction"] --> B{"Does statute, case law, or contract prescribe the tax treatment?"}
    B -- Yes --> C["Follow the prescribed treatment; document authority and test sensitivity to the alternative"]
    B -- No --> D{"Is the entity a valid pass-through at the valuation date?"}
    D -- No --> E["Treat as C corporation or address the invalid election; consider entity-level tax"]
    D -- Yes --> F{"Is the benchmark C-corporation based, such as public P/E multiples or CAPM rates?"}
    F -- Yes --> G["Match tax bases: tax-affect cash flows or gross up the rate"]
    F -- No --> H["Confirm tax basis of transaction data; pre-tax invested capital multiples are not tax-affected"]
    G --> I{"Does the standard recognize pass-through tax benefits?"}
    I -- Yes --> J["Apply a benefit adjustment using relative after-tax cash flow"]
    I -- No --> K["Tax-affect at the hypothetical C corporation rate only"]
    J --> L["Reconcile indications, test sensitivity, and cross-check with actual transactions"]
    K --> L
    H --> L
    C --> L
    E --> L
```

**Procedures**

1. **Define the engagement.** Fix the standard and premise of value, valuation date, interest valued, and jurisdiction. Determine whether counsel provides an assumption on tax affecting.
2. **Confirm entity status.** Verify the S election or partnership classification, the history of any status change, and any risk of invalidity. Review the shareholder or operating agreement for tax distribution provisions.
3. **Analyze history of distributions and taxes.** Compare allocated income, actual distributions, and taxes paid by owners over several years.
4. **Normalize earnings.** Adjust for owner compensation, nonrecurring items, and related-party transactions. In an S corporation, evaluate reasonable compensation, since low wages shift income to distributions.
5. **Identify benchmark tax bases.** Determine whether each multiple, rate, and transaction used is before or after entity-level tax.
6. **Select the tax treatment.** Choose among no tax affecting, tax affecting, and tax affecting with a benefit adjustment, supported by the standard of value and facts.
7. **Select tax rates.** Use a hypothetical entity rate and, if applicable, owner-level rates and distribution assumptions, tied to the valuation date.
8. **Apply approaches.** Apply the income, market, and asset approaches consistently with the chosen treatment.
9. **Apply discounts and premiums if the standard permits.** Apply the discount for lack of control or marketability after the tax treatment, taking care to avoid double counting.
10. **Reconcile and test.** Compare conclusions to actual transactions in the entity's interests and to other indications. Provide sensitivity analysis on the tax rate and benefit assumptions.

### Selecting Tax Rates

| Component | Considerations |
| --- | --- |
| Federal entity rate | The statutory C corporation rate at the valuation date |
| State and local entity tax | Blended rate for the jurisdictions where income is earned, net of federal benefit |
| Owner-level ordinary rate | Individual rate bracket, Section 199A effect, net investment income tax for passive owners, and state rate |
| Dividend and capital gains rate | Federal rate plus any net investment income tax and state tax |
| Marginal versus average rate | Marginal rates are generally more appropriate for incremental earnings, but the analyst should consider the buyer's expected tax profile |
| Hypothetical versus actual owner | In fair market value, a hypothetical buyer's rate is used. In disputes concerning a specific owner, actual circumstances may be relevant if the standard allows |
| Historical versus current rates | Use the rate regime in effect at the valuation date and consider announced changes only to the extent known or knowable [Inference] |

### Worked Example

**Example**

Ridgeview Components, Inc. is an S corporation with the following assumptions. The valuation date is December 31 and the standard is fair market value. A 30% non-controlling interest is being valued. Amounts are in USD thousands.

| Input | Value |
| --- | --- |
| Next-year pre-entity-tax net cash flow ($CF_1$) | 1,000 |
| Discount rate on public-market basis ($r$) | 14.0% |
| Long-term growth ($g$) | 3.0% |
| Hypothetical entity-level tax rate ($\tau_e$) | 25.0% |
| Owner-level tax on dividends and gains ($\tau_d$) | 23.8% |
| Owner-level effective rate on allocated income ($\tau_p$) | 34.6% |
| Payout assumption | Full distribution of cash flow |

**Step 1: No tax affecting**

$$V_A = \frac{1{,}000}{0.14-0.03} = \frac{1{,}000}{0.11} \approx 9{,}091$$

**Step 2: Tax affecting at the C corporation rate**

$$V_B = \frac{1{,}000 \times (1-0.25)}{0.11} = \frac{750}{0.11} \approx 6{,}818$$

**Step 3: Tax affecting with a pass-through benefit adjustment**

Relative after-owner-tax cash flow:

- C corporation owner: $(1-0.25)(1-0.238) = 0.75 \times 0.762 = 0.5715$
- Pass-through owner: $1 - 0.346 = 0.654$
- Ratio: $0.654 / 0.5715 \approx 1.1444$

$$V_C = 6{,}818 \times 1.1444 \approx 7{,}802$$

Implied equivalent entity-level rate:

$$\tau_{eq} = 1-\frac{0.654}{0.762} = 1-0.8583 \approx 14.2\%$$

Cross-check: $1{,}000 \times 0.8583 / 0.11 \approx 7{,}802$.

**Step 4: Gross-up equivalence check for Step 2**

$$r_{pre}-g = \frac{0.11}{0.75} = 14.67\%, \qquad V = \frac{1{,}000}{0.1467} \approx 6{,}818$$

The pre-tax capitalization rate of 14.67% (a discount rate of 17.67% with 3% growth) produces the same value as the tax-affected approach.

**Step 5: Value of the 30% interest**

| Method | Enterprise equity value | 30% pro rata share | After illustrative 20% DLOM |
| --- | --- | --- | --- |
| A: No tax affecting | 9,091 | 2,727 | 2,182 |
| B: Tax affected at 25% | 6,818 | 2,045 | 1,636 |
| C: Tax affected with benefit adjustment | 7,802 | 2,341 | 1,873 |

The discount for lack of marketability (DLOM) is a reduction for the interest's lack of a ready market. It is shown here only to illustrate scale and is not derived in this example. It is applied after the tax treatment and should not duplicate any risk already reflected in the discount rate.

**Step 6: Sensitivity to the hypothetical entity rate (Method B)**

| $\tau_e$ | Value | Change vs. no tax affecting |
| --- | --- | --- |
| 0% | 9,091 | 0.0% |
| 15% | 7,727 | −15.0% |
| 20% | 7,273 | −20.0% |
| 25% | 6,818 | −25.0% |
| 30% | 6,364 | −30.0% |

**Output**

The same facts support values of roughly 6,800 to 9,100 for the enterprise, a spread of about 2,273 (25% of the highest figure), and roughly 2,045 to 2,727 for the 30% interest before discounts, a spread of about 682. The benefit-adjusted indication of about 7,800 corresponds to an implied entity-level rate of about 14%. The conclusion depends on the standard of value, the owner-level rates, the payout assumption, and the discount rate basis, so each should be documented and tested.

### Visualizing the Alternatives

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="100%" role="img" aria-label="Enterprise equity value under three tax treatments">
<title>Value Under Alternative Tax Treatments (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Value Under Alternative Tax Treatments (svg_diagram)</text>
<line x1="40" y1="250" x2="730" y2="250" stroke="currentColor" stroke-width="1" />
<rect x="110" y="70" width="120" height="180" fill="#4a6fa5" />
<rect x="320" y="115" width="120" height="135" fill="#b5483a" />
<rect x="530" y="95.5" width="120" height="154.5" fill="#3b8b5a" />
<text x="170" y="62" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">9,091</text>
<text x="380" y="107" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">6,818</text>
<text x="590" y="87.5" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">7,802</text>
<text x="170" y="270" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">A: No tax</text>
<text x="170" y="286" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">affecting</text>
<text x="380" y="270" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">B: Tax affected</text>
<text x="380" y="286" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">at 25%</text>
<text x="590" y="270" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">C: Tax affected with</text>
<text x="590" y="286" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">pass-through benefit</text>
<text x="730" y="312" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">USD thousands, illustrative, bar heights proportional to value</text>
</svg>

### Comparing the Cash Flow Paths

```mermaid
flowchart LR
    subgraph CC["C corporation owner"]
        C1["Pretax earnings"] --> C2["Entity-level income tax"]
        C2 --> C3["After-tax earnings"]
        C3 --> C4["Dividends taxed to the owner"]
        C3 --> C5["Retained earnings: no basis increase, gain taxed at sale"]
    end
    subgraph PT["Pass-through owner"]
        P1["Pretax earnings"] --> P2["Allocated to owner each year"]
        P2 --> P3["Owner pays tax on allocated income"]
        P3 --> P4["Distributions generally not taxed again up to basis"]
        P3 --> P5["Retained income increases basis, reducing gain at sale"]
    end
```

### Application to the Valuation Approaches

#### Income Approach

- **Capitalization or discounted cash flow with a public-market discount rate:** tax-affect cash flows at the selected rate or gross up the discount rate, consistent with the chosen position.
- **Discount rate built from public data:** the build-up or CAPM rate reflects the return on equity of taxpaying companies, so the cash flow should be placed on the same basis.
- **Tax rate consistency across the projection:** if the tax rate is expected to change (for example, a scheduled rate change known at the valuation date), the projection should reflect it in the corresponding years.
- **Terminal value:** the tax assumption in the terminal period should be consistent with the earlier years.

#### Market Approach

| Metric and multiple | Treatment |
| --- | --- |
| Price to earnings (P/E) | Apply to tax-affected subject net income, because the multiple is based on after-tax earnings |
| Price to cash flow or price to net income after tax | Same as P/E |
| Invested capital to EBITDA or EBIT | Applied to pre-tax earnings. No tax affecting of the metric, although whether the resulting value fully reflects pass-through benefits or burdens remains a point of debate |
| Guideline transaction multiples | Review the target's tax status and whether the deal included a basis step-up. Adjust if the transaction price reflects a step-up the subject buyer would not obtain |

#### Asset Approach

- **Built-in gains tax:** An S corporation that was formerly a C corporation, or that acquired assets with carryover basis from one, may owe corporate-level tax on built-in gains recognized during a statutory recognition period under IRC §1374. The tax is a corporate-level tax on gain that accrued while the entity was a C corporation. It should be considered when estimating deferred taxes under a liquidation or sale premise.
- **Pass-through with step-up potential:** Partnership interests may qualify for a Section 754 election, and S corporation stock purchases may qualify for a Section 338(h)(10) election, changing the buyer's basis in underlying assets. Where a buyer can obtain a step-up, the **tax amortization benefit (TAB)**, the present value of tax savings from amortizing the stepped-up basis, may be a component of fair market value under a market-participant view. Whether TAB is included depends on the standard of value and the buyer assumptions. [Inference]

### Interaction with Other Adjustments

| Topic | Interaction |
| --- | --- |
| Discount for lack of marketability | Apply after the tax treatment. Some studies of restricted stock and pre-IPO transactions are based on C corporation data, so the analyst should avoid overlapping adjustments for the same tax or risk feature |
| Discount for lack of control | A minority owner of a pass-through may have no control over distributions. Tax distribution provisions in the operating agreement can mitigate phantom income risk and influence the discount |
| Normalization of owner compensation | Replacement compensation changes pre-tax earnings. An S corporation owner who takes low wages and high distributions can distort earnings, and the correct market wage should be applied before tax affecting |
| Key person risk | Reflect it once, in the cash flow, the discount rate, or a separate adjustment. Do not count it more than once |
| Control premium | A control-level value may reflect a buyer's ability to restructure the entity, change tax status, or obtain a step-up |
| Debt and capital structure | Interest tax shields differ between corporate and pass-through structures. The tax rate used for the interest shield should align with the tax treatment of earnings |

### Pass-Through Buyer Eligibility and Tax Status Risk

An S election is valid only if the corporation meets eligibility rules (for example, eligible shareholders, a single class of stock, and limits on the number of shareholders). Consequences for valuation:

- A hypothetical buyer that is itself a C corporation, partnership, or other ineligible holder would terminate the S election upon acquiring the stock. This can support tax affecting under fair market value, because the benefit of pass-through status may not be transferable to all potential buyers.
- A buyer that can acquire the stock and make a Section 338(h)(10) election may obtain a basis step-up, which supports a TAB.
- An S corporation owned by an employee stock ownership plan (ESOP) has a tax-exempt owner for the ESOP's share of income. Valuations of such companies commonly address how the tax-exempt status of the trust and any repurchase obligations affect value. [Inference]
- Partnership or LLC status may be easier to preserve on transfer, but the entity may be treated as a publicly traded partnership or terminate if ownership changes significantly. [Unverified: confirm applicable technical termination and publicly traded partnership rules.]

### Application in Disputes

| Dispute context | Common issues | Notes |
| --- | --- | --- |
| Estate and gift tax | Whether the IRS or taxpayer is advocating tax affecting, support for the rate, and consistency with the discount rate | Results vary by court and by evidence quality. The IRS has historically opposed tax affecting in many contexts [Unverified] |
| Shareholder appraisal and oppression | Whether the statute or case law prescribes tax affecting, and whether a dissenter should receive the benefit of pass-through status | Delaware authority has accepted tax affecting in some appraisals. Other states differ |
| Marital dissolution | Whether the value of a pass-through business should be reduced by hypothetical corporate tax, and the double counting of income used for support | State practice varies, and some courts avoid applying a tax adjustment inconsistent with how income is treated for support |
| Buy-sell agreements | Whether "fair market value" in the agreement contemplates tax affecting, and whether prior buyouts imply a method | The language of the agreement and the course of dealing control |
| ESOP transactions and fiduciary claims | Adequate consideration, treatment of tax status of the ESOP-owned S corporation | Tax assumptions are scrutinized under fiduciary standards |
| Financial reporting and equity compensation | Market participant tax assumptions, purchase price allocation, and valuation of equity awards | Consistent tax assumptions across the purchase price allocation and projections are expected |
| Damages and lost profits | Whether lost profits are measured before or after tax, and whether the plaintiff's pass-through status matters | Many jurisdictions do not reduce lost profit awards for income tax, though some require it. [Unverified: confirm jurisdiction-specific rules] |
| Bankruptcy and fraudulent transfer | Valuation of equity or assets at transfer date, and the tax status of the debtor | Tax treatment affects both liquidation and going-concern analyses |

### Forensic Considerations

| Red flag | Possible indication | Procedure |
| --- | --- | --- |
| Distributions that are not pro rata among owners | Possible second class of stock or inconsistent treatment of owners, which may jeopardize S status or indicate diversion | Review governing documents, distribution ledgers, and tax returns |
| Distributions that consistently exceed or lag taxes owed by owners | Cash retention or extraction of value, or phantom income problems | Compare Schedule K-1 income to cash distributions and tax distributions |
| Owner wages unusually low relative to distributions | Payroll tax avoidance or income shifting, which can lead to recharacterization (for example, *Watson v. United States*, 668 F.3d 1008 (8th Cir. 2012)) [Unverified: confirm current authority] | Compare compensation to market benchmarks |
| Late, missing, or revoked S elections, or unexplained changes in entity classification | Invalid or terminated status, with entity-level tax exposure | Review Forms 2553 and 8832, IRS acceptance letters, and any relief filed under IRC §1362(f) |
| Shareholder loans or personal expenses charged to the entity | Disguised distributions or compensation, and basis distortions | Trace transactions and examine loan terms |
| Differences between financial statements, Schedule K-1 income, and tax returns | Concealed income or timing manipulation | Reconcile book income to taxable income (Schedule M-1 or M-3) |
| Recent changes in tax status or entity form near the dispute | Tax planning that affects value | Examine documents and timing, and the business purpose |
| Reliance on an entity-level tax rate that conflicts with prior tax filings or valuations | Positions that differ between litigation and tax reporting | Compare with loan applications, insurance valuations, and earlier appraisals |
| Operating agreement without tax distribution provisions | Increased risk of phantom income for minority owners | Review agreements and historical practice |

**Key Points for forensic use**

- Obtain the complete set of tax returns, Schedule K-1s, and basis records. Stock or partnership basis is often incomplete in small companies and should be reconstructed.
- Verify the entity's tax classification from primary documents rather than relying on management statements.
- Evaluate the direction of advocacy. A party seeking a lower value often favors a larger tax-affecting adjustment, and a party seeking a higher value often favors none. An expert whose position changes with the client's role invites credibility challenges.

### Common Errors and Challenges

1. **Mismatching tax bases** by applying a public-market discount rate to pre-tax cash flows without explanation, or by tax affecting EBITDA that will be multiplied by a pre-tax multiple.
2. **Double tax counting**, such as tax affecting cash flows and also using a discount rate derived with an additional tax burden.
3. **Using an arbitrary rate** such as the highest marginal individual rate without connecting it to the benchmark's tax basis.
4. **Ignoring pass-through benefits** when the governing standard recognizes them, or claiming benefits without support for payout, holding period, and tax rate assumptions.
5. **Failing to adjust for owner compensation** before tax affecting.
6. **Applying a benefit adjustment mechanically** without testing buyer eligibility, basis step-up availability, or distribution history.
7. **Overlooking entity-level taxes** that apply to pass-through entities, such as built-in gains tax or state-level taxes.
8. **Inconsistency across approaches**, for example tax affecting in the income approach but not in the market approach that uses after-tax multiples.
9. **Disregarding the legal framework**, including statutes, case law, or contract language that prescribe or exclude tax affecting.
10. **Applying current tax law to a past valuation date**, or ignoring legislation enacted but not yet effective at the valuation date without support.
11. **Not documenting sensitivity** to the entity rate, owner rate, payout ratio, and discount rate.

### Reporting and Testimony Considerations

- State the standard of value, valuation date, interest valued, entity tax classification, and the legal assumption about tax affecting, including whether counsel supplied it.
- Identify the tax basis of every benchmark used (multiples, discount rate, transaction data) and show how the subject's cash flows were matched to it.
- Present the tax rates used with their sources and the valuation date to which they apply.
- If a pass-through benefit adjustment is used, disclose the model, inputs (payout ratio, holding period, owner-level rates), and sensitivity of the result.
- Provide alternative conclusions under the competing positions where the legal standard is uncertain, or explain why one position is required.
- Reconcile the conclusion with actual transactions in the entity's interests and with other approaches.
- Be prepared to defend the methodology under *Daubert*, *Frye*, or state variants, including the support for the tax rate selected and the consistency of the treatment across approaches.

**Conclusion**

Tax affecting addresses a comparability problem: benchmark evidence reflects entity-level income tax, while a pass-through entity's reported earnings do not. The core discipline is matching the tax basis of the cash flow to that of the discount rate or multiple. Within that discipline, valuation professionals and courts diverge on whether to deduct a hypothetical corporate tax, whether to recognize the economic benefits of pass-through status, and how to measure them. A shareholder-level after-tax framework shows why the answer depends on tax rates, distribution policy, holding period, basis step-up, and buyer eligibility, and a worked example shows how these choices can move value by a quarter or more. Defensible work identifies the controlling legal standard, documents the tax basis of every input, quantifies the alternatives, and tests the entity's tax status and distribution history against primary records.

**Related Topics**

- Income approach: capitalization of earnings and discounted cash flow
- Discount rate development: CAPM, build-up, and WACC
- Market approach: guideline public company and guideline transaction methods
- Normalization adjustments and reasonable compensation for S corporation owners
- Discounts and premiums for marketability, minority interest, and control
- Asset based approach and adjusted net asset value, including built-in gains tax
- Tax amortization benefit and basis step-up elections (Section 338(h)(10) and Section 754)
- Valuation of ESOP-owned S corporations
- Statutory fair value in appraisal and oppression cases
- Valuation of professional practices and personal goodwill
- Buy-sell agreement drafting and valuation clauses
- Expert report preparation and admissibility standards