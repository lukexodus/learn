## Manufacturing Turnarounds Using the Five Focusing Steps


### Definition and Scope

Manufacturing turnarounds using the Five Focusing Steps refers to the applied, real-world implementation pattern in which a struggling manufacturing operation applies TOC's core improvement cycle — Identify, Exploit, Subordinate, Elevate, Repeat — to diagnose and correct systemic underperformance, distinct from the fictionalized *The Goal* case study in that it draws on documented industry applications and generalizable implementation patterns rather than a single narrative.

**Key Points**

- A manufacturing turnaround in the TOC sense is defined by a shift from managing every resource individually to managing the entire system around a single identified constraint.
- The pattern is applicable regardless of industry vertical (discrete manufacturing, process manufacturing, job shops) because it targets a structural property of flow systems — the existence of a governing bottleneck — rather than any industry-specific technical detail.

### The Five Focusing Steps Applied to a Turnaround Context

```mermaid
flowchart TD
    A[1. Identify: locate the resource/policy limiting total plant output] --> B[2. Exploit: extract maximum output from the constraint without capital spend]
    B --> C[3. Subordinate: pace all other resources to the constraint's rate]
    C --> D[4. Elevate: invest capital to expand constraint capacity if needed]
    D --> E{Is the original constraint still the limiting factor?}
    E -->|No, it has moved| A
    E -->|Yes, further elevation needed| D
```

**Key Points**

- **Identify**: In a turnaround context, this step typically requires distinguishing the true physical or policy constraint from symptoms — high WIP everywhere, chronic overtime, or missed due dates are often misdiagnosed as evidence of insufficient overall capacity rather than evidence of a single unmanaged bottleneck.
- **Exploit**: Because exploitation requires no capital investment, it is typically the first source of measurable turnaround gains — often achieved through better scheduling discipline at the constraint (eliminating idle time, prioritizing constraint-bound work, reducing constraint setup frequency) rather than any equipment change.
- **Subordinate**: This step is frequently the most organizationally difficult, since it requires non-constraint departments to deliberately reduce their own local efficiency and output in service of the constraint's pace — a direct confrontation with misapplied local efficiency KPIs if they remain embedded in performance reviews.
- **Elevate**: Capital investment is deferred until Exploit and Subordinate are fully realized, since a significant fraction of "missing capacity" in underperforming plants is typically recoverable through better scheduling and subordination alone, without any new equipment purchase.

### Common Diagnostic Signals Preceding a Turnaround

**Key Points**

- Chronic expediting and overtime at specific resources, alongside idle time or excess WIP at others — the classic signature of an unmanaged (and often unidentified) bottleneck.
- Due-date performance that has been degrading over multiple quarters despite management reporting overall utilization figures that look acceptable or even strong.
- A pattern of inventory building simultaneously with stockouts of specific items — often a symptom of the same misapplied local efficiency dynamics described in cost-world scheduling.
- Capital expansion proposals (new machines, added shifts) proposed as the default response to capacity shortfalls, without a preceding constraint-identification analysis to confirm where the actual limitation sits.

### Illustrative Turnaround Sequence

A generic discrete-parts manufacturer experiencing declining on-time delivery and rising WIP undertakes a Five Focusing Steps turnaround.

| Phase | Action Taken | Typical Result |
| --- | --- | --- |
| Identify | Constraint located at a single heat-treatment furnace shared across multiple product lines | Furnace confirmed as the resource whose capacity is below aggregate demand from all product lines |
| Exploit | Furnace scheduling reorganized to minimize changeover/reheat cycles; furnace never left idle for lack of staged material | Furnace effective output increases without any capital spend |
| Subordinate | Upstream cutting and prep stations instructed to produce only what the furnace can absorb, even if this reduces their own local utilization | WIP ahead of the furnace declines; downstream due-date performance improves as furnace throughput becomes predictable |
| Elevate | A second furnace shift added after Exploit/Subordinate gains are confirmed insufficient to meet demand | Furnace capacity increases further, at the cost of additional Operating Expense (labor) |
| Repeat | Constraint reassessed; found to have shifted to a downstream inspection station | New cycle of Identify/Exploit/Subordinate initiated at the inspection station |

**Output**

- On-time delivery: improved measurably following Subordinate step, prior to any capital investment
- WIP: reduced due to subordination discipline at upstream stations
- Capital investment: deferred until Exploit/Subordinate gains were demonstrably insufficient, avoiding premature capacity spending
- Constraint location: confirmed to have shifted after elevation, consistent with TOC's Step 5 (Repeat) expectation

### Financial Framing of Turnaround Gains

Turnaround progress in a TOC-based initiative is measured through Throughput Accounting rather than traditional cost accounting, since cost-based metrics can show favorable results (e.g., high machine utilization) even while system performance deteriorates.

$$\text{Net Profit} = T - OE$$



$$\text{Return on Investment} = \frac{T - OE}{I}$$

Where $T$ is Throughput (revenue minus totally variable cost), $OE$ is Operating Expense, and $I$ is Investment/Inventory. A concise refresher: these three measures — T, I, and OE — are TOC's alternative to traditional cost accounting, chosen specifically because they can be affected by decisions at the constraint in ways that directly map to bottom-line financial performance, unlike local efficiency or unit cost, which can improve locally while system-level $T - OE$ stagnates or declines.

### Common Failure Points in Manufacturing Turnarounds

| Failure Point | Related Pitfall |
| --- | --- |
| Constraint misidentified due to symptom confusion | Failure to identify the true constraint (a related but distinct pitfall) |
| Exploit/Subordinate gains not sustained after initial success | Failure to sustain the process of ongoing improvement |
| Subordination resisted by department heads whose local metrics suffer | Misapplied local efficiency KPIs; underestimating organizational resistance to change |
| Elevation (capital spend) attempted before Exploit/Subordinate are fully realized | Premature capital investment that increases Operating Expense without first capturing available "hidden capacity" |
| Buffers not resized as the constraint's protected path changes post-turnaround | Common scheduling and buffer sizing mistakes |

### Conclusion

Manufacturing turnarounds built on the Five Focusing Steps succeed by treating capacity as a system-wide property governed by a single constraint rather than a sum of individually-maximized resources, sequencing gains from no-cost scheduling discipline (Exploit, Subordinate) before capital investment (Elevate), and explicitly planning for the constraint to migrate after each successful cycle — a structural discipline that generalizes across manufacturing verticals because it targets the mathematical property of bottlenecked flow systems rather than any single industry's specific technology.

**Related Topics**

- The Five Focusing Steps and Drum-Buffer-Rope scheduling
- Misapplied local efficiency KPIs
- Failure to sustain the process of ongoing improvement
- Throughput Accounting formulas: Net Profit and Return on Investment via T, I, OE
- Common scheduling and buffer sizing mistakes