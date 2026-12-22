## Treasury Stock, If Converted, and Two Class Methods


### Overview and Scope

Earnings per share (EPS) reporting under US GAAP (FASB ASC 260, *Earnings Per Share*) and IFRS (IAS 33) requires public entities to present basic and diluted EPS. Three computational techniques do most of the work in the diluted calculation:

| Method | Primary Application | Core Idea |
| --- | --- | --- |
| Treasury stock method (TSM) | Options, warrants, nonvested share-based awards (RSUs, restricted stock), purchased and written options on own stock | Assumed exercise proceeds are used to repurchase shares at the average market price, so only the net new shares are dilutive |
| If-converted method | Convertible debt, convertible preferred stock | Assume conversion at the start of the period (or issuance, if later); remove the related interest or dividends from the numerator and add the shares to the denominator |
| Two-class method | Participating securities and multiple classes of common stock | Allocate earnings between common stock and participating securities based on their contractual rights to dividends and undistributed earnings |

**Key Points**

- Diluted EPS must never be higher than basic EPS. Securities that would increase EPS (or reduce a loss per share) are antidilutive and are excluded.
- Methods are combined in a specific sequence, ordered by incremental EPS effect, to produce the most dilutive result.
- Guidance changed materially with ASU 2020-06, which removed the treasury stock method for convertible instruments and requires the if-converted method.
- Behavior and effective dates described here reflect US GAAP as generally codified. Confirm against the current Codification and the entity's adoption status of recent ASUs.

### Foundational Refresher

**Basic EPS** divides income available to common shareholders by the weighted-average number of common shares outstanding:

$$\text{Basic EPS} = \frac{NI - D_{pref}}{W_{common}}$$

Here $NI$ is net income, $D_{pref}$ is dividends declared on noncumulative preferred stock plus dividends accumulated on cumulative preferred stock (whether or not declared), and $W_{common}$ is weighted-average common shares outstanding.

**Potential common shares** are securities or contracts that may entitle the holder to obtain common stock. Examples are options, warrants, convertible securities, and contingently issuable shares.

**Diluted EPS** adjusts the numerator and denominator for the effect of all dilutive potential common shares:

$$\text{Diluted EPS} = \frac{NI - D_{pref} + \text{numerator add-backs}}{W_{common} + \text{incremental shares}}$$

**Control number:** Dilution is tested against income from continuing operations (after preferred dividends). If a securities issue is dilutive for that figure, the same shares are included in all other EPS computations (net income, discontinued operations), even if those are antidilutive. If income from continuing operations is a loss, all potential common shares are antidilutive and diluted EPS equals basic EPS.

### Treasury Stock Method

#### Concept

The treasury stock method assumes that holders exercise in-the-money options or warrants at the start of the period (or at issuance, if later). The entity then uses the assumed proceeds to repurchase common shares at the **average market price** for the period. The difference between shares issued and shares repurchased is the incremental dilutive share count.

$$\text{Incremental shares} = N - \frac{N \times K}{P_{avg}} = N\left(1 - \frac{K}{P_{avg}}\right)$$

- $N$ = number of options or warrants outstanding
- $K$ = exercise price (plus other assumed proceeds, defined below)
- $P_{avg}$ = average market price of common stock during the period

If $K \geq P_{avg}$, the instrument is out of the money, the result is zero or negative, and the instrument is antidilutive and excluded.

#### Assumed Proceeds

| Component | Included in Assumed Proceeds? |
| --- | --- |
| Exercise price paid by holder | Yes |
| Average unrecognized compensation cost for the award (share-based payments) | Yes |
| Excess tax benefits or deficiencies from settlement | No (after ASU 2016-09, tax effects are excluded from assumed proceeds) |

#### Applying the Method to Different Instruments

- **Stock options and warrants:** Use the formula above. Options are dilutive only when the average market price exceeds exercise price (plus unrecognized compensation per option, for share-based awards).
- **Restricted stock units and nonvested restricted stock:** With no exercise price, the assumed proceeds are the average unrecognized compensation cost. Nonvested shares are excluded from basic EPS until vesting (unless they are participating securities, see the two-class section).
- **Employee stock purchase plans:** Treated as options. The assumed proceeds are the purchase price, and the dilution depends on the average price relative to the discounted purchase price.
- **Purchased options on own stock (calls, put-protect):** Always antidilutive and never included.
- **Written put options on own stock (reverse treasury stock method):** If the strike price exceeds the average market price, assume the entity issues enough shares at market price to raise the cash needed to satisfy the put. The incremental shares are

$$\text{Incremental shares} = N\left(\frac{K}{P_{avg}} - 1\right)$$

- **Contingently issuable shares (performance or market conditions):** Included in diluted EPS only if the conditions would be met assuming the end of the reporting period were the end of the contingency period.
- **Options exercised or forfeited during the period:** Shares issued on exercise are weighted from the exercise date in the basic denominator. Before the exercise date, the incremental shares under the treasury stock method are included in the diluted denominator, weighted for that portion of the period.

#### Interim and Year-to-Date Computation

For year-to-date diluted EPS, the number of incremental shares included under the treasury stock method equals the **weighted average of the incremental shares computed separately for each interim period**. It is not computed using the year-to-date average price.

**Example: Quarterly Averaging**

A company has 100,000 options with a $20 exercise price. Average market prices by quarter are $25, $30, $16, and $40.

| Quarter | Avg Price | Computation | Incremental Shares |
| --- | --- | --- | --- |
| Q1 | $25 | $100{,}000 \times (1 - 20/25)$ | 20,000 |
| Q2 | $30 | $100{,}000 \times (1 - 20/30)$ | 33,333 |
| Q3 | $16 | Out of the money, antidilutive | 0 |
| Q4 | $40 | $100{,}000 \times (1 - 20/40)$ | 50,000 |

$$\text{Annual incremental shares} = \frac{20{,}000 + 33{,}333 + 0 + 50{,}000}{4} \approx 25{,}833$$

**Output**

Using the annual average price of $27.75 would produce $100{,}000 \times (1 - 20/27.75) \approx 27{,}928$ shares, which is not the required result. The required answer is approximately 25,833 incremental shares.

**Example: Options Exercised During the Year**

60,000 options (exercise price $20) are exercised on April 1. The average market price from January 1 to March 31 is $30.

- Incremental shares before exercise: $60{,}000 \times (1 - 20/30) = 20{,}000$, weighted $3/12$, giving 5,000 shares
- Shares issued on exercise: 60,000, weighted $9/12$, giving 45,000 shares (also included in basic EPS)

**Output**

| Denominator | Effect |
| --- | --- |
| Basic EPS | +45,000 weighted shares |
| Diluted EPS | +50,000 weighted shares (45,000 + 5,000) |

**Example: Restricted Stock Units with Unrecognized Compensation**

50,000 RSUs are outstanding all year. Unrecognized compensation was $1,200,000 at the start and $600,000 at the end, so the average is approximately $900,000. The average market price is $30.

$$\text{Shares repurchased} = \frac{900{,}000}{30} = 30{,}000$$



$$\text{Incremental shares} = 50{,}000 - 30{,}000 = 20{,}000$$

**Output**

20,000 shares are added to the diluted denominator. Basic EPS includes none of the unvested units.

**Example: Written Put (Reverse Treasury Stock Method)**

The entity has written 10,000 puts at a $50 strike. The average market price is $40.

$$\text{Shares issued to raise cash} = \frac{10{,}000 \times 50}{40} = 12{,}500$$



$$\text{Incremental shares} = 12{,}500 - 10{,}000 = 2{,}500$$

#### Treasury Stock Method with Share-Based Compensation: Per-Option Proceeds

If each option has an exercise price of $20 and average unrecognized compensation of $5 per option, assumed proceeds are $25 per option. At an average price of $30:

$$100{,}000 \times \left(1 - \frac{25}{30}\right) \approx 16{,}667 \text{ shares}$$

### If-Converted Method

#### Concept

For convertible securities, assume conversion at the **beginning of the period** (or at the issuance date, if later). Then:

1. **Numerator:** Add back the after-tax effect of interest (debt) or the preferred dividends (preferred stock) that were deducted to compute basic EPS.
2. **Denominator:** Add the number of common shares issuable on conversion, weighted for the portion of the period the security was outstanding.

#### Convertible Debt

$$\text{Numerator add-back} = \text{Interest expense (incl. discount/premium and issue cost amortization)} \times (1 - t)$$



$$\text{Incremental shares} = \frac{\text{Face value}}{\text{Conversion price}} \times \text{weighting}$$

Adjust for any other nondiscretionary items tied to income (profit-sharing, royalties) that would change on conversion. Capitalized interest is considered according to how it affects reported income.

**Example: Convertible Bond Issued Mid-Year**

$1,000,000 of 6\% convertible bonds issued October 1, convertible at 25 shares per $1,000 of face. Tax rate is 21%.

- Interest for the period: $1{,}000{,}000 \times 6\% \times 3/12 = 15{,}000$
- After-tax add-back: $15{,}000 \times (1 - 0.21) = 11{,}850$
- Incremental shares: $25{,}000 \times 3/12 = 6{,}250$
- Incremental EPS of the security: $11{,}850 / 6{,}250 \approx 1.90$

#### Convertible Preferred Stock

For convertible preferred stock, add back the dividends deducted in computing basic EPS (declared for noncumulative; accumulated for cumulative). There is no tax effect, because preferred dividends are not tax deductible. Add the shares issuable on conversion to the denominator.

#### ASU 2020-06 Changes to Convertible Instruments

[Version-dependent] ASU 2020-06 (effective for fiscal years beginning after December 15, 2021 for public business entities other than smaller reporting companies, and after December 15, 2023 for all others, with earlier adoption permitted) changed diluted EPS for convertible instruments:

- The **if-converted method is required** for convertible instruments. The treasury stock method is no longer permitted for them, including contingently convertible instruments.
- Instruments that may be settled in **cash or shares** are presumed to be settled in shares for diluted EPS (the entity can no longer rebut the presumption based on stated intent or past practice).
- For instruments that **require cash settlement of principal** with the conversion spread settled in shares, the numerator is not adjusted for interest, and the denominator includes only the shares attributable to the spread.
- Contingently convertible instruments are included when the contingency is satisfied as of the end of the period. The market price trigger is no longer ignored once the instrument is outstanding and the contingency is met.
- Entities disclose the transition method used (modified retrospective or full retrospective).

**Example: Cash-Settled Principal with Share-Settled Spread**

$10,000,000 of notes convertible at a $50 conversion price (200,000 shares). Principal must be paid in cash. The average share price is $60.

$$\text{Conversion value} = 200{,}000 \times 60 = 12{,}000{,}000$$



$$\text{Spread} = 12{,}000{,}000 - 10{,}000{,}000 = 2{,}000{,}000$$



$$\text{Incremental shares} = \frac{2{,}000{,}000}{60} \approx 33{,}333$$

**Output**

33,333 shares enter the diluted denominator and no interest add-back is made, because the principal remains a cash obligation.

#### Contingently Issuable Shares

Shares issuable upon satisfaction of conditions (earnings targets, market price targets, acquisition earn-outs) are included in diluted EPS only if the condition would be satisfied if the end of the reporting period were the end of the contingency period. If the contingency is not met at period end, the shares are excluded.

### Two-Class Method

#### When It Applies

The two-class method is required when an entity has:

- **Participating securities:** instruments that entitle holders to share in dividends or undistributed earnings with common stock. Examples are participating preferred stock, convertible participating preferred stock, and unvested share-based awards with **nonforfeitable** rights to dividends or dividend equivalents (whether paid or unpaid).
- **Multiple classes of common stock** (for example, Class A and Class B) with different dividend rights or residual claims.

Unvested awards whose dividend rights are **forfeitable** if the award does not vest are not participating securities.

#### Computation Steps

1. Compute income available to common stockholders (net income less dividends on nonparticipating preferred stock, plus adjustments such as the excess of consideration over carrying amount on preferred redemptions).
2. Subtract dividends declared (or accumulated) for common stock and for participating securities in the period.
3. Allocate the **undistributed earnings** to common stock and participating securities according to their contractual participation rights (typically proportional to as-converted or weighted-average shares).
4. Add each class's dividends back to its allocated undistributed earnings, and divide by that class's weighted-average shares.

$$U = NI - D_{pref,nonpart} - D_{common} - D_{participating}$$



$$\text{EPS}_{common} = \frac{D_{common} + U \times s_{common}}{W_{common}}$$

where $s_{common}$ is the common stock's share of the participation base.

**Losses:** A net loss is allocated to a participating security only if the holder has a contractual obligation to share in the losses. Most participating preferred stock and unvested awards do not, so the full loss is attributed to common stock.

#### Example 1: Unvested Restricted Stock with Nonforfeitable Dividends

- Net income: $1,200,000
- Weighted common shares: 900,000
- Unvested restricted shares (participating): 100,000
- Dividends declared: $0.50 per share on all shares, giving $450,000 (common) and $50,000 (restricted)

Undistributed earnings: $1{,}200{,}000 - 500{,}000 = 700{,}000$

| Class | Dividends | Undistributed Share | Total | Weighted Shares | EPS |
| --- | --- | --- | --- | --- | --- |
| Common | 450,000 | $700{,}000 \times 90\% = 630{,}000$ | 1,080,000 | 900,000 | $1.20 |
| Participating restricted | 50,000 | $700{,}000 \times 10\% = 70{,}000$ | 120,000 | 100,000 | $1.20 |

**Output**

Because both classes have identical rights, basic EPS is $1.20 for each. The common stock denominator excludes the participating restricted shares, and the shares absorb their portion of earnings in the numerator.

#### Example 2: Participating Convertible Preferred Stock

- Net income: $2,000,000
- Common weighted shares: 1,000,000
- Participating preferred: 50,000 shares, fixed dividend of $10 per share ($500,000), then participates with common on an as-converted basis (each preferred share converts into 4 common shares, so 200,000 as-converted shares)
- Common dividends declared: $0.50 per share, giving $500,000
- Participation dividend to preferred: $200{,}000 \times 0.50 = 100{,}000$

Total dividends: $500{,}000 + 500{,}000 + 100{,}000 = 1{,}100{,}000$

Undistributed earnings: $2{,}000{,}000 - 1{,}100{,}000 = 900{,}000$

Participation base: $1{,}000{,}000 + 200{,}000 = 1{,}200{,}000$ as-converted shares, so common receives $5/6$ and preferred receives $1/6$.

| Class | Dividends | Undistributed Allocation | Total Earnings | EPS |
| --- | --- | --- | --- | --- |
| Common | 500,000 | 750,000 | 1,250,000 | $1.25 per share |
| Participating preferred | 600,000 | 150,000 | 750,000 | $15.00 per preferred share |

**Output**

Basic EPS for common stock is $1.25. The allocations sum to $2,000,000 of net income, which verifies the computation.

#### Diluted EPS under the Two-Class Method

For convertible participating securities, diluted EPS for common stock is computed using whichever of the following is **more dilutive** (lower EPS):

- The two-class method (participating allocation without conversion), or
- The if-converted method (assume conversion, remove the allocation to that security).

Other dilutive instruments (options under treasury stock method, convertible debt under if-converted) are added to the common denominator, and the allocation of undistributed earnings is recomputed to reflect them. [Version-dependent] Detailed mechanics for allocating undistributed earnings when both participating securities and other dilutive securities exist vary by instrument terms. Follow the participation terms in the governing documents.

### Antidilution Ranking and Sequencing

Diluted EPS is built by adding potential common shares in order of their **incremental EPS** (smallest first), recomputing diluted EPS after each addition, and stopping when the next security would raise EPS:

$$\text{Incremental EPS} = \frac{\text{Numerator add-back (after tax)}}{\text{Incremental shares}}$$

Options and warrants under TSM have a zero numerator effect, so their incremental EPS is zero and they are added first.

```mermaid
flowchart TD
    A[Start: Income from continuing operations after preferred dividends] --> B{Income positive?}
    B -- No --> C[All potential shares antidilutive: Diluted EPS = Basic EPS]
    B -- Yes --> D[Identify participating securities]
    D --> E{Any participating securities or multiple common classes?}
    E -- Yes --> F[Apply two-class method to allocate earnings]
    E -- No --> G[Compute basic EPS directly]
    F --> H[Compute basic EPS per class]
    G --> I[List potential common shares]
    H --> I
    I --> J[Compute incremental shares: TSM for options/RSUs, if-converted for convertibles]
    J --> K[Rank by incremental EPS, lowest first]
    K --> L[Add each security and recompute diluted EPS]
    L --> M{Does EPS fall?}
    M -- Yes --> N[Keep security as dilutive; test next]
    N --> L
    M -- No --> O[Exclude remaining securities as antidilutive]
    O --> P[Report diluted EPS and disclose antidilutive securities]
```

### Comprehensive Worked Example

**Facts for the year**

- Net income: $5,400,000 (no discontinued operations, so net income equals income from continuing operations)
- Weighted-average common shares: 2,000,000
- Nonconvertible Series A preferred dividends: $120,000
- Convertible Series B preferred: 20,000 shares, $4 per share dividend ($80,000), convertible into 2 common shares each (40,000 shares)
- Options: 100,000 outstanding, exercise price $30, average market price $50
- 5% convertible bonds: $2,000,000 face outstanding all year, after-tax interest add-back of $75,000 ($100,000 interest at a 25% tax rate), convertible into 80,000 shares

**Basic EPS**

$$\text{Numerator} = 5{,}400{,}000 - 120{,}000 - 80{,}000 = 5{,}200{,}000$$



$$\text{Basic EPS} = \frac{5{,}200{,}000}{2{,}000{,}000} = 2.60$$

**Incremental shares**

- Options (TSM): $100{,}000 \times (1 - 30/50) = 40{,}000$ shares, incremental EPS $= 0$
- Convertible bonds: 80,000 shares, incremental EPS $= 75{,}000/80{,}000 = 0.9375$
- Convertible preferred: 40,000 shares, incremental EPS $= 80{,}000/40{,}000 = 2.00$

**Sequential build**

| Step | Security Added | Numerator | Denominator | EPS | Dilutive? |
| --- | --- | --- | --- | --- | --- |
| 0 | Basic | 5,200,000 | 2,000,000 | $2.6000 | n/a |
| 1 | Options | 5,200,000 | 2,040,000 | $2.5490 | Yes |
| 2 | Convertible bonds | 5,275,000 | 2,120,000 | $2.4882 | Yes |
| 3 | Convertible preferred | 5,355,000 | 2,160,000 | $2.4792 | Yes (2.00 < 2.4882) |

**Output**

Diluted EPS is approximately $2.48 versus basic EPS of $2.60.

### IFRS Comparison (IAS 33)

| Topic | US GAAP (ASC 260) | IFRS (IAS 33) |
| --- | --- | --- |
| Control number | Income from continuing operations (after preferred dividends) | Profit or loss from continuing operations attributable to the parent's ordinary equity holders |
| Options and warrants | Treasury stock method with average market price | Same incremental share logic: shares issued for no consideration are the dilutive element |
| Unrecognized compensation in assumed proceeds | Included | The fair value of goods or services to be supplied is included in the exercise price |
| Convertible instruments | If-converted method required (post ASU 2020-06) | If-converted method |
| Participating instruments | Two-class method | Profit is adjusted for participating instruments; the standard does not use the two-class label |
| Ranking | By incremental EPS, lowest first | Most dilutive to least dilutive (IAS 33.44); antidilution test per IAS 33.41 |
| Interim averaging of incremental shares | Weighted average of quarterly TSM computations | Computed for the cumulative period, and not averaged quarter by quarter |

[Inference] Practical differences can exist for entities with complex settlement features. Consult the standard text for specific instruments.

### Forensic Accounting Perspective

EPS is a headline metric that drives compensation, analyst expectations, and debt covenants, so denominator and numerator manipulation is a recurring risk area.

**Red Flags**

- Average share price used in the treasury stock method that deviates from a recomputation using daily or monthly price data
- Unexplained share repurchases timed near period end to reduce the weighted-average share count
- Participating securities (for example RSUs with dividend equivalents) not treated under the two-class method
- Convertible debt classified or structured so that dilution is avoided (net share settlement or cash settlement terms that do not match the contract)
- Antidilutive securities excluded without a documented ranking schedule
- Unrecognized compensation balances in TSM that do not reconcile to the share-based compensation roll-forward
- Contingently issuable shares (earn-outs, performance awards) omitted although the conditions were met at period end
- Quarterly diluted EPS that does not reconcile to the year-to-date figure under the required averaging rule

**Audit and Investigation Procedures**

1. Recompute weighted-average shares from the share register or transfer agent records.
2. Obtain equity plan documents, indentures, and preferred stock terms to confirm conversion ratios, settlement methods, and dividend participation rights.
3. Recompute the treasury stock method using independent price data, quarter by quarter.
4. Reconcile unrecognized compensation to the stock compensation footnote.
5. Rebuild the antidilution ranking schedule and test each security.
6. Compare the EPS reconciliation footnote to the underlying computations, including the disclosure of antidilutive securities excluded.
7. Test sensitivity: quantify how much EPS changes if the average price, conversion assumption, or participating classification is adjusted.

**Conclusion**

Treasury stock, if-converted, and two-class methods work as a coordinated framework. The two-class method allocates earnings to participating securities, the treasury stock method measures net dilution from options and awards, and the if-converted method captures convertible securities. The antidilution sequence then determines which instruments enter the final diluted EPS. Understanding the mechanics and the governing contract terms is essential for preparers, auditors, and forensic examiners.

**Related Topics**

- Weighted-average share computation for stock splits, stock dividends, and repurchases
- Contingently issuable shares and earn-out arrangements
- Share-based payment accounting and unrecognized compensation cost
- Convertible debt accounting and embedded derivative analysis
- Preferred stock redemption and induced conversion adjustments to EPS
- EPS disclosure requirements and reconciliation of numerators and denominators
- Interim period EPS computations and restatement of prior-period EPS
- Forensic analysis of earnings management and share count manipulation