## Cushioning and End of Stroke Control

### Overview

Cushioning is the deliberate, controlled deceleration of a cylinder's piston as it approaches the limit of its stroke, preventing the piston from striking the cylinder head at full travel velocity. Without cushioning, a piston traveling at meaningful speed with significant moving mass produces a hard mechanical impact at end of stroke, generating shock loading, noise, and accelerated wear throughout the cylinder and connected mechanism. Cushioning and other end-of-stroke control methods address this by absorbing kinetic energy progressively rather than allowing an abrupt stop.

### Why End-of-Stroke Impact Matters

#### The Physics of Uncushioned Impact

A piston and its connected load carry kinetic energy proportional to the square of velocity:

$$KE = \frac{1}{2} m v^2$$

Where $m$ is the combined mass of the piston, rod, and any rigidly connected load, and $v$ is velocity at the point of impact. Without cushioning, this kinetic energy must be absorbed almost instantaneously by the cylinder head, mounting structure, and connected mechanism at the moment of mechanical contact, producing a shock load significantly higher than the cylinder's normal operating force — the same underlying principle that makes a fast, heavy uncushioned impact far more damaging than a slow, light one, since energy scales with the square of velocity rather than linearly.

#### Consequences of Repeated Uncushioned Impact

- **Accelerated wear**: Cylinder heads, mounting hardware, and connected mechanism components experience fatigue loading well beyond normal operating stress with each impact cycle.
- **Noise**: Audible impact at every stroke, often a first indicator of inadequate cushioning or a cushioning system malfunction.
- **Seal and piston damage**: Repeated shock loading can damage piston seals and bearing bands over time, even though the impact itself occurs at the mechanical end stop rather than directly at the seal.
- **Reduced positional accuracy**: In applications requiring precise, repeatable end-of-stroke positioning, impact-induced bounce or mechanical deflection can reduce accuracy compared to a smoothly decelerated approach.

**Key Points**

- Kinetic energy at impact scales with the square of velocity, meaning even a moderate speed increase produces a disproportionately larger impact energy and resulting shock loading.
- Cushioning need is driven by the combination of piston/load mass and approach velocity — a light, slow-moving cylinder may not require cushioning, while a heavy, fast-moving application generally does.

### Internal (Built-In) Cushioning

#### Operating Principle

Internal cushioning uses a cushioning plunger or spear — typically an extension of the piston, or a separate component positioned near the cylinder head — that enters a matching cushion bore in the head shortly before the piston reaches full stroke. As the plunger enters this bore, it progressively restricts (rather than abruptly blocks) the exhaust flow path for fluid being displaced from the chamber ahead of the piston, since the plunger's presence in the bore leaves only a narrowing annular gap or a restricted metering orifice for exhaust flow to pass through.

```mermaid
flowchart TD
    A[Piston Approaches End of Stroke at Operating Speed] --> B[Cushion Plunger Enters Cushion Bore in Head]
    B --> C[Exhaust Flow Path Progressively Restricted by Plunger Geometry]
    C --> D[Back-Pressure Builds in Chamber Ahead of Piston]
    D --> E[Back-Pressure Opposes Piston Motion, Decelerating It]
    E --> F[Piston Velocity Reduced Before Mechanical Contact with Head]
    F --> G[Piston Reaches End of Stroke at Controlled, Reduced Velocity]
```

This progressive restriction means the deceleration force increases as the piston gets closer to the head (since the flow restriction becomes tighter as the plunger travels deeper into the cushion bore), producing a deceleration profile rather than a single abrupt braking event.

#### Adjustable Cushioning

Many cushioned cylinders incorporate an external needle valve or adjustable orifice that allows the exhaust flow restriction to be fine-tuned, independent of the plunger geometry itself. Opening the adjustment allows exhaust flow to bypass more freely (less cushioning effect, faster approach to end of stroke), while closing it increases restriction (stronger cushioning effect, slower, more controlled approach).

**Key Points**

- Internal cushioning's progressive restriction geometry produces increasing deceleration force as the piston nears full stroke, rather than a single fixed braking action.
- Adjustable cushioning needle valves allow field tuning to match the actual application's mass and speed, and should be verified and adjusted during commissioning rather than left at an arbitrary factory default setting.
- Over-restricting cushioning excessively slows the final portion of the stroke, which can be undesirable in cycle-time-sensitive applications; cushioning adjustment typically balances adequate deceleration against acceptable cycle time impact.

#### Cushion Bypass Check Valve

Many cushioned cylinder designs incorporate a check valve that allows fluid to bypass the cushioning restriction freely during the initial breakaway from end of stroke (the start of the return stroke), ensuring the cushioning mechanism only affects the approach to end of stroke, not the departure from it — since restricting flow during breakaway would unnecessarily slow acceleration at the start of the return stroke without providing any deceleration benefit.

### External End-of-Stroke Control Methods

Where a cylinder is not equipped with internal cushioning, or where additional control beyond internal cushioning is needed, external circuit-level methods can provide deceleration or controlled stopping:

- **Deceleration (flow control) valves**: Positioned in the circuit and mechanically or electronically triggered (often by a cam or proximity sensor on the moving load) to progressively restrict flow as the actuator approaches end of stroke, providing a similar progressive deceleration effect to internal cushioning but implemented in the external circuit rather than within the cylinder itself.
- **Meter-out flow control**: Restricting exhaust flow from the cylinder generally (not just near end of stroke) provides speed control throughout the stroke, which can incidentally reduce end-of-stroke impact energy by limiting overall travel speed, though this is a less targeted approach than dedicated cushioning or deceleration valve methods specifically engineered for the end-of-stroke transition.
- **Shock absorbers/dampeners**: External mechanical shock absorbers mounted to intercept the load or mechanism at end of stroke, absorbing impact energy outside the cylinder itself; sometimes used in addition to or instead of internal cylinder cushioning, particularly in applications with very high kinetic energy or where the cylinder itself lacks cushioning capability.

```mermaid
flowchart TD
    A[End-of-Stroke Control Methods] --> B[Internal Cylinder Cushioning]
    A --> C[External Deceleration Valve, Cam/Sensor Triggered]
    A --> D[General Meter-Out Flow Control]
    A --> E[External Mechanical Shock Absorber/Dampener]
    B --> F[Most Common, Compact, Integrated Solution]
    C --> G[Used Where Internal Cushioning Insufficient or Unavailable]
    D --> H[Less Targeted, Affects Full Stroke Speed]
    E --> I[Used for Very High Energy or Non-Cushioned Cylinder Applications]
```

**Key Points**

- Internal cushioning is the most common and compact solution for moderate-speed, moderate-mass applications, integrated directly into the cylinder itself.
- External deceleration valves and shock absorbers provide additional or alternative control where internal cushioning is unavailable or insufficient for the application's kinetic energy, particularly in high-mass, high-speed applications.
- General meter-out flow control affects overall stroke speed rather than specifically targeting end-of-stroke deceleration, making it a less precise tool for this specific purpose compared to dedicated cushioning methods.

### Pneumatic-Specific Considerations

Pneumatic cylinders, due to air's compressibility (as covered in properties of air as a working medium), exhibit somewhat different cushioning dynamics than hydraulic cylinders: the compressible cushion of air being progressively restricted provides an inherently softer, more elastic deceleration characteristic compared to the comparatively incompressible hydraulic fluid, though the same fundamental progressive-restriction principle applies to how internal cushioning geometry achieves this deceleration in either fluid type. [Inference — precise deceleration profile differences between pneumatic and hydraulic cushioning depend on specific cylinder design, operating pressure, and application parameters, and detailed performance comparison should reference specific manufacturer engineering data.]

### Selecting and Sizing Cushioning

```mermaid
flowchart TD
    A[Determine Piston/Load Mass and Approach Velocity] --> B[Calculate/Estimate Kinetic Energy at Approach Speed]
    B --> C{Cushioning Capacity of Candidate Cylinder Sufficient?}
    C -->|Yes| D[Select Cushioned Cylinder, Verify Adjustment Range]
    C -->|No/Uncertain| E[Consider External Shock Absorber Supplement or Reduced Approach Speed]
    D --> F[Commission: Adjust Cushioning Needle Valve for Application]
    E --> F
```

**Example**

A pneumatic cylinder drives a moderately heavy indexing mechanism at relatively high cycle speed to meet a production rate target. During commissioning, the mechanism produces an audible bang at the end of each extend stroke despite the cylinder being a cushioned model. Rather than assuming the cylinder itself is defective, the appropriate diagnostic step is first verifying the cushioning needle valve adjustment — if left at a fully open (minimal restriction) factory default setting, the cushioning mechanism would provide little practical deceleration effect regardless of the cylinder's inherent cushioning capability, and progressively closing the adjustment while monitoring impact noise and cycle time would typically resolve the issue without requiring cylinder replacement, provided the cylinder's cushioning capacity is adequate for the actual mass and speed involved.

**Key Points**

- Cushioning capacity should be evaluated against the actual kinetic energy of the specific application (mass and velocity), not assumed adequate simply because a cylinder is a "cushioned" model, since different cushioned cylinders have different maximum energy absorption capability.
- A cushioned cylinder producing audible impact despite being equipped with cushioning is often a commissioning/adjustment issue (needle valve left insufficiently restricted) rather than a fundamental cylinder capacity problem, making cushioning adjustment verification a standard first diagnostic step.
- Very high kinetic energy applications may exceed a standard cylinder's internal cushioning capacity, requiring supplemental external shock absorption or a fundamental reduction in approach velocity through circuit design changes.

### Related Topics

- Cylinder construction and components
- Single acting versus double acting cylinders
- Flow control valves: meter-in and meter-out circuits
- Mounting styles and configurations
- Cylinder force, speed, and area calculations
- Properties of air as a working medium (pneumatic cushioning compressibility considerations)