## Physical Dynamics, Timing, and Uncertainty


### Overview

A Cyber-Physical System (CPS) is a tight integration of computation, networking, and physical processes, where embedded computers and networks monitor and control physical processes, usually with feedback loops in which physical processes affect computation and vice versa. In Industry 4.0 settings (smart factories, robotic cells, process plants, smart grids), three properties determine whether such a system behaves correctly:

1. **Physical dynamics**: how the physical plant evolves continuously in time according to the laws of physics.
2. **Timing**: when computation, communication, sensing, and actuation happen relative to physical time.
3. **Uncertainty**: the unavoidable gap between the model the software reasons about and the real world it acts on.

Unlike pure software, where correctness is usually defined by *what* is computed, CPS correctness depends on *what is computed, when it is computed, and how the physical world responds*. A correct value delivered late can be as harmful as a wrong value.

**Key Points**

- Physical processes evolve in continuous, real (Newtonian) time; software executes in discrete, logical steps.
- The boundary between these two worlds (sensors, ADCs, DACs, actuators, networks) is where most CPS design difficulty arises.
- Timing is a functional property of a CPS, not just a performance metric.
- Uncertainty enters through sensors, actuators, models, environment, computation, and communication, and must be handled explicitly by design.

---

### Physical Dynamics

#### Continuous-Time State-Space Models

Physical plants are commonly modeled with ordinary differential equations (ODEs). A general nonlinear model is:

$$\dot{x}(t) = f(x(t), u(t), w(t)), \qquad y(t) = h(x(t), u(t), v(t))$$

where:

- $x(t) \in \mathbb{R}^n$ is the **state** (e.g., position, velocity, temperature, tank level).
- $u(t) \in \mathbb{R}^m$ is the **control input** (e.g., motor voltage, valve opening).
- $w(t)$ is the **process disturbance** (e.g., load changes, friction variation).
- $y(t) \in \mathbb{R}^p$ is the **measured output**.
- $v(t)$ is the **measurement noise**.

For a **Linear Time-Invariant (LTI)** system, this reduces to:

$$\dot{x}(t) = Ax(t) + Bu(t), \qquad y(t) = Cx(t) + Du(t)$$

The eigenvalues of $A$ determine open-loop stability: the system is asymptotically stable if all eigenvalues have strictly negative real parts.

#### Example: DC Motor Speed Model

A simplified armature-controlled DC motor with angular velocity $\omega$ and armature current $i$:

$$J\dot{\omega} = K_t i - b\omega, \qquad L\dot{i} = -Ri - K_e\omega + V$$

Choosing $x = [\omega, i]^T$ and $u = V$:

$$A = \begin{bmatrix} -\frac{b}{J} & \frac{K_t}{J} \\ -\frac{K_e}{L} & -\frac{R}{L} \end{bmatrix}, \qquad B = \begin{bmatrix} 0 \\ \frac{1}{L} \end{bmatrix}, \qquad C = \begin{bmatrix} 1 & 0 \end{bmatrix}$$

This is the plant behind conveyor drives, robot joints, and spindle controllers in factory automation.

#### Discrete-Time Models for Digital Control

A digital controller observes and acts only at sampling instants $t_k = kT_s$, where $T_s$ is the sampling period. Assuming a zero-order hold (ZOH) on the input, the LTI plant discretizes exactly to:

$$x_{k+1} = A_d x_k + B_d u_k, \qquad A_d = e^{AT_s}, \quad B_d = \int_0^{T_s} e^{A\tau}\,d\tau\, B$$

The choice of $T_s$ trades off control performance against computational and network load. A common rule of thumb is to sample 10 to 30 times faster than the closed-loop bandwidth (a heuristic, not a guarantee; the right value depends on the plant and requirements).

#### Sampling and Aliasing

By the Nyquist-Shannon sampling theorem, a signal with maximum frequency $f_{max}$ must be sampled at $f_s > 2f_{max}$ to be reconstructed without aliasing. Sensors that pick up high-frequency noise (motor PWM switching, vibration) can alias into the control band if not filtered by an analog **anti-aliasing filter** before the ADC.

#### Hybrid Systems

Many CPS combine continuous dynamics with discrete mode changes (a valve opens, a gear shifts, a PLC state machine transitions). These are modeled as **hybrid automata**: a finite set of discrete modes, each with its own continuous dynamics, and guarded transitions between modes.

```mermaid
stateDiagram-v2
    [*] --> Heating
    Heating --> Cooling : T >= T_high
    Cooling --> Heating : T <= T_low
    Heating : dT/dt = -a*T + b
    Cooling : dT/dt = -a*T
```

Hybrid behavior introduces phenomena absent in purely continuous or purely discrete systems, such as **Zeno behavior** (infinitely many mode switches in finite time) and **chattering** near guard boundaries.

#### Stability and Feedback

A **feedback controller** computes $u$ from measured $y$ to make the closed loop behave as desired. For state feedback $u = -Kx$, the closed loop is $\dot{x} = (A - BK)x$. Stability in the discrete-time case requires all eigenvalues of $A_d - B_dK$ to lie strictly inside the unit circle.

A standard controller in industry is **PID**:

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}, \qquad e(t) = r(t) - y(t)$$

**Example: Discrete PID with anti-windup (Python)**

```python
class PID:
    def __init__(self, kp, ki, kd, ts, u_min, u_max):
        self.kp, self.ki, self.kd, self.ts = kp, ki, kd, ts
        self.u_min, self.u_max = u_min, u_max
        self.integral = 0.0
        self.prev_error = 0.0

    def step(self, setpoint, measurement):
        error = setpoint - measurement
        self.integral += error * self.ts
        derivative = (error - self.prev_error) / self.ts
        self.prev_error = error

        u = self.kp * error + self.ki * self.integral + self.kd * derivative

        # Saturate the actuator command and back-calculate to limit integrator windup
        u_sat = max(self.u_min, min(self.u_max, u))
        if u != u_sat and self.ki != 0.0:
            self.integral -= (u - u_sat) / self.ki
        return u_sat
```

Note that this implementation silently assumes each `step()` call occurs exactly $T_s$ apart. In a real system that assumption is a timing property that must be enforced, which motivates the next section.

**Key Points**

- Plants are modeled in continuous time; digital controllers act on discretized models.
- The sampling period $T_s$ is a fundamental design parameter linking physics to computation.
- Hybrid models capture the interplay of discrete logic and continuous dynamics.
- Stability must be analyzed for the closed loop, including the effects of sampling and delay.

---

### Timing

#### Why Timing Is a Correctness Property

In conventional software, execution time is an implementation detail abstracted away by the programming model. In CPS, the physical process does not wait for the computer. If a control computation is late, the plant has continued evolving under stale input.

#### Timing Quantities

| Quantity | Definition | Effect on control |
| --- | --- | --- |
| **Sampling period** $T_s$ | Nominal interval between samples | Sets control bandwidth and load |
| **Sampling jitter** | Deviation of actual sampling instants from $kT_s$ | Injects effective noise; degrades stability margins |
| **Sensor-to-actuator latency** (input-output delay) $\tau$ | Time from sampling to actuation | Reduces phase margin |
| **Response time** | Time from task release to completion | Determines whether deadlines are met |
| **WCET** | Worst-Case Execution Time of a task | Basis for schedulability analysis |
| **Network delay/jitter** | Transmission and queuing variability | Adds variable delay in networked control |
| **Clock drift/offset** | Divergence between distributed clocks | Breaks coordinated sampling and actuation |

#### Effect of Delay on Stability

A pure time delay $\tau$ has transfer function $e^{-s\tau}$, with unit gain and phase lag $-\omega\tau$ radians. It leaves the magnitude response unchanged but erodes phase margin $PM$. The maximum tolerable delay for a loop crossing over at frequency $\omega_c$ with phase margin $PM$ (in radians) is approximately:

$$\tau_{max} \approx \frac{PM}{\omega_c}$$

This is a first-order estimate for a single-crossover loop and should be verified against the full model. It shows why higher-bandwidth loops tolerate less delay.

#### Real-Time Tasks and Deadlines

A periodic real-time task $\tau_i$ is characterized by period $T_i$, worst-case execution time $C_i$, and relative deadline $D_i$ (commonly $D_i = T_i$). Deadlines are classified by consequence:

- **Hard real-time**: a missed deadline is a failure (e.g., airbag deployment, servo current loop).
- **Firm real-time**: a late result is useless but the system tolerates occasional misses.
- **Soft real-time**: a late result has degraded but nonzero value (e.g., HMI updates).

Processor utilization for $n$ periodic tasks:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

Under **Rate-Monotonic (RM)** fixed-priority scheduling (shorter period means higher priority) with $D_i = T_i$, a sufficient (not necessary) schedulability test is the Liu and Layland bound:

$$U \le n\left(2^{1/n} - 1\right)$$

which approaches $\ln 2 \approx 0.693$ as $n \to \infty$. Under **Earliest Deadline First (EDF)** with $D_i = T_i$ on a single processor, the task set is schedulable if and only if $U \le 1$.

**Example: Worked schedulability check**

Three tasks: $(C_1, T_1) = (1, 4)$, $(C_2, T_2) = (2, 8)$, $(C_3, T_3) = (1, 10)$ in milliseconds.

$$U = \frac{1}{4} + \frac{2}{8} + \frac{1}{10} = 0.25 + 0.25 + 0.10 = 0.60$$

The RM bound for $n = 3$ is $3(2^{1/3} - 1) \approx 0.780$. Since $0.60 \le 0.780$, the set is schedulable under RM. Under EDF, $0.60 \le 1$ also passes.

#### Logical Execution Time and Time-Triggered Design

Two architectural strategies reduce timing unpredictability:

- **Time-triggered architecture (TTA)**: actions are initiated by a globally synchronized clock according to a static schedule rather than by asynchronous events, giving deterministic latency and jitter.
- **Logical Execution Time (LET)**: inputs are read at the task's release time and outputs are written at its deadline, regardless of when the computation actually finishes inside that window. This decouples observable timing from actual execution time and yields deterministic I/O behavior.

```mermaid
sequenceDiagram
    participant P as Physical Plant
    participant S as Sensor / ADC
    participant C as Controller Task
    participant A as Actuator / DAC
    P->>S: physical signal y(t)
    S->>C: sample at t_k (jitter possible)
    Note over C: compute u_k (execution time C_i)
    C->>A: output u_k
    Note over S,A: total latency tau = sensing + compute + comm + actuation
    A->>P: applied input u(t) (ZOH)
```

#### Time Synchronization in Distributed CPS

Distributed factory systems (multiple PLCs, drives, and sensors) require a shared notion of time for coordinated motion and time-stamped data.

- **IEEE 1588 Precision Time Protocol (PTP)** synchronizes clocks over Ethernet, typically to sub-microsecond accuracy with hardware timestamping (achievable accuracy depends on hardware and network topology).
- **Time-Sensitive Networking (TSN)**, a set of IEEE 802.1 standards, adds time-aware scheduling (802.1Qbv), frame preemption (802.1Qbu/802.3br), and time synchronization (802.1AS) to Ethernet for bounded-latency traffic.
- Industrial fieldbuses such as EtherCAT and PROFINET IRT achieve cyclic deterministic communication through their own scheduling mechanisms.

**Example: Measuring loop jitter in a periodic task (C, POSIX)**

```c
#define _GNU_SOURCE
#include <time.h>
#include <stdio.h>

#define PERIOD_NS 1000000L  /* 1 ms control period */

static void timespec_add_ns(struct timespec *t, long ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) { t->tv_nsec -= 1000000000L; t->tv_sec++; }
}

int main(void) {
    struct timespec next, now;
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (int k = 0; k < 10000; k++) {
        timespec_add_ns(&next, PERIOD_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        clock_gettime(CLOCK_MONOTONIC, &now);
        long jitter_ns = (now.tv_sec - next.tv_sec) * 1000000000L
                       + (now.tv_nsec - next.tv_nsec);
        /* record jitter_ns; then read sensors, compute control law, write actuators */
        if (jitter_ns > 100000L)
            fprintf(stderr, "iteration %d: wake-up latency %ld ns\n", k, jitter_ns);
    }
    return 0;
}
```

Using an absolute time (`TIMER_ABSTIME`) avoids cumulative drift that would occur with relative sleeps. Achievable jitter depends heavily on the OS: a general-purpose kernel typically shows far larger worst-case latency than a PREEMPT_RT-patched Linux or an RTOS (the specific numbers vary by hardware and configuration).

**Key Points**

- Latency and jitter directly erode control stability and performance.
- Schedulability analysis (RM, EDF) with WCET bounds is used to give timing guarantees.
- Time-triggered and LET architectures trade flexibility for predictability.
- Distributed CPS need synchronized clocks (PTP, TSN) for coordinated action.

---

### Uncertainty

#### Sources of Uncertainty

| Category | Source | Example |
| --- | --- | --- |
| **Sensing** | Noise, bias, quantization, drift, dropouts | Thermocouple noise; encoder quantization; MEMS gyro bias drift |
| **Actuation** | Saturation, deadband, backlash, wear | Valve stiction; gear backlash |
| **Model** | Unmodeled dynamics, parameter variation | Payload mass changes; temperature-dependent resistance |
| **Environment** | External disturbances, unpredictable events | Human entering a robot cell; supply voltage sag |
| **Computation** | Execution-time variability, floating-point error | Cache effects altering WCET |
| **Communication** | Delay, packet loss, reordering | Wireless interference in a factory floor |
| **Adversarial** | Malicious tampering | Spoofed sensor readings (a security concern that manifests as physical uncertainty) |

It is useful to separate **aleatory uncertainty** (irreducible randomness, such as thermal noise) from **epistemic uncertainty** (lack of knowledge, reducible in principle by better models or more data).

#### Modeling Uncertainty

**Stochastic models.** Add process noise $w_k$ and measurement noise $v_k$ to the discrete model:

$$x_{k+1} = A_d x_k + B_d u_k + w_k, \quad y_k = C x_k + v_k, \quad w_k \sim \mathcal{N}(0, Q),\ v_k \sim \mathcal{N}(0, R)$$

**Bounded (set-based) models.** Assume $\|w\| \le \bar{w}$ and design for the worst case, as in robust and tube-based control.

**Parametric uncertainty.** Parameters lie in known intervals, for example $J \in [J_{min}, J_{max}]$.

#### State Estimation: The Kalman Filter

When the state is not directly measurable and measurements are noisy, an observer estimates it. For the linear-Gaussian model above, the **Kalman filter** is the minimum-variance estimator.

Prediction:

$$\hat{x}_{k|k-1} = A_d \hat{x}_{k-1|k-1} + B_d u_{k-1}, \qquad P_{k|k-1} = A_d P_{k-1|k-1} A_d^T + Q$$

Update:

$$K_k = P_{k|k-1}C^T\left(CP_{k|k-1}C^T + R\right)^{-1}$$



$$\hat{x}_{k|k} = \hat{x}_{k|k-1} + K_k\left(y_k - C\hat{x}_{k|k-1}\right), \qquad P_{k|k} = (I - K_kC)P_{k|k-1}$$

**Example: 1-D Kalman filter for a noisy position sensor (Python/NumPy)**

```python
import numpy as np

# Constant-velocity model: state = [position, velocity]
Ts = 0.01
Ad = np.array([[1, Ts],
               [0, 1]])
C = np.array([[1, 0]])              # only position is measured
Q = np.diag([1e-5, 1e-3])           # process noise covariance (tuning parameter)
R = np.array([[0.05]])              # measurement noise covariance

x_hat = np.zeros((2, 1))
P = np.eye(2)

def kalman_step(y):
    global x_hat, P
    # Predict
    x_pred = Ad @ x_hat
    P_pred = Ad @ P @ Ad.T + Q
    # Update
    S = C @ P_pred @ C.T + R
    K = P_pred @ C.T @ np.linalg.inv(S)
    x_hat = x_pred + K @ (y - C @ x_pred)
    P = (np.eye(2) - K @ C) @ P_pred
    return x_hat.flatten()
```

In practice $Q$ and $R$ are rarely known exactly and are commonly tuned empirically (estimating them from data is itself an uncertainty problem). For nonlinear plants, extensions such as the Extended Kalman Filter (EKF), Unscented Kalman Filter (UKF), or particle filters are used, at the cost of losing the optimality guarantee.

#### Robustness Metrics

- **Gain margin and phase margin**: how much loop gain or phase lag can be added before instability.
- **Sensitivity function** $S(s) = \dfrac{1}{1 + L(s)}$ and **complementary sensitivity** $T(s) = \dfrac{L(s)}{1 + L(s)}$, where $L(s)$ is the loop transfer function. They satisfy $S + T = 1$, so disturbance rejection and noise attenuation cannot both be made ideal at the same frequency.
- **$H_\infty$ norm**: peak gain across frequency, used to bound worst-case amplification of disturbances.

#### Handling Communication Uncertainty

In Networked Control Systems (NCS), the control loop is closed over a network with variable delay and possible packet loss. Common mitigation strategies:

- Time-stamp measurements and use **delay-compensating predictors**.
- Design for a **bounded number of consecutive dropouts** (weakly-hard constraints, such as at most $m$ misses in any $k$ consecutive activations).
- Apply **event-triggered** or **self-triggered** control to reduce network load while retaining guarantees.
- Provide a **safe fallback** (hold last value, decay to a safe state, or switch to a local backup controller) on timeout.

#### Uncertainty in Machine-Learning Components

Industry 4.0 systems increasingly embed learned components (vision-based defect detection, predictive maintenance). These add **distribution shift** and **out-of-distribution** risk: a model behaves unpredictably on inputs unlike its training data. Common mitigations include runtime monitors, confidence calibration, and a verified fallback controller (the "simplex" architecture). Formal guarantees for learned components are limited and remain an active research area.

**Key Points**

- Uncertainty is intrinsic to CPS and must be modeled and budgeted for, not ignored.
- State estimators (Kalman, EKF, UKF) fuse noisy sensor data with a dynamic model.
- Robust design tolerates bounded model error; stochastic design optimizes expected performance.
- Network delay and loss require explicit compensation and fallback strategies.

---

### Interaction of Dynamics, Timing, and Uncertainty

These three concerns are coupled rather than independent:

- **Timing affects dynamics**: added delay changes the effective closed-loop dynamics and can destabilize a previously stable design.
- **Uncertainty affects timing**: variable execution time, cache behavior, and network contention make timing uncertain, so deadlines must be established against WCET bounds rather than average cases.
- **Dynamics affect timing requirements**: faster plants (small time constants) require shorter periods and tighter latency budgets.
- **Timing affects estimation**: irregular sampling intervals make a fixed-$T_s$ Kalman model incorrect unless the model is updated with the actual elapsed time.

```mermaid
flowchart LR
    D[Physical Dynamics] -->|sets required rates and latency budgets| T[Timing]
    T -->|delay and jitter alter closed-loop behavior| D
    U[Uncertainty] -->|execution and network variability| T
    U -->|noise, disturbances, model error| D
    D -->|state sensitivity limits tolerable error| U
```

#### Example: Closed-Loop Simulation with Delay and Noise (Python)

```python
import numpy as np

def simulate(delay_steps, noise_std, Ts=0.01, T_end=5.0, seed=0):
    rng = np.random.default_rng(seed)
    # First-order plant: dx/dt = -x + u, discretized exactly (ZOH)
    a = np.exp(-Ts)
    b = 1 - np.exp(-Ts)
    kp, ki = 8.0, 20.0

    n = int(T_end / Ts)
    x, integ = 0.0, 0.0
    u_buffer = [0.0] * (delay_steps + 1)   # models sensor-to-actuator latency
    ref = 1.0
    ys = np.zeros(n)

    for k in range(n):
        y_meas = x + rng.normal(0.0, noise_std)      # noisy measurement
        e = ref - y_meas
        integ += e * Ts
        u = kp * e + ki * integ
        u_buffer.append(u)
        u_applied = u_buffer.pop(0)                  # delayed actuation
        x = a * x + b * u_applied
        ys[k] = x
    return ys

y_nominal = simulate(delay_steps=0, noise_std=0.0)
y_delayed_noisy = simulate(delay_steps=15, noise_std=0.05)
# Compare the two: the delayed, noisy loop shows larger overshoot and oscillation,
# and for sufficiently large delay_steps this configuration becomes unstable.
```

**Output** (qualitative; exact values depend on parameters and platform)

- Nominal case: smooth rise to the reference with modest overshoot.
- Delay of 15 samples (150 ms) plus noise: increased overshoot, sustained oscillation, and possible divergence, demonstrating that a design validated with ideal timing may fail under realistic conditions.

---

### Design and Verification Practices

1. **Co-design control and scheduling.** Choose $T_s$, priorities, and deadlines jointly with controller design, and evaluate the closed-loop cost as a function of measured latency and jitter.
2. **Budget the end-to-end latency.** Allocate delay across sensing, communication, computation, and actuation, then verify each stage against its budget.
3. **Bound the worst case.** Use WCET analysis, network calculus, or measurement with safety margins for timing; use robust margins for model error.
4. **Validate in the loop.** Progress through Model-in-the-Loop (MiL), Software-in-the-Loop (SiL), Processor-in-the-Loop (PiL), and Hardware-in-the-Loop (HiL) testing, injecting realistic delays, noise, and faults at each stage.
5. **Monitor at runtime.** Deploy deadline-miss counters, watchdogs, plausibility checks on sensor data, and residual-based anomaly detectors comparing estimator predictions with measurements.
6. **Design for graceful degradation.** Define safe states and fallback controllers for each failure mode (missed deadline, lost sensor, network partition).
7. **Use appropriate tools.** Modeling and simulation environments (MATLAB/Simulink, Modelica-based tools, Ptolemy II), co-simulation via the Functional Mock-up Interface (FMI), timing analysis tools, and formal verification of hybrid systems (for example, reachability analysis) support these steps.

**Conclusion**

Physical dynamics define what must be controlled and how quickly the plant reacts; timing determines whether computation and communication can keep pace with those dynamics; uncertainty ensures that no model, clock, sensor, or network is ever perfect. A robust CPS treats all three as first-class design concerns: model the physics, enforce and verify timing, and explicitly estimate and tolerate uncertainty, validating the combined behavior through simulation and in-the-loop testing before deployment.

---

### Related Topics

- Discrete-time control theory and the z-transform
- Real-time operating systems (RTOS) and PREEMPT_RT Linux
- Worst-Case Execution Time (WCET) analysis techniques
- Time-Sensitive Networking (IEEE 802.1 TSN) configuration
- IEEE 1588 PTP deployment in industrial networks
- Networked Control Systems and event-triggered control
- Extended and Unscented Kalman Filters, particle filters
- Robust control, $H_\infty$ synthesis, and Model Predictive Control (MPC)
- Hybrid automata and formal verification of CPS
- Hardware-in-the-Loop (HiL) testing and FMI co-simulation
- Digital twins for Industry 4.0
- Safety and security of CPS: fault tolerance, resilience, and attack detection