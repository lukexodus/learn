## Debugging Embedded and Cross-Compiled Systems


### Conceptual Overview

Debugging embedded and cross-compiled systems addresses the distinct challenges that arise when the machine running the debugger (the **host**) is architecturally different from the machine executing the program under test (the **target**) — a near-universal condition in robotics, where control software is commonly cross-compiled on an x86_64 development workstation for deployment on ARM-based single-board computers (Raspberry Pi, NVIDIA Jetson) or bare-metal microcontrollers (STM32, ESP32).

This host/target split invalidates the assumptions behind ordinary same-machine debugging: the debugger cannot simply attach to a local process, symbol resolution must bridge two different binary layouts, and in bare-metal or RTOS contexts there may be no operating system at all to provide process isolation, signal delivery, or a filesystem for core dumps.

**Key Points**

- **Cross-compilation** means source is compiled on the host using a toolchain targeting the target's instruction set (e.g., `arm-linux-gnueabihf-g++`), producing a binary the host CPU cannot natively execute.
- Debugging such a binary therefore requires either running the debugger *on* the target (remote-native) or running the debugger on the host communicating with a debug stub/server on the target (**remote debugging**) — the latter is dominant in embedded work because target hardware often lacks the resources to host a full debugger.

### The Remote Debugging Architecture

```mermaid
flowchart LR
    subgraph Host["Host Machine (x86_64 dev workstation)"]
        A[GDB client] --> B[Cross-compiled binary with debug symbols]
    end
    subgraph Target["Target Hardware (ARM board / MCU)"]
        C[gdbserver or hardware debug probe] --> D[Running process / firmware]
    end
    A <-->|TCP or serial/JTAG/SWD| C
```

Two dominant transport mechanisms exist:

- **`gdbserver`-based**: applicable when the target runs a full OS (embedded Linux on a Jetson or Raspberry Pi). `gdbserver` runs as a lightweight process on the target, and GDB on the host connects over TCP.
- **JTAG/SWD hardware debug probe-based**: applicable for bare-metal microcontrollers with no OS. A physical probe (ST-Link, J-Link, Black Magic Probe) connects to dedicated debug pins on the chip, exposing a GDB-compatible remote protocol via an intermediary server (OpenOCD, or the probe's native GDB server).

### Embedded Linux Targets (Jetson, Raspberry Pi, single-board computers)

#### Setup

On the target:

```bash
gdbserver :2345 ./robot_controller
# or attach to an already-running process:
gdbserver --attach :2345 $(pgrep robot_controller)
```

On the host, GDB must be built or configured for the target architecture (a "cross-gdb," e.g., `gdb-multiarch` on Debian/Ubuntu, which supports multiple target architectures in one binary):

```bash
gdb-multiarch ./robot_controller  # local copy with debug symbols
(gdb) set sysroot /path/to/target/sysroot
(gdb) target remote 192.168.1.50:2345
(gdb) continue
```

The `sysroot` setting is critical: it tells GDB where to find the target's shared libraries (which differ from the host's) so that symbol resolution and backtraces through library code work correctly rather than reporting `?? ()` frames.

**Key Points**

- The binary loaded into GDB on the host **must be the exact unstripped build** that produced the binary running on the target — debug symbol mismatches produce misleading or garbage backtraces.
- Cross-compiled binaries should retain debug info (`-g` compiler flag) during development; a separate `strip` step producing a stripped binary is used only for the final deployed artifact, with the unstripped version archived alongside it for future debugging of field issues.

#### VS Code Integration

The `cortex-debug` or generic `cppdbg` extension configuration allows launching a remote GDB session directly from the editor:

```json
{
  "name": "Remote Debug (Jetson)",
  "type": "cppdbg",
  "request": "launch",
  "program": "${workspaceFolder}/build/robot_controller",
  "miDebuggerServerAddress": "192.168.1.50:2345",
  "miDebuggerPath": "/usr/bin/gdb-multiarch",
  "cwd": "${workspaceFolder}",
  "MIMode": "gdb"
}
```

### Bare-Metal Microcontroller Targets

#### Debug Probe Architecture

For MCUs (no OS, no process model), debugging relies on the chip's built-in debug interface — **JTAG** or **SWD** (Serial Wire Debug, the 2-pin ARM Cortex-M standard) — accessed through a hardware probe:

```mermaid
flowchart LR
    A[GDB on host] -->|TCP localhost:3333| B[OpenOCD]
    B -->|USB| C[ST-Link / J-Link probe]
    C -->|SWD 2-wire| D[MCU debug port]
    D --> E[CPU halt/step/breakpoint control]
    D --> F[Memory and register access]
```

**OpenOCD** (Open On-Chip Debugger) is the dominant open-source bridge, translating GDB's remote protocol into vendor-specific JTAG/SWD commands:

```bash
openocd -f interface/stlink.cfg -f target/stm32f4x.cfg
```

```bash
# In a separate terminal, host-side cross-gdb:
arm-none-eabi-gdb build/firmware.elf
(gdb) target remote localhost:3333
(gdb) monitor reset halt
(gdb) load
(gdb) continue
```

The `monitor` command passes instructions directly to OpenOCD (reset, halt, flash erase) rather than to GDB itself — a frequent point of confusion for developers new to embedded debugging, since these commands look like GDB commands but are OpenOCD-specific.

#### Hardware Breakpoints vs. Software Breakpoints

A key architectural distinction absent from typical application debugging:

| Type | Mechanism | Limit | Use case |
| --- | --- | --- | --- |
| Software breakpoint | Debugger overwrites instruction with a trap opcode | Effectively unlimited | RAM-resident code |
| Hardware breakpoint | Uses dedicated CPU debug comparator registers | Fixed, small number (often 4–8) | Code in flash/ROM (cannot be overwritten in place) |

Because firmware typically executes from flash memory, GDB must use hardware breakpoints (`hbreak` rather than `break`) for flash-resident code; exceeding the hardware comparator count silently fails on some targets or is rejected by OpenOCD, a common source of confusion when a breakpoint appears to be set but never triggers.

### Real-Time Constraints and the Observer Effect

**Key Points**

- Halting a CPU mid-execution to inspect state is invasive for systems with real-time deadlines — a motor control loop halted at a breakpoint for even milliseconds can violate timing assumptions, trip watchdog timers, or (on physical hardware) leave actuators in an unsafe held state.
- This is the embedded analogue of the "observer effect" / probe effect familiar from concurrent systems debugging: the act of debugging changes the timing behavior of the system being debugged, meaning a race condition or timing-sensitive bug may disappear specifically because a breakpoint was inserted.
- **Non-intrusive alternatives** are preferred for timing-sensitive diagnosis: SWO (Serial Wire Output) trace on ARM Cortex-M parts allows printf-style or event-based logging via a dedicated hardware trace pin without halting the CPU; similarly, logic analyzers and dedicated trace hardware (Segger RTT — Real-Time Transfer — is a widely used software-based alternative that shares memory between host and target without needing a dedicated pin) let developers observe behavior without stopping execution.

```mermaid
flowchart TD
    A[Need to diagnose issue] --> B{Timing-sensitive control loop?}
    B -->|Yes| C[Use RTT / SWO trace / logic analyzer]
    B -->|No, or startup/init code| D[Use breakpoint-based GDB debugging]
    C --> E[Non-intrusive: system behavior preserved]
    D --> F[Intrusive: system halts, timing assumptions may break]
```

### QEMU-Based Emulation for Pre-Hardware Debugging

QEMU can emulate target architectures (ARM, RISC-V) on the host, allowing a subset of debugging and integration testing before physical hardware is available or when hardware is a scarce shared resource:

```bash
qemu-system-arm -M versatilepb -kernel firmware.elf -s -S
# -s: start GDB server on :1234
# -S: freeze CPU at startup until GDB connects
```

```bash
arm-none-eabi-gdb firmware.elf
(gdb) target remote localhost:1234
(gdb) continue
```

[Inference] QEMU-based debugging is most reliable for CPU-core and memory-model-level logic; behavior involving actual peripheral timing, sensor I/O, or hardware-specific quirks is not guaranteed to match physical hardware, since QEMU's peripheral models are approximations that may not be cycle-accurate or feature-complete for a given chip.

### Core Dump Analysis (Embedded Linux)

For post-mortem analysis of a crash on an embedded Linux target where live debugging wasn't possible (e.g., a field failure), core dumps combined with cross-gdb allow offline analysis:

```bash
# On target: ensure core dumps are enabled
ulimit -c unlimited

# After crash, transfer core file to host, then:
gdb-multiarch ./robot_controller core.12345
(gdb) set sysroot /path/to/target/sysroot
(gdb) bt full
```

### Common Pitfalls

- **Symbol/binary mismatch**: debugging against a locally rebuilt binary that differs (even by compiler flags or a single commit) from what's actually running on the target produces backtraces and variable inspections that are subtly or completely wrong, without any explicit error — always debug against the exact artifact that was flashed/deployed.
- **Forgetting `set sysroot`**: omitting this on embedded Linux targets causes GDB to resolve shared library symbols against the host's libraries (wrong architecture/version), producing corrupted or missing stack frames through library calls.
- **Optimization level obscuring variables**: cross-compiled release builds (`-O2`/`-O3`) frequently have variables optimized into registers or eliminated entirely, causing GDB to report `<optimized out>`; a `-Og` (optimize for debugging) build is commonly used for debug sessions specifically to balance closer-to-release timing behavior against variable visibility.
- **Ignoring the observer effect on timing bugs**: attempting to reproduce a race condition or deadline miss using breakpoint-based stepping can make the bug unreproducible, misleading a developer into believing it's fixed when the debugging method itself suppressed it.
- **Hardware breakpoint exhaustion**: setting more breakpoints in flash-resident code than the MCU's debug unit supports, leading to breakpoints that silently fail to trigger rather than raising a clear error, depending on the specific probe/OpenOCD version. [Unverified — exact failure behavior varies by vendor debug IP and OpenOCD version.]
- **Network/serial instability during remote sessions**: a `gdbserver` TCP connection over an unreliable Wi-Fi link to a mobile robot can silently drop mid-session, which is sometimes misdiagnosed as a target crash rather than a transport failure.

**Related Topics**

- Real-Time Operating System (RTOS) task-aware debugging (FreeRTOS/Zephyr thread-awareness plugins for GDB)
- Watchdog timer configuration and its interaction with debugger-halted CPU states
- printf-style debugging via semihosting versus RTT/SWO trade-offs
- Fault handler analysis on ARM Cortex-M (HardFault, stack unwinding from a fault context)
- Continuous integration strategies for cross-compiled targets (build-on-host, test-on-emulator, deploy-to-hardware pipelines)