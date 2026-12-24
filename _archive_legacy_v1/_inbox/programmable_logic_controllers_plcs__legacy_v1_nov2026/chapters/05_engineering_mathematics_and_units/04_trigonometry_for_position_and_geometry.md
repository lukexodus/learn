## Trigonometry for Position and Geometry


### Overview

Trigonometry converts between **angles** and **lengths**. A PLC program uses it whenever a sensor, actuator, or mechanism produces or consumes angular quantities (encoder angles, tilt angles, joint angles) while the process variable of interest is linear (height, reach, volume, X/Y position), or the reverse.

Typical PLC uses:

| Application | Trigonometric Need |
| --- | --- |
| Inclined conveyors and lifts | Belt length, rise, run, gravity component along the slope |
| Horizontal cylindrical tank level | Segment area using $\arccos$ |
| Crank, cam, and linkage mechanisms | Slider-crank displacement, cosine motion profiles |
| 2-axis and SCARA-type arms | Forward and inverse kinematics |
| Rotary indexing tables | Station angles, chord distances |
| Vision-guided pick-and-place | Rotating and translating coordinates between frames |
| Inclinometers and tilt sensors | Angle from accelerometer components, analog scaling |
| Solar trackers, antennas, pan/tilt heads | Aim angle from target coordinates |
| Simulation and test signal generation | Sine waves and phase-shifted signals |

**Key Points**

- PLC trigonometric instructions work in **radians**, not degrees, unless the vendor documents otherwise. Feeding degrees into them is the most common error.
- A two-argument arctangent (`ATAN2`) is needed whenever the full $360°$ range matters. The single-argument $\arctan$ only returns values in $(-90°, +90°)$.
- Inverse functions such as $\arcsin$ and $\arccos$ have limited input domains. Out-of-range inputs must be clamped or rejected.
- Floating-point precision, angle wrapping, and unit consistency should be designed explicitly, not left to chance.

---

### Fundamentals

#### Right-Triangle Definitions

For a right triangle with acute angle $\theta$:

$$\sin\theta = \frac{\text{opposite}}{\text{hypotenuse}},\quad \cos\theta = \frac{\text{adjacent}}{\text{hypotenuse}},\quad \tan\theta = \frac{\text{opposite}}{\text{adjacent}}$$

The Pythagorean relationship connects the sides:

$$c^2 = a^2 + b^2$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 260" width="520" height="260" fill="none" stroke="currentColor" stroke-width="2" font-family="sans-serif" font-size="14">
<text x="10" y="22" fill="currentColor" stroke="none" font-weight="bold">Right Triangle for Position Calculations (svg_diagram)</text>
<polygon points="60,200 300,200 300,70" />
<path d="M290 200 L290 190 L300 190" />
<path d="M100 200 A40 40 0 0 0 95.2 181.0" />
<text x="108" y="192" fill="currentColor" stroke="none">θ</text>
<text x="140" y="125" fill="currentColor" stroke="none">Hypotenuse (H)</text>
<text x="150" y="222" fill="currentColor" stroke="none">Adjacent (A) = horizontal run</text>
<text x="308" y="140" fill="currentColor" stroke="none">Opposite (O)</text>
<text x="308" y="158" fill="currentColor" stroke="none">= vertical rise</text>
<text x="340" y="60" fill="currentColor" stroke="none">sin θ = O / H</text>
<text x="340" y="80" fill="currentColor" stroke="none">cos θ = A / H</text>
<text x="340" y="100" fill="currentColor" stroke="none">tan θ = O / A</text>
</svg>

#### Unit Circle and Full-Range Angles

On a circle of radius $r$ centered at the origin, a point at angle $\theta$ measured counter-clockwise from the positive X axis has coordinates:

$$x = r\cos\theta,\qquad y = r\sin\theta$$

Sign patterns by quadrant:

| Quadrant | Angle Range | $\sin$ | $\cos$ | $\tan$ |
| --- | --- | --- | --- | --- |
| I | $0°$ to $90°$ | + | + | + |
| II | $90°$ to $180°$ | + | − | − |
| III | $180°$ to $270°$ | − | − | + |
| IV | $270°$ to $360°$ | − | + | − |

This is why $\arctan(y/x)$ alone cannot distinguish quadrant II from IV, or I from III. The ratio loses the signs of the individual components.

#### Degrees and Radians

One full revolution is $360°$ or $2\pi$ rad.

$$\theta_{rad} = \theta_{deg}\cdot\frac{\pi}{180},\qquad \theta_{deg} = \theta_{rad}\cdot\frac{180}{\pi}$$

Useful constants:

| Quantity | Value |
| --- | --- |
| $\pi$ | $3.14159265358979$ |
| $\pi/180$ | $0.0174532925$ |
| $180/\pi$ | $57.2957795$ |

Arc length and angular position relate to linear travel by:

$$s = r\,\theta_{rad}$$

This is the basis for converting rotary encoder angle to belt, rack, or pulley travel.

#### Frequently Used Identities

$$\sin^2\theta + \cos^2\theta = 1$$



$$\sin(90° - \theta) = \cos\theta$$



$$\sin(\alpha+\beta) = \sin\alpha\cos\beta + \cos\alpha\sin\beta$$



$$\cos(\alpha+\beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta$$

The sum identities are what make successive rotations (for example, two joint angles in series) combine into $\theta_1+\theta_2$.

#### Inverse Functions and Their Ranges

| Function | Input Domain | Output Range |
| --- | --- | --- |
| $\arcsin(u)$ | $-1 \le u \le 1$ | $-90°$ to $+90°$ |
| $\arccos(u)$ | $-1 \le u \le 1$ | $0°$ to $180°$ |
| $\arctan(u)$ | any real | $-90°$ to $+90°$ (exclusive) |
| $\operatorname{atan2}(y,x)$ | any $(y,x) \ne (0,0)$ | $-180°$ to $+180°$ |

---

### Trigonometric Support in PLC Languages

The IEC 61131-3 standard defines the functions `SIN`, `COS`, `TAN`, `ASIN`, `ACOS`, and `ATAN`, operating on floating-point types (`REAL`, `LREAL`) in radians. Vendor naming and extras differ:

| Platform Family | Typical Names | Notes |
| --- | --- | --- |
| IEC 61131-3 (generic, CODESYS-based runtimes) | `SIN COS TAN ASIN ACOS ATAN` | Radians; `ATAN2` availability varies by runtime or library |
| Rockwell Logix (Studio 5000) | `SIN COS TAN ASN ACS ATN`, plus `DEG` and `RAD` conversion instructions | Radians; check the instruction reference for your firmware revision for `ATAN2` |
| Siemens TIA Portal (SCL/LAD) | `SIN COS TAN ASIN ACOS ATAN` | Radians; `ATAN2` support varies by CPU family and version |

**Key Points**

- Behavior, names, and available instructions vary by vendor, CPU family, and firmware. Confirm in the specific platform's instruction reference.
- If `ATAN2` is not provided, implement it as a function (shown later).
- Integer operands usually must be converted to floating point before use, or the result may be truncated or rejected.

**Example** (Structured Text, degrees input):

```iecst
// Angle_Deg : REAL (degrees)
// Result    : REAL
Angle_Rad := Angle_Deg * 0.0174532925;
Result    := SIN(Angle_Rad);
```

**Example** (Ladder-style compute expression, platform-dependent syntax):

```text
CPT   Dest: Sin_Result   Expression: SIN(Angle_Deg * 0.0174532925)
```

---

### General Triangles

Not every geometry problem contains a right angle. Two laws handle the general case for a triangle with sides $a, b, c$ opposite angles $A, B, C$.

**Law of Sines**

$$\frac{a}{\sin A} = \frac{b}{\sin B} = \frac{c}{\sin C}$$

**Law of Cosines**

$$c^2 = a^2 + b^2 - 2ab\cos C$$

Rearranged to find an angle from three known sides (SSS case):

$$C = \arccos\left(\frac{a^2 + b^2 - c^2}{2ab}\right)$$

**Triangle Area (SAS)**

$$\text{Area} = \tfrac{1}{2}ab\sin C$$

The law of cosines is the foundation of inverse kinematics for two-link mechanisms (shown below), because the two link lengths and the target distance form a triangle.

---

### Coordinates and Vectors

#### Polar and Cartesian Conversion

$$x = r\cos\theta,\qquad y = r\sin\theta$$



$$r = \sqrt{x^2 + y^2},\qquad \theta = \operatorname{atan2}(y,\,x)$$

#### Distance Between Two Points

$$d = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}$$

#### Angle Between Two Vectors

Using the dot product:

$$\cos\varphi = \frac{\vec a\cdot\vec b}{|\vec a|\,|\vec b|},\qquad \vec a\cdot\vec b = a_x b_x + a_y b_y$$

The result of $\arccos$ here is always in $0°$ to $180°$, so it carries no direction (clockwise vs. counter-clockwise) information. For a signed angle use:

$$\varphi = \operatorname{atan2}(a_x b_y - a_y b_x,\; a_x b_x + a_y b_y)$$

#### 2D Rotation and Frame Transformation

Rotating a point $(x, y)$ about the origin by angle $\theta$ (counter-clockwise positive):

$$x' = x\cos\theta - y\sin\theta$$



$$y' = x\sin\theta + y\cos\theta$$

Converting a point from a camera or sensor frame to a machine frame, given frame rotation $\theta$ and origin offset $(T_x, T_y)$:

$$\begin{bmatrix}X_m\\Y_m\end{bmatrix} = \begin{bmatrix}\cos\theta & -\sin\theta\\ \sin\theta & \cos\theta\end{bmatrix}\begin{bmatrix}x_c\\y_c\end{bmatrix} + \begin{bmatrix}T_x\\T_y\end{bmatrix}$$

**Key Points**

- The order matters: rotate first, then translate (as above), or the offset itself gets rotated.
- Sign conventions (counter-clockwise positive, Y-up vs. Y-down for image coordinates) must be agreed with the vision or robot vendor and tested with a known reference point.

---

### Applications with Worked Examples

#### 1. Inclined Conveyor Geometry

Given a vertical rise $H$ and incline angle $\theta$:

$$L = \frac{H}{\sin\theta},\qquad \text{Run} = \frac{H}{\tan\theta} = L\cos\theta$$

The force along the slope needed to hold or lift a mass $m$ (friction coefficient $\mu$):

$$F = m g\sin\theta + \mu\,m g\cos\theta$$

**Example**: $H = 2.4\ \text{m}$, $\theta = 20°$, $m = 50\ \text{kg}$.

- $L = 2.4 / \sin 20° = 2.4 / 0.34202 \approx 7.017\ \text{m}$
- $\text{Run} = 2.4 / \tan 20° = 2.4 / 0.36397 \approx 6.594\ \text{m}$
- Gravity component along the slope: $50 \times 9.81 \times 0.34202 \approx 167.8\ \text{N}$

**Output**

```text
Belt_Length_m = 7.017
Horizontal_Run_m = 6.594
Gravity_Along_Slope_N = 167.8
```

#### 2. Horizontal Cylindrical Tank Volume

For a horizontal cylindrical tank with radius $r$, length $L$, and liquid depth $h$ (measured from the bottom, $0 \le h \le 2r$), the filled cross-sectional area is a circular segment:

$$A = r^2\arccos\!\left(\frac{r-h}{r}\right) - (r-h)\sqrt{2rh - h^2}$$



$$V = A\cdot L$$

Sanity checks: at $h = r$ the area equals $\pi r^2/2$ (half full), and at $h = 2r$ it equals $\pi r^2$ (full).

**Example**: $r = 0.5\ \text{m}$, $L = 3\ \text{m}$, $h = 0.3\ \text{m}$.

- $(r-h)/r = 0.4$, so $\arccos(0.4) = 1.1593\ \text{rad}$
- $r^2 \cdot 1.1593 = 0.28982$
- $(r-h)\sqrt{2rh - h^2} = 0.2 \times \sqrt{0.21} = 0.2 \times 0.45826 = 0.09165$
- $A = 0.28982 - 0.09165 = 0.19817\ \text{m}^2$
- $V = 0.19817 \times 3 = 0.5945\ \text{m}^3 \approx 594.5\ \text{L}$

**Output**

```text
Segment_Area_m2 = 0.1982
Volume_m3       = 0.5945
Volume_L        = 594.5
```

Structured Text implementation:

```iecst
// R, L, H : REAL (meters)
// Clamp depth to physical limits
IF H < 0.0 THEN H := 0.0; END_IF;
IF H > 2.0 * R THEN H := 2.0 * R; END_IF;

U := (R - H) / R;                       // always within [-1, 1] after the clamp
IF U > 1.0 THEN U := 1.0; END_IF;
IF U < -1.0 THEN U := -1.0; END_IF;

Area := R*R*ACOS(U) - (R - H) * SQRT(MAX(2.0*R*H - H*H, 0.0));
Vol  := Area * L;
```

The `MAX(..., 0.0)` guard prevents a negative radicand caused by floating-point rounding near $h = 0$ or $h = 2r$.

#### 3. Slider-Crank (Rotary to Linear)

For a crank of radius $r$, connecting rod length $l$, and crank angle $\theta$ measured from the line of stroke (no offset), the piston pin distance from the crank center is:

$$x = r\cos\theta + \sqrt{l^2 - r^2\sin^2\theta}$$

The stroke length is $2r$. This applies to crank presses, reciprocating feeders, and some packaging mechanisms where an encoder on the crank shaft is used to infer slide position.

**Example**: $r = 50\ \text{mm}$, $l = 200\ \text{mm}$, $\theta = 60°$.

- $r\cos\theta = 25.0$
- $r^2\sin^2\theta = 2500 \times 0.75 = 1875$
- $\sqrt{40000 - 1875} = \sqrt{38125} \approx 195.26$
- $x \approx 220.26\ \text{mm}$

#### 4. Two-Link Planar Arm Kinematics

Let link lengths be $l_1, l_2$, with joint angles $\theta_1$ (base, relative to the X axis) and $\theta_2$ (elbow, relative to link 1).

**Forward kinematics** (angles to tip position):

$$x = l_1\cos\theta_1 + l_2\cos(\theta_1 + \theta_2)$$



$$y = l_1\sin\theta_1 + l_2\sin(\theta_1 + \theta_2)$$

**Inverse kinematics** (tip position to angles), from the law of cosines:

$$D = \frac{x^2 + y^2 - l_1^2 - l_2^2}{2\,l_1 l_2}$$



$$\theta_2 = \pm\arccos D$$



$$\theta_1 = \operatorname{atan2}(y,x) - \operatorname{atan2}\big(l_2\sin\theta_2,\; l_1 + l_2\cos\theta_2\big)$$

The target is reachable only if $|D| \le 1$, equivalently $|l_1 - l_2| \le \sqrt{x^2+y^2} \le l_1 + l_2$. The $\pm$ sign selects between the two mirror-image elbow configurations.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 260" width="520" height="260" fill="none" stroke="currentColor" stroke-width="2" font-family="sans-serif" font-size="14">
<text x="10" y="22" fill="currentColor" stroke="none" font-weight="bold">Two-Link Planar Arm Geometry (svg_diagram)</text>
<line x1="40" y1="220" x2="260" y2="220" stroke-width="1" />
<line x1="80" y1="230" x2="80" y2="40" stroke-width="1" />
<line x1="80" y1="220" x2="171.9" y2="142.9" stroke-width="4" />
<line x1="171.9" y1="142.9" x2="195.2" y2="56.0" stroke-width="4" />
<line x1="171.9" y1="142.9" x2="210.2" y2="110.8" stroke-dasharray="4 4" stroke-width="1" />
<line x1="195.2" y1="56.0" x2="195.2" y2="220" stroke-dasharray="4 4" stroke-width="1" />
<circle cx="80" cy="220" r="5" fill="currentColor" />
<circle cx="171.9" cy="142.9" r="5" fill="currentColor" />
<circle cx="195.2" cy="56.0" r="5" fill="currentColor" />
<path d="M110 220 A30 30 0 0 0 103.0 200.7" stroke-width="1.5" />
<path d="M191.1 126.8 A25 25 0 0 0 178.4 118.8" stroke-width="1.5" />
<text x="115" y="212" fill="currentColor" stroke="none">θ1</text>
<text x="196" y="128" fill="currentColor" stroke="none">θ2</text>
<text x="108" y="168" fill="currentColor" stroke="none">l1</text>
<text x="150" y="95" fill="currentColor" stroke="none">l2</text>
<text x="203" y="52" fill="currentColor" stroke="none">Tip (x, y)</text>
<text x="200" y="145" fill="currentColor" stroke="none">y</text>
<text x="130" y="238" fill="currentColor" stroke="none">x</text>
<text x="300" y="80" fill="currentColor" stroke="none">x = l1·cos θ1 + l2·cos(θ1+θ2)</text>
<text x="300" y="104" fill="currentColor" stroke="none">y = l1·sin θ1 + l2·sin(θ1+θ2)</text>
</svg>

**Example**: $l_1 = 0.4\ \text{m}$, $l_2 = 0.3\ \text{m}$, target $(0.5,\ 0.2)\ \text{m}$.

- $x^2 + y^2 = 0.29$
- $D = (0.29 - 0.16 - 0.09)/(2 \times 0.4 \times 0.3) = 0.04/0.24 = 0.1667$
- $\theta_2 = \arccos(0.1667) \approx 80.41°$
- $\theta_1 = \operatorname{atan2}(0.2, 0.5) - \operatorname{atan2}(0.3\sin 80.41°,\ 0.4 + 0.3\cos 80.41°) \approx 21.80° - 33.32° = -11.52°$

Verification by forward kinematics gives $x \approx 0.500$ and $y \approx 0.200$.

**Output**

```text
Reachable = TRUE
Theta1_deg = -11.52
Theta2_deg = 80.41
```

Structured Text implementation (avoids `ACOS` by working with $\sin\theta_2$ directly, using the `ATAN2_SAFE` function defined later):

```iecst
R2 := X*X + Y*Y;
D  := (R2 - L1*L1 - L2*L2) / (2.0 * L1 * L2);

IF (D > 1.0) OR (D < -1.0) THEN
    Reachable := FALSE;                 // target outside the work envelope
ELSE
    Reachable := TRUE;
    S := SQRT(1.0 - D*D);               // |sin(theta2)|
    IF NOT BendPositive THEN S := -S; END_IF;   // selects the elbow configuration

    Theta2 := ATAN2_SAFE(S, D);
    Theta1 := ATAN2_SAFE(Y, X) - ATAN2_SAFE(L2 * S, L1 + L2 * D);
    // Theta1, Theta2 in radians; convert with * 57.2957795 for degrees
END_IF;
```

#### 5. Tilt Angle from Sensor Signals

A static accelerometer measures gravity components. For a two-axis tilt measurement (horizontal component $a_x$, vertical component $a_z$):

$$\theta_{tilt} = \operatorname{atan2}(a_x,\ a_z)$$

For an analog inclinometer with a 4–20 mA output spanning $\theta_{min}$ to $\theta_{max}$:

$$\theta = \theta_{min} + \frac{I - 4}{16}\,(\theta_{max} - \theta_{min})$$

**Example**: A $\pm 30°$ inclinometer reads $14\ \text{mA}$:

- $\theta = -30 + \frac{10}{16}(60) = +7.5°$

Following scaling, the angle can be converted to a height difference across a baseline $B$ with $\Delta h = B\tan\theta$ or $\Delta h = B\sin\theta$, depending on whether $B$ is the horizontal or the along-slope dimension.

#### 6. Encoder Counts to Angle and Linear Travel

For an incremental encoder with $PPR$ pulses per revolution read in x4 quadrature mode, and a gearbox with ratio $i$ (motor revolutions per output revolution):

$$\theta_{out}[°] = \frac{N_{counts}}{4\cdot PPR\cdot i}\times 360$$

For a pulley or pinion of radius $r$ on the output shaft:

$$s = r\cdot\theta_{out,rad}$$

**Example**: $PPR = 1024$, $i = 10$, $N_{counts} = 20480$, $r = 40\ \text{mm}$.

- Counts per output revolution: $4 \times 1024 \times 10 = 40960$
- $\theta_{out} = 20480/40960 \times 360 = 180°$
- $s = 40 \times \pi = 125.66\ \text{mm}$

#### 7. Rotary Indexing Table

For a rotary table with $N$ equally spaced stations and radius $R$ to the station centers:

$$\theta_i = \frac{360°\,i}{N},\qquad c = 2R\sin\!\left(\frac{\pi}{N}\right)$$

Here $\theta_i$ is the angular position of station $i$ and $c$ is the straight-line (chord) distance between adjacent stations.

**Example**: $N = 6$, $R = 300\ \text{mm}$:

- Stations at $0°, 60°, 120°, 180°, 240°, 300°$
- $c = 2 \times 300 \times \sin 30° = 300\ \text{mm}$

#### 8. Cosine Motion Profile

A smooth point-to-point move of distance $h$ over time $T$ using a half-cosine profile:

$$s(t) = \frac{h}{2}\left(1 - \cos\frac{\pi t}{T}\right),\qquad 0 \le t \le T$$

Velocity and acceleration follow by differentiation:

$$v(t) = \frac{\pi h}{2T}\sin\frac{\pi t}{T},\qquad a(t) = \frac{\pi^2 h}{2T^2}\cos\frac{\pi t}{T}$$

Peak velocity is $\frac{\pi h}{2T}$, about $1.57\times$ the average velocity. Velocity is zero at both ends, but acceleration is not, so the profile still has an acceleration step at the start and end.

**Example**: $h = 100\ \text{mm}$, $T = 2\ \text{s}$, at $t = 0.5\ \text{s}$:

- $s = 50(1 - \cos 45°) = 50 \times 0.2929 = 14.64\ \text{mm}$
- $v = \frac{\pi \times 100}{4}\sin 45° = 78.54 \times 0.7071 = 55.54\ \text{mm/s}$

#### 9. Crane Boom Reach and Height

For a boom of length $L$ at elevation angle $\theta$ above horizontal, with pivot height $h_0$:

$$\text{Reach} = L\cos\theta,\qquad \text{Tip height} = h_0 + L\sin\theta$$

**Example**: $L = 20\ \text{m}$, $\theta = 55°$, $h_0 = 3\ \text{m}$:

- Reach $= 20 \times 0.5736 = 11.47\ \text{m}$
- Tip height $= 3 + 20 \times 0.8192 = 19.38\ \text{m}$

A load-moment or reach-limit interlock can compute reach from the measured boom angle and compare it with a load chart.

#### 10. Sine Wave and Phase-Shift Signal Generation

A sampled sinusoid for simulation, test injection, or oscillating motion:

$$y(t) = A\sin(2\pi f t + \phi)$$

In a cyclic task with scan period $\Delta t$, a phase accumulator avoids growing arguments:

$$\varphi_{k+1} = \varphi_k + 2\pi f\,\Delta t \pmod{2\pi}$$

Three-phase reference signals use phase offsets of $0$, $-120°$, and $+120°$ ($\mp 2\pi/3$ rad). Power factor relates to the phase angle between voltage and current by $PF = \cos\phi$ for sinusoidal waveforms.

```iecst
// Called once per scan with a fixed task period Dt_s (seconds)
Phase := Phase + TWO_PI * Freq_Hz * Dt_s;
IF Phase >= TWO_PI THEN Phase := Phase - TWO_PI; END_IF;
Signal := Amp * SIN(Phase);
```

---

### Reusable Function Library (Structured Text)

#### Degree/Radian Conversion

```iecst
FUNCTION DEG_TO_RAD : REAL
VAR_INPUT
    Deg : REAL;
END_VAR
    DEG_TO_RAD := Deg * 0.0174532925;
END_FUNCTION

FUNCTION RAD_TO_DEG : REAL
VAR_INPUT
    Rad : REAL;
END_VAR
    RAD_TO_DEG := Rad * 57.2957795;
END_FUNCTION
```

#### Domain-Safe Inverse Sine/Cosine Argument

```iecst
FUNCTION CLAMP_UNIT : REAL
VAR_INPUT
    U : REAL;
END_VAR
    IF U > 1.0 THEN
        CLAMP_UNIT := 1.0;
    ELSIF U < -1.0 THEN
        CLAMP_UNIT := -1.0;
    ELSE
        CLAMP_UNIT := U;
    END_IF;
END_FUNCTION
```

Clamping hides genuine range errors if used carelessly. Where a value outside $[-1, 1]$ indicates a real fault (a kinematic target outside reach, for example), flag it as an error instead of clamping. Clamp only when the excursion is known to be rounding noise.

#### Quadrant-Correct Arctangent

```iecst
FUNCTION ATAN2_SAFE : REAL
VAR_INPUT
    Y : REAL;
    X : REAL;
END_VAR
VAR_CONSTANT
    PI  : REAL := 3.14159265;
    EPS : REAL := 1.0E-9;
END_VAR

IF (ABS(X) < EPS) AND (ABS(Y) < EPS) THEN
    ATAN2_SAFE := 0.0;                        // undefined; return a defined value
ELSIF ABS(X) < EPS THEN
    IF Y > 0.0 THEN
        ATAN2_SAFE := PI / 2.0;
    ELSE
        ATAN2_SAFE := -PI / 2.0;
    END_IF;
ELSIF X > 0.0 THEN
    ATAN2_SAFE := ATAN(Y / X);
ELSIF Y >= 0.0 THEN
    ATAN2_SAFE := ATAN(Y / X) + PI;
ELSE
    ATAN2_SAFE := ATAN(Y / X) - PI;
END_IF;
END_FUNCTION
```

#### Angle Wrapping

```iecst
// Wrap to [0, 360)
FUNCTION WRAP_360 : REAL
VAR_INPUT
    Angle : REAL;
END_VAR
VAR
    N : DINT;
    R : REAL;
END_VAR
    N := TRUNC(Angle / 360.0);
    R := Angle - 360.0 * DINT_TO_REAL(N);
    IF R < 0.0 THEN R := R + 360.0; END_IF;
    IF R >= 360.0 THEN R := R - 360.0; END_IF;   // guards float rounding edge case
    WRAP_360 := R;
END_FUNCTION

// Shortest signed difference Target - Actual, result in (-180, +180]
FUNCTION ANGLE_DIFF : REAL
VAR_INPUT
    Target : REAL;
    Actual : REAL;
END_VAR
VAR
    D : REAL;
END_VAR
    D := WRAP_360(Target - Actual);
    IF D > 180.0 THEN D := D - 360.0; END_IF;
    ANGLE_DIFF := D;
END_FUNCTION
```

`ANGLE_DIFF` is the correct way to compute the position error of a continuously rotating axis. A naive subtraction would command a nearly full revolution when moving from $359°$ to $1°$ instead of the correct $+2°$.

#### Safe Vector Magnitude

```iecst
FUNCTION HYPOT2 : REAL
VAR_INPUT
    X : REAL;
    Y : REAL;
END_VAR
    HYPOT2 := SQRT(X*X + Y*Y);
END_FUNCTION
```

---

### Calculation Workflow

```mermaid
flowchart TD
    A["Read raw input: analog value or encoder counts"] --> B["Scale to engineering units: degrees, mm"]
    B --> C["Convert degrees to radians"]
    C --> D{"Inverse function used?"}
    D -- "Yes" --> E["Validate domain: -1 to 1 for ASIN/ACOS, nonzero for ATAN2"]
    D -- "No" --> F["Compute SIN / COS / TAN"]
    E -- "Valid" --> F
    E -- "Invalid" --> X["Set fault flag and hold last good value"]
    F --> G["Apply geometry formula: position, length, volume"]
    G --> H["Convert radians back to degrees if needed"]
    H --> I["Wrap or limit angle: 0-360 or -180 to 180"]
    I --> J["Check range and reachability limits"]
    J --> K["Write result to output or motion command"]
```

---

### Numerical and Real-Time Considerations

**Floating-Point Precision**

- `REAL` (32-bit) carries about 7 significant decimal digits. An accumulated angle near $100{,}000°$ has a resolution of only about $0.0078°$ in a 32-bit float. Wrap angles into $[0°, 360°)$ before trig evaluation, or use `LREAL` for accumulated quantities.
- Subtracting nearly equal large numbers (for example, in $r^2\sin^2\theta$ against $l^2$ in the slider-crank formula) loses significant digits. Use `LREAL` where precision matters.

**Singularities and Sensitivity**

- $\tan\theta$ approaches infinity near $\pm 90°$. Avoid computing $\tan$ near those angles, or use $\sin/\cos$ with a check on the denominator.
- $\arccos$ and $\arcsin$ have very high sensitivity near $\pm 1$, so small input errors produce large angle errors. At full arm extension in the two-link arm ($|D| \to 1$), the joint angle becomes ill-conditioned (a kinematic singularity).
- Division by a value that can be zero (`Y/X` in $\arctan$) must be guarded.

**Small-Angle Approximations**

For small angles in radians: $\sin\theta \approx \theta$, $\tan\theta \approx \theta$, $\cos\theta \approx 1 - \theta^2/2$. The relative error of $\sin\theta \approx \theta$ reaches about 1% near $14°$, and for $\tan\theta \approx \theta$ about 1% near $10°$. Such approximations can reduce computation on slow, low-cost controllers but should be justified against accuracy requirements.

**Execution Time**

- Trigonometric functions on floating-point hardware are slower than basic arithmetic. [Inference] On CPUs without floating-point hardware, the cost may be significant. Timing varies by CPU model and should be measured on the target controller.
- Compute trig results only when inputs change, or in a slower periodic task, rather than every fast scan when the inputs are slow-changing (for example, a tank level).
- For fast cyclic tasks, a pre-computed sine lookup table with linear interpolation is a common alternative to direct evaluation. [Inference] Whether it is faster than the native instruction depends on the platform.

**Units Discipline**

- Name variables with their units (`Angle_Deg`, `Angle_Rad`, `Reach_mm`).
- Convert once at the boundary of the calculation, not repeatedly inside it.
- Keep every length in the same unit across a formula (do not mix mm and m).

---

### Verification and Test Vectors

Check each geometry routine against known values before commissioning:

| Input | Expected Result |
| --- | --- |
| $\sin 30°$ | $0.5$ |
| $\cos 60°$ | $0.5$ |
| $\tan 45°$ | $1.0$ |
| $\arcsin 0.5$ | $30°$ ($0.5236$ rad) |
| $\operatorname{atan2}(1, 1)$ | $45°$ ($0.7854$ rad) |
| $\operatorname{atan2}(1, -1)$ | $135°$ ($2.3562$ rad) |
| $\operatorname{atan2}(-1, -1)$ | $-135°$ ($-2.3562$ rad) |
| $\operatorname{atan2}(-1, 1)$ | $-45°$ ($-0.7854$ rad) |
| `WRAP_360(-10)` | $350°$ |
| `ANGLE_DIFF(1, 359)` | $+2°$ |

Recommended additional checks:

- Evaluate boundary inputs (0°, 90°, 180°, 270°, 360°) for each function.
- Cross-check inverse kinematics by running the result back through forward kinematics.
- Test the tank volume at $h = 0$, $h = r$, and $h = 2r$ (expected: $0$, half, and full volume).
- Compare PLC results with a spreadsheet or script on random test inputs.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Passing degrees to a radian-based instruction | Wrong results, often looking plausible | Convert with $\pi/180$ at the boundary; name variables with units |
| Using $\arctan(y/x)$ for full-circle angles | Wrong quadrant, sign flips | Use `ATAN2` or the safe function above |
| Integer division (`Y/X` with `INT`/`DINT`) | Truncated ratio, large angle error | Convert operands to `REAL` before dividing |
| $\arccos$/$\arcsin$ argument slightly outside $[-1, 1]$ | Fault or `NaN`/invalid result | Validate; clamp only for rounding noise |
| Subtracting angles directly on a rotary axis | Full-revolution move at the $0°/360°$ seam | Use `ANGLE_DIFF` |
| Mixing mm and m | Order-of-magnitude errors | Standardize units per routine |
| Ignoring sign conventions (CW vs. CCW, Y-up vs. Y-down) | Mirrored or rotated motion | Verify with a known reference point at commissioning |
| Single-precision accumulation of large angles | Lost resolution | Wrap angles or use `LREAL` |
| Neglecting the two inverse kinematics solutions | Arm flips to the wrong elbow configuration | Select and latch the configuration explicitly |

---

**Conclusion**

Trigonometry in a PLC programme is a set of conversions between angular and linear quantities, wrapped in careful handling of units, quadrants, domains, and numeric precision. The most reliable implementations convert units at the edges, use `ATAN2` for angles, guard every inverse function and division, wrap rotary angles, and verify against known test vectors. Specific instruction names and behaviors differ across platforms, so confirm them in the controller's documentation.

**Related Topics**

- Floating-point representation and precision in PLCs (`REAL` vs. `LREAL`)
- Analog signal scaling and engineering unit conversion
- Linear interpolation and lookup tables
- Coordinate systems and homogeneous transformations (2D/3D)
- Forward and inverse kinematics for SCARA, delta, and articulated robots
- Motion profiles: trapezoidal, S-curve, and polynomial cam profiles
- Electronic cams and gearing for rotary-to-linear conversion
- Encoder interfaces, resolution, and gear ratio calculations
- Phasor and AC power calculations
- PID control of position and angle loops
- Vision-guided motion and camera-to-robot calibration