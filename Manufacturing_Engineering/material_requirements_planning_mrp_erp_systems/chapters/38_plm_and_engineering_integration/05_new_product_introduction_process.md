## New Product Introduction Process


### Overview

**Key Points**

- New Product Introduction (NPI) is the cross-functional process governing a product's journey from concept through first commercial production release — the process context in which PLM, engineering, and MRP/ERP data first come together for a genuinely new item, as opposed to the change-management processes (ECR/ECO/ECN) that govern modifications to an already-released product
- NPI is where PLM's design-phase capabilities and ERP/MRP's execution-phase capabilities are provisioned for the first time for a given product — item masters are created, initial BOMs and routings are established, and the sourcing/procurement infrastructure for new components is set up
- Distinct from Engineer-to-Order (ETO) order fulfillment (see prior module): NPI is typically a one-time process per new product/product line, establishing a repeatable production capability, whereas ETO order fulfillment repeats per customer order

### NPI Process Stages

While terminology and stage-gate structures vary by organization and industry (e.g., aerospace/defense NPI processes differ substantially from consumer electronics), most NPI processes follow a broadly consistent phase structure.

```mermaid
flowchart LR
    A[Concept/Ideation] --> B[Feasibility & Business Case]
    B --> C[Design & Development]
    C --> D[Prototype & Validation]
    D --> E[Pilot/Pre-Production]
    E --> F[Production Ramp]
    F --> G[Full Production Release]
    G --> H[Post-Launch Review]
```

#### Stage-Gate Governance

Most mature NPI processes use a stage-gate model, where each phase transition requires formal review and sign-off before proceeding:

- **Gate reviews** — cross-functional checkpoints (typically involving engineering, manufacturing, quality, procurement, finance, and sales/marketing) evaluating whether the product is ready to proceed to the next phase
- **Gate criteria** — each gate has defined exit criteria (e.g., "Design Freeze" gate requires the EBOM to be locked and released in PLM; "Production Readiness" gate requires MBOM validated in ERP, routings established, and supplier PPAP/first-article approvals complete)
- **Kill/hold decisions** — a properly functioning stage-gate process allows a product to be cancelled or held at any gate if criteria aren't met, not just advanced

### PLM's Role Across NPI Stages

- **Concept/Design phase** — CAD models and initial EBOM structure are authored and version-controlled in PDM/PLM (see earlier modules); design iterations occur with full revision history before any data reaches ERP
- **Design freeze** — a critical NPI milestone where the EBOM is released in PLM, triggering the first EBOM-to-MBOM transformation into ERP for the new product (rather than an incremental ECO-driven update to an existing product, as discussed in the engineering change workflow module)
- **Prototype/validation tracking** — PLM often tracks prototype build configurations and validation/test results, which may differ from the final production configuration; this requires the same effectivity-and-revision discipline used for post-launch changes, applied here to pre-production iterations

### ERP/MRP's Role Across NPI Stages

#### Item Master and BOM Provisioning

- **New item creation** — every new component, subassembly, and finished good introduced by the NPI must receive an ERP item master record with planning-relevant attributes (lead time, make/buy designation, sourcing, unit of measure, initial standard cost) that PLM does not natively manage
- **Initial MBOM and routing creation** — the first MBOM for the new product is established from the released EBOM (via the transformation process detailed in earlier modules), and manufacturing routings (operation sequences, work centers, standard times) are created for the first time, since a genuinely new product has no prior routing history to draw from
- **Make/buy analysis** — for each new component, a sourcing decision (manufacture in-house vs. procure) must be made and reflected in the item master, driving whether MRP will generate planned production orders or planned purchase orders for that item

#### New Supplier and Sourcing Setup

- **Supplier qualification** — new components often require qualifying new suppliers or qualifying an existing supplier for a new part, which is a procurement/quality process that must complete before ERP can reliably plan procurement lead times
- **PPAP/first article approval** — in regulated or quality-critical manufacturing (automotive, aerospace, medical device), Production Part Approval Process (PPAP) or equivalent first-article inspection must be completed and documented before a part is authorized for production use; this gate is often a formal NPI stage-gate criterion
- **Initial lead time and cost estimation** — for genuinely new parts, ERP lead time and standard cost fields are initially populated from supplier quotes/engineering estimates rather than historical transaction data (which doesn't yet exist), and are typically flagged for review/update once actual production history accumulates

### Pilot Production and MRP Validation

The pilot/pre-production phase is where MRP planning logic for the new product is first exercised at meaningful volume, surfacing issues that pure PLM/design-phase review cannot.

```mermaid
sequenceDiagram
    participant PLM as PLM (Released EBOM)
    participant ERP as ERP (Item Master/MBOM)
    participant MRP as MRP Engine
    participant Proc as Procurement
    participant Mfg as Manufacturing
    PLM->>ERP: Design freeze - EBOM released
    ERP->>ERP: Create item masters, initial MBOM, routings
    ERP->>MRP: Pilot production order released
    MRP->>MRP: Explode BOM, calculate net requirements
    MRP->>Proc: Generate purchase requisitions for new components
    Proc->>Proc: Supplier qualification, PPAP, initial POs
    Proc-->>MRP: Component receipt confirmation
    MRP->>Mfg: Release pilot work order
    Mfg-->>ERP: Actual times, yield, scrap feedback
    ERP->>ERP: Refine routing standards, cost estimates
```

**Example**

A new electronic assembly enters pilot production. The initial MRP run against the newly created MBOM reveals that a component's actual supplier lead time (12 weeks, confirmed during supplier qualification) is significantly longer than the estimate used during design (4 weeks, an engineering placeholder). This surfaces as an MRP exception message flagging a shortage against the planned pilot build date, prompting the NPI team to either adjust the pilot schedule or expedite the initial procurement — a class of issue that only becomes visible once the product's data exists in ERP/MRP and is run through actual planning logic, not during CAD/PLM-only review.

### Cross-Functional Data Handoffs

| Handoff | From | To | Key Data |
| --- | --- | --- | --- |
| Design freeze | Engineering/PLM | Manufacturing/ERP | Released EBOM, drawings, specifications |
| Sourcing decision | Engineering | Procurement | Make/buy designation, supplier candidates |
| Routing definition | Manufacturing Engineering | ERP | Operation sequence, work centers, standard times |
| Quality requirements | Quality | ERP/Procurement | Inspection plans, PPAP requirements, control plans |
| Cost baseline | Finance | ERP | Initial standard cost, cost rollup validation |
| Launch readiness | Cross-functional gate review | Production | Go/no-go for full production release |

### Production Ramp and Standard Cost Transition

- **From estimated to actual costing** — pilot and early ramp production typically operates against engineering-estimated standard costs; as actual labor times, scrap rates, and yield data accumulate, standard costs are revised to reflect real production performance, and this transition point should be explicitly managed rather than left as an ERP standard cost record that silently remains stale
- **Routing refinement** — initial routings created during design freeze are often revised based on pilot-phase learnings (actual cycle times, discovered quality checkpoints, rework loops), requiring the same engineering change discipline (ECO) applied to production products, even though the product hasn't yet reached full commercial release
- **Capacity planning integration** — as the product moves toward full production release, its routing/work center requirements must be incorporated into overall facility capacity planning (rough-cut capacity planning and finite scheduling), potentially competing with existing product demand for shared work centers

### Common Failure Modes

- **Premature ERP data creation**: creating "final" item masters, costs, and BOMs in ERP before design is genuinely stable leads to churn — repeated corrections to transactional data that may already have associated purchase orders or work orders against it; many organizations use a distinct "prototype" or "engineering" item status in ERP to segregate pre-freeze data from production-committed data
- **Incomplete supplier qualification before production commitment**: MRP will happily generate purchase requisitions and plan against a new item's stated lead time regardless of whether the supplier has actually been qualified; a gap between "item exists in ERP" and "item is genuinely sourceable" is a common source of pilot-phase schedule disruption
- **Routing/cost data treated as an afterthought**: because PLM's traditional focus is design data, organizations sometimes under-invest in the manufacturing engineering effort required to establish quality routings and realistic standard times during NPI, resulting in poor initial MRP/capacity planning accuracy that isn't corrected until well into production [Inference: this is a commonly cited practical risk in NPI process literature, though its prevalence varies by organizational manufacturing engineering maturity]
- **Gate criteria not actually enforced**: a stage-gate process with defined criteria that are routinely waived under schedule pressure provides limited real protection against the failure modes above; the process's value depends on genuine enforcement, not just documented existence

### Implementation Considerations

- **Defined data ownership by NPI stage**: which system (PLM vs. ERP) is authoritative for a given piece of data shifts across NPI stages — PLM is authoritative pre-freeze, ERP becomes authoritative for planning/execution data post-freeze — and this transition should be an explicit, governed event (the design freeze gate) rather than an ambiguous gradual handoff
- **Segregating pre-production and production data in ERP**: using distinct item statuses, BOM statuses, or even separate "engineering" vs. "production" organizational contexts within ERP helps prevent premature commitment to unstable data while still allowing early MRP/procurement activity needed for long-lead-time components
- **Early MRP exercise is a validation tool, not just an execution step**: deliberately running pilot-scale orders through the full MRP/procurement/routing cycle before full production commitment (as in the example above) surfaces data and lead-time issues far earlier and more cheaply than discovering them during full-rate production
- **NPI process must accommodate long-lead-time procurement**: for components with lead times that exceed the design-to-production timeline, procurement commitments sometimes must begin before design freeze is fully complete, requiring a risk-managed exception process rather than a strict sequential handoff

### Related Topics

- PLM and PDM Fundamentals
- EBOM-to-MBOM Transformation Rules
- Engineering Change Workflow Between PLM and ERP
- Supplier Qualification and PPAP Processes
- Standard Costing and Cost Rollup
- Rough-Cut Capacity Planning
- Engineer-to-Order Project Planning