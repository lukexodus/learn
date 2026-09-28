## Simple Harmonic Follower Motion

### Overview

Simple harmonic motion (SHM) is a cam-follower displacement law in which the follower's displacement varies sinusoidally with cam angle, reproducing the same mathematical form as the motion of a point projected from uniform circular motion onto a diameter. It is one of the most widely used standard cam motion laws, offering continuous velocity and generally smoother acceleration behavior than uniform velocity or parabolic motion, though it retains a specific acceleration discontinuity at each dwell junction that limits its suitability at higher speeds compared to cycloidal motion.

**Key Points**

- Follower displacement follows a cosine-based function of cam angle, derived directly from the projection of uniform circular motion, giving the motion law its name
- Displacement and velocity are continuous throughout the stroke and at the boundaries (matching zero velocity at each adjoining dwell), but acceleration has a **finite, nonzero value at each boundary**, producing a step discontinuity in acceleration (a finite jerk impulse) at the transition to/from a dwell
- SHM's acceleration profile is a pure cosine curve, symmetric about the stroke midpoint, with maximum acceleration magnitude at the very start/end of the stroke and zero acceleration at the midpoint

### Geometric Origin: Projection of Circular Motion

Simple harmonic motion for a cam follower is derived by imagining a point moving at constant angular velocity around a circle of radius $h/2$ (half the total follower stroke), and projecting that point's position onto a diameter. As the imaginary point completes half a revolution around the circle, the projection sweeps from one extreme of the diameter to the other — exactly matching a full rise (or return) of the follower through displacement $h$.

### Displacement, Velocity, and Acceleration Equations

For a rise of total displacement $h$ over cam angle $\beta$ (with $\theta$ measured from the start of the rise, $0 \leq \theta \leq \beta$), the standard simple harmonic motion equations are:

**Displacement**:

$$s(\theta) = \frac{h}{2}\left[1 - \cos\left(\frac{\pi\theta}{\beta}\right)\right]$$

**Velocity** (with respect to cam angle; multiply by cam angular velocity $\omega$ for velocity with respect to time):

$$\frac{ds}{d\theta} = \frac{\pi h}{2\beta}\sin\left(\frac{\pi\theta}{\beta}\right)$$

**Acceleration**:

$$\frac{d^2s}{d\theta^2} = \frac{\pi^2 h}{2\beta^2}\cos\left(\frac{\pi\theta}{\beta}\right)$$

**Maximum velocity**, occurring at the stroke midpoint ($\theta = \beta/2$):

$$v_{max} = \frac{\pi h}{2\beta}\omega$$

**Maximum acceleration magnitude**, occurring at the two boundaries ($\theta = 0$ and $\theta = \beta$):

$$a_{max} = \frac{\pi^2 h}{2\beta^2}\omega^2$$

### The Boundary Acceleration Discontinuity

At $\theta = 0$ (the very start of the rise, immediately following a dwell), the acceleration equation above evaluates to its maximum positive value $+a_{max}$, not zero. Since the preceding dwell segment has zero acceleration throughout, this produces a **step discontinuity in acceleration** exactly at the dwell-to-rise transition — the acceleration jumps abruptly from $0$ to $+a_{max}$. An analogous abrupt jump occurs at the rise-to-dwell transition at $\theta = \beta$, where acceleration steps from $-a_{max}$ down to $0$.

This step change in acceleration corresponds to a finite (rather than infinite) but nonzero **jerk impulse** — jerk being the rate of change of acceleration — at each boundary. While far less severe than the infinite acceleration spike of unmodified uniform velocity motion, this jerk discontinuity is still a recognized source of vibration excitation, particularly significant at higher cam speeds, and is the primary motivation for preferring cycloidal motion (which achieves full acceleration continuity, including zero acceleration at the boundaries) in high-speed applications.

[Inference] The severity of vibration and noise resulting from SHM's boundary jerk discontinuity generally scales with cam speed and the follower system's mass and stiffness characteristics, which is broadly why SHM is commonly regarded as well-suited to moderate-speed applications while cycloidal motion is often preferred at higher speeds; the specific speed at which this trade-off becomes decisive depends on the particular follower train's dynamic characteristics rather than a fixed universal threshold.

### Displacement Curve Shape and Symmetry

The SHM displacement curve is symmetric about the stroke's midpoint: the rate of displacement change is slowest near the boundaries (where velocity approaches zero, matching the adjoining dwell) and fastest at the midpoint (maximum velocity). This symmetric, smoothly rounded displacement curve is one reason SHM has historically been popular — it is straightforward to lay out using the classic graphical construction (dividing a semicircle into equal angular increments and projecting onto the stroke axis), a method that predates widespread computer-based cam design and remains a standard illustrative technique in cam layout instruction.

### Comparison with Other Standard Motion Laws

| Motion Law | Displacement Curve | Boundary Acceleration | Max Acceleration (relative) | Typical Speed Suitability |
| --- | --- | --- | --- | --- |
| Uniform velocity (unmodified) | Straight line | Infinite (impulsive) | Undefined/impulsive | Very low speed only |
| Parabolic (constant accel.) | Two parabolic arcs | Finite, discontinuous step | Lowest of common smooth laws | Low-moderate speed |
| Simple harmonic (SHM) | Cosine-based | Finite, discontinuous step (nonzero at boundary) | Moderate | Moderate speed |
| Cycloidal | Sinusoidal-derived | Continuous, zero at boundary | Highest peak value among these | High speed |

Among these, SHM occupies a middle position: it eliminates the severe infinite-acceleration problem of uniform velocity motion and generally provides smoother motion than basic parabolic motion, but it does not achieve the full acceleration continuity of cycloidal motion, trading some high-speed smoothness for a comparatively simpler mathematical form and layout procedure.

### Displacement, Velocity, and Acceleration Diagrams (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380">
<text x="320" y="22" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Simple Harmonic Motion: s, v, a vs. Cam Angle (svg_diagram)</text>
<line x1="70" y1="105" x2="600" y2="105" stroke="black" stroke-width="1.5" />
<line x1="70" y1="60" x2="70" y2="110" stroke="black" stroke-width="1.5" />
<path d="M 70 100 C 200 100, 250 60, 335 60 C 420 60, 470 100, 600 100" fill="none" stroke="black" stroke-width="2.5" />
<text x="20" y="80" font-family="sans-serif" font-size="12">s</text>
<line x1="70" y1="215" x2="600" y2="215" stroke="black" stroke-width="1.5" />
<line x1="70" y1="170" x2="70" y2="220" stroke="black" stroke-width="1.5" />
<path d="M 70 215 C 200 215, 260 165, 335 165 C 410 165, 470 215, 600 215" fill="none" stroke="black" stroke-width="2.5" />
<text x="20" y="195" font-family="sans-serif" font-size="12">v</text>
<text x="330" y="155" font-family="sans-serif" font-size="10" text-anchor="middle">v_max at midpoint</text>
<line x1="70" y1="315" x2="600" y2="315" stroke="black" stroke-width="1.5" />
<line x1="70" y1="270" x2="70" y2="360" stroke="black" stroke-width="1.5" />
<path d="M 70 275 C 150 280, 250 315, 335 315 C 420 315, 520 350, 600 355" fill="none" stroke="black" stroke-width="2.5" />
<circle cx="70" cy="275" r="3" fill="black" />
<circle cx="600" cy="355" r="3" fill="black" />
<text x="20" y="295" font-family="sans-serif" font-size="12">a</text>
<text x="90" y="265" font-family="sans-serif" font-size="10">+a_max (step from 0)</text>
<text x="470" y="370" font-family="sans-serif" font-size="10">−a_max (step to 0)</text>
</svg>

### SHM Boundary Behavior Flow

```mermaid
flowchart TD
    A["Cam follower approaches end of preceding dwell: velocity = 0, acceleration = 0"] --> B["Rise segment begins at theta = 0: SHM equation gives acceleration = +a_max immediately"]
    B --> C["Step discontinuity in acceleration: jump from 0 to +a_max at the boundary"]
    C --> D["Acceleration decreases smoothly through the stroke, reaching 0 at midpoint (theta = beta/2)"]
    D --> E["Acceleration continues to -a_max approaching theta = beta"]
    E --> F["Rise ends: velocity returns smoothly to 0, but acceleration steps abruptly from -a_max to 0 entering the next dwell"]
    F --> G["Result: velocity is continuous throughout; acceleration has finite step discontinuities at both dwell junctions"]
```

### Practical Design Notes

- **Common use case**: SHM is frequently specified for moderate-speed cam applications (certain valve trains, general machinery cam-actuated linkages) where its smoother behavior relative to parabolic or uniform-velocity motion is sufficient, without requiring the added complexity or higher peak acceleration sometimes associated with a full cycloidal specification
- **Graphical layout method**: the classical semicircle-projection construction for SHM remains a standard teaching tool for understanding cam displacement diagram construction, since it visually demonstrates how a rotating reference circle's projection generates the sinusoidal displacement curve
- **Not appropriate where boundary jerk must be minimized**: for high-speed applications, or where minimizing vibration/noise at dwell transitions is a priority, cycloidal motion (or another motion law engineered for full acceleration continuity) is generally preferred over SHM specifically because of the boundary acceleration step described above
- **Dwell-rise-dwell vs. rise-fall without dwell**: SHM's boundary acceleration discontinuity is only an issue at transitions into or out of a dwell (zero acceleration); if a cam profile transitions directly from a rise to a return without an intervening dwell, the acceleration matching requirement at that junction differs and must be checked separately based on the specific adjoining motion laws used

### Related Topics

- Classification of cams and followers
- Uniform velocity follower motion
- Parabolic (constant acceleration) follower motion
- Cycloidal follower motion
- Pressure angle and cam sizing
- Jerk and its role in high-speed mechanism vibration