## CANopen Device Profiles: CiA 401 and CiA 402


### Overview

CANopen (CiA 301) defines the communication mechanisms: the **Object Dictionary (OD)**, **PDOs** (Process Data Objects for real-time data), **SDOs** (Service Data Objects for configuration access), **NMT** (Network Management) and error control. It does not define what an index such as `0x6000` means for a given device class. A **device profile** fills that gap. It standardizes the application-level OD entries, their data types, units, behavior and default PDO mapping for a class of devices, so that a master can control devices from different vendors through the same objects.

This item covers two of the most widely used profiles:

| Profile | Device class | OD area | Typical devices |
| --- | --- | --- | --- |
| **CiA 401** | Generic I/O modules | `0x6000`–`0x9FFF` | Remote digital/analog I/O blocks, valve terminals, sensor interfaces |
| **CiA 402** | Drives and motion control (also IEC 61800-7-201/301) | `0x6000`–`0x9FFF` | Servo drives, frequency converters, stepper drives |

Other CiA device profiles include CiA 404 (measuring devices and closed-loop controllers), CiA 406 (encoders), CiA 408 (hydraulic drives), CiA 410 (inclinometers) and CiA 417 (lift control). All use the same profile-specific OD area and the same structure.

**Key Points**

- A device profile is an **OD contract**. It fixes object indices, sub-indices, data types, access rights, behavior and default PDO mapping.
- The device announces its profile in object `0x1000` (Device Type). The lower 16 bits carry the profile number (401 = `0x0191`, 402 = `0x0192`). The upper 16 bits carry profile-specific additional information.
- Profiles are optional layers. A device can conform to a profile partially, and many vendors add manufacturer-specific objects in `0x2000`–`0x5FFF`. Exact object support, defaults and units vary by device and by profile revision, so always check the device manual and EDS file.
- CiA 402 is also used on other fieldbuses. EtherCAT (CoE), CANopen over Ethernet and POWERLINK reuse the same objects.

### Background Refresher

- **Object Dictionary**: a table of device parameters and process data addressed by a 16-bit index and an 8-bit sub-index. Index ranges: `0x1000`–`0x1FFF` communication profile, `0x2000`–`0x5FFF` manufacturer-specific, `0x6000`–`0x9FFF` standardized device profile.
- **EDS / DCF**: an Electronic Data Sheet (CiA 306) describes the OD of a device type. A Device Configuration File is the configured instance.
- **PDO**: a CAN frame of up to 8 bytes carrying mapped OD objects without protocol overhead. TPDOs are transmitted by the device, RPDOs are received. Mapping is stored in `0x1600`+ (RPDO) and `0x1A00`+ (TPDO). Communication parameters are in `0x1400`+ and `0x1800`+.
- **SDO**: a confirmed request/response service for reading or writing any OD entry. Request COB-ID is `0x600 + Node-ID`, response is `0x580 + Node-ID`.
- **NMT states**: Pre-operational (SDO active, PDO inactive), Operational (PDO active), Stopped. The NMT master changes state with command frames on COB-ID `0x000`.
- **SYNC**: a periodic broadcast on COB-ID `0x080` that triggers synchronous PDO exchange.

Predefined PDO COB-IDs:

| PDO | COB-ID |
| --- | --- |
| TPDO1 / TPDO2 / TPDO3 / TPDO4 | `0x180` / `0x280` / `0x380` / `0x480` + Node-ID |
| RPDO1 / RPDO2 / RPDO3 / RPDO4 | `0x200` / `0x300` / `0x400` / `0x500` + Node-ID |

PDO communication parameter sub-indices:

| Sub | Meaning |
| --- | --- |
| 01 | COB-ID (bit 31 = 1 marks the PDO invalid) |
| 02 | Transmission type (`0` sync acyclic, `1`–`240` every n-th SYNC, `254`/`255` asynchronous) |
| 03 | Inhibit time (units of 100 µs) |
| 05 | Event timer (ms) |

A mapping entry is a UNSIGNED32 value: `index (16 bit) | sub-index (8 bit) | length in bits (8 bit)`. For example `0x60400010` maps Controlword.

### Device Type Object 0x1000

Reading `0x1000:00` (UNSIGNED32) identifies the profile.

| Device | Value | Meaning |
| --- | --- | --- |
| Servo drive (402) | `0x00020192` | Profile 402, additional info bit 17 |
| Frequency converter (402) | `0x00010192` | Additional info bit 16 |
| Stepper drive (402) | `0x00040192` | Additional info bit 18 |
| I/O module (401) | `0x000F0191` (example) | Profile 401, upper bits flag DI/DO/AI/AO support |

For CiA 401 the upper word flags which I/O types are present, typically bit 0 for digital input, bit 1 for digital output, bit 2 for analog input and bit 3 for analog output [Unverified, bit assignment may differ between profile revisions].

**Example**: read the device type of Node 1 (expedited upload, command byte `0x40`):

```bash
cansend can0 601#40.00.10.00.00.00.00.00
```

**Output** (4-byte upload response, command byte `0x43`, data little-endian):

```text
can0  581   [8]  43 00 10 00 92 01 02 00     <- 0x00020192: CiA 402 servo drive
```

---

### CiA 401: Generic I/O Modules

#### Scope and Structure

CiA 401 standardizes digital and analog inputs and outputs. Each channel group is an **array object**. Sub-index 0 holds the number of entries (read-only), and sub-indices 1..n hold the values.

Multi-device modules host up to eight logical devices in one node. Logical device $x$ ($x = 0..7$) uses OD indices offset by $x \cdot 0x800$, so device 0 uses `0x6000`–`0x67FF`, device 1 uses `0x6800`–`0x6FFF`, and so on. The device type object of the module is then described by `0x67FF`-style device-type entries per logical device [Unverified, details depend on profile revision].

#### Digital Input Objects

| Index | Name | Type | Access | Description |
| --- | --- | --- | --- | --- |
| `0x6000` | Read Digital Input 8-bit | ARRAY of UNSIGNED8 | RO | Sub 1..n: input blocks of 8 channels each, mappable to TPDO |
| `0x6002` | Polarity Input 8-bit | ARRAY of UNSIGNED8 | RW | Bit = 1 inverts the corresponding input |
| `0x6003` | Filter Constant Input 8-bit | ARRAY of UNSIGNED8 | RW | Per-bit enable of input filtering (filter time is manufacturer-specific) |
| `0x6005` | Global Interrupt Enable Digital | BOOLEAN | RW | Master enable for event-driven input transmission |
| `0x6006` | Interrupt Mask Any Change 8-bit | ARRAY of UNSIGNED8 | RW | Bit = 1: any edge on this channel triggers the TPDO |
| `0x6007` | Interrupt Mask Low-to-High 8-bit | ARRAY of UNSIGNED8 | RW | Bit = 1: rising edge triggers the TPDO |
| `0x6008` | Interrupt Mask High-to-Low 8-bit | ARRAY of UNSIGNED8 | RW | Bit = 1: falling edge triggers the TPDO |

The same objects exist for 16-bit (`0x6100`, `0x6102`, `0x6103`, `0x6106`–`0x6108`) and 32-bit (`0x6120`, `0x6122`, `0x6123`, `0x6126`–`0x6128`) channel groupings.

#### Digital Output Objects

| Index | Name | Type | Access | Description |
| --- | --- | --- | --- | --- |
| `0x6200` | Write Output 8-bit | ARRAY of UNSIGNED8 | RW | Sub 1..n: output blocks, mappable to RPDO |
| `0x6202` | Change Polarity Output 8-bit | ARRAY of UNSIGNED8 | RW | Bit = 1 inverts the physical output |
| `0x6206` | Error Mode Output 8-bit | ARRAY of UNSIGNED8 | RW | Bit = 1: apply error value on error, bit = 0: hold last value |
| `0x6207` | Error Value Output 8-bit | ARRAY of UNSIGNED8 | RW | State forced onto the output in an error condition |
| `0x6208` | Filter Mask Output 8-bit | ARRAY of UNSIGNED8 | RW | Bit = 1: the output may be changed by writes; bit = 0: output is locked |

The same objects exist for 16-bit (`0x6300`, `0x6302`, `0x6306`–`0x6308`) and 32-bit (`0x6320`, `0x6322`, `0x6326`–`0x6328`) groupings.

#### Analog I/O Objects

| Index | Name | Description |
| --- | --- | --- |
| `0x6400` / `0x6401` / `0x6402` / `0x6403` | Read Analog Input 8-bit / 16-bit / 32-bit / Float | Process values from the A/D converters [Unverified, optional types depend on revision] |
| `0x6410` / `0x6411` / `0x6412` / `0x6413` | Write Analog Output 8-bit / 16-bit / 32-bit / Float | Set-points for the D/A converters [Unverified, optional types depend on revision] |
| `0x6421` | Analog Input Interrupt Trigger Selection | Bit 0 upper limit exceeded, bit 1 below lower limit, bit 2 changed by more than delta, bit 3 changed by more than negative delta, bit 4 changed by more than positive delta |
| `0x6423` | Analog Input Global Interrupt Enable | Master enable for event-driven analog transmission |
| `0x6424` / `0x6425` | Analog Input Interrupt Upper / Lower Limit Integer | Thresholds for the limit triggers |
| `0x6426` / `0x6427` / `0x6428` | Analog Input Interrupt Delta / Negative Delta / Positive Delta Unsigned | Change thresholds |

Scaling, offset and error-mode objects for analog channels exist in the `0x64xx` area, but their exact indices differ between profile revisions. Verify them in the device EDS [Unverified].

The meaning of a raw analog value is device-specific. A typical 0–10 V input mapped to a signed 16-bit range gives:

$$V = \frac{raw}{32767} \cdot 10\ \mathrm{V}$$

Check the manual, since some modules use 12-bit left-justified values, different ranges, or offset scaling.

#### Event-Driven Transmission

CiA 401 devices typically transmit input TPDOs **on change** rather than cyclically. A digital input TPDO fires when:

1. `0x6005` (Global Interrupt Enable) is TRUE, and
2. an edge occurs on a channel whose bit is set in the matching interrupt mask (`0x6006`, `0x6007` or `0x6008`).

Because a bouncing input can flood the bus, combine this with the PDO **inhibit time** (`0x1800:03`, units of 100 µs) and optionally the **event timer** (`0x1800:05`, ms) as a periodic backup transmission. Defaults for the interrupt masks and the global enable vary by device.

#### Error Handling for Outputs

When the node leaves Operational (for example after a heartbeat or NMT stop), or on a communication error, the device processes `0x6206` and `0x6207` per channel. A bit set in `0x6206` forces the output to the matching bit of `0x6207`. A cleared bit holds the last value. This is the standard way to define a **safe output state** on communication loss. It is not a functional-safety mechanism in itself.

#### Default PDO Mapping (typical)

| PDO | Mapped objects |
| --- | --- |
| TPDO1 | `0x6000` sub 1–8 (digital input blocks) |
| RPDO1 | `0x6200` sub 1–8 (digital output blocks) |
| TPDO2 / TPDO3 / TPDO4 | `0x6401` sub 1–4 / 5–8 / 9–12 (16-bit analog inputs) |
| RPDO2 / RPDO3 / RPDO4 | `0x6411` sub 1–4 / 5–8 / 9–12 (16-bit analog outputs) |

Only the objects that physically exist are mapped, and the defaults vary by device.

#### CiA 401 Data Flow

```mermaid
flowchart LR
    subgraph Inputs
      PIN[Physical input] --> POL[Polarity 0x6002]
      POL --> FLT[Filter 0x6003]
      FLT --> RD[Read Digital Input 0x6000]
      RD --> INT{Interrupt masks 0x6006 to 0x6008 and global enable 0x6005}
      INT -- change detected --> TPDO[TPDO event transmission]
    end
    subgraph Outputs
      RPDO[RPDO or SDO write] --> WR[Write Digital Output 0x6200]
      WR --> FM[Filter mask 0x6208]
      FM --> OPOL[Polarity 0x6202]
      OPOL --> POUT[Physical output]
      ERR[Error state or communication loss] --> EM{Error mode 0x6206}
      EM -- bit 1 --> EV[Apply error value 0x6207]
      EM -- bit 0 --> HOLD[Hold last value]
    end
```

The exact processing order of polarity, filter and mask stages is defined by the profile and may vary by device implementation.

#### CiA 401 Configuration Examples

All examples use Node 3, SocketCAN `cansend`, and expedited SDO. Index and data are little-endian.

**Example**: read the first 8-bit digital input block (`0x6000:01`):

```bash
cansend can0 603#40.00.60.01.00.00.00.00
```

**Output**:

```text
can0  583   [8]  4F 00 60 01 A5 00 00 00     <- inputs 0, 2, 5, 7 are high (0xA5)
```

**Example**: set outputs 0–3 high on `0x6200:01`:

```bash
cansend can0 603#2F.00.62.01.0F.00.00.00
```

**Example**: invert input channel 0 (`0x6002:01 = 0x01`), enable the global interrupt (`0x6005 = 1`), and trigger on any change for all channels (`0x6006:01 = 0xFF`):

```bash
cansend can0 603#2F.02.60.01.01.00.00.00
cansend can0 603#2F.05.60.00.01.00.00.00
cansend can0 603#2F.06.60.01.FF.00.00.00
```

**Example**: on error, force all outputs of block 1 to zero (`0x6206:01 = 0xFF`, `0x6207:01 = 0x00`):

```bash
cansend can0 603#2F.06.62.01.FF.00.00.00
cansend can0 603#2F.07.62.01.00.00.00.00
```

**Example**: read the first 16-bit analog input (`0x6401:01`):

```bash
cansend can0 603#40.01.64.01.00.00.00.00
```

**Output**:

```text
can0  583   [8]  4B 01 64 01 FF 3F 00 00     <- raw 0x3FFF = 16383
```

With the scaling formula above, $16383/32767 \cdot 10 \approx 5.0\ \mathrm{V}$ [for a device using that range].

#### Python I/O Module Client

```python
#!/usr/bin/env python3
"""CiA 401 I/O module access with python-canopen (raw SDO, no EDS required)."""
import struct
import canopen

NODE_ID = 3

network = canopen.Network()
# Older python-can versions use bustype="socketcan" instead of interface="socketcan"
network.connect(interface="socketcan", channel="can0")
node = network.add_node(NODE_ID)      # empty OD: use sdo.upload/download directly

# Read all 8-bit digital input blocks
n_in = node.sdo.upload(0x6000, 0)[0]
blocks = [node.sdo.upload(0x6000, i)[0] for i in range(1, n_in + 1)]
print("Inputs:", [f"{b:08b}" for b in blocks])

# Configure events: global enable, any change on all channels
node.sdo.download(0x6005, 0, bytes([1]))
node.sdo.download(0x6006, 1, bytes([0xFF]))

# Safe state on error: outputs of block 1 go to 0
node.sdo.download(0x6206, 1, bytes([0xFF]))
node.sdo.download(0x6207, 1, bytes([0x00]))

# Write outputs
node.sdo.download(0x6200, 1, bytes([0x0F]))

# Listen to the default TPDO1 (0x180 + Node-ID) for change events
def on_tpdo1(can_id, data, timestamp):
    print(f"{timestamp:.3f} TPDO1 inputs: {data.hex(' ')}")

network.subscribe(0x180 + NODE_ID, on_tpdo1)
node.nmt.state = "OPERATIONAL"

try:
    import time
    time.sleep(10)
finally:
    network.disconnect()
```

---

### CiA 402: Drives and Motion Control

#### Scope

CiA 402 describes the behavior of servo drives, frequency converters and stepper drives. Its content is published as CiA 402 (split into several parts in recent revisions) and as IEC 61800-7-201 (profile specification) and IEC 61800-7-301 (mapping to network technologies). It defines:

- a **power state machine** controlled by the Controlword and reported in the Statusword,
- **modes of operation** (profile position, profile velocity, torque, homing, interpolated position, cyclic synchronous modes),
- **application objects** such as targets, actual values, limits, ramps and scaling,
- a recommended **PDO mapping**.

Support for individual modes and objects varies by device. The object `0x6502` (Supported Drive Modes) lists what is implemented.

#### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="sans-serif" font-size="13">
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">CiA 402 Drive Functional Architecture (svg_diagram)</text>
<rect x="20" y="50" width="140" height="70" rx="6" fill="#4dabf7" fill-opacity="0.15" stroke="currentColor" />
<text x="90" y="80" text-anchor="middle" font-weight="bold" fill="currentColor">CANopen Master</text>
<text x="90" y="100" text-anchor="middle" fill="currentColor">NMT, SDO, PDO, SYNC</text>
<rect x="200" y="50" width="150" height="70" rx="6" fill="#4dabf7" fill-opacity="0.15" stroke="currentColor" />
<text x="275" y="80" text-anchor="middle" font-weight="bold" fill="currentColor">Object Dictionary</text>
<text x="275" y="100" text-anchor="middle" fill="currentColor">0x6040 0x6041 0x6060</text>
<rect x="390" y="50" width="150" height="70" rx="6" fill="#51cf66" fill-opacity="0.15" stroke="currentColor" />
<text x="465" y="80" text-anchor="middle" font-weight="bold" fill="currentColor">Power State Machine</text>
<text x="465" y="100" text-anchor="middle" fill="currentColor">Controlword / Statusword</text>
<rect x="580" y="50" width="200" height="70" rx="6" fill="#ffa94d" fill-opacity="0.18" stroke="currentColor" />
<text x="680" y="76" text-anchor="middle" font-weight="bold" fill="currentColor">Modes of Operation</text>
<text x="680" y="94" text-anchor="middle" fill="currentColor">pp pv tq hm ip</text>
<text x="680" y="110" text-anchor="middle" fill="currentColor">csp csv cst cstca</text>
<rect x="580" y="200" width="200" height="70" rx="6" fill="#ffa94d" fill-opacity="0.18" stroke="currentColor" />
<text x="680" y="228" text-anchor="middle" font-weight="bold" fill="currentColor">Control Loops</text>
<text x="680" y="248" text-anchor="middle" fill="currentColor">position, velocity, torque</text>
<rect x="390" y="200" width="150" height="70" rx="6" fill="#51cf66" fill-opacity="0.15" stroke="currentColor" />
<text x="465" y="228" text-anchor="middle" font-weight="bold" fill="currentColor">Power Stage</text>
<text x="465" y="248" text-anchor="middle" fill="currentColor">inverter, brake</text>
<rect x="200" y="200" width="150" height="70" rx="6" fill="#4dabf7" fill-opacity="0.15" stroke="currentColor" />
<text x="275" y="228" text-anchor="middle" font-weight="bold" fill="currentColor">Motor + Encoder</text>
<text x="275" y="248" text-anchor="middle" fill="currentColor">feedback</text>
<line x1="160" y1="85" x2="198" y2="85" stroke="currentColor" stroke-width="2" marker-end="url(#c402Arr)" />
<line x1="350" y1="85" x2="388" y2="85" stroke="currentColor" stroke-width="2" marker-end="url(#c402Arr)" />
<line x1="540" y1="85" x2="578" y2="85" stroke="currentColor" stroke-width="2" marker-end="url(#c402Arr)" />
<line x1="680" y1="120" x2="680" y2="198" stroke="currentColor" stroke-width="2" marker-end="url(#c402Arr)" />
<line x1="580" y1="235" x2="542" y2="235" stroke="currentColor" stroke-width="2" marker-end="url(#c402Arr)" />
<line x1="390" y1="235" x2="352" y2="235" stroke="currentColor" stroke-width="2" marker-end="url(#c402Arr)" />
<line x1="465" y1="120" x2="465" y2="198" stroke="currentColor" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#c402Arr)" />
<text x="475" y="165" fill="currentColor">enable / disable power</text>
<line x1="240" y1="200" x2="240" y2="122" stroke="#d9480f" stroke-width="2" marker-end="url(#c402ArrO)" />
<text x="20" y="160" fill="#d9480f">actual values</text>
<text x="20" y="176" fill="#d9480f">0x6064 0x606C 0x6077</text>
<text x="400" y="304" text-anchor="middle" fill="currentColor">Targets in, actual values out via PDO or SDO; the state machine gates the power stage</text>
</svg>

#### Object Dictionary Reference

**State machine and control**

| Index | Name | Type | Access | Description |
| --- | --- | --- | --- | --- |
| `0x603F` | Error Code | UNSIGNED16 | RO | Last error code |
| `0x6040` | Controlword | UNSIGNED16 | RW | Commands to the state machine and active mode |
| `0x6041` | Statusword | UNSIGNED16 | RO | State and mode feedback |
| `0x605A` | Quick Stop Option Code | INTEGER16 | RW | Reaction on quick stop |
| `0x605B` | Shutdown Option Code | INTEGER16 | RW | Reaction on shutdown from Operation enabled |
| `0x605C` | Disable Operation Option Code | INTEGER16 | RW | Reaction on disable operation |
| `0x605D` | Halt Option Code | INTEGER16 | RW | Reaction on halt bit |
| `0x605E` | Fault Reaction Option Code | INTEGER16 | RW | Reaction on fault |
| `0x6060` | Modes of Operation | INTEGER8 | RW | Requested mode |
| `0x6061` | Modes of Operation Display | INTEGER8 | RO | Active mode |
| `0x6502` | Supported Drive Modes | UNSIGNED32 | RO | Bit field of supported modes |

**Position, velocity and torque**

| Index | Name | Index | Name |
| --- | --- | --- | --- |
| `0x607A` | Target Position (INTEGER32) | `0x6064` | Position Actual Value |
| `0x6062` | Position Demand Value | `0x60F4` | Following Error Actual Value |
| `0x6065` / `0x6066` | Following Error Window / Time Out | `0x6067` / `0x6068` | Position Window / Time |
| `0x607D` | Software Position Limit | `0x607B` | Position Range Limit |
| `0x60FF` | Target Velocity (INTEGER32) | `0x606C` | Velocity Actual Value |
| `0x606B` | Velocity Demand Value | `0x606D` / `0x606E` | Velocity Window / Time |
| `0x606F` / `0x6070` | Velocity Threshold / Time | `0x607F` | Max Profile Velocity |
| `0x6071` | Target Torque (INTEGER16) | `0x6077` | Torque Actual Value |
| `0x6074` | Torque Demand | `0x6072` | Max Torque |
| `0x6075` / `0x6076` | Motor Rated Current / Torque | `0x6073` | Max Current |
| `0x6078` | Current Actual Value | `0x6079` | DC Link Circuit Voltage |
| `0x60E0` / `0x60E1` | Positive / Negative Torque Limit | `0x607E` | Polarity |

**Profile generator, homing and interpolation**

| Index | Name |
| --- | --- |
| `0x6081` / `0x6082` | Profile Velocity / End Velocity |
| `0x6083` / `0x6084` | Profile Acceleration / Deceleration |
| `0x6085` | Quick Stop Deceleration |
| `0x6086` | Motion Profile Type |
| `0x6087` / `0x6088` | Torque Slope / Torque Profile Type |
| `0x6098` | Homing Method (INTEGER8) |
| `0x6099` | Homing Speeds (sub 1 switch search, sub 2 zero search) |
| `0x609A` | Homing Acceleration |
| `0x607C` | Home Offset |
| `0x60C1` / `0x60C2` / `0x60C4` | Interpolation Data Record / Time Period / Data Configuration |
| `0x60B0` / `0x60B1` / `0x60B2` | Position / Velocity / Torque Offset |
| `0x60FD` | Digital Inputs (bit 0 negative limit switch, bit 1 positive limit switch, bit 2 home switch, bit 3 interlock) |
| `0x60FE` | Digital Outputs |

Scaling objects (`0x608F` Position Encoder Resolution, `0x6090` Velocity Encoder Resolution, `0x6091` Gear Ratio, `0x6092` Feed Constant, and the older factor-group objects `0x6093` Position Factor, `0x6094` Velocity Encoder Factor, `0x6097` Acceleration Factor) convert user units to internal increments. Which of these exist depends on the profile revision and the device.

#### Power State Machine

The drive's power section is controlled by a finite-state automaton with eight states.

| State | Description |
| --- | --- |
| Not ready to switch on | Initialization in progress. Entered after power-on or reset |
| Switch on disabled | Initialization complete. Power section cannot be switched on |
| Ready to switch on | Waiting for the switch-on command. Power section off |
| Switched on | Power section energized but the drive function is disabled |
| Operation enabled | Drive function active, motor follows the set-points |
| Quick stop active | Drive stopped by the quick stop reaction |
| Fault reaction active | Reaction to a detected fault is in progress |
| Fault | Reaction complete. The fault must be reset |

Transitions:

| T | From | To | Event |
| --- | --- | --- | --- |
| 0 | Start | Not ready to switch on | Power on or reset (automatic) |
| 1 | Not ready to switch on | Switch on disabled | Initialization done (automatic) |
| 2 | Switch on disabled | Ready to switch on | **Shutdown** |
| 3 | Ready to switch on | Switched on | **Switch on** |
| 4 | Switched on | Operation enabled | **Enable operation** |
| 5 | Operation enabled | Switched on | **Disable operation** |
| 6 | Switched on | Ready to switch on | **Shutdown** |
| 7 | Ready to switch on | Switch on disabled | **Disable voltage** or **Quick stop** |
| 8 | Operation enabled | Ready to switch on | **Shutdown** |
| 9 | Operation enabled | Switch on disabled | **Disable voltage** |
| 10 | Switched on | Switch on disabled | **Disable voltage** or **Quick stop** |
| 11 | Operation enabled | Quick stop active | **Quick stop** |
| 12 | Quick stop active | Switch on disabled | Quick stop finished or **Disable voltage** |
| 13 | Any state | Fault reaction active | Fault detected (automatic) |
| 14 | Fault reaction active | Fault | Reaction finished (automatic) |
| 15 | Fault | Switch on disabled | **Fault reset** (rising edge of bit 7) |
| 16 | Quick stop active | Operation enabled | **Enable operation** (only if `0x605A` is 5, 6, 7 or 8) |

```mermaid
stateDiagram-v2
    state "Not ready to switch on" as NRTSO
    state "Switch on disabled" as SOD
    state "Ready to switch on" as RTSO
    state "Switched on" as SO
    state "Operation enabled" as OE
    state "Quick stop active" as QSA
    state "Fault reaction active" as FRA
    state "Fault" as F
    [*] --> NRTSO : T0 power on or reset
    NRTSO --> SOD : T1 automatic
    SOD --> RTSO : T2 Shutdown
    RTSO --> SO : T3 Switch on
    SO --> OE : T4 Enable operation
    OE --> SO : T5 Disable operation
    SO --> RTSO : T6 Shutdown
    RTSO --> SOD : T7 Disable voltage or Quick stop
    OE --> RTSO : T8 Shutdown
    OE --> SOD : T9 Disable voltage
    SO --> SOD : T10 Disable voltage or Quick stop
    OE --> QSA : T11 Quick stop
    QSA --> SOD : T12 Quick stop done or Disable voltage
    QSA --> OE : T16 Enable operation, option code 5 to 8
    FRA --> F : T14 automatic
    F --> SOD : T15 Fault reset
    note right of FRA : T13 any state to Fault reaction active when a fault is detected
```

#### Controlword (0x6040)

| Bit | Name | Description |
| --- | --- | --- |
| 0 | Switch on |  |
| 1 | Enable voltage |  |
| 2 | Quick stop | Active low: 0 requests quick stop |
| 3 | Enable operation |  |
| 4, 5, 6 | Operation-mode specific | See mode descriptions |
| 7 | Fault reset | Rising edge resets the fault |
| 8 | Halt | Stops motion using the halt option code (`0x605D`) |
| 9 | Operation-mode specific |  |
| 10 | Reserved |  |
| 11–15 | Manufacturer specific |  |

Command encoding (bits 7, 3, 2, 1, 0, with x = don't care):

| Command | Bit pattern | Typical value | Transitions |
| --- | --- | --- | --- |
| Shutdown | `0xxx x110` | `0x06` | 2, 6, 8 |
| Switch on | `0xxx x111` | `0x07` | 3 |
| Switch on + Enable operation | `0xxx 1111` | `0x0F` | 3, 4 |
| Disable voltage | `0xxx xx0x` | `0x00` | 7, 9, 10, 12 |
| Quick stop | `0xxx x01x` | `0x02` | 7, 10, 11 |
| Disable operation | `0xxx 0111` | `0x07` | 5 |
| Enable operation | `0xxx 1111` | `0x0F` | 4, 16 |
| Fault reset | `0 -> 1` on bit 7 | `0x80` | 15 |

The typical power-up sequence is `0x06`, then `0x07`, then `0x0F`. A fault reset writes `0x00` followed by `0x80`, so a genuine rising edge occurs.

#### Statusword (0x6041)

| Bit | Name | Description |
| --- | --- | --- |
| 0 | Ready to switch on |  |
| 1 | Switched on |  |
| 2 | Operation enabled |  |
| 3 | Fault |  |
| 4 | Voltage enabled | Power section is energized |
| 5 | Quick stop | Active low: 0 means quick stop is active |
| 6 | Switch on disabled |  |
| 7 | Warning | Does not change the state |
| 8 | Manufacturer specific |  |
| 9 | Remote | 1 means the controlword is being processed |
| 10 | Target reached | Mode specific, set when the target is reached or on halt |
| 11 | Internal limit active | A limit (such as torque or position) is active |
| 12, 13 | Operation-mode specific | See mode descriptions |
| 14, 15 | Manufacturer specific |  |

State decoding uses a mask and a value:

| State | Mask | Value |
| --- | --- | --- |
| Not ready to switch on | `0x004F` | `0x0000` |
| Switch on disabled | `0x004F` | `0x0040` |
| Ready to switch on | `0x006F` | `0x0021` |
| Switched on | `0x006F` | `0x0023` |
| Operation enabled | `0x006F` | `0x0027` |
| Quick stop active | `0x006F` | `0x0007` |
| Fault reaction active | `0x004F` | `0x000F` |
| Fault | `0x004F` | `0x0008` |

A drive in Operation enabled with the Remote bit set reports `0x0237`. When the target is also reached, it reports `0x0637`.

#### Option Codes

| Object | Value | Behavior |
| --- | --- | --- |
| `0x605A` Quick Stop | 0 | Disable drive function (motor coasts) |
|  | 1 | Slow down on slow-down ramp, then disable |
|  | 2 | Slow down on quick-stop ramp (`0x6085`), then disable |
|  | 3 | Slow down on current limit, then disable |
|  | 4 | Slow down on voltage limit, then disable |
|  | 5–8 | As 1–4 but stay in Quick stop active |
| `0x605B` Shutdown / `0x605C` Disable Operation | 0 | Disable drive function |
|  | 1 | Slow down on slow-down ramp, then disable |
| `0x605D` Halt | 1 / 2 / 3 / 4 | Slow-down ramp / quick-stop ramp / current limit / voltage limit |
| `0x605E` Fault Reaction | 0 | Disable drive function |
|  | 1 / 2 / 3 / 4 | Slow-down ramp / quick-stop ramp / current limit / voltage limit |

Which values are accepted depends on the device [Unverified for individual products].

#### Modes of Operation

Write the mode to `0x6060` and verify it in `0x6061`.

| Value | Mode | Abbreviation | Principle |
| --- | --- | --- | --- |
| 0 | No mode |  |  |
| 1 | Profile Position | pp | Drive generates the trajectory to a target position |
| 2 | Velocity | vl | Legacy velocity mode with its own object set (`0x6042`–`0x604C`) |
| 3 | Profile Velocity | pv | Drive ramps to a target velocity |
| 4 | Profile Torque | tq | Drive ramps to a target torque |
| 6 | Homing | hm | Drive finds the reference position |
| 7 | Interpolated Position | ip | Host sends time-stamped points, drive interpolates |
| 8 | Cyclic Synchronous Position | csp | Host generates the trajectory, drive follows each cycle |
| 9 | Cyclic Synchronous Velocity | csv | Host sends velocity set-points each cycle |
| 10 | Cyclic Synchronous Torque | cst | Host sends torque set-points each cycle |
| 11 | Cyclic Synchronous Torque with Commutation Angle | cstca | Torque with external commutation angle |
| negative | Manufacturer specific |  |  |

`0x6502` is a bit field of supported modes: bit 0 pp, bit 1 vl, bit 2 pv, bit 3 tq, bit 5 hm, bit 6 ip, bit 7 csp, bit 8 csv, bit 9 cst, bit 10 cstca. A drive supporting pp, vl, pv, tq, hm, ip, csp, csv and cst reports `0x000003EF`.

**Profile Position (pp)**

| Item | Objects |
| --- | --- |
| Target | `0x607A` Target Position (user units) |
| Dynamics | `0x6081` Profile Velocity, `0x6083` Acceleration, `0x6084` Deceleration, `0x6082` End Velocity, `0x6086` Profile Type |
| Monitoring | `0x6064` Actual Position, `0x60F4` Following Error, `0x6067`/`0x6068` Position Window/Time |

Controlword bits: bit 4 new set-point, bit 5 change set immediately, bit 6 relative (1) or absolute (0), bit 8 halt. Statusword bits: bit 10 target reached, bit 12 set-point acknowledge, bit 13 following error.

Handshake: the host writes the target, sets bit 4. The drive sets bit 12. The host clears bit 4. The drive clears bit 12.

```mermaid
sequenceDiagram
    participant H as Host
    participant D as Drive
    H->>D: 0x607A target position, 0x6081 profile velocity
    H->>D: Controlword 0x001F, bit 4 new set-point = 1
    D-->>H: Statusword bit 12 set-point acknowledge = 1
    H->>D: Controlword 0x000F, bit 4 = 0
    D-->>H: Statusword bit 12 = 0
    Note over D: Profile generator executes the move
    D-->>H: Statusword bit 10 target reached = 1
```

Typical control values: `0x001F` absolute, `0x005F` relative, `0x003F` absolute and change immediately.

Target reached is set when $|x_{target} - x_{actual}| < W_{pos}$ (`0x6067`) for at least $t_{win}$ (`0x6068`). A following error is flagged when $|x_{demand} - x_{actual}| > E_{max}$ (`0x6065`) for longer than the timeout in `0x6066`.

**Profile Velocity (pv)**: target `0x60FF`, actual `0x606C`, ramps `0x6083`/`0x6084`. Statusword bit 10 means target reached (velocity inside window `0x606D` for `0x606E`), bit 12 means speed is zero.

**Profile Torque (tq)**: target `0x6071`, actual `0x6077`, slope `0x6087`. The unit is one thousandth of the rated torque `0x6076`. A target of 500 means 50.0 % of rated torque.

**Homing (hm)**: select a method in `0x6098`, set speeds in `0x6099` and acceleration in `0x609A`, and an offset in `0x607C`. Start with controlword bit 4 = 1. Statusword bit 12 reports homing attained, bit 13 reports homing error, bit 10 reports target reached. Selected methods:

| Method | Description |
| --- | --- |
| 1 / 2 | Negative / positive limit switch and index pulse |
| 3 – 6 | Positive / negative home switch and index pulse |
| 7 – 14 | Home switch combined with limit switches and index pulse |
| 17 / 18 | Negative / positive limit switch only |
| 19 – 30 | Home switch variants without index pulse |
| 33 / 34 | Index pulse only, negative / positive direction |
| 35 | Current position becomes the home position (older revisions use 37) |

**Interpolated Position (ip)**: the host sends position points to `0x60C1` at a fixed period. The period is defined in `0x60C2` as

$$T_{ip} = \mathrm{sub1} \cdot 10^{\mathrm{sub2}}\ \mathrm{s}$$

For example sub1 = 10 and sub2 = -3 (`0xFD`) gives $10 \cdot 10^{-3} = 10\ \mathrm{ms}$. Bit 4 enables the mode, statusword bit 12 reports that it is active.

**Cyclic Synchronous Modes (csp, csv, cst)**: the host runs the trajectory planner and the control cycle, sending a fresh set-point each cycle (target `0x607A`, `0x60FF` or `0x6071`, with optional offsets `0x60B0`, `0x60B1`, `0x60B2`). The drive applies the latest set-point at each SYNC. Statusword bit 12 reports whether the drive follows the command value, and bit 13 (in csp) reports a following error. Bits 4–6 of the controlword are reserved. The cycle time is typically derived from the SYNC period [Inference, some drives use `0x60C2`].

#### Trajectory Math for the Profile Generator

For a move of distance $s$ with maximum velocity $v$, acceleration $a$ and deceleration $d$:

$$s_a = \frac{v^2}{2a}, \qquad s_d = \frac{v^2}{2d}$$

If $s \ge s_a + s_d$, the profile is trapezoidal:

$$t_{total} = \frac{v}{a} + \frac{s - s_a - s_d}{v} + \frac{v}{d}$$

Otherwise it is triangular, with peak velocity:

$$v_{peak} = \sqrt{\frac{2\,s\,a\,d}{a + d}}, \qquad t_{total} = \frac{v_{peak}}{a} + \frac{v_{peak}}{d}$$

**Example**: $s = 100000$ units, $v = 20000$ units/s, $a = d = 50000$ units/s². Then $s_a = s_d = 4000$ units, the cruise distance is 92000 units and

$$t_{total} = 0.4 + 4.6 + 0.4 = 5.4\ \mathrm{s}$$

This assumes a linear ramp profile (`0x6086 = 0`).

#### User-Unit Scaling Example

Take a ball screw with 10 mm lead per revolution, a 20-bit encoder (1 048 576 increments per revolution) and a 1 µm user unit. The conversion factor is

$$k = \frac{1048576\ \mathrm{inc/rev}}{10000\ \mathrm{\mu m/rev}} = \frac{65536}{625} = 104.8576\ \mathrm{inc/\mu m}$$

A move of 25.000 mm (25000 µm) equals $25000 \cdot 104.8576 = 2\,621\,440$ increments. Whether the factor is entered through the factor group or through encoder resolution, gear ratio and feed constant depends on the device.

#### PDO Mapping

Typical default mapping defined by CiA 402 (many drives require explicit mapping, so verify per device):

| PDO | Mapped objects |
| --- | --- |
| RPDO1 | `0x6040` Controlword |
| RPDO2 | `0x6040` Controlword + `0x607A` Target Position |
| RPDO3 | `0x6040` Controlword + `0x60FF` Target Velocity |
| RPDO4 | `0x6040` Controlword + `0x6071` Target Torque |
| TPDO1 | `0x6041` Statusword |
| TPDO2 | `0x6041` Statusword + `0x6064` Position Actual Value |
| TPDO3 | `0x6041` Statusword + `0x606C` Velocity Actual Value |
| TPDO4 | `0x6041` Statusword + `0x6077` Torque Actual Value |

**Example**: custom mapping of RPDO1 on Node 1 for csp. Controlword (16 bit) + Target Position (32 bit) + Modes of Operation (8 bit) = 7 bytes, synchronous (transmission type 1).

```bash
# 1. Invalidate RPDO1 (bit 31 of the COB-ID)
cansend can0 601#23.00.14.01.01.02.00.80
# 2. Clear the mapping
cansend can0 601#2F.00.16.00.00.00.00.00
# 3. Write the mapping entries
cansend can0 601#23.00.16.01.10.00.40.60     # 0x60400010 Controlword
cansend can0 601#23.00.16.02.20.00.7A.60     # 0x607A0020 Target Position
cansend can0 601#23.00.16.03.08.00.60.60     # 0x60600008 Modes of Operation
# 4. Activate three mapped objects
cansend can0 601#2F.00.16.00.03.00.00.00
# 5. Transmission type: synchronous, every SYNC
cansend can0 601#2F.00.14.02.01.00.00.00
# 6. Re-validate RPDO1
cansend can0 601#23.00.14.01.01.02.00.00
```

The matching TPDO1 uses `0x1800:01 = 0x80000181` to invalidate, `0x1A00:01 = 0x60410010` (Statusword), `0x1A00:02 = 0x60640020` (Position Actual Value), `0x1A00:03 = 0x60610008` (Modes of Operation Display), `0x1A00:00 = 3`, `0x1800:02 = 1` and `0x1800:01 = 0x00000181`. Many drives allow remapping only in Pre-operational. To persist the configuration, write the ASCII string `save` (`0x65766173`) to `0x1010:01`:

```bash
cansend can0 601#23.10.10.01.73.61.76.65
```

#### Bus Load Estimate for Synchronous Drives

With one RPDO and one TPDO per axis plus SYNC, per cycle:

$$U = \frac{N_{axes}\,(L_{RPDO} + L_{TPDO}) + L_{SYNC}}{T_{cycle}\cdot f_{bit}}$$

A 7-byte PDO frame is $47 + 8 \cdot 7 = 103$ bits nominal (125 bits worst case with stuffing), and SYNC is 47 bits nominal (55 worst case).

**Example**: 8 axes, 4 ms cycle, 1 Mbit/s:

$$U_{nom} = \frac{8 \cdot 206 + 47}{4000} = 42.4\ \%, \qquad U_{worst} = \frac{8 \cdot 250 + 55}{4000} = 51.4\ \%$$

At a 1 ms cycle the same load needs 1695 bits per 1000 available bits, which is impossible. A 1 Mbit/s bus then supports only about 3 to 4 axes at a sensible load. Classical CAN therefore usually limits tightly synchronized multi-axis systems to a few axes per bus, or to longer cycle times.

#### Bring-Up Sequence over SDO

Node 1, Operation mode csp (value 8):

```bash
# Read supported modes (0x6502)
cansend can0 601#40.02.65.00.00.00.00.00

# Select mode: 0x6060 = 8 (INTEGER8, command byte 0x2F)
cansend can0 601#2F.60.60.00.08.00.00.00

# Walk the state machine: Shutdown, Switch on, Enable operation
cansend can0 601#2B.40.60.00.06.00.00.00
cansend can0 601#2B.40.60.00.07.00.00.00
cansend can0 601#2B.40.60.00.0F.00.00.00

# Read the Statusword
cansend can0 601#40.41.60.00.00.00.00.00
```

**Output** (typical):

```text
can0  581   [8]  43 02 65 00 EF 03 00 00     <- 0x000003EF supported modes
can0  581   [8]  60 60 60 00 00 00 00 00     <- mode write confirmed
can0  581   [8]  4B 41 60 00 37 02 00 00     <- 0x0237: Operation enabled, remote
```

**Example**: command a profile position move to 2 621 440 units (`0x00280000`) on Node 1:

```bash
cansend can0 601#2F.60.60.00.01.00.00.00     # mode = pp
cansend can0 601#23.7A.60.00.00.00.28.00     # target position
cansend can0 601#2B.40.60.00.1F.00.00.00     # new set-point, absolute
cansend can0 601#2B.40.60.00.0F.00.00.00     # clear bit 4 after acknowledge
```

**Example**: homing with method 17 on Node 1:

```bash
cansend can0 601#2F.60.60.00.06.00.00.00     # mode = hm
cansend can0 601#2F.98.60.00.11.00.00.00     # 0x6098 = 17
cansend can0 601#2B.40.60.00.1F.00.00.00     # start homing (bit 4)
```

Poll the Statusword until bit 12 (homing attained) is set while bit 13 stays clear.

#### Python Drive Client (SDO)

```python
#!/usr/bin/env python3
"""CiA 402 bring-up and profile position move using python-canopen SDO access."""
import struct
import time
import canopen

NODE_ID = 1


def rd(node, index, sub, fmt):
    return struct.unpack(fmt, node.sdo.upload(index, sub))[0]


def wr(node, index, sub, fmt, value):
    node.sdo.download(index, sub, struct.pack(fmt, value))


def decode_state(sw):
    if (sw & 0x4F) == 0x00: return "NOT_READY_TO_SWITCH_ON"
    if (sw & 0x4F) == 0x40: return "SWITCH_ON_DISABLED"
    if (sw & 0x6F) == 0x21: return "READY_TO_SWITCH_ON"
    if (sw & 0x6F) == 0x23: return "SWITCHED_ON"
    if (sw & 0x6F) == 0x27: return "OPERATION_ENABLED"
    if (sw & 0x6F) == 0x07: return "QUICK_STOP_ACTIVE"
    if (sw & 0x4F) == 0x0F: return "FAULT_REACTION_ACTIVE"
    if (sw & 0x4F) == 0x08: return "FAULT"
    return "UNKNOWN"


def bring_up(node, timeout=5.0):
    """Drive the power state machine to Operation enabled."""
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        state = decode_state(rd(node, 0x6041, 0, "<H"))
        if state == "OPERATION_ENABLED":
            return True
        if state == "SWITCH_ON_DISABLED":
            wr(node, 0x6040, 0, "<H", 0x0006)      # Shutdown
        elif state == "READY_TO_SWITCH_ON":
            wr(node, 0x6040, 0, "<H", 0x0007)      # Switch on
        elif state == "SWITCHED_ON":
            wr(node, 0x6040, 0, "<H", 0x000F)      # Enable operation
        elif state == "FAULT":
            wr(node, 0x6040, 0, "<H", 0x0000)
            wr(node, 0x6040, 0, "<H", 0x0080)      # rising edge on bit 7
        elif state == "QUICK_STOP_ACTIVE":
            wr(node, 0x6040, 0, "<H", 0x0000)      # Disable voltage
        time.sleep(0.02)
    return False


def wait_bit(node, bit, value, timeout):
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        sw = rd(node, 0x6041, 0, "<H")
        if sw & (1 << 13):
            raise RuntimeError("Following error reported in statusword")
        if bool(sw & (1 << bit)) == value:
            return
        time.sleep(0.01)
    raise TimeoutError(f"Statusword bit {bit} did not reach {value}")


def move_absolute(node, target, velocity, accel, decel, timeout=30.0):
    wr(node, 0x6060, 0, "<b", 1)                   # profile position mode
    if rd(node, 0x6061, 0, "<b") != 1:
        raise RuntimeError("Drive did not accept profile position mode")
    wr(node, 0x607A, 0, "<i", target)
    wr(node, 0x6081, 0, "<I", velocity)
    wr(node, 0x6083, 0, "<I", accel)
    wr(node, 0x6084, 0, "<I", decel)
    wr(node, 0x6040, 0, "<H", 0x001F)              # new set-point, absolute
    wait_bit(node, 12, True, 2.0)                  # set-point acknowledge
    wr(node, 0x6040, 0, "<H", 0x000F)              # clear new set-point
    wait_bit(node, 10, True, timeout)              # target reached


def main():
    network = canopen.Network()
    # Older python-can versions use bustype="socketcan" instead of interface="socketcan"
    network.connect(interface="socketcan", channel="can0")
    node = network.add_node(NODE_ID)
    try:
        if not bring_up(node):
            raise RuntimeError("Could not reach Operation enabled")
        move_absolute(node, 2_621_440, 20000, 50000, 50000)
        print("Position:", rd(node, 0x6064, 0, "<i"))
        wr(node, 0x6040, 0, "<H", 0x0006)          # Shutdown
    finally:
        network.disconnect()


if __name__ == "__main__":
    main()
```

#### Python Cyclic Synchronous Position Sketch

```python
import math
import struct
import time
import canopen

NODE_ID = 1
PERIOD = 0.004          # 4 ms SYNC period


def run_csp(network, node, amplitude=10000, freq_hz=0.5, duration=10.0):
    rpdo1 = 0x200 + NODE_ID                    # RPDO1 mapped as Controlword, Target Position, Mode
    node.sdo.download(0x6060, 0, struct.pack("<b", 8))   # csp
    # bring_up(node) from the previous example is assumed to have been called here
    start_pos = struct.unpack("<i", node.sdo.upload(0x6064, 0))[0]

    node.nmt.state = "OPERATIONAL"
    network.sync.start(PERIOD)
    t0 = time.monotonic()
    next_t = t0
    try:
        while (now := time.monotonic()) - t0 < duration:
            target = start_pos + int(amplitude * math.sin(2 * math.pi * freq_hz * (now - t0)))
            payload = struct.pack("<HiB", 0x000F, target, 8)   # 7 bytes
            network.send_message(rpdo1, payload)
            next_t += PERIOD
            time.sleep(max(0.0, next_t - time.monotonic()))
    finally:
        network.sync.stop()
```

A non-real-time Python loop has uncontrolled jitter, which makes this a demonstration only. Production csp control normally runs on a real-time master with a hardware-timed SYNC producer [Inference].

#### C Implementation of the Power State Machine (drive side)

```c
#include <stdint.h>
#include <stdbool.h>

typedef enum {
    ST_NOT_READY_TO_SWITCH_ON,
    ST_SWITCH_ON_DISABLED,
    ST_READY_TO_SWITCH_ON,
    ST_SWITCHED_ON,
    ST_OPERATION_ENABLED,
    ST_QUICK_STOP_ACTIVE,
    ST_FAULT_REACTION_ACTIVE,
    ST_FAULT
} cia402_state_t;

typedef struct {
    cia402_state_t state;
    uint16_t       prev_cw;
    int16_t        quick_stop_option;    /* object 0x605A */
} cia402_fsa_t;

typedef struct {
    bool fault_detected;        /* latched by drive monitoring */
    bool quick_stop_done;       /* quick-stop ramp finished */
    bool fault_reaction_done;   /* 0x605E reaction finished */
} cia402_events_t;

static inline bool cmd_shutdown(uint16_t cw)       { return (cw & 0x0087u) == 0x0006u; }
static inline bool cmd_switch_on(uint16_t cw)      { return (cw & 0x0087u) == 0x0007u; }
static inline bool cmd_enable_op(uint16_t cw)      { return (cw & 0x008Fu) == 0x000Fu; }
static inline bool cmd_disable_op(uint16_t cw)     { return (cw & 0x008Fu) == 0x0007u; }
static inline bool cmd_disable_volt(uint16_t cw)   { return (cw & 0x0082u) == 0x0000u; }
static inline bool cmd_quick_stop(uint16_t cw)     { return (cw & 0x0086u) == 0x0002u; }
static inline bool cmd_fault_reset(uint16_t cw, uint16_t prev)
{
    return (cw & 0x0080u) && !(prev & 0x0080u);   /* rising edge on bit 7 */
}

void cia402_step(cia402_fsa_t *f, uint16_t cw, const cia402_events_t *ev)
{
    /* T13: a fault is accepted from every state except the two fault states */
    if (ev->fault_detected &&
        f->state != ST_FAULT && f->state != ST_FAULT_REACTION_ACTIVE) {
        f->state = ST_FAULT_REACTION_ACTIVE;
        f->prev_cw = cw;
        return;
    }

    switch (f->state) {
    case ST_NOT_READY_TO_SWITCH_ON:                       /* T1 */
        f->state = ST_SWITCH_ON_DISABLED;
        break;
    case ST_SWITCH_ON_DISABLED:
        if (cmd_shutdown(cw)) f->state = ST_READY_TO_SWITCH_ON;           /* T2 */
        break;
    case ST_READY_TO_SWITCH_ON:
        if (cmd_disable_volt(cw) || cmd_quick_stop(cw))
            f->state = ST_SWITCH_ON_DISABLED;                             /* T7 */
        else if (cmd_switch_on(cw))
            f->state = ST_SWITCHED_ON;                                    /* T3 */
        break;
    case ST_SWITCHED_ON:
        if (cmd_disable_volt(cw) || cmd_quick_stop(cw))
            f->state = ST_SWITCH_ON_DISABLED;                             /* T10 */
        else if (cmd_shutdown(cw))
            f->state = ST_READY_TO_SWITCH_ON;                             /* T6 */
        else if (cmd_enable_op(cw))
            f->state = ST_OPERATION_ENABLED;                              /* T4 */
        break;
    case ST_OPERATION_ENABLED:
        if (cmd_disable_volt(cw))
            f->state = ST_SWITCH_ON_DISABLED;                             /* T9 */
        else if (cmd_quick_stop(cw))
            f->state = ST_QUICK_STOP_ACTIVE;                              /* T11 */
        else if (cmd_shutdown(cw))
            f->state = ST_READY_TO_SWITCH_ON;                             /* T8 */
        else if (cmd_disable_op(cw))
            f->state = ST_SWITCHED_ON;                                    /* T5 */
        break;
    case ST_QUICK_STOP_ACTIVE:
        if (cmd_disable_volt(cw) ||
            (ev->quick_stop_done && f->quick_stop_option < 5))
            f->state = ST_SWITCH_ON_DISABLED;                             /* T12 */
        else if (f->quick_stop_option >= 5 && cmd_enable_op(cw))
            f->state = ST_OPERATION_ENABLED;                              /* T16 */
        break;
    case ST_FAULT_REACTION_ACTIVE:
        if (ev->fault_reaction_done) f->state = ST_FAULT;                 /* T14 */
        break;
    case ST_FAULT:
        if (cmd_fault_reset(cw, f->prev_cw))
            f->state = ST_SWITCH_ON_DISABLED;                             /* T15 */
        break;
    }
    f->prev_cw = cw;
}

/* State bits of the Statusword; the application ORs in bits 4, 7, 9, 10, 11, 12, 13 */
uint16_t cia402_statusword_state(cia402_state_t s)
{
    switch (s) {
    case ST_NOT_READY_TO_SWITCH_ON: return 0x0000u;
    case ST_SWITCH_ON_DISABLED:     return 0x0040u;
    case ST_READY_TO_SWITCH_ON:     return 0x0021u;
    case ST_SWITCHED_ON:            return 0x0023u;
    case ST_OPERATION_ENABLED:      return 0x0027u;
    case ST_QUICK_STOP_ACTIVE:      return 0x0007u;
    case ST_FAULT_REACTION_ACTIVE:  return 0x000Fu;
    case ST_FAULT:                  return 0x0008u;
    }
    return 0x0000u;
}
```

The function is called when the Controlword changes or periodically from the drive's real-time task. Whether it may change several states in one call (such as `0x0F` going through Switched on directly to Operation enabled) is implementation-specific. The loop above reaches Operation enabled on the second call.

#### Error Reporting

Faults are reported by three coordinated mechanisms:

1. `0x603F` holds the last error code.
2. An EMCY frame (COB-ID `0x080 + Node-ID`) carries the emergency error code, the error register (`0x1001`) and manufacturer data.
3. The Statusword fault bit (bit 3) signals the Fault state.

Common emergency error code classes: `0x2xxx` current, `0x3xxx` voltage, `0x4xxx` temperature, `0x5xxx` device hardware, `0x6xxx` device software, `0x8xxx` monitoring (`0x8130` heartbeat or life guard error, `0x8611` following error).

Standard error codes can also be supplemented by device-specific `0xFFxx` codes. For recovery, remove the cause of the fault and perform the fault-reset sequence.

---

### CiA 401 vs CiA 402

| Aspect | CiA 401 | CiA 402 |
| --- | --- | --- |
| Purpose | Read and write I/O channels | Control a motor and power stage |
| Device state model | None beyond NMT | Power state machine with 8 states |
| Typical data rate | Event-driven, low | Cyclic, deterministic for synchronous modes |
| Main process objects | `0x6000`, `0x6200`, `0x6401`, `0x6411` | `0x6040`, `0x6041`, `0x607A`, `0x60FF`, `0x6071` |
| Safe-state behavior | Error mode and error value per output | Option codes (`0x605A`–`0x605E`) |
| Typical PDO trigger | Change of input (interrupt masks) | SYNC or time-driven |
| Units | Raw channel values, device-specific scaling | User units through scaling objects |
| Use on other buses | Mostly CANopen only | Also EtherCAT CoE and POWERLINK |

### Design Guidelines

- Read `0x1000` and `0x6502` first, then confirm in the EDS which objects, indices and PDOs the device actually supports. Profile-defined objects are often optional.
- For 401 devices, define **safe output states** (`0x6206`, `0x6207`) and combine them with heartbeat supervision, so outputs behave deterministically on communication loss.
- Use **inhibit time** and **event timer** on input TPDOs to limit bus load and to refresh values periodically.
- For 402 drives, **always** control the state machine through the Controlword and verify the Statusword. Never assume a command succeeded.
- Switch modes only while the drive is not moving, and confirm the change in `0x6061`.
- Use csp, csv or cst only when the master can provide a deterministic cycle. Otherwise use profile modes, where the drive generates the trajectory.
- Set limits explicitly: software position limits (`0x607D`), max velocity (`0x607F`), max torque (`0x6072`), following error window (`0x6065`/`0x6066`).
- Set the quick stop and fault reaction option codes deliberately (`0x605A`, `0x605E`) and verify them for vertical axes, since a coasting stop can drop a load.
- Do not treat the CiA 402 power state machine as a functional-safety function. Safe torque off and safe motion are implemented in the safety hardware or by a safety profile.
- Store working parameters with `0x1010` (`save`) and keep DCF files under version control.

### Troubleshooting

| Symptom | Possible Cause |
| --- | --- |
| Statusword stays at `0x0250` (Switch on disabled) | Controlword `0x06` not accepted: Remote bit 9 is 0, bit 2 (quick stop) is 0, or a power supply or STO input is missing |
| State falls back to Switch on disabled | Controlword briefly passed through `0x00` or `0x02`; heartbeat or PDO timeout; hardware enable removed |
| Drive goes to Fault immediately after enable | Over-current, over-temperature, brake or encoder fault; read `0x603F` and the EMCY frame |
| Fault does not clear | Cause still active, or the reset was not a rising edge (write `0x00`, then `0x80`) |
| Mode write rejected (SDO abort `0x08000022` or `0x06090030`) | Mode not supported (check `0x6502`) or device state does not allow mode change |
| Set-point ignored in pp mode | Bit 4 held high since the previous move, so no rising edge occurs; wait for bit 12 and clear bit 4 |
| Target reached never set | Position window (`0x6067`) too small, or the move was halted by bit 8 or a limit |
| Following error in csp | Cycle time jitter, target steps larger than the drive can follow, wrong scaling, or the drive is not synchronized to SYNC |
| PDO mapping write fails | The PDO is still valid (bit 31 not set), the node is Operational, or the entry length exceeds 64 bits per PDO |
| I/O input TPDO not sent | `0x6005` is FALSE, interrupt masks are zero, or the node is not Operational |
| Output changes ignored | Filter mask (`0x6208`) bit cleared, or the node is in an error state with error mode active |
| SDO abort `0x06020000` / `0x06090011` | Object or sub-index not implemented in this device |
| Bus overload at fast cycle times | Too many axes or PDOs per cycle (see the bus-load calculation) |

**Common Pitfalls**

- Treating `0x0F` as always valid in every state. The state machine requires the preceding steps (the combined command works only from Ready to switch on or Switched on).
- Forgetting that the quick-stop bit (controlword bit 2) is active low, so a controlword of `0x0000` triggers disable voltage and `0x0008` is also not a valid enable.
- Mixing user units with raw increments after changing scaling objects.
- Writing 8-bit values to 16- or 32-bit objects in raw SDO frames, which results in an SDO abort for a length mismatch.
- Assuming default PDO mappings. Different vendors map different objects to the same PDO number.
- Sending cyclic set-points before the state machine reaches Operation enabled, or before the first SYNC.

**Conclusion**

CiA 401 and CiA 402 turn the generic CANopen communication layer into interoperable device behavior. CiA 401 gives I/O modules a uniform view of digital and analog channels, with polarity, filtering, event masks and defined error states. CiA 402 gives drives a uniform control interface built around the power state machine, the Controlword and Statusword, and a family of operation modes from simple profile moves to cyclic synchronous control. In both, a robust integration reads the device's supported objects, configures PDO mapping and limits explicitly, defines safe error reactions, and verifies every state change through feedback objects rather than assuming it.

**Related Topics**

- CANopen Object Dictionary, EDS and DCF Files
- CANopen PDO Mapping, Transmission Types and Inhibit Times
- CANopen SDO Expedited, Segmented and Block Transfer
- CANopen NMT State Machine and Heartbeat Supervision
- CANopen Emergency (EMCY) Objects and Error Register
- CANopen SYNC and Time Stamp Services
- CiA 404, CiA 406 and Other Device Profiles
- CiA 302 Framework for Programmable Devices and Network Management
- CANopen Safety (SRDO) and Safe Drive Functions
- EtherCAT CoE and CiA 402 Drive Profile
- CANopen Master Implementations (CANopenNode, CANopen for Linux, python-canopen)
- Servo Tuning: Position, Velocity and Current Loops