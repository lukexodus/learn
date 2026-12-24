## Interface Control Documents


### Overview

An Interface Control Document (ICD) formally specifies the boundary between two or more subsystems: what is exchanged across the interface, in what format, under what timing and protocol constraints, and who is responsible for each side. In robotics and automation systems, ICDs govern hardware-to-hardware boundaries (e.g., a sensor's electrical and signal interface), software-to-software boundaries (message schemas, API contracts), and hardware-to-software boundaries (device drivers, register maps). The ICD is the contractual artifact that allows subsystems developed by different teams, or even different organizations, to be integrated with a known, verifiable degree of confidence, and is a standard deliverable in aerospace (per NASA and DoD systems engineering practice), automotive, and industrial robotics programs.

### Purpose and Position in the Systems Engineering Lifecycle

```mermaid
flowchart TD
    A[System Requirements] --> B[Functional Decomposition]
    B --> C[Subsystem Boundaries Identified]
    C --> D[Interface Control Document]
    D --> E[Subsystem A Design]
    D --> F[Subsystem B Design]
    E --> G[Integration Testing]
    F --> G
    G --> H{Interface Conformant?}
    H -->|No| D
    H -->|Yes| I[System Integration Baseline]
```

**Key Points:**

- ICDs are typically frozen (baselined) earlier than the subsystem implementations themselves, since both sides of an interface must design against a stable contract.
- Interface changes after baseline follow the same Change Control Board process used for other configuration items, since an ICD is itself a configuration item.
- ICDs reduce integration risk by making interface assumptions explicit rather than implicit in code or tribal knowledge.

### ICD Content Structure

A comprehensive ICD typically contains the following sections:

1. **Scope and Applicability** — which subsystems/versions this ICD governs
2. **Physical Interface** (for hardware) — connector type, pinout, electrical characteristics (voltage levels, current limits, impedance)
3. **Logical/Data Interface** — message formats, field definitions, units, valid ranges, encoding
4. **Protocol/Timing Interface** — communication protocol, message rate, latency bounds, sequencing constraints, handshaking
5. **Error Handling** — fault signaling, timeout behavior, degraded-mode responses
6. **Versioning and Compatibility** — how interface evolution is signaled and how backward compatibility is maintained or broken
7. **Verification Cross-Reference** — test cases used to verify each interface requirement

### Example: Data Interface Specification (Sensor-to-Perception Node)

| Field | Type | Unit | Range | Description |
| --- | --- | --- | --- | --- |
| `timestamp` | uint64 | ns | — | Monotonic capture time |
| `range` | float32 | m | 0.05–40.0 | Measured distance |
| `intensity` | uint8 | — | 0–255 | Return signal strength |
| `status_flags` | uint8 (bitfield) | — | — | Bit 0: sensor fault; Bit 1: out-of-range; Bit 2: low signal |

```json
{
  "message_type": "LidarPointReturn",
  "schema_version": "2.1",
  "fields": {
    "timestamp": "uint64",
    "range": "float32",
    "intensity": "uint8",
    "status_flags": "uint8"
  },
  "max_publish_rate_hz": 20,
  "worst_case_latency_ms": 15,
  "byte_order": "little_endian"
}
```

**[Inference]** Explicit `byte_order` and `schema_version` fields are not universally present in informal interface documentation but are standard practice in ICDs intended to survive cross-team or cross-vendor integration, since implicit assumptions about endianness are a recurring source of integration defects.

### Physical Interface Example (Connector-Level)

| Pin | Signal | Direction | Voltage | Notes |
| --- | --- | --- | --- | --- |
| 1 | VCC | Power in | 24V ± 10% | Main power |
| 2 | GND | Return | 0V | Common ground |
| 3 | CAN_H | Bidirectional | Per ISO 11898-2 | CAN bus high |
| 4 | CAN_L | Bidirectional | Per ISO 11898-2 | CAN bus low |
| 5 | E-STOP | Signal in | 24V / open | Normally-closed safety loop |

**[Unverified]** Exact voltage tolerances and safety-loop wiring conventions vary by manufacturer and application; the values above are illustrative and must be confirmed against the specific hardware datasheet before use.

### Protocol/Timing Interface Diagram

```mermaid
sequenceDiagram
    participant Sensor
    participant Bus
    participant Controller
    Sensor->>Bus: Publish measurement (period 50ms +/- 5ms)
    Bus->>Controller: Deliver message (max latency 15ms)
    Controller->>Bus: ACK / heartbeat (every 200ms)
    Note over Sensor,Controller: Missed heartbeat x3 triggers fault state
```

### ICD Change Management

Interface changes are categorized by compatibility impact, analogous to Semantic Versioning:

- **Additive (minor)** — new optional field appended; existing consumers unaffected if they ignore unknown fields
- **Breaking (major)** — field removed, type changed, or semantics altered; requires coordinated update on both sides of the interface and, in safety-relevant interfaces, re-verification of dependent safety functions
- **Deprecation** — a field or message marked for future removal, with a defined sunset timeline communicated to all interface consumers

```mermaid
flowchart LR
    A[Proposed Interface Change] --> B{Compatibility Class}
    B -->|Additive| C[Update ICD minor version]
    B -->|Breaking| D[CCB Review Both Sides]
    B -->|Deprecation| E[Publish Sunset Timeline]
    D --> F[Coordinated Release + Re-verification]
    C --> G[Publish Updated ICD]
    E --> G
```

### ICDs and Safety-Relevant Interfaces

For interfaces carrying safety-relevant data (e.g., an emergency-stop signal, a collision-avoidance command), the ICD must additionally specify:

- **Fail-safe behavior** on interface loss (e.g., loss of heartbeat defaults actuator to a safe torque-off state)
- **Integrity mechanisms** — checksums, sequence numbers, or cryptographic authentication guarding against corrupted or spoofed messages
- **Timing budget allocation** — the interface's contribution to the overall safety function's response time, traceable to the hazard analysis's required reaction time

### Common Pitfalls

- **Implicit interfaces**: undocumented assumptions (e.g., a shared coordinate frame convention) that only surface as integration defects, since no ICD element captured them.
- **Version skew**: subsystems built against different ICD versions without a negotiated compatibility mechanism, common when teams iterate independently without ICD baseline discipline.
- **Missing timing specification**: functional correctness specified without worst-case latency or jitter bounds, which is insufficient for real-time control loops where timing violations constitute a safety hazard.
- **Treating the ICD as write-once**: failing to route interface changes through change control, causing the document to drift from the actual implemented behavior — the same configuration-drift risk that applies to any configuration item.

### SVG: ICD as System Boundary Contract (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220">
\<style\>
.box { fill: #eef2f7; stroke: #33475b; stroke-width: 1.5; }
.icd { fill: #fdf3d8; stroke: #8a6d1a; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 11px; fill: #1a1a1a; }
.arrow { stroke: #33475b; stroke-width: 1.2; marker-end: url(#arrow4); }
.title { font-family: monospace; font-size: 13px; fill: #1a1a1a; font-weight: bold; }
\</style\>
<text x="10" y="20" class="title">ICD as System Boundary Contract (svg_diagram)</text>
<rect x="10" y="70" width="180" height="80" class="box" />
<text x="25" y="100" class="lbl">Subsystem A</text>
<text x="25" y="120" class="lbl">(Perception Node)</text>
<rect x="500" y="70" width="180" height="80" class="box" />
<text x="515" y="100" class="lbl">Subsystem B</text>
<text x="515" y="120" class="lbl">(Motion Controller)</text>
<rect x="230" y="60" width="240" height="100" class="icd" />
<text x="245" y="85" class="lbl">Interface Control Document</text>
<text x="245" y="105" class="lbl">- Message schema v2.1</text>
<text x="245" y="122" class="lbl">- Max latency: 15ms</text>
<text x="245" y="139" class="lbl">- Fail-safe: torque-off</text>
<line x1="190" y1="110" x2="225" y2="110" class="arrow" />
<line x1="470" y1="110" x2="495" y2="110" class="arrow" />
</svg>

**Next Steps:**

- API contract testing and interface conformance test suites
- Message schema evolution strategies (Protobuf, ROS 2 IDL versioning)
- Safety-relevant interface integrity mechanisms (CRC, heartbeat monitoring)
- Integration testing strategies against a frozen ICD baseline
- Cross-organizational ICD negotiation and joint change control processes