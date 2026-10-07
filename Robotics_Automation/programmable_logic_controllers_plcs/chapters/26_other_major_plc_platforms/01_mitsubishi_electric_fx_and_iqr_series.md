## Mitsubishi Electric FX and iQ-R Series


### Overview

**Mitsubishi Electric** offers two major PLC families under its **MELSEC** brand that occupy different positions in the portfolio:

- **MELSEC iQ-F (FX5U, FX5UC, FX5UJ, FX5S)** and its predecessors **FX3 (FX3U, FX3G, FX3S, FX3GE, FX3UC)** and **FX2N/FX1N**: compact, brick-style controllers with embedded I/O for machine-level and small-to-medium applications. The term "FX series" commonly covers these generations.
- **MELSEC iQ-R (R00, R01, R02, R04, R08, R16, R32, R120 CPUs, and others)**: modular, rack-based, high-performance controllers for large and complex systems, with multi-CPU, process, safety, and redundant variants, and a multi-network architecture.

Both families are programmed with Mitsubishi engineering software (GX Works3 for iQ-F and iQ-R, GX Works2 for FX3 and Q/L series, GX Developer for legacy systems) and support IEC 61131-3 languages plus Mitsubishi-specific instructions. Model names, specifications, module catalogs, software versions, and lifecycle status change over time. Verify current data in the Mitsubishi Electric FA site manuals, product catalogs, and discontinuation notices before design or purchase.

**Key Points**

- **FX** = compact, embedded I/O, cost-efficient, expandable through extension modules and adapters. **iQ-R** = modular base unit, multiple CPU options, high speed, large memory, and extensive network support.
- **Device addressing** (X, Y, M, D, T, C, and others) is the core memory model, rather than the fully symbolic tag model of Logix. Labels (symbolic variables) are supported in GX Works3 and GX Works2.
- **SLMP** (Seamless Message Protocol) and **MC protocol** provide a common third-party access method to MELSEC devices over Ethernet and serial.
- **CC-Link IE** (TSN, Field, Control) is Mitsubishi's industrial Ethernet family, along with **CC-Link** (fieldbus).
- FX3 and earlier program files are not directly compatible with iQ-F and iQ-R; migration tools and manual rework are required.

### Family Positioning

```mermaid
flowchart TB
    MEL["Mitsubishi Electric MELSEC PLCs"]
    MEL --> FX["FX family (compact)"]
    MEL --> IQR["iQ-R (modular, high-end)"]
    MEL --> IQF["iQ-F (compact, current FX generation)"]
    MEL --> QL["Q / L series (previous modular generation)"]
    FX --> FX3["FX3U / FX3G / FX3S / FX3GE / FX3UC"]
    FX --> FX2["FX2N / FX1N (legacy)"]
    IQF --> F5U["FX5U / FX5UC"]
    IQF --> F5UJ["FX5UJ"]
    IQF --> F5S["FX5S"]
    IQR --> STD["Programmable controller CPUs: R00 to R120"]
    IQR --> SAFE["Safety CPUs: R08SFCPU, R16SFCPU, R32SFCPU, R120SFCPU"]
    IQR --> PROC["Process CPUs: R08PCPU to R120PCPU"]
    IQR --> RED["Redundant systems"]
    IQR --> MOT["Motion CPUs: R16MTCPU, R32MTCPU"]
    IQR --> CNC["C Controller and CNC CPU variants"]
```

| Attribute | FX (FX3 / iQ-F) | iQ-R |
| --- | --- | --- |
| Form factor | Compact main unit with embedded I/O | Base unit with power supply, CPU, and modules |
| Typical scale | Small machines, tens to a few hundred I/O | Medium to very large systems; thousands of I/O |
| Software | GX Works2 (FX3), GX Works3 (iQ-F) | GX Works3 |
| Languages | Ladder, ST (iQ-F and FX3U with GX Works2), FBD/LD (iQ-F), SFC | Ladder, ST, FBD/LD, SFC |
| Embedded Ethernet | iQ-F: yes; FX3: via extension | CPU: built-in Ethernet on most CPUs |
| Multi-CPU | No | Yes, up to four CPU modules on a base [verify limits per model] |
| Safety / process / redundancy | Limited (safety through external safety relays or FX-compatible safety modules) | Safety CPUs, process CPUs with redundant configurations |
| Lifecycle | FX3 mature and gradually replaced by iQ-F; iQ-F is current | Current generation |

### FX Series Hardware

#### Generations

| Generation | Examples | Notes |
| --- | --- | --- |
| **FX1S / FX1N / FX2N** | FX1N-24MR, FX2N-48MR | Legacy; widespread installed base |
| **FX3 series** | FX3U, FX3UC, FX3G, FX3GE, FX3S | FX3U is the high-end model; FX3G and FX3S are cost-focused; FX3UC is a compact connector-type |
| **iQ-F series** | FX5U, FX5UC, FX5UJ, FX5S | Current generation; faster, more memory, built-in Ethernet and RS-485, high-speed I/O; programmed in GX Works3 |

#### Model Naming (Typical Pattern)

```plaintext
FX3U-32MR/ES-A
|   |  ||  | |
|   |  ||  | +-- Power supply (A = 100-240 V AC)
|   |  ||  +---- Terminal type / sink-source (ES = terminal block, sink/source)
|   |  |+------- Output type: R relay, T transistor, S triac
|   |  +-------- M = main unit
|   +----------- Total I/O points (32)
 +--------------- Series
```

The suffix meaning differs between generations. Consult the product manual for the exact catalog code.

#### FX5U (iQ-F) Key Characteristics

| Feature | Typical Value or Description | Notes |
| --- | --- | --- |
| I/O points on the main unit | 32, 64, or 80 points | Extended by modules and adapters up to the system limit |
| Program capacity | Up to about 64K steps | Verify against the model specification |
| Embedded communications | Ethernet, RS-485; additional serial and Ethernet via adapters | SLMP, MODBUS/TCP, and CC-Link IE Field Basic on some models |
| High-speed I/O | High-speed counters and pulse outputs (up to 200 kpps on embedded, higher with high-speed pulse I/O modules) | Positioning through built-in instructions |
| Extension | Extension adapters (left side) and extension modules (right side) | Analog, temperature, network modules |
| Special features | SD memory card slot, real-time clock, built-in positioning for multiple axes | Detail varies by model |

The exact I/O counts, memory sizes, and pulse output frequencies vary by model and firmware. Check the FX5 User's Manual (Hardware).

#### System Configuration (FX5U)

```mermaid
flowchart LR
    ADP["Extension adapters (left): communication, analog"] --- MAIN["FX5U main unit (CPU + power + I/O)"]
    MAIN --- EM1["Extension I/O module"]
    EM1 --- EM2["Intelligent function module (analog, temperature, network)"]
    EM2 --- EM3["Further extension modules"]
    MAIN -->|"Ethernet"| NET["SLMP / MODBUS TCP / CC-Link IE Field Basic"]
    MAIN -->|"RS-485"| SER["Serial devices, inverters"]
    MAIN -->|"Pulse outputs"| SRV["Servo / stepper drives"]
```

### iQ-R Series Hardware

#### System Architecture

An iQ-R system consists of a **base unit** (main base with optional extension bases), a **power supply module**, one or more **CPU modules**, and I/O, intelligent function, and network modules.

```mermaid
flowchart LR
    subgraph MAIN["Main base unit (R35B, R38B, R312B and similar)"]
        PS["Power supply (R61P, R62P, R63P)"]
        CPU["CPU module (RnCPU)"]
        DI["Digital input (RX40C7, RX10)"]
        DO["Digital output (RY40NT5P)"]
        AD["Analog (R60ADV8, R60DAV8)"]
        NM["Network module (RJ71EN71, RJ71GN11)"]
    end
    subgraph EXT["Extension base unit"]
        EM1["I/O and intelligent modules"]
    end
    MAIN -->|"Extension cable"| EXT
    NM --> ETH["Ethernet / CC-Link IE TSN / CC-Link IE Field"]
```

The catalog numbers above are illustrative examples. Verify the current module list in the MELSEC iQ-R module configuration manuals.

#### CPU Modules

| CPU Type | Examples | Purpose |
| --- | --- | --- |
| **Programmable controller CPU** | R00CPU, R01CPU, R02CPU, R04CPU, R08CPU, R16CPU, R32CPU, R120CPU | General control, from entry-level to large capacity |
| **Enhanced CPU** | R04ENCPU, R08ENCPU, R16ENCPU, R32ENCPU, R120ENCPU | CPU with built-in CC-Link IE (for example, CC-Link IE Field or TSN) network |
| **Safety CPU** | R08SFCPU, R16SFCPU, R32SFCPU, R120SFCPU | Safety programs alongside standard control |
| **Process CPU** | R08PCPU, R16PCPU, R32PCPU, R120PCPU | Process control instructions and redundancy |
| **SIL2 Process CPU** | R08PSFCPU and similar | Process safety applications [verify current lineup] |
| **Motion CPU** | R16MTCPU, R32MTCPU | Multi-axis motion (SSCNET III/H) |
| **C Controller** | R12CCPU-V | Runs C/C++ programs on VxWorks alongside the sequencer |
| **CNC CPU** | R16NCCPU and related | Integrated CNC and PLC |

Program capacity, execution speed (for example, basic instruction processing of the order of nanoseconds on higher CPUs), and device memory sizes scale with the CPU model. Consult the CPU module user's manual for exact figures.

#### Multiple CPU System

- An iQ-R base can hold multiple CPU modules (for example, a sequencer CPU and a motion CPU) that share data through **multiple CPU shared memory** and **CPU buffer memory** and exchange it at defined refresh timing.
- CPU numbering (CPU No.1 to No.4) is determined by slot position; No.1 is the control CPU that manages the system settings.
- Synchronization options allow the CPUs to coordinate their scan and refresh, which matters for motion.

#### Base Units and Power Supplies

| Item | Description |
| --- | --- |
| Main base | Holds power supply, CPU(s), and modules; model names indicate the slot count (for example, R35B for five slots) |
| Extension base | Adds slots via extension cable; multiple extension levels are supported up to a system limit |
| Power supply | Sized to the total current draw of the modules on the base; redundant power supply bases exist for high availability |

$$I_{5V,total} = \sum_{m} I_{5V,m} \leq I_{5V,supply}$$

The 5 V internal current consumption of all modules on a base must not exceed the power supply capacity. Module consumption is specified in the module manuals.

### Programming Environment

| Software | Targets | Notes |
| --- | --- | --- |
| **GX Works3** | iQ-R, iQ-F, and (with limitations) others | Current environment; labels, structured data, function blocks, and library support |
| **GX Works2** | FX3, Q, L series | Legacy programming for FX3 |
| **GX Developer** | FX, A, Q series | Older tool for legacy systems |
| **GX LogViewer, GX Simulator3** | Data logging and offline simulation | Simulator is used for logic tests without hardware |
| **MELSOFT Navigator / iQ Works** | System-level engineering | Integrates GX Works, MT Works, GT Works, and other tools |

#### Programming Languages

| Language | Availability | Typical Use |
| --- | --- | --- |
| **Ladder Diagram (LD)** | All | Discrete logic |
| **Structured Text (ST)** | iQ-R, iQ-F, and FX3U (GX Works2) | Calculations, loops, data handling |
| **Function Block Diagram (FBD/LD)** | iQ-R, iQ-F | Continuous control |
| **Sequential Function Chart (SFC)** | iQ-R and some iQ-F, FX3 | Step-based sequencing |
| **Instruction List (IL)** | FX3 and legacy | Older style; not the default in newer tools |

### Device Memory and Addressing

Mitsubishi PLCs use a **device** memory model with letter-coded areas and numbered elements.

| Device | Name | Type | Notes |
| --- | --- | --- | --- |
| **X** | Input relay | Bit | Address notation is octal on FX3 and iQ-F (X0 to X7, X10 to X17), and hexadecimal on iQ-R (X0 to XF, X10 to X1F) |
| **Y** | Output relay | Bit | Same numbering convention as X |
| **M** | Internal relay | Bit | Decimal numbering |
| **L** | Latch relay | Bit | Retentive internal relay |
| **SM / SD** | Special relay / special register | Bit / Word | System status and control |
| **D** | Data register | Word (16 bit) | General storage; two consecutive registers form a 32-bit value |
| **W** | Link register | Word | Used for network data exchange |
| **B** | Link relay | Bit | Used for network data exchange |
| **T / ST** | Timer / Retentive timer | Contact, coil, current value | Time base defined by the CPU |
| **C / LC** | Counter / Long counter | Contact, coil, current value | 16-bit and 32-bit types |
| **R / ZR** | File register | Word | Extended storage |
| **Z / LZ** | Index register | Word / Double word | Indirect addressing |
| **P / I** | Pointer / Interrupt pointer |  | Jump labels and interrupt entries |

**Notation notes**

- Bit devices can be grouped into words with **digit specification** (for example, `K4M0` treats M0 to M15 as a 16-bit value).
- **Index modification** adds an index register to a device address (for example, `D0Z0`) for array-style access.
- iQ-R and iQ-F extend the memory with **32-bit and 64-bit** operations and floating-point (single and double precision) types.

**Example addresses**

```plaintext
X0           Input point 0 (octal numbering on FX; hex on iQ-R)
Y10          Output point 8 (FX octal numbering)
M100         Internal relay 100
D200         Data register 200
K4M0         16-bit word formed from M0 to M15
D0Z0         Indirect: D(0 + Z0)
T5 K100      Timer 5 with preset K100 (100 x time base)
```

#### Labels (Symbolic Variables)

GX Works3 and GX Works2 allow **labels** that abstract devices:

| Label Type | Scope |
| --- | --- |
| **Global label** | Accessible from all programs in the project |
| **Local label** | Accessible only within one program or function block |
| **Structure** | User-defined data grouping (GX Works3) |
| **Array** | Indexed collection of a data type |

Labels let the compiler allocate devices automatically or assign them to fixed device addresses when the program must expose fixed addresses to HMIs or external systems.

### Program Organization

#### iQ-R and iQ-F (GX Works3)

| Element | Description |
| --- | --- |
| **Program file** | Container of program blocks, executed according to execution type |
| **Execution types** | Initial (runs once at start), scan (every scan), fixed scan (periodic), event (interrupt-driven), standby |
| **Program block** | Subdivision of a program file |
| **Function (FUN)** | Reusable logic with no internal memory |
| **Function block (FB)** | Reusable logic with instance memory |
| **Interrupt program** | Runs on an interrupt pointer (I) event |
| **Module labels** | Automatically created labels for module parameters and I/O, such as those of intelligent function modules |

#### FX3 (GX Works2)

- A main program, subroutines called by `CALL Pn`, and interrupt routines at `Inn` pointers.
- Program capacity and structure options depend on the model.

#### Scan Cycle

```mermaid
flowchart LR
    A["END processing / refresh"] --> B["Input refresh"]
    B --> C["Program execution (0 step to END)"]
    C --> D["Output refresh"]
    D --> E["Communication and system service"]
    E --> A
```

The scan time is bounded by the **watchdog timer** setting. If a scan exceeds it, the CPU raises an error and stops. Refresh timing and I/O behavior for direct access (using `DX`/`DY` or the `RFS` and `COM` instructions on FX) differ by model.

### Example Program

**Motor start/stop with feedback supervision (ladder, textual sketch)**

```plaintext
Rung 1: Start/stop latch
| X0 (Start) |--+--| /X1 (Stop) |--| /M10 (Fault) |----( Y0 Motor )--|
|              |
| Y0 |---------+

Rung 2: Feedback timer
| Y0 |--| /X2 (Run feedback) |-------------------------( T0 K30 )--|

Rung 3: Latch fault when timer expires
| T0 |-----------------------------------------------( SET M10 )--|

Rung 4: Reset fault
| X3 (Reset) |--------------------------------------( RST M10 )--|
```

`K30` at a 100 ms time base yields a 3 s timeout. The time base and timer syntax differ by CPU family (for example, `T0 K30` on FX3 with a 100 ms base versus `OUT T0 K300` with a 10 ms base on iQ-F, depending on the timer type). Verify the timer resolution in the manual.

**Structured Text example (iQ-R / iQ-F, GX Works3)**

```pascal
// Scale a 12-bit analog raw value (0..4000) to 0.0..100.0 percent
IF (RawMax - RawMin) <> 0 THEN
    Level_Pct := (INT_TO_REAL(Raw_In - RawMin) / INT_TO_REAL(RawMax - RawMin)) * 100.0;
END_IF;

IF Level_Pct > HighLimit THEN
    Alarm_High := TRUE;
ELSE
    Alarm_High := FALSE;
END_IF;
```

Data conversion function names and the analog raw range depend on the module and the GX Works3 version. The example is illustrative.

### Communication and Networks

#### Overview

| Network / Protocol | FX (iQ-F) | iQ-R | Notes |
| --- | --- | --- | --- |
| **Ethernet (built-in)** | Yes | Yes (on most CPUs) | SLMP, MC protocol, MODBUS/TCP, socket communication, FTP, and web functions vary by model |
| **CC-Link IE TSN** | Via specific modules | Yes (RJ71GN11 and CPU-integrated variants) | TSN-based Ethernet fieldbus with a master/local/device architecture |
| **CC-Link IE Field** | Basic version on some models | Yes | Gigabit deterministic Ethernet for I/O and devices |
| **CC-Link IE Control** | No | Yes | Controller-to-controller backbone |
| **CC-Link (V1 / V2)** | Via extension modules | Yes (RJ61BT11) | Serial fieldbus, remote I/O and devices |
| **Serial (RS-232 / RS-485)** | Yes (adapters and built-in RS-485) | Via serial communication modules | MELSEC protocols, MODBUS RTU, inverter communication, non-procedural protocol |
| **EtherNet/IP, PROFINET** | Limited or via gateways | Via dedicated modules such as RJ71EIP91 | Availability varies by module and version |
| **SSCNET III/H** | No | Via motion modules and Motion CPUs | Servo network for MR-J4 amplifiers |
| **OPC UA** | Limited | Via OPC UA server modules such as RD81OPC96 | Vendor-neutral data exchange |
| **MQTT / database connectivity** | Limited | Via information modules such as RD81MES96 and RD81DL96 | Verify the module lineup |

#### SLMP and MC Protocol

**SLMP (Seamless Message Protocol)** is a request/response protocol used by external devices to read and write MELSEC devices over Ethernet, and it is the common access method for CC-Link IE-compatible devices. The **MC protocol** is the earlier, related protocol, available in 1E, 3E, and 4E frame formats.

| Frame | Typical Use |
| --- | --- |
| **1E** | FX3 series and older units |
| **3E** | Q, L, iQ-R, and iQ-F |
| **4E** | Adds a serial number for request-response matching |

**Example: 3E frame read request (binary, illustrative)**

```plaintext
50 00           Subheader (request)
00              Network number
FF              PLC number
FF 03           Request destination module I/O number
00              Request destination module station number
0C 00           Request data length
10 00           Monitoring timer
01 04           Command: batch read (device)
00 00           Subcommand: word units
64 00 00        Head device number (100)
A8              Device code (D)
0A 00           Number of points (10)
```

Field values and byte order (little-endian) follow the SLMP reference manual. Verify against the manual for the exact CPU and frame type before implementing.

#### Ethernet Configuration in GX Works3

1. In the **Navigation** window, open **Parameter > Module Parameter > Ethernet Port** (iQ-R and iQ-F).
2. Set the **IP address**, **subnet mask**, and **default gateway** under **Own Node Settings**.
3. Configure **External Device Configuration** to define connected devices (SLMP connection, MODBUS/TCP, socket, or predefined protocol).
4. Set **Communication Data Code** (binary or ASCII) if applicable.
5. Write the parameters to the CPU and **reset or power-cycle** the CPU so the new settings take effect.

#### CC-Link IE Field Basic on iQ-F

`CC-Link IE Field Basic` provides cyclic master-station capability through the built-in Ethernet port on some iQ-F models, suited to connecting a limited number of remote stations without a dedicated network module. Station count and features are limited compared to the full CC-Link IE Field. Verify model support in the manual.

#### Network Configuration Concepts (iQ-R)

- **Network parameters** define the network type, station type (master/local, or device), and **link refresh** ranges that copy link devices (**RX/RY/RWr/RWw** and **LB/LW**) to CPU devices.
- The **cyclic transmission** section defines the link device areas shared between stations.
- **Transient transmission** (SLMP, message send) handles on-demand access.
- Set **link refresh** carefully, since it impacts scan time and data consistency.

### Motion and Positioning

| Platform | Capability |
| --- | --- |
| **FX3U / FX3G / FX3S** | Pulse train output (Y0 to Y3 on transistor types, up to 100 kpps on basic units), positioning instructions (`PLSY`, `PLSR`, `DRVI`, `DRVA`, `ZRN`) |
| **FX5U** | Built-in positioning function with multi-axis pulse output and table-based positioning; higher-speed pulse outputs using high-speed pulse I/O modules |
| **iQ-R with simple motion module** | `RD77MS`, `RD77GF` modules for multi-axis servo control over SSCNET III/H or CC-Link IE Field |
| **iQ-R with Motion CPU** | R16MTCPU and R32MTCPU for synchronized multi-axis motion with MELSOFT MT Works2 |

$$f_{pulse} = \frac{v \times N_{ppr}}{60}$$

Here $f_{pulse}$ is the required pulse frequency (Hz), $v$ the motor speed (rpm), and $N_{ppr}$ the pulses per revolution set at the drive. **Example**: at 3000 rpm and 4000 pulses per revolution, $f_{pulse} = 200{,}000$ pulses per second, or 200 kpps, which sets a lower bound for the pulse output capability.

### Safety and Redundancy (iQ-R)

| Feature | Description |
| --- | --- |
| **Safety CPU** | Runs a safety program alongside the standard program in a single system; supports safety I/O modules and safety network communication over CC-Link IE Field |
| **Safety standards** | Designed to meet functional safety standards such as IEC 61508 and ISO 13849-1 at declared levels; the achievable level depends on the complete safety function |
| **Redundant system** | Redundant CPUs with tracking cables and redundant power for process control (Process CPU redundancy) |
| **Safety validation** | The safety program requires its own verification, signature, and access control; follow the safety manual |

Safety ratings apply to the complete safety function and not to a single component. Validate the design against the applicable standards and the manufacturer's safety manual.

### Diagnostics and Troubleshooting

| Tool | Use |
| --- | --- |
| **CPU LEDs** | RUN, ERR, and BAT indicators for quick status |
| **GX Works3 Module Diagnostics / System Monitor** | Shows module status, errors, and the error history |
| **Event history** | Time-stamped events, operations, and errors stored in the CPU (iQ-R, iQ-F) |
| **Special relay and register (SM / SD)** | Error codes, scan time, clock data, and system status accessible from logic |
| **Device / Buffer Memory Batch Monitor** | Online monitoring of device and module memory |
| **Data logging** | Built-in data logging to SD card on iQ-R and iQ-F (model-dependent) |
| **Simulator (GX Simulator3)** | Offline testing |

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| CPU ERR LED on, stopped | Program or parameter error, watchdog timeout, or a module fault | Read the error code in Diagnostics, correct, and clear |
| Module not recognized | Incorrect system parameter (module configuration) or a faulty module or base | Compare the module configuration with actual hardware, and reseat modules |
| Network station not communicating | Wrong IP or station number, cable fault, or unmatched network parameters | Verify network parameters, run the network diagnostics, and check cabling |
| Battery error (BAT LED) | Backup battery depleted | Replace the battery according to the manual, with power on where the manual permits |
| Values lost after power cycle | Device not latched, or the battery is exhausted | Assign the data to latched device ranges or file registers, and check the battery |
| Scan time exceeded | Heavy loops, excessive link refresh, or a poorly sized program | Optimize the program, review link refresh settings, and raise the watchdog only after analysis |
| Cannot connect from GX Works3 | Wrong connection target, IP settings, or a firewall | Verify **Connection Destination**, IP settings, and the port in the network path |

Error code numbers and LED behavior differ by CPU family and firmware. Consult the relevant troubleshooting manual.

### Security

| Feature | Description |
| --- | --- |
| **Program and data protection** | Password-protected access to the CPU (remote password, file password) |
| **Security key authentication** | iQ-R and iQ-F support security keys that restrict program transfer to authorized users |
| **IP filter** | Restrict which IP addresses may access the CPU |
| **Remote password** | Restricts communication through Ethernet and other modules to authenticated clients |
| **Disable unused services** | Turn off unused ports and functions such as FTP or web servers if not required |
| **Network segmentation** | Use firewalls and VLANs between control and enterprise networks |

Older FX3 systems have limited protection features. Apply network-level controls and follow IEC 62443 guidance.

### Migration Considerations

| From | To | Notes |
| --- | --- | --- |
| FX3U / FX3G | FX5U (iQ-F) | Conversion tools exist in GX Works3; verify unsupported instructions, device numbering, and special device differences |
| FX2N | FX3U or FX5U | Instruction and device compatibility is generally close for basic ladder, but special function modules differ |
| Q series | iQ-R | Conversion in GX Works3, with I/O and network module replacement; existing Q-series modules can be reused through an extension base in some configurations [verify compatibility] |
| L series | iQ-R or iQ-F | Consider the scale and network requirements |

Review timers, high-speed counters, positioning, special modules, communication settings, and interrupt logic manually after conversion.

### Selection Guidance

| Requirement | Suggested Family | Reason |
| --- | --- | --- |
| Small machine, low I/O, cost-sensitive | FX5S or FX5UJ | Compact and economical |
| Machine with built-in positioning and Ethernet | FX5U | Embedded Ethernet, high-speed I/O, and positioning |
| Large system, many I/O, high speed | iQ-R | Modular scaling and multi-CPU |
| Integrated safety or process control | iQ-R Safety or Process CPU | Certified options and redundancy |
| Multi-axis synchronized motion | iQ-R with Motion CPU | SSCNET III/H and motion CPU |
| Maintaining legacy machines | FX3 series | Plan migration to iQ-F |

### Best Practices

- Define the **device allocation plan** (X, Y, M, D, and link devices) up front, and keep a documented map for HMI and third-party access.
- Use **labels and structures** in GX Works3 for readability, and assign fixed device addresses where external systems require them.
- Use **function blocks** for repeated equipment, with comments on all interfaces.
- Reserve **latched and file-register areas** deliberately for retained data.
- Keep **network parameters, IP plans, and station numbers** in a controlled document.
- Enable **security keys, remote passwords, and IP filters** where supported.
- Back up **projects and CPU parameters** regularly, and store the software version with each backup.
- Test logic in **GX Simulator3** before online changes.
- Maintain battery replacement schedules for CPUs that use a backup battery.
- Verify **firmware, GX Works3 version, and module compatibility** using the manufacturer's compatibility notes.

### Summary

**Conclusion**

Mitsubishi Electric's FX family (FX3 and the current iQ-F) provides compact, cost-efficient controllers with embedded I/O, built-in positioning, and Ethernet for machine-level applications. The iQ-R series provides a modular, high-performance platform with multi-CPU capability, safety, process, motion, and CNC variants, and a broad set of CC-Link IE network options. Both use a device-based memory model, labels for symbolic programming, and GX Works3 as the primary engineering tool, with SLMP and the MC protocol serving as common external access methods. Effective use depends on disciplined device allocation, correct network and module parameter configuration, careful migration of legacy programs, and layered security.

**Related Topics**

- GX Works3 project structure, labels, and function blocks
- MELSEC device memory, indexing, and digit specification
- SLMP and MC protocol implementation for third-party integration
- CC-Link IE TSN, Field, and Control network configuration
- iQ-F built-in positioning and high-speed counter configuration
- iQ-R multiple CPU systems and shared memory
- Simple Motion modules and Motion CPU with SSCNET III/H
- iQ-R Safety CPU programming and validation
- Process CPU and redundant system configuration
- Migrating FX3 and Q-series programs to iQ-F and iQ-R
- GOT HMI integration with MELSEC controllers
- MELSEC security keys, remote passwords, and IP filtering