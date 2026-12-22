## IO-Link Safety


IO-Link Safety is the functional safety extension of IO-Link. It lets safety sensors, safety actuators, and safety mechatronic devices exchange safety-related data over the same three-wire-plus-signal M12 link used by ordinary IO-Link Devices. It adds a safety communication layer on top of both the Master side and the Device side, so they become an FS-Master and an FS-Device. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

**Refresher (IO-Link / SDCI):** IO-Link (the Single-drop Digital Communication Interface, SDCI) is a point-to-point serial link between one Master port and one Device. It carries cyclic Process Data, acyclic On-request Data (ISDU parameter access), and Events.

**Refresher (functional safety communication and the black channel):** A Functional Safety Communication Profile (FSCP) is a safety protocol standardized in the IEC 61784-3 series. Most FSCPs follow the *black channel* principle: the underlying transport is not assumed to be safe. The safety layer instead wraps the data with its own protective measures (counters, timeouts, authentication, CRC) so that any transport fault is detected at the receiver.

---

### Motivation and Positioning

Classic safety devices connect through redundant switching signals (OSSD, Output Signal Switching Device) to fail-safe digital input modules. That interface is simple, but it carries no parameters, diagnostics, or identity. Moving a safety device to a safety fieldbus profile adds data, but a manufacturer selling worldwide would need one device variant per fieldbus.

For safety communication on IO-Link there are three basic design options: tunnelling an existing FSCP from the IEC 61784-3 series across IO-Link, tunnelling a new universal FSCP across IO-Link, or a new lean dedicated safety interface solely between Device and Master that needs a safety gateway to reach the FSCPs. IO-Link Safety is the third option. [profibus](https://www.profibus.com/download/io-link-safety-system-extensions-1)

| Aspect | Classic OSSD on FS-DI | FSCP tunnelled over IO-Link | IO-Link Safety |
| --- | --- | --- | --- |
| Data beyond on/off | No | Yes | Yes (bidirectional, safe and non-safe mixed) |
| Device variants per fieldbus | One per interface type | One per FSCP | One for all FSCPs |
| Parameters, diagnostics, identity | None | Yes | Yes (IODD, Data Storage) |
| Safety layer endpoints | Module-level | Device to F-Host | Device to FS-Master (gateway to FSCP) |

**Key Points**

- The standardized OSSD variant (OSSDe) lets the same FS-Device also run on classic FS-DI modules, so one device type covers both worlds. At least one FS-Master with a gateway to the relevant FSCP is needed for a given fieldbus. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)
- The safety layer is specified only between FS-Master and FS-Device. Exchange with the upper-level safety system goes through a gateway on the FS-Master side. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)
- The specification targets applications up to SIL 3 (IEC 61508) or PL e (ISO 13849), and the concept has been approved by TÜV-SÜD and IFA. [din](https://din.de/en/wdc-proj:din21:337266486)

---

### Standards and Specification Versions

| Document | Relevance |
| --- | --- |
| IO-Link Safety, System Extensions V1.0 | First published in April 2017, after the safe communication concept was confirmed by TÜV-SÜD. |
| IO-Link Safety, System Extensions V1.1.3 | Dated March 2022 and referenced by the test specification together with IEC 61131-9:2022 and IO-Link Interface and System V1.1.3 (June 2019). |
| IEC 61139-2:2022 | Industrial networks, Single-drop digital communication interface, Part 2: Functional safety extensions (EN IEC 61139-2:2022). [Unverified: how the IEC 61139 numbering relates to the base SDCI standard IEC 61131-9. Check the IEC catalogue.] |
| IO-Link Safety, Test and Assessment Specification | Version 1.1.4 is published and covers FS-Device and FS-Master test cases, including FSP and FST parameter tests. |
| IEC 61784-3 series | Defines FSCPs, the communication error model, and residual error calculations |
| IEC 61508, ISO 13849-1, IEC 62061 | Functional safety of electrical systems and machinery |
| IEC 61000-6-7, IEC 61010-2-201 | EMC requirements for FS-Master and FS-Devices without product standards, and electrical safety (SELV/PELV). [Functional safety +4](https://www.computer-automation.de/sensor-technology/safe-shutdown-via-io-link-safety.htm) |

The specification version a product implements, and any resolved change requests, must be checked against the current IO-Link Community release.

---

### System Architecture

#### Roles

| Role | Description |
| --- | --- |
| **FS-Device** | A safety sensor, actuator, or mechatronic device with a Safety Communication Layer (SCL) on top of the IO-Link Device stack |
| **FS-Master** | An IO-Link Master with SCL instances per port, a Standardized Master Interface (SMI), and a gateway to an FSCP or a local safety controller |
| **SCL** | Safety Communication Layer, the safety protocol engine that builds and checks Safety PDUs (SPDUs) |
| **Gateway** | Maps SPDU content to an FSCP (for example PROFIsafe) and back |
| **FS-Master Tool** | Engineering tool that reads IODDs with safety parameters and configures ports |
| **Dedicated Tool** | A small PC program shipped with the FS-Device that calculates the CRC over technology parameters |

```mermaid
flowchart LR
    subgraph DEV["FS-Device"]
        TECH["Safety technology (sensing, actuation)"]
        DSCL["Device SCL"]
        DSTACK["IO-Link Device stack"]
        TECH <--> DSCL
        DSCL <--> DSTACK
    end
    subgraph MST["FS-Master"]
        MSTACK["IO-Link Master port stack"]
        SPLIT["Splitter and composer"]
        MSCL["Master SCL (per port)"]
        SMI["Standardized Master Interface"]
        GW["Gateway to FSCP"]
        MSTACK <--> SPLIT
        SPLIT <--> MSCL
        MSCL <--> SMI
        SMI <--> GW
    end
    DSTACK <-->|"Black channel: IO-Link point-to-point"| MSTACK
    GW <-->|"FSCP, for example PROFIsafe"| PLC["Safety controller (FS-PLC)"]
```

#### Standardized Master Interface (SMI)

The SMI is a set of standardized services between the Master and the gateway or upper layers. It covers Master identification, Configuration Management, Data Storage, acyclic read/write, diagnosis (Events), and Process Data exchange. For IO-Link Safety, some services are extended: Configuration Management also handles access authorization and the verification record, acyclic services provide port power OFF/ON, and Process Data services carry SPDUs alongside non-safety Process Data. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

The SMI harmonizes FS-Master behavior across vendors. It also lets one FS-Master Tool work with FS-Masters of different brands and brings parts of the safety assessment forward to the specification level.

#### Splitter and Composer

The splitter extracts the SPDU from an incoming IO-Link message. The composer combines an SPDU with non-safety Process Data into an outgoing IO-Link message. This is why one IO-Link Process Data block can carry both safe and non-safe values. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

---

### Black Channel Principle and Preconditions

The IO-Link transport is not safety-rated. Its own parity and checksum are treated as unqualified. The SCL adds its own protection and assumes only these transport properties:

- Cyclic Process Data exchange and a 1:1 relationship between sender and receiver through the point-to-point link. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)
- No store-and-forward network elements and no wireless transmission between FS-Master port and FS-Device. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)
- Safety communication runs on the primary signal line only and works at all three IO-Link bit rates (COM1 at 4.8 kbit/s, COM2 at 38.4 kbit/s, COM3 at 230.4 kbit/s).

#### Modifications to Basic IO-Link Startup

- FS-Devices often need more than the standard wake-up readiness time because of extensive safety self-tests after power-on. The FS-Master therefore delays the wake-up procedure until the FS-Device signals readiness with a "Ready pulse". [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)
- The FS-Master can switch port power OFF and ON, for example to break a dead-lock when OSSD operation is involved. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

---

### Safety Measures

IEC 61784-3 defines a model of communication errors that a safety layer must handle. The table maps those errors to the IO-Link Safety measures [the mapping is an interpretation of the error model against the measures listed in the System Description].

| Communication error | Primary measure |
| --- | --- |
| Corruption | CRC signature over safe data and safety code |
| Unintended repetition | Message counter |
| Incorrect sequence | Message counter |
| Loss | Message counter, watchdog |
| Unacceptable delay | Watchdog timer |
| Insertion (foreign message) | Counter, CRC, authentication |
| Masquerade or misrouting | Authentication (FSCP connection ID, port number) |

The measures are: numbering of messages (the FS-Master uses a recurring 3-bit counter, the FS-Device keeps its own counter synchronized at protocol start and answers with a one's complement value); a watchdog that restarts whenever a new message with a new subsequent number arrives; authentication at protocol start-up covering the FSCP connection ID and the port number, with only the port number checked cyclically; and a CRC signature across process data and safety code. The three attributes protected are timeliness, authenticity, and integrity. The protocol uses explicit transmission of these safety measures. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)[io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

#### Residual Error Rate

IEC 61784-3 evaluates a safety layer by its residual error rate $\Lambda$, the rate of undetected communication errors:

$$\Lambda = m \cdot R(p) \cdot \nu$$

Here $m$ is the number of connections, $R(p)$ is the residual error probability per message at bit error probability $p$, and $\nu$ is the message rate per hour. The SPDU message rate for an update time $T_{SPDU}$ is:

$$\nu = \frac{3600\,\text{s/h}}{T_{SPDU}}$$

For $T_{SPDU} = 2.3\,\text{ms}$, $\nu \approx 1.57 \times 10^{6}\,\text{h}^{-1}$. For $T_{SPDU} = 9.2\,\text{ms}$, $\nu \approx 3.9 \times 10^{5}\,\text{h}^{-1}$.

As a heuristic, a fully random corruption slips past an $n$-bit CRC with probability about $2^{-n}$. That is $2^{-16} \approx 1.5 \times 10^{-5}$ for a 16-bit CRC and $2^{-32} \approx 2.3 \times 10^{-10}$ for a 32-bit CRC [Inference: simplified heuristic. The real $R(p)$ depends on the polynomial, message length, and error model, and the assessment body evaluates it]. This is one reason the long format uses a 32-bit CRC.

---

### Safety PDU (SPDU) Format

#### Structure

An FS-Master or FS-Device message consists of the SPDU, built from four partitions, followed by an optional non-safety PDU. The first partition holds the safe process data (FS-PDout or FS-PDin), coded as BooleanT, IntegerT(16), or IntegerT(32), most significant octets or bits first, with padding bits set to 0. Three partitions form the safety code: a 1-octet port number, a 1-octet Control/Status field containing the 3-bit counters, and a CRC signature of 16 bits for short data or 32 bits for longer data. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-labelledby="spdu-t1">
<title id="spdu-t1">IO-Link Safety SPDU Formats (svg_diagram)</title>
<rect width="760" height="340" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">IO-Link Safety SPDU Formats (svg_diagram)</text>
<text x="30" y="58" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Short format: CRC-16 (FS-PD up to 3 octets, SPDU up to 7 octets)</text>
<rect x="30" y="68" width="200" height="56" fill="#f0f7ee" stroke="#333333" />
<text x="130" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">FS-PD</text>
<text x="130" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">0 to 3 octets</text>
<rect x="230" y="68" width="70" height="56" fill="#fdf6e8" stroke="#333333" />
<text x="265" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Port</text>
<text x="265" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">1 octet</text>
<rect x="300" y="68" width="90" height="56" fill="#eef3fb" stroke="#333333" />
<text x="345" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ctrl / Status</text>
<text x="345" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">1 octet</text>
<rect x="390" y="68" width="80" height="56" fill="#fbeaea" stroke="#333333" />
<text x="430" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CRC-16</text>
<text x="430" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">2 octets</text>
<rect x="470" y="68" width="260" height="56" fill="#f4f4f4" stroke="#333333" stroke-dasharray="5,3" />
<text x="600" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Non-safety PD (optional)</text>
<text x="600" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">fills the remaining Process Data</text>
<text x="30" y="168" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Long format: CRC-32 (FS-PD up to 25 octets, SPDU up to 31 octets)</text>
<rect x="30" y="178" width="290" height="56" fill="#f0f7ee" stroke="#333333" />
<text x="175" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">FS-PD</text>
<text x="175" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">up to 25 octets</text>
<rect x="320" y="178" width="70" height="56" fill="#fdf6e8" stroke="#333333" />
<text x="355" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Port</text>
<text x="355" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">1 octet</text>
<rect x="390" y="178" width="90" height="56" fill="#eef3fb" stroke="#333333" />
<text x="435" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ctrl / Status</text>
<text x="435" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">1 octet</text>
<rect x="480" y="178" width="110" height="56" fill="#fbeaea" stroke="#333333" />
<text x="535" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CRC-32</text>
<text x="535" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">4 octets</text>
<rect x="590" y="178" width="140" height="56" fill="#f4f4f4" stroke="#333333" stroke-dasharray="5,3" />
<text x="660" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Non-safety PD</text>
<text x="660" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">optional</text>
<text x="30" y="272" font-family="Arial, sans-serif" font-size="11" fill="#111111">FS-Master to FS-Device: Control octet = flags + 3-bit M-counter (FS-PDout)</text>
<text x="30" y="290" font-family="Arial, sans-serif" font-size="11" fill="#111111">FS-Device to FS-Master: Status octet = flags + 3-bit D-counter (FS-PDin)</text>
<text x="30" y="312" font-family="Arial, sans-serif" font-size="11" fill="#111111">The whole message travels as ordinary IO-Link Process Data (black channel). The octet counts follow the System Description.</text>
</svg>

The safe process data partition holds at most 3 octets in the short format and at most 25 octets in the long format. The format is selected by a protocol parameter (see the parameter section). The V1.0 specification text lists the two variants as CRC-16 with up to 4 octets of safety I/O data and CRC-32 with up to 26 octets. The extra octet corresponds to the port number, so the specification text and the System Description count the same frame differently [Unverified: counting convention in the current specification revision]. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)[scribd](https://www.scribd.com/document/654575951/IO-Link-Safety-System-Extensions-10092-V10-Apr17)

| Field | Short format | Long format |
| --- | --- | --- |
| FS process data | 0 to 3 octets | up to 25 octets |
| Port number | 1 octet | 1 octet |
| Control / Status | 1 octet | 1 octet |
| CRC signature | 2 octets (16 bit) | 4 octets (32 bit) |
| Maximum SPDU length | 7 octets | 31 octets |
| Typical use | Shutdown bits, OSSD-like signals | Measured values, setpoints |

The non-safety PDU fills what remains of the IO-Link Process Data, which is limited to 32 octets per direction [Inference: the SPDU and the non-safety PDU share that limit].

#### Counters and Control/Status Octet

- The FS-Master increments a recurring 3-bit counter ($0 \ldots 7$ and wrapping) in the Control octet of each new SPDU.
- The FS-Device keeps its own counter, synchronized at protocol start, and answers in the Status octet with a one's complement value [Unverified: exact bit positions within the Control and Status octets].
- A receiver accepts an SPDU only if its counter is the expected next value. A repeated, skipped, or out-of-order counter is a communication error.
- The Control octet carries an "Activate safe state" flag and the Status octet carries a "Safe state activated" flag. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

---

### Safe State Handling and Services

The FS-Master services exchange FS-PDout and FS-PDin. During start-up, or when an error occurs, the actual process data are replaced by default safe data (SDout, SDin), which are all zeros so that the receiver is forced into a safe state, for example de-energized. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

| Service | Purpose |
| --- | --- |
| FS-PDin / FS-PDout exchange | Cyclic safe data transfer |
| Safe data substitution (SD) | Force all-zero values on start-up and on errors |
| Activate safe state | A Control flag for devices where "de-energize" is not the only safe state (for example a reduced speed) |
| Safe state activated | A Status flag with which the device reports that the safe state is active |
| AckReq / Ack | The layer tells the FSCP that operator acknowledgment is pending, and an acknowledgment can be passed back from the FSCP. The device receives the indication too, for example for an optional LED. |
| SCL Fault | Passes SCL diagnostic information to the device technology. |
| Counter notification | Informs the technology about new counter values [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)[io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf) |

A device's demand for a safety reaction must last long enough to be transmitted over the safety communication, at least two increments of the counter. A short demand pulse, such as a brief break of a light curtain, must therefore be stretched by the device technology, and the counter notification service supports that. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

Communication errors make the FS-Master SCL switch into a safe state. A safety function is normally not allowed to return to normal operation without human interaction. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

```mermaid
stateDiagram-v2
    [*] --> Startup: Port power on
    Startup --> Cyclic: Parameters verified and counters synchronized
    Startup --> SafeState: Verification failed
    Cyclic --> Cyclic: Valid SPDU, watchdog restarted
    Cyclic --> SafeState: CRC error, wrong counter, wrong port, or watchdog expiry
    SafeState --> AckPending: Cause cleared, valid SPDUs resume
    AckPending --> Cyclic: Operator acknowledgment
    SafeState --> Startup: Port restart or power cycle
```

[Inference: this diagram is a simplified teaching model. The normative state machines in the specification contain more states, such as handling of CRC errors and power cycling.]

---

### Startup, Authentication, and Verification

After power-on and the safety self-tests, the FS-Device signals readiness for wake-up. The FS-Master establishes communication and checks the FS-Device's parameters through Data Storage. It then sends the verification record for the safety checks. Cyclic Process Data exchange starts, and the SCL begins operating, when authentication and parameterization are correct. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

```mermaid
sequenceDiagram
    participant D as FS-Device
    participant M as FS-Master port
    participant G as Gateway and FSCP
    D->>D: Power on, safety self-tests
    D-->>M: Ready pulse (device ready for wake-up)
    M->>D: Wake-up, IO-Link startup, identity check
    M->>D: Data Storage check (restore parameters if needed)
    M->>D: Verify Record (FSP_VerifyRecord)
    D->>D: Check parameters, authenticity, I/O structure
    alt Verification passed
        D-->>M: Accepted, cyclic exchange enabled
        M->>G: FS-PDin with safe data SD until first valid SPDU
        loop Each cycle
            M->>D: SPDU (FS-PDout, port, control, CRC)
            D-->>M: SPDU (FS-PDin, port, status, CRC)
            M->>G: FS-PDin
        end
    else Verification failed
        D-->>M: Safety function stays in safe state
        M->>G: Passivate port (safe data)
    end
```

At each port start-up the FS-Master sends a "Verify Record" so that the FS-Device can check that its stored parameters are correct, the authenticity (FSCP and port number) matches, and the I/O data structure matches. This allows IO-Link Safety to use the IO-Link Data Storage mechanism unchanged, so defective FS-Devices can be replaced without tools. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

---

### Protocol Parameters (FSP) and Technology Parameters (FST)

Protocol parameters carry the prefix "FSP_" (or "FSCP_" for FS-Master authenticity data). They adjust SCL behavior and check correct assignment, and they are arranged in three records. The Index range reserved for IO-Link Safety contains 255 Indices, 0x4200 to 0x42FF. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)[scribd](https://www.scribd.com/document/654575951/IO-Link-Safety-System-Extensions-10092-V10-Apr17)

| Parameter | Type and range | Meaning |
| --- | --- | --- |
| `FSCP_Authenticity1`, `FSCP_Authenticity2` | Unsigned32 each | FSCP connection ID of the FS-Master (codename of the FSCP network participant) |
| `FSP_Port` | Unsigned8, 1 to 255 | Port number the device expects |
| `FSP_AuthentCRC` | Unsigned16 | CRC over the complete authenticity record |
| `FSP_ProtVersion` | Unsigned8, 1 to 255 | Version of the IO-Link Safety protocol |
| `FSP_ProtMode` | Unsigned8 | Short format (16-bit CRC) or long format (32-bit CRC) |
| `FSP_WatchdogTime` | Unsigned16, 1 to 65535 | Watchdog time of FS-Master and FS-Device, in ms |
| `FSP_IO_StructCRC` | Unsigned16 | CRC over the FS I/O data description |
| `FSP_TechParCRC` | Unsigned16 | CRC over the technology parameters |
| `FSP_ProtParCRC` | Unsigned16 | CRC securing the protocol record |
| `FSP_VerifyRecord` | Record | Hidden, diverse verification at startup |

(Types and ranges are from the FSCP integration white paper and the System Description. The white paper names the watchdog `FSP_WatchdogTime`, the System Description calls it `FSP_Watchdog`. Offsets and exact Indices must be taken from the specification.)

The V1.0 text defines the two format codes as 0x01 for 0 to 4 octets of FS I/O data with a 16-bit CRC, and 0x02 for 0 to 26 octets with a 32-bit CRC. [scribd](https://www.scribd.com/document/654575951/IO-Link-Safety-System-Extensions-10092-V10-Apr17)

#### Technology Parameters and the Dedicated Tool

Parameters for the device technology (such as a light curtain or proximity switch) and their permitted ranges are defined in the IODD and should carry the prefix "FST". The user adjusts them with an FS-Master Tool during commissioning and testing. A simple PC program, the "Dedicated Tool", ships with the FS-Device and IODD. It calculates a CRC signature across all technology parameter values in a safe manner. The result can be copied into `FSP_TechParCRC`, and the FS-Device compares it with its locally calculated signature. The Device Tool Interface (DTI) standardizes how tools invoke Dedicated Tools and transfer parameter values. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)[io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

The point of this arrangement is that safety-relevant technology parameters are verified by an independent calculation path, not just by the same tool that wrote them.

**Example**

Illustrative IODD fragment for a technology parameter (the Index is a vendor-range example, and the FSP records themselves are defined by the specification and delivered in the vendor's IODD):

```xml
<Variable id="V_FST_ResponseDelay" index="128" accessRights="rw" defaultValue="10">
  <Datatype xsi:type="UIntegerT" bitLength="16">
    <ValueRange lowerValue="1" upperValue="1000"/>
  </Datatype>
  <Name textId="TN_FST_ResponseDelay"/>
  <Description textId="TD_FST_ResponseDelay"/>
</Variable>
```

#### Commissioning and Replacement Scenarios

Besides regular start-up, the specification covers OSSDe operation, commissioning in "testing" mode, commissioning in "armed" mode, FS-Device replacement, and misconnection of configured FS-Devices. Some parameters, such as the authenticity data and `FSP_TechParCRC`, take special values during commissioning scenarios for locking and unlocking, and commissioning is expected to be supervised by personnel. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

| Scenario | Typical behavior [Inference: summarized, verify in the specification] |
| --- | --- |
| Commissioning, testing | The device can be used under supervision with special unlock values, and the final binding is not yet in place |
| Commissioning, armed | Final authenticity and CRC values are written, and the device binds to its FSCP connection and port |
| Replacement with identical type | Data Storage restores parameters, the Verify Record confirms authenticity, port, and technology CRC |
| Misconnection (device on the wrong port) | Port number check fails, so the device does not enter safe operation |

---

### OSSDe Operation and Migration

IO-Link Safety specifies the secondary signal line of IO-Link (pin 2) for redundant signal operation together with the primary signal line (pin 4). This standardized interface is called OSSDe. Safety communication itself uses only the primary line. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-labelledby="ossde-t1">
<title id="ossde-t1">FS-Device Port Wiring in Both Modes (svg_diagram)</title>
<rect width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">FS-Device Port Wiring in Both Modes (svg_diagram)</text>
<rect x="40" y="50" width="170" height="210" rx="8" fill="#eef3fb" stroke="#333333" />
<text x="125" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">FS-Master port</text>
<text x="125" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">or FS-DI module</text>
<rect x="550" y="50" width="170" height="210" rx="8" fill="#f0f7ee" stroke="#333333" />
<text x="635" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">FS-Device</text>
<text x="635" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">dual-mode capable</text>
<line x1="210" y1="120" x2="550" y2="120" stroke="#333333" stroke-width="2" />
<text x="380" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pin 1: L+ (24 V supply)</text>
<line x1="210" y1="165" x2="550" y2="165" stroke="#333333" stroke-width="2" />
<text x="380" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pin 4 (C/Q): IO-Link Safety frames or OSSDe signal 1</text>
<line x1="210" y1="205" x2="550" y2="205" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" />
<text x="380" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pin 2: OSSDe signal 2 (redundant, OSSDe mode only)</text>
<line x1="210" y1="245" x2="550" y2="245" stroke="#333333" stroke-width="2" />
<text x="380" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pin 3: L- (0 V)</text>
<text x="380" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Dashed line: used only when the device runs as OSSDe on a classic FS-DI port</text>
<text x="380" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pin 5 is not used on 4-pin connections</text>
</svg>

OSSDe assumes redundant and equivalent switching signals generated by solid-state electronics, with test pulses limited to a maximum length of 1000 µs according to type C and class 1 of the ZVEI position paper CB24I. This keeps FS-Master ports and FS-DI modules simple, for example by allowing fixed filter times. A device meant for FS-DI modules can also use basic IO-Link communication solely for parameterization. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

The migration path runs from OSSDe to IO-Link Safety, in the same way that basic IO-Link migrates from SIO (the standard input/output switching mode) to IO-Link communication. Whether pin 2 is available as a second input depends on the port type of the FS-Master or module [Inference: IO-Link Class A ports keep pin 2 for an optional signal, but check the product documentation].

---

### Gateway to the FSCP

The FS-Master maps FS-Device safe data into an FSCP message so that a safety controller sees the FS-Device much like a conventional safety I/O module.

- The mapping model allows bit-based data structures to be packed efficiently into one FSCP message, like an FS-DI module, while more complex data structures can be mapped to separate FSCP messages. It also provides for mapping non-safety Process Data and diagnosis information (Events). [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)
- If an FSCP supports channel-granular passivation, the mapping should take port-specific passivation of IO-Link Safety into account. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)
- An FS-Master can offer a local safety controller, which permits local safety logic in conjunction with higher-level safety functions. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

An FSCP-specific integration white paper for FSCP 3 (PROFIsafe) describes concepts such as a Linking Module, a predefined I/O data container (`FS_Struct`), SCL mapping for a "general FS-Device", and a "HUB FS-Device" terminal that can carry several safety inputs on one port.

```mermaid
flowchart TD
    ENG["Engineering system: FS-Master Tool, IODD, Dedicated Tool"]
    PLC["Safety controller (F-Host)"]
    subgraph IOD["FS-Master (fieldbus IO device with gateway)"]
        GWL["FSCP layer, for example PROFIsafe"]
        MAP["FS I/O mapping"]
        SCL1["SCL port 1"]
        SCL2["SCL port 2"]
        GWL <--> MAP
        MAP <--> SCL1
        MAP <--> SCL2
    end
    DEV1["FS-Device 1 (IO-Link Safety)"]
    DEV2["FS-Device 2 (OSSDe, FS-DI mode)"]
    PLC <-->|"Safety fieldbus"| GWL
    SCL1 <-->|"IO-Link Safety"| DEV1
    SCL2 <-->|"OSSDe on pins 4 and 2"| DEV2
    ENG -.->|"Port configuration and parameters"| IOD
```

---

### Timing and Response Time

#### SPDU Update Time

The SPDU travels inside IO-Link Process Data, so its update time depends on the IO-Link cycle time $T_{cycle}$ and on how many Process Data octets fit into one M-sequence. For an SPDU with $N_{SPDU}$ octets and $n_{PD}$ Process Data octets per M-sequence:

$$T_{SPDU} \approx \left\lceil \frac{N_{SPDU}}{n_{PD}} \right\rceil \cdot T_{cycle}$$

[Unverified: whether and how Process Data longer than one M-sequence is segmented depends on the M-sequence type of the Device. Check the Device's M-sequence capability.]

| Case (illustrative, $T_{cycle} = 2.3\,\text{ms}$) | $N_{SPDU}$ | M-sequences | $T_{SPDU}$ |
| --- | --- | --- | --- |
| Short SPDU in one M-sequence | 7 | 1 | 2.3 ms |
| Short SPDU, 2 octets per M-sequence | 7 | 4 | 9.2 ms |
| Long SPDU, 2 octets per M-sequence | 31 | 16 | 36.8 ms |

#### Safety Function Response Time

For the entire safety function, the worst-case response time is the sum of all stages from the physical event to the actuator reaction:

$$T_{SFRT} = T_{sense} + T_{FSDev} + T_{IOL,up} + T_{FSM} + T_{GW} + T_{FSCP} + T_{logic} + T_{FSCP,down} + T_{IOL,down} + T_{act}$$

Here $T_{IOL,up}$ and $T_{IOL,down}$ are the IO-Link SPDU transfer times in each direction, $T_{FSM}$ is the FS-Master SCL and gateway processing, and $T_{FSCP}$ covers the fieldbus. Terms are shown for the general case of a remote FS-Device, an FSCP, and a remote controller; fewer terms apply if a local safety controller in the FS-Master is used.

**Key Points**

- The IODD of an FS-Device can carry safety information such as systematic safety level (PL / SIL), the probability of a dangerous failure per hour (PFH), and the device response time, so engineering tools can calculate safety functions. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)
- The watchdog time $T_{WD}$ must exceed the worst-case SPDU update time with margin for transport jitter. A longer $T_{WD}$ makes the fault reaction slower, so choose it as short as the application permits [Inference].
- The demand duration of a safety request must span at least two counter increments, so very short input pulses need to be extended by the device. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

---

### Implementation Example: SPDU Protection Model

**Example**

The following Python script models the protective measures: message counter, port authentication, CRC, safe data substitution, and watchdog. It is a teaching model, not an implementation of the specification. The CRC polynomial and initial value of the real protocol, the exact Control octet layout, and the resynchronization rules differ.

```python
import zlib

def crc16(data: bytes, poly: int = 0x1021, init: int = 0xFFFF) -> int:
    crc = init
    for b in data:
        crc ^= b << 8
        for _ in range(8):
            if crc & 0x8000:
                crc = ((crc << 1) ^ poly) & 0xFFFF
            else:
                crc = (crc << 1) & 0xFFFF
    return crc

def crc32(data: bytes) -> int:
    return zlib.crc32(data) & 0xFFFFFFFF

def build_spdu(pd: bytes, port: int, counter: int, long_fmt: bool) -> bytes:
    body = pd + bytes([port, counter & 0x07])      # FS-PD | port | control (counter only)
    if long_fmt:
        return body + crc32(body).to_bytes(4, "big")
    return body + crc16(body).to_bytes(2, "big")

class FSReceiver:
    def __init__(self, port: int, long_fmt: bool, pd_len: int):
        self.port, self.long_fmt, self.pd_len = port, long_fmt, pd_len
        self.expected = 0
        self.safe_data = bytes(pd_len)             # SD = all zeros

    def _fault(self, why: str):
        return "FAULT:" + why, self.safe_data

    def receive(self, frame: bytes):
        crc_len = 4 if self.long_fmt else 2
        if len(frame) != self.pd_len + 2 + crc_len:
            return self._fault("length")
        body, crc = frame[:-crc_len], int.from_bytes(frame[-crc_len:], "big")
        calc = crc32(body) if self.long_fmt else crc16(body)
        if calc != crc:
            return self._fault("CRC")
        if body[-2] != self.port:
            return self._fault("port")
        if (body[-1] & 0x07) != self.expected:
            return self._fault("sequence")
        self.expected = (self.expected + 1) & 0x07
        return "OK", body[:self.pd_len]

def watchdog_expired(last_ms: float, now_ms: float, wd_ms: float) -> bool:
    return (now_ms - last_ms) > wd_ms

PORT = 3
PD = bytes([0x05, 0x00, 0x00])

def show(label, result):
    print(label, "->", result[0], "| data =", result[1].hex())

f = [build_spdu(PD, PORT, n, False) for n in range(3)]
print("Short SPDU length:", len(f[0]), "octets")
print("Long SPDU length :", len(build_spdu(bytes(25), PORT, 0, True)), "octets")

rx = FSReceiver(PORT, False, 3)
show("1a normal, counter 0", rx.receive(f[0]))
show("1b normal, counter 1", rx.receive(f[1]))
show("2 replayed counter 1", rx.receive(f[1]))

rx = FSReceiver(PORT, False, 3)
rx.receive(f[0])
bad = bytearray(f[1]); bad[0] ^= 0x01
show("3 corrupted PD bit", rx.receive(bytes(bad)))

rx = FSReceiver(PORT, False, 3)
show("4 frame from other port", rx.receive(build_spdu(PD, 5, 0, False)))

rx = FSReceiver(PORT, False, 3)
rx.receive(f[0])
show("5 lost message", rx.receive(f[2]))

PDL = bytes(range(25))
rxl = FSReceiver(PORT, True, 25)
l0, l1 = build_spdu(PDL, PORT, 0, True), build_spdu(PDL, PORT, 1, True)
print("6a long format ->", rxl.receive(l0)[0])
badl = bytearray(l1); badl[12] ^= 0x10
print("6b long, corrupted ->", rxl.receive(bytes(badl))[0])

print("7 watchdog 14 ms > 10 ms ->",
      "FAULT:watchdog" if watchdog_expired(0, 14, 10) else "OK")
```

**Output**

```text
Short SPDU length: 7 octets
Long SPDU length : 31 octets
1a normal, counter 0 -> OK | data = 050000
1b normal, counter 1 -> OK | data = 050000
2 replayed counter 1 -> FAULT:sequence | data = 000000
3 corrupted PD bit -> FAULT:CRC | data = 000000
4 frame from other port -> FAULT:port | data = 000000
5 lost message -> FAULT:sequence | data = 000000
6a long format -> OK
6b long, corrupted -> FAULT:CRC
7 watchdog 14 ms > 10 ms -> FAULT:watchdog
```

In scenario 4, the frame carries a valid CRC (it was built correctly for port 5), so only the port authentication check catches it. In every fault case the receiver outputs the all-zero safe data, as in the specified default behavior.

---

### Comparison with Other Safety Communication Technologies

| Technology | FSCP family | Scope | Typical transport |
| --- | --- | --- | --- |
| IO-Link Safety | Dedicated lean protocol, gateway to FSCPs | Point-to-point, FS-Master port to FS-Device | IO-Link (black channel) |
| PROFIsafe | CPF 3 (FSCP 3/x) | F-Host to F-Device, end-to-end | PROFIBUS, PROFINET |
| CIP Safety | CPF 2 (FSCP 2/x) | Safety originator to target | EtherNet/IP, DeviceNet |
| FSoE (Fail Safe over EtherCAT) | CPF 12 (FSCP 12/x) | Safety master to safety slave | EtherCAT |

The key difference is positioning. The upper-level FSCPs run between controller and remote I/O, while IO-Link Safety is the last-meter link between a Master port and a small device, and the FS-Master translates between the two.

---

### Applications

Typical FS-Device candidates include proximity, strain, torque, and pressure sensors, encoders, light curtains, laser scanners, digital cameras, emergency stop devices with self-testing, operator panels, intelligent grippers, switchgear, motor starters, and intelligent drives. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

- **Compact remote I/O:** one FS-Master type replaces several fail-safe module types.
- **Mixed safe/non-safe devices:** for example a control panel with an E-Stop button and standard buttons on one cable.
- **Mechatronic modules:** prewired, multi-function actuator-sensor devices.
- **Condition monitoring:** built-in diagnostics through the standard IO-Link channels alongside the safety function.

---

### Assessment, Certification, and Responsibility

The IO-Link Community states that a non-safety device does not become suitable for safety applications merely by using IO-Link and a safety communication layer. Appropriate development processes under safety standards, or certification by an assessment body, are required, and the manufacturer is responsible for the correct implementation of the safety communication layer according to IEC 61508 or ISO 13849-1. Assessment bodies named in the System Description include TÜV, IFA, SP, SUVA, HSE, and FM/UL. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)

The Test and Assessment specification provides the conformity test cases and test environments for FS-Masters and FS-Devices as a precondition for the safety assessment, and it refers to the common IO-Link Test specification for the non-safety parts. Its test groups include FS-Device OSSD tests (voltages, currents, timings), DL protocol tests, PREOPERATE and OPERATE tests, ISDU tests for FSP and FST parameterization, and IODD verification tests. [profibus](https://profibus.com/download/io-link-safety-test-assessment-specification)[io-link](https://io-link.com/fileadmin/user_upload/Downloads/System_Extensions/IO-Link_Safety_Test-Spec_10162_V114_Oct24.pdf)

[Inference: the IO-Link Community does not itself certify safety. A conformity test shows interoperability, and the safety assessment by a notified or recognized body is a separate step.]

---

### Security Considerations

Functional safety and cybersecurity are separate properties. The SCL protects against random and systematic communication faults. It does not provide confidentiality or cryptographic authentication against an attacker, and the black channel remains an ordinary IO-Link link [Inference: for the wired V1.x protocol, based on the described measures of counters, CRC, and port or FSCP identifiers]. Protect FS-Master engineering interfaces, tool access, and fieldbus connections with access control and network segmentation, as described in the IEC 62443 series. By contrast, the wireless safety variant, IO-Link Wireless Safety, adds a Message Authentication Code for integrity and authentication alongside the CRC. [arxiv](https://arxiv.org/pdf/2405.14552)

---

### Best Practices

- **Choose the format deliberately.** Use the short format for bit-based safe signals and the long format for measured values or setpoints, and keep the safe data as small as the function allows.
- **Set the watchdog from analysis.** Derive `FSP_WatchdogTime` from the worst-case SPDU update time plus margin, and include it in the response-time calculation.
- **Treat the Dedicated Tool as part of the safety process.** Calculate and record the technology parameter CRC at commissioning, and re-verify after any change.
- **Use the specified verification chain.** Do not bypass the Verify Record and authenticity checks to make a replacement "just work".
- **Keep the transport simple.** Use direct cabling from the FS-Master port to the FS-Device, with no store-and-forward element and no wireless link in between.
- **Validate the whole safety function.** Check the sensor, the IO-Link Safety link, the gateway, the FSCP, the logic, and the actuator, including the aggregate response time and PFH.
- **Plan for acknowledgment.** Decide where the operator acknowledgment (Ack) is generated, and how the AckReq indication is shown.
- **Test replacement and misconnection.** Swap a device on a test port and move a device to another port to confirm the expected behavior.
- **Retain documentation.** Keep the IODD, the CRC values, the assessment documents, and the product's safety manual together with the machine file.

---

### Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| Device never leaves safe state after power-up | Verify Record failed: wrong port, wrong FSCP connection ID, or technology CRC mismatch |
| Safe data stuck at zero, port passivated | SCL fault such as CRC error, counter error, or watchdog expiry. Check wiring, EMC, and cycle time |
| Intermittent safety trips | Watchdog too short for the actual SPDU update time, or noisy cable and shield issues |
| Replacement device refuses to start | Technology CRC differs after replacement, or the device was commissioned for another port or FS-Master |
| Short sensor pulse never reaches the controller | Demand shorter than two counter increments, so the device technology must stretch the pulse |
| Device works on FS-DI but not on the FS-Master port (or the reverse) | Dual-mode configuration, port mode, or the FS-Master lacks a gateway for the required FSCP |
| IODD does not show safety parameters | A standard IODD tool is used instead of an FS-Master Tool that understands the safety parameter records |
| Response time exceeds the requirement | Segmented Process Data, long cycle time, or a long watchdog setting contributing to the fault reaction |

[Behavior varies by FS-Master, FS-Device, and FSCP implementation.]

---

**Conclusion**

IO-Link Safety turns the last meter of a safety circuit into a digital, parameterizable, and diagnosable link without requiring a separate device variant for each fieldbus. It achieves this by running a lean safety communication layer (message counters, watchdog, port and FSCP authentication, and a 16-bit or 32-bit CRC) over an unqualified IO-Link black channel, with the FS-Master gateway presenting the data to the FSCP of the plant. Engineering support comes from the IODD, the FST/FSP parameter records, the Dedicated Tool CRC, and standard Data Storage for tool-less device replacement. Correct use depends on respecting the transport preconditions, validating the complete safety function and its response time, and completing a safety assessment of the product and the machine.

**Related Topics**

- Functional safety fundamentals: IEC 61508 SIL, ISO 13849-1 PL, PFH, and diagnostic coverage
- IEC 61784-3 communication error model and residual error rate calculation
- PROFIsafe, CIP Safety, Fail Safe over EtherCAT, and OPC UA Safety
- IO-Link Device Data Storage and automatic Device replacement
- IO-Link Standardized Master Interface (SMI)
- IO-Link Wireless Safety
- OSSD interfaces and safety input modules (FS-DI)
- Safety function response time calculation and validation
- IODD structure and the IODD Checker
- IEC 62443 industrial cybersecurity