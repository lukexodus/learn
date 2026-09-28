## Capacity Planning and Capacity Commitment Through Tiers

### Definition

Capacity planning is the process of determining the production, labor, equipment, and logistics capacity required to meet a given demand or supply plan, and comparing that requirement against available capacity to identify surpluses or constraints. Capacity commitment refers to the formal or informal agreements by which a supplier or tier in a supply network reserves a specific quantity of that capacity for a particular customer or product, providing assurance that capacity will be available when needed rather than competed for on a first-come basis.

Extending capacity planning through tiers means propagating capacity requirements and constraint visibility across organizational boundaries — from a manufacturer's Master Production Schedule through Tier 1, Tier 2, and further upstream suppliers — rather than confining capacity analysis to a single enterprise's own resources. A concise refresher: this directly addresses a key limitation of standard Material Requirements Planning, which by default assumes infinite upstream capacity unless explicitly extended with capacity constraint data.

### Levels of Capacity Planning

Capacity planning is typically structured across multiple planning horizons and levels of granularity, each serving a distinct decision-making purpose:

| Level | Horizon | Granularity | Typical Decision |
| --- | --- | --- | --- |
| **Resource Requirements Planning (RRP)** | Long-term (1–3+ years) | Aggregate/product family | Facility investment, major capacity expansion |
| **Rough-Cut Capacity Planning (RCCP)** | Medium-term (months) | Key/bottleneck resources against the Master Production Schedule | Validating MPS feasibility before detailed planning |
| **Capacity Requirements Planning (CRP)** | Short-term (weeks) | Detailed, work-center level against MRP-generated planned orders | Detailed scheduling and shop-floor load balancing |
| **Finite Scheduling** | Very short-term (days) | Individual operation/machine sequencing | Real-time execution sequencing |

```mermaid
flowchart TB
    RRP[Resource Requirements Planning - Long-Term Aggregate] --> RCCP[Rough-Cut Capacity Planning - Validates MPS]
    RCCP --> CRP[Capacity Requirements Planning - Validates MRP Planned Orders]
    CRP --> FS[Finite Scheduling - Detailed Execution Sequencing]
```

### The Capacity-Constrained Planning Gap

Standard Material Requirements Planning logic, as established in cross-tier MRP, performs a net requirements calculation and lead-time offset without inherently checking whether the required capacity is actually available — an infinite capacity assumption that becomes increasingly risky as the calculation cascades across multiple external supplier tiers with their own independent capacity limitations.

```mermaid
flowchart LR
    MRPOutput[MRP Planned Order Output] --> CapCheck{Capacity Check Performed?}
    CapCheck -->|No: Standard MRP| InfiniteRisk[Risk: Infeasible Plan Undetected]
    CapCheck -->|Yes: CRP/APS| FiniteCheck[Feasibility Validated Against Actual Capacity]
    FiniteCheck --> Feasible{Sufficient Capacity?}
    Feasible -->|Yes| Confirmed[Plan Confirmed]
    Feasible -->|No| Rebalance[Rebalance: Alternate Resource, Overtime, or Schedule Shift]
```

### Capacity Requirements Calculation

At the detailed (CRP) level, capacity requirement at a given work center or resource is calculated by summing the processing time for all planned and open orders routed through that resource within a given time bucket:

$$CR_{r,t} = \sum_{i=1}^{n} \left( Q_{i,t} \times PT_{i,r} \right)$$

Where $CR_{r,t}$ is the capacity required at resource $r$ in period $t$, $Q_{i,t}$ is the planned quantity of item $i$ scheduled in period $t$, and $PT_{i,r}$ is the processing time per unit of item $i$ at resource $r$ (including setup time where relevant). This required capacity is then compared against available capacity:

$$\text{Capacity Utilization} = \frac{CR_{r,t}}{AC_{r,t}} \times 100\%$$

Where $AC_{r,t}$ is available capacity at resource $r$ in period $t$ (accounting for planned downtime, efficiency, and utilization factors). This standard load-versus-capacity comparison is a well-established technique in production and operations management.

### Cross-Tier Capacity Visibility Architecture

```mermaid
flowchart TB
    subgraph OEM[OEM / Manufacturer (svg_diagram)]
        OEMDemand[Demand / MPS]
        OEMCapCheck[Internal Capacity Check]
    end

    subgraph Tier1[Tier 1 Supplier]
        T1CapData[Tier 1 Available Capacity Data]
        T1CapCheck[Tier 1 Capacity Requirements Planning]
    end

    subgraph Tier2[Tier 2 Supplier]
        T2CapData[Tier 2 Available Capacity Data]
        T2CapCheck[Tier 2 Capacity Requirements Planning]
    end

    OEMDemand --> OEMCapCheck
    OEMCapCheck -->|Requirement Passed Upstream| T1CapCheck
    T1CapData --> T1CapCheck
    T1CapCheck -->|Feasibility Feedback| OEMCapCheck
    T1CapCheck -->|Requirement Passed Upstream| T2CapCheck
    T2CapData --> T2CapCheck
    T2CapCheck -->|Feasibility Feedback| T1CapCheck
```

The critical architectural feature distinguishing genuine cross-tier capacity planning from single-enterprise capacity planning is the bidirectional feedback loop: capacity constraint information must flow back downstream (from Tier 2 to Tier 1 to OEM) in addition to requirements flowing upstream, enabling the requesting tier to adjust its plan proactively rather than discovering an infeasibility only at the scheduled delivery date.

### Capacity Commitment Mechanisms

| Mechanism | Description | Typical Use Case |
| --- | --- | --- |
| **Capacity Reservation Agreements** | Formal contract reserving a defined percentage or volume of a supplier's capacity for a specific buyer over a period | High-value, capacity-constrained components (e.g., semiconductors) |
| **Take-or-Pay Contracts** | Buyer commits to purchase a minimum volume (or pay a penalty if not purchased) in exchange for guaranteed capacity access | Commodity or capital-intensive production (chemicals, energy) |
| **Capacity-Linked Scheduling Agreements** | Extends the frozen/trade-off/forecast zone structure to include explicit capacity reservation within each zone, not just quantity commitment | Automotive and industrial component sourcing |
| **Advance Capacity Booking** | Buyer books specific production time slots or equipment availability in advance of firm order placement | Contract manufacturing, semiconductor foundry allocation |

[Inference] The specific commercial terms and penalty structures associated with these mechanisms vary substantially by industry and negotiating leverage; the general categories described are commonly referenced in supply chain and procurement practice, though terminology is not fully standardized across sources.

### Multi-Tier Capacity Constraint Propagation Example

```mermaid
sequenceDiagram
    participant OEM as OEM Planning
    participant T1 as Tier 1 Supplier
    participant T2 as Tier 2 Supplier

    OEM->>T1: Transmit demand requirement (EDI 830)
    T1->>T1: Run Capacity Requirements Planning
    T1->>T2: Transmit derived material requirement
    T2->>T2: Run Capacity Requirements Planning
    T2-->>T1: Capacity constraint identified - insufficient for requested date
    T1->>T1: Evaluate alternate sourcing / schedule options
    T1-->>OEM: Communicate revised feasible delivery date
    OEM->>OEM: Adjust Master Production Schedule or seek alternate Tier 1 source
```

### Advanced Planning Systems (APS) Role in Multi-Tier Capacity Planning

Advanced Planning Systems extend standard MRP/CRP logic with finite capacity scheduling and optimization algorithms capable of simultaneously balancing multiple constrained resources across a network, rather than checking capacity as a separate, sequential validation step after an unconstrained MRP run.

- **Finite capacity scheduling**: Directly incorporates capacity limits into the order sequencing algorithm, producing a feasible schedule rather than flagging infeasibility after the fact.
- **Constraint-based optimization**: Applies mathematical optimization (linear programming, heuristics, or metaheuristics) to allocate constrained capacity across competing demands according to defined business priorities (e.g., customer priority, margin, service-level commitments).
- **Multi-tier network modeling**: More sophisticated APS implementations can model capacity constraints not just internally but at key upstream supplier nodes, provided the supplier's capacity data is made available to the system. [Inference] The degree to which a given APS deployment genuinely incorporates real, current external supplier capacity data — versus static or manually-updated assumptions — varies significantly by implementation maturity and the willingness of upstream tiers to share live capacity information.

### Capacity Risk and Buffer Strategies

- **Capacity buffers**: Deliberately reserving a margin of unutilized capacity (rather than planning to 100% utilization) to absorb demand variability without requiring immediate expediting or overtime.
- **Dual/multi-sourcing**: Qualifying more than one supplier for a critical component specifically to provide capacity flexibility and mitigate single-source capacity constraint risk.
- **Capacity pooling across product lines**: Where feasible, designing products to share common components/processes so that capacity reserved for one product line can flex to cover demand shifts in another.
- **Early warning thresholds**: Setting utilization thresholds (e.g., 85% sustained utilization) that trigger proactive capacity expansion or alternate sourcing discussions before a hard constraint is reached. [Inference] Specific threshold percentages are organization- and industry-specific rather than standardized.

### Example: Multi-Tier Capacity Commitment in Semiconductor-Dependent Electronics Manufacturing

**Scenario**: An electronics OEM depends on a specialized microcontroller sourced from a Tier 1 module supplier, which itself sources the underlying semiconductor die from a Tier 2 foundry with globally constrained capacity.

1. **Capacity commitment negotiation**: The OEM negotiates a capacity reservation agreement directly with the Tier 2 foundry (a practice increasingly common in constrained semiconductor markets, sometimes bypassing the intermediate Tier 1 for capacity commitment purposes even though material still flows through Tier 1 for module assembly).
2. **Rough-Cut Capacity Planning**: During its own S&OP Supply Review, the OEM validates its Master Production Schedule against the reserved foundry capacity using RCCP-level analysis before detailed MRP execution.
3. **Capacity Requirements Planning cascade**: As the MPS is exploded through MRP, the Tier 1 module supplier runs its own CRP to confirm assembly capacity aligns with the semiconductor supply now assured by the OEM's direct foundry reservation.
4. **Constraint feedback loop**: A subsequent demand increase from the OEM exceeds the reserved foundry capacity; the Tier 2 foundry's capacity check flags the shortfall and communicates a revised feasible volume back through Tier 1 to the OEM before firm orders are committed, rather than after a missed delivery.
5. **Rebalancing**: The OEM adjusts its production schedule for the affected product line and evaluates a secondary qualified semiconductor source to cover the capacity gap, informed by the early constraint visibility.

[Unverified] The specific effectiveness of direct OEM-to-Tier-2 capacity agreements (bypassing or supplementing Tier 1 negotiation) depends heavily on industry structure, relative negotiating power, and contractual complexity; this pattern has been reported in constrained semiconductor markets but is not universal practice across all multi-tier sourcing relationships.

### Governance Considerations

- **Capacity data confidentiality**: Suppliers are often reluctant to share detailed capacity utilization data, since it reveals information about their other customer relationships and competitive position — a barrier closely related to the general competitive sensitivity concerns relevant to cross-tier information sharing.
- **Contractual capacity commitment enforceability**: Capacity reservation and take-or-pay agreements require clear legal definition of what "reserved capacity" means operationally (e.g., is it a guaranteed maximum, a priority allocation, or a soft commitment), since ambiguity here undermines the intended risk mitigation.
- **Fair allocation policy during shortages**: When committed capacity across multiple customers exceeds actual available capacity (a bottleneck within the supplier's own operations), a defined allocation policy is needed to determine priority — a scenario closely related to the rationing and shortage gaming root cause of the bullwhip effect if not managed transparently.

**Related Topics**

- Material Requirements Planning Across Tiers
- Supplier Scheduling Agreements and Frozen Zones
- Advanced Planning Systems (APS) and finite capacity scheduling
- Sales and Operations Planning Across the Extended Chain
- Bullwhip Effect Causes, Measurement, and Mitigation
- Dual and multi-sourcing risk mitigation strategies
- Rough-Cut Capacity Planning (RCCP) methodology