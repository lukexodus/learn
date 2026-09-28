## Yield, Scrap, and Shrinkage Allowances


### Definition and Purpose

Yield, scrap, and shrinkage allowances are MRP configuration parameters that inflate calculated requirements to compensate for expected, systematic losses occurring during production or handling — losses that, if not accounted for, would cause the MRP system to plan for exactly the quantity needed with no margin for material or output lost to normal process inefficiency, defects, or handling attrition. All three parameters serve the same underlying purpose (ensuring enough material or output ultimately reaches the point of need) but are applied at different points in the production or material flow and are calculated using distinct formulas.

### Yield

**Definition**

Yield represents the expected percentage of good, usable output produced from a given manufacturing or process operation, accounting for the fact that not all input material successfully converts into acceptable finished output. Yield is typically applied at the **operation or work-center level** within a routing, reflecting losses inherent to a specific production process (e.g., machining scrap, chemical process conversion loss, stamping/cutting waste).

**Formula — Adjusting Required Input for Expected Yield**

$$\text{Required Input} = \dfrac{\text{Required Output}}{\text{Yield \%}}$$

**Example**

Suppose a stamping operation has a historical yield of 92% (meaning 8% of input material is lost to scrap, misfeeds, or defects during the stamping process), and the production plan requires 1,000 good finished units from this operation.

$$\text{Required Input} = \dfrac{1{,}000}{0.92} \approx 1{,}087 \text{ units of input material}$$

The MRP system must plan to release 1,087 units of input into the stamping operation to reliably yield the required 1,000 good output units, given the expected 8% process loss.

### Scrap Factor (Scrap Allowance)

**Definition**

A scrap factor (or scrap allowance) is a percentage applied to a component's gross requirement to account for expected material loss or defects specifically associated with that **component's own usage** in a parent item's assembly or production process — commonly applied at the BOM (Bill of Materials) component level, distinct from yield's operation-level application.

**Formula — Adjusting Component Gross Requirement for Scrap**

$$\text{Adjusted Gross Requirement} = \text{Base Requirement} \times (1 + \text{Scrap Factor \%})$$

**Example**

Suppose a component (a specific fastener) has a BOM usage quantity of 4 per parent assembly, and a scrap factor of 5% is applied to account for fasteners damaged or lost during the assembly process. If the parent assembly's planned order release is 500 units:

$$\text{Base Requirement} = 500 \times 4 = 2{,}000 \text{ units}$$



$$\text{Adjusted Gross Requirement} = 2{,}000 \times (1+0.05) = 2{,}100 \text{ units}$$

The MRP system generates a gross requirement of 2,100 units for this component — 100 units above the base BOM calculation — to account for the expected 5% scrap loss during assembly.

### Shrinkage Allowance

**Definition**

Shrinkage allowance accounts for expected inventory loss occurring during **storage, handling, or transit** — rather than during an active production or assembly process. Common causes include evaporation, breakage, spoilage, theft, or general handling damage. Shrinkage is typically applied as an inventory-level adjustment factor, distinct from both yield (process-specific) and scrap (component-usage-specific).

**Formula — Adjusting for Expected Shrinkage**

$$\text{Adjusted Requirement} = \dfrac{\text{Base Requirement}}{1 - \text{Shrinkage \%}}$$

**Example**

Suppose a liquid raw material has a historical shrinkage rate of 3% due to evaporation and handling loss during storage and transfer, and a production plan requires 5,000 liters of usable material.

$$\text{Adjusted Requirement} = \dfrac{5{,}000}{1-0.03} = \dfrac{5{,}000}{0.97} \approx 5{,}155 \text{ liters}$$

The system plans to procure or produce approximately 5,155 liters to ensure 5,000 liters remain usable after accounting for expected shrinkage.

### Comparative Analysis

| Aspect | Yield | Scrap Factor | Shrinkage Allowance |
| --- | --- | --- | --- |
| Point of application | Manufacturing operation / work center (routing level) | BOM component usage (bill of materials level) | Inventory storage, handling, or transit |
| Cause of loss | Process conversion inefficiency, in-process defects | Damage, loss, or defects during component consumption/assembly | Evaporation, breakage, spoilage, theft, handling damage |
| Direction of calculation | Divides required output by yield % to find required input | Multiplies base requirement by (1 + scrap %) | Divides base requirement by (1 − shrinkage %) |
| Typical granularity | Per operation/work center in a routing | Per component per BOM relationship | Per item, often applied at the inventory or item-master level |
| System location | Routing/work-center master data | BOM component record | Item master inventory parameters |

**Key Points**

- All three allowances share the same fundamental purpose — inflating a calculated requirement to compensate for expected, systematic loss — but are mathematically distinguished by *where in the material/production flow the loss occurs* and *which direction the adjustment is applied* (dividing to back-calculate required input, or multiplying to inflate a forward-calculated requirement).
- These allowances are typically based on **historical, empirically observed loss rates** for a given process, component, or item, rather than theoretical or arbitrary percentages, since accuracy directly affects planning quality [Inference — this follows from the practical purpose of these allowances, which is to reflect actual, observed loss patterns; the specific methodology for deriving and updating these rates is an organizational process matter].
- A single item or production process can be subject to more than one of these allowances simultaneously (e.g., a component with both a scrap factor for assembly loss and a shrinkage allowance for storage loss), in which case the adjustments are typically applied sequentially or compounded, depending on the specific ERP system's calculation logic.

### Combined Application — Worked Example

**Example**

Suppose a component is subject to both a 5% scrap factor (applied during assembly) and a 2% shrinkage allowance (applied during storage), with a base BOM-driven requirement of 1,000 units.

**Step 1 — Apply scrap factor:**

$$1{,}000 \times (1+0.05) = 1{,}050 \text{ units}$$

**Step 2 — Apply shrinkage allowance to the scrap-adjusted quantity:**

$$\dfrac{1{,}050}{1-0.02} = \dfrac{1{,}050}{0.98} \approx 1{,}071 \text{ units}$$

The final gross requirement generated by the MRP system is approximately 1,071 units — reflecting the compounded effect of both allowances applied in sequence. Note that the specific sequencing and whether allowances are applied additively or multiplicatively is a configuration-dependent detail that can vary by ERP system [Unverified — the exact compounding methodology for multiple simultaneous allowances is implementation-specific and should be verified against the specific ERP platform's documentation].

### Allowance Application Flow

```mermaid
flowchart TD
    A[Base Requirement Calculated from BOM/Routing] --> B{Operation-Level Yield Loss Expected?}
    B -- Yes --> C[Divide Required Output by Yield Percentage to Find Required Input]
    B -- No --> D[Proceed to Component-Level Check]
    C --> D
    D --> E{Component-Level Scrap Loss Expected?}
    E -- Yes --> F[Multiply Requirement by 1 Plus Scrap Factor Percentage]
    E -- No --> G[Proceed to Inventory-Level Check]
    F --> G
    G --> H{Storage/Handling Shrinkage Expected?}
    H -- Yes --> I[Divide Requirement by 1 Minus Shrinkage Percentage]
    H -- No --> J[Finalize Adjusted Gross Requirement]
    I --> J
    J --> K[Use Adjusted Requirement in Net Requirements Calculation]
```

### Advantages and Limitations

**Key Points**

Advantages:

- Prevents systematic under-planning that would otherwise occur if the MRP system assumed perfect, loss-free conversion of input material into usable output at every stage of production and handling.
- Allows loss compensation to be modeled at the appropriate level of granularity — process-specific (yield), component-specific (scrap), or inventory-specific (shrinkage) — rather than forcing a single blanket adjustment that may not accurately reflect where losses actually occur.
- Supports more accurate procurement and production planning, reducing the risk of shortfalls caused by unaccounted-for, but predictable, loss patterns.

Limitations:

- All three allowances depend entirely on the accuracy of the underlying loss-rate estimates; inaccurate or outdated percentages (e.g., a yield rate that has improved due to process changes but was never updated in the system) will systematically over- or under-inflate requirements [Inference — this follows directly from the mechanical dependence of these formulas on the input percentage values, and is a general characteristic of any allowance-based adjustment methodology].
- Applying scrap or shrinkage allowances too liberally, or without periodic review against actual observed loss rates, can result in chronic over-planning, tying up excess material or inventory that is never actually needed.
- Compounding multiple allowances (yield, scrap, and shrinkage) on the same item without careful review can result in cumulative over-inflation that significantly exceeds the item's true expected loss, particularly if the underlying loss causes are not fully independent of one another.
- These allowances address *systematic, predictable* loss patterns; they do not protect against *variable* or *unpredictable* loss events, which are more appropriately addressed through safety stock or safety lead time (see Safety Stock vs Safety Lead Time) rather than through fixed percentage allowances.

### Practical Implementation Notes

- **ERP Configuration:** Yield is typically maintained at the routing/work-center or operation level, scrap factors at the BOM component-relationship level, and shrinkage allowances at the item-master or inventory-parameter level — reflecting their differing points of application within the system's data model.
- **Periodic Review Against Actual Loss Data:** Because these allowances are based on historical loss patterns, they should be periodically reconciled against actual observed yield, scrap, and shrinkage data (often available through quality, production, or inventory-cycle-count reporting) to ensure the percentages remain accurate as processes, materials, or handling practices evolve.
- **Interaction with Lot Sizing and Order Modifiers:** Adjusted (inflated) requirements resulting from yield, scrap, and shrinkage allowances feed into subsequent lot-sizing calculations (see Lot Sizing Selection Criteria and Cost Trade Offs) and are subject to the same order modifiers (MOQ, maximum, rounding multiples) as any other calculated requirement.
- **Distinguishing from Safety Stock/Lead Time:** These allowances should not be conflated with safety stock or safety lead time, which address *variable, uncertain* risk rather than *systematic, predictable* loss — using one mechanism to compensate for the other's intended purpose can result in either inadequate protection against genuine variability or excessive, unwarranted inventory inflation.

### Related Topics

- Bill of Materials (BOM) Explosion and Multi-Level MRP Logic
- Safety Stock vs Safety Lead Time
- Lot Sizing Selection Criteria and Cost Trade Offs
- Order Modifiers: Minimum, Maximum, and Rounding Multiples
- Routing and Work Center Master Data
- Quality Control and Defect Rate Tracking in Production
- Net Requirements Calculation and Time-Phased Records
- Inventory Cycle Counting and Accuracy Reconciliation