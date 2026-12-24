## Latency-Sensitive Workload Placement

### Overview

Latency-sensitive workload placement is the systematic process of deciding where a given computational task should execute — device, edge, fog, or cloud — based on its tolerance for delay, rather than defaulting to a single tier for all processing. While related concepts appear across networking determinism and hybrid architecture topics, this discipline focuses specifically on the decision methodology: quantifying a workload's actual latency requirement, mapping it against each tier's achievable latency profile, and accounting for the compounding effects of network path, processing time, and failure modes.

### Quantifying Latency Sensitivity

**Key Points**

- Before placement can be decided, a workload's **latency budget** must be defined precisely — not as a vague "needs to be fast" requirement, but as a maximum tolerable end-to-end delay tied to a concrete consequence of exceeding it (e.g., "a control command later than 5 ms causes servo following error beyond tolerance").
- Latency requirements should be classified by consequence of violation, not just numeric preference:
  - **Hard real-time**: Missing the deadline causes system failure, safety incident, or product defect (e.g., motion control synchronization).
  - **Soft real-time**: Missing the deadline degrades quality/performance but doesn't cause failure (e.g., a slightly stale dashboard value).
  - **Best-effort**: No meaningful deadline; eventual delivery is sufficient (e.g., historical trend data for a monthly report).
- This classification, not the workload's general "importance," is what should drive placement — a business-critical but best-effort reporting workload (e.g., monthly compliance reporting for an LGU) belongs in the cloud despite its importance, while a technically minor but hard-real-time safety interlock belongs at the device/edge tier regardless of its computational simplicity.

### Latency Profile by Placement Tier

| Tier | Typical Achievable Latency | Primary Latency Sources |
| --- | --- | --- |
| **Device-level** | Microseconds to low milliseconds | Local processing time only; no network hop |
| **Edge gateway** | Low to moderate milliseconds | One local network hop, gateway processing time |
| **Fog/site server** | Moderate milliseconds to low tens of ms | Multiple local hops, site network queuing, server processing |
| **Regional cloud (same continent)** | Tens to ~100 ms round-trip | WAN propagation delay, internet routing, cloud ingress processing |
| **Distant cloud region** | 100+ ms round-trip | Long-haul propagation delay, potentially multiple network hops |

[Inference] These figures represent general, order-of-magnitude expectations for typical industrial network and internet paths; actual measured latency for any specific deployment depends on physical distance, network provider routing, congestion, and infrastructure quality, and should be empirically measured rather than assumed from this table alone.

### The Placement Decision Process

```mermaid
graph TD
    A[Define workload latency budget and consequence class] --> B{Hard real-time?}
    B -->|Yes| C[Place at device or edge tier]
    B -->|No| D{Soft real-time?}
    D -->|Yes| E{Achievable with fog-tier latency?}
    E -->|Yes| F[Place at fog tier]
    E -->|No| G[Place at edge tier]
    D -->|No, best-effort| H[Place at cloud tier]
    C --> I[Validate against worst-case network path, not average]
    F --> I
    G --> I
    H --> I
```

### Compounding Latency Across a Processing Pipeline

**Key Points**

- Many industrial workflows are not single-hop but multi-stage pipelines (sensor → edge preprocessing → fog aggregation → cloud analytics → decision → actuator), and the placement decision for *each stage* must account for the cumulative latency of the full chain if any downstream stage feeds back into a time-sensitive action.
- A common design error is optimizing the latency of an individual stage in isolation while ignoring that the overall pipeline's usable latency is the **sum** of every stage's contribution — a cloud-hosted analytics stage might individually respond in 50 ms, but if it feeds a control decision that must complete within a 20 ms budget, its placement is simply infeasible regardless of the cloud service's own performance.
- For pipelines where only the *final decision* is latency-critical but *intermediate analysis* is not, splitting the pipeline — lightweight, fast local logic for the time-critical decision, with richer but slower cloud/fog analysis feeding future model updates rather than the immediate decision — is often the correct pattern (mirroring the "train in the cloud, infer at the edge" split from edge computing).

**Example: Pipeline Splitting for a Quality Control Line**

```mermaid
graph LR
    Cam[Vision Camera] --> EdgeInfer[Edge: Fast local defect classification]
    EdgeInfer -->|Immediate reject/accept, under 50ms| Actuator[Line Actuator]
    EdgeInfer -->|Raw images, async| Cloud[Cloud: Deep analysis, model retraining]
    Cloud -->|Updated model, periodic| EdgeInfer
```

### Failure Mode Considerations in Placement

**Key Points**

- Placement decisions must account not only for steady-state latency but for **what happens when the chosen tier becomes unreachable** — a workload placed in the cloud for convenience, but whose unavailability during a network outage causes unsafe or costly consequences, may need to be re-evaluated for edge placement even if cloud latency is normally acceptable.
- This connects directly to the store-and-forward and "autonomous site" principles from fog and hybrid architecture design: latency-sensitive placement decisions should specify not just target latency under normal conditions, but acceptable degraded behavior during connectivity loss (e.g., "fail-safe to last-known-good local setpoint" versus "halt production until reconnected").
- For hard real-time workloads, the placement decision should assume **worst-case**, not average or typical, network conditions — a control loop that works reliably at typical fog-tier latency but occasionally experiences a queuing spike exceeding its budget is not correctly placed, even if such spikes are statistically rare, because the consequence class (hard real-time) implies zero tolerance for deadline violation.

### Placement Anti-Patterns

| Anti-Pattern | Why It Fails |
| --- | --- |
| Placing a hard real-time control workload in the cloud "because compute is cheaper there" | Ignores that WAN latency alone typically exceeds hard real-time budgets regardless of compute cost |
| Placing a best-effort reporting workload at the edge "to be safe" | Wastes constrained edge compute/storage capacity on a workload with no latency requirement justifying local placement |
| Optimizing individual pipeline stage latency without evaluating cumulative pipeline latency | Produces a system that appears well-architected stage-by-stage but fails to meet the actual end-to-end deadline |
| Assuming average-case network latency is sufficient for hard real-time placement validation | Misses the jitter/worst-case behavior that determines actual control-loop stability, as established under network determinism requirements |
| Treating placement as a one-time decision rather than revisiting as workload requirements or network conditions change | A workload's latency requirement or the achievable network path can change (e.g., after a network redesign or added technical debt from workload growth), invalidating an earlier valid placement decision |

### Placement Considerations Specific to Digital Twin Workloads

- A Digital Twin system typically contains a mix of latency classes within a single logical system, making it a useful case study for placement discipline: real-time state synchronization (soft real-time, fog/edge-appropriate), predictive maintenance inference (soft real-time, edge or fog depending on model complexity), and what-if simulation or historical trend analysis (best-effort, cloud-appropriate).
- Rather than placing "the Digital Twin" monolithically at one tier, mature architectures decompose it by function and place each function according to its own latency budget — consistent with the layered edge/fog/cloud twin architecture already established, where the placement decision framework above provides the underlying rationale for *why* that layering exists rather than being an arbitrary architectural convention.

### Related Topics

- Network determinism and jitter budgeting for control-loop latency validation
- Edge/fog/cloud compute hierarchy and tier-specific processing responsibilities
- Store-and-forward and autonomous-site design for connectivity-loss resilience
- Pipeline decomposition patterns for mixed-latency-class workflows
- Worst-case vs. average-case network performance validation methodology