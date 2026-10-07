## CIP Safety Deep Dive


### Overview

**CIP Safety** is the functional safety extension of the **Common Industrial Protocol (CIP)**, the object-oriented application protocol that ODVA specifies and that runs over EtherNet/IP, DeviceNet, ControlNet, and other CIP networks. It lets safety-related data (emergency stops, light curtains, safety door switches, safety outputs, safe controller-to-controller exchange) travel over the same physical network as standard control data.

CIP Safety is built on the **black channel principle**. The communication path is not assumed to be safe. Safety is achieved by an additional safety layer in the end devices, which detects every communication error the standard requires, such as corruption, loss, repetition, insertion, resequencing, delay, and masquerade. When it detects one, the end device drives the system to its **safe state** (typically de-energized outputs).

The protocol is specified in **ODVA CIP Volume 5 (CIP Safety)**. It is defined as a functional safety communication profile in **IEC 61784-3** (profile family CPF 2, in IEC 61784-3-2). Devices are typically assessed by independent bodies for use up to **SIL 3** (IEC 61508 / IEC 62061) and **PL e** (ISO 13849-1). Exact certified ratings are per-product, so check each device's safety manual.

**Key Points**

- CIP Safety adds a safety layer **inside the end devices**. Switches, cables, routers, and standard nodes do not need to be safety-rated (black channel).
- Safety is separate from **availability**. Network delay or loss makes a safety connection fault and drives the safe state, which can cause nuisance trips but never an unsafe condition. Network quality determines uptime, not integrity.
- Every safety connection is identified end to end by a **Safety Network Number (SNN)** plus the node address, which together form a Unique Network Identifier (UNID).
- Integrity measures include multiple CRCs, time stamps, time coordination (ping) messages, connection identity, and in some formats redundant (complemented) data.
- Configuration integrity is protected by a **Safety Configuration Identifier (SCID)** and by locking configuration after validation.
- The safety layer addresses *random* faults and systematic communication errors. It is **not a security mechanism**. Authentication and encryption are provided by **CIP Security** and IEC 62443 measures.
- Total **system reaction time** is the sum of device, connection, and logic contributions. It is the quantity that feeds safety distance and stopping time calculations.
- Exact packet layouts, CRC polynomials, and attribute encodings are normative details of Volume 5. This reference covers architecture and engineering practice. Confirm bit-level details in the specification.

### Standards and Safety Context

| Standard | Role for CIP Safety |
| --- | --- |
| IEC 61508 | Generic functional safety framework (SIL 1 to 4, PFH limits, lifecycle) |
| IEC 61784-3 / 61784-3-2 | Functional safety communication profiles, including the CIP Safety profile (CPF 2). Defines the error list and residual-error requirements for the safety communication layer |
| IEC 62061 | Machinery functional safety (SIL CL) |
| ISO 13849-1 | Machinery safety (Performance Level, categories) |
| ISO 13855 | Positioning of protective equipment relative to approach speeds (safety distance) |
| IEC 61511 | Process-industry functional safety |
| IEC 62443 | Industrial cybersecurity (complements, not replaced by, functional safety) |
| ODVA CIP Volume 1 / Volume 5 | CIP common specification and CIP Safety specification |
| ODVA CIP Volume 2 | EtherNet/IP adaptation (UDP/TCP encapsulation) |

For high-demand or continuous mode, SIL 3 corresponds to a probability of dangerous failure per hour (PFH) below $10^{-7}$ h⁻¹. A common allocation gives the safety communication layer at most 1% of the limit, so $\lambda_{comm}\le 10^{-9}$ h⁻¹ for SIL 3 [Unverified: confirm the allocation rule in the IEC 61784-3 edition being applied].

### The Black Channel Principle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-labelledby="bc-title">
<title id="bc-title">CIP Safety Black Channel (svg_diagram)</title>
<rect width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">CIP Safety Black Channel (svg_diagram)</text>
<rect x="30" y="50" width="190" height="230" rx="8" fill="#eff6ff" stroke="#1e40af" />
<text x="125" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Safety Producer</text>
<rect x="45" y="85" width="160" height="40" rx="4" fill="#fde68a" stroke="#92400e" />
<text x="125" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Safety application</text>
<rect x="45" y="135" width="160" height="40" rx="4" fill="#fecaca" stroke="#991b1b" stroke-width="2" />
<text x="125" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CIP Safety layer</text>
<rect x="45" y="185" width="160" height="40" rx="4" fill="#e5e7eb" stroke="#374151" />
<text x="125" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CIP / UDP / IP / Ethernet</text>
<text x="125" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Certified safety hardware</text>
<rect x="540" y="50" width="190" height="230" rx="8" fill="#eff6ff" stroke="#1e40af" />
<text x="635" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Safety Consumer</text>
<rect x="555" y="85" width="160" height="40" rx="4" fill="#fde68a" stroke="#92400e" />
<text x="635" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Safety application</text>
<rect x="555" y="135" width="160" height="40" rx="4" fill="#fecaca" stroke="#991b1b" stroke-width="2" />
<text x="635" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CIP Safety layer</text>
<rect x="555" y="185" width="160" height="40" rx="4" fill="#e5e7eb" stroke="#374151" />
<text x="635" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CIP / UDP / IP / Ethernet</text>
<text x="635" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Certified safety hardware</text>
<rect x="250" y="95" width="260" height="130" rx="8" fill="#111111" stroke="#111111" />
<text x="380" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Black Channel</text>
<text x="380" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Cables, switches, routers, standard nodes</text>
<text x="380" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Not safety-rated, errors assumed possible</text>
<text x="380" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Standard and safety traffic coexist</text>
<line x1="205" y1="160" x2="250" y2="160" stroke="#991b1b" stroke-width="3" />
<line x1="510" y1="160" x2="555" y2="160" stroke="#991b1b" stroke-width="3" />
<text x="380" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Integrity is created and verified at the safety layers, end to end</text>
</svg>

#### Communication Errors and Countermeasures

IEC 61784-3 requires the safety communication layer to handle the following errors. The table shows the typical type of countermeasure used by CIP Safety. Exact mechanisms are defined in Volume 5.

| Communication Error | Typical Countermeasure |
| --- | --- |
| Corruption | Multiple CRCs over the safety data and protocol fields, with some formats adding complemented (redundant) data |
| Unintended repetition | Time stamp or sequence information checked by the consumer |
| Incorrect sequence (resequencing) | Time stamp ordering checks |
| Loss | Time-out supervision of the connection, with safe-state reaction |
| Unacceptable delay | Time coordination (ping) messages and a limit on the permitted age of data (Network Time Expectation) |
| Insertion (message from an unintended source) | Connection identity and UNID included in the integrity calculation |
| Masquerade (a standard message posing as a safety message) | Safety-specific CRCs and identity checks that standard nodes would not reproduce |
| Incorrect addressing | Unique identifiers (SNN plus node address) bound to the connection and checked by each end |
| Memory and processing faults in end devices | Redundant, diverse hardware and self-tests inside the certified device |

### Architecture and Safety Objects

CIP Safety transmits safety frames as the payload of ordinary CIP connections. On EtherNet/IP, cyclic (implicit) I/O messaging commonly runs over UDP port 2222, and explicit messaging, including connection establishment, uses TCP or UDP port 44818. Safety data travels in the implicit connection, and the safety layer sits above the standard transport.

```mermaid
flowchart TB
    APP["Safety application: logic, I/O tags, restart handling"]
    OBJ["Safety objects: Safety Supervisor, Safety Validator, safety I/O point objects"]
    CIP["CIP: object model, services, connection management"]
    ENC["Network adaptation: EtherNet/IP, DeviceNet, ControlNet"]
    PHY["Standard transport and media: UDP, IP, Ethernet"]
    APP --> OBJ --> CIP --> ENC --> PHY
```

| Object | Class Code | Function |
| --- | --- | --- |
| Safety Supervisor | 0x39 | Device-level safety state machine, configuration and ownership management, TUNID handling, reset and exception reporting |
| Safety Validator | 0x3A | Per-connection integrity checks: building safety packets (producer), verifying them (consumer), time coordination, connection fault handling |
| Safety I/O point objects (discrete input/output, dual-channel, analog, and others) | Various | Application-facing input and output behavior of a safety device |

[Unverified: class codes shown are from recollection of Volume 5 and should be confirmed against the specification.]

The **Safety Validator** exists in client and server roles (the originator side and the target side of a connection) and in producer and consumer forms. A multicast safety producer can serve multiple consumers (limited by a configured maximum consumer number).

### Identification: SNN, UNID, and SCID

#### Safety Network Number (SNN)

A **Safety Network Number** is a 6-byte identifier assigned to a safety subnet. It makes a safety connection distinguishable from a similar one on another subnet, even if node addresses repeat. Two common assignment methods:

- **Time-based:** generated by the engineering tool from the date and time of generation, which gives practically unique values.
- **Manual:** entered by the engineer, which gives readable values but requires administrative control to guarantee uniqueness.

#### Unique Node Identifier (UNID)

The **UNID** combines the SNN and the node address (for EtherNet/IP, the IP address). It identifies a device on a safety network:

$$\text{UNID}=\text{SNN}\,\|\,\text{NodeAddress}$$

A device stores its **TUNID** (target UNID, as assigned). An originator holds an **OUNID**. A connection is bound to the UNIDs of both ends, and the safety layer includes them in the integrity checks. A packet from the wrong device, or a device whose address has changed, fails verification.

#### Safety Configuration Identifier (SCID)

The **SCID** is the combination of a **Safety Configuration CRC (SCCRC)** over the safety configuration data and a **Safety Configuration Time Stamp (SCTS)**. The originator presents the SCID when opening a connection, and the target compares it with its own stored value. A mismatch refuses the connection. This ensures the device runs the configuration that was validated, and an engineer can later prove which configuration is installed.

### Connection Establishment and Lifecycle

CIP Safety uses CIP connection management, with safety-specific Forward_Open variants. [Unverified: variant names and numbering (for example null, Type 1, Type 2a/2b) differ across descriptions, so use Volume 5 for exact semantics.]

```mermaid
sequenceDiagram
    participant ENG as Engineering Tool
    participant C as Safety Controller (originator, Safety Validator Client)
    participant D as Safety Input Device (target, Safety Validator Server)
    ENG->>D: Assign SNN and node address, device enters Waiting for TUNID
    ENG->>D: Operator confirms physical identity of device
    D-->>ENG: TUNID accepted
    ENG->>D: Download safety configuration
    D-->>ENG: SCID computed from configuration CRC and time stamp
    ENG->>D: Validate and lock configuration
    C->>D: Safety Forward_Open with connection parameters and expected SCID
    D->>D: Compare SCID, UNIDs, parameters
    D-->>C: Forward_Open response (connection established)
    loop Every expected packet interval
        D->>C: Safety data packet with time stamp and CRCs
        C->>D: Time coordination (ping) message
    end
    Note over C,D: Missed, late, or invalid packets: both ends move to the safe state
```

#### Safety Supervisor States (Simplified)

The Safety Supervisor Object tracks the device's safety state. The state names below follow the specification's commonly cited set. Transition conditions are simplified.

```mermaid
stateDiagram-v2
    state "Self-Testing" as ST
    state "Self-Test Exception" as STE
    state "Idle" as IDLE
    state "Waiting for TUNID" as WT
    state "Configuring" as CFG
    state "Executing" as EXE
    state "Abort" as ABT
    state "Critical Fault" as CF
    [*] --> ST: power-up
    ST --> IDLE: tests passed
    ST --> STE: recoverable test fault
    ST --> CF: unrecoverable fault
    IDLE --> WT: no valid TUNID
    WT --> CFG: TUNID set and confirmed
    IDLE --> CFG: configuration session
    CFG --> EXE: configuration valid and connections open
    EXE --> ABT: connection or device fault
    ABT --> IDLE: fault reset
    STE --> IDLE: recovery
```

Two practical consequences follow. First, a device in `Waiting for TUNID` has no usable identity, so a brand-new or reset device cannot silently join a running system. Second, a node address change returns the device to an unconfigured identity condition, so an accidental IP change is not a safety hazard.

### Safety Packet and Integrity Mechanisms

#### Packet Content (Conceptual)

A safety frame carries the following information inside a standard CIP implicit data packet. Field widths and ordering depend on the format.

| Element | Purpose |
| --- | --- |
| Safety data | Application data, from a few bytes (short format, 1 to 2 bytes) up to 250 bytes (long format) |
| Mode and status information | Run/idle indication, ping counters, and similar protocol state |
| Complemented (redundant) data | Present in some formats to expose single-channel corruption |
| CRCs | Several CRCs with different widths and polynomials, chosen per format, covering data, mode bits, and time stamp |
| Time stamp | Producer's time reference, used by the consumer for age and sequence checks |

The specification defines data formats (short and long, and base and extended variants) that differ in size limits and in how identifiers and time stamps enter the CRC calculation [Unverified: confirm the exact differences in Volume 5]. A key idea is that **identity (UNID) and connection parameters are part of the CRC input but are not necessarily transmitted in the frame**, so a frame produced for a different connection fails verification even if its data is intact.

#### Time Coordination and Ping

Because a standard network gives no timing guarantees, the consumer and producer coordinate time:

1. The producer stamps each packet with its own time reference [Unverified: commonly described as a 16-bit counter with 128 µs resolution].
2. The consumer sends **time coordination (ping) messages** back at a configured interval. The producer's response lets the consumer measure the round trip and verify that the data age is within expectation.
3. The consumer rejects data whose age exceeds the **Network Time Expectation (NTE)** and raises a connection fault if valid data stops arriving within the time-out.

#### Connection Parameters

Parameter names below follow the Safety Validator Object attribute naming as best recalled. Engineering tools may present them with different labels, for example as reaction time limits.

| Parameter | Role |
| --- | --- |
| Expected Packet Interval (EPI), also called RPI | Nominal producer update interval |
| Timeout Multiplier | Number of intervals without valid data before the connection times out |
| Network Time Expectation Multiplier | Sets the maximum permitted age of data (NTE) relative to the EPI |
| Ping Interval EPI Multiplier | Interval of time coordination messages relative to the EPI |
| Time Coord Msg Min Multiplier | Minimum spacing of time coordination messages |
| Max Consumer Number | Number of consumers allowed on a multicast connection |
| Max Fault Number | Number of consecutive or accumulated faults tolerated before the connection is closed |

Larger multipliers make the connection more tolerant of network jitter and loss, which improves availability, but they lengthen the reaction time. Engineering tools usually express the combined result as a **connection reaction time limit**, the worst-case delay the connection can add before it faults to a safe state.

### Timing and Reaction Time

#### System Reaction Time

For a safety function with an input device, input connection, safety logic, output connection, and output device, the worst-case system reaction time is modeled as

$$T_{SRT}=T_{sensor}+T_{in}+T_{CRTL,in}+T_{logic}+T_{CRTL,out}+T_{out}+T_{actuator}$$

where $T_{CRTL}$ is the configured connection reaction time limit and $T_{logic}$ is commonly taken as up to $2\,T_{task}$ for a cyclic safety task (an input can arrive just after the task samples, then wait for the next execution). Some vendors compute task contributions differently, so follow the vendor's safety manual [Inference].

The total stopping time that determines safety distance adds the machine's own stopping time:

$$T=T_{SRT}+T_{stop}$$

For an electro-sensitive protective device (light curtain) with resolution $d\le 40$ mm, ISO 13855 gives the minimum distance

$$S=K\cdot T+C,\qquad C=8\,(d-14)$$

with $K=2000$ mm/s, or $K=1600$ mm/s when $S>500$ mm (and $S$ not below 500 mm in that case). Always verify against the current edition of the standard.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img" aria-labelledby="rt-title">
<title id="rt-title">Safety Reaction Time Chain (svg_diagram)</title>
<rect width="760" height="250" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Safety Reaction Time Chain (svg_diagram)</text>
<rect x="16" y="60" width="92" height="64" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="62" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sensor</text>
<text x="62" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">15 ms</text>
<rect x="122" y="60" width="92" height="64" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="168" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Input module</text>
<text x="168" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">6 ms</text>
<rect x="228" y="60" width="92" height="64" rx="5" fill="#fde68a" stroke="#92400e" />
<text x="274" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Input conn.</text>
<text x="274" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">reaction limit</text>
<text x="274" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">30 ms</text>
<rect x="334" y="60" width="92" height="64" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="380" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Safety logic</text>
<text x="380" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">2 x task</text>
<text x="380" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">40 ms</text>
<rect x="440" y="60" width="92" height="64" rx="5" fill="#fde68a" stroke="#92400e" />
<text x="486" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Output conn.</text>
<text x="486" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">reaction limit</text>
<text x="486" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">30 ms</text>
<rect x="546" y="60" width="92" height="64" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="592" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Output module</text>
<text x="592" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">4 ms</text>
<rect x="652" y="60" width="92" height="64" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="698" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Actuator</text>
<text x="698" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">20 ms</text>
<line x1="16" y1="150" x2="744" y2="150" stroke="#111111" stroke-width="2" />
<line x1="16" y1="142" x2="16" y2="158" stroke="#111111" stroke-width="2" />
<line x1="744" y1="142" x2="744" y2="158" stroke="#111111" stroke-width="2" />
<text x="380" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Illustrative worst-case system reaction time: 145 ms</text>
<text x="380" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Values are assumptions for illustration; use vendor safety manuals for real devices</text>
<text x="380" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Connection reaction limits are the largest configurable contributors</text>
</svg>

**Example**

A light curtain with 30 mm resolution guards a press whose machine stopping time is 100 ms. Two network configurations are compared. The numbers are illustrative.

```python
def safety_distance(srt_ms, stop_ms, d_mm):
    T = (srt_ms + stop_ms) / 1000.0
    C = 8 * (d_mm - 14)                 # light curtain, d <= 40 mm
    s = 2000 * T + C
    if s > 500:
        s = max(1600 * T + C, 500)
    return T, s

scenarios = {
    "A: EPI 10 ms, CRTL 30 ms, task 20 ms": dict(
        sensor=15, in_mod=6, crtl_in=30, logic=2 * 20, crtl_out=30, out_mod=4, actuator=20),
    "B: EPI 5 ms, CRTL 15 ms, task 10 ms": dict(
        sensor=15, in_mod=6, crtl_in=15, logic=2 * 10, crtl_out=15, out_mod=4, actuator=20),
}

for name, parts in scenarios.items():
    total = sum(parts.values())
    T, s = safety_distance(total, 100, 30)
    print(f"{name}: SRT = {total} ms, T = {T * 1000:.0f} ms, S = {s:.0f} mm")
```

**Output**

```text
A: EPI 10 ms, CRTL 30 ms, task 20 ms: SRT = 145 ms, T = 245 ms, S = 520 mm
B: EPI 5 ms, CRTL 15 ms, task 10 ms: SRT = 95 ms, T = 195 ms, S = 500 mm
```

Faster intervals and shorter reaction limits shorten the required distance. The 500 mm floor in the second case shows that the benefit stops at the standard's minimum. The cost of the faster setup is lower tolerance to network jitter, which makes nuisance trips more likely.

### Residual Error Budget

The safety communication layer must make the probability of an undetected dangerous communication error very small. If a connection exchanges $N_{msg}$ messages per hour, the residual error rate can be modeled as

$$\lambda_{RER}=N_{msg}\cdot P_{corr}\cdot P_{ud}$$

where $P_{corr}$ is the probability that a message is corrupted and $P_{ud}$ is the probability that a corrupted message passes all checks. A conservative budgeting view sets $P_{corr}=1$ and treats detection as random with $P_{ud}\approx 2^{-b}$ for $b$ effective independent check bits. For a total allocation of $10^{-9}$ h⁻¹:

$$b\ge-\log_2\!\left(\frac{10^{-9}}{N_{msg}}\right)$$

```python
import math

PFH_SIL3_MAX = 1e-7
BUDGET = 0.01 * PFH_SIL3_MAX        # 1 % allocated to the communication layer

cases = [
    ("1 connection, EPI 10 ms", 1, 10),
    ("1 connection, EPI 2 ms", 1, 2),
    ("100 connections, EPI 10 ms", 100, 10),
]
for name, n_conn, epi_ms in cases:
    msgs_h = n_conn * 3_600_000 / epi_ms
    per_msg = BUDGET / msgs_h
    bits = -math.log2(per_msg)
    print(f"{name}: {msgs_h:,.0f} msgs/h, per-message budget {per_msg:.2e}, "
          f"~{bits:.1f} effective check bits")
```

**Output**

```text
1 connection, EPI 10 ms: 360,000 msgs/h, per-message budget 2.78e-15, ~48.4 effective check bits
1 connection, EPI 2 ms: 1,800,000 msgs/h, per-message budget 5.56e-16, ~50.7 effective check bits
100 connections, EPI 10 ms: 36,000,000 msgs/h, per-message budget 2.78e-17, ~55.0 effective check bits
```

[Inference] This is a deliberately pessimistic model. Real analyses use error-pattern weight distributions of the actual CRC polynomials and the standard's reference channel assumptions. The result still explains why CIP Safety does not rely on a single 32-bit check, why several CRCs and identity-bound calculations are combined, and why larger systems and faster update intervals demand stronger integrity per message.

### Commissioning Workflow

1. **Plan the safety network.** Define safety subnets and the SNN scheme (time-based or manual), and maintain a register of safety devices and their addresses.
2. **Assign node addresses** and verify uniqueness. Address changes invalidate the device identity.
3. **Set the SNN and TUNID.** The engineering tool writes the SNN to each device. The device enters `Waiting for TUNID` until an operator confirms the physical device (for example by matching a displayed identifier or by blinking an indicator).
4. **Configure** each device (input types, discrimination times, test pulse settings, output behavior, fault reaction).
5. **Configure connections** (EPI, multipliers, reaction limits) in the originating safety controller.
6. **Download, validate, and lock.** The tool computes the SCID, and the engineer verifies and documents it. For safety controllers, a **safety application signature** is typically generated over the safety program and locks it against change. Naming and behavior are vendor-specific.
7. **Functional verification.** Exercise every safety function, check the connection status tags, confirm safe-state behavior, and measure reaction time against the budget.
8. **Document** the SNNs, SCIDs, signatures, parameters, and the results of validation tests.

#### Device Replacement

A replacement device ships in an out-of-box state with no valid identity. Typical sequence:

- Install the device and set its node address (and SNN, if the system's replacement policy requires that).
- The controller may download the configuration automatically, depending on its configuration-ownership policy. The policy can be set to do so only when the device is unconfigured, or always.
- The engineer **verifies** the new device (identity, configuration, and function) and documents a re-validation test. Automatic download does not remove the need for a check.

Define the replacement policy before commissioning, because automatic download and a locked configuration both affect how quickly a failed device can be swapped and how well the replacement is controlled.

### Safety Application Design

The safety application runs in a safety controller. Typical practice:

- Use certified safety instructions or function blocks (emergency stop, two-hand control, door monitoring, enable devices), and keep standard logic out of the safety task.
- **Gate logic on connection health.** Each safety input and output connection exposes status. A faulted connection reads as the safe value (typically 0), and the program should still treat it as a fault that requires an explicit reset.
- **Require a manual, monitored reset** after a safety demand or connection fault, according to the machine's risk assessment.
- Keep safety data exchange between controllers (produced and consumed safety tags) minimal and documented.

The pseudo-code below is illustrative. Safety instruction names and semantics vary by vendor.

```text
(* Illustrative pseudo-structured-text for an e-stop and gate interlock *)
EStopOK := EStopInput.Channel1 AND EStopInput.Channel2 AND EStopInput.ConnectionOK;
GateOK  := GateInput.Channel1  AND GateInput.Channel2  AND GateInput.ConnectionOK;
PermitRun := EStopOK AND GateOK;

(* Monitored manual reset: the reset input must be released, then pressed *)
IF PermitRun AND ResetPressedEdge THEN
    SafetyLatched := TRUE;
END_IF;
IF NOT PermitRun THEN
    SafetyLatched := FALSE;
END_IF;

ContactorOutput := SafetyLatched AND OutputConnectionOK;
```

### Network Design for EtherNet/IP

CIP Safety does not require a special network, but the network's quality decides how often safety connections fault.

| Topic | Practice |
| --- | --- |
| QoS | Mark safety implicit traffic like other scheduled I/O (CIP QoS defaults to DSCP 47 for scheduled I/O, but verify the device defaults) and give it a high-priority queue |
| Multicast | Use IGMP snooping with a querier, or unicast connections. Do not apply aggressive multicast storm control to VLANs that carry multicast I/O |
| Redundancy | Ring recovery longer than the connection time-out causes connection faults. Choose DLR, MRP, or PRP according to the reaction limits, and test recovery with fault injection |
| Bandwidth and latency | Safety packets are small, but cycle times are short. Keep hop counts low and avoid sharing links with bulk traffic |
| Segmentation | Isolate cells with VLANs and routing, and use routing and firewalls to control which devices can reach safety devices |
| Time-out margin | Set the time-out multiplier to tolerate expected jitter, and weigh this against the reaction time budget |
| Monitoring | Log connection faults and count them. A rising count is an early warning of network trouble |

CIP Safety connections can cross routers and bridges between CIP networks (for example from DeviceNet to EtherNet/IP) because the integrity checks are end to end. Each hop adds delay that must be included in the connection reaction time [Inference: confirm supported routing topologies and limits with the vendor].

### Safety Versus Security

CIP Safety protects against **unintentional** errors. It does not authenticate users or encrypt traffic, and its CRCs are not cryptographic. An attacker with network access and knowledge of the protocol may be able to craft valid frames or disrupt connections, so security must be handled separately [Inference].

- **CIP Security** adds device authentication, integrity, and optionally confidentiality to CIP using TLS and DTLS with X.509 certificates, and it can protect the standard portion of the traffic.
- **IEC 62443 zones and conduits** place safety systems in a dedicated zone with a restricted conduit to the basic control zone.
- Segment safety devices, restrict engineering access, and protect the configuration and signature of safety controllers.

A secure design assumes an attacker may disturb the black channel, which is why the safety layer must still drive the system to a safe state whenever the channel misbehaves.

### Toy Model of a Safety Consumer

The following script is **not** the CIP Safety format. It uses a generic 32-bit CRC and a simple time stamp to illustrate how a consumer rejects corrupted, stale, replayed, misdirected, and misordered frames by combining identity-bound CRCs with time checks.

```python
import struct, zlib

UNID_A = bytes.fromhex("001122334455") + bytes([10, 0, 0, 5])
UNID_B = bytes.fromhex("001122334455") + bytes([10, 0, 0, 6])
MAX_AGE = 3                              # permitted data age, in ticks

def build(ts, data, unid):
    body = struct.pack(">H", ts) + data
    return body + struct.pack(">I", zlib.crc32(unid + body))   # identity in CRC input only

class Consumer:
    def __init__(self, unid):
        self.unid, self.last = unid, None

    def accept(self, frame, now):
        body, rx_crc = frame[:-4], struct.unpack(">I", frame[-4:])[0]
        if zlib.crc32(self.unid + body) != rx_crc:
            return "REJECT crc/identity"
        ts = struct.unpack(">H", body[:2])[0]
        age = (now - ts) & 0xFFFF
        if age > MAX_AGE:
            return f"REJECT stale (age={age} ticks)"
        if self.last is not None:
            step = (ts - self.last) & 0xFFFF
            if step == 0:
                return "REJECT repeated"
            if step > 0x8000:
                return "REJECT out of order"
        self.last = ts
        return "ACCEPT"

c = Consumer(UNID_A)
good = build(100, b"\x01\x01", UNID_A)
bad = bytearray(build(102, b"\x01\x01", UNID_A))
bad[2] ^= 0x01                           # flip one data bit

tests = [
    ("valid frame",        good,                                 101),
    ("replayed frame",     good,                                 102),
    ("delayed frame",      build(101, b"\x01\x01", UNID_A),      110),
    ("corrupted data",     bytes(bad),                           103),
    ("wrong source",       build(102, b"\x01\x01", UNID_B),      103),
    ("out-of-order frame", build(99,  b"\x01\x01", UNID_A),      102),
    ("next valid frame",   build(102, b"\x01\x01", UNID_A),      103),
]
for name, frame, now in tests:
    print(f"{name:<20} -> {c.accept(frame, now)}")
```

**Output**

```text
valid frame          -> ACCEPT
replayed frame       -> REJECT repeated
delayed frame        -> REJECT stale (age=9 ticks)
corrupted data       -> REJECT crc/identity
wrong source         -> REJECT crc/identity
out-of-order frame   -> REJECT out of order
next valid frame     -> ACCEPT
```

In a real device, rejecting frames repeatedly leads to the connection timing out and to the safe state. The script shows only the detection logic. The certified implementation also relies on redundant hardware, self-tests, and diagnostic coverage.

### Comparison with Other Safety Protocols

| Protocol | Base Network | Approach | Notes |
| --- | --- | --- | --- |
| CIP Safety | EtherNet/IP, DeviceNet, ControlNet | Black channel, time coordination, identity-bound CRCs | Network-independent within CIP, supports routing across CIP networks |
| PROFIsafe | PROFINET, PROFIBUS | Black channel, consecutive number, watchdog, CRC | Safety layer on PROFIBUS and PROFINET I/O |
| Fail Safe over EtherCAT (FSoE) | EtherCAT | Black channel, safety container with CRC and watchdog | Tied to EtherCAT mechanisms |
| openSAFETY | Several Ethernet-based networks | Black channel, network-independent | Open specification maintained by an industry group |
| CC-Link IE Safety | CC-Link IE | Black channel on CC-Link IE | Supported by the CC-Link partner community |

All use the black channel idea. The differences are in the identifiers, the time-supervision method, the data formats, and the engineering workflow.

### Diagnostics and Troubleshooting

| Symptom | Likely Cause | What to Check |
| --- | --- | --- |
| Connection faults at random intervals | Network jitter or loss exceeding the time-out | Switch counters, QoS configuration, ring events, multipliers, reaction limit |
| Connection will not open | SCID mismatch, SNN mismatch, or device not confirmed | Configuration signature, SNN assignment, TUNID confirmation, ownership |
| Device returns to unconfigured state | Node address changed or a reset was applied | Address records, DHCP behavior, reset events |
| Faults after switching a ring path | Recovery time longer than the connection time-out | Redundancy protocol timers, fault-injection test results |
| Replacement device not accepted | Out-of-box state, ownership policy, locked configuration | Replacement policy and identity confirmation procedure |
| Multicast connection failures | Querier missing, snooping aged out | IGMP querier presence and election |
| Output stays in safe state after fault clears | Missing or invalid reset | Reset logic, latch states, input discrepancy faults |
| Unexpected nuisance trips after expansion | Added traffic or hops increased latency | Latency measurements, bandwidth, shared uplinks |

Useful tools include connection-status diagnostics in the safety controller, device diagnostic pages, switch counters, and packet captures with CIP-aware dissectors. A capture shows timing and loss, but safety content cannot be validated by reading frames alone.

### Validation, Operation, and Lifecycle

- **Validation:** test every safety function end to end, including fault injection (cable pull, switch power-off, device removal) to confirm the safe-state reaction and reset behavior.
- **Change management:** a change to configuration, firmware, or safety logic invalidates the previous validation and signature, so re-validate under a documented procedure.
- **Proof testing:** perform periodic proof tests at the intervals required by each device's safety manual and by the application's PFH or PFD calculation.
- **Device lifecycle:** observe each product's declared mission time, and replace or re-certify devices when it expires.
- **Records:** keep as-built network diagrams, SNN and address registers, SCIDs, signatures, and test results.
- **Monitoring:** trend connection faults, device diagnostics, and network health over time.

### Common Pitfalls

- Treating the network as safe, or relying on switch features for integrity, instead of relying on the safety layer.
- Setting very long time-outs to hide network problems, which increases reaction time and safety distance.
- Setting very tight time-outs without measuring jitter, which causes nuisance trips.
- Reusing SNNs across independent safety subnets, or assigning them without a register.
- Changing node addresses without re-validating the connections that depend on them.
- Counting only the connection reaction limit and forgetting sensor, module, task, and actuator contributions.
- Letting automatic configuration download substitute for verification of a replacement device.
- Ring or spanning-tree recovery that is slower than the connection time-out.
- Mixing high-volume standard traffic into links without QoS.
- Assuming CIP Safety provides cybersecurity.
- Leaving safety controller configuration unlocked or engineering access unrestricted.

### Emerging Directions

- **CIP Security integration:** combining device authentication and encryption with safety connections, so secure and safe exchange share one architecture.
- **Time-Sensitive Networking (TSN):** ODVA and others are working on TSN integration for EtherNet/IP. Scheduled traffic could reduce jitter on the black channel, though the safety layer remains necessary [Unverified: current status of the ODVA TSN specification should be checked].
- **Safe motion and drive-based safety:** safe torque off, safely-limited speed, and safe position functions delivered over CIP Safety, which move more safety logic into drives.
- **Wireless and mobile safety:** safety devices on wireless links depend on the same black channel, with timing margins that suit the radio link's tail latency.
- **Virtualized and edge control:** safety logic remains in certified hardware, and standard control may move to virtualized platforms on the same network.

### Standards and References

- ODVA, *The CIP Networks Library, Volume 1: Common Industrial Protocol (CIP)* and *Volume 5: CIP Safety*
- ODVA, *Volume 2: EtherNet/IP Adaptation of CIP*
- IEC 61784-3 and IEC 61784-3-2 (functional safety fieldbuses, CIP Safety profile)
- IEC 61508 (functional safety of electrical, electronic, and programmable electronic systems)
- IEC 62061 and ISO 13849-1 (machinery safety)
- ISO 13855 (positioning of safeguards with respect to approach speeds)
- IEC 61511 (process-industry functional safety)
- IEC 62443 (industrial cybersecurity)
- ODVA, *CIP Security* specification and adoption guides
- Safety manuals and application guides from the vendors of the safety controllers and I/O in use

**Conclusion**

CIP Safety shows how a standard industrial network can carry safety-critical data. Integrity is created and verified in the end devices, using identity-bound CRCs, time stamps, time coordination, and a configuration identifier, and the network is treated as an untrusted black channel. Engineers have three practical tasks. They must build a clear identity scheme (SNNs, addresses, TUNID confirmation), budget the system reaction time from device, connection, and logic contributions, and engineer the network so connection faults stay rare and every fault still ends in a safe state. Functional safety and cybersecurity address different threats, so a complete design combines certified safety devices, a validated reaction time, and an IEC 62443 security architecture around them.

**Related Topics**

- Black channel principle and IEC 61784-3 safety communication profiles
- Safety Integrity Level, Performance Level, PFH, and PFD calculations
- Safety Validator and Safety Supervisor Object details in CIP Volume 5
- Safety controller design, safety task configuration, and safety signatures
- Safety distance and stopping time calculations (ISO 13855)
- EtherNet/IP design for safety traffic: QoS, IGMP, redundancy
- PROFIsafe, Fail Safe over EtherCAT, and openSAFETY compared
- CIP Security: certificates, TLS/DTLS, and device authentication
- IEC 62443 zone and conduit design for safety systems
- Safe motion and drive-based safety functions
- Validation, proof testing, and change management for safety systems
- Time-Sensitive Networking for deterministic EtherNet/IP