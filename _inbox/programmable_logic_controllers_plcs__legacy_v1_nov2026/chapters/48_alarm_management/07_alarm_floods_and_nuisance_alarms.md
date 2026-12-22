## Alarm Floods and Nuisance Alarms

### Overview

Alarm floods and nuisance alarms are the two most visible symptoms of a poorly performing alarm system. They overload the operator, hide the alarms that matter, and degrade trust in the alarm system itself.

- An **alarm flood** is a period during which the alarm rate is greater than the operator can effectively manage. ISA-18.2 and IEC 62682 define a flood quantitatively as a rate of more than 10 annunciated alarms in a 10-minute period per operator. The flood begins when the rate exceeds that threshold and ends when it falls back below a lower threshold (commonly 5 alarms in 10 minutes).
- A **nuisance alarm** is an alarm that annunciates excessively, unnecessarily, or does not return to normal after the operator has taken the correct action. Nuisance alarms are the usual raw material of floods and of chronic high baseline alarm rates.

In a PLC-based system, both problems are addressed through a combination of **design** (rationalization, limits, deadbands, delays, suppression by design), **detection** (analytics on the alarm event log), and **runtime logic** (first-out, consequential alarm grouping, state-based alarming, flood-triggered mitigation). This reference covers definitions, causes, metrics, detection algorithms, remediation techniques, PLC implementation in Structured Text, worked examples, and pitfalls.

### Foundational Concepts

- **Annunciated alarm**: an alarm presented to the operator. Metrics are computed on annunciated alarms, not on internal condition changes.
- **Alarm rate**: the number of annunciated alarms per unit time per operator position.
- **Alarm flood**: a period where the alarm rate exceeds the flood threshold (ISA-18.2: more than 10 alarms in 10 minutes).
- **Flood event**: the full interval from flood start to flood end. The flood duration and the peak rate are recorded.
- **Chattering alarm**: an alarm that repeatedly transitions between active and inactive in a short time, commonly characterized as three or more activations within a minute.
- **Repeating (fleeting) alarm**: an alarm that activates and clears many times over a longer period without useful operator action.
- **Stale alarm**: an alarm that remains active for a long period, commonly more than 24 hours.
- **Standing alarm**: an alarm that is currently active (stale alarms are a subset).
- **Consequential alarm**: an alarm that is a predictable result of another alarm, such as downstream low-flow alarms after an upstream pump trip.
- **First-out alarm**: the alarm that occurs first in a trip sequence, indicating the initiating cause.
- **Cascading alarms**: a chain of alarms triggered one after another as a disturbance propagates.
- **Alarm system performance monitoring**: ongoing measurement of alarm statistics against the targets in the alarm philosophy.
- **Operator position / console**: the unit of responsibility for which rates are measured. Rates are meaningful per operator, not per plant.

### Standards and Guidelines

| Document | Relevance |
| --- | --- |
| ANSI/ISA-18.2 (2009, revised 2016) | Defines alarm flood, chattering, and stale alarm concepts, and the monitoring and assessment stage of the lifecycle |
| IEC 62682 | International counterpart to ISA-18.2 |
| ISA-TR18.2.5 | Technical report on alarm system monitoring, assessment, and auditing |
| ISA-TR18.2.4 | Technical report on enhanced and advanced alarm methods, including flood-related techniques |
| EEMUA 191 | Guidance with widely cited alarm-rate benchmarks and recommendations on alarm system performance |
| NAMUR NA 102 | Process-industry guidance on alarm management |
| ISA-101 | HMI design, relevant to alarm summary and flood-time presentation |

**Note:** Recommended numeric benchmarks differ between documents and editions. Treat them as starting guidelines, and confirm the figures adopted in your site alarm philosophy.

### Why Floods and Nuisance Alarms Matter

- **Cognitive overload**: an operator can only read, understand, and act on a limited number of alarms in a given time. Beyond that, alarms are acknowledged without analysis or ignored.
- **Masking of critical alarms**: important alarms are buried among low-value ones.
- **Loss of trust**: operators learn that alarms are usually irrelevant and respond more slowly or not at all (sometimes called the "cry wolf" effect).
- **Increased incident risk**: alarm floods have appeared as contributing factors in many industrial incident investigations.
- **Hidden cost**: nuisance alarms generate unnecessary acknowledgments, distract from other duties, and can lead to inappropriate shelving or disabling.

### Performance Benchmarks

Commonly cited guideline values (EEMUA 191 and ISA-TR18.2.5 style) are summarized below. They are reference points, not compliance thresholds.

| Metric | Guideline |
| --- | --- |
| Average alarm rate, steady state | About 1 alarm per 10 minutes is very likely acceptable. About 2 per 10 minutes is likely manageable |
| Maximum alarms in the first 10 minutes after a major upset | Roughly 10 or fewer is a common target |
| Time in flood | Commonly targeted below about 1% of the time [Inference, site-dependent] |
| Peak alarm rate | Commonly targeted to stay at or below 10 per 10 minutes outside upsets |
| Stale alarms | Typically fewer than about 5 on average at any time [Inference, site-dependent] |
| Top 10 most frequent alarms | Commonly targeted to contribute less than about 1% to 5% of the total load [Inference, site-dependent] |
| Priority distribution | Roughly 5% High, 15% Medium, 80% Low |
| Chattering alarms | Target of zero |

Alarm rate expressed per 10-minute interval, for a period of $T_{min}$ minutes:

$$R_{10} = \frac{N_{alarms}}{T_{min}/10}$$

**Example:** An operator console records 432 annunciated alarms over a 12-hour shift, so $T_{min} = 720$:

$$R_{10} = \frac{432}{720/10} = \frac{432}{72} = 6\ \text{alarms per 10 min}$$

This is well above the roughly 2 per 10 minutes benchmark, and indicates a poorly performing system even if no formal flood is occurring.

The percentage of time in flood is:

$$P_{flood} = \frac{T_{flood}}{T_{total}} \times 100\%$$

**Example:** Over a 30-day month ($T_{total} = 43{,}200$ min), floods total 1,296 minutes:

$$P_{flood} = \frac{1296}{43200} \times 100\% = 3\%$$

### Causes of Alarm Floods

Floods have several distinct origins, and the remediation depends on which applies.

| Cause | Mechanism | Typical remedy |
| --- | --- | --- |
| Major process upset or trip | A single initiating event propagates into many process alarms | First-out, consequential alarm suppression, state-based alarming |
| Equipment shutdown or start-up | Alarms that are normal for the state are active | Suppression by design, state-based limits |
| Poor rationalization | Too many alarms with low value | Rationalization and removal of non-actionable alarms |
| Redundant alarms | Several alarms signal the same condition (for example H and HH with identical response) | Remove redundant levels |
| Instrument or communication failure | A bad signal or lost network generates many alarms | Bad-quality gating, grouped diagnostic alarm |
| Power or network disturbance | Many I/O points go bad at once | Single root-cause alarm, suppress dependents |
| Bad-quality or NaN signals | Calculations produce invalid values | Quality checks, validation before comparing |
| Poorly set limits | Limits inside normal operating range | Re-set limits using process data |
| Chattering alarms | Noise around the limit | Deadband, filter, on-delay |
| Operator action | A deliberate intervention (for example a setpoint change) triggers deviation alarms | Suppression during planned changes |
| Controller restart or download | All alarm states re-evaluate at once | Start-up inhibit window |

### Causes of Nuisance Alarms

| Category | Description |
| --- | --- |
| Chattering | Noise or oscillation around the limit |
| Repeating / fleeting | Frequent short activations from transients |
| Stale | Remain active because the condition is chronic or the alarm is incorrect |
| Redundant | Duplicate indication of an already known condition |
| Consequential | Predictable result of a prior alarm |
| Non-actionable | No operator response exists |
| Mode-inappropriate | Active in a state where the condition is expected |
| Misclassified | Alerts or events configured as alarms |
| Instrument-related | Drift, noise, plugged impulse lines, poor installation |
| Set-point related | Limit too close to normal operation |
| Calibration or range related | Wrong span or units configured |

### Flood Definition and Detection

ISA-18.2 treats a flood as beginning when more than 10 alarms occur in a 10-minute window and ending when the rate falls below 5 in a 10-minute window. The use of two thresholds (hysteresis) avoids rapid toggling of the flood state.

```mermaid
stateDiagram-v2
    [*] --> NoFlood
    NoFlood --> InFlood : alarms in last 10 min > 10
    InFlood --> NoFlood : alarms in last 10 min < 5
    InFlood --> InFlood : rate between 5 and 10, remain in flood
```

A flood is characterized by its start time, end time, duration, peak 10-minute count, and the alarms that contributed most.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img" aria-label="Alarm rate over time with flood thresholds (svg_diagram)">
<title>Alarm Rate with Flood Start and End Thresholds (svg_diagram)</title>
<rect width="700" height="340" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Alarm Rate with Flood Start and End Thresholds (svg_diagram)</text>
<line x1="60" y1="45" x2="60" y2="290" stroke="#333333" stroke-width="2" />
<line x1="60" y1="290" x2="670" y2="290" stroke="#333333" stroke-width="2" />
<text x="22" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222" transform="rotate(-90 22 170)">Alarms per 10 min</text>
<text x="365" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Time</text>
<rect x="250" y="46" width="270" height="244" fill="#f4cccc" opacity="0.45" />
<text x="385" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#7f0000">Flood interval</text>
<line x1="60" y1="130" x2="670" y2="130" stroke="#d9534f" stroke-width="2" stroke-dasharray="8 4" />
<text x="668" y="124" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Start threshold (&gt; 10)</text>
<line x1="60" y1="210" x2="670" y2="210" stroke="#f0ad4e" stroke-width="2" stroke-dasharray="8 4" />
<text x="668" y="226" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">End threshold (&lt; 5)</text>
<polyline points="70,270 120,262 170,268 215,255 250,150 290,60 330,75 380,92 430,120 470,150 520,200 560,238 610,262 660,268" fill="none" stroke="#1f4e79" stroke-width="2.5" />
<text x="180" y="285" font-family="Arial, sans-serif" font-size="11" fill="#222222">Baseline</text>
<text x="292" y="52" font-family="Arial, sans-serif" font-size="11" fill="#222222">Peak</text>
</svg>

#### Sliding-Window Rate Calculation

Flood detection normally operates on a sliding 10-minute window of annunciated alarm timestamps. At time $t$, the count is:

$$N(t) = \left|\{ a_i : t - 600 < t_i \leq t \}\right|$$

where $t_i$ are alarm activation times in seconds. A flood starts when $N(t) > 10$ and ends when $N(t) < 5$.

#### Offline Analysis Workflow

Most flood analysis is performed on the historian or alarm event log rather than in the PLC.

```mermaid
flowchart TD
    A["Export alarm event log: tag, time, priority, class, state"] --> B["Filter to annunciated alarm activations per console"]
    B --> C["Compute sliding 10-minute counts"]
    C --> D["Identify flood intervals using start and end thresholds"]
    D --> E["For each flood: duration, peak count, contributing tags"]
    E --> F["Rank alarms by frequency across all floods"]
    F --> G["Cluster alarms that co-occur or follow each other"]
    G --> H["Classify root causes: trip, state change, instrument, chatter"]
    H --> I["Select remediation per cause"]
    I --> J["Implement under management of change"]
    J --> K["Re-measure and verify improvement"]
```

#### Python Example: Flood Detection on an Event Log

The following example illustrates the sliding-window logic on a list of alarm activation times (seconds). It is a minimal analysis sketch, not production code.

```python
from bisect import bisect_right

def detect_floods(times, window=600, start_thr=10, end_thr=5):
    """times: sorted list of annunciated alarm activation times in seconds.
    Returns a list of (start, end, peak_count)."""
    floods = []
    in_flood = False
    start = None
    peak = 0
    # Evaluate the count just after each alarm and just after each alarm leaves the window
    events = sorted(set(times + [t + window for t in times]))
    for t in events:
        lo = bisect_right(times, t - window)
        hi = bisect_right(times, t)
        n = hi - lo
        if not in_flood and n > start_thr:
            in_flood, start, peak = True, t, n
        elif in_flood:
            peak = max(peak, n)
            if n < end_thr:
                floods.append((start, t, peak))
                in_flood = False
    if in_flood:
        floods.append((start, events[-1], peak))
    return floods
```

Notes: the exact rules for window alignment, handling of simultaneous alarms, and per-operator separation differ between tools. Results depend on those choices.

### Chattering, Repeating, and Stale Alarm Analysis

#### Chattering Detection

An alarm is flagged as chattering when it has $k$ or more activations within a window $W$:

$$\text{Chatter if } N_{act}(W) \geq k,\quad \text{commonly } k = 3,\ W = 60\ \text{s}$$

The more general **chatter index** based on run-length statistics, used in academic and vendor tools, measures how irregular the intervals between transitions are. Simple counting is sufficient for most practical work.

#### Repeating Alarm Identification

Count activations per tag over longer windows (for example per day or per shift) and rank them. Tags with unusually high counts are repeaters.

#### Stale Alarm Identification

Compute the active duration $d$ for each alarm. An alarm is stale when:

$$d > T_{stale},\quad \text{commonly } T_{stale} = 24\ \text{h}$$

#### Pareto Analysis

Alarm counts are usually highly concentrated. A small fraction of tags often accounts for a large fraction of annunciations [Inference, site-dependent]. Ranking tags by activation count and computing the cumulative share reveals where tuning effort pays off most.

$$C_m = \frac{\sum_{i=1}^{m} n_i}{\sum_{i=1}^{N} n_i} \times 100\%$$

where $n_i$ is the activation count of the $i$-th most frequent tag (sorted in descending order) and $N$ is the number of tags.

**Example:** A system produced 5,000 activations in a month. The 10 most frequent tags produced 2,250.

$$C_{10} = \frac{2250}{5000} \times 100\% = 45\%$$

Tuning these ten tags first would remove up to 45% of the monthly load.

### Remediation Strategy

Remediation proceeds from the most effective and lowest-risk measures to the more complex ones.

```mermaid
flowchart TD
    A["Identify problem alarm"] --> B{"Requires operator action?"}
    B -- No --> C["Convert to alert or event, or remove"]
    B -- Yes --> D{"Limit inside normal range?"}
    D -- Yes --> E["Re-set limit using process data and time available"]
    D -- No --> F{"Chattering or noisy?"}
    F -- Yes --> G["Add deadband, filter, on-delay"]
    F -- No --> H{"Expected in some operating states?"}
    H -- Yes --> I["Suppression by design or state-based limits"]
    H -- No --> J{"Consequence of another alarm?"}
    J -- Yes --> K["Consequential suppression, first-out, grouping"]
    J -- No --> L{"Root cause is instrument or process?"}
    L -- Instrument --> M["Repair, recalibrate, replace"]
    L -- Process --> N["Engineering fix or controller tuning"]
```

#### 1. Eliminate Non-Actionable Alarms

If no operator response exists, the condition is not an alarm. Reclassify it as an alert, event, or status indication, or remove it. This is the single most effective measure.

#### 2. Remove Redundant Alarms

Where H and HH levels trigger the same response, keep one. Where two transmitters measure the same quantity and both alarm for the same condition, keep one or combine them with voting logic.

#### 3. Correct Limits

Move limits outside the normal operating range while keeping adequate time available (see the time-available check below). Use historian data to see where the process actually operates.

The time available to respond at a candidate limit is:

$$t_{avail} = \frac{L_{consequence} - L_{alarm}}{\left|\dot{PV}\right|}$$

and must satisfy:

$$t_{avail} \geq t_{diag} + t_{act} + t_{lag}$$

#### 4. Apply Deadbands, Filters, and Delays

- **Deadband** (hysteresis): the alarm clears only after the PV recovers by a set margin. For a high alarm with limit $L$ and deadband $D$, the alarm clears when $PV < L - D$.
- **On-delay**: requires the condition to persist before activation.
- **Off-delay**: requires the condition to be absent for a period before clearing.
- **PV filtering**: a first-order filter reduces noise.

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}),\qquad \alpha = \frac{T_{scan}}{\tau + T_{scan}}$$

The effect of an on-delay on a population of short events can be estimated from historian data:

$$f_{removed} = \frac{N(d < T_{on})}{N_{total}}$$

**Example:** A flow alarm has 200 activations per month. Of these, 140 last under 15 s. With $T_{on} = 15$ s:

$$f_{removed} = \frac{140}{200} = 70\%$$

This leaves 60 activations per month.

#### 5. Suppression by Design and State-Based Alarming

Suppress alarms that are expected or meaningless in a given plant state: equipment stopped, start-up window, shutdown mode, or specific batch phase. Suppression rules must be documented, approved through management of change, fail safe (released if the condition signal is bad), and visible to the operator.

#### 6. Consequential Alarm Handling and First-Out

When one event produces predictable downstream alarms, the system should highlight the **initiating** alarm and suppress or de-emphasize the consequential ones. Typical approaches:

- **First-out annunciation**: latch and flag the first alarm in a defined group within a time window.
- **Parent/child suppression**: while a parent condition (for example "feed pump tripped") is active, specified child alarms (for example downstream low flow) are suppressed.
- **Alarm grouping**: related alarms are summarized as a single group alarm with drill-down.

Parent/child suppression must be used carefully. Suppressing a child alarm is acceptable only if the operator does not need that alarm to manage a consequence that remains possible in that state.

#### 7. Bad-Quality and Diagnostic Alarm Consolidation

When a communication failure or I/O fault renders many signals bad, raise **one** diagnostic alarm identifying the failed device or network segment, and gate dependent process alarms. Otherwise, every dependent tag alarms individually.

#### 8. Fix the Process or Instrument

Many chronic nuisance alarms originate from real issues: a sensor with a plugged impulse line, a poorly tuned control loop that oscillates, a valve with stiction, or a pump operating off its curve. Alarm tuning only masks these. The permanent solution is an engineering or maintenance fix.

#### 9. Flood-Time Dynamic Measures

Some systems provide **dynamic alarm management** that changes presentation or enablement when a flood is detected, such as raising the displayed threshold of priority, hiding Low priority alarms from the main list, or switching to a reduced "critical only" view. This must be a defined, tested, change-controlled function. It must not hide alarms that the operator needs, and it should be clearly indicated on the HMI. Dynamic measures are best treated as a **secondary** protection. The primary solution is to reduce the number of alarms through design.

### Remediation Techniques Summary

| Technique | Addresses | Risk if misapplied |
| --- | --- | --- |
| Rationalization / removal | Non-actionable, redundant alarms | Removing a needed alarm without hazard review |
| Limit re-setting | Limit inside normal range | Reducing response time below what is needed |
| Deadband | Chattering from noise | Alarm fails to clear or hides a real change |
| On-delay | Transient spikes | Consumes operator response time |
| Off-delay | Rapid re-triggering | Alarm lingers after recovery |
| PV filter | Noise | Added lag |
| Suppression by design | State-expected alarms | Suppression fails unsafe |
| State-based alarming | Mode-dependent limits | Wrong mode signal leads to wrong limits |
| First-out and grouping | Cascades | Initiating alarm misidentified |
| Parent/child suppression | Consequential alarms | Hiding an alarm needed for a remaining hazard |
| Bad-quality consolidation | Network or I/O failures | Process alarms hidden while signal is bad |
| Dynamic flood measures | Flood load at runtime | Hiding needed alarms, operator confusion |
| Engineering or maintenance fix | Root cause | None, but takes more effort |

### PLC Implementation

The following IEC 61131-3 Structured Text examples are vendor-neutral patterns. Syntax details vary between platforms, so adapt to your environment.

#### Rate Monitor and Flood Detection in the Controller

A controller-resident monitor can count annunciated alarms over a sliding window. Because the PLC has limited memory and no calendar functions in many cases, the following block uses a **ring buffer of activation times** based on a free-running tick counter.

```st
FUNCTION_BLOCK FB_AlarmRateMonitor
VAR_INPUT
    NewAlarmPulse : BOOL;                    // one-scan pulse for each newly annunciated alarm
    TickMs        : UDINT;                   // free-running millisecond counter (wraps at 2^32)
    WindowMs      : UDINT := 600000;         // 10-minute window
    StartThr      : INT   := 10;             // flood starts when count > StartThr
    EndThr        : INT   := 5;              // flood ends when count < EndThr
END_VAR
VAR_OUTPUT
    CountInWindow : INT;
    InFlood       : BOOL;
    PeakCount     : INT;                     // peak count in the current or last flood
    FloodStart    : BOOL;                    // one-scan pulse
    FloodEnd      : BOOL;                    // one-scan pulse
    BufferFull    : BOOL;                    // diagnostic, TRUE if buffer overflowed
END_VAR
VAR CONSTANT
    BUF_SIZE : INT := 64;
END_VAR
VAR
    buf       : ARRAY[0..63] OF UDINT;       // activation timestamps
    head      : INT;                         // index of oldest entry
    count     : INT;                         // number of valid entries
    idx       : INT;
    age       : UDINT;
    rtNew     : R_TRIG;
END_VAR

FloodStart := FALSE;
FloodEnd   := FALSE;
BufferFull := FALSE;

// 1. Remove entries older than the window (unsigned subtraction handles wrap-around)
WHILE count > 0 DO
    age := TickMs - buf[head];
    IF age > WindowMs THEN
        head  := (head + 1) MOD BUF_SIZE;
        count := count - 1;
    ELSE
        EXIT;
    END_IF;
END_WHILE;

// 2. Add a new entry
rtNew(CLK := NewAlarmPulse);
IF rtNew.Q THEN
    IF count < BUF_SIZE THEN
        idx      := (head + count) MOD BUF_SIZE;
        buf[idx] := TickMs;
        count    := count + 1;
    ELSE
        BufferFull := TRUE;       // count saturates at BUF_SIZE, still above any flood threshold
    END_IF;
END_IF;

CountInWindow := count;

// 3. Flood state with hysteresis
IF NOT InFlood THEN
    IF count > StartThr THEN
        InFlood    := TRUE;
        FloodStart := TRUE;
        PeakCount  := count;
    END_IF;
ELSE
    IF count > PeakCount THEN PeakCount := count; END_IF;
    IF count < EndThr THEN
        InFlood  := FALSE;
        FloodEnd := TRUE;
    END_IF;
END_IF;
```

Implementation notes:

- The tick counter must be monotonic. Unsigned subtraction `TickMs - buf[head]` yields the correct elapsed time across a single wrap of the 32-bit counter (about 49.7 days), provided entries are always shorter than that.
- One monitor instance should correspond to one **operator position**. Where several operators share a plant, use one instance per console.
- `NewAlarmPulse` must be a pulse for each annunciated alarm. Where several alarms annunciate in the same scan, the pulse represents only one. For accurate counting, feed the number of new alarms per scan (an integer) instead of a Boolean.
- The calling task must run at a consistent period, because the tick source and detection resolution depend on it.
- Timestamp sources, counter names, and loop-exit syntax differ between runtimes. Verify on the target controller.

#### Chatter Detection Block

This block flags an alarm as chattering when it activates at least `K` times within a window, and signals the condition for reporting. It does not itself fix the alarm.

```st
FUNCTION_BLOCK FB_ChatterDetect
VAR_INPUT
    AlarmActive : BOOL;
    TickMs      : UDINT;
    WindowMs    : UDINT := 60000;     // 1 minute
    K           : INT   := 3;         // activations in window that mark chatter
    ResetCmd    : BOOL;               // engineering reset of latched flag
END_VAR
VAR_OUTPUT
    Chattering  : BOOL;               // latched until reset
    ActCount    : INT;
END_VAR
VAR
    rtAct   : R_TRIG;
    stamps  : ARRAY[0..7] OF UDINT;   // last 8 activation timestamps (K must be <= 8)
    n       : INT;
    i       : INT;
    cnt     : INT;
END_VAR

rtAct(CLK := AlarmActive);

IF rtAct.Q THEN
    // shift stamps and insert the newest at index 0
    FOR i := 7 TO 1 BY -1 DO
        stamps[i] := stamps[i-1];
    END_FOR;
    stamps[0] := TickMs;
    IF n < 8 THEN n := n + 1; END_IF;
END_IF;

// Count activations inside the window
cnt := 0;
FOR i := 0 TO n - 1 DO
    IF (TickMs - stamps[i]) <= WindowMs THEN
        cnt := cnt + 1;
    END_IF;
END_FOR;
ActCount := cnt;

IF cnt >= K THEN
    Chattering := TRUE;
END_IF;

IF ResetCmd THEN
    Chattering := FALSE;
    n := 0;
END_IF;
```

The latched flag allows an HMI list of chattering alarms for engineering review. Fixing the alarm is done through configuration change, not by the block automatically altering limits.

#### Parent/Child Consequential Suppression

```st
FUNCTION_BLOCK FB_ConsequentialSuppress
VAR_INPUT
    ParentActive   : BOOL;        // initiating condition, such as pump trip
    ParentGood     : BOOL;        // quality of the parent signal
    HoldTime       : TIME;        // keep suppression briefly after parent clears
END_VAR
VAR_OUTPUT
    SuppressChild  : BOOL;
END_VAR
VAR
    tofHold : TOF;
END_VAR

// Fail-safe: if the parent signal is untrustworthy, do not suppress children
tofHold(IN := ParentActive AND ParentGood, PT := HoldTime);
SuppressChild := tofHold.Q AND ParentGood;
```

The hold time covers the interval during which consequential alarms clear after the parent returns to normal. It must be short enough that a genuine new child alarm is not hidden for long.

#### First-Out Latching

```st
FUNCTION_BLOCK FB_FirstOut8
VAR_INPUT
    Alm       : ARRAY[0..7] OF BOOL;   // group of related alarm conditions
    ResetCmd  : BOOL;                  // operator or engineer reset after the event is reviewed
END_VAR
VAR_OUTPUT
    FirstIdx  : INT := -1;             // index of first alarm, -1 if none
    FirstOut  : ARRAY[0..7] OF BOOL;   // TRUE only for the first-out member
END_VAR
VAR
    i         : INT;
    anyActive : BOOL;
    locked    : BOOL;
END_VAR

IF ResetCmd THEN
    locked   := FALSE;
    FirstIdx := -1;
    FOR i := 0 TO 7 DO FirstOut[i] := FALSE; END_FOR;
END_IF;

IF NOT locked THEN
    anyActive := FALSE;
    FOR i := 0 TO 7 DO
        IF Alm[i] THEN anyActive := TRUE; END_IF;
    END_FOR;

    IF anyActive THEN
        // Pick the lowest index among alarms that became active in this scan.
        // If several arrive in the same scan, resolution is limited to scan time.
        FOR i := 0 TO 7 DO
            IF Alm[i] AND (FirstIdx = -1) THEN
                FirstIdx    := i;
                FirstOut[i] := TRUE;
            END_IF;
        END_FOR;
        locked := TRUE;
    END_IF;
END_IF;
```

First-out resolution is limited by the scan time: if two alarms occur in the same scan, the order cannot be resolved by this logic. For high-resolution sequence of events, use hardware or a controller that provides **sequence-of-events (SOE)** time-stamping at the I/O module.

#### Grouped Diagnostic Alarm for Bad-Quality Signals

```st
FUNCTION_BLOCK FB_GroupQuality
VAR_INPUT
    Good        : ARRAY[0..15] OF BOOL;   // quality of 16 related signals (one I/O rack or network node)
    BadCountThr : INT := 4;               // number of bad signals that indicates a common cause
END_VAR
VAR_OUTPUT
    BadCount    : INT;
    GroupFault  : BOOL;                   // single diagnostic alarm for a probable common cause
    SuppressDep : BOOL;                   // suppress dependent process alarms
END_VAR
VAR
    i : INT;
END_VAR

BadCount := 0;
FOR i := 0 TO 15 DO
    IF NOT Good[i] THEN BadCount := BadCount + 1; END_IF;
END_FOR;

GroupFault  := (BadCount >= BadCountThr);
SuppressDep := GroupFault;   // individual instrument-fault alarms remain for single failures
```

The threshold must be chosen so a single failed instrument still produces its own alarm, while a probable common cause (rack, network, or power) produces one group alarm.

#### Start-Up Inhibit After Controller Restart

After a restart or download, many alarm conditions may re-evaluate at the same time. A short inhibit window prevents a spurious flood.

```st
FUNCTION_BLOCK FB_StartupInhibit
VAR_INPUT
    InhibitTime : TIME := T#30s;
    FirstScan   : BOOL;                  // TRUE for the first scan after start
END_VAR
VAR_OUTPUT
    Inhibit     : BOOL;
END_VAR
VAR
    tonInh : TON;
    started : BOOL;
END_VAR

IF FirstScan THEN started := TRUE; END_IF;
tonInh(IN := started, PT := InhibitTime);
Inhibit := started AND NOT tonInh.Q;
```

The inhibit window should be short and well documented. It is applied to **annunciation of non-critical alarms**, and its use for Safety or Environmental class alarms requires explicit approval, because a real hazard during the window would be hidden. Access to the first-scan system bit differs between platforms.

#### Dynamic Flood Response Hook

When a flood is detected, the controller can expose a flag that the HMI uses to switch to a reduced display. The controller logic must not itself disable alarms.

```st
// In the alarm channel logic: the HMI receives InFlood and may filter the DISPLAY.
// Alarm evaluation, logging, and acknowledgment in the controller are unchanged.
FloodDisplayMode := fbRate.InFlood;           // sent to the HMI
FloodStartEvent  := fbRate.FloodStart;        // logged
FloodEndEvent    := fbRate.FloodEnd;           // logged
```

Keeping evaluation unchanged while only the presentation adapts means all alarms are still recorded, and a hidden alarm is still available in the full list.

### Worked Example

A distillation unit shows a monthly alarm count of 9,600 across one operator console. During a feed pump trip, the operator receives 87 alarms in 10 minutes.

**Step 1: Baseline metrics**

Over a 30-day month ($T_{min} = 43{,}200$):

$$R_{10} = \frac{9600}{43200/10} = \frac{9600}{4320} \approx 2.2\ \text{alarms per 10 min}$$

This is at the upper edge of the "manageable" benchmark on average, but the average hides the upsets.

**Step 2: Flood analysis**

Applying the ISA-18.2 sliding-window rule to the event log finds 14 floods in the month, totaling 1,080 minutes:

$$P_{flood} = \frac{1080}{43200} \times 100\% = 2.5\%$$

**Step 3: Pareto**

The 10 most frequent tags generate 3,840 of the 9,600 activations:

$$C_{10} = \frac{3840}{9600} \times 100\% = 40\%$$

**Step 4: Diagnose the trip flood**

Of the 87 alarms during the pump trip:

| Group | Count | Cause | Remedy |
| --- | --- | --- | --- |
| Downstream low flow and low pressure | 31 | Consequential | Parent/child suppression on pump trip |
| Low-level alarms on the column | 18 | State-expected after trip | Suppression by design in trip state |
| Deviation alarms on temperature loops | 22 | Setpoints not in a defined state | State-based deviation limits |
| Instrument-fault alarms from one I/O rack | 12 | Single power fault on rack | Group quality alarm |
| Genuinely actionable | 4 | Operator response needed | Retain, first-out on the pump trip |

**Step 5: Apply remediation**

- Parent/child suppression for 31 downstream alarms while the pump-trip condition is active.
- Suppression by design for the 18 level alarms in the shutdown state, with fail-safe release if the mode signal is bad.
- State-based limits for 22 deviation alarms.
- One grouped diagnostic alarm for the I/O rack, suppressing 11 dependents and retaining one root-cause alarm.
- First-out on the pump trip alarm.

Expected annunciated alarms in the next similar event:

$$N_{after} = 4 + 1 + 1 = 6$$

where the 4 are the actionable alarms, 1 is the grouped rack alarm, and 1 is the first-out trip alarm (the first-out alarm is one of the actionable set in practice, so the count may be slightly lower). The estimate is illustrative and depends on the validated design.

**Step 6: Tune the top 10 chronic tags**

For three of the top ten tags, historian analysis shows 70% of activations last less than 20 s. An on-delay of 20 s, a deadband of 2% of span, and a limit shift outside normal operation are applied after the time-available check.

**Output**

Comparison before and after (illustrative values from a validation period):

| Metric | Before | After |
| --- | --- | --- |
| Alarms per month | 9,600 | 5,900 |
| Average alarms per 10 min | 2.2 | 1.4 |
| Floods per month | 14 | 3 |
| Time in flood | 2.5% | 0.4% |
| Alarms in the pump-trip event | 87 | About 6 to 10 |
| Chattering alarms | 11 | 0 |

The post-change values are the result of re-measurement against the design, not guaranteed outcomes of the techniques. Actual results vary with the plant and the quality of rationalization.

### Operator Response During a Flood

Technical measures reduce floods but do not eliminate them, so operator-facing procedures matter as well.

- Use the **first-out** indication and the alarm summary sorted by priority, then time.
- Respond to **High priority** alarms first, and avoid mass acknowledgment of unread alarms.
- Follow the **upset response procedure** for the identified initiating event.
- Use trend and overview displays rather than reading the alarm list sequentially.
- After the event, record the flood and the alarms that were unhelpful so that rationalization can address them.

Operators should not be required to shelve alarms to survive a flood. If that is happening regularly, the design is inadequate.

### Presentation Considerations

| Feature | Purpose |
| --- | --- |
| Priority-sorted alarm summary | Highest-importance alarms appear first |
| Filtering by area, priority, or class | Reduces visible set when appropriate |
| Flood indicator | Visible banner when flood detection is active |
| First-out highlighting | Shows the initiating alarm |
| Group alarm with drill-down | Summarizes related alarms in a single line |
| Alarm count display | Alarms per 10 minutes shown for operator awareness |
| Separate lists for shelved, suppressed, and out-of-service | Keep hidden alarms visible and reviewable |
| Redundant coding | Priority conveyed by shape, text, and sound as well as color |

Filtering must not remove high-priority alarms from the operator's primary view, and every filter must be clearly indicated.

### Monitoring and KPIs

Performance monitoring should be continuous, reported per console, and reviewed on a defined schedule.

| KPI | Description |
| --- | --- |
| Alarms per operator per hour/day | Overall load |
| Average alarms per 10 minutes | Steady-state load vs benchmark |
| Peak alarms per 10 minutes | Worst-case load |
| Percentage of time in flood | Fraction of the period in flood |
| Number of floods and average duration | Frequency and severity of floods |
| Alarms per flood | Magnitude of floods |
| Top 10 most frequent alarms | Pareto and target list for tuning |
| Chattering and repeating alarm counts | Nuisance indicators |
| Stale alarm count | Chronic conditions |
| Priority distribution of annunciated alarms | Compare with the configured distribution |
| Shelved and out-of-service counts | Hidden alarm tracking |
| Alarm acknowledgment time | Operator response indicator |

A traffic-light or tiered scheme with action thresholds (for example, trigger a review when the average rate exceeds a defined value) turns the KPIs into a management tool.

### Improvement Lifecycle

```mermaid
flowchart LR
    A["Monitor and assess"] --> B["Identify bad actors and floods"]
    B --> C["Analyze root cause"]
    C --> D["Select and design remediation"]
    D --> E["Approve via management of change"]
    E --> F["Implement and test"]
    F --> G["Re-measure KPIs"]
    G --> A
```

This corresponds to the monitoring, assessment, and management-of-change stages of the ISA-18.2 lifecycle. It is a continuous loop, not a one-time project.

### Testing and Verification

- **Replay testing**: replay historical flood data through the proposed suppression and grouping logic and count the resulting annunciations.
- **Positive tests**: confirm that each parent/child rule suppresses the intended child alarms when the parent is active.
- **Negative tests**: confirm that children are **not** suppressed when the parent is inactive, and when the parent signal quality is bad.
- **Hazard check**: verify that no suppressed alarm is needed to manage a hazard that remains possible in the state.
- **Chatter test**: apply a noisy signal around the limit and confirm the deadband and delay remove repeated activations.
- **Flood detector test**: inject alarm pulses and confirm that the flood starts above 10 and ends below 5 in the window.
- **Restart test**: verify behavior after a controller restart or download, including any start-up inhibit window.
- **Documentation**: record test results as part of the change record.

### Common Pitfalls

- **Treating the symptom**: tuning or suppressing alarms without fixing a failing instrument, oscillating loop, or process problem.
- **Using only average alarm rate**: averages hide floods. Always report peak rate and time in flood.
- **Counting at the plant level**: alarm rate must be measured per operator position.
- **Relying on dynamic flood suppression instead of good design**: it is a secondary measure.
- **Parent/child suppression that hides a needed alarm**: children needed for a remaining hazard must stay visible.
- **Suppression that fails unsafe**: a bad-quality parent or mode signal keeps alarms suppressed.
- **Long on-delays**: they remove nuisance alarms but also consume the operator's response time.
- **Global defaults for deadband and delay** applied without regard to each signal's dynamics.
- **Mass acknowledgment**: operators acknowledging all alarms without reading them, which also destroys the information in the acknowledgment time metric.
- **Shelving as flood relief**: operators shelving alarms during an upset, leaving them hidden afterward.
- **Ignoring start-up and shutdown states**: floods concentrated in transitions that are never rationalized.
- **No follow-up on bad actors**: top-frequency alarms are listed every month but never fixed.
- **Alarm changes without management of change**: tuning performed informally and not recorded.
- **Counting events instead of annunciations**: internal condition changes that were never presented to the operator inflate the metrics.
- **Inconsistent time sources**: unsynchronized clocks between controllers and the HMI misorder alarms and corrupt first-out analysis.

### Management of Change

- Limits, deadbands, delays, suppression rules, and grouping logic are alarm configuration and are subject to the site's management of change process.
- Changes affecting Safety, Environmental, or Quality class alarms normally require additional review.
- Record the justification, the expected effect on alarm rate, the approver, and the date.
- After implementation, verify the change functionally and monitor the KPIs to confirm the intended improvement.
- Keep the master alarm database as the single authoritative source and reconcile the deployed configuration with it periodically.

### Platform Notes

Behavior and features differ between products and versions. Confirm against vendor documentation for your exact version.

- **Rockwell Automation Logix (ALMD / ALMA, FactoryTalk Alarms and Events)**: the platform provides alarm logging and analysis options, and alarm conditions can be inhibited or suppressed programmatically. Specific analytics and reporting features are version-dependent [Unverified].
- **Siemens (TIA Portal / WinCC)**: alarm logging and reporting can feed external analysis. Dynamic filtering of the alarm view is typically configured at the HMI level, and capabilities vary between WinCC variants [Unverified].
- **CODESYS-based controllers**: the Alarm Manager supports alarm groups and classes. Flood detection and analytics are usually implemented in custom logic or external tools.
- **Third-party alarm analytics**: dedicated alarm management software and historian-based tools commonly compute floods, chatter, Pareto rankings, and KPI reports from exported event logs. Their metric definitions should be checked against the site philosophy.
- **Time synchronization**: use a common time source (for example NTP or PTP, depending on the platform) so that timestamps are consistent across controllers and the HMI.
- **General rule**: use native alarm objects and logs where available, perform heavy analytics offline, and keep controller logic limited to deterministic functions such as suppression, grouping, first-out, and flood flags.

**Key Points**

- A **flood** is more than 10 annunciated alarms in 10 minutes per operator (ISA-18.2), ending when the rate falls below 5 in 10 minutes. A **nuisance alarm** is any alarm that annunciates excessively, unnecessarily, or fails to clear after correct action.
- Report **peak rate, time in flood, and Pareto of top tags**, not just the average rate. Benchmarks such as about 1 to 2 alarms per 10 minutes are guidelines.
- Floods have different causes (trips, state changes, poor rationalization, instrument or network failure), and the remedy must match the cause.
- The most effective measures are **eliminating non-actionable and redundant alarms**, correcting limits, and fixing the root cause in the process or instrument.
- Deadbands, filters, and delays address chatter, but delays consume operator response time and must be checked against the time available.
- Suppression by design, state-based alarming, parent/child suppression, grouping, and first-out address expected and consequential alarms, and must fail safe and remain visible.
- Dynamic flood measures are a secondary defense and should affect presentation only, not alarm evaluation or logging.
- Test suppression logic in both directions, manage all changes through management of change, and re-measure the KPIs after every improvement.

**Conclusion**

Alarm floods and nuisance alarms are measurable, diagnosable, and largely preventable. A disciplined approach starts with metrics that reveal where the load comes from, applies the most effective design measures first, such as rationalization, correct limits, suppression by design, and consequential alarm handling, and uses PLC logic only for deterministic functions like first-out, grouping, and flood flags. When changes are controlled, tested in both directions, and verified through continued monitoring, the alarm system presents the operator with fewer, more meaningful alarms and remains reliable during the upsets when it is needed most.

**Related Topics**

- Alarm philosophy and rationalization methodology
- Alarm priority and classification
- Alarm limits, deadbands, and delays
- Alarm shelving and suppression
- State-based and conditional alarming
- First-out and consequential alarm design
- Alarm system performance monitoring and KPI reporting
- Historian-based alarm analytics and Pareto analysis
- Instrument and control loop diagnostics for chronic alarms
- Operator response procedures and training for upsets
- HMI alarm summary and ISA-101 presentation
- Time synchronization and sequence-of-events recording
- Management of change for alarm configuration