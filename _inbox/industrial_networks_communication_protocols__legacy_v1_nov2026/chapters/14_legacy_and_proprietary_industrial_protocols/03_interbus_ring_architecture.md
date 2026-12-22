## INTERBUS Ring Architecture


### Overview and Historical Context

INTERBUS is a serial fieldbus developed by Phoenix Contact in the mid-1980s and standardized as DIN 19258 and later as the European standard EN 50254 (and IEC 61158 Type 8). It was designed for high-speed, deterministic exchange of sensor and actuator data between a controller and distributed I/O. The INTERBUS Club (later merged into the PROFIBUS & PROFINET International family of organizations) maintained the technology, and it saw heavy adoption in automotive body-shop and assembly lines, material handling, packaging, and semiconductor equipment, especially in Europe.

Its defining characteristic is a physical and logical **ring topology implemented as a summation frame (shift register) protocol**. All devices behave as segments of one large distributed shift register, so a single frame circulates through every device and every device inserts and extracts its own data in the same pass. This gives INTERBUS very low protocol overhead, strictly cyclic behavior, and highly predictable cycle times.

INTERBUS is now a legacy technology. Phoenix Contact positions PROFINET and other Ethernet-based systems as successors, and product availability varies by catalog number, so check vendor lifecycle notices before specifying spares.

**Key Points**

- INTERBUS uses a **summation frame**: one frame carries the process data of all devices in a single pass around the ring.
- The ring is a **master/slave** system with a single bus master (the controller board or gateway) and a chain of slave devices.
- Physically it appears as a **line or tree with a return path**: the outgoing and return conductors run together in one cable, so the cabling looks like a bus even though the signal path is a ring.
- The data rate is **500 kbit/s** (standard) or **2 Mbit/s** (INTERBUS-loop-capable controllers and later generations).
- Devices are addressed by their **position in the ring**, not by a configured address.
- The protocol has two cycles: an **identification cycle** (to detect devices) and a **data cycle** (to exchange process data).

### Layered Architecture

INTERBUS implements a reduced OSI model with Layers 1, 2, and 7.

```mermaid
flowchart TD
    A["Layer 7: Application - Peripherals Message Specification (PMS) and Process Data Channel (PD)"]
    B["Layer 2: Data link - Summation frame protocol, loopback word, CRC-16 frame check, identification and data cycles"]
    C["Layer 1: Physical - RS-422 (remote bus), local bus, fiber optic, INTERBUS Loop, 500 kbit/s or 2 Mbit/s"]
    A --> B --> C
```

| Layer | Function in INTERBUS |
| --- | --- |
| Application (7) | Process data channel for cyclic I/O. Peripherals Message Specification (PMS) for acyclic parameter access over a parameter channel (PCP, Peripherals Communication Protocol) |
| Data link (2) | Summation frame, ID cycle and data cycle, CRC-16 error detection, loopback word handling, diagnostics |
| Physical (1) | Differential RS-422 signaling (remote bus), TTL-level signaling (local bus), fiber optic, and a two-wire power and signal line (INTERBUS Loop) |

### Ring Topology and Network Structure

#### Logical Ring over a Bus-Style Cable

In a classic ring, data travels out through every device and returns to the master through a separate path. In INTERBUS, the forward and return conductors are bundled in the **same cable**, so the installer draws a single cable from device to device. The master sees a ring (data out on the forward path, data back on the return path), while the wiring looks like a daisy chain.

```mermaid
flowchart LR
    M["Bus Master (controller board)"] -->|"Forward data (DO)"| D1["Remote bus device 1"]
    D1 -->|"Forward data"| D2["Remote bus device 2"]
    D2 -->|"Forward data"| D3["Remote bus device 3 (last device)"]
    D3 -->|"Return data (DI), loopback inside last device"| D2
    D2 -->|"Return data"| D1
    D1 -->|"Return data"| M
```

The last device on the line detects that no outgoing cable is connected and **closes the ring internally** (loopback), routing the signal back to the master over the return conductors. Any device in the middle of the line forwards forward-direction data downstream and return-direction data upstream.

#### Bus Segment Types

| Segment | Role | Typical medium | Connection |
| --- | --- | --- | --- |
| **Remote bus** | Main trunk between the master and the bus terminals (the long-distance backbone) | Shielded 3-pair twisted cable (RS-422), fiber optic, slip ring or infrared variants | Up to 400 m between devices |
| **Local bus** | Short extension from a bus terminal to I/O modules in the same cabinet or control box | Short cable or backplane connector, TTL-level signals | Up to 10 m total, with I/O supplied by the bus terminal |
| **INTERBUS Loop** | Two-wire installation loop combining power and signals, for sensors and actuators in the field | Unshielded two-wire cable with I/O power superimposed | Up to 200 m, from a loop-capable bus terminal |
| **Fiber optic remote bus** | Long distance or noisy environments, electrical isolation | Polymer (POF), HCS, or glass fiber | Distances from tens of meters (POF) to kilometers (glass), depending on fiber type |

[Inference: exact length limits depend on the product family and generation, so confirm values in the datasheet of the specific module.]

#### Tree Structure with Branches

INTERBUS supports tree structures through **branch (bus terminal) modules**:

- The remote bus runs from the master to bus terminals (BTs).
- Each bus terminal can open a **branch** (a secondary remote bus segment, with a branch cable out and back) to carry the ring to a different area.
- A bus terminal can also supply a **local bus** for attached modules and an **INTERBUS Loop** for field devices.
- Branching is transparent to the protocol: the ring is simply extended in a defined order, so the frame still passes through every device once.

```mermaid
flowchart TD
    MST["Bus Master"] --> BT1["Bus terminal 1 (remote bus device)"]
    BT1 --> BT2["Bus terminal 2 (with branch)"]
    BT2 -->|"Branch remote bus"| BT3["Bus terminal 3"]
    BT3 --> BT4["Bus terminal 4 (end of branch)"]
    BT2 -->|"Main remote bus continues"| BT5["Bus terminal 5 (end of main line)"]
    BT1 --> LB1["Local bus modules (DI, DO, AI)"]
    BT3 --> LP1["INTERBUS Loop devices (sensors and actuators)"]
```

The frame passes through the devices in a fixed order: master, BT1 and its local bus, BT2, the branch (BT3, BT4 and their loops), back to BT2, then BT5, and the whole ring returns to the master.

#### Device Addressing: Position in the Ring

INTERBUS devices have **no address switches**. The master identifies a device by its **physical position** in the ring, and the configuration tool maps each position to a process image location.

- Position is expressed as a **segment.position** pair (for example, "segment 3, position 2"), where the segment is a bus terminal and the position is the module within a local bus or loop.
- Replacing a device with the same type keeps the system working without readdressing. Changing the physical order changes the configuration.
- The master discovers the configuration at startup and compares it with the stored configuration frame.

### Physical Layer Details

#### Remote Bus (RS-422)

- **Signaling:** RS-422 differential, two pairs for data (forward and return), a third conductor pair for the ground/reference and optional supply of the next device's remote-bus interface.
- **Connectors:** 9-pin D-sub (outgoing and incoming) with a defined pin assignment, and a bridge in the outgoing connector of the last device to signal "no further devices."
- **Encoding:** NRZ-style with bit clocking synchronized by the master's clock, which the devices regenerate at each repeater stage.
- **Regeneration:** each bus terminal **amplifies and regenerates** the signal, so the 400 m limit applies per hop, not per ring. The total ring length is limited by the number of devices and the cycle time requirement.

#### Network Size Limits (Typical)

| Parameter | Typical value |
| --- | --- |
| Max devices in the ring | 512 |
| Max remote bus devices | 254 |
| Max distance between remote bus devices | 400 m |
| Max total remote bus length | About 12.8 km (for 32 × 400 m segments), subject to cycle-time limits |
| Max levels (branch depth) | 16 |
| Max process data per network | Up to 4096 I/O points (inputs and outputs combined) in classic implementations |
| Data rate | 500 kbit/s (classic), 2 Mbit/s (later generations) |

[Unverified: limits vary by master generation, firmware, and the specific product line.]

#### INTERBUS Loop

The loop provides power and data over two wires, which simplifies sensor and actuator installation:

- Power for the I/O is superimposed on the data signal (approximately 24 V supply with ~500 kbit/s data).
- A loop supports up to 32 devices per bus terminal with a total current limit determined by the terminal.
- Devices are usually compact I/O blocks, valve terminals, or sensors with an embedded INTERBUS Loop ASIC.

#### Fiber Optic Options

- **POF (polymer optical fiber):** short and low-cost, typically up to about 50 m.
- **HCS (hard clad silica):** medium distance, typically up to about 300 m.
- **Glass multimode and single mode:** long distance, from hundreds of meters to kilometers.
- Fiber interfaces give galvanic isolation, noise immunity, and lightning protection, and are commonly used between buildings and in welding cells with strong interference.

### Summation Frame Protocol (Data Link Layer)

#### Shift Register Principle

All devices on an INTERBUS ring contain a **shift register** whose length equals the device's data width (for example, a 16-bit input module has a 16-bit register). When the ring is closed, the registers of all devices are concatenated into one long shift register, which the master clocks through.

During a data cycle:

1. The master shifts out **all output data** for all devices as one continuous bit stream.
2. At the same time, each device's input data shifts back to the master on the return path.
3. After the full register length has been clocked, each device's register holds the output data intended for it, and the master holds all inputs.
4. The output registers are latched to the outputs, and inputs are sampled for the next cycle.

```mermaid
sequenceDiagram
    participant M as Master
    participant D1 as Device 1 (16-bit)
    participant D2 as Device 2 (8-bit)
    participant D3 as Device 3 (16-bit)
    M->>D1: Shift out frame: loopback word, outputs for D3, D2, D1 in order
    D1->>D2: Forward shifting
    D2->>D3: Forward shifting
    D3-->>D2: Return path carries sampled inputs
    D2-->>D1: Return path
    D1-->>M: Inputs of D1, D2, D3 and frame check sequence
    Note over M,D3: After the register length (40 bits plus overhead) is clocked, all devices hold their new output data
```

#### Frame Structure

The summation frame is built from the following elements:

| Element | Size (approx.) | Purpose |
| --- | --- | --- |
| Loopback word | 16 bits | Marks the start of the frame and resets the devices' registers so each device knows where the data begins |
| Process data (outputs and inputs) | Sum of all device data widths | Cyclic I/O image of the whole ring |
| Frame check sequence (FCS) | 16 bits (CRC-16) | Detects transmission errors across the frame |
| Status or check word | 16 bits | Master-side checking of the returned frame and fault reporting |

The frame is called a **summation frame** because its length is the sum of the data widths of all devices plus a fixed overhead of a few words.

#### Cycle Time Calculation

Because all devices share one frame, the minimum cycle time depends directly on the total number of bits and the data rate.

$$T_{cycle} = \frac{N_{bits} + N_{overhead}}{f_{bit}} + T_{proc}$$

where $N_{bits}$ is the total process data in bits, $N_{overhead}$ is the fixed frame overhead (loopback, check word, and FCS), $f_{bit}$ is the data rate, and $T_{proc}$ is the master's processing and synchronization time.

**Example**

A ring of 64 devices, each carrying 16 bits of input and 16 bits of output, at 500 kbit/s.

Total data width (the shift register carries each device's width only once, since input and output are shifted simultaneously and the larger of the two directions is used per device):

$$N_{bits} = 64 \times 16 = 1024\ \text{bits}$$

With an assumed overhead of 64 bits (loopback, check, FCS and device overhead) [Inference: actual overhead depends on the implementation]:

$$T_{frame} = \frac{1024 + 64}{500{,}000\ \text{bit/s}} = 2.176\ \text{ms}$$

If the master needs 0.5 ms for processing:

$$T_{cycle} \approx 2.176 + 0.5 \approx 2.7\ \text{ms}$$

**Output**

The ring would update all 1024 inputs and 1024 outputs in roughly 2.7 ms at 500 kbit/s. At 2 Mbit/s, the frame time falls to about 0.54 ms, so the cycle is dominated by master processing.

Key observations:

- Cycle time grows **linearly** with the amount of data and is **independent of the number of devices** apart from their data widths and a small per-device delay [Inference: each device's regenerating stage adds a few bit times of propagation delay].
- All devices are updated **at the same time**, in the same cycle, so the process image is consistent (no skew between devices within a cycle).
- Cycle time is **constant** unless the master inserts additional cycles for diagnostics or the parameter channel.

#### Error Detection and Handling

- The master verifies the returned FCS (CRC-16) on every data cycle.
- When a CRC error is detected, the master discards that frame's data and typically **repeats the cycle**, since the ring continues cycling at full speed.
- After a configurable number of consecutive faulty cycles, the master declares a **transmission fault** and enters a diagnostic routine that locates the faulty segment.
- The master can disable (**switch off**) a branch or segment that produces errors and keep the rest of the ring running, depending on the configuration and the device support. This is called **segment disabling** or **bus segment shut-off**.

### Identification Cycle and Data Cycle

INTERBUS operates in two distinct cycle types.

```mermaid
stateDiagram-v2
    [*] --> Reset
    Reset --> IdentificationCycle: Start ring
    IdentificationCycle --> ConfigCompare: Read ID codes and lengths
    ConfigCompare --> DataCycle: Matches configured frame
    ConfigCompare --> ConfigError: Mismatch detected
    DataCycle --> DataCycle: Cyclic I/O exchange
    DataCycle --> Diagnostics: CRC or loopback fault
    Diagnostics --> IdentificationCycle: Re-scan ring
    ConfigError --> IdentificationCycle: Operator correction
```

#### Identification Cycle

At startup (and after a reset or ring fault), the master runs an identification cycle:

- Each device places a fixed-length **ID register** into the shift register path, holding its **ID code** (device type and data width), **length code** (number of data bits), and a few status bits.
- The master reads the sequence of ID words, learning how many devices are present, the type of each, and how many data bits each holds.
- The master compares the detected structure with the **configuration frame** stored in the controller or the parameterization tool.
- If the structure matches, the master moves to the data cycle. If not, it signals a configuration error and, depending on the setup, may either run with the detected devices or hold in an error state.

The ID code includes information such as:

| ID code field | Meaning |
| --- | --- |
| Device class | Digital input, digital output, analog, mixed, or communication device (parameter channel) |
| Data width | Number of process data bits (for example, 8, 16, 32) |
| Extended ID | Parameter channel (PCP) support and other capability flags |
| Manufacturer data | Used for identification and diagnostics in some devices |

[Inference: bit-level layouts of the ID registers are defined in the INTERBUS specification and in device documentation.]

#### Data Cycle

The data cycle is the normal operating mode described earlier. Each cycle begins with the loopback word and exchanges the entire process image. It runs continuously, with a standard rate defined by the master's cycle time setting or "as fast as possible."

#### Switching Between Cycles

The master interleaves identification cycles only when needed: during startup, after a reset or fault, or when the user triggers a re-scan. In normal operation, only data cycles run. This is a major difference from polled or token-based buses, in which the master repeatedly interrogates each station.

### Process Data Channel and Parameter Channel

#### Process Data Channel (PD)

The cyclic I/O data exchange in the summation frame. This is the normal channel for digital inputs and outputs, analog values (in the case of analog modules with direct data), and drive control words and setpoints.

Mapping to the controller:

- The master stores the entire ring's inputs in an **input image** and sends its **output image** with every cycle.
- The configuration tool (for example, Phoenix Contact CMD software, or the controller vendor's configuration software) assigns each device position to an address range in the controller memory.
- The image is accessible to the PLC program as a block of words or bytes, depending on the master board and the host controller.

#### Parameter Channel (PCP)

Some devices (drives, analog modules with configuration data, and intelligent devices) need acyclic access for parameters, diagnostics, and configuration. INTERBUS handles this with the **Peripherals Communication Protocol (PCP)**:

- The parameter channel uses a **window of 1 to 4 words** inside the cyclic process data to carry segments of acyclic messages. This keeps the summation frame size constant.
- PCP provides **client/server** services in the style of the Peripherals Message Specification (PMS), such as Read, Write, Information Report, Get OV (object dictionary), Initiate, and Abort.
- Large parameter transfers are fragmented across many cycles. The effective speed is therefore slower than the cyclic data and depends on the window size.
- PCP supports a **communication relationship list (CRL)** that defines which master-slave pairs communicate and with what characteristics.

Typical uses: setting drive parameters, reading diagnostic strings, and downloading configuration data to intelligent devices.

### Master Hardware and System Integration

#### Bus Master (Controller Board)

The INTERBUS master (controller board, gateway, or integrated PLC interface) performs:

- Transmission of the summation frame and reception of the return data.
- Storage of the configuration frame and comparison with the detected ring.
- Diagnostics, including CRC error counters, fault location, and bus segment shut-off.
- Interface to the host controller through dual-port memory, a PCI/ISA/PC card, a PLC module, or a gateway to another network.

Common master forms include PC cards for soft PLCs and industrial PCs, PLC backplane modules for controllers from various vendors, and stand-alone gateways between INTERBUS and Ethernet or other fieldbuses.

#### Device Types

| Device type | Description |
| --- | --- |
| Bus terminal (BT) | Remote bus device with a branch connector, local bus, or INTERBUS Loop supply |
| Remote bus I/O module | Compact I/O block with built-in RS-422 interface, typically IP20 or IP65/67 |
| Local bus module | Slim I/O module that attaches to the bus terminal over a TTL local bus |
| INTERBUS Loop device | Sensor/actuator with an embedded loop interface |
| Drive interface | Inverter or servo with an INTERBUS option card, often with a PCP channel |
| Gateway | Converter to other buses such as PROFIBUS, DeviceNet, or Ethernet |

#### Configuration Workflow

1. Wire the ring with the outgoing and return connectors, and make sure the last device's outgoing connector is **not** plugged in so it closes the ring.
2. Power the devices and the master, then start the identification cycle.
3. Use the configuration software to read the physical ring and show the detected devices and positions.
4. Assign each device's process data to addresses in the controller memory, and write the configuration frame to the master.
5. Set the cycle time (or "fastest") and the fault-handling options: how many repeated errors cause a fault, and whether segments are disabled automatically.
6. Parameterize intelligent devices through PCP and store the parameters.
7. Start the data cycle, then check the diagnostic counters and the I/O response.

### Diagnostics and Fault Location

One of INTERBUS's strengths is its **precise fault localization**. Because the master knows the ring topology, it can determine which segment caused a problem.

#### Diagnostic Mechanisms

- **Loopback word check:** the master verifies that the loopback word returns correctly, which confirms that the entire ring is intact.
- **CRC check:** every frame is verified.
- **Device-level status:** each device can report voltage failures, short circuits, wire break, and other module faults through diagnostic bits in the process data or the parameter channel.
- **Bus segment shut-off:** when the master observes repeated errors, it can progressively **disable segments** and observe whether the errors stop, which identifies the faulty cable or device.
- **Diagnostic LEDs:** devices show status for power (UL, US), bus activity (BA, RC for ring connection, RD for remote bus disabled), and module or loop faults.

#### Typical LED Indications

| LED | State | Typical meaning |
| --- | --- | --- |
| UL | On | Logic supply is present |
| US | On | I/O supply (segment voltage) is present |
| RC | On | Incoming remote bus connection is good |
| BA | On/Flashing | Bus active or data cycles running |
| RD | On | Outgoing remote bus is disabled (last device or shut off) |
| LD | On | Local bus or loop fault |

[Inference: LED names and meanings vary by product line. Consult the module datasheet.]

#### Fault Table

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Ring does not start, master reports "no devices" | Open cable, missing return conductor, power off, wrong connector in the first device | Check cable continuity, power LEDs, connector pin assignments |
| Master finds fewer devices than expected | Break in the ring, faulty device cutting the path, last device not correctly terminated | Use the diagnostic tool to see the last device that responds |
| Configuration mismatch | Different module type installed, wrong order, or added module | Compare the ID codes in the configuration tool with the project |
| Intermittent CRC errors | EMC noise, bad shielding, connector contact problems, cable too long | Check shielding and grounding, replace suspect cables, consider fiber |
| One branch drops out | Branch cable or terminal fault, segment shut-off | Look at the RD and RC LEDs, check the branch cable |
| Slow parameter transfers | Small PCP window with large data blocks | Increase the window size if supported, or schedule transfers during idle periods |
| Outputs go to a safe state | Master detected bus fault and applied fail-safe values | Check the reaction setting (zero outputs or hold last value) and the cause of the fault |

### Performance and Determinism

- **Fixed cycle:** because the frame is fixed in length for a given configuration, the cycle time is **constant** and **repeatable**, with jitter limited to master processing variation.
- **Consistency:** all inputs are sampled and all outputs are updated simultaneously.
- **Low overhead:** the loopback word and CRC are the only protocol overhead, so the efficiency for small data (a few bits per device) is much higher than with address-based protocols that wrap every message in a header.
- **Scalability limit:** the cycle time grows with the total data. Very large rings at 500 kbit/s can have cycle times of tens of milliseconds, which is why higher data rates and sub-rings were introduced in later generations.
- **Slow devices:** because every device must keep up with the ring clock, the ring is only as fast as the shared bit rate. Slow intelligent devices communicate through the parameter channel and do not slow the cyclic data.

Comparison of efficiency for a small I/O device:

| Protocol | Overhead for 1 byte of data (typical) |
| --- | --- |
| INTERBUS | Shared frame overhead, nearly zero per device |
| PROFIBUS DP | About 9 bytes of telegram overhead for request and response |
| Modbus RTU | 4 bytes of overhead plus CRC and response header, with silent time gaps |
| DeviceNet | CAN frame header of about 47 bits for one data frame |

[Inference: values are approximate and differ by implementation.]

### Comparison with Other Fieldbus Systems

| Attribute | INTERBUS | PROFIBUS DP | DeviceNet | CC-Link |
| --- | --- | --- | --- | --- |
| Topology | Ring physically cabled as a line/tree | Line/bus with repeaters | Trunk/drop line | Line/bus |
| Access method | Master with summation frame | Master/slave with token among masters | CAN CSMA/NBA | Master/slave polling |
| Address assignment | Position in ring, no switches | Station address (switches or software) | MAC ID (switches or software) | Station number (switches) |
| Data rate | 500 kbit/s or 2 Mbit/s | 9.6 kbit/s to 12 Mbit/s | 125 to 500 kbit/s | 156 kbit/s to 10 Mbit/s |
| Cycle behavior | Fixed, linear in data amount | Depends on the number of slaves | Depends on message mode | Depends on the number of stations |
| Fault localization | Strong, by segment shut-off and ring structure | Limited without extra tools | Limited | Moderate |
| Standard | EN 50254 / IEC 61158 Type 8 | IEC 61158 Type 3 | IEC 62026-3 / CIP | IEC 61158 Type 23 |

### Security Considerations

- INTERBUS has **no authentication or encryption**. The master trusts whatever is physically on the ring, and a device inserted into the ring becomes part of the shift register.
- Security therefore relies on **physical access control** to cabinets and cable runs, and on protection of the master's configuration and programming interface.
- The configuration frame comparison offers a limited form of integrity checking: an unexpected device or order triggers a configuration error. [Inference: this is a side effect of ring identification, not a security feature, and a device that mimics the expected ID code could pass the check.]
- If the master is connected to Ethernet through a gateway, apply network segmentation, firewalls, and access control to the gateway.

### Migration and Interoperability

- **INTERBUS to PROFINET:** Phoenix Contact and other vendors offer gateways and replacement I/O. Typical migration paths keep the sensors and actuators, replace the master with a PROFINET controller interface, and replace INTERBUS bus terminals with PROFINET I/O blocks. Control logic is reused, and the process image mapping is rebuilt in the new configuration.
- **Gateway approach:** an INTERBUS master inside a gateway can expose the ring to Ethernet-based controllers during a staged conversion, so the installed field devices remain in service.
- **Spares and obsolescence:** many classic bus terminals and master boards are in lifecycle phase-out. Plan spares, document the ring configuration, and archive the configuration project files and configuration software versions [Unverified: lifecycle status varies by product].
- **Diagnostics reuse:** the segment-based diagnostics concept carries over conceptually to Ethernet ring protocols that provide topology awareness and fast fault detection.

### Common Pitfalls

- Connecting the outgoing connector of the last device, which prevents it from closing the ring or leaves the return path unterminated.
- Reordering devices without updating the configuration frame, which causes configuration errors or swapped I/O addressing.
- Exceeding the 400 m remote bus distance between devices, or running without proper shielding next to power cables.
- Ignoring grounding and equipotential bonding between segments, which results in intermittent CRC errors.
- Assuming address switches exist. Device identity is position-based, so replacing a device with a different type changes the process image.
- Setting the cycle time lower than the minimum frame time, so the master runs at its limit and produces timeouts.
- Overlooking parameter-channel window size when planning drive parameter downloads.
- Mixing generations of masters and devices that support different data rates without verifying compatibility.

### Review Questions

1. Explain why the INTERBUS cable looks like a bus even though the signal path is a ring. What happens at the last device?
2. Calculate the frame time for a ring with 100 devices at 16 bits each, assuming 64 bits of overhead, at 500 kbit/s and at 2 Mbit/s.
3. Describe the difference between the identification cycle and the data cycle. When does the master run each one?
4. How does the parameter channel provide acyclic access without changing the summation frame length?
5. A ring that previously worked now reports a configuration mismatch after a module replacement. List the likely causes and your troubleshooting steps.

**Conclusion**

INTERBUS achieves deterministic, low-overhead communication by treating the entire network as one distributed shift register, exchanging all process data in a single summation frame. Its ring-in-a-cable topology, position-based addressing, strict separation of identification and data cycles, and segment-level diagnostics are the architectural features that define it. Engineers maintaining installed INTERBUS systems need to understand the frame structure, cycle time behavior, and fault isolation methods, and should plan for migration to Ethernet-based alternatives while retaining existing field devices where practical. Specific limits and indicator behavior vary by master generation and device family, so confirm them against the vendor documentation before changing a live system.

**Related Topics**

- INTERBUS Loop installation and device selection
- INTERBUS master configuration with Phoenix Contact CMD and PC WORX
- Peripherals Communication Protocol (PCP) and the Peripherals Message Specification
- IEC 61158 fieldbus type families and EN 50254
- PROFINET architecture and migration from INTERBUS
- PROFIBUS DP architecture for comparison with master/slave cyclic exchange
- Ring redundancy protocols on Ethernet (MRP, DLR, RSTP)
- Fiber optic fieldbus design and EMC practices
- Gateways and protocol converters for legacy fieldbus integration
- Fieldbus diagnostics and troubleshooting methodology