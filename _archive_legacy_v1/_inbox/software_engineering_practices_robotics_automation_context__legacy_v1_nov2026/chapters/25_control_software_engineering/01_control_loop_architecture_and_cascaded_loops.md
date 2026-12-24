## Control Loop Architecture and Cascaded Loops


A control loop architecture defines how sensing, estimation, decision-making, and actuation are organized into feedback paths, and how those paths are layered, scheduled, and bounded in software. Cascaded (nested) loops are the dominant pattern in robotics and automation. An outer loop regulates a slow, high-level variable such as position. Its output becomes the setpoint for an inner loop that regulates a faster, closer-to-the-actuator variable such as velocity or current.

### Core Concepts

- **Feedback loop**: A controller computes an actuation command from the error $e(t) = r(t) - y(t)$ between a reference $r$ and a measurement $y$.
- **Plant**: The physical system under control (motor, joint, valve, thermal process).
- **Primary (outer / master) loop**: Regulates the ultimate process variable. It is slow.
- **Secondary (inner / slave) loop**: Regulates an intermediate variable that directly influences the primary variable. It is fast.
- **Bandwidth**: The frequency range over which a closed loop tracks its reference. It is roughly the crossover frequency $\omega_c$ of the loop transfer function.
- **Bandwidth separation**: The practice of making each inner loop several times faster than the loop that commands it.

### Anatomy of a Feedback Loop

A single loop has five elements: a reference generator, a controller, an actuator or power stage, the plant, and a sensor, with the sensor output closing the loop. The software view of one loop iteration (one "tick") is:

1. Latch sensor data (read).
2. Compute the error and control law (update).
3. Apply limits and anti-windup.
4. Write the command to the actuator (write).
5. Publish diagnostics.

The PID control law in continuous form is:

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

Its discrete form with sample period $T_s$, using backward-difference integration, is:

$$u_k = K_p e_k + I_k + K_d \frac{e_k - e_{k-1}}{T_s}, \qquad I_k = I_{k-1} + K_i T_s e_k$$

### Loop Architecture Patterns

| Pattern | Structure | Typical Use | Main Trade-off |
| --- | --- | --- | --- |
| Single-loop feedback | One sensor, one controller, one actuator | Simple regulation (thermostat, simple servo) | Simple, but limited disturbance rejection |
| Feedback + feedforward | Model-based term added to the feedback output | Trajectory tracking, gravity/friction compensation | Needs a decent model, and a wrong model adds error |
| Two-degree-of-freedom (2-DOF) | Separate reference path (prefilter or setpoint weighting) and disturbance path | Tracking without overshoot | More parameters to tune |
| Cascade (nested) | Outer output is inner setpoint | Motor drives, jacketed reactors, robot joints | Requires bandwidth separation and extra sensors |
| State feedback + observer | Full-state gain $u = -Kx$ with estimator | MIMO, underactuated systems | Requires a model and observer tuning |
| Parallel / override (selector) | Multiple controllers, a selector picks the output | Safety limiting (pressure override, current limiting) | Needs careful mode switching |
| Gain scheduling | Gains vary with operating point | Nonlinear plants (varying inertia) | Many operating points to validate |
| Hierarchical | Layered loops at distinct rates and abstractions | Whole-robot stacks | Interface and timing complexity |

### Cascade Control Theory

Consider a plant that can be split into an inner part $P_1(s)$ (actuator side) and an outer part $P_2(s)$ (process side), where the intermediate variable is measurable. With inner controller $C_1(s)$ and outer controller $C_2(s)$, the inner closed loop is:

$$T_1(s) = \frac{C_1(s)P_1(s)}{1 + C_1(s)P_1(s)}$$

The outer controller sees the inner loop plus the outer plant as its effective plant:

$$T_2(s) = \frac{C_2(s)\,T_1(s)\,P_2(s)}{1 + C_2(s)\,T_1(s)\,P_2(s)}$$

If the inner loop bandwidth $\omega_{1}$ is much larger than the outer bandwidth $\omega_{2}$ (commonly 3x to 10x), then $T_1(j\omega) \approx 1$ over the outer loop's frequency range. The outer loop then reduces to:

$$T_2(s) \approx \frac{C_2(s)P_2(s)}{1 + C_2(s)P_2(s)}$$

**Why cascades help:**

- **Disturbance rejection**: Disturbances entering at the inner variable (supply voltage ripple, valve nonlinearity, back-EMF) are corrected by the fast inner loop before they reach the outer variable.
- **Linearization**: A fast inner loop masks actuator nonlinearity from the outer loop.
- **Constraint handling**: Limiting the inner setpoint (current, velocity, flow) enforces a physical limit by construction.
- **Modular tuning**: Each loop is tuned against a simple plant.

**Cost:** an additional sensor (or estimate) for the intermediate variable, and a risk of interaction if bandwidths are not separated.

(svg_diagram) Cascaded loop block diagram:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 290" width="860" height="290" role="img" fill="none" stroke="currentColor" stroke-width="1.5" font-family="sans-serif" font-size="13">
<title>Cascaded Motor Control Loops (svg_diagram)</title>
<text x="20" y="28" fill="currentColor" stroke="none" font-size="15" font-weight="bold">Cascaded Motor Control Loops (svg_diagram)</text>

<text x="4" y="124" fill="currentColor" stroke="none">θ_ref</text>

<line x1="42" y1="130" x2="57" y2="130" marker-end="url(#arr)" />

<circle cx="70" cy="130" r="12" />

<text x="52" y="126" fill="currentColor" stroke="none" font-size="11">+</text>

<text x="76" y="156" fill="currentColor" stroke="none" font-size="11">−</text>

<line x1="82" y1="130" x2="99" y2="130" marker-end="url(#arr)" />

<rect x="100" y="100" width="110" height="60" rx="4" />

<text x="124" y="125" fill="currentColor" stroke="none">Position P</text>

<text x="130" y="145" fill="currentColor" stroke="none" font-size="11">500 Hz</text>

<line x1="210" y1="130" x2="237" y2="130" marker-end="url(#arr)" />
<text x="212" y="120" fill="currentColor" stroke="none" font-size="11">ω_ref</text>
<circle cx="250" cy="130" r="12" />
<text x="232" y="126" fill="currentColor" stroke="none" font-size="11">+</text>
<text x="256" y="156" fill="currentColor" stroke="none" font-size="11">−</text>
<line x1="262" y1="130" x2="279" y2="130" marker-end="url(#arr)" />
<rect x="280" y="100" width="110" height="60" rx="4" />
<text x="305" y="125" fill="currentColor" stroke="none">Velocity PI</text>
<text x="318" y="145" fill="currentColor" stroke="none" font-size="11">2 kHz</text>
<line x1="390" y1="130" x2="417" y2="130" marker-end="url(#arr)" />
<text x="394" y="120" fill="currentColor" stroke="none" font-size="11">i_ref</text>
<circle cx="430" cy="130" r="12" />
<text x="412" y="126" fill="currentColor" stroke="none" font-size="11">+</text>
<text x="436" y="156" fill="currentColor" stroke="none" font-size="11">−</text>
<line x1="442" y1="130" x2="459" y2="130" marker-end="url(#arr)" />
<rect x="460" y="100" width="110" height="60" rx="4" />
<text x="485" y="125" fill="currentColor" stroke="none">Current PI</text>
<text x="488" y="145" fill="currentColor" stroke="none" font-size="11">10 kHz</text>
<line x1="570" y1="130" x2="599" y2="130" marker-end="url(#arr)" />
<text x="578" y="120" fill="currentColor" stroke="none" font-size="11">v</text>
<rect x="600" y="100" width="130" height="60" rx="4" />
<text x="617" y="125" fill="currentColor" stroke="none">Inverter + Motor</text>
<text x="630" y="145" fill="currentColor" stroke="none" font-size="11">+ Load</text>
<line x1="730" y1="130" x2="800" y2="130" marker-end="url(#arr)" />
<text x="806" y="134" fill="currentColor" stroke="none">θ</text>
<polyline points="620,160 620,210 430,210 430,143" marker-end="url(#arr)" />
<text x="520" y="204" fill="currentColor" stroke="none" font-size="11">i (current sensor)</text>
<polyline points="660,160 660,235 250,235 250,143" marker-end="url(#arr)" />
<text x="440" y="229" fill="currentColor" stroke="none" font-size="11">ω (velocity estimate / encoder)</text>
<polyline points="700,160 700,260 70,260 70,143" marker-end="url(#arr)" />
<text x="330" y="254" fill="currentColor" stroke="none" font-size="11">θ (position encoder)</text>
</svg>

### Worked Design: Cascaded Motor Controller

A brushed DC (or field-oriented PMSM, in its q-axis equivalent) servo has these dynamics:

$$L\frac{di}{dt} = v - Ri - K_e\omega, \qquad J\frac{d\omega}{dt} = K_t i - B\omega - \tau_{load}, \qquad \frac{d\theta}{dt} = \omega$$

**Inner loop (current).** The electrical plant is $P_i(s) = \frac{1}{Ls + R}$. Choose a PI controller $C_i(s) = K_{p,i} + \frac{K_{i,i}}{s}$ with:

$$K_{p,i} = \alpha_i L, \qquad K_{i,i} = \alpha_i R$$

The PI zero cancels the plant pole, so the loop transfer function becomes $\alpha_i / s$ and the closed loop is $\frac{\alpha_i}{s + \alpha_i}$, a first-order response with bandwidth $\alpha_i$ (rad/s). This is the standard pole-zero-cancellation ("internal model") tuning. Back-EMF is treated as a disturbance, and feeding it forward ($v_{ff} = K_e \omega$) improves the response.

**Middle loop (velocity).** With the current loop approximately unity, the plant is $\frac{K_t}{Js + B}$. A PI controller with:

$$K_{p,\omega} = \frac{\alpha_\omega J}{K_t}$$

gives bandwidth $\alpha_\omega$. The integral gain from exact cancellation ($K_{p,\omega} B / J$) is often small. Practitioners usually place the PI zero at roughly $\alpha_\omega / 4$ to $\alpha_\omega / 10$ to obtain better load-disturbance rejection, at the cost of some phase margin.

**Outer loop (position).** With the velocity loop approximately unity, the plant is a pure integrator $1/s$. A proportional controller $K_{p,\theta} = \alpha_\theta$ gives a first-order closed loop $\frac{\alpha_\theta}{s + \alpha_\theta}$ with no overshoot in the linear regime.

**Bandwidth ordering:**

$$\alpha_i \;>\; \alpha_\omega \;>\; \alpha_\theta, \qquad \frac{\alpha_i}{\alpha_\omega} \approx \frac{\alpha_\omega}{\alpha_\theta} \approx 3\text{ to }10$$

**Upper bound from sampling.** Sampling, zero-order hold, and computation delay add phase lag, often modeled as about $1.5\,T_s$ of effective delay. A common rule of thumb limits the fastest loop's bandwidth to roughly $f_s/10$ to $f_s/20$. Treat this as a guideline and verify with the actual delay in your system.

### Hierarchical Robot Control Stack

Real robots extend the cascade pattern upward, with each layer commanding the one below at a slower rate.

```mermaid
flowchart TD
    A["Mission and Task Planner (about 1 Hz)"] --> B["Motion Planner and Trajectory Generator (10 to 100 Hz)"]
    B --> C["Cartesian / Impedance / Whole-Body Controller (about 1 kHz)"]
    C --> D["Joint Position Loop (0.5 to 2 kHz)"]
    D --> E["Joint Velocity Loop (1 to 10 kHz)"]
    E --> F["Current / Torque Loop (10 to 40 kHz)"]
    F --> G["Power Stage and Motor"]
    G --> H["Joint Load and Environment"]
    G -. "current feedback" .-> F
    G -. "encoder: velocity" .-> E
    G -. "encoder: position" .-> D
    H -. "force / pose sensing" .-> C
    H -. "world state" .-> B
```

| Layer | Controlled Variable | Typical Rate | Typical Host |
| --- | --- | --- | --- |
| Mission / behavior | Task state | 0.1–10 Hz | Application processor |
| Motion planning | Path, trajectory | 1–100 Hz | Application processor |
| Cartesian / impedance | Pose, wrench | 250 Hz–1 kHz | Real-time PC / controller |
| Joint position | Joint angle | 0.5–2 kHz | Real-time PC or drive |
| Joint velocity | Joint speed | 1–10 kHz | Servo drive |
| Current / torque | Phase current | 10–40 kHz | Drive MCU / FPGA |

Rates are typical ranges and vary by hardware, plant dynamics, and bus latency.

### Signal Limits, Saturation, and Anti-Windup

Every layer in a cascade should have **explicit limits**, and the output limit of an outer loop is the physical constraint on the inner setpoint:

- Position loop output → velocity limit $\omega_{max}$.
- Velocity loop output → current (torque) limit $i_{max}$.
- Current loop output → voltage limit $V_{max}$ (bus voltage).

**Integrator windup** occurs when an actuator saturates while the integral term keeps accumulating, producing overshoot and long recovery. Two standard fixes:

- **Clamping (conditional integration)**: Stop integrating while the output is saturated and the error would push further into saturation.
- **Back-calculation**: Feed the saturation difference back into the integrator:

$$\dot{I} = K_i\, e + K_b\,(u_{sat} - u_{raw}), \qquad K_b \approx \frac{1}{T_t}$$

A common choice sets the tracking time constant $T_t$ near the integral time $T_i = K_p / K_i$.

**Cascade-specific windup.** The velocity loop's limit protects against current saturation but is unaware that the *voltage* limit may have been reached in the inner loop. If the inner loop saturates, the outer integrator can still wind up. Remedies include dynamically tightening the inner setpoint limit based on available bus voltage, or passing the inner loop's saturation status upward as an external-reset or tracking input (conceptually the "external feedback" mode in industrial PID blocks).

### Feedforward in Cascades

Feedforward adds a model-based term so the feedback loops only correct residual error:

- **Velocity feedforward**: Add the trajectory velocity $\dot\theta_{ref}$ to the position loop output, reducing following error during motion.
- **Acceleration (torque) feedforward**: Add $J\ddot\theta_{ref}/K_t$ to the current setpoint.
- **Gravity and friction compensation**: Add $\tau_g(q)$ and Coulomb or viscous friction terms.
- **Back-EMF decoupling**: Add $K_e\omega$ to the voltage command.

The tuning rule is to tune feedback first, then add feedforward terms one at a time and verify that each reduces tracking error without destabilizing the loop.

### Discrete-Time and Multi-Rate Implementation

- **Execution order within a tick**: Run outer loops first so the inner loop uses a fresh reference, then run the innermost loop. This minimizes reference latency.
- **Rate division**: Derive slower loops from a single base tick by an integer divider (for example, velocity every 5th tick, position every 20th). This keeps the loops phase-locked and deterministic.
- **Phase staggering**: Offset slower loops so they do not all land on the same tick, which keeps worst-case execution time flat.
- **Sample alignment**: Latch the current measurement at a fixed phase of the PWM period (center of the on-time) to avoid switching noise.
- **Derivative filtering**: Use a low-pass filter on the D term, and prefer differentiating the measurement over the error to avoid derivative kick on setpoint steps.
- **Unit and rate awareness**: Pass $dt$ explicitly into each controller (as the example below does) instead of assuming a global constant.

### Reference Implementation

The following Python simulation implements a three-loop cascade (position → velocity → current) on a DC motor model, with limits, back-calculation anti-windup, back-EMF feedforward, multi-rate scheduling, and a load disturbance.

```python
import math
from dataclasses import dataclass


@dataclass
class PI:
    """PI controller with output saturation and back-calculation anti-windup."""
    kp: float
    ki: float
    lo: float
    hi: float
    kb: float = 0.0
    integ: float = 0.0

    def update(self, ref: float, meas: float, dt: float, ff: float = 0.0) -> float:
        err = ref - meas
        u_raw = self.kp * err + self.integ + ff
        u = min(max(u_raw, self.lo), self.hi)
        # Back-calculation: bleed the integrator when saturated
        self.integ += (self.ki * err + self.kb * (u - u_raw)) * dt
        return u


class DCMotor:
    def __init__(self):
        self.R, self.L = 1.0, 2e-3          # ohm, henry
        self.Kt = self.Ke = 0.05            # N·m/A, V·s/rad
        self.J, self.B = 1e-4, 1e-5         # kg·m², N·m·s/rad
        self.i = self.w = self.theta = 0.0

    def step(self, v: float, tau_load: float, dt: float) -> None:
        di = (v - self.R * self.i - self.Ke * self.w) / self.L
        dw = (self.Kt * self.i - self.B * self.w - tau_load) / self.J
        self.i += di * dt
        self.w += dw * dt
        self.theta += self.w * dt


def run(t_end: float = 2.0, target: float = 10.0) -> None:
    V_MAX, I_MAX, W_MAX = 24.0, 10.0, 300.0
    dt_plant, dt_cur = 1e-5, 1e-4                 # 100 kHz plant, 10 kHz base loop
    n_sub = round(dt_cur / dt_plant)
    div_w, div_p = 5, 20                          # velocity 2 kHz, position 500 Hz

    m = DCMotor()
    a_i = 2 * math.pi * 300                       # current-loop bandwidth (rad/s)
    a_w = 2 * math.pi * 40                        # velocity-loop bandwidth
    a_p = 2 * math.pi * 5                         # position-loop bandwidth

    kp_i, ki_i = a_i * m.L, a_i * m.R
    kp_w = a_w * m.J / m.Kt
    ki_w = kp_w * a_w / 5.0                       # zero at a_w/5 for disturbance rejection

    cur = PI(kp_i, ki_i, -V_MAX, V_MAX, kb=ki_i / kp_i)
    vel = PI(kp_w, ki_w, -I_MAX, I_MAX, kb=ki_w / kp_w)
    pos = PI(a_p, 0.0, -W_MAX, W_MAX)             # P-only outer loop

    i_ref = w_ref = v = 0.0
    for k in range(int(t_end / dt_cur)):
        t = k * dt_cur
        tau_load = 0.1 if t >= 1.2 else 0.0       # step load disturbance

        # Outer loops first, innermost last
        if k % div_p == 0:
            w_ref = pos.update(target, m.theta, dt_cur * div_p)
        if k % div_w == 0:
            i_ref = vel.update(w_ref, m.w, dt_cur * div_w)
        v = cur.update(i_ref, m.i, dt_cur, ff=m.Ke * m.w)

        for _ in range(n_sub):                    # zero-order hold on v
            m.step(v, tau_load, dt_plant)

        if k % 2000 == 0:                         # log every 0.2 s
            print(f"t={t:4.2f}s  theta={m.theta:7.3f} rad  w={m.w:7.2f} rad/s  i={m.i:6.2f} A")


if __name__ == "__main__":
    run()
```

**Output**

The exact numbers depend on parameters and integration step, so run the script to see them. The expected qualitative behavior is:

- Position rises toward the 10 rad target within a few hundred milliseconds. The velocity command is clipped at the 300 rad/s limit at first, and current is clipped at 10 A during acceleration.
- There is little or no overshoot, because the outer loop is proportional and the inner loops are much faster.
- At $t = 1.2$ s, the load step causes a brief dip in velocity and position, which the velocity PI integrator removes. Steady-state current settles near the load torque divided by $K_t$ (about 2 A for the values above).

### Embedded Scheduling Skeleton

A common firmware pattern runs all loops from one timer interrupt using integer dividers:

```cpp
#include <algorithm>
#include <cstdint>

struct Pi {
    float kp, ki, lo, hi, kb;
    float integ = 0.f;

    float update(float ref, float meas, float dt, float ff = 0.f) {
        const float err   = ref - meas;
        const float u_raw = kp * err + integ + ff;
        const float u     = std::clamp(u_raw, lo, hi);
        integ += (ki * err + kb * (u - u_raw)) * dt;
        return u;
    }
};

struct Sample { float i, omega, theta, v_bus; };

constexpr uint32_t kDivVel = 5, kDivPos = 20;     // 10 kHz base tick
constexpr float kDtCur = 1e-4f;
constexpr float kDtVel = kDtCur * kDivVel;
constexpr float kDtPos = kDtCur * kDivPos;
constexpr float kEmf   = 0.05f;                   // back-EMF constant

Pi pos, vel, cur;                                 // configured at startup
volatile float theta_cmd;                         // written by a lower-priority task
float w_ref = 0.f, i_ref = 0.f;
uint32_t tick = 0;

void control_tick() {                             // called from the 10 kHz timer ISR
    const Sample s = read_sensors();              // latched at a fixed PWM phase
    if (tick % kDivPos == 0) w_ref = pos.update(theta_cmd, s.theta, kDtPos);
    if (tick % kDivVel == 0) i_ref = vel.update(w_ref, s.omega, kDtVel);
    const float v = cur.update(i_ref, s.i, kDtCur, kEmf * s.omega);
    write_pwm(std::clamp(v / s.v_bus, -1.f, 1.f));
    ++tick;
}
```

For heavier outer loops, move them to a lower-priority real-time task and exchange setpoints through a lock-free single-writer mechanism (for example, an atomic or double-buffered struct). This keeps the interrupt's worst-case execution time bounded.

### Software Architecture for Control Loops

**Separation of concerns:**

- **Controller algorithm** (pure function of reference, measurement, $dt$, and state): no I/O, so it is unit-testable.
- **Hardware abstraction layer (HAL)**: reads sensors and writes actuators behind an interface, so the same controller runs against hardware or a simulator.
- **Scheduler / executor**: owns timing and execution order.
- **Supervisor**: owns modes, limits, fault handling, and transitions.

**Generic interface sketch:**

```cpp
struct ControlLoop {
    virtual ~ControlLoop() = default;
    virtual void configure(const Params&) = 0;
    virtual void reset() = 0;                                // clear integrators and filters
    virtual float update(float ref, float meas, float dt) = 0;
};
```

**Real-time control framework cycle.** Robotics frameworks such as ros2_control structure the periodic cycle as `read()` hardware state, `update()` controllers, then `write()` commands, driven at a configured update rate by a controller manager. Cascades are typically built either by composing controllers in one process or, in newer ros2_control releases, by chaining controllers where an upstream controller writes into the reference interfaces of a downstream one. [Version-dependent] Chaining availability, configuration keys, and ordering semantics differ between ROS 2 distributions, so verify them against your distribution's documentation.

**Data flow guidelines:**

- Keep the innermost loop closest to the hardware (in the drive or an interrupt) and keep the outer loops decoupled via setpoint messages.
- Treat setpoints as *rate-limited, validated inputs*: reject NaNs, clamp ranges, and apply a watchdog timeout that falls back to a safe state.

### Cascade Control in Process Automation and PLCs

Process control uses the terms **primary (master)** and **secondary (slave)** controller. A classic example is a jacketed reactor:

- **Primary loop**: reactor temperature → outputs a jacket-temperature or coolant-flow setpoint.
- **Secondary loop**: coolant flow (or jacket temperature) → outputs a valve position.

The fast secondary loop absorbs valve nonlinearity and supply-pressure disturbances before they perturb the slow thermal process. Typical guidance is that the secondary loop should respond several times faster than the primary (often 3x to 5x or more).

PLC PID function blocks (IEC 61131-3 environments) usually provide:

- **Cascade (remote setpoint) mode** for the secondary, with the primary output feeding its setpoint input.
- **Auto/local mode** to break the cascade and operate the secondary alone.
- **Tracking / external reset inputs** so the primary does not wind up when the secondary is not in cascade or is saturated.

### Mode Management and Bumpless Transfer

Switching between manual, auto, and cascade modes should not produce an output jump:

- **Manual → auto**: Initialize the integrator so the controller output equals the current manual output: $I \leftarrow u_{manual} - K_p e - u_{ff}$.
- **Cascade engage**: Initialize the primary output (and its integrator) to the secondary's current setpoint or measurement.
- **Inner-loop fault**: When the inner loop is disabled or limited, hold the outer integrator via tracking.
- **Re-enable**: Reset filters and the derivative history to avoid a spike from stale state.

### Timing, Latency, and Real-Time Constraints

- **Determinism over speed**: Jitter in the sample period acts as parameter variation and delay uncertainty. Use fixed-priority real-time scheduling (for example, a PREEMPT_RT Linux kernel or an RTOS) with absolute-time sleeps for periodic tasks.
- **Avoid in the control path**: dynamic memory allocation, blocking I/O, logging to disk, and page faults (lock memory in real-time user-space processes).
- **End-to-end latency budget**: Sum sensor acquisition, bus transfer (for example, a fieldbus cycle), computation, and output update. This total delay limits achievable bandwidth.
- **Fieldbus synchronization**: Where the bus supports distributed clocks or equivalent synchronization, align the controller cycle to the bus cycle to reduce latency variance.
- **Overrun handling**: Detect missed deadlines, count them, and define a policy (hold last command, ramp down, or fault).

### Testing, Tuning, and Observability

**Tuning order (inside-out):**

1. Tune the innermost loop alone with outer loops disabled, using a step on its setpoint.
2. Close the next loop, treating the inner loop as fast, and tune it.
3. Repeat outward, verifying bandwidth separation in a measured frequency response.

**Verification levels:**

- **Unit tests**: Controller functions with known inputs (saturation, anti-windup, reset behavior).
- **Software-in-the-loop**: Closed-loop simulation with plant models, including delay and quantization.
- **Hardware-in-the-loop**: Real controller with a simulated plant.
- **On-hardware tests**: Step responses, frequency sweeps, disturbance injection.

**Metrics to record** per loop: rise time, overshoot, settling time, steady-state error, following error, saturation percentage, loop period jitter, and deadline overruns. Log setpoint, measurement, output, and integrator state at the loop rate (or a decimated rate) with timestamps.

### Common Pitfalls

- **Insufficient bandwidth separation**: The loops interact and can oscillate. Slow the outer loop or speed up the inner loop.
- **Unmodeled delay**: Gains tuned from the continuous model ignore sample delay, so the real phase margin is smaller.
- **Missing limits**: An unbounded outer output requests physically impossible inner setpoints.
- **Cascade windup**: The outer integrator keeps growing while the inner loop is saturated.
- **Derivative on noisy measurements**: Amplifies encoder quantization noise. Filter the D term, or use a model-based velocity estimate.
- **Mixed units and rates**: Gains tuned at one sample rate behave differently at another, so always pass the true $dt$.
- **Same-tick load spikes**: All slow loops landing on the same tick cause execution-time spikes. Stagger them.
- **Estimator dependence**: When the intermediate variable is estimated (for example, velocity from differentiated position), the estimator's lag is part of the inner loop and must be included in the design.
- **Unbumpless transitions**: Mode changes without integrator initialization cause actuator jumps.

### Design Checklist

1. Identify the controlled variable and the measurable intermediate variable, and confirm that the inner variable responds faster than the outer one.
2. Assign a rate and bandwidth to each loop with a 3x to 10x separation.
3. Define limits at every layer, with the outer output limit equal to the inner constraint.
4. Choose anti-windup (back-calculation or clamping) and propagate inner saturation outward where needed.
5. Add feedforward after the feedback loops are stable.
6. Decide the execution order, tick dividers, and phase offsets.
7. Budget end-to-end latency and verify the deadline margin.
8. Define modes, bumpless transfer, fault behavior, and watchdogs.
9. Tune inside-out, validate in simulation, then on hardware.
10. Instrument every loop for logging and monitoring.

**Key Points**

- A cascade makes the outer loop's plant the closed inner loop, so the inner loop must be significantly faster for the outer design to stay simple.
- Inner loops give disturbance rejection, linearization, and built-in constraint handling.
- Limits and anti-windup must be coordinated across layers, not applied independently.
- Timing determinism, explicit units, and a clean separation of algorithm, hardware access, and scheduling make cascaded controllers testable and portable.
- Tune from the inside out, and verify bandwidth separation by measurement.

**Related Topics**

- PID Tuning Methods (Ziegler–Nichols, IMC/lambda tuning, relay auto-tuning)
- Field-Oriented Control for PMSM and BLDC Drives
- State-Space Control, LQR, and Observers (Luenberger, Kalman)
- Model Predictive Control and Constraint Handling
- Impedance and Admittance Control for Manipulators
- Trajectory Generation and Jerk-Limited Profiles
- Real-Time Linux (PREEMPT_RT) and RTOS Scheduling for Control
- ros2_control Architecture and Controller Chaining
- Fieldbus and Industrial Networks (EtherCAT, CANopen) for Synchronous Control
- Discrete-Time Analysis: Z-Transform, Delay, and Stability Margins
- System Identification and Frequency-Response Measurement
- Safety Functions and Fault-Tolerant Control Supervision