## The Six Questions for Evaluating Technology Investments

### Background Refresher

Eliyahu Goldratt developed a structured questioning framework — commonly referred to as **the Six Questions** — specifically to evaluate whether a new technology genuinely improves organizational performance, as opposed to merely automating existing processes without addressing the underlying constraint-related decision rules. The framework was developed as a companion analytical tool to the thesis presented in *Necessary But Not Sufficient*: that technology is a necessary but not sufficient condition for improvement, and that the sufficiency gap is closed only by identifying and removing the specific limitation the technology could uniquely address.

### Key Points

- The Six Questions are applied **sequentially**, not independently; each question builds on the answer to the prior one, and a technology investment that cannot produce satisfactory answers to the earlier questions should not proceed to justification via ROI or capability metrics alone.
- The framework's core insight is that most technology evaluations skip directly to "what can this technology do" and "what will it cost," without first establishing **what limiting factor the technology removes** and **what old rule or behavior must change** as a result — the two questions the framework treats as most commonly neglected and most consequential.
- The Six Questions apply to any technology investment (ERP, automation equipment, software tooling, AI/ML systems), and the *specific limitation and rule-change identification* generalizes across domains even though the concrete answers are always context-specific to the technology and organization in question.

### The Six Questions, In Sequence

**1. What is the power of the new technology?**

Identify the specific capability the technology provides that prior methods could not, stated as precisely and concretely as possible — not as a generic marketing claim ("faster," "smarter") but as a specific mechanism (e.g., "processes X records per second where the manual method processed Y per hour," or "eliminates the need for a physical inspection step by using sensor data instead").

**2. What limitation does it diminish or eliminate?**

Identify the specific organizational limitation, bottleneck, or constraint that this new capability directly removes or reduces. This is the question the framework treats as the pivotal link between raw technical capability and business value — a technology with impressive capability but no connection to an actual binding limitation in the organization will not produce meaningful improvement, mirroring the general TOC principle that capacity added at a non-constraint resource does not raise system-wide Throughput.

**3. What old rules were used to accommodate that limitation?**

Every persistent limitation in an organization is typically accompanied by policies, procedures, or informal rules that exist specifically to work around it (e.g., large batch sizes to accommodate long changeover times; conservative safety stock levels to accommodate unreliable supplier lead times; manual approval chains to accommodate a lack of real-time data visibility). This question requires explicitly surfacing those accommodating rules, since they will typically remain embedded in the organization's processes even after the technology removes the original limitation, unless deliberately identified and changed.

**4. What rules should be used now that the limitation is removed?**

This is the step where the actual redesign happens: with the old limitation gone, the old accommodating rule is very likely obsolete or actively harmful, and a new rule appropriate to the technology-enabled reality must be explicitly designed. This is the step *Necessary But Not Sufficient*'s narrative argues is most frequently skipped in real ERP and technology rollouts — organizations buy new software but leave the old accommodating policies (e.g., large batch-size rules, conservative reorder points) unchanged, so the software executes the same outdated logic faster rather than better.

**5. What change in the way we work is required for the organization to benefit from the new technology?**

Beyond formal rules, this question addresses the operational and behavioral changes needed — job responsibilities, team structures, training, and daily work habits — required for the new rule (from Question 4) to actually take hold in practice, since a policy change on paper without corresponding behavioral change rarely produces real results.

**6. What change, if any, is required in the tools used, given the new way of working?**

This final question checks whether the way-of-working change identified in Question 5 in turn requires additional or different supporting tools (which may loop back into re-examining Question 1 for a related, secondary technology need), closing the framework into an iterative rather than strictly linear process.

### Diagram: The Six Questions as a Sequential-with-Feedback Process (svg_diagram)

```mermaid
flowchart TD
    Q1["Q1: What is the power<br/>of the new technology? (svg_diagram)"] --> Q2["Q2: What limitation does<br/>it diminish or eliminate?"]
    Q2 --> Q3["Q3: What old rules<br/>accommodated that limitation?"]
    Q3 --> Q4["Q4: What new rules should<br/>replace the old ones?"]
    Q4 --> Q5["Q5: What change in the way<br/>we work is required?"]
    Q5 --> Q6["Q6: What change in tools<br/>is required, given the new way of working?"]
    Q6 -.->|"May surface a<br/>secondary technology need"| Q1
```

### Example: Evaluating a Real-Time Inventory Visibility System

A distribution company considers implementing a real-time inventory tracking system (RFID or barcode-linked live inventory database) across its warehouses.

| Question | Applied Answer |
| --- | --- |
| Q1: Power of the technology | Provides real-time, accurate visibility into exact stock levels and location across all warehouses, replacing periodic manual counts and delayed batch updates |
| Q2: Limitation it removes | Removes the **information lag and inaccuracy** that previously made warehouse managers unable to trust the system's reported stock levels |
| Q3: Old accommodating rules | To compensate for untrustworthy stock data, managers historically carried large safety-stock buffers at every location and required manual physical counts before major replenishment decisions |
| Q4: New rules needed | Safety-stock levels can now be significantly reduced and set dynamically based on trusted real-time data; manual physical counts before replenishment can be eliminated for high-confidence SKUs |
| Q5: Change in way of working | Replenishment planners shift from periodic manual-count-triggered ordering to continuous, system-triggered replenishment; warehouse staff roles shift from counting to exception-handling for flagged discrepancies |
| Q6: Change in tools required | The replenishment planning tool itself may need updating to consume real-time feeds and trigger automatic reorder points, rather than the batch-oriented reorder logic it previously used |

**Illustrative outcome pattern**: If the organization stops at Q1–Q2 (installs the tracking system, confirms it accurately reports stock) but never executes Q3–Q4 (never revisits the old large safety-stock policy), the technology investment produces accurate data that nobody actually acts on differently — Investment ($I$) rises (system cost, and potentially still-high safety stock carried out of habit) with little or no corresponding change in Throughput or a reduction in $I$ from the safety-stock buffers the new visibility was meant to enable reducing. This is the concrete mechanism by which *Necessary But Not Sufficient*'s thesis plays out in a specific technology case. [Inference: this is an illustrative application of the framework's general logic; the specific safety-stock reduction percentage or Throughput impact in any real deployment would need to be measured against that organization's actual data.]

### Common Pitfalls in Applying the Six Questions

- **Skipping directly to feature comparison (a Q1-only evaluation)**: Vendor-led technology evaluations frequently focus exclusively on capability checklists and cost comparisons (effectively stopping at Question 1), without ever identifying the specific organizational limitation (Question 2) the capability is meant to address, making it impossible to predict whether the investment will produce any real business benefit.
- **Answering Question 3 too shallowly**: Old accommodating rules are often informal and undocumented (a supervisor's personal habit of double-checking every order, an unwritten norm of always ordering in round-number batch quantities), and organizations frequently document only the *formal* policies, missing the informal accommodating behaviors that will be equally resistant to change without explicit attention.
- **Treating Question 4 as automatically implied by Question 2**: Identifying that a limitation is removed does not automatically produce the correct new rule; the new rule must be actively designed using TOC principles (e.g., constraint-aware batch sizing, Throughput-based prioritization) rather than assumed to emerge on its own once the old limitation is gone.
- **Neglecting Questions 5 and 6 as "implementation details"**: Treating the behavioral and secondary-tooling questions as lower-priority execution details rather than integral parts of the evaluation is a commonly cited reason technology projects that pass a rigorous Q1–Q4 analysis still fail to deliver results in practice, since the organizational change management embedded in Q5 is frequently where actual adoption succeeds or fails. [Inference: this ranking of failure causes reflects a qualitative pattern discussed in TOC change-management literature rather than a quantified study result.]

### Related Topics

- Necessary But Not Sufficient's central thesis on ERP and enterprise technology investment
- The Thinking Processes (Current Reality Tree, Evaporating Cloud) as complementary tools for surfacing old accommodating rules and resistance to change
- Capital budgeting decisions using Throughput, Investment, and Operating Expense, as the financial evaluation layer once Questions 1–2 establish genuine constraint relevance
- Identifying skill and people constraints, as a parallel diagnostic process for non-technology limitations
- Change management and overcoming resistance using TOC's "layers of resistance" model