## Sensor Message Standards and Timestamping

### Overview

Sensor message standards define the structured, interoperable data formats through which sensor readings are represented and exchanged between software components, while timestamping defines when — relative to a shared time reference — each reading was actually acquired. Both are foundational to multi-sensor robotic systems: standardized message formats allow independently developed drivers, fusion algorithms, and visualization tools to interoperate without custom per-sensor integration code, while correct timestamping allows temporally-sensitive algorithms (sensor fusion, SLAM, control) to correctly relate measurements taken by different sensors, potentially on different processors, at different rates.

Weaknesses in either area — an underspecified message format, or a subtly incorrect timestamp — tend to produce failures that are difficult to diagnose because individual sensor readings can each look entirely reasonable in isolation.

### Key Points

- **Message standards decouple producers and consumers**: A standardized message schema (e.g., ROS's `sensor_msgs/Imu`) allows any driver publishing that format to be consumed by any tool expecting it, without bespoke integration.
- **Timestamp semantics must be explicit**: A timestamp can represent several different events — "when the physical measurement occurred," "when the sensor's onboard processor finished computing the value," "when the message arrived at the receiving software" — and these can differ by a delay that is significant relative to the dynamics being measured. Ambiguity here is a common, subtle source of fusion error.
- **Clock domains and synchronization**: In distributed systems (a sensor on a microcontroller, a camera on a separate compute unit, a cloud logging service), each subsystem's clock may run independently and drift relative to the others; correct timestamping requires an explicit strategy for relating these clock domains, such as NTP, PTP, or hardware-triggered common time bases.
- **Covariance/uncertainty representation**: Well-designed sensor message standards include not just the mean measurement value but its associated uncertainty (e.g., a covariance matrix), enabling downstream probabilistic fusion algorithms (Kalman filters, factor graphs) to correctly weight each sensor's contribution.
- **Units and coordinate frame conventions**: A message standard is incomplete without unambiguous units (SI units are the near-universal convention in robotics message standards) and a defined coordinate frame convention (e.g., right-handed, REP-103 in ROS) — silent unit or frame mismatches are a frequent integration bug source.

### Anatomy of a Sensor Message

A well-designed sensor message typically contains four categories of information:

```mermaid
flowchart TD
    MSG["Sensor Message"] --> A["Header<br/>(timestamp, coordinate frame ID, sequence number)"]
    MSG --> B["Measurement Data<br/>(the physical quantity/quantities, in defined units)"]
    MSG --> C["Uncertainty<br/>(covariance matrix or per-field variance, when available)"]
    MSG --> D["Metadata<br/>(sensor mode, status flags, calibration validity)"]
```

**Example: ROS `sensor_msgs/Imu` structure** (illustrative of the general pattern, not ROS-specific in concept):

```yaml
header:
  stamp: {sec: 1706312445, nanosec: 123456789}   # WHEN the measurement occurred
  frame_id: "imu_link"                            # WHICH coordinate frame the data is expressed in
orientation: {x: 0.0, y: 0.0, z: 0.0, w: 1.0}
orientation_covariance: [0.01, 0, 0, 0, 0.01, 0, 0, 0, 0.01]
angular_velocity: {x: 0.001, y: -0.002, z: 0.0005}   # rad/s (SI unit convention)
angular_velocity_covariance: [...]
linear_acceleration: {x: 0.02, y: -0.01, z: 9.81}    # m/s^2
linear_acceleration_covariance: [...]
```

A covariance value set to `-1` in the first element (by ROS convention) signals "covariance unknown," distinguishing that explicit case from a genuine (if unlikely) zero-uncertainty measurement — a convention that avoids the ambiguity of simply omitting the field.

### Timestamp Semantics: What Does "Timestamp" Actually Mean?

A single sensor reading can plausibly be timestamped at several distinct points, each corresponding to a different event:

| Candidate Timestamp | Event It Represents | Typical Delay from Physical Event |
| --- | --- | --- |
| **Hardware trigger time** | When the physical acquisition (e.g., camera shutter, ADC sample) actually occurred | Reference point — ideally zero delay by definition |
| **Onboard processing completion** | When the sensor's internal microcontroller finished computing/packaging the value | Sensor-internal processing latency (µs to ms range, sensor-dependent) |
| **Bus transmission receipt** | When the value arrived at the host system over its communication bus | Bus latency + queueing (variable, especially under bus contention) |
| **Software timestamp (message creation)** | When the receiving driver software stamped the message, often via `now()` at the point the value was read from a buffer | OS scheduling latency, driver polling interval, potentially the largest and most variable component |

[Inference] For a slow-changing measurement (e.g., ambient temperature) the choice among these candidates is largely inconsequential. For a fast-dynamics sensor (an IMU during a stepper motion, or a camera on a rapidly rotating platform), using a software timestamp rather than a hardware trigger timestamp can introduce apparent measurement lag equivalent to many sample periods, which fusion algorithms will misinterpret as a genuine part of the system's dynamics unless the delay is characterized and compensated.

**Best practice**: Whenever a sensor or its interface hardware supports a hardware-latched timestamp (a trigger pulse recorded at the moment of physical acquisition), that value should be propagated into the message's timestamp field in preference to a software-side `now()` call made later in the processing pipeline.

### Clock Domains and Cross-System Synchronization

In a distributed robotic system, each processing unit maintains its own local clock, subject to drift (differing oscillator rates cause independent clocks to diverge over time, even if initially aligned).

```mermaid
flowchart LR
    subgraph MCU["Microcontroller Clock Domain"]
        IMU_SENSOR["IMU"] --> MCU_CLK["Local clock (free-running, drifts independently)"]
    end
    subgraph HOST["Host Computer Clock Domain"]
        CAM["Camera"] --> HOST_CLK["System clock (NTP/PTP disciplined)"]
    end
    MCU_CLK -.->|"Requires explicit sync mechanism"| COMMON["Common Time Reference"]
    HOST_CLK -.->|"Requires explicit sync mechanism"| COMMON
```

**Synchronization approaches, in increasing order of precision:**

1. **No synchronization (independent local timestamps)**: Acceptable only when cross-sensor timing precision is not required, or when comparison is done qualitatively rather than at fine time resolution.
2. **NTP (Network Time Protocol)**: Millisecond-level synchronization across networked systems — adequate for logging/telemetry correlation but generally insufficient for tight sensor fusion of fast dynamics.
3. **PTP (Precision Time Protocol, IEEE 1588)**: Sub-microsecond synchronization achievable on suitable hardware/network infrastructure — the same mechanism underlying CIP Sync in EtherNet/IP and used in high-precision multi-sensor robotic and automotive platforms.
4. **Hardware trigger / shared PPS (pulse-per-second) line**: A shared electrical signal directly triggers acquisition across multiple sensors simultaneously, providing the tightest possible synchronization since it operates below the software/OS timing layer entirely.

### Coordinate Frame and Unit Conventions

Ambiguity in units or coordinate frame conventions is a distinct but related failure class from timestamp ambiguity — both stem from a message standard not fully specifying the semantics of its data.

**Common convention pitfalls:**

- **Angular units**: Degrees vs. radians — mixing an actuator interface expecting degrees with a sensor message standardized on radians (as most robotics conventions, including ROS's REP-103, specify) produces a 57.3× scaling error that can be non-obvious in initial testing if the resulting values still fall within a plausible-looking range.
- **Coordinate handedness and axis convention**: Right-handed vs. left-handed frames, and differing axis conventions (e.g., aerospace NED — North-East-Down — versus robotics ENU — East-North-Up) produce sign-flipped or axis-swapped data that can partially "work" in testing before failing in specific orientations or maneuvers.
- **Frame relationship (extrinsic) documentation**: A message's `frame_id` (or equivalent) is only useful if the transformation between that frame and other frames in the system (e.g., via a transform tree) is correctly and currently maintained — a stale or missing extrinsic transform silently corrupts any downstream frame conversion.

### Example: Timestamp Correction for Known Sensor Latency

When a sensor's internal processing latency is known (from its datasheet or empirical characterization) but not automatically compensated by hardware timestamping, software-side correction can partially recover correct timing:

```python
import time

# Example: a sensor with a known, roughly constant internal processing delay
KNOWN_SENSOR_LATENCY_S = 0.008  # 8 ms, from datasheet or empirical measurement

def build_timestamped_message(raw_value, software_read_time):
    """
    software_read_time: time.time() (or monotonic clock) at the moment
    the driver read the value from the sensor's output buffer/register.
    """
    corrected_timestamp = software_read_time - KNOWN_SENSOR_LATENCY_S
    return {
        "value": raw_value,
        "stamp": corrected_timestamp,
        "frame_id": "sensor_link",
    }

read_time = time.monotonic()
msg = build_timestamped_message(raw_value=9.81, software_read_time=read_time)
```

**Output**: The message's `stamp` field reflects an estimate of when the physical measurement actually occurred, rather than when the software happened to read it — a meaningful correction when `KNOWN_SENSOR_LATENCY_S` is a significant fraction of the system's control or fusion loop period. This is a partial mitigation; it corrects for a known *constant* latency but does not address *jitter* in that latency, which requires either hardware timestamping or empirical latency-variance characterization.

### Timestamp Semantics Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="sans-serif">
<text x="320" y="22" text-anchor="middle" font-size="16" font-weight="bold">Candidate Timestamp Points (svg_diagram)</text>
<line x1="60" y1="140" x2="600" y2="140" stroke="#333" stroke-width="1.5" />
<text x="605" y="144" font-size="12">t</text>
<circle cx="100" cy="140" r="5" fill="#2b6cb0" />
<text x="100" y="120" text-anchor="middle" font-size="10">Physical event</text>
<text x="100" y="165" text-anchor="middle" font-size="9">(hardware trigger)</text>
<circle cx="230" cy="140" r="5" fill="#38a169" />
<text x="230" y="120" text-anchor="middle" font-size="10">Onboard processing</text>
<text x="230" y="165" text-anchor="middle" font-size="9">complete</text>
<circle cx="380" cy="140" r="5" fill="#c05621" />
<text x="380" y="120" text-anchor="middle" font-size="10">Bus receipt</text>
<text x="380" y="165" text-anchor="middle" font-size="9">at host</text>
<circle cx="540" cy="140" r="5" fill="#9b2c2c" />
<text x="540" y="120" text-anchor="middle" font-size="10">Software</text>
<text x="540" y="165" text-anchor="middle" font-size="9">stamp (now())</text>

<text x="320" y="210" text-anchor="middle" font-size="11">Distance between points = delay introduced if the wrong candidate is used as "the" timestamp</text>

<text x="320" y="230" text-anchor="middle" font-size="10" fill="#666">Preferred: leftmost available point; worst common practice: rightmost</text>

</svg>

### Common Failure Modes

| Symptom | Likely Cause |
| --- | --- |
| Sensor fusion output lags real system behavior consistently | Software-side timestamping used instead of hardware/trigger timestamp, introducing unmodeled constant latency |
| Fusion accuracy degrades unpredictably under system load | Software timestamp jitter correlated with CPU/OS load, rather than a fixed, compensable delay |
| Values look plausible but system behaves incorrectly in specific orientations | Coordinate frame handedness or axis-convention mismatch (e.g., NED vs. ENU) |
| Silent large-magnitude errors after a units change elsewhere in the system | Degrees/radians (or similar unit) mismatch between an interface and the message standard's documented convention |
| Two sensors' data appears correlated when it should be independent, or vice versa | Both sensors' timestamps derived from the same unsynchronized local clock without a shared time reference, producing spurious or absent correlation in fused estimates |

**Related Topics**

- IEEE 1588 Precision Time Protocol (PTP) Implementation Details
- Covariance Representation and Propagation in Kalman Filtering
- REP-103 and REP-105: ROS Coordinate Frame and Units Conventions
- Hardware-Triggered Multi-Sensor Synchronization Design
- Extrinsic Calibration and Transform Tree Maintenance
- Sensor Datasheet Latency Characterization Methodology