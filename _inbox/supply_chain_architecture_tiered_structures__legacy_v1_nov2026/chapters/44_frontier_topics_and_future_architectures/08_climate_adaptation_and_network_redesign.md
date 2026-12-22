## Climate Adaptation and Network Redesign


### Prerequisites

Each concept below is used later, so it is defined first.

#### Tiered Supply Chain Structure

A **tiered structure** organizes suppliers by their distance from the focal company, usually called the OEM (original equipment manufacturer) or brand owner:

- **Tier 1** suppliers sell directly to the OEM.
- **Tier 2** suppliers sell to Tier 1.
- **Tier 3** and beyond supply raw materials, sub-components, and commodities further upstream.

A **node** is a physical site (plant, warehouse, port, farm, mine). An **arc** is a flow between nodes (a road, rail line, sea lane, river route, pipeline, or data link). A network is the set of all nodes and arcs.

#### Hazard, Exposure, Vulnerability

Climate risk is commonly framed as the interaction of three components (the framing follows the IPCC risk framework):

| Component | Definition | Supply chain example |
| --- | --- | --- |
| **Hazard** | A physical climate event or trend that can cause harm | River flood, heatwave, drought, tropical cyclone, sea-level rise |
| **Exposure** | Whether assets or flows are located where the hazard can occur | A Tier 2 plant sits in a floodplain |
| **Vulnerability** | How badly the asset is hurt when the hazard occurs (sensitivity and lack of coping capacity) | No flood barriers, no backup supplier, no stock |

A hazard with no exposure causes no loss. An exposed node with low vulnerability (for example, an elevated plant with backup power) suffers little.

#### Mitigation vs. Adaptation

- **Mitigation** reduces the causes of climate change (cutting greenhouse gas emissions).
- **Adaptation** adjusts systems to cope with climate effects that are already happening or are expected.

This topic is mainly about adaptation. Mitigation re-enters in the section on transition risk because the two goals can conflict.

#### Resilience Vocabulary

| Term | Meaning |
| --- | --- |
| **Robustness** | The network keeps performing during a shock without changing |
| **Redundancy** | Spare capacity, stock, or suppliers held in reserve |
| **Flexibility** | Ability to reroute, substitute, or reconfigure quickly |
| **Recovery speed** | How fast normal performance returns |

**Checkpoint 1.** A coastal plant has no flood protection, and a cyclone track passes through the region. Which phrase is the hazard, which the exposure, and which the vulnerability? *Answer:* the cyclone is the hazard, the plant's coastal location is the exposure, and the missing flood protection is the vulnerability.

---

### A Concrete Case: One Flood, Three Tiers

The following hypothetical network is reused throughout this document. All numbers are illustrative.

- An **OEM** assembles a product. Each day its line is stopped costs about $400,000 in lost margin.
- A **Tier 1** plant builds modules and depends on one critical component.
- That component comes from a **single Tier 2 plant** on a coastal floodplain.
- The Tier 2 plant buys material from a **Tier 3** commodity supplier.

A flood with a 2% annual probability would stop the Tier 2 plant for about 42 days. The OEM, whose own site is untouched, then loses about 42 days of output. The OEM may not even know the Tier 2 plant exists.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" role="img">
<title>Baseline vs Redesigned Tiered Network (svg_diagram)</title>
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Baseline vs Redesigned Tiered Network (svg_diagram)</text>
<line x1="450" y1="40" x2="450" y2="420" stroke="#bbbbbb" stroke-dasharray="4 4" />
<text x="225" y="55" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">A. Baseline: single-source Tier 2</text>
<rect x="35" y="238" width="380" height="72" fill="#f8d7da" stroke="#c0392b" stroke-dasharray="5 3" />
<text x="42" y="254" font-family="Arial, sans-serif" font-size="11" fill="#922b21">Flood zone</text>
<rect x="140" y="72" width="170" height="44" rx="6" fill="#d6eaf8" stroke="#2874a6" />
<text x="225" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">OEM Assembly</text>
<rect x="140" y="162" width="170" height="44" rx="6" fill="#d6eaf8" stroke="#2874a6" />
<text x="225" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Tier 1 Module Plant</text>
<rect x="140" y="252" width="170" height="44" rx="6" fill="#fdebd0" stroke="#b9770e" />
<text x="225" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Tier 2 Component Plant</text>
<text x="225" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">(coastal, single source)</text>
<rect x="140" y="342" width="170" height="44" rx="6" fill="#e8f6e8" stroke="#1e8449" />
<text x="225" y="369" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Tier 3 Raw Material</text>
<line x1="225" y1="342" x2="225" y2="298" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="225" y1="252" x2="225" y2="208" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="225" y1="162" x2="225" y2="118" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<text x="225" y="412" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c0392b">Single point of failure</text>
<text x="675" y="55" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">B. Redesigned: dual-source + hardening</text>
<rect x="470" y="238" width="180" height="72" fill="#f8d7da" stroke="#c0392b" stroke-dasharray="5 3" />
<text x="476" y="306" font-family="Arial, sans-serif" font-size="10" fill="#922b21">Flood zone</text>
<rect x="590" y="72" width="170" height="44" rx="6" fill="#d6eaf8" stroke="#2874a6" />
<text x="675" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">OEM Assembly</text>
<rect x="590" y="162" width="170" height="44" rx="6" fill="#d6eaf8" stroke="#2874a6" />
<text x="675" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Tier 1 Module Plant</text>
<text x="675" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">(+ safety stock)</text>
<rect x="485" y="252" width="150" height="44" rx="6" fill="#fdebd0" stroke="#b9770e" />
<text x="560" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">T2-A Plant</text>
<text x="560" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">(coastal, hardened)</text>
<rect x="715" y="252" width="150" height="44" rx="6" fill="#fdebd0" stroke="#b9770e" />
<text x="790" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">T2-B Plant</text>
<text x="790" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">(inland, new)</text>
<rect x="590" y="342" width="170" height="44" rx="6" fill="#e8f6e8" stroke="#1e8449" />
<text x="675" y="369" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Tier 3 Raw Material</text>
<line x1="640" y1="342" x2="565" y2="298" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="710" y1="342" x2="785" y2="298" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="565" y1="252" x2="625" y2="208" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="785" y1="252" x2="725" y2="208" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="675" y1="162" x2="675" y2="118" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<text x="675" y="412" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1e8449">Geographically diversified, partially hardened</text>
</svg>

**Key Points**

- The loss was caused by a node two tiers upstream.
- Adaptation here has two distinct forms: *protect* the exposed node (hardening), or *change the network structure* (add an inland second source).
- Whether either is worth the cost depends on the hazard probability and on how that probability is changing, which is quantified below.

---

### Climate Risk Taxonomy for Supply Networks

| Category | Type | Examples | Typical network impact |
| --- | --- | --- | --- |
| **Acute physical** | Discrete events | Floods, cyclones, wildfires, extreme heat events, storm-driven power outages | Sudden site shutdown, port closure, road and rail cuts |
| **Chronic physical** | Gradual trends | Sea-level rise, sustained heat, long-term water stress, shifting rainfall, changing crop suitability | Rising operating cost, declining yield, stranded sites |
| **Transition** | Policy, market, technology shifts toward low carbon | Carbon pricing, border carbon adjustments, disclosure rules, customer emission requirements | Cost changes, supplier eligibility changes, stranded assets |

Logistics arcs are also exposed. Historically reported examples include low river levels on the Rhine and Mississippi limiting barge loads, and drought-related draft and transit restrictions at the Panama Canal. Sites that depend on hydropower or water-cooled processes can be affected by drought through energy and water supply, not only through direct damage.

---

### How Hazards Propagate Through Tiers

```mermaid
flowchart LR
    H["Climate hazard (flood, heat, drought, storm)"] --> E["Exposed node or link (plant, port, river route)"]
    E --> V{"Vulnerable? (no protection, no backup)"}
    V -- Yes --> D["Capacity loss at node"]
    V -- No --> A["Absorbed locally"]
    D --> U["Upstream effect: orders to lower tiers stop"]
    D --> W["Downstream effect: shortages at higher tiers and OEM"]
    U --> L["Lost sales, expediting cost, penalties"]
    W --> L
```

#### Why Tiers Matter

1. **Visibility decays with depth.** Companies typically hold contracts and data for Tier 1. Deeper tiers are often unmapped. [Inference] Hidden concentration is therefore more likely at Tier 2 and beyond, though the extent varies by industry.
2. **Shared dependencies create correlation.** Suppliers that look independent may share a port, a river, a power grid, or a region. A single hazard then hits them together.
3. **Single points of failure can sit deep.** A Tier 3 material processed at only a few sites worldwide can bottleneck an entire industry.

---

### Quantifying Climate Exposure

#### Return Period and Exceedance Probability

A hazard with **return period** $T$ years has annual exceedance probability $p = 1/T$. The probability of at least one such event in $n$ years is:

$$P(\text{at least one in } n \text{ years}) = 1 - (1 - p)^n$$

**Example:** A 100-year flood has $p = 0.01$. Over a 30-year asset life:

$$1 - 0.99^{30} \approx 0.26$$

The chance is about 26%, much higher than the label "100-year" suggests.

**Non-stationarity.** Return periods are usually estimated from historical records, which assumes the climate is statistically unchanging. Under climate change, $p$ becomes time-dependent, written $p_t$. Using only historical frequency may understate future risk for hazards that are intensifying.

#### Expected Annual Loss (EAL)

For hazard events $i$ with annual probability $p_i$ and loss $L_i$:

$$EAL = \sum_i p_i L_i$$

**Example (running case):** loss per flood event $L = 42 \text{ days} \times \$400{,}000 = \$16.8\text{M}$.

- Current climate, $p = 0.02$: $EAL = 0.02 \times 16.8\text{M} = \$336{,}000$ per year.
- Stressed climate, $p = 0.04$: $EAL = \$672{,}000$ per year.

EAL is an average. Rare, severe events matter more than the mean suggests, which motivates tail-risk measures in the optimization section.

#### Climate Scenarios

Forward-looking hazard estimates use climate scenarios. The IPCC Sixth Assessment Report combines Shared Socioeconomic Pathways (SSPs) with radiative forcing levels:

| Scenario | Rough meaning |
| --- | --- |
| SSP1-2.6 | Low emissions, strong mitigation |
| SSP2-4.5 | Intermediate emissions |
| SSP3-7.0 | High emissions |
| SSP5-8.5 | Very high emissions |

The suffix is the approximate radiative forcing in W/m² by 2100. Global model output (such as CMIP6) is coarse, so site-level analysis normally requires downscaling, and local projections carry more uncertainty than global ones. Supply chain planners usually test several scenarios and time horizons (for example, near-term 2030 and mid-century 2050) rather than relying on one.

#### Time-to-Recover vs. Time-to-Survive

Two quantities describe how long a disruption hurts. They were popularized in the operations research literature by Simchi-Levi and colleagues, including work with Ford Motor Company:

- **Time-to-Recover (TTR):** how long node $i$ takes to return to full function after a disruption.
- **Time-to-Survive (TTS):** how long the network can keep meeting demand after node $i$ fails, using inventory, alternate sources, and other buffers.

$$\text{Performance impact at node } i \iff TTR_i > TTS_i$$

A node is a priority for adaptation when its TTR exceeds its TTS. The gap, $TTR_i - TTS_i$, is the period of unmet demand.

**Example:** the Tier 2 plant has TTR = 6 weeks, and the OEM and Tier 1 hold 2 weeks of stock. The gap is 4 weeks of exposure.

#### Concentration and Correlation

Sourcing concentration by region $r$ can be summarized with the Herfindahl-Hirschman Index (HHI), where $s_r$ is the share of a critical input sourced from region $r$:

$$HHI = \sum_r s_r^2$$

$HHI = 1$ means all supply comes from one region. A 50/50 split gives $0.5$.

HHI alone is incomplete because it ignores whether regions share hazards. For two sites each with annual disruption probability $p$:

- Independent hazards: probability both fail in the same year $= p^2$.
- Perfectly correlated hazards: probability both fail $= p$.

With $p = 0.02$, that is $0.0004$ versus $0.02$, a 50-fold difference. Dual sourcing is valuable only to the extent the two sites have uncorrelated hazards.

**Checkpoint 2.** (a) What is the probability of at least one 50-year event over 30 years? (b) A node has TTR = 6 weeks and TTS = 4 weeks; does it need attention? *Answers:* (a) $1 - 0.98^{30} \approx 0.45$, about 45%. (b) Yes. TTR exceeds TTS by 2 weeks, so demand goes unmet during that period.

---

### Adaptation Levers

```mermaid
flowchart TD
    A["1 Map multi-tier network and geocode sites"] --> B["2 Overlay hazards under scenarios"]
    B --> C["3 Quantify loss and TTR vs TTS"]
    C --> D["4 Screen adaptation options"]
    D --> E["5 Optimize network under scenarios"]
    E --> F["6 Implement with triggers"]
    F --> G["7 Monitor signposts and re-plan"]
    G --> B
```

| Lever | Mechanism | Cost profile | Main trade-off |
| --- | --- | --- | --- |
| **Site hardening** | Elevation, flood barriers, backup power, drainage, cooling upgrades | Up-front capex | Protects only against designed-for hazards; can fail when thresholds are exceeded |
| **Multi-sourcing** | Qualify a second supplier or site | Qualification cost plus price premium or lost volume discounts | Little value if the second site shares the hazard |
| **Geographic redistribution** | Move or add capacity in lower-hazard regions | High capex, long lead time | Higher transport cost or emissions; new hazards may arise elsewhere |
| **Inventory buffers** | Safety stock of critical items | Working capital, storage, obsolescence | Poor fit for perishable or fast-obsolescing goods |
| **Capacity flexibility** | Cross-trained lines, surge capacity, contract manufacturing options | Moderate | Underutilized assets in normal times |
| **Logistics flexibility** | Alternate ports, modes, and routes; pre-negotiated contracts | Low to moderate | Spot premiums during crises |
| **Product and process redesign** | Standardized parts, approved substitute materials, lower water or energy intensity | Engineering and requalification cost | Long lead time; regulatory or quality approval |
| **Risk transfer** | Business interruption and contingent business interruption insurance, parametric insurance | Premiums | Coverage terms and exclusions vary by policy; parametric products carry *basis risk* (payout trigger may not match actual loss) |
| **Collaboration and visibility** | Tier-N mapping, supplier resilience requirements, shared infrastructure investment | Data and relationship effort | Supplier cooperation is variable |

**Key Points**

- Levers combine. Hardening reduces $L$ (loss per event); diversification reduces the probability that an event stops the whole network.
- Some levers shorten recovery (flexibility), while others lengthen survival (buffers).
- A redundancy that is co-located with the original gives a false sense of security.

---

### Economic Evaluation of Options

#### Net Present Value with Time-Varying Hazard

For an option with up-front cost $K$, annual running cost $c$, and avoided loss per event $\Delta L$ over horizon $N$ at discount rate $r$:

$$NPV = \sum_{t=1}^{N} \frac{p_t \Delta L - c}{(1+r)^t} - K$$

When $p$ and $c$ are constant, the sum collapses via the annuity factor:

$$AF = \frac{1 - (1+r)^{-N}}{r}, \qquad NPV = (p\,\Delta L - c)\,AF - K$$

The **break-even probability** is the hazard level at which $NPV = 0$:

$$p^* = \frac{K/AF + c}{\Delta L}$$

#### Worked Example (Running Case)

Assumptions (hypothetical): $r = 8\%$, $N = 20$ years, so $AF \approx 9.818$. Baseline loss per event is $16.8M (42 days).

- **Option A, harden the Tier 2 site.** $K = \$2.5\text{M}$, $c = 0$. Downtime falls to 10 days ($4.0M loss), so $\Delta L = \$12.8\text{M}$.
- **Option B, qualify an inland second source.** $K = \$1.2\text{M}$ (qualification), $c = \$150{,}000$ per year (price premium). Switchover limits downtime to 6 days ($2.4M loss), so $\Delta L = \$14.4\text{M}$.

```python
def annuity_factor(rate, years):
    return (1 - (1 + rate) ** -years) / rate

RATE, YEARS = 0.08, 20
AF = annuity_factor(RATE, YEARS)

DAILY_LOSS = 400_000       # OEM margin lost per day of line stoppage
BASE_DOWNTIME_DAYS = 42    # no adaptation
base_loss = BASE_DOWNTIME_DAYS * DAILY_LOSS

options = {
    "A: Harden site": {"capex": 2_500_000, "annual_cost": 0,       "downtime": 10},
    "B: Dual source": {"capex": 1_200_000, "annual_cost": 150_000, "downtime": 6},
}

def npv(opt, p_event):
    avoided_per_event = base_loss - opt["downtime"] * DAILY_LOSS
    net_annual = p_event * avoided_per_event - opt["annual_cost"]
    return net_annual * AF - opt["capex"]

def breakeven_p(opt):
    avoided_per_event = base_loss - opt["downtime"] * DAILY_LOSS
    return (opt["capex"] / AF + opt["annual_cost"]) / avoided_per_event

for p in (0.02, 0.04):
    for name, opt in options.items():
        print(f"p={p:.2f}  {name:<15} NPV = {npv(opt, p):>12,.0f}")

for name, opt in options.items():
    print(f"{name:<15} break-even p = {breakeven_p(opt):.4f}")
```

**Output** (approximate; rounding may differ by a few dollars)



```
p=0.02  A: Harden site  NPV =       13,446
p=0.02  B: Dual source  NPV =      154,904
p=0.04  A: Harden site  NPV =    2,526,891
p=0.04  B: Dual source  NPV =    2,982,531
A: Harden site  break-even p = 0.0199
B: Dual source  break-even p = 0.0189
```

**Interpretation**

- Under the current-climate hazard ($p = 0.02$), both options are near break-even. Hardening is almost exactly neutral.
- Under the stressed hazard ($p = 0.04$), both are strongly positive. Waiting means paying for the higher $p$ without the protection.
- If the true $p$ were 1.5%, Option A would have a negative NPV (about $-0.6M), so the sign of the decision depends on the hazard estimate.
- This model omits correlation between sites, benefits from other hazards, partial protection failure, ramp-up time, and non-constant $p_t$. These simplifications are why decisions under deep uncertainty (below) matter.

**Checkpoint 3.** Option A has $K = \$2.5\text{M}$ and $\Delta L = \$12.8\text{M}$. Why does raising the hazard probability from 2% to 4% change the decision from "marginal" to "clearly justified"? *Answer:* $p\,\Delta L$ is the annual avoided loss, which doubles with $p$ while the cost $K$ stays fixed. The break-even probability ($\approx 1.99\%$) lies just below the baseline and far below the stressed value.

---

### Network Redesign as Optimization

When many sites, products, and scenarios interact, evaluation option by option is not enough. A standard formulation is **two-stage stochastic programming**:

- **First-stage decisions** (made before the hazard is known): which facilities to open, retain, harden, or close, and which suppliers to qualify.
- **Second-stage decisions** (made after a scenario unfolds): how to route flows, use stock, and serve demand with the surviving capacity.

#### Formulation

Let $J$ be facilities, $K$ demand points, $S$ scenarios with probability $\pi_s$. Let $y_j \in \{0,1\}$ indicate that facility $j$ is open. Let $x_{jks} \ge 0$ be the flow from $j$ to $k$ in scenario $s$, and $u_{ks} \ge 0$ the unmet demand. Let $d_{js} \in [0,1]$ be the fraction of capacity at $j$ lost in scenario $s$.

$$\min \;\; \sum_{j} f_j y_j \;+\; \sum_{s} \pi_s \left( \sum_{j,k} c_{jk}\, x_{jks} \;+\; \sum_{k} \rho\, u_{ks} \right)$$

subject to:

$$\sum_{k} x_{jks} \le C_j\,(1 - d_{js})\,y_j \quad \forall j, s$$



$$\sum_{j} x_{jks} + u_{ks} = D_k \quad \forall k, s$$

where $f_j$ is the fixed cost of facility $j$, $c_{jk}$ is the unit shipping cost, $\rho$ is the penalty per unit of unmet demand, $C_j$ is capacity, and $D_k$ is demand.

#### Tail-Risk Extension

The expected-cost objective can hide rare catastrophic outcomes. A common remedy adds **Conditional Value at Risk (CVaR)**, the average cost in the worst $(1-\alpha)$ fraction of scenarios:

$$CVaR_\alpha(Z) = \min_{\eta}\left\{ \eta + \frac{1}{1-\alpha}\,\mathbb{E}\big[(Z-\eta)^+\big] \right\}$$

The objective becomes $\mathbb{E}[Z] + \lambda\, CVaR_\alpha(Z)$, where $Z$ is scenario cost and $\lambda$ sets risk aversion (Rockafellar and Uryasev formulation).

#### Emissions Term

To link adaptation with mitigation, add a carbon cost $\tau$ per unit of emissions $e_{jk}$ per unit shipped:

$$\ldots + \tau \sum_{s} \pi_s \sum_{j,k} e_{jk}\, x_{jks}$$

#### Example Model (PuLP)

```python
import pulp

J = ["Coastal", "Inland", "Offshore"]
K = ["Market1", "Market2"]
S = ["normal", "flood_coastal", "drought_inland"]

prob   = {"normal": 0.90, "flood_coastal": 0.06, "drought_inland": 0.04}
fixed  = {"Coastal": 100, "Inland": 130, "Offshore": 70}
cap    = {"Coastal": 80, "Inland": 80, "Offshore": 80}
demand = {"Market1": 60, "Market2": 60}
ship   = {("Coastal", "Market1"): 4, ("Coastal", "Market2"): 6,
          ("Inland",  "Market1"): 6, ("Inland",  "Market2"): 4,
          ("Offshore","Market1"): 9, ("Offshore","Market2"): 9}
penalty = 40  # cost per unit of unmet demand

# fraction of capacity lost in each scenario (default 0)
loss = {(j, s): 0.0 for j in J for s in S}
loss[("Coastal", "flood_coastal")]  = 0.9
loss[("Inland",  "drought_inland")] = 0.5

m = pulp.LpProblem("climate_network", pulp.LpMinimize)
y = pulp.LpVariable.dicts("open", J, cat="Binary")
x = pulp.LpVariable.dicts("flow", (J, K, S), lowBound=0)
u = pulp.LpVariable.dicts("unmet", (K, S), lowBound=0)

m += (pulp.lpSum(fixed[j] * y[j] for j in J)
      + pulp.lpSum(prob[s] * (
            pulp.lpSum(ship[j, k] * x[j][k][s] for j in J for k in K)
            + pulp.lpSum(penalty * u[k][s] for k in K))
        for s in S))

for s in S:
    for j in J:
        m += pulp.lpSum(x[j][k][s] for k in K) <= cap[j] * (1 - loss[j, s]) * y[j]
    for k in K:
        m += pulp.lpSum(x[j][k][s] for j in J) + u[k][s] == demand[k]

m.solve(pulp.PULP_CBC_CMD(msg=False))
print({j: int(y[j].value()) for j in J}, pulp.value(m.objective))
```

Running this with different scenario weights (for example, raising the probability of `flood_coastal`) shows how the optimal set of retained facilities shifts. The chosen set and cost depend on the solver and data, so no output is quoted here.

---

### Decision-Making Under Deep Uncertainty

Climate projections do not supply reliable probabilities, especially at local scale and long horizons. This is called **deep uncertainty**. Several established approaches avoid betting on a single forecast:

| Approach | Idea |
| --- | --- |
| **Robust Decision Making (RDM)** | Test candidate strategies across many plausible futures and prefer those that perform acceptably across most of them, rather than optimal in one |
| **Dynamic Adaptive Policy Pathways (DAPP)** | Plan a sequence of actions with *triggers*: if a monitored indicator crosses a threshold, switch to the next action |
| **Real options** | Pay a small amount now to keep a later option open (for example, pre-qualify a backup supplier but do not shift volume yet) |
| **Scenario planning** | Develop a few coherent narratives and stress-test the network against each |

#### Classifying Actions by Regret

- **No-regret:** pays off even if climate risk turns out lower (supplier mapping, better data, improved energy efficiency).
- **Low-regret:** cheap relative to benefit under many futures (pre-negotiated alternate logistics routes).
- **Flexible or switching:** deferrable, with a trigger (second-source ramp-up when the observed flood frequency crosses a threshold).
- **Irreversible and large:** high capex relocations, justified only with strong evidence or long asset lives.

**Signposts** are measurable indicators that tell planners which future is unfolding, such as the observed frequency of closures at a key port, insurer repricing in a region, or updated official flood maps.

---

### Transition Risk and Interaction with Adaptation

Adaptation and mitigation can pull in opposite directions:

- Holding **air-freight buffers** or duplicating production raises emissions and cost.
- **Relocating** closer to markets can shorten transport but may move production to grids with higher carbon intensity.
- **Carbon pricing and border adjustments** change the relative cost of sites, so a redesigned network that is optimal on resilience alone may be suboptimal on total landed cost. The EU Carbon Border Adjustment Mechanism is one example; its detailed implementation and scope have been evolving, so [Unverified] current rules and rates should be confirmed against official sources.
- **Disclosure frameworks** (for example, ISSB IFRS S2 and the GHG Protocol's Scope 3 category for upstream emissions) push companies to measure supplier emissions and climate risk. [Unverified] The exact legal obligations vary by jurisdiction and have been subject to revision, so confirm current requirements before relying on them.

A practical rule is to evaluate each redesign option on both a resilience metric (EAL, TTR vs TTS) and an emissions metric, and to include carbon cost in the objective as shown in the optimization section.

---

### Implementation Practices

#### Data and Tools

- **Site geocoding:** latitude and longitude of every node, ideally to Tier 3 for critical inputs.
- **Hazard layers:** public and commercial sources include flood zone maps (for example, FEMA's National Flood Hazard Layer in the United States), the World Resources Institute Aqueduct water risk atlas, the GFDRR ThinkHazard tool, and Copernicus climate data. [Unverified] Availability and licensing change, so verify before depending on any specific source.
- **Network modeling:** a digital twin or graph model of the multi-tier network lets planners simulate node failures and compute TTR and TTS.

#### Governance and Metrics

| Metric | Meaning |
| --- | --- |
| Share of spend in high-hazard zones | Exposure concentration |
| Share of critical inputs with TTR > TTS | Unprotected exposure |
| Tier-N mapping coverage | Visibility |
| EAL (current and scenario) | Financial risk |
| Share of critical suppliers with continuity plans | Supplier readiness |

#### Contracts and Supplier Engagement

- Require business continuity and climate risk disclosures from critical suppliers.
- Review force majeure clauses, since climate events may or may not qualify depending on wording.
- Co-invest with key suppliers in hardening where the benefit to the buyer's network justifies it.

---

### Common Pitfalls

1. **Relying only on historical frequencies** when hazards are changing.
2. **Mapping Tier 1 only** and missing shared upstream dependencies.
3. **Co-located redundancy,** where a backup supplier sits in the same floodplain or on the same power grid.
4. **Optimizing for the average,** ignoring the tail.
5. **Solving one hazard while creating another** (a drought-resistant site relocated into a flood zone).
6. **One-off projects.** Hazards, supplier footprints, and regulations change, so adaptation is a recurring cycle.
7. **Overstating precision.** Hazard probabilities at site level are uncertain; present ranges and test sensitivity.

---

### Conclusion

Climate adaptation in a tiered network is the practice of locating where hazards meet exposed, vulnerable nodes across all tiers, quantifying the resulting loss, and then choosing among protection, diversification, buffering, flexibility, and risk transfer. The running case showed that a decision can be marginal under today's hazard probability and strongly justified under a plausible stressed one, which is why scenario testing, break-even analysis, and trigger-based plans are central. For larger networks, two-stage stochastic optimization with a tail-risk term formalizes the same logic, and deep-uncertainty methods keep the plan adaptable as evidence evolves.

---

### Related Topics

- Multi-tier supply chain mapping and visibility
- Supply chain risk quantification (TTR/TTS, Monte Carlo simulation)
- Stochastic and robust network design
- Scope 3 emissions accounting and supplier decarbonization
- Business interruption and parametric insurance
- Digital twins for supply network simulation
- Regionalization, nearshoring, and dual-sourcing strategy
- Climate scenario analysis and disclosure frameworks