## Trajectory Generation and Interpolation


### Overview

A **path** is a purely geometric curve through configuration space or task space. A **trajectory** is a path combined with a time law: it specifies position $q(t)$ and usually velocity $\dot{q}(t)$, acceleration $\ddot{q}(t)$, and sometimes jerk $\dddot{q}(t)$ at every instant. **Trajectory generation** produces this time law. **Interpolation** evaluates it at the discrete instants of a control loop, typically every 1 to 10 ms.

Trajectory generation sits between motion planning (which decides *where* to go) and servo control (which decides *what torque or current* to apply). Its output is a smooth, feasible, time-stamped reference that the controller can track without exciting resonances, saturating actuators, or violating limits.

```mermaid
flowchart LR
    A[Task / Goal] --> B[Motion Planner]
    B --> C[Geometric Path - waypoints or curve]
    C --> D[Time Parameterization - apply v, a, j limits]
    D --> E[Trajectory q of t]
    E --> F[Interpolator - fixed-rate sampling]
    F --> G[Reference q, qdot, qddot per cycle]
    G --> H[Servo Controller + Feedforward]
    H --> I[Actuators]
    I --> J[Encoders / Feedback]
    J --> H
```

**Key Points**

- Path planning answers "which route"; trajectory generation answers "when, and how fast".
- Smoothness is defined by continuity class: $C^0$ (position), $C^1$ (velocity), $C^2$ (acceleration), $C^3$ (jerk-bounded).
- Discontinuous acceleration causes jerk impulses, which excite mechanical resonances and wear gearboxes.
- Trajectories can be computed offline (precomputed and replayed) or online (recomputed every cycle in response to sensor input).

---

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Joint space | Trajectory expressed in joint coordinates $q \in \mathbb{R}^n$. Guaranteed within joint limits, but the end-effector path is generally curved. |
| Task (Cartesian) space | Trajectory expressed in end-effector pose $x \in SE(3)$. Predictable tool path, but needs inverse kinematics and can hit singularities. |
| Waypoint / via point | An intermediate pose the trajectory must pass through or near. |
| Knot | A point where a piecewise polynomial changes its coefficients. |
| Time parameterization | Assigning $t$ to each path point, giving a scalar $s(t)$ with $s \in [0,1]$. |
| Feedforward | Reference velocity and acceleration passed to the controller in addition to position. |
| Control period $T_s$ | Fixed interval at which the interpolator is sampled. |
| Jerk | Third derivative of position; bounding it limits mechanical shock. |

**Continuity requirements by use case:**

| Continuity | Consequence |
| --- | --- |
| $C^0$ only | Velocity steps, so infinite acceleration demand. Unsuitable for physical actuators. |
| $C^1$ | Smooth velocity, but acceleration steps (torque steps). Acceptable for slow or stiff systems. |
| $C^2$ | Continuous acceleration. Common default for industrial robots. |
| $C^3$ (jerk-limited) | Needed for flexible structures, high-speed pick-and-place, CNC, and delicate payloads. |

---

### Separating Geometry from Timing

Most robust trajectory pipelines decouple the geometric path $\mathbf{p}(s)$ from the scalar timing law $s(t)$:

$$q(t) = \mathbf{p}\big(s(t)\big), \quad s:[0,T]\to[0,1]$$

By the chain rule:

$$\dot{q} = \mathbf{p}'(s)\,\dot{s}, \qquad \ddot{q} = \mathbf{p}'(s)\,\ddot{s} + \mathbf{p}''(s)\,\dot{s}^2$$

This lets a single scalar profile $s(t)$ (trapezoidal, S-curve, quintic) be reused for any path, and it is the foundation of time-optimal path parameterization methods such as TOPP-RA. The geometry never changes; only the speed along it does.

---

### Point-to-Point Profiles (Single Axis)

#### Linear Interpolation (LERP)

$$q(t) = q_0 + \frac{t}{T}(q_1 - q_0)$$

This is $C^0$ only. Velocity jumps instantly from 0 to $h/T$ at the start and back to 0 at the end, so the implied acceleration is an impulse. It is acceptable only as a building block (for example, the middle segment of a blended trajectory) and never as a standalone actuator reference.

#### Cubic Polynomial

For boundary conditions $q(0)=q_0$, $\dot{q}(0)=v_0$, $q(T)=q_1$, $\dot{q}(T)=v_1$:

$$q(t) = a_0 + a_1 t + a_2 t^2 + a_3 t^3$$



$$a_0 = q_0,\quad a_1 = v_0,\quad a_2 = \frac{3(q_1-q_0) - (2v_0+v_1)T}{T^2},\quad a_3 = \frac{-2(q_1-q_0) + (v_0+v_1)T}{T^3}$$

Properties:

- $C^1$ continuity: acceleration is linear in time and generally discontinuous at segment joins.
- Rest-to-rest with $h = q_1 - q_0$: peak velocity is $1.5\,h/T$ and peak acceleration is $6\,h/T^2$.

#### Quintic Polynomial

Adding acceleration boundary conditions $\ddot{q}(0)=a_0'$ and $\ddot{q}(T)=a_1'$ yields a fifth-order polynomial and $C^2$ continuity:

$$q(t) = c_0 + c_1 t + c_2 t^2 + c_3 t^3 + c_4 t^4 + c_5 t^5$$



$$c_0=q_0,\; c_1=v_0,\; c_2=\tfrac{a_0'}{2}$$



$$c_3 = \frac{20h - (8v_1+12v_0)T - (3a_0'-a_1')T^2}{2T^3}$$



$$c_4 = \frac{-30h + (14v_1+16v_0)T + (3a_0'-2a_1')T^2}{2T^4}$$



$$c_5 = \frac{12h - 6(v_1+v_0)T + (a_1'-a_0')T^2}{2T^5}$$

For the rest-to-rest case ($v_0=v_1=a_0'=a_1'=0$), this reduces to the **minimum-jerk** normalized profile with $\tau = t/T$:

$$s(\tau) = 10\tau^3 - 15\tau^4 + 6\tau^5$$

Rest-to-rest peaks: velocity $1.875\,h/T$, acceleration $\approx 5.77\,h/T^2$ (at $\tau = \tfrac{1}{2} \pm \tfrac{\sqrt{3}}{6}$), jerk $60\,h/T^3$ (at the endpoints).

#### Trapezoidal Velocity Profile

The most common industrial profile: constant acceleration, constant cruise velocity, constant deceleration.

Given distance $h>0$, velocity limit $v_{max}$, acceleration limit $a_{max}$:

- Acceleration time: $t_a = v_{max}/a_{max}$
- Distance consumed by accelerating and decelerating: $v_{max}^2/a_{max}$

**Case 1: trapezoidal** (cruise phase exists), when $h \ge v_{max}^2/a_{max}$:

$$t_c = \frac{h}{v_{max}} - t_a, \qquad T = 2t_a + t_c = \frac{h}{v_{max}} + \frac{v_{max}}{a_{max}}$$

**Case 2: triangular** ($v_{max}$ never reached), when $h < v_{max}^2/a_{max}$:

$$v_{peak} = \sqrt{h\,a_{max}}, \qquad T = 2\sqrt{\frac{h}{a_{max}}}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="13">
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Trapezoidal Velocity Profile (svg_diagram)</text>
<line x1="60" y1="240" x2="600" y2="240" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="240" x2="60" y2="50" stroke="currentColor" stroke-width="1.5" />
<polygon points="60,240 180,90 420,90 540,240" fill="rgba(80,140,220,0.25)" stroke="#4a8cdc" stroke-width="2.5" />
<line x1="180" y1="90" x2="180" y2="240" stroke="currentColor" stroke-dasharray="4,4" stroke-opacity="0.6" />
<line x1="420" y1="90" x2="420" y2="240" stroke="currentColor" stroke-dasharray="4,4" stroke-opacity="0.6" />
<line x1="60" y1="90" x2="180" y2="90" stroke="currentColor" stroke-dasharray="4,4" stroke-opacity="0.6" />
<text x="50" y="94" text-anchor="end" fill="currentColor">v_max</text>
<text x="50" y="244" text-anchor="end" fill="currentColor">0</text>
<text x="120" y="262" text-anchor="middle" fill="currentColor">t_a</text>
<text x="300" y="262" text-anchor="middle" fill="currentColor">t_c</text>
<text x="480" y="262" text-anchor="middle" fill="currentColor">t_a</text>
<text x="600" y="258" text-anchor="end" fill="currentColor">time</text>
<text x="68" y="48" fill="currentColor">velocity</text>
<text x="105" y="150" text-anchor="middle" fill="currentColor">accel</text>
<text x="300" y="130" text-anchor="middle" fill="currentColor">cruise</text>
<text x="495" y="150" text-anchor="middle" fill="currentColor">decel</text>
<text x="320" y="285" text-anchor="middle" fill="currentColor">T = 2 t_a + t_c; area under curve = distance h</text>
</svg>

#### S-Curve (Jerk-Limited) Profile

Replacing the instantaneous acceleration switches of the trapezoid with bounded-jerk ramps yields a seven-phase profile:

| Phase | Jerk | Description |
| --- | --- | --- |
| 1 | $+j_{max}$ | Acceleration ramps up |
| 2 | $0$ | Constant acceleration |
| 3 | $-j_{max}$ | Acceleration ramps down to 0 |
| 4 | $0$ | Constant velocity (cruise) |
| 5 | $-j_{max}$ | Deceleration ramps up |
| 6 | $0$ | Constant deceleration |
| 7 | $+j_{max}$ | Deceleration ramps down to 0 |

When all limits are reached (long move, with $v_{max}\,j_{max} \ge a_{max}^2$):

$$T_j = \frac{a_{max}}{j_{max}}, \qquad T_a = \frac{v_{max}}{a_{max}} + \frac{a_{max}}{j_{max}}, \qquad T = \frac{h}{v_{max}} + T_a$$

Short moves degenerate into several reduced cases (some phases vanish), which makes a naive implementation error-prone. A production implementation must handle all of those degenerate cases or use a library (see the Online Trajectory Generation section).

#### Profile Selection Summary

| Profile | Continuity | Peak accel (rest-to-rest, duration $T$) | Typical use |
| --- | --- | --- | --- |
| Linear | $C^0$ | Infinite | Internal segments only |
| Cubic | $C^1$ | $6h/T^2$ | Simple joint moves, spline segments |
| Quintic | $C^2$ | $\approx 5.77h/T^2$ | Smooth point-to-point, teach-and-replay |
| Trapezoidal | $C^1$ | $a_{max}$ (bounded, stepped) | Servo axes, minimum-time under $v$ and $a$ limits |
| S-curve | $C^2$ | $a_{max}$ (bounded, smooth) | CNC, flexible links, precision stages |

```mermaid
flowchart TD
    A[Need a trajectory] --> B{Online re-targeting or sensor-driven?}
    B -- Yes --> C[Online generator: Ruckig / Reflexxes style]
    B -- No --> D{Multiple waypoints?}
    D -- Yes --> E{Must stop at each waypoint?}
    E -- Yes --> F[Chain point-to-point profiles]
    E -- No --> G[Splines or blended segments + time parameterization]
    D -- No --> H{Flexible structure or jerk-sensitive?}
    H -- Yes --> I[S-curve or quintic]
    H -- No --> J[Trapezoidal or cubic]
```

---

### Multi-Waypoint Trajectories

#### Linear Segments with Parabolic Blends (LSPB)

Straight segments between waypoints are joined by constant-acceleration parabolic blends near each via point. The robot does not pass exactly through the interior waypoints; it passes *near* them (the blend region). The result is $C^1$, and the blend time determines how closely the trajectory approaches each waypoint.

#### Piecewise Cubic Splines

For $n+1$ knots $(t_i, q_i)$ with spacing $h_i = t_{i+1}-t_i$, a $C^2$ cubic spline is determined by the second derivatives $M_i$ at the knots, which satisfy the tridiagonal system:

$$h_{i-1}M_{i-1} + 2(h_{i-1}+h_i)M_i + h_i M_{i+1} = 6\left[\frac{q_{i+1}-q_i}{h_i} - \frac{q_i-q_{i-1}}{h_{i-1}}\right]$$

End conditions close the system:

| End condition | Specification | Effect |
| --- | --- | --- |
| Natural | $M_0 = M_n = 0$ | Zero end acceleration; simple, but ends are not velocity-constrained |
| Clamped | Specified $\dot{q}_0, \dot{q}_n$ | Lets the trajectory start and end at a chosen velocity (typically 0) |
| Not-a-knot | Third derivative continuous at $t_1, t_{n-1}$ | Good default for general interpolation, but no velocity control |

The tridiagonal system is solved in $O(n)$ with the Thomas algorithm. A weakness of cubic splines is **overshoot**: the trajectory can exceed the range of neighboring waypoints between knots, which matters near joint limits and obstacles. Monotone-preserving alternatives (such as PCHIP-style interpolation) avoid overshoot at the cost of reduced continuity ($C^1$).

#### Time Allocation for Waypoints

Splines need knot times. If none are specified, they are commonly derived from geometry:

- **Uniform:** $t_{i+1}-t_i = \text{const}$. Simple, but poor when waypoint spacing is uneven.
- **Chord-length:** $t_{i+1}-t_i \propto \|q_{i+1}-q_i\|$. Approximates constant speed.
- **Centripetal:** $t_{i+1}-t_i \propto \|q_{i+1}-q_i\|^{1/2}$. Reduces cusps and loops on sharp turns (the basis of centripetal Catmull-Rom splines).
- **Limit-driven:** pick each segment duration as the maximum, over joints, of the time needed under that joint's $v_{max}$ and $a_{max}$.

#### B-Splines and NURBS

B-splines are defined by control points rather than interpolated points. They offer local control (moving one control point changes only a few segments), guaranteed continuity determined by degree (a degree-$p$ B-spline is $C^{p-1}$ at simple knots), and the convex hull property, which bounds the curve within the hull of its control points. Cubic and quintic B-splines are widely used in CNC interpolators and smooth path following. NURBS add weights to represent exact conics (circles), which is useful in CAD/CAM-driven machining.

#### Corner Blending (Fly-By Zones)

Industrial robot programming exposes blending as a "zone" or "blend radius." Instead of decelerating to a stop at each waypoint, the controller starts transitioning onto the next segment when the tool comes within the blend radius. A larger radius gives higher throughput and smoother motion but deviates farther from the programmed corner point.

---

### Time-Optimal Path Parameterization

Given a fixed path $\mathbf{p}(s)$, find the fastest $s(t)$ subject to joint velocity, acceleration, and (optionally) torque limits. Substituting the chain-rule expressions into the constraints gives, at each $s$, limits on $\dot{s}$ and $\ddot{s}$. In the $(s,\dot{s}^2)$ phase plane, with $u=\ddot{s}$ and $x=\dot{s}^2$, the dynamics become linear:

$$x'(s) = 2u(s)$$

and the constraints become linear in $(u, x)$. The time-optimal solution rides the **maximum velocity curve** where feasible, accelerates with the maximum permitted $\ddot{s}$ otherwise, and decelerates backward from the goal.

Established algorithm families:

- **Numerical integration (Bobrow/Kane-style, TOPP):** integrate forward and backward along the phase plane, switching at critical points.
- **Convex optimization (TOPP-RA):** treats the problem as a sequence of one-step reachable sets on a discretized grid. It is robust and fast for generic linear constraints.
- **Time-Optimal Trajectory Generation (TOTG):** converts a waypoint list into a path with circular blends and then time-parameterizes it.

[Inference] Exact computation times depend on grid resolution, number of constraints, and hardware, so benchmark on the target platform.

---

### Cartesian-Space Interpolation

#### Position

Straight-line interpolation with a scalar profile $s(t)$:

$$\mathbf{p}(t) = \mathbf{p}_0 + s(t)\,(\mathbf{p}_1 - \mathbf{p}_0)$$

Circular arcs interpolate by angle $\theta(t) = s(t)\,\Theta$ around a computed center and plane normal. Arc-length parameterization keeps tool speed constant.

#### Orientation

Interpolating Euler angles component-wise gives non-uniform, axis-dependent rotation and suffers from gimbal lock. Prefer:

**SLERP (Spherical Linear Interpolation)** between unit quaternions $\mathbf{q}_0, \mathbf{q}_1$ with $\cos\theta = \mathbf{q}_0\cdot\mathbf{q}_1$:

$$\text{slerp}(\mathbf{q}_0,\mathbf{q}_1,u) = \frac{\sin\big((1-u)\theta\big)}{\sin\theta}\,\mathbf{q}_0 + \frac{\sin(u\theta)}{\sin\theta}\,\mathbf{q}_1$$

SLERP follows the shortest rotation at constant angular velocity. Two details matter in practice:

1. **Double cover:** $\mathbf{q}$ and $-\mathbf{q}$ represent the same rotation. If $\mathbf{q}_0\cdot\mathbf{q}_1 < 0$, negate one so the interpolation takes the short arc.
2. **Small angles:** as $\theta \to 0$, $\sin\theta \to 0$. Fall back to normalized linear interpolation (NLERP).

An equivalent formulation on $SO(3)$ is $R(u) = R_0\exp\!\big(u\log(R_0^{T}R_1)\big)$. For smooth multi-waypoint orientation, SQUAD (spherical cubic interpolation) or splines on the rotation vector (with care near $\pi$) are used. A **screw (ScLERP) interpolation** extends this to full $SE(3)$ poses with a single coupled helical motion.

#### Cartesian Pitfalls

- Inverse kinematics must be solved at *every* interpolation cycle (or on a finer path discretization) and the solution branch must remain consistent, otherwise joint flips occur.
- Straight lines in task space can pass near singularities, causing joint-velocity spikes ($\dot{q} = J^{-1}\dot{x}$ with $J$ nearly singular). Solutions include speed scaling, damped least squares, or replanning.
- Joint limits must be validated on the resulting joint trajectory, not just on the Cartesian waypoints.

---

### Online Trajectory Generation

Offline generation assumes the goal is known in advance. **Online trajectory generation (OTG)** recomputes the trajectory every control cycle from the *current* state $(q, \dot{q}, \ddot{q})$ toward a possibly changing target state, while respecting kinematic limits. It guarantees a continuous output even when the target changes mid-motion (for example, visual servoing, teleoperation, human-robot interaction, conveyor tracking).

Properties of a good OTG:

- Deterministic computation time per cycle (suitable for hard real-time).
- Works from arbitrary initial states, including states already violating limits.
- Supports target velocity (not only target position), enabling tracking of moving targets.
- Supports per-axis limits and synchronization so all axes arrive simultaneously.

Open-source libraries in this space include Ruckig (jerk-limited, time-optimal, time-synchronized, with real-time-capable computation) and the Reflexxes Type II/IV lineage. [Inference] Library APIs and licensing differ between versions; consult the current repository documentation before adopting one.

Typical usage loop:

```text
input.current_{position,velocity,acceleration} = measured or last commanded state
input.target_{position,velocity,acceleration}  = new goal (may change every cycle)
input.max_{velocity,acceleration,jerk}         = per-axis limits
result = otg.update(input, output)             // O(1) per cycle
send(output.new_{position,velocity,acceleration})
input.current = output.new                     // feed back commanded state
```

Feeding back the *commanded* state, not the measured one, keeps the reference smooth; feeding back noisy measured state injects noise into the trajectory.

---

### Implementation Example: Trapezoidal Profile (Python)

**Example**

```python
import math

def trapezoid_profile(h, v_max, a_max):
    """Rest-to-rest single-axis trapezoidal/triangular profile.

    Returns (T, sample) where sample(t) -> (position, velocity, acceleration).
    """
    sign = 1.0 if h >= 0 else -1.0
    d = abs(h)
    if d < 1e-12:
        return 0.0, lambda t: (0.0, 0.0, 0.0)

    if d >= v_max**2 / a_max:          # trapezoidal: cruise phase exists
        v_p = v_max
        t_a = v_max / a_max
        t_c = d / v_max - t_a
    else:                               # triangular: v_max is never reached
        v_p = math.sqrt(d * a_max)
        t_a = v_p / a_max
        t_c = 0.0
    T = 2.0 * t_a + t_c

    def sample(t):
        if t <= 0.0:
            return 0.0, 0.0, sign * a_max
        if t >= T:
            return sign * d, 0.0, 0.0
        if t < t_a:                                     # acceleration
            a, v, q = a_max, a_max * t, 0.5 * a_max * t * t
        elif t < t_a + t_c:                             # cruise
            dt = t - t_a
            a, v, q = 0.0, v_p, 0.5 * a_max * t_a**2 + v_p * dt
        else:                                           # deceleration
            dt = t - t_a - t_c
            a = -a_max
            v = v_p - a_max * dt
            q = (0.5 * a_max * t_a**2 + v_p * t_c
                 + v_p * dt - 0.5 * a_max * dt * dt)
        return sign * q, sign * v, sign * a

    return T, sample


T, sample = trapezoid_profile(h=1.0, v_max=0.5, a_max=1.0)
print(f"T = {T:.3f} s")
for i in range(6):
    t = 0.5 * i
    q, v, a = sample(t)
    print(f"t={t:.1f}  q={q:.3f}  v={v:.3f}  a={a:.3f}")
```

**Output**

```text
T = 2.500 s
t=0.0  q=0.000  v=0.000  a=1.000
t=0.5  q=0.125  v=0.500  a=0.000
t=1.0  q=0.375  v=0.500  a=0.000
t=1.5  q=0.625  v=0.500  a=0.000
t=2.0  q=0.875  v=0.500  a=-1.000
t=2.5  q=1.000  v=0.000  a=0.000
```

Check: $t_a = 0.5$ s, $t_c = 1.5$ s, so $T = 0.5 + 1.5 + 0.5 = 2.5$ s, which matches $T = h/v_{max} + v_{max}/a_{max} = 2 + 0.5$.

#### Quintic Coefficients and Quaternion SLERP (Python)

```python
import numpy as np

def quintic_coeffs(q0, v0, a0, q1, v1, a1, T):
    h = q1 - q0
    c0, c1, c2 = q0, v0, a0 / 2.0
    c3 = (20*h - (8*v1 + 12*v0)*T - (3*a0 - a1)*T**2) / (2*T**3)
    c4 = (-30*h + (14*v1 + 16*v0)*T + (3*a0 - 2*a1)*T**2) / (2*T**4)
    c5 = (12*h - 6*(v1 + v0)*T + (a1 - a0)*T**2) / (2*T**5)
    return np.array([c0, c1, c2, c3, c4, c5])

def eval_quintic(c, t):
    q = c[0] + c[1]*t + c[2]*t**2 + c[3]*t**3 + c[4]*t**4 + c[5]*t**5
    v = c[1] + 2*c[2]*t + 3*c[3]*t**2 + 4*c[4]*t**3 + 5*c[5]*t**4
    a = 2*c[2] + 6*c[3]*t + 12*c[4]*t**2 + 20*c[5]*t**3
    return q, v, a

def slerp(q0, q1, u):
    q0 = q0 / np.linalg.norm(q0)
    q1 = q1 / np.linalg.norm(q1)
    d = float(np.dot(q0, q1))
    if d < 0.0:                       # take the short arc (double cover)
        q1, d = -q1, -d
    if d > 0.9995:                    # nearly parallel: normalized lerp
        q = q0 + u * (q1 - q0)
        return q / np.linalg.norm(q)
    theta = np.arccos(d)
    return (np.sin((1 - u) * theta) * q0 + np.sin(u * theta) * q1) / np.sin(theta)
```

---

### Real-Time Interpolator Architecture

#### Separation of Concerns

A robust software structure splits non-real-time and real-time work:

| Layer | Thread / context | Responsibility |
| --- | --- | --- |
| Planner / Generator | Non-real-time | Solve for waypoints, compute splines, time parameterization, validate limits |
| Hand-off buffer | Lock-free | Transfer an immutable trajectory object to the real-time side |
| Interpolator | Real-time cycle | Evaluate $q(t_k)$, $\dot{q}(t_k)$, $\ddot{q}(t_k)$ at each tick |
| Controller | Real-time cycle | Track the reference with feedback and feedforward |

```mermaid
sequenceDiagram
    participant P as Planner (non-RT)
    participant B as Lock-free Buffer
    participant I as Interpolator (RT)
    participant C as Servo Controller (RT)
    P->>P: Plan path, time-parameterize, validate limits
    P->>B: Publish immutable Trajectory
    loop Every control period Ts
        I->>B: Poll for new trajectory (non-blocking)
        I->>I: Evaluate q, qd, qdd at t_k
        I->>C: Reference sample
        C->>C: Feedback + feedforward law
    end
```

#### C++ Sketch of the Real-Time Evaluator

```cpp
#include <array>
#include <cstddef>
#include <vector>

struct Sample { double q, v, a; };

// One quintic segment, precomputed offline. No allocation at evaluation time.
struct QuinticSegment {
    double t0, t1;               // segment time bounds [s]
    std::array<double, 6> c;     // coefficients in local time (t - t0)

    Sample eval(double t) const noexcept {
        const double s = t - t0;
        const double s2 = s * s, s3 = s2 * s, s4 = s3 * s, s5 = s4 * s;
        return {
            c[0] + c[1]*s + c[2]*s2 + c[3]*s3 + c[4]*s4 + c[5]*s5,
            c[1] + 2*c[2]*s + 3*c[3]*s2 + 4*c[4]*s3 + 5*c[5]*s4,
            2*c[2] + 6*c[3]*s + 12*c[4]*s2 + 20*c[5]*s3
        };
    }
};

class Interpolator {
public:
    // Called from non-RT context, then handed over via a lock-free mechanism.
    explicit Interpolator(std::vector<QuinticSegment> segs)
        : segs_(std::move(segs)) {}

    // Real-time safe: no heap allocation, no locks, bounded execution time.
    Sample sample(double t) noexcept {
        if (segs_.empty()) return {0, 0, 0};
        if (t <= segs_.front().t0) return segs_.front().eval(segs_.front().t0);
        if (t >= segs_.back().t1)  return segs_.back().eval(segs_.back().t1);
        // Time is monotonic in a control loop: advance the cached index forward.
        while (idx_ + 1 < segs_.size() && t >= segs_[idx_].t1) ++idx_;
        return segs_[idx_].eval(t);
    }

private:
    std::vector<QuinticSegment> segs_;
    std::size_t idx_ = 0;
};
```

Design notes:

- **Cached segment index:** control-loop time is monotonic, so segment lookup is amortized $O(1)$ rather than $O(\log n)$ binary search.
- **Evaluate from time, not from accumulated increments:** computing $q(t_k)$ directly avoids numerical drift that accumulates when adding $\dot{q}\,T_s$ each cycle.
- **Local time per segment:** polynomials in $(t-t_0)$ are better conditioned than polynomials in global time.
- **Absolute-time sleeping:** drive the loop with an absolute-deadline timer (for example, `clock_nanosleep` with `TIMER_ABSTIME` on a real-time Linux kernel) rather than relative sleeps, to avoid cumulative period drift.

#### Real-Time Engineering Considerations

- **Determinism:** avoid dynamic memory allocation, unbounded loops, exceptions, and blocking calls in the control cycle.
- **Jitter handling:** use measured elapsed time (or the nominal period, depending on the controller) consistently, and monitor deadline overruns. A late cycle should not produce a time jump larger than the velocity and acceleration limits allow.
- **Trajectory switching:** when a new trajectory replaces a running one, start it from the current *commanded* state (position, velocity, acceleration). Switching to a trajectory that starts at rest while the robot is moving injects a velocity discontinuity.
- **Stop behavior:** define a deterministic emergency-stop profile (maximum deceleration within limits), since the nominal profile may be unsafe to abort abruptly.
- **Units and time base:** standardize on SI units (rad, m, s) internally; convert at the boundaries only.
- **Interpolation rate vs. control rate:** a planner may emit points at 10 to 100 Hz while the servo loop runs at 1 kHz or more. The interpolator bridges that gap; its output rate must match the controller's expected cycle.

---

### Framework Integration

#### ROS 2 and ros2_control

Trajectories in ROS 2 are commonly exchanged as `trajectory_msgs/msg/JointTrajectory`, an array of `JointTrajectoryPoint` entries. Each point carries `positions`, optionally `velocities`, `accelerations`, `effort`, and a `time_from_start`.

```text
JointTrajectory
 ├─ header
 ├─ joint_names[]
 └─ points[]
     ├─ positions[]
     ├─ velocities[]      (optional)
     ├─ accelerations[]   (optional)
     ├─ effort[]          (optional)
     └─ time_from_start
```

The `joint_trajectory_controller` (from `ros2_controllers`) interpolates between the received points. Its interpolation order depends on which fields are supplied: [Inference] positions only typically yields linear interpolation, positions with velocities typically yields cubic, and positions with velocities and accelerations typically yields quintic. Behavior, parameter names (for example, the interpolation method option), and tolerances vary by distribution and version, so verify against the documentation for the installed release.

Providing consistent velocities and accelerations in the message is therefore not cosmetic: it selects a smoother interpolation and supplies feedforward terms.

#### MoveIt 2 Time Parameterization

MoveIt planners generally return a geometric path, and a post-processing "time parameterization" step produces timestamps. Available approaches (names and availability vary by version) include iterative parabolic parameterization, iterative spline parameterization, time-optimal trajectory generation (TOTG), and Ruckig-based smoothing as a request adapter. Choose based on whether jerk limits matter, whether the path has sharp corners, and how much computation time is available.

#### CNC and G-code Controllers

CNC interpolators generally handle linear (G01) and circular (G02/G03) moves, with look-ahead over many blocks to decide corner speeds. Key concepts: feed-rate override scaling the time parameterization $s(t)$ without changing the path, junction-deviation or tolerance-based corner speed, and jerk-limited acceleration profiles for surface quality.

---

### Testing and Validation

Trajectory code is well suited to property-based and numerical testing, because correctness conditions are mathematical.

| Property | Check |
| --- | --- |
| Boundary conditions | $q(0)=q_0$, $q(T)=q_1$, and boundary velocity/acceleration match requirements |
| Limit compliance | $\max\lvert\dot{q}\rvert \le v_{max}$, $\max\lvert\ddot{q}\rvert \le a_{max}$, $\max\lvert\dddot{q}\rvert \le j_{max}$ (with numerical tolerance) |
| Continuity | No jumps at segment joins in $q$, $\dot{q}$ (and $\ddot{q}$ for $C^2$) |
| Monotonicity | For a rest-to-rest move, $q$ is monotonic (no overshoot) |
| Consistency | Numerical derivative of $q$ matches analytic $\dot{q}$ within tolerance |
| Time scaling | Scaling duration by $k$ scales velocity by $1/k$ and acceleration by $1/k^2$ |
| Quaternion validity | $\lVert\mathbf{q}\rVert = 1$ throughout; angular speed is constant for SLERP |

```python
import numpy as np
import pytest

@pytest.mark.parametrize("h,v,a", [(1.0, 0.5, 1.0), (0.1, 0.5, 1.0), (-2.0, 1.0, 3.0)])
def test_trapezoid_limits_and_endpoints(h, v, a):
    T, sample = trapezoid_profile(h, v, a)
    ts = np.linspace(0.0, T, 2001)
    qs, vs, as_ = zip(*(sample(t) for t in ts))
    assert qs[0] == pytest.approx(0.0, abs=1e-9)
    assert qs[-1] == pytest.approx(h, abs=1e-9)
    assert max(abs(x) for x in vs) <= v + 1e-9
    assert max(abs(x) for x in as_) <= a + 1e-9
    assert vs[0] == pytest.approx(0.0, abs=1e-9)
    assert vs[-1] == pytest.approx(0.0, abs=1e-9)
```

Additional practices: replay recorded trajectories through the real controller in simulation and plot reference vs. measured tracking error; log deadline overruns in the real-time loop; and fuzz inputs with zero-length moves, tiny moves, very large moves, reversed directions, and identical consecutive waypoints.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Interpolating Euler angles | Non-uniform rotation, gimbal lock | Use quaternion SLERP or $SO(3)$ interpolation |
| Forgetting the quaternion sign flip | Robot rotates the long way around | Negate $\mathbf{q}_1$ if $\mathbf{q}_0\cdot\mathbf{q}_1<0$ |
| Spline overshoot | Violates joint limits or collides between waypoints | Validate the dense trajectory; use monotone splines or tighter waypoints |
| Zero or tiny segment durations | Division by zero, huge accelerations | Enforce a minimum duration; skip duplicate waypoints |
| Ignoring the triangular case | Wrong $T$ and exceeded velocity for short moves | Always branch on $h$ vs. $v_{max}^2/a_{max}$ |
| Per-joint independent profiles | Joints finish at different times, so the end-effector path distorts | Synchronize all joints to the slowest joint's duration |
| Switching trajectories from rest | Velocity discontinuity on re-target | Start new trajectory from the current commanded state |
| Integrating increments each cycle | Numerical drift and accumulated error | Evaluate closed-form at absolute time |
| Limits checked only at knots | Peaks between knots are missed | Check extrema analytically or on dense sampling |
| Using measured state as OTG input | Noise enters the reference | Feed back the commanded state |
| No feedforward | Larger tracking error during acceleration | Pass $\dot{q}_{ref}$ and $\ddot{q}_{ref}$ to the controller |

---

### Method Comparison

| Method | Continuity | Passes through waypoints | Real-time cost | Strengths | Weaknesses |
| --- | --- | --- | --- | --- | --- |
| Linear + blends (LSPB) | $C^1$ | Near (blended) | Very low | Simple, predictable | Not $C^2$ |
| Cubic spline | $C^2$ (between knots) | Exactly | Low (solve offline) | Smooth, standard | Overshoot, global coupling |
| Quintic segments | $C^2$ | Exactly | Low | Specify accel boundaries | Needs velocity/accel at each knot |
| B-spline / NURBS | $C^{p-1}$ | Approximate (control points) | Low-moderate | Local control, CAD/CAM | Control points are not on the curve |
| Trapezoid / S-curve | $C^1$ / $C^2$ | Endpoints only | Very low | Minimum-time under limits | Point-to-point focus |
| TOPP-RA / TOTG | Depends on path | Follows given path | Moderate (offline) | Time-optimal on a fixed path | Needs path and constraint model |
| Online generator (Ruckig-style) | $C^2$ output | Target state | Low per cycle | Re-targeting at any time | Library-specific limits and licensing |

**Conclusion**

Trajectory generation converts geometric intent into executable motion by choosing a time law that respects kinematic and dynamic limits, and interpolation delivers that law to the controller at a fixed rate. Quintic and S-curve profiles give continuous acceleration for smooth motion, splines and blends connect multiple waypoints, quaternion methods handle orientation correctly, time-optimal parameterization extracts maximum speed from a fixed path, and online generators handle changing goals. A production implementation separates non-real-time planning from a deterministic real-time evaluator, evaluates closed-form polynomials at absolute time, hands off trajectories from the *current commanded state*, and validates limits and continuity with automated tests.

---

**Related Topics**

- Jerk-limited motion planning and 7-segment S-curve degenerate cases
- Time-Optimal Path Parameterization (TOPP-RA) and constraint modeling
- Online trajectory generation libraries (Ruckig, Reflexxes) and integration patterns
- Quaternion splines (SQUAD) and screw-motion interpolation on $SE(3)$
- Inverse kinematics, singularity avoidance, and redundancy resolution along Cartesian paths
- ros2_control `joint_trajectory_controller` configuration and tolerances
- MoveIt 2 time-parameterization plugins and request adapters
- CNC look-ahead, junction deviation, and NURBS interpolators
- Feedforward control design using reference velocity and acceleration
- Real-time Linux scheduling, lock-free data exchange, and jitter analysis
- Input shaping and vibration suppression for flexible manipulators
- Trajectory optimization (minimum-snap, CHOMP, STOMP, TrajOpt)