## IFRS 2 and ASC 718 Equity Settled and Cash Settled Awards


### Purpose and Scope

IFRS 2 *Share-based Payment* (IASB) and ASC 718 *Compensation, Stock Compensation* (FASB, US GAAP) both require an entity to recognize the cost of goods or services received in exchange for its own equity instruments, or for cash amounts based on the price or value of those instruments. The core accounting question is **classification**. An award is either:

- **Equity-settled:** the entity issues shares, options, or other equity instruments. Cost is measured once at grant date and credited to equity.
- **Cash-settled (liability-classified):** the entity pays cash, or other assets, based on the price or value of its shares (for example share appreciation rights, phantom shares, restricted stock units that settle in cash). Cost is accrued as a liability and remeasured to fair value until settlement.

**Scope boundaries (both frameworks):**

- IFRS 2 covers equity-settled, cash-settled, and choice-of-settlement transactions. It excludes business combinations (IFRS 3) and certain contracts to buy or sell non-financial items that fall within IAS 32 or IFRS 9.
- ASC 718 covers awards to employees. Since ASU 2018-07, equity-classified awards to nonemployees for goods or services are generally measured at grant-date fair value, aligning them with employee awards. Awards to customers follow separate revenue guidance (ASC 606), as amended by ASU 2019-08.
- Employee stock ownership plans, employee share purchase plans, and group (parent-to-subsidiary) arrangements fall within scope, subject to detailed conditions.

**Key Points**

- Classification drives everything: **fixed grant-date measurement** for equity-settled awards versus **ongoing remeasurement through profit or loss** for cash-settled awards.
- Total expense for an equity-settled award equals grant-date fair value multiplied by the number of awards that ultimately vest (with exceptions for market and non-vesting conditions).
- Total expense for a cash-settled award equals the cash ultimately paid, because the liability is trued up to settlement.

### Foundational Terminology

| Term | Meaning |
| --- | --- |
| **Grant date** | IFRS 2: the date the entity and counterparty agree to the arrangement (shared understanding of terms, with any required approval). ASC 718: the date of mutual understanding of the key terms, approval obtained, and the recipient begins to be affected by share price changes. |
| **Service inception date** | The date from which service begins to be rendered. It can precede the grant date. Expense is then accrued from service inception using an estimate of fair value, remeasured until the grant date is reached. |
| **Vesting period / requisite service period** | The period over which service (and other vesting conditions) must be satisfied. |
| **Service condition** | The counterparty must remain in service for a stated period. |
| **Performance condition** | Vesting depends on the entity's own operations or activities (for example revenue, EPS, an IPO). |
| **Market condition** | Vesting or exercisability depends on the share price or a share-price-linked measure (for example total shareholder return relative to peers). |
| **Non-vesting condition (IFRS 2)** | A condition that is neither a service nor a performance condition (for example an employee's obligation to keep contributing to a savings plan). ASC 718 has no separate label, but similar features affect classification or are reflected in fair value. |
| **Intrinsic value** | $\max(S - K, 0)$, where $S$ is the share price and $K$ is the exercise price. |
| **Fair value** | Value from an option-pricing model (Black-Scholes-Merton, lattice, or Monte Carlo) that includes time value. |

### Measurement Principles

**Equity-settled awards**

- IFRS 2 (employees): measure at the fair value of equity instruments at grant date. Do not remeasure afterward.
- IFRS 2 (non-employees): measure by reference to the fair value of the goods or services received. Only if that fair value cannot be estimated reliably, use the fair value of the equity instruments at the date the goods or services are received.
- ASC 718: grant-date fair value for both employees and (after ASU 2018-07) nonemployees. No remeasurement for equity-classified awards.
- If fair value cannot be reliably estimated, IFRS 2 requires intrinsic value, remeasured at each reporting date and at settlement. Under ASC 718, a nonpublic entity that cannot reasonably estimate expected volatility uses *calculated value* (volatility from a comparable industry index), and nonpublic entities may elect intrinsic value for liability awards.

**Cash-settled awards**

- IFRS 2: measure the liability at the fair value of the liability. Remeasure at each reporting date and at settlement, with changes in profit or loss.
- ASC 718: liability-classified awards are remeasured at fair value each reporting date through settlement. Nonpublic entities may make a policy election to use intrinsic value.

### Classification: Equity or Liability

```mermaid
flowchart TD
    A["Share-based payment arrangement"] --> B{"Cash or other assets payable based on share price or value?"}
    B -- "Yes, mandatory" --> L["Cash-settled: liability, remeasured to fair value each reporting date"]
    B -- "No, equity instruments only" --> E["Equity-settled: grant-date fair value, credit to equity, no remeasurement"]
    B -- "Settlement alternative exists" --> C{"Who chooses the settlement method?"}
    C -- "Counterparty chooses" --> CI["IFRS 2: compound instrument, split into liability and equity components. ASC 718: liability"]
    C -- "Entity chooses" --> EC{"Cash settlement substantive, probable, or consistent with past practice?"}
    EC -- "Yes" --> L
    EC -- "No" --> E
```

**IFRS 2 choice-of-settlement rules**

- **Counterparty has the choice:** the entity has granted a compound financial instrument. The liability component is measured first at fair value. The equity component is the residual (fair value of the whole instrument less the liability component). The liability is remeasured to settlement.
- **Entity has the choice:** the award is a liability if settlement in equity has no commercial substance, if the entity has a past practice or stated policy of settling in cash, or if the entity generally settles in cash when the counterparty asks. Otherwise it is equity-settled.

**ASC 718 classification triggers**

- An award is a liability if the holder can require cash settlement.
- An award with a settlement alternative at the entity's discretion is classified as a liability when the entity's practice or intent makes cash settlement probable.
- A puttable share, where the holder can require repurchase for cash, is a liability when the put is exercisable on terms that leave the holder without the risks and rewards of ownership for at least six months.
- Net share settlement (withholding shares to cover the holder's tax) keeps equity classification up to the maximum statutory tax rate in the relevant jurisdictions (ASU 2016-09). Withholding above that level causes liability classification.

**IFRS 2 net settlement for tax (2016 amendment, effective 2018):** an award with a net settlement feature for withholding tax obligations is classified as equity-settled in its entirety, if it would have been equity-settled without the net settlement feature.

### Equity-Settled Awards: Recognition Mechanics

**Basic formula (service condition only)**

$$E_t = N_t \times FV_g \times \frac{t}{T} - \sum_{i=1}^{t-1} E_i$$

where $E_t$ is expense in period $t$, $N_t$ is the best estimate of the number of awards expected to vest at the end of period $t$, $FV_g$ is the grant-date fair value per award, and $T$ is the total vesting period. The cumulative expense is credited to equity (typically a share-based payment reserve or additional paid-in capital).

**Journal entries (annual)**



```
Dr  Share-based payment expense (or asset, if capitalizable)
    Cr  Equity (share-based payment reserve / APIC)

On exercise:
Dr  Cash (exercise price received)
Dr  Equity reserve (cumulative recognized cost)
    Cr  Share capital / common stock and share premium / APIC
```

#### Effect of Vesting Conditions

| Condition | IFRS 2 treatment | ASC 718 treatment |
| --- | --- | --- |
| **Service** | Not in fair value. Adjust $N_t$ via estimated and actual forfeitures. | Not in fair value. Estimate forfeitures, or account for them as they occur (policy election). |
| **Non-market performance** | Not in fair value. Adjust $N_t$ for the best estimate of the outcome (true-up). | Not in fair value. Recognize cost only if achievement is *probable*, reassessed each period. |
| **Market** | Reflected in fair value (for example Monte Carlo). Expense recognized even if the market condition is never met, provided service and other non-market conditions are met. | Same: reflected in fair value. Cost is not reversed solely because the market condition fails. |
| **Non-vesting** | Reflected in fair value. Failure is treated as a cancellation, so the remaining expense is accelerated. | No separate category. Features are reflected in fair value or in classification analysis. |

**Forfeiture estimation difference.** IFRS 2 requires an estimate of expected forfeitures from the outset, revised as better information arises. ASC 718 (post-ASU 2016-09) lets the entity either estimate forfeitures or recognize them as they occur, as an accounting policy applied to all awards.

**Probability versus expectation.** ASC 718 uses "probable," a defined US GAAP threshold ("likely to occur"). IFRS 2 uses the best estimate of the number expected to vest. [Inference: in practice the thresholds can produce different recognition timing for performance-conditioned awards, but the degree of difference is judgment-dependent.]

#### Attribution Patterns

- **Cliff vesting:** recognize straight-line over the vesting period.
- **Graded vesting (IFRS 2):** treat each installment as a separate award with its own vesting period, which front-loads expense.
- **Graded vesting (ASC 718):** for awards with only service conditions, the entity may elect straight-line over the entire award, or graded (tranche by tranche). Under the straight-line election, cumulative cost at any date must be at least equal to the grant-date fair value of the portion already vested. For awards with performance conditions, each tranche is generally attributed separately.

**Awards vesting immediately.** Both frameworks expense the full grant-date fair value at grant date, since service is presumed rendered.

**Service before grant date.** If service begins before the grant date (approval still outstanding), estimate the fair value at each reporting date and accrue cost from service inception. When the grant date is reached, replace the estimate with the actual grant-date fair value and true up cumulatively.

### Equity-Settled Worked Example

**Example**

Entity grants 1,000 share options to each of 100 employees on 1 January 20X1. Vesting is a 3-year cliff on continued service. Grant-date fair value is $12 per option. Forfeiture estimates and actuals: end of 20X1 expects 85 employees to vest; end of 20X2 expects 88; at end of 20X3, 87 employees actually vest.

**Output**

| Year | Awards expected to vest ($N_t$) | Cumulative expense | Annual expense |
| --- | --- | --- | --- |
| 20X1 | 85,000 | 85,000 × $12 × 1/3 = $340,000 | $340,000 |
| 20X2 | 88,000 | 88,000 × $12 × 2/3 = $704,000 | $364,000 |
| 20X3 | 87,000 (actual) | 87,000 × $12 × 3/3 = $1,044,000 | $340,000 |

Total expense is $1,044,000, equal to actual vested options multiplied by grant-date fair value. No further expense arises after vesting, even if the options expire unexercised, because the credit stays in equity (the entity may transfer it between equity components).

### Equity-Settled Example: Market Condition

**Example**

Options vest after 3 years of service only if the entity's total shareholder return (TSR) exceeds a peer index. A Monte Carlo simulation, which models the TSR hurdle, produces a grant-date fair value of $7 per option (lower than an unconditional option's value, since the hurdle may not be met). 100 employees each receive 1,000 options and 90 remain through year 3.

**Output**

Expense is 90,000 × $7 = $630,000, recognized over three years. The TSR hurdle is **not** met, but the $630,000 expense **is not reversed**, because the market condition is embedded in fair value and service was rendered. Had the vesting condition instead been a non-market target (such as cumulative EPS), failure would have meant zero cumulative expense.

### Valuation Inputs

Fair value is generally estimated with a lattice (binomial) model, the Black-Scholes-Merton (BSM) closed form, or Monte Carlo simulation (for path-dependent features such as TSR). Inputs are:

- Exercise price $K$ and share price at measurement date $S_0$
- Expected term $T$ (accounts for the vesting period, expected early exercise, and post-vesting behavior)
- Expected volatility $\sigma$ (historical, implied, or blended; see valuation judgment below)
- Risk-free rate $r$ matched to the expected term
- Expected dividend yield $q$ (relevant when holders are not entitled to dividends during vesting)

$$C = S_0 e^{-qT} N(d_1) - K e^{-rT} N(d_2)$$



$$d_1 = \frac{\ln(S_0/K) + (r - q + \sigma^2/2)T}{\sigma\sqrt{T}}, \qquad d_2 = d_1 - \sigma\sqrt{T}$$

Valuation judgment points (both frameworks):

- **Reload features:** not included in the initial fair value. A reload grant is accounted for as a new award when granted.
- **Non-transferability and early exercise:** captured through a shortened expected term (BSM) or an early-exercise assumption (lattice), not through a separate marketability discount.
- **Expected term for "plain vanilla" options:** SEC staff guidance (SAB Topic 14, as amended by SAB 110) accepts a simplified method (midpoint of vesting and contractual term) where historical exercise data is insufficient. This is a US SEC registrant practice, not an IFRS 2 provision.

**Example (valuation script)**

```python
import math
from statistics import NormalDist

def bsm_call(S, K, T, r, sigma, q=0.0):
    N = NormalDist().cdf
    d1 = (math.log(S / K) + (r - q + 0.5 * sigma**2) * T) / (sigma * math.sqrt(T))
    d2 = d1 - sigma * math.sqrt(T)
    return S * math.exp(-q * T) * N(d1) - K * math.exp(-r * T) * N(d2)

# At-the-money option, 5-year expected term, 35% volatility
print(round(bsm_call(S=20, K=20, T=5, r=0.04, sigma=0.35, q=0.01), 2))
```

**Output**

The result is approximately 6.8 per option (illustrative; exact digits depend on the normal CDF implementation and rounding).

### Cash-Settled Awards: Recognition Mechanics

**Basic formula (service condition only)**

$$L_t = N_t \times FV_t \times \frac{t}{T}, \qquad E_t = L_t - L_{t-1} + P_t$$

where $L_t$ is the liability at the end of period $t$, $FV_t$ is the fair value per award at the reporting date, and $P_t$ is cash paid for awards settled during period $t$. After vesting, the liability continues to be remeasured to fair value until settlement, so $L_t = N_t \times FV_t$ for the outstanding awards (the fraction $t/T$ is capped at 1).

**Journal entries**



```
Each period:
Dr  Share-based payment expense
    Cr  Liability (accrued share-based compensation)

On settlement:
Dr  Liability (remeasured to settlement-date fair value)
    Cr  Cash
```

**Key accounting features**

- **Remeasurement flows through profit or loss:** share price increases raise expense, and decreases lower it. Cumulative expense can go negative in a period if value falls.
- **IFRS 2 fair value of the liability:** uses an option pricing model reflecting time value, not just intrinsic value, until settlement.
- **Vesting and non-vesting conditions in cash-settled awards (IFRS 2 2016 amendment):** accounted for on the same basis as equity-settled awards. Market conditions and non-vesting conditions are reflected in the fair value of the liability, and service and non-market performance conditions affect the number expected to vest.
- **ASC 718:** awards with performance conditions accrue cost only when achievement is probable. Cost is recognized at the fair value attributable to service rendered to date.

### Cash-Settled Worked Example

**Example**

Same population as the equity example, but the entity grants share appreciation rights (SARs) settled in cash. Each employee receives 1,000 SARs, with a 3-year cliff service condition. Per-SAR fair values at each reporting date: $14 (20X1), $16 (20X2), $18 (20X3). Expected vesters: 85 (20X1), 88 (20X2), 87 actual (20X3). All vested SARs are exercised at the end of 20X4, when fair value equals intrinsic value of $21 per SAR.

**Output**

| Year | Calculation | Liability at year-end | Annual expense |
| --- | --- | --- | --- |
| 20X1 | 85,000 × $14 × 1/3 | $396,667 | $396,667 |
| 20X2 | 88,000 × $16 × 2/3 | $938,667 | $542,000 |
| 20X3 | 87,000 × $18 × 3/3 | $1,566,000 | $627,333 |
| 20X4 | 87,000 × $21 = $1,827,000 cash paid; remeasure from $1,566,000 | $0 after payment | $261,000 |

Total expense is $1,827,000, equal to cash paid (87,000 × $21). Contrast this with the equity-settled option at $1,044,000: both are fixed at the end, but cash-settled cost follows the share price while equity-settled cost is frozen at grant.

**Example (reconciliation script)**

```python
def equity_settled(fv, awards_per_emp, est_vest_by_year, vest_years):
    prior, out = 0, []
    for yr, est in enumerate(est_vest_by_year, start=1):
        cumulative = est * awards_per_emp * fv * min(yr / vest_years, 1)
        out.append(round(cumulative - prior))
        prior = cumulative
    return out

def cash_settled(fv_by_year, est_vest_by_year, awards_per_emp,
                 vest_years, settlement_fv, settled_employees):
    prior, out = 0, []
    for yr, (f, est) in enumerate(zip(fv_by_year, est_vest_by_year), start=1):
        liability = est * awards_per_emp * f * min(yr / vest_years, 1)
        out.append(round(liability - prior))
        prior = liability
    out.append(round(settled_employees * awards_per_emp * settlement_fv - prior))
    return out

print(equity_settled(12, 1000, [85, 88, 87], 3))
print(cash_settled([14, 16, 18], [85, 88, 87], 1000, 3, 21, 87))
```

**Output**



```
[340000, 364000, 340000]
[396667, 542000, 627333, 261000]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img">
<title>Annual Expense: Equity-Settled vs Cash-Settled (svg_diagram)</title>
<rect width="640" height="340" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Annual Expense: Equity-Settled vs Cash-Settled (svg_diagram)</text>
<line x1="50" y1="260" x2="590" y2="260" stroke="#444444" stroke-width="1.5" />
<rect x="80" y="155" width="40" height="105" fill="#2b6cb0" />
<rect x="125" y="138" width="40" height="122" fill="#dd6b20" />
<text x="100" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">340k</text>
<text x="145" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">397k</text>
<text x="122" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">20X1</text>
<rect x="210" y="148" width="40" height="112" fill="#2b6cb0" />
<rect x="255" y="93" width="40" height="167" fill="#dd6b20" />
<text x="230" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">364k</text>
<text x="275" y="87" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">542k</text>
<text x="252" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">20X2</text>
<rect x="340" y="155" width="40" height="105" fill="#2b6cb0" />
<rect x="385" y="67" width="40" height="193" fill="#dd6b20" />
<text x="360" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">340k</text>
<text x="405" y="61" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">627k</text>
<text x="382" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">20X3</text>
<text x="490" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">0</text>
<rect x="515" y="180" width="40" height="80" fill="#dd6b20" />
<text x="535" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">261k</text>
<text x="512" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">20X4</text>
<rect x="200" y="305" width="14" height="14" fill="#2b6cb0" />
<text x="220" y="317" font-family="Arial, sans-serif" font-size="12" fill="#222222">Equity-settled options (total 1,044k)</text>
<rect x="200" y="325" width="14" height="14" fill="#dd6b20" />
<text x="220" y="337" font-family="Arial, sans-serif" font-size="12" fill="#222222">Cash-settled SARs (total 1,827k)</text>
</svg>

### Modifications, Cancellations, and Settlements

#### IFRS 2 Equity-Settled Modifications

- **Minimum cost principle:** the entity recognizes at least the grant-date fair value of the original award, unless the original vesting conditions (other than market conditions) were not met. This holds even if the modification is unfavorable.
- **Beneficial modifications:** recognize the **incremental fair value** (fair value of the modified instrument less fair value of the original, both measured at the modification date) over the remaining vesting period, or immediately if already vested.
- **Non-beneficial modifications:** ignore them. A reduction in the number of instruments granted is accounted for as a cancellation.
- **Cancellation or settlement during the vesting period:** treat as acceleration of vesting. Recognize immediately the amount that would otherwise have been recognized over the remainder of the vesting period.
- **Payments on cancellation:** payments up to the fair value of the instruments at the cancellation date are a deduction from equity. Any excess over that fair value is an expense.
- **Replacement awards:** if designated as replacing a cancelled award, treat as a modification of the original award.

#### ASC 718 Equity-Settled Modifications

The first question is whether modification accounting applies. Under ASU 2017-09, no modification accounting is needed if the fair value (or calculated or intrinsic value), vesting conditions, and equity or liability classification are all unchanged immediately before and after the change.

```mermaid
flowchart TD
    M["Award modified"] --> Q{"Fair value, vesting conditions or classification changed?"}
    Q -- "No" --> N["No modification accounting required"]
    Q -- "Yes" --> P{"Was the original award expected to vest, and is the modified award expected to vest?"}
    P -- "Probable to probable (Type I)" --> T1["Original cost continues. Add incremental fair value measured at modification date"]
    P -- "Probable to improbable (Type II)" --> T2["Original grant-date cost still recognized if original conditions were expected to be met. Modified award adds cost only if its conditions are met"]
    P -- "Improbable to probable (Type III)" --> T3["Original cost ignored. Recognize modification-date fair value of modified award over remaining service"]
    P -- "Improbable to improbable (Type IV)" --> T4["Original cost ignored. Cost recognized only if modified award vests"]
```

- **Repricing** (lowering the exercise price of underwater options) is a Type I modification when vesting is expected. Incremental cost is the difference in fair value immediately before and after repricing.
- **Cancellation without replacement:** accelerate recognition of any unrecognized grant-date cost. Cancellation with concurrent replacement award is treated as a modification of the original.
- **Repurchase of vested equity instruments:** payment up to the fair value at repurchase date reduces equity. Excess is additional compensation cost.

#### Modifications That Change Classification

| Scenario | IFRS 2 | ASC 718 |
| --- | --- | --- |
| **Cash-settled to equity-settled** | Derecognize the liability. Recognize equity at modification-date fair value (for the portion of service rendered). The difference is recognized immediately in profit or loss. Any further cost arises over the remaining vesting period. | Liability is remeasured at modification date and reclassified to equity. Subsequent cost is based on the modification-date fair value. |
| **Equity-settled to cash-settled** | Treat as repurchase. Derecognize equity and recognize the liability at fair value on modification date, with any excess of the liability over the equity recognized as expense. | Treated as a modification. A liability is recognized at fair value, and any excess over the equity reclassified is compensation cost. |

[Inference: because modification fact patterns are highly specific, the precise accounting in complex cases (for example when a cash-settled award is modified into one with a different vesting schedule) depends on the detailed terms and should be validated against the full text of the standard.]

### Income Taxes

Tax deductions for share-based payments often differ in timing and amount from book expense, because the deduction commonly depends on intrinsic value at exercise.

**ASC 718 (ASC 740 interaction)**

- A deferred tax asset (DTA) is recognized based on cumulative recognized compensation cost multiplied by the tax rate, for awards expected to generate a deduction.
- When the actual deduction differs from the cumulative book expense (at settlement or expiry), the **excess tax benefit or deficiency** is recognized in income tax expense in profit or loss (ASU 2016-09).

**IAS 12 (IFRS)**

- The DTA is based on the estimated future tax deduction (typically **intrinsic value at the reporting date**) attributable to services rendered to date.
- If the estimated deduction exceeds the cumulative remuneration expense, the tax effect of the excess is recognized directly in equity. Otherwise, all of the tax effect is recognized in profit or loss.

**Example**

Tax rate 25%. Using the equity-settled example at the end of 20X1: cumulative book expense is $340,000. Share price is $20 and exercise price is $15 (intrinsic value $5).

**Output**

| Framework | Calculation | DTA recognized |
| --- | --- | --- |
| ASC 718 | $340,000 × 25\% | $85,000 |
| IAS 12 | 85,000 options × $5 × 1/3 = $141,667 estimated deduction × 25% | $35,417 |

Under IAS 12 the estimated deduction ($141,667) is below the cumulative expense ($340,000), so the full DTA flows through profit or loss. The IFRS and US GAAP asset differ because IAS 12 is share-price-sensitive while ASC 718 is cost-based.

### Group Arrangements, Employer Taxes, and Earnings per Share

**Group share-based payment arrangements.** Under IFRS 2, a subsidiary that receives services accounts for the transaction as equity-settled if its parent settles the award in the parent's equity instruments, and as cash-settled if the subsidiary itself has the obligation to settle in cash. The parent (in its separate financial statements) recognizes an increase in its investment in the subsidiary. Under ASC 718, a subsidiary typically recognizes compensation cost with a corresponding credit to equity (capital contribution) when the parent grants the award.

**Employer payroll taxes.** Under ASC 718, employer payroll taxes on share-based payments are recognized when the obligating event occurs (generally at exercise or vest), not over the service period. Under IFRS, employer social charges on share-based awards are generally accounted for under IAS 19 and accrued over the vesting period, based on the intrinsic value, and remeasured. [Inference: practice and local statutes drive precise timing; jurisdictions differ.]

**Earnings per share.** Unvested and unexercised equity-settled options and unvested restricted shares are potentially dilutive. Under both IAS 33 and ASC 260, the treasury stock method is used for options, with the assumed proceeds including the unrecognized compensation cost (for ASC 260, the amount attributed to future service). Cash-settled awards generally do not affect the share count, though awards with a share settlement alternative may require assessment under the guidance for contracts settleable in shares or cash.

### Side-by-Side Comparison

| Area | IFRS 2 | ASC 718 |
| --- | --- | --- |
| **Equity-settled measurement** | Grant-date fair value of equity instruments (employees). | Grant-date fair value (employees and nonemployees). |
| **Forfeitures** | Estimate from inception and revise. | Policy election: estimate, or account as they occur. |
| **Graded vesting** | Each tranche is a separate award (front-loaded expense). | Straight-line or graded election for service-only awards. |
| **Performance conditions** | Best estimate of outcome (expected). | Recognize when achievement is probable. |
| **Market conditions** | In fair value. No reversal if not met. | Same. |
| **Non-vesting conditions** | In fair value. Failure is a cancellation (accelerated expense). | No separate category. |
| **Cash-settled measurement** | Fair value of liability, remeasured through settlement. | Fair value remeasured (nonpublic: policy election for intrinsic value). |
| **Choice of settlement (counterparty)** | Compound instrument: liability plus equity. | Liability. |
| **Tax withholding net settlement** | Equity-settled if otherwise equity-settled. | Equity up to maximum statutory rate. |
| **Unobservable fair value** | Intrinsic value, remeasured. | Calculated value (nonpublic) or intrinsic (policy election). |
| **Tax effects** | IAS 12 intrinsic-value based DTA, excess to equity. | Cost-based DTA, excess benefits and deficiencies to income tax expense. |
| **Presentation** | No prescribed line item. | Same expense line as cash compensation of the same employees (SEC guidance, SAB Topic 14.F). |

**Key Points**

- Cumulative equity-settled expense is anchored to grant date. Cash-settled expense is anchored to settlement.
- The two frameworks diverge most on forfeiture policy, graded vesting, performance thresholds, choice-of-settlement bifurcation, and tax accounting.

### Disclosure Requirements

Both frameworks require disclosure that lets users understand:

- **Nature and extent of arrangements:** description of each type (vesting requirements, maximum term, settlement method), number and weighted-average exercise prices for awards outstanding, granted, forfeited, exercised, and expired.
- **How fair value was determined:** model, inputs (volatility, expected term, dividends, risk-free rate), and how expected volatility and early exercise were incorporated.
- **Effect on financial statements:** total expense, with the portion from equity-settled and cash-settled awards (IFRS 2) or the total cost and tax benefit (ASC 718), plus the carrying amount of the liability and intrinsic value of vested liabilities at period end (IFRS 2).
- **Modifications:** the explanation, incremental fair value, and how it was measured.
- **Unrecognized cost:** under ASC 718, total unrecognized compensation cost and the weighted-average period for recognition.

### Forensic Accounting Perspective

Share-based payments are a recurring source of earnings management and misreporting because the measurement depends on several subjective estimates. Forensic reviewers examine the following.

**Common manipulation and error patterns**

- **Option backdating and "spring-loading":** selecting a grant date at a share price low point (backdating) or granting just before positive news (spring-loading). Backdating led to restatements and enforcement actions in the mid-2000s. Backdated grants with an in-the-money exercise price carry intrinsic value not recorded as expense.
- **Grant-date definition abuse:** treating awards as granted before approval or mutual understanding, to lock in a lower fair value.
- **Valuation input manipulation:** understating expected volatility or expected term lowers fair value and expense. Both are judgmental, with limited external verification.
- **Forfeiture and performance-probability estimates:** aggressive forfeiture assumptions (IFRS 2 and ASC 718 with estimation election), or overly optimistic or pessimistic assessments of performance conditions, shift expense between periods. Frequent large true-ups are a red flag.
- **Classification games:** structuring awards to be equity-classified to avoid mark-to-market volatility, for example through discretionary settlement language that is not substantive.
- **Under-accrued liabilities:** failing to remeasure cash-settled awards when the share price rises, or using stale fair values.
- **Non-GAAP add-back:** excluding share-based compensation from adjusted earnings, which can mask the true cost of compensation, particularly when paired with large share repurchases that offset dilution.
- **Unrecognized modifications:** repricing or extending terms informally, outside the formal modification accounting process.

**Forensic procedures and analytics**

- **Grant timing analysis:** compare grant dates against share price patterns and the timing of material non-public information releases. For US issuers, insider grant reporting on Form 4 (due within two business days) provides a data trail.
- **Volatility and term benchmarking:** compare the entity's inputs against implied volatility, peer data, and its own historical exercise behavior.
- **Rollforward testing:** reconcile awards outstanding (beginning, granted, exercised, forfeited, expired, ending) and recompute expense using the model.
- **Liability recomputation:** for cash-settled awards, recompute the liability at each reporting date from the observable share price and test the settlement amounts.
- **True-up pattern analysis:** examine quarter-end changes in forfeiture or probability estimates for consistency with the earnings target.
- **Dilution reconciliation:** compare SBC expense, EPS dilution, and buyback activity to assess offsetting.
- **Approval and documentation review:** board or compensation committee minutes, approval dates, and communication of terms to recipients, tested against the stated grant date.

### Practical Implementation Checklist

1. **Inventory every arrangement:** award type, counterparties, vesting conditions, settlement terms, and any cash or share alternatives.
2. **Determine the grant date** and, if service starts earlier, the service inception date.
3. **Classify** each award as equity-settled, cash-settled, or compound (IFRS 2), by working through settlement terms, net settlement features, put rights, and past practice.
4. **Select a valuation model** and document the inputs (expected term, volatility, dividends, risk-free rate) and their support.
5. **Set policies:** forfeiture approach (ASC 718), attribution method for graded awards, and measurement basis for nonpublic entity liability awards.
6. **Compute the expense schedule** with explicit treatment of service, performance, market, and non-vesting conditions.
7. **Remeasure liability awards** at each reporting date and at settlement, with the movement in profit or loss.
8. **Track modifications and cancellations** through a formal approval process, and compute incremental fair value on each change.
9. **Account for tax** (DTA, excess tax benefits or deficiencies, or IAS 12 intrinsic-value-based calculation).
10. **Prepare disclosures** and reconcile awards rollforward to the accounting records.

**Conclusion**

IFRS 2 and ASC 718 share a common architecture: classify the award, measure fair value, and recognize cost over the service period. They differ in the details of forfeiture estimation, attribution, performance thresholds, settlement-choice accounting, and tax effects. Equity-settled awards fix expense at grant-date fair value (adjusted only for service and non-market performance outcomes), while cash-settled awards track the share price until paid. Because grant-date definition, valuation inputs, and probability judgments are subjective, they are also the focus areas for forensic review.

**Related Topics**

- Compound financial instruments and split accounting of liability and equity components
- Employee stock ownership plans and employee share purchase plans
- Restricted stock units, performance share units, and phantom equity
- Lattice and Monte Carlo option valuation techniques
- Diluted earnings per share and the treasury stock method for share-based awards
- Deferred taxes on share-based payments (IAS 12 and ASC 740)
- Option backdating investigations and enforcement case studies
- Non-GAAP adjustments for share-based compensation
- Business combination replacement awards (IFRS 3 and ASC 805)
- Share-based payments in group and push-down accounting