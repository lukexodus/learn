## Cost Breakdown Structure Template

### Purpose

A Cost Breakdown Structure (CBS) is the hierarchical decomposition of all costs associated with an asset, service, or decision, organized so that every cost element has exactly one place in the structure. In a Total Cost of Ownership (TCO) or make-or-buy context, the CBS is the organizing skeleton that the financial model, the assumption log, and the executive summary table all reference — without a consistent CBS, the make and buy options cannot be compared on a like-for-like basis, since costs may be categorized differently or omitted entirely on one side of the comparison.

**Key Points**

- The CBS must apply identically to both the make and buy options; a cost category that exists for one option but has no corresponding line for the other should still appear, valued at zero, to prevent silent omission.
- A CBS is typically organized by cost lifecycle phase (acquisition, operation, disposal) crossed with cost nature (direct, indirect, one-time, recurring).
- The CBS should mirror, or explicitly map to, whatever cost coding structure the organization's finance or ERP system uses, to ease data collection and later audit.

### Standard Hierarchical Levels

A CBS is typically built in three to four levels of decomposition, deep enough to support meaningful sensitivity analysis but not so granular that data collection becomes impractical.

- **Level 0** — Total Cost of Ownership (the single root node)
- **Level 1** — Lifecycle phase (Acquisition, Operating, Transition, Disposal/Exit)
- **Level 2** — Cost category within phase (e.g., under Operating: Labor, Materials, Maintenance, Overhead)
- **Level 3** — Cost element (e.g., under Labor: Direct wages, Benefits/loaded rate, Overtime, Supervision)
- **Level 4** (optional, used for high-materiality items) — Sub-element detail (e.g., under Direct wages: Base pay, Shift differential, Payroll tax)

### Template Structure

| CBS Code | Level 1 (Phase) | Level 2 (Category) | Level 3 (Element) | Make ($) | Buy ($) | Notes/Assumption ID |
| --- | --- | --- | --- | --- | --- | --- |
| 1.0 | Acquisition |  |  |  |  |  |
| 1.1 | Acquisition | Capital Equipment |  | 2,400,000 | 0 | A-006 |
| 1.2 | Acquisition | Licensing/Setup Fees |  | 0 | 150,000 | A-007 |
| 1.3 | Acquisition | Initial Training |  | 60,000 | 25,000 | A-008 |
| 2.0 | Operating |  |  |  |  |  |
| 2.1 | Operating | Direct Labor | Wages + Benefits | 480,000 | 0 | A-002 |
| 2.2 | Operating | Direct Labor | Overtime/Contingency | 40,000 | 0 | A-009 |
| 2.3 | Operating | Materials/Consumables |  | 90,000 | Embedded | A-010 |
| 2.4 | Operating | Maintenance/Support |  | 70,000 | Included in fee | A-011 |
| 2.5 | Operating | Vendor Service Fee |  | 0 | 920,000 | A-001 |
| 2.6 | Operating | Contract Administration |  | 0 | 35,000 | A-012 |
| 2.7 | Operating | Facilities/Overhead Allocation |  | 45,000 | 0 | A-003 |
| 3.0 | Transition |  |  |  |  |  |
| 3.1 | Transition | Implementation/Cutover |  | 180,000 | 240,000 | — |
| 3.2 | Transition | Parallel-Run/Redundancy Cost |  | 25,000 | 40,000 | — |
| 4.0 | Disposal/Exit |  |  |  |  |  |
| 4.1 | Disposal | Equipment Decommissioning |  | 15,000 | 0 | — |
| 4.2 | Exit | Contract Termination Cost |  | 0 | 95,000 | — |
| 4.3 | Disposal | Residual/Salvage Value |  | (20,000) | 0 | A-004 |

Costs entered as "Embedded" or "Included in fee" should be flagged for follow-up rather than left as prose, since a cost genuinely embedded in a vendor's price still belongs in the CBS as a value (even if estimated) to preserve comparability — logging it as text rather than a number is a common source of the completeness gaps that the TCO Analysis Checklist is designed to catch.

### Direct vs. Indirect and Fixed vs. Variable Tagging

Beyond the phase/category/element hierarchy, each CBS line benefits from two additional classification tags that support sensitivity analysis and scenario modeling:

| Tag Dimension | Definition | Example |
| --- | --- | --- |
| Direct | Traceable specifically to the item/decision under analysis | Direct labor wages for the function being evaluated |
| Indirect | Allocated overhead not specifically caused by this decision alone | Facilities overhead allocation, shared IT support |
| Fixed | Does not vary with volume/usage within the relevant range | Capital equipment depreciation, base licensing fee |
| Variable | Scales with volume, usage, or headcount | Per-transaction vendor fees, consumables |

[Inference] Cost elements tagged as both Indirect and Fixed tend to be the most contested items in a make-or-buy comparison, since stakeholders on the "make" side often argue such overhead exists regardless of the decision and should be excluded, while a rigorous TCO treatment generally retains them at an appropriately allocated (not full) rate rather than omitting them entirely — this judgment should be documented in the assumption log rather than resolved silently within the CBS.

### CBS Construction Workflow

```mermaid
flowchart TD
    A[Define TCO Scope & Boundary] --> B[Establish Level 1 Lifecycle Phases]
    B --> C[Populate Level 2 Cost Categories per Phase]
    C --> D[Populate Level 3 Cost Elements]
    D --> E{Element Applies to Both Make and Buy?}
    E -->|Yes, Different Values| F[Enter Value for Each Option]
    E -->|No, One Option Only| G[Enter Zero for Non-Applicable Option, Do Not Omit Row]
    F --> H[Tag Direct/Indirect and Fixed/Variable]
    G --> H
    H --> I[Cross-Reference Each Value to Assumption Log ID]
    I --> J[Sum by Phase and Category for Financial Summary]
    J --> K[Feed Totals into Comparative Financial Summary Table]
```

### Aggregation and Roll-Up

Once populated, the CBS should support roll-up summation at each level, allowing the same underlying data to feed multiple views: a detailed Level 3 view for technical/peer review, a Level 2 category view for the sensitivity analysis, and a Level 1 phase-total view for the executive briefing's headline comparison table.

$$TCO_{option} = \sum_{i=1}^{n} C_i$$

where $C_i$ represents each Level 3 (or Level 4, where used) cost element belonging to that option across all lifecycle phases.

### Common Pitfalls

- **Asymmetric granularity** — decomposing the make option to Level 4 detail while leaving the buy option as a single bundled vendor fee at Level 2, which understates the buy option's internal comparability and can hide embedded costs.
- **Orphaned costs** — a cost that does not clearly fit an existing Level 2 category is sometimes dropped rather than assigned to a new or "Other" category, silently reducing completeness.
- **Double-counting overhead** — indirect/allocated costs appearing in both a labor loaded-rate figure and a separate overhead line, inflating one option's total artificially.
- **Missing negative values** — residual or salvage value (a cost reduction) omitted because the template's mental model defaults to "costs" rather than "net cash impact," skewing the comparison in favor of the option without a disposal credit.

### Example Use Case

**Example**

A logistics company builds a CBS to compare in-house fleet maintenance against an outsourced maintenance contract. At Level 2, the team initially records the vendor's maintenance fee as a single line item. Applying the "asymmetric granularity" check, they decompose the vendor's quote (via the vendor's own cost breakdown, requested during procurement) into parts, labor, and emergency call-out premiums — revealing that emergency call-outs are billed separately and were not included in the initial comparison. This corrects a previously understated buy-side total of $310,000/year to $347,000/year, narrowing the buy option's apparent advantage.

**Conclusion**

The Cost Breakdown Structure is the mechanism that turns "compare two options" into a specific, repeatable, auditable exercise. Its value lies less in any individual number than in forcing both options through the identical categorical lens, which is the only way a resulting TCO comparison can be trusted as apples-to-apples.

**Next Steps**

- Cost Taxonomy Design for Make-or-Buy Models
- Assumption Log Template and Data Quality Standards
- Vendor Quote Decomposition and Embedded Cost Detection
- Overhead Allocation Methodologies for Comparative Costing
- Sensitivity and Scenario Analysis Techniques for Capital Decisions
- Comparative Financial Summary Table Construction for Executive Briefings