## Planning Strategies and Order Policy Codes


### Definition and Purpose

Planning strategies and order policy codes are the item-master-level configuration mechanisms that determine how an MRP system treats an individual item's demand source, replenishment logic, and lot-sizing behavior. While earlier topics in this chapter examined individual parameters in isolation (lot-sizing technique, safety stock, time fences, order modifiers), **planning strategy** governs a higher-level, foundational question: where does this item's demand come from, and how should the system reconcile forecast-driven demand against actual customer orders? **Order policy codes** are the specific, often standardized configuration values assigned to an item that bundle together its planning strategy, lot-sizing rule, and related parameters into a single, referenceable policy setting.

### Planning Strategies

**Definition**

A planning strategy defines how an item's net and gross requirements are derived — specifically, how the system reconciles independent demand (forecasts, direct customer orders for a saleable end item) against dependent demand (requirements passed down from parent items through BOM explosion), and whether and how forecasted demand is "consumed" by actual incoming customer orders as they arrive.

**Common Planning Strategy Categories**

- **Make-to-Stock (MTS):** The item is produced ahead of actual customer orders, based primarily on a sales forecast. Net requirements are driven by the forecast, and actual customer orders "consume" the forecast as they arrive (reducing the remaining forecasted quantity so as not to double-count demand already reflected in the schedule).
- **Make-to-Order (MTO):** The item is produced only in response to an actual, confirmed customer order — no production is triggered by forecast alone. Net requirements are driven directly by firm customer orders rather than a forecast.
- **Assemble-to-Order (ATO):** Subassemblies or components are produced to forecast (make-to-stock logic) up to a certain point in the BOM structure, while final assembly or configuration is triggered only by an actual customer order — a hybrid strategy balancing the responsiveness of MTO with the lead-time reduction benefits of pre-built subassemblies.
- **Engineer-to-Order (ETO):** The item's design itself is not finalized until a customer order is received, requiring engineering design activity as part of the order fulfillment lead time — typically applied to highly customized or unique products where even the BOM structure is not fully known in advance.

**Forecast Consumption Logic (Make-to-Stock Example)**

$$\text{Remaining Forecast}_t = \max(0,\ \text{Original Forecast}_t - \text{Actual Customer Orders}_t)$$



$$\text{Gross Requirement}_t = \text{Remaining Forecast}_t + \text{Actual Customer Orders}_t$$

This logic ensures that as actual orders arrive and consume the forecast, the system does not double-count both the original forecast and the actual order as separate, additive demand for the same underlying units.

**Example**

Suppose a make-to-stock item has an original forecast of 500 units for Period 6, and by the time the MRP run occurs, actual confirmed customer orders for Period 6 total 300 units.

$$\text{Remaining Forecast} = \max(0,\ 500-300) = 200 \text{ units}$$



$$\text{Gross Requirement} = 200 + 300 = 500 \text{ units}$$

The gross requirement remains 500 units (the greater of forecast or actual orders, properly reconciled) — reflecting the original planning assumption while ensuring the 300 actual orders are not treated as demand in addition to the full original forecast.

### Order Policy Codes

**Definition**

An order policy code (sometimes called a planning policy code or lot-size code) is a configuration value assigned to an item in the item master that bundles together the specific combination of planning strategy, lot-sizing technique, and related parameters (order modifiers, safety stock treatment) the MRP system should apply when planning that item. Rather than requiring a planner to individually configure every underlying parameter for each item, an order policy code provides a standardized, referenceable shorthand that can be applied consistently across many similar items.

**Typical Structure**

| Order Policy Code (Illustrative) | Lot-Sizing Technique | Planning Strategy | Typical Item Profile |
| --- | --- | --- | --- |
| Code A | Lot-for-Lot | Make-to-Order | Custom or highly variable-demand items |
| Code B | Economic Order Quantity | Make-to-Stock | Stable, continuous-demand purchased items |
| Code C | Period Order Quantity | Make-to-Stock | Moderately variable dependent-demand components |
| Code D | Wagner-Whitin | Make-to-Stock | High-value A-class items with lumpy demand |
| Code E | Fixed Period Requirements | Assemble-to-Order | Subassemblies on a fixed supplier/production cycle |

**Key Points**

- Order policy codes are a practical implementation convenience: rather than configuring dozens of individual parameters per item, a planner assigns a single code that has been pre-defined to bundle an appropriate, tested combination of settings.
- The specific codes, their meanings, and their exact parameter bundles are **implementation-specific** — there is no single universal standard across all ERP systems, though the underlying concepts (lot-sizing technique, planning strategy, associated modifiers) they bundle are consistent with the individual topics covered elsewhere in this chapter [Unverified — specific order policy code schemes, naming conventions, and default bundles vary significantly across ERP platforms and are typically documented in each system's own configuration guide].
- Well-designed order policy code schemes typically align with an organization's ABC analysis and lot-sizing selection criteria (see Lot Sizing Selection Criteria and Cost Trade Offs), providing a standardized way to apply the "right" combination of settings to each class of item without requiring case-by-case configuration.

### Planning Strategy vs. Order Policy Code — Distinguishing the Two Concepts

| Aspect | Planning Strategy | Order Policy Code |
| --- | --- | --- |
| Primary question answered | Where does demand come from, and how is it reconciled (forecast vs. actual orders)? | Which specific bundle of lot-sizing and related parameters should be applied? |
| Scope | Conceptual/demand-management level | Configuration/implementation level |
| Relationship | One component that an order policy code typically incorporates | A broader, practical bundling mechanism that includes planning strategy as one of several parameters |
| Example values | Make-to-Stock, Make-to-Order, Assemble-to-Order, Engineer-to-Order | System-specific codes (often alphanumeric) representing pre-configured parameter bundles |

### Planning Strategy and Policy Assignment Flow

```mermaid
flowchart TD
    A[Classify Item by Demand Source Characteristics] --> B{Primary Demand Driver?}
    B -- Forecast-Driven, Produced Ahead of Orders --> C[Assign Make-to-Stock Strategy]
    B -- Produced Only Upon Confirmed Order --> D[Assign Make-to-Order Strategy]
    B -- Subassemblies Forecasted, Final Assembly on Order --> E[Assign Assemble-to-Order Strategy]
    B -- Design Not Finalized Until Order Received --> F[Assign Engineer-to-Order Strategy]

    C --> G[Determine Appropriate Lot-Sizing Technique via ABC and Demand Pattern Analysis]
    D --> G
    E --> G
    F --> G

    G --> H[Select or Define Order Policy Code Bundling Strategy and Lot-Sizing Technique]
    H --> I[Assign Order Modifiers, Safety Stock, and Related Parameters to Policy Code]
    I --> J[Apply Order Policy Code to Item Master Record]
    J --> K[MRP System Applies Bundled Configuration During Planning Runs]
```

### Advantages and Limitations

**Key Points**

Advantages:

- Provides a standardized, efficient mechanism for applying consistent planning configurations across large item populations, reducing the administrative burden of individually configuring every parameter for every item.
- Aligning planning strategy with the item's actual demand characteristics (forecast-driven vs. order-driven) ensures the MRP system's gross requirements calculation accurately reflects how the item is actually sold and produced, avoiding systematic over- or under-planning caused by a mismatched strategy.
- Order policy codes support easier auditing and governance, since a single code reference reveals the full bundle of settings applied to an item, rather than requiring inspection of many separate parameter fields.
- Hybrid strategies (Assemble-to-Order) allow organizations to balance forecast-driven efficiency for stable, common subassemblies against order-driven responsiveness for final, customer-specific configuration — capturing benefits of both pure strategies where appropriate.

Limitations:

- Order policy codes, being implementation-specific, require organizations to understand and correctly apply their own system's specific coding scheme rather than relying on a universal standard — misunderstanding a code's actual parameter bundle can lead to unintended planning behavior.
- Incorrect planning strategy assignment (e.g., treating a genuinely make-to-order item as make-to-stock) can cause systematic forecast-versus-actual reconciliation errors, leading to either excess inventory (planning ahead for demand that will never materialize as forecasted) or shortages (failing to plan adequately for order-driven demand).
- Forecast consumption logic depends on timely, accurate recording of actual customer orders against the correct forecast bucket; errors or delays in order entry can distort the reconciliation calculation and produce inaccurate gross requirements [Inference — this follows directly from the mechanical dependency of the forecast consumption formula on accurate, timely actual-order data].
- As with lot-sizing technique selection, order policy code assignment should be periodically reviewed, since an item's demand characteristics, supply situation, or strategic importance can change over time, potentially rendering a previously appropriate code assignment outdated.

### Practical Implementation Notes

- **ERP Configuration:** Order policy codes are typically maintained as a standardized lookup table within the ERP system, with each code pre-defined to represent a specific bundle of lot-sizing technique, order modifiers, and related parameters; items are then assigned a code via a single field on the item master rather than requiring individual parameter-by-parameter configuration.
- **Alignment with ABC Analysis and Lot-Sizing Criteria:** Effective order policy code schemes are typically designed in conjunction with the organization's ABC analysis and lot-sizing selection framework (see Lot Sizing Selection Criteria and Cost Trade Offs), ensuring that each code represents a coherent, tested combination appropriate for a specific class of item.
- **Cross-Functional Coordination:** Planning strategy assignment (particularly the make-to-stock vs. make-to-order distinction) often requires coordination between sales/demand planning, production planning, and inventory management functions, since the choice affects forecast usage, customer lead time commitments, and inventory investment simultaneously.
- **Documentation and Governance:** Maintaining clear documentation of what each order policy code represents — and the rationale for which items are assigned to which code — supports easier onboarding of new planners and more effective periodic review of planning configuration across the item master.

### Related Topics

- Lot Sizing Selection Criteria and Cost Trade Offs
- Master Production Schedule (MPS) and Forecast Management
- Order Release Horizon and Timing
- Planning Time Fences and Firm Planned Orders
- Safety Stock vs Safety Lead Time
- ABC Analysis for Inventory Classification
- Available-to-Promise (ATP) and Order Promising Logic
- Demand Forecasting Methods and Accuracy Measurement