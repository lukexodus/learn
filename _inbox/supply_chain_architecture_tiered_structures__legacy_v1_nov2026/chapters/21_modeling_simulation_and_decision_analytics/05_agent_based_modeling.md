## Agent Based Modeling


### Definition and Scope

**Agent-based modeling (ABM)**, also called agent-based simulation, represents a system as a population of autonomous, interacting **agents**. Each agent has its own state, perceives its local environment, and follows decision rules. System-level behavior is not programmed directly. It **emerges** from many local decisions and interactions. ABM is a bottom-up method: the modeler specifies individual behavior and interaction structure, then observes the resulting aggregate patterns.

In supply chain architecture, agents are typically firms (suppliers, manufacturers, distributors, retailers), decision makers inside firms (buyers, planners), customers, vehicles, or machines. The tiered network (Tier-n suppliers, Tier-1 suppliers, the focal firm or OEM, distribution, customers) is the interaction structure, and the agents' sourcing, ordering, pricing, and contracting rules generate network-level outcomes.

ABM is well suited to questions where heterogeneity, adaptation, and network structure matter:

- How does a disruption at a deep-tier supplier cascade through a network, and how do sourcing breadth, buffers, and network concentration change the outcome?
- How do independent buyers, who learn from experience, distribute orders among suppliers with limited capacity?
- How do trust, reputation, and contract terms evolve among self-interested firms?
- How do adoption decisions (for example, a new traceability or sustainability practice) diffuse through a supplier network?
- How does a supply network form and reconfigure over time as firms add and drop relationships?

**Key characteristics**

- **Autonomy:** agents act on their own rules without a central controller.
- **Heterogeneity:** agents differ in attributes, parameters, and behavior (unlike aggregate models that use average values).
- **Local interaction:** agents interact with neighbors (network partners, nearby agents), not with the whole system.
- **Adaptation and learning:** agents may change behavior based on experience.
- **Emergence:** aggregate patterns (concentration, cascades, oscillations, market shares) arise that are not explicitly coded.
- **Stochasticity:** random activation order, random events, and random decisions mean outputs are distributions, so replication is required.

### Core Concepts

| Concept | Definition | Supply chain example |
| --- | --- | --- |
| **Agent** | An autonomous entity with state and behavior rules | Firm, buyer, truck, customer |
| **State variables / attributes** | Properties that change over time or differ across agents | Inventory, cash, capacity, trust scores, location |
| **Behavior rules** | Decision logic mapping perception to action | Reorder policy, supplier choice, pricing rule |
| **Environment** | The space or context agents act in | Geographic map, market, logistics network |
| **Interaction topology** | Who can interact with whom | Supplier-customer graph, spatial neighborhood |
| **Perception / information set** | What an agent can observe | Own inventory, partner orders, a shared forecast |
| **Adaptation / learning** | Changing rules or parameters from experience | Reinforcement learning, imitation, evolutionary updates |
| **Scheduling** | The order and timing of agent updates | Synchronous, random sequential, event-driven |
| **Emergence** | Macro patterns from micro behavior | Bullwhip, supplier concentration, cascading failures |
| **Observation / output** | Metrics collected from the run | Service level, failed-firm count, order shares |

**Agent architectures**

| Architecture | Description | Typical use |
| --- | --- | --- |
| **Reactive** | Condition-action rules with no internal model | Simple ordering and routing rules |
| **Bounded-rational heuristics** | Rules of thumb such as anchoring and adjustment | Behavioral inventory and ordering models |
| **Utility-based** | Chooses the action with the highest expected utility | Supplier selection, pricing |
| **Learning agents** | Update strategy from feedback (Q-learning, bandits, imitation) | Adaptive sourcing and negotiation |
| **BDI (belief-desire-intention)** | Explicit beliefs, goals, and plans | Negotiation and planning agents in multi-agent systems |
| **Evolutionary / population-based** | Strategies reproduce, mutate, and are selected | Strategy evolution in competitive supply networks |

### The ABM Simulation Loop

```mermaid
flowchart TD
    A["Initialize: create agents, assign attributes, build network and environment"] --> B["Set time t = 0"]
    B --> C{"End condition reached?"}
    C -- "No" --> D["Update environment and apply exogenous events"]
    D --> E["Choose activation order of agents"]
    E --> F["For each agent: perceive, decide using rules, act, update state"]
    F --> G["Agents with learning update beliefs or strategies"]
    G --> H["Record outputs and statistics"]
    H --> I["Advance t"]
    I --> C
    C -- "Yes" --> J["Aggregate across replications and analyze"]
```

**Scheduling choices matter**

| Scheme | Behavior | Consideration |
| --- | --- | --- |
| **Synchronous (parallel) update** | All agents decide from the same previous-state snapshot, then update together | Avoids order artifacts and suits time-stepped models |
| **Random sequential update** | Agents act one at a time in a random order each step | Avoids systematic order bias, and results depend on the random order |
| **Fixed sequential update** | Agents act in the same order each step | Can create artificial advantages and should be avoided unless the order is meaningful |
| **Event-driven** | Agent actions are scheduled at event times | Suits models combining ABM with discrete event simulation |

Update scheme, time-step size, and tie-breaking are modeling decisions that can change results, so they should be stated and tested.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img" aria-label="Agents, network, and internal decision cycle (svg_diagram)">
<rect width="760" height="430" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Agents, Network, and Decision Cycle (svg_diagram)</text>
<rect x="20" y="45" width="370" height="365" fill="#f6f9fc" stroke="#7a9cc0" />
<text x="205" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Interaction network (tiers)</text>
<g stroke="#999999" stroke-width="1.3">
<line x1="70" y1="120" x2="160" y2="110" />
<line x1="70" y1="120" x2="160" y2="190" />
<line x1="70" y1="230" x2="160" y2="190" />
<line x1="70" y1="230" x2="160" y2="270" />
<line x1="70" y1="330" x2="160" y2="270" />
<line x1="160" y1="110" x2="250" y2="150" />
<line x1="160" y1="190" x2="250" y2="150" />
<line x1="160" y1="190" x2="250" y2="250" />
<line x1="160" y1="270" x2="250" y2="250" />
<line x1="250" y1="150" x2="340" y2="200" />
<line x1="250" y1="250" x2="340" y2="200" />
</g>
<g stroke="#333333" stroke-width="1.3">
<circle cx="70" cy="120" r="14" fill="#dbe9f6" />
<circle cx="70" cy="230" r="14" fill="#dbe9f6" />
<circle cx="70" cy="330" r="14" fill="#dbe9f6" />
<circle cx="160" cy="110" r="14" fill="#cfe8cf" />
<circle cx="160" cy="190" r="14" fill="#cfe8cf" />
<circle cx="160" cy="270" r="14" fill="#cfe8cf" />
<circle cx="250" cy="150" r="14" fill="#f9d9a8" />
<circle cx="250" cy="250" r="14" fill="#f9d9a8" />
<circle cx="340" cy="200" r="17" fill="#f4cccc" />
</g>
<g font-family="Arial, sans-serif" font-size="10" fill="#222222" text-anchor="middle">
<text x="70" y="148">Tier 3</text>
<text x="160" y="300">Tier 2</text>
<text x="250" y="280">Tier 1</text>
<text x="340" y="232">OEM</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#222222">
<text x="35" y="368">Each node is an agent with its own state.</text>
<text x="35" y="384">Links carry orders, shipments, and information.</text>
<text x="35" y="400">Disruptions and policies change agent states.</text>
</g>
<rect x="410" y="45" width="330" height="365" fill="#fdf6ec" stroke="#c9a15a" />
<text x="575" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Inside one agent</text>
<g stroke="#333333" stroke-width="1.3">
<rect x="450" y="85" width="250" height="44" fill="#ffffff" />
<rect x="450" y="150" width="250" height="44" fill="#ffffff" />
<rect x="450" y="215" width="250" height="44" fill="#ffffff" />
<rect x="450" y="280" width="250" height="44" fill="#ffffff" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<text x="575" y="104" font-weight="bold">1. Perceive</text>
<text x="575" y="120" font-size="10">partner states, orders, own inventory</text>
<text x="575" y="169" font-weight="bold">2. Decide</text>
<text x="575" y="185" font-size="10">rule, heuristic, or learned policy</text>
<text x="575" y="234" font-weight="bold">3. Act</text>
<text x="575" y="250" font-size="10">order, ship, switch supplier, produce</text>
<text x="575" y="299" font-weight="bold">4. Update and learn</text>
<text x="575" y="315" font-size="10">state, beliefs, trust, strategy</text>
</g>
<g stroke="#444444" stroke-width="1.8" fill="none">
<line x1="575" y1="130" x2="575" y2="148" marker-end="url(#arrABM)" />
<line x1="575" y1="195" x2="575" y2="213" marker-end="url(#arrABM)" />
<line x1="575" y1="260" x2="575" y2="278" marker-end="url(#arrABM)" />
<polyline points="450,302 428,302 428,107 448,107" marker-end="url(#arrABM)" />
</g>
<text x="575" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Aggregate patterns (cascades, shares,</text>
<text x="575" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">amplification) emerge from many such cycles.</text>
</svg>

### Interaction Structures and Supply Networks

The network topology strongly affects emergent behavior. Supply networks are commonly modeled as directed graphs $G = (V, E)$ where nodes are firms and edges are supply relationships.

| Topology | Generation rule | Properties relevant to supply networks |
| --- | --- | --- |
| **Random (Erdős-Rényi)** | Each possible edge exists with probability $p$ | Homogeneous degrees, useful as a baseline |
| **Tiered random** | Each firm picks $k$ suppliers uniformly from the tier below | Simple multi-tier structure with controllable sourcing breadth |
| **Preferential attachment** | A new link attaches to node $i$ with probability $\propto k_i$ | Produces hubs and heavy-tailed degree distributions |
| **Small-world** | Regular lattice with random rewiring | Short paths with local clustering |
| **Empirical network** | Built from transaction, customs, or survey data | Most realistic, but sub-tier data is often incomplete |

**Preferential attachment.** The probability that a new firm connects to an existing firm $i$ with degree $k_i$ is

$$P(i) = \frac{k_i}{\sum_{j} k_j}$$

This rich-get-richer rule produces a few heavily depended-upon suppliers. A related practical weighting, used in the first worked example, picks suppliers with probability proportional to $1/(\text{rank})$ to create concentration.

**Resilience implications.** Networks with hubs tend to tolerate random failures while being vulnerable to targeted failures of the hubs. This pattern is often called **robust yet fragile**, and the first worked example reproduces it.

**Redundancy arithmetic.** If a firm picks $k$ suppliers and a fraction $p$ of the suppliers in the tier below are disrupted, the probability that all its suppliers are disrupted under random selection without replacement from $n$ suppliers with $m = pn$ disrupted is

$$P_{\text{all down}} = \frac{\binom{m}{k}}{\binom{n}{k}} \approx p^{k} \ \text{(for large } n\text{)}$$

so each additional supplier cuts the exposure by roughly a factor of $p$ under random, independent disruptions.

### Modeling Process: The ODD Protocol

The **ODD protocol** (Overview, Design concepts, Details; Grimm et al.) is a standard template for documenting agent-based models so that others can understand and reproduce them.

| Element | Content |
| --- | --- |
| **Purpose** | The question the model answers |
| **Entities, state variables, and scales** | Agent types, attributes, time step, horizon, spatial or network extent |
| **Process overview and scheduling** | Order of actions per step and update scheme |
| **Design concepts** | Emergence, adaptation, objectives, learning, prediction, sensing, interaction, stochasticity, collectives, observation |
| **Initialization** | Initial agents, parameters, network |
| **Input data** | External data driving the model (demand series, disruption scenarios) |
| **Submodels** | Detailed equations and rules for each process |

**Typical workflow**

1. Define the question and the system boundary (which tiers, which decisions, which time scale).
2. Identify agent types and the decisions that matter for the question.
3. Choose interaction topology and information structure.
4. Specify behavior rules from data, interviews, theory, or experiments.
5. Implement, verify, and run replications.
6. Calibrate, validate, and perform sensitivity analysis.
7. Run scenarios and interpret results with their uncertainty.

### Supply Chain Applications

| Application | Agents | Rules and mechanisms | Emergent outcome |
| --- | --- | --- | --- |
| **Disruption propagation** | Firms in tiers | Sourcing links, buffers, restart conditions | Cascades, downtime, recovery time |
| **Adaptive supplier selection** | Buyers, suppliers | Learning from delivery performance, capacity limits | Order concentration, load balancing |
| **Ordering and bullwhip** | Echelon decision makers | Heuristic ordering with heterogeneous parameters | Variance amplification, oscillation |
| **Contracting and negotiation** | Buyers, sellers | Contract-net protocol, bargaining, reputation | Contract structures, trust networks |
| **Network formation** | Firms | Partner search, switching costs, preferential attachment | Hubs, tier structure |
| **Technology or practice adoption** | Firms | Imitation, regulation, peer pressure | Adoption diffusion curves |
| **Logistics and routing** | Vehicles, depots, shippers | Local routing and auction rules | Congestion, consolidation |
| **Consumer behavior** | Households | Heterogeneous preferences and social influence | Demand patterns, returns |
| **Competition and pricing** | Firms | Strategic pricing and capacity decisions | Market shares, price cycles |
| **Digital twin** | Representations of real entities | Live data and decision rules | Near-term scenario evaluation |

**Multi-agent systems for decision support.** Beyond simulation, agent technology can implement decentralized planning, where software agents represent firms or resources and negotiate (for example, using auctions or the contract-net protocol). Simulation models and operational multi-agent systems share concepts but differ in purpose.

### Worked Example 1: Cascading Disruption in a Tiered Network

**Question:** how do sourcing breadth, buffer stock, network concentration, and the type of disruption (random or targeted) affect downtime at the OEM and the share of firm-days lost across the network?

**Agents and structure**

- Four tiers: 40 Tier-3 firms, 24 Tier-2 firms, 12 Tier-1 firms, and 1 OEM.
- Each firm above Tier-3 buys from $k$ suppliers in the tier below. Two topologies: **random** (uniform supplier choice) and **concentrated** (supplier choice weighted by $1/\text{rank}$, creating hubs).
- Each firm holds a buffer of $B$ days of input cover.

**Behavior rule (each day, from the previous day's states)**

- If at least one supplier was operational, the firm operates and refills its buffer by one day (up to $B$).
- Otherwise the firm consumes one day of buffer. When the buffer is empty, the firm stops.
- A stopped firm restarts as soon as a supplier is operational again.

**Disruption:** at day 5, 40% of Tier-3 firms (16 firms) stop for 30 days. The hit set is either chosen at random or **targeted** at the Tier-3 firms with the most Tier-2 customers. The horizon is 100 days, and each scenario uses 300 replications with different seeds.

**Metrics:** mean OEM down-days, and the mean percentage of firm-days lost across Tier-2, Tier-1, and the OEM.

**Example**

```python
import random, statistics

def build_network(rng, sizes, k, concentrated):
    """suppliers[t][i] = indices of the tier t-1 firms that firm i of tier t buys from."""
    suppliers = [None]                                   # Tier-3 (index 0) has no modeled suppliers
    for t in range(1, len(sizes)):
        n_below = sizes[t - 1]
        weights = [1.0 / (j + 1) for j in range(n_below)] if concentrated else [1.0] * n_below
        tier = []
        for _ in range(sizes[t]):
            chosen = set()
            while len(chosen) < min(k, n_below):
                chosen.add(rng.choices(range(n_below), weights=weights)[0])
            tier.append(sorted(chosen))
        suppliers.append(tier)
    return suppliers

def run(k, buffer_days, concentrated, targeted, seed, sizes=(40, 24, 12, 1),
        p_hit=0.4, outage=30, t_hit=5, horizon=100):
    rng = random.Random(seed)
    sup = build_network(rng, list(sizes), k, concentrated)
    op  = [[True] * n for n in sizes]                    # operational flag per firm
    buf = [[buffer_days] * n for n in sizes]             # days of input cover per firm
    n3 = sizes[0]
    n_hit = round(p_hit * n3)
    if targeted:                                         # hit the most depended-upon Tier-3 firms
        load = [0] * n3
        for lst in sup[1]:
            for s in lst:
                load[s] += 1
        hit = sorted(range(n3), key=lambda i: (-load[i], i))[:n_hit]
    else:
        hit = rng.sample(range(n3), n_hit)
    oem_down, lost, total = 0, 0, 0
    for day in range(horizon):
        if t_hit <= day < t_hit + outage:
            for i in hit:
                op[0][i] = False
        elif day == t_hit + outage:
            for i in hit:
                op[0][i] = True
        prev = [row[:] for row in op]                    # synchronous update from the previous day
        for t in range(1, len(sizes)):
            for i in range(sizes[t]):
                if any(prev[t - 1][s] for s in sup[t][i]):   # at least one supplier is up
                    buf[t][i] = min(buffer_days, buf[t][i] + 1)
                    op[t][i] = True
                elif buf[t][i] > 0:                          # run on buffer stock
                    buf[t][i] -= 1
                else:                                        # buffer exhausted: firm stops
                    op[t][i] = False
        oem_down += (not op[-1][0])
        for t in range(1, len(sizes)):
            lost += sizes[t] - sum(op[t])
            total += sizes[t]
    return oem_down, 100.0 * lost / total

R = 300
scen = [("random", False, False), ("random", False, True),
        ("concentrated", True, False), ("concentrated", True, True)]
print("Mean OEM down-days / mean % firm-days lost (Tiers 2, 1, OEM); 300 replications")
print("columns: topology + disruption (rnd = random hit, tgt = targeted hit)")
print(f"{'k':>2} {'B':>3} | {'rand+rnd':>14} {'rand+tgt':>14} {'conc+rnd':>14} {'conc+tgt':>14}")
for k in (1, 2, 3):
    for B in (0, 5, 10):
        row = []
        for _, conc, targ in scen:
            xs = [run(k, B, conc, targ, seed=s) for s in range(R)]
            row.append((statistics.mean(x[0] for x in xs), statistics.mean(x[1] for x in xs)))
        print(f"{k:>2} {B:>3} | " + " ".join(f"{a:>6.2f}/{b:>5.1f}%" for a, b in row))
```

**Output**

```text
Mean OEM down-days / mean % firm-days lost (Tiers 2, 1, OEM); 300 replications
columns: topology + disruption (rnd = random hit, tgt = targeted hit)
 k   B |       rand+rnd       rand+tgt       conc+rnd       conc+tgt
 1   0 |  10.50/ 12.0%  27.40/ 27.2%  11.60/ 11.5%  30.00/ 29.9%
 1   5 |   5.25/  9.3%  13.70/ 20.9%   5.80/  8.8%  15.00/ 23.1%
 1  10 |   0.00/  6.5%   0.00/ 14.7%   0.00/  6.2%   0.00/ 16.2%
 2   0 |   0.10/  3.2%   2.60/ 13.5%   0.10/  3.2%  14.20/ 22.3%
 2   5 |   0.05/  2.6%   1.30/ 10.8%   0.05/  2.7%   7.10/ 17.4%
 2  10 |   0.00/  2.0%   0.00/  8.0%   0.00/  2.1%   0.00/ 12.5%
 3   0 |   0.00/  1.3%   0.00/  5.7%   0.00/  1.2%   1.30/ 14.6%
 3   5 |   0.00/  1.1%   0.00/  4.7%   0.00/  1.0%   0.65/ 11.8%
 3  10 |   0.00/  0.9%   0.00/  3.8%   0.00/  0.8%   0.00/  8.9%
```

**Verification against an analytic approximation.** For the random topology with random disruption and $B = 0$, a firm stops when all its suppliers are hit, with the hypergeometric probability above ($m = 16$, $n = 40$). Weighting Tier-2 (24 firms), Tier-1 (12 firms), and the OEM (1 firm) by their share of the 37 modeled firms, and scaling by the outage share of the horizon (30/100), the approximation gives:

| Sourcing $k$ | Analytic approximation | Simulated |
| --- | --- | --- |
| 1 | 12.0% | 12.0% |
| 2 | 3.2% | 3.2% |
| 3 | 1.1% | 1.3% |

The approximation treats failures at higher tiers as independent. The small difference at $k = 3$ is plausibly due to this approximation and sampling variability [Inference], and the close overall match supports the correctness of the implementation.

**Interpretation**

- **Redundancy has the largest effect under random disruption.** Moving from one to two suppliers per firm cuts the share of firm-days lost from about 12% to about 3%, and OEM downtime nearly disappears.
- **Buffers add in series.** Each modeled tier contributes $B$ days of cover before propagating the shock, so under single sourcing the OEM's downtime from a 30-day outage is roughly $\max(0,\,30 - 3B)$ when its chain is hit. For example, the targeted scenario with $B = 5$ gives 15.0 days, and $B = 10$ gives 0 days.
- **Topology matters mainly under targeted disruption.** With random disruption, random and concentrated networks give almost the same results. With targeted disruption and $k = 2$, $B = 0$, OEM down-days rise from 2.6 (random topology) to 14.2 (concentrated topology). This is the robust-yet-fragile pattern of hub-dominated networks.
- **Redundancy and buffers are partly substitutes.** In the concentrated, targeted case, $k = 3$ or $B = 10$ (at $k = 2$) removes most OEM downtime, but network-wide firm-days lost remain large (8.9% to 14.6%), so protecting the OEM does not mean protecting the network.
- **Caveats:** the model is stylized (binary firm states, one-day buffer arithmetic, instantaneous restart, no capacity reallocation, no recovery lag, and no switching to new suppliers). Quantitative results depend on these assumptions and may vary under other formulations.

### Worked Example 2: Adaptive Supplier Selection with Capacity Limits

**Question:** when many buyers learn from their own experience which supplier to use, what allocation emerges, and how does it compare with random choice and with a centralized benchmark?

**Agents**

- 60 buyers, each placing one order per period.
- 5 suppliers with on-time reliabilities 0.97, 0.92, 0.85, 0.75, and 0.60 and a capacity of 20 orders per period each. Orders above capacity (chosen at random among those received) are not served and count as failures.
- **Heterogeneous buyers:** each buyer draws its own learning rate $\alpha \in [0.05, 0.30]$ and exploration rate $\epsilon \in [0.02, 0.15]$.

**Behavior rules**

- **Learning buyer:** keeps a value estimate $Q_j$ for each supplier (initialized at 1.0), picks the supplier with the highest estimate with probability $1-\epsilon$ (ties broken at random), and otherwise explores at random. After each order it updates $Q_j \leftarrow Q_j + \alpha\,(\text{outcome} - Q_j)$, where the outcome is 1 for on-time delivery and 0 otherwise.
- **Random baseline:** each buyer picks a supplier uniformly at random.
- **Informed-greedy baseline:** every buyer knows the reliabilities and always picks the most reliable supplier, ignoring congestion.
- **Centralized benchmark:** fill suppliers in order of reliability up to capacity.

Each scenario uses 20 replications of 600 periods, and results are measured over the final 200 periods.

**Example**

```python
import random, statistics, math

REL = [0.97, 0.92, 0.85, 0.75, 0.60]      # base on-time reliability of 5 suppliers
CAP = 20                                    # orders each supplier can handle per period
N_BUYERS = 60

class Buyer:
    def __init__(self, rng):
        self.alpha = rng.uniform(0.05, 0.30)     # heterogeneous learning rates
        self.eps = rng.uniform(0.02, 0.15)       # heterogeneous exploration rates
        self.q = [1.0] * len(REL)                # optimistic initial value estimates
    def choose(self, rng, mode):
        if mode == "random":
            return rng.randrange(len(REL))
        if mode == "informed_greedy":            # everyone knows reliabilities, ignores congestion
            return max(range(len(REL)), key=lambda j: REL[j])
        if rng.random() < self.eps:              # adaptive learner: epsilon-greedy
            return rng.randrange(len(REL))
        best = max(self.q)
        return rng.choice([j for j, v in enumerate(self.q) if v == best])
    def learn(self, j, outcome):
        self.q[j] += self.alpha * (outcome - self.q[j])

def simulate(mode, seed, periods=600, measure_from=400):
    rng = random.Random(seed)
    buyers = [Buyer(rng) for _ in range(N_BUYERS)]
    on_time, share = [], [0] * len(REL)
    for t in range(periods):
        choices = [b.choose(rng, mode) for b in buyers]
        queues = [[] for _ in REL]
        for i, j in enumerate(choices):
            queues[j].append(i)
        outcome = [0] * N_BUYERS
        for j, q in enumerate(queues):
            rng.shuffle(q)
            for i in q[:CAP]:                    # orders beyond capacity are not served
                outcome[i] = 1 if rng.random() < REL[j] else 0
        for i, b in enumerate(buyers):
            b.learn(choices[i], outcome[i])
        if t >= measure_from:
            on_time.append(sum(outcome) / N_BUYERS)
            for j in choices:
                share[j] += 1
    n_obs = (periods - measure_from) * N_BUYERS
    return statistics.mean(on_time), [s / n_obs for s in share]

reps = 20
for mode in ("random", "informed_greedy", "learning"):
    results = [simulate(mode, seed=s) for s in range(reps)]
    ot = [r[0] for r in results]
    m = statistics.mean(ot); h = 2.093 * statistics.stdev(ot) / math.sqrt(reps)
    sh = [statistics.mean(r[1][j] for r in results) for j in range(len(REL))]
    print(f"{mode:16s} on-time rate {m:.3f} +/- {h:.3f}   order shares: " +
          " ".join(f"{x:.2f}" for x in sh))

# centralized benchmark: fill suppliers in order of reliability up to capacity
remaining, served = N_BUYERS, 0.0
for r in sorted(REL, reverse=True):
    take = min(CAP, remaining)
    served += take * r
    remaining -= take
print(f"{'central optimum':16s} on-time rate {served / N_BUYERS:.3f}")
```

**Output**

```text
random           on-time rate 0.818 +/- 0.001   order shares: 0.20 0.20 0.20 0.20 0.20
informed_greedy  on-time rate 0.324 +/- 0.000   order shares: 1.00 0.00 0.00 0.00 0.00
learning         on-time rate 0.862 +/- 0.002   order shares: 0.36 0.34 0.21 0.07 0.03
central optimum  on-time rate 0.913
```

**Interpretation**

- **Individually sensible, collectively poor.** When every buyer chases the most reliable supplier, 60 orders hit a capacity of 20, so the system on-time rate collapses to about 0.32, far below even random choice (0.82). This is a congestion externality.
- **Learning produces a self-organized allocation.** Buyers do not know about capacity, but failed orders lower their estimates and push them toward other suppliers. The resulting shares (about 0.36, 0.34, 0.21, 0.07, 0.03) loosely resemble the centralized pattern of filling the best suppliers up to capacity. The on-time rate of 0.862 is above random (0.818) and below the central optimum (0.913).
- **The gap to the optimum has plausible sources.** Continued exploration, noisy value estimates, and the random rationing of excess orders all send some orders to poor suppliers or to over-subscribed ones [Inference: the individual contributions were not separated in this experiment].
- **Emergence and heterogeneity:** the allocation is a property of the interacting population. Changing the number of buyers, the capacities, or the distribution of learning rates would change the outcome, which is why such parameters belong in sensitivity analysis.
- **Caveat:** results depend on the learning rule, parameter ranges, the rationing rule, and the horizon, and they may vary under other specifications.

**Conclusion:** the two examples show typical ABM findings: network structure and heterogeneity shape resilience (Example 1), and local adaptation can yield partly efficient but not optimal aggregate outcomes (Example 2). Neither result is visible in an aggregate model that uses average values.

### Calibration, Verification, and Validation

**Verification (is the model implemented correctly?)**

| Technique | Purpose |
| --- | --- |
| Analytic cross-check | Compare with closed-form results on simplified cases, as in Example 1 |
| Unit and conservation tests | Confirm that quantities (orders, units) are neither created nor lost |
| Extreme-value tests | Zero disruption, one agent, or full redundancy should give predictable results |
| Deterministic runs | Remove randomness to trace behavior step by step |
| Code review and reproducibility | Fixed seeds, versioned code, and documented parameters |

**Validation (is the model adequate for its purpose?)**

| Technique | Description |
| --- | --- |
| **Pattern-oriented modeling** | Test whether the model reproduces multiple observed patterns at different scales and levels, not just one aggregate series |
| **Stylized facts** | Check that the model reproduces known qualitative regularities (heavy-tailed degree distributions, cascades, amplification) |
| **Face validation** | Review rules and results with domain experts |
| **Empirical validation** | Compare outputs with historical data, ideally on data not used for calibration |
| **Docking (model-to-model comparison)** | Compare with another model type (system dynamics, discrete event, analytic) on shared scenarios |
| **Behavioral experiments** | Estimate agent decision rules from experimental or survey data (for example, beer-game studies) |

**Calibration.** Parameters can be estimated by minimizing the distance between model and observed summary statistics (for example, with simulated method of moments, approximate Bayesian computation, or history matching). Because many parameter sets can fit equally well, report identifiability concerns and test robustness.

**Sensitivity and uncertainty analysis**

- **One-at-a-time** sweeps for a first look.
- **Morris screening** to rank influential inputs cheaply.
- **Variance-based (Sobol) indices** to apportion output variance among inputs and interactions.
- **Replications:** because runs are stochastic, run enough replications to estimate means with confidence intervals (for example, $\bar{x} \pm t_{n-1,1-\alpha/2}\,s/\sqrt{n}$), and report distributions or percentiles for risk metrics, not only means.
- **Structural sensitivity:** test alternative update schemes, network structures, and rule specifications, not just numerical parameters.

### Comparison with Other Modeling Approaches

| Aspect | Agent-based modeling | System dynamics | Discrete event simulation | Analytical models |
| --- | --- | --- | --- | --- |
| Unit of analysis | Autonomous heterogeneous agents | Aggregate stocks and flows | Entities flowing through processes | Aggregate distributions or optimization variables |
| Source of behavior | Individual rules and interactions | Feedback loop structure | Event logic and resource contention | Mathematical structure |
| Heterogeneity | Natural | Limited, requires arrays or subscripts | Entity attributes | Usually limited |
| Network structure | Explicit | Usually implicit or aggregated | Explicit routing, limited network adaptation | Stylized |
| Adaptation and learning | Natural | Via policy structure | Limited | Via equilibrium concepts |
| Strengths | Emergence, heterogeneity, network effects | Feedback, delays, long-term policy | Queueing, operations, resources | Speed, insight, optimality |
| Weaknesses | Calibration, validation, computational cost, many free parameters | Hides individual variation | Weak for adaptive behavior | Limited realism |
| Typical question | How do local decisions and structure produce system patterns? | Why does the system oscillate or amplify? | What are service level and utilization? | What is the optimal policy under assumptions? |

**Hybrid approaches.** Common combinations include ABM with discrete event simulation (agents make decisions, and events model operations), ABM with system dynamics (agent decisions inside a feedback structure), and ABM with optimization (agents call solvers for local decisions). Multi-method platforms support these combinations.

### Software Tools

| Tool | Notes |
| --- | --- |
| **NetLogo** | Free, widely used for teaching and prototyping, grid and network models |
| **Mesa** (Python) | Open-source Python framework with scheduling, grids, networks, and data collection |
| **Repast (Simphony, Repast4Py)** | Open-source agent-based modeling toolkits for Java and Python, designed for larger models |
| **MASON** | Open-source Java toolkit for fast ABM |
| **AnyLogic** | Commercial multi-method platform (ABM, DES, system dynamics) with supply chain libraries |
| **GAMA** | Open-source platform with strong GIS support |
| **Agents.jl** | Julia package for fast agent-based simulation |
| **FLAME GPU** | GPU-based framework for very large agent populations |
| **JADE and other multi-agent platforms** | Frameworks for implementing communicating software agents, used for decentralized decision systems |
| **Custom code (Python, C++, Julia)** | Full control, as in the worked examples |

Features and versions change, so verify current documentation before selecting a tool.

### Computational and Reproducibility Practices

- **Seeds and streams:** fix and record random seeds, and use separate random streams for independent sources of randomness when comparing scenarios (common random numbers).
- **Parallel replications:** replications are independent, so they parallelize easily across processes or machines.
- **Data collection:** record agent-level and aggregate outputs deliberately, because storing everything at every step can dominate memory.
- **Documentation:** publish the ODD description, code, parameter files, and software versions so others can reproduce results.
- **Performance:** vectorize or use compiled kernels for large populations, avoid $O(N^2)$ pairwise interaction scans when a neighbor list suffices, and consider GPU frameworks for populations in the millions.

### Common Pitfalls

- **Unjustified complexity:** adding agents, attributes, and rules that the question does not need produces many free parameters and hard-to-interpret results. Start simple.
- **Arbitrary behavior rules:** rules without empirical or theoretical support can produce any desired result. Ground rules in data, experiments, or established behavioral theory.
- **Ignoring stochasticity:** reporting a single run misrepresents the results, so use replications and confidence intervals.
- **Hidden scheduling artifacts:** the update order (fixed versus random, synchronous versus sequential) can change outcomes, so test alternatives.
- **Poor initialization:** unrepresentative starting states and missing warm-up produce transient artifacts.
- **Weak validation:** matching one aggregate time series is not enough, because many different models can fit it. Use multiple patterns and out-of-sample tests.
- **Equifinality in calibration:** many parameter combinations may fit equally well, so report parameter uncertainty.
- **Data gaps at deep tiers:** sub-tier relationships are often unknown, and assumed network structures need explicit sensitivity analysis.
- **Confusing emergence with a mere bug:** surprising results should be traced to mechanisms and checked against verification tests before interpreting them.
- **Over-reading stylized results:** toy-model magnitudes are not forecasts. Use them to understand mechanisms and compare policies, and calibrate before making quantitative claims.
- **Behavioral caveat:** simulated outcomes depend on the assumed rules, network, parameters, and scheduling, and they may vary in real systems.

**Key Points**

- ABM models a system as autonomous, heterogeneous, interacting agents whose local rules and interactions produce emergent system-level behavior.
- The core elements are agents (state and rules), an environment, an interaction topology (often a tiered supply network), scheduling, and observation of aggregate outputs.
- Network structure and heterogeneity shape outcomes: in the cascade example, extra suppliers cut firm-days lost from about 12% to about 3%, buffers delayed propagation additively by tier, and hub-dominated networks were fragile to targeted disruption but not to random disruption.
- Adaptive agents can self-organize into partly efficient allocations: in the supplier-selection example, learning buyers reached an on-time rate of 0.862, compared with 0.818 for random choice, 0.324 when all buyers chased the best supplier, and 0.913 for the centralized benchmark.
- The ODD protocol standardizes model documentation, and pattern-oriented modeling, docking, sensitivity analysis, and replication support credibility.
- Verification should include analytic cross-checks (as in the redundancy arithmetic) and conservation tests, and validation should use multiple patterns and expert review.
- ABM complements system dynamics (feedback structure), discrete event simulation (operations and queues), and analytic models (optimality), and hybrids are common.
- Results are conditional on assumed rules, parameters, and topologies, so report uncertainty and test structural alternatives.

**Related Topics**

- ODD protocol and model documentation standards
- Network science metrics and generative network models for supply networks
- Supply chain resilience and cascading failure analysis
- Behavioral operations and anchoring-and-adjustment ordering heuristics
- Reinforcement learning and multi-armed bandits for supplier selection
- Contract-net protocol, auctions, and decentralized negotiation in multi-agent systems
- Pattern-oriented modeling, docking, and approximate Bayesian calibration
- Global sensitivity analysis (Morris and Sobol methods)
- Hybrid simulation (ABM with discrete event simulation or system dynamics)
- Simulation-optimization and digital twins for supply networks
- Mesa, NetLogo, and Repast workflows for supply chain models