## PROFIBUS Profiles: PROFIsafe, PROFIdrive, Encoder, Ident


### Overview

PROFIBUS DP (Decentralized Peripherals) defines how a master and its slaves exchange bytes: cyclic data exchange (DP-V0), acyclic read/write and alarms (DP-V1), and isochronous operation with slave-to-slave links (DP-V2). It does not say what those bytes mean for a drive, an encoder, or a safety sensor. **Application profiles** fill that gap. A profile is a vendor-independent specification, maintained by PROFIBUS & PROFINET International (PI), that fixes:

- **Data semantics:** which bits and words are in the cyclic telegram, their scaling, and their units.
- **Behavior:** state machines, mandatory functions, and optional functions.
- **Parameter model:** which parameters exist, where they live, and how they are read or written.
- **Diagnostics:** which fault codes and messages the device reports.
- **Device description:** which GSD (device description file) modules and keywords an engineering tool uses to configure the device.

A profile gives **interchangeability** (a drive or encoder from another vendor behaves the same at the interface) and **interoperability** (one controller function block serves many device brands).

#### Profile Families

| Profile | Domain | Core mechanism | Key standards or documents |
| --- | --- | --- | --- |
| **PROFIsafe** | Functional safety | Safety layer on a "black channel", CRC, sequence counter, watchdog | IEC 61784-3-3, IEC 61508 (SIL 3), ISO 13849 (PL e) |
| **PROFIdrive** | Electric drives, motion control | Standard telegrams of process data (PZD), a state machine, a parameter model | IEC 61800-7 series |
| **Encoder** | Rotary, angular, and linear encoders | Position value, scaling, preset, optional velocity; later versions use the PROFIdrive encoder interface | PI Encoder Profile (versions 1.x and 4.x) |
| **Ident** | RFID, barcode, 2D code, and OCR readers | Command/response interface with handshake and standard function blocks | PI Ident Profile |
| PA Devices | Process instrumentation | Status byte plus profile parameters | PI PA Profile (outside this topic) |
| Others | Robots/NC, weighing and dosing, low-voltage switchgear, HART | Domain-specific data models | PI profile documents (outside this topic) |

#### Where a Profile Sits

```mermaid
flowchart TD
    A["Application profile: PROFIsafe, PROFIdrive, Encoder, Ident"] --> B["DP user interface: cyclic data, DP-V1 acyclic services, alarms"]
    B --> C["DP protocol: Data_Exchange, Set_Prm, Chk_Cfg, Slave_Diag"]
    C --> D["Fieldbus data link layer, FDL"]
    D --> E["Physical layer: RS-485, optical, or MBP"]
```

The profile is carried by ordinary DP mechanisms: modules in the GSD file select the telegram layout, user parameter data in Set_Prm configures the device, and Slave_Diag reports faults. A profile therefore needs no new bus hardware, although some profile features need DP-V1 (acyclic access) or DP-V2 (isochronous mode).

---

### PROFIsafe

#### Purpose and Standards

PROFIsafe is the **functional safety** profile for PROFIBUS and PROFINET. It lets emergency-stop buttons, light curtains, safety door switches, safe drives, and safety controllers exchange safety data over the same cable and the same bus master as standard automation data. It is standardized in IEC 61784-3-3 and targets up to **SIL 3** (IEC 61508) and **PL e / Category 4** (ISO 13849-1), depending on the end device and the complete safety function.

#### The Black Channel Principle

The **black channel** principle says the communication path (the DP master, cable, repeaters, couplers, gateways, and slave stack) is **not trusted** and is not developed to a safety standard. All safety measures sit in a **safety layer** at the two endpoints: the **F-Host** (usually a safety-capable PLC) and the **F-Device** (a safe I/O module, safe sensor, or safe drive). The endpoints detect any error the black channel introduces and force a safe state.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>PROFIsafe black channel and Safety PDU (svg_diagram)</title>
<rect width="800" height="330" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#000000">PROFIsafe Black Channel and Safety PDU (svg_diagram)</text>
<rect x="20" y="50" width="150" height="110" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="95" y="86" text-anchor="middle" font-weight="bold" fill="#000000">F-Host</text>
<text x="95" y="106" text-anchor="middle" fill="#000000">Safety layer</text>
<text x="95" y="124" text-anchor="middle" fill="#000000">and safety program</text>
<rect x="630" y="50" width="150" height="110" fill="#e8f5e9" stroke="#333333" stroke-width="2" />
<text x="705" y="86" text-anchor="middle" font-weight="bold" fill="#000000">F-Device</text>
<text x="705" y="106" text-anchor="middle" fill="#000000">Safety layer</text>
<text x="705" y="124" text-anchor="middle" fill="#000000">and safe I/O</text>
<rect x="205" y="42" width="390" height="126" fill="none" stroke="#c00000" stroke-width="2" stroke-dasharray="8 4" />
<text x="400" y="62" text-anchor="middle" fill="#c00000">Black channel: standard communication, not trusted</text>
<rect x="220" y="78" width="100" height="70" fill="#eeeeee" stroke="#333333" stroke-width="2" />
<text x="270" y="108" text-anchor="middle" fill="#000000">DP master</text>
<text x="270" y="126" text-anchor="middle" fill="#000000">driver</text>
<rect x="350" y="78" width="100" height="70" fill="#eeeeee" stroke="#333333" stroke-width="2" />
<text x="400" y="108" text-anchor="middle" fill="#000000">Cable and</text>
<text x="400" y="126" text-anchor="middle" fill="#000000">repeaters</text>
<rect x="480" y="78" width="100" height="70" fill="#eeeeee" stroke="#333333" stroke-width="2" />
<text x="530" y="108" text-anchor="middle" fill="#000000">Slave DP</text>
<text x="530" y="126" text-anchor="middle" fill="#000000">stack</text>
<line x1="170" y1="113" x2="205" y2="113" stroke="#333333" stroke-width="2" />
<line x1="320" y1="113" x2="350" y2="113" stroke="#333333" stroke-width="2" />
<line x1="450" y1="113" x2="480" y2="113" stroke="#333333" stroke-width="2" />
<line x1="595" y1="113" x2="630" y2="113" stroke="#333333" stroke-width="2" />
<text x="400" y="196" text-anchor="middle" font-weight="bold" fill="#000000">Safety PDU (carried as ordinary process data)</text>
<rect x="120" y="208" width="300" height="44" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="270" y="235" text-anchor="middle" fill="#000000">F-Data (0 to 123 bytes)</text>
<rect x="420" y="208" width="130" height="44" fill="#e8f5e9" stroke="#333333" stroke-width="2" />
<text x="485" y="235" text-anchor="middle" fill="#000000">Status/Control (1 B)</text>
<rect x="550" y="208" width="130" height="44" fill="#f4d9e8" stroke="#333333" stroke-width="2" />
<text x="615" y="235" text-anchor="middle" fill="#000000">CRC (3 or 4 B)</text>
<text x="400" y="288" text-anchor="middle" font-size="11" fill="#000000">Only the F-Host and F-Device interpret and validate the PDU. The consecutive number is protected by the CRC.</text>
<text x="400" y="306" text-anchor="middle" font-size="11" fill="#000000">PDU field widths are version-dependent: confirm against the PROFIsafe version in use.</text>
</svg>

#### Errors and Countermeasures

The safety layer must detect every credible communication fault. Each countermeasure targets one or more failure types:

| Communication fault | Countermeasure |
| --- | --- |
| Corruption of data | CRC over F-Data, control/status byte, and F-Parameters |
| Unintended repetition | Consecutive number (sequence counter) |
| Incorrect sequence | Consecutive number |
| Loss of a message | Consecutive number plus time expectation |
| Unacceptable delay | **Time expectation**: watchdog `F_WD_Time` |
| Insertion (a message from another connection) | **Codename**: `F_Source_Add` and `F_Dest_Add` in the CRC |
| Masquerade (a standard message mimicking a safety message) | Authenticity via the codename and the CRC |
| Memory failure in network components (relevant to switch-based networks) | Data redundancy with CRC diversity |

The 24- or 32-bit CRC makes an undetected random corruption very unlikely: for an ideal CRC, the chance is about $2^{-24}\approx6\times10^{-8}$ per corrupted frame for 24 bits and $2^{-32}\approx2.3\times10^{-10}$ for 32 bits. IEC 61784-3 additionally requires the communication system's contribution to the failure rate of a safety function to stay at or below **1 %** of the SIL budget. For SIL 3 in high-demand mode (a limit of $10^{-7}\ \text{h}^{-1}$), the communication share is at most $10^{-9}\ \text{h}^{-1}$.

#### F-Parameters

The F-Host and the F-Device agree on a set of **F-Parameters** during start-up. These travel as parameter data in the Set_Prm telegram, and the engineering tool generates them from the GSD file.

| F-Parameter | Meaning |
| --- | --- |
| `F_Source_Add` | Address (1 to 65534) of the F-Host. Part of the codename. |
| `F_Dest_Add` | Address (1 to 65534) of the F-Device. It must be unique within the safety network, and is often set by DIP switch or a tool. |
| `F_WD_Time` | Watchdog time in milliseconds. A valid PDU must arrive within this time. |
| `F_SIL` | Safety integrity level the device is parameterized for |
| `F_CRC_Length` | Length of the CRC (for example 3 or 4 bytes), depending on payload size |
| `F_Par_Version` | PROFIsafe version |
| `F_Check_iPar` | Whether the device checks the iParameter (device-specific parameter) CRC |
| `F_iPar_CRC` | CRC over the device-specific iParameters, so that a changed device configuration is detected |
| `F_Par_CRC` | CRC over all F-Parameters, protecting the parameter transfer itself |

The F-Device compares its stored address and parameter CRC against the received values. If they differ, it does not enter safe data exchange. This prevents a wrongly addressed or wrongly parameterized device from being accepted.

#### Control and Status Functions

The 1-byte Status/Control element carries these functions. Bit positions depend on the PROFIsafe version, so confirm them in the specification before decoding raw frames [Unverified for exact bit positions].

| Direction | Function | Meaning |
| --- | --- | --- |
| Host to device | `Toggle_h` | Toggled by the host to show liveness |
| Host to device | `Activate_FV_C` | Command the device to output **fail-safe values** |
| Host to device | `OA_Req_C` | Operator acknowledgment requested (re-integration after a fault) |
| Host to device | `iPar_EN_C` | Enable changes to device-specific iParameters |
| Host to device | `R_cons_nr` | Reset of the consecutive number at (re)start |
| Device to host | `Toggle_d` | Toggled by the device to show liveness |
| Device to host | `Device_Fault` | The device has an internal fault or a safe-I/O fault |
| Device to host | `CE_CRC` | The device detected a communication error (CRC) |
| Device to host | `WD_timeout` | The device's watchdog expired |
| Device to host | `FV_activated_S` | The device is outputting fail-safe values |
| Device to host | `iPar_OK_S` | The iParameter assignment is complete |
| Device to host | `cons_nr_R` | The device acknowledges the consecutive-number reset |

#### F-Device State Behavior

```mermaid
stateDiagram-v2
    [*] --> Power_Up
    Power_Up --> Param_Wait: DP startup begins
    Param_Wait --> Param_Check: F-Parameters received in Set_Prm
    Param_Check --> Param_Wait: address or F_Par_CRC mismatch
    Param_Check --> Safe_Exchange: parameters valid and first valid PDU
    Safe_Exchange --> Safe_Exchange: valid PDU within F_WD_Time
    Safe_Exchange --> Fail_Safe: CRC error, sequence error, or watchdog timeout
    Fail_Safe --> Await_Ack: communication restored
    Await_Ack --> Safe_Exchange: operator acknowledge and valid PDUs
```

In **Fail_Safe**, the F-Device substitutes **fail-safe values** (normally 0, meaning outputs de-energized and inputs reported as 0). In the F-Device that is called passivation. Return to normal operation after a communication fault usually requires an **operator acknowledgment** (`OA_Req_C`), so a safety function does not restart unexpectedly. Whether acknowledgment is automatic or manual is a parameter of the safety application and the risk assessment.

#### Timing Design

`F_WD_Time` must be longer than the worst-case time between two valid PDU updates and short enough to meet the required safety response time. A planning approximation (the engineering tool computes the exact value) is

$$T_{WD}\ge T_{host}+T_{bus,max}+T_{dev}+T_{margin}$$

where $T_{host}$ is the F-Host program cycle, $T_{bus,max}$ the worst-case bus update time, $T_{dev}$ the F-Device update time, and $T_{margin}$ a safety margin. [Inference] This simplified inequality is a rule of thumb, and vendor tools apply more detailed models.

A conservative approximation of the worst-case **safety function response time** (sensor event to actuator reaction) is

$$T_{SFRT}\approx T_{sensor}+2\,T_{dev,in}+2\,T_{bus}+2\,T_{host}+2\,T_{dev,out}+T_{actuator}$$

The factor of 2 on each cycle-based term covers the case where an event arrives just after a sample.

**Example**

Assume a sensor delay of 3 ms, input F-Device update of 10 ms, bus worst case of 4 ms, F-Host cycle of 20 ms, output F-Device update of 10 ms, and actuator reaction of 15 ms (all assumed values):

$$T_{SFRT}\approx3+2(10)+2(4)+2(20)+2(10)+15=106\ \text{ms}$$

**Output**

The worst-case response time is about 106 ms. A suitable `F_WD_Time` for the output device would then be chosen above its worst-case PDU update interval (for example, 100 ms or more), and the result checked against the response time required by the risk assessment [Inference].

#### Integration on PROFIBUS

- F-modules appear in the GSD file as modules with PROFIsafe parameter blocks. Selecting an F-module in the engineering tool allocates the cyclic safety PDU and the F-Parameters.
- Standard and safe I/O share one DP master and one cable. A **standard** (non-safety) master can carry the safety PDU, because the F-Host sits behind the master in the PLC.
- Device-specific parameters (iParameters) are normally configured via DP-V1 acyclic services (the Class 1 or Class 2 master) or via the engineering tool.
- Safety-capable PLCs run the safety program as a separate protected task with its own cycle time, and a safety program signature (CRC) detects unauthorized changes.
- Certification by an independent test body (for example a notified body) is normal for PROFIsafe devices.

#### Commissioning and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| F-Device never enters safe exchange | `F_Dest_Add` mismatch, duplicate address, or `F_Par_CRC` mismatch | Compare the address on the device (DIP switches) with the configuration, and re-download parameters |
| `CE_CRC` or frequent passivation | Bus errors, EMC problems, incorrect termination | Inspect cabling, shield bonding, and termination (see PROFIBUS physical-layer diagnostics) |
| `WD_timeout` | `F_WD_Time` too short, bus cycle too long, host overload | Increase `F_WD_Time` within the response-time budget, or shorten the cycle |
| Outputs stay in fail-safe state | Waiting for operator acknowledgment | Provide and press the acknowledgment input |
| Parameter mismatch after device swap | Replacement device has a different address or iParameters | Set the address, and reassign the parameters, according to the vendor procedure |

---

### PROFIdrive

#### Purpose and Scope

PROFIdrive is the profile for **variable-speed electric drives**: frequency converters, servo drives, and positioning drives. It runs on PROFIBUS and PROFINET and is the basis for the IEC 61800-7 series' PROFIdrive mapping. It standardizes how a controller sends setpoints, reads actual values, controls the drive's operating states, and accesses drive parameters, so that a controller needs only one drive interface for many manufacturers.

#### Drive Model

- A **drive unit** is the physical device. It contains one or more **drive objects (DO)**, each representing a logical axis or function (for example a servo axis, an infeed, or a control unit).
- Each drive object has its own **telegram** (its cyclic process data), its own parameters, and its own addressing (slot or DO-ID).
- Process data are called **PZD** (from the German "Prozessdaten"). Multi-byte values are transmitted **most significant byte first** (big-endian).

#### Application Classes

Application classes describe how much control the drive performs locally:

| Class | Typical use |
| --- | --- |
| AC1 | Standard drive with speed control: the controller sends a speed setpoint |
| AC2 | Standard drive with additional technology functions (for example, winding control) |
| AC3 | Positioning drive: the drive performs positioning locally (basic positioner) |
| AC4 | Central motion control with a **speed setpoint interface**: the controller closes the position loop, usually isochronously |
| AC5 | Central motion control with a **position setpoint interface**: the drive closes the position loop |
| AC6 | Clock-synchronous operation with distributed sequence control (rare) |

The exact definitions of classes AC2 and AC6 vary in descriptions, so confirm them against the PROFIdrive version in use [Unverified for AC2 and AC6].

#### Standard Telegrams

A **standard telegram** fixes the PZD words exchanged cyclically. The engineering tool selects it by module in the GSD file.

| Telegram | Content | PZD words (out/in) |
| --- | --- | --- |
| 1 | Speed control, 16-bit setpoint: STW1, NSOLL_A / ZSW1, NIST_A | 2 / 2 |
| 2 | Speed control, 32-bit setpoint: STW1, NSOLL_B, STW2 / ZSW1, NIST_B, ZSW2 | 4 / 4 |
| 3 | Telegram 2 plus encoder 1 (G1_STW, G1_ZSW, G1_XIST1, G1_XIST2) | 5 / 9 |
| 4 | Telegram 2 plus two encoders | 6 / 14 |
| 5 | Telegram 3 plus **Dynamic Servo Control** (XERR, KPC) | 9 / 9 |
| 6 | Telegram 4 plus Dynamic Servo Control | 10 / 14 |
| 7, 9 | Positioning with the basic positioner | 2 / 2 and 10 / 5 |
| 20 | Speed control with smoothed actual values (the VIK-NAMUR interface) | 2 / 6 |
| 81 to 84 | Encoder interface telegrams | See the Encoder section |
| 999 | Freely configurable telegram | Free |
| 100 and above | Manufacturer-specific | Vendor-defined |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 230" width="820" height="230" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>PROFIdrive standard telegram 3 layout (svg_diagram)</title>
<rect width="820" height="230" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#000000">PROFIdrive Standard Telegram 3, PZD-5/9 (svg_diagram)</text>
<text x="20" y="72" fill="#000000">Master to drive</text>
<text x="20" y="88" font-size="11" fill="#000000">(5 words)</text>
<rect x="140" y="52" width="70" height="44" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="175" y="79" text-anchor="middle" fill="#000000">STW1</text>
<rect x="210" y="52" width="140" height="44" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="280" y="79" text-anchor="middle" fill="#000000">NSOLL_B (32 bit)</text>
<rect x="350" y="52" width="70" height="44" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="385" y="79" text-anchor="middle" fill="#000000">STW2</text>
<rect x="420" y="52" width="70" height="44" fill="#e8f5e9" stroke="#333333" stroke-width="2" />
<text x="455" y="79" text-anchor="middle" fill="#000000">G1_STW</text>
<text x="20" y="152" fill="#000000">Drive to master</text>
<text x="20" y="168" font-size="11" fill="#000000">(9 words)</text>
<rect x="140" y="132" width="70" height="44" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="175" y="159" text-anchor="middle" fill="#000000">ZSW1</text>
<rect x="210" y="132" width="140" height="44" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="280" y="159" text-anchor="middle" fill="#000000">NIST_B (32 bit)</text>
<rect x="350" y="132" width="70" height="44" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="385" y="159" text-anchor="middle" fill="#000000">ZSW2</text>
<rect x="420" y="132" width="70" height="44" fill="#e8f5e9" stroke="#333333" stroke-width="2" />
<text x="455" y="159" text-anchor="middle" fill="#000000">G1_ZSW</text>
<rect x="490" y="132" width="140" height="44" fill="#f4d9e8" stroke="#333333" stroke-width="2" />
<text x="560" y="159" text-anchor="middle" fill="#000000">G1_XIST1 (32 bit)</text>
<rect x="630" y="132" width="140" height="44" fill="#f4d9e8" stroke="#333333" stroke-width="2" />
<text x="700" y="159" text-anchor="middle" fill="#000000">G1_XIST2 (32 bit)</text>
<text x="410" y="208" text-anchor="middle" font-size="11" fill="#000000">One word is 16 bits, big-endian. The 32-bit values occupy two consecutive words.</text>
</svg>

#### Control Word 1 (STW1) and Status Word 1 (ZSW1)

**STW1** (controller to drive) for speed-control telegrams:

| Bit | Name | Meaning |
| --- | --- | --- |
| 0 | ON/OFF1 | 1 switches on (ramp up), 0 stops along the ramp |
| 1 | OFF2 | 0 = coast to standstill (low-active) |
| 2 | OFF3 | 0 = quick stop (low-active) |
| 3 | Enable operation | 1 enables pulses and torque |
| 4 | Enable ramp generator | 0 forces the ramp output to 0 |
| 5 | Unfreeze ramp generator | 0 freezes the ramp output |
| 6 | Enable setpoint | 0 forces the setpoint to 0 |
| 7 | Fault acknowledge | A rising edge (0 to 1) acknowledges a fault |
| 8, 9 | Jog 1, Jog 2 | Jogging functions |
| 10 | Control by PLC | 1 = the drive accepts the process data. Without it the drive ignores the PZD. |
| 11 to 15 | Mode- or vendor-specific | For example setpoint reversal |

**ZSW1** (drive to controller):

| Bit | Name | Meaning |
| --- | --- | --- |
| 0 | Ready to switch on |  |
| 1 | Ready to operate |  |
| 2 | Operation enabled |  |
| 3 | Fault present |  |
| 4 | OFF2 inactive | 0 = OFF2 is active |
| 5 | OFF3 inactive | 0 = OFF3 is active |
| 6 | Switch-on inhibited |  |
| 7 | Warning present |  |
| 8 | Speed deviation in tolerance |  |
| 9 | Control requested | The drive asks to be controlled via the bus |
| 10 | Speed reached (f or n) |  |
| 11 to 15 | Mode- or vendor-specific |  |

#### Drive State Machine

```mermaid
stateDiagram-v2
    [*] --> S1_Switch_on_inhibited
    S1_Switch_on_inhibited --> S2_Ready_to_switch_on: OFF2 and OFF3 inactive, ON is 0
    S2_Ready_to_switch_on --> S3_Switched_on: ON is 1
    S3_Switched_on --> S4_Operation: Enable operation is 1
    S4_Operation --> S3_Switched_on: Enable operation is 0
    S3_Switched_on --> S2_Ready_to_switch_on: ON is 0
    S4_Operation --> S5_Switching_off: OFF1, ON is 0
    S5_Switching_off --> S1_Switch_on_inhibited: standstill reached
    S2_Ready_to_switch_on --> S1_Switch_on_inhibited: OFF2 or OFF3 active
    S4_Operation --> Fault: fault detected
    Fault --> S1_Switch_on_inhibited: acknowledge, rising edge on bit 7
```

A common sequence from power-up uses `STW1 = 0x047E` (all enables set, bit 10 set, ON still 0) to reach "ready to switch on", then `STW1 = 0x047F` (ON set) to reach "operation". The drive confirms with ZSW1 bit patterns 0, 1, and 2 set one after another, and a typical operating value is `0x0637` (the exact upper bits depend on the drive state and mode). After a fault, the controller must see the fault cleared, send a rising edge on bit 7, then issue an OFF1 command (ON = 0) before the drive leaves "switch-on inhibited".

#### Speed Normalization

Speed setpoints and actual values are **normalized** to a reference speed (for example parameter `p2000` on many drives):

- 16-bit (NSOLL_A, NIST_A): `0x4000` = 100 % of reference speed, range about ±200 % (`0x7FFF`).
- 32-bit (NSOLL_B, NIST_B): `0x40000000` = 100 % of reference speed.

$$\text{NSOLL\_A}=\frac{n_{set}}{n_{ref}}\cdot16384$$

**Example**

```python
REF_RPM = 3000.0  # reference speed (for example p2000)

def nsoll_a(rpm):
    raw = round(rpm / REF_RPM * 0x4000)
    if not -0x8000 <= raw <= 0x7FFF:
        raise ValueError("setpoint outside +/-200 percent")
    return raw & 0xFFFF

def telegram1_out(stw1, rpm):
    return stw1.to_bytes(2, "big") + nsoll_a(rpm).to_bytes(2, "big")

ZSW1_BITS = {
    0: "Ready_to_switch_on", 1: "Ready_to_operate", 2: "Operation_enabled",
    3: "Fault", 4: "OFF2_inactive", 5: "OFF3_inactive",
    6: "Switch_on_inhibited", 7: "Warning", 8: "Speed_in_tolerance",
    9: "Control_requested", 10: "Speed_reached",
}

def decode_zsw1(word):
    return [n for b, n in ZSW1_BITS.items() if word & (1 \<\< b)]

print(telegram1_out(0x047F, 1500).hex(" "))
print(telegram1_out(0x047F, -750).hex(" "))
print(decode_zsw1(0x0637))
```

**Output**



```
04 7f 20 00
04 7f f0 00
['Ready_to_switch_on', 'Ready_to_operate', 'Operation_enabled', 'OFF2_inactive', 'OFF3_inactive', 'Control_requested', 'Speed_reached']
```

A 1500 rpm setpoint on a 3000 rpm reference is 50 %, which is `0x2000`. A negative setpoint uses two's complement (`-4096` becomes `0xF000`).

#### Parameter Access

PROFIdrive gives every parameter a number and uses two access paths:

1. **Acyclic (preferred, DP-V1):** the master writes a **parameter request** to **data record index 47** (`0x2F`) on the drive object's slot, then reads index 47 to fetch the **parameter response**. If the response is not ready yet, the slave returns a DP-V1 state-conflict error, and the master retries.
2. **Cyclic parameter channel (PKW, legacy):** a four-word area (PKE, IND, and a two-word PWE) in the cyclic data, inherited from the earlier variable-speed drive profile. Use depends on the device and the version.

**Request structure** (all fields one byte unless noted):

| Field | Example | Meaning |
| --- | --- | --- |
| Request reference | `0x01` | Echoed in the response, to match the two |
| Request ID | `0x01` | `0x01` read, `0x02` write |
| Axis or DO-ID | `0x00` | Target drive object |
| Number of parameters | `0x01` | Parameters per request |
| Attribute | `0x10` | `0x10` value, `0x20` description, `0x30` text |
| Number of elements | `0x01` | Array elements to access |
| Parameter number (2 B) | `0x0396` | Here parameter 918 (PROFIBUS node address) |
| Subindex (2 B) | `0x0000` | First element |

A request to read P918 is therefore `01 01 00 01 10 01 03 96 00 00`. A successful response to a node address of 12 would be `01 01 00 01 06 01 00 0C`: the header (reference, response ID `0x01` = read OK, axis, count) followed by a format code, a value count, and the value. Format codes follow the IEC 61158 data type numbering (for example `0x06` for Unsigned16) [Unverified: confirm in the PROFIdrive data type table]. A failed read sets response ID `0x81` and returns a format `0x44` (error) with an error number.

| Error number | Meaning |
| --- | --- |
| `0x00` | Impermissible parameter number |
| `0x01` | Parameter value cannot be changed |
| `0x02` | Lower or upper limit exceeded |
| `0x03` | Invalid subindex |
| `0x04` | No array |
| `0x05` | Incorrect data type |
| `0x11` | Request cannot be executed because of the operating state |
| `0x14` | Impermissible value |
| `0x19` | Drive object does not exist |

The error table lists commonly documented values, and the full list is version-dependent.

**Standard profile parameters** (numbered from the profile-specific range around 900 to 999):

| Parameter | Content |
| --- | --- |
| P915, P916 | PZD setpoint and actual-value assignment (for free telegrams) |
| P918 | PROFIBUS node address |
| P922 | Selected standard telegram |
| P927 | Which interfaces may write parameters |
| P944, P947, P948, P949 | Fault message counter, fault numbers, fault time, fault values |
| P963 | Actual PROFIBUS baud rate |
| P964 | Drive unit identification (manufacturer, type, firmware) |
| P965 | PROFIdrive profile identification and version |
| P979 | Sensor format (encoder structure, see the Encoder section) |

#### Isochronous Operation and Dynamic Servo Control

Fast motion control (AC4 and AC5) requires all drives to sample and apply values at the same instant. PROFIBUS DP-V2 provides **isochronous mode**:

- The master sends a **Global_Control** clock telegram at a fixed period $T_{DP}$ (the DP cycle).
- Slaves synchronize their internal clocks to this telegram. Times are counted in units of **1/12 µs**.
- Each cycle conceptually contains the Global_Control telegram, the cyclic data exchange of all slaves, an acyclic window, and a reserve.
- Slaves capture inputs at time $T_I$ and apply outputs at time $T_O$ relative to the clock, so all axes act together regardless of their position in the polling order.
- DP-V2 also provides **slave-to-slave communication** (Data eXchange Broadcast), in which a slave publishes data that other slaves read directly. This is used for master-axis cross-communication.

**Dynamic Servo Control (DSC)** (telegrams 5 and 6) lets the controller send a speed setpoint plus the current position error. The drive closes a fast local position loop:

$$n_{set,eff}=n_{set}+K_{PC}\cdot X_{err}$$

where $X_{err}$ (XERR) is the position deviation and $K_{PC}$ (KPC) the position-loop gain. This reduces dependence on the bus cycle for the inner loop.

---

### Encoder Profile

#### Purpose and Scope

The Encoder profile covers absolute and incremental **rotary**, **angular**, and **linear** encoders with a PROFIBUS interface. A controller reads position (and optionally speed) in a standardized format, configures resolution and direction in a standardized way, and presets a position value without vendor tools.

#### Profile Versions

| Version family | Basis | Notes |
| --- | --- | --- |
| **1.x** (classic) | Own cyclic data format and user parameters | Device classes (1 to 4) with increasing functions. Lower classes cover mandatory basics such as absolute position output, and higher classes add programmable parameters, preset, and extended functions [Unverified: the exact class-to-feature mapping varies by profile version]. |
| **4.x** | PROFIdrive encoder interface | Uses Gn_STW, Gn_ZSW, Gn_XIST1, Gn_XIST2 telegrams, the PROFIdrive parameter model, and optional isochronous mode |

#### Classic Encoder Functions (1.x)

- **Code sequence:** which rotation direction counts up (clockwise or counter-clockwise).
- **Scaling:** the encoder converts its raw physical position to application units, defined by **measuring units per revolution (MUR)** and **total measuring range (TMR)**.
- **Preset:** the controller writes a preset value in the output data. The encoder then applies an internal offset so that the current mechanical position reads as this value.
- **Velocity output** (higher classes): speed in a defined unit.
- **Diagnostics:** position error, memory error, warnings, alarms, operating time, offset value, profile version, and serial number, partly via the Slave_Diag extended area and partly via acyclic parameters.
- **Parameters** (in the Set_Prm user parameter data of Class 4 style devices): code sequence, a Class 4 functionality enable, commissioning diagnostics control, scaling function control, MUR, and TMR [Unverified for exact bit and octet positions].

#### Scaling Arithmetic

With physical resolution $N_{phys}$ steps per revolution and a configured MUR, a raw position $P_{raw}$ is scaled as

$$P_{scaled}=\left\lfloor\frac{P_{raw}\cdot MUR}{N_{phys}}\right\rfloor$$

and the total measuring range is $TMR=MUR\cdot N_{rev}$, where $N_{rev}$ is the number of revolutions in the range.

**Example**

A multiturn encoder has 13-bit singleturn resolution (8192 steps per revolution) and 12-bit multiturn resolution (4096 revolutions). The application wants 0.1° resolution, so MUR = 3600.

```python
N_PHYS = 8192          # 13-bit singleturn
REVS = 4096            # 12-bit multiturn
MUR = 3600             # 0.1 degree per unit
TMR = MUR * REVS       # total measuring range in units

def scale(raw):
    return (raw * MUR) // N_PHYS

raw = 3 * N_PHYS + 2048          # 3.25 revolutions
print("TMR =", TMR)
print("scaled =", scale(raw), "units =", scale(raw) / 10, "degrees")
```

**Output**



```
TMR = 14745600
scaled = 11700 units = 1170.0 degrees
```

The scaled value 11700 corresponds to 3.25 revolutions × 360° = 1170°. TMR = 14,745,600 fits comfortably in a 32-bit value.

#### Encoder Interface of Version 4.x

Version 4.x encoders exchange the same signals as the PROFIdrive encoder interface:

| Signal | Content |
| --- | --- |
| `Gn_STW` (control) | Bit-coded requests: reference-mark search, flying measurement (probe), absolute-value-cyclic request, parking the sensor, acknowledging a sensor error |
| `Gn_ZSW` (status) | Acknowledgments of the requests, and a sensor-error indication |
| `Gn_XIST1` | Cyclic actual position, in the units defined by the sensor format |
| `Gn_XIST2` | Absolute position when requested, or the **error code** when the sensor reports an error |

Standard telegrams 81 to 84 carry these values, with 82 and 83 adding a 16-bit or 32-bit speed value and 84 as a further variant [Unverified for exact telegram contents]. Resolution and structure are described by **parameter P979 (sensor format)**, which gives the number of steps per revolution, the number of determinable revolutions, and the shift factors that align `Gn_XIST1` and `Gn_XIST2`. In isochronous mode the encoder latches position at time $T_I$ of each clock cycle, and the cycle time depends on the device (often in the range of 250 µs to a few milliseconds [Unverified for specific devices]).

#### Commissioning and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Position counts the wrong way | Code sequence setting | Change the code sequence parameter |
| Position jumps at the range boundary | TMR not a whole multiple of MUR, or wrong revolution count | Correct MUR and TMR so that $N_{rev}=TMR/MUR$ is an integer |
| Position changes after power cycle | Preset applied but not stored, or an incremental encoder without a reference | Store the offset if the device supports it, or run the reference-mark search |
| Sensor error bit set | Code disk or electronics fault, supply problem | Read the error code in `Gn_XIST2` and acknowledge after the cause is fixed |
| Jitter in a multi-axis system | Isochronous mode not configured | Enable isochronous operation and set $T_I$ consistently |

---

### Ident Profile

#### Purpose and Scope

The **Ident profile** defines a standard interface for **identification systems**: RFID readers (LF, HF, and UHF), barcode readers, 2D code readers, and optical character recognition systems. A reader serves one or more antennas and communicates with **transponders (tags)** or codes. Without a profile, every vendor's reader has its own command format, so PLC code has to be rewritten when readers change. The Ident profile gives one command and response structure so that a PLC function block library can drive different readers.

#### Interface Concept

The communication follows a **command and response** pattern implemented on cyclic data with a handshake:

1. The PLC places a **command** (for example "read 16 bytes from address 0") in the output data and flips a **toggle** or trigger bit.
2. The reader signals **busy**, executes the RF or optical operation, and prepares the **response**.
3. The reader returns **response data** and a **status code**, and toggles its own handshake bit.
4. The PLC copies the data, evaluates the status, and acknowledges, and the next command can start.

```mermaid
sequenceDiagram
    participant PLC as PLC function block
    participant R as Ident device
    participant T as Tag or code
    PLC-\>\>R: Command, address, length, trigger toggle
    R->>PLC: Busy status
    R->>T: RF or optical access
    T->>R: Tag data
    R->>PLC: Response data, status code, response toggle
    PLC->>R: Acknowledge, ready for next command
```

Larger payloads than the cyclic data area allows are transferred over several cycles (segmentation). Configuration of the reader (antenna power, tag type, operating mode) is done through parameters, in Set_Prm user parameter data or via DP-V1 acyclic services.

#### Typical Commands

| Command | Function |
| --- | --- |
| Read | Read a defined number of bytes from a tag memory area |
| Write | Write bytes to a tag memory area |
| Inventory | Detect multiple tags in the field and report their identifiers |
| Get tag information | Return the UID and memory layout |
| Lock or unlock | Set or remove write protection |
| Format or initialize | Prepare a tag memory area |
| Reset reader | Return the reader to a defined state |
| Antenna on or off | Switch the RF field, for example to avoid interference |

The command set, memory-area addressing (UID, user memory, EPC memory in UHF, password area), and the data size that fits the cyclic window are defined per profile version. The exact byte layouts and status codes are implementation- and version-specific [Inference: shown below only as a generic illustration].

#### Illustrative Status Categories

| Category | Examples |
| --- | --- |
| Success | Command completed |
| Tag-related | No tag in field, tag left the field during access, multiple tags where one expected |
| Memory-related | Address or length out of range, write-protected area, write verification failed |
| Reader-related | Antenna fault, RF field disturbed, reader busy, command not supported |
| Communication | Invalid command format, handshake sequence error |

#### Generic Command Handshake (Illustrative)



```
(* Names are generic and not taken from a specific vendor library *)
IF xStart AND NOT xBusy THEN
    byCommand  := 16#01;            (* Read *)
    wStartAddr := 16#0000;
    wLength    := 16;
    xCmdToggle := NOT xCmdToggle;   (* trigger the new command *)
    xBusy      := TRUE;
END_IF;

IF xBusy AND (xRspToggle = xCmdToggle) THEN
    IF byStatus = 16#00 THEN
        (* copy response data to the application *)
    ELSE
        (* evaluate the error category *)
    END_IF;
    xBusy := FALSE;
END_IF;
```

#### Dynamic Reading Limits

For a moving tag (for example on a conveyor), the whole command must complete while the tag is inside the effective read zone. A planning bound is

$$v_{max}\le\frac{d_{zone}}{t_{cmd}}$$

where $d_{zone}$ is the length of the effective read zone along the direction of travel and $t_{cmd}$ is the full command duration, including the RF time, the reader processing time, and the PLC handshake over the PROFIBUS cycle.

**Example**

Assume (illustrative values) an effective zone of 100 mm and a command duration of 40 ms:

$$v_{max}\le\frac{0.1\ \text{m}}{0.04\ \text{s}}=2.5\ \text{m/s}$$

Reading more bytes, a slower bus cycle, or a smaller zone lowers the allowed speed, so a design must be checked against vendor read-time tables.

#### Installation and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Intermittent "no tag" | Tag outside the effective zone, metal environment detuning the tag, wrong tag orientation | Adjust the distance and orientation, use tags rated for metal mounting |
| Write errors but reads work | Write-protected area, low RF power, tag leaving the field | Check lock state, increase dwell time, or reduce data length |
| Slow cycles | Large payloads segmented over many bus cycles | Reduce the payload, shorten the bus cycle, or use a larger cyclic window |
| Mutual interference between readers | Overlapping RF fields | Separate antennas, use antenna on/off control or timing |
| PLC handshake stuck | Toggle or acknowledge logic error | Reset the reader and re-synchronize the toggle bits |

---

### Profile Integration Workflow

```mermaid
flowchart TD
    A["Select device and profile version"] --> B["Import GSD file into the engineering tool"]
    B --> C["Insert device and choose profile module or telegram"]
    C --> D["Set device parameters: addresses, scaling, F-Parameters, reader settings"]
    D --> E["Map process data to PLC tags or function block interfaces"]
    E --> F["Compile and download hardware and safety configuration"]
    F --> G["Commission: verify states, diagnostics, and data meaning"]
    G --> H["Validate safety functions and document the configuration"]
```

- The **GSD file** lists the modules the engineering tool offers, such as standard telegrams, encoder modules, F-modules, or reader command windows.
- A device may also report a **profile-specific identification** (for example PROFIdrive parameter P965) so that tools can tell which profile and version it implements.
- Use the profile version that the controller's function block library supports, because behavior can differ between versions.

---

### Comparison of the Four Profiles

| Aspect | PROFIsafe | PROFIdrive | Encoder | Ident |
| --- | --- | --- | --- | --- |
| Main goal | Safe communication | Drive control and parameters | Position and speed acquisition | Tag and code identification |
| Cyclic data | Safety PDU with CRC | Process data words (PZD) | Position (and speed) words | Command and response window |
| Acyclic use | iParameters | Parameter access via index 47 | Parameters, diagnostics | Configuration |
| Timing sensitivity | Watchdog `F_WD_Time` | High in AC4 and AC5, isochronous | High in isochronous mode | Moderate, command duration |
| State machine | F-Device states with passivation | Drive states S1 to S5 plus fault | Reference and error handling | Command handshake |
| Certification focus | Independent safety assessment | PI conformance tests | PI conformance tests | PI conformance tests |
| Typical fault source | Addressing, CRC, timeouts | Control word sequence, scaling | Scaling, direction, sensor error | RF environment, handshake |

Behavior and optional features vary between profile versions and devices, so the manufacturer's documentation and the GSD file for the specific device are authoritative.

---

**Key Points**

- A **profile** standardizes the meaning of PROFIBUS data for a device class, using ordinary DP mechanisms (GSD modules, Set_Prm, Slave_Diag, DP-V1 acyclic services, DP-V2 isochronous mode).
- **PROFIsafe** uses the **black channel** principle: a safety layer in the F-Host and F-Device detects corruption, repetition, loss, delay, insertion, and masquerade with a CRC, a consecutive number, a watchdog (`F_WD_Time`), and a codename (`F_Source_Add`, `F_Dest_Add`). On errors the F-Device outputs **fail-safe values**, usually followed by operator acknowledgment.
- The communication share of a SIL 3 safety function is limited to **1 %** of the budget (about $10^{-9}\ \text{h}^{-1}$ in high-demand mode).
- **PROFIdrive** provides standard telegrams (for example telegram 1 as PZD-2/2, telegram 3 as PZD-5/9), a control and status word pair (STW1, ZSW1), a drive state machine, speed normalization (`0x4000` = 100 % in 16 bits), and parameter access through **DP-V1 index 47**.
- Isochronous mode (clock telegram, times in 1/12 µs) and **Dynamic Servo Control** ($n_{set,eff}=n_{set}+K_{PC}\cdot X_{err}$) support fast multi-axis motion control.
- The **Encoder profile** standardizes code sequence, scaling (MUR and TMR), preset, speed, and diagnostics in the classic version, and uses the PROFIdrive Gn_ interface and parameter P979 in version 4.x.
- The **Ident profile** gives readers a common command and response interface with a handshake. Read speed is limited by $v_{max}\le d_{zone}/t_{cmd}$.
- Exact bit positions, error codes, class contents, and telegram contents are **version-specific**, so confirm them against the PI specification and the device documentation.

**Conclusion**

Profiles turn PROFIBUS from a byte transport into a set of interoperable device interfaces. PROFIsafe adds provable safety over standard cabling, PROFIdrive standardizes drive control from simple speed setpoints to isochronous multi-axis motion, the Encoder profile gives positions a defined format and configuration, and the Ident profile unifies RFID and code readers. Reliable use depends on choosing a compatible profile version, configuring modules and parameters from the GSD file correctly, and verifying the state machines, scaling, and diagnostics at commissioning. Values in this reference are drawn from commonly documented profile behavior, so treat the PI specifications, the IEC standards, and the vendor manuals as the final authority.

**Related Topics**

- PROFIBUS DP-V1 acyclic services (Class 1 and Class 2 masters, data records, alarms)
- PROFIBUS DP-V2: isochronous mode, slave-to-slave communication, and time synchronization
- GSD file structure, modules, and user parameter data
- PROFIsafe system design: safety program signatures, response-time calculation, and validation
- IEC 61800-5-2 safe drive functions (STO, SS1, SLS, SBC) with PROFIsafe
- PROFIBUS PA profiles and device diagnosis (NAMUR NE 107)
- PROFINET equivalents of PROFIdrive, PROFIsafe, and Ident
- RFID fundamentals: frequency bands, antenna fields, and tag memory structure
- Encoder technologies: absolute, incremental, multiturn, and linear measuring systems