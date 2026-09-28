## Stepper Driver Circuits


### Overview

A stepper driver circuit converts a DC supply and a step/direction (or equivalent) command sequence into the phase current waveforms needed to execute the full-step, half-step, or microstepping drive patterns discussed under Step Angle, Full-Step, and Half-Step Operation and Microstepping Techniques. This document covers the H-bridge power stage topology, current regulation (chopping) techniques, command interfacing, and protective functions common to stepper driver ICs and modules.

### The H-Bridge Power Stage

**Key Points**

- Each stepper phase winding is driven by its own H-bridge circuit: four switches (MOSFETs in most modern designs) arranged so that current can be driven through the winding in either direction, enabling the bipolar (+/−) current polarity required by the full-step, half-step, and microstepping sequences described previously.
- A two-phase bipolar stepper motor therefore requires two independent H-bridges (one per phase), each capable of independently commanding current magnitude and polarity — this is structurally distinct from the three-phase bridge used for BLDC/PMSM drives (per BLDC Motor Construction and Principles and Electronic Speed Controllers), reflecting the stepper motor's typically two-phase winding configuration.
- **Unipolar drivers**, an older and less common alternative, use center-tapped windings with simpler switch arrangements (only one switch conducts at a time per winding half) avoiding the need for full H-bridges, but at the cost of reduced torque (only half the winding is used at any instant, similar in concept to the wave-drive torque penalty discussed under Step Angle, Full-Step, and Half-Step Operation) — largely superseded by bipolar H-bridge drive in modern designs due to this torque disadvantage.

### Diagram: H-Bridge Phase Driver Structure

```mermaid
flowchart LR
    A[DC Supply] --> B[H-Bridge Phase A]
    A --> C[H-Bridge Phase B]
    B --> D[Winding A]
    C --> E[Winding B]
    F[Current Sense A] --> B
    G[Current Sense B] --> C
    H[Control Logic:<br/>Step/Direction or<br/>Microstep Sequencer] --> B
    H --> C
```

### Current Regulation: Chopper Drive

**Key Points**

- Because stepper motor windings are inductive, simply applying a fixed DC voltage would cause current to rise toward a value set by the winding's resistance (per Ohm's law) at a rate limited by its inductance — too slow for high-speed stepping and dependent on winding resistance/temperature rather than a controlled setpoint.
- **Chopper (PWM current-mode) drive** instead regulates winding current directly: the driver applies full supply voltage to rapidly ramp current up to a commanded setpoint, then switches off (or applies a lower/reverse voltage) once the setpoint is reached, repeating at a fixed chopping frequency to hold current at the commanded level — conceptually similar to the PWM current regulation used in the ESC and VFD contexts described under Electronic Speed Controllers and Variable Frequency Drives, but here targeting a stepper-specific current setpoint rather than a continuously rotating vector reference.
- This current-mode regulation is what enables accurate microstepping current proportioning (per Microstepping Techniques), since each commanded microstep current level can be held accurately regardless of winding resistance variation with temperature or supply voltage fluctuation.
- **Fixed off-time**, **fixed frequency**, and **adaptive/mixed decay** chopping schemes differ in exactly how and when the driver switches between fast-decay (reverse voltage, rapid current fall) and slow-decay (freewheeling, gradual current fall) modes during the "off" portion of each chopping cycle, with mixed/adaptive decay schemes generally providing the best combination of low current ripple and accurate current-waveform tracking, particularly important near the sinusoidal zero-crossings in microstepping as noted under Microstepping Techniques.

### Diagram: Chopper Current Regulation Waveform (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 240">
<title>Stepper Chopper Drive Current Regulation (svg_diagram)</title>
<line x1="40" y1="200" x2="460" y2="200" stroke="#333" stroke-width="1.5" />
<line x1="40" y1="200" x2="40" y2="30" stroke="#333" stroke-width="1.5" />
<text x="180" y="225" font-size="12" fill="#333">Time</text>
<line x1="40" y1="80" x2="460" y2="80" stroke="#888" stroke-width="1" stroke-dasharray="4,3" />
<text x="380" y="72" font-size="11" fill="#888">Current Setpoint</text>
<path d="M 40 200 L 70 80 L 90 100 L 120 80 L 140 100 L 170 80 L 190 100 L 220 80 L 240 100 L 270 80 L 290 100 L 320 80" stroke="#c0392b" stroke-width="2.5" fill="none" />
<text x="60" y="50" font-size="11" fill="#c0392b">Actual Winding Current (chopped)</text>
</svg>

### Command Interfaces

**Key Points**

- **Step/Direction interface**: the most common stepper driver command scheme, using two digital signals — a Step pulse (each rising edge advances the motor by one step/microstep, as configured) and a Direction level (sets rotation sense) — providing a simple, universally supported interface between a motion controller and the driver.
- **Parallel phase-level interface**: older or simpler drivers may accept direct phase enable/polarity signals rather than an internally sequenced step/direction input, requiring the controlling system to manage the full stepping sequence itself.
- **Serial/digital communication interfaces**: SPI, I²C, UART, or CAN-based command interfaces are increasingly common in advanced stepper driver ICs, allowing configuration of microstep resolution, current limits, and decay mode, as well as (in some designs) direct target-position commands handled internally by the driver rather than via external step pulse generation.
- **Motion-control-integrated drivers**: some modern driver modules integrate trajectory generation (acceleration/deceleration ramping) internally, accepting only a target position or velocity command over a digital bus, reducing the real-time step-pulse generation burden on the host controller.

### Protective and Diagnostic Functions

**Key Points**

- **Overcurrent protection**: monitors winding current against a configured maximum, shutting down or current-limiting the output to protect the H-bridge MOSFETs and motor winding insulation from damage during stall or short-circuit conditions.
- **Thermal shutdown**: temperature sensing on the driver IC or PCB triggers protective shutdown or current derating during sustained high-current or high-ambient-temperature operation.
- **Stall detection**: some advanced drivers monitor back-EMF or current signatures to detect a stalled or mechanically obstructed rotor (a stepper-specific analog of the stall detection function discussed under Electronic Speed Controllers), useful for closed-loop-like fault detection without a dedicated position sensor.
- **Undervoltage lockout**: prevents operation below a minimum supply voltage threshold where current regulation accuracy or logic operation could not be reliably maintained.
- **Short-circuit and open-load detection**: diagnostic functions in many commercial driver ICs specifically flag winding short circuits (phase-to-phase or phase-to-ground) or open/disconnected winding conditions, aiding system-level fault diagnosis.

### Driver Selection Parameters

**Key Points**

- **Current rating**: the driver's continuous and peak current capability must meet or exceed the motor's rated phase current, with adequate thermal margin for the intended duty cycle and ambient conditions.
- **Voltage rating**: must accommodate the supply voltage, noting that higher supply voltage (relative to winding resistance/inductance) generally improves high-speed torque capability by allowing faster current rise time within each chopping cycle — a consideration particularly relevant when selecting drive voltage well above the motor's nominal rated voltage to achieve higher step rates, within the driver and winding insulation's voltage limits.
- **Microstepping resolution support**: must match the application's required resolution and smoothness needs, per the diminishing-returns consideration for absolute accuracy discussed under Microstepping Techniques.
- **Decay mode configurability**: drivers offering configurable or adaptive decay modes generally provide better current waveform fidelity (particularly at microstepping's sinusoidal zero-crossings) than fixed-decay-mode designs, relevant where motion smoothness or audible noise is a priority.
- **Command interface compatibility**: must match the controlling system's available output (step/direction, parallel, or digital bus), analogous to the ESC command interface selection considerations discussed under Electronic Speed Controllers.

### Diagram: Stepper Driver System Integration

```mermaid
flowchart LR
    A[Motion Controller /<br/>Host System] --> B{Command Interface}
    B -->|Step/Direction Pulses| C[Stepper Driver IC]
    B -->|Digital Bus SPI/I2C/CAN| C
    C --> D[Internal Microstep<br/>Sequencer and Chopper Control]
    D --> E[H-Bridge Phase A]
    D --> F[H-Bridge Phase B]
    E --> G[Stepper Motor Winding A]
    F --> H[Stepper Motor Winding B]
```

### Application Guidance

**Key Points**

- Use simple step/direction driver modules for straightforward point-to-point or velocity-profile motion where the host controller (or a dedicated motion control chip) generates the step pulse train, a common architecture in 3D printers, CNC machines, and general-purpose positioning stages.
- Prefer drivers with configurable/adaptive decay modes and higher microstep resolution where motion smoothness, audible noise reduction, or resonance avoidance (per Microstepping Techniques) are priorities.
- Consider digital-bus-based or motion-integrated drivers where reduced host-controller real-time burden, richer diagnostic feedback, or simplified system wiring are valued, accepting the added integration and configuration complexity relative to simple step/direction modules.
- Size current and voltage ratings with margin above the motor's rated values, and verify decay mode and chopping frequency settings are appropriate for the specific motor's winding inductance to avoid excessive current ripple or reduced high-speed torque capability.

**Related Topics**

- Step Angle, Full-Step, and Half-Step Operation
- Microstepping Techniques
- Stepper Motor Types: PM, VR, and Hybrid
- Stepper Motor Torque-Speed Characteristics and Resonance
- Electronic Speed Controllers
- Variable Frequency Drives
- Open-Loop vs. Closed-Loop Stepper Positioning