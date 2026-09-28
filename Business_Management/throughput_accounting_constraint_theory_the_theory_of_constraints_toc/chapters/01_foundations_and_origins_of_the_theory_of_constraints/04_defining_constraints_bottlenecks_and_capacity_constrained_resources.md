## Defining Constraints, Bottlenecks, and Capacity-Constrained Resources


### Overview

This item establishes formal, precise definitions for three terms that are frequently used loosely or interchangeably in casual discussion of the Theory of Constraints (TOC) but carry distinct technical meanings within the framework: **constraint**, **bottleneck**, and **Capacity-Constrained Resource (CCR)**. Precise terminology here is foundational, since the entire Five Focusing Steps methodology depends on correctly identifying which category a given resource falls into.

### The Constraint: General Definition

A **constraint** is formally defined in TOC as anything that limits a system from achieving more of its goal. This definition is deliberately broad and not limited to physical production resources. Goldratt's framework classifies constraints into several types:

- **Physical constraints**: A machine, workstation, piece of equipment, or raw material supply whose limited capacity or availability caps system output.
- **Market constraints**: Insufficient customer demand — the system has more production capacity than the market will absorb, so the constraint lies outside the physical production process, in sales or demand generation.
- **Policy constraints**: A rule, procedure, measurement system, or managerial practice that limits throughput even though physical capacity to produce more exists — for example, a batch-size policy, an approval process, or a incentive structure that discourages the correct action.
- **Logistical constraints**: Limitations arising from how the system is scheduled or how material and information flow through it, distinct from physical capacity limits.

[Inference] Because a constraint is defined relative to the goal rather than to any specific resource type, TOC treats the identification of the constraint as an empirical question to be answered fresh for each system, rather than something that can be assumed in advance (e.g., "the bottleneck machine is always the constraint" is not a safe default assumption — a policy or market limitation may bind more tightly).

### The Bottleneck: A Specific Physical Constraint

A **bottleneck** is a narrower, more specific term than "constraint." A bottleneck is formally defined as any resource whose available capacity is **less than or equal to the demand placed upon it**. In other words:

$$\text{Bottleneck: } \text{Capacity}_{\text{resource}} \leq \text{Demand}_{\text{resource}}$$

Key properties of a bottleneck:

- It is always a **physical resource** (a machine, a workstation, a specific stage in a process) — not a policy, a market condition, or an abstract limitation.
- Because its capacity is fully consumed (or oversubscribed) by demand, any time lost at a bottleneck — a stoppage, a changeover, a quality defect requiring rework — is lost for the entire system and can never be recovered. This is the basis for the TOC principle that "an hour lost at the bottleneck is an hour lost for the whole system."
- A system may have zero, one, or multiple bottlenecks at a given time, depending on the relationship between capacity and demand across all resources.

The bottleneck is the resource TOC's Drum-Buffer-Rope scheduling method is built around: it sets the "drum beat" that paces the entire production system, because no resource downstream can produce faster than the bottleneck feeds it, and no benefit accrues from upstream resources producing faster than the bottleneck can consume.

### Capacity-Constrained Resource (CCR): The Intermediate Category

A **Capacity-Constrained Resource (CCR)** is a distinct, formally defined intermediate category: a resource whose **utilization is close to its capacity** — such that, if it is not carefully scheduled and managed, it can *become* a bottleneck due to fluctuations in product mix, demand, or scheduling inefficiency, even though it is not currently a bottleneck in the strict capacity-versus-demand sense.

Formally, a CCR is a resource where:

$$\text{Capacity}_{\text{resource}} > \text{Demand}_{\text{resource}}, \quad \text{but the margin is small}$$

Key distinctions from a true bottleneck:

- A CCR technically has *sufficient* capacity to meet current demand, but the margin of spare capacity is narrow enough that normal variation (in product mix, batch sizes, absenteeism, minor breakdowns) can push it into a bottleneck condition.
- Because CCRs sit near the capacity threshold, they require active scheduling attention (similar to, though less absolute than, a true bottleneck) to prevent them from becoming the binding constraint.
- Failing to distinguish a CCR from a comfortably non-constrained resource is a common practical error: treating a CCR as if it has ample slack capacity (and therefore ignoring its scheduling) can cause it to intermittently become the actual system constraint, undermining an otherwise correct Drum-Buffer-Rope schedule built around a different, assumed-fixed bottleneck.

```mermaid
flowchart TD
    A[System Goal] --> B{What limits achievement of the goal?}
    B -->|Physical resource, capacity fully consumed| C[Bottleneck]
    B -->|Physical resource, capacity near-fully consumed| D[Capacity-Constrained Resource - CCR]
    B -->|Insufficient customer demand| E[Market Constraint]
    B -->|Rule, procedure, or measurement system| F[Policy Constraint]
    C --> G[Sets pace for entire system - the 'Drum']
    D --> H[Requires active scheduling to avoid becoming a bottleneck]
    E --> I[Constraint lies in sales/demand generation, not production]
    F --> J[Constraint lies in organizational rules, not physical capacity]
```

### Comparative Definitions Table

| Term | Scope | Formal Condition | Requires Active Scheduling? |
| --- | --- | --- | --- |
| **Constraint** | Any factor (physical, market, policy, logistical) | Capacity/limiting factor $\leq$ what the goal requires | Depends on type |
| **Bottleneck** | Physical resource only | $\text{Capacity} \leq \text{Demand}$ | Yes — always, it paces the system |
| **CCR** | Physical resource only | $\text{Capacity} > \text{Demand}$, small margin | Yes — to prevent it becoming a bottleneck |
| **Non-constrained resource** | Physical resource only | $\text{Capacity} \gg \text{Demand}$ | No — ample slack |

### Why the Distinctions Matter Practically

Conflating these terms produces concrete scheduling errors:

1. **Treating a market constraint as if it were a bottleneck** leads organizations to invest in additional production capacity (elevating a physical resource) when the actual limiting factor is insufficient sales demand — capital misallocated to the wrong constraint.
2. **Treating a policy constraint as if it were physical** leads organizations to attempt capacity expansion (hiring, equipment purchase) when the correct intervention is changing a rule, batch-size policy, or measurement system — again misallocating resources.
3. **Failing to identify a CCR** leads to Drum-Buffer-Rope schedules built around a single assumed bottleneck that periodically fail because an under-monitored near-capacity resource intermittently becomes the actual constraint, causing unexpected disruptions to the schedule's protective buffers.

### Key Points

- A **constraint** is the broadest term: anything limiting the system from achieving more of its goal, including physical, market, policy, and logistical types.
- A **bottleneck** is specifically a physical resource whose capacity is less than or equal to demand placed on it; it always paces the entire system and any time lost there is lost system-wide.
- A **Capacity-Constrained Resource (CCR)** is a physical resource with capacity technically exceeding demand but by a narrow margin, making it prone to becoming a bottleneck under normal variation.
- These are not interchangeable terms: a system's true constraint may be a market or policy limitation rather than any physical resource at all.
- Correctly distinguishing between these categories is a prerequisite for correctly applying the Five Focusing Steps and for building a robust Drum-Buffer-Rope schedule.

### Next Steps

- The Five Focusing Steps applied to physical vs. market vs. policy constraints
- Drum-Buffer-Rope scheduling mechanics built around the identified bottleneck
- Buffer management for protecting CCRs from becoming bottlenecks
- Methods for empirically identifying a system's true constraint
- Policy constraints and their relationship to measurement systems (Throughput Accounting)