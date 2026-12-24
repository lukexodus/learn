## Legacy RSLogix 500, PLC 5, SLC 500, and MicroLogix


Allen-Bradley's pre-Logix controller families are PLC-5, SLC 500, and MicroLogix. They are programmed with RSLogix 5 (PLC-5) and RSLogix 500 (SLC 500 and MicroLogix), and they use a file-based, fixed-width (16-bit-centric) data table. They remain widespread in brownfield plants, so maintenance, troubleshooting, backup, security, and migration skills are still essential. This reference covers hardware, memory model, instruction set, communications, tooling, and migration to the Logix platform.

**Key Points**

- PLC-5 (1771 I/O) is the largest and oldest family, SLC 500 (1746 I/O) is the mid-range modular and fixed family, and MicroLogix is the compact family (1761/1762/1763/1764/1766 hardware).
- All three use a numbered data-file model (`N7:0`, `B3:0/1`, `T4:0.DN`) instead of the named tags used by Logix controllers.
- RSLogix 500 programs SLC 500 and MicroLogix. RSLogix 5 programs PLC-5. RSLinx Classic provides the communication drivers for both.
- Native networks are DH+, DH-485, Remote I/O, and DF1. Ethernet-capable models (SLC 5/05, MicroLogix 1100/1400, PLC-5/xxE) use PCCC messaging.
- Lifecycle status, supportability on modern Windows versions, and exact memory figures vary by model and revision. Verify them against Rockwell Automation's Product Compatibility and Download Center and lifecycle notices. [Unverified for any specific catalog number]

### Platform Family History and Positioning

| Platform | Era (approx.) | Class | I/O Family | Programming Software | Typical Role Today |
| --- | --- | --- | --- | --- | --- |
| PLC-5 | Mid-1980s onward | Large, rack-based | 1771 (also 1794 FLEX, remote I/O) | RSLogix 5 | Large legacy lines, process plants, remote I/O networks |
| SLC 500 | Early 1990s onward | Small to mid, modular and fixed | 1746 | RSLogix 500 | Machine control, skid systems, panels |
| MicroLogix | Mid-1990s onward | Compact, fixed with expansion | 1761/1762/1763/1766, 1769 (1500) | RSLogix 500 (some also Micro Starter editions) | OEM machines, small systems, remote stations |
| Logix (successor) | Late 1990s onward | Tag-based | 1756, 1769, 5069, others | Studio 5000 Logix Designer | Replacement target |

All three legacy families use the same underlying messaging protocol family, PCCC (Programmable Controller Communication Commands). This is why one messaging model applies across DH+, DH-485, DF1, and Ethernet.

### Hardware Architecture

#### PLC-5

- **Processors:** The Classic series (PLC-5/10, /12, /15, /25) and the Enhanced series (PLC-5/11, /20, /30, /40, /40L, /60, /60L, /80). Variants with an "E" suffix add Ethernet, "C" adds ControlNet, and the DeviceNet-capable variants add a scanner channel.
- **Chassis:** 1771-A1B (4-slot), A2B (8), A3B (12), A4B (16) with a 1771-P-series power supply. Many PLC-5s sit in slot 0 of the chassis, with I/O in the remaining slots.
- **User memory:** Roughly from about 6K words on small models to about 100K words on the PLC-5/80. [Unverified for specific model]
- **Channels:** Channel 0 is serial (DF1/ASCII). Channel 1A/1B are configurable as DH+ or Remote I/O scanner/adapter, depending on model.
- **Languages:** Relay ladder, plus SFC and Structured Text on Enhanced processors.
- **Specialty instructions:** Block Transfer (BTR/BTW) to intelligent I/O modules, PID, MSG, ASCII, and file instructions.

#### SLC 500

| Processor | Typical Catalog Numbers | Typical User Memory | Notable Capabilities |
| --- | --- | --- | --- |
| SLC 5/01 | 1747-L511, L514 | 1K / 4K words | Basic instruction set, DH-485 port, no online runtime edit (typical) |
| SLC 5/02 | 1747-L524 | 4K words | Additional instructions (e.g., PID, STI), indirect addressing |
| SLC 5/03 | 1747-L531, L532 | 8K / 16K words | RS-232 channel 0 (DF1, DH-485, ASCII), MSG, runtime edits, DII, flash upgrade |
| SLC 5/04 | 1747-L541/L542/L543 | 16K / 32K / 64K words | DH+ on channel 1, RS-232 on channel 0 |
| SLC 5/05 | 1747-L551/L552/L553 | 16K / 32K / 64K words | Ethernet on channel 1, RS-232 on channel 0 |

Feature availability depends on the processor OS revision (e.g., OS301, OS302 for 5/03). Consult the release notes for the specific OS.

- **Chassis:** 1746-A4, A7, A10, A13 (4, 7, 10, 13 slots). Slot 0 is always the processor.
- **Power:** 1746-P1/P2/P3/P4... supply modules mounted on the chassis. Size them against the backplane current draw.
- **Typical modules:** 1746-IA16 (120 VAC in), 1746-IB16 (DC sinking in), 1746-OB16 (DC sourcing out), 1746-OW16 (relay out), 1746-NI4 (analog in), 1746-NO4I (analog out).
- **Memory backup:** Lithium battery (1747-BA) and optional memory modules (EEPROM/UVPROM, flash on 5/03 and above).
- **Expansion:** Local expansion chassis via interconnect cables. Remote I/O is handled with 1747-SN (scanner) and 1747-ASB (adapter).

#### MicroLogix

| Family | Typical Catalog Series | Notes (verify in the user manual) |
| --- | --- | --- |
| MicroLogix 1000 | 1761-L10/L16/L32 | Fixed I/O, about 1K words, no I/O expansion, serial only |
| MicroLogix 1100 | 1763-L16xxx | Embedded Ethernet and RS-232/485 combo port, optional LCD, 1762 expansion I/O, HSC/PTO on DC output models |
| MicroLogix 1200 | 1762-L24/L40 | About 6K words, 1762 expansion modules, serial channel 0 |
| MicroLogix 1400 | 1766-L32xxx | About 20K words, Ethernet, higher-speed HSC, 1762 expansion I/O |
| MicroLogix 1500 | 1764-LSP/LRP | Modular 1769 I/O, optional second port (LRP) |

- **Communications:** DF1 (full and half duplex), DH-485, Modbus RTU (on later models), ASCII, and Ethernet (1100/1400).
- **Memory backup:** Optional battery and memory modules depend on model. Smaller models rely on non-volatile memory and a capacitor for the real-time clock.
- **Features:** High-speed counters, PTO/PWM on selected models, real-time clock, data logging and recipe on selected models.

### Software Toolchain

| Tool | Purpose |
| --- | --- |
| RSLogix 5 | Offline/online programming of PLC-5 (ladder, SFC, ST) |
| RSLogix 500 | Offline/online programming of SLC 500 and MicroLogix |
| RSLinx Classic | Communication driver server (serial DF1, DH-485 via interface converter, DH+ via card or USB adapter, Ethernet) |
| RSLogix Emulate 500 | Software emulation of SLC 500/MicroLogix for logic testing |
| Studio 5000 Logix Designer | Migration target environment (not required to maintain the legacy platform) |

**RSLogix 500 editions:** Starter, Standard, and Professional. The editions differ in features such as project comparison and database tools. [Unverified for exact edition feature matrix in current releases]

**Project files and exchange formats:**

- `.RSS`: native RSLogix 500 project.
- `.SLC`: ASCII import/export format used for text-based interchange and migration tools.
- `.ACH`: archive format used by some Rockwell tooling.

**RSLogix 500 project tree layout:**

- Controller Properties, Processor Status, I/O Configuration.
- Program Files (system file 0, reserved file 1, main ladder file 2, subroutines 3 and above).
- Data Files (O0, I1, S2, B3, T4, C5, R6, N7, F8, user files 9 and above).
- Custom Data Monitors, Force Files, Documentation (address descriptions and symbols).

**RSLinx Classic driver choices:**

| Interface | Typical Driver |
| --- | --- |
| RS-232 to DF1 device | AB_DF1-x (DF1 Full-Duplex) |
| DH-485 via 1747-UIC/1747-PIC | AB_DF1-x or dedicated DH-485 UIC driver |
| Ethernet to SLC 5/05, ML1100/1400, PLC-5E | Ethernet devices (AB_ETH-x) or EtherNet/IP (AB_ETHIP-x) |
| DH+ | 1784-KT/KTX/PCMK card driver or 1784-U2DHP USB adapter |

Support for current versions of Windows varies by RSLogix 500 and RSLinx Classic version. Verify compatibility in the Product Compatibility and Download Center before upgrading the engineering PC. [Unverified for Windows 11 per version]

### Memory Organization and Data Files

Legacy controllers divide memory into program files (logic) and data files (variables). Data files are addressed by file type letter, file number, and element or bit.

| Letter | File | Default File No. | Element Size | Notes |
| --- | --- | --- | --- | --- |
| O | Output | 0 | 16-bit word | Output image table |
| I | Input | 1 | 16-bit word | Input image table |
| S | Status | 2 | 16-bit word | Processor status, math flags, fault codes |
| B | Bit | 3 | 16-bit word | General-purpose bit storage |
| T | Timer | 4 | 3 words | Control, PRE, ACC |
| C | Counter | 5 | 3 words | Control, PRE, ACC |
| R | Control | 6 | 3 words | Used by file/shift/sequencer instructions |
| N | Integer | 7 | 16-bit word | Signed, -32768 to 32767 |
| F | Float | 8 | 32-bit | IEEE 754 single precision |
| ST | String | user | 42 bytes | Strings |
| A | ASCII | user | 16-bit word | ASCII character storage |
| L | Long | user | 32-bit | Available on selected MicroLogix and SLC OS revisions (version-dependent) |
| MG | Message | user | Structure | Used by MSG |
| PD | PID | user | Structure | Used by PID |

A signed 16-bit integer spans:

$$-2^{15} \le N \le 2^{15}-1$$

Arithmetic overflow past these limits sets the overflow flag and may wrap or saturate depending on the instruction and mode. Use floats or long words for larger ranges.

#### Addressing Formats

| Platform | Discrete I/O Format | Example | Meaning |
| --- | --- | --- | --- |
| SLC 500 | `Type:Slot.Word/Bit` | `I:1/3` (same as `I:1.0/3`) | Input slot 1, word 0, bit 3 |
| SLC 500 analog | `I:Slot.Channel` | `I:3.0` | Slot 3 analog input channel 0 |
| MicroLogix 1100/1200/1400 | `Type:Slot/Bit` | `I:0/2`, `O:0/1` | Embedded I/O is slot 0; expansion modules are slots 1 and up |
| PLC-5 | `Type:RackGroup/Bit` (octal) | `I:012/05` | Rack 01, group 2, bit 05 (octal) |

PLC-5 racks, groups, and bits are octal. Bits run 00 to 07 then 10 to 17, so `I:013/17` is valid but `I:013/18` is not.

**Indirect and indexed addressing (SLC 500/MicroLogix, availability varies by processor):**

- **Indirect:** `N7:[N10:0]` uses the value in `N10:0` as the element number.
- **Indexed:** `#N7:0` adds the index register (S:24) to the element offset.

**Status file bits commonly used:**

| Address | Meaning |
| --- | --- |
| `S:0/0` to `S:0/3` | Carry, Overflow, Zero, Sign flags |
| `S:1/15` | First scan bit |
| `S:5/0` | Math overflow trap (minor error) |
| `S:6` | Major error fault code |

### Processor Scan Cycle and Execution

```mermaid
flowchart TD
    A["Mode change to RUN"] --> B["Input scan: copy field inputs to input image"]
    B --> C["Program scan: execute file 2 and called subroutines"]
    C --> D["Output scan: copy output image to field outputs"]
    D --> E["Service communications"]
    E --> F["Housekeeping and diagnostics"]
    F --> G{"Watchdog or major fault?"}
    G -- "No" --> B
    G -- "Yes" --> H["Major fault: processor halts, outputs go to fault state"]
    I["Interrupt event: STI, DII, or I/O event"] -.-> C
```

The scan time is approximately:

$$T_{scan} = T_{input} + T_{program} + T_{output} + T_{comm} + T_{housekeeping}$$

The watchdog timer faults the processor if $T_{scan}$ exceeds the configured watchdog value (commonly 100 ms by default, user-adjustable). Interrupt routines (selectable timed interrupt, discrete input interrupt, and I/O event interrupts, depending on model) preempt the main program scan and add to the effective scan time.

Rungs are evaluated left to right and top to bottom. Duplicate output coils (OTE) addressed to the same bit cause unpredictable results because the last evaluated rung wins.

### Instruction Set Essentials

#### Bit and Latching Instructions

| Instruction | Mnemonic | Behavior |
| --- | --- | --- |
| Examine If Closed | XIC | True when the bit is 1 |
| Examine If Open | XIO | True when the bit is 0 |
| Output Energize | OTE | Bit follows rung state |
| Output Latch / Unlatch | OTL / OTU | Set or clear bit, retentive across scans |
| One-Shot | ONS, OSR, OSF | Single-scan pulse on transition (availability varies by platform) |

#### Timers and Counters

| Instruction | Notes |
| --- | --- |
| TON | On-delay: counts while the rung is true; DN sets when ACC reaches PRE |
| TOF | Off-delay: counts while the rung is false |
| RTO | Retentive on-delay: holds ACC when the rung goes false, reset with RES |
| CTU / CTD | Up/down counter |
| RES | Resets a timer, counter, or control structure |

The elapsed time of a timer is:

$$t = ACC \times \text{time base}$$

For example, with a time base of 0.01 s and PRE = 3000, the delay is $3000 \times 0.01 = 30$ s. The maximum PRE is 32767, so a 0.01 s base tops out at about 327.67 s and a 1.0 s base at about 32767 s (about 9.1 hours). Time bases are typically 1.0 s and 0.01 s on SLC 500, with 0.001 s available on some MicroLogix models. [Verify for the specific processor]

**Timer addresses:** `T4:0.EN`, `T4:0.TT`, `T4:0.DN`, `T4:0.PRE`, `T4:0.ACC`.

**Counter addresses:** `C5:0.CU`, `.CD`, `.DN`, `.OV`, `.UN`, `.PRE`, `.ACC`.

#### Compare, Math, and Move

| Group | Instructions | Notes |
| --- | --- | --- |
| Compare | EQU, NEQ, LES, LEQ, GRT, GEQ, LIM, MEQ | Word and float comparisons |
| Math | ADD, SUB, MUL, DIV, NEG, CLR, ABS, SQR | Results update math flags in S:0 |
| Compute | CPT | Availability varies by processor and OS |
| Move/Logic | MOV, MVM, AND, OR, XOR, NOT | Masked move via MVM |
| Conversion | TOD, FRD | BCD conversions |
| Scaling | SCL, SCP | SCP: Scale with Parameters (not on 5/01) |

#### Program Control

| Instruction | Purpose |
| --- | --- |
| JSR / SBR / RET | Call a subroutine file, define the subroutine entry, return |
| JMP / LBL | Jump within a file |
| MCR | Master control relay zone (does not disable latched outputs) |
| TND / END | Temporary end and end of program file |
| SUS | Suspend with fault code for debugging |

#### File, Shift, and Sequencer

| Instruction | Purpose |
| --- | --- |
| COP / CPW | Copy file / copy word (to I/O or communications) |
| FLL | Fill a file with a constant |
| FAL | File arithmetic and logic |
| BSL / BSR | Bit shift left / right |
| FFL / FFU / LFL / LFU | FIFO and LIFO load/unload |
| SQO / SQC / SQL | Sequencer output, compare, load |

These instructions use a control structure in an R file (`R6:0`) whose .LEN, .POS, .EN, .DN, .ER bits track progress.

#### Communications and Specialty

| Instruction | Platform | Purpose |
| --- | --- | --- |
| MSG | SLC 5/03+, MicroLogix, PLC-5 | Peer-to-peer read/write over any configured channel |
| BTR / BTW | PLC-5 | Block transfer to intelligent 1771 modules |
| PID | PLC-5, SLC 5/02+, MicroLogix | Closed-loop control with a PD data file |
| ASCII (ARD, AWA, ACB...) | Various | Serial ASCII devices (printers, barcode scanners) |
| HSC / PTO / PWM | MicroLogix 1100/1200/1400 | High-speed counting and pulse outputs |
| STI / DII | SLC 5/02+, MicroLogix | Selectable timed and discrete input interrupts |

### Programming Examples

#### Example: Pump Seal-In with Alarm Latch (SLC 5/05)

**I/O map:**

| Address | Device |
| --- | --- |
| `I:1/0` | Start pushbutton (normally open) |
| `I:1/1` | Stop pushbutton (wired normally closed) |
| `I:1/2` | High-level switch |
| `I:1/3` | Motor overload OK contact |
| `I:1/4` | Flow switch |
| `I:1/5` | Alarm reset pushbutton |
| `O:2/0` | Pump contactor |
| `O:2/1` | Alarm lamp |
| `I:3.0` | Analog level transmitter, channel 0 |
| `N7:10` | Scaled level (tenths of a unit) |

**Rung 0: Pump run with seal-in**

```text
|  I:1/0     I:1/1    I:1/3    I:1/2    B3:0/0              O:2/0  |
+--] [-------] [-------] [-------]/[-------]/[--------+------( )--+
|                                                      |           |
|  O:2/0                                               |           |
+--] [-------------------------------------------------+           |
```

Because the Stop pushbutton is wired normally closed, `I:1/1` is true when healthy and an XIC is correct. A broken wire drops the pump (fail-safe).

**Rung 1: Flow-failure timer**

```text
|  O:2/0     I:1/4                       TON                       |
+--] [-------]/[------------------------[ Timer T4:0              ]-+
|                                        [ Time Base 1.0           ]
|                                        [ Preset 5                ]
```

**Rung 2: Latch the alarm**

```text
|  T4:0/DN                                          B3:0/0         |
+--] [----------------------------------------------(L)-----------+
|  I:1/5                                            B3:0/0         |
+--] [----------------------------------------------(U)-----------+
```

**Rung 3: Alarm lamp**

```text
|  B3:0/0                                           O:2/1          |
+--] [----------------------------------------------( )-----------+
```

**Rung 4: Analog scaling**

```text
|  S:1/15            SCP                                           |
+--] [---------------[ Input I:3.0                                 ]
|                    [ Input Min 0                                 ]
|                    [ Input Max 16383                             ]
|                    [ Scaled Min 0                                ]
|                    [ Scaled Max 1000                             ]
|                    [ Output N7:10                                ]
```

Replace the first-scan condition with an always-true rung (or an `XIC S:1/15` OR a permanently true bit) for continuous scaling. Here `S:1/15` is shown only to illustrate the first-scan bit. The input range 0 to 16383 assumes the analog module is configured for a "scaled for PID" data format. Verify the input data format and range for your specific module.

The general linear scaling relationship used by SCL/SCP is:

$$EU = EU_{min} + \frac{(Raw - Raw_{min})(EU_{max} - EU_{min})}{Raw_{max} - Raw_{min}}$$

**Output**

- Pressing Start energizes `O:2/0` and the contactor seals in.
- If the flow switch does not close within 5 seconds of the pump running, `T4:0.DN` sets, the alarm latches (`B3:0/0`), the pump drops out, and the lamp lights.
- Pressing alarm reset clears the latch when the timer is no longer done.
- `N7:10` holds the level in 0 to 1000 units, updated every scan.

#### Example: Counter with Reset

```text
|  I:1/6                                      CTU                  |
+--] [-----------------------------------------[ Counter C5:0     ]-+
|                                               [ Preset 100       ]
|  I:1/7                                      RES                  |
+--] [-----------------------------------------[ C5:0             ]-+
```

`C5:0.DN` sets when `C5:0.ACC` reaches 100. The counter keeps counting past the preset until reset, and `C5:0.OV` flags overflow when ACC exceeds 32767.

#### Example: MSG Configuration (SLC 5/05 to PLC-5/40E over Ethernet)

| Field | Value |
| --- | --- |
| This Controller: Communication Command | PLC5 Typed Write |
| This Controller: Data Table Address | `N7:10` |
| Size in Elements | 1 |
| Channel | 1 (Ethernet) |
| Target Device: Message Timeout | 5 s |
| Target Device: Data Table Address | `N20:0` |
| Target Device: IP Address | 192.168.1.20 |

**MSG control bits (in the MG file):**

| Bit | Meaning |
| --- | --- |
| `.EN` | Enabled (rung true) |
| `.EW` | Waiting for the target to respond |
| `.ST` | Message started |
| `.DN` | Message completed successfully |
| `.ER` | Error occurred (see error code word) |
| `.TO` | Timed out |

Trigger MSGs with a one-shot or a "not busy" condition (`XIO MG9:0.EN` and `XIO MG9:0.EW`) to avoid flooding the channel.

#### Example: First-Scan Initialization

```text
|  S:1/15                                  MOV                     |
+--] [-----------------------------------[ Source 0               ]-+
|                                         [ Dest   N7:0           ]
|                                         CLR                     |
+----------------------------------------[ Dest   N7:10          ]-+
```

### Communications

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-label="Legacy controller network topology (svg_diagram)">
<title>Legacy Controller Network Topology (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="18" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Legacy Controller Network Topology (svg_diagram)</text>
<rect x="290" y="30" width="220" height="40" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="400" y="47" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Engineering PC</text>
<text x="400" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">RSLogix 500 / RSLogix 5 + RSLinx Classic</text>
<line x1="400" y1="70" x2="400" y2="100" stroke="#555555" stroke-width="2" />
<line x1="30" y1="100" x2="730" y2="100" stroke="#1a5fb4" stroke-width="4" />
<text x="735" y="96" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a5fb4">Ethernet</text>
<line x1="130" y1="100" x2="130" y2="130" stroke="#555555" stroke-width="2" />
<rect x="60" y="130" width="140" height="40" rx="6" fill="#fef3c7" stroke="#333333" />
<text x="130" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SLC 5/05</text>
<line x1="330" y1="100" x2="330" y2="130" stroke="#555555" stroke-width="2" />
<rect x="260" y="130" width="140" height="40" rx="6" fill="#fef3c7" stroke="#333333" />
<text x="330" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">MicroLogix 1400</text>
<line x1="560" y1="100" x2="560" y2="130" stroke="#555555" stroke-width="2" />
<rect x="480" y="130" width="160" height="40" rx="6" fill="#fef3c7" stroke="#333333" />
<text x="560" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC-5/40E</text>
<line x1="130" y1="170" x2="130" y2="230" stroke="#555555" stroke-width="2" />
<text x="138" y="205" font-family="Arial, sans-serif" font-size="11" fill="#111111">DH-485 via AIC</text>
<rect x="40" y="230" width="180" height="60" rx="6" fill="#dcfce7" stroke="#333333" />
<text x="130" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SLC 5/03 + MicroLogix 1200</text>
<text x="130" y="273" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">19.2 kbaud token bus</text>
<line x1="330" y1="170" x2="330" y2="230" stroke="#555555" stroke-width="2" />
<text x="338" y="205" font-family="Arial, sans-serif" font-size="11" fill="#111111">DF1 / Modbus RTU</text>
<rect x="245" y="230" width="170" height="60" rx="6" fill="#dcfce7" stroke="#333333" />
<text x="330" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Serial devices</text>
<text x="330" y="273" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">drives, meters, radios</text>
<line x1="520" y1="170" x2="500" y2="230" stroke="#555555" stroke-width="2" />
<text x="470" y="205" font-family="Arial, sans-serif" font-size="11" fill="#111111">DH+</text>
<rect x="430" y="230" width="140" height="60" rx="6" fill="#dcfce7" stroke="#333333" />
<text x="500" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC-5/30 + SLC 5/04</text>
<text x="500" y="273" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">peer messaging</text>
<line x1="600" y1="170" x2="650" y2="230" stroke="#555555" stroke-width="2" />
<text x="640" y="205" font-family="Arial, sans-serif" font-size="11" fill="#111111">Remote I/O</text>
<rect x="590" y="230" width="150" height="60" rx="6" fill="#dcfce7" stroke="#333333" />
<text x="665" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">1771-ASB / 1747-ASB</text>
<text x="665" y="273" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">remote racks</text>
<text x="380" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Example topology; actual channel assignments depend on the processor model.</text>
</svg>

#### Network Reference

| Network | Medium | Speed | Topology / Limits | Notes |
| --- | --- | --- | --- | --- |
| DH+ (Data Highway Plus) | Twinaxial (Belden 9463 type) | 57.6, 115.2, 230.4 kbaud | Token passing, up to 64 nodes (octal addresses 00 to 77) | Max trunk length depends on baud rate (e.g., up to 10,000 ft at 57.6 kbaud) |
| DH-485 | RS-485 via 1747-AIC | 19.2 kbaud | Token passing, up to 32 nodes (0 to 31), about 1219 m | Used on SLC 5/01 to 5/03 and MicroLogix |
| Remote I/O | Twinaxial | 57.6, 115.2, 230.4 kbaud | Scanner/adapter, up to 32 physical devices on the link | Termination resistor value depends on baud rate (typically 150 ohm at 57.6/115.2 kbaud, 82 ohm at 230.4 kbaud) [Verify against the installation manual] |
| DF1 | RS-232 / RS-485 / radio | Up to 38.4 kbaud typical | Full-duplex point-to-point or half-duplex master/slave | CRC or BCC error check |
| Ethernet (PCCC over EtherNet/IP) | Copper Ethernet | 10/100 Mbps (model-dependent) | Standard IP network | TCP port 44818 for the encapsulation layer |

DH+ bit time at 57.6 kbaud:

$$t_{bit} = \frac{1}{57600} \approx 17.4\ \mu s$$

#### PCCC and DF1 Basics

PCCC is the command set used by programming software and MSG instructions. On the SLC 500 family, the Protected Typed Logical Read with three address fields uses command 0x0F, function 0xA2, and the matching write uses function 0xAA.

Common file-type codes used in these commands (commonly documented): 0x82 O, 0x83 I, 0x84 S, 0x85 B, 0x86 T, 0x87 C, 0x88 R, 0x89 N, 0x8A F, 0x8D ST, 0x8E A. Verify against the Data Highway/PCCC reference for your processor.

**Example DF1 full-duplex request (read 2 words from N7:0, node 1, from node 0):**

```text
10 02                       DLE STX
01 00 0F 00 01 00 A2        DST=1 SRC=0 CMD=0F STS=00 TNS=0001 FNC=A2
04 07 89 00 00              bytes=4 file=7 type=N element=0 sub=0
10 03                       DLE ETX
CRC16 (2 bytes)             error check
```

Any data byte equal to 0x10 is doubled (DLE stuffing) before transmission.

**Typical DF1 serial settings:** 19200 baud, 8 data bits, no parity, 1 stop bit, CRC error checking, full-duplex for point-to-point links. Use half-duplex with a master and polling list for multi-drop radio or modem networks.

### Online Editing, Forces, and Modes

**Modes:** Program, Run, Remote Program, Remote Run, and Remote Test (single scan or continuous, availability varies by processor). SLC 5/02 and above have a keyswitch (RUN / REM / PROG). MicroLogix models without a keyswitch change mode through software or a dedicated input.

**Online editing (5/03 and above, MicroLogix):**

1. Place the project in an online edit state ("Edit Zone").
2. Make rung changes (test edits, assemble edits).
3. Accept or cancel. Accepting writes the change to the processor.

Online edits in Run mode can disrupt operation if a rung is partially assembled or an instruction is changed in a way that affects outputs. Plan edits under site change-management and lockout procedures.

**Forces:** Input forces override the field state seen by logic, and output forces override the actual output state. A forced condition is signaled by the FORCE LED. Forces can mask real hazards. Record every force, remove forces before returning a machine to service, and follow site safety procedures.

### Diagnostics and Troubleshooting

| Symptom | Probable Cause | Action |
| --- | --- | --- |
| FLT LED on or blinking | Major fault (watchdog, bad program file, I/O fault) | Go online, read `S:6` fault code and the Processor Status screen |
| BATT LED on | Low or missing lithium battery | Replace the battery promptly with power on and back up the program first |
| No communication | Wrong driver, node address, baud rate, or cable | Check the RSLinx driver configuration, then verify the channel configuration online or via switches |
| Intermittent DH+/RIO errors | Missing or wrong termination, bad shield, excessive length | Verify terminators, shield grounding at a single point, and baud rate vs. length |
| Outputs not changing | Output forced, MCR zone false, I/O module faulted, output fuse blown | Check the FORCE LED, rung status, module LEDs, and fuses |
| Math overflow minor fault | Arithmetic exceeds 16-bit range | Use floats or long words and inspect `S:5/0` |
| Program lost after power cycle | Dead battery and no memory module | Reload from the latest archive and replace the battery |

**Useful RSLogix 500 online tools:**

- Processor Status (S-file viewer, major fault code, scan time statistics).
- Cross Reference report and "Search/Go To" for finding all uses of an address.
- Data file monitor, and Custom Data Monitor for grouped watch lists.
- Controller Properties for channel configuration, memory usage, and processor password.

### Backup, Restore, and Change Management

1. Upload the program from the live processor and save as `.RSS`. Always keep the file with the project name, processor type, OS revision, date, and a change log.
2. Compare online and offline versions before downloading to catch undocumented changes. Project comparison features depend on the RSLogix 500 edition.
3. Record the full communication configuration, including channel settings, node addresses, IP configuration, and MSG partners.
4. Store archives in a controlled repository. Rockwell's FactoryTalk AssetCentre or a standard version control system can manage the files, but the `.RSS` binary diffs poorly, so also export an ASCII `.SLC` for human review. [Behavior of third-party tools may vary]
5. Keep a documented spares kit (processor, power supply, key I/O modules, communication adapters, battery).
6. When replacing a processor, match the catalog number and OS revision. Check that the program fits the replacement's memory and features.

### Cybersecurity

Legacy controllers have limited or no built-in security. PCCC messaging over serial and Ethernet generally offers no authentication or encryption. A processor password may be set, but treat it as a weak control.

- Place legacy controllers behind network segmentation (industrial DMZ, firewall rules limiting TCP 44818 and related ports to engineering stations).
- Restrict physical access to serial ports, key switches, and programming ports.
- Disable unused channels and services where the model allows.
- Monitor for unauthorized program downloads or mode changes using passive network monitoring.
- Review current CISA and Rockwell Automation security advisories for specific models. [Unverified for individual CVEs and affected versions]
- Do not rely on the processor password as the only protection. Apply compensating controls consistent with IEC 62443 zone and conduit principles.

### Lifecycle, Spares, and Migration

Rockwell Automation has moved these families through its product lifecycle phases, and individual catalog numbers differ in status. [Unverified for any specific catalog number; check Rockwell's lifecycle status tools before planning purchases.]

```mermaid
flowchart TD
    A["Legacy system assessment"] --> B{"Risk: spares, expertise, downtime tolerance"}
    B -- "Low risk" --> C["Maintain: spares stock, backups, documentation"]
    B -- "Medium risk" --> D["Partial migration: replace CPU, retain I/O"]
    B -- "High risk" --> E["Full migration: new controller and I/O"]
    D --> F["Rewire or adapt I/O using remote I/O adapters or conversion systems"]
    E --> G["Convert logic and rewrite HMI and comms"]
    F --> H["Test offline, then staged cutover"]
    G --> H
    C --> I["Reassess periodically"]
```

**Typical successor families (verify against current Rockwell Automation migration guidance):**

| Legacy | Common Replacement Direction |
| --- | --- |
| PLC-5 | ControlLogix or CompactLogix, with DH+/RIO bridge modules for phased migration |
| SLC 500 | CompactLogix or ControlLogix |
| MicroLogix | Micro800 (Connected Components Workbench) or CompactLogix |

**Logic conversion notes:**

- Rockwell provides an import/conversion path in Logix Designer that reads exported ASCII files (`.PC5`, `.SLC`) from RSLogix 5/500. Availability and behavior depend on the Logix Designer version.
- Data files commonly convert to arrays (for example, `N7` to an `N7[...]` array), and timers and counters convert to native TIMER/COUNTER structures. Timer units in Logix are milliseconds, so verify time bases and PRE values.
- MSG, block transfer, ASCII, PID, and SFC logic usually need manual review and rework.
- Rack/group/slot I/O addresses must be remapped to module-defined tags.
- Status file bits (`S:`) have no direct tag equivalent. Replace them with GSV/SSV instructions and controller properties as appropriate.
- Retest integer overflow, rounding, and indirect addressing behavior, because semantics differ between 16-bit legacy files and DINT-based Logix tags.
- Plan for HMI, drive, and third-party device communication changes at the same time.

**Staged migration options:**

1. **Like-for-like replacement:** Fastest and lowest engineering effort, but preserves obsolescence risk.
2. **I/O retention:** Replace the processor and keep the existing I/O through a remote I/O adapter or a bridge module.
3. **Wiring conversion systems:** Pre-wired conversion kits map legacy I/O terminals to new modules to reduce rewiring time and error.
4. **Full replacement:** New controller, I/O, and network with full logic rework and documentation.

### Best Practices

- Reserve data file number ranges by function (for example, N7 for process variables, N10 to N19 for recipes) and document the map.
- Fill in the Address Description and Symbol fields in RSLogix 500 for every used address. This is the only documentation many legacy programs carry.
- Use subroutine files for logical sections (alarms, sequencing, scaling) to keep the main file readable.
- Avoid duplicate OTE coils. Prefer OTL/OTU only where retentive behavior is required and documented.
- Wire stop, overload, and safety-related permissives so the field state is true when healthy. Use hardwired safety circuits for personnel protection, not controller logic alone.
- Keep scan time well below the watchdog, and use interrupts sparingly because they affect timing.
- Back up before and after every change and record the processor OS revision.

### Common Pitfalls

- Using the wrong octal vs. decimal convention (PLC-5 rack/group/bit is octal, SLC and MicroLogix bit numbers are decimal).
- Mixing 16-bit integer limits with large process values and silently overflowing.
- Leaving forces enabled after troubleshooting.
- Triggering MSG instructions every scan and saturating the channel.
- Allowing the battery to die on a processor with no memory module and no recent archive.
- Assuming firmware or OS-specific features exist on every processor of the same family.
- Treating the password as a security boundary.

**Conclusion**

PLC-5, SLC 500, and MicroLogix share a file-based data model, a common PCCC messaging heritage, and a similar ladder instruction set, but they differ in addressing format, hardware, memory limits, and available networks. Competence on this platform means reading and editing RSLogix 500/5 projects, configuring RSLinx drivers, interpreting status files and fault codes, managing backups and spares, applying network security controls, and planning staged migration to the Logix platform.

**Related Topics**

- RSLinx Classic driver configuration and troubleshooting
- PCCC and DF1 protocol analysis
- DH+ and Remote I/O network design and termination
- DH-485 network commissioning with 1747-AIC
- PID tuning with the PD data file
- High-speed counter, PTO, and PWM configuration on MicroLogix
- Block transfer programming for 1771 intelligent modules
- SFC and Structured Text on PLC-5 Enhanced processors
- RSLogix Emulate 500 testing workflows
- Logix Designer import and conversion of legacy projects
- 1756-DHRIO and remote I/O bridging for phased migration
- FactoryTalk AssetCentre for legacy program version control
- IEC 62443 segmentation for legacy controller networks
- Micro800 and Connected Components Workbench as a MicroLogix successor