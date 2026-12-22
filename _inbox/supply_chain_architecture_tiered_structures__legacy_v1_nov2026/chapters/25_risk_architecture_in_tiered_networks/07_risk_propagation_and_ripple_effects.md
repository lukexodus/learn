## Risk Propagation and Ripple Effects


### Overview

**Risk propagation** is the transmission of a disturbance from the node where it originates (a supplier, facility, lane, system, or counterparty) to other nodes through the dependency links of a supply network. The **ripple effect** is the downstream consequence of that transmission: a localized disruption spreads through successive tiers and degrades the performance (service level, cost, revenue, compliance standing) of firms far from the origin, often without those firms having any direct relationship with the failed node.

In a tiered structure, an original equipment manufacturer (OEM) contracts directly with Tier-1 suppliers. Tier-1 suppliers contract with Tier-2 suppliers, and so on to raw-material extraction. The OEM typically has contractual visibility of only the first link, while physical and financial dependency runs through every tier. Risk therefore propagates through links the focal firm cannot see, cannot contract against, and cannot monitor in real time.

**Key Points**

- A disruption's impact depends on network topology, buffers, substitutability, and recovery speed, not on the magnitude of the initiating event alone.
- Propagation can move downstream (shortages, quality defects), upstream (demand shocks, payment delays), and laterally (shared sub-tier suppliers, shared logistics, shared software).
- The ripple effect is distinct from the bullwhip effect. The ripple effect concerns the propagation of a *disruption* that changes supply capability, while the bullwhip effect concerns the *amplification of ordinary demand variability* upstream.
- Most serious cascades involve a hidden concentration, a sub-tier node that many visible suppliers depend on.

### Why Tiered Structures Amplify Risk

| Structural property | Effect on propagation |
| --- | --- |
| Limited multi-tier visibility | The focal firm cannot identify exposure until a Tier-1 supplier reports a shortage |
| Convergent sub-tier sourcing | Many Tier-1 suppliers draw on the same Tier-3 source, which creates a hidden single point of failure |
| Lean, just-in-time inventories | Short time-to-survive means a disruption becomes a stockout within days |
| Long lead times | Slow recovery lengthens the exposure window |
| Specialized, qualified parts | Alternate sources need qualification, which slows substitution |
| Financial interdependence | Trade credit and payment terms transmit liquidity stress between tiers |
| Shared digital infrastructure | Common ERP, EDI, or managed-service vendors turn one cyber event into many |
| Geographic clustering | A single regional event (flood, earthquake, port closure) hits multiple nodes at once |

### Propagation Channels

Risk travels through distinct channels, each with its own speed, direction, and mitigation levers.

**1. Material and capacity channel (downstream).** A supplier cannot ship, so the customer runs out of input and halts or throttles production. This is the classic ripple effect.

**2. Demand channel (upstream).** A demand drop or surge at the OEM propagates to suppliers as order cancellations, expedite requests, or distorted orders. Lead times and batching amplify the signal as it moves upstream (the bullwhip effect).

**3. Financial channel (bidirectional).** A distressed buyer delays payment, so the supplier's liquidity tightens and it cannot buy inputs from its own suppliers. A distressed supplier may demand prepayment, which pushes working-capital stress onto its customer.

**4. Information and cyber channel (lateral).** Malware, compromised vendor software, or a failed shared platform spreads along trust and integration links rather than material flow links.

**5. Compliance and reputational channel (downstream).** A sub-tier labor-rights, environmental, or sanctions violation becomes the focal firm's liability, even though the firm had no direct contract with the offender.

**6. Logistics channel (lateral).** A closed port, canal, or rail corridor affects every shipper using it, regardless of tier.

**7. Quality channel (downstream).** A defective sub-tier input is embedded into higher-level assemblies and discovered late, so recall scope grows with each assembly step it passes through.

### Network Topology and Cascade Behavior

**Structural patterns that shape propagation**

- **Serial chain:** a single path, so any failure is fatal downstream. Propagation is deterministic.
- **Divergent (one-to-many):** one supplier feeds many customers. A failure fans out, and the supplier is a systemic hub.
- **Convergent (many-to-one):** many suppliers feed one customer. This is more resilient to any single failure unless the suppliers share a common upstream node.
- **Diamond / shared-ancestor:** two apparently independent Tier-1 paths converge on the same Tier-3 node. Redundancy at Tier-1 is illusory because it fails jointly.
- **Hub-and-spoke / scale-free:** a few nodes have very large degree. Random failures are mostly tolerable, but targeted or correlated failure of a hub causes disproportionate damage.

**Key Points**

- Redundancy only protects if redundant paths are *independent* all the way to the raw-material tier.
- Node criticality is a function of position, not just size: a small supplier with no substitute can be more critical than a large one with alternatives.

### Diagram: Tiered Ripple Cascade

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" width="700" height="400" role="img" aria-label="Tiered ripple cascade">
<title>Tiered Ripple Cascade (svg_diagram)</title>
<rect x="0" y="0" width="700" height="400" fill="#ffffff" />
<text x="350" y="20" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Ripple from a Tier-3 Shock at R1 (svg_diagram)</text>
<text x="80" y="48" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Tier 3</text>
<text x="240" y="48" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Tier 2</text>
<text x="400" y="48" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Tier 1</text>
<text x="560" y="48" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">OEM</text>
<g stroke="#475569" stroke-width="1.5" fill="none" marker-end="url(#arr)">
<line x1="130" y1="122" x2="188" y2="84" />
<line x1="130" y1="122" x2="188" y2="200" />
<line x1="130" y1="282" x2="188" y2="204" />
<line x1="130" y1="282" x2="188" y2="320" />
<line x1="290" y1="82" x2="348" y2="130" />
<line x1="290" y1="202" x2="348" y2="134" />
<line x1="290" y1="202" x2="348" y2="270" />
<line x1="290" y1="322" x2="348" y2="274" />
<line x1="450" y1="132" x2="508" y2="200" />
<line x1="450" y1="272" x2="508" y2="204" />
</g>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111827">
<rect x="30" y="100" width="100" height="44" rx="6" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="80" y="127">R1 (Wave 0)</text>
<rect x="30" y="260" width="100" height="44" rx="6" fill="#d1fae5" stroke="#047857" stroke-width="2" />
<text x="80" y="287">R2 (intact)</text>



```
<rect x="190" y="60" width="100" height="44" rx="6" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="240" y="87">S1 (Wave 1)</text>
<rect x="190" y="180" width="100" height="44" rx="6" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="240" y="207">S2 (Wave 1)</text>
<rect x="190" y="300" width="100" height="44" rx="6" fill="#d1fae5" stroke="#047857" stroke-width="2" />
<text x="240" y="327">S3 (intact)</text>

<rect x="350" y="110" width="100" height="44" rx="6" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="400" y="137">T1 (Wave 2)</text>
<rect x="350" y="250" width="100" height="44" rx="6" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="400" y="277">T2 (Wave 2)</text>

<rect x="510" y="180" width="100" height="44" rx="6" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="560" y="207">OEM (Wave 3)</text>
```

</g>
<rect x="30" y="365" width="14" height="14" fill="#fecaca" stroke="#b91c1c" />
<text x="50" y="377" font-family="sans-serif" font-size="12" fill="#111827">Impacted</text>
<rect x="130" y="365" width="14" height="14" fill="#d1fae5" stroke="#047857" />
<text x="150" y="377" font-family="sans-serif" font-size="12" fill="#111827">Unaffected</text>
</svg>

### Diagram: Ripple Lifecycle

```mermaid
flowchart TD
    A["Trigger event at sub-tier node"] --> B["Direct output loss or delay"]
    B --> C{"Buffer available?"}
    C -- "Yes: inventory or alternate source" --> D["Time-to-survive clock runs"]
    C -- "No" --> E["Immediate stockout at next tier"]
    D --> F{"Recovery before buffer exhausted?"}
    F -- "Yes" --> G["Contained: cost only"]
    F -- "No" --> E
    E --> H["Customer tier throttles or halts production"]
    H --> I["Disruption propagates to next tier"]
    I --> C
    H --> J["Demand and order signals distort upstream"]
    H --> K["Cash flow stress on suppliers and customers"]
    I --> L["OEM service level and revenue impact"]
    L --> M["Recovery phase: ramp-up, backlog clearing"]
```

### Mathematical Models of Propagation

#### Dependency Matrix and Input-Output Propagation

Represent the network as a directed weighted graph with adjacency matrix $W$, where $w_{ij}$ is the share of node $j$'s critical input supplied by node $i$. For a node $j$ with supplier set $S(j)$, the shares typically satisfy $\sum_{i \in S(j)} w_{ij} \le 1$.

For quantity-based shock analysis, the Leontief input-output model gives the total output $x$ required to satisfy final demand $d$ given technical coefficient matrix $A$:

$$x = (I - A)^{-1} d$$

A change in final demand therefore propagates as:

$$\Delta x = (I - A)^{-1} \Delta d$$

The matrix $(I - A)^{-1}$ is the **Leontief inverse**, and it captures direct and all indirect (multi-tier) requirements. For supply-side shocks, the Ghosh model uses an allocation-coefficient matrix and propagates a primary-input loss forward to dependent sectors.

**Example**

Take two sectors with technical coefficients:

$$A = \begin{pmatrix} 0.1 & 0.2 \\ 0.3 & 0.1 \end{pmatrix}$$

Then:

$$I - A = \begin{pmatrix} 0.9 & -0.2 \\ -0.3 & 0.9 \end{pmatrix}, \quad \det(I-A) = 0.81 - 0.06 = 0.75$$



$$(I - A)^{-1} = \frac{1}{0.75}\begin{pmatrix} 0.9 & 0.2 \\ 0.3 & 0.9 \end{pmatrix} = \begin{pmatrix} 1.2 & 0.267 \\ 0.4 & 1.2 \end{pmatrix}$$

A final-demand drop of 10 units in sector 1 ($\Delta d = (-10, 0)^T$) gives:

$$\Delta x = (-12,\ -4)^T$$

A 10-unit direct shock produces a 12-unit change in sector 1's own output and a 4-unit change in sector 2's. Total output loss is 16 units, a multiplier of 1.6 on the original shock. Real networks add capacity limits, inventories, and nonlinear substitution that this linear model omits, so treat it as a first-order screening estimate.

#### Probabilistic Cascade (Independent Cascade Approximation)

If each supplier $i$ fails with probability $P(F_i)$ and transmits that failure to customer $j$ with probability proportional to dependency weight $w_{ij}$, the probability that $j$ is hit by at least one transmitted failure is:

$$P(F_j) = 1 - \prod_{i \in S(j)} \bigl(1 - w_{ij}\, P(F_i)\bigr)$$

This formula assumes upstream failures are independent. That holds on tree-like structures but breaks down on diamond structures with shared ancestors, where $P(F_a \cap F_b) \ne P(F_a)\,P(F_b)$. For common-cause failures, a beta-factor style split is often used:

$$\lambda_{\text{CCF}} = \beta \lambda$$

where $\lambda$ is a node's failure rate and $\beta$ is the fraction attributable to a cause shared with other nodes.

#### Threshold Cascade Model

In a threshold model, node $j$ fails when the fraction of its critical input that is still available drops below a tolerance $\theta_j$:

$$\sum_{i \in S(j),\, i \notin F} w_{ij} < \theta_j \;\Rightarrow\; j \in F$$

The cascade is computed iteratively until no new node fails. This captures partial substitutability: a node with several suppliers survives the loss of one if the remainder covers its threshold.

#### Time-to-Survive and Time-to-Recover

Two time quantities govern the real-world severity of a disruption at node $i$:

- **Time-to-recover** ($\text{TTR}_i$): the time for node $i$ to return to full supply capability.
- **Time-to-survive** ($\text{TTS}_i$): the time the downstream network can keep operating at target performance after $i$ is lost, set by inventory, alternate sources, and flexible capacity.

The exposure window is:

$$E_i = \max(0,\ \text{TTR}_i - \text{TTS}_i)$$

A node is a performance vulnerability when $\text{TTR}_i > \text{TTS}_i$.

**Example**

A sole-source Tier-2 supplier has an estimated recovery time of 42 days. Buffer inventory and alternate-source ramp-up give the OEM 14 days of survival. The OEM's daily contribution margin on affected products is $250,000.

$$E = 42 - 14 = 28 \text{ days}, \qquad \text{Exposure} = 28 \times \$250{,}000 = \$7{,}000{,}000$$

#### Bullwhip Amplification

The bullwhip effect is measured as the ratio of order variance to demand variance:

$$\text{BWE} = \frac{\operatorname{Var}(q)}{\operatorname{Var}(D)}$$

For a single stage using an order-up-to policy with a moving-average forecast over $p$ periods, replenishment lead time $L$, and i.i.d. demand, a well-known lower bound is:

$$\frac{\operatorname{Var}(q)}{\operatorname{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

For $m$ stages with decentralized demand information, the bound compounds multiplicatively:

$$\prod_{k=1}^{m}\left(1 + \frac{2L_k}{p_k} + \frac{2L_k^2}{p_k^2}\right)$$

**Example**

With $L = 2$ and $p = 5$ at each of three stages, each stage contributes $1 + 0.8 + 0.32 = 2.12$. The compounded amplification is $2.12^3 \approx 9.53$. Order variance at the third upstream tier is roughly nine and a half times the end-customer demand variance, under these model assumptions. Real behavior varies with forecasting method, batching, and pricing, so treat this as an illustration of compounding rather than a prediction.

#### Network Centrality for Criticality Screening

Structural importance can be screened with graph metrics:

- **Out-degree:** the number of dependents a node feeds.
- **Betweenness centrality:** how often a node lies on paths between other nodes.
- **PageRank / eigenvector centrality on the reversed dependency graph:** a node is important if important nodes depend on it.
- **Sub-tier concentration (Herfindahl-Hirschman Index):** for a given component, with supplier market shares $s_i$,

$$\text{HHI} = \sum_i s_i^2$$

An HHI near 1 indicates near-monopoly concentration at that sub-tier.

### Practical Simulation

The following Python program implements a deterministic threshold cascade on the network from the diagram. Each node needs at least 60% of its weighted critical input available. This simulation ignores inventories, time, and substitution, so it measures structural reach only.

**Example**

```python
from collections import defaultdict

# (supplier, customer, share of customer's critical input)
EDGES = [
    ("R1", "S1", 1.0), ("R1", "S2", 0.6),
    ("R2", "S2", 0.4), ("R2", "S3", 1.0),
    ("S1", "T1", 0.5), ("S2", "T1", 0.5),
    ("S2", "T2", 0.7), ("S3", "T2", 0.3),
    ("T1", "OEM", 0.5), ("T2", "OEM", 0.5),
]
THRESHOLD = 0.6  # minimum fraction of input a node needs to keep operating

suppliers = defaultdict(list)
for s, c, w in EDGES:
    suppliers[c].append((s, w))
nodes = {n for e in EDGES for n in e[:2]}


def cascade(initial_failures, threshold=THRESHOLD):
    failed = set(initial_failures)
    waves = [sorted(failed)]
    while True:
        new = set()
        for node in nodes - failed:
            inputs = suppliers.get(node)
            if not inputs:          # raw-material nodes have no suppliers
                continue
            availability = sum(w for s, w in inputs if s not in failed)
            if availability < threshold - 1e-9:   # tolerance for float error
                new.add(node)
        if not new:
            break
        failed |= new
        waves.append(sorted(new))
    return waves


for origin in ["R1", "R2"]:
    waves = cascade([origin])
    total = sum(len(w) for w in waves)
    print(f"Shock at {origin}:")
    for i, wave in enumerate(waves):
        print(f"  Wave {i}: {', '.join(wave)}")
    print(f"  Impacted: {total}/{len(nodes)} nodes\n")
```

**Output**

```text
Shock at R1:
  Wave 0: R1
  Wave 1: S1, S2
  Wave 2: T1, T2
  Wave 3: OEM
  Impacted: 6/8 nodes

Shock at R2:
  Wave 0: R2
  Wave 1: S3
  Impacted: 2/8 nodes
```

**Interpretation**

- R1 supplies S1 entirely and S2 for 60% of its input. Losing R1 leaves S2 with 40% availability, which is below its 60% threshold, so S2 fails alongside S1.
- Both Tier-1 suppliers then lose enough input to fail, and the OEM, with no remaining Tier-1 source, fails in the final wave.
- R2's loss is absorbed: S2 retains 60% availability from R1 and survives, and T2 survives on S2's 70% share.
- The two raw-material nodes look comparable by size, but R1 is the structurally critical one. This is the kind of hidden concentration that Tier-1-only visibility misses.

### Speed, Depth, and Breadth Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Propagation depth | Number of tiers the disruption crosses before it is contained | Visibility planning: how far to map |
| Propagation breadth | Number of nodes impacted at each wave | Identifies fan-out hubs |
| Propagation speed | Time between waves, governed by inventory cover and lead times | Sets the response window |
| Cascade size | Total nodes (or revenue share) impacted | Systemic risk comparison |
| Time-to-survive / time-to-recover | Buffer duration versus recovery duration | Vulnerability ranking |
| Sub-tier concentration (HHI) | Share concentration at each component's upstream sources | Detects hidden single points of failure |
| Recovery slope | Rate at which performance returns to baseline | Plans ramp-up and backlog clearing |

### Historical Cases

These are widely documented events. Figures and attributions vary by source and are given only at an approximate level.

- **Philips Albuquerque fire (2000):** A fire at a Philips semiconductor plant disrupted radio-frequency chip supply to two mobile-handset makers. One responded quickly by securing alternate capacity, while the other reportedly responded slowly and suffered large losses. The case is commonly used to show how response speed and visibility determine whether a sub-tier shock becomes a ripple.
- **Tohoku earthquake and tsunami (2011):** Disruption at a Japanese microcontroller fabrication site, which held a large share of the automotive market, reportedly interrupted vehicle production at manufacturers worldwide because many Tier-1 suppliers depended on the same sub-tier source.
- **Thailand floods (2011):** Flooding of industrial estates disrupted hard-disk-drive and component production concentrated in the region, which affected computer makers that had no direct relationship with the flooded factories.
- **NotPetya (2017):** Malware distributed through a compromised accounting-software update propagated through corporate networks and disrupted shipping, pharmaceutical, and manufacturing firms. It is the clearest example of the information channel acting on a supply network.
- **Container-ship grounding in the Suez Canal (2021):** A multi-day blockage of a single chokepoint delayed a large volume of trade and illustrates the logistics channel affecting nodes in every tier at once.
- **Pandemic-era semiconductor shortage (2020-2022):** Demand-forecast distortion, factory shutdowns, and long fabrication lead times combined, and automotive production was cut despite end-demand recovering. It illustrates the interaction of bullwhip effects and disruption ripples.

### Mitigation Architecture

**Visibility**

- Build an N-tier map from the bill of materials, supplier declarations, and logistics and trade data. Treat any single-source sub-tier node feeding multiple Tier-1 suppliers as a priority.
- Require critical suppliers to disclose their own critical sources and facility locations.
- Use event-monitoring feeds (weather, geopolitical, financial distress, cyber) mapped to node locations.

**Structural resilience**

- Dual or multi-source critical inputs, verified to be independent at the raw-material tier.
- Hold strategic buffers for items where $\text{TTR} > \text{TTS}$ and no substitute exists.
- Standardize and design for part interchangeability to shorten qualification of alternates.
- Postpone differentiation (build common platforms, customize late) to reduce exposure to specific inputs.
- Maintain flexible or reserved capacity at pre-qualified alternates.

**Dynamic response**

- Share demand and inventory data across tiers to dampen the bullwhip effect and shorten reaction time.
- Pre-plan playbooks keyed to $\text{TTS}$: triggers, escalation owners, and allocation rules for scarce supply.
- Run scenario stress tests (single-node removal, regional outage, multi-node common cause) against the network model on a regular cycle.

**Contractual and financial**

- Include sub-tier flow-down obligations, notification windows, and audit rights.
- Use supply-chain finance or contingent financing to protect distressed critical suppliers from liquidity-driven failure.
- Review insurance coverage for contingent business interruption, since policy terms on non-direct suppliers vary and should be verified with the insurer.

**Governance**

- Assign ownership of cross-tier risk, because Tier-1 procurement alone rarely sees the whole path.
- Track leading indicators (supplier financial health, lead-time drift, on-time-in-full trends, inventory cover) rather than only lagging disruption counts.

### Common Pitfalls

- **Counting suppliers instead of independent sources:** several Tier-1 suppliers may share a single upstream facility.
- **Assuming linear propagation:** thresholds, batching, and allocation rules make cascades nonlinear, so small changes can tip a node into failure.
- **Ignoring time:** a structural model that ignores inventory and recovery time overstates impact when buffers are long and understates it when they are short.
- **Static maps:** supplier relationships change, so an N-tier map goes stale without a refresh process.
- **Optimizing single-node risk:** reducing each supplier's individual failure probability may not lower systemic risk if correlation and shared dependencies are unchanged.
- **Treating the bullwhip and ripple effects as one problem:** they have different causes and different levers (information sharing versus structural redundancy and recovery speed).

**Conclusion**

Risk propagation in tiered networks is governed by topology (where dependencies converge), time (survival versus recovery), and correlation (shared hidden nodes). Effective risk architecture maps beyond Tier-1, identifies nodes whose failure cascades, and sizes buffers and redundancy against the actual time-to-recover of those nodes. Model outputs are screening tools. Real-world behavior depends on contracts, inventories, and decisions made during an event, and may differ from simulated results.

**Related Topics**

- Multi-tier supply chain mapping and visibility
- Single points of failure and sub-tier concentration analysis
- Time-to-survive and time-to-recover analysis
- Bullwhip effect and demand signal distortion
- Supply chain stress testing and scenario simulation
- Common-cause and correlated failure modeling
- Supplier financial contagion and supply-chain finance
- Cyber risk and third-party software dependencies
- Supply chain digital twins
- Resilience strategies: dual sourcing, buffers, and postponement