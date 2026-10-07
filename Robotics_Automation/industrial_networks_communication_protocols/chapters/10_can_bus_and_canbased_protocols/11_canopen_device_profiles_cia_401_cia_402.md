## CANopen Device Profiles (CiA 401, CiA 402)


### Overview

A **CANopen device profile** standardizes the behavior and Object Dictionary (OD) content of a class of devices so that products from different vendors can be exchanged without custom integration. The communication profile (CiA 301) defines *how* data moves (NMT, SDO, PDO, SYNC, EMCY, Heartbeat); a device profile defines *what* the data means and how the device behaves.

Device profiles live in the **standardized device profile area** of the OD, indices **0x6000 to 0x9FFF**. Each profile also constrains which communication objects are mandatory, default PDO mappings, and error behavior.

Two of the most widely used profiles are:

| Profile | Device class | Typical products |
| --- | --- | --- |
| **CiA 401** | Generic I/O modules | Digital and analog input/output modules, remote I/O blocks |
| **CiA 402** | Drives and motion control | Servo drives, stepper drives, frequency inverters (also standardized internationally as IEC 61800-7-201 and IEC 61800-7-301) |

**Key Points**

- The device type object **0x1000** identifies the profile: the lower 16 bits carry the profile number (for example 401 = 0x0191, 402 = 0x0192), and the upper 16 bits carry profile-specific additional information.
- CiA 401 is a *data-centric* profile: the OD is organized by channel groups (8-bit, 16-bit, 32-bit digital, analog channels).
- CiA 402 is a *behavior-centric* profile: a **finite state machine** (Power Disabled to Operation Enabled) and a set of **operation modes** define how a drive is controlled.
- Both profiles rely on PDO mapping to move process data efficiently, and on SDO access for configuration.
- Profile support is described in the device's **EDS** file, so tools can configure a device without hardcoded knowledge.
- Exact object lists and sub-index assignments vary between profile revisions and vendors; always confirm against the device manual and EDS.

---

### Refresher: Object Dictionary and PDO Mapping

The **Object Dictionary** is the indexed table (16-bit index, 8-bit sub-index) through which every CANopen parameter and variable is accessed. **Process Data Objects (PDOs)** transmit mapped OD variables in the 8-byte data field of a CAN frame with no protocol overhead. Each mapping entry is a 32-bit value: index (bits 31 to 16), sub-index (bits 15 to 8), and length in bits (bits 7 to 0). A PDO's contents therefore depend entirely on prior mapping configuration, which device profiles standardize through **default mappings**.

---

### Role of Device Profiles

| Aspect | Without a profile | With a profile |
| --- | --- | --- |
| OD layout | Manufacturer-specific (0x2000 to 0x5FFF) | Standardized (0x6000 to 0x9FFF) |
| Default PDO mapping | Vendor-defined | Predefined by the profile |
| Device behavior | Vendor-defined | Specified (state machine, modes) |
| Interchangeability | Low | High |
| Configuration tools | Vendor-specific | Generic tools using EDS |

Vendors may extend a profile with manufacturer-specific objects in 0x2000 to 0x5FFF without breaking conformance.

---

## CiA 401: Generic I/O Modules

### Scope

CiA 401 defines input and output modules with:

- Digital inputs and outputs
- Analog inputs and outputs
- Optional per-channel filtering, polarity, interrupt (change-of-state) behavior, and analog scaling and limit monitoring

The device type (0x1000) low word is 0x0191 (401); the high word encodes which I/O types are present (digital input, digital output, analog input, analog output).

### Digital I/O Objects

| Index | Name | Description |
| --- | --- | --- |
| 0x6000 | Read Digital Input 8-bit | Array of input bytes; sub-index 0 = number of 8-bit blocks |
| 0x6002 | Polarity Input 8-bit | Inverts selected input bits |
| 0x6003 | Filter Constant Input 8-bit | Enables input filtering per bit |
| 0x6005 | Global Interrupt Enable Digital 8-bit | Enables change-of-state PDO triggering |
| 0x6006 | Interrupt Mask Any Change 8-bit | Selects bits that trigger on any change |
| 0x6007 | Interrupt Mask Low-to-High 8-bit | Selects bits triggering on rising edge |
| 0x6008 | Interrupt Mask High-to-Low 8-bit | Selects bits triggering on falling edge |
| 0x6100 | Read Digital Input 16-bit | 16-bit grouping (same pattern as 0x6000) |
| 0x6120 | Read Digital Input 32-bit | 32-bit grouping |
| 0x6200 | Write Digital Output 8-bit | Output bytes |
| 0x6202 | Polarity Output 8-bit | Inverts selected outputs |
| 0x6206 | Error Mode Output 8-bit | Whether an output takes a substitute value on error |
| 0x6207 | Error Value Output 8-bit | Substitute output value on error |
| 0x6300 | Write Digital Output 16-bit | 16-bit grouping |
| 0x6320 | Write Digital Output 32-bit | 32-bit grouping |

The grouping (8-, 16-, 32-bit) exists purely to match PDO mapping granularity; the same physical channels can appear in different groupings depending on the device.

### Analog I/O Objects

| Index | Name | Description |
| --- | --- | --- |
| 0x6401 | Read Analog Input 16-bit | Array of 16-bit raw input values |
| 0x6402 | Read Analog Input 32-bit | 32-bit raw values |
| 0x6403 | Read Analog Input Float | Floating-point values |
| 0x6410 | Write Analog Output 16-bit | 16-bit output values |
| 0x6411 | Write Analog Output 32-bit | 32-bit output values |
| 0x6412 | Write Analog Output Float | Floating-point outputs |
| 0x6421 | Analog Input Interrupt Trigger Selection | Selects triggering conditions (upper limit, lower limit, delta, and others) |
| 0x6423 | Analog Input Global Interrupt Enable | Enables analog change-triggered PDOs |
| 0x6424 | Analog Input Interrupt Upper Limit Integer | Upper trigger threshold |
| 0x6425 | Analog Input Interrupt Lower Limit Integer | Lower trigger threshold |
| 0x6426 | Analog Input Interrupt Delta Unsigned | Minimum change for triggering |
| 0x6431 | Analog Input Offset | Offset applied to raw value |
| 0x6432 | Analog Input Scaling | Scaling factor |

The index assignments above follow common CiA 401 conventions; some numbers differ between revisions and between integer and floating-point variants, so verify against the EDS.

### Default PDO Mapping (Typical)

| PDO | Direction (device view) | Typical content |
| --- | --- | --- |
| TPDO1 | Transmit | Digital inputs (0x6000, up to 8 bytes of 8-bit inputs) |
| TPDO2 | Transmit | Analog inputs 1 to 4 (0x6401, 16-bit each) |
| RPDO1 | Receive | Digital outputs (0x6200) |
| RPDO2 | Receive | Analog outputs 1 to 4 (0x6411) |

**Example: TPDO1 carrying two digital input bytes**

Mapping object 0x1A00:

| Sub-index | Value | Meaning |
| --- | --- | --- |
| 0x00 | 2 | Two mapped entries |
| 0x01 | 0x60000108 | 0x6000 sub 1, 8 bits |
| 0x02 | 0x60000208 | 0x6000 sub 2, 8 bits |

If bit 3 of the first input byte goes high, a TPDO with COB-ID 0x180 + node-ID is sent (if change-of-state triggering is enabled through 0x6005 and the relevant mask), for example:



```
COB-ID 0x185, DLC 2: 08 00
```

### Event and Error Behavior

- **Change-of-state**: digital inputs send a TPDO on selected edges (0x6006 to 0x6008), gated by 0x6005. Analog inputs trigger on limits or delta (0x6421 to 0x6426).
- **Output error mode**: when communication fails (for example, heartbeat consumer timeout) or the node leaves Operational, outputs can hold their last value or go to a defined substitute value (0x6206 and 0x6207). This is a key safety-related configuration for actuators.
- **Fault reporting**: the device reports faults such as wire break or out-of-range through EMCY and the error register (0x1001).

**Example: Read digital inputs of node 4 through SDO**



```
Request  COB-ID 0x604, DLC 8: 40 00 60 01 00 00 00 00
Response COB-ID 0x584, DLC 8: 4F 00 60 01 A5 00 00 00
```

The response specifier 0x4F signals a 1-byte expedited upload, and the value is 0xA5.

---

## CiA 402: Drives and Motion Control

### Scope

CiA 402 defines a common control and status interface for electric drives: servo drives, stepper drives, frequency inverters, and similar power-conversion devices. The device type (0x1000) low word is 0x0192 (402); the high word describes supported modes.

The profile has three main parts:

1. **Device control**: a power state machine driven by the **controlword** (0x6040) and reported through the **statusword** (0x6041).
2. **Modes of operation**: position, velocity, and torque control variants, plus homing and interpolation.
3. **Common parameters**: units, limits, feedback and motor data.

### Core Objects

| Index | Name | Type | Access | Description |
| --- | --- | --- | --- | --- |
| 0x603F | Error code | UNSIGNED16 | ro | Last drive error |
| 0x6040 | Controlword | UNSIGNED16 | rw | Commands to the state machine and modes |
| 0x6041 | Statusword | UNSIGNED16 | ro | Drive state and status flags |
| 0x605A | Quick stop option code | INTEGER16 | rw | Reaction on quick stop |
| 0x605B | Shutdown option code | INTEGER16 | rw | Reaction on shutdown |
| 0x605C | Disable operation option code | INTEGER16 | rw | Reaction on disable |
| 0x605E | Fault reaction option code | INTEGER16 | rw | Reaction on fault |
| 0x6060 | Modes of operation | INTEGER8 | rw | Requested operation mode |
| 0x6061 | Modes of operation display | INTEGER8 | ro | Active operation mode |
| 0x6062 | Position demand value | INTEGER32 | ro | Current position setpoint |
| 0x6063 | Position actual internal value | INTEGER32 | ro | Position in encoder increments |
| 0x6064 | Position actual value | INTEGER32 | ro | Position in user units |
| 0x6065 | Following error window | UNSIGNED32 | rw | Allowed position deviation |
| 0x6067 | Position window | UNSIGNED32 | rw | Tolerance for target reached |
| 0x606C | Velocity actual value | INTEGER32 | ro | Measured velocity |
| 0x6071 | Target torque | INTEGER16 | rw | Torque setpoint (per mille of rated torque) |
| 0x6077 | Torque actual value | INTEGER16 | ro | Measured torque |
| 0x607A | Target position | INTEGER32 | rw | Position setpoint |
| 0x607C | Home offset | INTEGER32 | rw | Homing reference offset |
| 0x607D | Software position limit | ARRAY | rw | Minimum and maximum position |
| 0x607F | Max profile velocity | UNSIGNED32 | rw | Velocity limit |
| 0x6081 | Profile velocity | UNSIGNED32 | rw | Velocity in profile position mode |
| 0x6083 | Profile acceleration | UNSIGNED32 | rw | Acceleration ramp |
| 0x6084 | Profile deceleration | UNSIGNED32 | rw | Deceleration ramp |
| 0x6098 | Homing method | INTEGER8 | rw | Selects homing procedure |
| 0x6099 | Homing speeds | ARRAY | rw | Search and zero speeds |
| 0x609A | Homing acceleration | UNSIGNED32 | rw | Homing ramp |
| 0x60FF | Target velocity | INTEGER32 | rw | Velocity setpoint |
| 0x6502 | Supported drive modes | UNSIGNED32 | ro | Bit field of supported modes |

Units are determined by the device's factor group (objects 0x608F to 0x6097 in many implementations) or by SI-unit-based scaling in newer revisions, so position values may be encoder increments or user units, depending on configuration.

### Modes of Operation (0x6060 and 0x6061)

| Value | Mode | Abbreviation |
| --- | --- | --- |
| 1 | Profile position | pp |
| 2 | Velocity (older mode, vendor-defined ramp) | vl |
| 3 | Profile velocity | pv |
| 4 | Profile torque | tq |
| 6 | Homing | hm |
| 7 | Interpolated position | ip |
| 8 | Cyclic synchronous position | csp |
| 9 | Cyclic synchronous velocity | csv |
| 10 | Cyclic synchronous torque | cst |
| 0 | No mode assigned |  |

Writing 0x6060 requests a mode; the drive reports the active mode in 0x6061. The application should wait until 0x6061 matches before relying on the new mode. Which modes a drive supports is listed in 0x6502.

### The CiA 402 Power State Machine

The drive's power stage is governed by a state machine controlled by bits in the controlword and reported in the statusword.

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn: Power on
    NotReadyToSwitchOn --> SwitchOnDisabled: Automatic
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchedOn: Switch on
    SwitchedOn --> OperationEnabled: Enable operation
    OperationEnabled --> SwitchedOn: Disable operation
    SwitchedOn --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchOnDisabled: Disable voltage
    OperationEnabled --> ReadyToSwitchOn: Shutdown
    OperationEnabled --> SwitchOnDisabled: Disable voltage
    SwitchedOn --> SwitchOnDisabled: Disable voltage
    OperationEnabled --> QuickStopActive: Quick stop
    QuickStopActive --> SwitchOnDisabled: Disable voltage / stop complete
    QuickStopActive --> OperationEnabled: Enable operation (option dependent)
    OperationEnabled --> FaultReactionActive: Fault detected
    SwitchedOn --> FaultReactionActive: Fault detected
    ReadyToSwitchOn --> FaultReactionActive: Fault detected
    FaultReactionActive --> Fault: Reaction finished
    Fault --> SwitchOnDisabled: Fault reset (rising edge on bit 7)
```

**Power state machine (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 260" width="820" height="260" font-family="monospace" font-size="11">
<title>CiA 402 Power State Sequence (svg_diagram)</title>
<text x="410" y="20" text-anchor="middle" font-weight="bold">CiA 402 Power State Sequence (svg_diagram)</text>
<rect x="10" y="60" width="120" height="50" fill="#fadbd8" stroke="#c0392b" />
<text x="70" y="82" text-anchor="middle">Switch On</text>
<text x="70" y="98" text-anchor="middle">Disabled</text>
<rect x="180" y="60" width="120" height="50" fill="#fdebd0" stroke="#b9770e" />
<text x="240" y="82" text-anchor="middle">Ready to</text>
<text x="240" y="98" text-anchor="middle">Switch On</text>
<rect x="350" y="60" width="120" height="50" fill="#fef9e7" stroke="#b7950b" />
<text x="410" y="82" text-anchor="middle">Switched On</text>
<text x="410" y="98" text-anchor="middle">(power stage off)</text>
<rect x="520" y="60" width="140" height="50" fill="#d5f5e3" stroke="#1e8449" />
<text x="590" y="82" text-anchor="middle">Operation</text>
<text x="590" y="98" text-anchor="middle">Enabled</text>
<line x1="130" y1="85" x2="180" y2="85" stroke="#000" marker-end="url(#a)" />
<line x1="300" y1="85" x2="350" y2="85" stroke="#000" />
<line x1="470" y1="85" x2="520" y2="85" stroke="#000" />
<text x="155" y="130" text-anchor="middle">Shutdown</text>
<text x="325" y="130" text-anchor="middle">Switch on</text>
<text x="495" y="130" text-anchor="middle">Enable op.</text>
<text x="70" y="170">Controlword: 0x06, 0x07, 0x0F in sequence</text>
<text x="70" y="190">Fault reset: rising edge on bit 7 of controlword</text>
</svg>

#### Controlword (0x6040) Commands

Bits 0 to 3 and bit 7 select the state transitions:

| Command | Bit 7 | Bit 3 | Bit 2 | Bit 1 | Bit 0 | Typical value |
| --- | --- | --- | --- | --- | --- | --- |
| Shutdown | 0 | X | 1 | 1 | 0 | 0x0006 |
| Switch on | 0 | 0 | 1 | 1 | 1 | 0x0007 |
| Switch on + enable operation | 0 | 1 | 1 | 1 | 1 | 0x000F |
| Disable voltage | 0 | X | X | 0 | X | 0x0000 |
| Quick stop | 0 | X | 0 | 1 | X | 0x0002 |
| Disable operation | 0 | 0 | 1 | 1 | 1 | 0x0007 |
| Enable operation | 0 | 1 | 1 | 1 | 1 | 0x000F |
| Fault reset | rising edge 0 to 1 | X | X | X | X | 0x0080 |

X means "don't care." Bits 4 to 6 and 8 are mode-specific (for example, "new set-point" in profile position mode).

#### Statusword (0x6041) State Decoding

The state is decoded from bits 0 to 3, 5, and 6 (mask 0x006F):

| State | Statusword (mask 0x006F) |
| --- | --- |
| Not ready to switch on | xxxx xxxx x0xx 0000 |
| Switch on disabled | xxxx xxxx x1xx 0000 |
| Ready to switch on | xxxx xxxx x01x 0001 |
| Switched on | xxxx xxxx x01x 0011 |
| Operation enabled | xxxx xxxx x01x 0111 |
| Quick stop active | xxxx xxxx x00x 0111 |
| Fault reaction active | xxxx xxxx x0xx 1111 |
| Fault | xxxx xxxx x0xx 1000 |

Other important statusword bits:

| Bit | Name | Meaning |
| --- | --- | --- |
| 4 | Voltage enabled | Power supplied to the drive |
| 5 | Quick stop | Low = quick stop is active |
| 7 | Warning | A warning is present |
| 9 | Remote | Drive can be controlled through the bus |
| 10 | Target reached | Setpoint reached (mode dependent) |
| 11 | Internal limit active | A limit (torque, current, position) is active |
| 12, 13 | Mode-specific | For example set-point acknowledge, following error, homing attained |

**Example: Enable a drive on node 3 using RPDO/SDO writes (state machine sequence)**

| Step | Controlword written | Resulting state (statusword low bits) |
| --- | --- | --- |
| 1 | 0x0080 (fault reset, if in Fault) | Switch on disabled |
| 2 | 0x0006 (shutdown) | Ready to switch on |
| 3 | 0x0007 (switch on) | Switched on |
| 4 | 0x000F (enable operation) | Operation enabled |

SDO write of the shutdown command to 0x6040:



```
Request  COB-ID 0x603, DLC 8: 2B 40 60 00 06 00 00 00
Response COB-ID 0x583, DLC 8: 60 40 60 00 00 00 00 00
```

The application should read the statusword after each step and proceed only when the expected state is confirmed, rather than relying on fixed delays.

### Operation Modes in Detail

#### Profile Position Mode (pp, mode 1)

The drive generates its own trapezoidal motion profile to a target.

| Object | Role |
| --- | --- |
| 0x607A | Target position |
| 0x6081 | Profile velocity |
| 0x6083 / 0x6084 | Profile acceleration / deceleration |
| 0x6040 bit 4 | New set-point (rising edge starts a move) |
| 0x6040 bit 5 | Change set-point immediately |
| 0x6040 bit 6 | Absolute (0) or relative (1) target |
| 0x6041 bit 10 | Target reached |
| 0x6041 bit 12 | Set-point acknowledge |
| 0x6041 bit 13 | Following error |

**Example: Move to position 20000 in profile position mode**

1. Write 0x6060 = 1 and confirm 0x6061 = 1.
2. Write 0x6081 (velocity), 0x6083, 0x6084 (ramps).
3. Enable operation (controlword 0x000F).
4. Write 0x607A = 20000.
5. Set controlword to 0x001F (bit 4 set) to start the move; the drive acknowledges through statusword bit 12.
6. Clear bit 4 (controlword 0x000F); wait until statusword bit 10 (target reached) is set.

#### Profile Velocity Mode (pv, mode 3)

The drive ramps to a target velocity in 0x60FF using profile acceleration and deceleration. Statusword bit 10 indicates that the target velocity has been reached, and bit 12 indicates zero speed in many implementations (behavior is mode-dependent, so check the device documentation).

#### Profile Torque Mode (tq, mode 4)

The drive applies a target torque in 0x6071 (per mille of rated torque), with a slope defined by 0x6087. Torque limits apply through 0x6072.

#### Homing Mode (hm, mode 6)

The drive searches for a reference using a method selected in 0x6098 (for example, negative limit switch, positive limit switch, home switch, index pulse, or current position). Speeds come from 0x6099 and the acceleration from 0x609A. Statusword bit 12 (homing attained) and bit 13 (homing error) report the outcome. The home offset (0x607C) defines the zero position relative to the reference.

#### Interpolated Position Mode (ip, mode 7)

A master supplies position points at regular intervals (typically synchronized by SYNC); the drive interpolates between them. It is used for coordinated multi-axis motion and is largely superseded by the cyclic synchronous modes in new designs.

#### Cyclic Synchronous Modes (csp, csv, cst; modes 8, 9, 10)

The controller closes the motion profile loop and sends a new setpoint every cycle:

| Mode | Setpoint | Feed-forward | Typical use |
| --- | --- | --- | --- |
| csp | Target position (0x607A) | Velocity offset (0x60B1), torque offset (0x60B2) | Multi-axis interpolation, CNC, robotics |
| csv | Target velocity (0x60FF) | Torque offset (0x60B2) | Velocity-controlled axes with external position loop |
| cst | Target torque (0x6071) |  | Force control, external control loops |

Setpoints are commonly sent in an RPDO triggered by SYNC (transmission type 1), and the drive applies them at the same instant on every axis, giving deterministic coordination. The SYNC period (object 0x1006) is typically 1 ms to 10 ms, and the drive's internal interpolation smooths between cycles. Jitter and cycle time performance depend on the drive hardware and bus load, so measure rather than assume.

**Cycle time budget**

$$T_{sync} \ge \sum_{i=1}^{n} C_i + T_{margin}$$

where $C_i$ is the worst-case transmission time of each PDO within the cycle (including stuff bits) and $T_{margin}$ covers SDO traffic, EMCY, heartbeat, and latency from non-preemptive arbitration. For 4 axes with one 8-byte RPDO and one 8-byte TPDO each at 1 Mbit/s, the worst-case frame time is 135 µs per frame:

$$8 \times 135\ \mu s = 1080\ \mu s$$

so a 2 ms SYNC cycle leaves roughly 46% of the time for margin and other traffic, while a 1 ms cycle would not fit these eight frames at all.

### Default PDO Mapping for CiA 402 (Typical)

| PDO | Direction | Typical content |
| --- | --- | --- |
| RPDO1 | Receive | Controlword (0x6040) |
| RPDO2 | Receive | Controlword (0x6040) + Target position (0x607A) |
| RPDO3 | Receive | Controlword (0x6040) + Target velocity (0x60FF) |
| RPDO4 | Receive | Controlword (0x6040) + Target torque (0x6071) or mode of operation (0x6060) |
| TPDO1 | Transmit | Statusword (0x6041) |
| TPDO2 | Transmit | Statusword (0x6041) + Position actual value (0x6064) |
| TPDO3 | Transmit | Statusword (0x6041) + Velocity actual value (0x606C) |
| TPDO4 | Transmit | Statusword (0x6041) + Torque actual value (0x6077) |

This mapping follows the common predefined layout; vendors may vary it, so confirm through the mapping objects (0x1600 to 0x1603 and 0x1A00 to 0x1A03) or the EDS.

**Example: RPDO2 with controlword and target position**

Mapping object 0x1601:

| Sub-index | Value | Meaning |
| --- | --- | --- |
| 0x00 | 2 | Two entries |
| 0x01 | 0x60400010 | Controlword, 16 bits |
| 0x02 | 0x607A0020 | Target position, 32 bits |

Frame to node 3 (COB-ID 0x303) setting controlword 0x001F and target position 20000 (0x00004E20):



```
COB-ID 0x303, DLC 6: 1F 00 20 4E 00 00
```

### Error Handling and Fault Reaction

- A drive error moves the state machine to **Fault reaction active**, then **Fault**. The reaction (for example disable drive, slow down on ramp, quick-stop ramp) is configured in **0x605E**.
- The error code is available in **0x603F**, and the drive sends an **EMCY** frame with an emergency error code and the error register (0x1001).
- A **fault reset** (rising edge on controlword bit 7) is accepted only after the cause is cleared.
- **Quick stop** reaction is configured in 0x605A; **shutdown** and **disable operation** reactions are in 0x605B and 0x605C.
- Following-error monitoring uses 0x6065 (window) and 0x6066 (timeout).
- Communication failure (for example a heartbeat consumer timeout) should trigger a defined drive reaction, typically configured in the communication error behavior object 0x1029 (error behavior) and mapped to a state-machine reaction.

### Units and Scaling

CiA 402 drives can report values in internal units or scaled user units.

- **Factor group** (objects such as 0x6093 position factor, 0x6094 velocity encoder factor, 0x6097 acceleration factor) converts between user units and internal increments. Implementation details differ across vendors and profile revisions.
- Newer revisions introduce SI-unit-based scaling (for example dimension index and notation index objects) so a controller can interpret values in standard units. [Inference] Adoption varies across products, so check the target device for support.
- Always confirm the meaning of position, velocity, and torque units in the manual before commanding motion.

---

### Comparing CiA 401 and CiA 402

| Aspect | CiA 401 | CiA 402 |
| --- | --- | --- |
| Device class | Generic I/O | Drives and motion control |
| Behavior model | Simple: read and write channels | State machine plus operation modes |
| Timing sensitivity | Low to moderate | High for cyclic synchronous modes |
| Key objects | 0x6000 (digital in), 0x6200 (digital out), 0x6401 (analog in), 0x6411 (analog out) | 0x6040, 0x6041, 0x6060, 0x607A, 0x60FF |
| PDO usage | Change-of-state or periodic | Cyclic synchronous with SYNC, or event driven |
| Safety implications | Output error mode on comm loss | Fault reaction, quick stop, safe torque off (via separate safety mechanisms) |
| Typical configuration effort | Low | High (tuning, homing, limits) |

---

### Other Common Device Profiles

| Profile | Device class |
| --- | --- |
| CiA 404 | Measuring devices and closed-loop controllers |
| CiA 406 | Encoders |
| CiA 408 | Hydraulic proportional valves and pumps |
| CiA 410 | Inclinometers |
| CiA 412 | Medical devices |
| CiA 413 | Truck gateways |
| CiA 417 | Lift (elevator) control systems |
| CiA 418 / 419 | Battery modules and chargers |

The list shows representative profiles, and CiA publishes further application profiles and profile updates.

---

### Implementation Examples

#### Python with python-canopen: Enabling a Drive and Moving (Profile Position)

```python
import time
import canopen

network = canopen.Network()
network.connect(channel="can0", interface="socketcan", bitrate=1000000)
node = network.add_node(3, "drive.eds")

def wait_state(mask, value, timeout=2.0):
    end = time.time() + timeout
    while time.time() < end:
        if node.sdo[0x6041].raw & mask == value:
            return True
        time.sleep(0.01)
    raise TimeoutError(f"State not reached, statusword=0x{node.sdo[0x6041].raw:04X}")

node.nmt.state = "OPERATIONAL"

# Fault reset if needed
if node.sdo[0x6041].raw & 0x004F == 0x0008:
    node.sdo[0x6040].raw = 0x0080
    time.sleep(0.05)
    node.sdo[0x6040].raw = 0x0000

# Select profile position mode
node.sdo[0x6060].raw = 1
while node.sdo[0x6061].raw != 1:
    time.sleep(0.01)

# Profile parameters
node.sdo[0x6081].raw = 50000      # profile velocity (drive units)
node.sdo[0x6083].raw = 100000     # acceleration
node.sdo[0x6084].raw = 100000     # deceleration

# Power state machine
node.sdo[0x6040].raw = 0x0006
wait_state(0x006F, 0x0021)        # Ready to switch on
node.sdo[0x6040].raw = 0x0007
wait_state(0x006F, 0x0023)        # Switched on
node.sdo[0x6040].raw = 0x000F
wait_state(0x006F, 0x0027)        # Operation enabled

# Start move
node.sdo[0x607A].raw = 20000
node.sdo[0x6040].raw = 0x001F     # new set-point (bit 4)
time.sleep(0.01)
node.sdo[0x6040].raw = 0x000F     # clear bit 4

# Wait for target reached (statusword bit 10)
while not (node.sdo[0x6041].raw & 0x0400):
    time.sleep(0.01)
print("Position:", node.sdo[0x6064].raw)

network.disconnect()
```

**Output** (example):



```
Position: 20000
```

This uses SDO for clarity. Real-time applications use RPDO/TPDO for controlword, statusword and setpoints. Object names and scaling depend on the drive, so adapt values and the EDS accordingly.

#### can-utils: Manual State Machine Sequence

```bash
sudo ip link set can0 type can bitrate 1000000
sudo ip link set can0 up

cansend can0 000#0103            # NMT: start node 3
cansend can0 603#2B40600006000000   # controlword 0x0006 (shutdown)
cansend can0 603#2B40600007000000   # controlword 0x0007 (switch on)
cansend can0 603#2B4060000F000000   # controlword 0x000F (enable operation)
cansend can0 603#4041600000000000   # read statusword 0x6041
candump can0
```

**Output** (example):



```
  can0  603   [8]  40 41 60 00 00 00 00 00
  can0  583   [8]  4B 41 60 00 37 02 00 00
```

The statusword 0x0237 has low bits 0x37, so masked with 0x6F gives 0x27 (Operation enabled).

#### C Sketch: Decoding the CiA 402 State

```c
#include <stdint.h>

typedef enum {
    ST_NOT_READY, ST_SWITCH_ON_DISABLED, ST_READY_TO_SWITCH_ON,
    ST_SWITCHED_ON, ST_OPERATION_ENABLED, ST_QUICK_STOP_ACTIVE,
    ST_FAULT_REACTION_ACTIVE, ST_FAULT, ST_UNKNOWN
} cia402_state_t;

cia402_state_t cia402_decode(uint16_t sw) {
    if ((sw & 0x004F) == 0x0000) return ST_NOT_READY;
    if ((sw & 0x004F) == 0x0040) return ST_SWITCH_ON_DISABLED;
    if ((sw & 0x006F) == 0x0021) return ST_READY_TO_SWITCH_ON;
    if ((sw & 0x006F) == 0x0023) return ST_SWITCHED_ON;
    if ((sw & 0x006F) == 0x0027) return ST_OPERATION_ENABLED;
    if ((sw & 0x006F) == 0x0007) return ST_QUICK_STOP_ACTIVE;
    if ((sw & 0x004F) == 0x000F) return ST_FAULT_REACTION_ACTIVE;
    if ((sw & 0x004F) == 0x0008) return ST_FAULT;
    return ST_UNKNOWN;
}
```

The masks follow the statusword table above. Confirm bit assignments against the profile revision the drive implements.

---

### Design Guidelines

1. **Read 0x1000 and 0x6502** at startup to verify the device profile and the supported modes before configuration.
2. **Drive the state machine explicitly**: write a command, then poll or receive the statusword, and advance only when the expected state is reached.
3. **Use PDOs for controlword, statusword, and cyclic setpoints**; use SDOs for configuration and diagnostics only.
4. **Choose cyclic synchronous modes** (csp, csv, cst) for coordinated multi-axis systems, with SYNC-triggered PDOs and a cycle time verified against bus load.
5. **Change modes only in a safe state**: many drives require the power stage to be disabled or the drive to be at standstill before accepting a new mode in 0x6060.
6. **Configure fault, quick-stop, and communication-loss reactions** (0x605A to 0x605E, 0x1029) before enabling motion, and test them.
7. **Set software position limits, following error window, and torque limits** appropriate to the mechanics.
8. **For I/O modules, set output error mode and error values** (0x6206, 0x6207) so actuators reach a safe state on communication loss.
9. **Use the EDS** for name and scaling lookups, and confirm units before commanding values.
10. **Treat safety functions such as Safe Torque Off as separate mechanisms**: CiA 402 fault reactions are not a safety function on their own, so use certified safety hardware or CANopen Safety where required.
11. **Validate with the vendor's conformance details**: profile implementations differ in optional objects and mode-specific bit usage.

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Drive stays in Switch on disabled | Missing shutdown command, STO or enable input inactive, or unresolved fault condition | Send 0x0006; check hardware enable and fault sources |
| Drive will not leave Fault | Fault cause still present, or reset not sent as a rising edge | Clear the cause; write 0x0000 then 0x0080 |
| Controlword accepted but no motion | Wrong mode in 0x6061, target not set, or "new set-point" bit not toggled | Verify 0x6061, set 0x607A, toggle bit 4 |
| Target reached never set | Position window (0x6067) too tight or following error | Adjust window and timing; check tuning |
| Following error (statusword bit 13) | Acceleration too high, load too large, or tuning off | Reduce the profile, adjust gains, check the mechanics |
| Motion jitter in csp mode | SYNC jitter or bus overload | Reduce bus load, shorten frame count, raise SYNC priority via COB-ID choice |
| Mode change ignored | Drive not in an allowed state | Disable operation first, then switch modes |
| Wrong position scaling | Factor group not configured | Check 0x6093 and related objects, or SI-unit objects |
| Digital input PDO not sent | Global interrupt disabled or mask not set | Set 0x6005 and edge masks (0x6006 to 0x6008) |
| Outputs stuck after comm loss | Error mode set to hold | Configure 0x6206 and 0x6207 |
| SDO abort 0x06010002 | Writing a read-only object (for example statusword) | Use the correct object |
| SDO abort 0x06090030 | Value outside allowed range | Check limits in the EDS |

**Diagnostic techniques**

1. Log statusword, controlword, and error code (0x603F) together with the NMT state to see the exact transition where a failure happens.
2. Capture the bus with a CANopen-aware analyzer and check the PDO mapping and timing.
3. Read error history (0x1003) and the error register (0x1001).
4. Compare the device EDS to the manual, since documentation errors and optional objects are common.

---

**Conclusion**

CANopen device profiles turn the generic CiA 301 communication services into interoperable device behavior. CiA 401 standardizes I/O modules through channel-group objects in 0x6000 to 0x64xx, with change-of-state PDO triggering and configurable output error behavior. CiA 402 standardizes drives through a power state machine controlled by the controlword and statusword, plus operation modes from profile position to cyclic synchronous torque. Using these profiles consistently, with EDS-based configuration, PDO mapping for cyclic data, and carefully configured fault reactions, lets integrators swap devices and reuse control software across vendors.

**Related Topics**

- CANopen architecture and Object Dictionary
- CANopen communication objects (PDO, SDO, NMT, SYNC, EMCY, Heartbeat)
- CANopen PDO mapping and dynamic COB-ID assignment
- EDS, DCF, and XDD device description files (CiA 306, CiA 311)
- CiA 402 homing methods and interpolation
- CiA 402 factor group and SI-unit scaling
- CANopen Safety (EN 50325-5) and Safe Torque Off
- Other profiles: CiA 404, CiA 406, CiA 417
- CANopen network boot-up and configuration manager (CiA 302)
- Open-source stacks: CANopenNode, Lely CANopen, CANfestival
- EtherCAT CoE and CiA 402 over other networks