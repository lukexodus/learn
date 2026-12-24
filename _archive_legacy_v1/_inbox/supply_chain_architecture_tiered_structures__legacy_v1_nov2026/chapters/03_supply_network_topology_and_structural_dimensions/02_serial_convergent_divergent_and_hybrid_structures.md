## Serial, Convergent, Divergent and Hybrid Structures


### Introduction and Scope

A **supply network structure** describes the pattern in which nodes (facilities, suppliers, and customers) are connected by material flow links. Four canonical patterns recur across industries:

- **Serial structure:** each node has exactly one predecessor and one successor, forming a chain.
- **Convergent structure:** many upstream nodes feed fewer downstream nodes, narrowing toward a single assembly or focal point (often called a V-structure or assembly structure).
- **Divergent structure:** few upstream nodes feed many downstream nodes, expanding toward many destinations (often called an A-structure or distribution structure).
- **Hybrid structure:** a combination of the patterns, usually convergent upstream of the focal company and divergent downstream of it, with serial segments and cross-links inside.

These patterns are expressed in graph terms. A supply network is a directed graph $G = (V, E)$, where $V$ is the set of nodes and $E$ the set of material links. A node's **in-degree** $k^{in}$ counts incoming links (number of suppliers) and its **out-degree** $k^{out}$ counts outgoing links (number of customers). The structural patterns are distinguished mainly by these degrees.

Structures also relate to **tiers**: Tier-1 suppliers deliver directly to the focal company (the OEM or brand owner), Tier-2 suppliers deliver to Tier-1, and Tier-n suppliers sit further upstream.

**Key Points**

- Structure determines where coordination effort, inventory, risk, and complexity concentrate.
- Convergent structures concentrate **component availability risk** at the assembler. Divergent structures concentrate **allocation and forecasting risk** at the hub.
- Real networks are almost always hybrid and are product-specific: the same firm can sit in a convergent structure for one product and a divergent one for another.
- The structural classification is a modeling lens. The thresholds and numeric examples below are illustrative, and outcomes depend on lead times, capacity, and demand patterns of the specific network.

---

### Degree Signatures of the Structures

| Structure | Typical Node Degrees | Graph Shape | Common Name |
| --- | --- | --- | --- |
| Serial | $k^{in} = 1$, $k^{out} = 1$ for interior nodes | Path | Chain |
| Convergent | $k^{in} \gg 1$, $k^{out} = 1$ at merge nodes | In-tree toward a root | V-structure, assembly |
| Divergent | $k^{in} = 1$, $k^{out} \gg 1$ at split nodes | Out-tree from a root | A-structure, distribution |
| Hybrid | Both $k^{in} > 1$ and $k^{out} > 1$ at some nodes | General directed graph, often a DAG with cross-links | General network |

```mermaid
flowchart LR
    subgraph Serial["Serial"]
        s1["Raw material"] --> s2["Component maker"] --> s3["Assembler"] --> s4["Retailer"]
    end
    subgraph Convergent["Convergent (V)"]
        c1["Supplier 1"] --> c4["Assembler"]
        c2["Supplier 2"] --> c4
        c3["Supplier 3"] --> c4
    end
    subgraph Divergent["Divergent (A)"]
        d1["Plant"] --> d2["Distribution center 1"]
        d1 --> d3["Distribution center 2"]
        d1 --> d4["Distribution center 3"]
    end
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 520" width="820" height="520" role="img" aria-label="Four Canonical Supply Network Structures (svg_diagram)">
<title>Four Canonical Supply Network Structures (svg_diagram)</title>
<rect x="0" y="0" width="820" height="520" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Four Canonical Supply Network Structures (svg_diagram)</text>

<text x="105" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#1a1a1a`">Serial</text>

<circle cx="40" cy="110" r="18" fill="`#dbeafe`" stroke="`#1e40af`" stroke-width="2" />

<circle cx="105" cy="110" r="18" fill="`#dbeafe`" stroke="`#1e40af`" stroke-width="2" />

<circle cx="170" cy="110" r="18" fill="`#dbeafe`" stroke="`#1e40af`" stroke-width="2" />

<line x1="58" y1="110" x2="85" y2="110" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="123" y1="110" x2="150" y2="110" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<text x="105" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#374151`">one in, one out</text>

<text x="410" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#1a1a1a`">Convergent (V)</text>

<circle cx="320" cy="90" r="16" fill="`#dcfce7`" stroke="`#166534`" stroke-width="2" />

<circle cx="320" cy="130" r="16" fill="`#dcfce7`" stroke="`#166534`" stroke-width="2" />

<circle cx="320" cy="170" r="16" fill="`#dcfce7`" stroke="`#166534`" stroke-width="2" />

<circle cx="460" cy="130" r="22" fill="`#e0e7ff`" stroke="`#3730a3`" stroke-width="3" />

<line x1="335" y1="95" x2="440" y2="124" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="336" y1="130" x2="436" y2="130" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="335" y1="166" x2="440" y2="137" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<text x="410" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#374151`">many in, one out</text>

<text x="705" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#1a1a1a`">Divergent (A)</text>

<circle cx="620" cy="130" r="22" fill="`#e0e7ff`" stroke="`#3730a3`" stroke-width="3" />

<circle cx="770" cy="90" r="16" fill="`#fce7f3`" stroke="`#9d174d`" stroke-width="2" />

<circle cx="770" cy="130" r="16" fill="`#fce7f3`" stroke="`#9d174d`" stroke-width="2" />

<circle cx="770" cy="170" r="16" fill="`#fce7f3`" stroke="`#9d174d`" stroke-width="2" />

<line x1="640" y1="124" x2="752" y2="95" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="642" y1="130" x2="750" y2="130" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="640" y1="137" x2="752" y2="165" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<text x="705" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#374151`">one in, many out</text>

<text x="410" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#1a1a1a`">Hybrid (convergent upstream, divergent downstream, cross-links)</text>

<circle cx="60" cy="320" r="16" fill="`#fef3c7`" stroke="`#92400e`" stroke-width="2" />

<circle cx="60" cy="400" r="16" fill="`#fef3c7`" stroke="`#92400e`" stroke-width="2" />

<circle cx="60" cy="470" r="16" fill="`#fef3c7`" stroke="`#92400e`" stroke-width="2" />

<circle cx="210" cy="340" r="18" fill="`#dcfce7`" stroke="`#166534`" stroke-width="2" />

<circle cx="210" cy="440" r="18" fill="`#dcfce7`" stroke="`#166534`" stroke-width="2" />

<circle cx="390" cy="390" r="26" fill="`#e0e7ff`" stroke="`#3730a3`" stroke-width="3" />

<circle cx="540" cy="390" r="18" fill="`#dbeafe`" stroke="`#1e40af`" stroke-width="2" />

<circle cx="700" cy="320" r="16" fill="`#fce7f3`" stroke="`#9d174d`" stroke-width="2" />

<circle cx="700" cy="390" r="16" fill="`#fce7f3`" stroke="`#9d174d`" stroke-width="2" />

<circle cx="700" cy="460" r="16" fill="`#fce7f3`" stroke="`#9d174d`" stroke-width="2" />

<line x1="76" y1="320" x2="192" y2="338" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="75" y1="395" x2="193" y2="348" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="75" y1="405" x2="193" y2="435" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="75" y1="466" x2="192" y2="446" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="226" y1="350" x2="366" y2="380" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="226" y1="432" x2="366" y2="400" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="416" y1="390" x2="520" y2="390" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="556" y1="382" x2="684" y2="328" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="558" y1="390" x2="682" y2="390" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="556" y1="398" x2="684" y2="452" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<text x="130" y="500" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#374151`">Tier-3 / Tier-2: convergent</text>

<text x="390" y="500" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#374151`">Focal company</text>

<text x="650" y="500" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#374151`">Distribution: divergent</text>

</svg>

---

### Serial Structures

#### Definition

A **serial structure** is a linear sequence of $N$ stages in which each stage receives material from exactly one predecessor and delivers to exactly one successor. Formally, interior nodes satisfy $k^{in} = k^{out} = 1$. Examples include a simplified chain from raw material through refining, component fabrication, final assembly, and retail.

In the inventory-theory literature, this is often called a **multi-echelon serial system**, where each "echelon" is a stage.

#### Characteristics

| Dimension | Serial Behavior |
| --- | --- |
| Coordination | Simple: one counterpart upstream, one downstream |
| Flow routing | Fixed, no alternatives |
| Risk | Any node or link failure interrupts the entire chain (every interior node is an articulation point in the undirected view) |
| Visibility | Straightforward to trace, since there is one path |
| Lead time | Additive across stages |
| Flexibility | Low: no substitute path |

#### Lead Time and Pipeline Inventory

The end-to-end **cumulative lead time** is the sum of stage lead times $\tau_i$:

$$T = \sum_{i=1}^{N} \tau_i$$

By Little's Law, the average work-in-process (pipeline) inventory in a stable system equals throughput times time in system:

$$I = \lambda \cdot T$$

where $\lambda$ is the average flow rate in units per period.

**Example.** A four-stage chain has stage lead times of 10, 5, 7, and 3 days, and a flow of 200 units per day.

$$T = 10 + 5 + 7 + 3 = 25 \text{ days}, \qquad I = 200 \times 25 = 5000 \text{ units}$$

#### Reliability of a Serial Chain

If node $i$ operates successfully with probability $r_i$ in a period and failures are independent, the chain succeeds only when every stage works:

$$R_{serial} = \prod_{i=1}^{N} r_i$$

**Example.** Five stages each with $r_i = 0.95$:

$$R_{serial} = 0.95^5 \approx 0.774$$

Even individually reliable stages produce a markedly lower chain reliability. [Inference] Real failures are often correlated (for example, a regional event affecting several stages), so the independence assumption typically overstates reliability.

#### Bullwhip Effect in Serial Chains

In serial chains, demand signals pass through every stage, and each stage forecasts and orders from its immediate customer's orders. The variance of orders tends to amplify upstream. A commonly cited lower bound for a stage using a moving average forecast over $p$ periods with lead time $L$ is:

$$\frac{Var(q)}{Var(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

where $q$ is the order quantity placed by the stage and $D$ is the demand it observes. This result is from the classic analysis of the bullwhip effect (Lee, Padmanabhan, and Whang) and applies under specific assumptions (a simple order-up-to policy, a moving average forecast, and independent and identically distributed demand). Longer lead times $L$ and shorter averaging windows $p$ increase amplification.

#### Where Serial Structures Appear

- Continuous process industries with sequential transformation steps.
- Single-source supply paths for a specialized material.
- Linear logistics lanes (factory to port to ocean carrier to port to warehouse).
- Teaching models, such as the multi-stage beer distribution game.

#### Mitigation Tactics

| Concern | Tactic |
| --- | --- |
| Single point of failure | Add parallel capacity or qualified alternates at critical stages |
| Long cumulative lead time | Shorten the slowest stages, or use postponement |
| Demand amplification | Share point-of-sale data upstream, shorten order cycles |
| Pipeline inventory cost | Reduce batch sizes, use synchronized scheduling |

---

### Convergent Structures

#### Definition

A **convergent structure** (V-structure) has many upstream nodes whose outputs combine into fewer downstream nodes. The merge node (an assembler, or the focal company) has high in-degree $k^{in}$ and typically $k^{out} = 1$. A smartphone assembler receiving displays, batteries, chips, and housings is a typical case, as is any bill-of-materials (BOM) based product.

The **bill of materials** is itself a convergent dependency graph: each parent item requires specific quantities of child items.

#### Characteristics

| Dimension | Convergent Behavior |
| --- | --- |
| Coordination | Complex at the merge node, which must synchronize many suppliers |
| Dependency | Production requires all components (an "AND" dependency) |
| Risk | Shortage of any one component stops assembly |
| Inventory | Component inventory must be balanced to avoid "kits" with missing parts |
| Forecasting | Component demand is **dependent demand**, derived from the finished product plan |
| Complexity | Grows with the number of distinct components and suppliers |

#### Availability of Assembly

Assembly of one unit requires all $p$ components. If component $j$ is available with probability $a_j$ and availabilities are independent, the probability that a complete kit is available is:

$$A_{kit} = \prod_{j=1}^{p} a_j$$

**Example.** Ten components, each with $a_j = 0.98$:

$$A_{kit} = 0.98^{10} \approx 0.817$$

This is the multiplicative effect of the "AND" dependency. It is the reason convergent structures reward high service levels at every component, and why the weakest components dominate performance.

#### Order Release and the Longest Path

The earliest time at which assembly can start, given component lead times $\tau_j$, is governed by the longest (critical) inbound path:

$$T_{assembly} = \max_{j} \; \tau_j$$

If an order for the finished product is placed at time 0 and every component is ordered at time 0, assembly starts only when the slowest component arrives. Reducing the lead time of non-critical components does not shorten the schedule. **Material requirements planning (MRP)** offsets orders by each item's lead time so that components arrive together.

**Example.** Components with lead times of 14, 21, 7, and 35 days give $T_{assembly} = 35$ days. Improving the 7-day component to 3 days changes nothing, while improving the 35-day component to 28 days shortens the schedule to 28 days (the 21-day component is then no longer critical, and the next-longest path, 28 days, becomes the constraint).

#### Safety Stock and Component Commonality

For a component with demand standard deviation $\sigma_d$ over lead time and service factor $z$, safety stock is commonly approximated as:

$$SS = z \cdot \sigma_{d}$$

When several products share a component (**commonality**), pooled demand variability is lower than the sum of individual variabilities. For independent demands with standard deviations $\sigma_1$ and $\sigma_2$:

$$\sigma_{pooled} = \sqrt{\sigma_1^2 + \sigma_2^2} < \sigma_1 + \sigma_2$$

This is the statistical basis for component standardization as a way to reduce safety stock.

#### Convergent Structure Across Tiers

Convergence also occurs across tiers. Many Tier-3 sources may feed a few Tier-2 suppliers, which feed a few Tier-1 suppliers, which feed the focal company. A hidden risk is **shared upstream nodes**: two Tier-1 suppliers that appear independent may rely on the same Tier-3 source, so the structure converges more than Tier-1 visibility suggests.

#### Mitigation Tactics

| Concern | Tactic |
| --- | --- |
| Single missing component halts assembly | Dual sourcing for critical components, safety stock on long-lead items |
| Synchronization difficulty | Supplier-managed inventory, kanban or consignment, supplier hubs near the assembler |
| Complexity from many components | Component commonality, modular design, supplier consolidation (balanced against concentration risk) |
| Hidden upstream dependence | Multi-tier mapping and shared-node detection |

---

### Divergent Structures

#### Definition

A **divergent structure** (A-structure) has a few upstream nodes whose output is distributed across many downstream nodes. The split node (a plant or distribution center) has low in-degree and high out-degree $k^{out}$. Examples include a refinery supplying many terminals, a central warehouse supplying stores, and a single raw ingredient used to make multiple product variants.

In manufacturing, divergent flows also occur in **co-production** or **joint-product processes** (for example, a single crude oil input yielding several fuel grades), and in **product differentiation**, where a common intermediate is customized into many variants.

#### Characteristics

| Dimension | Divergent Behavior |
| --- | --- |
| Coordination | Allocation problem: distribute limited supply across many demands |
| Demand | Independent demand at each downstream node, subject to forecast error |
| Risk | Hub failure affects many customers simultaneously |
| Inventory | Safety stock is held at several downstream locations |
| Forecasting | Forecast accuracy decreases at finer granularity |
| Opportunity | Risk pooling and postponement |

#### Risk Pooling

Holding inventory centrally rather than at each of $n$ locations reduces total safety stock. If each location has independent demand with standard deviation $\sigma$ over the replenishment lead time, the combined safety stock requirement is:

| Policy | Safety Stock |
| --- | --- |
| Decentralized (each location holds its own) | $n \cdot z \cdot \sigma$ |
| Centralized (pooled) | $z \cdot \sqrt{n} \cdot \sigma$ |

The ratio of centralized to decentralized safety stock is:

$$\frac{z \sqrt{n}\, \sigma}{n\, z \sigma} = \frac{1}{\sqrt{n}}$$

**Example.** Nine retail locations, each with $\sigma = 30$ units, $z = 1.65$:

- Decentralized: $9 \times 1.65 \times 30 = 445.5$ units.
- Centralized: $1.65 \times \sqrt{9} \times 30 = 1.65 \times 3 \times 30 = 148.5$ units.

Pooling reduces safety stock to one third. This assumes independent and identically distributed demand and equal lead times. Positively correlated demand reduces the benefit, and centralization can lengthen delivery times to customers.

#### Postponement

**Postponement** delays product differentiation until demand is known, so the divergence point is moved closer to the customer. Upstream stages produce a generic item, which is a convergent-to-generic strategy, and the final customization step happens late.

```mermaid
flowchart LR
    subgraph Early["Early differentiation"]
        e1["Raw material"] --> e2["Variant A line"] --> e3["Stock A"]
        e1 --> e4["Variant B line"] --> e5["Stock B"]
        e1 --> e6["Variant C line"] --> e7["Stock C"]
    end
    subgraph Late["Postponed differentiation"]
        l1["Raw material"] --> l2["Common platform"] --> l3["Generic stock"]
        l3 --> l4["Final customization A"]
        l3 --> l5["Final customization B"]
        l3 --> l6["Final customization C"]
    end
```

Postponement shifts the **decoupling point** (the position where flow switches from forecast-driven to order-driven) toward the customer, which concentrates forecast risk on generic inventory instead of many variants.

#### Allocation Under Shortage

When total supply $S$ is less than total demand $\sum_i D_i$, the hub must allocate. Common rules include:

- **Proportional allocation:** $a_i = S \cdot \frac{D_i}{\sum_k D_k}$.
- **Priority allocation:** serve higher-priority customers first.
- **Fair-share or turn-and-earn:** base allocation on historical sales.

[Inference] Customers who anticipate rationing may inflate their orders (the "rationing game"), which distorts the demand signal. Allocation rules based on past sales rather than current orders can reduce this effect.

#### Mitigation Tactics

| Concern | Tactic |
| --- | --- |
| Hub failure | Backup facility, geographic diversification of hubs |
| Forecast error across many nodes | Aggregate forecasting, risk pooling, postponement |
| Distribution cost | Network optimization of facility count and location |
| Shortage allocation | Transparent, history-based allocation rules |

---

### Hybrid Structures

#### Definition

A **hybrid structure** combines serial, convergent, and divergent patterns. The most common form is an **hourglass** (or "diamond" shape): a convergent structure upstream of the focal company, a divergent structure downstream, and the focal company at the narrow neck.

```mermaid
flowchart LR
    R1["Raw material 1"] --> S1["Tier-2 A"]
    R2["Raw material 2"] --> S1
    R2 --> S2["Tier-2 B"]
    R3["Raw material 3"] --> S2
    S1 --> T1["Tier-1 X"]
    S2 --> T1
    S2 --> T2["Tier-1 Y"]
    T1 --> OEM["Focal company"]
    T2 --> OEM
    OEM --> D1["Regional DC 1"]
    OEM --> D2["Regional DC 2"]
    D1 --> C1["Customer A"]
    D1 --> C2["Customer B"]
    D2 --> C3["Customer C"]
    S1 -.->|"lateral link"| S2
```

#### Features of Real Hybrid Networks

| Feature | Description |
| --- | --- |
| **Hourglass shape** | Wide at both ends, narrow at the focal company |
| **Serial segments** | Linear lanes inside the larger network, such as a single-mode transport corridor |
| **Skip-tier links** | A Tier-3 supplier delivering directly to Tier-1 or the focal company |
| **Lateral links** | Trade between nodes in the same tier |
| **Shared nodes** | Suppliers or facilities that serve several chains (multi-tier and multi-product membership) |
| **Reverse flows** | Returns and recycling, which add cycles and make the graph non-acyclic |
| **Multi-product overlay** | Each product has its own subgraph, and the product subgraphs overlap on shared resources |

#### Shared Resources and Coupling

Different products often share a plant, a port, or a supplier. When two product subgraphs share a node, a disruption or a capacity shortage at that node couples the products. [Inference] Coupling is difficult to see when each product is analyzed in isolation, so network-level analysis across products typically reveals concentration that product-level views miss.

#### Classification of a Node by Degree

A simple heuristic classifies each node in a hybrid network by its local structure.

| Condition | Local Pattern |
| --- | --- |
| $k^{in} = 1,\; k^{out} = 1$ | Serial |
| $k^{in} > 1,\; k^{out} = 1$ | Convergent (merge) |
| $k^{in} = 1,\; k^{out} > 1$ | Divergent (split) |
| $k^{in} > 1,\; k^{out} > 1$ | General hybrid (hub, cross-dock, or shared resource) |
| $k^{in} = 0$ | Source |
| $k^{out} = 0$ | Sink |

---

### Comparative Summary

| Attribute | Serial | Convergent | Divergent | Hybrid |
| --- | --- | --- | --- | --- |
| Dominant risk | Chain break | Missing component | Hub failure, allocation error | Hidden coupling, complexity |
| Planning difficulty | Low | Medium to high (synchronization) | Medium (forecast, allocation) | High |
| Lead time logic | Sum of stages | Maximum over inbound paths | Hub lead time plus outbound leg | Longest path through the graph |
| Key analytical tool | Little's Law, bullwhip analysis | Kit availability, MRP | Risk pooling, postponement | Graph metrics, simulation |
| Redundancy options | Parallel stage | Dual sourcing per component | Backup hub | Multi-path routing |
| Typical industries | Process and commodity | Assembly, electronics, automotive | Distribution, petrochemicals, apparel | Most manufacturing and retail firms |

---

### Worked Example: Classifying and Analyzing a Network

#### Network Definition

Consider a network with nodes and directed links as follows.

| From | To | Volume (units per week) | Lead Time (days) |
| --- | --- | --- | --- |
| M1 | P1 | 500 | 10 |
| M2 | P1 | 500 | 14 |
| M3 | P2 | 300 | 21 |
| P1 | A | 500 | 5 |
| P2 | A | 300 | 7 |
| A | D1 | 400 | 3 |
| A | D2 | 400 | 4 |
| D1 | R1 | 200 | 2 |
| D1 | R2 | 200 | 2 |
| D2 | R3 | 400 | 2 |

Here $M$ denotes material sources, $P$ Tier-1 suppliers, $A$ the focal assembler, $D$ distribution centers, and $R$ retailers.

#### Step 1: Degree and Pattern Classification

| Node | $k^{in}$ | $k^{out}$ | Pattern |
| --- | --- | --- | --- |
| M1, M2, M3 | 0 | 1 | Source |
| P1 | 2 | 1 | Convergent |
| P2 | 1 | 1 | Serial |
| A | 2 | 2 | Hybrid hub (neck of the hourglass) |
| D1 | 1 | 2 | Divergent |
| D2 | 1 | 1 | Serial |
| R1, R2, R3 | 1 | 0 | Sink |

The overall network is **hybrid**: it is convergent upstream, passes through the single focal node A, and is divergent downstream.

#### Step 2: Inbound Critical Path to A

Path lead times to A:

| Path | Calculation | Days |
| --- | --- | --- |
| M1 to P1 to A | 10 + 5 | 15 |
| M2 to P1 to A | 14 + 5 | 19 |
| M3 to P2 to A | 21 + 7 | 28 |

$$T_{assembly} = \max(15, 19, 28) = 28 \text{ days}$$

The M3 path through P2 is critical. Shortening the M1 or M2 paths does not reduce the assembly lead time, so improvement effort belongs on the P2 path.

#### Step 3: Outbound Lead Time to Retail

| Path | Calculation | Days |
| --- | --- | --- |
| A to D1 to R1 or R2 | 3 + 2 | 5 |
| A to D2 to R3 | 4 + 2 | 6 |

#### Step 4: End-to-End Longest Path

$$T_{total} = 28 + 6 = 34 \text{ days}$$

from the slowest source to the slowest retailer.

#### Step 5: Pipeline Inventory Estimate

With a weekly flow of 800 units entering A (500 + 300), a daily rate is approximately $800/7 \approx 114.3$ units per day. Applying Little's Law along the critical path of 34 days gives an indicative pipeline inventory:

$$I \approx 114.3 \times 34 \approx 3886 \text{ units}$$

This is an upper-bound style estimate, because the shorter paths hold less inventory, so a path-by-path calculation would give a lower total. Treat the figure as illustrative.

#### Step 6: Risk Reading

| Finding | Basis | Implication |
| --- | --- | --- |
| P2 is a single-source serial path with a 28-day lead time | $k^{in}=1$ for P2, longest inbound path | Highest schedule and availability risk. Candidate for dual sourcing or buffer stock |
| A is the neck of the hourglass | All inbound and outbound flow passes through A | Total dependence on one focal node (expected, but a single point of failure) |
| D2 serves R3 only, as a serial segment | $k^{in}=k^{out}=1$ | Any failure at D2 cuts off R3 |
| D1 provides risk pooling for R1 and R2 | Divergent node | Pooling reduces safety stock relative to separate stocks at each retailer |

**Output**

```text
Classification summary
----------------------
Overall structure: Hybrid (hourglass)
Upstream:   convergent at P1, serial at P2
Focal node: A (k_in=2, k_out=2)
Downstream: divergent at D1, serial at D2

Inbound critical path:  M3 -> P2 -> A   (28 days)
Outbound longest path:  A  -> D2 -> R3  (6 days)
End-to-end longest:     34 days
```

---

### Implementation

#### Python with NetworkX: Structural Classification

NetworkX is an open-source Python library for graph analysis. Function behavior may vary between versions, so consult the documentation for the installed release.

```python
import networkx as nx

G = nx.DiGraph()
links = [
    ("M1", "P1", 10), ("M2", "P1", 14), ("M3", "P2", 21),
    ("P1", "A", 5), ("P2", "A", 7),
    ("A", "D1", 3), ("A", "D2", 4),
    ("D1", "R1", 2), ("D1", "R2", 2), ("D2", "R3", 2),
]
for u, v, lt in links:
    G.add_edge(u, v, lead_time=lt)

def classify(graph, node):
    k_in, k_out = graph.in_degree(node), graph.out_degree(node)
    if k_in == 0:
        return "source"
    if k_out == 0:
        return "sink"
    if k_in == 1 and k_out == 1:
        return "serial"
    if k_in > 1 and k_out == 1:
        return "convergent"
    if k_in == 1 and k_out > 1:
        return "divergent"
    return "hybrid"

for n in G.nodes:
    print(n, classify(G, n))

# Longest (critical) path by lead time; valid because the graph is a DAG
assert nx.is_directed_acyclic_graph(G)
critical = nx.dag_longest_path(G, weight="lead_time")
length = nx.dag_longest_path_length(G, weight="lead_time")
print("Critical path:", critical, "Total days:", length)

# Inbound critical path to the assembler
upstream = G.subgraph(nx.ancestors(G, "A") | {"A"})
print("Inbound:", nx.dag_longest_path(upstream, weight="lead_time"),
      nx.dag_longest_path_length(upstream, weight="lead_time"))
```

Expected result for the example: the critical path is `M3, P2, A, D2, R3` with a total of 34 days, and the inbound critical path is `M3, P2, A` with 28 days.

#### Reliability and Availability Calculations

```python
from math import prod

def serial_reliability(r):
    """All stages must work."""
    return prod(r)

def kit_availability(a):
    """All components must be available (convergent AND dependency)."""
    return prod(a)

def pooled_safety_stock(z, sigma, n):
    """Centralized safety stock for n independent, identical locations."""
    return z * (n ** 0.5) * sigma

def decentralized_safety_stock(z, sigma, n):
    return n * z * sigma

print(round(serial_reliability([0.95] * 5), 3))        # 0.774
print(round(kit_availability([0.98] * 10), 3))         # 0.817
print(round(decentralized_safety_stock(1.65, 30, 9), 1))  # 445.5
print(round(pooled_safety_stock(1.65, 30, 9), 1))         # 148.5
```

#### Monte Carlo Disruption Test

Analytical formulas assume independence. A simulation can test structural vulnerability by randomly failing nodes and checking whether the demand nodes remain supplied.

```python
import random

def supplied_fraction(graph, sources, sinks, fail_prob, trials=10000, seed=7):
    rng = random.Random(seed)
    ok_total = 0.0
    for _ in range(trials):
        H = graph.copy()
        for node in list(H.nodes):
            if node not in sources and node not in sinks and rng.random() < fail_prob:
                H.remove_node(node)
        served = sum(
            1 for s in sinks if s in H and any(src in H and nx.has_path(H, src, s) for src in sources)
        )
        ok_total += served / len(sinks)
    return ok_total / trials

print(supplied_fraction(G, ["M1", "M2", "M3"], ["R1", "R2", "R3"], fail_prob=0.05))
```

This connectivity test is simple: it ignores capacity and requires only a single path from any source. In convergent structures, where all components are required, a more faithful test requires a path from **every** required component source. Results depend on the chosen failure probability and are illustrative.

---

### Structure-Specific Design Guidance

| Question | Serial | Convergent | Divergent | Hybrid |
| --- | --- | --- | --- | --- |
| Where to hold buffer stock? | At the stage after the longest or least reliable step | At long-lead and single-source components | At the hub (pooled) and at the customer-facing edge for fast items | At decoupling points on critical paths |
| How to add redundancy? | Parallel stage or alternate route | Qualified second source per critical part | Secondary hub or cross-shipping between hubs | Multi-path routing, shared-node mitigation |
| What to measure? | Cumulative lead time, stage reliability | Kit fill rate, supplier on-time delivery, critical-path slack | Fill rate by node, allocation fairness, forecast bias | Concentration (HHI), path diversity, shared-node exposure |
| Main design lever | Shorten and parallelize | Simplify and standardize BOM | Postpone differentiation, pool inventory | Segment by product and criticality |

[Inference] Many organizations segment their hybrid networks, applying lean and cost-focused designs to stable, high-volume flows and agile, redundant designs to volatile or critical flows. The appropriate split varies with product characteristics and risk appetite.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the network as one structure | Wrong tools applied, such as risk pooling to an assembly problem | Classify at node and product level, then combine |
| Assuming independence of failures | Reliability and availability overstated | Model correlated and regional failures |
| Optimizing non-critical paths | Effort without schedule benefit | Identify the critical path before investing |
| Cutting suppliers to reduce convergent complexity | Increased concentration risk | Balance consolidation against dual sourcing |
| Centralizing inventory without checking correlation | Pooling benefit overstated, delivery time worsened | Test demand correlation and service-time constraints |
| Ignoring sub-tier convergence | Hidden shared suppliers | Map beyond Tier-1 and detect shared upstream nodes |
| Static classification | Structure changes as suppliers and products change | Review structure periodically and version the graph |

**Conclusion**

Serial, convergent, divergent, and hybrid structures describe how material flows combine and split across a supply network. Serial chains accumulate lead time and reliability loss, convergent structures impose an "all components required" dependency on the assembler, and divergent structures create allocation and forecasting challenges that risk pooling and postponement can ease. Most real networks are hybrid, shaped like an hourglass around the focal company, with serial segments, skip-tier links, lateral links, and shared nodes that couple products together. Classifying nodes by in-degree and out-degree, tracing critical paths, and applying structure-appropriate quantitative tools lets architects place buffers, redundancy, and governance where the topology creates the greatest exposure. All numeric examples here are illustrative, and real behavior depends on the capacity, lead times, demand patterns, and failure correlations of the specific network.

**Next Steps**

- Classify every node of a real product family by $k^{in}$ and $k^{out}$, and mark the convergent, divergent, and serial segments.
- Compute inbound critical paths and slack for each assembly node, and identify which suppliers drive the schedule.
- Quantify kit availability for a representative BOM and test the sensitivity to the weakest components.
- Evaluate risk pooling and postponement options for a divergent distribution network using demand correlation data.
- Build a multi-product overlay to detect shared nodes and capacity coupling across product subgraphs.

**Related Topics**

- Bill of materials as a dependency graph and MRP logic
- Risk pooling, postponement, and decoupling point placement
- Bullwhip effect and demand signal distortion
- Multi-echelon inventory optimization
- Supplier concentration and shared-upstream detection
- Critical path analysis and schedule slack in supply networks
- Network centrality and single-point-of-failure analysis
- Component commonality and modular product design
- Hourglass and tiered network archetypes
- Resilience simulation and disruption propagation