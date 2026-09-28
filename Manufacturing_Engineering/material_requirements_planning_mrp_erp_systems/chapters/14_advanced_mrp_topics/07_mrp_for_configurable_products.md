## MRP for Configurable Products


### Overview

A **configurable product** is a product whose final structure (bill of materials, routing, price, and lead time) is not fixed in advance but is determined by a set of customer- or planner-selected characteristics (e.g., color, motor size, voltage, screen size). Examples include trucks, elevators, industrial pumps, servers, bicycles, office furniture, and kitchen cabinets.

Classic MRP assumes a **fixed, finite set of end items**, each with a known BOM. Configurable products break that assumption because the number of possible end-item variants grows combinatorially:

$$N_{variants} = \prod_{i=1}^{k} n_i$$

where $k$ is the number of configurable features and $n_i$ is the number of options for feature $i$. A product with 10 features and 4 options each yields $4^{10} = 1{,}048{,}576$ theoretical variants, which is impossible to maintain as individual BOMs or to forecast at the end-item level.

**Key Points**

- MRP for configurable products relies on **variant modeling**, **planning bills of material**, **modular (option-based) BOMs**, and **strategic decoupling of the customer order point**.
- The central design decision is *where in the supply chain to hold inventory* (the decoupling point) and *at what level to forecast*.
- Different ERP systems implement configuration differently (SAP variant configuration, Oracle Configurator, Microsoft Dynamics product configurator, Odoo product variants/configurator, etc.). Terminology and behavior vary by vendor and release.

---

### Why Standard MRP Struggles

| Challenge | Effect on Standard MRP |
| --- | --- |
| Combinatorial explosion of end items | Impossible to maintain one BOM per variant; forecasting each variant yields near-zero, highly erratic demand |
| Late-binding of options | Requirements are only known after the customer order is configured |
| Common components across variants | Demand must be aggregated to leverage pooling and avoid excess stock |
| Long lead-time components vs. short customer lead time | Components must be planned before the exact configuration is known |
| BOM/routing depend on selections | Explosion must evaluate rules (selection conditions, dependencies) instead of static structures |
| Costing and pricing depend on selected options | Costing must be rolled up per configured instance |

---

### Manufacturing Strategy and the Decoupling Point

The **customer order decoupling point (CODP)** is where forecast-driven planning ends and customer-order-driven execution begins. Configurable products are commonly produced under strategies that place the CODP at different levels:

| Strategy | CODP Location | Typical Use |
| --- | --- | --- |
| Make-to-Stock (MTS) | Finished goods | Few, high-volume variants |
| Assemble-to-Order (ATO) | Modules/subassemblies stocked; final assembly on order | Computers, modular furniture |
| Make-to-Order (MTO) | Raw materials/components | Custom machinery, some vehicles |
| Configure-to-Order (CTO) | Configuration and BOM generated per order; parts may be stocked | Industrial equipment, servers |
| Engineer-to-Order (ETO) | Design stage | Bespoke systems, elevators, ships |

```mermaid
flowchart LR
    A[Raw Materials] --> B[Components]
    B --> C[Modules / Sub-assemblies]
    C --> D[Final Assembly]
    D --> E[Shipment]
    subgraph MTS["Make-to-Stock: CODP at end"]
    end
    subgraph ATO["Assemble-to-Order: CODP at modules"]
    end
    subgraph MTO["Make-to-Order: CODP at components"]
    end
    C -. "ATO decoupling point (forecast upstream, order downstream)" .-> D
```

**Key Points**

- Upstream of the CODP, MRP is **forecast-driven** (planning bills, module forecasts).
- Downstream of the CODP, MRP is **order-driven** (sales order or configured order triggers requirements).
- Moving the CODP upstream shortens delivery lead time but increases inventory and obsolescence risk.

---

### Core Modeling Techniques

#### 1. Planning Bills of Material (Pseudo-BOMs)

A **planning bill** (also called a *super BOM*, *percentage BOM*, or *pseudo BOM*, depending on system) is a non-physical BOM used to forecast and plan at a family or module level. It contains:

- **Common parts** at 100% usage.
- **Option modules** with **planning percentages** representing expected mix.

**Example: Planning bill for a Pump Family "P-100"**

| Component | Type | Quantity per 1 P-100 | Planning % |
| --- | --- | --- | --- |
| Base Housing | Common | 1 | 100% |
| Impeller | Common | 1 | 100% |
| Motor 1.5 kW | Option | 1 | 40% |
| Motor 3.0 kW | Option | 1 | 45% |
| Motor 5.5 kW | Option | 1 | 15% |
| Seal Kit Std | Option | 1 | 70% |
| Seal Kit Chemical | Option | 1 | 30% |

If the master production schedule (MPS) forecasts 1,000 units of the P-100 family, the dependent demand generated for the 3.0 kW motor is:

$$D_{motor\_3.0} = 1000 \times 1 \times 0.45 = 450$$

#### 2. Modular BOMs

A **modular BOM** decomposes the product into independent **modules** (each with its own BOM), each planned and stocked separately. The final assembly BOM references module *choices* rather than every component.

```mermaid
flowchart TD
    FA["Final Assembly (configured)"] --> M1["Drive Module (choose 1)"]
    FA --> M2["Control Module (choose 1)"]
    FA --> M3["Housing Module (choose 1)"]
    FA --> C1["Common Hardware Kit"]
    M1 --> M1A["Drive A"]
    M1 --> M1B["Drive B"]
    M2 --> M2A["Controller Basic"]
    M2 --> M2B["Controller Advanced"]
    M3 --> M3A["Housing Steel"]
    M3 --> M3B["Housing Stainless"]
```

The number of BOMs to maintain drops from $\prod n_i$ to $\sum n_i$ (plus final assembly logic), which is a key benefit:

$$B_{modular} = \sum_{i=1}^{k} n_i \quad \text{vs.} \quad B_{flat} = \prod_{i=1}^{k} n_i$$

#### 3. Variant Configuration (Characteristics-Based)

A **variant configuration** model defines:

- **Characteristics** (e.g., `COLOR`, `VOLTAGE`, `MOTOR_POWER`) and their allowed **values**.
- **Classes** grouping characteristics.
- **Configuration profiles** linking the product to its configuration model.
- **Dependencies** (constraints, selection conditions, procedures, preconditions) governing valid combinations and BOM/routing selection.
- A **super BOM** containing *all possible* components, each with a **selection condition**.
- A **super routing** containing *all possible* operations, each with a selection condition.

At order entry, the user selects values; the system evaluates dependencies to derive:

1. The valid configuration (or rejects invalid combinations).
2. The **variant BOM** (a resolved subset of the super BOM).
3. The **variant routing**.
4. Price and (in some systems) lead time.

**Example: Super BOM with selection conditions**

| Item | Component | Selection Condition |
| --- | --- | --- |
| 10 | Base Frame | (none, always) |
| 20 | Motor 110V | `VOLTAGE = '110V'` |
| 30 | Motor 230V | `VOLTAGE = '230V'` |
| 40 | Stainless Cover | `MATERIAL = 'STAINLESS'` |
| 50 | Steel Cover | `MATERIAL = 'STEEL'` |
| 60 | Heater Element | `OPTION_HEATER = 'YES'` |

**Example: Pseudo-code dependency (constraint)**

```text
CONSTRAINT: Heater requires 230V
  IF OPTION_HEATER = 'YES' THEN VOLTAGE = '230V'

PROCEDURE: Derive shipping weight
  WEIGHT = BASE_WEIGHT
  IF MATERIAL = 'STAINLESS' THEN WEIGHT = WEIGHT + 4.5
  IF OPTION_HEATER = 'YES'  THEN WEIGHT = WEIGHT + 1.2
```

The syntax above is illustrative; actual dependency languages differ by product.

#### 4. Product Variants (Attribute-Based, e.g., Retail/SMB ERP)

In simpler ERPs, a **template product** has **attributes** (Size, Color) whose value combinations generate **variant SKUs** (either all combinations up-front or on demand). Each variant may share the template's BOM, with attribute-based BOM line applicability. This works for tens to low hundreds of variants but scales poorly for high-complexity products.

| Approach | Best For | Scalability | BOM Flexibility |
| --- | --- | --- | --- |
| Planning/Modular BOM | ATO, high-mix | High | Medium |
| Variant Configuration (super BOM) | Complex CTO/MTO | Very high | Very high |
| Attribute-based Variants | Simple options | Low–Medium | Low |
| One BOM per SKU | Few stable variants | Very low | Fixed |

---

### Planning Workflow

```mermaid
flowchart TD
    A[Forecast at family/module level] --> B[Planning BOM explosion]
    B --> C[Module / component forecast requirements]
    C --> D[MRP netting: stock, open POs, WIP]
    D --> E[Planned orders: modules and purchased parts]
    F[Customer order with configuration] --> G[Configuration engine validates options]
    G --> H[Variant BOM and routing resolved]
    H --> I[Consume forecast / reserve modules]
    I --> J[Final assembly order]
    J --> K[Component requirements not yet covered]
    K --> D
```

**Steps**

1. **Forecast** at the level where demand is stable (family, module, or option-rate).
2. **Explode** via planning bills to get module/component-level forecast requirements.
3. **Net** against on-hand, on-order, and safety stock using standard MRP logic.
4. On **customer order entry**, run the configurator to validate and derive the variant BOM.
5. **Consume** the forecast (forecast consumption) so demand is not double-counted.
6. Generate **final assembly** orders and reserve or trigger any missing components.
7. Re-run MRP (regenerative or net-change) to reflect new dependent requirements.

---

### Forecast Consumption and Two-Level Master Scheduling

**Two-level master scheduling** plans the *family* (level 1) and the *option/module mix* (level 2) in the MPS. The final assembly schedule (FAS) is driven by actual orders.

Forecast consumption logic: when a customer order arrives for a configuration, it consumes forecast at the module level.

$$F'_{m,t} = \max(0,\; F_{m,t} - O_{m,t})$$

where $F_{m,t}$ is the forecast for module $m$ in period $t$, and $O_{m,t}$ is the confirmed order quantity that includes module $m$ in that period. Consumption windows (backward and forward periods) and rules vary by system.

**Example**

| Module | Week 1 Forecast | Orders Received | Remaining Forecast |
| --- | --- | --- | --- |
| Motor 3.0 kW | 45 | 30 | 15 |
| Motor 5.5 kW | 15 | 20 | 0 (over-consumed, may consume adjacent periods) |
| Seal Kit Chem | 30 | 12 | 18 |

---

### Managing Forecast Uncertainty for Options

Option percentages are estimates and carry variance. Safety strategies:

- **Overplanning:** planning percentages sum to more than 100% for options within a mutually exclusive group to buffer mix variability.
- **Safety stock at module level** (pooling reduces required stock compared to variant-level safety stock).

**Overplanning example**

| Option | Expected Mix | Planning % (with overplan) |
| --- | --- | --- |
| Motor 1.5 kW | 40% | 45% |
| Motor 3.0 kW | 45% | 50% |
| Motor 5.5 kW | 15% | 20% |
| **Total** | 100% | 115% |

The pooling effect on safety stock follows the square-root law. For $n$ independent variants with identical demand standard deviation $\sigma$, safety stock at a pooled (module) level is:

$$SS_{pooled} = z \sigma \sqrt{n} \quad \text{vs.} \quad SS_{separate} = n \cdot z \sigma$$

This is a standard statistical result assuming independence and equal variance; real-world correlation reduces the benefit.

---

### Lead Time and Availability Considerations

**Cumulative lead time (CLT)** for a configured product is determined by the longest path through the *selected* variant BOM:

$$CLT = \max_{p \in \text{paths}} \sum_{j \in p} LT_j$$

Since different options carry different lead times, the **delivery date promised** depends on configuration. Two related techniques:

- **Available-to-Promise (ATP):** Check module/component availability against the resolved variant BOM.
- **Capable-to-Promise (CTP):** Extend ATP to consider capacity and planned production for missing modules.

**Example**

| Selected Option | Component | Lead Time (weeks) |
| --- | --- | --- |
| Standard motor | Motor 1.5 kW (stocked) | 0 (in stock) |
| Custom motor | Motor 5.5 kW ATEX | 10 |
| Stainless cover | Stainless Cover | 3 |
| Final assembly | Assembly | 1 |

Delivery for a configuration with the ATEX motor is roughly $10 + 1 = 11$ weeks (assuming parallel supply and no capacity constraints), whereas the standard configuration ships in about $1$ week.

---

### Configuration to Production: Data Flow

```mermaid
sequenceDiagram
    participant Sales
    participant Configurator
    participant ERP as ERP / MRP
    participant Shop as Shop Floor
    participant Purch as Purchasing

    Sales->>Configurator: Select characteristics
    Configurator->>Configurator: Validate dependencies
    Configurator-->>Sales: Valid config, price, lead time
    Sales->>ERP: Create configured sales order
    ERP->>ERP: Resolve variant BOM and routing
    ERP->>ERP: Net requirements against stock and forecast
    ERP->>Purch: Purchase requisitions for missing parts
    ERP->>Shop: Production order (configured)
    Shop-->>ERP: Confirmations, actual consumption
    ERP-->>Sales: Delivery confirmation
```

---

### Example: End-to-End Walkthrough

**Product:** Industrial Pump `P-100` (ATO strategy).

**Configuration model**

| Characteristic | Values |
| --- | --- |
| `MOTOR_POWER` | 1.5, 3.0, 5.5 (kW) |
| `SEAL` | STD, CHEM |
| `MATERIAL` | STEEL, STAINLESS |

Theoretical variants: $3 \times 2 \times 2 = 12$. Modular BOM count: $3 + 2 + 2 = 7$ option modules plus 1 common assembly.

**Step 1: Planning.** Forecast 1,000 pumps for the quarter. Using the planning bill, MRP generates module-level requirements (450 units of the 3.0 kW motor, etc.).

**Step 2: Stock modules.** MRP nets against stock and creates planned orders for motors, seals, and covers.

**Step 3: Customer order.** Customer requests: `MOTOR_POWER=3.0`, `SEAL=CHEM`, `MATERIAL=STAINLESS`.

**Step 4: Configuration validation.** The system checks constraints (e.g., "CHEM seal requires STAINLESS"). The order is valid.

**Step 5: Variant BOM resolution.**

| Component | Qty | Reason |
| --- | --- | --- |
| Base Housing | 1 | Common |
| Impeller | 1 | Common |
| Motor 3.0 kW | 1 | `MOTOR_POWER = 3.0` |
| Seal Kit Chemical | 1 | `SEAL = CHEM` |
| Stainless Cover | 1 | `MATERIAL = STAINLESS` |

**Step 6: Consumption and reservation.** The order consumes forecast for the three chosen modules; stock is reserved if available.

**Step 7: Assembly order.** A final assembly order is released with the resolved BOM and routing.

**Output**

```text
Configured Sales Order SO-10045
  Material: P-100 (configurable)
  Configuration: MOTOR_POWER=3.0; SEAL=CHEM; MATERIAL=STAINLESS
  Resolved BOM: 5 components
  Requirements: reserved from stock (all available)
  Promise date: today + 1 week
  Production Order: PO-77120 (Final Assembly)
```

This output is illustrative; identifiers and fields vary by system.

---

### Implementation Considerations

#### Data Model Sketch

```sql
-- Illustrative relational model for a simple configurable-BOM design
CREATE TABLE characteristic (
    char_id      INT PRIMARY KEY,
    name         VARCHAR(50) NOT NULL
);

CREATE TABLE char_value (
    value_id     INT PRIMARY KEY,
    char_id      INT REFERENCES characteristic(char_id),
    value_code   VARCHAR(30) NOT NULL
);

CREATE TABLE super_bom_line (
    line_id      INT PRIMARY KEY,
    product_id   INT NOT NULL,
    component_id INT NOT NULL,
    quantity     NUMERIC(12,3) NOT NULL,
    condition_id INT NULL   -- references selection condition
);

CREATE TABLE selection_condition (
    condition_id INT PRIMARY KEY,
    char_id      INT REFERENCES characteristic(char_id),
    value_id     INT REFERENCES char_value(value_id)
);

CREATE TABLE configured_order_line (
    order_line_id INT PRIMARY KEY,
    product_id    INT NOT NULL,
    quantity      NUMERIC(12,3) NOT NULL
);

CREATE TABLE order_config (
    order_line_id INT REFERENCES configured_order_line(order_line_id),
    char_id       INT REFERENCES characteristic(char_id),
    value_id      INT REFERENCES char_value(value_id),
    PRIMARY KEY (order_line_id, char_id)
);
```

#### BOM Resolution Logic (Python)

```python
from dataclasses import dataclass
from typing import Dict, List, Optional

@dataclass
class BomLine:
    component: str
    qty: float
    condition: Optional[Dict[str, str]] = None  # {characteristic: required_value}

def resolve_bom(super_bom: List[BomLine], config: Dict[str, str]) -> List[BomLine]:
    """Return the variant BOM: lines with no condition, or whose condition matches config."""
    resolved = []
    for line in super_bom:
        if not line.condition:
            resolved.append(line)
        elif all(config.get(k) == v for k, v in line.condition.items()):
            resolved.append(line)
    return resolved

def validate(config: Dict[str, str]) -> List[str]:
    """Simple constraint checks; returns list of violations."""
    errors = []
    if config.get("SEAL") == "CHEM" and config.get("MATERIAL") != "STAINLESS":
        errors.append("CHEM seal requires STAINLESS material")
    return errors

super_bom = [
    BomLine("Base Housing", 1),
    BomLine("Impeller", 1),
    BomLine("Motor 1.5kW", 1, {"MOTOR_POWER": "1.5"}),
    BomLine("Motor 3.0kW", 1, {"MOTOR_POWER": "3.0"}),
    BomLine("Motor 5.5kW", 1, {"MOTOR_POWER": "5.5"}),
    BomLine("Seal Std", 1, {"SEAL": "STD"}),
    BomLine("Seal Chem", 1, {"SEAL": "CHEM"}),
    BomLine("Steel Cover", 1, {"MATERIAL": "STEEL"}),
    BomLine("Stainless Cover", 1, {"MATERIAL": "STAINLESS"}),
]

config = {"MOTOR_POWER": "3.0", "SEAL": "CHEM", "MATERIAL": "STAINLESS"}

errors = validate(config)
if errors:
    raise ValueError("; ".join(errors))

for line in resolve_bom(super_bom, config):
    print(f"{line.component:<18} x {line.qty}")
```

**Output**

```text
Base Housing       x 1
Impeller           x 1
Motor 3.0kW        x 1
Seal Chem          x 1
Stainless Cover    x 1
```

#### Common ERP Implementation Patterns

| System | Typical Mechanism | Notes |
| --- | --- | --- |
| SAP ERP / S/4HANA | Variant Configuration (VC), super BOM, super routing, planning with strategy groups (e.g., 25 planning w/o final assembly, 81 for configurable MTO in some setups) | Strategy numbers and behavior vary by release and customizing; verify in your system |
| Oracle EBS / Fusion | Configure-to-Order, Model BOMs, Option Classes, ATO models | Model/option class BOM structure with planning percentages |
| Microsoft Dynamics 365 SCM | Product configuration models (constraint-based), product dimensions | Configuration models use constraint solver-style rules |
| Odoo | Product templates with attributes, variant BOM applicability, configurator | Suited to simpler configurations |
| Infor / IFS / QAD | Product configurator modules with rule-based BOM generation | Varies by module |

[Unverified] The specific SAP strategy group numbers and vendor feature names above are commonly cited but depend on release and customizing; confirm against vendor documentation for your version.

---

### Performance and Data Governance Considerations

- **Rule complexity:** Deeply nested constraints can slow configuration validation; behavior varies by engine.
- **BOM explosion cost:** Resolving variant BOMs at MRP run time for many configured orders can be expensive [Inference]; some systems persist resolved order BOMs for stability.
- **Master data ownership:** Configuration rules require engineering, sales, and planning alignment; unowned rules lead to invalid or unbuildable configurations.
- **Change management:** Engineering changes to super BOMs must propagate to open configured orders using effectivity or change-number logic.
- **Testing:** Maintain a regression suite of representative configurations and expected variant BOMs.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Forecasting at end-item level | Highly erratic demand, poor accuracy | Forecast at family/module level with planning bills |
| Planning percentages not maintained | Chronic shortages or excess of options | Periodically review mix from sales history |
| Double-counting demand (forecast + orders) | Excess inventory | Configure forecast consumption correctly |
| Invalid configurations reaching production | Rework, scrap, delivery delays | Enforce constraints at order entry |
| Ignoring option lead times in promise dates | Missed delivery commitments | Use configuration-aware ATP/CTP |
| Over-modularizing | Complexity and integration cost | Modularize where demand pooling and reuse justify it |
| Incorrect overplanning | Excess safety inventory | Base overplanning on measured mix variability |

---

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Configuration validity rate | % of configured orders passing without manual correction |
| Module forecast accuracy | Accuracy of option-mix forecast (e.g., WMAPE at module level) |
| Order-to-delivery lead time by configuration class | Actual vs. promised delivery |
| Inventory turns at module level | Cost of goods / average module inventory |
| Engineering-change propagation time | Time from BOM change to effective in open orders |

Weighted MAPE for module forecasts:

$$WMAPE = \frac{\sum_t |A_t - F_t|}{\sum_t A_t}$$

where $A_t$ is actual demand and $F_t$ is forecast in period $t$.

---

### Conclusion

MRP for configurable products replaces the assumption of a fixed set of end items with a layered approach: **forecast and stock at the module level**, **resolve the exact BOM at order time through a configuration model**, and **use forecast consumption, planning percentages, and ATP/CTP logic** to reconcile the two. The decisive choices are the position of the decoupling point, the granularity of modularization, and the governance of configuration rules. Behavior and terminology differ across ERP platforms, so the concepts should be mapped to the specific system's configuration engine and planning parameters.

---

### Related Topics

- Planning Bills of Material and Planning Percentages in Detail
- Two-Level Master Production Scheduling and Final Assembly Scheduling
- Forecast Consumption Strategies (Backward/Forward Windows)
- Available-to-Promise (ATP) and Capable-to-Promise (CTP)
- Constraint-Based Configurators and Rule Engines
- Engineering Change Management and BOM Effectivity for Configured Orders
- Assemble-to-Order vs. Make-to-Order Planning Strategies
- Variant Costing and Pricing for Configured Products
- Mass Customization and Postponement Strategies
- Demand Pooling and Safety Stock Optimization at Module Level