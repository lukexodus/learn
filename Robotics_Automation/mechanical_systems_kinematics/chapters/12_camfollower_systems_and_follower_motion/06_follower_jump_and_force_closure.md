## Follower Jump and Force Closure

### Overview

Follower jump (also called cam float, follower separation, or follower hop) is a dynamic failure mode in force-closed cam-follower systems in which the follower physically separates from the cam surface, most commonly during the return stroke or deceleration phase, because the closure spring's available force falls below the force required to keep the follower's mass accelerating in accordance with the prescribed motion profile. Once separation occurs, the follower moves under its own dynamics (governed only by the spring and any residual forces) rather than under the cam's control, and subsequent impact when the follower re-contacts the cam surface produces noise, accelerated wear, and potential loss of positional accuracy.

**Key Points**

- Follower jump occurs specifically when the cam's required deceleration exceeds the deceleration the closure spring (plus gravity, if applicable) can actually produce given the follower's mass — it is fundamentally a dynamic force-balance failure, not a geometric or manufacturing defect
- The condition is most critical during high negative acceleration (deceleration) phases of the cam's motion profile, since the spring must supply enough force to decelerate the follower mass fast enough to keep pace with the cam surface as it falls away
- Follower jump is entirely a force-closure phenomenon; form-closed systems (grooved cams, conjugate dual cams) are immune to it by construction, since the follower is positively captured on both sides regardless of the instantaneous force balance

### The Force-Closed System Dynamic Model

In a force-closed cam-follower system, a spring (and, in some orientations, gravity) supplies the force that keeps the follower pressed against the cam. Applying Newton's second law to the follower (treated as a lumped mass $m$, following the cam-imposed displacement $s(\theta)$), the net force required to produce the follower's prescribed acceleration $a(t) = d^2s/dt^2$ must be supplied by some combination of the spring force, gravity, external load, and the cam's reaction force $N$ (normal force from the cam surface):

$$N + F_{spring} - F_{load} \pm mg = m\,a(t)$$

where the sign of the gravity term depends on the follower's orientation and $F_{spring}$ is generally a preloaded spring force that varies with follower position (increasing as the spring compresses further through the stroke, per its stiffness $k$).

**Separation condition**: The cam can only push the follower (a cam surface cannot pull); therefore, the cam's normal reaction force $N$ must remain non-negative throughout the cycle. Solving the force balance for $N$:

$$N = m\,a(t) - F_{spring} + F_{load} \mp mg$$

Follower jump occurs at any instant where this required $N$ would need to be negative — that is, where the spring (and other closure forces) alone would already provide more decelerating force than the motion profile actually calls for, requiring the cam to *pull back* on the follower to prevent overshoot, which it cannot do. At that instant, the follower separates from the cam surface and the spring (now the sole force in control) accelerates the follower according to its own force balance rather than the cam profile's prescribed motion.

### When Jump Is Most Likely: High-Deceleration Phases

Follower jump is most commonly a concern during phases of the motion cycle with large negative acceleration (rapid deceleration), typically near the end of a rise or during a fast-return segment, because these are the instants where the follower's inertia (mass times deceleration, $m|a|$) demands the largest force *from* the spring to keep the follower decelerating in step with the falling cam surface. If the spring is too soft (insufficiently preloaded or too low a rate) relative to the peak deceleration demanded by the chosen motion law at the operating speed, the spring cannot supply enough force at that instant, and the required normal force $N$ goes to zero (separation) before the follower would naturally have decelerated as fast as the cam profile demands.

**Speed dependence**: Because peak acceleration and deceleration in any standard motion law scale with the square of the cam's angular velocity ($a_{max} \propto \omega^2$, as seen in the standard motion law equations), the inertial demand on the spring grows rapidly with operating speed. A force-closed system that operates safely (no jump) at a given speed may develop follower jump if operated at a sufficiently higher speed, even with no change to the cam profile, spring, or follower mass — jump is fundamentally a speed-dependent phenomenon.

### Designing to Prevent Follower Jump

**Spring sizing**: the closure spring must be selected (preload and rate) so that, at the maximum intended operating speed, the spring force at every point in the cycle exceeds the inertial force demanded by the motion profile's deceleration at that point, with an appropriate safety margin. This typically requires evaluating the force balance across the entire motion cycle (not just at the single worst-case point) since the required spring force varies continuously with both position (via spring compression) and the motion law's instantaneous acceleration.

$$F_{spring}(s) \geq m\,|a(\theta)|_{max} + F_{load} \quad \text{(at the critical high-deceleration points, accounting for orientation)}$$

**Minimizing follower mass**: because the inertial force scales directly with follower mass, reducing the mass of the follower assembly (lighter roller, lighter stem, lighter connected valve or linkage in automotive applications) directly reduces the spring force needed to avoid jump at a given speed — this is a major motivation for lightweight follower train design in high-speed valve trains and similar mechanisms.

**Motion law selection**: choosing a motion law with lower peak acceleration for a given stroke and duration (for example, simple harmonic motion in preference to cycloidal motion, when boundary jerk is less of a concern than peak acceleration) directly reduces the peak spring force required, since a lower $a_{max}$ reduces the corresponding inertial demand.

**Reducing operating speed**: where permissible, simply operating below the speed at which jump would occur is the most direct mitigation, though this is often constrained by the overall machine's required throughput or cycle rate.

**Switching to form closure**: if none of the above provide adequate margin (or if the required spring force would be impractically large, causing excessive contact stress, wear, or actuation load during the non-critical part of the cycle), switching to a form-closed configuration (grooved/cylindrical cam, or conjugate dual cam) eliminates the jump phenomenon entirely by removing the dependence on a force balance for contact maintenance.

[Inference] The general engineering preference for addressing follower jump by first optimizing follower mass and spring sizing, before resorting to form closure, likely reflects the additional manufacturing cost and complexity of grooved or conjugate cam designs compared to a force-closed plate cam with a roller follower; the specific point at which form closure becomes the more economical or reliable solution depends on the required operating speed range, duty cycle, and acceptable spring/contact stress levels of the particular application, rather than a fixed universal threshold.

### Consequences of Follower Jump

- **Impact loading and noise**: when the separated follower re-contacts the cam surface (as the cam profile "catches up" to the follower's independently moving position), the resulting impact generates a shock load considerably higher than the smooth contact forces of normal operation, along with audible noise (a characteristic "clatter" in automotive valve trains, for example)
- **Accelerated wear**: repeated impact at re-contact accelerates surface fatigue and wear at the cam-follower interface, potentially leading to premature pitting, spalling, or surface degradation compared to a properly closed system
- **Loss of motion fidelity**: during the separated interval, the follower does not track the intended displacement profile at all, so any downstream process or timing that depends on precise follower position (valve timing, for example) is disrupted for the duration of the separation, which can affect performance (e.g., volumetric efficiency in an engine) even if it does not immediately cause mechanical damage
- **Potential for cascading dynamic effects**: the impact at re-contact can excite structural resonances in the follower train, sometimes leading to a self-sustaining bouncing behavior (multiple successive separations and impacts) rather than a single clean re-engagement, particularly if the natural frequency of the follower/spring system is poorly matched to the excitation frequency introduced by the jump event

### Follower Jump Force Balance Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="22" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Force Balance Leading to Follower Jump (svg_diagram)</text>
<rect x="270" y="140" width="100" height="50" fill="none" stroke="black" stroke-width="2" />
<text x="320" y="170" text-anchor="middle" font-family="sans-serif" font-size="12">Follower, mass m</text>
<line x1="320" y1="140" x2="320" y2="90" stroke="black" stroke-width="2" marker-end="url(#f1)" />
<text x="330" y="95" font-family="sans-serif" font-size="11">F_spring (down, closing force)</text>
<line x1="320" y1="190" x2="320" y2="240" stroke="black" stroke-width="2" marker-end="url(#f2)" />
<text x="330" y="235" font-family="sans-serif" font-size="11">N (cam reaction, must be ≥ 0)</text>
<path d="M 220 240 Q 320 260 420 240 Q 320 220 220 240 Z" fill="none" stroke="black" stroke-width="2" />
<text x="320" y="270" text-anchor="middle" font-family="sans-serif" font-size="12">Cam surface</text>

<text x="480" y="150" font-family="sans-serif" font-size="12">If required N ≤ 0:</text>

<text x="480" y="170" font-family="sans-serif" font-size="12">follower separates</text>

<text x="480" y="190" font-family="sans-serif" font-size="12">from cam surface</text>

</svg>

### Jump Prevention Decision Flow

```mermaid
flowchart TD
    A["Force-closed cam-follower system at intended operating speed"] --> B["Compute required cam reaction N(theta) = m*a(theta) - F_spring(s) + F_load, at all theta"]
    B --> C{"Is N(theta) >= 0 for all theta in the cycle?"}
    C -->|"Yes"| D["No follower jump: design acceptable at this speed"]
    C -->|"No, N goes negative somewhere"| E["Follower jump predicted"]
    E --> F{"Which mitigation to apply?"}
    F --> G["Increase spring preload/rate"]
    F --> H["Reduce follower mass"]
    F --> I["Select lower peak-acceleration motion law"]
    F --> J["Reduce operating speed"]
    F --> K["Switch to form closure (grooved/conjugate cam)"]
    G --> B
    H --> B
    I --> B
    J --> B
```

### Practical Design Notes

- **Valve train design**: automotive and engine valve trains are a classic application where follower jump analysis is critical, since valve spring sizing must account for the deceleration demands of the cam profile across the engine's entire operating speed range, and excessive spring force (oversized to guarantee no jump at maximum speed) increases friction losses and wear at lower speeds — a design trade-off requiring careful analysis rather than simply maximizing spring force
- **Testing and diagnosis**: follower jump is often diagnosed experimentally via accelerometers or high-speed measurement of follower motion, comparing actual measured acceleration against the theoretical cam-profile-prescribed acceleration to detect the characteristic signature of separation and subsequent impact
- **Margin and safety factor**: because manufacturing tolerances, spring force variation (from manufacturing tolerance and spring fatigue/relaxation over service life), and real-world friction/damping effects introduce uncertainty into the idealized force-balance calculation, practical designs typically include a safety margin above the theoretical minimum spring force required to prevent jump at the maximum intended operating speed
- **Interaction with motion law choice**: the follower jump analysis is directly coupled to the motion law selection discussed elsewhere in this chapter (uniform velocity, SHM, cycloidal, polynomial) — since each law has a different peak acceleration/deceleration profile for a given stroke and duration, motion law choice and spring sizing are not independent decisions and should be evaluated together

### Related Topics

- Classification of cams and followers (force closure vs. form closure)
- Simple harmonic follower motion
- Cycloidal follower motion
- Polynomial and higher-order motion curves
- Pressure angle and cam sizing
- Valve train dynamics in internal combustion engines