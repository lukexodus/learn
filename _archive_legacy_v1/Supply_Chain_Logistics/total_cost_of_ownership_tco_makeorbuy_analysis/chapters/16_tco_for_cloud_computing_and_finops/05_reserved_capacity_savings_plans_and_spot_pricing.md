## Reserved Capacity, Savings Plans, and Spot Pricing

### Overview

Reserved Capacity, Savings Plans, and Spot Pricing are the three primary discount mechanisms cloud providers offer against on-demand pricing, each trading a different form of flexibility for cost reduction. Effective FinOps practice does not select one mechanism exclusively but blends all three against a workload portfolio segmented by predictability and fault tolerance.

### Reserved Capacity

**Key Points**

- A customer commits to purchasing a specific quantity of a specific resource type (e.g., a particular instance family, size, and region) for a fixed term, typically 1 or 3 years
- In exchange for the commitment, the provider offers a discounted rate versus on-demand pricing, commonly in the 30–60% range depending on term length and payment structure
- Payment structures typically include **All Upfront**, **Partial Upfront**, and **No Upfront** options — greater upfront payment generally yields a deeper discount, reflecting the time value of prepaid capital to the provider
- Reserved capacity is typically **billing-only** (an accounting discount applied to matching usage) rather than a physical capacity reservation, though some providers offer capacity-reservation variants that also guarantee physical availability
- Reservations are narrowly scoped to instance family/size/region by default, though some providers offer **instance size flexibility** or **regional scope** options that broaden applicability across a family

**Example**

A workload with a stable baseline of 50 instances running continuously for 3 years is a strong candidate: the commitment discount applies to guaranteed, predictable usage with minimal risk of the reservation going unused.

### Savings Plans (Flexible Commitment)

**Key Points**

- Rather than committing to a specific instance type, a Savings Plan (or equivalent flexible-commitment mechanism) commits to a **dollar-amount-per-hour spend** over a term (1 or 3 years)
- The discount automatically applies to any usage within the covered service category (e.g., any compute instance family, size, or region under a compute Savings Plan), up to the committed spend level
- This trades a small amount of discount depth (often comparable to or slightly less than the most specific Reserved Instance discount) for substantially greater flexibility as architecture or instance mix evolves
- Usage above the committed hourly spend is billed at standard on-demand rates, while usage below it results in the customer paying for committed-but-unused capacity

Discount depth ordering, from least to most flexible, typically follows this pattern (specific instance-family Reserved Instances offering the deepest discount for the least flexibility, broad Savings Plans offering slightly less discount for substantially more flexibility):

```mermaid
graph LR
    A["Specific Reserved Instance (svg_diagram)"] -->|Discount depth: highest| B["Instance-Flexible Reserved Instance"]
    B -->|Discount depth: high, more flexible| C["Compute Savings Plan"]
    C -->|Discount depth: moderate, most flexible| D["On-Demand"]
```

### Spot / Preemptible Pricing

**Key Points**

- Spot (or preemptible) pricing offers access to a provider's unused capacity at a steep discount versus on-demand, commonly 60–90% lower
- Pricing is market-based and can fluctuate with supply/demand for the underlying capacity pool, though many providers now offer relatively stable Spot pricing with defined maximum rates
- The defining trade-off is **interruption risk**: the provider can reclaim Spot capacity with short notice (commonly on the order of one to two minutes) when it needs the capacity for on-demand or reserved customers
- Suitable only for **fault-tolerant, stateless, or checkpoint-able workloads**: batch processing, CI/CD build agents, rendering, distributed data processing (e.g., map-reduce style jobs), and horizontally-scaled stateless services with automated recovery
- Unsuitable for stateful production databases, single-instance critical services, or any workload without graceful interruption handling

**Example**

A distributed video-encoding batch job split across many independent, checkpointed tasks is a strong Spot candidate: individual task interruption simply requires task retry with minimal overall job delay, while the aggregate cost saving across the full batch is substantial.

### Comparative Summary

| Attribute | Reserved Capacity | Savings Plans | Spot Pricing |
| --- | --- | --- | --- |
| Discount vs on-demand | ~30–60% | ~20–60% | ~60–90% |
| Commitment term | 1–3 years | 1–3 years | None |
| Flexibility | Low (specific resource) | Moderate–High (spend-based) | High (no commitment) |
| Interruption risk | None | None | High |
| Unused-commitment risk | Yes (specific match required) | Yes (spend-based, broader match) | N/A |
| Best fit | Stable, predictable baseline | Predictable spend, variable mix | Fault-tolerant, interruptible workloads |

### Blended Portfolio Cost Modeling

**Key Points**

A mature FinOps cost model segments total workload capacity into tiers matched to each mechanism, minimizing blended unit cost while managing commitment risk:

$$Cost_{Total} = U_{stable} \cdot P_{reserved} + U_{variable} \cdot P_{savingsplan} + U_{batch} \cdot P_{spot} + U_{residual} \cdot P_{ondemand}$$

Where:

- $U_{stable}$ is usage covered by narrowly-scoped Reserved Capacity for the most predictable, unchanging baseline
- $U_{variable}$ is usage covered by flexible Savings Plans for spend that is predictable in aggregate but variable in specific resource mix
- $U_{batch}$ is fault-tolerant usage placed on Spot capacity
- $U_{residual}$ is remaining unpredictable or newly-provisioned usage left on-demand until its pattern is understood well enough to commit

The optimization goal is typically to **maximize commitment coverage of the true sustained floor** without over-committing beyond it, since over-commitment converts a discount mechanism into wasted spend on unused capacity.

### Commitment Utilization and Waste Tracking

**Key Points**

- **Coverage rate**: the percentage of eligible usage actually covered by a commitment (Reserved Capacity or Savings Plan); low coverage indicates missed discount opportunity
- **Utilization rate**: the percentage of purchased commitment capacity actually consumed; low utilization indicates wasted spend on unused commitment
- Both metrics should be tracked continuously, since workload drift (architecture changes, decommissioned services, migration to different instance families) can erode either metric over time even after an initially well-sized commitment

$$UtilizationRate = \frac{ActualUsageMatchedToCommitment}{TotalCommittedCapacity}$$



$$CoverageRate = \frac{UsageCoveredByCommitment}{TotalEligibleUsage}$$

### Spot Interruption Handling Patterns

**Key Points**

1. **Diversification across instance types/pools**: spreading Spot capacity requests across multiple instance types and availability zones reduces the probability of simultaneous interruption across the entire workload
2. **Checkpointing**: periodically persisting job state so interrupted work can resume rather than restart from zero
3. **Graceful shutdown handling**: capturing provider interruption notices and using the notice window to drain connections, flush state, or trigger replacement instance provisioning
4. **Mixed-instance auto-scaling groups**: combining On-Demand, Reserved, and Spot capacity within a single scaling group, with policies that prioritize Spot while falling back to On-Demand when Spot capacity is unavailable

```mermaid
sequenceDiagram
    participant Provider
    participant Workload
    Provider->>Workload: Interruption notice (short window)
    Workload->>Workload: Checkpoint state
    Workload->>Workload: Drain connections / graceful shutdown
    Provider->>Workload: Reclaim capacity
    Workload->>Provider: Request replacement (Spot or fallback On-Demand)
```

### Common Pitfalls

**Key Points**

- Purchasing narrowly-scoped Reserved Instances for workloads whose instance family or region is likely to change within the commitment term, resulting in stranded, unused commitment
- Running stateful production workloads on Spot without checkpointing or graceful interruption handling, risking data loss or service disruption
- Failing to track utilization and coverage rates on an ongoing basis, allowing commitment waste to accumulate silently
- Treating Savings Plans and Reserved Instances as mutually exclusive rather than layering the most specific, highest-discount commitment against the most stable portion of usage and flexible commitments against the rest
- Sizing commitments to peak usage rather than sustained baseline usage, which produces excess unused capacity during normal operation

### Conclusion

Reserved Capacity, Savings Plans, and Spot Pricing form a spectrum from highly specific/high-discount/low-flexibility to fully flexible/lower-discount/no-commitment, with Spot occupying a separate axis of deep discount traded against interruption risk rather than commitment length. Effective cost optimization layers these mechanisms against a workload portfolio segmented by predictability and fault tolerance, with continuous utilization and coverage tracking to prevent commitment waste as workloads evolve.

**Related Topics**

- Cloud Pricing Models
- Rightsizing and Autoscaling Cost Optimization
- On-Premises vs Cloud TCO Comparison
- Cloud Cost Anomaly Detection and Alerting
- FinOps Governance and Chargeback Models
- Fault-Tolerant Architecture Design Patterns