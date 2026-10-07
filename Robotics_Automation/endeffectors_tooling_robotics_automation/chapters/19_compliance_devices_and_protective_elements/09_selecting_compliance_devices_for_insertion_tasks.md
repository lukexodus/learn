## Selecting Compliance Devices for Insertion Tasks


Selecting a compliance device for an insertion task means choosing the passive or active mechanism that lets a robot mate a part (peg, shaft, connector, fastener, bearing) with a receiving feature (hole, socket, bore, housing) despite positional and angular errors. The selection balances the errors to be absorbed, the forces the parts can tolerate, the accuracy required after insertion, the cycle time, and the environment.

### Purpose and Context

A robot's repeatability, fixture tolerances, part-to-part variation, and gripper offset all add up to a **lateral error** (offset between axes) and an **angular error** (tilt between axes) at the moment of insertion. With clearances often measured in hundredths of a millimeter, a rigid tool converts even small errors into large contact forces, causing jamming, wedging, scoring, or damage.

A **compliance device** in the load path converts these errors into bounded forces and lets the parts self-align. Common device families include:

- **Remote Center Compliance (RCC) devices**: elastomer-shear or flexure devices whose compliance center is placed near the tool tip
- **Floating (X-Y) plates**: lateral float, often with locking or centering features
- **Spring-loaded or pneumatic compliance units**: adjustable lateral, angular, or axial compliance
- **Locking compliance units**: compliant during insertion, rigid during transport
- **Compliant fingers and pads**: flexure or elastomer contact surfaces in grippers
- **Active compliance**: force/torque sensing with control (admittance, impedance, or search strategies)

**Key Points**

- The best device is **the simplest one that absorbs the worst-case error** within the allowable contact force.
- Passive compliance responds instantly and needs no control loop. Active compliance is adaptable but bandwidth-limited.
- Compliance that is too soft causes positioning inaccuracy, sag, and oscillation. Compliance that is too stiff jams the insertion.

### Insertion Mechanics

#### Two-Point Contact, Jamming, and Wedging

During peg-in-hole insertion, the peg may contact the hole in one or two points. Two classical failure states:

- **Wedging**: the peg is tilted and touches at two points, generating contact forces that lock it in place through friction.
- **Jamming**: forces and moments on the peg balance such that the applied force cannot advance it, even without geometric wedging.

A classic result for a chamferless rigid peg is that jamming is avoided when the friction cone geometry is satisfied. For a peg of diameter $d$ inserted a depth $\ell$ into a hole, with friction coefficient $\mu$, wedging tends to occur when:

$$\frac{\ell}{d} \gtrsim \frac{1}{2\mu}$$

under an unfavorable lateral force application point [Inference: this is a simplified planar approximation; real behavior depends on chamfers, clearance, and the location where force is applied]. The design implication is that **the location of the compliance center relative to the contact point decides whether the compliance helps or hurts**.

#### Clearance Ratio and Difficulty

The relative clearance is:

$$\varepsilon = \frac{D_{hole} - d_{peg}}{d_{peg}}$$

Smaller $\varepsilon$ means a tighter fit. Typical difficulty grows sharply as the clearance drops below roughly 0.1 percent of the diameter (about 10 µm on a 10 mm peg) [Inference: rule of thumb; actual difficulty depends on chamfer, alignment error, and surface finish].

#### Maximum Tilt to Enter

For a peg entering a hole with radial clearance $c$ (per side), the maximum tilt angle at which the peg can still enter, without a chamfer, is approximately:

$$\theta_{max} \approx \frac{2c}{\ell_{eng}}$$

where $\ell_{eng}$ is the engagement length of the peg. Longer engagement or tighter clearance tolerates less angular error, so angular compliance matters more for deep, tight holes.

#### Chamfers

A chamfer of width $w_c$ on the hole or peg extends the **lateral capture range** approximately to:

$$\Delta_{capture} \approx c + w_c$$

Chamfers are the cheapest form of compliance and should be specified in part design whenever possible.

### Compliance Center Theory

#### Compliance Matrix

For small deflections, a compliance device relates the applied contact wrench to tool-side deflection:

$$\begin{bmatrix} x \\ \theta \end{bmatrix} = \begin{bmatrix} C_{xx} & C_{x\theta} \\ C_{\theta x} & C_{\theta\theta} \end{bmatrix} \begin{bmatrix} F \\ M \end{bmatrix}$$

For an ideal RCC device, the coupling terms vanish when forces act at the **compliance center**:

$$C_{x\theta} = C_{\theta x} = 0 \quad \text{(at the compliance center)}$$

A lateral force through the center produces pure translation, and a moment about the center produces pure rotation.

#### Effect of Lever Arm

If the contact point is offset from the compliance center by a lever arm $L$ along the tool axis, a lateral contact force $F$ produces both translation and rotation:

$$x = \frac{F}{k_x}, \qquad \theta = \frac{F L}{k_\theta}$$

Minimizing $L$ minimizes the induced tilt. The compliance center is ideally at or just beyond the leading edge of the peg during initial entry.

#### Position of the Center

The compliance center distance from the device mounting plane is a fixed design parameter for many RCC devices, set by geometry (for example, shear-element spacing and angle). Different tool lengths and grip depths require different center positions, so:

- Match the device center to the **effective contact point** (the peg tip during entry, or the point on the part where contact occurs).
- Devices with **adjustable center** (variable-length shear elements or shims) allow tuning to different parts.
- When the center cannot be matched, use a shorter tool or an adapter.

```mermaid
flowchart LR
    A[Robot Flange] --> B[RCC Device]
    B --> C[Gripper]
    C --> D[Part]
    B -. "Compliance center" .-> E[Near part leading edge]
    D --> F[Contact with Hole Chamfer]
    F --> G{Center near contact point?}
    G -- "Yes" --> H[Decoupled translation and rotation: self-alignment]
    G -- "No" --> I[Coupled response: wedging or oscillation risk]
```

### Selection Workflow

```mermaid
flowchart TD
    A[Define insertion task] --> B[Quantify error budget: lateral, angular, axial]
    B --> C[Define part limits: clearance, chamfer, allowable force]
    C --> D{Errors within chamfer and clearance capture?}
    D -- "Yes, small errors" --> E[Rigid tool may suffice, or light compliance]
    D -- "No" --> F{Errors predictable and repeatable?}
    F -- "Yes" --> G[Improve calibration or fixturing first]
    F -- "No" --> H{Need adaptive behavior or search?}
    H -- "No" --> I[Passive compliance: RCC, floating plate, flexure]
    H -- "Yes" --> J[Active compliance: F/T sensing plus search strategy]
    I --> K[Size stiffness, center, stroke]
    J --> K
    G --> K
    K --> L[Validate: accuracy, cycle time, environment]
    L --> M{Meets spec?}
    M -- "No" --> B
    M -- "Yes" --> N[Deploy and monitor]
```

#### Step 1: Build the Error Budget

Sum the sources of misalignment at the insertion point. For independent random errors, combine in a root-sum-square (RSS) fashion, and use worst-case addition for systematic errors:

$$e_{total,RSS} = \sqrt{e_{robot}^2 + e_{fixture}^2 + e_{part}^2 + e_{grip}^2}$$



$$e_{total,worst} = e_{robot} + e_{fixture} + e_{part} + e_{grip}$$

Typical sources:

- Robot repeatability (and absolute accuracy if not calibrated)
- Fixture location and clamping variation
- Part dimensional tolerances and datum features
- Grip position variation of the part in the gripper
- Thermal drift and wear
- Tool center point (TCP) calibration error

Separate lateral and angular components. Use RSS for statistical design and worst-case where jams are unacceptable.

#### Step 2: Define Part and Process Constraints

- **Radial clearance** $c$ and chamfer geometry
- **Allowable insertion force** $F_{allow}$ (limited by part fragility, press-fit design, or connector rating)
- **Required post-insertion accuracy** (does the part need to end in a precise location?)
- **Insertion depth, direction, and orientation** (vertical, horizontal, overhead)
- **Part mass and center of gravity**
- **Cycle time target**
- **Environmental conditions**: temperature, contamination, cleanliness class, coolant, spatter

#### Step 3: Decide Whether Compliance Is Needed

| Situation | Recommendation |
| --- | --- |
| Errors much smaller than clearance plus chamfer | Rigid tool, or minimal compliance for safety margin |
| Errors comparable to clearance and moderate chamfer | Passive compliance (RCC or floating plate) |
| Errors large, variable, or unpredictable | Passive compliance with large travel, or active search strategy |
| Very tight clearance (press or near-zero fit) | RCC with matched center, or active F/T-guided insertion |
| Blind or non-chamfered features | Active F/T-guided with search, or vision-assisted alignment |
| Hard-to-reach precise placement after insertion | Locking compliance unit or compliance that returns to center |

Before adding compliance, check whether improving the calibration, fixtures, chamfers, or part design would remove the need. These usually cost less and improve repeatability.

#### Step 4: Choose the Compliance Family

| Family | Best For | Strengths | Limitations |
| --- | --- | --- | --- |
| **Elastomer-shear RCC** | Chamfered peg-in-hole, close-fit assembly | Fast, passive, decoupled response, no control | Fixed stiffness and center, elastomer aging, limited load range |
| **Flexure-based RCC** | Precision, cleanroom, low hysteresis | No friction or backlash, repeatable return | Limited travel and payload, cost |
| **Floating X-Y plate** | Lateral errors, connector mating, screw start | Simple, adjustable, large lateral travel | Limited angular compliance, sag under load, friction |
| **Pneumatic compliance unit** | Adjustable stiffness, orientation changes | Adjustable from program, can lock and unlock | Needs air supply, complexity |
| **Spring-loaded axial plunger** | Height variation, force limiting on approach | Simple, low cost | Axial only |
| **Locking compliance unit** | Insertion, then rigid transport or machining | Best of both regimes | Cycle for lock and unlock, cost |
| **Compliant fingers / soft jaws** | Part self-centering in the grip, small errors | Integrated with gripper, no extra stack height | Limited range, grip force dependent |
| **Active F/T compliance (admittance, impedance)** | Variable tasks, unknown errors, search | Tunable, logs data, can use adaptive strategies | Bandwidth-limited, needs sensor and tuning, higher cost |
| **Hybrid (passive plus active)** | High performance and robustness | Passive absorbs fast transients, active handles slow correction | Complexity |

#### Step 5: Size Stiffness

Set the stiffness so that the largest expected error produces a force below the allowable insertion force. The lateral stiffness limit is:

$$k_x \le \frac{F_{allow}}{x_{error,max}}$$

The angular stiffness limit is:

$$k_\theta \le \frac{M_{allow}}{\theta_{error,max}}$$

At the same time, the device must be stiff enough to:

- Carry the part weight without excessive sag: $x_{sag} = \frac{m g}{k}$ (for a vertical force component)
- Resist inertial loads during robot motion: $F = m a$
- Keep the natural frequency away from trajectory dynamics: $f_n = \frac{1}{2\pi}\sqrt{k/m}$
- Provide enough restoring force to return to center after insertion

The window between these bounds is the acceptable stiffness range:

$$\max\big(k_{gravity},\, k_{dynamic},\, k_{return}\big) \le k \le \min\big(k_{force\ limit}\big)$$

If the window is empty, either reduce the error budget (better calibration or fixtures), reduce the accelerations, use a locking device, or move to active compliance.

**Example**

A robot inserts a 12 mm diameter pin into a bushing with a 0.05 mm radial clearance and a 0.5 mm chamfer. The error budget is 0.6 mm lateral (worst case) and 0.5 degrees angular. Allowable lateral force is 15 N. The part plus gripper mass is 1.2 kg. Robot peak horizontal acceleration is 3 m/s².

- Lateral stiffness limit from force: $k_x \le 15 / 0.0006 = 25{,}000$ N/m
- Inertial load: $F = 1.2 \times 3 = 3.6$ N. With $k_x = 25{,}000$ N/m the tool would deflect $x = 3.6 / 25{,}000 = 0.14$ mm under acceleration alone, which uses part of the 0.6 mm capture budget.
- Natural frequency: $f_n = \frac{1}{2\pi}\sqrt{25000/1.2} \approx 23$ Hz
- Capture range check: $c + w_c = 0.05 + 0.5 = 0.55$ mm. The worst-case lateral error of 0.6 mm slightly exceeds this, so the device must supply compliance that absorbs the residual (and the 0.14 mm inertial deflection is a further concern).

**Output:** Choose a compliance device with lateral stiffness at or below about 25 N/mm, lateral travel of at least ±1 mm, and a compliance center near the pin tip. Reduce approach acceleration near the insertion pose to limit inertial deflection, or select a locking or pneumatic unit. Confirm behavior by measurement.

#### Step 6: Check Stroke and Angular Range

- Lateral travel must exceed the worst-case lateral error plus inertial deflection plus margin.
- Angular travel must exceed the worst-case tilt.
- Axial travel must cover height variation and provide a stop for pressing forces.
- Provide hard stops so that overload does not destroy the compliant element.

#### Step 7: Position the Compliance Center

- Place the center near the **leading edge** of the peg (short pegs) or at a point that limits the lever arm during initial contact.
- Account for how the part is held: a deep grip moves the peg tip farther from the device, increasing $L$.
- For deep insertions, the effective contact point moves as the peg advances, so a fixed center is best for the initial phase and stiffness must be adequate for the later phase.
- Verify by test: measure whether the peg tip translates without significant tilt under a lateral push.

#### Step 8: Check Dynamic Behavior

- Ensure $f_n$ is well separated from robot trajectory content and servo bandwidth [Inference: separation by a factor of 3 or more is a common rule of thumb].
- Add damping (elastomer element, fluid damper) if the device rings after contact.
- Reduce approach speed near insertion, since impact velocity determines the contact force spike.

Approximate peak contact force from an impact at speed $v$ with effective mass $m$ into a device of stiffness $k$:

$$F_{peak} \approx v\sqrt{k\,m}$$

(neglecting damping and robot deceleration). To limit $F_{peak} \le F_{allow}$:

$$v \le \frac{F_{allow}}{\sqrt{k\,m}}$$

**Example**

Using $k = 25{,}000$ N/m, $m = 1.2$ kg, $F_{allow} = 15$ N:

$$v \le \frac{15}{\sqrt{25000 \times 1.2}} = \frac{15}{173.2} \approx 0.087\ \text{m/s}$$

**Output:** Approach speed near the hole should be at or below roughly 87 mm/s at the moment of contact to keep the impact force under 15 N. Higher speeds need a softer device, more damping, or the robot must slow down before contact.

#### Step 9: Check Environmental and Interface Compatibility

- Temperature range (elastomer stiffness and damping vary with temperature)
- Chemicals, coolant, oil, and spatter compatibility
- Cleanroom and outgassing requirements
- Flange pattern (for example ISO 9409-1), electrical and pneumatic pass-through, stack height, and weight
- Payload capacity including added length moment on the wrist
- Compatibility with tool changers and other protective devices in the stack

#### Step 10: Validate

1. Static push test in lateral and angular directions to measure stiffness and center location.
2. Insertion trials at the extremes of the error budget (deliberately offset the part or fixture).
3. Force measurement with a force/torque sensor during insertion to confirm forces stay below the limit.
4. Cycle-time and repeatability measurement.
5. Endurance run to check drift, wear, and elastomer aging.

### Active Compliance for Insertion

When passive devices cannot cover the error budget, or errors are unknown, force-controlled strategies are used with a wrist force/torque sensor.

#### Control Approaches

- **Admittance control**: measured force generates a commanded motion, emulating a virtual mass-spring-damper:

$$M_d\ddot{x}_c + D_d\dot{x}_c + K_d x_c = F_{ext}$$

where $M_d$, $D_d$, and $K_d$ are the virtual mass, damping, and stiffness, and $x_c$ is the commanded position offset.

- **Impedance control**: the robot's interaction with the environment is regulated by a desired impedance, typically implemented at the joint or Cartesian level.
- **Hybrid force/position control**: force is controlled along constrained directions (for example, the insertion axis) and position along the others.

#### Search Strategies (Blind or Large Error)

- **Spiral search**: moving outward in a spiral while pressing lightly until the peg drops into the hole (detected by a force or position change).
- **Raster or grid search**: systematic scanning.
- **Tilt-and-wiggle**: small angular oscillation while applying insertion force to help the peg find the hole edge.
- **Learning-based methods**: reinforcement or imitation learning policies for insertion [Inference: performance varies with training data, sensing, and task variation; validate carefully before production use].

#### Passive versus Active Comparison

| Attribute | Passive Compliance | Active Compliance |
| --- | --- | --- |
| Response speed | Instant, mechanical | Limited by sensor and control bandwidth |
| Complexity | Low (hardware only) | High (sensor, tuning, software) |
| Adjustability | Fixed or manual | Software-tunable |
| Data / diagnostics | None | Force data logged for quality checks |
| Handles large unknown errors | Limited by travel | Yes, with search strategies |
| Cost | Low to medium | Medium to high |
| Robustness | High | Depends on tuning and sensor health |
| Precision after insertion | Can degrade (return accuracy) | Can be high |

#### Hybrid Strategy

Use passive compliance for fast, high-frequency contact events and active control for slow force regulation, search, and quality monitoring. The passive element also protects against sensor latency during initial contact.

### Selection Matrix by Application

| Application | Typical Error | Recommended Device | Notes |
| --- | --- | --- | --- |
| Peg-in-hole, close fit, chamfered | Up to fraction of chamfer width | Elastomer-shear or flexure RCC | Match compliance center to peg tip |
| Connector mating (USB, board-to-board) | Lateral offsets, small tilt | Floating plate, compliant fingers | Limit insertion force; consider locking |
| Screw starting / threaded fasteners | Lateral, angular | Floating spring unit, torque-limited driver | Add axial compliance for thread engagement |
| Bearing or bushing press-in | Small lateral and tilt | RCC with high axial stiffness, active F/T | Watch press force curve for quality |
| Gear meshing | Angular phase and lateral | Active F/T with search, compliant fingers | Rotational search to find tooth alignment |
| Snap-fit assembly | Small lateral | Light compliance plus force monitoring | Force-displacement signature confirms snap |
| Hose or tube insertion | Flexible part, angular | Compliant fingers, guides, active F/T | Part deforms, so guide features help |
| Battery or module insertion into housing | Lateral, guided rails | Floating plate, passive guides | Use lead-in features |
| Wire or pin insertion into terminals | Very small clearance | Vision plus active compliance | Passive alone rarely sufficient |
| Overhead or horizontal insertion | Gravity sag matters | Locking or pneumatic compliance | Check sag and orientation |

### Trade-Offs and Common Pitfalls

- **Compliance versus accuracy**: passive compliance can leave the part offset after insertion; if final position matters, verify with a locating feature or use a lock.
- **Stack height and weight**: the device increases the tool length and moment on the wrist; update the payload and TCP data.
- **Center mismatch**: an incorrectly placed compliance center can worsen jamming.
- **Sag and orientation**: gravity shifts the neutral position of soft devices, so behavior differs in vertical versus horizontal use.
- **Speed**: high approach speed produces force spikes regardless of compliance.
- **Over-reliance on compliance**: large error budgets are better solved by improving calibration, vision guidance, fixtures, and part chamfers.
- **Elastomer aging**: stiffness drifts with time, temperature, and contamination.
- **Inaccurate assumptions**: friction coefficients, clearance, and errors are often estimated; validate with tests.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Peg jams at entry | Compliance center offset, insufficient chamfer, angular error too large | Move the center toward the peg tip, add chamfer, reduce tilt error |
| Peg enters then wedges deeper | Angular stiffness too high, or friction too high | Lower angular stiffness, add lubrication, reduce insertion force |
| Oscillation after contact | Low damping, resonance with trajectory | Add damping, slow approach, change stiffness |
| Insertion works vertically but fails horizontally | Gravity sag shifts neutral position | Preload or stiffen, use locking unit, re-teach in orientation |
| Inconsistent success | Error budget exceeds device range | Improve calibration or fixtures, increase travel, add vision |
| Insertion force too high | Device too stiff, or impact speed too high | Reduce stiffness, slow approach, use active force limit |
| Part misplaced after insertion | Compliant return accuracy poor | Add a locking unit, or a final locating step |
| Device drifts over time | Elastomer relaxation, wear | Replace elements, check preload |
| Active search takes too long | Search parameters too conservative or too large | Tune spiral pitch and speed, add vision pre-alignment |
| Force sensor readings noisy | Vibration, tool mass mis-set | Update payload data, filter signals, isolate sensor |

### Verification Checklist

1. Error budget documented with lateral, angular, and axial components.
2. Allowable insertion force and moment defined from part limits.
3. Stiffness window computed from force limit, gravity, and inertial requirements.
4. Compliance center located relative to the effective contact point.
5. Travel and hard stops verified against the worst-case error.
6. Natural frequency and approach speed checked against trajectory and force limits.
7. Environmental, interface, and payload compatibility confirmed.
8. Tool data (mass, center of gravity, TCP) updated in the controller.
9. Trials run at the extremes of the error budget with force logging.
10. Endurance and drift checks scheduled.

### Safety and Reliability Considerations

- Compliance devices are process-accuracy and equipment-protection components, and they do not by themselves constitute safeguarding of persons. Risk assessment and standards such as ISO 10218, ISO 12100, and ISO/TS 15066 govern safety functions [verify current editions].
- Preloaded springs and pneumatic units store energy; use appropriate release procedures during service.
- If a compliant or locking element carries the part load, consider fail-safe behavior on loss of air or element failure, so the part cannot drop or move unexpectedly.
- Active force-control strategies must be validated for safe behavior under sensor faults, loss of signal, and unexpected contact [Inference: required validation depth depends on the application and risk assessment].
- Manufacturer specifications (stiffness, center location, stroke, load rating) vary by model; validate on the actual installation.

### Conclusion

Selecting compliance for insertion starts with a quantified error budget and the limits of the parts, then determines whether better calibration, chamfers, or fixtures can remove the need. Where compliance is required, the choice among RCC devices, floating plates, pneumatic or locking units, compliant fingers, and active force control depends on the size and predictability of the errors, the allowable force, the required post-insertion accuracy, and the environment. Stiffness must fall within a window bounded by the force limit on one side and gravity, inertia, and return requirements on the other, and the compliance center must sit near the contact point to avoid coupled, jam-prone behavior. Every selection should be confirmed by insertion trials at the extremes of the error budget with force measurement.

**Related Topics**

- Remote Center Compliance (RCC) design and center placement
- Spring and elastomer compliance elements
- Locking and pneumatic compliance units
- Force/torque sensing, admittance and impedance control
- Search strategies for blind and large-error insertion
- Chamfer and lead-in design for assembly (design for assembly)
- Vision-guided alignment for insertion
- Damping and vibration isolation for tooling
- Overload and crash protection devices