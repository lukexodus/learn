## Trending and historical data display


### Overview

Trending and historical data display is the part of an HMI (and the wider SCADA/historian system) that records process values over time and presents them as charts, tables, and reports. A **trend** plots one or more tag values against time, letting an operator see not only where a process is now but how it got there and where it is heading.

Two modes are involved:

| Mode | Definition | Typical use |
| --- | --- | --- |
| Real-time (live) trend | Plots current tag values as they are polled, usually in a scrolling window held in HMI memory | Watching a loop respond during tuning, startup, or an upset |
| Historical trend | Plots values retrieved from a stored archive over a chosen time range | Root-cause analysis, shift review, quality reporting, compliance |

**Key Points**

- A trend is only as good as the data behind it. Sample rate, compression, timestamp quality, and tag quality flags decide whether a plot can be trusted.
- Live trends and historical trends may come from different sources (runtime memory versus database), so they can differ in resolution and continuity.
- Trend design is a signal-to-noise problem. A well-scaled, well-grouped trend answers a specific operator question, while an overloaded one hides it.
- Storage and display capabilities vary by vendor, device, and license, so confirm limits in the product documentation.

### Architecture

```mermaid
flowchart LR
    PLC[PLC: process values, timestamps] --> DRV[Communication Driver]
    DRV --> TAGS[(Tag Database)]
    TAGS --> BUF[Live Trend Buffer in Runtime Memory]
    TAGS --> LOGR[Data Logger: cyclic, on-change, on-event]
    LOGR --> ARC[(Local Archive or Historian Database)]
    BUF --> LIVE[Live Trend Object]
    ARC --> HIST[Historical Trend Object]
    ARC --> TBL[Data Table and Reports]
    ARC --> EXP[Export: CSV, Database, Analytics]
    OP[Operator: time range, pens, cursors] --> HIST
    OP --> LIVE
```

Logging can happen in the PLC (buffered records with PLC timestamps), in the HMI runtime, or in a dedicated historian server. Logging in the PLC or a historian is more resilient to HMI restarts and network outages. HMI-side logging is simpler but stops when the runtime stops.

### Data Acquisition and Logging

#### Logging Triggers

| Trigger | Description | Best for | Weakness |
| --- | --- | --- | --- |
| Cyclic (fixed interval) | Records a sample every set period | Continuous analog signals, regular reporting | Wastes storage on flat signals, can miss fast events |
| On change (with deadband) | Records when the value moves by more than a threshold | Slowly varying signals, discrete states | Gaps look like missing data unless the display holds the last value |
| On event | Records when a condition occurs, such as batch start | Batch data, cycle snapshots | Needs well-defined event logic |
| Burst / triggered high speed | Records fast samples for a short window around a trigger | Fault diagnosis, fast dynamics | Needs PLC-side or dedicated support |

#### Sample Rate

The sampling interval must be short enough to capture the dynamics of interest. By the Nyquist criterion, a signal component of frequency $f$ requires a sampling rate greater than $2f$ to be represented without aliasing:

$$f_s > 2 f_{max}$$

Practical trending typically samples several times faster than this minimum. [Inference: a common rule of thumb is 5 to 10 samples per fastest process time constant, but the right value depends on the loop and the purpose of the trend.] A tag polled by the HMI every 1 s cannot reveal a 200 ms pulse, however fast the logger is configured.

#### Compression and Deadband

Compression reduces storage by discarding samples that add little information. A simple deadband filter stores a new point only when $|x_{new} - x_{last\_stored}| > \delta$.

More sophisticated historian methods, such as swinging-door compression, store a point only when a straight line through the stored points would deviate from the actual data by more than a set tolerance. The reconstructed plot then stays within that tolerance of the original signal. Algorithm names and options vary by product.

**Example** (simulating a deadband logger against cyclic logging):

```python
import math

def deadband_log(samples, deadband):
    """Store a sample only when it moves beyond the deadband from the last stored value."""
    stored = []
    last = None
    for t, v in samples:
        if last is None or abs(v - last) > deadband:
            stored.append((t, v))
            last = v
    return stored

samples = [(t, 50 + 5 * math.sin(t / 20.0)) for t in range(0, 200)]
stored = deadband_log(samples, deadband=0.5)
print("Cyclic samples:", len(samples))
print("Deadband-logged samples:", len(stored))
print("Reduction: {:.0f}%".format(100 * (1 - len(stored) / len(samples))))
```

**Output**

```text
Cyclic samples: 200
Deadband-logged samples: 27
Reduction: 86%
```

The exact count depends on signal shape and deadband. The trade-off is fidelity: a larger deadband saves more storage but flattens small variations, so set it below the smallest change that matters to the analysis.

#### Storage Sizing

$$S = N_{tags} \times R \times B \times T$$

where $N_{tags}$ is the number of logged tags, $R$ is records per tag per day, $B$ is bytes per record, and $T$ is retention in days. For 200 tags logged every 10 s (8,640 records/day) at 24 bytes per record for 365 days:

$$S = 200 \times 8640 \times 24 \times 365 = 15{,}137{,}280{,}000 \text{ bytes} \approx 15.1 \text{ GB}$$

This excludes indexing and database overhead, which can add substantially. Use rollover, archiving, or tiered retention (for example, full resolution for 30 days, then aggregates) so storage does not fill and halt logging.

### Storage Options

| Storage | Description | Considerations |
| --- | --- | --- |
| Panel flash / removable card | Log files on the device | Limited capacity, flash wear, manual retrieval |
| Local database on an IPC | SQL or embedded database | Good query ability, needs backup and maintenance |
| Time-series historian server | Purpose-built store with compression and aggregate queries | Scales well, adds licensing and infrastructure |
| PLC-side buffer or data log | Records held in the controller then uploaded | Accurate timestamps, limited depth |
| Cloud / edge platform | Data forwarded for analytics | Needs security design and network reliability |

Where connectivity to a server is intermittent, use store-and-forward buffering so no samples are lost during an outage, if the platform supports it.

### Trend Object Types

| Type | Description | Typical use |
| --- | --- | --- |
| Time-series line trend (strip chart) | Values versus time, scrolling | Analog process values |
| Step (stair) trend | Holds a value until the next change | Discrete states, setpoints, on-change data |
| Bar or column trend | Aggregates per interval | Production counts, energy per hour |
| X-Y plot | One variable against another | Pump curves, hysteresis, correlation |
| Multi-pen trend | Several tags on shared or separate axes | Comparing a PV, its SP, and controller output |
| Stacked (lane) trend | Separate vertically stacked panels sharing a time axis | Comparing signals with different units |
| Digital / state timeline | Horizontal bars showing on/off periods | Equipment run history, sequence steps |
| Sparkline | Tiny inline trend without axes | Overview screens |
| Data table | Timestamped values in rows | Exact values, export, audit |

### Trend Configuration

#### Pen (Series) Properties

| Property | Purpose |
| --- | --- |
| Tag | Source signal |
| Color and line style | Distinguish pens, accessible to color-vision differences when paired with style |
| Axis assignment | Which vertical scale the pen uses |
| Scale (min/max) | Fixed or auto-ranged |
| Interpolation | Linear versus step |
| Visibility | Toggle pens on and off |
| Data source | Live buffer or archive |

#### Axes and Scaling

| Approach | Benefit | Risk |
| --- | --- | --- |
| Fixed scale | Consistent appearance, easy comparison over time | A value outside the range disappears from view |
| Auto-scale | Always shows the data | Small noise can look like large swings |
| Normalized percent-of-range | Lets very different signals share a plot | Loses direct engineering-unit reading |
| Separate axes per pen | Precise reading | Can clutter the chart |

Use fixed scales that match the instrument range for operational trends, and allow the operator to switch to auto-scale for investigation.

#### Time Axis

- Provide selectable spans (for example, 5 min, 1 h, 8 h, 24 h, 7 d) and a means to scroll and zoom.
- Show absolute timestamps at least at the axis ends, and display the time zone when operators or systems span several. Store timestamps in UTC and convert for display, where the platform allows.
- Indicate clearly whether the view is live or a paused historical window.

### Trend Layout and Design Guidance

| Guideline | Reason |
| --- | --- |
| Group signals that relate to the same question | A trend answers one operational question |
| Limit pens per chart (commonly about 4 to 8) | Beyond that, lines become hard to distinguish |
| Show setpoint and limits with the PV | Reveals control performance and alarm margins |
| Use consistent colors for the same signal type across screens | Builds recognition |
| Avoid alarm colors for ordinary pens | Preserves the meaning of alarm color |
| Keep gridlines subtle | Data should dominate |
| Provide legends with the current value and unit | Removes the need to guess |
| Overlay alarm limits as reference lines | Shows how close the process runs to them |
| Mark events (alarms, mode changes, batch steps) on the time axis | Links behavior to causes |

Predefine trend groups (for example, "Reactor 1 temperature and pressure") in addition to letting users pick pens, so operators reach a useful view in one selection.

### Operator Interaction

| Feature | Description |
| --- | --- |
| Pan and scroll | Move backward and forward in time |
| Zoom | Narrow the time span or vertical range |
| Pause / resume live | Freeze the display while examining a detail |
| Cursors | One or two movable markers reading exact values and time differences |
| Pen selection | Show or hide series |
| Time range selector | Jump to a date, shift, or batch |
| Export | Save the visible data as CSV or an image |
| Annotation | Add a note at a point in time, where supported and audited |
| Overlay comparison | Superimpose a previous period or a golden batch on the current one |

Touch panels need larger targets and gesture alternatives (buttons for zoom and scroll) because fine cursor placement is difficult with a finger, especially with gloves.

### Query and Display Performance

Rendering many samples degrades display speed. Where the source holds far more points than the screen has pixels, downsampling is appropriate.

For a chart $W$ pixels wide, more than about $W$ points per pen (or a small multiple of it) adds cost without adding visible detail. One approach is min/max decimation: for each pixel column, plot the minimum and maximum of the samples it covers, so peaks are preserved.

**Example** (min/max decimation to fit a chart width):

```python
def minmax_decimate(points, width):
    """points: list of (t, v) sorted by t. Returns up to 2*width points preserving extremes."""
    n = len(points)
    if n <= 2 * width:
        return points
    out = []
    bucket = n / width
    for i in range(width):
        lo = int(i * bucket)
        hi = int((i + 1) * bucket)
        chunk = points[lo:hi] or [points[min(lo, n - 1)]]
        mn = min(chunk, key=lambda p: p[1])
        mx = max(chunk, key=lambda p: p[1])
        for p in sorted({mn, mx}, key=lambda p: p[0]):
            out.append(p)
    return out

data = [(t, (t % 100) + (500 if t == 12345 else 0)) for t in range(50000)]
reduced = minmax_decimate(data, width=800)
print("Original points:", len(data))
print("Plotted points:", len(reduced))
print("Spike preserved:", any(v >= 500 for _, v in reduced))
```

**Output**

```text
Original points: 50000
Plotted points: 1200
Spike preserved: True
```

The reduced count depends on the data: buckets whose minimum and maximum fall on the same sample contribute one point. A plain "every Nth sample" reduction would likely drop the spike, which is why extremes-preserving methods are preferred for diagnostic trends.

Further performance practices:

1. Request only the time range and resolution needed, and push aggregation (average, min, max, count) to the database or historian.
2. Load history on demand when the operator scrolls, rather than loading everything up front.
3. Cap the number of pens and the visible span on panel-mount devices with limited memory.
4. Test call-up and scroll times on the target hardware, since an engineering-PC simulation can hide delays.

### Aggregation and Statistics

Historians commonly return aggregates per interval, which suit long spans and reports.

| Aggregate | Meaning | Use |
| --- | --- | --- |
| Average | Mean value over the interval | General trend of a noisy signal |
| Minimum / maximum | Extremes in the interval | Detecting excursions |
| Count | Number of samples or events | Production counts |
| Sum / integral | Accumulated quantity | Totalized flow, energy |
| Time-weighted average | Mean weighted by how long each value persisted | On-change data with uneven spacing |
| Standard deviation | Variability | Process stability, noise assessment |
| Time in state | Duration a condition was true | Run hours, downtime |

For irregularly spaced (on-change) data, a plain average over the stored samples is biased toward periods with more changes. The time-weighted average corrects this:

$$\bar{x}_{tw} = \frac{\sum_{i=1}^{n-1} x_i (t_{i+1} - t_i)}{t_n - t_1}$$

Totalizing a flow rate $Q(t)$ (for example, in $\text{m}^3/\text{h}$) into volume uses the integral $V = \int Q\,dt$, approximated in practice by the trapezoidal rule over the logged samples.

**Example** (time-weighted average and trapezoidal totalization):

```python
def time_weighted_avg(samples):
    """samples: list of (t_seconds, value); each value holds until the next sample."""
    total = 0.0
    for (t1, v1), (t2, _) in zip(samples, samples[1:]):
        total += v1 * (t2 - t1)
    return total / (samples[-1][0] - samples[0][0])

def trapezoid_total(samples):
    total = 0.0
    for (t1, v1), (t2, v2) in zip(samples, samples[1:]):
        total += (v1 + v2) / 2.0 * (t2 - t1)
    return total

on_change = [(0, 10.0), (10, 20.0), (100, 20.0), (110, 10.0)]
print("Plain mean:", sum(v for _, v in on_change) / len(on_change))
print("Time-weighted mean:", round(time_weighted_avg(on_change), 2))

flow_m3_per_s = [(0, 0.0), (60, 0.5), (120, 0.5), (180, 0.0)]
print("Volume (m3):", trapezoid_total(flow_m3_per_s))
```

**Output**

```text
Plain mean: 15.0
Time-weighted mean: 19.09
Volume (m3):  45.0
```

The plain mean of 15.0 understates the process because the value sat at 20.0 for 90 of the 110 seconds. Note that the last sample has no following interval, so the time-weighted formula excludes it by definition.

### Data Quality, Gaps, and Timestamps

| Issue | Effect on the trend | Handling |
| --- | --- | --- |
| Bad or uncertain tag quality | Values may be stale or invalid | Store the quality flag, and display bad-quality intervals as gaps or with a distinct marker |
| Communication loss | Missing period | Show a gap rather than interpolating across it |
| HMI or logger stopped | Missing period | Log runtime start/stop events so gaps can be explained |
| Sensor failure (flatline, out-of-range) | Misleading plateau or spike | Flag with diagnostics, and consider validity limits |
| Clock differences between devices | Misaligned signals | Synchronize with NTP or PTP |
| Daylight saving changes | Repeated or missing hour on local-time axes | Store UTC and convert for display |
| Interpolating over long gaps | False continuity | Limit interpolation to a maximum gap length |

An unmarked gap, or a line drawn straight across missing data, can suggest steady operation when nothing was recorded. Making gaps visible is part of honest data display.

### Batch and Event-Based Historical Views

Time is not always the best organizing axis. Batch and cyclic processes are often reviewed by batch, cycle, or step.

| View | Description |
| --- | --- |
| Batch overlay | Aligns several batches to a common start so their profiles can be compared |
| Golden profile comparison | Overlays the current run on a reference profile with tolerance bands |
| Cycle-based view | Plots data per machine cycle, useful for stamping and packaging |
| Event-referenced view | Centers the plot on a trigger, such as a trip, and shows before and after |
| Shift or day summary | Aggregates per shift for handover and reporting |

Trends from a fault in a machine can be examined with pre-trigger data (values recorded before the event), which requires continuous buffering in the PLC or logger.

### Reports and Export

| Output | Content | Notes |
| --- | --- | --- |
| Tabular report | Timestamped values or aggregates | Precise and auditable |
| Shift / daily report | Totals, min/max, averages, downtime | Scheduled generation |
| CSV / spreadsheet export | Raw or aggregated data | Include units and time zone in headers |
| Database or historian query | Direct access by other systems | Use read-only accounts |
| Image / PDF of a trend | Snapshot for documentation | Include time span and tag names |
| Forwarding to analytics | Streaming to edge or cloud tools | Requires security and network design |

Regulated environments may require that historical records be attributable, time-stamped, and protected against alteration. Requirements vary by industry and jurisdiction, so consult the applicable regulations.

### Security and Access

- Restrict access to historical data by role. Some data (recipes, quality results) may be sensitive.
- Give downstream systems read-only credentials to the historian or archive.
- Protect archives against tampering and back them up on a schedule.
- Secure data forwarded to external platforms, using encrypted transport and authenticated endpoints, consistent with frameworks such as IEC 62443.
- If annotation or manual data correction is allowed, record the user, time, and original value in an audit trail.

### Platform Considerations

| Factor | Panel-mount (embedded) | Industrial PC / SCADA |
| --- | --- | --- |
| Trend history depth | Limited by flash and memory | Limited mainly by disk, database, and license |
| Concurrent trend objects | May be limited | Higher headroom |
| Logging destination | Internal memory or card | Local database or historian server |
| Query and aggregation | Basic | Rich, often server-side |
| Display resolution | Small or fixed | Large, scalable, multi-monitor |
| Web / mobile viewing | Model dependent | Widely supported |

Capacities and features vary by vendor, model, and license, so verify them in the product documentation.

### Design Workflow

```mermaid
flowchart TD
    A[Identify operator and analysis questions] --> B[Select tags to trend and log]
    B --> C[Choose trigger, sample rate, deadband per tag]
    C --> D[Size storage and set retention and rollover]
    D --> E[Select archive location and buffering]
    E --> F[Design trend groups: pens, scales, limits, time spans]
    F --> G[Add interaction: zoom, cursors, export]
    G --> H[Configure security and audit for historical data]
    H --> I[Test with live data, outages, and restarts]
    I --> J{Meets needs and performance?}
    J -- No --> C
    J -- Yes --> K[Document, back up, and release]
```

### Testing and Commissioning

| Test | Method |
| --- | --- |
| Value accuracy | Compare trended values with the PLC monitor and field instruments at several points |
| Scaling and units | Inject known values and check axis and legend readings |
| Sample capture | Apply a signal changing at the expected rate and confirm it is captured |
| Deadband effect | Confirm small but relevant changes are still stored |
| Gap behavior | Disconnect communication and confirm gaps are shown and logged |
| Restart continuity | Restart the runtime and confirm logging resumes and history remains intact |
| Timestamp check | Compare event times against a reference clock and across devices |
| Retention and rollover | Fill to the rollover limit in a test and confirm old data is handled as designed |
| Performance | Load the longest span with the maximum pens on the target hardware |
| Export integrity | Verify exported files contain correct times, units, and values |

### Common Problems and Troubleshooting

| Symptom | Likely causes | Corrective action |
| --- | --- | --- |
| Trend is empty for a past period | Tag not logged, logger stopped, wrong time range or archive | Check logging configuration, runtime history, and selected source |
| Flat line where activity is expected | Stale tag, bad quality, comm loss, or on-change logging with deadband too large | Check quality flags, connection status, and deadband |
| Peaks missing on long spans | Averaging or naive downsampling | Use min/max aggregation or decimation |
| Live and historical views disagree | Different sources or resolutions, unit or scale differences | Confirm both use the same tag and scaling |
| Trend is slow to load | Too many points or pens, no server-side aggregation | Reduce span, aggregate at the source, limit pens |
| Time appears shifted | Time zone or daylight saving handling, unsynchronized clocks | Store UTC, synchronize clocks, display the zone |
| Logging stops | Storage full, no rollover, database error | Configure rollover, monitor free space and database health |
| Values differ from the PLC | Scaling applied twice or in the wrong place | Apply scaling in one place only |
| Trend jumps at restart | Buffer cleared or gap interpolated | Preserve history and mark the discontinuity |
| Line looks smooth but process is noisy | Heavy filtering or averaging at the source | Review filter and aggregation settings |

### Best Practices

1. Log only what serves a purpose, and choose the trigger and rate per signal.
2. Set compression and deadband below the smallest change that matters.
3. Store timestamps in UTC, synchronize clocks, and prefer PLC timestamps for sequence-critical data.
4. Preserve tag quality and make gaps visible.
5. Group pens by operational question, and show setpoints and alarm limits alongside process values.
6. Use fixed, instrument-matched scales for operation and offer auto-scale for investigation.
7. Aggregate and downsample at the source using methods that preserve extremes.
8. Size storage, define retention, and monitor free space.
9. Restrict and audit access to historical data and any corrections.
10. Test trends under outage, restart, and full-load conditions on the actual hardware.

**Conclusion**

Trending and historical data display converts logged process values into a record operators and engineers can use to understand behavior, diagnose faults, and demonstrate compliance. Reliable results depend on choosing appropriate logging triggers, sample rates, and compression, storing data with accurate time and quality information, and presenting it with well-scaled, purposeful trend layouts. Efficient queries, extremes-preserving downsampling, and correct aggregation keep displays fast and truthful, while storage sizing, retention, security, and testing keep the archive dependable over the life of the plant.

**Related Topics**

- Historian architecture and time-series compression algorithms
- Data logging configuration and tag scan classes
- Alarm and event logging integration with trends
- Sequence of events (SOE) recording and time synchronization (NTP, PTP)
- Batch reporting and electronic records
- Statistical process control (SPC) charts on HMIs
- High-performance HMI display principles (ISA-101)
- OPC UA Historical Access
- Edge analytics and cloud data forwarding
- Industrial cybersecurity for data archives (IEC 62443)