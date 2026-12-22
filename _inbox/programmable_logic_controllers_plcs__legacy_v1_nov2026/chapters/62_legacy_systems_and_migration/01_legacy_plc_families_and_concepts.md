## Legacy PLC Families and Concepts


### Prerequisites and Learning Progression

Understanding legacy PLC families depends on a few foundations. Each is listed with a short refresher so the later sections rest on firm ground.

| Prerequisite | Why it is needed first | Refresher |
| --- | --- | --- |
| Relay ladder logic and hard-wired control | Early PLCs were designed to replace relay panels, and their design choices make sense only in that light. | A relay panel implements logic with coils and contacts wired together. Changing the logic means changing the wiring. |
| PLC scan cycle | Legacy behavior (timing, instruction order, race conditions) comes from the scan. | A PLC repeatedly reads inputs, executes the program, and writes outputs. |
| Memory types | Legacy platforms differ greatly in how they store programs and data. | *Volatile* memory loses content without power. *Non-volatile* memory keeps it. Terms such as RAM, EPROM, EEPROM, and flash describe particular technologies. |
| Number systems | Legacy addressing and data often use octal, hexadecimal, and BCD. | Octal uses digits 0 to 7, hexadecimal uses 0 to 9 and A to F, and BCD (binary-coded decimal) encodes each decimal digit in four bits. |
| Serial communication basics | Legacy networks were mostly serial or proprietary. | Serial links such as RS-232 and RS-485 send bits one after another over a small number of conductors. |
| Basic I/O types | Legacy I/O is discrete or analog, with fixed voltage and current conventions. | Discrete I/O is on or off. Analog I/O represents a continuous quantity as a number. |

**Learning progression used in this reference**

1. We need to define what "legacy" means and why these systems still exist first, because every later decision depends on that context.
2. Then the original design concepts of early PLCs, because they explain the quirks of the families that followed.
3. Then the major legacy families and their architectural traits, because migration planning starts with identifying what exists.
4. Then legacy memory, addressing, I/O, networking, and programming, because these are where migration difficulty concentrates.
5. Then risks, support options, and assessment, because they connect the technical picture to decisions.

### Starting Concrete: One Controller, Thirty Years Old

Consider a stamping press controlled by a PLC installed in the early 1990s. The CPU, a few I/O modules, and a serial programming link are all still in service. The original programmer retired long ago. The program exists on a floppy disk, a laptop running an obsolete operating system, and a printed ladder listing in the cabinet door.

Three questions show why legacy knowledge matters:

1. **Can it be repaired?** Only if replacement modules, repair services, or a compatible substitute exist.
2. **Can it be understood?** Only if someone can read its program, addressing scheme, and documentation.
3. **Can it be replaced safely?** Only if its behavior, including timing and quirks the process relies on, is understood well enough to reproduce.

```mermaid
flowchart LR
    A["Legacy PLC in service"] --> B{"Can it be repaired?"}
    A --> C{"Can it be understood?"}
    A --> D{"Can it be replaced safely?"}
    B -->|"Spares, repair, or substitute exist"| E["Sustain"]
    B -->|"No"| F["Risk accumulates"]
    C -->|"Software, documentation, skills exist"| E
    C -->|"No"| F
    D -->|"Behavior documented"| G["Migrate"]
    D -->|"Behavior unknown"| F
```

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Legacy system** | A control system still in service whose technology is old enough that spares, support, tools, or skills are scarce or at risk. The age threshold is not fixed. |
| **Obsolete** | A product the manufacturer no longer sells. Often stated as "end of sale" or "discontinued." |
| **End of support** | The point after which a manufacturer no longer provides service, repair, or technical help. |
| **Lifecycle** | The sequence of stages a product passes through, from introduction to withdrawal. Stage names vary by vendor. |
| **Brownfield** | A project in an existing, operating installation. |
| **Greenfield** | A project in a new installation with no existing system. |
| **Proprietary** | Owned by a vendor and not openly specified. Legacy PLC networks and protocols were often proprietary. |
| **Fixed (compact, brick) PLC** | A PLC with CPU, power supply, and a set number of I/O points in one unit. |
| **Modular PLC** | A PLC built from separate modules in a rack. |
| **Rack / chassis / backplane** | The frame and bus that hold modules and carry power and data between them. |
| **Remote I/O** | I/O modules located away from the CPU and connected by a network or dedicated link. |
| **Scan time** | The time for one pass through the scan cycle. |
| **Data table** | A structured memory area, in many legacy PLCs, organized by file type and element numbers. |
| **Word / bit addressing** | Referring to memory as 16-bit words or as individual bits within words. |
| **Retentive memory** | Memory areas kept across power loss. |
| **Hand-held programmer** | A dedicated device used to enter and edit programs, common in early and small PLCs. |
| **Mnemonic / Instruction List** | A text-based programming form using short codes for instructions. |
| **Migration** | Moving a control function from a legacy system to a newer platform. |
| **Retrofit / modernization** | Replacing or upgrading parts of an existing system, which may be partial. |
| **Emulation / compatibility mode** | A newer product that imitates an older one's behavior or interfaces. |

### What "Legacy" Means and Why It Persists

There is no universal age at which a PLC becomes legacy. Practical indicators are:

| Indicator | Example |
| --- | --- |
| Vendor lifecycle status | The product is discontinued or at end of support |
| Spare availability | New spares are unavailable, and used spares carry risk |
| Software availability | The programming software needs an operating system or hardware that is no longer maintained |
| Skills | Few people remain who can program or troubleshoot it |
| Documentation | Drawings and program documentation are missing or inaccurate |
| Interfaces | It cannot connect to modern networks, historians, or security tools |

**Why legacy PLCs remain in service**

| Reason | Explanation |
| --- | --- |
| Reliability | Many legacy controllers have operated for decades with few faults. |
| Cost and downtime | Replacement requires engineering, procurement, installation, and an outage. |
| Process risk | A running process has known behavior, and any change risks new faults. |
| Rewiring cost | Field wiring and terminations can cost more than the controller. |
| Validation cost | Regulated or safety-related processes may need re-validation after change. |
| Low priority | Systems that work are often not seen as urgent. |
| Unknown content | Nobody is sure what the program does, which makes replacement feel dangerous. |

**Key Points**

- Longevity is evidence of robust design and good maintenance, but it also concentrates risk, since the installed base ages together.
- The decision to keep, support, or replace is a risk and cost decision, not only a technical one.

### Origins: The Concepts Early PLCs Were Built Around

Programmable controllers emerged in the late 1960s as a replacement for relay panels in industrial automation. The commonly cited origin is a requirement from the automotive industry for a controller that could be reprogrammed without rewiring, that was designed for the plant environment, and that maintenance staff could understand. Specific dates and company attributions in popular histories vary, so treat precise historical claims as approximate and confirm them in primary sources.

**Design goals and their consequences**

| Original goal | Resulting design trait | Effect that persists in legacy systems |
| --- | --- | --- |
| Replace relay logic | Ladder diagram programming | Ladder remains the dominant legacy language |
| Be understood by electricians | Symbols like contacts and coils, rung-based layout | Logic is often written in a relay-panel style |
| Survive the plant floor | Rugged hardware, isolated I/O, wide temperature and noise tolerance | Many legacy units remain physically robust |
| Be reprogrammable | Memory that can be edited | Programs are stored in different memory types by era |
| Be simple and deterministic | Cyclic scan, limited instruction sets | Behavior is predictable but ordered by program position |
| Be modular and serviceable | Rack-based modules with indicators | Hot-pluggable and field-repairable designs in some families |

**Early instruction philosophy**

Early PLCs had limited instruction sets, often just relay-style contacts, coils, timers, counters, and simple data moves. Math, data handling, and PID control were added in later generations. As a result, legacy programs often implement complex behavior with awkward combinations of simple elements, and migration requires understanding the *intent*, not just translating instructions.

### Generations of PLC Technology

The following grouping is a teaching simplification. Real products overlap, and vendors introduced features at different times.

| Generation (approximate) | Typical characteristics |
| --- | --- |
| **Early (late 1960s to 1970s)** | Discrete logic or early microprocessor designs, relay-style ladder, small memory, hand-held or dedicated programming terminals, discrete I/O only, limited or no networking |
| **Microprocessor era (late 1970s to 1980s)** | Larger memory, analog I/O, math and data instructions, proprietary remote I/O and peer networks, personal-computer-based programming appearing, EPROM and battery-backed RAM storage |
| **Networked era (1990s)** | Modular families with many I/O types, specialty modules (motion, counters, PID), proprietary and early open fieldbuses, Windows-based programming software, multiple languages |
| **Open-standards era (late 1990s onward)** | Adoption of IEC 61131-3 languages, Ethernet-based protocols, tag-based programming, flash storage, richer diagnostics |

**What changes across the generations**

| Aspect | Earlier | Later |
| --- | --- | --- |
| Addressing | Fixed memory addresses, often octal | Symbolic tags, structured data |
| Program storage | EPROM, battery-backed RAM | Flash, memory cards |
| Programming | Hand-held or dedicated terminal | Software on a general-purpose computer |
| Networking | Proprietary serial or token-passing | Ethernet and open protocols |
| Diagnostics | Indicator lights | Detailed diagnostic buffers and web access |
| Languages | Ladder, mnemonic | Five IEC 61131-3 languages |

### Architectural Families of Legacy PLCs

Rather than listing every product, it is more useful to understand the architectural patterns that recur across vendors. Product names, catalog numbers, and lifecycle dates differ and change, so verify specifics in current manufacturer documentation before acting on them.

**1. Fixed (compact) controllers**

| Trait | Description |
| --- | --- |
| Form | CPU, power supply, and a fixed I/O count in one housing |
| Typical use | Small machines, simple sequencing |
| Expansion | Limited, sometimes through add-on units |
| Programming | Hand-held programmers or early PC software |
| Migration view | Often the easiest to replace, because function is small and I/O count is low |

**2. Small modular (rack-based) controllers**

| Trait | Description |
| --- | --- |
| Form | Rack or base unit with a limited number of slots |
| Typical use | Mid-sized machines and process sections |
| Expansion | Additional racks or remote I/O |
| Migration view | Moderate effort, with I/O card mapping as the main work |

**3. Large modular controllers**

| Trait | Description |
| --- | --- |
| Form | Multi-slot chassis, often with multiple racks and remote I/O links |
| Typical use | Production lines and plant-wide control |
| Memory | Larger program and data space, extensive data tables |
| Migration view | High effort, with extensive logic, I/O, and network interconnection |

**4. Redundant legacy systems**

| Trait | Description |
| --- | --- |
| Form | Dual CPUs and sometimes dual networks with a synchronization link |
| Typical use | Processes where an outage is costly |
| Migration view | Requires planning for failover behavior and a synchronized cutover |

**5. Distributed controllers on proprietary networks**

| Trait | Description |
| --- | --- |
| Form | Multiple controllers linked by a vendor network, often with peer messaging |
| Typical use | Plant sections coordinated across a site |
| Migration view | The network, not just the controllers, must be replaced or bridged |

**6. PC-based and early soft logic**

| Trait | Description |
| --- | --- |
| Form | Control software on an industrial PC, sometimes with proprietary I/O cards |
| Typical use | Machines needing integrated computing |
| Migration view | Operating system obsolescence and driver support are central issues |

**Vendor ecosystem patterns (general)**

Major automation vendors each built long-lived families with distinct addressing conventions, instruction sets, and networks. For example, North American families commonly used file-based data tables with letter-prefixed addresses, while European families commonly used area-based addressing with letter prefixes for inputs, outputs, markers, and data blocks, and Japanese families commonly used device-letter addressing with octal or hexadecimal numbering for I/O. [Unverified] These are generalizations drawn from common practice, and individual families deviate. Always read the manual for the specific family before assuming a convention.

### Legacy Memory Organization

Memory design is one of the biggest differences between legacy and modern PLCs.

**Memory technologies**

| Technology | Property | Typical legacy role |
| --- | --- | --- |
| **Core memory** | Non-volatile magnetic storage | Some very early controllers |
| **Battery-backed RAM (CMOS)** | Volatile memory kept alive by a battery | Program and retained data |
| **EPROM** | Erasable by ultraviolet light, then reprogrammed | Fixed program storage |
| **EEPROM** | Electrically erasable | Program backup, parameter storage |
| **Flash** | Electrically erasable, block-oriented | Later program and data storage |
| **Memory card or cartridge** | Removable storage module | Program transfer and backup |

**Battery-related risk**

Many legacy CPUs hold the program or retained data in battery-backed RAM. If the battery fails while power is off, the program may be lost.

$$t_{battery} \approx \frac{C_{battery}}{I_{backup}}$$

where $C_{battery}$ is the battery capacity and $I_{backup}$ is the backup current draw.

**Example**

A lithium battery of 1000 mAh supplying a backup current of 5 µA gives:

$$t_{battery} \approx \frac{1000\ \text{mAh}}{0.005\ \text{mA}} = 200{,}000\ \text{h} \approx 22.8\ \text{years}$$

This ideal figure ignores self-discharge, temperature effects, and shelf life, so real battery life is shorter and manufacturers specify replacement intervals that are far more conservative. The practical rule is to follow the manufacturer's replacement schedule and to check battery status indicators.

**Checkpoint 1.** A battery has a capacity of 600 mAh and the backup draw is 10 µA. What is the ideal backup time in hours? (Answers at the end.)

**Memory structure patterns**

| Pattern | Description | Example addressing idea |
| --- | --- | --- |
| **Fixed memory map** | Memory divided into areas with fixed purposes (inputs, outputs, internal bits, registers) | Inputs at one address range, outputs at another |
| **File-based data table** | Memory organized into numbered files by data type (output, input, status, bit, timer, counter, integer, float) | A file-type letter, a file number, an element number, and a bit number |
| **Area-based memory** | Separate areas with prefix letters (input, output, memory bit, data) | Prefix letter, byte number, bit number |
| **Register-based memory** | Numbered 16-bit registers holding data and bit-packed status | A register number with a bit position |

**Word size and number ranges**

Many legacy PLCs use 16-bit words. The range of a 16-bit word depends on its interpretation:

| Interpretation | Range |
| --- | --- |
| Unsigned | 0 to 65,535 |
| Signed (two's complement) | −32,768 to +32,767 |
| BCD | 0 to 9,999 (four decimal digits) |

The unsigned range comes from $2^{16} - 1 = 65{,}535$, and the signed range from $-2^{15}$ to $2^{15}-1$.

**Why this matters in migration**

- A legacy counter or accumulator that rolls over at a 16-bit limit may produce behavior the process depends on.
- A migrated program using 32-bit values may not roll over at the same point, changing behavior.
- Values stored as BCD must be converted correctly when moved to binary data types.

**Checkpoint 2.** What is the largest value a 4-digit BCD number can represent, and how many bits does it occupy? (Answers at the end.)

### Legacy Addressing and Number Systems

**Octal I/O addressing**

Several legacy families number I/O points in octal, using digits 0 to 7 only. There is no point numbered 8 or 9.

| Octal sequence | Meaning |
| --- | --- |
| 0, 1, 2, 3, 4, 5, 6, 7 | First eight points |
| 10, 11, 12, 13, 14, 15, 16, 17 | Next eight points |

Octal value $17_8$ equals $1 \times 8 + 7 = 15$ in decimal. A 16-point module therefore spans addresses $0$ to $17_8$.

**Hexadecimal and device-letter addressing**

Some families number internal devices in decimal and I/O devices in octal or hexadecimal, within the same program. Reading a program without knowing the base of each device type can lead to wrong conclusions about which physical point is meant.

**Address-to-physical mapping**

Legacy addresses usually encode physical location (rack, slot, terminal), so the address in the program identifies the module position directly.

| Address part | Typical meaning |
| --- | --- |
| Rack or group | Which chassis or remote station |
| Slot or module | Position in the chassis |
| Terminal or bit | Point on the module |

This coupling means that moving a module to a different slot, or changing the I/O arrangement, changes addresses and can break the program, which is a significant migration constraint. Modern tag-based systems separate names from physical location, which reduces this coupling.

**Decimal to octal conversion (worked example)**

Convert decimal 29 to octal:

1. $29 \div 8 = 3$ remainder $5$
2. $3 \div 8 = 0$ remainder $3$

Reading remainders from last to first gives $35_8$. Check: $3 \times 8 + 5 = 29$.

**Checkpoint 3.** What decimal value is the octal number $24_8$? (Answers at the end.)

### Legacy I/O Concepts

**Discrete I/O**

| Aspect | Legacy convention |
| --- | --- |
| Voltage levels | 120 V AC and 24 V DC were both common, with others such as 240 V AC and 5 V TTL in some families |
| Module density | Often 4, 8, or 16 points per module in older designs |
| Isolation | Optical isolation between field and logic is common |
| Output types | Relay, triac (AC), and transistor (DC) |
| Indication | Per-point LEDs |
| Wiring | Screw terminals, often on removable terminal blocks or fixed to the module |
| Fusing | Per-module or per-group fuses |

**Analog I/O**

| Aspect | Legacy convention |
| --- | --- |
| Signal types | 4–20 mA, 0–20 mA, 0–10 V, ±10 V, and temperature inputs (thermocouple, RTD) |
| Resolution | Often 8 to 12 bits in older modules, versus higher resolution in newer ones |
| Data format | Raw counts, sometimes in BCD or with scaling done by the programmer |
| Configuration | DIP switches or jumpers on the module in some families, rather than software parameters |

**Scaling example (12-bit analog input)**

A 12-bit input has $2^{12} = 4096$ counts, from 0 to 4095. For a 4–20 mA signal mapped to 0 to 4095 counts across the full span, the current is:

$$I = 4 + \frac{N}{4095} \times 16\ \text{mA}$$

At $N = 2048$:

$$I = 4 + \frac{2048}{4095} \times 16 \approx 4 + 8.002 = 12.002\ \text{mA}$$

The resolution per count is $16/4095 \approx 3.9\ \mu\text{A}$. Many legacy modules map ranges differently, such as using fewer counts for the span or reserving counts for out-of-range indications, so the module manual defines the true mapping.

**Checkpoint 4.** For the same mapping, what is the approximate current at $N = 1024$? (Answers at the end.)

**Special function modules**

| Module type | Typical legacy function |
| --- | --- |
| High-speed counter | Count pulses from encoders or sensors faster than the scan allows |
| Positioning / stepper | Pulse output for simple motion control |
| PID loop module | Closed-loop control executed on the module independent of the scan |
| ASCII / BASIC module | Serial communication with printers, scanners, or instruments |
| Thermocouple module | Temperature measurement with cold junction compensation |
| Network scanner or adapter | Remote I/O or peer communication |

Special modules often hold their own configuration and logic. A migration that replaces the CPU must also account for what the specialty modules do independently.

**Key Points**

- Legacy I/O often depends on module-specific jumpers, switches, and fusing, which are easy to miss if only the program is documented.
- Special function modules may contain logic or parameters that exist nowhere in the main program.

### Legacy Networks and Communications

Legacy PLCs often communicate over networks that are proprietary, serial, or both.

| Network type | Typical characteristics | Migration concern |
| --- | --- | --- |
| **Proprietary remote I/O link** | Vendor-specific, often twin-axial or coaxial cable, scanner module and adapters | Needs bridging, or replacement with an open fieldbus or Ethernet remote I/O |
| **Proprietary peer-to-peer network** | Token-passing or master/slave, vendor-specific protocol | Needs a gateway, or logic rewritten to use a modern protocol |
| **RS-232 point-to-point** | Single cable between two devices, short distance | Programming, printers, instrument links |
| **RS-485 multidrop** | Several devices on a shared pair, longer distance | Fieldbus and device networks |
| **Early open serial protocols** | Master/slave register-based messaging | Often supported by gateways, which helps migration |
| **Early fieldbuses** | Device-level networks, some now only partly supported | Device replacement and gateway planning |
| **Early Ethernet** | Thick or thin coaxial Ethernet, vendor protocols over it | Physical layer replacement needed |

**Serial basics that still matter**

| Parameter | Typical legacy values |
| --- | --- |
| Baud rate | 1200, 9600, 19200 bits per second |
| Data bits | 7 or 8 |
| Parity | None, even, or odd |
| Stop bits | 1 or 2 |
| Flow control | None, hardware, or software |

If either end of a serial link is replaced, all these parameters must match the partner device.

**Serial throughput example**

At 9600 baud with 8 data bits, no parity, and 1 stop bit, each character uses 10 bits on the wire (1 start, 8 data, 1 stop). The character rate is:

$$\frac{9600\ \text{bits/s}}{10\ \text{bits/char}} = 960\ \text{characters/s}$$

A message of 100 characters therefore needs about $100/960 \approx 0.104$ s, which matters when comparing legacy serial links with modern Ethernet.

**Gateways and protocol conversion**

| Option | Benefit | Risk |
| --- | --- | --- |
| Protocol gateway between legacy and modern networks | Allows staged migration | Added device to maintain, possible latency, data mapping errors |
| Serial-to-Ethernet converter | Extends serial devices onto a modern network | Timing differences, security exposure if unmanaged |
| Replacing the scanner with a modern equivalent | Keeps field devices | Compatibility is vendor-specific |

**Cybersecurity of legacy networks**

Legacy protocols were designed for isolated plants and generally lack authentication and encryption. [Unverified] This is a widely reported characteristic of older industrial protocols, though individual products differ. Connecting such networks to enterprise networks through gateways can create exposure, so segmentation, access control, and monitoring are important parts of any connection plan.

### Legacy Programming Tools and Languages

**Programming interfaces across eras**

| Tool | Description | Concern today |
| --- | --- | --- |
| **Hand-held programmer** | Dedicated device with a small display and key entry | Hardware itself may fail, and programs are entered as mnemonic or rung-by-rung steps |
| **Dedicated programming terminal** | A proprietary computer with a screen and keyboard | Hardware obsolescence, no standard file format |
| **DOS-based software** | Early personal computer software | Needs old operating systems or emulation, serial interface cards |
| **Early Windows software** | Graphical ladder editors | Operating system compatibility, licenses, interface hardware |
| **Current vendor software** | Modern tools, sometimes with legacy import | Import may not preserve everything |

**Languages and forms**

| Form | Description |
| --- | --- |
| **Ladder diagram (LD)** | Graphical, based on relay circuits. It dominates legacy programs. |
| **Mnemonic / Instruction List (IL)** | Text with short instruction codes, often used on hand-held programmers |
| **Boolean / logic notation** | Instruction forms resembling logic gates |
| **Function block-like forms** | Appeared in later legacy families |
| **Sequential flow charts** | Step-based programming in some European and Japanese families |
| **BASIC or ASCII modules** | Separate small programs on a specialty module |

**Example: the same logic in two legacy forms**

A seal-in motor start circuit: a start button latches a motor output, and a stop button breaks the latch.

Ladder form (described in text):

```text
|--[ START ]--+--[/ STOP ]--( MOTOR )--|
|             |                        |
|--[ MOTOR ]--+                        |
```

Mnemonic form (generic, not tied to a specific vendor):

```text
LD    START
OR    MOTOR
ANDN  STOP
OUT   MOTOR
```

Instruction mnemonics differ by vendor, so the codes above illustrate the idea rather than any real product's syntax. The key lesson is that the same behavior can be stored in different forms, and a migration tool must understand the source form.

**Key Points**

- A program that can only be opened with obsolete software is effectively locked. Preserving the software, license, interface hardware, and a working computer is part of preserving the system.
- Uploading from a controller may recover logic without comments, symbol names, or documentation, depending on the platform.

### Legacy Instruction Behavior and Quirks

Behavior that looks like a bug can be something the process relies on. Migration must identify these.

| Quirk | Description | Migration consequence |
| --- | --- | --- |
| **Scan order dependence** | Logic executes top to bottom and left to right, so the order of rungs affects results | Reordering code can change behavior |
| **Double coil (duplicate output)** | The same output written in more than one place, where the last write wins in many designs | Some newer platforms reject or treat duplicates differently |
| **Immediate I/O instructions** | Reading or writing I/O during the scan instead of at the scan boundaries | Behavior depends on how the new platform handles I/O timing |
| **Timer resolution and timing base** | Timers with fixed bases such as 10 ms or 100 ms, and accuracy tied to scan time | Changed scan time changes timer accuracy |
| **Counter rollover** | Behavior at the numerical limit | Different data width changes rollover point |
| **Retentive defaults** | Which memory is kept across power cycles | Different defaults can change restart behavior |
| **First-scan behavior** | Initialization based on a first-scan flag or on power-up state | New platforms may use different startup bits |
| **Fault handling** | How the CPU responds to program or I/O errors | The new platform may stop where the old one continued |
| **Math behavior** | Integer overflow, rounding, truncation, signed or unsigned interpretation | Results can differ on migration |
| **Undocumented instructions or addresses** | Use of reserved memory or system bits | May have no equivalent |
| **Self-modifying or indirect addressing** | Program changes addresses or instructions using data values | Hard to translate automatically |

**Example: timer accuracy and scan time**

A legacy timer evaluated once per scan can only change at scan boundaries. With a scan time of $T_{scan}$, the timer's effective accuracy is about $\pm T_{scan}$. If the scan time is 20 ms and the preset is 5.00 s, the actual elapsed time ranges up to about 5.02 s. If a migration reduces the scan to 2 ms, the actual time becomes closer to 5.002 s. A process that unknowingly depended on the longer delay (for example, a valve that needs extra time to seat) may behave differently, so an engineer should check timing-sensitive sequences even when the logic translates correctly.

**Key Points**

- Behavior inherited from scan order, timing, and data width is a major source of surprises in migration.
- Testing against recorded process behavior, not just against the program listing, is the most reliable way to find these dependencies.

### Documentation and Knowledge Risks

| Gap | Consequence |
| --- | --- |
| Drawings differ from the installed wiring | I/O mapping errors during replacement |
| Program has no comments or symbols | Intent must be reverse-engineered |
| Changes made on site are not documented | The running program differs from the archived one |
| Operators rely on undocumented workarounds | Replacement removes behavior the plant depends on |
| Only one person understands the system | Single point of knowledge failure |
| Special module settings not recorded | Replacement modules lack required parameters |
| Manuals missing | Behavior cannot be confirmed |

**Knowledge recovery methods**

| Method | Description |
| --- | --- |
| Upload and compare | Read the running program and compare with archived copies |
| I/O point verification | Test each point physically against drawings and the program |
| Interviews | Ask operators and maintenance staff how the system behaves in practice |
| Data logging | Record signals during operation to capture timing and sequence |
| Documentation reconstruction | Produce a cross-reference of addresses, descriptions, and field devices |
| Walk-down | Inspect the installation and compare it to drawings |

### Risks of Continuing to Operate Legacy PLCs

| Risk | Description | Typical indicator |
| --- | --- | --- |
| **Spare unavailability** | No new spares, and used parts carry unknown history | Long or unreliable lead times |
| **Counterfeit or refurbished parts** | Gray-market parts of uncertain origin | Inconsistent labeling, unknown sources |
| **Software lock-out** | Programming tools no longer run or license | Only one laptop remains |
| **Skills loss** | Staff retire, and training no longer exists | One or two knowledgeable people |
| **Component aging** | Electrolytic capacitors, relays, batteries, connectors degrade | Rising failure frequency |
| **Cybersecurity exposure** | No security features, and unsupported networks | Connected to enterprise networks without segmentation |
| **Integration limits** | Cannot supply data to modern systems | Manual data collection |
| **Safety and compliance gaps** | Does not meet current requirements | Audit findings |
| **Extended outage on failure** | Long repair time because of missing spares or documentation | MTTR rising |

**Risk quantification (simple illustration)**

A basic expected-loss view uses:

$$\text{Expected annual loss} = P_{fail} \times C_{outage}$$

where $P_{fail}$ is the probability of a failure per year that causes an extended outage, and $C_{outage}$ is the cost of that outage.

**Example**

If $P_{fail} = 0.10$ per year and an extended outage costs 250,000, then the expected annual loss is $0.10 \times 250{,}000 = 25{,}000$. Comparing this with the annualized cost of mitigation (spares, backup, migration) frames the decision. The probability is an estimate, and uncertainty in it should be reflected in the decision, particularly where safety or environmental consequences exist.

**Checkpoint 5.** If $P_{fail} = 0.05$ and $C_{outage} = 400{,}000$, what is the expected annual loss? (Answers at the end.)

### Sustaining Legacy Systems

Where replacement is not immediately possible, a sustain strategy reduces risk.

| Action | Purpose |
| --- | --- |
| Inventory every legacy component | Know what exists, with catalog numbers, revisions, and locations |
| Back up programs and parameters, and verify | Preserve the logic and settings |
| Preserve programming software, licenses, and interface hardware | Keep access to the program |
| Maintain a working programming computer, with a spare | Avoid a single point of failure |
| Replace batteries on schedule | Prevent program loss |
| Build a spares pool from verified sources | Reduce outage duration |
| Qualify repair vendors | Extend the life of existing modules |
| Document the system | Reduce dependence on individuals |
| Train staff, and capture knowledge | Reduce skills risk |
| Segment and monitor networks | Reduce cybersecurity exposure |
| Perform periodic condition checks (terminals, power supplies, thermal scans) | Detect developing faults |
| Define a trigger for replacement | Avoid indefinite deferral |

**Sustain versus replace**

```mermaid
flowchart TD
    A["Legacy asset identified"] --> B{"Critical to production or safety?"}
    B -->|"No, low impact"| C["Sustain with spares and backup; review periodically"]
    B -->|"Yes"| D{"Spares, software, skills, and support available?"}
    D -->|"Yes, adequate"| E["Sustain with monitoring and a defined replacement trigger"]
    D -->|"No or declining"| F["Plan migration"]
    F --> G{"Can it be staged?"}
    G -->|"Yes"| H["Phased migration"]
    G -->|"No"| I["Single-outage cutover"]
```

### Migration Strategy Overview

A full treatment of migration methods belongs in later study, but the options form part of the concept of legacy systems.

| Strategy | Description | Typical fit |
| --- | --- | --- |
| **Like-for-like replacement** | Replace modules with direct equivalents where available | Short-term continuity |
| **Compatible successor** | Replace with the vendor's designated successor family, sometimes using adapters or conversion tools | Same-vendor migration |
| **Wiring-preserving replacement** | Use new I/O with interfaces that keep existing field wiring | Reduces rewiring cost and outage |
| **Staged migration (phased)** | Migrate section by section, with bridges between old and new | Large systems that cannot stop at once |
| **Full replacement (rip and replace)** | Replace controller, I/O, and wiring together | When the old system cannot be sustained |
| **Gateway-based integration** | Keep the legacy controller and add a gateway for data access | Integration without control replacement |
| **Virtualization or emulation** | Run legacy logic in a compatible environment | Rare, and dependent on vendor support |

**Key Points**

- Wiring cost often exceeds controller cost, so strategies that preserve field wiring can reduce total project cost.
- Automatic program conversion tools reduce effort but do not guarantee equivalent behavior. Review and testing remain necessary.
- Any migration plan should be preceded by an assessment of what exists, what it does, and what the process depends on.

### Assessment: Documenting a Legacy System

A structured assessment is the first practical step toward any decision.

**Assessment steps**

1. **Inventory hardware.** Record CPU, I/O modules, power supplies, networks, specialty modules, catalog numbers, revisions, and firmware where applicable.
2. **Identify lifecycle status.** Check the manufacturer's current notices and record the status of each item.
3. **Capture the program.** Upload, back up, verify, and compare against archived versions.
4. **Document I/O.** Build a cross-reference of address, description, module, terminal, and field device.
5. **Document networks.** Map devices, addresses, protocols, and parameters.
6. **Capture configuration.** Record jumpers, switches, parameters, and specialty module settings.
7. **Review condition.** Inspect for aging, damage, heat, contamination, and wiring quality.
8. **Review spares and tools.** Count spares, and check programming software, licenses, and computers.
9. **Assess skills and documentation.** Identify who knows the system and what documents exist.
10. **Assess criticality and risk.** Rank by consequence and likelihood.
11. **Recommend action.** Sustain, partially migrate, or fully migrate, with justification and priorities.

**Assessment record fields**

| Field | Purpose |
| --- | --- |
| Asset tag and location | Identification |
| Family, catalog number, revision | Technical identity |
| Lifecycle status and date checked | Currency of the information |
| Program backup location and verification | Recoverability |
| Programming tool and version | Access |
| I/O count by type | Migration sizing |
| Networks and protocols | Integration needs |
| Spares on hand | Resilience |
| Criticality rating | Priority |
| Known issues | Risk |
| Recommended action | Decision input |

**I/O count example**

| I/O type | Count |
| --- | --- |
| Digital inputs | 96 |
| Digital outputs | 64 |
| Analog inputs | 16 |
| Analog outputs | 4 |
| Total points | 180 |

A common practice is to include spare capacity in a replacement design, such as 10 to 20 percent. [Unverified] This is a rule of thumb that varies by organization. Applying 15 percent to 180 points:

$$180 \times 1.15 = 207\ \text{points}$$

The design should provide capacity for at least 207 points, rounded up to whole modules.

### Migration-Relevant Differences: Legacy versus Modern

| Aspect | Typical legacy | Typical modern |
| --- | --- | --- |
| Programming model | Address-based memory | Tag-based, structured data |
| Languages | Ladder and mnemonic | IEC 61131-3 languages |
| Networking | Proprietary or serial | Ethernet-based, open protocols |
| Diagnostics | Indicator lights, basic fault codes | Detailed diagnostics, logs, web interfaces |
| Storage | Battery-backed RAM, EPROM | Flash, memory cards |
| Security | Little or none | Authentication, encryption, hardening options |
| Documentation in the device | Typically stripped | Often includes comments and symbols |
| Remote access | Modem or none | Network-based, requiring security controls |
| I/O | Fixed-function modules, jumper configuration | Software-configured, with channel diagnostics |
| Scan behavior | Slower, fixed | Faster, task-based multi-rate |
| Support | Declining or ended | Active |

Many migration problems arise when the same logic is moved into a platform whose timing, data types, and startup behavior differ in small ways, which is why behavior testing matters as much as translation.

### Common Pitfalls and Best Practices

**Pitfalls**

- Assuming that the archived program matches what is running.
- Assuming drawings match the installed wiring.
- Treating "legacy" as only a hardware problem, and ignoring software, skills, and documentation.
- Relying on a single programming computer or a single knowledgeable person.
- Letting a battery expire in a CPU that stores its program in battery-backed memory.
- Buying parts from unverified sources without inspecting for counterfeit or refurbished status.
- Connecting a legacy network to an enterprise network without segmentation or a gateway design.
- Assuming that automatic conversion preserves timing, rollover, and startup behavior.
- Forgetting specialty modules that hold their own logic or parameters.
- Ignoring jumper and switch settings on I/O modules.
- Misreading octal or mixed-base addresses.
- Deferring decisions indefinitely without a defined trigger for action.

**Best practices**

- Inventory first, then decide. Record lifecycle status with the date it was checked.
- Back up programs and parameters, verify them, and keep the tools needed to open them.
- Document I/O, networks, and module settings by physical inspection.
- Identify and preserve behavior the process depends on, including timing and startup behavior.
- Build a spares pool from reliable sources, and qualify repair options.
- Segment and monitor legacy networks.
- Record knowledge from experienced staff before they leave.
- Set criteria that trigger migration, such as failure counts, spares exhaustion, or loss of software access.
- Plan migrations to preserve field wiring where it reduces risk and cost.
- Test migrated logic against recorded behavior of the real process.
- Keep safety procedures, including lockout/tagout, central during every activity.

### Understanding Checkpoints Recap

**Checkpoint Answers**

1. $t \approx \dfrac{600\ \text{mAh}}{0.010\ \text{mA}} = 60{,}000$ hours, which is about 6.8 years. This is an ideal figure, and the manufacturer's replacement schedule governs.
2. The largest 4-digit BCD value is 9999, and it occupies $4 \times 4 = 16$ bits. The 16 bits can hold 65,536 distinct patterns in binary, but BCD uses only the combinations where each group of four bits is between 0 and 9.
3. $24_8 = 2 \times 8 + 4 = 20$ in decimal.
4. $I = 4 + \dfrac{1024}{4095} \times 16 \approx 4 + 4.001 = 8.001$ mA.
5. Expected annual loss $= 0.05 \times 400{,}000 = 20{,}000$.

**Conclusion**

Legacy PLC families are defined less by age than by the loss of supply, software access, skills, and documentation around them. They grew out of relay-replacement goals, passed through generations of memory, addressing, I/O, and network design, and left behind installations whose behavior depends on scan order, timing, data width, and module-level settings that rarely appear in the program listing. Understanding the architectural patterns, the number systems and addressing conventions, the proprietary networks, and the quirks of legacy instruction behavior makes it possible to inventory what exists, assess risk, sustain what must stay in service, and plan migrations that reproduce the behavior the process actually depends on. The sound approach is to document first, preserve access to programs and tools, and decide between sustaining and replacing based on criticality, evidence, and defined triggers.

**Related Topics**

- Legacy PLC inventory and lifecycle assessment
- Program upload, recovery, and documentation reconstruction
- Legacy I/O replacement and wiring-preserving migration
- Legacy network gateways and protocol conversion
- Ladder logic conversion tools and their limitations
- Timing, scan time, and startup behavior verification after migration
- Phased migration and cutover planning
- Spare parts strategy for obsolete controllers
- Battery-backed memory management and backup
- Cybersecurity for legacy control networks
- IEC 61131-3 languages and structured programming concepts
- Knowledge capture and training for legacy systems
- Counterfeit and refurbished industrial parts risk