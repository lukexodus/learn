## Safety Programming with F CPUs


**Scope and Version Note**

This reference covers fail-safe CPUs (F-CPUs) in the Siemens SIMATIC family, programmed in TIA Portal with STEP 7 Safety. The main focus is the S7-1500F and ET 200SP F-CPUs, with S7-1200F noted where it differs. Exact block names, parameter names, defaults and menu paths vary by TIA Portal version and CPU firmware. [Unverified] Wherever a specific name or default is given, confirm it against the Siemens manual for your installed version. This material is educational. It does not replace a documented risk assessment, a certified functional-safety engineer, or the Siemens safety certificates and manuals for your exact hardware.

---

### Prerequisites

Each prerequisite is defined briefly so the later sections can build on it.

| Prerequisite | Short refresher |
| --- | --- |
| PLC scan cycle | A PLC repeatedly reads inputs, executes the program and writes outputs. Cyclic interrupt OBs run program code at a fixed time interval. |
| PROFINET IO | An Ethernet-based fieldbus. An IO controller (the CPU) exchanges cyclic process data with IO devices (remote I/O such as ET 200SP). |
| TIA Portal basics | The Siemens engineering environment. You configure hardware in Device view, write code in the Project tree, and compile and download to the CPU. |
| Ladder (LAD) and function block diagram (FBD) | Graphical PLC languages. The safety variants are F-LAD and F-FBD. |
| Risk reduction concept | A machine hazard is reduced by a *safety function* (for example, "stop motion when the door opens") that must work with a quantified reliability. |

If any row is unfamiliar, learn it first. Safety programming builds directly on all five.

---

### Concept: Why a Separate Safety Program Exists

**Concrete first.** A guard door protects an operator from a rotating spindle. When the door opens, the spindle contactor must drop out. If a standard PLC input card fails and keeps reporting "door closed", the spindle keeps running with the door open. This is a dangerous failure because it is undetected and leaves the machine in a hazardous state.

**Principle.** A *safety function* needs three things:

1. **Fault detection.** Dangerous internal faults in sensors, wiring, I/O, communication and the processor are detected.
2. **Defined safe state.** When a fault is detected, the system goes to a safe state. For most machines this means de-energized outputs, and the technical term is a *fail-safe* reaction.
3. **Quantified reliability.** The residual probability of dangerous failure falls within a target set by the risk assessment.

**Key Points**

- **SIL (Safety Integrity Level)** is defined in IEC 61508 and ranges from 1 to 4. **PL (Performance Level)** is defined in ISO 13849-1 and ranges from a to e. **Category** (B, 1, 2, 3, 4) describes the structure and fault behavior of the control system.
- Siemens states that F-CPU based systems can reach up to SIL 3, PL e and Category 4 when the full safety chain (sensor, F-I/O, F-CPU, actuator) is built and validated correctly. [Unverified] The exact claim depends on your specific hardware certificates.
- Probability targets for continuous or high-demand operation are expressed as PFH (probability of dangerous failure per hour):

$$SIL\ 3:\quad 10^{-8} \le PFH < 10^{-7}\ \text{h}^{-1}$$

- For low-demand operation, the target is the average probability of failure on demand, $PFD_{avg}$. For SIL 3:

$$10^{-4} \le PFD_{avg} < 10^{-3}$$

- A simplified single-channel approximation, which ignores diagnostics, repair time and common-cause failure, is $PFD_{avg} \approx \lambda_{DU} \cdot \dfrac{T_{proof}}{2}$. Here $\lambda_{DU}$ is the dangerous undetected failure rate and $T_{proof}$ is the proof-test interval. Real calculations use the full IEC 61508 models and the manufacturer's data.

---

### F-CPU Hardware Family

An **F-CPU** is a CPU certified to run a safety program in addition to the standard program. It is the same physical CPU for both. The safety program is separated from the standard program by the safety firmware and the engineering tools.

| Platform | Typical F-CPU designations | Notes |
| --- | --- | --- |
| S7-1200F | CPU 1212FC, 1214FC, 1215FC | Compact; programmed with STEP 7 Safety Basic or Advanced |
| S7-1500F | CPU 1511F-1 PN through 1518F-4 PN/DP | Modular controller; STEP 7 Safety Advanced |
| ET 200SP F-CPU | CPU 1510SP F-1 PN, 1512SP F-1 PN | Controller integrated in the distributed I/O station |
| ET 200pro F-CPU | CPU 1513pro F-2 PN, 1516pro F-3 PN/DP | IP65/67 housing |
| Technology F-CPU | CPU 1515TF-2 PN and similar | Motion control with safety |
| Software Controller F | CPU 1507S F | PC-based F-CPU |
| Redundant F-CPU | CPU 1518HF-4 PN | High-availability pair with safety |

[Unverified] Product ranges change. Check the current Siemens catalog and the safety certificate of the specific order number.

Fail-safe I/O is used together with the F-CPU. Two examples are F-DI (fail-safe digital input), F-DQ (fail-safe digital output) and F-RQ (fail-safe relay output) modules from the ET 200SP, ET 200MP and ET 200eco families. Fail-safe drives, such as SINAMICS drives with Safety Integrated functions, can also be connected through PROFIsafe.

---

### System Architecture

Four elements carry a safety signal:

1. **Safety sensors and actuators**: E-stops, light curtains, door switches, contactors, drive STO inputs.
2. **F-I/O modules (F-Devices)**: acquire and drive field signals with their own diagnostics.
3. **PROFIsafe over PROFINET**: carries safety data between F-I/O and the F-CPU.
4. **F-CPU safety program**: evaluates logic and generates outputs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 930 300" width="100%" role="img" aria-label="F-CPU safety system architecture (svg_diagram)">
<title>F-CPU Safety System Architecture (svg_diagram)</title>
<text x="465" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">F-CPU Safety System Architecture (svg_diagram)</text>
<rect x="10" y="80" width="130" height="90" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="75" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Safety sensors</text>
<text x="75" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">E-stop, door,</text>
<text x="75" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">light curtain</text>
<rect x="185" y="80" width="130" height="90" rx="8" fill="#e3f0ff" stroke="#333333" />
<text x="250" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">F-DI module</text>
<text x="250" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">PROFIsafe</text>
<text x="250" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">F-Device</text>
<rect x="360" y="55" width="200" height="140" rx="8" fill="#e6f7e6" stroke="#333333" />
<text x="460" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">F-CPU</text>
<rect x="375" y="90" width="170" height="42" rx="5" fill="#ffffff" stroke="#666666" />
<text x="460" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Standard program</text>
<rect x="375" y="142" width="170" height="42" rx="5" fill="#ffe0e0" stroke="#b00000" />
<text x="460" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Safety program (F-blocks)</text>
<rect x="605" y="80" width="130" height="90" rx="8" fill="#e3f0ff" stroke="#333333" />
<text x="670" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">F-DQ module</text>
<text x="670" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">PROFIsafe</text>
<text x="670" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">F-Device</text>
<rect x="780" y="80" width="130" height="90" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="845" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Actuators</text>
<text x="845" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Contactors,</text>
<text x="845" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">drive STO</text>
<line x1="140" y1="125" x2="185" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="315" y1="125" x2="360" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="560" y1="125" x2="605" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="735" y1="125" x2="780" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="185" y="215" width="550" height="34" rx="6" fill="none" stroke="#555555" stroke-dasharray="6 4" />
<text x="460" y="237" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">PROFINET IO = "black channel" (standard network components carry PROFIsafe telegrams)</text>
<text x="460" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">PROFIsafe protects the data end to end between F-I/O and F-CPU; the network itself is not trusted.</text>
</svg>

**Key Points**

- **Black channel principle.** The safety protocol (PROFIsafe) does not rely on the network being safe. It detects corruption, loss, repetition, insertion, wrong sequence, delay and addressing errors on its own, using counters, CRC, addresses and watchdog timers.
- **A single F-CPU, no redundant hardware pair, is sufficient for the higher safety classes** according to Siemens documentation. As a conceptual summary, the safety program is executed with internal redundancy and diversity, the results are compared, and the system reacts to any mismatch. [Inference] Internal implementation details differ by CPU generation, so treat this as a conceptual model only.

---

### Engineering Software and Licensing

- **STEP 7 Safety Basic** is used for S7-1200F. **STEP 7 Safety Advanced** supports S7-1200F and S7-1500F and is the full-featured option. [Unverified] Licensing details differ per version.
- Safety programs are written in **F-LAD** and **F-FBD**. [Unverified] Availability of additional languages varies by version.
- The safety license is generally required on the engineering PC. [Unverified] Confirm license requirements against the Siemens ordering notes for your version.
- All safety-relevant configuration lives in the **Safety Administration** editor of the project.

---

### Project Setup: Step by Step

**Example: Create a minimal F-CPU project**

1. **Add the F-CPU.** In Device view, add an F-CPU such as a CPU 1515F-2 PN.
2. **Set the access level.** In the CPU properties under protection settings, set an access level that allows safety program changes only with the safety password. The level names include "Full access incl. fail-safe" and "Full access". [Unverified] Names vary by version.
3. **Add F-I/O.** Add an F-DI and an F-DQ module (for example, in an ET 200SP station attached via PROFINET).
4. **Set PROFIsafe parameters** for each F-module:
   - **F-destination address (F_dest_add)** must be unique on the network.
   - **F-monitoring time (F_WD_Time)** is the watchdog time for the PROFIsafe connection.
   - **F-source address** is assigned by the F-CPU.
5. **Set the channel parameters** on the F-DI:
   - Sensor evaluation: 1oo1 (single channel) or 1oo2 (two channel, equivalent or non-equivalent).
   - Discrepancy time for two-channel sensors.
   - Behavior after a discrepancy error and whether a test signal is required for reintegration.
6. **Match the physical address.** On many F-modules the PROFIsafe destination address is set by DIP switches and must equal the configured value. Some modules allow software assignment instead.
7. **Open Safety Administration.** Check the F-runtime group, set the safety password, and review general F-parameters.
8. **Write the safety program** (see below).
9. **Compile, download and activate safety mode.** Then verify signatures and run function tests.

---

### PROFIsafe and Fail-Safe I/O

A PROFIsafe telegram wraps the process data in extra protective information:

| Field | Purpose |
| --- | --- |
| Safe process data | Input or output values |
| Status/control byte | Fault, acknowledge and passivation information |
| Consecutive number | Detects repetition, loss, wrong sequence |
| CRC | Detects data corruption and addressing/parameter mismatch (a 24-bit or 32-bit CRC depending on the PROFIsafe version) |

Protection against the major failure types:

| Failure type | Countermeasure |
| --- | --- |
| Corruption | CRC |
| Repetition, loss, insertion, wrong sequence | Consecutive number |
| Delay | F-monitoring time watchdog |
| Masquerade (wrong sender or receiver) | Unique F-addresses embedded in the CRC |

**F-I/O DB.** For each F-module, TIA Portal generates an F-I/O data block with tags used to interact with the module. Typical names include:

| Tag | Direction | Meaning |
| --- | --- | --- |
| `PASS_ON` | Input | Force passivation |
| `ACK_NEC` | Input | 1 means user acknowledgment is required before reintegration |
| `ACK_REI` | Input | Acknowledgment for reintegration |
| `IPAR_EN` | Input | Enable reparameterization |
| `PASS_OUT` | Output | The channels are passivated |
| `QBAD` | Output | 1 means fail-safe values are being used |
| `ACK_REQ` | Output | Acknowledgment is requested |
| `IPAR_OK` | Output | Parameter assignment finished |
| `DISABLE` | Input | Disable the F-I/O |
| `DIAG` | Output | Diagnostic information |

[Unverified] The exact tag set, defaults and directions vary by version and module.

---

### Safety Program Structure

A safety program is organized as follows:

- **Cyclic interrupt OB** calls the F-runtime group through an automatically generated F-CALL element.
- **F-runtime group** (for example `Main_Safety_RTG1`) is a unit that is scheduled, monitored and signed as a whole.
- **`Main_Safety` F-FB** is the default top-level safety block you fill with your logic or calls.
- **F-FBs and F-FCs** are your reusable safety functions.
- **F-DBs** (instance and global) hold safety data.
- **F-I/O DBs** hold the F-module interfaces described above.

[Unverified] Default object names and OB numbers (a number such as OB123 is commonly assigned) can vary. Check your project.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="100%" role="img" aria-label="Safety program structure (svg_diagram)">
<title>Safety Program Structure (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">Safety Program Structure (svg_diagram)</text>
<rect x="20" y="55" width="170" height="60" rx="8" fill="#e3f0ff" stroke="#333333" />
<text x="105" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">Cyclic interrupt OB</text>
<text x="105" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">contains F-CALL</text>
<rect x="225" y="55" width="170" height="60" rx="8" fill="#ffe0e0" stroke="#b00000" />
<text x="310" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">F-runtime group</text>
<text x="310" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">e.g. Main_Safety_RTG1</text>
<rect x="430" y="55" width="170" height="60" rx="8" fill="#ffe0e0" stroke="#b00000" />
<text x="515" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">Main_Safety (F-FB)</text>
<text x="515" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">top-level safety logic</text>
<rect x="635" y="55" width="245" height="60" rx="8" fill="#ffe0e0" stroke="#b00000" />
<text x="757" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">User F-FBs / F-FCs</text>
<text x="757" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">ESTOP1, FDBACK, custom functions</text>
<line x1="190" y1="85" x2="225" y2="85" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<line x1="395" y1="85" x2="430" y2="85" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<line x1="600" y1="85" x2="635" y2="85" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<rect x="430" y="160" width="170" height="55" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="515" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">F-global DB</text>
<text x="515" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">safety data exchange</text>
<rect x="635" y="160" width="245" height="55" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="757" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">F-I/O DBs (one per F-module)</text>
<text x="757" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">PASS_ON, ACK_REI, QBAD, DIAG ...</text>
<line x1="515" y1="115" x2="515" y2="160" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<line x1="757" y1="115" x2="757" y2="160" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<line x1="20" y1="245" x2="880" y2="245" stroke="#555555" stroke-dasharray="8 5" />
<text x="450" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">boundary between safety program and standard (non-safe) program</text>
<rect x="20" y="265" width="860" height="50" rx="8" fill="#f2f2f2" stroke="#666666" />
<text x="450" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">Standard user program (OB1, FBs, SCL, HMI, diagnostics)</text>
<text x="450" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">reads safety status; cannot alter safety logic</text>
</svg>

**Key Points**

- Safety blocks (F-blocks) are a distinct block type with their own compiler checks and a block signature.
- The F-runtime group is executed by the F-CPU at a fixed cycle. A **maximum cycle time of the F-runtime group** is monitored. If the group cannot complete in time, the F-system reacts with a safety shutdown. [Unverified] Default values vary by version.
- Standard program code and safety program code share the CPU but are isolated by design. Standard code may read safety data but must not be able to compromise safety logic.

---

### Safety Program Rules and Restrictions

The safety language is deliberately restricted so that behavior is predictable and verifiable.

- Only a limited set of data types is available. Typical examples are BOOL, INT, DINT, WORD, DWORD, BYTE and TIME.
- No pointers or indirect addressing, and no recursion.
- Safety blocks may be called only from other safety blocks or from the F-runtime group. They cannot be called from the standard program.
- Safety-block instance data must reside in safety data blocks.
- Direct, unrestricted use of standard tags inside safety logic is not permitted. Standard values must pass through an explicit conversion, and they are treated as *non-safe* data.
- Each F-output should have a single writer location in the program, to avoid conflicting assignments.

**Standard-to-safety data exchange (principle).** Safety Advanced provides conversion instructions in the safety instruction palette for importing standard-program values into the safety program. A value imported this way carries no safety qualification. It may be used for *operational* purposes (for example, a start request that is ANDed with already-satisfied safety conditions), but it must never be the only thing preventing a hazard. [Unverified] Instruction names and whether specific F-DB tags are writable from the standard program vary by version.

**Safety-to-standard data exchange.** The standard program can read safety status such as `QBAD`, `ACK_REQ`, `DIAG` and safety function states for display on an HMI.

**Example: Read-only diagnostics in the standard program (SCL)**

```scl
// Standard (non-safe) program: read safety status for HMI display.
// DB and tag names below are placeholders; use the names generated in your project.
"HMI_Diag".Zone1_FIO_Passivated := "F_DI_Zone1".QBAD;
"HMI_Diag".Zone1_AckRequired    := "F_DI_Zone1".ACK_REQ;
"HMI_Diag".Zone1_DiagCode       := "F_DI_Zone1".DIAG;
```

---

### Safety Instruction Library Overview

Safety Advanced includes pre-certified blocks for common safety functions. Using them is strongly preferred over building your own, since they have already been assessed.

| Function | Typical block | Purpose |
| --- | --- | --- |
| Emergency stop | `ESTOP1` | Evaluate an E-stop with optional manual acknowledgment and delay |
| Feedback monitoring | `FDBACK` | Check that contactor feedback matches the commanded state |
| Global acknowledgment | `ACK_GL` | Acknowledge reintegration of all F-I/O in a runtime group |
| Operator acknowledgment | `ACK_OP` | Acknowledge reintegration of one F-module via an operator control |
| Two-channel sensor evaluation | `F_1oo2DI` | Evaluate two-channel sensors with discrepancy monitoring |
| Safety door | `SFDOOR` | Evaluate door switches with restart logic |
| Two-hand control | `F_2H_EN` | Two-hand enable with synchronization time |
| Muting | `F_MUTING` | Temporarily bypass a protective device in defined conditions |
| Safety timers and counters | `F_TON`, `F_TOF`, `F_TP`, `F_CTU` | Fail-safe timing and counting |
| Safe CPU-to-CPU communication | `F_SENDBO`, `F_RCVBO` | Exchange safety data between F-CPUs |

[Unverified] Block names, parameter names and availability differ between Safety Advanced versions. Confirm in the Instructions task card of your TIA Portal.

---

### Worked Example: Zone Emergency Stop with Feedback Monitoring

**Requirement.** An E-stop pushbutton must de-energize two series contactors (K1, K2) that supply a motor. Restart requires a deliberate reset. The contactors' NC feedback contacts must be monitored.

**Hardware.**

- F-DI: two-channel E-stop (1oo2, non-equivalent NC/NC evaluation in the module), a reset pushbutton, and the contactor feedback loop.
- F-DQ: one channel driving K1 and K2.

**Program (shown as a textual netlist, since F-LAD is graphical).**

```text
F-FB "SF1_EStop_Zone1"   (called from Main_Safety)

Network 1: Emergency stop with manual restart
  ESTOP1 (instance: iEStop)
     E_STOP   <- "F_DI_Zone1".Ch00        // channel pair evaluated 1oo2 by the F-DI
     ACK_NEC  <- TRUE                     // manual acknowledgment required
     ACK      <- "F_DI_Zone1".Ch02        // reset pushbutton on a fail-safe input
     TIME_DEL <- T#0s                     // no off-delay
     Q        -> #EStopOK
     ACK_REQ  -> #EStopAckReq
     DIAG     -> #EStopDiag

Network 2: Contactor control with feedback monitoring
  FDBACK (instance: iFdbk)
     ON       <- #EStopOK AND #StartPermit   // StartPermit: converted standard-program request
     FEEDBACK <- "F_DI_Zone1".Ch03           // series NC contacts of K1/K2
     FDB_TIME <- T#300ms
     Q        -> "F_DQ_Zone1".Ch00           // drives K1 and K2
     ERROR    -> #FdbkError

Network 3: Global acknowledgment of F-I/O reintegration
  ACK_GL
     ACK_GL   <- "F_DI_Zone1".Ch02 (edge)
```

[Unverified] Parameter names (`E_STOP`, `ACK_NEC`, `FDB_TIME`, and so on) are shown as typical examples and can differ by block version.

**Why this is safe by structure.**

- `#StartPermit` comes from the standard program. Because it is ANDed with `#EStopOK`, a standard-program fault can at worst prevent a start. It cannot start the motor while the E-stop is pressed.
- The E-stop channels are evaluated redundantly in the F-DI with discrepancy monitoring.
- The feedback contacts detect welded contactors. If K1 or K2 stays closed after the output turns off, `FDBACK` reports an error.

**Output**

| State | `EStopOK` | F-DQ Ch00 | Contactors |
| --- | --- | --- | --- |
| E-stop pressed | 0 | 0 | Open |
| E-stop released, no reset yet | 0 (acknowledge requested) | 0 | Open |
| Reset pressed after release, start permitted | 1 | 1 | Closed |
| Feedback contact stuck | 1 then error | 0 | Open, fault latched |

---

### Passivation and Reintegration

**Passivation** is the F-system's fail-safe reaction when an F-I/O channel or module cannot be trusted:

- **Fail-safe inputs** supply a fail-safe value, typically 0, to the safety program instead of the real field value.
- **Fail-safe outputs** are de-energized (0).

Typical triggers include a PROFIsafe communication error, a discrepancy error on a two-channel sensor, a channel fault such as a short circuit, or `PASS_ON` being set.

**Reintegration** returns the F-I/O to normal operation once the fault is gone. It can be automatic or require a user acknowledgment, depending on `ACK_NEC` and the module settings.

```mermaid
stateDiagram-v2
    [*] --> Passivated: F-CPU startup / module failure
    Passivated --> WaitAck: Fault removed AND ACK_NEC = 1
    Passivated --> Normal: Fault removed AND ACK_NEC = 0
    WaitAck --> Normal: ACK_REI acknowledged
    Normal --> Passivated: PROFIsafe error / discrepancy / PASS_ON
```

**Key Points**

- Passivation is a safety reaction, not a bug. Do not suppress it. Investigate the root cause.
- Automatic reintegration of an input that represents an E-stop or a guard can cause an unexpected restart. Set acknowledgment requirements based on the risk assessment.
- When the safety program stops due to a safety-related fault (an *F-STOP*), the safety reaction applies to the F-outputs. [Unverified] Whether the whole CPU remains in RUN with only the safety program stopped, or goes to STOP, depends on the CPU family and version. Confirm this for your platform.

---

### Timing: F-Monitoring Times and Response Time

Two timing questions must be answered for every safety function:

1. **Will PROFIsafe monitoring false-trip?** The F-monitoring time of each F-module must be larger than the worst-case delay of the telegram path. If it is too small, nuisance passivation occurs.
2. **Is the overall response time short enough?** The time from a hazardous event to the safe state must fit within the machine's required safety distance and stopping time.

A generic decomposition of the response time is:

$$T_{resp} = T_{sensor} + T_{F\text{-}in} + T_{net,1} + T_{F\text{-}cycle} + T_{net,2} + T_{F\text{-}out} + T_{act}$$

where the terms are sensor reaction, F-input processing and filter, network transfer to the CPU, F-runtime-group contribution, network transfer to the output module, F-output processing, and actuator drop-out time. [Inference] This is a generic model, not Siemens' exact formula. Siemens manuals define worst-case calculations that also include watchdog and cycle-time interaction. Use those for validation.

**Key Points**

- A common worst-case assumption is that the F-runtime-group contribution can approach two cycles (waiting for the next cycle start, then executing). [Inference] Verify against the Siemens documentation for your CPU.
- Increasing F-monitoring times lowers the chance of nuisance trips but increases the maximum response time. They must be balanced against the machine's safety distance.
- Keep network load predictable. Heavy non-safety traffic on the same segment can increase PROFIsafe delays.

---

### Safety Administration, Signatures and Change Control

**Safety Administration** is the central editor for:

- The safety password.
- The **collective signature**, a checksum that identifies the complete, compiled safety program. Any change to safety logic changes the collective signature.
- Individual F-block signatures.
- Safety mode on or off.
- Program comparison, offline versus online.
- Printing the **safety summary** (a report of F-parameters and signatures for acceptance documentation).

**Safety-program change workflow (conceptual).** [Unverified] Details vary by version. This is the general pattern:

1. Authenticate with the safety password.
2. Deactivate safety mode if the version requires it for the planned change.
3. Modify the F-blocks.
4. Compile the safety program.
5. Download the changes to the F-CPU.
6. Activate safety mode.
7. Compare the online collective signature with the documented value and confirm the change is intended.
8. Perform and document function tests on every safety function affected by the change.
9. Update the acceptance documentation.

**Key Points**

- The signature is your evidence that the running program is the one that was validated. A changed signature without a documented change is a red flag.
- Never share the safety password beyond authorized personnel, and keep a record of who changed what and when.

---

### Diagnostics and Troubleshooting

Information sources:

- Module and CPU LEDs and the diagnostics buffer.
- Online and diagnostics view of each F-module in TIA Portal.
- `QBAD`, `ACK_REQ` and `DIAG` in the F-I/O DBs.
- Diagnostics outputs of the safety blocks.

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| F-module passivated after download | Mismatched PROFIsafe address | Compare the DIP switch setting with the configured F-destination address |
| PROFIsafe communication error, intermittent | F-monitoring time too short, network congestion | Review the F-monitoring time against the worst-case network delay; inspect the network load |
| Discrepancy error on E-stop | Contacts out of sync, wiring fault, discrepancy time too short | Verify wiring and contact behavior; check discrepancy time |
| Acknowledgment requested but reset has no effect | Reset wired to a non-fail-safe input, or acknowledgment logic missing | Confirm the reset signal reaches `ACK` / `ACK_GL` through a fail-safe path |
| Safety program in F-STOP | F-cycle overrun, program or signature fault | Check the diagnostics buffer and the maximum cycle time of the F-runtime group |
| Replaced module will not run | Address or parameters not transferred | Re-set the PROFIsafe address and confirm the module's parameter assignment |

---

### Validation and Acceptance

Validation is part of the design. It is not an afterthought.

1. **Verification** confirms the implementation matches the safety requirements specification (logic, parameters, response times).
2. **Function testing** exercises every safety function: each sensor, each output, each fault reaction, and the restart behavior.
3. **Signature check** confirms the downloaded program equals the validated one.
4. **Documentation** captures the safety summary, the collective signature, test records and the proof-test interval.

**Key Points**

- Test fault reactions deliberately, for example by opening a feedback loop or removing an F-module, and record the results.
- Re-validate after any change to safety logic, F-parameters or F-I/O replacement, according to your validation plan.

---

### Best Practices and Common Pitfalls

**Best practices**

- Build one F-FB per safety function and document the safety requirement it implements.
- Prefer the certified library blocks over custom logic.
- Wire acknowledgments and resets to fail-safe inputs, not to standard inputs or HMI-only signals, unless the risk assessment explicitly permits otherwise.
- Use consistent naming that ties F-tags to the safety requirements specification.
- Keep the safety program small and the standard program rich. Do operational logic in standard code.

**Common pitfalls**

- Setting automatic reintegration on a signal that must not restart a machine unexpectedly.
- Setting the F-monitoring time by guesswork instead of calculation.
- Allowing standard data to be the sole barrier to a hazard.
- Changing the safety program without updating the signature and acceptance records.
- Replacing an F-module without correctly setting its PROFIsafe address.

---

### Checkpoints

Answer these before moving on.

1. Why can a standard input card not be used for an E-stop, and what must a safety input add?
2. What does the *black channel principle* mean for PROFIsafe?
3. What happens to an F-DI channel and an F-DQ channel during passivation?
4. Why does the E-stop example AND a standard-program start request with `EStopOK` instead of the reverse?
5. What does a changed collective signature tell you?

**Checkpoint Answers**

1. A standard card can fail silently in a way that reports a false "safe" value. A safety input adds fault detection (two-channel evaluation, diagnostics, discrepancy monitoring) and a defined fail-safe reaction.
2. The network is not trusted. PROFIsafe detects corruption, loss, repetition, insertion, delay and addressing errors end to end, using CRC, counters, addresses and a watchdog.
3. The F-DI channel supplies a fail-safe value (typically 0) to the safety program. The F-DQ channel is de-energized.
4. A standard-program fault can then at worst block a start, but it can never override the E-stop.
5. The safety program on the CPU is not identical to the previously validated one, so a change occurred, and it must be checked against the change records and re-validated.

---

**Conclusion**

Safety programming on an F-CPU combines three layers: certified hardware (F-CPU and F-I/O), a protected communication path (PROFIsafe), and a restricted, signed safety program that reacts to any detected fault with a defined safe state. Success depends as much on correct F-parameters, addressing, acknowledgment strategy, timing and validation as on the logic itself. Work from the safety requirements specification, use certified blocks, keep the safety program minimal, and validate every change.

**Related Topics**

- Safety function design per ISO 13849-1 and IEC 62061 (PL and SIL calculation, SISTEMA)
- PROFIsafe protocol internals and address types
- Safety-related communication between F-CPUs (flexible F-Link, F_SENDBO/F_RCVBO)
- SINAMICS Safety Integrated functions via PROFIsafe telegrams (STO, SS1, SLS)
- F-system response-time calculation and monitoring-time dimensioning
- Safety program acceptance test and documentation templates
- Redundant (H-system) F-CPUs and fail-safe availability
- SIMATIC Safety Matrix and other safety engineering tools
- Cybersecurity for safety systems (access protection, safety password handling)