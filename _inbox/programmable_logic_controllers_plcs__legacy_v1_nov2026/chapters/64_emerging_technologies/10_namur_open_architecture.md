## NAMUR Open Architecture


### Prerequisites

NOA builds on several concepts, so each is listed here with a short refresher and the reason it comes first.

| Prerequisite | Refresher | Why it is needed first |
| --- | --- | --- |
| Automation pyramid | A layered model of plant IT/OT: field devices, control (PLC/DCS), supervision (SCADA/HMI), plant management, enterprise. Data normally moves up layer by layer. | NOA exists because this layered flow hides much field-device data. |
| 4–20 mA and HART | A 4–20 mA loop carries one analog process value. HART (Highway Addressable Remote Transducer) superimposes a 1200 bit/s digital signal on the loop for diagnostics and configuration. | Much of NOA's brownfield value comes from reading the HART data that the control system ignores. |
| NAMUR NE 107 | A NAMUR recommendation that standardizes device self-diagnosis into four status signals: Failure, Function Check, Out of Specification, Maintenance Required. | Device-health data is a main payload of NOA. |
| OPC UA | A platform-independent, secure client/server and publish/subscribe protocol with a browsable information model (IEC 62541). | NOA uses OPC UA as its main data-exchange technology. |
| IEC 62443 zones and conduits | A security model that groups assets into zones with controlled communication paths (conduits) between them. | NOA's security approach is built on zones and conduits. |
| Brownfield vs. greenfield | Brownfield is an existing, running plant. Greenfield is a new build. | NOA is designed so that brownfield plants can be extended without touching the control system. |

**Checkpoint 1** (answer before continuing):

1. Which signal carries the process value in a HART loop, and which carries diagnostics?
2. Why would a PLC read only the 4–20 mA value and ignore the HART data?

*Answers:* (1) The analog 4–20 mA current carries the process value, and the superimposed digital HART signal carries diagnostics. (2) The control system's I/O card is typically a plain analog input, and the control strategy needs only the process value. The extra data was never engineered into the control architecture.

### A Concrete Scenario First

Consider a 20-year-old chemical plant with a DCS or PLC-based control system. A pressure transmitter, `PT-101`, is wired on a 4–20 mA loop to an analog input card.

- The transmitter continuously computes internal diagnostics, such as a plugged impulse line warning, sensor drift and an NE 107 status.
- The control system reads only the current value, so the diagnostics are never used.
- The maintenance team wants predictive-maintenance analytics on that data.
- Two obvious options are both poor. Modifying the control system for a diagnostics use case risks the availability of the running plant. Connecting an analytics system directly to the controller creates a cybersecurity and stability risk.

NOA's answer is a **second, parallel data path** that leaves the control path untouched. The diagnostics travel to a separate Monitoring and Optimization environment through a one-way, secured interface.

### Core Concept

**NAMUR Open Architecture (NOA)** is an architecture concept from NAMUR, the user association of automation technology in process industries. NOA was introduced in 2016 according to a vendor article and is described in recommendation NE 175. NAMUR introduced the concept in 2016 to combine the availability and security of the automation pyramid with the benefits of digital transformation. NE 175 extends the automation architecture without altering the existing control system. [yokogawa](https://www.yokogawa.com/eu/blog/chemical-pharma/en/verification-of-request/)[beckhoff](https://www.beckhoff.com/th-th/industries/process-industry/namur-open-architecture-noa/)

**Key Points**

- NOA is an **additive** architecture. It adds a data path and does not replace or modify the existing control system.
- NOA is **not a single protocol or product**. It is a concept plus a family of recommendations (NE 175 to NE 179) covering the concept, information model, security, write-back verification and aggregation.
- The control system keeps its deterministic job. The new domain handles analytics, monitoring and optimization.
- NOA applies to both brownfield and greenfield plants.

#### Design Principles

1. **Independence of the core.** The Core Process Control domain is responsible for reliable and deterministic operation, and it must be able to run the plant even if all communication with the Monitoring and Optimization domain is disabled. [uspto](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12695736)
2. **No influence on the core for data collection.** The interface from the core to the outside is meant to be diode-like, so the M+O domain has no influence on the CPC domain for data collection. [uspto](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12695736)
3. **Controlled return path.** Any request from M+O toward the core passes through a verification function (Verification of Request).
4. **Open M+O domain.** M+O sensors are generally not needed for core process control, so they can follow less stringent requirements, and the M+O domain stays open to innovative solutions. [uspto](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12695736)

### Architecture

#### The Domains

| Domain | Responsibility | Typical contents |
| --- | --- | --- |
| **Core Process Control (CPC)** | Real-time reading of field signals, control of actuators, safety-relevant and deterministic operation | PLC, DCS, I/O, safety systems, field devices |
| **Plant-specific M+O** | Monitoring and optimization functions tied directly to the plant | Analytics, advanced process control, resource dispatching, asset-health dashboards |
| **Central M+O** | Cross-plant or enterprise-level monitoring and services | Cloud analytics, fleet-wide benchmarking, remote services |

Typical M+O tasks include resource dispatching, advanced process control, collecting additional data through extra sensors, and providing services such as advanced analytics. [uspto](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12695736)

#### Data Flows

1. **CPC to M+O (read-only).** This flow follows OPC UA, as specified in IEC 62541. [uspto](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12695736)
2. **Field device to M+O via a second channel.** Device data that the control system does not use, such as HART variables and diagnostics, is read out in parallel. Field devices can be associated with an interpreter that provides a NOA information model or an Industrie 4.0 model ("4.0 Out"). [uspto](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12695736)
3. **M+O to CPC (verified requests only).** Recommendations or change requests return to the core through the Verification of Request function.

![NOA domains](#)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 540" width="760" height="540" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="540" fill="#FFFFFF" />
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">NOA Domains and Data Flows (svg_diagram)</text>
<rect x="40" y="50" width="680" height="70" rx="8" fill="#E8F0FE" stroke="#3B6BC4" stroke-width="2" />
<text x="380" y="80" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Central M+O</text>
<text x="380" y="102" text-anchor="middle" font-size="12" fill="#1a1a1a">Enterprise / cloud analytics, remote services</text>
<rect x="40" y="170" width="680" height="90" rx="8" fill="#E6F4EA" stroke="#2E7D4F" stroke-width="2" />
<text x="380" y="198" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Plant-specific M+O</text>
<text x="380" y="222" text-anchor="middle" font-size="12" fill="#1a1a1a">Aggregating Server (NE 179) · analytics · advanced process control · apps</text>
<line x1="380" y1="170" x2="380" y2="122" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrowSolid)" marker-start="url(#arrowSolid)" />
<text x="392" y="150" font-size="11" fill="#1a1a1a">aggregated / filtered data</text>
<rect x="40" y="330" width="680" height="170" rx="8" fill="#FFF4E0" stroke="#C77700" stroke-width="2" />
<text x="380" y="352" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Core Process Control (CPC)</text>
<rect x="70" y="385" width="320" height="70" rx="6" fill="#FFFFFF" stroke="#C77700" stroke-width="1.5" />
<text x="230" y="415" text-anchor="middle" font-size="13" fill="#1a1a1a">PLC / DCS</text>
<text x="230" y="435" text-anchor="middle" font-size="11" fill="#1a1a1a">controllers, I/O, control logic</text>
<rect x="500" y="385" width="190" height="70" rx="6" fill="#FFFFFF" stroke="#C77700" stroke-width="1.5" />
<text x="595" y="415" text-anchor="middle" font-size="13" fill="#1a1a1a">Field devices</text>
<text x="595" y="435" text-anchor="middle" font-size="11" fill="#1a1a1a">sensors, actuators</text>
<line x1="390" y1="420" x2="500" y2="420" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrowSolid)" marker-start="url(#arrowSolid)" />
<text x="445" y="412" text-anchor="middle" font-size="11" fill="#1a1a1a">control I/O</text>
<line x1="165" y1="385" x2="165" y2="262" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrowSolid)" />
<rect x="75" y="285" width="180" height="32" rx="5" fill="#FFFFFF" stroke="#1a1a1a" stroke-width="1.5" />
<text x="165" y="305" text-anchor="middle" font-size="12" fill="#1a1a1a">NOA Security Gateway (NE 177)</text>
<text x="85" y="275" font-size="11" fill="#1a1a1a">OPC UA, one-way</text>
<line x1="365" y1="262" x2="365" y2="385" stroke="#1a1a1a" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowSolid)" />
<rect x="285" y="285" width="160" height="32" rx="5" fill="#FFFFFF" stroke="#1a1a1a" stroke-width="1.5" />
<text x="365" y="305" text-anchor="middle" font-size="12" fill="#1a1a1a">Verification of Request (NE 178)</text>
<text x="455" y="335" font-size="11" fill="#1a1a1a">verified requests</text>
<line x1="595" y1="385" x2="595" y2="262" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrowSolid)" />
<text x="605" y="300" font-size="11" fill="#1a1a1a">second channel</text>
<text x="605" y="314" font-size="11" fill="#1a1a1a">(read-only, NE 176 model)</text>

<text x="40" y="522" font-size="11" fill="`#1a1a1a`">Solid arrow = data leaving the core (read-only). Dashed arrow = request entering the core (verified).</text>

</svg>

```mermaid
flowchart LR
    FD[Field device] -->|4-20 mA and HART primary| IO[PLC / DCS I/O]
    FD -->|HART second channel| EDGE[NOA edge device or gateway]
    IO --> CPC[PLC / DCS control logic]
    CPC -->|OPC UA read-only| GW[NOA Security Gateway]
    EDGE -->|OPC UA with NOA information model| AGG[NOA Aggregating Server]
    GW --> AGG
    AGG --> MO[Plant-specific M+O applications]
    MO -->|Request| VOR[NOA Verification of Request]
    VOR -->|Verified and mapped request| CPC
```

### The NAMUR Recommendation Family

| Document | Title | Purpose |
| --- | --- | --- |
| **NE 175** | NOA Concept | Defines the domains (CPC, M+O) and the overall principles |
| **NE 176** | NOA Information Model | Standardizes how device and plant data is described and exposed |
| **NE 177** | NOA Security Zones and NOA Security Gateway | Defines security zones and the gateway between them |
| **NE 178** | NOA Verification of Request | Defines how requests from M+O reach the control system safely |
| **NE 179** | NOA Aggregating Server | Defines a component that consolidates data from multiple sources |

NE 175, NE 176 and NE 177 are the core published modules, with NE 178 and NE 179 following. NE 178 covers the administration and operation of Verification of Request systems. **Naming note:** some secondary sources describe the one-way function as the "NOA Diode" and attribute it to NE 177. The title of NE 177 as listed by a publisher's table of contents and a vendor article is "NOA Security Zones and NOA Security Gateway". The NE 177 title refers to security zones and the security gateway. The diode behavior is best understood as a property of that gateway. Confirm exact wording against the current NAMUR documents. [Breaking with tradition: the classic automation pyramid +3](https://yokogawa.com/eu/blog/chemical-pharma/en/?p=2858)

### The Second Channel: Getting Data Out of the Field

The **second channel** is a data path from the field device that runs parallel to the primary control path. It is read-only, and it is the key brownfield enabler.

| Approach | How data leaves the field | Typical setting | Notes |
| --- | --- | --- | --- |
| HART via isolator second interface | Many feed isolators have two independent interfaces. One goes to the control I/O and the other carries HART data to a separate reader. | Brownfield | Commercially available feed isolators often provide two independent interfaces, the first of which connects to the control system. |
| Parallel HART master on the loop | A high-impedance HART master connects in parallel to existing I/O. | Brownfield without isolators | One example terminal has a high internal resistance, so HART communication does not distort the 4–20 mA measurement signal. |
| HART-enabled remote I/O | Data is extracted centrally from the remote I/O layer. | Brownfield with Profibus remote I/O | Central extraction is a practical solution when devices connect via HART-enabled Profibus remote I/O. |
| Ethernet-APL | Process and vitality data share one Ethernet connection. | Greenfield or modernization | Ethernet-APL simplifies implementation because process and vitality data can be transmitted simultaneously. |
| WirelessHART or wireless adapters | Radio link from a HART adapter to a gateway | Hard-to-wire locations | General industry practice; hardware varies by vendor. |
| Additional M+O sensors | New sensors (vibration, temperature, corrosion) that report only to M+O | Brownfield and greenfield | These sensors are not used for control. |
| PLC or DCS OPC UA server | The controller exposes selected tags through OPC UA, behind a gateway. | Where data is already in the PLC | Subject to the one-way data-collection rule. [NAMUR Open Architecture (NOA): Plant monitoring for the process industry +3](https://www.beckhoff.com/en-us/industries/process-industry/namur-open-architecture-noa/) |

In the vendor examples, the NOA edge device does not allow feedback or modification of field device data. This is the property that keeps the second channel safe for brownfield use. [beckhoff](https://www.beckhoff.com/en-ca/industries/process-industry/namur-open-architecture-noa/)

#### Edge Device Pattern (PLC-Platform Example)

One vendor implements the second channel as an edge device built around an industrial PC. The IPC is the central component, and it can run additional software for tasks such as condition monitoring and energy management. Its functions include using the independent second channel of a signal isolator, communicating with devices via HART, translating the data read and mapping the parameters onto a defined data model. In software, the data from all connected channels is made available through an OPC UA server, and standardized information models such as PA-DIM are implemented. PA-DIM is the OPC UA information model for process automation devices. [NAMUR Open Architecture (NOA): Plant monitoring for the process industry +2](https://www.beckhoff.com/en-us/industries/process-industry/namur-open-architecture-noa/)

### Information Model (NE 176)

**Why a model is needed.** Different manufacturers expose the same concept (for example, "sensor drift warning") with different names, structures and units. Without a shared model, every analytics application needs custom mapping for every device type.

**What NE 176 provides.** It defines a standardized description of plant and device data, derived from use cases. The recommendation's treatment covers implementation with OPC UA and an initial concept relating to the Asset Administration Shell. The Asset Administration Shell (AAS) is the Industrie 4.0 digital-twin format for describing an asset's data and capabilities. [lehmanns](https://www.lehmanns.ch/media/585996/1)

**Example** (illustrative structure, not normative NE 176 content):

```text
Objects
 └─ NOA
     └─ Devices
         └─ PT-101  (Pressure transmitter)
             ├─ Identification   : manufacturer, model, serial number, tag
             ├─ ProcessValues    : PV, unit, quality
             ├─ Diagnostics      : NE 107 status, device-specific warnings
             └─ Parameters       : read-only configuration snapshot
```

### Security (NE 177)

- **Zones.** Following IEC 62443, NE 177 defines security zones and assigns the necessary protection profiles to them. [yokogawa](https://yokogawa.com/eu/blog/chemical-pharma/en/?p=2858)
- **Gateway.** Data moves from the CPC zone toward the M+O zone through a gateway. The goal is that M+O traffic cannot affect the control system during data collection.
- **Implementation options.** A one-way function can be built in different ways, such as a hardware-enforced unidirectional link or a rule-restricted firewall or gateway. The assurance level differs per implementation, so select it from the plant's risk assessment.
- **Why it matters.** If an analytics server or cloud service is compromised, the one-way boundary limits the effect on the control system.

### Verification of Request (NE 178)

#### Motivation

Monitoring alone is only half the value. M+O applications often produce *recommendations*, such as "raise the reactor temperature setpoint by 2 °C". A direct write path from an external application to the controller would undermine the independence principle. **Verification of Request (VoR)** defines a controlled return path.

#### Processing Pipeline

NE 178 describes a sequence of information-processing steps: authentication and authorization, verification, mapping, acceptance, and mapping verification. It also describes a feedback mechanism that informs the issuer about the processing status without revealing internal system information. Research work has modelled the NE 178 concept using Asset Administration Shells with a single water-tank case study. [Newly published NE178 NAMUR Open Architecture Verification of Request +2](https://www.valveworldexpo.com/en/Media_News/News/Business_News_Archive/Newly_published_NE178_NAMUR_Open_Architecture_Verification_of_Request)

```mermaid
sequenceDiagram
    participant APP as M+O application
    participant VOR as NOA VoR
    participant PLC as PLC or DCS
    participant OP as Operator
    APP->>VOR: Request setpoint change
    VOR->>VOR: Authenticate and authorize
    VOR->>VOR: Verify request content
    VOR->>VOR: Map to CPC data point
    VOR->>PLC: Mapped request
    PLC->>PLC: Acceptance checks
    PLC->>OP: Ask acknowledgement
    OP->>PLC: Acknowledge
    PLC-->>VOR: Status
    VOR-->>APP: Generic status without internal detail
```

[Inference] The assignment of steps to components and the optional operator acknowledgement in this diagram are an illustrative interpretation. Implementations may place these steps differently.

#### PLC-Side Acceptance Logic

[Inference] The following function block is an illustrative design for the *acceptance* stage on the PLC side. It is not normative NE 178 text. The core idea is that the PLC remains the final authority and checks every request against local limits and states. Behavior may vary across vendor runtimes and dialects of IEC 61131-3 Structured Text.

```iecst
TYPE E_ReqStatus :
(
    IDLE             := 0,
    PENDING_OPERATOR := 1,
    APPLIED          := 2,
    REJ_STALE        := 10,
    REJ_RANGE        := 11,
    REJ_STEP         := 12,
    REJ_INTERLOCK    := 13,
    REJ_MODE         := 14,
    REJ_TIMEOUT      := 15
);
END_TYPE

FUNCTION_BLOCK FB_RequestGate
VAR_INPUT
    xRequest       : BOOL;                    // request flag from the verified interface
    rRequestedSP   : REAL;                    // requested setpoint
    tRequestAge    : TIME;                    // age of the request from its timestamp
    rCurrentSP     : REAL;                    // operating setpoint
    rSPMin         : REAL;                    // local lower limit
    rSPMax         : REAL;                    // local upper limit
    rMaxStep       : REAL;                    // maximum allowed change per request
    tMaxAge        : TIME := T#5S;
    xInterlocksOK  : BOOL;
    xAutoMode      : BOOL;
    xOperatorAck   : BOOL;                    // operator acknowledgement from HMI
    xAckRequired   : BOOL := TRUE;
    tAckTimeout    : TIME := T#60S;
END_VAR
VAR_OUTPUT
    rAcceptedSP    : REAL;                    // initialize to the operating setpoint at startup
    eStatus        : E_ReqStatus := E_ReqStatus.IDLE;
END_VAR
VAR
    fbReqTrig  : R_TRIG;
    fbAckTrig  : R_TRIG;
    fbTimer    : TON;
    rPending   : REAL;
END_VAR

fbReqTrig(CLK := xRequest);
fbAckTrig(CLK := xOperatorAck);
fbTimer(IN := (eStatus = E_ReqStatus.PENDING_OPERATOR), PT := tAckTimeout);

IF fbReqTrig.Q THEN
    IF tRequestAge > tMaxAge THEN
        eStatus := E_ReqStatus.REJ_STALE;
    ELSIF NOT xAutoMode THEN
        eStatus := E_ReqStatus.REJ_MODE;
    ELSIF NOT xInterlocksOK THEN
        eStatus := E_ReqStatus.REJ_INTERLOCK;
    ELSIF (rRequestedSP < rSPMin) OR (rRequestedSP > rSPMax) THEN
        eStatus := E_ReqStatus.REJ_RANGE;
    ELSIF ABS(rRequestedSP - rCurrentSP) > rMaxStep THEN
        eStatus := E_ReqStatus.REJ_STEP;
    ELSIF xAckRequired THEN
        rPending := rRequestedSP;
        eStatus  := E_ReqStatus.PENDING_OPERATOR;
    ELSE
        rAcceptedSP := rRequestedSP;
        eStatus     := E_ReqStatus.APPLIED;
    END_IF
ELSIF eStatus = E_ReqStatus.PENDING_OPERATOR THEN
    IF NOT xInterlocksOK OR NOT xAutoMode THEN
        eStatus := E_ReqStatus.REJ_INTERLOCK;
    ELSIF fbAckTrig.Q THEN
        rAcceptedSP := rPending;
        eStatus     := E_ReqStatus.APPLIED;
    ELSIF fbTimer.Q THEN
        eStatus := E_ReqStatus.REJ_TIMEOUT;
    END_IF
END_IF
```

**Output** (test cases with `rSPMin` = 50, `rSPMax` = 150, `rMaxStep` = 5, `rCurrentSP` = 100, `tMaxAge` = 5 s, acknowledgement required):

| Case | Condition | Resulting `eStatus` |
| --- | --- | --- |
| 1 | Request 103, age 1 s, auto mode, interlocks OK | `PENDING_OPERATOR`, then `APPLIED` after acknowledgement (`rAcceptedSP` = 103) |
| 2 | Request 160 | `REJ_RANGE` |
| 3 | Request 110 (step of 10) | `REJ_STEP` |
| 4 | Request 103, age 12 s | `REJ_STALE` |
| 5 | Request 103, interlocks not OK | `REJ_INTERLOCK` |
| 6 | Request 103, manual mode | `REJ_MODE` |
| 7 | Pending, no acknowledgement for 60 s | `REJ_TIMEOUT` |

The control loop decides, through its own mode logic, whether to use `rAcceptedSP` as its setpoint. The status value can feed the generic feedback returned to the requester.

### Aggregating Server (NE 179)

Without aggregation, each M+O application would need its own connection to each data source. An **NOA Aggregating Server** is the component described in NE 179 to consolidate data from multiple OPC UA sources behind a single, unified interface. NE 179 is listed together with the information model and security recommendations as part of how NOA makes CPC information accessible to many applications. Typical benefits are fewer connections to protect, a consistent address space for applications, and a place to apply filtering. [valveworldexpo](https://www.valveworldexpo.com/en/Media_News/News/Business_News_Archive/Newly_published_NE178_NAMUR_Open_Architecture_Verification_of_Request)

### PLC Integration Patterns

**Pattern 1: PLC as read-only data source.** The PLC exposes selected tags through an OPC UA server. A gateway then carries the data toward M+O. Limit the exposed tags and the number of client sessions, because OPC UA load on a controller can affect CPU headroom. The impact varies by controller and configuration.

**Pattern 2: Device data bypasses the PLC.** HART variables, diagnostics and vitality data go through the second channel directly to an edge device or gateway. The PLC program, scan time and I/O configuration remain unchanged.

**Pattern 3: PLC as VoR target.** The PLC offers a small number of request tags and a status tag. An acceptance block, as in the example above, enforces local limits, modes and interlocks.

**Pattern 4: PLC-platform edge device.** A PC-based controller with HART-capable I/O terminals acts as the second-channel reader and the OPC UA server. The vendor's edge device can be expanded with additional I/O terminals and, according to the vendor, other communication protocols can be combined in the same device. [beckhoff](https://www.beckhoff.com/hi-in/industries/process-industry/namur-open-architecture-noa/)

**Engineering rules**

- Keep M+O data collection off the control path.
- Do not use M+O sensors for control functions. They are generally not designed to meet the criteria of core process control. [uspto](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12695736)
- Never give an M+O application a direct write path to PLC tags.
- Treat the PLC as the final authority on whether a request is acceptable.

### Worked Example: Timing and Data Volume

Why is the second channel suited to monitoring and not to control?

**Step 1 (HART timing).** HART runs at 1200 bit/s, and each character is 11 bits (1 start bit, 8 data bits, 1 parity bit, 1 stop bit). For a frame of $N$ bytes:

$$t_{frame} = \frac{N \times 11}{1200}\ \text{s}$$

Assume, for illustration, a 12-byte request and a 30-byte response, so $N = 42$:

$$t_{exchange} = \frac{42 \times 11}{1200} = \frac{462}{1200} \approx 0.385\ \text{s}$$

This ignores device turnaround time and gaps between frames, so real exchanges take longer. At best this gives about 2.6 exchanges per second per channel. That is adequate for diagnostics and trends but far too slow and non-deterministic for closed-loop control.

**Step 2 (payload estimate).** Assume 5000 devices, 4 variables each, 4 bytes per variable and 1 sample per second:

$$5000 \times 4 \times 4 = 80000\ \text{bytes/s}$$



$$80000 \times 8 = 640000\ \text{bit/s} \approx 0.64\ \text{Mbit/s}$$

This is raw payload before OPC UA and network overhead. It is modest for a plant network, which is why sampling intervals, deadbands and subscription settings matter more than raw bandwidth.

### Benefits and Limitations

**Benefits**

- Existing plants can be upgraded and optimized without altering the core process control system. [beckhoff](https://www.beckhoff.com/hi-in/industries/process-industry/namur-open-architecture-noa/)
- The second channel enables predictive maintenance for field devices, faster replacement of faulty devices and installation of additional field devices for monitoring. [beckhoff](https://www.beckhoff.com/en-us/industries/process-industry/namur-open-architecture-noa/)
- In greenfield plants, vitality data can flow from plant modules to their manufacturers, who can then supply spare parts or start maintenance. Additional monitoring sensors can be planned in from the start, and the approach works particularly well together with the Module Type Package (MTP). MTP is a standardized description of modular process units for plug-and-produce integration. [beckhoff](https://www.beckhoff.com/en-en/industries/process-industry/namur-open-architecture-noa/)[beckhoff](https://www.beckhoff.com/en-za/industries/process-industry/namur-open-architecture-noa/)
- Standardized models reduce per-device mapping effort.

**Limitations and challenges**

- Second-channel hardware and engineering effort add cost per loop or device group.
- Not every device exposes useful diagnostics, and vendor-specific data may need mapping.
- The VoR concept adds engineering complexity and requires clear organizational ownership of the acceptance rules.
- [Inference] Maturity and product support differ between the recommendations and between vendors, so verify what a given product actually implements.
- OT and IT teams must agree on responsibilities for the gateway and the M+O environment.

### Implementation Checklist

1. Define the use cases (predictive maintenance, energy monitoring, advanced process control).
2. Inventory the field devices and identify which already provide HART, fieldbus or Ethernet diagnostics.
3. Choose the second-channel method per device group (isolator interface, parallel HART master, remote I/O extraction, Ethernet-APL, wireless).
4. Define security zones and the gateway placement using IEC 62443 risk assessment.
5. Select the information model and the OPC UA mapping.
6. Decide whether an aggregating server is needed.
7. Decide whether write-back is required. If it is, define request types, limits, modes, interlock conditions and operator involvement for each.
8. Test that disabling the M+O domain has no effect on plant operation.
9. Test that the one-way boundary and rejection cases behave as designed.
10. Document responsibilities for maintenance and patching.

### Common Pitfalls

- Treating NOA as a product to buy rather than an architecture to implement.
- Reading M+O data through the PLC when the second channel could bypass it, which adds CPU load.
- Connecting analytics tools directly to the control network and skipping the gateway.
- Letting M+O applications write to PLC tags directly.
- Using second-channel or M+O sensor values in control logic.
- Exposing too many tags with fast subscriptions on a controller with limited headroom.
- Forgetting timestamps and staleness checks on requests.

**Checkpoint 2** (verify understanding):

1. Which NOA domain must keep the plant running if every external connection is cut?
2. A vendor sells you an "M+O sensor" and suggests wiring it into the safety interlock. What principle does this break?
3. Which recommendation governs requests from analytics back to the controller, and what does it require before a request reaches the PLC?
4. Why can a second channel not replace the primary control loop?

*Answers:* (1) Core Process Control. (2) M+O sensors are generally not designed to core process control criteria, so they should not take on CPC tasks. (3) NE 178 (Verification of Request), which requires steps such as authentication and authorization, verification, mapping, acceptance and mapping verification. (4) It is slower and not deterministic, as the HART timing calculation shows, and it is read-only by design.

**Conclusion**

NAMUR Open Architecture gives process plants a way to add analytics, monitoring and optimization without changing the control system that keeps the plant running. It does this with a read-only second channel, a standardized information model, security zones with a one-way gateway, an optional aggregating server and a verified return path for requests. For PLC engineers, the practical consequences are that the PLC stays the final authority, extra data bypasses the scan cycle where possible, and write-back requests must pass explicit acceptance logic.

**Related Topics**

- NAMUR NE 107 device diagnostics
- HART protocol and WirelessHART
- Ethernet-APL (Advanced Physical Layer)
- OPC UA information modelling and companion specifications (including PA-DIM)
- Asset Administration Shell (Industrie 4.0)
- IEC 62443 zones, conduits and data diodes
- Module Type Package (MTP) and modular plants
- Field Device Integration (FDI)
- Advanced Process Control and plant digital twins