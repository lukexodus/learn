## PROFIsafe Safety Profile


### Introduction

PROFIsafe is a functional safety communication profile defined by PROFIBUS & PROFINET International (PI) that transports safety-related data over standard PROFIBUS (DP and PA) and PROFINET networks. It implements the **black channel principle**: the safety layer does not rely on the underlying fieldbus, cables, repeaters, or gateways for data integrity. Instead, it detects every communication error (corruption, repetition, loss, insertion, wrong sequence, delay, masquerade, and memory failure) with its own end-to-end mechanisms in the safety layer of the F-Host and F-Device.

PROFIsafe is standardized in IEC 61784-3-3 (functional safety communication profile family CPF 3/3) and is designed to be used in safety functions up to **SIL 3** (IEC 61508 / IEC 62061) and **PL e** (ISO 13849), depending on the complete implementation and the certification of the components involved. Certification is performed against PI test specifications by accredited test laboratories.

| Element | Role |
| --- | --- |
| **F-Host (F-CPU)** | Safety controller running the safety program and the PROFIsafe host driver |
| **F-Device (F-Slave)** | Safe I/O module, safety drive, light curtain interface, or other device with a PROFIsafe layer |
| **Safety layer (PROFIsafe layer)** | Software layer above the standard fieldbus protocol that adds the safety measures |
| **Black channel** | The standard fieldbus, including cables, couplers, repeaters, switches, and non-safe controllers, treated as untrusted |
| **F-Parameters** | Safety parameters set in the F-Device, including the F-Destination Address and F-WD_Time |
| **Safety PDU (F-PDU)** | Cyclic PROFIsafe telegram content: safe data, status/control byte, consecutive number, and CRC |

**Key Points**

- PROFIsafe adds safety on top of unchanged standard PROFIBUS/PROFINET communication. Standard and safety devices can share the same cable and network.
- Safety integrity comes from the PROFIsafe layer and the safety-certified devices, not from the transport. A fault anywhere in the black channel must be detected by PROFIsafe, and it leads to a safe state (passivation).
- Numeric details (CRC polynomials, telegram lengths, parameter ranges, and version-specific behavior) differ between PROFIsafe versions (V1, V2.x, V3). Verify against the current PI specification and the device's certification and manual.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">PROFIsafe Black Channel Principle (svg_diagram)</text>
<rect x="30" y="60" width="170" height="120" fill="#dcfce7" stroke="#166534" />
<text x="115" y="82" text-anchor="middle" font-weight="bold" fill="#111111">F-Host</text>
<rect x="45" y="92" width="140" height="34" fill="#bbf7d0" stroke="#166534" />
<text x="115" y="113" text-anchor="middle" fill="#111111">Safety program</text>
<rect x="45" y="132" width="140" height="34" fill="#86efac" stroke="#166534" />
<text x="115" y="153" text-anchor="middle" fill="#111111">PROFIsafe layer</text>
<rect x="560" y="60" width="170" height="120" fill="#dcfce7" stroke="#166534" />
<text x="645" y="82" text-anchor="middle" font-weight="bold" fill="#111111">F-Device</text>
<rect x="575" y="92" width="140" height="34" fill="#bbf7d0" stroke="#166534" />
<text x="645" y="113" text-anchor="middle" fill="#111111">Safe sensor / actuator</text>
<rect x="575" y="132" width="140" height="34" fill="#86efac" stroke="#166534" />
<text x="645" y="153" text-anchor="middle" fill="#111111">PROFIsafe layer</text>
<rect x="240" y="70" width="280" height="100" fill="#e5e7eb" stroke="#374151" stroke-dasharray="6 4" />
<text x="380" y="92" text-anchor="middle" font-weight="bold" fill="#111111">Black channel (untrusted)</text>
<text x="380" y="114" text-anchor="middle" fill="#111111">Standard fieldbus protocol stack, master,</text>
<text x="380" y="132" text-anchor="middle" fill="#111111">cables, repeaters, couplers, switches, gateways</text>
<text x="380" y="150" text-anchor="middle" fill="#111111">Errors may occur here</text>
<line x1="200" y1="149" x2="240" y2="149" stroke="#166534" stroke-width="2" />
<line x1="520" y1="149" x2="560" y2="149" stroke="#166534" stroke-width="2" />
<path d="M115 190 L115 215 L645 215 L645 190" fill="none" stroke="#166534" stroke-width="2" />
<text x="380" y="236" text-anchor="middle" fill="#166534" font-weight="bold">End-to-end safety measures: consecutive number, timeout, F-address, CRC</text>
<text x="380" y="270" text-anchor="middle" fill="#374151">Any detected error leads to passivation: safe state or fail-safe substitute values.</text>
</svg>

---

### Safety Fundamentals

#### Functional Safety Terms

| Term | Definition |
| --- | --- |
| **SIL (Safety Integrity Level)** | IEC 61508 discrete level (1 to 4) of risk reduction. PROFIsafe targets up to SIL 3. |
| **PL (Performance Level)** | ISO 13849 level a to e. PROFIsafe supports up to PL e (Category 4 architectures depend on the device design). |
| **PFH** | Probability of dangerous failure per hour, for high-demand or continuous mode |
| **Safe state** | Condition in which the process poses no danger, typically de-energized outputs or zero values |
| **Passivation** | F-Device or F-Host replaces process values with fail-safe values after a detected fault |
| **Reintegration** | Return to normal exchange of process values after the fault is removed and acknowledged |
| **Residual error rate** | Probability that an undetected communication error corrupts safety data |

The PROFIsafe standard defines a **residual error rate** budget: the communication layer may consume at most a defined share of the PFH budget of a safety function (a commonly cited planning figure is on the order of 1 % of the SIL 3 limit for the whole communication path, verify in IEC 61784-3 and the certificates).

#### Communication Error Types and Countermeasures

IEC 61784-3 lists the errors that a safety communication layer must handle. PROFIsafe assigns countermeasures as follows:

| Communication error | Countermeasure in PROFIsafe |
| --- | --- |
| **Corruption** | CRC over the safety PDU and the parameter-derived data (CRC2 / F-Parameter signature) |
| **Unintended repetition** | Consecutive number (counter) checked by the receiver |
| **Incorrect sequence** | Consecutive number |
| **Loss** | Consecutive number and timeout monitoring |
| **Unacceptable delay** | Watchdog timeout (`F_WD_Time`) monitored by both F-Host and F-Device |
| **Insertion** (unintended message from another source) | Unique F-Destination Address, and optionally F-Source Address, incorporated into the CRC |
| **Masquerade** (standard message mimics a safety message) | CRC plus F-Address plus consecutive number in combination |
| **Memory failure in switches or routers** | CRC and consecutive numbers, which are unaffected by intermediate storage |
| **FIFO or buffer errors** | Consecutive number and timeout |

Together with the black channel assumption, these measures allow safety data to travel through arbitrary standard network components.

---

### Architecture

#### Layered Model

PROFIsafe sits above the standard application layer (for PROFIBUS DP, above the cyclic data exchange). It uses ordinary cyclic process data as its transport, so no change to the fieldbus protocol, cabling, or controller firmware is required.

| Layer | PROFIBUS DP | Description |
| --- | --- | --- |
| Safety application | F-Program in the F-Host, safe function in the F-Device | Safety logic |
| **PROFIsafe layer** | F-Host driver and F-Device driver | Builds and checks the safety PDU |
| Standard application | DP-V0/V1 cyclic data exchange, parameterization | Transports the PDU as normal I/O data |
| Data link and physical | FDL, RS-485, fiber, MBP | Standard transmission |

#### Data Flow

```mermaid
sequenceDiagram
    participant FP as F-Program
    participant FH as F-Host PROFIsafe layer
    participant BC as Black channel (standard bus)
    participant FD as F-Device PROFIsafe layer
    participant SA as Safe sensor/actuator
    FP->>FH: Safe output data
    FH->>FH: Add control byte, consecutive number, CRC
    FH->>BC: Safety PDU as cyclic output data
    BC->>FD: Delivered (possibly corrupted, delayed, lost)
    FD->>FD: Check CRC, counter, address, timeout
    FD->>SA: Safe output data if valid, else fail-safe values
    SA-->>FD: Safe input data
    FD->>FD: Add status byte, consecutive number, CRC
    FD-->>BC: Safety PDU as cyclic input data
    BC-->>FH: Delivered
    FH->>FH: Check CRC, counter, address, timeout
    FH-->>FP: Safe input data if valid, else fail-safe values
```

#### Monitoring Number and Timeouts

Both partners run a watchdog. If a valid, new safety PDU with the expected consecutive number does not arrive within `F_WD_Time`, the partner passivates. The F-Host monitors F-Device responses, and the F-Device monitors F-Host requests.

The configured watchdog must exceed the worst-case time for one complete safety-relevant round trip through the black channel:

$$F\_WD\_Time > T_{host\ cycle} + T_{bus\ cycle} + T_{device\ processing} + T_{device\ update} + T_{margin}$$

A more detailed engineering calculation in PI's guidelines sums the cycle times and worst-case delays of all elements on the path, including the F-Host program cycle, the network update time (with retries), and the F-Device's own cycle. The engineering tool (for example the F-Device configuration dialog) usually offers an automatic watchdog suggestion, but the safety engineer remains responsible for the final value.

**Example (illustrative):** With an F-CPU cycle of 20 ms, a PROFIBUS cycle of 5 ms, an F-Device update of 5 ms, and allowing for one lost telegram (an extra bus cycle), a watchdog near $20 + 5 + 5 + 5 + \text{margin}$ would be considered. A value of 150 ms would provide a comfortable margin, but a longer time increases the fault reaction time of the safety function. The final value must satisfy the process safety time of the application:

$$T_{reaction} \le T_{process\ safety}$$

where the reaction time of the safety function includes the sensor response, the watchdog-related fault detection, the safety program cycle, and the actuator response.

---

### The Safety PDU

#### Structure

The PROFIsafe PDU is carried inside the cyclic data of a slot or module. Its form depends on the version. In V2 and later, the layout is:

```text
| Safe data (F-user data) | Status/Control byte | Consecutive number | CRC |
|  n bytes                |  1 byte             |  1 to 3 bytes      | 3 or 4 bytes |
```

| Field | Direction | Content |
| --- | --- | --- |
| **Safe user data** | Both | Process data with safety relevance, for example safe inputs or outputs. The maximum length depends on the CRC length and the version (for example, up to 12 bytes with a 3-byte CRC, and up to 123 bytes with a 4-byte CRC in V2). |
| **Control byte** (F-Host to F-Device) | Host to device | Bits for `Toggle_h`, `Activate_FV` (activate fail-safe values), `Iparity`, and `Reset_Cons_nr`/`Reset` handling, as defined in the version |
| **Status byte** (F-Device to F-Host) | Device to host | Bits for `Toggle_d`, `FV_activated`, `Device_Fault`, `WD_timeout`, `CE_CRC` (communication error detected), `iPar_EN` and related flags |
| **Consecutive number** | Both | Counter incremented per new safety PDU. V1 used a 2-bit counter, and V2 uses a 24-bit counter (the exact length depends on the CRC option). |
| **CRC2** | Both | Cyclic redundancy check over the safe data, control or status byte, consecutive number, and safety parameters (F-Destination Address, F-WD_Time and others through a hidden parameter contribution) |

The bit names above are representative. The exact bit positions and semantics are version-dependent and are defined in the PROFIsafe specification.

#### CRC Protection

The CRC is calculated over the PDU and over a set of values that both partners know but do not transmit in the PDU (for example, the F-Destination Address, the F-Source Address, and the F-WD_Time). If the receiver's stored parameters differ from the sender's, the CRC fails, so **wrong addressing or wrong parameters are detected as communication errors**.

| CRC option | Typical size | Use |
| --- | --- | --- |
| CRC2 with 24 bits | 3 bytes | Shorter safe data (up to about 12 bytes) |
| CRC2 with 32 bits | 4 bytes | Longer safe data (up to about 123 bytes) |

The polynomials and initial values are specified in IEC 61784-3-3 and PI documents, and they are chosen to give a defined Hamming distance for the supported data lengths.

The probability of an undetected error is tied to the CRC length. For a random corruption, the chance that a $k$-bit CRC matches is roughly:

$$P_{undetected} \approx 2^{-k}$$

For a 32-bit CRC this is about $2.3 \times 10^{-10}$ per corrupted message, and the detailed residual error calculation combines this with the bit error probability of the channel, the message rate, and the effect of the other measures (counter, address, timeout). The certified F-Device documentation provides the values that the system designer uses.

**Example: Consecutive-number check**

1. The F-Host sends PDU number 41, then 42, then 43.
2. The F-Device receives 41, then 42, and then the next arrival again carries 42 (a repeated message due to a bus fault).
3. The repeated number is not the expected 43, so the message is rejected. If no valid new PDU arrives within `F_WD_Time`, the device passivates.

```python
# Illustrative model of a PROFIsafe-like receiver check.
# Educational sketch only: real PROFIsafe uses specified CRC polynomials,
# parameter-derived CRC inputs, and a defined state machine.

import zlib
import time

class SafetyReceiver:
    def __init__(self, f_dest_addr: int, wd_time_ms: int):
        self.f_dest = f_dest_addr
        self.wd = wd_time_ms / 1000.0
        self.expected = 0
        self.last_valid = time.monotonic()
        self.passivated = False

    def _crc(self, payload: bytes, counter: int) -> int:
        # Include parameters known to both sides but not transmitted.
        extra = self.f_dest.to_bytes(2, "big") + counter.to_bytes(3, "big")
        return zlib.crc32(payload + extra) & 0xFFFFFFFF

    def receive(self, payload: bytes, counter: int, crc: int):
        if crc != self._crc(payload, counter):
            self.passivated = True          # corruption or wrong address/parameters
            return None
        if counter != self.expected:
            self.passivated = True          # repetition, loss, or wrong sequence
            return None
        self.expected = (self.expected + 1) & 0xFFFFFF
        self.last_valid = time.monotonic()
        return payload

    def watchdog(self):
        if time.monotonic() - self.last_valid > self.wd:
            self.passivated = True          # delay or loss of communication

    def output(self, payload):
        return b"\x00" * len(payload) if self.passivated else payload
```

---

### Addressing and F-Parameters

#### F-Parameters

F-Parameters configure the safety layer of an F-Device. They are transmitted at start-up in the standard parameter telegram (`Set_Prm` user parameters for DP), and the F-Device verifies them with its own CRC (the F-Parameter CRC, `CRC1`).

| F-Parameter | Purpose |
| --- | --- |
| `F_Source_Add` | Address of the F-Host (part of the safety address relationship) |
| **`F_Dest_Add`** | Unique safety address of the F-Device, set locally at the device (DIP switch, engineering tool, or another vendor-specific mechanism) and checked against the configured value |
| **`F_WD_Time`** | Safety watchdog time in ms |
| `F_SIL` | Highest SIL that the host expects the device to support (information used for validation) |
| `F_CRC_Length` | Selection of the CRC option (3 or 4 bytes) |
| `F_Par_Version` | PROFIsafe version of the parameter set (V1 or V2 layout) |
| `F_CRC_Seed` | Whether the CRC initialization uses a seed, in later versions |
| `F_Passivation` | Passivation behavior (whether reintegration is automatic or needs acknowledgment) |
| `F_Block_ID` and `F_Par_CRC` | Parameter block identification and CRC1 over the F-Parameters |

The set of parameters and their coding varies between versions, and specific devices expose only the applicable ones. The GSD or GSDML and the device manual list the parameters that the engineering tool presents.

#### Safety Address Uniqueness

The **F-Destination Address** must be unique within the safety network (a "safety domain"). Where standard PROFIBUS addresses (0 to 125) identify stations on one bus, the safety address is a separate, larger number space (up to 16-bit in later versions) chosen so that addresses do not repeat across a whole plant. It is included in the CRC, so a message intended for device A but delivered to device B is detected.

Practical rules:

| Rule | Reason |
| --- | --- |
| Never duplicate an F-Destination Address within the same safety domain | Prevents insertion errors from going undetected |
| Set the address on the device according to the engineering plan | The F-Device compares the local value against the configured value |
| Use a documented commissioning procedure for replaced devices | The replacement must obtain the correct address and parameters |
| Assign addresses from the safety engineering tool's project data | Avoids manual typing errors |

#### Parameter Assignment Verification

At start-up, the F-Host sends the F-Parameters. The F-Device validates the parameter CRC and the configured `F_Dest_Add`. On success, it starts safety communication. On mismatch, it reports a parameter error, and remains passivated. Engineering tools also produce a **safety program signature** (collective signature) so that any change to the safety program or F-Parameters is recognizable and requires revalidation.

---

### Operating States and Passivation

#### F-Device States (Simplified)

| State | Behavior |
| --- | --- |
| **Initialization / parameter assignment** | Waits for standard start-up (`Set_Prm`, `Chk_Cfg`) and for valid F-Parameters |
| **Data exchange with fail-safe values** | The cyclic exchange runs, and process data are set to fail-safe values until the host and device are synchronized |
| **Normal operation** | Valid safety PDUs are exchanged, and safe data are passed to the application |
| **Passivated (fault)** | A communication or device error was detected. Outputs go to the safe state, and inputs are reported as fail-safe values. |
| **Reintegration wait** | The fault is removed, and the system waits for the acknowledgment from the safety program (or automatic reintegration if configured) |

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> FailSafe: Standard start-up complete, F-Parameters valid
    FailSafe --> Normal: Valid PDUs and consecutive numbers, host releases (Activate_FV cleared)
    Normal --> Passivated: CRC error, counter error, timeout, device fault
    Passivated --> ReintegrationWait: Communication healthy again
    ReintegrationWait --> Normal: Acknowledgment (operator or automatic)
    ReintegrationWait --> Passivated: New fault
    Normal --> FailSafe: Host requests fail-safe values (Activate_FV)
```

#### Fail-Safe Values

Fail-safe values (FV) are the substitute values that replace process data when a safety function cannot be trusted: for safe inputs, usually 0 (no demand condition reading is passed as a "safe/tripped" state), and for safe outputs, 0 (de-energized). The F-Host driver delivers FV to the F-Program on input passivation, and the F-Device applies FV to its outputs on output passivation.

The design principle is the **de-energize-to-trip** convention: the safe state is the de-energized state, because loss of power, a broken wire, and loss of communication all result in the same safe outcome.

#### Reintegration

After a fault, reintegration requires that:

1. The cause is removed or the communication is healthy again.
2. The host and device resynchronize the consecutive numbers (with the toggle or reset mechanism defined by the version).
3. The safety program **acknowledges** the reintegration, either automatically or by an operator action, depending on the safety concept and the risk assessment. Automatic restart after a fault can be hazardous, so the application's risk analysis decides.

---

### Interaction with PROFIBUS DP and PA

| Topic | Notes |
| --- | --- |
| **Cyclic transport** | The safety PDU is placed in the process data of a dedicated module or slot (for example a "F-module" in the GSD). To the standard master it is ordinary I/O data. |
| **GSD and modules** | Safety devices provide GSD files with F-modules (for example, "F-DI 8 channel, PROFIsafe") and F-parameter definitions. The engineering tool handles the parameter encoding, and it must be a PROFIsafe-capable tool. |
| **Standard start-up** | The device must complete `Set_Prm` and `Chk_Cfg` and reach `Data_Exchange` before the safety layer synchronizes. |
| **Repeaters, OLMs, couplers** | Treated as part of the black channel. Their delays enter the `F_WD_Time` calculation. |
| **DP/PA links and segment couplers** | PROFIsafe can be routed across them where the vendors support it. The additional latency of the PA segment must be included in the watchdog. |
| **Gateways and routers** | PROFIsafe messages may cross gateways (for example between PROFIBUS and PROFINET) if the F-Host and F-Device use the same PROFIsafe layer, and all delays are considered. |
| **PA** | PROFIsafe use in process automation and hazardous areas exists, but the slower MBP rate leads to longer watchdog times, and the safety and explosion protection documentation must be consistent. |
| **DP-V1 acyclic access** | May be used for parameterization and diagnostics of F-Devices, and it may be restricted by write protection to prevent unintended changes of safety parameters. |
| **Isochronous or fast cycles** | The watchdog can be shortened where the cycle is deterministic, which suits fast safety reactions in motion applications. |

**Example: Mixed network.** A PROFIBUS DP line has a standard PLC, a safety PLC, 20 standard slaves, and 5 safe I/O modules. The safe modules and the standard slaves use the same cable and the same cycle. The safe modules occupy slots that carry PROFIsafe PDUs. If a repeater is added, its delay increases the round-trip time, so the `F_WD_Time` must be reviewed and, if required, increased and revalidated.

---

### Engineering Workflow

1. **Risk assessment and safety requirements.** Determine the required SIL or PL for each safety function (IEC 62061, ISO 13849), the process safety time, and the safe state.
2. **Select certified components.** Choose F-Host and F-Devices with PROFIsafe certification appropriate for the required SIL or PL, and check the safety manual for the mounting, environment, and diagnostic coverage.
3. **Plan the safety domain and addresses.** Define unique `F_Dest_Add` values and document them.
4. **Configure the standard network.** Import GSDs, set the baud rate, and compute the bus parameters as for any DP network.
5. **Configure F-Parameters.** In the safety-capable engineering tool, set `F_WD_Time`, the CRC length, passivation behavior, and device-specific safety parameters, such as input discrepancy times and sensor evaluation (1oo1, 1oo2 with discrepancy).
6. **Write the safety program.** Use the certified function blocks, and keep the F-program separate from the standard program.
7. **Compile and obtain the signatures.** The tool creates the collective signature of the safety program and parameters.
8. **Download and start.** The download of safety programs typically requires a password and a second confirmation of the signature.
9. **Validate.** Test every safety function against the specification (including fault injection where appropriate), record the results, and store the signatures.
10. **Operate and manage change.** Any modification to the safety program, F-Parameters, or a device requires impact analysis, revalidation, and updated documentation.

**Key Points**

- Standard programmers must not be able to alter safety programs unintentionally, so access control and signatures are part of the concept.
- The engineering tool, the F-Host, and the F-Devices must support compatible PROFIsafe versions. Version mismatches may cause parameter faults or limit functions.

---

### Versions and Compatibility

| Version | Notable points (verify against PI documents) |
| --- | --- |
| **V1** | First generation. Short consecutive number and CRC, limited data length. Widely installed. |
| **V2 (V2.4 and related)** | Extended counter and CRC options, longer safe data, improved residual error analysis, better parameter handling |
| **V2.6 and later** | Further clarifications and support for additional features, and better alignment with PROFINET use |
| **V3 (in PROFIsafe for PROFINET)** | Extended addressing and additional features, with an emphasis on newer PROFINET architectures |

A host and a device must use compatible PROFIsafe versions. Many F-Hosts support several versions, and devices declare their version through the GSD and the F-Parameters. Mixing versions requires the host to support each device's version, and the safety documentation lists the supported combinations.

---

### Diagnostics and Troubleshooting

#### Sources of Diagnostic Information

| Source | Content |
| --- | --- |
| **F-Device status byte** | Bits such as communication error, fail-safe values active, device fault, and watchdog timeout, delivered to the host |
| **F-Host diagnostic buffer** | Reason for passivation (CRC error, timeout, wrong address, parameter error) |
| **DP-V1 diagnostic alarms** | Device-related events (for example wire break, short circuit, discrepancy error), depending on the device |
| **Engineering tool online view** | Safety states, signatures, and F-Parameters |
| **Protocol analyzer** | Standard telegrams carrying safety PDUs. The content is decodable only with a PROFIsafe-aware decoder, and it is not needed for normal operation. |

#### Common Faults

| Symptom | Likely cause | Action |
| --- | --- | --- |
| F-Device stays passivated after start-up | F-Parameter error, address mismatch, incompatible PROFIsafe version | Compare `F_Dest_Add`, F-Parameters, and versions between the host and the device |
| Intermittent passivation with communication errors | Physical-layer problems (EMC, termination), bus overload, `F_WD_Time` too short | Check the bus quality first, measure the real cycle time, and review the watchdog calculation |
| Passivation after adding a repeater or a device | Additional delay exceeds the watchdog | Recalculate and revalidate `F_WD_Time` |
| Sensor discrepancy faults | Sensor wiring, mismatched channels, timing of redundant sensors | Check the wiring and the discrepancy time setting |
| Reintegration does not occur | Acknowledgment logic missing in the safety program | Check the program's acknowledgment routine |
| Replaced device does not start | Wrong F address on the new device, or unset parameters | Set the address per the replacement procedure, and let the engineering tool reload the parameters |
| Safety program signature mismatch | Changed program, parameters, or firmware | Follow the change and revalidation procedure |
| Safety works but the standard part is unstable | Physical fault or timing problem in the black channel | Diagnose it as an ordinary PROFIBUS problem (termination, shielding, parameters) |

Because the black channel is untrusted, a large share of PROFIsafe faults trace back to ordinary bus problems that were previously masked. PROFIsafe simply makes them visible as safe-state reactions. Improving the physical layer is usually the first step.

**Key Points**

- Never bypass or "jumper" a passivated F-Device to keep production running. Find and correct the cause.
- Replacement and maintenance procedures for F-Devices are defined by the vendor and the site safety plan. Follow them, and record the changes.
- Diagnostic detail differs by vendor and version, so use the device manual and the F-Host documentation.

---

### Certification and Compliance

| Aspect | Description |
| --- | --- |
| **Standards** | IEC 61784-3 (functional safety fieldbuses, general rules), IEC 61784-3-3 (CPF 3/3 PROFIsafe), IEC 61508 (functional safety of E/E/PE systems), IEC 62061 and ISO 13849 (machinery safety), IEC 61511 (process industry) |
| **Device certification** | An accredited test body (for example TÜV or similar) assesses the device against IEC 61508 and the PROFIsafe specification and issues a certificate and a safety manual |
| **PI conformance** | PI test laboratories test the protocol behavior and interoperability |
| **System responsibility** | The integrator remains responsible for the overall safety function calculation (PFH or PFD), architecture constraints, proof-test intervals, and validation |
| **Documentation** | Safety requirement specification, calculations, certificates, safety manuals, test reports, and program signatures |

A certified component does not make a system safe by itself. The complete safety function (sensor, logic, communication, and actuator) must be evaluated, including the contribution of the PROFIsafe communication to the PFH.

---

### Design Guidelines

| Guideline | Rationale |
| --- | --- |
| Keep the standard network healthy and documented | A stable black channel avoids nuisance trips |
| Use the minimum `F_WD_Time` that the network reliably supports | Shorter watchdogs reduce the fault reaction time. Too short a value leads to false trips. |
| Include all delays (repeaters, OLMs, couplers, gateways, retries) in the watchdog calculation | Avoids surprises after topology changes |
| Choose de-energize-to-trip designs | Loss of communication then drives the process to the safe state |
| Define the reintegration strategy in the risk assessment | Automatic restart is not always acceptable |
| Protect safety parameters and programs with access control and signatures | Prevents unintended modification |
| Keep spare devices and replacement procedures documented | Ensures a correct address and parameters after replacement |
| Revalidate after any change to the network affecting timing | Watchdog validity depends on the transport timing |
| Separate safety and standard programs | Reduces the risk of unintended interaction |

---

### Conclusion

PROFIsafe delivers functional safety communication over unchanged PROFIBUS (and PROFINET) networks by applying the black channel principle. The safety layer in the F-Host and F-Device uses a consecutive number, a timeout watchdog, a unique F-Destination Address, and a CRC that covers both transmitted data and parameter-derived values, so every relevant communication error is detected end to end. Detected errors cause passivation to fail-safe values, with controlled reintegration. Correct engineering of F-Parameters, a carefully derived `F_WD_Time`, certified components, protected programs, and disciplined change management allow safety functions up to SIL 3 and PL e to share the same fieldbus as standard automation.

**Related Topics**

- IEC 61508, IEC 61784-3, and Functional Safety Concepts (SIL, PL, PFH)
- PROFIsafe F-Parameters and F-Module Configuration in GSD Files
- Watchdog Time Calculation and Safety Reaction Time
- Safe I/O Devices: Sensor Evaluation, Discrepancy Time, and Fail-Safe Values
- PROFIsafe over PROFINET and Gateway Routing
- Safety Program Signatures, Access Control, and Change Management
- PROFIBUS Diagnostics and Commissioning for Safety Networks
- Residual Error Rate Analysis of Safety Communication