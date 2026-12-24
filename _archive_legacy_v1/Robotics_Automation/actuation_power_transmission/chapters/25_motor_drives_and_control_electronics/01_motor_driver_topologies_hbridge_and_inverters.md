## Motor Driver Topologies: H-Bridge and Inverters


### Purpose and Scope

Motor driver topologies are the power electronic circuit architectures used to convert a fixed DC (or rectified AC) supply into the controlled voltage and current waveforms required to drive a motor. The specific topology required depends fundamentally on the motor type being driven: DC brushed motors require bidirectional control of a single winding, while brushless DC (BLDC) and AC induction/synchronous motors require multi-phase, precisely sequenced or continuously modulated waveforms. The H-bridge and the multi-phase inverter represent the two foundational topology families underlying the vast majority of modern motor drive electronics.

### H-Bridge Topology

**Basic Structure**

An H-bridge consists of four switching elements (power MOSFETs or IGBTs, depending on voltage/current class) arranged in two half-bridge legs connecting a DC supply to a single motor winding, named for the H-shaped circuit topology formed when the motor is drawn connecting the midpoints of the two legs.

**Operating Principle**

By selectively closing diagonal pairs of switches, the H-bridge can apply the full DC supply voltage across the motor winding in either polarity, or connect the motor terminals together (braking/coasting), providing full four-quadrant control (forward, reverse, and braking in both directions) from a single unidirectional DC supply:

- **Forward Drive**: Top-left and bottom-right switches closed, applying positive voltage across the motor.
- **Reverse Drive**: Top-right and bottom-left switches closed, applying reversed voltage across the motor.
- **Braking (Dynamic/Regenerative)**: Both switches on the same side (both top, or both bottom) closed, shorting the motor terminals together through the low-resistance switches, allowing the motor's back-EMF to drive current through the shorted path and dissipate kinetic energy as heat (dynamic braking) — some H-bridge control schemes and supply configurations instead allow this braking current to be returned to the supply (regenerative braking) if the supply can safely absorb it.
- **Coast (High-Impedance)**: All switches open, allowing the motor to free-wheel with no active electrical braking torque.

**Pulse-Width Modulation (PWM) Speed Control**

Rather than simply applying full supply voltage continuously, practical H-bridge drivers rapidly switch (PWM) one or both legs at a fixed carrier frequency (commonly in the range of a few kHz to tens of kHz, chosen partly to be above the audible range for noise reasons) with a variable duty cycle, producing an effective average voltage across the motor proportional to the duty cycle and thereby controlling motor speed/torque:

$$V_{avg} = D \cdot V_{supply}$$

Where $D$ is the PWM duty cycle (0 to 1).

**PWM Switching Schemes**

- **Unipolar Switching**: Only one leg of the H-bridge is actively PWM-switched at a time while the other leg's state is held fixed for the desired direction, producing a motor voltage waveform that swings between $+V_{supply}$ and 0 (rather than between $+V_{supply}$ and $-V_{supply}$); generally produces lower output current ripple and reduced switching losses compared to bipolar switching for a given PWM frequency.
- **Bipolar Switching**: Both legs are switched simultaneously and complementarily, so the motor voltage always swings fully between $+V_{supply}$ and $-V_{supply}$ regardless of duty cycle; simpler control logic but produces higher current ripple and generally requires a higher PWM frequency to achieve equivalent ripple performance compared to unipolar switching.

**Dead-Time (Shoot-Through Protection)**

Because the two switches in a single H-bridge leg (top and bottom) must never be closed simultaneously — doing so would create a direct short circuit across the supply (a fault condition known as "shoot-through") — practical H-bridge gate drive circuits insert a brief dead-time delay between commanding one switch off and the complementary switch on, ensuring the first switch has fully turned off before the second begins turning on. Dead-time introduces a small, generally nonlinear distortion in the effective output voltage (particularly noticeable at low duty cycles or low current), commonly compensated in software by the motor controller's PWM generation algorithm.

**Applications**

H-bridges are the standard driver topology for brushed DC motors (requiring bidirectional single-winding control) and are also used as the building block for driving a single phase of a stepper motor (a bipolar stepper motor typically uses two independent H-bridges, one per winding phase).

### Multi-Phase Inverter Topology

**Basic Structure (Three-Phase Bridge)**

A three-phase inverter, used to drive BLDC motors, permanent magnet synchronous motors (PMSMs), and AC induction motors, extends the half-bridge leg concept of the H-bridge to three legs (six switches total) connected to a common DC bus, with each leg's midpoint connected to one motor phase winding — effectively three half-bridges sharing a common DC supply rather than the two half-bridges (forming a single H) used for a single-winding DC motor.

**Six-Step (Trapezoidal) Commutation — BLDC Motors**

For BLDC motor control, the three-phase inverter is typically operated in a six-step commutation pattern: at any instant, current flows through exactly two of the three phase windings (with the third phase left unenergized, floating), and the specific pair of energized phases advances through six discrete states per electrical revolution based on rotor position feedback (commonly from Hall-effect sensors, though sensorless back-EMF-based commutation timing is also widely used). Each of the six states energizes a different combination of two windings, producing a rotating stator magnetic field that steps through six discrete angular positions per electrical cycle, aligned with the trapezoidal back-EMF waveform characteristic of BLDC motor winding design.

**Sinusoidal (Field-Oriented) Commutation — PMSM and Advanced BLDC Control**

Rather than the discrete six-step switching pattern, sinusoidal commutation continuously energizes all three phases simultaneously with sinusoidally varying current waveforms (120° phase-shifted from each other), synthesized through continuous space-vector or sinusoidal PWM of all three inverter legs, producing a smoothly rotating stator magnetic field rather than the six discrete steps of trapezoidal commutation. This approach, closely associated with field-oriented control (FOC) methodology, produces smoother torque output (reduced torque ripple) and generally better efficiency and acoustic noise performance than six-step commutation, at the cost of requiring more computationally intensive real-time control (accurate rotor position/angle feedback and coordinate transformation calculations), typically implemented on a dedicated digital signal processor (DSP) or microcontroller with hardware PWM and ADC peripherals suited to the task.

**Space Vector PWM (SVPWM)**

A specific sinusoidal PWM generation technique that computes the required switching states and durations for the three inverter legs by representing the desired output voltage as a rotating space vector within the hexagonal set of achievable voltage vectors the six-switch inverter can produce, generally achieving higher DC bus utilization (a larger achievable output voltage for a given DC bus voltage) than simpler sinusoidal PWM generation methods, and consequently the dominant PWM generation approach in modern field-oriented motor control implementations.

**Induction Motor Inverter Control**

Three-phase inverters driving AC induction motors similarly use sinusoidal PWM (often SVPWM) to synthesize a variable-frequency, variable-voltage three-phase output, with the frequency/voltage relationship controlled according to a volts-per-hertz (V/f) profile for simpler scalar control applications, or through field-oriented control for higher-performance applications requiring precise torque and speed control across a wide operating range, including at very low speed where simple V/f control performs poorly.

### Shared Design Considerations Across Both Topologies

**Switching Device Selection**

- **Power MOSFETs**: Favored for lower-voltage (roughly under a few hundred volts), higher-switching-frequency applications due to their fast switching characteristics and absence of the minority-carrier storage effects that limit IGBT switching speed.
- **Insulated Gate Bipolar Transistors (IGBTs)**: Favored for higher-voltage, higher-power applications (industrial drives, traction inverters) where their generally lower on-state conduction loss at high voltage/current outweighs their comparatively slower switching speed and associated switching losses relative to MOSFETs.

**Freewheeling (Flyback) Diodes**

Each switch in both H-bridge and multi-phase inverter topologies requires an anti-parallel freewheeling diode to provide a path for motor winding inductive current to continue flowing safely during switch transitions, preventing damaging voltage spikes that would otherwise occur when a switch attempts to interrupt current through an inductive winding; in modern MOSFET-based designs, the MOSFET's intrinsic body diode often serves this function directly, sometimes supplemented by a faster external diode for improved reverse-recovery performance.

**Current Sensing**

Both topologies require current sensing (via shunt resistors, Hall-effect current sensors, or current transformers) for overcurrent protection and, in most modern implementations, as direct feedback for the inner current/torque control loop; sensing can be implemented per-phase (providing full instantaneous current information for each motor phase, required for accurate field-oriented control) or via a single DC-bus shunt (lower cost, but requiring specific PWM timing techniques to reconstruct individual phase currents from bus current samples taken at appropriate switching instants).

**Gate Drive Isolation**

High-side switches in both H-bridge and inverter legs require gate drive circuitry capable of driving the switch's gate relative to a floating source/emitter potential that varies with the switch's own output state, commonly implemented using bootstrap gate drive circuits (for lower-voltage designs) or isolated gate driver ICs/transformers (for higher-voltage designs requiring galvanic isolation for safety and noise immunity).

### Example

A BLDC motor drive for a cordless power tool uses a three-phase MOSFET inverter operated with sinusoidal field-oriented control rather than simple six-step trapezoidal commutation, specifically to achieve the smoother torque delivery and quieter acoustic performance expected in a premium consumer tool product. Rotor position feedback is provided by three Hall-effect sensors for initial commutation reference, supplemented by a sensorless back-EMF-based angle estimator for smooth interpolation between the relatively coarse Hall sensor transitions, with space vector PWM used to synthesize the continuous three-phase sinusoidal current waveforms from the inverter's six MOSFET switches at a PWM carrier frequency well above the audible range.

### H-Bridge and Three-Phase Inverter Topology Comparison

```mermaid
flowchart TD
    A[Motor Type] --> B{Brushed DC Motor?}
    B -->|Yes| C[Single H-Bridge: 4 Switches, 1 Winding]
    B -->|No| D{BLDC / PMSM / Induction?}
    D -->|Yes| E[Three-Phase Inverter: 6 Switches, 3 Windings]
    C --> F{PWM Scheme}
    F -->|Lower Ripple| G[Unipolar Switching]
    F -->|Simpler Control| H[Bipolar Switching]
    E --> I{Commutation Method}
    I -->|Simple, Discrete| J[Six-Step Trapezoidal Commutation]
    I -->|Smooth, Continuous| K[Sinusoidal / Field-Oriented Commutation with SVPWM]
```

### Key Points

- The H-bridge (four switches, two legs) provides bidirectional voltage control of a single motor winding, fundamental to brushed DC motor and stepper motor phase driving.
- Unipolar PWM switching generally produces lower current ripple than bipolar switching for a given carrier frequency, at the cost of somewhat more complex switching logic.
- Three-phase inverters (six switches, three legs) extend the same half-bridge building block to drive BLDC, PMSM, and induction motors, using either six-step trapezoidal or continuous sinusoidal (field-oriented) commutation.
- Sinusoidal/field-oriented commutation with space vector PWM produces smoother torque and better efficiency than six-step commutation, at the cost of more demanding real-time control computation.
- Dead-time insertion, freewheeling diodes, current sensing, and floating gate drive circuitry are shared practical design requirements across both H-bridge and multi-phase inverter topologies.

**Related Topics**

- Field-oriented control (FOC) algorithm structure and coordinate transformations
- Space vector PWM generation and DC bus utilization optimization
- Stepper motor driver circuits and microstepping techniques
- Power semiconductor device selection: MOSFET vs. IGBT trade-offs
- Regenerative braking and four-quadrant motor drive operation
- Sensorless BLDC commutation via back-EMF zero-crossing detection