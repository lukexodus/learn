## IO-Link Devices, Masters, and Parameterization


### Introduction

**IO-Link** (IEC 61131-9, also called SDCI, Single-drop Digital Communication Interface) is a point-to-point serial link between one **IO-Link master** port and one **IO-Link device** (sensor, actuator, valve, hub, or tool). It uses a standard unshielded 3-wire connection (L+, L-, C/Q) with a maximum link length of 20 m. The master is not a standalone controller. It is a gateway that aggregates multiple ports and presents them as a single node on an upstream fieldbus such as PROFINET, EtherNet/IP, or EtherCAT, a protocol family that carries cyclic and acyclic data between a controller and field devices.

For end-effectors, IO-Link turns grippers, vacuum ejectors, tool-ID readers, and pressure or position sensors from "dumb" switching devices into parameterizable, diagnosable, and replaceable network participants. Three ideas organize the topic:

- **Devices** expose a standardized parameter model: identity, diagnostics, process data layout, and vendor-specific parameters.
- **Masters** terminate ports, run the communication state machine, store parameter backups, and bridge to the fieldbus.
- **Parameterization** is the act of reading and writing device parameters (via ISDU, the Indexed Service Data Unit acyclic channel) using device description files (IODD, the IO Device Description) and engineering tools, runtime function blocks, or local teach functions.

**Key Points**

- IO-Link carries two kinds of data. **Process Data (PD)** is cyclic, fixed-size, and time-critical. **On-request Data (OD)** is acyclic and covers parameters (ISDU), events, and diagnostics.
- A device is identified by a 16-bit **Vendor ID** and a 24-bit **Device ID**. The master uses these for identity validation and for Data Storage (automatic parameter backup and restore).
- Everything a tool needs to know about a device's parameters and PD layout is in its **IODD** (an XML file plus images).
- Timing figures (cycle times, start-up times, recovery times) depend on device firmware, master implementation, and specification version. Treat the numbers here as typical, not guaranteed.

---

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" aria-labelledby="t2">
<title id="t2">(svg_diagram) IO-Link Master, Devices, and Data Paths</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">(svg_diagram) IO-Link Master, Devices, and Data Paths</text>
<rect x="20" y="90" width="170" height="110" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="105" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">PLC / Controller</text>
<text x="105" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">+ Engineering Tool</text>
<text x="105" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(IODD import)</text>
<line x1="192" y1="145" x2="268" y2="145" stroke="#334155" stroke-width="2" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<text x="230" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fieldbus</text>
<text x="230" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">cyclic + acyclic</text>
<rect x="270" y="60" width="300" height="340" rx="10" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="420" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">IO-Link Master</text>
<rect x="290" y="100" width="260" height="40" rx="5" fill="#ffffff" stroke="#166534" />
<text x="420" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fieldbus interface</text>
<rect x="290" y="150" width="260" height="40" rx="5" fill="#ffffff" stroke="#166534" />
<text x="420" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Process data image (per port)</text>
<rect x="290" y="200" width="260" height="40" rx="5" fill="#ffffff" stroke="#166534" />
<text x="420" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ISDU / acyclic gateway</text>
<rect x="290" y="250" width="260" height="40" rx="5" fill="#ffffff" stroke="#166534" />
<text x="420" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Data Storage (parameter backup)</text>
<rect x="290" y="300" width="260" height="40" rx="5" fill="#ffffff" stroke="#166534" />
<text x="420" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Event and diagnosis handler</text>
<rect x="290" y="350" width="260" height="35" rx="5" fill="#ffffff" stroke="#166534" />
<text x="420" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Port handlers (Class A / Class B)</text>
<rect x="700" y="80" width="180" height="70" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="2" />
<text x="790" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Gripper</text>
<text x="790" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(Class B port)</text>
<rect x="700" y="205" width="180" height="70" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="2" />
<text x="790" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Vacuum Ejector</text>
<text x="790" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(Class A port)</text>
<rect x="700" y="330" width="180" height="70" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="2" />
<text x="790" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Position Sensor</text>
<text x="790" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(Class A port)</text>
<line x1="572" y1="115" x2="698" y2="115" stroke="#334155" stroke-width="2" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<line x1="572" y1="240" x2="698" y2="240" stroke="#334155" stroke-width="2" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<line x1="572" y1="365" x2="698" y2="365" stroke="#334155" stroke-width="2" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<text x="635" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PD + ISDU + Events</text>
<text x="635" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PD + ISDU + Events</text>
<text x="635" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PD + ISDU + Events</text>
<text x="635" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">L+, L-, C/Q (max 20 m)</text>
<text x="20" y="440" font-family="Arial, sans-serif" font-size="12" fill="#111111">One master port serves exactly one device. Each port runs its own cycle, independent of the fieldbus cycle.</text>
<text x="20" y="458" font-family="Arial, sans-serif" font-size="12" fill="#111111">IODD files live in the engineering tool, not in the device or the master.</text>
</svg>

---

### Foundational Concepts

| Term | Meaning |
| --- | --- |
| **Process Data (PD)** | Cyclic data of fixed size per direction (PD In: device to master, PD Out: master to device). IO-Link V1.1 supports up to 32 bytes per direction. |
| **On-request Data (OD)** | Acyclic data exchanged on demand: ISDU parameter access, events, and the Direct Parameter Page. |
| **ISDU** | Indexed Service Data Unit. A segmented request/response mechanism for reading and writing parameters by index and subindex. |
| **M-sequence** | One master-initiated message pair (master message plus device reply) in a cycle. Carries PD and a small slice of OD. |
| **SIO mode** | Standard I/O mode, where C/Q acts as a plain digital input or output (compatible with non-IO-Link sensors). |
| **IODD** | IO Device Description. An XML file (with image and text resources) describing a device's identity, parameters, PD layout, events, and user-interface menus. |
| **Data Storage** | Mechanism by which the master stores a copy of a device's parameter set and restores it into a replacement device. |
| **Port class** | Class A (3-wire plus optional pin 2 signal) or Class B (adds a second, isolated supply on pins 2 and 5). |
| **Vendor ID / Device ID** | 16-bit and 24-bit identifiers. Vendor IDs are assigned by the IO-Link Community and Device IDs by the vendor. |

#### Specification Revisions

| Revision | Revision ID byte | Notable capabilities |
| --- | --- | --- |
| V1.0 | `0x10` | Basic PD and OD, small PD sizes, no Data Storage |
| V1.1 (including V1.1.2 and V1.1.3 maintenance releases) | `0x11` | ISDU, Data Storage, larger PD (up to 32 bytes), event model, device access locks, profiles |

A V1.1 master can run V1.0 and V1.1 devices. A V1.0 master cannot run V1.1 devices that require V1.1 features.

---

### IO-Link Devices

#### Device Categories in Robotic Tooling

| Device type | Typical PD | Typical parameters | End-effector use |
| --- | --- | --- | --- |
| Vacuum ejector | Vacuum level, part-present, vacuum on, blow-off | Switch-point hysteresis, auto-blow-off time, energy-saving thresholds | Suction grippers |
| Pneumatic or electric gripper | Position or state bits, command bits | Grip force, speed, stroke limits, part-detection tolerance | Parallel and angular grippers |
| Pressure, flow, or position sensor | Measured value, switching bits | Teach points, filter, units, switch mode | Part presence, clamp verification |
| Valve terminal | Valve command bits, status bits | Fail-safe behavior, timing | Tool pneumatics |
| I/O hub | 8 to 16 digital inputs or outputs as PD bits | Input filter, output fail-safe state | Collapsing many discrete signals onto one port |
| RFID or tool-ID reader | Tag data (block or fixed size) | Read mode, tag type | Tool identification |
| Torque or force sensor | Measured values (possibly multiple channels) | Scaling, tare, filtering | Force-controlled processes |

An **IO-Link I/O hub** is particularly useful in tooling. One port with 3 to 5 contacts through a tool changer replaces many discrete signal wires.

#### Device Protocol Layers

A device consists of three layers:

1. **Physical layer:** C/Q signaling at 4.8 kbaud (COM1), 38.4 kbaud (COM2), or 230.4 kbaud (COM3). A device supports exactly one rate, and the master detects it.
2. **Data link layer:** Handles M-sequences, checksums, and the four logical channels (Process, Page, Diagnosis, ISDU).
3. **Application layer:** Handles PD, the parameter manager (indices and subindices), event handling, and the **device application** (the sensor or actuator function).

#### M-sequence Frame Fields

Each M-sequence consists of a master message followed by a device message. UART characters are 11 bits (start bit, 8 data bits, even parity, stop bit).

| Field | Direction | Content |
| --- | --- | --- |
| **MC** (M-sequence Control) | Master to device | Bit 7: read or write. Bits 6-5: communication channel (Process = 0, Page = 1, Diagnosis = 2, ISDU = 3). Bits 4-0: address. |
| **CKT** (Checksum / M-sequence type) | Master to device | Bits 7-6: M-sequence type. Bits 5-0: 6-bit checksum. |
| PD Out, OD | Master to device | Process output data and on-request bytes |
| PD In, OD | Device to master | Process input data and on-request bytes |
| **CKS** (Checksum / Status) | Device to master | Bit 7: **Event flag**. Bit 6: **PD status** (valid or invalid). Bits 5-0: checksum. |

The Event flag in CKS tells the master to read the device's event memory over the Diagnosis channel. The PD status bit tells the master whether the device's input process data is currently valid. The master passes this status upstream.

#### Direct Parameter Page 1

The Direct Parameter Page 1 (DPP1) is a 16-byte structure at addresses `0x00`-`0x0F`, read during start-up on the Page channel. It is also readable through ISDU index `0x0000`.

| Address | Name | Purpose |
| --- | --- | --- |
| `0x00` | Master Command | Master-to-device commands (see below) |
| `0x01` | Master Cycle Time | Cycle time the master actually uses |
| `0x02` | Min Cycle Time | Fastest cycle the device supports |
| `0x03` | M-sequence Capability | Supported M-sequence types and ISDU support |
| `0x04` | IO-Link Revision ID | `0x10` (V1.0) or `0x11` (V1.1) |
| `0x05` | Process Data In descriptor | PD input length and format |
| `0x06` | Process Data Out descriptor | PD output length and format |
| `0x07`-`0x08` | Vendor ID | 2 bytes |
| `0x09`-`0x0B` | Device ID | 3 bytes |
| `0x0F` | System Command | Legacy system command location |

The PD descriptors carry a format flag (bit or byte units), an SIO-support flag, and a length field.

**Master Commands** include `0x5A` (Fallback to SIO), `0x95` (MasterIdent), `0x96` (DeviceIdent), `0x97` (DeviceStartup), `0x98` (ProcessDataOutputOperate), `0x99` (DeviceOperate), and `0x9A` (DevicePreoperate). The master uses these commands to step the device through its start-up sequence.

#### Cycle Time Encoding

Master Cycle Time and Min Cycle Time are single-byte values with a 2-bit time base and a 6-bit multiplier:

| Time base bits (7-6) | Resolution | Offset | Range |
| --- | --- | --- | --- |
| `00` | 0.1 ms | 0 ms | 0.0 to 6.3 ms |
| `01` | 0.4 ms | 6.4 ms | 6.4 to 31.6 ms |
| `10` | 1.6 ms | 32.0 ms | 32.0 to 132.8 ms |
| `11` | Reserved |  |  |

$$T_{cycle} = T_{offset} + m \cdot T_{base}$$

**Example:** byte `0x13` = `00 010011`, so base 0.1 ms and multiplier 19, giving 1.9 ms. Byte `0x57` = `01 010111`, so base 0.4 ms and multiplier 23, giving $6.4 + 23 \times 0.4 = 15.6$ ms.

The effective cycle time of a port is:

$$T_{port} = \max(T_{master,\,configured},\ T_{min,\,device})$$

If the master is configured for "as fast as possible", the device's minimum cycle time governs.

#### Frame Time Estimate

Counting all bytes in one M-sequence with $m$ OD bytes, $n_{in}$ PD input bytes, and $n_{out}$ PD output bytes:

$$N_{bytes} = 3 + 2m + n_{in} + n_{out}$$

The 3 covers MC, CKT, and CKS. The minimum frame time is:

$$T_{M\text{-}seq} \approx 11 \cdot N_{bytes} \cdot T_{bit} + t_{gaps}$$

where $T_{bit} = 1/f_{baud}$ and $t_{gaps}$ covers the device response delay and inter-character idle times.

**Example:** $m = 2$, $n_{in} = 2$, $n_{out} = 2$ gives $N_{bytes} = 11$, or 121 bit times.

- At COM3 ($T_{bit} \approx 4.34\ \mu s$): about $525\ \mu s$ plus gaps.
- At COM2 ($T_{bit} \approx 26.0\ \mu s$): about $3.15$ ms plus gaps.

**[Inference]**: this ignores the exact M-sequence type definitions and the specification's timing tolerances. It explains why larger PD sizes force longer minimum cycle times at lower baud rates.

#### Standard Index Map

| Index (hex) | Name | Notes |
| --- | --- | --- |
| `0x0000` | Direct Parameter Page 1 | 16 bytes, read-only via ISDU |
| `0x0001` | Direct Parameter Page 2 | Vendor-specific page |
| `0x0002` | System Command | Device reset, application reset, restore factory settings, back-to-box |
| `0x0003` | Data Storage Index | Subindices: DS_Command, State_Property, Data_Storage_Size, Parameter_Checksum, Index_List |
| `0x000C` | Device Access Locks | Bit flags (see parameterization section) |
| `0x000D` | Profile Characteristic | Supported profile IDs |
| `0x000E` | PDInput Descriptor | Describes PD In structure |
| `0x000F` | PDOutput Descriptor | Describes PD Out structure |
| `0x0010` | Vendor Name | String |
| `0x0011` | Vendor Text | String |
| `0x0012` | Product Name | String |
| `0x0013` | Product ID | String |
| `0x0014` | Product Text | String |
| `0x0015` | Serial Number | String |
| `0x0016` | Hardware Revision | String |
| `0x0017` | Firmware Revision | String |
| `0x0018` | Application Specific Tag | User-writable string, such as a tool or station label |
| `0x0019` | Function Tag | User-writable string |
| `0x001A` | Location Tag | User-writable string |
| `0x0020` | Error Count | Counter |
| `0x0024` | Device Status | See table below |
| `0x0025` | Detailed Device Status | Array of event qualifier and code entries |
| `0x0028` | Process Data Input | ISDU view of the latest PD In |
| `0x0029` | Process Data Output | ISDU view of the latest PD Out |

Indices `0x0040`-`0x00FE` are the **preferred index range** for device-specific parameters, and `0x0100`-`0x3FFF` is the **extended index range**. Profile-specific ranges also exist (for example `0x4000`-`0x4FFF`).

**Device Status values (index `0x0024`):**

| Value | Meaning |
| --- | --- |
| 0 | Device is operating properly |
| 1 | Maintenance required |
| 2 | Out of specification |
| 3 | Functional check |
| 4 | Failure |

#### Events

A device keeps a small event memory. Each event has a 16-bit **EventCode** and an **EventQualifier** that encodes:

- **Type:** notification, warning, or error.
- **Mode:** single shot, appears, or disappears.
- **Instance and source** of the event.

Standard codes include `0x1000` (general malfunction), `0x4000` (temperature fault), `0x5000` (device hardware fault), `0x6000` (device software fault), and `0x7710` (short circuit). Vendors define additional codes in the IODD. The master reads the events and forwards them upstream as diagnostic alarms.

---

### IO-Link Masters

#### Hardware Forms

| Form | Typical protection and ports | Where used in robotic cells |
| --- | --- | --- |
| IP20 module | Control-cabinet mounting, 4 to 8 ports | Cabinet-side I/O for fixed devices |
| IP65/67 block | M12 field connectors, 4 to 16 ports | Robot arm, tool-changer master side, or cell frame |
| Tool-side master | Compact IP67 block mounted on the end-effector | Collapses many devices behind a single fieldbus link through the changer |
| Embedded master | Built into a valve terminal, gripper base, or hub | Tightly integrated tools |
| USB or PC master | Parameterization interface | Bench commissioning and device setup |
| Master with IT interface | Adds REST/JSON, OPC UA, or MQTT alongside the fieldbus | Condition monitoring and cloud connectivity |

Support for the IT interfaces varies by vendor and model.

#### Port Classes and Electrical Budget

| Class | Pins used | Supply | Typical use |
| --- | --- | --- | --- |
| **A** | 1 (L+), 3 (L-), 4 (C/Q), 2 (optional DI/DO), 5 unused | The specification requires at least 200 mA per port | Sensors, small actuators |
| **B** | Adds pin 2 (aux supply) and pin 5 (aux ground), isolated from L+ and L- | Aux supply capacity is vendor-defined | Grippers, valves, and anything with higher actuator current |

The master has a total current limit on its supply. Verify that the **sum of port loads** stays below the master's rating, including inrush (vacuum pump relays, valve coils, electric gripper motor start).

**Voltage drop** over the cable matters at the 20 m limit. For a one-way cable length $L$, conductor cross-section $A$, resistivity $\rho$, and current $I$:

$$V_{drop} = I \cdot \rho \cdot \frac{2L}{A}$$

**Example:** 20 m of 0.34 mm² copper ($\rho \approx 1.72 \times 10^{-8}\ \Omega\cdot m$) is about $2.0\ \Omega$ round trip, so at 0.2 A the drop is about 0.4 V, and at 1 A it is about 2 V. IO-Link devices typically accept 18-30 V at the device, so check the worst-case master output voltage minus the drop. The cable specification also bounds capacitance (about 3 nF) **[verify against the specification and cable datasheet]**. Cable shielding is not required by the specification but can help in noisy cells.

#### Port Modes

| Mode | Behavior |
| --- | --- |
| **Deactivated** | Port off |
| **IO-Link (manual or autostart)** | Master performs wake-up and communicates. In manual mode the engineering system or user triggers start-up. In autostart the master starts communication automatically. |
| **DI (digital input)** | C/Q is read as a standard input |
| **DO (digital output)** | C/Q is driven as a standard output |

If an IO-Link device does not answer the wake-up, the master can fall back to the SIO behavior configured for that port. This is how a plain switching sensor can share the same port type.

#### Port Configuration Parameters

A master exposes per-port configuration, typically through its engineering tool, web interface, or a fieldbus configuration record. Names differ between vendors, but the content follows the same model:

| Parameter | Meaning |
| --- | --- |
| Port mode | Deactivated, IO-Link, DI, or DO |
| **Validation and backup** | No device check, type-compatible check (V1.0 or V1.1 rules), type-compatible with backup and restore, or type-compatible with restore only |
| Vendor ID / Device ID | The expected device identity used for the check |
| Cycle time | A fixed value, or fastest possible |
| PD sizes | Input and output bytes mapped into the fieldbus image |
| Pin 2 behavior (Class A/B) | Configures pin 2 as an input, an output, or an auxiliary supply control, depending on the master |
| Event/diagnosis forwarding | Whether device events become fieldbus alarms |

#### Port Communication State Machine

```mermaid
stateDiagram-v2
    [*] --> Inactive
    Inactive --> Wakeup: port activated
    Wakeup --> Startup: device answers at COM3 or COM2 or COM1
    Wakeup --> SIOFallback: no answer
    Startup --> Preoperate: Direct Parameter Page read and identity check passed
    Startup --> Fault: identity or revision mismatch
    Preoperate --> Preoperate: ISDU parameterization and Data Storage
    Preoperate --> Operate: DeviceOperate command
    Operate --> Inactive: port deactivated
    Operate --> Wakeup: communication lost
    Fault --> Wakeup: device removed or port restarted
    SIOFallback --> Wakeup: port restarted
```

Start-up proceeds as follows:

1. The master sends a **wake-up** pulse, then tries COM3, COM2, and COM1 in turn.
2. It reads DPP1 (Revision ID, cycle times, M-sequence capability, PD sizes, Vendor ID, Device ID).
3. It performs the identity check per the port's validation setting.
4. In **Preoperate**, ISDU traffic is possible and Data Storage runs.
5. In **Operate**, cyclic PD flows together with ISDU and events.

The total time from power-up to a valid PD In depends on device boot time, master configuration, and retries. For tool-change applications, **measure it on the real system** instead of relying on datasheet minimums.

#### Fieldbus Integration

The master maps each port's PD into the fieldbus process image. The layout per port is typically:

- A fixed or selectable slice for PD In, and another for PD Out.
- Often a **port qualifier** byte or bits (communication state, PD valid, device error). The exact structure is **master-specific**.

$$S_{image} = \sum_{p=1}^{N_{ports}} \left( n_{in,p} + n_{out,p} + n_{pq,p} \right)$$

where $n_{pq,p}$ is the qualifier size (often 1 byte, or 0 if the master omits it).

**Byte order:** IO-Link PD is transmitted most significant byte first. Some masters byte-swap to match the PLC's native word order and others do not. Always check the master manual and the IODD bit offsets together.

**Update behavior:** each port runs its own cycle, so PD from different ports is refreshed asynchronously relative to each other and to the fieldbus cycle, with some masters providing synchronization options. If two devices must act at the same instant, verify the master's timing behavior **[vendor-dependent]** or use a fieldbus-synchronized device instead.

**Acyclic access paths:**

| Fieldbus | Typical mechanism |
| --- | --- |
| PROFINET | Record data read/write through an IO-Link call or function block provided by the vendor and engineering tool |
| EtherNet/IP | CIP explicit messaging to vendor-defined objects, or an add-on instruction/profile |
| EtherCAT | Mailbox access (for example CoE objects) exposed by the master |
| Any (if supported) | REST/JSON or a standardized master interface |

The IO-Link specification defines a **Standardized Master Interface (SMI)** with services for reading and writing ports, device parameters, events, and PD. A fieldbus integration of the master maps those services onto its native acyclic mechanism. Availability and naming of SMI-based function blocks vary.

**Key Points**

- A master is a gateway with per-port state machines, not a controller.
- Class B ports are the default choice for grippers and valves because they provide a separate actuator supply.
- Confirm byte order, PD size per port, and the port qualifier layout before writing PLC code.
- The ISDU path rides alongside PD and costs cycles but does not stop cyclic traffic.

---

### Parameterization

#### What Can Be Parameterized

Parameters fall into four groups:

1. **Identification** (read-only): vendor, product, serial number, firmware revision.
2. **User tags** (writable strings): application-specific tag, function tag, location tag.
3. **Application parameters**: switch points, filters, grip force, speed, timings (device-specific indices from `0x0040` upward).
4. **Commands and diagnostics**: system commands, teach commands, device status, detailed device status, error counters.

#### The ISDU Mechanism

ISDU requests and responses are sent through the OD slice of each M-sequence, so a parameter transfer takes several cycles.

**Request and response layout (conceptual):**

- First byte: **I-Service** (upper 4 bits) and **length** (lower 4 bits). A length field of 1 means an extended-length byte follows.
- Then the index (1 or 2 bytes, depending on the service), an optional subindex, the data (for writes), and a checksum byte (CHKPDU).

| I-Service code | Meaning |
| --- | --- |
| `0x1` | Write request, 8-bit index |
| `0x2` | Write request, 8-bit index plus subindex |
| `0x3` | Write request, 16-bit index plus subindex |
| `0x9` | Read request, 8-bit index |
| `0xA` | Read request, 8-bit index plus subindex |
| `0xB` | Read request, 16-bit index plus subindex |
| `0x5` / `0x4` | Write response, positive / negative |
| `0xD` / `0xC` | Read response, positive / negative |

**Transfer time estimate.** With $m$ OD bytes per cycle, a request of $L_{req}$ bytes, and a response of $L_{resp}$ bytes:

$$N_{cycles} \approx \left\lceil \frac{L_{req}}{m} \right\rceil + \left\lceil \frac{L_{resp}}{m} \right\rceil, \qquad T_{ISDU} \approx N_{cycles} \cdot T_{port}$$

**Example:** reading a 14-byte Vendor Name with an 8-bit index. Request: 3 bytes (service/length, index, checksum). Response: 17 bytes (service/length, extended length, 14 data bytes, checksum, since the total length exceeds 15). With $m = 2$ and $T_{port} = 2.3$ ms, that is $\lceil 3/2 \rceil + \lceil 17/2 \rceil = 2 + 9 = 11$ cycles, or about 25 ms. **[Inference]**: device processing time and master polling overhead add to this.

**ISDU error codes** (returned in negative responses):

| Code | Meaning |
| --- | --- |
| `0x8011` | Index not available |
| `0x8012` | Subindex not available |
| `0x8023` | Access denied |
| `0x8030` | Parameter value out of range |
| `0x8033` | Parameter length overrun |
| `0x8034` | Parameter length underrun |
| `0x8035` | Function not available |
| `0x8036` | Function temporarily unavailable |
| `0x8040` | Invalid parameter set |
| `0x8041` | Inconsistent parameter set |
| `0x8082` | Application not ready |
| `0x8100`-`0x81FF` | Vendor-specific |

A message path for acyclic access looks like this:

```mermaid
sequenceDiagram
    participant P as PLC Program or Tool
    participant M as IO-Link Master
    participant D as IO-Link Device
    P->>M: Acyclic request over fieldbus (port, index, subindex, data)
    M->>D: ISDU request segmented across M-sequences
    D-->>M: ISDU response segmented across M-sequences
    M-->>P: Acyclic response with data or error code
    Note over M,D: Process data continues in every cycle
```

#### Device Description: the IODD

The IODD is the contract between device and tools. A device vendor publishes it, and the IO-Link Community's IODD Finder database distributes many of them. An IODD package typically contains the XML file plus icon, logo, and device images.

**Main sections of an IODD (IO-Link V1.1):**

| Section | Content |
| --- | --- |
| Document info and profile header | Version, release date, copyright, profile identification |
| `DeviceIdentity` | Vendor ID, Device ID, vendor name, device name and text |
| `DeviceFunction` / `Features` | Whether block parameterization and Data Storage are supported, profile characteristics, supported access locks |
| `VariableCollection` | Each parameter: index, subindex structure, data type, access rights (`ro`, `wo`, `rw`), value ranges, default value, and flags such as `dynamic` and `excludedFromDataStorage` |
| `ProcessDataCollection` | PD In and PD Out structure: bit length, record items with **subindex**, **bit offset**, and bit length |
| `UserInterface` | Menus and parameter groupings by role (observer, maintenance, specialist) |
| `DeviceVariantCollection` | Variants of the same device, with images |
| `ExternalTextCollection` | Language-dependent text referenced by text IDs |

**Data types:** `BooleanT`, `UIntegerT`, `IntegerT`, `Float32T`, `StringT`, `OctetStringT`, `TimeT`, `TimeSpanT`, `ArrayT`, and `RecordT`. Multi-byte values are **big-endian** on the wire.

**Bit offset convention:** in a PD record, bit offset 0 refers to the least significant bit of the last byte transmitted. When a device sends 2 bytes `0x25 0x83`, bit 0 is the least significant bit of `0x83`.

**Example: abridged IODD fragment** (hypothetical gripper, illustrative and not validated against the IODD schema):

```xml
<IODevice xmlns="http://www.io-link.com/IODD/2010/10"
          xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
  <DocumentInfo version="V1.0" releaseDate="2026-01-15" copyright="ExampleTooling"/>
  <ProfileBody>
    <DeviceIdentity vendorId="291" deviceId="1110">
      <VendorName value="ExampleTooling"/>
      <DeviceName textId="TN_DEVICE_NAME"/>
    </DeviceIdentity>
    <DeviceFunction>
      <Features blockParameter="false" dataStorage="true" profileCharacteristic="0">
        <SupportedAccessLocks parameter="true" dataStorage="true"
                              localParameterization="false" localUserInterface="false"/>
      </Features>
      <VariableCollection>
        <Variable id="V_GripForce" index="64" accessRights="rw">
          <Datatype xsi:type="UIntegerT" bitLength="16">
            <ValueRange lowerValue="20" upperValue="200"/>
          </Datatype>
          <Name textId="TN_V_GRIP_FORCE"/>
        </Variable>
        <Variable id="V_GripSpeed" index="65" accessRights="rw">
          <Datatype xsi:type="UIntegerT" bitLength="8">
            <ValueRange lowerValue="10" upperValue="100"/>
          </Datatype>
          <Name textId="TN_V_GRIP_SPEED"/>
        </Variable>
      </VariableCollection>
      <ProcessDataCollection>
        <ProcessData id="PD_Gripper">
          <ProcessDataIn id="PD_In" bitLength="16">
            <Datatype xsi:type="RecordT" bitLength="16">
              <RecordItem subindex="1" bitOffset="0">
                <SimpleDatatype xsi:type="BooleanT"/>
                <Name textId="TN_PD_IN_CLOSED"/>
              </RecordItem>
              <RecordItem subindex="2" bitOffset="1">
                <SimpleDatatype xsi:type="BooleanT"/>
                <Name textId="TN_PD_IN_PART_DETECTED"/>
              </RecordItem>
            </Datatype>
            <Name textId="TN_PD_IN"/>
          </ProcessDataIn>
        </ProcessData>
      </ProcessDataCollection>
    </DeviceFunction>
  </ProfileBody>
</IODevice>
```

Note the decimal `index="64"` equals `0x0040`. Real IODDs are larger and also include `ExternalTextCollection`, menus, and profile headers.

#### Parameterization Methods

| Method | When used | Strengths | Limitations |
| --- | --- | --- | --- |
| **Offline engineering with IODD** | Initial commissioning | Visual parameter menus, range checking, device-independent | Requires an engineering tool that can import IODDs and reach the master |
| **PLC runtime ISDU access** | Recipe changeover, tool-dependent settings | Fully automatable, part of machine logic | Needs vendor function blocks and care with timing and error handling |
| **Master web or REST interface** | Diagnostics, quick setup, integration with IT systems | Independent of the PLC engineering environment | Interface structure is vendor-specific unless a standardized interface is offered |
| **Local teach or buttons/display** | Sensors and simple devices | Fast setup without any software | Local changes must be backed up (see Data Storage) |
| **USB master + vendor tool** | Bench setup before installation | Parameters can be set before the device enters the cell | An extra step and tool |

#### Device Access Locks (index `0x000C`)

| Bit | Lock | Effect when set |
| --- | --- | --- |
| 0 | Parameter (write) access lock | Device rejects ISDU parameter writes |
| 1 | Data Storage lock | Device does not allow Data Storage upload or download |
| 2 | Local parameterization lock | Local buttons or panel cannot change parameters |
| 3 | Local user interface lock | Local display and buttons are disabled |

Which locks a device supports is declared in its IODD (`SupportedAccessLocks`). Access locks are functional protections, **not security mechanisms**. IO-Link provides no authentication or encryption, so rely on network and physical access control.

#### Data Storage: Backup and Restore

Data Storage lets a replacement device receive the same parameters as the failed one without any tool.

**Components:**

- The device keeps a **parameter set** (the list of indices to store, defined in the Data Storage Index list) of up to 2048 bytes.
- The **Data Storage Index** (`0x0003`) exposes the commands and status: DS_Command, State_Property, Data_Storage_Size, Parameter_Checksum, Index_List.
- The device signals that its parameters changed locally (a teach or button action) by raising an **upload request**, using a standard event.
- The master compares the device's **parameter checksum** with the checksum of its stored copy, then uploads or downloads.

**Simplified decision flow** (actual rules vary with specification version and master implementation):

```mermaid
flowchart TD
    A[Port enters Preoperate after identity check] --> B{Data Storage enabled for port?}
    B -- no --> Z[Continue to Operate]
    B -- yes --> C[Read Data Storage Index: state property and checksum]
    C --> D{Device upload request flag set?}
    D -- yes --> E[Upload device parameters into master - backup]
    D -- no --> F{Master holds valid stored set?}
    F -- no --> G{Backup allowed?}
    G -- yes --> E
    G -- no --> Z
    F -- yes --> H{Checksums equal?}
    H -- yes --> Z
    H -- no --> I{Restore allowed?}
    I -- yes --> J[Download stored set into device - restore]
    I -- no --> Z
    E --> Z
    J --> Z
```

**Behavior to plan for:**

- Data Storage requires a V1.1 master and V1.1 device. V1.0 devices cannot be backed up.
- Parameters marked `excludedFromDataStorage` in the IODD are not included.
- A replacement device must have the same Vendor ID and Device ID (per the port's validation setting). A different device type causes an identity fault instead of a restore.
- Some systems also synchronize the master's stored data with the PLC project or a central server. This is vendor-dependent.
- If one port serves several different tools (see below), configure validation and backup settings with that in mind.

#### Block Parameterization and System Commands

Devices that declare block-parameter support in the IODD can receive a full parameter set atomically. The master brackets the transfer with system commands (download start, end, store, and break), so the device can validate the whole set (error `0x8041` if inconsistent) before applying it. System commands at index `0x0002` also include:

- `0x80`: device reset
- `0x81`: application reset
- `0x82`: restore factory settings
- `0x83`: back-to-box (return to delivery state)

Restoring factory settings changes the device's parameter checksum. With Data Storage active, plan for the master to treat the device as differing from its stored set.

#### Profiles

Beyond device-specific IODDs, the IO-Link Community defines **profiles** that standardize parts of the parameter and PD model:

- **Common Profile** covers device identification and diagnosis.
- **Smart Sensor Profile** defines standardized measured-value and switching-signal channels, plus teach commands.
- **Firmware Update Profile** defines a mechanism for updating device firmware through the master. Support is device-specific.
- **Binary Data Transfer Profile** offers block-wise transfer of larger binary data.

Profile support is declared via the Profile Characteristic index (`0x000D`) and in the IODD.

#### Safety and Wireless Variants

- **IO-Link Safety** adds safety-rated devices and masters using a safety layer over the standard link. Safety parameters are protected by checksums and require a defined validation workflow from the device manufacturer. A standard tool should not modify them.
- **IO-Link Wireless** replaces the cable with a 2.4 GHz link through a wireless master. Parameterization follows the same model, while timing and availability vary by vendor.

---

### Worked Example: Runtime Recipe Application

The following Python sketch applies a parameter recipe to a gripper on one master port. Because master access mechanisms differ (REST/JSON, SMI function blocks, PLC blocks), it uses a **simulated port** so the code runs stand-alone. Replace `SimulatedPort` with the real vendor transport. Indices and ranges are **hypothetical**.

```python
import struct

ISDU_ERRORS = {
    0x8011: "Index not available",
    0x8012: "Subindex not available",
    0x8023: "Access denied",
    0x8030: "Parameter value out of range",
    0x8033: "Parameter length overrun",
    0x8034: "Parameter length underrun",
    0x8035: "Function not available",
    0x8036: "Function temporarily unavailable",
    0x8040: "Invalid parameter set",
    0x8041: "Inconsistent parameter set",
    0x8082: "Application not ready",
}


class IsduError(Exception):
    def __init__(self, code: int):
        self.code = code
        text = ISDU_ERRORS.get(code, "unknown or vendor-specific")
        super().__init__(f"ISDU error 0x{code:04X}: {text}")


class SimulatedPort:
    """Stand-in for a master port. Replace with real transport."""
    RANGES = {0x0040: (20, 200), 0x0041: (10, 100)}   # value limits (hypothetical)
    READ_ONLY = {0x0000, 0x0010, 0x0012, 0x0017, 0x0024}

    def __init__(self):
        dpp1 = bytearray(16)
        dpp1[0x02] = 0x13                                   # Min cycle: 1.9 ms
        dpp1[0x04] = 0x11                                   # IO-Link V1.1
        dpp1[0x07:0x09] = struct.pack(">H", 0x0123)         # Vendor ID
        dpp1[0x09:0x0C] = (0x000456).to_bytes(3, "big")     # Device ID
        self.store = {
            0x0000: bytes(dpp1),
            0x0010: b"ExampleTooling",
            0x0012: b"EG-50 Gripper",
            0x0017: b"1.2.0",
            0x0024: b"\x00",
            0x0040: struct.pack(">H", 80),                  # grip force (N)
            0x0041: b"\x32",                                # grip speed (%)
        }

    def isdu_read(self, index: int) -> bytes:
        if index not in self.store:
            raise IsduError(0x8011)
        return self.store[index]

    def isdu_write(self, index: int, data: bytes) -> None:
        if index not in self.store:
            raise IsduError(0x8011)
        if index in self.READ_ONLY:
            raise IsduError(0x8023)
        size = len(self.store[index])
        if len(data) > size:
            raise IsduError(0x8033)
        if len(data) < size:
            raise IsduError(0x8034)
        lo, hi = self.RANGES.get(index, (0, 2 ** (8 * size) - 1))
        if not lo <= int.from_bytes(data, "big") <= hi:
            raise IsduError(0x8030)
        self.store[index] = bytes(data)


def decode_cycle_time_ms(byte: int) -> float:
    base, mult = (byte >> 6) & 0x3, byte & 0x3F
    if base == 0:
        return round(0.1 * mult, 1)
    if base == 1:
        return round(6.4 + 0.4 * mult, 1)
    if base == 2:
        return round(32.0 + 1.6 * mult, 1)
    raise ValueError("reserved time base")


def read_identity(port) -> dict:
    page = port.isdu_read(0x0000)          # Direct Parameter Page 1
    return {
        "min_cycle_ms": decode_cycle_time_ms(page[0x02]),
        "revision": f"V{page[0x04] >> 4}.{page[0x04] & 0x0F}",
        "vendor_id": int.from_bytes(page[0x07:0x09], "big"),
        "device_id": int.from_bytes(page[0x09:0x0C], "big"),
        "product": port.isdu_read(0x0012).decode("ascii"),
        "firmware": port.isdu_read(0x0017).decode("ascii"),
    }


def apply_recipe(port, expected_ids, recipe):
    ident = read_identity(port)
    if (ident["vendor_id"], ident["device_id"]) != expected_ids:
        raise RuntimeError("Wrong device on port: refusing to write parameters")
    results = {}
    for index, (name, value, size) in recipe.items():
        try:
            port.isdu_write(index, value.to_bytes(size, "big"))
            results[name] = "OK"
        except IsduError as exc:
            results[name] = str(exc)
    return ident, results


if __name__ == "__main__":
    port = SimulatedPort()
    recipe = {
        0x0040: ("grip_force_N", 250, 2),    # out of range on purpose
        0x0041: ("grip_speed_pct", 60, 1),
    }
    ident, results = apply_recipe(port, (0x0123, 0x000456), recipe)
    print(ident)
    for name, status in results.items():
        print(name, "->", status)

    port.isdu_write(0x0040, (120).to_bytes(2, "big"))     # corrected value
    print("grip_force_N =", int.from_bytes(port.isdu_read(0x0040), "big"))
```

**Output:**

```text
{'min_cycle_ms': 1.9, 'revision': 'V1.1', 'vendor_id': 291, 'device_id': 1110, 'product': 'EG-50 Gripper', 'firmware': '1.2.0'}
grip_force_N -> ISDU error 0x8030: Parameter value out of range
grip_speed_pct -> OK
grip_force_N = 120
```

Three practices appear in this sketch and carry over to real implementations:

1. **Verify identity before writing.** A recipe written to the wrong device type is a common error after a tool change.
2. **Handle each write's result individually.** A negative ISDU response carries a specific error code.
3. **Read back critical parameters** after writing, especially for force and speed settings that affect safety.

#### PLC-Side Pattern in Structured Text

This is a vendor-neutral sketch. `FB_IoLinkIsduWrite` is a **hypothetical** wrapper around the vendor's acyclic write block. Real block names and parameters differ.

```iecst
FUNCTION_BLOCK FB_ApplyGripRecipe
VAR_INPUT
    xExecute : BOOL;
    iPort    : USINT;
    uiForce  : UINT;       // grip force, N
    usSpeed  : USINT;      // grip speed, %
END_VAR
VAR_OUTPUT
    xBusy, xDone, xError : BOOL;
    udiErrorCode : UDINT;
END_VAR
VAR
    eState   : INT := 0;
    fbWrite  : FB_IoLinkIsduWrite;      // hypothetical vendor wrapper
    aForce   : ARRAY[0..1] OF BYTE;
    aSpeed   : ARRAY[0..0] OF BYTE;
END_VAR

// IO-Link multi-byte values are big-endian
aForce[0] := UINT_TO_BYTE(SHR(uiForce, 8));
aForce[1] := UINT_TO_BYTE(uiForce AND 16#FF);
aSpeed[0] := USINT_TO_BYTE(usSpeed);

CASE eState OF
0:  IF xExecute THEN
        xBusy := TRUE; xDone := FALSE; xError := FALSE;
        eState := 10;
    END_IF
10: fbWrite(xExecute := TRUE, iPort := iPort, uiIndex := 16#0040,
            usSubindex := 0, pData := ADR(aForce), uiLen := 2);
    IF fbWrite.xDone THEN
        fbWrite(xExecute := FALSE);  eState := 20;
    ELSIF fbWrite.xError THEN
        udiErrorCode := fbWrite.udiErrorCode;
        fbWrite(xExecute := FALSE);  eState := 90;
    END_IF
20: fbWrite(xExecute := TRUE, iPort := iPort, uiIndex := 16#0041,
            usSubindex := 0, pData := ADR(aSpeed), uiLen := 1);
    IF fbWrite.xDone THEN
        fbWrite(xExecute := FALSE);  eState := 80;
    ELSIF fbWrite.xError THEN
        udiErrorCode := fbWrite.udiErrorCode;
        fbWrite(xExecute := FALSE);  eState := 90;
    END_IF
80: xBusy := FALSE; xDone := TRUE;
    IF NOT xExecute THEN eState := 0; END_IF
90: xBusy := FALSE; xError := TRUE;
    IF NOT xExecute THEN eState := 0; END_IF
END_CASE
```

---

### Design Guidance for End-Effectors

#### Where to Place the Master

| Architecture | Changer contacts needed | Strengths | Trade-offs |
| --- | --- | --- | --- |
| **Master on the robot (arm or cabinet), devices on the tool** | 3 to 5 contacts per IO-Link device (L+, L-, C/Q, plus 2L+/2M for Class B) | One master for all tools, with tool-side parts staying simple | Contact count grows with device count, and 20 m link length applies to the whole dress pack |
| **Master on the tool, one fieldbus link through the changer** | Ethernet pairs plus power | Few contacts, short IO-Link links, each tool is self-contained | One master per tool, and the fieldbus must reconnect after each change |
| **I/O hub on the tool, one IO-Link port through the changer** | 3 to 5 contacts | Collapses many discrete signals | Hub devices must provide the PD bit mapping that the tool needs |

#### Tool Change Behavior

| Concern | Recommendation |
| --- | --- |
| Power sequencing | Apply device power only after the changer is mechanically locked, to avoid power chatter that repeatedly restarts devices and triggers Data Storage activity |
| Different devices on the same port | Port validation with Vendor/Device ID checks will fault when a different tool appears. Use recipes per tool, and choose a validation level that permits the different identities |
| Data Storage per port | Backup and restore assume the *same* device type on a port. With several tools on one port, define a clear policy, or disable Data Storage for that port |
| Output safety | Force PD Out to a known safe state during tool change, and re-enable outputs only after PD valid is signaled |
| Start-up time | Wake-up, identity check, Data Storage, and fieldbus propagation all add up. Measure the total on the real system |
| Wiring | Use cables rated for flexing and torsion in the dress pack. Observe the 20 m limit per link, including changer and jumpers |

#### Cycle Time Budgeting

- Choose the device with PD sizes and baud rate matching the needed update rate. COM3 devices with small PD reach sub-millisecond cycles. COM1 devices cycle in tens of milliseconds.
- Reading parameters at runtime consumes OD bandwidth. Avoid polling large parameters every cycle. Use PD for fast values and ISDU for infrequent ones.
- If a signal needs hardware-level synchronization with motion, IO-Link alone is usually not the right path. Consider a synchronized fieldbus device or a dedicated digital line.

---

### Diagnostics and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Port shows no device | Wiring (C/Q open), no power, cable too long, wrong port class, wrong pin assignment | Measure supply at the device, check port mode, inspect the master's port status and event log |
| Identity mismatch fault | Wrong device variant, wrong expected Vendor/Device ID in the master configuration, inspection level too strict | Compare the device's IDs (index `0x0000`) with the port settings and the IODD |
| Device restarts repeatedly | Voltage drop under load, contact bounce at the tool changer, overcurrent trip | Check supply at the device during load, review changer contact design, review port current limits |
| Parameter write rejected | Access lock set, value outside range, wrong length, device not ready | Read `0x000C`, check the IODD range and data type length, decode the ISDU error code |
| Data Storage upload or download fails | Parameter set exceeds size, Data Storage lock set, device incompatible with the stored set | Check the lock bits and the Data Storage Index state, and confirm the device type matches the stored set |
| PD values wrong or scrambled | Byte order mismatch, wrong bit offset, wrong PD size | Compare raw bytes against the IODD record layout, and check whether the master swaps bytes |
| PD invalid flag set | Device not ready or sensor fault | Read Device Status (`0x0024`) and Detailed Device Status (`0x0025`) |
| Slow ISDU response | Small OD size, long cycle time, large parameter | Compute the expected cycle count using the formula above and compare |
| Intermittent communication errors | EMC from drives or welding, damaged cable, link length near limit | Review cabling and shielding, check error counters, and reroute away from noise sources |

**Tools:** vendor engineering tools with IODD support, the master's web interface (port status, event log, ISDU read/write), and a USB master for bench testing. For fieldbus-level issues, use the upstream protocol's diagnostics tools.

---

### Conclusion

IO-Link brings standardized identity, diagnostics, and parameterization down to the sensor and actuator level. Devices describe themselves through the parameter model and the IODD, masters run per-port state machines and bridge to the upstream fieldbus, and parameterization is performed through ISDU, either interactively with engineering tools or automatically from machine logic. Data Storage and port validation make device replacement and tool changes manageable when configured with the actual tooling architecture in mind. For end-effectors, the main design decisions are where to place the master, how the changer handles power and contacts, how recipes are applied per tool, and how much cycle-time budget the application leaves for acyclic traffic.

---

**Related Topics**

- IO-Link Safety devices and safety parameter validation
- IO-Link Wireless for rotating or hard-to-cable tools
- Tool changer electrical interfaces and contact module design
- IODD authoring and validation (schema, menus, text collections)
- Smart Sensor Profile and teach procedures
- Firmware update over IO-Link
- Master integration via REST/JSON, OPC UA, and MQTT
- Fieldbus integration of IO-Link masters (PROFINET, EtherNet/IP, EtherCAT)
- Condition monitoring and predictive maintenance using device diagnostics
- Industrial network security and access control for IO-Link installations