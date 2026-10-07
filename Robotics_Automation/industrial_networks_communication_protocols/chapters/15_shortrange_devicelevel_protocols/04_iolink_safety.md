## IO-Link Safety


IO-Link Safety is the functional safety extension of IO-Link. It adds a **Safety Communication Layer (SCL)** on top of the existing Master and Device stacks, so that safety-related data can travel over the same 3-wire point-to-point link as ordinary IO-Link data. A Master with this layer is an **FS-Master**, and a Device with it is an **FS-Device**. IO-Link Safety is described as an extension that puts an additional safety layer on top of both the Master and the Device sides, and the concept was approved by TÜV SÜD (the community's system description). [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

> Bit-level SPDU layouts, CRC polynomials, state-machine details and parameter encodings are defined in the IO-Link Safety System Extensions specification and vary by version (V1.0, V1.1, V1.1.3, V1.1.4 and later). This reference explains the architecture and mechanisms and does not replace the specification, a safety manual or an assessment by a notified body. Behavior may vary by product.

**Prerequisite refresher** (concepts this topic builds on):

- **IO-Link (IEC 61131-9, SDCI)** is a point-to-point serial link between one Master port and one Device. It exchanges cyclic Process Data (PD, up to 32 octets per direction) and acyclic parameter, event and diagnostic data.
- **Black channel** is a safety design principle. The transport (here, the standard IO-Link stacks, cable and connectors) is not trusted. Safety comes entirely from end-to-end checks in a safety layer at both ends.
- **FSCP (Functional Safety Communication Profile)** is a fieldbus-specific safety protocol standardized in the IEC 61784-3 series, for example PROFIsafe, CIP Safety or FSoE.
- **SMI (Standardized Master Interface)** is the standardized software interface between an IO-Link Master and its gateway or tools. It covers identification, configuration, Data Storage, acyclic access, events and PD exchange.
- **Data Storage** backs up a Device's parameters in the Master so a replacement Device can be restored automatically.
- **IODD** is the XML description of a Device used by engineering tools.

---

### Motivation and Positioning

Functional safety communication has been established in fieldbus systems for many years, but a safety sensor manufacturer that sells worldwide would otherwise need a separate device model for each FSCP. IO-Link Safety gives a device maker one safety interface that any FS-Master can then bridge into the local FSCP. The IO-Link Community's system description gives this "one device, many FSCPs" argument as the main strategic reason, and adds that an FS-Device can also be used on classic safety digital input modules through a standardized OSSD-type interface (OSSDe). The system description also lists engineering benefits: one FS-Master tool for several FS-Master brands (through SMI), mixed safety and non-safety data, and no license fee for the technology (system description). [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

#### Options for Safety on IO-Link

The System Extensions specification distinguishes three basic design options for functional safety on IO-Link: tunneling an existing FSCP across IO-Link, tunneling a new universal FSCP across IO-Link, or a new lean dedicated safety interface solely between Device and Master that needs a safety gateway to reach the FSCPs. IO-Link Safety is the third option (System Extensions description). [profibus](https://www.profibus.com/download/io-link-safety-system-extensions-1)

| Approach | Where the safety protocol ends | Typical characteristic |
| --- | --- | --- |
| **Safety over IO-Link (tunneling)** | In the safety controller (for example PROFIsafe) with an IO-Link hub as F-terminal | The standard IO-Link Master is only a transparent carrier. Device models are FSCP-specific. |
| **IO-Link Safety** | Between FS-Master and FS-Device, then bridged by a gateway to the local FSCP | The safety layer sits in the Master and Device themselves. One Device model works with any FS-Master. |
| **OSSD (conventional)** | Two redundant switching signals | No data channel. Only on/off information with test pulses. |

A vendor overview describes the difference as follows: with tunneling, a Safety PLC talks PROFIsafe through a standard IO-Link Master into a safety hub; with IO-Link Safety, the safety layer applies to both the Master and the Device, and the Master talks to the Safety PLC with a protocol such as CIP Safety or PROFIsafe (Balluff overview). [balluff](https://www.balluff.com/en-us/blog/demystifying-io-link-safety-a-guide-to-safety-blocks-and-their-capabilities)

---

### Terminology

| Term | Meaning |
| --- | --- |
| **FS-Master** | IO-Link Master with safety capability. Each port can host either a standard Device or an FS-Device, and the Master provides SMI plus a gateway to a safety fieldbus or local safety logic. |
| **FS-Device** | IO-Link Device with the safety layer, such as a light curtain, safety switch, encoder or drive. |
| **SCL** | Safety Communication Layer, the safety protocol engine. One SCL instance runs per FS-Master port, and one runs in each FS-Device. |
| **SPDU** | Safety Protocol Data Unit: safety process data plus the safety code (port number, control/status, CRC). |
| **FS-PDin / FS-PDout** | Functional safety input/output process data as seen from the FS-Master. |
| **SDin / SDout** | Default safe data (all zeros) that replaces real safety data at start-up or after an error. |
| **OSSDe** | The standardized OSSD-type interface defined for IO-Link Safety, using the C/Q line and a second signal line as redundant switching signals. |
| **FSP_ / FSCP_ / FST_** | Prefixes of safety protocol parameters (FSP), authenticity parameters that identify the FSCP connection (FSCP), and safety technology parameters defined in the IODD (FST). |
| **Passivation** | Forcing the safety inputs or outputs of a module, submodule or channel to the safe state after a fault. |
| **PQI** | Port Qualifier Information, the status attached to PD by the Master, including safety-related validity. |

---

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>IO-Link Safety Architecture (svg_diagram)</title>
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold">IO-Link Safety Architecture (svg_diagram)</text>
<rect x="10" y="50" width="170" height="340" rx="6" fill="#f4f0fb" stroke="#333" />
<text x="95" y="70" text-anchor="middle" font-weight="bold">Safety controller</text>
<rect x="25" y="90" width="140" height="48" rx="4" fill="#e5dcf7" stroke="#333" />
<text x="95" y="119" text-anchor="middle">FSCP layer</text>
<rect x="25" y="160" width="140" height="50" rx="4" fill="#e5dcf7" stroke="#333" />
<text x="95" y="182" text-anchor="middle">Safety logic</text>
<text x="95" y="198" text-anchor="middle" font-size="11">(FS-PLC)</text>
<rect x="250" y="50" width="280" height="340" rx="6" fill="#eefaf0" stroke="#333" />
<text x="390" y="70" text-anchor="middle" font-weight="bold">FS-Master</text>
<rect x="265" y="90" width="250" height="48" rx="4" fill="#d5f0d8" stroke="#333" />
<text x="390" y="111" text-anchor="middle">FSCP gateway layer</text>
<text x="390" y="127" text-anchor="middle" font-size="11">PROFIsafe, CIP Safety, FSoE, ...</text>
<rect x="265" y="155" width="250" height="48" rx="4" fill="#d5f0d8" stroke="#333" />
<text x="390" y="176" text-anchor="middle">SMI + splitter / composer</text>
<text x="390" y="192" text-anchor="middle" font-size="11">SPDU and non-safety PD separation</text>
<rect x="265" y="220" width="250" height="48" rx="4" fill="#fde9c8" stroke="#333" />
<text x="390" y="241" text-anchor="middle" font-weight="bold">SCL instance per FS port</text>
<text x="390" y="257" text-anchor="middle" font-size="11">counter, watchdog, port check, CRC</text>
<rect x="265" y="285" width="250" height="48" rx="4" fill="#dbe8fb" stroke="#333" />
<text x="390" y="306" text-anchor="middle">IO-Link Master stack</text>
<text x="390" y="322" text-anchor="middle" font-size="11">black channel (not trusted)</text>
<rect x="640" y="50" width="250" height="340" rx="6" fill="#eefaf0" stroke="#333" />
<text x="765" y="70" text-anchor="middle" font-weight="bold">FS-Device</text>
<rect x="655" y="90" width="220" height="60" rx="4" fill="#d5f0d8" stroke="#333" />
<text x="765" y="114" text-anchor="middle">Technology</text>
<text x="765" y="132" text-anchor="middle" font-size="11">sensor / actuator + safety function</text>
<rect x="655" y="220" width="220" height="48" rx="4" fill="#fde9c8" stroke="#333" />
<text x="765" y="241" text-anchor="middle" font-weight="bold">SCL</text>
<text x="765" y="257" text-anchor="middle" font-size="11">SPDU handling, safe state</text>
<rect x="655" y="285" width="220" height="48" rx="4" fill="#dbe8fb" stroke="#333" />
<text x="765" y="306" text-anchor="middle">IO-Link Device stack</text>
<text x="765" y="322" text-anchor="middle" font-size="11">black channel (not trusted)</text>
<line x1="180" y1="114" x2="250" y2="114" stroke="#333" stroke-width="2" />
<text x="215" y="106" text-anchor="middle" font-size="11">FSCP</text>
<line x1="515" y1="244" x2="655" y2="244" stroke="#c0392b" stroke-width="2" stroke-dasharray="6 4" />
<text x="585" y="236" text-anchor="middle" font-size="11" fill="#c0392b">logical SPDU exchange</text>
<line x1="515" y1="309" x2="655" y2="309" stroke="#333" stroke-width="2" />
<text x="585" y="301" text-anchor="middle" font-size="11">IO-Link C/Q (Pin 4)</text>
<line x1="515" y1="350" x2="655" y2="350" stroke="#333" stroke-dasharray="3 3" />
<text x="585" y="366" text-anchor="middle" font-size="11">Pin 2 (OSSDe, optional)</text>
<text x="450" y="418" text-anchor="middle">Black channel: everything between the two SCL instances (stacks, cable, connectors) is not trusted for safety.</text>
<text x="450" y="438" text-anchor="middle">SCL = Safety Communication Layer, SPDU = Safety Protocol Data Unit, FSCP = Functional Safety Communication Profile.</text>
</svg>

Key architectural properties:

- **Two SCL endpoints per link.** One SCL instance runs in each FS-Master port and one in the FS-Device. Safety data and the safety code are created and checked only there.
- **The gateway is a separate layer.** Exchange of safety PD with the upper-level safety system happens through the gateway on the FS-Master side. The system description notes that the SCL instances, the FSCP layer and the gateway can be realized in software within one unit of redundant microcontrollers (system description). [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)
- **Mixed traffic.** A port carries the SPDU followed by an optional non-safety PDU, so one Device can deliver safe and non-safe process data over the same connection.
- **Local safety logic.** If the FS-Master provides a local safety controller, safety functions can be evaluated locally, in combination with higher-level safety functions (System Extensions description). [profibus](https://www.profibus.com/download/io-link-safety-system-extensions-1)

---

### Black Channel Preconditions and Start-Up Modifications

The black channel principle needs a few properties from the transport, and IO-Link provides them:

- **Cyclic PD exchange and a 1:1 relation between sender and receiver.** The point-to-point topology gives both.
- **No storing network elements and no wireless section between an FS-Master port and the FS-Device.** These are prohibited because they could delay or replay messages.
- **Ready pulse.** FS-Devices normally need more than the usual wake-up time allowed by IO-Link because of extensive self-tests after power-on. The basic protocol was therefore adjusted so that the FS-Master postpones the wake-up until the FS-Device signals readiness.
- **Verify record at every port start-up.** The FS-Master sends it so the FS-Device can check its stored parameters, the authenticity (FSCP connection and port number) and the I/O data structure. This lets IO-Link Safety reuse Data Storage unchanged, so a defective FS-Device can be swapped without tools.
- **Port power cycling.** The FS-Master can switch port power off and on to resolve dead-lock situations, especially with OSSDe operation.

(system description) [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

The Community's test specification for IO-Link Safety warns of one consequence: an FS-Device connected to a port in non-safety mode may behave unexpectedly, because start-up features such as the ready pulse and OSSDe are unknown to a non-safety Master port (Test & Assessment specification). Connect FS-Devices only to FS-Master ports configured for safety. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/System_Extensions/IO-Link_Safety_Test-Spec_10162_V114_Oct24.pdf)

---

### Physical Layer: Communication and OSSDe

| Aspect | Behavior |
| --- | --- |
| Wiring | The standard 3- or 5-wire M12 connection. FS-Device connectors follow the same pin functions as IO-Link. |
| Safety communication line | The primary signal line (C/Q, Pin 4) only |
| Transmission rates | All three IO-Link rates: COM1 (4.8 kbit/s), COM2 (38.4 kbit/s), COM3 (230.4 kbit/s) |
| M-sequence | IO-Link Safety uses M-sequence TYPE_2_V (System Extensions V1.0) |
| OSSDe | Pin 2 (secondary signal line) together with Pin 4 provides redundant switching signals |
| OSSDe signal requirements | Redundant and equivalent solid-state switching signals with test pulses limited to 1000 µs |
| Port mode | An additional port configuration mode selects IO-Link Safety communication |

The OSSDe limits give FS-DI modules and FS-Master ports a simpler input design, for example with fixed filter times. A safety device intended for FS-DI use can use standard IO-Link communication only for parameterization (system description). [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

Some FS-Master ports can also connect conventional OSSD safety devices on Pins 4 and 2, while Pin 4 additionally supports standard IO-Link and IO-Link Safety communication, so one port can serve standard devices, standard IO-Link Devices and IO-Link Safety Devices (Balluff overview). [balluff](https://www.balluff.com/en-us/blog/demystifying-io-link-safety-a-guide-to-safety-blocks-and-their-capabilities)

The system description names this as a migration path: from OSSDe to IO-Link Safety, in parallel to the classic path from SIO to IO-Link.

---

### Safety Communication Layer

#### Objectives and Threats

The system description groups the required properties of safety communication as **timeliness** (data arrives in time), **authenticity** (data comes from the right sender) and **integrity** (correct, up-to-date data arrives). IEC 61784-3 is the reference for the communication error types and for calculating residual error probabilities. With the chosen measures, IO-Link Safety communication is described as suitable for safety functions up to SIL 3 or PL e (system description). [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

| Threat (generic safety communication error) | IO-Link Safety countermeasure |
| --- | --- |
| Corruption of data | CRC signature across the safety process data and safety code |
| Unintended repetition, replay | Message numbering with a recurring counter |
| Loss, deletion | Counter check plus watchdog |
| Delay | Watchdog restarted only by a new message with a new sequence number |
| Insertion, masquerade | Counters and port number check, CRC |
| Wrong addressing, misconnection | Authentication at start-up (FSCP connection ID and port number) and cyclic port number check |
| Fault masking by the transport | The safety layer never relies on lower-layer checks. The black channel is untrusted. |

#### Safety Measures in Detail

According to the system description, the measures are:

1. **Numbering.** The FS-Master uses a recurring 3-bit counter. The FS-Device has its own counter, synchronized at protocol start, and answers with the one's complement value.
2. **Time expectation.** A watchdog timer is restarted whenever a new message with a new subsequent number arrives.
3. **Authentication.** At protocol start-up, the FS-Device is checked against the right FS-Master (the unique connection ID of the FSCP) and the right FS-Master port (port number). Cyclically, only the port number is checked.
4. **CRC signature** over the process data and the safety code.

IO-Link Safety uses the **explicit transmission of safety measures**. All of the above is carried explicitly inside every SPDU (system description). [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

---

### SPDU Format

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 310" width="900" height="310" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>IO-Link Safety SPDU Formats (svg_diagram)</title>
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold">IO-Link Safety SPDU Formats (svg_diagram)</text>
<text x="20" y="52" font-weight="bold">Short format (fast bit-oriented data)</text>
<rect x="20" y="60" width="250" height="40" fill="#d5f0d8" stroke="#333" />
<text x="145" y="84" text-anchor="middle">FS-PD (up to 3 octets)</text>
<rect x="270" y="60" width="90" height="40" fill="#fde9c8" stroke="#333" />
<text x="315" y="84" text-anchor="middle">Port (1)</text>
<rect x="360" y="60" width="130" height="40" fill="#fde9c8" stroke="#333" />
<text x="425" y="84" text-anchor="middle">Control/Status (1)</text>
<rect x="490" y="60" width="100" height="40" fill="#f9d6d6" stroke="#333" />
<text x="540" y="84" text-anchor="middle">CRC 16 bit (2)</text>
<rect x="600" y="60" width="180" height="40" fill="#eef" stroke="#333" stroke-dasharray="5 3" />
<text x="690" y="84" text-anchor="middle">non-safety PDU (optional)</text>
<text x="20" y="132" font-weight="bold">Long format (measurement or setpoint values)</text>
<rect x="20" y="140" width="250" height="40" fill="#d5f0d8" stroke="#333" />
<text x="145" y="164" text-anchor="middle">FS-PD (up to 25 octets)</text>
<rect x="270" y="140" width="90" height="40" fill="#fde9c8" stroke="#333" />
<text x="315" y="164" text-anchor="middle">Port (1)</text>
<rect x="360" y="140" width="130" height="40" fill="#fde9c8" stroke="#333" />
<text x="425" y="164" text-anchor="middle">Control/Status (1)</text>
<rect x="490" y="140" width="130" height="40" fill="#f9d6d6" stroke="#333" />
<text x="555" y="164" text-anchor="middle">CRC 32 bit (4)</text>
<rect x="630" y="140" width="180" height="40" fill="#eef" stroke="#333" stroke-dasharray="5 3" />
<text x="720" y="164" text-anchor="middle">non-safety PDU (optional)</text>
<text x="20" y="215" font-weight="bold">Control byte (FS-Master to FS-Device):</text>
<text x="30" y="235">MCnt = 3-bit recurring master counter, plus flags such as "Activate safe state" and acknowledgement handling</text>
<text x="20" y="262" font-weight="bold">Status byte (FS-Device to FS-Master):</text>
<text x="30" y="282">DCnt = 3-bit device counter (one's complement echo), plus flags such as "Safe state activated" and error indications</text>
<text x="20" y="302" font-size="11" fill="#555">Partition order and bit positions follow the system description; confirm in the specification version you implement.</text>
</svg>

| Partition | Size | Content |
| --- | --- | --- |
| FS process data | Short format: up to 3 octets. Long format: up to 25 octets. | Safe input (FS-PDin) or output (FS-PDout) data, coded as BooleanT (bits), IntegerT(16) or IntegerT(32), most significant octets/bits first, padding bits 0 |
| Port number | 1 octet | The port number the FS-Master knows, or the one the FS-Device received during commissioning |
| Control/Status | 1 octet | Protocol control/status flags and the 3-bit counters |
| CRC signature | 2 octets (short), 4 octets (long) | Signature across the process data and safety code |

(system description) [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

Derived sizes: a short SPDU is at most $3+1+1+2 = 7$ octets and a long SPDU at most $25+1+1+4 = 31$ octets. [Inference] Because a long SPDU therefore fits inside the 32-octet PD limit, at most one octet is left for the non-safety part in that format. Confirm exact space budgeting in the specification.

The short format is designed for shutdown signals that need fast processing; the long format is for measurement or setpoint values. The formats are selected by a protocol parameter (see the protocol records below).

**Safe substitute data.** During start-up or after an error, the real process data are replaced by default safe data (SDout, SDin). These values are all zero so that the receiver enters its safe state, for example de-energized (system description). [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

---

### Services and Safe-State Behavior

| Service or flag | Direction | Purpose |
| --- | --- | --- |
| Exchange of FS-PDin / FS-PDout | Both | Cyclic safe data transfer |
| Default safe data (SDin/SDout) | Both | Replaces process data at start-up and on errors |
| "Activate safe state" flag (control byte) | Master to Device | Lets a Device use a safe state other than de-energize, for example low speed |
| "Safe state activated" flag (status byte) | Device to Master | Reports that the Device has entered its safe state |
| Operator acknowledgement request/acknowledge | Both | Prevents automatic restart without human interaction, with optional LED indication |
| Counter-increment notification | SCL to technology | Helps ensure a demand is long enough to be transmitted |
| SCL Fault | SCL to technology | Passes diagnostic information from the SCL to the Device application |

(system description) [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

Behavior rules from the system description:

- Communication errors make the FS-Master SCL switch into a safe state. A safety function is usually not allowed to return from a safe state to normal operation on its own without human interaction.
- A safety reaction requested by an FS-Device must be present long enough to be transmitted by the safety communication, which means at least two increments of the counter.

The specification's state machines include an FS-Master DL-mode handler and an SCL state machine in the FS-Device. Terms in these machines include communication errors detected by the Master (MCommErr) and by the Device (DCommErr) and a Device timeout (DTimeout) (System Extensions V1.0). [scribd](https://www.scribd.com/document/654575951/IO-Link-Safety-System-Extensions-10092-V10-Apr17)

#### Simplified Port Safety States

The following diagram is a simplified teaching model, not the specification's state machine.

```mermaid
stateDiagram-v2
    [*] --> PortOff
    PortOff --> WaitReady: Port power on
    WaitReady --> Startup: Ready pulse received, wake-up
    Startup --> Verify: IO-Link startup and Data Storage check OK
    Verify --> SafeStart: Verify record accepted
    Verify --> PortFault: Authenticity or parameter CRC mismatch
    SafeStart --> CyclicSafe: Valid SPDUs, counters synchronized
    CyclicSafe --> SafeLatched: CRC, counter, port or watchdog error
    SafeLatched --> AckPending: Cause removed, valid SPDUs again
    AckPending --> CyclicSafe: Operator acknowledgement
    PortFault --> PortOff: Port power cycle or reconfiguration
```

---

### Protocol Parameters and Safety Records

Safety protocol parameters carry the prefix `FSP_`, or `FSCP_` for the FS-Master's FSCP authenticity. They configure SCL behavior and check that assignments are correct. They are arranged in three records at specific Indices.

| Record | Parameters | Purpose |
| --- | --- | --- |
| **Authenticity record** | `FSCP_Authenticity1/2`, `FSP_Port`, `FSP_AuthentCRC` | The FSCP connection ID of the FS-Master, the port number, and a CRC that secures both |
| **Protocol record** | `FSP_ProtVersion`, `FSP_ProtMode`, `FSP_Watchdog`, `FSP_IO_StructCRC`, `FSP_TechParCRC`, `FSP_ProtParCRC` | Protocol version, short/long SPDU mode, watchdog time in ms, signature over the process data structure, signature over technology parameters, and a CRC over the record itself |
| **Verify record** | `FSP_VerifyRecord` | A hidden, diverse verification means used at start-up |

(system description) [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

The SMI port configuration for a safe port includes an `FSP_Port` value of type Unsigned8 with range 1 to 255 (Integration into FSCP specification). Any deviation between the configured FSP authenticity or protocol parameter CRC values and those in the Device leads the FS-Master port to a safe state (System Extensions V1.0). [io-link](https://io-link.com/fileadmin/user_upload/Downloads/IO-Link_Integration/IOL-Safety_IntegrationIntoFSCP_10102_V10_Feb19.pdf)[scribd](https://www.scribd.com/document/654575951/IO-Link-Safety-System-Extensions-10092-V10-Apr17)

Some parameters need special values during commissioning to lock and unlock the configuration, and commissioning is intended to be supervised by personnel. Product documentation illustrates the practical effect: one PROFINET/PROFIsafe I/O block with IO-Link Safety ports describes setting commissioning mode by writing zero to the device and port technology-parameter CRC (Pilz example). The exact procedure is vendor and tool specific. [soup01](http://soup01.com/en/2024/09/12/pilzlets-build-a-safety-io-link-network-with-pdp67-pn-8fdio-4iols/)

---

### Start-Up, Commissioning and Replacement

```mermaid
sequenceDiagram
    participant T as FS-Master Tool
    participant M as FS-Master
    participant D as FS-Device
    Note over D: Power on and safety self-tests
    D-->>M: Ready pulse
    M->>D: Wake-up and communication start
    M->>D: IO-Link startup, identity read, Data Storage check
    M->>D: Verify record with parameters, port and IO structure
    D-->>M: Accept, otherwise stay in safe state
    M->>D: SPDU with safe data, counter start
    D-->>M: SPDU with safe data, counter echo
    Note over M,D: Counters synchronized
    M->>D: Cyclic SPDUs with real FS-PDout
    D-->>M: Cyclic SPDUs with real FS-PDin
    T->>M: Commissioning access with locked and unlocked parameters
```

The system description states that, after correct authentication and parameterization, the FS-Master and FS-Device enter cyclic Process Data exchange and the SCL starts automatically. It lists these scenarios beyond regular start-up: OSSDe operation, commissioning in testing mode, commissioning in armed mode, FS-Device replacement, and misconnection of configured FS-Devices (system description). [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

#### Engineering the Technology Parameters

- **IODD.** The IODD holds the parameters and permitted ranges for the particular FS-Device technology (light curtain, laser scanner, proximity switch and so on). Safety technology parameters should carry the prefix `FST`. The IODD can also carry safety data such as systematic safety capability (PL/SIL), the probability of dangerous failure per hour (PFH) and the device response time, which supports holistic safety engineering.
- **Dedicated Tool.** A simple PC program supplied with the FS-Device and its IODD. It computes a CRC signature across all technology parameter values in a safe manner, and the result is copied into `FSP_TechParCRC`. The FS-Device compares its own locally calculated signature with this reference.
- **Device Tool Interface (DTI).** A standardized interface to launch Dedicated Tools and transfer parameter values.
- **Off-site parameterization.** As with USB-Masters for standard IO-Link, an FS-Master Tool (a Master Tool that can interpret IODDs with safety protocol parameters) can parameterize FS-Devices off-site.

(system description) [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

For general IODD structure, the IODD is the same XML description used by standard IO-Link, extended with safety information. The Test & Assessment specification lists XML snippets for the safety extensions and tests both non-safety and safety-specific parameters (Test & Assessment specification). [io-link](https://io-link.com/fileadmin/user_upload/Downloads/System_Extensions/IO-Link_Safety_Test-Spec_10162_V114_Oct24.pdf)

---

### FS-Master Interfaces: SMI and Splitter/Composer

SMI services for Master identification, configuration management, Data Storage, acyclic Read/Write, events and PD exchange are extended for safety:

- Configuration management services also handle access authorization and the verification record.
- Acyclic services provide port power off/on.
- PD exchange services carry SPDUs in addition to non-safety PD.
- A **splitter** extracts the SPDU from an incoming IO-Link message, and a **composer** joins an SPDU and non-safety PD into an outgoing message. Qualifiers are maintained in both.

(system description) [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

Test documentation confirms safety-specific SMI items such as reading back the safety configuration, safety port status, and port-specific events for timeout and CRC errors (Test & Assessment specification). The SPDU delivered to the gateway is visible as SMI argument blocks (the tests refer to an "FS PDInOut" argument block for the SPDU input). [io-link](https://io-link.com/fileadmin/user_upload/Downloads/System_Extensions/IO-Link_Safety_Test-Spec_10162_V114_Oct24.pdf)

---

### Integration into Safety Fieldbuses

The Community's "IO-Link Safety Integration into FSCP" document specifies exemplary integration into FSCPs. Its first edition covers CPF 3, that is PROFIsafe, and it shows an FS-Master mapped as proxy devices with data structure containers for IO-Link Safety data (Integration into FSCP specification). The document covers these use cases: [io-link](https://io-link.com/fileadmin/user_upload/Downloads/IO-Link_Integration/IOL-Safety_IntegrationIntoFSCP_10102_V10_Feb19.pdf)

| Use case | Description |
| --- | --- |
| Non-safety operation | A standard Device on an FS-Master port |
| IO-Link Safety communication with FS-Device | Passivation at submodule granularity |
| IO-Link Safety communication with FS-IO-Hub | Channel-specific passivation. A hub FS-Device is a terminal connected to an FS-Master port using IO-Link Safety. |
| OSSDe device | A safety switching device on OSSDe wiring |

(Integration into FSCP specification) [io-link](https://io-link.com/fileadmin/user_upload/Downloads/IO-Link_Integration/IOL-Safety_IntegrationIntoFSCP_10102_V10_Feb19.pdf)

Mapping principles from the system description:

- Bit-based data structures can be packed into one FSCP message, similar to an FS-DI module. More complex FS-Device data can be mapped to separate FSCP messages.
- Non-safety PD and diagnostic events are mapped too.
- If the FSCP supports channel-granular passivation, the mapping should consider port-specific passivation.

Real products show the range of gateways. One vendor integrates the IO-Link Safety Master as an ASi-5 node so all process data of the FS-Devices reaches the controller via cyclic ASi communication (Bihl+Wiedemann). Another sells a PROFINET/PROFIsafe I/O block with IO-Link ports that can be configured as standard IO-Link or IO-Link Safety (Pilz example). [bihl-wiedemann](https://www.bihl-wiedemann.de/us/applications/io-link/io-link-safety)[soup01](http://soup01.com/en/2024/09/12/pilzlets-build-a-safety-io-link-network-with-pdp67-pn-8fdio-4iols/)

---

### Safety Calculations and Design Budgets

#### Communication Residual Error Rate

IEC 61784-3 evaluates the undetected-error probability of a safety protocol. The generic form is the residual error probability per message $R(p)$ for a bit error probability $p$ on a binary symmetric channel with message length $n$ bits, from the CRC's weight distribution:

$$R(p) = \sum_{i \ge d} A_i \, p^{\,i}(1-p)^{\,n-i}, \qquad \Lambda = v_{msg}\, R(p)$$

where $d$ is the minimum weight of an undetectable error, $A_i$ the number of undetectable patterns of weight $i$, and $v_{msg}$ the message rate per hour. [Inference] For small $p$ the term $i=d$ dominates. That is why a lower-weight CRC is combined with shorter messages and why the long format uses a 32-bit CRC.

The communication share is normally kept to a small fraction of the target safety integrity budget. [Inference] A commonly cited convention is that the safety communication takes at most about 1% of the PFH limit of the target SIL. For SIL 3 (PFH below $10^{-7}$ per hour) that is about $10^{-9}$ per hour. Verify this against the applicable edition of IEC 61784-3 and the product's safety manual. The actual values for IO-Link Safety are established by the specification authors and the assessment body, not by application engineers.

#### Watchdog and Response Time

The watchdog `FSP_Watchdog` (in milliseconds) must tolerate normal jitter and yet detect loss quickly:

$$T_{WD} \ge n_{miss}\,T_{cycle} + T_{jitter}$$

where $n_{miss}$ is the number of consecutive cycles you allow to be lost or late.

A worst-case safety function response time chain, [Inference] with $k$ covering the sampling phase and the two counter increments needed to convey a demand:

$$T_{resp} = T_{sens} + k\,T_{cycle} + T_{gw} + T_{FSCP} + T_{logic} + T_{act}$$

**Example**

With hypothetical values $T_{sens}=5\,ms$, $T_{cycle}=2.3\,ms$, $k=3$, $T_{gw}=2\,ms$, $T_{FSCP}=10\,ms$, $T_{logic}=20\,ms$ and $T_{act}=15\,ms$:

$$T_{resp} = 5 + 3\times 2.3 + 2 + 10 + 20 + 15 = 58.9\ ms$$

These numbers are illustrative. Use the response time and PFH published in the FS-Device's IODD and manual, and the values of your FS-Master and safety controller.

---

### Didactic Model of the Safety Measures

This model shows how a numbered, CRC-protected, port-checked and watchdog-supervised exchange reaches the safe state. It is **not** an implementation of the specification. The CRC (CCITT polynomial), byte layout, counter width handling and states differ from the standard, and it must not be used in safety products.

```python
"""Didactic model of IO-Link Safety-style safety measures (NOT the specification's
bit layout, CRC polynomial or state machines; do not use in safety products)."""

def crc16_ccitt(data: bytes, init: int = 0xFFFF) -> int:      # placeholder CRC
    crc = init
    for b in data:
        crc ^= b << 8
        for _ in range(8):
            crc = ((crc << 1) ^ 0x1021) & 0xFFFF if crc & 0x8000 else (crc << 1) & 0xFFFF
    return crc

def pack(pd: bytes, port: int, ctrl: int) -> bytes:
    body = pd + bytes([port, ctrl])
    return body + crc16_ccitt(body).to_bytes(2, "big")

def unpack(frame: bytes, pd_len: int):
    body, rx = frame[:-2], int.from_bytes(frame[-2:], "big")
    if crc16_ccitt(body) != rx:
        raise ValueError("CRC error")
    return body[:pd_len], body[pd_len], body[pd_len + 1]

class FSDevice:
    def __init__(self, port: int, pd_len: int, strict: bool = True):
        self.port, self.pd_len, self.strict = port, pd_len, strict
    def respond(self, request: bytes, fs_pdin: bytes):
        try:
            _, port, ctrl = unpack(request, self.pd_len)
        except ValueError:
            return None                                       # device-side CommErr
        if self.strict and port != self.port:
            return None                                       # wrong port: no valid answer
        return pack(fs_pdin, self.port, (~ctrl) & 0x7)        # one's complement of counter

class FSMasterPort:
    def __init__(self, port: int, pd_len: int, watchdog_cycles: int):
        self.port, self.pd_len, self.wd = port, pd_len, watchdog_cycles
        self.mcnt, self.idle = 0, 0
        self.safe, self.reason, self.last_valid = True, "start-up", False
        self.held = bytes(pd_len)

    def request(self, fs_pdout: bytes) -> bytes:
        self.mcnt = (self.mcnt + 1) & 0x7
        return pack(fs_pdout, self.port, self.mcnt)

    def _fault(self, why: str) -> bytes:
        self.safe, self.reason, self.last_valid = True, why, False
        return bytes(self.pd_len)                             # safe data: all zero

    def on_response(self, frame):
        if frame is None:
            self.idle += 1
            return self._fault("watchdog timeout") if self.idle >= self.wd else self.held
        try:
            pd, port, status = unpack(frame, self.pd_len)
        except ValueError:
            return self._fault("CRC error")
        if port != self.port:
            return self._fault("authenticity: port number")
        if (status & 0x7) != (~self.mcnt & 0x7):
            return self._fault("counter error (stale or replayed SPDU)")
        self.idle, self.last_valid, self.held = 0, True, pd
        if self.safe and self.reason == "start-up":
            self.safe, self.reason = False, "operate"         # first valid SPDU ends start-up
        return pd if not self.safe else self._sd()

    def _sd(self) -> bytes:
        return bytes(self.pd_len)

    def acknowledge(self) -> bool:                            # operator acknowledgement
        if self.safe and self.last_valid:
            self.safe, self.reason = False, "acknowledged"
            return True
        return False

def show(tag, m, pd): print(f"{tag:<34} safe={m.safe!s:<5} pd={pd.hex()} reason={m.reason}")

dev, m = FSDevice(port=3, pd_len=1), FSMasterPort(port=3, pd_len=1, watchdog_cycles=3)
good = b"\x01"                                               # e.g. 1 = "guard closed"

for i in range(3):
    show(f"cycle {i}: normal", m, m.on_response(dev.respond(m.request(b"\x00"), good)))

req = m.request(b"\x00"); resp = bytearray(dev.respond(req, good)); resp[0] ^= 0x01
show("cycle 3: bit flip in FS-PDin", m, m.on_response(bytes(resp)))

show("cycle 4: valid, still latched", m, m.on_response(dev.respond(m.request(b"\x00"), good)))
print("operator acknowledge ->", m.acknowledge())
show("cycle 5: after acknowledge", m, m.on_response(dev.respond(m.request(b"\x00"), good)))

old = dev.respond(m.request(b"\x00"), good)                  # capture a frame ...
m.on_response(old)
m.request(b"\x00")                                            # ... next cycle, master expects new count
show("cycle 7: replayed old frame", m, m.on_response(old))

m2 = FSMasterPort(port=3, pd_len=1, watchdog_cycles=3)
wrong = FSDevice(port=4, pd_len=1, strict=False)                            # device configured for port 4
show("reply from wrong port number", m2, m2.on_response(wrong.respond(m2.request(b"\x00"), good)))

m3 = FSMasterPort(port=3, pd_len=1, watchdog_cycles=3)
m3.on_response(dev.respond(m3.request(b"\x00"), good))
for i in range(3):
    m3.request(b"\x00"); show(f"silent line {i+1}", m3, m3.on_response(None))
```

**Output**



```
cycle 0: normal                    safe=False pd=01 reason=operate
cycle 1: normal                    safe=False pd=01 reason=operate
cycle 2: normal                    safe=False pd=01 reason=operate
cycle 3: bit flip in FS-PDin       safe=True  pd=00 reason=CRC error
cycle 4: valid, still latched      safe=True  pd=00 reason=CRC error
operator acknowledge -> True
cycle 5: after acknowledge         safe=False pd=01 reason=acknowledged
cycle 7: replayed old frame        safe=True  pd=00 reason=counter error (stale or replayed SPDU)
reply from wrong port number       safe=True  pd=00 reason=authenticity: port number
silent line 1                      safe=False pd=01 reason=operate
silent line 2                      safe=False pd=01 reason=operate
silent line 3                      safe=True  pd=00 reason=watchdog timeout
```

Each fault class ends in the same safe data (all zero). A bad CRC, a stale counter, a wrong port number and a silent line each trigger it. After the fault, valid messages alone do not restart the safety function (cycle 4). A separate operator acknowledgement is needed (cycle 5).

---

### Versions, Standards and Certification

#### Specification Set

| Document | Status information |
| --- | --- |
| IO-Link Safety System Extensions with SMI, V1.0 | April 2017 first release, based on the file naming of the Community's download |
| System Extensions with SMI, V1.1 | Validity start April 2018 (validity list) |
| System Extensions with SMI, V1.1.3 | Validity start March 2022. The Community's validity list flags it as inactive with no transition period. |
| System Extensions with SMI, V1.1.4 and Test & Assessment V1.1.4 | Validity start September 2024 |
| Core IO-Link V1.1.5 | Published October 2025. A test lab states V1.1.5 is now the valid basis for conformity assessments (TEConcept). |
| IO-Link Safety Test Specification V1.1.5 | Listed on the Community's download page (IO-Link downloads) |

[Inference] The Safety extensions follow the core specification cycle. Check the Community's current validity list before starting a new development.

The specification was also proposed to IEC as a new work item titled along the lines of "IO-Link Safety, functional safety communication and system extensions, based on IEC 61131-9 (SDCI)" (patent citation of the IEC proposal). [Unverified] Whether and where it has been published as an IEC standard should be checked with IEC. [epo](https://data.epo.org/gpi/EP4216006A1)

#### Safety Standards Framework

| Standard | Relevance |
| --- | --- |
| IEC 61508 | Functional safety of electrical/electronic/programmable systems. Basis for SIL. |
| ISO 13849-1 | Safety-related parts of control systems, PL |
| IEC 62061 | Machinery functional safety, SIL |
| IEC 61784-3 series | Functional safety communication profiles and the error and residual-probability framework |
| IEC 61131-9 | SDCI, the IO-Link base |
| IEC 61000-6-7 | EMC requirements for functional safety equipment where no product standard exists |
| IEC 61010-2-201 | Electrical safety, including SELV/PELV |

(system description) [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

The IEC 61784-3-3 scope statement makes a point that applies equally here: the safety integrity claim of a system depends on how the profile is implemented in that system, and implementing the profile in a standard device does not make it a safety device (IEC 61784-3-3 abstract). [afnor](https://www.boutique.afnor.org/en-gb/standard/iec-61784332021/industrial-communication-networks-profiles-part-33-functional-safety-fieldb/xs139215/253693)

#### Development and Assessment Rules

The Community's policy statements are:

- A non-safety device does not become applicable to safety just by using IO-Link and a safety communication layer.
- To enable a safety product, appropriate development processes according to safety standards and/or certification from an assessment body are required.
- The manufacturer is responsible for the correct implementation of the safety communication technology, and for correct and complete product documentation.
- Assessments are performed by bodies such as TÜV, IFA, SP, SUVA, HSE, FM or UL.
- Implementation can use technology components from member companies. The Community itself does not provide common development kits, and pre-certified software modules are an alternative to implementing from scratch.

(system description) [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

A commercial FS-Master library example describes a per-port SCL state machine instance, initialization with the FSP parameters, and support for specification V1.1.4 (TMG library description). The FS-Device does not always have to be developed for the highest safety class. The system description notes that it may not be necessary to design every FS-Device for SIL 3 or PL e, even though the communication is suitable up to that level. [tmgte](https://www.tmgte.de/en/products/communication-software/io-link-safety-master-library)

---

### Typical Applications and Devices

| Device class | Benefit of IO-Link Safety |
| --- | --- |
| Emergency stop and operator panels | Safe switching plus non-safe data on the same cable, self-testing to reduce periodic inspections |
| Light curtains and laser scanners | Configuration and diagnostics through the same link that carries the safe outputs |
| Proximity, strain, torque and pressure sensors | Safe measured values, not only switching states |
| Encoders and drives | Safe speed or position values with setpoints in the other direction |
| Safety switches, motor starters, switchgear | Bidirectional safe data and rich diagnostics |
| Intelligent grippers and mechatronic modules | Pre-wired modules with mixed safe and non-safe data |
| FS-IO-Hubs | Several safe channels behind one port, channel-specific passivation |

(system description) [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

---

### Design Guidelines and Best Practices

- **Select the FS-Master port mode for safety** and connect FS-Devices only to ports configured that way. A non-safety port can mis-handle safety start-up signals.
- **Keep the safety function chain documented.** Record the FS-Device's PFH and response time (IODD or manual), the FS-Master and gateway contribution, the FSCP contribution and the logic and actuator times.
- **Choose the SPDU format for the data.** Use the short format for bit-oriented shutdown signals and the long format for values that need a longer CRC.
- **Set the watchdog from the actual cycle time.** Base it on the configured Master cycle time and required fault reaction time, not on default values.
- **Treat parameter CRCs as part of validation.** After changing any safety technology parameter, recompute the technology parameter signature with the Dedicated Tool, record it, and repeat the validation steps that the safety manual requires.
- **Plan device replacement.** Test the replacement procedure (Data Storage restore, authenticity values, re-verification) before commissioning the machine.
- **Prevent automatic restart.** Use the operator acknowledgement service and make sure your upper-level safety logic requires a deliberate reset after a safety reaction.
- **Match passivation granularity to the process.** Decide whether the failure of one FS-Device should passivate a single channel, a submodule, or the whole I/O block, and check what the FSCP and gateway support.
- **Do not reuse a standard Device in safety roles.** Only components with a documented safety development and, where required, certification may perform safety functions.
- **Protect the configuration.** Restrict who can unlock commissioning mode and change safety parameters, and keep tool and IODD versions under change control.

---

### Common Faults and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Port stays in safe state after power-up | Verify record mismatch (parameters, port number or I/O structure), Device not yet ready, or missing acknowledgement | Check the port configuration, expected IDs and safety parameter CRCs, then check for a pending operator acknowledgement |
| Authenticity error after moving a Device | The Device stores the port number and connection identity | Follow the vendor's replacement or re-commissioning procedure. Do not swap FS-Devices between ports without it. |
| Repeated CRC or counter errors | EMC disturbance, damaged cable or connector, poor shielding | Inspect wiring and grounding, check FS-Master port diagnostics and event counters |
| Watchdog timeouts | Cycle time too long for the configured watchdog, overloaded Master or gateway, intermittent supply | Compare `FSP_Watchdog` with the actual cycle time, check supply and cabling |
| FS-Device rejected on a normal Master port | Ready pulse and OSSDe behavior are unknown to non-safety ports | Use an FS-Master port with safety mode enabled |
| Technology parameter CRC mismatch | A parameter was edited without recomputing the signature | Recompute with the Dedicated Tool and re-enter the value in a controlled commissioning step |
| Data Storage restore fails on a replacement | Safety parameters and authenticity values are not simply adopted | Follow the FS replacement procedure of the Master and Device vendor |
| Safety data valid but upper controller passivated | FSCP-side parameter or address mismatch, or a module-level passivation policy | Check the F-parameters of the FSCP, module configuration and passivation granularity |
| Safe state not left after the fault cleared | Operator acknowledgement not given or not mapped to the controller | Check the acknowledgement path from safety logic to the FS-Master SCL |

---

### Limitations and Misconceptions

- **IO-Link Safety is not "IO-Link with a CRC".** Safety depends on the whole chain: certified device implementation, FS-Master and gateway implementation, correct parameterization and validated logic.
- **Standard IO-Link checks are not credited.** The black channel model assumes the transport can fail in any way, so the safety layer supplies all needed detection.
- **Point-to-point only.** Storing network elements and wireless sections between an FS-Master port and its FS-Device are excluded by the preconditions. Wireless variants of IO-Link need their own safety concept.
- **Certification is per product.** A component supporting the protocol is not certified merely because the protocol is standardized.
- **Availability of components varies.** FS-Master, FS-Device and tool support depend on vendors. Verify support for the specification version you need.

---

**Key Points**

- IO-Link Safety adds a Safety Communication Layer on both ends of an IO-Link link, creating FS-Masters and FS-Devices, and treats the standard IO-Link stack as a black channel.
- The safety measures are a recurring 3-bit message counter with a one's complement echo, a watchdog, authentication of the FSCP connection and port number, and a CRC (16-bit for the short format, 32-bit for the long format).
- An SPDU carries the safe process data (up to 3 octets short, up to 25 octets long), the port number, a control/status octet and the CRC, optionally followed by non-safety PD.
- At start-up and after errors, the real data is replaced by all-zero safe data. Leaving a safe state needs operator acknowledgement.
- Three parameter records (authenticity, protocol, verify) secure the configuration, and technology parameters are secured through `FSP_TechParCRC`, computed with a Dedicated Tool.
- The Master ready-pulse mechanism, verification record and unchanged Data Storage allow tool-free replacement.
- OSSDe (Pin 4 plus Pin 2) lets the same FS-Device work on classic safety input modules.
- The gateway in the FS-Master maps FS-PD into an FSCP such as PROFIsafe, CIP Safety or FSoE, with port-, submodule- or channel-level passivation.
- The communication is stated to be suitable up to SIL 3 / PL e, but every product needs its own safety development and assessment.

**Conclusion**

IO-Link Safety turns a proven, low-cost sensor and actuator link into a safe data channel by moving the safety intelligence into two small layers at the ends of the cable, so safety devices can offer one interface to every fieldbus world. Working with it well means understanding both the protocol (counters, watchdog, port authentication, CRC, safe data and acknowledgement) and the engineering process around it (IODD safety parameters, Dedicated Tool signatures, verification at start-up, replacement procedures, gateway mapping and passivation). A correct implementation, a validated safety function and a product-level assessment remain the responsibility of the manufacturer and the machine builder.

**Related Topics**

- Standard IO-Link fundamentals: M-sequences, Data Storage and the Standardized Master Interface (SMI)
- IODD safety extensions and the Dedicated Tool / Device Tool Interface workflow
- IEC 61784-3 functional safety communication profiles: PROFIsafe, CIP Safety and FSoE
- OSSD and OSSDe interfaces and test pulse design
- Safety function verification: PFH, response time and SIL/PL calculations
- Safety gateways, passivation strategies and F-parameter configuration
- IO-Link Wireless and safety-related wireless communication
- Cybersecurity for industrial safety systems (IEC 62443 in relation to functional safety)