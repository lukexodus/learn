## Real-Time Sampling Constraints in Embedded Systems

### Overview

Real-time sampling constraints govern how deterministically and predictably an embedded system can acquire sensor data at fixed intervals, a requirement distinct from and stricter than simply "sampling fast enough." In control systems and robotics, sample-timing consistency (low jitter) is frequently as important as sampling rate itself: a control loop or state estimator implicitly assumes a fixed time interval $\Delta t$ between samples, and violations of that assumption — even without any single sample being late in absolute terms — introduce timing errors that propagate into velocity/acceleration estimates, filter divergence, and control instability.

This topic addresses how embedded systems achieve deterministic sampling under the competing pressures of interrupt latency, task scheduling, communication bus overhead, and shared-resource contention.

### Key Points

- **Jitter vs. latency**: Latency is the (possibly large but consistent) delay between a physical event and its digitization; jitter is the *variation* in that delay across samples. Many control algorithms tolerate constant latency (it can be modeled/compensated) far better than they tolerate variable jitter.
- **Hard vs. soft real-time**: Hard real-time systems must guarantee a deadline is never missed (failure is a system fault); soft real-time systems tolerate occasional missed deadlines with graceful degradation. Sensor sampling for closed-loop stability control is typically hard real-time; sampling for logging/telemetry is typically soft real-time.
- **Interrupt-driven vs. polled acquisition**: Interrupt-driven sampling (hardware timer triggers an ISR that reads the ADC) generally achieves lower jitter than polling (a software loop checking "is it time yet?"), because the latter is subject to variable loop execution time.
- **Priority inversion and preemption**: In systems with multiple tasks of different priorities, a low-priority task can block a high-priority sampling task if proper priority inheritance/ceiling protocols are not used when sharing resources (mutexes, buses) — a class of bug that can silently degrade sampling determinism.
- **DMA (Direct Memory Access) as a jitter-reduction tool**: Offloading ADC-to-memory transfers to DMA hardware removes the CPU (and its scheduling variability) from the time-critical data path, since the transfer proceeds even if the CPU is busy with another task at the exact sampling instant.

### Timing Terminology

| Term | Definition |
| --- | --- |
| **Sampling period ($T_s$)** | Nominal time interval between successive samples, $T_s = 1/f_s$ |
| **Jitter** | Sample-to-sample variation in actual timing relative to the nominal period |
| **Latency** | Delay from the physical event (or trigger) to the sample being available in software |
| **Deadline** | The latest acceptable time by which a sample must be acquired/processed for correctness |
| **Worst-Case Execution Time (WCET)** | Upper bound on how long a task/ISR takes to execute, used in real-time schedulability analysis |

### Sources of Sampling Jitter

```mermaid
flowchart TD
    A["Hardware Timer Triggers Sample Request"] --> B{"Interrupt Latency"}
    B --> C["ISR Begins Execution"]
    C --> D{"ISR Preempted by Higher-Priority Interrupt?"}
    D -->|Yes| E["Additional delay until ISR resumes"]
    D -->|No| F["ADC Conversion Executes"]
    E --> F
    F --> G{"Bus/Peripheral Contention (SPI/I2C shared bus)"}
    G --> H["Data Transferred to Memory (CPU-copy or DMA)"]
    H --> I{"OS Task Scheduling Delay Before Processing"}
    I --> J["Sample Available to Application"]
```

Each decision point in this chain contributes a variable delay; cumulative jitter is the sum of all stage-level variability, not merely the slowest single stage.

### Interrupt Latency and ISR Design

**Interrupt latency** is the delay between a hardware event (e.g., a timer overflow configured to trigger ADC sampling) and the first instruction of its interrupt service routine executing. Contributing factors:

- Higher-priority interrupts already in progress (interrupt nesting/priority)
- Critical sections in application code that disable interrupts (`cli()`/`sei()` on AVR, `__disable_irq()` on ARM Cortex-M) — the maximum duration any such critical section holds interrupts disabled becomes a hard floor on worst-case interrupt latency system-wide
- Pipeline flush and context-save overhead on the specific microcontroller architecture

**Practical guidance**: Keep the time-critical ISR (the one directly responsible for triggering/reading a sample) as short as possible — ideally limited to starting a DMA transfer or reading a single register — deferring any computation (filtering, unit conversion, buffering logic) to a lower-priority task or main-loop context.

```c
// Minimal, deterministic sampling ISR (ARM Cortex-M style pseudocode)
// Time-critical work only: read raw ADC value and timestamp, defer everything else.

volatile RingBuffer sample_buffer;

void TIM2_IRQHandler(void) {
    if (TIM2->SR & TIM_SR_UIF) {           // Timer update interrupt flag
        TIM2->SR &= ~TIM_SR_UIF;            // Clear flag promptly

        uint16_t raw_adc = ADC1->DR;        // Read latched conversion result
        uint32_t timestamp = DWT->CYCCNT;   // Cycle-accurate hardware timestamp

        ring_buffer_push(&sample_buffer, raw_adc, timestamp);
        // No filtering, no logging, no bus I/O here — deferred to a lower-priority task
    }
}
```

**Output**: This ISR's execution time is bounded and predictable (a register read, a timestamp read, and a constant-time buffer push), keeping worst-case interrupt latency low and consistent across invocations — the deferred processing (filtering, decoding, transmission) executes later in a context where variable execution time does not corrupt sample timing.

### DMA-Based Acquisition for Jitter Reduction

Direct Memory Access hardware can transfer ADC conversion results into a memory buffer autonomously, without CPU intervention on each sample:

```mermaid
sequenceDiagram
    participant Timer as Hardware Timer
    participant ADC
    participant DMA
    participant Memory
    participant CPU

    Timer->>ADC: Trigger conversion (fixed period, hardware-driven)
    ADC->>DMA: Conversion complete, data ready
    DMA->>Memory: Transfer sample to circular buffer (no CPU involvement)
    Note over CPU: CPU may be executing unrelated task during this entire sequence
    DMA-->>CPU: Interrupt only after N samples (buffer half-full/full)
    CPU->>Memory: Batch-process N samples at once
```

This architecture decouples the physical sampling instant (governed entirely by the hardware timer and ADC/DMA peripherals) from CPU task scheduling, eliminating a major jitter source: even if the CPU is deep inside a long-running, non-preemptible operation, the DMA-driven sample stream continues on schedule.

### Real-Time Scheduling Considerations

**Rate-Monotonic Scheduling (RMS)**: A common fixed-priority scheduling policy for hard real-time systems, where tasks with shorter periods are assigned higher priority. For a set of $n$ periodic tasks to be schedulable under RMS, a sufficient (but not necessary) condition is:

$$\sum_{i=1}^{n} \frac{C_i}{T_i} \leq n(2^{1/n} - 1)$$

where $C_i$ is task $i$'s worst-case execution time and $T_i$ is its period. As $n \to \infty$, this bound approaches $\ln(2) \approx 0.693$ — meaning total CPU utilization by all periodic real-time tasks should conservatively stay below roughly 69% to guarantee schedulability under RMS in the general case, though tighter exact analysis (response-time analysis) can admit higher utilization for specific task sets. [Inference] Real embedded systems often push utilization higher than this conservative bound in practice, relying on empirical validation and exact response-time analysis rather than the sufficient-but-not-necessary RMS bound alone.

**Priority inversion**: Occurs when a high-priority sampling task is blocked waiting for a resource (e.g., a shared SPI bus mutex) held by a low-priority task, and that low-priority task is itself preempted by a medium-priority task — the sampling task effectively waits on the medium-priority task despite having no direct dependency on it. Mitigated via:

- **Priority inheritance**: The low-priority task holding the resource temporarily inherits the blocked high-priority task's priority until it releases the resource.
- **Priority ceiling protocol**: Each shared resource is assigned a priority ceiling equal to the highest priority of any task that might lock it, bounding worst-case blocking time more tightly than basic priority inheritance.

### Jitter Budget Example

Consider a sensor sampling loop requiring $T_s = 1$ ms (1 kHz) with a jitter tolerance of ±10 µs for a control application:

| Stage | Typical Contribution (illustrative) |
| --- | --- |
| Timer-to-ISR interrupt latency | 0.5–2 µs (depends on core, interrupt controller) |
| ISR preemption by higher-priority interrupt | 0–several µs (bounded by that interrupt's WCET) |
| ADC conversion time | Fixed by ADC clock/resolution (deterministic, not jitter source itself) |
| DMA transfer (if used) | Sub-microsecond, largely deterministic |
| CPU-copy transfer (if no DMA) | Variable, depends on concurrent CPU load |

[Inference] Exact figures are highly platform-specific (microcontroller core, clock speed, interrupt controller architecture); the table illustrates the categories of contribution rather than universal constants, and a jitter budget analysis for a specific design should be validated with actual timing measurement (e.g., a GPIO toggle observed on an oscilloscope at the ISR entry/exit points) rather than datasheet estimates alone.

### Jitter Visualization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 240" font-family="sans-serif">
<text x="320" y="22" text-anchor="middle" font-size="16" font-weight="bold">Sampling Jitter vs. Ideal Timing (svg_diagram)</text>

<text x="30" y="70" font-size="12" font-weight="bold">Ideal (zero jitter)</text>

<line x1="140" y1="80" x2="600" y2="80" stroke="#666" stroke-width="1" />

<circle cx="160" cy="80" r="4" fill="`#2b6cb0`" />

<circle cx="240" cy="80" r="4" fill="`#2b6cb0`" />

<circle cx="320" cy="80" r="4" fill="`#2b6cb0`" />

<circle cx="400" cy="80" r="4" fill="`#2b6cb0`" />

<circle cx="480" cy="80" r="4" fill="`#2b6cb0`" />

<circle cx="560" cy="80" r="4" fill="`#2b6cb0`" />

<text x="200" y="100" font-size="9">Equal spacing, T_s constant</text>

<text x="30" y="150" font-size="12" font-weight="bold">Jittery (real system)</text>

<line x1="140" y1="160" x2="600" y2="160" stroke="#666" stroke-width="1" />

<circle cx="160" cy="160" r="4" fill="`#c05621`" />

<circle cx="235" cy="160" r="4" fill="`#c05621`" />

<circle cx="325" cy="160" r="4" fill="`#c05621`" />

<circle cx="392" cy="160" r="4" fill="`#c05621`" />

<circle cx="485" cy="160" r="4" fill="`#c05621`" />

<circle cx="555" cy="160" r="4" fill="`#c05621`" />

<text x="200" y="185" font-size="9">Irregular spacing corrupts implicit delta-t assumptions in downstream estimators</text>

</svg>

### Design Strategies for Deterministic Sampling

1. **Trigger sampling from hardware timers**, not software loop timing (`delay()`-based polling) — hardware timers are immune to variable software execution time.
2. **Minimize time-critical ISR body**; defer all non-essential processing to lower-priority tasks or main-loop context.
3. **Use DMA** wherever the peripheral supports it, to decouple sample acquisition from CPU scheduling entirely.
4. **Bound all critical sections** (interrupt-disabled regions) to a known, small worst-case duration, since this directly caps worst-case interrupt latency system-wide.
5. **Apply priority inheritance or priority ceiling protocols** on any resource (bus, mutex) shared between the sampling path and lower-priority tasks.
6. **Validate empirically**: measure actual jitter via GPIO toggling + oscilloscope/logic analyzer, or via cycle-counter timestamps, rather than relying solely on theoretical WCET analysis — real-world jitter often includes effects (cache behavior, bus contention with other peripherals) that are difficult to fully characterize analytically.

### Common Failure Modes

| Symptom | Likely Cause |
| --- | --- |
| Control loop stable at low rates, oscillates/diverges at higher rates | Sampling jitter becoming significant relative to the (now shorter) nominal sample period |
| Occasional large timing outliers | Priority inversion, or an unbounded/long critical section blocking the sampling ISR |
| Consistent (not jittery) but non-zero measurement lag | Fixed latency in the acquisition chain — often acceptable if modeled/compensated in the control design, unlike jitter |
| Sampling degrades under logging or communication load | ISR or acquisition task doing too much work inline (e.g., writing to a slow peripheral) instead of deferring via buffering/DMA |
| Timing acceptable in testing, fails intermittently in deployment | Untested worst-case interrupt interaction (e.g., a rare higher-priority interrupt burst) not exercised during nominal testing |

**Related Topics**

- Real-Time Operating System (RTOS) Task Scheduling and Priority Assignment
- DMA Controller Configuration for Peripheral-to-Memory Transfers
- Priority Inheritance and Priority Ceiling Protocols in Practice
- Worst-Case Execution Time (WCET) Analysis Techniques
- Hardware Timer Peripherals for Precision Sampling Triggers
- Empirical Timing Validation: Oscilloscope and Logic Analyzer Techniques for Embedded Systems