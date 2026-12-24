## Control Loops, Scan Cycles, and Timing Domains


### Overview

Every industrial automation system is a set of **periodic and event-driven computations** connected by **communication links**. Each runs at its own rate and is paced by its own clock. Whether a plant is stable, safe and productive depends on how those rates, delays, and clocks interact.

This topic covers three connected ideas:

- **Control loop**: a closed chain of *measure → compute → actuate* that regulates a physical process variable.
- **Scan cycle**: the repeating execution pattern of a PLC or controller (read inputs, execute logic, write outputs, service communications).
- **Timing domain**: a region of the system in which time is governed by one clock and one characteristic update rate, such as a field device, motion bus, controller task, SCADA poll, or enterprise system.

Industrial networks and protocols exist largely to move data between timing domains while keeping latency and jitter inside the budget that each control loop can tolerate.

**Key Points**

- A control loop is only as fast and as stable as its slowest and most variable element, including the network.
- A PLC does not react instantly. Response is quantized by input filtering, network update time, scan time, and output delay.
- Dead time (pure delay) erodes phase margin. The loss is $\Delta\varphi = \omega_c T_d$, so fast loops tolerate far less delay than slow ones.
- Jitter (variation in delay) is often more damaging than constant delay, because a controller's discrete model assumes a fixed sample time.
- Different plant layers run at timescales that span roughly nine orders of magnitude, from microseconds in motion control to hours in enterprise planning.
- Behavior and defaults described here (timeouts, task limits, cycle times) vary by vendor, product, and firmware version. Always verify against the device documentation.

---

### Control Loop Fundamentals

#### Open-Loop vs Closed-Loop Control

| Aspect | Open loop | Closed loop (feedback) |
| --- | --- | --- |
| Uses measurement of output | No | Yes |
| Rejects disturbances | No | Yes (within bandwidth) |
| Stability risk | None from the loop itself | Yes (delay and gain interplay) |
| Typical example | Timed conveyor run | Temperature, flow, pressure, speed, position control |

#### Anatomy of a Closed Control Loop

A feedback loop contains seven functional elements:

1. **Process variable (PV)**: the physical quantity being controlled (temperature, flow, position).
2. **Sensor/transmitter**: converts the PV to an electrical or digital signal.
3. **Input path**: signal conditioning, analog-to-digital conversion, filtering, and the network or backplane transfer to the controller.
4. **Controller**: compares PV to setpoint (SP) and computes the output.
5. **Output path**: network or backplane transfer, digital-to-analog conversion.
6. **Final control element**: valve, drive, heater, or relay.
7. **Process dynamics**: the physical response, characterized by gain, time constants, and dead time.

```mermaid
flowchart LR
    SP["Setpoint (SP)"] --> SUM(("Σ error"))
    SUM --> CTRL["Controller task<br/>(PID / logic)"]
    CTRL --> NO["Output network update"]
    NO --> AO["Output module<br/>(DAC / relay delay)"]
    AO --> ACT["Final control element"]
    ACT --> PROC["Process dynamics<br/>(lag + dead time)"]
    PROC --> PV["Process variable (PV)"]
    PV --> SENS["Sensor / transmitter"]
    SENS --> AI["Input module<br/>(ADC + filter)"]
    AI --> NI["Input network update"]
    NI --> SUM
```

#### Loop Types Found in Industrial Systems

- **Single-loop PID**: one PV, one output (for example, tank level).
- **Cascade control**: an outer (primary) loop sets the setpoint of a faster inner (secondary) loop. A common guideline is to make the inner loop several times faster than the outer loop, for example 3–5×, so the loops do not interact.
- **Feedforward**: the controller acts on a measured disturbance before it affects the PV.
- **Ratio control**: one flow is held proportional to another (blending, combustion air/fuel).
- **Split-range and override/selector control**: one controller drives multiple actuators, or one of several controllers is selected based on constraints.
- **Motion control loops**: nested current (torque), velocity, and position loops. Each outer loop is typically 5–10× slower than the loop it encloses (rule of thumb).
- **Sequential/discrete control**: state machines and interlocks driven by on/off signals. Timing matters here too: interlock reaction time and debounce.
- **Supervisory/advisory control**: setpoints computed periodically (seconds to minutes) by SCADA, MPC, or edge/cloud analytics.

#### Discrete-Time PID

Controllers execute as sampled-data systems. A common positional form of the PID algorithm is:

$$u[k] = K_p\,e[k] + K_i T_s \sum_{j=0}^{k} e[j] + K_d\,\frac{e[k]-e[k-1]}{T_s}$$

where $T_s$ is the **sample time**, $e[k] = SP[k] - PV[k]$, and $K_i = K_p/T_i$, $K_d = K_p T_d$ for the ISA-standard form.

The mathematics assumes $T_s$ is **constant and known**. If the PID runs in a free-running scan whose duration varies, the integral and derivative terms scale incorrectly. The practical remedy is to execute control logic in a **periodic task** with a fixed interval, or to use a PID instruction that measures elapsed time from a hardware clock.

#### Choosing the Sample Time

Rules of thumb (commonly cited in control engineering practice; tune for the specific loop):

- For process loops with dominant time constant $\tau$ or closed-loop rise time $t_r$: $T_s \approx \tau/10$ to $\tau/20$, or $T_s \le t_r/10$.
- For a closed-loop bandwidth $f_{bw}$, sample at 10–20× $f_{bw}$ or faster. The Nyquist limit ($f_s > 2f_{max}$) is a *minimum*, not a design target.
- If a loop has significant dead time $T_d$, sampling much faster than $T_d$ yields diminishing returns.

| Loop type | Typical $T_s$ |
| --- | --- |
| Current/torque loop (servo) | 31.25 µs – 125 µs |
| Velocity loop | 125 µs – 1 ms |
| Position loop | 250 µs – 2 ms |
| Pressure / flow | 50 ms – 500 ms |
| Level | 0.5 s – 2 s |
| Temperature | 1 s – 60 s |

---

### The PLC Scan Cycle

#### Classic Scan Phases

A cyclic controller repeats a fixed sequence:

1. **Input scan (read)**: the state of physical inputs, delivered via the backplane or fieldbus, is copied into an **input image table** (process image of inputs, PII).
2. **Program execution**: user logic executes against the images. Writes go to an **output image table** (process image of outputs, PIQ), not directly to terminals.
3. **Output scan (write)**: the output image is transferred to the output modules.
4. **Housekeeping/communications**: diagnostics, HMI and engineering-tool requests, and acyclic messaging, often allotted a time slice or percentage of the scan.

The image tables give logic a **consistent snapshot**. An input cannot change halfway through a scan and cause two rungs to see different values.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="900" height="300" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">Cyclic PLC Scan (svg_diagram)</text>
<rect x="40" y="70" width="190" height="90" fill="#d6e9ff" stroke="#1f4e8c" stroke-width="2" />
<text x="135" y="100" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">1. Input Scan</text>
<text x="135" y="122" text-anchor="middle" font-size="12" fill="#111111">Physical inputs →</text>
<text x="135" y="140" text-anchor="middle" font-size="12" fill="#111111">input image (PII)</text>
<rect x="250" y="70" width="190" height="90" fill="#dff5df" stroke="#2b7a2b" stroke-width="2" />
<text x="345" y="100" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">2. Program Execution</text>
<text x="345" y="122" text-anchor="middle" font-size="12" fill="#111111">Logic, PID, math,</text>
<text x="345" y="140" text-anchor="middle" font-size="12" fill="#111111">reads PII, writes PIQ</text>
<rect x="460" y="70" width="190" height="90" fill="#ffe8cc" stroke="#b36b00" stroke-width="2" />
<text x="555" y="100" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">3. Output Scan</text>
<text x="555" y="122" text-anchor="middle" font-size="12" fill="#111111">Output image (PIQ) →</text>
<text x="555" y="140" text-anchor="middle" font-size="12" fill="#111111">physical outputs</text>
<rect x="670" y="70" width="190" height="90" fill="#eadcf7" stroke="#6b3fa0" stroke-width="2" />
<text x="765" y="100" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">4. Housekeeping</text>
<text x="765" y="122" text-anchor="middle" font-size="12" fill="#111111">Comms, diagnostics,</text>
<text x="765" y="140" text-anchor="middle" font-size="12" fill="#111111">watchdog reset</text>
<line x1="230" y1="115" x2="248" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr1)" />
<line x1="440" y1="115" x2="458" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr1)" />
<line x1="650" y1="115" x2="668" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr1)" />
<path d="M 765 160 L 765 215 L 135 215 L 135 162" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arr1)" />
<text x="450" y="238" text-anchor="middle" font-size="13" fill="#111111">Scan time T_scan = T_in + T_prog + T_out + T_comm (repeats continuously)</text>
<text x="450" y="262" text-anchor="middle" font-size="12" fill="#111111">Watchdog fault if T_scan exceeds the configured limit</text>
</svg>

#### Scan Time

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{comm}$$

- $T_{prog}$ depends on program size, instruction mix, and data-dependent branches (so it varies from scan to scan).
- $T_{in}$ and $T_{out}$ depend on I/O count, backplane speed, and the number of remote I/O drops.
- $T_{comm}$ is the housekeeping slice. Some platforms enforce a configurable communication time slice or percentage.

Most controllers expose **last, minimum, and maximum scan time** diagnostics. Always review the **maximum**, because worst-case timing governs safety and stability, not the average.

#### Scan Modes in IEC 61131-3 Controllers

IEC 61131-3 defines program execution through **tasks** attached to programs. Typical task types:

| Task type | Trigger | Typical use |
| --- | --- | --- |
| **Cyclic/periodic** | Fixed `INTERVAL` | PID loops, motion, fixed-rate logic |
| **Free-running** | Restart upon completion | Background logic, non-critical |
| **Event/interrupt** | Signal edge, hardware interrupt, bus cycle | High-speed capture, safety reaction |
| **Isochronous/synchronous** | Bus cycle clock | Motion, drive synchronization |

Tasks have **priorities** and may preempt lower-priority tasks. In a periodic task, the work must complete within its interval; otherwise a **task overrun** (watchdog or cycle-time exceeded) occurs.

**Example: IEC 61131-3 Task Configuration**

```pascal
CONFIGURATION Plant
  RESOURCE CPU1 ON PLC
    TASK T_Motion  (INTERVAL := T#1ms,   PRIORITY := 0);
    TASK T_Control (INTERVAL := T#10ms,  PRIORITY := 1);
    TASK T_Slow    (INTERVAL := T#100ms, PRIORITY := 2);

    PROGRAM P_Motion  WITH T_Motion  : MotionProg;
    PROGRAM P_Control WITH T_Control : LoopProg;
    PROGRAM P_Slow    WITH T_Slow    : SupervisoryProg;
  END_RESOURCE
END_CONFIGURATION
```

(Priority numbering convention, with 0 highest or lowest, varies by vendor runtime.)

#### Fixed-Interval PI Controller in Structured Text

```pascal
FUNCTION_BLOCK FB_PI
VAR_INPUT
    SP, PV         : REAL;
    Kp             : REAL;
    Ti             : REAL;   (* integral time, seconds *)
    Ts             : REAL;   (* equals the task INTERVAL, seconds *)
    OutMin, OutMax : REAL;
    Manual         : BOOL;
    ManOut         : REAL;
END_VAR
VAR_OUTPUT
    Out : REAL;
END_VAR
VAR
    Integral : REAL;
    Err      : REAL;
    Unsat    : REAL;
END_VAR

Err := SP - PV;

IF Manual THEN
    Out      := ManOut;
    Integral := ManOut - Kp * Err;        (* bumpless transfer *)
ELSE
    IF Ti > 0.0 THEN
        Integral := Integral + Kp * Ts / Ti * Err;
    END_IF
    Unsat := Kp * Err + Integral;

    IF Unsat > OutMax THEN
        Out      := OutMax;
        Integral := OutMax - Kp * Err;    (* anti-windup by clamping *)
    ELSIF Unsat < OutMin THEN
        Out      := OutMin;
        Integral := OutMin - Kp * Err;
    ELSE
        Out := Unsat;
    END_IF
END_IF
END_FUNCTION_BLOCK
```

**Key Points**

- `Ts` must match the real execution interval. Instantiating the block from a free-running task makes the integral gain scale with scan time.
- Anti-windup and bumpless transfer prevent output spikes when the loop is saturated or when switching from manual to auto.

---

### Input-to-Output Response Time

#### Components of Response Time

When a field input changes, the controller's output does not respond until the change has passed through every stage:

$$T_{resp,max} = T_{filter} + T_{net,in} + T_{scan,wait} + T_{scan,exec} + T_{net,out} + T_{out}$$

| Term | Meaning |
| --- | --- |
| $T_{filter}$ | Input module hardware/software filter (debounce, noise rejection) |
| $T_{net,in}$ | Worst-case wait for next input network/backplane update |
| $T_{scan,wait}$ | Worst case, the input changes just after the input scan and waits up to one scan |
| $T_{scan,exec}$ | Next scan: program execution plus output update (up to one scan) |
| $T_{net,out}$ | Worst-case wait for next output network update |
| $T_{out}$ | Output module turn-on/turn-off delay (relay or transistor) |

The classic result is that **worst-case response is approximately two scan times plus I/O and network delays**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="900" height="300" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">Worst-Case I/O Response Timeline, 40 ms (svg_diagram)</text>
<rect x="50" y="80" width="160" height="60" fill="#cfe2ff" stroke="#1f4e8c" stroke-width="2" />
<text x="130" y="108" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Input filter</text>
<text x="130" y="126" text-anchor="middle" font-size="12" fill="#111111">8 ms</text>
<rect x="210" y="80" width="100" height="60" fill="#d9f0d9" stroke="#2b7a2b" stroke-width="2" />
<text x="260" y="108" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Input net</text>
<text x="260" y="126" text-anchor="middle" font-size="12" fill="#111111">5 ms</text>
<rect x="310" y="80" width="200" height="60" fill="#fff2b3" stroke="#a68600" stroke-width="2" />
<text x="410" y="108" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Wait for input scan</text>
<text x="410" y="126" text-anchor="middle" font-size="12" fill="#111111">10 ms</text>
<rect x="510" y="80" width="200" height="60" fill="#ffe0cc" stroke="#b34700" stroke-width="2" />
<text x="610" y="108" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Program + output scan</text>
<text x="610" y="126" text-anchor="middle" font-size="12" fill="#111111">10 ms</text>
<rect x="710" y="80" width="100" height="60" fill="#d9f0d9" stroke="#2b7a2b" stroke-width="2" />
<text x="760" y="108" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Output net</text>
<text x="760" y="126" text-anchor="middle" font-size="12" fill="#111111">5 ms</text>
<rect x="810" y="80" width="40" height="60" fill="#eadcf7" stroke="#6b3fa0" stroke-width="2" />
<text x="830" y="108" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Out</text>
<text x="830" y="126" text-anchor="middle" font-size="11" fill="#111111">2 ms</text>
<line x1="50" y1="175" x2="850" y2="175" stroke="#333333" stroke-width="2" />
<line x1="50" y1="168" x2="50" y2="182" stroke="#333333" stroke-width="2" />
<line x1="850" y1="168" x2="850" y2="182" stroke="#333333" stroke-width="2" />
<text x="50" y="200" text-anchor="middle" font-size="12" fill="#111111">t = 0</text>
<text x="850" y="200" text-anchor="middle" font-size="12" fill="#111111">t = 40 ms</text>
<text x="450" y="225" text-anchor="middle" font-size="12" fill="#111111">Input event occurs at t = 0; physical output changes at t = 40 ms (worst case)</text>
<text x="450" y="250" text-anchor="middle" font-size="12" fill="#111111">Scale: 20 px per ms. Averages are lower; design to the worst case.</text>
</svg>

**Example**

A PLC has these characteristics:

- Input filter: 8 ms
- Input network update interval: 5 ms
- Scan time: 10 ms
- Output network update interval: 5 ms
- Output module delay: 2 ms

$$T_{resp,max} = 8 + 5 + 10 + 10 + 5 + 2 = 40\ \text{ms}$$

A 20 ms pulse might still be reliably seen. A 3 ms pulse would be filtered or missed. This is why **pulses shorter than filter time plus scan time** need special handling: latching input modules, high-speed counters, or interrupt/event tasks.

**Key Points**

- The minimum detectable pulse width is at least the input filter time plus the time needed to be sampled by the scan (roughly one scan time without latching).
- Some platforms offer **immediate I/O** instructions or **interrupt tasks** to bypass the image-table delay for critical signals. These trade snapshot consistency for speed.

---

### Timing Domains

#### Definition

A **timing domain** is a part of the system whose behavior is determined by a single time base and characteristic update period. Domains differ in:

- **Period/rate** (µs to hours)
- **Determinism** (hard real-time, soft real-time, best-effort)
- **Clock source** (local oscillator, bus-distributed clock, PTP grandmaster, wall-clock/UTC)
- **Failure semantics** (what happens when an update is late or lost)

#### Typical Domain Hierarchy

```mermaid
flowchart TD
    subgraph L5["Enterprise / Business (hours – days)"]
        ERP["ERP, planning<br/>batch / event driven"]
    end
    subgraph L4["Manufacturing Operations (minutes – hours)"]
        MES["MES, historians, scheduling"]
    end
    subgraph L3["Supervisory (1 s – minutes)"]
        SCADA["SCADA / HMI<br/>polling, subscriptions"]
    end
    subgraph L2["Control (1 ms – 1 s)"]
        PLC["PLC / DCS controller<br/>scan or periodic tasks"]
    end
    subgraph L1["Motion & Fast I/O (31.25 µs – 1 ms)"]
        DRV["Drives, servo axes<br/>isochronous bus cycle"]
    end
    subgraph L0["Field (µs – s)"]
        FLD["Sensors, actuators,<br/>smart devices"]
    end
    ERP --> MES --> SCADA --> PLC --> DRV --> FLD
```

| Domain | Typical timescale | Typical mechanism | Determinism need |
| --- | --- | --- | --- |
| Safety | 1 ms – 100s of ms (reaction time) | Safety protocols with watchdogs and sequence counters | Bounded, verified worst case |
| Motion/drive | 31.25 µs – 4 ms | Isochronous cycles | Hard real-time, sub-µs jitter |
| Discrete control | 1 – 50 ms | Scan or periodic task | Hard to firm real-time |
| Process control | 100 ms – seconds | Periodic loop execution | Firm/soft real-time |
| Smart field instruments | 100 ms – seconds | Fieldbus macrocycles, HART, wireless | Protocol dependent |
| SCADA/HMI | 1 s – minutes | Polling, report-by-exception, subscriptions | Soft/best effort |
| MES/historian | Minutes – hours | Batch transfers, message queues | Best effort |
| Enterprise | Hours – days | Scheduled/event-driven | Best effort |

(Figures are representative ranges. Individual products and standards define their own limits.)

#### Five Distinct "Times" in a Plant

1. **Physical process time**: the plant's own dynamics (time constants, dead time, transport delay).
2. **Control execution time**: the task period, scan time, and priority.
3. **Network/communication time**: update intervals, cycle times, queuing delays, retransmissions.
4. **Synchronization time**: bus-distributed or PTP-based clocks that align events across devices.
5. **Wall-clock time**: UTC and time-of-day used for timestamps, alarms, historians, and audit trails.

Confusing these is a common source of defects. For example, a PLC timestamp from its real-time clock is not guaranteed to be comparable to a drive's timestamp unless both are synchronized to a common source.

#### Crossing Domain Boundaries

When data moves between two **asynchronous** domains, such as a controller task with period $T_c$ reading a network cyclic update with period $T_n$, three effects arise:

- **Added latency**: up to one full period of either domain, so the delay introduced by the boundary is bounded by roughly $T_n + T_c$ in the worst case.
- **Sampling jitter**: the age of the data at the moment it is used varies from cycle to cycle.
- **Aliasing/duplication/loss**: if $T_n \ne T_c$, a value may be consumed twice or skipped. Beat patterns appear when the periods are close but unequal.

**Example**

A drive publishes every $T_n = 8$ ms and a controller task executes every $T_c = 10$ ms with no synchronization. Over a long run, some drive samples are never consumed. The age of the data seen by the task varies between nearly 0 and nearly 8 ms. The velocity estimate computed from consecutive samples will therefore have noise caused purely by the timing mismatch.

**Mitigations**

- **Synchronize** the task to the bus cycle (isochronous mode), so produce, compute, and consume occur in a fixed phase relationship.
- Make periods **integer multiples** (for example, 1 ms and 10 ms).
- Use **timestamps** or sequence counters so consumers can reconstruct actual sample time.
- Place the faster loop **close to the process** (in the drive or smart device) and send slower setpoints across the network.

#### Where to Close the Loop

| Loop location | Latency | Network dependence | Examples |
| --- | --- | --- | --- |
| Inside a field device | µs – ms | None | Smart positioner, drive current loop |
| In the controller, over deterministic bus | 100s of µs – ms | High (bounded) | Motion over isochronous Ethernet |
| In the controller, over standard fieldbus/Ethernet | ms – 100s of ms | Moderate | Process loops with remote I/O |
| In SCADA/supervisory layer | seconds+ | Low sensitivity | Setpoint optimization |
| In edge/cloud | seconds+ | Low sensitivity | Advisory, analytics-driven setpoints |

**Design guideline:** the more a loop's bandwidth approaches the network's update rate, the more it must be closed *locally* or on a *synchronized deterministic* network.

---

### Delay, Jitter, and Stability

#### Latency, Jitter, and Determinism

- **Latency**: time from event or data generation to its use.
- **Jitter**: variation of latency or period. For a periodic event with measured intervals $t_i$:

$$J_{pp} = \max(t_i) - \min(t_i)$$

(peak-to-peak jitter; RMS jitter is also used).

- **Determinism**: the property that latency and jitter are bounded with a known worst case.

#### Effect of Dead Time on Phase Margin

A pure delay $T_d$ adds phase lag proportional to frequency, with no gain change:

$$\Delta\varphi(\omega) = -\omega T_d \quad\text{(radians)}$$

At the gain-crossover frequency $\omega_c$, the lost phase margin is therefore:

$$\Delta PM = \omega_c T_d$$

A **zero-order-hold** (sample-and-hold) element adds an effective average delay of about $T_s/2$, so total effective delay is approximately:

$$T_{d,total} \approx T_{sensor} + T_{filter} + T_{net,in} + \tfrac{T_s}{2} + T_{net,out} + T_{actuator}$$

**Example: process loop**

- $\omega_c = 2$ rad/s (slow temperature/flow loop), $T_d = 40$ ms

$$\Delta PM = 2 \times 0.040 = 0.08\ \text{rad} \approx 4.6^\circ$$

This is usually tolerable.

**Example: servo loop**

- $\omega_c = 2\pi \times 100 = 628$ rad/s (100 Hz bandwidth), $T_d = 1$ ms

$$\Delta PM = 628 \times 0.001 = 0.628\ \text{rad} \approx 36^\circ$$

This can consume most of the available phase margin, causing oscillation or instability. This is why high-bandwidth loops need microsecond-class deterministic timing, and why 1 ms of delay that is trivial for a temperature loop is severe for a motion loop.

#### Why Jitter Matters

Tuning assumes a fixed $T_s$. If the real interval varies:

- The integral term accumulates with the wrong weight.
- The derivative term $(e[k]-e[k-1])/T_s$ produces noise proportional to the timing error divided by the true interval.
- Effective delay changes cycle to cycle, so stability margin is not constant.

Delay can be partly compensated (for example, a Smith predictor for dead time) but **random** delay generally cannot, so reducing jitter is usually better than compensating for it.

#### Real-Time Scheduling and CPU Budget

For periodic tasks with execution time $C_i$ and period $T_i$, CPU utilization is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For preemptive fixed-priority (rate-monotonic) scheduling, a sufficient (not necessary) schedulability bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

**Example**

| Task | Period $T_i$ | Execution $C_i$ | $C_i/T_i$ |
| --- | --- | --- | --- |
| Motion | 1 ms | 0.2 ms | 0.20 |
| Control | 10 ms | 2 ms | 0.20 |
| Supervisory | 100 ms | 20 ms | 0.20 |

$$U = 0.20 + 0.20 + 0.20 = 0.60$$

For $n = 3$, the bound is $3(2^{1/3} - 1) \approx 0.78$. Since $0.60 \le 0.78$, the task set is schedulable under rate-monotonic assumptions. Real controllers also spend time on communications, interrupts, and system services, so engineers typically keep headroom (a common target is well below 100% sustained load).

---

### Timing in Industrial Network Protocols

#### Key Network Timing Concepts

- **Cyclic (implicit/I/O) data**: produced at a fixed period with a defined consumer timeout.
- **Acyclic (explicit/message) data**: on-demand configuration and diagnostics, with no timing guarantee.
- **Update time vs. cycle time**: how often data is refreshed vs. how long one network cycle lasts.
- **Watchdog/timeout**: how many missed updates a consumer tolerates before declaring a fault.
- **Synchronization**: distributed clocks that align events across nodes.

#### Wire Time of an Ethernet Frame

Transmission time depends on frame size and link rate:

$$T_{frame} = \frac{8\,(L_{frame} + 20)}{R}$$

where 20 bytes accounts for preamble/SFD (8 bytes) and the inter-frame gap (12 bytes), and $R$ is the link rate in bit/s.

- Minimum frame (64 bytes) at 100 Mbit/s: $8 \times 84 / 10^8 = 6.72\ \mu s$
- Maximum standard frame (1518 bytes) at 100 Mbit/s: $8 \times 1538 / 10^8 \approx 123\ \mu s$
- Maximum standard frame at 1 Gbit/s: about $12.3\ \mu s$

A large best-effort frame already in transmission can delay a time-critical frame by up to $\approx 123\ \mu s$ per hop at 100 Mbit/s. This motivates traffic scheduling and frame preemption in deterministic Ethernet.

#### Protocol Timing Comparison

| Protocol | Timing model | Key parameters | Typical use |
| --- | --- | --- | --- |
| **Modbus RTU / TCP** | Master-driven request/response polling, no inherent cyclic guarantee | Poll interval, baud rate, response timeout | Simple devices, SCADA polling |
| **PROFIBUS DP** | Master polls slaves each bus cycle | Target Rotation Time, baud rate | Legacy factory/process I/O |
| **EtherNet/IP (CIP)** | Producer/consumer over UDP for implicit I/O | Requested Packet Interval (RPI), timeout multiplier | Controller-to-I/O, drives |
| **PROFINET RT/IRT** | Cyclic with send clock and reduction ratio; IRT adds time-slotted scheduling | Send clock, reduction ratio, watchdog factor | I/O (RT), motion (IRT) |
| **EtherCAT** | Frame passes through all nodes "on the fly"; distributed clocks | Cycle time, DC sync | Motion, fast I/O |
| **Sercos III** | Master-controlled cyclic telegrams | Cycle time (down to tens of µs) | Motion |
| **FOUNDATION Fieldbus H1** | Scheduled (macrocycle) plus unscheduled traffic | Macrocycle, function-block schedule | Process instruments |
| **HART** | Slow request/response over 4–20 mA; digital rate on the order of a few updates per second | Poll rate | Device config/diagnostics |
| **OPC UA client/server** | Subscriptions with sampling and publishing intervals | Sampling interval, publishing interval, keep-alive | Supervisory, IT/OT integration |
| **OPC UA PubSub (with TSN)** | Publisher cycle, optionally time-scheduled | Publishing interval, offset | Controller-to-controller, deterministic IT/OT |
| **MQTT** | Event/publish-subscribe, broker mediated | Publish rate, QoS, keep-alive | Telemetry, IIoT |

(Values and limits are product- and version-dependent.)

#### Protocol Timing Details

**Modbus polling.** Modbus RTU frame timing is set by character time. With 8E1 framing (11 bits per character) and a baud rate $B$:

$$T_{char} = \frac{11}{B}$$

A transaction consists of the request, the response, and the silent interframe intervals (at least 3.5 character times between frames at standard baud rates).

**Example**

Reading $N=10$ holding registers (function 03) at 19200 baud:

- Request: 8 bytes → 8 character times
- Response: $5 + 2N = 25$ bytes → 25 character times
- Two silent intervals of 3.5 characters → 7 character times
- Total ≈ 40 character times = $40 \times (11/19200)$ s ≈ 22.9 ms, excluding slave processing time

Polling 20 such slaves sequentially gives a poll cycle of about 458 ms. Data from the last slave is therefore up to ~0.46 s stale, which suits supervisory monitoring but not fast control.

```python
def modbus_rtu_read_time(baud, n_regs, bits_per_char=11, turnaround_s=0.0):
    t_char = bits_per_char / baud
    req_chars = 8                    # addr, func, start(2), qty(2), crc(2)
    resp_chars = 5 + 2 * n_regs      # addr, func, bytecount, data, crc(2)
    gap_chars = 2 * 3.5              # two inter-frame silent intervals
    total_chars = req_chars + resp_chars + gap_chars
    return total_chars * t_char + turnaround_s

t = modbus_rtu_read_time(19200, 10)
print(f"One transaction: {t*1e3:.2f} ms")
print(f"20 slaves:       {20*t*1e3:.2f} ms")
```

**Output**

```text
One transaction: 22.92 ms
20 slaves:       458.33 ms
```

**EtherNet/IP connection timeout.** For implicit I/O, the connection timeout is generally the RPI multiplied by a configured timeout multiplier (commonly selectable from values such as 4, 8, 16, …):

$$T_{timeout} = RPI \times M_{timeout}$$

With RPI = 10 ms and multiplier 4, the consumer declares the connection lost after about 40 ms without a valid packet. Choosing too small a multiplier makes the link sensitive to transient network congestion. Choosing too large a multiplier delays fault detection.

**PROFINET update time.**

$$T_{update} = T_{sendclock} \times RR$$

where the send clock is a base interval (a multiple of 31.25 µs, for example 1 ms) and $RR$ is the reduction ratio (a power-of-two factor). With a 1 ms send clock and $RR = 8$, the device updates every 8 ms. The watchdog (data hold) factor multiplies the update time to set how long missing frames are tolerated.

**EtherCAT cycle time.** A rough lower bound for one cycle on a line topology is:

$$T_{cycle} \gtrsim T_{frame} + N\,T_{node} + T_{prop} + T_{overhead}$$

where $T_{node}$ is the per-node forwarding delay, $T_{prop}$ is cable propagation, and $T_{overhead}$ is master-side processing. Distributed clocks align the application time of all slaves to a reference clock, so sampling and output instants coincide across devices even when cable delays differ.

**OPC UA subscriptions.** The server samples items at the **sampling interval**, queues changes, and sends them to the client at the **publishing interval**. End-to-end latency therefore includes up to one sampling interval plus up to one publishing interval, plus network and processing time. This is suitable for supervisory data, not for tight control loops over standard client/server.

#### Clock Synchronization

| Mechanism | Scope | Typical accuracy (representative) |
| --- | --- | --- |
| **NTP** | Plant-wide wall-clock | Milliseconds |
| **IEEE 1588 PTP** (hardware timestamping) | Controller, drives, I/O | Sub-microsecond to microsecond |
| **IEEE 802.1AS (gPTP)** | TSN networks | Sub-microsecond |
| **EtherCAT distributed clocks** | EtherCAT segment | Typically well under 1 µs |
| **PROFINET IRT global time** | PROFINET IRT domain | Typically sub-microsecond |

Achievable accuracy depends on hardware timestamping support, network topology, and load.

#### Time-Sensitive Networking (TSN) Building Blocks

- **IEEE 802.1AS**: time synchronization across the network.
- **IEEE 802.1Qbv**: time-aware shaper opens and closes transmission gates per traffic class on a repeating schedule, protecting critical traffic.
- **IEEE 802.1Qbu / 802.3br**: frame preemption lets express frames interrupt long best-effort frames.
- **IEEE 802.1CB**: frame replication and elimination for redundancy without failover delay.

Together they provide bounded latency and low jitter for mixed critical and best-effort traffic on one Ethernet infrastructure.

---

### Safety and Fault Timing

Safety functions have a **safety reaction time** that spans the whole chain from sensor stimulus to a safe state:

$$T_{reaction} \le T_{sensor} + T_{input\,filter} + T_{net,\,worst} + T_{safety\,logic} + T_{net,\,out} + T_{actuator}$$

where $T_{net,\,worst}$ includes the safety-protocol watchdog time, which in turn is related to the network update time and the number of tolerated missed cycles. The calculated reaction time is compared with the process safety time (the time within which the hazard develops). Safety protocols (for example, those layered on PROFINET or CIP) add sequence counters, time-expectation monitoring, and CRCs so that delayed, repeated, or lost messages cause a transition to a safe state.

**Key Points**

- Safety timing is computed from **worst-case** values and must be verified with the vendor's safety calculation tools or manuals.
- A communication fault must default to a defined safe or fail-state behavior (for example, outputs drop, or hold last value for specifically allowed cases). The behavior is configurable on many devices.

---

### Measurement and Diagnostics

| What to measure | Method |
| --- | --- |
| Scan time (last/min/max) | Controller diagnostics, system tags/status registers |
| Task execution time and overruns | Runtime task monitor, trace tools |
| Network update intervals and jitter | Packet capture with hardware timestamps (port mirror/TAP), protocol dissectors |
| End-to-end loop delay | Toggle an output on a known input and measure with an oscilloscope or logic analyzer |
| Clock offset | PTP/NTP offset and path-delay statistics from devices |
| Packet loss / connection drops | Device connection diagnostics, switch counters |

**Example: End-to-End Latency Test**

1. Feed a 24 V square wave to a digital input.
2. In the controller task, copy the input to an output (`Out := In;`).
3. Connect both signals to a two-channel oscilloscope.
4. Measure the delay between edges across many repetitions. The histogram's maximum is the usable worst case, and its spread is the jitter.

---

### Common Pitfalls

- **Using average scan time for design.** The maximum matters for safety and stability.
- **Running PID in a free-running task** and assuming a constant $T_s$.
- **Mismatched, unsynchronized rates** (for example, 8 ms producer, 10 ms consumer) that cause aliasing and noisy derived signals.
- **Closing a fast loop over a non-deterministic network.**
- **Ignoring input filter time**, so short pulses are missed.
- **Timeout multipliers set too low**, producing nuisance connection faults during congestion.
- **Overloaded CPU or communication time slice**, increasing scan variation.
- **Comparing timestamps from unsynchronized clocks** during troubleshooting or sequence-of-events analysis.
- **Heavy diagnostics or HMI polling on the same network path as cyclic I/O** without traffic prioritization.

### Best Practices

- Choose a loop's execution period from its dynamics, then check that network update times, scan time, and filtering fit within the loop's delay budget.
- Use **periodic tasks** with fixed intervals for control, and give them higher priority than non-critical logic.
- Align periods as **integer multiples** and synchronize tasks to the bus cycle for motion and tightly coupled loops.
- Close the fastest loops as close to the process as possible, and send only setpoints over the network.
- Budget time **end to end**, from sensor to actuator, and verify with measurements under realistic load.
- Segment traffic (VLANs, QoS or TSN scheduling) so that cyclic control traffic is isolated from bulk and IT traffic.
- Define explicit fail-safe or fallback behavior for stale or lost data.
- Distribute one authoritative time source and monitor offset.
- Keep CPU and network utilization well below saturation to preserve headroom for peak scan and burst conditions.

---

### Worked Design Example: Cascade Temperature Control over Remote I/O

**Scenario.** A reactor jacket temperature (outer loop) cascades to a coolant flow loop (inner loop). Remote I/O is connected to a PLC over an industrial Ethernet protocol.

| Parameter | Value |
| --- | --- |
| Inner (flow) loop dominant time constant | ≈ 2 s |
| Outer (temperature) loop dominant time constant | ≈ 60 s |
| Inner loop task period | 100 ms |
| Outer loop task period | 1 s |
| I/O update interval (RPI/update time) | 20 ms |
| Scan time (max) | 8 ms |
| Input filter + output delay | 10 ms total |

**Delay estimate for the inner loop:**

$$T_{d} \approx T_{filter+out} + T_{net,in} + T_{net,out} + \tfrac{T_s}{2} = 10 + 20 + 20 + 50 = 100\ \text{ms}$$

Taking inner crossover as roughly $\omega_c \approx 1/\tau = 0.5$ rad/s (rule-of-thumb estimate):

$$\Delta PM \approx 0.5 \times 0.100 = 0.05\ \text{rad} \approx 2.9^\circ$$

This is small, so the architecture is acceptable. The sample time 100 ms is $\tau/20$ for the inner loop (within the common $\tau/10$–$\tau/20$ guideline), and the outer loop at 1 s is $\tau/60$ with a 10× period ratio between loops, satisfying the "inner loop faster than outer loop" cascade guideline.

**Conclusion of the example:** timing constraints are satisfied with margin. If the same architecture were applied to a 5 ms-time-constant pneumatic actuator loop, the same 100 ms of delay would be unacceptable, so the loop would need local control in a smart positioner or a faster deterministic I/O path.

---

**Conclusion**

Control loops, scan cycles, and timing domains are the common framework behind every design decision in industrial networking. The loop defines how much delay and jitter the process can tolerate. The scan cycle or task schedule defines how the controller quantizes and delays that process data. The timing-domain structure determines where clocks differ, where asynchronous boundaries add latency, and which protocol (polled, producer/consumer, isochronous, or time-scheduled) fits each layer. Reliable systems come from budgeting worst-case time end to end, synchronizing where tight coupling is required, and isolating fast loops from slow and best-effort traffic.

**Related Topics**

- Purdue Model and ISA-95 Functional Hierarchy
- Real-Time Operating Systems and Deterministic Scheduling in Controllers
- IEC 61131-3 Task Model and Execution Control
- PID Tuning, Dead-Time Compensation, and Smith Predictors
- Cyclic vs. Acyclic Communication and Producer/Consumer Models
- EtherNet/IP RPI and Connection Management
- PROFINET RT/IRT Send Clock and Reduction Ratio
- EtherCAT Distributed Clocks and Cycle Time Optimization
- IEEE 1588 PTP and IEEE 802.1AS Time Synchronization
- Time-Sensitive Networking (802.1Qbv, 802.1Qbu, 802.1CB)
- OPC UA PubSub over TSN
- Functional Safety Response Time Calculation
- Network QoS, VLAN Segmentation, and Traffic Prioritization for OT
- Sequence-of-Events Recording and Time-Stamped Alarming
- Latency and Jitter Measurement Tools and Techniques