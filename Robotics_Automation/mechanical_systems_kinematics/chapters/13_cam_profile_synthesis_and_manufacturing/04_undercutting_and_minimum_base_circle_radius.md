## Undercutting and Minimum Base Circle Radius

### Overview

Undercutting is a geometric failure condition in roller-follower cam design that occurs when the theoretical pitch curve's local radius of curvature becomes smaller than the roller's radius at some point along the cam profile, making it physically impossible for the actual cam surface (the envelope of the roller in all its positions) to reproduce the intended motion at that location. Because the minimum radius of curvature of the pitch curve depends on the base circle radius, motion law, stroke, and rise/return duration, avoiding undercutting typically drives a **minimum required base circle radius** for a given roller size and motion specification — one of the central sizing calculations in cam design.

**Key Points**

- Undercutting occurs specifically where the pitch curve's radius of curvature $\rho(\theta)$ on a convex portion of the profile is smaller than the roller radius $R_r$; the physical symptom is a cusp, self-intersection, or "dig-in" in the theoretical envelope construction, indicating the roller cannot trace the intended path
- Because a larger base circle radius generally increases the pitch curve's radius of curvature everywhere (for a fixed motion law and stroke), increasing $R_0$ is the standard remedy for undercutting, establishing a **minimum base circle radius** below which the specified roller and motion combination cannot be physically realized
- Undercutting is purely a geometric/kinematic constraint (about whether the specified motion can be physically produced at all with the given roller size), distinct from force-related constraints like pressure angle or follower jump, though all three are typically evaluated together during cam sizing

### The Geometric Origin of Undercutting

For a roller follower, the actual cam profile is the envelope of a family of circles (each representing the roller at one angular position) centered along the pitch curve. If the pitch curve turns more sharply (has a smaller radius of curvature) than the roller itself at some point, the roller — which cannot become "smaller than itself" to trace a sharper turn — cannot follow the pitch curve exactly; instead, the envelope construction develops a **cusp** (a sharp point where the curve direction reverses abruptly) or, in more severe cases, a **self-intersecting loop**, where the mathematically constructed profile crosses over itself.

Physically, if such a cam were manufactured by simply grinding to the mathematically computed (flawed) envelope, the resulting surface would have a portion of the intended profile effectively cut away (undercut) by the tool/roller geometry, removing material that was needed to produce the specified motion — the follower would then fail to achieve the full prescribed displacement at that point in the cycle, producing motion that departs from the design intent, typically with an abrupt, uncontrolled jump in the actual follower position as the roller crosses the flawed region.

### The Undercutting Criterion

Using the radius of curvature formula for the pitch curve (as introduced in Analytical Cam Profile Synthesis):

$$\rho(\theta) = \frac{\left[x'(\theta)^2 + y'(\theta)^2\right]^{3/2}}{x'(\theta)y''(\theta) - y'(\theta)x''(\theta)}$$

undercutting is avoided if and only if, at every angular position where the pitch curve is convex (as seen by the roller), the roller radius satisfies:

$$R_r < \rho(\theta) \quad \text{for all relevant } \theta$$

or, expressed in terms of the critical worst-case value:

$$R_r < \rho_{min}$$

where $\rho_{min}$ is the smallest radius of curvature occurring on any convex portion of the pitch curve across the full cam cycle. In practice, $\rho_{min}$ typically occurs near the point of maximum negative acceleration (the sharpest "bending away" of the pitch curve), which for many standard motion laws corresponds to a specific, calculable point within the rise or return segment.

### Approximate Relationship for a Radial Translating Follower

For a radial translating roller follower, an approximate (and commonly used, particularly for initial sizing) relationship for the pitch curve's radius of curvature is:

$$\rho(\theta) \approx R_0 + s(\theta) + \frac{d^2s}{d\theta^2}$$

This shows directly that the radius of curvature depends on the base circle radius $R_0$ plus the current displacement $s(\theta)$ plus the second derivative (acceleration-like term) $d^2s/d\theta^2$. Because $d^2s/d\theta^2$ becomes strongly negative during deceleration phases of the motion law (approaching the cam profile "curving back" sharply), the minimum $\rho$ tends to occur where the negative acceleration term is largest in magnitude, potentially driving $\rho$ close to or below zero (a mathematically degenerate, physically impossible pitch curve) if $R_0$ is too small relative to the motion law's peak negative $d^2s/d\theta^2$.

[Inference] This approximate relationship is generally used as a first-pass sizing check specifically because it is straightforward to evaluate directly from the motion law's known displacement and acceleration equations without requiring the full parametric curvature formula; the exact curvature formula should still be used for final verification, since the approximation's accuracy can degrade for large offsets or highly curved profiles, and different references present the approximation with varying levels of additional correction terms depending on the specific follower geometry being modeled.

### Deriving Minimum Base Circle Radius

Rearranging the undercutting-avoidance condition to solve directly for the required base circle radius, using the approximate curvature relationship above and evaluating at the critical angle where $d^2s/d\theta^2$ is most negative:

$$R_0 \geq R_r - s(\theta_{crit}) - \frac{d^2s}{d\theta^2}\bigg|_{\theta_{crit}}$$

This provides a direct, calculable **minimum base circle radius** for a given roller size, motion law, stroke, and rise/return duration — one of the standard sizing outputs of the cam design process, typically computed together with (and cross-checked against) the pressure-angle-driven minimum base circle sizing discussed in Pressure Angle Considerations, since both constraints independently push toward a larger base circle and the final $R_0$ selection must satisfy whichever constraint is more restrictive for the specific design.

### Comparison: Undercutting Constraint vs. Pressure Angle Constraint

| Aspect | Undercutting Constraint | Pressure Angle Constraint |
| --- | --- | --- |
| Fundamental nature | Geometric — can the roller physically trace the profile at all | Force-related — how much side load is generated at the follower guide |
| Governing quantity | Radius of curvature $\rho(\theta)$ vs. roller radius $R_r$ | Angle $\alpha(\theta)$ between motion direction and contact normal |
| Typical remedy | Increase $R_0$, or reduce $R_r$ | Increase $R_0$, adjust offset, or change motion law |
| Consequence if violated | Physically impossible profile: cusp/self-intersection, motion distortion | Excessive friction, wear, or binding — motion still geometrically achievable but poorly |
| Independent of roller size? | No — directly depends on $R_r$ | Not directly a function of $R_r$ (for a point/knife-edge idealization) |

Both constraints are evaluated together during cam sizing because they frequently (though not always) push toward the same corrective action — a larger base circle radius — but they represent conceptually distinct failure modes: undercutting is a question of geometric feasibility, while excessive pressure angle is a question of force transmission quality in an otherwise geometrically valid profile.

### Undercutting Envelope Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="22" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Undercutting: Roller Larger Than Pitch Curve Radius of Curvature (svg_diagram)</text>

<path d="M 100 250 C 160 150, 260 90, 320 90 C 380 90, 420 130, 440 180" fill="none" stroke="black" stroke-width="1.5" stroke-dasharray="5,3" />

<text x="150" y="130" font-family="sans-serif" font-size="11">Pitch curve (sharp local turn)</text>

<circle cx="320" cy="90" r="45" fill="none" stroke="black" stroke-width="1" stroke-dasharray="2,2" />
<text x="320" y="60" text-anchor="middle" font-family="sans-serif" font-size="10">Roller (radius R_r &gt; ρ_min)</text>

<path d="M 275 130 C 300 60, 340 55, 365 70 C 385 90, 355 130, 320 140 C 290 145, 260 160, 275 130 Z" fill="none" stroke="black" stroke-width="2.5" />

<text x="320" y="175" text-anchor="middle" font-family="sans-serif" font-size="11">Resulting envelope: cusp / self-intersection (undercut region)</text>

<circle cx="365" cy="70" r="4" fill="black" />
<text x="400" y="65" font-family="sans-serif" font-size="10">Cusp point</text>
</svg>

### Base Circle Sizing Decision Flow

```mermaid
flowchart TD
    A["Given: motion law, stroke h, rise/return duration beta, desired roller radius R_r"] --> B["Compute displacement s(theta) and acceleration d2s/d(theta^2) across full cycle"]
    B --> C["Identify theta_crit where d2s/d(theta^2) is most negative (sharpest convex turn)"]
    C --> D["Compute required minimum R0 from undercutting criterion: R0 >= R_r - s(theta_crit) - d2s/d(theta^2)|crit"]
    D --> E["Compute required minimum R0 from pressure angle criterion (see Pressure Angle Considerations)"]
    E --> F{"Which R0 requirement is larger?"}
    F -->|"Undercutting-driven R0 larger"| G["Use undercutting-driven R0 as governing minimum"]
    F -->|"Pressure-angle-driven R0 larger"| H["Use pressure-angle-driven R0 as governing minimum"]
    G --> I["Verify final design: recompute rho(theta) and alpha(theta) with selected R0 to confirm both constraints satisfied"]
    H --> I
```

### Practical Design Notes

- **Roller size vs. base circle trade-off**: for a fixed motion specification, a smaller roller reduces the minimum required base circle radius (since $R_r$ appears directly in the undercutting criterion), but a smaller roller also has lower load capacity and higher contact (Hertzian) stress for a given transmitted force — so roller size selection is itself a trade-off between allowable base circle size and roller load capacity, not a free parameter to be minimized without consequence
- **Motion law choice affects the undercutting-driven minimum base circle**: because different motion laws have different peak negative acceleration magnitudes for the same stroke and duration (as established in the individual motion law sections), switching motion laws can shift the undercutting-driven minimum base circle radius up or down, providing another lever (beyond directly increasing $R_0$ or decreasing $R_r$) for managing this constraint
- **Verification with exact curvature formula**: while the approximate relationship $\rho \approx R_0 + s + d^2s/d\theta^2$ is useful for quick initial sizing, final designs — particularly those with offset followers or oscillating followers, where the approximation is less directly applicable — should be verified using the full parametric radius of curvature formula to confirm no undercutting occurs anywhere in the actual cycle
- **Undercutting is a hard geometric limit, not a graduated risk**: unlike pressure angle (where exceeding a guideline limit degrades performance progressively) or follower jump (which depends on operating speed and can be avoided by simply running slower), undercutting represents an absolute geometric infeasibility of the specified roller/motion/base-circle combination — there is no "operating within a margin of acceptable undercutting"; the combination either produces a valid profile or it does not

### Related Topics

- Analytical cam profile synthesis
- Pressure angle considerations
- Graphical cam profile layout
- Classification of cams and followers
- Polynomial and higher-order motion curves
- Follower jump and force closure