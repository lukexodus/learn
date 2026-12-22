## Embedded Derivatives and Bifurcation

### Overview

A **hybrid contract** combines a non-derivative **host contract** with an **embedded derivative**. The embedded derivative is a component that makes some or all of the contract's cash flows vary in a way similar to a stand-alone derivative. **Bifurcation** (separation) is the accounting process of splitting the embedded derivative from the host. The derivative is then measured at fair value through profit or loss (FVTPL), and the host is accounted for under the Standard that applies to it.

Bifurcation prevents entities from avoiding derivative accounting by wrapping a derivative inside a loan, lease, supply contract, or equity-like instrument. It also makes embedded risk exposures visible in earnings.

**Key Points**

- Under **IFRS 9**, embedded derivatives are separated only from hosts that are *not* financial assets within the scope of IFRS 9, such as financial liabilities, leases, supply contracts, and insurance contracts. Hybrid financial assets are classified as a whole using the business model and SPPI (solely payments of principal and interest) tests.
- Under **US GAAP (ASC 815-15)**, bifurcation can apply to financial asset hosts as well as liability and non-financial hosts.
- Separation requires three conditions: the feature is not (clearly and) closely related to the host, a stand-alone instrument with the same terms would be a derivative, and the hybrid is not already measured at fair value through earnings.
- The embedded derivative is measured at fair value first, and the host receives the **residual** carrying amount.
- Bifurcation is assessed at inception and is not reassessed unless the contract terms change in a way that significantly modifies cash flows. US GAAP has additional ongoing assessments for net settlement and equity classification.
- Forensic risk concentrates in missed identification, aggressive "closely related" conclusions, engineered contract terms, and unobservable valuation inputs.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| Hybrid contract | A single contract containing a host and one or more embedded derivatives |
| Host contract | The non-derivative component to which the embedded feature is attached |
| Embedded derivative | A feature whose cash-flow effect resembles a stand-alone derivative and which cannot be transferred independently of the host |
| Freestanding derivative | A derivative contractually separate from, or transferable independently of, any other instrument |
| Closely related | The embedded feature's economic characteristics and risks are similar to the host's (for example, interest-rate risk in a debt host) |
| Bifurcation | Separate recognition and measurement of the embedded derivative and the host |
| Compound embedded derivative | Multiple embedded derivatives in one host that are combined and measured as a single derivative |
| Fair value option (FVO) | Designation or election to measure the entire hybrid at fair value through profit or loss, avoiding bifurcation |

---

### Regulatory and Standards Landscape

| Framework | Key Provisions |
| --- | --- |
| IFRS 9 *Financial Instruments* | Paragraphs 4.3.1–4.3.7 (embedded derivatives), B4.3.1–B4.3.12 (application guidance and closely related examples), B5.1.2A (day-one differences), 5.7.7 (own-credit changes for FVO liabilities) |
| IAS 32 *Financial Instruments: Presentation* | Liability/equity split for compound instruments; fixed-for-fixed equity classification of conversion options |
| IFRS 13 *Fair Value Measurement* | Valuation techniques, fair value hierarchy, non-performance risk |
| IFRS 7 *Financial Instruments: Disclosures* | Disclosure of hybrid features, including interdependent multiple embedded derivatives (para 17) |
| IFRS 3 *Business Combinations* | Embedded derivative assessment at acquisition (para 16) |
| IFRS 17 *Insurance Contracts* | Separation of embedded derivatives from insurance contract hosts |
| US GAAP ASC 815-15 | Embedded derivative criteria, clearly and closely related guidance, fair value election |
| US GAAP ASC 815-10 | Definition of a derivative, scope exceptions |
| US GAAP ASC 815-40 | Contracts in an entity's own equity; indexation and equity classification |
| ASC 825-10 | Fair value option |
| ASC 470-20 | Convertible debt (simplified by ASU 2020-06) |
| ASU 2014-16, ASU 2016-06, ASU 2017-11, ASU 2020-06 | Host determination for share-form hybrids; contingent put/call options in debt; down-round features; convertible instruments |
| Auditing | ISA 540 (Revised); PCAOB AS 2501 and AS 2503 |

**Recent change affecting host classification:** The IASB's *Amendments to the Classification and Measurement of Financial Instruments* (IFRS 9 and IFRS 7), issued May 2024, apply to annual periods beginning on or after 1 January 2026. They clarify how contingent features, such as ESG-linked margin adjustments, are assessed under the SPPI test. This matters for hybrid financial asset hosts.

*Paragraph and ASU references are provided for orientation. Verify them against the current consolidated text of each standard, because requirements and numbering may vary by edition and jurisdiction.*

---

### The Derivative Definition Test

An embedded feature can only be separated if a **separate instrument with the same terms would meet the definition of a derivative**.

| Characteristic | IFRS 9 (Appendix A) | US GAAP (ASC 815-10-15-83) |
| --- | --- | --- |
| Underlying | Value changes in response to a specified underlying (rate, price, index, credit rating, and so on) | One or more underlyings, plus a notional amount or payment provision |
| Initial investment | No initial net investment, or one smaller than for contracts with a similar response to market changes | Same |
| Settlement | Settled at a future date | Terms require or permit net settlement (or settlement through delivery of an asset that is readily convertible to cash) |

A feature that fails this test, such as a non-financial variable specific to a party or an option on an illiquid private-company share where net settlement is not available under US GAAP, is not separated.

---

### Where Embedded Derivatives Hide

| Host | Typical Embedded Feature | Typical Conclusion |
| --- | --- | --- |
| Debt (issued) | Coupon or principal linked to an equity index | Not closely related; bifurcate |
| Debt (issued) | Principal linked to a commodity price (for example, gold) | Not closely related; bifurcate |
| Debt (issued) | Prepayment, call, or put at approximately amortised cost | Closely related; do not separate |
| Debt (issued) | Interest-rate cap or floor at or out of the money at issuance, unleveraged | Closely related |
| Debt (issued) | Interest-rate floor in the money at issuance | Not closely related |
| Debt (issued) | Option to extend maturity without a market-rate reset | Not closely related |
| Debt (issued) | Credit derivative allowing transfer of reference-asset credit risk | Not closely related |
| Convertible debt | Equity conversion option | Issuer: equity component or derivative liability (see conversion section). Holder: not closely related |
| Lease | Payments indexed to inflation (unleveraged, own economic environment); contingent rentals based on related sales or variable interest rates | Closely related |
| Supply or purchase contract | Price indexed to an unrelated commodity or equity index | Not closely related |
| Supply or purchase contract | Price in a currency that is not the functional currency of any substantial party and is not commonly used | Not closely related |
| Supply or purchase contract | Leveraged price formula (price multiplier) or embedded option | Generally not closely related |
| Insurance contract | Unit-linked features; surrender options at fixed amounts | Generally closely related |

---

### IFRS 9 Framework

#### Step 1: Is the host a financial asset within IFRS 9's scope?

If the host is a financial asset, **no separation occurs**. The entity classifies the entire hybrid contract using the business model test and the SPPI test (IFRS 9, para 4.3.2). A hybrid asset with a non-SPPI embedded feature, such as an equity-linked return, fails SPPI and is measured at FVTPL in its entirety.

#### Step 2: If the host is not a financial asset, apply three criteria (para 4.3.3)

The entity separates the embedded derivative **if and only if** all three conditions hold:

1. The economic characteristics and risks of the embedded derivative are **not closely related** to those of the host.
2. A separate instrument with the same terms would meet the **definition of a derivative**.
3. The hybrid contract is **not measured at FVTPL**.

#### Step 3: Closely related assessment (B4.3.5 and B4.3.8)

The test compares the *risk profile* of the feature with that of the host.

**Generally not closely related (separate):**

- Equity-indexed or commodity-indexed interest or principal in a debt host.
- A put option that lets the holder require reacquisition at an amount varying with an equity or commodity index.
- An equity conversion feature in a convertible debt instrument, from the holder's perspective.
- A call, put, or prepayment option in a debt host unless the exercise price is approximately equal to amortised cost on each exercise date. A prepayment option is also permitted if its exercise price reimburses the lender for an amount up to the approximate present value of lost interest over the remaining term.
- An option or automatic provision to extend the term of debt, unless there is a concurrent reset to the approximate current market rate.
- Credit derivatives embedded in a host debt instrument that allow transfer of reference-asset credit risk.

**Generally closely related (do not separate), subject to conditions:**

- Interest-rate-linked features, unless the holder could fail to recover substantially all of its recorded investment, or the feature could at least double the holder's initial rate of return and result in a rate at least twice the market return for a similar host.
- Caps and floors, provided the cap is at or above, and the floor at or below, the market rate at issuance, and the feature is not leveraged.
- Foreign currency features in a debt host, because IAS 21 already recognises exchange differences on monetary items in profit or loss.
- Foreign currency features in non-financial hosts, provided the feature is unleveraged, has no option feature, and payments are denominated in (i) the functional currency of any substantial party, (ii) the currency in which the related good or service is routinely priced worldwide, or (iii) a currency commonly used in local commercial contracts for non-financial items.
- Lease features: unleveraged inflation indexation in the entity's own economic environment, contingent rentals based on related sales, and contingent rentals based on variable interest rates.
- Prepayment options in interest-only or principal-only strips that meet the stated conditions.

Inflation-indexed debt is commonly treated as closely related when the index reflects inflation in the economic environment of the currency of denomination and the feature is unleveraged. [Inference: this is a practice-based extension of the lease guidance, so confirm against jurisdictional guidance.]

For an issuer of convertible debt with embedded call or put features, the closely related assessment of the call or put is made *before* separating the equity element under IAS 32.

#### Step 4: Fair value option alternative (paras 4.3.5–4.3.7)

- The entity may designate the **entire hybrid contract** as at FVTPL, unless the embedded derivative does not significantly modify the contract's cash flows, or separation is clearly prohibited (for example, a prepayment option at approximately amortised cost).
- If the entity must separate an embedded derivative but cannot measure it separately at acquisition or at a subsequent reporting date, it **must** designate the whole hybrid at FVTPL.
- For financial liabilities designated at FVTPL, changes in fair value due to own credit risk are generally presented in other comprehensive income (para 5.7.7), unless this creates or enlarges an accounting mismatch.

#### Step 5: Multiple embedded derivatives (B4.3.4)

Multiple embedded derivatives in a single hybrid are generally treated as one **compound embedded derivative**. Exceptions apply:

- Derivatives classified as equity under IAS 32 are accounted for separately from those classified as assets or liabilities.
- Derivatives that relate to different risk exposures and are readily separable and independent of each other are accounted for separately.

#### Step 6: Initial measurement (B4.3.3)

- The embedded derivative is recognised at **fair value**.
- The host's initial carrying amount is the **residual**: the hybrid's carrying amount less the embedded derivative's fair value.
- A **non-option** embedded derivative (forward, swap) is separated on the basis of its stated or implied substantive terms so that its fair value at inception is **zero**.
- An **option-based** embedded derivative is separated on the basis of the stated terms of the option feature, so its fair value at inception is generally not zero.

$$\text{Host}_0 = \text{Hybrid}_0 - FV(\text{ED})_0$$

Because the host is the residual, bifurcation itself produces no day-one gain or loss on the split. Day-one differences arise when the entire hybrid is designated at FVTPL and its fair value differs from the transaction price (IFRS 9, B5.1.2A). The difference is recognised in profit or loss only if the fair value is evidenced by a Level 1 price or a valuation technique using only observable market data, and is otherwise deferred.

#### Step 7: Subsequent measurement

| Component | Measurement |
| --- | --- |
| Embedded derivative | FVTPL, remeasured each reporting date |
| Host liability | Amortised cost using the effective interest rate (EIR) set at inception on the residual carrying amount |
| Host (non-financial) | Per the applicable Standard (for example, executory contract not recognised, inventory or PP&E at cost, IFRS 16 for leases) |

Changes in the derivative's fair value do not alter the host's EIR.

#### Step 8: Reassessment (B4.3.11–B4.3.12)

An entity assesses embedded derivatives when it first becomes a party to the contract. Subsequent reassessment is **prohibited** unless the contract terms change in a way that significantly modifies the cash flows otherwise required. In a business combination, the acquirer assesses at the acquisition date on the basis of conditions at that date (IFRS 3, para 16).

#### Interaction with the own-use exemption

A contract to buy or sell a non-financial item may be exempt from IFRS 9 under the own-use exception. The embedded derivative assessment for features inside that host is still performed. Whether a feature is closely related remains a separate question from whether the whole contract is a derivative.

```mermaid
flowchart TD
    A["Contract with a feature that varies cash flows"] --> B{"Is there a host plus a feature that behaves like a derivative?"}
    B -->|No| Z["No embedded derivative. Account for contract as a single instrument"]
    B -->|Yes| C{"Is the host a financial asset within IFRS 9 scope?"}
    C -->|Yes| D["No bifurcation. Classify entire hybrid using business model and SPPI tests"]
    C -->|No| E{"Is the hybrid measured at FVTPL?"}
    E -->|Yes| F["No separation. Entire hybrid at FVTPL"]
    E -->|No| G{"Are the feature's risks closely related to the host?"}
    G -->|Yes| H["Do not separate. Account for hybrid as a single contract under the host Standard"]
    G -->|No| I{"Would a separate instrument with the same terms be a derivative?"}
    I -->|No| H
    I -->|Yes| J{"Can the embedded derivative be measured separately?"}
    J -->|Yes| K["Bifurcate. Derivative at FVTPL, host at residual under applicable Standard"]
    J -->|No| L["Designate entire hybrid at FVTPL"]
    G -.->|Optional| M["Designate entire hybrid at FVTPL under the fair value option, if permitted"]
```

---

### US GAAP Framework (ASC 815-15)

#### Bifurcation criteria (ASC 815-15-25-1)

An embedded derivative is separated from the host if **all** of the following hold:

1. The economic characteristics and risks of the embedded derivative are **not clearly and closely related** to those of the host.
2. The hybrid is **not remeasured at fair value** under otherwise applicable GAAP with changes in fair value reported in earnings as they occur.
3. A separate instrument with the same terms would be a **derivative** under ASC 815-10, including consideration of scope exceptions.

Unlike IFRS 9, these criteria apply to financial **asset** hosts too. For example, the holder of an equity-linked certificate of deposit or a convertible bond bifurcates the embedded feature when the criteria are met.

#### Fair value election (ASC 815-15-25-4 and ASC 825-10)

An entity may irrevocably elect to measure an entire hybrid financial instrument at fair value, with changes recognised in earnings, instead of bifurcating. The election is made at inception or upon a qualifying remeasurement event.

#### Key US GAAP rules

- **Interest-rate features:** Closely related unless the holder may not recover substantially all of its initial investment, or the feature could at least double the holder's initial rate of return and produce a rate at least twice the then-current market return (ASC 815-15-25-26 and related paragraphs).
- **Contingent puts and calls in debt:** ASC 815-15-25-37 through 25-42, as amended by ASU 2016-06, apply a four-step decision sequence. The sequence tests whether the payoff is indexed to something other than interest rates or credit risk, whether there is a substantial premium or discount, and whether exercise is contingent. The nature of the exercise contingency is not separately assessed.
- **Foreign currency features:** Not separated when payments are denominated in the functional currency of a substantial party, the currency routinely used in international commerce for the item, or the currency commonly used in local contracts for non-financial items (ASC 815-15-15-10 and related paragraphs).
- **Share-form hybrids (ASU 2014-16):** The host is determined by evaluating all stated and implied substantive terms of the whole instrument.
- **Own-equity features (ASC 815-10-15-74 and ASC 815-40):** An embedded conversion option or warrant feature indexed to the issuer's own stock and classified in equity is not separated. This scope exception is reassessed each reporting period, and loss of equity classification can create a derivative liability. ASU 2017-11 removed down-round features from the indexation analysis for these instruments.
- **Convertible debt (ASU 2020-06):** The beneficial conversion feature and cash conversion models were eliminated. A convertible note without a bifurcated feature is generally a single liability at amortised cost. The if-converted method applies for diluted EPS. ASU 2020-06 became effective for fiscal years beginning after 15 December 2021 for most public business entities, and after 15 December 2023 for other entities.
- **Initial measurement (ASC 815-15-30):** The same pattern applies as under IFRS 9. The embedded derivative is recorded at fair value, with a non-option derivative generally set to zero fair value at inception, and the host takes the residual.
- **Ongoing assessment:** The clearly-and-closely-related conclusion is generally made at inception and revisited upon substantive modification. Net settlement characteristics and equity classification under ASC 815-40 are assessed on an ongoing basis.

---

### Convertible Instruments: Issuer and Holder

| Perspective | IFRS | US GAAP |
| --- | --- | --- |
| Issuer, conversion option meets fixed-for-fixed (fixed cash for a fixed number of own shares) | IAS 32 compound instrument: liability component at residual of PV of non-convertible cash flows, equity component for the conversion right. No IFRS 9 bifurcation | Option meets ASC 815-40 equity scope exception; no bifurcation. Single liability at amortised cost after ASU 2020-06 |
| Issuer, conversion option fails fixed-for-fixed (variable share count, reset price, foreign currency, cash-settlement choice) | Embedded derivative liability at FVTPL; host at amortised cost (residual) | Embedded derivative bifurcated and measured at fair value through earnings if the criteria are met |
| Holder | Whole instrument fails SPPI and is measured at FVTPL | Conversion option bifurcated if net-settleable and not clearly and closely related; the host is measured under its applicable category (for example, available-for-sale debt) |

---

### Valuation of Embedded Derivatives

#### Approaches by feature type

| Feature | Common Technique |
| --- | --- |
| Embedded forward or swap | Discounted forward-versus-contract-price differential |
| European-style equity or index option | Black-Scholes-Merton |
| Callable or puttable debt | Binomial or trinomial lattice, calibrated to the yield curve and credit spread |
| Path-dependent or reset features, ratchets | Monte Carlo simulation or lattice |
| Convertible bond conversion option | Lattice or finite-difference with credit-adjusted discounting |

For an embedded forward with locked price $K$ and current forward price $F_t$ for the same maturity $T$, the long position's value is:

$$FV_t = (F_t - K)\,DF(t,T)$$

For a European call on an asset with continuous dividend yield $q$:

$$C = S_0 e^{-qT} N(d_1) - K e^{-rT} N(d_2)$$



$$d_1 = \frac{\ln(S_0/K) + (r - q + \sigma^2/2)T}{\sigma\sqrt{T}}, \qquad d_2 = d_1 - \sigma\sqrt{T}$$

where $r$ is the risk-free rate, $\sigma$ the volatility, and $N(\cdot)$ the standard normal cumulative distribution function.

#### Valuation considerations

- Volatility, credit spread, and correlation inputs are often **Level 3** (unobservable), which drives disclosure requirements and audit risk.
- Embedded derivative liabilities should reflect the entity's own non-performance risk (IFRS 13 para 42; ASC 820).
- Where an entity separates an embedded derivative using the **difference method** (hybrid fair value less host fair value), host valuation errors flow directly into the derivative.
- Interdependent embedded features, such as a call and a conversion option in the same bond, must be valued jointly, not by summing independent values.

*Model outputs depend on assumptions and calibration choices and may differ between valuers.*

---

### Worked Example: Equity-Index-Linked Note (Issuer, IFRS 9)

**Example**

Entity A issues a 5-year note at par for USD 10,000,000 (no issue costs). The terms are:

- Annual coupon of 2.0% (USD 200,000).
- At maturity, principal of USD 10,000,000 plus **60% of any increase in an equity index** over the 5 years, applied to the notional.

The equity-indexed return is not closely related to a debt host, and a stand-alone index option would be a derivative. The host is a financial liability and the hybrid is not at FVTPL, so the feature is bifurcated.

**Fair value of the embedded option at inception.** Assume an at-the-money 5-year call with $S_0 = K$, $r = 4\%$, $q = 2\%$, and $\sigma = 20\%$. Then $d_1 \approx 0.4472$ and $d_2 \approx 0$, giving a call value of about 19.92% of $S_0$.

$$FV(\text{ED})_0 \approx 0.60 \times 10{,}000{,}000 \times 0.1992 \approx 1{,}195{,}000$$

**Host (residual):**

$$\text{Host}_0 = 10{,}000{,}000 - 1{,}195{,}000 = 8{,}805{,}000$$

**Effective interest rate** (solve for $r$ so the host's PV of coupons and principal equals the residual):

$$8{,}805{,}000 = \sum_{t=1}^{5} \frac{200{,}000}{(1+r)^t} + \frac{10{,}000{,}000}{(1+r)^5} \;\Rightarrow\; r \approx 4.74\%$$

**Output**

| Date | Entry | Debit | Credit |
| --- | --- | --- | --- |
| Issue | Cash | 10,000,000 |  |
|  | Host debt liability |  | 8,805,000 |
|  | Embedded derivative liability (FVTPL) |  | 1,195,000 |
| End of Year 1 | Interest expense (8,805,000 × 4.74%) | 417,357 |  |
|  | Cash (coupon) |  | 200,000 |
|  | Host debt liability (discount accretion) |  | 217,357 |

Host carrying amount at the end of Year 1 is approximately 9,022,357 and at the end of Year 2 approximately 9,250,017 (rounded using the 4.74% EIR).

Assume the option's fair value at the end of Year 1 rises to 1,640,000:

| Entry | Debit | Credit |
| --- | --- | --- |
| Fair value loss on embedded derivative (P&L) | 445,000 |  |
| Embedded derivative liability |  | 445,000 |

At maturity, if the index has risen 45%, the index payout is 0.60 × 10,000,000 × 0.45 = 2,700,000. After final remeasurement, the entity settles the host principal of 10,000,000 and the derivative liability of 2,700,000 in cash, and both liabilities are derecognised.

```mermaid
flowchart LR
    A["Hybrid note issued: proceeds 10,000,000"] --> B["Embedded index option: FV 1,195,000 at FVTPL"]
    A --> C["Host debt: residual 8,805,000 at amortised cost, EIR about 4.74%"]
    B --> D["P&L: fair value gains and losses each period"]
    C --> E["P&L: interest expense at EIR"]
```

---

### Illustration of the Residual Split

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-label="Bifurcation of a hybrid note (svg_diagram)">
<title>Bifurcation of a Hybrid Note (svg_diagram)</title>
<rect width="760" height="340" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Bifurcation of a Hybrid Note (svg_diagram)</text>
<rect x="260" y="50" width="240" height="70" rx="8" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="380" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Hybrid Note</text>
<text x="380" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Proceeds: USD 10,000,000</text>
<line x1="320" y1="120" x2="205" y2="188" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="440" y1="120" x2="555" y2="188" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="60" y="190" width="290" height="110" rx="8" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="205" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Host Debt (residual)</text>
<text x="205" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">USD 8,805,000</text>
<text x="205" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Amortised cost, EIR about 4.74%</text>
<text x="205" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Interest expense through P&amp;L</text>
<rect x="410" y="190" width="290" height="110" rx="8" fill="#fdecea" stroke="#b3261e" stroke-width="2" />
<text x="555" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Embedded Derivative</text>
<text x="555" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">USD 1,195,000 (fair value)</text>
<text x="555" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">FVTPL, remeasured each period</text>
<text x="555" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fair value changes through P&amp;L</text>
<text x="380" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Host = Proceeds - Fair Value of Embedded Derivative</text>
</svg>

---

### Worked Example: Convertible Bond (Issuer, IAS 32)

**Example**

Entity B issues a 5-year convertible bond with a face value of USD 10,000,000 and a 3% annual coupon. It is convertible into a fixed 1,000,000 ordinary shares at the holder's option. The market rate for similar non-convertible debt is 7%.

**Case 1: Fixed-for-fixed.** The conversion option is an equity instrument under IAS 32, so IAS 32 split accounting applies and there is no IFRS 9 bifurcation.

$$\text{Liability} = \frac{300{,}000}{1.07} + \cdots + \frac{10{,}300{,}000}{1.07^5} = 300{,}000 \times 4.100197 + 10{,}000{,}000 \times 0.712986 \approx 8{,}359{,}920$$



$$\text{Equity component} = 10{,}000{,}000 - 8{,}359{,}920 = 1{,}640{,}080$$

**Case 2: Conversion option fails fixed-for-fixed** (for example, the conversion price resets to the lower of a fixed price and 90% of the market price). Assume the embedded option's fair value is 1,500,000.

**Output**

| Case | Cash | Liability host | Equity | Derivative liability (FVTPL) |
| --- | --- | --- | --- | --- |
| Case 1 (equity component) | 10,000,000 Dr | 8,359,920 Cr | 1,640,080 Cr | n/a |
| Case 2 (embedded derivative) | 10,000,000 Dr | 8,500,000 Cr (residual) | n/a | 1,500,000 Cr |

In Case 2, the derivative is remeasured at fair value each period through profit or loss, which introduces earnings volatility that Case 1 avoids. This incentive explains why conversion terms attract scrutiny.

---

### Worked Example: Purchase Contract in an Unrelated Currency

**Example**

Entity C (functional currency GBP) contracts with a Japanese supplier (functional currency JPY) for equipment priced at **CHF 2,000,000**, payable in 6 months. At inception, CHF 1 = GBP 0.90, so the price equals GBP 1,800,000. The host is a purchase contract in the functional currency of a substantial party. CHF is neither party's functional currency, is not the currency in which such equipment is routinely priced worldwide, and is not commonly used locally for such purchases. The embedded foreign currency feature is therefore **not closely related**. Economically, the entity is short CHF and loses if CHF appreciates.

At the reporting date, the 6-month-forward-for-remaining-term rate is CHF 1 = GBP 0.93 (discounting and credit adjustments ignored for simplicity).

$$FV = 2{,}000{,}000 \times (0.90 - 0.93) = -60{,}000$$

**Output**

| Entry | Debit | Credit |
| --- | --- | --- |
| Fair value loss on embedded FX derivative (P&L) | GBP 60,000 |  |
| Embedded derivative liability |  | GBP 60,000 |

On settlement, the equipment is recognised at the host price of GBP 1,800,000. The derivative's cumulative gain or loss stays in profit or loss unless a qualifying hedge accounting relationship was designated.

---

### Worked Example: Prepayment Options and Interest-Rate Floors (Loan Issuer)

**Example**

| Scenario | Analysis | Conclusion |
| --- | --- | --- |
| 5-year fixed loan of 5,000,000 issued at par, prepayable at par plus accrued interest | Exercise price approximately equals amortised cost on each exercise date | Closely related; no separation |
| Loan issued at a significant discount, prepayable at par | Exercise price may exceed amortised cost, so the exception for approximate equality is not met. Closely related only if the prepayment amount reimburses no more than the approximate present value of lost interest | Requires analysis; may be separated |
| Floating-rate loan with a 5.0% floor where the market rate at issuance is 4.5% | Floor is above market (in the money) at issuance | Not closely related; separate |
| Floating-rate loan with a 3.0% floor where the market rate at issuance is 4.5%, unleveraged | Floor is below market (out of the money), not leveraged | Closely related; no separation |

Where a floor applies to a benchmark component and the contract also carries a credit spread, the comparison basis (benchmark only versus all-in rate) should be documented and applied consistently. [Inference: practice varies on this point.]

---

### Presentation and Disclosure

- **IFRS 7:** disclose the carrying amounts of FVTPL liabilities. For instruments containing both a liability and equity component with multiple interdependent embedded derivatives (for example, a callable convertible bond), disclose the existence of those features (para 17).
- **IFRS 13:** disclose the fair value hierarchy level, valuation techniques, and for Level 3 measurements a reconciliation and a sensitivity analysis.
- **US GAAP:** ASC 815-10-50 requires derivative disclosures, and ASC 820 requires fair value disclosures.
- **Deferred tax:** fair value changes on the derivative and host-versus-tax-basis differences create temporary differences under IAS 12 or ASC 740 depending on the tax treatment in the jurisdiction.

---

### Forensic Accounting Perspective

#### Common distortion patterns

| Pattern | Description | Why It Matters |
| --- | --- | --- |
| Non-identification | Embedded derivatives in procurement, supply, lease, or revenue contracts are never inventoried | Understates derivative liabilities and earnings volatility |
| Aggressive "closely related" conclusions | Features such as leveraged indexation or unrelated-currency pricing are asserted to be closely related | Avoids fair value accounting |
| Engineered contract terms | Terms are tuned to qualify for equity classification or scope exceptions (for example, adding a nominal fixed-for-fixed element) | Moves liabilities out of earnings-volatile categories |
| Liability-versus-equity manipulation | Reclassification between liability and equity to avoid remeasurement | The 2021 SEC staff statement on SPAC warrants triggered widespread restatements of this type |
| Valuation manipulation | Selecting low volatility or credit spread inputs, stale inputs, or models inconsistent between periods | Understates derivative liabilities or smooths earnings |
| Selective fair value option use | Electing or designating FVO at convenient times or for selected instruments | Earnings management and loss avoidance |
| Backdated documentation | Bifurcation memos or contract amendments created after the fact | Evidence of intent to mislead |
| Off-market related-party terms | Terms that shift value between host and derivative | Hides transfers of value |

#### Red flags, schemes, and procedures

| Red Flag | Possible Scheme | Forensic Procedure |
| --- | --- | --- |
| Large "other gains and losses" with limited explanation | Fair value gains or losses used to smooth earnings | Disaggregate gains and losses by instrument and trace to valuation reports |
| Unexplained changes in volatility or credit spread assumptions | Manipulated Level 3 inputs | Reperform valuations with market-implied inputs and test sensitivity |
| Contracts with indexed price clauses absent from the derivative register | Unidentified embedded derivatives | Run a contract text scan for trigger terms and compare to the register |
| Convertible terms amended near period end | Engineered equity classification | Review board minutes, side letters, and amendment dates |
| Manual journal entries to derivative accounts near period end | Management override | Journal entry testing for unusual timing, preparers, and counterparties |
| Valuations deviating from subsequent settlements | Biased estimates | Back-test prior-period fair values against realised outcomes |
| Accounting policy diverging from peers | Aggressive interpretation | Benchmark against peer filings and industry practice |

#### Contract screening script

The following Python script scans plain-text contracts for trigger terms and writes candidate clauses for human review. It produces false positives by design and is a screening aid, not a conclusion on bifurcation.

```python
import csv
import pathlib
import re

TRIGGERS = {
    "index_or_price_formula": r"\b(indexed|index-linked|linked to|escalat\w+|price (adjustment|formula)|CPI)\b",
    "optionality": r"\b(call option|put option|prepay\w*|early (redemption|termination)|extension option|renewal option)\b",
    "conversion_or_reset": r"\b(conver\w+|conversion price|ratchet|anti-dilution|reset)\b",
    "currency": r"\b(denominated in|payable in|exchange rate|currency of payment)\b",
    "cap_floor": r"\b(cap|floor|collar|minimum rate|maximum rate)\b",
    "credit_linked": r"\b(credit event|reference entity|credit-linked|cross-default)\b",
}
COMPILED = {name: re.compile(pattern, re.IGNORECASE) for name, pattern in TRIGGERS.items()}


def split_clauses(text):
    return [c.strip() for c in re.split(r"(?<=[.;])\s+", text) if c.strip()]


def scan(folder, out_csv):
    rows = []
    for path in pathlib.Path(folder).glob("*.txt"):
        text = path.read_text(encoding="utf-8", errors="ignore")
        for clause in split_clauses(text):
            hits = [name for name, rx in COMPILED.items() if rx.search(clause)]
            if hits:
                rows.append({
                    "contract": path.name,
                    "triggers": ";".join(hits),
                    "clause": clause[:500],
                })
    with open(out_csv, "w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=["contract", "triggers", "clause"])
        writer.writeheader()
        writer.writerows(rows)
    return len(rows)


if __name__ == "__main__":
    print(scan("contracts_txt", "candidate_clauses.csv"))
```

```mermaid
flowchart TD
    A["Obtain contract inventory and derivative register"] --> B["Screen contracts for trigger terms"]
    B --> C["Compare flagged features to register and bifurcation memos"]
    C --> D{"Feature identified and assessed?"}
    D -->|No| E["Escalate: possible omission of embedded derivative"]
    D -->|Yes| F{"Closely related conclusion supportable?"}
    F -->|No| G["Challenge classification and reperform assessment"]
    F -->|Yes| H["Test valuation inputs, model, and Level 3 sensitivity"]
    H --> I["Back-test against subsequent settlements"]
    I --> J["Review journal entries, amendments, and board minutes"]
    J --> K["Document findings and quantify potential misstatement"]
```

**Documentation checklist for a bifurcation assessment:**

- Contract date and parties, with the host and the embedded feature identified.
- Derivative definition analysis (underlying, initial net investment, settlement).
- Closely related analysis with reference to the specific guidance paragraph.
- Fair value election or designation rationale, if used.
- Valuation methodology, inputs, source of inputs, and fair value hierarchy level.
- Accounting entries at inception, subsequent measurement approach, and reassessment triggers.

---

### IFRS 9 and US GAAP Comparison

| Topic | IFRS 9 | US GAAP |
| --- | --- | --- |
| Financial asset hosts | No bifurcation; entire hybrid assessed under business model and SPPI | Bifurcation applies if criteria met, unless fair value election is made |
| Liability and non-financial hosts | Bifurcate if criteria met | Bifurcate if criteria met |
| Terminology | "Closely related" | "Clearly and closely related" |
| Fair value option for hybrids | Designate hybrid at FVTPL (4.3.5); own-credit changes generally in OCI for liabilities | Irrevocable election under ASC 815-15-25-4 or ASC 825-10 |
| Convertible debt, issuer | IAS 32 split into liability and equity, or derivative liability if fixed-for-fixed fails | Single liability at amortised cost unless the conversion feature is bifurcated |
| Contingent puts and calls in debt | Closely related if exercise price approximately equals amortised cost (or lost-interest reimbursement) | Four-step decision sequence |
| Derivative definition | No net settlement requirement | Net settlement characteristic required |
| Reassessment | Prohibited unless terms change significantly | At inception and on modification; ongoing for net settlement and equity classification |
| Initial measurement | Derivative at fair value; host residual | Same |

---

### Common Pitfalls

- Treating a "bifurcated" feature as if separation changes the cash flows. The cash flows are the same, and only recognition and measurement change.
- Assuming a feature is closely related because it is "common" in the market without testing leverage, strike, or term conditions.
- Evaluating only the headline currency or index and missing a multiplier, cap, or reset in the price formula.
- Applying the IFRS 9 hybrid asset rule (no bifurcation) when preparing US GAAP financial statements, or vice versa.
- Failing to test the host's classification (debt-like versus equity-like) when analysing preferred shares.
- Ignoring the issuer's own non-performance risk in the derivative liability.
- Forgetting to reassess when a contract amendment significantly modifies cash flows.

---

**Conclusion**

Embedded derivative accounting requires distinguishing the host from the derivative-like feature, applying the closely-related and derivative-definition tests, and measuring the separated derivative at fair value with the host taking the residual. IFRS 9 and US GAAP diverge on financial asset hosts and on convertible instruments, so the framework in use determines the answer. Forensic work focuses on completeness of identification, defensibility of the closely-related conclusion, integrity of valuation inputs, and the timing and substance of contract amendments.

**Related Topics**

- IAS 32 compound instruments and liability/equity classification
- ASC 815-40 contracts in an entity's own equity
- SPPI test and business model assessment under IFRS 9
- Fair value option and own-credit accounting
- Hedge accounting (cash flow and fair value hedges) involving separated embedded derivatives
- Level 3 fair value measurement, valuation models, and audit procedures
- Day-one gains and losses (IFRS 9 B5.1.2A)
- Commodity contracts, own-use exemption, and normal purchases and normal sales
- Insurance contract embedded derivatives under IFRS 17
- Financial statement fraud schemes involving derivative and structured financing misclassification
- Auditing estimates (ISA 540, PCAOB AS 2501 and AS 2503)