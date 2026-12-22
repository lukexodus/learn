## Integrated controllers and fieldbus options


### Overview and Scope

An **electric gripper** converts electrical energy into jaw motion through a motor, a transmission, and feedback sensing. Something has to close the control loops, enforce limits, and exchange commands and status with the machine. In a gripper with an **integrated controller**, the drive electronics and the control firmware sit inside the gripper housing (or in a tightly coupled enclosure on the tool). The **fieldbus** (or industrial network) is the communication path between that controller and the PLC, robot controller, or supervisory system.

Choosing the controller architecture and the communication interface determines wiring effort, achievable response time, the richness of data available, how parameters are managed during changeover, and how the gripper behaves on a communication or power failure.

This reference covers:

- Controller architectures (integrated, external, hybrid)
- Internal structure of an embedded gripper controller
- Control loops, command modes, and state machines
- Digital I/O, IO-Link, serial, and Ethernet-based fieldbus options
- Timing and latency analysis
- Data objects, process data versus service data, and parameter handling
- Electrical, wiring, and power considerations
- Robot-vendor integration and tool-flange communication
- Safety, diagnostics, cybersecurity, and commissioning
- Selection procedure, examples, and failure modes

### Core Terminology

| Term | Meaning |
| --- | --- |
| Integrated controller | Drive and control firmware inside the gripper housing. |
| External controller | Separate drive or control box connected to the gripper by motor and feedback cables. |
| Fieldbus | Industrial communication network connecting devices to a controller (for example PROFINET, EtherCAT). |
| Master / controller | Device that initiates cyclic communication (PLC, robot controller, IO-Link master). |
| Slave / device | Device that responds (the gripper). Some protocols use the terms client/server or controlled node/managing node. |
| Process data | Cyclic, time-critical data exchanged every cycle (commands, position, status). |
| Service / parameter data | Acyclic data for configuration and diagnostics (read or write on demand). |
| Cycle time | Period of the cyclic exchange. |
| Latency | Delay between a command being issued and the gripper acting on it. |
| Jitter | Variation of latency from cycle to cycle. |
| Device description file | File describing a device to the master (GSDML for PROFINET, ESI for EtherCAT, EDS for EtherNet/IP and CANopen, IODD for IO-Link). |
| Object dictionary | Indexed table of parameters and process variables in a device (CANopen, EtherCAT CoE). |
| Recipe | A stored set of parameters (position, speed, force, offsets) per part type. |
| Tool flange | Robot wrist interface that may carry power and communication lines to the tool. |
| Fail-safe state | The defined behavior of the gripper on loss of power or communication. |

### Why the Controller and Interface Choice Matters

1. **Wiring and installation**: an integrated controller with a single cable reduces cable count and cabinet space compared with separate motor, encoder, brake, and I/O cables.
2. **Cable flexing**: fewer conductors that flex on a rotating robot wrist reduce fatigue failures.
3. **Data access**: a rich interface exposes position, force estimate, temperature, and diagnostics beyond open/closed.
4. **Changeover**: parameter and recipe transfer through the interface (and automatic device replacement) shortens changeover and replacement.
5. **Timing**: determinism and cycle time affect how tightly gripper action can be synchronized with robot motion.
6. **Cost and standardization**: protocol choice should align with the plant's existing network and engineering tools.
7. **Reliability**: network topology and failure behavior affect the availability of the cell.

### Controller Architectures

| Architecture | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Fully integrated | Drive, controller, and interface inside the gripper | Compact, single cable, plug-and-play | Heat and size constrained; limited by housing; more mass at the tool |
| External controller | Gripper has motor and encoder only; a separate box holds the electronics | Lower tool mass, easier cooling, powerful controller | More cabling to the tool, motor cables must flex, EMI on long motor cables |
| Hybrid | Gripper has drive and local intelligence; a separate module handles network gateway or power | Flexible, can convert protocols | Additional hardware and failure points |
| Gripper controlled directly by the robot controller | Robot controller drives the gripper axis as an auxiliary axis | Tight motion coordination | Depends on robot vendor support |
| Fieldbus gateway/hub | Gripper speaks a simple bus; a gateway converts to the plant network | Reuses a common simple device | Adds latency and a point of failure |

```mermaid
flowchart TD
    A["Plant or cell controller: PLC / robot"] --> B{"Interface option"}
    B --> C["Digital I/O to integrated gripper"]
    B --> D["IO-Link master to integrated gripper"]
    B --> E["Industrial Ethernet or serial fieldbus directly to gripper"]
    B --> F["Gateway or hub converting protocol"]
    B --> G["External controller with motor and feedback cables"]
    C --> H["Gripper with embedded drive"]
    D --> H
    E --> H
    F --> H
    G --> I["Gripper with motor and encoder only"]
```

### Internal Structure of an Integrated Controller

An embedded gripper controller typically contains these functional blocks:

1. **Power stage**: inverter or H-bridge driving the motor from a DC supply (commonly 24 V DC, with some units at 48 V).
2. **Current sensing**: shunt resistors or Hall sensors for the inner current loop and for force estimation.
3. **Microcontroller or DSP/FPGA**: runs the control loops, trajectory generator, and protocol stack.
4. **Encoder interface**: incremental, absolute, or Hall inputs.
5. **Protection circuits**: over-current, over-temperature, under- and over-voltage, and stall protection.
6. **Brake driver** (if a holding brake is fitted).
7. **Communication transceivers**: ethernet PHY, RS-485 transceiver, IO-Link PHY, or CAN transceiver.
8. **Non-volatile memory**: stores parameters, recipes, and fault history.
9. **Digital and analog I/O**: for simple signals, such as open/closed status outputs or an external enable.
10. **Status indicators**: LEDs showing power, network, and fault states.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" font-family="Arial, sans-serif" role="img" aria-label="Integrated gripper controller block diagram (svg_diagram)">
<rect width="720" height="360" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Integrated Gripper Controller Block Diagram (svg_diagram)</text>
<rect x="20" y="50" width="680" height="270" rx="8" fill="#f5f7fa" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" />
<text x="40" y="72" font-size="12" fill="#111111">Gripper housing</text>
<rect x="40" y="90" width="130" height="70" rx="5" fill="#e8eef5" stroke="#333333" stroke-width="2" />
<text x="105" y="118" text-anchor="middle" font-size="12" fill="#111111">Network interface</text>
<text x="105" y="136" text-anchor="middle" font-size="11" fill="#111111">PHY / IO-Link / RS-485</text>
<rect x="220" y="90" width="150" height="70" rx="5" fill="#c9d6e8" stroke="#333333" stroke-width="2" />
<text x="295" y="118" text-anchor="middle" font-size="12" fill="#111111">Protocol stack + MCU</text>
<text x="295" y="136" text-anchor="middle" font-size="11" fill="#111111">Recipes, state machine</text>
<rect x="420" y="90" width="130" height="70" rx="5" fill="#c9d6e8" stroke="#333333" stroke-width="2" />
<text x="485" y="118" text-anchor="middle" font-size="12" fill="#111111">Control loops</text>
<text x="485" y="136" text-anchor="middle" font-size="11" fill="#111111">Pos / vel / current</text>
<rect x="590" y="90" width="100" height="70" rx="5" fill="#9fb4cf" stroke="#333333" stroke-width="2" />
<text x="640" y="118" text-anchor="middle" font-size="12" fill="#111111">Power stage</text>
<text x="640" y="136" text-anchor="middle" font-size="11" fill="#111111">24 V DC</text>
<rect x="590" y="220" width="100" height="70" rx="5" fill="#d9d9d9" stroke="#333333" stroke-width="2" />
<text x="640" y="248" text-anchor="middle" font-size="12" fill="#111111">Motor + gears</text>
<text x="640" y="266" text-anchor="middle" font-size="11" fill="#111111">+ encoder</text>
<rect x="220" y="220" width="150" height="70" rx="5" fill="#f4d58d" stroke="#333333" stroke-width="2" />
<text x="295" y="248" text-anchor="middle" font-size="12" fill="#111111">Protection + monitoring</text>
<text x="295" y="266" text-anchor="middle" font-size="11" fill="#111111">Temp, current, voltage</text>
<rect x="40" y="220" width="130" height="70" rx="5" fill="#e8eef5" stroke="#333333" stroke-width="2" />
<text x="105" y="248" text-anchor="middle" font-size="12" fill="#111111">Non-volatile memory</text>
<text x="105" y="266" text-anchor="middle" font-size="11" fill="#111111">Parameters, fault log</text>
<line x1="170" y1="125" x2="218" y2="125" stroke="#111111" stroke-width="1.5" marker-start="url(#b1)" marker-end="url(#b1)" />
<line x1="370" y1="125" x2="418" y2="125" stroke="#111111" stroke-width="1.5" marker-end="url(#b1)" />
<line x1="550" y1="125" x2="588" y2="125" stroke="#111111" stroke-width="1.5" marker-end="url(#b1)" />
<line x1="640" y1="160" x2="640" y2="218" stroke="#111111" stroke-width="1.5" marker-end="url(#b1)" />
<line x1="590" y1="255" x2="372" y2="255" stroke="#555555" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#b1)" />
<line x1="295" y1="220" x2="295" y2="162" stroke="#555555" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#b1)" />
<line x1="170" y1="255" x2="218" y2="255" stroke="#111111" stroke-width="1.5" marker-start="url(#b1)" marker-end="url(#b1)" />
<text x="360" y="342" text-anchor="middle" font-size="11" fill="#111111">Fieldbus in | feedback and sensing return | commands set limits and targets</text>
</svg>

### Control Loops and Command Layers

The controller commonly implements three layers:

1. **Fieldbus layer**: receives control words and setpoints, returns status words and measured values.
2. **Motion/gripper logic layer**: state machine (homing, ready, moving, gripped, fault), trajectory generation, recipe selection, and part detection (stall and width window).
3. **Servo layer**: cascaded current, velocity, and position loops at kilohertz rates.

The servo loops run in the gripper at a fixed internal rate, independently of the network cycle time. This is a major benefit of integrated control: the network only supplies **setpoints and commands**, and loop stability does not depend on network jitter.

#### Command Modes Exposed Over the Interface

| Mode | What the master sends | What the gripper does |
| --- | --- | --- |
| Discrete commands | Open, close, home, reset | Executes stored recipe values |
| Recipe select | A recipe number plus trigger | Loads stored position, speed, and force |
| Direct parameters | Target width, speed, acceleration, force limit per command | Runs the move with those parameters |
| Cyclic setpoint streaming | New position or force setpoint each cycle | Follows the stream (needs a deterministic bus) |
| Teach/learn | A teach command | Stores the current position or part width in a recipe |

Streaming setpoints in real time needs low jitter, and many grippers support only *point-to-point* commands with their own trajectory generator. Check which modes the product supports.

#### Typical Control Word and Status Word Pattern

Many devices follow a bit-coded pattern. The exact layout is product-specific, so the list below is only an illustration of the pattern.

| Control word bit (illustrative) | Meaning |
| --- | --- |
| 0 | Enable / power stage on |
| 1 | Execute move (rising edge) |
| 2 | Close (1) or open (0) |
| 3 | Home |
| 4 | Fault reset |
| 5–7 | Recipe selection |

| Status word bit (illustrative) | Meaning |
| --- | --- |
| 0 | Ready |
| 1 | Moving |
| 2 | In position |
| 3 | Part gripped (stall in window) |
| 4 | Missed pick |
| 5 | Fault active |
| 6 | Homed |
| 7 | Over-temperature warning |

#### Handshake Pattern

Commands typically use **edge-triggered execution with an acknowledge**:

1. Master sets the target data and then raises *Execute*.
2. Gripper clears *Done* and sets *Busy*.
3. On completion, gripper sets *Done* (or an error) and clears *Busy*.
4. Master lowers *Execute*, and the gripper lowers *Done*.

Write data before raising the execute bit, and consider a data-valid handshake if the bus can update parts of the process image at different times.

```mermaid
sequenceDiagram
    participant M as PLC / Robot (master)
    participant G as Gripper controller
    M->>G: Write target width, speed, force
    M->>G: Execute = 1 (rising edge)
    G-->>M: Busy = 1, Done = 0
    Note over G: Trajectory, stall detection, force limit
    G-->>M: Busy = 0, Done = 1, Gripped = 1
    M->>G: Execute = 0
    G-->>M: Done = 0
```

### Digital I/O Interface

The simplest option maps a few wires to commands and states.

| Aspect | Typical implementation |
| --- | --- |
| Inputs | Open, close, enable, home, recipe/position select (several bits) |
| Outputs | Open-reached, closed-reached, part-detected, fault, ready |
| Supply | 24 V DC logic, with PNP or NPN polarity per the product |
| Connector | M8 or M12 (commonly 4–12 pins on gripper cabling) |
| Parameterization | Via a service interface (USB, web, or IO-Link) before commissioning |

**Strengths**: simple, no network engineering, short latency, universal PLC support.

**Limitations**: little data (no continuous position or force values), limited recipes (only as many as the select bits allow), minimal diagnostics, and parameters must be set through another route.

For selecting among *N* stored recipes with *b* select bits, the number of distinct selections is:

$$N_{max} = 2^{b}$$

**Worked example**: 3 select bits address 8 stored recipes. If one code is reserved for "no recipe/default," 7 usable recipes remain.

Check polarity (PNP versus NPN) and the logic level against the PLC input, and keep wire lengths and shielding in line with the manufacturer's guidance.

### IO-Link

**IO-Link** (IEC 61131-9) is a point-to-point serial communication protocol over a standard unshielded 3- or 5-wire cable of up to 20 m, using M5, M8, or M12 connectors. A device connects to a port on an **IO-Link master**, which links upstream to a fieldbus or PLC.

Key characteristics:

- **Modes**: standard I/O (SIO) for simple switching and IO-Link communication mode (COM).
- **Transmission rates**: COM1 (4.8 kbaud), COM2 (38.4 kbaud), COM3 (230.4 kbaud).
- **Data classes**: process data (cyclic), on-request data (acyclic parameters and diagnostics), and events.
- **Device description**: an IODD file describes parameters and process data for the engineering tool.
- **Device replacement**: the master can store the parameter set of a device and write it to a replacement device automatically (data storage feature), which shortens maintenance.
- **Power**: Class A ports supply a limited current on the L+ line, and Class B ports provide extra power lines for higher-current devices. Check that the gripper's current draw (including peaks) is within the port or external supply.
- **Cycle time**: the minimum cycle time depends on the transmission rate and the amount of process data, and typically lies in the low-millisecond range.

**Cycle time estimate**: a frame carries overhead and a payload that scale with the process data size. For COM3 at 230.4 kbaud, one bit lasts about $1/230400 \approx 4.3\ \mu s$. A 16-bit UART frame structure (start, 8 data, parity, stop = 11 bits per byte) means each byte takes about $11 \times 4.3 \approx 48\ \mu s$. A message with a few tens of bytes therefore needs on the order of a millisecond or more, which is consistent with the low-millisecond cycle times quoted by manufacturers [Inference; the actual minimum depends on the master, device, and configuration].

Many IO-Link grippers are well suited for pick-and-place cells with moderate data needs. For high-force or high-current grippers, check the supply capacity and consider the Class B port or an auxiliary supply.

**IO-Link wireless** exists as an extension for mobile or rotating equipment, but support and performance depend on the product [Inference].

### Serial Fieldbus Options

#### Modbus RTU (RS-485)

- Multi-drop serial bus, with one master and up to 247 addressable slaves (practical numbers are lower).
- Register-based read and write (holding and input registers, coils).
- Simple and widely supported, with a defined framing and CRC.
- Not real-time deterministic, and update rates depend on baud rate and bus load.

**Throughput estimate**: at 115,200 baud a Modbus RTU frame of 8 bytes (request) plus an 8-byte response needs roughly $(16 \times 11)/115200 \approx 1.5$ ms of line time, plus the required silent intervals and the device's processing time. Several devices on the same bus share this capacity.

**Bus practices**: use twisted-pair cable, terminate the bus at both ends (commonly 120 Ω), and avoid star topologies on RS-485.

#### CANopen and CAN-based Buses

- Message-oriented, priority-based arbitration, with high noise robustness.
- **CANopen** adds an object dictionary, PDOs (process data objects, cyclic) and SDOs (service data objects, acyclic), and standard device profiles (for example CiA 402 for drives and motion control).
- Common in mobile machines and compact automation.
- Typical bit rates range from 10 kbit/s to 1 Mbit/s, with a trade-off between speed and bus length.

#### Proprietary Serial Interfaces

Some grippers provide manufacturer-specific serial protocols (RS-232, RS-485, or USB serial) for configuration or control. They can be useful for commissioning but are less portable between vendors.

### Industrial Ethernet Options

| Protocol | Typical origin / ecosystem | Key traits for grippers |
| --- | --- | --- |
| PROFINET | Siemens and PROFIBUS & PROFINET International ecosystem | GSDML device description; RT class for cyclic exchange; IRT for synchronized motion; acyclic record data for parameters |
| EtherNet/IP | ODVA and Rockwell ecosystem | CIP objects; EDS file; implicit (cyclic) and explicit (acyclic) messaging; commonly used in North America |
| EtherCAT | Beckhoff and EtherCAT Technology Group | Processing on the fly, low latency, distributed clocks; ESI file; CoE (CANopen over EtherCAT) object dictionary |
| Modbus TCP | Modbus organization | Simple register map over TCP/IP; no real-time guarantee |
| POWERLINK, SERCOS III, CC-Link IE | Various | Used in specific regional or vendor ecosystems |
| OPC UA (over TSN) | OPC Foundation | Information modeling and vertical integration; an emerging path for real-time and data access [Inference; product support varies] |

#### Protocol Comparison

| Aspect | Digital I/O | IO-Link | Modbus RTU | CANopen | PROFINET | EtherNet/IP | EtherCAT | Modbus TCP |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Medium | Discrete wires | 3/5-wire point-to-point | RS-485 | CAN twisted pair | Ethernet | Ethernet | Ethernet | Ethernet |
| Data richness | Very low | Medium | Low–medium | Medium–high | High | High | High | Medium |
| Determinism | Inherent (hard-wired) | Cyclic, master dependent | Low | Medium | RT/IRT | Medium | High | Low |
| Typical cycle time | Immediate | Low ms | Several ms | ms | ms down to sub-ms (IRT) | ms | Sub-ms to ms | Tens of ms |
| Parameter handling | External | Via IODD, with device replacement | Registers | Object dictionary | Acyclic records | CIP objects | CoE/SDO | Registers |
| Topology | Point-to-point | Star (via master) | Multi-drop bus | Bus | Star, line, ring | Star, line, ring | Line, star, ring | Star |
| Typical fit | Simple cells | Flexible EOAT with moderate data | Retrofit, simple integration | Compact machines | Siemens-centric plants | Rockwell-centric plants | Fast motion systems | Easy generic integration |

The table summarizes general characteristics. Actual capabilities depend on the specific gripper's implementation.

### Timing and Latency Analysis

End-to-end latency from a robot program command to jaw motion is the sum of several delays:

$$t_{total} = t_{prog} + t_{bus} + t_{proc} + t_{drive} + t_{mech}$$

| Term | Source |
| --- | --- |
| $t_{prog}$ | Robot or PLC program scan and I/O update cycle |
| $t_{bus}$ | Network transmission and cycle wait (up to one full cycle $T_c$ for cyclic data) |
| $t_{proc}$ | Gripper firmware parsing the command and starting the trajectory |
| $t_{drive}$ | Current and velocity loop response to start motion |
| $t_{mech}$ | Mechanical lash, compliance, and acceleration time |

For cyclic exchange with cycle time $T_c$, a command may wait anywhere from 0 to $T_c$ before it is sampled, so the average delay is $T_c/2$ and the worst case is $T_c$, with additional response time in the return direction.

**Worked example**: a PLC task cycle of 4 ms, a fieldbus cycle of 2 ms, and gripper firmware processing of 1 ms give a worst-case command delay of roughly $4 + 2 + 1 = 7$ ms before motion starts, plus the status-return path. For pick-and-place at 60 picks per minute (1 s cycle) this is negligible, but for high-speed handling with a cycle of 0.3 s, a few milliseconds can matter when released parts are in flight.

**Jitter and synchronization**: if the gripper must close at an exact robot position, it is better to use a robot-controlled trigger signal (hardware I/O or a real-time protocol) than to depend on a non-deterministic network.

### Data Objects: Process Data versus Parameters

| Category | Examples | Update behavior |
| --- | --- | --- |
| Process data out (master to gripper) | Control word, target position, target force, speed, recipe number | Cyclic |
| Process data in (gripper to master) | Status word, actual position, actual force estimate, error code | Cyclic |
| Parameters (service data) | Position limits, default speed, finger offset, force scaling, soft limits, timeouts | Acyclic, written at setup |
| Diagnostics | Temperature, cycle counter, fault history, supply voltage, motor current | Acyclic or cyclic subset |
| Identification | Manufacturer, article number, serial number, firmware version | Read at startup |

Selecting which values go into cyclic process data is a trade-off. More cyclic data gives more visibility but increases the bus load and the process image size.

**Process data size and bus load**: for $n$ devices each with $b$ bytes of process data per cycle, the payload per cycle is $n\,b$ bytes, and the share of a bus of capacity $C$ (bytes per second) with cycle time $T_c$ is approximately:

$$U \approx \frac{n\,b}{C\,T_c}$$

Frame overhead raises the real utilization above this figure, so treat the result as a lower bound.

### Parameter Management and Recipes

- **Store recipes in the gripper** (non-volatile memory) and select them by number. This shortens commands and removes dependence on network traffic for each move.
- **Or store recipes in the PLC or robot** and download parameters at changeover. This keeps all part data in one controlled place.
- **Device replacement**: use the master's data-storage function or a backup of the parameter set so that a replacement gripper is configured automatically.
- **Version control**: keep a record of firmware version, parameter set, and device description file revision. A firmware update may change the object layout.
- **Finger offsets and mass**: store the finger set data with the recipe so commanded widths match the contact width.
- **Write protection**: limit who can change force and stroke limits, and log modifications.
- **Persistence**: some parameters are volatile (lost at power-off) while others are stored. Check which are which for a given product, and watch for flash write endurance limits when writing parameters cyclically.

### Electrical and Wiring Considerations

#### Power

- **Voltage**: commonly 24 V DC (some units 12–48 V). Check the allowed tolerance, because voltage drop under load reduces force and speed.
- **Peak versus continuous current**: size the supply and cable for the peak current during acceleration and gripping, which can be several times the average current.
- **Cable voltage drop**: for supply current $I$ and a round-trip cable resistance $R_c$:

$$\Delta V = I\,R_c$$

**Worked example**: a 24 V gripper drawing a 3 A peak through a 10 m cable with 0.5 mm² conductors (about $36\ \Omega/\text{km}$ per conductor, so about $0.36\ \Omega$ per conductor and $0.72\ \Omega$ round trip) sees $\Delta V = 3 \times 0.72 \approx 2.2$ V. The gripper receives about 21.8 V at peak, which could approach the lower limit of its input range. Use a larger cross-section or a shorter cable [values approximate; check the cable data].

- **Separate logic and power supplies** (where offered) allow the logic and communication to stay alive when the motor supply is cut for safety reasons.
- **Inrush and brown-out**: add supply capacitance or use a supply with adequate dynamic response if the gripper resets under load.

#### Cabling and EMI

- Use shielded, flex-rated cable on moving robot axes, with specified bend radius and torsion rating.
- Keep communication cables separated from motor and power cables.
- Terminate the shield properly, and ground per the manufacturer's guidance.
- For Ethernet: use appropriate category and connector (M12 D-coded for 100 Mbit/s, X-coded for gigabit), and keep within 100 m between nodes.
- For RS-485 and CAN: terminate at both ends of the bus, and limit stub lengths.

#### Tool Flange and Robot Interfaces

- Many robot flanges offer a limited number of wires. Check the available lines for power, I/O, and bus signals.
- A **tool changer** adds connectors in the signal path. Confirm contact ratings, signal integrity, and the effect of connector wear on the bus.
- **Daisy-chaining** devices on the tool (for example a gripper and a sensor) needs a device with a built-in switch or a hub.
- Some robot vendors provide a tool I/O connector with 24 V and a few digital I/O lines and sometimes an RS-485 interface, so the gripper can be wired with no extra cable to the cabinet.

### Robot-Vendor and PLC Integration

| Integration path | Description | Notes |
| --- | --- | --- |
| Vendor plug-in or URCap-style package | Software package that adds gripper commands and wizards to the robot's programming interface | Fast setup; limited to supported robot models |
| Function block library (PLC) | Prebuilt blocks wrapping process data and handshakes | Reduces programming errors; follows the PLC vendor's conventions |
| Device description file import | GSDML, ESI, EDS, or IODD file imported into the engineering tool | Provides the device's data structure |
| Direct register or object mapping | The user maps registers or objects manually | Maximum flexibility, more effort |
| Digital I/O wiring from the robot | Robot sets and reads pins | Simple and robust, limited data |

When a standard function block exists, prefer it to custom mapping. PLC libraries often follow standardized motion function block conventions (for example PLCopen), but gripper libraries are generally vendor-specific.

### Implementation Example: Handshake Client for a Register-Based Gripper

The Python sketch below shows the handshake pattern against a simulated register-mapped gripper (similar in spirit to a Modbus-style interface). The register layout is invented for illustration. A real driver must use the vendor's documented map and a real communication library.

**Example**

```python
import time
from dataclasses import dataclass


# Illustrative register map (NOT from any real product)
REG_TARGET_WIDTH = 0   # 0.1 mm units
REG_SPEED = 1          # mm/s
REG_FORCE = 2          # N
REG_CONTROL = 3        # bit0 = execute
REG_STATUS = 4         # bit0 = busy, bit1 = done, bit2 = gripped, bit3 = fault
REG_ACTUAL_WIDTH = 5   # 0.1 mm units

CTRL_EXECUTE = 0x01
ST_BUSY, ST_DONE, ST_GRIPPED, ST_FAULT = 0x01, 0x02, 0x04, 0x08


class SimGripper:
    """Simulated register-mapped gripper with a part of width part_mm."""

    def __init__(self, part_mm=None):
        self.regs = [0] * 8
        self.regs[REG_ACTUAL_WIDTH] = 800
        self.part_mm = part_mm
        self._pending = 0

    def write(self, reg, value):
        prev = self.regs[REG_CONTROL]
        self.regs[reg] = value
        if reg == REG_CONTROL:
            if (value & CTRL_EXECUTE) and not (prev & CTRL_EXECUTE):
                self.regs[REG_STATUS] = ST_BUSY
                self._pending = 2                 # completes after 2 polls
            elif not (value & CTRL_EXECUTE):
                self.regs[REG_STATUS] &= ~ST_DONE  # done clears with execute

    def read(self, reg):
        if reg == REG_STATUS and self._pending > 0:
            self._pending -= 1
            if self._pending == 0:
                target = self.regs[REG_TARGET_WIDTH]
                status = ST_DONE
                if self.part_mm is not None and target < self.part_mm * 10:
                    self.regs[REG_ACTUAL_WIDTH] = int(self.part_mm * 10)
                    status |= ST_GRIPPED
                else:
                    self.regs[REG_ACTUAL_WIDTH] = target
                self.regs[REG_STATUS] = status
        return self.regs[reg]


def move(g, width_mm, speed, force, timeout_s=1.0):
    # 1) write parameters first, 2) raise execute, 3) wait for done or timeout
    g.write(REG_TARGET_WIDTH, int(width_mm * 10))
    g.write(REG_SPEED, speed)
    g.write(REG_FORCE, force)
    g.write(REG_CONTROL, CTRL_EXECUTE)
    t0 = time.monotonic()
    while True:
        st = g.read(REG_STATUS)
        if st & ST_FAULT:
            result = "FAULT"
            break
        if st & ST_DONE:
            result = "GRIPPED" if st & ST_GRIPPED else "REACHED"
            break
        if time.monotonic() - t0 > timeout_s:
            result = "TIMEOUT"
            break
        time.sleep(0.001)
    g.write(REG_CONTROL, 0)  # 4) lower execute so done can clear
    return result, g.read(REG_ACTUAL_WIDTH) / 10.0


g = SimGripper(part_mm=32.0)
print("open :", move(g, 50.0, 100, 20))
print("close:", move(g, 0.0, 40, 30))
```

**Output**

```text
open : ('REACHED', 50.0)
close: ('GRIPPED', 32.0)
```

The essential patterns are: write data before the execute edge, supervise with a timeout, and release the execute bit so the done flag can clear. In a production implementation, add fault decoding, reconnection logic, and communication-loss handling.

### Failure Behavior and Safety

- **Communication loss**: define what the gripper does when the bus stops. Options usually include holding the last state, opening, or entering a fault state. Check which default applies, and whether a configurable *watchdog* timeout exists.
- **Power loss**: confirm whether the jaws hold (brake or self-locking), open, or free-wheel. Behavior varies by product, so verify and test it.
- **Master stop or controller fault**: on the controller entering STOP, outputs may freeze or go to a defined value, depending on settings. Make sure the gripper does not drop a part unexpectedly or release when the robot is moving.
- **Safety functions**: a standard fieldbus gripper interface is not a safety function. If a safety-rated function (safe torque off, safe stop, safe limited force) is needed, use a product that supports it, with a protocol such as PROFIsafe, CIP Safety, or FSoE, or hard-wired safety inputs, and follow the risk assessment.
- **Collaborative operation**: force and speed limits in firmware help, but the whole application (gripper, fingers, part, robot motion) must be assessed. Relevant references include ISO 10218, ISO/TS 15066, and ISO 12100. Check current edition status for your region.
- **Enable and interlock**: use a hardware enable or a defined sequence so an unintended bus command cannot move the jaws while a person is in the area.
- **Parameter write protection**: prevent accidental changes to force limits during production.

```mermaid
stateDiagram-v2
    [*] --> PowerUp
    PowerUp --> Init: supply OK
    Init --> Homing: device configured
    Homing --> Ready: reference found
    Ready --> Moving: execute command
    Moving --> Gripped: stall in window
    Moving --> Ready: position reached
    Gripped --> Ready: release
    Ready --> CommLoss: watchdog expired
    Moving --> CommLoss: watchdog expired
    Gripped --> CommLoss: watchdog expired
    CommLoss --> SafeState: configured reaction
    SafeState --> Init: communication restored and reset
    Moving --> Fault: over-temperature or over-current
    Fault --> Init: reset
```

### Diagnostics and Monitoring

| Source | Information | Use |
| --- | --- | --- |
| Status LEDs | Power, network link/activity, fault | Quick field diagnosis |
| Process data status word | Ready, moving, gripped, fault | Cell logic |
| Error codes | Over-temperature, over-current, encoder fault, communication fault | Troubleshooting |
| Diagnostic parameters | Temperature, supply voltage, motor current, cycle count | Predictive maintenance |
| Event messages (IO-Link events, EtherNet/IP and PROFINET diagnostics alarms) | Warnings and faults pushed to the master | Alarm handling |
| Web server or service tool | Configuration, test moves, logs | Commissioning |
| Network tools | Packet capture, topology view | Bus troubleshooting |

Trend monitoring of motor current and move time can flag increasing friction or contamination. Compare against a recorded baseline cycle [Inference; thresholds depend on the application].

### Cybersecurity Considerations

Networked grippers are part of the operational technology (OT) environment.

- Segment the cell network, and keep device networks off the corporate network.
- Change default credentials and disable unused services (web server, discovery, remote update).
- Control firmware updates, and verify the source and integrity of the firmware.
- Use industrial firewalls or managed switches where needed, and restrict ports.
- Consider the IEC 62443 series as the reference framework for industrial cybersecurity.
- Log parameter changes.

Feature availability (authentication, signed firmware) varies by product, so confirm with the manufacturer.

### Commissioning Procedure

1. **Mechanical and electrical installation**: mount the gripper, fingers, and cables with strain relief. Verify the supply voltage and polarity.
2. **Network configuration**: assign device name or IP address, import the device description file, and set the cycle time.
3. **Power-up check**: confirm network link, LED states, and device identification.
4. **Parameterization**: set finger offset, mass, soft limits, default speed and force, and the failure reaction.
5. **Homing**: run the homing routine at low force and speed with the cell clear.
6. **Test moves**: open and close with no part, then with a sample part. Verify the stall width and the force.
7. **Recipe setup**: teach or enter the positions for each part. Verify the width windows.
8. **Fault tests**: pull the network cable, cut the supply (safely), simulate a missed pick, and confirm the programmed reaction.
9. **Timing measurement**: measure the end-to-end latency with a scope or logic analyzer if the application is timing-critical.
10. **Document**: record the firmware version, parameter set, network settings, and recipes. Back up the configuration.

### Selection Procedure

```mermaid
flowchart TD
    A["Define data needs: open/close only, recipes, continuous position, force and diagnostics"] --> B{"Simple open/close with few recipes?"}
    B -- "Yes" --> C["Digital I/O gripper"]
    B -- "No" --> D{"Plant standard fieldbus?"}
    D -- "PROFINET" --> E["PROFINET gripper or IO-Link behind a PROFINET master"]
    D -- "EtherNet/IP" --> F["EtherNet/IP gripper or IO-Link master"]
    D -- "EtherCAT" --> G["EtherCAT gripper"]
    D -- "None / mixed" --> H{"Moderate data, easy device replacement?"}
    H -- "Yes" --> I["IO-Link gripper"]
    H -- "No" --> J["Modbus RTU/TCP or CANopen gripper"]
    C --> K["Check supply, cable, safety and failure behavior"]
    E --> K
    F --> K
    G --> K
    I --> K
    J --> K
```

**Checklist**

1. **Data needs**: which signals must be cyclic (position, force, status) and which are configuration only.
2. **Network standard**: match the plant's protocol to minimize engineering effort and spares.
3. **Timing**: required cycle time, latency, and jitter relative to the process.
4. **Wiring**: number of conductors to the tool flange, cable flex life, and tool changer pass-through.
5. **Power**: voltage, peak current, separate logic supply, and voltage drop.
6. **Parameter management**: recipes in the gripper or the controller, device replacement support, and version control.
7. **Failure behavior**: reaction on communication loss and power loss.
8. **Safety**: whether a safety-rated function is required and available.
9. **Software support**: plug-ins, function blocks, and device description files for the target controller.
10. **Cybersecurity**: features and network segmentation needs.
11. **Lifecycle**: firmware update path, spare parts, and vendor support.

### Common Pitfalls

1. Selecting digital I/O for an application that needs continuous width data or many recipes.
2. Underestimating peak current, so supply sag or cable drop resets the controller or reduces force.
3. Assuming a non-deterministic network can synchronize closing to a robot position within a millisecond.
4. Forgetting the **communication-loss reaction**, so a part is dropped or released when the bus stops.
5. Raising the execute bit before the parameters are written, or failing to release it, so the handshake stalls.
6. Importing the wrong or outdated device description file, producing a mismatched process image.
7. Cyclically writing parameters stored in flash memory, which can exceed write endurance.
8. Mixing PNP and NPN logic, or ignoring input current limits.
9. Running communication cables alongside motor cables without shielding.
10. Treating the fieldbus interface as a safety function without a risk assessment.
11. Not backing up the gripper configuration, so a replacement unit needs manual setup.
12. Leaving default network credentials or open services on an OT network.

**Key Points**

- An integrated controller puts the drive, control loops, and protocol stack inside the gripper, so the fieldbus carries setpoints and status while the servo loops run locally and independently of network jitter.
- Digital I/O offers simplicity and low latency but little data, IO-Link adds parameters, diagnostics, and automatic device replacement, and industrial Ethernet protocols (PROFINET, EtherNet/IP, EtherCAT, Modbus TCP) provide richer data and tighter integration.
- End-to-end latency combines program scan, bus cycle, firmware processing, drive response, and mechanics. A cyclic command waits up to one cycle $T_c$ before sampling.
- Use edge-triggered execute handshakes with parameters written first, timeout supervision, and clean release of the execute bit.
- Recipes can live in the gripper or in the controller, and device replacement and version control should be planned from the start.
- Size supply and cabling for peak current and voltage drop, and respect the cable flex rating at the robot wrist.
- Define and test behavior on communication loss and power loss, and treat safety functions separately from the standard fieldbus interface.
- Behavior, timing, and protocol support vary by product, so confirm against the manufacturer's documentation.

**Conclusion**

The controller architecture and fieldbus choice shape how a smart gripper is wired, parameterized, synchronized, monitored, and maintained. An integrated controller with a protocol matched to the plant standard minimizes cabling and engineering time, while keeping fast servo loops local. The right balance between data richness, determinism, cost, and failure behavior depends on the application, and a disciplined commissioning process (device description import, recipe management, fault testing, and backup) turns that choice into a dependable installation.

**Related Topics**

- Programmable stroke and force electric grippers
- Position sensing and accessories for mechanical grippers
- IO-Link master and device configuration
- PROFINET, EtherNet/IP, and EtherCAT device integration
- Robot tool changers and utility pass-through
- Safety-rated gripper functions and fieldsafe protocols
- Condition monitoring and predictive maintenance for end-effectors
- OT cybersecurity for industrial networks
- Gripper plug-ins and function block libraries
- Force and tactile sensing interfaces