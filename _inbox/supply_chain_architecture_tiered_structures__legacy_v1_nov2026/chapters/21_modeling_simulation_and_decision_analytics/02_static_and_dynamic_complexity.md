## Static and Dynamic Complexity


### Definition and Scope

**Static complexity** (also called structural or detail complexity) is the complexity of a supply network's design at a point in time. It comes from the number and variety of its elements (nodes, tiers, products, resources, routings) and the connections among them. It is present even if nothing ever changes or goes wrong.

**Dynamic complexity** is the complexity that emerges from how the network behaves over time. It comes from delays, feedback loops, variability, nonlinear responses, and interactions among decision makers, so that cause and effect are separated in time and space. The distinction goes back to Forrester's Industrial Dynamics and was popularized by Senge as "detail complexity" versus "dynamic complexity". In manufacturing and supply networks, Frizelle and Woodcock (1995) and later Sivadasan, Efstathiou, and colleagues formalized both as measurable, information-theoretic quantities.

In a tiered supply chain, a focal firm (the OEM, or original equipment manufacturer) exchanges material, information, and funds with Tier-1, Tier-2, ... Tier-n suppliers and with downstream distributors and customers. Static complexity describes the design of that network. Dynamic complexity describes what the network does when demand, lead times, yields, and disruptions act on it.

**Why the distinction matters for modeling**

- It determines which technique fits: optimization and graph analysis for static structure, simulation and control theory for dynamic behavior.
- It determines which data is needed: master data and network maps for static analysis, time series and event logs for dynamic analysis.
- It determines which interventions work: simplifying the design reduces static complexity, while shortening delays, sharing information, and damping feedback reduces dynamic complexity.

```mermaid
flowchart TD
    ST["Static complexity - structure at a point in time"]
    DY["Dynamic complexity - behavior over time"]
    ST --> ST1["Nodes, tiers, arcs"]
    ST --> ST2["Product and BOM variety"]
    ST --> ST3["Resource and routing variety"]
    ST --> ST4["Planned information content"]
    DY --> DY1["Delays and feedback loops"]
    DY --> DY2["Demand, supply, lead-time variability"]
    DY --> DY3["Nonlinearity and capacity limits"]
    DY --> DY4["Disruption propagation"]
    ST -->|"more elements and links give more paths for variability"| DY
    DY -->|"firefighting adds variants, suppliers, buffers"| ST
```

### Comparison

| Dimension | Static complexity | Dynamic complexity |
| --- | --- | --- |
| Time perspective | Snapshot of the design or plan | Evolution over time |
| Origin | Number, variety, and interconnection of elements | Delays, feedback, variability, nonlinearity |
| Predictability | Deterministic and computable from the design | Behavior can be counterintuitive and emergent |
| Typical measures | Node and arc counts, density, path counts, variant count, static entropy | Queue lengths, schedule deviations, bullwhip ratio, dynamic entropy, stability margins |
| Primary data | Network maps, BOMs, routings, supplier lists | Time series, event logs, order and shipment histories |
| Typical models | Network design optimization, graph analysis, configuration counting | Discrete-event simulation, system dynamics, agent-based simulation, queueing models |
| Typical levers | Standardization, modularity, supplier rationalization | Lead-time reduction, information sharing, policy tuning, buffer placement |
| Example symptom | Thousands of SKUs and hundreds of suppliers | Order oscillations and recurring shortages with no obvious single cause |

### Static Complexity

#### Sources

- **Network size and depth:** the number of facilities, suppliers, and customers, and the number of tiers. With $N$ nodes the maximum number of directed arcs is $N(N-1)$, so the potential for interconnection grows quadratically.
- **Product variety:** the number of finished-goods variants, bill of materials (BOM) levels, and distinct components.
- **Process variety:** routings, changeovers, shared resources, and the number of distinct states a resource can be in.
- **Supply base structure:** the number of suppliers, their differences in capability and size, and the degree to which they share sub-suppliers and resources.
- **Geographic and regulatory dispersion:** countries, transport modes, customs regimes, languages, and time zones.
- **Planned information content:** the volume and variety of forecasts, schedules, and contracts that must be exchanged to execute the plan.

**Combinatorial growth.** If a product has $m$ option groups with $v_1, \ldots, v_m$ variants, the number of configurations is

$$V = \prod_{k=1}^{m} v_k$$

If each of $n$ components can be sourced from any of $s$ qualified suppliers, there are $s^n$ sourcing assignments.

**Example**

- Option groups with 4, 3, 5, 2, and 6 variants give $4 \times 3 \times 5 \times 2 \times 6 = 720$ configurations.
- With $n = 20$ components and $s = 3$ suppliers each, there are $3^{20} = 3{,}486{,}784{,}401$ assignments. Exhaustive enumeration is impractical, which is why sourcing models rely on mixed-integer programming, decomposition, and heuristics.

#### Information-Theoretic Measure (Static Entropy)

Frizelle and Woodcock's approach treats static complexity as the expected amount of information (in bits) needed to describe the state of the system according to the plan. For $M$ resources, where resource $i$ can be in $S_i$ states (for example, processing product type $j$, or idle) with planned probability $p_{ij}$:

$$H_{\text{static}} = -\sum_{i=1}^{M}\sum_{j=1}^{S_i} p_{ij}\log_2 p_{ij}$$

The value rises with the number of resources, the number of states per resource, and how evenly the planned load is spread across states. Published formulations differ in notation and in whether the sum is scaled by $M$, so the form above should be treated as one standard presentation.

**Network-structure metrics**

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Node count $N$, arc count $E$ | Entities and relationships | Basic size |
| Directed density | $E / (N(N-1))$ | Share of possible links that exist |
| Cyclomatic number | $E - N + C$ (undirected view, $C$ components) | Independent cycles, indicating redundancy or loops |
| Source-to-sink path count | Distinct supply paths from raw-material sources to customers | Routing flexibility and combinatorial scale |
| Chokepoint share | Fraction of paths passing through a node | Single-point-of-failure exposure |
| Variant count | $\prod_k v_k$ | Product configuration space |

#### Worked Example 1: Static and Dynamic Entropy

Three resources have planned state probabilities (static) and the system is observed to be "in control" (operating as planned) 80% of the time (dynamic).

**Example**

```python
import math

def entropy(probs):
    """Shannon entropy in bits."""
    return -sum(p * math.log2(p) for p in probs if p > 0)

# Static: planned state probabilities per resource
resources = {
    "R1": [0.50, 0.25, 0.25],
    "R2": [0.25, 0.25, 0.25, 0.25],
    "R3": [0.70, 0.10, 0.10, 0.10],
}
h_by_resource = {name: entropy(p) for name, p in resources.items()}
h_static = sum(h_by_resource.values())

for name, h in h_by_resource.items():
    print(f"{name}: {h:.4f} bits")
print(f"Static entropy: {h_static:.4f} bits")

# Dynamic: control-state probabilities and conditional non-conforming states
p_c = 0.80                      # probability system is in control
p_nc = 1.0 - p_c                # probability system is out of control
cond = [0.4, 0.3, 0.2, 0.1]     # distribution over non-conforming (resource, state) pairs
h_dynamic = entropy([p_c, p_nc]) + p_nc * entropy(cond)
print(f"Dynamic entropy: {h_dynamic:.4f} bits")
```

**Output**

```text
R1: 1.5000 bits
R2: 2.0000 bits
R3: 1.3568 bits
Static entropy: 4.8568 bits
Dynamic entropy: 1.0912 bits
```

**Interpretation**

- R2, with four equally likely states, carries the most information per resource. R3, with a skewed mix, carries less, so concentrating the product mix reduces static complexity without reducing the number of products.
- The dynamic value shows that deviations from plan add information the planners must absorb. If $P_{nc}$ rises from 0.2 to 0.4, the dynamic entropy rises, even though the static design is unchanged.

### Dynamic Complexity

#### Sources

- **Delays:** order processing, production, and transport lags that separate decisions from consequences.
- **Feedback loops:** balancing loops (inventory correction) and reinforcing loops (panic ordering, capacity chasing). Long delays in balancing loops produce oscillation.
- **Variability:** demand variability, yield variability, and lead-time variability, each propagating through the tiers.
- **Nonlinearity:** capacity limits, batching, minimum order quantities, and queueing effects make output disproportionate to input.
- **Multiple decision makers:** each tier reacts to local signals, so system behavior emerges from their interaction.
- **Disruption propagation:** a failure at one node cascades through dependent nodes and can persist after the cause is resolved.

#### Stock-and-Flow View

A basic dynamic building block is the stock (inventory) changed by inflows and outflows:

$$\frac{dI(t)}{dt} = \text{inflow}(t) - \text{outflow}(t)$$

In discrete time, with an order placed at period $t - L$ arriving at period $t$:

$$I_{t+1} = I_t + O_{t-L} - D_t$$

where $I$ is inventory, $O$ is the order quantity, $D$ is demand, and $L$ is the delivery delay in periods.

#### Nonlinearity from Queueing

For a single-server queue with utilization $\rho$, mean service time $\tau$, and squared coefficients of variation of inter-arrival and service times $c_a^2$ and $c_s^2$, the Kingman approximation for mean waiting time is

$$E[W_q] \approx \frac{\rho}{1-\rho}\cdot\frac{c_a^2 + c_s^2}{2}\cdot\tau$$

**Example**

- Take $\tau = 1$ hour and $c_a^2 = c_s^2 = 1$ (so the factor $(c_a^2 + c_s^2)/2 = 1$).
- At $\rho = 0.70$: $E[W_q] \approx 2.33$ hours.
- At $\rho = 0.90$: $E[W_q] \approx 9$ hours.
- At $\rho = 0.95$: $E[W_q] \approx 19$ hours.
- A rise in utilization from 70% to 95% (about 36% more load) increases waiting time about 8 times. Because lead time at one tier is the delay seen by the next, this nonlinearity compounds across tiers.

#### Lead-Time Variability and Buffers

A common safety stock formula with independent demand and lead-time variability is

$$SS = z\sqrt{L\sigma_d^2 + \mu_d^2\sigma_L^2}$$

where $z$ is the service-level factor, $L$ the mean lead time, $\mu_d$ and $\sigma_d$ the per-period demand mean and standard deviation, and $\sigma_L$ the lead-time standard deviation.

**Example**

- With $z = 1.65$, $L = 4$, $\mu_d = 500$, $\sigma_d = 100$: $\sigma_L = 0$ gives $SS = 330$ units, while $\sigma_L = 1$ gives $SS \approx 889$ units.
- Lead-time variability alone raises the required buffer by about 2.7 times.

#### Bullwhip Effect

The **bullwhip effect** is the growth of order variability as one moves upstream from the customer. Documented causes include demand signal processing, order batching, price fluctuations, and rationing or shortage gaming. For a single stage with a moving-average forecast over $p$ periods and an order-up-to policy covering $\ell$ periods, with i.i.d. demand, a standard lower bound on the variance ratio is

$$\text{BWR} = \frac{\operatorname{Var}(q)}{\operatorname{Var}(d)} \ge 1 + \frac{2\ell}{p} + \frac{2\ell^2}{p^2}$$

**Example**

- With $\ell = 2$ and $p = 5$: $1 + 0.8 + 0.32 = 2.12$.
- Two such stages in series give a product of $2.12^2 \approx 4.49$. Exact values depend on the forecasting method, policy, and demand process.

#### Stability and Delay: A Minimal Dynamic Model

Consider an inventory policy that orders the expected demand plus a fraction $\alpha$ of the inventory gap, with delivery delay $L$. Let $x_t = I_t - T$ be the deviation of inventory from target $T$, and assume demand is constant at the level used in the orders. Then

$$x_{t+1} = x_t - \alpha\, x_{t-L}$$

A known stability result for this linear difference equation is that $x_t$ converges to zero if and only if

$$0 < \alpha < 2\sin\!\left(\frac{\pi}{2(2L+1)}\right)$$

Here $\alpha$ plays the role of the correction rate (for example, $\alpha = 1/3$ means the planner tries to close one third of the gap per period). The longer the delay, the smaller the stable range of $\alpha$: aggressive corrections that are fine with short delays cause oscillation or divergence with long delays.

**Example**

```python
import math

def alpha_max(L):
    """Largest stable correction rate for x_{t+1} = x_t - alpha * x_{t-L}."""
    return 2 * math.sin(math.pi / (2 * (2 * L + 1)))

for L in range(0, 6):
    print(f"L={L}  alpha_max={alpha_max(L):.4f}")

def simulate(alpha, L, steps=300, x0=100.0):
    """Deviation from target after an initial disturbance x0 (history = x0)."""
    x = [x0] * (L + 1)
    for t in range(L, steps):
        x.append(x[t] - alpha * x[t - L])
    return x

for alpha in (0.30, 0.50, 0.80):
    x = simulate(alpha, L=2)
    print(f"alpha={alpha:.2f}  max|x| over last 50 steps = {max(abs(v) for v in x[-50:]):.4g}")
```

**Output**

```text
L=0  alpha_max=2.0000
L=1  alpha_max=1.0000
L=2  alpha_max=0.6180
L=3  alpha_max=0.4450
L=4  alpha_max=0.3473
L=5  alpha_max=0.2846
```

- For $L = 2$, the threshold is about 0.618. The simulated deviations for $\alpha = 0.30$ and $\alpha = 0.50$ should decay toward zero (with oscillation at 0.50), while the one for $\alpha = 0.80$ should not decay. Exact printed digits depend on the platform and floating-point behavior.

**Conclusion:** the same decision rule is stable or unstable depending only on the delay, a clear example of dynamic complexity that the static design (one stock, one supplier) does not reveal.

### Interaction Between Static and Dynamic Complexity

- **Structure enables dynamics:** more nodes, tiers, and shared dependencies create more paths for variability and disruptions to propagate.
- **Dynamics expose structure:** an unmapped sub-tier supplier becomes visible only when its delay causes a shortage at a downstream tier.
- **Coping behavior increases structure:** expediting, buffer stock, extra suppliers, and special variants added to cope with instability raise static complexity, which in turn can worsen predictability. This pattern is a common reinforcing loop [Inference: its strength varies by organization and is not quantified here].
- **Information links both:** planned information exchange (static) is supplemented by exception handling and rescheduling (dynamic), so supplier-customer interfaces carry both kinds of complexity.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-label="Static versus dynamic complexity (svg_diagram)">
<rect width="760" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Static vs Dynamic Complexity (svg_diagram)</text>
<rect x="20" y="45" width="340" height="295" fill="#f3f8fc" stroke="#7a9cc0" />
<text x="190" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Static: structure at one instant</text>
<g stroke="#999999" stroke-width="1.2">
<line x1="70" y1="110" x2="150" y2="130" />
<line x1="70" y1="170" x2="150" y2="130" />
<line x1="70" y1="170" x2="150" y2="190" />
<line x1="70" y1="230" x2="150" y2="190" />
<line x1="150" y1="130" x2="230" y2="160" />
<line x1="150" y1="190" x2="230" y2="160" />
<line x1="150" y1="190" x2="230" y2="220" />
<line x1="230" y1="160" x2="310" y2="190" />
<line x1="230" y1="220" x2="310" y2="190" />
</g>
<g stroke="#333333" stroke-width="1.2">
<circle cx="70" cy="110" r="12" fill="#dbe9f6" />
<circle cx="70" cy="170" r="12" fill="#dbe9f6" />
<circle cx="70" cy="230" r="12" fill="#dbe9f6" />
<circle cx="150" cy="130" r="12" fill="#cfe8cf" />
<circle cx="150" cy="190" r="12" fill="#cfe8cf" />
<circle cx="230" cy="160" r="12" fill="#f9d9a8" />
<circle cx="230" cy="220" r="12" fill="#f9d9a8" />
<circle cx="310" cy="190" r="14" fill="#f4cccc" />
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#222222">
<text x="40" y="275">• Count of nodes, tiers, arcs</text>
<text x="40" y="293">• Product and resource variety</text>
<text x="40" y="311">• Measured by density, path counts,</text>
<text x="48" y="326">variant count, static entropy</text>
</g>
<rect x="400" y="45" width="340" height="295" fill="#fdf6ec" stroke="#c9a15a" />
<text x="570" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Dynamic: behavior over time</text>
<line x1="425" y1="190" x2="720" y2="190" stroke="#555555" stroke-width="1" />
<line x1="425" y1="90" x2="425" y2="250" stroke="#555555" stroke-width="1" />
<text x="722" y="205" font-family="Arial, sans-serif" font-size="10" fill="#555555">time</text>
<text x="430" y="86" font-family="Arial, sans-serif" font-size="10" fill="#555555">inventory deviation</text>
<polyline fill="none" stroke="#2a7a3b" stroke-width="2" points="425,190 445,130 470,225 495,160 520,205 545,178 570,196 595,186 620,192 645,189 670,190 720,190" />
<polyline fill="none" stroke="#b03a2e" stroke-width="2" points="425,190 445,150 470,215 495,125 520,245 545,100 570,260 595,95" />
<text x="640" y="170" font-family="Arial, sans-serif" font-size="10" fill="#2a7a3b">short delay: decays</text>
<text x="600" y="108" font-family="Arial, sans-serif" font-size="10" fill="#b03a2e">long delay: grows</text>
<g font-family="Arial, sans-serif" font-size="11" fill="#222222">
<text x="420" y="275">• Delays, feedback, variability</text>
<text x="420" y="293">• Nonlinear responses, bullwhip</text>
<text x="420" y="311">• Measured by variance ratios, queue</text>
<text x="428" y="326">lengths, dynamic entropy, stability</text>
</g>
</svg>

### Modeling Approaches

| Complexity focus | Suitable approach | Typical outputs |
| --- | --- | --- |
| Static: network design and sourcing | Mixed-integer linear programming, network design optimization | Facility and supplier configuration, cost trade-offs |
| Static: combinatorial variety | Decomposition, heuristics, metaheuristics | Near-optimal assignments |
| Static: structure and criticality | Graph and network analysis | Chokepoints, redundancy, path counts |
| Dynamic: variability and queueing | Discrete-event simulation, queueing models | Service levels, utilization, lead-time distributions |
| Dynamic: feedback and delays | System dynamics, control-theoretic analysis | Oscillation, amplification, stability margins |
| Dynamic: autonomous decision makers | Agent-based simulation, game theory | Emergent behavior, equilibria |
| Dynamic: uncertainty | Monte Carlo simulation, stochastic programming | Risk profiles, robust decisions |
| Combined | Simulation-optimization, digital twins | Scenario evaluation of designs under dynamic behavior |

**Modeling trade-offs**

- **Fidelity vs. tractability:** detailed static structure increases data and runtime requirements.
- **Aggregation:** aggregating SKUs or tiers reduces static complexity in the model but can hide the variability that drives dynamic behavior.
- **Validation:** static models are checked against master data, while dynamic models are checked against observed time series and behavior patterns.
- **Behavioral caveat:** results from formulas and simulations depend on assumptions (independence, stationarity, policy form) and may vary in real networks.

### Managing Each Type

**Reducing static complexity**

- Supplier rationalization and component standardization.
- Modular and platform product design.
- Portfolio pruning of low-value variants.
- Consolidating facilities and routings where service is unaffected.

**Reducing or controlling dynamic complexity**

- Shortening lead times and reducing their variability (the stability threshold above shows why).
- Sharing demand and inventory information across tiers.
- Damping reaction policies (smaller correction rates, smoothed forecasts).
- Positioning decoupling points and buffers at identified chokepoints.
- Aligning incentives and contracts to reduce batching and gaming.

**Note:** not all complexity should be eliminated. Variety that customers value and redundancy that provides resilience add value, so the goal is to manage complexity where its cost exceeds its benefit.

### Common Pitfalls

- Treating complexity as a single number instead of separating structural and behavioral sources.
- Measuring only planned (static) information and ignoring the information generated by deviations.
- Judging a design only by its structure, when identical structures can be stable or unstable depending on delays and policies.
- Using average lead times rather than distributions, which hides the variability effect on buffers and stability.
- Attempting to fix dynamic problems (oscillation, bullwhip) by adding structure (suppliers, variants, buffers), which increases static complexity.
- Overfitting a detailed simulation to sparse data and then treating its output as precise.

### Key Points

- Static complexity is structural and describes the number, variety, and interconnection of elements at a point in time. Dynamic complexity is behavioral and emerges from delays, feedback, variability, and nonlinearity.
- Static complexity grows combinatorially (variants multiply, potential links grow quadratically); it can be measured by network metrics and by static entropy over planned resource states.
- Dynamic complexity can be quantified by variance amplification (bullwhip ratio), queueing delay, schedule deviation, and dynamic entropy over out-of-plan states.
- Nonlinear effects are central: waiting time grows sharply as utilization approaches 1, and a fixed correction policy can become unstable as delay increases (stability bound $0 < \alpha < 2\sin(\pi/(2(2L+1)))$ in the minimal model).
- The two types reinforce each other: structure creates propagation paths, and instability prompts coping measures that add structure.
- Modeling method follows the complexity type: optimization and graph analysis for static structure, simulation and system dynamics for dynamic behavior, and combined simulation-optimization or digital twins for both.

### Related Topics

- Information-theoretic measures of operational complexity (Frizelle-Woodcock, Sivadasan et al.)
- Bullwhip effect measurement and mitigation
- System dynamics and the beer distribution game
- Discrete-event and agent-based simulation of supply networks
- Queueing theory and Kingman's approximation
- Control-theoretic analysis of inventory policies
- Supply network mapping and multi-tier visibility
- Product variety management, modularity, and postponement
- Network science metrics for resilience and disruption propagation
- Simulation-optimization and supply chain digital twins