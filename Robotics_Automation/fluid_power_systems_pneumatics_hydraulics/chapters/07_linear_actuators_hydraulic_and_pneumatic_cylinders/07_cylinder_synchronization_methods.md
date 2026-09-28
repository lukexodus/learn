## Cylinder Synchronization Methods

### Overview

Cylinder synchronization refers to techniques used to make two or more hydraulic or pneumatic cylinders extend or retract at matched speeds and positions, despite differences in load, friction, seal leakage, or manufacturing tolerances. Synchronization is critical in applications such as gantry lifts, press platens, dual-cylinder gates, and leveling systems, where unequal cylinder motion causes mechanical binding, racking, or product damage.

Cylinders inherently resist perfect synchronization because flow entering each cylinder is influenced by load-induced pressure differences. Even with identical bore sizes, a cylinder under higher load moves slower unless the circuit actively compensates for that imbalance. Synchronization methods fall into two broad categories: **flow-division methods**, which force equal flow regardless of load, and **feedback-based methods**, which sense position or pressure differences and correct them dynamically.

---

### Why Cylinders Drift Out of Sync

**Key Points**

- Load imbalance: A cylinder lifting a heavier portion of the load requires higher pressure, and in a shared-pressure circuit, oil preferentially flows to the path of least resistance (the lighter-loaded cylinder).
- Manufacturing tolerances: Bore diameter, rod diameter, and seal friction vary slightly between cylinders, causing different volumetric requirements for the same stroke.
- Internal leakage: Seal wear increases internal bypass leakage, reducing effective displacement over time and causing progressive drift.
- Friction variation: Guide rail misalignment or side-loading changes breakaway and running friction asymmetrically.
- Compressibility (hydraulic) or compressibility and expansion (pneumatic): Trapped air or fluid compressibility introduces timing lag, especially pronounced in pneumatic systems due to air's high compressibility.

---

### Method 1: Mechanical Synchronization

Mechanical linkage physically ties cylinder rods together so that motion is forced to match regardless of fluid dynamics.

**Common implementations:**

- **Rack-and-pinion shaft**: Each cylinder rod drives a rack; a common pinion shaft or torque tube connects the racks, forcing equal linear displacement.
- **Rigid mechanical beam**: A crosshead or beam physically connects rod ends, common in dual-cylinder presses.
- **Cable/chain and sprocket**: Used in elevator-style or scissor-lift applications.

**Key Points**

- Provides the most precise synchronization achievable, since motion is enforced mechanically, not hydraulically.
- Eliminates dependence on flow control accuracy.
- Adds mechanical complexity, weight, and cost.
- Introduces a single point of mechanical failure (shaft, rack, or linkage breakage stops both cylinders).
- Best suited to applications with fixed, parallel cylinder axes (short travel, high precision, e.g., stamping presses).

---

### Method 2: Flow Divider/Combiner Valves

A flow divider splits a single incoming flow into two (or more) precisely metered, equal outputs, regardless of differential load pressure on each output port.

#### Rotary (Gear-Type) Flow Dividers

Two or more gear sets are mechanically coupled on a common shaft. Flow entering the divider drives the gears, and because the gears are locked together, equal volume passes through each output section per shaft revolution.

**Key Points**

- Provides good synchronization accuracy, typically within [Inference] 3–5% per cycle for well-maintained units, though this depends on operating pressure, viscosity, and wear.
- Can be cascaded (3-way, 4-way dividers) for multi-cylinder synchronization.
- Some accumulated drift occurs over many cycles due to internal leakage; periodic re-synchronization (fully retracting to a common mechanical stop) is typically required.
- Available as **flow dividers** (splitting flow to extend) and **divider-combiners** (also equalizing flow on the return/retract stroke), which is important because a divider-only valve does not correct synchronization during retraction.

#### Spool-Type (Orifice) Flow Dividers

Use a pressure-compensated spool that throttles flow to the path with lower resistance, equalizing pressure drop across both outlets.

**Key Points**

- Lower cost than gear-type dividers.
- Less accurate under widely varying load differentials.
- Generates heat and pressure loss due to throttling, an inherent inefficiency compared to positive-displacement (gear) dividers.

**Example**

A dual-cylinder gantry lift uses a divider-combiner valve rated for 40 L/min, split 50/50 to two 63 mm bore cylinders. During extension, if one side encounters 20% more resistance, the gear-coupled divider still forces equal volumetric flow to both cylinders, preventing the lighter-loaded side from racing ahead.

```mermaid
flowchart LR
    P[Pump Flow] --> FD[Flow Divider/Combiner]
    FD -->|Equal Flow A| C1[Cylinder 1]
    FD -->|Equal Flow B| C2[Cylinder 2]
    C1 --> L1[Load A]
    C2 --> L2[Load B]
```

---

### Method 3: Series (Regenerative) Circuit Synchronization

Cylinders of identical bore and rod diameter are connected so the rod-side (annulus) output of the first cylinder feeds directly into the cap-side (or rod-side) input of the second cylinder. Because the fluid volume displaced from the first cylinder's annulus exactly matches the volume required to move the second cylinder the same distance (given matched geometry), the cylinders remain synchronized by volumetric constraint rather than active flow control.

**Key Points**

- Requires cylinders with matched effective areas — for the classic double-rod-cylinder arrangement, the annulus area of cylinder 1 must equal the cap-side area feeding cylinder 2, which typically means using double-rod cylinders so the same rod diameter passes through both ends.
- Self-correcting for load imbalance in principle, since the trapped volume between the two cylinders is fixed (ignoring compressibility and leakage).
- Sensitive to internal leakage: any bypass leakage in either cylinder causes cumulative drift, and there is no external device correcting it.
- Requires a pressure-rated for the sum of series pressures, since pressure downstream adds to pressure upstream in the series path.
- Less common in pneumatics due to air compressibility, which introduces lag and reduces the tightness of the volumetric coupling. [Inference] Series synchronization is generally considered a hydraulic-only technique for this reason.

```mermaid
flowchart LR
    P[Pump] --> C1_Cap[Cylinder 1 Cap Side]
    C1_Cap --> C1[Cylinder 1]
    C1 -->|Rod-Side Displaced Volume| C2_Cap[Cylinder 2 Cap Side]
    C2_Cap --> C2[Cylinder 2]
    C2 --> Tank[Return to Tank]
```

---

### Method 4: Electronic/Servo-Based Synchronization (Closed-Loop)

Position or pressure sensors on each cylinder feed a controller (PLC or motion controller), which independently modulates a proportional or servo valve per cylinder to correct deviations in real time.

**Components:**

- **Position feedback**: Linear potentiometers, magnetostrictive transducers (LDT/MTS-style rod-integrated sensors), or external linear encoders.
- **Control valves**: Proportional directional valves or servo valves, one per cylinder (or per axis).
- **Controller**: PLC with motion control firmware, or a dedicated multi-axis motion controller, running a synchronization algorithm (commonly master-follower or coordinated PID control).

**Key Points**

- Achieves the highest achievable accuracy among common methods, since deviations are actively measured and corrected rather than passively constrained.
- Handles dynamic, changing loads well because the control loop continuously compensates.
- Highest cost and complexity: requires sensors, proportional/servo valves, and control programming.
- Behavior during power loss or sensor fault must be addressed explicitly (e.g., fail-safe valve centering), since electronic synchronization has no inherent mechanical fallback.
- Commonly used in structural lifting (bridge/building jacking), large press brakes, and aerospace test rigs where synchronization tolerances are tight (sub-millimeter).

**Example**

A four-point structural lifting system uses four hydraulic cylinders, each fitted with a magnetostrictive position sensor. A central controller runs a master-follower algorithm: cylinder 1 is designated master and moves at a commanded velocity profile; cylinders 2–4 compare their measured position against cylinder 1's position each control cycle and adjust their proportional valve command to minimize the position error, typically holding synchronization within a few millimeters across a multi-meter lift. [Unverified: exact tolerance depends on sensor resolution, controller loop rate, and system stiffness, and would vary by installation.]

```mermaid
flowchart TD
    S1[Position Sensor C1] --> CTRL[Motion Controller]
    S2[Position Sensor C2] --> CTRL
    S3[Position Sensor C3] --> CTRL
    S4[Position Sensor C4] --> CTRL
    CTRL -->|Valve Command A| V1[Proportional Valve 1]
    CTRL -->|Valve Command B| V2[Proportional Valve 2]
    CTRL -->|Valve Command C| V3[Proportional Valve 3]
    CTRL -->|Valve Command D| V4[Proportional Valve 4]
    V1 --> C1[Cylinder 1]
    V2 --> C2[Cylinder 2]
    V3 --> C3[Cylinder 3]
    V4 --> C4[Cylinder 4]
```

---

### Method 5: Metering/Throttle Valve Balancing (Manual Trim)

Adjustable flow control valves (needle valves or meter-out flow controls) are installed on each cylinder branch and manually tuned so that, under a specific known load condition, both cylinders move at matched speed.

**Key Points**

- Lowest cost method, requiring only manual throttle valves.
- Only accurate for the load condition it was tuned for; changing loads reintroduce desynchronization.
- Requires periodic manual readjustment and operator skill.
- Often used as a coarse, low-cost solution in applications with fairly constant, predictable loading (e.g., symmetric dual-cylinder doors).

---

### Method 6: Pneumatic-Specific Considerations

Pneumatic cylinder synchronization faces added challenges from air's compressibility, which mechanical and volumetric hydraulic methods (like series circuits) do not handle well.

**Key Points**

- Flow dividers used in pneumatics are typically simpler orifice/needle-valve based rather than precision gear dividers, since exact synchronization is harder to guarantee due to compressibility, and applications often tolerate looser tolerances.
- Mechanical linkage (rack-and-pinion, shafts) is the most common precise pneumatic synchronization method for this reason.
- Electronic synchronization using proportional pneumatic valves and position feedback is used in precision applications but is less common than hydraulic servo-synchronization due to air's inherent compliance limiting achievable stiffness and accuracy.
- Dual-rod or tandem cylinder designs are sometimes chosen specifically to allow mechanical coupling.

---

### Comparison of Methods

| Method | Accuracy | Cost | Handles Variable Load | Complexity |
| --- | --- | --- | --- | --- |
| Mechanical linkage | Very High | Moderate–High | Yes (forced) | Moderate |
| Gear-type flow divider | Moderate–High | Moderate | Partially | Low–Moderate |
| Spool-type flow divider | Low–Moderate | Low | Poorly | Low |
| Series (regenerative) circuit | Moderate | Low (valving) | Partially | Low |
| Electronic/servo closed-loop | Highest | High | Yes (actively) | High |
| Manual throttle trim | Low | Very Low | No | Very Low |

---

### Design Selection Considerations

**Key Points**

- Number of cylinders: Beyond two cylinders, gear-type flow dividers can be cascaded, but electronic synchronization scales more cleanly for 3+ axes.
- Load variability: Static, predictable loads tolerate manual trim or series circuits; dynamic or unpredictable loads favor closed-loop electronic control.
- Required precision: Sub-millimeter tolerance applications (aerospace, precision presses) require electronic feedback; general material handling often tolerates flow-divider-level accuracy.
- Failure mode requirements: Mechanical linkage provides inherent fail-safe behavior (jam-together failure), while electronic systems must have explicit fault-handling logic.
- Retraction synchronization: A divider-only valve does not synchronize retraction; a divider-combiner valve or a second flow-control arrangement is needed to correct both strokes.
- Periodic re-homing: Most non-mechanical methods benefit from a periodic full-stroke re-synchronization (driving to a common end stop) to eliminate accumulated drift from leakage.

---

**Related Topics**

- Flow divider/combiner valve internal construction and gear-type vs. spool-type design
- Proportional and servo valve operating principles
- Magnetostrictive and potentiometric position transducers for cylinder feedback
- PLC-based motion control and master-follower control algorithms
- Double-rod cylinder construction and series circuit design
- Hydraulic circuit pressure rating for series-connected actuators
- Gantry and structural lifting system design
- Cylinder seal leakage diagnosis and maintenance intervals