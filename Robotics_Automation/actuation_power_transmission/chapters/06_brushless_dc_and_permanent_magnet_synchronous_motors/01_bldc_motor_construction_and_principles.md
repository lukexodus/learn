## BLDC Motor Construction and Principles


### Overview

A Brushless DC (BLDC) motor is a synchronous permanent magnet machine in which the mechanical commutation function of a traditional brushed DC motor — periodically reversing current direction in rotor conductors via brushes and a commutator — is replaced by electronic commutation, switching stator winding currents based on sensed or estimated rotor position. Despite the "DC" name, a BLDC motor is driven internally by switched (often trapezoidal) currents synthesized from a DC bus, making it functionally a synchronous AC machine with drive electronics tightly integrated into its operating principle. This document covers construction, the commutation principle, back-EMF waveform characteristics, and driving requirements.

### Relationship to Brushed DC and PMSM

**Key Points**

- A brushed DC motor has a stationary permanent magnet (or field winding) and a rotating armature winding, with current reversal handled mechanically by a commutator and brushes contacting the rotating shaft.
- A BLDC motor inverts this arrangement: permanent magnets are mounted on the rotor (as in the PMSM designs introduced under Synchronous Motor Construction and Operation), and the winding is stationary on the stator — eliminating brushes and the associated wear, sparking, and maintenance.
- The distinction between "BLDC" and "PMSM" in common industry usage is primarily about back-EMF waveform shape and drive strategy rather than a fundamental structural difference: BLDC motors are typically designed and driven for **trapezoidal** back-EMF with simple six-step commutation, while PMSM motors are typically designed and driven for **sinusoidal** back-EMF with continuous vector (FOC) control, as covered under Variable Frequency Drives. Both are permanent-magnet synchronous machines at the physical level.

### Stator Construction

- Laminated silicon-steel stator core with slots holding concentrated or distributed windings, most commonly configured as a three-phase winding connected in wye (star) or, less commonly, delta.
- **Concentrated windings**: each coil wound around a single tooth, minimizing end-turn length and copper losses, and simplifying manufacturing — common in smaller BLDC motors (drones, small actuators, fans).
- **Distributed windings**: coils spread across multiple slots per pole per phase, producing a more sinusoidal back-EMF waveform at the cost of more complex winding — used where sinusoidal PMSM-style operation is intended.
- Winding configuration and pitch directly determine whether the resulting back-EMF waveform is trapezoidal or sinusoidal, which in turn dictates the appropriate commutation/control strategy.

### Rotor Construction

**Key Points**

- **Surface-mounted permanent magnet (SPM) rotor**: magnets (commonly NdFeB rare-earth or ferrite) bonded to the rotor surface, magnetized radially; simple to manufacture, produces a largely non-salient magnetic structure.
- **Interior permanent magnet (IPM) rotor**: magnets embedded within the rotor core, providing better mechanical retention at high speed and introducing magnetic saliency that contributes a reluctance torque component, identical in principle to the IPM discussion under Synchronous Motor Construction and Operation.
- **Inrunner configuration**: rotor is the inner, rotating cylindrical core surrounded by a stationary outer stator — the traditional motor layout, favored for higher speed operation.
- **Outrunner configuration**: rotor forms an outer shell surrounding a stationary inner stator, rotating around it; provides higher torque at lower speed for a given frame size due to a larger effective magnet radius (greater torque arm), common in drone propulsion and direct-drive fan applications.

### Electronic Commutation Principle

Because the rotor carries no winding needing external current (only permanent magnets), "commutation" in a BLDC context refers to switching which stator phase windings are energized, and in which direction, as a function of rotor angular position — replicating the function a mechanical commutator performs in a brushed motor, but via solid-state switches (typically a three-phase MOSFET or IGBT bridge, structurally identical to the inverter stage described under Variable Frequency Drives).

**Key Points**

- At any commutation step, current flows through exactly two of the three phase windings (in a standard three-phase, six-step scheme), with the third phase left unenergized (floating).
- The stator current pattern must be switched to the next step at the correct rotor angle to maintain the correct angular relationship between the stator's resultant MMF vector and the rotor's permanent-magnet field — analogous to maintaining the torque angle $\delta$ discussed under Synchronous Motor Construction and Operation, though BLDC drive commonly targets a fixed, near-90° electrical commutation angle rather than continuously tracking an arbitrary $\delta$.
- Six discrete commutation states per electrical revolution (hence "six-step" or "trapezoidal" commutation) approximate a rotating stator MMF using six fixed vector positions rather than a smoothly rotating vector, in contrast to the continuous sinusoidal PWM synthesis used in FOC-driven PMSM control.

### Diagram: Six-Step Commutation Sequence

```mermaid
flowchart LR
    A["Step 1<br/>A+ B-"] --> B["Step 2<br/>A+ C-"]
    B --> C["Step 3<br/>B+ C-"]
    C --> D["Step 4<br/>B+ A-"]
    D --> E["Step 5<br/>C+ A-"]
    E --> F["Step 6<br/>C+ B-"]
    F --> A
```

### Rotor Position Sensing

**Key Points**

- **Hall-effect sensors**: three Hall sensors mounted around the stator (typically 120 electrical degrees apart) detect rotor magnet polarity transitions, providing six discrete position states per electrical revolution — exactly matching the resolution needed for six-step commutation. Low cost and simple, the most common sensing method for standard BLDC applications.
- **Encoders/resolvers**: provide higher-resolution continuous position feedback, enabling smoother commutation transitions and supporting sinusoidal (FOC-style) drive of the same physical motor when higher performance is required, at added sensor cost.
- **Sensorless back-EMF sensing**: during each commutation step, the floating (unenergized) phase's terminal voltage reflects the motor's back-EMF, which crosses zero at a predictable point relative to the next commutation instant (the **zero-crossing detection** method). This eliminates physical position sensors entirely but is unreliable at very low or zero speed, where back-EMF magnitude is too small to detect reliably — typically requiring an open-loop startup ramp before switching to sensorless closed-loop commutation.

### Back-EMF Waveform and Torque Production

**Key Points**

- Ideal BLDC operation pairs a **trapezoidal back-EMF waveform** (a consequence of concentrated windings and specific magnet/pole-arc geometry) with **rectangular (six-step) current excitation**, so that back-EMF and current are both flat-topped and aligned during each conduction interval, yielding theoretically constant instantaneous torque.
- In practice, six-step commutation produces measurable **torque ripple** at each commutation transition, due to finite current rise/fall times, back-EMF waveform imperfections, and the discrete (non-continuous) nature of the six commutation states — a key performance limitation relative to continuously vector-controlled sinusoidal PMSM drive.
- Instantaneous torque for one conducting phase pair is proportional to the product of back-EMF and current:

$$T \propto \frac{e_a i_a + e_b i_b + e_c i_c}{\omega_m}$$

where $e$ terms are per-phase back-EMF and $\omega_m$ is mechanical angular speed; matching flat-topped $e$ and rectangular $i$ over each conduction window maximizes the constant-torque approximation.

### Diagram: Idealized BLDC Waveforms (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 260">
<title>BLDC Trapezoidal Back-EMF and Phase Current (svg_diagram)</title>
<line x1="40" y1="130" x2="470" y2="130" stroke="#333" stroke-width="1.5" />
<text x="200" y="250" font-size="12" fill="#333">Electrical Angle (0-360 deg)</text>
<polyline points="40,130 70,60 150,60 180,130 210,200 290,200 320,130 350,60 430,60 460,130" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="60" y="45" font-size="11" fill="#c0392b">Back-EMF (trapezoidal)</text>
<polyline points="70,90 150,90 180,130 210,170 290,170 320,130" fill="none" stroke="#2980b9" stroke-width="3" stroke-dasharray="6,3" />
<text x="60" y="245" font-size="11" fill="#2980b9">Phase Current (rectangular, 120 deg conduction)</text>
</svg>

### Drive Electronics: Three-Phase Bridge

- Six power switches (typically MOSFETs for lower-voltage/higher-speed BLDC applications, IGBTs for higher-power drives) arranged in a three-phase bridge, identical in topology to the VFD inverter stage described under Variable Frequency Drives.
- Commutation logic (from Hall sensors, encoder, or sensorless back-EMF detection) determines which two switches conduct at any instant, per the six-step sequence.
- **PWM current/speed control**: within each 120°-conduction commutation step, the conducting switch pair is additionally modulated at a much higher PWM carrier frequency to regulate average current (and thus torque) or terminal voltage (and thus speed), analogous in principle to the PWM synthesis discussed under Variable Frequency Drives, though applied within a fixed two-phase conduction pattern rather than continuously across all three phases.

### Comparison: BLDC (Trapezoidal, Six-Step) vs. PMSM (Sinusoidal, FOC)

| Characteristic | BLDC (Trapezoidal / Six-Step) | PMSM (Sinusoidal / FOC) |
| --- | --- | --- |
| Back-EMF waveform | Trapezoidal | Sinusoidal |
| Current waveform | Rectangular (120° conduction) | Sinusoidal, continuously varying |
| Commutation resolution | 6 discrete states/electrical cycle | Continuous |
| Torque ripple | Higher (commutation transitions) | Lower |
| Position sensing | Hall sensors (coarse) sufficient | Encoder/resolver or high-resolution sensorless estimation typically needed |
| Control complexity | Lower | Higher (coordinate transforms, current loops) |
| Typical applications | Fans, pumps, drones, e-bikes, low-cost drives | Servo actuators, EV traction, robotics, precision motion |

### Applications in Actuation Systems

BLDC motors are widely used wherever brushless reliability, reasonable efficiency, and moderate control complexity are valued over the maximum smoothness achievable with full sinusoidal FOC drive: computer cooling fans, drone/UAV propulsion, e-bike hub motors, cordless power tools, and cost-sensitive pump and blower applications. Where torque smoothness, positioning accuracy, or dynamic response requirements are more demanding, the same physical motor construction is often instead driven sinusoidally via FOC, blurring the practical BLDC/PMSM distinction at the hardware level while remaining a meaningful distinction at the drive-strategy level.

**Related Topics**

- Synchronous Motor Construction and Operation
- Variable Frequency Drives
- Six-Step Commutation and Hall Sensor Timing
- Sensorless Back-EMF Zero-Crossing Detection
- BLDC Torque Ripple Mitigation Techniques
- Field-Oriented Control of Permanent Magnet Motors
- Inrunner vs. Outrunner Motor Design Trade-offs