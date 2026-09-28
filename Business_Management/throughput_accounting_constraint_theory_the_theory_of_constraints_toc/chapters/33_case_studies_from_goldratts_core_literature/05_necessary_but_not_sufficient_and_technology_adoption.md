## Necessary But Not Sufficient and Technology Adoption


### Case Study Framing

*Necessary But Not Sufficient*, Goldratt's business novel co-written with Eli Schragenheim and Carol Ptak, applies TOC to enterprise IT and technology adoption, specifically examining why ERP and other large information-system investments frequently fail to deliver their promised financial benefits. Rather than reproducing the narrative, this reference maps the underlying TOC technology-adoption mechanisms the case is built to teach.

**Key Points**

- The book's title states its central thesis directly: technology is a necessary condition for improvement but never a sufficient one — new capability alone does not generate benefit unless the organizational rules, procedures, and measurements built around the old technology's limitations are also changed.
- The case addresses a generic enterprise setting in which a major software implementation (of the ERP/MRP class) is completed on time and on budget from a technical standpoint, yet fails to produce the projected financial return.

### The Core Mechanism Illustrated: The Technology-Value Gap

```mermaid
flowchart TD
    A[Old technology has a limitation] --> B[Organization builds a rule/procedure to work around the limitation]
    B --> C[New technology eliminates the original limitation]
    C --> D[Old rule/procedure is never revisited or removed]
    D --> E[New technology's capability is unused or actively blocked by the obsolete rule]
    E --> F[No financial benefit realized despite successful technical implementation]
```

**Key Points**

- A generic illustrative pattern: a legacy system's inability to process certain calculations in real time might lead an organization to adopt a policy of large batch order sizes to compensate; if new software removes that processing limitation but the batch-size policy is never revisited, the new system delivers no reduction in batch sizes or associated inventory, because the constraint was never the technology — it became the unexamined policy built around the old technology.
- This describes a formalized version of a general TOC principle: removing a physical or technical limitation does not automatically remove the constraint if a policy constraint has since taken its place, unrecognized, in the same location.

### The "Necessary But Not Sufficient" Framework Applied to ROI Analysis

Goldratt's associated analytical framework for evaluating a technology investment's likely return centers on four questions, used to determine whether a given technology can plausibly generate a Throughput-level benefit:

| Question | Purpose |
| --- | --- |
| What is the power of the technology — what limitation does it remove? | Identifies the specific capability gain, in concrete operational terms rather than generic marketing language |
| What is the limitation the technology diminishes or eliminates? | Forces explicit articulation of the prior constraint or bottleneck the technology addresses |
| What are the rules that were used to work around that limitation? | Surfaces the policies, procedures, and behaviors built up specifically because the old limitation existed |
| What rules should be changed to fully exploit the new capability? | Identifies the concrete organizational changes required to convert removed limitation into realized Throughput |

**Key Points**

- Skipping the third and fourth questions — implementing new technology without identifying and changing the compensating rules built around the old limitation — is presented as the single most common cause of technology-investment underperformance.
- This four-question framework functions as a technology-specific application of the broader TOC principle that physical constraints, once resolved, are frequently succeeded by policy constraints that must be separately identified and addressed (Five Focusing Steps, Step 5: return to Step 1).

### Relationship to ERP and MRP Systems Specifically

The book's technical setting engages directly with Manufacturing Resource Planning (MRP) and Enterprise Resource Planning (ERP) systems, and contrasts their finite-capacity scheduling assumptions with DBR's constraint-focused scheduling logic.

| Traditional MRP/ERP Assumption | TOC Critique |
| --- | --- |
| All resources should be scheduled to their own capacity limits | Only the constraint needs capacity-limited scheduling; over-scheduling non-constraints to their own limits reproduces the misapplied local efficiency KPI problem inside the software's logic itself |
| Detailed, resource-by-resource finite scheduling improves plant performance | Excessive scheduling detail at non-constraints creates fragile, high-maintenance schedules without improving system Throughput, since non-constraints have protective capacity by design |
| Software sophistication itself drives operational improvement | Software correctly identifies data and calculates schedules, but organizational rules (batch sizes, measurement systems, approval processes) must be explicitly redesigned around the constraint for the software's output to translate into Throughput gains |

### Illustrative Example of the Framework in Use

Consider a generic company adopting new inventory-visibility software that provides real-time stock levels across all warehouses, replacing a legacy system with only weekly-updated stock reports.

| Framework Question | Generic Answer |
| --- | --- |
| Power of the technology | Real-time, cross-warehouse stock visibility |
| Limitation removed | Inability to see current stock levels more than once per week |
| Compensating rule built around the old limitation | Standing policy to hold two weeks of safety stock at every location, to buffer against the reporting lag itself |
| Rule that must change to exploit the new capability | Safety stock policy must be reduced to reflect the new visibility, or the extra capital remains tied up in Inventory for no purpose, and the new technology delivers zero Throughput or Inventory benefit |

**Output**

- Technology implemented successfully: real-time visibility live across all warehouses
- Financial benefit realized without rule change: none — safety stock policy remains at legacy levels
- Financial benefit realized after rule change: reduced Inventory (I) carrying cost, freeing capital, consistent with the framework's fourth question

### Relationship to Other Implementation Pitfalls

| Pitfall | Connection to Technology Adoption Failure |
| --- | --- |
| Misapplied local efficiency KPIs | ERP/MRP systems configured to optimize every resource's utilization, rather than only the constraint's, embed the same local-optimization error directly into scheduling software |
| Failure to sustain ongoing improvement | Even when initial rule changes are made alongside a new technology rollout, failing to periodically revisit rules as the constraint moves reproduces the same erosion pattern in a technology context |
| Underestimating organizational resistance to change | Changing long-standing compensating rules (e.g., large safety stocks, approval thresholds) often triggers the same six layers of resistance as any other TOC-driven policy change, and is frequently the actual point of implementation failure, not the software itself |

### Conclusion

The transferable content from this case study is a structured method for evaluating technology investments by explicitly identifying the limitation removed, the rules built to compensate for that limitation, and the specific rule changes required to convert removed limitation into realized financial benefit — formalizing the general principle that technology is a necessary enabler of improvement but never, by itself, a sufficient cause of it.

**Related Topics**

- The Five Focusing Steps and policy constraints succeeding physical constraints
- Drum-Buffer-Rope versus traditional MRP/ERP finite-capacity scheduling logic
- Underestimating organizational resistance to change
- Misapplied local efficiency KPIs embedded in scheduling software
- Throughput, Inventory, and Operating Expense as evaluation criteria for capital investment decisions