## Life Cycle Costing Standards and Guidelines


### Overview

Life cycle costing standards and guidelines are the formal, published frameworks that define terminology, calculation methods, reporting structures, and procedural requirements for conducting life cycle cost (LCC) analysis. While the conceptual foundations of life cycle costing (asset life cycle stages, cost commitment/incurrence, design influence) are broadly domain-independent, the standards bodies that formalize them are largely sector-specific — construction and the built environment, defense/systems engineering, and general dependability management each maintain their own primary reference standard. Understanding which standard applies, and what it specifically requires, matters because standards define the minimum content, discounting conventions, and reporting structure that a compliant LCC study must follow, particularly in regulated or publicly funded procurement contexts.

### Primary Standards by Domain

| Standard | Domain | Scope |
| --- | --- | --- |
| ISO 15686-5 | Buildings and constructed assets | Provides requirements and guidelines for performing life-cycle cost (LCC) analyses of buildings and constructed assets and their parts, whether new or existing |
| IEC 60300-3-3 | Dependability management / general systems | Establishes a general introduction to the concept of life cycle costing and covers all applications, particularly highlighting the costs associated with the dependability of an item as part of an overall dependability management programme |
| NIST Handbook 135 | U.S. federal building/facility LCC | Provides the standard LCC methodology used by U.S. federal agencies for building- and facility-related economic analysis (referenced in guidance for public-sector capital investment decisions) |
| GAO Cost Estimating and Assessment Guide | U.S. federal program cost estimation | Provides best practices for developing, managing, and validating life cycle cost estimates for U.S. federal government programs |

**Key Points**

- ISO 15686-5 and IEC 60300-3-3 are the two most broadly cited international standards, but they serve different communities: ISO 15686-5 is written for the built-environment/facilities sector, while IEC 60300-3-3 is written from a dependability/reliability-engineering perspective applicable to any product or system.
- Neither standard is free — both are commercial publications sold by their respective standards bodies, so most organizations reference summaries, secondary literature, or licensed copies rather than freely available full texts.
- No single standard is universally mandated for TCO or LCC work outside specific regulatory or contractual contexts; the choice of which standard (if any) to follow is typically driven by industry convention, funder requirements, or contractual specification.

### ISO 15686-5:2017 — Buildings and Constructed Assets

ISO 15686-5 sits within the broader ISO 15686 series on service life planning for buildings. Its scope: it takes into account cost or cash flows — relevant costs, and income and externalities if included in the agreed scope — arising from acquisition through operation to disposal. The standard specifies that life-cycle costing typically includes a comparison between alternatives or an estimate of future costs at portfolio, project, or component level, and is performed over an agreed period of analysis, with the analysis explicitly identifying whether it covers only part of, or the entire, life cycle of the constructed asset. [standard](https://online.standard.no/en/iso-15686-5-2017)[standard](https://online.standard.no/en/iso-15686-5-2017)

**Key Points**

- The second edition was published in 2017 and was last reviewed and reconfirmed as current in 2024.
- A defining feature of this standard is the explicit requirement to state the boundary of the analysis period up front — whether the study covers the full life cycle or only a defined portion of it — which prevents ambiguity when comparing LCC studies of the same asset produced at different times or by different parties.
- The standard is structured around a construction/facilities life cycle (design, construction, operation, disposal), making its cost category definitions and worked examples most directly transferable to buildings, infrastructure, and physical facility assets rather than software or IT systems, though the underlying present-value and cost-category methodology generalizes.

### IEC 60300-3-3:2017 — Dependability Management, Life Cycle Costing

IEC 60300-3-3 is part of the IEC 60300 dependability management series, sitting under Part 3 ("Application guide"). Its scope: it establishes a general introduction to the concept of life cycle costing and covers all applications, and although costs incurred over the life cycle consist of many contributing elements, the document particularly highlights the costs associated with the dependability of an item, forming part of an overall dependability management programme as described in IEC 60300-1. Guidance is provided for use by managers, engineers, finance staff, and contractors, and is also intended to assist those who may be required to specify and commission life cycle costing activities when undertaken by others. [iec](https://webstore.iec.ch/publication/31206)[iec](https://webstore.iec.ch/publication/31206)

**Key Points**

- The current (third) edition was published in 2017. This edition cancels and replaces the second edition published in 2004 and constitutes a technical revision. [standard](https://online.standard.no/en/iec-60300-3-3-2017-ed3)
- Relative to the prior edition, the 2017 revision added a complete analysis process, made greater reference to international accounting practices, and increased its discussion of financial concepts — reflecting an evolution toward more rigorous integration with standard financial/accounting treatment of cost data. [standard](https://online.standard.no/en/iec-60300-3-3-2017-ed3)
- Because this standard is framed around dependability (reliability, maintainability, and the costs those properties drive), it is particularly relevant when maintenance and failure-related cost is a major component of total life cycle cost — for example, industrial equipment, infrastructure systems, or software systems where availability/uptime is a primary quality attribute.
- The IEC webstore listing for this standard tags it with the keyword "Total cost of ownership," reflecting the standards body's own framing of TCO as effectively synonymous with, or a specific application of, life cycle costing in this context.

### Structural Elements Common Across Standards

Despite differing scope, the major LCC standards converge on a similar structural skeleton:

```mermaid
flowchart TD
    A["Define Scope and Analysis Period (svg_diagram)"] --> B[Identify Cost Categories / Elements]
    B --> C[Select Discount Rate and Method]
    C --> D[Collect or Estimate Cost Data]
    D --> E[Compute Present Value of Life Cycle Cost]
    E --> F[Sensitivity / Uncertainty Analysis]
    F --> G[Report Results with Assumptions Documented]
```

1. **Scope and boundary definition** — explicit statement of what is included/excluded and the analysis time horizon.
2. **Cost breakdown structure** — a defined taxonomy of cost categories (echoing the general acquisition/operation/maintenance/disposal structure covered under cost taxonomy topics).
3. **Discounting methodology** — specification of how future costs are converted to present value, including the discount rate source and justification.
4. **Data quality and estimation basis** — documentation of which cost figures are actual/contracted versus estimated, and the estimation method used for the latter.
5. **Sensitivity or risk analysis** — a required or recommended step to test how results change under varying assumptions (discount rate, useful life, escalation rates).
6. **Reporting requirements** — a defined format for presenting assumptions, results, and comparisons between alternatives, intended to make studies auditable and comparable.

### Why Standards Matter for TCO Comparisons

**Key Points**

- Standards create comparability: when two competing bidders or vendors each produce a life cycle cost estimate, requiring both to follow the same standard (or at minimum, the same discounting and cost-category conventions) prevents a comparison that is biased by inconsistent methodology rather than genuine cost differences.
- Public procurement contexts frequently reference a specific standard or methodology (such as NIST Handbook 135 for U.S. federal facility economic analysis) as a contractual requirement, making standards compliance a procurement gate rather than a purely technical preference.
- Even where no standard is contractually mandated, referencing an established standard's structure lends methodological credibility to an internal TCO study and provides a ready-made checklist for completeness (ensuring, for example, that disposal costs or discounting are not omitted).

### Applying Standards Guidance in a Non-Construction, Non-Defense Context

Most published LCC standards were developed for construction/facilities or defense/systems engineering contexts, and organizations building software or IT systems — such as local government unit (LGU) information systems — do not have a directly equivalent, widely adopted standard of their own [Inference: based on the domain-specific pattern observed across ISO 15686-5, IEC 60300-3-3, and defense-oriented cost guides]. In practice, IT/software TCO studies typically borrow the general methodological skeleton above (scope definition, cost breakdown structure, discounting, sensitivity analysis, documented reporting) from these standards while substituting a software/IT-appropriate cost taxonomy for the construction- or hardware-oriented categories used in the standards' own worked examples.

### Practical Guidance

1. Identify whether a contractual or regulatory requirement mandates a specific standard (common in public infrastructure, defense, and some public-sector IT procurement) before designing a TCO/LCC study from scratch.
2. Where no standard is mandated, adopt the general structural skeleton (scope, cost breakdown, discounting, sensitivity analysis, reporting) as a completeness checklist, regardless of sector.
3. Document explicitly which standard, if any, the study follows, and note any deviations — this is itself a requirement embedded in most standards' reporting guidance and supports auditability.
4. When comparing vendor-submitted cost proposals in a procurement process, specify the discounting method, analysis period, and cost category taxonomy as part of the bid requirements, so that vendor submissions are methodologically comparable rather than each following an unstated internal convention.

**Next Steps**

- NIST Handbook 135 and Federal Life Cycle Cost Methodology
- Discounting Methodology and Discount Rate Selection in LCC Standards
- Cost Breakdown Structure Alignment with Standards-Based Reporting
- Public Procurement Requirements for Life Cycle Costing (Philippine Context)
- Sensitivity and Uncertainty Analysis Requirements Across LCC Standards
- Auditability and Documentation Requirements in Standards-Compliant TCO Studies