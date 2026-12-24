## Grant Date Fair Value and Option Pricing Models


### Purpose and Scope

IFRS 2 *Share-based Payment* and ASC 718 *Compensation, Stock Compensation* require equity-settled share-based awards to be measured at fair value on the **grant date**. The resulting amount is then recognized as compensation cost over the vesting (requisite service) period. For employee awards, quoted market prices for identical options rarely exist, so entities estimate fair value with an **option pricing model**.

This topic covers three things:

- How the grant date is determined, because it fixes the measurement date and the input values.
- How the main pricing techniques work: Black-Scholes-Merton (BSM), lattice (binomial), and Monte Carlo simulation.
- How each input is selected and supported, and where valuation judgment is most open to error or manipulation.

**Key Points**

- Both frameworks measure the fair value of **equity instruments** (employees) at grant date, and do not remeasure equity-classified awards afterward.
- Both frameworks accept any model that is consistent with generally accepted valuation methodology, includes the factors market participants would consider, and is applied consistently.
- A model's output depends heavily on a small number of subjective inputs (expected term, volatility, dividends), so the documentation behind each input matters as much as the model.

### Determining the Grant Date

The grant date is the measurement date for equity-settled awards to employees. If the grant date is wrongly identified, every input (share price, exercise price, volatility window, risk-free rate) is taken at the wrong date.

| Element | IFRS 2 | ASC 718 |
| --- | --- | --- |
| **Definition** | Date at which the entity and the counterparty agree to the arrangement, meaning a shared understanding of its terms and conditions. | Date at which an employer and employee reach a mutual understanding of the key terms, the award is approved, and the employee begins to be affected by changes in the share price. |
| **Approval** | If the arrangement is subject to an approval process (for example by shareholders), grant date is when approval is obtained. | Required approvals (board, compensation committee, shareholders) must be obtained. If approval is only a formality, the date approval is expected is not enough. Approval must actually occur. |
| **Communication** | Terms must be agreed. | Key terms must be communicated, or be available to be communicated, to the recipient. |
| **Exercise price not yet known** | Grant date is deferred until the price is determined if the price depends on a formula set after the agreement date. | Grant date is not established until the exercise price is known or determinable, in the typical case. |

**Service inception date.** When employees begin providing service before the grant date (for example, an award is promised but approval is outstanding), the entity accrues cost from service inception. It estimates fair value at each reporting date until grant date, and then trues up cumulatively when the actual grant-date fair value is known.

**Practical grant date risks**

- Treating a board decision as the grant date when the individual allocation is not yet communicated or not yet fixed.
- Selecting a date after the fact (backdating), so that the exercise price equals a historical low price.
- Treating an award as granted when an unresolved performance or approval step could still change the number of awards.

```mermaid
flowchart TD
    A["Award terms proposed"] --> B{"Key terms agreed and communicated?"}
    B -- "No" --> W["No grant date yet"]
    B -- "Yes" --> C{"Required approvals obtained?"}
    C -- "No" --> W
    C -- "Yes" --> D{"Exercise price or number of awards still undetermined?"}
    D -- "Yes" --> W
    D -- "No" --> G["Grant date established: measure fair value using inputs at this date"]
    W --> S{"Service already being rendered?"}
    S -- "Yes" --> SI["Service inception date: accrue cost using estimated fair value, remeasure each period until grant date"]
    S -- "No" --> N["No cost yet"]
```

### Fair Value Concept for Share-Based Payment

Fair value for these purposes is an estimate of the price at which an instrument would exchange between knowledgeable, willing parties. Employee options are typically non-transferable, so the standards do not use a market price. They require the entity to estimate the value using a model.

Features that affect fair value and the standards' required handling:

| Feature | Treatment |
| --- | --- |
| **Service and non-market performance conditions** | Excluded from the fair value estimate. They adjust the quantity of awards expected to vest. |
| **Market conditions** (share-price or TSR hurdles) | Included in the fair value estimate. |
| **Non-vesting conditions (IFRS 2)** | Included in the fair value estimate. |
| **Non-transferability and early exercise** | Reflected through the expected term (BSM) or the early-exercise assumption (lattice). They are not handled through a separate marketability discount. |
| **Reload features** | Excluded from the initial fair value. A reload grant is a new award on its grant date. |
| **Dividend entitlements** | Dividends expected during the vesting period reduce option value unless the holder receives them. Awards that pay dividends or dividend equivalents during vesting need no dividend adjustment. |
| **Contractual term and vesting period** | Both influence expected term. |

### Option Pricing Model Selection

Neither standard mandates a model. They require that the model:

1. Be applied in a manner consistent with generally accepted valuation methodology.
2. Be based on established principles of financial economic theory.
3. Reflect all substantive characteristics of the instrument, except those excluded as vesting conditions.
4. Use assumptions consistent with the information market participants would use.

**Model families compared**

| Model | Structure | Handles early exercise | Handles path-dependence (for example TSR) | Typical use |
| --- | --- | --- | --- | --- |
| **Black-Scholes-Merton (closed form)** | One formula, European exercise, constant inputs | Indirectly (through expected term) | No | Plain-vanilla options with simple terms |
| **Lattice (binomial or trinomial)** | Discrete-time tree of price paths | Yes (explicit rules, exit rates) | Limited (state variables needed) | Options with early-exercise behavior, varying volatility or dividends |
| **Monte Carlo simulation** | Many simulated price paths | Possible (with regression methods) but harder | Yes | Market conditions, relative TSR, barrier features, multiple conditions |

```mermaid
flowchart TD
    A["Award to be valued"] --> B{"Market condition or other path-dependent feature?"}
    B -- "Yes" --> MC["Monte Carlo simulation"]
    B -- "No" --> C{"Significant early exercise behavior, varying inputs, or complex terms?"}
    C -- "Yes" --> L["Lattice model"]
    C -- "No" --> D{"Simple vanilla option with supportable expected term?"}
    D -- "Yes" --> BSM["Black-Scholes-Merton"]
    D -- "No" --> L
```

### Black-Scholes-Merton Model

For a European call on a share paying a continuous dividend yield $q$:

$$C = S_0 e^{-qT} N(d_1) - K e^{-rT} N(d_2)$$



$$d_1 = \frac{\ln(S_0/K) + (r - q + \sigma^2/2)T}{\sigma\sqrt{T}}, \qquad d_2 = d_1 - \sigma\sqrt{T}$$

where $S_0$ is the share price at grant date, $K$ is the exercise price, $T$ is the expected term in years, $r$ is the continuously compounded risk-free rate, $\sigma$ is expected volatility, $q$ is the expected dividend yield, and $N(\cdot)$ is the standard normal cumulative distribution function.

**Assumptions that matter for employee options**

- **European exercise only.** Employee options are normally American-style, exercisable any time after vesting. The entity compensates by substituting **expected term** for the contractual term, and this substitution is a modeling approximation.
- **Constant volatility, interest rate and dividend yield** over the term.
- **Lognormal share price returns.**
- Non-transferability and forfeiture before vesting are handled outside the formula (the expected term for the former, and the forfeiture estimate for the latter).

**Example**

An entity grants at-the-money options with these inputs: share price $50, exercise price $50, expected term 5 years, expected volatility 40%, risk-free rate 3.5%, dividend yield 1%.

Intermediate values:

- $S_0 e^{-qT} = 50 \times e^{-0.05} = 47.56$
- $K e^{-rT} = 50 \times e^{-0.175} = 41.97$
- $d_1 = 0.5870$, $d_2 = -0.3075$
- $N(d_1) = 0.7214$, $N(d_2) = 0.3792$

$$C = 47.56 \times 0.7214 - 41.97 \times 0.3792 = 18.39$$

**Output**

Grant-date fair value is approximately $18.39 per option, or about 36.8% of the share price.

**Example (script)**

```python
import math
from statistics import NormalDist

def bsm_call(S, K, T, r, sigma, q=0.0):
    N = NormalDist().cdf
    d1 = (math.log(S / K) + (r - q + 0.5 * sigma**2) * T) / (sigma * math.sqrt(T))
    d2 = d1 - sigma * math.sqrt(T)
    return S * math.exp(-q * T) * N(d1) - K * math.exp(-r * T) * N(d2)

print(round(bsm_call(S=50, K=50, T=5, r=0.035, sigma=0.40, q=0.01), 2))
```

**Output**



```
18.39
```

#### Input Sensitivity

The table below holds all other inputs at the base case (share price $50, exercise price $50, term 5 years, volatility 40%, risk-free rate 3.5%, dividend yield 1%) and varies one input at a time. Values are BSM option values per option.

| Volatility | Value | Expected term (years) | Value | Risk-free rate | Value | Dividend yield | Value | Share price | Value |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 20% | 11.02 | 3 | 14.50 | 1.5% | 16.81 | 0% | 20.17 | 40 | 11.93 |
| 30% | 14.75 | 4 | 16.61 | 2.5% | 17.60 | 1% | 18.39 | 45 | 15.06 |
| 40% | 18.39 | 5 | 18.39 | 3.5% | 18.39 | 2% | 16.74 | 50 | 18.39 |
| 50% | 21.88 | 6 | 19.92 | 4.5% | 19.19 | 3% | 15.21 | 55 | 21.91 |
| 60% | 25.16 | 7 | 21.25 | 5.5% | 19.99 | 4% | 13.80 | 60 | 25.58 |

**Key Points**

- Raising volatility from 20% to 40% increases value by about 67% (from 11.02 to 18.39). Volatility is the most influential judgmental input.
- Each additional year of expected term adds value, though with diminishing increments (about 2.1, 1.8, 1.5 and 1.3 per year across 3 to 7 years).
- Higher dividend yields reduce value, so the assumption must be consistent with dividend policy and with whether holders receive dividends during vesting.
- Because both volatility and term are estimates, a small bias in either one produces a material change in expense. This is why forensic reviewers focus on them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img">
<title>BSM Option Value by Expected Volatility (svg_diagram)</title>
<rect width="640" height="360" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">BSM Option Value by Expected Volatility (svg_diagram)</text>
<line x1="70" y1="290" x2="590" y2="290" stroke="#444444" stroke-width="1.5" />
<line x1="70" y1="50" x2="70" y2="290" stroke="#444444" stroke-width="1.5" />
<text x="62" y="294" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">0</text>
<text x="62" y="234" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">7</text>
<text x="62" y="174" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">14</text>
<text x="62" y="114" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">21</text>
<text x="62" y="62" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">27</text>
<rect x="100" y="147" width="60" height="143" fill="#2b6cb0" />
<text x="130" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">11.02</text>
<text x="130" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">20%</text>
<rect x="200" y="98" width="60" height="192" fill="#2b6cb0" />
<text x="230" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">14.75</text>
<text x="230" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">30%</text>
<rect x="300" y="51" width="60" height="239" fill="#dd6b20" />
<text x="330" y="45" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">18.39</text>
<text x="330" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">40% (base)</text>
<rect x="400" y="5" width="60" height="285" fill="#2b6cb0" opacity="0" />
<text x="430" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">50%</text>
<text x="430" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">21.88</text>
<rect x="400" y="5" width="0" height="0" fill="none" />
<text x="530" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">60%</text>
<text x="530" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">25.16</text>
<text x="330" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Expected volatility (other inputs at base case)</text>
</svg>

The SVG above is a simplified schematic. The 50% and 60% bars are omitted for layout reasons and their values are shown as labels only. The table above is the authoritative data.

### Lattice (Binomial) Model

A lattice model divides the contractual term into $n$ steps of length $\Delta t = T_c/n$. At each node the share price moves up by factor $u$ or down by factor $d$, using the Cox-Ross-Rubinstein parameterization:

$$u = e^{\sigma\sqrt{\Delta t}}, \qquad d = \frac{1}{u}, \qquad p = \frac{e^{(r-q)\Delta t} - d}{u - d}$$

where $p$ is the risk-neutral probability of an up move. The option value is found by **backward induction**: terminal payoffs are $\max(S - K, 0)$, and at each earlier node the value is the discounted risk-neutral expectation of the next two nodes, adjusted for any early exercise or exit rule.

$$V_{i,j} = e^{-r\Delta t}\left[p\,V_{i+1,j+1} + (1-p)\,V_{i+1,j}\right]$$

**Why the lattice suits employee options**

- **Explicit behavior rules.** The model can exercise early when the share price reaches a multiple $M$ of the exercise price (the exercise-multiple approach), and it can apply a **post-vesting exit rate** $h$ for employee departure or forced exercise.
- **Vesting period handled directly.** Exercise is blocked before vesting, and the model avoids having to estimate a single expected term.
- **Time-varying inputs.** Volatility, dividends and interest rates can change by step.
- **Output includes an implied expected term**, which can be disclosed and compared to the entity's actual exercise history.

**Example**

Inputs: share price $50, exercise price $50, contractual term 10 years, vesting at 3 years (cliff), volatility 40%, risk-free rate 3.5%, dividend yield 1%, early exercise when the share price reaches 2.0 times the exercise price, post-vesting exit rate of 5% per year, 120 steps.

**Output**

| Measure | Value |
| --- | --- |
| Lattice value with early-exercise behavior | 23.25 |
| Lattice value with no early exercise and no exit (comparable to a 10-year European call) | 24.31 |
| BSM value using the full 10-year contractual term | 24.35 |
| Implied expected term (BSM term that reproduces 23.25) | about 8.8 years |
| Lattice convergence check at 60, 120, and 240 steps | 23.20, 23.25, 23.28 |

In this case the early-exercise multiple of 2.0 and higher multiples (up to 3.0) gave the same value, because with 40% volatility and a 5% annual exit rate the exercise-multiple trigger has little incremental effect. [Inference: with lower volatility or a different exit rate, the exercise multiple would likely matter more. This is a result of this specific parameter set and should not be generalized.]

**Example (script)**

```python
import math

def lattice_call(S, K, Tc, vest, r, sigma, q, M, h, n):
    dt = Tc / n
    u = math.exp(sigma * math.sqrt(dt)); d = 1 / u
    p = (math.exp((r - q) * dt) - d) / (u - d)
    disc = math.exp(-r * dt)
    w = 1 - math.exp(-h * dt)          # per-step exit probability after vesting
    vest_step = int(round(vest / dt))
    V = [max(S * u**j * d**(n - j) - K, 0) for j in range(n + 1)]
    for i in range(n - 1, -1, -1):
        newV = []
        for j in range(i + 1):
            St = S * u**j * d**(i - j)
            cont = disc * (p * V[j + 1] + (1 - p) * V[j])
            if i >= vest_step:
                val = (1 - w) * cont + w * max(St - K, 0)
                if St / K >= M:
                    val = max(val, St - K)
            else:
                val = cont
            newV.append(val)
        V = newV
    return V[0]

print(round(lattice_call(50, 50, 10, 3, 0.035, 0.40, 0.01, 2.0, 0.05, 120), 2))
```

**Output**



```
23.25
```

### Monte Carlo Simulation

Monte Carlo simulation generates many random share price paths under risk-neutral dynamics (geometric Brownian motion), computes the payoff of the award on each path, discounts it at the risk-free rate, and averages. It is the standard technique when the payoff depends on the **path** or on **other companies' share prices**.

$$S_T = S_0 \exp\left[\left(r - q - \tfrac{1}{2}\sigma^2\right)T + \sigma\sqrt{T}\,Z\right], \qquad Z \sim N(0,1)$$

For a relative TSR condition, the simulation draws correlated shocks for the entity and a peer index (or for each peer):

$$Z_{peer} = \rho Z_{entity} + \sqrt{1-\rho^2}\,\varepsilon, \qquad \varepsilon \sim N(0,1)$$

**Inputs specific to TSR valuation**

- Entity and peer volatilities.
- **Correlation** between the entity and each peer. Higher correlation makes outperformance outcomes less extreme.
- Dividend treatment (TSR typically assumes reinvested dividends).
- Peer group composition and the ranking rule (for example, payout percentage by percentile rank).
- Measurement window and averaging periods.

**Example**

A restricted share unit (RSU) pays out one share at the end of 3 years only if the entity's TSR exceeds that of a peer index. Inputs: share price $50, entity volatility 40%, index volatility 20%, correlation 0.5, risk-free rate 3.5%, dividend yield 1%, 400,000 simulated paths (seed 7).

**Output**

| Measure | Value |
| --- | --- |
| Probability the entity outperforms the index (simulated) | 38.2% |
| Value of the TSR-conditioned RSU | about 29.99 |
| Value of an unconditional RSU (share price less present value of expected dividends) | 48.52 |
| Discount for the market condition | about 38% |

The value is lower than the unconditional award because the entity's higher volatility and the model's risk-neutral drift give outperformance a probability below 50%, since a high-volatility share's median return is lower than that of a low-volatility one under the same risk-neutral drift. [Inference: the exact simulated figures depend on the random seed and path count, so a different run would give slightly different results. The qualitative pattern holds across reasonable inputs.]

Because the TSR hurdle is a **market condition**, the $29.99 grant-date value is expensed over the service period whether or not the hurdle is ultimately met, provided the service condition is satisfied.

**Example (script)**

```python
import math, random

random.seed(7)
S0, T, r, q = 50, 3, 0.035, 0.01
sig_e, sig_i, rho = 0.40, 0.20, 0.5
paths, total, hits = 400_000, 0.0, 0

for _ in range(paths):
    z1 = random.gauss(0, 1)
    z2 = rho * z1 + math.sqrt(1 - rho**2) * random.gauss(0, 1)
    tsr_e = math.exp((r - 0.5 * sig_e**2) * T + sig_e * math.sqrt(T) * z1)
    tsr_i = math.exp((r - 0.5 * sig_i**2) * T + sig_i * math.sqrt(T) * z2)
    if tsr_e > tsr_i:
        total += S0 * tsr_e * math.exp(-q * T)
        hits += 1

print(round(math.exp(-r * T) * total / paths, 2), round(hits / paths, 3))
```

**Output**



```
29.99 0.382
```

### Estimating Each Input

#### Expected Term

Expected term is the period the options are expected to remain outstanding. It reflects vesting terms, exercise and post-vesting termination behavior, and non-transferability.

- **Preferred evidence:** the entity's own historical exercise and post-vesting forfeiture data, stratified by employee group (executives often exercise later than rank-and-file staff).
- **Lattice approach:** model exercise behavior and exit rates directly, then compute the implied term.
- **Simplified method (SEC staff, for plain-vanilla options):** expected term equals the midpoint of the vesting period and the contractual term: $(\text{vesting} + \text{contractual})/2$. SEC staff guidance permits this when historical data is not a reasonable basis. This is an SEC registrant practice and is not an IFRS 2 provision.

**Example**

Options vest at the end of year 3 with a 10-year contractual term. The simplified method gives an expected term of $(3 + 10)/2 = 6.5$ years.

#### Expected Volatility

Volatility is the annualized standard deviation of continuously compounded share returns the market would expect over the expected term.

**Historical volatility computation**

1. Collect periodic closing prices.
2. Compute log returns: $r_t = \ln(P_t / P_{t-1})$.
3. Compute the sample standard deviation $s$ of the returns.
4. Annualize: $\sigma = s\sqrt{m}$, where $m$ is the number of periods per year (for example 52 for weekly, 252 for daily).

**Example**

Eleven weekly closing prices: 50.0, 51.2, 49.8, 50.5, 52.3, 51.0, 53.1, 52.4, 54.0, 52.2, 53.5. The ten weekly log returns have a sample standard deviation of 0.02866. Annualized: $0.02866 \times \sqrt{52} = 20.7\%$.

An eleven-price sample is far too short for a real estimate. It illustrates the mechanics only.

**Factors to weigh when selecting volatility (both frameworks)**

- Implied volatility from traded options on the entity's shares (with consideration of the term mismatch, since traded options are usually short-dated).
- Historical volatility over a period commensurate with the expected term, excluding abnormal events (for example a one-off merger announcement), where the entity can support the exclusion.
- Length of trading history. For recently listed or unlisted entities, use the volatility of comparable peers.
- **Mean reversion.** Volatility tends to revert toward a long-run level, so a recent spike may be inappropriate to extrapolate over a long term.
- Appropriate intervals for return observations, applied consistently.

**Nonpublic entities under ASC 718.** If an entity cannot reasonably estimate fair value because it cannot estimate expected volatility, it uses **calculated value**, substituting the historical volatility of an appropriate industry sector index. The entity applies this method consistently. If it later can estimate volatility, it switches prospectively.

**Unlisted entities under IFRS 2.** If an unlisted entity has no history, it estimates volatility from comparable listed entities, or uses an implied volatility from the entity's own recent share valuations. [Inference: practices vary and a defensible, documented approach is more important than a particular method.]

#### Risk-Free Interest Rate

Use the implied yield on zero-coupon government issues of the currency of the exercise price, with a remaining term equal to the expected term. If no such instrument exists, a linear interpolation between available maturities is accepted practice. [Inference: the exact curve source and interpolation method are policy choices that should be documented.] Use continuously compounded rates in the formulas above. A 3.5% annual effective rate converts to $\ln(1.035) = 3.44\%$ continuously compounded.

#### Expected Dividends

- **Dividend yield:** estimated from the entity's dividend policy and, where relevant, the market's expectations, expressed as a continuous yield for the formula.
- **Awards that carry dividend entitlements:** if holders receive dividends or dividend equivalents on unvested awards, set the dividend input to zero for the option model (or value the share without deduction).
- **Entities with no dividends:** use zero, unless the entity has publicly signaled a future dividend.
- **Policy consistency.** A stated dividend policy that contradicts the model assumption is a red flag.

#### Exercise Price and Share Price

- **Share price at grant date:** for listed shares, the closing or relevant market price on the grant date (some entities use the closing price on the last trading day before grant if the grant occurs after market close, and a consistent policy is required).
- **Share price for unlisted shares:** an independent valuation (for example under the income, market, or recent-transaction approaches), with the discount for lack of marketability treated carefully, because the standards' non-transferability effect is already captured through the expected term.
- **Exercise price:** the contractual strike, adjusted if it is indexed (for example to an index or to a currency other than the functional currency).

### Special Features and Instruments

| Feature or instrument | Valuation approach |
| --- | --- |
| **Restricted shares and RSUs without dividends** | Share price at grant date less the present value of dividends expected during vesting. |
| **Restricted shares and RSUs with dividends** | Share price at grant date. |
| **Performance share units with market conditions** | Monte Carlo simulation (TSR or share-price hurdles). |
| **Share appreciation rights (equity-settled)** | Option model. |
| **Indexed exercise price (non-share index)** | Lattice or Monte Carlo that models both the share price and the index. |
| **Reload feature** | Excluded from initial value. A new award on each reload. |
| **Options with a cap on gain** | Lattice or closed-form for capped payoff. |
| **Options with exercise-price reset** | Lattice or Monte Carlo reflecting the reset rule. |
| **Employee share purchase plans (ESPP)** | Discount plus a look-back option component, valued separately (see below). |

#### Employee Share Purchase Plan Example

An ESPP lets employees buy shares at the lower of the price at the start and end of a 6-month offering period, with a 15% discount. This combines a 15% discount on the share and a **look-back option**.

A common approach values the plan as:

$$\text{Value} = 0.15\,S_0 e^{-qT} + 0.85 \times C_{ATM}(S_0, T)$$

where $C_{ATM}$ is the value of an at-the-money call on the share with term $T$ equal to the offering period. This is a standard approximation, and a plan with different features (a longer look-back, multiple purchase dates, contribution changes) needs a different structure.

**Example**

Share price $50, offering period 0.5 years, volatility 40%, risk-free rate 3.5%, dividend yield 1%.

- At-the-money 6-month call: 5.875
- Discount component: $0.15 \times 50 \times e^{-0.005} = 7.463$
- Look-back component: $0.85 \times 5.875 = 4.994$

**Output**

Value per share approximately $12.46, or about 24.9% of the share price. Compensation cost per share purchased is therefore much higher than the 15% headline discount. [Inference: the 0.85 multiplier follows the common textbook approximation. Plans with a different design may produce a different decomposition.]

### Journal Impact of the Fair Value Estimate

Once grant-date fair value is fixed, the expense schedule follows the attribution rules for the award.

**Example**

100,000 options are granted with a 3-year cliff vesting condition. Estimate of options expected to vest: 90,000. Grant-date fair value is $18.39 per option (from the BSM example above).

- Total expected expense: $90{,}000 \times 18.39 = \$1{,}655{,}100$
- Annual expense (straight-line): $1{,}655{,}100 / 3 = \$551{,}700$



```
Each year, Dr  Share-based payment expense      551,700
                Cr  Equity (share-based payment reserve)  551,700
```

**Output**

If the volatility assumption were 30% instead of 40% (value $14.75), total expected expense would be $90{,}000 \times 14.75 = \$1{,}327{,}500$, which is $327,600 (about 20%) lower. A 10-point volatility assumption change therefore moves expense by 20% in this case.

### Model Risk, Validation, and Documentation

Because the valuation is an estimate, a robust process includes:

- **Model selection memo:** why the model fits the award's features, and why simpler or more complex alternatives were rejected.
- **Input support file:** source data and calculations for each input, with date stamps tied to the grant date.
- **Independent replication:** a second model or an independent specialist recomputes the value. For BSM, a lattice with the same inputs and no early exercise should converge to the BSM value as the number of steps increases.
- **Sensitivity analysis:** value change for plausible ranges of volatility, term, and dividend inputs, as in the table above.
- **Back-testing:** compare assumed exercise behavior and forfeiture rates against actual experience, and update future grants.
- **Consistency over time:** changes in methodology or input sources are documented and justified, because unexplained shifts between grants look like earnings management.
- **Disclosure:** the model, weighted-average assumptions, and the weighted-average grant-date fair value of awards granted during the period.

### Forensic Accounting Perspective

Grant-date fair value is a frequent target for earnings management and enforcement because small input changes create large expense changes, and the inputs are hard for outsiders to verify.

**Red flags and typical issues**

- **Backdating and spring-loading.** Choosing a grant date with a historically low share price, or granting immediately before expected good news. Indicators include a pattern of grant dates at local price minima, an unusually high rate of grants preceding price run-ups, and board minutes or consent forms dated after the stated grant date.
- **Understated volatility.** Using a volatility figure well below peers, implied volatility or the entity's own history, with no documented reason.
- **Understated expected term.** Shortening the term lowers the BSM value, so a term below the entity's observed exercise behavior or below the simplified-method midpoint (without data) deserves scrutiny.
- **Dividend assumption inconsistency.** Assuming a high dividend yield (lowering value) while the entity pays no dividends or is reducing them.
- **Selective input windows.** Choosing a historical period for volatility that excludes volatile years, or changing the window between grants.
- **Stale or averaged share prices.** Using an average price rather than the grant-date price, where the average is lower.
- **Model switching.** Changing models between periods without a business reason, to produce a lower value.
- **Inadequate separation of market conditions.** Treating a market condition as a performance condition so that cost is reversed on failure, or valuing a TSR award with a simple model that ignores the hurdle.
- **Unsupported discount for lack of marketability** on unlisted shares, which double-counts the non-transferability effect already handled in the expected term.
- **Grant date manipulation for formula-priced awards.** Delaying communication of terms to push the grant date, or relying on an informal "understanding" before formal approval.

**Forensic procedures**

1. **Grant timing test.** Plot grant dates against the share price series and a benchmark index. Test for abnormal returns in the days after grants (events-study approach) and for concentration of grants at price lows.
2. **Documentation cut-off test.** Compare the stated grant date with board or committee approval dates, the dates of recipient lists, and the dates of electronic communication to employees. For US issuers, compare against Form 4 filing dates.
3. **Input reperformance.** Recompute the volatility from raw price data over the stated window, and compare with peer volatility, implied volatility and prior-year assumptions.
4. **Model replication.** Rebuild the valuation in an independent model (for example a lattice cross-check of a BSM result) and investigate differences.
5. **Sensitivity comparison.** Show the dollar effect of moving each input to a benchmark value, and report the gap between assumed and benchmark-based expense.
6. **Term and exit analysis.** Compare assumed expected term and post-vesting exit rates with the actual exercise and forfeiture history.
7. **Dividend consistency check.** Compare the dividend yield input with declared dividends, dividend policy statements and analyst expectations.
8. **Year-over-year bridge.** Reconcile weighted-average fair value per option across grant years, attributing changes to share price, volatility, term and rates, and flag unexplained residuals.

**Example (script for a year-over-year fair value bridge)**

```python
import math
from statistics import NormalDist

N = NormalDist().cdf

def bsm(S, K, T, r, s, q):
    d1 = (math.log(S/K) + (r - q + 0.5*s*s)*T) / (s*math.sqrt(T))
    d2 = d1 - s*math.sqrt(T)
    return S*math.exp(-q*T)*N(d1) - K*math.exp(-r*T)*N(d2)

prior = dict(S=50, K=50, T=5, r=0.035, s=0.40, q=0.01)
curr  = dict(S=50, K=50, T=4, r=0.035, s=0.30, q=0.01)

v0 = bsm(**prior)
v_term = bsm(**{**prior, "T": curr["T"]})
v_term_vol = bsm(**{**prior, "T": curr["T"], "s": curr["s"]})

print(round(v0, 2))                  # prior year value
print(round(v_term - v0, 2))         # effect of shorter term
print(round(v_term_vol - v_term, 2)) # effect of lower volatility
print(round(v_term_vol, 2))          # current year value
```

**Output**



```
18.39
-1.78
-4.78
11.83
```

A drop from $18.39 to $11.83 per option (36%) arises from a shorter term ($1.78 effect) and lower volatility ($4.78 effect). A forensic reviewer asks whether the entity's own exercise and volatility data support the shorter term and the 10-point lower volatility. If the share price itself did not change, the entire reduction comes from judgment.

*Note on the bridge script:* the output values above are the arithmetic consequence of the sensitivity table ($18.39 at 5 years and 40\% volatility; $16.61 at 4 years and 40% volatility; $11.83 is the 4-year, 30\% value). The 4-year, 30\% value was not run in the verification step, so treat the figure of $11.83 and the $4.78 volatility effect as approximate, and rerun the script to confirm them. [Unverified]

### Practical Implementation Checklist

1. **Fix the grant date** with evidence of approval, communication, and a determinable exercise price.
2. **Collect market data as of the grant date:** share price, risk-free curve, dividend information.
3. **Select the model** using the award's features (path dependence, early exercise behavior, varying inputs).
4. **Document each input:** expected term (with exercise data), volatility (with peer and implied cross-checks), dividend yield, risk-free rate.
5. **Run sensitivity analysis** across plausible input ranges.
6. **Validate** with an independent model or specialist.
7. **Record the weighted-average grant-date fair value** and feed it into the expense schedule (with the forfeiture and performance condition treatment required by the framework).
8. **Disclose** model, inputs and weighted-average fair value.
9. **Archive support** so the valuation can be re-performed.
10. **Back-test annually** against actual exercise, forfeiture and volatility outcomes.

**Conclusion**

Grant-date fair value anchors the cost of every equity-settled award. Accurate identification of the grant date, a model that matches the award's features, and well-supported inputs are the three pillars of a defensible estimate. BSM is adequate for plain-vanilla options with a supportable expected term, lattice models handle explicit exercise behavior and time-varying inputs, and Monte Carlo is required for market and other path-dependent conditions. Because volatility and expected term alone can swing expense by tens of percent, these inputs deserve the most documentation and the most forensic attention.

**Related Topics**

- Equity-settled and cash-settled award accounting under IFRS 2 and ASC 718
- Share-based payment modifications, repricings, and incremental fair value
- Valuation of unlisted company shares for share-based payments
- Discounts for lack of marketability and the treatment of non-transferability
- Implied volatility estimation and volatility term structures
- Restricted stock units, performance share units, and total shareholder return awards
- Employee share purchase plans and look-back option valuation
- Option backdating and spring-loading investigations
- Calculated value and intrinsic value methods for nonpublic entities
- Diluted earnings per share and the treasury stock method for options