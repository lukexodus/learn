## IO Link grippers and device parametrization


### Overview and Scope

**IO-Link** (standardized as IEC 61131-9, the Single-drop digital communication interface for small sensors and actuators, SDCI) is a point-to-point serial communication protocol that connects a field device to a port on an **IO-Link master**. An **IO-Link gripper** is a pneumatic or electric gripper (or a gripper-mounted sensor or valve) that implements an IO-Link device interface. It exchanges cyclic **process data** (commands, position, status), acyclic **parameter data** (configuration, identification, diagnostics), and **events** with the master through a standard 3-wire or 5-wire unshielded cable.

**Device parametrization** is the act of reading and writing the device's configuration through that interface: stroke limits, force levels, speeds, finger offsets, recipes, switching points, and diagnostic thresholds. Parametrization is described to engineering tools by an **IODD** (IO Device Description) file, and it can be stored in the master so a replaced gripper is configured automatically.

This reference covers:

- IO-Link system architecture and the physical layer
- Communication modes, data types, and the on-request data model
- Gripper-specific process data and parameter structures
- IODD files and engineering workflow
- Parametrization methods (offline, online, teach-in, recipe-based, program-controlled)
- Data storage and automatic device replacement
- Power, wiring, and timing analysis
- Integration with PLCs and robots
- Diagnostics, events, safety, cybersecurity, commissioning, and failure modes

Product behavior and parameter layouts differ by manufacturer, so every index, subindex, and bit assignment in this reference is illustrative unless stated otherwise. Always use the IODD and datasheet of the specific device.

### Core Terminology

| Term | Meaning |
| --- | --- |
| IO-Link master | Gateway with one or more ports; communicates with IO-Link devices and connects upstream to a PLC or fieldbus. |
| IO-Link device | The gripper (or sensor or valve) that implements the IO-Link device protocol. |
| Port | Master connector that supports SIO and COM modes. |
| SIO mode | Standard I/O mode; the pin behaves as a plain digital input or output. |
| COM mode | Communication mode (COM1, COM2, COM3), in which the port exchanges serial data with the device. |
| Process data (PD) | Cyclic data exchanged every master cycle (control word, setpoints, status, measured values). |
| On-request data (OD) | Acyclic data (parameters, identification, diagnostics) exchanged on demand. |
| ISDU | Indexed Service Data Unit; the service used to read and write parameters by index and subindex. |
| Event | Device-initiated message (warning, error, notification) reported to the master. |
| IODD | XML description of an IO-Link device: parameters, process data layout, texts, and images. |
| Vendor ID / Device ID | Numbers that identify the manufacturer and the device type. |
| Data storage (DS) | Function that saves the parameter set of a device in the master for automatic restoration. |
| Cycle time | Period of the process data exchange on a port. |
| Port Class A / Class B | Port types differing in power capability; Class B has additional supply lines for actuators. |
| Teach-in | Setting a parameter by physically placing the device in a state and issuing a teach command. |
| Recipe | A stored set of position, speed, and force values selected by number. |

### Why IO-Link for Grippers

1. **Fewer wires**: one standard cable replaces separate sensor, valve, and diagnostic wires, which reduces flex fatigue at the robot wrist.
2. **Remote parametrization**: stroke, force, and switching points are set from software, so there are no mechanical adjustments at changeover.
3. **Richer data**: continuous position, part width, temperature, and cycle counters reach the PLC.
4. **Device replacement**: a replacement gripper receives the stored parameter set automatically, which shortens downtime.
5. **Standardization**: one interface and one master family covers many gripper and sensor types across vendors.
6. **Diagnostics**: events and counters support predictive maintenance.
7. **Reduced engineering**: IODD import gives named parameters instead of raw register maps.

### System Architecture

```mermaid
flowchart LR
    A["PLC / robot controller"] <-->|"Fieldbus: PROFINET / EtherNet/IP / EtherCAT"| B["IO-Link master"]
    B <-->|"Port 1: 3/5-wire, up to 20 m"| C["IO-Link gripper"]
    B <-->|"Port 2"| D["IO-Link position sensor"]
    B <-->|"Port 3"| E["IO-Link valve terminal"]
    F["Engineering tool + IODD"] -.->|"Parameters via master"| B
    B -.->|"Data storage backup"| G["Parameter set in master"]
```

Each port connects exactly one device (point-to-point). The master converts between the IO-Link frame protocol and the upstream fieldbus, mapping process data into the PLC's process image and exposing acyclic services (ISDU) through the fieldbus's acyclic channel or through a function block or web interface.

### Physical and Link Layer

| Aspect | IO-Link specification (typical) |
| --- | --- |
| Cable | Standard unshielded 3-wire (L+, L−, C/Q) or 5-wire (adds I/Q and an extra supply) |
| Maximum length | 20 m |
| Connectors | M5, M8, M12 (A-coded is common) |
| Signal level | 24 V DC logic on the C/Q line |
| Transmission rates | COM1 4.8 kbaud, COM2 38.4 kbaud, COM3 230.4 kbaud |
| Frame | UART-style, 11 bits per byte (start, 8 data, even parity, stop) |
| Device supply | Class A port: limited current on L+; Class B port: additional power lines for higher current |
| Minimum cycle time | Device-specific, typically from fractions of a millisecond to several milliseconds |

**Pin assignment (M12 A-coded, 5-pin, typical):**

| Pin | Signal | Function |
| --- | --- | --- |
| 1 | L+ | 24 V supply |
| 2 | I/Q or L2+ | Additional digital signal (Class A) or auxiliary supply (Class B) |
| 3 | L− | 0 V |
| 4 | C/Q | IO-Link communication or SIO |
| 5 | n.c. or L2− | Not connected (Class A) or auxiliary 0 V (Class B) |

Pin usage differs by port class and device, so verify in the datasheet.

**Bit and byte timing.** One bit at COM3 lasts

$$t_{bit} = \frac{1}{230400} \approx 4.3\ \mu s$$

so one 11-bit byte lasts about $47.7\ \mu s$. A master message plus device response with a few tens of bytes, along with the required response delays, therefore needs on the order of a millisecond or more. This is consistent with typical device minimum cycle times in the low-millisecond range [Inference; the actual minimum depends on the master, device, and process data length].

### Communication Model

#### Startup Sequence

1. The master wakes the device with a wake-up pulse on C/Q.
2. The master tries COM3, COM2, and COM1 in turn until the device responds.
3. The master reads the device identification (Vendor ID, Device ID, protocol revision, process data lengths, minimum cycle time).
4. The master compares the identification with the configured expected device, and a mismatch raises an error.
5. If data storage is active, the master may download stored parameters to a device that is blank or differs from the stored set.
6. The master enters the operate state and starts the cyclic process data exchange.

```mermaid
sequenceDiagram
    participant M as IO-Link master
    participant G as IO-Link gripper
    M->>G: Wake-up pulse
    G-->>M: Responds at supported baud rate
    M->>G: Read identification (Vendor ID, Device ID, PD length, min cycle)
    G-->>M: Identification data
    Note over M: Check against configured device
    M->>G: Data storage: write stored parameter set (if needed)
    G-->>M: Parameters accepted
    M->>G: Switch to operate
    loop Every cycle
        M->>G: Process data out (control word, setpoints)
        G-->>M: Process data in (status, position)
    end
```

#### Three Data Channels

| Channel | Direction | Timing | Content |
| --- | --- | --- | --- |
| Process data | Bidirectional | Cyclic, deterministic per master cycle | Commands, setpoints, status, measured values |
| On-request data (ISDU) | Bidirectional | Acyclic, on demand | Parameters, identification, diagnostics |
| Events | Device to master | Asynchronous | Warnings, errors, notifications |

On-request data is transmitted in small pieces alongside the process data, so a large parameter write can take many cycles, while the process data exchange continues undisturbed. Avoid reading or writing large parameter blocks in time-critical phases of the machine cycle.

#### ISDU Addressing

A parameter is addressed by **index** (16 bit) and **subindex** (8 bit). Conventionally:

| Index range | Use |
| --- | --- |
| 0x0000–0x000F | Direct parameter page (master-device basic parameters) |
| 0x0010–0x00FF | Standardized device identification and system commands (vendor name, product name, serial number, application-specific tag, system command) |
| 0x0100–0x3FFF | Device-specific parameters (manufacturer-defined) |
| Higher ranges | Reserved or profile-specific |

Check the IO-Link interface specification for the exact assignments. Standard indices include the **system command** (index 0x0002) used for functions such as parameter download start/end, restore factory settings, and device reset, though the assignments should be confirmed against the specification version supported by the device.

#### Process Data Structure

The process data length is declared by the device (up to 32 bytes in each direction in common implementations; verify for the protocol revision used). A gripper typically exposes:

| Direction | Typical contents (illustrative) |
| --- | --- |
| Master to device | Control word (enable, execute, close/open, home, reset), recipe number, target position, target force, speed |
| Device to master | Status word (ready, moving, in position, part gripped, missed pick, fault, warning), actual position, force estimate, error code |

Smaller devices, such as a pneumatic gripper with sensors, may expose only a few bits (open, closed, part-present) and use SIO-like switching information in the process data.

### Pneumatic Versus Electric IO-Link Grippers

| Aspect | IO-Link electric gripper | IO-Link pneumatic gripper (with integrated sensing or valve) |
| --- | --- | --- |
| Motion control | Internal servo loops | Pneumatic valves, set by pressure and flow |
| Parametrized values | Stroke, speed, acceleration, force limit, hold force, finger offset, recipes | Switching points, sensor modes, valve timing, pressure thresholds |
| Process data | Command and status words, actual width, force estimate | Open/closed/part-present bits, analog position, valve state |
| Power | Higher; supply and peak current need checking | Low for sensing; valves may need a Class B port or separate supply |
| Diagnostics | Temperature, motor current, cycle count | Cycle count, pressure, sensor health |
| Typical use | Variable parts, delicate handling, width verification | Cost-effective high-force handling with enhanced sensing |

### Typical Gripper Parameter Set

The table lists parameters commonly offered by IO-Link grippers. Names, units, scaling, and indices are manufacturer-specific and given by the IODD.

| Category | Parameter | Function |
| --- | --- | --- |
| Identification | Vendor name, product name, serial number, hardware and firmware revision | Traceability |
| Identification | Application-specific tag, location tag | Plant labeling |
| Motion | Open position, close position, pre-grip margin | Stroke programming |
| Motion | Speed, acceleration, deceleration | Motion profile |
| Force | Grip force limit, hold force | Contact and carry behavior |
| Finger | Finger offset (jaw reference to contact face), finger mass | Width correction and tuning |
| Recipes | Recipe table (position, speed, force per recipe) | Part-specific settings |
| Detection | Width window (min/max) for part detection | Part verification |
| Direction | External or internal gripping | Sets the stroke direction |
| Limits | Soft limits, timeout | Protection |
| Behavior | Reaction on communication loss, hold behavior | Failure handling |
| Sensor outputs | Switching points, hysteresis, NO/NC, output mode | For pneumatic grippers with sensors |
| Thresholds | Temperature warning, current warning, cycle-count threshold | Predictive maintenance |
| System | Factory reset, device reset, store parameters, teach command | Housekeeping |

### The IODD File

The **IODD** (IO Device Description) is an XML-based file, delivered with a set of images and often as a ZIP package, that contains:

- Device identity (Vendor ID, Device ID, names, article number, revision)
- Process data layout (bit fields, data types, scaling, ranges, names)
- Parameter definitions (index, subindex, data type, access rights, default, range, texts)
- Menu structure for engineering tools
- Event definitions with texts
- Communication properties (supported baud rates, minimum cycle time)
- Localized texts

The engineering tool or master configuration software imports the IODD to present named parameters, validate entries against ranges, and map process data to variables.

**Access rights** attached to each parameter typically include read-only (ro), write-only (wo), and read-write (rw), and some parameters are stored in the data storage set while others are excluded. **Always match the IODD version to the device's firmware revision**, since a mismatch can show wrong ranges or missing parameters.

### Parametrization Methods

| Method | How it works | Best for | Cautions |
| --- | --- | --- | --- |
| Offline (engineering tool) | Edit parameters in the tool, download through the master | Initial setup, documented configurations | Needs the right IODD and master connection |
| Online/live (web interface or tool) | Read and write the connected device directly | Commissioning, tuning | Changes may not be saved to the project |
| Teach-in | Position the gripper, issue the teach command, the device stores the value | Quick setting of positions or part width | Needs the part and a clear procedure to repeat |
| Recipe selection at runtime | PLC selects a stored recipe number through process data | Mixed production | Recipes must exist in the device first |
| Program-controlled parameter write | PLC or robot writes parameters over ISDU at changeover | Part-specific setpoints from a central database | Writing many parameters costs time; watch flash write endurance |
| Process-data setpoints | Position and force are sent in the cyclic process data | Fast, frequent changes | Limited by the process data length and product support |
| Data storage restore | Master downloads the stored set to a replacement device | Device replacement | Requires matching device type and enabled data storage |

#### Choosing Between Process Data, Recipes, and ISDU Writes

$$\text{Cost to switch part} \approx n_{ISDU} \cdot t_{ISDU} \;\;\text{versus}\;\; T_c \;\;\text{(one cycle for a recipe select)}$$

where $n_{ISDU}$ is the number of acyclic parameter writes, $t_{ISDU}$ the time per write, and $T_c$ the process data cycle time.

**Worked example.** Changing four parameters (position, speed, force, window) by ISDU, where each write needs roughly 10 ms including the master and bus handling, takes about 40 ms. Selecting a stored recipe through the process data takes one to a few cycles, for example 4–10 ms at a 2–5 ms cycle time. The recipe approach saves about 30 ms per part change, and removes the risk of partially written parameters. The times are illustrative [Inference]; measure them on the real master and device.

#### Parameter Write Endurance

Many devices store parameters in flash or EEPROM, which tolerates a finite number of write cycles (the figure depends on the technology and the vendor). Avoid writing the same stored parameter every machine cycle. Use **process data** for values that change per cycle, and reserve stored parameters for configuration changes. Check the datasheet for any guidance on write limits or on volatile versus non-volatile parameters.

### Data Storage and Automatic Device Replacement

**Data storage** lets the master keep a copy of the device's parameter set.

1. At first commissioning, the master uploads the parameter set from the device to its memory (or the user stores it).
2. On later power-ups or after device replacement, the master compares the identity, then downloads the stored set into a new device if needed.
3. The device returns to its configured state with no engineering tool.

Related master settings differ in the master's behavior:

| Setting | Behavior |
| --- | --- |
| Disabled | No storage; the device keeps its own parameters |
| Backup and restore | Master stores the set and restores it to a replacement device automatically |
| Restore only | Master only downloads to a device; it never overwrites the stored copy |
| Upload and download on request | Controlled manually or by a command |

Option names and available combinations vary by master. Points to check:

- The replacement device must have the same **Vendor ID and Device ID** and a compatible firmware revision.
- Not every parameter is in the stored set (for example, device-specific calibration data or counters are often excluded).
- If the master's **validation** is set to a particular device type and revision, a replacement with a different revision may be rejected.
- Data storage capacity is limited (the standard defines a minimum size, commonly in the range of a few kilobytes per device), so devices with very large parameter sets (for instance many recipes) may exceed it [Inference; check the device and master specification].
- Plan version control: record the stored set in the project documentation too.

### Parametrization Workflow

```mermaid
flowchart TD
    A["Define gripper functions and data needs"] --> B["Select IO-Link master and fieldbus"]
    B --> C["Import IODD files into engineering tool"]
    C --> D["Assign gripper to master port, set validation and data storage"]
    D --> E["Map process data to PLC or robot variables"]
    E --> F["Set parameters: finger offset, limits, force, recipes, failure reaction"]
    F --> G["Commission: homing and test moves with and without part"]
    G --> H["Teach or verify positions and width windows"]
    H --> I["Upload and back up parameter set to master and project"]
    I --> J["Fault tests: communication loss, power loss, missed pick, replacement"]
```

### Master Configuration Considerations

| Item | Typical choices | Note |
| --- | --- | --- |
| Port mode | IO-Link, SIO, Digital input/output, Deactivated | Set to IO-Link for the gripper port |
| Device validation | None, compatible (Vendor ID + Device ID), identical (adds serial number) | Strict validation blocks wrong devices but also blocks replacements with a different serial |
| Cycle time | "As fast as possible" or a fixed value | A fixed value above the device minimum gives deterministic timing |
| Data storage mode | Off, backup/restore, restore only | Choose for the replacement strategy |
| Process data mapping | Offsets in the fieldbus process image | Keep a documented mapping table |
| Process data byte order | Big-endian per the IO-Link standard; the PLC may swap bytes | Verify when reading multi-byte values |
| Event handling | Forwarded as diagnostic alarms to the PLC | Map important events to alarms |
| Power | Port current limit, Class B supply | Check the gripper's peak current |

#### Process Data Scaling

Position and force values are commonly sent as integers with a scaling factor from the IODD. For a raw value $r$, gradient $g$, and offset $o$ (as defined in the IODD's value conversion):

$$x_{eng} = g\,r + o$$

**Worked example.** A 16-bit signed position with gradient $g = 0.01$ mm per count and offset $o = 0$. A raw value of 3,250 gives $x_{eng} = 32.50$ mm. Check the data type (signed or unsigned), bit length, and the byte order before interpreting values in the PLC.

### Power and Wiring

#### Supply and Peak Current

Electric grippers draw a significant peak current during acceleration and gripping. A Class A port often supplies only a limited current on L+ (commonly on the order of a few hundred milliamperes), which is not enough for many electric grippers [Inference; check the master datasheet]. Options:

- Use a **Class B** port or a device with a separate actuator supply line (5-wire, auxiliary supply on pins 2 and 5).
- Provide an external 24 V supply for the motor power, with the IO-Link line carrying only logic and communication.
- Use **separate supplies** for logic and power so that the communication stays alive when the actuator supply is switched off for safety reasons.

**Voltage drop.** For peak current $I$ and round-trip cable resistance $R_c$:

$$\Delta V = I\,R_c$$

**Worked example.** A 3 A peak through 15 m of cable at about 0.036 Ω per metre per conductor (0.5 mm² copper, approximately) has a round-trip resistance of about $2 \times 15 \times 0.036 \approx 1.08\ \Omega$, so $\Delta V \approx 3.2$ V. The gripper sees roughly 20.8 V on a 24 V supply, which may approach its lower voltage limit. Use a heavier conductor or a shorter cable [values approximate; use the cable datasheet].

#### Cable and Connector Practices

- Observe the **20 m** limit between master port and device for standard IO-Link.
- Use flex-rated and torsion-rated cables on robot axes, with strain relief and a defined bend radius.
- Match connector coding (A-coded M12 is common) and check for pin compatibility, since Class A and Class B pin assignments differ.
- Keep IO-Link cables separated from motor and power cables to limit electromagnetic interference. IO-Link cables are normally unshielded, but shielded versions are used in noisy installations.
- Use a master with enough IP protection (IP65/67 or higher) when mounting it in the field, near the tool or on the robot arm.
- A master mounted on the robot arm shortens the IO-Link cable and leaves a single fieldbus cable to the cabinet.

### Timing Analysis

End-to-end latency from a PLC command to jaw motion is the sum of several terms:

$$t_{total} = t_{PLC} + t_{bus} + t_{master} + t_{IOL} + t_{fw} + t_{drive}$$

| Term | Source |
| --- | --- |
| $t_{PLC}$ | PLC or robot program scan |
| $t_{bus}$ | Upstream fieldbus cycle |
| $t_{master}$ | Master internal processing and port scheduling |
| $t_{IOL}$ | IO-Link cycle wait (up to one IO-Link cycle $T_{IOL}$) |
| $t_{fw}$ | Gripper firmware parsing and trajectory start |
| $t_{drive}$ | Motor current rise and motion start |

**Worked example.** PLC cycle 4 ms, fieldbus cycle 2 ms, master processing 1 ms, IO-Link cycle 3 ms, firmware 1 ms gives a worst-case delay of roughly $4 + 2 + 1 + 3 + 1 = 11$ ms before motion starts. For a 1 s pick-and-place cycle this is negligible. For fast handling or an exact-position release, use a hardware trigger or reduce cycle times.

The IO-Link cycle is not synchronized with the PLC cycle in a standard setup, so there is jitter of up to one IO-Link cycle. Where precise synchronization is required, consider a dedicated digital output or a real-time capable direct fieldbus gripper.

### Process Data Handshake and Control Logic

A typical command sequence uses edge-triggered execution:

1. Write target data (position, force, speed) in the process data out.
2. Raise **Execute**.
3. Gripper sets **Busy** and clears **Done**.
4. On completion, gripper sets **Done** and, if the stall is within the width window, **Part gripped**.
5. Lower **Execute**; gripper clears **Done**.

Write the setpoints in the **same process data frame or before** the execute edge, because the master and the PLC may transfer bytes across fieldbus cycles. Use a status check for consistency (for example, a toggle bit or a counter) if the target value spans multiple words.

#### Reference PLC Logic (Structured Text)

**Example**

```iecst
FUNCTION_BLOCK FB_IOLinkGripper
VAR_INPUT
    iExecute     : BOOL;
    iClose       : BOOL;
    iTargetPos   : INT;    // 0.01 mm units
    iForce       : UINT;   // N
    iRecipe      : USINT;
    // Process data in from the master (mapped by the engineer)
    PD_StatusWord : WORD;
    PD_ActualPos  : INT;
    iTimeout      : TIME := T#1500ms;
END_VAR
VAR_OUTPUT
    PD_ControlWord : WORD;
    PD_TargetPos   : INT;
    PD_Force       : UINT;
    oBusy          : BOOL;
    oDone          : BOOL;
    oGripped       : BOOL;
    oFault         : BOOL;
    oTimeout       : BOOL;
END_VAR
VAR
    tmr     : TON;
    rtExec  : R_TRIG;
    running : BOOL;
END_VAR
// Illustrative bit layout: set according to the device IODD.
// Control: bit0 = execute, bit1 = close, bit7..bit4 = recipe
// Status : bit0 = busy, bit1 = done, bit2 = gripped, bit3 = fault

PD_TargetPos := iTargetPos;
PD_Force     := iForce;

rtExec(CLK := iExecute);
IF rtExec.Q THEN
    running := TRUE;
END_IF

PD_ControlWord := 0;
IF iExecute THEN
    PD_ControlWord := PD_ControlWord OR 16#0001;
END_IF
IF iClose THEN
    PD_ControlWord := PD_ControlWord OR 16#0002;
END_IF
PD_ControlWord := PD_ControlWord OR SHL(USINT_TO_WORD(iRecipe), 4);

oBusy    := (PD_StatusWord AND 16#0001) <> 0;
oDone    := (PD_StatusWord AND 16#0002) <> 0;
oGripped := (PD_StatusWord AND 16#0004) <> 0;
oFault   := (PD_StatusWord AND 16#0008) <> 0;

tmr(IN := running AND iExecute AND NOT oDone AND NOT oFault, PT := iTimeout);
oTimeout := tmr.Q;

IF NOT iExecute OR oDone OR oFault OR oTimeout THEN
    running := FALSE;
END_IF
```

The block is a simplified illustration. A production block should add fault latching, a reset input, plausibility checks (position versus the width window), consistent data handling across word boundaries, and the exact bit layout from the device IODD. The recipe field is assumed to fit in the bits shown, so confirm the range.

### ISDU Access from Controllers

Reading and writing parameters acyclically is done through vendor- or standard-provided function blocks:

| Platform | Typical mechanism |
| --- | --- |
| Siemens (PROFINET) | IO-Link master library function blocks (for example, a read/write ISDU block using the master's record data) |
| Rockwell (EtherNet/IP) | Explicit messaging (CIP) to the master's IO-Link objects, or an add-on instruction |
| Beckhoff (EtherCAT) | CoE access through the master's object dictionary, or vendor function blocks |
| Generic | Master web interface or REST/JSON API, where the master provides one |
| Robot controller | Vendor plug-in, or the master's fieldbus acyclic services |

Function block names, parameters, and capabilities vary by platform and master vendor. A common pattern includes the following inputs and outputs:

| Pin | Meaning |
| --- | --- |
| Port number | Which master port the gripper is on |
| Index / Subindex | Parameter address |
| Length | Number of bytes |
| Data | Buffer to read or write |
| Execute / Done / Busy / Error | Handshake and result |
| Error code | IO-Link or fieldbus error identification |

Acyclic requests are processed in the background, so use a **timeout** and a **queue** if several requests are needed in sequence, and do not start another request while one is busy.

### Implementation Example: Parameter Set Validation and Staged Download

The Python sketch below models a parameter set for a gripper, validates it against ranges (as an IODD would define), and applies it through a simulated ISDU interface using the *parameter download start/end* pattern of the system command. The register layout is invented for illustration, and a real tool would read ranges from the IODD and use the master's ISDU services.

**Example**

```python
from dataclasses import dataclass

# Illustrative parameter definitions (index, subindex, min, max) -- NOT from a real product
PARAM_DEFS = {
    "close_position_mm": {"index": 0x0100, "sub": 1, "min": 0.0,  "max": 40.0},
    "speed_mm_s":        {"index": 0x0100, "sub": 2, "min": 5.0,  "max": 200.0},
    "force_n":           {"index": 0x0100, "sub": 3, "min": 5.0,  "max": 100.0},
    "finger_offset_mm":  {"index": 0x0100, "sub": 4, "min": 0.0,  "max": 30.0},
    "width_min_mm":      {"index": 0x0100, "sub": 5, "min": 0.0,  "max": 80.0},
    "width_max_mm":      {"index": 0x0100, "sub": 6, "min": 0.0,  "max": 80.0},
}

SYS_CMD_INDEX = 0x0002
CMD_DOWNLOAD_START = 0x05  # illustrative codes; confirm in the specification
CMD_DOWNLOAD_END = 0x06


class SimMasterPort:
    """Simulated ISDU service for one port."""

    def __init__(self):
        self.mem = {}
        self.in_download = False

    def isdu_write(self, index, sub, value):
        if index == SYS_CMD_INDEX:
            if value == CMD_DOWNLOAD_START:
                self.in_download = True
            elif value == CMD_DOWNLOAD_END:
                self.in_download = False
            return True
        self.mem[(index, sub)] = value
        return True

    def isdu_read(self, index, sub):
        return self.mem.get((index, sub))


def validate(params: dict) -> list:
    errors = []
    for name, value in params.items():
        d = PARAM_DEFS.get(name)
        if d is None:
            errors.append(f"{name}: unknown parameter")
        elif not (d["min"] <= value <= d["max"]):
            errors.append(f"{name}: {value} outside [{d['min']}, {d['max']}]")
    if params.get("width_min_mm", 0) > params.get("width_max_mm", 80):
        errors.append("width_min_mm must not exceed width_max_mm")
    return errors


def download(port: SimMasterPort, params: dict) -> str:
    errors = validate(params)
    if errors:
        return "REJECTED: " + "; ".join(errors)
    port.isdu_write(SYS_CMD_INDEX, 0, CMD_DOWNLOAD_START)
    for name, value in params.items():
        d = PARAM_DEFS[name]
        port.isdu_write(d["index"], d["sub"], int(round(value * 100)))  # 0.01 units
    port.isdu_write(SYS_CMD_INDEX, 0, CMD_DOWNLOAD_END)
    # Read back and verify
    for name, value in params.items():
        d = PARAM_DEFS[name]
        if port.isdu_read(d["index"], d["sub"]) != int(round(value * 100)):
            return f"VERIFY FAILED: {name}"
    return "OK: parameter set written and verified"


port = SimMasterPort()
good = {"close_position_mm": 2.0, "speed_mm_s": 80.0, "force_n": 40.0,
        "finger_offset_mm": 8.5, "width_min_mm": 31.6, "width_max_mm": 32.4}
bad = dict(good, force_n=150.0)

print("good set:", download(port, good))
print("bad set :", download(port, bad))
```

**Output**

```text
good set: OK: parameter set written and verified
bad set : REJECTED: force_n: 150.0 outside [5.0, 100.0]
```

The structure illustrates the main practices: validate against the device-defined ranges before writing, bracket multi-parameter writes with the download start and end commands where the device supports them, and read back to verify. Real devices may apply parameters immediately, only on "download end," or only after a "store" command, so follow the device documentation.

### Events and Diagnostics

IO-Link devices report **events** with an event code, a type (notification, warning, error), and a mode (single shot, appears, disappears). Typical gripper events include:

| Event (illustrative) | Meaning |
| --- | --- |
| Over-temperature warning | Motor or electronics near the thermal limit |
| Supply voltage low | Brown-out risk |
| Over-current | Jam or excessive load |
| Homing required or failed | Reference lost or not found |
| Encoder or sensor fault | Internal feedback fault |
| Maintenance due (cycle counter threshold) | Counter exceeded the configured value |
| Parameter error | Written value rejected or inconsistent |

Event codes are standardized in part (device-independent codes) and otherwise defined by the manufacturer in the IODD. Masters can forward events as diagnostic alarms to the PLC, or expose them through a log or web page.

**Standard diagnostic and identification parameters** commonly accessible through ISDU include vendor name, product name, serial number, hardware and firmware revision, device status, detailed device status, and the application-specific tag. Gripper-specific diagnostics add temperature, supply voltage, motor current, and cycle counters.

**Condition monitoring.** Record the baseline closing time and motor current of a reference cycle. A rising trend in either can indicate friction, contamination, or wear [Inference; thresholds depend on the application]. Use the cycle counter for planned lubrication or inspection intervals.

### Failure Behavior and Safety

- **Communication loss**: if the cyclic exchange stops, the gripper may hold the last state, open, close, or enter a fault state, depending on its configuration. Verify the default and the configurable reaction, and test it.
- **Port power cycling**: some masters switch the port supply during device replacement or on a fault. Check the effect on a gripper holding a part.
- **Power loss**: confirm whether the jaws hold (brake, self-locking, or a spring) or release. Behavior varies by product.
- **Master or PLC stop**: depending on the master's configuration, the process data outputs may freeze, go to zero, or follow a defined substitute value. A **zero control word** must be a safe condition for the gripper.
- **Safety functions**: standard IO-Link is not a safety protocol. A dedicated safety extension exists (IO-Link Safety, standardized in the IO-Link family of specifications), but it requires safety-capable masters and devices [Inference; verify availability for grippers]. Otherwise, implement safety functions such as safe torque off with separate hard-wired or safety fieldbus channels, in line with the risk assessment.
- **Collaborative operation**: configure force and speed limits in the gripper, and assess the application as a whole. References include ISO 10218, ISO/TS 15066, and ISO 12100. Check the current edition status for your region.
- **Lockout**: de-energize and verify zero energy before touching fingers, because a queued command could move the jaws.

```mermaid
stateDiagram-v2
    [*] --> PowerUp
    PowerUp --> Identification: master wake-up
    Identification --> Validation: identity read
    Validation --> ParameterDownload: mismatch or blank device
    Validation --> Operate: match
    ParameterDownload --> Operate: download complete
    Validation --> PortFault: wrong device
    Operate --> CommLoss: cyclic exchange lost
    CommLoss --> SafeReaction: configured reaction applied
    SafeReaction --> Identification: link restored
    Operate --> DeviceFault: over-temperature or over-current event
    DeviceFault --> Operate: reset after cause cleared
```

### Cybersecurity

IO-Link is a local point-to-point link, but the master is a network node.

- Place the master on a segmented OT network, and restrict access to its web interface and acyclic services.
- Change default credentials and disable unused services (web server, discovery protocols, remote update).
- Control access to parameter write functions, since a parameter change can alter force and stroke limits.
- Verify the source and integrity of master and device firmware updates.
- Log configuration changes and keep a baseline of the parameter set.
- Consider the IEC 62443 series as the reference framework for industrial cybersecurity.

Security features differ by master and device, so confirm with the manufacturer.

### Commissioning Procedure

1. **Mechanical and electrical installation**: mount the gripper, route the cable with strain relief, and verify supply voltage and the port class.
2. **Master port configuration**: set the port to IO-Link mode, select the validation level, cycle time, and data storage mode.
3. **IODD import**: load the IODD that matches the device revision, and assign process data variables.
4. **Identification check**: read vendor, product, serial, and firmware revision, and compare with the project record.
5. **Parametrization**: set finger offset, finger mass, limits, force, speed, failure reaction, and thresholds.
6. **Homing and test moves**: execute at low speed and force with the cell clear, first without a part.
7. **Part test**: grip a real part, read the stall width, set the width window and verify force with a gauge where the force tolerance is tight.
8. **Recipes**: create the recipe table, then test recipe selection through process data.
9. **Fault tests**: remove the cable, interrupt the supply, simulate a missed pick and a wrong part, and confirm the configured reactions and alarms.
10. **Replacement test**: swap in a spare gripper and verify that data storage restores the configuration.
11. **Document and back up**: store the parameter set, IODD revision, firmware revision, and process data map in the project.

### Selection Checklist

1. **Data needs**: whether open/closed bits suffice, or continuous position, force, and diagnostics are needed.
2. **Master compatibility**: port class, power capability, supported IO-Link revision, fieldbus, and data storage size.
3. **Power**: supply voltage, peak current, and whether a Class B port or separate supply is required.
4. **Process data length**: enough bytes for the setpoints and measured values that must be cyclic.
5. **Parametrization model**: recipes in the device versus program-controlled writes, and flash write endurance.
6. **IODD availability and quality**: complete, versioned, and importable by the engineering tool.
7. **Timing**: required latency and jitter versus the IO-Link cycle.
8. **Failure behavior**: reaction on communication or power loss, and holding method.
9. **Safety requirements**: whether a safety-rated function is needed.
10. **Environment**: IP rating, temperature range, cable flex life, and cleanroom or washdown requirements.
11. **Lifecycle**: firmware update path, spare parts, and device replacement strategy.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| No communication, port stays in SIO | Port mode set to SIO or digital, wrong wiring, cable fault | Set the port to IO-Link, check pins and the cable |
| Device not recognized or "wrong device" | Validation mismatch, wrong IODD or device ID | Check the configured device, set validation to compatible, import the right IODD |
| Parameters not accepted | Value out of range, access rights, device busy, parameter locked | Check the IODD limits, unlock, retry with a timeout |
| Replacement device not configured | Data storage disabled, revision mismatch, set not stored | Enable data storage, store the parameter set, verify the revision compatibility |
| Gripper resets under load | Supply sag, Class A port current limit | Use a Class B port or auxiliary supply, check the cable drop |
| Process data values wrong | Byte order, scaling, offset, signed versus unsigned | Check the IODD data type and the PLC mapping |
| Intermittent link drops | Cable damage, EMI, loose connector | Replace the cable, separate from motor cables, check connector seating |
| Slow parameter changes | Large ISDU transfers, low cycle time | Use recipes, reduce the data amount, increase priority of the process data |
| Width reading inconsistent | Finger offset not set, finger loose, backlash | Set the offset, torque the fingers, recalibrate |
| Events flood the alarm list | Threshold too low, genuine fault | Review thresholds and the root cause |
| Gripper drops part on stop | Failure reaction set to release, no brake | Set the hold reaction, use a brake or self-locking version |

### Common Pitfalls

1. Powering an electric gripper from a Class A port that cannot supply the peak current.
2. Importing an IODD that does not match the device firmware, which gives wrong ranges or missing parameters.
3. Writing stored parameters from the PLC on every cycle, which wears flash memory and loads the acyclic channel.
4. Setting strict (identical) device validation, which blocks a replacement unit with a different serial number.
5. Forgetting to enable or populate data storage, so a replacement gripper starts with factory defaults.
6. Ignoring byte order and scaling when reading position or force from the process data.
7. Raising the execute bit before the setpoints are valid in the process image.
8. Leaving the communication-loss reaction at its default without checking it.
9. Assuming standard IO-Link gives deterministic timing synchronized with the PLC.
10. Treating the IO-Link control word as a safety function.
11. Not backing up the parameter set to the project, so master replacement loses the configuration.
12. Exceeding the 20 m cable limit or using unsuitable cable on a moving axis.

**Key Points**

- IO-Link is a point-to-point protocol (IEC 61131-9) with three channels: cyclic process data, acyclic on-request data (ISDU), and events.
- Parameters are addressed by index and subindex and described by an IODD file that must match the device revision.
- Parametrization can be offline, online, teach-in, recipe-based, or program-controlled, and cyclic values belong in the process data and not in stored parameters.
- Data storage in the master enables automatic configuration of a replacement gripper when the device type matches and the feature is enabled.
- Electric grippers need attention to power: use a Class B port or auxiliary supply and check the voltage drop at peak current.
- Latency is the sum of PLC, fieldbus, master, IO-Link cycle, firmware, and drive delays, with jitter up to one IO-Link cycle.
- Define and test the reaction on communication loss and power loss, and treat safety functions separately.
- Layouts, indices, and behavior vary by product, so confirm against the IODD and manufacturer documentation.

**Conclusion**

IO-Link turns a gripper into a configurable, self-describing network device. A correctly imported IODD, a deliberate choice between process data, recipes, and acyclic parameter writes, a verified power concept, and a master configured for data storage and validation together give fast changeover, simple device replacement, and rich diagnostics. Where timing precision, safety functions, or high power are required, verify them explicitly, since they sit outside what the standard IO-Link interface guarantees by itself.

**Related Topics**

- Integrated controllers and fieldbus options
- Programmable stroke and force electric grippers
- IO-Link master selection and fieldbus gateways
- IODD authoring and engineering tool workflows
- IO-Link Safety and safe gripper functions
- Position sensing and accessories for mechanical grippers
- Condition monitoring and predictive maintenance for end-effectors
- OT cybersecurity for industrial networks
- Robot tool changers and utility pass-through
- Gripper plug-ins and function block libraries