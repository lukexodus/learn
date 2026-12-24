## Nano, Micro, Mid Range, and Large Controller Classes


### Overview

PLC manufacturers and integrators group Programmable Logic Controllers into size classes, commonly called **Nano**, **Micro** (or Small/Compact), **Mid Range** (or Medium/Modular), and **Large**. The classes describe how many input/output (I/O) points a controller handles, how much program and data memory it offers, how it expands, which networks it supports, and what level of redundancy, performance, and diagnostics it provides.

The classification is a **convention, not a standard**. IEC 61131-2 defines hardware requirements and IEC 61131-3 defines programming languages, but neither defines size classes. Boundaries differ between vendors and textbooks, and a single product family can span two or more classes. [Inference] The figures below are representative industry conventions, and specific products may fall outside them depending on model, firmware, and configuration.

### Why Classify Controllers

- **Right-sizing:** An oversized controller wastes budget, panel space, and engineering effort. An undersized one limits expansion and may force a mid-project platform change.
- **Standardization:** Plants often standardize on a family per class to reduce spare parts and training.
- **Communication of requirements:** Terms like "micro PLC" give engineers and buyers a shared shorthand.
- **Lifecycle planning:** The class affects availability of redundancy, online editing, hot-swap, and long-term support.

### Classification Criteria

| Criterion | What It Describes |
| --- | --- |
| I/O capacity | Total discrete and analog points, local plus remote |
| Memory | Program memory and data (tag/register) memory |
| Scan performance | Time to execute the input-program-output cycle |
| Form factor | Fixed brick, expandable brick, or rack/backplane modular |
| Expansion | Ability to add I/O modules, communication modules, and specialty modules |
| Networking | Embedded ports, supported protocols, and fieldbus capability |
| Programming support | IEC 61131-3 languages, libraries, and user-defined function blocks |
| Special functions | Motion control, PID, high-speed counters, safety, and data logging |
| Availability features | Redundancy, hot-swap, online edits, and diagnostics depth |
| Cost per point | Generally lowest for large I/O counts on modular systems and highest for the smallest systems |

### Class Hierarchy Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img">
<title>PLC Controller Classes by Typical I/O Capacity (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">PLC Controller Classes by Typical I/O Capacity (svg_diagram)</text>
<line x1="40" y1="350" x2="730" y2="350" stroke="#333333" stroke-width="2" />
<rect x="60" y="280" width="140" height="70" fill="#cfe8ff" stroke="#1f4e79" stroke-width="2" />
<text x="130" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Nano</text>
<text x="130" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">up to ~32 I/O</text>
<text x="130" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">fixed brick</text>
<rect x="220" y="220" width="140" height="130" fill="#d5f0d5" stroke="#2e6b2e" stroke-width="2" />
<text x="290" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Micro</text>
<text x="290" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">~32 to 128 I/O</text>
<text x="290" y="291" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">brick + expansion</text>
<rect x="380" y="140" width="140" height="210" fill="#fff2c9" stroke="#8a6d00" stroke-width="2" />
<text x="450" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Mid Range</text>
<text x="450" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">~128 to 1,024 I/O</text>
<text x="450" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">modular rack</text>
<rect x="540" y="60" width="160" height="290" fill="#f8d4d4" stroke="#8b1e1e" stroke-width="2" />
<text x="620" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Large</text>
<text x="620" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">1,024+ I/O</text>
<text x="620" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">redundant, distributed</text>
<text x="380" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Increasing I/O, memory, speed, networking, and availability features →</text>
</svg>

### Nano PLCs

#### Definition and Characteristics

Nano PLCs, also called programmable relays or smart relays, are the smallest controllers. They are typically single-unit, fixed-configuration devices with a small number of built-in I/O points, often 10 to about 32.

- **Form factor:** Compact DIN-rail or panel-mount housing, frequently with an integrated display and keypad.
- **I/O:** A fixed mix of digital inputs, relay or transistor outputs, and sometimes a few analog inputs. Expansion is limited or optional.
- **Programming:** Usually Function Block Diagram (FBD) or simplified Ladder Diagram (LD), often with on-device programming through the keypad or a free PC tool. Full Structured Text is generally not available.
- **Memory:** Small program memory, limited to tens to a few hundred function blocks or rungs.
- **Networking:** Often none or minimal, such as a single Ethernet port or a serial interface. Modern models increasingly include Ethernet and web access.
- **Cost:** The lowest absolute cost, but the highest cost per I/O point.

#### Typical Applications

- Lighting control and building automation (stairwell timers, parking lighting)
- Simple pump alternation and level control
- Gate, door, and barrier logic
- Small HVAC and ventilation sequencing
- Replacing a handful of relays and timers in a small panel
- Agricultural and greenhouse control

#### Representative Product Families

Examples include Siemens LOGO!, Allen-Bradley Micro800 entry models (such as Micro810), Schneider Zelio Logic, Eaton easyE4, and Omron ZEN. [Inference] Some of these products are marketed under "smart relay" rather than "Nano PLC," and the precise positioning varies by vendor.

#### Limitations

- Limited arithmetic and data handling
- Little or no support for complex motion, PID, or data logging
- Constrained program size
- Restricted diagnostics and online debugging

**Example**

A stairwell light with a 3-minute timer, a bypass switch, and a night-mode override can be built from three function blocks in a Nano PLC:

```text
Inputs:   I1 = Push button (momentary)
          I2 = Manual ON switch
          I3 = Daylight sensor (1 = dark)
Outputs:  Q1 = Stairwell lamp

Function block chain (FBD, described textually):
  [I1] ---> [Off-delay timer, T = 180 s] ---> OR ---> AND [I3] ---> [Q1]
  [I2] ----------------------------------------^
```

Behavior: pressing I1 starts a 180 s hold-on period. I2 forces the lamp on. Both are enabled only when I3 reports darkness.

### Micro PLCs

#### Definition and Characteristics

Micro PLCs, also called Small or Compact PLCs, are fixed-body controllers with a larger built-in I/O count and real programming capability. Typical capacity is about 32 to 128 I/O points, extendable with expansion modules.

- **Form factor:** A brick or block with embedded I/O, often with plug-in option cards or side-mounted expansion modules.
- **I/O:** Embedded digital I/O plus a few analog channels. Expansion modules can add discrete, analog, temperature (RTD/thermocouple), or communication points.
- **Programming:** Full or near-full IEC 61131-3 support, typically LD, FBD, and Structured Text (ST), and sometimes Sequential Function Chart (SFC) and Instruction List.
- **Memory:** Enough for moderately complex logic, including user-defined function blocks, recipes, and data tables.
- **Embedded features:** High-speed counter inputs, pulse train outputs for stepper or servo drives, PID instructions, real-time clock, and often an SD card slot.
- **Networking:** Commonly an embedded Ethernet port (Modbus TCP, vendor protocols, and sometimes EtherNet/IP or PROFINET), plus RS-232/RS-485 serial for Modbus RTU.

#### Typical Applications

- Stand-alone machines (packaging, labeling, small conveyors)
- Small process skids (heating, mixing, filling)
- Water and wastewater pump stations
- Basic positioning using pulse outputs
- Material handling cells
- Machine builders who need a low-cost controller with an HMI interface

#### Representative Product Families

Examples include Siemens S7-1200, Allen-Bradley Micro820/Micro850/Micro870, Mitsubishi FX5U, Omron CP2E, Schneider Modicon M221 and M241, and Delta DVP/AS series. [Inference] Some models in these families overlap with the mid range when fully expanded.

#### Limitations

- A practical ceiling on I/O and module count
- Limited multi-axis motion coordination
- Often no redundancy and no hot-swap
- Fewer communication ports than modular systems
- Online editing and diagnostics vary by vendor and model

**Example**

A Structured Text routine for a micro PLC controlling a small tank with a high-level switch, a low-level switch, and a fill pump:

```pascal
PROGRAM TankFill
VAR
    LowLevel   : BOOL;   // Input: TRUE when level is at or above low point
    HighLevel  : BOOL;   // Input: TRUE when level is at or above high point
    FillPump   : BOOL;   // Output: pump contactor
    FaultTimer : TON;    // Pump run-time supervision
    PumpFault  : BOOL;
END_VAR

// Latch pump on when level drops below low point, unlatch at high level
IF NOT LowLevel THEN
    FillPump := TRUE;
ELSIF HighLevel THEN
    FillPump := FALSE;
END_IF;

// Fault if the pump runs for more than 10 minutes without reaching high level
FaultTimer(IN := FillPump AND NOT HighLevel, PT := T#10m);
PumpFault := FaultTimer.Q;

IF PumpFault THEN
    FillPump := FALSE;
END_IF;
END_PROGRAM
```

Behavior may vary by vendor runtime, especially regarding timer instance handling and retentive variables.

### Mid Range PLCs

#### Definition and Characteristics

Mid Range PLCs, also called Medium or Modular PLCs, use a rack or backplane architecture. A CPU module, power supply, and separately selected I/O and communication modules are installed on a rack. Typical capacity is from roughly 128 to about 1,024 I/O points locally, with more when remote or distributed I/O is added.

- **Form factor:** Modular rack or DIN-rail backplane with a plug-in CPU, power supply, digital and analog I/O modules, and communication modules.
- **Memory:** Substantial program and data memory, often expandable with memory cards.
- **Programming:** Full IEC 61131-3 support, structured programming, libraries, user-defined data types, and often object-oriented extensions.
- **Performance:** Faster instruction execution and deterministic task scheduling, including periodic, event, and continuous tasks.
- **Specialty modules:** High-speed counters, motion/positioning, weighing, thermocouple input, serial communication, and safety modules.
- **Networking:** Multiple Ethernet ports and fieldbus options such as PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, Profibus, and DeviceNet. Support for OPC UA is common in newer models.
- **Diagnostics:** Module-level diagnostics, system logs, web servers, and online edits in many platforms.

#### Typical Applications

- Production lines with several coordinated machines
- Multi-axis motion systems (e.g., packaging machinery with synchronized servo axes)
- Batch process and utility plants
- Building management at the facility level
- Machine-to-supervisory data exchange (SCADA, historian, MES)
- Integrated safety and standard control in one CPU [Inference] where the platform provides a safety-rated variant

#### Representative Product Families

Examples include Allen-Bradley CompactLogix, Siemens S7-1500 (standard CPUs) and S7-300 (legacy), Mitsubishi MELSEC iQ-R, Omron NJ/NX, Schneider Modicon M340 and M262, and Beckhoff CX embedded PCs. [Inference] Classification of these as mid range depends on the specific CPU variant.

#### Limitations

- Redundancy is often unavailable or limited to higher variants
- Maximum I/O and module counts still bounded by the CPU and backplane
- Higher cost and larger engineering overhead compared to micro controllers

**Example**

A mid range controller manages a packaging line with these elements:

| Element | Quantity |
| --- | --- |
| Digital inputs | 96 |
| Digital outputs | 64 |
| Analog inputs | 16 |
| Analog outputs | 8 |
| Servo axes (EtherCAT or equivalent) | 4 |
| Remote I/O drops (fieldbus) | 3 |
| HMI connections | 2 |
| SCADA/MES connections | 1 |

The rack contains the CPU, a power supply, digital I/O modules, analog modules, and an Ethernet module for the motion network. Remote drops handle field devices far from the cabinet. Tasks are structured so that motion runs on a fast periodic task (for example, 1 to 4 ms), sequencing on a medium task, and diagnostics and communications on a slower background task.

### Large PLCs

#### Definition and Characteristics

Large PLCs sit at the top of the range, built for plant-wide automation with thousands of I/O points and high availability requirements. Typical capacity exceeds about 1,024 I/O points, and some systems manage tens of thousands of points across distributed networks.

- **Form factor:** Multi-slot racks, extended racks, and chassis with redundant power supplies. Often combined with remote I/O across plant networks.
- **Memory and processing:** Very large program and data memory, multi-core CPUs on newer platforms, and high instruction throughput.
- **Redundancy:** Hot-standby CPU pairs, redundant power, redundant networks, and redundant I/O [Inference] depending on the vendor and variant.
- **Availability:** Hot-swap of modules, online program changes, and extensive self-diagnostics, which support continuous processes.
- **Distributed architecture:** Large I/O counts handled by remote racks and distributed I/O over industrial Ethernet or fieldbus rings.
- **Integration:** Tight coupling with SCADA, DCS-style process libraries, historians, MES, and enterprise systems, with secure communications such as OPC UA.
- **Safety and security:** SIL-rated safety CPUs and integrated cybersecurity features (user authentication, encrypted communication, role-based access) are common [Inference] depending on model and firmware.
- **Motion and process:** Advanced multi-axis motion, extensive PID and advanced process control function blocks.

#### Typical Applications

- Automotive assembly and body shops
- Oil and gas, chemical, and petrochemical processes
- Power generation and distribution
- Large water and wastewater treatment
- Pharmaceutical and food and beverage batch plants
- Steel, paper, and cement operations
- Large material handling and logistics automation

#### Representative Product Families

Examples include Allen-Bradley ControlLogix, Siemens S7-1500 high-end CPUs, S7-400 (legacy), and S7-1500H, Mitsubishi MELSEC iQ-R (process/redundant CPUs), Schneider Modicon M580, Omron NX7, and GE/Emerson PACSystems RX3i and RX7i. [Inference] The boundary between "large PLC" and "Programmable Automation Controller (PAC)" or "DCS controller" is vendor-dependent.

#### Limitations

- High cost for hardware, licensing, and engineering
- Complex configuration, commissioning, and maintenance
- Longer project lead times and a need for specialized skills
- Overkill for small machines or simple automation

**Example**

A water treatment plant uses a redundant large PLC with the following design:

- Two CPUs in hot-standby with synchronized memory and automatic bumpless switchover
- Redundant power supplies and a redundant Ethernet ring
- Remote I/O stations at each process area
- SCADA redundancy and a historian
- Safety-rated controller for emergency shutdown and burner management functions

If the primary CPU fails, the standby takes over within a short, platform-specific switchover time. [Inference] Typical switchover times range from milliseconds to a few hundred milliseconds and should be verified against the vendor datasheet for the exact platform.

### Side-by-Side Comparison

| Feature | Nano | Micro | Mid Range | Large |
| --- | --- | --- | --- | --- |
| Typical I/O points | Up to ~32 | ~32 to 128 | ~128 to 1,024 | 1,024 and above |
| Form factor | Fixed unit | Fixed brick with expansion | Modular rack | Modular, multi-rack, distributed |
| Programming languages | FBD, simple LD | LD, FBD, ST (often more) | Full IEC 61131-3 | Full IEC 61131-3 plus extensions |
| Memory | Very small | Small to moderate | Moderate to large | Very large |
| Embedded networking | Minimal or none | Ethernet and serial | Multiple Ethernet and fieldbus | Multiple redundant networks |
| Motion control | None | Basic pulse outputs | Multi-axis | Advanced coordinated multi-axis |
| Redundancy | None | None | Limited or optional | Common |
| Hot-swap modules | No | Rare | Often | Typical |
| Typical use | Relay replacement | Stand-alone machines | Production lines | Plants and continuous processes |
| Relative cost per I/O point | Highest | High to moderate | Moderate | Lowest at scale |

### Selection Flow

```mermaid
flowchart TD
    A["Start: define application"] --> B{"Total I/O points after spare allowance"}
    B -->|"Up to about 32"| C{"Needs networking, ST, or motion?"}
    B -->|"About 32 to 128"| D{"Needs hot-swap or many axes?"}
    B -->|"About 128 to 1024"| E{"Needs redundancy or continuous operation?"}
    B -->|"Above 1024"| H["Large PLC"]
    C -->|"No"| F["Nano PLC"]
    C -->|"Yes"| G["Micro PLC"]
    D -->|"No"| G
    D -->|"Yes"| I["Mid Range PLC"]
    E -->|"No"| I
    E -->|"Yes"| H
```

### Sizing Fundamentals

#### I/O Counting with Spare Capacity

Count every field signal (discrete inputs, discrete outputs, analog inputs, analog outputs, and any special-function points). Then add spare capacity for future changes. The total required points are:

$$N_{total} = N_{counted} \times (1 + s)$$

where $N_{counted}$ is the counted I/O and $s$ is the spare fraction. A commonly used rule of thumb is $s = 0.15$ to $0.25$. Some specifications require a larger spare allowance.

**Example**

A machine has 24 digital inputs, 16 digital outputs, 4 analog inputs, and 2 analog outputs, so $N_{counted} = 46$. With $s = 0.20$:

$$N_{total} = 46 \times 1.20 = 55.2 \approx 56$$

This places the project in the Micro class.

#### Scan Time Estimation

The scan cycle of a PLC is the repeating sequence of reading inputs, executing the program, and updating outputs. A simplified model of scan time is:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{ovh}$$

where $T_{in}$ is the input update time, $T_{prog}$ is the program execution time, $T_{out}$ is the output update time, and $T_{ovh}$ is system overhead for communications and housekeeping. The program execution time can be roughly estimated as:

$$T_{prog} \approx N_{instr} \times t_{avg}$$

where $N_{instr}$ is the number of instructions executed per scan and $t_{avg}$ is the average execution time per instruction.

**Example**

Assume $N_{instr} = 4000$, $t_{avg} = 0.5\,\mu s$, $T_{in} = 0.5$ ms, $T_{out} = 0.5$ ms, and $T_{ovh} = 1$ ms. Then:

$$T_{prog} = 4000 \times 0.5\,\mu s = 2\text{ ms}$$



$$T_{scan} = 0.5 + 2 + 0.5 + 1 = 4\text{ ms}$$

[Inference] These values are illustrative and not representative of any specific product. Actual instruction times differ by CPU, instruction type (Boolean vs. floating-point), and firmware. Check the manufacturer's performance data.

#### Memory Estimation

Memory demand depends on code size, tag and data count, communications buffers, recipes, and data logging. A practical approach is to take the vendor's reported memory use for a similar project and add a margin of 30 to 50 percent. [Inference] This margin is a common engineering practice rather than a formal standard.

### Selection Factors Beyond I/O Count

- **Environmental ratings:** Operating temperature, vibration, humidity, and hazardous-area approvals can influence the product line regardless of class.
- **Communications architecture:** Required protocols, number of devices, and bandwidth often decide the class more than I/O count does.
- **Motion needs:** The number of axes, synchronization accuracy, and cycle time can push a small-I/O application into a higher class.
- **Safety requirements:** Integrated safety functions may require a particular controller variant.
- **Availability requirements:** Continuous processes may require redundancy and hot-swap.
- **Software and licensing:** Programming software cost and licensing models differ across classes and vendors.
- **Standardization:** A single family across the plant reduces spare parts and training overhead.
- **Lifecycle and support:** Product availability and support timelines vary by vendor, so verify before committing.

### Scalability and Migration

Many vendors offer families that scale across classes, with similar programming environments but different hardware capacity. Typical migration considerations include:

- **Program portability:** Code written in IEC 61131-3 languages is conceptually portable, but vendor-specific libraries, data types, and instructions often require rework.
- **Hardware compatibility:** Modules rarely carry across classes. Plan for new I/O cards, communication modules, and wiring.
- **Network changes:** Moving up may change the protocol or topology, such as from Modbus TCP to PROFINET or EtherNet/IP.
- **Validation:** Re-test timing behavior, retentive data handling, and communication responses after migration.

### Common Pitfalls

- **Selecting only on I/O count:** Ignoring communications, motion, memory, or availability requirements often leads to an undersized choice.
- **No spare capacity:** Exhausting I/O and memory at commissioning leaves no room for changes.
- **Overspecifying:** Choosing a large controller for a small machine inflates cost and complexity.
- **Assuming class boundaries are fixed:** A vendor's "micro" controller may exceed another vendor's "mid range" in some respects.
- **Neglecting expansion limits:** Micro controllers may restrict the number and type of expansion modules.
- **Ignoring scan time effects:** Large programs on slower controllers can produce scan times that break timing-critical logic.

**Key Points**

- PLC size classes (Nano, Micro, Mid Range, Large) are industry conventions, not formal standards.
- Nano PLCs replace relays and timers in small, simple tasks, with fixed I/O and limited programming.
- Micro PLCs provide full programming and moderate I/O in a compact, expandable brick for stand-alone machines.
- Mid Range PLCs use modular racks, richer networking, specialty modules, and faster performance for production lines.
- Large PLCs deliver high I/O capacity, redundancy, hot-swap, and deep integration for plant-wide, high-availability applications.
- Select a class using I/O count with spare capacity, memory, scan performance, networking, motion, safety, availability, and lifecycle needs together.
- Vendor product lines overlap classes, so always verify specifications in the manufacturer's datasheet.

**Conclusion**

Understanding the four controller classes lets an engineer match hardware capability to application demand. Nano controllers suit small logic replacements. Micro controllers suit self-contained machines. Mid Range controllers suit coordinated production systems. Large controllers suit continuous, plant-wide operations with high availability needs. Because boundaries are conventional and vendor-specific, the best practice is to define requirements first (I/O, performance, communications, safety, and availability), add spare capacity, and then validate the choice against the manufacturer's current documentation.

**Related Topics**

- Fixed (Compact) versus Modular PLC Architecture
- PLC Backplanes, Racks, and Power Supplies
- Digital and Analog I/O Module Types
- PLC Scan Cycle and Task Scheduling
- PLC Memory Organization
- Remote and Distributed I/O
- Industrial Networks and Fieldbus Protocols
- Redundant PLC Systems and High Availability
- Safety PLCs and Functional Safety Ratings
- PLC versus PAC versus DCS Comparison
- Controller Sizing and Specification Worksheets
- PLC Platform Migration Planning