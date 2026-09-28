## Five Focusing Steps

### Overview

The Five Focusing Steps (also called the **Process of On-Going Improvement, POOGI**) are the core continuous-improvement methodology within Eliyahu Goldratt's **Theory of Constraints (TOC)**, first articulated in *The Goal* (1984). The methodology provides a systematic, iterative procedure for identifying and exploiting the single constraint (bottleneck) that limits a system's overall throughput, on the premise that a chain — and by extension any production system — is only as strong as its weakest link. Unlike broad, distributed improvement efforts (as in general TQM/kaizen), the Five Focusing Steps deliberately concentrate improvement effort on the one resource that actually limits system-wide output, since improving any non-constraint resource does not increase overall throughput.

### Key Points

- TOC defines **throughput** as the rate at which the system generates money through sales (not production volume) — a foundational distinction from traditional cost-accounting-driven improvement priorities.
- The **constraint** (bottleneck) is any resource whose capacity is less than or equal to the demand placed upon it; it single-handedly determines the maximum throughput of the entire system.
- The Five Focusing Steps form a **continuous cycle**, not a one-time project — after a constraint is elevated (Step 4), the constraint typically shifts elsewhere in the system, restarting the cycle at Step 1.
- The methodology directly underpins **Drum-Buffer-Rope (DBR)** scheduling: the "drum" is the constraint's pace, and the Five Focusing Steps are the improvement discipline applied around that drum.
- In an MRP/ERP context, the Five Focusing Steps challenge the assumption that all work centers should be scheduled to maximize local utilization — MRP-generated schedules that fully load non-constraint resources can actually starve or overload the true constraint, reducing system throughput despite high local efficiency metrics.

### The Five Steps

```mermaid
flowchart TD
    S1["1. IDENTIFY the Constraint<br/>(svg_diagram)"] --> S2["2. EXPLOIT the Constraint"]
    S2 --> S3["3. SUBORDINATE Everything Else<br/>to the Constraint"]
    S3 --> S4["4. ELEVATE the Constraint"]
    S4 --> S5{"5. Has the Constraint<br/>Moved?"}
    S5 -->|Yes, new constraint found| S1
    S5 -->|No inertia check| S2
```

**Step 1 — Identify the Constraint**

Determine which resource, policy, or market condition limits the system's overall throughput. In a production environment, this is typically the work center with the least capacity relative to demand placed on it — identifiable via capacity analysis (comparing required hours per period against available hours per period across all work centers), queue buildup observation (WIP accumulates immediately ahead of the constraint), or MRP/CRP (Capacity Requirements Planning) output showing infinite-capacity overloads.

**Step 2 — Exploit the Constraint**

Extract maximum throughput from the constraint using existing capacity, without capital investment. Tactics include: eliminating idle time on the constraint (ensuring it never waits for materials — a buffer of inventory should always be available just ahead of it), running the constraint through breaks/shift changes if needed, offloading any non-essential work from the constraint to non-constraint resources, improving quality control *before* the constraint (a defective unit that reaches the constraint and is later scrapped wastes the constraint's scarce time), and optimizing setup/changeover sequencing at the constraint to reduce lost capacity.

**Step 3 — Subordinate Everything Else to the Constraint**

All non-constraint resources are scheduled and paced to support the constraint's output rate, not to maximize their own local utilization. This is the step most in tension with conventional MRP/efficiency-maximization thinking: a non-constraint work center should sometimes sit idle rather than produce ahead of what the constraint can consume, since producing beyond the constraint's absorption rate only creates excess WIP inventory without increasing system throughput.

**Step 4 — Elevate the Constraint**

If exploiting (Step 2) and subordinating (Step 3) are insufficient to meet demand, increase the constraint's actual capacity — capital investment (additional equipment), overtime, outsourcing a portion of the constraint's workload, or process redesign that fundamentally increases the constraint's throughput capability.

**Step 5 — Prevent Inertia; Return to Step 1**

Once the constraint is elevated sufficiently, it may no longer be the binding constraint — the system's limiting factor moves elsewhere (another work center, a market/demand limit, or a policy constraint). The organization must recognize this shift and restart the cycle rather than continuing to apply exploit/subordinate rules to a resource that is no longer the actual constraint. Goldratt explicitly warned against "inertia" — continuing to treat a former constraint with the same priority and protective buffers after it has ceased to be the true bottleneck.

### Types of Constraints

| Constraint Type | Description |
| --- | --- |
| Physical/Capacity Constraint | A specific machine, work center, or labor resource with insufficient capacity |
| Market Constraint | Demand itself is lower than the system's production capacity — the constraint is external |
| Policy Constraint | An internal rule, procedure, or measurement system (e.g., a batch-size policy, a local efficiency metric) artificially limits throughput even though physical capacity exists |
| Supplier/Material Constraint | A supplier's capacity or a raw material's availability limits throughput upstream of internal operations |

Policy constraints are frequently the most overlooked category — a plant may believe it has a physical capacity constraint when the actual limiting factor is a scheduling rule, a batch-size minimum, or a performance metric that discourages the behavior Step 3 (subordination) requires.

### Relationship to Drum-Buffer-Rope (DBR)

The Five Focusing Steps provide the improvement discipline; DBR provides the corresponding scheduling mechanism:

- **Drum**: The constraint sets the production rhythm (pace) for the entire system — directly operationalizing Step 2 (exploit) and Step 3 (subordinate).
- **Buffer**: Time or inventory buffers are placed strategically (typically just ahead of the constraint, and at the point of shipment) to protect the constraint from starvation due to upstream variability — a direct application of "exploit."
- **Rope**: A communication/scheduling signal ties material release at the front of the line to the constraint's actual consumption rate, preventing upstream resources from over-producing ahead of demand — a direct application of "subordinate."

### Integration with MRP/ERP Systems

- **Capacity Requirements Planning (CRP) as constraint-identification tool**: Standard MRP/CRP infinite-capacity load reports, when reviewed, often reveal the constraint directly — a work center whose required load consistently and significantly exceeds available capacity across multiple planning periods.
- **Finite scheduling overlay**: Many APS (Advanced Planning and Scheduling) systems layered atop ERP/MRP implement TOC-based finite scheduling logic specifically at the identified constraint, while other work centers remain under simpler infinite-capacity MRP logic — reflecting the TOC principle that only the constraint needs rigorous, detailed scheduling.
- **Local efficiency metrics conflict**: Standard ERP-generated labor efficiency and machine utilization reports, if used as performance metrics for non-constraint resources, directly conflict with Step 3 (subordination) by incentivizing supervisors to keep non-constraint resources fully loaded, generating excess WIP the constraint cannot yet absorb.
- **Throughput accounting alternative**: TOC-aligned organizations sometimes overlay **throughput accounting** (Throughput, Investment, Operating Expense) reporting alongside or instead of traditional standard-cost variance reporting generated by the ERP's costing module, since standard cost variances can drive decisions that optimize local cost at the expense of system throughput.

### Worked Example

A fabrication shop has four sequential work centers: Cutting (available capacity 400 hrs/week), Welding (320 hrs/week), Machining (280 hrs/week), and Finishing (380 hrs/week). Weekly demand requires 300 hours of work at each station given the current product mix.

**Step 1 — Identify**: Machining (280 hrs/week available vs. 300 hrs/week required) is the constraint — it is the only resource with available capacity below the required load.

**Step 2 — Exploit**: The team ensures Machining is never starved of parts (a buffer of pre-machined stock is maintained just ahead of it), eliminates unnecessary setup changeovers at Machining by resequencing jobs to batch similar setups, and adds a dedicated quality check immediately *before* Machining so no defective part ever consumes Machining's scarce time.

**Step 3 — Subordinate**: Cutting and Welding are deliberately scheduled to produce only at the rate Machining can consume (per the "rope" signal), even though both have spare capacity and could run faster — producing faster would only build WIP inventory ahead of Machining without increasing shippable output. Finishing, downstream of Machining, is scheduled to match Machining's actual output rate.

**Step 4 — Elevate**: If exploiting alone does not close the 20-hour/week gap, management authorizes overtime on Machining, evaluates outsourcing a subset of machining operations, or approves capital investment in a second machining center.

**Step 5**: Suppose overtime and minor outsourcing raise effective Machining capacity to 310 hrs/week. The team re-examines the four work centers: Welding (320 hrs available vs. 300 required) now has the next-tightest margin. If demand grows further, Welding could become the new constraint, and the cycle restarts at Step 1 for Welding.

### Common Pitfalls

- Attempting to improve every work center simultaneously rather than focusing improvement effort on the identified constraint — non-constraint improvements do not increase system throughput and represent misallocated effort.
- Allowing non-constraint resources to run at full local utilization (maximizing machine/labor efficiency metrics), which violates Step 3 and generates excess inventory rather than increased shippable output.
- Failing to protect the constraint with an adequate buffer, causing constraint starvation whenever any upstream variability occurs — since lost constraint time is lost system throughput permanently, not recoverable later.
- Stopping at Step 4 (capital investment) without exhausting Step 2 (exploitation) options first — elevating a constraint through capital spending when simple exploitation tactics (reducing changeovers, better quality control upstream) would have sufficed wastes investment.
- "Inertia" — continuing to treat a former constraint with the same subordination rules and protective buffers after the constraint has shifted elsewhere, causing the *new* actual constraint to be neglected.

### Related Topics

- Drum-Buffer-Rope (DBR) scheduling mechanics
- Throughput accounting vs. traditional cost accounting
- Capacity Requirements Planning (CRP) and finite vs. infinite capacity scheduling
- Buffer management and buffer penetration monitoring in TOC
- Critical Chain Project Management (TOC applied to project scheduling)
- CONWIP and Paced Systems (comparison of WIP-control philosophies)
- Policy constraints and measurement-system-driven dysfunction