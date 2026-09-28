## Bottom Up Estimating

### Definition and Purpose

Bottom-up estimating is a cost estimation technique in which the total cost of an item, activity, or alternative is calculated by decomposing it into its smallest constituent components, estimating each component individually, and then aggregating those individual estimates upward into subtotals and a grand total. This contrasts directly with top-down estimating approaches, which start from an aggregate historical or analogous figure and allocate downward. Bottom-up estimating is generally the most granular and, when properly executed, the most defensible estimation technique available for Total Cost of Ownership (TCO) modeling, because each underlying figure can be individually traced, sourced, and validated — directly supporting the audit trail and reproducibility goals established elsewhere in the methodology.

Bottom-up estimating draws directly on the outputs of earlier data collection stages: the cost element list defines the components to be estimated, data requirements planning specifies what data each component estimate requires, and internal data sources, external benchmarks, vendor quotations, and process mapping supply the actual values used to build each component estimate.

### Core Methodology

#### Decomposition Principle

The technique rests on the premise that a complex cost is more accurately and more transparently estimated as the sum of well-understood smaller parts than as a single holistic judgment. The level of decomposition should generally mirror the structure already established in the cost element list and, where relevant, the granular activity steps surfaced through process mapping and value stream mapping.

$$C_{total} = \sum_{i=1}^{n} C_i$$

where $C_i$ represents the estimated cost of each individual component or activity, and $n$ is the total number of decomposed elements.

#### Standard Process Steps

1. **Decompose the scope** into its constituent activities, materials, labor tasks, or sub-components, typically following a structure similar to a Work Breakdown Structure (WBS) or the model's own Cost Breakdown Structure (established during model architecture design)
2. **Estimate each component individually**, drawing on the most reliable available data source for that specific component (historical internal data, vendor quotes, external benchmarks, or expert judgment where no better source exists)
3. **Apply appropriate unit rates** (labor hours × loaded hourly rate, material quantity × unit price, equipment hours × usage rate) to convert quantities into cost
4. **Aggregate estimates upward** through the cost hierarchy, from individual line items to subtotals by category, and finally to the total
5. **Cross-check the aggregated total** against an independent top-down or analogous estimate as a reasonableness check, consistent with the benchmark comparison techniques used in model validation

**Key Points**

- Bottom-up estimating trades increased effort and data collection burden for increased accuracy, transparency, and auditability — it is generally the most resource-intensive estimation technique, and its use should be prioritized for high-materiality cost elements identified during data requirements planning.
- Every component estimate in a bottom-up build should be traceable to a specific, documented source, consistent with the assumption register discipline, rather than left as an unsupported figure.

  Bottom-up estimates are only as accurate as their least reliable component; a single poorly sourced input can materially distort an otherwise rigorously built aggregate.

### Bottom-Up Estimating Structure

```mermaid
flowchart TD
    A[Total Cost Element - e.g. Manufacturing a Component In-House] --> B[Decompose into Sub-Activities]
    B --> B1[Raw Material Cost]
    B --> B2[Direct Labor - by Task/Step]
    B --> B3[Equipment/Machine Time]
    B --> B4[Quality Inspection Labor]
    B --> B5[Scrap/Rework Allowance]

    B1 --> C1[Quantity Required x Unit Material Price]
    B2 --> C2[Labor Hours per Step x Loaded Hourly Rate]
    B3 --> C3[Machine Hours x Equipment Rate]
    B4 --> C4[Inspection Hours x Loaded Hourly Rate]
    B5 --> C5[Historical Scrap Rate x Unit Cost]

    C1 --> D[Sum to Subtotal: Direct Costs]
    C2 --> D
    C3 --> D
    C4 --> D
    C5 --> D

    D --> E[Add Allocated Overhead if In Scope]
    E --> F[Aggregate to Total Component Cost]
    F --> G[Cross-Check Against Top-Down/Analogous Estimate]
```

**Example**

Estimating the in-house manufacturing cost of a machined metal bracket using bottom-up estimating might decompose as follows:

| Component | Quantity | Unit Rate | Component Cost |
| --- | --- | --- | --- |
| Raw material (aluminum stock) | 0.8 kg | $4.50/kg | $3.60 |
| Machining labor (CNC setup + run) | 0.25 hr | $42.00/hr (loaded rate) | $10.50 |
| Machine time (CNC operating cost) | 0.20 hr | $18.00/hr | $3.60 |
| Deburring/finishing labor | 0.10 hr | $38.00/hr (loaded rate) | $3.80 |
| Quality inspection labor | 0.05 hr | $40.00/hr (loaded rate) | $2.00 |
| Scrap/rework allowance | 4% historical scrap rate | Applied to above subtotal | $0.94 |
| **Subtotal (direct cost per unit)** |  |  | **$24.44** |
| Allocated facility overhead (if in scope) | Per organization's standard overhead rate |  | $5.20 |
| **Total estimated unit cost** |  |  | **$29.64** |

Each line in this build draws on a specific, separately sourced input: the material price and equipment rate might come from internal procurement/ERP data (per internal data sources and systems), the loaded labor rates from HR/payroll data, and the scrap rate from historical CMMS or quality records — with each source individually documented in the assumption register, in contrast to a top-down approach that might simply apply a historical "cost per bracket" figure without this underlying visibility.

### Bottom-Up Estimating in Make-or-Buy Comparisons

Bottom-up estimating is particularly valuable for the "make" side of a make-or-buy comparison, since internal production cost is rarely available as a single clean historical figure and must typically be reconstructed from underlying labor, material, and overhead components. For the "buy" side, bottom-up estimating can also be applied when a vendor provides itemized pricing (per the structured request principles covered in vendor quotations and RFIs), allowing a genuinely parallel, component-level comparison rather than comparing a granular internal build-up against an opaque vendor headline price — directly supporting the normalization requirements for a fair comparison.

| Aspect | Make (Bottom-Up) | Buy (Bottom-Up, if Vendor Itemizes) |
| --- | --- | --- |
| Material/component cost | Estimated from procurement data or supplier quotes | Embedded in vendor's unit price (may or may not be itemized separately) |
| Labor | Estimated from internal labor hours and loaded rates | Embedded in vendor's pricing; itemization depends on vendor disclosure |
| Overhead | Allocated per organizational overhead methodology | Vendor's own overhead is embedded and typically not visible |
| Quality/rework | Estimated from internal scrap/rework historical rates | May be reflected in vendor's warranty or SLA terms rather than a separate line item |

[Inference] Full component-level bottom-up parity between make and buy alternatives is often not achievable in practice, since a vendor's internal cost structure (their own labor, overhead, and margin) is proprietary and not something a vendor will typically disclose in full; when full itemization is unavailable from the vendor, the buy-side estimate necessarily blends bottom-up elements (where itemized) with top-down elements (the vendor's aggregated remaining price), and this blended nature should be explicitly disclosed rather than presented as equally granular to the make-side build.

### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| High transparency — every input traceable to a specific source | Time- and resource-intensive relative to top-down approaches |
| Reduces reliance on a single holistic judgment, lowering exposure to optimism bias on any one figure | Requires availability of granular data at the component level, which may not exist for novel or poorly documented processes |
| Naturally aligns with the cost element list and process mapping outputs already produced earlier in the methodology | Risk of omitting a component entirely if the decomposition is incomplete, since the aggregate total only reflects what was explicitly decomposed |
| Supports strong audit trail and reproducibility, since each component is independently verifiable | Can create a false sense of precision if individual component estimates are themselves low-confidence, despite the appearance of rigor from granularity |

### Validating a Bottom-Up Estimate

Because a bottom-up build can miss components entirely (an omission error, as identified in common modeling errors) even while being internally consistent, validation should include:

- **Completeness cross-check**: comparing the decomposed component list against the master cost element list to confirm no element was left out of the bottom-up build
- **Reasonableness cross-check against a top-down estimate**: obtaining an independent, higher-level historical or analogous cost figure and confirming the bottom-up total falls within a plausible range, investigating any large discrepancy
- **Peer review of the decomposition structure**: having an independent reviewer, consistent with the model validation and peer review process, confirm that the decomposition itself is logically complete and that unit rates are appropriately sourced

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Incomplete decomposition (missing a component entirely) | Total cost is understated with no visible indication of the gap |
| Using inconsistent confidence levels across components without flagging them | Aggregate total appears uniformly reliable when it is not |
| Applying bottom-up rigor to the "make" side only, while accepting an opaque vendor total for "buy" | Reintroduces the asymmetric scrutiny bias the technique is otherwise well-suited to prevent |
| Skipping the top-down reasonableness cross-check | Misses a chance to catch a large decomposition error before the estimate is used |
| Treating a granular estimate as inherently high-confidence regardless of the reliability of individual unit rates | False precision; granularity of structure does not guarantee accuracy of inputs |

### Relationship to Downstream Stages

Each component estimate produced through bottom-up estimating should be individually documented in the assumption register with its specific source, consistent with the practices established during assumption documentation, and the overall build should be reviewed as part of model validation and peer review before being relied upon for the final comparison and interpretation of results.

**Related Topics**

- Building the Cost Element List
- Data Requirements Planning
- Analogous and Parametric Estimating
- Process Mapping and Value Stream Mapping for Cost Discovery
- Direct vs. Indirect Cost Allocation Methods
- Common Modeling Errors and Biases