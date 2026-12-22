## PLC History and Evolution


### Overview

A **Programmable Logic Controller (PLC)** is a ruggedized, industrial computer that reads inputs, executes a user-written control program stored in memory, and drives outputs to control machines and processes. IEC 61131-1 defines the PLC in essentially these terms: a digital electronic system for industrial environments that stores user instructions for logic, sequencing, timing, counting and arithmetic, and controls machines or processes through digital and analog I/O.

The PLC emerged in the late 1960s as a replacement for hard-wired relay panels. It has since evolved through several generations: microprocessor-based controllers, networked controllers with remote I/O, standardized multi-language programmable controllers, Programmable Automation Controllers (PACs), and today's edge, safety-rated and virtualized controllers. Knowing this history explains why modern PLCs use ladder logic, a cyclic scan model, 24 VDC I/O and rack-based architecture. It also helps engineers maintain, document and migrate the large installed base of legacy controllers that remain in service.

**Key Points**

- The PLC was created to solve a specific industrial problem: relay panels were costly to change, hard to troubleshoot and unreliable at scale. A 1968 General Motors specification triggered its development.
- The first commercial PLC is widely credited to the Modicon 084 (Bedford Associates, 1969). Allen-Bradley independently developed a competing controller at about the same time.
- Ladder logic survives because the first PLCs were designed so electricians who understood relay diagrams could program them.
- Capability growth tracked semiconductor progress: discrete logic, 8-bit microprocessors, 32-bit processors, multicore ARM/x86 processors.
- Standardization (IEC 61131-3 for languages, IEC 61158 and later industrial Ethernet for networks, IEC 61508 for functional safety, IEC 62443 for security) moved the PLC from proprietary islands toward interoperable platforms.
- Current trends are software-defined and virtualized controllers, OPC UA and MQTT connectivity, embedded cybersecurity and tighter IT/OT integration.

[Inference] Dates and attributions in this reference are widely cited approximations. Sources differ on exact release years, and vendor product dates can vary by region and by announcement versus shipment. Verify specific dates against primary vendor or standards-body documentation when precision matters.

---

### Before the PLC: Relay Logic and Hard-Wired Control

#### How Relay Control Worked

Before 1969, industrial sequencing and interlocking were implemented with:

- **Electromechanical relays and contactors**: coil-operated switches whose contacts form AND/OR/NOT logic.
- **Timing relays**: pneumatic or motor-driven delay elements.
- **Drum and cam sequencers and stepping switches**: rotating or stepping devices for fixed sequences.
- **Pushbuttons, limit switches, and pressure switches** as inputs, and **motor starters and solenoids** as outputs.

The logic was physically defined by wiring. Control engineers documented it in **ladder (line) diagrams**, with two vertical power rails and horizontal rungs of contacts and coils. The PLC's ladder logic language is a direct descendant of this notation.

**Example**: a classic motor start/stop circuit with a "seal-in" (holding) contact.

```text
 L1 |----+----[ Start_PB ]----+----[/ Stop_PB ]----( Motor )----| L2
|                       |
      +----[ Motor ]----------+
```

Here `[ ]` is a normally open contact, `[/ ]` is a normally closed contact and `( )` is the relay coil. Pressing `Start_PB` energizes the motor coil. The motor's auxiliary contact then holds the circuit closed after the button is released. Pressing `Stop_PB` breaks the rung.

The same behavior is expressed in Boolean algebra, with $S$ = start pressed, $P$ = stop pressed and $M$ = motor output:

$$M = (S + M)\cdot\overline{P}$$

This equation is the foundation of every PLC seal-in rung, regardless of language.

#### Problems with Relay Panels

| Problem | Consequence |
| --- | --- |
| Logic fixed by wiring | Any change needed rewiring, re-documentation and re-testing |
| Large physical size | Panels with hundreds to thousands of relays consumed floor space and heat budget |
| Contact wear | Mechanical and electrical life limits, with intermittent failures |
| Difficult troubleshooting | Tracing faults through point-to-point wiring was slow |
| Model-year changeovers | In automotive manufacturing, panels were often scrapped and rebuilt for new product lines |
| No data or diagnostics | No ability to log, count or report to higher-level systems |

**Example: relay wear estimate** ([Inference] typical datasheet-class values; real life depends on load, voltage and duty): a relay with a mechanical life of $10^7$ operations that switches once every 5 s accumulates

$$\frac{86{,}400\ \text{s/day}}{5\ \text{s}} = 17{,}280\ \text{operations/day}$$

so it would reach $10^7$ operations in about $10^7 / 17{,}280 \approx 579$ days (about 1.6 years). Electrical life with inductive loads is typically much shorter. High-cycle logic in relays therefore became a recurring maintenance burden.

#### Intermediate Technologies

- **Solid-state ("static") logic modules**: transistor and diode-based logic cards (for example, Siemens' transistor-based SIMATIC logic in the late 1950s). They removed contact wear but were still hard-wired. Changing logic still meant rewiring.
- **Minicomputers**: early industrial computers could run control programs but were expensive, sensitive to the plant environment and required specialist programmers, which made them unsuitable as relay replacements.

---

### The 1968 General Motors Specification

In 1968, General Motors' Hydra-Matic Division issued a request for a "standard machine controller" to replace relay panels. The goal was a controller that could be reprogrammed by plant personnel instead of rewired. The requirements, commonly summarized as the GM (Hydra-Matic) specification, are listed below.

| Requirement | Rationale |
| --- | --- |
| Solid-state, no moving parts for logic | Higher reliability than relays |
| Programmable and reprogrammable in the plant | Eliminate rewiring on model changeover |
| Easy to maintain, with plug-in modules and status indicators | Fast diagnosis and repair by technicians |
| Withstand the industrial environment (dirt, moisture, vibration, electrical noise) | Operate on the factory floor, not in a computer room |
| Smaller than the equivalent relay panel | Save floor and cabinet space |
| Able to communicate with a central data-collection system | Production monitoring and reporting |
| Accept 120 VAC inputs from standard pushbuttons and limit switches | Use the existing field devices |
| Provide 120 VAC outputs at about 2 A for starters and solenoids | Drive existing actuators directly |
| Expandable with minimal changes to the system | Protect investment as machines grew |
| Cost-competitive with relay and solid-state logic | Justify replacement economically |
| Memory expandable to at least 4K words | Allow program growth |

[Unverified] Different sources reproduce this list with slightly different wording and values (for example, memory size). Treat it as a representative summary of the requirements rather than an exact quotation.

---

### Birth of the PLC

#### Modicon 084

- **Bedford Associates**, a Massachusetts engineering firm, responded to the GM requirement. The team is commonly credited as Dick Morley, Michael Greenberg, Tom Boissevain, Jonas Landau and George Schwenk.
- The resulting controller was called the **084**, widely said to be the 84th project of Bedford Associates. It was first delivered and installed in 1969.
- The company founded to commercialize it was named **Modicon**, from "MOdular DIgital CONtroller".
- Design priorities were reliability, field serviceability and programming familiar to electricians. The controller was designed to look like relay ladder logic, so that technicians could read and modify it without learning computer science.

#### Allen-Bradley and Other Early Entrants

- **Allen-Bradley** developed its own programmable controller in parallel, with its first product (a "Programmable Matrix Controller", later the Bulletin 1774 PLC) appearing around 1970 to 1971. [Inference] The exact product naming and years vary by source. Allen-Bradley engineer Odo Struger is commonly credited with popularizing the name "Programmable Logic Controller" (PLC). Other early vendors used "Programmable Controller" (PC), and "PLC" later became the standard term to avoid confusion with the personal computer.
- Digital Equipment Corporation (DEC), Texas Instruments, Square D, General Electric, Westinghouse, Honeywell and others also produced early programmable controllers during the 1970s.

#### Characteristics of First-Generation Controllers

- Processors built from discrete or medium-scale integrated logic, designed specifically for Boolean and relay-like operations.
- Small memories, commonly magnetic-core or early semiconductor RAM, measured in a few thousand words.
- Discrete (on/off) I/O only, mostly 120 VAC.
- Programming through a dedicated programming panel or device, often with ladder-style key entry.
- Large and costly by modern standards, but far smaller and more flexible than the relay panels they replaced.

---

### Timeline of PLC Evolution

| Period | Milestone |
| --- | --- |
| Pre-1968 | Relay logic, drum sequencers, solid-state static logic |
| 1968 | General Motors Hydra-Matic issues its programmable controller specification |
| 1969 | Modicon 084 delivered; PLC lineage begins |
| ~1970–1971 | Allen-Bradley programmable controller (Bulletin 1774) |
| Early to mid-1970s | Microprocessor-based controllers appear; more memory and arithmetic capability; first DCSs (Honeywell and Yokogawa, ~1975) emerge for process control |
| Late 1970s | CRT programming terminals; Modbus serial protocol (1979); Allen-Bradley PLC-2; Siemens SIMATIC S5 (1979) |
| 1980s | Analog I/O, PID and data-handling instructions; remote I/O and proprietary networks; Rockwell International acquires Allen-Bradley (1985); GE Fanuc joint venture (1986); Allen-Bradley PLC-5 (mid-1980s); GM-led MAP (Manufacturing Automation Protocol) effort; PC-based programming software |
| 1990s | IEC 61131-3 first edition (1993); PROFIBUS and DeviceNet fieldbuses; SLC 500 (early 1990s); Siemens S7-300/400 (mid-1990s); ControlLogix platform (late 1990s); OPC Classic (1996); Modbus TCP (1999); PC-based soft PLCs |
| 2000s | Industrial Ethernet (EtherNet/IP, PROFINET, EtherCAT); PAC terminology (early 2000s); integrated motion and safety; IEC 61499 (2005); OPC UA (late 2000s); Siemens S7-1200 (2009) |
| 2010s | Stuxnet (discovered 2010) raises PLC cybersecurity awareness; integrated engineering suites (TIA Portal, Studio 5000); S7-1500 (2012); IEC 61131-3 third edition (2013) with object-oriented extensions; IO-Link standardized (IEC 61131-9); IT/OT convergence, IIoT, MQTT and Sparkplug; TRITON/TRISIS malware (2017) targets safety controllers |
| 2020s | Edge controllers, containerized and virtual PLCs, software-defined automation, OPC UA over TSN and OPC UA Field eXchange efforts, secure-by-design requirements |

(svg_diagram) PLC evolution timeline:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1040 400" role="img" aria-label="PLC Evolution Timeline (svg_diagram)">
<title>PLC Evolution Timeline (svg_diagram)</title>
<rect x="0" y="0" width="1040" height="400" fill="#ffffff" stroke="#999999" />
<text x="520" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">PLC Evolution Timeline (svg_diagram)</text>
<line x1="30" y1="200" x2="1010" y2="200" stroke="#333333" stroke-width="3" />
<circle cx="100" cy="200" r="7" fill="#c28a1e" />
<circle cx="220" cy="200" r="7" fill="#c28a1e" />
<circle cx="340" cy="200" r="7" fill="#3b6ea5" />
<circle cx="460" cy="200" r="7" fill="#3b6ea5" />
<circle cx="580" cy="200" r="7" fill="#4a8a4a" />
<circle cx="700" cy="200" r="7" fill="#4a8a4a" />
<circle cx="820" cy="200" r="7" fill="#6b4aa5" />
<circle cx="940" cy="200" r="7" fill="#6b4aa5" />
<line x1="100" y1="193" x2="100" y2="150" stroke="#333333" stroke-width="1.5" />
<line x1="220" y1="207" x2="220" y2="250" stroke="#333333" stroke-width="1.5" />
<line x1="340" y1="193" x2="340" y2="150" stroke="#333333" stroke-width="1.5" />
<line x1="460" y1="207" x2="460" y2="250" stroke="#333333" stroke-width="1.5" />
<line x1="580" y1="193" x2="580" y2="150" stroke="#333333" stroke-width="1.5" />
<line x1="700" y1="207" x2="700" y2="250" stroke="#333333" stroke-width="1.5" />
<line x1="820" y1="193" x2="820" y2="150" stroke="#333333" stroke-width="1.5" />
<line x1="940" y1="207" x2="940" y2="250" stroke="#333333" stroke-width="1.5" />
<rect x="5" y="50" width="190" height="100" rx="6" fill="#fdf3e1" stroke="#c28a1e" />
<text x="100" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">1968</text>
<text x="100" y="96" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">GM issues specification</text>
<text x="100" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">for a reprogrammable</text>
<text x="100" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">relay replacement</text>
<rect x="125" y="250" width="190" height="100" rx="6" fill="#fdf3e1" stroke="#c28a1e" />
<text x="220" y="274" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">1969</text>
<text x="220" y="296" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Modicon 084 delivered</text>
<text x="220" y="314" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">to GM; Allen-Bradley</text>
<text x="220" y="332" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">develops a rival unit</text>
<rect x="245" y="50" width="190" height="100" rx="6" fill="#eaf2fb" stroke="#3b6ea5" />
<text x="340" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">1970s</text>
<text x="340" y="96" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Microprocessors, RAM,</text>
<text x="340" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">CRT programming, analog</text>
<text x="340" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">and arithmetic functions</text>
<rect x="365" y="250" width="190" height="100" rx="6" fill="#eaf2fb" stroke="#3b6ea5" />
<text x="460" y="274" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">1979</text>
<text x="460" y="296" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Modbus serial protocol</text>
<text x="460" y="314" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">from Modicon; Siemens</text>
<text x="460" y="332" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">SIMATIC S5 launched</text>
<rect x="485" y="50" width="190" height="100" rx="6" fill="#eef7ee" stroke="#4a8a4a" />
<text x="580" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">1993</text>
<text x="580" y="96" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">IEC 61131-3 first edition</text>
<text x="580" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">standardizes LD, FBD,</text>
<text x="580" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">ST, IL and SFC</text>
<rect x="605" y="250" width="190" height="100" rx="6" fill="#eef7ee" stroke="#4a8a4a" />
<text x="700" y="274" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">1999 to 2003</text>
<text x="700" y="296" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Industrial Ethernet:</text>
<text x="700" y="314" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Modbus TCP, EtherNet/IP,</text>
<text x="700" y="332" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PROFINET, EtherCAT</text>
<rect x="725" y="50" width="190" height="100" rx="6" fill="#f3eefb" stroke="#6b4aa5" />
<text x="820" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">2010</text>
<text x="820" y="96" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Stuxnet exposes PLC</text>
<text x="820" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">cyber risk; integrated</text>
<text x="820" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">engineering suites grow</text>
<rect x="845" y="250" width="190" height="100" rx="6" fill="#f3eefb" stroke="#6b4aa5" />
<text x="940" y="274" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">2020s</text>
<text x="940" y="296" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Edge and virtual PLCs,</text>
<text x="940" y="314" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">OPC UA, MQTT, IT/OT</text>
<text x="940" y="332" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">convergence</text>
<text x="520" y="385" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555555">Dates are widely cited approximations; vendor and standard release dates vary by source.</text>
</svg>

Technology lineage:

```mermaid
flowchart LR
    A["Hard-wired relay logic (pre-1968)"] --> B["Solid-state static logic (1960s)"]
    A --> C["Programmable controller (1969)"]
    B --> C
    C --> D["Microprocessor PLC (1970s to 1980s)"]
    D --> E["Networked PLC with remote I/O (1980s to 1990s)"]
    E --> F["IEC 61131-3 multi-language PLC (1990s to 2000s)"]
    F --> G["PAC and PC-based soft PLC (2000s)"]
    F --> H["Industrial Ethernet PLC (2000s)"]
    G --> I["Edge and virtual PLC (2010s to 2020s)"]
    H --> I
    A --> J["DCS for process control (mid-1970s)"]
    J -.->|"convergence"| G
```

---

### Generations of PLC Technology

[Inference] The table below is a simplified generalization. Actual products overlapped across generations, and vendors advanced at different rates.

| Generation | Approx. Period | Processor | Memory | Programming | I/O and Communications | Typical Traits |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 1969 to mid-1970s | Discrete or MSI logic, custom processor | Magnetic core, early semiconductor RAM | Ladder entered on dedicated programming panel | Local discrete I/O (120 VAC); minimal communications | Relay replacement, Boolean logic, timers and counters |
| 2 | Mid-1970s to 1980s | 8-bit and 16-bit microprocessors, bit-slice | CMOS RAM with battery backup, EPROM | Ladder on CRT terminals, mnemonics, handhelds | Analog I/O, remote I/O, serial and proprietary networks | Arithmetic, data handling, PID, larger systems |
| 3 | 1990s | 16/32-bit processors, ASICs | Larger RAM, flash | PC-based IEC 61131-3 tools, symbolic and tag-based addressing | Fieldbuses (PROFIBUS, DeviceNet), early Ethernet, modular racks | Multiple languages, richer diagnostics, networking |
| 4 | 2000s | 32-bit RISC (including ARM) and x86, multiprocessor | Flash, megabyte-scale | Integrated engineering suites, libraries | Industrial Ethernet, integrated motion and safety, embedded web servers | PAC convergence of logic, motion, process and data |
| 5 | 2010s to present | Multicore ARM and x86 | Large RAM, flash and removable storage | Object-oriented IEC 61131-3, version control, simulation, digital twins | OPC UA, MQTT, TSN, embedded security | Edge, containers, cloud connectivity, virtual controllers |

---

### Hardware Evolution

#### Processors

- **Generation 1**: purpose-built logic hardware executed ladder-style Boolean operations. Instruction sets were limited to relay-like contacts, coils, timers and counters.
- **1970s onward**: general-purpose microprocessors (8-bit devices from the era such as the 8080, Z80 and 6800 families, and bit-slice processors) enabled arithmetic, data movement, comparison, shifts and subroutines.
- **1990s to 2000s**: 32-bit processors and ASICs accelerated bit and word instructions, with dedicated hardware for Boolean processing in some product lines.
- **2010s onward**: multicore ARM and x86 processors support real-time tasks alongside non-real-time services (web servers, databases, OPC UA, container runtimes).

#### Memory

| Technology | Era | Characteristics |
| --- | --- | --- |
| Magnetic core | Early 1970s | Non-volatile but bulky and costly |
| CMOS RAM with lithium battery | Late 1970s to 1990s | Fast, requires battery maintenance; program lost if the battery fails |
| EPROM and EEPROM | 1980s on | Non-volatile program backup; slow to modify |
| Flash | 1990s on | Non-volatile program and data storage; limited write cycles |
| Larger DRAM and SRAM, retentive memory | 2000s on | Supports large programs, tag databases and data logging |
| FRAM and MRAM-type retentive memory | 2010s on in some products | [Inference] Fast, high-endurance retention without batteries; adoption varies by vendor |

Battery-backed RAM explains why legacy maintenance checklists still include "replace CPU battery" and why a lost program after a power cycle is a classic legacy-system failure mode.

#### Input/Output

- **Originally**: 120 VAC discrete inputs and outputs, matching GM's requirement.
- **Over time**: 24 VDC became dominant (and is defined in IEC 61131-2 for PLC equipment). Analog 4–20 mA and 0–10 V I/O, thermocouple and RTD inputs, high-speed counters, pulse outputs, encoder and motion modules were added.
- **Architecture**: monolithic units gave way to modular racks with backplanes, then to **remote and distributed I/O** connected over fieldbus or Ethernet, and finally to **IO-Link** device-level communication (standardized in IEC 61131-9).
- **Isolation and diagnostics**: optical isolation, channel-level diagnostics, wire-break detection and hot-swap modules became standard features.

#### Form Factors

| Form factor | Description | Typical use |
| --- | --- | --- |
| Brick/compact | Integrated CPU, power, and fixed I/O in one unit | Small machines, simple systems |
| Modular rack | CPU, power supply and I/O modules on a backplane | Large machines and plants |
| DIN-rail modular | Compact modules on a rail with bus connectors | General machine control |
| Micro/nano | Very small, low I/O count | Embedded or simple tasks |
| Industrial PC and embedded controller | x86 or ARM computers running a real-time runtime | PAC, soft PLC, edge applications |

#### Scan Time Improvement

The PLC executes a repeating **scan cycle**: read inputs, execute the program, write outputs, and handle communications and housekeeping. The scan time is approximately

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{ovh}$$

where $T_{prog} = N \cdot t_{instr}$ for $N$ instructions of average execution time $t_{instr}$, and $T_{ovh}$ covers communications and system tasks.

The worst-case delay from an input change to the corresponding output response in a simple cyclic scan is approximately

$$T_{resp,max} \approx 2\,T_{scan} + T_{filter} + T_{out\_delay}$$

because an input that changes just after it was sampled waits nearly one full scan to be read, and its effect is written at the end of the following scan.

**Example**: a 10,000-bit-instruction program, with illustrative (not product-specific) instruction times.

| Era (illustrative) | $t_{instr}$ | $T_{prog}$ |
| --- | --- | --- |
| Early microprocessor PLC | 10 µs | $10{,}000 \times 10\ \mu s = 100$ ms |
| 1990s PLC | 1 µs | 10 ms |
| Modern high-performance CPU | 50 ns | 0.5 ms |

A scan of 100 ms was adequate for sequencing a transfer line but not for high-speed packaging or motion. This explains the move toward faster processors, dedicated motion hardware, interrupt-driven tasks and high-speed I/O modules.

#### Environment and Power

Early PLCs prioritized noise immunity, wide operating temperature ranges, vibration resistance and tolerance of supply disturbances. Those requirements remain in standards (for example IEC 61131-2 for equipment requirements and tests) and continue to separate PLCs from office computers.

---

### Software and Programming Evolution

#### From Panel Keys to IDEs

| Stage | Approach |
| --- | --- |
| 1970s | Dedicated programming panels and handheld programmers, with relay-ladder or mnemonic entry |
| Late 1970s to 1980s | CRT-based industrial terminals with graphic ladder display |
| 1980s to 1990s | PC-based programming software, offline editing, document printing, and online monitoring |
| 1990s to 2000s | IEC 61131-3 development environments with symbolic tags and libraries |
| 2010s onward | Integrated engineering suites (hardware configuration, networks, HMI, safety, drives), simulation, version control, and virtual commissioning |

#### Standardization: IEC 61131-3

Early PLC programming was vendor-specific. Each manufacturer had its own instruction set, addressing and mnemonics, which made skills and code non-portable. **PLCopen** (founded in 1992) and the IEC working groups produced **IEC 61131-3**, first published in 1993, with later editions in 2003 and 2013.

| Language | Abbreviation | Nature |
| --- | --- | --- |
| Ladder Diagram | LD | Graphical, relay-contact style |
| Function Block Diagram | FBD | Graphical, data-flow style |
| Structured Text | ST | Textual, Pascal-like high-level language |
| Instruction List | IL | Textual, assembly-like (deprecated in the third edition) |
| Sequential Function Chart | SFC | Graphical, state and step sequencing |

The third edition (2013) added object-oriented extensions such as classes, methods, interfaces and namespaces. [Inference] Support for specific features varies by vendor, and many platforms implement only a subset of the standard or add proprietary extensions, so portability between vendors is partial.

**IEC 61499** (first edition 2005, second 2012) defines an event-driven function block model for distributed automation. It is used in research and a limited set of industrial products, and open-source frameworks such as Eclipse 4diac implement it. [Inference] Industrial adoption remains much narrower than IEC 61131-3.

**Example**: the same motor seal-in logic across generations. The stop input is treated as TRUE when pressed to keep the example simple. Field practice wires stop circuits as normally closed (fail-safe), which inverts the logic.

*Relay-derived ladder (graphical)*: Start OR Motor, AND NOT Stop, then Motor coil.

*Allen-Bradley style mnemonic (vendor-specific text form)*:

```text
SOR BST XIC Start_PB NXB XIC Motor BND XIO Stop_PB OTE Motor EOR
```

*Mitsubishi MELSEC-style mnemonic (vendor-specific)*:

```text
LD  X0
OR  Y0
ANI X1
OUT Y0
```

*IEC 61131-3 Instruction List (legacy)*:

```text
LD  Start_PB
OR  Motor
ANDN Stop_PB
ST  Motor
```

*IEC 61131-3 Structured Text*:

```pascal
Motor := (Start_PB OR Motor) AND NOT Stop_PB;
```

**Output**: in every representation, `Motor` turns ON when `Start_PB` is pressed, stays ON through the seal-in path after release, and turns OFF when `Stop_PB` is pressed. Mnemonic syntax and instruction names differ by vendor and software version, so verify against the target platform's documentation.

#### Program Organization Evolution

- **Early**: a single linear program of rungs scanned top to bottom, with numeric addresses.
- **Later**: subroutines, interrupt and periodic tasks, user-defined data types, function blocks, libraries and tag-based (symbolic) addressing.
- **Modern**: modular, reusable, object-oriented code, unit testing and simulation, source control (for example Git) integration, and code review practices borrowed from software engineering. [Inference] Adoption of these practices varies widely across plants and vendors.

---

### Communications and Networking Evolution

Early PLCs worked as isolated controllers, with wiring from each field device to a rack. As plants grew, communications evolved in layers: controller-to-controller, controller-to-remote-I/O, controller-to-field-device and controller-to-enterprise.

| Technology | Approx. Date | Notes |
| --- | --- | --- |
| Modbus RTU/ASCII | 1979 | Simple master/slave serial protocol from Modicon; remains widely used |
| Allen-Bradley Data Highway family | Early 1980s | Proprietary peer-to-peer and programming networks |
| MAP (Manufacturing Automation Protocol) | 1980s | GM-led effort for open factory networking; limited long-term adoption |
| PROFIBUS | Late 1980s to 1990s | German-origin fieldbus, later standardized internationally |
| CAN and CANopen | Late 1980s to 1990s | Automotive-origin bus adapted to automation |
| DeviceNet | Mid-1990s | CAN-based device network, now managed by ODVA |
| OPC (Classic) | 1996 | Windows COM-based data access between PLCs and software |
| Modbus TCP | 1999 | Modbus over Ethernet |
| EtherNet/IP | 2000 | CIP over standard Ethernet (ODVA) |
| PROFINET | 2003 | Industrial Ethernet from the PROFIBUS community |
| EtherCAT | 2003 | High-speed Ethernet-based fieldbus (Beckhoff and EtherCAT Technology Group) |
| OPC UA | Late 2000s (IEC 62541) | Platform-independent, secure information modeling and transport |
| IO-Link | 2000s; IEC 61131-9 in 2013 | Point-to-point sensor/actuator communication |
| MQTT and Sparkplug | 2010s | Lightweight publish/subscribe for IIoT and cloud integration |
| TSN with OPC UA | 2010s to present | Deterministic Ethernet extensions for converged networks; [Inference] adoption is still maturing |

[Inference] The proliferation of fieldbuses in the 1990s (sometimes called the "fieldbus wars") led to multiple parallel standards in IEC 61158 and IEC 61784 instead of a single universal bus. Industrial Ethernet reduced but did not eliminate that fragmentation.

---

### Standards Evolution

| Standard | Approx. First Publication | Scope |
| --- | --- | --- |
| IEC 61131 series | Early 1990s | PLC definitions, equipment requirements, programming languages (Part 3), communications, functional safety guidance, and IO-Link (Part 9) |
| IEC 61131-3 | 1993 (editions 2003, 2013) | Programming languages |
| IEC 61158 and IEC 61784 | Late 1990s to 2000 | Fieldbus protocols and communication profiles |
| IEC 61508 | Late 1990s to 2000 | Functional safety of electrical, electronic and programmable systems (SIL concept) |
| IEC 61499 | 2005 | Function block architecture for distributed systems |
| IEC 62443 | 2000s onward | Industrial automation and control system cybersecurity |
| IEC 62541 | Around 2010 onward | OPC UA |
| IEEE 802.1 TSN family | 2010s | Time-sensitive Ethernet mechanisms |

[Inference] A further revision cycle of IEC 61131-3 may be underway. Check the IEC catalog for the current edition before citing it in compliance work.

---

### Vendor and Market Landscape

| Lineage | Summary |
| --- | --- |
| Modicon | Founded 1968 to 1969 from Bedford Associates; acquired by Gould (1977), then AEG, and later became part of Schneider Electric (mid-1990s); Modbus originated here |
| Allen-Bradley | Early PLC competitor; acquired by Rockwell International in 1985; now Rockwell Automation (PLC-2, PLC-5, SLC 500, MicroLogix, ControlLogix, CompactLogix; Studio 5000 software) |
| Siemens | Transistor-logic origins in the 1950s; SIMATIC S5 (1979), S7 family (1990s), S7-1200 (2009), S7-1500 (2012); TIA Portal engineering environment |
| GE Fanuc | Joint venture formed in 1986; later GE Intelligent Platforms; the PACSystems line later moved to Emerson [Inference: ownership details have changed over time] |
| Japanese vendors | Mitsubishi Electric (MELSEC), Omron (SYSMAC), Fanuc, Keyence and others with strong positions in machine control |
| PC-based and open-runtime vendors | Beckhoff (PC-based control since the 1980s, TwinCAT in the 1990s), B&R (later part of ABB), Phoenix Contact, WAGO, and CODESYS-based ecosystems |

CODESYS, an IEC 61131-3 programming and runtime system first released in the 1990s by 3S-Smart Software Solutions, is licensed to many device manufacturers. It is one reason many different brands share a similar programming experience.

---

### PLCs, DCS, SCADA and PAC Convergence

- **Distributed Control Systems (DCS)**, introduced in the mid-1970s by vendors such as Honeywell and Yokogawa, targeted continuous process industries with integrated operator stations, process-oriented control blocks and redundancy. **PLCs** targeted discrete manufacturing with fast logic and low cost.
- **SCADA** (Supervisory Control and Data Acquisition) software provided supervisory visualization and data collection above PLC and RTU networks.
- Over time PLCs gained analog handling, PID, redundancy and process libraries. DCS products gained discrete and sequential control. The boundary blurred, especially in hybrid industries such as food, pharmaceuticals and batch processing.
- **Programmable Automation Controller (PAC)** is a term introduced by the ARC Advisory Group in the early 2000s to describe controllers that combine PLC reliability with PC-class processing, multiple control disciplines (logic, motion, process), open networking and a single tag database. [Inference] The term is partly marketing, and many modern PLCs satisfy the same description.

---

### Safety and Cybersecurity Evolution

#### Functional Safety

- Early PLCs were not designed for safety-critical functions. Emergency stops and interlocks remained hard-wired through safety relays.
- **Safety PLCs** and safety-rated modules emerged in the 1990s and 2000s with redundant processors, diagnostic coverage and certified function blocks, assessed against IEC 61508 (SIL) and ISO 13849 (performance level).
- Modern controllers combine standard and safety logic in the same platform, using separate certified safety tasks and safety protocols (for example, black-channel communication over standard networks).

#### Cybersecurity

- Early PLC networks were isolated, and protocols such as Modbus were designed without authentication or encryption. Security relied on physical access control and air gaps.
- **Stuxnet** (discovered in 2010) demonstrated that malware could modify PLC logic on Siemens controllers and hide the changes from engineering tools. **TRITON/TRISIS** (2017) targeted a safety instrumented system controller. These events shifted PLC security from a niche concern to a mainstream design requirement.
- Modern practices include role-based access control, project and firmware signing, secure boot, encrypted communications (for example OPC UA security modes and TLS), network segmentation, and alignment with IEC 62443 ([Inference] the extent of built-in security features varies by product and firmware version).

---

### Modern Evolution: Soft, Edge and Virtual PLCs

#### Soft PLC and PC-Based Control

A **soft PLC** runs the PLC runtime (scan engine, I/O drivers, communications) as software on an industrial PC or embedded device, usually with a real-time kernel or hypervisor extension. Benefits include high computational power, integration with databases and vision systems, and flexible hardware. Challenges include determinism, operating system patching, and lifecycle management.

#### Edge and Containerized Controllers

- **Edge controllers** pair deterministic control with local analytics, protocol gateways and cloud connectivity.
- **Containerized and virtual PLCs** run the control runtime inside containers or virtual machines on industrial servers. Several vendors and initiatives (including the Open Process Automation Forum and its O-PAS standard, started in 2016 for process industries) promote vendor-neutral, software-defined control. [Inference] Real-time performance depends on the host scheduler, hypervisor configuration, network determinism (for example, TSN), and I/O architecture, so adoption for fast or safety-critical loops is cautious and application-specific.
- **Digital twins and virtual commissioning** use simulated plants to test PLC code before deployment, reducing commissioning time and risk.

#### Open-Source and Open Architectures

Projects such as OpenPLC (an open-source IEC 61131-3 runtime) and Eclipse 4diac (IEC 61499) provide low-cost or research-oriented alternatives. [Inference] They are used mainly in education, prototyping and niche applications, and support for industrial certification and long-term vendor-backed maintenance is generally limited compared with commercial platforms.

#### Data, Analytics and AI

PLCs increasingly publish structured data (OPC UA information models, MQTT/Sparkplug topics) to historians, MES, and cloud analytics. [Speculation] Machine-learning-assisted code generation, anomaly detection and adaptive control may be integrated more closely with PLC platforms. The safety-critical, deterministic control loop is likely to remain in conventionally verified logic, with AI used for advisory, monitoring and optimization tasks.

---

### Why the PLC Won: Economics and Capability

#### Cost Crossover Model

For a given control task, a relay panel's cost scales with the number of relay functions, while a PLC has a fixed base cost plus a per-I/O cost.

$$C_{relay} = n\,(c_r + c_w), \qquad C_{PLC} = C_0 + m\,c_{io}$$

where $n$ is the number of relays, $c_r$ the cost per relay, $c_w$ the wiring and labor cost per relay, $C_0$ the base cost of the CPU, power supply and software, $m$ the number of I/O points and $c_{io}$ the cost per I/O point. The break-even relay count is

$$n^{*} = \frac{C_0 + m\,c_{io}}{c_r + c_w}$$

**Example** (illustrative values, not historical prices): $C_0 = 600$ USD, $m = 32$, $c_{io} = 15$ USD, and $c_r + c_w = 25$ USD.

$$n^{*} = \frac{600 + 32 \times 15}{25} = \frac{1080}{25} = 43.2$$

The PLC becomes cheaper at about 44 relays. The crossover occurs at lower relay counts as PLC prices fall, and the PLC also wins on flexibility. If a logic change costs 8 hours of rewiring and re-documentation in a relay panel but 0.5 hours of editing in a PLC, the 7.5-hour saving per change dominates over the equipment's life.

#### Capability Advantages

- Reprogramming without rewiring.
- Built-in timers, counters, arithmetic, comparison and sequencing.
- Online monitoring, forcing and diagnostics.
- Data logging and communication with supervisory systems.
- Compact size, lower heat dissipation and consistent behavior.
- Documentation, backup and version management of logic.

---

### Practical Legacy Systems and Migration

Many plants still operate controllers from the 1980s and 1990s. Engineers need to read old documentation, source spare parts and plan migrations.

#### Address Conventions Across Generations

| Platform (era) | Input | Output | Internal bit / word | Timer |
| --- | --- | --- | --- | --- |
| Allen-Bradley PLC-5 (1980s) | `I:012/03` | `O:013/05` | `B3:0/1`, `N7:0` | `T4:0` |
| Allen-Bradley SLC 500 (1990s) | `I:1/0` | `O:2/0` | `B3:0/0`, `N7:0` | `T4:0` |
| Siemens S5, STEP 5 (German mnemonics) | `E 0.0` | `A 4.0` | `M 10.0`, `DW 5` | `T 1` |
| Siemens S7-300/400 (classic) | `I0.0` | `Q4.0` | `M10.0`, `MW20` | `T1` |
| Mitsubishi MELSEC FX | `X0` (octal) | `Y0` (octal) | `M0`, `D0` | `T0` |
| IEC 61131-3 generic | `%IX0.0` | `%QX0.0` | `%MX0.0`, `%MW0` | Function block instance |
| Logix-style tag-based | `Local:1:I.Data.0` or alias | `Local:2:O.Data.0` or alias | Named tags (`Conveyor_Run`) | `TIMER` tag |

**Example**: decoding the PLC-5 address `I:012/03`. `I` is the input image file, `012` encodes rack 01 and I/O group 2 (octal numbering), and `/03` is terminal bit 03. A technician can trace this address to a specific input module slot and terminal on the field wiring drawing. Address-to-terminal mapping rules differ by platform, module density and addressing mode, so verify against the platform manual.

#### Obsolescence and Migration Strategies

| Strategy | Description | Advantages | Risks |
| --- | --- | --- | --- |
| Run to obsolescence with spares | Keep the system, stock spares, back up programs | Lowest initial cost | Spare scarcity, expertise loss, counterfeit parts |
| Refurbished or third-party support | Buy tested used parts or service contracts | Fast, low change risk | Finite supply, variable quality |
| Partial migration (CPU or network) | New CPU with adapters that keep legacy I/O and wiring | Shorter outage, reuse of field wiring | Legacy I/O remains aging, adapter compatibility limits |
| Full like-for-like migration | New controller and I/O with converted code | Modern support and diagnostics | Outage time, conversion errors, cost |
| Re-engineering | Redesign architecture and code | Best long-term structure, standards alignment | Highest cost and time, requires current requirements |

```mermaid
flowchart TD
    A["Legacy PLC platform identified"] --> B["Inventory hardware, firmware, programs, networks, spares"]
    B --> C{"Obsolescence risk high?"}
    C -- No --> D["Monitor lifecycle, stock spares, back up programs"]
    C -- Yes --> E{"Select strategy"}
    E --> F["Partial migration: keep legacy I/O"]
    E --> G["Full like-for-like migration"]
    E --> H["Re-engineer control architecture"]
    F --> I["Convert or rewrite code, map addresses"]
    G --> I
    H --> I
    I --> J["Simulate and test: scan behavior, timers, data types, communications"]
    J --> K["Plan cutover and rollback"]
    K --> L["Commission, verify, document"]
    L --> M["Archive legacy program and update spares policy"]
```

#### Common Migration Pitfalls

- **Automatic conversion preserves old limitations**: converted code can be hard to read and may carry legacy addressing, hidden dependencies or workarounds for old hardware limits.
- **Scan and task model differences**: older PLCs typically scanned one program linearly, while newer controllers use multiple tasks with different priorities and periods. Timing-sensitive logic can behave differently.
- **Data type and arithmetic differences**: 16-bit integers, BCD values, floating-point formats and overflow behavior can differ between platforms.
- **Timer and counter semantics**: time bases, resolution and accumulated-value behavior may vary by vendor and model.
- **Communication differences**: legacy serial and proprietary networks need gateways or redesign, and protocol timing may differ.
- **Undocumented behavior**: older systems often rely on forced bits, unusual ordering or operator practices that were never written down.

[Inference] Behavior differences vary by source and target platforms and firmware versions, so migration plans should include simulation and factory acceptance testing against the specific products involved.

---

### Worked Examples

**Example 1: Estimating the age and design intent of an installed controller**

- **Situation**: a plant has a controller with a battery-backed CMOS RAM, a CRT-based programming terminal in its documentation set, 120 VAC discrete I/O and an RS-232 programming port.
- **Interpretation**: these features are characteristic of second-generation (roughly late 1970s to 1980s) controllers. The design was optimized for ladder programming, local I/O and serial communications, not for IEC 61131-3 languages or Ethernet.
- **Practical consequences**: the program's logic is probably bit-oriented and address-based with limited documentation. Spare parts and programming tools are scarce, so the first actions are to back up the program (and verify the backup), replace the CPU battery on schedule, and document I/O.

**Example 2: Response time of a legacy versus a modern controller**

- **Given**: an input must trigger an output within 50 ms. The input filter is 5 ms and the output delay is 2 ms.
- **Legacy**: scan time 25 ms, so $T_{resp,max} \approx 2(25) + 5 + 2 = 57$ ms, which exceeds 50 ms.
- **Modern**: scan time 4 ms, so $T_{resp,max} \approx 2(4) + 5 + 2 = 15$ ms.
- **Result**: the legacy controller cannot reliably meet the requirement without a hardware interrupt, a faster task, or a dedicated high-speed I/O path. Faster scan cycles from newer processors directly improve worst-case response.

**Example 3: Choosing between a relay panel and a PLC for a small retrofit**

- **Requirement**: a 20-relay interlocking panel that will probably change twice a year.
- **Analysis**: using the crossover model with the earlier illustrative values ($n^{*} \approx 44$), the relay panel is cheaper at first purchase. Including change costs, two changes per year at 7.5 hours saved each is 15 hours per year of avoided labor, so a PLC (or a compact smart relay) is likely the better lifecycle choice. Where a very small fixed function is needed and will never change, a relay or smart relay remains valid.

---

### Common Mistakes and Best Practices

**Common mistakes**

- Treating the PLC as just "a computer", and ignoring its cyclic scan model and its robustness requirements.
- Assuming code and hardware from different eras behave the same, especially timers, data types, and scan order.
- Failing to back up programs and documentation for legacy controllers, or relying on a single copy.
- Letting CPU batteries lapse in battery-backed systems.
- Migrating code by automatic conversion alone, without simulation or a test plan.
- Assuming old networks are secure because they are "isolated".
- Believing that IEC 61131-3 compliance alone guarantees portability between vendors.

**Best practices**

- Maintain a lifecycle register of installed PLCs: model, firmware, status (active, mature, discontinued), spare stock and support options. Vendor lifecycle terminology varies.
- Keep verified, versioned backups of programs, configuration and documentation, stored off the controller.
- Plan migrations before spare parts run out, and include simulation, a cutover plan and a rollback plan.
- Use structured, documented, tag-based code with consistent naming for new work.
- Apply segmentation, access control and firmware management to PLCs of any age.
- Choose standards-based interfaces (IEC 61131-3, OPC UA, IEC 61508/62443-aligned designs) to reduce future lock-in, while recognizing their practical limits.

**Conclusion**

The PLC evolved from a 1968 requirement to replace costly, inflexible relay panels into a standardized, networked, safety-capable and increasingly software-defined industrial platform. Its defining features (ladder logic, the scan cycle, rugged modular I/O, field-reprogrammability) came directly from that original problem. Each later advance (microprocessors, analog and data handling, fieldbuses, IEC 61131-3, Ethernet, integrated safety, security, and virtualization) extended the platform while preserving continuity with the electricians' relay diagrams that started it. Understanding this history helps engineers read legacy systems, plan migrations and evaluate new technologies critically.

**Related Topics**

- PLC architecture: CPU, memory, I/O modules, power supply and backplane
- The PLC scan cycle and execution model
- IEC 61131-3 languages in depth (LD, FBD, ST, SFC, IL)
- Relay logic and ladder diagram fundamentals
- Industrial networking: Modbus, PROFIBUS, EtherNet/IP, PROFINET, EtherCAT, OPC UA
- PAC, soft PLC, edge and virtual PLC architectures
- Functional safety (IEC 61508, safety PLCs, SIL and performance level)
- ICS/OT cybersecurity (IEC 62443, secure PLC configuration)
- Legacy PLC migration planning and lifecycle management
- DCS, SCADA and MES integration with PLCs
- IEC 61499 and distributed automation