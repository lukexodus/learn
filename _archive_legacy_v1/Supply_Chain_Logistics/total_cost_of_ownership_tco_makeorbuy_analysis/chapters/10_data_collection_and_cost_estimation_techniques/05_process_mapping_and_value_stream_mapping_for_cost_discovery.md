## Process Mapping and Value Stream Mapping for Cost Discovery

### Definition and Purpose

Process mapping and value stream mapping are structured visualization techniques, borrowed from operations management and Lean methodology, used in Total Cost of Ownership (TCO) analysis specifically to *discover* cost elements that would otherwise remain hidden from a purely financial or accounting-system-based data collection approach. Where internal data sources and systems retrieve cost data from existing records, and vendor quotations elicit cost data from external parties, process and value stream mapping generate new visibility into cost by systematically tracing the actual sequence of activities, handoffs, and resource consumption involved in delivering a product or service — surfacing costs embedded in workflow steps that no single financial system captures in isolation.

This technique directly addresses one of the most persistent failure modes identified in building the cost element list: the omission of indirect and hidden costs. Costs such as rework, waiting time, non-value-added handoffs, and coordination overhead are often invisible in general ledger accounts (which record cost by department or account category) but become visible immediately when the actual workflow is mapped step by step.

### Process Mapping vs. Value Stream Mapping

| Technique | Focus | Typical Output | Best Suited For |
| --- | --- | --- | --- |
| Process mapping | Sequence of activities and decision points in a workflow | Flowchart showing steps, responsible parties, and decision branches | Understanding workflow logic and identifying where activities occur |
| Value stream mapping (VSM) | Flow of materials/information plus explicit time and cost data at each step, distinguishing value-added from non-value-added activity | Annotated flow diagram with cycle times, wait times, and cost/resource data per step | Quantifying cost and time embedded in a process, specifically for cost discovery and improvement purposes |

Value stream mapping is the more directly cost-relevant of the two techniques for TCO purposes, since it explicitly attaches time and resource consumption data to each process step, whereas basic process mapping primarily documents workflow logic without quantification.

**Key Points**

- The core value of these techniques for TCO is discovery, not calculation — they reveal *which* cost elements exist and *where* they occur, which then feed into the standard cost estimation and data collection techniques used elsewhere in the methodology.
- Mapping should be performed by directly observing or interviewing those who execute the process, not solely reconstructed from documentation or org charts, since actual practice frequently diverges from documented procedure.
- These techniques are particularly valuable for make-or-buy analysis because they make visible the specific internal activities that would be eliminated, retained, or transformed under an outsourcing scenario — informing which costs are genuinely avoidable versus which persist regardless of the decision.

### Standard Value Stream Mapping Symbols and Structure

A value stream map typically documents, for each process step: the activity performed, the responsible role, the cycle time (active work time), the wait time (queue/delay time before the next step), and any resource or cost driver associated with the step (labor hours, materials consumed, equipment usage).

```mermaid
flowchart LR
    A[Customer Order Received] -->|Wait: 2 hrs| B[Order Entry - Labor: 15 min]
    B -->|Wait: 4 hrs| C[Credit Check - Labor: 10 min]
    C -->|Wait: 1 hr| D[Production Scheduling - Labor: 20 min]
    D -->|Wait: 8 hrs| E[Manufacturing - Labor: 3 hrs, Equipment: 3 hrs]
    E -->|Wait: 2 hrs| F[Quality Inspection - Labor: 30 min]
    F -->|Rework Loop if Failed| E
    F -->|Wait: 1 hr| G[Packaging - Labor: 20 min]
    G -->|Wait: 6 hrs| H[Shipping - Labor: 15 min]
```

In this illustrative structure, the visible active labor time (roughly 5 hours across all steps) is dwarfed by the cumulative wait time (roughly 24 hours), and a rework loop exists at the quality inspection step — none of which would typically be visible in a general ledger account showing only aggregate "manufacturing labor" and "quality control" cost totals.

### Cost Discovery Through Mapping: What Becomes Visible

| Hidden Cost Category | How Mapping Reveals It |
| --- | --- |
| Non-value-added wait time | Explicit time annotation between steps reveals queue and delay time that ties up resources or extends cycle time, often correlating with carrying cost or lost throughput |
| Rework and quality loops | Mapping explicitly documents loop-back paths in the process, revealing the frequency and cost of rework not visible in a single-pass process description |
| Handoff and coordination overhead | Each transition between responsible roles or departments represents a coordination cost (communication, status tracking, potential for error) often absent from role-based cost accounting |
| Redundant or duplicate activities | Side-by-side mapping of the "make" and "buy" alternative processes can reveal steps performed twice or unnecessarily under one option |
| Batch and queue effects | Mapping cycle time versus total lead time reveals how batching practices inflate carrying cost and working capital requirements beyond the sum of individual step costs |
| Exception-handling pathways | Mapping decision branches reveals the frequency and cost of non-standard process paths that a simple average cost figure would obscure |

### Process Mapping Workflow for TCO Cost Discovery

```mermaid
flowchart TD
    A[Define Process Scope Relevant to the Decision] --> B[Observe/Interview Actual Process Execution]
    B --> C[Document Sequential Steps, Roles, and Decision Points]
    C --> D[Annotate Each Step with Cycle Time and Wait Time]
    D --> E[Annotate Each Step with Resource/Labor/Equipment Consumption]
    E --> F[Identify Rework Loops and Exception Paths]
    F --> G[Cross-Reference Mapped Steps Against Existing Cost Element List]
    G --> H{New Cost Element Identified Not Previously in Scope?}
    H -->|Yes| I[Add to Cost Element List; Route to Data Requirements Planning]
    H -->|No| J[Confirm Existing Cost Element Estimate Reflects Mapped Reality]
    I --> K[Repeat for Comparable Alternative - Make vs Buy]
    J --> K
    K --> L[Use Mapped Data to Validate or Refine Cost Estimates]
```

**Example**

A company evaluating whether to continue processing customer returns in-house or outsource to a third-party reverse logistics provider might map its current in-house returns process and discover:

1. **Visible in the general ledger**: "returns processing labor" as a single aggregated cost center total
2. **Revealed by value stream mapping**: the process actually involves seven discrete handoffs across three departments (customer service intake, warehouse receiving, quality assessment, and finance for refund processing), with an average of 6 hours of cumulative wait time between steps and a 12% exception rate requiring manual escalation that consumes disproportionately more labor time than the standard path
3. **New cost elements surfaced**: cross-departmental coordination overhead (previously unallocated to any single cost center), the labor cost specifically attributable to exception handling (previously buried in the aggregate labor figure without visibility into its disproportionate cost), and the carrying cost of returned inventory sitting in queue during the wait-time gaps

When this mapped process is compared side by side with a prospective third-party provider's proposed process flow (obtained through the vendor's RFI response), the organization can assess not just headline pricing but whether the vendor's proposed workflow structurally eliminates the handoff and wait-time inefficiencies discovered in the internal map, or whether comparable inefficiencies would simply be relocated to the vendor relationship in a different form — informing a more complete normalization comparison between the make and buy alternatives.

### Mapping the "Make" and "Buy" Alternatives in Parallel

For make-or-buy decisions specifically, mapping both the current internal process and the proposed external alternative's process (to the extent the vendor's workflow is disclosed or can be reasonably estimated) supports a structurally symmetric comparison consistent with the normalization principles required for fair comparison. This parallel mapping specifically helps identify:

- Which internal activities and their associated costs would genuinely disappear under the "buy" option (avoidable costs)
- Which internal activities would persist regardless of the decision, such as vendor management or quality oversight of the outsourced function (non-avoidable or transformed costs)
- Whether the external alternative introduces new coordination or handoff costs not present in the current internal process (e.g., data hand-off to a third party, contract compliance monitoring)

### Practical Data Collection Methods for Mapping

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Direct observation (Gemba walk) | Analyst observes the process being performed in real time | High fidelity to actual practice, not just documented procedure | Time-intensive; may capture atypical conditions if observed only briefly |
| Structured interviews with process participants | Analyst interviews those who execute each step | Efficient, captures tacit knowledge not in documentation | Subject to recall bias or self-reporting inaccuracy |
| Time-motion studies | Direct timing of specific activities over multiple cycles | Provides statistically grounded cycle time data | Resource-intensive; may not be feasible for infrequent processes |
| System log/timestamp analysis | Using timestamps from workflow or ticketing systems to reconstruct actual elapsed times | Objective, scalable across many process instances | Requires systems that capture step-level timestamps; not always available |

[Inference] The most rigorous cost discovery mapping typically combines several of these methods (e.g., interviews to establish the process structure, followed by system log analysis to validate timing assumptions at scale), since any single method carries its own bias or limitation; the appropriate combination depends on the criticality of the decision and the resources available for the mapping exercise.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Mapping the documented/idealized process rather than actual practice | Misses real-world exceptions, rework, and delays that drive actual cost |
| Mapping only the "make" alternative without an equivalent view of the "buy" alternative's process | Produces an asymmetric cost discovery effort, echoing the asymmetric scrutiny bias |
| Treating mapping as a one-time exercise disconnected from the cost element list | Discovered costs are not systematically routed into the model's formal structure |
| Relying solely on process participants' self-reported time estimates without validation | Introduces optimism bias or recall inaccuracy into cycle time data |
| Stopping the mapping exercise before identifying exception/rework paths | Misses often-disproportionate cost concentrated in non-standard process paths |

### Relationship to Downstream Stages

Cost elements and time/resource data discovered through process and value stream mapping should be explicitly routed back into the cost element list (as new or refined categories) and the data requirements matrix established during data requirements planning, then documented in the assumption register with the mapping method used as the stated source. This ensures that insights generated through a qualitative, observational technique receive the same traceability and confidence characterization as data drawn from financial systems or vendor quotations, supporting later model validation and the broader audit trail.

**Next Steps**

- Building the Cost Element List
- Data Requirements Planning
- Internal Data Sources and Systems
- Direct vs. Indirect Cost Allocation Methods
- Common Modeling Errors and Biases