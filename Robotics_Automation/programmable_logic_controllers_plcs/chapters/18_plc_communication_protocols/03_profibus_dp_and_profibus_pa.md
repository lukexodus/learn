## Profibus DP and Profibus PA


### Overview

**PROFIBUS** (Process Field Bus) is a serial fieldbus standard defined in IEC 61158 and IEC 61784-1 (CPF 3/1 and 3/2). It connects PLCs and controllers to distributed field devices such as remote I/O, drives, sensors, and process instruments. Two application profiles dominate industrial use:

- **PROFIBUS DP (Decentralized Peripherals):** High-speed cyclic communication between a controller and distributed I/O or drives, mainly in factory automation.
- **PROFIBUS PA (Process Automation):** Communication with process instruments (transmitters, valves, analyzers) using the same protocol as DP, but with a physical layer (MBP) that supplies power over the bus and supports intrinsic safety for hazardous areas.

Both share one protocol stack, so a single control system can address DP and PA devices through a segment coupler or link.

**Key Points**

- PROFIBUS is a master/slave (with token passing among masters) fieldbus.
- DP and PA use the same data link and application-layer concepts; they differ mainly in the physical layer and device profiles.
- PA segments connect to a DP network through a **segment coupler** or **DP/PA link**.
- PROFIBUS is a mature technology; new installations often use PROFINET, but PROFIBUS remains widely installed and supported.

### Protocol Stack (ISO/OSI Mapping)

PROFIBUS uses a reduced OSI model with Layers 1, 2, and 7 (the user layer sits on top).

| OSI Layer | PROFIBUS Element | Description |
| --- | --- | --- |
| 7 (Application) | DP-V0, DP-V1, DP-V2 | Cyclic and acyclic services; diagnostics |
| 2 (Data Link) | FDL (Fieldbus Data Link) | Telegram formats, token passing, master/slave access control |
| 1 (Physical) | RS-485, MBP, fiber optic | Transmission technology |
| User Layer | Profiles (PA Profile, PROFIdrive, PROFIsafe) | Device behavior and parameter definitions |

```mermaid
flowchart TD
    A[User Layer: Device Profiles, GSD, PROFIsafe] --> B[Layer 7: DP-V0 / DP-V1 / DP-V2]
    B --> C[Layer 2: FDL - Token Passing and Master/Slave]
    C --> D1[Layer 1: RS-485]
    C --> D2[Layer 1: MBP - IEC 61158-2]
    C --> D3[Layer 1: Fiber Optic]
```

### PROFIBUS DP

#### Version Levels

| Version | Capabilities |
| --- | --- |
| **DP-V0** | Cyclic data exchange, station/module/channel diagnostics |
| **DP-V1** | Adds acyclic read/write (parameterization, calibration), alarm handling |
| **DP-V2** | Adds isochronous mode, slave-to-slave communication (publisher/subscriber), clock synchronization, upload/download |

#### Bus Access Method

PROFIBUS uses a hybrid method:

1. **Token passing** among master stations forms a logical token ring. A master holding the token may communicate for a limited time (governed by the target token rotation time, $T_{TR}$).
2. **Master/slave polling:** While holding the token, a master polls its assigned slaves.

**Master classes:**

- **Class 1 Master (DPM1):** The PLC or controller performing cyclic exchange with slaves.
- **Class 2 Master (DPM2):** Engineering or diagnostic tools (configuration, commissioning, monitoring).
- **Slaves:** Passive devices (I/O blocks, drives, valves) that respond only when addressed.

Up to **126 addresses** (0–125) are available on a network, with a maximum of **32 stations per segment** without repeaters. Address 126 is reserved for commissioning (default for new devices), and 127 is broadcast.

#### Physical Layer: RS-485

| Parameter | Value |
| --- | --- |
| Medium | Shielded twisted pair (Cable Type A recommended) |
| Topology | Linear bus with terminated ends (no long stubs) |
| Baud rates | 9.6 kbit/s to 12 Mbit/s |
| Connector | 9-pin D-sub (typical), M12 in field-mounted variants |
| Termination | Active termination at both ends of each segment |

**Maximum segment length by baud rate (Cable Type A, typical):**

| Baud Rate | Max Segment Length |
| --- | --- |
| 9.6 – 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3 – 12 Mbit/s | 100 m |

Repeaters extend the network (up to 9 repeaters is a commonly cited limit; verify against device vendor documentation), and each repeater adds delay and counts toward the station limit of its segments.

**Wiring pin assignments (9-pin D-sub, typical):**

| Pin | Signal | Function |
| --- | --- | --- |
| 3 | RxD/TxD-P | Data line B (positive) |
| 5 | DGND | Data ground |
| 6 | VP | +5 V supply for termination |
| 8 | RxD/TxD-N | Data line A (negative) |

**Example: Termination and cabling checklist**

```text
1. Terminate ONLY the first and last physical devices on each segment.
2. Ensure the termination power (VP/DGND) is live while terminated devices are on the bus.
3. Keep stubs off the trunk (no T-taps); use bus connectors with in/out ports.
4. Ground the cable shield at both ends via large-area connections.
5. Separate PROFIBUS cable from power cables (recommended >= 20 cm parallel-run separation; follow installation guidelines).
```

#### Cyclic Data Exchange (DP-V0)

The Class 1 master cyclically sends output data to each slave and receives input data in the response.

```mermaid
sequenceDiagram
    participant M as Class 1 Master (PLC)
    participant S1 as Slave 1
    participant S2 as Slave 2
    loop Each bus cycle
        M->>S1: Output data
        S1-->>M: Input data + diagnostics flag
        M->>S2: Output data
        S2-->>M: Input data + diagnostics flag
    end
```

**Estimated bus cycle time** (rough approximation; actual values depend on telegram overhead, idle times, and configuration):

$$T_{cycle} \approx \sum_{i=1}^{n} \left( T_{req,i} + T_{resp,i} + T_{idle} \right)$$

where $n$ is the number of slaves, $T_{req,i}$ and $T_{resp,i}$ are the transmission times of the request and response telegrams, and $T_{idle}$ is the protocol idle/turnaround time. Use vendor configuration tools (e.g., bus-time calculators) for accurate figures.

#### Startup Sequence

1. **Parameterization:** The master sends a Set_Prm telegram (watchdog, ident number, station status, user parameters).
2. **Configuration:** The master sends Chk_Cfg with the expected I/O module structure.
3. **Diagnostics check:** The master reads Slave_Diag to confirm readiness.
4. **Data exchange:** Cyclic Data_Exchange begins.

If the configured module structure does not match the actual slave, the slave reports a configuration fault in its diagnostics.

#### GSD Files

A **GSD (General Station Description)** file is a text file supplied by the device vendor. It describes device identity (ident number), supported baud rates, available modules, I/O sizes, and parameters. Engineering tools import GSD files to build the hardware configuration.

**Example: Simplified GSD excerpt**

```text
#Profibus_DP
GSD_Revision      = 5
Vendor_Name       = "Example Vendor"
Model_Name        = "ET-16DI/16DO"
Ident_Number      = 0x1234
Protocol_Ident    = 0
Station_Type      = 0
9.6_supp          = 1
12M_supp          = 1
Max_Diag_Data_Len = 12

Module = "16 DI" 0x10
EndModule
Module = "16 DO" 0x20
EndModule
```

The Ident_Number above is illustrative only; real ones are assigned by PROFIBUS & PROFINET International (PI).

#### Diagnostics

DP provides three levels of diagnostics:

- **Station-related:** The device is not ready, has a configuration fault, or has lost parameters.
- **Module-related:** A specific module in a modular slave reports a fault.
- **Channel-related:** A specific channel reports a fault such as short circuit, wire break, or overrange.

In a PLC program, diagnostics are typically accessed through system function blocks or organization blocks (e.g., Siemens OB82 diagnostic interrupt, OB86 rack failure). Exact names vary by PLC vendor.

### PROFIBUS PA

#### Purpose and Characteristics

PROFIBUS PA extends DP into process industries (chemical, oil and gas, pharmaceutical). It uses the **MBP (Manchester Coded, Bus Powered)** physical layer defined in IEC 61158-2, the same transmission technology used by FOUNDATION Fieldbus H1.

| Parameter | Value |
| --- | --- |
| Transmission rate | 31.25 kbit/s (fixed) |
| Encoding | Manchester II, bus powered |
| Medium | Shielded twisted pair (Type A preferred) |
| Topology | Line, tree, or star (with spurs) |
| Max segment length | 1900 m (without repeaters; depends on cable and power) |
| Devices per segment | Up to 32 (fewer in hazardous areas, per power budget) |
| Power | Supplied over the bus (non-intrinsically safe up to about 1 A at 9–32 V system; intrinsically safe limited by barrier/FISCO) |

#### Intrinsic Safety: FISCO and Entity

For explosive atmospheres, PA supports:

- **Entity concept:** Each device and barrier is analyzed with individual parameters ($U_o$, $I_o$, $P_o$, $C_i$, $L_i$).
- **FISCO (Fieldbus Intrinsically Safe Concept):** A simplified model with predefined limits, allowing devices from different vendors to be combined without individual calculation, at the cost of fewer devices per segment.

A typical current budget check for a segment is:

$$I_{coupler} \geq \sum_{i=1}^{n} I_{device,i} + I_{FDE}$$

where $I_{coupler}$ is the current the segment coupler can supply, $I_{device,i}$ is the quiescent current of device $i$, and $I_{FDE}$ is the fault disconnection electronics current (typically about 9 mA per segment in IS designs, as commonly specified). In addition, voltage drop across the cable must leave each device with at least its minimum operating voltage (typically 9 V).

**Example: Segment current budget**

```text
Coupler output (Ex ia, FISCO):   ~110 mA (illustrative)
Devices:  4 x pressure transmitters @ 12 mA = 48 mA
          2 x temperature transmitters @ 12 mA = 24 mA
          1 x valve positioner @ 15 mA = 15 mA
Total device current                             = 87 mA
FDE allowance (9 mA)                             = 9 mA
Required                                         = 96 mA  <= 110 mA -> OK
```

Values are illustrative; use datasheet figures for real designs.

#### Coupling PA to DP

Because PA runs at 31.25 kbit/s and DP at up to 12 Mbit/s, a device is required to bridge them:

- **Segment coupler:** A transparent physical-layer converter, typically used when the DP baud rate is limited (commonly up to 93.75 kbit/s). The PA devices appear as direct DP slaves with their own addresses.
- **DP/PA Link (gateway):** A DP slave on the fast DP side and a master on the PA side. It decouples the speeds, allowing DP at up to 12 Mbit/s, and presents the PA devices as a set of modules under the link's address.

```mermaid
flowchart LR
    PLC[PLC / Class 1 Master] -- DP RS-485 up to 12 Mbit/s --> LINK[DP/PA Link or Segment Coupler]
    LINK -- PA MBP 31.25 kbit/s --> T1[Pressure Transmitter]
    LINK -- PA MBP 31.25 kbit/s --> T2[Temperature Transmitter]
    LINK -- PA MBP 31.25 kbit/s --> V1[Valve Positioner]
    ENG[Class 2 Master / Engineering Tool] -- DP --> PLC
```

#### PA Device Profile

The **PA Profile** (currently version 3.02 at the time of common documentation; verify the current release with PI) standardizes device function blocks so instruments from different vendors are interchangeable at the functional level:

- **Physical Block:** Device identity, hardware status.
- **Transducer Block:** Sensor or actuator specifics (linearization, calibration).
- **Function Blocks:** Standardized data (e.g., Analog Input, Analog Output, Discrete Input/Output, Totalizer).

Process values are transmitted as a 5-byte structure: a 4-byte IEEE 754 floating-point value followed by a 1-byte **status** byte.

**Status byte quality (simplified):**

| Quality | Meaning |
| --- | --- |
| Bad | Value not usable (sensor failure, out of service) |
| Uncertain | Value usable with caution (e.g., substitute value, sensor conversion not accurate) |
| Good | Value valid |

#### Acyclic Services (DP-V1) in PA

Configuration and calibration of PA devices are performed with acyclic **Read/Write** services, typically through tools using **FDT/DTM** or **EDD** technology, or with **PDM** (Process Device Manager) style packages. This allows parameter changes during operation without interrupting cyclic data.

### Comparison: DP vs PA

| Feature | PROFIBUS DP | PROFIBUS PA |
| --- | --- | --- |
| Typical application | Factory automation | Process automation |
| Physical layer | RS-485 | MBP (IEC 61158-2) |
| Speed | 9.6 kbit/s – 12 Mbit/s | 31.25 kbit/s |
| Bus power | No | Yes |
| Hazardous area | Via special isolators or fiber (limited) | Intrinsic safety (FISCO/Entity) |
| Data format | Vendor/profile-specific bytes | Standardized float + status |
| Topology | Linear | Line, tree, star |
| Devices | I/O, drives, HMIs | Transmitters, valves, analyzers |

### PLC Integration Example

**Example: Configuring a DP slave in a typical PLC engineering environment (generic workflow)**

1. Import the slave GSD file into the hardware catalog.
2. Add a PROFIBUS DP master system to the PLC's DP interface.
3. Drag the slave onto the master system and assign a unique station address (matching the address set on the device DIP switches or via software).
4. Configure modules (e.g., 16 DI, 16 DO) and note the process image addresses assigned.
5. Set the baud rate identically on the master and confirm it is supported by all slaves.
6. Download the hardware configuration to the PLC.

**Example: Reading a PA analog input in structured text**

Pseudocode showing extraction of the 5-byte PA value (byte order and access method depend on the PLC platform):

```iecst
// Inputs mapped from a PA Analog Input module (5 bytes)
// PA_IN_RAW : ARRAY[0..4] OF BYTE  (bytes 0..3 = REAL, byte 4 = status)

VAR
    PA_IN_RAW  : ARRAY[0..4] OF BYTE;
    PressureBar : REAL;
    StatusByte  : BYTE;
    QualityGood : BOOL;
END_VAR

// Reassemble the big-endian IEEE 754 float (platform-specific helper shown)
PressureBar := BYTES_TO_REAL_BE(PA_IN_RAW[0], PA_IN_RAW[1], PA_IN_RAW[2], PA_IN_RAW[3]);
StatusByte  := PA_IN_RAW[4];

// Quality bits are the top two bits (Good when 0b10 or 0b11 per the PA profile status coding)
QualityGood := (SHR(StatusByte, 6) >= 2);

IF QualityGood THEN
    // Use PressureBar in control logic
ELSE
    // Fall back to safe value / raise alarm
END_IF;
```

`BYTES_TO_REAL_BE` is a placeholder helper, not a standard IEC 61131-3 function. Many platforms provide direct mapping of PA modules to REAL tags; check the specific PLC documentation. The quality-bit interpretation should be verified against the PA Profile status coding for the device in use.

### Installation, Commissioning, and Troubleshooting

#### Best Practices

- Use certified PROFIBUS cable and connectors; avoid mixing cable types.
- Do not exceed segment length limits for the chosen baud rate.
- Verify termination at both ends and that terminated nodes are powered.
- Use unique addresses; avoid duplicates.
- For PA, calculate the power budget, voltage drop, and (in hazardous areas) verify FISCO/Entity compliance.
- Document the topology and address plan.

#### Common Faults

| Symptom | Likely Causes |
| --- | --- |
| Slave not found on the bus | Wrong address, wrong baud rate, missing termination, swapped A/B lines |
| Intermittent communication errors | Poor shielding/grounding, EMI, reflections from stubs, excessive cable length |
| Configuration fault (diagnostic) | GSD/module mismatch, incorrect ident number |
| Cyclic data stops on PA segment | Insufficient power, short circuit, coupler overload, missing termination |
| Master shows "bus fault" | Cable break, short, or failed repeater |

#### Diagnostic Tools

- **Bus analyzers/protocol testers** to view telegrams and signal quality.
- **Oscilloscope-based tools** to inspect waveform amplitude and distortion.
- **Handheld PA testers** to measure segment voltage, current, and signal level (PA signal amplitude is typically about 0.75–1 V peak-to-peak; check device specifications).
- **PLC diagnostic buffers and engineering software** for station-level errors.

Behavior and limits can vary by vendor, cable quality, and installation conditions; always consult the manufacturer and PI installation guidelines.

### Related Standards and Safety

- **PROFIsafe:** A safety profile that transmits safety-related data over the same PROFIBUS network using a "black channel" approach, with additional CRC, consecutive numbering, and watchdog time to meet SIL 3 / PL e requirements (per IEC 61508).
- **PROFIdrive:** A drive profile for variable-speed drives over DP, including position control and speed setpoints.
- **IEC 61158 / IEC 61784-1:** International standards defining the protocol and profiles.

### Conclusion

PROFIBUS DP and PA provide a unified, standardized fieldbus family: DP delivers fast cyclic I/O and drive communication in discrete manufacturing, while PA brings bus-powered, intrinsically safe digital communication to process instrumentation. Understanding addressing, physical layer limits, GSD-based configuration, and PA power budgeting is essential for reliable design and maintenance of PROFIBUS-based PLC systems.

**Related Topics**

- PROFINET IO and migration strategies from PROFIBUS
- PROFIsafe and functional safety networks
- PROFIdrive drive communication
- FDT/DTM and EDD device integration
- FOUNDATION Fieldbus H1 vs PROFIBUS PA
- Modbus RTU/TCP and EtherNet/IP comparison
- Fieldbus cabling, grounding, and EMC practices
- APL (Advanced Physical Layer) and Ethernet-based process instrumentation