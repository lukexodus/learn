## Synchronizing Circuits for Multiple Cylinders


### Overview

Synchronizing circuits ensure two or more hydraulic cylinders move in unison — matching speed, position, or both — despite differences in load, friction, seal leakage, and manufacturing tolerances between cylinders. Applications include gantry lifts, press platens, dump trailers with dual lift cylinders, and elevating platforms where uneven motion can cause mechanical binding, racking, or structural damage.

The core challenge is that even identical cylinders under identical nominal flow will drift out of sync over time due to internal leakage variance, load imbalance, and manufacturing tolerances in bore/rod diameter. Synchronization methods range from purely mechanical to precision electro-hydraulic.

### Why Cylinders Drift Out of Sync

**Key Points**

- Unequal loading on each cylinder causes unequal pressure drops and flow division even from a theoretically equal-split source.
- Internal piston seal leakage varies cylinder-to-cylinder and increases with wear, causing gradual drift over many cycles.
- Manufacturing tolerances in bore diameter directly affect the flow-to-velocity relationship: $v = Q/A$, so even small area differences ($A$) produce velocity mismatches at equal flow ($Q$).
- Flow divider imprecision (typically ±2-5% for gear-type dividers) accumulates error over repeated strokes.

### Method 1: Flow Divider/Combiner Valves

#### Operating Principle

A flow divider splits a single inlet flow into two (or more) outlets at a fixed ratio, typically 50/50, regardless of differing downstream pressures (within its rated pressure compensation range). Rotary gear-type dividers use two meshed gear sections sharing a common shaft, mechanically forcing equal volumetric output per revolution.

$$Q_1=Q_2=\frac{Q_{in}}{2}$$

**Key Points**

- Rotary (gear) dividers offer the best accuracy, typically ±2-5% synchronization error per stroke.
- Spool-type (orifice) dividers are lower cost but less accurate and more sensitive to pressure differential between branches.
- Error compounds over multiple cycles unless a resynchronization mechanism (limit switches triggering a hold, or mechanical hard stops) is used periodically.
- A combiner valve performs the reverse function during return stroke, recombining flow from two cylinders into one return line while maintaining balanced flow.

#### Circuit Example: Dual-Cylinder Lift with Flow Divider

**Example**

1. Pump flow enters a rotary flow divider, splitting into two equal streams.
2. Each stream feeds one cylinder of a gantry-style lift.
3. On extension, both cylinders move at matched velocity as long as loads remain within the divider's compensation range.
4. On retraction, a combiner section (or a second divider used in reverse) balances the return flow.

```mermaid
flowchart LR
    P[Pump] --> DCV[Directional Control Valve]
    DCV --> FD[Rotary Flow Divider]
    FD -->|Q/2| CylA[Cylinder A]
    FD -->|Q/2| CylB[Cylinder B]
    CylA --> Tank[Return to Tank]
    CylB --> Tank
```

### Method 2: Series (Regenerative) Cylinder Circuit

#### Operating Principle

Cylinders are plumbed so that the rod-side outlet of the first cylinder feeds the cap-side inlet of the second cylinder. If the piston area ratios are matched to the flow, this forces mechanically identical displacement — true synchronization is only clean when cylinder 2's cap-side area equals cylinder 1's annular (rod-side) area.

$$A_{cap,2} = A_{cap,1} - A_{rod,1}$$

**Key Points**

- Requires precisely sized cylinders (custom bore/rod combinations) to achieve exact synchronization — off-the-shelf cylinders rarely satisfy the area relationship.
- System pressure requirement increases additively through the series chain, since each subsequent cylinder must overcome the back-pressure of the one before it.
- Less commonly used than flow dividers or electronic methods due to the specialized cylinder sizing requirement.

[Inference] Series synchronization is most practical in purpose-built machinery where cylinder geometry is specified at the design stage, rather than as a retrofit solution.

### Method 3: Mechanical Linkage

#### Operating Principle

A single actuator drives multiple points through a rigid mechanical connection — shafts, torque tubes, rack-and-pinion, or a walking beam — eliminating hydraulic synchronization error entirely by making the mechanism itself enforce equal displacement.

**Key Points**

- Provides the highest precision synchronization since it is not subject to hydraulic flow variance at all.
- Adds mechanical weight, complexity, and potential maintenance points (bearings, linkages).
- Common in scissor lifts and some press designs where a single hydraulic cylinder drives a mechanical linkage to multiple support points.

### Method 4: Electronic Synchronization (Closed-Loop Servo/Proportional Control)

#### Operating Principle

Linear position transducers (LVDTs, magnetostrictive sensors, or draw-wire encoders) mounted on each cylinder feed real-time position data to a controller, which independently modulates a proportional or servo valve for each cylinder to correct positional error continuously.

#### Circuit Example: Closed-Loop Dual-Cylinder Synchronization

**Example**

1. Each cylinder has a position transducer reporting stroke position to a controller at high sample rate.
2. The controller calculates position error $e = x_{master} - x_{slave}$ between a designated master cylinder and each slave.
3. The controller adjusts the proportional valve command signal to the slave cylinder to reduce $e$ toward zero.
4. Correction is continuous throughout the stroke, not just at endpoints.

```mermaid
flowchart TD
    CylA[Cylinder A - Master] -->|Position Feedback| Ctrl[Controller]
    CylB[Cylinder B - Slave] -->|Position Feedback| Ctrl
    Ctrl -->|Command Signal| PV[Proportional Valve B]
    PV --> CylB
    Ctrl -->|Reference Command| PVA[Proportional/Servo Valve A]
    PVA --> CylA
```

**Key Points**

- Achieves the tightest synchronization accuracy of all methods, often within fractions of a millimeter, and actively compensates for load imbalance in real time.
- Highest cost and complexity: requires transducers, a multi-axis controller, and proportional or servo valves per cylinder.
- Widely used in precision applications such as large press brakes, aerospace test rigs, and heavy structural lifting (e.g., bridge jacking systems).
- Behavior under sensor fault or communication loss must be designed with a fail-safe response (hold position, controlled stop) since loss of feedback removes the correction capability. [Unverified] — exact fail-safe behavior is implementation- and controller-specific.

### Comparison of Synchronization Methods

| Method | Accuracy | Cost | Self-Correcting | Typical Use |
| --- | --- | --- | --- | --- |
| Flow divider/combiner | Moderate (±2-5%/stroke) | Low-Moderate | No (drifts over cycles) | General dual-cylinder lifts |
| Series (regenerative) circuit | High (if sized correctly) | Moderate | Yes (mechanically forced) | Purpose-built machinery |
| Mechanical linkage | Very High | Moderate-High (mechanical) | Yes (inherent) | Scissor lifts, presses |
| Electronic closed-loop | Very High | High | Yes (active feedback) | Precision/heavy industrial lifting |

### Resynchronization Strategies

**Key Points**

- Periodic full-extension or full-retraction against mechanical stops allows cylinders to "re-zero" and eliminate accumulated drift, commonly used with flow-divider circuits.
- Cross-connected relief or equalizing valves can bleed a small correction flow between branches when a pressure differential indicates one cylinder has stalled or reached its stop early.
- In electronic systems, resynchronization is continuous and does not require a dedicated re-zero step.

### Common Design Pitfalls

**Key Points**

- Using two independently plumbed directional control valves (one per cylinder) without any coupling mechanism provides no synchronization at all — this is a common design error mistaken for a synchronizing circuit.
- Neglecting load imbalance effects on flow dividers: divider accuracy specifications typically assume balanced or near-balanced loading, and specification sheets should be checked for accuracy under differential load.
- Air entrainment in one branch of a multi-cylinder circuit causes compressibility-driven lag in that cylinder, appearing as a synchronization fault unrelated to flow division accuracy.

### Conclusion

Synchronizing circuits address the inherent tendency of hydraulic cylinders to drift out of matched motion due to load, leakage, and manufacturing variance. Flow dividers offer a cost-effective solution for moderate accuracy needs, series circuits and mechanical linkages provide inherent synchronization at the cost of design flexibility, and electronic closed-loop control delivers the highest precision for demanding applications. Method selection should be driven by required accuracy, load consistency, retrofit constraints, and acceptable system cost.

**Related Topics**

- Flow control valve types: meter-in, meter-out, and bleed-off configurations
- Load-sensing pump systems and their interaction with multi-actuator circuits
- Proportional and servo valve fundamentals
- Structural considerations in multi-point hydraulic lifting (racking and binding)
- Accumulator use for maintaining pressure during synchronization corrections
- Closed-loop PID control tuning for hydraulic position control