## Discounts and Premiums for Marketability, Minority Interest, and Control


**Note on figures:** All amounts and percentages are hypothetical and illustrative unless a source is named. Empirical study results, court acceptance of specific discounts, and statutory treatment vary by jurisdiction, valuation date, standard of value, and engagement. Confirm the governing law, contract language, and professional standards before relying on any treatment shown here.

### Overview

**Discounts and premiums** are adjustments made to a *pro rata* (proportionate) share of a business's value to reflect the specific rights, powers, and liquidity characteristics of the ownership interest being valued. They bridge the gap between the value of the enterprise (or its equity as a whole) and the value of a particular interest in that enterprise.

Three concepts dominate the topic:

| Concept | Core question | Direction of adjustment |
| --- | --- | --- |
| **Control premium / Premium for control** | Does the interest carry the power to direct the company's policies, cash flows, and assets? | Increases value relative to a marketable minority basis |
| **Discount for lack of control (DLOC)**, also called the *minority interest discount* | Does the interest lack the power to direct the company? | Decreases value relative to a control basis |
| **Discount for lack of marketability (DLOM)** | Can the interest be converted to cash quickly, at low cost, and with certainty of proceeds? | Decreases value relative to a freely traded basis |

**Key Points**

- Control and marketability are *independent* attributes. An interest can have control and lack marketability (a 100% interest in a private company), lack control and be marketable (a small block of public stock), lack both (a minority interest in a private company), or have both (a controlling block in a public company).
- Discounts and premiums are *not* universal entitlements. Whether they apply depends on the **standard of value**, the **level of value** of the starting indication, the **premise of value**, and the **governing law**.
- Applying a discount to a value that already embeds the characteristic (for example, applying a DLOC to a value derived from a minority-level market multiple) is a **double counting** error.
- In disputes, these adjustments are frequently the largest single driver of the difference between competing expert conclusions, and they attract rigorous cross-examination.

### Levels of Value

The **levels of value** framework organizes the adjustments by showing which characteristics are already embedded in a starting value indication.

```mermaid
flowchart TD
    A["Strategic or synergistic control value (investment value to a specific buyer)"] -->|"Remove synergies"| B["Financial control value (value to a financial buyer who can change policies)"]
    B -->|"Apply discount for lack of control, DLOC"| C["Marketable minority value (as if freely traded in an active market)"]
    C -->|"Apply discount for lack of marketability, DLOM"| D["Nonmarketable minority value (private company minority interest)"]
    B -->|"Apply DLOM to control interest, typically smaller"| E["Nonmarketable control value (private company control interest)"]
```

| Level | Description | Typical starting indications |
| --- | --- | --- |
| Strategic (synergistic) control | Value to a particular acquirer including synergies | Investment value analyses, some transaction multiples |
| Financial control | Value to a financial buyer able to change operations, capital structure, and distributions | Discounted cash flow with control-level adjustments, controlling transaction multiples |
| Marketable minority | Value of a freely traded, noncontrolling share | Guideline public company multiples, public stock prices |
| Nonmarketable minority | Value of a privately held, noncontrolling share | Marketable minority value less DLOM |

**Why the starting level matters**

- Guideline public company multiples are derived from minority trades, so they generally indicate **marketable minority** value. Applying a control premium produces a control indication, and applying a DLOM produces a nonmarketable value.
- Acquisition (guideline transaction) multiples generally embed control. Applying a DLOC to them is appropriate only if a minority interest is being valued.
- A discounted cash flow model using normalized, market-participant cash flows may yield a control or a minority indication depending on whether the cash flows were adjusted for the control owner's ability to change operations. The analyst must determine the level and document it.
- Capitalization or discounting at a rate based on public market returns generally implies marketable minority value. [Inference] Practitioners differ on this point for cash flows that already reflect control-adjusted normalization.

### Standards of Value and Their Treatment of Discounts

| Standard | Typical treatment of DLOC and DLOM | Notes |
| --- | --- | --- |
| **Fair market value** (tax and many commercial contexts; defined in Treas. Reg. §20.2031-1(b) and Revenue Ruling 59-60) | Discounts generally permitted if supported by the characteristics of the interest | Hypothetical willing buyer and willing seller |
| **Fair value (financial reporting)** under ASC 820 | Market-participant premise. DLOC and DLOM considered only where market participants would consider them for the unit of account | Unit of account and exit price principles are central |
| **Statutory fair value** (dissenting shareholder and oppression statutes) | Varies widely by state. Many jurisdictions reject or restrict minority and marketability discounts, while others permit them | Statute and case law control |
| **Investment value** | Reflects a specific buyer's expectations and often does not apply market-participant discounts | Owner-specific synergies may be included |
| **Intrinsic value** | Rarely applies external market discounts | Relates to fundamental analysis |
| **Contractual value** (buy-sell agreements) | Governed by the agreement's terms and the court's interpretation | Silence in the contract creates litigation risk |

**Caution:** Statutory fair value regimes diverge substantially. Some states follow the American Law Institute (ALI) *Principles of Corporate Governance* approach, which disfavors DLOC and DLOM in appraisal proceedings, while others allow marketability discounts in certain circumstances. [Unverified: confirm the controlling jurisdiction's current statute and case law before applying or excluding any discount.]

### Control: Attributes and Premiums

#### Attributes of Control

Control is a matter of degree, not a binary condition. Elements commonly cited include the power to:

- Appoint or remove directors and management.
- Determine management compensation and perquisites.
- Set policy and business strategy.
- Acquire, liquidate, or sell assets.
- Declare and pay dividends or make distributions.
- Merge, dissolve, or liquidate the company.
- Amend the charter or bylaws.
- Sell or issue stock, or take the company public.
- Block actions by others (a blocking position or swing vote).

The practical degree of control depends on the **ownership percentage**, **voting and class structure**, **supermajority provisions**, **shareholder and operating agreements**, **state law**, and **lender covenants**.

#### Control Premium

A **control premium** is the additional value that an investor is willing to pay for a controlling interest over the marketable minority price per share.

$$CP = \frac{P_{control}}{P_{minority}} - 1$$

Where $P_{control}$ is the per-share price paid for a controlling interest and $P_{minority}$ is the undisturbed per-share marketable minority price before announcement.

#### Discount for Lack of Control

The **minority interest discount** is the mathematical inverse of the control premium.

$$DLOC = 1 - \frac{1}{1 + CP}$$

**Example (conversion table)**

| Control premium | Implied DLOC |
| --- | --- |
| 10% | 9.1% |
| 20% | 16.7% |
| 30% | 23.1% |
| 40% | 28.6% |
| 50% | 33.3% |

#### Sources of Evidence for Control Premiums

- **Merger and acquisition databases of public company takeovers** (commonly cited sources include FactSet Mergerstat and similar publications reporting average announced premiums over pre-announcement prices).
- **Industry-specific transaction data** for the subject company's sector.
- **Studies of block transactions** and **tender offers**.
- **Closed-end fund discounts** as indirect evidence for lack of control. [Inference] Their relevance to operating companies is debated.
- **Comparison of controlling versus noncontrolling transaction multiples** in the same industry.

**Limitations of control premium data**

- Reported premiums are measured relative to a pre-announcement price that may already reflect rumors or synergy expectations.
- Premiums include **synergies**, which are not part of financial control value under fair market value in many contexts.
- Premiums may be inflated by bidding contests, target distress, or hostile situations.
- Public company takeover premiums may not transfer to private company interests. [Inference]
- Aggregated averages hide wide dispersion by industry, deal type, and time.

**Important:** Published premium averages (often in the range of 20% to 40% in various periods and datasets) are **not** a substitute for analysis of the specific cash flow improvements and control rights available for the subject interest. [Unverified: specific average values depend on the dataset, period, and methodology and should be verified against the source cited.]

#### Value of Control Through Cash Flow Improvements

An alternative to relying on aggregate premium data is to estimate the **value of control directly** from the cash flow changes a controlling owner could implement.

$$V_{control} - V_{minority} = \sum_{t=1}^{N} \frac{\Delta CF_t}{(1+r)^t} + \frac{\Delta CF_N (1+g)}{(r-g)(1+r)^N}$$

Where $\Delta CF_t$ is the incremental after-tax cash flow achievable by a controlling owner (for example, by eliminating excess compensation, cutting costs, or changing capital structure), $r$ is the discount rate, and $g$ is the long-term growth rate of the incremental cash flow.

If the control-level cash flows cannot realistically be achieved (for example, because the company is already efficiently run), the value of control is small, and the premium or DLOC applicable should be correspondingly modest. [Inference]

### Marketability: Attributes and Discounts

#### Concept

**Marketability** is the ability to convert an asset to cash quickly, at minimal cost, with certainty of the price realized. A **discount for lack of marketability (DLOM)** reflects the reduction in value from the absence or restriction of a ready market. It is *distinct* from **illiquidity** in the sense that marketability describes the *existence* of a market, while liquidity describes how *easily and cheaply* an asset trades within it. In practice the terms are often used together.

**Factors affecting the DLOM**

| Factor | Higher DLOM tendency | Lower DLOM tendency |
| --- | --- | --- |
| Dividend or distribution history and policy | No or low distributions | Regular, reliable distributions |
| Prospects for a liquidity event (IPO, sale) | Remote | Near term, planned |
| Size of the interest and the company | Small company, small interest | Large company, large interest |
| Restrictions on transfer | Right of first refusal, consent requirements, lock-ups | Free transferability |
| Put rights or redemption provisions | None | Strong contractual put rights |
| Volatility of earnings and returns | High | Low |
| Holding period expected | Long | Short |
| Company's financial condition | Weak | Strong |
| Information available to investors | Limited | Transparent |
| Costs to sell and to prepare for sale | High | Low |
| Control of the sale decision | Minority interest | Controlling interest |

#### Empirical and Quantitative Evidence

DLOM is estimated using several families of methods.

##### 1. Restricted Stock Studies

These compare the prices of **restricted (unregistered) shares** of public companies, sold privately, to the freely traded prices of the same company's stock. The difference approximates the cost of illiquidity for the restriction period.

- Studies commonly cited include the SEC Institutional Investor Study, Gelman, Trout, Moroney, Maher, Standard Research Consultants, Silber, FMV Opinions, Management Planning, Johnson, and Columbia Financial Advisors.
- After SEC Rule 144 holding period amendments in 1997 and 2008, restriction periods shortened, which generally lowered observed discounts in post-amendment data. [Unverified: confirm specific study results and periods from the original publications.]
- Observed discounts vary significantly by company risk, size, and transaction terms, and averages are often reported in the range of roughly 10% to 35% across studies. [Unverified]

**Limitations:** Restricted stock is issued by companies already publicly traded and typically larger and more liquid than a typical private company, so the studies may understate DLOM for small private firms. [Inference]

##### 2. Pre-IPO Studies

These compare prices of transactions in a company's stock *before* an IPO to the IPO price.

- Commonly cited studies include Emory (various periods), Willamette Management Associates, and Valuation Advisors.
- Reported average discounts have often been much larger than restricted stock study results (often in the 30% to 50% range or more in various datasets). [Unverified]

**Limitations:** Pre-IPO transactions often occur just before a liquidity event, which means the observed discounts may *overstate* or *understate* marketability discounts depending on whether the underlying value changed between the pre-IPO transaction and the IPO. Company-specific changes (for example, a successful product launch) can drive the difference rather than marketability alone. Critics also question the selection of transactions and reliability of transaction data.

##### 3. Option-Pricing Models

Put option models treat a lack of marketability as the cost of a put option that would allow the holder to sell at the market price at a future date.

**Chaffe protective put model (conceptual form)**

The DLOM is estimated as the cost of a European put option with strike equal to the current marketable price, expressed as a percentage of that price:

$$DLOM = \frac{P_{put}}{S}$$

Where $P_{put}$ is the value of the put option (calculated using Black-Scholes) and $S$ is the marketable value of the share.

The Black-Scholes put value for a non-dividend-paying asset is:

$$P_{put} = K e^{-rT} N(-d_2) - S N(-d_1)$$



$$d_1 = \frac{\ln(S/K) + (r + \sigma^2/2)T}{\sigma\sqrt{T}}, \qquad d_2 = d_1 - \sigma\sqrt{T}$$

Where $K$ is the strike price (set equal to $S$ for an at-the-money put), $r$ is the risk-free rate, $T$ is the restriction period in years, $\sigma$ is the annualized volatility, and $N(\cdot)$ is the standard normal cumulative distribution function.

**Other option-based approaches** include:

- **Finnerty average strike put model**, which uses an average-price put that reflects the holder's ability to sell at an average price over the period.
- **Longstaff lookback put model**, which estimates an upper bound on marketability discount using a lookback put (a perfect market timer).
- **Asian put and Ghaidarov variations**.

**Limitations of option models**

- Protective put models assume the holder buys insurance against decline, but a holder of an illiquid interest does not receive that protection, which can cause the model to approximate cost rather than market behavior. [Inference] Critics, including some academic and practitioner commentators, argue that these models are conceptually mismatched to the problem.
- Results are highly sensitive to volatility and holding period inputs.
- The Longstaff model produces upper-bound results that may overstate typical DLOM.

##### 4. Discounted Cash Flow and Quantitative Marketability Discount Model (QMDM)

The **Quantitative Marketability Discount Model** (developed by Z. Christopher Mercer) builds a discount from an investor-specific analysis of expected holding period, growth, dividend yield, and required rate of return.

$$V_{nm} = \sum_{t=1}^{N} \frac{D_t}{(1+r_{req})^t} + \frac{V_{mm,N}}{(1+r_{req})^N}$$



$$DLOM = 1 - \frac{V_{nm}}{V_{mm}}$$

Where $V_{nm}$ is the present value of expected distributions and the expected terminal marketable value discounted at the investor's required rate of return $r_{req}$, $D_t$ is the distribution in period $t$, $V_{mm,N}$ is the expected marketable minority value at the end of the holding period $N$, and $V_{mm}$ is the current marketable minority value.

The model depends heavily on the selected **required holding period return** and **expected holding period**, which are subjective inputs and a frequent point of challenge.

##### 5. Other Methods

- **Cost to go public** analyses (compare flotation and registration costs to proceeds). [Inference] These measure transaction costs rather than the discount market participants demand and are rarely sole support.
- **Arbitrage pricing and risk-adjusted yield methods**.
- **Regression analyses** of restricted stock discounts on company characteristics (volatility, size, distribution yield, block size) applied to the subject interest.

#### Worked Example: Chaffe Put Model

**Example**

Assume a minority interest in a private company. The marketable minority value per share is $100. Inputs: $S = K = 100$, $\sigma = 40\%$ per year, $r = 4\%$ per year, $T = 3$ years.

Compute the intermediate terms:

$$\sigma\sqrt{T} = 0.40 \times \sqrt{3} \approx 0.6928$$



$$d_1 = \frac{\ln(1) + (0.04 + 0.08) \times 3}{0.6928} = \frac{0.36}{0.6928} \approx 0.5196$$



$$d_2 = 0.5196 - 0.6928 \approx -0.1732$$

Using the standard normal distribution:

- $N(-d_1) = N(-0.5196) \approx 0.3017$
- $N(-d_2) = N(0.1732) \approx 0.5688$

Discount factor: $e^{-0.04 \times 3} = e^{-0.12} \approx 0.8869$

$$P_{put} = 100 \times 0.8869 \times 0.5688 - 100 \times 0.3017 \approx 50.45 - 30.17 = 20.28$$



$$DLOM \approx \frac{20.28}{100} = 20.3\%$$

**Output**

The model indicates a DLOM of about 20% for these inputs. Increasing volatility to 50% or the holding period to 5 years would raise the indicated discount materially, which illustrates the sensitivity of the result. This figure is one indication and is generally cross-checked against empirical studies and company-specific factors. Approximate normal distribution values are rounded.

### Interaction of Control and Marketability

Marketability discounts for a **controlling interest** are generally *lower* than for a minority interest because the controlling owner can influence the timing and process of a sale, set distributions, and potentially access capital markets. Yet a controlling interest in a private company is still less liquid than a public company share.

The usual sequence of adjustments when starting from a marketable minority indication is multiplicative, not additive:

$$V_{interest} = p \times V_{mm} \times (1 - DLOM)$$

for a nonmarketable minority interest with percentage ownership $p$, and

$$V_{control} = V_{mm} \times (1 + CP) \times (1 - DLOM_{control})$$

for a nonmarketable controlling interest.

If a discount for lack of control is applied from a control-level indication:

$$V_{interest} = p \times V_{c} \times (1 - DLOC) \times (1 - DLOM)$$

**Cumulative discount**

$$D_{cum} = 1 - (1 - DLOC)(1 - DLOM)$$

**Example (cumulative discount)**

With $DLOC = 20\%$ and $DLOM = 25\%$:

$$D_{cum} = 1 - (0.80)(0.75) = 1 - 0.60 = 40\%$$

Adding the discounts (20% + 25% = 45%) would overstate the combined reduction. Courts and standards of practice generally treat discounts as multiplicative, because the second discount is applied to a base that has already been reduced.

### Worked Example: Full Application

**Example**

Karst Manufacturing, Inc. is a closely held C corporation. In a shareholder dispute, a 30% interest must be valued under fair market value as of December 31. Hypothetical figures are in USD thousands.

**Step 1: Starting indication.** A discounted cash flow analysis using market-participant cash flows and a discount rate derived from public company data indicates a **marketable minority** equity value of **10,000**. The analyst concludes the cash flows were not adjusted for control-only improvements and that the discount rate reflects public market minority returns.

**Step 2: Evaluate the interest.**

| Attribute | Finding | Effect |
| --- | --- | --- |
| Ownership | 30% | Not controlling. Can block a supermajority action under the articles, but cannot elect a majority of directors |
| Governing documents | Transfer restrictions and a right of first refusal | Supports DLOM |
| Distribution history | Distributions 15% of net income | Supports higher DLOM |
| Liquidity event prospects | None planned | Supports higher DLOM |
| Control cash flow improvements | Excess compensation estimated at about 250 per year after tax | Relevant to the premium, but not to a minority interest |

**Step 3: DLOC.** Because the starting value is on a marketable minority basis, **no further DLOC** is applied. Applying a DLOC would double count.

**Step 4: DLOM.** The analyst considers the following indications.

| Indication | DLOM |
| --- | --- |
| Restricted stock studies (adjusted for subject characteristics) | 20% |
| Pre-IPO studies (considered as an upper reference) | 35% |
| Option model (Chaffe, 3 years, 40% volatility) | 20% |
| QMDM (illustrative inputs) | 25% |

The analyst weighs the factors and selects a DLOM of **25%**, with a stated rationale tied to the subject characteristics.

**Step 5: Compute the interest value.**

| Step | Calculation | Value |
| --- | --- | --- |
| Marketable minority equity value | Given | 10,000 |
| Pro rata 30% share | 30% × 10,000 | 3,000 |
| Less DLOM at 25% | 3,000 × (1 − 0.25) | 2,250 |

**Step 6: Compare with alternative standards.**

| Standard or scenario | Treatment | Value of 30% interest (USD thousands) |
| --- | --- | --- |
| Fair market value (discounts supported) | Marketable minority base, DLOM 25% | 2,250 |
| Statutory fair value (jurisdiction that disallows discounts) | Pro rata share of enterprise value, no discounts | Approximately 3,000 on this base [Inference: depends on whether the statute permits a control-level enterprise basis, in which case the starting value could be higher] |
| Statutory fair value (jurisdiction that permits marketability discount only) | Pro rata with DLOM | 2,250 |

**Output**

The same facts yield a 750 (25%) swing between standards, illustrating why the legal standard must be settled before the valuation is finalized.

### Visualizing the Value Waterfall

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="100%" role="img" aria-label="Levels of value and adjustments from control value to nonmarketable minority value">
<title>Levels of Value Waterfall (svg_diagram)</title>
<text x="380" y="18" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Levels of Value Waterfall (svg_diagram)</text>
<line x1="20" y1="270" x2="740" y2="270" stroke="currentColor" stroke-width="1" />
<rect x="40" y="40" width="110" height="230" fill="#4a6fa5" />
<rect x="190" y="40" width="110" height="46" fill="#b5483a" />
<rect x="190" y="86" width="110" height="184" fill="#3b8b5a" opacity="0.0" />
<rect x="340" y="86" width="110" height="184" fill="#4a6fa5" />
<rect x="490" y="86" width="110" height="46" fill="#b5483a" />
<rect x="640" y="132" width="100" height="138" fill="#4a6fa5" />
<text x="95" y="34" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">125.0</text>
<text x="245" y="34" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">-25.0 (DLOC 20%)</text>
<text x="395" y="80" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">100.0</text>
<text x="545" y="80" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">-25.0 (DLOM 25%)</text>
<text x="690" y="126" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">75.0</text>
<text x="95" y="290" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Financial</text>
<text x="95" y="304" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">control value</text>
<text x="245" y="290" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Remove</text>
<text x="245" y="304" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">control</text>
<text x="395" y="290" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Marketable</text>
<text x="395" y="304" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">minority value</text>
<text x="545" y="290" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Remove</text>
<text x="545" y="304" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">marketability</text>
<text x="690" y="290" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Nonmarketable</text>
<text x="690" y="304" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">minority value</text>
<text x="740" y="330" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">Index values, illustrative. Control premium of 25% implies DLOC of 20%.</text>
</svg>

### Application in Disputes

| Dispute context | Common issues | Notes |
| --- | --- | --- |
| Marital dissolution | Whether discounts apply to a spouse's closely held interest, personal versus enterprise goodwill, double counting with income used for support | Many states reject or limit discounts at the marital level, while others allow them. Treatment varies by case law |
| Shareholder oppression and dissenting shareholder appraisal | Statutory fair value definitions, whether the minority is "bought out" at pro rata value, whether discounts reward the oppressor | A leading reason for divergent expert opinions |
| Estate and gift tax | Fair market value, family limited partnership (FLP) and LLC discounts, entity-level versus interest-level discounts, IRC §2036 and §2703 challenges | The IRS and Tax Court frequently scrutinize the support for discounts and the legitimacy of the entity structure |
| Buy-sell agreement disputes | Agreement language about "fair market value," "book value," or formulas, and whether discounts are contemplated | The agreement controls, and ambiguity is construed by the court |
| Fraudulent transfer and insolvency | Value of equity interests transferred, reasonably equivalent value | DLOC and DLOM may apply if an interest was transferred rather than the whole entity |
| Damages (lost value of a business interest) | "But for" value versus actual value of the interest | The same level of value should be used in both scenarios for consistency |
| Financial reporting (ASC 820) | Unit of account, blockage, market-participant assumptions | Premium or discount applied only if consistent with the unit of account |

**Tax context considerations [Unverified: confirm current authority]:**

- Courts have recognized both DLOC and DLOM in estate and gift valuations, including for interests in family limited partnerships, but have rejected discounts that were poorly supported or unreasonable. Representative cases often cited include *Estate of Mellinger v. Commissioner*, 112 T.C. 26 (1999), *Estate of Bongard v. Commissioner*, 124 T.C. 95 (2005), and *Estate of Strangi v. Commissioner*, 417 F.3d 468 (5th Cir. 2005).
- The IRS has historically opposed the use of discounts in some contexts, and legislative and regulatory proposals have been discussed. Treatment should be confirmed against current rules.

**Statutory fair value context [Unverified: confirm current authority]:**

- Cases often cited in discussions of discounts in appraisal proceedings include *Cavalier Oil Corp. v. Harnett* (Del. 1989), which rejected a minority discount in Delaware appraisal, and *Lawson Mardon Wheaton, Inc. v. Smith*, 734 A.2d 738 (N.J. 1999), which addressed marketability discounts in New Jersey. Other states differ.

### Related Premiums and Discounts

| Adjustment | Description | Typical context |
| --- | --- | --- |
| **Blockage discount** | Reduction for a large block of publicly traded stock that cannot be sold without depressing the market price | Estate and gift tax, financial reporting (note that ASC 820 prohibits blockage discounts for Level 1 inputs) |
| **Key person discount** | Reduction reflecting dependence on an individual whose loss would harm earnings | Professional practices and owner-managed firms. Often reflected in the discount rate or cash flows rather than as a separate discount |
| **Swing vote premium** | Premium for a minority block that can determine control outcomes | Situations with two large opposing blocks and a small swing block |
| **Voting versus nonvoting premium** | Value difference between classes of stock | Estimated from public company dual-class price differences, often small (often cited in the low single digits to low double digits in various studies) [Unverified] |
| **Portfolio (nonhomogeneous assets) discount** | Reduction for holding companies with diverse assets | Holding companies and investment entities |
| **Entity-level discounts for built-in gains tax** | Reflects tax on appreciated assets | See the asset approach treatment of built-in gains |
| **Fractional interest discount** | Reduction for undivided interests in real estate or other assets (partition costs, coordination issues) | Real estate co-ownership |

### Reconciling Control Premium Data with DLOC

Because DLOC is derived from control premium data, the analyst should consider whether the *same* adjustments are already built into the starting value.

**Checklist**

1. What level of value does the starting indication represent?
2. Were the cash flows adjusted for control-only changes (excess compensation, discretionary expenses)?
3. Does the discount rate reflect a minority or controlling investor's perspective?
4. Were comparable multiples drawn from minority trades or control transactions?
5. If a control premium is applied, does the premium evidence include synergies that must be removed under the standard of value?
6. Is the resulting conclusion consistent with the *economic rights* of the interest (voting, dividends, liquidation)?

### Forensic Considerations

- **Cross-check consistency.** Parties' filings, loan applications, insurance valuations, and prior transactions may reveal valuations that conflict with a litigation position on control or marketability.
- **Test transaction history.** Prior sales of interests in the company (and the discounts or premiums they implied) are strong evidence if arm's-length and close to the valuation date.
- **Examine governing documents.** Transfer restrictions, drag-along and tag-along rights, supermajority provisions, and buy-sell terms determine real control and marketability.
- **Detect asymmetric advocacy.** A party seeking to buy out a minority interest may argue for large discounts, while a party defending a high value may argue none apply. An expert whose approach changes when the client's role changes invites credibility challenges.
- **Check for control abuse.** In oppression cases, the controlling holder's ability to extract value through compensation, related-party transactions, or withholding distributions bears on both the DLOC and the equitable remedy. A discount may be viewed as rewarding the very conduct at issue.
- **Document data sources.** Studies cited should be identified with their datasets, periods, and limitations rather than quoted as averages.

### Common Errors and Challenges

1. **Double counting** a DLOC when the starting value is already a minority-level value, or applying a control premium to an already control-level indication.
2. **Adding discounts** rather than applying them multiplicatively.
3. **Mixing levels of value** by combining a control-level numerator with minority-level multiples.
4. **Using published averages mechanically** without analyzing the subject's characteristics.
5. **Ignoring the standard of value.** Applying fair market value discounts in a statutory fair value jurisdiction that prohibits them, or vice versa.
6. **Treating DLOM from restricted stock studies as precise** despite wide dispersion and differences between public and private companies.
7. **Overreliance on option models** with unsupported volatility and holding period inputs.
8. **Applying DLOM to a controlling interest at the same rate as a minority interest** without analyzing the control owner's liquidity options.
9. **Ignoring entity-level versus shareholder-level distinctions** in holding companies and FLPs.
10. **Failing to document the rationale** for the specific selected percentage, so the conclusion appears to be an unsupported judgment.

### Reporting and Testimony Considerations

- State the **standard of value**, the **level of value** of each indication, and the **interest** being valued.
- Present each discount or premium with its **empirical support**, **factor analysis**, and **reconciliation** to the final selected percentage.
- Provide **sensitivity analysis** showing how value changes over the plausible range of DLOC and DLOM.
- Disclose limitations of the studies relied upon and any assumptions (for example, holding period, volatility).
- Align the discussion with applicable professional standards (AICPA SSVS No. 1, NACVA, ASA, USPAP) and expert admissibility standards (*Daubert*, *Frye*, or state variants).
- Be prepared to explain why a discount was or was not applied if the opposing expert reaches a different conclusion.

**Conclusion**

Discounts and premiums for control and marketability adjust a pro rata value to the specific rights and liquidity of the interest being valued. Their proper use depends on identifying the **level of value** of the starting indication, the **standard of value** that governs, and the **characteristics of the subject interest**. Control premiums and DLOC are mathematical inverses derived from evidence of the value of control, while DLOM is estimated through restricted stock studies, pre-IPO studies, option models, and investor-specific discounted cash flow methods. Because the adjustments are multiplicative, strongly dependent on legal context, and often the largest drivers of expert disagreement, each must be supported with documented evidence, tested for double counting, and reconciled to the facts of the engagement.

**Related Topics**

- Levels of value and standards of value
- Income approach: capitalization and discounted cash flow, including discount rate build-up
- Market approach: guideline public company and guideline transaction methods
- Asset based approach and adjusted net asset value
- Normalization adjustments
- Personal versus enterprise goodwill
- Statutory fair value in appraisal and oppression cases
- Family limited partnership and LLC valuation
- Option-pricing models in valuation
- Blockage and fractional interest discounts
- Buy-sell agreement drafting and valuation clauses
- Expert report preparation and admissibility standards