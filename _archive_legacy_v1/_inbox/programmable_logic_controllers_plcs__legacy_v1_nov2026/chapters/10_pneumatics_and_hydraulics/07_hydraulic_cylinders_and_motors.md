## Hydraulic Cylinders and Motors


### Overview and Purpose

**Hydraulic actuators** convert hydraulic fluid power (pressure and flow) back into mechanical power. The two principal families are:

- **Hydraulic cylinders (linear actuators):** convert fluid power into linear force and motion.
- **Hydraulic motors (rotary actuators):** convert fluid power into continuous rotary torque and speed.
- **Semi-rotary actuators (rotary vane or rack-and-pinion):** a limited-angle variant, covered briefly below.

In a PLC-controlled machine, actuators are the "muscles" of the hydraulic circuit. The PLC does not drive them directly. It commands directional, proportional, or servo valves, reads feedback from position, pressure, speed, and limit sensors, and coordinates the motion sequence with interlocks and safety functions.

**Key Points**

- Force (or torque) is governed by **pressure**, and speed is governed by **flow**.
- Cylinder force depends on effective piston area, so extend and retract forces differ in a single-rod cylinder.
- Hydraulic fluid is nearly incompressible, but real systems have compliance (entrained air, hoses, and fluid bulk modulus) that affects accuracy and stability.
- Actuator loads can be overrunning (gravity or inertia pushing the actuator), which requires counterbalance or load-holding valves.

---

### Fundamental Relationships

#### Linear Actuators (Cylinders)

Let $p$ be pressure in bar, $A$ be effective area in cm², $Q$ be flow in L/min, and $v$ be velocity in m/s.

$$F = \frac{p \cdot A}{100}\ \text{kN}$$

(with $p$ in bar and $A$ in cm²; equivalently $F = p \cdot A$ in SI base units with $p$ in Pa and $A$ in m².)

$$v = \frac{Q}{6 \cdot A}\ \text{m/s}$$

(with $Q$ in L/min and $A$ in cm².) Equivalent form: $v = Q / A$ in consistent SI units.

Piston area and annulus (rod-side) area:

$$A_{cap} = \frac{\pi D^2}{4}, \qquad A_{rod} = \frac{\pi (D^2 - d^2)}{4}$$

where $D$ is the bore diameter and $d$ is the rod diameter.

**Area ratio:**

$$\varphi = \frac{A_{cap}}{A_{rod}} = \frac{D^2}{D^2 - d^2}$$

For a regenerative (differential) circuit, the effective area during extension is the rod cross-section area:

$$A_{eff} = A_{cap} - A_{rod} = \frac{\pi d^2}{4}$$

#### Rotary Actuators (Motors)

$$T = \frac{p \cdot V_g \cdot \eta_{hm}}{20\pi}\ \text{N·m}$$

where $p$ is differential pressure in bar, $V_g$ is displacement in cm³/rev, and $\eta_{hm}$ is the hydromechanical efficiency.

$$n = \frac{Q \cdot 1000 \cdot \eta_v}{V_g}\ \text{rpm}$$

with $Q$ in L/min and $V_g$ in cm³/rev.

$$P_{shaft} = \frac{T \cdot n}{9550}\ \text{kW}$$

with $T$ in N·m and $n$ in rpm.

$$P_{hyd} = \frac{p \cdot Q}{600}\ \text{kW}$$

Overall efficiency: $\eta_t = \eta_v \cdot \eta_{hm}$.

---

### Hydraulic Cylinders

#### Cylinder Types

| Type | Description | Typical Use |
| --- | --- | --- |
| Single-acting (spring return) | Pressure on one side only; spring returns the rod | Clamps, light lifting |
| Single-acting (gravity or load return) | Pressure extends; load retracts the rod | Jacks, dump bodies |
| Double-acting, single rod | Pressure on both sides, one rod | The most common industrial type |
| Double-acting, double rod (through-rod) | Equal areas and equal forces and speeds both ways | Steering, positioning, grinders |
| Telescopic | Nested stages for long stroke from a short retracted length | Dump trucks, lifts |
| Tandem | Two pistons in series on one rod | Higher force in limited bore |
| Plunger (ram) | Single-acting, rod acts as piston | Presses, elevators |
| Differential (regenerative) | Rod-side flow rejoins cap side during extension | Fast approach |
| Cushioned | Built-in end-of-stroke deceleration | Reduces shock at stroke ends |
| Cylinders with integrated transducer | Magnetostrictive or LVDT sensor inside | Closed-loop position control |

#### Construction

Main parts of a double-acting, single-rod cylinder:

- **Barrel (tube):** honed steel tube, sometimes chrome-plated; carries pressure.
- **Piston:** separates chambers, carries piston seals and wear (guide) rings.
- **Piston rod:** hard-chrome-plated or otherwise surface-treated steel; transmits force.
- **End caps / heads:** bolted, welded, tie-rod, or threaded construction.
- **Rod gland (bearing) with seals:** rod seal, wiper (scraper), and rod bearing.
- **Cushioning:** cushion spear or plunger and adjustable needle valve with check valve.
- **Ports:** cap-end and rod-end connections (ISO 6149, SAE, BSP, and others).
- **Mounting:** clevis, flange, trunnion, foot, or tie-rod styles.

The following diagram shows a simplified double-acting cylinder.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="2">
<title>Double-Acting Single-Rod Cylinder (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold">Double-Acting Single-Rod Cylinder (svg_diagram)</text>
</g>
<rect x="140" y="100" width="380" height="90" />
<rect x="120" y="100" width="20" height="90" fill="currentColor" fill-opacity="0.25" />
<rect x="520" y="100" width="20" height="90" fill="currentColor" fill-opacity="0.25" />
<rect x="300" y="104" width="26" height="82" fill="currentColor" fill-opacity="0.45" />
<rect x="540" y="136" width="170" height="18" />
<line x1="326" y1="145" x2="520" y2="145" />
<line x1="170" y1="100" x2="170" y2="68" />
<line x1="490" y1="100" x2="490" y2="68" />
<polyline points="170,68 170,54" marker-end="url(#arrh)" />
<polyline points="490,54 490,68" marker-end="url(#arrh)" stroke-dasharray="4,3" />
<line x1="326" y1="215" x2="520" y2="215" marker-end="url(#arrh)" stroke-width="1.5" />
<line x1="300" y1="235" x2="140" y2="235" stroke-width="1.5" stroke-dasharray="4,3" />
<g fill="currentColor" stroke="none">
<text x="170" y="46" text-anchor="middle">Port A (cap end)</text>
<text x="490" y="46" text-anchor="middle">Port B (rod end)</text>
<text x="330" y="94" text-anchor="middle">Piston</text>
<text x="625" y="130" text-anchor="middle">Piston rod</text>
<text x="330" y="212" text-anchor="middle" font-size="11">Extend</text>
<text x="220" y="256" text-anchor="middle" font-size="11">Cap-side chamber: area A_cap</text>
<text x="420" y="256" text-anchor="middle" font-size="11">Rod-side chamber: area A_rod = A_cap - A_rod cross-section</text>
<text x="130" y="85" font-size="10" text-anchor="middle">Cap</text>
<text x="530" y="85" font-size="10" text-anchor="middle">Gland</text>
</g>
</svg>

#### Force and Speed Asymmetry

In a single-rod cylinder, the cap-side area is larger than the rod-side area:

- **Extension:** higher force, lower speed (for a given $p$ and $Q$).
- **Retraction:** lower force, higher speed.

**Example**

A cylinder has bore $D=100$ mm and rod $d=56$ mm. Supply pressure is 160 bar and pump flow is 40 L/min. Compute force and speed in each direction.

Areas:

$$A_{cap} = \frac{\pi (10)^2}{4} \approx 78.5\ \text{cm}^2$$



$$A_{rod} = \frac{\pi (10^2 - 5.6^2)}{4} = \frac{\pi (100 - 31.36)}{4} \approx 53.9\ \text{cm}^2$$

Extension (ignoring back pressure and friction):

$$F_{ext} = \frac{160 \times 78.5}{100} \approx 125.6\ \text{kN}$$



$$v_{ext} = \frac{40}{6 \times 78.5} \approx 0.085\ \text{m/s}$$

Retraction:

$$F_{ret} = \frac{160 \times 53.9}{100} \approx 86.2\ \text{kN}$$



$$v_{ret} = \frac{40}{6 \times 53.9} \approx 0.124\ \text{m/s}$$

**Output**

| Direction | Effective Area | Force | Speed |
| --- | --- | --- | --- |
| Extend | 78.5 cm² | approx. 125.6 kN | approx. 0.085 m/s |
| Retract | 53.9 cm² | approx. 86.2 kN | approx. 0.124 m/s |

Real values are lower because of friction, seal drag, return-line back pressure, and leakage.

#### Regenerative (Differential) Circuit

In a regenerative circuit, oil expelled from the rod side during extension is directed to join pump flow at the cap side. This increases extension speed at the expense of force.

For the same cylinder:

$$A_{eff} = \frac{\pi (5.6)^2}{4} \approx 24.6\ \text{cm}^2$$



$$v_{reg} = \frac{40}{6 \times 24.6} \approx 0.271\ \text{m/s}, \qquad F_{reg} = \frac{160 \times 24.6}{100} \approx 39.4\ \text{kN}$$

Extension speed rises to about 3.2 times the standard value, while force drops to about 31% of standard (about 39 kN). Typical use is a fast approach stroke followed by a switch to normal mode for the working stroke, controlled by the PLC through a solenoid valve.

#### Effect of Back Pressure (Meter-Out and Intensification)

When the rod-side chamber is throttled (meter-out), the back pressure $p_2$ opposes motion:

$$F_{net} = p_1 A_{cap} - p_2 A_{rod} - F_{friction}$$

In a single-rod cylinder, the rod-side pressure can be *amplified* relative to cap-side pressure by the area ratio:

$$p_2 = \varphi \cdot p_1 \quad \text{(when the rod side is fully blocked and pressure on the cap side is } p_1 \text{)}$$

For this example, $\varphi = 78.5/53.9 \approx 1.46$, so 160 bar on the cap side can produce about 233 bar on the rod side when the rod-side flow is blocked. This is a recognized **intensification** hazard in poorly designed circuits, and relief valves or counterbalance valves must account for it. Component pressure ratings must exceed the worst-case intensified pressure.

#### Cushioning

Cushioning decelerates the piston near the stroke end. The piston plunger enters a cushion seal and forces oil to escape through an adjustable orifice, producing a controlled pressure rise.

Rough energy-absorption check:

$$E_k = \frac{1}{2} m v^2$$

The cushion can absorb this energy only within its design limits, which are given in the manufacturer's catalog. For high velocities or heavy loads, use external deceleration (PLC-driven proportional valve ramps, or dedicated deceleration valves) in addition to cushions. [Inference] Cushion adjustments typically need to be re-tuned when oil viscosity changes with temperature.

#### Buckling (Column Strength) of the Piston Rod

For long-stroke, compression-loaded cylinders, rod buckling must be checked using Euler's formula:

$$F_{crit} = \frac{\pi^2 E I}{L_k^2}, \qquad I = \frac{\pi d^4}{64}$$

where $E$ is Young's modulus (about 210 GPa for steel), $I$ is the area moment of inertia of the rod, and $L_k$ is the effective buckling length, which depends on the mounting style (for example, a pinned-pinned arrangement uses $L_k = L$, and fixed-free uses $L_k = 2L$). A safety factor (commonly 3.5 to 5, depending on the standard) is applied. Because both the cylinder tube and the rod contribute to stiffness, manufacturers provide stroke-versus-force charts that account for it. Use those charts for the final selection.

#### Load Mounting and Side Loads

- Align the load line with the cylinder axis, since side loads damage rod bearings and seals.
- Use spherical bearings or rod-end couplers to compensate for misalignment.
- Use trunnion or clevis mounts on pivoting loads, with the pivot axis perpendicular to the swing plane.
- Support long horizontal rods to limit deflection.

#### Seals and Fluid Compatibility

| Seal Element | Function | Common Materials |
| --- | --- | --- |
| Piston seal | Separates chambers | PTFE-based compounds, polyurethane, NBR |
| Rod seal | Prevents external leakage | Polyurethane, PTFE, NBR |
| Wiper (scraper) | Keeps dirt out | Polyurethane, NBR |
| Guide (wear) ring | Carries side loads | Phenolic, bronze, PTFE composites |
| Static O-ring | Seals end caps | NBR, FKM |

Seal material selection depends on fluid type, temperature range, speed, and pressure. Phosphate esters, for example, require FKM or EPDM-type seals rather than NBR. Always verify compatibility with the manufacturer's chart.

---

### Hydraulic Motors

#### Motor Types

| Motor Type | Displacement | Characteristics | Typical Use |
| --- | --- | --- | --- |
| External gear | Fixed | Low cost, simple, higher speed, modest efficiency, tolerant of dirt | Fans, conveyors, small drives |
| Internal gear / gerotor (orbital) | Fixed | Low speed, high torque, compact | Auger drives, winches, mobile equipment |
| Vane | Fixed or variable | Smooth, moderate pressure | Machine tools, light industrial |
| Axial piston (swash plate or bent-axis) | Fixed or variable | High efficiency, high speed and pressure, wide control range | Industrial drives, mobile propulsion |
| Radial piston (including cam-lobe) | Fixed or variable | Very high torque at low speed, excellent start-up torque | Winches, wheel drives, plastic machinery |
| Rotary vane actuator (semi-rotary) | Limited angle | Compact, high torque oscillation | Valve actuators, indexers |

**High-speed low-torque** motors (gear, vane, axial piston) are commonly coupled through a gearbox. **Low-speed high-torque (LSHT)** motors (orbital, radial piston) can drive loads directly.

#### Motor Parameters

- **Displacement** $V_g$ (cm³/rev): fluid volume per revolution.
- **Maximum continuous and intermittent pressure.**
- **Speed range**, including minimum smooth speed (a lower limit due to leakage and torque ripple).
- **Starting torque** and **breakaway efficiency**.
- **Case drain** connection (for piston, vane, and many other motors), and the allowable case pressure.
- **Shaft load capability:** radial and axial loads on bearings.
- **Efficiency map** (volumetric, mechanical, and overall).

#### Motor Sizing Example

Select a hydraulic motor for a conveyor drive that requires 600 N·m at 120 rpm. System pressure is 200 bar (differential pressure available to the motor is approximately 180 bar after line and valve losses), and $\eta_{hm}=0.9$, $\eta_v=0.95$.

Required displacement from torque:

$$V_g = \frac{20\pi \cdot T}{p \cdot \eta_{hm}} = \frac{20\pi \times 600}{180 \times 0.9} \approx 232.7\ \text{cm}^3/\text{rev}$$

Select the next larger standard size, for example 250 cm³/rev.

Required flow:

$$Q = \frac{n \cdot V_g}{1000 \cdot \eta_v} = \frac{120 \times 250}{1000 \times 0.95} \approx 31.6\ \text{L/min}$$

Shaft power:

$$P_{shaft} = \frac{600 \times 120}{9550} \approx 7.5\ \text{kW}$$

Hydraulic input power:

$$P_{hyd} = \frac{180 \times 31.6}{600} \approx 9.5\ \text{kW}$$

**Output**

| Quantity | Value |
| --- | --- |
| Selected displacement | 250 cm³/rev (standard size) |
| Required flow | approx. 31.6 L/min |
| Shaft power | approx. 7.5 kW |
| Hydraulic input power | approx. 9.5 kW |

At 250 cm³/rev, the motor can generate slightly more than 600 N·m at the same pressure, so the working pressure for exactly 600 N·m would be about 170 bar.

#### Motor Control Circuits

| Circuit | Description | Application Notes |
| --- | --- | --- |
| Open-loop, directional valve | 4/3 valve reverses and stops the motor | Simple on/off or fixed speed |
| Flow-control (meter-in or meter-out) | Throttle or flow control valve sets speed | Inefficient but simple |
| Proportional valve | PLC analog output sets speed continuously | Smooth ramps, variable speed |
| Variable-displacement motor | Swash angle changes torque/speed trade-off | Constant-power drives |
| Variable-displacement pump with fixed motor (hydrostatic transmission) | Pump flow controls motor speed | Closed circuit, high efficiency |
| Closed-loop servo (valve or pump) | Feedback from tachometer or encoder | Precision speed or position |
| Motor with brake | Spring-applied, hydraulically released brake | Safe holding in the stopped state |

**Hydrostatic transmission** (closed circuit): a variable-displacement pump and a fixed or variable motor are directly connected in a loop. A charge pump keeps the low-pressure side pressurized, replenishes leakage, and provides cooling flow through a flushing valve.

---

### Load-Holding and Overrunning Loads

When a load tries to drive the actuator (vertical loads, braking of inertia, or negative loads), a spool valve alone cannot hold or control it because of internal spool leakage.

| Device | Function |
| --- | --- |
| Pilot-operated check valve (hydraulic lock) | Blocks flow from the actuator until pilot pressure opens it; holds loads with very low leakage |
| Counterbalance valve | Provides back pressure sized above the load-induced pressure, giving controlled lowering and preventing runaway |
| Brake valve (motor) | Dual-relief arrangement for motor deceleration and overrun control |
| Load-holding cartridge (mounted directly on the actuator) | Reduces the risk of load drop on hose burst |

**Safety:** Counterbalance and holding valves should be mounted directly on the cylinder port (or as close as possible) where a hose failure could otherwise drop the load. Counterbalance valves can cause instability or chatter in some circuits, so tuning is needed. [Inference] Performance varies with valve pilot ratio, load type, and downstream compliance.

```mermaid
flowchart LR
    P["Pressure line P"] --> DCV["4/3 directional valve"]
    T["Tank line T"] --> DCV
    DCV -->|"Port A"| CBV["Counterbalance valve"]
    DCV -->|"Port B"| CAP["Rod-side port"]
    CBV --> CYLCAP["Cylinder cap-side port"]
    CYL["Cylinder"] --- CYLCAP
    CYL --- CAP
    PLC["PLC outputs Y1 and Y2"] --> DCV
    POS["Position sensor"] --> PLCIN["PLC input"]
    PLCIN --> PLC
```

---

### Valve Control and PLC Interface

#### Directional Control Valve Types for Actuators

| Valve | Center Position | Effect on Actuator |
| --- | --- | --- |
| 4/3 closed center (all ports blocked) | Locks actuator, pump pressure builds | Needs unloading elsewhere |
| 4/3 open center (P to T) | Unloads pump, actuator free | Not load-holding |
| 4/3 tandem center (P to T, A and B blocked) | Unloads pump, locks actuator | Common in fixed-pump circuits |
| 4/3 float center (A, B to T, P blocked) | Actuator floats | Allows manual movement |
| 4/2 spring-return | Defaults to one end position | Simple fail-safe return |
| Proportional / servo valve | Continuous spool position | Speed and acceleration control |

#### Digital I/O (Directional Valve Control)

| Signal | Type | Device | Notes |
| --- | --- | --- | --- |
| Y1 extend solenoid | DO | 24 V DC valve coil | Mutual interlock with Y2 |
| Y2 retract solenoid | DO | 24 V DC valve coil | Never energize both together |
| S1 retracted end | DI | Proximity or reed switch | NC contact recommended for wire-break detection |
| S2 extended end | DI | Proximity or reed switch | Same as above |
| Pressure switch | DI | Pressure switch | Confirms clamp or hold pressure |

#### Analog I/O (Proportional Control)

| Signal | Type | Device | Notes |
| --- | --- | --- | --- |
| Valve command | AO | ±10 V or 4–20 mA to proportional valve amplifier | Enable signal also needed |
| Position feedback | AI / SSI / IO-Link / fieldbus | Magnetostrictive (analog, SSI, or IO-Link) | Resolution commonly down to micrometers |
| Pressure A and B | AI | 4–20 mA transmitters | Force estimation, load detection |
| Motor speed | HSC or AI | Encoder or tachometer | For speed loop |
| Valve spool position (LVDT) | AI | Internal sensor on valve | Diagnostics |

**Wire practice:** use a valve enable output, so a PLC fault or watchdog can drop the valve to a safe state. Proportional valve amplifiers usually have deadband compensation and ramp functions, and some provide an on-board controller with fieldbus connectivity.

---

### Structured Text Example: Two-Position Cylinder Sequencing

**Example**

The following function block extends and retracts a double-acting cylinder with a 4/2 solenoid valve (spring-centered or dual-solenoid style), with travel-time supervision and mutual interlock. Syntax details can vary between PLC vendors.

```pascal
TYPE E_CylState :
(
    CYL_RETRACTED := 0,
    CYL_EXTENDING := 1,
    CYL_EXTENDED  := 2,
    CYL_RETRACTING := 3,
    CYL_FAULT     := 4
);
END_TYPE

FUNCTION_BLOCK FB_Cylinder2Pos
VAR_INPUT
    xExtendCmd    : BOOL;   // request to extend
    xRetractCmd   : BOOL;   // request to retract
    xSensRetr     : BOOL;   // retracted limit (TRUE = at retracted position)
    xSensExt      : BOOL;   // extended limit (TRUE = at extended position)
    xHydraulicOK  : BOOL;   // HPU running and pressure OK
    xReset        : BOOL;
    tTravelTimeout: TIME := T#5S;
END_VAR

VAR_OUTPUT
    xValveExtend  : BOOL;   // solenoid Y1
    xValveRetract : BOOL;   // solenoid Y2
    eState        : E_CylState := CYL_RETRACTED;
    xFault        : BOOL;
    wFaultCode    : WORD;
END_VAR

VAR
    tonTravel     : TON;
    rtReset       : R_TRIG;
    xMoving       : BOOL;
END_VAR

rtReset(CLK := xReset);
xMoving := (eState = CYL_EXTENDING) OR (eState = CYL_RETRACTING);
tonTravel(IN := xMoving, PT := tTravelTimeout);

// Both end sensors active at the same time is physically impossible: sensor fault
IF xSensRetr AND xSensExt THEN
    wFaultCode := 16#0010;
    eState := CYL_FAULT;
END_IF;

// Loss of hydraulic permissive while moving
IF xMoving AND (NOT xHydraulicOK) THEN
    wFaultCode := 16#0020;
    eState := CYL_FAULT;
END_IF;

CASE eState OF
    CYL_RETRACTED:
        IF xExtendCmd AND (NOT xRetractCmd) AND xHydraulicOK THEN
            eState := CYL_EXTENDING;
        END_IF;

    CYL_EXTENDING:
        IF xSensExt THEN
            eState := CYL_EXTENDED;
        ELSIF tonTravel.Q THEN
            wFaultCode := 16#0001;   // extend travel timeout
            eState := CYL_FAULT;
        END_IF;

    CYL_EXTENDED:
        IF xRetractCmd AND (NOT xExtendCmd) AND xHydraulicOK THEN
            eState := CYL_RETRACTING;
        END_IF;

    CYL_RETRACTING:
        IF xSensRetr THEN
            eState := CYL_RETRACTED;
        ELSIF tonTravel.Q THEN
            wFaultCode := 16#0002;   // retract travel timeout
            eState := CYL_FAULT;
        END_IF;

    CYL_FAULT:
        IF rtReset.Q AND xHydraulicOK AND (NOT (xSensRetr AND xSensExt)) THEN
            wFaultCode := 16#0000;
            // Recover to the state consistent with the sensors; otherwise assume retracted and
            // require the operator to jog or home the actuator.
            IF xSensExt THEN
                eState := CYL_EXTENDED;
            ELSE
                eState := CYL_RETRACTED;
            END_IF;
        END_IF;
END_CASE;

// Outputs: mutual interlock by construction (single state variable)
xValveExtend  := (eState = CYL_EXTENDING);
xValveRetract := (eState = CYL_RETRACTING);
xFault        := (eState = CYL_FAULT);

END_FUNCTION_BLOCK
```

**Output** (typical normal cycle)

| Event | State | Y1 | Y2 |
| --- | --- | --- | --- |
| Power-up, cylinder retracted | CYL_RETRACTED | 0 | 0 |
| Extend request with HPU OK | CYL_EXTENDING | 1 | 0 |
| Extended sensor reached | CYL_EXTENDED | 0 | 0 |
| Retract request | CYL_RETRACTING | 0 | 1 |
| Retracted sensor reached | CYL_RETRACTED | 0 | 0 |
| Timeout (no sensor in 5 s) | CYL_FAULT | 0 | 0 |

For a spring-return single-solenoid valve, remove Y2 and rely on spring return. For a hydraulically locked or vertically loaded cylinder, add a pilot-operated check or counterbalance valve and consider that de-energizing the valve may not stop the load immediately.

---

### Proportional Position Control

For accurate positioning, the PLC runs a closed loop with a proportional or servo valve and a position transducer.

```mermaid
flowchart LR
    SP["Position setpoint"] --> SUM(("Sum"))
    FB["Position feedback"] --> SUM
    SUM --> CTRL["P or PID controller with feed-forward"]
    CTRL --> LIM["Limiter and ramp"]
    LIM --> AMP["Valve amplifier"]
    AMP --> VALVE["Proportional valve"]
    VALVE --> CYL["Cylinder and load"]
    CYL --> XDCR["Position transducer"]
    XDCR --> FB
```

**Why P control often dominates:** a cylinder with a valve is essentially an *integrator* (valve spool command produces velocity, and position is the integral of velocity). A proportional controller on position then gives a first-order response with a time constant of roughly $1/(K_p K_v)$, where $K_v$ is the open-loop velocity gain. Integral action is generally added only to eliminate residual steady-state error from valve null offset or leakage.

**Hydraulic natural frequency** (a limit on achievable loop bandwidth):

$$\omega_h = \sqrt{\frac{4 \beta A^2}{V_t\, m}}$$

where $\beta$ is the effective bulk modulus (Pa), $A$ is the piston area (m²), $V_t$ is the total trapped fluid volume (m³), and $m$ is the load mass (kg). Entrained air and flexible hoses reduce $\beta$ and thus $\omega_h$. A common rule of thumb is to keep the closed-loop bandwidth well below the hydraulic natural frequency (often below roughly one-third to one-half of it), though specific designs vary.

**Example**

$\beta = 1.4\times10^{9}$ Pa (effective), $A = 78.5\times10^{-4}$ m², $m = 500$ kg, and total trapped volume $V_t = 2\times78.5\times10^{-4}\times0.1 = 1.57\times10^{-3}$ m³ (cylinder at mid-stroke with 100 mm per chamber, hose volume ignored).

$$\omega_h = \sqrt{\frac{4 \times 1.4\times10^{9} \times (78.5\times10^{-4})^2}{1.57\times10^{-3}\times500}} = \sqrt{\frac{3.45\times10^{5}}{0.785}} \approx 663\ \text{rad/s}$$

The corresponding frequency is about $663/(2\pi)\approx 105$ Hz. This is [Inference] an idealized figure that typically falls in practice once hose compliance, air content, and valve dynamics are included.

**Practical PLC implementation notes**

- Update the control loop in a fast, fixed-interval task (for example 1 to 5 ms) rather than in the main cyclic scan, or use a motion/hydraulic control module.
- Use velocity and acceleration ramps on setpoints to reduce shock and pressure spikes.
- Add valve deadband compensation (jump function) and feed-forward from the velocity profile.
- Clamp the control output and implement anti-windup on the integrator.
- Use a position-sensor validity check (for example, signal range, rate of change, and plausibility versus commanded motion) and drop the valve enable if it fails.
- Differentiate between *pressure-controlled* motion (clamping, pressing) and *position-controlled* motion, and provide bumpless transfer between modes.

---

### Synchronizing Multiple Cylinders

Several cylinders driving a single load (for example, a platen) must stay in step to avoid binding.

| Method | Description | Accuracy | Notes |
| --- | --- | --- | --- |
| Mechanical linkage | Rigid rack-and-pinion or torsion shaft | High | Robust but adds mechanics |
| Flow dividers (spool or gear type) | Split flow proportionally | Moderate (typically a few percent) | Errors accumulate; needs periodic re-phasing |
| Series (master/slave) cylinders | Rod-side area of one equals cap-side area of next | Good initially | Leakage drift; needs make-up valves |
| Individual proportional valves with position feedback | PLC compares positions and corrects | High | Costlier; needs tuning |
| Servo-pump per cylinder | Speed-controlled pump per axis | High | Energy-efficient |

Common PLC strategies: master-slave (one axis follows the other with a coupling gain), or averaging control, which regulates the mean position and corrects the difference between axes. A maximum allowed skew should trigger a fault.

---

### Cylinder and Motor Speed Control Methods

| Method | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Meter-in | Flow control upstream of the actuator | Simple, good for resisting loads | Poor for overrunning loads; heat generation |
| Meter-out | Flow control on the exhaust side | Controls overrunning loads, stable | Back-pressure intensification in single-rod cylinders |
| Bleed-off | Part of the flow goes to tank | Efficient (pump only supplies load flow) | Speed varies with load |
| Pressure-compensated flow control | Constant flow regardless of load pressure | Consistent speed | Needs minimum pressure drop |
| Proportional valve | Electric command sets flow | Flexible, programmable | Requires analog control, higher cost |
| Variable pump or VFD pump | Pump flow sets speed | High efficiency | Slower response (depends on design) |

---

### Position and Speed Feedback

| Sensor | Principle | Typical Use |
| --- | --- | --- |
| Magnetostrictive transducer (internal) | Time-of-flight of a torsion pulse in a waveguide | Precise cylinder stroke measurement (analog, SSI, CANopen, IO-Link, and others) |
| Linear potentiometer or LVDT | Resistive or inductive | Moderate-accuracy position |
| Magnetic proximity or reed switch | Piston magnet detection | End-of-stroke or discrete positions |
| Incremental or absolute encoder | Optical or magnetic | Motor speed and angle, also cable/wire-draw sensors for cylinders |
| Pressure transmitters | Strain gauge or thin-film | Force estimation, pressure-controlled processes |
| Flow meters (gear, turbine) | Volumetric measurement | Verification of speed and leakage |

The PLC can estimate force with $F \approx (p_A A_A - p_B A_B)$ from two pressure transmitters. Friction and seal characteristics limit absolute accuracy, so load cells are more suitable when force measurement must be precise.

---

### Safety Considerations

- **Stored energy and trapped pressure:** actuators and lines can retain pressure after shutdown. Provide bleed-down valves, gauge indication, and lockout procedures before servicing.
- **Load drop on hose failure:** use cylinder-mounted load-holding (counterbalance or pilot check) valves for suspended loads and test them periodically. Mechanical supports (props) are required during maintenance beneath raised loads.
- **Unexpected motion on startup:** if the system powers up after a stop, residual or reconnected pressure may move an actuator. Configure valves and PLC startup logic to default to a safe state, and require an operator-initiated start.
- **Pinch and crush hazards:** apply guards, two-hand controls, light curtains, or safety-rated speed monitoring as determined by risk assessment. Safety functions should be implemented in safety-rated hardware or safety PLC logic, not standard logic alone (see ISO 13849-1 and ISO 4413).
- **Fluid injection and hot oil:** high-pressure leaks can inject fluid under the skin, a medical emergency. Do not check for leaks with hands.
- **Intensification:** verify rod-side pressure with a blocked cap side or vice versa; fit relief valves where it matters.
- **Thermal expansion:** trapped oil in a locked cylinder can build very high pressure when heated, so protect with a thermal relief valve.
- **Buckling and side loading:** verify the mechanical design of the rod, the mount, and the load guidance.

**Key Points**

- Always pair load-holding hardware with suitable PLC logic and independent safety measures.
- Never depend on a spool valve for long-term load holding.
- Check intensification, thermal expansion, and rod buckling during design.

---

### Commissioning Procedure

1. **Verify mechanical installation:** alignment, mounting torque, free movement of the load (cylinder disconnected from the load for an initial test if possible), guards, and mechanical stops.
2. **Check hydraulic connections:** port markings, hose routing and bend radii, fitting torque, and correct valve orientation.
3. **Bleed air:** cycle the actuator slowly at low pressure with bleed screws open (if fitted) until the fluid is free of air. Air causes spongy motion, erratic speed, and dieseling (seal damage from compressed air ignition).
4. **Set safety pressures first:** set relief valves, counterbalance valves, and sequence valves from the lowest to the highest, according to the manufacturer's procedure and using a reference gauge.
5. **Check sensors:** verify direction, polarity, scaling, end-of-stroke detection, and wire-break behavior.
6. **Verify PLC logic without load:** step through the sequence, verify interlocks, mutual exclusion of solenoids, timeouts, and fault reset.
7. **Tune cushions and speed:** adjust cushion needles, flow controls, and ramps to reduce shock at stroke ends.
8. **Tune closed-loop controllers (if any):** start with a low gain $K_p$, increase until the response is fast without overshoot or oscillation, then add feed-forward and, if necessary, integral action.
9. **Full-load test:** run at rated load and temperature, and record pressures, currents, cycle times, and temperature as a baseline.
10. **Document settings** and keep them with the machine records.

---

### Maintenance and Troubleshooting

| Symptom | Probable Causes | Checks |
| --- | --- | --- |
| Cylinder drifts under load | Internal piston seal leakage, spool valve leakage, thermal contraction, no load-holding valve | Isolate cylinder; pressure-test chambers; check pilot-operated check valve seating |
| Slow movement | Low pump flow, worn pump, partially closed flow control, high internal leakage, cold oil, air in system | Flow measurement, pump health, valve settings, temperature |
| Jerky or stick-slip motion | Air in system, low pressure, binding mechanics, worn seals, incorrect lubrication | Bleed, check alignment, check minimum pressure, inspect rod surface |
| External leakage at the rod | Worn or damaged rod seal, scored rod, side loading, contaminated wiper | Inspect rod for scratches and pitting; check alignment |
| Cylinder lacks force | Low relief setting, internal bypass, wrong pressure reaching actuator, friction | Pressure at ports, pump delivery, valve spool position |
| Motor runs slowly or stalls | Worn motor (high internal leakage), low flow, high case-drain flow, wrong displacement setting | Case-drain flow measurement, pump flow, supply pressure |
| Motor overheats | Excessive case drain, high load, poor cooling, restricted return | Temperature at case drain and inlet, cooler, back pressure |
| Pressure spikes at stroke end | Cushion misadjusted or missing, fast valve closing | Cushion setting, valve ramps, shock-damping accumulator |
| Noise or vibration | Cavitation (suction issues in motor circuits), loose mounting, air in oil | Check inlet pressure, fittings, mountings |
| Position sensor fault or noise | Wiring, shielding, magnet or rod problems, wrong scaling | Signal quality, grounding, sensor diagnostics |

**Routine maintenance**

- Inspect rods, seals, and wipers for scoring, leakage, and contamination.
- Check mounting bolts, pivots, and bearings for wear and looseness.
- Monitor case-drain flow on motors as a wear indicator (a rising trend signals internal wear).
- Keep fluid clean per the component's cleanliness requirements (ISO 4406) and replace filters on schedule.
- Check accumulator precharge (if used for shock or pulsation damping), with the system depressurized.
- Trend cycle times, pressures, and motor currents in the PLC or SCADA to anticipate failures.

---

### Common Design Mistakes

- Neglecting the **area ratio** and intensification effect of single-rod cylinders in blocked or meter-out circuits.
- Using only a spool valve to hold a vertical load.
- Ignoring rod buckling in long-stroke, high-compression applications.
- Allowing side loads from misalignment or long unsupported rods.
- Failing to install **make-up** (anti-cavitation) check valves on motor circuits, so inertia can drive the motor and cavitate the inlet when the supply stops.
- No case-drain line (or an undersized line) on motors that require one, exceeding allowable case pressure and damaging shaft seals.
- Running the closed-loop control in a slow, variable-time PLC task.
- Energizing opposing solenoids at the same time, or lacking travel timeouts.
- Not accounting for temperature-dependent oil viscosity when setting cushions and flow controls.
- Placing end-of-stroke sensors so close to the mechanical stop that they cannot be adjusted or the stroke cannot be verified.

---

**Conclusion**

Hydraulic cylinders and motors are the work-producing end of a hydraulic system. Cylinder force follows pressure times effective area, and speed follows flow divided by area. Motor torque follows pressure times displacement, and speed follows flow divided by displacement. Single-rod area asymmetry, intensification, regenerative connections, overrunning loads, and rod buckling must be handled in the design. Valves such as counterbalance, pilot-operated check, proportional, and servo valves determine how controllable and safe the motion is. The PLC contributes sequencing, interlocks, travel supervision, closed-loop control, diagnostics, and communication, while independent safety hardware and mechanical safeguards protect people and equipment from stored energy and unexpected motion.

**Related Topics**

- Hydraulic Directional, Pressure, and Flow Control Valves
- Counterbalance, Pilot-Operated Check, and Load-Holding Valves
- Proportional and Servo Valve Control
- Closed-Loop Position and Force Control (PID, Feed-Forward)
- Hydrostatic Transmissions and Closed-Circuit Drives
- Servo-Pump and Variable-Speed Pump Drives
- Magnetostrictive and Linear Position Transducers
- Cylinder Synchronization Techniques
- Rod Buckling and Mechanical Design of Cylinder Mounting
- Hydraulic Seals and Fluid Compatibility
- Hydraulic Safety Functions (ISO 4413, ISO 13849-1)
- Condition Monitoring and Predictive Maintenance for Hydraulic Actuators