## Debugging and Profiling Embedded Software


### Overview

Embedded robotics software runs on resource-constrained processors — microcontrollers (MCUs) or single-board computers (SBCs) — often with real-time deadlines, no display output, and limited or no operating system. Standard desktop debugging techniques (attaching a debugger to a running process, `print` statements to a terminal) are frequently unavailable or too invasive to use directly, since they can perturb timing-sensitive control loops or simply have nowhere to print to. Embedded debugging and profiling therefore rely on specialized hardware interfaces, on-target instrumentation, and techniques designed to minimize the "observer effect" — the debugging process itself altering the behavior being observed.

### Debugging Hardware Interfaces

#### JTAG and SWD

JTAG (Joint Test Action Group) and SWD (Serial Wire Debug) are hardware interfaces that let an external debug probe control an MCU's core directly — halting execution, reading/writing memory and registers, and setting breakpoints — independent of any software running on the target.

- **JTAG**: multi-pin (TCK, TMS, TDI, TDO, +optional TRST), originally designed for boundary-scan testing, widely supported across MCU vendors
- **SWD**: ARM-specific 2-pin protocol (SWDIO, SWCLK), lower pin count, standard on Cortex-M parts

```mermaid
flowchart LR
    A[Host PC] -- USB --> B[Debug Probe: ST-Link / J-Link / Black Magic Probe]
    B -- SWD/JTAG --> C[MCU Debug Port]
    C --> D[CPU Core Debug Unit]
    D --> E[Halt / Step / Breakpoint / Memory Access]
```

**Key Points**

- The debug probe communicates with GDB (or a vendor IDE) via a protocol like GDB's remote serial protocol, translating high-level debugger commands into low-level SWD/JTAG transactions
- Hardware breakpoints (implemented in silicon comparator units) are limited in number (often 2–6 on Cortex-M) and do not require modifying program memory, unlike software breakpoints
- SWD/JTAG debugging halts the entire core, which stops all interrupts and timers — this makes it unsuitable for observing real-time behavior under load, motivating trace-based alternatives below

#### Typical GDB Session over SWD

```bash
# Start OpenOCD as a GDB server bridging to the ST-Link probe
openocd -f interface/stlink.cfg -f target/stm32f4x.cfg

# In another terminal
arm-none-eabi-gdb build/firmware.elf
(gdb) target extended-remote localhost:3333
(gdb) monitor reset halt
(gdb) break motor_control_isr
(gdb) continue
(gdb) print encoder_count
(gdb) backtrace
```

### Non-Intrusive Tracing

Because halting the core disrupts real-time behavior, ARM Cortex-M parts with a Trace Port (ITM/ETM) allow logging events while the core continues running.

- **ITM (Instrumentation Trace Macrocell)**: software emits trace packets (printf-style, or structured event IDs) over a single SWO pin without stalling execution
- **ETM (Embedded Trace Macrocell)**: streams full instruction-execution trace, enabling exact reconstruction of the code path taken, typically at the cost of requiring a dedicated high-bandwidth trace probe

```c
// ITM-based non-blocking debug print (SWO output)
ITM_SendChar('L');
ITM_SendChar('o');
ITM_SendChar('o');
ITM_SendChar('p');
```

[Inference] ITM printf-style tracing is generally preferred over UART debug logging in timing-sensitive control loops specifically because it avoids the multi-microsecond blocking cost of UART transmission, though the exact overhead depends on core clock and SWO baud rate configuration.

### Debugging Without a Debug Probe

#### UART/Serial Logging

The most portable technique: a UART peripheral streams log output to a host terminal.

```c
void log_state(float pos, float vel) {
    printf("pos=%.3f vel=%.3f\r\n", pos, vel);
}
```

**Key Points**

- Blocking UART writes inside an interrupt service routine (ISR) or control loop can violate real-time deadlines — buffered/DMA-driven UART output avoids blocking the CPU on each byte
- Log volume must be bounded; flooding a slow UART link can itself become the bottleneck that desynchronizes a control loop from its intended rate

#### LED and GPIO Toggling

For coarse timing measurement without any tooling, toggling a GPIO pin at entry/exit of a function and observing it on an oscilloscope or logic analyzer gives precise timing with essentially zero software overhead.

```c
GPIO_SetPin(DEBUG_PIN);
run_control_loop();
GPIO_ClearPin(DEBUG_PIN);
```

This is a standard technique for measuring interrupt latency or control-loop execution time in the microsecond range — more accurate for that purpose than software timestamping, since it avoids the overhead of the timestamping code itself.

#### Assert and Fault Handlers

```c
void HardFault_Handler(void) {
    __asm volatile (
        "TST LR, #4 \n"
        "ITE EQ \n"
        "MRSEQ R0, MSP \n"
        "MRSNE R0, PSP \n"
        "B fault_diagnostic \n"
    );
}

void fault_diagnostic(uint32_t *stack_frame) {
    uint32_t pc = stack_frame[6]; // faulting PC
    // Log pc, then halt or reset
}
```

Cortex-M HardFault handlers can extract the faulting program counter from the exception stack frame, letting firmware report (via UART, or by writing to a non-volatile "crash log" region) where a crash occurred even with no debugger attached — essential for diagnosing field failures on deployed robots.

### Real-Time Operating System (RTOS) Debugging

When running FreeRTOS, Zephyr, or similar, standard debugging must account for multiple concurrent tasks.

```mermaid
flowchart TD
    A[RTOS-aware debugger] --> B[Query TCB list]
    B --> C[Task: sensor_read priority=3]
    B --> D[Task: motor_ctrl priority=5]
    B --> E[Task: telemetry priority=1]
    C --> F[Inspect stack, state, remaining stack watermark]
    D --> F
    E --> F
```

- RTOS-aware GDB plugins (e.g., FreeRTOS's GDB Python scripts) walk the kernel's task control block (TCB) list to show all task stacks and states simultaneously, rather than only the currently running task
- Stack overflow — a common embedded bug where a task's stack grows into adjacent memory — is diagnosed via a stack "watermark" (FreeRTOS's `uxTaskGetStackHighWaterMark`) or a hardware Memory Protection Unit (MPU) guard region that faults on overflow

### Profiling Techniques

#### Cycle Counting (DWT Cycle Counter)

Cortex-M's Data Watchpoint and Trace (DWT) unit includes a free-running cycle counter usable for precise, low-overhead timing.

```c
DWT->CTRL |= DWT_CTRL_CYCCNTENA_Msk;  // enable cycle counter

uint32_t start = DWT->CYCCNT;
compute_kinematics(&state);
uint32_t elapsed_cycles = DWT->CYCCNT - start;
float elapsed_us = elapsed_cycles / (SystemCoreClock / 1e6f);
```

This measures execution time in CPU cycles with single-cycle resolution and minimal overhead (a few instructions to read a register), making it suitable for profiling hot paths like control loops or sensor fusion kernels without materially perturbing their timing.

#### Statistical / Sampling Profiling

Periodically interrupting execution (via a timer interrupt) and recording the program counter builds a statistical picture of where time is spent, without instrumenting every function.

$$P(\text{function } f) \approx \frac{\text{samples where PC} \in f}{\text{total samples}}$$

This approach has bounded, predictable overhead (one timer ISR per sampling period) regardless of how many functions exist, unlike instrumentation-based profiling which adds overhead at every function call site.

#### RTOS Runtime Statistics

FreeRTOS's built-in runtime stats feature tracks per-task CPU time using a high-resolution timer, exposing CPU utilization per task:

```c
vTaskGetRunTimeStats(stats_buffer);
// Output:
// Task            Abs Time        % Time
// motor_ctrl      142384          45%
// sensor_read     98213           31%
// telemetry       24501           8%
// IDLE            48932           16%
```

#### Host-Side Profiling for Robotics Middleware (ROS 2)

Perception/planning nodes running on an SBC under ROS 2 are typically profiled with standard Linux tooling rather than embedded-specific techniques, since the SBC runs a full Linux userspace:

```bash
perf record -F 999 -p $(pgrep perception_node) -g -- sleep 30
perf report

# Flamegraph generation
perf script | stackcollapse-perf.pl | flamegraph.pl > profile.svg
```

`perf` uses hardware performance counters and statistical sampling to attribute CPU time to call stacks with low overhead, and is the standard tool for profiling ROS 2 node CPU bottlenecks (e.g., an image-processing callback exceeding its allotted period).

### Memory Profiling and Static Analysis

Embedded systems have fixed, often very limited RAM/flash, making memory issues a frequent debugging target.

- **Static analysis of memory footprint**: examining `.map` files output by the linker to see per-symbol flash/RAM usage

```bash
arm-none-eabi-size build/firmware.elf
#    text    data     bss     dec     hex filename
#   48213    1204   18432   67849   109c9 firmware.elf
```

`text` is flash-resident code, `data` is initialized RAM (also consumes flash for the initializer), `bss` is zero-initialized RAM — separating these is essential when a target has, say, 64 KB flash / 20 KB RAM.

- **Heap fragmentation**: dynamic allocation on embedded targets is often avoided entirely (static/pool allocation instead) specifically because fragmentation in a small heap over long uptimes (robots can run for days) can cause allocation failures that a desktop system would never encounter
- **MPU-based bounds checking**: configuring the Memory Protection Unit to fault on out-of-bounds stack/heap access converts silent memory corruption into an immediate, diagnosable fault

### Debugging Distributed/Multi-Board Robotics Systems

Robots frequently split control across multiple MCUs/SBCs communicating over CAN, UART, or Ethernet (e.g., a real-time motor-control MCU plus a Linux SBC running perception). Debugging here requires correlating events across boards.

**Key Points**

- Synchronized timestamping across boards (e.g., a shared PPS signal or periodically synchronized clocks) is necessary to correlate logs meaningfully — otherwise "who caused what" cannot be reconstructed from independently timestamped logs
- Bus analyzers (CAN sniffers, logic analyzers on SPI/I2C lines) capture inter-board communication independently of either board's own logging, which is valuable when the bug is in the communication protocol itself rather than either endpoint's logic

### Common Pitfalls

- **Observer effect from over-instrumentation:** adding excessive logging/print statements can shift timing enough to mask or alter the bug being chased ("heisenbug"), particularly in race conditions
- **Optimized builds hiding variables:** compiler optimization (`-O2`/`-O3`) can eliminate or reorder variables the debugger expects to inspect; embedded teams often keep a `-Og` (debug-friendly optimization) build for debugging sessions
- **Debug probe clock speed too high for the target:** an SWD/JTAG clock set faster than the target supports causes intermittent, hard-to-diagnose connection failures that look like firmware bugs
- **Assuming single-core desktop debugging intuition on RTOS targets:** stepping through code with a debugger that halts the entire core also halts other RTOS tasks and any hardware timers/watchdogs, which can trigger spurious watchdog resets during a debugging session unless the watchdog is disabled while halted

**Related Topics**

- Real-time operating systems (FreeRTOS, Zephyr) task scheduling and priority inversion
- Static analysis and MISRA-C compliance for safety-critical embedded code
- Hardware-in-the-loop (HIL) testing frameworks
- CAN bus and communication protocol debugging for multi-board robotics systems
- Watchdog timers and fault-tolerant firmware design