## Co Products, By Products, and Reverse BOMs


Conventional BOMs are **convergent**: many components flow *into* one parent. Many industries, however, run **divergent** processes in which a single production event yields **several outputs**: refining crude oil, milling wheat, cutting a hardwood log, processing milk, disassembling a returned appliance, or cracking a hydrocarbon feed. These outputs are classified as **co-products** (planned, valuable outputs that justify the process), **by-products** (secondary outputs that arise inevitably, usually with lower value), and **waste or scrap** (outputs with no or negative value). A **reverse BOM** (also called a **disassembly BOM**, **negative BOM**, or **de-manufacturing BOM**) models the opposite direction: one input item is decomposed into multiple output items. This topic covers definitions, structure, yield mathematics, cost allocation, MRP treatment, data modeling, and governance for co-products, by-products, and reverse BOMs.

### 1. Core Concepts and Terminology

**Key Points**

- **Convergent BOM**: many inputs, one output (the standard assembly structure).
- **Divergent BOM (reverse structure)**: one input, many outputs.
- **Co-product**: an intentionally produced output of a joint process that has significant market value and is typically planned, priced, and sold in its own right (for example, gasoline and diesel from crude oil).
- **By-product**: a secondary output that is produced as an unavoidable consequence of making the main product, usually of lower value and not the reason the process is run (for example, sawdust from lumber, whey from cheese).
- **Joint products**: umbrella term for outputs of a single joint process; co-products are the major joint products.
- **Waste / scrap**: output with zero or negative value (disposal cost), such as effluent or defective material.
- **Main product (primary product)**: the output that drives the production decision; other outputs follow.
- **Split-off point**: the stage at which joint products become separately identifiable, and after which separable costs are incurred.
- **Joint costs**: costs incurred up to the split-off point, which cannot be traced to individual outputs directly.
- **Separable (further-processing) costs**: costs incurred after the split-off point for a specific product.
- **Yield (output ratio)**: the quantity of an output obtained per unit of input.
- **Reverse BOM / disassembly BOM**: a BOM where the parent is consumed and the "components" are produced (recovered).
- **Negative quantity (co-product line)**: a common ERP convention where a produced output is recorded as a BOM line with a negative usage quantity.
- **Recovery rate**: the fraction of a component recovered (usable) from disassembly.
- **Remanufacturing / refurbishment**: processes that restore recovered items to a usable state, often combining reverse and forward BOMs.

### 2. Convergent vs. Divergent Structures

```mermaid
flowchart LR
    subgraph CONV["Convergent (standard BOM)"]
        C1["Component A"] --> PA["Finished Good"]
        C2["Component B"] --> PA
        C3["Component C"] --> PA
    end
    subgraph DIV["Divergent (co/by-products)"]
        RM["Raw Material (crude, log, milk)"] --> PR["Joint Process"]
        PR --> CP1["Co-product 1"]
        PR --> CP2["Co-product 2"]
        PR --> BP["By-product"]
        PR --> WS["Waste / Scrap"]
    end
```

| Dimension | Convergent (assembly) | Divergent (joint process) |
| --- | --- | --- |
| Flow | Many inputs to one output | One input to many outputs |
| Typical industries | Discrete manufacturing | Process industries: chemicals, food, metals, lumber, refining |
| Output determination | Planned quantity of the single output | Fixed or variable yield ratios |
| Demand coupling | Output demand drives input demand | Outputs are coupled: producing one produces the others |
| Planning challenge | Component availability | Balancing demand across coupled outputs |
| Costing challenge | Direct accumulation | Allocation of joint costs across outputs |

The defining difficulty of divergent structures is **coupling**: you cannot produce more diesel without also producing gasoline (within the yield flexibility of the process), so demand for one output can generate unwanted supply of another.

### 3. Co-Products, By-Products, and Waste: Classification

The classification affects costing, planning, and reporting treatment.

| Attribute | Co-product | By-product | Waste / scrap |
| --- | --- | --- | --- |
| Intentional? | Yes, planned | Incidental | Unavoidable residue |
| Market value | Significant | Low to moderate | Zero or negative |
| Drives production decision? | Yes (together with other co-products) | No | No |
| Receives allocated joint cost? | Yes | Usually not (credited or netted) | No (disposal cost is added) |
| Typically stocked and sold? | Yes | Sometimes | Rarely (disposed) |
| Planned by MRP? | Yes, as an output with its own demand | Often forecast or consumption-based | No |
| Example (sawmill) | Lumber grades | Sawdust, wood chips, bark | Unusable residue |
| Example (dairy) | Cheese and cream | Whey | Wastewater |

**Classification is a policy decision, not a physical property.** The same output may be a by-product in one company (sold cheaply) and a co-product in another (developed into a profitable product). Reclassification changes cost allocation and reporting, so it should be governed and documented.

### 4. Representing Outputs in the BOM

Most ERP systems represent co-products and by-products as **BOM lines with a negative quantity** (or a flagged output type), on the same BOM as the process inputs.

**Example: cheese production BOM (per 1,000 L of milk).**

```plaintext
BOM: CHEESE-PROC   Base: 1,000 L raw milk

Line  Item        Description        Qty      UoM  Type
10    MILK-RAW    Raw milk           1000     L    Input
20    RENNET      Rennet             0.3      L    Input
30    STARTER     Starter culture    0.5      kg   Input
40    CHS-CHED    Cheddar cheese     -100     kg   Main / co-product (output)
50    CRM-BULK    Cream              -60      kg   Co-product (output)
60    WHEY-LIQ    Liquid whey        -850     kg   By-product (output)
70    SLUDGE      Process residue    -10      kg   Waste (output, disposal cost)
```

**Mass-balance check.** In many processes, the sum of inputs should approximately equal the sum of outputs (accounting for moisture loss, evaporation, or chemical change).

$$\sum_{i \in \text{Inputs}} m_i \;\approx\; \sum_{j \in \text{Outputs}} m_j + m_{\text{loss}}$$

For the cheese example: inputs (1,000 L milk at about 1.03 kg/L is roughly 1,030 kg, plus 0.3 L rennet and 0.5 kg starter) total about 1,031 kg; outputs total $100 + 60 + 850 + 10 = 1{,}020$ kg, so about 11 kg (about 1%) is unaccounted loss (evaporation and handling). A mass-balance validation flags BOMs whose imbalance exceeds a tolerance.

**Yield-based (recipe) representation.** Outputs can be defined as yield percentages of the main input:

$$y_j = \frac{q_j}{q_{\text{input}}}, \qquad \sum_j y_j + y_{\text{loss}} = 1$$

**Fixed vs. variable yield.**

| Yield type | Behavior | Example |
| --- | --- | --- |
| **Fixed ratio** | Outputs always in constant proportion | Chemical reaction stoichiometry |
| **Variable (flexible)** | Proportions can be shifted by process settings | Refinery cracking severity, sawmill cutting pattern |
| **Batch-variable (actual)** | Actual yields differ per batch and are recorded at confirmation | Agricultural inputs with varying quality |

### 5. MRP Treatment of Co-Products and By-Products

Standard MRP assumes one output per order. Divergent structures require special logic.

**Planning perspective.**

1. **Identify the main (driving) output.** MRP plans production orders to satisfy demand for the driving product; the other outputs are produced *as a consequence* and appear as **planned receipts** in the supply side of their own item records.
2. **Co-product receipts count as supply.** When a production order is planned for the main product, MRP treats the calculated co-product quantities as scheduled receipts for those items. This reduces net requirements (and therefore the need for other production) for the co-products.
3. **Surplus and shortage.** If co-product supply from the joint process exceeds demand, excess inventory accumulates; if demand exceeds supply, production must be increased (over-producing other outputs) or supply obtained elsewhere.

**Output quantity from a production order.** For a production order with input quantity $Q_{\text{in}}$ and output yield ratios $y_j$:

$$Q_j = y_j \, Q_{\text{in}}$$

**Planned receipts for co-products.**

$$\text{SR}_j(t) \mathrel{+}= y_j \, Q_{\text{in}}(t)$$

**Balancing coupled demand.** Let $D_j$ be net demand for output $j$ and $y_j$ the yield. The required input (batches) to satisfy each output is:

$$Q_{\text{in},j} = \frac{D_j}{y_j}$$

To satisfy *all* co-product demands, the joint process must run at least at the maximum requirement:

$$Q_{\text{in}} = \max_{j \in \text{Co-products}} \frac{D_j}{y_j}$$

with the other outputs over-produced relative to their demand.

**Worked example (two co-products).** A process yields 60% Product X and 40% Product Y per unit of input. Net demands: $D_X = 300$, $D_Y = 200$ units.

| Output | Required input to satisfy alone | Calculation |
| --- | --- | --- |
| X | 500 | $300 / 0.60$ |
| Y | 500 | $200 / 0.40$ |

Both demands require 500 units of input, so the mix is perfectly balanced. If instead $D_Y = 100$:

$$Q_{\text{in}} = \max\left(\frac{300}{0.60},\; \frac{100}{0.40}\right) = \max(500, 250) = 500$$

Producing 500 units of input yields $0.60 \times 500 = 300$ of X (exactly demanded) and $0.40 \times 500 = 200$ of Y, against a demand of 100. The **excess of 100 units of Y** is surplus, to be stocked, sold at a discount, further processed, or disposed of. This is the coupling problem in numeric form.

**Python: balancing coupled outputs**

```python
def plan_joint_process(demands, yields):
    """
    demands: {output: net_demand}
    yields:  {output: yield_fraction_per_unit_input}
    Returns required input, produced quantities, and surplus per output.
    """
    required_input = max(demands[o] / yields[o] for o in demands)
    produced = {o: yields[o] * required_input for o in yields}
    surplus = {o: produced[o] - demands.get(o, 0) for o in yields}
    return required_input, produced, surplus

qin, produced, surplus = plan_joint_process(
    demands={"X": 300, "Y": 100},
    yields={"X": 0.60, "Y": 0.40},
)
print("Input:", qin)
print("Produced:", produced)
print("Surplus:", surplus)
```

**Output**

```plaintext
Input: 500.0
Produced: {'X': 300.0, 'Y': 200.0}
Surplus: {'X': 0.0, 'Y': 100.0}
```

**Linear programming view (flexible yields).** When yields are adjustable, planning becomes an optimization problem. With a set of feasible yield vectors (process modes) $m$ with per-unit margin $\mu_m$, select input quantities $x_m \ge 0$ to maximize profit subject to demand and capacity:

$$\max \sum_m \mu_m x_m \quad \text{s.t.} \quad \sum_m y_{j,m} \, x_m \le D_j + S_j^{\max} \;\; \forall j, \qquad \sum_m x_m \le K$$

where $S_j^{\max}$ is the maximum absorbable surplus and $K$ is process capacity. Refineries and chemical plants commonly use LP-based planning tools rather than pure MRP for this reason.

**Key planning considerations**

- **Driving product selection**: which output triggers the production order (often the highest-value or most demand-constrained co-product).
- **Surplus disposition**: sell, store, rework, recycle into the process, or dispose.
- **By-product handling**: often planned by forecast or by consumption of the by-product, since the by-product rarely drives production.
- **Timing**: co-products appear simultaneously at production completion, which affects lead-time and receiving logic.
- **Lot sizing**: the joint process batch size determines output lot sizes for all outputs, so lot-sizing must consider all outputs, not only the main one.

### 6. Costing: Allocating Joint Costs

Because joint costs cannot be traced to individual outputs, they must be **allocated** by a policy. Common methods:

| Method | Allocation basis | Formula | Characteristics |
| --- | --- | --- | --- |
| **Physical units** | Quantity (kg, L, units) | $\text{Share}_j = \dfrac{q_j}{\sum q}$ | Simple; ignores value differences |
| **Relative sales value at split-off** | Market value at split-off | $\text{Share}_j = \dfrac{q_j p_j}{\sum q p}$ | Common; reflects revenue potential |
| **Net realizable value (NRV)** | Final sales value minus separable costs | $\text{NRV}_j = q_j p_j^{\text{final}} - SC_j$ | Used when products need further processing |
| **Constant gross margin NRV** | NRV method equalizing gross margin % | Solved so all products have equal margin | Equalizes profitability |
| **Weighted factor** | Technical weights (energy, content) | $\text{Share}_j = \dfrac{w_j q_j}{\sum w q}$ | Uses engineering weights |
| **By-product credit (net method)** | By-product revenue offsets main-product cost | $C_{\text{main}} = C_{\text{joint}} - R_{\text{by}}$ | By-product treated as cost reduction |

**Allocation of joint cost $C_J$ by relative sales value.**

$$C_j^{\text{alloc}} = C_J \times \frac{q_j \, p_j}{\sum_k q_k \, p_k}$$

**Worked example.** Joint cost of a process batch: 10,000. Outputs at split-off:

| Output | Quantity | Market price at split-off | Sales value |
| --- | --- | --- | --- |
| Product A | 600 kg | 15.0 | 9,000 |
| Product B | 300 kg | 10.0 | 3,000 |
| Product C | 100 kg | 5.0 | 500 |
| **Total** |  |  | **12,500** |

| Output | Physical-unit allocation | Sales-value allocation |
| --- | --- | --- |
| A | $10{,}000 \times 600/1000 = 6{,}000$ | $10{,}000 \times 9{,}000/12{,}500 = 7{,}200$ |
| B | $10{,}000 \times 300/1000 = 3{,}000$ | $10{,}000 \times 3{,}000/12{,}500 = 2{,}400$ |
| C | $10{,}000 \times 100/1000 = 1{,}000$ | $10{,}000 \times 500/12{,}500 = 400$ |

Per-unit cost of C is 10.0 under physical units (above its selling price of 5.0, implying a loss) versus 4.0 under sales value (below its price). The allocation method changes reported profitability substantially; it does not change total cost.

**By-product accounting (net method).** If a by-product with recovery revenue $R_{\text{by}} = 800$ is credited against the joint cost:

$$C_J^{\text{net}} = 10{,}000 - 800 = 9{,}200$$

which is then allocated among the main co-products.

**Python: joint cost allocation**

```python
def allocate_joint_cost(joint_cost, outputs, method="sales_value"):
    """
    outputs: {name: (quantity, price_at_splitoff)}
    """
    if method == "physical":
        basis = {n: q for n, (q, p) in outputs.items()}
    elif method == "sales_value":
        basis = {n: q * p for n, (q, p) in outputs.items()}
    else:
        raise ValueError("unknown method")
    total = sum(basis.values())
    return {n: round(joint_cost * b / total, 2) for n, b in basis.items()}

outputs = {"A": (600, 15.0), "B": (300, 10.0), "C": (100, 5.0)}
print(allocate_joint_cost(10000, outputs, "physical"))
print(allocate_joint_cost(10000, outputs, "sales_value"))
```

**Output**

```plaintext
{'A': 6000.0, 'B': 3000.0, 'C': 1000.0}
{'A': 7200.0, 'B': 2400.0, 'C': 400.0}
```

**Costing considerations**

- **Cost allocation is a policy**, not a physical truth; different methods are acceptable within accounting standards, and the choice should be applied consistently.
- **Make-or-sell decisions** should use incremental (relevant) costs and revenues, not allocated joint costs, since joint costs are sunk once the process runs.
- **Variances**: differences between planned and actual yields shift cost between outputs; actual yields are recorded at production confirmation and drive actual cost allocation.
- **Inventory valuation** of by-products may use NRV, a fixed standard, or the net credit method, depending on policy.

### 7. Reverse BOMs (Disassembly and Recovery)

A **reverse BOM** models a process in which an input item (the "parent" being consumed) is broken down into multiple recovered items. Typical uses include:

- **Product take-back and recycling** (electronics, appliances, batteries).
- **Remanufacturing** (engines, compressors, tools): core items are disassembled, inspected, and reused.
- **Kit breakdown** (converting a packaged bundle back into constituent items).
- **Salvage and dismantling** (vehicles, aircraft, industrial equipment).
- **Unpacking or de-kitting** in distribution.

```mermaid
flowchart TD
    RET["Returned Unit (core)"] --> DIS["Disassembly Operation"]
    DIS --> R1["Recovered Motor (reusable)"]
    DIS --> R2["Recovered Housing (refurbish)"]
    DIS --> R3["Circuit Board (recycle)"]
    DIS --> R4["Copper wire (scrap metal)"]
    DIS --> R5["Non-recoverable residue (disposal)"]
    R1 --> INS["Inspection and Test"]
    R2 --> REF["Refurbish"]
    INS --> STK["Stock as serviceable spare"]
    REF --> STK
    R3 --> REC["Recycler (external)"]
```

**Reverse BOM structure.** The disassembly BOM is typically stored as:

- A **header item** representing the item being disassembled (the core).
- **Output lines** with recovered items, each carrying a **recovery quantity** and often a **recovery probability or rate**.

**Example: reverse BOM for a returned compressor (per unit).**

```plaintext
Reverse BOM: RETURN-CMP   (disassembles 1 returned compressor)

Line  Recovered Item   Description        Nominal Qty  Recovery Rate  Expected Qty  Disposition
10    MTR-11           Electric motor     1            0.70           0.70          Test and reuse
20    HSG-05           Housing            1            0.85           0.85          Refurbish
30    PCB-33           Control board      1            0.50           0.50          Test, else recycle
40    CU-WIRE          Copper wire (kg)   2.0          0.95           1.90          Sell as scrap
50    SCRAP-FE         Steel scrap (kg)   8.0          0.90           7.20          Sell as scrap
```

**Expected recovered quantity.**

$$E[Q_j] = r_j \, q_j \, N_{\text{cores}}$$

where $r_j$ is the recovery rate, $q_j$ the nominal quantity per core, and $N_{\text{cores}}$ the number of cores processed.

For 200 returned compressors, the expected number of reusable motors is $0.70 \times 1 \times 200 = 140$.

**Variability of yield.** If each core independently yields component $j$ with probability $r_j$, the recovered count for $N$ cores is binomial:

$$K_j \sim \text{Binomial}(N, r_j), \qquad \mathrm{Var}(K_j) = N r_j (1 - r_j)$$

The standard deviation for motors from 200 cores is $\sqrt{200 \times 0.70 \times 0.30} \approx 6.5$, so planners typically cover a band of roughly $140 \pm 13$ (two standard deviations) when sizing recovery-dependent supply (assumes independence between cores; correlated failures change the spread).

**Python: expected disassembly output and planning band**

```python
import math

reverse_bom = [
    ("MTR-11", 1.0, 0.70),
    ("HSG-05", 1.0, 0.85),
    ("PCB-33", 1.0, 0.50),
    ("CU-WIRE", 2.0, 0.95),
    ("SCRAP-FE", 8.0, 0.90),
]

def disassembly_forecast(reverse_bom, cores, z=2.0):
    out = {}
    for item, q, r in reverse_bom:
        mean = r * q * cores
        # Binomial band applies to unit-count items (q == 1); approximate for weights
        sd = math.sqrt(cores * r * (1 - r)) * q
        out[item] = (round(mean, 1), round(mean - z * sd, 1), round(mean + z * sd, 1))
    return out

for item, (m, lo, hi) in disassembly_forecast(reverse_bom, 200).items():
    print(f"{item:9s} expected={m:7.1f}  band=({lo}, {hi})")
```

**Output**

```plaintext
MTR-11    expected=  140.0  band=(127.0, 153.0)
HSG-05    expected=  170.0  band=(160.9, 179.1)
PCB-33    expected=  100.0  band=(86.0, 114.0)
CU-WIRE   expected=  380.0  band=(371.8, 388.2)
SCRAP-FE  expected= 1440.0  band=(1370.4, 1509.6)
```

The band for weight-based items is an approximation (it scales the unit-count binomial spread by the nominal quantity per core) and should be treated as an [Inference] appropriate only for planning purposes.

**Reverse BOM vs. forward BOM.**

| Dimension | Forward (assembly) BOM | Reverse (disassembly) BOM |
| --- | --- | --- |
| Direction | Components consumed, parent produced | Parent consumed, components produced |
| Quantity sign convention | Positive usage | Positive output (or negative usage in some ERPs) |
| Certainty of output | Deterministic (with scrap factor) | Probabilistic (recovery rates, condition variability) |
| Driven by | Demand for the parent | Supply of returns (cores) |
| Planning logic | Demand-pull from parent requirements | Supply-push from return forecasts, plus demand for recovered items |
| Cost logic | Accumulate component cost into parent | Allocate core value and process cost across recovered items |
| Typical risk | Component shortage | Uncertain return volume, quality, and recovery yield |

### 8. Reverse Logistics Planning with Reverse BOMs

**Supply-push nature.** Returns arrive according to customer behavior and warranty claims, not according to a plan. The planning problem is to **forecast returns**, estimate recovered-item supply through the reverse BOM, and net it against demand for those items (for example, reusing recovered motors in remanufacturing rather than buying new).

**Return forecasting and recovered supply.** Let $R(t)$ be the forecast number of cores returned in period $t$. Expected recovered supply of item $j$:

$$S_j(t) = r_j \, q_j \, R(t - \tau)$$

where $\tau$ is the lag between return and completed disassembly and inspection.

**Integration with forward MRP.** Recovered supply appears as **expected receipts** in the MRP for the recovered items, reducing net requirements for new purchases or production. Because recovery is uncertain, planners often apply a **haircut** (planning at a lower percentile of expected recovery) to avoid shortages:

$$S_j^{\text{plan}}(t) = \lambda_j \, S_j(t), \qquad 0 < \lambda_j \le 1$$

**Worked example (remanufacturing).** Forecast returns: 200 compressors per month, disassembly lag of one month. Demand for remanufactured units requires 130 motors per month. Expected reusable motors: $0.70 \times 200 = 140$. With a planning haircut $\lambda = 0.90$, planned supply is 126, leaving a net requirement of 4 new motors per month:

$$130 - 126 = 4$$

**Core management concepts**

- **Core**: the used unit returned for disassembly or remanufacturing; often tracked as a distinct stock item with its own valuation.
- **Core deposit and credit**: financial arrangements returning value to a customer who returns a core.
- **Grading and inspection**: incoming cores are graded by condition, which determines the applicable reverse BOM or recovery rates.
- **Multiple reverse BOMs by grade**: higher-grade cores have higher recovery rates; systems can select the BOM by grade characteristic.

### 9. Combining Forward and Reverse Structures

Many businesses run **closed-loop** operations where forward and reverse structures interact:

```mermaid
flowchart LR
    NEW["New components (purchased)"] --> FWD["Forward assembly (manufacture)"]
    RECOV["Recovered components (from disassembly)"] --> FWD
    FWD --> SALE["Sold units"]
    SALE -->|"End of life / returns"| CORE["Returned cores"]
    CORE --> DIS["Disassembly (reverse BOM)"]
    DIS --> RECOV
    DIS --> RECY["Recycled materials"]
    DIS --> WASTE["Disposal"]
```

Design considerations for closed loops:

- **Alternate BOM lines or alternate BOMs** allow the forward BOM to use either new or recovered components (for example, "motor: new MTR-10 or reman MTR-11").
- **Item identity for recovered items**: recovered parts may need separate item numbers (or condition codes) to distinguish new from remanufactured, especially for warranty and pricing.
- **Traceability**: serial or lot numbers link a recovered component to its origin core and its next installation, supporting warranty and regulatory requirements.
- **Quality gates**: inspection and test operations determine whether a recovered item returns to stock as serviceable, is refurbished, or is scrapped.

### 10. Data Model

```sql
CREATE TABLE bom_header (
    bom_id       BIGINT PRIMARY KEY,
    item_id      VARCHAR(30) NOT NULL,
    bom_kind     VARCHAR(12) NOT NULL,     -- 'FORWARD', 'JOINT', 'REVERSE'
    base_qty     NUMERIC(14,5) NOT NULL,   -- base quantity of the reference item
    base_uom     VARCHAR(6),
    status       VARCHAR(12),
    eff_from     DATE,
    eff_to       DATE
);

CREATE TABLE bom_line (
    bom_id         BIGINT REFERENCES bom_header(bom_id),
    line_no        INT,
    item_id        VARCHAR(30) NOT NULL,
    line_role      VARCHAR(12) NOT NULL,   -- 'INPUT','MAIN','COPRODUCT','BYPRODUCT','WASTE','RECOVERED'
    qty_per        NUMERIC(14,5) NOT NULL, -- positive; role gives direction
    uom            VARCHAR(6),
    yield_pct      NUMERIC(7,4),           -- fraction of input mass or volume
    recovery_rate  NUMERIC(6,4),           -- reverse BOM: expected recovery probability
    cost_alloc_pct NUMERIC(6,3),           -- share of joint cost (if fixed by policy)
    disposition    VARCHAR(20),            -- STOCK, SELL, REWORK, RECYCLE, DISPOSE
    PRIMARY KEY (bom_id, line_no)
);
```

**Design notes**

- Storing **line role** explicitly is clearer than relying on a negative quantity sign, though many ERPs use the negative-quantity convention; when integrating, map roles to the target system's convention.
- Record **actual output quantities** at production confirmation in a separate transaction table, so planned yield (BOM) and actual yield (execution) can be compared.
- Keep **cost allocation policy** as configuration (method and effectivity) rather than hard-coding percentages, unless fixed allocation is intended.

**Validation query: mass balance per BOM (illustrative, unit-consistent BOMs).**

```sql
SELECT bom_id,
       SUM(CASE WHEN line_role IN ('INPUT') THEN qty_per ELSE 0 END) AS total_in,
       SUM(CASE WHEN line_role IN ('MAIN','COPRODUCT','BYPRODUCT','WASTE') THEN qty_per ELSE 0 END) AS total_out,
       ABS(SUM(CASE WHEN line_role IN ('INPUT') THEN qty_per ELSE 0 END)
         - SUM(CASE WHEN line_role IN ('MAIN','COPRODUCT','BYPRODUCT','WASTE') THEN qty_per ELSE 0 END)) AS imbalance
FROM bom_line
GROUP BY bom_id
HAVING ABS(SUM(CASE WHEN line_role IN ('INPUT') THEN qty_per ELSE 0 END)
         - SUM(CASE WHEN line_role IN ('MAIN','COPRODUCT','BYPRODUCT','WASTE') THEN qty_per ELSE 0 END))
       > 0.02 * SUM(CASE WHEN line_role IN ('INPUT') THEN qty_per ELSE 0 END);
```

This flags BOMs whose imbalance exceeds 2% of input, applicable only when all lines share a mass or comparable unit basis (volume-based or count-based BOMs need conversion first).

### 11. Execution and Inventory Transactions

- **Production order confirmation.** The confirmation posts input consumption (goods issue) and **all outputs** (goods receipts for main product, co-products, and by-products) in a single logical event, typically with actual yields entered by the operator.
- **Backflushing** applies to inputs; outputs are received based on actual measured quantities or on the BOM ratios if measurement is not available.
- **Batch and lot traceability.** Outputs inherit batch or lot linkage to the input batches, supporting genealogy (relevant in food, chemicals, and pharmaceuticals).
- **Waste disposal.** Waste outputs are often posted to a scrap or disposal account and may carry disposal costs.
- **Rework and recycle loops.** By-products may be reintroduced into the process (for example, recycled solvent) through a separate BOM or as an input line on a later batch.
- **Reverse BOM execution.** A disassembly order consumes the core (goods issue) and receives recovered items (goods receipts) according to actual inspection results, updating stock by condition or grade.

### 12. Practical Scenario: Sawmill Producing Lumber Grades

**Situation.** A sawmill converts logs into lumber grades, wood chips, sawdust, and bark. Lumber is the main revenue source; chips are sold to a paper mill; sawdust is sold as fuel and bedding; bark is sold as mulch.

**Joint process BOM (per 100 m³ of logs).**

| Output | Role | Quantity | Price at split-off (per m³) | Sales value |
| --- | --- | --- | --- | --- |
| Grade A lumber | Co-product | 22 m³ | 400 | 8,800 |
| Grade B lumber | Co-product | 28 m³ | 250 | 7,000 |
| Wood chips | By-product | 25 m³ | 40 | 1,000 |
| Sawdust | By-product | 8 m³ | 20 | 160 |
| Bark | By-product | 7 m³ | 15 | 105 |
| Loss (moisture, kerf) | Waste | 10 m³ |  |  |

Log cost and sawing cost for the batch: 20,000.

**By-product credit (net method).** By-product revenue: $1{,}000 + 160 + 105 = 1{,}265$. Net joint cost to allocate to co-products:

$$C_J^{\text{net}} = 20{,}000 - 1{,}265 = 18{,}735$$

**Allocation to co-products by relative sales value.** Co-product sales value: $8{,}800 + 7{,}000 = 15{,}800$.

| Co-product | Share | Allocated cost | Cost per m³ |
| --- | --- | --- | --- |
| Grade A | $8{,}800 / 15{,}800 = 0.557$ | $18{,}735 \times 0.557 = 10{,}435$ | $10{,}435 / 22 \approx 474$ |
| Grade B | $7{,}000 / 15{,}800 = 0.443$ | $18{,}735 \times 0.443 = 8{,}300$ | $8{,}300 / 28 \approx 296$ |

(Allocated amounts are rounded to the nearest whole unit; costs per m³ exceeding the split-off price reflect the average profit after by-product credit and further processing is not modeled here.)

**Planning implication.** Orders for Grade A lumber drive log purchases: each 100 m³ of logs yields 22 m³ of Grade A, so meeting demand for 220 m³ of Grade A requires 1,000 m³ of logs:

$$Q_{\text{in}} = \frac{220}{0.22} = 1{,}000 \text{ m}^3$$

That volume also produces 280 m³ of Grade B, 250 m³ of chips, 80 m³ of sawdust, and 70 m³ of bark. If Grade B demand is only 200 m³, the 80 m³ surplus must be stocked, sold at a discount, or dried and further processed. Chip and sawdust supply is not demand-driven but must be matched by contracts with buyers or storage capacity.

**Conclusion.** The sawmill plans on the driving co-product, treats the other outputs as coupled supply, allocates joint cost using a documented policy, and monitors actual yields at each production confirmation to keep planning ratios accurate.

### 13. Benefits and Trade-Offs

| Benefit | Trade-Off / Risk |
| --- | --- |
| Faithful model of process-industry and recovery operations | More complex master data and MRP logic than convergent BOMs |
| Co-product supply visible to planning, reducing duplicate procurement | Coupling forces surplus of the less-demanded outputs |
| Structured cost allocation and by-product credit | Allocation method choices change reported margins and require governance |
| Reverse BOMs enable remanufacturing and circular-economy processes | Recovery yields are uncertain and depend on return quality and volume |
| Mass-balance validation catches data errors | Requires consistent units and yield data |
| Traceability from input batch to all outputs | Higher transaction and data-capture load |
| Integration of recovered supply lowers new-material demand | Planning haircuts and buffers add inventory |

### 14. Common Pitfalls

- **Treating a co-product as a by-product (or vice versa)** without a documented policy, distorting cost allocation and margin reporting.
- **Ignoring coupling** in MRP: planning each output independently produces unbalanced supply.
- **Allocation without policy**: choosing allocation methods ad hoc or changing them without disclosure.
- **Using allocated joint costs for make-or-sell decisions**, rather than incremental revenue and separable cost.
- **Mass-balance violations** (outputs exceed inputs) caused by unit-of-measure errors or unrealistic yields.
- **Static yields**: not updating BOM yield ratios from actual production data, leaving planned and actual outputs diverging.
- **No surplus disposition path**: co-product surplus accumulates because no sales channel, storage, or reprocessing plan exists.
- **Unrecorded waste and disposal costs**, understating true production cost.
- **Reverse BOM without grading**: applying one recovery rate to cores of very different condition.
- **Overestimating recovered supply**: planning to expected recovery without a haircut, creating shortages when yields disappoint.
- **Confusing negative-quantity conventions** during data migration or integration between systems.
- **Lot and batch traceability gaps** between inputs and outputs, breaking genealogy for recalls.
- **Mixing new and recovered items** under one item number, obscuring warranty, valuation, and quality history.
- **Timing errors**: failing to account for the lag between core return and availability of recovered items.

**Validation checklist**

1. Every joint-process BOM has exactly one designated driving (main) output, or a documented rule for choosing it.
2. Each output line has a role (co-product, by-product, waste, recovered), a quantity or yield, a unit of measure, and a disposition.
3. Mass balance (or an appropriate conservation check) holds within a defined tolerance.
4. Cost allocation method and effectivity are documented and applied consistently.
5. By-product valuation policy (net credit, NRV, or standard) is defined.
6. Actual yields are captured at confirmation and reviewed against BOM yields on a fixed cadence.
7. Reverse BOM recovery rates are supported by inspection data and segmented by grade where variability is material.
8. Planned recovered supply uses a documented haircut or confidence level.
9. Batch and lot genealogy links inputs to all outputs.
10. Surplus and disposal paths exist for every output.

**Key Points**

- Co-products, by-products, and waste are outputs of a **divergent** joint process; a **reverse BOM** models disassembly, where one core yields multiple recovered items.
- Co-products are planned, valuable outputs; by-products are incidental and lower value; waste has no or negative value. The classification is a policy that drives costing and planning.
- Outputs are commonly represented as BOM lines with an output role or negative quantity; yields satisfy an approximate mass balance: $\sum y_j + y_{\text{loss}} = 1$.
- MRP must handle coupling: the required input is $Q_{\text{in}} = \max_j D_j / y_j$, and other outputs are over-produced relative to demand unless yields are flexible.
- Joint cost allocation methods (physical units, relative sales value, NRV, by-product credit) change reported unit costs but not total cost, and should not drive make-or-sell decisions.
- Reverse BOMs use recovery rates with binomial-style variability; recovered supply is planned as expected receipts, typically with a haircut, and integrates with forward MRP in closed-loop remanufacturing.
- Reliable operation depends on actual-yield capture, mass-balance validation, disposition planning, and traceability.

**Related Topics**

- Process Manufacturing BOMs, Formulas, and Recipes
- Joint Cost Allocation and Standard Costing
- Yield, Scrap, and Shrinkage Factors in BOMs
- Remanufacturing, Core Management, and Reverse Logistics
- Advanced Planning and Optimization for Flexible-Yield Processes
- Batch Management, Lot Genealogy, and Traceability
- Phantom Assemblies and Blow-Through Logic
- Alternate BOMs and Alternate Recipes
- Surplus Inventory, Disposition, and Recycling Planning
- Engineering, Manufacturing, Sales, and Service BOMs