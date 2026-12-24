## Cost Commitment and Cost Incurrence Curves

### Overview

Cost commitment and cost incurrence curves are a conceptual model in life cycle costing that distinguishes between the point at which a decision *locks in* a future cost and the point at which that cost is actually *paid*. The core insight is that these two curves diverge sharply across the asset life cycle: a large share of total life cycle cost is committed very early — during Concept/Planning and design — even though the corresponding cash is not incurred (spent) until much later, often during Operation and Maintenance. This asymmetry is one of the central arguments for performing life cycle costing and TCO analysis early in a project, rather than deferring cost analysis until detailed design or procurement.

### The Two Curves Defined

- **Cost commitment curve**: tracks the cumulative percentage of total life cycle cost that has been *locked in* by decisions made up to a given point in time. A decision "commits" cost when it constrains the feasible design, technology, or operating model space such that later stages cannot avoid the resulting cost without significant rework.
- **Cost incurrence curve**: tracks the cumulative percentage of total life cycle cost that has actually been *spent* (recognized as an expenditure or cash outflow) up to a given point in time.

**Key Points**

- The commitment curve rises steeply early in the life cycle and flattens out well before the incurrence curve does.
- The incurrence curve rises slowly at first (reflecting only planning and design labor costs), accelerates during acquisition and implementation, and continues rising gradually through the Operation and Maintenance stage.
- The area between the two curves at any point in time represents cost that is already "locked in" but not yet spent — this is the portion of future spending that current decisions have already made unavoidable.

### Canonical Shape

A widely cited figure in life cycle costing literature (originating from studies of engineering design and construction projects, frequently attributed to work by Dell'Isola and others in the building/construction LCC tradition) holds that on the order of 70-80% of total life cycle cost is committed by decisions made during the Concept/Planning and early design stages, while less than 20% of total cost has actually been incurred by that same point [Unverified — this specific percentage range is a widely cited heuristic rather than a universal empirical constant, and the exact split varies by asset class, industry, and project].

```mermaid
flowchart TD
    subgraph Curves["Cost Commitment vs Incurrence Over Time (svg_diagram)"]
    direction LR
    A["Concept/Planning"] --> B["Acquisition"] --> C["Implementation"] --> D["Operation & Maintenance"] --> E["Disposal"]
    end
```

The relationship is more naturally shown as an XY chart; represented in tabular form across life cycle stages:

| Stage | Cumulative % Committed (illustrative) | Cumulative % Incurred (illustrative) |
| --- | --- | --- |
| Concept/Planning | ~70% | ~2% |
| Acquisition/Procurement | ~85% | ~15% |
| Implementation | ~95% | ~35% |
| Operation and Maintenance | ~99% | ~90% |
| Disposal | 100% | 100% |

These figures are illustrative rather than derived from a specific dataset [Speculation flagged: illustrative only] — the qualitative shape (commitment leads incurrence, with the gap widest early and converging to zero at disposal) is the durable takeaway, not the specific percentages.

### Why the Gap Exists

The commitment curve outpaces the incurrence curve because early decisions constrain downstream options through mechanisms such as:

- **Technology and architecture selection**: choosing a database engine, a cloud provider, or a construction material commits the project to that ecosystem's ongoing licensing, hosting, or maintenance cost structure, even though those costs will not be paid for years.
- **Interoperability and integration decisions**: once a system is designed to integrate with a specific set of external systems (e.g., a national ID system or an existing LGU records database), the maintenance cost of preserving that integration is committed at design time.
- **Regulatory and compliance commitments**: a design that must meet a specific data-retention or auditability standard commits future compliance-related operating costs (e.g., recurring audit fees) at the point the design is approved.
- **Contractual lock-in**: signing a multi-year support or licensing contract commits the corresponding operating expenditure even though the invoices are issued and paid incrementally over the contract term.

### Practical Implications for TCO and LCC Analysis

**Key Points**

- Because the majority of cost is committed early, TCO/LCC analysis performed *before or during* Concept/Planning has the highest leverage: it can still influence architecture and design choices that determine the bulk of future cost.
- TCO analysis performed *after* acquisition or implementation is largely a monitoring or comparison exercise (e.g., for a build-vs-buy decision when replacing an existing system) rather than a cost-avoidance exercise, since most of the cost structure is already locked in.
- This is the underlying rationale for design-stage cost reviews, value engineering, and early architecture trade studies: they intervene while the commitment curve still has room to be reshaped.
- A corollary is that the cost of changing a decision rises over the life cycle even as the marginal ability to reduce total cost falls — a pattern sometimes summarized as "the cost of change increases while the opportunity to reduce cost decreases."

### Example: DMS Architecture Decision

Consider a decision made during the Concept/Planning stage of a document management system project: whether to build a custom system in-house or adopt a commercial off-the-shelf (COTS) platform.

- At the moment this decision is made, essentially no acquisition or operating cost has yet been incurred — the incurrence curve is near zero.
- However, the decision immediately commits a large share of future licensing costs (if COTS), or future in-house maintenance and staffing costs (if custom-built), along with the associated integration approach, data model, and hosting requirements.
- If, two years into Operation and Maintenance, the LGU discovers the chosen platform cannot scale to additional municipal offices, reversing the original build-or-buy decision at that point requires re-incurring most of the Acquisition and Implementation costs a second time — illustrating why the commitment made at Concept/Planning had already fixed the great majority of total life cycle cost, long before it was paid.

### Modeling and Decision-Timing Guidance

1. Perform TCO/LCC analysis as early as possible in the Concept/Planning stage, when the commitment curve has the most remaining slack.
2. Treat each major design or architecture decision as a checkpoint: explicitly ask what future cost categories it commits, not only what it costs to implement immediately.
3. Where uncertainty is high, prefer design decisions that keep the commitment curve flatter for longer (e.g., modular architectures, avoiding long-term vendor lock-in) even if they carry a modest cost premium at acquisition, since they preserve the ability to correct course before further cost is committed.
4. Recognize that late-stage TCO analysis (post-implementation) primarily supports "repair, replace, or retire" decisions rather than "avoid this cost" decisions, since the cost commitment has already been made.

**Next Steps**

- Value Engineering and Design-Stage Cost Reduction Techniques
- Vendor Lock-In as a Committed Cost Category
- Discounting Future Costs and Net Present Value in Life Cycle Costing
- Sunk Cost Recognition in Replace-vs-Retain Decisions
- Modular Architecture Trade-offs for Preserving Design Flexibility