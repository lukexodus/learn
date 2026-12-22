## Reading Protocol Specifications and Timing Diagrams


### Overview

Industrial communication standards are precise, layered, normative documents. A specification defines what a compliant device must send, accept, and do, and when. Reading one efficiently is a skill of its own, because the same information appears in several forms: prose requirements, field tables, state machines, sequence charts, encoded examples and timing diagrams.

Terms used in this topic:

- **PDU** (Protocol Data Unit): the unit exchanged between peer entities of a layer, made of **PCI** (Protocol Control Information, the header and trailer fields) plus the **SDU** (Service Data Unit, the user data from the layer above).
- **Service primitive**: an abstract interaction across a layer boundary (request, indication, response, confirm). A confirmed service uses all four. An unconfirmed service uses request and indication only.
- **State machine**: the formal description of a protocol entity's behavior. It consists of states, events, conditions, actions and timers.
- **Timing diagram**: a graphical or tabular statement of when signals change, when frames are sent, and how long entities may wait.

A specification typically answers five questions:

1. **What is on the wire?** Frame formats, field encodings, byte and bit order.
2. **What is the contract between layers?** Services, primitives and parameters.
3. **How does an entity behave?** Procedures, state machines, error handling.
4. **When must things happen?** Timers, cycle times, bit timing, inter-frame gaps, response deadlines.
5. **What must a product implement?** Conformance classes, mandatory and optional features, profiles.

**Key Points**

- A specification is read in a deliberate order and cross-checked against captures or measurements. It is not read linearly like a textbook.
- The exact modal verb (*shall*, *should*, *may*) decides whether a statement is a requirement, a recommendation or an option.
- Bit numbering, byte order, units and measurement reference points are the most common sources of misreading.
- Figures and tables can disagree because of errata or editions. Always confirm the edition and consult its corrigenda.
- Vendor profiles and device description files restrict or extend a base standard, so the base specification alone does not always describe a real device.

---

### Specification Families and Where Information Lives

| Family | Typical documents | Notes |
| --- | --- | --- |
| **IEC 61158** (fieldbus, "Types") | Parts 1 (overview), 2 (physical layer), 3 (data link service), 4 (data link protocol), 5 (application service), 6 (application protocol). Part numbers carry a type suffix, for example -4-3 for Type 3 (PROFIBUS) data link protocol or -6-12 for Type 12 (EtherCAT) application protocol. | Strict service/protocol separation and formal state machines |
| **IEC 61784** | Communication profiles (CPF) and conformance classes | Selects options from 61158 for a named technology |
| **IEEE 802.3** | Ethernet MAC and PHY clauses | Frame format, inter-frame gap, electrical and PHY timing |
| **ISO 11898** | CAN data link and physical layers | Bit timing, arbitration, error handling |
| **CiA 301 and device profiles** | CANopen application layer, device profiles | Object dictionary, SDO, PDO, NMT |
| **ISO 15765-2** | Transport protocol over CAN (ISO-TP) | Frame types, flow control timers |
| **Modbus Organization** | Application Protocol Specification, Messaging on TCP/IP Implementation Guide, Modbus over Serial Line | Short documents with field tables and examples |
| **ODVA** | CIP volumes (common specification, EtherNet/IP adaptation) | Object model, EPATH, connection management |
| **PI (PROFIBUS and PROFINET International)** | Profile and protocol specifications, GSD/GSDML | Conformance classes, device descriptions |
| **ETG** | EtherCAT Technology Group documents (ETG.1000 series) | Frame processing, mailbox protocols, distributed clocks |
| **OPC Foundation / IEC 62541** | Multi-part OPC UA specification | Services, information model, transport mappings |
| **IEEE 1815 / IEC 60870-5** | DNP3, telecontrol companion standards | Layered link/transport/application definitions |
| **IEC 61850** | Substation communication parts | Information model, MMS mapping, GOOSE and Sampled Values mapping |
| **IETF RFCs** | TCP, UDP, IP, ARP, DHCP | ABNF grammars and header diagrams with bit 0 at the left |

Availability and licensing vary. Some documents are freely downloadable and others are paid or membership-only. Always record the **title, part, edition and date** of the document you are working from.

---

### Anatomy of a Specification Document

| Clause | Content | What to extract |
| --- | --- | --- |
| **Scope** | What the document covers and what it excludes | Boundaries of applicability |
| **Normative references** | Other standards that must be applied | Dependency list. A requirement may live in a referenced document |
| **Terms, definitions, abbreviations** | Formal vocabulary | Exact meanings, because everyday words are often redefined |
| **Conventions** | Notation, number formats, bit and byte order, diagram legend | Decoding rules for the rest of the document |
| **Overview or architecture** | Layer model, entities, relationships | Context, roles (client, server, master, slave, provider, consumer) |
| **Service definition** | Primitives, parameters, sequences | The interface contract between layers |
| **Protocol specification** | PDU encoding, procedures, state machines, timers | Wire behavior and error handling |
| **Physical or electrical clauses** | Signal levels, timing, connectors | Setup, hold, rise time, bit timing |
| **Conformance and profiles** | Mandatory and optional features, classes | What a product must implement |
| **Annexes** | Tables, examples, device description schemas, encodings | Worked examples to test your understanding. Check whether each annex is normative or informative |

```mermaid
flowchart TD
    A["Identify document, edition and errata"] --> B["Read scope, conformance and definitions"]
    B --> C["Build the architecture picture: layers, entities, SAPs"]
    C --> D["Study PDU formats: fields, encodings, byte order"]
    D --> E["Study services and primitives: parameters, sequences"]
    E --> F["Study state machines and timers"]
    F --> G["Extract timing parameters, units and reference points"]
    G --> H["Decode the annex examples by hand"]
    H --> I["Validate against a capture or a measurement"]
    I --> J{"Matches the specification?"}
    J -->|no| K["Check edition, errata, vendor profile and your own assumptions"]
    K --> D
    J -->|yes| L["Record requirements, deviations and open questions"]
```

---

### Normative Language

Standards use a controlled vocabulary. Under the ISO/IEC Directives, the key verbs are:

| Term | Meaning | Consequence |
| --- | --- | --- |
| **shall** / **shall not** | Requirement | Mandatory for conformance |
| **should** / **should not** | Recommendation | Deviations need justification |
| **may** | Permission (an allowed option) | Optional behavior |
| **can** / **cannot** | Possibility or capability | Statement of fact, not a requirement |

The IETF (RFC 2119) uses capitalized **MUST**, **SHOULD** and **MAY**, with similar meaning. A vendor guide may use "must" informally, so check whether the document defines its own convention.

Also distinguish **normative** content (conformance depends on it) from **informative** content (examples, notes, rationale). Notes and examples are informative unless the document says otherwise, but they are valuable for catching misreadings.

**Reserved fields.** A common rule is that reserved bits shall be transmitted as zero and shall be ignored on reception, so future editions can assign them. A receiver that rejects frames with unexpected reserved bits is usually non-conformant to that rule, and a transmitter that sets them breaks forward compatibility.

**Requirement extraction.** For a serious implementation, build a requirements table:

| ID | Clause | Text (paraphrased) | Keyword | Layer | Testable how? | Status |
| --- | --- | --- | --- | --- | --- | --- |
| R-014 | 5.3.2 | Responder answers within max station delay | shall | Data link | Capture timestamps | Done |
| R-015 | 5.3.4 | Unknown function code returns exception | shall | Application | Fuzz request | Open |

---

### Reading Notation

#### Number formats

| Notation | Meaning |
| --- | --- |
| `0x6B`, `6Bh`, `$6B` | Hexadecimal (the style is specific to each document) |
| `0110 1011b`, `0b01101011` | Binary, often with spaces for readability |
| `107`, `107d` | Decimal |
| `x`, `-`, `*` | Don't care or unused |
| `R`, `r`, `Res` | Reserved |
| `0..127` | Inclusive range |
| `r`, `w`, `r/w`, `rw1c` | Access type of a register bit (read-only, write-only, read/write, write-1-to-clear) |

#### Bit numbering and byte order

These conventions differ between standards and must be established before any field is decoded.

| Topic | Convention | Pitfall |
| --- | --- | --- |
| **Bit numbering within a byte** | Most tables number bits 7 (MSB) down to 0 (LSB). IETF diagrams number bit 0 as the leftmost, most significant bit. | The same "bit 0" can be opposite ends of the byte |
| **Transmission order of bits** | UART, RS-485 and Ethernet send the LSB of each byte first. CAN sends the identifier MSB first. | A logic-analyzer trace reads in a different order from a field table |
| **Byte order of multi-byte fields** | See table below | Silent errors, such as 107 read as 27392 |

| Protocol | Multi-byte field order |
| --- | --- |
| Modbus (registers, addresses, lengths) | Big-endian (high byte first) |
| TCP/IP headers, ARP | Big-endian (network byte order) |
| PROFINET RT frame header fields | Big-endian |
| CANopen (SDO, PDO values) | Little-endian |
| CIP and EtherNet/IP encapsulation | Little-endian |
| EtherCAT | Little-endian |
| OPC UA binary encoding | Little-endian |
| DNP3 (link-layer addresses, length) | Little-endian |
| IEC 60870-5-104 (multi-byte fields) | Little-endian |

Even within a big-endian protocol, **word order** for 32-bit values spread over two registers is device-specific (high word first or low word first). The standard seldom fixes it, so the device manual decides.

#### Encoding languages

| Language | Used for | Reading tip |
| --- | --- | --- |
| **ASN.1 with BER/PER** | MMS, SNMP, some IEC 61850 services | Read the type definition, then the encoding rules separately |
| **ABNF** | IETF protocol text grammars | Rules compose from the bottom up |
| **XML schemas** | Device descriptions (GSDML, ESI, IODD) | The schema defines allowed elements and attributes, and the text defines their meaning |
| **Tabular field lists** | Most fieldbus PDUs | Check size, value range, encoding and whether the field is conditional |

---

### Reading PDU Field Tables

A field table lists each field with its size, allowed values and meaning. Reading it well means answering for each field: *size, offset, encoding, range, conditional presence, and meaning of special values.*

**Example**

Modbus *Read Holding Registers* (function code `0x03`), as defined in the Modbus application protocol:

| Direction | Field | Size | Value or range |
| --- | --- | --- | --- |
| Request | Function code | 1 byte | `0x03` |
| Request | Starting address | 2 bytes | `0x0000` to `0xFFFF` |
| Request | Quantity of registers | 2 bytes | 1 to 125 (`0x7D`) |
| Response | Function code | 1 byte | `0x03` |
| Response | Byte count | 1 byte | 2 × N |
| Response | Register values | N × 2 bytes | Each 0x0000 to 0xFFFF |
| Exception | Function code | 1 byte | `0x83` (request code + `0x80`) |
| Exception | Exception code | 1 byte | `0x01` illegal function, `0x02` illegal data address, `0x03` illegal data value, `0x04` server device failure |

Over TCP the PDU is preceded by the 7-byte **MBAP header**: Transaction Identifier (2 bytes), Protocol Identifier (2 bytes, 0), Length (2 bytes, counting the Unit Identifier plus the PDU), Unit Identifier (1 byte).

Annotated decode of a request and its response:

| Bytes | Field | Value |
| --- | --- | --- |
| `00 01` | Transaction ID | 1 |
| `00 00` | Protocol ID | 0 |
| `00 06` | Length | 6 (unit ID 1 + function 1 + address 2 + quantity 2) |
| `01` | Unit ID | 1 |
| `03` | Function code | Read Holding Registers |
| `00 6B` | Starting address | 107 (documented as reference 40108, because references are one-based) |
| `00 03` | Quantity | 3 |

Response `00 01 00 00 00 09 01 03 06 02 2B 00 00 00 64`: Length 9 = unit ID 1 + function 1 + byte count 1 + 6 data bytes. The registers are `0x022B` = 555, `0x0000` = 0 and `0x0064` = 100.

**Conclusion (example)**: by decoding a documented example by hand, you verify both your understanding of the table and the arithmetic of derived fields such as Length and Byte count.

#### Bit-field tables

Command and status bytes pack several fields into one byte. CANopen's SDO *initiate download request* command byte is an example:

| Bits | Name | Meaning |
| --- | --- | --- |
| 7 to 5 | `ccs` | Client command specifier (1 = initiate download) |
| 4 | reserved | 0 |
| 3 to 2 | `n` | Number of bytes in the 4-byte data field that do **not** contain data (valid only if `e` = 1 and `s` = 1) |
| 1 | `e` | Expedited transfer |
| 0 | `s` | Data size indicated |

Command byte `0x2B` = `0010 1011b` gives `ccs` = 1, `n` = 2, `e` = 1, `s` = 1. The transfer is expedited with $4 - 2 = 2$ data bytes.

#### Derived and conditional fields

Look for these patterns, because they carry the most implementation bugs:

- **Length fields**: what exactly do they count (bytes after the field, the whole PDU, 16-bit words)?
- **Conditional fields**: present only when a flag is set or a type is selected.
- **Variable-length fields and padding**: alignment to 2, 4 or 8 bytes, and whether padding is counted in the length.
- **Checksums and CRCs**: the polynomial, initial value, reflection, coverage range and byte order of the result.
- **Counters and toggle bits**: wrap-around values and initial values.
- **Offsets**: zero-based or one-based, relative to which structure.

---

### Reading Service Definitions

Service definitions in the IEC 61158 style list the parameters of each primitive in a table with these codes:

- **M**: mandatory
- **U**: user option
- **C**: conditional
- **S**: selection (mutually exclusive alternatives)
- **(=)**: same value as in the preceding primitive
- **-**: not present

| Parameter | .request | .indication | .response | .confirm |
| --- | --- | --- | --- | --- |
| Argument | M | M(=) | - | - |
| Called address | M | M(=) | - | - |
| Calling address | U | M | - | - |
| Result(+) | - | - | S | S(=) |
| Value | - | - | M | M(=) |
| Result(-) | - | - | S | S(=) |
| Error code | - | - | M | M(=) |

Reading rules:

- The table describes **what information crosses a layer boundary**, not the bytes on the wire. The protocol part of the standard maps parameters into PCI fields.
- Check whether a *confirm* is **peer-confirmed** (produced after the remote user answered) or **provider-confirmed** (produced locally once the request was accepted). The text of the service definition states which.
- Search for *provider-initiated* indications (link loss, abort). They have no preceding request and are easy to overlook.

---

### Reading State Machines and Procedures

Protocol behavior is described with state tables, state diagrams (UML or SDL) or numbered procedural text.

A state-table row has the form: **current state / event and condition → actions / next state**.

**Example**: a client transaction machine for a confirmed request with response timer $T_{resp}$ and retry limit $R$:

| Current state | Event and condition | Actions | Next state |
| --- | --- | --- | --- |
| IDLE | Request primitive from user and resources available | Build PDU, send, start $T_{resp}$, retries = 0 | WAIT_RSP |
| WAIT_RSP | Valid PDU received and transaction ID matches | Stop timer, confirm(+) to user | IDLE |
| WAIT_RSP | PDU received and transaction ID differs | Discard silently | WAIT_RSP |
| WAIT_RSP | Exception PDU received | Stop timer, confirm(-) with code | IDLE |
| WAIT_RSP | $T_{resp}$ expires and retries < $R$ | Resend, restart timer, retries + 1 | WAIT_RSP |
| WAIT_RSP | $T_{resp}$ expires and retries = $R$ | Confirm(-) with timeout | IDLE |

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> WAIT_RSP: REQ.request then send PDU and start T_resp
    WAIT_RSP --> IDLE: Valid response then stop timer and CNF positive
    WAIT_RSP --> IDLE: Exception PDU then stop timer and CNF negative
    WAIT_RSP --> WAIT_RSP: Timer expired with retries left then resend
    WAIT_RSP --> IDLE: Timer expired with no retries left then CNF timeout
    WAIT_RSP --> WAIT_RSP: Mismatched transaction ID then discard
```

How to read state machines critically:

1. **Check completeness.** For each state, is every possible event handled? Unlisted events usually mean *ignore* or *error*. The text often says which.
2. **Find the timers.** Each start and stop must be paired, and expiry must have a defined action.
3. **Find the error exits.** The failure paths (abort, reset, re-initialization) are where implementations differ.
4. **Distinguish local from peer-visible effects.** An action such as "discard" produces no wire traffic, whereas "send abort" does.
5. **Look for concurrency rules.** How many requests may be outstanding, and are they matched by ID or order?

#### Message sequence charts with timers

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: Request 1 (start T_resp = 200 ms)
    Note over S: Processing time up to 50 ms
    S-->>C: Response 1 (stop T_resp)
    C->>S: Request 2 (start T_resp)
    S--xC: Response 2 lost
    Note over C: T_resp expires, retry 1 of 2
    C->>S: Request 2 repeated with same transaction ID
    S-->>C: Response 2
```

In a sequence chart, read the vertical axis as time, check which side starts and stops each timer, and note which messages are optional (dashed or bracketed in many standards).

---

### Reading Timing Diagrams

#### Types of timing information

| Type | Shows | Industrial examples |
| --- | --- | --- |
| **Signal (waveform) timing** | Voltage levels versus time with setup, hold and delay annotations | Clocked interfaces, RS-485 driver enable, transceiver propagation delay |
| **Frame and bit timing** | How bit time is divided or how frames are delimited | UART character frame, CAN bit segments, Ethernet preamble and inter-frame gap |
| **Message sequence with time annotations** | Request, response and deadlines | Response timeout, token rotation, slot time |
| **Cyclic scheduling diagrams** | Periodic slots, phases and gates | PROFINET send clock and reduction ratio, TSN gate control (IEEE 802.1Qbv), EtherCAT distributed clocks |
| **State and timer diagrams** | Timer start, stop and expiry in state machines | Watchdog, retry, reassembly timers |

#### Conventions in waveform diagrams

| Visual element | Usual meaning |
| --- | --- |
| Horizontal level (high or low) | Logic state, stable |
| Slanted edge | Transition (rise or fall time is finite) |
| Two lines crossing (bus style) | Multi-bit signal changing value |
| Hatched or shaded region | Don't care, undefined or invalid data |
| Middle level or dashed line | High impedance or not driven |
| Double-headed arrow with a symbol | A timing parameter measured between the arrow's two edges |
| Break marks (`//` or a wavy line) | Time compressed or omitted |
| "Not to scale" note | Dimensions are illustrative. Take values from the parameter table |

Reading rules:

- **Reference points matter.** Delays are normally measured between the **50% points** of the transitions, rise and fall times between the **10% and 90%** points (some specifications use 20% to 80%). Voltage thresholds such as $V_{IH}$ and $V_{IL}$ define where a logic level is recognized. For RS-485 receivers, the specified differential input threshold is typically ±200 mV.
- **The parameter table beats the picture.** A diagram is often an illustration. Many documents state that tables and text govern in a conflict [Inference: this is common but not universal, so check the document's own precedence statement].
- **Direction of the requirement.** A *transmitter* limit bounds what the device may produce. A *receiver* limit bounds what the device must tolerate. A conforming receiver must tolerate whatever a conforming transmitter can produce, with margin.
- **Min, typ, max.** Min and max are guaranteed limits. Typ is a statistical description with no guarantee. Design for worst case, which means using max for deadlines and setup analysis and min for hold analysis and race conditions.
- **Edge relationships.** Establish which edge launches data and which edge captures it.

#### Common timing parameter symbols

| Symbol | Meaning |
| --- | --- |
| $t_r$, $t_f$ | Rise and fall time |
| $t_{pd}$ | Propagation delay (input edge to output edge) |
| $t_{co}$ | Clock-to-output delay |
| $t_{su}$ | Setup time (data stable **before** the capturing edge) |
| $t_h$ | Hold time (data stable **after** the capturing edge) |
| $t_w$ | Pulse width |
| $t_{bit}$ | Bit time, $1/\text{baud rate}$ |
| $T_{cycle}$ | Cycle time of cyclic communication |
| $t_{jit}$ | Jitter, deviation from ideal timing |
| $t_{sk}$ | Skew between two signals or paths |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" role="img" aria-labelledby="t6 d6">
<title id="t6">Setup and Hold Timing Diagram (svg_diagram)</title>
<desc id="d6">A clock signal and a data bus. Data launched by a rising edge changes after the clock-to-output delay. A forbidden window around the next rising edge spans the setup time before the edge and the hold time after it. Data must not change inside this window.</desc>
<rect width="900" height="400" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Setup and Hold Timing Diagram (svg_diagram)</text>
<rect x="300" y="150" width="90" height="125" fill="#fdecea" stroke="#cc0000" stroke-dasharray="4,3" />
<text x="345" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#cc0000">no data change</text>
<text x="20" y="115" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">CLK</text>
<polyline points="60,130 200,130 200,90 280,90 280,130 360,130 360,90 440,90 440,130 520,130 520,90 600,90 600,130 680,130 680,90 760,90 760,130 840,130" fill="none" stroke="#1a56a0" stroke-width="2" />
<text x="20" y="235" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">DATA</text>
<path d="M60,210 L215,210 M245,210 L400,210 M430,210 L560,210 M590,210 L720,210 M750,210 L840,210" fill="none" stroke="#2e7d32" stroke-width="2" />
<path d="M60,250 L215,250 M245,250 L400,250 M430,250 L560,250 M590,250 L720,250 M750,250 L840,250" fill="none" stroke="#2e7d32" stroke-width="2" />
<path d="M215,210 L245,250 M215,250 L245,210 M400,210 L430,250 M400,250 L430,210 M560,210 L590,250 M560,250 L590,210 M720,210 L750,250 M720,250 L750,210" fill="none" stroke="#2e7d32" stroke-width="2" />
<text x="137" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">prev</text>
<text x="322" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D0</text>
<text x="495" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D1</text>
<text x="655" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D2</text>
<text x="795" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D3</text>
<line x1="200" y1="135" x2="200" y2="300" stroke="#999999" stroke-dasharray="3,3" />
<line x1="245" y1="255" x2="245" y2="300" stroke="#999999" stroke-dasharray="3,3" />
<line x1="360" y1="135" x2="360" y2="275" stroke="#999999" stroke-dasharray="3,3" />
<text x="200" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">launch edge</text>
<text x="360" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">capture edge</text>
<line x1="200" y1="292" x2="245" y2="292" stroke="#333333" marker-start="url(#a6)" marker-end="url(#a6)" />
<text x="222" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">t_co</text>
<line x1="300" y1="175" x2="360" y2="175" stroke="#333333" marker-start="url(#a6)" marker-end="url(#a6)" />
<text x="330" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">t_su</text>
<line x1="360" y1="175" x2="390" y2="175" stroke="#333333" marker-start="url(#a6)" marker-end="url(#a6)" />
<text x="377" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">t_h</text>
<text x="450" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Data launched at one edge settles after t_co and must be stable from t_su before the capture edge until t_h after it.</text>
<text x="450" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Setup margin uses maximum delays. Hold margin uses minimum delays. Values are illustrative and not to scale.</text>
</svg>

#### Setup and hold margin analysis

For a synchronous transfer with clock period $T$, the two checks are:

$$M_{\text{setup}} = T - t_{co,\max} - t_{pd,\max} - t_{su}$$



$$M_{\text{hold}} = t_{co,\min} + t_{pd,\min} - t_{h}$$

Both margins must be positive. A negative **setup** margin can be repaired by lowering the clock rate. A negative **hold** margin cannot, because it does not depend on $T$, and it requires added delay or a different launch/capture arrangement.

**Example**: $T = 20$ ns (50 MHz), $t_{co,\max} = 8$ ns, $t_{co,\min} = 2$ ns, $t_{pd,\max} = 3$ ns, $t_{pd,\min} = 1$ ns, $t_{su} = 5$ ns, $t_h = 2$ ns.

- $M_{\text{setup}} = 20 - 8 - 3 - 5 = 4$ ns
- $M_{\text{hold}} = 2 + 1 - 2 = 1$ ns

Both are positive. The hold margin is thin, which is a reason to review the minimum-delay assumptions.

---

### Worked Timing Examples from Industrial Standards

#### Serial character frame (Modbus RTU)

Modbus RTU uses 11-bit characters (1 start, 8 data LSB first, 1 parity, 1 stop, or 2 stop bits with no parity). A byte is sent least significant bit first. The example below shows `0x03` with even parity (two bits set, so the parity bit is 0):

```text
bit :  idl S   D0  D1  D2  D3  D4  D5  D6  D7  P   Stp idl
value: 1   0   1   1   0   0   0   0   0   0   0   1   1
wave : ^^^^____^^^^^^^^____________________________^^^^^^^^
```

Each bit lasts $t_{bit} = 1/\text{baud}$ and a character lasts $t_{char} = 11\,t_{bit}$. The standard defines two silent intervals:

| Interval | Meaning | $\le$ 19200 bit/s | > 19200 bit/s |
| --- | --- | --- | --- |
| $t_{1.5}$ | Maximum gap between characters inside a frame | $1.5\,t_{char}$ | 750 µs fixed |
| $t_{3.5}$ | Minimum silence that marks the end of a frame | $3.5\,t_{char}$ | 1750 µs fixed |

At 9600 bit/s: $t_{char} = 11/9600 = 1.146$ ms, $t_{1.5} = 1.719$ ms, $t_{3.5} = 4.01$ ms.

The time to transmit an $N$-byte frame is $N\,t_{char}$. An 8-byte request therefore takes about 9.2 ms at 9600 bit/s, plus the $t_{3.5}$ silence.

#### CAN bit timing

A CAN bit is divided into time quanta ($t_q$) and four segments:

| Segment | Purpose |
| --- | --- |
| **Sync_Seg** (1 $t_q$) | Edges are expected here, used for synchronization |
| **Prop_Seg** | Compensates the physical propagation delay (bus and transceivers) |
| **Phase_Seg1** | May be lengthened during resynchronization |
| **Phase_Seg2** | May be shortened during resynchronization |

The **sample point** lies at the end of Phase_Seg1. The **SJW** (synchronization jump width) limits how far resynchronization may adjust the segments.

$$t_q = \frac{BRP}{f_{clk}}, \qquad
t_{bit} = (1 + N_{Prop} + N_{PS1} + N_{PS2})\,t_q$$



$$\text{sample point} = \frac{1 + N_{Prop} + N_{PS1}}{1 + N_{Prop} + N_{PS1} + N_{PS2}}$$

Many controllers combine Prop_Seg and Phase_Seg1 into one register field (often called TSEG1).

A simplified constraint on the propagation segment is $N_{Prop}\,t_q \gtrsim 2\,(t_{bus} + t_{trx})$, the round-trip delay including transceiver delays [Inference: simplified form. ISO 11898 and controller documentation give the full constraints including oscillator tolerance].

**Example**: $f_{clk} = 16$ MHz, $BRP = 2$, TSEG1 = 13 and TSEG2 = 2:

- $t_q = 2/16\,\text{MHz} = 125$ ns
- Bits per $t_q$ count: $1 + 13 + 2 = 16$, so $t_{bit} = 2\ \mu s$ and the bit rate is 500 kbit/s
- Sample point $= 14/16 = 87.5\%$

The same 500 kbit/s with TSEG1 = 11 and TSEG2 = 4 gives a 75% sample point. Application profiles (for example CANopen) recommend specific sample points per bit rate, so use the profile's recommendation and not just any combination that gives the right rate.

#### CAN frame duration

A classical CAN standard data frame with $n$ data bytes has 44 frame bits plus $8n$ data bits and a 3-bit intermission, which is $47 + 8n$ bit times. Bit stuffing inserts an extra bit after five identical bits, and the worst-case number of stuff bits is $\lfloor (34 + 8n - 1)/4 \rfloor$.

For $n = 8$: nominal 111 bits and worst case $111 + 24 = 135$ bits. At 500 kbit/s these are 222 µs and 270 µs.

#### Ethernet frame timing

Ethernet adds an 8-byte preamble and start-of-frame delimiter, and a 12-byte minimum inter-frame gap (96 bit times), around the frame (64 to 1518 bytes without a VLAN tag). The wire time of a frame of $L$ bytes at rate $R$ is:

$$T_{\text{frame}} = \frac{8\,(L + 8 + 12)}{R}$$

| Rate | 64-byte frame | Max frames/s (64 B) | 1518-byte frame |
| --- | --- | --- | --- |
| 100 Mbit/s | 6.72 µs | 148,809 | 123.04 µs |
| 1 Gbit/s | 0.672 µs | 1,488,095 | 12.30 µs |

This is the reason a single maximum-size frame already blocks a 100 Mbit/s link for about 123 µs, which matters for real-time traffic.

#### Cyclic communication parameters

Cyclic protocols express timing as a base unit multiplied by integers. Read the units carefully.

- **PROFINET IO**: the send clock is $T_{SC} = SCF \times 31.25\ \mu s$ ($SCF$ = send clock factor), and the update time is $T_{upd} = RR \times T_{SC}$ ($RR$ = reduction ratio). With $SCF = 32$ and $RR = 8$: $T_{SC} = 1$ ms and $T_{upd} = 8$ ms. The data hold (watchdog) time is the watchdog factor times $T_{upd}$.
- **CIP implicit I/O**: the Requested Packet Interval (RPI) is expressed in microseconds, and the connection timeout is RPI times a timeout multiplier.
- **IEEE 802.1Qbv (TSN)**: a gate control list holds entries of (time interval, gate-state bitmask per traffic class) and repeats every cycle time. Read the table as a looping schedule.
- **PROFIBUS**: timing parameters are expressed in **bit times** ($t_{bit}$), for example the maximum station delay of responder and the slot time. Convert with $T = n \cdot t_{bit}$. For illustration, 150 $t_{bit}$ at 1.5 Mbit/s is $150 \times 0.667\ \mu s = 100\ \mu s$. The exact parameter values per baud rate must be taken from the standard edition in use.

---

### From Specification to Implementation and Verification

#### Conformance documents

- **PICS** (Protocol Implementation Conformance Statement): a vendor's declaration of which mandatory and optional features are implemented.
- **PIXIT** (Protocol Implementation eXtra Information for Testing): additional implementation details a test laboratory needs. Both concepts come from the ISO/IEC 9646 conformance testing methodology.
- **Conformance classes and profiles**: named subsets (for example PROFINET conformance classes, CANopen device profiles such as those in the CiA 4xx series) that fix which features and performance levels apply.
- **Device description files**: GSDML (PROFINET), EDS (CIP and CANopen), ESI (EtherCAT) and IODD (IO-Link) describe a device's parameters, modules and capabilities in a machine-readable form. They are part of the specification chain for a given product.

#### Validating your reading

| Technique | What it confirms |
| --- | --- |
| Hand-decode every annex example | Field sizes, offsets, byte order, derived lengths |
| Capture traffic (protocol analyzer with a dissector, CAN logger) and compare to the PDU tables | Real devices follow your reading |
| Oscilloscope or logic analyzer with serial decode | Bit timing, character framing, inter-frame gaps, driver enable timing |
| Timestamp analysis on captures | Response times, cycle jitter, watchdog margins |
| Run a conformance or interoperability test suite | Behavior in corner cases |
| Fault injection (loss, delay, duplicates, malformed PDUs) | State machine error paths |

Measure at the **reference point the specification defines** (for example, at the connector, or at the MAC interface). A timestamp taken in application software includes stack and scheduling delay and does not show the wire timing.

---

### Implementation Example

The Python program below applies the specification-reading rules from this topic: it decodes a Modbus TCP frame with the documented big-endian field table and validates the Length field, extracts the bit fields of a CANopen SDO command byte, and evaluates Modbus RTU, CAN, Ethernet and setup/hold timing formulas.

**Example**

```python
"""Decode spec-defined fields and evaluate spec-defined timing."""
import struct


# ---- 1. Byte-oriented PDU decoding (Modbus TCP: multi-byte fields big-endian) ----
def decode_modbus_tcp(frame: bytes, is_response: bool) -> dict:
    if len(frame) < 8:
        raise ValueError("shorter than MBAP header (7 bytes) plus function code")
    tid, pid, length, unit = struct.unpack(">HHHB", frame[:7])
    if pid != 0:
        raise ValueError(f"protocol identifier {pid} is not 0")
    if length != len(frame) - 6:                    # Length counts Unit ID + PDU
        raise ValueError(f"length field {length} != {len(frame) - 6} bytes that follow it")
    fc, body = frame[7], frame[8:]
    out = {"transaction": tid, "unit": unit, "function": f"0x{fc & 0x7F:02X}"}
    if fc & 0x80:                                   # exception response: bit 7 set
        out["exception_code"] = body[0]
    elif fc == 0x03 and not is_response:
        out["start_address"], out["quantity"] = struct.unpack(">HH", body)
    elif fc == 0x03:
        count = body[0]
        out["registers"] = list(struct.unpack(f">{count // 2}H", body[1:1 + count]))
    return out


REQ = bytes.fromhex("00 01 00 00 00 06 01 03 00 6B 00 03")
RSP = bytes.fromhex("00 01 00 00 00 09 01 03 06 02 2B 00 00 00 64")
EXC = bytes.fromhex("00 01 00 00 00 03 01 83 02")
print(decode_modbus_tcp(REQ, is_response=False))
print(decode_modbus_tcp(RSP, is_response=True))
print(decode_modbus_tcp(EXC, is_response=True))
try:
    decode_modbus_tcp(bytes.fromhex("00 01 00 00 00 07 01 03 00 6B 00 03"), False)
except ValueError as exc:
    print("rejected:", exc)

# ---- 2. Byte-order pitfall ------------------------------------------------------
raw = bytes.fromhex("00 6B")
print("big-endian:", int.from_bytes(raw, "big"), " little-endian:", int.from_bytes(raw, "little"))


# ---- 3. Bit-field table extraction (CANopen SDO initiate download request) ------
def extract_fields(value: int, table) -> dict:
    return {name: (value >> lsb) & ((1 << width) - 1) for name, lsb, width in table}


SDO_INIT_DOWNLOAD_REQ = [("ccs", 5, 3), ("reserved", 4, 1), ("n", 2, 2), ("e", 1, 1), ("s", 0, 1)]
fields = extract_fields(0x2B, SDO_INIT_DOWNLOAD_REQ)
size = 4 - fields["n"] if fields["e"] and fields["s"] else None
print(fields, "-> data bytes:", size)


# ---- 4. Modbus RTU character and silent-interval timing -------------------------
def modbus_rtu_timing(baud: int, bits_per_char: int = 11):
    t_char = bits_per_char / baud
    if baud > 19200:
        return t_char, 750e-6, 1750e-6              # fixed values above 19200 bit/s
    return t_char, 1.5 * t_char, 3.5 * t_char


print("Modbus RTU timing (11-bit characters):")
for baud in (9600, 19200, 38400):
    tc, t15, t35 = modbus_rtu_timing(baud)
    print(f"  {baud:5d} bit/s: char={tc * 1e6:5.0f} us  t1.5={t15 * 1e6:5.0f} us  t3.5={t35 * 1e6:5.0f} us")


# ---- 5. CAN bit timing ------------------------------------------------------------
def can_bit_timing(f_clk_hz, brp, tseg1, tseg2, sync=1):
    tq = brp / f_clk_hz
    n = sync + tseg1 + tseg2
    return tq, n, 1 / (n * tq), 100 * (sync + tseg1) / n


for tseg1, tseg2 in ((13, 2), (11, 4)):
    tq, n, rate, sp = can_bit_timing(16e6, 2, tseg1, tseg2)
    print(f"TSEG1={tseg1}, TSEG2={tseg2}: tq={tq * 1e9:.0f} ns, {n} tq/bit, "
          f"{rate / 1e3:.0f} kbit/s, sample point {sp:.1f} %")


# ---- 6. Ethernet frame timing and CAN frame duration ------------------------------
def ethernet_bits(frame_bytes: int) -> int:
    return (8 + frame_bytes + 12) * 8               # preamble+SFD, frame, inter-frame gap


for rate in (100e6, 1000e6):
    b_min, b_max = ethernet_bits(64), ethernet_bits(1518)
    print(f"{rate / 1e6:.0f} Mbit/s: 64-byte frame {b_min / rate * 1e6:.2f} us -> "
          f"{int(rate / b_min):,} frames/s; 1518-byte frame {b_max / rate * 1e6:.2f} us")


def can_frame_bits(n_bytes: int, worst_case: bool = False) -> int:
    bits = 47 + 8 * n_bytes                         # 44 frame bits + 3-bit intermission
    return bits + (34 + 8 * n_bytes - 1) // 4 if worst_case else bits


nom, wc = can_frame_bits(8), can_frame_bits(8, True)
print(f"CAN 8 data bytes at 500 kbit/s: nominal {nom} bits = {nom / 500e3 * 1e6:.0f} us, "
      f"worst case {wc} bits = {wc / 500e3 * 1e6:.0f} us")


# ---- 7. Setup and hold margins ----------------------------------------------------
def setup_hold_margins(t_clk, t_co_max, t_co_min, t_pd_max, t_pd_min, t_su, t_h):
    return t_clk - t_co_max - t_pd_max - t_su, t_co_min + t_pd_min - t_h


s, h = setup_hold_margins(20.0, 8.0, 2.0, 3.0, 1.0, 5.0, 2.0)
print(f"50 MHz interface: setup margin = {s:.1f} ns, hold margin = {h:.1f} ns")
```

**Output**

```text
{'transaction': 1, 'unit': 1, 'function': '0x03', 'start_address': 107, 'quantity': 3}
{'transaction': 1, 'unit': 1, 'function': '0x03', 'registers': [555, 0, 100]}
{'transaction': 1, 'unit': 1, 'function': '0x03', 'exception_code': 2}
rejected: length field 7 != 6 bytes that follow it
big-endian: 107  little-endian: 27392
{'ccs': 1, 'reserved': 0, 'n': 2, 'e': 1, 's': 1} -> data bytes: 2
Modbus RTU timing (11-bit characters):
   9600 bit/s: char= 1146 us  t1.5= 1719 us  t3.5= 4010 us
  19200 bit/s: char=  573 us  t1.5=  859 us  t3.5= 2005 us
  38400 bit/s: char=  286 us  t1.5=  750 us  t3.5= 1750 us
TSEG1=13, TSEG2=2: tq=125 ns, 16 tq/bit, 500 kbit/s, sample point 87.5 %
TSEG1=11, TSEG2=4: tq=125 ns, 16 tq/bit, 500 kbit/s, sample point 75.0 %
100 Mbit/s: 64-byte frame 6.72 us -> 148,809 frames/s; 1518-byte frame 123.04 us
1000 Mbit/s: 64-byte frame 0.67 us -> 1,488,095 frames/s; 1518-byte frame 12.30 us
CAN 8 data bytes at 500 kbit/s: nominal 111 bits = 222 us, worst case 135 bits = 270 us
50 MHz interface: setup margin = 4.0 ns, hold margin = 1.0 ns
```

**Key Points (code)**

- The decoder validates the derived Length field against the actual frame size. Cross-checking derived fields is the cheapest way to catch a misread table.
- The same two bytes decode to 107 or 27392 depending on byte order, which is why the byte-order convention must be established first.
- A bit-field table is implemented as data (name, LSB position, width), so it can be checked against the specification line by line.
- Two different CAN bit-segment splits give the same bit rate and different sample points, so the bit rate alone does not define a valid configuration.

---

### Practical Reading Guidelines

1. **Start from the edition.** Record the document number, part, edition and date. Search for corrigenda and amendments.
2. **Read conventions before content.** Bit order, byte order, number formats and diagram legends are defined once and used everywhere.
3. **Decode every example by hand.** If your decode does not match the annex, your reading is wrong (or the example has an erratum).
4. **Build a field-level model of each PDU** (name, offset, size, encoding, range, condition). Implement it as data tables where possible.
5. **Track normative keywords.** Highlight *shall* statements and map each to a test.
6. **Follow every timer.** For each timer note its start event, stop event, expiry action, unit and default value.
7. **Normalize units early.** Convert bit times, character times, time quanta, ticks and base-unit multiples into one unit (nanoseconds or microseconds), and keep the original in a comment.
8. **Compute worst-case budgets.** Use max values for deadlines, min values for hold and race checks, and combine contributions explicitly.
9. **Separate base standard from profile and device.** Read the profile or device description for restrictions, defaults and vendor extensions.
10. **Record deviations and open questions** with the clause number so that they can be resolved with the standards body, the vendor or a test.

Behavior in real products varies with device firmware, standard edition and profile, so confirm critical points by measurement.

---

### Common Pitfalls

- **Wrong edition or missing errata.** A figure fixed in a corrigendum is still wrong in an older printing.
- **Byte order assumed from a different protocol.** Mixing big-endian and little-endian protocols in one gateway is a classic source of errors.
- **Bit numbering mixed up.** "Bit 0" is the LSB in most register tables and the leftmost (MSB) bit in IETF diagrams.
- **Zero-based versus one-based addresses.** Modbus reference numbers (40001) differ from PDU addresses (0).
- **Length fields misread.** Check whether the field counts only the following bytes, the whole PDU, 16-bit words or 32-bit words, and whether padding is included.
- **Units confused.** Milliseconds versus microseconds, bit times versus seconds, "ticks" with an unstated base.
- **Using typical values as limits.** Only min and max carry guarantees.
- **Reading a diagram as exact.** A "not to scale" waveform is illustrative, and the parameter table is the source of numbers.
- **Receiver and transmitter limits swapped.** A transmitter's output limits must fit inside the receiver's tolerance.
- **Ignoring informative versus normative status.** Implementing a note as a requirement, or ignoring a requirement hidden in a note.
- **Ignoring reserved-field rules.** Rejecting frames with non-zero reserved bits breaks forward compatibility.
- **Measuring at the wrong reference point.** Software timestamps do not show wire timing.
- **Treating the base standard as the product.** The profile, conformance class and device description define what a real device does.

---

### Practice Problems

1. **Byte order.** A 16-bit value `0x1234` is transmitted by (a) Modbus and (b) a CANopen SDO. Give the byte sequence on the wire for each.

   *Answer:* (a) `12 34` (big-endian). (b) `34 12` (little-endian).
2. **Bit fields.** Decode the CANopen SDO *initiate upload response* command byte `0x4F` using the layout `ccs` (bits 7 to 5), reserved (bit 4), `n` (bits 3 to 2), `e` (bit 1), `s` (bit 0).

   *Answer:* `0x4F` = `0100 1111b`. `ccs` = 2 (upload response), `n` = 3, `e` = 1, `s` = 1. The transfer is expedited with $4 - 3 = 1$ data byte.
3. **Length field.** A Modbus TCP request has Unit ID, function code `0x10` (Write Multiple Registers), address (2 bytes), quantity (2 bytes), byte count (1 byte) and 4 registers. What is the MBAP Length value?

   *Answer:* Length counts the Unit ID and the PDU: $1 + (1 + 2 + 2 + 1 + 8) = 15$.
4. **Modbus RTU timing.** For 19200 bit/s with 11-bit characters, compute $t_{char}$, $t_{1.5}$ and $t_{3.5}$.

   *Answer:* $t_{char} = 11/19200 \approx 572.9\ \mu s$, $t_{1.5} \approx 859\ \mu s$, $t_{3.5} \approx 2005\ \mu s$ (19200 bit/s is not above the threshold, so the proportional rule applies).
5. **CAN bit timing.** A controller has $f_{clk} = 8$ MHz. You need 250 kbit/s with 16 time quanta per bit and an 87.5% sample point. Find $BRP$, $t_q$ and the segment lengths.

   *Answer:* $t_q = 1/(250\,000 \times 16) = 250$ ns, so $BRP = 250\ \text{ns} \times 8\ \text{MHz} = 2$. Sync_Seg = 1 and TSEG1 = 13 (Prop_Seg + Phase_Seg1), so the sample point is $14/16 = 87.5\%$. TSEG2 = 2.
6. **Setup and hold.** $T = 10$ ns, $t_{co,\max} = 4$ ns, $t_{co,\min} = 1$ ns, $t_{pd,\max} = 2.5$ ns, $t_{pd,\min} = 0.5$ ns, $t_{su} = 3$ ns, $t_h = 1.5$ ns. Compute both margins and comment.

   *Answer:* $M_{\text{setup}} = 10 - 4 - 2.5 - 3 = 0.5$ ns. $M_{\text{hold}} = 1 + 0.5 - 1.5 = 0$ ns. The setup margin is very small and the hold margin is zero, so the design has no safety margin. Hold cannot be improved by lowering the clock rate, and it needs added delay or a different arrangement.
7. **Cyclic timing.** A PROFINET connection uses $SCF = 16$ and $RR = 4$. Compute the send clock and the update time.

   *Answer:* $T_{SC} = 16 \times 31.25\ \mu s = 500\ \mu s$. $T_{upd} = 4 \times 500\ \mu s = 2$ ms.
8. **Frame rate.** What is the maximum number of 64-byte frames per second on a 1 Gbit/s Ethernet link, counting preamble and inter-frame gap?

   *Answer:* Wire bits per frame $= (64 + 8 + 12) \times 8 = 672$, so $10^9 / 672 \approx 1\,488\,095$ frames per second.
9. **CAN worst case.** What is the worst-case duration (including stuff bits and intermission) of a classical CAN standard frame with 4 data bytes at 1 Mbit/s?

   *Answer:* Nominal $47 + 32 = 79$ bits. Stuff bits $\lfloor (34 + 32 - 1)/4 \rfloor = \lfloor 65/4 \rfloor = 16$. Total 95 bits, which is 95 µs at 1 Mbit/s.
10. **Normative language.** Classify each statement: (a) "The receiver shall ignore reserved bits." (b) "A device should respond within 10 ms." (c) "An implementation may support block transfers."

    *Answer:* (a) mandatory requirement, (b) recommendation, (c) optional capability.

---

**Conclusion**

Reading protocol specifications and timing diagrams is a systematic activity. Establish the edition and conventions, then build up from definitions and architecture through PDU tables, services and state machines to timing parameters. Treat normative keywords as the boundary between requirements, recommendations and options, and treat bit order, byte order, units and measurement reference points as the main sources of silent error. Decode the document's own examples by hand, compute timing budgets from min and max values rather than typical figures, and validate your reading against captures or measurements of real devices. The base standard, the profile and the device description together define what a product actually does, so each must be consulted when behavior matters.

**Related Topics**

- Protocol data units, encapsulation and service primitives
- Cyclic versus acyclic communication and real-time scheduling
- Timeouts, retries and watchdogs
- Bit timing, synchronization and clock tolerance in CAN and serial links
- Ethernet physical layer timing, inter-frame gap and TSN (IEEE 802.1Qbv, 802.1Qbu)
- Device description files: GSDML, EDS, ESI and IODD
- Conformance testing (ISO/IEC 9646), PICS and PIXIT
- Protocol analyzers, dissectors, logic analyzers and oscilloscope serial decoding
- Formal specification methods: SDL, UML state charts and ASN.1
- Interoperability, profiles and certification programs