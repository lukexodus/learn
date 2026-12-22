## Logix Safety and CIP Safety


Logix Safety is Rockwell Automation's integrated safety architecture. A single Logix controller family (GuardLogix and Compact GuardLogix) runs both standard and safety-rated logic, and safety I/O, drives, and devices connect over CIP Safety. CIP Safety is the safety extension of the Common Industrial Protocol (CIP) and runs on EtherNet/IP, DeviceNet, and ControlNet. It is certified for use up to SIL 3 (IEC 61508) and PLe / Category 4 (ISO 13849-1) when the whole safety function is designed and validated accordingly. This reference covers functional safety fundamentals, controller architecture, the safety task and instruction set, the CIP Safety protocol, safety I/O, engineering workflow, a worked example, diagnostics, and best practices.

**Key Points**

- GuardLogix controllers use a 1oo2 (one-out-of-two) architecture. A primary processor and a safety partner execute and cross-check the safety logic, and the controller also runs standard (non-safety) tasks.
- Safety logic lives in a dedicated **safety task** (periodic only), uses **safety tags**, and is protected by a **safety signature** and **safety lock**.
- CIP Safety follows the **black channel** principle. The network is not trusted, and the safety layer in each endpoint detects corruption, loss, delay, repetition, insertion, and masquerade.
- Every CIP Safety node is identified by a **Safety Network Number (SNN)** combined with its node address, forming the **Unique Node Identifier (UNID)**.
- Safety connection timing (RPI, Timeout Multiplier, Network Delay Multiplier, Connection Reaction Time Limit) directly determines the safety system's reaction time.
- Catalog numbers, certified SIL/PL levels, firmware-dependent features, and timing limits vary by product and revision. Verify them in the product's safety certificate and the current Rockwell Automation safety reference manuals. [Version-dependent]

### Functional Safety Foundations

#### Relevant Standards

| Standard | Scope |
| --- | --- |
| IEC 61508 | Generic functional safety of electrical/electronic/programmable electronic systems (SIL 1 to 4) |
| IEC 62061 | Machinery functional safety (SIL-based, derived from IEC 61508) |
| ISO 13849-1 / -2 | Safety-related parts of control systems (Performance Level a to e, Categories B, 1, 2, 3, 4) |
| IEC 61511 | Process industry functional safety (safety instrumented systems) |
| IEC 61131-6 | Functional safety requirements for PLCs |
| IEC 61784-3 (-3-2 for CIP Safety) | Functional safety communication profiles (fieldbus safety layers) |
| IEC 60204-1 / ISO 13850 | Machine electrical equipment and emergency stop function |
| ISO 13855 | Positioning of safeguards relative to approach speed (safety distance) |

#### Safety Integrity Levels and Performance Levels

For high-demand or continuous mode, the target failure measure is the Probability of dangerous Failure per Hour (PFH).

| SIL (IEC 61508/62061) | PFH range (per hour) |
| --- | --- |
| SIL 3 | $10^{-8} \le PFH < 10^{-7}$ |
| SIL 2 | $10^{-7} \le PFH < 10^{-6}$ |
| SIL 1 | $10^{-6} \le PFH < 10^{-5}$ |

| PL (ISO 13849-1) | PFH_D range (per hour) |
| --- | --- |
| PLe | $10^{-8} \le PFH_D < 10^{-7}$ |
| PLd | $10^{-7} \le PFH_D < 10^{-6}$ |
| PLc | $10^{-6} \le PFH_D < 3\times10^{-6}$ |
| PLb | $3\times10^{-6} \le PFH_D < 10^{-5}$ |
| PLa | $10^{-5} \le PFH_D < 10^{-4}$ |

The PFH of a safety function built from series subsystems (sensor, logic solver, actuator) is approximately the sum of the subsystem values:

$$PFH_{SF} \approx PFH_{sensor} + PFH_{logic} + PFH_{comm} + PFH_{actuator}$$

Achieving a SIL or PL also depends on architectural constraints (hardware fault tolerance, safe failure fraction, diagnostic coverage, MTTFd, common cause failure measures) and on systematic capability. The PFH sum alone is not sufficient.

#### Stop Categories (IEC 60204-1)

| Category | Behavior |
| --- | --- |
| 0 | Immediate removal of power to actuators (uncontrolled stop) |
| 1 | Controlled stop with power available to stop, then power removed |
| 2 | Controlled stop with power maintained at standstill |

#### Safety Lifecycle Overview

```mermaid
flowchart TD
    A["Hazard identification and risk assessment"] --> B["Define safety functions and required SIL / PL"]
    B --> C["Safety Requirements Specification"]
    C --> D["Design: select controller, I/O, devices, architecture"]
    D --> E["Configure: safety I/O, SNNs, connections, safety logic"]
    E --> F["Verification: reaction time, PFH, architecture, code review"]
    F --> G["Validation: functional tests of every safety function"]
    G --> H["Safety signature recorded and safety lock applied"]
    H --> I["Operation, proof tests, maintenance"]
    I --> J{"Change required?"}
    J -- "Yes" --> K["Management of change: impact analysis, unlock, edit, re-verify, re-validate"]
    K --> F
    J -- "No" --> I
```

### Logix Safety Platform Overview

| Controller Family | Typical Catalog Series | Notes (verify per product certificate) |
| --- | --- | --- |
| GuardLogix 5560/5561 (legacy) | 1756-L61S, L62S, L63S with 1756-LSP | Older RSLogix 5000 era, safety partner module required |
| GuardLogix 5570 | 1756-L71S, L72S, L73S, L7xS with 1756-L7SP | Safety partner in the adjacent slot, SIL 3 / PLe |
| GuardLogix 5580 | 1756-L8xS (for example L81ES to L85ES) with 1756-L8SP | Higher performance, same safety model |
| Compact GuardLogix 5370 | 1769-L3xERMS family | Integrated safety in a compact controller |
| Compact GuardLogix 5380 | 5069-L3xxERMS2 / ERMS3 family | Compact controller with integrated safety, 5069 I/O |

Programming software is Studio 5000 Logix Designer (RSLogix 5000 for older releases). Required software version depends on the controller and firmware.

#### Hardware Safety Architecture

- **1oo2 redundancy:** The primary controller and safety partner (or the two internal channels in compact models) execute the safety logic independently and compare results. Any mismatch causes a safety fault.
- **Diagnostics:** Memory tests, instruction execution tests, and inter-processor communication checks run continuously. Details vary by model.
- **Safe state:** Safety outputs de-energize on a safety fault, communication loss, or connection timeout. The design assumes de-energized equals safe.
- **Separation of standard and safety:** Safety logic and safety data are partitioned from standard logic. Standard tasks cannot write to safety tags.

### System Architecture Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 410" width="780" height="410" role="img" aria-label="Logix Safety and CIP Safety System Architecture (svg_diagram)">
<title>Logix Safety and CIP Safety System Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="410" fill="#ffffff" />
<text x="390" y="20" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Logix Safety and CIP Safety System Architecture (svg_diagram)</text>
<rect x="215" y="35" width="350" height="130" rx="8" fill="#eef2ff" stroke="#333333" stroke-width="1.5" />
<text x="390" y="55" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">GuardLogix: primary controller + safety partner (1oo2)</text>
<rect x="230" y="70" width="150" height="75" rx="6" fill="#dbeafe" stroke="#333333" />
<text x="305" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Standard tasks</text>
<text x="305" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">continuous / periodic / event</text>
<text x="305" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">standard tags</text>
<rect x="400" y="70" width="150" height="75" rx="6" fill="#fde68a" stroke="#333333" />
<text x="475" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safety task</text>
<text x="475" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">periodic, safety tags</text>
<text x="475" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">safety signature + lock</text>
<line x1="390" y1="165" x2="390" y2="200" stroke="#555555" stroke-width="2" />
<rect x="290" y="200" width="200" height="30" rx="6" fill="#e5e7eb" stroke="#333333" />
<text x="390" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">EtherNet/IP network (black channel)</text>
<line x1="390" y1="230" x2="390" y2="255" stroke="#555555" stroke-width="2" />
<line x1="115" y1="255" x2="670" y2="255" stroke="#1a5fb4" stroke-width="3" />
<line x1="115" y1="255" x2="115" y2="285" stroke="#555555" stroke-width="2" />
<line x1="300" y1="255" x2="300" y2="285" stroke="#555555" stroke-width="2" />
<line x1="485" y1="255" x2="485" y2="285" stroke="#555555" stroke-width="2" />
<line x1="670" y1="255" x2="670" y2="285" stroke="#555555" stroke-width="2" />
<rect x="30" y="285" width="170" height="75" rx="6" fill="#dcfce7" stroke="#333333" />
<text x="115" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safety input block</text>
<text x="115" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">E-stop, gate switch,</text>
<text x="115" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">light curtain OSSDs</text>
<rect x="215" y="285" width="170" height="75" rx="6" fill="#dcfce7" stroke="#333333" />
<text x="300" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safety output block</text>
<text x="300" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">contactors K1 / K2</text>
<text x="300" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">with feedback (EDM)</text>
<rect x="400" y="285" width="170" height="75" rx="6" fill="#dcfce7" stroke="#333333" />
<text x="485" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safety-capable drive</text>
<text x="485" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">STO / safe stop via</text>
<text x="485" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CIP Safety</text>
<rect x="585" y="285" width="170" height="75" rx="6" fill="#f3f4f6" stroke="#333333" stroke-dasharray="5,3" />
<text x="670" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Standard devices</text>
<text x="670" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HMI, standard I/O</text>
<text x="670" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(not safety-rated)</text>
<text x="390" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Safety layers in the controller and in each safety device validate every safety packet end to end.</text>
</svg>

### Safety Task, Programs, and Tags

#### Safety Task

- Only one safety task exists per controller, and it is always **periodic**. It cannot be continuous or event-triggered.
- Configurable parameters are the **period** (typically 1 to 500 ms), the **priority**, and the **watchdog** (typically up to 2000 ms). Limits are firmware-dependent. [Version-dependent]
- If the safety task does not complete within its watchdog, the controller raises a safety-related major fault and enters its fault state, de-energizing safety outputs.
- Safety programs and routines are written in Relay Ladder and Function Block Diagram, using certified safety instructions. Structured Text is not available in the safety task. [Version-dependent]
- Choose the period to be short enough to meet the reaction time budget but long enough for reliable completion with margin below the watchdog.

#### Safety Tags and Data

| Tag Class | Writable by Safety Task | Writable by Standard Tasks | Use |
| --- | --- | --- | --- |
| Safety | Yes | No | Safety logic data, safety I/O data, safety status |
| Standard | Readable only for non-safety use | Yes | HMI, diagnostics, recipes, process data |

- **Reading safety tags from standard logic** (for HMI display, diagnostics, and logging) is allowed. This data must not be used to make a safety decision.
- **Safety tag mapping** lets standard tag data be copied into safety tags for non-safety purposes such as passing HMI commands. Mapped data is not safety-rated. Treat it as untrusted. [Version-dependent]
- **Produced/Consumed safety tags** share safety data between two safety controllers over CIP Safety. Both controllers must be configured with compatible SNNs and connection parameters.

#### Safety Application Instructions

Rockwell provides pre-certified Safety Application Instructions that implement common safety function blocks. They are validated by a certification body, so using them reduces custom verification effort.

| Function | Example Instruction | Behavior |
| --- | --- | --- |
| Emergency stop | ESTOP | Dual-channel monitoring, discrepancy check, reset handling |
| Dual-channel input stop | DCS, DCST, DCSTL | Dual-channel monitoring with optional test and lock functions |
| Two-hand control | THRSe | Two-hand run station with synchronism timing |
| Redundant output | CROUT | Configurable redundant output with feedback monitoring |
| Reset | RIN | Reset handling for restart functions |
| Analog/redundant input handling | DCA | Dual-channel analog input monitoring |

Further instructions cover light curtain muting, enabling switches, and bypass handling. Exact instruction names, parameters, and availability vary by software and firmware version. Consult the Logix 5000 Safety Application Instruction reference for your release. [Version-dependent]

**Typical parameters for a dual-channel instruction:**

| Parameter | Purpose |
| --- | --- |
| Channel A / Channel B | The two input signals from the safety input tags |
| Input Type | Equivalent (both channels follow each other) or Complementary (opposite states) |
| Discrepancy Time | Maximum time the two channels may disagree before a fault is raised |
| Restart Type | Automatic or Manual (monitored reset) |
| Reset | Input from a reset pushbutton |
| Output | Safety condition result used by downstream logic |
| Fault Present / Fault Code | Diagnostic status |

#### Safety Add-On Instructions

Reusable safety logic can be packaged as Safety Add-On Instructions (AOIs). A safety AOI can be locked with a **source protection** and carries its own **signature**, so a validated function block can be reused across projects with a traceable identity. [Version-dependent]

### Safety Signature, Lock, and Change Management

| Mechanism | Purpose |
| --- | --- |
| **Safety signature** | A unique ID (identifier, date, time) generated from the safety application's content. A changed signature proves the safety logic changed. |
| **Safety lock** | Prevents modification of the safety task, safety program, safety tags, and safety I/O configuration. Optional password. |
| **Safety unlock** | Required before any safety edit. Unlocking and editing invalidate the previous signature. |
| **Configuration signature (I/O)** | Each CIP Safety device stores a signature of its configuration. The controller verifies it when the connection opens. |
| **Safety task signature on documents** | Record the signature on validation records so an auditor can confirm that the running logic matches the validated version. |

**Recommended change workflow:**

1. Record the current safety signature and back up the project.
2. Perform and document an impact analysis.
3. Unlock safety, make the change, and download.
4. Re-verify and re-validate every affected safety function. For logic changes, test all functions that share modified logic.
5. Generate a new signature, apply safety lock, and update the safety documentation.

Online edits of safety logic, where firmware supports them, require the safety application to be unlocked and invalidate the signature. Treat them as controlled changes. [Version-dependent]

### CIP Safety Protocol

#### Design Principles

CIP Safety is a **safety layer** added on top of standard CIP. It is implemented in the endpoints (controllers and devices) and is independent of the underlying network.

- **Black channel:** The transport (Ethernet switches, cables, routers, DeviceNet, ControlNet) is assumed to be able to corrupt, delay, lose, repeat, reorder, insert, or mis-address any message. The safety layer must detect all of these.
- **Single protocol across networks:** The same CIP Safety mechanisms run on EtherNet/IP, DeviceNet, and ControlNet.
- **Safe and standard on one network:** Standard and safety traffic can share the same physical network.
- **Certification:** The CIP Safety layer is certified to IEC 61508 SIL 3 and conforms to the IEC 61784-3 functional safety communication profile. Individual products carry their own certificates.

#### Threats and Countermeasures

| Communication Error | Countermeasure |
| --- | --- |
| Corruption | Multiple CRCs (CRC-S1, S2, S3 families) over data, mode, and time stamp. Data redundancy in long-format messages. |
| Message loss | Time expectation (connection reaction time limit) and time coordination messages |
| Delay | Time stamp checked against expected network delay |
| Repetition | Time stamp and sequence information |
| Incorrect sequence | Time stamp ordering |
| Insertion | Connection authentication through SNN and UNID, CRC seeded with connection-specific data |
| Masquerade | UNID and connection identifiers validated at connection establishment and in message checks |
| Memory corruption in a bridge | End-to-end CRC, which is not regenerated by intermediate bridges |

#### Message Formats

| Format | Data Size | Characteristics |
| --- | --- | --- |
| Short (base) format | 1 to 2 bytes of safety data | Compact for discrete I/O, with mode byte, complement data, and CRC |
| Long (extended) format | 3 to 250 bytes | For larger data, with duplicated or complemented data and longer CRC coverage |

The actual packet layout (field order, CRC polynomials and widths) is defined in the ODVA CIP specification, Volume 5. [Consult the specification for bit-level detail]

#### Safety Network Number and UNID

- The **Safety Network Number (SNN)** is a 6-byte (48-bit) value that identifies a safety subnet. It is assigned to each CIP Safety device from the engineering software.
- Two formats exist. **Time-based** (default) derives the value from the engineering workstation's date and time. **Manual** lets the user enter a decimal number (typically 1 to 9999).
- The **Unique Node Identifier (UNID)** combines the SNN and the node address (for EtherNet/IP, the IP address). Together they identify one safety device uniquely.
- Devices that communicate through a safety connection must be reachable through the same SNN relationship defined in the project. Devices on different safety subnets must have distinct SNNs. Duplicate SNN and address combinations can allow a message from the wrong device to be accepted, so SNNs must be unique.
- A new or factory-default device has no SNN and no owner. It will not accept a safety connection until the SNN is set and ownership is taken.

**Rules of thumb:**

- Set SNNs with the engineering tool, and record them in the project documentation.
- When a device is replaced, match its SNN and node address. Newer firmware and tools can automate this. Use the documented replacement procedure.
- A module that was previously configured must have its ownership reset before it can be configured by another project.

#### Connection Establishment

```mermaid
sequenceDiagram
    participant C as GuardLogix (Originator, Safety Validator Client)
    participant T as Safety I/O (Target, Safety Validator Server)
    C->>T: Safety Open request (SNN, originator and target UNIDs, RPI, Timeout Multiplier, Network Delay Multiplier, configuration signature)
    T->>T: Validate SNN, UNID, ownership, configuration signature
    T-->>C: Safety Open response (accepted or error code)
    loop Every RPI
        T->>C: Safety data packet (data, mode, CRCs, time stamp)
        C->>T: Time coordination message (age check support)
        C->>T: Safety output data (for output connections)
    end
    Note over C,T: Any failed check, timeout, or CRC error closes the connection and drives outputs to the safe state
```

The connection is bound to a specific configuration. If the configuration signature held by the target differs from the one in the originator's project, the connection is refused, which prevents a changed device from silently running with the wrong configuration.

#### Timing Parameters

| Parameter | Meaning |
| --- | --- |
| Requested Packet Interval (RPI) | Rate at which safety data is produced |
| Timeout Multiplier | Number of RPIs allowed before a missing packet is treated as lost |
| Network Delay Multiplier | Percentage of the RPI allowed as the expected worst-case network transit delay |
| Connection Reaction Time Limit (CRTL) | Maximum age of safety data on the connection before a fault is declared |
| Max Observed Network Delay | Diagnostic value showing the largest measured delay |

The network delay allowance is:

$$T_{delay} = RPI \times \frac{NDM}{100}$$

where $NDM$ is the Network Delay Multiplier in percent. Logix Designer calculates the Connection Reaction Time Limit from the RPI, Timeout Multiplier, and Network Delay Multiplier, and displays it in the module's Safety tab. A commonly cited form is

$$CRTL \approx RPI \times \left(TMult + \frac{NDM}{100}\right)$$

[Inference: verify the exact formula in the Rockwell safety reference manual for your software version. Use the value displayed by the tool in design calculations.]

If the network can exceed the expected delay (heavy traffic, long switch paths, wireless), connections will fault. Increase the network delay allowance or improve the network rather than assuming the fault is spurious.

#### Transport on EtherNet/IP

- Safety I/O data uses implicit (Class 0/1) messaging over UDP, typically port 2222. Explicit messaging and configuration use port 44818.
- Unicast and multicast safety connections are supported. Multicast requires IGMP-aware switches.
- Standard QoS and VLAN techniques reduce delay and jitter, but safety correctness does not depend on them. A degraded network causes a connection fault instead of an unsafe condition.

### Safety I/O and Devices

| Family | Typical Examples | Notes |
| --- | --- | --- |
| POINT Guard I/O | 1734-IB8S (inputs), 1734-OB8S (outputs) | Modular, on 1734-AENT (EtherNet/IP) or DeviceNet adapters |
| Compact Block Guard I/O | 1791ES-series | Block I/O with combined safety inputs and outputs |
| ArmorBlock Guard I/O | 1732ES-series | IP67 machine-mount block I/O |
| Guardmaster safety relays | 440C-CR30 and others | Configurable relays that can also use CIP Safety |
| SmartGuard 600 | 1752-series | Standalone safety controller that can act as a CIP Safety originator or target |
| Safety drives | PowerFlex with safety option modules, Kinetix integrated safety | STO and other safe motion functions over CIP Safety |
| Guardmaster devices | Interlocks, light curtains, e-stops with OSSD or contact outputs | Wired to safety I/O, or networked in some product lines |

Exact catalog numbers, point counts, and certifications vary. Confirm each product's safety rating and installation instructions. [Verify per product]

#### Typical Safety Input Point Configuration

| Setting | Options / Meaning |
| --- | --- |
| Point Mode | Not used, Safety, Safety Pulse Test, Standard |
| Point Operation | Single channel or Dual Channel (Equivalent or Complementary) |
| Discrepancy Time | Allowed mismatch time between channels in a dual-channel pair |
| Input Delay (Off to On, On to Off) | Filtering; adds to reaction time |
| Test Output Source | Which test output provides pulse testing for short-circuit detection |
| Latch for Error and Reset | Latches a point fault until reset |

**Pulse testing:** The module's test outputs briefly turn off. If an input channel still reads on, a short circuit to a power source is detected. Pulse testing supports cross-fault detection for contact-based devices. Devices with their own OSSD self-testing outputs usually use point mode Safety without pulse test.

#### Typical Safety Output Point Configuration

| Setting | Meaning |
| --- | --- |
| Point Mode | Safety or Safety Pulse Test |
| Point Operation | Single or Dual Channel (a pair of outputs for redundant switching) |
| Latch for Error and Reset | Latches a fault until reset |
| Feedback monitoring | Done in logic (for example CROUT with feedback from contactor auxiliary contacts) |

### Engineering Workflow in Studio 5000 Logix Designer

1. **Create the project:** Choose a GuardLogix or Compact GuardLogix controller and the correct firmware revision. For slot-based controllers, confirm the safety partner is present in the I/O configuration.
2. **Configure the safety task:** Set the period and watchdog from the reaction time budget.
3. **Add the network path:** Add the EtherNet/IP communication module and the adapter or device through which safety devices are reached.
4. **Add safety I/O:** Add each CIP Safety module with the correct catalog number and series. Assign the IP address (or node address).
5. **Set the SNN:** In the module's Safety tab, set the Safety Network Number (time-based or manual). Download it to the device.
6. **Set connection parameters:** Review RPI, Timeout Multiplier, and Network Delay Multiplier, and read the resulting Connection Reaction Time Limit.
7. **Configure points:** Set point modes, dual-channel operation, discrepancy times, test sources, and input delays.
8. **Write safety logic:** Use Safety Application Instructions in the safety program. Use safety tags for all safety-relevant data.
9. **Verify:** Run the verifier, check the project for errors, and review reaction time calculations.
10. **Download and commission:** Download to the controller. Confirm that every device shows a healthy connection and that ownership and configuration signatures match.
11. **Validate:** Test each safety function (trip, reset, fault injection) and record results.
12. **Lock and sign:** Record the safety signature and apply safety lock. Store the signature with the validation record.

### Worked Example: Guarded Machine Cell

**Safety functions:**

- SF1: Emergency stop removes motion power (Stop Category 0 or 1 per risk assessment).
- SF2: Opening the gate removes motion power.
- SF3: Light curtain break during hazardous motion stops the machine.
- Outputs: two contactors, K1 and K2, with normally closed feedback contacts, plus drive STO.

**Illustrative tag map (names vary by module configuration):**

| Tag | Meaning |
| --- | --- |
| `Safe_In1:I.Pt00Data`, `Safe_In1:I.Pt01Data` | E-stop channels A and B |
| `Safe_In1:I.Pt02Data`, `Safe_In1:I.Pt03Data` | Gate switch channels A and B |
| `Safe_In1:I.Pt04Data`, `Safe_In1:I.Pt05Data` | Light curtain OSSD1 and OSSD2 |
| `Safe_In1:I.Pt06Data` | Reset pushbutton |
| `Safe_In1:I.Pt07Data` | Contactor feedback (K1 and K2 series NC contacts) |
| `Safe_Out1:O.Pt00Data`, `Safe_Out1:O.Pt01Data` | K1 and K2 coils (dual-channel output) |
| `Safe_In1:I.ConnectionFaulted` | Connection status for diagnostics |

**Logic outline (relay ladder style, instruction parameters simplified):**

```text
Rung 0  ESTOP   Channel A = Safe_In1:I.Pt00Data
                Channel B = Safe_In1:I.Pt01Data
                Discrepancy = 100 ms   Restart = Manual
                Reset = Safe_In1:I.Pt06Data
                Output  -> EStop_OK

Rung 1  DCS     Channel A = Safe_In1:I.Pt02Data
                Channel B = Safe_In1:I.Pt03Data
                Input Type = Complementary (typical for gate switches with NC/NO)
                Discrepancy = 200 ms   Restart = Manual
                Output  -> Gate_OK

Rung 2  DCS     Channel A = Safe_In1:I.Pt04Data
                Channel B = Safe_In1:I.Pt05Data
                Input Type = Equivalent
                Discrepancy = 50 ms    Restart = Manual
                Output  -> Curtain_OK

Rung 3  XIC EStop_OK  XIC Gate_OK  XIC Curtain_OK
        XIC Safe_In1:I.ConnectionFaulted (inverted: connection healthy)
        -> Safety_Enable

Rung 4  CROUT   Input = Safety_Enable
                Feedback = Safe_In1:I.Pt07Data
                Reset = Safe_In1:I.Pt06Data
                Output  -> Safe_Out1:O.Pt00Data / Safe_Out1:O.Pt01Data
```

Exact parameter names, whether reset is detected on a rising or falling edge, and the available input type options are instruction- and version-specific. Follow the instruction reference for your release. [Version-dependent]

#### Safety Distance Calculation (ISO 13855)

For a light curtain with detection capability $d$ approached normally:

$$S = K \times T + C$$

with $K$ the approach speed (2000 mm/s, or 1600 mm/s when $S > 500$ mm), $T = t_1 + t_2$ the total stopping time, and $C = 8(d - 14)$ for $d \le 40$ mm.

Illustrative values (not product data): $d = 30$ mm, so $C = 8(30-14) = 128$ mm.

**Reaction time budget (illustrative, simplified model):**

$$t_1 = T_{sensor} + T_{in} + CRTL_{in} + T_{task} + CRTL_{out} + T_{out}$$

where $T_{task}$ is the worst-case controller contribution, here modeled as twice the safety task period. [Inference: this is a conservative modeling choice. Use the calculation method in the Rockwell safety reference manual for formal verification.]

| Item | Value (illustrative) |
| --- | --- |
| Light curtain response ($T_{sensor}$) | 14 ms |
| Input module processing and filtering ($T_{in}$) | 6 ms |
| Input connection reaction time limit ($CRTL_{in}$) | 30 ms |
| Safety task contribution ($T_{task} = 2 \times 20$ ms) | 40 ms |
| Output connection reaction time limit ($CRTL_{out}$) | 30 ms |
| Output module processing ($T_{out}$) | 8 ms |

$$t_1 = 14 + 6 + 30 + 40 + 30 + 8 = 128\ \text{ms}$$

If contactor release and mechanical stopping take $t_2 = 150$ ms, then $T = 278$ ms.

With $K = 2000$ mm/s: $S = 2000 \times 0.278 + 128 = 684$ mm. Because $S > 500$ mm, recalculate with $K = 1600$ mm/s:

$$S = 1600 \times 0.278 + 128 \approx 573\ \text{mm}$$

This is above the 500 mm minimum, so the curtain must be mounted at least about 573 mm from the hazard. Always apply the exact formulas and approach conditions from the standard, plus any extra allowance required by the risk assessment.

#### PFH Budget Example (illustrative)

| Subsystem | $PFH$ (per hour) |
| --- | --- |
| Sensors (E-stop, gate switch, light curtain) | $2.5\times10^{-8}$ |
| Logic solver and safety I/O | $5.0\times10^{-9}$ |
| Actuators (contactors, drive STO) | $2.0\times10^{-8}$ |

$$PFH_{SF} \approx 2.5\times10^{-8} + 5.0\times10^{-9} + 2.0\times10^{-8} = 5.0\times10^{-8}$$

This is within the SIL 3 / PLe band ($<10^{-7}$). Subsystem architectural constraints must still be satisfied. Use manufacturer-published values from product safety data and the safety manuals.

### Safety Integrated with Motion and Drives

- **Safe Torque Off (STO):** Removes torque-producing energy from the motor. CIP Safety-capable drives and servo systems accept STO commands over the network, or through hardwired inputs, depending on the product.
- **Advanced safe motion functions:** Depending on the drive or option module, these can include Safe Stop 1 (SS1), Safe Stop 2 (SS2), Safely-Limited Speed (SLS), Safe Direction, and Safe Brake Control. Availability varies by product. [Verify per product]
- **Integrated safety over CIP Motion:** Some servo systems carry safety signals on the same EtherNet/IP connection as motion data, with separate safety connections for safety-rated functions.
- **Ramp-down behavior:** For Stop Category 1 or SS1, the controller must command a stop, wait for the safe stop condition, and only then remove safe torque. Confirm the delay time during validation.

### Diagnostics and Troubleshooting

| Symptom | Probable Cause | Action |
| --- | --- | --- |
| Module not owned or "unconfigured" | No SNN set, factory-default device, or ownership never taken | Set SNN, download configuration, take ownership |
| Configuration signature mismatch | Device configuration differs from project | Reset ownership, re-download, and revalidate |
| Safety connection faults at random | Network delay exceeds allowance, high traffic, bad cabling, multicast flooding | Review Max Observed Network Delay, QoS, IGMP, and switch health. Adjust the Network Delay Multiplier only after reviewing the reaction time. |
| Duplicate address or SNN conflict | Two devices with same IP or SNN and address | Correct addressing and re-assign SNNs |
| Controller safety fault after download | Safety partner mismatch, firmware mismatch, or watchdog exceeded | Check partner presence and compatible firmware. Check safety task execution time against the watchdog. |
| Outputs will not energize after e-stop reset | Manual restart not completed, feedback not satisfied, discrepancy fault latched | Check reset logic, feedback contacts, and instruction fault codes |
| Dual-channel discrepancy fault | Contacts not closing together, wiring problem, discrepancy time too short | Inspect devices and wiring, and verify the discrepancy time against real device behavior |
| Cross-fault or short-circuit fault | Wiring short between channels or to a power source | Inspect wiring and review pulse test configuration |
| Cannot edit safety logic | Safety-locked | Unlock with the safety password and follow change management |
| Replacement device refuses connection | Wrong SNN, ownership still held, or wrong series or firmware | Follow the module replacement procedure, set SNN and node address, and re-verify |

Useful diagnostic sources are the controller's safety status, module status indicators, connection status tags, the Module Properties Safety tab (including Max Observed Network Delay), instruction fault code outputs, and the controller event log.

### Cybersecurity Considerations

- **Safety is not security.** CIP Safety protects against unintentional communication errors. It is not designed to prevent a malicious actor from reconfiguring devices or disrupting communication. [Verify with current security guidance]
- Use network segmentation, restrict engineering workstation access, and protect safety lock passwords as controlled credentials.
- CIP Security (authentication and encryption for CIP) is a separate capability that can be deployed alongside CIP Safety on supported products. Product and firmware support varies. [Verify per product]
- Restrict physical access to the controller key switch, safety reset facilities, and I/O configuration. Control and log all downloads and mode changes.
- A security measure must not be allowed to compromise a safety function. Test any new network control against safety reaction time and connection stability.

### Best Practices

- Define each safety function with its required PL or SIL, stop category, response time, and reset strategy before configuring any hardware.
- Use pre-certified Safety Application Instructions instead of custom logic wherever one exists.
- Keep the safety task period as short as practical, and keep the watchdog comfortably above measured execution time.
- Use dual-channel inputs with appropriate discrepancy times, and monitor contactor feedback.
- Separate safety and standard code. Do not use standard-tag or mapped data in a safety decision unless the function has been designed and validated for it.
- Use time-based SNNs unless a documented manual numbering scheme is required. Record all SNNs, addresses, and signatures.
- Size the network for deterministic safety traffic, and enable IGMP snooping where multicast is used.
- Record validation results and the safety signature, then lock the safety application. Keep a controlled copy of the signed project.
- Review proof test intervals and mission time from product safety manuals, and schedule periodic tests. [Verify per product]
- Never rely on safety logic alone to protect against a known hazard if a hardwired measure is required by the risk assessment or the applicable standard.

### Common Pitfalls

- Treating a green connection status as proof that the safety function is correct. The function still requires validation.
- Forgetting that RPI, Timeout Multiplier, and Network Delay Multiplier increase the reaction time, and then missing the safety distance calculation.
- Reusing a device with an old SNN or ownership and downloading a new project without resetting ownership.
- Changing logic without unlocking, re-verifying, re-validating, and re-signing.
- Setting discrepancy time too long (defeats fault detection) or too short (nuisance faults).
- Using automatic restart where a monitored manual reset is required.
- Allowing a standard task to supply data that a safety function trusts.
- Ignoring contactor feedback and then losing the ability to detect welded contacts.
- Assuming SIL or PL ratings of a controller automatically apply to the entire safety function.
- Copying SNNs between devices on different subnets and creating duplicate UNIDs.

**Conclusion**

Logix Safety and CIP Safety let one controller platform and one network carry both standard control and certified safety functions. The 1oo2 controller architecture, the safety task with signature and lock, and the CIP Safety black channel layer (SNN, UNID, CRCs, time expectation) together provide the integrity mechanisms needed for SIL 3 / PLe functions. Correct results depend on rigorous engineering: defining safety functions, calculating reaction times and safety distances, configuring connections and points, validating every function, and enforcing change management with signatures and locks.

**Related Topics**

- IEC 61508 and ISO 13849-1 safety function design and verification
- Safety Requirements Specification and validation documentation
- Safety distance and stopping time calculations under ISO 13855
- Safety Add-On Instructions and reusable safety libraries
- Produced/Consumed safety tags between GuardLogix controllers
- Compact GuardLogix 5380 project configuration
- POINT Guard I/O and ArmorBlock Guard I/O configuration
- Guardmaster safety relays and SmartGuard 600 controllers
- Kinetix integrated safety and PowerFlex safe torque off
- Safe motion functions (SS1, SS2, SLS) configuration
- EtherNet/IP network design for CIP Safety (IGMP, QoS, VLANs)
- CIP Security alongside CIP Safety
- Safety controller replacement and module replacement procedures
- Safety signature, lock, and audit trail management