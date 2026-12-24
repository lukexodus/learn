## Layering from Strategic Vision to Tactical Execution


### Purpose of the Layering Structure

The Strategy and Tactics (S&T) Tree achieves organizational alignment not through a single top-down directive, but through a **layered decomposition** in which each level receives a strategy derived from the level above and independently formulates its own tactic to achieve it. This entry addresses the *vertical* structure of that decomposition — how a single, abstract statement of organizational vision at the top of the tree is progressively translated into concrete, assignable, ground-level action without any single level dictating execution detail to the levels below it.

The layering mechanism is what allows the S&T Tree to avoid two opposite failure modes common in conventional strategic planning: **over-centralization** (where every action is specified from the top, producing a brittle plan disconnected from local operating reality) and **under-alignment** (where local units are given goals without a defensible logical connection to the organizational vision, producing well-intentioned but disconnected local optimization).

### The Propagation Mechanism

The structural rule governing every transition between adjacent layers is the same regardless of where in the hierarchy it occurs:

$$\text{Tactic}_{N} \Rightarrow \text{Strategy}_{N+1}$$

The tactic selected to satisfy a strategy at level $N$ becomes the strategy that level $N+1$ must independently determine a tactic for. This single rule, applied recursively, is what produces the full vertical span from vision to execution — no additional or different mechanism governs the transition at the top of the tree versus the bottom.

```mermaid
flowchart TD
    Vision["Layer 0: Goal / Vision
Strategy: Ultimate organizational purpose"]
    VisionTactic["Layer 0 Tactic:
General approach to the vision"]
    Strategic["Layer 1: Strategic
Strategy: derived from Layer 0 Tactic"]
    StrategicTactic["Layer 1 Tactic:
Competitive-edge approach"]
    Functional["Layer 2: Functional/Divisional
Strategy: derived from Layer 1 Tactic"]
    FunctionalTactic["Layer 2 Tactic:
Sales / Ops / Engineering approach"]
    Departmental["Layer 3: Departmental
Strategy: derived from Layer 2 Tactic"]
    DepartmentalTactic["Layer 3 Tactic:
Sub-functional approach"]
    Operational["Layer 4: Operational
Strategy: derived from Layer 3 Tactic"]
    OperationalTactic["Layer 4 Tactic:
Assignable ground-level actions"]

    Vision --> VisionTactic
    VisionTactic -->|becomes| Strategic
    Strategic --> StrategicTactic
    StrategicTactic -->|becomes| Functional
    Functional --> FunctionalTactic
    FunctionalTactic -->|becomes| Departmental
    Departmental --> DepartmentalTactic
    DepartmentalTactic -->|becomes| Operational
    Operational --> OperationalTactic
```

### Canonical Layer Definitions

While the precise number of layers is a practitioner judgment call based on organizational size and management depth, the standard Goldratt-derived formulation used in Viable Vision implementations comprises the following layers, each with a distinct scope and time horizon:

| Layer | Typical Content | Time Horizon | Owner |
| --- | --- | --- | --- |
| **Goal / Vision** | The organization's ultimate purpose — ongoing viability, decisive competitive edge | Indefinite / standing | Board / CEO |
| **Strategic** | How the organization will exploit its core constraint or competitive edge system-wide | Multi-year | Executive leadership |
| **System-wide / Value Chain** | How the constraint is to be exploited and how the rest of the system subordinates to it | 1–3 years | Senior operating leadership |
| **Functional / Divisional** | Sales, Operations, Engineering, Finance, Distribution — each independently deriving tactics from the value-chain strategy | Annual to multi-quarter | Functional VPs / Directors |
| **Sub-functional / Departmental** | Further decomposition within a function (e.g., a specific plant, region, or product line within Operations) | Quarterly to monthly | Department managers |
| **Operational / Ground Level** | Concrete, assignable actions with defined owners, resources, and completion criteria | Weekly to daily | Frontline supervisors / individual contributors |

The **Operational layer is where the S&T Tree interfaces with conventional project management** — tasks here are typically specific enough to be tracked with standard project tools (owner, due date, resource assignment), whereas every layer above it remains a logical strategy-tactic statement rather than an executable task.

### What Changes Between Layers, and What Does Not

**What changes**: scope narrows, time horizon shortens, and specificity of the tactic increases at each successive layer. A vision-layer tactic might be stated in a single sentence covering the entire organization; an operational-layer tactic is typically a specific, dated action assigned to a named individual or team.

**What does not change**: the four-part node structure (Strategy, Tactic, Necessary Assumptions, Sufficiency/Parallel Assumptions) and the logical audit standard applied to it. A functional-layer node is held to the same Necessity and Sufficiency logic as a vision-layer node — the layering does not relax the rigor of the tree's internal logic as it descends, even though the content becomes more concrete.

### Preserving Logical Continuity Across Layers

The single greatest risk in the vertical layering structure is **logical drift** — a lower layer's strategy or tactic that is only loosely connected to the layer above it, rather than being a direct, defensible derivation. Two verification disciplines guard against this:

**Backward traceability check**: At any layer, a reviewer should be able to trace a node's Necessary Assumption directly to the tactic one level up, without needing to skip a level or infer an unstated connection. If tracing a node's justification requires reference to a layer two or more levels up, the intervening layer's node is likely under-specified or has been bypassed in practice.

**Forward sufficiency check**: At any layer, the tactic's Sufficiency Assumption should be evaluated strictly against the strategy stated *at that same layer* — not against the ultimate vision. A common practitioner error is justifying a tactic by appeal to the organizational vision directly ("this helps us achieve competitive advantage") rather than to the immediate strategy it is meant to satisfy, which bypasses the layer-by-layer verification the tree is designed to enforce.

$$\text{Valid layering: } \text{SA at layer } N \text{ justifies Tactic}_N \Rightarrow \text{Strategy}_N \text{ only}$$



$$\text{Invalid shortcut: } \text{SA at layer } N \text{ justifies Tactic}_N \Rightarrow \text{Vision (layer 0)} \text{ directly}$$

### Degrees of Freedom by Layer

A defining property of the layering structure is that **degrees of freedom increase as layers descend** — each level is constrained by the strategy handed down to it, but retains full discretion over *how* (the tactic) it satisfies that strategy, including the discretion to select among multiple candidate tactics based on locally available resources, timing, and risk tolerance. This is what distinguishes the S&T Tree from a conventional cascading-KPI or OKR structure, where lower layers are frequently assigned both the objective *and* the specific initiative from above.

[Inference] This discretion-preserving property is frequently cited in TOC literature as the mechanism responsible for the S&T Tree's comparatively high rate of buy-in during rollout, since subordinate layers are not merely executing a directive but are constructing and defending their own tactic — though the degree to which this improves buy-in in practice versus other cascading-goal frameworks is not something formally benchmarked across methodologies in the available literature, and should be treated as a plausible but not rigorously established claim.

### Handling Layer Skipping and Compression

Not every organization requires the full six-layer depth; smaller organizations commonly compress the Strategic and System-wide layers, or the Departmental and Operational layers, into a single node pair where the intervening distinction adds no practical value. [Unverified] TOC theory does not prescribe a minimum or maximum number of layers; the appropriate depth is treated as a function of organizational size and management span rather than a fixed methodological requirement, and published Goldratt materials do not specify a universal layer count.

When layers are compressed, the same Necessity/Sufficiency logic must still apply across the compressed transition — compression should not be used as a justification for skipping the logical audit that would otherwise occur at the omitted layer.

### Cross-Branch Layer Consistency

At any given layer, multiple branches typically exist in parallel (e.g., Sales, Operations, and Engineering all operating at the Functional layer simultaneously). Layer consistency requires that all branches at the same nominal layer operate at comparable scope and time horizon — a Functional-layer node in the Sales branch addressing an annual strategy should not be paired, at the same nominal layer, with an Operations-layer node addressing a single-week operational action. Mismatched scope across parallel branches at the same layer undermines the tree's cross-referencing value during CLR review and buffer/assumption dependency checks between sibling branches (see Parallel Assumptions).

**Key Points**

- Layering is produced entirely by recursive application of a single rule — a tactic at one level becomes the strategy at the next — with no separate mechanism required at the top or bottom of the hierarchy.
- Scope narrows and specificity increases at each descending layer, but the four-part node structure and its logical audit standard remain constant across all layers.
- Degrees of freedom increase downward: each layer retains discretion over its own tactic, distinguishing the S&T Tree from cascading-KPI structures that typically assign both objective and initiative from above.

**Related Topics**

- Necessary, Parallel, and Sufficiency Assumptions as the logic enforced uniformly at every layer
- Category of Legitimate Reservation checks applied during cross-layer traceability review
- Cross-branch dependency mapping among parallel functional layers
- Viable Vision methodology as the standard context for full six-layer S&T Tree deployment
- Layers of Resistance (buy-in) and their relationship to layer-specific tactic discretion