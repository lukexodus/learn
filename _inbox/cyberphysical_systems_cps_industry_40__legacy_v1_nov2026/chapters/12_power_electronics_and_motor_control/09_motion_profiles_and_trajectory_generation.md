## Motion Profiles and Trajectory Generation


### Role in Cyber-Physical Systems and Industry 4.0

A **motion profile** describes how one axis moves from its current state to a target: its position, velocity, acceleration, and often jerk as functions of time. **Trajectory generation** is the computation that produces those functions, for one axis or many coordinated axes, within physical limits. Its output is a stream of setpoints delivered at a fixed update period to the servo loops of a drive.

A servo drive typically nests a **current (torque) loop** inside a **velocity loop** inside a **position loop**. For permanent-magnet synchronous motors, the innermost loop usually implements field-oriented control, which regulates torque-producing current. The trajectory generator sits upstream of the outermost loop, and everything downstream can only track what it is given.

Typical CPS and Industry 4.0 uses:

- **Pick-and-place gantries and delta robots**, where move time sets throughput and residual vibration sets placement accuracy.
- **CNC machining and additive manufacturing**, where the profile must follow a geometric path at a controlled feed rate.
- **AGVs and AMRs**, where velocity ramps limit wheel slip, payload shift, and passenger or operator discomfort.
- **Collaborative robots**, where smooth, predictable motion reduces contact forces and builds operator trust.
- **Packaging, printing, and converting lines**, where electronic gearing and electronic cams synchronize slave axes to a moving master (flying shears, rotary knives, labelers).
- **Wafer and substrate handling**, where zero residual vibration is mandatory.
- **Digital twins and virtual commissioning**, where the same profile parameters are simulated offline before touching hardware.
- **Condition monitoring**, where a repeatable trajectory gives a repeatable torque and following-error signature, so drift in that signature can indicate friction growth, belt slackening, or bearing wear.

**Key Points**

- The trajectory generator converts a *what* (target position) into a *how* (time-parameterized setpoints) that the actuator and mechanics can physically follow.
- Limits on velocity, acceleration, and jerk come from motor torque, drive current, bus voltage, mechanical resonance, payload, and safety.
- The profile shape trades move time against vibration, thermal load, and mechanical wear.
- Position, velocity, and acceleration setpoints should be passed together so the servo loops can use feedforward.

### Terminology and Problem Statement

| Term | Meaning |
| --- | --- |
| Path | Geometric curve in joint or Cartesian space, independent of time |
| Timing law | Scalar function $s(t)$ giving progress along the path |
| Trajectory | A path combined with a timing law |
| Profile | The time functions of a single axis (position, velocity, acceleration, jerk) |
| Point-to-point (PTP) | Only endpoints matter; the route between them is unconstrained or a straight line in joint space |
| Continuous path (CP) | Geometry is constrained throughout (line, arc, spline) |
| Interpolation cycle | Fixed period $T_s$ at which new setpoints are produced |
| Feedforward | Velocity and acceleration setpoints sent alongside position to reduce tracking error |

The kinematic quantities form a derivative chain: position $q$, velocity $\dot q$, acceleration $\ddot q$, and jerk $\dddot q$. Typical constraints are:

$$\lvert\dot q\rvert\le v_{max},\qquad \lvert\ddot q\rvert\le a_{max},\qquad \lvert\dddot q\rvert\le j_{max}$$

with boundary conditions on position, velocity, and sometimes acceleration at both ends of the move.

**Smoothness classes** describe how many derivatives of the profile are continuous:

| Class | Continuous quantity | Physical consequence |
| --- | --- | --- |
| $C^0$ | Position | Required for any physical motion |
| $C^1$ | Velocity | Avoids infinite acceleration and torque spikes |
| $C^2$ | Acceleration | Avoids torque steps that excite mechanical resonances |
| $C^3$ | Jerk | Further reduces excitation in high-speed or high-precision systems |

A step in acceleration is a step in the torque needed to produce it (for an inertial load, $T = J\ddot q$). Steps contain energy at all frequencies, including the structure's resonances. That is the physical reason jerk limiting and smooth profiles exist.

### Where the Trajectory Generator Sits

```mermaid
flowchart LR
    APP["Application: PLC program, G-code, robot program"] --> PLAN["Path planner: waypoints, geometry, blending"]
    PLAN --> TG["Trajectory generator: position, velocity, acceleration, jerk setpoints"]
    TG --> PLOOP["Position loop: proportional control"]
    PLOOP --> VLOOP["Velocity loop: PI control"]
    VLOOP --> ILOOP["Current loop: field-oriented control"]
    ILOOP --> INV["Inverter and motor"]
    INV --> MECH["Mechanics: gearbox, load, compliance"]
    MECH --> ENC["Encoder or resolver"]
    ENC --> PLOOP
    ENC --> VLOOP
    INV --> CUR["Phase current sensing"]
    CUR --> ILOOP
    TG -->|"velocity feedforward"| VLOOP
    TG -->|"acceleration feedforward as torque"| ILOOP
```

The generator can live in different places depending on the architecture:

- **In the drive**: the controller sends a target and the drive computes the profile (for example, a profile-position mode).
- **In the motion controller or PLC runtime**: the controller computes setpoints every cycle and sends them over a real-time fieldbus; the drive only closes loops.
- **In a CNC or robot controller**: path planning, look-ahead, and kinematics run in the controller, and joint setpoints are streamed to drives.

### Dynamic Constraints from the Motor and Load

For a rotary axis driven through a gearbox of ratio $N$ (motor turns per load turn), the motor shaft speed is $\omega_m = N\omega_L$. The total inertia reflected to the motor shaft and the motor torque needed are:

$$J_{ref} = J_m + \frac{J_L}{N^2},\qquad T_m = J_{ref}\,\dot\omega_m + T_{f,m}$$

Here $T_{f,m}$ is friction and external load torque referred to the motor shaft. This neglects gearbox efficiency, backlash, and compliance, which matter in real designs.

Acceleration limits follow from the torque and current budget. With torque constant $K_t$ and peak drive current $I_{peak}$:

$$a_{max,motor}\le\frac{K_t I_{peak}-T_{f,m}}{J_{ref}}$$

Velocity limits follow from the back-EMF and bus voltage. A first approximation for the no-load speed limit is $\omega_{max}\approx V_{avail}/K_e$, where $K_e$ is the back-EMF constant. Resistive and inductive drops lower the speed available under load, so use the motor's torque-speed curve rather than this estimate for sizing.

**Inertia matching.** For a desired load acceleration $\alpha_L$, the motor torque is $T_m = (J_m N + J_L/N)\alpha_L$. This is minimized at:

$$N_{opt}=\sqrt{\frac{J_L}{J_m}}$$

**Thermal sizing** uses the root-mean-square torque over the full duty cycle, including dwell time:

$$T_{rms}=\sqrt{\frac{1}{t_{cycle}}\int_0^{t_{cycle}}T_m^2(t)\,dt}$$

**Example**

A rotary indexing table moves 90° ($h=\pi/2=1.5708$ rad of load rotation) once per second. Parameters: $N=10$, $J_m=1.0\times10^{-4}$ kg·m², $J_L=1.0\times10^{-2}$ kg·m², friction referred to the motor $T_{f,m}=0.02$ N·m, and load limits $v_{max}=6$ rad/s and $a_{max}=40$ rad/s² with a trapezoidal velocity profile.

1. Reflected load inertia is $J_L/N^2=1.0\times10^{-4}$ kg·m², so $J_{ref}=2.0\times10^{-4}$ kg·m² (this is the matched condition, since $N_{opt}=\sqrt{0.01/10^{-4}}=10$).
2. The critical distance is $v_{max}^2/a_{max}=0.9$ rad, and $h\ge0.9$ rad, so a cruise phase exists.
3. $T_a=v_{max}/a_{max}=0.15$ s and move time is $T=h/v_{max}+v_{max}/a_{max}=0.2618+0.15=0.4118$ s, so cruise lasts $0.1118$ s.
4. Motor-side values are $\omega_{m,max}=60$ rad/s (about 573 rpm) and $\dot\omega_m=400$ rad/s², so $J_{ref}\dot\omega_m=0.08$ N·m.

| Phase | Duration (s) | Motor torque (N·m) |
| --- | --- | --- |
| Accelerate | 0.150 | 0.100 |
| Cruise | 0.112 | 0.020 |
| Decelerate | 0.150 | −0.060 |
| Dwell | 0.588 | approximately 0 (holding torque neglected) |

$$T_{rms}=\sqrt{\frac{0.10^2(0.15)+0.02^2(0.1118)+0.06^2(0.15)}{1.0}}\approx0.0457\ \text{N·m}$$

Peak torque is $0.10$ N·m and peak mechanical power (end of acceleration) is $0.10\times60=6$ W. The selected motor needs a continuous-torque rating above $0.0457$ N·m and a peak-torque rating above $0.10$ N·m, each with margin. Verify both against the thermal and speed-torque data of the actual motor.

### Trapezoidal Velocity Profile

The trapezoidal profile accelerates at constant $a_{max}$, cruises at $v_{max}$, and decelerates at constant $a_{max}$. For a rest-to-rest move of distance $h>0$:

- The distance consumed by accelerating to $v_{max}$ and decelerating back is $v_{max}^2/a_{max}$.
- If $h\ge v_{max}^2/a_{max}$, the profile is **trapezoidal**:

$$T_a=\frac{v_{max}}{a_{max}},\qquad T_c=\frac{h}{v_{max}}-T_a,\qquad T=\frac{h}{v_{max}}+\frac{v_{max}}{a_{max}}$$

- Otherwise the profile is **triangular**, never reaching $v_{max}$:

$$v_{peak}=\sqrt{h\,a_{max}},\qquad T=2\sqrt{\frac{h}{a_{max}}}$$

Position during each phase (trapezoidal case):

$$q(t)=\begin{cases}\tfrac12a_{max}t^2 & 0\le t<T_a\\[2pt] \tfrac12a_{max}T_a^2+v_{max}(t-T_a) & T_a\le t<T_a+T_c\\[2pt] h-\tfrac12a_{max}(T-t)^2 & T_a+T_c\le t\le T\end{cases}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 350" width="640" height="350" font-family="sans-serif" font-size="12">
<text x="320" y="20" text-anchor="middle" font-weight="bold" fill="currentColor">Trapezoidal Velocity Profile and Its Acceleration (svg_diagram)</text>
<line x1="80" y1="40" x2="80" y2="155" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="150" x2="580" y2="150" stroke="currentColor" stroke-width="1.5" />
<text x="40" y="100" text-anchor="middle" fill="currentColor">v(t)</text>
<text x="72" y="64" text-anchor="end" fill="currentColor">vmax</text>
<text x="72" y="154" text-anchor="end" fill="currentColor">0</text>
<text x="586" y="154" fill="currentColor">t</text>
<line x1="80" y1="60" x2="560" y2="60" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<polyline points="80,150 180,60 460,60 560,150" fill="none" stroke="currentColor" stroke-width="3" />
<text x="130" y="172" text-anchor="middle" fill="currentColor">accelerate (Ta)</text>
<text x="320" y="172" text-anchor="middle" fill="currentColor">cruise (Tc)</text>
<text x="510" y="172" text-anchor="middle" fill="currentColor">decelerate (Td)</text>
<line x1="180" y1="60" x2="180" y2="300" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<line x1="460" y1="60" x2="460" y2="300" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<line x1="560" y1="150" x2="560" y2="300" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<line x1="80" y1="190" x2="80" y2="305" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="250" x2="580" y2="250" stroke="currentColor" stroke-width="1.5" />
<text x="40" y="250" text-anchor="middle" fill="currentColor">a(t)</text>
<text x="72" y="209" text-anchor="end" fill="currentColor">+amax</text>
<text x="72" y="254" text-anchor="end" fill="currentColor">0</text>
<text x="72" y="299" text-anchor="end" fill="currentColor">-amax</text>
<text x="586" y="254" fill="currentColor">t</text>
<polyline points="80,250 80,205 180,205 180,250 460,250 460,295 560,295 560,250" fill="none" stroke="currentColor" stroke-width="3" />
<text x="320" y="335" text-anchor="middle" fill="currentColor">Acceleration steps between 0 and ±amax, so jerk is theoretically infinite at the four corners</text>
</svg>

```python
from math import sqrt

def trapezoid_plan(h, vmax, amax):
    """Rest-to-rest move of distance h > 0 (plan |h| and negate for negative moves).
    Returns (v_peak, Ta, Tc, T)."""
    if h >= vmax**2 / amax:            # cruise phase exists
        v_peak = vmax
        Ta = vmax / amax
        Tc = h / vmax - Ta
    else:                              # triangular profile
        v_peak = sqrt(h * amax)
        Ta = v_peak / amax
        Tc = 0.0
    return v_peak, Ta, Tc, 2 * Ta + Tc

def trapezoid_eval(h, vmax, amax, t):
    v_peak, Ta, Tc, T = trapezoid_plan(h, vmax, amax)
    t = min(max(t, 0.0), T)
    if t < Ta:                         # acceleration
        return 0.5 * amax * t**2, amax * t, amax
    if t < Ta + Tc:                    # cruise
        return 0.5 * v_peak * Ta + v_peak * (t - Ta), v_peak, 0.0
    s = T - t                          # deceleration (mirror of acceleration)
    return h - 0.5 * amax * s**2, amax * s, -amax

if __name__ == "__main__":
    h, vmax, amax = 0.5, 1.0, 4.0
    v_peak, Ta, Tc, T = trapezoid_plan(h, vmax, amax)
    print(f"v_peak = {v_peak:.3f} m/s, Ta = {Ta:.3f} s, Tc = {Tc:.3f} s, T = {T:.3f} s")
    p, v, a = trapezoid_eval(h, vmax, amax, T / 2)
    print(f"midpoint: p = {p:.3f} m, v = {v:.3f} m/s, a = {a:.1f} m/s^2")
```

**Output**

```text
v_peak = 1.000 m/s, Ta = 0.250 s, Tc = 0.250 s, T = 0.750 s
midpoint: p = 0.250 m, v = 1.000 m/s, a = 0.0 m/s^2
```

**Strengths and limits.** The trapezoidal profile is the time-optimal rest-to-rest profile for a velocity and acceleration constraint, and it is simple to compute and verify. Its acceleration is discontinuous, so it excites flexible modes and produces torque steps. This is acceptable for stiff, light, well-damped mechanics and problematic for compliant belts, long arms, or precision positioning.

### Jerk-Limited S-Curve Profile

The S-curve (seven-segment) profile limits jerk to $j_{max}$, making acceleration a continuous, trapezoid-shaped function of time. The seven segments are:

1. Jerk $+j_{max}$ (acceleration ramps up)
2. Jerk $0$ (constant acceleration)
3. Jerk $-j_{max}$ (acceleration ramps down to zero, velocity reaches $v_{max}$)
4. Cruise at constant velocity
5. Jerk $-j_{max}$ (deceleration ramps up)
6. Constant deceleration
7. Jerk $+j_{max}$ (deceleration ramps down to zero)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 392" width="640" height="392" font-family="sans-serif" font-size="12">
<text x="320" y="20" text-anchor="middle" font-weight="bold" fill="currentColor">Seven-Segment S-Curve Profile: Jerk, Acceleration, Velocity (svg_diagram)</text>
<text x="130" y="42" text-anchor="middle" fill="currentColor">1</text>
<text x="182" y="42" text-anchor="middle" fill="currentColor">2</text>
<text x="235" y="42" text-anchor="middle" fill="currentColor">3</text>
<text x="340" y="42" text-anchor="middle" fill="currentColor">4</text>
<text x="445" y="42" text-anchor="middle" fill="currentColor">5</text>
<text x="497" y="42" text-anchor="middle" fill="currentColor">6</text>
<text x="550" y="42" text-anchor="middle" fill="currentColor">7</text>
<line x1="100" y1="48" x2="100" y2="345" stroke="currentColor" stroke-width="1.5" />
<line x1="160" y1="48" x2="160" y2="345" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<line x1="205" y1="48" x2="205" y2="345" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<line x1="265" y1="48" x2="265" y2="345" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<line x1="415" y1="48" x2="415" y2="345" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<line x1="475" y1="48" x2="475" y2="345" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<line x1="520" y1="48" x2="520" y2="345" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<line x1="580" y1="48" x2="580" y2="345" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<line x1="100" y1="90" x2="590" y2="90" stroke="currentColor" stroke-width="1.5" />
<text x="55" y="94" text-anchor="middle" fill="currentColor">j(t)</text>
<text x="94" y="59" text-anchor="end" fill="currentColor">+jmax</text>
<text x="94" y="129" text-anchor="end" fill="currentColor">-jmax</text>
<polyline points="100,90 100,55 160,55 160,90 205,90 205,125 265,125 265,90 415,90 415,125 475,125 475,90 520,90 520,55 580,55 580,90" fill="none" stroke="currentColor" stroke-width="3" />
<line x1="100" y1="210" x2="590" y2="210" stroke="currentColor" stroke-width="1.5" />
<text x="55" y="214" text-anchor="middle" fill="currentColor">a(t)</text>
<text x="94" y="179" text-anchor="end" fill="currentColor">+amax</text>
<text x="94" y="249" text-anchor="end" fill="currentColor">-amax</text>
<polyline points="100,210 160,175 205,175 265,210 415,210 475,245 520,245 580,210" fill="none" stroke="currentColor" stroke-width="3" />
<line x1="100" y1="340" x2="590" y2="340" stroke="currentColor" stroke-width="1.5" />
<text x="55" y="320" text-anchor="middle" fill="currentColor">v(t)</text>
<text x="94" y="279" text-anchor="end" fill="currentColor">vmax</text>
<text x="94" y="344" text-anchor="end" fill="currentColor">0</text>
<path d="M100,340 Q130,340 160,321.4 L205,293.6 Q235,275 265,275 L415,275 Q445,275 475,293.6 L520,321.4 Q550,340 580,340" fill="none" stroke="currentColor" stroke-width="3" />
<text x="320" y="372" text-anchor="middle" fill="currentColor">1 jerk up, 2 constant acceleration, 3 jerk down, 4 cruise, 5 jerk down, 6 constant deceleration, 7 jerk up</text>
</svg>

#### Timing Equations (Symmetric, Rest-to-Rest)

Let $T_j$ be the duration of each jerk segment and $T_a$ the total duration of the acceleration phase (segments 1 to 3). The velocity gained in that phase is $v_{peak}=a_{pk}(T_a-T_j)$, where $a_{pk}$ is the peak acceleration actually reached. By symmetry, the distance covered while accelerating is $v_{peak}T_a/2$.

**Case 1: $v_{max}$ is reached.** If $v_{max}j_{max}\ge a_{max}^2$, then $a_{max}$ is reached:

$$T_j=\frac{a_{max}}{j_{max}},\qquad T_a=\frac{v_{max}}{a_{max}}+\frac{a_{max}}{j_{max}}$$

Otherwise $a_{max}$ is not reached:

$$T_j=\sqrt{\frac{v_{max}}{j_{max}}},\qquad T_a=2T_j$$

If $h\ge v_{max}T_a$, a cruise phase exists:

$$T_c=\frac{h}{v_{max}}-T_a,\qquad T=\frac{h}{v_{max}}+T_a$$

**Case 2: $v_{max}$ is not reached, but $a_{max}$ is.** This occurs when $h<v_{max}T_a$ and $h\ge 2a_{max}^3/j_{max}^2$. With $T_j=a_{max}/j_{max}$, solving $h=a_{max}(T_a-T_j)T_a$ gives:

$$T_a=\frac{T_j}{2}+\sqrt{\frac{T_j^2}{4}+\frac{h}{a_{max}}},\qquad T_c=0$$

**Case 3: neither limit is reached.** When $h<2a_{max}^3/j_{max}^2$:

$$T_j=\left(\frac{h}{2j_{max}}\right)^{1/3},\qquad T_a=2T_j,\qquad T_c=0$$

Compared with the trapezoidal profile of the same $v_{max}$ and $a_{max}$, the S-curve move time is longer by exactly $a_{max}/j_{max}$ when $a_{max}$ is reached and a cruise phase exists. That is the cost of smoothness.

```python
from math import sqrt

def scurve_plan(h, vmax, amax, jmax):
    """Symmetric rest-to-rest S-curve, h > 0. Returns (Tj, Ta, Tv).
    Segment durations: [Tj, Ta-2Tj, Tj, Tv, Tj, Ta-2Tj, Tj]."""
    if vmax * jmax >= amax**2:                 # amax reachable while accelerating to vmax
        Tj = amax / jmax
        Ta = Tj + vmax / amax
    else:                                      # amax never reached
        Tj = sqrt(vmax / jmax)
        Ta = 2 * Tj
    if h >= vmax * Ta:                         # vmax reached: cruise phase exists
        return Tj, Ta, h / vmax - Ta
    if h >= 2 * amax**3 / jmax**2:             # amax reached, vmax not
        Tj = amax / jmax
        Ta = Tj / 2 + sqrt(Tj**2 / 4 + h / amax)
    else:                                      # neither limit reached
        Tj = (h / (2 * jmax)) ** (1 / 3)
        Ta = 2 * Tj
    return Tj, Ta, 0.0

def scurve_segments(h, vmax, amax, jmax):
    Tj, Ta, Tv = scurve_plan(h, vmax, amax, jmax)
    Tc = max(0.0, Ta - 2 * Tj)                 # constant-acceleration duration
    durs  = [Tj, Tc, Tj, Tv, Tj, Tc, Tj]
    jerks = [jmax, 0.0, -jmax, 0.0, -jmax, 0.0, jmax]
    segs, t0, p, v, a = [], 0.0, 0.0, 0.0, 0.0
    for d, j in zip(durs, jerks):              # integrate exactly, segment by segment
        segs.append((t0, d, j, p, v, a))
        p += v * d + a * d**2 / 2 + j * d**3 / 6
        v += a * d + j * d**2 / 2
        a += j * d
        t0 += d
    return segs, t0, (Tj, Ta, Tv)

def scurve_eval(segs, t):
    T = segs[-1][0] + segs[-1][1]
    t = min(max(t, 0.0), T)
    for t0, d, j, p0, v0, a0 in segs:
        if t <= t0 + d:
            s = t - t0
            break
    else:
        t0, d, j, p0, v0, a0 = segs[-1]
        s = d
    return (p0 + v0 * s + a0 * s**2 / 2 + j * s**3 / 6,
            v0 + a0 * s + j * s**2 / 2,
            a0 + j * s)

if __name__ == "__main__":
    h, vmax, amax, jmax = 0.5, 1.0, 4.0, 50.0
    segs, T, (Tj, Ta, Tv) = scurve_segments(h, vmax, amax, jmax)
    print(f"Tj = {Tj:.4f} s, Ta = {Ta:.4f} s, Tv = {Tv:.4f} s")
    print(f"T = {T:.4f} s")
    print(f"final position = {scurve_eval(segs, T)[0]:.4f} m")
    samples = [scurve_eval(segs, k * 1e-3) for k in range(int(T / 1e-3) + 1)]
    print(f"peak v = {max(s[1] for s in samples):.4f} m/s")
    print(f"peak a = {max(s[2] for s in samples):.4f} m/s^2")
```

**Output**

```text
Tj = 0.0800 s, Ta = 0.3300 s, Tv = 0.1700 s
T = 0.8300 s
final position = 0.5000 m
peak v = 1.0000 m/s
peak a = 4.0000 m/s^2
```

**Example**

For $h=0.5$ m, $v_{max}=1$ m/s, $a_{max}=4$ m/s², and $j_{max}=50$ m/s³:

1. $v_{max}j_{max}=50\ge a_{max}^2=16$, so $a_{max}$ is reached: $T_j=0.08$ s and $T_a=0.08+0.25=0.33$ s.
2. $v_{max}T_a=0.33\text{ m}\le h$, so a cruise phase exists: $T_c=0.5/1-0.33=0.17$ s.
3. $T=0.5+0.33=0.83$ s, which is $0.08$ s longer than the trapezoidal result of $0.75$ s for the same $v_{max}$ and $a_{max}$.
4. Velocity check: jerk segments contribute $2\times\tfrac12(50)(0.08)^2=0.32$ m/s and the constant-acceleration segment contributes $4\times0.17=0.68$ m/s, totaling $1.00$ m/s.

#### Equivalent Implementation by Smoothing

Convolving a trapezoidal velocity command with a moving average (boxcar) of width $T_f$ turns each acceleration step into a linear ramp of duration $T_f$. This is an S-curve with $T_j=T_f$ and $j=a_{max}/T_f$, valid when $T_f\le T_a$ and the move is long enough. The move time grows by $T_f$. In the example, smoothing the $0.75$ s trapezoid with $T_f=0.08$ s reproduces the $0.83$ s S-curve exactly. A boxcar filter is inexpensive to run in a fixed-cycle controller as a FIR filter with $N=T_f/T_s$ taps, and it has spectral zeros at integer multiples of $1/T_f$ (relevant to vibration suppression below).

### Polynomial Profiles

Polynomial profiles are the standard way to meet boundary conditions on position, velocity, and acceleration exactly. With normalized time $\tau=t/T$, a rest-to-rest move of distance $h$ over duration $T$ is $q(t)=q_0+h\,s(\tau)$.

| Order | $s(\tau)$ | Boundary conditions satisfied |
| --- | --- | --- |
| Cubic | $3\tau^2-2\tau^3$ | Position and velocity at both ends |
| Quintic | $10\tau^3-15\tau^4+6\tau^5$ | Position, velocity, acceleration at both ends |
| Septic | $35\tau^4-84\tau^5+70\tau^6-20\tau^7$ | Position, velocity, acceleration, jerk at both ends |

Derivatives scale with the move parameters as $\dot q=\frac{h}{T}s'$, $\ddot q=\frac{h}{T^2}s''$, and $\dddot q=\frac{h}{T^3}s'''$.

**Cubic with arbitrary end velocities.** For boundary values $q_0,v_0$ at $t=0$ and $q_1,v_1$ at $t=T$, $q(t)=a_0+a_1t+a_2t^2+a_3t^3$ with:

$$a_0=q_0,\quad a_1=v_0,\quad a_2=\frac{3(q_1-q_0)-(2v_0+v_1)T}{T^2},\quad a_3=\frac{-2(q_1-q_0)+(v_0+v_1)T}{T^3}$$

**General quintic.** Given $q,\dot q,\ddot q$ at both ends, solve a $6\times6$ linear system for the coefficients:

```python
import numpy as np

def quintic_coeffs(q0, v0, a0, q1, v1, a1, T):
    """Return c0..c5 such that q(t) = sum(c_k * t**k), 0 <= t <= T."""
    A = np.array([
        [1, 0,   0,    0,       0,        0],
        [0, 1,   0,    0,       0,        0],
        [0, 0,   2,    0,       0,        0],
        [1, T, T**2, T**3,    T**4,     T**5],
        [0, 1, 2*T, 3*T**2, 4*T**3,  5*T**4],
        [0, 0,   2,  6*T,  12*T**2, 20*T**3],
    ], dtype=float)
    b = np.array([q0, v0, a0, q1, v1, a1], dtype=float)
    return np.linalg.solve(A, b)

c = quintic_coeffs(0.0, 0.0, 0.0, 0.5, 0.0, 0.0, 0.75)
print(np.polynomial.polynomial.polyval(0.375, c))   # midpoint position
```

Midpoint output is $0.25$ m, as expected from symmetry.

**Example**

A quintic rest-to-rest move of $h=0.5$ m in $T=0.75$ s has:

- Peak velocity $1.875\,h/T=1.25$ m/s (at mid-move).
- Peak acceleration $\frac{10}{\sqrt3}\,h/T^2\approx5.77\times0.5/0.5625=5.13$ m/s² (at $\tau=(3\mp\sqrt3)/6$).
- Peak jerk $60\,h/T^3=71.1$ m/s³ (at the endpoints).

Polynomials do not take velocity, acceleration, or jerk limits as inputs. The designer selects $T$ so the resulting peaks respect the limits (see the multi-axis section for the formula).

### Trigonometric and Cam Profiles

The **cycloidal** profile is a common choice for electronic cams and for rest-to-rest moves where acceleration must be zero at both ends:

$$s(\tau)=\tau-\frac{\sin(2\pi\tau)}{2\pi},\qquad s'=1-\cos(2\pi\tau),\qquad s''=2\pi\sin(2\pi\tau),\qquad s'''=4\pi^2\cos(2\pi\tau)$$

Jerk is finite but jumps at the ends. Other cam laws (modified sine, modified trapezoid, and polynomial 3-4-5 type laws) trade peak velocity, acceleration, and jerk differently; verify their coefficients against a cam-design reference.

**Electronic cam.** A cam relates a slave position to a master angle $\theta$. For a rise of height $h$ over a master angle span $\beta$, the slave position is $y=h\,s(\theta/\beta)$. For a constant master speed $\omega$:

$$\dot y=\frac{h}{\beta}s'(\tau)\,\omega,\qquad \ddot y=\frac{h}{\beta^2}s''(\tau)\,\omega^2$$

A faster master therefore raises slave acceleration with the *square* of speed, so cam limits must be checked at the maximum production speed. A rise-dwell-return-dwell cam concatenates segments with matching boundary conditions. Controllers typically store the cam as a table with interpolation between points.

### Comparing Profiles

All values below are for symmetric, rest-to-rest moves with distance $h$ and duration $T$, derived from the normalized forms above. The last column is $\int_0^T\ddot q^2\,dt$ in units of $h^2/T^3$. For an inertial load with torque proportional to current, it is proportional to the thermal (copper-loss) load at fixed $h$ and $T$.

| Profile | Continuity | Peak $\dot q$ ($h/T$) | Peak $\ddot q$ ($h/T^2$) | Peak $\dddot q$ ($h/T^3$) | $\int\ddot q^2dt$ ($h^2/T^3$) |
| --- | --- | --- | --- | --- | --- |
| Trapezoid (accel time $T/3$) | $C^1$ | 1.5 | 4.5 | impulses | 13.5 |
| Triangular | $C^1$ | 2.0 | 4.0 | impulses | 16.0 |
| Cubic | $C^1$ | 1.5 | 6.0 | 12 | 12.0 |
| Quintic | $C^2$ | 1.875 | 5.77 | 60 | 17.1 |
| Cycloidal | $C^2$ | 2.0 | 6.28 | 39.5 | 19.7 |
| Septic | $C^3$ | 2.19 | 7.51 | 52.5 | 25.5 |

Observations:

- Among profiles with fixed $h$ and $T$, the **cubic** minimizes $\int\ddot q^2dt$ (value $12$), but it leaves nonzero acceleration at the endpoints.
- Smoother endpoints cost peak acceleration and heating at the same move time. Smoothness is bought with either longer moves or higher peak torque.
- The table is a reference for choosing a shape; the S-curve in the earlier section is the practical limit-driven approach, since it accepts $v_{max}$, $a_{max}$, and $j_{max}$ directly.

```mermaid
flowchart TD
    A["Start: move requirements"] --> B{"Is residual vibration or mechanical wear a concern?"}
    B -->|"No, stiff and light load"| C["Trapezoidal profile: shortest time, simple"]
    B -->|"Yes"| D{"Is the load resonance known?"}
    D -->|"Yes"| E["Jerk-limited S-curve plus input shaper or notch filter"]
    D -->|"No"| F["Jerk-limited S-curve, tune jerk empirically"]
    C --> G{"Does the target or start state change in real time?"}
    E --> G
    F --> G
    G -->|"Yes"| H["Online trajectory generation, recomputed each cycle"]
    G -->|"No"| I["Plan once at move start"]
    H --> J["Check limits: velocity, torque, thermal RMS, following error"]
    I --> J
```

### Via-Point Trajectories and Blending

Many tasks pass through intermediate points without stopping.

- **Linear segments with parabolic blends (LSPB)** connect via points with constant-velocity segments and constant-acceleration blends at the corners. This generalizes the trapezoidal profile and keeps velocity continuous.
- **Cubic splines** through via points give $C^2$ continuity: continuous position, velocity, and acceleration. Their coefficients come from a tridiagonal linear system. Library routines (for example SciPy's `CubicSpline`, which supports clamped end conditions) solve it. Splines can overshoot between waypoints, and time allocation per segment strongly affects the result, so check velocity and acceleration limits after fitting.
- **Corner blending (zones)** lets a controller start the next move before the previous one finishes, rounding the corner within a blend radius or zone. This removes a stop at every waypoint at the cost of cutting the corner. PLC motion libraries expose this through buffer modes (see the interface section).
- **Look-ahead** in CNC and 3D-printing controllers scans many upcoming segments and plans velocity at each junction so that every segment can be traversed within acceleration limits and the machine can still stop before the buffer ends.

A widely used junction-speed heuristic in open-source CNC and 3D-printer firmware limits speed at a corner of interior angle $\theta$ using a junction deviation parameter $\delta$:

$$v_{junction}\approx\sqrt{\frac{a\,\delta\,\sin(\theta/2)}{1-\sin(\theta/2)}}$$

[Inference: this is a heuristic rather than a standardized method; commercial controllers use their own look-ahead and corner-smoothing algorithms.]

### Multi-Axis Coordination and Cartesian Paths

#### Synchronized Point-to-Point Motion

To make all axes start and finish together (a straight line in joint space), compute the duration each axis needs and use the **longest** for all of them. Every axis then scales the same normalized profile:

$$q_i(t)=q_{i,0}+h_i\,s(t/T),\qquad T=\max_i\max\left(\frac{\lvert h_i\rvert k_v}{v_{i,max}},\ \sqrt{\frac{\lvert h_i\rvert k_a}{a_{i,max}}},\ \sqrt[3]{\frac{\lvert h_i\rvert k_j}{j_{i,max}}}\right)$$

where $k_v,k_a,k_j$ are the normalized peak velocity, acceleration, and jerk of the chosen shape from the comparison table (for the quintic: $1.875$, $5.77$, $60$). Slowing the other axes keeps them within limits automatically.

```python
from math import sqrt

def sync_duration(moves, limits, kv=1.875, ka=5.7735, kj=60.0):
    """Quintic rest-to-rest synchronized duration for several axes.
    moves: list of distances; limits: list of (vmax, amax, jmax) per axis."""
    T = 0.0
    for h, (vm, am, jm) in zip(moves, limits):
        h = abs(h)
        if h == 0.0:
            continue
        T = max(T, h * kv / vm, sqrt(h * ka / am), (h * kj / jm) ** (1 / 3))
    return T

moves = [0.5, 0.2, 0.8]
limits = [(1.0, 4.0, 50.0)] * 3
print(f"T = {sync_duration(moves, limits):.3f} s")
```

**Output**

```text
T = 1.500 s
```

The third axis ($h=0.8$ m) sets the duration through its velocity limit: $0.8\times1.875/1.0=1.5$ s. The first axis then peaks at $1.875\times0.5/1.5=0.625$ m/s.

#### Cartesian Paths

For a geometric path $\mathbf{x}(s)$ parameterized by arc length $s$ with a timing law $s(t)$:

$$\dot{\mathbf{x}}=\mathbf{x}'(s)\,\dot s,\qquad \ddot{\mathbf{x}}=\mathbf{x}'(s)\,\ddot s+\mathbf{x}''(s)\,\dot s^2$$

The second term is the centripetal acceleration: for a path of curvature $\kappa$, it has magnitude $\kappa\dot s^2=v^2/r$ along the path normal. The total acceleration magnitude must respect the limit, so speed on a circular arc is bounded by $v\le\sqrt{a_n r}$. For $r=0.1$ m and $a_n=4$ m/s², that is $v\le0.632$ m/s regardless of the straight-line speed limit.

**Joint limits along a path.** Since $\dot q_i=q_i'(s)\dot s$, each joint limit gives a bound on path speed:

$$\dot s\le\min_i\frac{\dot q_{i,max}}{\lvert q_i'(s)\rvert}$$

Near kinematic singularities, $q_i'(s)$ grows without bound and the allowed path speed collapses. The general problem of finding the fastest timing law under such constraints is called time-optimal path parameterization. Robot controllers often use damped least-squares inverse kinematics, $\dot{\mathbf q}=\mathbf J^T(\mathbf J\mathbf J^T+\lambda^2\mathbf I)^{-1}\dot{\mathbf x}$, to keep joint velocities finite near singularities at the cost of path-tracking error.

**Orientation.** Interpolate orientation with unit quaternions using spherical linear interpolation (SLERP), with $\Omega$ the angle between $\mathbf q_0$ and $\mathbf q_1$:

$$\mathbf q(\tau)=\frac{\sin((1-\tau)\Omega)}{\sin\Omega}\mathbf q_0+\frac{\sin(\tau\Omega)}{\sin\Omega}\mathbf q_1$$

Drive $\tau$ with the same scalar timing law (for example a quintic or S-curve) so orientation and position stay synchronized.

### Online Trajectory Generation

Offline planning assumes a known start state at rest and a fixed target. Real systems retarget mid-move (sensor-guided picking, conveyor tracking, operator override, visual servoing). **Online trajectory generation** recomputes the profile every cycle from the *current* position, velocity, and acceleration to a new target state under the same limits.

```text
every interpolation cycle Ts:
    if new_target_received:
        replan from current (p, v, a) to (p_target, v_target, a_target)
    (p, v, a) = generator.step(Ts)
    send p (position), v (velocity feedforward), a (acceleration feedforward) to servo
```

Open-source and commercial libraries exist for jerk-limited online generation. One example is the open-source Ruckig library:

```python
from ruckig import Ruckig, InputParameter, OutputParameter, Result

otg = Ruckig(1, 0.001)                  # 1 degree of freedom, 1 ms cycle
inp, out = InputParameter(1), OutputParameter(1)
inp.current_position = [0.0]
inp.target_position = [0.5]
inp.max_velocity = [1.0]
inp.max_acceleration = [4.0]
inp.max_jerk = [50.0]

while otg.update(inp, out) == Result.Working:
    send_to_servo(out.new_position[0], out.new_velocity[0], out.new_acceleration[0])
    out.pass_to_input(inp)
```

Here `send_to_servo` stands for your own fieldbus write. API details vary between library versions, so confirm names and behavior against the installed version's documentation.

**Stopping from an arbitrary state.** A halt or quick-stop command computes a deceleration profile from the current state. The braking distance from speed $v$ with an acceleration limit $a$ and jerk limit $j$ (when $a$ is reached) is:

$$d_{brake}=\frac{v^2}{2a}+\frac{v\,a}{2j}$$

For $v=1$ m/s, $a=4$ m/s², and $j=50$ m/s³: $d=0.125+0.04=0.165$ m, matching the acceleration-phase distance in the S-curve example. This distance determines where soft limits and overtravel margins must be placed.

**Time scaling and override.** If a profile is replayed at a speed factor $k$ (feed override), position stays the same shape while velocity scales by $k$, acceleration by $k^2$, and jerk by $k^3$. A 50 % override reduces peak acceleration to 25 % of its programmed value; an override above 100 % needs checking against the limits first.

**Discrete-time implementation issues**

- Integrating jerk with forward Euler accumulates position error over long moves. Evaluate segments analytically (as in the S-curve code above) or correct the final position.
- Round segment durations to integer multiples of $T_s$ and recompute the amplitudes so that the move still covers distance $h$ exactly; otherwise the final setpoint can miss the target by a fraction of a count.
- Keep the generator cycle synchronized to the drive's interpolation cycle, or interpolate explicitly between samples, to avoid beat patterns in velocity.
- Position setpoints are quantized to encoder counts. At low speed, quantization of the velocity derived from position makes velocity feedforward noisy, so send velocity feedforward explicitly rather than differentiating position.

### Vibration Suppression

Flexible mechanisms (belt drives, long arms, gantries, tall stacks) have resonances, with a dominant mode at natural frequency $f_n$ and damping ratio $\zeta$.

**Input shaping.** Convolving the command with a short impulse sequence cancels residual vibration at the target mode. The two-impulse **zero-vibration (ZV) shaper** has impulses at $t=0$ and $t=T_d/2$, where $T_d=2\pi/\omega_d$ is the damped period and $\omega_d=\omega_n\sqrt{1-\zeta^2}$:

$$K=\exp\left(\frac{-\zeta\pi}{\sqrt{1-\zeta^2}}\right),\qquad A_1=\frac{1}{1+K},\qquad A_2=\frac{K}{1+K}$$

**Example**

For $f_n=20$ Hz and $\zeta=0.05$:

1. $\omega_n=2\pi(20)=125.66$ rad/s and $\omega_d=125.66\sqrt{1-0.0025}=125.50$ rad/s.
2. The second impulse is delayed by $\pi/\omega_d=0.0250$ s.
3. $K=\exp(-0.05\pi/0.99875)=0.8545$, so $A_1=0.539$ and $A_2=0.461$.

The cost is a delay equal to half the damped period (25 ms here). Shapers are sensitive to errors in $f_n$, which shifts with payload and configuration, so more robust multi-impulse shapers (at the price of longer delay) are used when the frequency varies.

**Smoothing filters.** A moving-average filter of width $T_f=1/f_n$ has a spectral zero at $f_n$ and its multiples, so choosing $T_f$ equal to the resonance period removes that mode from the command. For $f_n=20$ Hz this means $T_f=50$ ms, which adds $T_f$ to the move time and sets a jerk of $a_{max}/T_f$ on a trapezoidal base profile.

**Notch filters and jerk choice.** A notch filter in the velocity or torque command path attenuates energy at a known resonance. Jerk-limited profiles reduce excitation across a broad band, and a jerk time $T_j$ that is long relative to the resonance period reduces the excitation substantially [Inference: the benefit depends on mode frequency, damping, and the exact segment timing, so tune against measured residual vibration].

### Following Error and Feedforward

A position loop with proportional gain $K_p$ (in 1/s) wrapped around an idealized, fast velocity loop produces a tracking error that depends on the reference:

$$E(s)=(1-K_{ff})\frac{s}{s+K_p}R(s)$$

where $K_{ff}$ is the velocity feedforward gain (1 means perfect). For a constant-velocity reference of speed $v$, the steady-state following error is:

$$e_{ss}=\frac{(1-K_{ff})\,v}{K_p}$$

**Example**

For $K_p=50$ s⁻¹ and $v=1$ m/s:

- Without feedforward ($K_{ff}=0$): $e_{ss}=1/50=20$ mm.
- With $K_{ff}=0.98$: $e_{ss}=0.02\times1/50=0.4$ mm.

This idealization neglects velocity-loop dynamics, friction, and delay. In practice, residual error appears during acceleration, which is why **acceleration feedforward** (a torque term $J_{ref}\ddot q_{cmd}$ added to the velocity-loop output) is also used. The generator's explicit velocity and acceleration outputs make this possible; a position-only command stream forces the loops to infer them from error.

### Fieldbus and PLC Interfaces

**CiA 402 drive profile.** For drives on EtherCAT, CANopen, and related networks, the CiA 402 drive profile (standardized in the IEC 61800-7 series) defines operating modes selected by the object `0x6060` (Modes of Operation):

| Mode | Value | Where the profile is generated |
| --- | --- | --- |
| Profile Position (PP) | 1 | Drive, from target position and profile parameters |
| Profile Velocity (PV) | 3 | Drive |
| Homing (HM) | 6 | Drive |
| Interpolated Position (IP) | 7 | Drive interpolates between controller-supplied points |
| Cyclic Synchronous Position (CSP) | 8 | Controller, every cycle |
| Cyclic Synchronous Velocity (CSV) | 9 | Controller, every cycle |
| Cyclic Synchronous Torque (CST) | 10 | Controller, every cycle |

Commonly used objects include `0x607A` (target position), `0x6081` (profile velocity), `0x6083` and `0x6084` (profile acceleration and deceleration), `0x6085` (quick-stop deceleration), and `0x6086` (motion profile type, which can select linear-ramp or jerk-limited ramps on drives that support it). Support and exact behavior vary by manufacturer, so verify against the drive's object dictionary and manual.

**PLCopen motion function blocks.** IEC 61131-3 environments commonly offer standardized motion blocks (`MC_MoveAbsolute`, `MC_MoveRelative`, `MC_MoveVelocity`, `MC_Halt`, `MC_Stop`, `MC_GearIn`, `MC_CamIn`). They take position, velocity, acceleration, deceleration, and jerk inputs, plus a buffer mode that decides how a new command interacts with a running one (abort the current move, buffer it, or blend with the previous or next move).

```text
fbMove(
    Axis         := Axis1,
    Execute      := bStart,
    Position     := 500.0,       (* engineering units, vendor dependent *)
    Velocity     := 1000.0,
    Acceleration := 4000.0,
    Deceleration := 4000.0,
    Jerk         := 50000.0,
    BufferMode   := MC_Aborting);
```

Units, supported inputs, and blending behavior differ across vendors' libraries, so treat this as a pattern rather than portable code.

**Industry 4.0 integration.** Profile parameters (velocity, acceleration, jerk, dwell) can be stored as product recipes and delivered by the supervisory layer over OPC UA or MQTT, so a format change adjusts motion without a code change. Logged torque, following error, and settling time across thousands of repetitions of the same profile give a baseline against which wear and degradation can be detected. Changing parameters at runtime should pass through range checks against the drive's limits and the safety configuration.

### Safety and Limits

- Trajectory limits are **performance** limits, not safety functions. Safety-rated monitoring (for example safely limited speed or safe stop functions defined in the IEC 61800-5-2 series) must run on independent, certified hardware or firmware.
- Keep generator limits inside the monitored safety limits with margin, so normal operation never triggers a safety stop.
- Stop categories from IEC 60204-1 describe machine stops: category 0 removes power immediately (uncontrolled stop), category 1 performs a controlled stop with power available and then removes power, and category 2 performs a controlled stop and leaves power applied. A quick-stop ramp (`0x6085` on CiA 402 drives) implements the controlled part of category 1 and 2 stops.
- Verify braking distances at the worst-case payload and speed, including the ramp and the response time of the system, and set soft limits and mechanical stops accordingly.
- Requirements depend on the machine type and applicable standards, so confirm them against the relevant edition.

### Verification and Commissioning

| Check | Method | What it reveals |
| --- | --- | --- |
| Commanded vs actual position | Drive or controller trace | Following error, tuning quality |
| Velocity and torque traces | Trace against the predicted profile | Whether torque matches $J\ddot q$ plus friction; hidden saturation |
| Peak and RMS current | Drive logging over the full duty cycle | Thermal margin, undersized drive or motor |
| Residual vibration | Accelerometer or encoder after the move ends | Settling time, resonance excitation |
| In-position time | Time until error stays inside the target window | Effective cycle time |
| Worst-case conditions | Maximum payload, temperature extremes, minimum bus voltage | Limits that only fail at the corners |
| Stop behavior | Quick stop and halt from maximum speed | Braking distance, overtravel margin |

### Common Pitfalls

- Setting profile limits from the motor datasheet peak alone, ignoring friction, load variation, and reflected inertia, then hitting current limit mid-move.
- Using a trapezoidal profile on a compliant mechanism and treating the resulting ringing as a tuning problem.
- Checking limits at nominal speed only, when cam and gearing accelerations scale with the square of master speed.
- Applying a speed override above 100 % without re-checking that acceleration and jerk scale as $k^2$ and $k^3$.
- Rounding segment times to the cycle without recompensating, leaving a final position error.
- Sending position-only setpoints and omitting velocity and acceleration feedforward.
- Ignoring curvature limits on Cartesian arcs and corners, so lateral acceleration exceeds what the mechanics can deliver.
- Planning a spline through waypoints without checking overshoot and limits between them.
- Treating generator limits as a substitute for safety-rated monitoring.

**Conclusion**

Motion profiles and trajectory generation form the link between *what* a machine should do and *what its actuators and mechanics can physically perform*. The choice of profile shape (trapezoidal, S-curve, polynomial, or cam law) trades move time against vibration, torque, heating, and wear. The limits come from the motor, drive, and load, and the generator must respect them while also feeding velocity and acceleration to the servo loops. Multi-axis coordination, Cartesian path timing, online retargeting, vibration suppression, and fieldbus integration extend the same core ideas to complete CPS and Industry 4.0 machines. A disciplined workflow of specifying limits, choosing a profile, checking torque and thermal budgets, adding feedforward, and measuring the result on the real mechanism gives predictable throughput and accuracy. Library behavior and drive object support vary, so verify critical parameters for each platform.

**Related Topics**

- Servo loop tuning: current, velocity, and position loop design and bandwidth
- Field-oriented control of permanent-magnet synchronous motors
- Time-optimal path parameterization and trajectory optimization
- Robot kinematics, singularity handling, and Cartesian interpolation
- CNC look-ahead, spline interpolation, and corner smoothing
- Electronic gearing, camming, and master-slave synchronization
- Input shaping, notch filters, and active vibration damping
- Energy-optimal motion planning and regenerative energy use
- Real-time fieldbus communication: EtherCAT, PROFINET IRT, and distributed clocks
- Functional safety for drives: safe stop, safely limited speed, and safe torque off
- Digital twins and virtual commissioning of motion systems
- Condition monitoring from trajectory-based torque and following-error signatures