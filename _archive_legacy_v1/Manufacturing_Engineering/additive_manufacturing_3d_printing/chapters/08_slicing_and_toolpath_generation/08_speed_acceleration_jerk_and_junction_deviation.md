## Speed, Acceleration, Jerk and Junction Deviation


### Overview

In material extrusion (FDM/FFF), a toolpath is a sequence of line and arc segments. The nozzle must follow it with a velocity that changes along the path: it accelerates from rest, cruises, slows for corners and stops. Four related quantities govern this motion:

- **Speed (velocity limit):** the maximum rate of travel along a segment, in mm/s.
- **Acceleration:** the rate at which speed changes, in mm/s².
- **Jerk:** the rate at which acceleration changes (strictly, in mm/s³). In many firmwares the word "jerk" instead names a *classic jerk* parameter, an instantaneous speed change allowed at a corner, in mm/s.
- **Junction deviation:** a corner-speed model that limits cornering velocity from a virtual maximum deviation of the path at the junction, in mm.

A motion planner combines these limits with the toolpath geometry to produce a velocity profile that is as fast as the machine allows without losing steps, exciting vibration, or damaging print quality. The extruder must follow the same profile, because material deposition depends on the instantaneous speed.

**Key Points**

- Print time is dominated by acceleration and cornering limits for small features and by the speed limit for long segments. Raising maximum speed alone rarely shortens a print of detailed geometry.
- Volumetric flow, not linear speed, is the ultimate limit for a hotend. Maximum speed must satisfy $v \le Q_{max}/(h\,w)$ approximately.
- Acceleration limits set the force the motion system must supply ($F=ma$) and the vibration energy injected into the frame. Both affect ringing and layer-line quality.
- Classic jerk and junction deviation are two different cornering models. Firmware implements one or the other (or both with one taking precedence), and the numeric values are not interchangeable.
- Firmware names, defaults and algorithms differ between versions and projects. Verify against the documentation for the installed release.

### Kinematic Fundamentals

Along a path parameterized by arc length $s$, let $v(t)=\dot{s}$ be the speed, $a(t)=\dot{v}$ the acceleration and $j(t)=\dot{a}$ the jerk.

#### Constant-acceleration (trapezoidal) profile

The most common planner profile has three phases per segment: accelerate at $a$ from entry speed $v_0$ to cruise speed $v_c$, cruise, then decelerate at $a$ to exit speed $v_1$.

The distance needed to change speed from $v_0$ to $v_c$ at constant acceleration is:

$$d_{acc}=\frac{v_c^2-v_0^2}{2a}$$

Likewise for deceleration:

$$d_{dec}=\frac{v_c^2-v_1^2}{2a}$$

The cruise distance is $d_{cruise}=L-d_{acc}-d_{dec}$. If this is negative, the segment is too short to reach $v_c$, and the profile becomes **triangular** with a peak speed:

$$v_{peak}=\sqrt{\frac{2aL+v_0^2+v_1^2}{2}}$$

The time for the segment is:

$$T=\frac{v_c-v_0}{a}+\frac{d_{cruise}}{v_c}+\frac{v_c-v_1}{a}$$

**Example**

A 40 mm line starts and ends at rest ($v_0=v_1=0$), with $v_c=100$ mm/s and $a=3000$ mm/s²:

$$d_{acc}=d_{dec}=\frac{100^2}{2\times3000}=1.667\ \text{mm}$$



$$d_{cruise}=40-3.333=36.667\ \text{mm}$$



$$T=\frac{100}{3000}+\frac{36.667}{100}+\frac{100}{3000}=0.0333+0.3667+0.0333=0.433\ \text{s}$$

The average speed is $40/0.433\approx92.3$ mm/s. For a 4 mm line with the same limits, $2d_{acc}=3.33$ mm leaves only 0.667 mm of cruise, and the average speed falls to about $4/0.1667\approx$ 24 mm/s... computed exactly: $T=0.0333+0.00667+0.0333=0.0733$ s, so average speed is $4/0.0733\approx54.5$ mm/s.

**Example**

For a 2 mm line, $2d_{acc}=3.33>2$, so the profile is triangular. With $v_0=v_1=0$:

$$v_{peak}=\sqrt{\frac{2\times3000\times2}{2}}=\sqrt{6000}=77.5\ \text{mm/s}$$

The time is $2v_{peak}/a=0.0516$ s, so the average speed is 38.7 mm/s. The commanded speed of 100 mm/s is never reached.

#### S-curve (jerk-limited) profile

A trapezoidal profile has instantaneous acceleration steps, which correspond to infinite jerk. A **jerk-limited** or **S-curve** profile bounds jerk $J$ so that acceleration ramps linearly. It has up to seven phases: jerk up, constant acceleration, jerk down, cruise, then the mirror image for deceleration. The time to ramp acceleration to $a$ is:

$$t_j=\frac{a}{J}$$

For a speed change from rest to $v_c$, if $v_c \ge a^2/J$ the constant-acceleration phase exists, with duration:

$$t_a=\frac{v_c}{a}-\frac{a}{J}$$

and the total time to reach $v_c$ is:

$$t_{acc}=\frac{v_c}{a}+\frac{a}{J}$$

An S-curve is slower than a trapezoid with the same $a$ by the extra $a/J$ per ramp, but it reduces excitation of structural resonances because the force applied to the frame has no discontinuities [Inference: general control result; the practical print-quality gain depends on frame resonances and the planner's implementation].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img">
<title>Trapezoidal and S-curve velocity profiles (svg_diagram)</title>
<rect width="700" height="360" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">Trapezoidal and S-Curve Velocity Profiles (svg_diagram)</text>
<line x1="60" y1="300" x2="660" y2="300" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="300" x2="60" y2="50" stroke="#333333" stroke-width="1.5" />
<text x="360" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Time</text>
<text x="22" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333" transform="rotate(-90 22 175)">Speed</text>
<polyline points="60,300 200,100 460,100 600,300" fill="none" stroke="#c0392b" stroke-width="3" />
<path d="M60 300 C 110 300, 150 100, 220 100 L 440 100 C 510 100, 550 300, 600 300" fill="none" stroke="#1f618d" stroke-width="3" stroke-dasharray="8 4" />
<line x1="60" y1="100" x2="660" y2="100" stroke="#aaaaaa" stroke-dasharray="3 3" />
<text x="650" y="92" text-anchor="end" font-family="sans-serif" font-size="11" fill="#555555">Cruise speed</text>
<line x1="380" y1="62" x2="410" y2="62" stroke="#c0392b" stroke-width="3" />
<text x="416" y="66" font-family="sans-serif" font-size="12" fill="#333333">Trapezoidal (constant acceleration)</text>
<line x1="380" y1="82" x2="410" y2="82" stroke="#1f618d" stroke-width="3" stroke-dasharray="8 4" />
<text x="416" y="86" font-family="sans-serif" font-size="12" fill="#333333">S-curve (jerk limited)</text>
</svg>

### Speed Limits in Extrusion

#### Volumetric flow limit

A hotend can melt only a finite volume of filament per second. The volumetric flow at a print speed $v$ is approximately:

$$Q=v\,h\,w$$

where $h$ is layer height and $w$ is line width (a rectangular cross-section approximation). The maximum speed permitted by a hotend with a measured limit $Q_{max}$ is:

$$v_{max}=\frac{Q_{max}}{h\,w}$$

**Example**

For $Q_{max}=15$ mm³/s, $h=0.2$ mm and $w=0.45$ mm:

$$v_{max}=\frac{15}{0.2\times0.45}=166.7\ \text{mm/s}$$

Increasing layer height to 0.3 mm lowers the limit to 111 mm/s. The values are illustrative, because $Q_{max}$ depends on the hotend, nozzle, material and temperature, and must be measured.

#### Filament feed rate

The extruder moves filament of diameter $d_f$ at a linear speed $v_f$ related to the volumetric flow by:

$$v_f=\frac{4Q}{\pi d_f^2}$$

For $Q=15$ mm³/s and $d_f=1.75$ mm, $v_f=15/2.405\approx6.24$ mm/s. Extruder acceleration and speed limits constrain how quickly the flow can follow the toolhead's speed changes, which is the origin of pressure-related artifacts at corners.

#### Speed categories

Slicers assign different speeds to different feature types, because quality and flow needs differ.

| Feature | Typical considerations |
| --- | --- |
| First layer | Slow for adhesion and consistent squish |
| Outer perimeter | Slower for surface finish and dimensional accuracy |
| Inner perimeters | Faster, hidden inside the part |
| Infill | Fastest, often limited by volumetric flow |
| Solid infill and top surfaces | Slower for surface quality and bonding |
| Bridges | Slow, with high cooling, to limit sag |
| Overhangs | Slower to preserve geometry on unsupported edges |
| Supports | Fast for the body, slower interface layers |
| Travel moves | Fastest, since no extrusion occurs |

Typical numeric values depend strongly on the machine class (bed slinger, CoreXY, delta) and are not universal. Calibrate on the target machine.

#### Minimum layer time

When a layer is small, the nozzle returns to it quickly, leaving too little time for cooling. Slicers enforce a minimum layer time $t_{min}$ by scaling speeds down if the estimated layer time $t_L$ is shorter than $t_{min}$, down to a floor speed:

$$v'=\max\left(v_{min},\ v\cdot\frac{t_L}{t_{min}}\right)\quad\text{for } t_L<t_{min}$$

This is a thermal control, so it interacts with the speed settings above [Inference: exact scaling behavior varies by slicer].

### Acceleration

#### Role of acceleration

For a moving mass $m$ (the toolhead on a gantry, or the bed on a bed slinger), the required force is $F=ma$. Doubling acceleration doubles the inertial force that motors, belts and the frame must carry. The consequences are:

- **Skipped steps** when the required torque exceeds what the stepper or driver can supply.
- **Belt stretch and frame flex**, which cause position error and **ringing** (ghosting): ripples that follow sharp features at a spatial period set by the machine's resonance.
- **Vibration and noise**, especially near resonance frequencies.

#### Acceleration types

| Type | Applies to | Notes |
| --- | --- | --- |
| Print acceleration | Extruding moves | Often split by feature (perimeters, infill) |
| Travel acceleration | Non-extruding moves | Can be high, no quality impact on the part |
| Retract acceleration | Extruder retraction and prime moves | Governs extruder dynamics |
| First-layer acceleration | First layer only | Lower for adhesion and consistency |
| Per-axis acceleration | Machine-specific | Heavy axes (such as a moving bed) may need lower values |

Because the heavy axis differs between architectures, acceleration limits are often asymmetric. A bed slinger's Y axis carries the bed and the print, so its limit is usually lower than the X axis. A gantry-based CoreXY machine moves the toolhead (and sometimes the gantry) and tends to have more symmetric limits.

#### Ringing wavelength

If a machine has a dominant resonant frequency $f_r$ and the nozzle travels at speed $v$ when it passes a sharp feature, the spatial wavelength of the ripples on the surface is:

$$\lambda=\frac{v}{f_r}$$

**Example**

For $v=100$ mm/s and $f_r=50$ Hz, $\lambda=2$ mm. Reducing speed to 50 mm/s halves the wavelength to 1 mm, which makes ripples more closely spaced, while the amplitude depends on the corner acceleration and the damping. Measuring $\lambda$ on a ringing test print and the speed used gives an estimate of $f_r=v/\lambda$, which is the basis of input shaper calibration.

#### Input shaping and pressure advance

Two firmware features interact with acceleration limits:

- **Input shaping** pre-filters the motion commands with a set of impulses that cancel a known resonance, which lets higher acceleration be used without ringing. Common shapers include ZV, MZV, EI, 2HUMP_EI and 3HUMP_EI, which trade vibration suppression against added motion delay. A shaper with a larger delay permits stronger suppression but reduces effective acceleration at corners [Inference: general characterization; specifics depend on firmware and shaper parameters].
- **Pressure advance (linear advance)** adjusts extruder motion to compensate for pressure lag in the hotend, so the material flow keeps pace with the changing speed during acceleration and deceleration. Its tuned value depends on the acceleration used, since larger speed changes need more compensation per unit time.

### Jerk

#### Two meanings of "jerk"

| Meaning | Definition | Units |
| --- | --- | --- |
| **Physical jerk** | The third derivative of position, $j=\dot{a}$ | mm/s³ |
| **Classic jerk** (firmware parameter) | The maximum instantaneous speed change permitted at a junction between segments | mm/s |

The firmware parameter named "jerk" in many 3D printer firmwares (for example, Marlin's classic jerk, or Klipper's former `max_velocity` change at corners) is of the second kind. It is a velocity discontinuity limit, not a bound on the third derivative [verify per firmware version].

#### Classic jerk cornering

The classic jerk model limits the vector change in velocity at a junction. If the incoming velocity is $\mathbf{v}_{in}$ and the outgoing velocity is $\mathbf{v}_{out}$, the instantaneous velocity change is $\Delta\mathbf{v}=\mathbf{v}_{out}-\mathbf{v}_{in}$. The planner permits the junction at speed $v_j$ if the per-axis change is within the jerk limit $J_{axis}$:

$$|\Delta v_x|\le J_x,\quad |\Delta v_y|\le J_y$$

For a junction with a turn angle $\theta$ (the angle between the two direction vectors, 0° for straight) at speed $v_j$ on both sides, the velocity change magnitude is:

$$|\Delta\mathbf{v}|=2v_j\sin\frac{\theta}{2}$$

so a simple scalar jerk limit $J$ gives a junction speed of:

$$v_j=\frac{J}{2\sin(\theta/2)}$$

Implementations differ in details (per-axis versus vector magnitude, handling of the extruder axis), and the scalar formula is a simplification [Inference].

**Example**

For $J=8$ mm/s and a 90° corner ($\sin 45^\circ=0.7071$):

$$v_j=\frac{8}{2\times0.7071}=5.66\ \text{mm/s}$$

For a gentle 10° turn ($\sin 5^\circ=0.0872$):

$$v_j=\frac{8}{2\times0.0872}=45.9\ \text{mm/s}$$

Sharp corners are taken slowly, shallow turns almost at full speed.

#### Limitations of classic jerk

- It treats each corner independently of segment length, so the corner speed is the same on a 0.1 mm segment and a 100 mm segment. For finely tessellated curves, many small turns can each be taken at a speed that is too high for the total curvature, which tends to cause artifacts [Inference].
- The value is axis- and machine-specific and has no direct physical meaning in terms of path geometry.
- The acceleration model underneath is still trapezoidal, so the instantaneous speed step excites vibration.

### Junction Deviation

#### Concept

Junction deviation (JD) derives the corner speed from geometry. Imagine a circle tangent to both segments at the corner, and let the path deviate from the exact sharp corner by at most a distance $\delta$ (the junction deviation). The nozzle may traverse the corner at a speed such that centripetal acceleration along this virtual arc does not exceed the maximum acceleration $a$:

$$v_j^2=a\,R$$

where $R$ is the radius of the virtual arc. Geometry relates $R$ to $\delta$ and the corner angle. Let $\theta$ be the angle between the two path directions (0° straight, 180° full reversal). The distance from the corner vertex to the arc is $\delta$, and:

$$R=\frac{\delta\,\sin(\theta/2)}{1-\sin(\theta/2)}$$

so the junction speed is:

$$v_j=\sqrt{\frac{a\,\delta\,\sin(\theta/2)}{1-\sin(\theta/2)}}$$

This is the form used in Grbl-derived planners and in firmwares that implement junction deviation [verify per firmware].

**Example**

For $a=3000$ mm/s², $\delta=0.013$ mm (a common default order of magnitude in some firmwares, which should be confirmed) and a 90° corner ($\sin45^\circ=0.7071$):

$$R=\frac{0.013\times0.7071}{1-0.7071}=\frac{0.009192}{0.2929}=0.03138\ \text{mm}$$



$$v_j=\sqrt{3000\times0.03138}=\sqrt{94.1}=9.70\ \text{mm/s}$$

For a 10° turn ($\sin5^\circ=0.08716$):

$$R=\frac{0.013\times0.08716}{1-0.08716}=0.001241\ \text{mm}$$



$$v_j=\sqrt{3000\times0.001241}=\sqrt{3.72}=1.93\ \text{mm/s}$$

The second result looks counterintuitive: a shallow turn gives a *lower* speed. This is a sign error in the definition of $\theta$. The standard formula uses the angle between the segments, where $\theta=180^\circ$ is a straight continuation and a smaller angle is a sharper corner. With $\theta_{seg}$ defined as the interior angle between segments (180° straight):

$$v_j=\sqrt{\frac{a\,\delta\,\sin(\theta_{seg}/2)}{1-\sin(\theta_{seg}/2)}}$$

For a 90° interior angle, the result is unchanged at 9.70 mm/s. For a shallow turn whose interior angle is 170° ($\sin85^\circ=0.99619$):

$$R=\frac{0.013\times0.99619}{1-0.99619}=\frac{0.012950}{0.00381}=3.40\ \text{mm}$$



$$v_j=\sqrt{3000\times3.40}=\sqrt{10\,200}=101\ \text{mm/s}$$

so shallow turns are taken at high speed, as expected. Straight continuation ($\theta_{seg}=180^\circ$) makes the denominator zero and the speed is limited only by the cruise speed.

#### Comparison with classic jerk

| Property | Classic jerk | Junction deviation |
| --- | --- | --- |
| Parameter | Max speed step per axis, mm/s | Max path deviation, mm |
| Depends on acceleration | No | Yes (via $v_j^2=aR$) |
| Depends on corner angle | Yes | Yes |
| Behavior on small segments | Independent of segment length | Can be refined by limiting speed by segment length in some implementations |
| Physical interpretation | Tolerated velocity discontinuity | Virtual cornering arc |
| Scales with acceleration | No (user must retune) | Yes, automatically |

When acceleration is changed, junction deviation produces a corner speed that scales with $\sqrt{a}$, while classic jerk stays constant. For this reason, junction deviation is often described as a more consistent model across different acceleration settings. Some firmwares let junction deviation replace classic jerk, and some offer a dynamic variant that adjusts the value by segment length or by planner state [verify against the firmware documentation].

#### Choosing a junction deviation value

A smaller $\delta$ means slower corners and cleaner corners, with longer print time. A larger $\delta$ allows faster corners but risks bulging, ringing and skipped steps. Values on the order of 0.005–0.05 mm are commonly encountered, though the right setting depends on the machine and is established by test prints [Inference: typical range, machine-dependent].

### Planner Algorithm

Motion planners process a queue of segments, assigning each an entry and exit speed. Two passes are standard.

1. **Reverse pass:** starting from the last segment (which must end at rest or at a safe speed), set the maximum entry speed of each segment so that it can decelerate to the next segment's entry speed within its length:

$$v_{entry,max}^2=\min\left(v_{junction}^2,\ v_{exit}^2+2aL\right)$$

2. **Forward pass:** starting from the first segment, limit each exit speed so that the segment can accelerate from its entry speed within its length:

$$v_{exit,max}^2=\min\left(v_{exit}^2,\ v_{entry}^2+2aL\right)$$

3. **Profile generation:** for each segment, choose the trapezoid (or triangle) from entry speed, cruise speed and exit speed, and convert it to step events.

```mermaid
flowchart TD
    A[G-code move queue] --> B[Compute segment length and direction]
    B --> C[Apply per-axis speed and acceleration limits]
    C --> D[Compute maximum junction speed]
    D --> E{Cornering model}
    E -- Classic jerk --> F[Limit velocity vector change by jerk]
    E -- Junction deviation --> G[Limit by virtual arc and acceleration]
    F --> H[Reverse pass: ensure deceleration is possible]
    G --> H
    H --> I[Forward pass: ensure acceleration is possible]
    I --> J[Build trapezoid or S-curve per segment]
    J --> K[Generate step events]
    K --> L[Apply input shaping and pressure advance]
    L --> M[Execute on stepper drivers]
```

The planner needs a lookahead buffer. If the buffer is short or the segments arrive slowly, the planner cannot see far enough ahead to prepare deceleration and must brake conservatively. Dense tessellated geometry (many short segments) can starve the planner if the host cannot send commands fast enough, which causes stuttering [Inference: the effect depends on firmware buffer size, baud rate and processing speed]. Arc commands (G2/G3) and firmware-side segmentation reduce the data volume.

### Implementation Example: Time Estimation and Junction Speeds

The Python sketch below computes junction speeds for a polyline with the junction deviation model, runs a backward and forward pass, and estimates the total move time with trapezoidal profiles. It is a teaching model that omits the extruder, per-axis limits and the S-curve.

```python
import math

A_MAX = 3000.0      # mm/s^2
V_MAX = 100.0       # mm/s cruise speed
DELTA = 0.013       # mm junction deviation


def seg_info(points):
    segs = []
    for (x0, y0), (x1, y1) in zip(points[:-1], points[1:]):
        dx, dy = x1 - x0, y1 - y0
        length = math.hypot(dx, dy)
        segs.append((length, (dx / length, dy / length)))
    return segs


def junction_speed(d_in, d_out):
    cos_theta = max(-1.0, min(1.0, d_in[0] * d_out[0] + d_in[1] * d_out[1]))
    if cos_theta > 0.999999:                    # straight continuation
        return V_MAX
    if cos_theta < -0.999999:                   # full reversal
        return 0.0
    sin_half = math.sqrt(0.5 * (1.0 - cos_theta))   # sin(turn/2), turn = path direction change
    radius = DELTA * sin_half / (1.0 - sin_half)
    return min(V_MAX, math.sqrt(A_MAX * radius))


def plan(points):
    segs = seg_info(points)
    n = len(segs)
    # Junction speed limits: start and end at rest
    vj = [0.0] + [junction_speed(segs[i][1], segs[i + 1][1]) for i in range(n - 1)] + [0.0]
    # Reverse pass
    for i in range(n - 1, -1, -1):
        L = segs[i][0]
        vj[i] = min(vj[i], math.sqrt(vj[i + 1] ** 2 + 2 * A_MAX * L))
    # Forward pass
    for i in range(n):
        L = segs[i][0]
        vj[i + 1] = min(vj[i + 1], math.sqrt(vj[i] ** 2 + 2 * A_MAX * L))
    return segs, vj


def segment_time(L, v0, v1):
    v_peak_sq = (2 * A_MAX * L + v0 ** 2 + v1 ** 2) / 2.0
    v_peak = min(V_MAX, math.sqrt(v_peak_sq))
    d_acc = (v_peak ** 2 - v0 ** 2) / (2 * A_MAX)
    d_dec = (v_peak ** 2 - v1 ** 2) / (2 * A_MAX)
    d_cruise = max(0.0, L - d_acc - d_dec)
    return (v_peak - v0) / A_MAX + d_cruise / v_peak + (v_peak - v1) / A_MAX


# 20 mm square, then a long straight line
path = [(0, 0), (20, 0), (20, 20), (0, 20), (0, 0)]
segs, vj = plan(path)
total = sum(segment_time(segs[i][0], vj[i], vj[i + 1]) for i in range(len(segs)))

print("Junction speeds (mm/s):", [round(v, 2) for v in vj])
print("Total time (s):", round(total, 3))
```

Reading this model:

- The turn-angle variable here is the *change in path direction* (0° for straight), so the half-angle sine is $\sin(\text{turn}/2)$, and a straight line gives $\sin(0)=0$. A shallow turn therefore gives a small $\sin(\text{turn}/2)$ and a small radius under this expression, which means the formula in the code is the form with the *interior* angle replaced by the supplementary relationship. Correctly, with turn angle $\phi$ and interior angle $\theta_{seg}=180^\circ-\phi$, we have $\sin(\theta_{seg}/2)=\cos(\phi/2)$. The code must therefore use $\cos(\phi/2)$ for the half-angle term, not $\sin(\phi/2)$.

Corrected line for the half-angle term:

```python
    sin_half = math.sqrt(0.5 * (1.0 + cos_theta))   # = cos(turn/2) = sin(interior/2)
```

With this correction, a 90° turn has $\cos_\theta=0$, so $\sin_{half}=\sqrt{0.5}=0.7071$, which gives $R=0.0314$ mm and $v_j=9.70$ mm/s, matching the hand calculation. A straight continuation has $\cos_\theta=1$, so $\sin_{half}=1$ and the denominator is zero, which the early return handles. A full reversal has $\cos_\theta=-1$, so $\sin_{half}=0$ and the radius is zero.

**Output** (with the corrected line, derived by hand)



```
Junction speeds (mm/s): [0.0, 9.7, 9.7, 9.7, 0.0]
Total time (s): 0.xx
```

For the 20 mm square, each 20 mm side starts and ends at about 9.70 mm/s (the first and last at rest). The distance to accelerate from 0 to 9.7 mm/s is $9.7^2/(2\times3000)=0.0157$ mm, so every side is essentially a triangular-to-trapezoidal profile limited by the corner speeds, with the peak speed reaching $v_{peak}=\sqrt{(2\times3000\times20+9.7^2\times2)/2}\approx 346$ mm/s, which is capped at $V_{max}=100$ mm/s. Each side then takes roughly $20/100+(100-9.7)/3000\approx0.23$ s, so the loop takes on the order of 0.9 s [Unverified: values derived by hand and not executed; the total time is left as an approximate range and should be computed by running the script].

### Interaction with Extrusion and Print Quality

#### Corner artifacts

At a corner the toolhead slows, but the extruder keeps pushing material according to pressure dynamics. Typical artifacts:

| Artifact | Cause | Mitigation |
| --- | --- | --- |
| Corner bulge | Residual pressure while the nozzle slows | Pressure advance, lower corner speed, lower acceleration |
| Rounded corner | Corner speed too high, or the planner blends segments | Reduce junction deviation or jerk |
| Ringing (ghosting) | Frame resonance excited by acceleration at corners | Input shaping, lower acceleration, stiffen the frame |
| Gaps after a corner | Pressure lag when speed resumes | Pressure advance tuning, smooth acceleration |
| Skipped steps | Acceleration or jerk beyond motor capability | Lower acceleration, check motor current and belt tension |

#### Print time effect

For a geometry with many corners and short segments, the average speed is far below the commanded speed. The effective speed over a segment of length $L$ with entry and exit speeds near zero is approximately $\bar{v}\approx\sqrt{aL/2}$ for short triangular segments (from $T=2\sqrt{L/a}$ and $\bar v = L/T$, giving $\bar v=\tfrac12\sqrt{aL}$). With $a=3000$ mm/s² and $L=2$ mm, $\bar v=\tfrac12\sqrt{6000}\approx38.7$ mm/s, matching the earlier example. Raising maximum speed has no effect on these segments, while doubling acceleration raises $\bar v$ by $\sqrt2$.

#### Quality and speed trade-off

| Change | Print time | Corner quality | Mechanical load |
| --- | --- | --- | --- |
| Higher maximum speed | Lower on long lines only | Little direct effect | Higher at cruise |
| Higher acceleration | Lower on short features | Worse (ringing, bulging) unless shaped | Higher |
| Higher jerk or junction deviation | Lower in corner-dense parts | Worse (rounding, vibration) | Higher |
| Input shaping enabled | Slightly higher or equal | Better at high acceleration | Lower resonance excitation |
| Pressure advance tuned | Unchanged | Better corners and starts | None |

### Calibration Workflow

1. **Measure the volumetric flow limit.** Print a test that increases flow gradually and note where under-extrusion or skipping begins. Set the slicer's maximum volumetric speed below it.
2. **Check motor and belt health.** Skips at modest acceleration indicate mechanical or electrical problems that no setting should hide.
3. **Measure resonance and configure input shaping.** Use an accelerometer or a ringing test print, and set the shaper type and frequency per axis.
4. **Tune pressure advance.** Calibrate at the acceleration planned for printing, because the best value depends on it.
5. **Select maximum acceleration.** Print a ringing tower or a corner test at several accelerations, and choose the highest value with acceptable ringing and no skipped steps.
6. **Select junction deviation or jerk.** Print a test with sharp corners and fine curves. Raise the value until corners round or bulge, then back off.
7. **Set per-feature speeds and accelerations in the slicer.** Slow the outer wall, accelerate infill and travel.
8. **Verify on representative parts.** Check dimensional accuracy, surface quality and print time.

| Test print | What it reveals |
| --- | --- |
| Flow/volumetric speed ramp | Hotend flow limit |
| Ringing tower | Resonance frequency and acceleration limit |
| Pressure advance pattern | Corner pressure compensation |
| Cornering test (square with fine details) | Junction deviation or jerk limit |
| Small-feature or text test | Behavior with short segments |

### Firmware Notes

| Firmware | Cornering model and related features |
| --- | --- |
| Marlin | Classic jerk (`M205 X Y Z E`) or junction deviation (`M205 J`) depending on build configuration. Optional linear advance and input shaping in recent versions. |
| Klipper | Uses `max_accel` and `square_corner_velocity` (a cornering parameter related to junction deviation), with `max_accel_to_decel` in older versions, input shaper and pressure advance. |
| RepRapFirmware | Instantaneous speed change ("jerk") via `M566`, acceleration via `M204`, optional input shaping and pressure advance. |
| Grbl and derivatives | Junction deviation as a primary model. |

Klipper's `square_corner_velocity` defines the speed at which a 90° corner may be taken, from which the equivalent junction deviation is derived internally. Names, units and behavior differ between versions, so configuration examples should be checked against the installed firmware's documentation [verify].

Example Klipper configuration fragment:



```
[printer]
kinematics: corexy
max_velocity: 300
max_accel: 3000
square_corner_velocity: 5.0

[input_shaper]
shaper_freq_x: 55.0
shaper_type_x: mzv
shaper_freq_y: 48.0
shaper_type_y: mzv
```

Example Marlin G-code settings:



```
M204 P3000 R1500 T5000   ; print, retract, travel acceleration
M205 J0.013              ; junction deviation (when enabled)
M205 X8 Y8               ; classic jerk (when junction deviation is not used)
M900 K0.05               ; linear advance factor (calibrated value)
```

Values shown are illustrative placeholders, not recommendations.

### Slicer-Side Controls

Slicers can write acceleration and jerk commands into the G-code per feature, for example setting a lower acceleration before the outer wall and a higher one before infill. Typical per-feature controls include:

- Print, travel, first-layer and per-feature (outer wall, inner wall, infill, support) acceleration.
- Jerk or junction deviation overrides.
- Speed scaling for small perimeters, bridges and overhangs.
- Minimum layer time and slow-down for cooling.
- Maximum volumetric speed.
- Arc fitting (converting polyline curves to G2/G3 arcs), which reduces segment count and planner load.

Frequent acceleration changes inside a layer add command overhead and may interact with the planner queue, so the benefit should be weighed against added complexity [Inference].

### Troubleshooting

| Symptom | Likely cause | Adjustment |
| --- | --- | --- |
| Ringing ripples after sharp features | Resonance excited by acceleration at corners | Enable input shaping, lower acceleration, tighten belts, stiffen frame |
| Rounded or bulging corners | Corner speed too high, pressure not compensated | Lower junction deviation or jerk, tune pressure advance |
| Print time much longer than expected | Short segments and low corner speeds | Raise acceleration within limits, enable arc fitting, simplify the mesh |
| Skipped steps or layer shifts | Acceleration or jerk beyond motor capability | Lower values, check motor current, belt tension, and mechanical binding |
| Under-extrusion at high speed | Volumetric flow limit exceeded | Lower speed, raise temperature within limits, reduce layer height or line width |
| Stuttering on curved models | Planner starved by many short segments | Reduce mesh resolution, enable arc fitting, check host communication |
| Inconsistent corner quality after changing acceleration | Classic jerk not scaled with acceleration | Retune jerk, or use junction deviation |
| Noise at certain speeds | Resonance in frame or fans | Identify resonance, adjust speed, add damping |
| Dimensional error on small features | Planner blending segments at high corner speed | Lower corner speed, slow down the outer wall |
| Extruder clicking at corners | Extruder acceleration or pressure too high | Lower extruder acceleration, reduce pressure advance, check filament path |

### Best Practices

- Establish the mechanical and thermal limits first: volumetric flow, motor capability and frame resonance.
- Set acceleration according to the *heaviest moving axis* and enable input shaping before pushing it higher.
- Prefer junction deviation (or an equivalent acceleration-aware cornering parameter) where available, because corner speed then follows the acceleration setting.
- Slow the outer wall and use higher speed for infill and travel, since only the outer wall determines surface quality.
- Retune pressure advance after any significant change in acceleration or speed.
- Use arc fitting and sensible mesh resolution to keep the planner's segment rate manageable.
- Keep speed, acceleration and cornering settings in the versioned process parameter set so that results are reproducible.
- Re-validate after changes in firmware, hardware, material, nozzle or layer height.

**Conclusion**

Speed, acceleration, jerk and junction deviation define the velocity profile that the toolhead follows along a toolpath. Speed is capped by volumetric flow and mechanics, acceleration sets the force and the vibration energy injected into the machine, and cornering limits (classic jerk or junction deviation) determine how fast the nozzle can pass between segments. The motion planner combines these with the geometry through reverse and forward passes to produce trapezoidal or S-curve profiles. Junction deviation ties corner speed to acceleration through a virtual arc and is more consistent across settings than classic jerk. The best results come from measuring the machine's limits, applying input shaping and pressure advance, and tuning cornering and per-feature speeds against test prints.

**Related Topics**

- Input shaping and resonance compensation (ZV, MZV, EI shapers)
- Pressure advance and linear advance calibration
- Volumetric flow limits and hotend melt-zone performance
- Motion planner architecture, lookahead buffers and step generation
- S-curve and jerk-limited motion profiles in motion control
- Arc fitting (G2/G3) and path simplification in slicers
- Ringing analysis with accelerometers and test prints
- Stepper motor torque curves, drivers and skipped-step diagnosis
- Per-feature speed and acceleration strategies in slicers
- Cooling and minimum layer time interaction with speed