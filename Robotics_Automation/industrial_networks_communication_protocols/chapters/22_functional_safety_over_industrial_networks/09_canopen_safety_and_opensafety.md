## CANopen Safety and openSAFETY


### Overview

Two functional-safety communication solutions come from the CAN/CANopen and Ethernet POWERLINK worlds:

- **CANopen Safety** (also called Safe CANopen) is specified by CAN in Automation (CiA) as **CiA 304** and standardized as **EN 50325-5**. It adds safety-relevant communication to CANopen networks built on the CAN data-link layer (ISO 11898).
- **openSAFETY** is a transport-independent safety protocol standardized as **IEC 61784-3-13** (Communication Profile Family 13, FSCP 13/1), with the protocol specification published by the Ethernet POWERLINK Standardization Group (EPSG) as EPSG DS 304. It was originally developed by B&R, and a reference stack is available as open source [verify the license terms of the specific stack version]. It runs on POWERLINK, EtherCAT, SERCOS III, Modbus/TCP, PROFINET, EtherNet/IP and other transports, because it treats the transport as a black channel.

Both target high safety integrity (SIL 3 per IEC 61508 / IEC 62061, PL e per ISO 13849-1) when implemented in certified devices. The certified integrity of a real system also depends on the endpoint devices, the safety function design and the validation process.

**Key Points**

- Both protocols use object-oriented concepts inherited from CANopen: process-data-like objects for cyclic data, service-data-like objects for configuration, and network management.
- CANopen Safety achieves safety mainly by **redundant, bit-inverted dual transmission** of each safety message plus **timing supervision** and **configuration validation**.
- openSAFETY achieves safety by **safety frames with CRCs, two-subframe redundancy, time-stamp based timing supervision, and safe addressing** (a safety address plus a safety domain number).
- Neither protocol is a cybersecurity mechanism. Authentication and confidentiality require separate measures (for example IEC 62443).

### Foundational Concepts (Refresher)

| Concept | Concise refresher |
| --- | --- |
| Black channel | A communication approach in which the transport (cables, controllers, switches, gateways) is assumed to have no safety properties. All safety checks are performed by the safety layer in the two endpoints. |
| Safe state | A device state in which no hazard arises, normally outputs de-energized, which a device enters on any detected communication or internal error. |
| SIL / PL | Discrete risk-reduction levels from IEC 61508 (SIL 1–4) and ISO 13849-1 (PL a–e). |
| PFH | Average probability of dangerous failure per hour. SIL 3 requires $10^{-8} \le PFH < 10^{-7}$ for continuous or high-demand mode. |
| CRC | Cyclic Redundancy Check, a checksum used to detect data corruption. |
| Watchdog / validity time | A timer that forces a safe-state reaction if a valid message does not arrive in the expected time. |
| CANopen object dictionary (OD) | A table of addressable objects (index and sub-index) that holds a device's parameters, process data and configuration. CANopen Safety extends it with safety-specific objects. |
| COB-ID | CANopen Communication Object Identifier. It is the CAN identifier of a message and also determines its bus priority. |

### Standards Landscape

| Document | Role |
| --- | --- |
| CiA 304 | Framework for safety-relevant communication in CANopen |
| EN 50325-5 | European standard for functional safety communication based on EN 50325-4 (CANopen over ISO 11898) |
| IEC 61784-3 | Generic functional safety communication profile requirements |
| IEC 61784-3-13 / EN 61784-3-13 | openSAFETY profile (CPF 13) |
| EPSG DS 304 | openSAFETY safety profile specification |
| IEC 61508 | General functional safety of E/E/PE systems |
| ISO 13849-1 / IEC 62061 | Machinery safety control system design |

### Part A: CANopen Safety (CiA 304 / EN 50325-5)

#### Design Philosophy

CAN provides frame-level error detection (a 15-bit CRC, bit stuffing, acknowledgment, and error frames). These mechanisms are not sufficient on their own for SIL 3 communication, for example against repetition, insertion, wrong ordering, masquerading by a non-safe node on the same bus, or undetected delays. CiA 304 therefore adds the following on top of standard CAN:

1. **Dual message transmission:** every safety datum is sent twice, as two separate CAN frames.
2. **Bit inversion:** the second frame carries the bitwise complement of the first.
3. **Separate CAN identifiers:** the two frames use different COB-IDs.
4. **Timing supervision:** a refresh time (the Safety Cycle Time, SCT) and a validation time (the Safety-related object Validation Time, SRVT).
5. **Configuration protection:** a configuration-valid flag and CRC-based configuration signatures so that only validated, unchanged parameters can be used in operation.

Safety and non-safety CANopen traffic can share a single physical bus. SRDOs use high-priority identifiers, so they win arbitration against ordinary process data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="sans-serif" font-size="13">
<title>SRDO Dual-Message Timing (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-weight="bold" font-size="15">SRDO Dual-Message Timing (svg_diagram)</text>
<line x1="40" y1="250" x2="770" y2="250" stroke="#333" stroke-width="2" marker-end="url(#a1)" />
<text x="770" y="272" text-anchor="end" font-size="12">time</text>
<rect x="70" y="120" width="120" height="60" rx="5" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="130" y="145" text-anchor="middle">Message 1</text>
<text x="130" y="163" text-anchor="middle" font-size="11">data D, COB-ID1</text>
<rect x="230" y="120" width="120" height="60" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="290" y="145" text-anchor="middle">Message 2</text>
<text x="290" y="163" text-anchor="middle" font-size="11">NOT D, COB-ID2</text>
<rect x="520" y="120" width="120" height="60" rx="5" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="580" y="145" text-anchor="middle">Message 1</text>
<text x="580" y="163" text-anchor="middle" font-size="11">next refresh</text>
<rect x="660" y="120" width="100" height="60" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="710" y="145" text-anchor="middle">Message 2</text>
<text x="710" y="163" text-anchor="middle" font-size="11">inverted</text>

<line x1="130" y1="205" x2="290" y2="205" stroke="#2e7d32" stroke-width="2" marker-end="url(#a1)" />
<text x="210" y="225" text-anchor="middle" fill="#2e7d32" font-size="12">SRVT window</text>

<line x1="130" y1="95" x2="580" y2="95" stroke="#b71c1c" stroke-width="2" marker-end="url(#a1)" />
<text x="355" y="85" text-anchor="middle" fill="#b71c1c" font-size="12">SCT: maximum time between valid SRDOs</text>
<text x="400" y="310" text-anchor="middle" font-size="12">Violation of SRVT, SCT, or the inversion check leads to the safe state</text>
</svg>

#### Safety-Relevant Data Object (SRDO)

The SRDO is the safety counterpart of the CANopen PDO. Its properties:

| Property | Description |
| --- | --- |
| Transmission | Two CAN frames per SRDO instance: the first carries the mapped data, the second carries its bitwise inversion |
| Identifiers | Two distinct COB-IDs in a high-priority range (CiA 304 allocates a dedicated range, around 0x101–0x180 [verify exact allocation rules in the specification]) |
| Payload | Up to 8 bytes per frame, so up to 8 bytes of safe data per SRDO |
| Direction | Each SRDO is configured as transmit (producer) or receive (consumer) per device |
| Mapping | Only objects flagged as SRDO-mappable can be mapped. The mapping follows the PDO mapping style. |
| Transmission type | Event-driven and cyclic according to the SCT. The default transmission type is fixed by the specification. |

#### Timing Parameters

| Parameter | Meaning |
| --- | --- |
| SCT (Safety Cycle Time / refresh time) | Maximum time allowed between two consecutive valid SRDO receptions. If it elapses without a valid SRDO, the consumer goes to the safe state. |
| SRVT (Safety-related object Validation Time) | Maximum time between reception of the first and second message of an SRDO pair. The second message must arrive within this window or the pair is invalid. |

The configuration tool must ensure that the two values are consistent with each other and with the bus timing. SRVT is normally configured shorter than SCT.

#### Related Objects

| Object index | Purpose |
| --- | --- |
| 0x1301 – 0x1340 | SRDO communication parameters (one entry per SRDO) |
| 0x1381 – 0x13C0 | SRDO mapping parameters |
| 0x13FE | Safety configuration valid flag. The value 0xA5 conventionally marks a valid, verified configuration. |
| 0x13FF | Safety configuration signature (CRC values over the configuration, used to detect unintended changes) |

A typical SRDO communication parameter record contains (from the CiA 304 layout; verify exact sub-index types in the specification):

| Sub-index | Content |
| --- | --- |
| 0 | Number of entries |
| 1 | Information direction (invalid / transmit / receive) |
| 2 | Refresh time / SCT in ms |
| 3 | SRVT in ms |
| 4 | Transmission type |
| 5 | COB-ID of the first (normal) message |
| 6 | COB-ID of the second (inverted) message |

#### Global Failsafe Command (GFC)

CiA 304 defines a broadcast message called the **Global Failsafe Command**, sent on a reserved low identifier (COB-ID 0x001, no data payload). It is used as a network-wide trigger for safety-related synchronization between safe devices. The precise trigger semantics and the interaction with SRDO scheduling depend on the CiA 304 version and the device profile, so they must be taken from the specification and the device manual.

#### Operating Procedure and Error Reaction

```mermaid
flowchart TD
    A[Power on, device in Pre-Operational] --> B{Configuration valid flag set and signature matches?}
    B -- No --> C[SRDO disabled, outputs in safe state]
    B -- Yes --> D[Operational: SRDO exchange enabled]
    D --> E[Receive message 1, start SRVT timer]
    E --> F{Message 2 within SRVT?}
    F -- No --> G[Safety error: safe state and EMCY]
    F -- Yes --> H{Message 2 equals bitwise inverse of message 1?}
    H -- No --> G
    H -- Yes --> I[Deliver valid safe data, restart SCT timer]
    I --> E
    D --> J{SCT expired without valid SRDO?}
    J -- Yes --> G
```

On any violation, the safety layer forces the application outputs into the defined safe state and reports the fault, typically through a CANopen Emergency (EMCY) message. Recovery usually requires a controlled restart or acknowledgment according to the safety logic.

#### Error Model and Countermeasures

| Communication error | CANopen Safety countermeasure |
| --- | --- |
| Corruption | CAN CRC plus bit-inverted redundant second frame |
| Repetition of an old message | SRVT and SCT timing together with the requirement for a fresh pair every cycle [implementation details differ by device] |
| Loss | SCT supervision |
| Unacceptable delay | SRVT (within a pair) and SCT (between pairs) |
| Insertion / masquerade | Dedicated high-priority COB-IDs and the dual-frame inversion check; configuration signature prevents unintended mapping |
| Wrong configuration | Configuration valid flag and signature objects |

The residual risk assessment of a particular device is documented in its certification report. It should not be derived from the CAN CRC width alone.

#### Bus Load and Timing Example

For a CAN 2.0A frame with $n$ data bytes, the worst-case length including stuff bits and the inter-frame space is:

$$L(n) = 8n + 47 + \left\lfloor \frac{34 + 8n - 1}{4} \right\rfloor$$

For $n = 8$:

$$L(8) = 64 + 47 + 24 = 135\ \text{bits}$$

At 500 kbit/s, one frame takes at most $135 / 500000 = 0.27\,ms$. One SRDO (two frames) therefore occupies up to $0.54\,ms$ on the bus.

**Example**

Ten SRDOs, each refreshed every 10 ms, at 500 kbit/s:

$$U = \frac{10 \cdot 2 \cdot 0.27\,ms}{10\,ms} = 0.54 = 54\%$$

This is high before adding any standard CANopen traffic, which shows why SCT values, SRDO counts, and payload sizes must be dimensioned together with the bus bit rate.

#### Illustrative Code (Conceptual, Non-Certified)

The following C sketch shows the shape of an SRDO consumer. It is not a certified implementation. Real products must use a certified stack and follow CiA 304 for the exact sequencing and error handling.

```c
#include <stdint.h>
#include <stdbool.h>
#include <string.h>

typedef struct {
    uint32_t cob_id1;       /* normal message identifier   */
    uint32_t cob_id2;       /* inverted message identifier */
    uint16_t sct_ms;        /* safety cycle time           */
    uint8_t  srvt_ms;       /* validation time             */
    uint8_t  dlc;           /* expected data length        */
    uint8_t  first[8];
    bool     have_first;
    uint32_t t_first_ms;
    uint32_t t_last_valid_ms;
    bool     safe_state;
} srdo_rx_t;

extern void drive_outputs_safe_state(void);
extern void emit_emcy_safety_error(uint16_t code);
extern void deliver_safe_data(const uint8_t *d, uint8_t len);

static void srdo_fault(srdo_rx_t *s, uint16_t code)
{
    drive_outputs_safe_state();   /* always first */
    s->safe_state = true;
    s->have_first = false;
    emit_emcy_safety_error(code);
}

void srdo_on_can_frame(srdo_rx_t *s, uint32_t id, const uint8_t *d,
                       uint8_t len, uint32_t now_ms)
{
    if (s->safe_state) return;

    if (id == s->cob_id1) {
        if (len != s->dlc) { srdo_fault(s, 1); return; }
        memcpy(s->first, d, len);
        s->have_first = true;
        s->t_first_ms = now_ms;
    } else if (id == s->cob_id2) {
        if (!s->have_first || len != s->dlc) { srdo_fault(s, 2); return; }
        if ((now_ms - s->t_first_ms) > s->srvt_ms) { srdo_fault(s, 3); return; }
        for (uint8_t i = 0; i < len; i++) {
            if ((uint8_t)~s->first[i] != d[i]) { srdo_fault(s, 4); return; }
        }
        deliver_safe_data(s->first, len);
        s->t_last_valid_ms = now_ms;   /* restart SCT only on a valid pair */
        s->have_first = false;
    }
}

void srdo_tick(srdo_rx_t *s, uint32_t now_ms)
{
    if (s->safe_state) return;
    if (s->have_first && (now_ms - s->t_first_ms) > s->srvt_ms) srdo_fault(s, 3);
    if ((now_ms - s->t_last_valid_ms) > s->sct_ms)               srdo_fault(s, 5);
}
```

#### Configuration Workflow

1. Define the safety network and assign unique node IDs.
2. Create the SRDOs in the safety configuration tool and map safe signals to them.
3. Set the SCT and SRVT per SRDO, based on the required reaction time and the bus load calculation.
4. Download the configuration to each safe node. The node stores it and computes the configuration signature.
5. Read back and verify the signatures in the configuration tool. Set the configuration valid flag only after verification.
6. Switch the nodes to the operational state and run functional validation, including cable break, node power cycle, and delayed or blocked frames.

**Example: Parameter Set**

| Parameter | Example value |
| --- | --- |
| Bit rate | 500 kbit/s |
| SRDO 1 direction | Receive (safe input node to safe controller) |
| SCT | 20 ms |
| SRVT | 5 ms |
| Mapped data | 2 bytes (two safe input words) |
| Configuration valid flag | 0xA5 after verified download |

### Part B: openSAFETY (IEC 61784-3-13)

#### Design Philosophy

openSAFETY is a **transport-independent safety layer**. Its safety frames travel as payload of the underlying network's frames. The underlying network can be POWERLINK, EtherCAT, SERCOS III, Modbus/TCP and others, and it is treated as a black channel. Safety nodes in an openSAFETY network are called **Safety Nodes (SN)**, and a **Safety Configuration Manager (SCM)** is responsible for configuring and managing them.

The protocol takes its structure from CANopen, with three safety service types:

| Service | CANopen analogue | Purpose |
| --- | --- | --- |
| **SPDO** (Safety Process Data Object) | PDO | Cyclic exchange of safety-critical process data |
| **SSDO** (Safety Service Data Object) | SDO | Acyclic parameter access and configuration through the Safety Object Dictionary (SOD) |
| **SNMT** (Safety Network Management) | NMT | Node state control, address assignment, and time synchronization services |

#### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="800" height="360" font-family="sans-serif" font-size="13">
<title>openSAFETY Architecture (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-weight="bold" font-size="15">openSAFETY Architecture (svg_diagram)</text>
<rect x="30" y="50" width="740" height="60" rx="8" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="400" y="85" text-anchor="middle">Safety Domain (SDN): up to 1023 Safety Nodes addressed by SADR</text>
<rect x="40" y="130" width="180" height="90" rx="6" fill="#fff" stroke="#2e7d32" stroke-width="2" />
<text x="130" y="155" text-anchor="middle" font-weight="bold">SCM</text>
<text x="130" y="175" text-anchor="middle" font-size="11">Safety Configuration Manager</text>
<text x="130" y="195" text-anchor="middle" font-size="11">SNMT, SSDO configuration</text>
<rect x="310" y="130" width="180" height="90" rx="6" fill="#fff" stroke="#2e7d32" stroke-width="2" />
<text x="400" y="155" text-anchor="middle" font-weight="bold">Safety Node A</text>
<text x="400" y="175" text-anchor="middle" font-size="11">safe input, producer of SPDO</text>
<text x="400" y="195" text-anchor="middle" font-size="11">UDID + SADR</text>
<rect x="580" y="130" width="180" height="90" rx="6" fill="#fff" stroke="#2e7d32" stroke-width="2" />
<text x="670" y="155" text-anchor="middle" font-weight="bold">Safety Node B</text>
<text x="670" y="175" text-anchor="middle" font-size="11">safe output, consumer of SPDO</text>
<text x="670" y="195" text-anchor="middle" font-size="11">UDID + SADR</text>
<rect x="30" y="255" width="740" height="60" rx="8" fill="#eeeeee" stroke="#333" stroke-width="2" stroke-dasharray="6,4" />
<text x="400" y="280" text-anchor="middle" font-weight="bold">Black Channel: POWERLINK, EtherCAT, SERCOS III, Modbus/TCP, ...</text>
<text x="400" y="300" text-anchor="middle" font-size="11">Safety frames are opaque payload; no safety properties assumed</text>
<line x1="130" y1="220" x2="130" y2="253" stroke="#333" stroke-width="2" marker-end="url(#a2)" />
<line x1="400" y1="220" x2="400" y2="253" stroke="#333" stroke-width="2" marker-end="url(#a2)" />
<line x1="670" y1="220" x2="670" y2="253" stroke="#333" stroke-width="2" marker-end="url(#a2)" />
<text x="400" y="345" text-anchor="middle" font-size="12">SPDOs may flow directly between nodes. The SCM configures and supervises but is not in the cyclic data path.</text>
</svg>

Key roles and identifiers:

| Element | Description |
| --- | --- |
| **SN (Safety Node)** | Any device implementing the openSAFETY safety layer (safe input, output, drive, safety controller). |
| **SCM (Safety Configuration Manager)** | A designated safety node that configures the other nodes, verifies parameters, and manages their states. An openSAFETY domain has an SCM. |
| **SADR (Safety Address)** | A 10-bit address identifying a node inside a safety domain. |
| **SDN (Safety Domain Number)** | A 16-bit identifier of the safety domain. It is included in the CRC protection so that frames from a different domain are rejected [exact inclusion rules per EPSG DS 304]. |
| **UDID (Unique Device Identifier)** | A 6-byte globally unique device identifier. The SCM uses it to identify a device and assign its SADR. |
| **SOD (Safety Object Dictionary)** | The object dictionary of safety parameters, accessed with SSDO. |

#### Safety Frame Structure

A safety frame is built from a header, a data block, and CRC fields. Each frame consists of **two subframes**. The second subframe carries redundant information protected by its own CRC, which gives diverse protection of the same content [exact field layout and CRC polynomials are normative in EPSG DS 304].

| Frame element | Purpose |
| --- | --- |
| Address field (SADR) | Identifies the target or source node |
| Frame ID | Encodes frame type (SPDO, SSDO, SNMT) and request/response role |
| Length | Payload length of the data block |
| Data | Safety payload. The maximum payload per frame is 254 bytes. |
| CRC | Header CRC plus a data CRC. CRC-8 is used for short payloads (up to 8 bytes), CRC-16 for longer payloads [per EPSG DS 304]. |
| Time information | A 16-bit time field used for timing supervision in SPDO frames |
| Second subframe | Redundant complementary content with its own CRC |

#### Frame Types in Detail

**SPDO (cyclic safe process data)**

- Carries safe process data from a producer node to one or more consumer nodes.
- Peer-to-peer exchange between nodes is supported, so the safe data does not have to pass through the SCM.
- Uses a time-based validation. Producers and consumers maintain safety timers and synchronize them with a request/response exchange (SPDO time request and time response frames).
- Because the consumer can measure the round-trip delay and compare the producer's time information, it detects delayed, repeated, and out-of-sequence frames.

**SSDO (acyclic service data)**

- Reads and writes objects in the SOD, for example parameter download or diagnostic readout.
- Uses a client/server model with segmented transfer for longer values and abort codes for errors.
- Parameter blocks are protected by a checksum (CRC-32 is used for parameter set verification [per EPSG DS 304]) so that the SCM can verify what a node actually stores.

**SNMT (network management)**

- Assigns the SADR to a node, identified by its UDID.
- Sets nodes to the pre-operational or operational state.
- Provides services for time synchronization and for node error handling.

#### Node States

```mermaid
stateDiagram-v2
    [*] --> Initialization
    Initialization --> PreOperational: Self-test passed, SADR assigned by SCM
    PreOperational --> PreOperational: SSDO parameter download and verification
    PreOperational --> Operational: SNMT set to operational, parameters verified
    Operational --> Operational: SPDO exchange with timing supervision
    Operational --> PreOperational: SNMT command or recoverable error
    Operational --> FailSafe: Timing or CRC violation
    PreOperational --> FailSafe: Internal fault
    FailSafe --> Initialization: Controlled restart or acknowledgment
```

The FailSafe state in the diagram is a simplified representation of the device's safe-state reaction. Exact state names and transitions are defined in the specification and implemented by the certified stack.

#### Safe Time Supervision (Conceptual)

```mermaid
sequenceDiagram
    participant C as Consumer SN
    participant NW as Black Channel
    participant P as Producer SN
    C->>NW: SPDO Time Request (consumer timestamp T1)
    NW->>P: Request delivered
    P->>NW: SPDO Time Response (echoes T1, adds producer time)
    NW->>C: Response delivered
    C->>C: Compute round-trip, derive validity window for producer time
    P->>NW: SPDO data frame (data, producer time, CRCs)
    NW->>C: Data delivered
    C->>C: Check CRC, SADR and SDN, time validity, then accept or fail-safe
```

Only the principle is shown. The exact frame sequences, timers, and the formulas for the allowed transit delay are specified in EPSG DS 304.

#### Error Model and Countermeasures

| Communication error | openSAFETY mechanism |
| --- | --- |
| Corruption | Frame CRCs and the two-subframe redundancy |
| Repetition | Time information and the time-synchronization exchange |
| Incorrect sequence | Time information in SPDO frames |
| Loss | Consumer-side timeout (the SPDO validity or watchdog time) |
| Unacceptable delay | Time supervision with the round-trip measurement |
| Insertion / masquerade | SADR, SDN included in CRC protection, and structured frame ID and subframe consistency checks |
| Addressing errors | SADR and SDN, with the UDID-based address assignment by the SCM |

#### Configuration Workflow

1. **Create the project.** In the vendor safety tool, define the safety domain (SDN) and the SCM.
2. **Add Safety Nodes.** Import device descriptions. Each node is identified by its UDID.
3. **Assign addresses.** The SCM assigns a SADR to each node using its UDID. A node may also be identified by a locally configured address in some implementations [verify per vendor].
4. **Parameterize.** Parameters are written to the nodes through SSDO. Each parameter block is verified through checksum comparison.
5. **Define SPDO relationships.** Configure the SPDO producer-to-consumer links, the data mapping, and the timing parameters (cycle and validity times).
6. **Verify and validate.** Verify the project checksum, switch nodes to the operational state, and perform functional tests of every safety function, including fault injection (cable disconnect, node swap, delayed frames).

**Example: Domain Plan**

| Item | Value |
| --- | --- |
| SDN | 1 |
| SCM | Safety controller, SADR 1 |
| Safe input node | SADR 11, SPDO producer, 4 bytes |
| Safe output node | SADR 21, SPDO consumer, 2 bytes |
| Transport | Industrial Ethernet network with a 1 ms cycle |
| Consumer validity time | Calculated from the cycle time, jitter, and required reaction time |

#### Illustrative Code (Conceptual, Non-Certified)

This sketch shows the *shape* of a consumer-side acceptance check for a safety frame. CRC computation, field order, and the time-validation rules must come from EPSG DS 304 or a certified stack.

```c
#include <stdint.h>
#include <stdbool.h>

typedef struct {
    uint16_t sadr_expected;    /* producer's safety address            */
    uint16_t sdn;              /* safety domain number                 */
    uint32_t validity_us;      /* max accepted age of producer time    */
    uint32_t last_valid_us;
    bool     operational;
} spdo_consumer_t;

/* PLACEHOLDERS: real implementations follow the specification */
extern bool crc_subframe1_ok(const uint8_t *f, uint16_t len, uint16_t sdn);
extern bool crc_subframe2_ok(const uint8_t *f, uint16_t len, uint16_t sdn);
extern bool subframes_consistent(const uint8_t *f, uint16_t len);
extern bool time_within_window(const uint8_t *f, uint32_t now_us,
                               uint32_t validity_us);
extern uint16_t frame_sadr(const uint8_t *f);
extern void drive_outputs_safe_state(void);

bool spdo_accept(spdo_consumer_t *c, const uint8_t *f, uint16_t len,
                 uint32_t now_us)
{
    if (!c->operational) return false;

    if (frame_sadr(f) != c->sadr_expected ||
        !crc_subframe1_ok(f, len, c->sdn) ||
        !crc_subframe2_ok(f, len, c->sdn) ||
        !subframes_consistent(f, len)     ||
        !time_within_window(f, now_us, c->validity_us)) {
        drive_outputs_safe_state();    /* fail-safe first */
        c->operational = false;
        return false;
    }
    c->last_valid_us = now_us;         /* supervision timer restarts only here */
    return true;
}

void spdo_tick(spdo_consumer_t *c, uint32_t now_us)
{
    if (c->operational && (now_us - c->last_valid_us) > c->validity_us) {
        drive_outputs_safe_state();
        c->operational = false;
    }
}
```

#### Reaction Time Estimation

A simplified safety function response time can be modeled as:

$$T_{SFRT} = T_{sensor} + T_{in} + T_{SPDO,in} + T_{logic} + T_{SPDO,out} + T_{out}$$

| Term | Meaning |
| --- | --- |
| $T_{sensor}$ | Sensor or actuation response |
| $T_{in}$ | Input device internal filtering and processing |
| $T_{SPDO,in}$ | Worst-case delay of the safe input-to-logic connection (cycle time plus validity timing) |
| $T_{logic}$ | Safety logic cycle |
| $T_{SPDO,out}$ | Worst-case delay of the logic-to-output connection |
| $T_{out}$ | Output device delay |

The actual calculation must follow the vendor's safety manual, because the weighting of cycle and watchdog terms differs per implementation [Inference].

**Example**

With $T_{sensor} = 8\,ms$, $T_{in} = 3\,ms$, $T_{SPDO,in} = 12\,ms$, $T_{logic} = 4\,ms$, $T_{SPDO,out} = 12\,ms$, $T_{out} = 3\,ms$:

$$T_{SFRT} = 8 + 3 + 12 + 4 + 12 + 3 = 42\,ms$$

This value must not exceed the response time required by the machine's risk assessment, including the hazard's stopping time and safety distance (for example per ISO 13855).

### Residual Error Budget

For both protocols, the communication layer's contribution to the failure rate is evaluated by the residual-error model of IEC 61784-3:

$$\Lambda_{SC} = m \cdot \nu \cdot R(P_e)$$

| Symbol | Meaning |
| --- | --- |
| $m$ | Number of safety connections |
| $\nu$ | Messages per hour per connection |
| $R(P_e)$ | Residual error probability per message for a given bit error probability $P_e$ on the channel |

The communication layer is generally allotted about 1% of the SIL budget. For SIL 3, whose PFH limit is $10^{-7}\,h^{-1}$:

$$\Lambda_{SC} \le 10^{-9}\,h^{-1}$$

The validated $R(P_e)$ figures and the underlying assumptions are given in the certification report and the safety manual of the specific product.

### Comparison

| Property | CANopen Safety | openSAFETY |
| --- | --- | --- |
| Specification | CiA 304, EN 50325-5 | EPSG DS 304, IEC 61784-3-13 |
| Transport | CAN (ISO 11898) | Transport-independent (POWERLINK, EtherCAT, SERCOS III, Modbus/TCP, and others) |
| Safety mechanism | Dual transmission with bit inversion, SCT and SRVT supervision, configuration signature | Two-subframe safety frames, CRC-8/CRC-16, time-stamp supervision with time request/response, SADR and SDN addressing |
| Data per message | Up to 8 bytes per SRDO | Up to 254 bytes per frame |
| Cyclic object | SRDO | SPDO |
| Configuration | Object dictionary with SRDO parameter objects | SSDO access to the Safety Object Dictionary, managed by the SCM |
| Topology and speed | CAN bus, up to 1 Mbit/s | Depends on the carrying network |
| Typical integrity level | SIL 3 / PL e (device certification required) | SIL 3 / PL e (device certification required) |

The table is a conceptual comparison. Supported lengths, timing resolutions, and certified conditions of use depend on the individual product.

### Diagnostics and Troubleshooting

| Symptom | CANopen Safety: likely cause | openSAFETY: likely cause |
| --- | --- | --- |
| Node never reaches operational | Configuration valid flag not set, or signature mismatch after a parameter change | Parameter checksum mismatch, SADR not assigned, or SDN mismatch |
| Intermittent safe-state trips | SRVT or SCT too tight for bus load or jitter, or CAN arbitration delay from heavy lower-priority traffic | Validity time too tight for network jitter, or time synchronization failing |
| Inversion or CRC error | A non-safe node is sending on a reserved SRDO identifier, wrong mapping length (DLC mismatch), or bus disturbance | Mismatched frame length or CRC settings, stale configuration, or a corrupted gateway or tunnel |
| Failures after a device swap | Replacement device has a different node ID or an unconfigured signature | Replacement device has a different UDID, so the SCM does not recognize it until the project is updated |
| Failures after adding devices | Bus load exceeded, so SRDO delivery is delayed | Additional traffic on the shared network delays safety frames beyond the validity time |

### Design Best Practices

- Reserve and document the safety identifier range (CANopen Safety) or the SADR and SDN plan (openSAFETY), and keep standard devices out of it.
- Dimension timing values from calculation: cycle time, jitter, bus or network load, and the required reaction time. Do not use default values.
- Keep CAN bus load low enough that SRDO delivery stays deterministic. Prefer a dedicated high-priority identifier range and avoid very long cables at high bit rates.
- Treat the safety configuration as a controlled item. Version it, verify signatures or checksums, and re-validate after every change.
- Use only device firmware versions covered by the certificate's conditions of use.
- Validate fault reactions on the real system: cable removal, node power cycling, forced delays, and node replacement.
- Remember that the protocol protects the *communication*. Sensor, wiring, and actuator faults are covered by device diagnostics and the safety function design.

### Limitations and Assumptions

- CANopen Safety is bound to the CAN physical and data-link layer, with its 8-byte payload and 1 Mbit/s ceiling, which limits the amount of safe data and the number of safety connections per bus.
- openSAFETY's transport independence does not remove the need to check which transports a given product is certified and tested for.
- Exact frame layouts, timer rules, CRC parameters, and object assignments differ by specification edition and product. Verify them against CiA 304 or EPSG DS 304 and the vendor's safety manual.
- Neither protocol provides authentication or confidentiality.

**Conclusion**

CANopen Safety and openSAFETY both reach SIL 3 / PL e communication by placing safety assurance in certified endpoint layers. CANopen Safety does this with bit-inverted dual SRDO frames and SCT/SRVT timing on CAN, and openSAFETY with safety frames carrying redundant subframes, CRCs, safe addresses, and time supervision on any transport. In both, the quality of the result depends on correct addressing, calculated timing parameters, validated configuration, and a reliable safe-state path in every device.

**Related Topics**

- CAN data-link layer fundamentals: arbitration, bit stuffing, error confinement, and bus load calculation
- CANopen device profiles, the object dictionary, and PDO/SDO/NMT services
- CANopen FD and its safety implications
- Ethernet POWERLINK architecture and its relationship with openSAFETY
- The black channel principle and the IEC 61784-3 communication error model
- Safety over EtherCAT (FSoE), PROFIsafe, and CIP Safety comparison
- Safety response time calculation per ISO 13849-1 and ISO 13855
- Safety configuration management, signature verification, and proof-test procedures
- Industrial cybersecurity (IEC 62443) alongside functional safety