## Trending and Data Analysis


### Overview

A **trend** is a time-ordered display of one or more process values, such as temperature, pressure, speed, current, or cycle time. **Data analysis** is the structured examination of those values to detect problems, quantify performance, and support decisions. Together they answer questions such as:

- What is the process doing right now, and what did it do in the minutes before a fault?
- Is a value slowly drifting toward a limit?
- Is the process stable and capable of meeting specification?
- Which signals move together, and which one moves first?
- Is a control loop performing well, or is it oscillating or saturated?

Trending and analysis sit on top of data collection. This content assumes values already exist in one of these places:

- **PLC memory:** live tags, ring buffers, and controller trace buffers.
- **HMI or SCADA memory:** short-term rolling buffers used by live trend displays.
- **A historian:** a time-series store that records tag, timestamp, value, and quality, usually with compression.
- **A relational database or CSV files:** tabular records that can be queried or loaded into analysis tools.

**Key Points**

- A trend is only as trustworthy as the sampling, timestamps, and quality information behind it.
- Live trends help the operator act. Historical trends and analysis help engineers understand why.
- Analysis runs in a layer separate from the control program. It can read data, but it must not become a path that writes to the control system without validation and change control.
- Every number derived from a trend (average, limit, capability) depends on a definition of the time window, the data filtering, and the method. Document all three.

### Trend Types and Data Sources

| Trend Type | Data Source | Typical Time Span | Typical Use |
| --- | --- | --- | --- |
| Real-time (rolling) trend | HMI/SCADA memory buffer fed by subscriptions or polling | Seconds to hours | Operator awareness, tuning, commissioning |
| Historical trend | Historian or SQL database | Hours to years | Investigation, shift and batch review |
| High-speed trace (scope) | Controller or engineering-tool trace buffer | Milliseconds to seconds | Fault analysis at task-cycle resolution |
| XY (scatter) trend | Historian, SQL, or cycle buffers | Per cycle or batch | Process signatures such as force versus position |
| Batch overlay trend | Historian plus batch context | Per batch | Comparing a batch to a reference ("golden") batch |
| Histogram and distribution | SQL or analysis tool | Any window | Capability, cycle-time spread |
| Spectrum (frequency domain) | High-rate captured data | Seconds | Vibration and oscillation analysis |
| Control chart | Aggregated subgroups or individual values | Shifts to weeks | Statistical process control |

Examples of controller trace features (capabilities and limits vary by product and version, so verify against current documentation): TIA Portal Trace for Siemens controllers, trend and trace functions in Studio 5000 Logix Designer, TwinCAT Scope View for Beckhoff, and the trace function in CODESYS.

### Trending Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 310" role="img" aria-label="Trending and analysis architecture (svg_diagram)" font-family="Arial, Helvetica, sans-serif">
<title>Trending and Analysis Architecture (svg_diagram)</title>
<rect width="1000" height="310" fill="#ffffff" />
<text x="500" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="#12233f">Trending and Analysis Architecture (svg_diagram)</text>
<rect x="20" y="105" width="140" height="100" rx="8" fill="#eef3fb" stroke="#2b4a7a" stroke-width="2" />
<text x="90" y="140" text-anchor="middle" font-size="14" font-weight="bold" fill="#12233f">PLC</text>
<text x="90" y="162" text-anchor="middle" font-size="12" fill="#12233f">Live tags, ring buffers,</text>
<text x="90" y="178" text-anchor="middle" font-size="12" fill="#12233f">trace buffer</text>
<rect x="260" y="45" width="190" height="60" rx="8" fill="#e8f5e9" stroke="#2e6b3a" stroke-width="2" />
<text x="355" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">Live trend</text>
<text x="355" y="90" text-anchor="middle" font-size="12" fill="#12233f">HMI/SCADA rolling buffer</text>
<rect x="260" y="125" width="190" height="75" rx="8" fill="#e8f5e9" stroke="#2e6b3a" stroke-width="2" />
<text x="355" y="150" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">Collector / gateway</text>
<text x="355" y="170" text-anchor="middle" font-size="12" fill="#12233f">Deadband, compression,</text>
<text x="355" y="186" text-anchor="middle" font-size="12" fill="#12233f">store-and-forward</text>
<rect x="260" y="220" width="190" height="60" rx="8" fill="#e8f5e9" stroke="#2e6b3a" stroke-width="2" />
<text x="355" y="245" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">PLC trace / scope</text>
<text x="355" y="265" text-anchor="middle" font-size="12" fill="#12233f">Engineering tool, triggered</text>
<rect x="540" y="125" width="170" height="75" rx="8" fill="#fff4e0" stroke="#a66a00" stroke-width="2" />
<text x="625" y="150" text-anchor="middle" font-size="14" font-weight="bold" fill="#12233f">Historian / SQL</text>
<text x="625" y="170" text-anchor="middle" font-size="12" fill="#12233f">Time, value, quality;</text>
<text x="625" y="186" text-anchor="middle" font-size="12" fill="#12233f">aggregates</text>
<rect x="800" y="45" width="180" height="60" rx="8" fill="#f3e8ff" stroke="#6a3fa0" stroke-width="2" />
<text x="890" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">Trend viewers</text>
<text x="890" y="90" text-anchor="middle" font-size="12" fill="#12233f">Pens, zoom, cursors</text>
<rect x="800" y="125" width="180" height="75" rx="8" fill="#f3e8ff" stroke="#6a3fa0" stroke-width="2" />
<text x="890" y="150" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">Analytics</text>
<text x="890" y="170" text-anchor="middle" font-size="12" fill="#12233f">SPC, drift, correlation,</text>
<text x="890" y="186" text-anchor="middle" font-size="12" fill="#12233f">loop performance</text>
<rect x="800" y="220" width="180" height="60" rx="8" fill="#f3e8ff" stroke="#6a3fa0" stroke-width="2" />
<text x="890" y="245" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">Dashboards / reports</text>
<text x="890" y="265" text-anchor="middle" font-size="12" fill="#12233f">KPIs, alerts</text>
<line x1="162" y1="130" x2="258" y2="80" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrTrend)" />
<line x1="162" y1="155" x2="258" y2="160" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrTrend)" />
<line x1="162" y1="180" x2="258" y2="248" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrTrend)" />
<line x1="452" y1="162" x2="538" y2="162" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrTrend)" />
<line x1="712" y1="140" x2="798" y2="85" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrTrend)" />
<line x1="712" y1="162" x2="798" y2="162" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrTrend)" />
<line x1="712" y1="185" x2="798" y2="245" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrTrend)" />
<text x="500" y="298" text-anchor="middle" font-size="13" font-style="italic" fill="#12233f">Analysis reads recorded data. It never sits in the control path.</text>
</svg>

### Sampling Fundamentals

#### Sampling Rate and the Nyquist Criterion

To represent a signal containing frequency components up to $f_{max}$ without aliasing, the sampling frequency must satisfy the Nyquist criterion:

$$f_s \geq 2 f_{max}$$

In practice, sampling is set well above this minimum so that the waveform shape is visible, not only its frequency.

A rule of thumb for process trends is to record at least 5 to 10 samples per dominant time constant or per period of the fastest oscillation of interest [Inference]. The right value depends on the application.

**Example**

| Signal | Dominant Dynamics | Reasonable Logging Interval |
| --- | --- | --- |
| Oven zone temperature | Time constant $\tau \approx 60$ s | 6 to 12 s |
| Tank level | Slow, minutes | 5 to 30 s |
| Flow control loop | $\tau \approx 2$ s | 0.2 to 0.4 s |
| Motor current during a press stroke | Events of tens of milliseconds | 1 to 5 ms (use a controller trace) |

#### Aliasing

If a signal is sampled below twice its highest frequency, the energy folds into a false lower frequency. The apparent (alias) frequency is:

$$f_a = |f - k f_s|$$

where $k$ is the integer that brings $f_a$ into the range 0 to $f_s/2$.

**Example**

A 60 Hz vibration sampled at $f_s = 50$ Hz appears as a 10 Hz signal ($k = 1$, $f_a = |60 - 50| = 10$ Hz). An analyst looking at this trend would draw wrong conclusions. The remedy is a higher sampling rate or an analog or digital anti-aliasing filter ahead of the sampler.

#### Timing Quality and Timestamps

- **Jitter:** a sampling task that runs inside a non-deterministic context (for example a general-purpose operating system, an HMI polling cycle, or a loaded network) produces irregular intervals. Analysis that assumes uniform spacing (filters, FFT, regression on index) then gives distorted results.
- **Event time versus arrival time:** record the time the value was sampled at the source when it matters, not the time it arrived at the database.
- **Clock synchronization:** controllers should be synchronized by NTP or PTP so that trends from different machines align.
- **UTC storage:** store timestamps in UTC to avoid duplicated or missing hours at daylight-saving changes, and convert only for display.
- **Time-base consistency:** when overlaying signals from different sources, confirm they share the same clock and resolution.

### Recording Strategies and Compression

#### Strategy Comparison

| Strategy | Record When | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Periodic (fixed interval) | Every $T_s$ | Simple, uniform spacing, best for spectral and filter analysis | Wastes storage on flat signals, can miss fast events between samples |
| On change with deadband | Value moves by more than a threshold from the last stored value | Efficient for slow signals | Irregular spacing, small changes are hidden, needs time-weighted statistics |
| Deadband plus heartbeat | As above, plus a maximum time between records | Distinguishes "unchanged" from "not logging" | Slightly more data |
| Compression algorithms (for example swinging door) | When a straight-line fit breaks | High reduction with a bounded interpolation error | Reconstructed values are interpolated, not measured |
| Event or triggered capture | On a trigger, with pre- and post-trigger data | Captures the interesting window at high rate | Needs a defined trigger and buffer |

#### Deadband Logic

For on-change recording, a sample is stored when it differs from the last stored value by more than a threshold $\Delta$:

$$|x_n - x_{last}| > \Delta$$

Choose $\Delta$ relative to sensor noise and process significance. A deadband smaller than the noise records the noise. A deadband larger than the changes of interest hides them.

#### Swinging-Door Compression

Swinging-door compression is a common historian algorithm. It keeps a "door" of upper and lower slope bounds around the last stored point, with a half-width equal to the compression deviation $E$. Each new sample narrows the allowed slope range. When a sample falls outside the allowed range, the previous sample is stored, and a new door starts there. The result is a set of stored points connected by straight lines such that the lines stay within $\pm E$ of the points that were discarded.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 340" role="img" aria-label="Raw samples versus compressed stored points (svg_diagram)" font-family="Arial, Helvetica, sans-serif">
<title>Raw Samples Versus Compressed Stored Points (svg_diagram)</title>
<rect width="1000" height="340" fill="#ffffff" />
<text x="500" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="#12233f">Raw Samples Versus Compressed Stored Points (svg_diagram)</text>
<line x1="70" y1="50" x2="70" y2="270" stroke="#12233f" stroke-width="2" />
<line x1="70" y1="270" x2="950" y2="270" stroke="#12233f" stroke-width="2" />
<text x="40" y="160" text-anchor="middle" font-size="12" fill="#12233f" transform="rotate(-90 40 160)">Value</text>
<text x="510" y="295" text-anchor="middle" font-size="12" fill="#12233f">Time</text>
<rect x="460" y="102" width="180" height="20" fill="#cfe3ff" fill-opacity="0.6" stroke="#2b4a7a" stroke-dasharray="5,4" />
<text x="550" y="96" text-anchor="middle" font-size="11" fill="#12233f">deadband band (+/- E)</text>
<polyline points="100,200 160,198 220,202 280,199 340,170 400,140 460,112 520,110 580,113 640,111 700,140 760,170 820,200 880,201" fill="none" stroke="#999999" stroke-width="1.5" />
<g fill="#999999">
<circle cx="100" cy="200" r="3" /><circle cx="160" cy="198" r="3" /><circle cx="220" cy="202" r="3" /><circle cx="280" cy="199" r="3" /><circle cx="340" cy="170" r="3" /><circle cx="400" cy="140" r="3" /><circle cx="460" cy="112" r="3" /><circle cx="520" cy="110" r="3" /><circle cx="580" cy="113" r="3" /><circle cx="640" cy="111" r="3" /><circle cx="700" cy="140" r="3" /><circle cx="760" cy="170" r="3" /><circle cx="820" cy="200" r="3" /><circle cx="880" cy="201" r="3" />
</g>
<polyline points="100,200 280,199 460,112 640,111 820,200 880,201" fill="none" stroke="#2b4a7a" stroke-width="2.5" />
<g fill="#2b4a7a">
<circle cx="100" cy="200" r="6" /><circle cx="280" cy="199" r="6" /><circle cx="460" cy="112" r="6" /><circle cx="640" cy="111" r="6" /><circle cx="820" cy="200" r="6" /><circle cx="880" cy="201" r="6" />
</g>
<circle cx="150" cy="318" r="3" fill="#999999" />
<text x="162" y="322" font-size="12" fill="#12233f">Raw samples (14)</text>
<circle cx="360" cy="318" r="6" fill="#2b4a7a" />
<text x="374" y="322" font-size="12" fill="#12233f">Stored points (6), joined by interpolation</text>
<text x="700" y="322" font-size="12" fill="#12233f">Compression ratio about 2.3 : 1</text>
</svg>

The compression ratio is:

$$CR = \frac{N_{raw}}{N_{stored}}$$

In the illustration, $CR = 14 / 6 \approx 2.33$. Real ratios depend on the signal and on $E$, and noisy signals compress poorly.

**Key Points**

- Compression is lossy. Reconstructed values between stored points are interpolated, not measured.
- Choose $E$ from sensor accuracy and the smallest change the analysis must resolve.
- Compression can hide high-frequency oscillation. Record loops being diagnosed uncompressed, or capture them with a controller trace.

#### Interpolation and Retrieval Modes

When a client requests data, a historian can return raw stored values or computed values.

| Mode | Meaning | Use |
| --- | --- | --- |
| Raw | The stored points, as recorded | Detailed inspection, exports |
| Interpolated | Values at regular intervals, interpolated between stored points | Charts, resampling to a common time base |
| Average / time-weighted average | Mean over each interval, weighted by how long each value was held | Trends, reports |
| Minimum, maximum | Extremes per interval | Envelope display, limit checks |
| Count | Number of stored values per interval | Data coverage |
| Start / end | First or last value in the interval | Counters, totals |

Standardized historian interfaces (for example OPC UA Historical Access) define aggregates such as Interpolative, Average, TimeAverage, Minimum, Maximum, and Count. The exact set a server supports varies.

#### Step Versus Linear Interpolation

- **Continuous analog values** (temperature, pressure) are normally drawn with linear interpolation.
- **Discrete or state values** (run/stop, mode, recipe step) must be drawn as steps. A sloped line between "0" and "1" misrepresents a signal that has no values in between.
- Values recorded on change are conceptually held until the next record, so step interpolation reproduces what the PLC actually saw.

#### Time-Weighted Average

When samples are irregularly spaced (as with deadband or compression), a plain average over-represents periods with many records. The time-weighted average holds each value for its duration:

$$\bar{x}_{tw} = \frac{\sum_{i} x_i \,\Delta t_i}{\sum_{i} \Delta t_i}$$

where $x_i$ is held for $\Delta t_i$ until the next record.

**Example**

A temperature is 70 °C for 50 minutes (one stored point) and 80 °C for 10 minutes (ten stored points, one per minute). The plain average of 11 points is $(70 + 10 \cdot 80)/11 \approx 79.1$ °C. The time-weighted average is $(70 \cdot 50 + 80 \cdot 10)/60 \approx 71.7$ °C, which matches what the process experienced.

### PLC-Side Trend Support

Trend data often needs preparation in the controller, because only the controller sees every scan. The patterns below are vendor-neutral Structured Text. Data types such as `LREAL`, `R_TRIG`, and `TON` are standard in IEC 61131-3, but support differs by platform, so adapt them to the target.

#### Fixed-Size Trend Buffer (Ring Buffer)

A ring buffer holds the most recent samples, so an HMI can read the array and plot it, or so a fault can freeze the history leading up to it. Drive the `Sample` input from a periodic pulse generated in a cyclic task, so that the sample interval is constant.

```iecst
FUNCTION_BLOCK FB_TrendBuffer
VAR_INPUT
    Value  : REAL;
    Sample : BOOL;      // rising edge captures one sample
    Reset  : BOOL;
END_VAR
VAR_OUTPUT
    Count  : INT;       // number of valid samples, 0..300
    Newest : INT;       // array index of the most recent sample
END_VAR
VAR
    Data       : ARRAY[0..299] OF REAL;
    Head       : INT := 0;       // next write index
    SampleEdge : R_TRIG;
END_VAR

SampleEdge(CLK := Sample);

IF Reset THEN
    Head  := 0;
    Count := 0;
END_IF

IF SampleEdge.Q THEN
    Data[Head] := Value;
    Head := (Head + 1) MOD 300;
    IF Count < 300 THEN
        Count := Count + 1;
    END_IF
END_IF

Newest := (Head + 299) MOD 300;
```

To freeze the history on a fault, stop calling the sample input (or latch a `Frozen` flag) when the fault rises, and keep recording for a defined post-trigger count so that the buffer holds both pre-fault and post-fault data.

#### Exponential Moving Average (First-Order Filter)

The exponential moving average smooths noise with one stored value:

$$y_k = \alpha x_k + (1 - \alpha) y_{k-1} \qquad \alpha = \frac{T_s}{\tau + T_s}$$

where $T_s$ is the execution interval and $\tau$ is the filter time constant. The filter approximates a first-order low-pass filter. A larger $\tau$ gives a smoother but slower response.

```iecst
FUNCTION_BLOCK FB_Ema
VAR_INPUT
    x     : REAL;
    TauS  : REAL;       // filter time constant, seconds
    TsS   : REAL;       // execution interval, seconds
    Reset : BOOL;
END_VAR
VAR_OUTPUT
    y     : REAL;
END_VAR
VAR
    Alpha : REAL;
    Init  : BOOL := FALSE;
END_VAR

IF (TauS + TsS) > 0.0 THEN
    Alpha := TsS / (TauS + TsS);
ELSE
    Alpha := 1.0;
END_IF

IF Reset OR (NOT Init) THEN
    y    := x;
    Init := TRUE;
ELSE
    y := y + Alpha * (x - y);
END_IF
```

Filtering a trend for display is acceptable. Filtering a signal before recording it removes information that cannot be recovered, so record the raw value as well when the signal is used for diagnosis.

#### Running Statistics (Welford's Method)

Welford's online algorithm computes the mean and variance one sample at a time without storing the samples and with better numerical behavior than accumulating $\sum x$ and $\sum x^2$:

$$M_k = M_{k-1} + \frac{x_k - M_{k-1}}{k} \qquad S_k = S_{k-1} + (x_k - M_{k-1})(x_k - M_k)$$



$$s^2 = \frac{S_n}{n - 1}$$

```iecst
FUNCTION_BLOCK FB_RunningStats
VAR_INPUT
    x      : REAL;
    Update : BOOL;      // rising edge adds one sample
    Reset  : BOOL;
END_VAR
VAR_OUTPUT
    N      : UDINT;
    Mean   : REAL;
    StdDev : REAL;
    MinVal : REAL;
    MaxVal : REAL;
END_VAR
VAR
    MeanL   : LREAL;
    M2      : LREAL;
    Delta   : LREAL;
    UpdEdge : R_TRIG;
END_VAR

UpdEdge(CLK := Update);

IF Reset THEN
    N := 0;  MeanL := 0.0;  M2 := 0.0;
    Mean := 0.0;  StdDev := 0.0;  MinVal := 0.0;  MaxVal := 0.0;
ELSIF UpdEdge.Q THEN
    N     := N + 1;
    Delta := REAL_TO_LREAL(x) - MeanL;
    MeanL := MeanL + Delta / UDINT_TO_LREAL(N);
    M2    := M2 + Delta * (REAL_TO_LREAL(x) - MeanL);
    Mean  := LREAL_TO_REAL(MeanL);
    IF N = 1 THEN
        MinVal := x;  MaxVal := x;
    ELSE
        IF x < MinVal THEN MinVal := x; END_IF
        IF x > MaxVal THEN MaxVal := x; END_IF
        StdDev := LREAL_TO_REAL(SQRT(M2 / UDINT_TO_LREAL(N - 1)));
    END_IF
END_IF
```

Use this block per shift, per batch, or per subgroup, resetting it at the boundary and publishing the results (count, mean, standard deviation, minimum, maximum) to the data layer. If the target does not support `LREAL`, use `REAL` with reduced precision on long runs.

#### Deadband and Heartbeat Trigger

```iecst
FUNCTION_BLOCK FB_DeadbandTrigger
VAR_INPUT
    Value      : REAL;
    Deadband   : REAL;      // engineering units
    HeartbeatT : TIME;      // maximum time between records
END_VAR
VAR_OUTPUT
    LogNow     : BOOL;      // one-scan pulse
END_VAR
VAR
    LastLogged : REAL;
    Started    : BOOL := FALSE;
    HbTimer    : TON;
END_VAR

LogNow := FALSE;

IF NOT Started THEN
    LogNow := TRUE;
ELSIF (ABS(Value - LastLogged) > Deadband) OR HbTimer.Q THEN
    LogNow := TRUE;
END_IF

IF LogNow THEN
    LastLogged := Value;
    Started    := TRUE;
END_IF

// The timer is released on the scan that logs, which restarts the heartbeat period.
HbTimer(IN := Started AND (NOT LogNow), PT := HeartbeatT);
```

The heartbeat guarantees a record at least every `HeartbeatT`, so a flat line in the historian means "value unchanged" instead of "logging stopped".

**Key Points**

- Keep trend and statistics logic in a low-priority or periodic task so it never lengthens the scan of time-critical logic.
- Publish prepared values (for example the ring buffer array, shift statistics) in a structure the HMI or gateway can read in one request.
- Raise an alarm when a buffer overflows or a sample task overruns, because lost samples would otherwise go unnoticed.

### Trend Display Design

#### Layout Guidance

- **Choose a time span that fits the question.** A 2-minute view for tuning, an 8-hour view for a shift, a multi-day view for drift.
- **Use fixed engineering ranges** for important pens. Autoscaling hides small but real changes by making them look like noise, and it makes two screens of the same signal look different.
- **Group signals with related units** on the same chart and axis. Use separate stacked charts (shared time axis) when ranges differ greatly, instead of squeezing everything onto one axis.
- **Show context:** setpoint, high and low limits, alarm thresholds, and mode or state changes on the same time axis.
- **Mark events:** alarms, operator actions, recipe changes, and batch phase boundaries make a trend explainable.
- **Provide cursors and tooltips** that show the exact value, quality, and timestamp.
- **Indicate stale or bad data.** Draw gaps for bad quality or missing data instead of connecting across them, and show a visible "data not updating" indication on live trends.
- **Do not rely on color alone.** Vary line style or add labels so that grayscale and color-blind readers can distinguish pens.
- **Limit the number of pens.** Beyond roughly four to six on a single chart, readability falls quickly [Inference].
- **Follow site HMI standards.** Guidance such as ISA-101 recommends restrained use of color and consistent conventions.

#### Rendering Large Data Sets

A screen is a few thousand pixels wide, so plotting millions of points wastes effort and can hide peaks if the renderer drops points.

| Technique | Description | Result |
| --- | --- | --- |
| Min/max decimation | For each pixel column or time bucket, plot the minimum and maximum | Preserves peaks and valleys |
| Averaging | Plot bucket averages | Smooth but hides spikes |
| Pre-aggregation | Query the historian's aggregates or a rollup table at the zoom level | Fast, bounded data volume |
| Level-of-detail zoom | Show coarse data at wide spans and raw data when zoomed in | Responsive interaction |

A useful target is about two points (minimum and maximum) per horizontal pixel at most. When the user zooms in, request raw or finer aggregates for the visible window only.

#### XY and Cycle Signature Trends

Plotting one variable against another (for example force against position, pressure against volume, current against time-in-cycle) reveals behavior that time-based plots obscure. A reference envelope with upper and lower bounds is drawn, and each cycle's curve is checked for staying inside. Capture the curve at a fixed position or time step so that cycles can be compared point by point.

### Data Quality and Preparation

Analysis results are only as good as the cleaning step before them. Typical problems and handling:

| Problem | Symptom in Data | Handling |
| --- | --- | --- |
| Bad or uncertain quality | Value flagged bad, uncertain, or substitute | Exclude from statistics, show as a gap, and report the exclusion count |
| Communication loss | Flat line, repeated stale value, or a gap | Use a heartbeat or counter to detect stale values, and mark them |
| Spikes | Single sample far from neighbors | Detect with a robust rule (see below) and flag, not silently delete |
| Flatline (stuck sensor) | Zero variance over a long window | Alarm on variance below a floor for a time window |
| Sensor saturation | Value pinned at range limit | Flag samples at 0 % or 100 % of range |
| Wrong units or scaling | Step change after a configuration change | Keep a configuration history, and convert to consistent units |
| Counter reset or rollover | Negative deltas | Detect resets and treat them explicitly |
| Duplicate timestamps | Two records with the same time | De-duplicate with a documented rule |
| Out-of-order records | Time not monotonic | Sort by event timestamp |
| Non-steady-state periods | Startup, shutdown, grade changes | Exclude by a state or mode signal before computing process statistics |

**Key Points**

- Never delete suspicious data without recording that it was removed and why. Add a flag column.
- Gap filling by interpolation is acceptable for display. For statistics, limit the maximum gap length that may be filled, and disclose it.
- "No data" and "zero" are different results and must be shown differently.
- Filter to steady-state operation before computing capability or baselines, because transients inflate variation.

### Descriptive Statistics

For $n$ samples $x_1 \dots x_n$:

$$\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i \qquad s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar{x})^2}$$

The factor $n-1$ (Bessel's correction) is used when the standard deviation is estimated from a sample.

| Measure | Purpose | Notes |
| --- | --- | --- |
| Mean | Central value | Affected by outliers |
| Median | Central value that resists outliers | Preferred for skewed data such as cycle times |
| Standard deviation | Spread | Use consistently with the sampling interval and window |
| Range (max minus min) | Extremes | Sensitive to single spikes |
| Percentiles (for example P5, P50, P95) | Distribution shape | Good for cycle-time commitments |
| Coefficient of variation | Relative spread $s / \bar{x}$ | Compares signals with different magnitudes |
| Rate of change | Speed of drift or ramp | $\dfrac{x_k - x_{k-1}}{\Delta t}$ with a stated time base |

#### Moving Average

A simple moving average over $N$ samples smooths noise:

$$\bar{x}_k = \frac{1}{N}\sum_{i=0}^{N-1} x_{k-i}$$

It lags the signal by about $(N-1)/2$ samples. Use a centered window for offline analysis, where no real-time constraint applies, to avoid lag.

#### Outlier Detection

The z-score expresses how many standard deviations a point is from the mean:

$$z = \frac{x - \mu}{\sigma}$$

A common screening threshold is $|z| > 3$, but the mean and standard deviation are themselves distorted by outliers. A more robust alternative is the modified z-score based on the median $\tilde{x}$ and the median absolute deviation $MAD$:

$$M = \frac{0.6745\,(x - \tilde{x})}{MAD} \qquad MAD = \text{median}(|x_i - \tilde{x}|)$$

A common threshold is $|M| > 3.5$. Flagged points are candidates for review, since a real process event can also look like an outlier.

### Statistical Process Control

Statistical process control (SPC) separates normal variation from signals that indicate a change in the process, using control limits computed from the process's own history. Control limits are not specification limits. They describe what the process does, while specification limits describe what the customer requires.

#### Control Charts

| Chart | Data | Plots |
| --- | --- | --- |
| Individuals and moving range (I-MR) | One measurement at a time (for example one per batch) | Each value and the moving range between consecutive values |
| X-bar and R | Subgroups of $n$ (typically 2 to 10) | Subgroup mean and subgroup range |
| X-bar and S | Larger subgroups | Subgroup mean and standard deviation |
| EWMA | Any, sensitive to small shifts | Exponentially weighted average |
| CUSUM | Any, sensitive to small sustained shifts | Cumulative sum of deviations from target |

**X-bar and R limits**, with grand mean $\bar{\bar{x}}$ and average range $\bar{R}$:

$$UCL_{\bar{x}} = \bar{\bar{x}} + A_2 \bar{R} \qquad LCL_{\bar{x}} = \bar{\bar{x}} - A_2 \bar{R}$$



$$UCL_R = D_4 \bar{R} \qquad LCL_R = D_3 \bar{R}$$

| Subgroup size $n$ | $A_2$ | $D_3$ | $D_4$ | $d_2$ |
| --- | --- | --- | --- | --- |
| 2 | 1.880 | 0 | 3.267 | 1.128 |
| 3 | 1.023 | 0 | 2.574 | 1.693 |
| 4 | 0.729 | 0 | 2.282 | 2.059 |
| 5 | 0.577 | 0 | 2.114 | 2.326 |

**Individuals chart limits**, with the average moving range $\overline{MR}$ of consecutive values (using $d_2 = 1.128$ for $n=2$, so $3/d_2 \approx 2.66$):

$$UCL = \bar{x} + 2.66\,\overline{MR} \qquad LCL = \bar{x} - 2.66\,\overline{MR}$$

**EWMA statistic**, with smoothing weight $0 < \lambda \le 1$ and starting value equal to the target:

$$z_k = \lambda x_k + (1 - \lambda) z_{k-1}$$

**One-sided tabular CUSUM**, for target $\mu_0$, reference value $K$ (often about half the shift to detect, such as $0.5\sigma$), and decision interval $H$ (often about $4\sigma$ to $5\sigma$):

$$C_k^{+} = \max\left(0,\ C_{k-1}^{+} + x_k - (\mu_0 + K)\right)$$



$$C_k^{-} = \max\left(0,\ C_{k-1}^{-} + (\mu_0 - K) - x_k\right)$$

A signal occurs when $C_k^{+}$ or $C_k^{-}$ exceeds $H$.

**Example**

A filling process is sampled in subgroups of $n = 5$ with $\bar{\bar{x}} = 50.0$ g and $\bar{R} = 2.0$ g:

$$UCL_{\bar{x}} = 50.0 + 0.577 \cdot 2.0 = 51.154 \text{ g} \qquad LCL_{\bar{x}} = 50.0 - 0.577 \cdot 2.0 = 48.846 \text{ g}$$



$$UCL_R = 2.114 \cdot 2.0 = 4.228 \text{ g} \qquad LCL_R = 0 \cdot 2.0 = 0 \text{ g}$$

#### Out-of-Control Signals

Common detection rules (Western Electric style) applied relative to the center line and $\sigma$ zones:

1. One point beyond 3σ from the center line.
2. Two of three consecutive points beyond 2σ on the same side.
3. Four of five consecutive points beyond 1σ on the same side.
4. Eight consecutive points on the same side of the center line.

Applying many rules at once increases false alarms, so select the rule set deliberately.

#### Process Capability

Capability compares the process spread with the specification limits. For mean $\mu$, standard deviation $\sigma$, upper specification limit $USL$, and lower specification limit $LSL$:

$$C_p = \frac{USL - LSL}{6\sigma} \qquad C_{pk} = \min\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

$C_p$ measures potential capability if the process were centered, and $C_{pk}$ penalizes off-center operation. These indices assume a stable process with approximately normal data, so confirm stability on a control chart first.

**Example**

For $LSL = 48.0$, $USL = 52.0$, $\mu = 50.4$, and $\sigma = 0.6$:

$$C_p = \frac{52.0 - 48.0}{6 \cdot 0.6} \approx 1.11 \qquad C_{pk} = \min\left(\frac{52.0 - 50.4}{1.8},\ \frac{50.4 - 48.0}{1.8}\right) = \min(0.89,\ 1.33) = 0.89$$

The process has enough spread to fit, but it runs off-center, so $C_{pk}$ is lower than $C_p$. Required target values for $C_{pk}$ depend on the customer or industry.

**Key Points**

- High-rate process data is usually autocorrelated (each sample resembles the previous one), which violates the independence assumption of standard control charts and makes limits too narrow. Use rational subgrouping (samples spaced far enough apart), charts on residuals, or charts such as EWMA designed for correlated data.
- Compute limits from a period of known stable operation, not from a period containing the problem.
- Recalculate limits only for a documented reason (such as a verified process change), not to make an alarm disappear.

### Drift Detection and Predictive Trending

Many failures announce themselves as slow trends: bearing temperature rising, motor current creeping up, cycle time lengthening, pressure drop across a filter increasing.

#### Linear Trend and Time to Limit

Fit a straight line $x = \alpha + \beta t$ by least squares over a window:

$$\beta = \frac{\sum_{i}(t_i - \bar{t})(x_i - \bar{x})}{\sum_{i}(t_i - \bar{t})^2} \qquad \alpha = \bar{x} - \beta \bar{t}$$

If the trend is rising toward a limit $L$, the estimated time at which the limit is reached is:

$$t_{limit} = \frac{L - \alpha}{\beta}$$

**Example**

A motor winding temperature is currently 72 °C, rising at $\beta = 0.35$ °C/day, with an alarm limit of 85 °C:

$$\Delta t = \frac{85 - 72}{0.35} \approx 37 \text{ days}$$

This extrapolation assumes the trend continues linearly. Real degradation is often nonlinear, and load or ambient temperature changes can mimic drift, so [Inference] treat it as an early-warning estimate to schedule inspection, not a guarantee. Normalizing the signal for load or ambient conditions (for example analyzing temperature rise above ambient at a given load) removes much of that confounding.

#### Practical Drift Indicators

| Indicator | What It Reveals |
| --- | --- |
| Slope of a rolling regression | Direction and rate of drift |
| Rolling median of cycle time | Slow wear without the effect of single slow cycles |
| Ratio of actual to baseline value at equal conditions | Efficiency loss (for example specific energy per unit) |
| CUSUM or EWMA signal | Small sustained shifts that a Shewhart chart misses |
| Rising variance | Developing instability or looseness |
| Count of resets, retries, or micro-stops per hour | Degradation that does not yet cause a fault |

### Control Loop Performance Analysis

A control loop's trends (setpoint SP, process variable PV, controller output OP, and mode) show whether the loop is working. A loop in poor condition can still hold the average value, so statistics alone are insufficient.

| Observation | Probable Meaning | Follow-Up |
| --- | --- | --- |
| PV oscillates at a steady period with OP also oscillating | Loop tuned too aggressively, or an interacting loop | Check gain and integral time, and look for coupling |
| PV square-wave with OP triangular-wave (stick-slip pattern) | Valve stiction (friction in the actuator) | Check valve with a controlled step test and inspect the actuator |
| OP pinned at 0 % or 100 % | Actuator saturation, undersized equipment, or an unreachable setpoint | Check sizing, limits, and anti-windup behavior |
| Controller in manual much of the time | Operators do not trust the loop | Review tuning and instrumentation |
| Slow return to setpoint after a disturbance | Detuned loop | Retune |
| PV noise dominates | Sensor noise or an inadequate filter | Check instrument and filtering |

Typical loop metrics:

$$IAE = \int_{0}^{T} |e(t)|\,dt \approx \sum_{k} |e_k|\,\Delta t \qquad ISE = \int_{0}^{T} e(t)^2\,dt \approx \sum_{k} e_k^2\,\Delta t$$

where $e = SP - PV$. IAE weights all error equally, and ISE penalizes large errors more. Compare values over equal periods and similar operating conditions.

Other useful loop indicators are the fraction of time in automatic mode, the fraction of time the output is saturated, the standard deviation of PV, and the number of valve reversals per hour. Record loop signals at a rate fast enough to see the oscillation (several samples per oscillation period) and without compression that hides it.

### Correlation and Root-Cause Analysis

#### Pearson Correlation

For two time-aligned signals $x$ and $y$:

$$r = \frac{\sum_{i}(x_i - \bar{x})(y_i - \bar{y})}{\sqrt{\sum_{i}(x_i - \bar{x})^2\ \sum_{i}(y_i - \bar{y})^2}}$$

$r$ ranges from $-1$ to $1$. Values near $\pm 1$ indicate a strong linear relationship.

#### Cross-Correlation and Lag

Process signals often relate with a delay (a change in a heater output appears in temperature later). The lagged correlation at shift $k$ samples is:

$$r_{xy}(k) = \frac{\sum_{i}(x_i - \bar{x})(y_{i+k} - \bar{y})}{\sqrt{\sum_{i}(x_i - \bar{x})^2\ \sum_{i}(y_i - \bar{y})^2}}$$

The lag at which $|r_{xy}(k)|$ peaks estimates the delay between cause and effect, and the sign of the lag indicates which signal leads.

**Key Points**

- Correlation does not prove causation. Two signals can both respond to a third (a shared disturbance, a shift change, a recipe change).
- Time-series data is autocorrelated, so apparent correlations between two trending signals can be spurious. Analyze changes (differences) or detrended data when assessing relationships.
- Both signals must be on the same clock and resampled to a common interval before correlating.
- Use trend overlays with alarm and event markers first. Many root causes are visible as a sequence on a single time axis.

### Frequency-Domain Analysis

A trend that looks erratic in time can show a clear periodic component in frequency. The discrete Fourier transform gives the amplitude at each frequency:

$$X_m = \sum_{k=0}^{N-1} x_k\, e^{-j 2\pi m k / N}$$

with frequency resolution:

$$\Delta f = \frac{f_s}{N}$$

The highest representable frequency is $f_s/2$. Typical uses are finding oscillation frequencies in loops, locating vibration components such as rotation speed harmonics, and detecting mains interference. Remove the mean (and any trend) before the transform, use a window function (such as Hann) to reduce leakage, and sample uniformly.

### SQL Examples for Trend Analysis

The examples use PostgreSQL syntax and assume these tables. Equivalent constructs exist in other engines.

```sql
-- Narrow time-series table: one row per tag sample
-- process_value(tag_id INT, ts TIMESTAMPTZ, value DOUBLE PRECISION, quality SMALLINT)
--   quality = 192 means Good (OPC DA convention)
-- production_event(equipment_id INT, event_ts TIMESTAMPTZ, cycle_time_ms INT, ...)
```

All user-supplied values should be passed as query parameters, not concatenated into the SQL string.

#### Downsampling with Minimum, Maximum, and Average

Returning all three preserves peaks when charting wide time spans. `date_bin` requires PostgreSQL 14 or later. On older versions, use `date_trunc`.

```sql
SELECT date_bin(INTERVAL '1 minute', ts, TIMESTAMPTZ '2026-01-01 00:00:00+00') AS bucket,
       MIN(value) AS min_value,
       AVG(value) AS avg_value,
       MAX(value) AS max_value,
       COUNT(*)   AS samples
FROM process_value
WHERE tag_id = 101
  AND quality = 192
  AND ts >= TIMESTAMPTZ '2026-11-17 06:00:00+00'
  AND ts <  TIMESTAMPTZ '2026-11-17 14:00:00+00'
GROUP BY bucket
ORDER BY bucket;
```

#### Showing Gaps Instead of Hiding Them

A bucket with no data should appear as empty (NULL), not be skipped, so that the chart shows a break.

```sql
SELECT g.bucket, d.avg_value
FROM generate_series(TIMESTAMPTZ '2026-11-17 06:00:00+00',
                     TIMESTAMPTZ '2026-11-17 13:59:00+00',
                     INTERVAL '1 minute') AS g(bucket)
LEFT JOIN (
    SELECT date_trunc('minute', ts) AS bucket, AVG(value) AS avg_value
    FROM process_value
    WHERE tag_id = 101 AND quality = 192
      AND ts >= TIMESTAMPTZ '2026-11-17 06:00:00+00'
      AND ts <  TIMESTAMPTZ '2026-11-17 14:00:00+00'
    GROUP BY 1
) d ON d.bucket = g.bucket
ORDER BY g.bucket;
```

#### Rolling Mean, Standard Deviation, and Z-Score

```sql
WITH w AS (
    SELECT ts, value,
           AVG(value)         OVER win AS mov_avg,
           STDDEV_SAMP(value) OVER win AS mov_std
    FROM process_value
    WHERE tag_id = 101 AND quality = 192
      AND ts >= TIMESTAMPTZ '2026-11-17 06:00:00+00'
      AND ts <  TIMESTAMPTZ '2026-11-17 14:00:00+00'
    WINDOW win AS (ORDER BY ts ROWS BETWEEN 59 PRECEDING AND CURRENT ROW)
)
SELECT ts, value, mov_avg, mov_std,
       (value - mov_avg) / NULLIF(mov_std, 0) AS z_score
FROM w
ORDER BY ts;
```

A row-count window (`ROWS`) assumes evenly spaced samples. For irregular data, use a time-based window (`RANGE BETWEEN INTERVAL '5 minutes' PRECEDING AND CURRENT ROW`), which PostgreSQL supports for timestamp ordering in recent versions.

#### Time-Weighted Average for On-Change Data

Each stored value is held until the next record, clipped to the query window. The lookback of one day assumes no value is held longer than that, so adjust it to the signal.

```sql
WITH s AS (
    SELECT ts, value,
           LEAD(ts) OVER (ORDER BY ts) AS next_ts
    FROM process_value
    WHERE tag_id = 101 AND quality = 192
      AND ts <  TIMESTAMPTZ '2026-11-17 14:00:00+00'
      AND ts >= TIMESTAMPTZ '2026-11-17 06:00:00+00' - INTERVAL '1 day'
),
c AS (
    SELECT value,
           GREATEST(ts, TIMESTAMPTZ '2026-11-17 06:00:00+00') AS a,
           LEAST(COALESCE(next_ts, TIMESTAMPTZ '2026-11-17 14:00:00+00'),
                 TIMESTAMPTZ '2026-11-17 14:00:00+00')        AS b
    FROM s
)
SELECT SUM(value * EXTRACT(EPOCH FROM (b - a)))
       / NULLIF(SUM(EXTRACT(EPOCH FROM (b - a))), 0) AS time_weighted_avg
FROM c
WHERE b > a;
```

#### Aligning Two Tags with an As-Of Join

When two tags were recorded at different instants, pair each value of one with the most recent value of the other:

```sql
SELECT a.ts,
       a.value AS temperature,
       b.value AS pressure
FROM process_value a
LEFT JOIN LATERAL (
    SELECT value
    FROM process_value
    WHERE tag_id = 102 AND ts <= a.ts
    ORDER BY ts DESC
    LIMIT 1
) b ON TRUE
WHERE a.tag_id = 101
  AND a.ts >= TIMESTAMPTZ '2026-11-17 06:00:00+00'
  AND a.ts <  TIMESTAMPTZ '2026-11-17 14:00:00+00'
ORDER BY a.ts;
```

This holds the last known value, which is appropriate for on-change data. For very long ranges, an index on `(tag_id, ts)` is essential, and a window-function approach may be faster.

#### Cycle-Time Percentiles per Hour

```sql
SELECT date_trunc('hour', event_ts)                                   AS hour_start,
       COUNT(*)                                                       AS cycles,
       percentile_cont(0.50) WITHIN GROUP (ORDER BY cycle_time_ms)    AS p50_ms,
       percentile_cont(0.95) WITHIN GROUP (ORDER BY cycle_time_ms)    AS p95_ms
FROM production_event
WHERE equipment_id = 7
  AND event_ts >= TIMESTAMPTZ '2026-11-17 06:00:00+00'
  AND event_ts <  TIMESTAMPTZ '2026-11-17 14:00:00+00'
GROUP BY 1
ORDER BY 1;
```

A rising P50 suggests general slowing, and a rising P95 with a stable P50 suggests occasional long cycles (jams, retries).

### Python Examples for Trend Analysis

The examples assume a CSV with columns `timestamp_utc`, `value`, and `quality` (192 means Good), and use pandas and NumPy.

#### Cleaning and Resampling

```python
import numpy as np
import pandas as pd

df = pd.read_csv("zone1_temp.csv", parse_dates=["timestamp_utc"])
good = df[df["quality"] == 192]
s = (good.set_index("timestamp_utc")["value"]
         .sort_index())
s = s[~s.index.duplicated(keep="last")]          # documented rule: keep latest duplicate

# Uniform 1-minute grid; leave long gaps empty rather than inventing data
grid = s.resample("1min").mean()
filled = grid.interpolate(limit=3)               # fill at most 3 consecutive empty minutes
coverage = grid.notna().mean() * 100
print(f"Data coverage: {coverage:.1f}% of minutes had at least one good sample")
```

#### Rolling Statistics and Robust Outlier Flags

```python
roll = filled.rolling(window=60, min_periods=30)
mov_avg, mov_std = roll.mean(), roll.std()
z = (filled - mov_avg) / mov_std

# Robust modified z-score on the whole window
med = filled.median()
mad = (filled - med).abs().median()
mod_z = 0.6745 * (filled - med) / mad if mad > 0 else filled * 0.0

flags = pd.DataFrame({"value": filled, "z": z, "mod_z": mod_z})
flags["outlier"] = (flags["mod_z"].abs() > 3.5)
print(flags[flags["outlier"]].head())
```

#### Individuals Control Chart

```python
x = filled.dropna()
mr = x.diff().abs()
center = x.mean()
ucl = center + 2.66 * mr.mean()
lcl = center - 2.66 * mr.mean()

beyond = x[(x > ucl) | (x < lcl)]
# Rule: 8 consecutive points on one side of the center line
side = np.sign(x - center)
run = side.groupby((side != side.shift()).cumsum()).transform("size")
long_run = x[(run >= 8) & (side != 0)]
print(f"Center {center:.2f}, UCL {ucl:.2f}, LCL {lcl:.2f}; "
      f"{len(beyond)} points beyond limits, {len(long_run)} points in runs of 8+")
```

#### Capability Indices

```python
def capability(values, lsl, usl):
    mu, sigma = values.mean(), values.std(ddof=1)
    cp  = (usl - lsl) / (6 * sigma)
    cpk = min((usl - mu) / (3 * sigma), (mu - lsl) / (3 * sigma))
    return cp, cpk

cp, cpk = capability(x, lsl=48.0, usl=52.0)
print(f"Cp = {cp:.2f}, Cpk = {cpk:.2f}")
```

#### Drift Estimate and Time to Limit

```python
t_days = (x.index - x.index[0]).total_seconds() / 86400.0
beta, alpha = np.polyfit(t_days, x.values, 1)       # slope per day, intercept
limit = 85.0
if beta > 0:
    t_limit = (limit - alpha) / beta
    remaining = t_limit - t_days[-1]
    print(f"Slope {beta:.3f} per day; about {remaining:.0f} days to reach {limit}")
else:
    print("No rising trend detected")
```

#### Lag Between Two Signals

```python
def best_lag(a: pd.Series, b: pd.Series, max_lag: int = 30):
    """Return (lag, r). Positive lag means b follows a by that many samples."""
    a = (a - a.mean()) / a.std()
    b = (b - b.mean()) / b.std()
    best = (0, 0.0)
    for k in range(-max_lag, max_lag + 1):
        r = a.corr(b.shift(-k))
        if pd.notna(r) and abs(r) > abs(best[1]):
            best = (k, r)
    return best

# Both series must be resampled to the same uniform interval first
lag, r = best_lag(heater_output.diff().dropna(), temperature.diff().dropna())
print(f"Peak correlation r = {r:.2f} at lag {lag} samples")
```

Using differences removes shared slow trends that would otherwise create misleading correlation.

#### Spectrum of a High-Rate Capture

```python
fs = 1000.0                                    # sampling rate in Hz (must be known and uniform)
sig = vibration.to_numpy(dtype=float)
sig = sig - sig.mean()
window = np.hanning(len(sig))
spec = np.abs(np.fft.rfft(sig * window)) / (len(sig) / 2)
freq = np.fft.rfftfreq(len(sig), d=1.0 / fs)
peak = freq[spec.argmax()]
print(f"Dominant component near {peak:.1f} Hz (resolution {fs/len(sig):.3f} Hz)")
```

### Visualization and Analysis Tools

Features, licensing, and supported data sources change between versions, so verify against current vendor documentation.

| Category | Examples | Strengths | Limitations |
| --- | --- | --- | --- |
| SCADA/HMI trend objects | Trend controls in FactoryTalk View, WinCC, Ignition (Easy Chart, Power Chart), and other HMI/SCADA suites | Direct tag access, operator-friendly, alarm overlays | Capabilities depend on edition and configured history |
| Historian clients | Vendor historian trend and analysis clients | Native aggregates and interpolation | Often vendor-specific |
| Controller trace tools | TIA Portal Trace, Logix Designer trends, TwinCAT Scope View, CODESYS Trace | Task-cycle resolution, pre-trigger capture | Short capture length, engineering-tool access required |
| Dashboard platforms | Grafana and similar | Flexible, SQL and time-series data sources, alerting | Not designed for formally controlled, signed records |
| BI tools | Power BI and similar | Broad interactive analysis | Less suited to high-rate time series [Inference] |
| Notebooks and scripting | Python (pandas, NumPy, SciPy, statsmodels), R | Full control, reproducible, scriptable | Needs maintenance and skills |
| Spreadsheets | Excel with queries to the database | Familiar | Hard to version and audit, row limits |

A Grafana panel query against a PostgreSQL or TimescaleDB source commonly uses its time macros. Macro names and behavior depend on the data-source plugin and Grafana version.

```sql
SELECT
  $__timeGroupAlias(ts, '1m'),
  AVG(value) AS "Zone 1 temperature"
FROM process_value
WHERE $__timeFilter(ts)
  AND tag_id = 101
  AND quality = 192
GROUP BY 1
ORDER BY 1
```

Return minimum and maximum series alongside the average to display an envelope that preserves peaks.

### Analysis Workflow

```mermaid
flowchart TD
    A[Define question and decision to support] --> B[Select tags, time window, and context signals]
    B --> C[Extract data at suitable resolution]
    C --> D[Check quality: gaps, bad values, stale data, clock alignment]
    D --> E{Data fit for the question?}
    E -- No --> F[Fix collection: rate, deadband, sensor, clock]
    F --> C
    E -- Yes --> G[Clean and filter: steady-state, units, flagged outliers]
    G --> H[Align and resample signals to a common time base]
    H --> I[Analyze: statistics, SPC, drift, correlation, loop metrics]
    I --> J[Validate with a second method or the raw trend]
    J --> K{Finding confirmed?}
    K -- No --> B
    K -- Yes --> L[Report with method, window, exclusions, and uncertainty]
    L --> M[Act through change control: maintenance, retune, procedure]
    M --> N[Monitor to confirm the effect]
```

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Averaging irregularly spaced on-change data | Biased mean | Use time-weighted averages |
| Over-aggressive compression | Oscillation and spikes disappear | Record diagnosis signals uncompressed or use a controller trace |
| Sampling below the Nyquist rate | Aliased, false frequencies | Raise the rate or add an anti-aliasing filter |
| Autoscaled axes | Small noise looks like large movement, screens disagree | Use fixed engineering ranges for key pens |
| Connecting across gaps | False impression of continuity | Draw gaps for missing or bad data |
| Control limits from a bad period | Limits too wide, problems hidden | Compute from a verified stable period |
| Applying normal-theory capability to non-normal data | Misleading $C_{pk}$ | Check distribution, transform, or use appropriate methods |
| Treating correlation as cause | Wrong corrective action | Verify with a designed test or process knowledge |
| Mixing transient and steady-state data | Inflated variation | Filter by operating state |
| Silently deleting outliers | Loss of real events | Flag, document, and review instead |
| Mixed time zones or unsynchronized clocks | Misaligned events | Store UTC and synchronize clocks |
| Smoothing before recording | Information permanently lost | Record raw values, and smooth in display or analysis |

### Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Trend shows a straight line over long periods | Compression or deadband hides small changes, or the value is stale | Check the heartbeat, deadband, and communication status |
| Trend has staircase appearance | On-change logging with a large deadband, or step interpolation | Reduce deadband, or switch to linear display for analog data |
| Spikes appear only at certain times | Communication glitches or electrical noise | Inspect quality codes, check wiring and shielding, add filtering |
| Trends from two machines do not line up | Clock offset | Synchronize clocks with NTP or PTP |
| Averages differ between HMI and report | Different aggregation (plain versus time-weighted) or window | Align definitions and use identical time windows |
| Trend page is slow | Plotting raw data over a long span | Use aggregates, decimation, and indexed queries |
| High-frequency oscillation not visible | Sampling or compression too coarse | Use a faster sample rate or a controller trace |
| Z-scores or limits seem wrong | Outliers or a trending baseline distort mean and standard deviation | Use robust statistics and detrend |
| Many false control-chart alarms | Autocorrelated data or too many rules | Use subgrouping, residual charts, or EWMA, and reduce the rule set |
| Time-to-limit estimate jumps around | Short window, noise, or changing load | Lengthen the window, normalize for load, and report an uncertainty range |
| Gaps after network outage | No store-and-forward at the collector | Enable local buffering and backfill |

### Testing and Validation Checklist

1. Compare a trend's values and timestamps with the live tag and a trusted reference at several points.
2. Inject a known test signal (ramp, sine, step) and confirm that displayed values, aggregates, and compression behave as expected.
3. Verify aggregate calculations (mean, time-weighted mean, percentile) against an independent calculation on a sample data set.
4. Disconnect the source and confirm that stale or bad data is flagged and appears as a gap.
5. Confirm that compression settings still show the smallest change that matters to the process.
6. Check timestamp alignment across devices and across a daylight-saving boundary.
7. Run analysis scripts on data with missing values, duplicates, and out-of-order records, and confirm the handling matches the documented rules.
8. Reproduce a published result from the same data window and parameters and confirm identical output.
9. Confirm that heavy analysis queries do not slow the collection database or any control task.

### Security and Governance

- Give trend and analysis tools read-only access to the data store, with accounts limited to the required tables or views.
- Host analysis servers and dashboards in an operations or DMZ zone, and avoid direct enterprise access to controllers.
- Parameterize all queries that include user input.
- Do not let an analysis script write setpoints, limits, or tuning values to the controller directly. Route any change through a reviewed, authorized change process with range checks in the PLC.
- Keep analysis code, control limits, and thresholds under version control, and record the data window and software version with each result.
- Define retention for raw and aggregated data according to analysis and regulatory needs.

### Best Practices

- Decide the question first, then choose the signals, sampling rate, and analysis method.
- Record at a rate and compression setting appropriate to the fastest phenomenon of interest, and use controller traces for very fast events.
- Store UTC timestamps with quality, and synchronize all clocks.
- Use time-weighted statistics for irregularly spaced data.
- Show limits, setpoints, modes, and events on the same time axis as the signal.
- Use fixed engineering scales and preserve peaks when downsampling.
- Separate steady-state analysis from transients.
- Prefer robust statistics (median, MAD) when outliers are likely, and flag instead of delete.
- Compute control limits from verified stable operation, and treat control limits and specification limits as different things.
- Validate findings with a second view of the data before acting.
- Document method, window, exclusions, and uncertainty with every result.
- Keep analysis outside the control path, and apply changes only through controlled procedures.

**Conclusion**

Trending and data analysis turn recorded PLC signals into understanding: what the process did, why, and what it will probably do next. Good results depend on foundations that come before any chart: appropriate sampling, honest compression, synchronized UTC timestamps, and quality information. On top of that sit disciplined display design, statistical methods matched to the data (time-weighted averages, control charts, capability indices, drift regression, correlation, frequency analysis), and loop-performance metrics that expose problems averages hide. Treating analysis as a read-only, documented, and reproducible layer keeps conclusions trustworthy and protects the control system.

**Related Topics**

- Historian architecture, deadband, and swinging-door compression settings
- OPC UA Historical Access and aggregate functions
- Statistical process control charts (Shewhart, EWMA, CUSUM) and capability studies
- PID loop tuning and control loop performance monitoring
- Predictive maintenance, condition monitoring, and remaining-useful-life estimation
- Vibration analysis and spectral methods (FFT, order analysis)
- Alarm management metrics and event correlation (ISA-18.2, EEMUA 191)
- Time synchronization with NTP and PTP
- Golden-batch analysis and multivariate process monitoring
- SQL and time-series databases (TimescaleDB, partitioning, continuous aggregates)
- Dashboards with Grafana and SCADA reporting tools
- HMI design for trends (ISA-101 high-performance HMI)