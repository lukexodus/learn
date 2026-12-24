## PROFIsafe Deep Dive


### Overview

PROFIsafe is the functional safety communication profile of PROFIBUS & PROFINET International (PI). It lets safety-related data such as emergency stops, light curtains, safe drive commands and safe I/O travel over the same standard PROFIBUS DP or PROFINET IO network that carries ordinary process data. It does this with a software safety layer, not with dedicated safety hardware or a separate cable.

Key terms:

- **Black channel**: the safety protocol makes no assumptions about the transport. Every standard component between the two safety endpoints (cables, switches, routers, controllers, bus ASICs, drivers) is treated as potentially faulty. Faults are detected by the safety layer at the endpoints.
- **SIL (Safety Integrity Level)**: a discrete level (1–3 are relevant here) from IEC 61508 for the required risk reduction. SIL 3 corresponds to a probability of dangerous failure per hour (PFH) below $10^{-7}\ \mathrm{h^{-1}}$ in high-demand/continuous mode.
- **F-Host**: the safety controller (F-CPU or safety function block runtime) that executes the safety program and the host side of the PROFIsafe layer.
- **F-Device**: a safety field device (safe I/O, safe drive, laser scanner, and so on) that implements the device side of the PROFIsafe layer.

**Key Points**

- Standardized as the PROFIsafe profile and in IEC 61784-3-3 (functional safety fieldbuses, Communication Profile Family 3). It is suitable for applications up to SIL 3 (IEC 61508 / IEC 62061) and PL e (ISO 13849-1), when the whole safety function is implemented with certified components.
- Works on PROFIBUS DP and PROFINET IO. The same safety PDU format is used on both.
- Uses a single-channel protocol: a virtual consecutive number, a watchdog timer, source/destination addresses (authenticity) and a CRC signature (CRC2). Redundant transmission is not required.
- Current profile generations are V1 (legacy), V2.4 and V2.6 (V2.6.1 is the latest revision I'm aware of). V2 mode is mandatory for new designs.
- PROFIsafe covers communication safety only. Cybersecurity, sensor and actuator safety, and the application logic need separate measures.

### Safety Architecture and Black Channel Principle

The PROFIsafe layer sits between the safety application and the standard communication stack, on both endpoints. It wraps user data into a Safety PDU, and the standard bus carries that PDU as ordinary cyclic process data.

```mermaid
flowchart LR
    subgraph HOST["F-Host (Safety CPU)"]
        HA["Safety Application (F-Program)"]
        HP["PROFIsafe Layer (F-Host driver)"]
        HS["Standard Stack: PROFINET IO / PROFIBUS DP"]
        HA <--> HP
        HP <--> HS
    end
    subgraph BC["Black Channel (non-safe, standard components)"]
        N1["Cables / Switches / Routers"]
        N2["Bus ASICs / Drivers"]
        N1 --- N2
    end
    subgraph DEV["F-Device (Safe I/O, Drive, Sensor)"]
        DS["Standard Stack: PROFINET IO / PROFIBUS DP"]
        DP["PROFIsafe Layer (F-Device driver)"]
        DA["Safety Function (Sensor/Actuator logic)"]
        DS <--> DP
        DP <--> DA
    end
    HS <--> N1
    N2 <--> DS
```

Roles and relationships:

| Element | Responsibility |
| --- | --- |
| F-Host | Generates F-Output PDUs, checks F-Input PDUs, runs the safety program, monitors the watchdog for each F-Device |
| F-Device | Checks F-Output PDUs, generates F-Input PDUs, applies fail-safe values on error |
| F-Module / F-Submodule | The addressable PROFIsafe unit in the device model. A single physical device can contain several, each with its own F_Dest_Add |
| Black channel | Any transport that delivers bytes (best effort) |

Each F-Host/F-Device pair forms a 1:1 safety connection with two unidirectional PDU streams, F-Output (host to device) and F-Input (device to host). All safety measures are applied per connection.

### Communication Error Model and Countermeasures

IEC 61784-3 defines the communication errors a safety protocol must handle. PROFIsafe maps each one to a countermeasure.

| Communication error | Example cause | PROFIsafe countermeasure |
| --- | --- | --- |
| Corruption | EMI, faulty bus ASIC | CRC2 signature |
| Repetition | Switch or buffer replays a frame | Virtual consecutive number |
| Deletion (loss) | Frame dropped, link interrupted | Consecutive number and watchdog time |
| Insertion | Frame from another device or stale buffer | Consecutive number, F addresses in the CRC |
| Resequencing | Reordering in network components | Consecutive number |
| Delay | Congestion, retransmission, buffer faults | Watchdog time (F_WD_Time) |
| Masquerade (non-safe frame looks safe) | Standard frame mistaken for a safety frame | CRC2 and the F-address-based seed |
| Addressing (misrouting) | Wrong device or wrong F-Host receives a PDU | F_Source_Add and F_Dest_Add, covered by the CRC |
| FIFO memory failure | Failing buffer in a switch | Consecutive number, CRC2 and watchdog combined |

PI summarizes the safety measures as consecutive numbering of messages (a "sign-of-life") and data integrity checks using a CRC. Authenticity and timeout supervision complete the set. [profibus](https://fi.profibus.com/technology/functional-safety/profisafe-the-solution)

### Safety PDU Format

In V2 mode, a Safety PDU consists of three transmitted parts. There are two length classes: up to 12 bytes of F-data with a 3-byte CRC signature, and up to 123 bytes with a 4-byte CRC signature. [profibus](https://fi.profibus.com/technology/functional-safety/profisafe-the-solution)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 285" width="800" height="285" role="img" font-family="Arial, Helvetica, sans-serif">
<title>PROFIsafe V2 Safety PDU Layout (svg_diagram)</title>
<rect width="800" height="285" fill="#ffffff" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#111111">PROFIsafe V2 Safety PDU Layout (svg_diagram)</text>

<text x="40" y="54" font-size="12" fill="`#111111`">Short PDU: F-Data 1-12 bytes, 3-byte CRC2 (max 16 bytes)</text>

<rect x="40" y="62" width="300" height="44" fill="`#dbeafe`" stroke="`#1e3a8a`" stroke-width="1.5" />

<text x="190" y="89" font-size="13" text-anchor="middle" fill="`#111111`">F-Data (1-12 B)</text>

<rect x="340" y="62" width="100" height="44" fill="`#fef3c7`" stroke="`#92400e`" stroke-width="1.5" />

<text x="390" y="89" font-size="13" text-anchor="middle" fill="`#111111`">Status/Ctrl (1 B)</text>

<rect x="440" y="62" width="120" height="44" fill="`#dcfce7`" stroke="`#166534`" stroke-width="1.5" />

<text x="500" y="89" font-size="13" text-anchor="middle" fill="`#111111`">CRC2 (3 B)</text>

<text x="40" y="132" font-size="12" fill="`#111111`">Long PDU: F-Data 13-123 bytes, 4-byte CRC2 (max 128 bytes)</text>

<rect x="40" y="140" width="440" height="44" fill="`#dbeafe`" stroke="`#1e3a8a`" stroke-width="1.5" />

<text x="260" y="167" font-size="13" text-anchor="middle" fill="`#111111`">F-Data (13-123 B)</text>

<rect x="480" y="140" width="100" height="44" fill="`#fef3c7`" stroke="`#92400e`" stroke-width="1.5" />

<text x="530" y="167" font-size="13" text-anchor="middle" fill="`#111111`">Status/Ctrl (1 B)</text>

<rect x="580" y="140" width="160" height="44" fill="`#dcfce7`" stroke="`#166534`" stroke-width="1.5" />

<text x="660" y="167" font-size="13" text-anchor="middle" fill="`#111111`">CRC2 (4 B)</text>

<rect x="440" y="214" width="300" height="46" fill="#f3f4f6" stroke="#374151" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="590" y="233" font-size="12" text-anchor="middle" fill="#111111">Virtual Consecutive Number (24-bit)</text>
<text x="590" y="250" font-size="11" text-anchor="middle" fill="#111111">not transmitted, covered by CRC2</text>
<line x1="660" y1="214" x2="660" y2="188" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<text x="40" y="270" font-size="11" fill="#111111">Sizes exclude PROFINET IO / PROFIBUS DP framing. The Status Byte flows F-Device to F-Host; the Control Byte flows F-Host to F-Device.</text>
</svg>

The Status/Control byte sits after the F-Data and before the CRC. The consecutive number is not transmitted within a PROFIsafe message in V2 mode. Both ends maintain it as a virtual counter that is mixed into the CRC computation, which is why it is called "virtual". [profibus](https://fi.profibus.com/technology/functional-safety/profisafe-the-solution)

#### Control Byte (F-Host to F-Device) and Status Byte (F-Device to F-Host)

Bit assignments below are for V2 mode. Verify them against the profile specification for the version in use, because bit usage changed between generations.

| Bit | Control Byte (F-Output) | Status Byte (F-Input) |
| --- | --- | --- |
| 0 | iPar_EN_C: enable iParameter assignment | iPar_OK_S: iParameters accepted |
| 1 | OA_C: operator acknowledge | Device_Fault: device or channel fault |
| 2 | R_cons_nr: request to reset consecutive number | CE_CRC: CRC or sequence error detected |
| 3 | Use_TO2: use secondary watchdog time | WD_Timeout: watchdog expired |
| 4 | Activate_FV_C: force fail-safe values | FV_activated_S: fail-safe values active |
| 5 | Toggle_h: host trigger for the device to advance its counter | Toggle_d: device trigger for the host to advance its counter |
| 6 | Reserved | cons_nr_R: device has reset its consecutive number |
| 7 | Reserved | Reserved |

The device toggle bit tells the F-Host to increment its virtual consecutive number, and cons_nr_R is set when the F-Device has reset its consecutive number counter. [abb](https://help.plc.abb.com/safety_base_profisafe_lib.html)

### Virtual Consecutive Number and CRC2

Each direction has its own consecutive number (CN). The sender advances it by toggling its toggle bit. The receiver advances its expected CN when it sees the toggle change. The expected CN is never transmitted. It is appended to the CRC input on the receiving side:

$$\mathrm{CRC2} = \mathrm{CRC}_{\text{poly}}\big(\text{seed},\ \text{F-Data} \,\|\, \text{Status/Ctrl} \,\|\, \text{CN}\big)$$

If the receiver's expected CN differs from the sender's, the recomputed CRC does not match the received one. The receiver treats this exactly like corruption. A single mechanism therefore catches corruption, repetition, loss and resequencing.

In V2 mode the seed is derived from the F-Parameter CRC, so source address, destination address and other F-Parameters implicitly enter the signature. This is what provides authenticity. In V2.6 mode (`F_CRC_Seed = 1`) the rules for seed and monitoring number are different. F_CRC_Seed selects different rules for the CRC seed value and the MNR used in the CRC2 calculation. [abb](https://help.plc.abb.com/Libraries/AB290/CODESYS%20-%20Intern/IoDrivers/ProfinetCommon.library_Library/ProfinetCommon/PROFIsafe/F_Parameter.html)

**Example**

An illustrative Python model of the virtual-CN principle. It is not a spec-compliant implementation and must not be used in safety products. The polynomial and seed are placeholders that show the mechanism.

```python
POLY24 = 0x5D6DCB  # example 24-bit polynomial (placeholder, verify against the spec)

def crc_bitwise(data: bytes, poly: int, width: int, init: int) -> int:
    mask = (1 << width) - 1
    top = 1 << (width - 1)
    crc = init & mask
    for byte in data:
        crc ^= byte << (width - 8)
        for _ in range(8):
            crc = ((crc << 1) ^ poly) if crc & top else (crc << 1)
            crc &= mask
    return crc

def build_pdu(f_data: bytes, status_ctrl: int, cn: int, seed: int) -> bytes:
    body = f_data + bytes([status_ctrl])
    crc = crc_bitwise(body + cn.to_bytes(3, "big"), POLY24, 24, seed)
    return body + crc.to_bytes(3, "big")      # CN itself is NOT appended

def check_pdu(pdu: bytes, expected_cn: int, seed: int) -> bool:
    body, crc_rx = pdu[:-3], int.from_bytes(pdu[-3:], "big")
    calc = crc_bitwise(body + expected_cn.to_bytes(3, "big"), POLY24, 24, seed)
    return calc == crc_rx

SEED = 0x00A1B2
pdu = build_pdu(bytes([0x01, 0x80]), 0x20, cn=5, seed=SEED)
print("PDU       :", pdu.hex(" "))
print("expect 5  :", check_pdu(pdu, 5, SEED))
print("expect 6  :", check_pdu(pdu, 6, SEED))
print("expect 4  :", check_pdu(pdu, 4, SEED))
print("wrong seed:", check_pdu(pdu, 5, 0x00A1B3))
bad = bytearray(pdu); bad[0] ^= 0x04
print("bit flip  :", check_pdu(bytes(bad), 5, SEED))
```

**Output**



```
PDU       : 01 80 20 46 c1 f9
expect 5  : True
expect 6  : False
expect 4  : False
wrong seed: False
bit flip  : False
```

A lost or duplicated message (wrong CN), a corrupted payload and a PDU from a different source or destination (different seed) all fail the same CRC check.

**Key Points**

- A demand for a safety reaction must last long enough for at least two increments of the consecutive number, so that it is transmitted. Sensor signals shorter than this need pulse stretching in the F-Device. [profibus](https://fi.profibus.com/technology/functional-safety/profisafe-the-solution)
- The watchdog restarts whenever a new PROFIsafe message with an incremented consecutive number arrives. A repeated PDU therefore does not keep a connection alive. [profibus](https://fi.profibus.com/technology/functional-safety/profisafe-the-solution)

### F-Parameters

F-Parameters configure each safety connection. Both ends hold them, and a CRC over them (F_Par_CRC) is checked so that a parameter mismatch is detected.

| Parameter | Purpose | Notes |
| --- | --- | --- |
| F_Check_SeqNr | Legacy: sequence-number checking | Ignored in V2 mode |
| F_Check_iPar | Enable iParameter CRC checking | Vendor use within homogeneous systems |
| F_SIL | SIL the F-Host expects (SIL 1–3) | Must not exceed the device's certified SIL |
| F_CRC_Length | CRC2 length | 3 bytes or 4 bytes in V2, tied to data length |
| F_CRC_Seed | Selects V2.6 seed and MNR rules | V2.6 only |
| F_Passivation | Passivation granularity | F-(sub)module versus channel-granular, V2.6 |
| F_Block_ID | Identifies the F-Parameter block type | Set by the engineering tool |
| F_Par_Version | F-Parameter set version | 0 for V1 mode, 1 for V2 mode |
| F_Source_Add | Address of the F-Host | Unique per F-Host |
| F_Dest_Add | Address of the F-Device | Unique per F-Device |
| F_WD_Time | Watchdog time in ms | Receiver's maximum accepted gap between valid PDUs |
| F_WD_Time_2 | Optional secondary watchdog time | Selected with Use_TO2 |
| F_iPar_CRC | 32-bit CRC over the device's iParameters | Detects wrong or changed device parameters |
| F_Par_CRC | 16-bit CRC over the F-Parameters | Computed by the engineering tool, verified by the device [abb](https://help.plc.abb.com/instantiation_safety_modules.html) |

#### Addressing Rules

- F_Source_Add must be unique within the PROFINET and PROFIBUS network, including when several safety controllers share the same fieldbus. F_Dest_Add must be unique per F-Device in the same way. [helpme-codesys](https://content.helpme-codesys.com/en/CODESYS%20Safety%20Extension/sil3_ps_obj_log_io.html)
- Valid addresses are normally 1 to 65534, with 0 and 65535 reserved [verify against the profile for the version used].
- Devices often take F_Dest_Add from a DIP-switch or from an engineering-tool assignment. This is a deliberate manual step, so that a replaced device cannot silently take over another device's identity.

#### iParameters

iParameters are the individual, safety-relevant settings of a device (filter times, discrepancy times, sensor types). They are secured by F_iPar_CRC. The F-Host sets `iPar_EN_C` to allow changes, and the device signals acceptance with `iPar_OK_S`.

### Watchdog Time and Response Time

The F-Device monitors the interval between valid F-Output PDUs, and the F-Host monitors the interval between valid F-Input PDUs, each against F_WD_Time. If the timer expires, the receiver sets `WD_Timeout` (device side), passivates its outputs or inputs, and requires a controlled restart.

F_WD_Time has two competing constraints:

- Too short: normal jitter, retries or controller cycle variation cause spurious trips and lost availability.
- Too long: the worst-case reaction to a real communication fault grows, and the safety function response time may exceed the process safety time.

A common planning heuristic for the lower bound is:

$$F\_WD\_Time \ge T_{\text{Host,cyc}} + T_{\text{Dev,cyc}} + 2\cdot T_{\text{net,wc}} + T_{\text{margin}}$$

[Inference] This is an engineering rule of thumb, not a normative formula. Use the vendor's response-time calculation tool, which accounts for device-specific processing.

The safety function response time for a normal demand is approximately the sum of the chain:

$$T_{\text{resp}} \approx T_{\text{in}} + T_{\text{Dev,cyc}} + T_{\text{net}} + T_{\text{Host,cyc}} + T_{\text{net}} + T_{\text{Dev,out}} + T_{\text{out}}$$

For a communication fault, the bound shifts toward F_WD_Time plus the passivation time at the receiver.

**Example**

Assumptions: the F-Host safety task cycle is 20 ms, the F-Device internal cycle is 10 ms, and the worst-case one-way network delay is 12 ms (PROFINET update time 4 ms × watchdog factor 3).

$$20 + 10 + 2\cdot 12 = 54\ \mathrm{ms}$$

Choosing F_WD_Time = 100 ms leaves reserve for jitter. If the process safety time allows no more than about 150 ms for a communication-fault reaction, this setting is acceptable. If the allowed time is lower, reduce the host cycle or the network delay before reducing F_WD_Time.

### Startup, Operation and Passivation

#### F-Device State Machine

```mermaid
stateDiagram-v2
    [*] --> PowerUp
    PowerUp --> ParamCheck: F-Parameters received
    ParamCheck --> Passivated: F_Par_CRC or address mismatch
    ParamCheck --> Startup: parameters valid
    Startup --> Operational: consecutive number synchronized
    Operational --> Passivated: CE_CRC / WD_Timeout / Device_Fault / Activate_FV_C
    Passivated --> Startup: communication error, resync needed
    Passivated --> Reintegration: fault cleared
    Reintegration --> Operational: OA_C received (if required)
    Operational --> [*]: power off
```

In `Passivated`, the F-Device outputs the fail-safe values (FV). For outputs this normally means de-energized or zero. For inputs the F-Host substitutes FV (typically 0) for the process values. The safety program therefore sees a defined safe state when communication or the device fails.

#### Startup and Cyclic Exchange

```mermaid
sequenceDiagram
    participant H as F-Host
    participant D as F-Device
    H->>D: F-Output PDU (FV, R_cons_nr=1, CN=0)
    D->>H: F-Input PDU (FV, cons_nr_R=1, CN=0)
    Note over H,D: Handshake bit order simplified, version dependent
    H->>D: F-Output PDU (R_cons_nr=0, Toggle_h flips)
    D->>H: F-Input PDU (cons_nr_R=0, Toggle_d flips)
    loop Every F-Host cycle
        H->>D: F-Output PDU (F-Data, CN advances, CRC2)
        D->>H: F-Input PDU (F-Data, CN advances, CRC2)
    end
    Note over H,D: Watchdog restarts on each valid PDU with new CN
```

[Inference] The exact ordering of the `R_cons_nr` / `cons_nr_R` handshake and the first toggle edges are simplified here and vary with the PROFIsafe version and the device vendor's implementation. Consult the profile specification and the device manual when implementing or debugging this phase.

#### Operator Acknowledge

After a fault is cleared, restoring the safe state may require explicit operator confirmation. The F-Host sets `OA_C` after the operator presses a reset button, and the device then leaves passivation. For sensitive outputs (for example an automatic restart after an emergency stop) the safety application typically requires this acknowledge. This is an application rule and not a protocol requirement.

### Protocol Versions

| Aspect | V1 (legacy) | V2.4 | V2.6 / V2.6.1 |
| --- | --- | --- | --- |
| F_Par_Version | 0 | 1 | 1 |
| CRC2 length | 2 bytes | 3 or 4 bytes | 3 or 4 bytes |
| Consecutive number | Short counter carried in the PDU | 24-bit virtual, in CRC | 24-bit virtual, revised seed/MNR rules via F_CRC_Seed |
| F-Data capacity | Smaller maximum | Up to 12 B (short) / 123 B (long) | Up to 12 B (short) / 123 B (long) |
| Added features | None | Secondary watchdog, extended diagnostics | F_CRC_Seed, F_Passivation (channel granularity) |

Compatibility notes:

- F_CRC_Seed = 1 indicates that the device supports V2.6. Devices built before V2.6 are treated as V2.4 devices. [abb](https://help.plc.abb.com/instantiation_safety_modules.html)
- A given F-Host may support only some versions. For instance, some product families offer separate F-submodule variants for V2.4 and V2.6 [vendor-specific].
- V1 mode has weaker residual error performance than V2 and should be avoided in new designs [Inference: based on its shorter CRC].

### Engineering Workflow

1. **Select certified components.** The F-Host and each F-Device must have a valid PROFIsafe certificate (usually from an accredited body such as TÜV) for the intended SIL/PL and the PROFIsafe version.
2. **Import device descriptions.** The GSD/GSDML file describes the F-submodule, the F-data length, the iParameters and the F-Parameter record.
3. **Configure the F-Host connection.** Set F_SIL, F_Source_Add, F_Dest_Add, F_WD_Time and the I/O structure. The engineering tool computes F_Par_CRC.
4. **Assign the F-Device address.** Set F_Dest_Add on the device (DIP switch or tool) so that it matches the configuration.
5. **Parameterize.** Set iParameters, which are secured by F_iPar_CRC.
6. **Compile and verify the safety program.** Safety tools typically produce a program signature for change management.
7. **Commission and validate.** Perform acceptance tests of every safety function, including fault injection such as pulling a network cable.

Abbreviated, illustrative GSDML fragment (structure only; attribute and index values must come from the actual device GSDML):

```xml
<SubmoduleItem ID="SM_F_DI8" PROFIsafeSupported="true">
  <IOData>
    <Input>
      <DataItem DataType="OctetString" Length="6"/>   <!-- F-Data + Status + CRC2 -->
    </Input>
  </IOData>
  <RecordDataList>
    <!-- F-Parameter record, commonly index 45067 (0xB00B) [Unverified] -->
    <ParameterRecordDataItem Index="45067" Length="12">
      <Name TextId="T_FPARAM"/>
    </ParameterRecordDataItem>
  </RecordDataList>
</SubmoduleItem>
```

#### Device Replacement

A replacement F-Device must receive the same F_Dest_Add as the original. Device-name or topology-based replacement does not set the F-address by itself for devices with address switches. Install the device, set the address, and perform the acceptance test required by the safety plan.

### Diagnostics and Troubleshooting

| Symptom | Typical cause | Action |
| --- | --- | --- |
| CE_CRC set repeatedly | EMI, damaged cable, connector issue, faulty switch port | Check cabling and shielding, inspect network statistics |
| CE_CRC at startup only | Mismatch of F_Par_CRC, F_Source_Add or F_Dest_Add; wrong F-Parameters | Compare device-side and host-side parameters, recompile |
| WD_Timeout, sporadic | F_WD_Time too short for network or host jitter | Measure actual PDU intervals, increase F_WD_Time within safety-time limits |
| WD_Timeout, permanent | Loss of connection, device not reachable | Check link and IO connection state |
| Device does not leave Passivated | OA_C required, fault still present or iPar mismatch | Provide operator acknowledge, check iPar_OK_S and F_iPar_CRC |
| Two devices answer to one address | Duplicate F_Dest_Add | Enforce uniqueness across the whole PROFIsafe network |
| Different behavior on replacement | F-address not assigned to the new device | Set and verify F_Dest_Add |

Diagnostic data is exposed in the standard IO diagnostics (channel diagnosis alarms) and in the F-Host's safety function block outputs. These usually include `PASS_OUT`, `QBAD`, `ACK_REQ` and `ACK_REI` in Siemens-style function blocks, or equivalent signals in other vendors' libraries [vendor-specific naming].

### Safety Integrity Quantification

The communication layer is allotted a small share of the total PFH budget. IEC 61784-3 sets the target for the safety communication residual error rate $\Lambda_{SC}$ at no more than 1% of the SIL 3 limit:

$$\Lambda_{SC} = R(p)\cdot v \cdot m \le 10^{-9}\ \mathrm{h^{-1}}$$

where $R(p)$ is the residual error probability per message at bit error probability $p$, $v$ is the number of messages per hour per connection, and $m$ is the number of connections.

For purely random corruption, an $n$-bit CRC passes about a fraction $2^{-n}$ of corrupted messages:

$$2^{-24} \approx 5.96\times10^{-8}, \qquad 2^{-32} \approx 2.33\times10^{-10}$$

The actual residual error probability depends on the Hamming distance of the CRC polynomial over the PDU length, not only on the CRC width. That is why the 3-byte CRC is limited to short PDUs and long PDUs require 4 bytes. The certificate and safety manual of a certified device state the conditions (maximum $m$, minimum cycle, bit-error model) under which the protocol meets its $\Lambda_{SC}$ budget. Do not reuse these figures for your own calculations without them.

### Design Rules and Limitations

- **Safety is not security.** The CRC and addressing detect random faults and misrouting. They do not authenticate against an intentional attacker, because a malicious party who knows the PDU format can compute valid CRCs. Protect the network with IEC 62443 measures such as segmentation, access control and secure remote access.
- **Certified chain required.** A PROFIsafe-certified F-Device does not make the machine safe. The sensor, logic, actuator and the safety function as a whole need their own assessment.
- **Network topology.** Because of the black channel, PROFIsafe can cross routers and mixed segments. Latency and worst-case delay still count against F_WD_Time and the response time.
- **Unique addressing.** Duplicate F-addresses are one of the most frequent commissioning errors and must be prevented by process (an address list) and verification.
- **Do not modify device firmware or GSD files** without recertification. F_Par_CRC and iPar CRCs are there to detect unintended change.
- **Behavior may vary** by PROFIsafe version, device vendor implementation and engineering tool. Always check the device's safety manual.

**Conclusion**

PROFIsafe achieves SIL 3 / PL e communication over standard industrial networks. Its protocol uses a virtual consecutive number, a watchdog, F-address-based authenticity and CRC2 to detect every communication error class defined in IEC 61784-3, and it relies on the black-channel principle to keep the transport out of the safety case. Correct use depends on disciplined engineering: unique F-addresses, a suitable F_WD_Time, the right protocol version, validated parameters and a documented acceptance test.

**Related Topics**

- IEC 61784-3 and IEC 61784-3-3 communication profile families
- IEC 61508 SIL determination and PFH calculation
- ISO 13849-1 Performance Levels and IEC 62061 SIL CL
- Black channel principle versus white channel approaches
- CIP Safety, FSoE (FailSafe over EtherCAT) and openSAFETY compared with PROFIsafe
- PROFINET IO RT/IRT cyclic data exchange, watchdog factor and update time
- Safety function response time calculation
- PROFIsafe via IO-Link Safety masters and safe gateways
- F-Host to F-Host communication and shared F-Devices
- Cybersecurity for functional safety networks (IEC 62443, SL-T and zone/conduit design)
- Safe motion with PROFIsafe drive profiles (PROFIdrive safety telegrams)