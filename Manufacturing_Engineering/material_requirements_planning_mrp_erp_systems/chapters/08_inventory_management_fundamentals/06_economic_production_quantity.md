## Economic Production Quantity

### Overview

Economic Production Quantity (EPQ), also known as the Economic Manufacturing Quantity (EMQ) or Production Lot Size Model, is an extension of the basic Economic Order Quantity (EOQ) model designed for items that are manufactured in-house rather than purchased from an external supplier. Unlike EOQ, which assumes instantaneous replenishment (the entire order quantity arrives at once), EPQ accounts for a **finite production rate**, where inventory accumulates gradually during a production run while simultaneous demand consumption occurs. This makes EPQ directly applicable to MRP systems computing optimal manufacturing batch sizes for internally produced components and finished goods.

### Core Assumptions

- Production occurs at a constant, finite rate $p$ (units/time period)
- Demand is consumed at a constant rate $d$ (units/time period), with $p > d$ (production must exceed demand, otherwise inventory can never accumulate)
- Setup cost $S$ is incurred once per production run, independent of run size
- Holding cost $H$ is incurred per unit per year on average inventory
- No stockouts are permitted (in the basic EPQ model)
- Production and consumption occur simultaneously during the production phase
- Single item, single production facility, no capacity constraints from other items

These assumptions represent an idealization of batch manufacturing; real production environments often violate one or more of them (e.g., shared equipment across multiple items introduces capacity contention). [Inference]

### Model Structure: Production and Depletion Cycle

The EPQ cycle consists of two distinct phases:

1. **Production phase** (duration $t_p$): The facility produces at rate $p$ while demand simultaneously depletes inventory at rate $d$. Net inventory build-up rate is $(p - d)$.
2. **Depletion phase** (duration $t_d$): Production stops; inventory depletes solely due to demand at rate $d$, until it reaches zero and the cycle repeats.

Because inventory never reaches the full batch quantity $Q$ (it is continuously consumed even during production), the maximum inventory level is lower than in the standard EOQ model, which reduces average holding cost for the same batch size.

### Derivation

#### Maximum Inventory Level

During the production phase (length $t_p = Q/p$), inventory builds at net rate $(p-d)$:

$$I_{max} = (p - d) \times t_p = (p-d) \times \frac{Q}{p} = Q\left(1 - \frac{d}{p}\right)$$

#### Average Inventory Level

Since inventory follows a triangular sawtooth pattern (rising during production, falling during depletion, starting and ending at zero):

$$I_{avg} = \frac{I_{max}}{2} = \frac{Q}{2}\left(1 - \frac{d}{p}\right)$$

#### Total Annual Cost Function

$$TC(Q) = \frac{D}{Q}S + \frac{Q}{2}\left(1 - \frac{d}{p}\right)H$$

Where $D$ is annual demand, and the holding cost term is reduced by the factor $\left(1 - \frac{d}{p}\right)$ compared to the standard EOQ formula, reflecting the lower average inventory achieved through gradual replenishment.

#### Optimal Production Quantity

Setting $\frac{d(TC)}{dQ} = 0$ and solving:

$$Q^* = \sqrt{\frac{2DS}{H\left(1 - \dfrac{d}{p}\right)}}$$

This can also be written using the ratio $D/p$ (since $d = D/\text{operating days}$, and depending on unit convention, $d/p$ is often expressed as the ratio of annual demand to annual production capacity):

$$Q^* = \sqrt{\frac{2DS}{H}} \times \sqrt{\frac{1}{1 - \dfrac{d}{p}}}$$

**Key relationship**: EPQ's $Q^*$ is always **larger** than the equivalent EOQ $Q^*$ for the same $D$, $S$, $H$, because the factor $\sqrt{1/(1-d/p)} > 1$. This is intuitive: since gradual replenishment reduces average inventory per unit ordered, larger batches become economically justified. [Inference]

### Derived Metrics

**Maximum inventory level at optimum:**

$$I_{max}^* = Q^*\left(1 - \frac{d}{p}\right)$$

**Production run length (time producing):**

$$t_p = \frac{Q^*}{p}$$

**Cycle length (time between run starts):**

$$T = \frac{Q^*}{D}$$

**Number of production runs per year:**

$$N = \frac{D}{Q^*}$$

**Total minimum annual cost:**

$$TC(Q^*) = \sqrt{2DSH\left(1 - \frac{d}{p}\right)}$$

### Worked Example

A manufacturer produces a component with the following parameters:

- Annual demand $D = 20{,}000$ units/year
- Production rate $p = 200$ units/day
- Demand rate $d = 80$ units/day (assuming 250 operating days/year, $D/250 = 80$)
- Setup cost $S = \$150$ per production run
- Holding cost $H = \$4$ per unit/year

**Step 1: Compute the factor $(1 - d/p)$**

$$1 - \frac{80}{200} = 1 - 0.4 = 0.6$$

**Step 2: Compute $Q^*$**

$$Q^* = \sqrt{\frac{2 \times 20{,}000 \times 150}{4 \times 0.6}} = \sqrt{\frac{6{,}000{,}000}{2.4}} = \sqrt{2{,}500{,}000} = 1{,}581.1 \approx 1{,}581 \text{ units}$$

**Step 3: Compute maximum inventory**

$$I_{max} = 1{,}581 \times 0.6 = 948.6 \approx 949 \text{ units}$$

**Step 4: Compute production run length**

$$t_p = \frac{1{,}581}{200} = 7.9 \text{ days}$$

**Step 5: Compute cycle length**

$$T = \frac{1{,}581}{80} = 19.76 \text{ days}$$

**Step 6: Compute number of runs per year**

$$N = \frac{20{,}000}{1{,}581} \approx 12.65 \text{ runs/year}$$

**Step 7: Compute total annual cost**

$$TC(Q^*) = \sqrt{2 \times 20{,}000 \times 150 \times 4 \times 0.6} = \sqrt{14{,}400{,}000} \approx \$3{,}794.73$$

**Comparison to standard EOQ (ignoring finite production rate)** would give:

$$Q_{EOQ}^* = \sqrt{\frac{2 \times 20{,}000 \times 150}{4}} = \sqrt{1{,}500{,}000} \approx 1{,}224.7 \text{ units}$$

This confirms $Q^*_{EPQ}$ (1,581) is larger than $Q^*_{EOQ}$ (1,225), illustrating that ignoring the finite production rate would understate the optimal batch size for internally manufactured items.

### Inventory Sawtooth Pattern Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400">
<title>EPQ Inventory Level Over Time (svg_diagram)</title>
<rect width="700" height="400" fill="#ffffff" />
<line x1="60" y1="340" x2="660" y2="340" stroke="#333" stroke-width="2" />
<line x1="60" y1="340" x2="60" y2="30" stroke="#333" stroke-width="2" />
<text x="360" y="375" font-size="14" text-anchor="middle" fill="#333">Time</text>
<text x="20" y="180" font-size="14" text-anchor="middle" fill="#333" transform="rotate(-90 20 180)">Inventory Level</text>
<polyline points="60,340 210,110 360,340 510,110 660,340" stroke="#2980b9" stroke-width="2.5" fill="none" />
<line x1="210" y1="110" x2="210" y2="340" stroke="#999" stroke-dasharray="3,3" />
<line x1="60" y1="110" x2="210" y2="110" stroke="#999" stroke-dasharray="3,3" />
<text x="30" y="115" font-size="12" fill="#c0392b">Imax</text>

<text x="120" y="360" font-size="12" fill="`#27ae60`">tp (production)</text>

<text x="270" y="360" font-size="12" fill="`#8e44ad`">td (depletion)</text>

<path d="M 60 330 L 210 330" stroke="#27ae60" stroke-width="4" />
<path d="M 210 330 L 360 330" stroke="#8e44ad" stroke-width="4" />

<text x="180" y="30" font-size="13" fill="#333">T (cycle length)</text>

<line x1="60" y1="45" x2="360" y2="45" stroke="#333" stroke-width="1" />

<line x1="60" y1="40" x2="60" y2="50" stroke="#333" />

<line x1="360" y1="40" x2="360" y2="50" stroke="#333" />

</svg>

### Extensions to EPQ

#### 1. EPQ with Planned Shortages (Backorders)

Combines the finite production rate with allowable backorders, introducing shortage cost $B$:

$$Q^* = \sqrt{\frac{2DS}{H\left(1-\dfrac{d}{p}\right)}} \times \sqrt{\frac{H\left(1-\dfrac{d}{p}\right)+B}{B}}$$

This is relevant when manufacturing capacity is tight enough that occasional planned stockouts are more economical than very large batch sizes. [Inference]

#### 2. EPQ with Imperfect Quality / Defective Items

Real production runs often yield a defect rate $\theta$. Extended models subtract defective units from usable output, effectively reducing the net production rate or requiring rework cost integration:

$$Q^* = \sqrt{\frac{2DS}{H\left(1-\dfrac{d}{p(1-\theta)}\right)}}$$

This variant is common in quality-integrated MRP/APS (Advanced Planning and Scheduling) systems that track yield rates per work center. [Unverified — formula varies by source and defect-handling assumption]

#### 3. Multi-Product EPQ with Shared Facility

When multiple items are produced on the same equipment (common in job-shop or mixed-model manufacturing), the model must account for total setup and production time constraints across all items sharing the resource, often solved via rotation cycle scheduling (Economic Lot Scheduling Problem, ELSP) rather than independent EPQ per item.

#### 4. EPQ Integrated with MRP Time-Phasing

In practice, MRP systems rarely apply pure EPQ to dependent-demand items with time-varying (lumpy) gross requirements, since EPQ assumes constant demand. Instead, EPQ-derived batch sizes are often used as:

- A **default or minimum lot size** parameter in the item master (e.g., "produce in multiples of $Q^*$")
- A **capacity planning input** for Rough-Cut Capacity Planning (RCCP) to estimate work center loading
- A **benchmark** compared against dynamic lot-sizing heuristics (Silver-Meal, Wagner-Whitin) when demand is discrete rather than continuous

### EOQ vs. EPQ Comparison

| Aspect | EOQ | EPQ |
| --- | --- | --- |
| Replenishment mode | Instantaneous (entire batch arrives at once) | Gradual (finite production rate) |
| Applicable to | Purchased items | Manufactured/produced items |
| Max inventory | $Q$ | $Q(1 - d/p)$ |
| Average inventory | $Q/2$ | $\frac{Q}{2}(1-d/p)$ |
| Optimal quantity formula | $\sqrt{2DS/H}$ | $\sqrt{2DS/[H(1-d/p)]}$ |
| Relative batch size | Smaller | Larger (for same D, S, H) |
| Key added parameter | None | Production rate $p$ |

**Key Points:**

- As $p \to \infty$ (instantaneous production), EPQ's formula converges exactly to the standard EOQ formula, confirming EOQ is a limiting special case of EPQ.
- EPQ is most relevant for setup-cost-driven manufacturing environments (e.g., injection molding, stamping, chemical batch processing) where changeover time/cost is significant relative to run length.

### Diagram: EPQ Decision and Calculation Flow

```mermaid
flowchart TD
    A[Item is internally manufactured] --> B{Is production rate p
    greater than demand rate d?}
    B -->|No, p <= d| C[EPQ model invalid -
    cannot build inventory;
    review capacity]
    B -->|Yes| D[Gather D, S, H, p, d]
    D --> E["Calculate Q* = sqrt(2DS / (H(1-d/p)))"]
    E --> F[Calculate Imax = Q*(1-d/p)]
    F --> G[Calculate production run length tp = Q*/p]
    G --> H[Calculate cycle length T = Q*/D]
    H --> I{Shared equipment
    with other items?}
    I -->|Yes| J[Apply Economic Lot
    Scheduling Problem ELSP]
    I -->|No| K[Use Q* as production
    lot size / MRP lot-size parameter]
```

### Practical Applications in ERP/MRP Systems

- **Lot-size field configuration**: Many ERP systems (SAP PP module, Oracle Manufacturing, Infor) allow EPQ-derived values to populate the "fixed lot size" or "lot size multiple" parameter on the material master for make-items using a periodic or fixed lot-sizing procedure.
- **Capacity Requirements Planning (CRP) input**: Production run length $t_p$ derived from EPQ feeds into work center capacity load calculations.
- **Setup cost/time tradeoff analysis**: EPQ provides the analytical basis for SMED (Single-Minute Exchange of Die) and setup reduction initiatives—reducing $S$ lowers optimal batch size, enabling smaller, more frequent runs and lower average inventory, which aligns with lean manufacturing objectives.
- **Interaction with Master Production Schedule (MPS)**: EPQ-based batch sizes influence how the MPS translates aggregate demand into discrete production runs, though real MPS logic typically layers in demand time-phasing beyond the constant-rate assumption.

### Limitations

- **Constant demand and production rate assumption**: Real manufacturing demand is rarely perfectly constant; seasonal or lumpy demand patterns reduce EPQ's direct applicability without modification. [Inference]
- **Ignores changeover sequencing**: Does not natively address scheduling multiple products sharing one line (addressed by ELSP extensions).
- **No capacity constraint modeling**: Assumes unlimited access to the production resource except during the production run itself—does not model queueing, competing priorities, or machine breakdowns.
- **Setup cost stability**: Assumes $S$ is fixed and volume-independent; in reality, setup costs may vary with product complexity or sequence-dependent changeovers.

### Related Topics

- Economic Order Quantity (EOQ) and its extensions
- Economic Lot Scheduling Problem (ELSP) for multi-product shared facilities
- Rough-Cut Capacity Planning (RCCP) and Capacity Requirements Planning (CRP)
- SMED and setup time reduction in lean manufacturing
- MRP lot-sizing techniques (Wagner-Whitin, Silver-Meal, Part Period Balancing)
- Master Production Schedule (MPS) development
- Work center capacity planning and finite scheduling