## Periodic Review vs Continuous Review Policies

### Overview

Periodic Review and Continuous Review are the two fundamental inventory monitoring and replenishment policy families underlying nearly all order point systems in MRP and ERP environments. The distinction centers on **when inventory status is checked and when replenishment decisions are made**: continuous review evaluates inventory position after every transaction, while periodic review evaluates it only at fixed, predetermined intervals. This choice fundamentally shapes safety stock requirements, system architecture, administrative overhead, and suitability for different item classes.

### Continuous Review Policy (Q, R System)

#### Definition

Under continuous review, inventory position is monitored perpetually—in modern ERP systems, this means every inventory transaction (receipt, issue, transfer, adjustment) immediately updates the tracked inventory position. The moment inventory position drops to or below the reorder point $R$, a replenishment order of fixed quantity $Q$ is triggered.

**Decision rule:** IF inventory position $\leq R$, THEN order quantity $Q$ (typically EOQ-derived), at any point in time.

#### Key Formulas

**Reorder point:**

$$R = d \times LT + SS$$

**Safety stock** (covers only the lead time exposure window, since review is continuous):

$$SS = z \times \sigma_d \times \sqrt{LT}$$

**Order quantity** is typically fixed at the EOQ value:

$$Q = \sqrt{\frac{2DS}{H}}$$

#### Characteristics

- Order **quantity** is fixed; order **timing** varies with actual demand fluctuations
- The vulnerable period (exposure to stockout risk) is limited strictly to the lead time $LT$
- Requires continuous inventory visibility—historically required manual perpetual record-keeping; now standard via real-time ERP/WMS transaction posting
- Generally yields **lower safety stock** for equivalent service level compared to periodic review, because the risk exposure window is shorter [Inference]
- Each item can have an independent order trigger, making joint ordering across multiple items from one supplier less naturally coordinated

### Periodic Review Policy (s, S System / Fixed Interval System)

#### Definition

Under periodic review, inventory position is checked only at fixed time intervals (e.g., every week, every month). At each review point, if inventory position is at or below the reorder point $s$, an order is placed to bring inventory position up to a target order-up-to level $S$. If a strict periodic (non-optional) variant is used, an order may be placed at every review regardless of level, sized to reach $S$.

**Decision rule:** AT each review point (every $RP$ time units), IF inventory position $\leq s$, THEN order quantity $(S - \text{inventory position})$.

#### Key Formulas

**Order-up-to level:**

$$S = d \times (LT + RP) + SS$$

**Safety stock** (must cover lead time PLUS the review period, since a stockout occurring right after a review won't be caught until the next review):

$$SS = z \times \sigma_d \times \sqrt{LT + RP}$$

**Order quantity** (variable each cycle):

$$Q_t = S - \text{Inventory Position}_t$$

#### Characteristics

- Order **timing** is fixed; order **quantity** varies based on actual consumption since the last review
- The vulnerable period extends across the review period PLUS lead time ($RP + LT$), which is why safety stock requirements are structurally higher
- Enables **coordinated/joint ordering** across multiple items from the same supplier at the same review point—useful for consolidating shipments and amortizing fixed ordering/freight costs
- Administratively simpler for environments using manual or batch/cycle counting rather than perpetual tracking
- More compatible with fixed supplier delivery schedules, fixed production cycles, or resource-constrained review processes (e.g., limited staff for physical counts)

### Side-by-Side Comparison

| Dimension | Continuous Review (Q,R) | Periodic Review (s,S) |
| --- | --- | --- |
| Review frequency | Continuous / every transaction | Fixed intervals |
| Order quantity | Fixed ($Q$, typically EOQ) | Variable (up to $S$) |
| Order timing | Variable (demand-triggered) | Fixed (calendar-triggered) |
| Safety stock exposure window | Lead time ($LT$) only | Lead time + review period ($LT + RP$) |
| Required safety stock (equal service level) | Lower | Higher |
| Administrative overhead | Requires real-time tracking system | Lower per-review effort; batchable |
| Joint replenishment coordination | Difficult (independent triggers) | Natural (shared review dates) |
| Best suited for | High-value/A-class items, real-time ERP environments | B/C-class items, supplier-coordinated ordering, manual counting environments |
| System requirement | Perpetual inventory system | Periodic count or batch update cycle |
| Responsiveness to demand spikes | Immediate trigger | Delayed until next review |

### Quantitative Illustration of Safety Stock Difference

Using the same item across both policies: daily demand $d = 50$ units, $\sigma_d = 8$ units/day, lead time $LT = 6$ days, review period $RP = 7$ days (weekly review), target service level 95% ($z = 1.65$).

**Continuous Review Safety Stock:**

$$SS_{Q,R} = 1.65 \times 8 \times \sqrt{6} = 1.65 \times 8 \times 2.449 = 32.33 \approx 32 \text{ units}$$

**Periodic Review Safety Stock:**

$$SS_{s,S} = 1.65 \times 8 \times \sqrt{6+7} = 1.65 \times 8 \times \sqrt{13} = 1.65 \times 8 \times 3.606 = 47.6 \approx 48 \text{ units}$$

**Difference:** The periodic review policy requires approximately 48% more safety stock (48 vs. 32 units) for the identical service level, purely due to the extended exposure window. This differential directly quantifies the "cost" of periodic review's administrative convenience. [Inference — general pattern; the exact percentage depends on the specific $LT$ and $RP$ values]

### Diagram: Exposure Window Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320">
<title>Vulnerable Period: Continuous vs Periodic Review (svg_diagram)</title>
<rect width="720" height="320" fill="#ffffff" />

<text x="360" y="25" font-size="14" text-anchor="middle" fill="#333" font-weight="bold">Continuous Review (Q,R)</text>

<line x1="60" y1="70" x2="660" y2="70" stroke="#333" stroke-width="2" />

<rect x="480" y="55" width="120" height="30" fill="`#e74c3c`" opacity="0.3" />

<text x="540" y="75" font-size="11" text-anchor="middle" fill="`#c0392b`">LT</text>

<line x1="480" y1="55" x2="480" y2="85" stroke="`#c0392b`" stroke-width="2" />

<text x="480" y="110" font-size="10" text-anchor="middle" fill="#333">Order triggered here (R)</text>

<text x="600" y="110" font-size="10" text-anchor="middle" fill="#333">Order arrives</text>

<text x="65" y="110" font-size="11" fill="`#27ae60`">Exposure window = LT only</text>

<text x="360" y="180" font-size="14" text-anchor="middle" fill="#333" font-weight="bold">Periodic Review (s,S)</text>

<line x1="60" y1="225" x2="660" y2="225" stroke="#333" stroke-width="2" />

<rect x="300" y="210" width="360" height="30" fill="`#e74c3c`" opacity="0.3" />

<line x1="300" y1="210" x2="300" y2="240" stroke="`#c0392b`" stroke-width="2" />

<text x="480" y="230" font-size="11" text-anchor="middle" fill="`#c0392b`">RP + LT</text>

<text x="300" y="265" font-size="10" text-anchor="middle" fill="#333">Stock drops below s</text>

<text x="300" y="278" font-size="10" text-anchor="middle" fill="#333">(unnoticed until review)</text>

<text x="600" y="265" font-size="10" text-anchor="middle" fill="#333">Order arrives</text>

<text x="65" y="300" font-size="11" fill="`#e74c3c`">Exposure window = RP + LT (longer)</text>

</svg>

### Hybrid and Variant Systems

#### Optional Replenishment System (Min-Max Hybrid)

Combines periodic review timing with a conditional trigger: at each fixed review, an order is placed only if inventory has fallen to or below $s$; otherwise, no order is placed even though a review occurred. This avoids the inefficiency of ordering tiny quantities every cycle for slow-moving items while retaining periodic review's scheduling simplicity. This is the most common default policy in ERP min-max configurations.

#### (R, s, S) System — Periodic Review with Reorder Point

A formal designation combining a review interval $R$ (time between reviews), a reorder point $s$, and an order-up-to level $S$—mathematically equivalent to the optional replenishment/min-max system described above, using different notation conventions across textbooks. [Inference — terminology varies by source]

#### Continuous Review with Periodic Reporting

Some systems technically maintain continuous inventory tracking but only generate replenishment recommendations or purchase requisitions at periodic batch-run intervals (e.g., nightly MRP runs), creating a practical hybrid: the underlying inventory position is continuously accurate, but the *decision/action* cadence is periodic. This is extremely common in ERP/MRP implementations where MRP regeneration runs nightly or weekly even though inventory transactions post in real time. [Inference]

### Selection Criteria: Which Policy to Use

| Factor | Favors Continuous Review | Favors Periodic Review |
| --- | --- | --- |
| Item value/criticality | High (A-class) | Low-moderate (B/C-class) |
| Demand variability | High (needs quick response) | Low-moderate (predictable) |
| Inventory tracking infrastructure | Real-time/perpetual system available | Manual or batch counting only |
| Supplier ordering constraints | Flexible, any-time ordering accepted | Fixed delivery schedule or truck routes |
| Need for joint/consolidated ordering | Low (single-item focus) | High (multiple items, one supplier) |
| Administrative capacity | High (can process frequent triggers) | Limited (prefers batched decision-making) |
| Holding cost sensitivity | High (minimize excess safety stock) | Lower priority relative to ordering convenience |

### Implementation in ERP/MRP Systems

#### System Architecture Implications

- **Continuous review** requires the ERP's inventory management module to support real-time or near-real-time transaction posting with automatic reorder point comparison logic firing on each relevant transaction (goods issue, goods receipt, transfer posting). This is standard in modern perpetual inventory systems (SAP MM/IM, Oracle Inventory, Dynamics 365 SCM).
- **Periodic review** is typically implemented via a scheduled batch job (e.g., MRP run, replenishment planning run) that evaluates all applicable items against their review criteria at defined intervals, generating purchase requisitions or planned orders in bulk.

#### Common ERP Configuration Fields

- Reorder procedure indicator (often labeled "VB" for reorder-point-based planning vs. time-phased/periodic in SAP-style configuration, or equivalent flags in other systems) [Unverified — terminology and field names are vendor/version specific; consult current system documentation]
- Review period / planning calendar assignment
- Maximum stock level (for order-up-to logic)
- Lot-sizing procedure interacting with the review type (fixed lot size vs. replenish-to-maximum)

#### Interaction with MRP Time-Phased Planning

For dependent-demand manufactured items, neither pure continuous nor pure periodic review in the classical sense typically applies directly—MRP's time-phased netting logic (comparing period-by-period gross requirements against scheduled receipts and on-hand balance) effectively functions as a periodic review system with a review interval equal to the MRP regeneration frequency (e.g., nightly or weekly netting runs), combined with dynamic (non-fixed) order quantities determined by the chosen lot-sizing rule.

### Diagram: Policy Selection and Operation Flow

```mermaid
flowchart TD
    A[Item requires replenishment policy] --> B{Perpetual inventory
    tracking available?}
    B -->|No| C[Use Periodic Review s,S]
    B -->|Yes| D{Item classification
    ABC/XYZ}
    D -->|A-class, high value| E{Need joint ordering
    with other items?}
    D -->|C-class, low value| F[Consider Periodic Review
    or Optional Replenishment]

    E -->|No| G[Use Continuous Review Q,R]
    E -->|Yes| H[Use Periodic Review s,S
    coordinated with supplier schedule]

    G --> I[Monitor inventory position
    continuously; trigger at R]
    F --> J[Review at fixed intervals;
    order if at/below s]
    H --> J
    C --> J
```

### Limitations and Practical Considerations

- **Continuous review system cost**: Requires investment in real-time tracking infrastructure (barcode/RFID scanning, integrated POS-to-inventory links); may not be cost-justified for very low-value items. [Inference]
- **Periodic review responsiveness lag**: A demand surge occurring immediately after a review point will not trigger replenishment until the next scheduled review, creating stockout risk that safety stock must absorb rather than the system detecting and reacting to in real time.
- **Review period selection tradeoff**: Shorter review periods reduce required safety stock (approaching continuous review behavior) but increase administrative/ordering frequency and may erode the joint-ordering economies that motivated periodic review in the first place. [Inference]
- **Hybrid system complexity**: Optional replenishment and (R,s,S) systems, while more capital-efficient than pure periodic review, require more complex logic and parameter tuning (three parameters instead of two) than either pure policy.

### Related Topics

- Reorder Point and Order Point Systems
- Safety stock calculation methods and service level determination
- Economic Order Quantity (EOQ) and its extensions
- ABC Classification and XYZ Analysis
- Min-Max inventory planning configuration
- Joint replenishment and vendor-managed inventory (VMI)
- MRP regeneration cycles and net change vs. regenerative processing
- Cycle counting programs and inventory record accuracy