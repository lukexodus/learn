## Time to Recover and Time to Survive Analysis

### Purpose and Scope

**Time to Recover (TTR)** is how long a failed supply node takes to return to normal output. **Time to Survive (TTS)** is how long the network can keep meeting demand without that node, using inventory, alternate sources, and substitutes. Comparing the two answers a question that does not depend on predicting any particular event: *if this node stopped for as long as it realistically takes to recover, would we run short?*

In a **tiered supply network**, a focal firm (the OEM) buys from Tier-1 suppliers, who buy from Tier-2 suppliers, continuing to Tier-N (raw materials and base components). TTR and TTS are especially useful there. Deep-tier nodes often have long and poorly understood recovery times, while the buffers that protect the focal firm are usually thin and sit at the wrong tier. The time-based test shows where the two collide. The approach has been reported in supply chain risk research, notably in applied work with an automotive manufacturer. Exact formulations differ by source, so consult the primary literature before adopting a specific variant.

**Key Points**

- A node is **exposed** when $TTR_i > TTS_i$. The **exposure gap** $G_i = \max(0, TTR_i - TTS_i)$ is the number of days the network cannot cover.
- TTS is a property of the **network's buffers and flexibility**. TTR is a property of the **failed node's recovery capability**. Each is estimated separately, then compared.
- Both are **uncertain**. TTR is usually right-skewed, so a "most likely" value understates expected exposure. Treat TTR as a distribution and compute the probability of exposure and the expected gap.
- TTS is **state-dependent**. It changes with current inventory, demand, and alternate availability, so it must be refreshed.
- Definitions, scales, and estimation conventions vary by organization and source, so the structures below are reference models and not a universal standard.

---

### Core Definitions

| Term | Meaning in a Supply Network |
| --- | --- |
| **Disruption** | A loss of output from a node (supplier, facility, lane, or system) starting at time $0$ |
| **Time to Recover (TTR)** | Time from the start of the disruption until the node's output is restored to normal. Can be defined to full output or to a stated threshold |
| **Time to Survive (TTS)** | Longest duration for which demand can still be fully met after the node stops, given inventory, alternates, and substitutes |
| **Exposure gap ($G_i$)** | $\max(0, TTR_i - TTS_i)$, the days of uncovered demand |
| **Exposure ratio ($E_i$)** | $TTR_i / TTS_i$. Values above 1 indicate exposure |
| **Time to act** | The decision window available to respond, approximately TTS less the time taken to detect the failure |
| **Alternate activation lag ($\ell$)** | Delay before an alternate source, route, or substitute can start supplying |
| **Lost-sales assumption** | Unmet demand is lost and not backlogged. A backlog view changes the loss calculation but not the survival timing |
| **Single point of failure (SPOF)** | A node whose failure alone disrupts supply because no adequate or timely alternative exists |
| **Criticality** | The size of the loss if the node fails. TTR and TTS refine it by adding time |

---

### Why Time-Based Analysis

| Property | Benefit |
| --- | --- |
| **Cause-agnostic** | Applies whether the outage is a fire, a cyberattack, or a bankruptcy, so it does not require event probabilities |
| **Node-focused** | Works where visibility is limited, because it needs only the node's recovery estimate and the network's buffers |
| **Action-oriented** | Points to levers: raise TTS (buffers, alternates) or cut TTR (recovery capability) |
| **Complements frequency-based methods** | Failure Mode and Effects Analysis (FMEA), a structured method that rates severity, occurrence, and detection per failure mode, ranks by likelihood. TTR/TTS shows whether the network can bridge the outage |
| **Comparable across tiers** | Expresses every node on the same axis (days), from Tier-1 to Tier-N |

The cost is that the analysis ignores how likely the disruption is, unless probabilities are added later (see the expected-loss formulas below).

---

### Timeline Model

Consider a node that normally supplies the full demand rate $d$. At time $0$ its output drops to zero. Demand continues to be met from inventory $I$. An alternate source supplying at rate $a$ becomes available after a lag $\ell$. The node returns at time $TTR$.

Define the **cumulative balance**:

$$B_i(t) = I_i + \int_0^t \bigl(c_i(s)\,d + a(s) - d\bigr)\,ds$$

where $c_i(s) \in [0,1]$ is the fraction of the node's normal output that has been restored at time $s$ ($0$ until recovery for a step recovery, rising for a ramp) and $a(s)$ is the alternate supply rate (zero before $\ell$). Then:

$$TTS_i = \inf\{\,t : B_i(t) < 0\,\}$$

and, under the lost-sales assumption, the total unmet demand is:

$$U_i = \max\!\Bigl(0,\ -\min_{t \ge 0} B_i(t)\Bigr)$$

This follows from the reflection of the balance at zero inventory. It holds when supply after recovery is at least demand, so the balance rises again and the minimum is reached before the end of the outage.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" role="img" aria-label="Share of demand met over time after a node failure, showing TTS and TTR">
<title>TTR and TTS Timeline After a Node Failure (svg_diagram)</title>
<rect x="0" y="0" width="760" height="390" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#222222">TTR and TTS Timeline After a Node Failure (svg_diagram)</text>
<rect x="90" y="90" width="600" height="200" fill="#f9fafb" stroke="#9ca3af" />
<rect x="313" y="90" width="291" height="100" fill="#fecaca" stroke="none" />
<polyline points="90,90 313,90 313,190 604,190 604,90 690,90" fill="none" stroke="#1e40af" stroke-width="3" />
<line x1="90" y1="76" x2="90" y2="290" stroke="#7c2d12" stroke-width="1.5" />
<text x="96" y="68" font-family="Arial, sans-serif" font-size="11" fill="#7c2d12">Disruption begins (day 0)</text>
<line x1="210" y1="90" x2="210" y2="290" stroke="#166534" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="216" y="84" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Alternate online (day 14)</text>

<text x="201" y="112" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#1e3a8a`">Demand fully covered</text>

<text x="458" y="140" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#7f1d1d`">Unmet demand: 50% for 34 days</text>

<text x="458" y="158" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#7f1d1d`">(exposure gap = TTR minus TTS)</text>

<text x="647" y="112" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#1e3a8a`">Recovered</text>

<text x="82" y="94" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="`#444444`">100%</text>

<text x="82" y="194" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="`#444444`">50%</text>

<text x="82" y="294" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="`#444444`">0%</text>

<text transform="rotate(-90 30 190)" x="30" y="190" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Share of demand met</text>

<text x="90" y="306" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">day 0</text>

<text x="261" y="306" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">day 20</text>

<text x="433" y="306" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">day 40</text>

<text x="604" y="306" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">day 60</text>

<line x1="313" y1="290" x2="313" y2="326" stroke="#9ca3af" stroke-width="1" stroke-dasharray="3,3" />
<line x1="604" y1="290" x2="604" y2="358" stroke="#9ca3af" stroke-width="1" stroke-dasharray="3,3" />
<line x1="90" y1="326" x2="313" y2="326" stroke="#166534" stroke-width="2" />
<line x1="90" y1="320" x2="90" y2="332" stroke="#166534" stroke-width="2" />
<line x1="313" y1="320" x2="313" y2="332" stroke="#166534" stroke-width="2" />
<text x="201" y="346" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#14532d">TTS = 26 days</text>
<line x1="90" y1="358" x2="604" y2="358" stroke="#991b1b" stroke-width="2" />
<line x1="90" y1="352" x2="90" y2="364" stroke="#991b1b" stroke-width="2" />
<line x1="604" y1="352" x2="604" y2="364" stroke="#991b1b" stroke-width="2" />
<text x="347" y="378" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#7f1d1d">TTR = 60 days (step recovery)</text>
</svg>

The figure uses illustrative values: the node supplies all demand, inventory plus a half-demand alternate (online after 14 days) cover 26 days, and recovery takes 60 days. Real recoveries often ramp up gradually, which shortens the uncovered period compared with a step.

---

### Estimating TTR

#### Components

Node-level TTR is the sum of the stages between the outage and the return to normal output:

$$TTR_i = t^{assess}_i + t^{mobilize}_i + t^{restore}_i + t^{requalify}_i + t^{ramp}_i$$

| Stage | Typical Content |
| --- | --- |
| Assessment | Damage survey, root cause, restart plan |
| Mobilization | Crews, parts, contractors, utilities, permits |
| Restoration | Repair, rebuild, or relocation of equipment and processes |
| Requalification | Customer approval, quality validation, regulatory sign-off |
| Ramp-up | Return to full rate and yield |

Requalification is often the longest stage for regulated or safety-critical parts. It is frequently omitted from supplier estimates, which tend to cover only physical repair.

#### Recovery Chain Across Tiers

A restored upstream node does not restore the focal firm's supply immediately. Material must move and downstream stages must restart. A first approximation for the time at which the failed node's output is available again to the focal firm is:

$$TTR^{F}_i = TTR_i + \sum_{k \in P_i} \bigl(\ell_k + r_k\bigr)$$

where $P_i$ is the slowest downstream path to the focal firm, $\ell_k$ is the transit or lead time at stage $k$, and $r_k$ is the restart or ramp time at stage $k$. Deep-tier nodes therefore carry the longest chains.

#### Treating TTR as a Distribution

TTR is rarely a single number. Common practice:

- Elicit a **low, most likely, and high** estimate and fit a triangular or PERT distribution. Real recovery times are typically right-skewed, with the mean above the mode.
- Record the **P50 and P90** as planning values. The P90 is a more defensible basis for buffer sizing than the most likely value.
- Separate **scenario classes** (minor, major, catastrophic) when different causes lead to very different recoveries.
- Estimate **time to first output** and **time to full output** separately when ramp-up is gradual.

#### Evidence and Bias

| Source | Strength | Caution |
| --- | --- | --- |
| Supplier-reported estimates | Direct knowledge of the plant | Tend to be optimistic and may exclude requalification |
| Historical incidents and near misses | Evidence of actual recoveries | Few observations for rare events |
| Engineering and tooling lead times | Objective for rebuild and replacement | Does not capture approval and ramp-up |
| Insurance and site risk surveys | Independent view of physical vulnerability | Focus on property loss, not recovery of output |
| Analogous industry events | Useful for rare, severe cases | Context differences, so adjust and flag uncertainty |

Tag each estimate with a **data confidence level** (verified, supplier-reported, or inferred). Validate high-impact estimates through drills or site review, since untested estimates are often too short.

---

### Estimating TTS

#### Buffers That Extend TTS

| Buffer | Effect |
| --- | --- |
| **On-hand and in-transit inventory** | Raw days of cover at the dependents of the node |
| **Qualified alternate sources** | Add supply after the activation lag $\ell$, up to their capacity $a$ |
| **Substitute materials or designs** | Allow use of other inputs, possibly with a lag or a performance trade-off |
| **Surplus capacity and reserved surge** | Enable fast scaling of alternates |
| **Demand-side flexibility** | Product mix change, customer allocation, postponed orders |

#### Closed Form for One Input

For constant demand $d$, inventory $I$, and one alternate with rate $a$ and lag $\ell$, the lost-sales TTS is:

$$TTS =
\begin{cases}
I/d & \text{if } I \le d\,\ell \\[4pt]
\ell + \dfrac{I - d\,\ell}{d - a} & \text{if } I > d\,\ell \text{ and } a < d \\[8pt]
\infty & \text{if } I > d\,\ell \text{ and } a \ge d
\end{cases}$$

The first case says that if inventory runs out before the alternate arrives, the alternate does not help survival time. The third case says that a fully capable alternate, available before inventory is exhausted, removes the stock-out in this simplified model. In practice alternates have limited capacity, quality ramp-up, and their own disruption risk, so "infinite" should be read as "not binding within the model's assumptions".

#### Several Required Inputs

When a finished product needs several inputs $m$ at once, the first stock-out among them determines when the product stops:

$$TTS_F = \min_{m} TTS^{(m)}$$

#### Time-Expanded Network Model

For multi-echelon networks, with several products and shared capacity, TTS is computed on a time-expanded flow model. Let $x_{ij}(t)$ be the flow from $i$ to $j$ shipped on day $t$, $\ell_{ij}$ the transit time, and $\kappa_{ij}(t)$ the capacity, which is set to zero for the failed node while $t \le TTR_i$:

$$\begin{aligned}
I_j(t) &= I_j(t-1) + \sum_{i} x_{ij}(t - \ell_{ij}) - \sum_{k} x_{jk}(t) \\
0 &\le x_{ij}(t) \le \kappa_{ij}(t), \qquad I_j(t) \ge 0
\end{aligned}$$

The outflow of the focal firm is shipments to customers, which must meet demand $d(t)$. $TTS_i$ is the largest $T$ for which a feasible plan exists with demand met for all $t \le T$. It can be found by bisection on $T$, solving a linear program at each step. If data are limited, the closed form above, applied per critical part, gives a first estimate.

#### TTS Is a State, Not a Constant

- Inventory changes daily, so TTS changes with it. A snapshot from the planning system can be out of date within days.
- Demand variability changes the burn rate, so the TTS distribution depends on the demand distribution.
- Alternates may be qualified only for part of the volume, or only for some product variants.
- Inventory records can be wrong, and inventory held at a location may not be usable for the affected product.

#### Time to Act

The decision window is shorter than TTS because the failure must first be detected:

$$TTA_i = TTS_i - t^{detect}_i$$

Where visibility is poor (deep tiers), detection can take days or weeks, which consumes much of the window. Responses whose lead time exceeds $TTA_i$ cannot prevent the shortfall, however good they are.

---

### Exposure and Impact Measures

#### Deterministic Exposure

$$G_i = \max(0,\ TTR_i - TTS_i), \qquad E_i = \frac{TTR_i}{TTS_i}$$

Handle $TTS_i = 0$ (no buffer) explicitly, since $E_i$ is then unbounded.

#### Financial Impact

With a margin $m$ per unit of unmet demand and the unmet demand $U_i$ from the balance above:

$$\text{Loss}_i = m \cdot U_i$$

A simpler screening form, valid when the shortfall rate is constant over the gap, is $\text{Loss}_i = m \cdot s_i \cdot G_i$, where $s_i$ is the shortfall rate in units per day. Margin alone excludes penalties, expedite cost, reputational harm, and safety consequences, so add those when they are material.

#### Uncertainty

If $TTR_i$ is a random variable with cumulative distribution $F_{TTR_i}$ and $TTS_i$ is treated as fixed:

$$P(\text{exposed}) = P(TTR_i > TTS_i) = 1 - F_{TTR_i}(TTS_i)$$



$$E[G_i] = \int_{TTS_i}^{\infty} \bigl(1 - F_{TTR_i}(t)\bigr)\,dt$$

For realistic models, Monte Carlo simulation of TTR draws through the balance model is simpler and also gives the distribution of the unmet demand and loss.

#### Combining with Event Probability

Time-based analysis does not need event probabilities, but they can be added for prioritization:

$$EL_i = p_i \cdot E[\text{Loss}_i]$$

where $p_i$ is the annual probability of a disruption that stops the node. Probabilities for rare events are mostly judgment, so results should be reported as indicative and paired with severity-based criteria. A rare failure that would halt production for months can deserve action even when its expected-loss arithmetic is small.

#### Several Nodes at Once

For simultaneous failure of a set $R$ of nodes that are all needed:

- $TTS_R \le \min_{i \in R} TTS_i$, since the first stock-out stops the product.
- $TTR_R \approx \max_{i \in R} TTR_i$ if recoveries proceed in parallel. Shared repair crews, logistics, regional utilities, or a shared regulator can lengthen this, so correlated events usually have longer effective TTR than the independent case. This is a general tendency and not a guaranteed result.

---

### Process Overview

```mermaid
flowchart TD
    A["Define scope: finished goods, demand point, critical parts"] --> B["Map nodes and collect buffer data: inventory, alternates, lags"]
    B --> C["Estimate TTR distributions: low, likely, high, P90, requalification, ramp"]
    C --> D["Compute TTS: closed form or time-expanded model"]
    D --> E["Compare: gap, exposure ratio, unmet demand"]
    E --> F["Monte Carlo: probability of exposure, expected loss"]
    F --> G["Prioritize with criticality and a severity override"]
    G --> H["Select levers: raise TTS, cut TTR, improve detection"]
    H --> I["Verify, then monitor TTS drift and re-run on triggers"]
    I --> B
```

---

### Treatment Levers

| Lever | Acts On | Notes and Trade-offs |
| --- | --- | --- |
| **Safety stock and strategic inventory** | Raises TTS | Cost grows with each added day of cover, so it suits short, well-understood recoveries |
| **Buffer placement** | Raises TTS | Holding stock at a deep tier can be cheaper per unit, but it must be the right item and location and usable for the affected product |
| **Warm qualified alternates** | Raises TTS after the lag | Small recurring orders keep the alternate qualified and shorten the lag |
| **Shorter activation lag** | Raises TTS | Pre-approved tooling, pre-negotiated capacity, and standing quality approval |
| **Reserved surge capacity** | Raises $a$ | Needs contractual commitment and may carry reservation fees |
| **Design for substitution and standard parts** | Raises $a$, lowers dependency | Needs early engineering involvement |
| **Supplier recovery planning** (backup power, spare tooling, multi-site, tested continuity plans) | Cuts TTR | Plans on paper are not evidence of capability, so test them |
| **Recovery agreements and spares** | Cuts TTR | Enforceability depends on supplier solvency and jurisdiction |
| **Sub-tier mapping and early-warning monitoring** | Raises time to act | Detects failures sooner, which gives more of TTS to use |
| **Notification clauses and step-in rights** | Raises time to act | Depends on supplier compliance and the legal setting |
| **Insurance and risk transfer** | Does not change the times | Covers part of the financial loss. Terms and exclusions vary |

```mermaid
flowchart TD
    A{"Is TTR greater than TTS?"} -->|No| B["Monitor TTS drift, test buffers and alternates"]
    A -->|Yes| C{"Is TTR short and well understood?"}
    C -->|Yes| D["Raise TTS: inventory or reserved capacity"]
    C -->|No| E{"Can an alternate be qualified or designed in?"}
    E -->|Yes| F["Qualify warm alternates, cut activation lag"]
    E -->|No| G{"Can TTR itself be cut?"}
    G -->|Yes| H["Fund supplier recovery plans, spares, multi-site"]
    G -->|No| I["Escalate: contingency plan, insurance, executive risk acceptance"]
```

#### Buffer Economics

Extending cover by $k$ days costs, per year, roughly:

$$C_{buffer} = k \cdot d \cdot h$$

where $h$ is the annual holding cost per unit. The benefit is the reduction in expected annual loss. The net benefit is:

$$\text{Net} = p_i\bigl(E[\text{Loss}_i] - E[\text{Loss}'_i]\bigr) - C_{buffer}$$

where $E[\text{Loss}'_i]$ is the expected loss with the extra cover. Because holding cost applies every year while the benefit arises only in disruption years, buffers are most economic for short recovery tails and for cheap, slow-moving items.

---

### Worked Example

The script below analyses five nodes using a day-by-day inventory balance. It computes the closed-form TTS, the deterministic gap at the most likely TTR, a Monte Carlo estimate of the exposure probability and expected loss using triangular TTR distributions, and the buffer needed to survive the P90 TTR together with its economics. All inputs are illustrative and not empirical estimates.

**Example**

```python
import random

random.seed(7)

D = 100            # demand, units per day
MARGIN = 30        # currency per unit of unmet demand (illustrative)
CARRY = 40         # annual holding cost per unit held (illustrative)
HORIZON = 250      # simulation horizon, days
TRIALS = 4000      # Monte Carlo draws per node

# name: (tier, inventory units, alternate rate units/day, alternate lag days,
#        (TTR low, mode, high) days, annual event probability)
nodes = {
    "T3 resin processor":  (3,  500,   0,  0, (20, 40, 120), 0.04),
    "T2 MCU foundry":      (2, 3000,  40, 45, (60, 90, 180), 0.03),
    "T2 casting plant":    (2, 2000,  50, 14, (30, 60, 150), 0.03),
    "T1 module assembler": (1, 1000,   0,  0, (10, 21,  45), 0.08),
    "Port lane":           (1, 2000,  60,  7, ( 5, 10,  30), 0.10),
}


def tts_formula(inv, a, lag):
    """Closed-form time-to-survive in days (lost-sales view, constant demand)."""
    if inv <= D * lag:
        return inv / D
    if a >= D:
        return float("inf")
    return lag + (inv - D * lag) / (D - a)


def simulate(inv, a, lag, ttr):
    """Day-by-day inventory balance. Returns (full days covered, unmet units)."""
    first_short, short_units = None, 0.0
    for t in range(1, HORIZON + 1):
        supply = (D if t > ttr else 0) + (a if t > lag else 0)
        avail = inv + supply
        if avail >= D:
            inv = avail - D
        else:
            short_units += D - avail
            inv = 0
            if first_short is None:
                first_short = t
    covered = HORIZON if first_short is None else first_short - 1
    return covered, short_units


print("Deterministic view at the modal TTR")
print(f"{'Node':<20} {'Tier':<5} {'TTR':>4} {'TTS':>6} {'Covered':>8} {'Gap':>5} {'TTR/TTS':>8} {'Unmet':>7}")
for name, (tier, inv, a, lag, (lo, mode, hi), p) in nodes.items():
    tts = tts_formula(inv, a, lag)
    covered, unmet = simulate(inv, a, lag, mode)
    gap = max(0, mode - tts)
    ratio = mode / tts if tts > 0 else float("inf")
    print(f"{name:<20} {tier:<5} {mode:>4} {tts:>6.1f} {covered:>8} {gap:>5.1f} {ratio:>8.2f} {unmet:>7.0f}")

print()
print(f"Monte Carlo ({TRIALS} TTR draws per node, triangular distribution)")
print(f"{'Node':<20} {'P(exposed)':>10} {'P90 TTR':>8} {'E[unmet]':>9} {'E[loss]':>9} {'Annual EL':>10}")
store = {}
for name, (tier, inv, a, lag, (lo, mode, hi), p) in nodes.items():
    draws = [random.triangular(lo, hi, mode) for _ in range(TRIALS)]
    res = [simulate(inv, a, lag, t) for t in draws]
    exposed = sum(1 for _, u in res if u > 0) / TRIALS
    mean_unmet = sum(u for _, u in res) / TRIALS
    p90 = sorted(draws)[int(0.9 * TRIALS) - 1]
    loss = MARGIN * mean_unmet
    store[name] = (draws, loss, p90)
    print(f"{name:<20} {exposed:>10.2f} {p90:>8.1f} {mean_unmet:>9.0f} {loss:>9.0f} {p * loss:>10.0f}")

print()
print("Extra cover needed to survive the P90 TTR, and its economics")
print(f"{'Node':<20} {'Extra days':>10} {'Hold cost/yr':>12} {'EL saved/yr':>12} {'Net/yr':>10}")
for name, (tier, inv, a, lag, rng, p) in nodes.items():
    draws, loss, p90 = store[name]
    k = 0
    while simulate(inv + k * D, a, lag, p90)[1] > 0:
        k += 1
    extra = k * D
    if k == 0:
        new_loss = loss
    else:
        new_loss = MARGIN * sum(simulate(inv + extra, a, lag, t)[1] for t in draws) / TRIALS
    saved = p * (loss - new_loss)
    cost = extra * CARRY
    print(f"{name:<20} {k:>10} {cost:>12.0f} {saved:>12.0f} {saved - cost:>10.0f}")
```

**Output**

```text
Deterministic view at the modal TTR
Node                 Tier   TTR    TTS  Covered   Gap  TTR/TTS    Unmet
T3 resin processor   3       40    5.0        5  35.0     8.00     3500
T2 MCU foundry       2       90   30.0       30  60.0     3.00     4200
T2 casting plant     2       60   26.0       26  34.0     2.31     1700
T1 module assembler  1       21   10.0       10  11.0     2.10     1100
Port lane            1       10   39.5      250   0.0     0.25        0

Monte Carlo (4000 TTR draws per node, triangular distribution)
Node                 P(exposed)  P90 TTR  E[unmet]   E[loss]  Annual EL
T3 resin processor         1.00     91.5      5415    162440       6498
T2 MCU foundry             1.00    147.5      5354    160608       4818
T2 casting plant           1.00    117.0      2685     80549       2416
T1 module assembler        1.00     35.8      1477     44303       3544
Port lane                  0.00     23.1         0         0          0

Extra cover needed to survive the P90 TTR, and its economics
Node                 Extra days Hold cost/yr Net/yr
T3 resin processor           86       344000         6386    -337614
T2 MCU foundry               77       308000         4767    -303233
T2 casting plant             46       184000         2373    -181627
T1 module assembler          25       100000         3461     -96539
Port lane                     0            0            0          0
```

The deterministic section is exact. The Monte Carlo figures depend on the random seed and on the Python version's random number generator, so exact values may differ slightly in other environments. In the "Covered" column, a value of 250 means no shortfall occurred anywhere in the 250-day simulation window.

**Interpretation**

1. **Only the port lane is covered.** Its TTS of 39.5 days exceeds even its maximum TTR of 30 days, so its simulated probability of exposure is 0.00. The other four nodes have exposure ratios of 8.00 (resin), 3.00 (foundry), 2.31 (casting), and 2.10 (module assembler). Their probabilities print as 1.00 because the lower bound of each TTR range is at or only just below its TTS. For the module assembler, a few draws near the 10-day minimum are covered, so the true value is slightly under 1.
2. **The deepest node is the most exposed relative to its cover.** The Tier-3 resin processor has only 5 days of cover and no alternate, so it has the highest ratio (8.00) and the highest annual expected loss (6,498) even though it sits furthest from the focal firm. With such a short TTS, any delay in detecting a deep-tier failure consumes much of the time available to act.
3. **The foundry's alternate does not extend its survival time.** Its alternate arrives after 45 days, but the inventory runs out at day 30, so TTS equals inventory cover (30 days). The alternate only reduces the shortfall rate after day 45, from 100 to 60 units per day. The unmet demand of 4,200 units at the modal TTR matches a hand balance of 1,500 units over days 31 to 45 plus 2,700 units over days 46 to 90. By the closed-form formula, shortening the lag to 20 days would lift TTS to about 36.7 days, which shows why reducing activation lag is a lever in its own right.
4. **The most likely TTR understates exposure.** The triangular distributions are right-skewed, so their means (by hand: 60, 110, 80, about 25.3, and 15 days) exceed the modes (40, 90, 60, 21, and 10 days). Expected unmet demand in the Monte Carlo run is correspondingly higher than at the mode, for example 5,415 versus 3,500 units for the resin processor and 5,354 versus 4,200 for the foundry.
5. **Inventory alone is uneconomic for long recovery tails in this scenario.** Surviving the P90 TTR would take an extra 86, 77, 46, and 25 days of cover for the four exposed nodes. The annual holding cost (344,000, 308,000, 184,000, and 100,000) is far larger than the expected annual loss avoided (6,386, 4,767, 2,373, and 3,461), so the net is negative everywhere. Under these illustrative assumptions, the better levers are alternates, shorter activation lag, and faster recovery. The comparison omits unquantified harms (safety, contractual penalties, reputation, key customers) and the severity of rare events, so severity-based criteria may still justify action beyond the expected-loss arithmetic.

---

### Governance and Monitoring

| Element | Practice |
| --- | --- |
| **Register** | Record node, tier, TTR distribution, TTS, alternates, lag, data confidence, and owner |
| **Refresh cadence** | Recompute TTS when inventory data refreshes (often weekly or monthly), and on supplier, design, or demand changes |
| **Review triggers** | Incidents and near misses, supplier financial distress, acquisitions, new sourcing, regulatory change |
| **Key risk indicators** | Number and share of critical nodes with $TTR > TTS$, the maximum gap, the count of nodes with TTS below a set number of days, the share of critical nodes with a tested alternate, the median detection time |
| **Testing** | Run drills that activate alternates and verify the stated lag, and check supplier recovery claims |
| **Reporting** | Report exposed critical nodes, accepted exposures, and trends in TTS to senior management and the risk committee |

---

### Relationship to Other Methods

| Method | How It Connects |
| --- | --- |
| **FMEA** | Occurrence and detection ratings estimate how often and how visibly a failure happens. TTR and TTS add the time dimension that supports severity ratings |
| **Single-point-of-failure analysis** | A SPOF is a node without an adequate or timely alternative, which is exactly a node where TTS is short relative to TTR |
| **Criticality and vulnerability analysis** | Criticality measures the loss if a node fails. TTR and TTS supply the adaptive-capacity term of vulnerability |
| **Concentration metrics (Herfindahl-Hirschman Index, $HHI = \sum_i s_i^2$ over supplier shares)** | Show where supply is concentrated. TTR/TTS shows whether the concentration can be bridged in time |
| **Bow-tie analysis** | Recovery controls on the consequence side correspond to levers that cut TTR or raise TTS |
| **Business continuity management (for example ISO 22301)** | The recovery time objective is a target for TTR, and the maximum tolerable period of disruption is loosely analogous to a required TTS. [Inference] Those are stated tolerances, while TTS is derived from actual network buffers, so the two should be compared and reconciled. Confirm terminology against the current edition |

---

### Limitations and Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Using the most likely TTR only | Understates expected exposure because of right skew | Use distributions, P90, and expected gap |
| Supplier-reported TTR taken at face value | Optimistic estimates, missing requalification | Add requalification and ramp, validate through review or drills |
| Treating TTS as constant | Stale view as inventory and demand change | Refresh on a cadence and on triggers |
| Counting an alternate that arrives too late | Overstated TTS | Apply the activation lag, as in the closed form |
| Assuming alternates fail independently | Hidden shared upstream dependencies | Check independence against the dependency map |
| Ignoring detection time | Overstated time available to respond | Compute time to act and invest in visibility |
| Single-node focus | Misses simultaneous or correlated failures | Add multi-node and regional scenarios, with longer effective TTR |
| Step recovery assumption | Overstates the uncovered period if output ramps | Model the recovery profile $c_i(t)$ |
| Margin-only loss | Understates harm from penalties, safety, and reputation | Add non-margin costs where material |
| Reliance on expected loss alone | Rare severe events look small | Add severity overrides and scenario criteria |
| Interdependent products sharing inventory | Double-counted buffer | Allocate shared inventory explicitly or use the network model |
| Over-precision | Results read as forecasts | Report ranges and state assumptions |

Behavior of real networks varies with context, so treat model outputs as decision support and not as forecasts.

---

**Key Points**

- TTR is how long a failed node takes to restore output. TTS is how long the network can meet demand without it. A node is exposed when $TTR_i > TTS_i$, and the exposure gap is $G_i = \max(0, TTR_i - TTS_i)$.
- The analysis does not require event probabilities, so it applies to rare and poorly understood failures. Probabilities can be added afterwards for expected-loss ranking, with severity overrides.
- TTR is a distribution, usually right-skewed. The most likely value understates exposure, so use P90, the probability of exposure, and the expected gap.
- TTS depends on inventory, alternates, activation lag, and substitutes. For one input it has a closed form, and for multi-echelon networks it needs a time-expanded model. An alternate that arrives after inventory is exhausted adds no survival time.
- TTS is a state that must be refreshed, and the usable decision window is shorter because detection takes time.
- Levers either raise TTS (inventory, warm alternates, shorter lag, surge capacity, substitution), cut TTR (supplier recovery capability), or improve time to act (visibility and notification).
- Inventory is economic mainly for short recovery tails. Long tails generally call for alternates, redesign, or recovery capability, though severity criteria may justify action beyond expected-loss arithmetic.

**Conclusion**

Time to Recover and Time to Survive analysis reduces a complex network question to a clear comparison: can the network's buffers and flexibility outlast the realistic recovery of each node? Its strengths are that it works without event probabilities, applies at every tier, and points directly to levers. Its quality depends on honest TTR estimates (including requalification and ramp-up), current buffer data, treatment of uncertainty, and independence of alternates. Used with criticality analysis, severity-based prioritization, regular refresh, and testing of alternates and recovery claims, it gives a defensible, time-based view of where the network can and cannot absorb a disruption.

**Related Topics**

- Multi-tier supplier mapping and sub-tier visibility
- Single points of failure and common-mode dependency detection
- Network vulnerability and criticality analysis
- Safety stock and strategic inventory sizing for disruption cover
- Dual sourcing and warm alternate qualification
- Supplier business continuity and recovery planning
- Monte Carlo and discrete-event simulation of supply disruptions
- Time-expanded network flow models for supply resilience
- Early-warning monitoring and detection-time reduction
- Bow-tie analysis and recovery control effectiveness
- Business continuity metrics (recovery time objective, maximum tolerable period of disruption)
- Key risk indicators for supply chain resilience