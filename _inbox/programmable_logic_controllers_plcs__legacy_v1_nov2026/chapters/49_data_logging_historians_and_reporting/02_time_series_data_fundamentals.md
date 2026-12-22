## Time Series Data Fundamentals


### Overview

A time series is an ordered sequence of observations of one or more quantities, where each observation is tied to the moment it was measured or occurred. Almost everything a PLC produces for logging, historians, and reporting is time series data: tank levels, motor currents, machine states, production counts, alarms, and energy totals. Understanding its structure is what makes logged data trustworthy and useful.

A PLC normally holds only the present value of each variable. A time series adds the dimension of time, so questions like "how did the temperature behave during the last batch?", "how long was the line stopped?", and "what was the average flow per shift?" can be answered. The answers depend on choices made when the data is captured, compressed, stored, and aggregated, so those choices need to be understood together.

**Key Points**

- A time series point is more than a value. It needs a timestamp, a quality indicator, and an identity (which signal) to be interpretable.
- Different signal types need different handling: continuous analogs, discrete states, counters and totalizers, and events are not interchangeable.
- Time handling matters as much as value handling. Store UTC, stamp at the source, synchronize clocks, and expect late, duplicate, and out-of-order data.
- Sampling rate, compression, and interpolation are linked. The way data is reconstructed must match the way it was reduced.
- Aggregates of irregular (exception-reported) data must be time-weighted. A plain arithmetic mean of stored rows is usually wrong.
- Counters need delta arithmetic that handles rollover and reset. Never average a counter.
- Gaps and bad-quality data must stay visible and be handled by explicit rules, never silently filled.
- Behavior, limits, and data types differ between PLC platforms, historians, and databases, so verify against the documentation of the specific products in use.

### Foundational Concepts

Terms used throughout this item:

- **Sample:** A single reading of a signal taken at a specific instant.
- **Tag:** A named variable (for example, `T101.Level`) that identifies one signal in a PLC or historian.
- **Timestamp:** The date and time associated with a sample, ideally the moment it was measured rather than the moment it was stored.
- **Sampling interval ($T_s$) and sampling rate ($f_s$):** The time between consecutive samples and its reciprocal, $f_s = 1/T_s$.
- **Scan cycle:** The repeating PLC sequence of reading inputs, executing the program, and writing outputs.
- **Quality:** An indicator accompanying a value that states whether it is trustworthy (good), questionable (uncertain), or unusable (bad).
- **Deadband (exception filtering):** A threshold on how far a value must move from the last recorded value before a new record is stored.
- **Historian:** A database optimized for storing, compressing, and querying timestamped process data.
- **Interpolation:** Estimating the value of a signal at a time between two stored samples.
- **Aggregation:** Reducing many samples to a summary (average, minimum, maximum, total) over a time window.
- **Retention:** The policy for how long data is kept at each resolution before it is downsampled or deleted.

### Anatomy of a Time Series Data Point

| Field | Purpose | Notes |
| --- | --- | --- |
| Series identifier | Which signal the value belongs to | A tag name or a numeric ID that maps to a tag dictionary |
| Timestamp | When the value applies | UTC, with a resolution suited to the signal (typically milliseconds for process data) |
| Value | The measurement or state | Numeric, Boolean, enumerated, or string |
| Quality | Trustworthiness of the value | Good, uncertain, or bad; often derived from the I/O status |
| Sequence number (optional) | Ordering and gap detection | Helps detect lost or duplicated records |
| Reason or flag (optional) | Why the point was stored | Periodic, change, heartbeat, event |
| Context (optional) | Batch, recipe, shift, product, operator | Enables traceability and filtering |

**Series metadata** (stored once per tag, not with every point) describes how to interpret the data: engineering units, range, scaling, data type, source address, description, deadband, interpolation mode, and the owner. Keep this metadata versioned, because a scaling or unit change would otherwise make older data uninterpretable.

### Types of Time Series Data in Automation

| Type | Examples | Nature | Natural reconstruction | Typical aggregates |
| --- | --- | --- | --- | --- |
| Continuous analog | Temperature, pressure, level, flow | Physically continuous, sampled | Linear or step, depending on the storage method | Average (time-weighted), min, max, standard deviation |
| Discrete state | Pump running, valve open, machine mode | Changes at instants, holds between | Step (hold) | Time in state, count of transitions |
| Counter or totalizer | Part count, energy kWh, pulses | Monotonic increase, may roll over or reset | None; use deltas | Delta (consumption), rate |
| Setpoint or parameter | Setpoint, recipe value | Changes at instants, holds between | Step (hold) | Last value, time at value |
| Event | Alarm, trip, operator action | Occurs at an instant, no duration between | None | Count, first, last, durations between events |
| Cycle or batch record | One row per product or batch | Irregular, one record per occurrence | None | Count, average of attributes |
| Waveform or trace | Vibration, motion profile | Dense, high-rate | Sample-by-sample | Frequency-domain analysis, RMS, peak |
| String or text | Product ID, message | Changes at instants | Step (hold) | Last, distinct values |

Knowing the type decides how the series is stored, interpolated, and aggregated. Most analysis errors in automation reporting come from treating one type as another, such as averaging a counter or linearly interpolating a state.

### Regular and Irregular Series

**Regular (fixed-interval) series** have samples at uniform spacing ($T_s$ constant). They are simple to analyze, easy to align with other series, and suit periodic logging. Their cost is storage when the signal rarely changes.

**Irregular (event-driven) series** have samples at varying spacing, such as exception-reported or on-change data. They store less data for slowly changing signals but need more careful handling: time-weighted aggregation, explicit interpolation rules, and a heartbeat so a silent signal can be distinguished from a dead one.

**Jitter and drift.** Real "regular" series are never perfectly regular. If the nominal interval is $T_s$ and the measured intervals are $\Delta t_i$, the jitter is often summarized by

$$\sigma_{jitter} = \sqrt{\frac{1}{N-1}\sum_{i=1}^{N}\left(\Delta t_i - T_s\right)^2}$$

Drift is the cumulative error that appears when each interval is timed from the previous sample instead of from a fixed grid. Aligning periodic samples to a grid (for example, every 10 s on the 10 s boundary) avoids drift.

### Representing the Signal Between Samples

Samples are points, but the process is continuous in time. How the gaps between points are interpreted is a modeling decision.

- **Step (zero-order hold):** The value stays constant from one sample until the next. Appropriate for states, setpoints, and exception-reported analogs.
- **Linear interpolation (first-order):** The value moves in a straight line between adjacent samples. Appropriate for continuous analogs sampled densely enough, and for data compressed with a swinging-door-type algorithm.

For two samples $(t_1, x_1)$ and $(t_2, x_2)$, the linearly interpolated value at $t_1 \le t \le t_2$ is

$$x(t) = x_1 + \frac{x_2 - x_1}{t_2 - t_1}\,(t - t_1)$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" role="img" aria-label="Step versus linear interpolation of the same samples">
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Step vs Linear Interpolation (svg_diagram)</text>
<line x1="60" y1="290" x2="730" y2="290" stroke="#444" stroke-width="1.5" />
<line x1="60" y1="60" x2="60" y2="290" stroke="#444" stroke-width="1.5" />
<text x="395" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">time</text>
<text x="22" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222" transform="rotate(-90 22 175)">value</text>
<path d="M80,220 L200,220 L200,130 L440,130 L440,200 L560,200 L560,100 L680,100 L680,150 L720,150" fill="none" stroke="#1565c0" stroke-width="2.5" />
<polyline points="80,220 200,130 320,130 440,200 560,100 680,150" fill="none" stroke="#c62828" stroke-width="2.5" stroke-dasharray="7,4" />
<circle cx="80" cy="220" r="5" fill="#222" />
<circle cx="200" cy="130" r="5" fill="#222" />
<circle cx="320" cy="130" r="5" fill="#222" />
<circle cx="440" cy="200" r="5" fill="#222" />
<circle cx="560" cy="100" r="5" fill="#222" />
<circle cx="680" cy="150" r="5" fill="#222" />
<line x1="80" y1="290" x2="80" y2="296" stroke="#444" />
<line x1="200" y1="290" x2="200" y2="296" stroke="#444" />
<line x1="320" y1="290" x2="320" y2="296" stroke="#444" />
<line x1="440" y1="290" x2="440" y2="296" stroke="#444" />
<line x1="560" y1="290" x2="560" y2="296" stroke="#444" />
<line x1="680" y1="290" x2="680" y2="296" stroke="#444" />
<text x="80" y="310" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">t1</text>
<text x="200" y="310" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">t2</text>
<text x="320" y="310" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">t3</text>
<text x="440" y="310" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">t4</text>
<text x="560" y="310" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">t5</text>
<text x="680" y="310" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">t6</text>
<line x1="470" y1="52" x2="500" y2="52" stroke="#1565c0" stroke-width="2.5" />
<text x="506" y="56" font-family="sans-serif" font-size="12" fill="#222">step (hold)</text>
<line x1="600" y1="52" x2="630" y2="52" stroke="#c62828" stroke-width="2.5" stroke-dasharray="7,4" />
<text x="636" y="56" font-family="sans-serif" font-size="12" fill="#222">linear</text>
</svg>

**Matching reconstruction to storage.** The reconstruction method must match how the data was reduced when it was stored:

| Storage method | Appropriate reconstruction |
| --- | --- |
| Fixed-interval samples, dense | Linear (or step if the signal is a state) |
| Exception/deadband logging with heartbeat | Step is the conservative reading of what was recorded |
| Swinging-door-type compression | Linear, because the algorithm assumes straight segments between stored points |
| States, setpoints, modes | Step only |
| Counters and totalizers | None; compute deltas between samples |
| Events | None; events have no value between occurrences |

### Time: Timestamps, Clocks, and Zones

#### Timestamp representation

| Representation | Description |
| --- | --- |
| Unix time | Elapsed seconds (or milliseconds, microseconds, nanoseconds) since 1970-01-01 00:00:00 UTC |
| OPC UA DateTime | 64-bit count of 100-nanosecond intervals since 1601-01-01 00:00:00 UTC |
| IEC 61131-3 date-and-time types | `DT` and `DATE_AND_TIME` at one-second resolution; the third edition adds `LDT` (long date-and-time) with nanosecond resolution, but support varies by platform |
| ISO 8601 text | For example `2026-11-17T04:04:11.254Z`, readable and unambiguous when it includes the offset or `Z` |

Resolution should match the need. Millisecond resolution suits most process data. Sequence-of-events analysis and fast machines may need microseconds or better, which also requires hardware able to stamp that precisely.

#### Source time versus ingestion time

- **Source (event) time:** When the value was actually sampled, ideally stamped in the PLC or I/O module.
- **Ingestion (processing) time:** When the historian or database received the value.

The difference between them is the latency of the data path, and it can be seconds or more if buffering or retries are involved. Analysis should use source time. Keeping both is useful, because their difference is a health metric for the pipeline.

#### Clock synchronization

Different devices have different clocks, and clocks drift. If a pump start is stamped by one controller and a valve opening by another, the apparent order is only as reliable as the time agreement between the two clocks. Networks typically use NTP (millisecond-level agreement on a local network) or PTP, IEEE 1588 (much tighter agreement with suitable hardware). Actual accuracy depends on the network and devices.

#### UTC, local time, and daylight saving

- Store timestamps in UTC. Convert to local time only for display and reporting.
- Local time with daylight saving produces a 23-hour day and a 25-hour day each year, and an ambiguous hour when clocks go back. Data stored in local time cannot be ordered reliably through those hours.
- Production reports often use local-time boundaries (a shift starting at 06:00, a production day starting at 06:00). Compute those boundaries by converting UTC data to the local zone at query time.

#### Clock steps and leap seconds

A clock correction can move time backward or forward. A logger should not assume timestamps always increase, and a sequence number gives the true ordering. Leap seconds are handled differently by different systems (some repeat a second, some smear it over a period). For most process data this is negligible, but sequence-of-events work should check how the platform behaves.

#### Late, out-of-order, and duplicate data

Buffering, retries, and store-and-forward mean data can arrive late, out of order, or twice. A robust series store:

- Keys points by series and source timestamp, so a re-delivered point overwrites or is ignored rather than doubled.
- Accepts out-of-order inserts, or at least tolerates them within a defined lateness window.
- Marks aggregates over recent windows as provisional, because late data can still change them.

### Sampling Fundamentals

#### Nyquist criterion and aliasing

A signal with highest frequency component $f_{max}$ can be reconstructed from samples only if

$$f_s \ge 2 f_{max}$$

Sampling slower causes aliasing, in which a fast oscillation appears as a false slower one. A component at frequency $f$ sampled at $f_s$ appears at the alias frequency

$$f_a = \left| f - k f_s \right|$$

where $k$ is the integer that brings $f_a$ into the range $0 \le f_a \le f_s/2$.

**Example**

A vibration at 50 Hz sampled at 60 Hz appears as $|50 - 60| = 10$ Hz. A 0.9 Hz oscillation in a flow signal sampled once per second appears as $|0.9 - 1| = 0.1$ Hz, which looks like a slow drift. Neither is real, and neither is detectable from the samples alone.

As a rule of thumb, sample at roughly 5 to 10 times the fastest dynamics that matter. Where fast content is not wanted, an analog or digital low-pass (anti-aliasing) filter ahead of the sampler removes it, rather than leaving it to alias.

#### Scan time and task period

Logging logic that runs once per scan or per periodic task cannot sample faster than that task:

$$f_{s,max} = \frac{1}{T_{scan}} \quad \text{or} \quad \frac{1}{T_{task}}$$

Faster capture needs dedicated trace or high-speed capture functions, or hardware time-stamped inputs.

#### Resolution and noise

An analog-to-digital converter with $n$ bits over a full-scale span $FS$ has a quantization step

$$q = \frac{FS}{2^{n}}$$

For a 16-bit input scaled to 0 to 100 %, $q \approx 0.0015\,\%$. In practice, sensor noise and electrical interference are usually larger than the quantization step, and they set the useful resolution. Deadbands should be chosen above the noise level, otherwise noise generates records. A common rule of thumb is a deadband of a few times the noise standard deviation, though the right value depends on the instrument and the analysis need.

### Data Reduction and Compression

Logging every sample is rarely necessary. Reduction techniques cut storage while keeping the information that matters.

#### Exception (deadband) reporting

A new point is stored only if the value differs from the last *stored* value by at least the deadband $D$, subject to a minimum and maximum interval:

$$\left| x_{new} - x_{last\,stored} \right| \ge D$$

Comparing against the last stored value (not the previous sample) prevents a slow drift from slipping through unrecorded. A heartbeat (a maximum time between stored points) keeps a flat signal distinguishable from a dead one.

#### Swinging door compression

The swinging door algorithm keeps a corridor of half-width $E$ around a straight line from the last stored point (the anchor). Samples are examined in order. Each new sample narrows the range of line slopes that would still pass within $\pm E$ of all samples since the anchor. When no slope remains, the preceding sample is stored and becomes the new anchor.

For anchor $(t_a, x_a)$ and a sample $(t_i, x_i)$, the slopes that keep the line within $\pm E$ of that sample lie in

$$\frac{x_i - x_a - E}{t_i - t_a} \le m \le \frac{x_i - x_a + E}{t_i - t_a}$$

The feasible range after several samples is the intersection of these intervals. The door closes when the intersection becomes empty.

**Example**

```python
def swinging_door(points, e):
    """
    Simplified swinging door compression.
    points: list of (t, value) with strictly increasing t
    e:      compression deviation (corridor half-width)
    Returns the list of retained points.
    """
    if len(points) < 3:
        return list(points)
    out = [points[0]]
    anchor = points[0]
    prev = points[0]
    lo, hi = float("-inf"), float("inf")      # feasible slope range
    for t, v in points[1:]:
        dt = t - anchor[0]
        new_lo = max(lo, (v - anchor[1] - e) / dt)
        new_hi = min(hi, (v - anchor[1] + e) / dt)
        if new_lo > new_hi:                    # door closes: archive previous point
            out.append(prev)
            anchor = prev
            dt = t - anchor[0]
            lo = (v - anchor[1] - e) / dt
            hi = (v - anchor[1] + e) / dt
        else:
            lo, hi = new_lo, new_hi
        prev = (t, v)
    out.append(prev)
    return out


pts = [(0, 0.0), (1, 0.1), (2, 0.0), (3, 5.0), (4, 10.0), (5, 10.1)]
print(swinging_door(pts, e=0.5))
```

**Output**

```text
[(0, 0.0), (2, 0.0), (4, 10.0), (5, 10.1)]
```

Six points reduce to four. The omitted points (1, 0.1) and (3, 5.0) are recovered within the corridor by linear interpolation between the retained points.

This is a simplified variant that archives the last raw sample before the door closes. Implementations differ in details, such as which point is archived and whether the $\pm E$ bound is strictly guaranteed for every omitted sample, so check the behavior of the historian in use.

#### Effect on analysis

The compression ratio is

$$CR = \frac{N_{raw}}{N_{stored}}$$

A higher $CR$ saves storage but loses detail. Compression is lossy: values between stored points are estimates, and short spikes inside the deadband disappear. Compression settings are part of the data's meaning and should be recorded with the tag metadata, because analysis needing fine detail (for example, root-cause investigation of a transient) may require a higher-resolution source or a triggered fast capture.

### Aggregation and Resampling

Aggregation summarizes raw data over a window. The correct method depends on the signal type and on whether the series is regular.

#### Time-weighted average

For a step (held) series, each stored value applies until the next sample. The time-weighted average over a window of length $T$ is

$$\bar{x}_{TW} = \frac{\sum_{i} x_i\,\Delta t_i}{T}$$

where $\Delta t_i$ is the time that value $x_i$ was in force within the window. For linear interpolation, each segment contributes its trapezoid:

$$\bar{x}_{lin} = \frac{1}{T}\sum_{i}\frac{x_i + x_{i+1}}{2}\,\Delta t_i$$

An arithmetic mean of stored rows overweights busy periods, because exception-reported data stores more points when the signal is changing.

**Example**

Three samples in a 60 s window: 20.0 at 0 s, 30.0 at 20 s, and 25.0 at 50 s.

- Held for 20 s, 30 s, and 10 s respectively
- Step time-weighted average: $(20 \cdot 20 + 30 \cdot 30 + 25 \cdot 10)/60 = 25.83$
- Linear time-weighted average: $(500 + 825 + 250)/60 = 26.25$ (the last value is held to the window end)
- Arithmetic mean of the three rows: $25.0$

```python
import numpy as np
import pandas as pd


def twa_step(s, start, end):
    """
    Time-weighted average of a step (hold) series over [start, end).
    s: pd.Series indexed by tz-aware, sorted timestamps (good-quality samples only).
    Returns NaN if no value is known at the window start.
    """
    prior = s.loc[:start]                         # last sample at or before start
    if prior.empty:
        return float("nan")
    inner = s.loc[(s.index > start) & (s.index < end)]
    edges = pd.DatetimeIndex([start, *inner.index, end])
    values = np.concatenate(([prior.iloc[-1]], inner.to_numpy()))
    held_s = edges.to_series().diff().dt.total_seconds().to_numpy()[1:]
    return float(np.sum(values * held_s) / np.sum(held_s))


ts = pd.to_datetime(
    ["2026-11-17 10:00:00", "2026-11-17 10:00:20", "2026-11-17 10:00:50"], utc=True
)
s = pd.Series([20.0, 30.0, 25.0], index=ts)
start = pd.Timestamp("2026-11-17 10:00:00", tz="UTC")
end = pd.Timestamp("2026-11-17 10:01:00", tz="UTC")
print(round(twa_step(s, start, end), 4), s.mean())
```

**Output**

```text
25.8333 25.0
```

The same calculation in PostgreSQL, using the narrow table described later, is shown below. It uses the value in force only from the first sample inside the window, so a value held in from before the window start is not included. Extend the query to fetch the last sample before the window if that matters.

```sql
WITH s AS (
    SELECT value,
           EXTRACT(EPOCH FROM (
               LEAD(ts_utc, 1, TIMESTAMPTZ '2026-11-17 01:00:00+00')
                    OVER (ORDER BY ts_utc) - ts_utc
           )) AS held_s
    FROM   tag_log
    WHERE  tag_id = 1
      AND  quality = 0
      AND  ts_utc >= TIMESTAMPTZ '2026-11-17 00:00:00+00'
      AND  ts_utc <  TIMESTAMPTZ '2026-11-17 01:00:00+00'
)
SELECT SUM(value * held_s) / NULLIF(SUM(held_s), 0) AS twa
FROM   s;
```

#### Common aggregate functions

| Aggregate | Meaning | Applies to | Notes |
| --- | --- | --- | --- |
| Time-weighted average | Mean weighted by duration | Analogs | Preferred for irregular series |
| Minimum / maximum | Extremes in the window | Analogs | Compression can hide short peaks |
| First / last | Value at the start or end | Any | Useful for states and setpoints |
| Count | Number of stored points | Any | Reflects data density, not process activity, when compression is used |
| Standard deviation | Spread | Analogs | Should also be time-weighted for irregular series |
| Delta | Last minus first (with rollover care) | Counters | Consumption or production in the window |
| Integral | $\int x\,dt$ | Rate signals | Flow rate to volume, power to energy |
| Time in state | Total duration spent in a state | States | Runtime, downtime, time above limit |
| Transition count | Number of state changes | States | Starts, stops, cycles |

**Integral example.** Total volume from a flow rate $Q(t)$ in a window is

$$V = \int_{t_1}^{t_2} Q(t)\,dt \approx \sum_i Q_i\,\Delta t_i$$

Use consistent units (for example, flow in m³/h with time in hours). Where a totalizer exists in the PLC, prefer it, because it integrates at scan rate and is not affected by logging deadbands.

**Runtime example.** For a Boolean state $s_i \in \{0, 1\}$ held for $\Delta t_i$:

$$T_{run} = \sum_i s_i\,\Delta t_i$$

#### Counters and totalizers

A counter is a monotonically increasing value. The meaningful quantity is the change between samples, never the value itself. For an $N$-bit unsigned counter, the delta between consecutive samples handling rollover is

$$\Delta = \left(c_t - c_{t-1}\right) \bmod 2^{N}$$

A counter that is reset by an operator or a program restart looks like a rollover to this formula and produces an enormous false delta. A plausibility limit ($\Delta$ greater than the maximum physically possible count in the interval) identifies those cases so they can be flagged instead of summed.

```python
def counter_deltas(values, bits=32, max_delta=None):
    """
    Deltas between consecutive counter samples, handling rollover.
    Returns None for a delta that exceeds max_delta (suspected reset).
    """
    modulus = 1 << bits
    out = []
    for prev, cur in zip(values, values[1:]):
        d = (cur - prev) % modulus
        out.append(None if (max_delta is not None and d > max_delta) else d)
    return out


print(counter_deltas([4294967290, 4294967295, 5], bits=32, max_delta=1_000_000))
print(counter_deltas([1000, 1005, 3], bits=32, max_delta=1_000_000))
```

**Output**

```text
[5, 6]
[5, None]
```

The first call is a genuine rollover. The second is a reset (1005 to 3), flagged as implausible.

The same logic can run in the PLC, where each sample interval is known exactly. Behavior of integer overflow is implementation-defined in IEC 61131-3, so the example avoids relying on wraparound arithmetic.

```iecst
FUNCTION_BLOCK FB_CounterDelta
VAR_INPUT
    Count     : UDINT;            // 32-bit counter value
    Sample    : BOOL;             // Rising edge takes a sample
    MaxDelta  : UDINT := 1000000; // Largest plausible delta per sample interval
END_VAR
VAR_OUTPUT
    Delta          : UDINT;       // Counts since the previous sample
    Valid          : BOOL;        // FALSE on the first sample or after a suspected reset
    ResetSuspected : BOOL;
    Rollovers      : UDINT;       // Number of rollovers detected
END_VAR
VAR
    rtSample : R_TRIG;
    Prev     : UDINT;
    Init     : BOOL;
END_VAR

rtSample(CLK := Sample);
IF rtSample.Q THEN
    ResetSuspected := FALSE;
    IF NOT Init THEN
        Init  := TRUE;
        Delta := 0;
        Valid := FALSE;
    ELSE
        IF Count >= Prev THEN
            Delta := Count - Prev;
            Valid := TRUE;
        ELSE
            // Count is lower: either a rollover or a reset
            Delta := (16#FFFFFFFF - Prev) + Count + 1;
            IF Delta > MaxDelta THEN
                Delta          := Count;    // Best estimate: counts since the reset
                Valid          := FALSE;
                ResetSuspected := TRUE;
            ELSE
                Rollovers := Rollovers + 1;
                Valid     := TRUE;
            END_IF;
        END_IF;
    END_IF;
    Prev := Count;
END_IF;
```

#### Resampling to a regular grid

Resampling converts an irregular series into a regular one, which is needed to compare series or to feed many analysis tools. Two steps are involved: choose the grid, then decide what value represents each grid interval (last, mean, minimum, or maximum) and how long a stored value may be held across empty intervals.

```python
import pandas as pd

df = pd.read_csv("plc_log.csv")
df["ts_utc"] = pd.to_datetime(df["ts_utc"], utc=True)

good = df[df["quality"] == 0]
wide = (good.pivot_table(index="ts_utc", columns="tag_id",
                         values="value", aggfunc="last")
            .sort_index())

# 10 s grid; hold the last value for at most 6 steps (60 s), then leave a gap
grid = wide.resample("10s").last().ffill(limit=6)
```

The hold limit is a deliberate rule. Without it, a signal that stopped reporting would be shown as a flat line indefinitely, which looks like valid data.

#### Local-time reporting windows

Reports usually group by local shifts or production days. Convert from UTC at query time, and assign the production day from the local wall-clock time:

```python
wall = grid.index.tz_convert("Europe/Berlin").tz_localize(None)   # local wall-clock time
prod_day = (wall - pd.Timedelta(hours=6)).normalize()             # production day starts 06:00 local
daily = grid.groupby(prod_day).mean()
```

On the days when daylight saving changes, a production day contains 23 or 25 hours of data. The grouping above still works, but totals (as opposed to averages) will differ from a normal day, which should be expected and documented.

### Data Quality and Gaps

#### Quality indicators

Industrial protocols attach a status to each value. In OPC UA, the status code carries a severity in its two most significant bits: `00` for good, `01` for uncertain, and `10` for bad. Other systems use their own conventions, so a logger should map the source status to a small, consistent set.

| Quality | Typical causes | Handling |
| --- | --- | --- |
| Good | Normal operation | Use in calculations |
| Uncertain | Sensor out of calibration range, substituted or last-known value, engineering limit exceeded | Use with a flag, or exclude, per policy |
| Bad | Wire break, I/O fault, communication loss, device in maintenance | Exclude from numeric aggregates and report separately |

Store the quality with each point, even if it is bad and the value is empty. A bad-quality record preserves the fact that the signal was unavailable, whereas dropping it makes a failure look like a quiet period.

#### Coverage

Report how much of a window had usable data alongside every aggregate:

$$Q_{cov} = \frac{T_{good}}{T_{window}}$$

An average computed from 40 % of a shift is not equivalent to one computed from the whole shift. Reporting tools should show the coverage figure or flag aggregates below a threshold.

#### Identifying gaps

A gap is a period with no data where data was expected. In exception-reported data, a silent signal is expected, so the heartbeat interval defines what "no data" means: a gap is a spacing longer than the maximum interval (plus tolerance).

```sql
SELECT prev_ts AS gap_start,
       ts_utc  AS gap_end,
       ts_utc - prev_ts AS gap_length
FROM (
    SELECT ts_utc,
           LAG(ts_utc) OVER (ORDER BY ts_utc) AS prev_ts
    FROM   tag_log
    WHERE  tag_id = 1
) x
WHERE ts_utc - prev_ts > INTERVAL '2 minutes';      -- twice the 60 s heartbeat
```

#### Rules for handling missing data

| Rule | Description | Suited to |
| --- | --- | --- |
| Leave as gap | Show nothing | Default; keeps the failure visible |
| Hold (forward fill) with limit | Repeat the last value for a bounded time | States, slow analogs |
| Linear interpolation across short gaps | Estimate between neighbors | Dense continuous analogs, gaps shorter than a few sample intervals |
| Substitute from a redundant source | Use a second sensor | Critical measurements, documented |
| Estimate from a model | Calculated replacement | Reporting where the method is agreed and flagged |

Any filled value should be marked as estimated, so later users can tell measured from derived values. Counters and events should not be interpolated.

### Aligning Multiple Series

Comparing two signals (for example, flow and level) requires putting their values on common timestamps. Exact timestamp matches rarely occur, so the match must be defined.

- **As-of (backward) join:** For each timestamp in one series, use the most recent value of the other. This matches step semantics and never uses a value from the future.
- **Nearest join:** Use the closest value in either direction, within a tolerance. It can use a value from the future, which may be inappropriate for causal analysis.
- **Resample both to a common grid** and then join on the grid.

```python
import pandas as pd

# flow and level are DataFrames with columns ["ts", "<value>"], tz-aware UTC timestamps
flow  = flow.sort_values("ts")
level = level.sort_values("ts")

aligned = pd.merge_asof(
    flow, level,
    on="ts",
    direction="backward",             # last known level at each flow timestamp
    tolerance=pd.Timedelta("60s"),    # do not hold a level value older than 60 s
)
```

Rows whose level value is older than the tolerance come back empty, which preserves the gap rather than hiding it.

When series come from different sources, differences in clock agreement and transport delay shift one series relative to another. If a process dead time or a lag is part of the analysis, estimate and document any time offset between the sources, rather than assuming it is zero.

### Basic Analysis Techniques

#### Rate of change

The approximate derivative between consecutive samples is

$$\frac{dx}{dt} \approx \frac{x_i - x_{i-1}}{t_i - t_{i-1}}$$

Differentiation amplifies noise. With quantization step $q$ and sampling interval $\Delta t$, the smallest nonzero rate distinguishable from the data is roughly $q/\Delta t$, and noise adds to this. Smooth the signal before differentiating, or use longer intervals.

#### Moving average

A simple moving average over a window of $W$ samples smooths noise:

$$y_i = \frac{1}{W}\sum_{k=0}^{W-1} x_{i-k}$$

It assumes uniform spacing. For irregular series, resample first or use a time-based window.

#### Exponentially weighted average

$$y_i = \alpha\,x_i + (1 - \alpha)\,y_{i-1}, \qquad 0 < \alpha \le 1$$

It reacts faster than a moving average of similar smoothness and needs minimal memory, so it also runs in a PLC. For irregular spacing, derive $\alpha$ from the time step and a time constant $\tau$:

$$\alpha = 1 - e^{-\Delta t/\tau}$$

#### Outliers and spikes

Isolated spikes from electrical interference or bad reads distort aggregates. A common robust approach is a Hampel-type filter: compare each point with the median of its neighbors, and flag it if the difference exceeds a multiple of the median absolute deviation (scaled by about 1.4826 to approximate a standard deviation for normally distributed data). Flag rather than delete, and keep the original value, since an apparent spike may be a real process event.

#### Trend, seasonality, and residual

Process data often has a slow trend, a repeating pattern (daily, per shift, per batch cycle), and random variation. An additive model describes this as

$$x(t) = T(t) + S(t) + R(t)$$

where $T$ is the trend, $S$ the repeating component, and $R$ the residual. Separating them helps distinguish gradual equipment degradation (trend) from normal cyclic behavior (seasonality), and unusual events (residual).

#### Frequency-domain analysis

For vibration and similar fast signals, a Fourier transform of a block of samples reveals the frequency content. It requires uniformly sampled data at a rate meeting the Nyquist criterion, and it is typically done on high-rate captures rather than on historian data.

### Data Modeling

#### Narrow versus wide layouts

| Layout | Structure | Strengths | Limitations |
| --- | --- | --- | --- |
| **Narrow (long)** | One row per point: series ID, timestamp, value, quality | Flexible, easy to add tags, suits irregular data, compresses well | Needs pivoting to compare signals |
| **Wide** | One row per timestamp, one column per tag | Easy side-by-side analysis | Needs aligned timestamps, many nulls for irregular data, schema changes when tags change |

Historians and most time series databases use a narrow layout internally. Wide layouts suit regular, fixed sets of tags (for example, a fixed machine data record).

#### Tag naming and hierarchy

A consistent hierarchical naming scheme makes data discoverable and scriptable, for example `Site/Area/Line/Equipment/Signal`. Names should be stable, because renaming a tag can break its history unless the system keeps an alias. A stable numeric ID with a descriptive name in a dictionary is a robust approach.

#### Metadata

| Metadata item | Why it matters |
| --- | --- |
| Engineering units | Prevents unit confusion between systems |
| Range and scaling | Detects out-of-range data and interprets raw counts |
| Data type | Determines allowed aggregates and interpolation |
| Interpolation mode | Step or linear reconstruction |
| Deadband, compression, and heartbeat settings | Explains how dense the data is and what it can resolve |
| Source address and device | Traceability to the PLC variable |
| Description and owner | Human context and accountability |
| Revision history | Lets older data be interpreted with the settings in force then |

#### Cardinality

Cardinality is the number of distinct series. Tens of thousands of tags are normal in a plant, and databases handle that well. Problems appear when identifying attributes with many distinct values (for example, a unique batch ID) are stored as part of the series key instead of as ordinary columns, since the number of distinct series then grows without bound. Keep series identity stable and low in number, and store high-variability context as values or columns.

### Storage Concepts

#### Time-based partitioning

Time series databases split data into chunks by time (for example, by day or week). This makes recent data fast to write, lets old chunks be compressed or dropped cheaply, and lets queries that cover a time range skip irrelevant chunks.

#### Retention and downsampling

Raw data at full resolution is expensive to keep forever. A tiered scheme keeps raw data for a short period and aggregates for longer.

| Tier | Resolution | Illustrative retention |
| --- | --- | --- |
| Raw | As logged | 30 to 90 days |
| Medium | 1-minute aggregates | 1 to 2 years |
| Coarse | 1-hour aggregates | Many years |
| Regulated records | As required | Set by regulation and policy |

These figures are examples. The right values come from the reporting and regulatory requirements of the site. Downsampled tiers should store several aggregates per window (at least average, minimum, maximum, and count) so later analysis can reconstruct meaningful ranges. Features such as automatic downsampling and compression are product-specific, so check the documentation of the chosen database or historian.

#### Sizing

For periodic logging, the data volume per day is

$$S_{day} = \frac{N_{tags}\cdot B_{rec}\cdot 86400}{T_s}$$

where $N_{tags}$ is the number of tags, $B_{rec}$ is the stored bytes per record, and $T_s$ is the sampling period in seconds. For exception-reported data, divide by the compression ratio $CR$.

**Example**

For 500 tags sampled every 5 s at 16 bytes per point: $500 \times 17{,}280 = 8{,}640{,}000$ points per day, about 138 MB per day, or about 50 GB per year before any compression. Database compression and exception filtering commonly reduce this substantially, but the reduction depends on the data.

### Query Patterns

| Pattern | Purpose | Notes |
| --- | --- | --- |
| Latest value | Current state of a tag | Index on series and descending time |
| Range query | Points for a tag over a time window | Always bound by time |
| Aggregate by bucket | Average or max per minute, hour, or shift | Time-weight irregular data |
| As-of value | Value at a specific past instant | Last sample at or before that time |
| Event window | Data from before to after an event | Use pre- and post-event margins |
| Cross-series comparison | Compare two or more tags | Align by as-of join or resampling |
| Gap and coverage report | Find missing data | Based on heartbeat expectations |

```sql
-- As-of value: what was the level at a specific moment?
SELECT value, ts_utc
FROM   tag_log
WHERE  tag_id = 1
  AND  ts_utc <= TIMESTAMPTZ '2026-11-17 04:04:15+00'
ORDER  BY ts_utc DESC
LIMIT  1;

-- Event window: 5 minutes before and after an alarm at 04:04:19.870 UTC
SELECT ts_utc, tag_id, value, quality
FROM   tag_log
WHERE  tag_id IN (1, 2)
  AND  ts_utc BETWEEN TIMESTAMPTZ '2026-11-17 03:59:19.870+00'
                  AND TIMESTAMPTZ '2026-11-17 04:09:19.870+00'
ORDER  BY ts_utc, tag_id;
```

Window-based queries over unbounded time ranges are the main cause of slow historian queries. Always bound by time, and prefer pre-aggregated tiers for long ranges.

### Time Series Data Pipeline

```mermaid
flowchart LR
    A["Sensor or I/O"] --> B["PLC sampling and scaling"]
    B --> C["Timestamp at source and quality"]
    C --> D{"Reduction rule"}
    D -->|Periodic| E["Fixed interval record"]
    D -->|Exception| F["Deadband and heartbeat record"]
    D -->|Event| G["Event record"]
    E --> H["Buffer and transport"]
    F --> H
    G --> H
    H --> I[("Time series store")]
    I --> J["Retention and downsampling"]
    I --> K["Queries and aggregation"]
    J --> K
    K --> L["Trends, reports, analytics"]
```

Each stage can introduce error: scaling mistakes in the PLC, timestamp error at the source, information loss through reduction, delay and duplication in transport, and misinterpretation at query time. A reliable pipeline documents these choices and makes each one visible in the stored data (timestamps, quality, reason codes, sequence numbers).

### Testing and Validation

| Test | Expected result |
| --- | --- |
| Inject a known ramp or step | Stored values and timestamps match the injected signal within the stated tolerance |
| Hold a signal constant | Heartbeat records appear at the configured maximum interval |
| Disconnect a sensor | Bad-quality records appear and aggregates exclude them |
| Interrupt the data path | Buffered data arrives later with original source timestamps and no sequence gaps |
| Replay duplicate delivery | The store keeps one copy of each point |
| Counter rollover and reset | Rollover produces a correct delta, and a reset is flagged rather than summed |
| Daylight-saving transition | Reports show 23 or 25 hour days correctly, with no missing or double-counted data |
| Compare compressed and raw data | Differences stay within the compression deviation, and peaks that matter are retained |
| Aggregate cross-check | Time-weighted average matches an independent calculation on a small sample |

Keep the test records, and repeat the tests after changes to logging configuration, compression settings, or firmware.

### Troubleshooting

| Symptom | Probable causes | Checks |
| --- | --- | --- |
| Averages differ between reports | One uses an arithmetic mean of rows, another a time-weighted mean | Aggregation method and interpolation mode |
| Flat lines in trends | Stale value held past a failure, heartbeat only, bad quality ignored | Quality flags, hold limit, source signal health |
| Missing peaks | Compression or deadband too wide, sampling too slow, aliasing | Compression settings, sampling rate, raw capture |
| Totals too high by a huge amount | Counter reset treated as rollover | Plausibility limit on counter deltas |
| Events appear in the wrong order | Unsynchronized clocks or timestamps applied at the collector | Time source status, source versus ingestion time |
| Duplicate or overlapping data | Retries with at-least-once delivery, backfill overlapping live data | Unique key on series and timestamp, sequence numbers |
| Daily totals off at certain dates of the year | Daylight-saving transitions, local-time storage | UTC storage, local conversion at query time |
| Trend shape changes after a tag edit | Scaling, unit, or deadband changed without versioned metadata | Tag dictionary history |
| Slow queries | Unbounded time ranges, no time partitioning, raw data used for long ranges | Query time bounds, partitioning, downsampled tiers |
| Gaps that nobody noticed | No monitoring of data freshness | Freshness and coverage alarms on critical tags |

### Common Pitfalls

- **Averaging the rows of irregular data:** Busy periods get too much weight. Use time-weighted methods.
- **Averaging or interpolating a counter:** Use deltas with rollover handling.
- **Filling gaps silently:** The failure becomes invisible. Fill by explicit, limited, flagged rules.
- **Storing local time:** Daylight saving creates ambiguous and missing hours.
- **Using ingestion time as event time:** Latency and buffering distort sequence and duration.
- **Ignoring quality:** Bad values enter calculations as if they were real.
- **Wrong reconstruction for the storage method:** For example, stepping through data that was compressed assuming linear segments.
- **Comparing against the previous sample for a deadband:** A slow drift is never recorded.
- **Sampling too slowly:** Aliasing creates false slow behavior that cannot be removed afterward.
- **Unversioned metadata:** Changes to scaling or units make history misleading.
- **Unbounded series identity:** Embedding high-variability values in the series key creates unmanageable cardinality.
- **Treating compression as lossless:** Detail inside the deadband is gone for good.

### Best Practices Checklist

- Classify each signal (analog, state, counter, event) and set its storage, interpolation, and aggregation rules from that class.
- Store UTC source timestamps with quality for every point, and keep sequence numbers where gaps matter.
- Synchronize all clocks and monitor the time source.
- Choose sampling rates from the signal dynamics, and filter before sampling when fast noise is not wanted.
- Match deadband and compression settings to instrument noise and analysis needs, and record them in the tag metadata.
- Add a heartbeat to exception-reported signals.
- Use time-weighted aggregation for irregular data, and delta arithmetic with plausibility checks for counters.
- Report coverage with every aggregate, and keep gaps visible.
- Align series with explicit as-of or resampling rules and a maximum hold time.
- Version tag metadata, and keep a stable, low-cardinality series identity.
- Plan retention tiers, downsample with multiple aggregates, and bound all queries by time.
- Verify the pipeline with known signals, outages, rollovers, and clock changes.

**Conclusion**

Time series data fundamentals underpin every historian, trend, and production report built from PLC data. The value of a series depends on well-defined timestamps, quality indicators, and signal types, and on consistent choices for sampling, reduction, reconstruction, and aggregation. Time-weighted calculations, counter delta arithmetic, explicit gap handling, and metadata that records how the data was captured keep results correct and defensible. With these foundations in place, storage design, historian configuration, and reporting can be built on data that can be trusted.

**Related Topics**

- Data Logging Triggers and Sampling Strategies
- Data Historians and Time-Series Databases
- Tag Compression Algorithms (Deadband and Swinging Door)
- Time Synchronization with NTP and PTP
- OPC UA Historical Access and Quality Codes
- Retention, Downsampling, and Continuous Aggregates
- Totalizers, Counters, and Energy Calculations
- OEE Calculation and Downtime Analysis
- Statistical Process Control for Time Series
- Anomaly Detection and Predictive Maintenance Analytics
- Report Generation and Dashboards
- Electronic Records and Audit Trails for Regulated Data