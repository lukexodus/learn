## Embedded Debugging (JTAG, SWD, Trace)


### Purpose and Scope

**Embedded debugging** is the set of hardware interfaces, on-chip debug logic, host tools, and methods used to observe and control a processor that has no screen, keyboard, or operating system console. Unlike desktop debugging, the debugger must reach into the silicon itself: halting the core, reading and writing memory and registers, setting breakpoints in flash, and (with trace) recording what the CPU did without stopping it.

In robotics and automation, debugging is harder than in typical software because:

- Firmware interacts with the physical world. **Halting the CPU at a breakpoint does not halt the motor, the plant, or the bus.** A stopped current-loop ISR can leave PWM outputs at a fixed duty cycle, which may drive a winding into over-current.
- Faults are often **timing-dependent** (race between an ISR and the control loop, jitter in a 20 kHz loop, a missed CAN deadline) and vanish when observed intrusively.
- Systems are **multi-processor and multi-domain**: motor MCUs, safety MCUs, application cores, FPGAs, each with its own debug port.
- Deployed robots are enclosed and expensive to access; production units often have debug ports locked.

**Key Points**

- Debug access is layered: a **physical link** (JTAG, SWD, cJTAG), a **debug transport/protocol** (ARM Debug Interface, IEEE 1149.1 TAP), **on-chip debug and trace hardware** (breakpoint units, ETM, ITM), a **debug probe**, a **debug server** (OpenOCD, J-Link GDB server, pyOCD), and a **front end** (GDB, IDE).
- **Run-control debugging** (halt, step, inspect) is intrusive; **trace** (ITM/SWO, ETM/ETB/MTB, printf-style logging) is far less intrusive and is the correct tool for real-time problems.
- Behavior, register names, and available features vary by silicon vendor, core revision, and tool version. Confirm details in the device reference manual, the Arm Technical Reference Manual for your core, and your probe's documentation.

---

### Debug Architecture Overview

```mermaid
flowchart LR
    IDE["IDE / GDB / VS Code"] --> SRV["Debug server (OpenOCD, pyOCD, J-Link GDB Server)"]
    SRV --> PROBE["Debug probe (CMSIS-DAP, ST-LINK, J-Link, Black Magic)"]
    PROBE -->|"JTAG / SWD / cJTAG"| DP["Debug Port (DP): SWJ-DP or SW-DP"]
    DP --> AP["Access Ports (AP): AHB-AP, APB-AP, MEM-AP"]
    AP --> CORE["Core debug: DHCSR, DCRSR, DEMCR"]
    AP --> BUS["System bus: memory and peripherals"]
    AP --> CS["CoreSight components: FPB, DWT, ITM, ETM, TPIU"]
    CS -->|"SWO or parallel trace"| PROBE
```

The Arm **ADI (Arm Debug Interface)** splits the world into a **Debug Port (DP)**, which is the physical and protocol endpoint, and one or more **Access Ports (AP)**, which translate debugger requests into bus transactions (memory reads, register reads). Multiple APs can exist on one chip (for example one for the Cortex-M core's memory system and another for a secondary core or a vendor-specific debug bridge).

**CoreSight** is Arm's debug and trace infrastructure. On Cortex-M devices it commonly includes:

| Component | Function |
| --- | --- |
| **FPB** (Flash Patch and Breakpoint) | Hardware breakpoints (instruction address comparators) and literal remapping |
| **DWT** (Data Watchpoint and Trace) | Data watchpoints, PC sampling, cycle counter (`CYCCNT`), exception tracing, profiling counters |
| **ITM** (Instrumentation Trace Macrocell) | Software-driven `printf`-style trace via stimulus ports; timestamps; hardware event packets |
| **ETM** (Embedded Trace Macrocell) | Full instruction trace (available on Cortex-M3/M4/M7/M33 implementations that include it) |
| **MTB** (Micro Trace Buffer) | Small on-chip SRAM-based instruction branch trace on Cortex-M0+/M23 class parts |
| **ETB / ETR** | On-chip trace buffer / route trace into system RAM |
| **TPIU** (Trace Port Interface Unit) | Serializes trace onto SWO or a parallel trace port |

[Unverified] Exactly which CoreSight blocks are present depends on the specific device; the reference manual and the core's configuration options are authoritative.

---

### JTAG

**JTAG** (Joint Test Action Group) is the common name for **IEEE 1149.1**, originally a boundary-scan standard for testing solder joints on PCBs, later adopted as the standard debug interface for processors and FPGAs.

#### Signals

| Signal | Direction (from probe) | Role |
| --- | --- | --- |
| TCK | Output | Test clock |
| TMS | Output | Test mode select: drives the TAP state machine |
| TDI | Output | Test data in (serial data into the chain) |
| TDO | Input | Test data out (serial data from the chain) |
| TRST (optional) | Output | Asynchronous TAP reset |
| nSRST / RESET (commonly present on the connector) | Bidirectional | System reset |

#### TAP controller

Every JTAG device contains a **Test Access Port (TAP) controller**, a 16-state finite state machine clocked by TCK and steered by TMS. The debugger shifts data into either the **Instruction Register (IR)** or a selected **Data Register (DR)**. Holding TMS high for five TCK cycles is guaranteed to reach Test-Logic-Reset from any state.

```mermaid
stateDiagram-v2
    [*] --> TestLogicReset
    TestLogicReset --> RunTestIdle : TMS=0
    RunTestIdle --> SelectDR : TMS=1
    SelectDR --> CaptureDR : TMS=0
    CaptureDR --> ShiftDR : TMS=0
    ShiftDR --> ShiftDR : TMS=0
    ShiftDR --> Exit1DR : TMS=1
    Exit1DR --> UpdateDR : TMS=1
    UpdateDR --> RunTestIdle : TMS=0
    SelectDR --> SelectIR : TMS=1
    SelectIR --> CaptureIR : TMS=0
    CaptureIR --> ShiftIR : TMS=0
    ShiftIR --> ShiftIR : TMS=0
    ShiftIR --> Exit1IR : TMS=1
    Exit1IR --> UpdateIR : TMS=1
    UpdateIR --> RunTestIdle : TMS=0
    SelectIR --> TestLogicReset : TMS=1
```

The diagram omits the Pause and Exit2 states for readability; the full IEEE 1149.1 TAP has 16 states.

#### Daisy chains

Multiple TAPs are wired **TDO → TDI** in series, forming a chain with shared TCK and TMS. This is common on boards with an MCU plus FPGA/CPLD, or a dual-core SoC. The debugger must know each device's **IR length** and position so it can pad other devices with `BYPASS` (a 1-bit DR).

- Read the chain with the **IDCODE** instruction (32-bit device identification: version, part number, manufacturer ID).
- Configure the probe/debug server with each TAP's IR length; a wrong IR length is the most common cause of "cannot find target" on a multi-device chain.

#### Arm-specific JTAG

On Arm cores, the TAP exposes the **DP** through the `DPACC` and `APACC` instructions, so the JTAG link carries ADI register reads and writes, which the DP converts into AP and memory transactions.

#### Characteristics

- **Pins:** 4 mandatory (TCK, TMS, TDI, TDO) plus optional TRST and reset.
- **Strengths:** mature, supports multi-device chains, works for FPGAs, CPLDs, boundary-scan test, and non-Arm architectures (RISC-V, MIPS, Xtensa).
- **Weaknesses:** more pins than SWD, and signal integrity degrades with long chains and high TCK.

---

### SWD (Serial Wire Debug)

**SWD** is Arm's two-pin alternative to JTAG for accessing the same ADI Debug Port. It is widely used on Cortex-M devices, where pin count is at a premium.

#### Signals

| Signal | Role |
| --- | --- |
| SWCLK | Clock, driven by the probe (shares a pin with TCK) |
| SWDIO | Bidirectional data (shares a pin with TMS) |
| SWO (optional) | Single-wire trace output (shares a pin with TDO) |
| nRESET (optional but recommended) | System reset |

#### Protocol structure

SWD is a packet protocol over a bidirectional line, with a turnaround period whenever the data direction changes:

1. **Request** (8 bits from host): Start, APnDP (selects DP or AP), RnW (read or write), A[3:2] (register address), Parity, Stop, Park.
2. **Turnaround** (1 cycle).
3. **ACK** (3 bits from target): `OK`, `WAIT`, or `FAULT`.
4. **Data phase** (32 bits plus 1 parity bit), direction depending on read or write, with a turnaround where needed.

The host must **retry on WAIT** and can **clear sticky error flags** on FAULT. Parity protects both the request and the data.

**Line reset and mode switching:** a sequence of at least 50 SWCLK cycles with SWDIO high resets the SWD line state. Devices with a combined **SWJ-DP** (serial wire JTAG debug port) start in either JTAG or SWD mode and are switched by sending a **16-bit JTAG-to-SWD selection sequence** (`0xE79E`, sent LSB first) between line resets; the reverse sequence switches back. Dormant-state selection is used on some multi-drop systems. [Unverified] Some devices and DP versions handle power-on mode selection differently, so consult the ADI specification for your DP version.

**SWD multi-drop (SWD v2 / ADIv5.2 "SWD multi-drop")** lets multiple DPs share a single SWD link by using a `TARGETSEL` register write to choose the target. This is used in multi-core and some multi-die devices.

#### SWD vs. JTAG

| Aspect | JTAG | SWD |
| --- | --- | --- |
| Pins | 4–5 | 2 (plus optional SWO and reset) |
| Standard | IEEE 1149.1 | Arm ADI protocol (Arm-specific) |
| Multi-device | Native daisy chain | Multi-drop (v2) or separate ports |
| Use on non-Arm | Yes | No |
| Boundary scan | Yes | Not via SWD |
| Speed | Comparable; probe-dependent | Comparable or better per pin; probe- and target-dependent |
| Error handling | Limited | ACK plus parity plus sticky error flags |
| Trace on same connector | Via TDO/SWO and trace pins | SWO on the TDO pin |

Both provide equivalent debug capability on a Cortex-M device because both reach the same DP and APs.

#### cJTAG (IEEE 1149.7)

A compact two-wire JTAG variant using TMSC (bidirectional) and TCKC. Some Arm targets and probes support it. [Unverified] Support is uneven across silicon and tools.

---

### Debug Connectors and Hardware Design

| Connector | Pins | Notes |
| --- | --- | --- |
| Arm Cortex Debug 10-pin (1.27 mm) | 10 | Compact; carries SWD/JTAG, SWO, reset, VTref |
| Arm 20-pin (2.54 mm, legacy) | 20 | Older standard JTAG connector; also supports SWD |
| Tag-Connect TC2030 / TC2050 | 6 / 10 | Pogo-pin footprint with no connector; saves board space and cost |
| Vendor 5-pin or 6-pin headers | 5–6 | Many dev boards expose SWDIO, SWCLK, GND, reset, VCC |
| Trace connectors (Mictor 38, high-density 20-pin Cortex Debug+ETM) | 19–38 | Parallel trace data and clock |

**Design guidance**

- **VTref (target voltage reference):** the probe must sense the target's I/O voltage so it can level-shift its signals. Never rely on the probe to power the target unless the design intends that.
- **Series resistors** (about 22–100 Ω) on debug lines near the probe end can damp reflections on longer runs. [Inference] Values depend on trace length and probe drive strength.
- **Pull-ups/pull-downs:** JTAG TMS, TDI, and TRST typically expect pull-ups (TRST sometimes pull-down) per the vendor guidance; SWDIO needs a pull-up in many designs; SWCLK often uses a pull-down. Follow the device datasheet and the Arm connector guidance.
- **Reset line:** wire `nRESET` from the connector to the MCU so the probe can perform a hardware reset and connect under reset.
- **Keep debug traces short**, ground-referenced, and away from noisy switching nodes (motor drivers, buck converters), especially on robots where the debug cable may pick up noise.
- **Do not repurpose debug pins** without an escape path. A firmware that reconfigures SWDIO/SWCLK as GPIO or enters a low-power state that disables the debug logic can lock you out ("bricking" the debug connection). The remedy is **connect under reset** or a vendor-specific mass-erase recovery.
- **Isolation:** for mains-connected drives, **galvanically isolated debug probes** protect the PC from ground potential differences and high-voltage faults. Nonisolated probes on a live inverter can be destroyed or dangerous.

---

### Debug Probes and Host Software

| Probe / protocol | Notes |
| --- | --- |
| **ST-LINK** (embedded on many STM32 boards, or standalone) | ST's probe; works with ST tools and OpenOCD |
| **SEGGER J-Link** | Commercial probe; fast, broad device support, RTT, high-speed trace variants |
| **CMSIS-DAP** (DAPLink, others) | Open Arm-defined probe protocol over USB HID/bulk; widely used on dev boards |
| **Black Magic Probe** | Probe with GDB server built into the firmware; a GDB remote connection needs no separate server |
| **FTDI-based probes** (FT2232H, FT232H) | Low-cost MPSSE-based JTAG/SWD, used with OpenOCD |
| **Vendor debug adapters** (TI XDS, Lauterbach TRACE32, Arm DSTREAM, Renesas E2/E2 Lite, Microchip ICD/PICkit/Atmel-ICE) | Vendor or high-end professional tooling; Lauterbach and DSTREAM support high-bandwidth trace |

**Software stack**

- **OpenOCD:** open-source debug server that supports many probes and targets via configuration scripts; exposes a GDB server port and a telnet command port.
- **pyOCD:** Python-based debug server and library focused on CMSIS-DAP and Cortex-M, with flash programming packs (CMSIS-Packs).
- **probe-rs:** Rust-based toolkit for flashing and debugging ARM and RISC-V targets, often used with RTT and `defmt`.
- **J-Link GDB Server, ST-LINK GDB server, and IDE-integrated debuggers** (STM32CubeIDE, Keil MDK, IAR EWARM, Segger Embedded Studio, Code Composer Studio, VS Code with the Cortex-Debug or similar extensions).
- **GDB (`arm-none-eabi-gdb`, `gdb-multiarch`)** speaks the GDB Remote Serial Protocol (RSP) to the debug server.

#### Example: OpenOCD with an STM32 target

```bash
# Start the debug server (config names depend on your OpenOCD version and installed scripts)
openocd -f interface/stlink.cfg -f target/stm32f4x.cfg
```

```bash
# In another terminal: attach with GDB
arm-none-eabi-gdb build/firmware.elf
(gdb) target extended-remote :3333
(gdb) monitor reset halt
(gdb) load
(gdb) break main
(gdb) continue
```

```text
# Example .gdbinit fragment
target extended-remote :3333
monitor reset halt
load
monitor reset init
```

**Notes**

- `monitor` commands pass through GDB to OpenOCD's command interpreter; available commands differ by server (`monitor reset halt` in OpenOCD versus `monitor reset` in some J-Link setups).
- The default OpenOCD GDB port is 3333, its telnet port is 4444, and its Tcl port is 6666. These are defaults, and configuration can change them.
- Use the `.elf` with symbols for debugging; flash the same build, or ensure that build IDs match, since a mismatched ELF causes wrong line mappings and misleading stack traces.

---

### Run-Control Debugging

#### Halt, step, resume

On Cortex-M, the debugger controls the core via memory-mapped registers in the System Control Space (all accessible through the AHB-AP):

| Register | Address (Armv7-M/Armv8-M) | Use |
| --- | --- | --- |
| `DHCSR` | `0xE000EDF0` | Debug Halting Control and Status: halt, resume, step, `C_DEBUGEN` |
| `DCRSR` / `DCRDR` | `0xE000EDF4` / `0xE000EDF8` | Core register selector / data: read and write R0–R15, xPSR, MSP, PSP |
| `DEMCR` | `0xE000EDFC` | Debug Exception and Monitor Control: vector catch (`VC_*`), `TRCENA` (enables DWT/ITM), monitor-mode bits |
| `DFSR` | `0xE000ED30` | Debug Fault Status: reason for halt (breakpoint, watchpoint, halt request, vector catch) |

Halt-mode debugging (the usual mode) stops the processor and gives the debugger unrestricted access. **Debug monitor mode** (`MON_EN` in `DEMCR`) instead raises the DebugMonitor exception, which lets the CPU keep servicing higher-priority interrupts while a monitor handler runs. This matters for robots because you can keep safety-critical ISRs (such as PWM fault or current-limit handlers) running while the application-level code is stopped. [Unverified] Monitor mode is architecture- and tool-support-dependent, and few standard IDEs expose it.

#### Breakpoints

- **Hardware breakpoints** use FPB comparators (often 4–8 on Cortex-M3/M4, fewer on M0/M0+). They work on flash and do not modify code.
- **Software breakpoints** replace an instruction with a `BKPT` instruction; they need writable code memory (RAM), so they are unavailable in flash unless the tool emulates them by flash rewriting (slow and wears flash; some tools do this automatically, and it can time out or corrupt state if reset mid-operation).
- Conditional breakpoints and breakpoint commands implemented by the host force the target to halt each time and evaluate on the host, so frequency-critical code should avoid them.
- **Vector catch** halts on exceptions such as HardFault, BusFault, UsageFault, and MemManage (`DEMCR.VC_HARDERR`, and so on). It is the first thing to enable when hunting crashes.

#### Watchpoints (data breakpoints)

The **DWT** comparators can halt on read, write, or read/write of a memory address (or range, with masks). Typical uses: find who corrupts a variable, catch a stack overflow by watching the stack guard word, detect writes to a peripheral register.

```gdb
(gdb) watch g_speed_setpoint        # write watchpoint
(gdb) rwatch g_encoder_count        # read watchpoint
(gdb) awatch *(uint32_t*)0x20001000 # access watchpoint on an address
(gdb) info watchpoints
```

Hardware watchpoints are limited in number (commonly 2–4 on Cortex-M); GDB falls back to painfully slow software single-stepping if you exceed them and the target cannot supply more, so check `info watchpoints` to confirm the type.

#### Inspecting peripherals and memory

- Use the **SVD** (System View Description) file provided by the silicon vendor, which describes peripheral registers, so the IDE can show named, decoded fields.
- Use `x` (examine memory) and `info registers` in GDB.
- **Beware that reading some peripheral registers has side effects** (for example, reading a UART data register or a status flag can clear it or pop a FIFO). Highlighting a register in a live-watch window may trigger such reads on every refresh and change program behavior.

#### Debugging while motors are energized

- Halting the CPU can leave outputs in an arbitrary state. Enable the **peripheral freeze on debug halt** bits that most MCUs provide (for example `DBGMCU` freeze registers on STM32 or `DBG` settings on other vendors) so PWM timers, watchdogs, and communication timeouts freeze instead of continuing while the core is stopped.
- Configure **hardware fault paths independent of the CPU**: PWM break inputs, gate-driver enable pins pulled to safe state, and over-current comparators that cut outputs without software. A debug halt should not leave a half-bridge in shoot-through or a winding at constant current.
- Debug with **current-limited supplies** and a safe test setup (wheels off the ground, arm tied down, e-stop in reach) whenever actuators are powered.
- Watchdogs: the independent watchdog often keeps running during a halt unless frozen by the debug configuration; a reset in the middle of a debug session is a classic symptom.

---

### Trace

**Trace** records execution information continuously and outputs it, without halting the CPU, for later analysis. It is the only practical way to see how a real-time system behaved in the field or during rare events.

#### Trace options compared

| Method | Data captured | Bandwidth / cost | Intrusiveness | Typical availability |
| --- | --- | --- | --- | --- |
| **Semihosting** | `printf`, file I/O through the debugger via `BKPT` traps | Very slow; halts the core for each call | High | Any Arm with a debugger |
| **UART logging** | Text or binary logs | Limited by baud rate and CPU cycles | Moderate | Any target with UART |
| **ITM / SWO** | Instrumentation messages, timestamps, DWT events, PC samples, exception trace | Single pin; ~1–2 MB/s practical on many setups (depends on core clock and probe) | Low | Cortex-M3 and above; SWO pin on some M0+ parts absent |
| **SEGGER RTT** (Real-Time Transfer) and similar memory-based channels | Bidirectional text/binary through RAM buffers read by the probe via the debug port | Fast; nearly no pins | Very low | J-Link and some open-source tools (probe-rs supports RTT) |
| **MTB (Micro Trace Buffer)** | Branch history in on-chip SRAM | Small circular buffer | Very low | Cortex-M0+/M23 |
| **ETM + ETB / ETR** | Instruction trace into on-chip buffer or system RAM | Limited by buffer size | Low | Cortex-M3/M4/M7/M33 with ETM |
| **ETM + parallel trace port (TPIU 1/2/4-bit)** | Full instruction and data trace streamed to an external trace probe | 100s of MB/s to GB/s | Very low | Cortex-M4/M7 with trace pins and high-end probe (J-Trace, Lauterbach, DSTREAM) |

#### ITM and SWO

The **ITM** provides 32 **stimulus ports** that firmware can write to (each write emits a packet), allowing `printf` redirection with much lower overhead than UART. The **DWT** can additionally emit periodic **PC samples**, **exception entry/exit/return events**, **cycle-count events**, and **data trace** packets. The **TPIU** serializes these onto the **SWO** pin using either **Manchester** or **UART/NRZ** encoding. The SWO baud rate must match on both target (TPIU prescaler) and host.

$$f_{SWO} = \frac{f_{TRACECLKIN}}{\text{ACPR} + 1}$$

where `ACPR` is the TPIU Asynchronous Clock Prescaler Register value and `TRACECLKIN` is the trace clock feeding the TPIU (commonly the core clock, but check your device). Set the debugger to the resulting rate (for example, a 168 MHz trace clock with `ACPR = 83` gives 2 MHz).

```c
#include <stdint.h>
/* CMSIS device header provides ITM, CoreDebug, DWT, TPI */

/* Redirect printf to ITM stimulus port 0 (retarget _write in newlib, or similar). */
int _write(int fd, char *ptr, int len)
{
    (void)fd;
    for (int i = 0; i < len; i++) {
        ITM_SendChar((uint32_t)ptr[i]);      /* CMSIS: waits until the port is ready */
    }
    return len;
}
```

Typically the **debugger** configures the SWO clock, TPIU, and the ITM enable bits when trace is enabled in the IDE. Firmware usually only needs `CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk` (which many startup or debug-init sequences already do) and to write to ITM ports. If no debugger is attached, `ITM_SendChar` checks the enable bits and returns without transmitting on typical implementations, so the code is safe to leave in but still costs cycles.

**Practical limits**

- `ITM_SendChar` **blocks** if the ITM FIFO is full, so trace output can perturb timing when the SWO link is slower than the message rate. Send compact binary events (event ID plus a 32-bit value) instead of formatted text in hot paths.
- SWO shares the pin with JTAG TDO (in SWD mode, this pin is free for SWO). On boards where the pin is used for something else, SWO is unavailable.

#### Cycle-accurate profiling with DWT->CYCCNT

```c
static inline void cyccnt_enable(void)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;     /* not available on Cortex-M0/M0+ */
}

uint32_t t0 = DWT->CYCCNT;
control_loop_step();
uint32_t cycles = DWT->CYCCNT - t0;            /* unsigned subtraction handles counter wrap */
```

$$t_{exec} = \frac{\text{cycles}}{f_{CPU}}$$

The 32-bit counter wraps after $2^{32}/f_{CPU}$ seconds (about 25.5 s at 168 MHz), so measure intervals rather than absolute times. Some parts require an unlock write to `DWT->LAR` before enabling (Cortex-M7 is a common example). Record **worst-case** and **jitter**, not only the mean, for hard real-time loops.

#### RTT-style logging

Memory-based channels place a control block and ring buffers in target RAM; the probe reads the buffers through the debug port while the CPU runs, without extra pins and with microsecond-level write cost. Firmware writes to the ring buffer; the host tool drains it.

```c
#include "SEGGER_RTT.h"    /* or use the probe-rs / defmt-rtt ecosystem in Rust */

void log_event(uint32_t id, uint32_t value)
{
    uint32_t msg[2] = { id, value };
    SEGGER_RTT_Write(0, msg, sizeof msg);   /* non-blocking or blocking depends on configured mode */
}
```

**Configure the RTT buffer mode** to skip or trim when full (non-blocking) in production-like timing tests, so a missing host never stalls the control loop. [Unverified] Exact API and mode names depend on the RTT library version.

#### Instruction trace (ETM/MTB)

- **ETM** emits compressed packets that let a host tool reconstruct the executed instruction path, given the program image. It produces coverage data, **code-flow history before a crash**, precise timing, and profiling with no software instrumentation.
- **Trace buffers** (ETB, MTB) capture the last N branches, so when a HardFault or an assertion occurs, you can read "how did we get here" even without a full trace probe.
- **Trace-based post-mortem:** on fault, halt (or vector catch) and inspect the trace buffer to see the final instructions.
- **Streaming trace to a high-end probe** enables full-speed, long-duration recording and analysis: code coverage for certification evidence, worst-case timing, and rare-event capture.

**Data trace** (DWT) can record reads and writes to selected addresses, with timestamps, providing a nonintrusive log of a shared variable's history. Bandwidth is limited, so use it selectively.

#### System-level trace tools

- **RTOS-aware trace** (SEGGER SystemView, Percepio Tracealyzer, Zephyr's tracing subsystem, FreeRTOS trace hooks) records task switches, ISR entry/exit, queue and semaphore operations, and custom events. It shows priority inversions, CPU load, and missed deadlines on a timeline. Events typically stream over RTT, SWO, or into a RAM buffer.
- **Logic analyzers and oscilloscopes with GPIO markers:** toggle a GPIO at ISR entry and exit (a single register write) and capture with a logic analyzer. It is the simplest, least intrusive, and most trustworthy timing measurement for control loops, and it correlates directly with PWM, ADC triggers, and bus signals.
- **Protocol analyzers** (CAN, EtherCAT, I²C, SPI, UART) verify on-the-wire behavior independently of firmware assumptions.

---

### Fault Analysis and Post-Mortem Debugging

Cortex-M devices record the cause of exceptions in **System Control Block fault registers**:

| Register | Address | Contents |
| --- | --- | --- |
| `CFSR` | `0xE000ED28` | Combined fault status: MemManage (MMFSR), BusFault (BFSR), UsageFault (UFSR) |
| `HFSR` | `0xE000ED2C` | HardFault status (forced escalation, vector table read fault) |
| `MMFAR` | `0xE000ED34` | Faulting address for a MemManage fault (valid if `MMARVALID`) |
| `BFAR` | `0xE000ED38` | Faulting address for a precise BusFault (valid if `BFARVALID`) |
| `SHCSR` | `0xE000ED24` | System handler control and state |

A HardFault handler that captures the **stacked exception frame** (R0–R3, R12, LR, PC, xPSR pushed by hardware) gives the PC at the fault. The exact stack pointer to use (MSP or PSP) depends on `EXC_RETURN` in the link register.

```c
#include <stdint.h>

/* Minimal HardFault capture (GCC, Cortex-M3/M4/M7). Adapt for your toolchain and RTOS. */
__attribute__((naked)) void HardFault_Handler(void)
{
    __asm volatile (
        "tst lr, #4            \n"   /* which stack was in use? */
        "ite eq                \n"
        "mrseq r0, msp         \n"
        "mrsne r0, psp         \n"
        "b hardfault_c         \n"
    );
}

typedef struct {
    uint32_t r0, r1, r2, r3, r12, lr, pc, xpsr;
} stacked_frame_t;

volatile struct {
    stacked_frame_t frame;
    uint32_t cfsr, hfsr, mmfar, bfar;
} g_fault_record __attribute__((section(".noinit")));

void hardfault_c(const stacked_frame_t *f)
{
    g_fault_record.frame = *f;
    g_fault_record.cfsr  = SCB->CFSR;
    g_fault_record.hfsr  = SCB->HFSR;
    g_fault_record.mmfar = SCB->MMFAR;
    g_fault_record.bfar  = SCB->BFAR;

    safe_state_outputs();           /* disable actuators and brakes engaged, BEFORE anything else */

    __BKPT(0);                      /* halts if a debugger is attached; harmless otherwise on some setups */
    NVIC_SystemReset();             /* in production, after logging to non-volatile storage */
}
```

**Decoding approach:** `PC` in the stacked frame tells where the fault occurred; `LR` indicates the caller (or `EXC_RETURN`); `CFSR` bits identify the class (`IACCVIOL`, `DACCVIOL`, `IBUSERR`, `PRECISERR`, `IMPRECISERR`, `UNDEFINSTR`, `INVSTATE`, `INVPC`, `NOCP`, `UNALIGNED`, `DIVBYZERO`). An **imprecise bus fault** is reported later than the offending store because of write buffering. Disable write buffering temporarily (`SCnSCB->ACTLR |= SCnSCB_ACTLR_DISDEFWBUF_Msk` on cores that support it) to make the fault precise during debugging. [Unverified] Availability of this bit and its behavior depends on the core.

```gdb
(gdb) p/x g_fault_record
(gdb) info line *0x08004A2C          # map the stacked PC to source
(gdb) list *0x08004A2C
(gdb) x/8i 0x08004A20                # disassemble around the fault
```

**Post-mortem in production**

- Persist a small **crash record** (PC, LR, fault registers, uptime, firmware build ID) to non-volatile memory or retained RAM; report it through telemetry on the next boot.
- **Core dumps:** RTOS ecosystems (Zephyr coredump, Memfault-style tooling) can capture registers and stack into flash for offline GDB analysis.
- Keep the **exact ELF/symbol file** for every released firmware build (build ID), or you cannot symbolicate field crashes.

**Common crash root causes on MCUs:** stack overflow (use an MPU guard region, a stack canary, or DWT watchpoint on the stack limit), null or wild pointers, unaligned access, misused DMA buffers, missing FPU enable (`NOCP`), ISR priority misconfiguration, race conditions on shared data without atomicity or memory barriers, and execution from an invalid vector table.

---

### Debugging Multicore, Heterogeneous, and RTOS Systems

- **Multiple debug ports:** each core may have its own DP or AP. Debug servers such as OpenOCD support **SMP** and multi-target configurations; ensure the right AP is selected for each core.
- **Cross-triggering:** CoreSight **CTI/CTM** (Cross Trigger Interface/Matrix) can halt or trace multiple cores together. Availability depends on the SoC.
- **RTOS awareness:** debuggers use symbols (for example `FreeRTOS` or `Zephyr` awareness in OpenOCD, IDE plugins, or kernel-aware modules) to show each task's stack and state. Enable the debug symbols and the RTOS's debug configuration options (for example Zephyr `CONFIG_DEBUG_THREAD_INFO`) if the tool requires them. [Unverified] Names and support depend on the version.
- **Stopping one core does not stop the world:** other cores, DMA controllers, and peripherals continue unless frozen. Data may change while you inspect it.
- **Linux-class SoMs (ROS 2 compute modules):** use **gdb/gdbserver** over the network for user-space, **kgdb** or JTAG for the kernel, and `ftrace`/`perf`/`eBPF` and `strace` for system behavior. JTAG is used for early boot, bootloader, and hard-hang investigation. Time-correlated logging across MCU and compute modules (shared clock or sync signal) is essential for end-to-end latency analysis.

---

### Debug Security and Production Considerations

An open debug port allows arbitrary read/write of memory and can extract firmware, keys, and calibration data or inject code. Production products should control it.

**Typical protection mechanisms (vendor-specific):**

- **Read-out protection (RDP) levels** or equivalent (for example lock bits, fuse-based debug disable). A common pattern has an intermediate level that allows recovery only via mass erase, and a top level that permanently disables debug and may be irreversible.
- **Authenticated debug:** debug unlock via a challenge-response with a secret or certificate, supported by some secure MCUs and Arm-based security architectures (ADIv6 and TrustZone debug controls are relevant here).
- **Secure boot integration:** debug-disable fuses set by the bootloader after provisioning (see the boot chain and update mechanisms for the broader picture).
- **Physical measures:** removing headers, blocking test pads, or using tamper-resistant enclosures. These raise the effort, but they do not replace silicon-level protection.

**Guidance**

- Decide the **debug policy per lifecycle stage**: development (fully open), production test (limited), field (locked, with an authenticated RMA path for returns).
- Never ship with a **debug port that grants access to secrets** in a product that handles keys, credentials, or safety logic subject to tampering. IEC 62443 and similar cybersecurity standards discuss physical interface hardening. [Unverified] Consult the exact requirement applicable to your product.
- Ensure a **recovery path** exists so a lock mistake does not brick devices.
- Trace and logging endpoints (SWO, RTT, UART logs) can also leak sensitive data; disable or gate them in production builds.

---

### Worked Example: Debugging a Missed Control-Loop Deadline

**Symptom:** A servo drive's 10 kHz current loop occasionally jitters; the motor makes a periodic tick every few seconds. Halting shows nothing wrong.

**Plan (nonintrusive first):**

1. **GPIO marker.** Set a pin at ISR entry and clear it at exit; capture with a logic analyzer along with the PWM output and ADC trigger.

```c
#define ISR_MARK_HI()  (GPIOB->BSRR = (1u << 0))
#define ISR_MARK_LO()  (GPIOB->BSRR = (1u << 16))

void TIM1_UP_IRQHandler(void)
{
    ISR_MARK_HI();
    clear_update_flag();
    current_loop_step();
    ISR_MARK_LO();
}
```

Observation: the pulse width is normally about 18 µs but occasionally about 60 µs, and it correlates with a CAN message arrival.

2. **Cycle counting with worst-case capture.** Record maximum execution time and the CAN state at the time.

```c
static volatile uint32_t g_isr_max_cycles;

void TIM1_UP_IRQHandler(void)
{
    uint32_t t0 = DWT->CYCCNT;
    clear_update_flag();
    current_loop_step();
    uint32_t dt = DWT->CYCCNT - t0;
    if (dt > g_isr_max_cycles) g_isr_max_cycles = dt;
}
```

3. **RTOS/interrupt trace.** With SWO/ITM or SystemView, record exception entry/exit events. The trace shows the CAN RX interrupt (equal priority, or a higher priority than the current loop) preempting the current-loop ISR.
4. **Confirm priorities.** Inspect NVIC priority registers.

```gdb
(gdb) x/16bx 0xE000E400        # NVIC_IPR bytes: interrupt priorities (device-dependent count)
(gdb) p/x *(uint32_t*)0xE000ED18   # SCB->SHPR registers for system handlers
```

5. **Fix and verify.** Give the current loop the highest priority (lowest numeric value on Arm), keep CAN handlers short by deferring processing to a task, and ensure the priority grouping is set as intended. Re-measure `g_isr_max_cycles` and the logic-analyzer pulse width across a long run, including bus-load stress tests, and confirm jitter is inside the budget.

$$U_{ISR} = \frac{t_{exec,max}}{T_s}$$

For a 10 kHz loop, $T_s = 100\ \mu\mathrm{s}$; a worst-case 60 µs execution gives $U_{ISR} = 0.6$, leaving little margin. Design for a worst-case utilization comfortably below the schedulability requirement of the system. [Inference] The acceptable margin depends on the system's other tasks and safety requirements.

**Lessons illustrated:** start with nonintrusive timing; use hardware trace to see interrupt interactions; avoid stopping the CPU to diagnose real-time jitter; verify the fix with worst-case measurements, not averages.

---

### Troubleshooting Connection Problems

| Symptom | Likely causes | Actions |
| --- | --- | --- |
| "No target detected" / IDCODE reads 0x00000000 or 0xFFFFFFFF | Wiring or connector orientation, missing VTref, target unpowered, wrong protocol selected, reset held low | Check power and VTref, continuity on SWDIO/SWCLK/GND, try lower clock speed, confirm the target's mode |
| Works at low speed, fails at high speed | Long cable, poor grounding, missing series resistors, noise from drivers | Reduce SWCLK, shorten cable, add ground returns, add termination |
| Connects, then loses connection soon after start | Firmware reconfigures debug pins, enters a low-power mode that disables debug, or resets in a loop | **Connect under reset**, hold the reset while attaching, use "attach and halt" scripts, disable sleep during debug (debug-in-low-power bits) |
| Cannot flash, "protected" or "locked" errors | Read-out protection or option bytes set, flash write-protect | Use the vendor's unlock/mass-erase procedure (this erases flash) |
| JTAG chain shows wrong number of devices | Wrong IR length config, broken TDI/TDO chain, a device not powered | Read IDCODE of each device, verify daisy-chain order and IR lengths |
| Breakpoints not hit / debugger steps oddly | Compiler optimization reordering or inlining, mismatched ELF, code executing from unmapped alias, exhausted hardware breakpoints | Build with `-Og` or `-O0` for debugging, confirm ELF matches flash, check breakpoint count |
| Watchdog resets during debugging | Independent watchdog not frozen on halt | Enable the freeze-on-debug bit for the watchdog and timers |
| SWO output garbled or empty | Baud mismatch, wrong trace clock frequency in the debugger, SWO pin muxed elsewhere, TRCENA not set | Set the correct core/trace clock in the debugger settings, verify `ACPR` and pin configuration |
| Debugger halts in unexpected places after reset | Vector catch enabled, `BKPT` in semihosting code without a debugger | Disable semihosting in release builds, review `DEMCR` |

---

### Best Practices Checklist

- Keep **a debug header on every board revision**, with VTref, nRESET, SWD, and SWO where possible; add test points for critical timing signals.
- **Expose GPIO timing markers** and a spare analog or logic test pad for scope work.
- Enable **freeze-on-halt** for PWM timers, watchdogs, and safety-relevant peripherals, and design hardware-level fault outputs independent of the CPU.
- Build a **debug configuration** (`-Og -g3`, assertions enabled) and a **release configuration** with the same code layout where possible, since optimization changes timing and can hide or reveal bugs. Ship the release with symbols stored separately.
- Prefer **nonintrusive observability** (trace, RTT, GPIO markers, counters) over breakpoints for real-time code.
- **Instrument early:** ring-buffer event logs, fault records, and execution-time monitors are cheap to add and invaluable in the field.
- Use **assertions** with handlers that first drive outputs to a safe state, then record context, then halt or reset.
- Version-control **debug scripts** (OpenOCD configs, GDB init files, SVD references, launch configurations) so the team debugs consistently.
- Verify the **security policy** of production units, and plan the RMA/unlock procedure.
- Use **isolated probes** on mains-connected or high-voltage hardware, and follow lab safety procedures when robot actuators are powered.

---

**Conclusion**

Embedded debugging combines a physical debug interface (JTAG or SWD), the on-chip debug architecture (Arm ADI and CoreSight), probes and host tools, and disciplined technique. Run-control debugging (breakpoints, watchpoints, register inspection) is ideal for logic errors and crash analysis, while trace (ITM/SWO, RTT, ETM/MTB, GPIO markers, RTOS event trace) is essential for timing-dependent and real-time behavior because it observes the system without stopping it. In robotics, debugging must also account for the physical plant: freeze or safely handle peripherals on halt, keep hardware protections independent of the CPU, and lock down debug access in production with a defined recovery path.

**Related Topics**

- Arm CoreSight architecture and ADIv5/ADIv6 specifications
- RISC-V debug specification (Debug Module, DMI, trigger module) and the RISC-V trace specifications
- OpenOCD configuration scripts and Tcl automation
- GDB scripting, Python GDB extensions, and remote debugging over the network
- RTOS-aware debugging and trace analysis (SystemView, Tracealyzer, Zephyr tracing)
- Code coverage and profiling with ETM trace for certification evidence
- Hardware-in-the-loop testing and fault injection
- Boundary-scan (IEEE 1149.1) production test
- MPU-based memory protection and stack-overflow detection
- Crash reporting, core dumps, and fleet telemetry for deployed robots
- Debug port security, lifecycle states, and authenticated debug