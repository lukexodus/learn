## Overall Equipment Effectiveness


### Introduction

**Overall Equipment Effectiveness (OEE)** measures how much of the time that equipment is scheduled to produce is actually spent making good product at the ideal rate. It comes from Total Productive Maintenance (TPM) and expresses losses in three categories: **availability** (stops), **performance** (slow running and minor stops), and **quality** (defective output). The result is a single ratio between 0 and 1, usually quoted as a percentage:

$$OEE = A \times P \times Q$$

A Programmable Logic Controller (PLC) is the most reliable source of the raw signals that OEE needs. It knows the machine state, counts every unit and reject, measures speed, and timestamps events with deterministic timing. The MES (Manufacturing Execution System) or MOM (Manufacturing Operations Management) layer typically adds the production schedule, product master data (ideal cycle times), reason codes, calendars, and rollups across machines, lines, and sites.

**Key Points**

- OEE is a diagnostic ratio of fully productive time to planned production time. It is not a measure of profit or delivery performance.
- Every OEE number depends on three definitions: what counts as planned production time, what the ideal cycle time is, and what counts as a good unit. Results are comparable only when these definitions match.
- Availability, performance, and quality are mathematically linked. Losses can be expressed in the same unit (minutes of lost productive time), which makes them directly comparable.
- The PLC should provide raw, trustworthy signals (state, free-running counters, timestamps). Final OEE calculation, rollup, and recalculation belong in the MES, because definitions and calendars change.
- Never average OEE percentages across machines or shifts. Aggregate the underlying times and counts, then divide.
- OEE improves through loss analysis (Pareto of reasons), not by chasing the percentage itself.

---

### Time Model and Loss Structure

OEE reasons about a nested set of time quantities. Each step removes one class of loss.

| Time quantity | Symbol | Definition |
| --- | --- | --- |
| Calendar time | $T_{cal}$ | All time in the period (for example 1,440 min per day) |
| Scheduled time | $T_{sch}$ | Time the equipment is scheduled to be staffed or available |
| Planned production time | $T_{PPT}$ | Scheduled time minus planned stops (breaks, planned maintenance) |
| Operating time | $T_{op}$ | Planned production time minus availability losses (stops) |
| Net operating time | $T_{net}$ | Time needed to make the total count at the ideal rate: $t_{ic} \cdot N_{total}$ |
| Fully productive time | $T_{fpt}$ | Time needed to make the good count at the ideal rate: $t_{ic} \cdot N_{good}$ |

Here $t_{ic}$ is the ideal cycle time (time per unit), $N_{total}$ is the total count, and $N_{good}$ is the first-pass good count.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 350" width="780" height="350" role="img" font-family="Arial, Helvetica, sans-serif">
<title>OEE Loss Waterfall for One Shift (svg_diagram)</title>
<rect x="0" y="0" width="780" height="350" fill="#ffffff" stroke="#999999" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#111111">OEE Loss Waterfall for One Shift (svg_diagram)</text>
<text x="20" y="48" font-size="11" fill="#333333">Scale: 450 min of planned production time spans 600 px. Each bar removes one class of loss.</text>
<rect x="150" y="62" width="600" height="40" fill="#dbe9ff" stroke="#444444" />
<text x="160" y="87" font-size="12" fill="#111111">Planned production time 450.0 min</text>
<rect x="150" y="122" width="532" height="40" fill="#cfeedd" stroke="#444444" />
<rect x="682" y="122" width="68" height="40" fill="#f8c9c9" stroke="#444444" />
<text x="160" y="147" font-size="12" fill="#111111">Operating time 399.0 min (A = 88.7%)</text>
<rect x="150" y="182" width="488.89" height="40" fill="#cfeedd" stroke="#444444" />
<rect x="638.89" y="182" width="43.11" height="40" fill="#ffe0a3" stroke="#444444" />
<rect x="682" y="182" width="68" height="40" fill="#f8c9c9" stroke="#444444" />
<text x="160" y="207" font-size="12" fill="#111111">Net operating time 366.7 min (P = 91.9%)</text>
<rect x="150" y="242" width="474.22" height="40" fill="#cfeedd" stroke="#444444" />
<rect x="624.22" y="242" width="14.67" height="40" fill="#e3d0f5" stroke="#444444" />
<rect x="638.89" y="242" width="43.11" height="40" fill="#ffe0a3" stroke="#444444" />
<rect x="682" y="242" width="68" height="40" fill="#f8c9c9" stroke="#444444" />
<text x="160" y="267" font-size="12" fill="#111111">Fully productive 355.7 min (Q = 97.0%, OEE = 79.0%)</text>
<rect x="150" y="310" width="16" height="12" fill="#cfeedd" stroke="#444444" />
<text x="172" y="321" font-size="11" fill="#111111">Productive</text>
<rect x="260" y="310" width="16" height="12" fill="#f8c9c9" stroke="#444444" />
<text x="282" y="321" font-size="11" fill="#111111">Availability loss 51.0 min</text>
<rect x="450" y="310" width="16" height="12" fill="#ffe0a3" stroke="#444444" />
<text x="472" y="321" font-size="11" fill="#111111">Performance loss 32.3 min</text>
<rect x="640" y="310" width="16" height="12" fill="#e3d0f5" stroke="#444444" />
<text x="662" y="321" font-size="11" fill="#111111">Quality loss 11.0 min</text>
</svg>

**Key Points**

- The three loss classes add up exactly: $T_{PPT} - T_{fpt} = L_A + L_P + L_Q$, so losses can be ranked in minutes.
- Planned stops sit outside the OEE denominator. They show up only in broader metrics such as TEEP.
- Minutes of loss, not percentages, are the natural unit for prioritizing improvement work.

---

### Core Formulas

$$A = \frac{T_{op}}{T_{PPT}}, \qquad P = \frac{t_{ic} \cdot N_{total}}{T_{op}}, \qquad Q = \frac{N_{good}}{N_{total}}$$

The product telescopes, which gives the most useful form of OEE:

$$OEE = A \times P \times Q = \frac{t_{ic} \cdot N_{good}}{T_{PPT}} = \frac{T_{fpt}}{T_{PPT}}$$

Performance is equivalent to the ratio of actual to ideal rate while running:

$$P = \frac{\bar{R}_{actual}}{R_{ideal}}, \qquad R_{ideal} = \frac{1}{t_{ic}}, \qquad \bar{R}_{actual} = \frac{N_{total}}{T_{op}}$$

Loss minutes for each class:

$$L_A = T_{PPT} - T_{op}, \qquad L_P = T_{op} - t_{ic} \cdot N_{total}, \qquad L_Q = t_{ic} \cdot (N_{total} - N_{good})$$

#### Worked Example

One shift runs 480 min with a 30 min planned break, so $T_{PPT} = 450$ min. The ideal cycle time is 2 s per unit ($R_{ideal} = 30$ units/min). Stops of 5 min or longer count as availability loss, and shorter stops count as performance loss (minor stops). The recorded stops were:

| Stop | Duration (min) | Classification |
| --- | --- | --- |
| Infeed jam | 3.0 | Minor stop |
| Film splice | 2.0 | Minor stop |
| Motor fault | 25.0 | Availability loss |
| Changeover | 20.0 | Availability loss |
| Starved upstream | 6.0 | Availability loss |
| Infeed jam | 4.0 | Minor stop |

Total count is 11,000 units and 330 were rejected, so $N_{good} = 10{,}670$.

- Availability loss: $25 + 20 + 6 = 51$ min, so $T_{op} = 450 - 51 = 399$ min and $A = 399/450 \approx 0.8867$
- Net operating time: $11000 \times 2\text{ s} = 22000\text{ s} = 366.67$ min, so $P = 366.67/399 \approx 0.9189$
- Quality: $Q = 10670/11000 = 0.9700$
- Fully productive time: $10670 \times 2\text{ s} = 355.67$ min

$$OEE = 0.8867 \times 0.9189 \times 0.9700 \approx 0.7904$$

```python
from collections import defaultdict

PPT_MIN = 450.0
ICT_S = 2.0
TOTAL, GOOD = 11000, 10670
MINOR_STOP_MIN = 5.0

stops = [
    ("Infeed jam", 3.0), ("Film splice", 2.0), ("Motor fault", 25.0),
    ("Changeover", 20.0), ("Starved upstream", 6.0), ("Infeed jam", 4.0),
]

downtime = sum(d for _, d in stops if d >= MINOR_STOP_MIN)
minor    = sum(d for _, d in stops if d <  MINOR_STOP_MIN)
run      = PPT_MIN - downtime
ideal    = TOTAL * ICT_S / 60.0
fpt      = GOOD * ICT_S / 60.0

A, P, Q = run / PPT_MIN, ideal / run, GOOD / TOTAL
oee = A * P * Q
print(f"A={A:.4f} P={P:.4f} Q={Q:.4f} OEE={oee:.4f}")
print(f"Check FPT/PPT = {fpt / PPT_MIN:.4f}")
print(f"Losses (min): downtime={downtime:.1f}, minor={minor:.1f}, "
      f"speed={run - ideal - minor:.1f}, quality={ideal - fpt:.1f}")

by_reason = defaultdict(float)
for reason, d in stops:
    by_reason[reason] += d
total_stop = sum(by_reason.values())
cum = 0.0
for reason, d in sorted(by_reason.items(), key=lambda kv: -kv[1]):
    cum += d
    print(f"{reason:<18}{d:>6.1f} min  {d/total_stop:>6.1%}  cum {cum/total_stop:>6.1%}")
```

**Output**

```plaintext
A=0.8867 P=0.9189 Q=0.9700 OEE=0.7904
Check FPT/PPT = 0.7904
Losses (min): downtime=51.0, minor=9.0, speed=23.3, quality=11.0
Motor fault         25.0 min   41.7%  cum  41.7%
Changeover          20.0 min   33.3%  cum  75.0%
Infeed jam           7.0 min   11.7%  cum  86.7%
Starved upstream     6.0 min   10.0%  cum  96.7%
Film splice          2.0 min    3.3%  cum 100.0%
```

The performance loss of 32.3 min splits into 9.0 min of minor stops and 23.3 min of reduced-speed running. Total productive-time loss is $51.0 + 32.3 + 11.0 = 94.3$ min, which equals $450 - 355.7$. The Pareto shows that two reasons (motor fault and changeover) account for 75% of all stop time.

#### Continuous Process Variant

For continuous processes, counts are replaced by totalized quantity (mass or volume), and the ideal cycle time by an ideal rate.

**Example**

A line has an ideal rate of 1,200 kg/h and 7.5 h of planned production time. It stopped for 0.5 h, and produced 8,100 kg total, of which 7,830 kg was good.

- $A = 7.0/7.5 = 0.9333$
- Ideal time for total output: $8100/1200 = 6.75$ h, so $P = 6.75/7.0 = 0.9643$
- $Q = 7830/8100 = 0.9667$
- $OEE = 0.9333 \times 0.9643 \times 0.9667 = 0.870$, which matches $(7830/1200)/7.5 = 6.525/7.5 = 0.870$

---

### The Six Big Losses

TPM groups equipment losses into six categories that map onto the three OEE factors.

| Loss | OEE factor | Typical causes | Typical PLC data source |
| --- | --- | --- | --- |
| Equipment failure | Availability | Breakdowns, component failure, sensor faults | Fault state, alarm codes |
| Setup and adjustment | Availability | Changeover, tooling change, warm-up, adjustment | Changeover state, recipe change events |
| Idling and minor stops | Performance | Jams, blocked sensors, short starvation, manual clears | Short stop events, stop counters |
| Reduced speed | Performance | Worn parts, operator-limited speed, material problems | Rate versus ideal, speed setpoint versus maximum |
| Process defects | Quality | Scrap and rework during steady running | Reject counters, inspection results |
| Reduced yield (startup rejects) | Quality | Rejects during warm-up and after changeover | Reject count while in starting states |

Many sites also track **starved** and **blocked** time (waiting for upstream material or downstream space) as separate loss reasons, because the equipment is healthy but not producing.

---

### Variants and Related Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| OEE | $T_{fpt}/T_{PPT}$ | Efficiency of the equipment while it is scheduled to run |
| TEEP (Total Effective Equipment Performance) | $OEE \times U$, with $U = T_{PPT}/T_{cal}$ | Utilization of the asset against all calendar time |
| OOE (Overall Operations Effectiveness) | Same factors, but planned stops are counted as losses within scheduled time | Plant operating-schedule view |
| Line OEE | Good end-of-line output at the line's ideal rate over planned production time | Line-level performance |
| First-pass yield | Good first-time units divided by units started | Quality component of OEE |
| MTBF / MTTR | Mean time between failures and mean time to repair | Diagnosing availability loss |

Definitions of OOE, OPE, OAE, and similar names are not uniform across organizations, so the denominator and loss classification must be written down for each.

**Example**

Using the worked example with a 1,440 min calendar day:

- Utilization: $U = 450/1440 = 0.3125$
- $TEEP = 0.7904 \times 0.3125 \approx 0.247$

The equipment produced at 79.0% OEE during planned production, but only 24.7% of the full calendar day was converted into fully productive time. This distinction matters when deciding between improving efficiency and adding shifts.

#### Standards Context

| Source | Relevance |
| --- | --- |
| ISA-95 (IEC 62264) Part 3 | Activity models for manufacturing operations management, including performance analysis and data collection |
| ISO 22400-2 | Key performance indicators for manufacturing operations management, including an OEE index built from availability, effectiveness, and quality ratio |
| SEMI E10 and E79 | Equipment state definitions and OEE definition for semiconductor equipment |
| ISA-TR88.00.02 (PackML) | State model whose states map naturally onto OEE loss categories |

Formulation details differ between standards and editions (for example in how effectiveness is defined), so verify the edition in use when a contractual or audit definition is required.

---

### Ideal Cycle Time Selection

The ideal cycle time is the single most influential choice in OEE. A faster (smaller) ideal cycle time lowers performance and OEE. A slower one raises them.

| Source of ideal cycle time | Characteristics |
| --- | --- |
| Nameplate or design speed | Strict, stable, often unattainable in practice |
| Demonstrated best rate (for example best sustained hour) | Realistic, but drifts as the machine improves |
| Engineering or routing standard | Aligned with costing and scheduling, may be outdated |
| Customer takt | Business-driven, not a property of the equipment |

**Example**

The same shift (399 min operating time, 11,000 units, 10,670 good, 450 min planned production time) evaluated with three ideal cycle times:

| $t_{ic}$ (s) | $T_{net}$ (min) | $P$ | $OEE = t_{ic} N_{good}/T_{PPT}$ |
| --- | --- | --- | --- |
| 1.8 | 330.0 | 82.7% | 71.1% |
| 2.0 | 366.7 | 91.9% | 79.0% |
| 2.2 | 403.3 | 101.1% | 86.9% |

**Output**

Nothing changed on the machine, yet OEE ranges from 71.1% to 86.9%. A performance value above 100% (the 2.2 s row) signals that the ideal cycle time is too slow, not that the machine is exceptional.

**Key Points**

- Fix the ideal cycle time per product in master data, under change control, and store the version used for each calculation interval.
- Do not cap performance at 100% silently. Flag values above 100% as a data or master-data issue.
- When several products run in one interval, accumulate ideal time per unit: $T_{net} = \sum_i t_{ic,i} \cdot N_i$.
- For multi-up or multi-lane machines, define the ideal cycle time per output unit (cycle time divided by units per cycle).

---

### Aggregation and Rollup

Averaging OEE percentages gives the wrong answer when machines or shifts have different planned production times.

**Example**

| Equipment | $T_{PPT}$ (min) | $T_{fpt}$ (min) | OEE |
| --- | --- | --- | --- |
| Machine A | 450 | 355.7 | 79.0% |
| Machine B | 150 | 75.0 | 50.0% |

- Simple average: $(79.0 + 50.0)/2 = 64.5\%$
- Time-weighted: $(355.7 + 75.0)/(450 + 150) = 430.7/600 \approx 71.8\%$

The correct rollup sums fully productive time and planned production time, then divides. The same rule applies to shift-to-day and day-to-week rollups.

#### Line OEE

For a serial line with buffers between machines, line OEE is generally computed from good end-of-line output, the ideal rate of the line's pacing (bottleneck) machine, and the line's planned production time. Multiplying individual machine OEEs does not reproduce line performance when buffers decouple the machines. [Inference: the exact definition varies between organizations and should be fixed per line in writing.]

---

### Capacity and Planning Use

OEE converts ideal capacity into expected output:

$$N_{good,expected} = \frac{T_{PPT}}{t_{ic}} \times OEE$$

The OEE needed to meet a demand $N_{demand}$ in the available time is:

$$OEE_{req} = \frac{N_{demand} \cdot t_{ic}}{T_{PPT}}$$

**Example**

Demand is 12,000 good units in a 450 min shift, with $t_{ic} = 2$ s.

- Required productive time: $12000 \times 2 = 24000$ s $= 400$ min
- $OEE_{req} = 400/450 \approx 88.9\%$
- Current OEE is 79.0%, so the shift yields 10,670 good units, a gap of 1,330 units
- Planned time needed at current OEE: $400/0.7904 \approx 506$ min, about 56 min of overtime

The value of one OEE point on this line is $0.01 \times 450 \text{ min} \times 30 \text{ units/min} = 135$ good units per shift.

Scheduling systems should use realistic OEE (by product and line) to estimate order durations, instead of ideal rates, so schedules are not systematically optimistic.

---

### Machine State Model and Loss Classification

Automatic OEE requires every moment of scheduled time to be classified into exactly one category. The decision logic below captures the common rule set.

```mermaid
flowchart TD
    A[Time interval] --> B{Inside scheduled window}
    B -- No --> C[Not scheduled - excluded from OEE and counted in TEEP]
    B -- Yes --> D{Planned stop such as break or scheduled maintenance}
    D -- Yes --> E[Planned stop - excluded from planned production time]
    D -- No --> F[Planned production time]
    F --> G{Machine producing}
    G -- No --> H{Stop duration at or above threshold}
    H -- Yes --> I[Availability loss - breakdown changeover starved or blocked]
    H -- No --> J[Performance loss - minor stop]
    G -- Yes --> K{Running at ideal rate}
    K -- No --> L[Performance loss - reduced speed]
    K -- Yes --> M{Unit good on first pass}
    L --> M
    M -- No --> N[Quality loss - scrap rework or startup reject]
    M -- Yes --> O[Fully productive time]
```

#### Mapping Machine States to Categories

The PackML state model (ISA-TR88.00.02) is a common machine state framework for packaging and other discrete machines. The following mapping is a typical starting point. Each site must decide and document its own.

| Machine state | Typical OEE classification |
| --- | --- |
| Execute | Producing (operating time) |
| Starting, Resetting | Startup or restart; availability loss when above the stop threshold, with rejects during startup counted as quality loss |
| Suspended | Starved or blocked by upstream or downstream equipment |
| Held | Operator or external hold; classified by reason code |
| Stopping, Stopped, Aborting, Aborted | Fault or stop; classified by reason code |
| Idle | Not producing; availability loss if inside planned production time (for example no order or no material) |
| Completing, Complete | End of order; usually changeover or order-end time |

#### Decisions That Must Be Made Explicitly

| Decision | Typical options |
| --- | --- |
| Minor-stop threshold | Fixed time (for example a few minutes), or none |
| Changeover | Availability loss, or planned stop |
| Starved and blocked | Availability loss, or excluded when caused by other equipment |
| Startup rejects | Quality loss, or separate yield loss |
| Rework | Counted as bad on first pass (usual) or as good after rework |
| Idle with no order | Availability loss, or outside scheduled time |
| Planned maintenance | Planned stop, excluded from planned production time |

[Inference: a threshold in the range of a few minutes is common for separating minor stops from availability stops, but the right value depends on the process and should be set by the site.]

---

### Reason Codes and Downtime Analysis

#### Reason Code Structure

A hierarchy keeps data consistent and analyzable.

| Category | Examples of causes |
| --- | --- |
| Equipment | Mechanical failure, electrical failure, controls fault, sensor fault, wear |
| Process | Changeover, adjustment, cleaning, warm-up, calibration |
| Material | Starved (no material), poor material quality, wrong material |
| Upstream or downstream | Waiting for upstream machine, blocked by downstream |
| Planned | Break, scheduled maintenance, meeting, training |
| External | Utilities loss, no operator, no order |
| Unknown | Not yet classified (a metric to drive toward zero) |

**Key Points**

- Capture the stop automatically from the PLC (state, alarm code, first-out fault), and add the operator-entered reason for causes the machine cannot know.
- Keep the code list short enough to be chosen quickly. Long lists produce "other".
- Track the share of **unclassified** downtime as a data-quality KPI.
- Record the stop start and end times, not only the duration, so that overlapping and nested stops can be resolved.

#### Mean Time Metrics

Availability relates to how often the equipment stops and how long stops last:

$$A = \frac{MTBS}{MTBS + MSD}$$

where $MTBS$ is the mean operating time between stops and $MSD$ is the mean stop duration. For failures only, these become MTBF and MTTR.

**Example**

In the worked example, three stops counted as availability losses occurred. $MTBS = 399/3 = 133$ min and $MSD = 51/3 = 17$ min, so $A = 133/(133 + 17) = 0.8867$, matching the direct calculation.

This view separates two improvement levers: reducing stop frequency (raising $MTBS$) and reducing stop duration (lowering $MSD$).

#### Speed Loss Analysis

Reduced speed is often invisible to operators. Useful analyses include:

- A histogram of actual rate (units per minute) while in the producing state.
- Comparison of speed setpoint against machine maximum and ideal rate.
- Rate by product, crew, and material lot, to isolate causes.

---

### Data Acquisition Architecture

```mermaid
flowchart LR
    M[Machine and sensors] --> P[PLC - states, counters, alarms, speed]
    P --> E[Edge gateway or SCADA and historian]
    E --> S[MES OEE engine - calendar, thresholds, reason codes]
    S --> D[Dashboards and andon displays]
    S --> R[ERP - performance and confirmation data]
    O[Operator HMI - reason code entry] --> P
    O --> S
    C[Master data - ideal cycle times, schedule] --> S
```

#### Data Elements Required

| Data | Source | Notes |
| --- | --- | --- |
| Machine state and alarm codes | PLC | Mapped to categories in the MES |
| Free-running total counter | PLC | Counted where units are produced |
| Free-running reject counter | PLC | Counted at every reject point |
| Product and order identifier | MES to PLC | Needed to select the ideal cycle time |
| Ideal cycle time | MES master data | Versioned per product |
| Schedule and calendar | MES | Planned production time and planned stops |
| Reason code | PLC and operator | Per stop |
| Timestamps | Synchronized clock | UTC |

#### Where to Calculate

| Approach | Advantages | Disadvantages |
| --- | --- | --- |
| Calculate in the PLC | Immediate local display, works offline | Definitions hard-coded, hard to recalculate historically, PLC needs calendar and product data |
| Calculate in the MES from raw events | Single definition, recalculable, calendar-aware | Needs reliable buffered data from the PLC |
| Both | Local display plus governed official number | Two numbers may differ; document which is authoritative |

A common design makes the PLC the source of raw, monotonic data (and a live HMI estimate), and the MES the owner of the official OEE.

---

### PLC Implementation

The PLC-side accumulator below keeps time and counts in a form that the MES can use directly. It classifies short stops retroactively as minor stops, handles multiple products through per-unit ideal time, and flags implausible counter or time jumps. Data types, conversion function names, and arithmetic behavior vary between PLC platforms, so verify against your controller's documentation.

**Example**

```iecst
FUNCTION_BLOCK FB_OeeAccumulator
VAR_INPUT
    NowMs        : ULINT;    // synchronized time base, milliseconds
    Scheduled    : BOOL;     // TRUE inside the scheduled production window
    StateCat     : USINT;    // 1=producing, 2=fault, 3=changeover, 4=starved/blocked,
                             // 5=planned stop, 0=other
    TotalCount   : UDINT;    // free-running total units (good + reject)
    RejectCount  : UDINT;    // free-running rejected units
    IdealCycleMs : LREAL;    // ideal cycle time of the running product (ms per unit)
    MinorStopMs  : ULINT;    // stops shorter than this are performance loss
    Reset        : BOOL;     // start a new accumulation period
END_VAR
VAR_OUTPUT
    PlannedMs    : ULINT;
    DowntimeMs   : ULINT;    // stops at or above the threshold
    MinorMs      : ULINT;    // stops below the threshold
    TotalUnits   : UDINT;
    RejectUnits  : UDINT;
    OutsideUnits : UDINT;    // units counted outside planned production time
    IdealTimeMs  : LREAL;    // sum of ideal cycle time x all units
    GoodIdealMs  : LREAL;    // sum of ideal cycle time x good units
    Availability : LREAL;
    Performance  : LREAL;
    Quality      : LREAL;
    Oee          : LREAL;
    DataFault    : BOOL;     // implausible time or counter jump (delta discarded)
END_VAR
VAR
    Initialized  : BOOL;
    LastMs       : ULINT;
    LastTotal    : UDINT;
    LastReject   : UDINT;
    PendingStop  : ULINT;    // current stop not yet classified as availability loss
    InStopClass  : BOOL;     // current stop has reached the threshold
    dt           : ULINT;
    dTotal       : UDINT;
    dReject      : UDINT;
    inWindow     : BOOL;
END_VAR

IF Reset OR NOT Initialized THEN
    PlannedMs := 0;  DowntimeMs := 0;  MinorMs := 0;
    TotalUnits := 0; RejectUnits := 0; OutsideUnits := 0;
    IdealTimeMs := 0.0;  GoodIdealMs := 0.0;
    PendingStop := 0;  InStopClass := FALSE;  DataFault := FALSE;
    LastMs := NowMs;  LastTotal := TotalCount;  LastReject := RejectCount;
    Initialized := TRUE;
ELSE
    dt      := NowMs - LastMs;           // unsigned difference
    dTotal  := TotalCount  - LastTotal;  // unsigned difference, wrap-safe
    dReject := RejectCount - LastReject;
    LastMs := NowMs;  LastTotal := TotalCount;  LastReject := RejectCount;

    inWindow := Scheduled AND (StateCat <> 5);

    // ---- time accounting ----
    IF dt > 60000 THEN
        DataFault := TRUE;               // time jump: discard this interval
    ELSIF inWindow THEN
        PlannedMs := PlannedMs + dt;
        IF StateCat = 1 THEN
            IF (PendingStop > 0) AND NOT InStopClass THEN
                MinorMs := MinorMs + PendingStop;   // short stop ended: performance loss
            END_IF;
            PendingStop := 0;  InStopClass := FALSE;
        ELSIF InStopClass THEN
            DowntimeMs := DowntimeMs + dt;
        ELSE
            PendingStop := PendingStop + dt;
            IF PendingStop >= MinorStopMs THEN
                DowntimeMs  := DowntimeMs + PendingStop;   // reclassify the whole stop
                PendingStop := 0;
                InStopClass := TRUE;
            END_IF;
        END_IF;
    ELSE
        IF (PendingStop > 0) AND NOT InStopClass THEN
            MinorMs := MinorMs + PendingStop;
        END_IF;
        PendingStop := 0;  InStopClass := FALSE;
    END_IF;

    // ---- count accounting ----
    IF dTotal > 100000 THEN
        DataFault := TRUE;               // counter reset or jump: discard this delta
    ELSIF inWindow THEN
        TotalUnits  := TotalUnits  + dTotal;
        RejectUnits := RejectUnits + dReject;
        IdealTimeMs := IdealTimeMs + UDINT_TO_LREAL(dTotal) * IdealCycleMs;
        GoodIdealMs := GoodIdealMs
                       + (UDINT_TO_LREAL(dTotal) - UDINT_TO_LREAL(dReject)) * IdealCycleMs;
    ELSE
        OutsideUnits := OutsideUnits + dTotal;   // diagnostic: production outside the window
    END_IF;
END_IF;

// ---- ratios ----
IF PlannedMs > 0 THEN
    Availability := ULINT_TO_LREAL(PlannedMs - DowntimeMs) / ULINT_TO_LREAL(PlannedMs);
    Oee          := GoodIdealMs / ULINT_TO_LREAL(PlannedMs);
END_IF;
IF PlannedMs > DowntimeMs THEN
    Performance := IdealTimeMs / ULINT_TO_LREAL(PlannedMs - DowntimeMs);
END_IF;
IF IdealTimeMs > 0.0 THEN
    Quality := GoodIdealMs / IdealTimeMs;
END_IF;
```

**Key Points**

- Time is accumulated from a synchronized millisecond time base, so results do not depend on scan time jitter.
- A stop is held as pending until it reaches the threshold. If the machine resumes first, the stop is booked as a minor stop (performance loss). If it reaches the threshold, the entire stop is reclassified as availability loss.
- Rejects detected downstream of the count point are subtracted when they occur, using the ideal cycle time active at that moment. The cumulative good-ideal-time value stays consistent even when rejects lag behind totals.
- `OutsideUnits` makes production outside planned time visible instead of silently inflating performance.
- For the MES, instantiate a second copy that is never reset, and compute interval values from snapshot differences. The resettable instance serves the HMI for the current shift.
- Production code adds retentive storage of the accumulators, behavior at power-up, first-out fault capture, and a store-and-forward event buffer with sequence numbers for state changes. [Inference: exact retentive-memory behavior depends on the controller configuration.]

---

### Counting and Quality Measurement

| Topic | Practice |
| --- | --- |
| Count point | Count total units where production is physically complete for that machine (for example at the machine output or infeed). Document the point. |
| Reject points | Count rejects at every reject gate, bin, and manual scrap station |
| Good count | $N_{good} = N_{total} - N_{reject}$, cross-checked against a downstream or end-of-line count |
| Rework | Typically counted as bad on first pass. Reworked units re-enter without being counted as new production |
| Startup and changeover rejects | Tag them by state so they can be analyzed separately |
| Free-running counters | Use monotonic counters and compute interval deltas upstream instead of resetting at shift change |
| Sensor reliability | Counting by a photo-eye can double-count or miss units at speed. Validate against a reference count |
| Mass and volume | For continuous processes, totalize flow or weight and define good quantity by quality-check results |

Count integrity matters more than precision elsewhere in the calculation. A 1% counting error shifts $P$ or $Q$ by about 1%, which is similar in size to many improvement gains.

---

### Time, Calendars, and Shifts

- Store timestamps in UTC and convert to the plant time zone only for shift and day attribution.
- Daylight-saving transitions produce 23 h or 25 h days. Shift boundaries and daily totals must use the plant calendar, not a fixed 24 h assumption.
- Synchronize controllers and servers (for example via NTP or PTP) and monitor clock skew.
- Maintain the production calendar (shifts, holidays, planned maintenance, overtime) in one governed place, normally the MES, and send the active window to the PLC as a simple flag.
- Intervals that cross shift boundaries should be split at the boundary so each shift's OEE is self-consistent.
- Late-arriving data (a reason code entered after the shift) should update the original interval and trigger recalculation.

---

### Data Model and Messages

An illustrative relational model:

```sql
CREATE TABLE machine_state_event (
    equipment_id   VARCHAR(24)  NOT NULL,
    event_seq      BIGINT       NOT NULL,
    event_utc      TIMESTAMP    NOT NULL,
    state_code     SMALLINT     NOT NULL,
    category       VARCHAR(12)  NOT NULL,  -- PRODUCING, FAULT, CHANGEOVER, STARVED, BLOCKED, PLANNED_STOP, OFF
    reason_code    VARCHAR(12),
    order_id       VARCHAR(20),
    PRIMARY KEY (equipment_id, event_seq)
);

CREATE TABLE oee_interval (
    equipment_id        VARCHAR(24) NOT NULL,
    interval_start_utc  TIMESTAMP   NOT NULL,
    interval_end_utc    TIMESTAMP   NOT NULL,
    planned_ms          BIGINT      NOT NULL,
    downtime_ms         BIGINT      NOT NULL,
    minor_stop_ms       BIGINT      NOT NULL,
    total_count         BIGINT      NOT NULL,
    reject_count        BIGINT      NOT NULL,
    ideal_time_ms       BIGINT      NOT NULL,   -- sum of ideal cycle time x all units
    good_ideal_time_ms  BIGINT      NOT NULL,   -- sum of ideal cycle time x good units
    PRIMARY KEY (equipment_id, interval_start_utc)
);
```

**Example**

A correct time-weighted rollup by equipment and day (the day boundary below uses UTC for simplicity; production queries should convert to the plant time zone first):

```sql
SELECT equipment_id,
       CAST(interval_start_utc AS DATE)                          AS day_utc,
       1.0 * (SUM(planned_ms) - SUM(downtime_ms))
           / NULLIF(SUM(planned_ms), 0)                          AS availability,
       1.0 * SUM(ideal_time_ms)
           / NULLIF(SUM(planned_ms) - SUM(downtime_ms), 0)       AS performance,
       1.0 * SUM(good_ideal_time_ms)
           / NULLIF(SUM(ideal_time_ms), 0)                       AS quality,
       1.0 * SUM(good_ideal_time_ms)
           / NULLIF(SUM(planned_ms), 0)                          AS oee
FROM oee_interval
GROUP BY equipment_id, CAST(interval_start_utc AS DATE)
ORDER BY equipment_id, day_utc;
```

An illustrative interval report from an edge or PLC interface layer to the MES (field names are examples, not a standard):

```json
{
  "messageId": "e1a0c3f2-5d6b-4c1e-8a77-3b2f9d0c4a10",
  "type": "OeeIntervalReport",
  "schemaVersion": "1.0",
  "equipmentId": "FILLER-LINE-01",
  "intervalStartUtc": "2026-11-17T06:00:00Z",
  "intervalEndUtc": "2026-11-17T14:00:00Z",
  "plannedMs": 27000000,
  "downtimeMs": 3060000,
  "minorStopMs": 540000,
  "totalCount": 11000,
  "rejectCount": 330,
  "idealTimeMs": 22000000,
  "goodIdealMs": 21340000,
  "reasonSummary": [
    { "reason": "MOTOR_FAULT",  "ms": 1500000 },
    { "reason": "CHANGEOVER",   "ms": 1200000 },
    { "reason": "INFEED_JAM",   "ms": 420000 },
    { "reason": "STARVED",      "ms": 360000 },
    { "reason": "FILM_SPLICE",  "ms": 120000 }
  ]
}
```

In ISA-95 terms (IEC 62264), these quantities are reported as production performance information: equipment actuals (times by state), material actuals (produced and rejected quantities), and associated events. B2MML (an XML implementation of ISA-95 maintained by MESA International) can carry them, though element names and required fields vary by schema version and vendor profile.

---

### Dashboards and Real-Time Display

| Display | Content | Audience |
| --- | --- | --- |
| Line andon | Current state, current rate versus ideal, count versus target, stop timer | Operators, supervisors |
| Shift view | A, P, Q, OEE so far, top stop reasons, unclassified time | Supervisors |
| Daily and weekly rollup | Time-weighted OEE by line, loss Pareto, trend | Production management |
| Loss Pareto | Minutes lost by reason | Continuous improvement teams |
| Rate trend | Actual rate versus ideal while running | Process engineers |

**Display guidelines**

- Show loss minutes next to the percentage so people can see where time goes.
- Use rolling windows (for example last hour) for operator feedback, and shift totals for review. A cumulative shift OEE reacts slowly to events that are happening now.
- Always display the definition version (ideal cycle time version, threshold) alongside the number on reports.
- Avoid ranking operators by OEE. It is an equipment and system measure, and ranking encourages data manipulation.

---

### Improvement Methods Mapped to Losses

| Loss | Typical improvement approaches |
| --- | --- |
| Breakdowns | Autonomous maintenance, condition monitoring and predictive maintenance, spare parts strategy, root cause analysis on the top faults |
| Changeover | SMED (single-minute exchange of die), standard work, tooling presets, recipe automation, scheduling by product family |
| Minor stops | Sensor and guide adjustment, jam-point redesign, automatic clearing, root cause review of short-stop counts |
| Starved and blocked | Buffer sizing, line balancing, upstream reliability, material staging |
| Reduced speed | Restore to ideal condition, operator guidance, parameter standardization, wear component schedules |
| Process defects | SPC (statistical process control), poka-yoke, parameter windows, first-article checks |
| Startup rejects | Warm-up procedures, startup parameter tuning, faster stabilization |

Rank the work by minutes of loss and by cost per minute at the constraint. Time lost on a bottleneck machine costs throughput. The same minutes lost on a non-bottleneck machine mostly consume buffer.

---

### Limitations and Misuse

| Issue | Description |
| --- | --- |
| Gaming the denominator | Reclassifying losses as planned stops raises OEE without changing output |
| Gaming the ideal cycle time | Slowing the ideal rate raises performance |
| Overproduction | Running unneeded product to keep OEE high creates inventory instead of value |
| Local optimization | Maximizing OEE on a non-bottleneck machine does not improve plant throughput |
| Mixed definitions | Comparing sites or lines with different definitions is misleading |
| Narrow scope | OEE ignores delivery, cost, safety, labor, and quality escapes that are not detected at the machine |
| Sensitivity to schedule | Low demand can reduce OEE (starved time) through no fault of the machine |

Use OEE together with delivery performance, cost, safety, and customer quality measures. A high OEE with poor on-time delivery usually points to producing the wrong things.

---

### Validation and Testing

| Test | Method | Expected result |
| --- | --- | --- |
| Known-scenario replay | Feed a recorded event and count sequence with hand-calculated results | PLC and MES values match the reference to rounding |
| Threshold edge | Create stops of exactly the threshold and just below it | Classified per the documented rule |
| Stop spanning a break | Start a stop before a planned break | Classified by the documented rule, with no double counting |
| Counter reset | Simulate a counter reset or controller restart | Fault flagged, delta discarded, no negative or inflated count |
| Clock jump | Offset the controller clock | Time fault flagged, interval excluded or corrected |
| Product change mid-interval | Change product with different ideal cycle times | Net operating time uses per-unit ideal time |
| Late rejects | Count rejects after totals | Quality adjusts correctly and cumulative values stay consistent |
| No production | Run a full interval with zero count | No divide-by-zero, defined output |
| Communication loss | Disconnect the MES during a shift | Events buffered and delivered without loss or duplicates |
| DST transition | Run across a clock change in a test environment | Shift and daily totals remain correct |
| Cross-check | Compare OEE with an independent manual measurement | Differences explained |

Write the expected values from the specification, not from the code under test, and retest after every change to definitions, thresholds, or interface layouts.

---

### Common Pitfalls

- Averaging OEE percentages instead of summing times and counts.
- Comparing OEE across lines without matching definitions of planned time, ideal cycle time, and good unit.
- Using an ideal cycle time that makes performance exceed 100%, and hiding it with a cap.
- Resetting counters at shift change and losing counts during a read.
- Leaving a large share of downtime unclassified or labeled "other".
- Counting rework as good output, which hides quality loss.
- Treating changeover, starved, and blocked time inconsistently from site to site.
- Calculating OEE only in the PLC with hard-coded definitions, which makes history impossible to restate.
- Ignoring time zones, daylight saving, and shift calendars.
- Basing targets on benchmarks from other plants without checking definitions.
- Using OEE to rank people, which encourages manipulation of the data.
- Measuring OEE at every machine but acting on none of the loss data.

---

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Performance above 100% | Ideal cycle time too slow, count point double-counts, planned time too short | Verify ideal cycle time version, sensor counting, and the planned window |
| OEE differs between PLC display and MES | Different thresholds, ideal cycle times, or calendar | Compare definition versions and interval boundaries |
| Availability seems too high | Stops shorter than the threshold, or stops outside the scheduled window | Review minor-stop total, schedule flag, and state mapping |
| Quality shows 100% with known scrap | Rejects not counted, or counted at a different point | Audit reject points and reconcile with scrap records |
| Large unclassified downtime | Operators not entering reasons, reason list too long | Review reason entry workflow and code list |
| Negative or inflated counts | Counter reset, controller replacement, duplicate delivery | Check data-fault flag, sequence numbers, and deduplication |
| Shift totals differ from daily total | Boundary splitting, time zone, late data | Verify interval splitting and recalculation rules |
| OEE drops without any equipment change | Lower demand (starved time), a new product with a faster ideal rate, schedule change | Check loss composition and master data changes |
| Rollup lower than every machine | Weighting error or mixed planned times | Recompute from summed times and counts |

---

### Best Practices Checklist

- Write down the definitions: planned production time, minor-stop threshold, changeover treatment, starved and blocked treatment, good-unit rule, ideal cycle time source.
- Version ideal cycle times in master data, and record which version applied to each interval.
- Provide raw, monotonic counters, state, and timestamps from the PLC, and calculate the official OEE in the MES.
- Use time-weighted aggregation based on summed times and counts.
- Classify every minute of scheduled time into exactly one category, and treat unclassified time as a KPI.
- Capture stop reasons automatically where the machine knows them, and by operator entry where it does not.
- Count rejects at every reject point and cross-check against downstream counts.
- Store UTC, synchronize clocks, and apply plant calendars and daylight-saving rules.
- Present loss minutes and Pareto charts beside the percentage.
- Flag performance above 100% instead of hiding it.
- Test the calculation with replayed datasets and failure cases, and retest after any definition change.
- Combine OEE with delivery, cost, safety, and customer quality measures.

---

**Conclusion**

Overall Equipment Effectiveness expresses equipment performance as the share of planned production time that is fully productive, and breaks the shortfall into availability, performance, and quality losses measured in the same unit of time. Its value comes from the loss analysis behind the percentage: a Pareto of stop reasons, rate analysis while running, and reject tracking by cause. Reliable OEE rests on a precise written definition, trustworthy PLC signals (state, free-running counters, synchronized timestamps), governed master data for ideal cycle times and calendars, time-weighted aggregation, and an MES calculation layer that can restate history when definitions change. Used alongside delivery, cost, and quality measures, and protected from manipulation, OEE directs improvement effort to the losses that cost the most. Behavior and conventions differ across platforms, standards editions, and organizations, so verify definitions and PLC data-handling semantics for your specific equipment and systems.

**Related Topics**

- Total Productive Maintenance (TPM) and the six big losses
- TEEP, OOE, and plant-level productivity metrics
- ISA-95 (IEC 62264) production performance models and B2MML
- ISO 22400 manufacturing operations KPIs
- PackML state model and machine-mode management
- Downtime reason code design and operator entry workflows
- Pareto analysis, root cause analysis, and 5-Why
- SMED and changeover reduction
- Predictive maintenance and condition monitoring
- Bottleneck analysis and the Theory of Constraints
- Line balancing and buffer sizing
- Statistical process control and first-pass yield
- Real-time dashboards, andon systems, and shift handover
- Time synchronization (NTP, PTP) and shift calendar handling