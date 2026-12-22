## Motion Profiles (Trapezoidal and S Curve)

### Overview

A **motion profile** is the time-based command trajectory that a motion controller generates to move an axis from one position to another. It specifies position $x(t)$, velocity $v(t)$ and acceleration $a(t)$ at every update cycle. In a PLC-based motion system, the profile generator sits between the motion instruction (for example a PLCopen `MC_MoveAbsolute` function block) and the servo or drive control loops. It converts a request such as "move 500 mm at 250 mm/s" into a stream of setpoints the drive can follow without exceeding electrical or mechanical limits.

The profile determines:

- **Cycle time**: how fast the move completes.
- **Peak torque or force** and RMS loading on the motor and drive.
- **Mechanical stress**: shock, wear and vibration in couplings, gearboxes, belts and payloads.
- **Settling behavior**: residual vibration and overshoot at the end of the move.
- **Following error**: the lag between commanded and actual position.

The two profile families used in nearly all PLC motion platforms are:

1. **Trapezoidal**: constant acceleration, constant velocity, constant deceleration.
2. **S-curve**: a jerk-limited profile in which acceleration itself ramps smoothly.

### Kinematic Fundamentals

Motion profiles are built from the derivative chain of position:

| Quantity | Symbol | Definition | Typical user units |
| --- | --- | --- | --- |
| Position | $x$ | Axis location | mm, deg, counts |
| Velocity | $v$ | $dx/dt$ | mm/s, deg/s, rpm |
| Acceleration | $a$ | $dv/dt$ | mm/s², deg/s² |
| Jerk | $j$ | $da/dt$ | mm/s³, deg/s³ |

$$v=\frac{dx}{dt},\qquad a=\frac{dv}{dt},\qquad j=\frac{da}{dt}$$

**Constant-jerk segment kinematics.** Within any segment of duration $\tau$ that has constant jerk $j$ and starts from state $(x_0, v_0, a_0)$:

$$a(\tau)=a_0+j\tau$$



$$v(\tau)=v_0+a_0\tau+\tfrac{1}{2}j\tau^2$$



$$x(\tau)=x_0+v_0\tau+\tfrac{1}{2}a_0\tau^2+\tfrac{1}{6}j\tau^3$$

Setting $j=0$ gives the constant-acceleration segments of a trapezoidal profile. These equations are used for both profile families.

**Continuity classes:**

| Property | Trapezoidal | S-curve (jerk-limited) |
| --- | --- | --- |
| Position continuous | Yes | Yes |
| Velocity continuous | Yes | Yes |
| Acceleration continuous | **No** (steps) | **Yes** (ramps) |
| Jerk | Theoretically infinite at corners | Finite, bounded by $j_{max}$ |

**Boundary conditions.** Point-to-point moves start and end at rest, with $v=0$ and $a=0$.

### Trapezoidal Profile

#### Phases

A trapezoidal profile has three phases. The velocity plot forms a trapezoid, which gives the profile its name.

1. **Acceleration**: constant acceleration $a$ from $v=0$ to $v_{max}$.
2. **Cruise**: constant velocity $v_{max}$.
3. **Deceleration**: constant deceleration from $v_{max}$ to $0$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-label="Trapezoidal motion profile (svg_diagram)">
<title>Trapezoidal Motion Profile (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Trapezoidal Motion Profile (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1" fill="none">
<line x1="60" y1="40" x2="60" y2="150" />
<line x1="60" y1="150" x2="590" y2="150" />
<line x1="60" y1="205" x2="60" y2="315" />
<line x1="60" y1="260" x2="590" y2="260" />
</g>
<g stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.5">
<line x1="160" y1="45" x2="160" y2="305" />
<line x1="440" y1="45" x2="440" y2="305" />
<line x1="540" y1="45" x2="540" y2="305" />
</g>
<polyline points="60,150 160,60 440,60 540,150" fill="none" stroke="#1f77b4" stroke-width="3" />
<polyline points="60,260 60,220 160,220 160,260 440,260 440,300 540,300 540,260" fill="none" stroke="#d62728" stroke-width="3" />
<text x="300" y="110" text-anchor="middle" font-size="12" fill="currentColor">Velocity v(t)</text>
<text x="300" y="245" text-anchor="middle" font-size="12" fill="currentColor">Acceleration a(t)</text>
<text x="52" y="64" text-anchor="end" font-size="12" fill="currentColor">Vmax</text>
<text x="52" y="224" text-anchor="end" font-size="12" fill="currentColor">+A</text>
<text x="52" y="304" text-anchor="end" font-size="12" fill="currentColor">-A</text>
<text x="596" y="264" font-size="12" fill="currentColor">t</text>
<text x="110" y="335" text-anchor="middle" font-size="12" fill="currentColor">Accel (Ta)</text>
<text x="300" y="335" text-anchor="middle" font-size="12" fill="currentColor">Cruise (Tc)</text>
<text x="490" y="335" text-anchor="middle" font-size="12" fill="currentColor">Decel (Td)</text>
<text x="320" y="353" text-anchor="middle" font-size="11" fill="currentColor">Acceleration changes in steps, so jerk is theoretically infinite at the four corners</text>
</svg>

#### Governing Equations (Symmetric: $a_{acc}=a_{dec}=a$)

Acceleration time and distance:

$$t_a=\frac{v_{max}}{a},\qquad d_a=\frac{v_{max}^2}{2a}$$

Cruise distance and time, with total move distance $D$:

$$d_c=D-\frac{v_{max}^2}{a},\qquad t_c=\frac{D}{v_{max}}-\frac{v_{max}}{a}$$

Total move time (valid when cruise exists):

$$T=\frac{D}{v_{max}}+\frac{v_{max}}{a}$$

#### Triangular Special Case

If the move is too short to reach $v_{max}$, that is $D<v_{max}^2/a$, the cruise phase disappears. The velocity plot becomes a triangle with a lower peak:

$$v_{peak}=\sqrt{aD},\qquad T=2\sqrt{\frac{D}{a}}$$

#### Asymmetric Acceleration and Deceleration

Many applications use different acceleration and deceleration rates ($a_a$ and $a_d$), for example a faster stop than start. The full-speed condition and the triangular peak velocity become:

$$D\ge\frac{v_{max}^2}{2}\left(\frac{1}{a_a}+\frac{1}{a_d}\right)\quad\text{(cruise exists)}$$



$$v_{peak}=\sqrt{\frac{2Da_aa_d}{a_a+a_d}}\quad\text{(triangular case)}$$

**Example** (long move, cruise exists)

Move $D=500$ mm, $v_{max}=250$ mm/s, $a=1000$ mm/s²:

- $t_a=250/1000=0.25$ s
- $d_a=250^2/(2\cdot1000)=31.25$ mm, so the accel plus decel distance is $62.5$ mm
- $d_c=500-62.5=437.5$ mm and $t_c=437.5/250=1.75$ s
- $T=0.25+1.75+0.25=2.25$ s, which agrees with $D/v+v/a=2+0.25$

**Example** (short move, triangular)

Move $D=20$ mm with the same limits. Since $v_{max}^2/a=62.5>20$:

- $v_{peak}=\sqrt{1000\cdot20}\approx141.4$ mm/s, which is below the commanded 250 mm/s
- $T=2\sqrt{20/1000}\approx0.283$ s

**Key Points**

- The commanded velocity is a *limit*, not a guarantee. Short moves never reach it.
- The trapezoidal profile is time-optimal for a rest-to-rest move under velocity and acceleration limits only.
- The abrupt acceleration steps excite mechanical resonances and produce torque and force shock.

### S-Curve Profile

#### Concept

An S-curve profile adds a **jerk limit** $j_{max}$. Acceleration ramps up and down linearly instead of stepping. The velocity plot has rounded "S"-shaped transitions at the start and end of acceleration and deceleration, which gives the profile its name. A complete jerk-limited move consists of **seven segments**:

| Segment | Name | Jerk | Acceleration | Duration |
| --- | --- | --- | --- | --- |
| 1 | Acceleration build-up | $+j$ | $0\to+a_{max}$ | $T_j$ |
| 2 | Constant acceleration | $0$ | $+a_{max}$ | $T_v$ |
| 3 | Acceleration ramp-down | $-j$ | $+a_{max}\to0$ | $T_j$ |
| 4 | Cruise | $0$ | $0$ | $T_c$ |
| 5 | Deceleration build-up | $-j$ | $0\to-a_{max}$ | $T_j$ |
| 6 | Constant deceleration | $0$ | $-a_{max}$ | $T_v$ |
| 7 | Deceleration ramp-down | $+j$ | $-a_{max}\to0$ | $T_j$ |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 440" width="640" height="440" role="img" aria-label="S-curve seven-segment motion profile (svg_diagram)">
<title>S-Curve Seven-Segment Motion Profile (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">S-Curve Seven-Segment Motion Profile (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1" fill="none">
<line x1="60" y1="40" x2="60" y2="150" />
<line x1="60" y1="150" x2="590" y2="150" />
<line x1="60" y1="195" x2="60" y2="285" />
<line x1="60" y1="240" x2="590" y2="240" />
<line x1="60" y1="300" x2="60" y2="380" />
<line x1="60" y1="340" x2="590" y2="340" />
</g>
<g stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.5">
<line x1="110" y1="45" x2="110" y2="385" />
<line x1="150" y1="45" x2="150" y2="385" />
<line x1="200" y1="45" x2="200" y2="385" />
<line x1="400" y1="45" x2="400" y2="385" />
<line x1="450" y1="45" x2="450" y2="385" />
<line x1="490" y1="45" x2="490" y2="385" />
<line x1="540" y1="45" x2="540" y2="385" />
</g>
<path d="M60,150 Q85,150 110,125 L150,85 Q175,60 200,60 L400,60 Q425,60 450,85 L490,125 Q515,150 540,150" fill="none" stroke="#1f77b4" stroke-width="3" />
<polyline points="60,240 110,200 150,200 200,240 400,240 450,280 490,280 540,240" fill="none" stroke="#d62728" stroke-width="3" />
<polyline points="60,340 60,305 110,305 110,340 150,340 150,375 200,375 200,340 400,340 400,375 450,375 450,340 490,340 490,305 540,305 540,340" fill="none" stroke="#2ca02c" stroke-width="3" />
<text x="300" y="110" text-anchor="middle" font-size="12" fill="currentColor">Velocity v(t)</text>
<text x="300" y="225" text-anchor="middle" font-size="12" fill="currentColor">Acceleration a(t)</text>
<text x="300" y="325" text-anchor="middle" font-size="12" fill="currentColor">Jerk j(t)</text>
<text x="52" y="64" text-anchor="end" font-size="12" fill="currentColor">Vmax</text>
<text x="52" y="204" text-anchor="end" font-size="12" fill="currentColor">+Amax</text>
<text x="52" y="284" text-anchor="end" font-size="12" fill="currentColor">-Amax</text>
<text x="52" y="309" text-anchor="end" font-size="12" fill="currentColor">+J</text>
<text x="52" y="379" text-anchor="end" font-size="12" fill="currentColor">-J</text>
<text x="596" y="344" font-size="12" fill="currentColor">t</text>
<text x="85" y="402" text-anchor="middle" font-size="12" fill="currentColor">1</text>
<text x="130" y="402" text-anchor="middle" font-size="12" fill="currentColor">2</text>
<text x="175" y="402" text-anchor="middle" font-size="12" fill="currentColor">3</text>
<text x="300" y="402" text-anchor="middle" font-size="12" fill="currentColor">4</text>
<text x="425" y="402" text-anchor="middle" font-size="12" fill="currentColor">5</text>
<text x="470" y="402" text-anchor="middle" font-size="12" fill="currentColor">6</text>
<text x="515" y="402" text-anchor="middle" font-size="12" fill="currentColor">7</text>
<text x="320" y="425" text-anchor="middle" font-size="11" fill="currentColor">Segments 1 to 7 have jerk +J, 0, -J, 0, -J, 0, +J</text>
</svg>

#### Governing Equations (Symmetric, Full Profile)

Time to ramp acceleration from zero to $a_{max}$:

$$T_j=\frac{a_{max}}{j}$$

Velocity gained during the two jerk segments of one acceleration phase is $a_{max}^2/j$. If the target velocity exceeds this ($v_{max}\ge a_{max}^2/j$), the constant-acceleration segment exists:

$$T_v=\frac{v_{max}}{a_{max}}-\frac{a_{max}}{j}$$

Total acceleration-phase time and distance (the phase is symmetric about its midpoint, so the average velocity is $v_{max}/2$):

$$T_{acc}=2T_j+T_v=\frac{v_{max}}{a_{max}}+\frac{a_{max}}{j}$$



$$d_{acc}=\frac{v_{max}\,T_{acc}}{2}$$

Minimum distance required to reach $v_{max}$ and cruise, and the resulting cruise time and total time:

$$D_{min}=v_{max}T_{acc}$$



$$T_c=\frac{D-D_{min}}{v_{max}}$$



$$T=\frac{D}{v_{max}}+\frac{v_{max}}{a_{max}}+\frac{a_{max}}{j}$$

Compared with a trapezoidal move using the same $v_{max}$ and $a_{max}$, the S-curve adds exactly $a_{max}/j$ seconds.

If $v_{max}<a_{max}^2/j$, the profile never reaches $a_{max}$. Then:

$$T_j=\sqrt{\frac{v_{max}}{j}},\qquad T_v=0,\qquad a_{peak}=\sqrt{v_{max}\,j}$$

#### Short-Move Cases

When $D<D_{min}$, the profile cannot reach $v_{max}$ and the planner must reduce the peak velocity. Two sub-cases arise.

**Case A**: $a_{max}$ is reached, but there is no cruise ($2a_{max}^3/j^2\le D<D_{min}$). The peak velocity comes from the positive root of $v^2+v\,a_{max}^2/j-D\,a_{max}=0$:

$$v_{peak}=\frac{1}{2}\left(-\frac{a_{max}^2}{j}+\sqrt{\frac{a_{max}^4}{j^2}+4Da_{max}}\right)$$



$$T_v=\frac{v_{peak}}{a_{max}}-\frac{a_{max}}{j},\qquad T=2(2T_j+T_v)$$

**Case B**: $a_{max}$ is never reached ($D<2a_{max}^3/j^2$). The profile reduces to four equal jerk segments of duration $\tau$:

$$\tau=\left(\frac{D}{2j}\right)^{1/3},\qquad a_{peak}=j\tau,\qquad v_{peak}=j\tau^2,\qquad T=4\tau$$

Case B is valid when $j\tau\le a_{max}$ and $j\tau^2\le v_{max}$.

```mermaid
flowchart TD
    A["Move command: D, Vmax, Amax, Jmax"] --> B{"Jerk limiting enabled?"}
    B -- "No" --> C{"D >= Vmax*Vmax/Amax ?"}
    C -- "Yes" --> D["Trapezoidal: accel, cruise, decel"]
    C -- "No" --> E["Triangular: Vpeak = sqrt(Amax*D)"]
    B -- "Yes" --> F{"D >= Dmin = Vmax*Tacc ?"}
    F -- "Yes" --> G["Full 7-segment S-curve with cruise"]
    F -- "No" --> H{"D >= 2*Amax^3/Jmax^2 ?"}
    H -- "Yes" --> I["Reduced Vpeak, Amax reached, no cruise"]
    H -- "No" --> J["4-segment pure jerk profile, no Amax plateau"]
```

**Example** (full S-curve)

Move $D=500$ mm, $v_{max}=250$ mm/s, $a_{max}=1000$ mm/s², $j=10000$ mm/s³:

- $a_{max}^2/j=100$ mm/s, which is below $v_{max}$, so $a_{max}$ is reached.
- $T_j=1000/10000=0.1$ s and $T_v=250/1000-0.1=0.15$ s.
- $T_{acc}=0.1+0.15+0.1=0.35$ s and $D_{min}=250\cdot0.35=87.5$ mm.
- $T_c=(500-87.5)/250=1.65$ s.
- $T=2.35$ s, which is $0.1$ s longer than the trapezoidal result of $2.25$ s ($=a_{max}/j$).

**Output** (segment timeline)

| Segment | 1 | 2 | 3 | 4 | 5 | 6 | 7 | Total |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Duration (s) | 0.10 | 0.15 | 0.10 | 1.65 | 0.10 | 0.15 | 0.10 | 2.35 |

**Example** (short moves with the same limits)

| Distance D (mm) | Profile case | $v_{peak}$ (mm/s) | Move time (s) |
| --- | --- | --- | --- |
| 500 | Full 7-segment | 250.0 | 2.350 |
| 40 | Case A (no cruise, $a_{max}$ reached) | 156.2 | 0.512 |
| 15 | Case B (pure jerk, $a_{peak}\approx909$ mm/s²) | 82.6 | 0.364 |

For comparison, a trapezoidal profile moving 15 mm with the same $a$ and $v_{max}$ takes about 0.245 s ($v_{peak}\approx122.5$ mm/s). The jerk-limited move is slower, which is the cost of smoothness.

### Trapezoidal vs S-Curve Comparison

| Characteristic | Trapezoidal | S-curve |
| --- | --- | --- |
| Parameters required | $v_{max}$, $a$, $d$ | $v_{max}$, $a$, $d$, **plus jerk** |
| Acceleration shape | Rectangular steps | Trapezoid-shaped (ramped) |
| Jerk | Unbounded (theoretical) | Bounded by $j_{max}$ |
| Move time (same $v$, $a$) | Shortest | Longer by $a_{max}/j$ per move |
| Excitation of resonances | High | Substantially reduced |
| Residual vibration at stop | Higher | Lower |
| Mechanical wear and noise | Higher | Lower |
| Peak torque (same $a_{max}$) | Same | Same |
| Peak acceleration needed for the *same* move time | Lower | Higher |
| Computational complexity | Low (3 segments) | Moderate (up to 7 segments) |
| Typical applications | Rigid, low-inertia, speed-priority axes; conveyors; simple positioning | Fragile or sloshing loads, belt/long-shaft systems, pick-and-place, packaging, gantries, machine tools |

**Key Points**

- To match a trapezoidal move time, an S-curve needs a higher $a_{max}$. Smoothness costs either time or peak torque.
- S-curve generation is time-optimal for rest-to-rest moves under velocity, acceleration and jerk limits.

### Torque, Current and Following Error

#### Torque During a Profile

For a rotary axis, the motor torque needed at any instant is:

$$T_{motor}(t)=J_{total}\,\alpha(t)+T_{friction}+T_{load}$$

Here $J_{total}$ is the motor plus reflected load inertia and $\alpha(t)$ is angular acceleration. For a linear axis, force is $F=m\,a(t)+F_{friction}+F_{load}$. In a trapezoidal move the inertial torque is rectangular. In an S-curve move it ramps with the acceleration, so torque and current rise gradually.

The maximum acceleration achievable for a given motor peak torque is:

$$a_{max}=\frac{T_{peak}-T_{load}}{J_{total}}$$

A design margin (commonly 20–30%) is often applied [Inference: a rule-of-thumb practice, not a standard].

#### RMS Torque

Thermal loading is governed by RMS torque over a full cycle (including dwell time):

$$T_{rms}=\sqrt{\frac{T_a^2t_a+T_c^2t_c+T_d^2t_d+T_{dwell}^2t_{dwell}}{t_{cycle}}}$$

**Example**

A horizontal rotary axis has $J_{total}=0.0005$ kg·m², friction $0.1$ N·m and a peak speed of 3000 rpm ($314.16$ rad/s). The profile is trapezoidal with a 0.2 s accel, 1.0 s cruise, 0.2 s decel and 0.6 s dwell, so the cycle is 2.0 s.

- $\alpha=314.16/0.2=1570.8$ rad/s², giving $J\alpha=0.785$ N·m.
- Accel torque is $0.785+0.1=0.885$ N·m. Decel torque is $-0.785+0.1=-0.685$ N·m. Cruise torque is $0.1$ N·m.
- Dwell torque is assumed to be $0$.

$$T_{rms}=\sqrt{\frac{0.885^2(0.2)+0.1^2(1.0)+0.685^2(0.2)+0}{2.0}}\approx0.361\ \text{N·m}$$

The peak torque is $0.885$ N·m. Both values are then compared against the motor's continuous and peak torque ratings (speed-dependent derating may apply).

#### Following Error

The following error is the difference between commanded and actual position. In a typical cascaded servo loop with proportional position gain $K_v$ (units 1/s) and no feedforward, the steady-state following error during cruise is approximately:

$$e_{ss}\approx\frac{v}{K_v}$$

Acceleration steps in a trapezoidal profile produce transient error spikes. S-curve profiles produce smoother error transients. Velocity feedforward and acceleration feedforward, which inject the profile's velocity and acceleration directly into the velocity and torque loops, reduce following error significantly. Feedforward effectiveness depends on accurate inertia and friction parameters.

```mermaid
flowchart LR
    A["Move command"] --> B["Profile generator"]
    B -- "position command" --> C["Position loop"]
    B -- "velocity feedforward" --> D["Velocity loop"]
    B -- "acceleration feedforward" --> E["Current / torque loop"]
    C --> D
    D --> E
    E --> F["Motor and load"]
    F -- "encoder position feedback" --> C
    F -- "velocity feedback" --> D
```

### Resonance and Vibration Considerations

A rectangular acceleration step (trapezoidal profile) contains broadband energy. It can excite mechanical resonances such as torsional windup in couplings, belt stretch, beam flex and fluid slosh. Limiting jerk acts as a low-pass shaping filter on the command.

A jerk pulse of duration $T_j$ has a sinc-shaped frequency spectrum with nulls at multiples of $1/T_j$. This is the same effect as a moving-average smoothing filter of width $T_j$. Selecting $T_j$ so that $1/T_j$ aligns with the dominant resonance frequency $f_{res}$ places a spectral null near the resonance. Since $T_j=a_{max}/j$:

$$j\approx a_{max}\,f_{res}\quad(\text{one resonant period of jerk time})$$

**Example**

A belt-driven axis has a measured $f_{res}=20$ Hz and $a_{max}=1000$ mm/s². Then $T_j\approx0.05$ s and $j\approx20000$ mm/s³.

**Key Points**

- Using $T_j$ equal to one or more resonant periods is a commonly used tuning heuristic [Inference: effectiveness depends on system damping, multiple modes and loop tuning].
- A jerk limit does not fix an under-tuned servo loop. It reduces excitation but does not damp the resonance itself.
- Residual vibration at the end of a move depends on the *deceleration* shape, so segments 5 to 7 matter most for settling.

### Selecting and Tuning Profile Parameters

1. **Define mechanical limits.** Establish maximum velocity from motor speed, mechanics and process, and maximum acceleration from available torque or force: $a_{max}=(T_{peak}-T_{load})/J_{total}$.
2. **Measure or estimate the resonance frequency** $f_{res}$ using a frequency-response test or a step-and-observe test.
3. **Choose jerk** using $j\approx a_{max}f_{res}/k$ with $k\ge1$, or start with a jerk time of 10–50% of the acceleration time and refine [Inference: starting-point heuristic].
4. **Verify cycle time** against the requirement: $T=D/v_{max}+v_{max}/a_{max}+a_{max}/j$.
5. **Verify thermal limits** by computing $T_{rms}$ over the full duty cycle.
6. **Verify tracking and settling**: observe following error, in-position settling time and any residual vibration on a trace.
7. **Iterate**: raise jerk (sharper S) to recover time, or lower it to reduce vibration.

### PLC Implementation

#### PLCopen Motion Function Blocks

The PLCopen Motion Control specification defines function blocks such as `MC_MoveAbsolute`, `MC_MoveRelative`, `MC_MoveVelocity`, `MC_Halt` and `MC_Stop`. Most carry `Velocity`, `Acceleration`, `Deceleration` and `Jerk` inputs. The `Jerk` input is in units/s³.

**Example** (Structured Text)

```iecst
VAR
    Axis1   : AXIS_REF;
    fbMove  : MC_MoveAbsolute;
    bStart  : BOOL;
END_VAR

fbMove(
    Axis         := Axis1,
    Execute      := bStart,
    Position     := 500.0,      // units
    Velocity     := 250.0,      // units/s
    Acceleration := 1000.0,     // units/s^2
    Deceleration := 1000.0,     // units/s^2
    Jerk         := 10000.0,    // units/s^3
    BufferMode   := mcAborting
);

IF fbMove.Done THEN
    // Move completed
END_IF;
```

Library names, enumeration identifiers and the axis reference type vary between platforms and library versions.

#### Platform-Specific Profile Selection

The table below lists representative parameters. Verify exact names, units and behavior against the current vendor documentation for your controller and firmware.

| Platform | Typical profile-related parameters | Notes |
| --- | --- | --- |
| PLCopen Part 1 blocks | `Velocity`, `Acceleration`, `Deceleration`, `Jerk` | Jerk of 0 or an unsupported value commonly yields a trapezoidal profile [Inference: vendor-dependent] |
| Rockwell Logix motion instructions (`MAM`, `MAJ`, `MAS`) | `Profile` (Trapezoidal / S-Curve), accel and decel rates, accel and decel jerk, jerk units | Jerk can be specified as units/s³ or as a percentage of time; the percentage semantics are vendor-defined |
| Siemens S7-1500 motion control | `Velocity`, `Acceleration`, `Deceleration`, `Jerk` | A jerk limit can also be configured in the technology object; effective behavior depends on configuration and firmware |
| Beckhoff TwinCAT NC | `Acceleration`, `Deceleration`, `Jerk` on MC blocks, axis parameter defaults | Check axis dynamics parameters for jerk handling |
| Omron Sysmac | `Velocity`, `Acceleration`, `Deceleration`, `Jerk` | Jerk specified in units/s³ |
| Mitsubishi motion and simple-motion modules | Selectable trapezoid or S-curve accel/decel method, S-curve ratio in % | Ratio-based smoothing rather than an absolute jerk value |

#### Structured Text: Trapezoidal Planner

```iecst
FUNCTION_BLOCK FB_TrapProfile
VAR_INPUT
    Distance : LREAL;   // move magnitude (units)
    VMax     : LREAL;   // units/s
    Accel    : LREAL;   // units/s^2
    Decel    : LREAL;   // units/s^2
END_VAR
VAR_OUTPUT
    Valid        : BOOL;
    IsTriangular : BOOL;
    VPeak        : LREAL;
    Ta, Tc, Td   : LREAL;
    TTotal       : LREAL;
END_VAR
VAR
    dAccelFull, dDecelFull : LREAL;
END_VAR

Valid := (Distance > 0.0) AND (VMax > 0.0) AND (Accel > 0.0) AND (Decel > 0.0);
IF NOT Valid THEN
    RETURN;
END_IF;

dAccelFull := (VMax * VMax) / (2.0 * Accel);
dDecelFull := (VMax * VMax) / (2.0 * Decel);

IF (dAccelFull + dDecelFull) >= Distance THEN
    IsTriangular := TRUE;
    VPeak := SQRT((2.0 * Distance * Accel * Decel) / (Accel + Decel));
    Tc := 0.0;
ELSE
    IsTriangular := FALSE;
    VPeak := VMax;
    Tc := (Distance - dAccelFull - dDecelFull) / VMax;
END_IF;

Ta := VPeak / Accel;
Td := VPeak / Decel;
TTotal := Ta + Tc + Td;
```

**Evaluating the trapezoid at time `t`** (inside a generator, with `dA` and `dC` the accel and cruise distances):

```iecst
dA := 0.5 * Accel * Ta * Ta;
dC := VPeak * Tc;

IF t <= 0.0 THEN
    Vel := 0.0;  Pos := 0.0;
ELSIF t < Ta THEN
    Vel := Accel * t;
    Pos := 0.5 * Accel * t * t;
ELSIF t < (Ta + Tc) THEN
    Vel := VPeak;
    Pos := dA + VPeak * (t - Ta);
ELSIF t < TTotal THEN
    tau := t - Ta - Tc;
    Vel := VPeak - Decel * tau;
    Pos := dA + dC + VPeak * tau - 0.5 * Decel * tau * tau;
ELSE
    Vel := 0.0;  Pos := Distance;
END_IF;
```

#### Structured Text: S-Curve Planner

This implements the symmetric case analysis from the equations section.

```iecst
FUNCTION_BLOCK FB_SCurvePlanner
VAR_INPUT
    Distance : LREAL;   // move magnitude (units)
    VMax     : LREAL;   // units/s
    AMax     : LREAL;   // units/s^2
    Jerk     : LREAL;   // units/s^3
END_VAR
VAR_OUTPUT
    Valid  : BOOL;
    VPeak  : LREAL;
    Tj     : LREAL;     // jerk-segment duration
    Tv     : LREAL;     // constant-accel segment duration
    Tc     : LREAL;     // cruise duration
    TTotal : LREAL;
END_VAR
VAR
    Tacc, DMin : LREAL;
END_VAR

Valid := (Distance > 0.0) AND (VMax > 0.0) AND (AMax > 0.0) AND (Jerk > 0.0);
IF NOT Valid THEN
    RETURN;
END_IF;

// Acceleration phase needed to reach VMax
IF (VMax * Jerk) >= (AMax * AMax) THEN
    Tj := AMax / Jerk;
    Tv := VMax / AMax - AMax / Jerk;
ELSE
    Tj := SQRT(VMax / Jerk);
    Tv := 0.0;
END_IF;
Tacc := 2.0 * Tj + Tv;
DMin := VMax * Tacc;

IF Distance >= DMin THEN
    VPeak := VMax;
    Tc := (Distance - DMin) / VMax;
ELSE
    Tc := 0.0;
    IF Distance >= (2.0 * AMax * AMax * AMax) / (Jerk * Jerk) THEN
        // Case A: AMax reached, no cruise
        Tj := AMax / Jerk;
        VPeak := 0.5 * (-(AMax * AMax) / Jerk
                 + SQRT((AMax * AMax * AMax * AMax) / (Jerk * Jerk)
                 + 4.0 * Distance * AMax));
        Tv := VPeak / AMax - AMax / Jerk;
    ELSE
        // Case B: pure jerk profile
        Tj := EXPT(Distance / (2.0 * Jerk), 1.0 / 3.0);
        Tv := 0.0;
        VPeak := Jerk * Tj * Tj;
    END_IF;
END_IF;

TTotal := 2.0 * (2.0 * Tj + Tv) + Tc;
```

#### Structured Text: Seven-Segment Generator

This generator evaluates the constant-jerk kinematic equations analytically. It carries the segment start state forward and avoids drift from repeated numerical integration within a segment. The cycle time must match the task's execution period.

```iecst
FUNCTION_BLOCK FB_SCurveGen
VAR_INPUT
    Execute   : BOOL;
    Tj, Tv, Tc, Jerk : LREAL;   // from FB_SCurvePlanner
    CycleTime : LREAL;          // seconds per call
END_VAR
VAR_OUTPUT
    Pos, Vel, Acc : LREAL;
    Done : BOOL;
END_VAR
VAR
    Seg     : INT;
    SegTime : LREAL;
    SegDur  : ARRAY[1..7] OF LREAL;
    SegJerk : ARRAY[1..7] OF LREAL;
    X0, V0, A0, tau : LREAL;
    rTrig   : R_TRIG;
END_VAR

rTrig(CLK := Execute);
IF rTrig.Q THEN
    SegDur[1] := Tj;  SegDur[2] := Tv;  SegDur[3] := Tj;  SegDur[4] := Tc;
    SegDur[5] := Tj;  SegDur[6] := Tv;  SegDur[7] := Tj;
    SegJerk[1] :=  Jerk;  SegJerk[2] := 0.0;  SegJerk[3] := -Jerk;  SegJerk[4] := 0.0;
    SegJerk[5] := -Jerk;  SegJerk[6] := 0.0;  SegJerk[7] :=  Jerk;
    Seg := 1;  SegTime := 0.0;
    X0 := 0.0;  V0 := 0.0;  A0 := 0.0;
    Done := FALSE;
END_IF;

IF (Seg >= 1) AND (Seg <= 7) THEN
    SegTime := SegTime + CycleTime;

    // Consume completed segments (zero-length segments are skipped)
    WHILE Seg <= 7 DO
        IF SegTime >= SegDur[Seg] THEN
            tau := SegDur[Seg];
            X0 := X0 + V0 * tau + 0.5 * A0 * tau * tau + SegJerk[Seg] * tau * tau * tau / 6.0;
            V0 := V0 + A0 * tau + 0.5 * SegJerk[Seg] * tau * tau;
            A0 := A0 + SegJerk[Seg] * tau;
            SegTime := SegTime - tau;
            Seg := Seg + 1;
        ELSE
            EXIT;
        END_IF;
    END_WHILE;

    IF Seg > 7 THEN
        Pos := X0;  Vel := 0.0;  Acc := 0.0;
        Done := TRUE;  Seg := 0;
    ELSE
        tau := SegTime;
        Acc := A0 + SegJerk[Seg] * tau;
        Vel := V0 + A0 * tau + 0.5 * SegJerk[Seg] * tau * tau;
        Pos := X0 + V0 * tau + 0.5 * A0 * tau * tau + SegJerk[Seg] * tau * tau * tau / 6.0;
    END_IF;
END_IF;
```

In a real controller, the vendor's built-in profile generator runs inside the motion task and is usually preferred over custom code. Custom generators are mainly useful for cam-like or application-specific motion, simulation and understanding the math. Generated positions are output as a command (for example to a drive's cyclic position setpoint). Behavior varies by controller and drive interface.

### Other Profile Types and Smoothing Methods

Several other profile forms appear in motion systems and are sometimes grouped under the "S-curve" name:

| Profile | Description | Notes |
| --- | --- | --- |
| Triangular | Trapezoid with no cruise | Special case of trapezoidal |
| Parabolic | Velocity ramps parabolically | Rarely used in standard point-to-point blocks |
| Cycloidal / modified sine | Smooth analytic position curves | Common in cam and electronic cam design |
| Polynomial (cubic, quintic) | Position polynomial with boundary conditions on $x$, $v$, $a$ | Quintic gives zero velocity and acceleration at the endpoints |
| Filtered trapezoid | Trapezoidal command passed through a moving-average or low-pass filter | Smooth but not strictly jerk-limited; adds delay equal to the filter time |
| Higher-order (snap-limited) | Limits the derivative of jerk | Up to 15 segments; used in precision and high-end machine tool applications |

### Practical Considerations

#### Update Period and Quantization

The profile is evaluated at a fixed motion update period, commonly 0.25 ms to 4 ms depending on the platform. A jerk time spanning only a few update cycles is not smooth in practice, so it is advisable to keep $T_j$ at several cycles or more [Inference: heuristic]. Position commands are also quantized by encoder resolution or command units.

#### Velocity and Target Changes During Motion

- **Velocity override** and **on-the-fly target changes** require re-planning from a state with non-zero velocity and acceleration. Jerk-limited re-planning is more complex because acceleration must remain continuous.
- If a new target is closer than the current stopping distance, the axis must overshoot and reverse, or it may fault, depending on the platform.
- PLCopen buffer modes (aborting, buffered, blending) determine how consecutive moves merge. Blending modes can skip the full stop between moves.

#### Stops and Faults

- `MC_Stop` and `MC_Halt` use their own deceleration and jerk inputs. A fast stop may deliberately use a high deceleration and little or no jerk limiting to minimize stopping distance.
- Safety-rated stops (for example Safe Stop 1) are handled by the drive's own ramp and are not governed by the PLC profile generator.

#### Commissioning Checklist

- Confirm units for velocity, acceleration and jerk, including time base (seconds vs minutes) and scaling.
- Confirm the commanded dynamics do not exceed drive, motor or mechanical limits.
- Capture a trace of commanded position, velocity, acceleration, actual position and following error.
- Verify that peak current stays within drive limits during acceleration.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Move takes longer than calculated | S-curve adds $a_{max}/j$; or $v_{max}$ not reached on a short move | Increase jerk; verify with the timing formulas |
| Axis never reaches commanded speed | Move is triangular or reduced-peak | Increase distance, acceleration or jerk |
| Vibration or ringing at end of move | Jerk too high or decel shape too harsh | Reduce jerk; match $T_j$ to the resonant period; retune loops |
| Drive overcurrent during acceleration | Acceleration exceeds torque capability | Lower acceleration; recheck inertia and load |
| Following error fault during cruise | Velocity too high for loop gain | Enable velocity feedforward; increase gain; reduce speed |
| Jerk setting has no effect | Controller treats jerk of 0 or a default as trapezoidal, or ignores the input | Check the vendor documentation and axis configuration |
| Overshoot on target change | New target inside stopping distance | Limit deceleration; use buffered moves; adjust logic |
| Different behavior across units | Unit mismatch (rpm vs rev/s, ms vs s) | Verify scaling and unit settings |

### Summary

**Key Points**

- A motion profile is the command trajectory (position, velocity, acceleration) generated by the controller's motion planner.
- Trapezoidal profiles use constant acceleration segments: simple, fast and time-optimal under velocity and acceleration limits, but they have discontinuous acceleration and excite resonances.
- S-curve profiles limit jerk, giving continuous acceleration and smoother motion. They need seven segments in the full case and add $a_{max}/j$ to the move time.
- Short moves become triangular (trapezoidal) or reduced-peak (S-curve), with closed-form solutions for each case.
- Peak and RMS torque follow directly from the profile's acceleration, and S-curve jerk is chosen from the load's resonant behavior.
- PLC motion libraries expose profile shaping through velocity, acceleration, deceleration and jerk inputs (PLCopen) or vendor-specific profile selectors.

**Conclusion**

Profile selection is a trade-off among cycle time, mechanical stress and settling quality. Trapezoidal profiles suit rigid, speed-critical axes. S-curve profiles suit compliant mechanics, delicate payloads and precision positioning. In both cases the planner's equations let you predict move time, peak velocity and loading before commissioning, then verify them against traced data.

**Related Topics**

- Electronic cams and cam profile design (cycloidal, polynomial)
- Servo loop tuning (position, velocity and current loops, feedforward)
- Resonance identification, notch filters and input shaping
- PLCopen motion function blocks and buffer modes
- Multi-axis interpolation (linear and circular) and coordinated motion
- Motor sizing: inertia matching, torque-speed curves, thermal limits
- Gearing, camming and master-slave synchronization
- Safe motion and safe stop functions