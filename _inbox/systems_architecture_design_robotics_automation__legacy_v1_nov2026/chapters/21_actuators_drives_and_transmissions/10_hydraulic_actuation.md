## Hydraulic Actuation


Hydraulic actuation transmits power by pressurized, nearly incompressible fluid (usually mineral oil) acting on pistons, vanes, or gear elements. It offers the highest force and power density of any practical actuation technology, high stiffness, fast response, and inherent overload tolerance. In Systems Architecture & Design for Robotics & Automation, hydraulics is used for heavy-payload manipulators, construction and forestry machines, legged robots with high power demands, press and forming automation, flight-control and subsea systems, and test rigs. The trade-offs are infrastructure (pump, reservoir, filtration, cooling), leakage and contamination risk, noise, and lower energy efficiency than electric drives. This reference covers fluid power fundamentals, components, circuit architectures, servo-hydraulic control, electro-hydrostatic variants, sizing, and integration.

### 1. Fundamentals of Fluid Power

**Key Points**

- Pascal's law: pressure applied to a confined fluid is transmitted undiminished in all directions. A cylinder converts fluid pressure $P$ acting on piston area $A$ into force:

$$F = P\,A$$

- Hydraulic power is the product of pressure and volumetric flow:

$$P_{hyd} = \Delta p \cdot Q$$

With $\Delta p$ in Pa and $Q$ in m³/s, the result is in watts. In common units, $P_{kW} = \dfrac{p_{bar}\,Q_{L/min}}{600}$.

- Cylinder velocity follows from flow and area: $v = Q/A$. Force and speed trade off for a fixed power: $F\,v = \Delta p\,Q$.
- For a double-acting cylinder with bore area $A_p$ (cap side) and annulus area $A_a = A_p - A_{rod}$ (rod side), the extend and retract forces and speeds differ by the area ratio $\alpha = A_a/A_p$.
- Rotary hydraulic motors have displacement $D$ (m³/rad or cm³/rev). Ideal output torque and speed are:

$$\tau = D\,\Delta p, \qquad \omega = \frac{Q}{D}$$

- Real components have volumetric efficiency $\eta_v$ (leakage losses) and hydromechanical efficiency $\eta_{hm}$ (friction losses). For a motor, $\tau = \eta_{hm} D\,\Delta p$ and $\omega = \eta_v Q/D$. For a pump, $Q = \eta_v D\,\omega$ and $\tau_{in} = D\,\Delta p/\eta_{hm}$. Overall efficiency is $\eta = \eta_v\,\eta_{hm}$.
- Fluid compressibility is characterized by the bulk modulus $\beta$ (typically about $1.0$ to $1.7 \times 10^9$ Pa for mineral oil, but much lower if air is entrained or hoses are compliant, so the effective modulus $\beta_e$ is used in design). [Inference] Typical effective values in real circuits are often several times lower than the ideal value.
- Hydraulic stiffness of a cylinder chamber of volume $V$ and area $A$:

$$k_h = \frac{\beta_e A^2}{V}$$

The stiffness is lowest when the chamber is large (piston at mid-stroke for a symmetric case), and this sets the hydraulic natural frequency of the actuator.

**Comparison with Other Actuation Technologies (typical ranges; vary by design)**

| Property | Hydraulic | Electromechanical | Pneumatic |
| --- | --- | --- | --- |
| Force/power density | Very high | Moderate to high | Low to moderate |
| Operating pressure | 70 to 350 bar (higher in special systems) | N/A | 5 to 10 bar |
| Stiffness | Very high | High (transmission dependent) | Low (compressible) |
| Efficiency | Moderate (valve-controlled is lower) | High | Low |
| Controllability | Very good (servo valves) | Excellent | Limited |
| Infrastructure | Power unit, piping, filtration | Electrical supply | Compressed air |
| Leakage/contamination risk | Yes | No | Minor |
| Overload behavior | Relief valve limits force | Gearbox or motor damage | Compliant |

[Inference] Values are representative orders of magnitude and depend on vendor, system design, and operating conditions.

### 2. System Architecture and Components

```mermaid
flowchart LR
    M[Prime mover: electric motor or engine] --> P[Pump]
    R[Reservoir] --> P
    P --> F[Pressure filter]
    F --> ACC[Accumulator]
    F --> RV[Relief valve]
    F --> V[Directional / proportional / servo valve]
    V --> A[Actuator: cylinder or motor]
    A --> L[Load]
    V --> RF[Return filter]
    RF --> CL[Cooler]
    CL --> R
    RV --> R
    S[Sensors: pressure, position, temperature] --> C[Controller]
    C --> V
    A --- S
```

**Component Roles**

| Component | Function | Notes |
| --- | --- | --- |
| Hydraulic power unit (HPU) | Pump, motor, reservoir, filters, cooler, manifold | Central or distributed (on-board) |
| Pump | Converts mechanical power to flow | Gear, vane, axial piston, radial piston |
| Reservoir | Stores fluid, dissipates heat, allows air and contaminant separation | Sized relative to pump flow |
| Filtration | Controls particle contamination | Pressure, return, and offline kidney-loop filters |
| Accumulator | Stores energy, smooths pulsations, supplies peak flow | Bladder, piston, or diaphragm, gas-precharged |
| Relief valve | Limits maximum system pressure | Safety-critical |
| Control valves | Direct and meter flow | On/off, proportional, servo |
| Actuators | Convert fluid power to motion | Cylinders, rotary vane actuators, motors |
| Manifolds, hoses, tubing | Fluid distribution | Contribute to compliance and losses |
| Sensors | Pressure, position, flow, temperature, contamination | Needed for closed-loop control and diagnostics |

**Pumps**

| Pump Type | Pressure Capability | Characteristics |
| --- | --- | --- |
| External gear | Medium (up to ~250 bar) | Simple, cheap, fixed displacement, pulsating flow |
| Vane | Medium | Quiet, moderate efficiency |
| Axial piston | High (up to ~350 bar and above) | High efficiency, variable displacement available, widely used in robotics and mobile machines |
| Radial piston | Very high | High pressure, good low-speed behavior |

- Fixed-displacement pumps deliver flow proportional to speed and rely on relief valves or unloading to limit pressure, wasting energy when flow is not needed.
- Variable-displacement pumps (swashplate control) adjust flow to demand. Pressure-compensated and load-sensing variants reduce losses.
- Variable-speed pump drives (servo motor plus fixed pump) provide adjustable flow without throttling and are the basis of electro-hydrostatic systems.

**Actuators**

- Single-acting cylinders: hydraulic force in one direction, return by spring or load.
- Double-acting cylinders: hydraulic force both ways. Differential area means different force and speed per direction. Cushioning at stroke ends reduces impact.
- Rotary vane actuators: limited rotation (typically under 280 degrees), compact, used for joints.
- Hydraulic motors (gear, vane, axial piston, radial piston, orbital): continuous rotation, wide torque and speed range.
- Rodless and telescopic cylinders: for packaging constraints.

**Fluids**

- Mineral oil is standard. Fire-resistant fluids (water-glycol, phosphate ester) and biodegradable fluids (ester-based) are used where required.
- Viscosity and viscosity index set efficiency, leakage, and temperature range. Excessively high temperature accelerates oxidation and wear, and low temperature raises viscosity and pump cavitation risk.
- Contamination control is critical. Particle cleanliness is often specified per ISO 4406 codes, and servo valves typically need much cleaner fluid than simple directional valves. [Inference] Required cleanliness levels depend on the valve and pump manufacturer and must be taken from datasheets.

### 3. Hydraulic Circuits for Control

**Valve Types**

| Valve | Function | Use |
| --- | --- | --- |
| Directional (on/off, spool) | Routes flow to extend, retract, or hold | Simple automation, presses |
| Proportional valve | Flow or pressure proportional to current | General motion control with moderate bandwidth |
| Servo valve (flapper-nozzle or jet-pipe, spool) | High-bandwidth, high-accuracy flow control | Robotics, flight control, test rigs |
| Pressure relief / reducing | Limits or regulates pressure | Safety, force limiting |
| Check / pilot-operated check | Blocks reverse flow, holds load | Load holding, safety |
| Counterbalance valve | Controls overrunning loads and holds position | Vertical loads, cranes, manipulators |
| Flow control | Meters flow | Speed control |

**Control Strategies**

1. Valve-controlled (throttling) systems: a constant-pressure supply feeds a servo or proportional valve that meters flow to the actuator. Response is fast, but the pressure drop across the valve is dissipated as heat, so efficiency is limited (often below about 50% in typical operation, depending on load).
2. Pump-controlled (displacement-controlled) systems: a variable-displacement pump or variable-speed pump drives the actuator directly, so only the required flow and pressure are generated. Efficiency is higher, but dynamic response is limited by pump and drive dynamics.
3. Load-sensing circuits: the pump pressure follows the highest load pressure plus a margin, which reduces throttling loss in multi-actuator systems such as excavators.
4. Hybrid and energy-recovering circuits: accumulators and regenerative circuits capture energy from overrunning loads.

**Example: Four-Way Servo Valve Flow**

The flow through a servo valve with spool opening $x_v$ follows an orifice equation:

$$Q_L = C_d\,w\,x_v\sqrt{\frac{1}{\rho}\left(P_s - \text{sgn}(x_v)\,P_L\right)}$$

where $C_d$ is the discharge coefficient (about 0.6 to 0.7), $w$ is the valve port area gradient, $\rho$ is fluid density, $P_s$ is the supply pressure, $P_L = P_1 - P_2$ is the load pressure, and $Q_L$ is the load flow. Defining the valve flow gain $K_q = \partial Q_L/\partial x_v$ and the flow-pressure coefficient $K_c = -\partial Q_L/\partial P_L$ allows linearization about an operating point. Servo valves are often specified at a rated flow for a stated pressure drop (for example, 7 bar per land), and flow at other pressure drops scales with the square root of the pressure ratio.

### 4. Dynamic Modeling of a Valve-Controlled Cylinder

For a double-acting cylinder driven by a four-way servo valve and moving a mass $M$ with viscous damping $B$, define piston area $A$, total volume $V_t$ (both chambers, symmetric case), total leakage coefficient $C_{tl}$, and effective bulk modulus $\beta_e$. The linearized equations are:

$$Q_L = K_q x_v - K_c P_L$$



$$Q_L = A\,\dot{y} + C_{tl}\,P_L + \frac{V_t}{4\beta_e}\dot{P}_L$$



$$A\,P_L = M\,\ddot{y} + B\,\dot{y} + F_{ext}$$

where $y$ is the piston position and $F_{ext}$ is the external force. Combining them gives a third-order transfer function from valve displacement to piston position. For negligible damping and external force, with $K_{ce} = K_c + C_{tl}$:

$$\frac{Y(s)}{X_v(s)} = \frac{K_q/A}{s\left(\dfrac{s^2}{\omega_h^2} + \dfrac{2\zeta_h}{\omega_h}s + 1\right)}$$

with the hydraulic natural frequency and damping ratio:

$$\omega_h = \sqrt{\frac{4\beta_e A^2}{V_t M}}, \qquad \zeta_h = \frac{K_{ce}}{A}\sqrt{\frac{\beta_e M}{V_t}} + \frac{B}{4A}\sqrt{\frac{V_t}{\beta_e M}}$$

**Key Points**

- The plant is an integrator (velocity proportional to valve opening) multiplied by a lightly damped second-order resonance. The hydraulic natural frequency $\omega_h$ is the main limit to closed-loop bandwidth.
- Hydraulic damping $\zeta_h$ is usually low (often 0.1 to 0.3, though it varies widely), because valve leakage is small and the system is nearly lossless. This makes position loops prone to oscillation.
- A simple proportional position loop with gain $K_v$ (loop gain, in 1/s) is stable only if $K_v < 2\zeta_h\omega_h$. A practical guideline is to keep $K_v$ well below that, often one-third to one-half of $2\zeta_h\omega_h$. [Inference] This is a rule of thumb for the linearized model, and real systems may need lower gains due to valve dynamics, delays, and nonlinearities.
- Increasing chamber volume lowers $\omega_h$, so keep hoses short, mount valves close to cylinders, and minimize trapped volume. Entrained air and compliant hoses lower $\beta_e$ and $\omega_h$.
- Valve dynamics add additional lag, and servo valve bandwidth (commonly 50 to 300 Hz for high-performance valves, lower for proportional valves) should be about three to five times above $\omega_h$ for the simple model to hold.

**Example: Hydraulic Natural Frequency**

Given: piston area $A = 5 \times 10^{-4}$ m² (about 25 mm diameter), effective bulk modulus $\beta_e = 7 \times 10^8$ Pa, total volume $V_t = 1 \times 10^{-4}$ m³ (100 cm³), and moving mass $M = 50$ kg.

1. Numerator: $4\beta_e A^2 = 4 \times 7 \times 10^8 \times (5 \times 10^{-4})^2 = 4 \times 7 \times 10^8 \times 2.5 \times 10^{-7} = 700$.
2. Denominator: $V_t M = 10^{-4} \times 50 = 5 \times 10^{-3}$.
3. $\omega_h = \sqrt{700 / (5 \times 10^{-3})} = \sqrt{1.4 \times 10^5} \approx 374$ rad/s, so $f_h \approx 59.6$ Hz.

**Conclusion**: with this natural frequency, a position loop bandwidth of about 10 to 20 Hz is plausible. Using $\zeta_h = 0.2$, the stability bound is $K_v < 2(0.2)(374) \approx 150$ s⁻¹, so a loop gain of roughly 50 to 75 s⁻¹ would be a conservative starting point. These are illustrative values for a linear model and need validation by simulation and testing.

### 5. Servo-Hydraulic Control Techniques

**Key Points**

- Position control: cascaded loops with a valve spool-position inner loop (inside the servo valve electronics), then an outer position loop. Add velocity and acceleration feedforward, and valve-flow linearization to account for the square-root pressure dependence.
- Pressure or force control: using load pressure $P_L$ as a feedback signal, force $F = A P_L$ is estimated (neglecting friction and acceleration terms). Force control of a hydraulic actuator is harder than position control, because the actuator is a stiff velocity source against a stiff environment, and force loops are prone to instability on contact.
- Dynamic pressure feedback or acceleration feedback: increases the effective damping $\zeta_h$ by feeding back a high-pass filtered pressure signal, trading some static stiffness for stability.
- Nonlinearities to handle: valve deadband and overlap, asymmetric cylinder areas, supply pressure variation, friction (seal stiction and Stribeck effects), leakage, temperature-dependent viscosity, and varying bulk modulus.
- Advanced approaches: feedback linearization, backstepping, sliding-mode control, adaptive control, disturbance observers, and model predictive control. These address the nonlinear and uncertain dynamics. [Inference] Their benefits depend on model quality and implementation complexity, and many industrial systems still use cascaded PID with feedforward.
- Impedance control of hydraulic joints: used on legged and manipulator robots, typically as an outer loop wrapped around a force or pressure loop, with active damping.
- Sampling and latency: servo-hydraulic loops usually run at 1 to 5 kHz, and delays in sensing and communication reduce the usable bandwidth.

**Sensors**

| Measurement | Sensor | Use |
| --- | --- | --- |
| Position | LVDT, magnetostrictive, linear encoder, potentiometer | Cylinder stroke feedback |
| Joint angle | Rotary encoder, resolver | Rotary actuators |
| Pressure | Strain-gauge or piezoresistive transducer | Force estimation, load sensing, protection |
| Flow | Gear or turbine flow meter, differential pressure | Diagnostics, efficiency |
| Temperature | RTD, thermocouple | Viscosity compensation, thermal protection |
| Contamination | Particle counter | Condition monitoring |

### 6. Electro-Hydrostatic and Electro-Hydraulic Architectures

**Electro-Hydrostatic Actuator (EHA)**

An EHA integrates a variable-speed electric motor, a bidirectional (usually fixed-displacement) pump, a small reservoir or accumulator, and a cylinder in a closed circuit. Motor speed and direction set flow, so no throttling valve is needed.

```mermaid
flowchart LR
    CTRL[Controller] --> DRV[Motor drive]
    DRV --> MOT[Electric motor]
    MOT --> PMP[Bidirectional pump]
    PMP <--> CYL[Cylinder]
    ACC[Low-pressure accumulator] --- PMP
    CYL --> LOAD[Load]
    POS[Position sensor] --> CTRL
    CYL --- POS
    PRS[Pressure sensors] --> CTRL
    PMP --- PRS
```

**Key Points**

- Eliminates central HPU, long pipes, and throttling losses, and pressure/flow are generated locally on demand.
- Efficiency is higher than valve-controlled systems, because power is drawn only when moving or holding load, and some energy can be recovered by regeneration.
- Needs a compact pump and motor with good low-speed behavior, and thermal design is critical because there is little fluid volume to absorb heat.
- Used extensively in aerospace flight control, and increasingly in robotics, humanoid and legged platforms, and compact heavy-duty joints. [Inference] The pace of adoption in robotics varies and many systems remain specialized.

**Electro-Hydraulic Actuator (EHA with valve) and Integrated Servo-Hydraulic Actuators (ISA)**

- Integrated actuators combine a cylinder, servo valve, sensors, and electronics in a single unit, reducing plumbing and compliance and raising $\omega_h$.
- Many legged robots use integrated hydraulic actuator modules with manifold-mounted servo valves and embedded control boards.

**Comparison of Control Architectures**

| Architecture | Response | Efficiency | Complexity | Typical Use |
| --- | --- | --- | --- | --- |
| Valve-controlled with central HPU | Very fast | Low to moderate | Moderate | Test rigs, high-bandwidth robots |
| Load-sensing with proportional valves | Moderate | Moderate | Moderate | Mobile machines, excavators |
| Pump-controlled (variable displacement) | Moderate | Higher | Moderate | Presses, industrial systems |
| EHA (variable-speed pump) | Moderate to fast | High | Moderate to high | Aerospace, compact robots |
| Digital hydraulics (switching valves) | Moderate | High | High | Research, emerging robotics |

### 7. Sizing a Hydraulic Axis

**Procedure**

1. Define load profile: force, stroke, velocity, acceleration, and duty cycle.
2. Choose system pressure (for example 160 to 210 bar in industrial and robotic systems, higher for compact designs) considering component ratings and efficiency.
3. Size the cylinder area from peak force: $A = F_{max}/(P_s - \Delta p_{valve})$, where the valve pressure drop is typically one-third of the supply pressure for good controllability (a design heuristic that maximizes power transfer to the load).
4. Compute peak flow: $Q = A\,v_{max}$ (plus leakage and compressibility allowances).
5. Size the valve for flow at the available pressure drop, check bandwidth and resolution.
6. Size pump flow and prime mover from average and peak demand, including accumulator contribution.
7. Compute hydraulic natural frequency and check against the required bandwidth.
8. Evaluate heat generation and the cooling requirement.

**Example: Sizing a Cylinder and Pump for a Heavy Manipulator Joint**

Given: a linear hydraulic cylinder must deliver 20 kN at 0.25 m/s, with a supply pressure of 210 bar and a valve pressure drop of one-third of supply.

1. Pressure available at the load: $P_L = \tfrac{2}{3}(210) = 140$ bar $= 14 \times 10^6$ Pa.
2. Required piston area: $A = \dfrac{20{,}000}{14 \times 10^6} \approx 1.43 \times 10^{-3}$ m², which corresponds to a piston diameter of about 43 mm (a standard 50 mm bore is the next common size, giving more margin).
3. Using the 50 mm bore ($A = 1.96 \times 10^{-3}$ m²): flow at 0.25 m/s is $Q = 1.96 \times 10^{-3} \times 0.25 = 4.9 \times 10^{-4}$ m³/s $= 29.4$ L/min (add margin for leakage, typically 10 to 20%).
4. Hydraulic output power: $P_{out} = F\,v = 20{,}000 \times 0.25 = 5$ kW.
5. Pump input hydraulic power at supply pressure: $P_{pump} = P_s\,Q = 210 \times 10^5 \times 4.9 \times 10^{-4} \approx 10.3$ kW.
6. Heat dissipated in the valve and system at this operating point (hydraulic power difference): about $10.3 - 5 = 5.3$ kW, before pump and motor losses.

**Output**

A 50 mm bore cylinder, a pump delivering about 35 L/min at 210 bar, a prime mover rated above about 12 to 14 kW (accounting for pump efficiency), and a cooling system able to remove roughly 5 to 7 kW or more at sustained operation.

**Conclusion**: valve-controlled operation at this point is only about 49% efficient from hydraulic input to output, which explains why pump-controlled or load-sensing circuits are preferred for sustained high-duty applications. These calculations are idealized and ignore pump efficiency, hose losses, and transient behavior.

### 8. Hydraulic Actuation in Robotics

**Key Points**

- Power density: hydraulic joints deliver large torque and power from a small, lightweight actuator, but the HPU, hoses, fluid, and cooling add system mass. This is why hydraulics tends to win for large, high-power robots and lose for small and medium ones.
- Legged robots: hydraulic actuators permit fast, high-force motion for jumping and dynamic balancing, with integrated manifolds, custom servo valves, and on-board pumps. Pressure-based force control and impedance control are used for compliant contact.
- Heavy manipulators and demolition, forestry, and construction machines: load-sensing hydraulics and counterbalance valves are standard, with growing automation, teleoperation, and autonomy retrofits.
- Exoskeletons for heavy load carrying, subsea manipulators, and nuclear remote handling use hydraulics for power density and environmental robustness. Subsea systems often use pressure-compensated reservoirs.
- Force limiting and overload protection: relief valves and accumulators absorb shocks and cap the maximum force.
- Stiffness without electric holding power: closed valves and pilot-operated check valves hold position without energy, though internal leakage causes slow drift.

### 9. Safety, Reliability, and Maintenance

- Stored energy: accumulators and pressurized lines retain energy after shutdown, so provide safe depressurization procedures and lockout.
- High-pressure injection hazard: pinhole leaks can inject fluid through skin, so use shielding and inspection procedures that avoid hand contact with suspected leaks.
- Hose and fitting failure: use rated components, protect hoses from abrasion, and provide whip restraints at high pressure.
- Load holding: use pilot-operated check or counterbalance valves on vertical or overhung loads so that hose failure does not drop the load.
- Fire and environment: select fire-resistant or biodegradable fluids where required, and design leak containment.
- Thermal management: oil temperature typically should be kept within a manufacturer-specified window, with coolers, reservoir sizing, and thermal sensors.
- Contamination control: filtration, breathers, clean assembly, and fluid analysis are the dominant factors for component life.
- Condition monitoring: track pressure ripple, case-drain flow, filter differential pressure, temperature, and particle counts to predict failures.
- Compliance: functional safety (for example ISO 13849 and IEC 62061) and fluid power standards (for example ISO 4413 for hydraulic systems) apply, and specific requirements depend on application and jurisdiction. [Inference] Confirm the applicable standards for the target market and machine type.

### 10. Selection Workflow

```mermaid
flowchart TD
    A[Define force, speed, stroke, bandwidth, duty cycle] --> B{Peak force high and size/mass constrained?}
    B -->|No| C[Consider electromechanical or QDD actuation]
    B -->|Yes| D{Need high bandwidth precision control?}
    D -->|Yes| E[Servo valve with HPU or integrated servo actuator]
    D -->|No| F{Multiple actuators or mobile machine?}
    F -->|Yes| G[Load-sensing proportional valves]
    F -->|No| H{Local power and low plumbing needed?}
    H -->|Yes| I[EHA with variable-speed pump]
    H -->|No| J[Pump-controlled or on/off valve circuit]
    E --> K[Check omega_h, valve bandwidth, cooling]
    G --> K
    I --> K
    J --> K
    K --> L[Add safety: relief, check/counterbalance valves, filtration]
```

**Conclusion**: hydraulic actuation is the preferred technology when peak force, power density, stiffness, and overload robustness dominate, particularly for large robots and heavy machinery. The cost is system complexity, leakage and contamination management, and lower efficiency unless pump-controlled architectures are used.

### 11. Common Pitfalls

- Ignoring hydraulic compliance and entrained air, which reduce $\beta_e$ and the achievable bandwidth.
- Setting position loop gains above the stability limit $K_v < 2\zeta_h\omega_h$, causing oscillation.
- Undersizing filtration and cleanliness control, which leads to servo-valve sticking and rapid wear.
- Neglecting heat generation in throttling circuits, causing oil overheating and viscosity loss.
- Omitting counterbalance or pilot-operated check valves on vertical loads.
- Neglecting cylinder area asymmetry in controller design, giving different gains in each direction.
- Using long hoses between valve and actuator, lowering $\omega_h$.
- Misjudging pressure transients and water-hammer from fast valve closing.
- Underestimating leakage, which causes position drift under load and reduces efficiency.
- Behavior, ratings, and life estimates vary with manufacturer, fluid, temperature, contamination, and operating conditions, so confirm with datasheets and bench testing.

**Related Topics**

- Servo valve design and dynamics (flapper-nozzle, jet-pipe, spool)
- Accumulator sizing and pulsation damping
- Pump and motor efficiency maps and loss modeling
- Load-sensing and electro-hydraulic flow matching
- Digital hydraulics and switched-mode hydraulic converters
- Pneumatic actuation and servo-pneumatics
- Force and impedance control of hydraulic robots
- Fluid contamination control and condition monitoring
- Thermal modeling of hydraulic systems
- Functional safety for fluid power systems