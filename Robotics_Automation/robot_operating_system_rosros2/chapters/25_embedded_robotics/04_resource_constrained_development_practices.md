## Resource Constrained Development Practices


### Overview

Resource constrained development refers to the set of engineering practices used when building ROS 2-connected software (whether micro-ROS firmware or host-side embedded-facing nodes) for platforms with strict limits on memory, CPU cycles, power, and sometimes real-time deadlines. These practices differ meaningfully from typical desktop/server ROS 2 development, where memory is comparatively abundant and dynamic allocation is not a primary concern. This item covers memory management, CPU/power budgeting, and code-size discipline as applied to embedded ROS 2 contexts such as micro-ROS firmware.

### Memory Management Discipline

- **Static allocation preference**: Fixed-size buffers, arrays, and message pools allocated at compile time or once during initialization avoid the risk of heap fragmentation over long device uptimes — a failure mode that is often invisible in short-lived desktop testing but critical for embedded devices running for weeks or months.
- **Bounded message types**: When using micro-ROS or any embedded-facing code generation, prefer message definitions with fixed-size arrays over unbounded sequences (e.g., `float32[10]` rather than an unbounded `float32[]`), since unbounded sequences require dynamic allocation to (de)serialize.
- **Allocator auditing**: `rcl`/`rclc` allow a custom `rcl_allocator_t` to be supplied; on constrained targets this is often backed by a static memory pool or a bump allocator rather than the system heap, making allocation failures deterministic and traceable rather than silent.
- **Stack vs. heap tradeoffs**: RTOS tasks (FreeRTOS, Zephyr) allocate fixed-size stacks per task; large local variables or deep call chains inside callbacks risk stack overflow, which is often silent corruption on MCUs without hardware stack-guard support.

```c
static uint8_t message_pool[MESSAGE_POOL_SIZE];
rcl_allocator_t custom_allocator = rcutils_get_zero_initialized_allocator();
custom_allocator.allocate = static_pool_allocate;
custom_allocator.deallocate = static_pool_deallocate;
custom_allocator.state = message_pool;
```

[Inference: the exact API surface for supplying a custom allocator may differ slightly across ROS 2 distributions and micro-ROS releases; consult the target distribution's `rcl` allocator documentation before implementing.]

### CPU and Timing Budgeting

- **Callback execution time bounds**: Each `rclc` executor callback should have a bounded, ideally measured, worst-case execution time (WCET); long callbacks delay subsequent timer/subscription handling in the same executor pass.
- **Avoiding floating-point on FPU-less cores**: Some MCU cores lack a hardware floating-point unit; heavy `float`/`double` usage on such targets incurs software emulation overhead. Fixed-point arithmetic or integer scaling is a common mitigation.
- **Interrupt-driven vs. polling I/O**: Polling burns CPU cycles even when idle; interrupt-driven I/O (UART RX interrupts, DMA transfers) frees the CPU for other work but adds complexity around thread-safety when handing data to the main application context.
- **Power-aware scheduling**: For battery-powered nodes, aggressive use of RTOS sleep states (tickless idle in FreeRTOS, power management APIs in Zephyr) between scheduled wake events significantly extends battery life; this must be balanced against micro-ROS session/connection timeout behavior with the agent.

```mermaid
flowchart TD
    A[Design Phase] --> B[Define WCET Budget per Callback]
    B --> C[Measure Actual Execution Time]
    C --> D{Within Budget?}
    D -->|No| E[Optimize: reduce work,<br/>move to interrupt/DMA,<br/>use fixed-point math]
    D -->|Yes| F[Integrate into Executor Schedule]
    E --> C
```

### Code Size and Flash Budgeting

- **Feature selection at build time**: micro-ROS and similar embedded stacks often support compile-time configuration (`colcon.meta` files, Kconfig in Zephyr) to include only the message types, RMW features, and client library functions actually used, reducing flash footprint.
- **Avoiding unnecessary message package dependencies**: Each additional message package pulled into the firmware build increases binary size; embedded firmware should link against a minimal, explicitly scoped set of interface packages.
- **Static vs. dynamic linking**: Statically linking the micro-ROS library avoids runtime dynamic loading (unsupported on most bare-metal/RTOS targets in any case) but requires the full library to fit within flash alongside application code.

### Testing and Validation Practices

- **Hardware-in-the-loop (HIL) testing**: Because embedded behavior (timing, memory limits, hardware peripherals) cannot be fully replicated in simulation, HIL test setups — running firmware on actual target hardware while automating stimulus and measurement from a host — are standard practice for validating resource-constrained code before field deployment.
- **Static analysis tools**: Tools such as `cppcheck`, MISRA-C rule checkers, or vendor-provided static analyzers help catch undefined behavior, buffer overflows, and unbounded recursion earlier than runtime testing would, which matters more on embedded targets where post-deployment debugging is harder.
- **Memory profiling on target**: Tools like `arm-none-eabi-size`, linker map file analysis, or RTOS-provided heap/stack watermarking APIs (e.g., FreeRTOS `uxTaskGetStackHighWaterMark`) give concrete visibility into actual memory usage versus theoretical budgets.
- **Soak/longevity testing**: Running firmware continuously over extended periods surfaces slow memory leaks or fragmentation issues that short test runs miss.

### Power Management Considerations

For battery-powered or energy-harvesting embedded nodes:

- Duty-cycling sensor sampling and radio/transport activity (waking only to publish, then returning to a low-power state) reduces average current draw significantly compared to continuous operation.
- micro-ROS sessions with the agent may need to be re-established after a deep-sleep wake cycle, since the underlying transport connection is not typically preserved through such power states; firmware design should account for reconnection overhead in its power budget.
- Transport choice affects power: UART/serial is generally lower-power than active Wi-Fi (UDP/TCP) for equivalent data rates, an important factor for battery-life-sensitive designs choosing among micro-ROS transport options.

### Design Pattern: Layered Resource Budget

A disciplined approach allocates explicit budgets per resource category early in design, then tracks actual usage against them throughout development:

| Resource | Budget Set At | Typical Constraint Source |
| --- | --- | --- |
| RAM (heap+stack) | Design phase | MCU total RAM minus RTOS/stack reserve |
| Flash | Design phase | MCU flash size minus bootloader/OTA reserve |
| CPU time per cycle | Per-callback | Control loop period requirement |
| Power (average current) | System design | Battery capacity / target device lifetime |

### Common Pitfalls

- Porting desktop-oriented ROS 2 node design patterns (dynamic containers, unbounded message queues, heavy use of `std::string`/`std::vector` in C++) directly to embedded targets without accounting for allocation behavior.
- Assuming a successful desktop simulation run validates embedded timing behavior; simulation environments typically do not model MCU-specific interrupt latency, DMA contention, or clock jitter.
- Neglecting worst-case, rather than average-case, execution time when budgeting real-time callback windows, leading to intermittent deadline misses under rare input conditions.
- Underestimating the memory cost of enabling multiple message types or interface packages in a micro-ROS firmware build, exceeding flash/RAM budgets discovered only at link time.

**Related Topics**

- micro-ROS Fundamentals
- Real-Time Operating Systems for Embedded ROS 2 (FreeRTOS, Zephyr)
- Static Memory Allocation Patterns in C/C++
- Hardware-in-the-Loop Testing Methodologies
- Power Management for Battery-Operated Robotic Nodes
- Static Analysis and MISRA-C Compliance
- Latency and Throughput Optimization