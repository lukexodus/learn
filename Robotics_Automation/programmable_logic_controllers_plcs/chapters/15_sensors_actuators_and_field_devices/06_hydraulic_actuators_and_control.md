## Hydraulic Actuators and Control


Hydraulic systems transmit power through a pressurized incompressible fluid (typically mineral oil). Compared with pneumatics, hydraulics deliver much higher force and power density, stiff position holding, and smooth, controllable motion. A **hydraulic actuator** converts fluid power into mechanical work: linear (cylinders), rotary (motors, rotary actuators), or limited-angle motion. A PLC controls the actuator by commanding **directional, pressure, and flow control valves** through discrete outputs (solenoids) or analog outputs (proportional and servo valves), while sensors report pressure, position, speed, and temperature.

### Role in a PLC System

The PLC executes the machine sequence, energizes valve solenoids or drives analog valve amplifiers, and reads feedback from pressure transducers, position sensors, and limit switches. In closed-loop motion control, the PLC (or a dedicated axis controller) compares setpoint and measured position and adjusts the valve command.

```mermaid
flowchart LR
    A[PLC Program] --> B[Discrete Outputs]
    A --> C[Analog Outputs / Axis Module]
    B --> D[On-Off Solenoid Valves]
    C --> E[Valve Amplifier]
    E --> F[Proportional or Servo Valve]
    G[Power Unit: Motor, Pump, Reservoir] --> D
    G --> F
    D --> H[Hydraulic Actuator]
    F --> H
    H --> I[Load]
    H --> J[Position, Pressure, Speed Sensors]
    J --> K[PLC Inputs / Analog Inputs]
    K --> A
```

### Fluid Power Fundamentals

Pressure, force, and area are related by:

$$F = p \times A$$

Hydraulic power is the product of pressure and flow:

$$P_{hyd} = p \times Q$$

With $p$ in Pa and $Q$ in m³/s, $P_{hyd}$ is in watts. In common units:

$$P_{kW} = \frac{p_{bar} \times Q_{L/min}}{600}$$

Pascal's law states that pressure applied to a confined fluid is transmitted equally in all directions, which allows force multiplication through area ratios.

**Example**

A pump delivers 40 L/min at 150 bar.

$$P_{kW} = \frac{150 \times 40}{600} = 10\ \text{kW (hydraulic)}$$

The electric motor must supply more than this to account for pump efficiency (commonly 85–92% overall, depending on pump type and operating point).

### Hydraulic Power Unit (HPU)

| Component | Function |
| --- | --- |
| Reservoir (tank) | Stores fluid, dissipates heat, allows air and contaminants to settle |
| Electric motor and pump | Converts electrical energy to hydraulic flow |
| Pressure relief valve | Limits maximum system pressure and protects components |
| Filters (suction, pressure, return) | Remove particulate contamination |
| Heat exchanger (cooler/heater) | Maintains fluid temperature in the operating range |
| Accumulator | Stores energy, damps pulsation, supplies peak flow, provides emergency stroke |
| Manifold / valve block | Integrates valves and passages |
| Instrumentation | Pressure gauges and transducers, level and temperature sensors, filter clogging indicators |

#### Pump Types

| Pump | Characteristics |
| --- | --- |
| Gear | Simple, robust, fixed displacement, moderate pressure |
| Vane | Quieter, moderate pressure, fixed or variable displacement |
| Axial piston | High pressure and efficiency, fixed or variable displacement |
| Radial piston | Very high pressure, low-speed capability |

**Fixed-displacement** pumps deliver flow proportional to shaft speed; excess flow passes over the relief valve, wasting energy as heat. **Variable-displacement** pumps (pressure-compensated or load-sensing) adjust output to demand and improve efficiency. Servo-hydraulic pump drives vary motor speed with a drive to control flow directly.

### Hydraulic Actuators

#### Linear Actuators (Cylinders)

| Type | Description | Typical Use |
| --- | --- | --- |
| Single-acting | Pressure drives one direction; load or spring returns | Lifts, jacks, presses with gravity return |
| Double-acting | Pressure drives both directions | General industrial motion |
| Differential | Unequal areas on each side due to the rod | Most double-acting cylinders |
| Telescopic | Nested stages | Long stroke from short retracted length |
| Tandem / duplex | Multiple pistons in series | Higher force in a limited diameter |
| Ram (plunger) | Rod acts as piston | Long strokes, pushing loads |

Extend and retract forces for a double-acting cylinder with bore diameter $D$, rod diameter $d$, and pressure $p$ (ignoring back pressure and friction):

$$F_{ext} = p \times \frac{\pi D^2}{4}, \qquad F_{ret} = p \times \frac{\pi (D^2 - d^2)}{4}$$

Piston speed depends on flow and area:

$$v = \frac{Q}{A}$$

**Example**

A cylinder has an 80 mm bore and a 45 mm rod, supplied with 30 L/min at 160 bar.

Area (extend):

$$A_{ext} = \frac{\pi (0.08)^2}{4} \approx 5.03 \times 10^{-3}\ \text{m}^2$$

Extend force:

$$F_{ext} = 160 \times 10^{5} \times 5.03 \times 10^{-3} \approx 80{,}400\ \text{N}$$

Extend speed:

$$v = \frac{30 \times 10^{-3} / 60}{5.03 \times 10^{-3}} \approx 0.099\ \text{m/s}$$

Retract area and speed:

$$A_{ret} = \frac{\pi (0.08^2 - 0.045^2)}{4} \approx 3.44 \times 10^{-3}\ \text{m}^2, \qquad v_{ret} \approx 0.145\ \text{m/s}$$

The retract stroke is faster and produces less force, because the annulus area is smaller. These are theoretical values before friction and efficiency losses.

#### Cylinder Construction Notes

- Rod seals, piston seals, and wipers determine leakage and life.
- End-of-stroke **cushioning** decelerates the piston to reduce shock.
- Rod buckling limits long, compressively loaded cylinders; check the manufacturer's stroke and mounting guidance.
- Mounting styles (flange, clevis, trunnion, foot) affect side-load tolerance.
- Position sensing can be built in (magnetostrictive, LVDT, potentiometric) or external.

#### Rotary Actuators

| Type | Description | Typical Use |
| --- | --- | --- |
| Gear motor | Compact, low cost | Conveyors, auxiliary drives |
| Vane motor | Smooth, moderate torque | Machine tools |
| Axial piston motor | High efficiency and pressure | Mobile and industrial drives |
| Radial piston motor | High torque at low speed | Winches, heavy drives |
| Rack-and-pinion / vane rotary actuator | Limited angle | Valve actuation, positioning |

Motor output torque and speed:

$$T = \frac{\Delta p \times V_d \times \eta_m}{20\pi}, \qquad n = \frac{Q \times \eta_v \times 1000}{V_d}$$

with $T$ in N·m, $\Delta p$ in bar, $V_d$ displacement in cm³/rev, $Q$ in L/min, $n$ in rpm, and $\eta_m$, $\eta_v$ the mechanical and volumetric efficiencies.

### Control Valves

#### Directional Control Valves

Directional valves route fluid using **ways and positions** notation (for example, 4/3 or 4/2). A 4/3 valve is common for double-acting cylinders, and its **center position** determines behavior when neither solenoid is energized.

| Center Type | Behavior | Typical Use |
| --- | --- | --- |
| Closed center | All ports blocked; actuator locked | Position holding with a pressure-compensated pump |
| Open center | Pump connects to tank; actuator ports blocked or floating | Energy saving with fixed pumps |
| Tandem center | Pump to tank; actuator ports blocked | Holding the load while unloading the pump |
| Float center | Actuator ports connected to tank | Free movement of the actuator |
| Regenerative | Cylinder ports connected together with pump | Faster extension, reduced force |

Solenoid operation may be direct or **pilot-operated**. Higher-flow valves (commonly NG10 and larger, based on the ISO 4401 / CETOP mounting patterns) use a small pilot valve to shift the main spool. Pilot-operated valves require a minimum pilot pressure; check the datasheet.

#### Pressure Control Valves

| Valve | Function |
| --- | --- |
| Relief valve | Opens above a set pressure to protect the system |
| Pressure-reducing valve | Maintains a lower pressure in a branch circuit |
| Sequence valve | Opens at a set pressure to start a second action |
| Counterbalance valve | Holds a suspended load and prevents runaway |
| Unloading valve | Diverts pump flow to tank at low pressure once a setpoint is reached |
| Proportional pressure valve | Sets pressure through an analog command |

#### Flow Control Valves

| Valve | Function |
| --- | --- |
| Needle / throttle valve | Fixed or adjustable restriction |
| Pressure-compensated flow control | Holds flow constant despite load changes |
| Check valve | Allows flow in one direction |
| Pilot-operated check valve | Blocks reverse flow until piloted open; used for load holding |
| Proportional flow valve | Sets flow through an analog command |

Flow through an orifice depends on pressure drop:

$$Q = C_d\,A_o\sqrt{\frac{2\,\Delta p}{\rho}}$$

where $C_d$ is the discharge coefficient, $A_o$ is the orifice area, $\Delta p$ is the pressure drop, and $\rho$ is fluid density. In valve catalogs this is often summarized by a flow rating at a reference pressure drop.

#### Proportional and Servo Valves

| Feature | On-Off Solenoid Valve | Proportional Valve | Servo Valve |
| --- | --- | --- | --- |
| Command | Discrete ON/OFF | Analog (±10 V, 4–20 mA) | Analog (low-power torque motor signal) |
| Spool position | Two or three positions | Continuously variable | Continuously variable, high precision |
| Bandwidth | Not applicable | Moderate | High |
| Hysteresis and null leakage | Not applicable | Moderate | Low |
| Fluid cleanliness need | Standard | Higher | Very high |
| Cost | Low | Medium | High |

**Key Points**

- Proportional valves with **onboard electronics (OBE)** and an integrated spool position transducer give better linearity and are often commanded directly by a PLC analog output.
- Servo valves need clean fluid (tight ISO 4406 cleanliness codes) and periodic filter maintenance.
- Valve **deadband** (overlap) means a small command near zero produces no flow, which the control logic may need to compensate for.

### Circuit Patterns

#### Basic Double-Acting Cylinder with 4/3 Valve

- Solenoid A energized: pump flow to the cap end, cylinder extends, rod-end fluid returns to tank.
- Solenoid B energized: pump flow to the rod end, cylinder retracts.
- Both de-energized (spring centered): behavior follows the center-position type.

#### Speed Control

| Method | Description | Characteristics |
| --- | --- | --- |
| Meter-in | Restrict flow entering the actuator | Good with resisting loads; can run away with overrunning loads |
| Meter-out | Restrict flow leaving the actuator | Better control of overrunning loads; can raise rod-side pressure (intensification) |
| Bleed-off | Diverts part of pump flow to tank | More efficient; speed varies with load |
| Pressure-compensated | Holds the flow set-point against load variation | Stable speed |

#### Load Holding and Overrunning Loads

For vertical or overrunning loads, use a **counterbalance valve** or **pilot-operated check valve** close to the cylinder. This prevents drifting and uncontrolled descent even if a hose fails or the directional valve leaks, subject to the design and applicable standards.

#### Regenerative Circuit

Connecting the rod-end return flow to the cap end during extension raises speed:

$$v_{regen} = \frac{Q}{A_{rod}}, \qquad F_{regen} = p \times A_{rod}$$

where $A_{rod} = \pi d^2 / 4$ is the rod cross-sectional area. Speed increases and force decreases.

#### Accumulator Sizing

Gas-charged accumulators follow a gas law (isothermal for slow processes, adiabatic for fast):

$$p_1 V_1^{\,n} = p_2 V_2^{\,n}$$

with $n \approx 1$ (isothermal) to $n \approx 1.4$ (adiabatic, nitrogen). Usable fluid volume is $\Delta V = V_1 - V_2$ between the operating pressures. Absolute pressures must be used in the calculation. The manufacturer's sizing tools and safety guidance apply. Precharge and discharge procedures are hazardous and must follow site rules.

### Sensors and Feedback

| Measurement | Devices | Notes |
| --- | --- | --- |
| Pressure | Piezoresistive or thin-film transmitters (4–20 mA, 0–10 V), pressure switches | Place transducers at pump outlet, actuator ports, and return where required |
| Position | Magnetostrictive, LVDT, potentiometric, encoder (rotary), limit switches, proximity sensors | Magnetostrictive sensors are common for cylinder feedback |
| Temperature | RTD or thermistor in the reservoir | Overtemperature alarm and shutdown |
| Level | Float switch or continuous level sensor | Low-level protection for the pump |
| Filter condition | Differential pressure indicator or switch | Signals filter clogging |
| Flow | Gear or turbine flowmeter | Diagnostic and efficiency monitoring |
| Contamination | Particle counter | Condition monitoring |

### PLC Output Interfacing

#### Discrete (On-Off) Valves

Hydraulic solenoids are typically 24 VDC, though 110/230 VAC coils exist. Coil currents can be higher than pneumatic coils, so check the PLC output rating and use interposing relays where required. Inductive suppression (flyback diode for DC coils, RC snubber or varistor for AC coils) protects outputs and reduces noise; many valve connectors include suppression and status LEDs.

Ensure the interlock logic never energizes opposing solenoids at the same time:

```iecst
SolA := ExtendReq  AND NOT RetractReq AND PumpRunning AND NOT Fault;
SolB := RetractReq AND NOT ExtendReq  AND PumpRunning AND NOT Fault;
```

#### Analog (Proportional and Servo) Valves

A PLC analog output module provides ±10 V or 4–20 mA to a valve amplifier card or the valve's onboard electronics. Key points:

- Use shielded twisted-pair cable and follow the manufacturer's grounding guidance.
- Provide an **enable signal** (commonly a separate 24 VDC input) so the valve output can be disabled independent of the analog command.
- Apply ramps to command changes to limit acceleration and pressure spikes.
- For 4–20 mA valve commands, a current below 4 mA is often used to indicate a fault and drive the valve to a safe position (behavior valve-specific).
- Alternatively, some proportional valves use PWM-driven coils with dither to reduce hysteresis; this is usually handled by the amplifier.

### Control Strategies

#### Sequential (On-Off) Control

Most hydraulic machines (presses, clamps, injection molding auxiliaries) use sequence control with sensor confirmation and pressure-based transitions. Example: a press extends fast, then switches to slow speed at a position, holds tonnage by pressure, then retracts.

```iecst
TYPE E_PressStep : (IDLE, FAST_DOWN, PRESS, HOLD, RETURN) ; END_TYPE

PROGRAM PRG_Press
VAR
    Step        : E_PressStep := IDLE;
    StartCmd    : BOOL;
    PosMM       : REAL;    // cylinder position from analog input
    PressBar    : REAL;    // cap-end pressure
    TopLimit    : BOOL;
    tHold       : TON;
    SolDown     : BOOL;
    SolUp       : BOOL;
    FastValve   : BOOL;    // bypass valve for fast approach
    Fault       : BOOL;
END_VAR

CASE Step OF
    IDLE:
        SolDown := FALSE; SolUp := FALSE; FastValve := FALSE;
        IF StartCmd AND TopLimit AND NOT Fault THEN Step := FAST_DOWN; END_IF;

    FAST_DOWN:
        SolDown := TRUE; FastValve := TRUE;
        IF PosMM >= 120.0 THEN Step := PRESS; END_IF;

    PRESS:
        FastValve := FALSE;             // slow, high-force stroke
        IF PressBar >= 140.0 THEN Step := HOLD; END_IF;

    HOLD:
        tHold(IN := TRUE, PT := T#2S);
        IF tHold.Q THEN
            tHold(IN := FALSE);
            SolDown := FALSE;
            Step := RETURN;
        END_IF;

    RETURN:
        SolUp := TRUE;
        IF TopLimit THEN SolUp := FALSE; Step := IDLE; END_IF;
END_CASE;

// Supervisory: overpressure and travel faults handled elsewhere
IF PressBar > 170.0 THEN Fault := TRUE; SolDown := FALSE; END_IF;
END_PROGRAM
```

**Output**

On a start command with the cylinder at the top limit, the press approaches quickly, switches to the slow, high-force stroke at 120 mm, holds once 140 bar is reached, waits two seconds, and then retracts to the top limit before returning to IDLE. An overpressure condition above 170 bar sets a fault and removes the extend command. Thresholds are illustrative; real values come from the machine design.

#### Closed-Loop Position Control

A typical position loop uses a PID controller, often with feedforward, commanding a proportional valve:

$$u(t) = K_p\,e(t) + K_i\int e(t)\,dt + K_d\,\frac{de(t)}{dt}, \qquad e(t) = r(t) - y(t)$$

Hydraulic axes behave as an integrator (valve command sets velocity, so position is the integral) with a resonance from fluid compressibility (the **hydraulic natural frequency**):

$$\omega_h = \sqrt{\frac{4\,\beta_e\,A^2}{V_t\,M}}$$

where $\beta_e$ is effective bulk modulus, $A$ is piston area, $V_t$ is total trapped fluid volume, and $M$ is moving mass. This resonance limits achievable loop gain. In practice, a proportional (P) controller with velocity feedforward and valve-characteristic linearization is often a robust starting point, and integral action is added carefully because of the integrating plant (tuning is application-specific).

```iecst
FUNCTION_BLOCK FB_PosCtrl
VAR_INPUT
    SetpointMM : REAL;
    ActualMM   : REAL;
    Kp         : REAL := 0.05;   // V per mm
    Deadband   : REAL := 0.05;   // V, valve overlap compensation
    UMax       : REAL := 10.0;   // V
    Enable     : BOOL;
END_VAR
VAR_OUTPUT
    CmdV       : REAL;
END_VAR
VAR
    Err        : REAL;
END_VAR

Err := SetpointMM - ActualMM;

IF NOT Enable THEN
    CmdV := 0.0;
ELSE
    CmdV := Kp * Err;
    // Overlap compensation: jump past the valve deadband
    IF CmdV > 0.0 THEN CmdV := CmdV + Deadband;
    ELSIF CmdV < 0.0 THEN CmdV := CmdV - Deadband;
    END_IF;
    // Saturation
    IF CmdV > UMax THEN CmdV := UMax; END_IF;
    IF CmdV < -UMax THEN CmdV := -UMax; END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Velocity and acceleration profiles (ramps or S-curves) are commonly generated in the PLC or motion module to avoid excitation of the resonance and pressure peaks.

#### Pressure and Force Control

Pressure control uses a transducer feedback loop with a proportional pressure valve or a variable pump. Force may be derived from pressure (for a rough estimate) or from a load cell (for accuracy). Friction and differential areas mean pressure-derived force is approximate.

#### Load-Sensing and Energy-Efficient Control

Load-sensing pumps sense the highest load pressure and maintain a fixed margin above it. Servo-hydraulic pumps drive fixed-displacement pumps with variable-speed servo motors, cutting standby losses. Design choice depends on duty cycle and cost.

### Fluid Selection and Conditioning

| Property | Importance |
| --- | --- |
| Viscosity | Determines lubrication, efficiency, and pump suction; check the viscosity index and operating temperature range |
| Cleanliness (ISO 4406 code) | Servo and proportional valves need cleaner fluid than simple on-off systems |
| Water content | Water causes corrosion and reduced lubricity |
| Fire resistance | Water-glycol, phosphate ester, and synthetic fluids for hazardous areas (seal compatibility varies) |
| Biodegradability | Required for environmentally sensitive applications |

Operating temperatures are commonly kept in a moderate range (often cited as around 40–55 °C for mineral oil systems, with upper limits per component). Excess heat degrades oil and seals, and high temperature reduces viscosity.

### Fail-Safe and Safety Design

- Define the **safe state** on loss of power, pressure, or signal (hold, retract, or vent).
- Use **counterbalance valves or pilot-operated check valves** for suspended loads.
- Install pressure relief valves at the pump and, where needed, on individual circuits (thermal relief for trapped volumes).
- Provide a **dump or bleed valve** to release stored energy from accumulators and trapped circuits before maintenance.
- For machinery safety functions (such as press guarding or dangerous motion), use certified safety valves with monitoring, dual-channel architecture, and a safety PLC or safety relay, following standards such as ISO 13849-1 and ISO 4413 (hydraulic fluid power safety requirements). Standard PLC logic alone is not a safety function.
- Fluid injection from a pinhole leak can cause severe injuries; never search for leaks with hands, and follow site safety procedures.

### Troubleshooting

| Symptom | Possible Causes | Checks |
| --- | --- | --- |
| No movement | No pump flow, valve not shifting, relief valve open, low oil level | Check the motor and pump rotation, the solenoid output and coil voltage, the pressure gauge |
| Slow movement | Worn pump or cylinder seals, flow control restriction, low viscosity due to overheating, filter clogged | Measure flow and temperature, check filter indicators |
| Excessive heat | Relief valve dumping, insufficient cooling, wrong fluid, internal leakage | Check relief settings, cooler operation, pressure drops |
| Noisy pump | Aeration, cavitation, clogged suction strainer, low oil level | Check the suction line and oil level; look for foam |
| Cylinder drift | Leaking piston seals, valve leakage, counterbalance setting | Isolate the actuator and test with the load blocked |
| Jerky motion | Air in the system, stick-slip, low pressure, unstable control gains | Bleed air, check lubrication, retune the loop |
| Pressure spikes | Fast valve switching, no cushioning, water hammer | Use ramps, cushioning, and accumulators |
| Proportional valve unresponsive | Contamination, enable signal off, amplifier fault, command scaling | Verify enable, command signal, and spool feedback |
| Erratic analog control | Electrical noise, wiring faults, grounding | Inspect shielding and grounding |

### Maintenance Practices

- Sample oil and monitor cleanliness, viscosity, and water content on a schedule.
- Replace filters based on the differential-pressure indicator or a fixed interval.
- Inspect hoses, fittings, and seals for wear, leaks, and abrasion.
- Monitor reservoir temperature and level through the PLC with alarms.
- Track cycle counts and travel times; degradation trends can indicate internal wear.
- Follow lockout/tagout, including release of stored hydraulic energy and accumulator precharge.

### Common Pitfalls

- Omitting suppression on solenoid coils or exceeding PLC output ratings.
- Energizing opposing solenoids simultaneously, or ignoring the center-position behavior at power-up and emergency stop.
- Relying on a directional valve alone to hold a suspended load.
- Installing proportional or servo valves without adequate filtration.
- Ignoring valve deadband, resulting in poor low-speed control.
- Tuning position loops aggressively and exciting the hydraulic resonance.
- Assuming pressure-derived force is exact.
- Overlooking thermal expansion in trapped volumes.
- Treating a standard PLC output as a safety-rated function.

### Comparison with Pneumatic and Electric Actuation

| Attribute | Hydraulic | Pneumatic | Electric |
| --- | --- | --- | --- |
| Force density | Very high | Low to moderate | Moderate (high with gearing) |
| Position holding | Stiff | Compliant | Holds with brake or servo |
| Speed control | Good | Moderate | Excellent |
| Efficiency | Moderate (depends on architecture) | Low | High |
| Cleanliness | Leak risk | Clean | Clean |
| Complexity and maintenance | Higher | Lower | Lower |
| Typical use | Presses, heavy lifting, mobile equipment | Light, fast handling | Precision motion |

### Diagram: Hydraulic Cylinder Circuit

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 280" width="680" height="280" font-family="sans-serif" font-size="12">
<title>Hydraulic Cylinder Circuit (svg_diagram)</title>
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold">Hydraulic Cylinder Circuit (svg_diagram)</text>
<rect x="20" y="180" width="90" height="70" fill="#e8f0fe" stroke="#333" />
<text x="65" y="210" text-anchor="middle">Tank</text>
<circle cx="180" cy="215" r="28" fill="#fef3e0" stroke="#333" />
<text x="180" y="219" text-anchor="middle">Pump</text>
<rect x="250" y="190" width="90" height="50" fill="#fce8e6" stroke="#333" />
<text x="295" y="212" text-anchor="middle">Relief</text>
<text x="295" y="228" text-anchor="middle">Valve</text>
<rect x="370" y="90" width="120" height="70" fill="#e6f4ea" stroke="#333" />
<text x="430" y="120" text-anchor="middle">4/3 Directional</text>
<text x="430" y="138" text-anchor="middle">Valve (Sol A/B)</text>
<rect x="540" y="60" width="120" height="50" fill="#f3e8fd" stroke="#333" />
<text x="600" y="90" text-anchor="middle">Cylinder</text>
<line x1="110" y1="215" x2="152" y2="215" stroke="#333" />
<line x1="208" y1="215" x2="250" y2="215" stroke="#333" />
<line x1="340" y1="215" x2="430" y2="215" stroke="#333" />
<line x1="430" y1="215" x2="430" y2="160" stroke="#333" />
<line x1="490" y1="110" x2="540" y2="80" stroke="#333" />
<line x1="490" y1="140" x2="600" y2="140" stroke="#333" />
<line x1="600" y1="140" x2="600" y2="110" stroke="#333" />
<text x="340" y="265" text-anchor="middle">Pump flow passes the relief valve and directional valve to the cylinder; returns go to tank</text>
</svg>

### Quick Selection Guide

| Need | Common Choice |
| --- | --- |
| Simple push and pull at high force | Double-acting cylinder with 4/3 solenoid valve |
| Hold a suspended load | Counterbalance or pilot-operated check valve |
| Variable speed with PLC analog output | Proportional directional valve with onboard electronics |
| High-bandwidth precision positioning | Servo valve or servo-hydraulic drive with closed-loop control |
| Energy saving on variable duty | Load-sensing variable pump or servo-driven pump |
| Continuous rotation at high torque | Axial or radial piston hydraulic motor |

### Conclusion

Hydraulic actuators provide high force, stiff positioning, and controllable motion, and the PLC's role is to command directional, pressure, and flow valves, supervise pressure, temperature, and position, and manage sequences and safe states. Successful designs combine correctly sized actuators and pumps, suitable valve types (on-off, proportional, or servo), clean and temperature-controlled fluid, protected and correctly interfaced outputs, feedback sensing, and load-holding and safety measures appropriate to the hazard. Component ratings, response, and fault behavior vary by manufacturer, so datasheets and applicable standards remain the authoritative references.

**Related Topics**

- Electro-hydraulic servo systems and motion control modules
- Pneumatic actuators and solenoid valves
- Analog output module configuration and valve amplifier setup
- PID tuning for position, pressure, and force loops
- Accumulator sizing and hydraulic energy storage
- Proportional valve dither, PWM drive, and linearization
- Hydraulic circuit symbols and diagrams (ISO 1219)
- Machine safety functions for hydraulic presses (ISO 13849-1, ISO 4413)
- Condition monitoring and predictive maintenance of hydraulic systems
- Variable-frequency and servo-driven pump systems