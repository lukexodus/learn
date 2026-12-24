## Industrial Data Sources and Data Types


### Overview

An industrial plant or Cyber-Physical System (CPS) produces data at every layer: raw electrical signals from sensors, tag values in controllers, alarms on operator screens, work orders in manufacturing execution systems, and master data in enterprise software. These data differ in structure, rate, meaning, reliability, and lifetime. Industrial data management starts by knowing what exists, where it originates, what type it is, and what it means. Choices about storage, networking, analytics, and governance follow from that.

**Key Points**

- Industrial data originates at several levels of the automation hierarchy (field devices, controllers, supervisory systems, operations management, enterprise systems), each with different rates, formats, and owners.
- A single value is rarely useful alone. It needs a timestamp, a quality indicator, units, an identity (tag or asset), and context (product, batch, work order, operating mode).
- Data types should be classified along several axes: structure (structured, semi-structured, unstructured), temporal behavior (time series, events, state, transactions, master data), measurement semantics (scale, units, calculated versus raw), and primitive encoding (controller and protocol data types).
- Data volume is dominated by a few high-rate sources (vibration waveforms, images, point clouds). Most tags are low-rate but numerous.
- Data quality problems (stuck values, bad quality flags, unit mismatches, clock skew, counter rollover) are the norm, not the exception, and must be handled at ingestion.
- Metadata and semantic models (asset hierarchy, units, information models) turn raw tags into usable information.

### The Data Landscape by Automation Level

The ISA-95 / Purdue-style hierarchy is a common way to organize industrial systems and the data they produce. It is a conceptual model, and modern architectures flatten or bypass some levels (for example, edge gateways publishing directly to cloud platforms).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img" aria-labelledby="levelsTitle">
<title id="levelsTitle">Industrial data by automation level (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="24" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">Industrial Data by Automation Level (svg_diagram)</text>
<rect x="20" y="40" width="130" height="52" fill="#dbe9ff" stroke="#555555" stroke-width="1.5" />
<text x="85" y="62" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#222222">Level 4</text>
<text x="85" y="80" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Enterprise</text>
<rect x="150" y="40" width="550" height="52" fill="#f5f9ff" stroke="#555555" stroke-width="1.5" />
<text x="162" y="62" font-family="sans-serif" font-size="12" fill="#222222">ERP, PLM, supply chain, finance: master data, orders, BOMs</text>
<text x="162" y="80" font-family="sans-serif" font-size="11" fill="#555555">Transactional and reference data; minutes to days</text>
<rect x="20" y="92" width="130" height="52" fill="#d7f3e3" stroke="#555555" stroke-width="1.5" />
<text x="85" y="114" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#222222">Level 3</text>
<text x="85" y="132" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Operations</text>
<rect x="150" y="92" width="550" height="52" fill="#f4fcf8" stroke="#555555" stroke-width="1.5" />
<text x="162" y="114" font-family="sans-serif" font-size="12" fill="#222222">MES/MOM, historian, LIMS, batch, quality, maintenance</text>
<text x="162" y="132" font-family="sans-serif" font-size="11" fill="#555555">Work orders, genealogy, aggregates, KPIs; seconds to hours</text>
<rect x="20" y="144" width="130" height="52" fill="#fff0cc" stroke="#555555" stroke-width="1.5" />
<text x="85" y="166" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#222222">Level 2</text>
<text x="85" y="184" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Supervisory</text>
<rect x="150" y="144" width="550" height="52" fill="#fffaf0" stroke="#555555" stroke-width="1.5" />
<text x="162" y="166" font-family="sans-serif" font-size="12" fill="#222222">SCADA, HMI, alarm systems, recipes</text>
<text x="162" y="184" font-family="sans-serif" font-size="11" fill="#555555">Tag snapshots, alarms and events, operator actions; 100 ms to seconds</text>
<rect x="20" y="196" width="130" height="52" fill="#fde0dc" stroke="#555555" stroke-width="1.5" />
<text x="85" y="218" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#222222">Level 1</text>
<text x="85" y="236" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Control</text>
<rect x="150" y="196" width="550" height="52" fill="#fff6f5" stroke="#555555" stroke-width="1.5" />
<text x="162" y="218" font-family="sans-serif" font-size="12" fill="#222222">PLC, DCS, RTU, CNC, robot controllers</text>
<text x="162" y="236" font-family="sans-serif" font-size="11" fill="#555555">Process variables, setpoints, outputs, diagnostics; 1 ms to 1 s scan</text>
<rect x="20" y="248" width="130" height="52" fill="#e6e0f5" stroke="#555555" stroke-width="1.5" />
<text x="85" y="270" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#222222">Level 0</text>
<text x="85" y="288" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Process</text>
<rect x="150" y="248" width="550" height="52" fill="#f8f6fd" stroke="#555555" stroke-width="1.5" />
<text x="162" y="270" font-family="sans-serif" font-size="12" fill="#222222">Sensors, actuators, drives, vision, instruments</text>
<text x="162" y="288" font-family="sans-serif" font-size="11" fill="#555555">Raw signals and waveforms, images; microseconds to seconds</text>
<text x="360" y="324" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Rate decreases and context increases moving up; volume per unit of meaning is highest at the bottom</text>
</svg>

### Industrial Data Sources

#### Field Devices: Sensors, Instruments, and Actuators

The physical process is observed and influenced here.

- **Analog signals:** 4–20 mA current loops (the 4 mA "live zero" allows distinguishing a valid zero from a broken wire), 0–10 V, thermocouple and RTD signals, strain-gauge bridges.
- **Digital signals:** discrete on/off (24 V DC), pulse and encoder counts, frequency.
- **Smart and digital interfaces:** HART (digital data superimposed on 4–20 mA), IO-Link (point-to-point smart sensor communication with parameters and diagnostics), fieldbus-connected devices.
- **Data produced:** process values, device status, diagnostics (for example, sensor health, calibration due), and device parameters.

Scaling a 4–20 mA signal to engineering units:

$$x = x_{lo} + \frac{I - 4}{16}\,(x_{hi} - x_{lo})$$

where $I$ is the loop current in mA and $x_{lo}, x_{hi}$ are the range limits. Under the NAMUR NE 43 convention, currents outside roughly 3.8–20.5 mA signal a measurement or device fault and should be flagged as bad quality instead of being scaled.

#### Controllers: PLCs, DCS, RTUs, CNC, and Robot Controllers

Controllers read inputs, execute control logic cyclically (the scan cycle), and write outputs.

- **Data produced:** input and output images, internal variables ("tags"), setpoints (SP), process values (PV), control outputs (OP), PID parameters, counters, timers, state-machine states, diagnostic buffers, and program metadata.
- **Characteristics:** values are updated at the scan or task period (milliseconds to seconds). Memory is limited, and access is via protocols (OPC UA, Modbus, PROFINET, EtherNet/IP, vendor protocols) rather than direct database queries.
- **Robots and CNC:** joint positions, velocities, torques, tool offsets, program counters, spindle load, and machine states.

#### Supervisory Systems: SCADA, HMI, and Alarm Systems

These systems poll or subscribe to controllers, visualize state, and record **alarms and events** (alarm activation, acknowledgement, return to normal, operator actions, setpoint changes, mode changes). They produce event streams with strong audit value.

#### Historians

A process historian stores time-stamped tag values, usually with compression (for example, deadband or swinging-door), quality, and aggregation. It is often the first long-term store for time-series data, and many analytics efforts begin by extracting from it.

#### Manufacturing Execution and Operations Management (MES/MOM)

- **Data produced:** production orders and work orders, operation status, material consumption, as-built records and **genealogy** (which lots and components went into which product), quality results, downtime and reason codes, OEE inputs, labor and equipment logs.
- **Nature:** transactional, relational, with business keys (order, lot, serial number) that link physical events to products.

#### Enterprise Systems: ERP, WMS, QMS, CMMS, PLM

- **ERP:** orders, inventory, costs, bills of materials, routings, suppliers, customers.
- **WMS / logistics:** locations, movements, shipments.
- **Quality Management (QMS) and laboratory (LIMS):** specifications, inspection plans, test results, nonconformances.
- **Maintenance (CMMS/EAM):** asset registers, maintenance orders, spare parts, failure codes.
- **PLM / engineering:** product structures, CAD models, change records.

These are mostly structured master and transactional data with strict schemas and access control.

#### Machine Vision, Metrology, and Test Systems

Cameras, 3D scanners, coordinate-measuring machines (CMMs), and end-of-line test benches produce images, point clouds, measurement reports, and waveforms. They are usually large, unstructured or semi-structured, and need metadata linking each artifact to a part, station, and time.

#### Condition Monitoring and Diagnostics

Vibration, acoustic emission, ultrasound, thermography, oil analysis, and motor current signature data. Vibration is typically sampled at kilohertz rates. Data may be captured as continuous waveforms or as periodic snapshots and derived features (RMS, kurtosis, spectral peaks).

#### Energy and Utilities

Electrical meters (power, energy, power quality), compressed-air, water, steam, and gas metering. Often low-rate cumulative counters, sometimes with high-rate power-quality data.

#### Logistics and Location

Barcode and RFID scans, AGV/AMR telemetry (pose, battery, mission state), and real-time locating system (RTLS) positions. Mostly event and spatio-temporal data.

#### IT/OT Infrastructure and Security Data

Network flow telemetry, device inventories, system and application logs, firmware versions, authentication events, and security alerts. These are semi-structured logs and metrics, important for reliability and cybersecurity.

#### Engineering and Configuration Data

P&IDs, electrical drawings, PLC and HMI programs, network configurations, device configurations, and information models (for example, AutomationML or OPC UA information models). These define what the runtime data means, and their version history is itself a data source.

#### Human-Generated Data

Operator logbooks, shift handover notes, maintenance technician comments, manual inspection checklists, and free-text defect descriptions. Valuable but unstructured and inconsistent.

#### External and Simulation Data

Weather, energy prices, supplier and customer data, regulatory data, and outputs of simulations and digital twins (including synthetic data used to augment scarce failure data).

**Summary table:**

| Source | Typical data | Typical rate (varies widely) | Typical access |
| --- | --- | --- | --- |
| Sensors and actuators | Analog and digital signals, diagnostics | µs to s | Wiring, HART, IO-Link, fieldbus |
| PLC / DCS / CNC / robot | Tags, states, counters | 1 ms to 1 s | OPC UA, fieldbus, vendor protocols |
| SCADA / HMI | Tag snapshots, alarms, events | 100 ms to s | OPC UA, drivers, SQL |
| Historian | Compressed time series | s to min (stored) | Historian API, SQL, OPC UA HA |
| MES / MOM | Orders, genealogy, results | Event-driven | SQL, REST, message bus |
| ERP / CMMS / PLM | Master and transactional data | Event or batch | SQL, REST, files, APIs |
| Vision / metrology | Images, point clouds, reports | Per part or per frame | Files, object storage, vendor APIs |
| Condition monitoring | Waveforms, spectra, features | kHz (raw), min to h (features) | Dedicated systems, OPC UA, files |
| Energy meters | Cumulative and instantaneous values | 1 s to 15 min | Modbus, BACnet, M-Bus, MQTT |
| Logistics / RTLS | Scans, positions, mission states | Event-driven to 100 Hz | MQTT, REST, vendor APIs |
| IT/OT logs | Logs, metrics, flows | Event-driven | Syslog, agents, streaming |

### Acquisition Interfaces

The data type one receives depends on the interface used to acquire it. Common choices:

| Interface | Role | Data characteristics |
| --- | --- | --- |
| OPC UA | Platform-independent client/server and publish/subscribe standard with information models | Typed values with status codes and timestamps, browseable address space, methods, events, history |
| Modbus (RTU/TCP) | Simple register-based protocol | 16-bit registers and coils, no built-in quality or timestamp, device-specific mapping |
| PROFINET / EtherNet/IP | Industrial Ethernet for controller-device communication | Cyclic process data and acyclic parameters |
| MQTT (with Sparkplug B) | Lightweight publish/subscribe transport, Sparkplug adds a payload and state-management convention | Metrics with names and types, birth and death messages for state awareness |
| MTConnect | Read-only standard for machine tool and equipment data | Samples (continuous values), events (discrete states and messages), conditions (health states) |
| IO-Link / HART | Smart device communication at the field level | Process data plus parameters and diagnostics |
| REST / SQL / files | Enterprise and batch integration | Structured records, CSV or JSON, documents and images |

**OPC UA data model highlights.** An OPC UA `DataValue` carries a value, a `StatusCode` (Good, Uncertain, Bad, with sub-codes), a source timestamp (when the device produced it), and a server timestamp (when the server recorded it). Built-in data types include Boolean, signed and unsigned integers of 8 to 64 bits, Float, Double, String, DateTime (a 64-bit count of 100-nanosecond intervals since 1601-01-01 UTC), GUID, ByteString, and structured types. Distinguishing source from server timestamps matters for correct time alignment.

### Data Types

#### By Structure

| Class | Description | Industrial examples | Typical storage |
| --- | --- | --- | --- |
| Structured | Fixed schema, rows and columns | ERP tables, MES records, tag lists, maintenance orders | Relational databases |
| Semi-structured | Self-describing, flexible schema | JSON or XML messages, logs, device configuration, Sparkplug payloads | Document stores, log platforms, object storage |
| Unstructured | No predefined schema | Images, video, audio, point clouds, PDFs, operator notes | Object storage with metadata index |

#### By Temporal Behavior

**Time-series data.** Ordered observations of a quantity over time. Each record has at least a timestamp, a value, a quality indicator, and an identifier (tag, asset, or channel). Subtypes:

- *Regular* (fixed sampling interval) versus *irregular* (exception-reported, only when changed).
- *Continuous signals* (temperature, pressure, speed) versus *discrete signals* (on/off, state enumerations).
- *Cumulative counters* (energy, parts produced), which are monotonically increasing until they roll over.
- *High-frequency waveforms* (vibration, current), typically stored as blocks with a sample rate and start time rather than one record per sample.

**Event data.** Discrete occurrences with a timestamp and attributes: alarms, state changes, operator actions, faults, scans, and message arrivals. Events are irregular, and the order and exact time matter.

**State data.** The current condition of an entity (machine state, mode, recipe step), often derived from events. Interval-based representations (state, start time, end time) are common for downtime analysis and OEE.

**Transactional data.** Business records created by operations: orders, material movements, inspections, maintenance work.

**Batch and lot data.** Records tied to a production run: recipe, parameters, process trajectory, materials consumed, quality results, and genealogy linking inputs to outputs.

**Master and reference data.** Slowly changing descriptive data: asset registers, material masters, bills of materials, specifications, calendars, units of measure. It provides the keys and context for the other types.

**Configuration and engineering data.** Controller programs, device settings, network layouts, and information models. Versions and change history matter, since a changed setpoint or scaling can explain a change in the data.

#### By Measurement Semantics

| Concept | Meaning | Implication |
| --- | --- | --- |
| Nominal / categorical | Labels without order (machine ID, product type, fault code) | Counting, grouping; no arithmetic |
| Ordinal | Ordered categories (priority, severity, grade) | Ranking; differences not meaningful |
| Interval | Numeric with arbitrary zero (temperature in °C) | Differences meaningful; ratios not |
| Ratio | Numeric with true zero (pressure in absolute units, flow, mass) | Ratios meaningful |
| Binary / Boolean | Two states (valve open or closed) | Often a state; consider edge detection |
| Enumeration | Named discrete states (Idle, Run, Fault) | Store with a mapping table and version |
| Counter / accumulator | Monotonic cumulative value | Use differences, handle rollover and reset |
| PV / SP / OP | Process value, setpoint, controller output | Analyze together (error = SP − PV) |
| Raw versus engineering units | Counts versus scaled value | Record scaling, range, and units |
| Calculated / virtual | Derived from other tags (efficiency, OEE) | Record formula and inputs (lineage) |

**Counter rollover.** For an $n$-bit unsigned counter, the true increment between consecutive readings $c_{t-1}$ and $c_t$ is:

$$\Delta = (c_t - c_{t-1}) \bmod 2^{n}$$

This handles a single rollover between samples. It cannot distinguish a rollover from a counter reset to zero, so resets must be detected separately (for example, from a status flag or an implausibly large $\Delta$).

#### Controller and Protocol Primitive Types

Controllers programmed per IEC 61131-3 use a standard set of elementary types:

| Type | Typical size | Notes |
| --- | --- | --- |
| BOOL | 1 bit (often stored in a byte) | Digital signals and flags |
| SINT / INT / DINT / LINT | 8 / 16 / 32 / 64 bits | Signed integers (unsigned variants USINT, UINT, UDINT, ULINT) |
| REAL / LREAL | 32 / 64 bits | IEEE 754 floating point |
| TIME, DATE, TIME_OF_DAY, DATE_AND_TIME | Vendor-dependent | Resolution and epoch vary by vendor |
| STRING / WSTRING | Variable | Character encoding and length limits are vendor-dependent |
| ARRAY, STRUCT, ENUM | Composite | User-defined types and nested structures |

Practical consequences:

- **Endianness and word order.** Modbus transfers 16-bit registers. A 32-bit float spans two registers, and devices differ in byte and word order, so the mapping must be verified per device.
- **Integer scaling.** Many devices expose a scaled integer (for example, temperature in 0.1 °C units) instead of a float. The scale factor belongs in metadata.
- **Precision.** 32-bit floats carry about 7 significant decimal digits, so large cumulative totals stored as REAL lose resolution. Use a 64-bit type for long-running totals.
- **Time representation.** Controller timestamps may be local time, without a time zone, or relative to boot. Normalize to UTC at ingestion and record the original source.

### Time-Series Anatomy and Sampling

A well-formed time-series record has the following fields:

| Field | Purpose |
| --- | --- |
| Identifier | Tag name or asset plus signal ID |
| Timestamp | Source time (preferably UTC, with known resolution), plus ingestion time for latency analysis |
| Value | Typed value in documented engineering units |
| Quality | Good, uncertain, or bad, with reason where available |
| Metadata reference | Units, range, sampling mode, scaling, asset context |

**Sampling theorem.** To represent a signal whose highest frequency component is $f_{max}$ without aliasing, the sampling rate must satisfy:

$$f_s > 2 f_{max}$$

In practice, an anti-aliasing filter precedes the converter, and analyzers typically use only a fraction of the sampling frequency as usable bandwidth. For example, a vibration channel sampled at 25.6 kHz commonly supports analysis up to roughly 10 kHz. Sampling a signal with significant content above $f_s/2$ without such a filter folds that content into lower frequencies, producing misleading spectra that cannot be corrected afterward.

**Timing issues.** Jitter in sampling intervals, drifting clocks, and unsynchronized devices cause misaligned data. Time synchronization (for example, NTP for coarse alignment, PTP for tight alignment) and recording both source and ingestion timestamps are standard mitigations.

### Event and Alarm Data

Alarm and event data should be modeled as state-bearing records, not just messages. An alarm management lifecycle (as in ISA-18.2) distinguishes states such as normal, active unacknowledged, active acknowledged, returned-to-normal unacknowledged, shelved, suppressed by design, and out of service. Typical attributes:

| Attribute | Example |
| --- | --- |
| Alarm ID and tag | `TT-4102.HI` |
| Priority / severity | Critical, major, minor |
| State transition | Activated, acknowledged, returned to normal |
| Timestamps | Activation, acknowledgement, return to normal |
| Operator and station | Who acknowledged, where |
| Context | Operating mode, product, setpoint at the time |

Key performance indicators include alarms per operator per time window, standing alarms, and chattering alarms (repeated activation of the same alarm). Commonly cited guidance (for example, in EEMUA 191) suggests an average of about one alarm per 10 minutes per operator as a manageable long-term rate, though suitable targets depend on the process and plant.

The MTConnect model offers a useful three-way split for equipment data: **Samples** (continuously varying values), **Events** (discrete states and messages), and **Conditions** (health indicators such as normal, warning, fault, unavailable).

### Batch, Hierarchy, and Context Models

Plant data becomes interpretable when tied to a consistent model of equipment and production.

- **Equipment hierarchy (ISA-95):** enterprise, site, area, work center (for example, production line, process cell, production unit), work unit.
- **Physical model (ISA-88):** enterprise, site, area, process cell, unit, equipment module, control module. Procedural recipes then describe how a batch uses this equipment.
- **Asset Administration Shell (AAS), OPC UA information models, AutomationML, and MTConnect device models** provide standardized, machine-readable descriptions of assets and their data points.
- **Product and process context:** order, batch or lot, recipe version, operation, and shift. Without this, a pressure trace cannot be tied to a product's quality result.

A **unified namespace** is a design pattern that organizes data under a consistent hierarchical naming scheme (for example, `enterprise/site/area/line/cell/signal`), typically on a message broker, so that producers and consumers share one logical view of current state.

#### Example Contextualized Records

A time-series sample with metadata and context:

```json
{
  "tag": "plant1/pressing/line2/press07/hydraulic_pressure",
  "timestamp": "2026-10-06T08:15:30.250Z",
  "value": 182.4,
  "unit": "bar",
  "quality": "Good",
  "source": {"system": "PLC-07", "type": "REAL", "sampling": "on_change", "deadband": 0.5},
  "context": {"order": "WO-558201", "product": "P-4471", "recipe_version": "3.2", "mode": "Production"}
}
```

An alarm event:

```json
{
  "event_id": "evt-9918374",
  "alarm_id": "TT-4102.HI",
  "state": "ActiveUnacknowledged",
  "priority": "major",
  "activated_at": "2026-10-06T08:16:02.118Z",
  "value_at_activation": 91.7,
  "limit": 90.0,
  "unit": "degC",
  "asset": "plant1/mixing/line1/reactor02",
  "context": {"batch": "B-20261006-017", "phase": "Heating"}
}
```

A batch genealogy fragment:

```json
{
  "lot": "L-77120",
  "product": "P-4471",
  "produced_on": "plant1/pressing/line2/press07",
  "consumed": [
    {"lot": "RM-3301-45", "material": "steel_coil", "qty": 220.0, "unit": "kg"},
    {"lot": "RM-8812-02", "material": "lubricant", "qty": 1.4, "unit": "L"}
  ],
  "quality": {"inspection_id": "QI-99120", "result": "Pass"}
}
```

### Data Characteristics: Volume, Velocity, Variety, Veracity

Raw data volume for a source follows:

$$V_{day} = f_s \cdot N_{ch} \cdot b \cdot 86400$$

where $f_s$ is the samples per second per channel, $N_{ch}$ the number of channels, and $b$ the bytes per sample (including timestamp and quality overhead if stored per sample).

| Dimension | Industrial meaning |
| --- | --- |
| Volume | Dominated by waveforms, images, and point clouds, while most tags are tiny |
| Velocity | From millisecond control data to daily batch transfers, with bursts around events |
| Variety | Time series, events, transactions, images, documents, models, in many formats and protocols |
| Veracity | Sensor accuracy, drift, bad quality, manual entry errors, inconsistent naming |

### Data Quality Issues and Preprocessing

| Problem | Symptom | Typical handling |
| --- | --- | --- |
| Bad or uncertain quality | Quality flag not Good | Exclude or flag, do not interpolate silently |
| Stuck (flatline) values | Constant value for implausibly long | Detect by variance threshold, mark as suspect |
| Spikes and outliers | Single implausible values | Range and rate-of-change checks, robust filters |
| Sensor drift | Slow bias | Compare with reference or redundant sensors, schedule calibration |
| Unit or scale mismatch | Values off by constant factor | Validate against metadata, store units explicitly |
| Clock skew or jumps | Out-of-order or shifted timestamps | Time synchronization, store source and ingestion time |
| Duplicates and late data | Repeated or delayed records | Idempotent ingestion with natural keys, event-time processing |
| Counter rollover or reset | Negative or huge increments | Modular difference with reset detection |
| Missing data | Gaps | Distinguish "unchanged" from "lost" using heartbeats or sequence numbers |
| Naming inconsistency | Same signal, several names | Controlled tag naming conventions and mapping tables |

**Compression and reduction.** Historians and edge devices reduce data volume with:

- **Report by exception (deadband):** transmit a value only when it differs from the last transmitted value by at least a threshold $\delta$, plus a periodic heartbeat. Reconstruction by holding the last value has error below $\delta$ at every original sample time.
- **Swinging-door and similar trend-preserving algorithms:** retain points so the linear interpolation stays within a tolerance.
- **Aggregation:** store min, max, mean, count, first, and last per interval, which retains extremes that averages hide.
- **Lossless compression** for waveforms and archives, and **feature extraction** (RMS, spectral peaks) when raw data is not needed downstream.

Lossy reduction must match the analysis goal. A deadband suited to trending may destroy information needed for spectral analysis or root-cause forensics.

### Implementation Example

The script estimates raw data volumes for typical industrial sources, then demonstrates report-by-exception compression with a heartbeat on a synthetic temperature signal.

```python
import math, random

# ---------- 1) Raw data-volume estimates ----------
sources = [
    # name, samples_per_s, bytes_per_sample
    ("Tri-axial vibration, 25.6 kHz, int16",      25_600 * 3, 2),
    ("Temperature tag, 1 Hz (ts 8B+val 8B+q 2B)", 1,          18),
    ("PLC scan export, 1000 tags @ 10 Hz",        1000 * 10,  18),
    ("Camera 5 MP mono 8-bit, 10 fps, raw",       10,         5_000_000),
    ("Energy meter, 1 reading/15 min",            1 / 900,    18),
]
print(f"{'source':46s} {'MB/s':>10s} {'GB/day':>10s}")
for name, sps, bps in sources:
    rate = sps * bps
    print(f"{name:46s} {rate/1e6:10.4f} {rate*86400/1e9:10.2f}")

# ---------- 2) Report-by-exception (deadband + heartbeat) ----------
rng = random.Random(3)
T = 3600
signal = [70 + 2*math.sin(2*math.pi*t/600) + rng.gauss(0, 0.05) for t in range(T)]

def deadband(values, db, heartbeat):
    kept = [(0, values[0])]
    last_t, last_v = 0, values[0]
    for t in range(1, len(values)):
        if abs(values[t] - last_v) >= db or (t - last_t) >= heartbeat:
            kept.append((t, values[t]))
            last_t, last_v = t, values[t]
    return kept

for db in (0.05, 0.2, 0.5):
    kept = deadband(signal, db, heartbeat=60)
    # zero-order-hold reconstruction
    held, idx, cur = [], 0, kept[0][1]
    for t in range(T):
        if idx < len(kept) and kept[idx][0] == t:
            cur = kept[idx][1]; idx += 1
        held.append(cur)
    max_err = max(abs(a - b) for a, b in zip(signal, held))
    print(f"deadband={db:4.2f} C  kept={len(kept):4d}/{T}  "
          f"reduction={T/len(kept):5.1f}x  max_hold_error={max_err:.3f} C")
```

**Output**

```plaintext
source                                               MB/s     GB/day
Tri-axial vibration, 25.6 kHz, int16               0.1536      13.27
Temperature tag, 1 Hz (ts 8B+val 8B+q 2B)          0.0000       0.00
PLC scan export, 1000 tags @ 10 Hz                 0.1800      15.55
Camera 5 MP mono 8-bit, 10 fps, raw               50.0000    4320.00
Energy meter, 1 reading/15 min                     0.0000       0.00
deadband=0.05 C  kept=1801/3600  reduction=  2.0x  max_hold_error=0.050 C
deadband=0.20 C  kept= 218/3600  reduction= 16.5x  max_hold_error=0.200 C
deadband=0.50 C  kept=  98/3600  reduction= 36.7x  max_hold_error=0.500 C
```

**Reading the results**

- A single tri-axial vibration sensor at 25.6 kHz produces about 13 GB per day of raw data. A thousand-tag PLC export at 10 Hz produces about 15.5 GB per day. A single raw 5-megapixel camera at 10 frames per second produces about 4.3 TB per day. The one-per-second temperature tag (about 1.6 MB per day) and the 15-minute energy meter (about 1.7 kB per day) appear as 0.00 only because of the table's fixed formatting. They are tiny but not zero.
- Volume is dominated by a few high-rate sources, which is why edge preprocessing (feature extraction, compression, event-triggered capture) is usually applied before long-term storage.
- On the synthetic signal, deadband reporting reduced the number of stored samples by 2×, 16.5×, and 36.7× at thresholds of 0.05, 0.2, and 0.5 °C. The maximum error of the held reconstruction stayed within each threshold (up to rounding). The gain at 0.05 °C is small because that threshold is close to the noise level. Real process signals differ from this smooth sinusoid with small Gaussian noise, so achievable ratios vary.
- The heartbeat (60 s here) guarantees that a consumer can tell "value unchanged" from "source silent", but it also sets a floor on the number of stored samples.
- This technique suits trend data. It is not appropriate for vibration waveforms needing spectral analysis, where the full-rate samples are the information.

### Mapping Data Types to Storage and Use

| Data type | Typical storage | Typical consumers |
| --- | --- | --- |
| Time series (tags, sensors) | Time-series database or historian, with downsampled aggregates | Trending, SPC, anomaly detection, digital twins |
| High-rate waveforms | Columnar or blob storage in compressed blocks, plus extracted features | Condition monitoring, vibration analysis |
| Events and alarms | Log store, event database, or relational tables | Alarm analysis, root cause, audit |
| Transactions, master data | Relational databases | MES/ERP reporting, traceability |
| Batch and genealogy | Relational or graph storage | Traceability, recall, quality analysis |
| Images and point clouds | Object storage plus metadata index | Inspection, machine learning |
| Asset and relationship models | Graph or document store, information-model servers | Contextualization, digital twins |
| Documents and notes | Document store, search index | Knowledge retrieval, maintenance support |
| Configuration and code | Version control, configuration management database | Change tracking, diagnosis |

Retention is usually tiered: recent data at full resolution ("hot"), older data aggregated ("warm"), and long-term archives in cheap storage ("cold"). Raw data surrounding significant events (alarms, quality failures) is often retained at full resolution even when routine data is downsampled.

### Governance and Security Considerations

- **Ownership and access:** define a data owner for each source, and apply least-privilege access. Process recipes, tuning parameters, and product designs often constitute sensitive intellectual property.
- **Personal data:** operator IDs, location tracking, and video can be personal data in many jurisdictions, requiring minimization, purpose limitation, and retention limits.
- **Lineage and provenance:** record where data came from, what transformations were applied, and which version of scaling or calculation logic was used.
- **Security:** segment OT networks and control data flows between levels according to recognized practice (for example, IEC 62443), authenticate and encrypt data in transit where devices support it, and treat the data acquisition path as part of the security boundary.
- **Data contracts:** agree schema, units, update rates, and quality semantics between producers and consumers, and version them.

### Common Pitfalls

- Storing values without units, timestamps in unknown time zones, or without quality flags.
- Treating all tags as equally important, which leads to storing everything at maximum rate and exhausting storage.
- Interpolating across bad-quality or missing data without marking it.
- Ignoring endianness, scaling factors, and word order when reading registers.
- Using 32-bit floats for long-running cumulative totals.
- Mixing source timestamps and ingestion timestamps, which distorts latency and correlation analysis.
- Aggregating by mean only, which hides peaks and short excursions.
- Inconsistent tag naming and missing asset hierarchy, which makes cross-plant analytics impossible.
- Applying lossy compression suitable for trending to data needed for forensic or spectral analysis.
- Not capturing configuration changes, so an unexplained shift in the data cannot be traced to a recalibration or program edit.
- Losing the link between process data and product (order, batch, serial number), which blocks quality and traceability analysis.

### Conclusion

Industrial data comes from a wide range of sources, from raw sensor signals to enterprise transactions, and it takes many forms: time series, events, states, transactions, images, models, and text. Understanding the source, rate, type, quality, and context of each stream is the foundation for everything built on it. The practical discipline is to capture each value with a timestamp, quality, units, identity, and context, to classify data types so that storage and processing match their behavior, to reduce high-rate data close to the source in a way that fits the analysis purpose, and to maintain consistent metadata and asset models so that data can be trusted and combined across systems.

**Related Topics**

- Time-series databases and historians: compression, retention, and downsampling
- Contextualization and unified namespace design
- OPC UA information models, Asset Administration Shell, and AutomationML
- ISA-95 and ISA-88 models for equipment, batch, and operations data
- Data quality engineering for sensor data (validation, imputation, drift detection)
- Edge preprocessing and event-triggered capture for high-rate data
- Industrial data pipelines: streaming versus batch ingestion
- Data governance, lineage, and data contracts for OT/IT integration
- Alarm management (ISA-18.2) and event analytics
- Feature engineering for condition monitoring and predictive maintenance