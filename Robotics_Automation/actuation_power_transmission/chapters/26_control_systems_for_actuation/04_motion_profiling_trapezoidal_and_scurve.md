## Motion Profiling: Trapezoidal and S-Curve

### Overview

Motion profiling is the process of generating a time-based trajectory — position, velocity, acceleration, and sometimes jerk — that commands an actuator (motor, linear stage, robotic joint) to move from an initial state to a final state in a controlled, predictable manner. Rather than commanding a raw setpoint step (which demands instantaneous infinite acceleration and is physically unrealizable), a motion profile pre-computes a smooth, kinematically feasible reference trajectory that respects the actuator's physical limits.

The two dominant profile families in industrial and robotic actuation are the **trapezoidal velocity profile** and the **S-curve (jerk-limited) profile**. Both are feedforward trajectory generators typically fed into a closed-loop position or velocity controller (e.g., PID, cascaded PID, or state-space controller) as the reference signal.

### Why Profile Motion at All

**Key Points**

- A step position command implies infinite velocity and acceleration at $t=0$, which no physical actuator can produce.
- Uncontrolled acceleration transients excite mechanical resonances, cause belt/gear backlash slap, and induce overshoot in the closed-loop controller.
- A motion profile bounds velocity ($v_{max}$), acceleration ($a_{max}$), and optionally jerk ($j_{max}$) to values the mechanism and drive electronics can actually deliver.
- Profiling decouples trajectory generation from feedback control: the controller tracks a feasible reference instead of fighting an infeasible one.

### Trapezoidal Velocity Profile

The trapezoidal profile is named for the shape of its velocity-vs-time curve: a linear ramp up (acceleration phase), a flat plateau (constant velocity/cruise phase), and a linear ramp down (deceleration phase).

#### Three-Phase Structure

1. **Acceleration phase** — velocity rises linearly from $0$ to $v_{max}$ at constant acceleration $a_{max}$.
2. **Cruise phase** — velocity holds constant at $v_{max}$.
3. **Deceleration phase** — velocity falls linearly from $v_{max}$ to $0$ at constant deceleration $-a_{max}$ (often symmetric with phase 1).

If the commanded distance is too short to reach $v_{max}$ before deceleration must begin, the cruise phase collapses to zero duration and the profile degenerates into a **triangular profile**.

#### Governing Equations

For a total displacement $d$, maximum velocity $v_{max}$, and maximum acceleration $a_{max}$:

Time to reach cruise velocity:

$$t_a = \frac{v_{max}}{a_{max}}$$

Distance covered during acceleration (and symmetrically during deceleration):

$$d_a = \frac{1}{2} a_{max} t_a^2 = \frac{v_{max}^2}{2 a_{max}}$$

If $2 d_a \leq d$ (trapezoidal case), cruise distance and time are:

$$d_c = d - 2d_a \qquad t_c = \frac{d_c}{v_{max}}$$

Total move time:

$$T = 2t_a + t_c$$

If $2d_a > d$ (triangular case — the profile never reaches $v_{max}$), solve for the achieved peak velocity $v_{peak}$:

$$v_{peak} = \sqrt{a_{max} \cdot d}$$



$$T = 2\sqrt{\frac{d}{a_{max}}}$$

#### Piecewise Position Function

$$x(t) = \begin{cases}
\frac{1}{2} a_{max} t^2 & 0 \le t < t_a \\
d_a + v_{max}(t - t_a) & t_a \le t < t_a + t_c \\
d - \frac{1}{2} a_{max}(T - t)^2 & t_a + t_c \le t \le T
\end{cases}$$

#### Velocity/Acceleration Shape (SVG Diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="monospace" font-size="11">
<text x="200" y="18" font-size="13" font-weight="bold">Trapezoidal Velocity Profile (svg_diagram)</text>
<line x1="50" y1="200" x2="600" y2="200" stroke="#333" stroke-width="1.5" />
<line x1="50" y1="200" x2="50" y2="40" stroke="#333" stroke-width="1.5" />
<text x="30" y="45" fill="#333">v</text>
<text x="590" y="218" fill="#333">t</text>
<polyline points="50,200 150,80 400,80 500,200" fill="none" stroke="#1a73e8" stroke-width="2.5" />
<line x1="150" y1="200" x2="150" y2="80" stroke="#aaa" stroke-dasharray="3,3" />
<line x1="400" y1="200" x2="400" y2="80" stroke="#aaa" stroke-dasharray="3,3" />
<line x1="50" y1="80" x2="150" y2="80" stroke="#aaa" stroke-dasharray="3,3" />
<text x="80" y="230" fill="#555">accel (t_a)</text>
<text x="250" y="230" fill="#555">cruise (t_c)</text>
<text x="420" y="230" fill="#555">decel (t_a)</text>
<text x="20" y="83" fill="#555">v_max</text>
</svg>

#### Advantages and Limitations

- **Advantages:** Simple closed-form equations, minimal computation (suitable for low-cost microcontrollers), fast time-to-target for a given $v_{max}/a_{max}$ budget.
- **Limitations:** Acceleration is discontinuous at the corners of the trapezoid (instantaneous jumps between $0$ and $\pm a_{max}$), which means **jerk is theoretically infinite** at those four transition points. This excites structural resonance and causes mechanical shock, audible noise, and increased wear in high-precision or high-speed systems.

### S-Curve (Jerk-Limited) Profile

The S-curve profile addresses the trapezoidal profile's discontinuous-acceleration problem by adding a **jerk-limited transition**, so acceleration itself ramps smoothly rather than switching instantaneously. The velocity-time curve takes on an "S" shape at each transition instead of a sharp corner — hence the name.

#### Seven-Phase Structure

A full S-curve profile has up to seven phases (a superset of the trapezoid's three):

1. Jerk-up (acceleration increasing from $0$ to $a_{max}$)
2. Constant acceleration at $a_{max}$
3. Jerk-down (acceleration decreasing from $a_{max}$ to $0$, velocity reaches $v_{max}$)
4. Constant velocity (cruise)
5. Jerk-down/negative (deceleration increasing in magnitude from $0$ to $-a_{max}$)
6. Constant deceleration at $-a_{max}$
7. Jerk-up (deceleration magnitude decreasing back to $0$, velocity reaches $0$)

If any acceleration segment is too short to reach $a_{max}$ before the corresponding jerk-down phase must start, phases 2 and/or 6 collapse — this is analogous to the trapezoid degenerating to a triangle, and is sometimes called an incomplete or "modified" S-curve.

#### Governing Equations

With jerk bounded by $\pm j_{max}$:

Time to ramp acceleration from $0$ to $a_{max}$:

$$t_j = \frac{a_{max}}{j_{max}}$$

Velocity gained during a single jerk phase:

$$\Delta v_j = \frac{1}{2} j_{max} t_j^2 = \frac{a_{max}^2}{2 j_{max}}$$

If the full acceleration profile (two jerk phases plus a constant-acceleration phase) is used, the constant-acceleration duration is:

$$t_{a,const} = \frac{v_{max} - 2\Delta v_j}{a_{max}}$$

Position as a function of time is a **piecewise quintic (5th-order) polynomial** per segment, since acceleration is now piecewise-linear (jerk is piecewise-constant), velocity is piecewise-quadratic, and position is piecewise-cubic within each jerk segment — the overall trajectory across all seven phases is $C^2$ continuous (continuous position, velocity, and acceleration).

For the jerk-up phase starting at $t=0$ with initial velocity $v_0$ and position $x_0$:

$$a(t) = j_{max} t$$



$$v(t) = v_0 + \frac{1}{2} j_{max} t^2$$



$$x(t) = x_0 + v_0 t + \frac{1}{6} j_{max} t^3$$

Analogous cubic-in-jerk-segment, quadratic-in-velocity, linear-in-acceleration expressions apply to each of the seven phases with appropriately shifted initial conditions.

#### Acceleration/Velocity Shape (SVG Diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="monospace" font-size="11">
<text x="180" y="18" font-size="13" font-weight="bold">S-Curve Velocity Profile (svg_diagram)</text>
<line x1="50" y1="200" x2="600" y2="200" stroke="#333" stroke-width="1.5" />
<line x1="50" y1="200" x2="50" y2="40" stroke="#333" stroke-width="1.5" />
<text x="30" y="45" fill="#333">v</text>
<text x="590" y="218" fill="#333">t</text>
<path d="M50,200 C90,200 90,80 150,80 L400,80 C460,80 460,200 500,200" fill="none" stroke="#d93025" stroke-width="2.5" />
<text x="60" y="230" fill="#555">jerk↑ accel↑ jerk↓</text>
<text x="250" y="230" fill="#555">cruise</text>
<text x="410" y="230" fill="#555">jerk↓ decel↑ jerk↑</text>
</svg>

#### S-Curve vs. Trapezoidal Acceleration Comparison

```mermaid
graph LR
    subgraph Trapezoidal
    A1["Accel: step to a_max"] --> A2["Constant a_max"] --> A3["Decel: step to 0"]
    end
    subgraph S-Curve
    B1["Jerk-limited ramp to a_max"] --> B2["Constant a_max"] --> B3["Jerk-limited ramp to 0"]
    end
```

#### Advantages and Limitations

- **Advantages:** Continuous acceleration eliminates jerk spikes, dramatically reducing mechanical vibration, resonance excitation, and load-cell/end-effector overshoot. Preferred in precision CNC, semiconductor handling, robotic arms with payload, and any system with a flexible coupling or belt drive.
- **Limitations:** More complex to compute in real time — requires tracking seven phase boundaries instead of three, and often needs online re-planning if a move is interrupted. Total move time $T$ is longer than an equivalent trapezoidal move for the same $v_{max}$ and $a_{max}$, since time is "spent" ramping acceleration rather than holding it at maximum. [Inference] The exact time penalty depends on the ratio $a_{max}/j_{max}$ chosen and is not a fixed percentage across all systems.

### Comparative Summary

| Property | Trapezoidal | S-Curve |
| --- | --- | --- |
| Position continuity | $C^0$ | $C^0$ |
| Velocity continuity | $C^1$ | $C^1$ |
| Acceleration continuity | Discontinuous (step) | $C^1$ (continuous) |
| Jerk | Unbounded (impulses) | Bounded by $j_{max}$ |
| Computational cost | Low | Moderate–high |
| Mechanical vibration excitation | Higher | Lower |
| Time-optimality (for given $v_{max}, a_{max}$) | Faster | Slower (by the jerk-ramp overhead) |
| Typical use cases | 3D printers, low-cost CNC, hobby servos | Precision robotics, semiconductor equipment, elevators, high-end CNC |

### Implementation Considerations

**Key Points**

- Both profiles are commonly implemented as **feedforward trajectory generators**: the profile computes $x_{ref}(t)$, $v_{ref}(t)$, $a_{ref}(t)$ at each control tick, and these feed a position/velocity/acceleration feedforward term summed with PID feedback correction.
- Real-time re-planning (trajectory replanning mid-move, e.g., for obstacle avoidance or an emergency stop) is significantly harder for S-curves because the current phase and residual jerk state must be tracked; trapezoidal re-planning only needs current position/velocity.
- Many motion controller ICs and libraries (e.g., Texas Instruments DRV8711 ecosystem docs, Trinamic/Analog Devices TMC ramp generators, ROS's `ruckig` and `trajectory_msgs` libraries) provide S-curve generation natively. [Unverified] Specific feature availability and API names vary by vendor and firmware version, so consult the current datasheet or library documentation before implementation.
- A common simplified approximation to a full S-curve is the **symmetrical 7-segment profile with equal jerk time**, which reduces the free parameters to just $v_{max}$, $a_{max}$, and $j_{max}$.

#### Example: Trapezoidal Profile Parameter Calculation

Given: $d = 100\text{ mm}$, $v_{max} = 50\text{ mm/s}$, $a_{max} = 200\text{ mm/s}^2$

$$t_a = \frac{v_{max}}{a_{max}} = \frac{50}{200} = 0.25\text{ s}$$



$$d_a = \frac{v_{max}^2}{2a_{max}} = \frac{2500}{400} = 6.25\text{ mm}$$

Since $2d_a = 12.5\text{ mm} \leq 100\text{ mm}$, the trapezoidal (non-degenerate) case applies:

$$d_c = 100 - 12.5 = 87.5\text{ mm} \qquad t_c = \frac{87.5}{50} = 1.75\text{ s}$$



$$T = 2(0.25) + 1.75 = 2.25\text{ s}$$

#### Example: Checking for Triangular Degeneration

Given: $d = 5\text{ mm}$, $v_{max} = 50\text{ mm/s}$, $a_{max} = 200\text{ mm/s}^2$

From above, $d_a = 6.25\text{ mm}$, so $2d_a = 12.5\text{ mm} > d = 5\text{ mm}$ — the profile cannot reach $v_{max}$ and degenerates to triangular:

$$v_{peak} = \sqrt{a_{max} \cdot d} = \sqrt{200 \times 5} = \sqrt{1000} \approx 31.6\text{ mm/s}$$



$$T = 2\sqrt{\frac{d}{a_{max}}} = 2\sqrt{\frac{5}{200}} \approx 0.316\text{ s}$$

**Related Topics**

- Jerk-limited trajectory generation libraries (e.g., time-optimal trajectory generation, Ruckig-style online planners)
- PID and cascaded feedforward/feedback control loop integration with motion profiles
- Mechanical resonance and structural bandwidth limits in actuator sizing
- Multi-axis trajectory synchronization and coordinated motion (electronic camming/gearing)
- Look-ahead trajectory blending for continuous multi-segment paths (as used in CNC G-code interpolation)