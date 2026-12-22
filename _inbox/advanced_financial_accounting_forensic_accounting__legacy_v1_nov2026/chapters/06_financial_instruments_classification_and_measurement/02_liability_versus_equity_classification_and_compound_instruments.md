## Liability versus Equity Classification and Compound Instruments


### Why the Classification Matters

Under IFRS Accounting Standards, the issuer of a financial instrument must classify it on initial recognition as a **financial liability**, an **equity instrument**, or, if it has features of both, a **compound instrument** with separate liability and equity components. IAS 32 *Financial Instruments: Presentation* governs this classification. The outcome drives:

- **Statement of financial position:** debt versus equity, which affects gearing, leverage and regulatory capital metrics.
- **Profit or loss:** payments on liabilities are interest expense, while distributions on equity bypass profit or loss.
- **Measurement:** liabilities are subsequently measured under IFRS 9 (amortised cost or FVTPL), while equity is not remeasured.
- **Contractual consequences:** debt covenants, credit ratings, bonus targets and earnings per share.
- **Forensic risk:** because the classification depends on contract terms and judgment, it is a recurring target for earnings and leverage management.

#### Foundational Definitions (IAS 32.11)

- A **financial liability** is, among other things, a contractual obligation to deliver cash or another financial asset to another entity, or to exchange financial instruments on potentially unfavourable terms. It also includes certain contracts settled in the entity's own equity instruments (see Contracts Settled in Own Equity Instruments).
- An **equity instrument** is any contract that evidences a *residual interest* in the assets of an entity after deducting all of its liabilities.
- A **derivative** is a contract whose value changes with an underlying variable, requires little or no initial net investment, and is settled at a future date.

**Key Points**

- The central test is whether the issuer has an **unconditional right to avoid delivering cash or another financial asset**. Without that right, the instrument is a liability.
- Classification follows **substance over form**. The legal label ("share", "capital note", "perpetual") does not decide the outcome.
- Classification is made at **initial recognition**. Later changes in the likelihood of settlement do not by themselves cause reclassification (see Reclassification).
- Paragraph references reflect IFRS Accounting Standards as understood at the time of writing. Verify against the version effective for the reporting period and any local endorsement. Application to specific contracts may vary with legal enforceability and jurisdiction.

### Classification Decision Flow

```mermaid
flowchart TD
    A["Instrument issued"] --> B{"Unavoidable contractual obligation to deliver cash or a financial asset?"}
    B -- "Yes" --> G{"Also contains an equity-classified feature, e.g. fixed-for-fixed conversion right?"}
    G -- "Yes" --> CMP["Compound instrument: split into liability and equity components"]
    G -- "No" --> H{"Puttable or liquidation-only exception met? IAS 32.16A-16D"}
    H -- "Yes" --> EQ["Equity instrument"]
    H -- "No" --> L["Financial liability"]
    B -- "No" --> C{"Genuine contingent settlement feature outside issuer control? IAS 32.25"}
    C -- "Yes" --> L
    C -- "No" --> D{"Settlement alternatives in cash or shares? IAS 32.26"}
    D -- "Yes, not all alternatives yield equity" --> DL["Derivative financial asset or liability"]
    D -- "No" --> E{"Settled in own equity instruments?"}
    E -- "No" --> EQ
    E -- "Yes" --> F{"Non-derivative: fixed number of shares? Derivative: fixed amount for fixed number?"}
    F -- "Yes" --> EQ
    F -- "No" --> L
```

### The Contractual Obligation Test

#### Obligation to Deliver Cash or Another Financial Asset

An instrument is a liability if the issuer is obliged to pay cash, for example through mandatory redemption, a mandatory fixed coupon, or redemption at the holder's option. Several principles apply (IAS 32.15–20):

1. **Explicit or indirect obligation.** The obligation may arise from the instrument's terms, including terms that indirectly create it.
2. **Inability to pay is not a defence.** A legal or regulatory restriction on the issuer's ability to settle, such as exchange controls or the need for regulatory approval, does not remove the contractual obligation.
3. **Discretion defeats the obligation.** If the issuer has full discretion over whether to pay distributions or redeem, no obligation exists to that extent. The Standard does not treat economic compulsion alone as a contractual obligation. [Inference] In practice, features such as step-up coupons, dividend stoppers or incentives to redeem are weighed judgmentally, and views on when they create an indirect obligation may vary.
4. **Perpetual instruments.** An instrument with mandatory interest payable indefinitely is a liability, because the present value of the payments equals its fair value. A perpetual instrument with fully discretionary distributions and no redemption right is equity.

#### Preference Shares

| Preference share feature | Classification | Reason |
| --- | --- | --- |
| Mandatory redemption on a fixed date | Liability | Unavoidable obligation to deliver cash |
| Redeemable at holder's option | Liability | Issuer cannot avoid settlement |
| Redeemable at issuer's option only; discretionary non-cumulative dividends | Equity | No obligation |
| Non-redeemable; mandatory cumulative dividends | Liability (perpetual, valued at PV of dividends) | Unavoidable payment stream |
| Non-redeemable; fully discretionary dividends | Equity | No contractual obligation |
| Redeemable at issuer's option; mandatory dividends | Liability for the dividend obligation [Inference: the assessment may result in a compound split, depending on terms] | Dividends are unavoidable |

Dividends on preference shares classified as liabilities are presented as **interest expense** in profit or loss (IAS 32.35–36).

#### Contingent Settlement Features (IAS 32.25)

If an instrument requires settlement in cash or a variable number of shares on the occurrence or non-occurrence of an uncertain event beyond the control of both parties (for example a change in a stock index, revenue or net income), it is a liability unless:

- the settlement feature is **not genuine** (no real commercial substance), or
- settlement is required **only on the issuer's liquidation**, or
- the instrument falls within the puttable-instrument exception.

#### Settlement Options (IAS 32.26)

A derivative with settlement options, where the issuer or holder may choose net cash or net share settlement, is a financial asset or liability unless **all** settlement alternatives would result in equity classification.

### Contracts Settled in Own Equity Instruments

#### Rules (IAS 32.16, 21–24)

| Contract type | Equity if | Otherwise |
| --- | --- | --- |
| **Non-derivative** (for example, obligation to issue shares for a fixed value) | No obligation to deliver a **variable number** of own shares | Liability |
| **Derivative** (for example, warrants, forwards, options) | Settled only by exchanging a **fixed amount of cash** for a **fixed number of own equity instruments** | Derivative asset or liability at FVTPL |

The reasoning is that when the number of shares varies so that the holder receives a fixed *value*, the entity's own shares are being used as a currency and not as a residual interest.

For an obligation of value $V$ settled in shares priced at $P_t$ at settlement:

$$N = \frac{V}{P_t}$$

Because $N$ varies with $P_t$, the contract fails the equity criterion and is a financial liability.

#### Fixed-for-Fixed Analysis

| Feature | Likely outcome | Comment |
| --- | --- | --- |
| Fixed strike in functional currency, fixed shares, physical settlement | Equity | Standard written call or warrant |
| Strike denominated in a currency other than the issuer's functional currency | Liability (derivative) | Functional-currency amount varies; exception for pro rata rights issues to all existing owners of the same class |
| Net share settlement or net cash settlement permitted | Liability (derivative) | Settlement option (IAS 32.26) |
| Strike price reset ("down-round" or ratchet) | Generally liability | [Inference] A variable strike or share count normally fails fixed-for-fixed; practice may differ based on terms |
| Standard anti-dilution adjustments (splits, bonus issues, pro rata rights issues) | Generally remains equity | [Inference] Adjustments that preserve the holder's relative position and do not change value transfer are typically viewed as consistent with fixed-for-fixed |
| Share count indexed to a market variable (for example, inflation or commodity price) | Liability | Number of shares is variable |

#### Own-Share Purchase Obligations (IAS 32.23)

A contract that obliges the entity to purchase its own equity instruments for cash or another financial asset (a forward purchase, or a written put option on own shares) creates a financial liability for the present value of the redemption amount, with the debit recognised in equity.

**Example**

An entity enters a forward contract to repurchase 100,000 of its own shares at CU 12 per share in one year. It uses a discount rate of 5%, and the contract is physically settled.

**Output**

$$\text{Liability}_0 = \frac{100{,}000 \times 12}{1.05} = \frac{1{,}200{,}000}{1.05} \approx \text{CU } 1{,}142{,}857$$

| Date | Entry | Debit (CU) | Credit (CU) |
| --- | --- | --- | --- |
| Inception | Equity (treasury share reserve) | 1,142,857 |  |
|  | Financial liability |  | 1,142,857 |
| Year-end (accretion) | Finance cost (profit or loss) | 57,143 |  |
|  | Financial liability |  | 57,143 |
| Settlement | Financial liability | 1,200,000 |  |
|  | Cash |  | 1,200,000 |

If the contract expires unexercised, the liability is reclassified to equity.

[Unverified] Subsequent measurement of written put options over non-controlling interests (NCI) has diverged in practice, especially for remeasurement gains and losses and the interaction with IFRS 3 and IFRS 10. Check current requirements and any recent standard-setting developments.

### Puttable Instruments and Liquidation-Only Obligations

#### Puttable Instruments (IAS 32.16A–16B)

A puttable instrument gives the holder the right to put it back to the issuer for cash or another financial asset, or is automatically put back on an uncertain future event or the holder's death or retirement. It is normally a financial liability. It is classified as **equity** only if it has **all** of the following features:

1. It entitles the holder to a pro rata share of net assets on liquidation.
2. It is in the class of instruments that is subordinate to all other classes.
3. All instruments in that class have identical features.
4. Apart from the put, it carries no other contractual obligation to deliver cash or financial assets, and it is not a contract settled in own equity that would itself be a liability.
5. Total expected cash flows over its life are based substantially on profit or loss, changes in recognised net assets, or changes in the fair value of net assets (excluding effects of the instrument itself).

An additional condition requires that the issuer have no other instrument with cash flows based substantially on profit or loss that effectively restricts or fixes the residual return to the puttable holders.

#### Liquidation-Only Obligations (IAS 32.16C–16D)

An instrument that imposes an obligation to deliver a pro rata share of net assets only on liquidation may be equity if it meets a parallel set of conditions.

#### Reclassification (IAS 32.16E–16F)

If an instrument ceases to meet the exception, it is reclassified from equity to liability at its fair value at that date, with any difference recognised in equity. In the reverse direction, a liability is reclassified to equity at the liability's carrying amount.

[Inference] Outside this puttable context, IAS 32 does not comprehensively address reclassification when contractual terms change or a contingent feature lapses. Practice generally looks to the substance of the modification, and views may vary.

IFRIC 2 *Members' Shares in Co-operative Entities and Similar Instruments* addresses cooperative members' shares, which are liabilities to the extent the entity does not have an unconditional right to refuse redemption.

### Compound Financial Instruments

#### Definition and Examples

A **compound financial instrument** contains both a liability component and an equity component. IAS 32.28–32 require the issuer to recognise each component separately.

Typical examples:

- A bond convertible at the holder's option into a **fixed number** of the issuer's shares, where conversion settles in shares only.
- A bond mandatorily convertible into a fixed number of shares, with mandatory fixed coupons.
- Preference shares with mandatory dividends and an issuer-controlled or holder-controlled conversion into a fixed number of ordinary shares.

#### Splitting Method (IAS 32.31)

The **liability component is measured first**, at the fair value of a similar liability without an equity conversion feature. In practice this is the present value of the contractual cash flows discounted at the market rate for similar non-convertible debt. The **equity component is the residual** of the instrument's total proceeds.

$$L_0 = \sum_{t=1}^{n}\frac{C_t}{(1+r)^t} + \frac{F}{(1+r)^n}, \qquad E_0 = \text{Proceeds} - L_0$$

In this formula, $C_t$ is the coupon in period $t$, $F$ is the principal repayment, and $r$ is the market rate for comparable debt without the conversion feature.

Key characteristics of the split:

- The split is **not revised** if the market value of the shares later changes.
- The equity component is **not remeasured** after initial recognition.
- No gain or loss arises from separation.
- Any **embedded non-equity derivatives** (for example an issuer's call option) are assessed under IFRS 9 and, if separated, included in the liability component.
- The issuer **discloses** the existence of multiple embedded derivatives whose values are interdependent (IFRS 7.17).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 250" width="100%" role="img" aria-label="Split of convertible bond proceeds into liability and equity components (svg_diagram)">
<title>Split of Convertible Bond Proceeds (svg_diagram)</title>
<rect x="0" y="0" width="700" height="250" fill="#ffffff" />
<text x="350" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Convertible Bond Proceeds of CU 1,000,000 (svg_diagram)</text>
<rect x="50" y="60" width="538" height="60" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<rect x="588" y="60" width="62" height="60" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="319" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0d47a1">Liability: CU 896,916 (89.7%)</text>
<text x="619" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1b5e20">Equity</text>
<line x1="50" y1="140" x2="588" y2="140" stroke="#37474f" stroke-width="1.5" />
<text x="319" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" fill="#111111">PV of coupons + PV of principal at 8% (measured first)</text>
<line x1="588" y1="140" x2="650" y2="140" stroke="#37474f" stroke-width="1.5" />
<text x="619" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CU 103,084</text>
<text x="619" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(residual)</text>
<rect x="50" y="195" width="600" height="36" rx="6" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="350" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" fill="#111111">Equity component is not remeasured; liability accretes at the effective interest rate</text>
</svg>

#### Worked Example: Convertible Bond Issued at Par

**Example**

An entity issues a 3-year convertible bond with a face value of CU 1,000,000, for CU 1,000,000 of proceeds. The bond pays a 4% annual coupon in arrears and is convertible at the holder's option into a fixed number of ordinary shares, with physical settlement only. The market rate for similar non-convertible debt is 8%.

**Output**

Initial split:

| Component | Computation | Amount (CU) |
| --- | --- | --- |
| PV of coupons | $40{,}000 \times 2.577097$ | 103,084 |
| PV of principal | $1{,}000{,}000 \times 0.793832$ | 793,832 |
| **Liability component** |  | **896,916** |
| **Equity component (residual)** | $1{,}000{,}000 - 896{,}916$ | **103,084** |

Initial recognition:

| Account | Debit (CU) | Credit (CU) |
| --- | --- | --- |
| Cash | 1,000,000 |  |
| Convertible bond liability |  | 896,916 |
| Equity: conversion option reserve |  | 103,084 |

Subsequent measurement of the liability at an effective interest rate of 8%:

| Year | Opening (CU) | Interest at 8% (CU) | Coupon paid (CU) | Closing (CU) |
| --- | --- | --- | --- | --- |
| 1 | 896,916 | 71,753 | (40,000) | 928,669 |
| 2 | 928,669 | 74,294 | (40,000) | 962,963 |
| 3 | 962,963 | 77,037 | (40,000) | 1,000,000 |

Total finance cost over three years is 71,753 + 74,294 + 77,037 = CU 223,084, which is the CU 120,000 of coupons plus the CU 103,084 accreted discount.

**Conversion at maturity (AG32 area):** the liability's carrying amount transfers to equity. No gain or loss is recognised.

| Account | Debit (CU) | Credit (CU) |
| --- | --- | --- |
| Convertible bond liability | 1,000,000 |  |
| Share capital / share premium |  | 1,000,000 |

The CU 103,084 conversion option reserve remains in equity. Its transfer to another equity caption, such as share premium or retained earnings, depends on local law and policy.

**Redemption at maturity without conversion:** Dr Liability 1,000,000; Cr Cash 1,000,000.

#### Transaction Costs (IAS 32.38)

Costs of issuing a compound instrument are allocated to the liability and equity components in proportion to the allocation of proceeds.

**Example**

Assume issue costs of CU 30,000 on the bond above.

**Output**

| Component | Share of proceeds | Costs allocated (CU) | Net amount (CU) |
| --- | --- | --- | --- |
| Liability | 89.69% | 26,907 | 896,916 − 26,907 = 870,009 |
| Equity | 10.31% | 3,093 | 103,084 − 3,093 = 79,991 [equity reserve is reduced by the equity share] |

The effective interest rate on the liability is then recalculated on the net carrying amount of CU 870,009, which gives approximately 9.15% (computed by interpolation).

#### Deferred Tax (IAS 12)

In many jurisdictions the tax base of the liability equals the proceeds, while the accounting carrying amount is lower. This creates a taxable temporary difference of CU 103,084 on the liability component. A deferred tax liability is recognised, with the offsetting entry **charged directly to equity**, because the tax relates to the equity component's initial recognition.

**Example**

At a 25% tax rate:

$$\text{DTL} = 0.25 \times 103{,}084 = \text{CU } 25{,}771$$

| Account | Debit (CU) | Credit (CU) |
| --- | --- | --- |
| Equity: conversion option reserve | 25,771 |  |
| Deferred tax liability |  | 25,771 |

The DTL unwinds as the liability accretes. This treatment is jurisdiction-dependent and varies with local tax rules.

#### Early Redemption, Repurchase and Early Conversion (IAS 32.AG32–AG35 area)

When an entity repurchases or redeems a compound instrument before maturity, it allocates the consideration paid, and any transaction costs, to the liability and equity components using the **same method as at initial recognition**, based on conditions at the transaction date. This means the liability component is revalued to fair value at the market rate then prevailing, and the remainder of the consideration is the equity portion.

- The gain or loss relating to the **liability** component is recognised in profit or loss.
- The amount relating to the **equity** component is recognised in equity.

**Example**

At the end of Year 1 (after the coupon), the entity repurchases the bond for CU 1,010,000. Market rates for comparable non-convertible debt have risen to 10%. The carrying amount of the liability is CU 928,669.

**Output**

$$L_{\text{FV}} = \frac{40{,}000}{1.10} + \frac{1{,}040{,}000}{1.10^2} \approx 36{,}364 + 859{,}504 = \text{CU } 895{,}868$$

| Allocation | Amount (CU) |
| --- | --- |
| Consideration allocated to liability | 895,868 |
| Consideration allocated to equity (1,010,000 − 895,868) | 114,132 |
| Carrying amount of liability | 928,669 |
| Gain on liability extinguishment (profit or loss) | 32,801 |

| Account | Debit (CU) | Credit (CU) |
| --- | --- | --- |
| Convertible bond liability | 928,669 |  |
| Equity (reacquisition of conversion option) | 114,132 |  |
| Cash |  | 1,010,000 |
| Gain on extinguishment (profit or loss) |  | 32,801 |

[Inference] For **induced conversions**, where terms are amended to encourage early conversion, IAS 32 contains no explicit rule, and treatment of any extra consideration or modification effect has varied in practice. Seek current IFRS Interpretations Committee material and consider the specific facts.

#### Mandatorily Convertible Bond with Fixed Coupons

If a bond must convert into a fixed number of shares and pays a mandatory coupon, the issuer has no obligation to repay principal in cash. The liability component is the present value of the mandatory coupons only.

**Example**

An entity issues a 3-year mandatorily convertible bond with proceeds of CU 1,000,000. It pays a mandatory 5% annual coupon (CU 50,000) and converts into a fixed 100,000 shares. The market rate for comparable debt is 7%.

**Output**

$$L_0 = 50{,}000 \times 2.624316 \approx \text{CU } 131{,}216, \qquad E_0 = 1{,}000{,}000 - 131{,}216 = \text{CU } 868{,}784$$

The liability is accreted to nil carrying amount by the end of Year 3 as the coupons are paid, and the equity component of CU 868,784 is unchanged.

#### When an Instrument Is Not a Compound Instrument

| Feature | Result | Reason |
| --- | --- | --- |
| Bond convertible into a **variable** number of shares (for example, shares worth CU 1,100,000 at conversion) | Liability for the whole instrument | Obligation settled in a variable number of shares; assess the IFRS 9 embedded-derivative requirements |
| Bond convertible into shares, but the **issuer may settle in cash** at its option | Conversion option is a derivative liability; no equity component | Settlement option (IAS 32.26) |
| Bond denominated in a foreign currency (relative to functional currency), convertible into a fixed number of shares | Host liability plus derivative liability for the conversion feature, at FVTPL | Fixed amount of functional currency not exchanged (fails fixed-for-fixed) |
| Convertible bond with a ratchet reducing the conversion price on later issuances | Conversion feature generally a derivative liability | [Inference] Variable share count or strike |
| Bond with a **mandatory cash redemption** and a conversion option that also settles in cash | Liability; conversion feature is a derivative | No equity-settled feature |

In these cases, the conversion feature measured as a derivative at FVTPL introduces profit or loss volatility that rises when the share price increases. This is a common reason for deliberate structuring.

### Liability Classification Consequences

| Aspect | Liability-classified | Equity-classified |
| --- | --- | --- |
| Initial measurement | Fair value (IFRS 9), net of transaction costs for amortised cost | Proceeds less transaction costs, recognised directly in equity |
| Subsequent measurement | Amortised cost or FVTPL | Not remeasured |
| Distributions | Interest expense in profit or loss (including dividends on preference shares classified as liabilities) | Debited directly to equity |
| Gains and losses on redemption or refinancing | Profit or loss | Within equity; no profit or loss |
| Transaction costs | Included in the effective interest rate | Deducted from equity (net of tax) |
| Treasury shares | Not applicable | Deducted from equity; no gain or loss in profit or loss on purchase, sale, issue or cancellation (IAS 32.33) |

#### Equity Issued to Extinguish Liabilities

IFRIC 19 *Extinguishing Financial Liabilities with Equity Instruments* requires equity instruments issued to settle a financial liability to be measured at their fair value (or the fair value of the liability extinguished if more reliable). The difference from the liability's carrying amount is recognised in profit or loss. IFRIC 19 does not apply to transactions with a shareholder acting as a shareholder.

#### Effect on Earnings per Share

[Inference] Under IAS 33, convertible liabilities and compound instruments affect diluted EPS through after-tax interest added back to the numerator and potential shares added to the denominator. The details depend on whether the instrument is dilutive.

### Illustrative Classification Matrix

| Instrument | Key terms | Classification |
| --- | --- | --- |
| Ordinary shares | Residual claim; discretionary dividends | Equity |
| Mandatorily redeemable preference shares | Fixed redemption date | Liability |
| Perpetual preference shares, discretionary non-cumulative dividends | No redemption right | Equity |
| Perpetual notes with mandatory coupons | No maturity | Liability |
| Warrants over fixed shares for fixed functional-currency strike, physical settlement | Standard | Equity |
| Warrants with foreign-currency strike (not pro rata rights issue) |  | Derivative liability |
| Bond convertible into fixed shares at holder's option, in functional currency |  | Compound instrument |
| Bond that converts into shares of fixed value |  | Liability |
| Written put on own shares (physical, fixed price) |  | Liability for PV of redemption amount; debit to equity |
| Puttable shares meeting IAS 32.16A–16B conditions |  | Equity |
| Puttable shares of a partnership failing the conditions |  | Liability (typically measured at the redemption amount) |
| Contingent consideration in a business combination | Settled in cash or variable shares | Liability (IFRS 3.40 applies IAS 32 definitions) |
| Hybrid capital with discretionary coupons and conversion into variable shares on a regulatory trigger |  | [Inference] Contingent settlement and variable number of shares generally point to liability treatment for at least the contingent feature; practice varies with terms and requires judgment |

### Disclosure Considerations

- **IFRS 7.17:** disclose the existence of multiple embedded derivatives with interdependent values in compound instruments (such as callable convertible debt).
- **IFRS 7 risk disclosures** (liquidity, market, credit) apply to liability-classified instruments, including contingent conversion features.
- **Reserves and capital:** disclose the nature and purpose of each equity reserve, including conversion option reserves, together with capital management information under the presentation Standard in force for the period. [Unverified] Paragraph locations for these requirements may be relocated under consequential amendments when IFRS 18 applies.
- **Puttable instruments classified as equity:** additional disclosures (summary quantitative data, objectives and policies for managing the redemption obligation, expected cash outflow on redemption) apply.

### Forensic Accounting Perspective

Classification depends on contract terms, enforceability and judgment, which creates opportunities for misstatement. A forensic examiner tests whether the accounting reflects the *substance* of the arrangement.

| Red flag | Concern | Forensic procedure |
| --- | --- | --- |
| Hybrid capital labelled "perpetual" or "capital notes" and presented in equity | Hidden obligation to pay cash | Read the full terms, including side letters, step-up coupons, dividend pushers and stoppers, change-of-control triggers and liquidation clauses; assess whether discretion is genuine |
| Contingent settlement features asserted as "not genuine" | Avoiding liability classification | Evaluate the commercial substance of the trigger event and whether it is outside the issuer's control |
| Convertible instruments presented as compound where a ratchet, reset or foreign-currency strike exists | Equity component overstated; derivative at FVTPL omitted | Review exercise price adjustment mechanisms and the currency of denomination relative to the functional currency |
| Discount rate used for the liability component is below the observable market rate for comparable non-convertible debt | Liability overstated, equity understated, finance costs understated | Benchmark to the issuer's recent straight-debt issuances, credit spreads and ratings |
| Discount rate unusually high | Equity component inflated to improve gearing | Same benchmarking; recompute the split |
| Side agreements giving holders the right to demand cash (put rights, make-whole payments) not reflected | Equity overstated | Obtain all agreements and correspondence with investors; interview treasury and legal |
| Share-settled debt structured to deliver a variable number of shares | Classification as equity despite fixed-value settlement | Recompute settlement mechanics under different share price scenarios |
| Own-share forwards and written puts omitted or not grossed up | Liability and equity both understated | Review treasury and legal records of share repurchase commitments; confirm with counterparties |
| Non-controlling interest put options not recognised as liabilities | Understated liabilities | Review shareholder agreements and acquisition documents |
| Classification inconsistent with regulatory capital or ratings treatment | Possible window dressing | Compare statutory accounting, regulatory filings and rating agency communications |

#### Discount Rate Sensitivity of the Split

The liability and equity amounts depend on the discount rate $r$ chosen for the non-convertible equivalent. Using the 3-year, 4% coupon, CU 1,000,000 bond from the earlier example:

| Discount rate $r$ | Liability (CU) | Equity (CU) | Total finance cost over life (CU) |
| --- | --- | --- | --- |
| 6% | 946,539 | 53,461 | 173,461 |
| 8% | 896,916 | 103,084 | 223,084 |
| 10% | 850,789 | 149,211 | 269,211 |

A **lower** rate increases the liability and decreases the equity component and total finance cost, which worsens gearing but flatters profit. A **higher** rate does the reverse. [Inference] Management's incentives, such as covenants based on debt ratios or earnings targets, may therefore influence rate selection, so the rate should be benchmarked rather than accepted.

#### Gearing Impact

If $D$ is reported debt, $E$ is reported equity and $R$ is an amount classified as equity that should be a liability:

$$\text{Reported gearing} = \frac{D}{E}, \qquad \text{Adjusted gearing} = \frac{D + R}{E - R}$$

**Example**

An entity reports debt of CU 2,000,000 and equity of CU 3,000,000, including CU 500,000 of hybrid notes with mandatory coupons classified as equity.

**Output**

| Measure | Computation | Result |
| --- | --- | --- |
| Reported gearing | $2{,}000{,}000 / 3{,}000{,}000$ | 66.7% |
| Adjusted gearing | $(2{,}000{,}000 + 500{,}000) / (3{,}000{,}000 - 500{,}000)$ | 100.0% |

Interest expense on the reclassified notes would also reduce profit and could weaken interest-cover covenants.

### Recent and Pending Developments

Verify all items against the issued texts and any local endorsement.

- **Financial Instruments with Characteristics of Equity (FICE).** [Unverified] The IASB's project proposes amendments to IAS 32, IFRS 7 and IAS 1 aimed at clarifying the classification of instruments with features of both liabilities and equity, including how to apply the fixed-for-fixed condition and obligations that arise on liquidation, and requiring additional disclosures. The status, content and effective date should be confirmed against the latest IASB publications.
- **IFRS 18** *Presentation and Disclosure in Financial Statements*, effective for annual periods beginning on or after 1 January 2027, replaces IAS 1 and carries consequential amendments. [Unverified] Confirm the effect on presentation of finance costs, distributions and related disclosure paragraphs.
- **Classification and Measurement of Financial Instruments (Amendments to IFRS 9 and IFRS 7)**, effective 1 January 2026, affect the assessment of contractual cash flows for ESG-linked and similar features, which may interact with the analysis of instruments that also have equity-like characteristics.

### Conclusion

Classifying instruments between liabilities and equity under IAS 32 turns on whether the issuer has an unavoidable contractual obligation to deliver cash or financial assets, or to deliver a variable number of its own shares. A consistent approach follows these steps:

1. Identify all contractual terms, including side agreements, contingent triggers and settlement options.
2. Test for an unavoidable obligation to deliver cash or another financial asset, including indirect obligations.
3. Apply the contingent settlement rules and the settlement option rules.
4. For contracts settled in own equity, apply the fixed-number test (non-derivatives) or the fixed-for-fixed test (derivatives).
5. Consider the puttable and liquidation-only exceptions.
6. For instruments with both obligation and equity features, split into liability (measured first at market-rate present value) and residual equity components.
7. Account for transaction costs, deferred tax, subsequent accretion, and early redemption or conversion using the same allocation method.
8. Provide the required disclosures.

Forensically, the highest-risk areas are hybrid capital, discount rate selection, undisclosed side agreements, variable-share settlement features and omitted own-share obligations.

**Related Topics**

- Fixed-for-fixed condition and anti-dilution provisions
- Embedded derivatives in hybrid contracts and separation under IFRS 9
- Subsequent measurement at amortised cost and the effective interest method
- Derecognition and modification of financial liabilities
- Written put options over non-controlling interests
- Treasury shares, dividends and share capital presentation
- Regulatory capital instruments (AT1 and Tier 2) and contingent conversion features
- Diluted earnings per share for convertible instruments (IAS 33)
- Deferred tax on compound instruments (IAS 12)
- Forensic review of debt covenants, gearing ratios and off-balance-sheet financing