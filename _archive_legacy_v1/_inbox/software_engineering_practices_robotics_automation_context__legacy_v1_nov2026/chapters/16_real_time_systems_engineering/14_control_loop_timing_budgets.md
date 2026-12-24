## Control Loop Timing Budgets


### Overview and Motivation

A digital control loop is a repeating pipeline: **sense, estimate, compute, actuate**. Its stability and performance depend on when each stage happens, not only on what it computes. A **timing budget** is an explicit allocation of the available time (the period, the deadline, and the tolerable sensor-to-actuator delay) across every stage of that pipeline, with a measured worst case and a remaining margin for each stage.

Timing budgets matter because:

- **Delay consumes stability margin.** Every microsecond between measuring the plant and acting on it adds phase lag at the loop's crossover frequency.
- **Jitter degrades estimation.** Velocity estimates, integral terms, and derivative terms assume a known sample interval. Variation in that interval becomes measurement error.
- **Overruns cascade.** A cycle that exceeds its period delays the next release, and downstream consumers see stale or bursty data.
- **Budgets make integration tractable.** When perception, planning, communication, and control teams each own a slice of the timeline, a written budget turns "it feels slow" into a testable requirement.

**Key Points**

- Two related but distinct budgets exist: the **period/deadline budget** (the work must finish within the cycle) and the **latency budget** (the total delay from physical event to physical response, which sets phase lag).
- A constant, known delay can be compensated in controller design. Variable delay (jitter) cannot be compensated the same way, so reducing jitter is often worth more than reducing mean latency.
- Percentiles of individual stages do not add up to the percentile of the total. Hard limits require worst-case reasoning or direct end-to-end measurement.
- All numbers in this reference marked "illustrative" are examples for method demonstration, not measurements of any specific system. Real budgets must come from measurement on the deployed hardware, kernel, and load.

### Terminology and Timing Quantities

| Quantity | Symbol | Definition |
| --- | --- | --- |
| Period | $T$ | Nominal time between successive releases of the control task |
| Release time | $r_k$ | Nominal start of cycle $k$, equal to $r_0 + kT$ |
| Relative deadline | $D$ | Maximum allowed time from release to completion of the cycle's work, with $D \le T$ for the common implicit or constrained case |
| Release lateness (wake-up latency) | $\ell_k$ | Actual start of execution minus $r_k$ |
| Execution time | $c_k$ | CPU time consumed by the cycle's work |
| Worst-case execution time (WCET) | $C$ | An upper bound on $c_k$ for the task on the target platform |
| Response time | $R$ | Time from release to completion, including preemption and blocking |
| Sensor-to-actuator latency | $L$ | Time from the physical measurement instant to the moment the actuator command takes effect |
| Jitter | $J$ | Variation of a timing quantity, for example $J = L_{max} - L_{min}$ |
| Utilization | $U$ | Fraction of processor time consumed, $U = \sum C_i / T_i$ |
| Slack (margin) | $M$ | Budgeted time minus worst-case used time |
| Data age | — | Time elapsed between a measurement and its use in a decision |

### Control Theory Foundations: Why Timing Consumes Stability Margin

#### Delay as phase lag

A pure time delay $\tau$ has transfer function $e^{-s\tau}$. Its magnitude is 1 at all frequencies and its phase is $-\omega\tau$ radians. With a delay in the loop, the open-loop transfer function becomes:

$$L(s) = C(s)\,P(s)\,e^{-s\tau}$$

Here $C(s)$ is the controller and $P(s)$ is the plant. At frequency $f$ (in Hz) the added phase lag in degrees is:

$$\Delta\phi = 360\, f\, \tau$$

Because the delay does not change the gain, it lowers phase margin without moving the gain crossover frequency $\omega_c$. The **phase margin** (PM) is the extra phase lag at $\omega_c$ that the loop tolerates before becoming unstable. The largest constant delay the loop tolerates is the **delay margin**:

$$\tau_m = \frac{\mathrm{PM}}{\omega_c}$$

with PM in radians and $\omega_c$ in rad/s. If the loop has several gain crossovers, take the minimum of this ratio over all of them. The formula gives the margin against a constant delay only. Time-varying delay can behave worse than a constant delay of the same size, and the delay margin alone does not certify stability under jitter [Inference from the delay-systems literature; analyze jitter explicitly with simulation or time-varying-delay methods].

#### The zero-order hold contributes half a period

A digital controller holds each output constant for one period. The zero-order hold (ZOH) has transfer function $\frac{1-e^{-sT}}{s}$. Evaluated at $s = j\omega$:

$$\frac{1-e^{-j\omega T}}{j\omega} = T\, e^{-j\omega T/2}\, \frac{\sin(\omega T/2)}{\omega T/2}$$

The phase is exactly $-\omega T/2$, which is equivalent to a delay of $T/2$, and the magnitude is nearly flat well below the sampling frequency. Sampling therefore costs about half a period of delay even in an ideal implementation with zero computation time. This is why slow loops lose phase margin regardless of code quality.

#### Total delay in the loop

$$\tau_{tot} = \frac{T}{2} + \tau_{sense} + \tau_{host} + \tau_{act}$$

Here $\tau_{sense}$ covers sensor conversion and transport to the controller, $\tau_{host}$ is the host-side response from release to output write, and $\tau_{act}$ covers transport to and latching by the actuator interface. The controller must be designed, and its margins checked, with $\tau_{tot}$ included, not with an idealized delay-free plant.

#### Discrete-time model with delay

For a plant $\dot{x} = Ax + Bu(t-\tau)$ with a piecewise-constant input $u_k$ held over $[kT, (k+1)T)$ and a delay $0 \le \tau \le T$, the exact sampled model is:

$$x_{k+1} = \Phi\, x_k + \Gamma_1\, u_{k-1} + \Gamma_0\, u_k$$

with

$$\Phi = e^{AT}, \qquad
\Gamma_0 = \int_0^{T-\tau} e^{Ar}\,dr\,B, \qquad
\Gamma_1 = e^{A(T-\tau)} \int_0^{\tau} e^{Ar}\,dr\,B$$

For a delay of $d$ whole samples, augment the state with past inputs: $\xi_k = [x_k;\ u_{k-1};\ \dots;\ u_{k-d}]$. Designing the controller on the augmented model accounts for the delay. This works only if the delay is constant and known, which is why deterministic timing matters more than minimal timing.

#### Jitter effects

- **Velocity estimation:** a two-point difference $v \approx \Delta\theta / T$ assumes the interval is exactly $T$. If the true interval is $T+\delta$, the relative error is:

$$\varepsilon_v \approx \frac{\delta}{T}$$

With $T = 1$ ms and $\delta = 20$ µs, the velocity error is about 2%. Use hardware-latched sensor timestamps or measured intervals in derivative and integral terms where the sensor or drive provides them.

- **Time-varying gain:** an integrator with a fixed $T_i$ gain and a varying actual interval changes its effective gain cycle to cycle.
- **Actuation ripple:** a variable output instant produces an unequal hold duration, adding disturbance at the jitter frequency.

Tools from the research literature for evaluating control performance under timing variation include Jitterbug and TrueTime, both developed at Lund University [Verify current availability and maintenance status].

#### Choosing the period

A commonly cited guideline is to sample at 10 to 30 times the closed-loop bandwidth [Heuristic; the right ratio depends on plant dynamics, noise, and performance targets]. The trade-off:

- A shorter $T$ reduces the ZOH delay $T/2$ and improves disturbance rejection.
- A shorter $T$ leaves less room for computation, communication, and interference, and raises the utilization $C/T$.

Illustrative typical rates for robotics (they vary widely by system): motor current loops 10 to 50 kHz (usually in the drive's MCU or FPGA, not the host OS), joint velocity and torque loops 1 to 10 kHz, legged balance and whole-body control 200 to 1000 Hz, mobile-base velocity loops 50 to 200 Hz, visual servoing at the camera frame rate (30 to 120 Hz), planners 10 to 50 Hz.

### Anatomy of a Control Cycle

The chain below shows the end-to-end path for an illustrative 1 kHz joint loop where an external drive reports position over a fieldbus and the host computes the torque command. The figures are illustrative budgets.

```mermaid
flowchart LR
    A["Physical event (encoder motion)"] --> B["Drive: sample and latch (50 us)"]
    B --> C["Fieldbus upstream (100 us)"]
    C --> D["Host: release lateness (50 us)"]
    D --> E["Host: read, estimate, control, limits, write (360 us)"]
    E --> F["Fieldbus downstream (100 us)"]
    F --> G["Drive: latch and apply (50 us)"]
    G --> H["Actuator response (plant dynamics)"]
```

Two budgets are visible in this chain:

- **Host-side period budget:** release lateness plus processing, 410 µs here, which must fit in the 1000 µs period with margin.
- **End-to-end latency budget:** 710 µs of pure transport and processing delay, plus the $T/2 = 500$ µs ZOH contribution, which together determine the phase lag the controller experiences.

### Deriving the Budget

**Step 1: Extract requirements from the control design.** From the loop shaping or simulation, record the crossover frequency $f_c$, the required residual phase margin, and the delay margin $\tau_m$. Record the disturbance-rejection and noise requirements that fix the minimum sample rate.

**Step 2: Fix the period.** Choose $T$ from the bandwidth guideline, hardware limits (fieldbus cycle time, sensor rate), and available CPU time.

**Step 3: Enumerate the chain.** List every stage between physical event and physical effect, including the ones outside your code (sensor exposure or conversion, drive latching, bus transport, middleware).

**Step 4: Allocate top-down, verify bottom-up.** Split the allowed total delay $\tau_{tot} \le \tau_{allowed}$ across stages according to how controllable each stage is. Then measure each stage's worst case and compare. Iterate until the measured sum fits the allocation with margin.

**Step 5: Convert the result into a stability check.** Compute the worst-case phase lag $360 f_c \tau_{tot}$ and the residual phase margin. Simulate with the jitter range, not only the mean.

**Step 6: Enforce and monitor.** Instrument deadline misses, release lateness, and execution time in production, and re-run the budget after any kernel, firmware, hardware, or workload change.

#### Worked example

Take a loop designed in continuous time with crossover $f_c = 30$ Hz and $\mathrm{PM} = 50^\circ$ (delay-free), sampled at $T = 1$ ms.

Delay margin:

$$\tau_m = \frac{50\pi/180}{2\pi \cdot 30} \approx 4.63\ \text{ms}$$

Worst-case pure delay (illustrative stage values from the chain above):

| Contribution | Worst case |
| --- | --- |
| ZOH effect, $T/2$ | 500 µs |
| Drive sample and upstream bus | 150 µs |
| Host release lateness plus processing | 410 µs |
| Downstream bus and drive apply | 150 µs |
| **Total** $\tau_{wc}$ | **1210 µs** |

Phase lag at crossover: $360 \times 30 \times 0.00121 \approx 13.1^\circ$. Residual phase margin is about $36.9^\circ$. The delay consumes about 26% of the delay margin. If the host-side response varies between 200 µs and 410 µs, the delay varies by 210 µs, which shifts the phase by about $2.3^\circ$ at crossover.

**Example**

```python
import math


def delay_margin_s(pm_deg: float, crossover_hz: float) -> float:
    return math.radians(pm_deg) / (2.0 * math.pi * crossover_hz)


def phase_lag_deg(delay_s: float, freq_hz: float) -> float:
    return 360.0 * freq_hz * delay_s


fc_hz, pm_deg, period_s = 30.0, 50.0, 1e-3

stages_us = {
    "zoh_half_period": period_s / 2 * 1e6,
    "drive_sample_and_bus_up": 150.0,
    "host_worst_case": 410.0,
    "bus_down_and_drive_apply": 150.0,
}
host_best_us = 200.0

tau_wc = sum(stages_us.values()) * 1e-6
jitter_s = (stages_us["host_worst_case"] - host_best_us) * 1e-6
tau_m = delay_margin_s(pm_deg, fc_hz)
lag = phase_lag_deg(tau_wc, fc_hz)

print(f"delay margin                   : {tau_m * 1e3:.2f} ms")
print(f"worst-case total delay         : {tau_wc * 1e3:.2f} ms ({tau_wc / tau_m * 100:.1f}% of margin)")
print(f"phase lag at crossover         : {lag:.1f} deg")
print(f"residual phase margin          : {pm_deg - lag:.1f} deg")
print(f"jitter-induced phase variation : {phase_lag_deg(jitter_s, fc_hz):.2f} deg")
```

**Output**

```text
delay margin                   : 4.63 ms
worst-case total delay         : 1.21 ms (26.1% of margin)
phase lag at crossover         : 13.1 deg
residual phase margin          : 36.9 deg
jitter-induced phase variation : 2.27 deg
```

The calculation assumes the gain crossover does not move when delay is added and that the ZOH magnitude is approximately flat at $f_c$. Both are reasonable when $f_c$ is far below the sampling frequency. Verify by simulating the sampled-data loop with the delay included.

### Allocating the Host-Side Period Budget

The following figure divides the 1 ms period among the host-side stages.

(svg_diagram) Illustrative host-side budget for one 1 ms cycle.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 290" width="780" height="290" role="img" aria-label="Host-side period budget for a 1 kHz loop (svg_diagram)">
<title>Host-Side Period Budget for a 1 kHz Loop (svg_diagram)</title>
<rect width="780" height="290" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Host-Side Period Budget for a 1 kHz Loop (svg_diagram)</text>
<rect x="30" y="60" width="35" height="60" fill="#f4cccc" stroke="#a94442" />
<text x="47.5" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">W</text>
<rect x="65" y="60" width="70" height="60" fill="#cfe2ff" stroke="#3b6fb6" />
<text x="100" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">I</text>
<rect x="135" y="60" width="21" height="60" fill="#d9d2e9" stroke="#674ea7" />
<text x="145.5" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">P</text>
<rect x="156" y="60" width="105" height="60" fill="#c9edc9" stroke="#2f8a2f" />
<text x="208.5" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">C</text>
<rect x="261" y="60" width="21" height="60" fill="#fff3cd" stroke="#b58900" />
<text x="271.5" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">S</text>
<rect x="282" y="60" width="35" height="60" fill="#fce5cd" stroke="#b45f06" />
<text x="299.5" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">O</text>
<rect x="317" y="60" width="413" height="60" fill="#eeeeee" stroke="#777777" stroke-dasharray="6 4" />
<text x="523.5" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#333333">Unallocated slack: 590 µs</text>
<line x1="30" y1="135" x2="730" y2="135" stroke="#333333" />
<line x1="30" y1="130" x2="30" y2="140" stroke="#333333" />
<line x1="317" y1="130" x2="317" y2="140" stroke="#333333" />
<line x1="730" y1="130" x2="730" y2="140" stroke="#333333" />
<text x="30" y="155" text-anchor="start" font-family="sans-serif" font-size="11" fill="#333333">0 µs (nominal release)</text>
<text x="317" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">410 µs (budgeted work ends)</text>
<text x="730" y="155" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">1000 µs (next release)</text>

<text x="30" y="190" font-family="sans-serif" font-size="12" fill="`#111111`">W Release lateness (timer wake-up): 50 µs</text>

<text x="30" y="208" font-family="sans-serif" font-size="12" fill="`#111111`">I Input read and validation: 100 µs</text>

<text x="30" y="226" font-family="sans-serif" font-size="12" fill="`#111111`">P Estimation and filtering: 30 µs</text>

<text x="400" y="190" font-family="sans-serif" font-size="12" fill="`#111111`">C Control law: 150 µs</text>

<text x="400" y="208" font-family="sans-serif" font-size="12" fill="`#111111`">S Safety limits and watchdog kick: 30 µs</text>

<text x="400" y="226" font-family="sans-serif" font-size="12" fill="`#111111`">O Output write and send trigger: 50 µs</text>

<text x="30" y="256" font-family="sans-serif" font-size="12" fill="`#333333`">Slack is reserved for growth, interference from other tasks, and recovery after an overrun.</text>

<text x="30" y="274" font-family="sans-serif" font-size="11" fill="`#555555`">Illustrative values, not measurements. Segment widths are drawn to scale at 0.7 px per µs.</text>

</svg>

#### Budget table with measured evidence

A budget is only useful when each stage has a measured worst case beside its allocation. A template with illustrative values (microseconds):

| Stage | Nominal | p99.99 | Observed max | Budget | Margin |
| --- | --- | --- | --- | --- | --- |
| Release lateness | 8 | 25 | 41 | 50 | 9 |
| Input read and validation | 40 | 70 | 88 | 100 | 12 |
| Estimation and filtering | 12 | 20 | 26 | 30 | 4 |
| Control law | 90 | 120 | 139 | 150 | 11 |
| Safety limits and watchdog | 10 | 18 | 22 | 30 | 8 |
| Output write and send trigger | 20 | 35 | 44 | 50 | 6 |
| **Sum** | 180 | 288 | 360 | 410 | 50 |

Reading the table:

- The **Observed max** column sums to 360 µs, which is below the 410 µs budget. This sum is a conservative bound only if each maximum was measured under worst-case load.
- The **p99.99** column must not be summed to obtain the p99.99 of the total. Percentiles of individual stages do not add. It is included to show tail shape per stage.
- The smallest margins (here, estimation and output) are the stages most likely to break the budget when the code changes.

### Timing Patterns: Output When Ready vs Fixed Offset

Two output-timing patterns are common:

- **Output when ready:** the task writes its output as soon as the computation finishes. Mean latency is lowest, but the delay varies from cycle to cycle by the host response jitter.
- **Fixed-offset output (a form of Logical Execution Time, LET):** the task reads inputs at the release and publishes the output at a fixed offset $L_{fix}$ after the release, chosen at or above the worst-case response. The delay is constant, which allows the controller design to include it exactly. The cost is higher mean latency, equal to $L_{fix}$ minus the mean response. The LET concept was formalized in the Giotto language for embedded control [Verify bibliographic details before citing].

```mermaid
sequenceDiagram
    participant TM as Periodic timer
    participant CT as Control task
    participant BUS as Fieldbus or actuator interface
    TM->>CT: Release at kT
    CT->>BUS: Read latest inputs
    CT->>CT: Compute u[k]
    alt Output when ready (variable delay)
        CT->>BUS: Write u[k] at kT + L (L varies each cycle)
    else Fixed-offset output (constant delay)
        CT->>CT: Wait until kT + L_fix
        CT->>BUS: Write u[k] at kT + L_fix
    end
```

With the worked example's numbers, fixed-offset output at $L_{fix} = 410$ µs gives the same worst-case delay as output-when-ready (1210 µs) but zero host-side jitter. Mean delay rises to the worst case. The right choice depends on whether the loop tolerates the larger mean delay better than it tolerates the jitter.

**Waiting until the output instant.** Use an absolute-time sleep to $kT + L_{fix}$ (for example `clock_nanosleep` with `TIMER_ABSTIME` on `CLOCK_MONOTONIC`), or a hardware mechanism that latches outputs at a synchronized instant. EtherCAT Distributed Clocks, for example, let slaves apply outputs at a common synchronized SYNC0 event, which removes bus-transport jitter from the actuation instant. Check the master and slave documentation for configuration details.

### Schedulability and Response-Time Analysis

A **fixed-priority preemptive scheduler** always runs the highest-priority ready task. On Linux, the `SCHED_FIFO` real-time policy provides this behavior: a task runs until it blocks, yields, or is preempted by a higher-priority real-time task, and it is not time-sliced. **Rate-monotonic** assignment gives higher priority to tasks with shorter periods.

#### Utilization tests

For $n$ independent periodic tasks with implicit deadlines under rate-monotonic priorities, the Liu and Layland sufficient bound is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

For $n = 3$ the bound is about 0.780. As $n$ grows it approaches $\ln 2 \approx 0.693$. The test is sufficient but not necessary: a task set above the bound may still be schedulable. Under earliest-deadline-first scheduling, $U \le 1$ is sufficient and necessary for implicit-deadline tasks on one processor.

#### Exact response-time analysis

For task $i$ under fixed priorities, with blocking $B_i$ and higher-priority set $hp(i)$:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i + J_j}{T_j} \right\rceil C_j$$

Here $J_j$ is the release jitter of task $j$. Solve by fixed-point iteration from $R_i^{(0)} = C_i + B_i$ until the value stops changing. The task meets its deadline if $R_i + J_i \le D_i$.

**Example**

Three tasks on one isolated core, illustrative values in µs, rate-monotonic priorities:

| Task | Role | $T$ | $C$ |
| --- | --- | --- | --- |
| A | Inner loop | 500 | 100 |
| B | Main control | 1000 | 250 |
| C | Planner interface | 10000 | 1500 |

Utilization is $0.20 + 0.25 + 0.15 = 0.60$, below the three-task bound of 0.780.

- Task A: no higher-priority tasks, so $R_A = 100$.
- Task B: start at 250, then $250 + \lceil 250/500 \rceil \cdot 100 = 350$, then $250 + \lceil 350/500 \rceil \cdot 100 = 350$. Converged: $R_B = 350$.
- Task C: iterate $1500 \to 2300 \to 2750 \to 2850 \to 2850$. Converged: $R_C = 2850 \le 10000$.

Add blocking: if task C holds a mutex shared with task B for at most 40 µs and the mutex uses priority inheritance, then $B_B = 40$ and $R_B = 250 + 40 + \lceil R_B/500 \rceil \cdot 100$ converges to 390 µs. Without priority inheritance, blocking can grow unbounded through priority inversion, so mutexes shared between priorities should use the priority-inheritance protocol (`PTHREAD_PRIO_INHERIT` on POSIX).

Limits of the model: it assumes independent periodic tasks, known WCETs, and negligible operating-system overhead. Real systems need context-switch costs, timer-interrupt and other kernel activity, cache-related preemption delay, and interference from other cores added to $C$ or as separate terms.

### WCET, Percentiles, and Combining Stage Latencies

#### Obtaining a worst-case execution time

- **Static analysis** derives a bound from the code and a processor model. It offers strong guarantees but is difficult on modern out-of-order, multicore processors with shared caches, and tool support depends on the processor [Well-established difficulty; see the WCET survey in the references].
- **Measurement-based analysis** records execution times under stress and takes the high-water mark plus a margin. It is practical but cannot prove that the true maximum was observed.
- **Hybrid approaches** combine measured block-level times with structural analysis.

Practical measurement guidance:

- Measure under worst-case interference: all cores loaded, memory bandwidth stressed, and the I/O paths active.
- Exercise worst-case data and control-flow paths deliberately (saturation, mode switches, fault handling), not only nominal operation.
- Keep a margin above the observed maximum. Margins of 20 to 50% are often used [Heuristic; project-specific].
- Record the tail distribution, not only the mean and maximum.

#### Combining stages

- The **sum of worst cases** is a safe bound when each stage's worst case is valid. It is pessimistic if the maxima cannot occur in the same cycle.
- **Independence is often false.** A shared cause, such as a firmware interruption, thermal throttling, or a cache flush, can raise several stages in the same cycle [Inference; verify on the target].
- **Do not add percentiles.** The p99 of a sum is not the sum of p99 values.
- **Measure the end-to-end distribution directly** (see the loopback test below), and use stage-level numbers to locate where time goes.

#### How much testing shows a miss rate

If a test of $n$ cycles observes zero misses, the approximate 95% upper confidence bound on the per-cycle miss probability is given by the rule of three:

$$p_{95\%} \approx \frac{3}{n}$$

One hour at 1 kHz is $3.6 \times 10^6$ cycles, so the bound is about $8.3 \times 10^{-7}$. A requirement of one miss per $10^9$ cycles corresponds to one miss every $1/(10^{-9} \times 1000) = 10^6$ seconds, about 11.6 days at 1 kHz, so hours of testing cannot demonstrate it. Such requirements need analysis, worst-case design, and long-duration soak tests together.

### Multi-Rate and Cascaded Loops

Robot controllers commonly nest loops: a fast inner loop (current or torque), a middle loop (velocity), and a slower outer loop (position or task-space). Timing considerations:

- **Bandwidth separation:** a common guideline is to make each inner loop several times faster than the loop around it (roughly 3 to 10 times) [Heuristic], so the outer loop sees the inner loop as nearly ideal.
- **Integer rate ratios:** choose periods with integer ratios so releases align. Non-integer ratios cause beating and irregular data age.
- **Setpoint hold:** an inner loop that receives setpoints from a slower outer loop holds the latest setpoint. The outer loop's command reaches the plant up to one outer period plus the inner-loop latency late. Include this in the outer loop's delay budget.
- **Phase alignment:** trigger loops from a common time base, or offset them deliberately, so a fast loop does not repeatedly collide with a slow loop's heavy computation.
- **Handoff mechanism:** pass data between rates with wait-free or lock-free structures (single-producer single-consumer ring buffers, triple buffers) so a slow task cannot block a fast one.

For a cause-effect chain of $n$ periodic stages that communicate by sampling the latest available data, a conservative upper bound on worst-case end-to-end latency (from an input event to the output it influences) is:

$$L_{chain} \le \sum_{i=1}^{n} \left( T_i + R_i \right)$$

Each stage may wait up to one period to pick up the data and then takes up to its response time. Tighter analyses exist for specific communication semantics, and the appropriate definition (reaction time versus data age) depends on the requirement [Conservative bound; consult the end-to-end timing analysis literature for refinements].

### Distributed Chains: Fieldbus, Middleware, and ROS 2

#### Fieldbus transport time

Serialization time on a link of rate $R_b$ for a frame of $N$ bytes is:

$$t_{tx} = \frac{8N}{R_b}$$

A 1000-byte frame on 100 Mbit/s Ethernet takes $8000 / 10^8 = 80$ µs. Devices in a daisy chain add forwarding delay, on the order of microseconds per device for hardware-forwarding fieldbuses [Unverified for specific hardware; use the device datasheet]. For a sequential exchange-then-compute pattern, the cycle time must satisfy approximately:

$$T \ge t_{round\text{-}trip} + C_{host} + t_{margin}$$

Pipelined designs overlap the bus exchange of one cycle with the computation of the next, shortening the required period at the cost of an additional period of latency.

#### Clock alignment across nodes

Cross-node latency budgets need synchronized clocks. The **Precision Time Protocol** (IEEE 1588) synchronizes clocks over Ethernet, typically using hardware timestamping in the network interface to reach sub-microsecond agreement. Use synchronized wall-clock time for cross-node timestamps and a monotonic clock for local intervals and period control, because a synchronized clock can be stepped or slewed.

#### Middleware and ROS 2

Publish/subscribe middleware adds serialization, copies, transport, and executor scheduling to the chain, and these are generally not deterministic in the worst case [Common practice; verify for your RMW implementation and transport]. Guidelines:

- Keep the innermost hard-deadline loop in a dedicated real-time thread, with preallocated memory and non-blocking interfaces, outside general-purpose executors.
- Use intra-process or shared-memory transports where the middleware supports them, and measure the resulting latency instead of assuming it.
- In `ros2_control`, the controller manager runs a periodic `read()`, `update()`, `write()` cycle at a configured `update_rate`. Budget the hardware interface's `read` and `write` and each controller's `update` as separate stages. Recent releases can apply real-time scheduling to the control thread; parameter names and availability are version-dependent [Unverified for specific releases].
- Compare message header timestamps with the receive time to measure data age at each subscriber.

### Measuring and Enforcing Budgets

#### An instrumented periodic loop

The following C++ loop records release lateness and execution time for each cycle into preallocated storage, counts deadline overruns, and resynchronizes by skipping missed releases instead of running a burst of catch-up cycles. It uses an absolute-time sleep to avoid drift.

**Example**

```cpp
// loop_timing.cpp
// Build: g++ -O2 -std=c++17 -pthread loop_timing.cpp -o loop_timing
// Run:   sudo ./loop_timing   (or grant RT priority and memlock limits)
#include <pthread.h>
#include <sched.h>
#include <sys/mman.h>
#include <time.h>

#include <algorithm>
#include <array>
#include <cerrno>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>

namespace {

constexpr int64_t kNsPerSec    = 1'000'000'000LL;
constexpr int64_t kPeriodNs    = 1'000'000;   // T = 1 ms
constexpr int64_t kDeadlineNs  = 800'000;     // D: work must finish within 800 us of release
constexpr int64_t kWakeBudget  = 50'000;      // budget for release lateness
constexpr int64_t kExecBudget  = 360'000;     // budget for read + compute + write
constexpr size_t  kSamples     = 600'000;     // 10 minutes at 1 kHz
constexpr int     kCpu         = 2;           // CPU reserved for the loop
constexpr int     kPrio        = 80;          // SCHED_FIFO priority

struct Stats {
    std::array<int32_t, kSamples> wake_ns;    // actual start minus nominal release
    std::array<int32_t, kSamples> exec_ns;    // duration of the cycle's work
    size_t   n = 0;
    uint32_t overruns = 0;                    // finished after the deadline
    uint32_t skipped_cycles = 0;              // releases dropped by resynchronization
};

Stats g;                                      // static storage, no allocation in the loop

[[noreturn]] void die(const char* what, int err) {
    std::fprintf(stderr, "%s: %s\n", what, std::strerror(err));
    std::exit(EXIT_FAILURE);
}

inline int64_t now_ns() {
    timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return static_cast<int64_t>(t.tv_sec) * kNsPerSec + t.tv_nsec;
}

inline timespec to_ts(int64_t ns) {
    timespec t;
    t.tv_sec  = static_cast<time_t>(ns / kNsPerSec);
    t.tv_nsec = static_cast<long>(ns % kNsPerSec);
    return t;
}

inline void control_step() {
    // read inputs -> estimate -> compute -> apply limits -> write outputs
}

int32_t pct(const std::array<int32_t, kSamples>& v, size_t n, double p) {
    size_t idx = static_cast<size_t>(p / 100.0 * static_cast<double>(n));
    if (idx >= n) idx = n - 1;
    return v[idx];
}

}  // namespace

int main() {
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) die("mlockall", errno);

    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(kCpu, &set);
    if (int rc = pthread_setaffinity_np(pthread_self(), sizeof(set), &set)) die("setaffinity", rc);

    sched_param sp{};
    sp.sched_priority = kPrio;
    if (int rc = pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp)) die("setschedparam", rc);

    std::memset(&g, 0, sizeof(g));            // pre-fault all statistics pages after locking

    int64_t next_ns = now_ns() + kPeriodNs;   // first release

    for (size_t i = 0; i < kSamples; ++i) {
        const timespec rel = to_ts(next_ns);
        int rc;
        do {
            rc = clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &rel, nullptr);
        } while (rc == EINTR);

        const int64_t t0 = now_ns();
        g.wake_ns[i] = static_cast<int32_t>(t0 - next_ns);

        control_step();

        const int64_t t1 = now_ns();
        g.exec_ns[i] = static_cast<int32_t>(t1 - t0);
        if (t1 - next_ns > kDeadlineNs) ++g.overruns;
        g.n = i + 1;

        next_ns += kPeriodNs;
        if (t1 >= next_ns) {                  // missed at least one release: skip, do not burst
            const int64_t skipped = (t1 - next_ns) / kPeriodNs + 1;
            next_ns += skipped * kPeriodNs;
            g.skipped_cycles += static_cast<uint32_t>(skipped);
        }
    }

    // Reporting happens after the loop, outside the real-time path.
    std::sort(g.wake_ns.begin(), g.wake_ns.begin() + g.n);
    std::sort(g.exec_ns.begin(), g.exec_ns.begin() + g.n);

    std::printf("wake  p50 %d  p99 %d  p99.99 %d  max %d ns (budget %lld)\n",
                pct(g.wake_ns, g.n, 50.0), pct(g.wake_ns, g.n, 99.0),
                pct(g.wake_ns, g.n, 99.99), g.wake_ns[g.n - 1],
                static_cast<long long>(kWakeBudget));
    std::printf("exec  p50 %d  p99 %d  p99.99 %d  max %d ns (budget %lld)\n",
                pct(g.exec_ns, g.n, 50.0), pct(g.exec_ns, g.n, 99.0),
                pct(g.exec_ns, g.n, 99.99), g.exec_ns[g.n - 1],
                static_cast<long long>(kExecBudget));
    std::printf("overruns %u  skipped cycles %u\n", g.overruns, g.skipped_cycles);
    return 0;
}
```

**Output**

The program prints percentile and maximum values in nanoseconds for release lateness and execution time, followed by overrun and skipped-cycle counts. Compare each maximum with its budget. A run that meets the budget shows both maxima below the printed budgets and zero overruns. Values depend entirely on the platform and load, so results must come from the target system, ideally under the stress conditions described in the measurement table.

#### Kernel-enforced budgets with SCHED_DEADLINE

Linux offers the `SCHED_DEADLINE` policy, an earliest-deadline-first scheduler with a constant-bandwidth server. A task declares a `runtime`, a `deadline`, and a `period` (in nanoseconds, with runtime ≤ deadline ≤ period). The kernel performs admission control and throttles a task that exceeds its declared runtime until its next period, which makes an overrun visible instead of letting it steal time from other tasks.

```c
#define _GNU_SOURCE
#include <sched.h>
#include <stdint.h>
#include <sys/syscall.h>
#include <unistd.h>

struct sched_attr_local {
    uint32_t size;
    uint32_t sched_policy;
    uint64_t sched_flags;
    int32_t  sched_nice;
    uint32_t sched_priority;
    uint64_t sched_runtime;
    uint64_t sched_deadline;
    uint64_t sched_period;
};

#ifndef SCHED_DEADLINE
#define SCHED_DEADLINE 6
#endif

int set_deadline_policy(void) {
    struct sched_attr_local a = {0};
    a.size           = sizeof(a);
    a.sched_policy   = SCHED_DEADLINE;
    a.sched_runtime  = 400000;    /* 400 us of CPU per period */
    a.sched_deadline = 800000;    /* must finish within 800 us of release */
    a.sched_period   = 1000000;   /* 1 ms */
    return (int)syscall(SYS_sched_setattr, 0, &a, 0);
}
/* Each job ends with sched_yield(), which gives up the remaining runtime until the next period. */
```

Points to verify against the scheduler documentation for your kernel version: tasks in the deadline class take precedence over `SCHED_FIFO` tasks, admission control assumes a scheduling domain that can be constrained by `sched_rt_runtime_us`, and restricting a deadline task's CPU affinity interacts with admission control and typically requires cpuset partitions [Version-dependent; consult the kernel's sched-deadline documentation].

#### Measurement tools

| Goal | Tool and command |
| --- | --- |
| Timer wake-up latency under load | `cyclictest -m -n -p 80 -i 1000 -a 2 -t 1 -D 10m` |
| OS noise and timer latency with source attribution | `rtla timerlat top -c 2 -d 10m`, `rtla osnoise top -c 2 -d 10m` (options vary by version) |
| Scheduling and migration events | `perf sched record`, `perf stat -e cpu-migrations,context-switches -p <PID>` |
| Stage-level timeline | `trace-cmd` or `ftrace` with markers written to `trace_marker` at stage boundaries (diagnostics only, since the write is a system call) |
| Background stress | `stress-ng --cpu 4 --vm 2 --taskset 4-7 --timeout 10m` |
| Independent end-to-end verification | GPIO toggles or a hardware loopback timed with an oscilloscope or logic analyzer |

The **hardware loopback test** is the most trustworthy end-to-end measurement. Apply a step or edge at the sensor input, observe the actuator output on an oscilloscope, and record the delay over many repetitions to build a latency histogram. Software timestamps taken inside the loop cannot see delays in sensor conversion, bus transport, or actuator latching, and they share clock and scheduling errors with the code being measured.

Run all measurements with the system in its worst realistic state: full CPU and memory load on the other cores, network and storage activity, thermal steady state, and the same power and frequency settings as deployment. Repeat them after any kernel, firmware, driver, or workload change.

#### Reducing the sources of overrun

Budgets hold only if interference is controlled. The main levers are:

- **CPU isolation:** dedicating cores to the loop by removing them from general scheduling, steering device interrupts and kernel housekeeping elsewhere, and suppressing the periodic scheduler tick.
- **CPU affinity:** pinning each real-time thread to a specific core so it is not migrated and keeps warm cache state.
- **Memory locking and pre-faulting:** `mlockall` plus touching all memory at startup so page faults cannot occur in the loop.
- **Preallocation:** no dynamic allocation, unbounded containers, or blocking I/O in the periodic path.
- **A real-time kernel configuration** (`PREEMPT_RT`, in which most interrupt handlers run as schedulable threads) with priorities chosen so the loop is not starved by, and does not starve, the I/O threads it depends on.
- **Power and firmware settings:** a fixed-performance frequency governor, limited deep idle states, and a review of firmware-level interruptions.

### Overrun and Deadline-Miss Handling

A budget defines what happens on a normal cycle. A robust design also defines what happens when a cycle fails to meet it.

#### Deadline models

- **Hard:** a miss is a system failure, and the design must guarantee no misses.
- **Firm:** a late result is useless and is discarded, but occasional misses are tolerable.
- **Soft:** a late result still has some value, and performance degrades with lateness.
- **Weakly hard:** an $(m, K)$ constraint allows at most $m$ deadline misses in any window of $K$ consecutive cycles. This model, formalized by Bernat, Burns, and Liamosí, matches many control loops that tolerate isolated misses but not bursts [Verify bibliographic details before citing].

#### Recovery policies

| Policy | Behavior | Consideration |
| --- | --- | --- |
| Skip and resynchronize | Drop missed releases and realign to the next period boundary | Avoids a burst of back-to-back cycles that would worsen the overload; used in the loop above |
| Catch-up burst | Run the missed cycles immediately | Usually harmful: it violates the assumed sample interval and increases load |
| Hold last command | Keep applying the previous output | Simple; acceptable for isolated misses in a stable loop |
| Predict or extrapolate | Estimate the missed output from the model | More complex; needs validation |
| Degrade | Lower the rate, gains, or speed | Trades performance for margin |
| Safe stop | After $m$ consecutive misses, transition to a defined safe state | Required where continued operation is hazardous |

#### Watchdogs

- A **software watchdog** on a housekeeping core monitors a heartbeat counter incremented by the control loop and triggers a defined response if the counter stalls.
- **Drive-side communication-loss timeouts** independently bring the actuator to a safe condition if commands stop arriving. Set them relative to the period, for example a small multiple of $T$, balancing tolerance for isolated misses against reaction time [Design choice; set from the safety and stability analysis].

Timing budgets as described here address control performance and stability. They do not replace a functional-safety process (for example, one following IEC 61508 or ISO 13849) for safety-rated functions.

### Common Pitfalls

- **Budgeting only the host:** delays in sensor conversion, bus transport, and actuator latching are part of the loop's delay and are often larger than the host code's.
- **Ignoring the ZOH half period:** the sampling process itself contributes $T/2$ of delay.
- **Checking the mean instead of the tail:** a loop that meets its budget on average and misses once per minute can still fail.
- **Adding percentiles:** summing per-stage p99 values does not produce the p99 of the total.
- **Assuming stages are independent:** shared causes align worst cases across stages.
- **Testing idle:** interference from other cores, interrupts, and I/O appears only under load.
- **Using wall-clock time for control periods:** a synchronized clock can step or slew. Use a monotonic clock for intervals.
- **Using nominal $T$ for derivatives and integrals:** use measured intervals or hardware timestamps when jitter is non-negligible.
- **Catch-up bursts after an overrun:** they distort sample intervals and add load exactly when the system is overloaded.
- **Priority inversion through shared locks:** use priority-inheritance mutexes or lock-free structures across priorities.
- **Budget rot:** a budget verified once and never re-measured degrades silently as code, kernels, firmware, and hardware change. Run timing regression tests on the target hardware.
- **Ignoring the transport layer's own scheduling:** middleware executors, network stacks, and drivers introduce their own delays and priorities.
- **Confusing latency with jitter:** reducing mean latency can leave jitter unchanged, and a design with a larger constant delay can outperform one with a smaller variable delay.

### Design Checklist

1. From the control design, record crossover frequency, required residual phase margin, and delay margin.
2. Choose the period from the bandwidth guideline, hardware limits, and available CPU time.
3. List every stage from physical event to physical effect, including those outside your code.
4. Decide the output-timing pattern: output when ready, or fixed offset.
5. Allocate a budget to each stage, with explicit slack, and compute the worst-case total delay and residual phase margin.
6. Simulate the sampled-data loop with the delay and its jitter range included.
7. Set priorities, affinities, and isolation so the response-time analysis holds, and account for blocking, jitter, and overheads.
8. Measure each stage under worst-case load, record tail statistics, and compare with the budget table.
9. Verify end-to-end latency with an independent hardware loopback measurement.
10. Instrument production code for release lateness, execution time, overruns, and skipped cycles.
11. Define the miss-handling policy, watchdogs, and safe-state behavior.
12. Automate timing regression tests and repeat them after any change to software, kernel, firmware, or hardware.

**Conclusion**

A control loop timing budget converts the abstract requirement "the loop must be fast and predictable enough" into numbers that can be allocated, measured, and enforced. The control-theoretic side sets the total tolerable delay through phase margin and delay margin, with the zero-order hold already consuming half a period. The systems side splits that delay across sensing, transport, scheduling, computation, and actuation, and it shows where jitter, not mean latency, is the real threat. A credible budget rests on worst-case reasoning and tail measurement under load, an independent end-to-end check, a defined response to misses, and continuous re-verification as the system evolves.

**References**

Bibliographic details below are given from general knowledge and were not re-verified against the sources in this session. Confirm titles, authors, years, and venues before formal citation.

- K. J. Åström and B. Wittenmark, *Computer-Controlled Systems: Theory and Design* (sampled-data models with delay, ZOH analysis).
- G. F. Franklin, J. D. Powell, and M. L. Workman, *Digital Control of Dynamic Systems* (sample-rate selection and discrete design).
- A. Cervin, D. Henriksson, B. Lincoln, J. Eker, and K.-E. Årzén, "How Does Control Timing Affect Performance?", *IEEE Control Systems Magazine*, 2003 (effects of latency and jitter on control performance; Jitterbug and TrueTime context).
- C. L. Liu and J. W. Layland, "Scheduling Algorithms for Multiprogramming in a Hard-Real-Time Environment", *Journal of the ACM*, 1973 (rate-monotonic and EDF utilization bounds).
- M. Joseph and P. Pandya, "Finding Response Times in a Real-Time System", *The Computer Journal*, 1986, and N. Audsley et al., "Applying New Scheduling Theory to Static Priority Pre-emptive Scheduling", *Software Engineering Journal*, 1993 (response-time analysis).
- G. C. Buttazzo, *Hard Real-Time Computing Systems* (scheduling, resource sharing, priority inheritance).
- R. Wilhelm et al., "The Worst-Case Execution-Time Problem: Overview of Methods and Survey of Tools", *ACM Transactions on Embedded Computing Systems*, 2008.
- T. A. Henzinger, B. Horowitz, and C. M. Kirsch, "Giotto: A Time-Triggered Language for Embedded Programming", *Proceedings of the IEEE*, 2003 (Logical Execution Time).
- G. Bernat, A. Burns, and A. Liamosí, "Weakly Hard Real-Time Systems", *IEEE Transactions on Computers*, 2001.
- Linux kernel documentation: the scheduler documents for `SCHED_DEADLINE` and real-time group scheduling, and the `sched(7)` and `clock_nanosleep(2)` manual pages, for the kernel version you deploy.
- Vendor documentation for your fieldbus master and slave devices (cycle time, forwarding delay, distributed-clock configuration).

**Related Topics**

- Phase margin, gain margin, and robustness analysis under delay
- Time-varying delay and sampling-jitter stability analysis (Jitterbug, TrueTime)
- Smith predictor and delay-compensating controller design
- Logical Execution Time and time-triggered architectures
- End-to-end latency analysis for cause-effect chains
- Weakly hard real-time systems and (m, K)-firm control
- Fieldbus cycle timing and synchronization (EtherCAT, TSN, CANopen)
- Real-time scheduling on multicore (partitioned vs global, SCHED_DEADLINE admission control)
- Priority inversion, priority inheritance, and lock-free data structures
- ROS 2 executor timing, `ros2_control` timing, and zero-copy transports
- Hardware-in-the-loop and loopback latency testing
- Continuous timing regression testing in CI for embedded targets