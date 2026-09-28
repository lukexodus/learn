## Variable Frequency Drives


### Overview

A Variable Frequency Drive (VFD), also called an adjustable frequency drive (AFD) or inverter drive, is a power electronic system that controls AC motor speed and torque by synthesizing a variable-frequency, variable-voltage output waveform from a fixed-frequency utility supply. VFDs are the dominant modern method for continuous AC motor speed control, having largely superseded fixed-speed-with-mechanical-throttling approaches and older starting-only reduced-voltage methods. This document covers VFD internal architecture, control strategies, waveform synthesis, and application considerations.

### Why Variable Frequency Enables Speed Control

As established under Rotating Magnetic Field Fundamentals, synchronous speed is set directly by supply frequency and pole count:

$$n_s = \frac{120f}{P}$$

Since induction motor rotor speed tracks synchronous speed minus a small slip (per Slip and Torque-Speed Curves), continuously varying $f$ provides continuously variable motor speed — a capability unavailable from a fixed-frequency utility supply, where speed control would otherwise require mechanical means (throttling valves, dampers, gearboxes) with associated energy waste.

### VFD Power Stage Architecture

The dominant VFD topology is the **voltage source inverter (VSI) with diode front end**, structured in three stages:

**Key Points**

- **Rectifier stage**: a diode bridge (typically six-pulse, three-phase full-wave) converts fixed-frequency AC input to unregulated DC, producing a pulsating DC voltage.
- **DC bus (intermediate) stage**: a large electrolytic capacitor bank smooths the rectified voltage into a stable DC bus, additionally providing energy storage that decouples input current draw from the inverter's switching behavior. Some drives include a DC bus inductor or line reactor upstream to reduce input current harmonics.
- **Inverter stage**: an array of power semiconductor switches (predominantly IGBTs in modern drives, though power MOSFETs or IGCTs appear in some designs) rapidly switches the DC bus voltage to synthesize an AC output waveform of controllable frequency and effective RMS voltage, delivered to the motor.

### Diagram: VFD Power Stage Block Structure

```mermaid
flowchart LR
    A[Fixed-Frequency<br/>AC Utility Supply] --> B[Rectifier<br/>Diode Bridge]
    B --> C[DC Bus<br/>Capacitor Bank]
    C --> D[Inverter<br/>IGBT Switching Bridge]
    D --> E[Variable Frequency<br/>Variable Voltage Output]
    E --> F[AC Motor]
    G[Control Board:<br/>PWM Generation,<br/>V/f or Vector Algorithm] --> D
```

### Pulse Width Modulation (PWM)

The inverter stage does not produce a true sinusoidal output directly; instead, it synthesizes an effective sinusoidal fundamental by rapidly switching DC bus voltage on and off in a pattern whose average value over each switching interval approximates a sine wave — **Sinusoidal PWM (SPWM)** or the more efficient **Space Vector PWM (SVPWM)**, which directly synthesizes the rotating space-vector representation introduced under Rotating Magnetic Field Fundamentals.

**Key Points**

- **Carrier (switching) frequency**: the rate at which inverter switches toggle, typically 2–16 kHz in general-purpose drives, distinct from the output fundamental frequency delivered to the motor.
- Higher switching frequency produces a smoother approximated sine wave and quieter motor operation (less audible switching noise) but increases switching losses in the power semiconductors, reducing drive efficiency and requiring more aggressive heat sinking.
- SVPWM achieves a higher usable DC bus utilization (higher maximum fundamental output voltage for a given DC bus voltage) than basic SPWM, an advantage that follows directly from synthesizing the rotating vector trajectory efficiently rather than modulating each phase independently.

### V/f (Scalar) Control

**Key Points**

- The simplest and most widely deployed control strategy: output voltage magnitude is varied in direct proportion to output frequency, maintaining an approximately constant $V/f$ ratio.
- As derived under Slip and Torque-Speed Curves, constant $V/f$ keeps air-gap flux density approximately constant across the speed range, preserving breakdown torque capability at any operating frequency within the constant-torque region.
- **Low-frequency voltage boost**: at very low output frequencies, stator resistance $R_1$ becomes non-negligible relative to the now-small reactance terms, causing torque to sag below the ideal constant-$V/f$ prediction unless additional voltage boost compensates for the $I \cdot R_1$ drop.
- **Field-weakening (above base speed)**: above the motor's rated (base) frequency, output voltage cannot exceed the available DC bus voltage, so frequency continues increasing while voltage is held constant — flux density decreases inversely with frequency, and available torque decreases correspondingly, while available power remains approximately constant (constant-power region).
- Simple to implement, computationally light, and adequate for most variable-torque loads (pumps, fans) where dynamic response and low-speed torque accuracy are not critical; less suitable for demanding dynamic or high-precision applications.

### Diagram: V/f Curve and Operating Regions

```mermaid
flowchart LR
    A["f = 0 to f_base<br/>Constant V/f<br/>Constant Torque Region"] --> B["f = f_base<br/>Rated Voltage Reached<br/>(Base Speed)"]
    B --> C["f greater than f_base<br/>Voltage Held Constant<br/>Field-Weakening / Constant Power Region"]
```

### Vector Control (Field-Oriented Control, FOC)

**Key Points**

- Rather than controlling only voltage magnitude and frequency, FOC measures or estimates instantaneous stator current and transforms it (via the Clarke and Park transformations referenced under Rotating Magnetic Field Fundamentals) into a synchronously rotating $dq$ reference frame aligned with the rotor flux.
- In this frame, the $d$-axis current component controls magnetizing flux and the $q$-axis current component controls torque, independently and with fast dynamic response — analogous to the independent field/armature control available in a separately excited DC motor.
- **Sensored FOC**: uses a shaft encoder or resolver for direct rotor position/speed feedback, providing the highest accuracy and full torque control down to zero speed.
- **Sensorless FOC**: estimates rotor flux position from measured stator voltages and currents via a mathematical motor model, avoiding the cost and reliability considerations of a physical feedback sensor at the expense of reduced accuracy at very low speed.
- Provides substantially better dynamic torque response, low-speed torque capability, and speed regulation accuracy than scalar V/f control, at the cost of greater computational complexity and typically the need for accurate motor parameter identification (auto-tuning routines are standard in commercial drives).

### Direct Torque Control (DTC)

- An alternative advanced control strategy that directly estimates stator flux linkage and torque from measured voltage and current, then selects inverter switching states to minimize flux and torque error each control cycle, without requiring the coordinate transformation structure of classical FOC.
- Offers very fast torque response, but historically has been associated with higher torque ripple and variable switching frequency compared to FOC, though modern implementations mitigate this through refined switching-state selection strategies.

### Application to Motor Types

**Key Points**

- **Induction motors**: the most common VFD application; V/f control suffices for general-purpose variable-torque loads, while FOC is applied where dynamic performance or precise low-speed torque matters (as discussed under Induction Motor Construction and Operation).
- **PMSM**: nearly always driven via FOC, since PMSM lacks the slip mechanism that lets scalar V/f control tolerate a wide operating margin — precise rotor position tracking is intrinsic to proper commutation, tying directly to the Synchronous Motor Construction and Operation discussion of PMSM.
- **Synchronous reluctance and IPM motors**: similarly require vector control referencing rotor position/angle for correct torque production given their inherent magnetic saliency.

### Harmonics and Power Quality Considerations

**Key Points**

- The diode rectifier front end draws non-sinusoidal input current rich in low-order harmonics (5th, 7th, 11th, 13th, etc.), potentially causing voltage distortion, neutral conductor overheating (in systems with significant triplen harmonic content), and interference with other sensitive equipment on the same supply.
- Mitigation techniques include input line reactors, DC bus chokes, multi-pulse rectifier configurations (12-pulse, 18-pulse), and active front-end (AFE) rectifiers using controlled switching devices instead of diodes to achieve near-sinusoidal input current draw.
- Output-side PWM switching produces high $dv/dt$ voltage transients at the motor terminals, which can cause **motor bearing currents** (via capacitively coupled shaft voltages) and, on long cable runs, **voltage reflection** effects that produce voltage overshoot at the motor terminals exceeding the drive's nominal output — mitigated respectively with shaft grounding rings/insulated bearings and output dv/dt filters or reactors.

### Diagram: Control Strategy Comparison

```mermaid
flowchart TD
    A[VFD Control Strategy Selection] --> B{Dynamic performance /<br/>low-speed torque critical?}
    B -->|No| C[Scalar V/f Control<br/>Simple, low-cost]
    B -->|Yes| D{Position/speed<br/>sensor available?}
    D -->|Yes| E[Sensored Field-Oriented Control<br/>Highest accuracy, full range]
    D -->|No| F[Sensorless FOC or<br/>Direct Torque Control]
```

### Braking and Energy Considerations

**Key Points**

- Decelerating a load faster than its natural coast-down, or lowering an overhauling load, drives the motor into a regenerative condition where mechanical energy flows back into the DC bus, raising bus voltage.
- **Dynamic braking**: a braking resistor and chopper switch dissipate this regenerated energy as heat, protecting the DC bus from overvoltage trip.
- **Regenerative front-end drives**: use an active rectifier capable of bidirectional power flow, returning braking energy to the utility supply rather than dissipating it — favored in high-duty-cycle braking applications (cranes, elevators, test stands) for energy recovery.

### Selection and Application Guidance

**Key Points**

- Choose VFDs wherever continuous variable-speed operation, soft starting, energy savings on variable-torque loads (pumps/fans benefit strongly since load torque and power scale with speed cubed in typical affinity-law behavior), or precise process control is required.
- Match control strategy to application demand: scalar V/f for simple variable-torque loads; FOC for machine tools, cranes, elevators, robotics, and any application needing fast torque response or accurate low-speed operation; DTC where very fast torque response is the dominant requirement.
- Account for harmonic mitigation and cable-length-related output filtering needs during system design, particularly in installations with long motor cable runs or sensitive nearby electronic equipment.

**Related Topics**

- Rotating Magnetic Field Fundamentals
- Slip and Torque-Speed Curves
- Induction Motor Construction and Operation
- Synchronous Motor Construction and Operation
- Clarke and Park Transformations
- Motor Starting Methods
- Harmonic Mitigation in Power Electronic Drives