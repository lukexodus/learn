## Uniform Velocity Follower Motion

### Overview

Uniform velocity follower motion (also called constant velocity motion or straight-line motion) is a cam-follower displacement law in which the follower moves through its rise or return stroke at a constant velocity, producing a displacement diagram that is a straight line plotted against cam angle. While mechanically the simplest motion law to describe and lay out, uniform velocity motion produces theoretically infinite (or, in practice, extremely large) acceleration at the very start and end of the stroke, making it unsuitable for direct use in most real cam applications without modification.

**Key Points**

- The displacement-vs-cam-angle relationship for uniform velocity motion is perfectly linear, giving constant follower velocity throughout the stroke
- Acceleration is theoretically zero throughout the stroke except at the two boundary instants (start and end), where it is theoretically infinite — an unavoidable mathematical consequence of an abrupt change in velocity (a velocity discontinuity produces an acceleration impulse)
- Because of these boundary discontinuities, pure uniform velocity motion is rarely used unmodified in practice; it typically appears only as the constant-velocity center segment of a **modified** motion law, blended with a different motion type (commonly parabolic or simple harmonic) near each boundary to eliminate the acceleration singularity

### Displacement, Velocity, and Acceleration Equations

For a rise of total displacement $h$ occurring over a cam rotation angle $\beta$ (measured in radians), with $\theta$ the instantaneous cam angle from the start of the rise ($0 \leq \theta \leq \beta$):

**Displacement**:

$$s(\theta) = h \cdot \frac{\theta}{\beta}$$

**Velocity** (with respect to cam angle, often expressed as $ds/d\theta$, or with respect to time using $\omega = d\theta/dt$ as the cam's angular velocity):

$$\frac{ds}{d\theta} = \frac{h}{\beta} \quad \text{(constant)}$$



$$v(t) = \frac{ds}{dt} = \frac{h}{\beta}\omega \quad \text{(constant, since } \omega \text{ is constant)}$$

**Acceleration**:

$$a(t) = \frac{dv}{dt} = 0 \quad \text{for } 0 < \theta < \beta$$

except at the two instants $\theta = 0$ and $\theta = \beta$, where the velocity jumps discontinuously from zero (during the preceding dwell) to $\frac{h}{\beta}\omega$ (at the start of the constant-velocity segment), and correspondingly back to zero at the end. This instantaneous velocity change corresponds mathematically to a Dirac delta function in acceleration — an infinite spike of zero duration — which in a real, non-rigid mechanical system manifests as a very large but finite shock load, limited in practice by the elasticity, damping, and finite response time of the actual follower, spring, and connected components.

### Why the Boundary Discontinuity Matters

In real cam-follower systems, the follower and its associated mass (valve, roller, linkage) have finite mass and the connecting members have finite stiffness (never perfectly rigid). An idealized infinite acceleration therefore translates into:

- **Shock loading**: a very high, short-duration force spike at each dwell-to-rise and rise-to-dwell transition, since $F = ma$ and even a large finite $a$ (approximating the theoretical infinity, bounded by real system compliance) combined with the follower's mass produces substantial transient force
- **Vibration excitation**: the abrupt velocity change excites the natural frequencies of the follower train (spring, valve, linkage), potentially causing follower bounce, noise, and accelerated fatigue wear at the cam-follower interface and in the follower support structure
- **Practical speed limitation**: because the severity of the shock scales with the cam's rotational speed (higher $\omega$ increases the velocity magnitude and hence the effective size of the discontinuity's impulse), pure uniform velocity motion becomes progressively less tolerable as operating speed increases, restricting its practical unmodified use to very low-speed applications

[Inference] In practice, pure (unmodified) uniform velocity motion is generally reserved for very low-speed or manually operated cam mechanisms where the resulting shock is negligible at the achievable speed, since almost any moderate- or high-speed application requires blending in an acceleration-continuous segment near the boundaries; the specific speed threshold below which pure uniform velocity remains acceptable depends on the follower mass, system stiffness, and acceptable noise/wear levels of the particular design, rather than on a fixed universal limit.

### The Modified Uniform Velocity Motion Law

To make constant-velocity motion practically usable, the **modified uniform velocity** (or **modified constant velocity**) motion law blends a short parabolic (constant acceleration/deceleration) segment at the start and end of the stroke with a straight-line, constant-velocity segment through the middle portion. This construction:

1. Begins with a parabolic acceleration segment from the dwell (zero velocity) up to the target constant velocity, ensuring velocity — not just displacement — is continuous at the transition
2. Maintains that constant velocity through the middle of the stroke, exactly as in pure uniform velocity motion
3. Ends with a matching parabolic deceleration segment, bringing velocity smoothly back to zero at the following dwell

This blended profile eliminates the velocity discontinuity (and hence the acceleration impulse) at both boundaries, while retaining most of the simplicity and the characteristic constant-velocity behavior through the bulk of the stroke. The parabolic transition segments are the same motion law used independently as "constant acceleration" or "parabolic" motion (see the corresponding follower motion law for its own governing equations), applied here only near the boundaries rather than through the whole stroke.

### Comparison with Other Basic Motion Laws

| Motion Law | Velocity Profile | Acceleration Continuity | Boundary Behavior |
| --- | --- | --- | --- |
| Uniform velocity (unmodified) | Constant (straight line) | Discontinuous (infinite spikes at boundaries) | Poor — high shock |
| Parabolic (constant acceleration) | Linear ramp up/down | Discontinuous (step change) | Moderate — finite jerk discontinuity |
| Simple harmonic motion | Sinusoidal | Continuous displacement/velocity; acceleration continuous within stroke but can have finite step at dwell boundary depending on adjacent segment | Better, though not universally jerk-continuous at dwell junctions |
| Cycloidal | Sinusoidal-derived, zero acceleration at both boundaries | Fully continuous through zero at both ends | Best — smoothest of the common standard laws |

Uniform velocity motion's chief practical role, given its own boundary limitations, is as the constant-rate central segment within a modified/blended profile, or in genuinely low-speed contexts where its simplicity of layout and calculation outweighs its motion-quality drawbacks.

### Displacement, Velocity, and Acceleration Diagrams (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380">
<text x="320" y="22" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Uniform Velocity Motion: s, v, a vs. Cam Angle (svg_diagram)</text>
<line x1="70" y1="100" x2="600" y2="100" stroke="gray" stroke-width="0.5" />
<line x1="70" y1="60" x2="70" y2="110" stroke="black" stroke-width="1.5" />
<line x1="70" y1="105" x2="600" y2="105" stroke="black" stroke-width="1.5" />
<path d="M 70 100 L 600 60" fill="none" stroke="black" stroke-width="2.5" />
<text x="20" y="80" font-family="sans-serif" font-size="12">s</text>
<text x="600" y="120" font-family="sans-serif" font-size="10" text-anchor="end">θ (0 to β)</text>
<line x1="70" y1="220" x2="70" y2="170" stroke="black" stroke-width="1.5" />
<line x1="70" y1="215" x2="600" y2="215" stroke="black" stroke-width="1.5" />
<line x1="70" y1="180" x2="595" y2="180" stroke="black" stroke-width="2.5" />
<line x1="65" y1="215" x2="70" y2="180" stroke="black" stroke-width="2.5" stroke-dasharray="1,1" />
<line x1="595" y1="180" x2="600" y2="215" stroke="black" stroke-width="2.5" stroke-dasharray="1,1" />
<text x="20" y="195" font-family="sans-serif" font-size="12">v</text>
<line x1="70" y1="340" x2="70" y2="290" stroke="black" stroke-width="1.5" />
<line x1="70" y1="315" x2="600" y2="315" stroke="black" stroke-width="1.5" />
<line x1="72" y1="315" x2="72" y2="295" stroke="black" stroke-width="2" marker-end="url(#ar1)" />
<line x1="598" y1="315" x2="598" y2="335" stroke="black" stroke-width="2" marker-end="url(#ar2)" />
<line x1="80" y1="315" x2="590" y2="315" stroke="black" stroke-width="2.5" />
<text x="20" y="315" font-family="sans-serif" font-size="12">a</text>
<text x="90" y="290" font-family="sans-serif" font-size="10">+∞ (spike)</text>
<text x="500" y="352" font-family="sans-serif" font-size="10">−∞ (spike)</text>
</svg>

### Motion Law Selection Logic

```mermaid
flowchart TD
    A["Need a rise/return segment on the follower displacement diagram"] --> B{"Is pure uniform velocity motion being considered?"}
    B -->|"Yes"| C["Check: acceleration is infinite (impulsive) at both boundaries"]
    C --> D{"Operating speed and follower mass low enough that shock is acceptable?"}
    D -->|"Yes, low speed"| E["Pure uniform velocity acceptable for this application"]
    D -->|"No, moderate/high speed"| F["Use modified uniform velocity: parabolic blend segments at both boundaries"]
    F --> G["Constant-velocity center retained; velocity now continuous at both transitions"]
```

### Practical Design Notes

- **Layout simplicity**: because the displacement diagram is a straight line, uniform velocity motion is the simplest motion law to lay out graphically or calculate by hand, which historically made it attractive before computer-aided cam design became standard
- **Use in modified profiles**: even in modern cam design, the constant-velocity segment retains value as the central portion of a modified motion law when a genuinely constant follower speed through the bulk of the stroke is functionally desirable (for example, where the follower drives a process requiring uniform linear speed, such as certain feeding or metering mechanisms), provided the boundary segments are properly blended
- **Never specify without boundary treatment for moderate/high speed**: a common design error is specifying pure uniform velocity motion without recognizing the acceleration discontinuity; any cam intended for continuous operation above very low speed should use the modified (parabolic-blended) form, or a different motion law entirely (simple harmonic or cycloidal) if constant velocity through the stroke is not itself a functional requirement

### Related Topics

- Classification of cams and followers
- Parabolic (constant acceleration) follower motion
- Simple harmonic follower motion
- Cycloidal follower motion
- Pressure angle and cam sizing
- Follower jump and force-closed system dynamics