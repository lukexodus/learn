## Electric Motors: DC, Brushless, Stepper


### Definition and Scope

An electric motor converts electrical energy into mechanical rotary (or, for linear variants, translational) motion via electromagnetic interaction between current-carrying conductors and magnetic fields. In robotics and automation systems architecture, motor selection is the point at which the torque, speed, and power requirements derived from dynamics analysis and refined through drivetrain design are matched to a specific electromechanical actuator technology, and the choice among DC, brushless, and stepper motor types is one of the most consequential actuation decisions, directly shaping the control system architecture, achievable performance, and reliability characteristics of the resulting joint or mechanism.

**Key Points**

- All three motor types operate on the same underlying principle — the **Lorentz force** on a current-carrying conductor in a magnetic field — but differ fundamentally in **commutation method** (how current is switched to produce continuous rotation), which drives their distinct performance, control, and reliability characteristics.
- **Brushed DC motors** use mechanical commutation (physical brushes and a commutator); **brushless DC (BLDC) motors** use electronic commutation; **stepper motors** use open-loop, discrete electronically-commutated steps.
- Motor selection must satisfy the torque-speed operating envelope established through the dynamics analysis and drivetrain gear-ratio selection covered earlier, while also matching the control architecture's requirements for feedback, precision, and dynamic response.
- Motor **torque constant ($K_t$)** and **back-EMF constant ($K_e$)** are the fundamental electromechanical parameters linking electrical input (current, voltage) to mechanical output (torque, speed) across all DC-type motor variants.

### Fundamental Electromechanical Relationships

For DC-type motors (both brushed and brushless), torque and back-EMF are linearly related to current and speed respectively:

$$\tau = K_t \cdot I \qquad V_{emf} = K_e \cdot \omega$$

Where $\tau$ is torque, $I$ is armature/phase current, $K_t$ is the torque constant, $V_{emf}$ is the back-EMF voltage, $K_e$ is the back-EMF constant, and $\omega$ is angular velocity. In SI units, $K_t$ and $K_e$ are numerically equal. The motor's steady-state speed-torque curve follows from the circuit relationship $V = I R + K_e \omega$ (where $V$ is applied voltage and $R$ is winding resistance), producing a characteristic linear trade-off between speed and torque at a fixed applied voltage — directly informing the actuator sizing analysis that follows from the dynamics-derived torque/speed envelope.

```mermaid
flowchart LR
    A["Applied Voltage V"] --> B["Motor Circuit:<br/>V = I·R + Ke·ω"]
    B --> C["Current I"]
    C --> D["Torque τ = Kt·I"]
    D --> E["Mechanical Load<br/>(reflected via drivetrain)"]
```

### Brushed DC Motors

Brushed DC motors use a mechanical commutator and spring-loaded brushes to periodically reverse current direction in the rotor windings as it rotates, maintaining continuous torque production without external electronic switching.

- **Operating principle** — the commutator/brush assembly performs mechanical commutation; a simple DC voltage applied to the motor terminals directly produces rotation, requiring no external commutation electronics for basic operation.
- **Advantages** — simple, low-cost drive electronics (a basic H-bridge is often sufficient for speed and direction control); well-understood, linear torque-speed behavior; widely available across a broad range of sizes and power levels.
- **Disadvantages** — brush wear is a consumable failure mode limiting service life and requiring periodic maintenance/replacement; brush-commutator sparking generates electrical noise (relevant to EMI considerations near sensitive electronics) and is unsuitable for explosive or highly sensitive environments; generally lower power density and efficiency than brushless equivalents.
- **Typical robotics use** — low-cost, non-critical, or low-duty-cycle applications where brush wear over the product's service life is acceptable, and applications prioritizing simple, low-cost drive electronics over maximum performance or longevity.

### Brushless DC (BLDC) Motors

BLDC motors relocate the permanent magnets to the rotor and the windings to the stator, eliminating the mechanical brush-commutator assembly entirely; commutation is instead performed electronically by a motor controller that switches current through the stator windings in a sequence synchronized to rotor position.

- **Operating principle** — an electronic controller (often using Hall-effect sensors or sensorless back-EMF sensing for rotor position feedback) energizes stator winding phases in a sequence that maintains a rotating magnetic field appropriately offset from the rotor's permanent-magnet field, producing continuous torque without mechanical contact between rotor and stator.
- **Advantages** — no brush wear, substantially extending service life and reducing maintenance relative to brushed DC motors; higher power density and efficiency (less energy lost to brush friction and resistive/sparking losses); lower electrical noise generation; generally superior dynamic performance (higher achievable acceleration due to lower rotor inertia relative to torque output).
- **Disadvantages** — requires more complex and costly drive electronics (an electronic speed controller performing the commutation function previously handled mechanically); requires rotor position sensing (Hall sensors, encoders, or sensorless back-EMF estimation), adding system complexity.
- **Typical robotics use** — the dominant actuator choice in modern precision robotics, industrial robot joints, and performance-critical applications, given its favorable combination of power density, efficiency, controllability, and long service life; commonly paired with the planetary or harmonic drive transmissions discussed in the drivetrain section, and frequently integrated with position/velocity feedback for closed-loop servo control.

```mermaid
flowchart TD
    subgraph Brushed["Brushed DC"]
        BM["Rotor: Windings<br/>Stator: Permanent Magnets"]
        BC["Mechanical Commutation<br/>(brushes + commutator)"]
        BM --> BC
    end
    subgraph BLDC["Brushless DC (BLDC)"]
        BLM["Rotor: Permanent Magnets<br/>Stator: Windings"]
        BLC["Electronic Commutation<br/>(controller + position feedback)"]
        BLM --> BLC
    end
```

### Stepper Motors

Stepper motors are electronically-commutated motors specifically designed to rotate in discrete, fixed angular increments ("steps") in response to a sequence of electrical pulses, rather than producing smooth continuous rotation directly proportional to a continuous applied voltage.

- **Operating principle** — the stator contains multiple winding phases that are energized in a defined sequence, each energization step causing the rotor to align to a new discrete angular position; common step angles range from 1.8° (200 steps/revolution) to finer resolutions, and **microstepping** (proportionally energizing adjacent phases) can further subdivide each full step for smoother motion and higher effective resolution.
- **Advantages** — inherently precise, repeatable positioning without necessarily requiring closed-loop position feedback for many applications (open-loop position control, since commanding a known number of steps corresponds to a known angular displacement); simple to control from a digital pulse sequence; excellent holding torque at zero speed (useful for position-holding without continuous active control effort).
- **Disadvantages** — open-loop operation risks **step loss** (missed steps under excessive load, acceleration, or mechanical obstruction) with no inherent feedback to detect this, potentially causing silent loss of positioning accuracy until externally re-referenced (e.g., via a homing routine or limit switch); generally lower efficiency and higher resonance/vibration tendency at certain speeds compared to BLDC motors; torque typically decreases more significantly with increasing speed than in BLDC motors, limiting high-speed performance.
- **Typical robotics use** — open-loop positioning applications where cost and control simplicity are prioritized over closed-loop precision and step-loss immunity (e.g., 3D printer axes, lower-cost CNC positioning, non-critical indexing mechanisms); increasingly supplemented with closed-loop encoder feedback ("closed-loop stepper" systems) in applications requiring step-loss detection and correction while retaining the stepper's simple open-loop-style control approach.

### Comparative Summary

| Characteristic | Brushed DC | Brushless DC (BLDC) | Stepper |
| --- | --- | --- | --- |
| Commutation | Mechanical (brushes) | Electronic (controller + position sensing) | Electronic (open-loop step sequence) |
| Service life / wear | Limited by brush wear | Long (no brush wear) | Long (no brush wear) |
| Drive electronics complexity | Low | Moderate–high | Low–moderate |
| Position feedback required | No (for basic speed/direction control) | Yes (commutation feedback; additional feedback for closed-loop servo control) | No (inherent open-loop; optional for closed-loop variants) |
| Positioning approach | Requires external feedback for precise position control | Requires external feedback (encoder/resolver) for precise position control | Inherent open-loop step-counting; risk of step loss |
| Typical robotics application | Low-cost, non-critical actuation | Precision robot joints, servo drives, performance-critical actuation | Open-loop positioning, cost-sensitive indexing |

### Motor Selection in the Systems Architecture Context

Motor type selection directly follows from the torque-speed operating envelope established through dynamics analysis (RNEA-based joint torque requirements across the operating range) and refined through drivetrain gear-ratio selection (which determines the actual torque/speed the motor itself must deliver, accounting for reflected inertia and transmission efficiency $\eta$). The selected motor type also determines the required control system architecture: BLDC motors require electronic commutation and position/velocity feedback integrated into the control loop; brushed DC motors require simpler drive electronics but no less careful thermal and current-limiting design; stepper motors shift complexity from feedback-based closed-loop control toward accurate open-loop step-sequence generation, with step-loss risk becoming a design consideration requiring either adequate torque margin or supplementary feedback. The chosen motor's back-EMF and torque constants ($K_e$, $K_t$) become key parameters in the motor-controller interface specification, connecting mechanical actuation design directly to the electrical and control system architecture domains covered in subsequent chapters.

### Common Pitfalls

- **Selecting stepper motors for high-load or high-dynamic applications without margin**: choosing a stepper motor for a joint subject to significant, variable inertial or gravitational loading (as established via dynamics analysis) without sufficient torque margin against step loss, risking silent positioning errors under worst-case dynamic conditions that an open-loop system cannot detect or correct.
- **Underestimating BLDC drive electronics complexity and cost**: selecting BLDC motors purely for their performance advantages without accounting for the added cost, design effort, and potential EMI/thermal considerations of the required electronic commutation and feedback system, particularly in cost-sensitive or rapid-development programs.
- **Neglecting brush wear in service-life-critical brushed DC applications**: selecting a brushed DC motor for an application with a long required service life or high duty cycle without accounting for brush replacement intervals, resulting in unplanned maintenance requirements inconsistent with maintainer needs identified during stakeholder needs analysis.
- **Mismatching motor speed-torque curve to the actual gear-ratio-adjusted operating point**: selecting a motor based on its nameplate or peak ratings without verifying its continuous operating point (accounting for the selected gear ratio from the drivetrain design) falls within its continuous (not just peak/intermittent) torque-speed rating, risking thermal overload during sustained operation. [Inference: the specific continuous-vs-peak derating margin required is motor- and duty-cycle-dependent, and is typically confirmed against manufacturer thermal data rather than a universal rule of thumb.]

**Next Steps**

- Motor controllers and drive electronics (H-bridges, electronic speed controllers, stepper drivers)
- Position and velocity feedback devices (encoders, resolvers, Hall sensors)
- Closed-loop servo control and PID/model-based control law design
- Motor thermal management and continuous vs. peak torque rating
- Microstepping and closed-loop stepper systems
- Actuator sizing methodology integrating motor, drivetrain, and dynamics analysis
- Linear actuators and alternative actuation technologies (pneumatic, hydraulic, piezoelectric)