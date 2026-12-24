## Embedded System Architecture Fundamentals


### Overview

An embedded system is a computing system dedicated to a specific function within a larger mechanical or electrical system, as distinct from a general-purpose computer. In Cyber-Physical Systems, embedded architecture is the layer where the digital (computational) and physical (sensing/actuation) domains are directly bridged. This section covers the structural components, execution models, and design patterns common across embedded system architectures, independent of the specific processor class (MCU/MPU/FPGA) chosen for implementation.

### Core Architectural Components

**Processing core**

Executes program logic — the CPU (or FPGA fabric) implementing control algorithms, data processing, and communication protocol stacks.

**Memory hierarchy**

Embedded systems typically distinguish between:

- **Program memory (Flash/ROM)** — non-volatile storage holding the compiled application (and often bootloader), retained across power cycles
- **Data memory (SRAM)** — volatile working memory for runtime variables, stacks, and heaps
- **Non-volatile data storage (EEPROM, external Flash)** — for configuration parameters, calibration data, and logs that must persist across power cycles but are updated at runtime (distinct from program Flash, which is typically written only during firmware updates)

```mermaid
flowchart TB
    subgraph MemHierarchy["Embedded Memory Hierarchy"]
        FLASH[Program Flash: firmware, immutable at runtime]
        SRAM[SRAM: runtime variables, stack, heap]
        EEPROM[EEPROM/Config Flash: calibration, settings]
    end
    CPU[CPU Core] --> FLASH
    CPU --> SRAM
    CPU --> EEPROM
```

**I/O subsystem**

- **Digital I/O (GPIO)** — general-purpose input/output pins for discrete signals
- **Analog interfaces** — ADC (Analog-to-Digital Converter) for sensor signal digitization, DAC (Digital-to-Analog Converter) for analog output generation
- **Communication peripherals** — UART, SPI, I2C, CAN, Ethernet MAC, USB controllers, implementing standard serial/network protocols in dedicated hardware to offload the CPU from bit-banging timing-critical protocol logic

**Timers and interrupt controller**

Hardware timers generate periodic events (used for scheduling, PWM generation, timeout detection) and the interrupt controller (e.g., ARM's NVIC — Nested Vectored Interrupt Controller) manages prioritized, low-latency response to asynchronous hardware events, which is architecturally central to real-time embedded design.

**Power management subsystem**

Voltage regulation, low-power/sleep mode control, brown-out detection (resetting the system if supply voltage drops below a safe operating threshold to prevent undefined behavior).

### The Sense-Compute-Actuate Loop

The canonical embedded CPS architectural pattern is the closed control loop bridging physical and digital domains:

```mermaid
flowchart LR
    PHYS[Physical Process] --> SENSOR[Sensor]
    SENSOR --> ADC[ADC / Signal Conditioning]
    ADC --> COMPUTE[Processing Core: Control Algorithm]
    COMPUTE --> DAC[DAC / PWM Output]
    DAC --> ACTUATOR[Actuator]
    ACTUATOR --> PHYS
    COMPUTE -.telemetry.-> NETWORK[Network Interface]
```

This loop's execution rate and jitter characteristics directly determine achievable control performance; the discrete-time control law implemented in the compute stage (commonly a PID controller for classical control loops) is only as effective as the timing consistency of the loop executing it.

$$u[n] = K_p e[n] + K_i \sum_{k=0}^{n} e[k]\,T_s + K_d \frac{e[n]-e[n-1]}{T_s}$$

where $T_s$ is the sampling period; excessive jitter in $T_s$ degrades the derivative term's accuracy disproportionately, since it depends on a consistent time base.

### Execution Models

**1. Superloop (bare-metal polling)**

The simplest architecture: an infinite `while(1)` loop sequentially polls sensors, executes logic, and updates actuators, with no scheduler or task concept.

```mermaid
flowchart LR
    Start --> Init[Initialization]
    Init --> Loop{Main Loop}
    Loop --> ReadSensors[Read Sensors]
    ReadSensors --> ProcessLogic[Process Logic]
    ProcessLogic --> UpdateActuators[Update Actuators]
    UpdateActuators --> Loop
```

- **Characteristics**: minimal overhead, fully deterministic if loop execution time is bounded and consistent, simple to reason about; but poorly suited to systems with multiple independent timing requirements (a long-running task blocks all others), and scaling complexity becomes difficult to manage as functionality grows

**2. Interrupt-driven / event-driven architecture**

Time-critical operations are handled in Interrupt Service Routines (ISRs) triggered by hardware events (timer expiry, peripheral data-ready flags, external pin change), while the main loop handles lower-priority background processing.

- **Characteristics**: better responsiveness to asynchronous events than pure polling, but requires careful design to avoid **priority inversion**, race conditions on data shared between ISR and main-loop context (typically requiring `volatile` qualification and/or critical sections disabling interrupts briefly), and excessively long ISR execution time (which delays response to other pending interrupts)

**3. Real-Time Operating System (RTOS)-based architecture**

A lightweight kernel (FreeRTOS, Zephyr, ThreadX, VxWorks) provides preemptive multitasking, where the application is decomposed into multiple concurrent **tasks**, each with an assigned priority, scheduled by the kernel according to a scheduling policy (commonly fixed-priority preemptive scheduling).

```mermaid
flowchart TB
    Scheduler[RTOS Scheduler] --> T1[Task: Sensor Acquisition - High Priority]
    Scheduler --> T2[Task: Control Loop - High Priority]
    Scheduler --> T3[Task: Communication Stack - Medium Priority]
    Scheduler --> T4[Task: Logging/Diagnostics - Low Priority]
    T1 -.Queue/Semaphore.-> T2
    T2 -.Queue/Semaphore.-> T3
```

- **Inter-task communication primitives**: queues (pass data between tasks), semaphores (signal event occurrence or manage resource counting), mutexes (mutual exclusion for shared resource access, typically with priority inheritance to mitigate priority inversion)
- **Characteristics**: enables clean separation of concerns across concurrent functional requirements, supports formal **schedulability analysis** (e.g., Rate Monotonic Analysis, verifying that all periodic tasks meet their deadlines given known worst-case execution times and priorities), but introduces kernel overhead (context-switching cost, RAM/Flash footprint for kernel structures) and additional design discipline requirements to avoid deadlock, race conditions, and priority inversion

**Rate Monotonic Scheduling feasibility bound** (a classical schedulability sufficient-condition test for $n$ periodic tasks):

$$\sum_{i=1}^{n} \frac{C_i}{T_i} \leq n\left(2^{1/n} - 1\right)$$

where $C_i$ is worst-case execution time and $T_i$ is the period of task $i$. [Fact] This is a *sufficient*, not necessary, condition — task sets exceeding this bound may still be schedulable, but task sets satisfying it are guaranteed schedulable under fixed-priority rate-monotonic assignment.

### Layered Embedded Software Architecture

A common structural pattern separates concerns into layers to improve portability and maintainability:

```mermaid
flowchart TB
    APP[Application Layer: business logic, control algorithms]
    MW[Middleware: communication stacks, RTOS abstraction]
    HAL[Hardware Abstraction Layer - HAL]
    DRIVER[Peripheral Drivers]
    HW[Hardware: MCU/MPU/FPGA + peripherals]
    APP --> MW --> HAL --> DRIVER --> HW
```

- **Hardware Abstraction Layer (HAL)** — provides a standardized API to peripheral functions (GPIO set/read, timer configuration, ADC sampling) independent of the specific silicon vendor's register-level implementation, enabling application code portability across hardware revisions or vendors
- **Board Support Package (BSP)** — vendor- or board-specific initialization code (clock configuration, pin muxing, memory map setup) sitting below or alongside the HAL
- [Inference] The degree of true portability achieved by a given HAL implementation varies significantly across vendor toolchains and should be evaluated against the specific target migration path rather than assumed as a universal guarantee, since HAL abstraction completeness is an implementation-specific quality attribute, not an architectural guarantee in itself

### Boot Process and Firmware Update Architecture

```mermaid
flowchart LR
    Reset[Power-on Reset] --> BootROM[Boot ROM / Immutable First-Stage Loader]
    BootROM --> Bootloader[Bootloader: validates and loads application image]
    Bootloader --> AppCheck{Valid application image?}
    AppCheck -- Yes --> App[Jump to Application]
    AppCheck -- No --> Recovery[Recovery/Fallback Mode]
```

**Bootloader responsibilities**: validating firmware image integrity (checksum/cryptographic signature verification, increasingly important given IEC 62443-driven security requirements for industrial devices), managing firmware update procedures (often supporting **A/B partition** or **dual-bank** schemes so a failed update does not brick the device, since the system can revert to the previously known-good image).

### Real-Time Constraints Classification

Embedded CPS timing requirements are classified by the consequence of a missed deadline:

| Classification | Consequence of Missed Deadline | Example |
| --- | --- | --- |
| **Hard real-time** | System failure or unsafe condition | Motor commutation timing, safety interlock response |
| **Firm real-time** | Result becomes useless but not catastrophic | A single dropped sensor sample in a high-rate stream |
| **Soft real-time** | Degraded quality of service, tolerable | Non-critical telemetry/logging transmission |

[Inference] This classification is a widely used conceptual framework in real-time systems engineering, though the precise boundary between "firm" and "soft" categorization for a specific requirement is often a domain- and risk-assessment-specific judgment rather than a universally standardized threshold.

### Watchdog Timers and Fault Recovery

A **watchdog timer (WDT)** is a hardware timer that resets the system if not periodically "kicked" (reset) by the application within a configured timeout window, providing a hardware-level safety net against software lockup (infinite loops, deadlocks) that software-only fault detection cannot guarantee to catch.

```mermaid
flowchart TD
    A[Application executes normally] --> B[Application periodically kicks watchdog]
    B --> A
    A -.Software hang/deadlock.-> C[Watchdog timeout expires]
    C --> D[Hardware reset triggered]
    D --> E[Bootloader/recovery sequence]
```

[Fact] Watchdog timers are a standard, widely mandated safety mechanism in industrial and safety-critical embedded design, often required by functional safety standards (e.g., IEC 61508-derived requirements) as a baseline fault-detection mechanism independent of application-level error handling.

### Comparative Architecture Selection

```mermaid
flowchart TD
    A[Assess system requirements] --> B{Multiple independent timing-critical functions?}
    B -- No, single simple loop --> C[Superloop architecture]
    B -- Yes --> D{Formal schedulability guarantees needed?}
    D -- Yes --> E[RTOS-based architecture with rate-monotonic analysis]
    D -- No, moderate complexity --> F[Interrupt-driven architecture]
```

### Common Pitfalls in Embedded Architecture Design

- **Shared-data race conditions**: modifying data in an ISR that is read in the main loop (or another task) without appropriate synchronization (volatile qualification, critical sections, or RTOS primitives), leading to intermittent, hard-to-reproduce bugs.
- **Unbounded ISR execution time**: performing lengthy processing inside an interrupt handler rather than deferring to a lower-priority task, delaying response to other time-critical interrupts.
- **Priority inversion**: a high-priority task blocked waiting on a resource held by a low-priority task, with an unrelated medium-priority task preempting the low-priority task and indefinitely extending the block — classically mitigated via priority inheritance protocols implemented in RTOS mutex primitives.
- **Missing or improperly configured watchdog**: omitting hardware watchdog protection, or configuring a timeout so long that it fails to provide meaningful fault-recovery guarantees for the system's actual real-time requirements.
- **Insufficient stack size allocation** per RTOS task, leading to stack overflow corrupting adjacent memory — a notoriously difficult class of bug to diagnose in resource-constrained embedded systems lacking full memory protection.

**Related Topics**

- Real-Time Operating Systems (FreeRTOS, Zephyr) task scheduling and priority assignment
- Rate Monotonic Analysis and schedulability theory
- Hardware Abstraction Layer design patterns and portability
- Secure boot and firmware update architecture (A/B partitioning, cryptographic signing)
- IEC 61508 and functional safety requirements for embedded systems
- Interrupt latency and Nested Vectored Interrupt Controller (NVIC) architecture
- Microcontrollers versus microprocessors versus FPGAs (compute layer selection)