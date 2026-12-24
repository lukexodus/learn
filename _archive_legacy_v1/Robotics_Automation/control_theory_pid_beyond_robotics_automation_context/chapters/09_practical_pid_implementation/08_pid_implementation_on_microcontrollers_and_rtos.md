## PID Implementation on Microcontrollers and RTOS


### Overview

Deploying PID control on real hardware requires integrating the discrete-time control algorithm (covered in Discrete-Time PID Implementation) into a concrete microcontroller execution environment — with careful attention to timing determinism, interrupt/task scheduling, peripheral interfacing (ADC sampling, PWM output), and, in more demanding applications, coordination through a Real-Time Operating System (RTOS). This reference addresses the systems-engineering layer surrounding the control algorithm itself.

### Bare-Metal vs. RTOS-Based Implementation

**Key Points**

- **Bare-metal implementation**: the PID loop runs directly within a timer interrupt service routine (ISR) or a simple superloop with hardware timer-based triggering, with no underlying operating system managing task scheduling. This is common for simple, single-loop control applications with modest timing/coordination requirements.
- **RTOS-based implementation**: the PID loop runs as one task among several, scheduled by a real-time operating system (e.g., FreeRTOS, Zephyr, or a vendor-specific RTOS) that manages priorities, timing guarantees, and inter-task communication. This is common in more complex embedded systems requiring multiple concurrent control loops, communication stacks, sensor fusion, or higher-level supervisory logic running alongside the control loop.
- The choice between these approaches depends on system complexity: a single, simple control loop with no other significant concurrent processing needs often does not require RTOS overhead, while systems with multiple interacting subsystems (multiple joints, communication interfaces, safety monitoring) benefit from an RTOS's structured task management and timing guarantees.

### Timer-Interrupt-Driven Control Loop (Bare-Metal Pattern)

**Procedure**

1. Configure a hardware timer peripheral to generate a periodic interrupt at the desired sample rate $1/T_s$ (see Sampling Rate Selection and Its Effects for how to choose this rate).
2. Within the timer's interrupt service routine, perform the full control loop computation: read sensor/ADC value, compute error, update PID terms (including anti-windup and derivative filtering logic), and write the resulting command to the actuator interface (e.g., a PWM duty cycle register).
3. Ensure the ISR completes well within one sample period $T_s$, leaving margin for other system interrupts and processing.

**Key Points**

- This pattern provides highly deterministic timing, since the hardware timer's interrupt triggers at precisely regular intervals regardless of other system activity (aside from interrupt latency and any higher-priority interrupts that might briefly delay the PID ISR).
- Performing lengthy or variable-duration operations within the timer ISR (e.g., communication protocol handling, complex logging) is generally discouraged, since this risks the ISR overrunning the sample period or introducing timing jitter — such operations are typically deferred to lower-priority background processing outside the ISR.
- Direct register-level access to ADC and PWM peripherals within the ISR (rather than higher-level abstraction layers with unpredictable latency) is common practice in performance-critical control loops to minimize and stabilize execution time.

```mermaid
flowchart TD
    A["Hardware timer configured for period Ts"] --> B["Timer interrupt fires"]
    B --> C["ISR: Read ADC / sensor value"]
    C --> D["Compute error, update PID terms (P, I with anti-windup, D with filtering)"]
    D --> E["Write control output to PWM/actuator register"]
    E --> F["ISR exits; wait for next timer interrupt"]
    F --> B
```

### RTOS Task-Based Control Loop Pattern

**Procedure**

1. Create a dedicated RTOS task for the PID control loop, assigned a **high priority** relative to other system tasks, reflecting the time-critical nature of control computation.
2. Configure the task to be periodically triggered — either via an RTOS-provided periodic delay/wake mechanism (e.g., `vTaskDelayUntil` in FreeRTOS) or via a hardware timer interrupt that signals a semaphore/notification the task waits on.
3. Within each periodic activation, perform the same core control computation as the bare-metal pattern (sensor read, PID update, actuator write).
4. Use RTOS inter-task communication mechanisms (queues, semaphores, mutexes) to safely exchange data (setpoint updates, mode changes, logged status) with other concurrent tasks, avoiding race conditions on shared state.

**Key Points**

- RTOS scheduling introduces potential timing variability (jitter) compared to a pure hardware-timer-ISR approach, since the RTOS scheduler must decide when to run the control task relative to other tasks of varying or equal priority — proper priority assignment and, where available, RTOS features specifically designed for real-time determinism (priority inheritance, deadline scheduling) help bound this variability [Inference — the specific degree of timing jitter and available mitigation features vary across different RTOS implementations and configurations].
- A common hybrid pattern uses a hardware timer interrupt to trigger a high-priority task notification (rather than performing the full control computation directly in the ISR), combining the timing precision of hardware interrupts with the RTOS's structured task management and safer handling of longer-duration operations.
- Shared state between the control task and other tasks (e.g., a setpoint updated by a communication task, or logged status read by a diagnostics task) must be protected using appropriate RTOS synchronization primitives to avoid race conditions — a common source of subtle, intermittent bugs in RTOS-based control systems if handled carelessly.

```mermaid
flowchart TD
    A["Hardware timer generates periodic interrupt"] --> B["ISR: signal semaphore / task notification (minimal ISR work)"]
    B --> C["RTOS scheduler wakes high-priority PID task"]
    C --> D["PID task: read sensor, compute control law, write actuator output"]
    D --> E["Task blocks/waits for next timer signal"]
    E --> B
    F["Other tasks: communication, logging, supervisory logic"] -.->|"Queue/semaphore/mutex"| D
```

### Peripheral Interfacing Considerations

**Key Points**

- **ADC sampling**: the analog-to-digital converter's own conversion time and any hardware/software filtering must be accounted for as part of the loop's effective sensor-to-actuator delay; triggering ADC conversion synchronized with the control loop's timer (rather than via unrelated polling) generally improves timing consistency.
- **PWM output**: for actuator commands issued via pulse-width modulation (common in motor control), the PWM's own switching frequency and update timing relative to the control loop's sample rate should be considered — updating the PWM duty cycle register at a rate faster than the control loop computes new values provides no benefit and may waste peripheral bandwidth, while updating slower than the control loop computes introduces its own effective delay.
- **Communication interfaces** (e.g., a fieldbus, CAN, or serial interface used for setpoint updates or status reporting) should generally be handled outside the time-critical control ISR/task, using appropriately buffered, asynchronous mechanisms to avoid introducing unpredictable timing delays into the control loop itself.

### Timing Verification and Jitter Measurement

**Key Points**

- Verifying actual achieved control loop timing — not merely assuming the configured sample rate is achieved reliably — is an important practical validation step, since scheduling interactions, interrupt priority conflicts, or unexpectedly long-running code paths can introduce timing violations not obvious from static code review alone.
- Common verification techniques include toggling a GPIO pin at the start/end of the control loop computation and observing the resulting waveform on an oscilloscope or logic analyzer (directly visualizing loop period and computation duration), or using RTOS-provided runtime statistics/tracing features where available.
- Persistent or occasional timing violations (the control loop occasionally taking longer than $T_s$ to complete, or occasionally being delayed by higher-priority system activity) can degrade control performance in ways resembling sampling-rate-related issues (see Sampling Rate Selection and Its Effects) even if the nominal configured sample rate appears adequate on paper.

### Practical Implementation Guidance

**Key Points**

- Keep the time-critical control computation (sensor read through actuator write) as lean and deterministic as possible — avoid dynamic memory allocation, unbounded loops, or calls into libraries with unpredictable execution time within this critical path.
- Implement the anti-windup, derivative filtering, and bumpless transfer logic discussed elsewhere in this chapter directly within the same time-critical execution path as the core PID computation, since these are integral parts of a correctly functioning controller rather than optional additions that can be deferred to lower-priority processing.
- For systems with multiple control loops (e.g., multiple robotic joints, or cascaded inner/outer loops as discussed in Sampling Rate Selection and Its Effects), carefully plan task/interrupt priorities so that faster inner loops receive appropriately higher scheduling priority than slower outer loops, consistent with their tighter timing requirements.

### Practical Considerations for Robotics

**Key Points**

- Multi-joint robotic systems commonly require multiple concurrent PID (or more advanced) control loops running simultaneously, often on a single microcontroller or distributed across multiple coordinated microcontrollers — RTOS-based architectures are common in such systems specifically to manage this multi-loop coordination alongside communication, safety monitoring, and higher-level trajectory planning tasks.
- **Safety-critical timing guarantees**: in robotics applications with genuine safety requirements (e.g., collaborative robots, systems with hard real-time safety monitoring requirements), RTOS selection and configuration may need to meet specific certification or determinism standards beyond general-purpose embedded RTOS usage — this is a specialized consideration requiring attention to the specific regulatory/safety framework applicable to the application [Unverified — specific certification requirements and applicable standards vary by industry, application, and jurisdiction, and should be verified against the relevant regulatory framework for the specific deployment context].
- Distributed robotic control architectures (separate microcontrollers per joint or subsystem, communicating over a shared bus) introduce additional timing considerations around communication latency and synchronization between distributed control loops, extending beyond the single-microcontroller patterns described above into networked real-time control system design.

**Conclusion**: Implementing PID control on real embedded hardware requires translating the discrete-time control algorithm into a concrete execution pattern — whether a straightforward timer-interrupt-driven bare-metal loop for simple, single-purpose applications, or an RTOS-managed task for systems requiring coordination among multiple concurrent control loops and supporting subsystems. Regardless of architecture, maintaining deterministic, verified timing for the core sensor-to-actuator computation path remains the central systems-engineering requirement, since timing violations can degrade control performance in ways that mirror or compound the sampling-rate-related issues discussed elsewhere in this chapter.

**Related Topics**

- Sampling Rate Selection and Its Effects (Timing Determinism Connection)
- Discrete-Time PID Implementation (Core Algorithm)
- Fixed-Point vs Floating-Point Implementation on Embedded Systems
- Distributed and Networked Real-Time Control System Architectures
- Cascade Control Architectures and Multi-Loop Priority Scheduling