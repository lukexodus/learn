## MRP for Co-Products and By-Products


### Overview

Co-products and by-products arise whenever a single production process yields more than one distinguishable output from the same input materials and operations. This breaks the standard MRP assumption of a one-to-one relationship between a production order and a single output material, requiring specialized bill of material (BOM) structures, cost allocation logic, and net requirements handling. MRP must plan not just the primary output but also ensure that co-outputs are properly accounted for, valued, and — where they have independent demand — planned in their own right.

### Key Points

- A **co-product** is an output of significant, independently planned value that the production process is deliberately run to produce (e.g., gasoline and diesel from crude oil refining).
- A **by-product** is a secondary output of comparatively minor value that arises incidentally from producing the main product (e.g., sawdust from lumber milling, whey from cheese production).
- The distinction is economic and operational, not purely physical — the same substance could be a co-product in one industry and a by-product in another depending on whether it is separately marketed and planned.
- Both require deviation from the standard single-output BOM/routing structure, typically via a **joint production BOM** with multiple output items and a **cost allocation/apportionment structure**.

### Core Concepts

#### 1. Joint Production BOM Structure

A standard BOM has one header material (the thing being produced) and multiple component lines (inputs consumed). A **co-product/by-product BOM** modifies this by allowing **multiple output materials** on a single production order, each with:

- An **item category** distinguishing it as a co-product, by-product, or the primary/lead product.
- A **quantity relationship** to the primary product (fixed ratio or variable, depending on process yield variability).
- A **cost apportionment percentage** or **value allocation basis** determining how the total production order cost is split among the outputs.

```mermaid
flowchart TD
    Input[Raw Material Input] --> Process[Joint Production Process]
    Process --> Primary[Primary Product - 60% cost allocation]
    Process --> CoProduct[Co-Product A - 30% cost allocation]
    Process --> ByProduct[By-Product B - 10% cost allocation, minor value]
```

#### 2. MRP Treatment: Co-Products

Co-products, because they carry independently planned demand, are handled by MRP in one of two primary ways:

- **Coupled production**: MRP recognizes that producing X units of the primary product automatically yields a fixed ratio of the co-product, and nets the co-product's independent demand against this automatically generated supply. If co-product supply from primary-product runs is insufficient to meet co-product demand, MRP may need to trigger *additional* primary-product production runs specifically to generate more co-product — even if the primary product itself doesn't need more.
- **Independent netting with linkage**: The co-product is carried as its own planned/independent demand in MRP, but its receipt is tied to the joint production order of the primary product rather than a dedicated single-output order.

$$\text{RequiredPrimaryProductionQty} = \max\left(\text{NetRequirement}_{\text{primary}},\ \frac{\text{NetRequirement}_{\text{co-product}}}{\text{YieldRatio}_{\text{co-product}}}\right)$$

This reflects that if co-product demand is the binding constraint, MRP must plan enough primary-product production runs to generate sufficient co-product, even beyond what the primary product itself requires — a scenario that classical single-output MRP logic cannot represent.

#### 3. MRP Treatment: By-Products

By-products are typically **not independently planned** by MRP in the same forward-looking sense as co-products, because their generation is incidental and their value is comparatively minor:

- A **negative component quantity** approach is common: the by-product is modeled as a component line on the BOM with a *negative* quantity, meaning that instead of being consumed, it is generated and posted as a **goods receipt** back into inventory automatically upon order confirmation.
- MRP generally does not generate demand-driven planned orders for the by-product; rather, its expected quantity of on-hand stock is simply incremented as a side effect of primary-product production confirmation.
- If the by-product does have some downstream demand (e.g., sawdust is sold to a pellet manufacturer or consumed internally in another process), it is netted as available stock/scheduled receipt in whatever process consumes it, but the *supply side* is driven by primary production volume, not by its own demand forecast.

#### 4. Cost Allocation Approaches

Because joint production costs cannot be traced to a single output, standard costing methods apportion the total production order cost across outputs:

| Method | Basis | Typical Application |
| --- | --- | --- |
| Physical/Volume Basis | Allocate cost by relative physical quantity or weight of each output | Simple, but ignores relative market value |
| Relative Sales Value (Market Value) Method | Allocate cost proportional to each output's sales value at the split-off point | Most common for co-products with distinct market prices |
| Net Realizable Value (NRV) Method | Allocate cost based on final sales value minus any further processing costs needed after split-off | Used when outputs require additional processing before sale |
| By-Product "Cost Reduction" Method | By-product is valued at estimated net realizable value, and this value is *credited back* against the primary product's cost, rather than allocated as its own cost pool | Standard treatment for minor by-products |

$$\text{CostAllocated}_{\text{output}_i} = \text{TotalJointCost} \times \frac{\text{SalesValue}_i}{\sum_{j} \text{SalesValue}_j}$$

#### 5. Yield Variability and Process-Industry Considerations

In process manufacturing (chemicals, food, refining), the ratio of primary product to co-/by-products is often not perfectly fixed but varies with:

- Input material quality/grade
- Process conditions (temperature, pressure, catalyst age)
- Batch-specific variability

Advanced planning in these industries frequently uses **variable-yield BOMs** (sometimes called "process orders" or "recipes" rather than discrete BOMs), where output quantities are formula-driven or subject to a yield percentage that may be re-estimated based on historical actuals, rather than a fixed BOM ratio. [Inference] This is a materially more complex planning problem than fixed-ratio co-production and is typically addressed by dedicated process-industry planning tools (e.g., SAP PP-PI, Aspen Plant Scheduler) layered atop or alongside core MRP.

### Example

**Scenario**: A dairy processor runs a production order to make 1,000 liters of cheese from raw milk, which also yields whey as a by-product and cream as a co-product.

1. The joint production BOM/recipe specifies: 10,000 liters raw milk input → 1,000 kg cheese (primary), 500 liters cream (co-product, separately sold), 8,000 liters whey (by-product, sold in bulk at low value to animal feed processors).
2. MRP has an independent sales forecast for cream (500 liters/week) and for cheese (1,000 kg/week). Since both derive from the same joint process at a fixed ratio, MRP determines the required raw milk input based on whichever output has the higher *implied* production requirement: if cream demand were to spike to 750 liters/week while cheese demand stays flat, MRP would need to schedule additional joint production runs to satisfy cream demand — generating excess cheese as an unavoidable consequence.
3. Whey, as a by-product, is not independently forecast. Its expected supply (8,000 liters per production run) is automatically posted as a goods receipt upon order confirmation, valued at its net realizable value, which is credited back against the cost of the cheese and cream. If whey happens to be needed downstream (e.g., an internal process converts whey to protein powder), that process treats whey as available stock, netting against whatever whey has been generated by confirmed cheese production orders — it does not trigger its own upstream planned order for "more whey."

### Common Pitfalls

- **Treating a co-product as if it were independently produceable**: If MRP planning parameters incorrectly allow a co-product to generate its own dedicated planned order (as though it had its own BOM), the system may propose production that doesn't reflect the true joint-production constraint, leading to infeasible plans.
- **Ignoring binding co-product constraints**: Focusing MRP purely on the primary product's net requirement while ignoring co-product demand can result in under-producing the joint process relative to co-product need, causing chronic co-product shortages despite adequate primary-product supply.
- **Misclassifying a by-product as scrap**: By-products have recoverable value and should be posted to inventory at a net realizable value; true scrap is typically disposed of at a cost. Conflating the two distorts both inventory valuation and production order cost variance reporting.
- **Fixed-ratio assumptions in variable-yield processes**: Applying a rigid BOM ratio when actual yields vary batch-to-batch causes systematic planning error; process industries generally need yield-tracking and periodic ratio recalibration.
- **Overlooking by-product disposal/handling costs**: Where a "by-product" actually incurs a net cost to dispose of (e.g., hazardous waste) rather than a recoverable value, the cost allocation logic must be inverted (added cost, not value credit) — misapplying the standard by-product credit method in this case understates true production cost.

### System-Specific Notes

- **SAP S/4HANA / ECC**: Uses BOM **item category "co-product" (K)** for co-products and negative quantities for by-products on standard BOM item lines; the `Costing` view (CK11N/CK13N) and `apportionment structure` (Y/S key figures) govern cost allocation. Process industry variants use `Master Recipes` in PP-PI.
- **Oracle Fusion Cloud SCM**: Supports co-products and by-products in the **Product Genealogy**/formula-based **Process Manufacturing** module, with `co-product` and `by-product` designations on work definitions and cost allocation via percentage or value basis.
- **Microsoft Dynamics 365 SCM**: Uses **Co-product and By-product** BOM line types within formula/BOM designer, with cost allocation keys defined per formula version.

### Related Topics

- Joint Costing and Cost Allocation Methods (Sales Value, NRV, Physical Basis)
- Process Manufacturing / Recipe-Based Production Planning
- Variable Yield and Formula-Based BOMs
- Scrap vs. By-Product Distinction in Production Order Costing
- Production Order Confirmation and Automatic Goods Receipt Postings
- Multi-Level Costing in Joint Production Environments
- Capacity Planning for Constrained Joint Processes