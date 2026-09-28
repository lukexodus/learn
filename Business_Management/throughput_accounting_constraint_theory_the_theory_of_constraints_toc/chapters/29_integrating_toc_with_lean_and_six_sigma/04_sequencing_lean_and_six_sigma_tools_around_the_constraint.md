## Sequencing Lean and Six Sigma Tools Around the Constraint

### Overview

Once Theory of Constraints has identified the system's binding constraint, a specific, ordered sequence of Lean and Six Sigma tools should be applied to that constraint — not applied uniformly, not applied in arbitrary order, and not applied based on which tool a given practitioner happens to be certified in. This document specifies the tactical sequencing logic itself: which tool category addresses which type of constraint deficiency, in what order, and why the order matters. This complements, at a more operational level of detail, the general TOC-Lean-Six Sigma combined methodology.

### Key Points

- The governing sequencing principle is **waste before variability**: Lean tools that remove non-value-adding time and motion at the constraint are applied before Six Sigma tools that reduce statistical variability, because cleaning up a wasteful process first changes what the process's "true" variability profile even looks like once the waste is removed.
- Within Lean tools themselves, a sub-sequence applies: capacity-recovering tools (SMED) generally precede workspace/organization tools (5S), which generally precede error-proofing tools (Poka-Yoke), because capacity recovery has the most direct, immediate throughput effect and should be captured first.
- Tools are scoped narrowly to the constraint resource itself during this phase — value-stream mapping, DMAIC projects, and kaizen events are deliberately localized rather than run as system-wide initiatives, preserving the concentration principle that distinguishes this approach from unsequenced Lean/Six Sigma deployment.

### The Sequencing Logic in Detail

$$\text{Constraint Identified} \rightarrow \text{SMED} \rightarrow \text{5S} \rightarrow \text{Poka-Yoke} \rightarrow \text{DMAIC (Six Sigma)} \rightarrow \text{Subordination \& Elevation (TOC)}$$

This is not an arbitrary checklist order; each step's output changes the input conditions for the next step, and reversing the order degrades the value of later steps.

**Why SMED comes first:** Setup/changeover time is pure non-productive time at the constraint — every minute spent in changeover is a minute of constraint capacity that cannot be recovered elsewhere in the system, since the constraint's capacity is the system's throughput ceiling. Reducing changeover time via SMED (Single-Minute Exchange of Die — the general methodology of separating internal setup, which requires the machine to stop, from external setup, which can be done while the machine is still running) produces close to immediate, calculable throughput gain and requires no capital investment, making it the highest-leverage, lowest-cost first move.

**Why 5S comes second:** Once changeover time is addressed, workspace disorganization (searching for tools, walking to distant supply points, unclear work-in-process staging) is the next largest source of non-productive time at the constraint. 5S (Sort, Set in order, Shine, Standardize, Sustain) is sequenced after SMED because SMED's setup-time reduction often itself requires reorganizing the changeover workspace (tools and fixtures pre-staged for fast changeover) — 5S formalizes and sustains that reorganization rather than treating it as a one-time byproduct of the SMED project.

**Why Poka-Yoke comes third:** Error-proofing is sequenced after the first two waste-elimination steps because a defect or rework cycle at the constraint is especially costly precisely because the constraint's capacity is scarce — every unit requiring rework has already consumed constraint capacity once and now consumes it again. However, Poka-Yoke's design often depends on a stable, well-organized process (established by 5S) and a settled changeover procedure (established by SMED); introducing error-proofing controls before the process itself is stabilized risks designing safeguards around a process that is about to change.

**Why DMAIC (Six Sigma) comes fourth, not first:** Applying Six Sigma's statistical variability-reduction methodology to a constraint process that still contains substantial waste risks locking in inefficient practice with tighter statistical control wrapped around it — DMAIC's Measure and Analyze phases characterize the process as it currently runs, and if that process still contains avoidable waste, the resulting control limits and process capability indices describe a process that is about to change once waste is removed, wasting the analytical effort. Sequencing DMAIC after Lean's waste-elimination steps ensures Six Sigma's more resource-intensive analytical work characterizes the process closer to its cleaned-up, stable state.

### Diagram: The Tool Sequence Applied to a Single Constraint

```mermaid
flowchart TD
    A[Constraint Identified via TOC flow measurement] --> B[SMED: reduce changeover/setup time]
    B --> C[5S: organize and stabilize constraint workspace]
    C --> D[Poka-Yoke: error-proof the stabilized process]
    D --> E[DMAIC: measure and reduce remaining statistical variability]
    E --> F[TOC: subordinate non-constraints, then elevate]

    classDef lean fill:#a8d5ba,stroke:#333;
    classDef sixsigma fill:#a8c5d5,stroke:#333;
    classDef toc fill:#f96,stroke:#333,stroke-width:2px;
    class B,C,D lean;
    class E sixsigma;
    class A,F toc;
```

### Tool-to-Deficiency Mapping

| Constraint Deficiency Observed | Tool to Apply | Sequencing Position | Expected Effect |
| --- | --- | --- | --- |
| Long changeover/setup time between product variants | SMED | 1st | Directly recovers constraint capacity minutes |
| Disorganized workspace, search time, unclear staging | 5S | 2nd | Reduces motion waste; stabilizes process for later steps |
| Recurring defects/rework at the constraint | Poka-Yoke | 3rd | Prevents costly re-consumption of scarce constraint capacity |
| Statistical variation in cycle time or output quality | DMAIC (Six Sigma) | 4th | Reduces variability once waste is already removed, protecting buffer sizing accuracy |

### Worked Example: Applying the Sequence to a Constraint Station

A bottling line identifies its capping station as the constraint, running at 91% utilization. Diagnostic observation finds: (1) a 25-minute changeover when switching cap sizes between product runs, (2) capping heads and replacement parts stored in a separate room requiring a 5-minute round trip, and (3) periodic under-torque defects requiring downstream rework.

| Sequence Step | Action | Result |
| --- | --- | --- |
| 1. SMED | Changeover broken into internal (machine stopped: cap-head swap) and external (machine running: pre-staging next size's caps and gaskets) tasks; external tasks moved to run concurrently with current production | Changeover time reduced from 25 to 9 minutes |
| 2. 5S | Capping heads and spare parts relocated to a shadow-board directly at the station; obsolete parts removed | Search/retrieval time eliminated; changeover further stabilized |
| 3. Poka-Yoke | A torque-verification sensor added that halts the line if a cap is under-torqued, rather than allowing it to proceed to downstream rework discovery | Under-torque defects caught immediately at the source rather than discovered later |
| 4. DMAIC | With changeover and workspace now stable, a formal DMAIC project measures remaining torque variability, identifies a worn cam as the root cause, and establishes a preventive-maintenance control schedule | Torque variability reduced to within a tighter statistical control band |

Applying DMAIC before the SMED and 5S steps would have measured a capping process still burdened by long changeovers and workspace disorganization — its "baseline" variability data would have described a process about to be substantially altered, making the resulting control limits obsolete almost immediately after the waste-elimination steps were completed.

### Localizing Scope: Keeping Tools Constraint-Specific

A critical discipline within this sequencing is scope containment: each tool is applied specifically to the constraint resource, not extended into a general plant-wide or department-wide initiative during this phase.

- **Value-stream mapping**, when used, is drawn narrowly around the constraint and its immediate up/downstream buffers, not the entire end-to-end value stream, to avoid diffusing analytical attention across non-constraint areas.
- **Kaizen events** are chartered specifically for the constraint station, with team membership drawn from people who work at or directly feed that station, rather than run as general-purpose plant-wide improvement events.
- **DMAIC project charters** name the constraint resource explicitly as the process under study, and the project's success metric is tied to system throughput impact (or a proxy closely correlated with it), not a purely local defect-rate or cycle-time metric divorced from constraint status.

### Common Pitfalls

- **Running DMAIC first because Six Sigma-certified staff are available and eager to start**: Organizational readiness or staff certification availability is not, by itself, justification for reordering the sequence; a Black Belt's project should be scheduled after the Lean waste-elimination steps have stabilized the constraint process, even if this means the DMAIC project starts later than staffing availability alone would suggest.
- **Applying 5S before SMED**: Organizing a workspace without first analyzing changeover procedure can result in a well-organized layout optimized for the current, unimproved changeover process, requiring rework of the 5S layout once SMED's internal/external task redesign changes what needs to be staged where.
- **Extending tool scope beyond the constraint mid-project**: A common failure pattern is a kaizen event or DMAIC project that, once underway, expands its scope to "while we're at it" improvements at adjacent non-constraint stations — this dilutes the concentration principle and reintroduces the local-optimization risk the sequencing approach exists to avoid.
- **Treating the sequence as rigid regardless of the specific deficiency profile**: Not every constraint exhibits all four deficiency types; a constraint with no changeover requirement (a continuous-flow process) has no SMED opportunity, and the sequence should skip directly to whichever tools address the deficiencies actually observed, rather than mechanically forcing all four tool categories into the plan.

**Related Topics**

- The combined TOC-Lean-Six Sigma methodology in practice
- Waste elimination versus constraint-focused improvement
- Constraint identification in development pipelines
- Buffer management and the protective function of strategic inventory
- Philosophical differences between TOC and Lean
- Applying Drum-Buffer-Rope logic to clinical pathways (cross-domain sequencing analogy)