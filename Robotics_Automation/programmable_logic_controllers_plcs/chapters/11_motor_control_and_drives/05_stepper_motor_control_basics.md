## Stepper Motor Control Basics

### Overview

Stepper motors convert discrete electrical pulses into precise, incremental mechanical rotation, making them a widely used actuator for positioning applications where cost-effective, repeatable open-loop motion control is sufficient. Unlike servo systems, standard stepper control does not require closed-loop feedback to operate, though closed-loop stepper variants exist to address specific limitations of the traditional open-loop approach.

### Operating Principle

A stepper motor's rotor moves in discrete angular increments ("steps") in response to sequential energization of stator winding phases, rather than rotating continuously and smoothly as in standard AC or DC motors. Each electrical pulse delivered by the driver advances the rotor by a fixed, mechanically determined angle, so total rotation is directly proportional to the total number of pulses applied, and rotational speed is proportional to pulse frequency.

$$\theta_{total} = N_{steps} \times \theta_{step}$$

Where $\theta_{total}$ is total angular displacement, $N_{steps}$ is the number of step pulses applied, and $\theta_{step}$ is the motor's fixed step angle (commonly 1.8° per full step for a common 200-step/revolution motor).

### Stepper Motor Types

**Permanent magnet (PM) stepper motors:** Use a permanent magnet rotor; simple construction, lower cost, but coarser step angles and lower torque/speed performance relative to hybrid designs.

**Variable reluctance (VR) stepper motors:** Use a soft-iron (non-magnetized) toothed rotor that aligns with energized stator poles to minimize magnetic reluctance; capable of finer step angles than PM types but generally lower holding torque and largely superseded by hybrid designs in modern industrial use.

**Hybrid stepper motors:** Combine the permanent-magnet principle with the toothed-rotor construction of variable reluctance designs, achieving both fine step resolution and relatively high torque. Hybrid steppers are the dominant type in current industrial and commercial applications, most commonly in the 200-full-step-per-revolution (1.8°) configuration.

### Winding Configurations

- **Unipolar:** Windings have a center tap, allowing current direction reversal without a full H-bridge by simply switching which half of the winding is energized; simpler driver circuitry but lower torque output since only half the winding is used at any instant.
- **Bipolar:** Full winding is energized in both current directions using an H-bridge driver circuit; more complex drive electronics but higher torque output for a given motor size, making bipolar the standard configuration in modern industrial stepper systems.

### Step Modes

```mermaid
flowchart TD
    A[Step Mode Selection] --> B[Full Step: 1.8 deg per step - 200 steps/rev]
    A --> C[Half Step: 0.9 deg per step - 400 steps/rev]
    A --> D[Microstepping: e.g. 1/8, 1/16, 1/32, 1/256 - proportionally finer resolution]
```

**Full step:** Only one or two phases are energized at full current at any given time, producing the motor's native, coarsest step angle.

**Half step:** Alternates between single-phase and dual-phase energization states, effectively doubling angular resolution and generally producing smoother motion than full stepping.

**Microstepping:** The driver proportionally controls current in two (or more) phases simultaneously using sinusoidally-varying current levels, positioning the rotor at intermediate angles between full step positions. This produces substantially smoother motion and reduced audible noise/vibration compared to full or half stepping.

[Inference] While microstepping significantly improves motion smoothness and can reduce resonance-related issues, the *positional accuracy* improvement from very fine microstepping (e.g., 1/256 step) is often less than the nominal resolution suggests, since actual position at a given microstep depends on motor manufacturing tolerances and load torque rather than purely on the commanded current ratio; datasheet accuracy specifications for the specific driver/motor combination should be consulted rather than assuming microstep count directly equals positional accuracy.

### Driver Electronics

A stepper driver translates step and direction pulses (or a network/serial command in more advanced drivers) into the appropriate winding current sequence:

- **Step/Direction interface:** The most common simple interface — one digital input pulses once per step increment, a second digital input sets rotation direction. Widely supported by PLC high-speed/pulse-train output modules.
- **Current control (chopper drive):** Modern stepper drivers use PWM-based current chopping to regulate winding current precisely regardless of motor back-EMF and supply voltage variation across the speed range, rather than simply applying a fixed voltage.
- **Phase current sequencing:** For microstepping drivers, internal logic generates the sinusoidal (or approximated sinusoidal) current reference for each phase corresponding to the commanded microstep position.

### PLC Interfacing

**Pulse train output:** Many PLC platforms provide dedicated high-speed pulse-train digital outputs (often labeled as supporting stepper/servo pulse-train interfaces) capable of generating the step/direction signal pair at frequencies suitable for stepper motion, along with built-in acceleration/deceleration ramp profile generation to avoid commanding a step rate that exceeds the motor's ability to respond (which would cause missed steps or stall).

```mermaid
flowchart LR
    A[PLC Pulse-Train Output Module] -->|Step Pulses| B[Stepper Driver]
    A -->|Direction Signal| B
    B -->|Phase Current Sequencing| C[Stepper Motor Windings]
    C --> D[Incremental Rotor Motion]
```

**Motion function blocks:** Where a PLC platform's motion control instructions (e.g., PLCopen-style `MC_MoveAbsolute`, `MC_MoveVelocity`) support a pulse-train axis type, stepper motion can be programmed using the same standardized function block interface used for servo axes, abstracting the underlying pulse generation.

**Example (structured text — simple pulse count based positioning, conceptual):**



```
// Pseudocode: commanding a relative move via step count
TargetSteps := DesiredAngle_Deg / StepAngle_Deg;   // e.g., 90 / 1.8 = 50 full steps
PulseOutput(StepCount := TargetSteps, Direction := MoveDirection, 
            StartFreq := 200, MaxFreq := 2000, RampTime := 0.5);
```

### The Open-Loop Limitation: Stall and Lost Steps

Because a standard stepper system has no feedback confirming the rotor actually reached the commanded position, if the required torque exceeds the motor's available torque at the commanded speed (due to excessive load, acceleration demand, or friction), the rotor can fail to keep pace with the commanded step rate — a condition known as **stalling** or **losing steps**. Once steps are lost, the system's assumed position (tracked purely by pulse count) no longer matches actual physical position, and this error persists and accumulates until a homing/re-referencing operation is performed.

**Mitigation strategies:**

- **Conservative sizing:** Selecting a motor with adequate torque margin above the calculated worst-case load requirement, including acceleration torque.
- **Appropriate acceleration/deceleration ramps:** Avoiding commanded step rate changes faster than the motor-load combination can physically follow.
- **Closed-loop stepper systems:** Add an encoder to the stepper motor shaft, allowing the driver to detect step loss and, in more sophisticated implementations, dynamically adjust current or correct position — combining stepper motor cost advantages with some of the reliability benefits of closed-loop feedback.

### Torque-Speed Characteristics

Stepper motors exhibit a torque-speed curve where **available torque decreases as step rate (speed) increases**, due to winding inductance limiting how quickly current can rise to its commanded level as the electrical switching frequency increases with speed:

```mermaid
flowchart LR
    A[Low Speed / High Torque] --> B[Mid Speed]
    B --> C[High Speed / Reduced Torque]
    D[Pull-Out Torque Curve] -.-> A
    D -.-> B
    D -.-> C
```

- **Pull-in torque:** The maximum load torque at which a stopped motor can start and synchronize with an already-applied step pulse train without missing steps.
- **Pull-out torque:** The maximum load torque a motor already running at a given speed can sustain before stalling out of synchronization.
- **Resonance region:** Stepper motors, particularly at full or half step, can exhibit a mid-speed mechanical resonance where torque output drops and vibration increases; microstepping and driver-level anti-resonance/damping features are common mitigations, and PLC-level ramp profiles are often configured to move through this speed range quickly rather than operate continuously within it.

### Stepper vs. Servo Selection Considerations

| Factor | Favors Stepper | Favors Servo |
| --- | --- | --- |
| Budget constraints | Lower system cost | Higher performance justifies higher cost |
| Required speed | Low to moderate speed applications | High-speed applications |
| Positioning tolerance for occasional step loss | Acceptable with periodic re-homing | Not acceptable — closed-loop correction required |
| Dynamic load variation | Relatively constant, predictable load | Variable or uncertain load conditions |
| Continuous vs. intermittent duty | Well suited to intermittent indexing moves | Well suited to continuous, demanding duty cycles |

### Common Applications

- 3D printers and desktop CNC/routing equipment
- Simple indexing tables and conveyors
- Camera/optics positioning stages
- Low-to-moderate-precision pick-and-place mechanisms
- Valve actuators requiring discrete positioning

**Related Topics:**

- Servo Motor Control Basics
- Incremental and Absolute Encoders
- PLC High-Speed Pulse-Train Output Configuration
- PLCopen Motion Control Function Blocks
- Homing Routines and Reference Point Establishment
- Mechanical Resonance and Anti-Resonance Techniques in Motion Systems