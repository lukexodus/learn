## The Combined TOC-Lean-Six Sigma Methodology in Practice

### Overview

The combined TOC-Lean-Six Sigma methodology, most formally documented as **Velocity**, published by Goldratt, Jacob, and Bergland in 2009, is an explicit sequencing framework rather than a simple blend of tools. It resolves the philosophical tension between concentrated constraint-focused improvement and dispersed waste/variation reduction by assigning each framework a distinct role in a fixed order: TOC identifies where to focus, Lean provides the tactical toolkit for eliminating waste at that focal point, and Six Sigma provides the tactical toolkit for reducing variability at that same focal point. This sequencing directly addresses a specific documented failure mode: applying Lean waste-elimination at non-constraints produces local efficiency without system throughput gain.

### Key Points

- The methodology's core innovation is sequencing, not synthesis: Lean and Six Sigma tools are not applied uniformly across the system but are deliberately concentrated at the location TOC's constraint-identification step has already determined matters most.
- A single discipline check governs whether any proposed improvement — from any of the three frameworks — is worth pursuing: every improvement project should pass the test of whether it increases throughput, reduces inventory, or reduces operating expense; without one of these, it is local optimization without system benefit.
- TOC practitioner extensions position Lean and Six Sigma initiatives within TOC's own strategic-planning tool, the Strategy and Tactics (S&T) tree, with TOC implementations serving as the over-arching philosophy that focuses where the other two frameworks' tools get applied.

### The Sequencing Logic

$$\text{Step 1 (TOC): Identify Constraint} \rightarrow \text{Step 2 (Lean): Eliminate Waste at Constraint} \rightarrow \text{Step 3 (Six Sigma): Reduce Variability at Constraint} \rightarrow \text{Step 4 (TOC): Elevate/Repeat}$$

This ordering matters because applying Lean waste-elimination at non-constraints produces local efficiency without system throughput gain — the same critique that applies to unsequenced waste elimination generally. By contrast, once the constraint is fixed by TOC's identification step, Lean and Six Sigma tools applied there are guaranteed (by construction) to be working on the resource that actually governs system throughput, converting what would otherwise be dispersed, uncertain-leverage effort into concentrated, high-leverage effort.

### Diagram: The Combined Methodology as a Repeating Cycle

```mermaid
flowchart TD
    A[TOC: Identify the Constraint] --> B[TOC: Exploit the Constraint]
    B --> C[Lean Tools Applied AT the Constraint: SMED, 5S, Poka-Yoke - eliminate waste there]
    C --> D[Six Sigma Tools Applied AT the Constraint: DMAIC - reduce variability there]
    D --> E[TOC: Subordinate Everything Else to the Constraint]
    E --> F[TOC: Elevate the Constraint]
    F --> G{Has the constraint moved?}
    G -->|Yes| A
    G -->|No, but exhausted| F
```

### Role of Each Framework Within the Combined Methodology

| Framework | Role in Combined Methodology | Primary Tools Contributed |
| --- | --- | --- |
| Theory of Constraints | Strategic: determines *where* improvement effort should be directed and *when* to stop/repeat | Five Focusing Steps, Drum-Buffer-Rope, Throughput Accounting, Thinking Processes |
| Lean | Tactical: eliminates waste specifically at the identified constraint | SMED (reduce changeover time at constraint), 5S (organize constraint workspace), Poka-Yoke (error-proof constraint operations), value-stream mapping (localized to constraint area) |
| Six Sigma | Tactical: reduces process variability specifically at the identified constraint | DMAIC (Define, Measure, Analyze, Improve, Control), statistical process control, root-cause variation analysis |

### Step-by-Step Application

**Step 1 — TOC Identifies the Constraint**

Before any Lean or Six Sigma tool is deployed, flow measurement (utilization analysis, queue-length tracking, cumulative flow diagrams — the same diagnostic methods used generally in constraint identification) determines which single resource currently limits system throughput. No Lean or Six Sigma activity begins until this step produces a confirmed answer.

**Step 2 — Lean Tools Exploit the Constraint**

Once the constraint is identified, Lean's waste-elimination toolkit is applied narrowly and specifically to that resource:

- **SMED** (Single-Minute Exchange of Die) reduces changeover/setup time at the constraint, directly increasing its available productive capacity without capital investment — a textbook exploitation action.
- **5S** (Sort, Set in order, Shine, Standardize, Sustain) organizes the constraint's immediate work area to eliminate motion waste and search time, again increasing effective constraint throughput without adding capacity.
- **Poka-Yoke** (error-proofing) reduces defects and rework specifically at the constraint, since rework at the constraint is especially costly — every unit that must be reworked has already consumed the constraint's scarcest capacity once and now consumes it again.

**Step 3 — Six Sigma Tools Reduce Variability at the Constraint**

Once waste is reduced at the constraint, Six Sigma's DMAIC cycle (Define, Measure, Analyze, Improve, Control) targets remaining process variability specifically at that resource, since variability at the constraint directly threatens buffer integrity and throughput predictability in a way that variability at a non-constraint does not (a non-constraint's variability can typically be absorbed by its own slack capacity, per TOC's protective-capacity assumption).

**Step 4 — TOC Subordinates, Elevates, and Repeats**

With waste and variability reduced at the constraint, TOC's remaining focusing steps proceed as usual: non-constraint resources subordinate their scheduling to protect the now-cleaner, now-more-predictable constraint; capital investment (elevation) is considered only after exploitation is exhausted; and the entire diagnostic cycle repeats once the constraint's capacity increase causes the bottleneck to shift elsewhere in the system.

### Worked Example: Combined Methodology on a Manufacturing Line

A production line has five stations; flow analysis (TOC Step 1) identifies Station 3 (a CNC machining step) as the constraint, running at 94% utilization with all other stations below 70%.

| Phase | Action Taken | Framework |
| --- | --- | --- |
| Identify | Utilization and queue-length analysis across all five stations confirms Station 3 as the sole persistent bottleneck | TOC |
| Exploit (Lean) | SMED reduces Station 3's tool-change time from 40 minutes to 8 minutes per changeover | Lean |
| Exploit (Lean) | 5S reorganizes the Station 3 tooling cart, eliminating an average 6 minutes of search time per shift change | Lean |
| Exploit (Six Sigma) | DMAIC analysis of Station 3's dimensional variance identifies a fixture wear pattern causing 4% scrap rate; a control-phase fixture-replacement schedule reduces scrap to under 1% | Six Sigma |
| Subordinate | Stations 1, 2, 4, and 5 adjust their own local scheduling to always have a ready unit queued for Station 3, rather than pursuing their own local throughput maximization | TOC |
| Elevate | Once exploitation is exhausted, a second CNC machine is added if the throughput gain justifies the capital cost | TOC |
| Repeat | Post-elevation flow analysis confirms whether Station 3 remains the constraint or whether the bottleneck has shifted (e.g., to Station 4) | TOC |

The critical detail illustrating the sequencing's value: SMED and DMAIC were applied only to Station 3, not distributed evenly across all five stations. Had 5S, SMED, and DMAIC instead been applied as a general improvement program across the whole line (the unsequenced Lean/Six Sigma default), effort would have been split five ways, with four-fifths of that effort landing on stations whose improvement — however locally successful — would not have increased total line throughput, since those stations were not the binding constraint.

### The Governing Discipline Check

A single test, attributed to Goldratt, filters every proposed action across all three frameworks within the combined methodology: does this increase throughput, reduce inventory, or reduce operating expense? Without one of these, it is local optimization without system benefit. This check is what prevents the combined methodology from silently reverting to unsequenced, dispersed improvement — a Lean or Six Sigma initiative proposed for a non-constraint area must explicitly demonstrate one of these three system-level effects (not merely a local efficiency metric) to proceed under the combined methodology's discipline.

### Organizational Placement: TOC as the Overarching Philosophy

TOC practitioner discussion has extended the combined methodology by explicitly nesting Lean and Six Sigma initiatives inside TOC's own strategic-planning structure, the Strategy and Tactics (S&T) tree, with the stated view that TOC implementations should focus other improvement efforts and serve as the overarching philosophy, while Lean and Six Sigma supply the tactical execution once that focus is set. This organizational placement has a direct practical implication: under the combined methodology, a Lean Six Sigma Black Belt's project charter should originate from, or be validated against, a TOC-identified constraint, rather than being generated independently through a standalone Lean/Six Sigma project-selection process (such as ranking candidate projects purely by defect rate or waste volume without reference to system throughput impact).

### Common Pitfalls in Applying the Combined Methodology

- **Skipping Step 1 and jumping straight to tool application**: Organizations already staffed with certified Lean Six Sigma practitioners sometimes default to running DMAIC or kaizen events based on visible local pain points, without first confirming via TOC-style flow measurement that the targeted area is the actual system constraint — this reproduces the unsequenced-improvement failure mode the combined methodology exists to prevent.
- **Treating the sequencing as optional once trust in TOC's identification is established**: Some organizations, having successfully identified a constraint once, subsequently allow Lean/Six Sigma project selection to drift back to independent, non-TOC-referenced criteria over time; the sequencing discipline needs to be maintained on an ongoing basis, not applied once as a one-time diagnostic.
- **Applying Six Sigma's statistical rigor to a constraint before Lean's waste elimination**: Reducing variability in a still-wasteful process at the constraint can lock in inefficient practice with tighter statistical control around it; the documented sequence (waste elimination before variability reduction) exists because removing waste first can itself change what the "true" process variability even looks like once cleaned up.
- **Using the combined methodology's discipline check as a rubber stamp rather than a genuine filter**: The throughput/inventory/operating-expense test is only useful if projects that fail it are genuinely deprioritized; treating it as a formality to justify already-planned initiatives defeats its purpose as a check against local optimization.

**Related Topics**

- Philosophical differences between TOC and Lean
- Waste elimination versus constraint-focused improvement
- Historical tensions between TOC, Lean, and Six Sigma communities
- Constraint identification in development pipelines
- TOC Thinking Processes and the Strategy and Tactics tree
- Buffer management and Drum-Buffer-Rope scheduling