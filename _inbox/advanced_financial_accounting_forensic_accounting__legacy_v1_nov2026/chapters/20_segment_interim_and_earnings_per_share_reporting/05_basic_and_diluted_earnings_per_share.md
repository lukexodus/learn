## Basic and Diluted Earnings per Share


### Prerequisites

Eight concepts are needed first. Each is refreshed briefly so the later material can build on it.

| Prerequisite | Why it is needed first | Short refresher |
| --- | --- | --- |
| Capital structure | EPS depends on which equity and equity-linked instruments exist. | The mix of ordinary (common) shares, preferred shares, options, warrants, and convertible instruments issued by the entity. |
| Net income attributable to the parent | The EPS numerator starts from earnings belonging to the parent's ordinary shareholders. | Consolidated profit or loss less the share attributable to non-controlling interests. |
| Preferred dividends | They are deducted because they are paid to a class senior to ordinary shareholders. | Cumulative preferred dividends accumulate whether or not declared. Non-cumulative dividends count only if declared. |
| Time-weighting | Shares issued or repurchased during the period affect only part of the period. | A share outstanding for 3 of 12 months counts as $3/12 = 0.25$ of a share for the year. |
| Share splits and stock dividends | They change the share count without changing the entity's resources. | A 2-for-1 split doubles the number of shares, and per-share data for all periods is restated. |
| Options and warrants | They are the most common potentially dilutive instruments. | Contracts giving the holder the right to buy shares at a fixed exercise price. |
| Convertible bonds and preferred shares | They are potentially dilutive and also change the numerator. | Instruments exchangeable for ordinary shares at a stated ratio, paying interest or dividends until conversion. |
| Income tax effect | Interest add-backs are after-tax. | Interest expense is deductible, so removing it increases income by interest times $(1 - t)$, where $t$ is the tax rate. |

### Purpose and Scope

Earnings per share (EPS) expresses an entity's profit as an amount per ordinary share. It is a primary valuation and performance measure. IAS 33 *Earnings per Share* (IASB) and ASC 260 *Earnings Per Share* (FASB) set the computation, presentation, and disclosure rules.

**Key Points**

- EPS is presented in two forms, **basic EPS** (actual shares outstanding) and **diluted EPS** (adding the effect of potential shares that would reduce EPS).
- Both standards apply to entities whose ordinary shares or potential ordinary shares trade in a public market, or that are in the process of issuing them. Entities outside that scope are not required to present EPS, but if they choose to, they must follow the standard.
- IAS 33 applies to the consolidated statements when the parent presents them, and to separate statements in some cases.
- EPS is presented for each class of ordinary shares with different rights to profit.
- Under IAS 33, basic and diluted EPS are presented even when they are equal. Under ASC 260, an entity with a simple capital structure (no potential common shares) presents basic EPS only, and an entity with a complex capital structure presents both with equal prominence.

**Concrete Example**

A company has 1,000,000 ordinary shares outstanding all year and net income of $2,000,000, with no preferred shares or potential shares. Basic EPS is $2{,}000{,}000 / 1{,}000{,}000 = \$2.00$. If it later issues convertible bonds, diluted EPS may fall below $2.00 because the bonds could add shares.

### Basic EPS

#### Formula

$$\text{Basic EPS} = \frac{\text{Income available to ordinary shareholders}}{\text{Weighted-average ordinary shares outstanding}}$$

#### The Numerator

IAS 33.12 and ASC 260 start from profit or loss attributable to the parent's ordinary equity holders and adjust as follows.

| Adjustment | Treatment |
| --- | --- |
| Preferred dividends, non-cumulative | Deducted only if declared for the period |
| Preferred dividends, cumulative | Deducted whether or not declared or earned in the period, excluding amounts paid or declared for prior periods |
| Redemption or induced conversion of preferred shares | The excess of consideration paid over the carrying amount is deducted. A gain from a favorable settlement is added |
| Participating securities | Income allocated to them under the two-class method is removed from the numerator (see below) |
| Non-controlling interests | Excluded, since only the parent's share is used |
| Discontinued operations | The numerator for the continuing-operations EPS excludes the after-tax result of discontinued operations |

**Key Points**

- The numerator for the per-share amount for continuing operations is the same adjusted amount excluding discontinued operations, so that the two per-share amounts add to total EPS.
- Preferred dividends are deducted after-tax. They are not tax-deductible, so no tax adjustment is made.

#### The Denominator: Weighted-Average Shares

$$\bar{S} = \sum_{k=1}^{n} S_k \times \frac{t_k}{T}$$

where $S_k$ is the number of shares outstanding during sub-period $k$, $t_k$ is its length, and $T$ is the length of the full period. Equivalently, each issuance or repurchase is weighted by the fraction of the period it was outstanding.

| Event | Treatment in the weighted-average |
| --- | --- |
| Shares issued for cash | From the date cash is receivable |
| Shares issued in a business combination | From the acquisition date |
| Shares issued on conversion of a debt instrument | From the date interest ceases to accrue |
| Treasury shares repurchased | Removed from the repurchase date |
| Shares issued for no or minimal consideration (such as penny warrants) | Included from the date the contract is entered into or the shares are issuable |
| Mandatorily convertible instruments | Included in basic EPS from the date the contract is entered into (IAS 33.23) or the date conversion becomes mandatory (US GAAP) |
| Contingently issuable shares | Included in basic EPS only when all necessary conditions are satisfied |
| Unvested restricted stock (US GAAP) | Generally excluded from the basic denominator until vested, but participating awards enter the two-class method |
| Stock splits, stock dividends, bonus issues | Retroactively applied to all periods presented |
| Rights issues with a bonus element | The shares before the issue are adjusted by a factor (see below) |

#### Worked Example: Basic EPS with Issuance, Repurchase, Preferred Dividends, and a Split

Calendar-year company.

- Net income is $6,840,000.
- Cumulative preferred dividends for the year are $240,000.
- 1 January: 1,000,000 ordinary shares outstanding.
- 1 April: 240,000 shares issued for cash.
- 1 September: 120,000 shares repurchased and held in treasury.
- 1 December: a 2-for-1 stock split.

**Step 1: Income available to ordinary shareholders.**

$$6{,}840{,}000 - 240{,}000 = 6{,}600{,}000$$

**Step 2: Weighted-average shares before the split.**

| Period | Shares outstanding | Fraction of year | Weighted |
| --- | --- | --- | --- |
| Jan to Mar | 1,000,000 | 3/12 | 250,000 |
| Apr to Aug | 1,240,000 | 5/12 | 516,667 |
| Sep to Dec | 1,120,000 | 4/12 | 373,333 |
| **Total** |  |  | **1,140,000** |

Check using event weights: $1{,}000{,}000 + 240{,}000 \times \frac{9}{12} - 120{,}000 \times \frac{4}{12} = 1{,}000{,}000 + 180{,}000 - 40{,}000 = 1{,}140{,}000$.

**Step 3: Apply the split retroactively.** The split applies to all periods presented, even though it occurred on 1 December.

$$1{,}140{,}000 \times 2 = 2{,}280{,}000$$

**Step 4: Basic EPS.**

$$\frac{6{,}600{,}000}{2{,}280{,}000} = \$2.89$$

**Prior-year comparative.** If the prior year reported EPS of $5.50 before the split, it is restated to $5.50 / 2 = \$2.75$.

**Conclusion:** the split has no economic effect, but it changes all per-share figures. Failing to restate comparatives makes the trend appear to fall sharply.

#### Rights Issues with a Bonus Element

A rights issue at a price below the market price contains a bonus element, which is treated like a partial bonus issue. The shares outstanding before the issue are multiplied by:

$$\text{Adjustment factor} = \frac{\text{Fair value per share immediately before exercise}}{\text{Theoretical ex-rights fair value per share (TERP)}}$$



$$\text{TERP} = \frac{(P_{cum} \times S_{old}) + (P_{issue} \times S_{new})}{S_{old} + S_{new}}$$

**Example.** A company has 1,000,000 shares and, on 1 April, makes a 1-for-5 rights issue (200,000 new shares) at $20 when the cum-rights price is $30.

$$\text{TERP} = \frac{(30 \times 1{,}000{,}000) + (20 \times 200{,}000)}{1{,}200{,}000} = \frac{34{,}000{,}000}{1{,}200{,}000} = \$28.33$$



$$\text{Adjustment factor} = \frac{30}{28.33} = 1.0588$$

Weighted-average shares for the calendar year:

$$1{,}000{,}000 \times 1.0588 \times \frac{3}{12} + 1{,}200{,}000 \times \frac{9}{12} = 264{,}706 + 900{,}000 = 1{,}164{,}706$$

The prior-year EPS is also divided by the factor. A prior-year EPS of $2.00 becomes $2.00 / 1.0588 = \$1.89$.

#### Two-Class Method and Participating Securities

Some instruments participate with ordinary shares in dividends, such as participating preferred shares and unvested share-based awards with non-forfeitable dividend rights. Both frameworks require their share of earnings to be allocated separately.

**Example.** Net income is $2,000,000. There are 1,000,000 ordinary shares and participating preferred shares equivalent to 200,000 ordinary shares on an as-converted basis. Dividends declared are $0.50 per share on each.

| Step | Calculation | Amount |
| --- | --- | --- |
| Dividends to ordinary shares | $1{,}000{,}000 \times 0.50$ | 500,000 |
| Dividends to participating preferred | $200{,}000 \times 0.50$ | 100,000 |
| Undistributed earnings | $2{,}000{,}000 - 500{,}000 - 100{,}000$ | 1,400,000 |
| Share of undistributed to ordinary | $1{,}400{,}000 \times \frac{1{,}000{,}000}{1{,}200{,}000}$ | 1,166,667 |
| Share of undistributed to participating | $1{,}400{,}000 \times \frac{200{,}000}{1{,}200{,}000}$ | 233,333 |

**Output**

- EPS for ordinary shares: $(500{,}000 + 1{,}166{,}667) / 1{,}000{,}000 = \$1.67$.
- EPS for participating preferred: $(100{,}000 + 233{,}333) / 200{,}000 = \$1.67$.

**Key Points**

- Under US GAAP, losses are allocated to participating securities only if they are contractually obligated to share in losses.
- When the as-converted (if-converted) method would give a lower EPS than the two-class method for a participating convertible security, diluted EPS reflects the more dilutive result.

### Diluted EPS

#### Concept

Diluted EPS shows the effect on EPS if all potential ordinary shares that would reduce EPS had been converted or exercised. It adjusts both the numerator (for interest, dividends, and other income effects that would disappear) and the denominator (for additional shares).

$$\text{Diluted EPS} = \frac{N + \Delta N}{\bar{S} + \Delta S}$$

where $N$ is the basic numerator, $\Delta N$ is the numerator adjustment, $\bar{S}$ is the basic weighted-average share count, and $\Delta S$ is the incremental share count.

#### Potential Ordinary Shares and Methods

| Instrument | Method | Numerator adjustment | Denominator adjustment |
| --- | --- | --- | --- |
| Options, warrants, and equivalents | Treasury stock method (TSM) | None | Incremental shares from the TSM |
| Convertible bonds | If-converted | Add back after-tax interest | Add shares issuable on conversion |
| Convertible preferred shares | If-converted | Add back preferred dividends | Add shares issuable on conversion |
| Contingently issuable shares | Contingency rules | Depends on the terms | Include if conditions are met at period end as if it were the end of the contingency period |
| Share-based payment awards | TSM with unrecognized cost | None | Incremental shares |
| Contracts settleable in shares or cash | Presume share settlement | Reverse the gain or loss from the contract | Add the shares |
| Written put options on own shares | Reverse TSM | None | Incremental shares |
| Purchased options and capped calls | Antidilutive, excluded | None | None |
| Participating securities | Two-class or if-converted, whichever is more dilutive (US GAAP) | Depends | Depends |

#### The Treasury Stock Method

The TSM assumes the exercise proceeds are used to repurchase shares at the average market price for the period.

$$\Delta S = n - \frac{n \times X}{P_{avg}} = n\left(1 - \frac{X}{P_{avg}}\right)$$

where $n$ is the number of options, $X$ is the exercise price, and $P_{avg}$ is the average market price for the period.

**Key Points**

- Options are dilutive only when the average market price exceeds the exercise price. If $X \ge P_{avg}$, they are excluded.
- **Share-based payment (US GAAP).** Assumed proceeds also include the amount of compensation cost attributed to future service that has not yet been recognized (ASC 260-10-45-29). [Inference] Practice also reflects the tax effects of the award in assumed proceeds on the basis of the current guidance, but this should be confirmed against the codification for the period in question.
- **Share-based payment (IFRS).** The exercise price is deemed to include the fair value of goods or services to be received in the future (IAS 33.47A).
- Performance-based awards are treated as contingently issuable shares.

#### The If-Converted Method

For convertible debt:

$$\Delta N = \text{Interest expense} \times (1 - t), \qquad \Delta S = \text{Shares issuable on conversion}$$

For convertible preferred shares, $\Delta N$ is the preferred dividends and no tax adjustment applies.

**Key Points**

- The conversion is assumed to occur at the **start of the period**, or at the issue date if later, so the shares are time-weighted when the instrument was issued during the period.
- **US GAAP after ASU 2020-06.** The if-converted method is required for convertible instruments. The treasury stock method is no longer available for convertible debt, and share settlement is presumed for instruments that may be settled in cash or shares. For instruments requiring the principal to be settled in cash, only the shares for the conversion spread above the principal enter the denominator. [Inference] The detailed mechanics for such instruments should be confirmed against ASC 260 and the ASU transition provisions.
- Contingently convertible instruments are included in diluted EPS when dilutive, regardless of whether a market price trigger has been met (US GAAP).

#### Contingently Issuable Shares

- Shares issuable only after conditions are met are included in diluted EPS only if the conditions would be satisfied if the end of the period were the end of the contingency period (IAS 33.48 to 57; ASC 260-10-45-48).
- **Earnings condition** (for example, annual earnings of at least $5 million). Include if the current-period earnings meet it.
- **Market price condition.** Use the market price at the end of the period.
- The test is applied to the end of the **reporting period**, so shares for conditions based on future earnings or prices are not included.

#### Contracts Settled in Shares or Cash

- If an entity can choose between cash and share settlement, share settlement is presumed (IAS 33.58). Under US GAAP, the presumption cannot be rebutted for instruments that may be settled in shares or cash.
- When such a contract is recorded as an asset or liability, the gain or loss recognized on it is removed from the numerator if share settlement is presumed.

**Recent US GAAP change.** ASU 2025-12 (Codification Improvements) clarifies how to calculate diluted EPS when an entity reports a loss from continuing operations and has a contract, recorded as an asset or liability, that may be settled in stock or cash. The entity evaluates whether including the potential common shares is dilutive by considering the combined effect on the numerator and the denominator. The amendment is effective for fiscal years beginning after December 15, 2026 and interim periods within those years, with the ASC 260 amendments applied retrospectively. [FASB Issues ASU 2025-12, Codification Improvements +2](https://arch-pre.bdo.com/2025-Codification-Improvements)

#### Written Put Options (Reverse Treasury Stock Method)

If the entity has written a put obligating it to repurchase its own shares at an exercise price above the average market price, shares are assumed issued at the market price to fund the repurchase:

$$\Delta S = n \times \frac{X - P_{avg}}{P_{avg}} \quad \text{when } X > P_{avg}$$

**Example.** 100,000 puts with an exercise price of $50 and an average market price of $40: $\Delta S = 100{,}000 \times \frac{50 - 40}{40} = 25{,}000$ incremental shares.

#### Subsidiary Potential Shares

Potential shares of a subsidiary, joint venture, or associate that are convertible into the parent's ordinary shares or the subsidiary's own shares are included in the parent's diluted EPS in a way that reflects the parent's interest. The subsidiary's own diluted EPS is computed first, and the parent's share of that adjusted result enters the parent's numerator.

### Antidilution and the Order of Inclusion

An instrument is **antidilutive** if including it would increase EPS (or reduce loss per share). Antidilutive instruments are excluded from diluted EPS.

#### Control Number

Dilution is tested against **income (or loss) from continuing operations**, after preferred dividends. This is the "control number" (IAS 33.41; ASC 260-10-45-18). The result is then applied to total EPS and to every other reported per-share figure. If a discontinued operation changes the sign or size of the result, the antidilution test still follows continuing operations.

- If there is a **loss** from continuing operations, all potential shares are antidilutive, so diluted EPS equals basic EPS.

#### Incremental EPS and Ranking

For each instrument, compute:

$$\text{Incremental EPS} = \frac{\Delta N}{\Delta S}$$

Rank instruments from the **lowest** incremental EPS (most dilutive) to the highest. Include each in order, recompute EPS each time, and stop when adding the next instrument would increase EPS (IAS 33.44; ASC 260-10-45-17).

```mermaid
flowchart TD
    A["Compute basic EPS and the control number: income from continuing operations after preferred dividends"] --> B{"Is the control number a loss?"}
    B -- "Yes" --> C["All potential shares antidilutive. Diluted EPS equals basic EPS"]
    B -- "No" --> D["Identify potential shares: options, convertibles, contingent shares, put options"]
    D --> E["Compute incremental shares and numerator effect for each"]
    E --> F["Compute incremental EPS for each instrument"]
    F --> G["Rank from lowest to highest incremental EPS"]
    G --> H["Add the next instrument to numerator and denominator"]
    H --> I{"Does EPS fall, meaning the instrument is dilutive?"}
    I -- "Yes" --> J{"More instruments remaining?"}
    J -- "Yes" --> H
    J -- "No" --> K["Diluted EPS = last computed EPS"]
    I -- "No" --> L["Stop. Exclude this and remaining instruments as antidilutive"]
    L --> K
```

#### Worked Example: Diluted EPS with Four Potential Share Sources

Redwood Inc. (US GAAP, $ except shares).

- Net income is $9,600,000.
- Non-convertible cumulative preferred dividends are $300,000, and convertible preferred dividends are $300,000. Income available to ordinary shareholders is $9{,}600{,}000 - 600{,}000 = 9{,}000{,}000$.
- Weighted-average ordinary shares: 3,000,000.
- Basic EPS: $9{,}000{,}000 / 3{,}000{,}000 = \$3.00$.
- **Options:** 200,000 options at an exercise price of $30. Average market price is $40.
- **Convertible bonds:** $10,000,000 of 5% bonds issued at par before the year, convertible into 250,000 shares. The tax rate is 25%.
- **Convertible preferred:** dividends of $300,000, convertible into 150,000 shares.
- **Warrants:** 100,000 warrants at an exercise price of $45.

**Step 1: Incremental amounts.**

| Instrument | $\Delta N$ | $\Delta S$ | Incremental EPS |
| --- | --- | --- | --- |
| Options (TSM) | 0 | $200{,}000 - \frac{200{,}000 \times 30}{40} = 200{,}000 - 150{,}000 = 50{,}000$ | $0.00 |
| Convertible bonds | $500{,}000 \times (1 - 0.25) = 375{,}000$ | 250,000 | $1.50 |
| Convertible preferred | 300,000 | 150,000 | $2.00 |
| Warrants | 0 | 0 (exercise price above average price) | Excluded as antidilutive |

**Step 2: Sequential inclusion in rank order.**

| Step | Numerator | Denominator | EPS | Dilutive? |
| --- | --- | --- | --- | --- |
| Basic | 9,000,000 | 3,000,000 | $3.0000 |  |
| + Options | 9,000,000 | 3,050,000 | $2.9508 | Yes |
| + Convertible bonds | 9,375,000 | 3,300,000 | $2.8409 | Yes |
| + Convertible preferred | 9,675,000 | 3,450,000 | $2.8043 | Yes, as $2.00 is below the running $2.84 |

**Output:** diluted EPS is $2.80.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 300" role="img" aria-label="EPS by step, truncated axis">
<text x="280" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">EPS Path from Basic to Diluted (svg_diagram)</text>
<line x1="60" y1="250" x2="520" y2="250" stroke="currentColor" stroke-width="1" />
<rect x="90" y="90" width="80" height="160" fill="#4a90d9" />
<rect x="210" y="110" width="80" height="140" fill="#999999" />
<rect x="330" y="154" width="80" height="96" fill="#999999" />
<rect x="450" y="168" width="70" height="82" fill="#d9884a" />
<text x="130" y="84" text-anchor="middle" font-size="12" fill="currentColor">3.00</text>
<text x="250" y="104" text-anchor="middle" font-size="12" fill="currentColor">2.95</text>
<text x="370" y="148" text-anchor="middle" font-size="12" fill="currentColor">2.84</text>
<text x="485" y="162" text-anchor="middle" font-size="12" fill="currentColor">2.80</text>
<text x="130" y="270" text-anchor="middle" font-size="11" fill="currentColor">Basic</text>
<text x="250" y="270" text-anchor="middle" font-size="11" fill="currentColor">+ Options</text>
<text x="370" y="270" text-anchor="middle" font-size="11" fill="currentColor">+ Bonds</text>
<text x="485" y="270" text-anchor="middle" font-size="11" fill="currentColor">+ Conv. pref.</text>
<text x="280" y="292" text-anchor="middle" font-size="11" fill="currentColor">Vertical axis truncated at \$2.60 for visibility. Orange = diluted EPS</text>
</svg>

**Variation: an antidilutive instrument.** Suppose the convertible preferred converts into only 90,000 shares instead of 150,000.

- Incremental EPS is $300{,}000 / 90{,}000 = \$3.33$.
- The running EPS before this step is $2.84 (after options and bonds). Because $3.33 is higher than $2.84, adding the preferred would increase EPS.
- The preferred is antidilutive and excluded. Diluted EPS is $2.84.

**Conclusion:** instruments are tested in order of their incremental EPS, and each must reduce the running EPS to be included. The same instrument can be dilutive or antidilutive depending on the other instruments.

#### Worked Example: Treasury Stock Method with Quarterly Prices

An entity has 120,000 options at an exercise price of $25 and the following average market prices.

| Quarter | Average price | Incremental shares |
| --- | --- | --- |
| Q1 | $30 | $120{,}000 \times \frac{30 - 25}{30} = 20{,}000$ |
| Q2 | $20 | 0 (price below exercise price) |
| Q3 | $35 | $120{,}000 \times \frac{35 - 25}{35} = 34{,}286$ |
| Q4 | $40 | $120{,}000 \times \frac{40 - 25}{40} = 45{,}000$ |

- **US GAAP annual figure.** The TSM is applied each quarter, and the year-to-date incremental shares are the average of the quarterly amounts: $(20{,}000 + 0 + 34{,}286 + 45{,}000) / 4 = 24{,}821$.
- **Annual-average-price figure.** The average price for the year is $(30 + 20 + 35 + 40) / 4 = \$31.25$, so $120{,}000 \times \frac{31.25 - 25}{31.25} = 24{,}000$.

The two approaches differ by 821 shares. The Q2 loss of dilution is the reason the quarterly average is not identical to the annual computation. [Inference] Under IFRS, practice generally applies the average market price for the period (year-to-date in an interim report), so IFRS interim and annual results may differ from the US approach. Confirm against IAS 33 and IAS 34 for the specific facts.

#### Contingently Issuable Shares Example

A company acquires a business and agrees to issue 100,000 additional shares if the acquired business reports annual net income of at least $5,000,000.

| Case | Current-year acquired-business net income | Treatment |
| --- | --- | --- |
| A | $6,000,000 | Condition met at the end of the period, so 100,000 shares are included in diluted EPS (time-weighted from acquisition) |
| B | $3,000,000 | Condition not met, so excluded from diluted EPS |

The shares are never included in basic EPS until the condition is met and the shares are issuable.

### Presentation and Disclosure

| Requirement | IAS 33 | ASC 260 |
| --- | --- | --- |
| Face of the income statement | Basic and diluted EPS for profit or loss attributable to ordinary equity holders, and for continuing operations, with equal prominence for each class of ordinary shares (IAS 33.66) | Basic and diluted EPS (for entities with complex structures) for income from continuing operations and for net income, with equal prominence |
| Discontinued operations | Per-share amounts on the face or in the notes (IAS 33.68) | Per-share amounts on the face or in the notes |
| Losses | Presented, with the same treatment (negative EPS) | Presented |
| Reconciliation | Numerators and denominators for basic and diluted EPS, including the effect of each class of instrument (IAS 33.70) | Same, including the effect of preferred dividends (ASC 260-10-50-1) |
| Excluded instruments | Instruments that could dilute in future but were antidilutive in the period | Same, for the periods presented |
| Events after the period | Share transactions after the reporting date that would have materially changed the share count, without adjusting EPS (IAS 33.70(d)) | Similar disclosure of subsequent transactions |
| Additional per-share amounts | A different measure of profit may be presented in the notes with the IAS 33 denominator, and the basis must be disclosed (IAS 33.73) | Not permitted on the face of the income statement. [Inference] Securities rules restrict certain non-GAAP per-share measures. |
| Retroactive adjustment | Bonus issues, splits, and consolidations after the period but before authorization adjust per-share data, and this fact is disclosed (IAS 33.64) | Splits and stock dividends after the period but before issuance of statements adjust EPS, with disclosure |

[Unverified] IFRS 18 and its consequential amendments are effective for periods beginning on or after 1 January 2027. The effect of those amendments on the additional per-share measures permitted by IAS 33.73 should be confirmed against the issued text. [ey](https://www.ey.com/content/dam/ey-unified-site/ey-com/en-gl/technical/ifrs-technical-resources/documents/ey-gl-ifrs-apply-ifrs-18-updated-v2-04-2026.pdf)

### EPS in Interim Reports

- Interim EPS is computed on the interim period's own weighted-average shares, and year-to-date EPS is computed on year-to-date amounts. Quarterly EPS therefore generally does not sum to annual EPS.

**Example.** Net income is 12 in each quarter. Weighted-average shares are 10, 10, 12, and 16 in Q1 to Q4.

| Quarter | EPS |
| --- | --- |
| Q1 | $12 / 10 = 1.20$ |
| Q2 | $12 / 10 = 1.20$ |
| Q3 | $12 / 12 = 1.00$ |
| Q4 | $12 / 16 = 0.75$ |
| Sum | 4.15 |

The annual weighted-average shares are $(10 + 10 + 12 + 16) / 4 = 12$, so annual EPS is $48 / 12 = 4.00$, not 4.15. Dilution is also tested each period, so diluted EPS can diverge further.

### IAS 33 vs. ASC 260: Summary of Differences

| Topic | IAS 33 | ASC 260 |
| --- | --- | --- |
| Presentation when no potential shares exist | Basic and diluted both presented | Single presentation of basic EPS is permitted for simple capital structures |
| Assumed proceeds for share-based awards | Fair value of future services included in the exercise price (IAS 33.47A) | Unrecognized compensation cost included in assumed proceeds |
| Convertible instruments | If-converted method | If-converted method required after ASU 2020-06, including for instruments settled partly in cash |
| Cash or shares settlement | Presumption of share settlement (IAS 33.58) | Presumption of share settlement, with the rebuttal removed after ASU 2020-06 |
| Participating instruments | Participating instruments and two classes of ordinary shares are covered in the application guidance | Two-class method is required for participating securities, including unvested awards with non-forfeitable dividends |
| Contingently convertible instruments | Treated under the contingently issuable share rules | Included when dilutive regardless of market price triggers |
| Interim and year-to-date diluted shares | [Inference] Generally based on year-to-date average prices | Year-to-date incremental shares are the average of quarterly TSM amounts |
| Additional per-share measures | Permitted in the notes (IAS 33.73) | Not permitted on the face of the statements |
| Control number | Profit or loss from continuing operations attributable to the parent (IAS 33.41) | Income from continuing operations after preferred dividends |

**Conclusion:** the two frameworks are largely converged. They differ most in presentation for simple capital structures, share-based award proceeds, interim computations, and the permitted additional per-share measures.

### Forensic Accounting Perspective

EPS is a headline metric used in analyst targets and executive compensation, so it is a frequent target of manipulation. The indicators below are analytical heuristics. [Inference] They are based on commonly discussed patterns and do not by themselves prove misreporting.

#### Red Flags and Procedures

| Indicator | What it may signal | Forensic procedure |
| --- | --- | --- |
| EPS growth well above net income growth, driven by buybacks | Financial engineering to meet EPS targets | Decompose EPS growth into income and share count effects (below) |
| Buybacks timed to quarter-end or targeted to a threshold | EPS target management | Map repurchase dates and amounts to the EPS target and compensation plan |
| Diluted EPS very close to basic EPS despite large convertibles or awards | Understated dilution or misapplied antidilution | Rebuild the dilution schedule from the debt, equity, and share-based payment notes |
| Settlement terms changed to cash-only or capped | Moving instruments out of the diluted share count | Review amendments to convertible and warrant terms and the accounting basis |
| Share issuances or conversions just before period-end, or just after | Timing of the weighted average | Test weighting dates to legal issuance documents and registers |
| Contingent share conditions framed so they are never met at period end | Excluding contingent shares | Compare the conditions to the budget and actual performance as of the reporting date |
| Large accelerated share repurchase programs | Early weighting of the share reduction | Examine the contract's initial delivery and settlement timing |
| Retroactive adjustments omitted after a split or stock dividend | Overstated historical EPS growth | Verify that comparatives were restated for all bonus elements |
| Non-GAAP EPS growing much faster than GAAP EPS | Aggressive adjustments | Reconcile adjusted to reported EPS and test each reconciling item |
| Classification of preferred or participating awards changed | Avoiding the two-class allocation | Review the equity terms and the legal rights to dividends and losses |

#### Analytical Ratios

**EPS growth decomposition.** With $g_{NI}$ as the growth in the earnings numerator and $g_S$ as the growth in weighted shares:

$$g_{EPS} = \frac{1 + g_{NI}}{1 + g_{S}} - 1$$

**Dilution gap:**

$$\text{Dilution gap} = \frac{\text{Basic EPS} - \text{Diluted EPS}}{\text{Basic EPS}}$$

#### Worked Example: Buyback-Driven EPS Growth

A company has net income of $100 million and 50 million shares, so EPS is $2.00. It borrows $200 million at 5\% pre-tax (tax rate 25\%) and repurchases 5 million shares at $40.

- After-tax interest cost: $200 \times 0.05 \times (1 - 0.25) = \$7.5$ million.
- Net income after financing: $100 - 7.5 = \$92.5$ million.
- Shares after repurchase: $50 - 5 = 45$ million.
- New EPS: $92.5 / 45 = \$2.06$.

**Output**

- Net income growth: $92.5 / 100 - 1 = -7.5\%$.
- Share count growth: $45 / 50 - 1 = -10.0\%$.
- EPS growth: $\frac{1 - 0.075}{1 - 0.10} - 1 = \frac{0.925}{0.90} - 1 = 2.78\%$.

**Conclusion:** EPS rose by 2.78% although net income fell by 7.5%. A forensic reader looks at net income, cash flow, leverage, and return on capital alongside EPS, and at whether the buyback decision coincided with an EPS target.

#### Dilution Gap Example

A company reports basic EPS of $3.00 and diluted EPS of $2.80. The dilution gap is $(3.00 - 2.80) / 3.00 = 6.7\%$. If its notes show convertible debt and awards that, on a recomputation, yield diluted EPS of $2.60 (a gap of 13.3%), the reported dilution is understated and the share and numerator schedules need to be reconciled to the instruments' terms.

#### Evidence Sources

- Share registers and transfer agent reports, for issuance and repurchase dates.
- Board minutes approving buybacks, and broker confirmations.
- Instrument agreements for convertible debt, preferred shares, warrants, and equity awards.
- Share-based payment schedules showing unrecognized compensation cost and vesting conditions.
- Average market price data and the treasury stock method workpapers.
- Compensation plan documents with EPS-based targets.
- Earnings releases and reconciliations of adjusted EPS.

### Common Errors

- Using ending shares outstanding instead of the time-weighted average.
- Failing to restate prior-period EPS after a stock split, stock dividend, or bonus element in a rights issue.
- Deducting non-cumulative preferred dividends that were not declared, or omitting cumulative dividends that were not declared.
- Including options in the TSM when the exercise price exceeds the average market price.
- Forgetting the tax effect on the interest add-back for convertible debt.
- Applying the antidilution test to net income instead of income from continuing operations.
- Including potential shares in diluted EPS when there is a loss from continuing operations.
- Testing all instruments together rather than ranking by incremental EPS.
- Including contingently issuable shares whose conditions are not met at the end of the period.
- Adding quarterly EPS figures to obtain annual EPS.
- Ignoring participating securities and omitting the two-class allocation.
- Treating a purchased option or capped call as dilutive.

### Checkpoints

**Checkpoint 1.** A company has net income of $800,000, cumulative preferred dividends of $100,000 (not declared), and 350,000 weighted-average shares. What is basic EPS?

*Answer:* Cumulative dividends are deducted whether or not declared. Income available is $800{,}000 - 100{,}000 = 700{,}000$, so basic EPS is $700{,}000 / 350{,}000 = \$2.00$.

**Checkpoint 2.** Shares outstanding are 600,000 on 1 January. 120,000 shares are issued on 1 July. What is the weighted-average for the calendar year?

*Answer:* $600{,}000 + 120{,}000 \times \frac{6}{12} = 660{,}000$.

**Checkpoint 3.** 50,000 options have an exercise price of $20 and the average market price is $25. How many incremental shares does the TSM add?

*Answer:* $50{,}000 \times \frac{25 - 20}{25} = 10{,}000$.

**Checkpoint 4.** A convertible bond has annual interest of $80,000, a tax rate of 30%, and converts into 40,000 shares. What is its incremental EPS?

*Answer:* After-tax interest is $80{,}000 \times 0.70 = 56{,}000$, so incremental EPS is $56{,}000 / 40{,}000 = \$1.40$.

**Checkpoint 5.** Basic EPS is $2.00. An instrument has incremental EPS of $2.40. Is it included in diluted EPS?

*Answer:* No. Including it would increase EPS from $2.00 toward $2.40, so it is antidilutive.

**Checkpoint 6.** A company has a loss from continuing operations and a profit from a discontinued operation, and total net income is positive. Which figure is used for the antidilution test?

*Answer:* The loss from continuing operations is the control number. Potential shares are antidilutive, so diluted EPS equals basic EPS for each reported per-share figure.

**Checkpoint 7.** A 3-for-1 stock split occurs after the year-end but before the statements are issued. What happens to EPS?

*Answer:* Per-share data for all periods presented is retroactively adjusted for the split, and the fact is disclosed.

**Checkpoint 8.** Net income falls 4% and weighted shares fall 8%. What is the EPS growth?

*Answer:* $\frac{1 - 0.04}{1 - 0.08} - 1 = \frac{0.96}{0.92} - 1 = 4.35\%$.

### Next Steps

Apply the computation to a set of real filings.

1. Rebuild basic EPS from the income statement and the share roll-forward, and test weighting dates.
2. Build the diluted EPS schedule from the debt, equity, and share-based payment notes, with an incremental EPS ranking.
3. Compare the reported EPS reconciliation to the recomputed one, including the instruments excluded as antidilutive.
4. Decompose multi-year EPS growth into earnings growth and share count effects, and compare to cash flow and buyback disclosures.
5. Check the adoption timing of ASU 2025-12 and the effect of IFRS 18 on IAS 33 for the entity's reporting framework.

**Related Topics**

- Interim reporting and year-to-date EPS under IAS 34 and ASC 270
- Share-based payment accounting under IFRS 2 and ASC 718
- Convertible debt and compound financial instruments (IAS 32, ASC 470-20, ASU 2020-06)
- Accelerated share repurchase and treasury stock accounting
- Participating securities and the two-class method
- Rights issues and bonus elements
- Discontinued operations presentation
- Non-GAAP measures and adjusted EPS
- Executive compensation metrics tied to EPS
- Forensic analysis of share count and capital allocation