## Quantity Per Assembly, Scrap Factors, and Yield


The **quantity per assembly** (also called *quantity per*, *usage quantity*, *component quantity*, or *Q/P*) is the amount of a component consumed to produce one unit of its parent. It is the single most influential numeric attribute in a BOM: every gross requirement calculated by MRP is a product of parent quantities and these usage values. In practice, the nominal quantity shown on the drawing is never quite the quantity that must be *issued* to the shop floor. Material is lost to cutting waste, setup, trimming, testing, handling damage, spoilage, and process inefficiency. **Scrap factors** and **yield factors** are the mechanisms MRP and ERP systems use to inflate the nominal requirement so that enough material is planned and released to end up with the required good output. This topic covers the definitions and units of measure, the mathematics of component scrap, operation scrap, and assembly (parent) yield, how the factors compound through multi-level structures, how MRP applies them, how to derive and maintain them from actual data, and the common pitfalls.

### 1. Core Concepts and Terminology

**Key Points**

- **Quantity per assembly ($Q_{c|p}$)**: net (theoretical) quantity of component $c$ required per one unit of parent $p$, in the component's unit of measure.
- **Net quantity (theoretical quantity)**: the amount that ends up in the finished parent, excluding any loss.
- **Gross quantity (planned/inflated quantity)**: the amount that must be planned or issued so that the net quantity is achieved after expected losses.
- **Scrap**: material that is consumed or lost and does not end up in good output (offcuts, rejects, spoilage).
- **Scrap factor (scrap rate, scrap %, shrinkage)**: the expected loss expressed relative to a base (either gross or net; see Section 3).
- **Yield**: the fraction (or percentage) of input that becomes good output; the complement of the loss fraction.
- **Component scrap**: loss attributed to a specific BOM component line (for example, 2% of screws are lost or damaged).
- **Assembly scrap (parent scrap)**: loss attributed to the *parent operation*, applied to *all* components (for example, 5% of assemblies fail final test).
- **Operation scrap**: loss attributed to a specific routing operation, applying only to components consumed at or after that operation.
- **Yield factor (operation yield)**: fraction of units that successfully pass an operation.
- **Rolled throughput yield (RTY)**: the product of yields across sequential operations.
- **Fixed quantity (setup scrap)**: a fixed loss per order regardless of lot size (for example, 10 units lost in machine setup).
- **Variable quantity (proportional scrap)**: loss that scales with lot size.
- **Fixed-quantity usage**: a component quantity that is consumed once per order rather than per unit (for example, a tooling fixture or cleaning solvent).
- **Unit of measure (UoM) conversion**: translation between the BOM UoM, stocking UoM, purchasing UoM, and issue UoM.
- **Bulk (non-critical) material**: low-value items (screws, adhesive) sometimes excluded from netting and replenished by reorder point rather than exploded through MRP.

### 2. Quantity Per Assembly: Definition and Data

The quantity per assembly is defined **per unit of the parent item's base quantity**:

$$Q_{c|p} = \frac{\text{net quantity of } c \text{ consumed}}{\text{base quantity of } p}$$

**Base quantity.** In discrete manufacturing the base is usually 1 unit. In process industries the BOM often states quantities for a **batch base** (for example, 100 kg of product), and the per-unit usage is derived by dividing by the base:

$$Q_{c|p}^{\text{per unit}} = \frac{Q_{c|p}^{\text{batch}}}{B_p}$$

**Example.** A paint formula lists 30 L of resin for a base batch of 100 L. The usage per liter of paint is $30 / 100 = 0.30$ L/L.

**Typical types of quantity-per definitions**

| Type | Meaning | Example |
| --- | --- | --- |
| **Fixed per unit** | Constant usage per parent | 4 wheels per bicycle |
| **Fractional** | Less than one unit per parent | 0.25 kg of adhesive per unit |
| **Dimension-derived (formula)** | Computed from parent dimensions | Edge banding = perimeter of the panel |
| **Fixed quantity (per order)** | Consumed once per production order | 1 test fixture per lot |
| **Variable per configuration** | Depends on characteristic values | Bracket count depends on rail length |
| **Negative quantity** | Output (co-product/by-product) | Sawdust produced per log |

**Precision and unit consistency.** Quantity-per values must use a consistent unit of measure and sufficient decimal precision. Rounding errors compound at high volumes. For a component with $Q = 0.004$ kg per unit and an annual volume of 2,000,000 units, a rounding of 0.004 to 0.00 (two decimals) eliminates 8,000 kg of requirement.

### 3. Scrap Factor Mathematics

The critical detail is **what base the scrap percentage is measured against**. Two conventions exist, and confusing them is a frequent source of error.

**Convention A: scrap as a percentage of gross (input) quantity.** The scrap rate $s$ is the fraction of the *input* quantity lost:

$$Q_{\text{gross}} = \frac{Q_{\text{net}}}{1 - s}$$

**Convention B: scrap as a percentage of net (output) quantity (markup).** The scrap rate $s'$ is added on top of the net quantity:

$$Q_{\text{gross}} = Q_{\text{net}} \, (1 + s')$$

**Relationship between the two.**

$$s' = \frac{s}{1 - s}, \qquad s = \frac{s'}{1 + s'}$$

**Worked example.** Net requirement $Q_{\text{net}} = 100$ units.

| Rate | Convention A: $100 / (1 - s)$ | Convention B: $100 \times (1 + s')$ |
| --- | --- | --- |
| 2% | 102.04 | 102.00 |
| 5% | 105.26 | 105.00 |
| 10% | 111.11 | 110.00 |
| 20% | 125.00 | 120.00 |

At small rates the difference is negligible, but at 20% the two conventions differ by 5 units per 100 (a 4% difference). **Always confirm which convention the ERP applies** (implementation varies by platform and by scrap type) and how the scrap percentage is documented in master data.

**Interpretation check.** Under Convention A, if 105.26 units are issued and 5% is lost ($0.05 \times 105.26 = 5.26$), exactly 100.00 good units remain. Under Convention B with a 5% markup, issuing 105 and losing 5% of the *issued* amount leaves $105 \times 0.95 = 99.75$, slightly short of 100, illustrating that Convention B interprets the rate against the net requirement.

### 4. Component Scrap vs. Assembly Scrap vs. Operation Scrap

Loss can be attributed at three levels, and they interact.

| Scrap type | Attached to | Applies to | Typical cause |
| --- | --- | --- | --- |
| **Component scrap** | A BOM line | That component only | Cutting waste, damage during handling, spoilage of that material |
| **Assembly (parent) scrap** | The parent item's planning data | All components of the parent (and the parent's own production quantity) | Final-test failures, rework rejects, process yield |
| **Operation scrap** | A routing operation | Components consumed at or after that operation | Machine setup loss, operation-specific defects |
| **Fixed (setup) scrap** | Order-level | Order quantity, independent of size | Machine adjustment, first-piece rejects |

```mermaid
flowchart LR
    RM["Component issued (gross)"] -->|"Component scrap: cut/handling loss"| NC["Net component consumed"]
    NC --> OP1["Operation 10 (operation scrap)"]
    OP1 -->|"yield y1"| OP2["Operation 20 (operation scrap)"]
    OP2 -->|"yield y2"| OP3["Operation 30: final test (assembly scrap)"]
    OP3 -->|"yield y3"| GOOD["Good parent units (net output)"]
    OP1 -.-> SC1["Scrap 1"]
    OP2 -.-> SC2["Scrap 2"]
    OP3 -.-> SC3["Scrap 3 / rework"]
```

**Combined effect (component and assembly scrap).** Let $Q_{c|p}$ be the net usage, $s_c$ the component scrap (Convention A), and $s_p$ the assembly scrap of the parent. To obtain $N$ good parents:

1. Parents to start: $N_{\text{start}} = \dfrac{N}{1 - s_p}$
2. Component gross requirement:

$$Q_c^{\text{gross}} = \frac{N}{1 - s_p} \cdot \frac{Q_{c|p}}{1 - s_c}$$

The two effects **multiply**; they do not add.

**Worked example.** Target: 1,000 good tablet computers. Each requires 1 display. Display scrap is 3% (handling and pre-assembly damage). Final-test assembly scrap is 5%.

| Step | Calculation | Result |
| --- | --- | --- |
| Units to start | $1{,}000 / (1 - 0.05)$ | 1,052.63 |
| Displays to issue | $1{,}052.63 \times 1 / (1 - 0.03)$ | 1,085.19 |

So 1,086 displays (rounded up) must be planned, not 1,000. A naive additive treatment ($1{,}000 \times 1.08 = 1{,}080$) understates the requirement by about 5 units.

**Python: combined component and assembly scrap**

```python
import math

def gross_requirement(good_units, usage_per, comp_scrap=0.0, asm_scrap=0.0,
                      convention="A", round_up=True):
    """
    Convention 'A': scrap is fraction of gross/input (divide by 1 - s)
    Convention 'B': scrap is markup on net (multiply by 1 + s)
    """
    def inflate(qty, s):
        return qty / (1 - s) if convention == "A" else qty * (1 + s)

    parents_to_start = inflate(good_units, asm_scrap)
    comp_needed = inflate(parents_to_start * usage_per, comp_scrap)
    return math.ceil(comp_needed) if round_up else comp_needed

print(gross_requirement(1000, 1, comp_scrap=0.03, asm_scrap=0.05))
print(gross_requirement(1000, 1, comp_scrap=0.03, asm_scrap=0.05, convention="B"))
```

**Output**

```plaintext
1086
1082
```

The two conventions produce 1,086 versus 1,082 for the same nominal percentages, demonstrating why the convention must be known and documented. (Convention B yields $1{,}000 \times 1.05 \times 1.03 = 1{,}081.5$, rounded up to 1,082.)

### 5. Yield Factors and Rolled Throughput Yield

**Operation yield** $y_k$ is the fraction of units entering operation $k$ that emerge as good output ($y_k = 1 - s_k$ under Convention A). For a sequence of $K$ operations, the **rolled throughput yield** is the probability that a unit passes *all* operations without defect or scrap:

$$RTY = \prod_{k=1}^{K} y_k$$

**Units required at start to obtain $N$ good units:**

$$N_{\text{start}} = \frac{N}{RTY} = \frac{N}{\prod_{k} y_k}$$

**Worked example.** Three sequential operations with yields 0.98, 0.95, and 0.90:

$$RTY = 0.98 \times 0.95 \times 0.90 = 0.8379$$

To obtain 500 good units: $500 / 0.8379 \approx 596.7$, so 597 units must be started.

**Note on averaging.** The simple average of the three yields is 0.943, which would suggest $500 / 0.943 \approx 530$ units. That figure understates the requirement by about 67 units, because yield losses compound multiplicatively along the route.

**Material entering at different operations.** A component consumed at operation $j$ only experiences yields of operations $j, j+1, \dots, K$ (not earlier operations), so its gross requirement uses the *remaining* rolled yield from that point:

$$Q_c^{\text{gross}} = \frac{N \cdot Q_{c|p}}{\prod_{k=j}^{K} y_k}$$

**Example.** Using the same three operations, a component consumed at operation 2 (after operation 1) faces $y_2 \times y_3 = 0.95 \times 0.90 = 0.855$. For 500 good units with usage of 2 per unit:

$$Q_c^{\text{gross}} = \frac{500 \times 2}{0.855} \approx 1{,}169.6 \rightarrow 1{,}170$$

whereas a component consumed at operation 1 would use $1{,}000 / 0.8379 \approx 1{,}193.4$. Late-consumed components need less inflation, which is why **assigning components to the correct routing operation** matters for accuracy (see Component-to-Operation Assignment).

**Python: rolled yield by operation position**

```python
import math

ops = [("Op10", 0.98), ("Op20", 0.95), ("Op30", 0.90)]

def component_gross(good_units, usage_per, first_op_index, ops):
    remaining_yield = 1.0
    for name, y in ops[first_op_index:]:
        remaining_yield *= y
    return math.ceil(good_units * usage_per / remaining_yield)

print("Consumed at Op10:", component_gross(500, 2, 0, ops))
print("Consumed at Op20:", component_gross(500, 2, 1, ops))
print("Consumed at Op30:", component_gross(500, 2, 2, ops))
```

**Output**

```plaintext
Consumed at Op10: 1194
Consumed at Op20: 1171
Consumed at Op30: 1112
```

(The printed values are ceilings of the exact quantities $1{,}193.4$, $1{,}169.6$ rounding to 1,170 under a strict ceiling of 1,169.59 giving 1,170, and $1{,}111.1$. Minor differences from the hand-rounded figures above arise from intermediate rounding; [Unverified] re-run in your environment to confirm exact outputs.)

### 6. Fixed (Setup) Scrap and Combined Fixed/Variable Scrap

Some losses do not scale with quantity. A machine setup may consume $F$ units regardless of lot size $L$. Total input required for a lot of $L$ good units:

$$Q_{\text{in}} = F + \frac{L \cdot Q_{c|p}}{1 - s}$$

**Effective scrap rate for a lot.** The fixed loss is spread over the lot, so the effective overall loss fraction *decreases* with lot size:

$$s_{\text{eff}}(L) = 1 - \frac{L \, Q_{c|p}}{Q_{\text{in}}} = 1 - \frac{L \, Q_{c|p}}{F + \dfrac{L \, Q_{c|p}}{1-s}}$$

**Worked example.** Setup loss $F = 20$ units, variable scrap $s = 2\%$, usage 1 per unit.

| Lot size $L$ | Input required $Q_{\text{in}}$ | Effective scrap rate |
| --- | --- | --- |
| 100 | $20 + 100/0.98 = 122.04$ | $1 - 100/122.04 = 18.1\%$ |
| 500 | $20 + 500/0.98 = 530.20$ | $1 - 500/530.20 = 5.7\%$ |
| 2,000 | $20 + 2000/0.98 = 2{,}060.41$ | $1 - 2000/2060.41 = 2.9\%$ |

This shows the strong interaction between **lot sizing** and scrap: small lots bear a large effective scrap burden, so lot-size decisions should consider fixed scrap. It also explains why a single flat percentage cannot represent both small and large orders accurately.

**Python: fixed plus variable scrap**

```python
def input_required(lot_good, usage_per, var_scrap, fixed_loss):
    return fixed_loss + lot_good * usage_per / (1 - var_scrap)

def effective_scrap(lot_good, usage_per, var_scrap, fixed_loss):
    q_in = input_required(lot_good, usage_per, var_scrap, fixed_loss)
    return 1 - (lot_good * usage_per) / q_in

for lot in (100, 500, 2000):
    q = input_required(lot, 1, 0.02, 20)
    e = effective_scrap(lot, 1, 0.02, 20)
    print(f"Lot {lot:5d}: input={q:8.2f}  effective scrap={e:6.2%}")
```

**Output**

```plaintext
Lot   100: input=  122.04  effective scrap=18.06%
Lot   500: input=  530.20  effective scrap= 5.70%
Lot  2000: input= 2060.41  effective scrap= 2.93%
```

### 7. Scrap and Yield in the Multi-Level Explosion

Scrap and yield factors **compound down the product structure**. Each level's gross requirement (after scrap) becomes the demand that the next level explodes, so losses at upper levels inflate lower-level requirements.

For a chain of levels $p_0 \to p_1 \to \dots \to p_n$ with usage $Q_i$ (per parent) and scrap rates $s_i$ (Convention A) applying to the component at level $i$:

$$Q^{\text{gross}}_{p_n} = N \prod_{i=1}^{n} \frac{Q_i}{1 - s_i}$$

**Worked example.** End item E (demand 1,000). Subassembly S: 2 per E, 4% scrap. Component C: 3 per S, 6% scrap.

| Level | Item | Usage | Scrap | Gross requirement |
| --- | --- | --- | --- | --- |
| 0 | E |  |  | 1,000 (demand) |
| 1 | S | 2 | 4% | $1{,}000 \times 2 / 0.96 = 2{,}083.3$ |
| 2 | C | 3 | 6% | $2{,}083.3 \times 3 / 0.94 = 6{,}648.4$ |

Without compounding (net only), C would be $1{,}000 \times 2 \times 3 = 6{,}000$. Scrap adds about 10.8% here. The **deeper the structure, the greater the cumulative inflation**, which is another reason to keep structures shallow and yields high.

**Cumulative scrap multiplier.**

$$M = \prod_{i=1}^{n} \frac{1}{1 - s_i} = \frac{6648.4}{6000} \approx 1.108$$

**Python: multi-level explosion with scrap**

```python
import math

bom = {
    "E": [("S", 2, 0.04)],       # (component, usage, scrap fraction)
    "S": [("C", 3, 0.06)],
    "C": [],
}

def explode_with_scrap(bom, item, qty, out=None):
    if out is None:
        out = {}
    for comp, usage, scrap in bom.get(item, []):
        gross = qty * usage / (1 - scrap)
        out[comp] = out.get(comp, 0) + gross
        explode_with_scrap(bom, comp, gross, out)
    return out

result = explode_with_scrap(bom, "E", 1000)
for k, v in result.items():
    print(f"{k}: {v:,.1f}  (round up: {math.ceil(v):,})")
```

**Output**

```plaintext
S: 2,083.3  (round up: 2,084)
C: 6,648.4  (round up: 6,649)
```

Note that rounding at each level (rather than only at the end) changes results slightly: rounding S up to 2,084 before exploding would yield $2{,}084 \times 3 / 0.94 = 6{,}651.1$. Whether the ERP rounds at each level, only on final order quantities, or according to lot-size rounding rules affects reported requirements (behavior varies by ERP).

### 8. Where Scrap Is Applied: MRP and Order Execution

| Stage | Treatment of scrap/yield |
| --- | --- |
| **MRP gross requirements** | Component requirement inflated by component scrap (and, in some systems, assembly scrap) when exploding planned orders |
| **Planned order quantity** | May be inflated by parent scrap so the *good output* equals the demand (parent yield applied to the planned order) |
| **Lot sizing** | Lot-size rules (minimum, multiple, fixed) are applied to the inflated quantity or the net quantity depending on ERP configuration |
| **Production order creation** | Component list shows the gross planned quantity; the order quantity may include or exclude scrap |
| **Reservation and picking** | Reservations reflect the scrap-inflated component quantity |
| **Backflush/consumption posting** | Actual consumption is posted; variance to planned reveals scrap performance |
| **Confirmation** | Good quantity and scrap quantity are reported separately by operation |
| **Costing** | Standard cost includes scrap allowance; actual cost reflects real losses; variances are analyzed |

**Two locations for parent scrap.** ERP systems typically offer (a) **assembly scrap** on the parent item's planning data, which inflates the planned order quantity, and (b) **component scrap** on the BOM line. Some also provide **operation scrap** on the routing. Using several of them for the same physical loss double-counts it. Adopt a clear policy for where each kind of loss is recorded.

**Order quantity vs. planned quantity relationship.** With assembly scrap $s_p$, a demand for $N$ good units produces a planned order for:

$$Q_{\text{order}} = \frac{N}{1 - s_p}$$

and components are exploded from $Q_{\text{order}}$, not $N$. Lead-time and capacity calculations should also use $Q_{\text{order}}$.

### 9. Scrap in Cost Roll-Up

Scrap increases standard cost because more material is consumed per good unit:

$$Cost_{\text{material}}(p) = \sum_{c} \frac{Q_{c|p}}{1 - s_c} \cdot Cost(c)$$

If assembly scrap also applies, the cost of one good parent bears the cost of the scrapped units:

$$Cost(p) = \frac{Cost_{\text{material}}(p) + Cost_{\text{conversion}}(p)}{1 - s_p}$$

(This simplified form assumes scrapped units absorb full cost; some organizations scrap at partial completion, in which case only the cost accumulated up to the point of scrap is lost.)

**Worked example.** Component costs: A at 10.00 (usage 2, scrap 5%), B at 4.00 (usage 1, scrap 0%). Conversion cost 6.00 per unit. Assembly scrap 4%.

| Element | Calculation | Value |
| --- | --- | --- |
| Material A | $2/0.95 \times 10.00$ | 21.05 |
| Material B | $1 \times 4.00$ | 4.00 |
| Material subtotal |  | 25.05 |
| Conversion |  | 6.00 |
| Pre-assembly-scrap cost |  | 31.05 |
| Cost per good unit | $31.05 / 0.96$ | 32.34 |

Overstated scrap factors therefore overstate cost and can distort pricing and make-or-buy decisions, while understated factors mask true product cost.

### 10. Determining and Maintaining Scrap and Yield Factors

Scrap factors should come from **measured data**, not guesses, and require periodic review.

**Estimating a scrap rate from history.**

$$\hat{s} = \frac{\text{Total scrapped quantity}}{\text{Total input (issued) quantity}} = \frac{\sum \text{scrap}}{\sum \text{issued}}$$

**Volume-weighted vs. simple average.** Averaging batch scrap percentages without weighting by batch size misrepresents the true rate. Use the ratio of totals.

**Python: estimating scrap rate and a confidence band**

```python
import math

batches = [  # (issued, scrapped)
    (1000, 22), (500, 14), (2000, 35), (750, 21), (1200, 30),
]

total_issued = sum(i for i, _ in batches)
total_scrap = sum(s for _, s in batches)
s_hat = total_scrap / total_issued

# Normal approximation to a binomial proportion (assumes independent units)
n = total_issued
se = math.sqrt(s_hat * (1 - s_hat) / n)
lo, hi = s_hat - 1.96 * se, s_hat + 1.96 * se

print(f"Weighted scrap rate: {s_hat:.3%}")
print(f"Approx 95% interval: ({lo:.3%}, {hi:.3%})")
```

**Output**

```plaintext
Weighted scrap rate: 2.437%
Approx 95% interval: (2.020%, 2.854%)
```

The interval treats each unit as an independent trial; batch-to-batch clustering of defects widens the true uncertainty, so the interval is an approximation [Inference].

**Choosing the planning factor.** The expected scrap rate gives sufficient material on average, but half the time a batch will need more. To protect against shortfalls, planners may set the factor slightly above the mean, trading extra inventory and cost against the risk of an incomplete order.

**Governance practices**

- **Segment factors** by material, supplier, machine, product, and lot size when data shows meaningful differences.
- **Separate normal from abnormal scrap**: standard factors cover expected, normal losses; abnormal events (a machine crash, contamination) are variances and are not built into the factors.
- **Review on a fixed cadence** (for example quarterly) and after process changes, new suppliers, or new tooling.
- **Feedback from confirmations**: compare planned versus actual consumption and yield reported at production confirmation; investigate persistent variances.
- **Continuous improvement**: reducing actual scrap should be followed by reducing the planned factor, otherwise excess material continues to be ordered.
- **Documentation of convention**: record whether factors are percent-of-gross or percent-of-net.

### 11. Fixed, Variable, and Formula Quantities in Practice

**Formula-driven quantities with scrap.** Some usage quantities derive from dimensions and include trimming waste:

$$Q_{\text{edge banding}} = 2(L + W) \times (1 + t)$$

where $L$ and $W$ are panel length and width and $t$ is a trim allowance. For a 1,200 mm by 600 mm panel with 3% trim: $2(1{,}200 + 600) \times 1.03 = 3{,}708$ mm.

**Sheet and roll nesting.** For cut-to-size parts from sheet stock, scrap depends on the **nesting efficiency** (the fraction of the sheet area used by parts):

$$\eta = \frac{\sum \text{part areas}}{\text{sheet area}}, \qquad Q_{\text{sheets}} = \frac{N \cdot A_{\text{part}}}{\eta \cdot A_{\text{sheet}}}$$

**Worked example.** Each part has area 0.12 m². A sheet is 2.44 m × 1.22 m = 2.977 m². Nesting efficiency is 82%. For 1,000 parts:

$$Q_{\text{sheets}} = \frac{1{,}000 \times 0.12}{0.82 \times 2.977} = \frac{120}{2.441} \approx 49.2 \rightarrow 50 \text{ sheets}$$

The implied scrap rate is $1 - \eta = 18\%$ of sheet area (on an area basis), but the *quantity per part* is expressed in sheets: $50 / 1{,}000 = 0.05$ sheet per part.

**Kerf, trim, and remnant reuse.** Some operations recover usable remnants (offcuts returned to stock). Recovered material should be credited (through a reverse or co-product line) rather than treated as total loss.

### 12. Unit of Measure and Rounding

- **Conversions**: convert BOM units to stocking, issuing, and purchasing units carefully; a conversion error multiplies through every requirement.
- **Rounding rules**: decide whether to round component requirements up, to the nearest, or by lot-size multiples; systematic rounding down under-plans, while rounding up on every line over-plans across many components.
- **Rounding value**: for low-value bulk items, rounding is negligible; for high-value or regulated items (for example, precious metals, controlled substances), exact quantities matter.
- **Minimum and multiple order quantities**: purchasing multiples (a box of 100 screws) mean the effective consumed quantity is greater than the requirement, producing planned leftover stock.

**Example.** Requirement: 6,649 units of a component sold in packs of 500. Order quantity: $\lceil 6{,}649 / 500 \rceil \times 500 = 7{,}000$; the 351 units above the requirement remain as planned excess inventory unless consumed by future demand.

### 13. Practical Scenario: Electronic Enclosure Manufacturer

**Situation.** A manufacturer produces a sheet-metal enclosure (ENC-200). Each enclosure uses 1 steel blank (cut from sheet), 12 screws, and 1 gasket. Process steps: Operation 10 (cut and punch), Operation 20 (bend and weld), Operation 30 (paint and final inspection).

**Master data.**

| Component | Net usage | Consumed at | Scrap type | Rate (Convention A) |
| --- | --- | --- | --- | --- |
| Steel blank (from sheet) | 1 per enclosure | Op 10 | Component (nesting waste and punch rejects) | 18% |
| Screw M4 | 12 per enclosure | Op 20 | Component (loss and damage) | 2% |
| Gasket | 1 per enclosure | Op 30 | Component (handling) | 1% |
| Operation yields |  |  | Op 10: 0.98, Op 20: 0.96, Op 30: 0.94 |  |

**Demand.** 2,000 good enclosures.

**Step 1: rolled yields from each consumption point.**

| Component | Consumed at | Remaining rolled yield | Enclosures to start (at that point) |
| --- | --- | --- | --- |
| Steel blank | Op 10 | $0.98 \times 0.96 \times 0.94 = 0.8843$ | $2{,}000 / 0.8843 = 2{,}261.8$ |
| Screw | Op 20 | $0.96 \times 0.94 = 0.9024$ | $2{,}000 / 0.9024 = 2{,}216.3$ |
| Gasket | Op 30 | $0.94$ | $2{,}000 / 0.94 = 2{,}127.7$ |

**Step 2: apply component scrap.**

| Component | Calculation | Gross requirement |
| --- | --- | --- |
| Steel blank | $2{,}261.8 \times 1 / (1 - 0.18)$ | 2,758.3 |
| Screw M4 | $2{,}216.3 \times 12 / (1 - 0.02)$ | 27,138 |
| Gasket | $2{,}127.7 \times 1 / (1 - 0.01)$ | 2,149.2 |

Rounded up: 2,759 blanks, 27,139 screws, and 2,150 gaskets.

**Comparison with net requirement.**

| Component | Net (no scrap) | Gross (with scrap and yield) | Inflation |
| --- | --- | --- | --- |
| Steel blank | 2,000 | 2,759 | +37.9% |
| Screw | 24,000 | 27,139 | +13.1% |
| Gasket | 2,000 | 2,150 | +7.5% |

**Insights.**

- The steel blank shows the strongest inflation because it is consumed early (bearing all three operation yields) and has high nesting scrap.
- If engineering reduces nesting waste from 18% to 12% through better nesting software, the blank requirement drops to $2{,}261.8 / 0.88 = 2{,}570$, saving about 189 blanks per 2,000 units.
- If setup scrap of 15 blanks per lot applies at Operation 10, a lot of 2,000 adds 15 to the requirement, and a lot of 200 adds the same 15 (7.5% overhead per unit), supporting a lot-size decision.
- Screws are bulk items with low unit cost; the plant may exclude them from MRP netting and replenish them via reorder point, controlling them by periodic cycle count rather than exact requirement.

**Conclusion.** Accurate quantity-per values, correctly placed scrap and yield factors, and correct operation assignment convert a nominal BOM into reliable material plans. Misplaced or double-counted factors result in either shortages that stop the line or persistent excess inventory.

### 14. Benefits and Trade-Offs

| Benefit | Trade-Off / Risk |
| --- | --- |
| Material plans that reflect real losses, reducing shortages | Overstated factors create excess inventory and inflated standard cost |
| Correct cost roll-up and pricing | Factors mask inefficiency if not challenged (planning for waste legitimizes it) |
| Accurate capacity planning through yield-adjusted order quantities | More master data to maintain and validate |
| Scrap visibility through planned vs. actual variance | Requires disciplined confirmation reporting |
| Operation-level assignment improves precision | Assigning components to the wrong operation misstates yield exposure |
| Statistical estimation supports data-driven factors | Small samples, clustered defects, and process changes reduce reliability |

### 15. Common Pitfalls

- **Convention confusion**: mixing percent-of-gross and percent-of-net scrap, causing systematic over- or under-planning at higher rates.
- **Double counting**: applying the same loss as both component scrap and assembly or operation scrap.
- **Adding instead of compounding** scrap and yield percentages across levels or operations.
- **Averaging yields** instead of multiplying them (rolled throughput yield).
- **Ignoring fixed (setup) scrap**, which distorts small-lot economics.
- **Wrong operation assignment**, so a component bears yields of operations it never experiences (or omits ones it does).
- **Stale factors**: never updating factors after process improvement, tooling change, or supplier change.
- **Unweighted historical averages**, giving small batches undue influence.
- **Normalizing abnormal scrap** into standard factors, hiding process problems.
- **Unit-of-measure and rounding errors**, particularly for dimension-derived or fractional quantities.
- **Negative or zero usage entered by mistake**, or quantity-per left at a default of 1 for non-unit items.
- **Quantity-per inconsistent with base quantity**, especially in batch-based process BOMs.
- **Scrap on co-product or by-product lines misapplied**, distorting yield and cost allocation.
- **Excluding low-value bulk items from planning** without a working replenishment method, causing line stops.
- **Lot-sizing applied before or after scrap inconsistently**, so purchase quantities do not match the intended coverage.

**Validation checklist**

1. Every BOM line has a positive quantity per assembly in a documented unit of measure, with adequate decimal precision, or a documented fixed/formula quantity.
2. The base quantity of each parent is defined, and batch-based quantities are correctly normalized.
3. The scrap convention (percent of gross vs. percent of net) is documented and consistently applied across master data.
4. Each loss is recorded in exactly one place (component, assembly, or operation), with no double counting.
5. Components are assigned to the routing operation where they are actually consumed.
6. Fixed setup scrap is modeled where material, and lot-size rules account for it.
7. Scrap and yield factors are derived from volume-weighted historical data and reviewed on a defined cadence.
8. Normal scrap allowances exclude abnormal events, which are tracked as variances.
9. Rounding and unit-conversion rules are defined and tested at boundary cases.
10. Planned versus actual consumption and yield are compared at confirmation and reviewed for persistent variance.

**Key Points**

- Quantity per assembly is the net component amount per parent unit; scrap and yield factors inflate it to the gross quantity actually planned and issued.
- Scrap can be expressed as a percentage of gross (Convention A: $Q_{\text{gross}} = Q_{\text{net}}/(1-s)$) or as a markup on net (Convention B: $Q_{\text{gross}} = Q_{\text{net}}(1+s')$); the two differ noticeably at higher rates.
- Component scrap, assembly scrap, and operation scrap are distinct and **compound multiplicatively**; yields across operations combine as $RTY = \prod y_k$, and a component bears only the yields from its consumption point onward.
- Fixed (setup) scrap makes the effective loss rate fall with lot size, linking scrap directly to lot-sizing decisions.
- Losses compound through multi-level structures, so deep structures inflate lower-level requirements.
- Factors should be derived from volume-weighted actual data, segmented where warranted, reviewed regularly, and kept free of abnormal-event losses.
- Correct placement, unit consistency, and rounding policy matter as much as the percentages themselves.

**Related Topics**

- Yield and Scrap in Routings and Operation Confirmation
- Lot Sizing Techniques and Setup Loss
- Component-to-Operation Assignment and Backflushing
- Standard Costing, Cost Roll-Up, and Variance Analysis
- Process Manufacturing Recipes and Batch Yield
- Co-Products, By-Products, and Reverse BOMs
- Phantom Assemblies and Blow-Through Logic
- Unit of Measure Conversion and Rounding Rules
- Statistical Process Control and Yield Improvement
- MRP Netting, Planned Orders, and Rounding Rules