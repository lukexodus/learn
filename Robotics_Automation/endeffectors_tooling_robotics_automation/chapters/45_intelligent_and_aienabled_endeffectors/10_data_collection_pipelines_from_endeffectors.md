## Data Collection Pipelines from End-Effectors


### Overview and Goals

A **data collection pipeline** for an end-effector (gripper, suction tool, screwdriver, welding torch, dispenser, spindle, tool changer) is the chain of hardware interfaces, software services, and storage conventions that turns raw physical signals into **time-aligned, annotated, versioned datasets**. These datasets feed monitoring, learning, process analytics, and traceability.

| Goal | Typical downstream consumer |
| --- | --- |
| Training grasp-success, slip, and contact-state models | Supervised and self-supervised learning |
| Imitation-learning demonstrations (observations + actions) | Behavior cloning, diffusion policies, VLA-style models |
| Condition monitoring and anomaly baselines | Health indices, anomaly detectors |
| Process quality traceability (torque-angle, weld, dispense) | MES / QMS records |
| Simulation calibration and digital-twin identification | System identification, sim-to-real tuning |
| Regression testing of tooling firmware and controllers | CI replay |

**Key Points**

- A pipeline is defined by what it guarantees: **timestamp fidelity, completeness, schema stability, reproducibility, and provenance**. Model quality is bounded by these properties.
- End-effector data is **multi-rate** (kHz motor current, 30 to 120 Hz video, event-driven digital I/O, per-cycle process results) and **multi-modal**, so alignment is the central difficulty.
- Context (part ID, recipe, tool serial, calibration version, operator, ambient conditions) must be captured with every episode. Without it, the data cannot be interpreted or reused.
- Behavior of fieldbuses, drivers, and clocks varies by hardware and software stack. Figures in this reference are typical ranges and must be verified on the target installation.

### Signal Sources and Data Taxonomy

| Source | Typical content | Typical rate | Interface examples |
| --- | --- | --- | --- |
| Joint / finger encoders | Width, position, velocity | 1 to 10 kHz internal, 100 Hz to 1 kHz logged | EtherCAT, CANopen, serial, vendor SDK |
| Motor drive | Current, torque estimate, temperature, fault codes | 1 to 20 kHz internal, 100 Hz to 1 kHz logged | EtherCAT, CANopen, Modbus |
| Wrist or finger force/torque | 6-axis wrench, load cells | 500 Hz to 8 kHz | EtherCAT, Ethernet streaming, analog, USB |
| Tactile arrays / vision-based tactile | Pressure maps, marker displacement, images | 30 Hz to 1 kHz | USB, SPI, Ethernet |
| Pneumatic / vacuum | Pressure, flow, valve state, cycle counters | 10 Hz to 1 kHz | IO-Link, analog, fieldbus |
| Wrist or scene camera | RGB, depth, infrared | 30 to 120 fps | USB3, GigE Vision, MIPI |
| IMU / accelerometer | Acceleration, angular rate, vibration | 1 to 50 kHz | SPI, I2C, analog |
| Process equipment | Torque-angle curves, arc data, dispense flow | Per-cycle or per-sample | Vendor protocols, fieldbus |
| Robot state | Joint states, TCP pose, speed, program counter | 125 Hz to 1 kHz | RTDE-style streams, ROS 2, OPC UA |
| Discrete I/O and PLC | Part-present, door, cylinder end-position sensors | Event-driven | Digital I/O, PROFINET, EtherNet/IP |
| Commands / actions | Target width, force limit, valve command | Control rate | Same channel as controller |
| Context | Part ID, recipe, tool serial, calibration ID | Per-episode | MES, PLC tags, config registry |

**Data classes**

- **Streams**: continuous, uniformly or nearly uniformly sampled (current, force, pressure).
- **Events**: irregular, timestamped discrete occurrences (valve open, part detected, fault raised).
- **Frames / blobs**: images, depth, tactile images, usually stored in a separate compressed channel.
- **Results**: one record per cycle (final torque, pass/fail).
- **Metadata**: static or slowly varying descriptors.

### Pipeline Architecture

(svg_diagram) of the reference architecture:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 270" width="100%" role="img" aria-label="End-effector data collection pipeline">
<text x="490" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">End-Effector Data Collection Pipeline (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">
<rect x="20" y="60" width="140" height="80" rx="8" />
<rect x="180" y="60" width="140" height="80" rx="8" />
<rect x="340" y="60" width="140" height="80" rx="8" />
<rect x="500" y="60" width="140" height="80" rx="8" />
<rect x="660" y="60" width="140" height="80" rx="8" />
<rect x="820" y="60" width="140" height="80" rx="8" />
</g>
<g font-family="sans-serif" font-size="12" fill="currentColor" text-anchor="middle">
<text x="90" y="95" font-weight="bold">1. Sources</text>
<text x="90" y="115">encoders, F/T, P, cam</text>
<text x="250" y="95" font-weight="bold">2. Acquisition</text>
<text x="250" y="115">drivers, fieldbus</text>
<text x="410" y="95" font-weight="bold">3. Sync + Buffer</text>
<text x="410" y="115">timestamps, ring buf</text>
<text x="570" y="95" font-weight="bold">4. Segmentation</text>
<text x="570" y="115">episodes, phases</text>
<text x="730" y="95" font-weight="bold">5. Storage</text>
<text x="730" y="115">HDF5, Parquet, MCAP</text>
<text x="890" y="95" font-weight="bold">6. QA + Serve</text>
<text x="890" y="115">validate, version</text>
<text x="490" y="215" font-size="12">Config, calibration registry, schema, and context metadata feed stages 2 to 6</text>
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none" marker-end="url(#arrDC)">
<line x1="160" y1="100" x2="178" y2="100" />
<line x1="320" y1="100" x2="338" y2="100" />
<line x1="480" y1="100" x2="498" y2="100" />
<line x1="640" y1="100" x2="658" y2="100" />
<line x1="800" y1="100" x2="818" y2="100" />
</g>
<g stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" fill="none">
<line x1="250" y1="195" x2="250" y2="140" />
<line x1="410" y1="195" x2="410" y2="140" />
<line x1="570" y1="195" x2="570" y2="140" />
<line x1="730" y1="195" x2="730" y2="140" />
<line x1="890" y1="195" x2="890" y2="140" />
</g>
</svg>

```mermaid
flowchart TD
    A[End-effector sensors and drives] --> B[Device drivers and fieldbus clients]
    B --> C[Timestamping at source or at driver]
    C --> D[Per-channel ring buffers]
    D --> E{Segmenter: phase and event detection}
    E -- trigger --> F[Episode assembler with pre and post window]
    E -- no trigger --> D
    F --> G[Resample or hold to common timeline]
    G --> H[Schema validation and quality checks]
    H -- pass --> I[Write episode: HDF5, Parquet, MCAP, video]
    H -- fail --> J[Quarantine and alert]
    I --> K[Catalog and version registry]
    K --> L[Training, monitoring, analytics, replay]
    M[Context: part ID, recipe, calibration ID] --> F
    N[Config and schema registry] --> B
    N --> H
```

**Deployment tiers**

| Tier | Role | Typical latency scale |
| --- | --- | --- |
| In-tool firmware | High-rate sampling, hardware timestamps, local triggers | microseconds to ms |
| Robot controller / PLC | Deterministic cycle data, discrete events | ms |
| Edge computer | Multi-sensor capture, sync, buffering, episode writing | ms to seconds |
| Plant server / cloud | Cataloging, long-term storage, labeling, training | seconds to days |

### Acquisition Layer

#### Interface Options

| Interface | Strengths | Caveats |
| --- | --- | --- |
| EtherCAT | Deterministic cycles, distributed clocks | Needs a master with real-time capability |
| CANopen / CAN FD | Robust, common in grippers and drives | Limited bandwidth per bus, ID arbitration |
| Modbus RTU / TCP | Ubiquitous, simple | Polling-based, low and uneven rates, no native timestamps |
| IO-Link | Standard for smart pneumatics and sensors | Cycle times typically ms scale, master-dependent |
| PROFINET / EtherNet/IP | PLC integration | Timestamps usually assigned at PLC or gateway |
| USB / UVC / USB3 Vision | Cameras, tactile sensors | Host-side jitter, buffering latency |
| GigE Vision | Long cable runs, hardware triggering | Network configuration (jumbo frames) |
| ROS 2 topics (DDS) | Standard message types, tooling, bagging | QoS tuning required, header stamps may be assigned late |
| OPC UA / OPC UA PubSub | Vendor-neutral, information models | Higher overhead, not for kHz raw streams |
| Vendor SDK / REST | Rich features | Rates and timestamps depend on vendor |

**Key Points**

- Prefer **push** streaming (device or master publishes at a fixed cycle) over **poll** (host requests), because polling aliases host scheduling jitter into the timestamps.
- Use the **highest native rate** at the acquisition layer and decimate later; decimating at acquisition discards information that cannot be recovered.
- When a sensor offers an on-device timestamp or sample counter, **record it** in addition to the host arrival time.

#### Sampling and Quantization

For a signal with maximum content frequency $f_{max}$, the sampling rate must satisfy $f_s > 2 f_{max}$, with practical margins of 2.5 to 5 times, and an analog or digital anti-aliasing filter ahead of any decimation. ADC resolution sets the quantization step:

$$\Delta = \frac{V_{range}}{2^{N}}$$

For $N$-bit conversion over range $V_{range}$, quantization noise is roughly $\Delta/\sqrt{12}$ RMS [valid for sufficiently active signals]. Record the **raw integer counts plus scale and offset** where possible, or float32 values with documented units.

#### Camera and Tactile Specifics

- Log **exposure start time** (or a hardware trigger time), not frame arrival time. Arrival times include USB or network buffering delay that varies per frame.
- Store per-frame metadata: frame counter, exposure, gain, resolution, pixel format, calibration ID.
- For vision-based tactile sensors, store the raw image stream plus the reference (no-contact) frame used for differencing.
- Use hardware triggers or a shared clock where multi-camera or camera-to-force alignment matters.

### Time Synchronization

Misaligned timestamps corrupt every learned relationship between modalities (for example, force onset vs. fingertip closure). Synchronization has three parts: a common clock, a timestamp policy, and an alignment method.

| Method | Typical accuracy | Notes |
| --- | --- | --- |
| Hardware trigger / shared sync line | sub-microsecond to microseconds | Best for cameras and F/T |
| IEEE 1588 PTP / IEEE 802.1AS gPTP with hardware timestamping | sub-microsecond to microseconds | Requires capable NICs and switches |
| EtherCAT distributed clocks | sub-microsecond | Within the EtherCAT segment |
| NTP / chrony | sub-millisecond to milliseconds | Adequate for coarse alignment only |
| Software arrival timestamps | ms with jitter | Last resort; combine with offset estimation |
| Device sample counter + linear fit | Depends on counter resolution | Robust for devices with free-running clocks |

[Inference] The accuracy figures are representative of well-configured systems. Achieved accuracy depends on network topology, hardware timestamp support, and OS scheduling.

**Offset and drift model.** For a device with its own clock, model the relationship between device time $t_d$ and host time $t_h$ as:

$$t_h = a\,t_d + b$$

where $a \approx 1$ captures drift and $b$ is the offset. Fit $(a, b)$ by least squares over paired samples (device counter, host arrival), preferably using the minimum-latency arrivals to reduce the bias from variable transport delay.

For request/response offset estimation (NTP style) with client send $t_0$, server receive $t_1$, server send $t_2$, client receive $t_3$:

$$\theta = \frac{(t_1 - t_0) + (t_2 - t_3)}{2}, \qquad \delta = (t_3 - t_0) - (t_2 - t_1)$$

where $\theta$ is the estimated clock offset and $\delta$ the round-trip delay. The estimate assumes symmetric path delay.

```python
import numpy as np

def fit_clock(dev_ts_s, host_ts_s):
    """Fit t_host = a * t_dev + b. Inputs are float seconds relative to a common origin.
    Subtract a large epoch origin first to keep float64 precision for nanosecond clocks."""
    dev = np.asarray(dev_ts_s, dtype=np.float64)
    host = np.asarray(host_ts_s, dtype=np.float64)
    A = np.column_stack([dev, np.ones_like(dev)])
    (a, b), *_ = np.linalg.lstsq(A, host, rcond=None)
    resid = host - (a * dev + b)
    return a, b, float(resid.std())

def to_host_time(dev_ts_s, a, b):
    return a * np.asarray(dev_ts_s, dtype=np.float64) + b
```

**Timestamp policy**

- Store timestamps as **int64 nanoseconds since a documented epoch** (for example, Unix epoch UTC, or a monotonic clock plus a recorded wall-clock anchor).
- Keep both `t_source` (device or exposure time) and `t_arrival` (host receive time) for each stream; the difference is a latency diagnostic.
- Never overwrite raw timestamps with corrected ones. Store the correction parameters $(a, b)$ as metadata and apply them during processing, so that corrections can be revised.

### Alignment and Resampling

Different streams must be placed on a shared timeline for learning and analysis.

| Signal type | Alignment method |
| --- | --- |
| Continuous, band-limited (force, current, pressure) | Linear or cubic interpolation, after anti-alias filtering if downsampling |
| Discrete state (valve open, mode, digital I/O) | **Zero-order hold** (last value carried forward) |
| Commands / actions | Zero-order hold, record both command time and effective time |
| Images | Nearest frame in time within tolerance, store the time difference |
| Events | Keep as event list, optionally rasterize to the grid |

```python
import numpy as np

def align_streams(t_grid_ns, streams):
    """streams: name -> dict(kind='continuous'|'discrete', t_ns=array, x=array).
    Returns name -> array resampled onto t_grid_ns."""
    out = {}
    for name, s in streams.items():
        t = np.asarray(s["t_ns"], dtype=np.int64)
        x = np.asarray(s["x"])
        if s["kind"] == "discrete":
            idx = np.searchsorted(t, t_grid_ns, side="right") - 1
            idx = np.clip(idx, 0, len(t) - 1)
            out[name] = x[idx]
        else:
            tf = (t - t_grid_ns[0]).astype(np.float64) * 1e-9
            tg = (t_grid_ns - t_grid_ns[0]).astype(np.float64) * 1e-9
            if x.ndim == 1:
                out[name] = np.interp(tg, tf, x)
            else:
                out[name] = np.column_stack(
                    [np.interp(tg, tf, x[:, j]) for j in range(x.shape[1])])
    return out

def nearest_frame_index(t_grid_ns, frame_t_ns, tol_ns=20_000_000):
    """Index of nearest camera frame per grid time, -1 if farther than tol."""
    pos = np.searchsorted(frame_t_ns, t_grid_ns)
    pos = np.clip(pos, 1, len(frame_t_ns) - 1)
    left, right = frame_t_ns[pos - 1], frame_t_ns[pos]
    pick = np.where(np.abs(t_grid_ns - left) <= np.abs(right - t_grid_ns), pos - 1, pos)
    ok = np.abs(frame_t_ns[pick] - t_grid_ns) <= tol_ns
    return np.where(ok, pick, -1)
```

**Key Points**

- Interpolating across long gaps fabricates data. Mark gaps with a **validity mask** instead of silently filling.
- Choose the grid rate from the fastest modality you need to preserve, or store each modality at native rate and align at read time.
- Keep a per-sample `valid` flag and a per-frame `dt_to_nearest` value for audit.

### Buffering, Backpressure, and Real-Time Constraints

An edge collector must absorb bursts without dropping samples or blocking the control loop.

- Use **per-channel ring buffers** sized for the longest pre-trigger window plus processing latency.
- Separate the **acquisition thread or process** (real-time priority, no disk I/O) from the **writer** (disk, compression).
- Use bounded queues and an explicit **drop policy** (drop oldest vs. drop newest) with counters exposed as metrics.
- On Linux, consider real-time scheduling, CPU pinning, memory locking, and avoiding Python's garbage-collection pauses in the hot path (use native or preallocated buffers for kHz streams). Behavior depends on kernel configuration and load.

```python
import threading, collections

class StreamBuffer:
    """Bounded per-channel buffer with pre-trigger window retrieval."""
    def __init__(self, maxlen):
        self._buf = collections.deque(maxlen=maxlen)
        self._lock = threading.Lock()
        self.dropped = 0
        self.total = 0

    def push(self, t_ns, value):
        with self._lock:
            if len(self._buf) == self._buf.maxlen:
                self.dropped += 1
            self._buf.append((t_ns, value))
            self.total += 1

    def window(self, t0_ns, t1_ns):
        with self._lock:
            return [(t, v) for (t, v) in self._buf if t0_ns <= t <= t1_ns]

    def latest_ns(self):
        with self._lock:
            return self._buf[-1][0] if self._buf else None
```

### Episode Segmentation and Triggering

Continuous recording of everything is rarely practical. Pipelines typically capture **episodes** (one grasp, one fastening, one weld seam, one tool change) with context before and after.

**Trigger sources**

- Controller or PLC program events (grasp start, valve on, screw start).
- Signal-based triggers (finger velocity exceeds threshold, force crosses a limit).
- Operator or teleoperation start/stop.
- Anomaly-driven triggers (record extended context around anomalies).
- Periodic sampling (for baseline coverage of normal operation).

**Phase state machine for a parallel gripper** (illustrative):

```python
from enum import Enum, auto

class Phase(Enum):
    IDLE = auto(); CLOSING = auto(); HOLD = auto(); RELEASING = auto()

class GraspSegmenter:
    def __init__(self, vel_eps_mm_s=0.5, force_hold_n=2.0, open_width_mm=60.0, debounce=5):
        self.phase = Phase.IDLE
        self.vel_eps, self.force_hold = vel_eps_mm_s, force_hold_n
        self.open_width, self.debounce = open_width_mm, debounce
        self._count = 0

    def step(self, cmd_close, width_mm, vel_mm_s, force_n):
        """Returns (phase, event) where event in {None,'episode_start','hold_reached','release_start','episode_end'}."""
        ev = None
        p = self.phase
        if p == Phase.IDLE and cmd_close:
            self.phase, ev = Phase.CLOSING, "episode_start"
        elif p == Phase.CLOSING:
            settled = abs(vel_mm_s) < self.vel_eps and force_n > self.force_hold
            self._count = self._count + 1 if settled else 0
            if self._count >= self.debounce:
                self.phase, ev, self._count = Phase.HOLD, "hold_reached", 0
        elif p == Phase.HOLD and not cmd_close:
            self.phase, ev = Phase.RELEASING, "release_start"
        elif p == Phase.RELEASING and width_mm >= self.open_width:
            self.phase, ev = Phase.IDLE, "episode_end"
        return self.phase, ev
```

**Window policy**: capture from `t_start - pre_s` to `t_end + post_s`. The pre-window comes from the ring buffers, so the buffer must hold at least `pre_s` of data per channel. Store the segmenter's phase labels as a channel, so downstream users can reuse them.

### Data Model and Schema

Define the schema before collecting. A stable, versioned schema is what makes pipelines automation-friendly and programmatically parseable.

**Episode-level metadata (JSON)**

```json
{
  "schema_version": "1.0.0",
  "episode_id": "2026-10-05T08-14-22Z_VG0217_000118",
  "tool": {"tool_id": "VG-0217", "type": "vacuum_gripper", "firmware": "2.4.1", "calibration_id": "cal-2026-09-28"},
  "cell": {"cell_id": "C03", "robot_id": "R-12", "tcp_frame": "tool0"},
  "context": {"part_id": "P-4411", "recipe": "R12", "payload_kg": 0.42, "supply_kpa": 600, "operator_mode": "auto"},
  "clock": {"epoch": "unix_ns_utc", "sync": "ptp", "offset_est_ns": 380, "offset_std_ns": 120},
  "channels": [
    {"name": "obs/finger_width", "units": "mm", "rate_hz": 1000, "dtype": "float32", "frame": null},
    {"name": "obs/wrench", "units": "N,N,N,Nm,Nm,Nm", "rate_hz": 1000, "dtype": "float32", "frame": "sensor"},
    {"name": "obs/pressure", "units": "kPa", "rate_hz": 500, "dtype": "float32", "frame": null},
    {"name": "act/target_width", "units": "mm", "rate_hz": 500, "dtype": "float32", "hold": "zoh"}
  ],
  "labels": {"grasp_success": true, "label_source": "auto:vacuum_hold+weight"},
  "quality": {"dropped_samples": 0, "max_gap_ms": 2.0, "validation": "pass"}
}
```

**Schema rules**

- Every channel declares **name, units (SI preferred), dtype, rate, reference frame, and alignment policy**.
- Version the schema with semantic versioning, and keep readers backward-compatible where possible.
- Record **coordinate frames** explicitly (sensor frame, tool frame, base frame) and the transform source.
- Record **calibration IDs**, not just calibration values, so datasets can be re-processed when calibration is corrected.
- Use stable, namespaced channel names (`obs/`, `act/`, `ctx/`, `label/`).

### Storage Formats

| Format | Best for | Strengths | Caveats |
| --- | --- | --- | --- |
| CSV | Quick inspection, small logs | Universal | Large, slow, no types or units, no multi-rate |
| Parquet (Arrow) | Tabular streams, analytics | Columnar, compressed, typed, ecosystem support | Awkward for variable-rate multi-channel episodes |
| HDF5 | Episodic multi-channel arrays | Hierarchical groups, attributes, chunking, compression | Single-writer semantics, corruption risk on crash without care |
| Zarr | Large chunked arrays, cloud object stores | Parallel access, cloud-friendly | Many small files unless sharded |
| MCAP | Heterogeneous timestamped message logs | Self-describing schemas, indexed, chunk compression, tooling for replay | Needs reader support in your analysis stack |
| ROS 2 bag (SQLite3 or MCAP storage) | ROS 2 systems | Native record/replay | Storage plugin default varies by distribution [version-dependent] |
| TFRecord / RLDS-style | Large-scale ML training | Streaming-friendly for training pipelines | Less convenient for ad hoc analysis |
| Parquet + MP4 per episode (LeRobot-style layouts) | Imitation learning with video | Efficient video, tabular low-dim data | Layout and metadata conventions vary by version [Unverified across versions] |
| Video (H.264/H.265/AV1) | Camera streams | Large size reduction | Lossy; verify that compression does not remove task-relevant detail; seek accuracy needs frame-index-to-time mapping |

**Practical combination** (common and robust): low-dimensional signals in HDF5 or Parquet, camera data in compressed video or image sequences, event/log data in MCAP or JSON lines, and an index in a catalog database.

```python
import json
import numpy as np
import h5py

def write_episode_h5(path, meta, t_ns, channels):
    """channels: name -> (array, units). Arrays share the first dimension with t_ns."""
    with h5py.File(path, "w") as f:
        f.attrs["schema_version"] = meta["schema_version"]
        f.attrs["metadata_json"] = json.dumps(meta)
        f.create_dataset("t_ns", data=np.asarray(t_ns, dtype="i8"),
                         compression="gzip", compression_opts=4)
        for name, (arr, units) in channels.items():
            ds = f.create_dataset(name, data=np.asarray(arr),
                                  chunks=True, compression="gzip", compression_opts=4)
            ds.attrs["units"] = units
        f.flush()
```

```python
import pyarrow as pa
import pyarrow.parquet as pq

SCHEMA = pa.schema([
    ("t_ns", pa.int64()), ("episode_id", pa.string()), ("tool_id", pa.string()),
    ("width_mm", pa.float32()), ("motor_current_a", pa.float32()),
    ("force_n", pa.float32()), ("phase", pa.string()),
])

class ParquetStreamWriter:
    def __init__(self, path, schema=SCHEMA, row_group=50_000):
        self.writer = pq.ParquetWriter(path, schema, compression="zstd")
        self.schema, self.row_group, self.rows = schema, row_group, []

    def add(self, row: dict):
        self.rows.append(row)
        if len(self.rows) >= self.row_group:
            self.flush()

    def flush(self):
        if self.rows:
            cols = {n: [r[n] for r in self.rows] for n in self.schema.names}
            self.writer.write_table(pa.Table.from_pydict(cols, schema=self.schema))
            self.rows = []

    def close(self):
        self.flush(); self.writer.close()
```

**Crash safety**: write to a temporary filename and **atomically rename** after validation. Flush periodically for long recordings. Verify that the chosen library's append and crash behavior meets your durability needs.

### Data Volume Planning

Raw data rate for a set of channels:

$$B = \sum_{i} f_i \, c_i \, w_i \quad [\text{bytes/s}]$$

with sampling rate $f_i$, channel count $c_i$, and bytes per value $w_i$.

| Stream | Computation | Rate |
| --- | --- | --- |
| Gripper state, 6 channels, float32, 1 kHz | $1000 \times 6 \times 4$ | 24 kB/s |
| Wrist F/T, 6 axes, float32, 1 kHz | $1000 \times 6 \times 4$ | 24 kB/s |
| Camera 640x480 RGB, 30 fps, uncompressed | $640 \times 480 \times 3 \times 30$ | 27.648 MB/s |

Over an 8 hour shift (28 800 s): the low-dimensional streams total about $48\,\text{kB/s} \times 28800 \approx 1.38$ GB, and the uncompressed camera stream is about $27.648\,\text{MB/s} \times 28800 \approx 796$ GB. The dominant cost is almost always video, which is why compression, episode-triggered capture, and resolution choices matter. [Inference] Compressed video bitrates depend on codec, content, and quality settings, so measure them on your scene.

**Strategies**: trigger-based capture, tiered retention (full-rate for episodes of interest, decimated for the rest), lossless compression for sensor arrays, lossy video with validated quality, and edge-side feature extraction when raw retention is unnecessary.

### Calibration and Signal Conditioning

Raw sensor values are not ready for learning until calibration and conditioning are applied (or at least their parameters are recorded).

**Force/torque bias and gravity compensation.** For a payload mass $m$ with center of mass $\mathbf{c}$ in the sensor frame, gravity vector $\mathbf{g}_W$ in the world frame, and rotation ${}^{S}R_{W}$ from world to sensor frame, the contact wrench is:

$$\mathbf{f}_{c} = \mathbf{f}_{raw} - \mathbf{b}_f - {}^{S}R_{W}\, m\,\mathbf{g}_W$$



$$\boldsymbol{\tau}_{c} = \boldsymbol{\tau}_{raw} - \mathbf{b}_\tau - \mathbf{c} \times \left({}^{S}R_{W}\, m\,\mathbf{g}_W\right)$$

where $\mathbf{b}_f$ and $\mathbf{b}_\tau$ are biases measured in a known unloaded pose. Recompute biases periodically, since thermal and mechanical drift change them.

```python
import numpy as np

def compensate_wrench(w_raw, bias, R_sw, m, c, g_w=np.array([0.0, 0.0, -9.81])):
    """w_raw: (N,6) [fx,fy,fz,tx,ty,tz]; R_sw: (N,3,3) world-to-sensor rotation; c: (3,) CoM in sensor frame."""
    w = np.asarray(w_raw, float) - np.asarray(bias, float)
    g_s = np.einsum("nij,j->ni", R_sw, m * g_w)      # gravity force in sensor frame
    w[:, :3] -= g_s
    w[:, 3:] -= np.cross(c, g_s)
    return w
```

**Filtering.** Zero-phase filters (forward-backward) are appropriate for offline dataset preparation but use future samples and are **not causal**, so features computed with them cannot be reproduced in real-time inference. Store raw data and apply filters as documented processing steps.

```python
from scipy import signal

def lowpass_sos(fs, fc, order=4):
    return signal.butter(order, fc, btype="low", fs=fs, output="sos")

def filter_offline(x, sos):   # zero-phase, non-causal
    return signal.sosfiltfilt(sos, x, axis=0)

def filter_online(x, sos, zi=None):   # causal, introduces phase lag
    if zi is None:
        zi = signal.sosfilt_zi(sos)[:, :, None] * x[0]
    y, zf = signal.sosfilt(sos, x, axis=0, zi=zi)
    return y, zf
```

**Other conditioning**: unit conversion and scale/offset application, temperature compensation, deglitching of single-sample spikes (median filter), unwrapping of encoder angles, and detection of saturation.

### Labeling and Annotation

| Label source | Examples | Reliability |
| --- | --- | --- |
| Automatic from sensors | Grasp success from final width and vacuum hold; part present from discrete sensor | Good when the proxy is validated |
| Automatic from downstream process | Weld inspection result, torque OK/NOK, weight check | High, but delayed and may need ID matching |
| Human annotation | Slip events, contact onset, failure type | Highest semantic quality, expensive |
| Maintenance records | Tool replaced, cup changed, fault confirmed | Essential for degradation datasets; timestamps often coarse |
| Weak / heuristic labeling | Rule-based phase labels, programmatic labeling functions | Cheap, noisy; quantify noise |
| Simulation | Ground-truth contact and pose | Perfect labels with domain gap |

**Practices**

- Store `label_source` and `label_version` with every label.
- Link downstream results (inspection, weighing) to episodes via a **join key** such as part serial number plus time window, and log unmatched records.
- Keep human labels separate from raw data (sidecar files or catalog tables), so raw files remain immutable.
- Measure annotator agreement (for example Cohen's $\kappa$) when multiple labelers are used.

### Collection for Imitation and Demonstration Learning

For learning manipulation policies, each timestep holds an **observation** (proprioception, force/tactile, images) and an **action** (commanded gripper width or force, valve command, TCP target).

- Record both the **commanded action** and the **measured response**; the delay between them is system latency and is learned or modeled.
- Define the action convention explicitly: absolute vs. delta, units, frame, and the control rate at which it applies.
- Align action and observation so that $a_t$ is the command issued after observing $o_t$; document this convention in the schema.
- Capture teleoperation device data (leader arm, glove, pedal, trigger) and any retargeting transform applied.
- Record episode boundaries, success flags, and failure reasons; keep failed episodes (flagged), since they are valuable for classifiers and recovery learning.
- Use consistent naming and structure compatible with an established dataset layout (for example RLDS or LeRobot-style episodic layouts), and verify conventions against the version you target [Unverified: layout details change between versions].

### Transport and Streaming

When data leaves the edge in real time (monitoring, remote operation, fleet analytics):

| Transport | Fit | Caveats |
| --- | --- | --- |
| ROS 2 / DDS | In-robot and in-cell messaging, rich tooling | QoS profile mismatch causes silent drops |
| MQTT (with Sparkplug B optional) | Low-rate telemetry, features, health states | Broker is a single point of failure, not for kHz raw data |
| OPC UA / PubSub | PLC and MES integration, information models | Overhead, vendor support varies |
| Kafka / Redpanda | Plant-scale event streams, replayable | Operational complexity |
| ZeroMQ / gRPC | Custom high-throughput edge services | You own the schema and reliability semantics |
| File upload (object store) | Bulk episode transfer | Needs resumable uploads and checksums |

**Message conventions**: include `tool_id`, `cycle_id`, `t_ns`, `schema_version`, and `seq` (a monotonic sequence number to detect loss) in every message. Suggested topic layout: `site/cell/tool_id/stream_name`. Send **features and summaries** over MQTT/OPC UA; ship raw episodes as files.

```json
{
  "schema_version": "1.0.0",
  "tool_id": "VG-0217",
  "seq": 884213,
  "t_ns": 1791188062481000000,
  "stream": "pressure",
  "units": "kPa",
  "value": -70.8
}
```

### Data Quality Validation

Run automated checks **before** an episode enters the catalog.

| Check | Detects |
| --- | --- |
| Timestamp monotonicity and duplicates | Clock steps, driver bugs |
| Sampling-interval statistics (mean, std, max gap) | Jitter, dropped samples |
| Cross-stream skew (for example force onset vs. width change) | Sync errors |
| Range and rate-of-change plausibility | Saturation, spikes, unit errors |
| NaN / inf / stuck-at detection | Dead or frozen sensors |
| Channel presence vs. schema | Missing streams, misconfiguration |
| Free-air offset check (F/T, pressure) | Sensor drift |
| Frame count vs. expected, frame-time deltas | Camera drops |
| Label consistency (for example success label vs. final width) | Annotation or proxy errors |

```python
import numpy as np

def validate_stream(t_ns, nominal_hz, max_gap_factor=3.0, jitter_tol=0.2):
    t = np.asarray(t_ns, dtype=np.int64)
    dt = np.diff(t)
    nominal = 1e9 / nominal_hz
    return {
        "n": int(t.size),
        "monotonic": bool((dt > 0).all()),
        "duplicates": int((dt == 0).sum()),
        "n_gaps": int((dt > max_gap_factor * nominal).sum()),
        "max_gap_ms": float(dt.max() / 1e6) if dt.size else 0.0,
        "mean_ratio": float(dt.mean() / nominal) if dt.size else 0.0,
        "jitter_ratio": float(dt.std() / nominal) if dt.size else 0.0,
        "jitter_ok": bool(dt.size and dt.std() / nominal < jitter_tol),
    }

def validate_values(x, lo, hi, min_var=1e-10):
    x = np.asarray(x, dtype=float)
    return {
        "has_nan": bool(np.isnan(x).any()),
        "out_of_range": bool(((x < lo) | (x > hi)).any()),
        "stuck": bool(np.var(x) < min_var),
    }
```

**Output** (illustrative validation report):

```json
{
  "episode_id": "2026-10-05T08-14-22Z_VG0217_000118",
  "streams": {
    "obs/finger_width": {"n": 3412, "monotonic": true, "duplicates": 0, "n_gaps": 0, "max_gap_ms": 1.9, "mean_ratio": 1.001, "jitter_ratio": 0.04, "jitter_ok": true},
    "obs/pressure": {"n": 1706, "monotonic": true, "duplicates": 0, "n_gaps": 1, "max_gap_ms": 8.4, "mean_ratio": 1.003, "jitter_ratio": 0.31, "jitter_ok": false}
  },
  "status": "WARN",
  "reasons": ["obs/pressure jitter_ratio above tolerance", "obs/pressure 1 gap above 3x nominal interval"]
}
```

Numbers are illustrative. Tolerances must be derived from measured behavior of the actual hardware.

### Configuration-Driven Collector

Declare the collector in configuration, so that setup is reproducible and reviewable.

```yaml
collector:
  tool_id: VG-0217
  schema_version: 1.0.0
  clock: {source: ptp, fallback: chrony, max_offset_us: 50}
  buffer: {pre_trigger_s: 2.0, post_trigger_s: 1.0}
  streams:
    - {name: obs/finger_width, driver: ethercat, rate_hz: 1000, dtype: float32, units: mm}
    - {name: obs/wrench, driver: ft_udp, rate_hz: 1000, dtype: float32, units: "N,N,N,Nm,Nm,Nm", frame: sensor}
    - {name: obs/pressure, driver: iolink, rate_hz: 500, dtype: float32, units: kPa}
    - {name: obs/camera_wrist, driver: gige_trigger, rate_hz: 30, codec: h264, units: rgb8}
    - {name: act/target_width, driver: controller_tag, rate_hz: 500, align: zoh, units: mm}
  triggers:
    start: {type: controller_event, tag: grasp_cmd_rise}
    end:   {type: signal, expr: "width_mm >= open_width and phase == RELEASING"}
  storage:
    low_dim: {format: hdf5, compression: gzip}
    video: {format: mp4, container_index: frame_time_ns}
    atomic_rename: true
  validation: {max_gap_factor: 3.0, jitter_tol: 0.2, on_fail: quarantine}
```

```mermaid
sequenceDiagram
    participant PLC as PLC or robot controller
    participant COL as Edge collector
    participant BUF as Ring buffers
    participant WR as Episode writer
    participant VAL as Validator
    participant CAT as Catalog
    PLC->>COL: grasp_cmd_rise event with t_ns
    COL->>BUF: request window [t - pre, t + post]
    BUF-->>COL: per-channel samples
    COL->>COL: apply clock fit, align to grid, attach context
    COL->>WR: assembled episode
    WR->>WR: write temp file, flush
    WR->>VAL: run quality checks
    alt validation pass
        VAL-->>WR: pass
        WR->>CAT: atomic rename and register episode
    else validation fail
        VAL-->>WR: fail with reasons
        WR->>CAT: register in quarantine with reasons
    end
```

### Dataset Construction and Splits

- **Split by session, tool serial, or production batch**, not by random cycle. Adjacent cycles are near-duplicates, so random splits leak information and inflate metrics.
- Compute **normalization statistics** (mean, std, min, max per channel) on the training split only, and store them alongside the dataset.
- Balance or weight rare classes (slip, failure) instead of discarding normal data, and keep the original class distribution documented.
- Create **windowed samples** (fixed-length windows with stride) from episodes at load time, so the window design can change without re-collecting.
- Preserve provenance: each sample traces back to `episode_id`, time range, processing version, and label version.

### Versioning, Lineage, and Governance

| Practice | Tooling examples |
| --- | --- |
| Immutable raw data, derived data reproducible from code + config | Object storage with write-once policy |
| Dataset versioning | DVC, lakeFS, Delta/Iceberg-style table formats |
| Experiment-to-data lineage | MLflow, W&B artifacts, custom catalog |
| Schema registry | JSON Schema, Protobuf, Avro files under version control |
| Data catalog | Database table: episode ID, tool, time, context, quality, URI, checksum |
| Retention and tiering | Hot (recent), warm (curated), cold (archive) tiers |

**Security and compliance**

- Encrypt transport (TLS, OPC UA security modes) and storage, and use authenticated, least-privilege access.
- Segment networks between control and data collection (industrial network security guidance such as the IEC 62443 series applies; verify applicability to your site).
- Camera data may contain people or proprietary parts. Apply privacy, retention, and IP policies, and verify local regulatory requirements.
- Collection must never interfere with control. Use read-only taps where possible, and verify that collection load cannot starve real-time tasks.

### Monitoring the Pipeline Itself

| Metric | Why |
| --- | --- |
| Per-stream sample rate and jitter | Detect driver or bus problems |
| Dropped samples and buffer occupancy | Detect overload and backpressure |
| Clock offset and sync status | Detect loss of PTP lock |
| Source-to-arrival latency per stream | Detect transport degradation |
| Writer queue depth, disk free, write throughput | Prevent data loss |
| Validation pass/warn/fail rates | Detect gradual quality decay |
| Episode rate vs. expected production rate | Detect missed triggers |
| Sensor health (offset drift, noise floor) | Detect failing sensors |

Export metrics in a standard format (for example Prometheus-style counters and gauges), and alert on thresholds with rate and duration conditions, not on single samples.

### Simulation and Synthetic Data

Simulation supplements real collection where failures or contact states are rare or dangerous.

- Use physics engines to generate force, contact, and slip data with ground-truth labels; apply **domain randomization** (friction, mass, sensor noise, latency) to improve transfer.
- Calibrate the simulation against real recordings from the same pipeline, using identical schemas so real and synthetic data can be mixed.
- Tag synthetic episodes explicitly (`source: sim`), and report real-only evaluation metrics, since synthetic performance does not guarantee real performance [Unverified until validated on hardware].

### Worked Example: Electric Gripper with Wrist F/T and Camera

**Goal**: collect 500 pick-and-place episodes for grasp-success prediction.

1. **Define schema**: channels for finger width, motor current, grip force estimate, wrench, wrist camera, commanded width, phase label, and episode-level context (part ID, recipe, tool serial, calibration ID).
2. **Select clocks**: PTP-synchronized edge computer, F/T and gripper on a deterministic bus, camera on hardware trigger at 30 Hz, derived from the 1 kHz grid.
3. **Set buffers**: pre-trigger 2.0 s, post-trigger 1.0 s, ring buffers sized with 2x margin.
4. **Run the segmenter** on controller events and signals, as in the state machine above.
5. **Assemble episodes**: apply clock fit, align to a 1 kHz grid (continuous: interpolate, discrete: ZOH), attach nearest-frame indices with time difference.
6. **Compensate wrench** using stored biases and payload parameters; keep raw wrench too.
7. **Label automatically**: success if final width is within the expected band and the downstream weight check passes; store `label_source`.
8. **Validate and write** atomically; register in the catalog.
9. **Review**: sample-audit 5 percent of episodes with human review, compute label noise estimate, and fix proxy rules if needed.
10. **Split** by session and tool serial; compute normalization stats on training episodes only.

**Output** (illustrative catalog excerpt):

```text
episode_id                         tool     recipe  success  status  duration_s  dropped  max_gap_ms
2026-10-05T08-14-22Z_VG0217_000118 VG-0217  R12     true     pass    3.42        0        2.0
2026-10-05T08-14-31Z_VG0217_000119 VG-0217  R12     false    pass    3.61        0        1.9
2026-10-05T08-14-40Z_VG0217_000120 VG-0217  R12     true     warn    3.40        4        8.4
```

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Timestamping at arrival only | Hidden latency and jitter corrupt alignment | Source or hardware timestamps plus offset fit |
| Camera frame arrival used as exposure time | Visual-force misalignment of tens of ms | Hardware trigger, exposure timestamps |
| Interpolating discrete signals | Impossible intermediate states | Zero-order hold for discrete data |
| Interpolating across gaps | Fabricated data | Validity masks, gap flags |
| Polling slow protocols and treating as uniform | Aliasing of host scheduling jitter | Record actual timestamps, resample explicitly |
| Overwriting raw data with filtered data | Irreversible processing choices | Immutable raw, documented derived data |
| Zero-phase filtering used in training but causal in deployment | Train/inference mismatch | Match filter causality to deployment |
| Missing calibration IDs | Datasets cannot be reprocessed | Store calibration ID and parameters |
| Random split by cycle | Leakage, inflated metrics | Split by session, tool, batch |
| No context metadata | Normal variation looks anomalous | Mandatory context fields in schema |
| Disk-bound writer inside acquisition loop | Dropped samples | Separate writer, bounded queues |
| Unversioned schema changes | Broken readers and silent misparse | Semantic schema versions, validators |
| Only successful episodes retained | Biased models, no failure data | Keep failures with labels |
| Collection load affects control timing | Process disturbance | Isolate resources, read-only taps, load tests |

**Conclusion**

A reliable end-effector data collection pipeline is built around five commitments: **accurate timestamps** from a shared clock, **explicit schemas** with units, frames, and calibration IDs, **event-driven episode capture** with pre- and post-trigger windows, **automated validation** before data enters the catalog, and **versioned, reproducible datasets** with documented splits and provenance. Capture raw signals at native rates, keep derived products reproducible, and treat the pipeline itself as a monitored system. Rates, accuracies, and storage figures given here are representative starting points and must be verified against the specific hardware, network, and software stack in use.

**Related Topics**

- Time synchronization with IEEE 1588 PTP and EtherCAT distributed clocks
- Sensor calibration procedures for force/torque, tactile, and pressure sensing
- Teleoperation interfaces and demonstration data formats for imitation learning
- Tactile data representation and preprocessing for learning
- Edge computing and real-time scheduling for robot data acquisition
- Dataset versioning, lineage, and MLOps for robotics
- Synthetic data generation and sim-to-real calibration for grasping
- Weak supervision and automatic labeling for grasp outcomes
- OPC UA information models and MQTT/Sparkplug for tooling telemetry
- Data privacy, security, and compliance in industrial data collection