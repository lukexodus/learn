## Data Compression and Retention


### Overview

Industrial data volumes grow faster than the questions asked of them. A plant with tens of thousands of tags can generate billions of values per year, and most of those values repeat the previous one within instrument noise. **Compression** reduces how much data is stored per unit of process information. **Retention** decides how long each form of that data is kept, at what resolution, and where, and when it is deleted.

The two topics are linked. Compression settings determine what detail exists in the archive, and retention policy determines how long that detail survives. Both are lossy in practice, so both are design decisions that change what questions the archive can answer later. In a PLC-based system the decisions are made at several layers: the PLC (what it samples and logs), the collector (exception filtering), the historian or database (compression, storage encoding, rollups), and the archive (cold storage and deletion).

**Key Points**

- Data reduction happens in stages. Some stages are lossless (byte-level encoding) and some are lossy (deadbands, swinging door, downsampling). Each lossy stage adds error that should be budgeted and documented.
- Choose the technique from the signal type. Continuous analogs suit exception filtering plus swinging-door compression, while states, setpoints, counters, and events must not be compressed with a tolerance.
- The exception deadband should sit above the instrument noise level. A deadband below the noise floods the archive with noise, and a deadband far above it hides real process movement.
- Compression is applied once, at a defined point. Compressing already-compressed data (for example at a collector, a server, and an enterprise replica) compounds the error.
- Downsampled tiers should store mergeable aggregates (sums, counts, minimum, maximum, time-weighted components) so that coarser rollups can be built from finer ones without error.
- Retention periods come from regulation, quality rules, contracts, safety investigations, and operational need. They are set with the owners of those requirements, not by IT alone.
- Deletion is a controlled operation. It should be audited, checked against legal holds, and performed only after rollups or archives are verified.
- Storage engines, defaults, and function names differ between products and versions. Verify specifics against the vendor documentation.

### Foundational Concepts

Terms used throughout this item:

- **Tag:** A named time series representing one signal, such as `T101.Level`.
- **Lossless compression:** Encoding that allows exact reconstruction of the original values. Examples are delta encoding and general-purpose codecs.
- **Lossy compression:** Reduction that discards information within a stated tolerance. Examples are deadband filtering and swinging-door compression.
- **Exception reporting (deadband):** Forwarding a new value only if it differs from the last forwarded value by at least a deadband, or if a maximum interval has elapsed.
- **Swinging door compression:** A server-side lossy algorithm that discards points that can be recovered by linear interpolation between stored points within a tolerance.
- **Compression deviation:** The tolerance of the compression algorithm, in engineering units or percent of span.
- **Compression ratio:** The count (or volume) of input data divided by the count (or volume) of output data.
- **Downsampling (rollup):** Replacing many points with summary statistics over fixed time windows.
- **Retention policy:** The rule that defines how long data is kept at each resolution and what happens when that time expires.
- **Hot, warm, cold tiers:** Storage classes ordered by access speed and cost, from fast recent storage to cheap long-term storage.
- **Legal hold:** A directive to preserve specified data regardless of the normal retention schedule.

### Why Data Volume Must Be Managed

Raw volume for periodic logging follows

$$S_{day} = \frac{N_{tags} \cdot B_{rec} \cdot 86400}{T_s}$$

where $N_{tags}$ is the number of tags, $B_{rec}$ the stored bytes per record, and $T_s$ the sampling period in seconds.

**Example**

Fifty thousand tags sampled every second, at 16 bytes per stored record: $50{,}000 \times 86{,}400 \times 16 \approx 69$ GB per day, or about 25 TB per year, before indexing, replication, and backups. Storing that volume is possible, but querying and backing it up is expensive, and most of it carries no information beyond "the value did not change."

The cost is not only disk. Larger archives mean slower queries, longer backup windows, longer restore times, higher licensing in some products, and harder migrations.

### The Reduction Pipeline

```mermaid
flowchart LR
    A["Sensor and ADC"] --> B["PLC scan and scaling"]
    B --> C["PLC logging rule: periodic, on-change, event"]
    C --> D["Collector exception filter"]
    D --> E["Server compression: swinging door"]
    E --> F["Storage encoding: delta, dictionary, block codec"]
    F --> G["Rollups and downsampled tiers"]
    G --> H["Cold archive"]
    H --> I["Deletion at end of retention"]
```

| Layer | Technique | Lossy? | Typically controlled by |
| --- | --- | --- | --- |
| Instrument and ADC | Resolution, analog or digital filtering | Yes (by design) | Instrumentation and PLC configuration |
| PLC logging | Periodic, on-change, event, heartbeat | Yes | PLC logic or logging configuration |
| Collector | Exception deadband, minimum and maximum interval | Yes | Per-tag collector settings |
| Server | Swinging door or similar compression | Yes | Per-tag compression settings |
| Storage engine | Delta encoding, dictionary, block codecs, columnar compression | No | Database or historian engine |
| Downsampling | Rollups to minutes, hours, shifts, days | Yes | Retention policy |
| Archive and deletion | Export, then removal | Yes (removal) | Retention policy and compliance |

The overall reduction multiplies the stages only approximately:

$$CR_{overall} \approx CR_{exc} \cdot CR_{comp} \cdot CR_{codec}$$

[Inference] The byte-level codec ratio is usually lower on data that was already thinned by exception and swinging-door filtering, because the remaining points are less redundant, so the product tends to overestimate the real benefit. Measure on representative data.

### Lossy Compression Techniques

#### Exception (Deadband) Reporting

A new value is forwarded only when

$$\left| x_{new} - x_{last\,sent} \right| \ge D$$

or when a maximum interval (the heartbeat) has elapsed, subject to a minimum interval that limits the rate. The comparison is against the last *forwarded* value, not the previous sample. Comparing against the previous sample would let a slow drift pass without ever being forwarded.

**Choosing the deadband from noise.** If the signal is noisy with standard deviation $\sigma$ around a steady value, successive samples differ by noise alone. The difference between the new sample and the last forwarded sample has standard deviation $\sigma\sqrt{2}$, so the fraction of samples that exceed the deadband because of noise alone is approximately

$$P_{false} = 2\left[1 - \Phi\!\left(\frac{D}{\sigma\sqrt{2}}\right)\right]$$

where $\Phi$ is the standard normal cumulative distribution function. This assumes independent Gaussian noise on a steady signal, so treat the figures as approximations.

| Deadband $D$ | Approximate fraction of samples forwarded due to noise |
| --- | --- |
| $2\sigma$ | 15.7 % |
| $3\sigma$ | 3.4 % |
| $4\sigma$ | 0.47 % |
| $5\sigma$ | 0.04 % |

**Example**

A tag sampled at 1 Hz with $D = 3\sigma$ forwards about $0.034 \times 3600 \approx 122$ noise points per hour. With $D = 4\sigma$ the figure is about 17 per hour. Across tens of thousands of tags, the difference is large. The minimum interval and the PLC's own filtering change the real numbers.

The noise level can be estimated from a quiet period using successive differences, which is robust to slow drift:

$$\hat{\sigma} = \sqrt{\frac{\sum_{i=2}^{N}\left(x_i - x_{i-1}\right)^2}{2\,(N-1)}}$$

```python
import numpy as np


def noise_sigma(x):
    """Noise standard deviation from successive differences (tolerates slow drift)."""
    d = np.diff(np.asarray(x, dtype=float))
    return float(np.sqrt(np.sum(d * d) / (2 * (len(d)))))


samples = [10.0, 10.1, 9.9, 10.05, 9.95, 10.0]
print(round(noise_sigma(samples), 4))
```

**Output**

```text
0.0922
```

A starting deadband of three to four times this value is a common rule of thumb. [Inference] The right value depends on how much process movement the analysis must resolve, and on the instrument's stated accuracy, so confirm it against both.

The quantization step of an $n$-bit input over full-scale span $FS$ is

$$q = \frac{FS}{2^{n}}$$

A deadband smaller than $q$ cannot be meaningful, since the value cannot change by less than one count.

#### Swinging Door Compression

The swinging door algorithm keeps a corridor of half-width $E$ (the compression deviation) around a straight line starting at the last archived point, called the anchor. Each new sample narrows the range of slopes of lines from the anchor that still pass within $\pm E$ of every sample since the anchor. For anchor $(t_a, x_a)$ and a sample $(t_i, x_i)$, the admissible slopes satisfy

$$\frac{x_i - x_a - E}{t_i - t_a} \le m \le \frac{x_i - x_a + E}{t_i - t_a}$$

The feasible slope range is the intersection of these intervals over all samples since the anchor. When the intersection becomes empty (the "door closes"), the previous sample is archived and becomes the new anchor.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" role="img" aria-label="Swinging door compression result">
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Swinging Door Compression (svg_diagram)</text>
<line x1="60" y1="290" x2="730" y2="290" stroke="#444" stroke-width="1.5" />
<line x1="60" y1="50" x2="60" y2="290" stroke="#444" stroke-width="1.5" />
<text x="395" y="318" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">time</text>
<text x="24" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222" transform="rotate(-90 24 170)">value</text>
<polygon points="100,242 400,142 400,158 100,258" fill="#bbdefb" opacity="0.7" />
<polygon points="400,142 700,141 700,157 400,158" fill="#bbdefb" opacity="0.7" />
<circle cx="100" cy="250" r="3" fill="#777" />
<circle cx="130" cy="242" r="3" fill="#777" />
<circle cx="160" cy="228" r="3" fill="#777" />
<circle cx="190" cy="222" r="3" fill="#777" />
<circle cx="220" cy="208" r="3" fill="#777" />
<circle cx="250" cy="202" r="3" fill="#777" />
<circle cx="280" cy="188" r="3" fill="#777" />
<circle cx="310" cy="182" r="3" fill="#777" />
<circle cx="340" cy="168" r="3" fill="#777" />
<circle cx="370" cy="162" r="3" fill="#777" />
<circle cx="400" cy="150" r="3" fill="#777" />
<circle cx="430" cy="152" r="3" fill="#777" />
<circle cx="460" cy="148" r="3" fill="#777" />
<circle cx="490" cy="151" r="3" fill="#777" />
<circle cx="520" cy="149" r="3" fill="#777" />
<circle cx="550" cy="150" r="3" fill="#777" />
<circle cx="580" cy="152" r="3" fill="#777" />
<circle cx="610" cy="148" r="3" fill="#777" />
<circle cx="640" cy="150" r="3" fill="#777" />
<circle cx="670" cy="151" r="3" fill="#777" />
<circle cx="700" cy="149" r="3" fill="#777" />
<polyline points="100,250 400,150 700,149" fill="none" stroke="#c62828" stroke-width="2" />
<rect x="95" y="245" width="10" height="10" fill="#c62828" />
<rect x="395" y="145" width="10" height="10" fill="#c62828" />
<rect x="695" y="144" width="10" height="10" fill="#c62828" />
<text x="100" y="278" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">anchor A</text>
<text x="400" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">B: door closes, point archived</text>
<line x1="250" y1="192" x2="250" y2="208" stroke="#222" stroke-width="1.5" />
<line x1="246" y1="192" x2="254" y2="192" stroke="#222" />
<line x1="246" y1="208" x2="254" y2="208" stroke="#222" />
<text x="262" y="226" font-family="sans-serif" font-size="11" fill="#222">±E corridor</text>
<text x="430" y="210" font-family="sans-serif" font-size="12" fill="#222">21 raw samples → 3 archived points (CR = 7)</text>
<circle cx="470" cy="66" r="3" fill="#777" />
<text x="482" y="70" font-family="sans-serif" font-size="11" fill="#222">raw samples</text>
<rect x="465" y="80" width="10" height="10" fill="#c62828" />
<text x="482" y="89" font-family="sans-serif" font-size="11" fill="#222">archived points (linear between)</text>
<rect x="465" y="98" width="10" height="10" fill="#bbdefb" />
<text x="482" y="107" font-family="sans-serif" font-size="11" fill="#222">tolerance corridor</text>
</svg>

**Example**

```python
import numpy as np


def swinging_door(points, e):
    """
    Simplified swinging door compression.
    points: list of (t, value) with strictly increasing t
    e:      compression deviation (corridor half-width)
    Archives the last sample before the door closes.
    """
    if len(points) < 3:
        return list(points)
    out = [points[0]]
    anchor, prev = points[0], points[0]
    lo, hi = float("-inf"), float("inf")             # feasible slope range
    for t, v in points[1:]:
        dt = t - anchor[0]
        new_lo = max(lo, (v - anchor[1] - e) / dt)
        new_hi = min(hi, (v - anchor[1] + e) / dt)
        if new_lo > new_hi:                           # door closes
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


def max_abs_error(raw, archived):
    """Largest difference between raw samples and linear interpolation of archived points."""
    ta, xa = zip(*archived)
    tr, xr = zip(*raw)
    return float(np.max(np.abs(np.interp(tr, ta, xa) - np.array(xr))))


raw = [(0, 0), (1, 1), (2, 2), (3, 3), (4, 3), (5, 3), (6, 2), (7, 1), (8, 0)]
arc = swinging_door(raw, e=0.1)
print(arc)
print(len(raw) / len(arc), max_abs_error(raw, arc))
```

**Output**

```text
[(0, 0), (3, 3), (5, 3), (8, 0)]
2.25 0.0
```

Nine samples reduce to four archived points. Here the signal consists of straight segments, so reconstruction is exact. Noisy real data gives non-zero error, bounded as described below.

**Error bound.** Because the algorithm archives an actual raw sample rather than a point on the best-fit line, the reconstruction error of omitted samples is not strictly limited to $E$. [Inference: derived from the geometry of the simplified variant above, and not a statement about any specific product] The worst-case error of an omitted sample is at most about $2E$. Commercial implementations differ in which point is archived and in the guarantee they document, so check the product documentation before quoting a bound.

**Typical additional rules.** Real implementations add a minimum interval, a maximum interval (so a flat signal still produces periodic points), and a forced store on quality change or on a change of the tag's configuration.

#### Other Lossy Methods

| Method | Idea | Notes |
| --- | --- | --- |
| Boxcar / backward slope | Store a point when the value leaves a band around the last stored point, or when the slope changes by more than a limit | Simple and fast; less efficient than swinging door on ramps |
| Piecewise linear approximation (PLA) | Fit line segments within a tolerance | Family that includes swinging door |
| Ramer–Douglas–Peucker | Recursively keep points farthest from the straight line between endpoints | Needs the whole batch, so suited to offline reduction rather than streaming |
| Downsampling by averaging | Replace a window with its mean | Loses extremes unless minimum and maximum are also stored |
| Peak-preserving (min/max) decimation | Keep the minimum and maximum of each window | Used for display; preserves visual extremes |

#### Handling Non-Analog Tags

| Tag type | Handling | Reason |
| --- | --- | --- |
| Discrete state, mode, setpoint | Store every change, no tolerance, step interpolation | A transition is information, and a tolerance would drop real changes |
| Counter or totalizer (operational) | Store at a regular interval or on large increments, and compute consumption by differences with rollover handling | Averaging or interpolating a counter is meaningless |
| Counter or totalizer (billing or regulatory) | Store raw readings at fixed intervals, with no lossy compression | Differences of two reconstructed values carry error from both |
| String | Store on change | No numerical interpolation |
| Alarm and event records | Store every record | Events carry no value between occurrences |
| Quality transitions | Always store, even inside a deadband | A bad-quality period must remain visible |
| Chattering digital signal | Debounce or filter at the PLC | Storing every bounce wastes space and obscures real transitions |
| High-frequency waveform | Use trace capture and specialized storage | A general historian is not suited to kilohertz data |

### Lossless Encoding

After lossy reduction, the storage engine encodes the remaining points compactly without further loss.

| Technique | How it works | Where it helps |
| --- | --- | --- |
| Delta encoding of timestamps | Store differences between consecutive timestamps | Regular or near-regular sampling |
| Delta-of-delta encoding | Store differences of the differences, which are mostly zero for regular data | Periodic data with small jitter |
| XOR encoding of floating-point values | XOR consecutive values and store only the changed bit pattern, since similar values share leading bits | Slowly changing analogs |
| Scaled-integer storage | Store raw instrument counts plus a scale and offset | Signals from 12 to 16-bit inputs, which then delta-encode well |
| Run-length and dictionary encoding | Replace repeats or repeated strings with counts and codes | States, quality codes, tag IDs, text |
| General-purpose codecs (for example LZ4, zstd, gzip) | Byte-level redundancy removal over blocks | Applied after the domain-specific encodings |
| Columnar storage | Store each column contiguously so similar values compress together | Time-series databases and archive file formats |

**Example: delta-of-delta on timestamps**

```python
def delta_of_delta(ts):
    """Return (first timestamp, first delta, list of delta-of-deltas)."""
    deltas = [b - a for a, b in zip(ts, ts[1:])]
    dod = [b - a for a, b in zip(deltas, deltas[1:])]
    return ts[0], deltas[0], dod


ts_ms = [1700000000000, 1700000001000, 1700000002000,
         1700000003001, 1700000004001, 1700000005001]
print(delta_of_delta(ts_ms))
```

**Output**

```text
(1700000000000, 1000, [0, 1, -1, 0])
```

The six 64-bit timestamps become one full timestamp, one delta, and four small integers that need only a few bits each. Columnar time-series stores and several time-series engines use this idea. Exact bit layouts vary by product.

**Measuring a codec on real data.** The effect of byte-level compression depends strongly on the data, so measure rather than assume:

```python
import struct
import zlib


def pack_raw(values):
    return struct.pack(f"<{len(values)}d", *values)


def pack_scaled_delta(values, scale=100.0):
    ints = [round(v * scale) for v in values]
    deltas = [ints[0]] + [b - a for a, b in zip(ints, ints[1:])]
    return struct.pack(f"<{len(deltas)}i", *deltas)         # assumes deltas fit in 32 bits


def ratio(values):
    raw = pack_raw(values)
    enc = zlib.compress(pack_scaled_delta(values), level=6)
    return len(raw) / len(enc)

# ratio(list_of_floats) -> compare against zlib.compress(pack_raw(values)) on your own data
```

Scaled-integer delta encoding is lossless only if the original values are exact multiples of $1/\text{scale}$. If they are not, it is lossy at the resolution of the scale, so set the scale from the instrument resolution and document it.

### Implementing Compression in the PLC

PLC-side reduction reduces network and collector load and keeps local buffers small. Platform-specific data types (such as `LREAL`) and conversion function names vary, so adapt to the target controller. The following IEC 61131-3 Structured Text function block implements the swinging-door algorithm described above. It processes one sample per call and outputs a point whenever one should be stored.

```iecst
FUNCTION_BLOCK FB_SwingingDoor
VAR_INPUT
    Execute      : BOOL;            // TRUE for one call per new sample
    T            : LREAL;           // Sample time in seconds (monotonic; only differences are used)
    X            : REAL;            // Sample value
    Quality      : BYTE;            // 0 = good; any change forces a stored point
    Dev          : REAL;            // Compression deviation E (engineering units)
    MaxIntervalS : LREAL := 3600.0; // Heartbeat: force a point after this interval
END_VAR
VAR_OUTPUT
    Archive : BOOL;                 // One-call pulse: OutT, OutX, OutQ hold a point to store
    OutT    : LREAL;
    OutX    : REAL;
    OutQ    : BYTE;
END_VAR
VAR
    Init   : BOOL;
    AnchT  : LREAL;
    AnchX  : LREAL;
    PrevT  : LREAL;
    PrevX  : LREAL;
    LastQ  : BYTE;
    Lo     : LREAL;
    Hi     : LREAL;
    NewLo  : LREAL;
    NewHi  : LREAL;
    Dt     : LREAL;
    Xl     : LREAL;
    Dl     : LREAL;
END_VAR

Archive := FALSE;
IF NOT Execute THEN
    RETURN;
END_IF;

Xl := REAL_TO_LREAL(X);
Dl := REAL_TO_LREAL(MAX(Dev, 0.0));

// First sample or quality transition: always store and restart the corridor
IF (NOT Init) OR (Quality <> LastQ) THEN
    Archive := TRUE;
    OutT := T;  OutX := X;  OutQ := Quality;
    AnchT := T; AnchX := Xl;
    PrevT := T; PrevX := Xl;
    Lo := -1.0E300;  Hi := 1.0E300;
    LastQ := Quality;
    Init := TRUE;
    RETURN;
END_IF;

Dt := T - AnchT;
IF Dt <= 0.0 THEN
    RETURN;                          // Ignore duplicate or backward time
END_IF;

NewLo := MAX(Lo, (Xl - AnchX - Dl) / Dt);
NewHi := MIN(Hi, (Xl - AnchX + Dl) / Dt);

IF NewLo > NewHi THEN
    // Door closes: store the previous sample and re-anchor there
    Archive := TRUE;
    OutT := PrevT;  OutX := LREAL_TO_REAL(PrevX);  OutQ := LastQ;
    AnchT := PrevT; AnchX := PrevX;
    Dt := T - AnchT;
    Lo := (Xl - AnchX - Dl) / Dt;
    Hi := (Xl - AnchX + Dl) / Dt;
ELSIF Dt >= MaxIntervalS THEN
    // Heartbeat: store the current sample so a flat signal is still recorded
    Archive := TRUE;
    OutT := T;  OutX := X;  OutQ := Quality;
    AnchT := T; AnchX := Xl;
    Lo := -1.0E300;  Hi := 1.0E300;
ELSE
    Lo := NewLo;
    Hi := NewHi;
END_IF;

PrevT := T;
PrevX := Xl;
```

**Notes and caveats**

- The heartbeat branch stores the current sample directly and does not preserve the corridor guarantee for earlier samples in that segment. It exists to prove the signal is alive.
- On a quality change, the block stores the new sample only. Downstream consumers should treat a point with bad quality as a break in the line, and should not interpolate across it.
- Call the block once per new sample, from a periodic task. Time can come from any monotonic source, since only differences are used.
- Compressing in the PLC means the original samples are gone. If a downstream historian also applies swinging door, the errors compound, so apply compression at one stage only, or reduce the later stage's tolerance accordingly.
- Run logging blocks in a lower-priority task than time-critical control logic, and compare maximum scan time before and after enabling them.

### Choosing Parameters

| Parameter | Guidance |
| --- | --- |
| Exception deadband | At or above instrument noise (several times $\sigma$ as a starting point), and above one quantization step |
| Minimum interval | At least the useful response time of the signal, and long enough to limit the rate during upsets |
| Maximum interval (heartbeat) | Short enough that a stalled signal is detected, for example 1 to 60 minutes for process analogs |
| Compression deviation $E$ | A fraction of the instrument accuracy or of the span (for example, 0.1 to 1 % of span is a common starting range, which is a rule of thumb and not a standard). Smaller values keep more detail. |
| Interpolation mode | Linear for compressed continuous analogs, step for states and setpoints |
| Per-tag overrides | Critical, regulated, or fast-changing tags often need tighter or no compression |

**Document the settings.** Compression settings are part of the data's meaning, so keep them with the tag metadata and under change control:

```yaml
# Generic example of per-tag reduction metadata (not tied to a specific product)
tag:
  name: Plant1.TankFarm.T101.Level
  type: continuous_analog
  units: "%"
  noise_sigma: 0.07          # measured on 2026-11-10, quiet period
  exception:
    deadband: 0.25           # about 3.5 x sigma
    min_interval_ms: 1000
    max_interval_ms: 60000
  compression:
    algorithm: swinging_door
    deviation: 0.30
    max_interval_ms: 3600000
  interpolation: linear
  rationale: "Resolves level changes of 0.5 % or more; alarm limits at 80 and 92 %"
  revision: 3
  changed: 2026-11-17
```

Link the settings to the purpose of the tag. A level tag with an alarm limit at 80 % needs a compression deviation well below the margin that matters at that limit.

### Effects of Compression on Analysis

- **Reconstructed values are estimates.** Between stored points, a value is interpolated. Its error is limited by the tolerance, but it is not a measurement.
- **Short peaks can disappear.** A spike narrower than the tolerance may leave no trace. Peak values reported from compressed data can understate real extremes by up to the pointwise error bound.
- **Point count is not activity-neutral.** The number of stored points reflects signal activity. Statistics computed over stored rows (counts, plain averages) are biased toward active periods, so averages should be time-weighted.
- **Aggregate errors are bounded.** The time-weighted average of a reconstruction differs from the true average by at most the maximum pointwise error:

$$\left| \bar{x}_{recon} - \bar{x}_{true} \right| \le \varepsilon_{max}$$

- **Errors add across generations.** If stage $k$ reconstructs within $\varepsilon_k$ of its input, the end-to-end error in the worst case is about

$$\varepsilon_{total} \lesssim \sum_{k} \varepsilon_k$$

Compressing at the PLC, the collector, the server, and an enterprise replica therefore stacks the tolerances. Apply the lossy step once, or budget the sum.

- **Alarm and trigger logic should not rely on compressed history.** Real-time alarm detection runs in the PLC on uncompressed values. Compressed history is for review.
- **Investigations may need more detail than the archive holds.** Where a transient must be analyzed, use triggered high-speed capture in the PLC (with pre-trigger buffering) and keep those captures under their own retention rule.

#### Measuring Compression Quality

| Metric | Definition | Use |
| --- | --- | --- |
| Compression ratio | $CR = N_{in}/N_{out}$ | Storage benefit |
| Maximum absolute error | $\max_i \left| x_i - \hat{x}_i \right|$ | Worst case against requirements |
| Root-mean-square error | $\sqrt{\frac{1}{N}\sum_i (x_i - \hat{x}_i)^2}$ | Typical error |
| Peak retention | Fraction of true local maxima and minima reproduced within tolerance | Suitability for extremes analysis |
| Time-weighted average difference | $\left|\bar{x}_{recon} - \bar{x}_{true}\right|$ | Suitability for reporting |

Evaluate these on a representative sample of raw data before choosing settings for a class of tags. The `max_abs_error` helper in the swinging-door example above computes the first metric.

### Retention

#### Retention Drivers

| Driver | Examples | Effect on the policy |
| --- | --- | --- |
| Regulatory and quality | Batch and release records in regulated manufacturing | Fixed minimum period, often tied to product life or a rule; records must stay trustworthy and retrievable |
| Environmental permits | Continuous monitoring of emissions or effluent | Fixed minimum period set by the permit or regulation |
| Safety and incident investigation | Data surrounding trips, incidents, and near misses | Retain beyond the routine period until the investigation and follow-up close |
| Contractual | Customer traceability, warranties, service agreements | Period set by contract |
| Operational | Troubleshooting, tuning, and reporting | Months at full resolution, longer at coarse resolution |
| Analytics and modeling | Multi-year baselines for models | Years at coarse resolution |
| Cost and capacity | Storage, backup, and query cost | Pushes data toward lower tiers and shorter raw retention |
| Data protection | Operator identifiers and personal data in logs | Follow the organization's data protection policy |

Periods differ by industry, jurisdiction, and company policy, and several can apply to the same data. Confirm requirements with the quality, environmental, legal, and safety owners. This item does not provide compliance advice.

#### Tiered Retention

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" role="img" aria-label="Tiered retention timeline">
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Tiered Retention Timeline (svg_diagram)</text>
<line x1="180" y1="46" x2="180" y2="232" stroke="#bbb" stroke-dasharray="4,4" />
<line x1="360" y1="46" x2="360" y2="232" stroke="#bbb" stroke-dasharray="4,4" />
<line x1="540" y1="46" x2="540" y2="232" stroke="#bbb" stroke-dasharray="4,4" />
<rect x="60" y="56" width="120" height="30" rx="5" fill="#e3f2fd" stroke="#1565c0" />
<text x="68" y="76" font-family="sans-serif" font-size="12" fill="#222">Raw, compressed</text>
<text x="190" y="76" font-family="sans-serif" font-size="11" fill="#222">full detail, 90 days (illustrative)</text>
<rect x="60" y="100" width="300" height="30" rx="5" fill="#e8f5e9" stroke="#2e7d32" />
<text x="68" y="120" font-family="sans-serif" font-size="12" fill="#222">1-minute rollups (key tags)</text>
<text x="370" y="120" font-family="sans-serif" font-size="11" fill="#222">avg, min, max, count: 2 years</text>
<rect x="60" y="144" width="480" height="30" rx="5" fill="#fff8e1" stroke="#f9a825" />
<text x="68" y="164" font-family="sans-serif" font-size="12" fill="#222">1-hour rollups (all tags)</text>
<text x="550" y="164" font-family="sans-serif" font-size="11" fill="#222">mergeable aggregates: 10 years</text>
<rect x="60" y="188" width="640" height="30" rx="5" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="68" y="208" font-family="sans-serif" font-size="12" fill="#222">Cold archive and regulated records: retained per rule, verified, access-controlled</text>
<line x1="60" y1="240" x2="730" y2="240" stroke="#444" stroke-width="1.5" />
<text x="60" y="258" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">now</text>
<text x="180" y="258" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">90 days</text>
<text x="360" y="258" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">2 years</text>
<text x="540" y="258" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">10 years</text>
<text x="700" y="258" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">age (non-linear)</text>
</svg>

| Tier | Contents | Storage class | Illustrative retention |
| --- | --- | --- | --- |
| Hot | Compressed raw points | Fast local storage | 30 to 180 days |
| Warm | Minute or shift rollups for key tags, compressed older raw chunks | Standard storage | 1 to 3 years |
| Cold | Hourly or daily rollups, exported raw partitions, regulated records | Cheap or object storage, with integrity checks | Years to decades, set by rule |

These figures are examples. Real values come from the drivers above.

#### Downsampling with Mergeable Aggregates

A rollup is useful only if it can answer later questions. Store aggregates that can be merged into coarser ones without error:

| Aggregate | Stored fields | How to merge windows |
| --- | --- | --- |
| Time-weighted average | $\sum x_i \Delta t_i$ and $\sum \Delta t_i$ (duration with good data) | Sum both, then divide |
| Minimum, maximum | Per-window values | Minimum of minima, maximum of maxima |
| Count | Number of stored points | Sum |
| First, last | Value at the window edges | First of the first window, last of the last |
| Sum of squares (for variance) | $\sum x_i^2 \Delta t_i$ | Sum, then compute variance from totals |
| Coverage | Good-quality duration over window length | Sum durations over total time |
| Counter delta | Consumption in the window | Sum |

The merged time-weighted average over windows $j$ is

$$\bar{x} = \frac{\sum_j N_j}{\sum_j D_j}$$

where $N_j = \sum_i x_i \Delta t_i$ and $D_j = \sum_i \Delta t_i$ for window $j$. Averaging the window averages is wrong when windows have different coverage.

```sql
CREATE TABLE tag_rollup_1h (
    tag_id    INTEGER      NOT NULL,
    bucket    TIMESTAMPTZ  NOT NULL,      -- start of the UTC hour
    twa_num   DOUBLE PRECISION,           -- sum of value * seconds held
    dur_s     DOUBLE PRECISION,           -- seconds with good-quality data
    sq_num    DOUBLE PRECISION,           -- sum of value^2 * seconds held
    min_v     DOUBLE PRECISION,
    max_v     DOUBLE PRECISION,
    n         INTEGER,
    first_v   DOUBLE PRECISION,
    last_v    DOUBLE PRECISION,
    PRIMARY KEY (tag_id, bucket)
);

-- Merge hourly rows into UTC days without losing correctness
SELECT tag_id,
       date_trunc('day', bucket AT TIME ZONE 'UTC') AS day_utc,
       SUM(twa_num) / NULLIF(SUM(dur_s), 0)         AS twa,
       MIN(min_v)                                   AS min_v,
       MAX(max_v)                                   AS max_v,
       SUM(n)                                       AS n,
       SUM(dur_s) / 86400.0                         AS coverage     -- for a 24 h day
FROM   tag_rollup_1h
GROUP  BY tag_id, day_utc;
```

Local-time shifts and production days are built from UTC hourly rows at query time. On daylight-saving transition days those days contain 23 or 25 hours, so totals differ from a normal day.

**Rollups can be larger than compressed raw data.** When compression already reduces a slow signal to a few points per hour, a one-minute rollup stores 60 rows per hour and may exceed the raw size. Rollups then serve query speed and fixed resolution, not space saving. Build fine rollups only for tags that need them.

#### Implementing Retention in a Time-Series Database

The following uses TimescaleDB on PostgreSQL as an example. Function names and options vary between versions, so confirm them against the installed version.

```sql
-- Time-partitioned raw table (chunks of one day)
SELECT create_hypertable('tag_log', 'ts_utc', chunk_time_interval => INTERVAL '1 day');

-- Columnar compression of older raw chunks (lossless storage encoding)
ALTER TABLE tag_log SET (
    timescaledb.compress,
    timescaledb.compress_segmentby = 'tag_id',
    timescaledb.compress_orderby   = 'ts_utc DESC'
);
SELECT add_compression_policy('tag_log', INTERVAL '7 days');

-- Drop raw chunks older than the raw retention period
SELECT add_retention_policy('tag_log', INTERVAL '90 days');
```

Dropping a time-partitioned chunk is a cheap metadata operation compared with deleting rows one by one, which is a main reason to partition by time. When rollups are maintained by automatic refresh, the refresh window must not reach back into data that retention has already removed, or the rollup could be recalculated from missing data. Check how the product handles rollups when raw data expires. Other engines express the same ideas differently, for example as per-bucket retention periods or as storage tiers.

#### Retention Inside the PLC

PLC storage is small, so retention is usually a rolling window:

- **Ring buffers** hold the most recent $N$ records and overwrite the oldest. The window length is $N / R_{rec}$ for an average record rate $R_{rec}$.
- **Rotating files** on a memory card keep a fixed number of files. The window is the number of files multiplied by the rotation period.
- **Trace memory** holds recent high-speed captures until they are transferred.
- **Retentive memory** holds counters and state across power cycles. Frequent writes to flash-based retentive memory can exceed its endurance, so check the CPU documentation.

```iecst
FUNCTION_BLOCK FB_LogFileRotation
VAR_INPUT
    Rotate   : BOOL;                 // Rising edge starts a new file (daily clock or size limit)
    MaxFiles : INT := 30;            // Number of files kept (minimum effective value is 2)
    Prefix   : STRING[20] := 'LOG_';
END_VAR
VAR_OUTPUT
    FileIndex : INT;
    FileName  : STRING[40];
    NewFile   : BOOL;                // One-scan pulse: close the current file, open FileName for overwrite
END_VAR
VAR
    rt     : R_TRIG;
    EffMax : INT;
END_VAR
// Declare FileIndex retentive so rotation continues after a restart (platform-specific)

EffMax := MAX(MaxFiles, 2);
rt(CLK := Rotate);
NewFile := FALSE;

IF rt.Q THEN
    FileIndex := (FileIndex + 1) MOD EffMax;     // Wraps around: the oldest file is overwritten
    NewFile := TRUE;
END_IF;

FileName := CONCAT(CONCAT(Prefix, INT_TO_STRING(FileIndex)), '.csv');
```

**Notes and caveats**

- The file opened for a new index must be opened in truncate (overwrite) mode, or old data will be appended to.
- File indexes are not chronological. Write a timestamp in a header or in the first record, so a reader can order the files.
- Copy files to a collector or server before they are overwritten, because rotation silently destroys the oldest data.
- Monitor free space and the age of the oldest file, and alarm before data is lost.

A scheduled job on the collector side can prune transferred files, with safeguards against deleting recent data:

```python
import time
from pathlib import Path


def prune(directory, pattern, keep_days, min_keep=3, dry_run=True):
    """
    Remove files older than keep_days, always keeping the newest min_keep files.
    Run with dry_run=True first, and only prune files already archived and verified.
    """
    cutoff = time.time() - keep_days * 86400
    files = sorted(Path(directory).glob(pattern),
                   key=lambda p: p.stat().st_mtime, reverse=True)
    protected = set(files[:min_keep])
    removed = []
    for p in files:
        if p in protected:
            continue
        if p.stat().st_mtime < cutoff:
            removed.append(p)
            if not dry_run:
                p.unlink()
    return removed


for p in prune("/data/plc_logs", "LINE2_*.csv", keep_days=30, dry_run=True):
    print("would remove", p)
```

#### Archiving to Cold Storage

Before raw data is deleted for being past its hot-tier retention, regulated or high-value data should be exported to a durable format, with an integrity manifest. The following exports one UTC day from PostgreSQL to a compressed CSV file and records a SHA-256 checksum.

```python
import gzip
import hashlib
import json
from datetime import date, datetime, timedelta, timezone

import psycopg2


def export_day(dsn, day: date, out_dir: str):
    start = datetime(day.year, day.month, day.day, tzinfo=timezone.utc)
    end = start + timedelta(days=1)
    sql = (
        "COPY (SELECT tag_id, ts_utc, value, quality FROM tag_log "
        f"WHERE ts_utc >= '{start.isoformat()}' AND ts_utc < '{end.isoformat()}' "
        "ORDER BY tag_id, ts_utc) TO STDOUT WITH CSV HEADER"
    )
    path = f"{out_dir}/tag_log_{start:%Y%m%d}.csv.gz"

    pg = psycopg2.connect(dsn)
    try:
        with pg.cursor() as cur, gzip.open(path, "wb") as f:
            cur.copy_expert(sql, f)
    finally:
        pg.close()

    sha = hashlib.sha256()
    size = 0
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            sha.update(chunk)
            size += len(chunk)

    manifest = {
        "file": path,
        "window_utc": [start.isoformat(), end.isoformat()],
        "bytes": size,
        "sha256": sha.hexdigest(),
        "created_utc": datetime.now(timezone.utc).isoformat(),
    }
    with open(path + ".manifest.json", "w", encoding="utf-8") as m:
        json.dump(manifest, m, indent=2)
    return manifest
```

The date argument is a validated `date` object, which keeps the generated SQL literal safe. Store the manifest separately from the data, test restoring a sample, and keep the tag dictionary and metadata versions with the export, because the files cannot be interpreted without them.

#### Legal Holds, Deletion, and Audit

- **Check holds before deleting.** A retention job should consult a register of legal holds and open investigations, and skip any data they cover.
- **Verify before removing.** Delete raw data only after rollups or archives are built, checksummed, and sampled by a restore test.
- **Audit the deletion.** Record what was removed, the time range, the policy that authorized it, and who or what ran it.
- **Control who can change policy.** Retention settings are privileged configuration. Changes should follow a change process with approval.
- **Handle edits separately.** Corrections to archived values must keep the original recoverable, with reason and editor recorded.

#### Lifecycle

```mermaid
flowchart TD
    A["Point accepted and compressed"] --> B["Hot tier: compressed raw archive"]
    B --> C{"Age beyond raw retention?"}
    C -->|No| B
    C -->|Yes| D{"Legal hold or open investigation?"}
    D -->|Yes| E["Keep and flag for review"]
    D -->|No| F{"Rollups built and verified?"}
    F -->|No| G["Build and verify rollups"]
    G --> F
    F -->|Yes| H{"Long-term raw copy required?"}
    H -->|Yes| I["Export to cold archive with checksum and restore test"]
    H -->|No| J["Drop raw partition and write audit record"]
    I --> J
    J --> K["Rollups remain until their own retention expires"]
    K --> L{"Rule allows deletion?"}
    L -->|Yes| M["Delete and audit"]
    L -->|No| N["Keep in cold tier"]
```

### Sizing Retention

Total storage across tiers is

$$S_{total} = \sum_{k} R_k \cdot T_k \cdot B_k$$

where tier $k$ has record rate $R_k$ (records per second), retention period $T_k$ (seconds), and bytes per record $B_k$. Indexes, replication, and backups multiply this, so add a margin.

**Example**

A plant has 20,000 tags updating on average every 5 s at the source. Combined exception and compression reduction is 8:1, and a stored point costs 12 bytes.

- Stored rate: $20{,}000 / (5 \times 8) = 500$ points per second
- Raw volume: $500 \times 12 \times 86{,}400 = 518.4$ MB per day
- One-minute rollups carry 40 bytes per row, so 1,440 rows per tag per day give 57.6 kB per tag per day
- Hourly rollups give 24 rows of 40 bytes, so 960 bytes per tag per day

| Tier | Scope | Retention | Volume per day | Total |
| --- | --- | --- | --- | --- |
| Raw compressed | All 20,000 tags | 90 days | 518.4 MB | about 46.7 GB |
| 1-minute rollups | 2,000 key tags | 730 days | 115.2 MB | about 84.1 GB |
| 1-hour rollups | All 20,000 tags | 3,650 days | 19.2 MB | about 70.1 GB |
| **Tiered total** |  |  |  | **about 201 GB** |

Keeping the raw compressed data for ten years would take $518.4 \times 3650 \approx 1.89$ TB, so the tiered plan needs roughly one ninth of the space. If one-minute rollups were built for all 20,000 tags, they would add 1.152 GB per day, more than the raw compressed data, which illustrates why rollups should be selective. These are illustrative figures. Actual volume depends on signal behavior, settings, indexing, and the storage format, so validate with a pilot of representative tags.

### Data Integrity, Security, and Compliance

- **Integrity of archives.** Use checksums, store manifests separately, and test restores. Encrypt archives that leave the production environment.
- **Immutability for regulated records.** Where records must not be altered, use write-once or access-restricted storage and keep audit trails of every access and change.
- **Access control.** Limit who can change compression, retention, and deletion settings, and log those changes.
- **Time and metadata.** Keep UTC timestamps, quality flags, units, and versioned tag metadata with every tier, because compressed or rolled-up data is hard to interpret without them.
- **Regulated environments.** Requirements such as FDA 21 CFR Part 11 or EU GMP Annex 11 can apply to electronic records, covering audit trails, validated systems, and the ALCOA+ principles. Compression and downsampling of such records should be justified, documented, and validated, and confirmed with the quality or compliance function.
- **Network and credentials.** Collectors and archive jobs need least-privilege accounts, and secrets belong in a secrets manager, not in scripts.

### Testing and Validation

| Test | Expected result |
| --- | --- |
| Inject a known ramp with noise | Compressed archive reconstructs the signal within the documented error |
| Hold a signal constant | Heartbeat points appear at the maximum interval |
| Inject a spike narrower than the tolerance | Behavior is understood and documented (retained or dropped) |
| Flip signal quality inside the deadband | A quality-change record is stored |
| Toggle a state | Every transition is stored with no tolerance applied |
| Counter rollover and reset | Rollover gives a correct delta, and a reset is flagged |
| Merge hourly rollups into days | Result equals a direct calculation from the underlying data |
| Run retention with a hold in place | Held data is not deleted |
| Run retention without a verified rollup | Deletion is blocked |
| Restore an archived day | Row count and checksum match the manifest |
| Check generational error | Error after all stages stays within the budget |
| Daylight-saving transition day | Shift and day reports show 23 or 25 hours correctly |

Repeat these tests after a change to compression settings, retention policy, product version, or storage layout.

### Troubleshooting

| Symptom | Probable causes | Checks |
| --- | --- | --- |
| Archive grows far faster than expected | Deadband below noise, noisy tags, chattering states | Noise estimate, deadband, debounce at the PLC |
| Flat-looking trends | Deadband or compression too wide, stale value held after a failure | Tag settings, quality, heartbeat records |
| Missing peaks in reports | Compression tolerance too wide, min/max not stored in rollups | Settings, rollup fields, raw capture |
| Averages differ between reports | Arithmetic mean of rows versus time-weighted mean, averaging of averages | Aggregation method, mergeable fields |
| Rollups disagree with raw data | Rollup built before late data arrived, or refresh window reached deleted data | Late-data handling, refresh policy versus retention |
| Rollups larger than raw data | Fine rollups on slow, strongly compressed tags | Rollup scope, point density |
| Totals too high | Counter reset treated as rollover | Plausibility limit on counter deltas |
| Old data suddenly gone | Retention job ran without a hold check, or wrong interval | Policy configuration, job audit log |
| Archive restore fails | Corrupt export, missing metadata, format drift | Checksum, manifest, tag dictionary version |
| PLC files overwritten before transfer | Rotation faster than collection | Rotation period, collection schedule, free-space alarm |
| Trends change after a settings edit | Unversioned compression or scaling change | Tag configuration history |

### Common Pitfalls

- **Compressing states and counters with a tolerance.** Transitions and totals are corrupted.
- **Deadband below the noise level.** Noise creates records, and compression gains disappear.
- **Applying lossy compression at several stages.** Errors stack, and nobody knows the total.
- **Averaging stored rows or averaging averages.** Active periods are overweighted, and windows with different coverage are mixed incorrectly.
- **Rollups without minimum, maximum, count, and coverage.** Extremes and data quality cannot be recovered later.
- **Choosing retention only from storage cost.** Regulatory, safety, and contractual needs are missed.
- **No holds or verification before deletion.** Data needed for an investigation or an audit is lost.
- **Archives without metadata.** Files cannot be interpreted after scaling and unit changes.
- **Untested restores.** An archive that cannot be read gives no protection.
- **Unversioned settings.** Historical data is misread once compression or scaling changes.
- **Relying on compressed history for alarm logic or billing.** These need raw, real-time, or fixed-interval data.
- **Silent rotation in the PLC.** The oldest data disappears with no notice or alarm.

### Best Practices Checklist

- Classify each tag (analog, state, counter, event) and choose reduction rules from the class.
- Estimate noise per tag, set the deadband above it, and document compression settings and their rationale in versioned metadata.
- Apply lossy compression at one defined stage, and budget the error where more than one stage exists.
- Always store quality transitions, state changes, events, and regulated totals without lossy compression.
- Use a heartbeat so a silent signal can be told from a dead one.
- Time-weight analog aggregates, and use delta arithmetic with plausibility checks for counters.
- Store mergeable rollups (time-weighted components, min, max, count, first, last, coverage) and build fine rollups only for tags that need them.
- Derive retention periods from regulation, safety, contract, and operational needs, with the owners of each.
- Tier storage by age, and size it with a calculation validated by a pilot.
- Verify rollups and archives (checksums and restore tests) before deleting raw data, and check legal holds first.
- Audit every deletion and every change to compression or retention policy.
- Monitor storage, rotation age, and ingest rate, and alarm before data is lost.
- Re-test after product upgrades, settings changes, and migrations.

**Conclusion**

Compression and retention determine what the plant remembers and for how long. Lossless encoding is free of risk, while lossy steps such as deadbands, swinging-door compression, and downsampling trade detail for space, and that trade must match the signal type and the questions the data will answer. A sound design measures noise, sets tolerances per tag, applies lossy reduction once, keeps states, events, and regulated totals exact, and stores rollups that can be merged without error. Retention policy then assigns each form of data a lifetime based on regulatory, safety, contractual, and operational needs, with verified archives, hold checks, and audited deletion. Documented and tested, these choices keep the archive affordable and trustworthy over its whole life.

**Related Topics**

- Data Logging in PLCs
- Time Series Data Fundamentals
- Process Historians
- Tag Compression Algorithms (Deadband and Swinging Door)
- Exception Reporting and Report-by-Exception Design
- Downsampling, Rollups, and Continuous Aggregates
- Backup, Restore, and Disaster Recovery for Historians
- Electronic Records and Audit Trails (21 CFR Part 11)
- Data Lifecycle Management and Archival Formats
- Trace and High-Speed Capture Functions
- Totalizers, Counters, and Energy Calculations
- Industrial Cybersecurity for Data Pipelines (IEC 62443)