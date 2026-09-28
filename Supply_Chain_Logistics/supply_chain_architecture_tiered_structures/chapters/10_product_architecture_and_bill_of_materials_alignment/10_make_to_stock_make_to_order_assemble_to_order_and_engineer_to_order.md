## Make to Stock, Make to Order, Assemble to Order, and Engineer to Order


### Conceptual Foundation

These four terms — **Make to Stock (MTS)**, **Assemble to Order (ATO)**, **Make to Order (MTO)**, and **Engineer to Order (ETO)** — describe the position of the **Order Penetration Point (OPP)**, also called the **Customer Order Decoupling Point (CODP)**: the specific point in the product's BOM/process structure at which a customer order first influences production activity. Everything upstream of the OPP is produced against forecast; everything downstream is produced against actual confirmed demand. This framework is the direct operational counterpart to the postponement and late-point differentiation concepts introduced under Design for Supply Chain — the OPP *is* the variant point, viewed from a production-planning rather than a design perspective.

### The Order Penetration Point Spectrum

```mermaid
flowchart LR
    subgraph Forecast["Produced to Forecast (Push)"]
        RM["Raw Materials"] --> COMP["Components"]
    end
    subgraph Order["Produced to Order (Pull)"]
        SUB["Subassemblies"] --> FIN["Finished Product"] --> SHIP["Shipment"]
    end

    COMP -.->|"OPP: MTS"| SUB
    COMP -.->|"OPP: ATO"| SUB
    RM -.->|"OPP: MTO"| SUB
    RM -.->|"OPP: ETO<br/>(before design exists)"| SUB
```

As the OPP moves further upstream (left), customer-specific lead time increases but forecast risk decreases; as it moves downstream (right), the inverse holds. This is the same fundamental tradeoff described under postponement in the DfSC discussion, now expressed as a discrete classification of production strategies.

### Strategy Definitions and BOM-Level Correspondence

| Strategy | OPP Location | Inventory Held As | Typical BOM Level Where Order Enters |
| --- | --- | --- | --- |
| **Make to Stock (MTS)** | After Level 0 (finished goods) | Finished product | None — order fulfilled from existing Level 0 stock |
| **Assemble to Order (ATO)** | Between Level 1 and Level 0 | Modules/subassemblies | Level 1 (final configuration/assembly only) |
| **Make to Order (MTO)** | Between raw material and Level 1 | Raw materials/components | Level 3–4 (fabrication begins only after order) |
| **Engineer to Order (ETO)** | Before the BOM exists | Nothing product-specific | No fixed level — the BOM itself is authored per order |

**Make to Stock (MTS)**

- Production is driven entirely by demand forecast; finished goods (Level 0) sit in inventory awaiting sale.
- [Inference] MTS is generally favored for high-volume, low-variety, low-margin products where forecast accuracy is historically reliable and inventory carrying cost is low relative to the cost of stockout — this is a common heuristic rather than a strict rule, and the appropriate strategy always depends on the specific product's demand characteristics and margin structure.
- Directly leverages the component commonality principles discussed earlier: MTS products benefit most from stable, unchanging BOMs since design changes require costly inventory write-offs or rework.

**Assemble to Order (ATO)**

- Subassemblies and modules (Level 1–2) are built to forecast and held in semi-finished inventory; final configuration occurs only upon order receipt.
- This is the direct production-execution embodiment of **form postponement**: a common Level 1 platform is held generically, with the variant point resolved at final assembly.
- Requires disciplined interface standardization (from the commonality discussion) so that any Level 1 module can be paired with any compatible Level 0 configuration option without engineering rework.

**Make to Order (MTO)**

- Little to no finished or semi-finished inventory is held; fabrication of components begins only after order confirmation, typically starting from raw material or standard component stock.
- Offers greater configuration flexibility than ATO at the cost of longer customer lead time, since more of the BOM's depth must be traversed after order receipt.
- [Inference] MTO is frequently associated with mid-volume, higher-variety products where forecast accuracy at the finished-good level is poor, but the underlying components/materials are still standard enough to hold in raw form — again a general pattern, not a universal classification rule.

**Engineer to Order (ETO)**

- The BOM itself does not fully exist prior to order receipt; a portion of Level 0 (and often Level 1) design activity occurs *after* the customer order, based on customer-specific requirements.
- Directly extends the Early Supplier Involvement discussion: ETO products frequently require Grey-Box or Black-Box supplier co-design activity to occur within the order fulfillment cycle itself, rather than during a separate pre-production design phase.
- Typically applied to large capital goods, custom industrial equipment, or construction-adjacent products where each order is materially unique.

### Lead Time and Inventory Risk Tradeoff

```mermaid
graph TD
    A["MTS<br/>Shortest customer lead time<br/>Highest forecast/inventory risk"]
    B["ATO<br/>Moderate lead time<br/>Moderate forecast risk<br/>(Level 1 only)"]
    C["MTO<br/>Longer lead time<br/>Low forecast risk<br/>(raw material only)"]
    D["ETO<br/>Longest lead time<br/>Minimal forecast risk<br/>(design begins post-order)"]

    A -->|Increasing lead time,<br/>decreasing forecast risk| B --> C --> D
```

**Key Points**

- A single product family can employ different strategies at different BOM levels simultaneously — a common architecture is to hold Level 3–4 raw material and components under MTS/MTO rules while executing Level 1 assembly under ATO rules, which is precisely how postponement is operationalized in practice.
- Supplier tier implications differ by strategy: MTS/ATO strategies benefit from Tier 1 suppliers holding buffer stock of standard modules; MTO/ETO strategies place a premium on Tier 1/2 suppliers' *responsiveness* (short lead time capability) over their *inventory carrying capacity*.
- ETO strategies structurally require the design collaboration agreements and joint milestone review processes discussed under Early Supplier Involvement, since design and fulfillment activities overlap in time rather than occurring sequentially.

### Decision Framework for Strategy Selection

Selecting among MTS/ATO/MTO/ETO for a given product or product family is typically evaluated against several criteria simultaneously rather than a single dominant factor.

- **Demand Volatility**: Higher forecast uncertainty favors moving the OPP upstream (toward MTO/ETO).
- **Customer Lead Time Tolerance**: Markets tolerant of longer delivery windows enable upstream OPP positioning without competitive disadvantage.
- **Product Customization Requirements**: A high degree of required configuration variety favors ATO or MTO over MTS, since MTS cannot economically hold inventory for every configuration permutation.
- **Component/Material Standardization Maturity**: [Inference] The feasibility of ATO in particular depends heavily on the degree of component commonality already achieved — a product family with low commonality (many unique, non-interchangeable Level 2/3 parts across configurations) cannot easily support an ATO strategy regardless of demand characteristics, since there is no stable common module to hold in semi-finished inventory.
- **Capital and Inventory Carrying Cost Tolerance**: MTS requires the highest working capital commitment to finished-goods inventory; ETO requires the least product-specific inventory investment but the highest engineering-hour investment per order.

```mermaid
flowchart TD
    A["High demand volatility<br/>or high customization need?"] -->|No| B["MTS"]
    A -->|Yes| C{"Is component<br/>commonality high at<br/>Level 1-2?"}
    C -->|Yes| D["ATO"]
    C -->|No| E{"Does the BOM<br/>fully exist before<br/>the order?"}
    E -->|Yes| F["MTO"]
    E -->|No| G["ETO"]
```

**Example**

A furniture manufacturer offering a sofa line in fixed sizes but 40 fabric/color combinations would typically adopt ATO: the frame and cushion core (Level 1) are built to forecast, while upholstery (final assembly) is applied only after order confirmation — directly mirroring the mixed-strategy pattern described above.

### Integration with Prior Chapter Topics

- **BOM-to-Tier Mapping**: The OPP determines which supplier tiers must hold buffer inventory versus which can operate on pure order-triggered replenishment; this reshapes the risk-concentration analysis discussed under BOM-tier governance, since an MTO/ETO strategy shifts inventory risk further upstream onto Tier 2/3 suppliers unless contractually addressed.
- **Component Commonality**: ATO strategies are, in effect, a production-execution strategy built directly on top of a high-commonality Level 1 platform architecture.
- **Design for Supply Chain**: The OPP is the physical/operational realization of the variant point that DfSC principles argue should be pushed as far downstream as feasible (postponement).
- **Early Supplier Involvement**: ETO strategies most heavily depend on mature ESI relationships, since supplier design collaboration must occur within the compressed timeframe of individual order fulfillment rather than a separate pre-production design cycle.

**Related Topics**

- Order Penetration Point (OPP) Analysis and Positioning
- Postponement and Late-Point Differentiation Strategies
- Configure-Price-Quote (CPQ) Systems for ATO/ETO Environments
- Demand Forecasting Accuracy and Safety Stock Policy by Production Strategy
- Modular Platform Architecture as an ATO Enabler
- Capacity Planning Differences Across MTS/ATO/MTO/ETO Environments