## Event Data Recorders and Black Box Logging


### Purpose and Scope

An **event data recorder (EDR)** is a system that continuously captures a short rolling history of machine state and, when a defined *event* occurs, freezes and preserves that history together with a short post-event window. A **black box** is the general name for a recorder designed to survive the incident it documents, so that investigators can reconstruct what happened. Aviation flight data recorders (FDR) and cockpit voice recorders (CVR) are the original examples. Automotive EDRs and automated-driving data storage systems are regulated descendants.

For robots and automated machines, the same idea answers a different question from debugging or telemetry. Engineering logs answer "why does my software misbehave?" and are broad, high-volume, and often disposable. A black box answers "what exactly happened, in what order, and can we trust this record?" after a collision, injury, near-miss, or unexplained safety stop. That calls for a smaller, curated dataset with strong integrity, availability, and evidential properties.

This topic covers definitions, requirements, what to record, recorder architecture, triggers and buffering, storage and power-fail design, integrity and tamper evidence, time handling, retrieval and forensics, privacy and legal considerations, relevant standards, a reference implementation, ROS 2 integration, validation, and common pitfalls.

**Key Points**

- A black box is **event-triggered with a pre-event buffer**. Its value comes from capturing the seconds *before* the trigger, which means it must record continuously into memory even when nothing is wrong.
- The recorder must be **independent** of the system it observes, in power, in failure modes, and ideally in storage, and it must never interfere with real-time control or safety functions.
- Evidence requires **integrity**: per-record checksums, hash chaining, signing, secure time, and overwrite protection so that a recorded event cannot be silently altered or lost.
- Storage sizing is dominated by **write endurance and power-fail behavior**, not capacity. Continuous full-rate writing to flash wears it out, so a RAM ring buffer plus a triggered, power-fail-safe flush is the standard pattern.
- A record is useful only if it can be **decoded years later**. That requires self-describing data, versioned schemas, a data dictionary, and a retrieval tool kept under configuration control.
- Recorded data often includes personal data (location, images, voice, operator identity), so privacy, retention, and access control are design requirements.
- Engineering conveniences such as a rosbag2 snapshot cache are not forensic black boxes. They are neither tamper-evident nor crash-protected.
- Regulatory obligations vary by domain and jurisdiction. Treat the standards named below as pointers and verify current editions and applicability with compliance specialists.

---

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **EDR** | Recorder that captures and stores data around a defined event (for example a crash) for later retrieval. Typically a fixed, limited set of data elements. |
| **Black box / flight recorder** | Crash-protected recorder, often continuous and circular (FDR records flight parameters, CVR records cockpit audio). |
| **DSSAD** | Data Storage System for Automated Driving. Records mode transitions and handovers between automation and human control. |
| **Ethical black box (EBB)** | A proposal for a robot equivalent of a flight recorder that records sensor, actuator, and decision data (including internal reasoning state) to support investigation of accidents and near-misses. |
| **Trigger** | A condition that starts event capture (impact, protective stop, fault, operator mark). |
| **Pre-trigger (pre-event) window** | History retained from before the trigger instant, held in a ring buffer. |
| **Post-trigger window** | Data captured after the trigger instant. |
| **Ring (circular) buffer** | Fixed-size buffer in which the oldest data is overwritten by the newest. |
| **Event slot** | A reserved region of non-volatile memory that holds one preserved event. |
| **Locked event** | An event protected from overwrite until an authorized retrieval and unlock. |
| **Data element** | A single recorded parameter with defined units, range, resolution, sampling rate, and validity status. |
| **Chain of custody** | Documented control of evidence from extraction to use, showing it was not altered. |
| **Hash chain** | Sequence where each record's hash includes the previous hash, so any alteration or deletion breaks the chain. |
| **Hold-up energy** | Stored energy (capacitor or battery) that lets the recorder finish a flush after main power is lost. |
| **Crash-protected memory (CPM)** | A hardened memory module that survives impact, fire, immersion, and crushing. |
| **Telemetry** | Data streamed to remote systems for monitoring. Not a replacement for an on-board recorder because links drop. |

---

### Black Box versus Related Logging Mechanisms

| Mechanism | Primary purpose | Trigger | Retention | Integrity emphasis | Typical volume |
| --- | --- | --- | --- | --- | --- |
| **Debug / engineering log** | Developer diagnostics | Continuous | Short, disposable | Low | High |
| **Bag-style data recording (for example rosbag2/MCAP)** | Replay, analysis, ML datasets | Operator or mission-driven | Medium to long | Medium (CRC) | Very high |
| **Telemetry** | Remote monitoring | Continuous | Backend-defined | Low to medium | Low to medium |
| **Audit log** | Accountability of actions and access | Every action | Long | High | Low |
| **Event data recorder** | Reconstruct an incident | Event-triggered | Locked until retrieved | High | Small, curated |
| **Crash-protected black box** | Survive and document catastrophic events | Event-triggered or continuous circular | Hardware-protected | Very high | Small to moderate |

One physical system sometimes serves several roles, but the *requirements* differ. A recorder that is also a debugging tool tends to become broad, mutable, and unreliable as evidence.

---

### Requirements for a Robotic Black Box

| Requirement | Rationale |
| --- | --- |
| **Independence** | A fault in the robot must not disable the recorder, and a recorder fault must not disable the robot. |
| **Pre-event coverage** | Causes usually precede the trigger by seconds. |
| **Availability at the moment of failure** | Power loss, resets, and crashes are the situations of interest. |
| **Non-interference** | Bounded CPU, memory, and I/O use, with no blocking of control loops. |
| **Integrity and authenticity** | Detect alteration, truncation, and substitution. |
| **Overwrite protection** | Important events must survive subsequent operation. |
| **Time accuracy and traceability** | Events from different subsystems must be orderable and correlated with external records. |
| **Completeness with validity flags** | The record must show when a value was unavailable or untrustworthy, not silently omit it. |
| **Self-description and versioning** | Decode data later with the right schema, units, and software identity. |
| **Survivability** (as risk requires) | Impact, fire, water, vibration, thermal extremes, and electromagnetic interference. |
| **Controlled access** | Only authorized, logged retrieval. |
| **Privacy by design** | Minimize personal data, define retention, and protect what is stored. |
| **Testability** | Every trigger, buffer, and recovery path can be exercised in validation. |

---

### What to Record

Choose data elements from the hazard analysis, not from what happens to be convenient. Ask what an investigator would need to determine the sequence of events, the robot's perception and decisions, the commands issued, the physical response, the state of safety functions, and any human involvement.

#### Data Element Taxonomy for a Mobile Robot (illustrative)

| Group | Example elements | Typical rate | Notes |
| --- | --- | --- | --- |
| **Identity and configuration** | Robot ID, hardware revision, software build ID and commit hash, configuration and parameter hash, map version, model-weights hash | At boot and on change | Anchors the record to exact software. |
| **Time and boot** | Boot counter, monotonic time, wall time, clock-sync quality | Every record or periodic | Enables ordering and correlation. |
| **Pose and motion** | Position, heading, velocity, acceleration, angular rate, localization covariance | 20 to 100 Hz | Include estimator quality. |
| **Commands and actuation** | Velocity or torque commands, actual wheel or joint feedback, motor current, brake state, command age | 50 to 1000 Hz | Command-versus-feedback difference is often the key finding. |
| **Safety system state** | E-stop, protective-field status, bumper or contact switches, safety controller mode, safe-torque-off state, fault codes | Event-driven plus 100 Hz to 1 kHz sampling | Record the safety function's view, not only the software's. |
| **Autonomy mode and handover** | Manual, assisted, autonomous, degraded; handover requests and responses | On change | Mirrors DSSAD-style requirements. |
| **Perception summary** | Nearest obstacle distance, tracked-object summaries, free-space status, sensor health | 5 to 20 Hz | Summaries are cheaper and more privacy-friendly than raw data. |
| **Decision state** | Active behavior or task, plan identifier, goal, constraint violations, planner status, confidence values | 5 to 20 Hz | Explains *why*, supporting the ethical-black-box concept. |
| **Raw sensor snapshots** | Low-rate camera frames, a LiDAR scan, depth image | 1 to 10 Hz | Large. Often limited to the trigger neighborhood. |
| **Operator and remote inputs** | Teleoperation commands, button presses, remote stop, operator ID (if justified) | On event or 50 Hz | Privacy-sensitive. |
| **Communication** | Link quality, command latency, message loss | 1 to 10 Hz | Distinguishes network faults from software faults. |
| **Health and resources** | Diagnostic levels, watchdog resets, CPU load, temperatures, battery state | 1 to 10 Hz | Context for degradation events. |
| **Recorder status** | Recorder health, dropped-sample counters, storage state | Periodic | Proves the record's own completeness. |

#### Data Element Definition

Each element should be specified in a data dictionary that is part of the recorder's configuration-controlled documentation:

```yaml
- id: wheel_cmd_left
  description: Left wheel velocity command sent to the drive
  unit: rad/s
  range: [-40.0, 40.0]
  resolution: 0.01
  rate_hz: 100
  source: motion_controller
  validity_codes: [VALID, STALE, OUT_OF_RANGE, SENSOR_FAULT, NOT_AVAILABLE]
  privacy_class: none
  since_schema_version: 1
```

Carrying a **validity code** with every element prevents the common forensic ambiguity of "was the value zero, or was the sensor dead?"

#### Window Selection

The pre-trigger window must cover the chain from earliest plausible cause to the event. A starting rule is

$$T_{pre} \ge T_{perceive} + T_{plan} + T_{stop} + T_{margin}$$

where $T_{perceive}$ is sensing-to-detection latency, $T_{plan}$ is decision latency, $T_{stop}$ is the time to reach standstill, and $T_{margin}$ covers earlier context such as a mode change. The post-trigger window must cover the robot's response and settling, typically until it is stationary and in a safe state. Windows of several seconds to tens of seconds are common, tuned per hazard.

---

### Recorder Architecture

#### Independence Tiers

| Tier | Description | Typical use | Limitations |
| --- | --- | --- | --- |
| **0: Software log on the main computer** | Logging thread or process writing to the main disk | Prototypes, low-risk applications | Shares power, OS, and storage with the system. Dies with it. |
| **1: Dedicated process and storage partition** | Isolated process with its own partition, lock-down permissions, signed records | Moderate-risk service robots | Still dies on whole-computer failure or power loss. |
| **2: Separate recorder unit** | Own microcontroller or SoC, own non-volatile storage, own power conditioning and hold-up, tapped to buses | Industrial AMRs, vehicles, collaborative systems | Needs interface design and independent validation. |
| **3: Crash-protected certified recorder** | Hardened memory module, standardized survivability tests, locator or recovery aids | Aviation, rail, high-consequence autonomy | Cost, weight, qualification effort. |

Choose the tier from the severity and likelihood of incidents, the regulatory regime, and the need for third-party-credible evidence.

#### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 460" width="100%" role="img" aria-label="Black box recorder architecture (svg_diagram)" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Black Box Recorder Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="460" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Black Box Recorder Architecture (svg_diagram)</text>
<rect x="20" y="40" width="200" height="400" rx="10" fill="#f8fafc" stroke="#64748b" />
<text x="34" y="58" font-weight="bold" fill="#0f172a">Robot stack</text>
<rect x="40" y="70" width="160" height="48" rx="6" fill="#e0f2fe" stroke="#475569" />
<text x="120" y="99" text-anchor="middle" fill="#0f172a">Sensors</text>
<rect x="40" y="140" width="160" height="48" rx="6" fill="#e0f2fe" stroke="#475569" />
<text x="120" y="169" text-anchor="middle" fill="#0f172a">Perception / Planning</text>
<rect x="40" y="210" width="160" height="48" rx="6" fill="#fee2e2" stroke="#475569" />
<text x="120" y="239" text-anchor="middle" fill="#0f172a">Safety controller</text>
<rect x="40" y="280" width="160" height="48" rx="6" fill="#e0f2fe" stroke="#475569" />
<text x="120" y="309" text-anchor="middle" fill="#0f172a">Actuators / Drives</text>
<rect x="40" y="350" width="160" height="48" rx="6" fill="#e0f2fe" stroke="#475569" />
<text x="120" y="379" text-anchor="middle" fill="#0f172a">Operator / HMI</text>
<line x1="200" y1="94" x2="240" y2="94" stroke="#334155" stroke-width="1.5" />
<line x1="200" y1="164" x2="240" y2="164" stroke="#334155" stroke-width="1.5" />
<line x1="200" y1="234" x2="240" y2="234" stroke="#334155" stroke-width="1.5" />
<line x1="200" y1="304" x2="240" y2="304" stroke="#334155" stroke-width="1.5" />
<line x1="200" y1="374" x2="240" y2="374" stroke="#334155" stroke-width="1.5" />
<line x1="240" y1="94" x2="240" y2="374" stroke="#334155" stroke-width="1.5" />
<line x1="240" y1="94" x2="290" y2="94" stroke="#334155" stroke-width="1.5" marker-end="url(#bbarr)" />
<text x="250" y="86" fill="#0f172a" font-size="10">read-only tap</text>
<rect x="270" y="40" width="330" height="400" rx="10" fill="#f8fafc" stroke="#64748b" />
<text x="284" y="58" font-weight="bold" fill="#0f172a">Recorder unit (independent power domain)</text>
<rect x="290" y="70" width="290" height="48" rx="6" fill="#fef3c7" stroke="#475569" />
<text x="435" y="91" text-anchor="middle" fill="#0f172a">Ingest (non-blocking,</text>
<text x="435" y="107" text-anchor="middle" fill="#0f172a">priority-tiered, timestamped)</text>
<rect x="290" y="140" width="290" height="48" rx="6" fill="#dcfce7" stroke="#475569" />
<text x="435" y="161" text-anchor="middle" fill="#0f172a">RAM pre-event ring buffer</text>
<text x="435" y="177" text-anchor="middle" fill="#0f172a">(continuous, overwritten)</text>
<rect x="290" y="210" width="290" height="48" rx="6" fill="#ede9fe" stroke="#475569" />
<text x="435" y="231" text-anchor="middle" fill="#0f172a">Trigger engine</text>
<text x="435" y="247" text-anchor="middle" fill="#0f172a">(hardwired + software triggers)</text>
<rect x="290" y="280" width="290" height="48" rx="6" fill="#dcfce7" stroke="#475569" />
<text x="435" y="301" text-anchor="middle" fill="#0f172a">Event freezer and sealer</text>
<text x="435" y="317" text-anchor="middle" fill="#0f172a">(hash chain, signature)</text>
<rect x="290" y="350" width="290" height="48" rx="6" fill="#fce7f3" stroke="#475569" />
<text x="435" y="371" text-anchor="middle" fill="#0f172a">Non-volatile event slots</text>
<text x="435" y="387" text-anchor="middle" fill="#0f172a">(locked / FIFO)</text>
<rect x="290" y="405" width="290" height="28" rx="6" fill="#fee2e2" stroke="#475569" />
<text x="435" y="424" text-anchor="middle" fill="#0f172a">Hold-up energy + power-fail detect</text>
<line x1="435" y1="118" x2="435" y2="140" stroke="#334155" stroke-width="1.5" marker-end="url(#bbarr)" />
<line x1="435" y1="188" x2="435" y2="210" stroke="#334155" stroke-width="1.5" marker-end="url(#bbarr)" />
<line x1="435" y1="258" x2="435" y2="280" stroke="#334155" stroke-width="1.5" marker-end="url(#bbarr)" />
<line x1="435" y1="328" x2="435" y2="350" stroke="#334155" stroke-width="1.5" marker-end="url(#bbarr)" />
<rect x="630" y="40" width="150" height="400" rx="10" fill="#f8fafc" stroke="#64748b" />
<text x="644" y="58" font-weight="bold" fill="#0f172a">Retrieval</text>
<rect x="645" y="150" width="120" height="48" rx="6" fill="#e0f2fe" stroke="#475569" />
<text x="705" y="171" text-anchor="middle" fill="#0f172a">Incident</text>
<text x="705" y="187" text-anchor="middle" fill="#0f172a">report</text>
<rect x="645" y="250" width="120" height="48" rx="6" fill="#dcfce7" stroke="#475569" />
<text x="705" y="271" text-anchor="middle" fill="#0f172a">Verifier +</text>
<text x="705" y="287" text-anchor="middle" fill="#0f172a">decoder</text>
<rect x="645" y="350" width="120" height="48" rx="6" fill="#fef3c7" stroke="#475569" />
<text x="705" y="371" text-anchor="middle" fill="#0f172a">Authenticated</text>
<text x="705" y="387" text-anchor="middle" fill="#0f172a">retrieval port</text>
<line x1="580" y1="374" x2="645" y2="374" stroke="#334155" stroke-width="1.5" marker-end="url(#bbarr)" />
<line x1="705" y1="350" x2="705" y2="298" stroke="#334155" stroke-width="1.5" marker-end="url(#bbarr)" />
<line x1="705" y1="250" x2="705" y2="198" stroke="#334155" stroke-width="1.5" marker-end="url(#bbarr)" />
</svg>

**Reading the architecture**

- The recorder has a **read-only tap** onto the robot's data. It cannot command actuators or modify the system under observation.
- Hardwired trigger inputs (for example the safety controller's fault output) reach the trigger engine directly, so triggering does not depend on the main software being alive.
- The retrieval path is separate from the tap and is authenticated, so evidence is extracted without touching the running robot.

#### Non-Interference Design

- Use **bounded, lock-free queues** (single-producer, single-consumer ring buffers) between the control system and the ingest stage. A full queue drops lower-priority data and increments a counter. It never blocks the producer.
- Give each channel a **priority tier**. Safety state, mode changes, and trigger events are never dropped. Bulk sensor data is sacrificed first.
- Run the recorder on **dedicated cores or a separate processor** where possible, and measure control-loop jitter with the recorder enabled and under worst-case load.
- Monitor the recorder with its own watchdog, and report recorder health (dropped counts, storage state) as a recorded element.
- Define the **failure policy** explicitly: either the robot continues and raises a warning when the recorder fails, or it refuses to start or enters a restricted mode if recording is mandatory. Regulation or the risk assessment decides which.

---

### Triggers

#### Trigger Classes

| Class | Examples | Typical handling |
| --- | --- | --- |
| **A: Safety-critical** | Contact or impact, e-stop, protective stop, safety-controller fault, safe-torque-off, loss of a safety function | Locked slot, full-rate data, never overwritten before retrieval. |
| **B: Near-miss and degradation** | Closest approach below threshold, hard braking, mode downgrade, watchdog reset, health ERROR, localization loss | FIFO event slots, standard-rate data. |
| **C: Manual and external** | Operator "mark" button, remote request, supervisory command | FIFO or locked by policy. |
| **D: Anomaly-driven** | Statistical or learned anomaly on behavior | Short summary record, to avoid excessive volume. |

#### Impact Detection Example

Automotive EDR rules commonly define a trigger as a velocity change exceeding a threshold within a short window. For a robot with acceleration measurements $a(t)$, an analogous trigger uses

$$\Delta v(t) = \int_{t-w}^{t} a(\tau)\,d\tau, \qquad \text{trigger if } |\Delta v(t)| \ge \theta$$

with window $w$ and threshold $\theta$ chosen from the platform's normal acceleration profile and the lowest contact event of interest. A threshold set too low floods the recorder with false events, and one set too high misses light contacts. Measure normal operation (curbs, docking, ramps) before setting it.

```python
from collections import deque


class DeltaVTrigger:
    """Detects a velocity change of at least `theta` m/s within `window_s` seconds."""

    def __init__(self, window_s: float = 0.15, theta: float = 0.5):
        self._w, self._theta = window_s, theta
        self._buf = deque()                     # (t, a_longitudinal)
        self._last_t = None

    def update(self, t: float, a: float) -> bool:
        self._buf.append((t, a))
        while self._buf and t - self._buf[0][0] > self._w:
            self._buf.popleft()
        if len(self._buf) < 2:
            return False
        dv = 0.0
        prev_t, prev_a = self._buf[0]
        for ti, ai in list(self._buf)[1:]:      # trapezoidal integration
            dv += 0.5 * (ai + prev_a) * (ti - prev_t)
            prev_t, prev_a = ti, ai
        return abs(dv) >= self._theta
```

#### Trigger Design Rules

- **Debounce and hold-off**: ignore repeated triggers from the same cause for a short interval, but merge them into the existing event rather than discarding them.
- **Bounded extension**: if another trigger arrives during the post window, extend the window up to a hard maximum so a stuck trigger cannot record forever.
- **Priority**: if slots are full, a Class A event may displace the oldest unlocked Class B event, but never a locked event.
- **Hardwired path**: at least the most important triggers should not depend on application software.
- **Trigger-on-reset**: record a trigger reason at boot if the previous shutdown was abnormal (watchdog reset, brown-out), since the main system could not log it.

---

### Buffering and Memory Sizing

#### Pre-Event Ring Buffer

For channels $i$ with rate $f_i$ and record size $s_i$ (including framing), the data rate is $R = \sum_i f_i s_i$ and the RAM required to hold the pre-event window is

$$S_{ring} = R \cdot T_{pre} \cdot (1 + m)$$

where $m$ is a safety margin (for example 0.25) for rate bursts and metadata.

**Example**: sizing an event for a warehouse AMR

| Channel | Rate | Size | Throughput |
| --- | --- | --- | --- |
| Pose and velocity | 50 Hz | 100 B | 5 kB/s |
| Commands and feedback | 100 Hz | 60 B | 6 kB/s |
| Safety I/O samples | 1000 Hz | 16 B | 16 kB/s |
| IMU | 200 Hz | 60 B | 12 kB/s |
| Planner and decision state | 10 Hz | 2 kB | 20 kB/s |
| LiDAR scan | 10 Hz | 12 kB | 120 kB/s |
| Low-rate camera (JPEG) | 5 Hz | 60 kB | 300 kB/s |
| **Total** |  |  | **about 479 kB/s** |

With $T_{pre} = 10\,\text{s}$ and $T_{post} = 5\,\text{s}$, one event is about $479 \times 15 \approx 7.2\,\text{MB}$, and the ring buffer needs about $4.8\,\text{MB}$ (plus margin). An event of this size fits easily in RAM and in a modest non-volatile slot, which is why a curated recorder is far cheaper than recording everything continuously.

#### Time-Based versus Size-Based Windows

A buffer bounded by **bytes** gives a pre-event window that varies with the data rate:

$$T_{pre} \approx \frac{S_{cache}}{R}$$

If the rate rises during busy operation, the window shrinks. A time-based eviction policy (as in the reference implementation below, with a hard cap on sample count) keeps the window constant at the cost of variable memory. Bound memory in both dimensions.

---

### Non-Volatile Storage and Power-Fail Design

#### Why Not Record Continuously to Flash

Flash write endurance is finite. Device lifetime under continuous writing is approximately

$$L = \frac{C \cdot N_{PE}}{R_{write} \cdot WAF}$$

where $C$ is capacity in bytes, $N_{PE}$ is rated program/erase cycles, $R_{write}$ is the sustained write rate in bytes per second, and $WAF$ is the write amplification factor.

**Example**: a 64 GB device with $N_{PE} = 3000$ and $WAF = 2$:

- At $R_{write} = 1\,\text{MB/s}$: $L = \dfrac{64\times10^{9}\times 3000}{10^{6}\times 2} \approx 9.6\times10^{7}\,\text{s} \approx 3.0\,\text{years}$.
- At $R_{write} = 22\,\text{MB/s}$: $L \approx 4.4\times10^{6}\,\text{s} \approx 50\,\text{days}$.

Real endurance depends on the flash type, controller, temperature, and workload, so use the manufacturer's data. The conclusion is robust: keep the continuous stream in RAM and write to flash only on events.

#### Memory Technology Options

| Technology | Strengths | Weaknesses | Typical role |
| --- | --- | --- | --- |
| **eMMC / SD (managed NAND)** | Cheap, large capacity | Limited endurance, firmware-managed wear leveling, power-loss sensitivity | Event slots with power-loss protection and pSLC mode where available |
| **NOR / NAND raw flash** | Controllable, predictable | Software wear leveling and bad-block management required | Embedded recorders |
| **FRAM / MRAM** | Very high endurance, fast, byte-writable, power-fail friendly | Small and expensive per byte | Event index, counters, headers, small high-rate rings |
| **Battery-backed SRAM** | Fast and simple | Battery maintenance | Legacy designs |
| **Crash-protected memory module** | Survivability | Cost, qualification | Tier 3 recorders |

A common hybrid is FRAM or MRAM for the event index, counters, and lock flags, with flash for bulk event payloads.

#### Power-Fail Flush

When power fails, the recorder must freeze the pre-event buffer and write it before energy runs out. Required energy and capacitance are

$$E_{flush} = P_{rec}\, t_{flush}, \qquad t_{flush} = \frac{S_{event}}{R_{nvm}}, \qquad C \ge \frac{2\,k\,E_{flush}}{V_{1}^{2}-V_{2}^{2}}$$

where $P_{rec}$ is recorder power during the flush, $S_{event}$ is the amount to write, $R_{nvm}$ is sustained non-volatile write rate, $k$ is a margin factor (accounting for converter efficiency, ageing, and temperature), $V_1$ is the voltage when power fails, and $V_2$ is the minimum voltage at which the recorder still operates.

**Example**: $S_{event} = 7.2\,\text{MB}$, $R_{nvm} = 20\,\text{MB/s}$ gives $t_{flush} = 0.36\,\text{s}$. With $P_{rec} = 2\,\text{W}$, $E_{flush} = 0.72\,\text{J}$. With $k = 1.5$, $V_1 = 12\,\text{V}$, $V_2 = 6\,\text{V}$:

$$C \ge \frac{2 \times 1.5 \times 0.72}{144 - 36} = \frac{2.16}{108} = 20\,\text{mF}$$

Supercapacitors or a small battery typically supply this. Reduce the requirement by writing only the most important channels first (priority-ordered flush) and by flushing progressively to non-volatile memory for Class A events.

#### Power-Loss-Safe Writing

- Write each event to a **new slot** and commit it last (a small header update that marks the slot valid), so a torn write leaves the previous state intact.
- Protect every record with a **CRC** and a sequence number so partial writes are detected.
- Write to a temporary file and **rename atomically** on filesystems, and `fsync` both the file and its directory.
- Keep slot allocation metadata in redundant locations (two copies with sequence numbers, newest valid copy wins).
- Test power cut during every phase of the flush (see validation below).

#### Slot Management

```mermaid
stateDiagram-v2
    [*] --> Boot
    Boot --> SelfTest
    SelfTest --> Armed : checks pass
    SelfTest --> Degraded : storage or clock fault flagged
    Degraded --> Armed : fault cleared
    Armed --> PostTrigger : trigger fired, pre-event buffer frozen
    PostTrigger --> PostTrigger : further trigger, bounded extension
    PostTrigger --> Flushing : post window elapsed or power fail
    Flushing --> Committed : slot written and verified
    Committed --> Armed : unlocked or FIFO slot available
    Committed --> Saturated : all slots locked
    Saturated --> Armed : authorized retrieval and unlock
```

| Policy | Description |
| --- | --- |
| **Locked slots** | Class A events are never overwritten until an authorized retrieval unlocks them. |
| **FIFO slots** | Class B and C events overwrite the oldest FIFO event when full. |
| **Saturation behavior** | If all slots are locked, the recorder raises an alarm and must follow a defined policy (for example restrict operation or continue and record only a minimal event record). Never silently overwrite locked evidence. |
| **Persistent counters** | Event number, boot count, and power-cycle count are stored in non-volatile memory so deletions or resets are visible as gaps. |

---

### Integrity, Authenticity, and Tamper Evidence

#### Mechanisms

| Mechanism | Detects or provides |
| --- | --- |
| **Per-record CRC** | Accidental corruption (bit rot, torn writes). |
| **Sequence numbers and gap detection** | Missing records. |
| **Hash chain** | Alteration, insertion, deletion, or reordering within an event. |
| **HMAC** | Alteration by anyone without the secret key. Verification requires the same key, so key holders can also forge. |
| **Digital signature (for example Ed25519 or ECDSA)** | Authenticity verifiable by third parties without secret access. The private key stays in a secure element or TPM. |
| **Monotonic non-volatile counter** | Rollback or replay of older recorder state. |
| **Secure time source** | Credible timestamps. Without it, wall-clock time can be falsified. |
| **Write-once or append-only media or firmware-enforced locks** | Prevents modification after commit. |
| **Secure boot and signed recorder firmware** | Ensures the recorder software that produced the record is the approved one. |

Recorded data for vehicles is expected to be protected against manipulation under cybersecurity regulations in some jurisdictions, so treat cybersecurity as part of the recorder design and not an afterthought.

#### Reference Implementation (Framework-Agnostic Python)

This recorder keeps a time-bounded pre-event buffer, freezes it on a trigger, captures a bounded post-event window, and writes a hash-chained event file atomically with an HMAC seal. It injects the clock for deterministic tests. A production recorder would run on dedicated hardware with persistent counters and asymmetric signatures, but the structure is the same.

```python
import hashlib
import hmac
import json
import os
import threading
import time
from collections import deque
from dataclasses import dataclass
from typing import Any, Callable, Deque, Dict, List, Optional


@dataclass(frozen=True)
class Sample:
    t: float                      # monotonic seconds
    channel: str
    payload: Dict[str, Any]


class EventRecorder:
    """Pre-event ring buffer, bounded post-event capture, hash-chained sealed event files."""

    def __init__(self, out_dir: str, key: bytes, *, pre_s: float = 10.0,
                 post_s: float = 5.0, max_event_s: float = 60.0,
                 max_samples: int = 200_000,
                 clock: Callable[[], float] = time.monotonic,
                 build_info: Optional[Dict[str, Any]] = None):
        self._dir, self._key = out_dir, key
        self._pre_s, self._post_s, self._max_event_s = pre_s, post_s, max_event_s
        self._clock = clock
        self._ring: Deque[Sample] = deque(maxlen=max_samples)     # hard memory bound
        self._event: Optional[List[Sample]] = None
        self._reasons: List[Dict[str, Any]] = []
        self._t_trigger = self._t_end = self._t_hard_end = 0.0
        self._event_no = 0            # a real recorder persists this in non-volatile memory
        self._build = build_info or {}
        self._lock = threading.Lock()
        os.makedirs(out_dir, exist_ok=True)

    # ---- data path -------------------------------------------------------
    def record(self, channel: str, payload: Dict[str, Any]) -> None:
        now = self._clock()
        sample = Sample(now, channel, payload)
        with self._lock:
            if self._event is None:
                self._ring.append(sample)
                while self._ring and now - self._ring[0].t > self._pre_s:
                    self._ring.popleft()                          # time-based eviction
            else:
                self._event.append(sample)
                if now >= self._t_end:
                    self._finalize_locked()

    def tick(self) -> None:
        """Call periodically so a stalled data path cannot leave an event open forever."""
        with self._lock:
            if self._event is not None and self._clock() >= self._t_end:
                self._finalize_locked()

    def trigger(self, reason: str, **details: Any) -> None:
        now = self._clock()
        with self._lock:
            entry = {"reason": reason, "t": now, **details}
            if self._event is None:
                self._event = list(self._ring)                    # freeze pre-event history
                self._ring.clear()
                self._reasons = [entry]
                self._t_trigger = now
                self._t_end = now + self._post_s
                self._t_hard_end = now + self._max_event_s
            else:                                                 # merge into the open event
                self._reasons.append(entry)
                self._t_end = min(now + self._post_s, self._t_hard_end)

    # ---- sealing ---------------------------------------------------------
    def _finalize_locked(self) -> None:
        assert self._event is not None
        self._event_no += 1
        name = f"event_{self._event_no:06d}.jsonl"
        tmp, final = (os.path.join(self._dir, name + ".tmp"),
                      os.path.join(self._dir, name))
        chain = hashlib.sha256(b"GENESIS").digest()

        with open(tmp, "wb") as f:
            def emit(rec: Dict[str, Any]) -> None:
                nonlocal chain
                line = json.dumps(rec, sort_keys=True, separators=(",", ":")).encode()
                chain = hashlib.sha256(chain + line).digest()     # hash chain
                f.write(line + b"\n")

            emit({"type": "header", "event_no": self._event_no,
                  "t_trigger": self._t_trigger, "reasons": self._reasons,
                  "build": self._build, "pre_s": self._pre_s, "post_s": self._post_s})
            for s in self._event:
                emit({"type": "sample", "t": s.t, "ch": s.channel, "d": s.payload})

            seal = {"type": "seal", "samples": len(self._event), "chain": chain.hex(),
                    "mac": hmac.new(self._key, chain, hashlib.sha256).hexdigest()}
            f.write(json.dumps(seal, sort_keys=True).encode() + b"\n")
            f.flush()
            os.fsync(f.fileno())                                  # data on stable storage

        os.replace(tmp, final)                                    # atomic commit
        dfd = os.open(self._dir, os.O_RDONLY)                     # persist the rename (POSIX)
        try:
            os.fsync(dfd)
        finally:
            os.close(dfd)
        self._event, self._reasons = None, []


def verify_event_file(path: str, key: bytes) -> bool:
    with open(path, "rb") as f:
        lines = f.read().splitlines()
    *body, seal_line = lines
    chain = hashlib.sha256(b"GENESIS").digest()
    for line in body:
        chain = hashlib.sha256(chain + line).digest()
    seal = json.loads(seal_line)
    expected = hmac.new(key, chain, hashlib.sha256).hexdigest()
    return seal["chain"] == chain.hex() and hmac.compare_digest(seal["mac"], expected)
```

**Example**: simulated bumper contact with a controlled clock

```python
t = [0.0]
rec = EventRecorder("/tmp/bb", key=b"demo-key", pre_s=2.0, post_s=1.0,
                    clock=lambda: t[0], build_info={"sw": "nav-2.4.1", "cfg": "a9f3"})

for i in range(50):
    t[0] = i / 10                                  # 10 Hz samples
    rec.record("odom", {"v": 0.8, "x": i * 0.08})
    if i == 30:
        rec.trigger("bumper_contact", side="front")

print(verify_event_file("/tmp/bb/event_000001.jsonl", b"demo-key"))
```

**Output**



```
True
```

The event file contains a header, 31 samples (21 from the pre-trigger window including the trigger instant, 10 from the post-trigger window), and a seal line. Flipping a single byte in any sample line makes `verify_event_file` return `False`.

Because this example uses a shared-secret HMAC, anyone holding the key can forge a seal. For evidence that third parties must accept, sign the chain hash with a private key held in a secure element and distribute only the public key.

---

### Time Handling

Reconstruction depends on ordering events across subsystems and correlating with outside evidence.

| Concern | Practice |
| --- | --- |
| **Ordering** | Use a monotonic clock for ordering and durations, since wall-clock time can jump when synchronized. |
| **Absolute time** | Also record wall-clock time with a **sync-quality indicator** (synchronized, holdover, unsynchronized). Use GNSS time, PTP, or NTP as available. |
| **Boot identity** | Record a boot or incarnation counter so monotonic timestamps from different boots are never confused. |
| **Cross-source offsets** | Record measured offsets between the recorder's clock and subsystem clocks (for example sensor hardware timestamps) so analysts can align them. |
| **Latency** | Record both the sensor's measurement time and the recorder's receive time where they differ materially. |
| **Time tampering** | A signed or secure time source, or monotonic counters, makes backdating detectable. |

---

### Formats and Software Identity

- Use a **self-describing, documented container** so records survive tool changes. Chunked formats with embedded schemas, such as MCAP (an open container for timestamped multi-channel data with per-chunk indexes), or a documented binary layout with a data dictionary, are suitable. Proprietary undocumented formats create long-term risk.
- **Version every schema** and keep backward-compatible decoders under configuration control. A retrieval tool that cannot open last year's record is a defect.
- **Tie each event to software identity**: build ID, commit hash, parameter and configuration hash, ML model hash, map version, and recorder firmware version. Without these, a record cannot be reproduced or attributed.
- Use fixed-point or documented floating-point encodings and state the byte order. Units and coordinate frames belong in the dictionary.
- Include **attachments** for context that explains the record, such as a configuration snapshot or calibration file, when the container supports them.

**Example**: event record layout



```
EventRecord
├── header
│   ├── event_no, boot_no, power_cycle_no
│   ├── recorder_fw_version, schema_version
│   ├── software identity (build, config hash, model hash, map version)
│   ├── clock quality, trigger time (monotonic + wall)
│   └── trigger reasons (class, source, details)
├── element tables (each with timestamps and validity codes)
│   ├── pose and motion
│   ├── commands and feedback
│   ├── safety system state
│   ├── autonomy mode and handovers
│   ├── perception and decision summaries
│   ├── operator and remote inputs
│   └── communication, health, recorder status
├── optional snapshots (images, scans)
└── seal (hash chain, signature or HMAC, counter value)
```

---

### ROS 2 Integration

ROS 2's bag recorder provides a convenient capture layer. Its **snapshot mode** keeps recent messages in an in-memory buffer and writes them to disk only when a service is called, which matches the pre-trigger idea.

**Example**: recorder in snapshot mode

```bash
ros2 bag record -s mcap --snapshot-mode --max-cache-size 200000000 \
  -o /data/blackbox/rolling \
  /tf /tf_static /odom /cmd_vel /scan /safety/events /diagnostics
```

**Example**: trigger node with post-trigger delay and hold-off

```python
import time

import rclpy
from rclpy.node import Node
from rosbag2_interfaces.srv import Snapshot
from std_msgs.msg import String


class BlackBoxTrigger(Node):
    def __init__(self):
        super().__init__("blackbox_trigger")
        self.declare_parameter("post_trigger_s", 5.0)
        self.declare_parameter("holdoff_s", 30.0)
        self._client = self.create_client(Snapshot, "/rosbag2_recorder/snapshot")
        self.create_subscription(String, "/safety/events", self._on_event, 10)
        self._timer = None
        self._last_dump = -1e9                     # monotonic time of last dump

    def _on_event(self, msg: String) -> None:
        now = time.monotonic()
        if self._timer is not None or now - self._last_dump < self.get_parameter("holdoff_s").value:
            return                                  # merge into pending dump or hold off
        self.get_logger().warn(f"trigger: {msg.data}, dumping after post window")
        self._timer = self.create_timer(self.get_parameter("post_trigger_s").value, self._dump)

    def _dump(self) -> None:
        self.destroy_timer(self._timer)
        self._timer = None
        self._last_dump = time.monotonic()
        if not self._client.service_is_ready():
            self.get_logger().error("snapshot service unavailable")
            return
        self._client.call_async(Snapshot.Request())


def main():
    rclpy.init()
    rclpy.spin(BlackBoxTrigger())


if __name__ == "__main__":
    main()
```

The snapshot service name and the way snapshot output is organized vary by ROS 2 distribution and recorder node name, so verify with `ros2 service list` on the target.

**Limitations of snapshot-mode recording as a black box**

- The pre-trigger window in seconds equals $S_{cache}/R$ and changes with the data rate. A 200 MB cache at 20 MB/s holds about 10 s, but fewer seconds during bursts.
- The buffer is in RAM on the main computer. It is lost on power failure or a crash of the recorder, and the main computer's failure takes the evidence with it.
- Output files are not tamper-evident by themselves. Add hashing and signing in a post-processing step (for example hash the closed file and store the signed hash in a separate log), and add metadata such as software identity.
- A snapshot dump gives the buffer at call time, so the post-trigger window must be implemented by *delaying* the call, as shown.

This setup is a pragmatic Tier 0 or Tier 1 recorder for engineering and fleet diagnostics. Where evidence must stand up to scrutiny, move the recorder to independent hardware.

---

### Retrieval, Forensics, and Chain of Custody

#### Incident Workflow

```mermaid
flowchart TD
    A[Incident or near-miss] --> B[Make safe, preserve power state per procedure]
    B --> C[Confirm event slot is locked]
    C --> D[Authenticated retrieval, read-only copy]
    D --> E[Hash the copy, record chain of custody]
    E --> F[Verify seals and chains]
    F --> G{Valid?}
    G -- No --> H[Document integrity failure, use secondary sources]
    G -- Yes --> I[Decode with versioned tool]
    I --> J[Reconstruct timeline across subsystems]
    J --> K[Correlate with video, logs, witness accounts]
    K --> L[Incident report and corrective actions]
    L --> M[Update triggers, data elements, and software]
```

#### Practices

- **Preserve the original.** Work on a verified copy. Hash the original and the copy and store the hashes with a custody log (who, when, why, tool versions).
- **Authenticated retrieval only.** Retrieval requires credentials or physical access controls, and each access is itself logged (and appears in the next record).
- **Controlled decode tooling.** Keep the retrieval and decoding tool under version control, with documentation of the data dictionary and units. Archive the tool alongside the data.
- **Independent verification.** A second tool or team verifies critical findings where the consequences justify it.
- **Complementary evidence.** The recorder is one source. Combine it with site cameras, maintenance records, and witness statements.
- **Standard report.** Produce a consistent incident report (trigger, timeline, commands versus responses, safety function states, mode changes, data validity notes).
- **Feedback loop.** Use findings to improve triggers, data elements, windows, and the robot's safety design.

---

### Privacy, Security, and Legal Considerations

Black box data can include location, images or audio of bystanders, operator identity, and behavioral data about workers. Laws on data protection, workplace monitoring, and evidence differ by jurisdiction. The points below are engineering design inputs, not legal advice.

| Concern | Design response |
| --- | --- |
| **Data minimization** | Record the least data that supports the stated purpose. Prefer summaries (distances, tracked-object boxes) to raw images where adequate. |
| **Purpose limitation** | Document why each element is recorded and restrict use to that purpose (incident investigation, safety improvement). |
| **Retention** | Define retention per event class. Delete non-locked events on a schedule and hold locked events only as long as justified or legally required. |
| **Access control** | Authenticated, logged retrieval. Separate duties between operators and investigators where practical. |
| **Encryption** | Protect data at rest and in transit. Use key management that supports legitimate retrieval after severe damage (key escrow or recovery procedures). |
| **Redaction and separation** | Keep safety-critical data in a stream separate from personal data (images, audio) so they can have different access and retention. |
| **Ownership and consent** | Data ownership and retrieval rights differ by jurisdiction and domain. For passenger vehicles, some jurisdictions define the owner's rights over EDR data. Workplace deployments may require notice, works-council agreement, or consultation. |
| **Cybersecurity** | Threat-model the recorder: physical extraction, firmware replacement, key theft, tampering with trigger inputs. Protect data against manipulation. |
| **Transparency** | Disclose to users and affected parties that recording occurs and what is recorded, as required. |

---

### Standards and Regulatory Landscape

No single standard covers all robots. Requirements come from the application domain, product standards, and national or regional regulation. Verify current editions, scope, and dates.

| Domain | Reference | Relevance |
| --- | --- | --- |
| **Road vehicles (US)** | 49 CFR Part 563 | Defines data elements, format, survivability, and retrieval for EDRs, for vehicles equipped with them (manufactured on or after 1 September 2012 for the stated scope). |
| **Road vehicles (standard)** | IEEE 1616-2021 | Motor vehicle event data recorder standard (revision of the 2004 edition). |
| **Road vehicles (EU/UN)** | Regulation (EU) 2019/2144, UN Regulation No. 160 (light vehicles M1, N1), UN Regulation No. 169 (heavy vehicles M2, M3, N2, N3), Delegated Regulations (EU) 2022/545 and 2024/2220 | EDR requirements and type-approval. Data protection against manipulation is tied to UN Regulation No. 155 (cybersecurity). |
| **Automated driving** | UN Regulation No. 157 (ALKS) | Introduces data storage for automated driving (DSSAD) concepts such as recording mode transitions. |
| **Civil aviation** | EUROCAE ED-112A (and later revisions) for crash-protected airborne recorder systems (FDR, CVR, image recorders), ED-155 for lightweight flight recording systems | Survivability and recording requirements for aircraft recorders. |
| **Rail and marine** | Rail on-board driving data recording (IEC 62625 series), marine voyage data recorders (IEC 61996 series) | Sector-specific recorder requirements. |
| **Robotics and autonomy (guidance)** | The ethical black box proposal and draft open standard for social robots, IEEE 7001 (transparency of autonomous systems), UL 4600 (safety evaluation of autonomous products, including safety-case and field-data expectations) | Informs what a robot recorder should capture and how transparency and accountability are supported. |
| **Machinery** | Product safety standards for the specific machine type, and the EU Machinery Regulation (EU) 2023/1230 | [Unverified] Provisions relating to safety-related data for machinery with self-evolving behavior may affect recording obligations. Check the regulation text for your machine category and the date of application. |

**Survivability tests** in aviation recorder standards cover categories such as impact shock, penetration, static crush, high-temperature fire, low-temperature fire, fluid immersion, and deep-sea pressure. [Unverified] Commonly cited headline values include a 3400 g impact shock of about 6.5 ms and a 1100 °C fire for 60 minutes. Consult the current edition of the standard for exact figures. Ground robots rarely need these levels, but the *categories* (crush, fire, water, shock) are a useful checklist for defining the survivability class from the platform's hazards.

---

### Validation and Testing

| Test | Method | Pass criterion |
| --- | --- | --- |
| **Trigger coverage** | Inject each trigger (impact, e-stop, safety fault, manual, watchdog reset) | Event captured with the correct class, reason, and window. |
| **Pre-event completeness** | Trigger at random times under full load | Pre-trigger data spans at least $T_{pre}$ with no unexplained gaps. |
| **Post-event window** | Trigger repeatedly and in bursts | Bounded extension works, events merge, maximum duration respected. |
| **Power-fail** | Cut power at random points: before trigger, during post window, mid-flush, during commit | Last complete event is intact. Partial events detected and discarded. No corruption of earlier slots. |
| **Hold-up energy** | Cut power at maximum event size, at temperature extremes, with aged capacitors | Flush completes with margin. |
| **Endurance** | Accelerated write cycling, long soak | Wear stays within the lifetime budget. Wear-leveling and bad-block handling work. |
| **Overwrite protection** | Fill all slots, continue operating | Locked events are never overwritten, saturation policy behaves as specified. |
| **Integrity** | Flip bits, truncate, reorder, and replace files | Verification fails in every case. Valid files verify. |
| **Non-interference** | Measure control-loop jitter and CPU with the recorder on and off, including queue saturation | No measurable violation of timing budgets. Drop counters report loss, and priority channels are never dropped. |
| **Recorder fault handling** | Fail storage, clock, or the recorder process | Fault flagged and recorded, failure policy enforced, robot behavior as designed. |
| **Time** | Remove sync, step the wall clock, reboot repeatedly | Ordering preserved by monotonic time and boot IDs, sync quality recorded. |
| **Survivability (as required)** | Shock, vibration, thermal, ingress, drop and crush tests per risk class | Data recoverable after each test. |
| **Retrieval and decode** | Retrieve with authorized and unauthorized access, decode old records with current tools | Unauthorized access denied and logged. Old schemas decode. |
| **Security** | Penetration testing of retrieval interface, firmware update, and key handling | No unauthorized read, write, or unlock. |
| **Privacy** | Review recorded contents against the data dictionary | No unintended personal data. Retention and deletion work. |

Keep a **golden event** with a known content and verify that every release of the recorder and retrieval tool decodes it identically.

---

### Common Pitfalls and Remedies

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Recording only after the trigger | Causes before the event are missing | Continuous pre-event ring buffer. |
| Recorder shares fate with the robot | Power loss or crash destroys the evidence | Independent power, hold-up energy, separate storage, hardwired triggers. |
| Continuous full-rate writes to flash | Premature wear-out | RAM ring plus triggered flush, FRAM/MRAM for frequent small writes. |
| Writing in place without atomic commit | Torn writes corrupt records | New-slot writes, commit last, CRC and sequence numbers, atomic rename plus `fsync`. |
| Unbounded queues or blocking writes | The recorder disturbs real-time control | Bounded lock-free queues, drop policy by priority, dedicated core. |
| Trigger thresholds copied from another platform | False events or missed contacts | Calibrate from measured normal operation. |
| Allowing events to be overwritten | Evidence lost before retrieval | Locked slots, saturation policy, alarms. |
| Wall-clock only timestamps | Ambiguous or falsifiable timelines | Monotonic time, boot IDs, sync-quality flags, secure time. |
| No validity codes | Cannot distinguish zero from failure | Per-element validity status. |
| No software identity in the record | Findings cannot be tied to the code that ran | Build ID, config hash, model hash in every event. |
| Symmetric-key seal only | Anyone with the key can forge | Asymmetric signatures with keys in secure hardware. |
| Retrieval tool not archived | Old data becomes undecodable | Version and archive tools and schemas with the data. |
| Raw video and audio recorded by default | Privacy and legal exposure, high volume | Minimize, separate streams, apply retention and access control. |
| Treating a rosbag snapshot as a black box | No tamper evidence or crash survival | Use it for diagnostics. Use an independent, sealed recorder for evidence. |
| Never testing power-fail or recovery | Recorder fails exactly when needed | Fault-injection campaign on real hardware. |
| Recording the software's belief, not the safety system's | Disagreements between layers are invisible | Record safety controller state and hardware signals directly. |

---

### Design Checklist

1. Derive the data elements, trigger set, and windows from the hazard analysis and applicable standards.
2. Choose the independence tier and survivability class from incident severity and regulatory requirements.
3. Define the data dictionary (units, rates, resolution, validity codes, privacy class) and version it.
4. Size the pre-event ring buffer, event slots, and non-volatile storage from measured data rates.
5. Design the trigger engine with hardwired inputs, debouncing, bounded extension, and class-based handling.
6. Specify slot policy: locked versus FIFO events, saturation behavior, persistent counters.
7. Compute hold-up energy and implement a priority-ordered, power-fail-safe flush.
8. Add integrity: CRCs, sequence numbers, hash chain, signatures with protected keys, secure time.
9. Guarantee non-interference with bounded queues, priority tiers, and measured timing impact.
10. Define recorder failure policy and monitor the recorder's own health.
11. Provide authenticated retrieval, a versioned decoder, and a documented chain-of-custody procedure.
12. Complete privacy, security, and legal review, and set retention rules.
13. Validate triggers, power-fail, endurance, integrity, non-interference, and survivability on real hardware.
14. Plan the lifecycle: schema evolution, tool archival, field firmware updates, and periodic recorder self-tests.

---

**Conclusion**

An event data recorder turns an unexplained incident into an analyzable one. The essential ingredients are a continuous pre-event buffer, well-chosen triggers, independence from the system being observed, power-fail-safe preservation of a small curated dataset, and cryptographic integrity with controlled retrieval. Beyond the engineering, the record's value depends on decodability years later, trustworthy time and software identity, and a privacy and legal framework that justifies what is captured. Design the recorder from the hazards and the evidence needs, validate it by destroying power and corrupting data on real hardware, and keep it distinct from general-purpose logging so that it stays small, protected, and credible.

**Related Topics**

- Data recording formats (rosbag2, MCAP) and snapshot-mode recording
- Health monitoring, heartbeats, and watchdog design for recorder supervision
- Functional safety and safety-rated monitoring (ISO 13849-1, IEC 61508)
- Robot cybersecurity, secure boot, and key management (secure elements, TPM)
- Time synchronization (PTP, NTP, GNSS) and timestamp semantics
- Incident investigation methodology and root cause analysis for robotic systems
- Safety cases and assurance for autonomous systems (UL 4600)
- Privacy engineering and data protection impact assessments for robots
- Flash endurance, wear leveling, and power-loss protection in embedded storage
- Fleet telemetry pipelines and near-miss analytics
- Explainability and decision logging for AI-enabled robot behavior
- Hardware survivability testing (shock, vibration, fire, ingress)