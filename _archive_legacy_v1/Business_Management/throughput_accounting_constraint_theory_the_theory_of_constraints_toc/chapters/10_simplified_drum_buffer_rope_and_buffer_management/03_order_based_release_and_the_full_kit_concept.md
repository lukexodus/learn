## Order Based Release and the Full Kit Concept

### Definition and Role Within S-DBR

Order Based Release is the Rope mechanism used in Simplified Drum-Buffer-Rope: rather than releasing material into the system according to a detailed schedule tied to a physical constraint (as in classic DBR), each order's release date is calculated as a fixed offset before its due date, sized by the order/throughput buffer. The **Full Kit Concept** is the operational precondition attached to this release mechanism: an order is not released into production unless every input it requires — materials, components, drawings, tooling, approvals, and information — is fully available and staged at the moment of release. Together, these two mechanisms replace classic DBR's constraint-schedule-driven release with a simpler, due-date-driven release that is protected from the single most common cause of buffer erosion: starting work that cannot actually proceed to completion without interruption.

### Order Based Release Mechanics

The release timing formula, consistent with the market-as-drum and general S-DBR logic:

$$T_{release} = T_{due} - T_{buffer}$$

where $T_{buffer}$ is the order/throughput buffer — the total protective time allocated to absorb variability between release and due date, typically set as a function of the order's total process lead time (a common starting heuristic is 50% of the sum of processing and queue times along the routing, subject to local calibration).

Unlike classic DBR's Rope, which requires knowing the constraint's detailed schedule to compute release timing, Order Based Release requires only two inputs per order: the due date and the buffer size. This is what gives S-DBR its reduced planning overhead relative to classic DBR.

**Example**

An order with a due date of Week 10 and a calculated order buffer of 3 weeks:

$$T_{release} = \text{Week 10} - 3 = \text{Week 7}$$

The order should not be released to the shop floor before Week 7, regardless of whether capacity is sitting idle earlier — releasing early does not improve due-date performance and instead increases WIP, extends effective lead times system-wide, and dilutes the priority signal that buffer status is meant to provide.

### Why Releasing Early Is Harmful, Not Merely Unnecessary

A common intuitive error is to release orders as soon as material is available, reasoning that "earlier can only help." Under Constraint Theory this is incorrect for two compounding reasons:

1. **WIP inflation without Throughput gain** — releasing before the calculated release date increases work-in-process inventory without increasing the rate at which finished orders ship, since the system's actual completion rate is governed by the constraint or by due-date pacing, not by how much material is in the system.
2. **Buffer signal dilution** — buffer status (green/yellow/red) is only a meaningful priority signal when release timing is disciplined; if some orders are released early "just in case," the resulting congestion obscures which orders are genuinely at risk, degrading the entire buffer management system's ability to direct expediting attention correctly.

### The Full Kit Concept: Definition

An order is considered "full-kitted" only when 100% of what is required to complete it without interruption is confirmed present at the release point, including:

- All raw materials and purchased components at correct quantity and specification
- All required tooling, fixtures, and jigs
- Complete and approved engineering drawings/specifications
- Any required customer approvals, deposits, or regulatory sign-offs
- Subassemblies or kitted components from other internal work centers

If any single item is missing, the order is held at the release gate rather than released partially, even if 95% of the kit is ready.

### Why Partial Release Is Prohibited

Releasing an order missing even one component appears to make progress, but typically produces a worse outcome than holding it:

- The partially processed order occupies WIP space and consumes some resource capacity (cutting, prepping) without being completable, effectively converting available capacity into stranded, non-Throughput-generating work
- It creates a "hidden" queue item that resurfaces unpredictably once the missing component arrives, disrupting whatever is running at that point in the schedule
- It frequently causes the missing item to be expedited reactively and expensively (rush purchase order, overtime) specifically because work has already been visibly started, creating organizational pressure to "finish what's begun" rather than evaluating the expedite decision on its actual Throughput merit

[Inference] The Full Kit Concept is most valuable specifically in environments with high part-count products or high component variability (make-to-order manufacturing, engineering-heavy assemblies), since these are the contexts where partial-kit releases and resulting stranded WIP are most likely to occur; in simple, low-part-count, high-repeat production the practical benefit is smaller because kit completeness is rarely in question.

### Full Kit Verification Workflow

```mermaid
flowchart TD
    A[Order reaches calculated<br/>release date: Tdue - Tbuffer] --> B[Full Kit check initiated]
    B --> C{All materials present<br/>at spec and quantity?}
    C -->|No| H[Hold order at release gate<br/>trigger expedited procurement]
    C -->|Yes| D{All tooling and fixtures<br/>available?}
    D -->|No| H
    D -->|Yes| E{Drawings, approvals,<br/>documentation complete?}
    E -->|No| H
    E -->|Yes| F[Order released to production<br/>Rope pulls material into system]
    F --> G[Order/Throughput Buffer<br/>begins consumption tracking]
    H --> B
```

### Interaction With Buffer Sizing

The Full Kit Concept and buffer sizing are interdependent: if full-kit verification itself introduces variable delay (e.g., waiting on a purchase order confirmation), that delay must be accounted for either in the buffer calculation or, preferably, addressed upstream by starting procurement/kit-assembly activities earlier than the release date itself — a distinct "pre-release" staging period separate from the production buffer. Conflating kit-assembly delay with production buffer consumption obscures whether buffer erosion is caused by production variability (which buffer management is designed to protect against) or by procurement/administrative variability (which should be solved at its source rather than absorbed into a larger production buffer).

### Relationship to Constraint Protection

Full Kit Release directly supports constraint exploitation: an order released without full kit risks stalling partway through its routing and arriving at the constraint late or out of sequence, disrupting the constraint's planned flow and consuming its scarce time inefficiently (setup/changeover triggered by an unexpected substitution, or the constraint idling while waiting for the stalled order to catch up). By ensuring every released order can flow uninterrupted to and through the constraint, Full Kit Release protects constraint Throughput indirectly, complementing the constraint buffer's direct protection against timing variability.

### Common Implementation Pitfalls

- **Treating Full Kit as a one-time gate check rather than a tracked metric** — organizations that do not measure full-kit percentage at release tend to see gradual erosion back toward partial releases under schedule pressure
- **Setting release dates without corresponding procurement lead-time visibility**, causing the full-kit gate to become a chronic bottleneck itself if material lead times were not factored into when procurement activity must begin relative to the calculated release date
- **Allowing "management override" of the full-kit gate under due-date pressure**, which reintroduces exactly the stranded-WIP and expediting problems the concept is designed to prevent; frequent overrides indicate either buffer sizing is too aggressive or procurement lead times were not properly incorporated into planning, not that the gate itself is wrong

### Related Topics

- The Market Constraint as the System Drum
- Differences Between Classic and Simplified Drum Buffer Rope
- Buffer management and buffer penetration zones (green/yellow/red)
- Eliminating idle time and micro stoppages at the constraint
- Procurement lead-time planning and pre-release staging