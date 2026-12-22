## Memory Types and Retention


### Overview

A Programmable Logic Controller (PLC) stores firmware, the user program, configuration, runtime variables, and process data in several distinct memory areas. Each area uses a different storage technology and has different **volatility** (whether contents survive power loss), **speed**, **endurance** (how many write cycles it tolerates), and **purpose**. **Retention** is the set of mechanisms and configuration choices that determine which data survives a power cycle, a mode change (RUN to STOP), a restart, or a program download.

This reference covers memory technologies, the logical memory areas inside a PLC, retention mechanisms, retentive versus non-retentive data, restart behavior, memory cards, backup and restore, endurance and write-cycle considerations, sizing, diagnostics, and best practices.

[Inference] Terminology, memory sizes, retention defaults, and restart behavior vary by vendor, model, and firmware. Confirm details in the manufacturer's documentation for the specific CPU.

### Memory Fundamentals

#### Volatile and Non-Volatile Memory

- **Volatile memory** loses its contents when power is removed. It is fast and has effectively unlimited write endurance. The most common example is RAM.
- **Non-volatile memory** keeps its contents without power. It is typically slower to write and has a finite number of write cycles. Examples include ROM, Flash, EEPROM, FRAM, and MRAM.

#### Memory Technologies Used in PLCs

| Technology | Volatility | Write Endurance | Typical PLC Use |
| --- | --- | --- | --- |
| ROM / Mask ROM | Non-volatile | Not writable | Boot code in some designs |
| EPROM / EEPROM | Non-volatile | Limited (commonly on the order of 10^5 to 10^6 cycles) | Configuration, small parameter storage, legacy program storage |
| Flash (NOR/NAND) | Non-volatile | Limited (commonly 10^4 to 10^5 program/erase cycles per block) | Firmware, load memory, memory cards |
| SRAM | Volatile (non-volatile with battery backup) | Effectively unlimited | Work memory, battery-backed retentive memory |
| DRAM | Volatile | Effectively unlimited | Work memory in higher-end and PC-based controllers |
| FRAM (ferroelectric RAM) | Non-volatile | Very high (commonly 10^12 cycles or more) | Retentive data without a battery |
| MRAM (magnetoresistive RAM) | Non-volatile | Very high | Retentive data without a battery |
| Supercapacitor-backed SRAM | Volatile with temporary backup | Effectively unlimited | Short-term retention (hours to days) |

[Unverified] Endurance figures are generalized from typical component families and are not tied to a specific PLC. Check the controller datasheet and the memory component specifications.

### Memory Map Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img">
<title>PLC Memory Organization (svg_diagram)</title>
<rect x="0" y="0" width="800" height="420" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">PLC Memory Organization (svg_diagram)</text>
<rect x="40" y="50" width="330" height="320" rx="8" ry="8" fill="#f4f7fb" stroke="#1f4e79" stroke-width="2" />
<text x="205" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f4e79">Non-Volatile Storage</text>
<rect x="60" y="90" width="290" height="60" fill="#d5f0d5" stroke="#2e6b2e" stroke-width="1.5" />
<text x="205" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Firmware (ROM / Flash)</text>
<text x="205" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OS, runtime, instruction set</text>
<rect x="60" y="165" width="290" height="60" fill="#fff2c9" stroke="#8a6d00" stroke-width="1.5" />
<text x="205" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Load Memory (Flash / Card)</text>
<text x="205" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Project, configuration, initial values</text>
<rect x="60" y="240" width="290" height="60" fill="#ffe0b8" stroke="#a15c00" stroke-width="1.5" />
<text x="205" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Retentive Memory</text>
<text x="205" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">FRAM / NVRAM / battery-backed RAM</text>
<rect x="60" y="315" width="290" height="40" fill="#e0e0e0" stroke="#333333" stroke-width="1.5" />
<text x="205" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Recipes, logs (optional storage)</text>
<rect x="430" y="50" width="330" height="320" rx="8" ry="8" fill="#fbf4f4" stroke="#8b1e1e" stroke-width="2" />
<text x="595" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#8b1e1e">Volatile Working Memory (RAM)</text>
<rect x="450" y="90" width="290" height="60" fill="#cfe8ff" stroke="#1f4e79" stroke-width="1.5" />
<text x="595" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Work Memory (Code)</text>
<text x="595" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Executing program blocks</text>
<rect x="450" y="165" width="290" height="60" fill="#e8dcf5" stroke="#5b3a8a" stroke-width="1.5" />
<text x="595" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Work Memory (Data)</text>
<text x="595" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tags, timers, counters, data blocks</text>
<rect x="450" y="240" width="290" height="60" fill="#f8d4d4" stroke="#8b1e1e" stroke-width="1.5" />
<text x="595" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Process Image (I/O)</text>
<text x="595" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Input and output snapshots</text>
<rect x="450" y="315" width="290" height="40" fill="#e0e0e0" stroke="#333333" stroke-width="1.5" />
<text x="595" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">System / Diagnostic Buffers</text>
<line x1="370" y1="195" x2="430" y2="195" stroke="#333333" stroke-width="2" />
<text x="400" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">load / save</text>
<text x="400" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Simplified functional view; physical implementations vary by vendor and model.</text>
</svg>

### Logical Memory Areas

| Memory Area | Typical Technology | Volatility | Contents |
| --- | --- | --- | --- |
| Firmware / system memory | ROM or Flash | Non-volatile | Operating system, runtime engine, built-in instructions, communication stacks |
| Load (program) memory | Flash, internal storage, memory card | Non-volatile | Compiled project, hardware configuration, initial values of data |
| Work memory (code) | RAM | Volatile | Program blocks that are currently executing |
| Work memory (data) | RAM | Volatile | Variables, tags, timers, counters, data blocks |
| Retentive memory | NVRAM, FRAM, battery- or supercapacitor-backed RAM, or Flash save-on-power-fail | Retained | Variables and counters configured as retentive |
| Process image | RAM | Volatile | Input image and output image |
| Diagnostic and system buffers | RAM (sometimes Flash for persistent logs) | Mostly volatile | Event logs, fault records, communication buffers |
| Removable storage | SD, CF, or vendor-specific card | Non-volatile | Project backup, recipes, data logs, firmware updates |

#### Load Memory Versus Work Memory

- **Load memory** is the permanent storage of the project. It survives power loss and holds the program and the **initial values** of variables.
- **Work memory** is the runtime copy that the CPU executes. After a power cycle, the CPU transfers the project from load memory into work memory.

This split means the user program is not lost at power-down, but live variable values in work memory are lost unless they are in a retentive area.

#### Startup Memory Flow

```mermaid
flowchart TD
    A["Power applied"] --> B["Firmware boots and runs self-tests"]
    B --> C["Project copied from load memory to work memory"]
    C --> D{"Retentive data valid?"}
    D -->|"Yes"| E["Restore retentive variables"]
    D -->|"No"| F["Initialize retentive variables to initial values"]
    E --> G["Initialize non-retentive variables to initial values"]
    F --> G
    G --> H["Run startup routines"]
    H --> I["Enter RUN mode"]
```

### Addressing and Data Organization

PLCs organize data in two main ways, and both affect retention configuration.

#### Fixed (Address-Based) Memory

Older and compact platforms expose fixed memory areas with absolute addresses, for example input, output, internal bit (marker/flag), timer, counter, and data register areas. Retention is often defined as a **range** of addresses, such as "registers 100 to 199 are retentive."

#### Tag-Based (Symbolic) Memory

Modern platforms use named tags and structured data types. Retention is configured **per tag**, per data block, or per structure member using a retain attribute.

#### Data Types and Memory Footprint

| Data Type | Typical Size | Notes |
| --- | --- | --- |
| BOOL | 1 bit (often stored in a byte or word) | Packing varies by platform |
| BYTE | 8 bits |  |
| WORD / INT | 16 bits | Signed (INT) or unsigned (WORD) |
| DWORD / DINT | 32 bits |  |
| LWORD / LINT | 64 bits |  |
| REAL | 32 bits (IEEE 754 single precision) | Floating-point |
| LREAL | 64 bits (IEEE 754 double precision) | Floating-point |
| TIME | 32 or 64 bits | Duration |
| STRING | Variable (often 82 bytes by default on some platforms) | Length and overhead vary |
| Array / Structure | Sum of members, plus alignment padding | Alignment rules vary |

### Retention Mechanisms

#### Battery-Backed RAM

Volatile SRAM powered by a small battery when main power is off.

- **Advantages:** Unlimited write endurance, fast access, large capacity for the cost.
- **Disadvantages:** Battery replacement is needed (commonly every few years), and a dead battery means data loss.
- **Practice:** Replace batteries on a schedule, monitor the battery-low status bit, and keep a backup of retentive data.

[Inference] Typical lithium battery service life ranges from about 3 to 10 years depending on the model, temperature, and the time the PLC spends unpowered. Follow the manufacturer's replacement interval.

#### Supercapacitor-Backed RAM

A capacitor holds enough energy to keep SRAM alive for a limited time.

- **Advantages:** No battery maintenance.
- **Disadvantages:** Retention lasts only hours to days, and the capacitor must be recharged by powering the PLC.

#### Flash Save on Power Fail

The CPU detects a falling supply voltage and uses stored hold-up energy to copy selected data from RAM to Flash before the CPU stops.

- **Advantages:** Long-term retention without a battery.
- **Disadvantages:** Limited Flash write endurance, finite hold-up time that restricts the amount of retentive data, and a risk of incomplete saves if the power-down is abrupt.

#### FRAM and MRAM

Non-volatile RAM technologies that write at near-RAM speed with very high endurance.

- **Advantages:** No battery, fast writes, very high endurance.
- **Disadvantages:** Higher cost per bit, so capacity is often limited.

#### Explicit Save to Non-Volatile Storage

The program writes selected data to a memory card, internal Flash, or a database on demand, such as recipe saves or end-of-batch records. This avoids reliance on automatic power-fail saves, but the program must trigger the write.

#### Comparison of Retention Methods

| Method | Maintenance | Retention Duration | Endurance Concern | Relative Capacity |
| --- | --- | --- | --- | --- |
| Battery-backed SRAM | Battery replacement | Years while battery is good | None | Large |
| Supercapacitor-backed SRAM | None | Hours to days | None | Small to moderate |
| Flash save on power fail | None | Years | Yes | Small to moderate |
| FRAM / MRAM | None | Years | Very low | Small to moderate |
| Explicit save to card or Flash | None | Years | Yes, depends on write frequency | Large |

### Retentive and Non-Retentive Data

#### Definitions

- **Retentive data** keeps its value across power loss and, depending on configuration, across STOP-to-RUN transitions and warm restarts.
- **Non-retentive data** is reinitialized to its initial value (usually zero or a programmed default) at restart.

#### What Typically Should Be Retentive

- Production counters and totalizers
- Operator setpoints and tuning parameters
- Recipe parameters and selected recipe number
- Calibration values and offsets
- Machine hours, maintenance counters, and cycle counts
- Sequence step numbers when the process must resume (with care)
- Configuration flags set by the commissioning engineer

#### What Typically Should Be Non-Retentive

- Momentary command bits and one-shot (edge-detection) memory
- Temporary calculation variables
- Communication handshake bits and status flags
- Alarm acknowledgements and fault latches that must be re-evaluated
- Outputs of motor-start logic where an unexpected restart would be hazardous
- Anything that should return to a known safe state after a restart

#### Retention Decision Flow

```mermaid
flowchart TD
    A["Variable to classify"] --> B{"Loss causes lost production data or setup?"}
    B -->|"Yes"| C{"Safe to resume with stored value?"}
    B -->|"No"| H["Non-retentive"]
    C -->|"Yes"| D{"Changes frequently?"}
    C -->|"No"| H
    D -->|"No"| E["Retentive"]
    D -->|"Yes"| F{"Retention method has high endurance?"}
    F -->|"Yes"| E
    F -->|"No"| G["Retentive with throttled saves or explicit save on event"]
```

#### Retention by Data Element

| Element | Typical Default | Notes |
| --- | --- | --- |
| Input and output images | Not retained | Refreshed each scan |
| Timers (TON, TOF) | Usually not retained | Retentive timers (RTO or retentive variants) can keep accumulated time |
| Counters (CTU, CTD) | Platform-dependent | Often retained in older platforms and configurable in newer ones |
| Internal bits (markers/flags) | Platform-dependent | Configurable ranges or per-tag |
| Function block instance data | Platform-dependent | Retention applies to member variables, depending on declaration |
| Local (temporary) variables | Never retained | Stack-allocated and exist only during execution of the block |
| Global tags / data blocks | Configurable | Retain attribute set per tag or block |
| Strings and arrays | Configurable | Large retentive areas increase save time |

[Inference] Defaults differ widely by vendor and model, and some platforms retain nothing unless explicitly configured, while others retain by default. Always check the CPU manual.

### IEC 61131-3 Retention Keywords

The IEC 61131-3 standard defines variable qualifiers that control retention:

- **`RETAIN`:** The variable keeps its value across a warm restart.
- **`NON_RETAIN`:** The variable is initialized at a warm restart.
- **Neither specified:** Behavior is implementation-dependent, as the standard leaves the default to the vendor.

A cold restart (or cold start) reinitializes all variables, including those declared `RETAIN`, in typical IEC 61131-3 behavior. [Inference] Some vendors provide a separate mechanism that preserves retained data across a cold start, so verify against the platform documentation.

**Example**

```pascal
PROGRAM RetentionDemo
VAR_GLOBAL RETAIN
    ProductCount   : DINT := 0;       // Survives warm restart
    OperatorSP     : REAL := 75.0;    // Operator temperature setpoint
    RecipeNumber   : INT  := 1;
END_VAR

VAR_GLOBAL
    StartCmd       : BOOL;            // Non-retentive by default on most platforms
    ProcessTemp    : REAL;
END_VAR

VAR
    PartDetected   : BOOL;
    PartDetectedR  : R_TRIG;          // Edge-detection instance
END_VAR

PartDetectedR(CLK := PartDetected);
IF PartDetectedR.Q THEN
    ProductCount := ProductCount + 1;
END_IF;
END_PROGRAM
```

**Output**

After a power cycle with valid retentive memory, `ProductCount`, `OperatorSP`, and `RecipeNumber` return with their last values. `StartCmd`, `ProcessTemp`, and the edge-detection memory reset to their initial values. [Inference] The qualifier syntax and placement (global, local, or instance variables) differ by vendor, so confirm in the programming-system help.

### Restart Types and Their Effects on Memory

| Event | Non-Retentive Data | Retentive Data | Notes |
| --- | --- | --- | --- |
| Power cycle (warm restart) | Reinitialized | Restored | Normal case when retention memory is valid |
| STOP to RUN transition | Platform-dependent | Platform-dependent | Some platforms keep all data, others reinitialize non-retentive areas |
| Cold restart / memory reset | Reinitialized | Typically reinitialized | Used to clear the CPU to a known state |
| Hot restart | Preserved from interruption | Preserved | Supported only on some platforms |
| Program download (full) | Reinitialized | Often reinitialized | Depends on the download options |
| Program download (online change) | Preserved for unchanged variables | Preserved for unchanged variables | Changed or moved variables may be reinitialized |
| Retention memory fault (battery dead) | Reinitialized | Reinitialized or flagged invalid | CPU often sets a diagnostic event |

#### Restart Behavior State View

```mermaid
stateDiagram-v2
    [*] --> PowerOff
    PowerOff --> Boot: power on
    Boot --> ValidateRetention
    ValidateRetention --> WarmRestart: retention valid
    ValidateRetention --> ColdRestart: retention invalid
    WarmRestart --> Run: restore retentive data
    ColdRestart --> Run: all data to initial values
    Run --> Stop: mode switch or fault
    Stop --> WarmRestart: switch to RUN
    Stop --> ColdRestart: memory reset requested
```

### Retentive Timers and Counters

A standard on-delay timer (TON) typically loses its elapsed time on power loss. A **retentive on-delay timer** (RTO in many ladder platforms) accumulates time across interruptions until it is explicitly reset.

**Example**

A maintenance counter must accumulate motor run time and survive power cycles. A retentive accumulation in Structured Text:

```pascal
PROGRAM MotorHours
VAR_GLOBAL RETAIN
    RunSeconds : UDINT := 0;
END_VAR

VAR
    MotorRunning : BOOL;
    OneSecond    : TON;
    Tick         : BOOL;
END_VAR

// Generate a 1-second pulse while the motor runs
OneSecond(IN := MotorRunning AND NOT OneSecond.Q, PT := T#1s);
Tick := OneSecond.Q;

IF Tick THEN
    RunSeconds := RunSeconds + 1;
END_IF;
END_PROGRAM
```

**Output**

`RunSeconds` increases by one for each second the motor runs and keeps its value after a power loss. Hours are `RunSeconds / 3600`. [Inference] A power loss mid-second loses at most the partial second in progress.

### Flash Endurance and Write Management

Flash memory has a finite number of program/erase cycles per block, so frequent writes to Flash-based retention can wear it out.

#### Lifetime Estimation

$$L = \frac{E \cdot B}{W_{rate} \cdot S}$$

where:

- $L$ is the estimated lifetime
- $E$ is the endurance rating (program/erase cycles per block)
- $B$ is the number of blocks the data can be spread across (assuming ideal wear leveling)
- $W_{rate}$ is the number of write operations per unit time
- $S$ is the number of blocks consumed per write operation

**Example**

Assume a Flash region with $E = 100{,}000$ cycles, $B = 1$ (no wear leveling), $S = 1$, and a program that writes a retentive value once every second:

$$W_{rate} = 1\text{ write/s}$$



$$L = \frac{100{,}000 \times 1}{1 \times 1} = 100{,}000\text{ s} \approx 27.8\text{ hours}$$

**Output**

Writing a single non-wear-leveled Flash block every second would exhaust it in about 28 hours. With wear leveling over $B = 1000$ blocks, the estimated lifetime rises to about $27{,}800$ hours, roughly 3.2 years. [Inference] Real devices use wear leveling and write buffering differently, and many PLCs only write to Flash on power failure, which makes this scenario unlikely. The calculation illustrates why programs should never write Flash every scan.

#### Best Practices for Frequent Updates

- Keep frequently changing values (such as a running total) in RAM or high-endurance FRAM, and write to Flash only on events (batch end, shift change, operator save).
- Throttle writes by saving only when a value changes by a significant amount or at a fixed interval.
- Use rising-edge triggers for save commands, never a continuous enable.
- Avoid placing constantly updated variables in Flash-backed storage unless the manufacturer states the area is designed for it.

**Example**

A throttled save routine using an edge-triggered write command. The function block `SaveToStorage` is a placeholder for the vendor-specific write function:

```pascal
PROGRAM ThrottledSave
VAR
    CurrentTotal  : DINT;
    LastSaved     : DINT;
    SaveTrigger   : BOOL;
    SaveEdge      : R_TRIG;
    SaveDelta     : DINT := 100;     // Save only after 100 counts of change
END_VAR

// Request a save when the total has moved by SaveDelta or more
SaveTrigger := (CurrentTotal - LastSaved) >= SaveDelta;

SaveEdge(CLK := SaveTrigger);
IF SaveEdge.Q THEN
    // SaveToStorage(Value := CurrentTotal);  // Vendor-specific write call
    LastSaved := CurrentTotal;
END_IF;
END_PROGRAM
```

**Output**

The program requests at most one storage write for every 100 counts, reducing the write rate by a factor of 100 compared with saving on every count.

### Memory Cards and Removable Storage

Many PLCs support memory cards (SD, microSD, CompactFlash, or proprietary formats).

#### Common Uses

- **Program storage:** Some CPUs run entirely from card-held load memory, while others only use the card for backup and transfer.
- **Project backup and cloning:** Copy a program to many identical machines.
- **Firmware updates:** Install new CPU firmware from the card.
- **Data logging:** Store production data, alarms, and trends.
- **Recipe storage:** Keep large recipe sets outside work memory.

#### Considerations

- **Industrial-grade versus consumer cards:** Industrial or vendor-qualified cards usually offer better endurance and temperature range. [Inference] Consumer cards may work but carry a greater risk of early failure or incompatibility.
- **File system:** Many controllers use FAT32 or a proprietary format. Capacity and file-size limits vary.
- **Hot removal:** Removing a card while the CPU is writing can corrupt files, so use the controller's safe-removal procedure.
- **Security:** Cards can be copied, so apply program protection or encryption if the project contains sensitive logic.
- **Write endurance:** Logging at high frequency wears out the card, so buffer data and write in blocks.

### Backup, Restore, and Image Management

Retention in the controller is not a substitute for backups.

- **Program backups:** Keep the current project in version control along with the upload from the CPU.
- **Retentive data backup:** Back up or export live retentive values (setpoints, counters, recipes) at defined points, because a battery failure erases them.
- **Offline copies:** Store backups off the PLC and off the programming laptop.
- **Documented restore procedure:** Test restoration on a spare CPU or a simulator.
- **Version and checksum records:** Keep a project version, download date, and a checksum or signature to confirm the program matches the approved version.

**Example**

A basic backup schedule for a production machine:

| Event | Action |
| --- | --- |
| After commissioning | Full project archive plus retentive data export |
| After any program change | New project version in version control |
| Monthly | Export retentive values (setpoints, counters) to a file or historian |
| Before battery replacement | Verify a recent retentive backup exists |
| Annually | Test a restore on a spare CPU |

### Memory Sizing and Budgeting

#### Estimating Data Memory

$$M_{data} = \sum_{i} n_i \cdot s_i + M_{align} + M_{ovh}$$

where $n_i$ is the number of items of data type $i$, $s_i$ is the size in bytes of one item, $M_{align}$ is alignment padding, and $M_{ovh}$ is platform overhead.

**Example**

A project has 2000 BOOL tags (stored as 1 byte each), 500 INT tags (2 bytes), 300 REAL tags (4 bytes), and 40 strings (82 bytes each). Ignoring alignment and overhead:

$$M_{data} = 2000 \times 1 + 500 \times 2 + 300 \times 4 + 40 \times 82$$



$$M_{data} = 2000 + 1000 + 1200 + 3280 = 7480\text{ bytes}$$

**Output**

The data memory is about 7.3 KB (7480 bytes) before alignment and overhead. [Inference] Real controllers typically add overhead per tag, per block, and per function block instance, so actual usage is higher. Check the engineering software's memory report.

#### Estimating Retentive Memory

Total retentive demand is the sum of all retentive variables:

$$M_{ret} = \sum_{j} n_j \cdot s_j$$

Compare $M_{ret}$ against the CPU's retentive capacity. Larger retentive areas also lengthen the power-fail save time for Flash-based schemes, so keep this area as small as the application requires.

**Example**

Retentive items: 50 DINT counters (4 bytes), 120 REAL setpoints (4 bytes), and 20 recipes with 30 REAL values each (4 bytes per value):

$$M_{ret} = 50 \times 4 + 120 \times 4 + 20 \times 30 \times 4 = 200 + 480 + 2400 = 3080\text{ bytes}$$

**Output**

The retentive demand is 3080 bytes. If the CPU's retentive area is 10 KB, the project uses roughly 30 percent, leaving room for growth.

#### Planning Guidance

- Include a growth margin of 30 to 50 percent for program and data memory. [Inference] This is a common engineering practice rather than a formal standard.
- Large arrays, strings, and logging buffers dominate data memory, so size them deliberately.
- Distinguish load memory capacity (project storage) from work memory capacity (runtime), because exhausting either blocks a download or execution.

### Memory Protection and Security

- **Password and know-how protection:** Restricts reading, copying, or modifying program blocks.
- **Write protection:** Prevents the program from being overwritten without a deliberate mode change.
- **Forcing and overriding:** Force tables temporarily override values in memory or I/O, and forces may or may not survive a restart depending on the platform. Document and clear all forces before handover.
- **Memory integrity checks:** Many CPUs verify checksums on program and retentive data and report an error if a mismatch is detected.
- **Access control:** Restrict who can write to retentive setpoints and recipes, since changes persist across restarts.

### Diagnostics and Troubleshooting

#### Common Symptoms and Likely Causes

| Symptom | Likely Cause | Typical Response |
| --- | --- | --- |
| Counters and setpoints reset after power-off | Variables not marked retentive, battery dead, or cold restart | Check retain settings, battery status, and restart type |
| Battery-low LED or status bit | Battery nearing end of life | Replace the battery while the PLC is powered, then verify data |
| "Retentive data invalid" or memory fault after power-up | Corrupted retention memory, incomplete power-fail save, or dead battery | Reinitialize, restore from backup, and investigate the power quality |
| Retentive values change after a program download | Download option reinitialized data, or variable layout changed | Use online change where available and verify retain options |
| Memory card errors | Removed during write, worn card, or incompatible format | Replace with an industrial card and reformat per the vendor procedure |
| Download fails due to insufficient memory | Load or work memory exhausted | Free memory, reduce arrays or strings, or move to a larger CPU |
| Values revert on STOP-to-RUN | Non-retentive area reinitialized at the mode change | Move required data to retentive memory |
| Flash wear warnings or write failures | Excessive writes to Flash-backed storage | Throttle saves and move frequent data to RAM or FRAM |

#### Battery Replacement Practice

1. Confirm a current backup of the project and retentive data exists.
2. Replace the battery while the CPU is powered so that RAM is not interrupted. Some models also provide a short backup window while the battery is out, so follow the manual.
3. Clear the battery-low indication if the platform requires it.
4. Verify that retentive data is intact.
5. Record the replacement date and the next due date.

[Inference] The exact hold time during battery removal and the required procedure vary by CPU, so follow the product manual.

### Design and Selection Guidance

| Factor | Consideration |
| --- | --- |
| Amount of retentive data | Confirm the CPU's retentive capacity with growth margin |
| Retention technology | Prefer battery-free FRAM, MRAM, or Flash-based schemes where maintenance access is difficult |
| Update frequency | High-frequency data needs RAM or high-endurance storage |
| Power quality | Poor power quality increases the risk of incomplete saves, so consider a UPS or hold-up modules |
| Data logging needs | Use a memory card or external historian for large or continuous logs |
| Restart requirements | Define cold, warm, and hot restart behavior in the control philosophy |
| Safety | Ensure retained states cannot cause an unexpected or hazardous restart |
| Backup and cloning | Choose a CPU with card-based backup if rapid replacement is required |
| Lifecycle | Check long-term availability of memory cards and battery types |

### Best Practices

- Classify each variable as retentive or non-retentive deliberately and document the decision.
- Keep retentive areas as small as practical.
- Never make safety-relevant command bits retentive in a way that can restart motion without operator action.
- Use rising-edge triggers and throttling for any write to Flash or memory cards.
- Put frequently changing totals in RAM or FRAM, and persist them on events.
- Initialize retentive values safely on first download so a new machine starts in a known state.
- Test power loss, battery removal, and restart behavior during commissioning.
- Monitor battery status and schedule replacements before the due date.
- Maintain current backups of both the program and the retentive data.
- Clear all forces and test conditions before handover.
- Re-verify retention after any firmware update or program change that alters variable layout.

### Common Pitfalls

- **Assuming defaults:** Relying on a platform's default retention instead of configuring it explicitly.
- **Retaining too much:** Large retentive areas slow saves and can preserve invalid states across restarts.
- **Retaining hazardous states:** A retained "run" command can restart equipment unexpectedly.
- **Ignoring battery maintenance:** Retentive data is lost silently when a battery dies.
- **Writing Flash every scan:** Rapid wear and early failure of non-volatile storage.
- **Confusing load and work memory:** Believing that live data lives in non-volatile load memory.
- **Mixing up restart types:** Expecting retained data to survive a cold restart or a memory reset.
- **Layout changes after download:** Reordering or resizing retentive structures can scramble stored values.
- **Using unqualified consumer memory cards:** Higher failure rates in harsh environments.
- **No backup of retentive data:** A battery failure destroys setpoints, recipes, and counters with no recovery path.

**Key Points**

- PLC memory is divided into firmware, load memory, work memory, retentive memory, process image, and system buffers, each with different technology and volatility.
- Volatile RAM provides fast, high-endurance working storage, while Flash, FRAM, and MRAM provide non-volatile storage with different endurance and speed trade-offs.
- Retention mechanisms include battery-backed RAM, supercapacitor-backed RAM, Flash save on power fail, FRAM/MRAM, and explicit saves to cards or Flash.
- Retentive data survives power loss and warm restarts, while non-retentive data is reinitialized, and cold restarts typically reinitialize everything.
- IEC 61131-3 provides the `RETAIN` and `NON_RETAIN` qualifiers, but default behavior is vendor-dependent.
- Flash endurance is finite, so frequently changing data should be kept in RAM or high-endurance memory and saved only on events.
- Memory cards support backup, cloning, recipes, and logging, but require industrial-grade media and safe-removal practices.
- Retention does not replace backups, and retentive data should be exported regularly.
- Sizing should account for data types, alignment, overhead, and a growth margin, and should be verified in the engineering software.
- Always confirm vendor-specific retention behavior, defaults, and capacities in the manufacturer's documentation.

**Conclusion**

Memory types and retention determine what a PLC remembers, for how long, and in what state it starts after an interruption. Choosing the right storage technology for each data category, configuring retention explicitly, and managing write frequency protect both process continuity and hardware life. Safe design also requires defining restart behavior in advance, preventing hazardous retained states, maintaining batteries and backups, and testing power-loss recovery during commissioning. Because retention defaults, capacities, and restart semantics differ across products, validate every assumption against the manufacturer's current documentation.

**Related Topics**

- Load Memory, Work Memory, and System Memory
- Retentive Timers and Counters
- Cold, Warm, and Hot Restart Behavior
- Battery Backup and Hold-Up Circuits
- Memory Cards, Data Logging, and Recipe Management
- FRAM and MRAM in Industrial Controllers
- Program Upload, Download, and Online Change
- PLC Backup and Version Control Practices
- Process Image and I/O Memory
- Memory Protection and Know-How Protection
- Power Supply Monitoring and Brown-Out Behavior
- CPU Diagnostics and Troubleshooting