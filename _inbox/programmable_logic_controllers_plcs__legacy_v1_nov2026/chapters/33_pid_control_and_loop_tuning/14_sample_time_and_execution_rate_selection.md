## Sample Time and Execution Rate Selection

### Overview

A PLC PID loop is a **sampled-data (discrete-time) controller**. It reads the process variable (PV) at discrete instants, computes a control variable (CV, also called manipulated variable, MV), and holds that output constant until the next execution. The interval between executions is the **sample time** $T_s$, and its reciprocal is the **execution rate** $f_s = 1/T_s$.

Sample time is a design decision, not a default setting. Too slow, and the loop loses phase margin, reacts late to disturbances, and may alias noise into the control band. Too fast, and it wastes CPU time, amplifies noise through the derivative term, and can cause numeric problems in the integral term. It also exceeds what the sensor and I/O can deliver. The choice must also match how the PLC actually executes the loop (task type, jitter, I/O update timing), because the PID algorithm assumes a specific $T_s$ whether or not the controller honors it.

**Key Points**

- Sample time adds effective dead time of roughly $T_s/2$ to the loop, so slower sampling directly reduces achievable performance.
- Execution timing must match the $T_s$ the PID block assumes. Mismatch silently rescales integral and derivative action.
- Practical selection balances an **upper bound** (process dynamics and desired closed-loop speed) against **lower bounds** (sensor update rate, I/O refresh, noise, numeric precision, CPU budget).
- Behavior of timing features varies by vendor, firmware, and software version. Verify against the documentation for the installed version.

### Discrete-Time Fundamentals

#### Sampling, Hold, and Effective Delay

A zero-order hold (ZOH) keeps the output constant between executions. A ZOH with sample time $T_s$ has the transfer function:

$$G_{ZOH}(s) = \frac{1 - e^{-sT_s}}{s}$$

Normalized by $T_s$, it is approximately a pure delay of half a sample period:

$$\frac{1 - e^{-sT_s}}{sT_s} \approx e^{-sT_s/2}$$

At angular frequency $\omega$, this contributes phase lag of approximately:

$$\phi \approx -\frac{\omega\,T_s}{2}\ \text{rad}$$

If the process is modeled as first-order plus dead time (FOPDT) with gain $K$, time constant $\tau$, and dead time $\theta$, the sampled loop behaves as if the dead time were:

$$\theta_{eff} \approx \theta + \frac{T_s}{2}$$

**Example**

For a loop with gain crossover frequency $\omega_c = 0.5\ \text{rad/s}$ and $T_s = 1\ \text{s}$:

$$\phi \approx -\frac{0.5 \times 1}{2} = -0.25\ \text{rad} \approx -14.3^\circ$$

**Output**

Sampling at 1 s consumes about $14^\circ$ of phase margin at that crossover. At $T_s = 0.1\ \text{s}$ the loss is about $1.4^\circ$, which is usually negligible.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="100%" role="img" aria-labelledby="shTitle shDesc">
<title id="shTitle">Sample-and-Hold Timing (svg_diagram)</title>
<desc id="shDesc">A continuous process variable is sampled every Ts; the held staircase output lags the continuous signal by about Ts over 2 on average.</desc>
<rect x="0" y="0" width="760" height="340" fill="#f8fafc" stroke="#cbd5e1" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Sample-and-Hold Timing (svg_diagram)</text>
<line x1="60" y1="280" x2="730" y2="280" stroke="#334155" stroke-width="1.5" />
<line x1="60" y1="280" x2="60" y2="50" stroke="#334155" stroke-width="1.5" />
<text x="725" y="300" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">time</text>
<text x="68" y="60" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">PV</text>
<polyline fill="none" stroke="#2563eb" stroke-width="2.5" points="60,270 100,237 140,210 180,188 210,174 260,155 320,138 380,125 430,117 480,110 540,105 600,100 650,98 720,95" />
<path d="M100,237 H210 V174 H320 V138 H430 V117 H540 V105 H650 V98 H720" fill="none" stroke="#ea580c" stroke-width="2.5" />
<circle cx="100" cy="237" r="4" fill="#2563eb" />
<circle cx="210" cy="174" r="4" fill="#2563eb" />
<circle cx="320" cy="138" r="4" fill="#2563eb" />
<circle cx="430" cy="117" r="4" fill="#2563eb" />
<circle cx="540" cy="105" r="4" fill="#2563eb" />
<circle cx="650" cy="98" r="4" fill="#2563eb" />
<line x1="100" y1="280" x2="100" y2="270" stroke="#334155" />
<line x1="210" y1="280" x2="210" y2="270" stroke="#334155" />
<line x1="320" y1="280" x2="320" y2="270" stroke="#334155" />
<line x1="430" y1="280" x2="430" y2="270" stroke="#334155" />
<line x1="540" y1="280" x2="540" y2="270" stroke="#334155" />
<line x1="650" y1="280" x2="650" y2="270" stroke="#334155" />
<line x1="100" y1="312" x2="210" y2="312" stroke="#334155" stroke-width="1.5" />
<line x1="100" y1="306" x2="100" y2="318" stroke="#334155" stroke-width="1.5" />
<line x1="210" y1="306" x2="210" y2="318" stroke="#334155" stroke-width="1.5" />
<text x="155" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Ts (sample time)</text>
<rect x="470" y="190" width="250" height="62" rx="5" fill="#ffffff" stroke="#94a3b8" />
<line x1="482" y1="206" x2="512" y2="206" stroke="#2563eb" stroke-width="2.5" />
<text x="520" y="210" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Continuous signal, sampled at dots</text>
<line x1="482" y1="226" x2="512" y2="226" stroke="#ea580c" stroke-width="2.5" />
<text x="520" y="230" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Held (zero-order hold) value</text>
<text x="482" y="246" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Average lag is about Ts/2</text>
</svg>

#### Aliasing

A signal component at frequency $f$ sampled at $f_s$ cannot be distinguished from components at $f \pm k f_s$. The Nyquist frequency is:

$$f_N = \frac{f_s}{2} = \frac{1}{2T_s}$$

Any component above $f_N$ folds back into the observable band at:

$$f_{alias} = \left|f - k\,f_s\right|,\quad k = \text{the integer that brings } f_{alias} \text{ into } [0, f_N]$$

**Example**

Mains interference at 50 Hz on an analog signal that the CPU samples every 0.1 s ($f_s = 10\ \text{Hz}$):

$$f_{alias} = |50 - 5 \times 10| = 0\ \text{Hz}$$

**Output**

The 50 Hz interference appears as a constant offset or very slow drift that the PID loop will try to correct. If the sampling period is changed to $0.07\ \text{s}$ ($f_s \approx 14.29\ \text{Hz}$), the same interference aliases to about $7.1\ \text{Hz}$ and appears as an oscillation. In practice, analog input modules usually apply their own filtering (for example, selectable 50 or 60 Hz rejection) before the CPU samples the value, which is why the module configuration matters as much as the PID period.

#### Effect of Sample Time on Each PID Term

Consider the dependent (ISA) form of the controller, where $K_c$ is controller gain, $T_i$ is integral time, and $T_d$ is derivative time. The positional discrete form is:

$$u_k = K_c\left[e_k + \frac{T_s}{T_i}\sum_{j=0}^{k} e_j + \frac{T_d}{T_s}\,(e_k - e_{k-1})\right]$$

The velocity (incremental) form computes the output change each execution:

$$\Delta u_k = K_c\left[(e_k - e_{k-1}) + \frac{T_s}{T_i}\,e_k + \frac{T_d}{T_s}\,(e_k - 2e_{k-1} + e_{k-2})\right]$$

Three consequences follow:

- The **proportional** term does not depend on $T_s$.
- The **integral** increment per execution scales with $T_s/T_i$. The ratio $T_s/T_i$ should be small for the discrete integral to approximate a continuous one. A common heuristic is $T_i \ge 10\,T_s$ [Inference: heuristic, not a universal limit].
- The **derivative** term scales with $T_d/T_s$. A smaller $T_s$ makes the derivative of noise larger, so fast sampling requires filtering.

#### Derivative Filter Versus Sample Time

A filtered derivative with filter time constant $T_f = T_d/N$ discretizes (backward Euler, derivative on measurement $y$) as:

$$D_k = \frac{T_f}{T_f + T_s}\,D_{k-1} - \frac{K_c\,T_d}{T_f + T_s}\,(y_k - y_{k-1})$$

The memory coefficient $T_f/(T_f + T_s)$ determines how much filtering occurs:

| $T_f$ relative to $T_s$ | Memory coefficient | Effect |
| --- | --- | --- |
| $T_f = 5\,T_s$ | 0.83 | Strong smoothing |
| $T_f = T_s$ | 0.50 | Moderate smoothing |
| $T_f = 0.2\,T_s$ | 0.17 | Nearly a raw difference; little filtering |

**Example**

A temperature loop uses $T_d = 5\ \text{s}$ with filter factor $N = 10$, so $T_f = 0.5\ \text{s}$. At $T_s = 1\ \text{s}$:

$$\frac{T_f}{T_f + T_s} = \frac{0.5}{1.5} = 0.33$$

**Output**

The filter is weak at this sample time. Choosing $N \le T_d/T_s = 5$ gives $T_f \ge T_s$ and a memory coefficient of at least $0.5$. If the block's filter factor is fixed, the sample time and derivative time must be chosen together.

### Selection Criteria

#### Upper Bounds from Process Dynamics

Identify the dominant dynamics (for example, a step test giving FOPDT parameters $K$, $\tau$, $\theta$) and apply these commonly used heuristics:

1. **Time-constant rule:** $T_s \le 0.1\,\tau$ (some references allow up to $0.2\,\tau$ for non-critical loops).
2. **Dead-time rule:** $T_s \le \theta/4$ when dead time is significant. [Inference: heuristic]
3. **Closed-loop speed rule:** sample at least 4 to 10 times within the desired closed-loop rise time $T_r$, so $T_s \le T_r/4$ to $T_r/10$.
4. **Crossover frequency rule:** a commonly cited digital-control guideline is $\omega_c T_s \approx 0.15$ to $0.5$, where $\omega_c$ is the loop gain crossover frequency. This corresponds to sampling-induced phase lag of about $4^\circ$ to $14^\circ$ at crossover.

Take the smallest of the applicable bounds as the upper limit on $T_s$. All of these are heuristics. Use them to bracket the choice, then verify with testing.

#### Lower Bounds from Practical Constraints

| Constraint | Why it limits how fast $T_s$ can be | Typical check |
| --- | --- | --- |
| Sensor update rate | Executing faster than new PV data arrives feeds duplicate samples to the algorithm | PV refresh period of the sensor or transmitter |
| I/O module and network update | The PID reads the latest value from the I/O image or network connection | I/O update interval should be no longer than $T_s$ |
| Actuator response | Output changes faster than the actuator can follow add no benefit | Valve stroke time, drive ramp limits |
| Noise | Short $T_s$ amplifies derivative noise | Derivative filtering and PV filtering |
| Numeric precision | Tiny integral increments can be lost in floating-point accumulation | Increment size versus floating-point resolution |
| CPU budget | Each loop consumes execution time per period | Total task utilization |
| Controller scan capability | The task must complete within its period | Measured execution time versus period |

**Why duplicate samples matter.** If the PID executes twice per PV update, the second execution sees $y_k - y_{k-1} = 0$, so the derivative term collapses to zero and then spikes when new data arrives. The result is a sawtooth in the derivative contribution.

#### Typical Starting Ranges

These are common starting ranges used in practice, not requirements. Actual values depend on the process time constants and equipment.

| Loop type | Typical starting $T_s$ range | Notes |
| --- | --- | --- |
| Flow | 0.1 to 1 s | Fast process; noisy PV benefits from filtering |
| Pressure (gas) | 0.1 to 1 s | Can be very fast; depends on volume |
| Level | 1 to 10 s | Often integrating; slow dynamics |
| Temperature | 1 to 10 s | Large time constants and dead times |
| Composition/analyzer | Analyzer cycle time (seconds to minutes) | Execution limited by new-data availability |
| Motion/drive loops | Sub-millisecond to a few milliseconds | Usually handled by dedicated drive or motion firmware, not by general PLC tasks |

[Inference: ranges are typical industry practice and vary with equipment and process.]

#### Worked Examples

**Example**

**Temperature loop.** Step test gives $K = 1$, $\tau = 120\ \text{s}$, $\theta = 15\ \text{s}$. The sensor module updates every 250 ms.

- Time-constant bound: $0.1\tau = 12\ \text{s}$
- Dead-time bound: $\theta/4 = 3.75\ \text{s}$
- Upper bound: $3.75\ \text{s}$
- Lower bound: 250 ms (sensor update)
- Selected: $T_s = 1\ \text{s}$ (harmonic with other tasks, 3.75 times margin)

Effective dead time: $\theta_{eff} = 15 + 0.5 = 15.5\ \text{s}$, a 3% increase.

Comparing tuning with a common PI rule (SIMC with $\tau_c = \theta_{eff}$): $K_c = \dfrac{\tau}{K(\tau_c + \theta_{eff})} = \dfrac{\tau}{2K\theta_{eff}}$.

| $T_s$ | $\theta_{eff}$ | $K_c$ |
| --- | --- | --- |
| 1 s | 15.5 s | $120/31 \approx 3.87$ |
| 12 s | 21 s | $120/42 \approx 2.86$ |

**Output**

Sampling at 12 s instead of 1 s forces roughly a 26% lower gain for comparable robustness, which means a slower, less capable loop for no practical benefit.

**Example**

**Flow loop.** $K = 1$, $\tau = 2\ \text{s}$, $\theta = 0.5\ \text{s}$.

- Time-constant bound: $0.2\ \text{s}$
- Dead-time bound: $0.125\ \text{s}$
- Selected: $T_s = 100\ \text{ms}$

| $T_s$ | $\theta_{eff}$ | $K_c = \tau/(2K\theta_{eff})$ |
| --- | --- | --- |
| 0.1 s | 0.55 s | 1.82 |
| 1.0 s | 1.00 s | 1.00 |

**Output**

Moving this flow loop to a 1 s task doubles the effective dead time and cuts the usable gain by about 45%. Flow loops should be placed in a fast task group.

### Execution Models in PLCs

How the PLC schedules the PID determines how closely real execution matches the intended $T_s$.

| Execution model | Description | Timing quality | Typical use |
| --- | --- | --- | --- |
| Continuous (free-running) scan | PID runs once per program scan; scan time varies with logic | Variable period (jitter) | Not recommended for time-based PID unless the block measures elapsed time |
| Periodic task | Scheduler starts the task at fixed intervals | Good, subject to priority and overruns | Standard for PID loops |
| Cyclic interrupt / timed OB | Hardware-timer-driven organization block | Very good | Standard on Siemens-style platforms |
| Timer-gated execution inside a continuous task | Block executes when a timer elapses | Depends on scan time resolution | Legacy or simple platforms |
| Event/I-O-synchronized task | Task triggered by new I/O data | Aligned to data arrival | Fast or isochronous loops |

#### The Effect of Execution Jitter

Suppose the block assumes nominal sample time $T_s$ but is actually called every $T_a$. The proportional term is unaffected. The integral term adds $\dfrac{T_s}{T_i}e$ per execution, and executions occur at rate $1/T_a$, so the effective integral time is:

$$T_i' = T_i\,\frac{T_a}{T_s}$$

For the derivative term, the block computes $\dfrac{T_d}{T_s}\,\Delta e$ per execution, while the true change is $\Delta e = \dot{e}\,T_a$, so the effective derivative time is:

$$T_d' = T_d\,\frac{T_a}{T_s}$$

**Example**

A block configured for $T_s = 0.1\ \text{s}$ is called every $T_a = 0.2\ \text{s}$.

$$T_i' = 2\,T_i,\qquad T_d' = 2\,T_d$$

**Output**

Integral action runs half as fast and derivative action is twice as strong as tuned. The loop may become oscillatory (through the stronger derivative acting on noise) or sluggish (through the slower integral). When scan time varies, these distortions vary with it. A block that measures actual elapsed time, or a fixed-period task, avoids the problem.

#### Task Overruns

If the task's execution time exceeds its period, executions are skipped or delayed, producing irregular intervals. Treat overruns as faults to be monitored. Select the task period so that worst-case execution time is a small fraction of it.

### Platform-Specific Timing Features

Timing options differ by platform. The following summary reflects common documented behavior. Verify details against the installed software and firmware version.

| Platform | Timing mechanism | Notes |
| --- | --- | --- |
| Rockwell Logix (PIDE) | Periodic task with periodic timing mode: the block uses the task period as its update time. Oversample mode (uses an `OversampleDT` value) and real-time sampling mode (uses `RTSTime` and a module time stamp) are also available | In real-time sampling, a status flag indicates when the measured update differs from the expected time by more than 1 ms. The block reports the elapsed time used in its last calculation (`DeltaT`) |
| Siemens S7-1200/1500 (PID_Compact) | Call from a cyclic interrupt OB (for example, OB30) with a fixed period | The manual describes the algorithm's own sample time as related to the calling OB cycle; confirm the relationship (for example, multiples of the OB period) for the installed block version [version-dependent] |
| CODESYS-based | Cyclic task with a defined interval; fixed-cycle PID variants take a cycle-time input | Ensure the cycle input matches the task interval. Whether the standard block measures elapsed time internally depends on the library version [Unverified] |
| Mitsubishi (FX/Q/iQ-R) | Sampling time stored in the PID parameter block | The sampling time generally needs to be consistent with the program scan or timed execution; confirm limits in the model manual [Unverified] |
| Omron (CS/CJ/CP PIDAT and Sysmac PID blocks) | Sampling period stored in the control block or block parameters | Confirm minimum sampling period relative to cycle time in the manual for the CPU series [Unverified] |
| Schneider (Control Expert, Machine Expert) | Task cycle time used as sample period in several blocks | The Twido-compatible block documentation states the sampling period is the cycle time of the task that executes the block |

**Key Points**

- If the block does not measure time, the programmer must guarantee a fixed period.
- If the block measures time, check how it behaves when the measured period deviates strongly (some blocks reject out-of-range values and flag an error).
- Many platforms provide a status bit or diagnostic value for timing faults. Wire it to an alarm.

### Multi-Rate Design: Cascade, Task Groups, and CPU Budget

#### Rate Groups

Group loops into a small set of **harmonic** periods, where slower periods are integer multiples of faster ones (for example, 10 ms, 20 ms, 50 ms, 100 ms, 200 ms, 500 ms, 1 s). Harmonic periods keep task start times aligned and make cascaded data transfer predictable. Assign each loop to the slowest group that still meets its upper bound from the process dynamics.

#### Cascade Loops

In cascade control, a primary (outer) loop supplies the setpoint of a secondary (inner) loop. The secondary loop must respond faster than the primary, so it needs a shorter sample time or equal period at minimum. A common design heuristic is for the inner loop's closed-loop speed to be 3 to 5 times faster than the outer loop's [Inference: heuristic].

- Choose $T_{s,primary} = k \times T_{s,secondary}$ with integer $k$ (for example, $k = 2$ to $5$).
- Execute the primary loop before the secondary loop within the same task so the new setpoint is used in the same cycle and no extra scan of delay is introduced.
- If the loops run in different tasks, remember that data transfer between tasks introduces additional delay and requires data-coherence protection.

#### CPU Budget

For periodic tasks, utilization is:

$$U = \sum_i \frac{C_i}{T_i}$$

where $C_i$ is the worst-case execution time of task $i$ and $T_i$ is its period.

**Example**

A 100 ms task contains 20 loops, each taking 0.4 ms (including supporting logic):

$$U_{100} = \frac{20 \times 0.4}{100} = 0.08 = 8\%$$

**Output**

Moving the same loops to a 10 ms task would give $U_{10} = 80\%$, which is likely unacceptable. Keep total utilization well below saturation to leave margin for communications, interrupts, and growth. Many designers target well under 50 to 70% [Inference: design margin, not a universal rule].

#### Phase Offsets

If many loops share a period, they all execute at the same instant and create execution-time peaks. Where the platform supports it, stagger start times (for example, phase offsets on cyclic interrupts or separate task priorities) to spread the load.

### I/O Update and Latency

The loop delay seen by the process is more than $T_s/2$. The total effective delay includes input module conversion, communication, task scheduling, program execution, and output update:

$$\theta_{total} \approx \theta_{process} + \frac{T_s}{2} + T_{in} + T_{exec} + T_{out} + T_{comm}$$

In the worst case, a PV change occurs just after a sample and waits nearly a full $T_s$, plus I/O and network update intervals, before it influences the output.

```mermaid
sequenceDiagram
    participant S as Sensor
    participant IM as Input module
    participant T as PLC task
    participant OM as Output module
    participant A as Actuator
    S->>IM: Analog signal
    Note over IM: Conversion and filtering delay
    IM->>T: Updated input value, latest available
    Note over T: Waits for next task start, up to Ts
    T->>T: PID executes
    T->>OM: New CV
    Note over OM: Output update delay
    OM->>A: Analog output signal
    Note over A: Actuator lag and stroke time
```

**Key Points**

- Set the I/O update interval to be no longer than $T_s$ so each execution sees fresh data. Where a platform allows it, align or synchronize the I/O update with the task.
- Where input modules support time stamping, use real-time-sampling features (when the PID block supports them) so the algorithm uses the true sample interval.
- Count network updates as part of loop delay. A slow network update can dominate $T_s/2$.

### Noise, Filtering, and Oversampling

Faster sampling does not always improve control quality. If the PV contains broadband noise, the following approaches are common:

- **Analog or module filtering:** use the input module's configurable filter to remove noise above the control band before the CPU samples.
- **Oversampling and averaging:** sample the input faster than the PID executes (for example, in a faster task or inside the module), average, and give the PID the averaged value. For uncorrelated noise with standard deviation $\sigma$, averaging $N$ samples reduces it to:

$$\sigma_{avg} = \frac{\sigma}{\sqrt{N}}$$

- **PV first-order filter:** add a filter with time constant $T_{pv}$. Keep $T_{pv}$ small relative to the process time constant, because the filter adds lag. A filter with $T_{pv} \ge T_s$ is effective at the controller rate; much longer values start to degrade performance.
- **Derivative on measurement with a derivative filter,** as described earlier.

Averaging adds delay of roughly half the averaging window, which should be included in $\theta_{eff}$.

### Numerical Considerations

The integral increment per execution is:

$$\Delta I = \frac{K_c\,T_s}{T_i}\,e$$

With single-precision floating-point values, the smallest representable change near a value of 100 is about $2^{-17} \approx 7.6 \times 10^{-6}$ (the spacing between adjacent representable numbers). Increments smaller than about half of that spacing are lost when added to a large accumulated value.

**Example**

$K_c = 1$, $T_s = 0.01\ \text{s}$, $T_i = 600\ \text{s}$, error $e = 0.1\%$:

$$\Delta I = \frac{1 \times 0.01 \times 0.1}{600} \approx 1.7 \times 10^{-6}\ \%$$

**Output**

This increment is smaller than half the spacing near 100 (about $3.8 \times 10^{-6}$), so a single-precision accumulation near the upper end of the range can stall: the integrator stops responding to small steady errors. Raising $T_s$ to 0.1 s gives $\Delta I \approx 1.7 \times 10^{-5}$, which is larger than the spacing and accumulates. If the vendor block is internally implemented in double precision, this limitation may not apply [Unverified: depends on the implementation]. Custom blocks should use double-precision (LREAL) accumulators for slow integral action with fast sampling.

Other numeric considerations:

- Rate limits should be expressed per second and converted per execution: $\Delta u_{max} = R\,T_s$.
- Time constants entered in units different from the block's expected units (seconds, minutes, milliseconds) change the effective $T_s/T_i$ ratio, so unit errors are equivalent to sample-time errors.

### Special Cases

- **Slow analyzers (chromatographs, lab-type analyzers):** the PV updates only when a new analysis completes. Execute the PID only when new data arrives (using a new-data flag), and treat the analyzer cycle plus analysis delay as dead time (on the order of the analyzer cycle time $T_a/2$ plus analysis delay). Executing faster than the data rate adds nothing and causes stale-sample derivative artifacts.
- **Wireless transmitters with report-by-exception:** updates may be irregular or slow. Use the transmitter's update-rate setting, flag stale PV values as faults, and choose $T_s$ consistent with the guaranteed update rate.
- **Dead-time-dominant processes:** $T_s$ should be a fraction of $\theta$ (for example, $\theta/4$), but extremely fast sampling provides little extra benefit. Consider dead-time compensation instead of chasing a smaller $T_s$.
- **Integrating processes (for example, level):** loop speed is limited by integrator dynamics and valve capacity. A moderate $T_s$ is usually enough.
- **Fast loops (pressure, motion):** a general-purpose PLC scan may not meet the required timing. Use a faster task, an interrupt, a technology module, or drive-level control.

### Step-by-Step Selection Procedure

1. Characterize the process, for example with a step test, to obtain $K$, $\tau$, and $\theta$.
2. Decide the required closed-loop speed (rise time or closed-loop time constant).
3. Compute upper bounds ($0.1\tau$, $\theta/4$, $T_r/4$ to $T_r/10$) and take the smallest.
4. Collect lower bounds: sensor update rate, I/O refresh and network intervals, actuator speed, CPU budget, numeric limits.
5. Pick the nearest standard harmonic period between the bounds, favoring the upper side to conserve CPU while keeping margin.
6. Configure the task or interrupt and, where applicable, the block's sample time to the same value.
7. Check derivative filter and integral ratios ($T_f \ge T_s$, $T_i \ge 10T_s$).
8. Tune the loop with the final $T_s$ and verify with step and disturbance tests.
9. Measure actual execution intervals and jitter on the running system.
10. Re-tune whenever $T_s$ changes.

```mermaid
flowchart TD
    A["Identify process dynamics: tau, theta, required closed-loop speed"] --> B["Compute upper bounds: 0.1 tau, theta over 4, rise time over 4 to 10"]
    B --> C["Take the smallest as Ts max"]
    A --> D["Collect lower bounds: sensor update, I/O refresh, noise, precision, CPU"]
    D --> E["Take the largest as Ts min"]
    C --> F{"Ts min less than or equal to Ts max?"}
    E --> F
    F -- "No" --> G["Speed up sensor or I/O, add filtering, use faster task, or relax performance target"]
    G --> D
    F -- "Yes" --> H["Choose harmonic period between Ts min and Ts max"]
    H --> I["Configure task period and PID block sample time identically"]
    I --> J["Check filter and integral ratios: Tf at least Ts, Ti at least 10 Ts"]
    J --> K["Tune and test: step and disturbance"]
    K --> L["Measure actual period and jitter online"]
    L --> M{"Jitter and overruns acceptable?"}
    M -- "No" --> N["Reduce task load, raise priority, or lengthen period and retune"]
    N --> I
    M -- "Yes" --> O["Document Ts, task, units, and block version"]
```

### Measuring and Verifying Execution Timing

Measure the real interval between executions rather than trusting the configured period. The following vendor-neutral structured text pattern uses a free-running microsecond counter. The source of that counter is platform-specific, so substitute the appropriate system-time facility for the target controller.

**Example**



```
// Place in the same periodic task as the PID.
// Sys_Time_us : LINT, free-running microsecond counter (platform-specific source)
// Nominal_us  : LINT, configured period in microseconds (for example, 100000)
// Tol_us      : LINT, allowed deviation in microseconds

Now_us := Sys_Time_us;

IF Prev_us <> 0 THEN
    dt_us := Now_us - Prev_us;

    IF (Min_us = 0) OR (dt_us < Min_us) THEN
        Min_us := dt_us;
    END_IF;
    IF dt_us > Max_us THEN
        Max_us := dt_us;
    END_IF;

    Sum_us := Sum_us + dt_us;
    Count  := Count + 1;
    Avg_us := Sum_us / Count;

    Jitter_Pct := 100.0 * LINT_TO_REAL(Max_us - Min_us) / LINT_TO_REAL(Nominal_us);

    IF ABS(dt_us - Nominal_us) > Tol_us THEN
        Timing_Fault_Count := Timing_Fault_Count + 1;
    END_IF;
END_IF;

Prev_us := Now_us;
```

**Output**

After a representative run, `Avg_us` should be close to `Nominal_us`, `Jitter_Pct` should be small, and `Timing_Fault_Count` should stay at zero. A growing fault count or a large `Max_us` indicates task overruns, higher-priority interruptions, or a continuous-scan execution model. Some PID blocks also expose their own measured elapsed time (for example, a delta-time output); compare it with the independent measurement.

**Verification tests**

- **Step test at the chosen $T_s$:** confirm rise time, overshoot, and absence of limit cycling.
- **Sensitivity test:** run the loop at half and double $T_s$ (with retuned or scaled parameters) to see how sensitive performance is. A loop that behaves well over a 2:1 range of $T_s$ has comfortable margin.
- **Load test:** exercise communications and other tasks while measuring jitter, to see timing under worst-case CPU load.

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Running time-based PID in the main continuous scan with a block that assumes a fixed period | Integral and derivative action vary with scan time | Use a periodic task or cyclic interrupt |
| Block sample time and task period configured differently | Integral and derivative scaling error by the ratio $T_a/T_s$ | Set both to the same value |
| Executing faster than the sensor updates | Duplicate samples, derivative sawtooth | Match $T_s$ to data update rate or execute on new-data flag |
| One-size-fits-all period for all loops | Fast loops degraded or slow loops waste CPU | Use rate groups by process speed |
| Ignoring I/O and network latency | Actual delay much larger than $T_s/2$ | Include latency in $\theta_{eff}$; synchronize updates |
| Unit mismatch (seconds, minutes, milliseconds) | Effective $T_s/T_i$ off by large factors | Confirm gain and time units for the block |
| Fixed derivative filter weaker than the sample time | Noise amplification | Choose $T_s$ and $T_d$ so that $T_f \ge T_s$ |
| Not re-tuning after changing $T_s$ | Degraded margins | Re-tune or at least re-verify |
| Not monitoring overruns | Silent timing faults | Wire timing diagnostics to alarms |

### Commissioning Checklist

1. Record process dynamics and desired closed-loop speed for each loop.
2. Determine upper and lower bounds on $T_s$ and document the reasoning.
3. Assign each loop to a harmonic rate group.
4. Configure task period, priority, and (if available) phase offset.
5. Set the PID block's sample time or cycle input to match the task period.
6. Configure input module filtering and confirm the I/O update interval.
7. Check derivative filter and integral ratios against $T_s$.
8. Measure real period, jitter, and execution time under load.
9. Tune and verify with step and disturbance tests; repeat after any change to $T_s$.
10. Add alarms for timing faults and stale or faulted PV.

**Conclusion**

Sample time and execution rate are core design parameters of a PLC PID loop. The sample period sets the loop's effective dead time, defines what noise can alias into the control band, and scales the integral and derivative terms. The execution model decides whether the intended period is actually delivered. Good practice is to bracket $T_s$ using process dynamics and practical limits, choose a harmonic period, make the task period and the block's sample time identical, filter noise at the right place, and verify real timing on the running controller. Because platform features and block behaviors differ by vendor and version, confirm the timing documentation for the specific controller and library in use, and re-tune whenever the sample time changes.

**Related Topics**

- Process identification and FOPDT modeling from step tests
- Lambda (IMC) and SIMC tuning rules
- Derivative filtering and measurement noise handling
- Anti-windup and bumpless transfer
- Cascade, ratio, and feedforward control design
- Periodic tasks, interrupts, and task priority configuration
- I/O update rates, network scheduling, and time-stamped inputs
- Dead-time compensation and Smith predictor
- Control loop performance monitoring and diagnostics
- Custom PID function block design with double-precision arithmetic