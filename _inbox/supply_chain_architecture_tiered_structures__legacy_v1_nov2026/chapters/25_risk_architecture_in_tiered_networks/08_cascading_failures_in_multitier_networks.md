## Cascading Failures in Multitier Networks


A **cascading failure** occurs when the failure of one node or link in a network triggers the failure of dependent nodes, which in turn trigger further failures, so that the system-level loss far exceeds the original disturbance. A **multitier network** is a supply network organized into dependency layers: the original equipment manufacturer (OEM, Tier 0) buys from Tier 1 suppliers, who buy from Tier 2 suppliers, and so on down to Tier N raw-material and commodity sources. Cascades are especially damaging in these networks because the lower tiers are hard to see from the top, and a disruption there can reach the OEM after a delay that is long enough to be missed.

### Core Concepts

| Term | Definition |
| --- | --- |
| Initiating shock | The first disruption: a plant fire, a port closure, a bankruptcy, a cyberattack or a demand collapse. |
| Propagation channel | The dependency type that carries failure to the next node (physical flow, demand, finance, information). |
| Absorption capacity | Buffers, alternate sources and surge capacity that let a node tolerate an upstream loss without failing. |
| Time-to-survive (TTS) | How long a node can keep meeting demand after a supply disruption begins. |
| Time-to-recover (TTR) | How long a disrupted node takes to return to normal output. |
| Common-cause node | An upstream node shared by suppliers that appear independent. |
| Ripple effect | Disruption propagating through the network, as distinct from the demand-variability amplification called the bullwhip effect. |

**Key Points**

- A cascade is a property of network structure plus node-level absorption capacity, not of the initiating shock alone.
- Failure in a tiered network travels both downstream (supply loss) and upstream (demand distortion, payment default).
- The central design question is whether TTS exceeds TTR at every critical dependency.
- Apparent redundancy at one tier is worthless if the redundant suppliers share an upstream dependency.

### Structural Origins of Vulnerability

| Driver | Mechanism | Effect on cascades |
| --- | --- | --- |
| Sub-tier opacity | Buyers contract with Tier 1 only and often cannot name Tier 2 or Tier 3 suppliers. | Hidden dependencies are never buffered or monitored. |
| Concentration | A few facilities or regions supply a large share of a component. | One shock disables many downstream firms at once. |
| Common-cause nodes | Several Tier 1 or Tier 2 suppliers depend on the same Tier 3 source. | Dual sourcing at one tier fails simultaneously. |
| Lean inventory | Just-in-time practice minimizes buffers. | TTS is short, so failure arrives fast. |
| Long lead times | Slow replenishment and requalification. | TTR is long, so buffers are exhausted. |
| High capacity utilization | Little spare capacity at surviving suppliers. | Redistributed demand overloads alternates. |
| Financial coupling | Trade credit, supply-chain finance, thin equity. | A customer's collapse spreads as supplier distress. |
| Geographic clustering | Co-located suppliers share hazards. | One natural event hits several tiers. |
| Component specificity | Qualified parts, tooling or certification requirements. | Substitution takes months, not days. |

### Propagation Channels

| Channel | Mechanism | Primary direction | Typical speed |
| --- | --- | --- | --- |
| Physical supply | An input is unavailable, so production stops once buffers are depleted. | Downstream | Days to weeks (set by buffers) |
| Demand | Orders are cancelled or inflated, producing the bullwhip effect and capacity whiplash. | Upstream | Weeks to months |
| Financial | Receivables go unpaid, credit tightens and suppliers become insolvent. | Both | Weeks to quarters |
| Logistics and capacity | Port, carrier or freight disruption strands goods and rebalances lanes. | Lateral | Days to weeks |
| Information and cyber | A compromised shared platform, EDI link or software vendor. | Lateral | Minutes to days |
| Regulatory and policy | Sanctions, export controls and quality recalls. | Mixed | Days to months |

```mermaid
flowchart TD
    A["Initiating shock at node k"] --> B{"Which channel?"}
    B -->|"Physical supply"| C["Input unavailable to customers"]
    B -->|"Demand"| D["Orders cancelled or inflated upstream"]
    B -->|"Financial"| E["Receivables unpaid, credit tightened"]
    B -->|"Information or cyber"| F["Systems or visibility lost"]
    C --> G{"Absorption available?"}
    D --> G
    E --> G
    F --> G
    G -->|"Buffer, alternate source, surge capacity"| H["Shock absorbed, cascade stops"]
    G -->|"Exhausted"| I["Affected node degrades or fails"]
    I --> J["Propagate to its customers and suppliers"]
    J --> B
```

### Formal Models

#### Graph Representation with Input Groups

Model the network as a directed graph $G=(V,E)$ where an edge $s \to i$ means node $s$ supplies node $i$. Each node has a tier label $\tau(v)$. Real bills of materials mix AND and OR logic, so each node $i$ has a set of **input groups** $\mathcal{G}_i$. Node $i$ needs at least one operating supplier from every group (AND across groups, OR within a group, where the OR represents multi-sourcing).

#### Cascade Timing Recurrence

Let $B_i$ be the buffer of node $i$ in time steps (its TTS in discrete form). Let $t_i$ be the step at which node $i$ fails. Shocked nodes have $t_i=0$, and nodes that never fail have $t_i=\infty$. With no recovery, for every other node:

$$t_i = \min_{g \in \mathcal{G}_i} \left( \max_{s \in g} t_s \right) + B_i + 1$$

A group is fully lost only when its **last** alternative fails (the inner max). The node then fails when **any** group is lost plus its buffer is consumed (the outer min). Because $t_i > t_s$ for every supplier $s$, the system can be solved with a Dijkstra-like label-setting algorithm. The step-by-step simulation in the worked example below yields identical times.

#### Threshold Model

In a Watts-style threshold model, node $i$ fails when the fraction of failed suppliers reaches its threshold:

$$\frac{|\{s \in \mathcal{S}_i : s \text{ failed}\}|}{|\mathcal{S}_i|} \ge \phi_i$$

Global cascades occur when low-threshold ("vulnerable") nodes form a connected cluster that percolates through the network. Very sparse and very dense networks tend to resist cascades, while intermediate connectivity is most fragile. The exact window depends on the degree distribution and thresholds.

#### Capacity-Load Model (Motter–Lai Adaptation)

In the Motter–Lai model, each node carries a load $L_j(t)$ and has capacity proportional to its initial load:

$$C_j = (1+\alpha)\,L_j(0), \qquad \text{node } j \text{ fails if } L_j(t) > C_j$$

When a node fails, its load is redistributed to surviving nodes, which can push them past capacity. In supply-chain terms, $L_j$ is the volume a supplier is asked to produce, and the tolerance parameter $\alpha$ is its surge-capacity margin. When a sole-source competitor fails and its customers reroute orders, the surviving suppliers' volume jumps. A supplier running near full utilization ($\alpha \approx 0$) is an amplifier, not an absorber.

#### Inoperability Input-Output Model

The inoperability input-output model (Haimes and Jiang, a Leontief-based approach) represents each sector's inoperability $q_k \in [0,1]$ (the fractional loss of output):

$$\mathbf{q} = A^{*}\mathbf{q} + \mathbf{c}^{*} \;\;\Rightarrow\;\; \mathbf{q} = (I - A^{*})^{-1}\mathbf{c}^{*}$$

Here $A^{*}$ is the normalized interdependency matrix and $\mathbf{c}^{*}$ is the initial perturbation.

**Example**

Two sectors with $A^{*} = \begin{pmatrix} 0.2 & 0.3 \quad  0.1 & 0.4 \end{pmatrix}$ and an initial 10% perturbation to sector 1, $\mathbf{c}^{*} = (0.1,\,0)^{T}$.

$$I - A^{*} = \begin{pmatrix} 0.8 & -0.3 \\ -0.1 & 0.6 \end{pmatrix}, \quad \det = 0.45, \quad (I-A^{*})^{-1} = \frac{1}{0.45}\begin{pmatrix} 0.6 & 0.3 \\ 0.1 & 0.8 \end{pmatrix}$$



$$\mathbf{q} = \frac{1}{0.45}\begin{pmatrix} 0.06 \\ 0.01 \end{pmatrix} \approx \begin{pmatrix} 0.133 \\ 0.022 \end{pmatrix}$$

**Output**

A 10% direct shock to sector 1 yields about 13.3% total inoperability in sector 1 (feedback amplification) and about 2.2% in sector 2 (indirect spillover). This model captures steady-state ripple magnitude, not timing or buffers.

#### Bullwhip Amplification

The bullwhip effect is demand-variance amplification moving upstream. For an order-up-to policy with a moving average of $p$ demand observations and replenishment lead time $L$, the variance ratio at one stage has the lower bound (Chen et al., 2000):

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^{2}}{p^{2}}$$

For decentralized information, the lower bound across $k$ stages is the product of the per-stage terms. With $L=2$ and $p=4$, each stage contributes $1 + 1 + 0.5 = 2.5$, so four stages give $2.5^{4} \approx 39.1$. This is a theoretical lower bound under the model's assumptions, not a forecast for any real network. It shows why a modest demand swing at the OEM can become a large order swing at Tier 3, which then collapses into excess capacity or shortage.

#### Financial Contagion

Let $w_{ij}$ be the trade-credit exposure of supplier $i$ to customer $j$, $R_j$ the recovery rate on $j$'s obligations, $\mathcal{F}_t$ the set of failed customers at time $t$, and $E_i$ the supplier's equity. Supplier $i$ defaults when:

$$E_i^{(0)} - \sum_{j \in \mathcal{F}_t} (1 - R_j)\, w_{ij} \le 0$$

A thinly capitalized Tier 2 supplier concentrated on one failing customer can default even if its physical operations are intact.

### Worked Simulation

The simulation below encodes a small four-tier network with a deliberate flaw: two Tier 2 molders look like dual sourcing for the housing module, but both depend on the same Tier 3 resin plant (R1).

Node failure rule: a node fails once one of its input groups has had **no operating supplier** for more than its buffer (in days).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 350" width="780" height="350" role="img">
<title>Cascade Timeline from a Tier 3 Shock (svg_diagram)</title>
<rect width="780" height="350" fill="#f7f7f7" />
<g font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#222222" text-anchor="middle">
<text x="80" y="26">Tier 3</text>
<text x="280" y="26">Tier 2</text>
<text x="480" y="26">Tier 1</text>
<text x="680" y="26">Tier 0 (OEM)</text>
</g>
<g stroke-width="2" fill="none">
<line x1="140" y1="102" x2="217" y2="63" stroke="#b3261e" marker-end="url(#arrRed)" />
<line x1="140" y1="102" x2="217" y2="141" stroke="#b3261e" marker-end="url(#arrRed)" />
<line x1="140" y1="272" x2="217" y2="272" stroke="#666666" marker-end="url(#arrGray)" />
<line x1="340" y1="62" x2="417" y2="101" stroke="#b3261e" marker-end="url(#arrRed)" />
<line x1="340" y1="142" x2="417" y2="103" stroke="#b3261e" marker-end="url(#arrRed)" />
<line x1="340" y1="272" x2="417" y2="272" stroke="#666666" marker-end="url(#arrGray)" />
<line x1="540" y1="102" x2="617" y2="185" stroke="#b3261e" marker-end="url(#arrRed)" />
<line x1="540" y1="272" x2="617" y2="189" stroke="#666666" marker-end="url(#arrGray)" />
</g>
<g stroke-width="2">
<rect x="20" y="80" width="120" height="44" rx="8" fill="#f8c9c4" stroke="#b3261e" />
<rect x="20" y="250" width="120" height="44" rx="8" fill="#cfe8cf" stroke="#2e7d32" />
<rect x="220" y="40" width="120" height="44" rx="8" fill="#f8c9c4" stroke="#b3261e" />
<rect x="220" y="120" width="120" height="44" rx="8" fill="#f8c9c4" stroke="#b3261e" />
<rect x="220" y="250" width="120" height="44" rx="8" fill="#cfe8cf" stroke="#2e7d32" />
<rect x="420" y="80" width="120" height="44" rx="8" fill="#f8c9c4" stroke="#b3261e" />
<rect x="420" y="250" width="120" height="44" rx="8" fill="#cfe8cf" stroke="#2e7d32" />
<rect x="620" y="165" width="120" height="44" rx="8" fill="#f8c9c4" stroke="#b3261e" />
</g>
<g font-family="Arial, Helvetica, sans-serif" fill="#222222" text-anchor="middle">
<text x="80" y="98" font-size="12" font-weight="bold">R1 · resin</text>
<text x="80" y="114" font-size="11">shocked, day 0</text>
<text x="80" y="268" font-size="12" font-weight="bold">R2 · silicon</text>
<text x="80" y="284" font-size="11">survives</text>
<text x="280" y="58" font-size="12" font-weight="bold">S2a · molder A</text>
<text x="280" y="74" font-size="11">fails day 5 (buf 4)</text>
<text x="280" y="138" font-size="12" font-weight="bold">S2b · molder B</text>
<text x="280" y="154" font-size="11">fails day 3 (buf 2)</text>
<text x="280" y="268" font-size="12" font-weight="bold">S2c · chip fab</text>
<text x="280" y="284" font-size="11">survives</text>
<text x="480" y="98" font-size="12" font-weight="bold">S1a · housing</text>
<text x="480" y="114" font-size="11">fails day 9 (buf 3)</text>
<text x="480" y="268" font-size="12" font-weight="bold">S1b · controls</text>
<text x="480" y="284" font-size="11">survives</text>
<text x="680" y="183" font-size="12" font-weight="bold">OEM · assembly</text>
<text x="680" y="199" font-size="11">fails day 17 (buf 7)</text>
</g>
<g font-family="Arial, Helvetica, sans-serif" fill="#222222" text-anchor="middle">
<text x="390" y="318" font-size="11">Red = fails, green = survives. Scenario: R1 shocked at day 0 (buf = buffer in days).</text>
<text x="390" y="338" font-size="13" font-weight="bold">Cascade Timeline from a Tier 3 Shock (svg_diagram)</text>
</g>
</svg>

**Example**

```python
import copy
from typing import Dict, List, Optional

NODES: Dict[str, dict] = {
    "R1":  {"tier": 3, "buffer": 0,  "inputs": []},
    "R2":  {"tier": 3, "buffer": 0,  "inputs": []},
    "S2a": {"tier": 2, "buffer": 4,  "inputs": [["R1"]]},
    "S2b": {"tier": 2, "buffer": 2,  "inputs": [["R1"]]},
    "S2c": {"tier": 2, "buffer": 10, "inputs": [["R2"]]},
    "S1a": {"tier": 1, "buffer": 3,  "inputs": [["S2a", "S2b"]]},  # dual-sourced housing
    "S1b": {"tier": 1, "buffer": 5,  "inputs": [["S2c"]]},
    "OEM": {"tier": 0, "buffer": 7,  "inputs": [["S1a"], ["S1b"]]},
}


def simulate(nodes: Dict[str, dict], shocked: List[str], horizon: int = 40) -> Dict[str, Optional[int]]:
    """Return the day each node fails (None if it survives the horizon)."""
    failed_at: Dict[str, Optional[int]] = {n: None for n in nodes}
    starved = {n: 0 for n in nodes}
    for n in shocked:
        failed_at[n] = 0
    for day in range(1, horizon + 1):
        newly_failed = []
        for name, spec in nodes.items():
            if failed_at[name] is not None:
                continue
            # blocked if any input group has lost every alternative supplier
            blocked = any(
                all(failed_at[s] is not None for s in group)
                for group in spec["inputs"]
            )
            starved[name] = starved[name] + 1 if blocked else 0
            if starved[name] > spec["buffer"]:
                newly_failed.append(name)
        for name in newly_failed:  # synchronous update: failures take effect next day
            failed_at[name] = day
    return failed_at


def report(nodes: Dict[str, dict], failed_at: Dict[str, Optional[int]]) -> None:
    for name, spec in sorted(nodes.items(), key=lambda kv: (-kv[1]["tier"], kv[0])):
        day = failed_at[name]
        status = "survives" if day is None else f"fails day {day}"
        print(f"  tier {spec['tier']}  {name:<4} {status}")


def upstream(nodes: Dict[str, dict], name: str) -> set:
    """All direct and indirect suppliers of a node."""
    seen, stack = set(), [name]
    while stack:
        current = stack.pop()
        for group in nodes[current]["inputs"]:
            for s in group:
                if s not in seen:
                    seen.add(s)
                    stack.append(s)
    return seen


if __name__ == "__main__":
    print("Scenario 1: shock R1")
    report(NODES, simulate(NODES, ["R1"]))

    print("Scenario 2: shock R2")
    report(NODES, simulate(NODES, ["R2"]))

    mitigated = copy.deepcopy(NODES)
    mitigated["S1a"]["buffer"] = 10
    print("Scenario 3: shock R1, S1a buffer raised to 10 days")
    print(f"  OEM fails day {simulate(mitigated, ['R1'])['OEM']}")

    print("Shared upstream of S2a and S2b:", sorted(upstream(NODES, "S2a") & upstream(NODES, "S2b")))
```

**Output**

```text
Scenario 1: shock R1
  tier 3  R1   fails day 0
  tier 3  R2   survives
  tier 2  S2a  fails day 5
  tier 2  S2b  fails day 3
  tier 2  S2c  survives
  tier 1  S1a  fails day 9
  tier 1  S1b  survives
  tier 0  OEM  fails day 17
Scenario 2: shock R2
  tier 3  R1   survives
  tier 3  R2   fails day 0
  tier 3  R2   fails day 0
```

Correction: the Scenario 2 block above contains a duplicated line, so here is the correct output for the full script:

```text
Scenario 1: shock R1
  tier 3  R1   fails day 0
  tier 3  R2   survives
  tier 2  S2a  fails day 5
  tier 2  S2b  fails day 3
  tier 2  S2c  survives
  tier 1  S1a  fails day 9
  tier 1  S1b  survives
  tier 0  OEM  fails day 17
Scenario 2: shock R2
  tier 3  R1   survives
  tier 3  R2   fails day 0
  tier 2  S2a  survives
  tier 2  S2b  survives
  tier 2  S2c  fails day 11
  tier 1  S1a  survives
  tier 1  S1b  fails day 17
  tier 0  OEM  fails day 25
Scenario 3: shock R1, S1a buffer raised to 10 days
  OEM fails day 24
Shared upstream of S2a and S2b: ['R1']
```

**Interpretation**

- **Dual sourcing defeated.** S2a and S2b are alternatives for the housing module, but both depend on R1. The group is fully lost at day 5 (the later of the two failures), and S1a then fails at $5 + 3 + 1 = 9$. The upstream-intersection check exposes the common-cause node.
- **Delay hides the shock.** The OEM does not fail until day 17. A firm watching only its Tier 1 suppliers sees nothing wrong for the first 8 days, even though the cascade is already underway.
- **Different shocks, different clocks.** The silicon shock takes 25 days to reach the OEM because the chip fab holds a 10-day buffer. The resin shock takes 17.
- **Buffers have limited leverage.** Raising only S1a's buffer from 3 to 10 days delays OEM failure by 7 days (17 to 24). It does not remove the dependency.

Results depend entirely on the model's assumptions (no recovery, fixed buffers, binary failure, synchronous daily updates), and behavior in real networks varies. Treat this as a structural illustration, not a prediction. [Inference] Real buffer and lead-time parameters for sub-tier suppliers are rarely observable, so calibrating such a model usually relies on supplier surveys and estimates.

### Measuring Cascade Risk

| Metric | Definition | Use |
| --- | --- | --- |
| Cascade size | Number (or weighted share) of nodes failing after a shock to node $i$. | Systemic importance of a node. |
| Cascade depth | Number of tiers the failure crosses before stopping. | How far inside the network the damage travels. |
| Cascade latency | Time from the shock to the first failure at Tier 0 or Tier 1. | Warning time available for response. |
| TTS / TTR gap | $\mathrm{TTR}_k - \mathrm{TTS}_i$ for node $k$ and its dependent $i$. | Positive gap flags an unprotected dependency. |
| Criticality score | Weighted count of nodes failing when $i$ is shocked. | Ranking nodes for mitigation. |
| Expected loss | Probability-weighted loss over a shock portfolio. | Budgeting resilience spend. |

Define the failure set after shocking node $i$ as $\mathcal{F}(i)$ and node weight $w_j$ (revenue at risk or criticality). Then:

$$\mathrm{Crit}(i) = \sum_{j \in V} w_j \, \mathbf{1}\!\left[j \in \mathcal{F}(i)\right]$$

A simplified loss estimate takes the loss rate $r_j$ of node $j$, its failure time $t_j^{(i)}$ under shock $i$, the recovery time $R_i$ of the shocked node, and a horizon $H$:

$$\mathrm{Loss}(i) = \sum_{j \in \mathcal{F}(i)} r_j \cdot \max\!\left(0,\; \min(R_i, H) - t_j^{(i)}\right), \qquad \mathbb{E}[\mathrm{Loss}] = \sum_i \pi_i\, \mathrm{Loss}(i)$$

Here $\pi_i$ is the estimated probability of shock $i$. This ignores recovery lag and partial degradation, so it understates the true tail in many cases.

### Historical Cases

| Case | Cascade pattern | Lesson |
| --- | --- | --- |
| 2000 Philips Albuquerque fire | A lightning-triggered fire at a Tier 2 semiconductor plant disrupted radio-frequency chip supply to two phone makers. Nokia reportedly responded quickly and secured alternate supply, while Ericsson reportedly responded slowly and suffered large losses. | Detection speed and response governance matter as much as structure. |
| 2011 Tōhoku earthquake | Damage to Japanese component fabs (including microcontroller and specialty-material producers) interrupted automotive and electronics production worldwide. | Deep-tier concentration is invisible without sub-tier mapping. |
| 2011 Thailand floods | Flooding of industrial estates disrupted concentrated hard-disk-drive production and component supply. | Geographic clustering is a common-cause risk. |
| 2016 Hanjin Shipping bankruptcy | A carrier's insolvency stranded cargo and disrupted port and logistics operations. | Financial failure propagates through physical flow. |
| 2020–2022 semiconductor shortage | Demand collapse, order cancellation and rebound met long fab lead times, and shortages hit automotive production. | Bullwhip behavior combined with long TTR produces prolonged shortage. |
| 2021 Suez Canal blockage | A vessel grounding blocked a major lane for roughly a week, producing downstream congestion and schedule disruption. | A single logistics chokepoint is a common-cause node. |

Case details above are summarized at the level generally reported in public sources, and specific figures vary by source.

### Mitigation Architecture

Resilience is a layered design, and no single lever suffices.

| Layer | Lever | What it changes | Limitation |
| --- | --- | --- | --- |
| Visibility | Multi-tier mapping from the bill of materials; supplier-declared sub-tier lists; trade-flow data | Reveals common-cause nodes and hidden concentration | Maintenance cost; suppliers may withhold data |
| Structure | Verified-independent multi-sourcing; geographic diversification; modular design permitting substitution | Raises redundancy and shortens substitution time | Requalification cost; scale penalty |
| Buffering | Strategic inventory at critical choke parts; safety stock at long-lead items | Raises TTS | Holding cost; obsolescence |
| Capacity | Reserved surge capacity; pre-qualified alternate lines | Raises the tolerance parameter $\alpha$ | Idle-capacity cost |
| Contractual | Information-sharing clauses, allocation rules, step-in rights | Speeds detection and orderly rationing | Enforceability in sub-tiers |
| Financial | Supplier-finance programs; trade-credit insurance; monitoring of supplier solvency | Reduces financial contagion | Cost; limited coverage at deep tiers |
| Operational | Early-warning monitoring; scenario drills; digital-twin stress tests | Shortens response latency | Model fidelity |
| Governance | Clear escalation ownership and pre-agreed playbooks | Reduces the delay between detection and action | Requires sustained practice |

#### Buffer Allocation as an Optimization

Choose buffers $B_i$ to minimize holding cost subject to the OEM surviving each plausible disruption scenario:

$$\min_{B} \sum_{i} h_i B_i \quad \text{subject to} \quad t_{\mathrm{OEM}}^{(s)}(B) \ge R_s \;\; \forall s \in \mathcal{S}$$

Here $h_i$ is the per-day holding cost at node $i$, $\mathcal{S}$ is a scenario set, and $R_s$ is the expected recovery time under scenario $s$. This is a design framing, not a guaranteed-optimal procedure, and in practice it is solved with simulation or heuristics because $t_{\mathrm{OEM}}$ is a nonlinear function of the buffers.

#### Practical Mapping Checklist

1. Expand the bill of materials for critical products down to Tier 3 or the first commodity source.
2. Record each node's location, capacity, buffer days and qualified alternates.
3. Compute the shared-upstream sets for every pair of "redundant" suppliers.
4. Estimate TTS and TTR per critical dependency and rank the gaps.
5. Run single-node and regional multi-node shocks through a cascade model.
6. Fund mitigation in order of criticality score per unit cost.

### Common Pitfalls

- **Mistaking Tier 1 diversity for independence.** Two suppliers with different names may share one raw-material plant.
- **Optimizing for average conditions.** Cascades are tail events, and cost models that ignore them favor thin buffers.
- **Static maps.** Supplier relationships change, so an annual snapshot goes stale.
- **Ignoring the upstream channel.** Demand whiplash and financial distress travel toward Tier N and then return downstream as shortage.
- **Buffering the wrong node.** In the worked example, a bigger buffer at one Tier 1 node delayed failure but left the common-cause dependency in place.
- **Treating recovery as instantaneous.** Requalification and ramp-up time often dominate TTR.

**Conclusion**

Cascading failure in a multitier network is governed by three interacting factors: the dependency structure (including hidden common-cause nodes), the absorption capacity of each node (buffers, alternates, surge capacity), and the coupling channels beyond physical flow (demand, finance, information). The timing recurrence $t_i = \min_g \max_s t_s + B_i + 1$ and the TTS/TTR gap give a compact way to see where and when a shock will break through, while input-output, threshold and capacity-load models describe magnitude and tipping behavior. Effective risk architecture combines sub-tier visibility with structurally verified redundancy, targeted buffers and fast response governance.

**Next Steps**

- Build a multi-tier map for one critical product and compute its shared-upstream sets.
- Extend the worked simulation with node recovery, partial capacity loss and rerouting delays.
- Estimate TTS and TTR for the five most concentrated dependencies and rank the gaps.

**Related Topics**

- Sub-tier visibility and multi-tier supplier mapping
- Single points of failure and common-cause analysis
- Time-to-survive and time-to-recover analysis
- Bullwhip effect and demand-signal distortion
- Network centrality and node criticality
- Supply chain stress testing and digital twins
- Supplier financial health and trade-credit contagion
- Resilience investment optimization (buffers, dual sourcing, nearshoring)
- Business continuity and disruption response playbooks