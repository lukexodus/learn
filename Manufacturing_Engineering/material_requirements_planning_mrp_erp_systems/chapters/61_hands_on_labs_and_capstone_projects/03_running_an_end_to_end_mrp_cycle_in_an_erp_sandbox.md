## Running an End to End MRP Cycle in an ERP Sandbox


### Purpose and Scope

This lab exercise executes a complete Material Requirements Planning cycle inside an ERP sandbox tenant, tracing demand from its origin through planned order generation, order conversion, and execution. Where a prior lab builds the static master data (Bill of Materials and Routing), this exercise runs the *dynamic* planning engine against that data and validates that the output — planned orders, purchase requisitions, and exception messages — is correct, traceable, and internally consistent. The objective is to see MRP not as an abstract algorithm but as a system transaction with concrete inputs, a run-time engine, and inspectable output tables.

### Prerequisite State

Before the MRP run, the sandbox must have:

| Prerequisite | Why It Matters |
| --- | --- |
| Item Master records (all levels) | Each item needs MRP type, lot-sizing procedure, lead time, and reorder parameters set |
| Multi-level BOM | Defines the explosion path from parent to component demand |
| Routing / Production Version | Required for the planned order to be convertible into a production order |
| Independent demand (Sales Orders and/or Forecast/MPS) | The trigger that seeds gross requirements at Level 0 |
| Current inventory balances | On-hand stock the netting logic consumes against |
| Open supply elements (purchase orders, existing production orders) | Populate Scheduled Receipts |

**Key Points**

- Most ERP systems distinguish **MRP** (unconstrained, infinite-capacity material planning) from **MPS (Master Production Schedule) planning**, which runs the same netting logic but only for a designated subset of top-level items, typically with firmer, less-automatically-changed planned orders. A sandbox lab should confirm which mode is configured before the run, since the two can produce different planned order behavior for the same item.

### Step-by-Step: Executing the MRP Run

**1. Set the MRP control parameters.** Common run-level options:

| Parameter | Typical Values |
| --- | --- |
| Processing Key / Scope | Net change (only items with a demand/supply change since last run) vs. Regenerative (full recalculation of all items) |
| Planning Horizon | The forward time window MRP considers |
| Create Purchase Requisitions vs. Planned Orders | Whether externally-procured items generate a purchasing document directly or a planned order requiring manual conversion |
| BOM Explosion Control | Whether to explode multi-level or single-level only |
| Scheduling Type | Basic-dates scheduling vs. lead-time scheduling using the Routing's operation-level times |

**2. Execute the run.** In a sandbox, this is typically a single transaction or batch job (e.g., SAP transaction MD01/MD02, Oracle's "Launch MRP/MPS" concurrent program, or the equivalent scheduled/on-demand job in cloud ERPs). Regenerative runs against a full multi-level BOM structure can take significantly longer than net-change runs; sandbox labs commonly start with net-change to observe incremental behavior.

**3. Review the run log.** The system produces a log of items processed, errors encountered (e.g., missing lead time, no valid Production Version, BOM inconsistency), and a summary count of planned orders/requisitions created. This log is the first diagnostic checkpoint — errors here explain gaps in the output before you even open the planning results.

### Step-by-Step: Tracing the Output

**4. Open the planning result for the top-level item** (commonly a stock/requirements list or MRP list view). Confirm the six-row netting logic matches expectations:

$$NR_t = \max\left(0,\ (SS + GR_t) - (POH_{t-1} + SR_t)\right)$$

Verify Gross Requirements ties back to the originating sales order or forecast line, Net Requirements reflects on-hand and safety stock correctly, and the Planned Order Release date is offset backward from the Planned Order Receipt date by exactly the item's lead time.

**5. Trace the BOM explosion to Level 1 components.** Confirm each component's Gross Requirement equals the parent's Planned Order Release quantity multiplied by the BOM quantity-per, dated in the same period as the parent's release (not the parent's receipt — this offset is the most common point of learner confusion in this lab).

**6. Continue tracing through all BOM levels**, following the low-level code processing order, down to purchased raw materials, where MRP output should be a Purchase Requisition (or Planned Order convertible to one) rather than a Planned Production Order.

**7. Review exception messages.** ERP systems generate exception codes flagging situations requiring planner attention:

| Exception Type | Meaning |
| --- | --- |
| Reschedule In | An open order's due date should move earlier to meet a new requirement |
| Reschedule Out | An open order's due date should move later; current timing exceeds need |
| Cancel | Existing supply is no longer needed |
| Start Date in the Past | A planned order's release date has already passed — an immediate expedite flag |

### Step-by-Step: Order Conversion

**8. Convert a Planned Order to a Production Order** (for a manufactured item) or **to a Purchase Requisition/Order** (for a purchased item). This step validates that the Production Version link (BOM + Routing) established beforehand actually resolves — a missing or invalid Production Version will block conversion here, surfacing any master-data gap from the prior lab.

**9. Confirm the converted order pulls the correct component list and operation sequence** from the BOM and Routing, and that its scheduled dates are consistent with the original Planned Order Release/Receipt dates (allowing for any scheduling-type differences, e.g., basic-dates vs. detailed Routing-based scheduling shifting the exact timing).

**10. Re-run MRP (net change) after conversion** and confirm the converted item no longer generates a duplicate planned order — the Scheduled Receipt from the new production/purchase order should now satisfy the original Net Requirement.

### End-to-End Flow Diagram

```mermaid
flowchart TD
    Demand["Sales Order / Forecast (svg_diagram)"] --> MRPRun["MRP Run (Net Change or Regenerative)"]
    MRPRun --> Level0["Level 0 Netting: GR, SR, POH, NR"]
    Level0 --> PlanOrder0["Planned Order (Level 0)"]
    PlanOrder0 -->|"BOM Explosion"| Level1["Level 1 Component Netting"]
    Level1 --> PlanOrder1["Planned Order / Requisition (Level 1)"]
    PlanOrder1 -->|"BOM Explosion"| Level2["Purchased Raw Material Netting"]
    Level2 --> Requisition["Purchase Requisition"]
    PlanOrder0 --> Convert["Convert to Production Order"]
    Convert --> ProdVerCheck{"Production Version Valid?"}
    ProdVerCheck -->|"Yes"| ProdOrder["Production Order Released"]
    ProdVerCheck -->|"No"| Error["Conversion Error"]
    MRPRun --> Exceptions["Exception Messages: Reschedule, Cancel, Past Due"]
```

### Common Lab Errors and Diagnostics

**Key Points**

- **No planned orders generated for a component**: usually traced to a missing or expired BOM component assignment, an inactive item status, or an MRP type on the Item Master set to a non-planned value (e.g., "no planning" instead of a reorder-point or MRP-driven type).
- **Component demand appears in the wrong period**: almost always a lead-time offset error, either in the parent's own lead time or in a Routing operation duration miscalculated during scheduling.
- **Planned order will not convert**: trace directly to Production Version validity — check that BOM alternative, Routing alternative, lot-size range, and date validity all align, as established in the prior lab.
- **Duplicate or excessive planned orders after re-run**: often caused by running Regenerative when Net Change was intended, or by a Scheduled Receipt not being properly recognized as covering the Net Requirement (e.g., wrong receiving plant/storage location).
- [Inference] Labs of this kind commonly conclude with a "broken sandbox" exercise, where an instructor or exercise script deliberately corrupts one master data element (e.g., deletes a Production Version, sets an invalid lead time) before the MRP run, requiring the learner to diagnose the exception message and root-cause it back to the master data — this reinforces the end-to-end dependency chain more effectively than a clean run alone, though exact exercise design varies by course.

### Next Steps

**Next Steps**

- Capacity Requirements Planning (CRP): Layering Finite Capacity onto MRP Output
- Exception Message Management and Planner Workbench Workflows
- Net Change vs. Regenerative MRP: Performance and Correctness Trade-offs
- Reorder Point vs. MRP-Driven Planning: When Each Applies
- Multi-Plant and Inter-Company Stock Transfer Planning
- Capstone: Designing a Full MRP Data Model from Sales Order to Purchase Requisition