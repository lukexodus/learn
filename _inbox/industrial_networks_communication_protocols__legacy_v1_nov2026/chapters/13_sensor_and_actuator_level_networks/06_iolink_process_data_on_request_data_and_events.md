## IO-Link Process Data, On Request Data, and Events


### Overview

IO-Link is a point-to-point digital interface (IEC 61131-9, SDCI) in which an **IO-Link master** communicates with one **device** (sensor, actuator or hub) per port. The master initiates all communication in fixed time slots called **cycles**. Each cycle carries one **M-sequence**, a master message followed by a short device reply. Three kinds of data share this single link:

- **Process data** is cyclic, time-critical input and output data (a measured value, a switching state, a setpoint).
- **On-request data** is acyclic data exchanged only when requested: device identification, parameters, diagnosis and commands.
- **Events** are device-initiated notifications (errors, warnings, maintenance information) that the master collects and forwards.

The three categories use different **communication channels** inside the same frames. A device can therefore deliver fast process data while a parameter transfer or an event readout is still in progress.

**Key Points**

- **Process data**: Up to 32 bytes per direction in V1.1 devices. Transferred every cycle, with a validity flag.
- **On-request data**: Carried in a small **On-request Data (OD)** field of every M-sequence. Larger items, such as parameters, are segmented across many cycles using the **ISDU** protocol (Indexed Service Data Unit).
- **Events**: The device raises an **event flag** in its reply. The master then reads the event memory over the diagnosis channel and acknowledges it.
- **Byte order**: Multi-byte values are transmitted most significant byte first.
- **Meaning of the data** comes from the device description (IODD) and standard parameters, not from the protocol itself.
- **Cycle time** determines how quickly process data refreshes and how fast parameters and events can be transferred.

### Data Exchange Model

| Property | Process data | On-request data | Events |
| --- | --- | --- | --- |
| Timing | Cyclic, every cycle | Acyclic, on demand | Acyclic, device-initiated |
| Direction | Input (device to master) and output (master to device) | Master reads or writes | Device to master |
| Size per message | Up to 32 bytes each way | 1, 2, 8 or 32 byte OD field per cycle (device dependent) | Event memory with a few slots |
| Typical content | Measured values, switching states, setpoints | Identification, parameters, diagnostics, commands | Short circuit, wire break, maintenance request |
| Appears to the PLC as | Process image bytes | Acyclic read/write services | Diagnostic messages or alarms |

```mermaid
flowchart LR
    subgraph PLC["Controller"]
        IMG["Process image"]
        ACY["Acyclic read/write service"]
        DIAG["Diagnostics / alarms"]
    end
    subgraph MASTER["IO-Link master"]
        PDH["Process data handler"]
        ISDUH["ISDU / on-request handler"]
        EVH["Event handler"]
    end
    subgraph DEVICE["IO-Link device"]
        PDD["Process data (in / out)"]
        PM["Parameter manager"]
        ED["Event dispatcher"]
    end
    IMG <--> PDH <-->|"Process channel (every cycle)"| PDD
    ACY <--> ISDUH <-->|"Page and ISDU channels (OD field)"| PM
    ED -->|"Event flag, diagnosis channel"| EVH --> DIAG
```

### M-Sequence Frame Structure

Every cycle, the master sends a **master message** and the device returns a **device message**. Each message contains a few control bytes plus optional process data and on-request data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="Arial, Helvetica, sans-serif">
<title>IO-Link M-Sequence Structure (svg_diagram)</title>
<rect width="800" height="330" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">IO-Link M-Sequence Structure (svg_diagram)</text>
<text x="40" y="58" font-size="13" font-weight="bold" fill="#111111">Master message</text>
<rect x="40" y="68" width="90" height="46" fill="#d6eaf8" stroke="#34495e" /><text x="85" y="95" text-anchor="middle" font-size="12" fill="#111111">MC</text>
<rect x="130" y="68" width="90" height="46" fill="#d6eaf8" stroke="#34495e" /><text x="175" y="95" text-anchor="middle" font-size="12" fill="#111111">CKT</text>
<rect x="220" y="68" width="260" height="46" fill="#e9f7ef" stroke="#34495e" /><text x="350" y="95" text-anchor="middle" font-size="12" fill="#111111">PD out (0 to 32 bytes)</text>
<rect x="480" y="68" width="260" height="46" fill="#fdebd0" stroke="#34495e" /><text x="610" y="95" text-anchor="middle" font-size="12" fill="#111111">OD (1, 2, 8 or 32 bytes)</text>
<text x="40" y="160" font-size="13" font-weight="bold" fill="#111111">Device message (after a short response delay)</text>
<rect x="40" y="170" width="260" height="46" fill="#e9f7ef" stroke="#34495e" /><text x="170" y="197" text-anchor="middle" font-size="12" fill="#111111">PD in (0 to 32 bytes)</text>
<rect x="300" y="170" width="260" height="46" fill="#fdebd0" stroke="#34495e" /><text x="430" y="197" text-anchor="middle" font-size="12" fill="#111111">OD (1, 2, 8 or 32 bytes)</text>
<rect x="560" y="170" width="90" height="46" fill="#d6eaf8" stroke="#34495e" /><text x="605" y="197" text-anchor="middle" font-size="12" fill="#111111">CKS</text>
<text x="40" y="250" font-size="11" fill="#111111">MC = master command (read/write, channel, address). CKT = M-sequence type + checksum.</text>
<text x="40" y="268" font-size="11" fill="#111111">CKS = event flag, PD status flag and checksum. PD = process data (process channel).</text>
<text x="40" y="286" font-size="11" fill="#111111">OD = on-request data, shared by the page, diagnosis and ISDU channels.</text>
<text x="40" y="308" font-size="11" fill="#111111">Field order and sizes depend on the M-sequence type; verify in IEC 61131-9.</text>
</svg>

#### Control Bytes

| Byte | Content | Purpose |
| --- | --- | --- |
| MC (master command) | Read/write bit, 2-bit communication channel, 5-bit address | Selects the channel (process, page, diagnosis, ISDU) and the offset within it |
| CKT (checksum and type) | 2-bit M-sequence type, 6-bit checksum | Defines the message type and protects the master message |
| CKS (checksum and status) | Event flag, process data status flag, 6-bit checksum | Protects the device message and signals events and process data validity |

The bit positions above follow the usual layout in the specification and should be confirmed against IEC 61131-9 before implementation [verify].

#### Communication Channels

| Channel | Used for |
| --- | --- |
| Process channel | Cyclic process data |
| Page channel | Reading and writing the direct parameter pages (identification and communication settings) |
| Diagnosis channel | Reading the event memory and acknowledging events |
| ISDU channel | Index-based parameter access, segmented over many cycles |

#### M-Sequence Types

The M-sequence type field in CKT distinguishes three basic types:

- **TYPE_0**: Only on-request data, with a 1-byte OD field. Used for startup and for devices without process data.
- **TYPE_1_x**: On-request data only, with larger OD fields in some variants.
- **TYPE_2_x**: Process data plus on-request data.

A device advertises its supported M-sequences in the **M-sequence capability** parameter, and the master selects the matching sequence for the startup (PreOperate) and cyclic (Operate) phases. Master stack documentation shows OD lengths of 1, 2, 8 or 32 bytes and the three basic M-sequence types. The exact variant tables (x = 1, 2, V and so on) are defined in the specification [verify]. [ti](https://software-dl.ti.com/processor-industrial-sw/esd/ind_comms_sdk/am261x/10_02_00_17/docs/am261x/iolink_master/group__group__iol__types.html)

### Process Data

#### Definition and Sizes

Process data is the cyclic payload that represents what the device senses or what the master commands. A V1.1 device can have up to 32 bytes of **process data input** (device to master) and up to 32 bytes of **process data output** (master to device), and either direction may be zero. In a master's process image, one data sheet lists up to 32 bytes of process data plus one PQI byte for each IO-Link port. [bihl-wiedemann](https://bihl-wiedemann.de/pl/download/dl1_datasheet/en_data_sheet_4400.pdf)

The sizes are stored in the device's direct parameter page and compared against the master's configuration. Descriptors in the standard parameter space (process data input and output descriptors) and in the IODD define the internal layout.

#### Encoding and Byte Order

- Process data is a sequence of bits or bytes whose layout is set by the device vendor in the IODD.
- Typical items are Boolean flags, signed or unsigned integers, floating point values (32-bit), and fields with scaling factors.
- Multi-byte values are sent with the most significant byte first. A tool documentation page states that the most significant byte is sent first when packing values according to the IO-Link specification. [readthedocs](https://iqinterface.readthedocs.io/en/stable/iqgui/master/iolinkops.html)
- Bit fields inside process data (for example two switching signal bits) are packed according to the IODD. A parser should always take offsets and bit lengths from the IODD rather than assume them.

**Example**: A temperature sensor sends 4 bytes of process data input: a 16-bit signed integer (0.1 °C units), a status byte with two switching bits, and a reserved byte.

```python
import struct

def decode_pd_in(raw: bytes):
    temp_raw, flags, _ = struct.unpack(">hBB", raw)   # big-endian, MSB first
    return {
        "temperature_C": temp_raw / 10.0,
        "SP1": bool(flags & 0x01),
        "SP2": bool(flags & 0x02),
    }

print(decode_pd_in(bytes([0x00, 0xFA, 0x03, 0x00])))
```

**Output**



```
{'temperature_C': 25.0, 'SP1': True, 'SP2': True}
```

The layout is an assumption for the example, and the real layout comes from the device's IODD.

#### Validity and Quality

- **Input validity**: The device sets a **process data status** bit in the CKS byte of its reply. A master stack API models the status as either valid or invalid. The master reflects this in the port's status (PQI) in the process image, and the controller should ignore input data whose status is invalid. [ti](https://software-dl.ti.com/processor-industrial-sw/esd/ind_comms_sdk/am261x/10_02_00_17/docs/am261x/iolink_master/group__group__iol__types.html)
- **Output validity**: The master uses master commands during startup, such as "device operate" and "process data output operate" [names from the specification, verify], to tell the device when its output data may be used.
- **Fail-safe behavior**: If communication to the device is lost, the device applies a device-specific fallback (for example, switching an output off). The master reports the loss through port status and events.

#### Update Timing

The master sends process data once per cycle. The cycle time is the larger of the device's **minimum cycle time** and the master's configured cycle time. The configured value is encoded in the direct parameter page as a time base and a multiplier:

| Time base | Step | Range (approx.) |
| --- | --- | --- |
| 0 | 0.1 ms | 0 to 6.3 ms |
| 1 | 0.4 ms | 6.4 to 31.6 ms |
| 2 | 1.6 ms | 32.0 to 132.8 ms |

The upper value matches published cycle time ranges that reach 132.8 ms. The encoding is from the specification and should be verified there [verify]. [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/bench-testing-br-x20ds4387-io-link-current-sensor-output)

Process data reaches the PLC with extra delay from the upstream network. When the two cycles are not synchronized, a rough worst case for a change in the device is:

$$T_{latency} \approx T_{IO\text{-}Link} + T_{fieldbus}$$

**Example** (assumed values): With an IO-Link cycle of 2.3 ms and a fieldbus update of 4 ms, the worst-case latency of a process data change is on the order of 6.3 ms [Inference].

#### Profiles

Standard profiles define fixed process data and parameter structures so that devices of one class are interchangeable. The **Profile Characteristic** parameter (index 13) lists the profiles a device supports. One product reference shows index 13 as a read-only profile characteristic parameter, and index 12 as the 2-byte device access locks parameter. A smart sensor profile, for example, defines measurement data with scaling and status, plus binary data channels with setpoints and configuration (a product example shows setpoint parameters at index 60 and a configuration block at index 61 under a smart sensor profile.). [balluff](https://docs.balluff.com/analog-output-hub/io-link/)[dwyeromega](https://assets.dwyeromega.com/manuals/M5806.pdf)

### On-Request Data

On-request data is exchanged only when a client (engineering tool or PLC program) asks for it. It uses the OD field of the M-sequence. Product documentation notes that an intelligent IO-Link device supports parameterization by ISDU, and the PLC must explicitly query or send this acyclic service data. [beckhoff](https://infosys.beckhoff.com/content/1033/tcplclib_tc3_iolink/12911775883.html)

#### Direct Parameter Pages (Page Channel)

The page channel gives direct access to a small, fixed parameter block. Page 1 contains communication and identification data that the master reads at startup:

| Address (page 1) | Content |
| --- | --- |
| 0x00 | Master command |
| 0x01 | Master cycle time |
| 0x02 | Minimum cycle time |
| 0x03 | M-sequence capability |
| 0x04 | IO-Link revision ID |
| 0x05 / 0x06 | Process data input / output description |
| 0x07–0x08 | VendorID |
| 0x09–0x0B | DeviceID |
| 0x0C–0x0D | Function ID |
| 0x0F | System command |

The same data can be read through the ISDU channel at index 0 (page 1) and index 1 (page 2). In common engineering tools the ISDU subindex equals the page address plus one. A fieldbus library table shows index 0 with subindex 3 for the minimum cycle time, subindex 4 for the M-sequence capability and subindex 5 for the IO-Link version ID. [beckhoff](https://infosys.beckhoff.com/content/1033/tcplclib_tc3_iolink/12911775883.html)

#### ISDU: Indexed Service Data Unit

An **ISDU** is a request or response addressed by a 16-bit **index** and an 8-bit **subindex**, carrying a variable amount of data. It is transported in pieces through the OD field of consecutive M-sequences.

**ISDU structure**

| Element | Content |
| --- | --- |
| I-Service byte | Service code (upper 4 bits) and length field (lower 4 bits) |
| Extended length | Optional extra byte when the ISDU is longer than the short length field allows |
| Index | 8-bit or 16-bit, depending on the service code |
| Subindex | Optional, depending on the service code |
| Data | Written value (write request) or read value (read response) |
| Checksum | Final byte that protects the ISDU |

**I-Service codes** (representative, verify in the specification):

| Code | Meaning |
| --- | --- |
| 0001 / 0010 / 0011 | Write request (8-bit index; 8-bit index + subindex; 16-bit index + subindex) |
| 1001 / 1010 / 1011 | Read request (same three addressing forms) |
| 0100 / 0101 | Write response negative / positive |
| 1100 / 1101 | Read response negative / positive |

Negative responses carry an error code and an additional code. Typical combinations include "index not available" (0x8011), "subindex not available" (0x8012), "access denied" (0x8023), "parameter value out of range" (0x8030), "parameter length overrun" (0x8033), "function not available" (0x8035) and "application not ready" (0x8082) [verify against the error table in the specification].

**Flow control**: The ISDU is segmented into the OD bytes of consecutive cycles. A flow-control sequence (start, count, idle, abort) in the address field of the master command keeps the two sides synchronized and lets the master poll the device until its response is ready [details: verify].

```mermaid
sequenceDiagram
    participant C as Controller / tool
    participant M as IO-Link master
    participant D as Device
    C->>M: Read index 0x0012, subindex 0
    M->>D: ISDU request segments (ISDU channel, OD field)
    Note over D: Device prepares the response
    M->>D: Poll (idle) cycles
    D-->>M: Response segments over several cycles
    M-->>C: Complete value (for example, product name)
    Note over M,D: Process data continues every cycle meanwhile
```

#### Standard Parameter Indices

| Index | Content |
| --- | --- |
| 0 / 1 | Direct parameter page 1 / page 2 |
| 2 | System command |
| 3 | Data storage index |
| 12 | Device access locks |
| 13 | Profile characteristic |
| 14 / 15 | Process data input / output descriptor |
| 16–24 | Vendor name, vendor text, product name, product ID, product text, serial number, hardware revision, firmware revision, application-specific tag |
| 36 | Device status |
| 37 | Detailed device status |
| 40 / 41 | Process data input / output copy |

The vendor-specific parameters of a device (thresholds, filters, units, modes) use other indices that the IODD documents. Many devices also support **block parameterization** (download of several parameters as one consistent set) and **data storage**, which uploads the parameters to the master and restores them to a replacement device [verify command details]. System commands at index 2 trigger actions such as application reset or restoring factory settings, with 0x82 conventionally meaning restore factory settings [verify].

The **device access locks** parameter (index 12) lets the device refuse changes from certain sources (for example parameter writes or local user interface changes), which an ISDU write must respect.

#### ISDU Throughput

An ISDU can only move as many bytes per cycle as the OD field allows, so large parameters take several cycles. An approximate transfer time is:

$$T_{ISDU} \approx \left(\left\lceil \frac{L_{req}}{n_{OD}} \right\rceil + \left\lceil \frac{L_{resp}}{n_{OD}} \right\rceil + k\right) \cdot T_{cycle}$$

where $L_{req}$ and $L_{resp}$ are the request and response lengths in bytes, $n_{OD}$ is the OD size per cycle, and $k$ is the number of extra polling cycles [Inference: the exact overhead depends on the device's response time].

**Example** (assumed values): Read a 20-byte text parameter at COM2 with a 2.3 ms cycle, 2-byte OD, a 4-byte request, and a response with header, extended length byte and checksum (23 bytes in total). Assume $k = 2$.

$$\left\lceil \frac{4}{2} \right\rceil + \left\lceil \frac{23}{2} \right\rceil + 2 = 2 + 12 + 2 = 16\ \text{cycles}$$



$$T_{ISDU} \approx 16 \times 2.3\ \text{ms} \approx 36.8\ \text{ms}$$

Because the OD field is the bottleneck, devices that support larger OD sizes (8 or 32 bytes) transfer parameters much faster.

### Events

#### Mechanism

Events are acyclic, device-initiated messages. A vendor manual describes them as acyclic transmissions from the device to the master, which can be error messages, warnings or maintenance data. Because the master controls the communication, the device cannot send an event spontaneously. It signals one through the **event flag** in the CKS byte of its normal reply, and the master then reads the details. [dwyeromega](https://assets.dwyeromega.com/manuals/M5806.pdf)

```mermaid
sequenceDiagram
    participant D as Device
    participant M as IO-Link master
    participant C as Controller
    Note over D: Condition occurs, event stored in event memory
    D-->>M: Device message with event flag set (CKS)
    M->>D: Read StatusCode (diagnosis channel)
    D-->>M: StatusCode, event qualifier, event code
    M->>D: Write StatusCode to acknowledge
    M-->>C: Forward event (diagnostic message / alarm)
    Note over D: Event flag cleared, device may report the next event
```

The acknowledgment step and the handling of several pending events are summarized here and should be verified in the specification [verify].

#### Event Memory and Entries

The device holds a small **event memory** with a **StatusCode** and several event slots (typically six). Each entry contains:

- An **EventQualifier** (1 byte): how the event behaves and where it comes from.
- An **EventCode** (2 bytes): what happened.

The same 3-byte entry format appears in the optional **Detailed Device Status** parameter (index 37), which lists events that are currently pending. A product manual explains that each list entry consists of the EventQualifier and the EventCode with a length of 3 bytes, and that entries can only be read while the event is pending. [balluff](https://docs.balluff.com/analog-output-hub/io-link/functions-system/device-status-and-detailed-device-status/)

**EventQualifier bits** (verify in the specification):

| Bits | Field | Values |
| --- | --- | --- |
| 7–6 | Mode | Single shot, event disappears, event appears |
| 5–4 | Type | Notification, warning, error |
| 3 | Source | Device or master |
| 2–0 | Instance | Part of the system that raised the event (for example application) |

**Event types**

- **Notification**: Information with no immediate consequence.
- **Warning**: A condition that may need attention but does not stop operation.
- **Error**: A fault that affects the function.

**Event modes**

- **Single shot**: An isolated occurrence (for example a parameter change).
- **Appears / disappears**: A condition with a start and an end, so the controller can track when a fault is active.

**Event codes** are 16-bit values. Standard codes cover common conditions and vendors define their own in reserved ranges. Representative standard codes include 0x1000 (general malfunction), 0x5000 (device hardware fault), 0x6320 (parameter error), 0x7710 (short circuit), 0x8C10 (process variable range overrun, a warning) and 0x8C30 (process variable range underrun) [verify against the event code table].

**Example**: Decode a received event with qualifier 0xE4 and code 0x8C10.

```python
MODES = {1: "single shot", 2: "disappears", 3: "appears"}
TYPES = {1: "notification", 2: "warning", 3: "error"}
INSTANCES = {0: "unknown", 4: "application"}   # subset

def decode_event(qualifier: int, code: int):
    return {
        "mode": MODES.get((qualifier >> 6) & 0x3, "reserved"),
        "type": TYPES.get((qualifier >> 4) & 0x3, "reserved"),
        "source": "master" if (qualifier >> 3) & 1 else "device",
        "instance": INSTANCES.get(qualifier & 0x7, "other/reserved"),
        "code": f"0x{code:04X}",
    }

print(decode_event(0xE4, 0x8C10))
```

**Output**



```
{'mode': 'appears', 'type': 'warning', 'source': 'device', 'instance': 'application', 'code': '0x8C10'}
```

The qualifier 0xE4 has the binary form 1110 0100, which decodes to mode "appears" (11), type "warning" (10), source device (0) and instance 4 (application).

#### Device Status

Besides events, a device can expose a one-byte **Device Status** (index 36) that summarizes its condition. Product documentation lists values such as "device is operating properly" as 0 and "maintenance required" as 1. The remaining values correspond to out-of-specification, functional check and failure states [verify]. A fieldbus library table notes that device status and detailed device status are optional for standard devices but mandatory when the device supports profiles. [balluff](https://docs.balluff.com/analog-output-hub/io-link/functions-system/device-status-and-detailed-device-status/)[beckhoff](https://infosys.beckhoff.com/content/1033/tcplclib_tc3_iolink/12911775883.html)

#### Events from the Master

The master also generates its own events, such as loss of communication with a device, a short circuit on a port, or a validation mismatch with the configured device type. These use the same qualifier and code format (with the source bit set to master). The master passes device and port events upstream through the fieldbus diagnostic mechanism of the gateway (for example channel diagnostics or alarms), and the exact mapping differs between products.

### Worked Example

**Example**: A smart pressure sensor with 4 bytes of process data input, a cycle time of 2.3 ms and an OD field of 2 bytes is connected to a master port.

1. **Startup**: The master reads page 1, learns the minimum cycle time (2.3 ms), process data sizes and the DeviceID, validates it, and writes the stored parameters through ISDU.
2. **Cyclic operation**: Every 2.3 ms, the sensor returns 4 bytes of process data input. The PLC reads them from the process image, using the PQI byte to check validity.
3. **Parameter change**: A technician writes a new switching threshold. The tool sends an ISDU write (index and subindex from the IODD). With a 2-byte OD field and a 7-byte request, about 4 cycles are needed, and process data continues unaffected.
4. **Event**: The pressure exceeds the range. The sensor raises the event flag in its next reply, the master reads the event (warning, appears, code 0x8C10), acknowledges it, and forwards it to the PLC as a diagnostic message.
5. **Clearing**: The pressure returns to range, and the sensor reports the same code with mode "disappears".

**Output**

| Item | Result |
| --- | --- |
| Process data update | Every cycle, about 2.3 ms |
| Parameter write time | About 4 cycles, roughly 9.2 ms, plus a response (assumed) |
| Event handling | Flag, read, acknowledge, forward |
| Effect on process data | None, since channels are independent |

### Design Guidelines

- Size the **process data** layout carefully: keep time-critical values in process data and everything else in parameters.
- Always parse process data using the **IODD** layout, and respect byte order, scaling and units.
- Use the **PQI/validity flag** to detect invalid or missing input data. Do not use stale values in control logic.
- Expect **ISDU transfers to take many cycles**. Use larger OD sizes or a faster cycle time for devices with many parameters, and avoid issuing many large parameter reads in a time-critical task.
- Do not write **cyclically** to parameters. Parameter memory may have limited write endurance [typical; verify per device].
- Respect **device access locks** and data storage settings, especially when replacing devices.
- Map **events** to the plant's alarm system, and distinguish notifications, warnings and errors so that operators are not overloaded.
- Behavior near limits (timing, event memory size, ISDU length) varies by device. Verify against the device manual and the IODD.

**Conclusion**

Process data, on-request data and events divide the IO-Link link into a fast cyclic path, an acyclic service path and a device-initiated notification path, all carried in the same M-sequence structure. Process data gives deterministic values every cycle, ISDU gives index-based access to identification, parameters and commands, and events inform the controller about faults and maintenance needs without disturbing the cyclic exchange. Understanding the channels, the OD field and the cycle time is the basis for estimating latency, parameterization time and diagnostic behavior in a real installation.

**Related Topics**

- M-sequence types, checksums and the IO-Link data link layer
- Direct parameter pages, master commands and the startup sequence
- IODD structure, data types and profiles (smart sensor profile, common profile)
- Data storage, block parameterization and device replacement
- Standard event codes, device status and NAMUR-style diagnostics
- Standardized Master Interface and fieldbus integration of acyclic services
- IO-Link Safety process data and safety layer
- IO-Link Wireless data exchange