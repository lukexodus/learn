## Trigonometric, Exponential, and Square Root Functions


Trigonometric, exponential, logarithmic, and square root functions are the PLC's advanced math instructions. They operate on floating-point values (REAL or LREAL) and are used for geometry and motion calculations (angles, positions, vector components), process calculations (flow from differential pressure, heat transfer, decay and growth curves), signal conditioning (linearization, RMS values, dB conversion), and engineering formulas that cannot be reduced to addition, subtraction, multiplication, and division alone.

> Instruction names, operand order, supported data types, angle units, error handling, and status-flag behavior differ by vendor, controller family, and firmware version. Confirm details against the manufacturer's instruction reference for your exact platform.

---

### Learning Progression

We need to build this topic in order, because each layer depends on the previous one:

1. **REAL (floating-point) data types and precision**, because these functions return approximate real-number results and are defined on REAL values.
2. **Angles: degrees versus radians**, because nearly every trigonometric instruction expects radians, while field data and HMIs use degrees.
3. **The right-triangle and unit-circle definitions** of sine, cosine, and tangent.
4. **Inverse trigonometric functions** and the quadrant problem (ATAN versus ATAN2).
5. **Square root**, the simplest non-linear function and the most common in practice.
6. **Exponentials and the natural number $e$**, then **logarithms** as their inverse.
7. **General powers** $x^y$, built from exponentials and logarithms.
8. **Domain, range, and fault handling**, because each function is undefined for some inputs.
9. **Practical applications and pitfalls.**

---

### Prerequisites

#### Prerequisite 1: REAL Data Types and Precision

A 32-bit **REAL** follows IEEE 754 single precision: 1 sign bit, 8 exponent bits, and 23 fraction bits, giving about 7 significant decimal digits. A 64-bit **LREAL** follows IEEE 754 double precision and gives about 15 to 16 significant digits.

| Type | Size | Approx. significant digits | Approx. magnitude range |
| --- | --- | --- | --- |
| REAL | 32 bits | 7 | $\pm 1.18 \times 10^{-38}$ to $\pm 3.40 \times 10^{38}$ |
| LREAL | 64 bits | 15 to 16 | $\pm 2.23 \times 10^{-308}$ to $\pm 1.80 \times 10^{308}$ |

Floating-point results are **approximate**. Two mathematically equal results can differ in the last digit, so comparing a REAL result with `=` is unreliable. Compare using a tolerance:

$$|a - b| < \varepsilon$$

Special REAL values:

| Value | Cause (examples) |
| --- | --- |
| **NaN** (not a number) | $\sqrt{-1}$, $\ln(-1)$, $0.0 / 0.0$ |
| **+Infinity / −Infinity** | $1.0 / 0.0$, overflow of $e^{x}$ for large $x$ |

#### Prerequisite 2: Angle Units

Angles are measured in **degrees** (a full circle is 360) or **radians** (a full circle is $2\pi$). Trigonometric instructions on nearly all PLC platforms use **radians**.

$$\text{rad} = \text{deg} \times \frac{\pi}{180}, \qquad \text{deg} = \text{rad} \times \frac{180}{\pi}$$

with $\pi \approx 3.14159265$.

| Degrees | Radians (exact) | Radians (decimal) |
| --- | --- | --- |
| 0 | $0$ | 0.0000 |
| 30 | $\pi/6$ | 0.5236 |
| 45 | $\pi/4$ | 0.7854 |
| 60 | $\pi/3$ | 1.0472 |
| 90 | $\pi/2$ | 1.5708 |
| 180 | $\pi$ | 3.1416 |
| 270 | $3\pi/2$ | 4.7124 |
| 360 | $2\pi$ | 6.2832 |

**Conversion constants for programs:**

$$\frac{\pi}{180} = 0.017453293, \qquad \frac{180}{\pi} = 57.29577951$$

Some platforms (for example Rockwell Logix with the `SIN`, `COS`, `TAN` instructions) accept radians only, while others provide degree-based options. [Unverified] Angle units for each instruction vary by platform and by controller family; verify in the instruction reference.

#### Prerequisite 3: Right-Triangle Definitions

For a right triangle with an acute angle $\theta$, hypotenuse $h$, side opposite $\theta$ of length $o$, and side adjacent to $\theta$ of length $a$:

$$\sin\theta = \frac{o}{h}, \qquad \cos\theta = \frac{a}{h}, \qquad \tan\theta = \frac{o}{a}$$

**Concrete example.** A ramp rises 3 m over a horizontal run of 4 m. The hypotenuse is $\sqrt{3^2 + 4^2} = 5$ m, so $\sin\theta = 3/5 = 0.6$, $\cos\theta = 4/5 = 0.8$, and $\tan\theta = 3/4 = 0.75$.

#### Prerequisite 4: The Unit Circle (Beyond 90 Degrees)

For any angle $\theta$, a point on a circle of radius $r$ centered at the origin has coordinates:

$$x = r\cos\theta, \qquad y = r\sin\theta$$

This extends sine and cosine to all angles, including negative angles and angles above 90 degrees, and it is the basis of vector decomposition.

| Quadrant | Angle range | $\sin$ | $\cos$ | $\tan$ |
| --- | --- | --- | --- | --- |
| I | 0° to 90° | + | + | + |
| II | 90° to 180° | + | − | − |
| III | 180° to 270° | − | − | + |
| IV | 270° to 360° | − | + | − |

Both $\sin$ and $\cos$ are **periodic** with period $2\pi$ and always lie between −1 and +1. $\tan$ has period $\pi$ and is undefined at $\pm 90°$.

#### Prerequisite 5: Exponent Notation

$x^n$ means repeated multiplication. $x^{1/2} = \sqrt{x}$, $x^{-n} = 1 / x^n$, and $x^0 = 1$. The constant $e \approx 2.718281828$ is the base of natural exponentials and logarithms.

**Checkpoint 1.** Before continuing, confirm you can answer:

- Convert 120° to radians. *($120 \times \pi / 180 = 2\pi/3 \approx 2.0944$)*
- What is $\sin 90°$, and what is $\cos 0°$? *(Both equal 1.)*
- Why should `a = b` not be used to compare two REAL results? *(Floating-point results are approximate and can differ in the last digits.)*

---

### Core Concepts

#### Overview of the Function Families

| Family | Functions | Typical PLC use |
| --- | --- | --- |
| Trigonometric | SIN, COS, TAN | Coordinates, vector components, cams, AC waveform generation |
| Inverse trigonometric | ASIN, ACOS, ATAN, ATAN2 | Angle from sensor ratios, direction from two components |
| Square root | SQRT | Flow from differential pressure, RMS, distance, Pythagorean sum |
| Exponential | EXP, EXPT (power) | Growth and decay, heat-up curves, filters, dB inverse |
| Logarithmic | LN, LOG (base 10) | Decay time, dB, pH, thermistor linearization |

#### Function Summary Table

| Function | Meaning | Domain (valid input) | Range (result) |
| --- | --- | --- | --- |
| $\sin x$ | Sine | all real $x$ | $[-1, 1]$ |
| $\cos x$ | Cosine | all real $x$ | $[-1, 1]$ |
| $\tan x$ | Tangent | $x \ne \pi/2 + k\pi$ | all real |
| $\arcsin x$ | Inverse sine | $[-1, 1]$ | $[-\pi/2, \pi/2]$ |
| $\arccos x$ | Inverse cosine | $[-1, 1]$ | $[0, \pi]$ |
| $\arctan x$ | Inverse tangent | all real | $(-\pi/2, \pi/2)$ |
| $\text{atan2}(y, x)$ | Four-quadrant inverse tangent | $(x, y) \ne (0, 0)$ | $(-\pi, \pi]$ |
| $\sqrt{x}$ | Square root | $x \ge 0$ | $[0, \infty)$ |
| $e^{x}$ | Natural exponential | all real $x$ | $(0, \infty)$ |
| $\ln x$ | Natural logarithm | $x > 0$ | all real |
| $\log_{10} x$ | Common logarithm | $x > 0$ | all real |
| $x^{y}$ | Power | depends on $x$ and $y$ (see below) | varies |

(svg_diagram) — the raw SVG below renders natively in Markdown environments such as Obsidian.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="sans-serif" font-size="13">
<title>Unit Circle and Triangle Relationships for Sine, Cosine, and Tangent (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Unit Circle and Triangle Relationships for Sine, Cosine, and Tangent (svg_diagram)</text>
<line x1="60" y1="230" x2="400" y2="230" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr5)" />
<line x1="230" y1="390" x2="230" y2="50" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr5)" />
<circle cx="230" cy="230" r="150" fill="none" stroke="#1e3a8a" stroke-width="2" />
<line x1="230" y1="230" x2="336" y2="124" stroke="#b45309" stroke-width="2.5" />
<line x1="336" y1="124" x2="336" y2="230" stroke="#15803d" stroke-width="2.5" />
<line x1="230" y1="230" x2="336" y2="230" stroke="#b91c1c" stroke-width="2.5" />
<path d="M 270 230 A 40 40 0 0 0 258 202" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="275" y="218" fill="currentColor">θ</text>
<text x="300" y="168" fill="#b45309">r = 1</text>
<text x="345" y="182" fill="#15803d">sin θ</text>
<text x="270" y="248" fill="#b91c1c">cos θ</text>
<text x="395" y="250" fill="currentColor">x</text>
<text x="238" y="58" fill="currentColor">y</text>
<text x="338" y="116" fill="currentColor">(cos θ, sin θ)</text>
<text x="440" y="80" font-weight="bold" fill="currentColor">Key identities</text>
<text x="440" y="110" fill="currentColor">sin² θ + cos² θ = 1</text>
<text x="440" y="136" fill="currentColor">tan θ = sin θ / cos θ</text>
<text x="440" y="162" fill="currentColor">x = r cos θ, y = r sin θ</text>
<text x="440" y="188" fill="currentColor">r = √(x² + y²)</text>
<text x="440" y="214" fill="currentColor">θ = atan2(y, x)</text>
<text x="440" y="260" font-weight="bold" fill="currentColor">Platform note</text>
<text x="440" y="286" fill="currentColor">PLC trig instructions use</text>
<text x="440" y="306" fill="currentColor">radians on most platforms.</text>
<text x="440" y="332" fill="currentColor">Convert degrees first:</text>
<text x="440" y="352" fill="currentColor">rad = deg × π / 180</text>
</svg>

---

### Trigonometric Functions: SIN, COS, TAN

#### Behavior

Each takes an angle in radians (typical) and returns a REAL result.

**Worked example.** Compute $\sin$, $\cos$, and $\tan$ of 30°.

1. Convert: $30 \times \pi / 180 = 0.5235988$ rad.
2. $\sin(0.5235988) = 0.5$
3. $\cos(0.5235988) = 0.8660254$
4. $\tan(0.5235988) = 0.5773503$

| Angle | $\sin$ | $\cos$ | $\tan$ |
| --- | --- | --- | --- |
| 0° | 0 | 1 | 0 |
| 30° | 0.5 | 0.8660 | 0.5774 |
| 45° | 0.7071 | 0.7071 | 1 |
| 60° | 0.8660 | 0.5 | 1.7321 |
| 90° | 1 | 0 | undefined |
| 180° | 0 | −1 | 0 |

> At 90° and 180°, the computed REAL results may show tiny non-zero values such as $6.1 \times 10^{-17}$ for $\cos(90°)$, because $\pi/2$ cannot be represented exactly. Never test the trig result against exactly 0; use a tolerance.

#### Syntax by Platform

| Platform | Instructions | Operands (typical) | Angle unit |
| --- | --- | --- | --- |
| Rockwell Logix | `SIN`, `COS`, `TAN`, `ASN`, `ACS`, `ATN` | Source, Dest | Radians |
| Rockwell Logix | `CPT` expression with `SIN()`, `COS()`, `TAN()`, `ASN()`, `ACS()`, `ATN()` | Expression | Radians |
| Rockwell SLC 500 / PLC-5 | `SIN`, `COS`, `TAN`, `ASN`, `ACS`, `ATN` (SLC 5/03 and later; PLC-5 via `CPT`) | Source, Dest | Radians (family dependent) |
| Siemens TIA Portal | `SIN`, `COS`, `TAN`, `ASIN`, `ACOS`, `ATAN` | IN, OUT (REAL or LREAL) | Radians |
| Siemens STL (legacy) | `SIN`, `COS`, `TAN`, `ASIN`, `ACOS`, `ATAN` | Accumulator-based (REAL) | Radians |
| Mitsubishi | `SIN`, `COS`, `TAN`, `ASIN`, `ACOS`, `ATAN` (and `SIND`, `COSD` on some families) | S, D | Radians, and degrees for the `D`-suffixed forms on some families |
| Omron | `SIN`, `COS`, `TAN`, `ASIN`, `ACOS`, `ATAN` | S, R | Radians (floating-point forms such as `SIN` operate on single-precision) |
| IEC 61131-3 / CODESYS | `SIN`, `COS`, `TAN`, `ASIN`, `ACOS`, `ATAN` | IN | Radians |

> Mnemonics differ even within one vendor between older and newer families (for example Rockwell uses `ASN`, `ACS`, `ATN` for inverse functions). Use the exact mnemonic for your controller.

#### Degree-Input Pattern (Portable)

```iecst
(* Constants *)
PI          : REAL := 3.14159265;
DEG_TO_RAD  : REAL := 0.017453293;     (* PI / 180 *)
RAD_TO_DEG  : REAL := 57.29577951;     (* 180 / PI *)

(* Compute sine of an angle given in degrees *)
Angle_Rad := Angle_Deg * DEG_TO_RAD;
Sine_Value := SIN(Angle_Rad);
```

**Output** (`Angle_Deg = 30.0`)

| Step | Value |
| --- | --- |
| `Angle_Rad` | 0.5235988 |
| `Sine_Value` | 0.5 (approximately 0.4999999 to 0.5000001 in REAL) |

#### Ladder Pattern (Rockwell-style notation)

```text
|--[ XIC Calc_Enable ]--[ CPT  Dest: Sine_Value   Expression: SIN(Angle_Deg * 0.017453293) ]--|
```

#### Periodicity and Angle Wrapping

Sine and cosine repeat every $2\pi$. A continuously increasing angle (a rotating shaft, for example) grows without limit, and large REAL values lose fractional precision, which degrades trig results. Wrap the angle to a single revolution:

$$\theta_{wrapped} = \theta - 360 \cdot \left\lfloor \frac{\theta}{360} \right\rfloor \quad \text{(degrees)}$$

```iecst
Angle_Deg := Angle_Deg - 360.0 * FLOOR_REAL(Angle_Deg / 360.0);
(* Name of the floor function varies: FLOOR, TRUNC with adjustment, or REAL_TO_DINT combination *)
```

A portable alternative with only `MOD`-style arithmetic on a REAL:

```iecst
WHILE Angle_Deg >= 360.0 DO Angle_Deg := Angle_Deg - 360.0; END_WHILE;
WHILE Angle_Deg <   0.0 DO Angle_Deg := Angle_Deg + 360.0; END_WHILE;
```

The `WHILE` form is safe only when the angle is within a few revolutions of the range, because an extremely large value would loop for many iterations within a single scan. [Inference] A bounded or single-step correction each scan is preferable for angles that change slowly.

#### Tangent Singularities

$\tan\theta = \sin\theta / \cos\theta$ grows without limit near 90° and 270°.

| Angle | $\tan$ |
| --- | --- |
| 85° | 11.43 |
| 89° | 57.29 |
| 89.9° | 572.96 |
| 89.99° | 5729.6 |

Guard the call:

```iecst
IF ABS(COS(Angle_Rad)) > 0.000001 THEN
    Tan_Value := TAN(Angle_Rad);
    Tan_Valid := TRUE;
ELSE
    Tan_Valid := FALSE;
END_IF;
```

#### Sine and Cosine Identities

| Identity | Statement |
| --- | --- |
| Pythagorean | $\sin^2\theta + \cos^2\theta = 1$ |
| Complementary | $\sin\theta = \cos(90° - \theta)$ |
| Odd/even | $\sin(-\theta) = -\sin\theta$, $\cos(-\theta) = \cos\theta$ |
| Sum of angles | $\sin(a+b) = \sin a\cos b + \cos a\sin b$ |

The Pythagorean identity gives a quick verification test: if $\sin^2 + \cos^2$ departs noticeably from 1.0, a data-type or unit mistake exists.

---

### Inverse Trigonometric Functions

#### Behavior

Inverse functions return the **angle** corresponding to a ratio.

| Function | Input | Result range | Notes |
| --- | --- | --- | --- |
| `ASIN` | ratio in $[-1, 1]$ | $-\pi/2$ to $\pi/2$ | Input outside $[-1, 1]$ gives NaN or a fault |
| `ACOS` | ratio in $[-1, 1]$ | $0$ to $\pi$ | Input outside $[-1, 1]$ gives NaN or a fault |
| `ATAN` | any real ratio | $-\pi/2$ to $\pi/2$ | Cannot distinguish opposite quadrants |

**Worked example.** A tilt sensor is built on a 2.0 m arm. The vertical offset is 0.5 m.

$$\theta = \arcsin\!\left(\frac{0.5}{2.0}\right) = \arcsin(0.25) = 0.2527 \text{ rad} = 14.48°$$

```iecst
Ratio := Offset / Arm_Length;
Ratio := LIMIT(MN := -1.0, IN := Ratio, MX := 1.0);     (* protect against sensor noise *)
Angle_Rad := ASIN(Ratio);
Angle_Deg := Angle_Rad * RAD_TO_DEG;
```

The `LIMIT` call matters because a noisy measurement can produce a ratio of 1.0003, for which `ASIN` returns NaN or faults the controller.

#### The Quadrant Problem and ATAN2

`ATAN(y / x)` loses sign information because the ratio of two negatives equals the ratio of two positives. The points $(1, 1)$ and $(-1, -1)$ both give $y/x = 1$ and $\arctan(1) = 45°$, yet they lie in opposite quadrants. Dividing by $x = 0$ also fails outright.

`ATAN2(y, x)` uses the signs of both arguments and returns the correct quadrant:

| Point $(x, y)$ | $\arctan(y/x)$ | $\text{atan2}(y, x)$ |
| --- | --- | --- |
| $(1, 1)$ | 45° | 45° |
| $(-1, 1)$ | −45° | 135° |
| $(-1, -1)$ | 45° | −135° |
| $(1, -1)$ | −45° | −45° |
| $(0, 1)$ | division by zero | 90° |

$$\text{atan2}(y, x) \in (-180°, 180°]$$

Platform availability:

| Platform | ATAN2 |
| --- | --- |
| IEC 61131-3 | Not in the original standard; many runtimes provide `ATAN2(Y, X)` as an extension |
| CODESYS / TwinCAT | `ATAN2(Y := , X := )` available in the runtime library; [Unverified] availability and argument order depend on version |
| Siemens TIA Portal | `ATAN2` is not part of the basic instruction set on every CPU; check the instruction list for your CPU |
| Rockwell Logix | No dedicated instruction in many versions; build from `ATN` with quadrant logic (below) |

#### Portable ATAN2 Using ATAN and Quadrant Logic

```iecst
IF X > 0.0 THEN
    Theta := ATAN(Y / X);
ELSIF X < 0.0 THEN
    IF Y >= 0.0 THEN
        Theta := ATAN(Y / X) + PI;
    ELSE
        Theta := ATAN(Y / X) - PI;
    END_IF;
ELSE   (* X = 0 *)
    IF Y > 0.0 THEN
        Theta := PI / 2.0;
    ELSIF Y < 0.0 THEN
        Theta := -PI / 2.0;
    ELSE
        Theta := 0.0;              (* undefined: define a safe fallback *)
        Angle_Valid := FALSE;
    END_IF;
END_IF;
```

**Worked example.** $x = -2$, $y = 2$:

1. $y/x = -1$, so $\arctan(-1) = -0.7854$ rad.
2. $X < 0$ and $Y \ge 0$, so add $\pi$: $\theta = -0.7854 + 3.1416 = 2.3562$ rad = 135°.

**Converting to a 0 to 360 degree heading:**

```iecst
Heading_Deg := Theta * RAD_TO_DEG;
IF Heading_Deg < 0.0 THEN
    Heading_Deg := Heading_Deg + 360.0;
END_IF;
```

For $\theta = -135°$ this gives $225°$.

---

### Square Root Function

#### Behavior

$\sqrt{x}$ returns the non-negative number whose square is $x$.

$$\sqrt{x} = x^{1/2}, \qquad (\sqrt{x})^2 = x \quad (x \ge 0)$$

**Domain:** $x \ge 0$. A negative input produces NaN, a math fault, or an error status, depending on platform.

| Input | `SQRT` result |
| --- | --- |
| 0 | 0 |
| 1 | 1 |
| 2 | 1.41421 |
| 25 | 5 |
| 100 | 10 |
| −4 | NaN or fault |

#### Syntax by Platform

| Platform | Instruction | Operands | Notes |
| --- | --- | --- | --- |
| Rockwell Logix | `SQR` (Square Root) | Source, Dest | Result is REAL. If Source is negative, the result is typically the root of the absolute value, and an overflow or math status flag is set. [Unverified] Confirm this behavior in the instruction reference for your version |
| Rockwell SLC 500 | `SQR` | Source, Dest | Rounds the result to an integer for an integer destination; behavior with negative input is documented in the reference |
| Siemens TIA Portal | `SQRT` | IN, OUT | `ENO` FALSE for invalid input; operates on REAL and LREAL |
| Siemens STL | `SQRT` | accumulator | Result in the accumulator; invalid input sets status bits |
| Mitsubishi | `SQR` and `ESQR` | S, D | Single-precision float forms on iQ-R/Q/L families; other mnemonics on FX |
| Omron | `ROOT` (integer-oriented) and `FSQRT` (floating-point) | S, R | Family dependent |
| IEC 61131-3 / CODESYS | `SQRT(IN)` | REAL or LREAL | Standard function |

#### Structured Text Example with Guarding

```iecst
IF Value >= 0.0 THEN
    Root := SQRT(Value);
    Root_Valid := TRUE;
ELSE
    Root := 0.0;
    Root_Valid := FALSE;
END_IF;
```

**Output**

| `Value` | `Root` | `Root_Valid` |
| --- | --- | --- |
| 49.0 | 7.0 | TRUE |
| 0.0 | 0.0 | TRUE |
| −9.0 | 0.0 | FALSE |

#### Application: Flow from Differential Pressure

A differential-pressure (DP) flow element produces $\Delta P$ proportional to the square of the flow rate:

$$\Delta P \propto Q^2 \quad\Longrightarrow\quad Q = Q_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}}$$

Let $n = \Delta P / \Delta P_{max}$ be the normalized signal (0.0 to 1.0).

**Worked example.** $Q_{max} = 400$ gpm. The transmitter reports $\Delta P = 36\%$ of span, so $n = 0.36$.

$$Q = 400 \times \sqrt{0.36} = 400 \times 0.6 = 240 \text{ gpm}$$

| Signal (% of $\Delta P$ span) | $n$ | Flow (% of $Q_{max}$) | Flow (gpm, $Q_{max} = 400$) |
| --- | --- | --- | --- |
| 1 | 0.01 | 10 | 40 |
| 4 | 0.04 | 20 | 80 |
| 25 | 0.25 | 50 | 200 |
| 36 | 0.36 | 60 | 240 |
| 64 | 0.64 | 80 | 320 |
| 100 | 1.00 | 100 | 400 |

```iecst
Norm := LIMIT(MN := 0.0, IN := (DP_Raw - DP_Min) / (DP_Max - DP_Min), MX := 1.0);
IF Norm < Low_Flow_Cutoff THEN        (* for example 0.0004 = 2 percent flow *)
    Flow_GPM := 0.0;
ELSE
    Flow_GPM := Flow_Max * SQRT(Norm);
END_IF;
```

Square-root extraction amplifies noise near zero: at $n = 0.0001$ the flow reads 1 percent of full scale. A **low-flow cutoff** forces zero flow below a small threshold. If the transmitter performs square-root extraction internally (a configurable option), do not apply it again in the PLC.

#### Application: Pythagorean Magnitude (Vector Length)

The magnitude of a vector with components $x$ and $y$:

$$r = \sqrt{x^2 + y^2}$$

**Worked example.** Axis speeds are $x = 30$ mm/s and $y = 40$ mm/s: $r = \sqrt{900 + 1600} = \sqrt{2500} = 50$ mm/s.

```iecst
Path_Speed := SQRT(Vx * Vx + Vy * Vy);
```

For a three-axis machine, $r = \sqrt{x^2 + y^2 + z^2}$.

#### Application: RMS Value

The root mean square of $N$ samples:

$$X_{RMS} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} x_i^2}$$

**Worked example.** Samples 3, 4, 5: sum of squares $= 9 + 16 + 25 = 50$, mean $= 50/3 = 16.667$, and RMS $= \sqrt{16.667} = 4.082$.

```iecst
Sum_Sq := 0.0;
FOR i := 0 TO N - 1 DO
    Sum_Sq := Sum_Sq + Samples[i] * Samples[i];
END_FOR;
RMS := SQRT(Sum_Sq / INT_TO_REAL(N));
```

#### Integer Square Root

Some platforms offer an integer-oriented square root (for example the SLC 500 `SQR` with an integer destination, or Omron `ROOT`). For an integer destination, the result is rounded or truncated, which limits resolution. Prefer the floating-point version when accuracy matters.

---

### Exponential Functions

#### Behavior

$e^{x}$ (the **natural exponential**) grows rapidly for positive $x$ and decays toward zero for negative $x$.

| $x$ | $e^{x}$ |
| --- | --- |
| −3 | 0.04979 |
| −1 | 0.36788 |
| 0 | 1 |
| 1 | 2.71828 |
| 2 | 7.38906 |
| 5 | 148.413 |
| 10 | 22026.47 |

**Overflow limits.** A 32-bit REAL overflows to +Infinity when $e^{x} > 3.4 \times 10^{38}$, which occurs for $x$ greater than about 88.7. An LREAL overflows above about $x = 709.8$. Underflow toward zero occurs for large negative $x$.

```iecst
Exponent := LIMIT(MN := -80.0, IN := Exponent, MX := 80.0);    (* protect a REAL calculation *)
Result := EXP(Exponent);
```

#### Syntax by Platform

| Platform | Natural exponential $e^{x}$ | Power $x^{y}$ |
| --- | --- | --- |
| Rockwell Logix | `XPY` (X to the power of Y) and `CPT` expression `EXP(x)` where supported | `XPY` (Source A = base, Source B = exponent) |
| Rockwell SLC 500 | `XPY` | `XPY` |
| Siemens TIA Portal | `EXP` (natural exponential) | `EXPT` (`x ** y`) |
| Siemens STL | `EXP` | `EXPD` and related double-precision forms |
| Mitsubishi | `EXP` (and `EEXP` on some families) | `EXPT` / `POW` (family dependent) |
| Omron | `EXP` (floating-point) | `PWR` (power) |
| IEC 61131-3 | `EXP(IN)` | `EXPT(IN1, IN2)` or the `**` operator |

> The mnemonic `EXPT` in the IEC standard means $x^{y}$, not $e^{x}$. The mnemonic `EXP` means $e^{x}$. On Siemens, `EXPT` raises a base to a power and `EXP` gives $e^{x}$.

#### Powers: $x^{y}$

$$x^{y} = e^{\,y \ln x} \quad (x > 0)$$

| Case | Result |
| --- | --- |
| $x > 0$, any $y$ | Defined |
| $x = 0$, $y > 0$ | 0 |
| $x = 0$, $y = 0$ | 1 by convention (platform dependent) |
| $x < 0$, $y$ an integer | Defined mathematically; platform support varies |
| $x < 0$, $y$ fractional | Undefined in real numbers (NaN or fault) |

**Worked example.** $2.5^{3}$: $2.5 \times 2.5 \times 2.5 = 15.625$. Via the logarithm relation: $e^{3 \ln 2.5} = e^{3 \times 0.91629} = e^{2.74887} = 15.625$.

For small integer powers, repeated multiplication is faster and exact in behavior:

```iecst
Squared := X * X;
Cubed   := X * X * X;
```

Use `EXPT`/`XPY` for non-integer or variable exponents.

#### Exponential Growth and Decay

A quantity with a constant fractional rate of change follows:

$$y(t) = y_0\, e^{k t}$$

where $k > 0$ is growth and $k < 0$ is decay.

**First-order step response** (a heater, a tank temperature, an RC circuit) rises toward a final value $y_f$ with time constant $\tau$:

$$y(t) = y_f - (y_f - y_0)\,e^{-t/\tau}$$

**Worked example.** A tank at 20 °C is heated toward 80 °C with $\tau = 120$ s. At $t = 120$ s:

$$y = 80 - (80 - 20)\,e^{-1} = 80 - 60 \times 0.36788 = 80 - 22.07 = 57.93 \text{ °C}$$

| Time $t$ | $t/\tau$ | Fraction of change completed $1 - e^{-t/\tau}$ | Temperature (°C) |
| --- | --- | --- | --- |
| 0 | 0 | 0 % | 20.0 |
| $\tau$ (120 s) | 1 | 63.2 % | 57.9 |
| $2\tau$ (240 s) | 2 | 86.5 % | 71.9 |
| $3\tau$ (360 s) | 3 | 95.0 % | 77.0 |
| $5\tau$ (600 s) | 5 | 99.3 % | 79.6 |

```iecst
Temp_Model := T_Final - (T_Final - T_Start) * EXP(-Elapsed_s / Tau_s);
```

This pattern is used to build a process simulator for testing control logic and to predict when a process will reach a target.

#### Discrete Exponential Filter (Link to Exponentials)

The first-order low-pass filter used in scan-based programs is the sampled version of the same exponential response:

$$y_k = y_{k-1} + \alpha (x_k - y_{k-1}), \qquad \alpha = 1 - e^{-T_s/T_f} \approx \frac{T_s}{T_f + T_s}$$

**Worked example.** $T_s = 0.1$ s, $T_f = 1.0$ s: exact $\alpha = 1 - e^{-0.1} = 0.09516$, approximation $0.1/1.1 = 0.09091$. The two agree closely when $T_s \ll T_f$.

---

### Logarithmic Functions

#### Behavior

A logarithm is the inverse of an exponential:

$$y = \ln x \iff x = e^{y}, \qquad y = \log_{10} x \iff x = 10^{y}$$

**Domain:** $x > 0$. Input 0 gives −Infinity, and negative input gives NaN or a fault.

| $x$ | $\ln x$ | $\log_{10} x$ |
| --- | --- | --- |
| 0.1 | −2.3026 | −1 |
| 1 | 0 | 0 |
| 2 | 0.6931 | 0.3010 |
| 10 | 2.3026 | 1 |
| 100 | 4.6052 | 2 |
| 1000 | 6.9078 | 3 |

#### Syntax by Platform

| Platform | Natural log $\ln x$ | Base-10 log $\log_{10} x$ |
| --- | --- | --- |
| Rockwell Logix | `LN` | `LOG` |
| Rockwell SLC 500 | `LN` | `LOG` |
| Siemens TIA Portal | `LN` | `LOG` is not always present; compute from `LN` (see below) |
| Siemens STL | `LN` | `LN` with conversion |
| Mitsubishi | `LOG` (natural) and `LOG10` (family dependent) | `LOG10` |
| Omron | `LOG` (natural, floating-point) | `LOG10` / `LOGB` (family dependent) |
| IEC 61131-3 | `LN(IN)` | `LOG(IN)` (base 10) |

> In the IEC standard, `LN` is the natural logarithm and `LOG` is the base-10 logarithm. On some other platforms, `LOG` means the natural logarithm. Check the definition for your controller before using it.

#### Change of Base

Any logarithm can be obtained from the natural logarithm:

$$\log_b x = \frac{\ln x}{\ln b}$$



$$\log_{10} x = \frac{\ln x}{2.302585093} = 0.4342944819 \cdot \ln x$$

**Worked example.** $\log_{10}(250)$: $\ln 250 = 5.5215$, and $5.5215 / 2.302585 = 2.3979$.

#### Logarithmic Identities

| Identity | Statement |
| --- | --- |
| Product | $\ln(ab) = \ln a + \ln b$ |
| Quotient | $\ln(a/b) = \ln a - \ln b$ |
| Power | $\ln(a^{k}) = k \ln a$ |
| Inverse | $e^{\ln x} = x$ and $\ln(e^{x}) = x$ |

#### Guarded Logarithm

```iecst
IF Value > 0.000001 THEN
    Log_Result := LN(Value);
    Log_Valid := TRUE;
ELSE
    Log_Result := 0.0;
    Log_Valid := FALSE;
END_IF;
```

#### Application: Time to Reach a Target (Inverting the Exponential)

For the heating response above, solving $y(t) = y_{target}$ for $t$:

$$t = -\tau \,\ln\!\left(\frac{y_f - y_{target}}{y_f - y_0}\right)$$

**Worked example.** $y_0 = 20$, $y_f = 80$, $\tau = 120$ s, target $= 70$ °C:

$$t = -120 \times \ln\!\left(\frac{80 - 70}{80 - 20}\right) = -120 \times \ln(0.16667) = -120 \times (-1.7918) = 215.0 \text{ s}$$

The ratio inside the logarithm must be greater than 0 and no more than 1, so guard against a target equal to or beyond $y_f$.

#### Application: Decibels

Power and amplitude ratios on a logarithmic scale:

$$L_{dB} = 10 \log_{10}\!\left(\frac{P_2}{P_1}\right) = 20 \log_{10}\!\left(\frac{V_2}{V_1}\right)$$

**Worked example.** A signal amplitude ratio of 2 gives $20 \times \log_{10}(2) = 20 \times 0.30103 = 6.02$ dB. The reverse conversion is $V_2/V_1 = 10^{L_{dB}/20}$, which is computed with `EXPT(10.0, L / 20.0)`.

#### Application: Thermistor Linearization (Steinhart–Hart Concept)

A negative-temperature-coefficient (NTC) thermistor has a strongly non-linear resistance versus temperature curve. A widely used model relates the temperature in kelvin to the natural logarithm of the resistance:

$$\frac{1}{T} = A + B \ln R + C (\ln R)^3$$

where $A$, $B$, and $C$ are coefficients supplied by the thermistor manufacturer or found by calibration. A simpler **beta-parameter** form is:

$$\frac{1}{T} = \frac{1}{T_0} + \frac{1}{\beta}\ln\!\left(\frac{R}{R_0}\right)$$

**Worked example (beta form).** $R_0 = 10000\ \Omega$ at $T_0 = 298.15$ K (25 °C), $\beta = 3950$ K, measured $R = 5000\ \Omega$:

1. $\ln(5000/10000) = \ln(0.5) = -0.6931$
2. $1/T = 1/298.15 + (-0.6931)/3950 = 0.0033540 - 0.0001755 = 0.0031785$
3. $T = 314.6$ K $= 41.5$ °C

The beta parameter is an approximation valid over a limited temperature span. [Inference] Use the full Steinhart–Hart equation or a manufacturer lookup table for wider ranges or higher accuracy.

#### Application: pH and Other Logarithmic Quantities

$$\text{pH} = -\log_{10}[\text{H}^+]$$

For $[\text{H}^+] = 1 \times 10^{-7}$ mol/L, $\text{pH} = 7.0$. Many analyzers already report pH directly, so this calculation is mainly for derived values.

---

### Combined Applications

#### Application 1: Polar to Cartesian and Back

A rotary arm with length $r$ and angle $\theta$ has Cartesian position:

$$x = r\cos\theta, \qquad y = r\sin\theta$$

The reverse conversion uses:

$$r = \sqrt{x^2 + y^2}, \qquad \theta = \text{atan2}(y, x)$$

**Worked example.** $r = 500$ mm, $\theta = 60°$:

$$x = 500 \times 0.5 = 250 \text{ mm}, \qquad y = 500 \times 0.8660 = 433.0 \text{ mm}$$

Reverse check: $r = \sqrt{250^2 + 433.0^2} = \sqrt{62500 + 187489} = \sqrt{249989} \approx 500.0$ mm, and $\theta = \text{atan2}(433.0, 250) = 60.0°$.

```iecst
Theta_Rad := Theta_Deg * DEG_TO_RAD;
X_Pos := R_Arm * COS(Theta_Rad);
Y_Pos := R_Arm * SIN(Theta_Rad);
```

#### Application 2: Sinusoidal Waveform Generator

Generate a test or setpoint waveform that oscillates around a center value:

$$y(t) = y_c + A \sin\!\left(2\pi f t + \phi\right)$$

where $A$ is amplitude, $f$ is frequency in hertz, $t$ is time in seconds, and $\phi$ is phase in radians.

**Worked example.** $y_c = 50$, $A = 10$, $f = 0.1$ Hz (period 10 s), $\phi = 0$:

| $t$ (s) | $2\pi f t$ (rad) | $\sin$ | $y$ |
| --- | --- | --- | --- |
| 0 | 0 | 0 | 50.0 |
| 2.5 | $\pi/2$ | 1 | 60.0 |
| 5 | $\pi$ | 0 | 50.0 |
| 7.5 | $3\pi/2$ | −1 | 40.0 |
| 10 | $2\pi$ | 0 | 50.0 |

```iecst
(* Phase accumulator: advance by a small amount each fixed-interval scan *)
Phase_Rad := Phase_Rad + 2.0 * PI * Freq_Hz * Ts_s;
IF Phase_Rad >= 2.0 * PI THEN
    Phase_Rad := Phase_Rad - 2.0 * PI;        (* keep the phase bounded *)
END_IF;
Setpoint := Y_Center + Amplitude * SIN(Phase_Rad);
```

A phase accumulator (as above) keeps the angle bounded and avoids the precision loss that would occur if $2\pi f t$ were computed from an ever-growing time value.

#### Application 3: Tank Volume from Level (Horizontal Cylinder)

For a horizontal cylindrical tank of radius $R$ and length $L$, filled to height $h$ (with $0 \le h \le 2R$), the liquid volume is:

$$V = L\left[R^{2}\arccos\!\left(\frac{R - h}{R}\right) - (R - h)\sqrt{2Rh - h^{2}}\right]$$

**Worked example.** $R = 1.0$ m, $L = 4.0$ m, $h = 1.0$ m (half full):

1. $\arccos((1-1)/1) = \arccos(0) = 1.5708$ rad
2. $R^2 \times 1.5708 = 1.5708$
3. $(R - h)\sqrt{2Rh - h^2} = 0 \times \sqrt{1} = 0$
4. $V = 4.0 \times 1.5708 = 6.283$ m³, which equals half of the full volume $\pi R^2 L = 12.566$ m³.

```iecst
Ratio := LIMIT(MN := -1.0, IN := (R_Tank - H_Level) / R_Tank, MX := 1.0);
Inside := LIMIT(MN := 0.0, IN := 2.0 * R_Tank * H_Level - H_Level * H_Level, MX := 1.0E9);
Volume := L_Tank * (R_Tank * R_Tank * ACOS(Ratio) - (R_Tank - H_Level) * SQRT(Inside));
```

The two `LIMIT` calls protect `ACOS` and `SQRT` from tiny out-of-domain values produced by measurement noise at the empty and full ends.

#### Application 4: Cam Profile or S-Curve

Smooth motion profiles use sine or cosine to ramp velocity without abrupt changes in acceleration. A **cosine ramp** from 0 to a target position $P$ over a normalized progress $u \in [0, 1]$:

$$p(u) = \frac{P}{2}\left(1 - \cos(\pi u)\right)$$

**Worked example.** $P = 100$ mm:

| $u$ | $\cos(\pi u)$ | $p(u)$ (mm) |
| --- | --- | --- |
| 0 | 1 | 0.0 |
| 0.25 | 0.7071 | 14.6 |
| 0.5 | 0 | 50.0 |
| 0.75 | −0.7071 | 85.4 |
| 1 | −1 | 100.0 |

The ramp starts and ends with zero velocity, which reduces mechanical shock compared with a linear ramp.

#### Application 5: Three-Phase Power

Apparent, real, and reactive power for a balanced three-phase load:

$$S = \sqrt{3}\,V_{LL}\,I, \qquad P = S\cos\varphi, \qquad Q = S\sin\varphi$$

**Worked example.** $V_{LL} = 480$ V, $I = 20$ A, power factor $\cos\varphi = 0.85$:

1. $S = 1.7321 \times 480 \times 20 = 16628$ VA
2. $P = 16628 \times 0.85 = 14134$ W
3. $\varphi = \arccos(0.85) = 0.5548$ rad, so $\sin\varphi = 0.5268$ and $Q = 16628 \times 0.5268 = 8760$ var

#### Application 6: Distance Between Two Points

$$d = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}$$

**Worked example.** Points $(2, 3)$ and $(8, 11)$: $d = \sqrt{36 + 64} = \sqrt{100} = 10$.

---

### Choosing the Right Function

```mermaid
flowchart TD
    A["Need a non-linear math result"] --> B{"What is the relationship?"}
    B -->|"Angle in, ratio out"| C["SIN, COS, TAN with angle in radians"]
    B -->|"Ratio in, angle out"| D{"One ratio or two components?"}
    D -->|"Two components x and y"| E["ATAN2 or ATAN with quadrant logic"]
    D -->|"One ratio"| F["ASIN, ACOS, ATAN with input limited"]
    B -->|"Quantity proportional to a square"| G["SQRT with input guarded as non-negative"]
    B -->|"Growth or decay with time"| H["EXP with exponent limited"]
    B -->|"Solve for a time or exponent"| I["LN or LOG with input guarded as positive"]
    B -->|"Variable or fractional power"| J["EXPT or XPY"]
    B -->|"Small integer power"| K["Repeated multiplication"]
```

---

### Domain Errors, Overflow, and Fault Handling

| Function | Invalid input | Typical consequence | Guard |
| --- | --- | --- | --- |
| `SQRT` | $x < 0$ | NaN, math fault, or root of the absolute value (platform dependent) | `IF x >= 0.0` |
| `LN`, `LOG` | $x \le 0$ | −Infinity (at 0), NaN, or fault | `IF x > epsilon` |
| `ASIN`, `ACOS` | $\lvert x \rvert > 1$ | NaN or fault | `LIMIT(-1.0, x, 1.0)` |
| `TAN` | Angle near 90° or 270° | Very large magnitude, overflow | Check $\lvert\cos\rvert$ against a minimum |
| `EXP` | Large positive $x$ | Overflow to +Infinity | `LIMIT` the exponent |
| `EXPT` / `XPY` | Negative base with fractional exponent | NaN or fault | Check base sign |
| Division inside a ratio | Zero denominator | Infinity or NaN | Check the divisor first |

#### Detecting NaN and Infinity

NaN has a property that identifies it: a NaN compared with anything (including itself) is not equal.

```iecst
Is_NaN := (Result <> Result);      (* TRUE only for NaN on IEEE 754 implementations *)
```

[Unverified] Some PLC compilers optimize or evaluate this comparison differently, and some platforms trap floating-point errors instead of propagating NaN. Many platforms offer a dedicated check, status bit, or `ENO` output instead (for example Siemens `ENO`, Logix math status flags, or `IS_VALID`/`CHECK_REAL` style functions in libraries). Prefer the documented method for your controller.

#### Propagation of Bad Values

A single NaN fed into a PID loop, a filter, or an accumulator can contaminate its state permanently, because every later calculation with NaN also gives NaN. To prevent this:

1. Validate inputs before each function (domain checks).
2. Validate the output after the function (NaN and infinity check).
3. On failure, substitute a safe value, hold the last good value, and raise a fault flag.
4. Reset filter and integrator states after a fault clears.

```iecst
Candidate := Flow_Max * SQRT(Norm);
IF (Candidate = Candidate) AND (Candidate < 1.0E30) AND (Candidate > -1.0E30) THEN
    Flow_GPM := Candidate;
    Calc_OK  := TRUE;
ELSE
    Calc_OK  := FALSE;          (* keep Flow_GPM at its last good value *)
END_IF;
```

---

### Precision and Performance Considerations

| Concern | Guidance |
| --- | --- |
| **Single precision limits** | A REAL has about 7 digits. Trig of a large angle (for example 100000 radians) is inaccurate because the angle itself has already lost its fraction. Wrap angles to one revolution first |
| **Accumulated error** | Repeated additions of small REAL values (such as a phase accumulator) drift slowly. Use LREAL for long-running accumulators, or periodically re-synchronize |
| **Execution time** | Transcendental functions (`SIN`, `EXP`, `LN`, `EXPT`) take far longer than addition or multiplication, and their execution time varies by processor. [Inference] On small or older controllers, many such calls in a fast periodic task can noticeably extend scan or task time; measure the execution time in the target controller |
| **Where to compute** | Compute constants once (for example $\pi/180$ and slopes at first scan), and run heavy functions only when inputs change or in a slower task |
| **Lookup alternatives** | A table with interpolation can replace `SIN`, `LN`, or `EXP` when moderate accuracy is enough and speed matters |
| **Data type consistency** | Mixing REAL and LREAL, or INT and REAL, in one expression can cause implicit conversion or compiler errors on strictly typed platforms. Convert explicitly |
| **Rounding of results** | When a function result feeds an integer destination, the conversion rounds or truncates according to platform rules. Keep intermediate values in REAL and convert once at the end |
| **Determinism across platforms** | Different processors can return results that differ in the last digits. [Unverified] Do not expect bit-identical floating-point results between vendors or between a simulator and the real controller |

---

### Common Mistakes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| `SIN(90)` returns 0.894 instead of 1 | Angle given in degrees where radians are expected | Multiply by $\pi/180$ before the call |
| Computed angle is off by a factor of about 57.3 | Radians displayed as degrees (or the reverse) | Apply the correct conversion in one place only |
| `ATAN(y/x)` gives the wrong quadrant | Sign information lost in the ratio | Use `ATAN2` or add quadrant logic |
| Controller faults when computing `ASIN` or `ACOS` | Ratio slightly above 1.0 or below −1.0 from noise | Clamp the ratio to $[-1, 1]$ before the call |
| `SQRT` returns NaN or a math fault | Negative input from noise or offset | Clamp to zero, or check the sign first |
| Flow reads non-zero with no actual flow | Square root amplifying zero-point noise | Add a low-flow cutoff |
| Flow is wrong by a large factor | Square root applied twice (transmitter and PLC) or not at all | Confirm whether the transmitter performs extraction |
| `LN` of a measured value fails intermittently | Value reaches 0 or goes negative | Guard with a minimum positive value |
| `EXP` returns infinity | Exponent too large for the data type | Limit the exponent, or use LREAL |
| `EXPT` gives NaN for a negative base | Fractional exponent on a negative number | Restrict the domain or reformulate the equation |
| Trig result drifts over hours of running | Angle accumulator growing without bound | Wrap the angle each revolution, or use LREAL |
| `IF Result = 0.0` never becomes true | Exact comparison on a floating-point result | Compare with a tolerance, such as `ABS(Result) < 1.0E-6` |
| `LOG` gives values 2.3 times too large | `LOG` is the natural log on this platform, base 10 expected | Use `LOG10` or divide by $\ln 10 = 2.302585$ |
| Mixed-type compile error | REAL and INT mixed in a strictly typed expression | Add explicit conversion functions |
| NaN spreads through the program | Bad value not caught at its source | Validate outputs and substitute safe values |
| Results differ between simulator and controller | Different floating-point implementations | Compare within a tolerance, and validate on the real controller |

---

### Verification and Testing Practices

1. **Test known points.** $\sin 0 = 0$, $\sin 90° = 1$, $\cos 60° = 0.5$, $\sqrt{25} = 5$, $e^{0} = 1$, $\ln e = 1$, $\log_{10} 1000 = 3$.
2. **Check identities.** Confirm $\sin^2\theta + \cos^2\theta \approx 1$ at several angles, and $e^{\ln x} \approx x$ for several values.
3. **Round-trip tests.** Pass a value through a function and its inverse (for example `SIN` then `ASIN`, or `EXP` then `LN`) and compare with a tolerance.
4. **Test all four quadrants** for any `ATAN`/`ATAN2` angle routine, using points such as $(1,1)$, $(-1,1)$, $(-1,-1)$, and $(1,-1)$, plus the axes $(0,1)$ and $(1,0)$.
5. **Test domain boundaries.** Apply $x = 0$, a small negative value, exactly 1.0 and slightly above 1.0 for `ASIN`, and a very large exponent for `EXP`, then confirm that guards act and no fault occurs.
6. **Test angle wrapping.** Run the angle through several revolutions (and negative angles) and confirm that results stay continuous.
7. **Compare to an independent reference** such as a calculator or spreadsheet, using at least 5 significant digits.
8. **Measure execution time** of the routine in the target controller under worst-case conditions.
9. **Watch for NaN and infinity** in the online monitor of every REAL tag in the calculation chain.
10. **Document units and ranges** of each tag (degrees or radians, percent or fraction), because mixed units cause the majority of trig errors.

---

### Vendor Quick Reference

| Function | Rockwell Logix | Siemens TIA Portal | Mitsubishi | Omron | IEC ST / CODESYS |
| --- | --- | --- | --- | --- | --- |
| Sine, cosine, tangent | `SIN`, `COS`, `TAN` | `SIN`, `COS`, `TAN` | `SIN`, `COS`, `TAN` | `SIN`, `COS`, `TAN` | `SIN`, `COS`, `TAN` |
| Inverse trig | `ASN`, `ACS`, `ATN` | `ASIN`, `ACOS`, `ATAN` | `ASIN`, `ACOS`, `ATAN` | `ASIN`, `ACOS`, `ATAN` | `ASIN`, `ACOS`, `ATAN` |
| Two-argument arctangent | Build from `ATN` | CPU dependent | Build from `ATAN` | Build from `ATAN` | `ATAN2` (extension, version dependent) |
| Square root | `SQR` | `SQRT` | `SQR` / `ESQR` | `ROOT` / `FSQRT` | `SQRT` |
| Natural exponential $e^{x}$ | `CPT` with `EXP`, where supported | `EXP` | `EXP` | `EXP` | `EXP` |
| Power $x^{y}$ | `XPY` | `EXPT` | `EXPT` / `POW` | `PWR` | `EXPT` or `**` |
| Natural logarithm | `LN` | `LN` | `LOG` | `LOG` | `LN` |
| Base-10 logarithm | `LOG` | `LN` / `LN(10)` conversion | `LOG10` | `LOG10` | `LOG` |
| Angle unit | Radians | Radians | Radians (degree forms on some families) | Radians | Radians |

> Entries marked "where supported" or "family dependent" differ across controller families and firmware versions. Verify the exact mnemonic, operands, angle unit, and error behavior in the instruction reference for your controller.

---

### Review Checkpoints

**Checkpoint 2: Concept check.** Try to answer before reading the answers.

1. What angle in radians is 150°, and what are $\sin$ and $\cos$ of it?
2. A DP transmitter reads 49 percent of span. What percentage of full-scale flow does this indicate after square-root extraction?
3. Why does `ATAN(Y / X)` fail for the point $(X, Y) = (-3, 3)$, and what is the correct angle in degrees?
4. A tank heats from 25 °C toward 85 °C with $\tau = 200$ s. What is the temperature after 400 s?
5. Compute $\log_{10}(0.001)$ and $\ln(e^{4})$.
6. An `ASIN` instruction receives the ratio 1.0004 caused by sensor noise. What should the program do before calling it?
7. Compute $5^{2.5}$ using logarithm and exponential functions.

**Answers**

1. $150 \times \pi/180 = 5\pi/6 = 2.6180$ rad. $\sin 150° = 0.5$ and $\cos 150° = -0.8660$.
2. $\sqrt{0.49} = 0.7$, so 70 percent of full-scale flow.
3. $Y/X = -1$ gives $\arctan(-1) = -45°$, which is in the wrong quadrant because the point $(-3, 3)$ lies in quadrant II. The correct angle is $\text{atan2}(3, -3) = 135°$ (or $-45° + 180°$ with quadrant logic).
4. $y = 85 - (85 - 25)\,e^{-400/200} = 85 - 60 \times e^{-2} = 85 - 60 \times 0.13534 = 85 - 8.12 = 76.88$ °C.
5. $\log_{10}(0.001) = -3$ and $\ln(e^{4}) = 4$.
6. Clamp the ratio to the range $[-1.0, 1.0]$ (for example with `LIMIT`) before calling `ASIN`, because the raw value is outside the function's domain and could give NaN or a controller fault. Optionally raise a diagnostic flag if the excess is large.
7. $5^{2.5} = e^{2.5 \ln 5} = e^{2.5 \times 1.60944} = e^{4.02359} = 55.90$. Check: $5^2 \times \sqrt{5} = 25 \times 2.23607 = 55.90$.

---

**Conclusion**

Trigonometric, exponential, logarithmic, and square root functions extend PLC math beyond the four basic operations and operate on floating-point values. Reliable use depends on a few habits: confirm and convert angle units (radians versus degrees), wrap angles to one revolution, use `ATAN2` or quadrant logic when sign matters, guard every function against its invalid domain (negative square root, non-positive logarithm, ratios beyond $[-1, 1]$, huge exponents), compare floating-point results with a tolerance, detect and contain NaN and infinity before they spread, confirm whether `LOG` means base 10 or natural on the platform, avoid applying square-root extraction twice, and measure execution time on the target controller.

**Next Steps**

- Math instructions: add, subtract, multiply, divide, and modulo
- Data type conversion and floating-point behavior
- Scaling and limit instructions
- PID instructions and process-variable conditioning
- Motion control: cam profiles, S-curves, and coordinate transformations
- Analog signal linearization and lookup tables with interpolation
- Statistical calculations: average, standard deviation, and RMS
- Floating-point diagnostics: NaN, infinity, and math status flags