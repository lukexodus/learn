## IO Link Device Integration


### Overview and Standards

IO-Link is a **point-to-point serial communication interface** between a controller-side **IO-Link Master** and a small sensor, actuator, or hub (the **IO-Link Device**). It is standardized as **IEC 61131-9** (SDCI, Single-drop Digital Communication Interface for small sensors and actuators) and maintained by the IO-Link Community. It adds cyclic process data, acyclic parameter access, events, and device identification to the standard unshielded 3-wire cable used for ordinary switching sensors, which remains fully compatible with plain digital I/O.

Refresher on **UART framing**: a UART sends each byte as one frame of start bit, data bits, optional parity bit, and stop bit. IO-Link uses 8 data bits, even parity, and 1 stop bit (8E1), so each UART frame is **11 bits**.

| Document | Purpose |
| --- | --- |
| IEC 61131-9 / IO-Link Interface and System Specification (V1.1.x) | Physical layer, data link, application layer, device and master behavior |
| IODD specification (V1.1) | XML device description: parameters, process data, menus, texts, images |
| IO-Link Integration (fieldbus integration) specification | How masters expose ports, process data, and acyclic services to a PLC |
| Common profiles (Smart Sensor, Firmware Update, BLOB transfer, Device Identification) | Standardized data structures and services across vendors |
| IO-Link Safety system extensions | Functional-safety communication over the same link |
| IO-Link Wireless system extensions | 2.4 GHz wireless variant for rotating or moving parts |

**Key Points**

- Every IO-Link port is **one master and one device**. There is no multi-drop bus and no device addressing on the wire.
- Three data classes share one wire: **process data** (cyclic), **service data** (acyclic parameters, called ISDU), and **events** (diagnostics).
- A device is described by an **IODD** file. The IODD plus a vendor ID and device ID is what engineering tools use to build parameter screens and process data maps.
- Multi-byte numeric values are transmitted **big-endian** (most significant byte first).
- The master is typically a **slave on a fieldbus or Ethernet network** (for example PROFINET, EtherNet/IP, EtherCAT, or Modbus TCP) and maps its ports into the controller's process image.
- IO-Link has no authentication or encryption, so security depends on physical and network segmentation.

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="100%" role="img" aria-label="IO-Link system architecture">
<title>IO-Link System Architecture (svg_diagram)</title>
<rect x="20" y="15" width="170" height="50" rx="6" fill="#d9f2d0" stroke="#1f4e79" />
<text x="105" y="36" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Edge / MES</text>
<text x="105" y="52" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">OPC UA, MQTT, REST</text>
<line x1="105" y1="65" x2="105" y2="125" stroke="#888" stroke-width="1.5" marker-end="url(#iolarr)" marker-start="url(#iolarr)" />
<rect x="20" y="125" width="170" height="70" rx="6" fill="#cfe8ff" stroke="#1f4e79" />
<text x="105" y="153" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">PLC / Robot controller</text>
<text x="105" y="171" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">process image + acyclic FBs</text>
<line x1="190" y1="160" x2="260" y2="160" stroke="#888" stroke-width="1.5" marker-end="url(#iolarr)" marker-start="url(#iolarr)" />
<text x="225" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">Fieldbus</text>
<rect x="260" y="60" width="170" height="200" rx="6" fill="#ffe3b3" stroke="#8a5a00" />
<text x="345" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">IO-Link Master</text>
<text x="345" y="103" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Ports P1 .. P4</text>
<text x="345" y="240" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">data storage, port modes</text>
<line x1="430" y1="120" x2="570" y2="50" stroke="#888" stroke-width="1.5" marker-end="url(#iolarr)" marker-start="url(#iolarr)" />
<line x1="430" y1="155" x2="570" y2="125" stroke="#888" stroke-width="1.5" marker-end="url(#iolarr)" marker-start="url(#iolarr)" />
<line x1="430" y1="190" x2="570" y2="200" stroke="#888" stroke-width="1.5" marker-end="url(#iolarr)" marker-start="url(#iolarr)" />
<line x1="430" y1="225" x2="570" y2="275" stroke="#888" stroke-width="1.5" marker-end="url(#iolarr)" marker-start="url(#iolarr)" />
<text x="500" y="105" font-family="sans-serif" font-size="10" fill="#888">3-wire, up to 20 m</text>
<rect x="570" y="25" width="170" height="50" rx="6" fill="#cfe8ff" stroke="#1f4e79" />
<text x="655" y="54" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Distance sensor</text>
<rect x="570" y="100" width="170" height="50" rx="6" fill="#cfe8ff" stroke="#1f4e79" />
<text x="655" y="129" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Electric gripper</text>
<rect x="570" y="175" width="170" height="50" rx="6" fill="#cfe8ff" stroke="#1f4e79" />
<text x="655" y="204" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Valve manifold</text>
<rect x="570" y="250" width="170" height="50" rx="6" fill="#cfe8ff" stroke="#1f4e79" />
<text x="655" y="279" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">I/O hub (8 DI / 8 DO)</text>
<text x="380" y="322" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#888">IO-Link System Architecture (svg_diagram)</text>
</svg>

**Roles**

| Role | Responsibility |
| --- | --- |
| IO-Link Device | Implements the device protocol stack, parameters, process data, and events. Supports exactly one transmission rate. |
| IO-Link Master | Runs one port state machine per port, supports all three transmission rates, handles startup, validation, data storage, and event collection. |
| Fieldbus interface | Exposes port data to the controller and carries acyclic read/write requests. |
| Engineering tool | Imports IODD files, configures ports, and edits device parameters. |

### Physical Layer

**Connectors and pinout** (M12 A-coded is the most common, with M8 and M5 variants)

| Pin | Class A port (4-pin) | Class B port (5-pin) |
| --- | --- | --- |
| 1 | L+ (24 V supply) | L+ (24 V supply) |
| 2 | I/Q (optional second digital signal) | P24 (auxiliary supply for actuators) |
| 3 | L- (0 V) | L- (0 V) |
| 4 | C/Q (communication and switching line) | C/Q |
| 5 | not used | N24 (auxiliary 0 V) |

- **C/Q** carries both the IO-Link UART data and the plain switching signal. Master and device drivers are push-pull capable.
- **Class A** ports power a device from L+/L-. **Class B** ports add a separately switchable auxiliary supply for devices with high actuator power, such as valve terminals and drives.
- Typical supply is 24 V in an 18–30 V band, and master ports usually provide at least 200 mA to a device.
- **Cable limits:** length up to 20 m, capacitance up to about 3 nF per line, loop resistance up to about 6 Ω. Shielding is not required, but good practice in noisy cells.
- A Class B device connected to a Class A port, or a wrong pin mapping, can leave the device unpowered or damage it. Match the port class and cable pinout during design.

**Transmission rates**

| Mode | Baud rate | Bit time $T_{bit}$ | UART frame time ($11\,T_{bit}$) |
| --- | --- | --- | --- |
| COM1 | 4.8 kbit/s | 208.3 µs | 2.29 ms |
| COM2 | 38.4 kbit/s | 26.04 µs | 286 µs |
| COM3 | 230.4 kbit/s | 4.34 µs | 47.7 µs |

$$T_{bit} = \frac{1}{f_{baud}}$$

### Port Modes and Startup Sequence

A master port can operate in four modes: **IO-Link** (communication), **DI** (digital input), **DO** (digital output), and **Deactivated**. A device that is not yet awakened behaves as a standard switching sensor on C/Q. This is called **SIO** (standard I/O) mode, and it is why IO-Link devices can still work on a plain digital input.

```mermaid
stateDiagram-v2
    [*] --> SIO : device powered, port mode IO-Link
    SIO --> WakeUp : master sends wake-up current pulse on C/Q
    WakeUp --> Startup : device answers at a transmission rate COM1 or COM2 or COM3
    WakeUp --> SIO : no answer, retry or fall back to DI
    Startup --> PreOperate : parameter page read, identity validated
    Startup --> SIO : validation failure or communication lost
    PreOperate --> Operate : parameters written, master starts cyclic process data
    Operate --> PreOperate : master command or data storage activity
    Operate --> SIO : cable break or master fallback command
    PreOperate --> SIO : fallback
```

**Startup steps**

1. **Wake-up:** the master applies a defined current pulse on C/Q. The device switches from SIO to communication mode.
2. **Rate detection:** the master tries its supported transmission rates until the device responds. [Unverified] The search order is implementation-specific.
3. **Direct parameter page 1 read:** over the page communication channel the master reads protocol revision, cycle times, M-sequence capability, process data lengths, vendor ID, and device ID.
4. **Compatibility check (validation)**, configured per port:

| Inspection level | Meaning |
| --- | --- |
| No check | Any device is accepted |
| Type compatible | Vendor ID and device ID must match the configured device |
| Identical | Additionally, the serial number must match (V1.1 devices) |

5. **Data storage:** if enabled, the master uploads or downloads the device parameter set (see Parameter Management).
6. **Pre-operate:** acyclic parameter access and events are available, and process data is not yet valid.
7. **Operate:** cyclic process data is exchanged and flagged valid.

### Data Link: M-sequences and Timing

The master drives all communication. One **M-sequence** is a master message followed by a device response, and it recurs once per cycle.

| Field | Direction | Content |
| --- | --- | --- |
| MC (Master Control) | Master to device | Read/write bit, communication channel (process, page, diagnosis, ISDU), channel address |
| CKT (Checksum / M-sequence type) | Master to device | M-sequence type and 6-bit checksum |
| PD Out | Master to device | Output process data (optional) |
| OD | Both | On-request data, the carrier for ISDU, events, and page access |
| PD In | Device to master | Input process data (optional) |
| CKS (Checksum / Status) | Device to master | 6-bit checksum, a process data valid flag, and an **event flag** that tells the master to collect events |

M-sequence types include TYPE_0 (no process data, used at startup and for devices with only service data), TYPE_1_x, and TYPE_2_x (process data with short OD), plus variable-length forms used for larger process data. A device announces its capabilities in the M-sequence capability parameter.

**Cycle time**

The device declares a **MinCycleTime**. The master can run at that value or slower, and configures the actual cycle. The MinCycleTime byte encodes a time base and a 6-bit multiplier:

| Time base | Cycle time | Range |
| --- | --- | --- |
| 00 | $0.1\,\text{ms} \times m$ | 0.4 to 6.3 ms |
| 01 | $6.4\,\text{ms} + 0.4\,\text{ms} \times m$ | 6.4 to 31.6 ms |
| 10 | $32\,\text{ms} + 1.6\,\text{ms} \times m$ | 32 to 132.8 ms |

A lower bound for one M-sequence follows from the number of UART frames. With $m$ master frames and $d$ device frames:

$$T_{seq} \gtrsim 11\,(m + d)\,T_{bit}$$

The real value adds the device response delay (a few bit times) and inter-character gaps.

**Example**

| Case | Frames | Bits | Time at COM3 | Time at COM2 |
| --- | --- | --- | --- | --- |
| 2 B PD out, 2 B PD in, 1 B OD | $m = 5$ (MC, CKT, 2 PD, 1 OD), $d = 4$ (OD, 2 PD, CKS) | 99 | ≈ 430 µs | ≈ 2.58 ms |
| 32 B PD out, 32 B PD in, 2 B OD | $m = 36$, $d = 35$ | 781 | ≈ 3.39 ms | ≈ 20.3 ms |

[Inference] Real cycle times are somewhat longer than these lower bounds because of device response delay and gaps. Large process data sizes cost proportionally more cycle time, so size process data to what the application needs.

**ISDU transfer time**

ISDU data is tunneled through the OD bytes of consecutive cycles. With an OD length of $L_{OD}$ bytes per cycle, a request of $n_{req}$ bytes and a response of $n_{resp}$ bytes need approximately:

$$t_{ISDU} \approx \left(\left\lceil \frac{n_{req}}{L_{OD}} \right\rceil + \left\lceil \frac{n_{resp}}{L_{OD}} \right\rceil\right) T_{cycle}$$

For a read of a 32-character string (about a 5-byte request and a 35-byte response) with $L_{OD} = 1$ and $T_{cycle} = 2\,\text{ms}$, this gives roughly $(5 + 35) \times 2\,\text{ms} = 80\,\text{ms}$. [Inference] This is an estimate. Parameter-heavy operations such as full parameterization of a device take many such transfers, so plan commissioning time accordingly.

### Communication Channels and Data Types

| Channel | Use |
| --- | --- |
| Process channel | Cyclic input and output process data |
| Page channel | Direct parameters (page 1 and page 2) for identity and timing, available at any time |
| ISDU channel | Acyclic indexed parameter access |
| Diagnosis channel | Event memory access |

**Direct parameter page 1 (selected addresses)**

| Address | Content |
| --- | --- |
| 0x00 | Master command |
| 0x01 | Master cycle time |
| 0x02 | Min cycle time |
| 0x03 | M-sequence capability |
| 0x04 | Revision ID |
| 0x05 | Process data in length |
| 0x06 | Process data out length |
| 0x07–0x08 | Vendor ID (2 bytes) |
| 0x09–0x0B | Device ID (3 bytes) |
| 0x0C–0x0D | Function ID |
| 0x0F | System command |

The **vendor ID** is assigned by the IO-Link Community, and the **device ID** is assigned by the vendor. Together they identify the device type and select the matching IODD.

**Data types** used by IODD and ISDU: BooleanT, UIntegerT and IntegerT (2 to 64 bits), Float32T, StringT, OctetStringT, TimeT, TimeSpanT, plus ArrayT and RecordT composites. Numeric values are big-endian on the wire.

### Process Data

- **Process Data In** (device to master) carries measurements and status. **Process Data Out** (master to device) carries commands and setpoints.
- Lengths are announced in the page parameters. A bit in the length byte selects whether the length is expressed in bits (small sizes) or bytes, and a further bit marks SIO capability. Check the encoding for edge-case values against the specification.
- V1.1 supports up to **32 bytes** in each direction.
- Process data validity: the device sets a valid/invalid flag in every response, and the master controls output validity. Controllers must evaluate these flags.
- **Bit layout inside process data** is described by the IODD. The bit offset is counted from the **least significant bit of the last transmitted byte**. Treat the whole process data block as a big-endian integer, then shift and mask:

$$value = (PD \gg offset)\ \&\ (2^{length} - 1)$$

**Example**

A distance sensor sends 4 bytes of process data: a 16-bit distance at bit offset 16 (unit 0.1 mm), switching signal SSC1 at bit 0, and SSC2 at bit 1.

| Field | Bit offset | Bit length |
| --- | --- | --- |
| Distance | 16 | 16 |
| SSC1 | 0 | 1 |
| SSC2 | 1 | 1 |

For the wire bytes `03 E8 00 01`: distance $= \text{0x03E8} = 1000$, which is 100.0 mm at 0.1 mm resolution. SSC1 is 1 and SSC2 is 0.

**Controller-side port qualifier:** many masters add a status byte per port to the process image, often called the port qualifier information. It typically reports that the device communication is established, that a device error or event is pending, and whether the input data is valid. [Unverified] The exact bit layout is defined by the master vendor's integration profile, so check it in the master manual.

### Service Data (ISDU)

**Indexed Service Data Units** read or write parameters addressed by a 16-bit **index** and an 8-bit **subindex**.

**Standard index map (selected)**

| Index | Content |
| --- | --- |
| 0x0000 | Direct parameter page 1 |
| 0x0001 | Direct parameter page 2 |
| 0x0002 | System command |
| 0x0003 | Data storage index |
| 0x000C | Device access locks |
| 0x000D | Profile characteristic |
| 0x000E / 0x000F | Process data input / output descriptor |
| 0x0010 | Vendor name |
| 0x0011 | Vendor text |
| 0x0012 | Product name |
| 0x0013 | Product ID |
| 0x0014 | Product text |
| 0x0015 | Serial number |
| 0x0016 | Hardware revision |
| 0x0017 | Firmware revision |
| 0x0018 | Application-specific tag |
| 0x0019 | Function tag |
| 0x001A | Location tag |
| 0x0020 | Error count |
| 0x0024 | Device status |
| 0x0025 | Detailed device status |
| 0x0028 / 0x0029 | Process data input / output (current values) |
| 0x0040 and up | Vendor-specific parameters (the exact start varies per device, see IODD) |

The three **tags** are free text fields (up to 32 characters each) for plant labeling, so a replaced device or a swapped tool can be recognized by function and location.

**Device status (0x0024)**

| Value | Meaning |
| --- | --- |
| 0 | Device operating properly |
| 1 | Maintenance required |
| 2 | Out of specification |
| 3 | Functional check |
| 4 | Failure |

**ISDU request format** (simplified)

| Byte | Content |
| --- | --- |
| 0 | High nibble: I-Service code. Low nibble: total ISDU length in bytes (a value of 1 signals an extended-length byte) |
| 1 (+2) | Index (8-bit or 16-bit form) |
| next | Subindex (in the forms that carry one) |
| payload | Data (write requests) |
| last | Checksum (XOR of all ISDU bytes so the total XOR is 0) |

| I-Service | Code |
| --- | --- |
| Write request, 8-bit index | 0001 |
| Write request, 8-bit index + subindex | 0010 |
| Write request, 16-bit index + subindex | 0011 |
| Write response negative / positive | 0100 / 0101 |
| Read request, 8-bit index | 1001 |
| Read request, 8-bit index + subindex | 1010 |
| Read request, 16-bit index + subindex | 1011 |
| Read response negative / positive | 1100 / 1101 |

**Common ISDU error codes** (the negative response carries a two-byte error code)

| Code | Meaning |
| --- | --- |
| 0x8000 | Device application error, no details |
| 0x8011 | Index not available |
| 0x8012 | Subindex not available |
| 0x8023 | Access denied |
| 0x8030 | Parameter value out of range |
| 0x8033 | Parameter length overrun |
| 0x8034 | Parameter length underrun |
| 0x8035 | Function not available |
| 0x8036 | Function temporarily unavailable |
| 0x8040 | Invalid parameter set |
| 0x8041 | Inconsistent parameter set |
| 0x8082 | Application not ready |

In practice, a PLC engineer rarely builds ISDU frames. The master does that, and the controller calls a read or write function block with port, index, and subindex. The frame format above explains why transfers take several cycles and why checksum or timeout failures appear on noisy links.

### Events and Diagnostics

A device signals an event by setting the **event flag** in its response. The master then reads the device's **event memory** over the diagnosis channel and acknowledges it. The memory holds up to six events at a time. Each event has a 16-bit event code and a qualifier:

| Qualifier field | Values |
| --- | --- |
| Mode | Single shot, event appears, event disappears |
| Type | Notification, warning, error |
| Instance | Application, system, and similar sources |
| Source | Device or master |

**Selected standard event codes**

| Code | Meaning |
| --- | --- |
| 0x4210 | Device temperature over-run |
| 0x5000 | Device hardware fault |
| 0x5010 | Component malfunction |
| 0x5011 | Non-volatile memory loss |
| 0x5100 | General power supply fault |
| 0x6000 | Device software fault |
| 0x6320 | Parameter error |
| 0x7710 | Short circuit |
| 0x8C10 | Simulation active |
| 0x8C20 | Process variable range over-run |

[Unverified] Confirm exact code names and the vendor-specific ranges in the specification's event code table and in each IODD, which also contains the plain-language text for device-specific events.

**Diagnostic layers**

1. **Port level:** is the device communicating and does it match the configured type? This is reported by the master in the process image or its diagnostics.
2. **Device status (0x0024):** the four-level health indication that maps well to maintenance dashboards.
3. **Events:** detailed fault and warning information with timestamps added by the master or the controller.
4. **Error count (0x0020):** a running counter of application errors that is useful for trending.

### IODD (IO Device Description)

An IODD is an XML file (plus optional image files, usually delivered as a ZIP) that fully describes one device type:

- **Identity:** vendor ID, device ID, names, and variant information.
- **Communication profile:** protocol revision, supported baud rate, minimum cycle time, M-sequence capability, and process data lengths.
- **Device function:** parameter variables (index, subindex, data type, access rights, ranges, defaults), process data records, events, and user menus for engineering tools.
- **Texts:** all labels in an external text collection, with one primary language and optional translations.

**Example** (abridged IODD fragment)

```xml
<?xml version="1.0" encoding="UTF-8"?>
<IODevice xmlns="http://www.io-link.com/IODD/2010/10"
          xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
  <ProfileBody>
    <DeviceIdentity vendorId="9999" deviceId="1234567">
      <VendorName value="Example Sensors"/>
    </DeviceIdentity>
    <DeviceFunction>
      <VariableCollection>
        <Variable id="V_ThresholdSP1" index="60" accessRights="rw">
          <Datatype xsi:type="UIntegerT" bitLength="16"/>
          <Name textId="TN_V_ThresholdSP1"/>
        </Variable>
        <Variable id="V_OperatingHours" index="140" accessRights="ro">
          <Datatype xsi:type="UIntegerT" bitLength="32"/>
          <Name textId="TN_V_OperatingHours"/>
        </Variable>
      </VariableCollection>
      <ProcessDataCollection>
        <ProcessData id="PD_Sensor">
          <ProcessDataIn id="PI_Sensor" bitLength="32">
            <Datatype xsi:type="RecordT" bitLength="32">
              <RecordItem subindex="1" bitOffset="16">
                <SimpleDatatype xsi:type="UIntegerT" bitLength="16"/>
                <Name textId="TN_PD_Distance"/>
              </RecordItem>
              <RecordItem subindex="2" bitOffset="0">
                <SimpleDatatype xsi:type="BooleanT"/>
                <Name textId="TN_PD_SSC1"/>
              </RecordItem>
              <RecordItem subindex="3" bitOffset="1">
                <SimpleDatatype xsi:type="BooleanT"/>
                <Name textId="TN_PD_SSC2"/>
              </RecordItem>
            </Datatype>
            <Name textId="TN_PI_Sensor"/>
          </ProcessDataIn>
        </ProcessData>
      </ProcessDataCollection>
    </DeviceFunction>
  </ProfileBody>
  <ExternalTextCollection>
    <PrimaryLanguage xml:lang="en">
      <Text id="TN_V_ThresholdSP1" value="Switch point 1"/>
      <Text id="TN_V_OperatingHours" value="Operating hours"/>
      <Text id="TN_PD_Distance" value="Distance"/>
      <Text id="TN_PD_SSC1" value="SSC1"/>
      <Text id="TN_PD_SSC2" value="SSC2"/>
    </PrimaryLanguage>
  </ExternalTextCollection>
</IODevice>
```

IODD indices are written in decimal, so `index="60"` is 0x003C. The XML above is abridged: a real IODD also contains a document header, device variants, menus, events, and full text collections.

**Working with IODD files**

- Obtain the IODD from the device vendor or from the community's IODD finder database, and match it by vendor ID and device ID. Prefer the IODD revision that matches the device firmware.
- Import it into the master's configuration tool or the PLC engineering environment. Device parameters then appear with names, ranges, and units, and process data is mapped to named fields.
- Keep IODD files under version control with the project, because the engineering result depends on the exact file version.
- Validate IODD files against the IODD XML schema before use.

### Master Integration into the Controller

**Integration pattern**

1. **Hardware and network:** connect the master to the fieldbus, assign the master its network identity, and wire devices by port with the correct port class.
2. **Master configuration:** import the master's own device description (for example a GSD, EDS, or ESI file, depending on the fieldbus) so the controller sees the port modules.
3. **Port configuration:** for every port, select IO-Link mode, the expected device type from the IODD, the validation level, the process data length, and the data storage mode.
4. **Process data mapping:** the input and output bytes of each port appear in the controller's process image. Create a typed structure that mirrors the IODD record, and decode it with shift and mask logic.
5. **Acyclic access:** use the vendor's function blocks or the integration profile's read/write services to access ISDU parameters with port, index, and subindex.
6. **Diagnostics:** subscribe to master and port diagnostics, and read events and device status.

**Cyclic versus acyclic usage**

| Data | Path | Typical use |
| --- | --- | --- |
| Measurements, states, commands | Process image (cyclic) | Control logic, interlocks |
| Setpoints, recipes, identification | ISDU read/write (acyclic) | Parameterization, tool changes, maintenance |
| Faults, warnings | Events and device status | Alarming, maintenance workflow |

**Example** (Structured Text sketch; the function block names are placeholders for a vendor library)



```
(* Parameterize the gripper on port 3 after the device is connected and validated *)
IF portQualifier.DevCom AND NOT cfgDone THEN
    fbWrite(Execute := TRUE, Port := 3, Index := 16#0040, Subindex := 0,
            Length := 2, Data := gripForce);
    IF fbWrite.Done THEN
        cfgDone := TRUE;
    ELSIF fbWrite.Error THEN
        alarmCode := fbWrite.ErrorCode;    (* for example 16#8030 out of range *)
    END_IF;
END_IF;
IF NOT portQualifier.DevCom THEN
    cfgDone := FALSE;                      (* reconfigure after reconnect *)
END_IF;
```

**Commissioning checklist**

| Step | Check |
| --- | --- |
| Wiring | Correct port class, no pin swaps, cable ≤ 20 m, supply voltage within range at the device |
| Port mode | IO-Link mode (not DI), correct inspection level |
| Identity | Vendor ID and device ID match the IODD in use |
| Cycle time | Master cycle time is at least the device MinCycleTime |
| Process data | Length and byte order match the IODD, valid flag is evaluated |
| Parameters | Applied by data storage or by a startup sequence, and read back |
| Diagnostics | Events and device status reach the HMI or alarm system |
| Replacement | Swap test: replace a device with an identical type and confirm automatic parameter restore |

### Parameter Management

**Data storage** keeps a copy of the device's parameter set in the master, up to 2048 bytes in V1.1. The master can upload the set from the device and later download it to a replacement device.

| Mode | Behavior |
| --- | --- |
| Disabled | The master neither uploads nor downloads |
| Backup and restore | Upload on change, download when a new device with the same identity is detected |
| Restore only | Download to a replacement device, no upload |

- Replacement works when the new device matches the configured identity. Because a user can also change settings locally on the device, a device can flag a parameter change so the master uploads again.
- The master stores one parameter set per port. Systems that swap different device types on one port (such as tool changers) should manage parameter recipes in the controller instead of relying on a single stored set.
- **Device Access Locks (index 0x000C)** can block parameter writes, data storage, local parameterization, or the local user interface. Use them to protect a validated configuration.
- **Application-specific tag:** write a unique identification to the device so asset tracking survives replacement.

### Profiles and Special Services

- **Smart Sensor Profile:** standardizes process data structure and measurement data channels so that similar sensors from different vendors have the same data layout, plus a standardized teach interface.
- **Firmware Update profile:** transfers firmware images to devices through the IO-Link link, using the BLOB mechanism.
- **BLOB transfer:** a standardized service for moving large binary objects, such as firmware, calibration data, or images, to and from the device.
- **Device identification profile:** common identification parameters for consistent asset information.

[Unverified] Profile support depends on the device and the master. Check the IODD (profile characteristic index 0x000D) and master documentation.

### Software Examples

**Parse an IODD and decode process data**

This script reads the abridged IODD from the previous section (saved as `device.iodd.xml`), lists parameters, and decodes a process data sample using the bit layout in the file.

```python
import xml.etree.ElementTree as ET

NS = {"io": "http://www.io-link.com/IODD/2010/10"}
XSI_TYPE = "{http://www.w3.org/2001/XMLSchema-instance}type"

root = ET.parse("device.iodd.xml").getroot()
texts = {t.get("id"): t.get("value")
         for t in root.iterfind(".//io:ExternalTextCollection//io:Text", NS)}

ident = root.find(".//io:DeviceIdentity", NS)
print(f"Vendor {ident.get('vendorId')}, Device {ident.get('deviceId')}")

for v in root.iterfind(".//io:VariableCollection/io:Variable", NS):
    dt = v.find("io:Datatype", NS)
    idx = int(v.get("index"))
    print(f"V index {idx} (0x{idx:04X}) {v.get('id')} {v.get('accessRights')} "
          f"{dt.get(XSI_TYPE)}/{dt.get('bitLength')}")

fields = []
for ri in root.iterfind(".//io:ProcessDataIn/io:Datatype/io:RecordItem", NS):
    sd = ri.find("io:SimpleDatatype", NS)
    name = texts[ri.find("io:Name", NS).get("textId")]
    fields.append((name, int(ri.get("bitOffset")), int(sd.get("bitLength", "1"))))

def decode_pd(pd: bytes, fields):
    raw = int.from_bytes(pd, "big")   # IO-Link numerics are big-endian
    return {n: (raw >> off) & ((1 << ln) - 1) for n, off, ln in fields}

print(decode_pd(bytes.fromhex("03E80001"), fields))
```

**Output**



```
Vendor 9999, Device 1234567
V index 60 (0x003C) V_ThresholdSP1 rw UIntegerT/16
V index 140 (0x008C) V_OperatingHours ro UIntegerT/32
{'Distance': 1000, 'SSC1': 1, 'SSC2': 0}
```

Signed values need two's complement conversion after extraction, and scaling (gradient and offset) comes from the IODD's data type or from the profile definition.

**Build an ISDU read request and its checksum**

```python
def isdu_read_request(index: int, subindex: int = 0) -> bytes:
    # I-Service 0b1011 (read, 16-bit index + subindex), length 5 bytes -> 0xB5
    frame = bytearray([0xB5, index >> 8, index & 0xFF, subindex, 0x00])
    chk = 0
    for b in frame:
        chk ^= b
    frame[-1] = chk          # XOR of all bytes is now 0
    return bytes(frame)

print(isdu_read_request(0x0010).hex(" "))   # vendor name
print(isdu_read_request(0x0024).hex(" "))   # device status
```

**Output**



```
b5 00 10 00 a5
b5 00 24 00 91
```

[Unverified] The extended-length form used for ISDUs longer than 15 bytes and the segmentation of the frame into OD bytes are not shown here. Use the master's service interface for real transfers.

**Health summary from device status**

```python
STATUS = {0: "OK", 1: "Maintenance required", 2: "Out of specification",
          3: "Functional check", 4: "Failure"}

def summarize(port: int, status_value: int, events: list[int]) -> dict:
    return {
        "port": port,
        "status": STATUS.get(status_value, "Unknown"),
        "events": [f"0x{e:04X}" for e in events],
        "alarm": status_value >= 2,
    }

print(summarize(3, 1, [0x4210]))
```

**Output**



```
{'port': 3, 'status': 'Maintenance required', 'events': ['0x4210'], 'alarm': False}
```

### Robotics and Automation Integration

- **Tool-side wiring reduction:** a master mounted on the robot arm connects grippers, part-presence sensors, and valve manifolds by short single cables, and one fieldbus cable runs back to the controller. A tool changer needs fewer contacts because the tool devices share the master's power and data lines per port.
- **Tool identification and recipes:** after a tool change, the controller reads vendor ID, device ID, and the identification tags to confirm which tool is mounted, compares them with the expected tool table, and downloads the matching parameter recipe by ISDU. Configure port validation to the "type compatible" level or lower on ports that host interchangeable tools.
- **Grippers:** commands (open, close, force, speed) travel as process data out, and state (position, part detected, error) as process data in. Setpoint tables and calibration use ISDU. IO-Link cycle times are typically in the millisecond range, so use them for gripper commands and states, and keep motion loops on a dedicated real-time drive network.
- **I/O hubs:** simple digital sensors and actuators connect to an IO-Link hub that presents all of its channels as process data of a single port.
- **Condition monitoring:** many devices publish operating hours, temperature, switching cycles, and diagnostic counters through ISDU. Poll these at a low rate and trend them, for example to schedule gripper maintenance by cycle count.
- **Format changeover:** changing product formats on a machine often means changing sensor parameters. Store recipes in the controller and apply them by ISDU, then verify by read-back.
- **Safety:** standard IO-Link transmits no safety-rated data. Safety functions use certified safety devices and a safety protocol or separate safety wiring.

### Industry 4.0 Northbound Integration

Refresher: **OPC UA** is a client/server protocol with a typed information model, and **MQTT** is a publish/subscribe protocol where devices publish messages to topics on a broker. Both are commonly used to move machine data to analytics systems.

```mermaid
flowchart LR
    DEV["IO-Link devices"] -->|"IO-Link point-to-point"| MST["IO-Link Master"]
    MST -->|"fieldbus process image"| PLC["PLC or robot controller"]
    MST -->|"REST, OPC UA, or MQTT interface of the master"| EDGE["Edge gateway"]
    PLC -->|"OPC UA server"| EDGE
    IODD["IODD library"] --> EDGE
    EDGE -->|"named tags with units, quality, timestamp"| BRK["MQTT broker or OPC UA aggregation"]
    BRK --> CLOUD["Historian, analytics, MES"]
```

- **Dual path:** the controller reads process data for control. A separate path (the master's own network services) reads diagnostics and condition data without loading the controller. Many modern masters offer a REST-style or JSON interface, and some offer OPC UA or MQTT. [Unverified] Interfaces and their feature sets differ per vendor and firmware.
- **Semantic layer:** IO-Link provides identity and typed data, and the IODD supplies names and units. An edge service can use the IODD to turn raw bytes into named, scaled values with quality and timestamp, and publish them in a uniform information model.
- **Data hygiene:** decouple the publishing rate from the IO-Link cycle, attach timestamps at read time, and flag stale or invalid process data instead of publishing the last value silently.
- **Remote parameterization:** if the master allows acyclic access from the edge, restrict write access to authorized services and log every parameter write.

### Safety and Wireless Variants

- **IO-Link Safety:** extends the protocol with a safety layer over the same cable and a black-channel principle, so that safety devices (for example light curtains and e-stop devices) can communicate with a safety-capable master. It requires safety-certified masters and devices, and the safety integrity of a function is determined by the whole safety chain. [Unverified] Verify the achievable safety level in the device's certificate and manual.
- **IO-Link Wireless:** a 2.4 GHz variant for moving or rotating parts and for tool changing without contacts. It uses a wireless master with tracks, with deterministic cycle times in the low-millisecond range. [Unverified] Typical figures such as a 5 ms cycle and the maximum number of devices per master depend on the specification version and product.

### Security Considerations

- IO-Link has **no authentication, encryption, or integrity protection beyond the checksum**. Anyone with physical access to the cable or a master port can read and write parameters.
- The attack surface is mainly the **master**: its fieldbus interface, its web interface, and its REST, OPC UA, or MQTT services. Change default credentials, disable unused services, restrict management access to a management VLAN, and keep master firmware current.
- Use **device access locks** to prevent unauthorized local or remote parameter changes, and verify that locks are still active after device replacement.
- Place masters in a segmented operational technology network behind a firewall, and allow only the required controller and edge addresses.
- Treat IODD files and firmware images as supply-chain inputs: obtain them from the vendor and keep checksums.

### Testing and Troubleshooting

**Tools:** the master's diagnostic page, vendor port configuration tools, IO-Link USB masters for bench work, and an IODD-aware parameter tool. Use a USB master to configure a device before installation and to export its parameter set.

**Automated and acceptance tests**

- Boundary and invalid parameter writes (expect 0x8030-class errors), read-only writes (expect access denied), and unknown indices.
- Device swap: replace with a same-type device and confirm automatic restore, then with a wrong type and confirm the validation fault.
- Cable disconnect and reconnect during operation: confirm the port qualifier drops, the process data is flagged invalid, and the application recovers.
- Power cycle of master and device in both orders.
- Event generation: force a fault (for example a temperature or short-circuit condition) and confirm the event reaches the HMI.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Port left in DI mode | Device works as a switch but no IO-Link data | Set the port to IO-Link mode |
| Wrong IODD or revision | Process data fields decoded incorrectly | Match vendor ID, device ID, and firmware revision to the IODD |
| Validation level too strict | Replacement device rejected | Use the type-compatible level unless serial-number tracking is required |
| Process data read as little-endian | Distance or counter values look scrambled | Treat IO-Link numerics as big-endian and apply the IODD bit offsets |
| Ignoring the valid flag | Stale or invalid values used by control logic | Evaluate the port qualifier and process data valid flag |
| Master cycle time below MinCycleTime | Device does not start or drops out | Configure a cycle time at or above the device minimum |
| Cable longer than 20 m or poor cable | Checksum errors, sporadic communication loss | Shorten the run, use quality cable, add shielding in noisy areas |
| Class B device on Class A port | Actuators dead or device unpowered | Use a Class B port and the 5-pin cable |
| C/Q overloaded or supply sag | Device resets, repeated startups | Check supply voltage at the device and the combined load on the port |
| ISDU access inside tight control loop | Long delays and blocked function blocks | Use process data for fast values and ISDU only for configuration and slow diagnostics |
| Repeating parameter writes cyclically | Wear of non-volatile memory, bus load | Write on change only and verify by read-back |
| One stored parameter set for swapped tool types | Wrong settings after tool change | Manage per-tool recipes in the controller |
| Master and device event flood | Alarm overload | Filter by event type and mode, and map only actionable events to alarms |
| Unprotected master network access | Unauthorized parameter changes | Segment the network, harden the master, and use access locks |

**Conclusion**

IO-Link turns the last meter of a machine, the connection to small sensors and actuators, into a digital, self-describing, and remotely configurable link while keeping the economical 3-wire cable. A robust integration combines correct physical wiring and port configuration, process data decoding driven by the IODD, acyclic parameter handling through the master's services, device validation with data storage for fast replacement, and event and device status evaluation for diagnostics. Additional layers such as tool recipes in the controller and an edge pipeline that turns IODD-described data into named tags extend the same devices into maintenance and analytics use cases. Because the protocol has no built-in security, protect the master and its network services, and keep safety functions on certified safety mechanisms.

**Related Topics**

- IODD authoring and schema validation
- IO-Link Safety system architecture and certification
- IO-Link Wireless master and track planning
- Smart Sensor Profile, BLOB transfer, and firmware update over IO-Link
- Fieldbus integration of IO-Link masters (PROFINET, EtherNet/IP, EtherCAT, Modbus TCP)
- OPC UA information models and MQTT payload design for device data
- Tool changer design and automatic tool recognition in robot cells
- Condition monitoring and predictive maintenance with device diagnostics
- Industrial network segmentation and hardening of field-level gateways