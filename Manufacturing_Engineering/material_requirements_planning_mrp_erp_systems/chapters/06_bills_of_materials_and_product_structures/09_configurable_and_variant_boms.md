## Configurable and Variant BOMs


A **configurable BOM** (also called a **variant BOM**, **configuration BOM**, or **generic BOM**) is a single, rule-driven product structure from which a **specific, buildable BOM** is derived for each customer order or product variant. Instead of maintaining one BOM per finished configuration (which becomes unmanageable when options multiply), the organization maintains **one master structure** containing all possible components, together with **selection conditions** (dependencies, rules, or constraints) that determine which components apply to a given set of characteristic values. When a customer selects options, a **configurator** evaluates the rules and produces a **resolved BOM** (the *variant*, *configured BOM*, or *order BOM*) that MRP can plan and production can build. This topic covers the data structures, rule logic, resolution algorithms, ERP implementation patterns, lifecycle behavior, and governance of configurable and variant BOMs, and contrasts them with planning bills, modular bills, and alternate BOMs.

### 1. Core Concepts and Terminology

**Key Points**

- **Configurable product (generic item)**: a product that can be built in many variants from one master definition; it is not built or stocked as the generic item itself.
- **Variant**: a specific, fully resolved configuration of a configurable product.
- **Characteristic (feature, attribute)**: a property that distinguishes variants, for example *Color*, *Motor Power*, *Voltage*.
- **Characteristic value (option)**: a permitted value of a characteristic, for example *Color = Red*.
- **Configuration**: the complete set of characteristic-value selections for one product instance.
- **Super BOM (150% BOM, maximum BOM, master BOM)**: a BOM that contains every component that could appear in any variant (the union of all variant BOMs).
- **Selection condition (dependency, rule, filter)**: a logical expression attached to a BOM line that includes the line only when the configuration satisfies it.
- **Configuration model (knowledge base)**: the complete set of characteristics, values, dependencies, and constraints defining valid configurations.
- **Constraint / compatibility rule**: a rule that forbids or requires combinations of values.
- **Resolved BOM (variant BOM, order BOM)**: the BOM produced by evaluating selection conditions against a configuration.
- **Configurator**: the engine (in ERP, CPQ, or PLM) that guides selection, validates constraints, and produces the resolved BOM and price.
- **Configure-to-order (CTO)**: a strategy where a resolved BOM is created from the customer's order.
- **Engineer-to-order (ETO)**: a strategy where new design work may be needed for an order; variants may involve custom-engineered components.
- **Variant explosion**: the combinatorial growth of the number of possible variants as characteristics increase.
- **Predefined variant**: a variant with its own item number and stored BOM, created in advance (contrast with order-specific configuration).

### 2. The Variant Explosion Problem

Configurable BOMs exist because the number of possible configurations grows multiplicatively:

$$N_{\text{variants}} = \prod_{k=1}^{K} n_k$$

where $K$ is the number of characteristics and $n_k$ is the number of allowed values of characteristic $k$.

**Example.** An industrial gearbox with 6 gear ratios, 4 housing materials, 3 mounting styles, 5 shaft diameters, and 4 seal types:

$$N_{\text{variants}} = 6 \times 4 \times 3 \times 5 \times 4 = 1{,}440$$

Maintaining 1,440 separate BOMs (each with its own revision history) would be error-prone, and any change to a shared component would require editing hundreds of BOMs. A configurable BOM stores the structure **once**, with rules, and derives variants on demand.

**Constraint effect.** Constraints reduce the valid space. If the number of valid configurations is $N_{\text{valid}} \le N_{\text{variants}}$, the **validity ratio** is:

$$\rho = \frac{N_{\text{valid}}}{N_{\text{variants}}}$$

Low $\rho$ indicates a heavily constrained product, where a configurator with constraint checking is essential to prevent unbuildable orders.

### 3. The Super BOM Concept

The **super BOM** (also called the *150% BOM* or *maximum BOM*) contains the union of all components used in any variant, each with a selection condition:

$$\text{SuperBOM}(P) = \bigcup_{v \in \text{Variants}(P)} \text{BOM}(v)$$



$$\text{ResolvedBOM}(P, \mathbf{x}) = \{ \ell \in \text{SuperBOM}(P) \;:\; \text{cond}(\ell)(\mathbf{x}) = \text{TRUE} \}$$

where $\mathbf{x}$ is the configuration (vector of characteristic values) and $\text{cond}(\ell)$ is the selection condition on line $\ell$ (lines without a condition are always included).

```mermaid
flowchart TD
    CM["Configuration Model: characteristics, values, constraints"] --> CFG["Configurator"]
    CO["Customer selections (order)"] --> CFG
    CFG -->|"Validate constraints"| VAL{"Valid?"}
    VAL -->|"No"| ERR["Reject or guide correction"]
    VAL -->|"Yes"| RES["Resolve selection conditions on Super BOM"]
    SB["Super BOM (all possible components with conditions)"] --> RES
    RES --> VB["Resolved (variant) BOM"]
    VB --> MRP["MRP: planning, procurement, production order"]
    VB --> PRC["Pricing and costing"]
```

**Example: super BOM for a gearbox (excerpt).**

```plaintext
Super BOM: GBX-CFG (configurable gearbox)

Line  Component   Description           Qty   Selection Condition
10    HSG-AL      Housing, aluminum     1     MATERIAL = 'ALU'
20    HSG-CI      Housing, cast iron    1     MATERIAL = 'CAST_IRON'
30    HSG-SS      Housing, stainless    1     MATERIAL = 'STAINLESS'
40    GR-R10      Gear set, ratio 10:1  1     RATIO = 10
50    GR-R20      Gear set, ratio 20:1  1     RATIO = 20
60    SHF-20      Shaft, 20 mm          1     SHAFT_DIA = 20
70    SHF-30      Shaft, 30 mm          1     SHAFT_DIA = 30
80    SEAL-STD    Seal, standard        2     SEAL = 'STD'
90    SEAL-CHM    Seal, chemical        2     SEAL = 'CHEM'
100   BOLT-M8     Bolt M8               8     (always)
110   FLG-XL      Flange, extra large   1     MOUNT = 'FLANGE' AND SHAFT_DIA = 30
```

For the configuration `MATERIAL=ALU, RATIO=20, SHAFT_DIA=30, SEAL=CHEM, MOUNT=FLANGE`, the resolved BOM contains lines 10, 50, 70, 90, 100, and 110.

### 4. Selection Conditions and Rule Types

Selection conditions are logical expressions over characteristic values. Common rule types:

| Rule type | Purpose | Example |
| --- | --- | --- |
| **Selection condition (BOM filter)** | Include or exclude a BOM line | `COLOR = 'RED'` |
| **Precondition** | Restrict which values are available | Value `'22kW'` allowed only if `FRAME IN ('L','XL')` |
| **Constraint** | Enforce relationships between characteristics | `IF TOWING = 'YES' THEN COOLING = 'HD'` |
| **Procedure (derivation)** | Compute one value from others | `LENGTH = 2 * RADIUS + 10` |
| **Default** | Pre-fill a value | `VOLTAGE` defaults to `'230V'` |
| **Quantity formula** | Compute component quantity from characteristics | `QTY = CEIL(WIDTH / 600)` |
| **Pricing rule** | Adjust price by selection | `SURCHARGE(ALU) = 120` |

**Boolean logic.** Conditions combine with $\wedge$ (AND), $\vee$ (OR), and $\neg$ (NOT):

$$\text{cond}(\ell) = (\text{MATERIAL} = \text{STAINLESS}) \wedge \neg(\text{SEAL} = \text{STD})$$

**Quantity formulas.** Rule-driven quantities enable one BOM line to scale with the configuration:

$$Q_\ell(\mathbf{x}) = f_\ell(\mathbf{x})$$

For example, a rail system where the number of brackets depends on rail length $L$ (mm) and maximum bracket spacing $s$ (mm):

$$Q_{\text{bracket}}(L) = \left\lceil \frac{L}{s} \right\rceil + 1$$

For $L = 2{,}450$ and $s = 600$: $Q = \lceil 4.083 \rceil + 1 = 6$ brackets.

### 5. Resolution Algorithm

**Python: evaluating a super BOM against a configuration**

```python
import math

super_bom = [
    {"line": 10,  "comp": "HSG-AL",   "qty": 1, "cond": lambda x: x["MATERIAL"] == "ALU"},
    {"line": 20,  "comp": "HSG-CI",   "qty": 1, "cond": lambda x: x["MATERIAL"] == "CAST_IRON"},
    {"line": 50,  "comp": "GR-R20",   "qty": 1, "cond": lambda x: x["RATIO"] == 20},
    {"line": 40,  "comp": "GR-R10",   "qty": 1, "cond": lambda x: x["RATIO"] == 10},
    {"line": 70,  "comp": "SHF-30",   "qty": 1, "cond": lambda x: x["SHAFT_DIA"] == 30},
    {"line": 90,  "comp": "SEAL-CHM", "qty": 2, "cond": lambda x: x["SEAL"] == "CHEM"},
    {"line": 100, "comp": "BOLT-M8",  "qty": 8, "cond": None},
    {"line": 110, "comp": "FLG-XL",   "qty": 1,
     "cond": lambda x: x["MOUNT"] == "FLANGE" and x["SHAFT_DIA"] == 30},
    {"line": 120, "comp": "BRKT",
     "qty": lambda x: math.ceil(x["RAIL_LEN"] / 600) + 1, "cond": None},
]

def resolve(super_bom, config):
    resolved = []
    for ln in super_bom:
        cond = ln["cond"]
        if cond is None or cond(config):
            qty = ln["qty"](config) if callable(ln["qty"]) else ln["qty"]
            resolved.append((ln["line"], ln["comp"], qty))
    return sorted(resolved)

cfg = {"MATERIAL": "ALU", "RATIO": 20, "SHAFT_DIA": 30,
       "SEAL": "CHEM", "MOUNT": "FLANGE", "RAIL_LEN": 2450}

for row in resolve(super_bom, cfg):
    print(row)
```

**Output**

```plaintext
(10, 'HSG-AL', 1)
(50, 'GR-R20', 1)
(70, 'SHF-30', 1)
(90, 'SEAL-CHM', 2)
(100, 'BOLT-M8', 8)
(110, 'FLG-XL', 1)
(120, 'BRKT', 6)
```

**Multi-level resolution.** In real structures, resolution is applied at every level: each subassembly can itself be configurable, and characteristics are inherited or mapped from parent to child (for example, a parent's `COLOR` value is passed as the child's `PAINT_COLOR`). The resolved multi-level BOM is then exploded by MRP as a normal BOM.

**Constraint checking (validation) before resolution.**

```python
constraints = [
    ("22kW motor needs Large or XL frame",
     lambda x: not (x.get("MOTOR") == "22kW" and x.get("FRAME") not in ("L", "XL"))),
    ("Towing requires heavy-duty cooling",
     lambda x: not (x.get("TOWING") == "YES" and x.get("COOLING") != "HD")),
]

def validate(config):
    return [msg for msg, rule in constraints if not rule(config)]

print(validate({"MOTOR": "22kW", "FRAME": "S", "TOWING": "YES", "COOLING": "STD"}))
```

**Output**

```plaintext
['22kW motor needs Large or XL frame', 'Towing requires heavy-duty cooling']
```

### 6. Configurable BOM Strategies

Organizations use several strategies for representing variants, differing in where the variant is created and stored.

| Strategy | Description | Storage of variant | Typical fit |
| --- | --- | --- | --- |
| **Predefined (stocked) variants** | Every sellable variant has its own item number and BOM | Permanent item and BOM | Small variant counts, make-to-stock |
| **Variant BOM via super BOM (dependency-based)** | One super BOM plus dependencies; variant derived per order or per material | Derived; optionally stored as a variant item | Moderate-to-large variant spaces |
| **Order-specific (configure-to-order) BOM** | Resolved BOM exists only for the order (sales order BOM) | Attached to the order line | Make-to-order and assemble-to-order |
| **Planning-bill approach (modular)** | Mix forecast by percentages; no configuration resolved until order | None until FAS | Forecast-driven ATO families (see Planning Bills and Modular Bills) |
| **Engineer-to-order (project) BOM** | Custom design creates new items and BOM lines per project | Project-specific items | ETO, capital equipment |

**Choosing a strategy (decision guide).**

```mermaid
flowchart TD
    Q1{"Are variants few (dozens) and repeat orders common?"} -->|"Yes"| PDV["Predefined variants with own item numbers"]
    Q1 -->|"No"| Q2{"Is demand forecastable at family and option level, and lead time to customer short?"}
    Q2 -->|"Yes"| PLN["Planning bills and modular BOMs plus final assembly schedule"]
    Q2 -->|"No"| Q3{"Does every order fit the configuration model, no new engineering?"}
    Q3 -->|"Yes"| CTO["Configurable super BOM: order-specific resolved BOM"]
    Q3 -->|"No"| ETO["Engineer-to-order project BOM"]
```

These strategies combine: a common pattern uses **planning bills** to forecast modules and long-lead material and a **configurable BOM** to resolve the actual order at final assembly.

### 7. Variant Items: Materializing a Configuration

Some ERP systems distinguish between the **configurable material** (the generic item) and **variants** (the materialized items):

- **Configurable item (generic)**: carries the super BOM and the configuration model; never produced itself.
- **Variant item (materialized)**: created for a specific configuration, receives its own item number, and may be stocked, costed, and planned individually.
- **Sales-order-specific item (order BOM)**: the variant exists only in the context of the sales order line and is planned and costed as make-to-order stock.

**Variant creation policies**

| Policy | Behavior | Consideration |
| --- | --- | --- |
| **Create on demand** | New variant item on first order with that configuration | Item master growth over time |
| **Match existing** | Reuse an existing variant if the configuration matches | Requires configuration-signature matching |
| **Never create (order BOM only)** | Configuration lives on the order | No stock reuse across orders |

**Configuration signature (for matching variants).** A canonical hash of the sorted characteristic-value pairs identifies equal configurations:

```python
import hashlib, json

def config_signature(config):
    canonical = json.dumps(config, sort_keys=True, separators=(",", ":"))
    return hashlib.sha256(canonical.encode()).hexdigest()[:16]

a = {"MATERIAL": "ALU", "RATIO": 20, "SEAL": "CHEM"}
b = {"SEAL": "CHEM", "RATIO": 20, "MATERIAL": "ALU"}
print(config_signature(a) == config_signature(b))
```

**Output**

```plaintext
True
```

Matching by signature lets the system reuse an existing variant (and its stock or routing) rather than creating a duplicate.

### 8. Routing, Costing, and Pricing for Configured Products

**Routing.** Operations can be configurable in the same way as components: each operation carries a selection condition, so a stainless housing adds a passivation step while an aluminum housing does not. The resolved routing lists only the applicable operations, and operation durations can use formulas driven by characteristics.

**Costing.** The resolved BOM (and routing) supports a per-variant cost roll-up:

$$Cost(v) = \sum_{\ell \in \text{ResolvedBOM}(v)} Q_\ell \, Cost(c_\ell) \; + \; \sum_{o \in \text{ResolvedRouting}(v)} t_o \, r_o$$

where $t_o$ is operation time and $r_o$ the resource rate. Standard cost for the *generic* item is not meaningful; costing occurs per variant or per order.

**Pricing.** Price can be computed as a base price plus option-dependent adjustments:

$$Price(\mathbf{x}) = P_{\text{base}} + \sum_{k} \Delta P_k(x_k) + \sum_{\text{combos}} \Delta P_{\text{combo}}$$

The configurator evaluates pricing rules alongside BOM resolution so the quote and the build definition come from the same configuration.

**Worked example.**

| Item | Selected value | Price adjustment |
| --- | --- | --- |
| Base gearbox |  | 1,000 |
| Material | Stainless | +250 |
| Ratio | 20:1 | +80 |
| Seal | Chemical | +60 |
| Mount | Flange | +40 |
| **Total price** |  | **1,430** |

### 9. Configurable BOMs in MRP and Planning

- **Order BOM drives planning.** Once resolved, the variant BOM is exploded by MRP with normal netting, lot sizing, and lead-time offsetting (for order-specific BOMs, typically lot-for-lot and pegged to the order).
- **Make-to-order stock (order-specific inventory).** Components resolved for a specific order may be planned and reserved specifically for that order ("special stock" or hard pegging), preventing consumption by other orders (see Where-Used Reports and Pegging).
- **Long-lead components.** For long-lead items, waiting for the order to resolve the BOM delays delivery. Combine with planning bills: forecast modules ahead, resolve the configuration at final assembly.
- **Lead-time impact.** Delivery lead time equals the resolution time plus the longest path through the resolved BOM that is not covered by stock; the cumulative lead time of the resolved structure applies.
- **Low-level codes.** Assigned on the super BOM (union of all possible structures) so that any variant explosion is processed in a safe order.
- **Low-level code consideration:** because a super BOM includes all possible components, the maximum depth over all variants determines the LLC, which can exceed the depth of any single resolved variant.
- **Forecasting configurable products.** Forecast at family or module level, using option percentages, rather than at variant level.

$$LLC_{\text{super}}(c) = \max_{v \in \text{Variants}} LLC_v(c)$$

### 10. Alternate BOMs vs. Variant BOMs vs. Configurable BOMs

These terms are often confused. They address different problems:

| Dimension | Alternate BOM | Variant BOM (derived) | Configurable BOM (super BOM + rules) |
| --- | --- | --- | --- |
| Purpose | Different way to make the *same* item (different plant, lot size, process) | A specific *different* product variant | Generate many variants from one structure |
| Result item | Same item number | Distinct variant item (or order line) | Distinct variant or order-specific BOM |
| Selection basis | Plant, quantity, date, routing | Fixed variant definition | Characteristic values and rules |
| Rule engine | Simple selection (priority, lot-size range) | None or simple | Dependencies and constraints |
| Example | Widget built in Plant A vs. Plant B | Widget-Red, Widget-Blue as separate items | Widget with Color, Size, Finish selected per order |
| Change impact | Update alternate | Update each variant BOM | Update super BOM once |

**Alternate BOM.** Two BOMs for the same item, chosen by planning rules (lot-size range, plant, date, or priority). The output is the same product; only the recipe differs.

**Variant BOM.** A BOM for one specific variation of a product, often created by copying a base BOM and editing it. Multiple independent variant BOMs risk divergence and duplicated maintenance.

**Configurable BOM.** A single master with rules that generates variants, reducing duplication.

### 11. Data Model

```sql
CREATE TABLE characteristic (
    char_id      VARCHAR(30) PRIMARY KEY,
    description  VARCHAR(100),
    data_type    VARCHAR(10)          -- 'ENUM', 'NUMERIC', 'BOOLEAN', 'TEXT'
);

CREATE TABLE char_value (
    char_id      VARCHAR(30) REFERENCES characteristic(char_id),
    value_code   VARCHAR(30),
    description  VARCHAR(100),
    PRIMARY KEY (char_id, value_code)
);

CREATE TABLE config_model (
    model_id     VARCHAR(30) PRIMARY KEY,
    item_id      VARCHAR(30) NOT NULL,       -- configurable (generic) item
    version      VARCHAR(10),
    status       VARCHAR(12)
);

CREATE TABLE bom_line (
    bom_id       BIGINT,
    line_no      INT,
    component_id VARCHAR(30) NOT NULL,
    qty_per      NUMERIC(14,5),
    qty_formula  TEXT,                       -- optional expression
    sel_cond     TEXT,                       -- selection condition (expression)
    PRIMARY KEY (bom_id, line_no)
);

CREATE TABLE config_constraint (
    constraint_id BIGINT PRIMARY KEY,
    model_id      VARCHAR(30) REFERENCES config_model(model_id),
    description   VARCHAR(200),
    rule_expr     TEXT NOT NULL              -- e.g., 'MOTOR=22kW -> FRAME IN (L,XL)'
);

CREATE TABLE order_configuration (
    order_line_id BIGINT,
    char_id       VARCHAR(30),
    value_code    VARCHAR(30),
    PRIMARY KEY (order_line_id, char_id)
);
```

**Implementation notes**

- Selection conditions are stored as expressions evaluated by the configuration engine; storing them as free text requires a parser and strict validation to prevent invalid or unsafe expressions.
- Configuration models are versioned; an order should reference the model version in force when it was configured, so later rule changes do not silently alter existing orders.
- The resolved BOM should be **stored (snapshotted)** on the order or production order, so a later change to the super BOM does not rewrite the definition of a released order.

### 12. Change Management and Versioning

- **Single point of change.** A component change is made once in the super BOM (with effectivity), and every future variant inherits it, the principal maintenance advantage.
- **Engineering change impact.** Where-used analysis on the super BOM shows which conditions and lines are affected; simulation resolves representative configurations to verify outcomes before release.
- **Model versioning.** Changes to characteristics, values, or rules create a new model version with effectivity; open orders remain on the version under which they were configured, or are explicitly re-resolved under a controlled process.
- **Regression testing.** A test suite of representative and boundary configurations is resolved before and after every change; differences in resolved BOMs are reviewed.
- **Test-suite coverage estimate.** Exhaustive testing is impractical when $N_{\text{valid}}$ is large; pairwise (all-pairs) coverage is a commonly used reduction, requiring far fewer configurations than the full space while covering every pair of characteristic values at least once.

**Python: simple regression diff of resolved BOMs**

```python
def diff_boms(before, after):
    b = {c: q for _, c, q in before}
    a = {c: q for _, c, q in after}
    added   = {c: a[c] for c in a.keys() - b.keys()}
    removed = {c: b[c] for c in b.keys() - a.keys()}
    changed = {c: (b[c], a[c]) for c in a.keys() & b.keys() if a[c] != b[c]}
    return added, removed, changed

before = [(10, "HSG-AL", 1), (50, "GR-R20", 1), (100, "BOLT-M8", 8)]
after  = [(10, "HSG-AL", 1), (50, "GR-R20", 1), (100, "BOLT-M8", 10), (130, "WSHR", 10)]
print(diff_boms(before, after))
```

**Output**

```plaintext
({'WSHR': 10}, {}, {'BOLT-M8': (8, 10)})
```

### 13. Practical Scenario: Configurable Industrial Pump Manufacturer

**Situation.** A manufacturer sells the pump family "PMP-C" with characteristics Casing Material (Cast Iron, Bronze, Stainless), Impeller Diameter (150, 180, 210 mm), Motor Power (3, 5.5, 7.5 kW), Seal Type (Mechanical, Packing), and Voltage (230 V, 400 V). The number of raw combinations is $3 \times 3 \times 3 \times 2 \times 2 = 108$, but constraints (for example, the 210 mm impeller requires the 7.5 kW motor; Bronze casing is not offered with Packing seals) reduce the valid set.

**Constraint effect.** Suppose the constraints eliminate 40 combinations:

$$N_{\text{valid}} = 108 - 40 = 68, \qquad \rho = \frac{68}{108} \approx 0.63$$

**Workflow.**

1. The sales engineer selects characteristics in the configurator; constraints prevent invalid choices in real time.
2. The configurator computes the price from the base price and surcharges.
3. On order confirmation, the system resolves the super BOM and routing, producing an order BOM with, for example, a stainless casing, 180 mm impeller, 5.5 kW motor, mechanical seal, and 400 V wiring harness.
4. MRP explodes the order BOM: long-lead castings are covered by a planning-bill forecast of casing modules (see Modular Bills and Option Percentages); the motor and seal are procured or drawn from stock and pegged to the order.
5. The production order carries the resolved BOM and routing (including a passivation operation triggered by the stainless casing).
6. The as-built configuration is recorded against the pump's serial number for service (see the Service BOM in the prior topic on BOM views).

**Change example.** Engineering replaces the mechanical seal with an improved part. Editing the single super BOM line (with an effectivity date) updates every future variant; a regression run confirms that all sampled configurations still resolve to complete, buildable BOMs and highlights the changed seal line.

**Conclusion.** The configurable BOM replaces 68 separately maintained variants with one governed structure, keeps quote, price, BOM, and routing consistent for each order, and makes engineering changes a single-point edit.

### 14. Benefits and Trade-Offs

| Benefit | Trade-Off / Risk |
| --- | --- |
| One master structure instead of hundreds or thousands of BOMs | Rule complexity requires specialist skills and disciplined governance |
| Single-point engineering change | A faulty rule can corrupt many variants at once |
| Consistent quote, price, BOM, and routing | Configurator and model maintenance effort |
| Constraint checking prevents unbuildable orders | Missing or wrong constraints allow invalid configurations or block valid ones |
| Supports mass customization and short quote cycles | Long-lead components still require forecasting (planning bills) to meet delivery times |
| Reuse of components and modules across variants | Performance cost for large multi-level configurations |
| Order-specific traceability of the as-built configuration | Order-specific stock can reduce inventory pooling and reuse |

### 15. Common Pitfalls

- **Super BOM bloat**: accumulating obsolete lines and conditions without cleanup, making the structure hard to read and test.
- **Overlapping or contradictory conditions** that include two mutually exclusive components (for example, both a stainless and an aluminum housing) in one resolved BOM.
- **Uncovered configurations**: valid combinations for which no line satisfies a needed function, producing incomplete BOMs (for example, no housing selected).
- **Missing default values**, forcing incomplete configurations to fail resolution.
- **Constraints only in the sales tool**, not in the ERP, so orders entered by other channels bypass validation.
- **Model changes without versioning**, silently altering open orders.
- **Not snapshotting the resolved BOM**, so later master-data changes rewrite what was actually built.
- **Treating the generic item as inventory**: attempting to stock, plan, or cost the configurable item itself.
- **Ignoring routing and pricing configurability**, leaving cost and lead time inaccurate for variants.
- **Too many variants materialized as items**, bloating the item master when order-specific BOMs would suffice.
- **Weak testing**: no regression suite of representative and boundary configurations.
- **Confusing alternates with variants** and modeling one as the other, producing wrong planning behavior.
- **Excess dependency depth**: deeply chained derivations that are difficult to trace and debug.

**Validation checklist**

1. Every characteristic has a defined value set, and every value used in a condition exists in that set.
2. For each valid configuration in a representative test suite, the resolved BOM is complete (all functional positions filled exactly once) and contains no mutually exclusive components.
3. Constraints are enforced in every order-entry channel and in the ERP, not only in the front-end tool.
4. Configuration models are versioned, and each order records its model version.
5. The resolved BOM and routing are snapshotted on the order or production order.
6. Quantity formulas are tested at boundary values (minimum, maximum, and rounding cases).
7. Low-level codes and cycle checks are computed on the super BOM.
8. Regression differences after every model or BOM change are reviewed and approved.
9. Costing and pricing rules are tested against the same configurations as the BOM.

**Key Points**

- A configurable BOM stores a **super BOM** (all possible components) with **selection conditions**; a configurator resolves it into a specific **variant or order BOM** per configuration.
- It addresses variant explosion, where $N_{\text{variants}} = \prod n_k$, by maintaining one structure plus rules instead of many BOMs.
- Rule types include selection conditions, preconditions, constraints, derivations, defaults, quantity formulas, and pricing rules.
- Strategies range from predefined variants to order-specific configured BOMs and engineer-to-order; planning bills often complement configurable BOMs to forecast long-lead modules.
- Resolved BOMs feed MRP, costing, routing, and pricing consistently, and should be snapshotted on the order.
- Alternate BOMs, variant BOMs, and configurable BOMs solve different problems and should not be conflated.
- Governance (model versioning, constraint coverage, regression testing) determines whether a configurable BOM remains reliable as products evolve.

**Related Topics**

- Product Configurators and Constraint-Based Configuration
- Planning Bills and Super Bills
- Modular Bills and Option Percentages
- Alternate BOMs and BOM Selection Rules
- Configure-to-Order, Assemble-to-Order, and Engineer-to-Order Strategies
- Engineering Change Control and Effectivity
- Order-Specific Stock and Project-Based Pegging
- Configurable Routings and Operations
- CPQ (Configure, Price, Quote) Integration with ERP
- Engineering, Manufacturing, Sales, and Service BOMs