## Interrupt Handling and Hardware Timers


### Overview

Interrupts and hardware timers are the mechanisms by which embedded software responds to asynchronous hardware events and maintains accurate timing without continuously polling. Nearly every real-time behavior discussed elsewhere in this domain — bounded interrupt latency, deterministic scheduling, jitter measurement — ultimately rests on how interrupt controllers and hardware timers are configured and serviced at the lowest level of the stack.

### Interrupt Fundamentals

**Key Points**

- An interrupt is a hardware-asserted signal that causes the CPU to suspend its current instruction stream, save enough state to resume it later, and transfer control to a designated handler (the Interrupt Service Routine, ISR)
- Interrupts are distinguished from polling by being event-driven rather than continuously consuming CPU cycles to check a condition — this is the foundational efficiency argument for interrupt-driven I/O, though it introduces the latency and concurrency considerations covered below
- **Maskable vs. non-maskable interrupts (NMI)**: maskable interrupts can be selectively disabled by software (e.g., during a critical section); NMIs cannot be disabled by ordinary means and are reserved for events requiring guaranteed servicing (e.g., a watchdog timeout or a critical hardware fault)

### Interrupt Controller Architecture (ARM Cortex-M NVIC Example)

```mermaid
flowchart TD
    A[Hardware peripheral asserts IRQ line] --> B[NVIC: Nested Vectored Interrupt Controller]
    B --> C{Higher priority IRQ already active?}
    C -->|No| D[CPU pushes context, jumps to vector table entry]
    C -->|Yes, and new IRQ has higher priority| E[Preempt current ISR, nest]
    C -->|Yes, and new IRQ has equal/lower priority| F[New IRQ pended, waits]
    D --> G[ISR executes]
    E --> G
```

**Key Points**

- The NVIC (Nested Vectored Interrupt Controller), found on ARM Cortex-M microcontrollers, supports interrupt nesting: a higher-priority interrupt can preempt a currently executing lower-priority ISR, and vectored dispatch means the hardware jumps directly to the correct handler address via a vector table rather than requiring software to poll for the interrupt source
- Each interrupt line is assigned a priority level (typically a small integer, with fewer bits of actual priority granularity than the register width suggests on many implementations) and the NVIC's priority grouping configuration determines how many bits are used for preemption priority versus sub-priority (tie-breaking among pending interrupts of equal preemption priority)
- Interrupt priority levels occupy a separate namespace from RTOS task priorities (a point introduced under task scheduling and priority assignment) — the relationship between the two (e.g., whether any ISR always preempts any task, which is the common but not universal convention) must be verified per-platform and per-RTOS

### Interrupt Service Routine Design

**Key Points**

- ISRs are conventionally kept minimal: acknowledge/clear the interrupt source, capture time-critical data (e.g., a hardware register value or timestamp), and signal a deferred task or callback for any substantial processing — this pattern was introduced under real-time operating system concepts as the ISR/deferred-work split
- **Acknowledging the interrupt source** (clearing the peripheral's pending flag, typically via a register write) must happen correctly and early in the ISR; failing to acknowledge, or acknowledging in the wrong order relative to reading data registers, is a common source of spurious re-entry or lost interrupt bugs
- ISRs typically run with further same-or-lower-priority interrupts and scheduling decisions blocked for their duration, so the length of ISR code directly determines the worst-case interrupt-disabled latency experienced by everything else in the system — this is the direct link between ISR design and the interrupt latency component discussed under determinism, jitter, and latency analysis
- Calling blocking or long-running RTOS API functions from within an ISR (e.g., a blocking mutex acquire) is generally disallowed by RTOS APIs; a restricted "ISR-safe" subset of API calls (deferred, non-blocking variants) is provided specifically for this context

### Hardware Timer Fundamentals

**Key Points**

- A hardware timer is a peripheral counter clocked by a stable oscillator (or a divided/prescaled derivative of one), capable of counting up or down and generating an interrupt or triggering another peripheral action when it reaches a configured value
- **Prescaler**: divides the timer's input clock frequency before it reaches the counting register, trading count resolution for a larger achievable period — necessary because a raw high-frequency system clock would otherwise overflow a fixed-width counter register far too quickly for most practical timing intervals
- **Auto-reload register (ARR) / period register**: defines the value at which the counter resets (in up-counting mode) or from which it restarts (in down-counting mode), setting the timer's period independent of further software intervention once configured
- **Compare/capture registers**: used respectively to trigger an event when the counter reaches a specific value (output compare, e.g., for PWM duty cycle) or to latch the current counter value on an external event (input capture, e.g., for measuring a pulse width or an encoder edge timestamp)

```mermaid
flowchart LR
    A[System/Peripheral Clock] --> B[Prescaler: divides clock]
    B --> C[Counter Register: increments each tick]
    C --> D{Counter == ARR?}
    D -->|Yes| E[Timer overflow event: interrupt / reset counter]
    D -->|No| C
    C --> F[Compare Register match: output compare event]
    F --> G[PWM pin toggle / other peripheral trigger]
```

### Common Timer Peripheral Uses in Embedded Robotics

**Key Points**

- **Periodic tick generation**: the RTOS system tick (driving the scheduler's time-slicing and delay/timeout accounting) is typically generated by a dedicated hardware timer configured to interrupt at a fixed rate (e.g., 1kHz)
- **PWM (Pulse Width Modulation) generation**: motor speed control, servo positioning, and LED dimming commonly use a timer's output compare channels to generate a periodic waveform with a software-adjustable duty cycle, entirely in hardware once configured — requiring no per-cycle CPU intervention beyond updating the compare value when a new duty cycle is commanded
- **Input capture for encoder/pulse measurement**: quadrature encoder interfaces and pulse-width measurement (e.g., ultrasonic sensor echo timing) rely on input capture registers latching precise counter values on external signal edges, avoiding the latency and jitter that software-timestamped polling would introduce
- **Watchdog timers**: a specialized timer that resets the system if not periodically "kicked" (reset) by software within a configured window, providing a hardware-enforced safety net against software lockups — directly related to the priority-inversion-triggered reset scenario referenced under real-time operating system concepts

### Timer-Driven Periodic Task Pattern (RTOS Example)

```c
// FreeRTOS: hardware timer ISR signals a task via semaphore, avoiding
// long-running work inside interrupt context
SemaphoreHandle_t xTimerSemaphore;

void TIM2_IRQHandler(void)
{
    if (TIM2->SR & TIM_SR_UIF) {          // check update interrupt flag
        TIM2->SR &= ~TIM_SR_UIF;          // acknowledge / clear flag
        BaseType_t xHigherPriorityTaskWoken = pdFALSE;
        xSemaphoreGiveFromISR(xTimerSemaphore, &xHigherPriorityTaskWoken);
        portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
    }
}

void vControlLoopTask(void *pvParameters)
{
    for (;;) {
        xSemaphoreTake(xTimerSemaphore, portMAX_DELAY);
        // control law execution happens in task context, not ISR context
        run_control_loop();
    }
}
```

**Key Points**

- `xSemaphoreGiveFromISR` and the accompanying `portYIELD_FROM_ISR` call are the ISR-safe primitive and the mechanism, respectively, for immediately triggering a context switch to a higher-priority task waiting on that semaphore, rather than waiting for the next regular scheduler tick — minimizing scheduler-latency contribution to the overall response time
- This pattern keeps the ISR itself to acknowledging the hardware flag and signaling, with all substantive control-law computation deferred to task context where it can be preempted by a genuinely higher-priority task if one becomes ready — directly implementing the ISR/deferred-work separation as a concrete code pattern

### Interrupt Storms and Rate Limiting

**Key Points**

- An **interrupt storm** occurs when a peripheral generates interrupts at a rate the CPU cannot service without starving other work — a malfunctioning sensor, electrical noise on an interrupt line, or a misconfigured edge-triggered interrupt firing on every noise transition are common causes
- Mitigations include hardware debouncing (for mechanical switches), threshold/hysteresis configuration on the triggering peripheral where available, or switching from interrupt-driven to polled/DMA-buffered handling for a sufficiently high-rate signal where per-event interrupt overhead itself becomes the bottleneck
- **DMA (Direct Memory Access)** in combination with a timer trigger is a standard mitigation for high-rate periodic data acquisition (e.g., ADC sampling at tens of kHz): the timer triggers a DMA transfer directly from peripheral to memory without CPU intervention per sample, with the CPU interrupted only once a buffer is filled rather than once per sample

### Debugging Interrupt-Related Issues

**Example**

| Symptom | Likely Cause | Diagnostic Approach |
| --- | --- | --- |
| Missed samples / dropped encoder counts | Interrupt priority too low, preempted too often, or ISR too slow | Measure ISR execution time; check NVIC priority configuration against competing interrupt sources |
| System reset with no clear cause | Unfed watchdog timer, often due to a stuck or unbounded higher-priority task | Check watchdog kick placement and confirm no code path can block past the watchdog window |
| Jitter in periodic task timing | Timer misconfigured (wrong prescaler/ARR for intended period) or ISR-to-task signaling delay | Verify timer register configuration against clock tree; measure ISR-to-task wake latency directly (GPIO toggle + oscilloscope, as introduced under latency analysis) |
| Spurious/duplicate interrupt firing | Interrupt flag not cleared correctly, or cleared in wrong order relative to data register read | Consult peripheral reference manual for the required acknowledge sequence; verify flag-clear happens before re-enabling the interrupt if applicable |

---

**Related Topics**

- Clock tree configuration and prescaler/ARR calculation for target timer periods
- DMA-based peripheral data acquisition patterns for high-rate sampling
- Watchdog timer configuration and its interaction with priority inversion scenarios
- NVIC priority grouping configuration and its relationship to RTOS task priority schemes
- GPIO-toggle-based hardware timing validation methodology (introduced under latency analysis)