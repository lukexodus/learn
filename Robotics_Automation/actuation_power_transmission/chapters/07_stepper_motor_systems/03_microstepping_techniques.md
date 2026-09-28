## Microstepping Techniques

### Overview

Microstepping is a stepper motor drive technique that subdivides the native full-step angle into many smaller intermediate positions by proportioning current continuously between simultaneously energized phases, rather than switching each phase fully on or off as in the full-step and half-step drive discussed under Step Angle, Full-Step, and Half-Step Operation. Microstepping is the standard modern technique for achieving smooth, high-resolution stepper motion and forms the basis of most commercial stepper driver ICs. This document develops the current-proportioning principle, resolution and torque implications, and the practical limitations of microstepping.

### Principle: Sinusoidal Current Proportioning

**Key Points**

- Rather than driving each phase at a fixed current level (full on, full off, or reversed), a microstepping driver commands each phase's current to follow a sinusoidal (or near-sinusoidal) function of the commanded electrical angle, with the two phases in quadrature (90° electrical phase offset) — structurally identical to the sinusoidal current excitation used in FOC-driven PMSM control described under Field-Oriented Control Basics, though here applied open-loop against a stepper's discrete rotor tooth structure rather than closed-loop against continuous rotor position feedback.
- The resultant stator MMF vector, formed by the vector sum of the two quadrature phase currents, can be positioned at any intermediate angle between adjacent full-step positions by appropriately proportioning the two currents according to $i_A = I_{max}\cos(\theta_e)$ and $i_B = I_{max}\sin(\theta_e)$, where $\theta_e$ is the commanded electrical microstep angle.
- Each discrete current-proportion combination commanded by the driver corresponds to one **microstep**; commanding a sequence of closely spaced $\theta_e$ values causes the rotor to advance smoothly through many small intermediate positions rather than jumping directly between full-step (or half-step) equilibria.

### Microstep Resolution

**Key Points**

- Common commercial microstepping resolutions include 1/2, 1/4, 1/8, 1/16, 1/32, 1/64, and 1/256 microsteps per full step, with the specific set of available resolutions determined by the driver IC's internal current lookup table and DAC resolution.
- Total steps per revolution scales directly with microstep resolution: a 1.8° (200 full-step/revolution) hybrid stepper driven at 1/16 microstepping yields $200 \times 16 = 3200$ microsteps per revolution.
- **Key distinction from full mechanical resolution**: microstepping resolution as commanded by the driver does not necessarily equal the motor's true mechanical positioning resolution or repeatability, discussed further below — a critical practical consideration when selecting a microstep resolution for a given accuracy requirement.

### Diagram: Microstepping Current Waveforms

```mermaid
flowchart LR
    A[Commanded Electrical Angle theta_e] --> B["Phase A Current<br/>iA = Imax * cos(theta_e)"]
    A --> C["Phase B Current<br/>iB = Imax * sin(theta_e)"]
    B --> D[Vector Sum MMF<br/>Positioned at theta_e]
    C --> D
    D --> E[Rotor Follows Smoothly<br/>Interpolated Equilibrium Position]
```

### Diagram: Sinusoidal Phase Current Profile (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 240">
<title>Microstepping Quadrature Current Waveforms (svg_diagram)</title>
<line x1="40" y1="120" x2="480" y2="120" stroke="#333" stroke-width="1.5" />
<text x="180" y="230" font-size="12" fill="#333">Electrical Angle (0-360 deg)</text>
<path d="M 40 120 C 90 40, 150 40, 200 120 C 250 200, 310 200, 360 120 C 410 40, 470 40, 480 70" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="60" y="35" font-size="11" fill="#c0392b">Phase A: cos(theta)</text>
<path d="M 40 120 C 60 60, 100 40, 150 40 C 200 40, 240 100, 260 120 C 280 140, 320 200, 370 200 C 420 200, 460 140, 480 120" fill="none" stroke="#2980b9" stroke-width="3" />
<text x="300" y="30" font-size="11" fill="#2980b9">Phase B: sin(theta)</text>
</svg>

### Torque and Holding Force at Microstep Positions

**Key Points**

- Total resultant MMF magnitude (the vector sum of the two proportioned phase currents) remains approximately constant across all microstep positions when the proportioning follows a true sinusoidal relationship, since $\cos^2(\theta_e) + \sin^2(\theta_e) = 1$ — this constant-magnitude property is the microstepping analog of the constant-amplitude Rotating Magnetic Field property derived under Rotating Magnetic Field Fundamentals, here applied to a discretely stepped rather than continuously rotating context.
- Holding torque at a given microstep position is generally somewhat lower than at the nearest full-step position, because the microstep equilibrium relies on the rotor's detent/reluctance torque characteristic (introduced under Cogging Torque and Torque Ripple and Stepper Motor Types: PM, VR, and Hybrid) rather than a pure full-step magnetic alignment, and this reluctance-dependent restoring torque is generally weaker at intermediate positions than at the tooth-aligned full-step positions.
- This torque reduction at intermediate microsteps means microstepping should not be assumed to deliver uniform torque capability across all commanded positions, a consideration relevant to dynamic load and acceleration profile design.

### Positional Accuracy vs. Commanded Resolution

**Key Points**

- A stepper motor's actual mechanical rotor position at a given commanded microstep does not fall at a perfectly linear fraction of the full-step angle in practice, due to manufacturing imperfections in tooth geometry, non-uniform magnetic material properties, and non-ideal (imperfectly sinusoidal) torque-versus-angle relationships in the physical rotor/stator structure.
- This deviation from ideal linear interpolation is termed **microstep position error**, and it means, for example, that commanding 1/16 microstepping does not guarantee 1/16-full-step positional accuracy — actual mechanical accuracy at high microstep resolutions is often limited more by the motor's inherent construction tolerances than by the driver's current-proportioning resolution.
- **Practical implication**: increasing commanded microstep resolution beyond a certain point (often 1/16 to 1/32 for typical commercial hybrid steppers) yields diminishing or negligible improvement in actual positional accuracy, even though it continues to improve motion **smoothness** (reduced vibration, quieter operation, reduced resonance excitation) — smoothness and absolute positional accuracy are distinct benefits of microstepping that should not be conflated.

### Benefits of Microstepping Beyond Resolution

**Key Points**

- **Reduced mechanical resonance**: full-step and half-step drive apply discrete torque impulses at each step transition, which can excite mechanical resonance in the motor-load system at certain step rates (developed further under stepper torque-speed and resonance behavior); microstepping's smoother, more continuous torque application substantially reduces this resonance excitation.
- **Reduced audible noise**: the smoother torque application and reduced mechanical vibration associated with microstepping directly translate to quieter operation relative to full-step or half-step drive, a frequently cited practical benefit in consumer and precision equipment applications.
- **Smoother velocity profile at low speed**: at low step rates, full-step motion is perceptibly jerky (the rotor visibly moves in discrete jumps); microstepping's finer position increments produce visually and mechanically smoother motion even without necessarily improving absolute positioning accuracy.

### Current Waveform Non-Idealities in Practical Drivers

**Key Points**

- Real microstepping drivers must regulate current through motor winding inductance using PWM chopping (similar in principle to the PWM current regulation discussed under Variable Frequency Drives and Electronic Speed Controllers), introducing current ripple around the ideal sinusoidal target value at each microstep, particularly pronounced at low current-command levels near the zero crossings of the sinusoidal reference.
- **Current chopping non-linearity near zero crossings** is a well-documented practical limitation of many microstepping driver designs, sometimes contributing additional position error beyond the mechanical/magnetic non-idealities discussed above; advanced driver designs use current-sensing and compensation techniques specifically to linearize behavior through the zero-crossing region.

### Comparison: Full-Step, Half-Step, and Microstepping

| Characteristic | Full-Step | Half-Step | Microstepping |
| --- | --- | --- | --- |
| Position increments per full step | 1 | 2 | Many (e.g., 16, 32, 256) |
| Torque uniformity across steps | Uniform | Non-uniform (unless current-boosted) | Approximately uniform (ideal sinusoidal proportioning) |
| Mechanical smoothness | Lowest | Moderate | Highest |
| Resonance excitation | Highest | Moderate | Lowest |
| Absolute positional accuracy gain vs. resolution | N/A (baseline) | Modest | Diminishing beyond ~1/16-1/32 typical |
| Drive electronics complexity | Simple (on/off switching) | Simple (on/off switching, interleaved) | Requires proportional current control (PWM chopping, current sensing) |

### Selection Guidance

**Key Points**

- Use microstepping wherever smooth motion, low audible noise, and reduced resonance excitation are valued — the majority of modern stepper-driven applications (3D printers, CNC machines, camera/optical positioning, general precision motion control) default to microstepping for these reasons.
- Select a microstep resolution appropriate to the application's actual accuracy needs and driver capability, recognizing that resolution beyond roughly 1/16 to 1/32 (for typical hybrid steppers) primarily benefits smoothness rather than absolute positional accuracy, which is instead governed by motor construction tolerances.
- Where the application demands both fine microstepping smoothness and closed-loop positional accuracy guarantees exceeding what open-loop microstepping can provide, pair the stepper with closed-loop position feedback (encoder-based closed-loop stepper control), a topic developed further under open-loop versus closed-loop stepper positioning.

**Related Topics**

- Step Angle, Full-Step, and Half-Step Operation
- Stepper Motor Types: PM, VR, and Hybrid
- Stepper Motor Torque-Speed Characteristics and Resonance
- Open-Loop vs. Closed-Loop Stepper Positioning
- Field-Oriented Control Basics
- Stepper Driver Current Chopping and PWM Regulation