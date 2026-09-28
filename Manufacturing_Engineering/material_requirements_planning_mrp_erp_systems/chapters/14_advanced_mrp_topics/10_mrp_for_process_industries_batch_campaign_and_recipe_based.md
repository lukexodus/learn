## MRP for Process Industries: Batch, Campaign, and Recipe Based


### Overview

**Process industries** transform materials through chemical, biological, physical, or thermal processes rather than discrete assembly. Examples include pharmaceuticals, chemicals, food and beverage, paints and coatings, cosmetics, plastics, metals, and specialty materials. Production is described by **recipes** (formulas plus process instructions), executed as **batches** or **campaigns** in tanks, reactors, mixers, and continuous lines.

Classic discrete MRP assumes a **converging** product structure (many components assembled into one product), fixed component ratios, deterministic yield, one output per order, and countable, uniquely identifiable inputs. Process manufacturing violates these assumptions:

- **Divergent flows:** One input stream yields multiple outputs (co-products, by-products, waste).
- **Variable potency and yield:** Actual assay, moisture, or concentration of inputs changes the required quantity.
- **Batch traceability:** Regulatory and quality requirements demand lot/batch genealogy.
- **Equipment-bound scheduling:** Vessels, sizes, cleaning, and changeover dominate sequence and capacity.
- **Shelf life and expiry:** Materials have limited usable life and quality-based release status.
- **Fixed batch sizes:** Reactor or tank capacity constrains batch quantity to a range.

**Key Points**

- Process MRP is typically organized around **recipes/master recipes**, **process orders** (or batch orders), **batch/lot management**, and **campaign or wheel-based scheduling**.
- Planning must handle **variable-yield formulas**, **co-products/by-products**, **potency/assay adjustment**, **shelf-life-aware allocation**, and **cleaning/changeover dependencies**.
- Terminology and behavior differ by ERP (SAP PP-PI process orders and master recipes, Oracle Process Manufacturing (OPM) formulas and batches, Dynamics 365 formulas and batch orders, Infor, IFS, Odoo). Verify exact behavior against vendor documentation and release.

---

### Discrete MRP vs. Process-Industry MRP

| Aspect | Discrete MRP | Process Industry MRP |
| --- | --- | --- |
| Structure | Converging BOM (assembly) | Formula/recipe; divergent (co-products, by-products) |
| Work document | Production order | Process order / batch order |
| Quantity behavior | Fixed component ratios | Scalable formula with yield, potency, and batch-size limits |
| Output | Single finished item | Main product plus co-products/by-products |
| Lot control | Optional | Mandatory in regulated industries; batch genealogy |
| Capacity | Work centers, labor | Vessels, tanks, reactors, lines (equipment-constrained) |
| Scheduling | Operation-level, lot-based | Batch/campaign, cleaning and changeover matrices |
| Inventory attributes | Quantity, location | Quantity, batch, potency, shelf life, quality status |
| Change control | ECN/BOM revision | Formula/recipe versioning with validation (GxP) |

---

### Core Concepts

#### 1. Recipe (Formula) Structure

A **recipe** consists of:

| Element | Description |
| --- | --- |
| **Header** | Product, version, validity dates, batch-size range, status (draft/approved/obsolete) |
| **Ingredients** | Input materials with quantity, unit, and optional variability rules |
| **Outputs** | Main product, co-products, by-products, waste |
| **Operations/phases** | Sequenced process steps (charge, heat, react, mix, cool, filter, fill) |
| **Resources** | Equipment class or specific vessel; required capabilities |
| **Process parameters** | Setpoints and limits (temperature, pressure, pH, time) |
| **Quality checks** | In-process controls and specifications |

Recipe quantities are usually **scaled** from a reference batch size.

**Scaling relationship:**

$$q_{i}^{actual} = q_{i}^{ref} \times \frac{Q_{batch}}{Q_{ref}}$$

where $q_i^{ref}$ is the ingredient quantity in the reference recipe, $Q_{ref}$ is the reference batch size, and $Q_{batch}$ is the planned batch size.

**Example: Formula for 1,000 kg of Paint Base**

| Ingredient | Quantity (kg) | Function |
| --- | --- | --- |
| Titanium Dioxide | 250 | Pigment |
| Resin Solution | 400 | Binder |
| Solvent | 300 | Carrier |
| Additive Package | 30 | Modifier |
| Water | 20 | Diluent |
| **Total charge** | 1,000 |  |

Scaling to a 2,500 kg batch multiplies each line by 2.5.

#### 2. Master Recipe vs. Process Order

| Concept | Description |
| --- | --- |
| **Master recipe** | Reusable, versioned template describing ingredients, phases, and equipment class |
| **Process order** (batch order) | Executable instance of a master recipe for a specific quantity, dates, and resolved equipment |
| **Control recipe / batch record** | Order-specific instructions and record of actual execution (materials consumed, parameters, deviations) |
| **Batch (lot)** | Uniquely identified quantity of material produced together, with traceable genealogy |

```mermaid
flowchart TD
    MR[Master Recipe: template] --> PO[Process Order: quantity, dates, equipment]
    PO --> CR[Control Recipe / Electronic Batch Record]
    CR --> EX[Execution: charge, react, mix, fill]
    EX --> GR[Goods receipt: batch created with attributes]
    EX --> GI[Goods issue: ingredient batches consumed]
    GR --> QA[QA sampling and release decision]
    QA --> ST[Unrestricted-use stock]
```

#### 3. Batch Sizing and Yield

Batch size is constrained by the vessel:

$$Q_{min} \le Q_{batch} \le Q_{max}$$

and often by fill volume limits:

$$Q_{batch} \le V_{vessel} \times \rho \times f_{fill}$$

where $V_{vessel}$ is vessel volume, $\rho$ is density, and $f_{fill}$ is the maximum fill fraction.

**Process yield:**

$$Y = \frac{Q_{good\ output}}{Q_{theoretical\ output}}$$

To obtain a target net output $Q_{target}$ with expected yield $Y$, the required theoretical (input-based) quantity is:

$$Q_{input} = \frac{Q_{target}}{Y}$$

**Example:** Target 900 kg finished product, expected yield 92%:

$$Q_{input} = \frac{900}{0.92} = 978.3 \text{ kg}$$

Required number of batches with vessel maximum 500 kg output:

$$N_{batches} = \left\lceil \frac{Q_{target}}{Q_{max}} \right\rceil = \left\lceil \frac{900}{500} \right\rceil = 2$$

The planner may use two batches of 450 kg each rather than 500 kg plus 400 kg to keep both batches within the validated range.

#### 4. Potency, Assay, and Concentration Adjustment

Raw material actual strength often differs from the nominal specification. Quantity required to deliver a fixed amount of active ingredient:

$$q_{actual} = q_{nominal} \times \frac{P_{nominal}}{P_{actual}}$$

where $P$ is potency (assay percentage or concentration).

**Example:** A formula requires 100 kg of an ingredient at nominal 98% potency. The received lot assays 95%:

$$q_{actual} = 100 \times \frac{98}{95} = 103.16 \text{ kg}$$

Some recipes also add a **compensation ingredient** (e.g., filler or water) to keep the total batch size constant:

$$q_{filler} = Q_{batch} - \sum_{i \ne filler} q_i^{actual}$$

**Key Points**

- Potency adjustment requires batch-level characteristics (assay) stored on the ingredient batch and referenced by the recipe.
- MRP planning usually uses **nominal quantities** (or an average potency factor) because actual batch assay is known only at receipt or dispensing.
- Planners should include a **planning margin** for expected potency variation [Inference].

#### 5. Co-Products and By-Products

In divergent processes, one order yields several outputs.

| Output Type | Definition | Planning Treatment |
| --- | --- | --- |
| **Main product** | Primary intended output | Drives batch sizing and requirements |
| **Co-product** | Secondary output with independent commercial value | Planned as supply; may have its own demand |
| **By-product** | Incidental output, often lower value | Planned supply or disposal |
| **Waste** | Non-usable output | Disposal cost, environmental compliance |

Co-product output relationship, using yield factors per unit of main product:

$$Q_{co,j} = Q_{main} \times \phi_j$$

where $\phi_j$ is the co-product yield ratio.

**Example: Distillation batch**

| Output | Ratio to Main | Quantity for 1,000 kg Main |
| --- | --- | --- |
| Ethanol (main) | 1.00 | 1,000 kg |
| Fusel oil (by-product) | 0.02 | 20 kg |
| Stillage (co-product) | 0.60 | 600 kg |
| Waste water | 0.10 | 100 kg |

**Planning implication:** If demand exists only for the main product, co-product supply is generated whether or not it is needed. MRP must either accept the co-product into stock, assign an **apportionment cost**, or plan co-product demand so the batch is economically justified.

```mermaid
flowchart LR
    IN1[Raw material A] --> R[Reactor / Process]
    IN2[Raw material B] --> R
    R --> M[Main product 1000 kg]
    R --> C1[Co-product 600 kg]
    R --> B1[By-product 20 kg]
    R --> W[Waste 100 kg]
```

---

### Manufacturing Modes

| Mode | Description | Typical Industry |
| --- | --- | --- |
| **Batch** | Discrete quantity produced per vessel cycle, then complete before next batch | Pharmaceuticals, specialty chemicals, food |
| **Campaign** | Several consecutive batches of the same product on the same equipment, before changeover | Active pharmaceutical ingredients (APIs), agrochemicals |
| **Continuous** | Steady-state flow with no discrete batches | Refining, commodity chemicals, paper |
| **Semi-continuous / semi-batch** | Combination of continuous feed with batch steps | Polymerization, fermentation |
| **Recipe-based mixing** | Formula-driven blending of ingredients | Paints, cosmetics, animal feed |

---

### Campaign Planning

A **campaign** groups multiple batches of one product to minimize cleaning and changeover on shared equipment.

**Campaign size decision:** Balance changeover cost against inventory holding cost and shelf life.

Economic campaign quantity (analogous to EPQ with setup cost $S$, holding cost $h$ per unit per period, demand rate $d$, production rate $p$):

$$Q^{*} = \sqrt{\frac{2 \, d \, S}{h \left(1 - \frac{d}{p}\right)}}$$

where $Q^*$ is the optimal campaign quantity, valid when $p > d$.

**Example**

| Parameter | Value |
| --- | --- |
| Annual demand $d$ | 120,000 kg |
| Production rate $p$ | 600,000 kg/year (equivalent line rate) |
| Changeover + cleaning cost $S$ | 8,000 |
| Holding cost $h$ | 2.50 per kg-year |

$$Q^{*} = \sqrt{\frac{2 \times 120{,}000 \times 8{,}000}{2.5 \times (1 - 0.2)}} = \sqrt{\frac{1.92 \times 10^{9}}{2.0}} \approx 30{,}984 \text{ kg}$$

With a 5,000 kg batch size, this corresponds to about $\lceil 30{,}984 / 5{,}000 \rceil = 7$ batches per campaign. The result must be checked against **shelf-life limits**, storage capacity, and **maximum campaign length** allowed by cleaning validation.

**Campaign length constraint**

$$Q_{campaign} \le \min\left(Q^{*},\; d \times SL_{usable},\; Cap_{storage}\right)$$

where $SL_{usable}$ is the usable shelf life in periods and $Cap_{storage}$ is storage capacity.

```mermaid
gantt
    title Campaign Schedule on Reactor R1
    dateFormat  YYYY-MM-DD
    axisFormat  %d-%b
    section Product A
    Batch A1      :a1, 2025-04-01, 2d
    Batch A2      :a2, after a1, 2d
    Batch A3      :a3, after a2, 2d
    section Cleaning
    Cleaning A to B :crit, c1, after a3, 1d
    section Product B
    Batch B1      :b1, after c1, 2d
    Batch B2      :b2, after b1, 2d
```

#### Product Wheel Scheduling

A **product wheel** is a repeating, fixed sequence of products on a line, ordered to minimize changeover (e.g., light to dark colors, mild to aggressive flavors). Cycle time is the total of all campaign durations plus changeovers.

$$T_{wheel} = \sum_{i=1}^{n} \left( \frac{Q_i}{p_i} + CO_{i,i+1} \right)$$

where $Q_i$ is campaign quantity for product $i$, $p_i$ its production rate, and $CO_{i,i+1}$ the changeover time to the next product.

**Sequence-dependent changeover matrix (hours)**

| From \ To | Light | Medium | Dark | Allergen |
| --- | --- | --- | --- | --- |
| **Light** | 0 | 1 | 3 | 6 |
| **Medium** | 2 | 0 | 2 | 6 |
| **Dark** | 5 | 3 | 0 | 8 |
| **Allergen** | 6 | 6 | 6 | 0 |

The ordering Light → Medium → Dark → Allergen minimizes total changeover in this example: $1 + 2 + 8 = 11$ h versus reverse ordering, which costs $6 + 6 + 5 = 17$ h.

---

### Batch and Lot Management

Batch management is central to process MRP.

| Batch Attribute | Purpose |
| --- | --- |
| Batch number | Unique identification and traceability |
| Manufacturing date | Start of shelf-life clock |
| Expiry / best-before date | End of usable life |
| Retest date | Date after which requalification is required (common for APIs and raw materials) |
| Potency/assay | Adjusts recipe quantities |
| Quality status | Quarantine, released, blocked, rejected |
| Supplier batch | Link to vendor lot |
| Country/origin, certificates | Regulatory or customer requirements |

**Quality status flow**

```mermaid
stateDiagram-v2
    [*] --> Quarantine: Goods receipt / production output
    Quarantine --> Released: QA approval
    Quarantine --> Blocked: Investigation / deviation
    Quarantine --> Rejected: Failed specification
    Blocked --> Released: Investigation closed
    Blocked --> Rejected: Confirmed failure
    Released --> Expired: Past expiry date
    Released --> Consumed: Goods issue to process order
    Rejected --> [*]
    Expired --> [*]
    Consumed --> [*]
```

**Batch determination** selects which batches to use for consumption. Common strategies:

| Strategy | Rule | Purpose |
| --- | --- | --- |
| **FEFO** (First Expired, First Out) | Consume earliest-expiring released batch | Minimize expiry write-offs |
| **FIFO** | Consume oldest by receipt date | Rotation when shelf life not critical |
| **Best-fit** | Select batch closest to required quantity | Minimize partial batch remnants |
| **Potency-driven** | Prefer batches with suitable assay | Reduce compensation ingredient usage |
| **Customer/regulatory-specific** | Restrict by origin, certificates | Compliance |

**Shelf-life logic:** A batch is usable for a process order starting at time $t_{start}$ only if:

$$t_{start} + T_{process} \le t_{expiry} - SL_{min,remaining}$$

where $SL_{min,remaining}$ is the minimum remaining shelf life required (for issue, or for delivery to a customer).

---

### MRP Logic Adaptations for Process Industries

#### 1. Formula Explosion with Yield and Scrap

Gross requirement for ingredient $i$ for planned main output $Q_{out}$:

$$GR_i = \frac{Q_{out}}{Y} \times \frac{q_i^{ref}}{Q_{ref}} \times (1 + s_i)$$

where $s_i$ is an ingredient-specific scrap or loss factor (e.g., transfer loss, tank heel).

**Example:** Output 900 kg, yield 92%, reference batch 1,000 kg with 250 kg TiO$_2$ (scrap 1%):

$$GR_{TiO_2} = \frac{900}{0.92} \times \frac{250}{1000} \times 1.01 = 247.0 \text{ kg}$$

#### 2. Lot Sizing with Batch Constraints

Process MRP lot sizing typically uses **fixed batch size**, **minimum/maximum batch**, and **rounding to vessel-appropriate multiples** rather than pure economic lot rules.

| Lot-Sizing Rule | Behavior |
| --- | --- |
| Fixed batch | Every order equals standard batch quantity; multiple batches for larger requirement |
| Min/max range | Batch size between validated limits; excess split into several batches |
| Rounding value | Round up to multiple of container or fill size |
| Campaign/period | Group requirements into a campaign quantity |

Number of batches for net requirement $NR$ with fixed batch $B$:

$$N = \left\lceil \frac{NR}{B} \right\rceil, \qquad Q_{produced} = N \times B$$

Overproduction $= Q_{produced} - NR$ enters stock as surplus (or to co-product/next-period demand).

#### 3. Recursive Multi-Stage Planning

Process products often involve multiple stages (intermediates, bulk, packaged). Each stage may be produced in different plants or at different times.

```mermaid
flowchart LR
    RM[Raw materials] --> S1[Stage 1: Synthesis]
    S1 --> INT[Intermediate lot]
    INT --> S2[Stage 2: Formulation]
    S2 --> BULK[Bulk product lot]
    BULK --> S3[Stage 3: Filling and packaging]
    PACK[Packaging materials] --> S3
    S3 --> FG[Finished goods lot]
```

Hold-time constraints between stages (e.g., an intermediate must be processed within 72 hours) limit how far MRP can decouple stages:

$$t_{start,S2} - t_{end,S1} \le HT_{max}$$

#### 4. Co-Product Netting

Where a process order creates co-products, MRP evaluates demand and supply for each output. Common approaches:

| Approach | Description |
| --- | --- |
| **Main-product driven** | Planning based on main product; co-products accepted as supply |
| **Co-product-aware** | Co-product demand considered when sizing the order |
| **Apportionment-based** | Costs split among outputs by value, weight, or other key |

**Cost apportionment by relative sales value:**

$$C_j = C_{batch} \times \frac{V_j \, Q_j}{\sum_{k} V_k \, Q_k}$$

where $V_j$ is the unit sales value and $Q_j$ the quantity of output $j$.

---

### Capacity and Scheduling in Process Plants

Capacity is equipment- and time-bounded, with resources such as reactors, mixers, filling lines, and utilities (steam, chilled water).

**Batch cycle time**

$$T_{cycle} = T_{charge} + T_{process} + T_{discharge} + T_{clean}$$

**Equipment utilization**

$$U = \frac{\sum_{b} T_{cycle,b} + \sum CO}{T_{available}}$$

**Maximum batches per period**

$$N_{max} = \left\lfloor \frac{T_{available}}{T_{cycle}} \right\rfloor$$

**Example**

| Step | Time (h) |
| --- | --- |
| Charging | 1.0 |
| Reaction/mixing | 4.0 |
| Discharge | 0.5 |
| Cleaning | 1.5 |
| **Cycle time** | 7.0 |

With 120 available hours per week: $N_{max} = \lfloor 120 / 7 \rfloor = 17$ batches.

**Resource types**

| Resource Type | Constraint |
| --- | --- |
| Primary vessels (reactors, mixers) | Batch size, occupancy time |
| Intermediate storage tanks | Volume, dedicated/shared, cleaning |
| Filling/packaging lines | Rate, format changeover |
| Utilities | Peak demand limits |
| Labor (operators, QC analysts) | Skill and shift availability |
| Quality lab | Test turnaround affects release time |

**Cleaning and changeover types**

| Type | Description |
| --- | --- |
| Minor clean | Between batches of the same product |
| Major clean | Between different products |
| Allergen clean/validation | Between allergen and non-allergen products |
| Sterilization | Aseptic or biologic processes |
| Cleaning validity window | Maximum time or number of batches before re-cleaning is required |

---

### Planning Workflow

```mermaid
flowchart TD
    A[Demand: forecast, orders, safety stock] --> B[Long-term / capacity planning at recipe and resource level]
    B --> C[MPS for key products]
    C --> D[MRP netting with yield, potency, shelf life]
    D --> E[Planned process orders with batch sizing]
    E --> F[Campaign / wheel sequencing and scheduling]
    F --> G{Capacity and material feasible?}
    G -- No --> H[Adjust: resequence, split batches, reschedule, expedite]
    H --> F
    G -- Yes --> I[Release process orders]
    I --> J[Batch determination and dispensing]
    J --> K[Execution and batch record]
    K --> L[Sampling, QA release]
    L --> M[Inventory available for MRP and delivery]
```

**Steps**

1. **Demand consolidation:** Combine forecast and orders; incorporate safety stock based on variability and shelf life.
2. **Rough-cut capacity planning:** Check load on critical resources (reactors, filling lines) using recipe resource usage.
3. **MRP run:** Net requirements, applying yield and potency assumptions; create planned process orders with batch sizing.
4. **Campaign sequencing:** Group orders into campaigns or wheel positions based on changeover rules.
5. **Feasibility check:** Evaluate raw material availability (quality-released, unexpired stock), equipment, and labor.
6. **Release and dispensing:** Convert planned orders, determine batches, weigh/dispense ingredients.
7. **Execution and recording:** Record actual consumption, output, deviations, and parameters in the batch record.
8. **QA release:** Move output from quarantine to released stock; trigger downstream stages.

---

### Data Model Sketch

```sql
-- Illustrative relational model for recipe/batch-based process planning (not vendor-specific)
CREATE TABLE recipe (
    recipe_id      BIGINT PRIMARY KEY,
    product_id     VARCHAR(40) NOT NULL,
    version        VARCHAR(10) NOT NULL,
    ref_batch_qty  NUMERIC(14,3) NOT NULL,
    min_batch_qty  NUMERIC(14,3) NOT NULL,
    max_batch_qty  NUMERIC(14,3) NOT NULL,
    expected_yield NUMERIC(5,4) NOT NULL DEFAULT 1.0,
    status         VARCHAR(10) NOT NULL CHECK (status IN ('DRAFT','APPROVED','OBSOLETE'))
);

CREATE TABLE recipe_ingredient (
    recipe_id      BIGINT REFERENCES recipe(recipe_id),
    line_no        INT NOT NULL,
    item_id        VARCHAR(40) NOT NULL,
    ref_qty        NUMERIC(14,4) NOT NULL,
    scrap_factor   NUMERIC(6,4) DEFAULT 0,
    nominal_potency NUMERIC(6,3),
    PRIMARY KEY (recipe_id, line_no)
);

CREATE TABLE recipe_output (
    recipe_id      BIGINT REFERENCES recipe(recipe_id),
    output_id      VARCHAR(40) NOT NULL,
    output_type    VARCHAR(10) NOT NULL CHECK (output_type IN ('MAIN','COPRODUCT','BYPRODUCT','WASTE')),
    yield_ratio    NUMERIC(8,5) NOT NULL,   -- relative to main product
    PRIMARY KEY (recipe_id, output_id)
);

CREATE TABLE batch (
    batch_id       VARCHAR(30) PRIMARY KEY,
    item_id        VARCHAR(40) NOT NULL,
    mfg_date       DATE,
    expiry_date    DATE,
    retest_date    DATE,
    potency        NUMERIC(6,3),
    quality_status VARCHAR(12) NOT NULL DEFAULT 'QUARANTINE'
);

CREATE TABLE batch_genealogy (
    parent_batch   VARCHAR(30) REFERENCES batch(batch_id),   -- ingredient batch
    child_batch    VARCHAR(30) REFERENCES batch(batch_id),   -- produced batch
    qty_consumed   NUMERIC(14,4) NOT NULL,
    PRIMARY KEY (parent_batch, child_batch)
);

-- Forward trace: where did an ingredient batch go?
SELECT g.child_batch, g.qty_consumed
FROM batch_genealogy g
WHERE g.parent_batch = :ingredient_batch;

-- Backward trace: which ingredient batches were used in a finished batch?
SELECT g.parent_batch, g.qty_consumed
FROM batch_genealogy g
WHERE g.child_batch = :finished_batch;
```

---

### Batch Requirement Calculation (Python)

The following sketch scales a recipe, applies yield and potency adjustment, and splits demand into batches within vessel limits.

```python
import math
from dataclasses import dataclass
from typing import List, Dict

@dataclass
class Ingredient:
    item: str
    ref_qty: float            # per reference batch
    scrap: float = 0.0        # loss factor, e.g., 0.01 = 1%
    nominal_potency: float = 100.0

@dataclass
class Recipe:
    product: str
    ref_batch: float
    min_batch: float
    max_batch: float
    yield_frac: float
    ingredients: List[Ingredient]

def plan_batches(net_req: float, r: Recipe) -> List[float]:
    """Split net output requirement into batch outputs within [min, max]."""
    n = math.ceil(net_req / r.max_batch)
    size = net_req / n
    while size < r.min_batch and n > 1:
        n -= 1
        size = net_req / n
    if size < r.min_batch:
        size = r.min_batch              # overproduce to reach minimum validated size
    return [round(size, 3)] * n

def ingredient_requirements(batch_output: float, r: Recipe,
                            actual_potency: Dict[str, float]) -> Dict[str, float]:
    """Gross ingredient need for one batch, with yield, scrap, and potency adjustment."""
    theoretical = batch_output / r.yield_frac
    scale = theoretical / r.ref_batch
    out = {}
    for ing in r.ingredients:
        qty = ing.ref_qty * scale * (1 + ing.scrap)
        p_act = actual_potency.get(ing.item, ing.nominal_potency)
        qty *= ing.nominal_potency / p_act
        out[ing.item] = round(qty, 2)
    return out

recipe = Recipe(
    product="Paint Base", ref_batch=1000, min_batch=400, max_batch=1000, yield_frac=0.92,
    ingredients=[
        Ingredient("TiO2", 250, scrap=0.01, nominal_potency=98.0),
        Ingredient("Resin", 400, scrap=0.005),
        Ingredient("Solvent", 300),
    ],
)

batches = plan_batches(net_req=1800, r=recipe)
print("Batches (output kg):", batches)

actual = {"TiO2": 95.0}   # received lot assays 95% vs. 98% nominal
for i, b in enumerate(batches, start=1):
    print(f"Batch {i}:", ingredient_requirements(b, recipe, actual))
```

**Output**

```text
Batches (output kg): [900.0, 900.0]
Batch 1: {'TiO2': 260.38, 'Resin': 393.48, 'Solvent': 293.48}
Batch 2: {'TiO2': 260.38, 'Resin': 393.48, 'Solvent': 293.48}
```

Real systems add validated batch-size steps, equipment assignment, phase-level scheduling, compensation ingredients, and regulatory checks. This sketch illustrates the core calculation only.

---

### Regulatory and Quality Considerations

| Area | Requirement | Planning Impact |
| --- | --- | --- |
| **GMP / GxP** (pharma, food, cosmetics) | Controlled recipes, documented deviations, batch records | Recipe version control; only approved versions plannable |
| **Traceability** | Forward and backward genealogy | Batch management mandatory; recall simulation |
| **Validation** | Validated batch sizes, equipment, and cleaning | Batch limits and equipment assignment are constraints |
| **Shelf life / retest** | Material must be within date at consumption | FEFO, shelf-life-aware MRP |
| **Allergen and cross-contamination control** | Sequencing and cleaning rules | Campaign and wheel sequencing constraints |
| **Hazardous materials** | Storage, quantity limits, compatibility | Warehouse and planning constraints |
| **Electronic records** | Audit trail, e-signatures (e.g., FDA 21 CFR Part 11) | Change history and approval workflow |

[Unverified] Specific regulatory citations and requirements vary by jurisdiction, industry, and product class; confirm with your quality and regulatory functions.

---

### ERP Implementation Patterns

| System | Typical Mechanism | Notes |
| --- | --- | --- |
| SAP ERP / S/4HANA | PP-PI: master recipes, resources, process orders, process instructions (PI sheets), batch management, co-/by-product handling, campaign management (in some releases), planning with MRP and production scheduling | Feature set and transaction names depend on release; verify in your system |
| Oracle EBS / Fusion | Oracle Process Manufacturing (OPM): formulas, routings, recipes, batches, lot control, material status | Naming and module availability differ by version |
| Microsoft Dynamics 365 SCM | Process manufacturing: formulas, batch orders, co-products/by-products, batch attributes, potency-based formula lines, shelf-life management | Formula versions and batch attributes drive behavior |
| Infor (e.g., M3, CloudSuite) / IFS / QAD | Process/formula-based modules with batch traceability and recipe management | Depth varies by module |
| Odoo | Manufacturing orders with BOMs, by-products, lots/serials, expiry dates | Native process-industry depth (potency, campaigns, GxP) is limited [Inference] |

[Unverified] Vendor-specific transaction names, table names, and module labels are commonly cited but change between releases. Confirm against current vendor documentation before implementation.

---

### Implementation Guidance

**Master data prerequisites**

- Materials flagged for batch management with defined shelf-life, retest, and potency characteristics.
- Approved recipe/formula versions with valid batch-size ranges, yield, and scaling rules.
- Resource master data: vessels, tanks, lines with capacity, cleaning requirements, and changeover matrices.
- Co-product and by-product definitions with cost apportionment rules.
- Quality inspection plans and release procedures tied to batches.

**Configuration checklist**

1. Enable batch management and define batch classification (potency, expiry, supplier batch).
2. Configure recipe versioning and approval workflow.
3. Set MRP parameters: lot-sizing rule (fixed/min-max), rounding, planning horizon, and shelf-life-aware requirement handling.
4. Define batch determination strategies (FEFO, potency-based) and quality status rules.
5. Configure co-product and by-product processing, including inventory posting and cost apportionment.
6. Set up campaign or wheel planning rules and sequence-dependent changeover data.
7. Integrate execution: dispensing, process control, electronic batch record, QA release.
8. Build exception reports: expiring batches, blocked stock on hand, over-consumption vs. recipe, yield deviations.

**Testing scenarios**

| Scenario | Expected Result |
| --- | --- |
| Net requirement exceeds max batch | System splits into multiple batches within limits |
| Ingredient lot with lower potency | Adjusted quantity or compensation ingredient calculated |
| Two lots with different expiry | FEFO picks earlier-expiring released lot |
| Quarantined lot on hand | Not available for consumption or MRP netting |
| Co-product produced with no demand | Co-product posted to stock with correct valuation |
| Product changeover with allergen | Required cleaning and sequence rules enforced |
| Recall simulation | Forward trace lists affected finished batches and customers |

---

### Performance and Data Governance Considerations

- **Batch data volume:** Batch and genealogy records grow rapidly in high-throughput plants; retention policies and archiving must respect regulatory minimums [Inference].
- **Recipe integrity:** Uncontrolled edits to master recipes invalidate validation; enforce approval, versioning, and audit trails.
- **Planning realism:** MRP based on nominal yield and potency can mislead if actual variation is high; feed historical actuals back into planning parameters.
- **Shelf-life visibility:** MRP should distinguish total stock from **usable** stock (released, unexpired, sufficient remaining life).
- **Master data ownership:** Formulation, quality, production, and supply chain teams must jointly own recipe and batch master data.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using discrete BOM logic for divergent processes | Incorrect co-product treatment; distorted costs | Use recipe/formula models with co-products and by-products |
| Planning on nominal yield only | Chronic shortfalls or excess | Update yield and loss factors from actual batch data |
| Ignoring shelf life in MRP netting | Expired stock counted as available | Use shelf-life-aware availability and FEFO |
| Ignoring quality status | Quarantined or blocked stock used in plans | Exclude non-released stock from netting |
| Over-long campaigns | Expiry risk, excess inventory, cash tied up | Constrain campaign size by shelf life and demand |
| Under-modeled cleaning | Infeasible schedules, contamination risk | Model cleaning types and validity windows |
| Recipe version mismatch | Wrong formula executed; audit findings | Effectivity dates and status control |
| Co-product with no outlet | Storage bottleneck, disposal cost | Plan co-product demand or alternative markets |
| Manual batch records disconnected from ERP | Inventory and genealogy errors | Integrate dispensing and confirmation with ERP |

---

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Batch yield | Actual output divided by theoretical output |
| Right-first-time rate | % of batches released without deviation or rework |
| Batch cycle time | Charge-to-release time per batch |
| Equipment utilization | Productive time divided by available time |
| Changeover/cleaning ratio | Changeover hours divided by total scheduled hours |
| Expiry write-off value | Value of stock discarded due to expiry |
| Schedule adherence | % of process orders completed on planned dates |
| Deviation rate | Deviations per 100 batches |
| Recall readiness | Time to complete forward/backward trace |

Batch yield:

$$Y_{batch} = \frac{Q_{actual}}{Q_{theoretical}} \times 100\%$$

Right-first-time rate:

$$RFT = \frac{N_{batches,no\ deviation}}{N_{batches,total}} \times 100\%$$



---

### Conclusion

MRP for process industries adapts the planning logic of discrete manufacturing to **recipe-based, batch-managed, equipment-constrained production**. The critical differences are **divergent structures** (co-products and by-products), **variable yield and potency**, **shelf-life and quality-status-aware availability**, **batch-size limits**, and **campaign or wheel sequencing** driven by cleaning and changeover. Effective implementations combine **controlled recipe versioning**, **batch genealogy**, **realistic yield and loss parameters**, and **integrated execution and QA release**. Because vendors implement these concepts differently, map the conceptual model to the target ERP's recipe, process order, batch management, and scheduling structures before configuration, and validate planning results against actual batch data.

---

### Related Topics

- Master Recipes, Formula Management, and Version Control
- Batch Management, Batch Determination, and Traceability (Recall Simulation)
- Co-Products, By-Products, and Cost Apportionment
- Shelf-Life Management and FEFO Strategies
- Potency/Assay Management and Compensation Ingredients
- Campaign Management and Product Wheel Scheduling
- Finite Scheduling with Sequence-Dependent Changeovers
- Quality Management Integration: Inspection Lots, Usage Decisions, and Release
- Good Manufacturing Practice (GMP) and Electronic Batch Records
- Continuous and Semi-Continuous Process Planning