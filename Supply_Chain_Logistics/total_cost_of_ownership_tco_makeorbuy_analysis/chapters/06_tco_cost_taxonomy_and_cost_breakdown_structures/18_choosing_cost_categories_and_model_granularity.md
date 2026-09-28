## Choosing Cost Categories and Model Granularity

### Overview

Choosing cost categories and model granularity is the design step in a Total Cost of Ownership (TCO) analysis where the analyst decides what buckets of cost to track and how finely to subdivide them. This step occurs after scoping the analysis boundary and before data collection, since the taxonomy chosen determines what data must be gathered, how comparable the final model is across alternatives, and how much analytical effort the exercise will require.

### Why Granularity Choice Matters

**Key Points**

- Granularity is a trade-off between analytical precision and model maintainability, not a fixed standard.
- Too coarse a taxonomy hides material cost drivers inside aggregate buckets, weakening the model's ability to explain *why* one alternative costs more.
- Too fine a taxonomy multiplies data-collection burden, increases the surface area for estimation error, and can produce false precision — the appearance of accuracy that the underlying data does not support.
- The correct granularity is the coarsest level of detail that still separates costs by (a) who bears them, (b) when they occur, and (c) how they behave under scaling or usage changes.

### Standard Cost Category Taxonomy

Most TCO frameworks converge on a small set of top-level categories, subdivided as needed. A commonly used structure:

1. **Acquisition costs** — one-time costs to obtain the asset or system (purchase price, licensing fees, initial hardware, procurement overhead)
2. **Implementation/deployment costs** — one-time costs to make the asset operational (installation, configuration, data migration, integration, initial training)
3. **Operating costs** — recurring costs to run the asset (subscription fees, utilities, consumables, hosting)
4. **Maintenance and support costs** — recurring costs to keep the asset functioning (patches, repairs, support contracts, spare parts)
5. **Personnel costs** — labor associated with operating, administering, or supporting the asset, whether internal staff time or contracted labor
6. **Downtime and opportunity costs** — costs from unavailability, degraded performance, or the value of alternatives foregone
7. **Disposal/decommissioning costs** — end-of-life costs (data destruction, contract termination penalties, asset disposal, migration to a successor system)

**Example**

For a Philippine local government unit (LGU) evaluating a document management system (DMS), a first-pass taxonomy might look like:

| Category | Included Cost Elements |
| --- | --- |
| Acquisition | Software license or one-time purchase, initial server hardware |
| Implementation | Data migration from paper/legacy records, configuration, integration with existing systems |
| Operating | Cloud hosting fees, internet bandwidth, storage costs |
| Maintenance/Support | Vendor support contract, annual patching |
| Personnel | IT staff time for administration, records officer training hours |
| Downtime/Opportunity | Estimated cost of service delays during system outages |
| Disposal | Data archival costs if the system is replaced in 5 years |

### Dimensions Along Which to Subdivide

Beyond the top-level categories, granularity decisions typically apply along four axes:

- **Cost behavior**: fixed vs. variable vs. semi-variable (step) costs. This distinction matters because it determines how a cost responds to changes in volume — e.g., number of users, transactions, or records processed.
- **Cost timing**: capital expenditure (CapEx) vs. operating expenditure (OpEx). This distinction is often required separately from the behavioral split because it affects budgeting cycles and, in public-sector contexts, which funding source or appropriation line applies.
- **Cost ownership**: internal (borne directly by the acquiring organization) vs. external (borne by a vendor, but potentially passed through in pricing) vs. hidden/indirect (borne by adjacent stakeholders, such as end-user time cost).
- **Cost certainty**: known/contracted costs vs. estimated/probabilistic costs. Higher-uncertainty cost elements are often modeled with a range or distribution rather than a point estimate.

### A Granularity Decision Framework

**Key Points**

A practical rule for deciding whether to split a cost bucket further:

$$\text{Split if: } \Delta C_{ij} > \theta \quad \text{AND} \quad \text{driver}_i \neq \text{driver}_j$$

Where $\Delta C_{ij}$ is the magnitude of cost difference between sub-elements $i$ and $j$ within a candidate bucket, and $\theta$ is a materiality threshold set relative to total TCO (commonly 3-5% of total estimated TCO, though this is a convention rather than a fixed rule [Inference]). If two cost elements are driven by the same underlying variable (e.g., both scale linearly with user count) and are similar in magnitude, they can usually be merged into a single line item without losing decision-relevant information. If they diverge in either magnitude or driver, they should be split.

**Example**

Suppose "software costs" is a candidate single line item, but it actually contains a flat annual license fee (fixed, contracted, OpEx) and a per-transaction API fee (variable, estimated, OpEx). Because these two sub-elements have different cost behavior (fixed vs. variable) and different certainty levels (contracted vs. estimated), the framework above indicates they should be split into separate line items even though both fall under "software."

### Cost Breakdown Structure (CBS) Representation

A Cost Breakdown Structure is the hierarchical decomposition of the chosen categories, analogous to a Work Breakdown Structure (WBS) in project management. It is typically presented as a tree, with the total TCO at the root and successive levels representing categories, subcategories, and individual cost line items.

```mermaid
flowchart TD
    TCO["Total Cost of Ownership (svg_diagram)"]
    TCO --> ACQ[Acquisition]
    TCO --> IMP[Implementation]
    TCO --> OPS[Operating]
    TCO --> MNT[Maintenance/Support]
    TCO --> PER[Personnel]
    TCO --> DWN[Downtime/Opportunity]
    TCO --> DIS[Disposal]

    ACQ --> ACQ1[License/Purchase Price]
    ACQ --> ACQ2[Initial Hardware]

    OPS --> OPS1[Hosting - Fixed]
    OPS --> OPS2[API/Transaction Fees - Variable]

    PER --> PER1[Internal IT Admin Hours]
    PER --> PER2[End-User Training Time]
```

### Common Granularity Pitfalls

- **Double counting**: allocating the same cost to two categories (e.g., counting a support contract under both "operating" and "maintenance") inflates TCO and misrepresents the cost driver.
- **Orphaned costs**: costs that don't cleanly fit a defined category get dropped from the model entirely rather than assigned to a residual/"other" bucket, understating TCO.
- **Inconsistent granularity across alternatives**: when comparing Alternative A and Alternative B, applying finer granularity to one than the other (often because more data is available for the option under closer scrutiny) biases the comparison in favor of whichever alternative was modeled coarsely, since coarse modeling tends to omit smaller cost elements.
- **Granularity mismatched to data availability**: designing a taxonomy that requires cost data at a level of detail the organization does not track (e.g., per-transaction utility costs) produces line items that must be estimated with low confidence, undermining the credibility of an otherwise precise-looking model.

### Practical Process for Setting Granularity

1. Start from a standard reference taxonomy (such as the seven-category structure above) as the initial default.
2. Identify the decision the TCO analysis is meant to support (e.g., build vs. buy, vendor A vs. vendor B) and split only the categories where the alternatives are expected to differ materially.
3. Check data availability for each candidate line item before finalizing; collapse items that cannot be estimated with reasonable confidence into a broader bucket with an explicit note on composition.
4. Apply the same granularity consistently across every alternative being compared.
5. Revisit granularity once preliminary data is collected — if a bucket turns out to dominate total cost, consider subdividing it further; if a bucket turns out to be immaterial, consider collapsing it.

**Next Steps**

- Cost Driver Identification and Cost Estimation Relationships (CERs)
- Fixed vs. Variable Cost Classification in Multi-Year TCO Models
- CapEx vs. OpEx Treatment and Its Effect on Public-Sector Budgeting
- Handling Hidden and Indirect Costs (End-User Time, Opportunity Cost)
- Sensitivity Analysis on Cost Breakdown Structure Assumptions
- Aligning Cost Breakdown Structures Across Build vs. Buy Alternatives