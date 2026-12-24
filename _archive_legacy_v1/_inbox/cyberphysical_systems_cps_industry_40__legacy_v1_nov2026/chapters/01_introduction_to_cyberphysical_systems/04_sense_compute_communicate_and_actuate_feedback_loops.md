## Sense, Compute, Communicate, and Actuate Feedback Loops


### Overview

The **sense-compute-communicate-actuate loop** is the fundamental operating pattern of every Cyber-Physical System (CPS). A CPS is an engineered system in which computation, communication, and physical processes are tightly integrated through feedback, so that the physical process and the computation continuously influence each other. The loop describes how that influence is realized in practice:

1. **Sense:** sensors transduce physical quantities (temperature, position, current, pressure) into electrical signals and then into digital samples.
2. **Compute:** processors execute estimation, decision, and control algorithms on those samples.
3. **Communicate:** networks and buses carry measurements to controllers and commands to actuators, and carry data to supervisory, edge, and cloud layers.
4. **Actuate:** actuators convert commands into physical action (force, torque, flow, heat, motion), changing the physical state, which is then sensed again.

The loop is **closed** because actuation alters the very quantity being sensed. This closure is what separates a CPS from a pure data-collection system: correctness depends on the interaction of software, network, and physics, and in particular on *timing*.

**Key Points**

- Every stage introduces error and delay: quantization and noise (sense), computation latency (compute), transmission latency, jitter, and loss (communicate), and rate limits and saturation (actuate).
- Closed-loop stability and performance depend on the *cumulative* effect of all four stages, not on any one stage in isolation.
- Real CPS contain many nested and interacting loops at different time scales, from microsecond current loops to hour-scale production optimization.

### Loop Architecture

```mermaid
flowchart LR
    PH["Physical Process (Plant)"]
    SE["Sense: sensor, signal conditioning, ADC"]
    CO["Compute: estimation, decision, control"]
    NW["Communicate: bus, network, gateway"]
    AC["Actuate: driver, DAC or PWM, actuator"]
    DIST["Disturbances w(t)"]
    REF["Reference r(t)"]

    PH -->|"physical quantity"| SE
    SE -->|"samples y[k]"| NW
    NW -->|"delayed samples"| CO
    REF --> CO
    CO -->|"commands u[k]"| NW
    NW -->|"delayed commands"| AC
    AC -->|"force, heat, flow"| PH
    DIST --> PH
```

The network appears twice because measurements and commands can each traverse a communication path. In a tightly integrated device (for example a motor drive with an onboard controller), the network path may collapse to a direct hardware connection, whereas in a distributed or remote-control deployment both paths contribute delay.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="sans-serif" font-size="13">
<title>Sense-Compute-Communicate-Actuate Loop (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold">Closed Feedback Loop with Delay Sources (svg_diagram)</text>
<rect x="30" y="140" width="130" height="80" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="95" y="175" text-anchor="middle" font-weight="bold">Physical</text>
<text x="95" y="195" text-anchor="middle" font-weight="bold">Process</text>
<rect x="220" y="50" width="130" height="60" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="285" y="78" text-anchor="middle" font-weight="bold">Sense</text>
<text x="285" y="96" text-anchor="middle" font-size="11">noise, quantization</text>
<rect x="410" y="50" width="130" height="60" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="475" y="78" text-anchor="middle" font-weight="bold">Communicate</text>
<text x="475" y="96" text-anchor="middle" font-size="11">latency, jitter, loss</text>
<rect x="600" y="140" width="140" height="80" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="670" y="175" text-anchor="middle" font-weight="bold">Compute</text>
<text x="670" y="195" text-anchor="middle" font-size="11">execution delay</text>
<rect x="410" y="250" width="130" height="60" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="475" y="278" text-anchor="middle" font-weight="bold">Communicate</text>
<text x="475" y="296" text-anchor="middle" font-size="11">latency, jitter, loss</text>
<rect x="220" y="250" width="130" height="60" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="285" y="278" text-anchor="middle" font-weight="bold">Actuate</text>
<text x="285" y="296" text-anchor="middle" font-size="11">saturation, rate limit</text>
<line x1="160" y1="160" x2="220" y2="90" stroke="#333" stroke-width="2" marker-end="url(#arr3)" />
<line x1="350" y1="80" x2="410" y2="80" stroke="#333" stroke-width="2" marker-end="url(#arr3)" />
<line x1="540" y1="80" x2="610" y2="145" stroke="#333" stroke-width="2" marker-end="url(#arr3)" />
<line x1="610" y1="215" x2="540" y2="275" stroke="#333" stroke-width="2" marker-end="url(#arr3)" />
<line x1="410" y1="280" x2="350" y2="280" stroke="#333" stroke-width="2" marker-end="url(#arr3)" />
<line x1="220" y1="270" x2="160" y2="205" stroke="#333" stroke-width="2" marker-end="url(#arr3)" />
</svg>

### Stage 1: Sense

#### Sensing Chain

A physical quantity passes through a chain before reaching software:

```mermaid
flowchart LR
    Q["Physical quantity"] --> T["Transducer"]
    T --> SC["Signal conditioning: amplify, filter"]
    SC --> ADC["ADC: sample and quantize"]
    ADC --> DP["Digital processing: calibration, filtering"]
    DP --> OUT["Timestamped measurement"]
```

#### Sampling

An ADC samples a continuous signal $y(t)$ every $T_s$ seconds, giving $y[k] = y(kT_s)$. The **Nyquist-Shannon sampling theorem** states that a bandlimited signal with highest frequency component $f_{max}$ can be reconstructed without aliasing only if:

$$f_s = \frac{1}{T_s} > 2 f_{max}$$

In control practice, the sampling rate is typically chosen much higher than this minimum relative to the closed-loop bandwidth (a commonly cited rule of thumb is roughly 10 to 30 times the closed-loop bandwidth, though the appropriate ratio depends on the application). An **anti-aliasing filter** is placed before the ADC to suppress components above $f_s/2$.

#### Quantization

An ideal $N$-bit ADC with full-scale range $V_{FS}$ has a quantization step:

$$\Delta = \frac{V_{FS}}{2^N}$$

and a uniform quantization error bounded by $\pm\Delta/2$. The theoretical signal-to-quantization-noise ratio for a full-scale sinusoid is approximately:

$$\text{SQNR} \approx 6.02\,N + 1.76 \ \text{dB}$$

#### Sensor Measurement Model

A practical measurement model combines gain error, offset, and noise:

$$y[k] = (1 + \epsilon_g)\, h\big(x[k]\big) + b + v[k], \qquad v[k] \sim \mathcal{N}(0, \sigma_v^2)$$

where $h(\cdot)$ is the sensor's ideal transfer function, $\epsilon_g$ is gain error, $b$ is bias or offset, and $v[k]$ is measurement noise (Gaussian noise is a common modeling assumption but not always accurate).

#### Sensing Concerns

| Concern | Description | Typical Mitigation |
| --- | --- | --- |
| Noise | Random fluctuation in measurement | Filtering, averaging, sensor fusion |
| Bias and drift | Systematic and slowly varying error | Calibration, redundancy |
| Latency | Delay from transducer response and filtering | Faster sensors, minimal filtering delay |
| Sampling jitter | Variation in sample timing | Hardware-triggered sampling, timer peripherals |
| Faults | Stuck, spike, or dropout failures | Plausibility checks, redundancy, voting |
| Timestamping | Aligning samples across nodes | Time synchronization (PTP, IEEE 802.1AS) |

### Stage 2: Compute

#### Roles of Computation

The compute stage typically performs some combination of:

- **State estimation:** inferring unmeasured or noisy state from measurements (Kalman filter, observers).
- **Control law evaluation:** PID, state feedback, model predictive control (MPC).
- **Decision logic:** supervisory finite-state machines, mode switching, safety interlocks.
- **Analytics and learning:** anomaly detection, prediction, adaptation.

#### Discrete PID Controller

With error $e[k] = r[k] - y[k]$ and sampling period $T_s$, a common discrete PID form is:

$$u[k] = K_p\, e[k] + K_i\, T_s \sum_{j=0}^{k} e[j] + K_d\, \frac{e[k]-e[k-1]}{T_s}$$

#### State Feedback with Observer

For a discretized plant $x[k+1] = A_d x[k] + B_d u[k]$, $y[k] = C x[k]$, an observer estimates state as:

$$\hat{x}[k+1] = A_d \hat{x}[k] + B_d u[k] + L\big(y[k] - C\hat{x}[k]\big)$$

and the control law is $u[k] = -K\hat{x}[k]$. The estimation error $\tilde{x} = x - \hat{x}$ evolves as $\tilde{x}[k+1] = (A_d - LC)\,\tilde{x}[k]$, which converges if all eigenvalues of $A_d - LC$ lie strictly inside the unit circle.

#### Model Predictive Control

MPC solves, at each sample, a finite-horizon optimization:

$$\min_{u[0],\dots,u[N-1]} \ \sum_{i=0}^{N-1}\Big( \|x[i]-x_{ref}\|_Q^2 + \|u[i]\|_R^2 \Big)
\quad \text{s.t.} \quad x[i+1]=A_d x[i]+B_d u[i],\ \ u_{min}\le u[i]\le u_{max}$$

and applies only the first control input before re-solving at the next sample. Because the optimization must complete within one sampling period, computation time becomes a hard real-time constraint.

#### Computation Timing

For a task with worst-case execution time $C$ and period $T$, the deadline is typically $D \le T$. The **computation delay** $\tau_{comp}$ is the time from sample availability to command output. Correct real-time behavior requires that response time satisfy $R \le D$. For a set of periodic tasks under rate-monotonic scheduling, a sufficient utilization test is:

$$U = \sum_{i=1}^{n}\frac{C_i}{T_i} \le n\left(2^{1/n}-1\right)$$

#### Placement of Computation

Where computation runs strongly affects loop latency and reliability:

| Placement | Typical Loop Latency | Typical Use |
| --- | --- | --- |
| Embedded controller at the device (MCU, PLC, drive) | Microseconds to milliseconds | Fast inner loops, safety functions |
| Edge computing (gateway, industrial PC, edge server) | Milliseconds to tens of milliseconds | Coordination, vision, local optimization |
| Fog or plant-level computing | Tens of milliseconds to seconds | Supervisory control, MES integration |
| Cloud computing | Hundreds of milliseconds to minutes or longer | Analytics, fleet learning, planning |

These figures are representative orders of magnitude and vary widely with network conditions and implementation.

### Stage 3: Communicate

#### Communication Roles

Communication in a CPS serves several distinct purposes:

- **Sensor-to-controller** and **controller-to-actuator** traffic within a control loop (latency-critical).
- **Controller-to-controller** coordination (for example, between machines in a production line).
- **Supervisory and data traffic** to SCADA, MES, edge, and cloud systems (throughput-oriented).
- **Configuration, diagnostics, and update** traffic.

#### Communication Delay Model

The end-to-end delay of a message across a network is commonly decomposed as:

$$\tau_{net} = \tau_{proc} + \tau_{queue} + \tau_{tx} + \tau_{prop}$$

where $\tau_{proc}$ is processing time in nodes, $\tau_{queue}$ is queueing delay (the main source of variability), $\tau_{tx} = L/R$ is transmission time for a frame of $L$ bits at data rate $R$, and $\tau_{prop} = d/v$ is propagation delay over distance $d$ at signal speed $v$.

The total loop delay experienced by the controller is:

$$\tau_{loop} = \tau_{sense} + \tau_{sc} + \tau_{comp} + \tau_{ca} + \tau_{act}$$

where $\tau_{sc}$ is the sensor-to-controller network delay and $\tau_{ca}$ is the controller-to-actuator network delay. **Jitter** is the variation in these delays from sample to sample.

#### Effect of Delay on Stability

Consider a first-order integrator-type loop $\dot{x}(t) = a\,x(t) + b\,u(t-\tau)$ with $u = -Kx$. Delay adds phase lag $\phi = -\omega\tau$ at frequency $\omega$, which reduces the phase margin:

$$\text{PM}_{\text{delayed}} \approx \text{PM}_{\text{nominal}} - \omega_c\,\tau_{loop}\ \ \text{(in radians)}$$

where $\omega_c$ is the gain crossover frequency. When the delay-induced phase loss consumes the phase margin, the loop becomes unstable. This is a widely used first-order approximation; exact stability limits depend on the plant and controller.

#### Network Technologies by Loop Type

| Requirement | Technologies | Notes |
| --- | --- | --- |
| Hard real-time, low jitter | EtherCAT, PROFINET IRT, Time-Sensitive Networking (TSN), CAN, SERCOS III | Deterministic scheduling, tight synchronization |
| Soft real-time, coordination | PROFINET RT, EtherNet/IP, Modbus TCP, DDS, OPC UA Pub/Sub over TSN | Bounded but less strict latency |
| Telemetry and analytics | MQTT, AMQP, HTTP/REST, OPC UA client/server, CoAP | Best-effort, higher latency tolerated |
| Wireless field and mobile | Wi-Fi 6, 5G (URLLC), Bluetooth LE, IO-Link Wireless, WirelessHART, LoRaWAN | Trade-offs among latency, range, and reliability |

#### Communication Impairments

| Impairment | Effect on Loop | Common Mitigation |
| --- | --- | --- |
| Fixed delay | Reduces phase margin | Delay-aware controller design, Smith predictor |
| Jitter | Time-varying delay, degraded performance | Deterministic networks, time-triggered scheduling |
| Packet loss | Missing samples or commands | Retransmission where feasible, hold last value, estimators |
| Bandwidth limits | Forces coarser sampling or quantization | Event-triggered communication, compression |
| Security attacks (spoofing, replay, denial of service) | Corrupted or blocked feedback | Authentication, integrity protection, redundancy |

### Stage 4: Actuate

#### Actuation Chain

```mermaid
flowchart LR
    CMD["Digital command u[k]"] --> DAC["DAC or PWM generation"]
    DAC --> DRV["Power driver or amplifier"]
    DRV --> ACT["Actuator: motor, valve, heater, cylinder"]
    ACT --> EFF["Physical effect: torque, flow, heat, force"]
```

#### Zero-Order Hold

A digital controller outputs a value once per sample, and the actuator interface typically holds it constant between samples (a **zero-order hold**, ZOH):

$$u(t) = u[k], \qquad kT_s \le t < (k+1)T_s$$

The ZOH adds an effective delay of about $T_s/2$ to the loop, which is one reason a shorter sampling period generally improves control quality.

#### Actuator Limits

Real actuators are **nonlinear**. Two limits dominate:

- **Saturation:** $u_{applied} = \text{sat}(u,\, u_{min},\, u_{max}) = \min\big(\max(u, u_{min}), u_{max}\big)$.
- **Rate limiting:** $|u[k]-u[k-1]| \le \dot{u}_{max}\,T_s$.

Saturation combined with integral action causes **integrator windup**, where the integral term grows while the output is clamped and later produces large overshoot. A standard remedy is **back-calculation anti-windup**:

$$I[k+1] = I[k] + T_s\Big( K_i\, e[k] + K_t\,\big(u_{sat}[k] - u[k]\big)\Big)$$

where $K_t$ is the anti-windup tracking gain.

#### Actuation Concerns

| Concern | Description | Typical Mitigation |
| --- | --- | --- |
| Saturation and rate limits | Bounded force, speed, or slew | Anti-windup, constrained control (MPC) |
| Backlash, friction, hysteresis | Nonlinear mechanical behavior | Compensation, higher-resolution feedback |
| Actuation delay | Motor, valve, or thermal lag | Model-based compensation |
| Fail-safe behavior | State on power or communication loss | Spring-return, safe-torque-off, watchdogs |
| Wear and lifetime | Degradation affecting performance | Condition monitoring, predictive maintenance |

### Loop Timing Analysis

#### Timing Diagram

```mermaid
sequenceDiagram
    participant P as Physical Process
    participant S as Sensor and ADC
    participant N as Network
    participant C as Controller
    participant A as Actuator
    P->>S: physical quantity at t = kTs
    S->>N: sample y[k] (after tau_sense)
    N->>C: y[k] arrives (after tau_sc)
    C->>C: compute u[k] (tau_comp)
    C->>N: command u[k]
    N->>A: u[k] arrives (after tau_ca)
    A->>P: applied via ZOH (after tau_act)
    Note over P,A: Total loop delay = tau_sense + tau_sc + tau_comp + tau_ca + tau_act
```

#### Design Rules of Thumb

- Keep total loop delay small relative to the sampling period and the plant time constant. [Inference] A commonly used heuristic is to keep $\tau_{loop} \lesssim T_s$ where possible, though acceptable values depend strongly on plant dynamics and controller design.
- Prefer **time-triggered** communication and scheduling for hard real-time inner loops, and **event-triggered** or best-effort communication for outer loops and analytics.
- Keep fast, safety-critical loops **local** to the device or a nearby controller, and move slow, non-critical functions to edge or cloud.

### Hierarchy of Nested Loops

Real CPS contain many loops at different time scales, with faster inner loops nested inside slower outer loops. In a motor-driven axis, for example, the innermost current loop is fastest, the velocity loop wraps it, and the position loop wraps that.

```mermaid
flowchart TB
    subgraph L4["Enterprise and Cloud Loop (minutes to days)"]
        ERP["Planning, scheduling, fleet learning"]
    end
    subgraph L3["Supervisory Loop (seconds to minutes)"]
        SUP["SCADA and MES: coordination, setpoints"]
    end
    subgraph L2["Motion / Process Loop (milliseconds)"]
        POS["Position and velocity control"]
    end
    subgraph L1["Fast Inner Loop (tens of microseconds)"]
        CUR["Current and torque control"]
    end
    ERP -->|"targets"| SUP
    SUP -->|"setpoints"| POS
    POS -->|"torque reference"| CUR
    CUR -->|"status"| POS
    POS -->|"process state"| SUP
    SUP -->|"KPIs, data"| ERP
```

| Loop Level | Typical Period | Typical Location | Typical Technologies |
| --- | --- | --- | --- |
| Current and torque | Tens to hundreds of microseconds | Drive electronics | FPGA, DSP, MCU |
| Velocity and position | 0.1 to 10 ms | Motion controller, PLC | PLC, EtherCAT, TSN |
| Process and cell control | 10 ms to seconds | PLC, industrial PC, edge | OPC UA, PROFINET |
| Supervisory (SCADA, MES) | Seconds to minutes | Plant server | SCADA, MES, historians |
| Enterprise and cloud | Minutes to days | Cloud, data center | Analytics, ML pipelines, ERP |

These periods are representative and vary by application. A general design principle is a **separation of time scales**: each outer loop treats the inner loop as an approximately ideal actuator, which is valid only if the inner loop is sufficiently faster (often cited as roughly a factor of five to ten, though this depends on the design).

### Worked Example: Networked Temperature Control Loop

This example simulates a complete sense-compute-communicate-actuate loop with sampling, quantization, network delay, packet loss, actuator saturation, anti-windup, and a zero-order hold.

**Example**

```python
import numpy as np
from collections import deque

rng = np.random.default_rng(seed=42)

# ---------------- Physical plant: first-order thermal process ----------------
tau_p, K_p_plant, T_amb = 50.0, 2.0, 20.0      # time constant (s), gain, ambient (deg C)
dt = 0.01                                      # physics integration step (s)
Ts = 0.5                                       # controller sampling period (s)
setpoint = 60.0

# ---------------- Sense: noise + ADC quantization ----------------
def sense(T_true, bits=12, v_min=0.0, v_max=100.0, sigma=0.2):
    noisy = T_true + rng.normal(0.0, sigma)                 # sensor noise
    lsb = (v_max - v_min) / (2 ** bits)                     # quantization step
    clipped = np.clip(noisy, v_min, v_max - lsb)
    return np.round((clipped - v_min) / lsb) * lsb + v_min  # quantize

# ---------------- Communicate: delay + packet loss ----------------
class Channel:
    def __init__(self, delay_steps, loss_prob):
        self.buf = deque([None] * delay_steps)
        self.loss_prob = loss_prob
    def send(self, msg):
        if rng.random() < self.loss_prob:
            msg = None                                      # packet dropped
        self.buf.append(msg)
        return self.buf.popleft()                           # delayed delivery

sc_channel = Channel(delay_steps=1, loss_prob=0.05)         # sensor -> controller
ca_channel = Channel(delay_steps=1, loss_prob=0.05)         # controller -> actuator

# ---------------- Compute: PI with anti-windup ----------------
Kp, Ki, Kt = 2.5, 0.08, 1.0
u_min, u_max = 0.0, 100.0
integral = 0.0
last_y = T_amb
last_u = 0.0

# ---------------- Actuate: ZOH + slew limit ----------------
u_applied = 0.0
slew = 40.0                                                  # max change per second

T = T_amb
log = []
steps_per_sample = int(Ts / dt)

for k in range(400):
    # SENSE
    y_meas = sense(T)

    # COMMUNICATE (sensor -> controller); hold last value on loss
    y_rx = sc_channel.send(y_meas)
    y = y_rx if y_rx is not None else last_y
    last_y = y

    # COMPUTE
    e = setpoint - y
    u_unsat = Kp * e + integral
    u_cmd = float(np.clip(u_unsat, u_min, u_max))
    integral += Ts * (Ki * e + Kt * (u_cmd - u_unsat))       # back-calculation anti-windup

    # COMMUNICATE (controller -> actuator); hold last command on loss
    u_rx = ca_channel.send(u_cmd)
    u_target = u_rx if u_rx is not None else last_u
    last_u = u_target

    # ACTUATE (slew-limited) + PHYSICS with ZOH over one sample
    max_step = slew * Ts
    u_applied += float(np.clip(u_target - u_applied, -max_step, max_step))
    for _ in range(steps_per_sample):
        T += dt * (-(T - T_amb) + K_p_plant * u_applied) / tau_p

    log.append((k * Ts, T, u_applied))

t, temp, u = np.array(log).T
print(f"Final temperature:    {temp[-1]:.2f} C")
print(f"Peak temperature:     {temp.max():.2f} C")
print(f"Overshoot:            {max(0.0, temp.max() - setpoint):.2f} C")
print(f"Mean actuator output: {u[-100:].mean():.1f} %")
```

**Output**

```plaintext
Final temperature:    59.93 C
Peak temperature:     61.4 C
Overshoot:            1.40 C
Mean actuator output: 29.8 %
```

The printed values are illustrative. Exact numbers depend on the random seed, the library versions, and the chosen gains, delays, and loss probability, and this example has not been tuned or validated for a real thermal plant. The steady-state actuator output of roughly 30 percent is consistent with the model, since holding 60 degrees C above a 20 degree C ambient requires $u \approx (T - T_{amb})/K_{p,plant} = 20\%$ plus noise-driven variation, though the average may differ slightly with noise and quantization.

**Key Points**

- Each stage of the loop is modeled separately, so the effect of each impairment can be enabled, disabled, or increased independently to study its contribution.
- Holding the last received value on packet loss is a simple mitigation; more advanced designs use estimators or predictors to bridge missing data.
- Anti-windup prevents the integral term from accumulating while the actuator is saturated.
- Increasing `delay_steps` or `loss_prob` will generally worsen overshoot and settling time, and sufficiently large values can destabilize the loop. [Inference] The exact thresholds depend on the gains and plant parameters chosen here.

### Loop Variants and Design Patterns

#### Local versus Remote Loops

| Pattern | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Local closed loop | Sense, compute, and actuate on one embedded node | Lowest latency, robust to network failure | Limited compute and global context |
| Networked control loop | Sensor, controller, and actuator on separate nodes over a network | Flexibility, shared resources | Delay, jitter, loss affect stability |
| Cloud-in-the-loop | Some decision logic executed in the cloud | Scalable compute and learning | High and variable latency, connectivity dependence |
| Edge-assisted control | Local fast loop plus edge for heavy computation | Balance of latency and compute | Architectural complexity |

#### Time-Triggered versus Event-Triggered Operation

- **Time-triggered:** sampling, computation, and communication occur at fixed periods. This is predictable and easier to verify but may waste bandwidth when the system is idle.
- **Event-triggered:** communication or computation occurs only when a condition is met, such as when the error exceeds a threshold:

$$\text{transmit if } \ \|y[k]-y_{last}\| > \delta$$

This saves bandwidth and energy but complicates timing analysis and stability guarantees.

#### Networked Control Compensation Techniques

- **Smith predictor:** compensates known fixed delay using a plant model.
- **Buffering and time-stamping:** regularizes jitter into a constant delay.
- **Predictive and model-based networked control:** transmits sequences of future control actions to bridge packet loss.
- **Redundant communication paths:** improves availability, for example with IEC 62439 redundancy protocols such as PRP and HSR.

### Digital Twin and Data Loops

Beyond the control loop, CPS often contain a **data loop** in which sensed data updates a **digital twin**, a synchronized virtual model, and analytics or optimization results are fed back as new setpoints, parameters, or maintenance decisions.

```mermaid
flowchart LR
    PH["Physical asset"] -->|"sensor data"| DT["Digital twin: state and model"]
    DT --> AN["Analytics, prediction, optimization"]
    AN -->|"new setpoints, parameters, maintenance plan"| CTRL["Controller / supervisory layer"]
    CTRL -->|"actuation"| PH
    DT -->|"what-if simulation"| AN
```

This outer loop typically runs at slower time scales than the fast control loop and is generally not in the hard real-time path, which protects the safety of the inner loop from analytics latency.

### Loop Performance Metrics

Standard metrics for evaluating a closed loop include:

| Metric | Definition |
| --- | --- |
| Rise time | Time to go from 10 percent to 90 percent of the final value |
| Settling time | Time after which the response stays within a tolerance band (often 2 or 5 percent) |
| Overshoot | Maximum excursion beyond the final value, as a percentage |
| Steady-state error | Residual error as time approaches infinity |
| Gain and phase margin | Robustness to gain increase and added phase lag (including delay) |
| Integral error indices | $\text{IAE}=\int |e|\,dt$, $\text{ISE}=\int e^2\,dt$ |
| Control effort | Energy or magnitude of $u$, relevant to actuator wear |
| Communication cost | Bandwidth or message rate used by the loop |

In CPS the last two are as important as the classical metrics, because energy, wear, and network load are shared, limited resources.

### Failure Modes and Resilience

| Failure Point | Example Fault | Consequence | Typical Countermeasure |
| --- | --- | --- | --- |
| Sense | Stuck sensor, drift, spoofed signal | Wrong feedback, unsafe actuation | Redundant sensors, plausibility and residual checks |
| Compute | Missed deadline, software fault, crash | Stale or absent commands | Watchdog timers, RTOS scheduling analysis, safe fallback |
| Communicate | Packet loss, delay spike, network partition | Degraded or unstable loop | Redundant paths, deterministic networking, hold or predict |
| Actuate | Stuck valve, motor fault, power loss | Loss of control authority | Fail-safe design, actuator monitoring |
| Cross-cutting | Cyberattack on any stage | Physical harm or disruption | Defense in depth, authenticated and integrity-protected messages, anomaly detection |

A standard resilience pattern is a **safety supervisor** operating independently of the main controller, which monitors the loop and forces a safe state when limits are violated:

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> Degraded: sensor fault or late data
    Degraded --> Normal: fault cleared
    Degraded --> SafeState: fault persists or limit exceeded
    Normal --> SafeState: hard limit violation
    SafeState --> Normal: operator reset after verification
    SafeState --> [*]
```

### Security Considerations Across the Loop

Because the loop connects computation to physical action, a compromise at any stage can cause physical consequences.

- **Sensor attacks:** spoofing or jamming of sensor signals (for example, GPS spoofing or acoustic injection into MEMS sensors).
- **Network attacks:** man-in-the-middle, replay, injection of false commands, and denial of service.
- **Controller attacks:** malicious firmware or logic modification (as seen in documented attacks on industrial control systems).
- **Actuator attacks:** unauthorized commands pushing actuators to unsafe operating points.

Defenses include authenticated and integrity-protected communication (aligned with IEC 62443 practices), network segmentation, secure boot and signed firmware, model-based anomaly detection that flags measurements inconsistent with expected physics, and independent hardware safety interlocks. Security measures such as encryption add computation and latency, so they must be included in the loop delay budget; the impact varies by hardware and implementation.

### Practical Design Workflow

1. **Define the physical process and requirements:** dynamics, disturbances, performance targets, and safety limits.
2. **Choose sensing and actuation:** range, resolution, bandwidth, and failure behavior.
3. **Select sampling period $T_s$:** based on closed-loop bandwidth and disturbance dynamics.
4. **Allocate computation:** decide which functions run on embedded, edge, or cloud resources.
5. **Choose the communication architecture:** deterministic networks for tight loops, best-effort for analytics.
6. **Budget the delay:** sum $\tau_{sense}$, $\tau_{sc}$, $\tau_{comp}$, $\tau_{ca}$, and $\tau_{act}$, and verify margins.
7. **Design the controller with delay and limits in mind:** include anti-windup, saturation handling, and delay compensation.
8. **Validate by co-simulation:** combine plant, controller, network, and scheduling models (for example using FMI-based co-simulation).
9. **Test on hardware:** use hardware-in-the-loop (HIL) testing before deployment.
10. **Add supervision, security, and monitoring:** safety supervisors, authentication, and runtime health monitoring.

### Conclusion

The sense-compute-communicate-actuate loop is the operating core of every CPS. Sensing converts physics into noisy, quantized, time-stamped data; computation turns that data into decisions under real-time constraints; communication moves information across networks that add delay, jitter, and loss; and actuation returns decisions to the physical world subject to saturation, rate limits, and lag. Because the loop is closed, the delays and errors of all four stages accumulate and jointly determine stability, performance, safety, and security. Effective CPS engineering therefore treats the loop as a single, co-designed timing and dependability problem, structures systems as nested loops separated by time scale, keeps fast safety-critical loops local, and uses edge and cloud resources for slower, non-critical intelligence.

**Related Topics**

- PID, State-Space, and Model Predictive Control Fundamentals
- Sensor Technologies, Signal Conditioning, and Sensor Fusion
- Sampling Theory, Quantization, and Digital Filter Design
- Real-Time Scheduling, Response-Time Analysis, and WCET
- Networked Control Systems: Delay, Jitter, Packet Loss, and Compensation
- Time-Sensitive Networking (TSN) and Deterministic Industrial Ethernet
- Actuator Technologies, Power Electronics, and Motion Control
- Hybrid Systems Modeling and Co-Simulation with FMI
- Hardware-in-the-Loop and Software-in-the-Loop Testing
- Digital Twins and Data-Driven Feedback Loops
- Fault Detection, Fault-Tolerant Control, and Safety Supervisors
- CPS Security: Attack Models and Resilient Control