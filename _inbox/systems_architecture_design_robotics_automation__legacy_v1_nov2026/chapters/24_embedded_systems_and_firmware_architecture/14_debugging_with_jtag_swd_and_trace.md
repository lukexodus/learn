## Debugging with JTAG, SWD and Trace


### Scope and Motivation

On-chip debug gives a developer control and visibility over a running target: halting and stepping the CPU, reading and writing memory and registers, setting breakpoints and watchpoints, programming flash, and recording what the processor did. Three layers cooperate:

- **Debug transport:** the wires and protocol between probe and chip (JTAG, IEEE 1149.1, or Arm Serial Wire Debug, SWD).
- **On-chip debug architecture:** the Arm Debug Interface (ADI), CoreSight components, and the core's memory-mapped debug registers.
- **Trace:** hardware that emits a record of execution and data events without stopping the CPU (ITM, DWT, ETM, MTB, TPIU).

In robotics and automation the distinction between halting and non-halting techniques matters. A halted core stops the control loop while motors, heaters, or valves may still be energized, and communications and watchdog timers keep running. Trace, live memory access, and low-overhead logging let developers observe a real-time system at full speed.

**Scope note:** the examples focus on Arm Cortex-M (Armv6-M, Armv7-M, Armv8-M) with ADIv5, and on OpenOCD and GDB as host tools. Register addresses follow the Armv7-M architecture. Armv6-M and Armv8-M differ in places, and component presence is implementation-defined. Tool command syntax changes between versions. Confirm both against the device reference manual and the core's Technical Reference Manual, and test on the target.

**Key Points**

- JTAG is a general test and debug bus. SWD is Arm's two-wire alternative. Both lead to the same Debug Access Port (DAP) and the same memory-mapped debug registers.
- Memory can be read and written through the DAP while the core runs ("background access"). Core registers can be read only while it is halted.
- Hardware breakpoint and watchpoint comparators are scarce (typically 2 to 8 each), so debuggers fall back to software breakpoints in RAM.
- Trace bandwidth rises from on-chip buffers (MTB, ETB) to a single SWO pin to a parallel trace port. Only the parallel port is practical for full instruction trace.
- A halted energized robot can be dangerous, and a blocking `printf` can change the timing it is meant to observe.
- The debug port is also an attack surface. Production units normally lock it.

---

### Debug System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 310" width="720" height="310" role="img" aria-label="Debug system architecture: host, probe and target debug access port">
<rect width="720" height="310" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Debug System Architecture (svg_diagram)</text>
<rect x="16" y="60" width="110" height="130" fill="#e0e7ff" stroke="#333333" />
<text x="71" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Host PC</text>
<text x="71" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">IDE + GDB</text>
<text x="71" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">GDB server:</text>
<text x="71" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OpenOCD, pyOCD,</text>
<text x="71" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">J-Link, probe-rs</text>
<rect x="182" y="60" width="110" height="130" fill="#fde68a" stroke="#333333" />
<text x="237" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Debug probe</text>
<text x="237" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CMSIS-DAP,</text>
<text x="237" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ST-LINK, J-Link,</text>
<text x="237" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Black Magic</text>
<line x1="126" y1="125" x2="176" y2="125" stroke="#333333" stroke-width="1.5" />
<polygon points="182,125 174,121 174,129" fill="#333333" />
<text x="154" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">USB</text>
<line x1="292" y1="100" x2="408" y2="100" stroke="#333333" stroke-width="1.5" />
<polygon points="414,100 406,96 406,104" fill="#333333" />
<text x="352" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">SWD or JTAG</text>
<line x1="402" y1="150" x2="298" y2="150" stroke="#333333" stroke-width="1.5" />
<polygon points="292,150 300,146 300,154" fill="#333333" />
<text x="350" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">SWO / TRACE</text>
<rect x="402" y="44" width="304" height="236" fill="#f3f4f6" stroke="#333333" />
<text x="414" y="62" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Target MCU</text>
<rect x="414" y="76" width="124" height="44" fill="#a7d8f0" stroke="#333333" />
<text x="476" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SWJ-DP / SW-DP</text>
<text x="476" y="111" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">(Debug Port)</text>
<rect x="414" y="132" width="124" height="44" fill="#a7d8f0" stroke="#333333" />
<text x="476" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MEM-AP (AHB-AP)</text>
<text x="476" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">(Access Port)</text>
<rect x="414" y="188" width="124" height="44" fill="#ffffff" stroke="#333333" />
<text x="476" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Flash, SRAM,</text>
<text x="476" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">peripherals</text>
<rect x="552" y="76" width="144" height="56" fill="#c7e9c0" stroke="#333333" />
<text x="624" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Core debug (DHCSR)</text>
<text x="624" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">FPB + DWT</text>
<rect x="552" y="144" width="144" height="56" fill="#fbcfe8" stroke="#333333" />
<text x="624" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ITM, ETM, MTB</text>
<text x="624" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">TPIU (SWO / port)</text>
<line x1="476" y1="120" x2="476" y2="126" stroke="#333333" stroke-width="1.5" />
<polygon points="476,132 472,125 480,125" fill="#333333" />
<line x1="476" y1="176" x2="476" y2="182" stroke="#333333" stroke-width="1.5" />
<polygon points="476,188 472,181 480,181" fill="#333333" />
<polyline points="538,154 545,154 545,104 546,104" fill="none" stroke="#333333" stroke-width="1.5" />
<polygon points="552,104 545,100 545,108" fill="#333333" />

<text x="360" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">DAP = DP + APs. Trace data leaves through the TPIU on SWO or a parallel trace port.</text>

</svg>

| Component | Role |
| --- | --- |
| Host debugger (GDB, IDE) | Symbolic debugging; speaks the GDB Remote Serial Protocol (RSP) to a GDB server |
| GDB server | Translates RSP into probe operations (OpenOCD, pyOCD, J-Link GDB Server, probe-rs, or one built into Black Magic Probe) |
| Debug probe | Converts USB (or Ethernet) commands into JTAG or SWD waveforms and captures SWO or trace |
| Debug Port (DP) | Chip-side protocol endpoint: JTAG-DP, SW-DP, or the combined SWJ-DP |
| Access Port (AP) | Bridge from the DP to a bus: MEM-AP (AHB-AP, APB-AP, AXI-AP) or JTAG-AP |
| CoreSight components | Debug and trace blocks discovered through ROM tables: core debug, FPB, DWT, ITM, ETM, TPIU, CTI, funnels, trace buffers |

---

### JTAG (IEEE 1149.1)

#### Signals

| Signal | Direction (target view) | Behavior |
| --- | --- | --- |
| TCK | Input | Test clock. TMS and TDI are sampled on the rising edge. |
| TMS | Input | Test mode select. Steers the TAP state machine on each rising TCK edge. |
| TDI | Input | Serial data into the selected register |
| TDO | Output | Serial data out. It changes on the falling edge of TCK and is tri-stated outside shift states. |
| nTRST | Input (optional) | Asynchronous TAP reset, active low |
| RTCK | Output (optional) | Returned clock for adaptive clocking on cores that need it |

#### TAP Controller

The Test Access Port (TAP) is a 16-state machine driven only by TMS. Holding TMS high for five TCK cycles reaches Test-Logic-Reset from any state, so no reset pin is strictly required.

```mermaid
stateDiagram-v2
    direction LR
    state "Test-Logic-Reset" as TLR
    state "Run-Test/Idle" as RTI
    state "Select-DR-Scan" as SDS
    state "Capture-DR" as CDR
    state "Shift-DR" as SHDR
    state "Exit1-DR" as E1D
    state "Pause-DR" as PD
    state "Exit2-DR" as E2D
    state "Update-DR" as UDR
    state "Select-IR-Scan" as SIS
    state "Capture-IR" as CIR
    state "Shift-IR" as SHIR
    state "Exit1-IR" as E1I
    state "Pause-IR" as PI
    state "Exit2-IR" as E2I
    state "Update-IR" as UIR
    [*] --> TLR
    TLR --> TLR: 1
    TLR --> RTI: 0
    RTI --> RTI: 0
    RTI --> SDS: 1
    SDS --> CDR: 0
    SDS --> SIS: 1
    CDR --> SHDR: 0
    CDR --> E1D: 1
    SHDR --> SHDR: 0
    SHDR --> E1D: 1
    E1D --> PD: 0
    E1D --> UDR: 1
    PD --> PD: 0
    PD --> E2D: 1
    E2D --> SHDR: 0
    E2D --> UDR: 1
    UDR --> RTI: 0
    UDR --> SDS: 1
    SIS --> CIR: 0
    SIS --> TLR: 1
    CIR --> SHIR: 0
    CIR --> E1I: 1
    SHIR --> SHIR: 0
    SHIR --> E1I: 1
    E1I --> PI: 0
    E1I --> UIR: 1
    PI --> PI: 0
    PI --> E2I: 1
    E2I --> SHIR: 0
    E2I --> UIR: 1
    UIR --> RTI: 0
    UIR --> SDS: 1
```

Edge labels show the TMS value. Two scan sequences cover most operations, both starting from Run-Test/Idle:

- **Instruction scan:** TMS = 1, 1, 0, 0 enters Shift-IR. Shift the instruction with TMS = 0, setting TMS = 1 on the last bit to reach Exit1-IR. Then TMS = 1 reaches Update-IR (the instruction takes effect) and TMS = 0 returns to Idle.
- **Data scan:** TMS = 1, 0, 0 enters Shift-DR. Shift the data with the same last-bit rule, then Update-DR and Idle.

#### Registers and Instructions

- **Instruction Register (IR):** device-specific length (4 bits in an Arm JTAG-DP, 5 bits in many vendor boundary-scan TAPs). Capture-IR loads a pattern ending in binary `01`, which lets tools measure chain length.
- **BYPASS:** a 1-bit data register, selected by an all-ones instruction. A device in BYPASS adds one bit of delay to the chain.
- **IDCODE:** a 32-bit identification register, the default selection after Test-Logic-Reset when implemented.
- **Boundary-scan register:** one cell per pin, used by EXTEST (drive and sample pins), SAMPLE/PRELOAD (observe or preload without disturbing the core), and optionally INTEST, CLAMP, and HIGHZ.

IDCODE layout:

| Bits | Field |
| --- | --- |
| 31:28 | Version |
| 27:12 | Part number |
| 11:1 | Manufacturer identity (JEDEC JEP106-based) |
| 0 | Always 1 |

**Example**

Decode `0x4BA00477` (typical of a Cortex-M4 JTAG-DP):

- Version = `0x4`
- Part number = `0xBA00`
- Manufacturer = `0x23B` (Arm)
- Bit 0 = 1

Decode `0x06413041` (a vendor boundary-scan TAP of the kind found on STM32F4 devices; values vary by device and revision): version `0x0`, part `0x6413`, manufacturer `0x020` (STMicroelectronics).

#### Daisy Chains

Several TAPs share TCK and TMS, with TDO of one feeding TDI of the next. The shifted IR length is the sum of all IR lengths:

$$L_{IR} = \sum_{i} l_i$$

When only device $k$ is addressed and all others are in BYPASS, the data scan length is:

$$L_{DR} = d_k + (N-1)$$

where $d_k$ is the selected register length and $N$ the number of devices. The host must pad scans with the leading and trailing bypass bits. Debuggers read a scan-chain description (OpenOCD `-irlen` settings, or a configuration file) for this reason.

#### Boundary Scan

Boundary scan tests board assembly without a bed-of-nails fixture. Pins are driven through EXTEST and sampled at the neighbor to find opens and shorts. A BSDL (Boundary Scan Description Language) file describes each device's cells and instructions. The same TAP is used for in-system programming of CPLDs and FPGAs (SVF/XSVF files) and, on some parts, flash.

#### Arm JTAG-DP

An Arm JTAG-DP uses a 4-bit IR:

| Instruction | IR value | Purpose |
| --- | --- | --- |
| ABORT | `0b1000` | Abort the current AP transaction or clear error flags |
| DPACC | `0b1010` | Access a DP register |
| APACC | `0b1011` | Access an AP register |
| IDCODE | `0b1110` | Read the DP identification |
| BYPASS | `0b1111` | Bypass |

DPACC and APACC data registers are 35 bits: a read/write bit and two address bits (A[3:2]) followed by 32 data bits. The 3-bit acknowledge returned is `0b010` for OK/FAULT and `0b001` for WAIT, which differs from the SWD encoding. JTAG-DP reads are pipelined: the data for a read appears during the next scan, and the final result is fetched with a read of the DP RDBUFF register.

---

### Serial Wire Debug (SWD)

#### Signals and Framing

SWD uses SWCLK (driven by the host) and a bidirectional SWDIO, plus optional SWO (trace output) and nRESET. It is a packetized, half-duplex protocol: the host always starts a transfer, the bus is turned around between driver changes, and all fields are sent least-significant bit first.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 250" width="720" height="250" role="img" aria-label="SWD read and write transaction frame layouts">
<rect width="720" height="250" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">SWD Transaction Frames (svg_diagram)</text>

<text x="20" y="46" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Read: target drives ACK and data</text>

<rect x="20" y="52" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="40" y="52" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="60" y="52" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="80" y="52" width="40" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="120" y="52" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="140" y="52" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="160" y="52" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="180" y="52" width="20" height="30" fill="`#d1d5db`" stroke="`#333333`" />

<rect x="200" y="52" width="60" height="30" fill="`#a7d8f0`" stroke="`#333333`" />

<rect x="260" y="52" width="220" height="30" fill="`#a7d8f0`" stroke="`#333333`" />

<rect x="480" y="52" width="20" height="30" fill="`#a7d8f0`" stroke="`#333333`" />

<rect x="500" y="52" width="20" height="30" fill="`#d1d5db`" stroke="`#333333`" />

<g font-family="Arial, sans-serif" font-size="9" text-anchor="middle" fill="`#111111`">

<text x="30" y="71">St</text><text x="50" y="71">AP</text><text x="70" y="71">RW</text>

<text x="100" y="71">A[3:2]</text><text x="130" y="71">Par</text><text x="150" y="71">Sp</text><text x="170" y="71">Pk</text>

<text x="190" y="71">T</text><text x="230" y="71">ACK</text><text x="370" y="71">DATA[31:0]</text>

<text x="490" y="71">P</text><text x="510" y="71">T</text>

</g>

<text x="20" y="124" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Write: host drives request and data</text>

<rect x="20" y="130" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="40" y="130" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="60" y="130" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="80" y="130" width="40" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="120" y="130" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="140" y="130" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="160" y="130" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="180" y="130" width="20" height="30" fill="`#d1d5db`" stroke="`#333333`" />

<rect x="200" y="130" width="60" height="30" fill="`#a7d8f0`" stroke="`#333333`" />

<rect x="260" y="130" width="20" height="30" fill="`#d1d5db`" stroke="`#333333`" />

<rect x="280" y="130" width="220" height="30" fill="`#fde68a`" stroke="`#333333`" />

<rect x="500" y="130" width="20" height="30" fill="`#fde68a`" stroke="`#333333`" />

<g font-family="Arial, sans-serif" font-size="9" text-anchor="middle" fill="`#111111`">

<text x="30" y="149">St</text><text x="50" y="149">AP</text><text x="70" y="149">RW</text>

<text x="100" y="149">A[3:2]</text><text x="130" y="149">Par</text><text x="150" y="149">Sp</text><text x="170" y="149">Pk</text>

<text x="190" y="149">T</text><text x="230" y="149">ACK</text><text x="270" y="149">T</text>

<text x="390" y="149">DATA[31:0]</text><text x="510" y="149">P</text>

</g>

<rect x="548" y="56" width="14" height="14" fill="#fde68a" stroke="#333333" />
<text x="570" y="67" font-family="Arial, sans-serif" font-size="11" fill="#111111">Host drives</text>
<rect x="548" y="80" width="14" height="14" fill="#a7d8f0" stroke="#333333" />
<text x="570" y="91" font-family="Arial, sans-serif" font-size="11" fill="#111111">Target drives</text>
<rect x="548" y="104" width="14" height="14" fill="#d1d5db" stroke="#333333" />
<text x="570" y="115" font-family="Arial, sans-serif" font-size="11" fill="#111111">T = turnaround (1 clock)</text>

<text x="20" y="190" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">St = Start (1), AP = APnDP, RW = RnW, Par = even parity of AP, RW, A2, A3, Sp = Stop (0), Pk = Park (1), P = data parity</text>

<text x="20" y="210" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">ACK on the wire, LSB first: OK = 001, WAIT = 010, FAULT = 100. DATA is drawn narrower than its 32 clocks.</text>

<text x="20" y="230" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Clocks per 32-bit transfer: 8 + 1 + 3 + 32 + 1 + 1 = 46, plus idle cycles with SWDIO low.</text>

</svg>

The 8-bit request is: Start = 1, APnDP, RnW, A[2], A[3], Parity, Stop = 0, Park = 1. Parity is the even parity (XOR) of APnDP, RnW, A[2], and A[3]. On WAIT or FAULT there is no data phase (with overrun detection disabled), and the host retries after WAIT.

**Example**

A DPIDR read has APnDP = 0, RnW = 1, and A[3:2] = 00. Parity = 0 ⊕ 1 ⊕ 0 ⊕ 0 = 1. Sending bit 0 first, the byte is Start(1) + RnW(4) + Parity(32) + Park(128) = `0xA5`.

| Transfer | APnDP | RnW | A[3:2] | Request byte |
| --- | --- | --- | --- | --- |
| DP read DPIDR (0x0) | 0 | 1 | 00 | `0xA5` |
| DP write ABORT (0x0) | 0 | 0 | 00 | `0x81` |
| DP write CTRL/STAT (0x4) | 0 | 0 | 01 | `0xA9` |
| DP read CTRL/STAT (0x4) | 0 | 1 | 01 | `0x8D` |
| DP write SELECT (0x8) | 0 | 0 | 10 | `0xB1` |
| DP read RDBUFF (0xC) | 0 | 1 | 11 | `0xBD` |
| AP write CSW (0x0) | 1 | 0 | 00 | `0xA3` |
| AP write TAR (0x4) | 1 | 0 | 01 | `0x8B` |
| AP write DRW (0xC) | 1 | 0 | 11 | `0xBB` |
| AP read DRW (0xC) | 1 | 1 | 11 | `0x9F` |

#### Line Reset and Protocol Selection

Many chips power up with a combined SWJ-DP that listens for either protocol on the same pins (TMS/SWDIO and TCK/SWCLK):

1. **Line reset:** at least 50 SWCLK cycles with SWDIO high, then at least 2 idle cycles with SWDIO low.
2. **Select sequence:** the 16-bit value `0xE79E`, sent LSB first, switches the DP from JTAG to SWD. The reverse, SWD to JTAG, is `0xE73C`.
3. **Line reset again**, then idle cycles.
4. **Read DPIDR first.** Nothing else is accepted as the first transfer after reset (a multi-drop DPv2 target first expects a TARGETSEL write).

DPv2 devices can also power up in a dormant state, which requires a 128-bit selection alert and an activation code before the line reset. Probe firmware and OpenOCD scripts handle this per target.

#### Errors and Recovery

The DP latches sticky flags. After a bad access, STICKYERR makes later transfers return FAULT until the flag is cleared. Writing `0x1E` to the DP ABORT register clears STKCMPCLR, STKERRCLR, WDERRCLR, and ORUNERRCLR. Bit 0 of ABORT (DAPABORT) additionally aborts an AP transaction that is stuck in WAIT.

#### Throughput

Each 32-bit transfer costs 46 clocks plus idle cycles:

$$B_{max} \approx \frac{4\, f_{SWCLK}}{46 + N_{idle}} \ \text{bytes/s}$$

With $f_{SWCLK} = 4$ MHz and $N_{idle} = 8$, this gives about 296 kB/s. Real throughput is lower because of USB latency and AP read posting. AP auto-increment is guaranteed only within 1 KiB address blocks, so block transfers must rewrite the Transfer Address Register (TAR) at those boundaries.

#### JTAG versus SWD

| Criterion | JTAG | SWD |
| --- | --- | --- |
| Pins | 4 (plus optional nTRST, RTCK) | 2 (plus optional SWO, nRESET) |
| Error handling | No parity on scan data; ACK only from the DP | Parity on request and data; ACK per transfer |
| Multiple devices | Daisy chain | Multi-drop (DPv2) |
| Boundary scan, FPGA/CPLD programming | Yes | No |
| SWO trace | Shares the TDO pin, so conflicts in JTAG mode | Frees a pin for SWO |
| Typical use on small Cortex-M | Rare | Default |

Cortex-M0 and M0+ implementations commonly provide SWD only (implementation-defined).

---

### Arm Debug Interface

#### Debug Port Registers

| Address | Read | Write |
| --- | --- | --- |
| 0x0 | DPIDR | ABORT |
| 0x4 | CTRL/STAT | CTRL/STAT |
| 0x8 | RESEND (SWD) | SELECT |
| 0xC | RDBUFF | TARGETSEL (DPv2 multi-drop) |

DPv2 adds register banking through SELECT.DPBANKSEL, so address 0x4 can expose further registers.

**DPIDR** fields: revision [31:28], part number [27:20], MIN [16], version [15:12], designer [11:1], bit 0 always 1. `0x2BA01477` decodes to revision 2, part `0xBA`, DP version 1, designer `0x23B` (Arm). A Cortex-M0+ SW-DP often reads `0x0BC11477` (implementation-defined).

**CTRL/STAT** bits used in practice:

| Bit | Name | Meaning |
| --- | --- | --- |
| 0 | ORUNDETECT | Enable overrun detection |
| 1 | STICKYORUN | Sticky overrun flag |
| 4 | STICKYCMP | Sticky compare flag |
| 5 | STICKYERR | Sticky error: later transfers return FAULT until cleared |
| 6 | READOK | Last read was successful |
| 7 | WDATAERR | Write data error |
| 28 | CDBGPWRUPREQ | Request debug power-up |
| 29 | CDBGPWRUPACK | Debug power-up acknowledged |
| 30 | CSYSPWRUPREQ | Request system power-up |
| 31 | CSYSPWRUPACK | System power-up acknowledged |

**SELECT** holds APSEL [31:24] (which AP), APBANKSEL [7:4] (which four-register bank of that AP), and DPBANKSEL [3:0].

#### Memory Access Port Registers

| Offset | Register | Purpose |
| --- | --- | --- |
| 0x00 | CSW | Control and status: transfer size, auto-increment, protection attributes |
| 0x04 | TAR | Transfer address |
| 0x0C | DRW | Data read/write: accesses memory at TAR |
| 0x10 to 0x1C | BD0 to BD3 | Banked data (words at TAR with the low address bits masked) |
| 0xF8 | BASE | Address of the ROM table |
| 0xFC | IDR | AP identification |

CSW fields: Size [2:0] (`000` 8-bit, `001` 16-bit, `010` 32-bit), AddrInc [5:4] (`01` single increment), DeviceEn (bit 6), TrInProg (bit 7), Prot [30:24] (bus protection attributes, core and vendor specific), and DbgSwEnable (bit 31). Registers above 0x0C live in higher banks: IDR at 0xFC is reached with APBANKSEL = 0xF and a register offset of 0xC.

**Example**

IDR `0x24770011` decodes to revision 2, designer `0x23B` (Arm), class `0x8` (MEM-AP), and type `0x1` (AMBA AHB). This is the typical AHB-AP of a Cortex-M3 or M4.

**AP reads are posted.** The data returned by an AP read belongs to the previous AP read. The value of the last read is fetched by reading DP RDBUFF, which does not start a new AP access.

#### ROM Tables and Component Discovery

The AP's BASE register points to a CoreSight ROM table (conventionally `0xE00FF000` on Cortex-M). Each entry is an offset to a component, and each component carries Component ID registers at offsets `0xFF0` to `0xFFC` with a preamble of `0xB105xx0D`. The class field identifies a ROM table (`0x1`) or a CoreSight component (`0x9`). Debuggers walk the table to find the System Control Space (`0xE000E000`), DWT (`0xE0001000`), FPB (`0xE0002000`), ITM (`0xE0000000`), TPIU (`0xE0040000`), and the ETM where fitted (`0xE0041000` on Cortex-M3 and M4).

#### Connection Sequence

```mermaid
flowchart TD
    A["Power target, check VTref"] --> B["Line reset: 50 or more SWCLK cycles with SWDIO high"]
    B --> C["JTAG-to-SWD select sequence 0xE79E"]
    C --> D["Line reset, then idle cycles"]
    D --> E["Read DPIDR"]
    E --> F{"ACK OK and plausible ID?"}
    F -- No --> X["Report failure: check wiring, power, reset, clock speed"]
    F -- Yes --> G["Write ABORT 0x1E to clear sticky flags"]
    G --> H["Write CTRL/STAT: CDBGPWRUPREQ and CSYSPWRUPREQ"]
    H --> I["Poll CTRL/STAT until both ACK bits are set"]
    I --> J["Select AP, read IDR and ROM table BASE"]
    J --> K["Configure CSW and TAR for 32-bit auto-increment"]
    K --> L["Access memory: halt core, program flash, run"]
```

#### Minimal Host-Side SWD in C

This is the layer inside a probe's firmware. It shows how a transfer maps to the frames above. Timing hooks are platform-specific:

```c
#include <stdint.h>

extern void swclk(int level);
extern void swdio_out(int level);        /* drive SWDIO and make it an output */
extern void swdio_release(void);         /* make SWDIO an input */
extern int  swdio_in(void);
extern void half_period_delay(void);

enum { ACK_WAIT = 0x2, ACK_FAULT = 0x4 };
#define ERR_PARITY   0x100
#define ERR_PROTOCOL 0x200

static uint32_t parity32(uint32_t v) {
    v ^= v >> 16; v ^= v >> 8; v ^= v >> 4; v ^= v >> 2; v ^= v >> 1;
    return v & 1u;
}
static void put_bits(uint32_t v, unsigned n) {            /* LSB first */
    for (unsigned i = 0; i < n; i++) {
        swclk(0); swdio_out((v >> i) & 1u); half_period_delay();
        swclk(1); half_period_delay();
    }
}
static uint32_t get_bits(unsigned n) {
    uint32_t v = 0;
    for (unsigned i = 0; i < n; i++) {
        swclk(0); half_period_delay();
        v |= (uint32_t)swdio_in() \<\< i;                    /* sample before the rising edge */
        swclk(1); half_period_delay();
    }
    return v;
}
static void turnaround(void) {
    swdio_release();
    swclk(0); half_period_delay(); swclk(1); half_period_delay();
}

/* Returns 0 on success, otherwise the ACK value or an ERR_* code. */
int swd_transfer(unsigned apndp, unsigned rnw, unsigned addr, uint32_t *data) {
    unsigned a2 = (addr \>\> 2) & 1u, a3 = (addr >> 3) & 1u;
    unsigned par = (apndp ^ rnw ^ a2 ^ a3) & 1u;
    unsigned req = 1u | (apndp << 1) | (rnw << 2) | (a2 << 3) | (a3 << 4) | (par << 5) | (1u << 7);
    int status = 0;

    put_bits(req, 8);
    turnaround();
    unsigned ack = get_bits(3);
    if (ack == 0x1) {                                      /* OK */
        if (rnw) {
            uint32_t v = get_bits(32);
            unsigned p = get_bits(1);
            turnaround();
            if (p != parity32(v)) status = ERR_PARITY; else *data = v;
        } else {
            turnaround();
            put_bits(*data, 32);
            put_bits(parity32(*data), 1);
        }
    } else {
        turnaround();                                      /* no data phase on WAIT or FAULT */
        status = (ack == ACK_WAIT || ack == ACK_FAULT) ? (int)ack : ERR_PROTOCOL;
    }
    put_bits(0, 8);                                        /* idle cycles, SWDIO low */
    return status;
}

static int xfer_retry(unsigned apndp, unsigned rnw, unsigned addr, uint32_t *d) {
    for (int i = 0; i < 100; i++) {
        int s = swd_transfer(apndp, rnw, addr, d);
        if (s != ACK_WAIT) return s;
    }
    return ACK_WAIT;
}
static int dp_read(unsigned a, uint32_t *v) { return xfer_retry(0, 1, a, v); }
static int dp_write(unsigned a, uint32_t v) { return xfer_retry(0, 0, a, &v); }
static int ap_write(unsigned a, uint32_t v) { return xfer_retry(1, 0, a, &v); }
static int ap_read(unsigned a, uint32_t *v) {              /* posted read: fetch via RDBUFF */
    uint32_t dummy;
    int s = xfer_retry(1, 1, a, &dummy);
    return s ? s : dp_read(0xC, v);
}
int mem_read32(uint32_t addr, uint32_t *v) {
    int s = ap_write(0x4, addr);                           /* TAR */
    return s ? s : ap_read(0xC, v);                        /* DRW */
}
int mem_write32(uint32_t addr, uint32_t v) {
    int s = ap_write(0x4, addr);
    return s ? s : ap_write(0xC, v);
}

int swd_connect(uint32_t *dpidr) {
    put_bits(0xFFFFFFFFu, 32); put_bits(0x00FFFFFFu, 24);  /* line reset: 56 cycles high */
    put_bits(0xE79Eu, 16);                                  /* JTAG-to-SWD */
    put_bits(0xFFFFFFFFu, 32); put_bits(0x00FFFFFFu, 24);  /* line reset */
    put_bits(0, 8);                                         /* idle */
    int s = dp_read(0x0, dpidr);                            /* DPIDR must come first */
    if (s) return s;
    dp_write(0x0, 0x1E);                                    /* ABORT: clear sticky flags */
    dp_write(0x8, 0x00000000);                              /* SELECT: AP 0, bank 0 */
    dp_write(0x4, (1u << 28) | (1u << 30));                 /* request debug and system power-up */
    uint32_t cs = 0;
    for (int i = 0; i < 1000; i++) {
        dp_read(0x4, &cs);
        if ((cs & (1u << 29)) && (cs & (1u << 31))) break;
    }
    if (!((cs & (1u << 29)) && (cs & (1u << 31)))) return -1;
    uint32_t csw;
    ap_read(0x0, &csw);
    ap_write(0x0, (csw & ~0x37u) | 0x12u);                  /* 32-bit, single auto-increment */
    return 0;
}
```

The Prot bits inside CSW are core and vendor specific. Production probes set them explicitly rather than inheriting reset values.

---

### Core Debug on Cortex-M

The processor's debug control is memory-mapped in the System Control Space, so all of it is reachable through the MEM-AP.

| Register | Address (Armv7-M) | Purpose |
| --- | --- | --- |
| DHCSR | `0xE000EDF0` | Halting control and status |
| DCRSR | `0xE000EDF4` | Core register selector (write) |
| DCRDR | `0xE000EDF8` | Core register data |
| DEMCR | `0xE000EDFC` | Debug exception and monitor control, vector catch, `TRCENA` |
| AIRCR | `0xE000ED0C` | Application interrupt and reset control (`SYSRESETREQ`) |

**DHCSR** writes require the key `0xA05F` in bits 31:16. Control bits are `C_DEBUGEN` (0), `C_HALT` (1), `C_STEP` (2), and `C_MASKINTS` (3). Status bits are `S_REGRDY` (16), `S_HALT` (17), `S_SLEEP` (18), `S_LOCKUP` (19), `S_RETIRE_ST` (24), and `S_RESET_ST` (25, cleared when read).

| Action | DHCSR write |
| --- | --- |
| Halt | `0xA05F0003` |
| Resume | `0xA05F0001` |
| Single-step | `0xA05F0005` |
| Single-step with interrupts masked | `0xA05F000D` |

**DEMCR** bits: `VC_CORERESET` (0), `VC_MMERR` (4), `VC_NOCPERR` (5), `VC_CHKERR` (6), `VC_STATERR` (7), `VC_BUSERR` (8), `VC_INTERR` (9), `VC_HARDERR` (10), `MON_EN` (16), `MON_PEND` (17), `MON_STEP` (18), `MON_REQ` (19), and `TRCENA` (24, enables DWT, ITM, and the trace units). Setting a vector-catch bit halts the core when that exception or reset occurs.

**Core register access** while halted uses DCRSR and DCRDR. Selector numbers are R0 to R12 (0 to 12), SP (13), LR (14), DebugReturnAddress (15, the PC to resume at), xPSR (16), MSP (17), PSP (18), the packed CONTROL/FAULTMASK/BASEPRI/PRIMASK (20), FPSCR (33 where present), and S0 to S31 (64 to 95):

```c
uint32_t core_reg_read(unsigned regsel) {
    uint32_t d;
    mem_write32(0xE000EDF4u, regsel & 0x7Fu);                 /* DCRSR: select, read direction */
    do { mem_read32(0xE000EDF0u, &d); } while (!(d & (1u << 16)));   /* S_REGRDY */
    mem_read32(0xE000EDF8u, &d);                              /* DCRDR */
    return d;
}

void core_halt(void) {
    mem_write32(0xE000EDF0u, 0xA05F0003u);                    /* DBGKEY | C_HALT | C_DEBUGEN */
    uint32_t d;
    do { mem_read32(0xE000EDF0u, &d); } while (!(d & (1u << 17)));   /* S_HALT */
}
```

**Reset types:**

| Method | Effect |
| --- | --- |
| Power-on reset | Resets everything, including debug logic |
| Hardware reset pin (nRESET, SRST) | Resets the chip. Whether debug logic is reset is device-dependent. |
| `SYSRESETREQ` (AIRCR write `0x05FA0004`) | Resets the core and system. Debug state such as `C_DEBUGEN`, DEMCR, FPB, and DWT normally survives, so breakpoints persist. |
| `VECTRESET` (Armv7-M) | Resets the core only |

"Reset halt" is typically implemented as `VC_CORERESET` plus a system reset.

**Behavior while halted:** peripherals keep running unless the vendor's debug-freeze registers stop them. The core's SysTick counter normally stops, which is Armv7-M behavior to verify for the core in use. Low-power modes can gate the debug clocks on some devices unless a debug-in-low-power bit is set.

---

### Breakpoints, Watchpoints and Stepping

#### Hardware Resources

| Unit | Function | Typical count (implementation-defined) |
| --- | --- | --- |
| FPB (Flash Patch and Breakpoint) | Instruction breakpoints | 2 to 8 comparators; Armv7-M FPB limited to the Code region `0x00000000` to `0x1FFFFFFF` |
| DWT (Data Watchpoint and Trace) | Data address and value watchpoints, PC match | 2 comparators on M0/M0+; typically 4 on M3, M4, M7, and M33 |

FPB comparator registers start at `FP_COMP0` (`0xE0002008`), controlled by `FP_CTRL` (`0xE0002000`). `FP_CTRL.ENABLE` is bit 0, and `KEY` (bit 1) must be written as 1 to update it. In FPBv1, each comparator holds the word address in `COMP`[28:2] and a `REPLACE` field in [31:30] selecting the lower halfword, upper halfword, or both.

DWT comparators sit at `DWT_COMPn` (`0xE0001020 + 0x10·n`), with `DWT_MASKn` at +4 and `DWT_FUNCTIONn` at +8. `MASK` ignores the low N address bits, giving a range watch. In the Armv7-M encoding, `FUNCTION` values `0b0101`, `0b0110`, and `0b0111` watch reads, writes, and either. Armv8-M uses a different field layout.

```c
/* Watch writes to a variable (Armv7-M DWT encoding) */
CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
DWT->COMP0     = (uint32_t)&g_setpoint;
DWT->MASK0     = 0;            /* exact address */
DWT->FUNCTION0 = 0x6;          /* write watchpoint */
```

#### Software Breakpoints

When hardware comparators run out, or the target is in RAM, the debugger replaces the instruction with `BKPT` (Thumb encoding `0xBE00 | imm8`) and restores it on removal. In flash this requires an erase and reprogram cycle, so it is slow and wears the flash. Debuggers usually prefer hardware breakpoints in flash and use software breakpoints in RAM. A `BKPT` executed with no debugger attached raises a fault (typically HardFault when the DebugMonitor is not enabled).

#### Stepping

`C_STEP` runs one instruction. If an interrupt is pending, the step may land in the handler, so debuggers use `C_MASKINTS` for source-level "step over" without entering ISRs. Masking interrupts while stepping changes timing and can starve peripherals. GDB commands are `break`, `tbreak`, `hbreak` (force hardware), `watch`, `rwatch`, `awatch`, `step`, `next`, and `stepi`.

---

### Debugging Energized and Real-Time Systems

#### Halting Hazards

| Situation | What happens on halt | Mitigation |
| --- | --- | --- |
| PWM timers keep running | Last duty cycle continues with no control updates | Debug-freeze the timer, and use an independent hardware enable or break input on the gate driver |
| PWM timers frozen by debug-freeze | Counter stops and outputs hold their current state [Inference: varies by family; verify] | Never rely on a frozen timer as a safe state |
| Independent watchdog running | Resets the chip a few hundred milliseconds into the pause, losing the session | Enable the vendor's debug-freeze for the watchdog |
| Fieldbus or CAN link | Peer times out and faults the node | Use a long timeout or a dedicated bench master |
| Axis with a gravity load | Holding torque may continue or vanish | Fail-safe mechanical brake; remove or support the load |
| RTOS tick | SysTick stops while halted (normally), but external clocks keep running | Expect time gaps against external references |

Practical rules for bench work: use a current-limited supply, keep the E-stop in reach, remove the mechanical load or support it, and avoid breakpoints in control loops while motors are energized. Use trace and logging instead.

#### Detecting a Debugger

Firmware can read `C_DEBUGEN` to know a debugger has enabled debug. It is set on connect and clears on power-on reset, so it is approximate:

```c
static inline bool debugger_attached(void) {
    return (CoreDebug->DHCSR & CoreDebug_DHCSR_C_DEBUGEN_Msk) != 0;
}
#define DEBUG_BREAK() do { if (debugger_attached()) __BKPT(0); } while (0)
```

A `DEBUG_BREAK()` guarded this way does not fault on production hardware. Policies such as "disable motor outputs automatically when a debugger halts the core" can also be keyed on this.

#### Debug Monitor Mode

Setting `MON_EN` (with `C_DEBUGEN` clear) turns debug events into the DebugMonitor exception instead of halting the core. A monitor handler runs at a configurable priority below time-critical ISRs, so high-priority interrupts such as a current-control loop keep executing while the developer inspects state. Host-tool support is limited, so this is mainly used with custom or RTOS-provided monitors.

#### Observability Ladder

| Technique | Needs | Halts core? | Typical use |
| --- | --- | --- | --- |
| Breakpoints, stepping | DHCSR, FPB | Yes | Logic bugs, state inspection |
| Live variable watch | AHB-AP background access | No | Tuning gains, watching state |
| ITM over SWO | One pin | No (a few cycles per write) | Logging, event markers |
| RTT | RAM buffer and AHB-AP | No | High-rate logging with no pin |
| DWT counters and PC sampling | Trace output | No | Profiling, ISR timing |
| ETM or MTB | Parallel trace port, or SRAM | No | Instruction history, coverage |
| Semihosting | `BKPT 0xAB` | Yes, per call (milliseconds) | Host file I/O during bring-up only |

**Why blocking printf distorts real-time code.** A UART at 115200 baud (8N1) needs $10/115200 \approx 86.8\ \mu s$ per byte. A 40-byte line costs about 3.5 ms if the code waits for each byte, several times longer than a 1 ms control period. An ITM write is a store to a stimulus register (a few cycles when the FIFO has room), so the total instrumentation overhead is roughly:

$$\Delta t \approx N_{writes} \cdot t_{write}$$



---

### Trace

#### Architecture

```mermaid
flowchart LR
    CPU["Cortex-M core"] --> ITM["ITM: software and hardware event packets"]
    CPU --> DWT["DWT: counters, PC sample, exceptions, data trace"]
    CPU --> ETM["ETM: instruction trace"]
    ITM --> ATB["ATB trace bus"]
    DWT --> ATB
    ETM --> ATB
    ATB --> FUN["Funnel"]
    FUN --> TPIU["TPIU: formatter and pin driver"]
    FUN --> ETB["On-chip trace buffer"]
    TPIU --> SWO["SWO: one pin"]
    TPIU --> TP["Parallel port: TRACECLK and TRACED"]
    CPU --> MTB["MTB: branch history in SRAM"]
    SWO --> PROBE["Debug probe"]
    TP --> PROBE
    ETB --> PROBE
    MTB --> PROBE
    PROBE --> HOST["Host decoder: ITM and ETM streams plus ELF image"]
```

Sources identify themselves with an ATB ID (valid values `0x01` to `0x6F`) so a formatter can interleave them. With the formatter disabled, a single source (typically ITM alone) is sent raw, which is the common SWO configuration. Which units exist is implementation-defined. Cortex-M0 and M0+ have no ITM, ETM, or `CYCCNT`. M0+ and some Armv8-M cores offer an optional MTB. M3, M4, and M7 usually have ITM and DWT, with ETM as an optional extra.

#### ITM and SWO

**ITM (Instrumentation Trace Macrocell)** exposes 32 stimulus ports (STIM0 to STIM31) at `0xE0000000 + 4n`. Writing a byte, halfword, or word to a port emits a packet.

| Register | Address | Purpose |
| --- | --- | --- |
| ITM_TER | `0xE0000E00` | Stimulus port enable bits |
| ITM_TPR | `0xE0000E40` | Port privilege mask |
| ITM_TCR | `0xE0000E80` | `ITMENA` (0), `TSENA` (1), `SYNCENA` (2), `DWTENA` (3), `SWOENA` (4), TraceBusID [22:16] |
| ITM_LAR | `0xE0000FB0` | Software lock: write `0xC5ACCE55` to unlock |

**TPIU (Trace Port Interface Unit)** registers: `ACPR` (`0xE0040010`, SWO prescaler [15:0]), `SPPR` (`0xE00400F0`, pin protocol: `1` = Manchester SWO, `2` = NRZ/UART SWO), `FFCR` (`0xE0040304`, formatter control). SWO baud rate:

$$f_{SWO} = \frac{f_{TRACECLKIN}}{ACPR + 1}$$

**Example**

A 72 MHz trace clock and a 2 Mbaud SWO need $ACPR = 72\,000\,000/2\,000\,000 - 1 = 35$. NRZ framing is 8N1, so about 10 bit times per byte, giving roughly 200 kB/s of raw capacity. A byte write to a stimulus port costs 2 bytes on the wire (header plus payload), and a 32-bit write costs 5 bytes for 4 bytes of data. At a 10 kHz control rate this budget allows at most about 4 packed 32-bit words per cycle ($40\,000/10\,000$), before timestamps and other trace sources.

Most probes and debugger front ends configure the TPIU and ITM themselves, so firmware only writes to the stimulus ports. A self-contained configuration for a device where firmware must do it (shown for STM32F4-style vendor bits; adapt per device):

```c
void swo_init(uint32_t cpu_hz, uint32_t swo_hz) {
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;     /* enable DWT, ITM, TPIU */
    DBGMCU->CR |= DBGMCU_CR_TRACE_IOEN;                 /* vendor: assign trace pins */
    DBGMCU->CR &= ~DBGMCU_CR_TRACE_MODE;                /* vendor: asynchronous (SWO) mode */
    TPI->SPPR  = 2;                                     /* NRZ / UART */
    TPI->ACPR  = cpu_hz / swo_hz - 1;
    TPI->FFCR  = 0x00000100;                            /* formatter off (bypass) */
    ITM->LAR   = 0xC5ACCE55;                            /* unlock */
    ITM->TCR   = ITM_TCR_ITMENA_Msk | ITM_TCR_SWOENA_Msk | (1UL << 16);   /* TraceBusID = 1 */
    ITM->TPR   = 0;
    ITM->TER   = 1;                                     /* stimulus port 0 */
}
```

A blocking `ITM_SendChar` loops while the stimulus FIFO is full, so a stalled or unconfigured sink would hang the caller. For control code, drop data instead of waiting:

```c
static inline bool itm_try_send(uint32_t port, uint32_t word) {
    if (!(ITM->TCR & ITM_TCR_ITMENA_Msk) || !(ITM->TER & (1UL << port))) return false;
    if (ITM->PORT[port].u32 == 0) return false;          /* FIFO full */
    ITM->PORT[port].u32 = word;                          /* one 32-bit write: 5 bytes on the wire */
    return true;
}

int _write(int fd, char *ptr, int len) {                 /* printf retarget (newlib) */
    (void)fd;
    for (int i = 0; i < len; i++) ITM_SendChar((uint32_t)ptr[i]);
    return len;
}
```

Binary logging is efficient. One packed word per control cycle (timestamp low bits, current, speed) replaces roughly 30 bytes of formatted text.

#### ITM Packet Format

| Header | Meaning |
| --- | --- |
| `0x00` ×≥5, then `0x80` | Synchronization packet |
| `0x70` | Overflow (trace data was lost) |
| `0xC0` to `0xF0` (low nibble 0) | Local timestamp, format 1, continuation bytes follow |
| `0x10` to `0x60` (low nibble 0) | Local timestamp, format 2, no payload |
| bits [7:3] = port, bit 2 = 0, bits [1:0] = size | Instrumentation packet: size `01`, `10`, `11` = 1, 2, 4 bytes |
| bits [7:3] = ID, bit 2 = 1, bits [1:0] = size | Hardware source packet from the DWT; ID 1 = exception trace, ID 2 = PC sample |

**Example**

Decode `01 48 01 69 01 0A 17 3C 4A 00 08 0E 0B 10`:

- `01 48`: stimulus port 0, byte `0x48` ('H'); `01 69` gives 'i'; `01 0A` gives a newline.
- `17 3C 4A 00 08`: hardware source ID 2 (PC sample), 4-byte payload, little-endian PC = `0x08004A3C`.
- `0E 0B 10`: hardware source ID 1 (exception trace). The payload `0B 10` gives exception number 11 (SVCall) and function 1 (entry). Function 2 is exit and 3 is return.
- A PC sample packet with header `0x15` and one payload byte `0x00` means the core was sleeping.

```python
def decode_itm(data: bytes):
    i, n, events = 0, len(data), []
    while i < n:
        h = data[i]; i += 1
        if h in (0x00, 0x80):                       # synchronization
            continue
        if h == 0x70:                               # overflow
            events.append(("OVERFLOW",)); continue
        if (h & 0x0F) == 0 and (h & 0xC0) == 0xC0:  # local timestamp, format 1
            while i < n:
                b = data[i]; i += 1
                if not (b & 0x80): break
            continue
        if (h & 0x0F) == 0 and 0x10 <= h <= 0x60:  # local timestamp, format 2
            continue
        sz = h & 0x03
        if sz == 0:                                 # extension / global timestamp: not handled
            continue
        size = {1: 1, 2: 2, 3: 4}[sz]
        value = int.from_bytes(data[i:i + size], "little"); i += size
        if (h & 0x04) == 0:
            events.append(("ITM", h >> 3, value))
        else:
            disc = h >> 3
            if disc == 2:
                events.append(("PC_SAMPLE", None if size == 1 else value))
            elif disc == 1:
                events.append(("EXC", value & 0x1FF, (value >> 12) & 0x3))
            else:
                events.append(("HW", disc, value))
    return events
```

**Output**



```
[('ITM', 0, 72), ('ITM', 0, 105), ('ITM', 0, 10),
 ('PC_SAMPLE', 134253116), ('EXC', 11, 1)]
```

#### DWT Profiling

- **Cycle counter:** `DWT->CYCCNT` counts core clock cycles. Enable it with `DEMCR.TRCENA`, then `DWT_CTRL.CYCCNTENA` (bit 0). Some cores (for example Cortex-M7) require unlocking the DWT first (`DWT->LAR = 0xC5ACCE55`). Cortex-M0 and M0+ have no cycle counter.
- **Statistical profiling:** `PCSAMPLENA` (bit 12) emits periodic PC samples. The period is approximately $(POSTPRESET+1) \cdot 2^{6+4\cdot CYCTAP}$ core cycles [Inference: exact edge definition varies, so check the TRM]. A host maps samples to functions with the ELF symbol table to produce a histogram.
- **Exception trace:** `EXCTRCENA` (bit 16) emits enter, exit, and return events. With timestamps, ISR execution time is `T_exit − T_enter` and latency is the interval from the interrupt source to `T_enter`.
- **Event counters:** CPI, exception overhead, sleep, LSU, and folded-instruction counters emit a packet each time an 8-bit counter wraps.

```c
static inline void cyccnt_enable(void) {
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;
}

uint32_t t0 = DWT->CYCCNT;
control_step();
uint32_t cycles = DWT->CYCCNT - t0;          /* wrap-safe unsigned subtraction */
```

Duration is $t = N_{cyc}/f_{CPU}$. The 32-bit counter wraps every $2^{32}/f_{CPU}$ seconds, about 25.6 s at 168 MHz.

#### ETM, MTB and Trace Buffers

**ETM (Embedded Trace Macrocell)** records instruction-level execution compactly. It emits branch decisions and addresses at waypoints, not every instruction, so the host needs the program image (ELF) to reconstruct the instruction stream. This captures every instruction, supports code coverage and hot-path profiling, and shows exactly what happened before a crash. Constraints: it needs a parallel trace port (or a trace buffer), a trace-capable probe, and unmodified, known code. Self-modifying or unknown code cannot be decoded, and trace overflow loses data.

Required bandwidth is roughly $BW_{req} \approx f_{CPU}\cdot IPC \cdot b$, where $b$ is the average bits per instruction after compression, often below one [Inference: workload-dependent]. For a 168 MHz core with IPC near 1 and 0.5 bit per instruction, this is about 84 Mbit/s. The available bandwidth on a single-data-rate port is $n_{pins}\cdot f_{TRACECLK}$, so a 4-bit port at 84 MHz provides 336 Mbit/s, while a 2 Mbaud SWO provides about 2 Mbit/s.

**MTB (Micro Trace Buffer)** stores source and destination addresses for each change of program flow in a circular buffer in on-chip SRAM, eight bytes per branch. Registers are `MTB_POSITION` (`+0x0`), `MTB_MASTER` (`+0x4`), `MTB_FLOW` (`+0x8`), and `MTB_BASE` (`+0xC`). It needs no trace pins, and the buffer is read over SWD after a halt. This suits post-mortem analysis ("what were the last N branches before the fault") on small cores.

**On-chip trace buffers** (ETB or CoreSight TMC in buffer mode) hold a short window of ETM data, readable over SWD or JTAG.

| Trace sink | Pins | Sources | Bandwidth | Needs |
| --- | --- | --- | --- | --- |
| SWO | 1 | ITM, DWT (limited ETM) | Low (MHz range) | Any SWO-capable probe |
| Parallel trace port | 1 clock + 1, 2, or 4 data | ITM, DWT, ETM | High | Trace probe and trace connector |
| MTB | 0 | Branch history | Buffer-limited | SRAM for the buffer |
| ETB / TMC | 0 | ETM, ITM | Buffer-limited | On-chip buffer |

---

### Logging Channels Compared

| Channel | Pins | Core intrusion | Throughput | Notes |
| --- | --- | --- | --- | --- |
| UART printf | 2 (TX, RX) | High if blocking | Limited by baud rate | Works without a debug probe; needs a free UART |
| SWO / ITM | 1 (SWO) | Very low | Low to medium | Not on M0/M0+; probe must decode |
| SEGGER RTT | 0 | Very low | High | Control block in RAM read by the probe over the AP; modes include skip and block-if-FIFO-full |
| Semihosting | 0 | Very high (halts per call) | Very low | Faults or hangs without a debugger |
| USB CDC | USB | Medium | High | Independent of debug port, but depends on a running USB stack |

RTT keeps a control block (`_SEGGER_RTT`) with up and down ring buffers in target RAM. The probe finds it by symbol or by scanning a RAM range and reads it with background memory access while the core runs. Support exists in J-Link, OpenOCD (`rtt` commands), pyOCD, and probe-rs.

Semihosting executes `BKPT 0xAB` with an operation number in R0 and a parameter block in R1. The debugger services the request (for example write to console or open a file) and resumes the core. Each call stalls the core, and a build that uses semihosting will fault on a unit with no debugger attached.

---

### Tooling and Debug Sessions

| Probe | Protocols | Trace | Notes |
| --- | --- | --- | --- |
| CMSIS-DAP / DAPLink | JTAG, SWD | SWO on some | Open specification; widespread on development boards |
| ST-LINK V2 / V3 | JTAG, SWD | SWV (SWO) | On-board on many vendor kits; V3 is faster |
| SEGGER J-Link | JTAG, SWD | SWO, RTT; J-Trace adds parallel ETM | Broad device support; commercial |
| Black Magic Probe | JTAG, SWD | Limited | Built-in GDB server, so no host-side server needed |
| Raspberry Pi Debug Probe | SWD (CMSIS-DAP) | No | Low-cost, includes a UART bridge |
| Lauterbach, Keil ULINKpro, IAR I-jet | JTAG, SWD | Parallel ETM | Professional trace probes |

**OpenOCD configuration** for an STM32F4 board with an ST-LINK (file names vary by version; recent releases also provide `stlink-dap.cfg`):



```
# openocd.cfg
source [find interface/stlink.cfg]
transport select hla_swd
source [find target/stm32f4x.cfg]
adapter speed 4000
reset_config srst_only srst_nogate connect_assert_srst   # connect under reset
```

**GDB session:**



```
$ openocd -f openocd.cfg &
$ arm-none-eabi-gdb build/firmware.elf
(gdb) target extended-remote :3333
(gdb) monitor reset halt
(gdb) load
(gdb) break control_loop_step
(gdb) continue
(gdb) info registers
(gdb) x/8xw $sp
(gdb) watch g_state.speed_ref
(gdb) monitor mdw 0xE000ED28          # read CFSR with OpenOCD's memory-word command
(gdb) monitor resume
```

**SWO capture with OpenOCD** (syntax of the 0.12 series; older releases use `tpiu config`; check `help tpiu`):



```
# Target scripts normally create the TPIU object (here stm32f4x.tpiu)
stm32f4x.tpiu configure -protocol uart -traceclk 168000000 -pin-freq 2000000 -output :2332 -formatter off
stm32f4x.tpiu enable
itm ports on
```

**VS Code with the Cortex-Debug extension** (field names may change between versions):

```json
{
  "type": "cortex-debug",
  "request": "launch",
  "name": "Debug (OpenOCD)",
  "servertype": "openocd",
  "executable": "${workspaceFolder}/build/firmware.elf",
  "configFiles": ["openocd.cfg"],
  "runToEntryPoint": "main",
  "swoConfig": {
    "enabled": true,
    "cpuFrequency": 168000000,
    "swoFrequency": 2000000,
    "source": "probe",
    "decoders": [{ "port": 0, "type": "console", "label": "SWO", "encoding": "ascii" }]
  }
}
```

**Batch use in automation** (for example flashing a hardware-in-the-loop rig from CI):



```
openocd -f openocd.cfg -c "program build/firmware.elf verify reset exit"
```

**RTOS awareness:** GDB servers can list RTOS threads by reading kernel data structures (OpenOCD `-rtos FreeRTOS`, which needs the kernel's thread-list symbols present in the ELF). Stack-usage and per-task views come from the RTOS trace libraries, not from the debug port alone.

---

### Fault Analysis with a Debugger

HardFault is the Cortex-M exception raised when a configurable fault is disabled or escalates. On exception entry the core pushes an 8-word frame (R0 to R3, R12, LR, PC, xPSR), so the stacked PC at offset 24 normally identifies the faulting instruction for precise faults. The Configurable Fault Status Register (CFSR, `0xE000ED28`) gives the cause, the HardFault Status Register (HFSR, `0xE000ED2C`) the escalation state, and the Bus Fault and MemManage Address Registers (BFAR `0xE000ED38`, MMFAR `0xE000ED34`) the address when valid.

1. **Catch the fault early.** Set vector-catch for fault exceptions (DEMCR bits 4 to 10, value `0x7F0` for all) so the debugger halts on entry with the stack intact. In OpenOCD: `cortex_m vector_catch hard_err bus_err mm_err state_err chk_err nocp_err int_err`.
2. **Read the status registers:**



```
(gdb) p/x *(uint32_t *)0xE000ED28     # CFSR
(gdb) p/x *(uint32_t *)0xE000ED2C     # HFSR
(gdb) p/x *(uint32_t *)0xE000ED38     # BFAR (valid if CFSR.BFARVALID)
(gdb) p/x $lr                          # EXC_RETURN: tells which stack holds the frame
(gdb) x/8xw $sp                        # frame if the main stack was in use
(gdb) x/8xw $psp                       # frame if the process stack was in use
(gdb) info symbol 0x08004A3C           # map the stacked PC to a function
(gdb) list *0x08004A3C                 # map it to a source line
```

| EXC_RETURN | Meaning |
| --- | --- |
| `0xFFFFFFF1` | Return to handler mode, main stack, basic frame |
| `0xFFFFFFF9` | Return to thread mode, main stack, basic frame |
| `0xFFFFFFFD` | Return to thread mode, process stack, basic frame |
| `0xFFFFFFE1` / `E9` / `ED` | The same three cases with a floating-point extended frame |

An imprecise bus fault (`CFSR.IMPRECISERR`) means the stacked PC may not be the faulting instruction and BFAR is not valid. A bus fault during exception stacking (`STKERR`) usually points to stack overflow or a corrupted stack pointer. For the instructions leading up to a crash, read the MTB buffer or use ETM trace.

---

### Flash Programming, Reset and Recovery

**Flash programming** works by loading a small position-independent algorithm and a data buffer into target RAM. The debugger sets the core registers (PC, SP, arguments), runs it, and polls until it halts at a breakpoint. CMSIS-Pack FLM files and OpenOCD flash drivers implement this per device. Speed is bounded by the flash's own program time and the SWD or JTAG transfer rate.

**Connection strategies:**

| Strategy | When to use |
| --- | --- |
| Attach (no reset) | Inspect a running system without disturbing it |
| Reset and halt | Normal development: stop at the first instruction after reset |
| Connect under reset | Firmware repurposes the debug pins, enters a low-power state that gates debug clocks, or crashes before the debugger can halt it. Hold nRESET low while connecting, then halt before the application runs. |

**Recovering an unresponsive device:** connect under reset and issue a mass erase. If the firmware stops the debug clocks in sleep, enable the vendor's debug-in-low-power bits during development.

---

### Hardware Design for Debug

**Cortex Debug 10-pin (1.27 mm) pinout:**

| Pin | Signal |
| --- | --- |
| 1 | VTref (target voltage reference) |
| 2 | SWDIO / TMS |
| 3 | GND |
| 4 | SWCLK / TCK |
| 5 | GND |
| 6 | SWO / TDO |
| 7 | KEY (no pin) |
| 8 | NC / TDI |
| 9 | GNDDetect |
| 10 | nRESET |

Layout and electrical practice:

- Route VTref so the probe matches its logic levels to the target.
- Keep traces short. For longer cables, add series damping resistors near the driver and lower the clock speed.
- Keep SWDIO pulled up and SWCLK pulled down (typically 10 kΩ to 100 kΩ), and give nRESET a defined default.
- Reserve the SWD pins and the SWO pin. If SWD pins double as GPIO, remapping them can lock the debugger out.
- Add a trace header (Cortex Debug+ETM, 20-pin) only on boards that need instruction trace. Reserve the trace-clock and data pins (for example PE2 to PE6 on STM32F4, with SWO on PB3).
- Compact options for enclosures and production fixtures are a Tag-Connect footprint or pogo-pin pads with the same signals.
- **Galvanic isolation:** when the target shares a ground with a mains-powered drive or a high-voltage DC bus, use an isolated debug probe. A non-isolated probe can create a ground loop through the host PC's USB ground, and a fault in the power stage can damage the PC.

---

### Debug Security

The debug port gives read and write access to memory and registers, so on a deployed robot it permits firmware extraction, key theft, and bypass of safety logic. Vendors provide readout protection levels. Details are device-specific, but a typical model is:

| Level | Behavior |
| --- | --- |
| Open | Full debug access |
| Read protected | Flash is unreadable through the debug port. Regressing to open triggers a mass erase. |
| Permanently locked | Debug access is disabled and irreversible |

Common practice is to leave debug open during development, lock it at the end of the production line, and keep an authenticated or erase-on-regress path for returned units. On Armv8-M devices with TrustZone, secure and non-secure debug are authorized separately, and the mechanism is vendor-defined. Lock status should be checked in the release pipeline, not assumed.

---

### Troubleshooting

Diagnose bottom-up, one layer at a time: electrical (VTref, ground, continuity), line level (scope SWCLK and SWDIO for the reset pattern and ACK), Debug Port (read DPIDR), Access Port (power-up acknowledged, IDR readable), core (DHCSR readable, halt works), then memory and flash.

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| "No target voltage detected" | VTref missing or target unpowered | Check VTref wiring and power |
| DPIDR reads `0xFFFFFFFF` or `0x00000000` | SWDIO not connected, target unpowered, wrong protocol, SWD pins remapped, reset held, clock too fast | Check wiring, lower the speed, connect under reset |
| Repeated WAIT or FAULT acknowledges | Sticky error set, or AP busy | Write ABORT `0x1E`, retry, lower the speed |
| Halt works but registers read as zero | `S_REGRDY` not polled, or read of a non-halted core | Poll `S_REGRDY`; halt first |
| Works only at low speed | Long wires, weak ground, marginal levels | Shorten leads, improve ground, add damping resistors |
| Breakpoint does not hit in flash | Hardware comparators exhausted, or code is in a non-breakpointable region | Remove unused breakpoints; check the address region |
| Single-step enters an interrupt | Pending interrupt taken during step | Use "step with interrupts masked" |
| Session drops after a pause | Independent watchdog resets the chip | Enable the vendor's debug-freeze for the watchdog |
| Debug fails after the app starts | Firmware reconfigures debug pins or enters a low-power mode | Connect under reset; enable debug-in-sleep bits |
| Flash write fails | Read protection, write protection, no clock, core in lockup | Check protection state, clocks, and reset the core |
| ITM output is empty | `TRCENA` or TPIU not configured, wrong SWO frequency, SWO pin not routed | Verify prescaler and trace clock; check pin mux |

---

### Common Pitfalls

- Halting a control loop with energized actuators and assuming the outputs are safe.
- Leaving a watchdog un-frozen during debug, which resets the target in the middle of a session.
- Using blocking `printf` in a real-time loop and chasing timing bugs the logging introduced.
- Calling `ITM_SendChar` when no trace sink drains the FIFO, which stalls the caller.
- Leaving semihosting or unguarded `BKPT` instructions in production builds.
- Repurposing the SWD pins as GPIO, which locks the debugger out.
- Assuming reset values of CSW are correct instead of setting the Prot bits and transfer size.
- Forgetting that AP reads are posted and reading stale data.
- Not clearing sticky errors after a failed access, so every later transfer reports FAULT.
- Treating software breakpoints in flash as free; they cost an erase cycle.
- Relying on the cycle counter on cores that lack it (M0, M0+).
- Shipping with the debug port open, or locking it before the production-line test is finished.
- Using a non-isolated probe on a mains-connected or high-voltage drive.

**Conclusion**

JTAG and SWD are two transports to the same Arm debug architecture: a Debug Port, Access Ports that reach memory, and memory-mapped core debug registers for halting, stepping, breakpoints, and watchpoints. SWD needs fewer pins and adds per-transfer acknowledgement and parity, while JTAG adds boundary scan and daisy-chaining. Trace complements stop-and-inspect debugging: ITM and DWT over SWO give lightweight logging, profiling, and exception timing, and ETM or MTB reconstruct the instruction history that led to a fault. In robotics and automation, effective debugging combines both modes. Use halting only when the machine is in a safe condition, use non-halting observation for real-time behavior, configure debug-freeze for watchdogs and timers, design the board for reliable debug access, and lock the debug port before the product ships.

**Related Topics**

- Arm CoreSight architecture, ROM tables, and cross-trigger interfaces for multi-core debug
- Multi-drop SWD and multi-core debugging
- CMSIS-DAP protocol and building a probe
- SEGGER RTT and SystemView, and Percepio Tracealyzer, for RTOS trace
- ETM instruction trace, code coverage, and trace-based profiling workflows
- Cortex-M fault analysis, stack overflow detection, and crash dump design
- Bootloaders, flash algorithms, and in-system programming
- Readout protection, secure debug authentication, and device lifecycle management
- Boundary scan (IEEE 1149.1/1149.6), BSDL, and manufacturing test
- Hardware-in-the-loop test benches driven by OpenOCD or pyOCD
- Isolated debug interfaces for power electronics and motor drives