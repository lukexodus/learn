## Linear and Circular Interpolation


### Overview

**Interpolation** is the process by which a motion controller generates a stream of intermediate position setpoints for several axes so that a tool point follows a defined geometric path, such as a straight line or a circular arc, at a controlled speed. Each interpolation cycle, the controller computes where every participating axis must be, and the servo loops drive the axes to those positions.

- **Linear interpolation** moves the tool in a straight line between two points in 2D, 3D, or higher dimensions. Every axis starts and finishes its move simultaneously, and axis speeds are proportional to axis displacements.
- **Circular interpolation** moves the tool along an arc (or full circle) in a selected plane. The axis velocities vary sinusoidally while the tangential path speed stays under control.
- **Helical interpolation** combines a circular arc in one plane with linear motion along the axis normal to that plane.

This is distinct from **point-to-point (independent-axis) motion**, where each axis runs its own profile and the tool traces an arbitrary, usually curved, path between endpoints. Interpolated motion is required wherever the path itself matters: machining, dispensing, welding, laser cutting, gluing, inspection scanning, and pick-and-place on a defined route.

In PLC programming, interpolation is exposed through the **PLCopen Motion Control Part 4 (Coordinated Motion)** function blocks (`MC_MoveLinearAbsolute`, `MC_MoveCircularAbsolute`, and related blocks) that operate on an **axes group**, or through vendor-specific instructions and G-code (DIN 66025 / ISO 6983) interpreters embedded in the controller.

**Key Points**

- A path has two independent aspects: **geometry** (the shape $P(s)$ as a function of arc length $s$) and **dynamics** (how $s$ advances in time, $s(t)$).
- For a line, axis velocity is $v_i = v\,\Delta_i/L$. For an arc, axis velocity is the tangential speed projected on each axis.
- Linear paths limit speed through the slowest-scaling axis. Circular paths limit speed through centripetal acceleration: $v \le \sqrt{a_{axis}\,R}$.
- Setpoints lie exactly on the ideal path. Real path error comes from following error, mismatched axis dynamics, and quantization.
- Parameter names, units, defaults, and some behavior (for example how "path velocity" is defined with rotary axes) vary by vendor, firmware, and library version. Verify against the documentation of the specific platform.

### Path Planning Fundamentals

#### Geometry Versus Trajectory

A **path** is the purely geometric curve. A **trajectory** adds time. Controllers separate the two so the same geometry can be run at different speeds, overridden, paused, or reversed.

$$\mathbf{P}(t)=\mathbf{P}\big(s(t)\big)$$

Here $s$ is the distance traveled along the path (arc length) and $s(t)$ comes from a velocity profile (trapezoidal or S-curve/jerk-limited) with path velocity $\dot{s}$, path acceleration $\ddot{s}$, and path jerk $\dddot{s}$.

Because the profile acts on $s$, a **feed override** simply scales $\dot{s}$ without changing the geometry. Note that centripetal acceleration scales with the square of the override: at 50 percent override, the arc acceleration demand falls to 25 percent.

#### Interpolation Pipeline

Each interpolation cycle, the controller executes a fixed sequence of steps:

```mermaid
flowchart LR
    A["PLC motion commands or G-code"] --> B["Segment queue and look-ahead"]
    B --> C["Velocity profile along path: s(t)"]
    C --> D["Geometry: P(s) for line or arc"]
    D --> E["Kinematic transform if required"]
    E --> F["Axis limit check and scaling"]
    F --> G["Axis setpoints each cycle"]
    G --> H["Servo loops and drives"]
    H -->|"feedback"| I["Actual positions"]
    I --> J["Monitoring: following and contour error"]
    F -->|"limit exceeded: reduce path speed"| C
```

| Term | Meaning |
| --- | --- |
| Interpolation cycle $T$ | Period at which new setpoints are computed (typically sub-millisecond to a few milliseconds, platform dependent). |
| Axes group | A set of axes the controller treats as one coordinated kinematic unit (a PLCopen Part 4 concept, referenced by an `AXES_GROUP_REF`-style variable). |
| Coordinate system (MCS/PCS) | Machine (axis-based) or product/program (offset, rotated) frame in which positions are expressed. |
| Segment | One programmed move (a line or arc) with its own end point and dynamics. |
| Look-ahead | Planning over several queued segments so speed can be carried through junctions. |
| Path velocity | Tangential speed of the tool point (vendor definitions differ, especially with rotary axes). |

**Cartesian space versus joint space:** For Cartesian machines (XYZ gantries) the axes are the coordinates, so interpolation is direct. For SCARA, delta, or articulated robots, the controller computes $P(s)$ in Cartesian space and applies **inverse kinematics** every cycle to obtain joint setpoints. A straight Cartesian line is generally curved in joint space, and joint velocities can rise sharply near singularities, so the path speed may need to drop there.

### Linear Interpolation

#### Mathematical Model

For a start point $\mathbf{P}_0$ and end point $\mathbf{P}_1$ with displacement $\Delta_i = P_{1,i}-P_{0,i}$ on axis $i$:

$$L=\sqrt{\sum_i \Delta_i^2}$$



$$\mathbf{P}(s)=\mathbf{P}_0+\frac{s}{L}\,(\mathbf{P}_1-\mathbf{P}_0), \qquad 0\le s\le L$$

Axis velocity, acceleration, and jerk are the path quantities multiplied by the direction cosine $\Delta_i/L$:

$$v_i=v\,\frac{\Delta_i}{L}, \qquad a_i=a\,\frac{\Delta_i}{L}, \qquad j_i=j\,\frac{\Delta_i}{L}$$

All axes therefore reach their targets at the same instant, and the axis speed ratios stay constant for the whole move.

#### Axis Limit Scaling

Each axis has its own maximum velocity $v_{max,i}$, acceleration $a_{max,i}$, and jerk $j_{max,i}$. The path limits are:

$$v_{path}\le\min_i\left(\frac{v_{max,i}\,L}{|\Delta_i|}\right), \qquad a_{path}\le\min_i\left(\frac{a_{max,i}\,L}{|\Delta_i|}\right)$$

Axes with $\Delta_i=0$ impose no limit.

**Example:** Move from (0, 0) to (300, 400) mm. $L=\sqrt{300^2+400^2}=500$ mm. Requested path speed is 250 mm/s. Axis limits are $v_{max,X}=200$ mm/s and $v_{max,Y}=150$ mm/s.

- Requested components: $v_X=250\cdot300/500=150$ mm/s and $v_Y=250\cdot400/500=200$ mm/s. The Y axis would exceed its 150 mm/s limit.
- Path limit from X: $200\cdot500/300=333.3$ mm/s.
- Path limit from Y: $150\cdot500/400=187.5$ mm/s.
- The achievable path speed is the minimum, 187.5 mm/s, which gives $v_X=112.5$ mm/s and $v_Y=150$ mm/s.

Some controllers clamp automatically, some raise an error, and some ignore the axis limits during interpolation. Verify the behavior of the target platform.

#### Move Duration With a Trapezoidal Profile

With path velocity $v$ and path acceleration/deceleration $a$, the move reaches full speed only if $L \ge v^2/a$.

$$t_{move}=\frac{L}{v}+\frac{v}{a}\quad\text{(trapezoidal, } L\ge v^2/a\text{)}$$



$$t_{move}=2\sqrt{\frac{L}{a}}\quad\text{(triangular, } L< v^2/a\text{)}$$

**Example:** Continuing the line above with $v=187.5$ mm/s and $a=1000$ mm/s². The acceleration distance is $v^2/(2a)=17.6$ mm each end, which is well below 500 mm, so the profile is trapezoidal. $t_{move}=500/187.5+187.5/1000=2.667+0.188=2.85$ s. At $T=1$ ms the path advances $vT=0.1875$ mm per cycle at cruise, and the line contains about 2,850 setpoints.

A jerk-limited (S-curve) profile adds extra time for the jerk phases but reduces mechanical excitation.

### Circular Interpolation

#### Mathematical Model

For a circle in the XY plane with center $(c_x,c_y)$, radius $R$, start angle $\theta_0$, and signed sweep $\Delta\theta$:

$$\theta(s)=\theta_0+\sigma\,\frac{s}{R},\qquad \sigma=+1\ (\text{CCW}),\ -1\ (\text{CW})$$



$$x(s)=c_x+R\cos\theta(s),\qquad y(s)=c_y+R\sin\theta(s)$$



$$L=R\,|\Delta\theta|\ \ (\Delta\theta\text{ in radians})$$

Axis velocities are the tangential speed $v$ projected onto each axis (shown for counterclockwise motion):

$$v_x=-\sigma\,v\sin\theta,\qquad v_y=\sigma\,v\cos\theta$$

At constant speed, the acceleration is purely centripetal and points to the center:

$$a_n=\frac{v^2}{R}$$

Each axis therefore sees sinusoidal velocity and acceleration, with the X axis at peak speed when Y is at peak position and vice versa.

#### Path Geometry Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-labelledby="g1">
<title id="g1">Linear and Circular Path Geometry (svg_diagram)</title>
<rect width="760" height="340" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1b2631">Linear and Circular Path Geometry (svg_diagram)</text>
<text x="150" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b2631">Linear segment</text>
<line x1="40" y1="290" x2="260" y2="290" stroke="#7f8c8d" stroke-width="1" />
<line x1="60" y1="305" x2="60" y2="70" stroke="#7f8c8d" stroke-width="1" />
<line x1="60" y1="290" x2="210" y2="290" stroke="#2874a6" stroke-width="1.5" stroke-dasharray="5,3" />
<line x1="210" y1="290" x2="210" y2="90" stroke="#2874a6" stroke-width="1.5" stroke-dasharray="5,3" />
<line x1="60" y1="290" x2="210" y2="90" stroke="#c0392b" stroke-width="2.5" />
<g fill="#c0392b">
<circle cx="60" cy="290" r="4" />
<circle cx="97.5" cy="240" r="3" />
<circle cx="135" cy="190" r="3" />
<circle cx="172.5" cy="140" r="3" />
<circle cx="210" cy="90" r="4" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#1b2631">
<text x="135" y="308" text-anchor="middle">dx = 300 mm</text>
<text x="218" y="195" text-anchor="start">dy = 400 mm</text>
<text x="148" y="160" text-anchor="end">L = 500 mm</text>
<text x="44" y="306" text-anchor="middle">P0</text>
<text x="216" y="82" text-anchor="start">P1</text>
</g>
<text x="560" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b2631">Circular arc (CCW)</text>
<circle cx="560" cy="190" r="100" fill="none" stroke="#d5dbdb" stroke-width="1" stroke-dasharray="4,4" />
<line x1="560" y1="190" x2="660" y2="190" stroke="#7f8c8d" stroke-width="1.5" stroke-dasharray="5,3" />
<line x1="560" y1="190" x2="560" y2="90" stroke="#7f8c8d" stroke-width="1.5" stroke-dasharray="5,3" />
<path d="M660,190 A100,100 0 0 0 560,90" fill="none" stroke="#c0392b" stroke-width="2.5" />
<path d="M590,190 A30,30 0 0 0 560,160" fill="none" stroke="#2874a6" stroke-width="1.5" />
<g fill="#c0392b">
<circle cx="660" cy="190" r="4" />
<circle cx="560" cy="90" r="4" />
<circle cx="630.7" cy="119.3" r="4" />
</g>
<circle cx="560" cy="190" r="3" fill="#1b2631" />
<line x1="630.7" y1="119.3" x2="609.5" y2="98.1" stroke="#1b2631" stroke-width="1.8" marker-end="url(#ah)" />
<line x1="630.7" y1="119.3" x2="609.5" y2="140.5" stroke="#1b2631" stroke-width="1.8" marker-end="url(#ah)" />
<g font-family="Arial, sans-serif" font-size="12" fill="#1b2631">
<text x="546" y="208" text-anchor="middle">C</text>
<text x="666" y="194" text-anchor="start">A (start)</text>
<text x="548" y="86" text-anchor="end">B (end)</text>
<text x="610" y="206" text-anchor="middle">R</text>
<text x="576" y="172" text-anchor="start">d-theta</text>
<text x="614" y="92" text-anchor="start">v (tangent)</text>
<text x="672" y="128" text-anchor="start">a_n = v^2/R</text>
</g>
<text x="380" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">Line: vx = v*dx/L, vy = v*dy/L Arc (CCW): vx = -v*sin(theta), vy = v*cos(theta)</text>
</svg>

#### Ways to Specify an Arc

| Method | Inputs | Notes |
| --- | --- | --- |
| Center point | Start (implicit), end point, center point, direction | Most unambiguous. Supports full circles (end equals start). |
| Radius | Start (implicit), end point, radius, direction, minor/major arc choice | Two candidate centers exist. Cannot define a full circle. |
| Three points (border/via point) | Start (implicit), one point on the arc, end point | Direction implied by the via point. Fails if the three points are collinear. |
| End point plus angle | Start, end, sweep angle | Available on some platforms. |

PLCopen Part 4 `MC_MoveCircularAbsolute` / `MC_MoveCircularRelative` select among border, center, and radius modes through a `CircMode` input, with `AuxPoint`, `EndPoint`, and `PathChoice` (direction) inputs. Enumerator names and data types vary by library.

#### Sweep Angle and Direction

With start angle $\theta_0$ and end angle $\theta_1$ both measured with `atan2` relative to the center:

$$\Delta\theta_{CCW}=(\theta_1-\theta_0)\bmod 2\pi,\qquad \Delta\theta_{CW}=-\big((\theta_0-\theta_1)\bmod 2\pi\big)$$

If the result is zero and start equals end, the programmer's intent decides whether this is a zero-length move or a full circle ($2\pi$). Controllers treat it differently, so verify.

#### Radius Format: Computing the Center

For chord $c=|\mathbf{P}_1-\mathbf{P}_0|$, a solution exists only if $R\ge c/2$. The center lies on the chord's perpendicular bisector at distance $h$ from the chord midpoint $\mathbf{M}$:

$$h=\sqrt{R^2-\left(\frac{c}{2}\right)^2},\qquad \mathbf{C}=\mathbf{M}\pm h\,\hat{\mathbf{n}}$$

where $\hat{\mathbf{n}}$ is the unit normal of the chord.

**Example:** $\mathbf{P}_0=(50,0)$, $\mathbf{P}_1=(0,50)$, $R=50$. Then $c=70.71$, $\mathbf{M}=(25,25)$, $h=\sqrt{2500-1250}=35.36$, and the two candidate centers are (0, 0) and (50, 50).

- For a counterclockwise move, center (0, 0) gives a 90° sweep (the minor arc) and center (50, 50) gives a 270° sweep (the major arc).
- In G-code convention a positive `R` selects the arc of 180° or less and a negative `R` selects the larger arc. Other controllers use different conventions.

#### Three-Point Circle: Computing the Center

For points $A$, $B$, $C$:

$$D=2\big[A_x(B_y-C_y)+B_x(C_y-A_y)+C_x(A_y-B_y)\big]$$



$$C_x=\frac{(A_x^2+A_y^2)(B_y-C_y)+(B_x^2+B_y^2)(C_y-A_y)+(C_x^2+C_y^2)(A_y-B_y)}{D}$$



$$C_y=\frac{(A_x^2+A_y^2)(C_x-B_x)+(B_x^2+B_y^2)(A_x-C_x)+(C_x^2+C_y^2)(B_x-A_x)}{D}$$

(Here $C_x, C_y$ in the numerators denote the coordinates of point $C$, and the left sides give the circle center.) If $D=0$, the points are collinear and no circle exists, so the controller should report an error.

**Example:** $A=(50,0)$, $B=(0,50)$, $C=(-50,0)$ gives $D=10000$, center (0, 0), and $R=50$. The path is a counterclockwise semicircle of 180° and length $50\pi=157.08$ mm.

#### Arc Validation Logic

Controllers (and well-written PLC code) validate arcs before execution:

```mermaid
flowchart TD
    A["Arc command received"] --> B{"Mode?"}
    B -->|"Center"| C["Compute R_start and R_end from center"]
    C --> D{"Radius mismatch within tolerance?"}
    D -->|"No"| X["Reject: radius error"]
    D -->|"Yes"| G["Compute theta0, sweep, length"]
    B -->|"Radius"| E{"R >= chord / 2?"}
    E -->|"No"| X2["Reject: radius too small"]
    E -->|"Yes"| F["Compute center from sign of R and direction"]
    F --> G
    B -->|"Three points"| H{"Points collinear?"}
    H -->|"Yes"| X3["Reject: collinear points"]
    H -->|"No"| I["Compute circumcenter"]
    I --> G
    G --> J{"Sweep zero or length zero?"}
    J -->|"Yes"| K["Treat as no-op or full circle per rule"]
    J -->|"No"| L["Apply dynamic limits and queue segment"]
    K --> L
```

#### Dynamic Limits on an Arc

Because the acceleration vector of a circular move has a tangential component $a_t$ (from the speed profile) and a normal component $a_n=v^2/R$, the per-axis acceleration amplitude over the arc is:

$$a_{axis,peak}=\sqrt{a_t^2+\left(\frac{v^2}{R}\right)^2}\ \le\ a_{max,axis}$$

At constant speed ($a_t=0$) this gives the speed limit:

$$v_{max,arc}=\sqrt{a_{max,axis}\,R}$$

**Example:** $R=50$ mm and $a_{max,axis}=2000$ mm/s² on both axes.

- Constant-speed limit: $v_{max,arc}=\sqrt{2000\cdot50}=316$ mm/s.
- At $v=200$ mm/s, $a_n=200^2/50=800$ mm/s², so the tangential acceleration is limited to $\sqrt{2000^2-800^2}=1833$ mm/s².
- At 100 mm/s the arc is far from the limit: $a_n=200$ mm/s².

A smaller radius lowers the allowed speed with $\sqrt{R}$, so tight arcs limit the feedrate far more than the axis velocity limits do.

#### Worked Example: Quarter Arc

**Example:** Counterclockwise arc from (50, 0) to (0, 50), center (0, 0), $R=50$ mm, path speed $v=100$ mm/s (equal to F6000 mm/min in G-code units), $a=500$ mm/s² along the path, and $T=1$ ms.

- Length: $L=R\Delta\theta=50\cdot\pi/2=78.54$ mm.
- Angular step per cycle: $\Delta\theta=vT/R=0.1/50=0.002$ rad ($0.1146°$).
- Normal acceleration: $a_n=100^2/50=200$ mm/s², so each axis peaks at 200 mm/s² at constant speed.
- Peak axis speed: 100 mm/s (X at θ=90°, Y at θ=0°).
- Duration: acceleration distance $v^2/(2a)=10$ mm at each end, so the profile is trapezoidal and $t=L/v+v/a=0.785+0.200=0.985$ s.

**Output**

| θ (deg) | X (mm) | Y (mm) | vx (mm/s) | vy (mm/s) |
| --- | --- | --- | --- | --- |
| 0 | 50.00 | 0.00 | 0.0 | 100.0 |
| 30 | 43.30 | 25.00 | -50.0 | 86.6 |
| 45 | 35.36 | 35.36 | -70.7 | 70.7 |
| 60 | 25.00 | 43.30 | -86.6 | 50.0 |
| 90 | 0.00 | 50.00 | -100.0 | 0.0 |

(Velocities are at constant cruise speed.)

#### Helical and 3D Interpolation

**Helical interpolation** adds linear travel along the axis normal to the arc plane, proportional to the swept angle:

$$z(s)=z_0+\Delta z\,\frac{\theta(s)-\theta_0}{\Delta\theta}$$

The path length is $L=\sqrt{(R\,\Delta\theta)^2+\Delta z^2}$. Common uses are thread milling, spiral ramping into a pocket, and spiral dispensing. The programmed feedrate refers either to the arc component or to the full 3D path depending on the controller, so verify which.

**Plane selection:** G-code selects the arc plane with G17 (XY), G18 (XZ), and G19 (YZ). PLCopen-style blocks and vendor function blocks take the plane implicitly from the axis order of the positions or from an explicit plane input.

### Accuracy and Error Sources

#### Discretization (Chord) Error

Setpoints lie exactly on the ideal arc, but if the servo or drive interpolates linearly between consecutive setpoints, the actual path is a polygon whose maximum deviation (sagitta) is:

$$e_{chord}=R\left(1-\cos\frac{\Delta\theta}{2}\right)\approx\frac{(vT)^2}{8R}$$

**Example:** $v=100$ mm/s and $R=50$ mm.

- $T=1$ ms: step $=0.1$ mm, $e_{chord}\approx 0.0001^{\!}\cdot$ i.e. $0.1^2/(8\cdot50)=2.5\times10^{-5}$ mm (0.025 µm), negligible.
- $T=10$ ms: step $=1$ mm, $e_{chord}\approx 1/(400)=2.5\times10^{-3}$ mm (2.5 µm), which may matter for precision work.

#### Following Error and Contour Error

The servo loop lags the setpoint. Distinguish two quantities:

- **Following (tracking) error:** the difference between commanded and actual position on one axis.
- **Contour error:** the shortest distance from the actual position to the ideal path. This is the error that matters for part accuracy.

**Line, mismatched axes:** With a simplified model in which each axis lags with a steady-state following error $e_i=v_i/K_{v,i}$ (velocity-loop gain $K_v$ in 1/s), a line at angle $\alpha$ from the X axis has contour error:

$$\varepsilon = v\sin\alpha\cos\alpha\left(\frac{1}{K_{v,Y}}-\frac{1}{K_{v,X}}\right)$$

If the axes have matched gains, $\varepsilon=0$ and the tool lags along the path without leaving it.

**Example:** $v=100$ mm/s, $\alpha=45°$, $K_{v,X}=30$ s⁻¹, $K_{v,Y}=25$ s⁻¹. Then $\varepsilon=100\cdot0.5\cdot(0.04-0.0333)=0.333$ mm.

**Arc, matched axes:** In the same simplified first-order model, the radius shrinks by:

$$\Delta R\approx\frac{v^2}{2R\,K_v^2}$$

**Example:** $v=100$ mm/s, $R=50$ mm, $K_v=30$ s⁻¹ gives $\Delta R=10000/(2\cdot50\cdot900)=0.111$ mm. Halving the feedrate reduces the error to about 0.028 mm because the error scales with $v^2$.

These are simplified first-order models. Real servos have additional dynamics, so treat the numbers as estimates and confirm by measurement. Typical countermeasures are matched axis tuning, velocity and acceleration feed-forward, and lower feedrates on small radii. Circular test measurements (ballbar) are commonly used to expose mismatch, backlash, and reversal spikes at the quadrant points.

#### Quantization and Resolution

Setpoints are rounded to axis resolution. With position resolution $r$ the line deviation can reach about $r/2$ per axis, which is insignificant for fine encoder resolutions but visible with coarse stepper resolutions.

### Segment Transitions and Look-Ahead

#### Continuity at Junctions

| Continuity | Meaning | Consequence |
| --- | --- | --- |
| $G^0$ (position) | Segments meet at the same point | A corner is possible. Speed must drop to avoid a velocity step on the axes. |
| $G^1$ (tangent) | Same direction at the junction | Path speed can be carried through without stopping. |
| $G^2$ (curvature) | Same curvature at the junction | Normal acceleration is continuous. |

A line meeting a tangent arc is $G^1$ but not $G^2$. On a line the curvature is zero, and at the arc entry it jumps to $1/R$, so the normal acceleration steps from 0 to $v^2/R$ instantly. This produces a jerk spike and is a common vibration source. Slower speed, jerk limiting, or smoother (clothoid/spline) transitions reduce it.

#### Corner Speed (Non-Tangent Junctions)

A simple model: if the path direction changes by angle $\phi$ instantly, the velocity vector changes by $|\Delta\mathbf{v}|=2v\sin(\phi/2)$, which would require infinite acceleration. Planners therefore reduce speed. One widely used approach is the **junction deviation** model:

$$v_{junction}=\sqrt{\frac{a\,\delta\,\sin(\vartheta/2)}{1-\sin(\vartheta/2)}}$$

where $\delta$ is the permitted deviation from the sharp corner and $\vartheta$ is the interior angle between the segments ($\vartheta=\pi$ for a straight continuation, which gives no speed limit). This is one common planner formulation and not a universal standard. Other controllers use corner-distance blending, per-axis velocity-jump limits, or fixed exact-stop rules.

#### Look-Ahead

To avoid stopping at every junction, the planner evaluates several queued segments. A backward pass limits the entry speed of each segment so the machine can still decelerate in time:

$$v_i^2\le v_{i+1}^2+2\,a\,L_i$$

A forward pass then limits speed to what acceleration can reach over each segment. Short segments (such as CAD-exported polylines or finely tessellated arcs) need deep look-ahead to maintain feedrate.

#### PLCopen Buffer Modes

PLCopen Part 4 motion blocks accept a `BufferMode` that defines how a command interacts with the one currently running, and a `TransitionMode` (with `TransitionParameter`) for corner behavior.

| BufferMode | Behavior |
| --- | --- |
| Aborting | New command replaces the active one immediately. |
| Buffered | Starts after the active command finishes (velocity goes to zero between moves). |
| BlendingLow | Blends into the next move using the lower of the two velocities. |
| BlendingPrevious | Blends using the velocity of the previous move. |
| BlendingNext | Blends using the velocity of the next move. |
| BlendingHigh | Blends using the higher of the two velocities. |

Supported transition modes and exact enumerator names vary by vendor and library version.

### Pulse-Train Interpolation (Bresenham)

Controllers that drive stepper motors with step/direction pulses (or low-end positioners with pulse outputs) cannot send arbitrary position setpoints. They use integer algorithms such as the **Bresenham line algorithm** and the **midpoint circle algorithm**, which decide on each tick whether the minor axis must also step.

**Example:** Line from (0, 0) to (7, 3) in counts. The major axis is X ($\Delta_{major}=7$, $\Delta_{minor}=3$). On each X step the error accumulator adds 3, and a Y step occurs when $2\cdot err\ge7$, after which 7 is subtracted.

| X step | err after add | Y step? | err after | Position |
| --- | --- | --- | --- | --- |
| 1 | 3 | No | 3 | (1, 0) |
| 2 | 6 | Yes | -1 | (2, 1) |
| 3 | 2 | No | 2 | (3, 1) |
| 4 | 5 | Yes | -2 | (4, 2) |
| 5 | 1 | No | 1 | (5, 2) |
| 6 | 4 | Yes | -3 | (6, 3) |
| 7 | 0 | No | 0 | (7, 3) |

Every position stays within half a count of the ideal line $y=3x/7$.

```iecst
FUNCTION_BLOCK FB_BresenhamLine
VAR_INPUT
    xLoad  : BOOL;        // rising edge loads a new move
    xTick  : BOOL;        // call TRUE once per pulse period
    diDx   : DINT;        // signed X displacement in counts
    diDy   : DINT;        // signed Y displacement in counts
END_VAR
VAR_OUTPUT
    xStepX : BOOL;        // one-tick step pulse requests
    xStepY : BOOL;
    xDirX  : BOOL;        // TRUE = negative direction
    xDirY  : BOOL;
    xDone  : BOOL;
END_VAR
VAR
    diAbsX, diAbsY, diMajor, diMinor, diErr, diCount : DINT;
    xXMajor    : BOOL;
    xLoadPrev  : BOOL;
END_VAR

IF xLoad AND NOT xLoadPrev THEN
    diAbsX  := ABS(diDx);
    diAbsY  := ABS(diDy);
    xXMajor := diAbsX >= diAbsY;
    IF xXMajor THEN diMajor := diAbsX; diMinor := diAbsY;
    ELSE            diMajor := diAbsY; diMinor := diAbsX; END_IF
    xDirX  := diDx < 0;
    xDirY  := diDy < 0;
    diErr  := 0;
    diCount := 0;
    xDone  := (diMajor = 0);
END_IF
xLoadPrev := xLoad;

xStepX := FALSE;
xStepY := FALSE;
IF xTick AND NOT xDone THEN
    diErr := diErr + diMinor;
    IF xXMajor THEN xStepX := TRUE; ELSE xStepY := TRUE; END_IF
    IF 2 * diErr >= diMajor THEN
        IF xXMajor THEN xStepY := TRUE; ELSE xStepX := TRUE; END_IF
        diErr := diErr - diMajor;
    END_IF
    diCount := diCount + 1;
    IF diCount >= diMajor THEN xDone := TRUE; END_IF
END_IF
END_FUNCTION_BLOCK
```

Pulse-based interpolation has no velocity or acceleration profiling by itself. A separate ramp generator must vary the tick rate to avoid stalling steppers. For servo systems that accept cyclic position setpoints (for example cyclic synchronous position mode over a real-time fieldbus), the parametric method described earlier is used instead.

### PLCopen Coordinated Motion Blocks

| Function block | Purpose |
| --- | --- |
| `MC_AddAxisToGroup` / `MC_RemoveAxisFromGroup` | Define the axes in the group and their order. |
| `MC_GroupEnable` / `MC_GroupDisable` | Enable or disable the group. The group state machine includes disabled, standby, moving, stopping, and error-stop states. |
| `MC_MoveLinearAbsolute` / `MC_MoveLinearRelative` | Straight-line move to an absolute position or by a relative displacement. |
| `MC_MoveCircularAbsolute` / `MC_MoveCircularRelative` | Circular arc using border, center, or radius mode. |
| `MC_MoveDirectAbsolute` / `MC_MoveDirectRelative` | Move the group to a position without a defined path (independent axis profiles). |
| `MC_GroupStop` / `MC_GroupHalt` / `MC_GroupInterrupt` / `MC_GroupContinue` | Stop, halt, and pause/resume group motion. |
| `MC_GroupSetOverride` | Scale path velocity, acceleration, and jerk. |
| `MC_GroupReadActualPosition` / `MC_GroupReadError` / `MC_GroupReset` | Monitoring and error recovery. |

Common inputs for the move blocks: `AxesGroup`, `Execute`, `Position` (or `AuxPoint`/`EndPoint`), `Velocity`, `Acceleration`, `Deceleration`, `Jerk`, `CoordSystem`, `BufferMode`, `TransitionMode`, and `TransitionParameter`. Common outputs: `Done`, `Busy`, `Active`, `CommandAborted`, `Error`, `ErrorID`.

#### Example: Line, Arc, Line Path

**Example:** An XY gantry follows a slot-shaped path: a line from (0, 0) to (100, 0), a counterclockwise quarter arc with center (100, 50) and radius 50 ending at (150, 50), then a line to (150, 150). Both junctions are tangent ($G^1$). Path speed is 100 mm/s with 1000 mm/s² acceleration. The data types, enumerator names, and array conventions below are placeholders in PLCopen Part 4 style and differ between vendors.

```iecst
PROGRAM Prg_SlotPath
VAR
    grpXY     : AXES_GROUP_REF;               // axes X and Y already added to the group
    fbEnable  : MC_GroupEnable;
    fbLin1    : MC_MoveLinearAbsolute;
    fbArc     : MC_MoveCircularAbsolute;
    fbLin2    : MC_MoveLinearAbsolute;

    aP1       : ARRAY[1..3] OF LREAL := [100.0, 0.0, 0.0];
    aCenter   : ARRAY[1..3] OF LREAL := [100.0, 50.0, 0.0];
    aP2       : ARRAY[1..3] OF LREAL := [150.0, 50.0, 0.0];
    aP3       : ARRAY[1..3] OF LREAL := [150.0, 150.0, 0.0];

    xGroupEn, xStart : BOOL;
    xExecLin1, xExecArc, xExecLin2 : BOOL;
    iStep     : INT := 0;
    udiErrId  : UDINT;
END_VAR

fbEnable(AxesGroup := grpXY, Enable := xGroupEn);

fbLin1(AxesGroup := grpXY, Execute := xExecLin1, Position := aP1,
       Velocity := 100.0, Acceleration := 1000.0, Deceleration := 1000.0,
       Jerk := 20000.0, BufferMode := mcAborting);

fbArc(AxesGroup := grpXY, Execute := xExecArc,
      CircMode := MC_CircMode_Center,         // placeholder enumerator
      AuxPoint := aCenter, EndPoint := aP2,
      PathChoice := MC_Path_CCW,              // placeholder enumerator
      Velocity := 100.0, Acceleration := 1000.0, Deceleration := 1000.0,
      Jerk := 20000.0, BufferMode := mcBlendingPrevious);

fbLin2(AxesGroup := grpXY, Execute := xExecLin2, Position := aP3,
       Velocity := 100.0, Acceleration := 1000.0, Deceleration := 1000.0,
       Jerk := 20000.0, BufferMode := mcBlendingPrevious);

CASE iStep OF
    0:  // idle
        IF xStart AND fbEnable.Status THEN
            xExecLin1 := TRUE;
            iStep := 10;
        END_IF
    10: // queue the arc once the first line controls the group
        IF fbLin1.Active THEN
            xExecArc := TRUE;
            iStep := 20;
        END_IF
    20: // queue the final line once the arc command is accepted
        IF fbArc.Busy THEN
            xExecLin2 := TRUE;
            iStep := 30;
        END_IF
    30: // wait for the last segment
        IF fbLin2.Done THEN
            xExecLin1 := FALSE; xExecArc := FALSE; xExecLin2 := FALSE;
            xStart := FALSE;
            iStep := 0;
        END_IF
END_CASE

IF fbLin1.Error OR fbArc.Error OR fbLin2.Error THEN
    IF fbLin1.Error THEN udiErrId := fbLin1.ErrorID;
    ELSIF fbArc.Error THEN udiErrId := fbArc.ErrorID;
    ELSE udiErrId := fbLin2.ErrorID; END_IF
    xExecLin1 := FALSE; xExecArc := FALSE; xExecLin2 := FALSE;
    iStep := 0;                               // add fault handling and MC_GroupReset logic here
END_IF
```

**Output**

- Path length: $100+78.54+100=278.54$ mm. With blending and no stop, the expected duration is about $278.54/100+100/1000\approx2.89$ s (ignoring jerk limiting).
- At the tangent junctions the direction is continuous, so no speed reduction is required. The normal acceleration steps from 0 to $100^2/50=200$ mm/s² at arc entry and back at arc exit.
- If the commands used `mcBuffered` instead of a blending mode, the group would stop at both junctions.
- Whether the commanded `Done` of the intermediate blocks pulses, and how long `Execute` must stay TRUE, depends on the library implementation, so verify against the platform manual.

### G-Code Mapping

| Function | G-code | Notes |
| --- | --- | --- |
| Rapid positioning | G00 | Usually independent-axis motion (not a controlled straight path on every controller). |
| Linear interpolation | G01 `X Y Z F` | `F` is feedrate, commonly in mm/min (so F6000 = 100 mm/s). |
| Circular CW | G02 | Arc with `I J K` (center offset from start) or `R`. |
| Circular CCW | G03 | Same parameters. |
| Plane select | G17 / G18 / G19 | XY / XZ / YZ. |
| Absolute / incremental | G90 / G91 | Affects end point. `I J K` offsets are incremental from the start point by default. |

**Example:** The quarter arc from the earlier worked example, with feedrate 6000 mm/min:

```gcode
G17 G90
G01 X50 Y0 F6000
G03 X0 Y50 I-50 J0     ; center offset from start: (-50, 0) gives center (0, 0)
```

The equivalent radius form is `G03 X0 Y50 R50`, where the positive `R` selects the minor arc.

### Vendor Implementations

The following are commonly associated names. Availability, parameters, and behavior depend on product, firmware, and library version.

| Platform | Linear | Circular | Notes |
| --- | --- | --- | --- |
| PLCopen Part 4 (generic) | `MC_MoveLinearAbsolute` / `MC_MoveLinearRelative` | `MC_MoveCircularAbsolute` / `MC_MoveCircularRelative` | Axes group model. |
| Rockwell Logix | `MCLM` (Motion Coordinated Linear Move) | `MCCM` (Motion Coordinated Circular Move) | Operates on a coordinate system tag. |
| Siemens S7-1500T | `MC_MoveLinearAbsolute` / `MC_MoveLinearRelative` | `MC_MoveCircularAbsolute` / `MC_MoveCircularRelative` | Kinematics technology object. Check required TIA Portal and firmware versions. |
| Beckhoff TwinCAT | PLC motion blocks and NC I (G-code) | PLC motion blocks and NC I (G-code) | Requires the interpolation/NC I licenses and libraries. |
| Omron Sysmac | `MC_MoveLinear` | `MC_MoveCircular2D` | Group axes through group enable. |

### Commissioning and Troubleshooting

| Symptom | Likely causes | Actions |
| --- | --- | --- |
| Slightly oval circles | Mismatched axis gains or lag, unmatched feed-forward | Match $K_v$ and feed-forward on both axes. Verify with a circular test. |
| Radius smaller than commanded at higher speed | Following error on both axes (error grows with $v^2$) | Enable velocity/acceleration feed-forward. Lower feedrate on small radii. |
| Spikes at quadrant points | Backlash, friction reversal, encoder problems | Apply friction compensation, check mechanics and couplings. |
| Chatter or vibration at arc entry/exit | Curvature step ($G^1$ join) | Reduce speed, enable jerk limiting, insert a smoother transition. |
| Arc rejected with radius error | Center-format mismatch between start and end radii | Recompute the center or end point. Check unit conversion. |
| Path speed lower than programmed | Axis limit scaling or centripetal limit | Check $\min_i(v_{max,i}L/|\Delta_i|)$ and $\sqrt{a\,R}$. |
| Wrong arc (major instead of minor) | Sign of `R`, direction, or center choice reversed | Check direction and the `R` sign convention of the platform. |
| Machine stops at every junction | Buffered mode instead of blending, or no look-ahead | Use a blending mode, enable look-ahead, check transition settings. |
| Cuts or welds wrong length at speed | Feedrate unit confusion (mm/min versus mm/s) | Confirm units at the interface. |
| Drive faults on short segments | Setpoint discontinuities from tessellated paths | Increase look-ahead depth, merge tiny segments, apply path smoothing. |

### Safety and Reliability Considerations

- **Software limits and following-error limits:** Keep position limits, velocity limits, and following-error monitoring active during interpolated motion. A wrong center, radius, or unit can command motion beyond the working area.
- **Group failure behavior:** When one axis in a group faults, the controller must stop the whole group in a coordinated way. Stopping only one axis drags the path off geometry and can damage tooling or product. Define the stop behavior (decelerate along the path versus immediate stop) explicitly.
- **Tool and workpiece protection:** Verify arcs and lines in simulation or dry run at low override before cutting. Use plane and coordinate-system checks to prevent mixing planes.
- **Safety functions:** Safe Torque Off, Safe Stop, and Safely Limited Speed are implemented in the drive or safety controller independently of the motion program and must not depend on it.
- **Behavior may vary:** Handling of pause/resume, override at zero, and aborts during blending differs between controllers, so test these cases on the target system.

**Conclusion**

Linear interpolation spreads a displacement across all axes in proportion to their travel so they arrive together, with speed limited by whichever axis has the least headroom. Circular interpolation adds position-dependent axis velocities and a centripetal acceleration of $v^2/R$ that caps speed on small radii. In both, the controller separates geometry from the velocity profile, which allows override, look-ahead, and blending. Accuracy in practice depends less on the setpoint mathematics than on servo tuning, matched axis dynamics, interpolation cycle time, junction handling, and correct arc specification. PLCopen Part 4 blocks give a consistent structure for these commands, but data types, enumerators, units, and blending behavior need to be verified in the documentation of the specific platform.

**Related Topics**

- Axes group configuration and PLCopen group state machine
- Velocity profiles: trapezoidal, S-curve, and jerk-limited trajectories
- Spline, NURBS, and polynomial path interpolation
- Look-ahead, blending, and corner-rounding strategies
- Servo tuning, feed-forward, and contour-error compensation
- Cartesian kinematics transformations (SCARA, delta, articulated robots)
- G-code (DIN 66025 / ISO 6983) programming and CNC interpretation in PLCs
- Coordinate systems, offsets, and work-plane transformations
- Circularity testing and ballbar diagnostics
- Stepper pulse generation, ramping, and microstepping