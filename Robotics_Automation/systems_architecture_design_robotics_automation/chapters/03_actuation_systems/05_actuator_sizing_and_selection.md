## Actuator Sizing and Selection


### Definition and Scope

Actuator sizing and selection is the systems-integrating engineering activity that combines the outputs of kinematic mechanism design, dynamics analysis, drivetrain/transmission design, and actuation technology selection (electric, hydraulic, or pneumatic) into a final, specific actuator specification capable of meeting a joint or mechanism's complete performance envelope. Rather than introducing new theory, this item is the synthesis point of the mechanical and actuation chapters, walking through the systematic process by which the torque, speed, and power requirements established earlier are converted into a concrete, procurable or designable actuator selection — the final decision point before an actuator specification can be verified against requirements per the V-model.

**Key Points**

- Actuator sizing is fundamentally a **worst-case envelope problem**: the selected actuator must satisfy torque, speed, and power requirements across the full range of operating conditions (configuration, payload, speed, acceleration) the mechanism will encounter, not merely at a single nominal operating point.
- The sizing process **integrates outputs from every prior mechanical chapter item**: kinematics (motion requirements), dynamics (torque/force requirements via Newton-Euler/Lagrangian analysis), drivetrain design (gear ratio, reflected inertia, efficiency), material selection and structural analysis (mass and stiffness constraints feeding back into dynamics), and actuation technology selection (electric/hydraulic/pneumatic).
- A **duty cycle analysis** — characterizing how an actuator's load varies over its actual operating profile, not just at a single worst-case instant — is essential for correctly distinguishing peak/intermittent rating requirements from continuous rating requirements.
- Actuator selection must include explicit **margin** to account for analytical uncertainty, environmental derating, and manufacturing/performance variation, with the appropriate margin size itself a considered engineering decision rather than an arbitrary safety factor.

### The Actuator Sizing Process

```mermaid
flowchart TD
    A["Kinematic Requirements<br/>(motion profile: position, velocity, acceleration)"]
    B["Dynamics Analysis<br/>(Newton-Euler / Lagrangian:<br/>torque/force vs. configuration & payload)"]
    C["Drivetrain Design<br/>(gear ratio N, reflected inertia,<br/>efficiency η, backlash)"]
    D["Duty Cycle Analysis<br/>(load profile over operating time)"]
    E["Actuation Technology Selection<br/>(electric / hydraulic / pneumatic)"]
    F["Candidate Actuator Screening<br/>(torque-speed curve comparison)"]
    G["Margin & Derating Application"]
    H["Final Actuator Specification"]

    A --> B --> C --> D --> F
    E --> F
    F --> G --> H
```

### Step 1: Compile the Motion and Load Envelope

The first step aggregates the kinematic motion profile (required position, velocity, and acceleration ranges from mechanism design and workspace analysis) with the dynamics-derived torque/force requirements across that motion profile, computed via the Recursive Newton-Euler Algorithm or the Lagrangian manipulator dynamics equation established earlier:

$$\tau(t) = M(q(t))\,\ddot{q}(t) + C(q(t), \dot{q}(t))\,\dot{q}(t) + G(q(t)) + \tau_{ext}(t)$$

This must be evaluated not at a single configuration but across the full range of configurations $q(t)$, velocities $\dot{q}(t)$, and accelerations $\ddot{q}(t)$ the mechanism will actually experience, including the worst-case payload condition and any external force/contact loading, producing a torque-versus-time (or torque-versus-configuration) envelope rather than a single design point.

### Step 2: Apply Drivetrain Transformation

The joint-level torque envelope from Step 1 is transformed to the actuator's own shaft using the drivetrain relationships established previously, incorporating gear ratio, reflected inertia, and efficiency:

$$\tau_{motor}(t) = \frac{\tau_{joint}(t)}{\eta \cdot N} + J_{motor}\,\ddot{\theta}_{motor}(t)$$

Where $\tau_{joint}(t)$ is the required joint torque from Step 1, $\eta$ and $N$ are the transmission efficiency and gear ratio from drivetrain design, and the second term adds the actuator's own rotor inertia's torque contribution at the actuator's (higher, gear-ratio-multiplied) angular acceleration $\ddot{\theta}_{motor}$ — directly incorporating the reflected-inertia analysis from the drivetrain discussion, where the motor's own inertia often dominates at high gear ratios even as the reflected load inertia becomes negligible.

### Step 3: Duty Cycle Analysis

Real actuator loading rarely sits continuously at the worst-case value; a duty cycle analysis characterizes how torque demand actually varies over a representative operating cycle, distinguishing peak (short-duration, higher-magnitude) from continuous (sustained, lower-magnitude) requirements.

- **Peak/intermittent rating** — the maximum torque an actuator can deliver for a short duration without immediate damage, typically limited by peak current capability (electrical) or peak pressure capability (fluid power) rather than thermal considerations.
- **Continuous (RMS) rating** — the sustained torque an actuator can deliver indefinitely without exceeding thermal limits, generally the more restrictive rating for applications with any significant duty cycle (rather than brief, infrequent peak demands).
- **RMS torque calculation** — for a cyclic duty profile with distinct torque values $\tau_i$ sustained for durations $t_i$ within a total cycle time $T$, the effective continuous (thermal) torque requirement is:

$$\tau_{RMS} = \sqrt{\frac{\sum_i \tau_i^2\, t_i}{T}}$$

This RMS value, not the peak instantaneous torque, is compared against the actuator's continuous torque rating, while the peak instantaneous torque (from Step 2) is separately compared against the actuator's peak/intermittent rating — both checks are required, since an actuator adequately rated for RMS/continuous load can still be damaged by an under-rated peak, and vice versa.

**Example**

A robot joint's duty cycle over a repetitive pick-and-place task might involve a brief high-torque acceleration phase (0.3 s at 40 N·m), a moderate-torque constant-velocity transport phase (1.2 s at 12 N·m), a brief high-torque deceleration phase (0.3 s at 35 N·m), and a low-torque dwell/idle phase (2.2 s at 3 N·m), repeating every 4 seconds. The peak instantaneous requirement (40 N·m) is checked against the candidate actuator's peak rating, while the RMS torque computed across the full 4-second cycle — substantially lower than the peak value due to the short duration of the high-torque phases — is checked against the continuous rating, often allowing selection of a smaller, more efficient actuator than a naive "size for peak torque continuously" approach would suggest.

### Step 4: Torque-Speed Curve Screening

Candidate actuators are screened by plotting the required torque-speed operating envelope (from Steps 1–3) against each candidate's torque-speed curve (the characteristic linear or near-linear speed-torque trade-off curve established for DC-type motors, or the equivalent pressure-flow characteristics for hydraulic/pneumatic actuators), confirming the full required operating envelope — not merely a single nominal point — falls within the actuator's capability at every point along the profile, including simultaneously satisfying both peak and continuous ratings at their respective operating points.

```mermaid
flowchart LR
    Req["Required Torque-Speed<br/>Envelope (from Steps 1-3)"] --> Compare["Compare against<br/>Candidate Torque-Speed Curve"]
    Compare -->|envelope inside curve| Pass["Candidate Viable"]
    Compare -->|envelope exceeds curve<br/>at any point| Fail["Candidate Rejected /<br/>Re-evaluate gear ratio"]
```

### Step 5: Margin and Derating

Selected actuator capability should exceed the computed requirement by an explicit, justified margin, accounting for:

- **Analytical uncertainty** — dynamics models (mass properties, friction estimates, external load assumptions) carry some inherent uncertainty, and margin absorbs the risk that actual requirements slightly exceed analytical predictions.
- **Environmental derating** — actuator performance (particularly continuous torque rating for electric motors) typically derates with ambient temperature and altitude/air density (for convection-cooled components), requiring margin sized to the actual operating environment established during stakeholder needs analysis, not a generic room-temperature datasheet rating.
- **Manufacturing and performance variation** — real components exhibit some variation from nominal datasheet performance, and adequate margin ensures the full population of manufactured actuators (not just a best-case sample) meets requirements.
- **Future growth/design margin** — many programs intentionally reserve margin for anticipated future requirement growth (e.g., a payload capacity increase in a later product variant), a deliberate engineering and program management decision distinct from margin covering pure analytical/manufacturing uncertainty.

Margin is typically expressed as a percentage above the computed requirement (e.g., sizing to 125–150% of computed continuous torque requirement is a common starting approach, though the appropriate figure is application- and risk-tolerance-dependent) rather than as a fixed universal safety factor, and — consistent with the gold-plating pitfall identified in requirements engineering — excessive, unjustified margin should be avoided, since it drives up actuator size, mass, cost, and power consumption without a corresponding, traceable benefit.

### Actuator Sizing Across Actuation Technologies

The sizing methodology's fundamental structure (compile load envelope → transform through drivetrain/transmission → duty cycle analysis → screen against candidate performance curves → apply margin) applies across all three actuation technologies covered in this chapter, with technology-specific adaptations:

| Sizing Consideration | Electric (DC/BLDC/Stepper) | Hydraulic | Pneumatic |
| --- | --- | --- | --- |
| Peak capability limit | Peak current rating | System relief pressure | Supply pressure (fixed, facility-level) |
| Continuous capability limit | Thermal (continuous current) rating | Continuous flow/pressure capacity of power unit | Facility air supply flow capacity |
| Key sizing parameters | $K_t$, winding resistance, thermal resistance | Piston area, system pressure, pump flow rate | Piston area, supply pressure, valve flow (Cv) rating |
| Duty cycle sensitivity | High (thermal RMS calculation critical) | Moderate (pump/reservoir sizing) | Lower (typically simpler binary duty cycles) |

### Actuator Sizing in the Systems Architecture Context

Actuator sizing and selection is the culminating verification-enabling activity of the mechanical/actuation design chapters: its output — a specific, fully specified actuator with confirmed torque-speed-power capability across the required operating envelope — becomes the input to the servo control system design (for electric actuation) or valve/control system design (for hydraulic/pneumatic actuation), and the actuator's confirmed performance envelope becomes a directly verifiable subsystem-level requirement, checked via the "Analysis" verification method (the sizing calculation itself, documented and traceable per the RTM discipline established in requirements engineering) and subsequently confirmed via physical "Test" during subsystem integration and verification per the V-model.

### Common Pitfalls

- **Sizing to a single nominal operating point rather than the full envelope**: selecting an actuator based on torque/speed requirements at one representative configuration or payload condition, missing a worst-case combination elsewhere in the operating envelope (e.g., maximum payload at maximum reach combined with maximum required acceleration) that actually governs the true sizing requirement.
- **Conflating peak and continuous ratings**: sizing an actuator using its peak/intermittent torque rating as though it were available continuously, resulting in thermal overload during sustained operation despite the actuator's peak capability appearing to satisfy the computed torque requirement.
- **Neglecting duty cycle in continuous rating verification**: computing a continuous torque requirement using only the worst-case instantaneous torque rather than a proper RMS duty cycle calculation, resulting in an oversized (and unnecessarily costly, heavy, or power-hungry) actuator selection relative to what the actual duty cycle requires.
- **Applying margin inconsistently or without justification**: either omitting margin entirely (leaving no buffer for analytical uncertainty or environmental derating, risking underperformance in the field) or applying excessive, unjustified margin at every step of a multi-stage sizing calculation (compounding conservatism into a substantially oversized final actuator), rather than applying a single, deliberately sized and documented margin appropriate to the actual uncertainty and risk involved. [Inference: the specific appropriate margin percentage is highly application- and industry-dependent, and general guidance here should not be read as a universally applicable fixed value.]
- **Ignoring environmental derating from the actual operating environment**: applying a candidate actuator's room-temperature datasheet continuous rating directly to a sizing calculation without derating for the actual specified operating ambient temperature or enclosure thermal conditions established during stakeholder needs analysis, risking an actuator that performs adequately in bench testing but is undersized in actual field operating conditions.

**Next Steps**

- Actuator datasheet interpretation and manufacturer derating curve application
- Thermal modeling and continuous-duty verification testing methods
- Trade study methodology for actuation technology selection (electric vs. hydraulic vs. pneumatic)
- Motion profile generation and trajectory planning informing kinematic/dynamic requirements
- Integration of actuator sizing with control system bandwidth requirements (servo systems)
- Cost, mass, and power budget trade-offs in actuator selection
- Verification test planning for actuator performance requirements