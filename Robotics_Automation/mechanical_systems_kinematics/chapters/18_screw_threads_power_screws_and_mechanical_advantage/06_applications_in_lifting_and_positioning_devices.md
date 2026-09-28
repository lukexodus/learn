## Applications in lifting and positioning devices


### Overview

Power screws (Acme, square, buttress), ball screws, roller screws, and their differential/compound variants are the core motion-conversion element in a wide range of lifting and precision-positioning devices. The selection among these thread/mechanism types for a given application is driven by the trade-off already established in the mechanics of self-locking, efficiency, and load capacity: applications needing to **hold a static load safely** favor self-locking Acme/square screws, while applications needing **speed, precision, or repeated cycling** favor ball or roller screws with a separate holding brake.

This section surveys the major device categories and connects each to the specific screw mechanics that make it suitable.

### Lifting Devices

**Screw jacks (mechanical jacks):**

A screw jack raises a load using a single Acme-threaded screw rotated by a hand crank, worm-gear input, or motor. Screw jacks are the archetypal **self-locking** application: the thread lead angle and friction coefficient are deliberately chosen so that $\phi \geq \lambda$ (friction angle at least equal to the lead angle), ensuring the load cannot back-drive the screw and cause an uncontrolled descent if the operator releases the crank or if power is lost mid-lift.

- **Translating screw jacks:** the screw itself extends/retracts and rotates with the load.
- **Rotating screw jacks:** the screw rotates in place while a non-rotating translating tube (keyed to prevent rotation) carries the load, useful where the load itself cannot be allowed to rotate (e.g., supporting one corner of a large structure).

**Mechanical advantage of a screw jack** follows the standard power-screw torque relation. For a square thread raising load $W$:

$$T_{\text{raise}} = \frac{W d_m}{2}\left(\frac{L + \pi \mu d_m}{\pi d_m - \mu L}\right)$$

**Worked example:** A screw jack must raise $W = 20{,}000\text{ N}$, with mean diameter $d_m = 30\text{ mm}$, lead $L = 6\text{ mm}$ (single-start Acme), and $\mu = 0.13$ (dry, steel-on-bronze estimate).

$$T_{\text{raise}} = \frac{20{,}000 \times 0.030}{2}\left(\frac{0.006 + \pi(0.13)(0.030)}{\pi(0.030) - 0.13(0.006)}\right)$$



$$= 300 \left(\frac{0.006 + 0.01225}{0.0942 - 0.00078}\right) = 300 \left(\frac{0.01825}{0.0934}\right) \approx 58.6\text{ N·m}$$

[Unverified] This is a nominal estimate using representative $\mu$; actual jack torque specifications from manufacturers include additional collar/thrust-bearing friction not modeled here, and typically add a safety margin over the ideal torque calculation.

**Screw-type automotive/scissor jacks:** use a single Acme or trapezoidal screw with a mechanical linkage (scissor mechanism) that converts screw rotation into a larger vertical lift via a four-bar-type geometry, trading direct 1:1 axial travel for compactness — the screw itself still governs self-locking behavior and load-holding safety.

**Machine table/leveling jacks and adjustable machine feet:** small self-locking Acme screws used for fine leveling adjustments under heavy equipment, prioritizing load-holding stability over speed.

### Positioning Devices

**CNC machine tool axes (X/Y/Z linear stages):**

Ball screws (and increasingly planetary roller screws for heavy-duty machining centers) are the dominant linear actuator for CNC axes because:

- High efficiency (85–95%) minimizes motor sizing and heat generation for continuous, high-duty-cycle operation.
- Preloaded double-nut or lead-offset ball screws eliminate backlash, critical for positioning repeatability specified in microns.
- Because these screws are generally overhauling (non-self-locking, per the $\mu < \tan\lambda$ criterion covered under self-locking screw mechanics), the servo motor's holding torque (or an added electromagnetic brake on vertical Z-axes) must retain position — an important safety-critical distinction from the self-locking jack case.

**Robotics linear actuators:**

Ball screws paired with servo or stepper motors provide precise, repeatable linear motion in robotic arms, pick-and-place systems, and linear robot axes. Lead selection directly trades off speed versus resolution and holding torque requirement, following the same lead-angle relationships covered for power screws generally: a shorter lead gives finer resolution per motor step/revolution but requires higher rotational speed for a given linear speed.

**Optical and metrology positioning stages:**

Differential screw mechanisms (covered under differential and compound screw mechanics) are used in **micrometers**, fine-focus mechanisms on microscopes, and sub-micron positioning stages, where the difference-of-leads principle achieves resolution finer than any single practically-machined thread pitch.

**3D printers and additive manufacturing Z-axes:**

Lead screws (often simple Acme or trapezoidal, sometimes ball screws in higher-end machines) drive the vertical build platform or gantry, where self-locking behavior is often a convenient side benefit (holding the Z position without power when idle) even though it is not the primary design driver — speed and cost dominate the selection at the consumer/prosumer tier.

### Clamping and Tensioning Devices

**C-clamps, bench vises, toolmaker's vises:**

Single-start, self-locking Acme or square-thread screws, chosen specifically so clamping force is retained indefinitely without the operator continuing to apply torque — a direct application of the self-locking criterion.

**Turnbuckles (compound screw application):**

As covered under compound screw mechanics, turnbuckles use opposite-hand threads at each end of a central body to symmetrically tension rigging cables, guy wires, and structural tie-rods, with net closing rate equal to the sum of the two thread leads per revolution.

**C-frame and hydraulic-assist presses with screw override:**

Some press designs use a self-locking Acme screw as a manual backup or fine-positioning stage layered atop a primary hydraulic or pneumatic actuator, relying on the screw's self-locking property to maintain position if hydraulic pressure is lost.

### Aerospace and Heavy-Duty Actuation

**Aircraft flight control surface actuators, landing gear extension/retraction, and thrust reverser actuators** frequently use **planetary roller screws** rather than ball screws, because:

- Line contact gives higher load density for the tight envelope/weight constraints typical in aerospace structures.
- Higher shock tolerance suits the vibration and impact loading environment of flight control surfaces.
- Redundant/failsafe design requirements often mandate a separate mechanical or electromagnetic brake, since roller screws (like ball screws) are typically overhauling and cannot be relied upon for self-locking under failure conditions.

**Heavy industrial presses and injection molding clamp units** similarly favor roller screws where load capacity per unit envelope size is the dominant design constraint.

### Selection Summary Table

| Application | Preferred Mechanism | Governing Design Principle |
| --- | --- | --- |
| Manual screw jack | Acme power screw | Self-locking ($\phi \geq \lambda$) |
| Bench vise / C-clamp | Acme or square power screw | Self-locking, sustained clamping force |
| Turnbuckle | Compound screw (opposite-hand) | Summed lead, symmetric tensioning |
| Micrometer / fine-focus stage | Differential screw | Difference-of-leads fine resolution |
| CNC machine axis | Ball screw (preloaded) | High efficiency, backlash elimination, motor holds position |
| Heavy press / aerospace actuator | Planetary roller screw | High load capacity per envelope, line contact |
| 3D printer Z-axis | Simple lead screw (Acme/trapezoidal) | Low cost, incidental self-locking |

### Illustration — Device Selection by Load-Holding vs. Precision Requirement

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" font-family="sans-serif">
<text x="320" y="26" text-anchor="middle" font-size="17" font-weight="bold">Screw Mechanism Selection Map (svg_diagram)</text>

<line x1="100" y1="340" x2="580" y2="340" stroke="#333" stroke-width="2" />
<line x1="100" y1="340" x2="100" y2="60" stroke="#333" stroke-width="2" />
<text x="340" y="370" text-anchor="middle" font-size="13">Precision / Speed Requirement →</text>
<text x="60" y="200" text-anchor="middle" font-size="13" transform="rotate(-90 60 200)">Load-Holding Requirement →</text>

<circle cx="180" cy="290" r="8" fill="#1a7a3c" />
<text x="200" y="295" font-size="12">Screw jack, vise (self-locking Acme)</text>
<circle cx="480" cy="290" r="8" fill="#a84300" />
<text x="330" y="270" font-size="12">Turnbuckle (compound)</text>
<circle cx="180" cy="110" r="8" fill="#2b5d8a" />
<text x="200" y="115" font-size="12">Micrometer, fine stage (differential)</text>
<circle cx="480" cy="110" r="8" fill="#c0392b" />
<text x="290" y="90" font-size="12">CNC axis, aerospace actuator (ball/roller screw + brake)</text>
</svg>

### Selection Decision Flow

```mermaid
flowchart TD
    A[Identify primary functional requirement] --> B{Must hold static load without power?}
    B -->|Yes| C[Use self-locking Acme/square screw: jack, vise, clamp]
    B -->|No| D{High duty cycle, speed, or micron-level repeatability?}
    D -->|Yes| E[Use ball or roller screw with motor holding torque or brake]
    D -->|No| F{Need finer resolution than practical single-thread pitch?}
    F -->|Yes| G[Use differential screw: micrometer, fine-focus stage]
    F -->|No| H{Need symmetric dual-end tensioning?}
    H -->|Yes| I[Use compound screw: turnbuckle]
    H -->|No| J[Use standard single Acme/trapezoidal lead screw]
```

**Related Topics**

- Self-locking and overhauling screw criteria (lead angle vs. friction angle)
- Differential and compound screw mechanics
- Ball screw and roller screw load rating (L10 life) methodology
- Servo motor sizing and holding torque for overhauling actuators
- Buckling and column stability of long unsupported jack screws
- Thread wear, backlash, and preventive maintenance in lifting screw mechanisms