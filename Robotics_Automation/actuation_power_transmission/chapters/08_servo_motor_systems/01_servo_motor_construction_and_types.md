## Servo Motor Construction and Types


### Overview

A servo motor is not a distinct motor topology in itself but rather any motor integrated with a position or velocity feedback sensor and a closed-loop controller, forming a complete motion actuation subsystem capable of precisely tracking a commanded position, velocity, or torque reference. The term spans several underlying motor technologies — DC brushed, AC induction, and permanent magnet synchronous/brushless — each offering distinct trade-offs when packaged as a servo system. This document surveys the principal servo motor construction types, their feedback integration, and comparative selection considerations.

### Defining Characteristic: Closed-Loop Feedback Integration

**Key Points**

- What distinguishes a "servo motor" from the underlying bare motor technologies discussed in prior chapters (induction, synchronous, PMSM, BLDC, stepper) is the integration of continuous position/velocity feedback and a closed-loop control algorithm, structurally identical in principle to the cascaded position/speed/current loop architecture introduced under Field-Oriented Control Basics.
- This closed-loop integration is precisely what the active-correction closed-loop stepper architectures discussed under Open-Loop vs Closed-Loop Stepper Control approximate when applied to stepper hardware — a servo motor system can be understood as the general case of that same closed-loop philosophy, applied across any suitable underlying motor technology rather than specifically to stepper hardware.
- A "servo system" or "servo drive" more precisely refers to the complete assembly: motor, feedback sensor, and drive/controller electronics operating together, though the term "servo motor" colloquially often refers to the motor unit alone, understood to be paired with matching feedback and drive electronics.

### Brushed DC Servo Motors

**Key Points**

- Uses a conventional brushed DC motor (permanent magnet stator field, wound rotor armature commutated mechanically via brushes) as the actuator, paired with an encoder or tachometer for feedback and a DC motor drive (typically an H-bridge with current/PWM control, structurally similar to the stepper H-bridge drive described under Stepper Driver Circuits, though here driving a single continuously-rotating winding rather than switched stepper phases).
- Historically the dominant servo motor technology due to the brushed DC motor's simple, linear torque-current relationship ($T \propto I_a$) and straightforward control, requiring no coordinate transformation or commutation timing complexity.
- Mechanical brush/commutator wear imposes maintenance requirements and limits maximum speed, operating life, and environments (dust, vacuum, explosive atmospheres) where brush arcing or debris is problematic — the same fundamental limitation motivating the shift toward brushless technologies discussed under BLDC Motor Construction and Principles.
- Largely displaced by brushless (BLDC/PMSM) servo motors in modern high-performance and industrial applications, though still found in cost-sensitive or legacy systems where brush maintenance is acceptable.

### AC Induction Servo Motors

**Key Points**

- Uses a standard induction motor (per Induction Motor Construction and Operation) driven via field-oriented control (per Variable Frequency Drives and Field-Oriented Control Basics) with closed-loop speed or position feedback, exploiting the induction motor's ruggedness and brushless construction without requiring permanent magnets.
- Requires more sophisticated control than PMSM-based servos because torque production depends on maintaining appropriate rotor flux (established via magnetizing current, as discussed under Induction Motor Construction and Operation) rather than a fixed permanent-magnet flux, adding rotor time constant estimation and flux regulation to the control task.
- Generally lower torque density and dynamic response than PMSM-based servos of comparable frame size, since induction motors dedicate a portion of stator current to establishing rotor flux (magnetizing current) rather than torque production alone — a distinction directly following from the torque equation comparison discussed under Permanent Magnet Synchronous Motors.
- Selected where magnet-free construction is specifically valued (cost, high-temperature tolerance, avoiding rare-earth material supply/demagnetization concerns) despite the reduced torque density and control complexity relative to PMSM servos.

### Permanent Magnet Synchronous (PMSM/Brushless) Servo Motors

**Key Points**

- The dominant modern servo motor technology, built on the PMSM/BLDC construction principles detailed under Permanent Magnet Synchronous Motors and BLDC Motor Construction and Principles, almost universally driven via sinusoidal FOC (per Field-Oriented Control Basics and Trapezoidal and Sinusoidal Commutation) for smooth, low-ripple torque output.
- Combines the highest torque density, highest efficiency (no rotor electrical loss, as established under Permanent Magnet Synchronous Motors), and best dynamic response among common servo motor technologies, at the cost of higher magnet material cost and the demagnetization risk considerations discussed under Permanent Magnet Synchronous Motors.
- Typically integrated with a high-resolution encoder or resolver (per Field-Oriented Control Basics and Hall Effect and Sensorless Commutation) for accurate continuous rotor angle feedback, essential to both correct FOC commutation and precise position-loop control.
- The reference-point technology against which brushed DC, induction, and stepper-based servo alternatives are typically compared in modern high-performance actuation system design.

### Feedback Sensor Types Used in Servo Systems

**Key Points**

- **Incremental encoders**: provide relative position/speed information via quadrature pulse counting, requiring a homing routine to establish absolute position reference at power-up, similar in concept to the homing requirement discussed for open-loop stepper systems under Open-Loop vs Closed-Loop Stepper Control, though here the encoder provides continuous rather than step-count-only feedback.
- **Absolute encoders**: provide a unique position reading immediately at power-up without requiring a homing sequence, at higher cost and typically more complex communication interfacing (serial absolute protocols) than simple incremental quadrature output.
- **Resolvers**: electromechanical rotary transformers providing analog sine/cosine position signals, valued for ruggedness and tolerance of harsh environments (vibration, temperature extremes, contamination) relative to optical encoders, common in aerospace, automotive, and heavy industrial servo applications.
- **Tachometers**: provide direct velocity feedback (rather than position), historically used in simpler analog servo systems or as a supplementary velocity signal alongside a position encoder in more advanced digital servo systems.

### Diagram: Servo Motor Technology Comparison

```mermaid
flowchart TD
    A[Servo Motor Technology Selection] --> B[Brushed DC Servo]
    A --> C[AC Induction Servo]
    A --> D[PMSM/Brushless Servo]
    B --> E["Simple linear torque-current control<br/>Brush wear/maintenance<br/>Lower max speed"]
    C --> F["Magnet-free, rugged<br/>Requires flux regulation<br/>Lower torque density"]
    D --> G["Highest torque density/efficiency<br/>Requires FOC + high-res feedback<br/>Demagnetization risk consideration"]
```

### Rotary vs. Linear Servo Motor Construction

**Key Points**

- **Rotary servo motors**: the conventional cylindrical rotor/stator arrangement described throughout this and prior chapters, coupled to the driven load via a shaft, gearbox, belt, or lead screw for translation into the final motion type required.
- **Linear servo motors**: the same underlying electromagnetic principles (typically PMSM-based) "unrolled" into a flat or tubular translating structure, directly producing linear force/motion without a mechanical rotary-to-linear conversion stage — eliminating backlash, wear, and compliance associated with lead screws or belts, at the cost of typically higher component cost and the need for a linear (rather than rotary) position feedback sensor.
- Selection between rotary-with-mechanical-conversion and direct linear servo construction depends on application-specific requirements for positioning accuracy, speed, travel length, and acceptable mechanical complexity/cost.

### Direct-Drive vs. Geared Servo Configurations

**Key Points**

- **Direct-drive servo motors**: the motor rotor couples directly to the load with no intermediate gearbox, eliminating backlash, gear wear, and mechanical compliance, at the cost of requiring a motor sized to deliver the full required torque directly (since no mechanical torque multiplication via gearing is available) — favored in high-precision applications (robotics joints, optical/camera positioning, semiconductor equipment) where backlash-free motion is critical.
- **Geared servo motors**: a gearbox (planetary, harmonic, or cycloidal, among other types) multiplies motor torque and reduces speed to match load requirements, allowing a smaller, lower-torque (and typically lower-cost) motor to drive a given load, at the cost of introducing backlash (except in specifically zero-backlash gear designs such as certain harmonic drives), additional mechanical complexity, and some efficiency loss through the gear train.
- The choice between direct-drive and geared configurations is a system-level torque/speed matching and precision trade-off decision rather than a fundamental servo motor construction category, applicable across brushed DC, induction, and PMSM servo motor types alike.

### Applications and Selection Guidance

**Key Points**

- Choose **PMSM/brushless servo motors** as the default for modern high-performance applications demanding precision, dynamic response, and efficiency: robotics, CNC machine axes, semiconductor manufacturing equipment, camera/optical gimbals, and precision automation generally.
- Choose **brushed DC servo motors** only where legacy compatibility, lowest control complexity, or lowest initial cost outweigh the brush maintenance and performance limitations relative to brushless alternatives.
- Choose **AC induction servo motors** where magnet-free construction is specifically required (extreme temperature environments, avoiding rare-earth magnet supply or demagnetization risk) and the associated torque density/control complexity trade-offs are acceptable.
- Select feedback sensor type (incremental encoder, absolute encoder, resolver, or tachometer) based on the application's need for power-up absolute position knowledge, environmental ruggedness, and cost sensitivity, per the trade-offs outlined above.
- Select direct-drive versus geared configuration and rotary versus linear construction based on the specific application's precision, backlash tolerance, torque/speed matching, and travel/motion type requirements.

**Related Topics**

- Field-Oriented Control Basics
- Permanent Magnet Synchronous Motors
- BLDC Motor Construction and Principles
- Induction Motor Construction and Operation
- Open-Loop vs Closed-Loop Stepper Control
- Encoder and Resolver Feedback Technologies
- Direct-Drive vs. Geared Actuator Design Trade-offs