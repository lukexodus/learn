## Trapezoidal and Sinusoidal Commutation

### Overview

Trapezoidal and sinusoidal commutation are the two principal strategies for electronically driving a permanent magnet synchronous machine, distinguished by the shape of the current waveform delivered to each phase and the resolution of rotor position information used to synthesize it. Both strategies aim to maintain a favorable angular relationship between the stator's resultant magnetic field and the rotor's permanent-magnet field, but they differ substantially in torque smoothness, control complexity, and achievable performance. This document compares the two approaches in detail, building on the six-step commutation principle introduced under BLDC Motor Construction and Principles.

### Trapezoidal (Six-Step) Commutation

**Key Points**

- Current is switched in discrete 120°-electrical-degree conduction blocks: at any instant, two of three phases conduct (one sourcing, one sinking current) while the third phase is left unenergized, producing a stepped, rectangular current waveform per phase.
- Six discrete commutation states occur per electrical revolution, each triggered at a specific rotor angle, matched to a back-EMF waveform designed (via winding and magnet geometry) to be flat-topped ("trapezoidal") over each conduction interval.
- Commutation timing requires only coarse rotor position resolution — typically six sectors per electrical revolution — making low-resolution sensing (three Hall-effect sensors) sufficient, as detailed under BLDC Motor Construction and Principles.
- Within each conduction interval, PWM chopping of the conducting switch pair regulates average current or voltage for torque/speed control, but the underlying commutation pattern itself remains a fixed six-step sequence.

### Sinusoidal Commutation

**Key Points**

- All three phases conduct simultaneously and continuously, with instantaneous current in each phase varying as a sinusoidal function of rotor electrical angle, phase-shifted 120° from one another — structurally identical to the polyphase excitation pattern that produces the Rotating Magnetic Field described under Rotating Magnetic Field Fundamentals, but here synchronized to actual rotor position rather than an independent supply frequency.
- Requires continuous, high-resolution rotor position feedback (from an encoder, resolver, or a sensorless flux/position observer) since the commutation angle must be known essentially continuously rather than at only six discrete points per revolution.
- Typically implemented via Field-Oriented Control (FOC), transforming measured phase currents into the synchronously rotating $dq$ reference frame (via Clarke and Park transformations, introduced under Rotating Magnetic Field Fundamentals and Variable Frequency Drives) to independently regulate flux-producing and torque-producing current components.
- The resultant stator MMF vector rotates smoothly and continuously (in principle, at infinite angular resolution, subject only to PWM switching frequency), rather than jumping between six fixed positions.

### Diagram: Current Waveform Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 260">
<title>Trapezoidal vs Sinusoidal Phase Current (svg_diagram)</title>
<line x1="40" y1="130" x2="500" y2="130" stroke="#333" stroke-width="1.5" />
<text x="180" y="250" font-size="12" fill="#333">Electrical Angle (0-360 deg)</text>
<polyline points="40,130 70,80 150,80 180,130 210,180 290,180 320,130 350,80 430,80 460,130" fill="none" stroke="#2980b9" stroke-width="3" />
<text x="330" y="60" font-size="11" fill="#2980b9">Trapezoidal (six-step)</text>
<path d="M 40 130 C 70 40, 130 40, 160 130 C 190 220, 250 220, 280 130 C 310 40, 370 40, 400 130 C 430 220, 470 220, 500 130" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="330" y="205" font-size="11" fill="#c0392b">Sinusoidal (FOC)</text>
</svg>

### Torque Smoothness Comparison

As established under BLDC Motor Construction and Principles, instantaneous torque depends on the alignment between back-EMF and current waveforms:

$$T \propto \frac{e_a i_a + e_b i_b + e_c i_c}{\omega_m}$$

**Key Points**

- Trapezoidal commutation matches flat-topped back-EMF with rectangular current only approximately: finite current rise/fall times at each commutation transition, back-EMF waveform imperfections (rounded corners rather than ideal flat-top), and the discrete two-phase conduction pattern all introduce **commutation torque ripple**, most pronounced at each of the six switching instants per revolution.
- Sinusoidal commutation matches sinusoidal back-EMF with sinusoidal current continuously; when both waveforms are well-matched, the sum $e_a i_a + e_b i_b + e_c i_c$ is theoretically constant at every instant (a standard trigonometric identity result for balanced three-phase sinusoidal quantities), yielding smooth, ripple-free torque in the ideal case.
- Real sinusoidal drives still exhibit residual ripple from PWM switching-frequency current ripple, current sensor/measurement noise, and back-EMF waveform harmonics not perfectly sinusoidal in the physical motor, but this ripple is generally much smaller in magnitude and higher in frequency (easier to filter mechanically) than trapezoidal commutation ripple.

### Efficiency and Utilization Considerations

**Key Points**

- Trapezoidal drive conducts only two of three phases at any instant, leaving one-third of the available winding copper unused at each moment — a less efficient utilization of installed copper than sinusoidal drive, which conducts all three phases simultaneously.
- For a given RMS current magnitude, trapezoidal (two-phase, rectangular) excitation and sinusoidal (three-phase, continuous) excitation produce different torque-per-ampere ratios depending on the specific back-EMF waveform shape of the motor; a motor's magnetic design (winding pitch, magnet arc) should ideally be matched to its intended commutation strategy, since a sinusoidally-wound motor driven trapezoidally (or vice versa) sacrifices torque-per-ampere efficiency relative to the well-matched case.

### Position Sensing Resolution Requirements

| Requirement | Trapezoidal Commutation | Sinusoidal Commutation |
| --- | --- | --- |
| Minimum position resolution | 6 sectors/electrical revolution | Continuous (high resolution) |
| Typical sensor | 3 Hall-effect sensors | Encoder, resolver, or high-resolution sensorless observer |
| Sensorless feasibility | Back-EMF zero-crossing detection (per BLDC Motor Construction and Principles) | More complex sensorless flux observers; harder at low speed |
| Sensor cost | Low | Moderate to high |

### Control Complexity Comparison

**Key Points**

- Trapezoidal commutation logic can be implemented with simple combinational logic or a small lookup table mapping Hall sensor state to switch conduction pattern, requiring minimal computational resources — historically implementable with simple analog or low-cost microcontroller hardware.
- Sinusoidal (FOC) commutation requires real-time coordinate transformations (Clarke, Park, and their inverses), current regulation loops (typically PI controllers on $d$- and $q$-axis currents), and often a speed/position estimation algorithm when operating sensorlessly — substantially greater computational demand, requiring a dedicated motor control microcontroller or DSP in practice.
- This complexity gap has narrowed considerably as low-cost, high-performance motor control microcontrollers with hardware-accelerated transform and PWM peripherals have become standard, making sinusoidal/FOC drive increasingly accessible even in cost-sensitive applications previously limited to trapezoidal drive.

### Diagram: Commutation Strategy Selection

```mermaid
flowchart TD
    A[Commutation Strategy Selection] --> B{Torque smoothness /<br/>acoustic noise critical?}
    B -->|No, cost-sensitive| C[Trapezoidal Six-Step<br/>Hall Sensors, Low Cost]
    B -->|Yes| D{High-resolution position<br/>feedback available/affordable?}
    D -->|Yes| E[Sinusoidal FOC<br/>Encoder/Resolver Based]
    D -->|No| F[Sinusoidal FOC<br/>Sensorless Observer<br/>with Open-Loop Startup]
```

### Hybrid and Transitional Approaches

**Key Points**

- Some drives implement **trapezoidal commutation with Hall sensors augmented by interpolation** between sensor edges (using measured speed to estimate intermediate angle), approximating smoother current transitions without full encoder-resolution feedback — a middle ground reducing commutation ripple at modest added complexity.
- A physically identical PMSM/BLDC motor can often be driven by either strategy; selection is a drive-electronics and control-software decision rather than strictly a hardware constraint, as noted under BLDC Motor Construction and Principles, though best performance is achieved when winding design and drive strategy are co-optimized.

### Application Guidance

**Key Points**

- Choose **trapezoidal commutation** for cost-sensitive, moderate-performance applications tolerant of torque ripple and acoustic commutation noise: cooling fans, low-cost pumps, basic power tools, e-bike hub motors.
- Choose **sinusoidal (FOC) commutation** wherever smooth torque, low acoustic noise, high positioning accuracy, or strong low-speed torque performance is required: servo actuators, robotics joints, EV traction drives, precision CNC spindles, and premium e-bike/e-scooter drives.
- Consider sensorless FOC as a growing default even in cost-sensitive designs where modern motor-control silicon reduces the traditional cost gap relative to simple trapezoidal drive, provided the application's low-speed operating requirements tolerate the reduced position accuracy of sensorless estimation near zero speed.

**Related Topics**

- BLDC Motor Construction and Principles
- Rotating Magnetic Field Fundamentals
- Synchronous Motor Construction and Operation
- Variable Frequency Drives
- Field-Oriented Control Current Loop Design
- Sensorless Position Estimation Techniques
- Hall Sensor Interpolation Methods