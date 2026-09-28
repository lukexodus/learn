## The Scotch Yoke Mechanism

### Conceptual Foundation

The Scotch yoke mechanism is a specialized slider-crank variant that converts uniform rotary motion into exactly **simple harmonic** reciprocating motion, in contrast to the standard slider-crank mechanism, which produces an approximately harmonic but not exactly sinusoidal output. It replaces the connecting rod of the standard slider-crank with a sliding pin-and-slot (yoke) arrangement, eliminating the connecting-rod-angularity effect that causes the standard mechanism's output to deviate from pure sinusoidal motion.

### Mechanism Topology

- $O$ — fixed crank center
- $A$ — crank pin, $OA = r$ (crank radius)
- Yoke — a rigid frame containing a straight slot, constrained to translate along a fixed straight guide (typically perpendicular to the direction in which the crank pin's slot-contact constraint acts)
- The crank pin $A$ engages a sliding block that rides within the yoke's slot; as the crank rotates, pin $A$ traces a circle, and the slot (oriented perpendicular to the yoke's direction of travel) allows the pin to slide laterally within the slot while forcing the yoke itself to translate purely along its constrained axis

**Critical distinction from the standard slider-crank:** there is no connecting rod of fixed length linking the crank pin to the output slider. Instead, the yoke's slot geometry directly constrains the output displacement to be exactly the projection of the crank pin's circular motion onto the yoke's travel axis — equivalent to a connecting rod of **infinite length**.

### Position, Velocity, and Acceleration — Exact Closed Form

Because the yoke's slot always remains perpendicular to its own travel direction, the output displacement is simply the crank pin's coordinate along the direction of yoke travel:

$$x(\theta) = r\cos\theta$$

where $\theta = \omega t$ is the crank angle (with $\omega$ the constant crank angular velocity).

**Velocity** (first time derivative):

$$v = \dot{x} = -r\omega\sin\theta$$

**Acceleration** (second time derivative):

$$a = \ddot{x} = -r\omega^2\cos\theta$$

**This is exact simple harmonic motion** — no approximation, no connecting-rod-ratio correction term, and no higher-harmonic ($\cos2\theta$, $\cos3\theta$, etc.) content of any kind. This is the single most important distinguishing mathematical property of the Scotch yoke relative to every other slider-crank variant covered in this chapter.

**Direct comparison to the standard slider-crank's approximate result:**

$$a_{standard} \approx -r\omega^2\left(\cos\theta + \lambda\cos2\theta\right), \qquad \lambda = r/l$$

**[Inference]** The Scotch yoke's exact result is recovered from the standard slider-crank formula in the limiting case $\lambda \to 0$ (i.e., connecting rod length $l \to \infty$), since the second-harmonic term $\lambda\cos2\theta$ vanishes entirely — this is the precise mathematical sense in which the Scotch yoke is equivalent to "a slider-crank with an infinitely long connecting rod," and it is why the Scotch yoke produces zero secondary-harmonic content while the standard slider-crank always retains some, however small $\lambda$ becomes.

### Derivation via the Rotating Vector / Projection Argument

**[Inference]** An alternative and arguably more direct derivation avoids the connecting-rod limit argument entirely: since the slot mechanically forces the yoke's position to equal the projection of the rotating crank pin onto the fixed travel axis at every instant (by the geometric definition of the slot-and-pin constraint, independent of any connecting-rod length concept), the position function $x(\theta)=r\cos\theta$ follows directly and exactly from the geometry of uniform circular motion projected onto a diameter — familiar from the standard trigonometric definition of simple harmonic motion as the projection of uniform circular motion. This derivation makes clear why the result is exact rather than approximate: no connecting-rod angularity ever enters the geometry at all.

### Worked Example

**Given:** Crank radius $r = 50\ \text{mm}$, constant crank angular velocity $\omega = 40\ \text{rad/s}$, crank angle $\theta = 60°$.

**Step 1 — Position:**

$$x = r\cos\theta = 50\cos(60°) = 50(0.5) = 25\ \text{mm}$$

**Step 2 — Velocity:**

$$v = -r\omega\sin\theta = -50(40)\sin(60°) = -2000(0.8660) = -1732.1\ \text{mm/s}$$

**Step 3 — Acceleration:**

$$a = -r\omega^2\cos\theta = -50(40)^2\cos(60°) = -50(1600)(0.5) = -40{,}000\ \text{mm/s}^2 = -40\ \text{m/s}^2$$

**Peak values** (occurring at $\theta = 90°$ for velocity, $\theta = 0°$ or $180°$ for acceleration):

$$v_{max} = r\omega = 50(40) = 2000\ \text{mm/s} = 2.0\ \text{m/s}$$



$$a_{max} = r\omega^2 = 50(1600) = 80{,}000\ \text{mm/s}^2 = 80\ \text{m/s}^2$$

These peak values follow directly and exactly from the simple harmonic motion relations — no correction factor is needed at any crank angle, unlike the standard slider-crank, where peak acceleration deviates from the simple $r\omega^2$ value by an amount depending on $\lambda$.

### Diagram: Scotch Yoke Mechanism Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 400">
<text x="300" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Scotch Yoke Mechanism (svg_diagram)</text>

<circle cx="220" cy="220" r="4" fill="#000" />
<text x="200" y="245" font-size="12">O</text>

<circle cx="220" cy="220" r="80" fill="none" stroke="#999" stroke-width="1" stroke-dasharray="2,2" />

<line x1="220" y1="220" x2="277" y2="163" stroke="#1a6dd8" stroke-width="3" />
<circle cx="277" cy="163" r="5" fill="#1a6dd8" />
<text x="285" y="160" font-size="12" fill="#1a6dd8">A (crank pin)</text>

<line x1="277" y1="90" x2="277" y2="330" stroke="#1a8f3c" stroke-width="3" />
<text x="285" y="100" font-size="11" fill="#1a8f3c">slot (always vertical)</text>

<rect x="260" y="330" width="120" height="24" fill="none" stroke="#e08b00" stroke-width="2.5" />
<text x="270" y="372" font-size="11" fill="#e08b00">yoke (horizontal travel only)</text>

<line x1="80" y1="342" x2="520" y2="342" stroke="#999" stroke-width="1" stroke-dasharray="4,3" />

<line x1="277" y1="163" x2="277" y2="342" stroke="#d81a1a" stroke-width="1" stroke-dasharray="3,2" />
<text x="285" y="300" font-size="11" fill="#d81a1a">x = r·cos(θ)</text>


<text x="228" y="205" font-size="11" fill="#333">θ</text>

</svg>

### Comparison: Scotch Yoke vs. Standard Slider-Crank

| Aspect | Scotch Yoke | Standard Slider-Crank |
| --- | --- | --- |
| Output motion | Exact simple harmonic motion | Approximately harmonic; contains higher-harmonic content |
| Position | $x = r\cos\theta$ | $x = r\cos\theta + \sqrt{l^2 - r^2\sin^2\theta}$ |
| Acceleration | $a = -r\omega^2\cos\theta$ (exact, single harmonic) | $a \approx -r\omega^2(\cos\theta + \lambda\cos2\theta)$ (approximate, contains secondary harmonic) |
| Connecting rod | None (equivalent to infinite length) | Finite length $l$, ratio $\lambda = r/l$ matters |
| Mechanical complexity | Simpler in concept; requires a well-guided sliding pin-in-slot joint | Requires connecting rod with two pin joints |
| Sliding friction/wear | Sliding contact concentrated at the pin-in-slot interface, generally higher localized contact stress | Distributed across two rotating pin joints; often lower localized sliding velocity per joint |
| Typical application motivation | Where exact sinusoidal motion or compact axial packaging is specifically valuable | General-purpose reciprocating machinery (most engines, pumps, compressors) |

### Typical Applications

**Metering and pump mechanisms.** Where precisely sinusoidal reciprocating motion is functionally valuable (e.g., certain metering pumps, some vibration-testing and shaker-table mechanisms), the Scotch yoke's exact harmonic output is directly useful without requiring correction for higher-harmonic content.

**Valve actuators.** **[Inference]** Some rotary-to-linear valve actuator designs use a Scotch-yoke-type mechanism specifically because it provides a compact axial package (avoiding the extended envelope a connecting rod would require) while delivering smooth, well-characterized motion.

**Instructional and demonstration mechanisms.** Because the Scotch yoke's output motion is exactly described by elementary trigonometric functions, it is frequently used in kinematics education specifically to introduce simple harmonic motion concepts using a physically realizable mechanism, before progressing to the more algebraically involved (and only approximately harmonic) standard slider-crank.

**[Speculation]** Certain early mechanical and some specialized modern reciprocating-compressor designs have reportedly used Scotch-yoke arrangements specifically to reduce secondary-harmonic vibration content compared to standard slider-crank-based compressors, though verifying specific production examples would require consulting dedicated compressor-design literature rather than general kinematics references.

### Motion Characteristics Summary

```mermaid
flowchart TD
    A[Crank rotates at constant omega] --> B[Crank pin A traces circular path of radius r]
    B --> C[Pin engages sliding block within yoke slot]
    C --> D[Slot geometry forces yoke position to equal projection of A onto travel axis]
    D --> E[x = r cos theta: exact simple harmonic motion]
    E --> F[v = -r omega sin theta]
    F --> G[a = -r omega^2 cos theta]
    G --> H[No higher-harmonic content: single-frequency sinusoidal output]
```

### Common Pitfalls

- **Applying the standard slider-crank's approximate acceleration formula to a Scotch yoke:** the $\lambda\cos2\theta$ correction term is specific to a *finite-length* connecting rod; a Scotch yoke has no connecting rod at all, so its acceleration is the *exact* $-r\omega^2\cos\theta$ with no correction term to add — applying the standard formula's correction term to a Scotch yoke introduces a spurious, nonexistent harmonic.
- **Assuming the Scotch yoke and an "infinite connecting rod" slider-crank are merely similar rather than mathematically identical in their motion output:** the equivalence is exact in the limit $l \to \infty$ (equivalently $\lambda \to 0$), not merely approximate — this is a useful conceptual bridge for understanding *why* the Scotch yoke's motion is exactly harmonic, not just approximately so.
- **Overlooking the sliding-contact wear implications of the pin-in-slot joint:** because the Scotch yoke concentrates relative sliding motion at a single pin-in-slot interface (rather than distributing motion across two rotating pin joints as in a standard slider-crank), lubrication and wear considerations at that interface are often more significant in practical Scotch yoke designs than in an equivalent standard slider-crank.
- **Neglecting that the mechanism still requires a well-constrained straight-line guide for the yoke itself:** the exact harmonic result depends on the yoke's travel axis remaining truly linear and perpendicular to the slot at every instant; any compliance or misalignment in this guide introduces deviation from the ideal closed-form motion.

**Related Topics:**

- Kinematics of the offset slider-crank mechanism
- Analytical acceleration analysis by differentiation
- The Whitworth quick-return mechanism
- The crank-shaper mechanism
- Reciprocating engine primary and secondary inertia force analysis
- Simple harmonic motion fundamentals in mechanical systems