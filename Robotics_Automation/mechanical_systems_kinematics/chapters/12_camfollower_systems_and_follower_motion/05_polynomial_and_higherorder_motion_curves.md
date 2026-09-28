## Polynomial and Higher-Order Motion Curves

### Overview

Polynomial motion curves describe cam follower displacement as a general polynomial function of cam angle, with the polynomial's coefficients determined by imposing boundary conditions on displacement, velocity, acceleration, and (optionally) jerk at the start and end of the motion segment. Unlike the fixed-form standard motion laws (uniform velocity, simple harmonic, cycloidal), which each have one predetermined mathematical shape, polynomial motion is a flexible, general-purpose framework in which the designer selects the polynomial degree and boundary conditions to achieve whatever continuity level and shape characteristics the application requires — including matching to non-dwell adjoining segments where the standard motion laws' fixed boundary values may not directly apply.

**Key Points**

- A polynomial motion curve of degree $n$ has $n+1$ coefficients, requiring $n+1$ independent boundary conditions (on displacement, velocity, acceleration, jerk, etc., at the segment's two ends) to be fully determined
- The number of boundary conditions imposed determines the continuity order achieved at each boundary: matching displacement and velocity alone (4 conditions total, a cubic) gives velocity continuity but not acceleration continuity, while also matching acceleration (6 conditions, a quintic, the well-known "3-4-5 polynomial") gives full acceleration continuity as well
- Polynomial motion generalizes and subsumes the standard motion laws as special or approximating cases, and is the standard approach in modern computer-aided cam design when a custom motion profile, or matching to arbitrary adjoining segment conditions, is required

### General Polynomial Form

A polynomial displacement law over a rise of angle $\beta$ (with $\theta$ the cam angle measured from the start of the segment, normalized as $x = \theta/\beta$, so $0 \leq x \leq 1$) is written:

$$s(x) = C_0 + C_1 x + C_2 x^2 + C_3 x^3 + \cdots + C_n x^n$$

The coefficients $C_0, C_1, \ldots, C_n$ are solved by substituting the desired boundary conditions (typically at $x=0$ and $x=1$) into the displacement equation and its successive derivatives (velocity $\propto ds/dx$, acceleration $\propto d^2s/dx^2$, jerk $\propto d^3s/dx^3$), producing a system of linear equations in the unknown coefficients.

### The 3-4-5 Polynomial (Quintic) Motion Law

The most widely used polynomial motion law in practice is the **3-4-5 polynomial**, a fifth-degree (quintic) polynomial chosen to satisfy six boundary conditions: zero displacement, zero velocity, and zero acceleration at $x=0$, and displacement $=h$, zero velocity, and zero acceleration at $x=1$.

**Displacement equation**:

$$s(x) = h\left(10x^3 - 15x^4 + 6x^5\right)$$

**Velocity** (with respect to $x$):

$$\frac{ds}{dx} = h\left(30x^2 - 60x^3 + 30x^4\right)$$

**Acceleration** (with respect to $x$):

$$\frac{d^2s}{dx^2} = h\left(60x - 180x^2 + 120x^3\right)$$

Verifying the boundary conditions: at $x=0$, all three terms vanish for displacement, velocity, and acceleration; at $x=1$, displacement equals $h(10-15+6) = h$, while velocity and acceleration both evaluate to zero, confirming the intended boundary behavior. Because acceleration is zero at both boundaries (matching an adjoining dwell's zero acceleration), the 3-4-5 polynomial achieves the same acceleration continuity benefit as cycloidal motion — no acceleration-level discontinuity at the dwell junctions — while having a somewhat different (though qualitatively similar, single-hump-pair) acceleration curve shape and a different peak acceleration magnitude for a given stroke and duration.

### Comparing the 3-4-5 Polynomial to Cycloidal Motion

Both the 3-4-5 polynomial and cycloidal motion achieve zero acceleration at both boundaries, making them broadly comparable in their suitability for high-speed dwell-to-rise-to-dwell applications. The two curves are numerically similar but not identical:

$$a_{max,3\text{-}4\text{-}5} = \frac{5.77 \, h}{\beta^2}\omega^2 \quad \text{(approximate coefficient, occurring near } x \approx 0.5\text{)}$$

compared to cycloidal motion's:

$$a_{max,cycloidal} = \frac{2\pi h}{\beta^2}\omega^2 \approx \frac{6.28 \, h}{\beta^2}\omega^2$$

[Unverified] The exact peak acceleration coefficient for the 3-4-5 polynomial is sometimes cited with slightly different numerical values across different references depending on rounding and the specific normalization convention used; the qualitative conclusion that its peak acceleration is somewhat lower than cycloidal motion's for matched boundary conditions is well established, but readers should verify the precise coefficient against the specific reference or software being used for a given design, since small discrepancies in convention can affect downstream sizing calculations.

### Higher-Order Polynomials and Additional Boundary Conditions

Beyond the 3-4-5 polynomial, higher-degree polynomials allow additional boundary conditions to be imposed, most commonly to also match **jerk** (the derivative of acceleration) at the boundaries:

- **4-5-6-7 polynomial** (seventh degree): satisfies zero displacement, velocity, acceleration, *and* jerk at $x=0$, and displacement $=h$ with zero velocity, acceleration, and jerk at $x=1$ — eight boundary conditions total, requiring eight coefficients (degree 7). This achieves full jerk continuity at the dwell junctions, in addition to the acceleration continuity already present in the 3-4-5 polynomial, further reducing high-frequency vibration excitation at the transition, at the cost of yet higher peak acceleration and peak jerk magnitudes within the stroke itself.
- **Asymmetric and custom polynomials**: because polynomial motion is defined entirely by the imposed boundary conditions rather than a fixed geometric construction, it can be tailored to non-symmetric requirements — for example, matching a nonzero velocity or acceleration at one boundary (to blend smoothly into an adjoining rise or return segment that is not a dwell), a flexibility the fixed-form standard motion laws do not offer directly.

### General Design Trade-off: Continuity Order vs. Peak Dynamic Values

A consistent pattern across polynomial (and, more broadly, all cam motion law) design is that **increasing the continuity order at the boundaries (matching more derivatives to zero or to a target value) generally increases the peak magnitude of the highest specified derivative within the stroke**, for a fixed stroke $h$ and duration $\beta$. This is a direct consequence of requiring the curve to both start and end more "gently" (with more derivatives pinned to specific values) while still covering the same net displacement in the same angular interval — the curve must be more aggressive somewhere in the middle of the interval to compensate.

[Inference] This trade-off is generally the reason that lower-order motion laws (uniform velocity, parabolic) remain appropriate at low speed despite their poorer boundary behavior, while progressively higher continuity-order laws (SHM, cycloidal, 3-4-5, 4-5-6-7 polynomial) are reserved for progressively higher-speed or higher-precision applications where the reduced vibration from better boundary continuity is judged to outweigh the cost of higher peak acceleration, jerk, and associated dynamic loading; the specific point at which this trade-off favors a higher-order curve depends on the follower system's mass, stiffness, and the acceptable noise/wear/stress budget of the particular design, rather than on a fixed universal rule.

### Motion Law Boundary Condition Comparison

| Motion Law | Degree | Boundary Conditions Matched (each end) | Continuity Achieved |
| --- | --- | --- | --- |
| Parabolic | 2 (piecewise) | Displacement, velocity | Velocity continuous; acceleration step |
| Simple harmonic | — (trigonometric, not polynomial) | Displacement, velocity | Velocity continuous; acceleration step |
| Cycloidal | — (trigonometric, not polynomial) | Displacement, velocity, acceleration | Acceleration continuous (=0 at boundary) |
| 3-4-5 polynomial | 5 | Displacement, velocity, acceleration | Acceleration continuous (=0 at boundary) |
| 4-5-6-7 polynomial | 7 | Displacement, velocity, acceleration, jerk | Jerk continuous (=0 at boundary) |

### Polynomial Coefficient Determination Flow

```mermaid
flowchart TD
    A["Choose desired continuity order at both boundaries (displacement, velocity, acceleration, jerk...)"] --> B["Count total boundary conditions: N conditions across both ends"]
    B --> C["Select polynomial degree n such that n+1 = N (enough coefficients to match all conditions)"]
    C --> D["Write s(x) = C0 + C1 x + C2 x^2 + ... + Cn x^n"]
    D --> E["Substitute boundary conditions into s(x) and its derivatives at x=0 and x=1"]
    E --> F["Solve resulting linear system for coefficients C0 through Cn"]
    F --> G{"Check: does peak acceleration/jerk within stroke meet design limits?"}
    G -->|"Yes"| H["Motion law finalized for this segment"]
    G -->|"No, too high"| I["Consider longer duration beta, smaller stroke h, or different continuity order trade-off"]
```

### Displacement Curve Comparison Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<text x="320" y="22" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">3-4-5 Polynomial vs. Cycloidal Displacement Curves (svg_diagram)</text>
<line x1="70" y1="250" x2="580" y2="250" stroke="black" stroke-width="1.5" />
<line x1="70" y1="250" x2="70" y2="60" stroke="black" stroke-width="1.5" />
<text x="580" y="270" font-family="sans-serif" font-size="11" text-anchor="end">x = θ/β (0 to 1)</text>
<text x="45" y="60" font-family="sans-serif" font-size="11" text-anchor="end">s/h</text>

<path d="M 70 250 C 150 250, 200 240, 250 200 C 300 155, 300 155, 325 140 C 350 125, 400 85, 450 65 C 480 55, 550 60, 580 60" fill="none" stroke="black" stroke-width="2.5" />

<text x="470" y="45" font-family="sans-serif" font-size="10">3-4-5 polynomial</text>

<path d="M 70 250 C 140 250, 190 245, 240 210 C 290 172, 300 150, 325 140 C 350 130, 380 108, 430 75 C 470 55, 550 60, 580 60" fill="none" stroke="black" stroke-width="1.5" stroke-dasharray="6,3" />

<text x="230" y="185" font-family="sans-serif" font-size="10">Cycloidal (dashed)</text>

<circle cx="70" cy="250" r="3" fill="black" />
<circle cx="580" cy="60" r="3" fill="black" />
</svg>

### Practical Design Notes

- **Modern default for custom cams**: because polynomial motion laws can be tailored to any required boundary condition set, computer-aided cam design software commonly uses polynomial (particularly 3-4-5 or higher-order) formulations as the default approach, rather than restricting the designer to the fixed-form standard laws
- **Matching non-dwell boundaries**: polynomial motion is essential when a cam segment must blend into an adjoining segment that is not a dwell (i.e., has nonzero velocity or acceleration at the shared boundary), since the fixed-form standard laws are derived assuming zero boundary velocity/acceleration and cannot directly accommodate arbitrary nonzero boundary values without modification
- **Diminishing returns at very high polynomial degree**: while higher-degree polynomials can match more boundary derivatives, each additional continuity order imposed generally increases peak acceleration and jerk within the stroke (per the trade-off discussed above), so designers typically select the lowest polynomial degree that satisfies the actual vibration/smoothness requirement of the application rather than defaulting to the highest achievable continuity order
- **Numerical evaluation**: unlike the standard trigonometric motion laws, polynomial motion laws are evaluated directly as polynomial expressions, which is computationally efficient and well-suited to real-time cam profile generation or CNC-based cam manufacturing toolpath calculation

### Related Topics

- Simple harmonic follower motion
- Cycloidal follower motion
- Uniform velocity follower motion
- Jerk and its role in high-speed mechanism vibration
- Cam profile synthesis and analytical/graphical layout methods
- Pressure angle and cam sizing