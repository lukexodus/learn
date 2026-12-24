## Overall Equipment Effectiveness

### Definition and Purpose

Overall Equipment Effectiveness (OEE) is a standardized metric used to measure how effectively a manufacturing operation utilizes its equipment, material, time, and manpower relative to its full productive potential. Within Shop Floor Control and Production Activity Control, OEE serves as the primary diagnostic tool for identifying and quantifying productivity losses at the individual machine, work center, or production line level.

OEE decomposes equipment performance into three multiplicative factors: **Availability**, **Performance**, and **Quality**. A perfect OEE score of 100% indicates a machine is producing only good parts, as fast as possible, with no stop time.

### The Core Formula

$$OEE = Availability \times Performance \times Quality$$

Each component is itself a ratio, meaning OEE is fundamentally a measure of "fully productive time" against "planned production time."

$$OEE = \frac{Good\ Count \times Ideal\ Cycle\ Time}{Planned\ Production\ Time}$$

This simplified formula is mathematically equivalent to the three-factor multiplication and is often preferred in automated data collection systems because it requires fewer manually tracked categories.

### The Six Big Losses

OEE was developed to expose the "Six Big Losses" that erode manufacturing productivity. Each loss maps to one of the three OEE factors:

**Availability Losses**

1. Equipment Failure (breakdowns)
2. Setup and Adjustment (changeovers, warm-up)

**Performance Losses**

3. Idling and Minor Stops (jams, misfeeds, sensor blocks)

4. Reduced Speed (running below designed cycle time)

**Quality Losses**

5. Process Defects (scrap produced during stable running)

6. Reduced Yield (startup/warmup scrap, e.g., first-piece rejects)

### Component 1: Availability

Availability measures the ratio of actual Run Time to Planned Production Time. It accounts for all events that stop planned production long enough to be tracked (typically down-time events above a threshold, e.g., >1–5 minutes, depending on plant policy).

$$Availability = \frac{Run\ Time}{Planned\ Production\ Time}$$

Where:

- **Planned Production Time** = Total shift time − Planned stops (breaks, scheduled maintenance, no scheduled production)
- **Run Time** = Planned Production Time − Stop Time (unplanned downtime: breakdowns, changeovers, material shortages)

**Example**

A work center is scheduled for an 8-hour (480-minute) shift, with 30 minutes of planned breaks. During the shift, a machine breakdown consumes 45 minutes and a changeover consumes 20 minutes.

- Planned Production Time = 480 − 30 = 450 minutes
- Stop Time = 45 + 20 = 65 minutes
- Run Time = 450 − 65 = 385 minutes
- Availability = 385 / 450 = 0.8556 → **85.56%**

### Component 2: Performance

Performance measures the ratio of actual output rate to the theoretical maximum rate, capturing speed losses and minor stoppages too small or numerous to log individually as downtime.

$$Performance = \frac{Ideal\ Cycle\ Time \times Total\ Count}{Run\ Time}$$

Alternatively expressed as:

$$Performance = \frac{Actual\ Production\ Rate}{Ideal\ Production\ Rate}$$

Performance is capped conceptually at 100%; values above this typically indicate an incorrectly specified Ideal Cycle Time (the theoretical fastest time to produce one part under optimal conditions, usually sourced from equipment specifications or the ERP's routing/work center master data).

**Example**

Ideal Cycle Time = 1 minute/unit. During 385 minutes of Run Time, the machine produced 320 units (both good and defective).

- Ideal Run Rate = 385 units (if running at ideal speed for 385 minutes)
- Performance = (1 × 320) / 385 = 0.8312 → **83.12%**

### Component 3: Quality

Quality measures the ratio of Good Count to Total Count, capturing all parts that do not meet quality standards on the first pass (excluding rework, per the OEE standard, unless rework capacity is explicitly modeled separately).

$$Quality = \frac{Good\ Count}{Total\ Count}$$

**Example**

Of the 320 total units produced, 20 were scrapped.

- Good Count = 320 − 20 = 300
- Quality = 300 / 320 = 0.9375 → **93.75%**

### Calculating Composite OEE

Using the three components derived above:

$$OEE = 0.8556 \times 0.8312 \times 0.9375 = 0.6667 \rightarrow 66.67\%$$

This means only 66.67% of the originally planned production time resulted in good parts produced at ideal speed — the remaining 33.33% represents recoverable loss distributed across availability, performance, and quality.

### OEE Benchmarks

| OEE Score | Interpretation |
| --- | --- |
| 100% | Perfect production (theoretical ideal) |
| 85%+ | World-class for discrete manufacturing |
| 60–85% | Typical/average, with clear improvement opportunity |
| 40–60% | Fairly low; indicates significant, likely fixable losses |
| <40% | Poor; often points to fundamental process, data, or maintenance issues |

**Key Points**

- Benchmarks vary substantially by industry; process industries (chemicals, continuous casting) often target different baselines than discrete assembly.
- A single low OEE score does not diagnose the root cause — the individual A/P/Q factors must be examined separately to target corrective action (e.g., low Availability → maintenance focus; low Performance → line balancing or minor-stop investigation; low Quality → SPC/process control focus).

### OEE Variants

- **TEEP (Total Effective Equipment Performance):** Uses total calendar time (24/7/365) instead of Planned Production Time as the denominator, exposing the impact of scheduling decisions (e.g., running only one shift) in addition to the Six Big Losses.

$$TEEP = OEE \times Utilization$$

where $Utilization = \frac{Planned\ Production\ Time}{Total\ Calendar\ Time}$

- **OOE (Overall Operations Effectiveness):** Similar to OEE but excludes availability losses caused by scheduled downtime unrelated to equipment (e.g., no orders), isolating equipment-attributable loss.
- **PEE / OEE for Batch Processes:** Adapted formulas exist for batch and continuous process industries where "cycle time" and "count" are replaced with throughput rates and batch yields.

### Integration with ERP and MRP Systems

OEE is not typically calculated within core MRP logic (which deals with material planning, lead times, and order quantities), but it is a critical feedback input to several MRP/ERP-adjacent functions:

1. **Capacity Requirements Planning (CRP):** Realistic available capacity for a work center should reflect historical Availability and Performance rather than nameplate/theoretical capacity. Using nameplate capacity without an OEE-derived efficiency factor systematically overstates true capacity, causing MRP to generate infeasible schedules.
2. **Routing and Work Center Master Data:** Ideal Cycle Time entries in the routing are the anchor for Performance calculations; inaccurate cycle time data invalidates OEE reporting.
3. **Finite Scheduling / APS (Advanced Planning and Scheduling):** APS modules often consume real-time or rolling-average OEE data to dynamically adjust available capacity per work center.
4. **MES (Manufacturing Execution Systems):** OEE is almost always calculated in the MES layer (via machine data collection, PLC integration, or manual downtime logging) and passed upward to the ERP/MRP layer as an efficiency or utilization factor, rather than calculated by the ERP itself.
5. **Preventive Maintenance (PM) Modules:** Availability loss data feeds PM scheduling logic, closing the loop between shop floor downtime events and maintenance work order generation.

### Data Collection Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" font-family="Arial, sans-serif">
<text x="400" y="25" text-anchor="middle" font-size="16" font-weight="bold">OEE Data Flow Architecture (svg_diagram)</text>
<rect x="30" y="60" width="160" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="110" y="85" text-anchor="middle" font-size="12" font-weight="bold">Machine / PLC</text>
<text x="110" y="102" text-anchor="middle" font-size="10">Sensors, Counters</text>
<rect x="30" y="160" width="160" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="110" y="185" text-anchor="middle" font-size="12" font-weight="bold">Operator Input</text>
<text x="110" y="202" text-anchor="middle" font-size="10">Downtime Reason Codes</text>
<rect x="270" y="110" width="180" height="70" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="360" y="138" text-anchor="middle" font-size="12" font-weight="bold">MES / Data Collection</text>
<text x="360" y="156" text-anchor="middle" font-size="10">Aggregates Run/Stop Time,</text>
<text x="360" y="170" text-anchor="middle" font-size="10">Counts, Reason Codes</text>
<rect x="540" y="60" width="200" height="70" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="640" y="88" text-anchor="middle" font-size="12" font-weight="bold">OEE Calculation Engine</text>
<text x="640" y="106" text-anchor="middle" font-size="10">A x P x Q</text>
<text x="640" y="120" text-anchor="middle" font-size="10">Per Machine / Line / Shift</text>
<rect x="540" y="180" width="200" height="70" rx="6" fill="#fde2e2" stroke="#991b1b" />
<text x="640" y="205" text-anchor="middle" font-size="12" font-weight="bold">ERP / MRP Layer</text>
<text x="640" y="223" text-anchor="middle" font-size="10">CRP Capacity Adjustment,</text>
<text x="640" y="237" text-anchor="middle" font-size="10">PM Scheduling, APS Feed</text>
<rect x="300" y="300" width="200" height="60" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="400" y="325" text-anchor="middle" font-size="12" font-weight="bold">Dashboards / Andon</text>
<text x="400" y="342" text-anchor="middle" font-size="10">Real-Time Shop Floor Display</text>
<line x1="190" y1="90" x2="270" y2="130" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="190" y1="190" x2="270" y2="155" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="450" y1="130" x2="540" y2="100" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="640" y1="130" x2="640" y2="180" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="450" y1="150" x2="400" y2="300" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
</svg>

### Process Flow: OEE Calculation Cycle

```mermaid
flowchart TD
    A[Start of Shift] --> B[Record Planned Production Time]
    B --> C{Downtime Event?}
    C -->|Yes| D[Log Stop Reason and Duration]
    C -->|No| E[Continue Running]
    D --> F[Accumulate Stop Time]
    E --> G[Accumulate Total Count]
    F --> G
    G --> H{Shift End?}
    H -->|No| C
    H -->|Yes| I[Calculate Run Time = Planned - Stop Time]
    I --> J[Calculate Availability]
    J --> K[Calculate Performance = Ideal Cycle Time x Count / Run Time]
    K --> L[Calculate Quality = Good Count / Total Count]
    L --> M[OEE = Availability x Performance x Quality]
    M --> N[Feed to ERP/CRP and Dashboards]
```

### Common Implementation Pitfalls

- **Incorrect Ideal Cycle Time:** If sourced from outdated routing data rather than validated machine capability, Performance figures become meaningless. [Inference] Many OEE programs fail in their first year specifically due to disputed or stale cycle-time standards rather than genuine equipment issues.
- **Micro-stoppage Underreporting:** Minor stops under the logging threshold (e.g., <2 minutes) are often invisible to manual tracking, artificially inflating Availability while masking true Performance loss — automated PLC-based tracking is generally required to capture this accurately.
- **Inconsistent Planned Production Time definitions:** Comparing OEE across lines or plants is invalid unless all sites use the same definition of planned stops (e.g., whether changeover time is "planned" or "unplanned").
- **Gaming the Metric:** Operators may inflate Ideal Cycle Time assumptions or reclassify quality defects as "rework" to artificially raise scores; governance and audit of reason-code taxonomies is necessary.

### Related Topics

- Total Productive Maintenance (TPM) and the Eight Pillars
- Capacity Requirements Planning (CRP)
- Finite vs. Infinite Capacity Scheduling
- Manufacturing Execution Systems (MES) Architecture
- Downtime Reason Code Taxonomy Design
- Statistical Process Control (SPC) and Quality Loss Analysis
- Single-Minute Exchange of Die (SMED) for Setup Loss Reduction
- Advanced Planning and Scheduling (APS) Systems