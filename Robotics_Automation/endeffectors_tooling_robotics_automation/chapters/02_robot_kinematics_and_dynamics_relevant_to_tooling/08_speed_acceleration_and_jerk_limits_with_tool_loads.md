## Speed, Acceleration, and Jerk Limits with Tool Loads


### Overview

A robot's motion limits are not fixed properties of the manipulator alone. They are the outcome of a constraint set in which the tool and workpiece mass properties (payload mass, center of gravity, and inertia tensor) reduce the torque and force margin available for acceleration, while the drive train, structure, and safety functions cap velocity and rate of change of acceleration independently.

Three derivatives of position define the motion envelope:

- **Speed (velocity)** $v = \dot{x}$ or $\dot{q}$: limited by motor back-EMF and rated speed, gearbox input speed, safety regulations, and process requirements.
- **Acceleration** $a = \ddot{x}$ or $\ddot{q}$: limited by available motor torque after subtracting gravity, friction, and process torque, divided by the total inertia including the tool load.
- **Jerk** $j = \dddot{x}$ or $\dddot{q}$: limited by structural resonance, gearbox and coupling shock loading, drive current slew rate, and payload retention (a part sliding in a gripper or a liquid slopping in a container).

End-effector loads couple into all three limits. A heavy or long tool reduces achievable acceleration, may require lower peak speeds to keep stopping distances safe, and often requires jerk limiting to avoid exciting the wrist-tool resonance and to keep grasped parts in place.

**Key Points**

- Attainable acceleration is inversely related to load inertia: $\alpha_{max}\approx(\tau_{max}-\tau_g-\tau_f)/I_{total}$.
- Speed limits are set by motor and gearbox ratings, the safety standard in force for the application, and stopping-distance requirements that grow with payload energy.
- Jerk limits control the bandwidth of the trajectory; a jerk-limited profile has a finite-frequency spectrum that can be kept below the first structural resonance.
- Controllers apply payload-dependent scaling automatically only if the load data (mass, CoG, inertia) are correctly entered; incorrect data lead to overloads or, conversely, unnecessarily conservative motion.
- Grasp retention (friction-limited holding) adds a tool-specific acceleration limit independent of the robot's own torque capability.

### Kinematic Definitions and Profile Types

For a single-axis move from $q_0$ to $q_f$ with distance $D=q_f-q_0$, common trajectory profiles differ by which derivative is bounded.

| Profile | Bounded quantities | Continuity | Notes |
| --- | --- | --- | --- |
| Trapezoidal velocity | $v_{max}$, $a_{max}$ | Velocity continuous, acceleration discontinuous | Infinite jerk at switching instants; excites vibration |
| S-curve (jerk-limited, 7-segment) | $v_{max}$, $a_{max}$, $j_{max}$ | Acceleration continuous | Standard for industrial and CNC-like systems |
| Polynomial (cubic, quintic) | Endpoint boundary conditions | Quintic gives continuous position, velocity, acceleration | Peak derivatives determined by duration $T$ |
| Minimum-jerk | Minimizes $\int j^2\,dt$ | Smooth to high order | Common in human-like or compliant motion |
| Time-optimal (bang-bang in torque) | Torque or acceleration limits | Acceleration discontinuous | Fastest, but demands full dynamic limits and produces high jerk |

**Trapezoidal profile relations.** With acceleration time $t_a=v_{max}/a_{max}$, the move is triangular if:

$$D < \frac{v_{max}^2}{a_{max}}$$

in which case the peak velocity is $v_{peak}=\sqrt{a_{max}D}$ and total time $T=2\sqrt{D/a_{max}}$. Otherwise the total time is:

$$T = \frac{D}{v_{max}} + \frac{v_{max}}{a_{max}}$$

**Quintic (minimum-jerk) point-to-point profile.** For a rest-to-rest move over duration $T$ with normalized time $\tau=t/T$:

$$q(t) = q_0 + D\left(10\tau^3 - 15\tau^4 + 6\tau^5\right)$$

Peak values:

$$v_{peak} = \frac{15}{8}\frac{D}{T}, \qquad a_{peak} = \frac{10}{\sqrt{3}}\frac{D}{T^2}\approx 5.77\frac{D}{T^2}, \qquad j_{peak} = 60\frac{D}{T^3}$$

These expressions let a planner solve directly for the minimum duration $T$ that satisfies all three limits:

$$T_{min} = \max\left\{\frac{15D}{8\,v_{max}},\ \sqrt{\frac{5.77\,D}{a_{max}}},\ \left(\frac{60D}{j_{max}}\right)^{1/3}\right\}$$

**Example:** $D = 1.0$ rad on an axis with $v_{max}=3$ rad/s, $a_{max}=12$ rad/s², $j_{max}=150$ rad/s³.

$$T_v = \frac{15\times1.0}{8\times3}=0.625\ \text{s},\quad T_a=\sqrt{\frac{5.77}{12}}=0.693\ \text{s},\quad T_j=\left(\frac{60}{150}\right)^{1/3}=0.737\ \text{s}$$

$T_{min}=0.737$ s, so jerk is the binding constraint for this move.

#### Seven-Segment S-Curve

The jerk-limited profile consists of seven phases: jerk $+j_{max}$, constant acceleration, jerk $-j_{max}$, cruise, jerk $-j_{max}$, constant deceleration, jerk $+j_{max}$. With limits $v_{max}, a_{max}, j_{max}$:

- Jerk phase duration: $t_j = a_{max}/j_{max}$ (if the acceleration limit is reached).
- Velocity gained during the two jerk phases of acceleration: $v_j = a_{max}\,t_j = a_{max}^2/j_{max}$.
- If $v_{max} \ge a_{max}^2/j_{max}$, a constant-acceleration segment exists with duration $t_c = (v_{max}-v_j)/a_{max}$; otherwise the acceleration limit is never reached and the profile has no constant-acceleration plateau.
- Acceleration phase total: $t_{acc}=2t_j+t_c$.
- Distance covered in acceleration, in the case where all limits are active: $d_{acc}=\tfrac12 v_{max}\,t_{acc}$ (symmetry of the S-curve).
- Cruise duration: $t_{cruise}=(D-2d_{acc})/v_{max}$ if positive.

```python
import numpy as np

def scurve_times(D, v_max, a_max, j_max):
    """
    Returns (t_j, t_c, t_cruise) for a symmetric 7-segment S-curve, rest-to-rest.
    Assumes D > 0. Returns None for t_cruise = 0 cases requiring reduced peak.
    """
    # Time to reach a_max with jerk limit
    t_j = a_max / j_max
    v_j = a_max * t_j                      # velocity gained in the two jerk segments
    if v_max >= v_j:
        t_c = (v_max - v_j) / a_max        # constant-acceleration plateau
    else:
        # a_max not reached; reduce jerk phase so peak accel satisfies v_max
        t_j = np.sqrt(v_max / j_max)
        t_c = 0.0
    t_acc = 2 * t_j + t_c
    d_acc = 0.5 * v_max * t_acc            # distance during acceleration (equal to decel)
    if D >= 2 * d_acc:
        t_cruise = (D - 2 * d_acc) / v_max
    else:
        t_cruise = None                    # v_max never reached: re-solve with lower peak
    return t_j, t_c, t_cruise
```

**Output:** the three segment durations for a move that reaches full speed. When `t_cruise` is `None`, the peak velocity must be reduced and the phase durations re-solved (a standard reduced-profile case handled by trajectory generators).

### How Tool Loads Reduce Achievable Acceleration

#### Torque Budget per Joint

For joint $j$, motor torque available after fixed demands limits acceleration:

$$\alpha_{j,max}(\mathbf{q}) = \frac{\tau_{j,max} - \tau_{g,j}(\mathbf{q}) - \tau_{f,j} - \tau_{ext,j} - \tau_{coupling,j}}{M_{jj}(\mathbf{q})}$$

where:

- $\tau_{j,max}$ is the available joint torque (peak or continuous depending on the duty cycle);
- $\tau_{g,j}$ is gravity torque, which grows with payload mass and CoG offset;
- $\tau_{f,j}$ is friction torque;
- $\tau_{ext,j}$ is process torque mapped through the Jacobian transpose;
- $\tau_{coupling,j}$ groups Coriolis, centrifugal, and off-diagonal inertial coupling terms;
- $M_{jj}$ is the diagonal element of the joint-space mass matrix, which contains the payload's contribution.

The payload enters $M_{jj}$ through the added inertia:

$$\Delta M_{jj} = m\,\mathbf{J}_{v,j}^T\mathbf{J}_{v,j} + \mathbf{J}_{\omega,j}^T\,\mathbf{I}_c\,\mathbf{J}_{\omega,j}$$

so both mass (through $\mathbf{J}_v$, which grows with lever arm) and rotational inertia reduce the attainable acceleration.

**Two-sided torque window.** Because the gravity term has a sign, the acceleration available in the two directions is asymmetric. Accelerating against gravity has less margin than accelerating with it:

$$\alpha_{j}^{+}=\frac{\tau_{max}-\tau_g-\tau_f}{I},\qquad \alpha_{j}^{-}=\frac{\tau_{max}+\tau_g-\tau_f}{I}$$

for a symmetric torque limit $\pm\tau_{max}$, with $\tau_g$ taken positive when it acts in the positive direction. Trajectory planners that use a single symmetric acceleration limit must choose the conservative value.

#### Worked Example: Acceleration Limit versus Payload

**Given** (illustrative): axis 2 (shoulder) with peak motor torque at joint output $\tau_{max}=400$ N·m; arm-only inertia about the axis at the current pose $I_{arm}=6.0$ kg·m²; payload CoG at $\ell=0.90$ m from the axis (horizontal); friction $\tau_f=15$ N·m; gravity torque from the arm itself $\tau_{g,arm}=90$ N·m.

**Case A: 5 kg payload**

$$\tau_{g,pay}=5\times9.81\times0.90=44.1\ \text{N·m},\qquad I_{pay}=5\times0.90^2=4.05\ \text{kg·m}^2$$



$$\alpha_{max}=\frac{400-90-44.1-15}{6.0+4.05}=\frac{250.9}{10.05}\approx 25.0\ \text{rad/s}^2$$

**Case B: 20 kg payload**

$$\tau_{g,pay}=20\times9.81\times0.90=176.6\ \text{N·m},\qquad I_{pay}=20\times0.90^2=16.2\ \text{kg·m}^2$$



$$\alpha_{max}=\frac{400-90-176.6-15}{6.0+16.2}=\frac{118.4}{22.2}\approx 5.33\ \text{rad/s}^2$$

**Output:** quadrupling the payload mass reduced the attainable acceleration by a factor of about 4.7. The reduction exceeds the mass ratio because both terms move against the payload: the numerator loses torque margin to gravity while the denominator gains inertia. This nonlinear penalty is why manufacturers publish payload-dependent acceleration or cycle-time derating, and why programmers should switch load data between empty and loaded states.

#### Continuous versus Peak Torque

Peak torque bounds instantaneous acceleration; the thermal (RMS) limit bounds sustained acceleration over the duty cycle:

$$\tau_{rms}=\sqrt{\frac{1}{T_c}\int_0^{T_c}\tau(t)^2\,dt}\le\tau_{cont}$$

Aggressive acceleration limits that satisfy the peak constraint can still overheat motors or drives in repetitive cycles. High payload with frequent short moves and little dwell is the most demanding case. [Inference: thermal time constants differ widely between robots; confirm with vendor duty-cycle tools.]

### Speed Limits

#### Sources of Speed Limits

| Source | Mechanism | Tool-load dependence |
| --- | --- | --- |
| Motor rated speed | Back-EMF and inverter voltage limit | Indirect: field weakening region has reduced torque, so load-carrying acceleration falls at high speed |
| Gearbox input speed limit | Bearing, lubricant, and heating limits | Heating grows with load torque, so allowable continuous speed may decrease with load |
| Encoder and drive limits | Maximum count rate or feedback bandwidth | None |
| Safety-rated speed limit | Reduced speed mode for teach or collaborative operation | Often a fixed TCP speed, for example a limit applied to the tool center point when in manual reduced-speed mode |
| Stopping distance and energy | Kinetic energy must be dissipated within safe distance | Directly depends on payload mass and inertia |
| Process speed | Weld travel speed, dispensing rate, cutting feed | Set by process, not robot |
| Tool limit | Maximum rated speed or acceleration of the tool | Vacuum cups, fragile parts, liquids, spindle bearings |

#### Kinetic Energy and Stopping

For a payload of mass $m$ with TCP speed $v$, the translational kinetic energy is $E_k=\tfrac12 m v^2$; rotational energy adds $\tfrac12\boldsymbol{\omega}^T\mathbf{I}\boldsymbol{\omega}$. The whole arm contributes as well, computed from the mass matrix:

$$E_{total}=\tfrac12\dot{\mathbf{q}}^T\mathbf{M}(\mathbf{q})\dot{\mathbf{q}}$$

Stopping time and distance depend on the deceleration the brakes and drives can deliver. For a constant deceleration $a_{stop}$:

$$t_{stop}=\frac{v}{a_{stop}},\qquad d_{stop}=\frac{v^2}{2a_{stop}}$$

Because $a_{stop}$ decreases with payload (same torque, more inertia), heavier loads have longer stopping distances at the same speed. Safety functions (safely limited speed, safe stop categories, and separation-distance calculations) must use stopping data measured or specified for the actual payload. Stopping performance is often published by the robot manufacturer for specific payload and speed combinations. [Inference: values vary by robot, stop category, and load; use vendor data or measure.]

**Example:** A robot stops with a 15 kg tool assembly from $v=1.5$ m/s TCP speed with $a_{stop}=6$ m/s² at the TCP:

$$t_{stop}=\frac{1.5}{6}=0.25\ \text{s},\qquad d_{stop}=\frac{1.5^2}{2\times6}=0.1875\ \text{m}$$

If the payload doubles and the achievable stopping deceleration falls to 4 m/s², $d_{stop}=0.28$ m, a 50 percent increase. Safeguarding distances computed with the lighter value would be inadequate.

#### Collaborative Operation Considerations

For power and force limiting applications, permissible contact force and pressure limit the allowable TCP speed at potential contact locations. The relevant relationship involves the effective mass of the moving robot and payload; a heavier or stiffer tool reduces the permissible speed for a given body region threshold. The calculation methods are defined in the applicable standard and technical specification for collaborative robots, and the current published versions should be consulted. [Inference: specific limit values depend on body region and edition of the standard; do not rely on remembered figures.]

Sharp, heavy, or protruding tool geometry can also make collaborative operation infeasible regardless of speed, since local pressure limits depend on contact area.

### Jerk Limits

#### Why Jerk Matters with Tool Loads

Jerk limits shape the frequency content of the commanded motion. A step change in acceleration (infinite jerk) has a broad spectrum that excites structural modes, including the wrist-tool resonance. Payload mass and inertia lower the first natural frequency:

$$f_n=\frac{1}{2\pi}\sqrt{\frac{k}{m_{eff}}}$$

so heavier tools have modes at lower frequencies that are closer to the bandwidth of typical trajectories, requiring lower jerk to avoid residual vibration.

Additional reasons to limit jerk:

- **Grasp retention:** Inertial force on a gripped part is $F=m_p(a+g)$; a sudden change in $a$ produces a step in inertial load that can shift or drop the part if holding force margin is thin.
- **Liquid handling:** Sloshing in open or partially filled containers is excited by sudden acceleration changes.
- **Gear and coupling life:** Rapid torque reversals increase backlash impact loading and fatigue damage.
- **Tracking error and settling time:** Excessive jerk leads to overshoot, ringing, and longer settling time before a precision operation such as insertion or dispensing.
- **Drive current slew limits:** Motor current cannot change instantaneously; jerk beyond the current-loop bandwidth cannot be followed.

#### Selecting a Jerk Limit from a Resonance

A practical guideline is to keep the trajectory's spectral content well below the first mode. For a jerk-limited S-curve with acceleration ramp time $t_j=a_{max}/j_{max}$, the ramp acts as a low-pass filter with a first spectral null near $f\approx 1/t_j$. To place that null on the resonance $f_n$ (a form of input shaping via ramp-time selection), choose:

$$t_j\approx\frac{1}{f_n}\quad\Rightarrow\quad j_{max}\approx a_{max}\,f_n$$

Longer ramp times suppress the mode more strongly at the cost of longer move duration. [Inference: the exact suppression depends on damping, mode shape, and profile symmetry; validate with measurement.]

**Example:** With $a_{max}=8$ rad/s² and a measured wrist-tool mode at $f_n=6$ Hz, choose $j_{max}\approx8\times6=48$ rad/s³, giving $t_j\approx0.167$ s.

#### Input Shaping

Input shaping convolves the command with a sequence of impulses to cancel residual vibration from a known mode. A two-impulse Zero Vibration (ZV) shaper for a mode at natural frequency $\omega_n$ with damping ratio $\zeta$:

$$K=e^{-\zeta\pi/\sqrt{1-\zeta^2}},\qquad A_1=\frac{1}{1+K},\quad A_2=\frac{K}{1+K},\quad t_1=0,\ t_2=\frac{\pi}{\omega_n\sqrt{1-\zeta^2}}$$

The shaper adds a delay of $t_2$ (half the damped period) to the motion, and is sensitive to error in $\omega_n$. Because tool mass changes $\omega_n$, the shaper should be re-tuned or made robust (for example ZVD or EI shapers) when the payload state changes. [Inference: robustness benefits and delay trade-offs are documented in the vibration-control literature; verify for the specific system.]

```python
import numpy as np

def zv_shaper(f_n_hz, zeta):
    wn = 2 * np.pi * f_n_hz
    wd = wn * np.sqrt(1 - zeta**2)
    K = np.exp(-zeta * np.pi / np.sqrt(1 - zeta**2))
    A = np.array([1.0, K]) / (1.0 + K)
    t = np.array([0.0, np.pi / wd])
    return A, t   # amplitudes and impulse times

def apply_shaper(cmd, dt, A, t):
    """cmd: sampled command array; returns shaped command."""
    out = np.zeros(len(cmd) + int(np.ceil(t[-1] / dt)))
    for Ai, ti in zip(A, t):
        k = int(round(ti / dt))
        out[k:k + len(cmd)] += Ai * cmd
    return out
```

**Output:** A shaped command that is the sum of the original command and a delayed, scaled copy; for a rest-to-rest move the shaped profile reaches the same final value with reduced residual vibration at the design frequency.

### Grasp-Limited Acceleration

The tool itself may impose the tightest limit. For a part of mass $m_p$ held by friction in a gripper with total normal force $F_N$, friction coefficient $\mu$, and $n_c$ contact surfaces (commonly two for a parallel-jaw gripper):

$$n_c\,\mu\,F_N\ \ge\ S\,m_p\,\|\mathbf{a}_{eff}\|,\qquad \mathbf{a}_{eff}=\mathbf{a}_{tool}+\mathbf{g}$$

where $S$ is a safety factor and the effective acceleration includes gravity. The maximum tool acceleration in a given direction is then bounded:

$$a_{tool,max}\le\frac{n_c\,\mu\,F_N}{S\,m_p}-g\quad\text{(worst case, accelerating upward against a vertically held part)}$$

**Example:** Parallel-jaw gripper with $F_N=120$ N per finger, $\mu=0.35$ (rubber on metal, illustrative), $n_c=2$, part $m_p=2.5$ kg, $S=2$:

$$a_{tool,max}\le\frac{2\times0.35\times120}{2\times2.5}-9.81=\frac{84}{5}-9.81=16.8-9.81\approx7.0\ \text{m/s}^2$$

The robot might tolerate far higher accelerations, but the grasp cannot. Form-fit (shaped fingers or pockets) or higher clamping force raises this limit. Vacuum grippers are limited similarly by holding force $F_h=A_c\,\Delta p$ minus leakage effects, and their shear resistance depends on cup type and surface friction, so lateral acceleration limits are typically tighter than vertical. [Inference: friction coefficients and vacuum performance are highly surface- and condition-dependent; measure for the real part.]

For tools carrying liquid or unstable loads, tilt and acceleration limits derive from container geometry and slosh dynamics rather than joint torque.

### Payload-Dependent Scaling in Controllers

Industrial controllers commonly implement one or more of the following mechanisms (names and details vary by vendor and version):

| Mechanism | Description |
| --- | --- |
| Dynamic model-based limiting | The controller computes joint torques from the dynamic model (using the payload data) and reduces acceleration or speed along a path so that predicted torque stays within limits |
| Payload-dependent acceleration percentages | Motion parameters such as acceleration and deceleration ramps are scaled by a factor tied to the defined load |
| Speed reduction near limits | Automatic slowdown when predicted or measured torque, current, or temperature approaches limits |
| Configurable per-axis limits | Programmable maximum velocity, acceleration, and jerk (or ramp time) for each axis |
| Tool-specific motion presets | Separate parameter sets selected at tool change or grip/release events |

These mechanisms only function properly if the load data are correct. Underestimated payload results in overload faults, tracking error, or collision-detection false triggers; overestimated payload results in unnecessary derating and slower cycle times.

**Best practices**

- Define separate load records for each distinct grip state and switch them at the physical grip and release events.
- Apply different motion parameter sets for empty and loaded travel (fast empty return, slower loaded transport).
- Reduce acceleration and jerk selectively on axes where the tool has the highest inertia, typically the wrist axes and axis 1 for long-reach transport.
- Verify limits under worst-case pose (maximum extension, horizontal tool), not only at the taught points.

### Planning with Torque-Aware Constraints

#### Path-Constrained Time-Optimal Parameterization

Given a geometric path $\mathbf{q}(s)$ with $s\in[0,1]$, the joint torques at path parameter $s$ can be written as:

$$\boldsymbol{\tau}=\mathbf{a}(s)\,\ddot{s}+\mathbf{b}(s)\,\dot{s}^2+\mathbf{c}(s)$$

with:

$$\mathbf{a}(s)=\mathbf{M}(\mathbf{q}(s))\mathbf{q}'(s),\quad
\mathbf{b}(s)=\mathbf{M}\mathbf{q}''(s)+\mathbf{C}(\mathbf{q},\mathbf{q}')\mathbf{q}'(s),\quad
\mathbf{c}(s)=\mathbf{G}(\mathbf{q}(s))+\mathbf{F}_f$$

Torque limits $\boldsymbol{\tau}_{min}\le\boldsymbol{\tau}\le\boldsymbol{\tau}_{max}$ then become linear inequalities in $\ddot{s}$ for fixed $(s,\dot{s})$. Time-optimal parameterization (for example via numerical integration in the $(s,\dot{s})$ phase plane or convex reformulations) computes the fastest speed profile along the path subject to these constraints. Because $\mathbf{M}$ and $\mathbf{G}$ include the payload, changing the load data changes the feasible speed profile. Jerk constraints can be added by smoothing or a second optimization stage. [Inference: exact solver formulations vary; several published methods exist and their performance depends on implementation.]

**Example: pseudocode for payload-aware acceleration limit per path point**

```python
import numpy as np

def max_path_accel(s, sdot, a_fn, b_fn, c_fn, tau_min, tau_max):
    """
    For fixed (s, sdot), find [sdd_min, sdd_max] such that
    tau_min <= a*sdd + b*sdot^2 + c <= tau_max holds for all joints.
    a_fn, b_fn, c_fn return vectors (dof,) for path point s.
    """
    a = a_fn(s); b = b_fn(s); c = c_fn(s)
    lo, hi = -np.inf, np.inf
    for j in range(len(a)):
        rhs_lo = tau_min[j] - b[j]*sdot**2 - c[j]
        rhs_hi = tau_max[j] - b[j]*sdot**2 - c[j]
        if a[j] > 1e-9:
            lo = max(lo, rhs_lo / a[j]); hi = min(hi, rhs_hi / a[j])
        elif a[j] < -1e-9:
            lo = max(lo, rhs_hi / a[j]); hi = min(hi, rhs_lo / a[j])
        else:
            if not (rhs_lo <= 0 <= rhs_hi):
                return None          # infeasible at this (s, sdot)
    return (lo, hi) if lo <= hi else None
```

**Output:** the admissible interval of path acceleration $\ddot{s}$ at a given path point and speed. Feeding a different payload into `a_fn`, `b_fn`, `c_fn` (through $\mathbf{M}$ and $\mathbf{G}$) shrinks or expands this interval, which directly changes the speed profile a time-optimal planner would produce.

#### Cartesian Limits

Cartesian speed and acceleration limits at the TCP are commonly imposed in addition to joint limits, especially for process motions (constant weld speed, dispensing rate). They map to joint space through the Jacobian:

$$\dot{\mathbf{x}}=\mathbf{J}\dot{\mathbf{q}},\qquad \ddot{\mathbf{x}}=\mathbf{J}\ddot{\mathbf{q}}+\dot{\mathbf{J}}\dot{\mathbf{q}}$$

Near singularities, a moderate Cartesian speed requires very large joint speed, so joint limits become the binding constraint and the controller reduces TCP speed. Orientation motion is governed by angular velocity limits at the tool, which matter for tools with large offset from the wrist center because tool sweeping speed is $\|\boldsymbol{\omega}\times\mathbf{p}_t\|$.

### Diagrams

**Constraint sources and resulting motion limits**

```mermaid
flowchart TD
    A[Tool and workpiece: m, CoG, inertia, grip type] --> B[Joint inertia and gravity torque]
    A --> C[Grasp retention limit]
    A --> D[First structural mode: f_n]
    B --> E[Acceleration limit per axis]
    D --> F[Jerk limit or input shaper]
    C --> E
    G[Motor and gearbox ratings] --> E
    G --> H[Speed limit]
    I[Safety function and stopping distance] --> H
    E --> J[Trajectory generator: v, a, j bounds]
    F --> J
    H --> J
    J --> K{Thermal RMS and gearbox life OK?}
    K -- No --> L[Reduce limits or change duty cycle]
    K -- Yes --> M[Approved motion parameters]
    L --> J
```

**S-curve profile with limits (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="sans-serif" font-size="12">
<title>S-curve profile with limits (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">S-curve profile with limits (svg_diagram)</text>
<text x="20" y="50">Jerk</text>
<line x1="60" y1="70" x2="620" y2="70" stroke="#999" stroke-dasharray="3,3" />
<polyline points="60,70 100,40 140,40 140,70 140,70 180,70 180,100 220,100 220,70 380,70 380,100 420,100 420,70 460,70 460,40 500,40 500,70 620,70" fill="none" stroke="#c00" stroke-width="2" />
<text x="600" y="35" fill="#c00">±j_max</text>
<text x="20" y="150">Accel</text>
<line x1="60" y1="180" x2="620" y2="180" stroke="#999" stroke-dasharray="3,3" />
<polyline points="60,180 100,140 140,140 180,180 220,220 260,220 300,180 380,180 380,180 420,220 460,220 500,180 540,140 580,140 620,180" fill="none" stroke="#e80" stroke-width="2" />
<text x="600" y="132" fill="#e80">a_max</text>
<text x="20" y="260">Speed</text>
<line x1="60" y1="340" x2="620" y2="340" stroke="#999" stroke-dasharray="3,3" />
<path d="M 60 340 C 140 340 160 270 240 270 L 400 270 C 480 270 500 340 580 340" fill="none" stroke="#2a7" stroke-width="2" />
<text x="420" y="262" fill="#2a7">v_max (cruise)</text>
<text x="320" y="380" text-anchor="middle">Time: jerk ramps, constant-acceleration plateaus, cruise, then mirrored deceleration</text>
</svg>

### Worked Example: Setting Motion Limits for a Loaded Transport Move

**Scenario:** A robot transports a 12 kg part in a vacuum tool (total tool plus part payload $m=15$ kg, CoG at $\ell=0.20$ m from the flange along the tool axis). Requirements: 1.2 m horizontal transfer, minimum cycle time, no part slip, and residual vibration below a level acceptable for placement.

**Step 1: Grasp limit.** Vacuum holding force after a safety factor of 2 provides a lateral acceleration allowance of roughly 4 m/s² for the part on the cup (illustrative; derived from measured shear capacity). This caps TCP acceleration: $a_{grasp}=4$ m/s².

**Step 2: Robot torque limit at worst pose.** Using the dynamic model with the 15 kg load, the joint-torque-limited TCP acceleration along the path is found to be about 7 m/s² at the worst pose (illustrative). This is above the grasp limit, so the grasp binds.

**Step 3: Speed limit.** The safeguarding design assumes a TCP speed of at most 1.5 m/s with stopping distance derived for the 15 kg payload. Set $v_{max}=1.5$ m/s.

**Step 4: Jerk limit from resonance.** A measured wrist-tool mode at $f_n=8$ Hz with 15 kg attached suggests $t_j\approx1/f_n=0.125$ s, so $j_{max}\approx a_{max}\,f_n=4\times8=32$ m/s³.

**Step 5: Compute the profile.** Jerk-phase velocity gain: $a^2/j=16/32=0.5$ m/s. Since $v_{max}=1.5>0.5$ m/s, a constant-acceleration phase exists: $t_c=(1.5-0.5)/4=0.25$ s. Acceleration time: $t_{acc}=2(0.125)+0.25=0.5$ s. Acceleration distance: $d_{acc}=\tfrac12(1.5)(0.5)=0.375$ m. Total for accelerate plus decelerate: 0.75 m, leaving 0.45 m of cruise at 1.5 m/s: $t_{cruise}=0.30$ s.

$$T=2(0.5)+0.30=1.30\ \text{s}$$

**Output:** The move takes about 1.30 s. The binding constraints were the grasp acceleration limit (4 m/s²) and the jerk limit derived from the wrist-tool resonance; the robot's own torque capability was not the limiting factor. Improving the tool (higher holding force, form-fit pads, or a stiffer, lighter structure raising $f_n$) would reduce cycle time more than upgrading robot torque.

**Conclusion of example:** Identify the binding constraint before optimizing. For loaded transport, tool-side limits (grasp retention and structural resonance) often dominate over drive torque limits.

### Common Problems and Diagnostics

| Symptom | Likely cause | Diagnostic and remedy |
| --- | --- | --- |
| Overload or overcurrent alarm during acceleration with a load | Acceleration limit too high for load inertia or gravity torque | Recompute $\alpha_{max}$ with correct payload data; reduce acceleration or add ramp time |
| Part slips or shifts in gripper during moves | Grasp retention limit exceeded | Compute $m_p\|\mathbf{a}+\mathbf{g}\|$ versus holding force; reduce acceleration and jerk; increase clamping or use form-fit |
| Vibration at end of move, long settling | Jerk too high; trajectory energy near first mode | Measure mode frequency (accelerometer or motor current spectrum); increase ramp time or apply input shaping |
| Cycle time longer than expected | Conservative payload data, single symmetric limit, or empty travel using loaded parameters | Use per-state load data; separate empty and loaded motion parameters |
| Controller reduces speed unexpectedly mid-path | Model-based limiting near torque or singularity limits | Inspect predicted torque along path; adjust path or orientation; check payload data |
| Stopping distance longer than safety design assumed | Payload heavier than assumed for stop tests | Repeat stopping measurements with actual payload; update safeguarding distance |
| Motor or drive overtemperature in repetitive cycles | RMS torque above continuous rating | Compute RMS over full cycle; add dwell, reduce acceleration, or reduce payload |
| Tracking error grows with tool change | Load data not switched or wrong | Re-identify payload; verify load switching in program |

### Design Guidance for Tooling

- **Minimize tool mass and inertia.** They reduce both the torque numerator margin and increase the inertia denominator, so acceleration limits improve nonlinearly.
- **Raise tool stiffness and first mode frequency.** Higher $f_n$ permits higher jerk and shorter settling; stiff, light structures (ribbed aluminum, carbon fiber sections) are effective.
- **Size grasp force for the dynamic case,** not the static weight: use $m_p\|\mathbf{a}+\mathbf{g}\|$ with a safety factor, and consider form-fit features.
- **Design for the worst-case pose.** Evaluate limits at maximum extension with the tool horizontal, where gravity and inertia are highest.
- **Provide accurate load data at each state** and a means to identify or verify it.
- **Choose motion parameter sets per state** and per axis rather than a single global setting.
- **Validate stopping performance with the real tool.** Include the tool's mass in measurements used for safety distance calculations.
- **Measure, do not assume.** Use accelerometers on the tool, motor current logging, and repeated trials to confirm limits before production.

### Summary of Key Relationships

| Quantity | Expression | Notes |
| --- | --- | --- |
| Attainable joint acceleration | $\alpha_{max}=\dfrac{\tau_{max}-\tau_g-\tau_f-\tau_{ext}}{I_{total}}$ | Payload reduces numerator and raises denominator |
| Total inertia about axis | $I=I_{arm}+I_{c}+m\,d^2$ | Parallel-axis term dominates for long tools |
| Quintic rest-to-rest peaks | $v_{pk}=\tfrac{15}{8}\tfrac{D}{T},\ a_{pk}\approx5.77\tfrac{D}{T^2},\ j_{pk}=60\tfrac{D}{T^3}$ | Solve for $T_{min}$ |
| S-curve jerk-phase time | $t_j=a_{max}/j_{max}$ | Sets ramp shape |
| Stopping distance | $d_{stop}=\dfrac{v^2}{2a_{stop}}$ | $a_{stop}$ falls with payload |
| Grasp-limited acceleration | $a\le\dfrac{n_c\mu F_N}{S\,m_p}-g$ (vertical worst case) | Tool-side limit |
| Jerk from resonance | $j_{max}\approx a_{max}f_n$ | Ramp time near $1/f_n$ |
| ZV shaper delay | $t_2=\dfrac{\pi}{\omega_n\sqrt{1-\zeta^2}}$ | Retune if payload changes |
| Thermal (RMS) limit | $\tau_{rms}\le\tau_{cont}$ | Duty-cycle dependent |
| Torque along a path | $\boldsymbol{\tau}=\mathbf{a}(s)\ddot{s}+\mathbf{b}(s)\dot{s}^2+\mathbf{c}(s)$ | Basis for time-optimal parameterization |

**Conclusion**

Speed, acceleration, and jerk limits are jointly determined by the robot's drive capability, the tool and workpiece mass properties, the structural dynamics of the wrist-tool assembly, the safety requirements for stopping and contact, and the tool's own retention capability. Payload mass and inertia reduce attainable acceleration nonlinearly, extend stopping distances, and lower resonance frequencies that in turn force lower jerk. Effective practice is to identify the binding constraint for each move type (torque, thermal, grasp, resonance, or safety), enter correct load data for every grip state, use jerk-limited or shaped trajectories tuned to the loaded resonance, and confirm the results by measurement. All numerical values, standard requirements, and controller behaviors vary by robot model, controller version, and application, and must be verified against manufacturer documentation and applicable safety standards.

**Related Topics**

- Time-optimal trajectory planning with torque, thermal, and jerk constraints
- Input shaping, notch filtering, and active vibration suppression for tool-mounted payloads
- Dynamic payload identification and model-based feedforward
- Gripper holding-force calculation, friction coefficients, and vacuum cup shear capacity
- Stopping distance measurement, safety-rated speed monitoring, and separation distance calculation
- Power and force limiting for collaborative applications and tool geometry restrictions
- Motor and gearbox duty-cycle sizing with RMS and equivalent-torque methods
- Slosh dynamics and acceleration limits for liquid handling end-effectors
- Cartesian versus joint-space motion limits near singularities
- Structural modal testing of tool assemblies and resonance-based limit selection