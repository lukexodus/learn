## Debugging with JTAG, SWD, Trace, and Logic Analyzers


### Purpose and Scope

Firmware in a Cyber-Physical System (CPS) interacts with physical processes: motors, valves, sensors, fieldbuses, and safety interlocks. Defects often depend on timing, interrupts, peripheral state, or electrical behavior, so `printf` over a UART is frequently too slow, too intrusive, or unavailable. Hardware-assisted debugging provides four complementary capabilities:

- **Run-control debugging** (JTAG/SWD): halt, step, inspect and modify registers and memory, and set hardware breakpoints and watchpoints.
- **Trace** (ITM/SWO, DWT, ETM, MTB): observe execution and events with little or no CPU intrusion while the system keeps running.
- **Logic analysis:** observe the electrical and protocol-level behavior at the pins and buses the firmware drives.
- **Boundary scan** (JTAG): test board-level interconnects and program devices in manufacturing lines.

**Key Points**

- A stopped CPU is often an unsafe and unrepresentative state for a CPS (actuators keep running, watchdogs fire, control loops miss deadlines). Non-intrusive techniques (trace, logic analyzers) are frequently required.
- JTAG and SWD are **transport protocols** for reaching a debug architecture. Breakpoints, trace, and memory access are provided by on-chip debug components (for ARM Cortex-M, the CoreSight components), not by the wire protocol itself.
- Logic analyzers observe what the silicon does externally. They complement debug ports rather than replace them.

### Technique Comparison

| Technique | What it observes | Intrusiveness | Typical pins | Best for |
| --- | --- | --- | --- | --- |
| JTAG run-control | CPU registers, memory, peripherals (core halted or memory accessed live) | High when halting; low for live memory reads | 4–5 (TCK, TMS, TDI, TDO, optional nTRST) | Multi-device chains, boundary scan, legacy and multi-core targets |
| SWD run-control | Same as JTAG run-control | Same | 2 (SWCLK, SWDIO) plus reset | Pin-constrained Cortex-M designs |
| SWO / ITM / DWT trace | Software-generated messages, events, PC samples, timestamps, counters | Low | 1 (SWO) | Logging and profiling on running systems |
| ETM / MTB instruction trace | Complete or partial instruction flow | Very low (hardware) | 1–4 trace data plus clock (ETM), or none (MTB in RAM) | Post-mortem analysis, coverage, rare timing bugs |
| Logic analyzer | Digital signals and decoded protocols on external pins | None (passive, minor capacitive loading) | Any GPIO or bus | Protocol timing, ISR latency, glitches, sensor and fieldbus issues |

### Debug Path Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="100%" role="img" aria-labelledby="dbgTitle">
<title id="dbgTitle">Hardware Debug Path Overview (svg_diagram)</title>
<rect x="0" y="0" width="900" height="430" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Hardware Debug Path Overview (svg_diagram)</text>
<rect x="20" y="80" width="150" height="120" rx="8" fill="#e8f0fe" stroke="#333333" />
<text x="95" y="130" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Host PC</text>
<text x="95" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">IDE / GDB / OpenOCD</text>
<rect x="230" y="80" width="150" height="120" rx="8" fill="#fff4e0" stroke="#333333" />
<text x="305" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Debug Probe</text>
<text x="305" y="147" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">J-Link / ST-Link</text>
<text x="305" y="163" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">CMSIS-DAP / FTDI</text>
<line x1="170" y1="140" x2="230" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="200" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">USB</text>
<rect x="450" y="50" width="430" height="300" rx="10" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="665" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Target MCU (Cortex-M with CoreSight)</text>
<rect x="470" y="90" width="110" height="60" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="525" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">SWJ-DP</text>
<text x="525" y="134" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">JTAG or SWD port</text>
<rect x="470" y="180" width="110" height="60" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="525" y="206" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">AHB-AP</text>
<text x="525" y="224" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">memory access port</text>
<rect x="470" y="275" width="110" height="50" rx="6" fill="#ffffff" stroke="#333333" />
<text x="525" y="297" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Flash / SRAM</text>
<text x="525" y="313" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Peripherals</text>
<line x1="525" y1="150" x2="525" y2="180" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="600" y="95" width="12" height="230" fill="#cccccc" stroke="#333333" />
<line x1="580" y1="210" x2="600" y2="210" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="580" y1="300" x2="600" y2="300" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="650" y="90" width="210" height="45" rx="6" fill="#ffffff" stroke="#333333" />
<text x="755" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Cortex-M core</text>
<text x="755" y="126" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">DHCSR / DCRSR halt and step</text>
<rect x="650" y="150" width="210" height="45" rx="6" fill="#ffffff" stroke="#333333" />
<text x="755" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">FPB + DWT</text>
<text x="755" y="186" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">breakpoints, watchpoints, counters</text>
<rect x="650" y="210" width="210" height="45" rx="6" fill="#ffffff" stroke="#333333" />
<text x="755" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">ITM + ETM / MTB</text>
<text x="755" y="246" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">software trace, instruction trace</text>
<rect x="650" y="270" width="210" height="45" rx="6" fill="#ffffff" stroke="#333333" />
<text x="755" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">TPIU</text>
<text x="755" y="306" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">trace port: SWO or TRACEDATA</text>
<line x1="612" y1="112" x2="650" y2="112" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="612" y1="172" x2="650" y2="172" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="755" y1="255" x2="755" y2="270" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="380" y1="110" x2="470" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="425" y="102" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">SWCLK / SWDIO</text>
<polyline points="650,345 305,345 305,200" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="480" y="338" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">SWO / TRACE (to probe)</text>
<rect x="20" y="340" width="150" height="70" rx="8" fill="#fde8e8" stroke="#333333" />
<text x="95" y="368" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Logic Analyzer</text>
<text x="95" y="388" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">GPIO, SPI, I2C, UART, CAN RX/TX</text>
<line x1="170" y1="390" x2="450" y2="390" stroke="#333333" stroke-width="2" stroke-dasharray="5,4" />
<text x="310" y="405" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">passive probes on pins and buses</text>
</svg>

### JTAG (IEEE 1149.1)

JTAG (Joint Test Action Group) is the IEEE 1149.1 standard for a serial test access port. It was designed for boundary-scan testing of printed circuit boards and was later adopted as a debug transport.

#### Signals

| Signal | Direction (from target) | Function |
| --- | --- | --- |
| TCK | Input | Test clock; TMS and TDI are sampled on the rising edge |
| TMS | Input | Test mode select; steers the TAP state machine |
| TDI | Input | Serial data into instruction or data registers |
| TDO | Output | Serial data out; changes on the falling edge of TCK |
| nTRST | Input (optional) | Asynchronous TAP reset |
| RTCK | Output (optional, legacy ARM cores) | Returned clock for adaptive clocking |

#### TAP State Machine

The Test Access Port (TAP) controller is a 16-state machine clocked by TCK. The value of TMS at each rising edge selects the next state. Holding TMS high for five TCK cycles reaches Test-Logic-Reset from any state.

```mermaid
stateDiagram-v2
    state "Test-Logic-Reset" as TLR
    state "Run-Test/Idle" as RTI
    state "Select-DR-Scan" as SDR
    state "Capture-DR" as CDR
    state "Shift-DR" as SHDR
    state "Exit1-DR" as E1DR
    state "Pause-DR" as PDR
    state "Exit2-DR" as E2DR
    state "Update-DR" as UDR
    state "Select-IR-Scan" as SIR
    state "Capture-IR" as CIR
    state "Shift-IR" as SHIR
    state "Exit1-IR" as E1IR
    state "Pause-IR" as PIR
    state "Exit2-IR" as E2IR
    state "Update-IR" as UIR
    [*] --> TLR
    TLR --> TLR: TMS=1
    TLR --> RTI: TMS=0
    RTI --> RTI: TMS=0
    RTI --> SDR: TMS=1
    SDR --> CDR: TMS=0
    SDR --> SIR: TMS=1
    CDR --> SHDR: TMS=0
    CDR --> E1DR: TMS=1
    SHDR --> SHDR: TMS=0
    SHDR --> E1DR: TMS=1
    E1DR --> PDR: TMS=0
    E1DR --> UDR: TMS=1
    PDR --> PDR: TMS=0
    PDR --> E2DR: TMS=1
    E2DR --> SHDR: TMS=0
    E2DR --> UDR: TMS=1
    UDR --> RTI: TMS=0
    UDR --> SDR: TMS=1
    SIR --> CIR: TMS=0
    SIR --> TLR: TMS=1
    CIR --> SHIR: TMS=0
    CIR --> E1IR: TMS=1
    SHIR --> SHIR: TMS=0
    SHIR --> E1IR: TMS=1
    E1IR --> PIR: TMS=0
    E1IR --> UIR: TMS=1
    PIR --> PIR: TMS=0
    PIR --> E2IR: TMS=1
    E2IR --> SHIR: TMS=0
    E2IR --> UIR: TMS=1
    UIR --> RTI: TMS=0
    UIR --> SDR: TMS=1
```

Useful TMS sequences, starting from Run-Test/Idle:

- To Shift-DR: `1, 0, 0`
- To Shift-IR: `1, 1, 0, 0`
- From Exit1-xR back to Run-Test/Idle (committing the shifted value): `1, 0`

#### Registers and Instructions

- **Instruction Register (IR):** selects which Data Register (DR) is connected between TDI and TDO. Length is device-specific (ARM JTAG-DP uses 4 bits).
- **BYPASS:** a 1-bit DR; the instruction is all ones.
- **IDCODE:** a 32-bit identification register with bit 0 fixed at 1, bits [11:1] the manufacturer (JEDEC) code, bits [27:12] the part number, and bits [31:28] the version. After reset, a TAP with an IDCODE register selects it by default; otherwise BYPASS is selected.
- **SAMPLE/PRELOAD, EXTEST:** boundary-scan instructions that capture or drive pin states through the boundary-scan cells, enabling board-level interconnect tests without running firmware.
- **HIGHZ, CLAMP, INTEST:** optional instructions; support is device-dependent.

For ARM JTAG-DP, the commonly used instructions are ABORT (`0b1000`), DPACC (`0b1010`), APACC (`0b1011`), IDCODE (`0b1110`) and BYPASS (`0b1111`). DPACC and APACC use a 35-bit DR: a 3-bit field (RnW and register address bits) plus 32 data bits on input, and a 3-bit ACK plus 32 data bits on output.

#### Daisy Chains

Multiple TAPs can be connected in series (TDO of one feeds TDI of the next). The host must know the IR length of each device, because the total IR scan length is

$$L_{IR} = \sum_{i=1}^{N} IR_i$$

In BYPASS each device contributes a single DR bit, which lets the host address one device in the chain while the others pass data through.

**Example**

A chain has device A (IR = 4 bits), device B (IR = 5 bits), and device C (IR = 8 bits). An IR scan is $4+5+8 = 17$ bits. To read only device B's IDCODE, load BYPASS into A and C and IDCODE into B. The following DR scan is then $1 + 32 + 1 = 34$ bits, where B's 32 bits sit between the 1-bit bypass registers of A and C.

**Key Points**

- A wrong IR-length configuration in the host software is a common cause of "no device found" or garbage IDCODEs in multi-device chains.
- JTAG's bit-serial shifting makes every register access at least one full DR scan, so JTAG is less efficient than SWD for memory-access bursts (behavior varies by probe and target).

### SWD (Serial Wire Debug)

SWD is an ARM two-pin debug transport (SWCLK and SWDIO, plus an optional SWO trace pin and reset) that reaches the same Debug Access Port (DAP) as JTAG. The SWJ-DP block on most Cortex-M devices supports both protocols on shared pins. SWDIO is bidirectional and carries a turnaround cycle whenever ownership of the line changes.

#### Packet Format

Each transaction has three phases:

1. **Request** (host drives, 8 bits, LSB first): Start (1), APnDP, RnW, A[2], A[3], Parity, Stop (0), Park (1).
2. **Acknowledge** (target drives, 3 bits, after one turnaround cycle): `OK = 0b001`, `WAIT = 0b010`, `FAULT = 0b100`.
3. **Data phase:** 32 data bits (LSB first) plus an even parity bit. For a read the target drives; for a write the host drives after another turnaround.

Parity is even: the parity bit is set so that the total number of ones is even. For the request byte, parity covers APnDP, RnW, A[2], and A[3].

**Example**

A read of the DP register at address `0x0` (DPIDR) has APnDP=0, RnW=1, A[3:2]=00. The number of ones among these four bits is 1, so parity = 1. The request byte sent LSB first is bits `1,0,1,0,0,1,0,1`, which equals `0xA5`.

```c
#include <stdint.h>

/* Build an SWD request byte. apndp: 0 = DP, 1 = AP. rnw: 1 = read.
   addr: register address bits A[3:2] as (addr >> 2) & 0x3. */
static uint8_t swd_request(uint8_t apndp, uint8_t rnw, uint8_t addr)
{
    uint8_t a2 = (addr >> 2) & 1U;
    uint8_t a3 = (addr >> 3) & 1U;
    uint8_t parity = (apndp ^ rnw ^ a2 ^ a3) & 1U;   /* even parity */

    return (uint8_t)(1U                 /* start  */
| (apndp \<\< 1)
| (rnw   << 2)
| (a2    << 3)
| (a3    << 4)
| (parity << 5)
| (0U    << 6)       /* stop   */
| (1U    << 7));     /* park   */
}
/* swd_request(0, 1, 0x0) == 0xA5  (DPIDR read) */
```

#### Line Reset and Protocol Switching

| Sequence | Bit pattern (sent LSB first on SWDIO) |
| --- | --- |
| Line reset | At least 50 SWCLK cycles with SWDIO high, followed by at least 2 idle (low) cycles |
| JTAG to SWD switch | Line reset, then the 16-bit value `0xE79E`, then a line reset, then idle cycles, then read DPIDR |
| SWD to JTAG switch | Line reset, then the 16-bit value `0xE73C`, then at least 5 cycles with TMS/SWDIO high |

Debug hosts normally issue these sequences automatically. Later ARM debug specifications add a "dormant" state, entered via a selection-alert sequence, and multi-drop SWD (selection of one of several targets on one wire with a TARGETSEL write). Support and exact sequences are implementation-dependent, so consult the target's documentation and the probe's feature list.

**Key Points**

- A host that cannot read DPIDR after the switch sequence has a physical or electrical problem (power, wiring, reset state, pin remapping) or a locked debug port.
- SWD maximum clock rates depend on the target, probe, and cable length. Tens of MHz are advertised by some probes, but reliable operation over long wiring is often much lower [Unverified: device and wiring dependent].
- SWO shares the pin with JTAG TDO on many devices, so SWD+SWO (three wires) is possible, while full 5-wire JTAG and SWO are mutually exclusive on that pin.

### ARM CoreSight Debug Access

CoreSight is ARM's debug and trace architecture. Its Debug Access Port (DAP) contains one **Debug Port (DP)**, which is the JTAG or SWD endpoint, and one or more **Access Ports (APs)**. A MEM-AP (for example AHB-AP) converts DAP register accesses into memory-mapped bus transactions. Because all debug registers of a Cortex-M core are memory-mapped in the Private Peripheral Bus region (`0xE0000000`–`0xE00FFFFF`), the host halts the core, sets breakpoints, and enables trace simply by reading and writing memory through the AP.

#### Key DP and AHB-AP Registers

| Register | Address / bank | Purpose |
| --- | --- | --- |
| DPIDR | DP `0x0` (read) | Identifies the debug port; first register read after a protocol switch |
| ABORT | DP `0x0` (write) | Abort transaction; clear sticky flags (STKCMPCLR, STKERRCLR, WDERRCLR, ORUNERRCLR) |
| CTRL/STAT | DP `0x4` | Power-up requests and acknowledgements (`CDBGPWRUPREQ` bit 28, `CSYSPWRUPREQ` bit 30), sticky error flags |
| SELECT | DP `0x8` | Selects AP (APSEL, bits [31:24]), AP bank (APBANKSEL, bits [7:4]) and DP bank |
| RDBUFF | DP `0xC` | Returns the result of the last posted AP read |
| CSW | AP `0x00` | Access size, auto-increment, and bus attributes |
| TAR | AP `0x04` | Target address for memory access |
| DRW | AP `0x0C` | Data read/write window at the address held in TAR |
| IDR | AP `0xFC` | Identifies the AP type |

AP reads are **posted**: the data returned by the AP read transaction belongs to the previous access, so the host reads RDBUFF (or issues a second read) to obtain the value.

```mermaid
sequenceDiagram
    participant H as Host (GDB / OpenOCD)
    participant P as Debug Probe
    participant D as SWJ-DP
    participant A as AHB-AP
    participant S as Core and system bus
    H-\>\>P: Connect request
    P->>D: Line reset + JTAG-to-SWD switch
    P->>D: Read DPIDR (request 0xA5)
    D-->>P: ACK OK + IDCODE data
    P->>D: Write ABORT (clear sticky flags)
    P->>D: Write CTRL/STAT (power-up request)
    D-->>P: CTRL/STAT shows power-up acknowledged
    P->>D: Write SELECT (AP 0, bank 0)
    P->>A: Write CSW (32-bit access)
    P->>A: Write TAR (DHCSR address)
    P->>A: Write DRW (halt command)
    A->>S: Bus write to DHCSR
    P->>A: Write TAR (target address), read DRW
    A->>S: Bus read
    P->>D: Read RDBUFF
    D-->>P: Posted read data
    P-->>H: Memory contents
```

#### Core Debug Registers (ARMv7-M, for example Cortex-M3/M4/M7)

| Register | Address | Notes |
| --- | --- | --- |
| DHCSR | `0xE000EDF0` | Halt/step/resume; writes need `0xA05F` in bits [31:16] (DBGKEY) |
| DCRSR / DCRDR | `0xE000EDF4` / `0xE000EDF8` | Select and transfer core registers while halted |
| DEMCR | `0xE000EDFC` | `TRCENA` (bit 24) enables DWT/ITM/ETM; vector catch bits such as `VC_CORERESET` |
| AIRCR | `0xE000ED0C` | `SYSRESETREQ`; key `0x05FA` in bits [31:16] |
| FP_CTRL, FP_COMPn | `0xE0002000`, `0xE0002008`… | Flash Patch and Breakpoint unit |
| DWT_CTRL, DWT_CYCCNT | `0xE0001000`, `0xE0001004` | Data Watchpoint and Trace; cycle counter |
| ITM_TER, ITM_TCR | `0xE0000E00`, `0xE0000E80` | Instrumentation Trace Macrocell enables |
| TPIU_ACPR, TPIU_SPPR | `0xE0040010`, `0xE00400F0` | Trace port prescaler and pin protocol |
| CFSR, HFSR, MMFAR, BFAR | `0xE000ED28`, `0xE000ED2C`, `0xE000ED34`, `0xE000ED38` | Fault status registers |

DHCSR command values commonly used:

- Enable debug and halt: `0xA05F0003`
- Resume: `0xA05F0001`
- Single-step: `0xA05F0005`

Register availability differs across architectures. Cortex-M0/M0+ (ARMv6-M) lacks the CFSR fault registers and the DWT cycle counter, and has fewer comparators. Always consult the Technical Reference Manual of the specific core and the device's reference manual.

### Run-Control Debugging

#### Breakpoints

- **Hardware breakpoints** use comparators in the Flash Patch and Breakpoint (FPB) unit and work on code in flash. Cortex-M3/M4 implementations commonly provide six instruction comparators, while Cortex-M0/M0+ typically provide two to four (counts are implementation-defined; OpenOCD and most debuggers report the number on connect).
- **Software breakpoints** replace an instruction with a `BKPT` opcode. They require writable code memory (RAM) or flash reprogramming, which the debugger may do transparently at the cost of latency and flash wear.

#### Watchpoints

The Data Watchpoint and Trace (DWT) unit compares data addresses or values and halts (or emits a trace event) on read, write, or access. A watchpoint on a safety-relevant variable finds the code that corrupts it without modifying the source.

#### Vector Catch and Semihosting

- **Vector catch** (DEMCR bits) halts on specific exceptions such as HardFault, bus fault, or reset, which preserves the failing context.
- **Semihosting** forwards I/O (file access, console) to the host through a `BKPT 0xAB` trap. It halts the core for each call and is generally unsuitable for real-time systems; firmware that still contains semihosting calls can fault when no debugger is attached.

#### Fault Analysis Example

When a Cortex-M3/M4/M7 core takes a HardFault, the hardware pushes the exception frame `{R0, R1, R2, R3, R12, LR, PC, xPSR}` onto the active stack. The handler below recovers the frame pointer and stops at a breakpoint only when a debugger is attached.

```c
#include "stm32f4xx.h"   /* example CMSIS device header for a Cortex-M4 part */

void hard_fault_c(uint32_t *frame)
{
    volatile uint32_t r0   = frame[0];
    volatile uint32_t r1   = frame[1];
    volatile uint32_t r2   = frame[2];
    volatile uint32_t r3   = frame[3];
    volatile uint32_t r12  = frame[4];
    volatile uint32_t lr   = frame[5];
    volatile uint32_t pc   = frame[6];   /* address of the faulting instruction */
    volatile uint32_t psr  = frame[7];
    volatile uint32_t cfsr = SCB->CFSR;  /* usage/bus/memory fault status */
    volatile uint32_t hfsr = SCB->HFSR;
    volatile uint32_t mmfar = SCB->MMFAR;
    volatile uint32_t bfar  = SCB->BFAR;
    (void)r0; (void)r1; (void)r2; (void)r3; (void)r12;
    (void)lr; (void)pc; (void)psr; (void)cfsr; (void)hfsr;
    (void)mmfar; (void)bfar;

    if (CoreDebug->DHCSR & CoreDebug_DHCSR_C_DEBUGEN_Msk) {
        __BKPT(0);          /* only safe when a debugger is attached */
    }
    for (;;) { }            /* or: drive outputs to a safe state, then reset */
}

__attribute__((naked)) void HardFault_Handler(void)
{
    __asm volatile (
        "tst lr, #4     \n"   /* which stack was in use? */
        "ite eq         \n"
        "mrseq r0, msp  \n"
        "mrsne r0, psp  \n"
        "b hard_fault_c \n"
    );
}
```

This assembly uses Thumb-2 conditional instructions, so it applies to Cortex-M3/M4/M7/M33 but not to Cortex-M0/M0+.

**Key Points**

- Read CFSR bits to classify a fault (for example a precise data bus error with a valid `BFAR` points directly to the offending address). Use the stacked `PC` with the map file or `addr2line` to find the source line.
- Imprecise bus faults may report a `PC` after the faulting store because of write buffering; treat the stacked `PC` as approximate in that case.

### Debug Connectors and Pinouts

The standard ARM Cortex debug connector is a 10-pin, 1.27 mm (0.05 in) header. Compact alternatives include Tag-Connect footprints. Larger 20-pin headers add nTRST, TDI, and RTCK for legacy cores, and 20-pin "debug plus ETM" connectors add a trace clock and up to four trace data lines.

| Pin | Signal (Cortex 10-pin) |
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

**Design Guidance**

- Always connect VTref so the probe level-shifts to the target I/O voltage. Connecting a 3.3 V probe to a 1.8 V target without VTref can damage the target.
- Route nRESET to the header. "Connect under reset" is the main recovery mechanism when firmware disables the debug pins or enters a low-power state.
- Keep SWCLK and SWDIO traces short, and add weak pull-ups on SWDIO and pull-downs on SWCLK if the target datasheet recommends them (device-specific).

### Debug Probes and Host Software

| Probe family | Notes |
| --- | --- |
| SEGGER J-Link / J-Trace | Wide target support, fast flash download, RTT, SWO; J-Trace adds parallel ETM capture |
| ST-Link (on-board or standalone) | Common on STM32 evaluation boards; SWD, JTAG, SWO |
| CMSIS-DAP / DAPLink | Open ARM specification (HID or bulk USB); used by many on-board probes and low-cost probes such as the Raspberry Pi Debug Probe |
| FTDI FT2232H/FT232H adapters | MPSSE engine used with OpenOCD for JTAG/SWD; requires configuration files |
| Black Magic Probe | Runs a GDB server in the probe firmware, so no separate host server is required |
| Lauterbach TRACE32, Keil ULINK, IAR I-jet | Commercial probes with high-end trace and multi-core support |

Host software commonly used:

- **OpenOCD:** open-source GDB server with broad target and adapter support.
- **pyOCD, probe-rs:** Python and Rust debug stacks, strong CMSIS-DAP support.
- **GDB:** run-control front-end (`arm-none-eabi-gdb`, `gdb-multiarch`).
- **IDEs:** vendor IDEs and Visual Studio Code extensions (for example Cortex-Debug) wrap these tools.

Non-ARM targets use the same ideas with different debug architectures. RISC-V uses a JTAG Debug Transport Module and a Debug Module accessed through a Debug Module Interface (abstract commands, program buffer, optional system bus access). Xtensa-based ESP32 devices are debugged through OpenOCD forks, and some variants integrate a USB-to-JTAG function on-chip.

### Practical Workflow with OpenOCD and GDB

**Example**

An `openocd.cfg` for an STM32F4 board with an on-board ST-Link (script names and commands vary between OpenOCD versions; newer releases use `adapter speed`, older releases use `adapter_khz`):

```tcl
source [find interface/stlink.cfg]
transport select swd
source [find target/stm32f4x.cfg]
adapter speed 4000
reset_config srst_only srst_nogate connect_assert_srst
```

Launching OpenOCD:

```bash
openocd -f openocd.cfg
```

**Output** (representative; exact text varies by version and probe)

```text
Open On-Chip Debugger 0.12.0
Info : STLINK V2J37S7 (API v2) VID:PID 0483:374B
Info : Target voltage: 3.250000
Info : [stm32f4x.cpu] Cortex-M4 r0p1 processor detected
Info : [stm32f4x.cpu] target has 6 breakpoints, 4 watchpoints
Info : Listening on port 3333 for gdb connections
```

A GDB session:

```bash
arm-none-eabi-gdb build/firmware.elf
```

```text
(gdb) target extended-remote :3333
(gdb) monitor reset halt
(gdb) load
(gdb) hbreak control_loop_step
(gdb) watch setpoint_raw
(gdb) continue
(gdb) info registers
(gdb) x/8xw $sp
(gdb) monitor reset run
```

- `hbreak` forces a hardware breakpoint, which is safer for code in flash.
- `watch`, `rwatch`, and `awatch` map to DWT comparators, which are a scarce resource.
- `monitor` passes commands to OpenOCD, for example `monitor mdw 0xE000EDF0` to read a register directly.

### Trace

Trace streams information out of the chip while the core keeps running.

#### Trace Sources

| Source | What it produces | Notes |
| --- | --- | --- |
| ITM (Instrumentation Trace Macrocell) | Software-written stimulus port messages, hardware timestamps | `printf`-style logging with low overhead |
| DWT (Data Watchpoint and Trace) | Periodic PC samples, data-value and address trace, exception entry/exit events, cycle counter events | Profiling and interrupt analysis |
| ETM (Embedded Trace Macrocell) | Compressed instruction flow | Optional on many Cortex-M parts; needs a high-bandwidth trace port or on-chip buffer |
| MTB (Micro Trace Buffer) | Branch source and destination addresses in a RAM ring buffer | Found on Cortex-M0+; no trace pins; limited history |
| TPIU (Trace Port Interface Unit) | Serializes trace for SWO or the parallel trace port | Output stage |

Output options: **SWO** (one pin, asynchronous UART/NRZ or Manchester encoding), **parallel trace** (TRACECLK plus 1, 2, or 4 TRACEDATA pins), or on-chip buffers (ETB, MTB) and memory-routed trace (ETR) on devices that implement them.

#### SWO Bandwidth

The SWO baud rate is derived from the trace clock input:

$$f_{SWO} = \frac{f_{TRACECLKIN}}{ACPR + 1}$$

**Example**

For a 168 MHz trace clock and a target SWO rate of 2 MHz:

$$ACPR = \frac{168\,\text{MHz}}{2\,\text{MHz}} - 1 = 83$$

In UART (NRZ) mode each byte takes 10 bit times (start, 8 data, stop), so the raw byte rate is

$$B_{raw} = \frac{f_{SWO}}{10} = \frac{2\,\text{Mbaud}}{10} = 200\ \text{kB/s}$$

An ITM packet carries a one-byte header plus 1, 2, or 4 payload bytes, so the efficiency $\eta$ depends on write width:

$$B_{payload} = B_{raw} \times \eta,\quad \eta_{1\,byte} = \tfrac{1}{2},\quad \eta_{4\,byte} = \tfrac{4}{5}$$

At 2 Mbaud this gives about 100 kB/s for single-byte writes and about 160 kB/s for four-byte writes, before timestamp and DWT packet overhead. Practical throughput also depends on the probe's SWO capture limit [Unverified: probe-specific].

If the trace data rate exceeds the SWO bandwidth, the stimulus FIFO overflows. `ITM_SendChar` in CMSIS waits while the port is busy, which stalls the calling code, so a verbose log call in a time-critical control loop can change its timing.

#### Firmware-Side Setup

Debuggers usually configure trace automatically. A standalone configuration for a Cortex-M4 might look like this (register field availability and required unlock steps are implementation-defined; many parts also need a vendor-specific pin-mux or trace-enable bit):

```c
#include "stm32f4xx.h"   /* example CMSIS header */

static void swo_init(uint32_t traceclk_hz, uint32_t swo_hz)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;   /* enable DWT/ITM/TPIU   */
    TPI->SPPR  = 2U;                                  /* NRZ / UART encoding   */
    TPI->ACPR  = (traceclk_hz / swo_hz) - 1U;         /* asynchronous prescaler */
    TPI->FFCR  = 0x100U;                              /* formatter bypassed    */
    ITM->LAR   = 0xC5ACCE55U;                         /* unlock (if required)  */
    ITM->TCR   = ITM_TCR_ITMENA_Msk | ITM_TCR_SWOENA_Msk
| (1U << ITM_TCR_TraceBusID_Pos);
    ITM->TER   = 1U;                                  /* stimulus port 0       */
}

/* Retarget printf to ITM port 0 (newlib) */
int _write(int fd, char *ptr, int len)
{
    (void)fd;
    for (int i = 0; i < len; i++) {
        ITM_SendChar((uint32_t)ptr[i]);
    }
    return len;
}
```

An OpenOCD configuration to capture SWO (syntax differs between releases, so check the version's documentation):

```tcl
tpiu config internal itm.fifo uart off 168000000 2000000
itm ports on
```

The captured stream is ITM packets, not plain text, and must be decoded by a tool such as an ITM viewer or `itmdump`-style utility.

#### DWT Cycle Counter for Timing

On cores that implement it (Cortex-M3/M4/M7/M33; not Cortex-M0/M0+), `DWT->CYCCNT` provides a free-running cycle counter for measuring code execution time without an oscilloscope:

```c
CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
DWT->CYCCNT = 0;
DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;

uint32_t t0 = DWT->CYCCNT;
control_loop_step();
uint32_t cycles = DWT->CYCCNT - t0;     /* 32-bit wraparound-safe subtraction */
```

Execution time is $t = \text{cycles} / f_{CPU}$. At 168 MHz, 8400 cycles equal 50 µs. The 32-bit counter wraps after $2^{32}/f_{CPU}$ seconds (about 25.6 s at 168 MHz).

#### Instruction Trace

ETM trace is compressed and must be decoded against a binary image of the firmware, because packets encode branches and atoms (executed or not executed) rather than every address. Applications:

- **Post-mortem analysis:** a trace buffer captured before a fault shows the path leading to it, which a halted debugger cannot recover.
- **Code coverage and profiling:** measure which code ran on the real system, including in interrupt context.
- **Rare timing bugs:** examine deadline misses without stopping the target.

Parallel trace requires a trace-capable probe (for example J-Trace or Lauterbach) and a board with the trace signals routed at controlled impedance. Sustained instruction trace can overflow the port, and overflow packets mark lost data.

#### RTOS-Aware Tracing and RTT

- **RTOS trace tools** (for example SEGGER SystemView and Percepio Tracealyzer) record task switches, semaphore and queue operations, and ISR timing, using trace hooks in the RTOS kernel. Data can travel over SWO, RTT, or another stream.
- **SEGGER RTT (Real-Time Transfer)** keeps ring buffers in target RAM. The probe reads and writes them over the debug port while the core runs, so it needs no SWO pin, and throughput is typically higher than SWO at equal clock rates [Unverified: depends on probe and target]. OpenOCD supports RTT through its `rtt` commands, whose syntax depends on version.

**Key Points**

- Trace is not free: ITM writes cost CPU cycles, and enabled trace can change power consumption and timing slightly.
- If the core is in a low-power mode, trace clocks may be gated. Vendor debug-in-sleep settings are needed to keep the debug and trace logic clocked.

### Logic Analyzers

A logic analyzer samples digital signals against a clock and stores the samples for display, triggering, and protocol decoding. In embedded CPS work it answers the questions a debug port cannot: what did the firmware actually do on the wire, and when?

#### Sampling Fundamentals

For a digital signal, the sample rate $f_s$ must be well above the Nyquist minimum so edge timing is resolved. A practical rule is

$$f_s \ge k \cdot f_{max}, \quad k \approx 4 \text{ to } 10$$

Timing resolution is $\Delta t = 1/f_s$, and capture duration is

$$T_{capture} = \frac{N_{depth}}{f_s}$$

**Example**

A 24 MS/s USB logic analyzer observing SPI with $k = 4$ can reliably handle SPI clocks up to

$$f_{max} = \frac{24\,\text{MS/s}}{4} = 6\ \text{MHz}$$

and its timing resolution is about 41.7 ns. A 100 MS/s analyzer with 10 M samples of memory captures $10\times10^{6} / 100\times10^{6} = 0.1$ s of activity at full rate.

Other specifications that matter:

- **Channel count** (8, 16, 32 or more) and **memory depth or streaming capability** (USB-streamed devices are limited by USB bandwidth rather than on-board memory).
- **Input threshold:** adjustable or fixed logic levels. The threshold must suit the target's I/O voltage (for example 1.8 V, 3.3 V, or 5 V logic).
- **Input capacitance and bandwidth:** long flying leads and high capacitance distort edges and can disturb high-speed signals.

#### Triggers and Protocol Decoders

- **Triggers:** edge, pattern, pulse-width, and serial-protocol triggers (for example, trigger on a specific I2C address or SPI byte).
- **Protocol decoders:** I2C, SPI, UART, CAN (decoded from transceiver RX/TX pins), I2S, 1-Wire, and even SWD and JTAG. Decoding SWD on the probe lines can reveal whether the debug host is attempting a connection and what the target answers.
- **Tools:** Saleae Logic, sigrok with PulseView, DSLogic, and mixed-signal oscilloscopes. Many inexpensive analyzers work with sigrok.

#### Instrumenting Firmware with GPIO Markers

A spare GPIO toggled at key points turns the logic analyzer into a timing instrument with negligible overhead:

```c
void EXTI0_IRQHandler(void)
{
    GPIOD->BSRR = GPIO_BSRR_BS_12;     /* marker high: ISR entry  */
    handle_sensor_event();
    GPIOD->BSRR = GPIO_BSRR_BR_12;     /* marker low: ISR exit    */
    EXTI->PR = EXTI_PR_PR0;
}
```

With the input signal on one channel and the marker on another, the analyzer shows interrupt latency (input edge to marker rise), ISR duration (marker pulse width), and jitter across many captures. Two markers (for example, one for task start and one for the control-loop output update) show end-to-end control latency. This technique also validates that real-time deadlines are met under load.

#### CPS-Specific Uses

- **Sensor buses (SPI, I2C):** confirm clock polarity and phase, chip-select timing, I2C ACK/NACK behavior, and clock stretching.
- **Fieldbuses:** RS-485 (Modbus RTU) and CAN use differential signaling, so probe the transceiver's logic-side RX/TX pins or use a differential probe, never the differential pair directly with a single-ended logic input.
- **Motor control:** inspect PWM frequency, duty cycle, dead time between complementary outputs, and ADC trigger alignment.
- **Startup and power sequencing:** capture reset, clock-ready, and enable lines to diagnose boot failures.

#### Probing Practice

- Connect a short ground lead close to the signal. Long ground loops add ringing that looks like glitches.
- Use glitch capture or high-rate triggers when hunting narrow pulses, because a sample rate that is too low can miss them entirely.
- Logic analyzers show only logic levels. Use an oscilloscope for signal integrity questions such as overshoot, slow edges, or marginal voltage levels.

### Combining Techniques

```mermaid
flowchart TD
    A["Symptom observed"] --> B{"Does the debug probe connect?"}
    B -- "No" --> C["Check VTref, wiring, nRESET, SWD pins, clock speed"]
    C --> C2["Try connect under reset, check readout protection"]
    B -- "Yes" --> D{"Is the bug timing-sensitive or intermittent?"}
    D -- "No: logic or state error" --> E["Run-control: breakpoints, watchpoints, GDB, fault registers"]
    D -- "Yes" --> F{"Need instruction-level history?"}
    F -- "Yes" --> G["ETM or MTB trace, post-mortem decode"]
    F -- "No" --> H["ITM/SWO, RTT, DWT counters, RTOS trace"]
    D -- "Problem is on external signals" --> I["Logic analyzer with protocol decoding, plus oscilloscope for signal integrity"]
    E --> J["Fix and verify on real hardware"]
    G --> J
    H --> J
    I --> J
```

Correlating data sources is often the decisive step. For example, toggle a GPIO at the same moment firmware writes an ITM timestamped event, so the logic analyzer trace and the ITM timeline can be aligned. Many trace probes and some logic analyzers also provide trigger input/output lines for cross-triggering.

### Safety Considerations When Debugging CPS

- **Halting does not stop the physical world.** When the core halts, PWM outputs may hold their last state (motor keeps driving), valves stay open, and communication stops. Configure a safe output state for debugging, or use vendor debug-freeze settings (for example, STM32 DBGMCU freeze bits for timers and watchdogs) so peripherals stop in a defined manner. Freeze-register names and effects are device-specific.
- **Watchdogs** reset the target during a breakpoint unless frozen in debug mode. Do not disable a production watchdog permanently to ease debugging.
- **Electrical isolation:** industrial equipment may have ground potential differences or mains-referenced circuits. Use isolated debug probes or isolation adapters when the target is not at the same ground potential as the host PC.
- **Live actuators and hazardous machinery:** debug with mechanical loads disconnected or with interlocks in place, whenever practical.

### Security and Production Considerations

- **Debug ports are an attack surface.** Unrestricted access allows reading firmware, extracting keys, and modifying behavior. Industrial security practice (for example IEC 62443 guidance) calls for disabling or protecting debug interfaces in fielded devices.
- **Protection mechanisms** are vendor-specific: readout protection levels (for example STM32 RDP), APPROTECT on Nordic nRF parts, fuse-based JTAG disable, or authenticated debug using a challenge-response scheme. Some protection states can be irreversible, for example permanently disabling the port or requiring a mass erase.
- **Manufacturing:** SWD and JTAG are used for end-of-line programming and boundary-scan interconnect testing (using BSDL files describing the boundary-scan cells). Fixture pogo-pin access to the debug pads is a common design requirement.
- **Remote debugging in Industry 4.0 deployments:** probe servers (for example J-Link Remote Server or OpenOCD's TCP ports 3333, 4444, and 6666) expose powerful control and should be reached only through authenticated, encrypted tunnels or VPNs, never exposed directly to an untrusted network.

### Troubleshooting Connection Failures

| Symptom | Likely causes | Actions |
| --- | --- | --- |
| Probe reports no target voltage | VTref not connected, target unpowered | Verify power and VTref wiring |
| DPIDR read fails or returns all zeros/ones | Wrong pins, no ground, swapped SWDIO/SWCLK, target held in reset or powered down | Check continuity and ground, lower SWCLK speed, verify pin mapping |
| Connects only right after power-up | Firmware remaps or disables debug pins, enters a low-power state, or runs a fault loop | Use connect under reset, enable debug in sleep modes, avoid reconfiguring SWD pins as GPIO in early code |
| Intermittent `WAIT` or `FAULT` ACKs, sticky errors | Overrun, protocol timing error, AP access to unpowered memory | Clear sticky flags via ABORT, retry at lower speed, verify power-up request bits |
| JTAG chain finds wrong IDs | Incorrect IR length configuration, broken daisy chain | Verify the chain order, IR lengths, and TDO/TDI routing; try reading IDCODEs first |
| Cannot halt or debug a locked device | Readout protection or debug lockout enabled | Follow the vendor's recovery procedure (often a mass erase); this typically destroys the firmware |
| SWO output missing or corrupted | Wrong trace clock value, baud mismatch, pin not muxed, probe limits | Verify `TRACECLKIN` frequency and ACPR, enable the trace pin in vendor registers, reduce the SWO baud rate |
| Breakpoints not hit in flash code | Out of hardware comparators, code remapped | Free breakpoint slots, use `hbreak`, check remap settings |

### Summary Checklist

- Start with a stable physical connection: VTref, GND, SWCLK/SWDIO (or full JTAG), nRESET, and short wiring.
- Use run-control for deterministic logic errors and fault diagnosis, and protect the physical process while the core is halted.
- Use ITM/SWO, RTT, and DWT counters for low-intrusion observation, and budget trace bandwidth with the ACPR formula.
- Use ETM or MTB trace for history leading to rare faults.
- Use a logic analyzer with GPIO markers to verify real-time behavior and external protocols.
- Lock down or authenticate debug access before shipping.

**Conclusion**

JTAG and SWD provide the control channel into a microcontroller's debug architecture, trace provides visibility into running firmware, and logic analyzers provide independent observation of the physical signals the firmware drives. In CPS and Industry 4.0 systems, effective debugging means choosing the least intrusive technique that answers the question, protecting the physical process while debugging, and securing the debug interface in production. Specific registers, limits, and commands vary with core, device, probe, and tool version, so verify them against the relevant reference manuals.

**Related Topics**

- ARM CoreSight architecture (ADIv5/ADIv6, ROM tables, trace funnels and replicators)
- RISC-V Debug Specification and Debug Transport Module
- IEEE 1149.1 boundary scan, BSDL files, and manufacturing test
- RTOS-aware debugging, task-level profiling, and trace visualization
- Real-time performance measurement: interrupt latency and worst-case execution time
- Fault handling and post-mortem diagnostics (core dumps, crash logs)
- Secure debug, readout protection, and IEC 62443 device hardening
- Oscilloscopes and mixed-signal debugging for signal integrity
- Fieldbus analysis (CAN, Modbus RTU, PROFINET, EtherCAT) with protocol analyzers
- Hardware-in-the-loop (HIL) testing and continuous integration with debug probes