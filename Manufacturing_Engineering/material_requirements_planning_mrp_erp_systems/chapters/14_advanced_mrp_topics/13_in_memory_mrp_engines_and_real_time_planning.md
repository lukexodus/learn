## In-Memory MRP Engines and Real-Time Planning


### Overview

Classical MRP runs as a **batch process** (typically nightly or weekly): the system reads demand, inventory, BOMs, and routings from disk-based relational tables, explodes requirements level by level, writes planned orders back, and produces a static plan. Its central weakness is **latency**: by the time planners see the result, demand, supply, and capacity have already changed.

**In-memory MRP engines** hold the planning-relevant data model (or a large working subset of it) in RAM, usually in a **columnar** layout, so that netting, lot-sizing, and BOM explosion can be executed as massively parallel scans and aggregations instead of row-by-row database I/O. This shifts MRP from a scheduled batch job to an **on-demand, incremental, or continuous** computation, enabling **real-time planning**: planners simulate, commit, and re-plan within seconds or minutes.

**Key Points**

- In-memory MRP changes *when* and *how often* planning runs, not the underlying planning logic (gross-to-net, lot sizing, lead-time offsetting).
- Columnar storage, compression, and parallel execution are the enabling technologies.
- Real-time planning requires low-latency data ingestion (events/CDC), incremental recomputation, and a simulation/what-if layer.
- Performance figures vary widely with data volume, hardware, BOM depth, and implementation. Vendor-reported speedups should be treated as [Unverified] for any specific environment.

---

### Why Classical MRP Is Slow

Traditional MRP performance limits stem from architecture rather than algorithm:

- **Disk-bound access**: repeated reads/writes of MARC/MARD-style stock tables, BOM tables, and requirement tables.
- **Row-oriented processing**: each planning object (material-plant) processed sequentially, with per-record locking and commits.
- **Aggregation at write time**: pre-computed aggregates (e.g., stock totals, requirement indexes) maintained to avoid expensive reads, which adds write overhead and redundancy.
- **Low-level code (LLC) partitioning**: materials are grouped by BOM level, and planning proceeds level by level, which limits parallelism to within a level.

**Example (batch cost model)**

If a plant has $N$ planning-relevant materials, an average of $d$ dependent components per BOM, and $L$ BOM levels, a naive full regeneration touches on the order of

$$T_{\text{batch}} \approx \sum_{\ell=0}^{L} N_\ell \cdot (c_{\text{read}} + c_{\text{compute}} + c_{\text{write}})$$

where $N_\ell$ is the number of materials at low-level code $\ell$ and the $c$ terms are per-material costs dominated by I/O in disk-based systems. In-memory execution primarily collapses $c_{\text{read}}$ and $c_{\text{write}}$ and enables parallel evaluation of $N_\ell$.

---

### Core Technologies of In-Memory Engines

#### Columnar Storage and Compression

- Data are stored **by column** rather than by row. Planning queries typically touch few columns (material, plant, date, quantity) across many rows, so columnar scans are cache-efficient.
- **Dictionary encoding**, run-length encoding, and bit-packing reduce memory footprint, often substantially [Unverified: ratios depend on data cardinality and vendor implementation].
- Vectorized (SIMD) execution processes batches of values per CPU instruction.

#### Parallel and Distributed Execution

- Planning is partitioned by **plant, planning group, product family, or material range**.
- Within a BOM level, all materials are independent and can be netted in parallel.
- Across levels, a dependency barrier remains: level $\ell+1$ demand depends on level $\ell$ planned orders.

#### Insert-Only / Delta Storage

- Many in-memory databases use a **main store** (read-optimized, compressed) plus a **delta store** (write-optimized), merged periodically.
- This lets transactional updates (goods movements, new sales orders) coexist with analytical planning reads on the same data.

#### Elimination of Redundant Aggregates

- Because aggregation is fast on demand, systems can compute stock and requirement totals **at query time** instead of maintaining redundant aggregate tables, simplifying the data model.

#### Stored Procedures / Push-Down Computation

- Planning logic can execute **inside the database engine** (e.g., as procedures or calculation views) to avoid moving large datasets to an application server.

---

### Reference Architecture

(svg_diagram) In-Memory MRP Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>(svg_diagram) In-Memory MRP Reference Architecture</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">(svg_diagram) In-Memory MRP Reference Architecture</text>
<rect x="20" y="50" width="160" height="60" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="100" y="76" text-anchor="middle">Sales Orders /</text>
<text x="100" y="94" text-anchor="middle">Forecasts</text>
<rect x="20" y="130" width="160" height="60" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="100" y="156" text-anchor="middle">Inventory /</text>
<text x="100" y="174" text-anchor="middle">Goods Movements</text>
<rect x="20" y="210" width="160" height="60" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="100" y="236" text-anchor="middle">Purchase / Production</text>
<text x="100" y="254" text-anchor="middle">Orders</text>
<rect x="20" y="290" width="160" height="60" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="100" y="316" text-anchor="middle">Master Data</text>
<text x="100" y="334" text-anchor="middle">(BOM, Routing, Vendors)</text>
<rect x="230" y="50" width="200" height="300" rx="8" fill="#fef7e0" stroke="#f9ab00" />
<text x="330" y="74" text-anchor="middle" font-weight="bold">In-Memory Data Platform</text>
<rect x="245" y="90" width="170" height="50" rx="4" fill="#fff" stroke="#f9ab00" />
<text x="330" y="120" text-anchor="middle">Columnar Main Store</text>
<rect x="245" y="150" width="170" height="50" rx="4" fill="#fff" stroke="#f9ab00" />
<text x="330" y="180" text-anchor="middle">Delta Store (writes)</text>
<rect x="245" y="210" width="170" height="50" rx="4" fill="#fff" stroke="#f9ab00" />
<text x="330" y="240" text-anchor="middle">MRP Engine (push-down)</text>
<rect x="245" y="270" width="170" height="60" rx="4" fill="#fff" stroke="#f9ab00" />
<text x="330" y="295" text-anchor="middle">Simulation Layer</text>
<text x="330" y="313" text-anchor="middle">(versions / what-if)</text>
<rect x="480" y="50" width="250" height="70" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="605" y="80" text-anchor="middle">Planner Worklist /</text>
<text x="605" y="98" text-anchor="middle">Exception Dashboard</text>
<rect x="480" y="140" width="250" height="70" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="605" y="170" text-anchor="middle">Planned Orders /</text>
<text x="605" y="188" text-anchor="middle">Purchase Requisitions</text>
<rect x="480" y="230" width="250" height="70" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="605" y="260" text-anchor="middle">Capacity &amp; Supply</text>
<text x="605" y="278" text-anchor="middle">Network Analytics</text>
<line x1="180" y1="80" x2="230" y2="80" stroke="#555" marker-end="url(#a)" />
<line x1="180" y1="160" x2="230" y2="160" stroke="#555" marker-end="url(#a)" />
<line x1="180" y1="240" x2="230" y2="240" stroke="#555" marker-end="url(#a)" />
<line x1="180" y1="320" x2="230" y2="320" stroke="#555" marker-end="url(#a)" />
<line x1="430" y1="85" x2="480" y2="85" stroke="#555" marker-end="url(#a)" />
<line x1="430" y1="175" x2="480" y2="175" stroke="#555" marker-end="url(#a)" />
<line x1="430" y1="265" x2="480" y2="265" stroke="#555" marker-end="url(#a)" />
</svg>

---

### Planning Modes Enabled by In-Memory Execution

| Mode | Description | Typical Trigger |
| --- | --- | --- |
| **Full regeneration** | Re-plan all materials | Scheduled, low frequency |
| **Net-change planning** | Re-plan only materials with changes since last run | Frequent schedule (e.g., hourly) |
| **Net-change in planning horizon** | Net-change restricted to a near-term window | Short-cycle replanning |
| **Continuous / event-driven** | Re-plan affected materials on each relevant event | Order change, stock movement |
| **On-demand simulation** | Non-committal plan in a separate version | Planner what-if |

#### Net-Change Detection

A material becomes *planning-relevant* when any of these changes: demand, stock, receipts, BOM, routing, lot-size parameters. In an event-driven design, a **change log** or CDC (change data capture) stream marks affected material-plant keys:

$$\Delta_{\text{plan}} = \{ m \in M : \exists\, e \in E_{\text{new}},\ \text{affects}(e, m) \}$$

followed by **downward propagation** through the BOM (where-used inverse) so that dependent components of any changed parent are also flagged.

---

### The Core MRP Logic (Unchanged in Principle)

In-memory engines accelerate, but do not replace, the standard planning calculation.

#### Gross-to-Net Requirements

For material $m$ in time bucket $t$:

$$NR_{m,t} = \max\!\left(0,\ GR_{m,t} + SS_m - \left(OH_{m,t-1} + SR_{m,t} + PO_{m,t}\right)\right)$$

where:

- $GR_{m,t}$ = gross requirements (independent + dependent demand)
- $SS_m$ = safety stock
- $OH_{m,t-1}$ = projected on-hand from the previous bucket
- $SR_{m,t}$ = scheduled receipts
- $PO_{m,t}$ = planned order receipts already generated

#### Lot Sizing

Examples of standard lot-sizing rules:

- **Lot-for-lot**: $Q = NR_{m,t}$
- **Fixed order quantity**: $Q = k \cdot Q_{\text{fixed}}$, with $k = \lceil NR / Q_{\text{fixed}} \rceil$
- **Period order quantity**: cover $P$ periods of net requirements
- **EOQ**: $Q^* = \sqrt{\dfrac{2DS}{H}}$

#### Lead-Time Offsetting and BOM Explosion

A planned order receipt at time $t$ produces a planned order release at $t - LT_m$, and dependent demand for each component $c$ with quantity per $q_{m,c}$:

$$GR_{c,\,t-LT_m} \mathrel{+}= q_{m,c} \cdot Q_{m,t}$$

**Key Points**

- In-memory execution is most impactful on the **data access and aggregation** phases of these formulas.
- The **level-by-level dependency** remains a sequential constraint unless the engine uses a different traversal strategy (e.g., graph-based propagation).

---

### Data Model Considerations

#### Requirements / Supply Representation

A planning-friendly in-memory model often uses a **unified time-phased table** (or view) of supply and demand elements per material-plant:

| Column | Meaning |
| --- | --- |
| `MATERIAL`, `PLANT` | Planning object key |
| `ELEMENT_TYPE` | Forecast, sales order, dependent demand, PO, planned order, stock, etc. |
| `DATE` / `BUCKET` | Availability or requirement date |
| `QUANTITY` | Signed quantity (receipt +, requirement −) |
| `SOURCE_REF` | Originating document |
| `VERSION_ID` | Plan version (e.g., operative vs simulation) |

#### Versioning for Simulation

- Each simulation writes to a separate `VERSION_ID` (copy-on-write or delta overlay), leaving the **operative plan** untouched.
- Committing a simulation applies its planned orders to the operative version.

**Example (SQL-style netting projection)**

```sql
-- Projected available quantity per material/plant/date (window aggregation)
SELECT
    material,
    plant,
    bucket_date,
    SUM(signed_qty) OVER (
        PARTITION BY material, plant
        ORDER BY bucket_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS projected_available
FROM   supply_demand_elements
WHERE  version_id = 'OPERATIVE';
```

**Output**

| material | plant | bucket_date | projected_available |
| --- | --- | --- | --- |
| FG-100 | 1000 | 2025-03-03 | 120 |
| FG-100 | 1000 | 2025-03-04 | 40 |
| FG-100 | 1000 | 2025-03-05 | −60 |

A negative projected available quantity signals a **shortage** that triggers planned order creation.

---

### Implementation Sketch: Vectorized Netting

The following Python/NumPy sketch illustrates columnar, vectorized single-level netting for lot-for-lot planning. It is illustrative only, not a production engine.

```python
import numpy as np

def net_requirements(gross, scheduled, on_hand_0, safety_stock):
    """
    Lot-for-lot netting for a set of materials over T buckets.
    gross, scheduled: arrays of shape (M, T)
    on_hand_0, safety_stock: arrays of shape (M,)
    Returns planned_receipts (M, T) and projected_on_hand (M, T).
    """
    M, T = gross.shape
    planned = np.zeros((M, T))
    proj = np.zeros((M, T))
    oh_prev = on_hand_0.copy()

    for t in range(T):  # sequential in time, vectorized across materials
        available = oh_prev + scheduled[:, t]
        need = gross[:, t] + safety_stock - available
        planned[:, t] = np.maximum(0.0, need)
        proj[:, t] = available + planned[:, t] - gross[:, t]
        oh_prev = proj[:, t]

    return planned, proj

# Toy data: 3 materials, 4 buckets
gross     = np.array([[50, 30, 40, 20],
                      [10, 10, 10, 10],
                      [ 0, 80,  0, 60]], dtype=float)
scheduled = np.zeros_like(gross)
on_hand_0 = np.array([60., 5., 0.])
ss        = np.array([10., 0., 0.])

planned, proj = net_requirements(gross, scheduled, on_hand_0, ss)
print(planned)
```

**Output** (approximate for the toy data)



```
[[ 0.  0. 40. 20.]
 [ 5. 10. 10. 10.]
 [ 0. 80.  0. 60.]]
```

Note the vectorization axis: **across materials** at a fixed BOM level, iterating sequentially over **time buckets** because each bucket's on-hand depends on the previous one.

---

### Real-Time Planning Architecture

#### Event-Driven Replanning Flow

```mermaid
sequenceDiagram
    participant TX as Transaction Systems
    participant CDC as Change Capture / Event Bus
    participant PE as Planning Engine (In-Memory)
    participant SIM as Simulation Layer
    participant UI as Planner Cockpit

    TX->>CDC: Sales order change / goods movement
    CDC->>PE: Publish change event(s)
    PE->>PE: Identify affected material-plants (net change)
    PE->>PE: Propagate via BOM where-used
    PE->>PE: Re-net and re-lot-size affected set
    PE->>UI: Push updated exceptions / alerts
    UI->>SIM: Planner requests what-if (new version)
    SIM->>PE: Run planning against version overlay
    PE-->>UI: Compare operative vs simulated plan
    UI->>PE: Commit simulation to operative plan
```

#### Latency Budget

A useful design exercise is decomposing end-to-end latency:

$$L_{\text{total}} = L_{\text{ingest}} + L_{\text{detect}} + L_{\text{compute}} + L_{\text{persist}} + L_{\text{notify}}$$

- $L_{\text{ingest}}$: event delivery (CDC lag, message bus)
- $L_{\text{detect}}$: impact analysis (which materials are affected)
- $L_{\text{compute}}$: netting, lot sizing, BOM propagation
- $L_{\text{persist}}$: writing planned orders (delta store commit)
- $L_{\text{notify}}$: UI/worklist refresh

In-memory engines primarily reduce $L_{\text{compute}}$ and $L_{\text{persist}}$. For many deployments, $L_{\text{ingest}}$ becomes the residual bottleneck [Inference].

---

### Handling Constraints: Beyond Infinite-Capacity MRP

Classical MRP assumes **infinite capacity** and **fixed lead times**. Real-time planning platforms often add:

- **Finite-capacity checks**: load vs. available capacity per work center per bucket.
- **Dynamic lead times**: lead time derived from current queue/load rather than static master data.
- **Supply-chain-network awareness**: multi-plant sourcing, transportation lead times, allocation rules.
- **Heuristic or optimizer-based planning**: e.g., constraint-based or mixed-integer formulations for bottleneck resources.

A simple capacity load calculation for work center $w$ in bucket $t$:

$$\text{Load}_{w,t} = \sum_{o \in O_{w,t}} \left( s_o + q_o \cdot r_o \right), \qquad
\text{Util}_{w,t} = \frac{\text{Load}_{w,t}}{\text{Cap}_{w,t}}$$

where $s_o$ is setup time, $q_o$ order quantity, and $r_o$ run time per unit.

[Speculation: Fully integrating optimization-based finite scheduling within the same interactive latency envelope as net-change MRP generally requires problem decomposition or heuristics, since exact solutions to large scheduling problems are computationally hard.]

---

### Performance Engineering

#### Levers

- **Partitioning strategy**: partition by plant/material range to balance parallel threads and reduce cross-partition BOM lookups.
- **Locality of BOM data**: co-locate parent and child data where possible to reduce inter-node communication in distributed setups.
- **Batch vs. streaming**: micro-batching events (e.g., every few seconds) can reduce redundant replanning of the same material.
- **Memory sizing**: working set = planning-relevant tables + indexes + delta + simulation versions. Provision headroom for versions and peak concurrency.
- **Delta merge tuning**: schedule merges to avoid contention with planning runs.

#### Debouncing Example

If a material receives $k$ events within window $\Delta$, plan it **once** at the end of the window instead of $k$ times:

$$\text{Savings} \approx (k - 1) \cdot c_{\text{plan}}$$

per material per window, at the cost of added latency up to $\Delta$.

**Key Points**

- Reported speedups from in-memory MRP (often described in orders of magnitude for full regeneration) are workload-dependent and should be benchmarked on your own data [Unverified].
- Speed alone does not guarantee plan quality; parameter accuracy (lead times, lot sizes, BOM correctness) remains decisive.

---

### Data Quality and Governance

Real-time planning amplifies bad data faster:

- **Nervousness / system instability**: small demand changes causing large swings in planned orders. Mitigate with **planning time fences**, **firm planned orders**, and **damping thresholds**.
- **Master data errors**: incorrect BOM quantities or lead times propagate instantly.
- **Concurrency**: simultaneous planning and transactional postings require consistent snapshots (MVCC or snapshot isolation; behavior varies by database) [Unverified: specifics depend on platform].
- **Auditability**: retain plan version history and change reasons for traceability.

#### Nervousness Control Techniques

| Technique | Effect |
| --- | --- |
| Planning time fence | Freezes changes inside a near-term window |
| Firm planned orders | Prevents automatic change/deletion |
| Minimum-change thresholds | Suppresses reschedule messages below tolerance |
| Rolling frozen horizon | Automatically shifts the frozen window forward |

---

### Comparison: Batch vs. In-Memory Real-Time MRP

| Dimension | Classical Batch MRP | In-Memory / Real-Time MRP |
| --- | --- | --- |
| Data store | Disk-based, row-oriented | RAM-resident, typically columnar |
| Run cadence | Nightly / weekly | On-demand, near-continuous |
| Aggregates | Pre-maintained | Computed on demand |
| Simulation | Limited / costly | Versioned, interactive |
| Exception visibility | Next morning | Near-immediate |
| Infrastructure cost | Lower memory needs | Higher RAM and platform cost |
| Primary risk | Stale plans | Nervousness, data quality amplification |

---

### Example Scenario: Rush Order Impact Analysis

**Scenario**: A high-priority sales order for 500 units of finished good `FG-100` is entered mid-day.

1. The event is captured and `FG-100` is flagged as changed.
2. Where-used propagation flags components `SA-200`, `RM-310`, `RM-315`.
3. The engine re-nets each flagged material within a simulation version.
4. The planner cockpit shows:
   - `RM-315` shortage on day 4 (lead time 10 days) → **cannot be met by normal procurement**
   - Alternative: expedite from vendor B (cost premium), or partial delivery
5. The planner compares the simulation against the operative plan, selects expedite, and commits.

**Conclusion**

The value lies less in raw computation speed than in **closing the decision loop**: order entry, impact assessment, and corrective action occur within one working session.

---

### Common Pitfalls

- **Treating in-memory as a drop-in fix**: unclean master data and unrealistic lead times still yield poor plans.
- **Over-triggering replans**: without debouncing or thresholds, event storms cause thrashing.
- **Ignoring simulation memory cost**: many concurrent what-if versions can exhaust memory.
- **Assuming linear scaling**: BOM depth and cross-partition dependencies limit parallel speedup (an Amdahl's-law effect):

$$S(p) = \frac{1}{(1 - f) + \dfrac{f}{p}}$$

where $f$ is the parallelizable fraction and $p$ the number of parallel workers.

- **Neglecting explainability**: planners need pegging and traceability to trust automated outputs.

---

### Practical Implementation Checklist

- Define **planning scope** (plants, product families) and expected data volume.
- Identify **latency targets** (seconds vs. minutes) per use case.
- Choose **event ingestion** approach (CDC, message bus, polling).
- Design **versioning** for operative vs. simulation plans.
- Implement **net-change detection** with BOM where-used propagation.
- Add **nervousness controls** (time fences, firm orders, thresholds).
- Establish **monitoring**: planning duration, queue depth, memory usage, exception counts.
- Validate against a **baseline batch run** to confirm result equivalence before cutover.

---

**Related Topics**

- Net-change vs. regenerative planning strategies
- Time fences, firm planned orders, and planning stability
- Demand-driven MRP (DDMRP) and buffer-based planning
- Finite-capacity scheduling and advanced planning & scheduling (APS)
- Change data capture and event-driven integration for ERP
- Columnar databases and in-memory data platform internals
- Simulation versioning and what-if planning design
- Pegging, where-used analysis, and supply-demand traceability
- Multi-echelon inventory optimization
- Digital twins for supply chain planning