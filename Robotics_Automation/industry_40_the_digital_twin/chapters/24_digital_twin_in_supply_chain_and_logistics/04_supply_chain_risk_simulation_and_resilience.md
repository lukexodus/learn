## Supply Chain Risk Simulation and Resilience


### Definition and Scope

Supply chain risk simulation is the practice of using digital twin and modeling techniques to quantify the probability and impact of disruptive events across a supply chain network, while resilience refers to the network's designed capacity to absorb, adapt to, and recover from such disruptions with minimal impact to operations. Together, these disciplines extend beyond the reactive disruption detection covered in end-to-end supply chain visibility toward proactive risk quantification and network design, using the logistics network twin and demand forecasting twin as foundational inputs to model how disruptions propagate and how alternative network configurations would perform under stress.

### Core Concepts

**Key Points**

- **Risk exposure**: The combination of the probability of a disruptive event and the magnitude of its impact on the supply chain, analogous in structure to the probability-consequence risk framing used in asset performance management, but applied at the network level.
- **Resilience**: Distinct from risk avoidance; resilience is the network's capacity to maintain or rapidly restore function after a disruption occurs, commonly characterized by metrics such as time-to-recovery and the depth of performance degradation during the disruption period.
- **Redundancy and robustness**: Design strategies that improve resilience, including multi-sourcing (redundancy), buffer inventory, and flexible capacity that can absorb variability (robustness), each carrying a cost trade-off against efficiency.
- **Network topology risk**: Structural characteristics of the supply chain network itself, such as single-source dependencies or geographic concentration, that create systemic vulnerability independent of any single supplier's individual risk profile.

### Risk Simulation Architecture

```mermaid
flowchart TD
    subgraph Risk Data Sources
        SUPPLIER_RISK[Supplier Risk Scores]
        GEO[Geopolitical/Weather Risk Feeds]
        NETWORK_MAP[Multi-Tier Network Map]
        HIST_DISRUPT[Historical Disruption Data]
    end

    SUPPLIER_RISK --> RISKENGINE[Risk Simulation Engine]
    GEO --> RISKENGINE
    NETWORK_MAP --> RISKENGINE
    HIST_DISRUPT --> RISKENGINE

    RISKENGINE --> MONTECARLO[Monte Carlo Disruption Simulation]
    MONTECARLO --> PROPAGATION[Impact Propagation Model]
    PROPAGATION --> IMPACT[Projected Revenue/Service Impact]
    RISKENGINE --> SCENARIO_R[Resilience Scenario Testing]
    SCENARIO_R --> STRATEGY[Mitigation Strategy Comparison]
    STRATEGY --> DECISION_R[Network Design Decision]
```

**Component roles:**

- **Risk Simulation Engine**: Combines individual node and lane risk probabilities with the network topology (from the logistics network twin) to model how localized disruptions propagate through the network.
- **Monte Carlo Disruption Simulation**: Runs many randomized simulation iterations across a probability distribution of possible disruptive events (varying in location, severity, and duration) to characterize the distribution of possible network-wide outcomes, rather than relying on a single deterministic worst-case scenario.
- **Resilience Scenario Testing**: Evaluates how alternative network configurations (additional supplier redundancy, distributed versus concentrated manufacturing, varying safety stock policies) would have performed against the same simulated disruption scenarios, supporting comparative investment decisions.

### Quantitative Risk Modeling

**Key Points**

A standard approach to quantifying node-level supply chain risk combines probability and impact, structurally similar to the risk matrix approach used in asset performance management but applied to supply chain nodes and lanes:

$$Risk\ Exposure = P(disruption) \times Impact(disruption) \times Duration(disruption)$$

For network-level analysis, the **Time-to-Recovery (TTR)** and **Time-to-Survive (TTS)** framework, established in supply chain resilience literature, provides a structured way to assess node criticality:

- **Time-to-Recovery (TTR)**: The time required to restore full functional capability at a disrupted node.
- **Time-to-Survive (TTS)**: The maximum duration the broader supply chain can continue operating (using existing inventory buffers, alternative sourcing) without experiencing a significant business impact from that node's disruption.

A node is considered a critical vulnerability when TTR exceeds TTS: if the node cannot recover before the rest of the network's buffering capacity is exhausted, a disruption at that node will propagate into a broader operational impact regardless of that node's individual probability of disruption.

### Practical Example: Monte Carlo Network Risk Simulation

**Scenario**: A manufacturer runs a Monte Carlo simulation across its supplier network to identify which nodes pose the greatest expected annual impact, incorporating both disruption probability and downstream propagation effects.

**Example** (simplified Monte Carlo risk simulation):

```python
import numpy as np

def simulate_network_risk(nodes, num_iterations=10000):
    """
    nodes: list of dicts, each with:
        {"id": str, "annual_disruption_prob": float,
         "ttr_days": float, "tts_days": float,
         "downstream_revenue_per_day": float}
    """
    results = {node["id"]: [] for node in nodes}

    for _ in range(num_iterations):
        for node in nodes:
            disrupted = np.random.random() < node["annual_disruption_prob"]
            if disrupted:
                exposure_days = max(0, node["ttr_days"] - node["tts_days"])
                impact = exposure_days * node["downstream_revenue_per_day"]
            else:
                impact = 0
            results[node["id"]].append(impact)

    summary = {}
    for node_id, impacts in results.items():
        summary[node_id] = {
            "expected_annual_impact": round(np.mean(impacts), 0),
            "p95_impact": round(np.percentile(impacts, 95), 0)
        }
    return summary
```

**Output**: The simulation identifies that a single-source electronic component supplier, despite a relatively low 4% annual disruption probability, carries the highest expected annual impact ($1.2M) due to its TTR of 45 days substantially exceeding the network's 12-day TTS for that component, quantitatively justifying a dual-sourcing investment that a simple probability-only risk ranking would not have surfaced as the top priority.

### Resilience Strategy Comparison

| Strategy | Mechanism | Cost Trade-off | Best Fit |
| --- | --- | --- | --- |
| Multi-sourcing | Redundant suppliers for critical components | Higher procurement complexity, potentially higher unit cost | Components with high TTR/TTS risk gap |
| Safety stock buffers | Increased inventory to extend TTS | Higher carrying cost, obsolescence risk | Stable-demand items with volatile supply |
| Geographic diversification | Distributing sourcing/production across regions | Higher logistics complexity | Reducing correlated regional disruption risk |
| Flexible/reconfigurable capacity | Ability to shift production between facilities | Higher capital investment in flexible tooling | High-value products with unpredictable disruption patterns |
| Nearshoring/reshoring | Reducing transportation distance and lead time | Potentially higher production cost | Reducing TTR for time-sensitive components |

### Integration with Related Twin Systems

Supply chain risk simulation depends on and feeds several related digital twin systems: the logistics network twin provides the topology and flow data necessary to model disruption propagation paths, the demand forecasting twin's projected demand volumes inform the revenue-impact calculations used in risk quantification, and end-to-end supply chain visibility provides the real-time monitoring data that validates whether simulated risk models are tracking actual observed disruption patterns over time.

### Common Pitfalls

- **Underestimating correlated risk**: Treating supplier or node disruption probabilities as statistically independent when they share common risk drivers (e.g., multiple suppliers in the same geographic region exposed to the same natural disaster risk, or multiple Tier 2 dependencies converging on a single Tier 3 supplier) can significantly underestimate actual network-wide risk exposure.
- **Focusing on probability while ignoring TTR/TTS dynamics**: Ranking risk mitigation priorities purely by disruption probability, without considering the TTR/TTS gap, can misdirect investment toward lower-probability but well-buffered nodes while leaving high-TTR, low-TTS critical vulnerabilities inadequately addressed.
- **Static risk models not updated with changing network structure**: As sourcing relationships and network topology evolve, risk models based on outdated network maps can miss newly introduced concentration risk or fail to credit newly added redundancy.
- **Overinvesting in resilience without cost-benefit discipline**: [Inference] Resilience investments (redundancy, buffer stock, flexible capacity) carry ongoing costs that must be weighed against the quantified expected risk reduction; pursuing maximum resilience without this cost-benefit framing can erode competitiveness, and the appropriate balance point is organization- and risk-tolerance-specific rather than a fixed universal target.

### Illustrative Diagram: TTR vs TTS Vulnerability Framework

<svg viewBox="0 0 700 320" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle">Time-to-Recovery vs Time-to-Survive (svg_diagram)</text>
<line x1="80" y1="270" x2="650" y2="270" stroke="#333" stroke-width="1.5"/>
<line x1="80" y1="270" x2="80" y2="60" stroke="#333" stroke-width="1.5"/>
<text x="365" y="300" font-size="12" text-anchor="middle">Time-to-Survive (TTS)</text>
<text x="40" y="165" font-size="12" text-anchor="middle" transform="rotate(-90, 40, 165)">Time-to-Recovery (TTR)</text>
<line x1="80" y1="270" x2="650" y2="60" stroke="#666" stroke-dasharray="5" stroke-width="1.5"/>
<text x="500" y="130" font-size="11" fill="#666">TTR = TTS</text>
<rect x="80" y="60" width="570" height="210" fill="#f6d9d9" opacity="0.25"/>
<text x="580" y="90" font-size="12" fill="#a02c2c" font-weight="bold">Critical Vulnerability</text>
<text x="580" y="105" font-size="11" fill="#a02c2c">(TTR &gt; TTS)</text>

<text x="200" y="230" font-size="12" fill="`#3a8a3a`" font-weight="bold">Adequately Buffered</text>

<text x="200" y="245" font-size="11" fill="`#3a8a3a`">(TTR < TTS)</text>

<circle cx="550" cy="100" r="7" fill="#a02c2c"/>
<text x="550" y="90" font-size="10" text-anchor="middle">Component A</text>
<circle cx="200" cy="220" r="7" fill="#3a8a3a"/>
<text x="200" y="210" font-size="10" text-anchor="middle">Component B</text>
</svg>

### Related Topics

- Time-to-Recovery and Time-to-Survive resilience framework
- End-to-end supply chain visibility and multi-tier risk data
- Monte Carlo simulation methods for risk quantification
- Multi-sourcing and network diversification strategy
- Logistics network twins and disruption propagation modeling
- Risk-based prioritization frameworks in asset performance management
- Geopolitical and climate risk integration in supply chain planning