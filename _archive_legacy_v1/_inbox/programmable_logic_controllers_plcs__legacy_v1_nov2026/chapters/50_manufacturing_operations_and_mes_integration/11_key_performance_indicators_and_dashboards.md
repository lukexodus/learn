## Key Performance Indicators and Dashboards


Key Performance Indicators (KPIs) turn raw PLC data (states, counts, cycle times, energy readings, quality results) into a small set of defined, comparable numbers. Dashboards present those numbers to the right audience at the right time so that operators, supervisors, and managers can act. In a PLC-centric architecture, the PLC supplies the authoritative low-level facts (machine state, good and reject counts, cycle completions, timestamps), and the Manufacturing Execution System (MES), historian, or analytics layer calculates, aggregates, stores, and visualizes the KPIs. Real-time operator-level indicators may also be calculated at the HMI or PLC when low latency or offline operation matters.

**Key Points**

- A KPI is useful only when it has a **precise definition**: formula, data sources, time basis, inclusion and exclusion rules, owner, and target. Two plants (or two shifts) calculating "OEE" differently produce incomparable numbers.
- Standardize on published definitions where possible. **ISO 22400-2** defines manufacturing operations management KPIs with formulas and time elements, and **ISA-95 (IEC 62264)** defines the information exchange model between control and MES.
- Keep the **PLC job small and deterministic**: reliable states, counters, timestamps. Do aggregation, shift and order splitting, normalization, and long-term storage in the MES or edge layer.
- Always show a KPI **with its context**: target, trend, time window, and the drill-down path to the causes (downtime reasons, reject codes).
- Distinguish **leading indicators** (predict future performance, such as micro-stop rate or SPC drift) from **lagging indicators** (report outcomes, such as monthly scrap).
- Match **dashboard design to audience and decision**: an operator at the machine needs seconds-level feedback and a clear action, while a plant manager needs daily and weekly trends.
- Protect **data quality**: clock synchronization, counter-rollover handling, UTC storage, explicit quality flags, and documented policies for planned downtime and consequential stops.

---

### Core Concepts

#### Terminology

| Term | Definition |
| --- | --- |
| **KPI** | A quantified measure tied to an objective, with a defined formula, target, and owner. |
| **Metric / measure** | A calculated or measured quantity. Not every metric is a KPI. |
| **Leading indicator** | A measure that signals likely future results (for example, rising micro-stop count). |
| **Lagging indicator** | A measure of outcomes after the fact (for example, monthly scrap rate). |
| **Target / threshold** | The goal value, plus bands that define good, warning, and bad states. |
| **Time basis** | The period over which a KPI is computed (current shift, rolling hour, order, day, month). |
| **Planned production time** | Scheduled time during which the asset is expected to produce. The denominator of availability. |
| **Ideal cycle time** | The theoretically fastest cycle time at which good product can be made. |
| **Aggregation level** | Machine, line, area, plant, enterprise. KPIs aggregate differently at each level. |
| **Andon** | A visual or audible signal indicating machine or line status and calling for attention. |
| **Takt time** | Available production time divided by customer demand. |

#### From Signal to Insight

```mermaid
flowchart TD
    A["PLC: states, counters, cycle events, alarms"] --> B["Edge / gateway: buffer, timestamp check, protocol translation"]
    B --> C["Historian / time-series store"]
    B --> D["MES: order, shift, product context"]
    C --> E["KPI engine: calculations and aggregation"]
    D --> E
    E --> F["KPI store: versioned definitions and results"]
    F --> G["Operator dashboard"]
    F --> H["Supervisor dashboard"]
    F --> I["Management dashboard"]
    F --> J["Alerts and notifications"]
    G --> K["Action: adjust, escalate, record reason"]
    J --> K
    K --> A
```

The final arrow matters: a KPI program only creates value when a dashboard leads to an action that changes the process.

---

### KPI Framework

#### Time Elements (ISO 22400-2 Style)

KPIs rest on a consistent breakdown of time. The following simplified model is common in practice. Exact terminology and category boundaries vary by standard version and plant policy, so verify against the adopted standard.

| Time Element | Meaning |
| --- | --- |
| **Calendar time** | All time in the period. |
| **Planned busy time** | Time the asset is scheduled to produce (planned production time). |
| **Actual busy time (operating time)** | Planned busy time minus unplanned and policy-counted downtime. |
| **Unit downtime** | Time lost to stops of various classes. |
| **Net operating time** | Operating time adjusted for speed loss (ideal cycle time multiplied by units produced). |
| **Fully productive time** | Net operating time adjusted for quality loss (ideal cycle time multiplied by good units). |

#### Core Equations

Overall Equipment Effectiveness (OEE) is the product of availability, performance, and quality:

$$OEE = A \times P \times Q$$



$$A = \frac{T_{operating}}{T_{planned}}, \qquad P = \frac{N_{total}\, t_{ideal}}{T_{operating}}, \qquad Q = \frac{N_{good}}{N_{total}}$$

Because $P \cdot A$ simplifies, OEE can also be computed directly from fully productive time:

$$OEE = \frac{N_{good}\, t_{ideal}}{T_{planned}}$$

This direct form is a useful cross-check on the product of three factors.

Related indicators:

$$\text{Throughput rate} = \frac{N_{total}}{T_{operating}}, \qquad \text{Scrap rate} = \frac{N_{total} - N_{good}}{N_{total}}$$



$$TEEP = OEE \times \frac{T_{planned}}{T_{calendar}}$$

TEEP (Total Effective Equipment Performance) measures utilization against all calendar time, so it reveals capacity not scheduled at all.

Reliability and maintenance indicators:

$$MTBF = \frac{T_{operating}}{N_{failures}}, \qquad MTTR = \frac{T_{repair}}{N_{failures}}, \qquad A_{inherent} = \frac{MTBF}{MTBF + MTTR}$$

Flow and delivery indicators:

$$\text{Takt time} = \frac{T_{available}}{D_{customer}}, \qquad \text{On-time delivery} = \frac{N_{orders\ on\ time}}{N_{orders\ shipped}}, \qquad \text{Schedule attainment} = \frac{N_{produced}}{N_{scheduled}}$$

Quality indicators:

$$FPY = \frac{N_{pass\ first\ time}}{N_{started}}, \qquad RTY = \prod_{i=1}^{k} FPY_i, \qquad DPMO = \frac{D}{N_{units}\cdot O}\times 10^{6}$$

Energy indicators:

$$SEC = \frac{E_{consumed}}{N_{good}}, \qquad \text{Idle energy share} = \frac{E_{idle}}{E_{total}}$$

#### KPI Catalog

| Category | KPI | Primary Data Source | Typical Audience |
| --- | --- | --- | --- |
| **Equipment effectiveness** | OEE, availability, performance, quality, TEEP | PLC states and counters, MES context | Operator, supervisor, plant |
| **Downtime** | Downtime by reason (Pareto), micro-stop count, MTBF, MTTR | PLC state intervals, reason codes | Maintenance, supervisor |
| **Throughput** | Units per hour, cycle time, schedule attainment | PLC counters and cycle events | Operator, planner |
| **Quality** | FPY, RTY, scrap rate, DPMO, Cpk | PLC and test-station results, SPC | Quality, supervisor |
| **Cost and material** | Scrap cost, material yield, changeover time | MES, ERP | Plant, finance |
| **Energy** | SEC, peak demand, idle energy share, load factor | Meters, drives, PLC state | Energy manager, plant |
| **Maintenance** | PM compliance, backlog, MTBF trend | CMMS, PLC runtime counters | Maintenance manager |
| **Delivery** | On-time delivery, order cycle time, WIP | MES, ERP | Planner, management |
| **Safety** | Incident rate, near-miss count, safety-stop count | EHS system, PLC safety events | Plant, EHS |

Safety KPIs are normally sourced from the EHS system and incident reports. PLC data (safety-stop counts, guard-door events) supports them but does not replace reporting processes.

---

### PLC-Side Implementation

The following Structured Text (IEC 61131-3) examples are vendor-neutral. Timing functions, retentive-memory declarations, enumeration syntax, and array handling differ between platforms (CODESYS, TwinCAT, Siemens, Rockwell), so adapt and verify them for the target runtime.

#### Time Accounting by Machine State

The PLC accumulates time in each **machine state** (a single mutually exclusive condition such as Producing, Idle, Faulted, or Changeover, selected by a priority-based state resolver). Accumulating in the PLC gives an operator-level OEE even when the network is down.

```iecst
FUNCTION_BLOCK FB_StateTimeAccumulator
VAR_INPUT
    uiState      : UINT;      // resolved machine state code, 0..15
    udiCycleMs   : UDINT;     // elapsed time since last call, in ms
    bResetShift  : BOOL;      // pulse at shift or order start
END_VAR
VAR_OUTPUT
    aulStateMs   : ARRAY[0..15] OF ULINT;   // accumulated ms per state
END_VAR
VAR
    i : UINT;
END_VAR

IF bResetShift THEN
    FOR i := 0 TO 15 DO aulStateMs[i] := 0; END_FOR
END_IF

IF uiState <= 15 THEN
    aulStateMs[uiState] := aulStateMs[uiState] + UDINT_TO_ULINT(udiCycleMs);
END_IF
```

Pass `udiCycleMs` from a monotonic timer difference rather than from wall-clock time, so a clock correction cannot produce negative or distorted durations. Declare accumulators retentive if values must survive a restart, and verify the retentive-memory capacity and write endurance of the controller.

#### Counters and Rate

```iecst
FUNCTION_BLOCK FB_ProductionCounters
VAR_INPUT
    bPartComplete : BOOL;     // one-scan pulse per completed part
    bPartGood     : BOOL;     // TRUE if the completed part is good
    bReset        : BOOL;
END_VAR
VAR_OUTPUT
    udiTotal      : UDINT;
    udiGood       : UDINT;
    udiReject     : UDINT;
END_VAR

IF bReset THEN
    udiTotal := 0; udiGood := 0; udiReject := 0;
END_IF

IF bPartComplete THEN
    udiTotal := udiTotal + 1;
    IF bPartGood THEN
        udiGood := udiGood + 1;
    ELSE
        udiReject := udiReject + 1;
    END_IF
END_IF
```

Count **completed parts** (a defined completion event), not sensor flicker. For high-rate lines, use a high-speed counter or time-stamped input. Keep the invariant `udiTotal = udiGood + udiReject`, and reconcile against upstream and downstream counters.

#### Operator-Level OEE Calculation

A lightweight, guarded calculation suits the HMI and gives the operator immediate feedback. The authoritative values still come from the MES.

```iecst
FUNCTION_BLOCK FB_OEE
VAR_INPUT
    lrPlannedMs   : LREAL;     // planned production time so far (ms)
    lrOperatingMs : LREAL;     // operating time so far (ms)
    udiTotal      : UDINT;
    udiGood       : UDINT;
    lrIdealCycleS : LREAL;     // ideal cycle time, seconds per unit
END_VAR
VAR_OUTPUT
    rAvailability : REAL;
    rPerformance  : REAL;
    rQuality      : REAL;
    rOEE          : REAL;
    bValid        : BOOL;
END_VAR
VAR
    lrA, lrP, lrQ : LREAL;
END_VAR

bValid := (lrPlannedMs > 0.0) AND (lrOperatingMs > 0.0) AND (udiTotal > 0) AND (lrIdealCycleS > 0.0);

IF bValid THEN
    lrA := lrOperatingMs / lrPlannedMs;
    lrP := (UDINT_TO_LREAL(udiTotal) * lrIdealCycleS) / (lrOperatingMs / 1000.0);
    lrQ := UDINT_TO_LREAL(udiGood) / UDINT_TO_LREAL(udiTotal);

    // Clamp performance for display; values above 1.0 usually indicate a wrong ideal cycle time
    IF lrP > 1.0 THEN lrP := 1.0; END_IF

    rAvailability := LREAL_TO_REAL(lrA);
    rPerformance  := LREAL_TO_REAL(lrP);
    rQuality      := LREAL_TO_REAL(lrQ);
    rOEE          := LREAL_TO_REAL(lrA * lrP * lrQ);
ELSE
    rAvailability := 0.0; rPerformance := 0.0; rQuality := 0.0; rOEE := 0.0;
END_IF
```

Guard every division. A performance value persistently above 100% is a signal to review the ideal cycle time or the counting logic. Clamping it hides the problem, so many plants display the raw value to engineers while showing the clamped value to operators, and they raise a diagnostic flag when it exceeds 1.0.

#### Cycle-Time Statistics

```iecst
FUNCTION_BLOCK FB_CycleTime
VAR_INPUT
    bCycleComplete : BOOL;      // one-scan pulse per cycle
    ulNowMs        : ULINT;     // monotonic millisecond counter
END_VAR
VAR_OUTPUT
    ulLastMs       : ULINT;
    ulMinMs        : ULINT;
    ulMaxMs        : ULINT;
    lrMeanMs       : LREAL;
    udiSamples     : UDINT;
END_VAR
VAR
    ulPrevMs  : ULINT;
    bHavePrev : BOOL;
    lrSumMs   : LREAL;
END_VAR

IF bCycleComplete THEN
    IF bHavePrev THEN
        ulLastMs := ulNowMs - ulPrevMs;
        IF (udiSamples = 0) OR (ulLastMs < ulMinMs) THEN ulMinMs := ulLastMs; END_IF
        IF ulLastMs > ulMaxMs THEN ulMaxMs := ulLastMs; END_IF
        lrSumMs    := lrSumMs + ULINT_TO_LREAL(ulLastMs);
        udiSamples := udiSamples + 1;
        lrMeanMs   := lrSumMs / UDINT_TO_LREAL(udiSamples);
    END_IF
    ulPrevMs  := ulNowMs;
    bHavePrev := TRUE;
END_IF
```

Cycle time measured between completions includes any stop that occurred between them. Exclude cycles spanning non-producing states from the statistics, or report them separately, or the mean is distorted by downtime.

#### Micro-Stop and Speed-Loss Detection

A cycle much longer than ideal, without a recorded stop, is a speed loss. A short stop below the plant's stop-reason threshold is a micro-stop. Both can be tallied with counters:

```iecst
// After each cycle: classify against thresholds (plant-defined values)
IF ulLastMs > ulIdealMs * 1.0 THEN
    ulSlowTimeMs := ulSlowTimeMs + (ulLastMs - ulIdealMs);   // accumulated speed loss
END_IF
```

The ideal-cycle margin and micro-stop thresholds are plant policy. [Inference: many sites use a tolerance band around the ideal cycle time to avoid counting normal jitter as speed loss, but there is no universal value.]

---

### KPI Calculation Architecture

| Layer | Responsibility | Examples |
| --- | --- | --- |
| **PLC** | Deterministic facts: state, counts, cycle events, timestamps | State resolver, counters, time accumulators |
| **HMI / panel** | Immediate operator-facing indicators | Current OEE, rate vs. target, Andon status |
| **Edge / historian** | Buffering, resampling, time-series storage | Tag history, interval records |
| **MES / KPI engine** | Context joins, shift and order splitting, official KPI values, drill-down | OEE per order, downtime Pareto |
| **BI / analytics** | Cross-plant comparison, advanced analysis, reporting | Enterprise dashboards, forecasting |

#### Where to Calculate

| Approach | Strengths | Weaknesses |
| --- | --- | --- |
| **In the PLC** | Low latency, works offline | Limited arithmetic and history, changing a formula needs a PLC download |
| **At the edge** | Close to the source, buffered, flexible | Another component to maintain |
| **In the MES/KPI engine** | Central governance, full context, easy to revise definitions | Depends on connectivity for real-time views |
| **Hybrid (recommended)** | PLC provides facts and a local operator view, the MES is the system of record | Two calculations must be reconciled and versioned |

When the same KPI exists in both the PLC and the MES, the MES value is the system of record, and the local value is labeled as indicative. Periodic reconciliation exposes drift between the two.

#### Aggregation Rules

KPIs do not always aggregate by simple averaging.

- **Ratios must be aggregated from their numerators and denominators**, not by averaging percentages. Plant OEE is not the mean of machine OEEs, because machines have different planned times and volumes. For example, availability over several machines is $\sum T_{operating}/\sum T_{planned}$.
- **Line OEE** is often calculated at the constraint (bottleneck) machine or from line output against ideal line rate, not by multiplying machine OEEs. The method is a policy choice and must be documented.
- **Time-based roll-ups** (shift to day to month) sum the underlying times and counts and then calculate the ratio.
- **Weighted averages** apply to cycle time (weight by units) and quality (weight by inspected units).

---

### Data Model and Delivery

#### Interval Record Payload

Delivering fixed-interval summaries (for example, every minute or every 15 minutes) reduces bandwidth and gives the MES a clean basis for aggregation and shift splitting.

```json
{
  "schemaVersion": "1.0",
  "assetId": "SITE1/PACK/LINE01/FILLER01",
  "intervalStartUtc": "2026-11-17T05:00:00Z",
  "intervalEndUtc": "2026-11-17T05:15:00Z",
  "sequence": 128733,
  "stateTimeMs": {
    "PRODUCING": 742000,
    "STARVED": 61000,
    "FAULTED": 76000,
    "PLANNED_STOP": 0,
    "OTHER": 21000
  },
  "totalCount": 2210,
  "goodCount": 2168,
  "orderId": "WO-100245",
  "idealCycleMs": 330,
  "quality": "GOOD"
}
```

Include a monotonically increasing sequence number per asset for de-duplication, UTC timestamps, and a quality flag (`GOOD`, `ESTIMATED`, `GAP`). The sum of state times should equal the interval length within the scan tolerance, and a mismatch flags lost or overlapping data.

#### Delivery Semantics

- **At-least-once delivery** from the PLC or edge, with the sender holding records until the receiver acknowledges the sequence number.
- **Idempotent receiving**: key on `(asset_id, interval_start)` so a replay does not double count.
- **Late data**: accept records that arrive after their interval and recalculate the affected KPIs, which means dashboards must tolerate retroactive changes.
- **Heartbeat**: let the system distinguish "no production" from "disconnected."

#### Example Schema

```sql
CREATE TABLE kpi_definition (
    kpi_id        VARCHAR(40)  NOT NULL,
    version       INTEGER      NOT NULL,
    name          VARCHAR(120) NOT NULL,
    formula_text  VARCHAR(500) NOT NULL,
    unit          VARCHAR(20),
    target_value  NUMERIC(12,4),
    warn_value    NUMERIC(12,4),
    owner_role    VARCHAR(60),
    valid_from    TIMESTAMP    NOT NULL,
    PRIMARY KEY (kpi_id, version)
);

CREATE TABLE asset_interval (
    asset_id       VARCHAR(64)  NOT NULL,
    interval_start TIMESTAMP    NOT NULL,   -- UTC
    interval_end   TIMESTAMP    NOT NULL,
    planned_ms     BIGINT       NOT NULL,
    operating_ms   BIGINT       NOT NULL,
    total_count    INTEGER      NOT NULL,
    good_count     INTEGER      NOT NULL,
    ideal_cycle_ms INTEGER      NOT NULL,
    order_id       VARCHAR(40),
    shift_id       VARCHAR(10),
    quality        VARCHAR(12)  NOT NULL,
    PRIMARY KEY (asset_id, interval_start)
);
```

#### Example OEE Query

OEE per shift and asset, aggregated from numerators and denominators:

```sql
SELECT asset_id,
       shift_id,
       SUM(operating_ms)::NUMERIC / NULLIF(SUM(planned_ms), 0)                        AS availability,
       SUM(total_count * ideal_cycle_ms)::NUMERIC / NULLIF(SUM(operating_ms), 0)      AS performance,
       SUM(good_count)::NUMERIC / NULLIF(SUM(total_count), 0)                         AS quality,
       SUM(good_count * ideal_cycle_ms)::NUMERIC / NULLIF(SUM(planned_ms), 0)         AS oee
FROM   asset_interval
WHERE  interval_start >= CURRENT_TIMESTAMP - INTERVAL '24 hours'
  AND  quality IN ('GOOD', 'ESTIMATED')
GROUP  BY asset_id, shift_id
ORDER  BY asset_id, shift_id;
```

The `oee` column is the direct form (fully productive time over planned time), which serves as an independent cross-check on the product of the other three columns. `performance` uses `ideal_cycle_ms` per interval, so a recipe or product change in the period means the numerator is correctly weighted per interval.

---

### Worked Example

**Scenario:** An 8-hour shift (480 min) on a filling line. A 30-minute break is excluded from planned time. The ideal cycle time is 1.0 s per unit (60 units/min). Stops: 20 min of breakdown, 15 min of changeover, 10 min starved (all counted against availability by plant policy).

| Item | Value |
| --- | --- |
| $T_{planned}$ | $480 - 30 = 450$ min |
| Downtime counted | $20 + 15 + 10 = 45$ min |
| $T_{operating}$ | $450 - 45 = 405$ min |
| Total units | 22,000 |
| Good units | 21,560 |

1. Availability: $A = 405/450 = 0.900$
2. Performance: $P = \dfrac{22000 \times 1.0\ \text{s}}{405 \times 60\ \text{s}} = \dfrac{22000}{24300} \approx 0.905$
3. Quality: $Q = 21560/22000 = 0.980$
4. OEE: $0.900 \times 0.905 \times 0.980 \approx 0.799$
5. Cross-check (direct form): $\dfrac{21560 \times 1.0}{450 \times 60} = \dfrac{21560}{27000} \approx 0.799$ ✓
6. Reliability: with 2 breakdowns totaling 20 min, $MTTR = 20/2 = 10$ min and $MTBF = 405/2 = 202.5$ min (using operating time as the numerator, per the definition above).
7. TEEP over a 24-hour calendar day, if this were the only shift: $TEEP = 0.799 \times (450/1440) \approx 0.250$, so about 25% of all calendar time was effectively productive.

**Output** (summary)

| KPI | Value |
| --- | --- |
| Availability | 90.0% |
| Performance | 90.5% |
| Quality | 98.0% |
| OEE | 79.9% |
| Scrap rate | 2.0% |
| MTTR / MTBF | 10 min / 202.5 min |
| TEEP (24 h basis) | about 25.0% |

The example shows how policy changes the number: if starved time (10 min) were excluded as consequential, $T_{operating}$ would become 415 min and availability would be about 92.2%. Record the policy alongside the KPI.

---

### Dashboard Design

#### Audience and Purpose

| Audience | Decision | Refresh | Content |
| --- | --- | --- | --- |
| **Operator (machine HMI, line display)** | What do I need to do right now? | Seconds | Current state, rate vs. target, active alarm, next required action, current-shift OEE |
| **Supervisor / team lead** | Where do I send help? Are we on plan? | Seconds to minutes | Line status board, shift progress vs. plan, top downtime reasons, open tasks |
| **Maintenance** | What is failing and where? | Minutes | Downtime Pareto, MTBF/MTTR trends, repeat failures, runtime counters |
| **Quality** | Is the process stable and capable? | Minutes to hours | SPC charts, FPY, defect Pareto, holds |
| **Plant / operations manager** | Are we meeting targets? What are the big losses? | Hourly to daily | OEE trend, loss waterfall, schedule attainment, cost |
| **Energy manager** | Where is energy wasted? | Minutes to daily | Demand, SEC, idle share, baseline deviation |
| **Executive** | How are sites performing? | Daily to monthly | Roll-up KPIs, trends, exceptions |

#### Design Principles

- **One purpose per view:** start with the decision the viewer must make, then choose the metrics. A dashboard that shows everything supports nothing.
- **Hierarchy of attention:** place the most important KPI and exceptions at the top left, and use size and position, not decoration, to signal priority.
- **Show target, trend, and status together:** a number alone has no meaning. Pair it with the target, a sparkline or time series, and a status indicator.
- **Use color sparingly and consistently:** reserve red, amber, and green for status, and do not rely on color alone because color-vision deficiencies are common. Add icons, labels, or shapes. Check contrast in the lighting conditions of the shop floor.
- **Choose the right chart:** time series for trends, bar charts for comparison, Pareto (sorted bars plus cumulative line) for loss ranking, control charts for process stability, stacked bars for time-in-state, gauges only for a single bounded value (and used sparingly because they use space poorly).
- **Make drill-down easy:** from an OEE tile to the loss categories to the reasons to the individual events.
- **Design for the physical context:** for shop-floor displays, large fonts readable at a distance, high contrast, minimal text, and few elements. Glove-friendly touch targets for HMIs.
- **Limit alarms and notifications:** every alert should be actionable. Excess alerts train people to ignore them (alarm fatigue), as ISA-18.2 alarm management practice also stresses.
- **Label time ranges and data freshness:** show "as of" time, the aggregation window, and clear stale-data or disconnected indicators.
- **Be honest with scales:** begin bar-chart axes at zero, and avoid truncated axes that exaggerate small changes. Explain smoothing and averaging.

#### Operator Dashboard Wireframe

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" font-family="sans-serif">

<title>Operator Dashboard Layout (svg_diagram)</title>

<rect width="900" height="470" fill="`#ffffff`" />

<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="`#111827`">Operator Dashboard Layout (svg_diagram)</text>

<rect x="20" y="40" width="860" height="58" rx="6" fill="`#dcfce7`" stroke="`#166534`" stroke-width="2" />

<text x="40" y="66" font-size="20" font-weight="bold" fill="`#14532d`">RUNNING</text>

<text x="40" y="88" font-size="12" fill="`#166534`">Line 01 / Filler 01 / Order WO-100245 / Product SKU-4471</text>

<text x="860" y="66" text-anchor="end" font-size="12" fill="`#166534`">Shift B / as of 13:36</text>

<rect x="20" y="112" width="200" height="130" rx="6" fill="`#f3f4f6`" stroke="`#4b5563`" />

<text x="120" y="136" text-anchor="middle" font-size="12" fill="`#374151`">OEE (shift)</text>

<text x="120" y="190" text-anchor="middle" font-size="40" font-weight="bold" fill="`#111827`">79.9%</text>

<text x="120" y="224" text-anchor="middle" font-size="11" fill="`#374151`">Target 85.0%</text>

<rect x="236" y="112" width="200" height="130" rx="6" fill="`#f3f4f6`" stroke="`#4b5563`" />

<text x="336" y="136" text-anchor="middle" font-size="12" fill="`#374151`">Rate (units/min)</text>

<text x="336" y="190" text-anchor="middle" font-size="40" font-weight="bold" fill="`#111827`">54</text>

<text x="336" y="224" text-anchor="middle" font-size="11" fill="`#374151`">Ideal 60</text>

<rect x="452" y="112" width="200" height="130" rx="6" fill="`#f3f4f6`" stroke="`#4b5563`" />

<text x="552" y="136" text-anchor="middle" font-size="12" fill="`#374151`">Good / Total</text>

<text x="552" y="184" text-anchor="middle" font-size="28" font-weight="bold" fill="`#111827`">21,560 / 22,000</text>

<text x="552" y="224" text-anchor="middle" font-size="11" fill="`#374151`">Reject 2.0%</text>

<rect x="668" y="112" width="212" height="130" rx="6" fill="`#fef9c3`" stroke="`#a16207`" />

<text x="774" y="136" text-anchor="middle" font-size="12" fill="`#713f12`">Order progress</text>

<rect x="688" y="160" width="172" height="18" fill="`#ffffff`" stroke="`#a16207`" />

<rect x="688" y="160" width="115" height="18" fill="`#facc15`" />

<text x="774" y="204" text-anchor="middle" font-size="14" fill="`#713f12`">67% of 32,800</text>

<text x="774" y="226" text-anchor="middle" font-size="11" fill="`#713f12`">ETA 16:20</text>

<rect x="20" y="258" width="560" height="190" rx="6" fill="`#f9fafb`" stroke="`#4b5563`" />

<text x="300" y="280" text-anchor="middle" font-size="12" fill="`#374151`">Time in state, last 8 hours (stacked timeline)</text>

<rect x="40" y="300" width="300" height="34" fill="`#86efac`" />

<rect x="340" y="300" width="40" height="34" fill="`#fca5a5`" />

<rect x="380" y="300" width="110" height="34" fill="`#86efac`" />

<rect x="490" y="300" width="30" height="34" fill="`#fde047`" />

<rect x="520" y="300" width="40" height="34" fill="`#86efac`" />

<text x="40" y="360" font-size="11" fill="`#374151`">Green: producing</text>

<text x="180" y="360" font-size="11" fill="`#374151`">Red: faulted</text>

<text x="290" y="360" font-size="11" fill="`#374151`">Yellow: starved</text>

<text x="40" y="392" font-size="12" fill="`#374151`">Top losses this shift</text>

<text x="40" y="412" font-size="11" fill="`#374151`">1. Infeed jam 12 min</text>

<text x="40" y="428" font-size="11" fill="`#374151`">2. Changeover 25 min</text>

<text x="300" y="412" font-size="11" fill="`#374151`">3. Upstream starved 8 min</text>

<rect x="596" y="258" width="284" height="190" rx="6" fill="`#fee2e2`" stroke="`#b91c1c`" />

<text x="738" y="280" text-anchor="middle" font-size="12" font-weight="bold" fill="`#7f1d1d`">Action needed</text>

<text x="612" y="312" font-size="12" fill="`#7f1d1d`">Sample check due: 13:45</text>

<text x="612" y="338" font-size="12" fill="`#7f1d1d`">Select reason for last stop</text>

<text x="612" y="364" font-size="12" fill="`#7f1d1d`">Label roll low: ~20 min</text>

</svg>

The "Action needed" panel is the key element: it converts data into the next operator task.

#### Visualization Choices

| Question | Suitable Visualization |
| --- | --- |
| How is the KPI trending? | Line chart with target line and control band |
| Where did the time go? | Stacked bar or timeline of machine states |
| What are the biggest losses? | Pareto chart (sorted bars plus cumulative percentage) |
| How do assets compare? | Sorted horizontal bars (same scale) |
| Is the process stable? | Control chart with run-rule markers |
| How are losses distributed from calendar time to good time? | Waterfall or cascade chart |
| How does a KPI vary by hour and day? | Heat map |
| What is the current status of many assets? | Status grid or tile matrix with clear labels |

#### Reason and Loss Hierarchies

Pareto analysis ranks losses by impact (for example, minutes lost), and it works best when the underlying reason codes are a controlled list. A cumulative-percentage line shows how many reasons account for most of the loss. Analyzing by **frequency** and by **duration** separately is informative, because frequent short stops (a reliability or minor-stop problem) differ in remedy from rare long stops.

---

### Dashboard Implementation Options

| Option | Typical Use | Notes |
| --- | --- | --- |
| **HMI / panel screens** | Operator view at the machine | Close to the data, works offline, limited history |
| **SCADA displays** | Line and area overview | Real-time, alarm integration |
| **MES built-in dashboards** | Operations and supervisor views | Context-rich, official KPI values |
| **BI platforms** | Management and cross-site analysis | Flexible, depends on data modeling |
| **Open dashboarding on time-series data** | Engineering views | Flexible, needs governance |
| **Andon boards and tower lights** | Immediate floor signals | Standardized colors and meanings |
| **Mobile and web views** | Supervisors and maintenance on the move | Requires secure remote access design |

Tool selection depends on the existing architecture, licensing, security policy, and skills. The principles above hold across tools.

#### Andon Signals

A common light-stack convention maps colors to meanings. Conventions vary by site and standard (IEC 60204-1 gives color guidance for indicator lights and machine signaling), so define and train a consistent site standard.

| Color | Typical Meaning |
| --- | --- |
| Green | Running normally |
| Yellow / amber | Attention needed, or warning, or starved/blocked |
| Red | Stopped or fault |
| Blue | Operator action or material request |
| White | Specific process status as defined by the site |

---

### Alerts, Thresholds, and Targets

#### Setting Targets

- Base targets on **demonstrated performance** and **business needs**, not on arbitrary round numbers.
- A world-class OEE benchmark is sometimes quoted at 85%. Treat such figures as a reference at most, since the achievable value depends on the process, product mix, and policies about what counts as planned time. [Inference: comparing OEE across different plants or industries without matching definitions is unreliable.]
- Provide **bands**: target, warning, and critical thresholds. Apply deadbands to avoid status flicker.
- Review and re-baseline targets after process or equipment changes, and keep target versions with a valid-from date.

#### Alert Design

| Alert Type | Logic | Typical Recipient |
| --- | --- | --- |
| **Threshold** | KPI beyond a limit for a set time | Supervisor |
| **Trend** | Sustained slope or drift (for example, CUSUM or run rules) | Engineering, quality |
| **Missing data** | No data for a timeout | Controls, IT |
| **Stuck state** | Same state beyond an expected duration | Supervisor, maintenance |
| **Plan deviation** | Behind schedule beyond tolerance | Planner, supervisor |
| **Escalation** | Unacknowledged alert after a time | Next level of management |

Each alert should state **what is wrong, where, since when, and what to do**, and its acknowledgment and resolution should be recorded. Alert rules need an owner and periodic review to prune noisy rules.

---

### Data Quality and Governance

- **Metric dictionary:** keep a single versioned definition for each KPI (formula, inclusions, exclusions, time basis, source tags, owner, target). Publish it where dashboards can link to it.
- **Policy documentation:** whether changeover, cleaning, starved, and blocked time count against availability, and how micro-stops and speed loss are measured, must be written down and applied uniformly.
- **Time synchronization:** synchronize PLCs, edge devices, and servers (NTP or PTP) so events and counts align. Store UTC and convert for display, to avoid daylight-saving errors.
- **Counter handling:** manage rollover, resets, and plausibility (a delta beyond physical possibility is flagged, not summed).
- **Quality flags:** carry `GOOD`, `ESTIMATED`, and `GAP` flags through to the dashboard, and visibly mark estimated or incomplete periods.
- **Reconciliation checks:** compare the sum of state times with elapsed time, the sum of good and reject counts with total counts, and machine counts with line counts. Failed checks should surface as data-quality alerts.
- **Late data and recalculation:** document how backfilled data updates published KPIs, and show when a number has been revised.
- **Change control:** changing a KPI formula or target changes history. Version the definition and record when the change applies, and avoid silent restatement.
- **Access control and audit:** restrict who can edit definitions, targets, and manual data corrections, and keep an audit trail of changes.
- **Cybersecurity:** treat dashboards, gateways, and APIs as part of the industrial network. Use segmentation, authenticated and encrypted protocols (OPC UA security, MQTT over TLS), and follow IEC 62443 practices. Remote and mobile access need particular care.

---

### Design Best Practices

- Start from decisions and users, then define KPIs, then data requirements, then dashboards, rather than the reverse.
- Keep the PLC responsible for facts and local operator feedback, and the MES for official KPIs.
- Aggregate ratios from numerators and denominators, never by averaging percentages.
- Always pair a KPI with its target, trend, window, and drill-down path.
- Make unknown or unassigned time visible rather than hiding it in "running."
- Prefer a few well-understood KPIs per audience over many weakly understood ones.
- Protect against gaming. A KPI used as a target can be manipulated (for example, inflating counts or excluding stops), so pair KPIs that balance each other (output with quality, speed with downtime) and audit the inputs.
- Version KPI definitions, targets, and reason codes so historical reports are reproducible.
- Test dashboards with real users at the shop floor under real conditions (lighting, distance, gloves).
- Review KPIs and dashboards periodically and retire views nobody uses.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Averaging percentages across assets | Wrong plant or line KPI | Aggregate numerators and denominators |
| Undefined or inconsistent OEE policy | Incomparable numbers, disputes | Written, versioned metric dictionary |
| Performance above 100% ignored or silently clamped | Hidden counting or ideal-cycle errors | Diagnostic flag, review ideal cycle time |
| Counting sensor edges instead of completed parts | Inflated production | Define a completion event, reconcile counters |
| Downtime defaulting to "running" when unknown | Overstated availability | Explicit unassigned state |
| Local-time storage | Daylight-saving gaps and duplicates | Store UTC |
| Cycle-time statistics including stops | Distorted mean cycle time | Exclude non-producing cycles or report separately |
| Dashboards without context (no target or trend) | Numbers nobody can act on | Pair every KPI with target, trend, and drill-down |
| Too many KPIs or too much on screen | Overload, nothing acted on | One purpose per view, prioritize |
| Color-only status | Inaccessible to color-blind users | Add icons and labels |
| Alert floods | Alarm fatigue | Deadbands, delays, owners, review |
| Silent formula changes | Unexplained history breaks | Versioned definitions and change log |
| Late data silently altering published numbers | Loss of trust | Mark revisions, document recalculation policy |
| Stale data displayed as current | Wrong decisions | "As of" timestamp and disconnected indicator |
| Single KPI used as a target without balance | Gaming and side effects | Balanced KPI sets and input audits |

### Testing and Validation

1. **Formula verification:** reproduce each KPI by hand or spreadsheet from raw data for a sample period and compare with the dashboard.
2. **Boundary tests:** zero production, zero planned time, and no good units, and confirm that divisions are guarded and displays are sensible.
3. **Reconciliation:** confirm that state times sum to elapsed time and good plus reject equals total.
4. **Shift boundary test:** run through a shift change and confirm interval splitting and that no time or count is lost or double counted.
5. **Outage test:** disconnect the network, generate data, restore, and confirm backfill, no duplicates, and quality flags on estimated periods.
6. **Clock test:** apply a time correction and confirm no negative durations or misaligned intervals.
7. **Counter test:** simulate rollover and reset and confirm plausibility handling.
8. **Aggregation test:** compare a multi-asset roll-up against a direct calculation from combined numerators and denominators.
9. **Threshold and alert test:** drive values across warning and critical bands, and confirm deadband behavior, notifications, and acknowledgment.
10. **Usability test:** observe operators using the display in real conditions and verify they can state the machine status and next action within seconds.
11. **Performance test:** check dashboard refresh time and query load with realistic data volume.

A useful invariant for time accounting:

$$\sum_{s} T_s = T_{elapsed}$$

where $T_s$ is the accumulated time in state $s$. A mismatch indicates gaps (lost events) or overlaps (resolver or logging defects).

### Behavior Variability

Behavior varies by platform and vendor, including timer and clock functions, retentive-memory capacity and endurance, floating-point handling, HMI and SCADA features, historian and MES capabilities, and OPC UA or MQTT stack features. KPI definitions and benchmarks also differ by company, industry, and standard version. Validate each pattern on the target hardware, software, and plant policies before production use.

**Conclusion**

Effective KPIs and dashboards depend on a clear chain: reliable **PLC facts** (states, counts, timestamps), a governed **metric dictionary** with versioned formulas and documented policies, correct **aggregation** from numerators and denominators in the MES, and **audience-specific dashboards** that show each KPI with its target, trend, and a path to causes and actions. Keep real-time deterministic logic near the machine and official calculations in the MES, make unknown or estimated data visible, and verify every number against an independent calculation before people make decisions with it.

**Related Topics**

- OEE calculation, loss buckets, and the Six Big Losses
- ISO 22400-2 KPI definitions and ISA-95 (IEC 62264) information models
- Downtime and event classification feeding availability and Pareto analysis
- Quality data collection, SPC, and capability indices
- Energy monitoring and specific energy consumption dashboards
- Line balancing, takt time, and bottleneck (constraint) analysis
- Andon systems and escalation workflows
- Shift handover reporting and digital logbooks
- Maintenance KPIs, CMMS integration, and reliability-centered maintenance
- Alarm management and notification design (ISA-18.2)
- Time-series databases and historian design
- Business intelligence data modeling for manufacturing
- HMI design principles and high-performance HMI guidelines (ISA-101)
- Predictive analytics and anomaly detection on KPI streams
- Cybersecurity for dashboards and remote access (IEC 62443)