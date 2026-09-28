## Theory of Constraints and Throughput Accounting

### Overview

Throughput Accounting is an alternative costing philosophy built on the Theory of Constraints, offering a deliberately contrasting perspective to the absorption, ABC, and activity-based methods covered earlier in this chapter (Items "Absorption vs Variable Costing" through "Cost Volume Profit Analysis"). Where those methods focus on accurately allocating and attributing cost, Throughput Accounting argues that most allocation effort is a distraction from the single most decision-relevant question: how fast can the organization generate value through its most constrained resource. This closing item in the cost-accounting chapter presents Throughput Accounting as both a genuine analytical tool and a critique of over-reliance on the allocation-heavy methods covered previously.

### Theory of Constraints: Core Concept

**Theory of Constraints (TOC)**: A management philosophy holding that any system's performance is limited by a small number of constraints (bottlenecks), and that systematically identifying and managing these constraints — rather than optimizing every part of the system uniformly — produces the greatest performance improvement.

**The Five Focusing Steps of TOC**:

1. **Identify** the system's constraint (the resource or process step limiting overall throughput)
2. **Exploit** the constraint (maximize its output without additional capital investment)
3. **Subordinate** everything else to the constraint (align all other processes to support the constraint's maximum output, even if this means other resources sit idle)
4. **Elevate** the constraint (invest capital to increase the constraint's capacity, if steps 2-3 are insufficient)
5. **Repeat** the process, since removing one constraint typically reveals a new constraint elsewhere in the system

### Throughput Accounting: Core Definitions

**Throughput Accounting**: A management accounting approach derived from TOC that measures organizational performance based on three key metrics, deliberately avoiding the cost-allocation apparatus (cost pools, allocation bases, ABC) covered throughout this chapter.

**Throughput (T)**: The rate at which the system generates value (typically revenue minus totally variable cost, such as raw materials) through sales, without allocating any fixed or overhead cost to individual units.

$$T = \text{Revenue (or Value Generated)} - \text{Totally Variable Cost}$$

**Investment/Inventory (I)**: The total capital tied up in the system — inventory, equipment, and other assets — that could otherwise be deployed elsewhere.

**Operating Expense (OE)**: All costs incurred to convert Investment into Throughput, treated as a single lump-sum period cost rather than allocated per unit — directly analogous to the period-expense treatment of fixed overhead under variable costing (Item "Absorption vs Variable Costing").

### Throughput Accounting's Explicit Rejection of Cost Allocation

Throughput Accounting takes a deliberately opposite position from ABC and absorption costing on a specific question: **should overhead be allocated to individual units/cost objects at all?**

|  | Absorption/ABC Approach | Throughput Accounting Approach |
| --- | --- | --- |
| Fixed/overhead cost treatment | Allocated to units via a cost driver | Never allocated to units; treated as a single period expense (OE) |
| Underlying belief | Accurate per-unit cost improves decision quality | Per-unit cost allocation obscures the true decision-relevant constraint and can lead to locally-optimal but globally-harmful decisions |
| Decision focus | Cost per unit of output | Throughput per unit of the constrained resource |

**Throughput Accounting's central critique of allocation-heavy costing**: A cost object that appears expensive under an ABC or absorption allocation might actually be highly profitable if it makes efficient use of the system's true constraint, while a cost object that appears cheap might be quietly consuming excessive constraint capacity — allocated per-unit cost figures do not reveal this because they treat all capacity as equally scarce, when in fact only the constraint's capacity is actually scarce.

### The Key Throughput Accounting Decision Metric

Rather than ranking options by allocated cost per unit, Throughput Accounting ranks options by **throughput per unit of the constraining resource**:

$$\text{Throughput per Constraint Unit} = \frac{T}{\text{Constraint Resource Consumed per Unit}}$$

This directly parallels — and, in Throughput Accounting's view, corrects — the driver-based allocation logic from Item "Cost Drivers and Cost Objects," by insisting that only the *actual bottleneck resource* should be treated as the basis for prioritization, rather than any other convenient allocation base.

### Relevance to Technology TCO and Make-or-Buy Decisions

#### 1. Identifying the True Constraint Before Costing a Decision

Before applying any of the cost-accounting methods covered earlier in this chapter, TOC suggests first asking: what is actually the constrained resource in this decision context? For a technology organization, this might be a specific senior engineering skill set, a shared testing/QA capacity, or a specific integration bottleneck — not necessarily the resource that traditional overhead allocation would emphasize.

#### 2. Make-or-Buy Through a Constraint Lens

A make-or-buy decision reframed through TOC asks: does building this capability in-house consume the organization's constrained resource (e.g., scarce senior engineering time), or does buying it free up that constrained resource for higher-throughput uses elsewhere? This connects directly to the opportunity-cost framework from Item "Opportunity Costs" — TOC essentially argues that opportunity cost should be measured specifically against the constraint, not against resources generally.

#### 3. Caution Against Over-Applying Allocation Methods

Throughput Accounting's critique serves as a useful counterbalance to the allocation-heavy methods presented earlier in this chapter (ABC, TDABC, absorption costing): while those methods improve cost-attribution accuracy, TOC reminds practitioners that accurate allocation is not the same as decision-relevant analysis, and that a technically precise ABC-derived cost figure can still lead to a poor decision if it does not account for constraint capacity.

### Illustrative Diagram: TOC Five Focusing Steps Applied to a Technology Bottleneck (svg_diagram)

```mermaid
flowchart TD
    A[Identify the System Constraint: e.g., scarce senior engineering review capacity] --> B[Exploit: maximize output of that resource without new investment]
    B --> C[Subordinate: align other processes, even if it means other resources sit idle, to support the constraint]
    C --> D{Constraint fully exploited but still limiting throughput?}
    D -->|Yes| E[Elevate: invest capital to increase constraint capacity, e.g., hire additional senior staff]
    D -->|No, other resource is now limiting| F[New constraint identified elsewhere in the system]
    E --> G[Repeat: re-identify the new constraint]
    F --> G
```

### A Balanced View: When Throughput Accounting Complements vs. Conflicts with Prior Methods

Throughput Accounting is best understood as a complementary lens rather than a wholesale replacement for the cost-accounting methods covered earlier in this chapter:

- **Complementary use**: Use Throughput Accounting to identify and prioritize around the true system constraint *before* applying detailed TCO or ABC costing to compare specific make-or-buy alternatives, ensuring the detailed costing effort is directed at the decision that actually matters most
- **Conflicting use**: Relying solely on allocated per-unit cost (from ABC or absorption costing) to make resource-prioritization decisions without first identifying the system's actual constraint risks optimizing a non-bottleneck resource while the true bottleneck remains unaddressed

**Example**

A software organization is deciding whether to build a new reporting module in-house or purchase a third-party reporting tool. Standard ABC-based costing shows the in-house option as marginally cheaper per feature-point delivered. However, TOC analysis reveals that the organization's true constraint is senior backend engineering review capacity — every in-house feature, regardless of size, must pass through a small team of senior reviewers who are already at full capacity and are the actual bottleneck limiting how fast *any* feature reaches production.

Viewed through Throughput Accounting, the in-house reporting module — despite its favorable ABC-allocated cost — consumes scarce senior review capacity that could instead be applied to higher-throughput features elsewhere in the backlog. Purchasing the third-party tool, even at a higher absolute cost under traditional costing, frees the constrained review capacity for other work, potentially generating substantially more organizational throughput overall. [Inference] This illustrates TOC's core argument: the technically "cheaper" option under conventional allocation-based costing is not necessarily the throughput-maximizing option once the true system constraint is properly identified.

**Key Points**

- Theory of Constraints holds that system performance is limited by a small number of bottlenecks, and that identifying and managing these constraints yields greater improvement than uniformly optimizing every resource
- Throughput Accounting measures Throughput, Investment, and Operating Expense without allocating overhead to individual units, deliberately rejecting the allocation apparatus used by ABC and absorption costing
- Decisions should be prioritized by throughput per unit of the constrained resource, not by allocated cost per unit, since only the constraint's capacity is genuinely scarce
- Throughput Accounting is most valuable as a complementary lens applied before detailed TCO costing, ensuring analytical effort is directed at the decision that actually affects the organization's true bottleneck

**Related Topics**

- Opportunity Costs
- Cost Drivers and Cost Objects
- Absorption vs Variable Costing
- Activity Based Costing
- Resource Capacity Planning in Make-or-Buy Decisions
- Bottleneck Identification and Capacity Constraint Analysis