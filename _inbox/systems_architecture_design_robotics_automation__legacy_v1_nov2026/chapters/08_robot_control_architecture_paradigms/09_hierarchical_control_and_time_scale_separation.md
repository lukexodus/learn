## Hierarchical Control and Time Scale Separation


### Scope and Context

**Hierarchical control** organizes a control system into levels, where each level operates at a distinct **time scale**, spatial scope, and abstraction. Higher levels reason about goals, tasks, and long horizons at low update rates; lower levels regulate fast physical dynamics at high rates. Each level treats the level below as an approximately "settled" actuator that accepts setpoints, and treats the level above as a source of slowly changing references. **Time scale separation** is the design principle that justifies this decomposition: when fast dynamics settle much faster than slow dynamics evolve, the two can be analyzed and designed nearly independently.

The pattern appears throughout robotics: cascaded current, velocity, and position loops in servo drives; whole-body controllers beneath motion planners; three-layer architectures; NASREM and 4D/RCS-style reference models; and fleet management above per-robot autonomy.

**Terminology refresher:**

- **Cascade control**: A structure where the output of an outer (slow) controller is the setpoint for an inner (fast) controller.
- **Bandwidth ($\omega_b$)**: The frequency up to which a closed loop tracks its reference reasonably well (often the frequency where closed-loop gain falls to $-3$ dB).
- **Singular perturbation**: A mathematical framework for systems with fast and slow state variables, separating them via a small parameter $\varepsilon$.
- **Quasi-steady-state**: The approximation that fast states have converged to their equilibrium given the current slow states.
- **Abstraction level**: The granularity of the representation used at a level (joint torques, Cartesian poses, symbolic tasks).
- **Receding horizon**: Repeatedly solving a finite-horizon optimization and applying only the first portion of the solution.

---

### 1. Why Hierarchies Work

| Concern | How hierarchy addresses it |
| --- | --- |
| Computational cost of global optimization | Slow, expensive reasoning runs rarely; fast layers use cheap computation |
| Different model fidelity needs | Detailed dynamics only where fast; coarse abstractions where slow |
| Latency of deliberation | Fast reflexes and feedback never wait for planners |
| Complexity management | Each level has a bounded responsibility and interface |
| Modularity and reuse | Levels can be developed, tested, and replaced independently |
| Fault containment | Failures handled at the lowest capable level; escalation only when needed |

Costs of hierarchy: information loss across abstraction boundaries, sub-optimality relative to a monolithic joint optimization, interface and consistency burdens, and potential instability if the separation assumption is violated.

---

### 2. Canonical Hierarchy for a Mobile Manipulator

```mermaid
flowchart TB
    L5[Level 5: Mission and Task Planning<br/>seconds to minutes, ~0.1 Hz or on demand]
    L4[Level 4: Task Sequencing and Execution Monitoring<br/>~1 to 20 Hz]
    L3[Level 3: Motion and Trajectory Planning<br/>~10 to 100 Hz replanning]
    L2[Level 2: Whole-Body and Cartesian Control<br/>~100 Hz to 1 kHz]
    L1[Level 1: Joint Servo Loops - velocity and position<br/>~1 to 5 kHz]
    L0[Level 0: Current / Torque Loops and Power Stage<br/>~10 to 50 kHz]
    L5 -->|goals, task plan| L4
    L4 -->|skill calls, parameters| L3
    L3 -->|trajectory references| L2
    L2 -->|joint references| L1
    L1 -->|current references| L0
    L0 --> PLANT[Motors and Mechanics]
    PLANT --> L0
    L0 -->|feedback| L1
    L1 -->|feedback| L2
    L2 -->|state, contact| L3
    L3 -->|status| L4
    L4 -->|failure, replan request| L5
```

| Level | Typical rate | Representation | Typical method |
| --- | --- | --- | --- |
| Mission / task planning | On demand | Symbols, goals, resources | PDDL, HTN, scheduling |
| Sequencing / monitoring | 1 to 20 Hz | Skill states, events | Behavior trees, state machines |
| Motion / trajectory planning | 10 to 100 Hz | Configuration space, paths | Sampling planners, optimization, MPC |
| Whole-body / Cartesian control | 100 Hz to 1 kHz | Task-space errors, dynamics | Operational-space control, inverse dynamics |
| Joint servo | 1 to 5 kHz | Joint position, velocity | PID, feedforward |
| Current / torque | 10 to 50 kHz | Phase currents, voltages | Field-oriented control |

Rates are typical ranges and vary widely by platform.

---

### 3. Time Scale Separation Theory

#### 3.1 Bandwidth Ratio Rule

For a cascade of an inner loop with closed-loop bandwidth $\omega_{in}$ and an outer loop with bandwidth $\omega_{out}$, a common design rule of thumb is

$$\frac{\omega_{in}}{\omega_{out}} \gtrsim 3 \text{ to } 10$$

[rule of thumb; the required ratio depends on plant dynamics, delay, and desired stability margins]. Under this condition the outer loop can approximate the inner loop as a unity gain (or a simple lag) and design proceeds using the reduced model.

#### 3.2 Singular Perturbation Formulation

Consider slow states $x$ and fast states $z$:

$$\dot{x} = f(x, z, u), \qquad \varepsilon\,\dot{z} = g(x, z, u), \qquad 0 < \varepsilon \ll 1$$

The **reduced (slow) model** is obtained by setting $\varepsilon = 0$ and solving $0 = g(x, z, u)$ for $z = h(x, u)$, provided the root is isolated and the fast dynamics are stable:

$$\dot{x} = f\big(x, h(x,u), u\big)$$

The **boundary-layer (fast) model**, in the stretched time $\tau = t/\varepsilon$, is

$$\frac{dz}{d\tau} = g\big(x, z, u\big) \quad (x \text{ frozen})$$

Tikhonov's theorem states, under stability of the boundary layer and suitable regularity, that the true solution approaches the reduced-model solution as $\varepsilon \to 0$ after an initial transient. This justifies designing the slow controller on the reduced model and the fast controller on the boundary-layer model separately, with the caveat that finite $\varepsilon$ requires verifying margins [standard result in singular perturbation theory; conditions must be checked for the specific system].

#### 3.3 Cascade Example: Motor Position Control

A DC-motor-like servo has electrical dynamics (fast) and mechanical dynamics (slow):

$$L\,\dot{i} = -R\,i - K_e\,\omega + v, \qquad J\,\dot{\omega} = K_t\,i - b\,\omega - \tau_L$$

The electrical time constant is $\tau_e = L/R$ and the mechanical one is $\tau_m \approx J R/(K_t K_e + bR)$ (approximate, ignoring load).

**Example**: With $L = 2\ \text{mH}$, $R = 1\ \Omega$: $\tau_e = 2\ \text{ms}$. With $J = 5\times10^{-4}\ \text{kg m}^2$, $K_t = K_e = 0.1$, $b \approx 0$: $\tau_m \approx (5\times10^{-4})(1)/(0.01) = 0.05\ \text{s}$. The ratio $\tau_m/\tau_e = 25$, so treating the current loop as instantaneous when designing the velocity loop is reasonable. In practice, the current loop is closed with a bandwidth of several kHz, making the separation even larger.

Cascade design sequence (inner to outer):

1. Close the **current loop** to a bandwidth $\omega_i$ (for example, $2\pi \cdot 1000\ \text{rad/s}$).
2. Treat it as approximately unity; close the **velocity loop** with $\omega_v \approx \omega_i/(5 \text{ to } 10)$.
3. Close the **position loop** with $\omega_p \approx \omega_v/(5 \text{ to } 10)$.

For the numbers above: $\omega_i = 6283\ \text{rad/s}$, $\omega_v \approx 800\ \text{rad/s}$ (about 127 Hz), $\omega_p \approx 100\ \text{rad/s}$ (about 16 Hz).

```python
import numpy as np

class PID:
    def __init__(self, kp, ki, kd, umin, umax, tau_d=0.0):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.umin, self.umax, self.tau_d = umin, umax, tau_d
        self.i = 0.0; self.prev_e = 0.0; self.d = 0.0

    def step(self, ref, meas, dt):
        e = ref - meas
        self.i = np.clip(self.i + e * dt, self.umin / max(self.ki, 1e-9), self.umax / max(self.ki, 1e-9)) if self.ki else 0.0
        alpha = dt / (self.tau_d + dt) if self.tau_d > 0 else 1.0
        self.d += alpha * ((e - self.prev_e) / dt - self.d)          # filtered derivative
        self.prev_e = e
        return float(np.clip(self.kp * e + self.ki * self.i + self.kd * self.d, self.umin, self.umax))

# Cascaded loops running at different rates (multi-rate scheduling)
pos_pid = PID(kp=100.0, ki=0.0, kd=0.0, umin=-50.0, umax=50.0)     # -> velocity reference (rad/s)
vel_pid = PID(kp=0.5,  ki=5.0, kd=0.0, umin=-10.0, umax=10.0)      # -> current reference (A)

def control_tick(k, q_ref, q, w, i_ref_prev, w_ref_prev):
    # position loop every 10th tick (1 kHz), velocity loop every tick (10 kHz)
    w_ref = pos_pid.step(q_ref, q, 1e-3) if k % 10 == 0 else w_ref_prev
    i_ref = vel_pid.step(w_ref, w, 1e-4)
    return w_ref, i_ref
```

The outer loop's output is held between updates (zero-order hold), and limits at each level (velocity limit from the position loop, current limit from the velocity loop) implement **reference saturation**, protecting the inner level.

---

### 4. Multi-Rate Scheduling and Interfaces

#### 4.1 Rate Relationships

Choose rates as integer multiples so that outer updates align with inner ticks, avoiding beat effects and simplifying scheduling:

$$T_{out} = m\,T_{in}, \qquad m \in \mathbb{Z}_{\ge 1}$$

**Example**: Current loop at 20 kHz ($T = 50\ \mu s$), velocity loop at 5 kHz ($m=4$), position loop at 1 kHz ($m=5$ relative to velocity, 20 relative to current), trajectory generator at 250 Hz.

#### 4.2 Interface Between Rates

| Direction | Interface concern | Practice |
| --- | --- | --- |
| Slow to fast (references) | Steps in reference excite the fast loop | Trajectory smoothing, rate limiting, interpolation of setpoints |
| Fast to slow (feedback) | Aliasing, noise | Low-pass filtering or averaging before decimation |
| Both | Timestamp mismatch | Timestamped messages, latest-valid buffers with staleness checks |

**Reference interpolation**: If the outer level updates at $T_{out}$ and the inner at $T_{in}$, linear interpolation of the reference between outer samples,

$$r(t) = r_k + \frac{r_{k+1} - r_k}{T_{out}}\,(t - kT_{out}),$$

reduces the step disturbance on the inner loop. Interpolation adds up to one outer period of latency unless extrapolation is used.

**Decimation from fast to slow**: Filtering before downsampling prevents aliasing. A simple moving average over $m$ samples has a first null at $f_{in}/m$, which coincides with the outer Nyquist-related rate when $m$ equals the rate ratio.

#### 4.3 Data Ownership

Each signal has a single writer. Higher levels write **references and modes** downward; lower levels write **state estimates and status** upward. Shared state uses timestamps and validity flags, and stale data triggers a defined fallback rather than being silently used.

---

### 5. Stability Considerations Across Levels

#### 5.1 Loss of Separation

When the rate ratio is too small, the inner loop's dynamics interact with the outer loop, reducing phase margin and potentially causing oscillation. If the inner closed loop is approximated by a first-order lag $G_{in}(s) = 1/(\tau_{in}s + 1)$ with $\tau_{in} = 1/\omega_{in}$, and the outer loop has a proportional-integral structure with crossover $\omega_{c}$, the additional phase lag from the inner loop at the outer crossover is

$$\phi_{in}(\omega_c) = -\arctan(\omega_c\,\tau_{in}) = -\arctan\!\left(\frac{\omega_c}{\omega_{in}}\right)$$

**Example**: With a ratio $\omega_{in}/\omega_c = 5$, the lag is $\arctan(0.2) \approx 11.3^\circ$. With a ratio of 2, it is $\arctan(0.5) \approx 26.6^\circ$; with a ratio of 1, $45^\circ$, which usually consumes most of the available phase margin. This quantifies why ratios of 3 to 10 are used.

#### 5.2 Delays

Communication and computation delays $\tau_d$ between levels add lag of $\omega\,\tau_d$ radians. The loop containing a delay must have its bandwidth reduced or delay compensated:

$$\omega_c \lesssim \frac{\phi_{\text{budget}}}{\tau_d}$$

where $\phi_{\text{budget}}$ is the phase margin (in radians) allotted to the delay.

**Example**: With a 20 ms planner-to-controller delay and 10° (0.175 rad) allotted, the loop's crossover should be below $0.175/0.020 \approx 8.7\ \text{rad/s}$ (about 1.4 Hz). Faster behavior must be handled by a lower level with shorter delays.

#### 5.3 Saturation and Windup Across Levels

Inner-loop saturation (current limit, torque limit) breaks the assumption that the inner loop tracks references, so outer integrators can wind up. Mitigations:

- **Anti-windup** with back-calculation using the saturated output.
- **Reference limiting** at each level consistent with the inner level's capability (velocity and acceleration limits derived from torque limits).
- **Status feedback upward** (saturation flags) so that outer controllers freeze integrators or slow trajectories.

```python
def pi_with_backcalc(kp, ki, kt, e, u_prev_sat_error, integ, dt, umin, umax):
    """kt: back-calculation gain; u_prev_sat_error = (u_sat - u_unsat) from last step."""
    integ += (ki * e + kt * u_prev_sat_error) * dt
    u_unsat = kp * e + integ
    u_sat = max(umin, min(umax, u_unsat))
    return u_sat, integ, (u_sat - u_unsat)
```

#### 5.4 Nonlinear Coupling and Slow-Fast Interaction

For nonlinear systems, verifying the composite system requires more than checking each level: use **composite Lyapunov** arguments or small-gain conditions. A schematic result for singular perturbation systems states that if the reduced system and boundary-layer system are each stable with Lyapunov functions $V(x)$ and $W(x,z)$, then the composite function

$$\nu(x,z) = (1-d)\,V(x) + d\,W(x,z), \quad d \in (0,1)$$

can certify stability for $\varepsilon$ below a computable bound $\varepsilon^*$ [Khalil-style singular perturbation analysis; the bound must be derived for the specific system].

---

### 6. Hierarchical Structure of Planning and Control

#### 6.1 Planning Abstractions

| Level | Planning question | Horizon | Model |
| --- | --- | --- | --- |
| Task | What sequence of skills achieves the goal? | Minutes | Symbolic preconditions and effects |
| Route / path | Which path through free space? | 10 to 100 s | Geometric map |
| Trajectory | How to time-parameterize within limits? | 1 to 10 s | Kinematic and dynamic limits |
| Local / predictive | What input sequence in the next moments? | 0.1 to 2 s | Approximate dynamics |
| Feedback | What input now to reject the disturbance? | Instantaneous | Local linearization or none |

#### 6.2 Model Predictive Control as a Middle Layer

MPC bridges planning and feedback by solving, at each step and over horizon $N$,

$$\min_{u_{k:k+N-1}} \; \sum_{i=0}^{N-1} \ell(x_{k+i}, u_{k+i}) + \ell_f(x_{k+N}) \quad \text{s.t.} \; x_{k+i+1} = f(x_{k+i}, u_{k+i}),\; x \in \mathcal{X},\; u \in \mathcal{U}$$

applying only $u_k$. The MPC layer typically outputs references (velocity, acceleration, or wrench) to a faster tracking loop, not raw actuator signals, and its rate is bounded by solver time. Solve time must fit within the sample period with margin:

$$T_{solve,\max} \le \beta\,T_s, \qquad \beta \approx 0.5 \text{ to } 0.8$$

[design guideline; exact margin depends on scheduling and jitter], and a fallback (previous solution shifted, or a simple tracking law) is required when the solver misses its deadline.

#### 6.3 Hierarchical Task Decomposition

Task planners commonly use **hierarchical task networks**, where abstract tasks decompose into subtasks until primitive skills are reached. The decomposition mirrors the control hierarchy: each primitive maps to a skill that runs at the appropriate control level.

```mermaid
flowchart TD
    T[Task: restock shelf] --> N[navigate to storage]
    T --> P[pick pallet item]
    T --> N2[navigate to shelf]
    T --> PL[place item]
    P --> PD[detect item]
    P --> PG[plan grasp]
    P --> PM[move arm to pregrasp]
    P --> PC[close gripper]
    PM --> TR[trajectory generation]
    TR --> WB[whole-body controller]
    WB --> JS[joint servo loops]
```

---

### 7. Whole-Body and Task-Priority Control

Between motion planning and joint servos, **whole-body controllers** coordinate multiple objectives with strict or weighted priorities, another form of hierarchy (in priority rather than time).

For tasks $i = 1,\dots,n$ with Jacobians $J_i$ and desired task accelerations, a strict-priority solution uses null-space projection:

$$\dot{q} = J_1^{+}\dot{x}_1 + N_1\,J_2^{+}\dot{x}_2 + N_1 N_2\,J_3^{+}\dot{x}_3 + \dots, \qquad N_1 = I - J_1^{+}J_1$$

(with refinements such as $J_2$ replaced by $J_2 N_1$ to obtain exact hierarchical solutions; near singularities, damped pseudo-inverses are used). Higher-priority tasks (for example, joint limits, balance, collision avoidance) are satisfied first, and lower-priority tasks (end-effector tracking, posture) use the remaining freedom.

**Example**: A 7-DoF arm with an end-effector position task (3 DoF) has a 4-dimensional null space; a secondary posture task can act in that space without disturbing the end-effector motion (subject to singularities and limits).

This complements time-scale hierarchy: whole-body controllers often run at 100 Hz to 1 kHz, above the planner and below joint servos.

---

### 8. Hierarchy and Real-Time Partitioning

| Level | Execution context | Timing requirement |
| --- | --- | --- |
| Current / torque | Hardware peripherals or real-time core, interrupt-driven | Hard real-time, jitter in microseconds |
| Joint servo | Real-time OS task or drive firmware | Hard real-time |
| Whole-body control | Real-time process, priority scheduling, memory locked | Firm to hard real-time |
| Trajectory planning / MPC | Soft real-time, deadline monitoring, anytime fallback | Soft to firm |
| Sequencing | Medium priority, event-driven | Soft real-time |
| Mission planning | Best-effort, possibly off-board | Non-real-time |

**Illustrative utilization sketch** [Unverified; requires measurement on target]:

| Task | Period | WCET | Utilization |
| --- | --- | --- | --- |
| Current loop (drive firmware) | 50 µs | 10 µs | 0.200 |
| Velocity loop | 200 µs | 15 µs | 0.075 |
| Position and whole-body loop | 1 ms | 250 µs | 0.250 |
| MPC / trajectory update | 10 ms | 3 ms | 0.300 |

The current and velocity loops typically run on a dedicated drive processor, separate from the main computer. On the main computer the total utilization is about 0.55, which under rate-monotonic scheduling for $n = 2$ tasks (bound $2(2^{1/2}-1) \approx 0.828$) is acceptable, though shared buses, interrupts, and blocking must be accounted for.

Important practices: fix priorities by rate (shorter period, higher priority), avoid dynamic allocation and blocking in fast loops, isolate cores, timestamp inter-level messages, and measure worst-case latency and jitter under load.

---

### 9. Fault Handling and Escalation in Hierarchies

Failures are handled at the **lowest level with sufficient authority and information**, escalating upward only when necessary.

| Fault | Level of detection and response | Response |
| --- | --- | --- |
| Overcurrent, overtemperature | Current / torque loop, drive | Immediate limiting or shutdown |
| Encoder disagreement, following error | Joint servo | Protective stop, report upward |
| Trajectory infeasibility | Motion planner | Replan, slow down |
| Skill failure (grasp slipped) | Sequencer | Retry, alternate parameters |
| Repeated failures or blocked route | Task planner | Replan task |
| Communication loss upward | Every level | Local timeout: hold, decelerate, or safe stop |

```mermaid
flowchart BT
    F0[Level 0 fault: overcurrent] -->|handled locally, report| F1[Level 1: servo protective stop]
    F1 -->|following error persists| F2[Level 2: whole-body controller freezes motion]
    F2 -->|cannot track trajectory| F3[Level 3: replan trajectory]
    F3 -->|no feasible trajectory| F4[Level 4: retry or alternate skill]
    F4 -->|retries exhausted| F5[Level 5: replan task or request help]
    F5 -->|no plan| SS[Safe state]
```

**Design rules**

- **Timeouts at every interface**: If references stop arriving, a lower level decays to a safe output (zero velocity, hold) within a bounded time.
- **Independent safety**: Emergency stop, force and speed limits, and workspace limits are enforced at the lowest level and by hardware safety functions independent of upper levels, designed against applicable standards (for example ISO 13849-1, IEC 62061, IEC 61508, ISO 10218 for industrial robots) [consult current editions].
- **Lower levels never trust higher levels blindly**: Reference limiters and validity checks reject out-of-range, non-finite, or stale commands.

**Stopping distance example**: For a robot at $v = 1.0\ \text{m/s}$ with a lower-level reflex of 20 ms and $a = 2\ \text{m/s}^2$ deceleration: reaction distance $= 0.02\ \text{m}$, braking distance $= v^2/(2a) = 0.25\ \text{m}$, total about $0.27\ \text{m}$. If the same decision depended on a planner with 500 ms latency, reaction distance would be $0.5\ \text{m}$ and total about $0.75\ \text{m}$, which is why safety reactions stay low in the hierarchy.

---

### 10. Worked Example: Pick-and-Place Arm with Hierarchical Control

**Goal**: A 6-DoF arm moves objects between bins.

**Design by level**

| Level | Rate | Function | Key parameters |
| --- | --- | --- | --- |
| Task sequencer | 10 Hz | Runs `pick`, `place` skills, handles retries | Timeout 15 s per skill, 3 retries |
| Trajectory generator | 250 Hz | Time-parameterizes path within velocity and acceleration limits | $v_{max}$, $a_{max}$, jerk limit |
| Cartesian / joint controller | 1 kHz | Inverse dynamics or impedance control, tracks trajectory | $\omega_p \approx 100\ \text{rad/s}$ |
| Joint velocity loops (drive) | 5 kHz | Velocity PI with current feedforward | $\omega_v \approx 800\ \text{rad/s}$ |
| Current loops (drive) | 20 kHz | Field-oriented current control | $\omega_i \approx 6000\ \text{rad/s}$ |

**Separation check**: $\omega_i/\omega_v \approx 7.5$, $\omega_v/\omega_p = 8$, and the trajectory generator (about 250 Hz sample rate, bandwidth in the tens of rad/s) is slower than the position loop. The inner-loop phase lag at the position loop's crossover, per Section 5.1 with the velocity loop modeled as a first-order lag, is $\arctan(100/800) \approx 7.1^\circ$, an acceptable use of phase margin.

**Reference generation with limits** (trapezoidal-style velocity profile, rate-limited):

```python
def limit_reference(r_cmd, r_prev, v_prev, dt, v_max, a_max):
    """Rate- and acceleration-limit a reference so inner loops are never asked for the impossible."""
    v_des = (r_cmd - r_prev) / dt
    v_des = max(-v_max, min(v_max, v_des))
    dv = max(-a_max * dt, min(a_max * dt, v_des - v_prev))   # acceleration limit
    v = v_prev + dv
    return r_prev + v * dt, v
```

**Execution trace**

1. The sequencer starts `pick(part_3)`, which requests a path to a pregrasp pose from the motion planner.
2. The planner produces a collision-free path; the trajectory generator time-parameterizes it and streams references at 250 Hz.
3. The 1 kHz controller tracks the references, interpolating between samples; the drive loops regulate velocity and current.
4. During the grasp approach, the force-guard behavior detects contact force above threshold at 1 kHz, holds position, and reports `contact` upward; the sequencer proceeds to the gripper closure skill.
5. If the arm saturates its current limit during a fast segment, the drive reports saturation, the whole-body controller freezes its integrators, and the trajectory generator slows the remaining path; if saturation persists, the skill fails with `cannot_track` and the sequencer escalates.

**Output** (behavior): Fast disturbances (payload change, contact transients) are absorbed by the fast levels without involving planners, while discrete task failures propagate upward. Achieved bandwidths and timing depend on hardware, tuning, and load, and must be verified by measurement (step and frequency response tests at each level).

---

### 11. Time Scale Separation in Multi-Robot and Enterprise Hierarchies

The same principle extends beyond a single robot.

| Scope | Slow level | Fast level |
| --- | --- | --- |
| Fleet | Order allocation, charging schedules (minutes) | Per-robot navigation and avoidance (10 to 100 Hz) |
| Factory | Production scheduling (ERP/MES, hours) | Cell control (PLC scan, ms to tens of ms) |
| Autonomous vehicle | Route planning (minutes), behavior planning (seconds) | Trajectory tracking (10 to 100 Hz), stability control (kHz) |
| Legged robot | Footstep and gait planning (10 to 100 Hz) | Whole-body and joint control (500 Hz to several kHz) |

In each case, the slow level sets objectives and constraints and the fast level ensures physical execution, with well-defined interfaces and timeouts. Automation pyramids (ISA-95 style layering from field devices to enterprise systems) follow the same logic.

---

### 12. Strengths and Limitations

**Strengths**

- **Tractable design**: Each level is designed on a simplified model appropriate to its time scale.
- **Efficient computation**: Costly reasoning is done infrequently.
- **Robustness and safety**: Fast local reflexes independent of slow reasoning.
- **Modularity**: Levels can be swapped, tested, and verified independently.
- **Clear fault containment and escalation paths**.
- **Natural real-time partitioning** and scheduling.

**Limitations**

- **Sub-optimality**: Decoupled design cannot exploit interactions across time scales, in contrast to joint optimization.
- **Information loss**: Abstraction hides details the other level might need (for example, planner unaware of actuator saturation).
- **Separation assumption violations**: Dynamic tasks (fast legged locomotion, aggressive manipulation) may require tight coupling and joint optimization across levels (whole-body MPC is an example).
- **Interface burden**: Reference smoothing, timestamping, and status feedback require care; errors at boundaries dominate failure modes.
- **Latency accumulation**: End-to-end delay grows with the number of levels for events that must traverse the hierarchy.
- **Tuning coupling**: Retuning one level can invalidate assumptions of others.

**End-to-end latency example**: An event needing full traversal (sensor to task replan and back to actuator) accumulates sensing (10 ms), perception (30 ms), sequencing (100 ms), planning (200 ms), trajectory generation (4 ms), and control (1 ms), roughly 345 ms. This is acceptable for route changes but not for collision reflexes, which is the rationale for handling them at level 0 to 2.

---

### 13. Design Methodology

1. **Identify the dynamics and their time constants** (electrical, mechanical, payload, environment) from measurement or models, and list the hazards and required reaction times.
2. **Choose the number of levels** from the spread of time scales and abstraction needs; avoid more levels than the problem requires.
3. **Assign bandwidths** with ratios of about 3 to 10 between adjacent levels, checking the resulting phase lag (Section 5.1).
4. **Design inner loops first**, verify their closed-loop bandwidth and limits, then design outer loops treating inner loops as low-order approximations.
5. **Define interfaces**: references, limits, status, timestamps, timeouts, and single-writer ownership.
6. **Add reference limiting and anti-windup** at every level pair.
7. **Place safety functions** at the lowest levels and in independent hardware.
8. **Partition real-time execution** by level, and measure worst-case timing and jitter.
9. **Define escalation policy** for faults and the safe state at each level.
10. **Validate**: identification and step-response tests per level, then frequency-response tests of the composite loop, then fault injection (delays, saturation, dropped references, sensor faults).

**Testing checklist**: closed-loop bandwidth of each level; step responses with saturation; reference steps and stale references; delay injection between levels; multi-rate aliasing checks; anti-windup behavior; loss of upper-level commands (timeout behavior); worst-case latency under CPU load; escalation paths from each fault class.

---

**Key Points**

- Hierarchical control decomposes a system by **time scale and abstraction**: fast, local, model-simple loops at the bottom; slow, global, model-rich reasoning at the top.
- **Time scale separation** (bandwidth ratios of roughly 3 to 10, or small $\varepsilon$ in singular perturbation form) lets each level treat the one below as approximately instantaneous; the inner-loop phase lag at the outer crossover, $\arctan(\omega_c/\omega_{in})$, quantifies the cost of insufficient separation.
- **Interfaces** need reference smoothing and limiting, filtered decimation for upward feedback, timestamps, single-writer ownership, and status signals such as saturation flags.
- **Delays and saturation** break separation assumptions; use anti-windup, reference limits, and status feedback, and keep fast reactions low in the hierarchy.
- **Faults are handled at the lowest capable level** and escalated upward through defined policies; safety functions remain independent of upper levels.
- Hierarchies trade optimality and coupling for tractability, robustness, and modularity, and highly dynamic tasks may require coupled approaches such as whole-body MPC.

**Conclusion**

Hierarchical control with explicit time scale separation is the organizing principle behind most robotic control stacks, from servo cascades to mission planners. Its effectiveness comes from assigning each function to the level whose speed, model fidelity, and information match the task, and from disciplined interfaces that preserve the separation assumption (adequate bandwidth ratios, reference limiting, anti-windup, timestamped and bounded-latency communication, and defined timeouts). Actual bandwidths, delays, and stability margins depend on the hardware, software, and tuning, and must be verified by measurement and fault-injection testing on the target system.

**Related Topics**

- Cascade Control and Servo Drive Design
- Singular Perturbation Theory and Multiple Time Scale Systems
- Model Predictive Control and Whole-Body MPC
- Operational-Space and Task-Priority Control
- Three Layer Architectures
- NASREM and 4D/RCS Reference Architectures
- Multi-Rate and Real-Time Scheduling
- Anti-Windup and Saturation Handling
- Centralized versus Decentralized Control
- Runtime Safety Monitoring and Degraded-Mode Design