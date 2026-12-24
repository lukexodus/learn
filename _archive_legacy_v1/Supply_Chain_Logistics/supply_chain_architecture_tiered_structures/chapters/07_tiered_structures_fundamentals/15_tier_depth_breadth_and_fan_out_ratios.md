## Tier Depth, Breadth, and Fan Out Ratios


### Definition and Scope

Tier depth, breadth, and fan-out ratio are the three primary quantitative descriptors used to characterize the structural shape of a supply chain graph. Together they move supply chain analysis beyond qualitative tier labeling (covered in prior sections of this chapter) into measurable structural metrics that support comparison, risk scoring, and complexity assessment.

**Key Points**

- **Depth**: The number of tiers between the focal firm and the furthest traced node (typically Tier N / raw material origin)
- **Breadth**: The number of distinct entities present at a given tier level
- **Fan-out ratio**: The rate at which entity count changes between adjacent tiers, capturing whether the chain is converging (fan-in, moving upstream) or diverging (fan-out, moving downstream)
- These three metrics are structurally independent — a chain can be deep with narrow breadth, shallow with wide breadth, or any combination thereof

### Depth

```mermaid
flowchart LR
    FF["Focal Firm"] --> T1["Tier 1"] --> T2["Tier 2"] --> T3["Tier 3"] --> TN["Tier N<br/>(Depth = N)"]
```

Formally, depth is the length of the longest traced path (or, depending on convention, the shortest path — see below) from the focal firm to a terminal origin node.

$$\text{Depth} = \max_{e \in \text{TerminalNodes}} \text{GraphDepth}(e)$$

**Key Points**

- **Maximum depth** captures the single longest traceable path — useful for identifying worst-case visibility gaps but sensitive to a single outlier chain
- **Average depth** (mean path length across all terminal nodes) better represents typical chain structure but can obscure a small number of very deep, high-risk paths
- Depth is convention-dependent (see Tier Counting Conventions Across Industries) — the same physical chain can report different depth values depending on transaction-based vs. process-stage-based counting
- Depth is frequently *unknown* rather than a fixed measured quantity, since visibility degrades with distance from the focal firm (see the traceability gap discussion under Tier N and Raw Material Origin) — reported depth often reflects the limit of current tracing effort rather than the chain's true structural depth

### Breadth

```mermaid
flowchart TD
    FF["Focal Firm"]
    FF --> A["Tier 1: A"]
    FF --> B["Tier 1: B"]
    FF --> C["Tier 1: C"]
    FF --> D["Tier 1: D"]
    A --> E["Tier 2: E"]
    A --> F["Tier 2: F"]
    B --> G["Tier 2: G"]

    style FF fill:#1b4332,color:#fff
```

Breadth at a given tier is simply the entity count observed at that level:

$$\text{Breadth}(t) = |\{e : \text{Tier}(e) = t\}|$$

**Key Points**

- Breadth is typically measured per-tier rather than as a single chain-wide figure, since breadth generally varies substantially across tiers
- Tier 1 breadth is the most reliably measurable, since Tier 1 entities are, by definition, in direct contractual relationship with the focal firm (see Direct Versus Indirect Relationships)
- Breadth at deeper tiers is subject to the same visibility degradation as depth — reported Tier 3+ breadth figures should generally be treated as a lower bound rather than a complete count, given the traceability gap
- High Tier 1 breadth (many direct suppliers) does not necessarily indicate low concentration risk — see Firms Appearing at Multiple Tiers and Lateral Relationships Within a Tier for cases where apparent breadth overstates true independence

### Fan-Out Ratio

The fan-out ratio quantifies how entity count changes moving from one tier to the adjacent tier, and its sign/magnitude indicates whether the chain is converging or diverging at that point.

$$\text{FanOut}(t \to t+1) = \frac{\text{Breadth}(t+1)}{\text{Breadth}(t)}$$

```mermaid
flowchart LR
    subgraph Upstream["Upstream: Fan-In (svg_diagram)"]
        direction LR
        U3["Tier 3<br/>Breadth: 50"] --> U2["Tier 2<br/>Breadth: 15"] --> U1["Tier 1<br/>Breadth: 4"] --> UFF["Focal Firm<br/>Breadth: 1"]
    end
```

```mermaid
flowchart LR
    subgraph Downstream["Downstream: Fan-Out (svg_diagram)"]
        direction LR
        DFF["Focal Firm<br/>Breadth: 1"] --> D1["Tier 1<br/>Breadth: 3"] --> D2["Tier 2<br/>Breadth: 40"] --> D3["Tier 3<br/>(Consumers)<br/>Breadth: 10,000+"]
    end
```

**Key Points**

- **Upstream fan-out ratio < 1** (fan-in): entity count decreases moving toward the focal firm, i.e., increases moving upstream toward raw material origin — the typical pattern, since many raw material sources feed progressively fewer, more consolidated processing/assembly points
- **Downstream fan-out ratio > 1** (fan-out): entity count increases moving toward the end consumer — the typical pattern, since few production points serve progressively more distribution/retail/consumer nodes
- A ratio near 1 at any tier boundary indicates a roughly pass-through relationship (one supplier per one buyer), which is structurally unusual in most industries but can occur in highly specialized, low-volume supply chains
- [Inference] Ratios far from 1 in either direction — very high fan-in (many-to-one) or very high fan-out (one-to-many) — tend to indicate a structural bottleneck or chokepoint at that tier boundary, since a large amount of downstream/upstream activity is dependent on a comparatively small set of intermediating nodes

### Bottleneck Identification via Fan-Out Analysis

```mermaid
flowchart TD
    T3["Tier 3<br/>Breadth: 200<br/>(many mines)"] --> T2["Tier 2<br/>Breadth: 3<br/>(few smelters)"]
    T2 --> T1["Tier 1<br/>Breadth: 12<br/>(component makers)"]
    T1 --> FF["Focal Firm"]

    style T2 fill:#d00000,color:#fff
```

A steep fan-out ratio change at a single tier boundary — in this example, 200 Tier 3 entities converging to just 3 Tier 2 entities — flags a **structural chokepoint**: a small number of nodes through which a disproportionate volume of upstream material must pass. This pattern is common in industries with capital-intensive processing steps (smelting, refining, semiconductor fabrication) that only a small number of facilities globally can perform.

**Key Points**

- Chokepoint tiers warrant disproportionate risk management investment relative to their entity count, since disruption there affects a much larger downstream population than disruption at a high-breadth tier
- Fan-out analysis is a practical, data-driven method for *identifying* where to prioritize direct engagement or tier-skipping (see Cross Tier and Tier Skipping Relationships) rather than treating all tiers as equally deserving of visibility investment
- [Confirmed] This pattern is well documented in cobalt (DRC mining → limited smelter capacity) and semiconductor (many equipment/material inputs → limited advanced-node fabrication capacity) supply chains specifically

### Composite Structural Shape

Combining depth, breadth-per-tier, and fan-out ratio produces an overall structural profile that can be visualized as a shape:

```mermaid
flowchart LR
    subgraph Hourglass["Hourglass Shape (svg_diagram)"]
        direction LR
        H1["Wide upstream<br/>breadth"] --> H2["Narrow<br/>chokepoint"] --> H3["Wide downstream<br/>breadth"]
    end
```

**Key Points**

- **Hourglass structure**: Wide breadth at raw material origin, narrowing sharply at a processing chokepoint, then widening again downstream toward distribution — a commonly cited [Inference] shape in commodity-dependent manufacturing chains (electronics, apparel dyeing/finishing) due to capital concentration at specific processing stages
- **Pyramid structure** (upstream only): Steadily widening breadth at each tier moving upstream with no sharp chokepoint — associated with less capital-intensive, more geographically distributed raw material sourcing (e.g., agricultural commodities with many viable growing regions)
- **Funnel structure** (downstream only): Steadily widening breadth toward end consumers with no intermediate consolidation — characteristic of DTC-heavy or low-intermediary channel structures (see Customer Side Tiers from Distributors to End Consumers)

### Practical Applications

| Metric | Primary Use Case |
| --- | --- |
| Maximum depth | Identifying worst-case traceability gap; regulatory disclosure scoping (how many tiers must be covered) |
| Average depth | Benchmarking overall chain complexity across product lines or business units |
| Per-tier breadth | Supplier base sizing; audit program resource allocation |
| Fan-out ratio | Chokepoint/bottleneck identification; risk concentration prioritization |
| Breadth trend over time | Detecting supply base consolidation or diversification trends |

### Worked Example: Comparing Two Product Lines

```mermaid
flowchart TD
    subgraph PA["Product Line A: Shallow, Wide (svg_diagram)"]
        direction TB
        A0["Focal Firm"] --> A1["Tier 1<br/>Breadth: 8"]
        A1 --> A2["Tier 2<br/>Breadth: 25"]
    end
    subgraph PB["Product Line B: Deep, Narrow (svg_diagram)"]
        direction TB
        B0["Focal Firm"] --> B1["Tier 1<br/>Breadth: 2"]
        B1 --> B2["Tier 2<br/>Breadth: 3"]
        B2 --> B3["Tier 3<br/>Breadth: 2"]
        B3 --> B4["Tier 4<br/>Breadth: 1"]
    end
```

Product Line A (depth 2, wide breadth) presents lower concentration risk per tier but a larger absolute audit/compliance workload due to higher entity counts. Product Line B (depth 4, narrow breadth) presents the opposite tradeoff: fewer entities to manage, but each is a higher-consequence single point of failure, particularly the Tier 4 node with breadth 1 — a sole-source dependency by definition.

### Data Modeling Considerations

Depth, breadth, and fan-out are all derived/computed metrics rather than stored facts — they should be calculated from the underlying entity/edge graph rather than maintained as separately-entered data, to avoid drift between the graph and the metrics describing it:



```
-- Computed, not stored directly
breadth(tier_level) = COUNT(DISTINCT entity_id) WHERE graph_depth = tier_level
depth_max = MAX(graph_depth) across all terminal (no further upstream edge) nodes
depth_avg = AVG(graph_depth) across all terminal nodes

fan_out_ratio(t) = breadth(t+1) / NULLIF(breadth(t), 0)
```

$$\text{ChokepointScore}(t) = \left| \log \frac{\text{Breadth}(t+1)}{\text{Breadth}(t)} \right|$$

A log-ratio formulation for chokepoint scoring avoids the asymmetry of a raw ratio (where fan-in of 0.05 and fan-out of 20 represent equally extreme convergence/divergence but appear numerically very different), making it easier to rank tier boundaries by structural extremity regardless of direction.

### Common Pitfalls

**Key Points**

- Treating reported depth/breadth figures as complete measurements rather than lower bounds constrained by current tracing visibility, particularly at Tier 3+
- Using maximum depth alone without also considering average depth, which can produce a misleadingly alarming or reassuring picture depending on which single metric is emphasized
- Ignoring fan-out ratio analysis and instead distributing risk management effort evenly across tiers, missing genuine chokepoints that warrant disproportionate attention
- Comparing depth/breadth figures across firms or product lines without first normalizing for tier-counting convention differences (see Tier Counting Conventions Across Industries)

### Related Topics

- Tier N and Raw Material Origin
- Tier Counting Conventions Across Industries
- Firms Appearing at Multiple Tiers
- Chokepoint and Bottleneck Risk Analysis
- Supply Chain Graph Data Modeling Patterns
- Sole-Source Dependency Risk Assessment