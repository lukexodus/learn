## Semiconductor and Electronics Manufacturing


### Overview and Scope

Semiconductor fabrication, back-end assembly and test, and printed circuit board assembly (PCBA) are among the most automated manufacturing environments in the world. A modern wafer fab runs hundreds of process, metrology, and handling tools from many vendors through hundreds of process steps. Every wafer lot is tracked, every recipe is controlled, and large volumes of sensor data are collected for process control. Electronics assembly lines pass boards between placement, printing, reflow, and inspection machines at cycle times of seconds, and trace every component to the board.

Communication in these plants has three layers:

1. **Factory-to-equipment protocols** defined by industry consortia: SEMI standards for semiconductor and photovoltaic equipment (SECS/GEM, GEM300, EDA) and IPC standards for electronics assembly (Hermes, IPC-CFX).
2. **Material-handling interfaces:** the automated material handling system (AMHS) hands carriers to tools through standardised parallel I/O (SEMI E84), and PCB lines pass boards through SMEMA or Hermes handshakes.
3. **Intra-tool industrial networks:** EtherCAT, CANopen, DeviceNet, and serial buses inside the tool connect motion, vacuum, gas, RF, and safety subsystems.

This reference covers each layer, the data models above them, time synchronisation and traceability, modernisation with OPC UA and MQTT, cybersecurity, and practical design calculations.

**Key terms used throughout (each defined at first use):**

| Term | Meaning |
| --- | --- |
| SEMI | The industry association that publishes equipment standards for semiconductor and related manufacturing |
| SECS-II | SEMI Equipment Communications Standard 2: the message content (streams, functions, and data items) in SEMI E5 |
| GEM | Generic Equipment Model (SEMI E30): the behaviour equipment must show over a SECS-II interface |
| HSMS | High-Speed SECS Message Services (SEMI E37): the TCP/IP transport for SECS-II messages |
| MES | Manufacturing Execution System: schedules lots, tracks work in progress, and manages recipes |
| EAP | Equipment Automation Program: the software layer that connects a tool to the MES |
| FDC / APC | Fault Detection and Classification / Advanced Process Control: analytics and run-to-run control on equipment data |
| AMHS | Automated Material Handling System: stockers and overhead transport that move wafer carriers |
| FOUP | Front Opening Unified Pod: the sealed 300 mm wafer carrier |
| SMT | Surface-Mount Technology: the dominant PCB assembly process |

### Manufacturing Context and Requirements

| Segment | Typical equipment | Communication characteristics |
| --- | --- | --- |
| Wafer fabrication (front-end) | Lithography, etch, deposition, CMP, implant, metrology | SECS/GEM and GEM300 per tool, EDA for high-rate data, AMHS handoff by E84, strict recipe and lot control |
| Assembly and test (back-end) | Dicing, die attach, wire bond, final test, handlers | SECS/GEM widely used; substrate mapping and test result exchange |
| Photovoltaic and flat panel | Coating, cell lines | SEMI PV2 (PV equipment communication) and related standards |
| Electronics assembly (PCBA) | Printers, pick-and-place, reflow, AOI, test | IPC-CFX over AMQP, Hermes line handover, SMEMA legacy, MES traceability |

Characteristics shared by these environments:

- **Cleanroom constraints:** particle-free cabling and enclosures, restricted wireless emissions near sensitive processes, and ISO 14644 cleanliness classes.
- **Very high equipment value and uptime pressure:** an idle tool is expensive, so communication faults must degrade gracefully.
- **Heterogeneous vendors:** a standard interface lets equipment from different manufacturers connect to one MES without custom drivers.
- **Traceability:** each wafer, lot, or board must be linked to the recipe, tool, parameters, and consumables used.
- **Long equipment life:** a tool installed today may run for 20 years, so old interfaces remain in service alongside new ones.

### Automation Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">Fab and Assembly Automation Layers (svg_diagram)</text>
<rect x="60" y="45" width="780" height="40" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="450" y="70" text-anchor="middle" font-weight="bold" fill="#111111">Enterprise: ERP · PLM · yield management</text>
<line x1="450" y1="85" x2="450" y2="105" stroke="#555555" stroke-width="2" />
<rect x="60" y="105" width="780" height="40" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="450" y="130" text-anchor="middle" font-weight="bold" fill="#111111">MES (ISA-95 Level 3): dispatch · WIP tracking · recipe management</text>
<line x1="450" y1="145" x2="450" y2="165" stroke="#555555" stroke-width="2" />
<rect x="60" y="165" width="780" height="40" rx="8" fill="#fff4e5" stroke="#e8590c" />
<text x="450" y="190" text-anchor="middle" font-weight="bold" fill="#111111">Equipment automation: EAP · FDC · APC · SPC</text>
<line x1="170" y1="205" x2="170" y2="240" stroke="#555555" stroke-width="2" />
<line x1="450" y1="205" x2="450" y2="240" stroke="#555555" stroke-width="2" />
<line x1="730" y1="205" x2="730" y2="240" stroke="#555555" stroke-width="2" />
<text x="180" y="226" fill="#111111" font-size="11">SECS/GEM (HSMS) · EDA</text>
<text x="460" y="226" fill="#111111" font-size="11">SECS/GEM · EDA · CFX</text>
<text x="740" y="226" fill="#111111" font-size="11">MCS host protocol</text>
<rect x="60" y="240" width="220" height="75" rx="8" fill="#f3f0ff" stroke="#6741d9" />
<text x="170" y="263" text-anchor="middle" font-weight="bold" fill="#111111">Process tool</text>
<text x="170" y="282" text-anchor="middle" fill="#111111">GEM / GEM300 interface</text>
<text x="170" y="300" text-anchor="middle" fill="#111111">Load ports (E84 handoff)</text>
<rect x="340" y="240" width="220" height="75" rx="8" fill="#f3f0ff" stroke="#6741d9" />
<text x="450" y="263" text-anchor="middle" font-weight="bold" fill="#111111">Metrology / inspection</text>
<text x="450" y="282" text-anchor="middle" fill="#111111">Measurement results</text>
<text x="450" y="300" text-anchor="middle" fill="#111111">AOI · SPI · test</text>
<rect x="620" y="240" width="220" height="75" rx="8" fill="#f3f0ff" stroke="#6741d9" />
<text x="730" y="263" text-anchor="middle" font-weight="bold" fill="#111111">AMHS</text>
<text x="730" y="282" text-anchor="middle" fill="#111111">Stockers · overhead transport</text>
<text x="730" y="300" text-anchor="middle" fill="#111111">Carrier delivery by E84</text>
<line x1="170" y1="315" x2="170" y2="345" stroke="#555555" stroke-width="2" />
<line x1="450" y1="315" x2="450" y2="345" stroke="#555555" stroke-width="2" />
<line x1="730" y1="315" x2="730" y2="345" stroke="#555555" stroke-width="2" />
<rect x="60" y="345" width="780" height="50" rx="8" fill="#e6fcf5" stroke="#2b8a3e" />
<text x="450" y="367" text-anchor="middle" font-weight="bold" fill="#111111">Inside the tool: intra-equipment networks</text>
<text x="450" y="385" text-anchor="middle" fill="#111111">EtherCAT · CANopen · DeviceNet · RS-232/485 · safety I/O · vacuum, RF, gas, motion</text>
</svg>

### Equipment-to-Host Communication: SECS/GEM

#### The standards stack

The SECS/GEM family combines three core SEMI standards: E4 (SECS-I, message transfer over serial links), E5 (SECS-II, message content), and E30 (GEM). GEM300 builds on this base and adds functions for 300 mm manufacturing. The same family includes E37 (HSMS), which replaced serial SECS-I links with TCP/IP in modern equipment.

GEM defines which SECS-II messages are to be used in which situations and what results should follow, while SECS-II defines the messages and data themselves. In other words, SECS-II is the vocabulary and GEM is the behavioural contract that makes tools from different vendors act alike. [semi](https://store-dev2.semi.org/products/e03000-semi-e30-%EC%A0%9C%EC%A1%B0%EC%9E%A5%EB%B9%84%EC%A0%9C%EC%96%B4%EC%99%80-%EC%BB%A4%EB%AE%A4%EB%8B%88%EC%BC%80%EC%9D%B4%EC%85%98%EC%9D%84-%EC%9C%84%ED%95%9C-%EC%9D%BC%EB%B0%98%EC%A0%81-%EB%AA%A8%EB%8D%B8)

| Standard | Role |
| --- | --- |
| SEMI E4 (SECS-I) | Serial message transfer (RS-232), with block transfer and handshake |
| SEMI E5 (SECS-II) | Message structure, streams and functions, data item formats |
| SEMI E30 (GEM) | Required and optional behaviours: state models, events, alarms, variables, remote commands |
| SEMI E37 (HSMS) | TCP/IP transport with session management |
| SEMI E37.1 (HSMS-SS) | Single-session subset commonly used by equipment |
| SEMI E173 (SMN) | XML notation for SECS-II messages, useful for documenting and testing |
| SEMI E172 (SEDD) | SECS Equipment Data Dictionary: machine-readable description of an equipment's variables and events |

#### SECS-II message anatomy

A SECS-II message is identified by a *stream* (S) and a *function* (F), written SxFy. Odd functions are primary messages, and the even function that follows is the reply. For example, S1F1 asks "are you there?" and S1F2 is the answer. A message *W-bit* indicates that a reply is expected.

The message body is a tree of *data items*. Each item starts with a format byte whose top six bits give the format code and whose low two bits give the number of length bytes, followed by the length and the data:

| Format | Code (octal) | Format byte (1 length byte) | Meaning |
| --- | --- | --- | --- |
| List (L) | 00 | 0x01 | Ordered list of items; the length counts items, not bytes |
| Binary (B) | 10 | 0x21 | Raw bytes |
| Boolean | 11 | 0x25 | True or false |
| ASCII (A) | 20 | 0x41 | Text |
| I1 / I2 / I4 / I8 | 31 / 32 / 34 / 30 | 0x65 / 0x69 / 0x71 / 0x61 | Signed integers |
| U1 / U2 / U4 / U8 | 51 / 52 / 54 / 50 | 0xA5 / 0xA9 / 0xB1 / 0xA1 | Unsigned integers |
| F4 / F8 | 44 / 40 | 0x91 / 0x81 | Floating point |

Frequently used messages:

| Message | Name | Purpose |
| --- | --- | --- |
| S1F1 / S1F2 | Are You There / On Line Data | Link check and equipment identification (model, software revision) |
| S1F13 / S1F14 | Establish Communications Request / Acknowledge | Start communication |
| S1F15 / S1F17 | Request OFF-LINE / ON-LINE | Control state changes |
| S2F41 / S2F42 | Host Command Send / Acknowledge | Remote commands such as START, STOP, PP-SELECT |
| S2F33, S2F35, S2F37 | Define Report, Link Event Report, Enable/Disable Event Report | Configure data collection |
| S5F1 / S5F2 | Alarm Report Send / Acknowledge | Alarm notification |
| S6F11 / S6F12 | Event Report Send / Acknowledge | Collection event with linked reports |
| S6F1 | Trace Data Send | Periodic sampled data |
| S7F… | Process program (recipe) management | Recipe upload, download, deletion |
| S10F3 | Terminal Display | Text messages to the operator |

#### HSMS transport and session states

HSMS carries SECS-II over TCP. Each message is a 4-byte length (counting everything after the length field), a 10-byte header, and the message body:

| Header bytes | Content |
| --- | --- |
| 0–1 | Session ID (device ID for data messages; 0xFFFF in control messages in the usual single-session usage) |
| 2 | W-bit (top bit) and stream number |
| 3 | Function number |
| 4 | PType (0 for SECS-II) |
| 5 | SType (0 = data, 1 = Select.req, 2 = Select.rsp, 3 = Deselect.req, 4 = Deselect.rsp, 5 = Linktest.req, 6 = Linktest.rsp, 7 = Reject.req, 9 = Separate.req) |
| 6–9 | System bytes (a transaction identifier that pairs a reply with its request) |

The connection moves through three states. Either side may act as the TCP *active* (connecting) or *passive* (listening) entity. In most fabs the equipment is passive and the host connects. Timers bound each step:

| Timer | Default | Purpose |
| --- | --- | --- |
| T3 | 45 s | Reply timeout for a data message |
| T5 | 10 s | Delay between connection attempts |
| T6 | 5 s | Timeout waiting for a reply to a control message (Select, Linktest) |
| T7 | 10 s | Timeout for a connected entity that never receives a Select |
| T8 | 5 s | Network intercharacter timeout |

These defaults are typical but configurable, so check the equipment manual. [Unverified: default values depend on the stack and the standard revision.]

```mermaid
stateDiagram-v2
    [*] --> NOT_CONNECTED
    NOT_CONNECTED --> NOT_SELECTED: TCP connection established
    NOT_SELECTED --> SELECTED: Select.req / Select.rsp accepted
    NOT_SELECTED --> NOT_CONNECTED: T7 expires or connection lost
    SELECTED --> NOT_SELECTED: Deselect or Separate
    SELECTED --> NOT_CONNECTED: TCP connection lost
    SELECTED --> SELECTED: Data messages, Linktest
```

#### GEM capabilities

GEM requires or offers the following behaviours. A given tool declares which optional capabilities it implements in its manual or compliance statement.

| Capability | Description |
| --- | --- |
| Communication state model | Defines when the link is DISABLED, WAIT CRA, or COMMUNICATING, and how Establish Communications is retried |
| Control state model | OFF-LINE (equipment offline, host offline), ON-LINE LOCAL (operator controls), ON-LINE REMOTE (host controls) |
| Processing state model | Equipment-specific, but events are reported on transitions |
| Collection events and reports | The host links a report (a list of variable values) to an event, and the equipment sends the report when the event occurs |
| Status variables, data variables, equipment constants | Read-only values, event-attached values, and configurable settings |
| Alarm management | Alarms with IDs, text, set and clear events, and enable controls |
| Remote control | Host commands to start, stop, pause, and select recipes |
| Process program management | Upload and download of recipes |
| Limits monitoring | Variables with upper and lower limit zones |
| Spooling | The equipment stores messages while the host link is down and replays them on reconnection |
| Clock | Time-of-day reporting and setting |

#### Example: building HSMS and SECS-II messages in Python

This teaching sketch builds the byte frames for a Select request, an S1F1 message, and the body of an S6F11 event report.

```python
import struct

def hsms_header(session, w, stream, func, ptype, stype, sysbytes):
    # bytes 0-1 session, 2 W-bit|stream, 3 function, 4 PType, 5 SType, 6-9 system bytes
    return struct.pack(">HBBBBI", session, (0x80 if w else 0) | stream,
                       func, ptype, stype, sysbytes)

def frame(header, body=b""):
    # 4-byte length counts the header and body, not itself
    return struct.pack(">I", len(header) + len(body)) + header + body

# --- SECS-II item encoders (one length byte, items < 256 bytes) ---
def item_list(n):      return bytes([0x01, n])
def item_ascii(s):     b = s.encode("ascii"); return bytes([0x41, len(b)]) + b
def item_u4(v):        return bytes([0xB1, 4]) + struct.pack(">I", v)

# Control and data frames
select_req = frame(hsms_header(0xFFFF, False, 0, 0, 0, 1, sysbytes=2))
s1f1       = frame(hsms_header(1, True, 1, 1, 0, 0, sysbytes=1))

# S6F11 body: L,3 { DATAID, CEID, L,1 { L,2 { RPTID, L,1 { A "LOT123" } } } }
body = (item_list(3) + item_u4(1) + item_u4(100) +
        item_list(1) + item_list(2) + item_u4(1000) +
        item_list(1) + item_ascii("LOT123"))

print("Select.req :", select_req.hex())
print("S1F1 W     :", s1f1.hex())
print("S6F11 body :", body.hex())
```

**Output**

```plaintext
Select.req : 0000000affff0000000100000002
S1F1 W     : 0000000a00018101000000000001
S6F11 body : 0103b10400000001b1040000006401010102b104000003e8010141064c4f54313233
```

For ongoing work, a SECS/GEM stack or simulator is normally preferable to hand-rolled code. Writing the frames by hand is still useful for understanding trace logs.

### GEM300 and Fab Automation

For 300 mm fabs, GEM300 extends GEM with standards for automated carrier and job handling. Equipment from different vendors then behaves consistently when a FOUP arrives, wafers are processed, and a lot leaves.

| Standard | Name (short) | Function |
| --- | --- | --- |
| SEMI E39 | Object Services | Generic access to equipment objects |
| SEMI E40 | Processing Management | Process jobs: which material, which recipe, which parameters |
| SEMI E87 | Carrier Management | Carrier ID verification, slot map verification, carrier access states |
| SEMI E90 | Substrate Tracking | Location and history of each wafer inside the equipment |
| SEMI E94 | Control Job Management | Groups process jobs and controls their execution |
| SEMI E116 | Equipment Performance Tracking | Standard busy, idle, blocked states for utilisation metrics |
| SEMI E157 | Module Process Tracking | Chamber-level process step tracking |
| SEMI E84 | Enhanced Carrier Handoff Parallel I/O | Physical handshake between AMHS vehicle and load port |

#### SEMI E84 carrier handoff

E84 uses a simple 24 V parallel I/O interface (optical or wired) between the transport vehicle (active) and the load port (passive), so that carrier transfer works even when the networks are unavailable. The load port signals include `L_REQ` (load request), `U_REQ` (unload request), `READY`, `HO_AVBL` (handoff available), and `ES` (emergency stop). The vehicle signals include `VALID`, `CS_0`/`CS_1` (carrier stage selection), `TR_REQ` (transfer request), `BUSY`, `COMPT` (complete), and `CONT`. Timers TP1 through TP6 bound each handshake step so that a stuck transfer raises an alarm. Typical timer values are on the order of seconds up to about a minute. [Unverified: verify defaults against the standard revision.]

#### Example: carrier to processing sequence

```mermaid
sequenceDiagram
    participant A as AMHS vehicle
    participant T as Process tool
    participant H as Host (MES/EAP)
    A->>T: E84 handshake: VALID, TR_REQ, BUSY
    T->>A: E84 handshake: READY, then COMPT
    T->>H: Carrier arrived event (E87 carrier object created)
    H->>T: Carrier ID and slot map verification result
    H->>T: Create process job with recipe (E40)
    H->>T: Create control job (E94)
    T->>H: Event: control job queued, started
    T->>H: Substrate events during processing (E90)
    T->>H: Event: process job complete
    T->>H: Event: control job complete
    H->>T: Carrier release
    T->>A: E84 handshake for unload
```

Message names and numbers (for example the Create Object request S14F9 for control jobs, S16F11 or S16F15 for process job creation, and S3F17 for carrier actions) vary with the capability set. Verify them against the SEMI revision implemented by the tool.

### Data Acquisition: EDA (Interface A)

SECS/GEM suits control and event reporting, but its request-reply model is not designed for large continuous data streams. The *Equipment Data Acquisition* (EDA) standards, often called *Interface A*, address this with web-service technology:

| Standard | Purpose |
| --- | --- |
| SEMI E120 | Common Equipment Model (CEM): a standard structure of equipment, modules, and sensors |
| SEMI E125 | Equipment Self Description (EqSD): the equipment publishes its own model and available data |
| SEMI E132 | Client authentication and authorization |
| SEMI E134 | Data Collection Management: subscriptions defined as *data collection plans* |
| SEMI E164 | EDA common metadata |

EDA clients discover the equipment model, define a data collection plan (which parameters, at which rates, with which triggers), and receive the data without custom firmware. The transport uses SOAP-style web services over HTTP. [Unverified: newer revisions of the family have been published, with E120, E125, and E132 listed at a December 2025 revision in the SEMI catalog, so check which revision a tool implements.]

#### Example: sizing sensor data traffic

Suppose each tool publishes 500 sensor channels at 10 Hz, 4 bytes per sample:

$$R_{tool} = 500 \times 10\ \text{Hz} \times 4\ \text{B} = 20{,}000\ \text{B/s}$$

For a bay of $N = 200$ tools:

$$R_{bay} = 200 \times 20{,}000\ \text{B/s} = 4\ \text{MB/s} = 32\ \text{Mbit/s}$$

Adding about 30% protocol and XML/metadata overhead gives roughly $32 \times 1.3 \approx 41.6\ \text{Mbit/s}$ of sustained load toward the data collection servers. That is manageable on a gigabit network but significant at a 100 Mbit/s uplink, and the true overhead of verbose XML encodings can be larger. [Inference: the 30% figure is an assumption for planning, not a standard value.] Such calculations also drive storage sizing: 4 MB/s is about 345 GB per day before compression.

### Intra-Tool Networks

Inside a process tool, dozens to hundreds of devices must be coordinated: motion axes, mass flow controllers, valves, pressure gauges, heaters, RF generators, vacuum pumps, door interlocks, and robots.

| Network | Typical use in tools | Notes |
| --- | --- | --- |
| EtherCAT | Motion, high-speed I/O, wafer robots | Cycle times of 100 µs to 1 ms, on-the-fly frame processing, distributed clocks |
| CANopen / CAN | Sensors, valves, mass flow controllers | SEMI E54 defines a sensor/actuator network family built on such buses. [Unverified: part numbering] |
| DeviceNet | Legacy gas panels and I/O | Still widespread in installed tools |
| RS-232 / RS-485 (Modbus RTU and vendor ASCII) | RF generators, pumps, temperature controllers | Slow but ubiquitous |
| PROFINET / EtherNet/IP | PLC-based tool control | Common in tools built around standard PLCs |
| Parallel/safety I/O | Interlocks, emergency stops | Hardware-wired safety per SEMI S2 and machine safety standards |

#### Example: EtherCAT frame time

A single EtherCAT datagram carrying 400 bytes of process data on 100 Mbit/s Ethernet has this size on the wire:

$$14\ (\text{Ethernet header}) + 2\ (\text{EtherCAT header}) + 10\ (\text{datagram header}) + 400 + 2\ (\text{working counter}) + 4\ (\text{FCS}) + 20\ (\text{preamble and gap}) = 452\ \text{B}$$



$$t_{frame} = \frac{452 \times 8\ \text{bit}}{100 \times 10^6\ \text{bit/s}} \approx 36.2\ \mu s$$

Each node adds a small forwarding delay (on the order of a microsecond for the full path out and back). A ring of 100 slaves therefore adds roughly 100 µs, so a 250 µs cycle is feasible with margin. [Inference: per-node delays depend on the hardware.]

Design points:

- **Determinism matters** where wafer motion, plasma ignition, or valve sequencing must happen within milliseconds. Process recipe execution in the tool controller is real-time, while the host link has second-level latency tolerance.
- **Cleanroom-compatible cabling:** low-outgassing, particle-free jackets, and sealed connectors.
- **RF and plasma interference:** shielding, ferrites, filtered power, and fibre links near RF generators.
- **Interlocks are hardwired:** safety functions depend on safety-rated circuits or certified safety protocols, not on the SECS/GEM link.

### Electronics Assembly: SMT and PCBA

#### Board handover: SMEMA and Hermes

Older SMT lines use SMEMA (a 24 V digital interface with "board available" and "machine ready" signals) between conveyors. It carries no data about the board. The Hermes standard (IPC-HERMES-9852) replaces it with a network protocol over TCP/IP. It is described as a low-level line control protocol that passes information such as the PCB ID, program name, and key product data along the line. Machines exchange XML messages on a configured TCP port (1248 is the commonly cited default [Unverified]) with a handshake like this:

1. Upstream sends `BoardAvailable` with board ID and properties.
2. Downstream sends `MachineReady` when it can accept the board.
3. Upstream sends `StartTransport` and downstream confirms it.
4. Downstream sends `TransportFinished` after receipt, and upstream sends `StopTransport`.

#### IPC-CFX: Connected Factory Exchange

IPC-2591 (CFX) was introduced in 2018 as an open standard for plug-and-play data exchange between assembly machines and factory software. Machines publish JSON messages over AMQP 1.0 and subscribers consume only the messages they need. Typical message groups cover production events (work started, work completed, units processed), resource performance and station state changes, faults and alarms, material movement, and traceability data.

An illustrative message (field names simplified):

```json
{
  "MessageName": "CFX.Production.WorkCompleted",
  "Version": "2.0",
  "TimeStamp": "2026-10-05T08:15:30.000Z",
  "UniqueID": "PNP-LINE2-03",
  "Source": "PNP-LINE2-03",
  "MessageBody": {
    "TransactionID": "5c1d3f40-7a42-4b7d-9a42-d4a2e6c3b1a0",
    "Result": "Completed",
    "PrimaryIdentifier": "PCB-000123456",
    "UnitCount": 1
  }
}
```

The exact message names and fields are defined by the standard and its published schemas, so use those rather than this simplified example.

#### Traceability and data models

IPC-1782 defines traceability levels so that component lots, process parameters, and inspection results can be linked to a serial-numbered board. Feedback to design uses IPC-2581 (digital product model exchange). Practical traceability designs link the board ID (barcode or data matrix) to machine events, feeder and reel IDs, solder paste and reflow profile data, and AOI and test results. [Unverified: the specific traceability level chosen depends on the customer industry, such as automotive or medical.]

#### Equipment standards for PCB and PV

The same SECS/GEM approach reaches beyond wafer fabs. SEMI A3 specifies SECS/GEM equipment communication for PCB production equipment, and SEMI PV2 does so for photovoltaic equipment. Commercial SECS/GEM interface products advertise support for GEM, GEM300, EDA (Interface A), PV2, and SEMI A3, so one equipment-side stack can often cover several markets.

### Time Synchronisation and Data Consistency

Correlating events across tools, AMHS, and the MES requires a common time base:

- **NTP** is sufficient for most MES-level correlation at millisecond-to-second accuracy.
- **PTP (IEEE 1588)** is used inside tools and on tool-to-tool links when sub-millisecond alignment of sensor streams is needed. EtherCAT distributed clocks provide nanosecond-class alignment within one segment.
- **GEM clock handling:** the equipment can report and set its time through GEM messages, and SEMI E148 defines time synchronisation for the GEM clock. [Unverified: check the current E148 revision.]
- **Timestamps in data:** record timezone and source clock, not only the value, since later analytics (FDC, yield correlation) depends on consistent timing.

### Modernisation: OPC UA, MQTT, and Smart Manufacturing

SECS/GEM remains mandatory for most equipment sales, and some practitioners note that no OPC UA companion specification for the semiconductor industry had been available at the time they wrote, while equipment makers still have to comply with the existing SEMI standards. Modernisation therefore happens around SECS/GEM rather than in place of it: [linkedin](https://fr.linkedin.com/in/marcengel)

- **Bridging inside the tool:** a GEM interface software package can be connected to the tool's PLC through OPC UA. In one vendor example, a connector monitors OPC UA tag changes and invokes the matching GEM functions, with an XML file linking tags to GEM variables, alarms, collection events, and remote commands. This avoids rewriting control code. [cimetrix](https://www.cimetrix.com/blog/page/3)
- **OPC UA for new subsystems and non-semiconductor equipment:** companion specifications from other industries (robotics, machine vision, machine tools) are used for ancillary equipment.
- **MQTT and cloud analytics:** gateways publish selected variables and events to MQTT brokers for dashboards, predictive maintenance, and AI models, with the fab network isolated by a demilitarised zone.
- **Digital twins and virtual metrology:** these rely on EDA-style high-rate traces with consistent metadata (E164 and the equipment self description).

### Cybersecurity

Fabs are high-value targets, and tools carry embedded operating systems that cannot be patched freely. Core measures:

1. **Network segmentation:** a dedicated equipment network per tool (or tool group) behind a firewall, with only the required ports opened (HSMS and EDA endpoints).
2. **Authentication on EDA:** SEMI E132 provides client authentication and authorization for equipment data access.
3. **Equipment cybersecurity requirements:** SEMI has published standards on fab equipment cybersecurity (E187) and malware-free equipment integration (E188). [Unverified: verify numbering and revision.]
4. **Managed media and maintenance access:** controlled USB and laptop use, vendor remote access through a brokered, logged connection.
5. **Virtual patching and application allow-listing** where operating system patches are not allowed by the equipment vendor.
6. **IEC 62443 practices** (zones, conduits, security levels) for the broader factory network.

HSMS itself has no built-in authentication or encryption, so the network design must protect the link. Treat any host able to open an HSMS connection as able to command the tool.

### Design and Commissioning Example

**Example: connecting a new etch tool to the MES**

1. **Network:** assign a static IP and VLAN, open only the HSMS port (the active/passive roles and port come from the equipment manual) and the EDA endpoint if used.
2. **Communication test:** connect as the host, send Select and Linktest, then S1F13 and confirm the equipment reaches COMMUNICATING state. Check the T3 and T6 settings.
3. **Equipment model discovery:** load the equipment's SECS equipment data dictionary or manual, and map variable IDs (SVIDs), event IDs (CEIDs), alarm IDs (ALIDs), and remote commands into the EAP configuration.
4. **Data collection:** define the reports and event links for lot start and end, process step, and alarm events. Verify that every event arrives once and in order. Test spooling by dropping the link and checking replay.
5. **Control tests:** exercise remote commands (PP-SELECT, START, STOP, ABORT) in ON-LINE REMOTE state and verify rejection in LOCAL.
6. **GEM300 flows:** for each carrier scenario (normal, ID mismatch, slot map mismatch, abort), run the E87, E40, and E94 sequences.
7. **EDA:** define a data collection plan, measure the real data rate against the budget, and confirm clock alignment with the MES.
8. **Failure testing:** pull the cable, restart the host, power-cycle the equipment controller, and confirm the link, state models, and spooled data recover without manual intervention.

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Equipment never leaves NOT SELECTED | Both ends passive or both active, wrong device ID, firewall | Check roles, TCP connection, session ID, and Select.req/rsp in a packet capture |
| Link drops about every 5–10 s | Linktest missing or T6/T7 misconfigured, network loss | Check timers and Linktest interval, review switch and cable errors |
| S1F13 rejected or no S1F14 | Wrong communication state, equipment disabled | Check the equipment's communication state and its Establish Communications timeout |
| Event reports missing | Report not linked to event, event disabled, reports cleared on reconnect | Query linked reports, re-run S2F33/S2F35/S2F37 after each reconnect |
| Duplicate or out-of-order events | Spooling replay with no deduplication | Use system bytes, event timestamps, and a sequence field |
| Recipe download fails | Format mismatch, size limit, access state | Check ACKC/ACKA codes in replies and the control state |
| Carrier handoff stalls | E84 signal fault, optical misalignment, timer expiry | Check signal sequence on a logic analyser or equipment diagnostics |
| High EDA CPU or network use | Sampling rates too high, verbose payloads | Reduce rates, trigger on events, and use data collection plans per use case |
| Board transfer stuck in SMT line | Hermes lane or configuration mismatch, wrong IP or port | Check service descriptions, lane IDs, and heartbeat messages |

### Common Pitfalls

- **Assuming GEM compliance means identical behaviour:** GEM leaves many capabilities optional, and each tool's compliance statement defines what is actually implemented.
- **Not reapplying report links after reconnect:** some equipment clears event report configuration on communication loss.
- **Treating SECS/GEM as a data pipe:** high-rate sensor data belongs on EDA or a dedicated data path, not on S6F11 events.
- **Neglecting spooling and deduplication:** after an outage the host may receive a burst of old events and must handle ordering.
- **Mixing equipment and corporate traffic:** poor segmentation creates both security and latency problems.
- **Ignoring clock sources:** unsynchronised tool clocks make cross-tool analysis unreliable.
- **Bridging without a data dictionary:** variables mapped by ad hoc names become impossible to maintain across tools.
- **Overlooking E84 hardware and alignment:** many "network" faults on carrier handoff are mechanical or optical.

**Key Points**

- Semiconductor and electronics manufacturing depends on three layers: standardised factory-to-equipment protocols, material handoff interfaces, and intra-tool industrial networks.
- SECS/GEM is built from E4 (SECS-I), E5 (SECS-II), E30 (GEM), and E37 (HSMS over TCP/IP). SECS-II defines the messages and GEM defines how equipment must behave.
- GEM300 adds carrier, job, and substrate management (E39, E40, E87, E90, E94, E116, E157), with E84 parallel I/O for the physical carrier handoff.
- EDA (Interface A) addresses high-rate data collection with a self-describing equipment model, subscriptions, and authentication, so sizing calculations of sensor data volume matter.
- Inside tools, EtherCAT, CANopen, DeviceNet, and serial links dominate, with hardwired safety.
- Electronics assembly uses SMEMA, Hermes, and IPC-CFX, with IPC-1782 traceability.
- OPC UA and MQTT usually sit around SECS/GEM, bridging tool controllers and analytics, since equipment sales still require the SEMI interfaces.
- HSMS has no built-in security, so segmentation, E132 for EDA, and equipment cybersecurity standards are essential.

**Conclusion**

Communication in semiconductor and electronics manufacturing succeeds when each layer uses the right tool: hard real-time buses inside the equipment, SECS/GEM and GEM300 for control and events, EDA for high-rate data, and standard handoff interfaces for material movement. Engineers should treat the SEMI and IPC standards as contracts, verify each tool's actual compliance, quantify data volumes and timer settings, and design the network for recovery after outages as carefully as for normal operation. Modernisation with OPC UA, MQTT, and cloud analytics is best done through gateways and data dictionaries around the established interfaces.

**Related Topics**

- SEMI E5 SECS-II message catalogue and SMN XML notation (E173)
- GEM state models, spooling, and limits monitoring in depth
- GEM300 job and carrier management (E40, E87, E94) test scenarios
- EDA Interface A: equipment self description (E125) and data collection plans (E134)
- SEMI E84 and AMHS integration
- EtherCAT, CANopen, and SEMI E54 sensor/actuator networks in vacuum tools
- IPC-HERMES-9852 and IPC-2591 CFX implementation
- Fab cybersecurity with SEMI E187/E188, IEC 62443, and E132
- OPC UA information models and MQTT bridges for equipment data
- FDC, APC, and virtual metrology data pipelines