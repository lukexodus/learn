## BOM Purpose and Data Elements


### Definition and Purpose

A Bill of Materials (BOM) is a structured, hierarchical record defining every component, subassembly, and raw material required to manufacture a parent item, along with the quantity of each required per unit of the parent. The BOM is the foundational master data structure that enables Material Requirements Planning (MRP) to explode a schedule of parent-item demand (from the Master Production Schedule) into the corresponding time-phased requirements for every dependent component throughout the product structure. Without an accurate BOM, MRP has no basis for calculating what materials to plan, in what quantities, or at what levels of the product structure they are consumed.

Beyond MRP explosion, the BOM serves multiple organizational functions simultaneously: it is the engineering record of product design (in its "engineering BOM" form), the manufacturing record of how a product is actually built (in its "manufacturing BOM" form), the costing basis for calculating standard product cost, and the configuration reference for service, warranty, and spare parts management.

### Core Purposes of the BOM

```mermaid
flowchart TD
    A[Bill of Materials] --> B[MRP Explosion: Drives Component Requirements]
    A --> C[Product Costing: Rolls Up Material Cost]
    A --> D[Engineering Record: Design Structure and Revision Control]
    A --> E[Manufacturing Record: Actual Build Sequence and Routing Reference]
    A --> F[Service/Spares Reference: Configuration and Replacement Parts]
```

**Key Points**

- **MRP Explosion Driver**: Each MPS or planned order for a parent item is exploded through its BOM to generate gross requirements for every child component, offset by the component's lead time — this is the single most operationally critical function of the BOM within the manufacturing planning and control system.
- **Product Costing**: Standard cost rollup calculations aggregate the cost of every component (multiplied by its required quantity) plus labor and overhead to determine the total standard cost of the parent item — an accurate BOM is a prerequisite for accurate standard costing.
- **Engineering Change Control**: The BOM serves as the formal, revision-controlled record of product design, ensuring that engineering changes (new component substitutions, quantity changes, design revisions) are captured, dated, and traceable.
- **Configuration and Service Reference**: For after-sales service, warranty claims, and spare parts ordering, the BOM (often an "as-built" or "as-maintained" variant) identifies exactly which components are present in a specific unit, particularly important when multiple product revisions or configurations have been produced over time.

### Core BOM Data Elements

**Key Points**

- **Parent Item Number**: The unique identifier of the item being defined by the BOM (the item that "contains" the components listed below it).
- **Component Item Number**: The unique identifier of each child item (raw material, purchased part, or manufactured subassembly) consumed by the parent.
- **Quantity Per**: The number of units of the component required to produce one unit of the parent — the core multiplier used in MRP explosion calculations.
- **Unit of Measure (UOM)**: The unit in which the component quantity is expressed (each, kilogram, meter, liter), which may differ from the parent item's own UOM and must be reconciled during explosion and costing calculations.
- **BOM Level/Position**: The relative position of the component within the overall product structure hierarchy, used to determine explosion sequence and low-level coding (discussed further in dedicated BOM structure topics).
- **Effectivity Dates**: The date range during which a specific component/quantity relationship is valid — critical for managing engineering changes, phase-ins, and phase-outs without disrupting historical production records.
- **Scrap/Yield Factor**: An adjustment factor accounting for expected material loss during production (scrap percentage) or process yield, inflating the gross component requirement beyond the theoretical "quantity per" to account for real-world production loss.
- **Reference Designator / Find Number**: In more detailed BOMs (particularly electronics/PCB assembly), an identifier indicating the specific physical location or position where a component is used, useful for assembly instructions and design documentation.

### Example BOM Record Structure

| Field | Example Value |
| --- | --- |
| Parent Item | FG-1000 (Finished Widget Assembly) |
| Component Item | RM-2050 (Steel Bracket) |
| Quantity Per | 2 |
| Unit of Measure | EA |
| BOM Level | 1 |
| Effectivity Start Date | 2026-01-01 |
| Effectivity End Date | (open / no end date) |
| Scrap Factor | 2% |
| Reference Designator | N/A (mechanical assembly) |

### Simplified Example: Multi-Level BOM Data

| Level | Parent | Component | Qty Per | UOM |
| --- | --- | --- | --- | --- |
| 0 | — | FG-1000 (Finished Widget) | — | EA |
| 1 | FG-1000 | SA-500 (Motor Subassembly) | 1 | EA |
| 1 | FG-1000 | RM-2050 (Steel Bracket) | 2 | EA |
| 1 | FG-1000 | PK-100 (Packaging Kit) | 1 | EA |
| 2 | SA-500 | RM-3010 (Motor Housing) | 1 | EA |
| 2 | SA-500 | RM-3020 (Winding Wire) | 0.5 | kg |

```mermaid
flowchart TD
    A[FG-1000: Finished Widget] --> B[SA-500: Motor Subassembly - Qty 1]
    A --> C[RM-2050: Steel Bracket - Qty 2]
    A --> D[PK-100: Packaging Kit - Qty 1]
    B --> E[RM-3010: Motor Housing - Qty 1]
    B --> F[RM-3020: Winding Wire - Qty 0.5 kg]
```

### The Quantity-Per Calculation in Explosion Logic

When a parent item's requirement is exploded through the BOM, the gross component requirement is calculated as:

$$GrossRequirement_{component} = ParentRequirement \times QuantityPer \times (1 + ScrapFactor)$$

**Example**: If the MPS calls for 100 units of FG-1000, and the Steel Bracket (RM-2050) has a Quantity Per of 2 and a scrap factor of 2%:

$$GrossRequirement_{RM-2050} = 100 \times 2 \times (1 + 0.02) = 204\ units$$

This calculation is repeated at every level of the BOM as MRP explodes downward through the full product structure, with each level's output becoming the next level's input requirement (offset by lead time).

### Types of BOMs by Function

| BOM Type | Primary Purpose | Typical Owner |
| --- | --- | --- |
| Engineering BOM (EBOM) | Reflects the product as designed; organized by functional/design logic | Engineering/R&D |
| Manufacturing BOM (MBOM) | Reflects the product as actually built; organized by assembly sequence | Manufacturing Engineering |
| Planning BOM (Super BOM) | Artificial structure for forecasting/scheduling at option level | Demand/Master Scheduling |
| Costed BOM | Includes cost data at each level for standard cost rollup | Finance/Cost Accounting |
| As-Built/As-Maintained BOM | Records exact components in a specific serialized unit for service | Service/Quality |

[Inference: the degree of formal separation between EBOM and MBOM in a given organization's systems varies significantly — some companies maintain fully distinct EBOM and MBOM structures with formal engineering-to-manufacturing translation processes, while others maintain a single unified BOM structure, particularly in less complex manufacturing environments]

### Common Pitfalls

- **Inaccurate quantity-per data**: Since quantity-per is the direct multiplier in MRP explosion, even small errors compound significantly at higher production volumes and across multiple BOM levels, producing systematically incorrect component requirements.
- **Missing or incorrect scrap factors**: Omitting realistic scrap/yield adjustments causes MRP to consistently under-plan component requirements, leading to chronic shortages that appear as execution problems but actually originate in BOM data quality.
- **Uncontrolled effectivity dating**: Failing to properly date-effective component changes can cause MRP to plan against an outdated component version, or conversely, to prematurely plan against a new component before it is actually available or approved.
- **Divergence between engineering and manufacturing BOMs without reconciliation**: When EBOM and MBOM are maintained separately without a disciplined translation/reconciliation process, discrepancies between "as designed" and "as actually planned/built" can accumulate silently, undermining both engineering change control and manufacturing accuracy.
- **Treating the BOM as static**: BOMs require ongoing maintenance as components are substituted, costs change, or engineering revisions occur — treating the BOM as a one-time setup rather than a continuously governed master data asset leads to accuracy decay over time, directly paralleling the master data governance concerns discussed for S&OP/IBP systems.

**Conclusion**

The Bill of Materials is the foundational structural master data record connecting product design to manufacturing execution, costing, and service support — with its core data elements (parent-component relationships, quantity-per, UOM, effectivity, and scrap factors) providing the essential inputs that MRP explosion logic depends on to translate a master schedule into an accurate, actionable material plan.

### Related Topics

- BOM Levels and Low-Level Coding
- Planning Bills and Two Level Master Scheduling
- Material Requirements Planning (MRP) Explosion Logic
- Engineering Change Management and BOM Effectivity
- Standard Cost Rollup Methodology
- Order Policies and Lot Sizing in the MPS