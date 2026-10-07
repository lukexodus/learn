## Hydraulic Circuits and Accumulators for Tooling


### Overview and Scope

An **end-of-arm tool (EOAT)** is the end effector and its supporting hardware. Hydraulic EOATs are used where pneumatics cannot deliver the force density, stiffness, or controllability required: heavy-payload grippers, forging and foundry manipulators, press-line transfer tooling, clamping and fixturing, hydraulic expanding mandrels, and compact tool-mounted presses or riveting heads. Hydraulic oil is nearly incompressible, so a hydraulic actuator holds position under load, delivers high force from a small envelope, and permits fine speed control. The cost is added complexity: a power source, a fluid conditioning loop, rigid or high-pressure flexible conductors, leak management, and heat management.

A **hydraulic circuit** is the arrangement of pump, valves, actuators, conductors, and conditioning elements that converts input power into controlled force and motion. An **accumulator** is a pressure vessel that stores hydraulic energy, usually by compressing a gas, and returns it on demand. In tooling circuits, accumulators supply peak flow, hold clamping pressure without running the pump, absorb pressure pulsation and shock, compensate for thermal expansion and leakage in locked circuits, and provide emergency stroke capability on power loss.

**Key Points**

- Hydraulic force and speed follow $F = pA$ and $v = Q/A$. Pressure sets force, flow sets speed, and the product $pQ$ sets power.
- Throttling control converts surplus hydraulic power into heat, with $P_{heat} = \Delta p\,Q$. Compact tooling with limited cooling capacity needs a deliberate heat budget.
- Pressure-compensated or load-sensing pump control reduces heat compared with fixed-displacement pumps feeding a relief valve.
- A gas-charged accumulator stores energy in compressed nitrogen. Usable fluid volume depends on precharge pressure, minimum and maximum system pressure, and gas-process assumptions.
- Accumulator precharge must be set with the hydraulic side depressurized, using nitrogen only. Never charge with air or oxygen.
- A stored-energy device remains hazardous after the pump stops. Every accumulator needs a dependable means of safe discharge before service.
- Pressure ratings, burst factors, and surge behavior depend on component construction and fluid. Use manufacturer data and applicable codes for every selection.

### Fundamental Relationships

#### Force, Speed, and Power

For a cylinder with bore area $A$ and rod area $A_r$:

$$F_{extend} = p_1 A - p_2 (A - A_r) - F_{fric}$$



$$F_{retract} = p_1 (A - A_r) - p_2 A - F_{fric}$$



$$v = \frac{Q}{A_{eff}}, \qquad P_{hyd} = p\,Q$$

with $p_1$ the pressure on the driving side and $p_2$ the back-pressure on the return side.

For a hydraulic motor with displacement $D$ (volume per revolution) and speed $n$:

$$Q = D\,n, \qquad T = \frac{\Delta p\,D}{2\pi}\,\eta_m$$

**Example**

A clamp cylinder has 50 mm bore and 25 mm rod and operates at 100 bar on the cap side with the rod side at tank.

- $A = \frac{\pi}{4}(50)^2 = 1{,}963\ \text{mm}^2$
- $F_{extend} = 10\ \text{N/mm}^2 \times 1{,}963\ \text{mm}^2 = 19{,}635\ \text{N} \approx 19.6\ \text{kN}$
- Rod-side area: $1{,}963 - 491 = 1{,}472\ \text{mm}^2$
- $F_{retract} = 10 \times 1{,}472 = 14{,}720\ \text{N} \approx 14.7\ \text{kN}$

**Output**

Theoretical clamp force is about 19.6 kN on extension. Real force is lower by seal friction, back-pressure, and conductor losses, so use an efficiency of roughly 90–95% for first estimates [Inference: varies by seal type, speed, and cylinder quality].

#### Fluid Properties

| Property | Typical Value for Mineral Oil (ISO VG 46) | Relevance |
| --- | --- | --- |
| Density | About 870 kg/m³ | Pressure drop, surge calculation |
| Kinematic viscosity at 40 °C | About 46 mm²/s | Pressure drop, pump and valve performance |
| Bulk modulus (effective, with air and hose compliance) | Commonly about 0.7–1.4 GPa | Stiffness, natural frequency, accumulator behavior |
| Specific heat | About 1.9 kJ/(kg·K) | Temperature rise |
| Operating temperature | Commonly 30–60 °C steady state | Viscosity, seal life, oxidation |

Values are representative. Use the fluid datasheet.

#### Hydraulic Stiffness and Natural Frequency

Trapped fluid acts as a spring. For a cylinder chamber of volume $V$ and area $A$:

$$k_h = \frac{\beta\,A^2}{V}, \qquad f_n = \frac{1}{2\pi}\sqrt{\frac{k_h}{m}}$$

where $\beta$ is the effective bulk modulus and $m$ is the moving mass. Small trapped volume and large area give high stiffness. Long hoses and entrained air reduce effective $\beta$ and stiffness.

#### Heat Generation

Power not delivered as useful work becomes heat:

$$P_{loss} = \Delta p_{throttle}\,Q + P_{pump,\ loss} + P_{line,\ loss}$$

Steady oil temperature rise in a reservoir without cooling:

$$\dot T = \frac{P_{loss}}{m_{oil}\,c_{p}}$$

**Example**

A circuit dissipates 600 W into 20 L (about 17.4 kg) of oil with $c_p = 1.9\ \text{kJ/(kg·K)}$.

$$\dot T = \frac{600}{17.4 \times 1900} = 0.0181\ \text{K/s} \approx 65\ \text{K/h}$$

**Output**

Without heat rejection, oil temperature would rise roughly 65 K per hour. In practice, tank, line, and component surfaces reject part of this, and the equilibrium temperature depends on the thermal design. Add a cooler or reduce losses if the equilibrium temperature exceeds the fluid and seal limits.

### Power Sources for Tooling Circuits

| Source | Description | Typical Tooling Use | Notes |
| --- | --- | --- | --- |
| Central plant hydraulic supply | Large pump and reservoir, supplied through rigid piping and flexible dress-pack hose | Press-line transfer, heavy manipulators | Long lines raise pressure drop and compliance. Use accumulators near the tool. |
| Local power unit (HPU) on the robot or cell | Electric motor, pump, tank, valves | Self-contained clamping, riveting, compact presses | Mass, space, and cooling limit capacity. |
| Tool-mounted electro-hydraulic actuator | Integrated pump, motor, and cylinder | Compact force modules | No external hose. Limited stroke and duty. |
| Hand pump or intensifier | Manual or pneumatic-driven pressure generation | Static clamping, workholding | Pneumatic-over-hydraulic intensifiers convert low-pressure air to high-pressure oil for short strokes. |
| Accumulator-only (precharged, no pump) | Stored energy discharges on command | Emergency stroke, burst clamping | Needs recharge between cycles. |

#### Pump Types

| Pump Type | Typical Pressure Capability | Characteristics | Tooling Notes |
| --- | --- | --- | --- |
| External gear | Up to roughly 200–250 bar | Simple, robust, tolerant of contamination, fixed displacement, noisy | Common in small HPUs |
| Internal gear and gerotor | Moderate | Quieter, compact | Low-pressure auxiliary circuits |
| Vane (fixed or variable) | Up to roughly 175–210 bar | Quiet, variable-displacement versions available | Sensitive to contamination and viscosity |
| Axial piston (swashplate) | Up to 350 bar and above | High efficiency, variable displacement, pressure compensator or load-sensing control | High-performance tooling and central supplies |
| Radial piston | High | High pressure at low flow, high efficiency at low speed | Compact high-pressure clamping |
| Hand or pneumatic piston pump | Very high at very low flow | Intermittent duty | Workholding |

Pressure and speed limits vary widely by model and manufacturer.

#### Pump Flow and Drive Power

$$Q = D_p\,n\,\eta_v, \qquad P_{shaft} = \frac{p\,Q}{\eta_{tot}}, \qquad \eta_{tot} = \eta_v\,\eta_m$$

**Example**

A gear pump of 4 cm³/rev runs at 1,450 rpm with $\eta_v = 0.92$ and delivers at 120 bar with $\eta_{tot} = 0.82$.

- $Q = 4 \times 10^{-6} \times \frac{1450}{60} \times 0.92 = 8.89\times10^{-5}\ \text{m}^3/\text{s} \approx 5.3\ \text{L/min}$
- $P_{hyd} = 120\times10^5 \times 8.89\times10^{-5} = 1{,}067\ \text{W}$
- $P_{shaft} = \frac{1{,}067}{0.82} = 1{,}301\ \text{W} \approx 1.3\ \text{kW}$

**Output**

The pump delivers about 5.3 L/min and needs roughly 1.3 kW of shaft power at 120 bar. Select the motor with margin above this figure.

### Core Hydraulic Circuit Elements

#### Directional Control Valves

| Valve | Function | Tooling Use |
| --- | --- | --- |
| 2/2 | On/off flow path | Isolation, accumulator charge and discharge |
| 3/2 | Pressurize or vent one port | Single-acting cylinders |
| 4/2 | Two positions, four ports | Double-acting cylinder, two states |
| 4/3 | Three positions with a center condition | Double-acting cylinder with a hold or vent state |
| Poppet (cartridge) | Low leakage, fast, good load holding | Clamps that must hold without drift |
| Spool | Some internal leakage by design | General use. Not a reliable long-term load holder |
| Proportional | Flow or pressure proportional to current | Controlled speed and force |
| Servo | High-bandwidth closed-loop control | Force or position control |

Common 4/3 center conditions:

| Center | Behavior | Notes |
| --- | --- | --- |
| Closed (all ports blocked) | Locks actuator and keeps pump on relief | Heat generation if the pump runs against relief |
| Open (all ports to tank) | Unloads the pump, actuator floats | No hold |
| Tandem (P to T, A and B blocked) | Unloads pump, locks actuator | Common for clamps. Spool leakage allows slow drift |
| Float (A and B to T, P blocked) | Actuator free | Manual positioning |

#### Pressure Control Valves

| Valve | Function | Notes |
| --- | --- | --- |
| Relief valve | Limits maximum system pressure by venting to tank | Direct-acting for small flow, pilot-operated for larger flow and tighter regulation |
| Pressure-reducing valve | Holds a lower pressure in a branch | Normally open, needs a drain path in most designs |
| Sequence valve | Opens a second circuit once a set pressure is reached | Clamp-then-operate sequences |
| Counterbalance valve | Holds a suspended or overrunning load and permits controlled lowering | Combines check function and pilot-operated relief |
| Unloading valve | Dumps pump flow to tank at low pressure once a setpoint is reached | Used with accumulator charging |
| Brake valve | Controls motor deceleration | Mobile and swing drives |

#### Flow Control Valves

| Valve | Behavior |
| --- | --- |
| Fixed orifice | Flow depends on pressure drop: $Q = C_d A_o\sqrt{2\Delta p/\rho}$ |
| Needle valve | Adjustable orifice, load dependent |
| Pressure-compensated flow control | Holds nearly constant $\Delta p$ across the orifice, so flow is nearly independent of load. Needs a minimum differential pressure, commonly several bar, per manufacturer |
| Priority flow divider | Gives priority flow to a primary circuit and passes excess |
| Proportional flow valve | Electrically commanded flow |

#### Check Valves

| Type | Use |
| --- | --- |
| Simple check | One-way flow, prevents accumulator back-flow into the pump |
| Pilot-operated check | Blocks flow until pilot pressure opens it. Holds clamp pressure and releases on command |
| Dual pilot-operated check (hydraulic lock) | Locks a cylinder in both directions |
| Cartridge poppet check | Very low leakage in clamping |

Pilot-operated checks hold load with minimal leakage but can be affected by thermal pressure rise (see locked-circuit behavior below). Pilot ratio and venting behavior must match the cylinder area ratio.

#### Reservoir and Conditioning

- **Reservoir sizing.** A common guideline sets reservoir volume at about 2–4 times pump flow per minute for mobile or compact systems with limited tank space, and up to 3–5 times for industrial systems [Inference: guideline varies by source and duty]. Small tooling HPUs often use less, and rely on cooling.
- **Filtration.** Pressure filters protect servo and proportional valves, return filters catch wear debris, and breather filters keep out airborne dirt. Target cleanliness is expressed in ISO 4406 codes (for example, 18/16/13), set by the most sensitive component.
- **Cooling.** Air-cooled or water-cooled heat exchangers keep oil temperature within limits.
- **Heating.** Cold starts increase viscosity sharply. Tank heaters or warm-up circuits protect pumps.
- **Level and temperature sensing** with alarms and interlocks.

### Hydraulic Circuits for Tooling

#### Basic Single-Acting Clamp Circuit

A 3/2 solenoid valve pressurizes one cylinder chamber and a spring or external load retracts. Used for simple clamps and pins.

- Add a relief valve if pump flow could deadhead.
- Add a pressure gauge port for commissioning.
- A check valve between the valve and cylinder (hydraulic lock) holds clamp force on power loss.

#### Double-Acting Cylinder with Tandem-Center 4/3 Valve

The valve centers to a state where pump flow unloads to tank at low pressure and both cylinder ports are blocked.

- Energy efficient during holds, since the pump is unloaded.
- Spool leakage lets the cylinder drift slowly. For true holding add pilot-operated checks or poppet valves.

#### Regenerative Circuit

During extension, rod-side oil is routed to join the cap-side supply flow, so the cylinder extends faster at reduced force.

$$v_{regen} = \frac{Q_p}{A_r}, \qquad F_{regen} = p\,A_r$$

where $A_r$ is the rod area. Extension speed rises because the effective area equals the rod area, and force falls by the same ratio.

**Example**

A 50 mm bore, 25 mm rod cylinder fed 10 L/min at 100 bar.

- Normal extension: $A = 1{,}963\ \text{mm}^2$, $v = \frac{10 \times 10^{6}/60}{1{,}963} = 84.9\ \text{mm/s}$, $F = 19.6\ \text{kN}$
- Regenerative extension: $A_r = 491\ \text{mm}^2$, $v = \frac{10 \times 10^{6}/60}{491} = 339.5\ \text{mm/s}$, $F = 4.9\ \text{kN}$

**Output**

Regeneration quadruples speed in this 2:1 rod-to-bore diameter case, with force falling to a quarter. Use it for fast approach strokes, then switch to normal mode for clamping force.

#### Pressure-Reduced Branch (Dual-Pressure Clamping)

A pressure-reducing valve in a branch gives a lower clamp pressure than the main circuit.

- Used for delicate workpieces and for multi-station clamping at different forces.
- The valve needs a drain, and the downstream pressure can creep above the setting if load or thermal pressure rise pushes pressure back into the valve (behavior depends on valve design).
- A relief valve in the branch protects against creep.

#### Sequence Clamp-Then-Operate Circuit

A sequence valve holds the second function (such as a punch, rivet, or process cylinder) until the clamp cylinder reaches a set pressure.

- Confirms the clamp has been established.
- The sequence valve setting must sit above the clamp's travel pressure and below clamp working pressure.
- A pressure switch can add electrical confirmation.

#### Counterbalance Circuit for Vertical or Overrunning Loads

A counterbalance valve in the cylinder return line blocks flow until the pilot pressure from the opposite port opens it, so a suspended load cannot run away.

- Set the valve at roughly 1.3 times the maximum load-induced pressure as a starting guideline [Inference: manufacturers publish setting guidance, which governs].
- Use with meter-in control of the driving side for stability.

#### Pneumatic-Over-Hydraulic Circuit

Compressed air drives an intensifier or air-over-oil tank that supplies oil to the cylinder. Used for smooth speed control and stiff holding with a simple air supply.

- The intensifier ratio sets output pressure: $p_{oil} = p_{air}\,\frac{A_{air}}{A_{oil}}$.
- Speed is controlled with hydraulic flow controls, giving smoother motion than pneumatic control alone.
- Trapped air in the oil reduces stiffness, so bleed the circuit.

**Example**

An intensifier has an air piston area of 3,200 mm² and an oil piston area of 200 mm², with 6 bar(g) air.

$$p_{oil} = 6 \times \frac{3200}{200} = 96\ \text{bar}$$

**Output**

Oil pressure is about 96 bar theoretical, less friction. The oil volume delivered per stroke is smaller than the air volume in proportion to the area ratio, so intensifier stroke limits cylinder travel.

#### Locked-Circuit Thermal Pressure Rise

Oil trapped between a closed valve and a cylinder expands when heated. Because oil is nearly incompressible, pressure can rise sharply:

$$\Delta p \approx \frac{\beta\,\alpha_v\,\Delta T}{1 + \dfrac{\beta\,\Delta V_{cont}}{V}}$$

where $\alpha_v$ is the volumetric thermal expansion coefficient (about $7\times10^{-4}\ \text{K}^{-1}$ for mineral oil), $\Delta T$ is the temperature rise, and the denominator accounts for container expansion. Ignoring container compliance gives an upper bound:

$$\Delta p_{max} \approx \beta\,\alpha_v\,\Delta T$$

**Example**

Taking $\beta = 1.4\ \text{GPa}$, $\alpha_v = 7\times10^{-4}\ \text{K}^{-1}$, and $\Delta T = 10\ \text{K}$:

$$\Delta p_{max} \approx 1.4\times10^{9} \times 7\times10^{-4} \times 10 = 9.8\times10^{6}\ \text{Pa} \approx 98\ \text{bar}$$

**Output**

A 10 K temperature rise in a rigid, fully locked circuit could raise pressure by up to roughly 98 bar. Real rise is lower because of hose and seal compliance and trapped gas. Protect locked circuits with a thermal relief valve or an accumulator that absorbs the expansion.

### Accumulators

#### Types

| Type | Construction | Characteristics | Typical Use |
| --- | --- | --- | --- |
| Bladder | Elastomer bladder holding nitrogen inside a steel shell, oil outside | Fast response, compact, wide size range | General tooling, pulsation damping |
| Piston | Free piston separates gas and oil in a cylinder | High pressure, large volume, tolerates wide ratios, seal friction slows response | Large energy storage |
| Diaphragm | Elastomer diaphragm in a welded or forged shell | Very compact, small volumes, fast response | Pulsation damping, thermal expansion compensation, small tools |
| Metal bellows | Welded metal bellows separates gas and fluid | Hermetic, wide temperature, high cost | Aggressive fluids, extreme temperatures |
| Spring-loaded | Piston compressed by a spring | Low pressure, little energy | Limited use |
| Weight-loaded | Weight on piston | Constant pressure, very large and heavy | Not used in tooling |

Pressure ratings, minimum gas volume, and maximum pressure ratio (commonly limited to about 4:1 for bladder types, higher for piston types) depend on the manufacturer.

#### Gas Law and Precharge

Operation follows the polytropic gas relation, with absolute pressures:

$$p_0 V_0^{\,n} = p_1 V_1^{\,n} = p_2 V_2^{\,n}$$

where:

- $p_0$ is the **precharge pressure** (absolute), with gas volume $V_0$ equal to the nominal accumulator volume
- $p_1$ is the **minimum working pressure** (absolute), with gas volume $V_1$
- $p_2$ is the **maximum working pressure** (absolute), with gas volume $V_2$
- $n$ is the polytropic exponent

The fluid volume delivered between $p_2$ and $p_1$ is:

$$\Delta V = V_1 - V_2$$

**Polytropic exponent.**

| Process | $n$ | When |
| --- | --- | --- |
| Isothermal | 1.0 | Slow charge or discharge (minutes), for example thermal expansion compensation and leakage makeup |
| Adiabatic | About 1.4 for nitrogen | Fast discharge (seconds or less), for example emergency stroke and shock absorption |
| Intermediate | Between 1.0 and 1.4 | Typical practice uses a value in this range, with manufacturer sizing tools |

Using $n = 1.4$ for fast discharge is conservative for delivered volume if energy is taken out quickly, and $n = 1.0$ is used for slow discharge. Where charge and discharge speeds differ, use conditions matching the discharge.

**Precharge guidance.**

| Application | Typical Precharge Setting |
| --- | --- |
| Energy storage and fluid delivery | About 90% of minimum working pressure ($p_0 \approx 0.9\,p_1$) |
| Pulsation damping | About 60–80% of mean working pressure |
| Shock absorption | About 60–90% of operating pressure (manufacturers publish refined guidance) |

The precharge must always sit below the minimum working pressure, otherwise the bladder or piston sits against the oil port and the accumulator provides no stored volume. Precharge is set with the oil side depressurized, and the precharge value changes with temperature, so correct for the temperature at which it is set.

**Temperature correction.**

$$p_{0,T2} = p_{0,T1}\,\frac{T_2}{T_1}\quad\text{(absolute pressures and absolute temperatures)}$$

**Example**

A bladder accumulator is charged to 90 bar(g) at 20 °C but operates with gas at 50 °C.

- $T_1 = 293$ K, $T_2 = 323$ K, $p_{0,T1} = 91.0$ bar(a)
- $p_{0,T2} = 91.0 \times \frac{323}{293} = 100.3$ bar(a) $\approx 99.3$ bar(g)

**Output**

Precharge pressure rises by about 9 bar at 50 °C. If this exceeds the minimum working pressure, the accumulator loses stored volume at high temperature, so set the precharge with the operating temperature in mind.

#### Sizing for Energy Delivery

Required nominal volume $V_0$ for a required fluid volume $\Delta V$ with $p_0 < p_1 < p_2$ (absolute):

$$V_0 = \frac{\Delta V}{\left(\dfrac{p_0}{p_1}\right)^{1/n} - \left(\dfrac{p_0}{p_2}\right)^{1/n}}$$

**Example (burst clamping with adiabatic discharge)**

A tool needs 0.40 L of oil delivered in 0.5 s as the pump pressure falls from 160 bar(g) to 130 bar(g). Use $n = 1.4$, atmospheric pressure of 1.013 bar, and a precharge set at 90% of $p_1$.

- $p_2 = 161.0$ bar(a), $p_1 = 131.0$ bar(a), $p_0 = 0.9 \times 131.0 = 117.9$ bar(a)
- $\frac{1}{n} = 0.7143$
- $\left(\frac{p_0}{p_1}\right)^{0.7143} = (0.900)^{0.7143} = 0.9275$
- $\left(\frac{p_0}{p_2}\right)^{0.7143} = (0.7323)^{0.7143} = 0.8000$
- Denominator: $0.9275 - 0.8000 = 0.1275$
- $V_0 = \frac{0.40}{0.1275} = 3.14\ \text{L}$

**Output**

A nominal accumulator of about 3.1 L is the minimum. Select the next standard size, typically 4 L, and confirm pressure ratio $p_2/p_0 = 1.37$ is within the manufacturer's maximum. Check the sizing against manufacturer software.

**Example (slow makeup, isothermal)**

The same volumes with $n = 1.0$:

$$V_0 = \frac{0.40}{0.900 - 0.7323} = \frac{0.40}{0.1677} = 2.39\ \text{L}$$

**Output**

An isothermal assumption gives a smaller accumulator (about 2.4 L), because there is no thermal loss during slow discharge. Using the wrong process assumption for fast discharge undersizes the accumulator.

#### Sizing for Leakage Makeup and Holding

For a clamp that must hold pressure within a band for a duration $t_h$ while the circuit leaks at flow $Q_{leak}$ (taking pump off):

$$\Delta V = Q_{leak}\,t_h$$

Insert $\Delta V$ in the sizing relation above, with $p_2$ the pump cutoff pressure and $p_1$ the lowest acceptable clamp pressure.

**Example**

A clamp circuit leaks 2 cm³/min, must hold between 100 bar(g) and 90 bar(g) for 30 min.

- $\Delta V = 2 \times 30 = 60\ \text{cm}^3 = 0.060\ \text{L}$
- $p_2 = 101.0$ bar(a), $p_1 = 91.0$ bar(a), $p_0 = 0.9 \times 91.0 = 81.9$ bar(a), $n = 1.0$
- $V_0 = \frac{0.060}{0.9 - 0.8109} = \frac{0.060}{0.0891} = 0.67\ \text{L}$

**Output**

An accumulator of about 0.7 L or larger covers the leakage over 30 minutes, allowing the pump to stop. Include thermal pressure drift in the clamp, since cooling oil loses pressure.

#### Sizing for Pulsation Damping

A pump with $z$ pistons or gear teeth at shaft speed $n_s$ produces flow ripple at frequency:

$$f_p = z\,n_s$$

A first-order estimate of accumulator volume for a ripple damping target uses the volume of oil displaced per pulse (manufacturer sizing relations are more refined):

$$V_0 \approx \frac{\Delta V_{pulse}\,}{\delta}\,\frac{p_{mean}}{p_{mean}-\ldots}$$

[Unverified: closed-form expression varies by source. Use the accumulator or pulsation-damper manufacturer's sizing method for ripple targets.]

Place the damper close to the pump outlet or the source of pulsation. A damper with a restrictive connection loses effectiveness.

#### Sizing for Shock and Surge Absorption

Fast valve closure produces a pressure surge (Joukowsky relation):

$$\Delta p = \rho\,a\,\Delta v$$

where $a$ is the pressure-wave speed in the line. An accumulator close to the valve and sized for the kinetic energy of the oil column absorbs part of the surge. Use manufacturer sizing for the detailed calculation, since line length, closure time, and hose compliance determine the result.

**Example**

Oil at $\rho = 870\ \text{kg/m}^3$ and $a \approx 1{,}000\ \text{m/s}$ (flexible hose, assumed) stops from $4\ \text{m/s}$:

$$\Delta p = 870 \times 1000 \times 4 = 3.48\times10^{6}\ \text{Pa} \approx 35\ \text{bar}$$

**Output**

The surge is roughly 35 bar above steady pressure under these assumptions. Rigid steel tube with $a \approx 1{,}300\ \text{m/s}$ gives a higher figure. Actual peaks depend on valve closing time relative to $2L/a$.

#### Stored Energy

The energy available from an accumulator is the gas work between $p_1$ and $p_2$. For an isothermal process:

$$E_{iso} = p_0 V_0 \ln\frac{p_2}{p_0} - (p_2 - p_0)\,V_2\ \ \text{(shown for the general form; use the sizing tool for exact values)}$$

[Inference: the net deliverable energy depends on discharge pressure profile and process assumption.] A simple bound on energy delivered into the load is $E \approx \bar p\,\Delta V$, with $\bar p$ the mean pressure during discharge.

**Example**

For the 0.40 L delivered between 160 and 130 bar(g), $\bar p \approx 145$ bar:

$$E \approx 145\times10^{5} \times 0.40\times10^{-3} = 5{,}800\ \text{J}$$

**Output**

About 5.8 kJ is delivered. This is the energy available to move load against the system pressure, and it is also the energy that must be safely discharged before service.

### Accumulator Circuit Architecture

#### Accumulator Safety Block

A recommended arrangement places the accumulator on a manifold block that provides:

1. **Isolation (shutoff) valve** between the accumulator and the system.
2. **Discharge (bleed) valve** to tank, so stored energy can be released safely. Manually operated, or solenoid-operated with a failure-safe default.
3. **Pressure relief valve** protecting the accumulator and circuit.
4. **Pressure gauge or transducer** for hydraulic-side pressure.
5. **Check valve** to prevent back-flow to the pump when system pressure falls.

Safe-discharge capability should not depend solely on electrical power. Ratings of the block and shell follow the pressure equipment code that applies in the region of use (for example, the Pressure Equipment Directive in Europe, ASME code in the US). Verify requirements before specifying.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 340" width="860" height="340" role="img" aria-labelledby="svgH1">
<title id="svgH1">Accumulator-Assisted Clamp Circuit (svg_diagram)</title>
<rect x="0" y="0" width="860" height="340" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Accumulator-Assisted Clamp Circuit (svg_diagram)</text>
<rect x="15" y="70" width="95" height="56" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="62" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Tank +</text>
<text x="62" y="111" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">filter</text>
<rect x="130" y="70" width="95" height="56" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="177" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Pump +</text>
<text x="177" y="111" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">motor</text>
<rect x="245" y="70" width="95" height="56" rx="6" fill="#fdecea" stroke="#b03a2e" stroke-width="2" />
<text x="292" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Relief +</text>
<text x="292" y="111" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">check</text>
<rect x="360" y="70" width="95" height="56" rx="6" fill="#fff7e0" stroke="#9a6b00" stroke-width="2" />
<text x="407" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Isolation +</text>
<text x="407" y="111" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">bleed block</text>
<rect x="475" y="70" width="95" height="56" rx="6" fill="#fff7e0" stroke="#9a6b00" stroke-width="2" />
<text x="522" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Directional</text>
<text x="522" y="111" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">valve</text>
<rect x="590" y="70" width="95" height="56" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="637" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Pilot check</text>
<text x="637" y="111" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">(lock)</text>
<rect x="705" y="70" width="95" height="56" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="752" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Clamp</text>
<text x="752" y="111" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">cylinder</text>
<line x1="110" y1="98" x2="128" y2="98" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ah)" />
<line x1="225" y1="98" x2="243" y2="98" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ah)" />
<line x1="340" y1="98" x2="358" y2="98" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ah)" />
<line x1="455" y1="98" x2="473" y2="98" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ah)" />
<line x1="570" y1="98" x2="588" y2="98" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ah)" />
<line x1="685" y1="98" x2="703" y2="98" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ah)" />
<rect x="360" y="180" width="95" height="56" rx="6" fill="#fff7e0" stroke="#9a6b00" stroke-width="2" />
<text x="407" y="204" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Accumulator</text>
<text x="407" y="221" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">(N2 precharge)</text>
<line x1="407" y1="126" x2="407" y2="178" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ah)" />
<text x="177" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Charges the circuit</text>
<text x="292" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Limits pressure</text>
<text x="522" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Directs flow</text>
<text x="637" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Holds clamp</text>
<text x="407" y="256" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Peak flow, hold, makeup</text>
<text x="430" y="300" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Bleed valve discharges stored energy to tank before service.</text>
</svg>

#### Accumulator Charging Circuits

| Method | Description | Notes |
| --- | --- | --- |
| Direct pump charge | Pump feeds accumulator and load in parallel through a check valve | Pump runs against system pressure whenever the accumulator is below setpoint |
| Unloading-valve charge | The pump unloads to tank at low pressure once the accumulator reaches cut-out pressure, and reloads at cut-in | Saves energy during holds. Hysteresis band sets the pressure swing. |
| Pressure-compensated pump | Pump displacement falls to near zero at the setpoint | Low heat and low power during holds |
| Pressure switch and motor stop | Motor stops at cut-out, restarts at cut-in | Simple. Limited by motor start frequency |
| Intensifier or hand pump charge | Intermittent charge | Workholding and emergency stroke reservoirs |

**Cut-in and cut-out set points.** Set cut-out at or below the relief valve setting with margin (a typical practice sets relief 10% or more above the maximum working pressure). Set cut-in at or above the minimum pressure the load needs. The accumulator is sized from the cut-in and cut-out values.

### Tooling Applications of Accumulators

| Application | Role of Accumulator | Key Design Point |
| --- | --- | --- |
| Burst clamp or fast stroke | Supplies peak flow so a small pump serves a high-flow short event | Size for discharge with the adiabatic exponent |
| Hold without pump | Maintains clamp pressure while the pump is stopped or unloaded | Size for leak rate and thermal drift |
| Emergency stroke (fail-safe release or fail-safe clamp) | Retains energy to move the tool to a safe state on power loss | Needs a loss-of-power valve state and a verified stored volume. Verify against the risk assessment |
| Thermal expansion compensation | Absorbs oil expansion in locked circuits | Small diaphragm unit near the cylinder |
| Pulsation damping | Reduces pump ripple that causes noise and component fatigue | Mount near the pump outlet |
| Shock absorption | Absorbs surge from fast valve closure or sudden load change | Mount near the source of the surge |
| Press-line transfer gripper | Supplies burst flow at the end of a long feed hose | Place near the gripper to avoid line losses |
| Compliance in clamping | Gives pressure stability as parts and fixtures deform | Gas spring effect gives a softer pressure change per volume |

#### Effect of Accumulator Location

- **Near the actuator** supplies peak flow without line losses and reduces surge reaching the pump.
- **Near the pump** damps pulsation and reduces ripple travelling along the supply.
- **On a robot arm** adds mass and inertia. Include it in the payload budget, and consider a small diaphragm unit for tool-mounted compensation.

### Conductors and Fittings in Hydraulic Tooling

Hydraulic tubes, hoses, and fittings are sized from velocity and pressure drop. The common velocity guidance is about 3–6 m/s on pressure lines, 2–4 m/s on return lines, and 0.5–1.5 m/s on suction lines [Inference: guidance varies by source].

$$d_{mm} \approx 4.61\sqrt{\frac{Q_{L/min}}{v_{m/s}}}$$

**Example**

A clamp circuit passes 8 L/min on its pressure line with a 4 m/s target.

$$d \approx 4.61\sqrt{\frac{8}{4}} = 6.52\ \text{mm}$$

**Output**

An ID of about 6.5 mm is required. A -4 hose (6.4 mm) is marginal, and a -5 hose (7.9 mm) gives a velocity near 2.7 m/s with more margin. Use manufacturer pressure ratings and a burst-to-working-pressure ratio of about 4:1 where applicable, with the standard confirming the ratio.

Hose life on a moving robot depends on bend radius, torsion, and pressure surges, so route hoses to avoid twist and respect minimum bend radius. Prefer ORFS or ORB connections to reduce leakage, and avoid tapered pipe threads in hydraulic circuits where an alternative exists.

### Control and Sensing

| Device | Use in Tooling |
| --- | --- |
| Pressure transducer | Monitors clamp pressure, accumulator pressure, and pump pressure |
| Pressure switch | Confirms clamp, controls cut-in and cut-out of accumulator charging |
| Position sensor (magnetic, LVDT, linear encoder) | Confirms cylinder stroke and clamp position |
| Flow meter | Measures consumption, detects leaks |
| Temperature sensor | Oil temperature alarm and cooler control |
| Level sensor | Reservoir level alarm |
| Contamination sensor | Monitors particle count |

A proportional valve with a pressure transducer enables closed-loop force control. A basic control law for the commanded valve signal is:

$$u(t) = K_p\,e(t) + K_i\int e(t)\,dt + K_d\,\frac{de}{dt}, \qquad e(t) = p_{set} - p_{meas}$$

An accumulator in a closed-loop circuit changes the effective hydraulic stiffness and lowers the circuit natural frequency, so retune the loop after adding one.

### Commissioning Procedure

1. Verify installation: tube routing, fitting types, torque, bleed points, guards, and labelling.
2. Fill the reservoir with the specified fluid through a filter, and confirm cleanliness.
3. Check accumulator precharge with the hydraulic side fully depressurized, using a charging and gauging kit. Adjust with nitrogen only to the specified value, corrected for temperature.
4. Set the relief valve to a low pressure, start the pump, and bleed air from the circuit. Air entrapment reduces stiffness and causes spongy motion.
5. Raise pressure in steps while checking for leaks (never by hand).
6. Set pressure-reducing, sequence, and counterbalance valves to specification.
7. Set flow controls from closed outward, and cycle the tool at low pressure first.
8. Confirm accumulator cut-in and cut-out behavior, discharge time, and bleed-valve function.
9. Record settings and mark adjusters. Record precharge, relief setting, and date.
10. Verify temperature rise under a worst-case duty cycle.

### Design Workflow

```mermaid
flowchart TD
    A["Define force, stroke, and cycle time per actuator"] --> B["Compute pressure p = F / A with safety factor"]
    B --> C["Compute flow Q = A v and peak flow"]
    C --> D{"Peak flow much greater than average?"}
    D -- Yes --> E["Add accumulator sized for burst volume"]
    D -- No --> F["Size pump for peak flow"]
    E --> G["Select pump, valves, relief, and filtration"]
    F --> G
    G --> H["Size conductors from velocity and pressure drop"]
    H --> I["Heat budget: losses vs cooling"]
    I --> J{"Oil temperature within limits?"}
    J -- No --> K["Reduce throttling, use compensated pump, add cooler"]
    K --> I
    J -- Yes --> L["Add safety block, bleed valve, and fail-safe states"]
    L --> M["Commission, record settings, schedule maintenance"]
```

### Safety Considerations

- **Stored energy.** An accumulator holds energy after the pump stops and after power is removed. Discharge to tank through the bleed valve and verify zero pressure before opening any part of the circuit. Do not rely only on a pressure gauge, since a blocked gauge line can show zero while the circuit is still pressurized.
- **Precharge gas.** Charge accumulators only with dry nitrogen. Air or oxygen in contact with oil under pressure can cause dieseling and explosion. Never use a bottle without a pressure regulator and the correct charging adapter.
- **Fluid injection.** A pinhole leak at high pressure can inject oil through skin, which is a medical emergency. Check for leaks with cardboard or detection fluid, never by hand.
- **Overpressure.** Fit a relief valve with a verified setting, and follow the pressure equipment rules that apply in your jurisdiction. Accumulator shells need certification and periodic inspection per local regulation.
- **Hose whip.** A failed pressurized hose can whip violently. Use restraints on high-pressure hose where appropriate.
- **Thermal pressure rise.** Locked circuits can overpressure as they warm. Add thermal relief or an expansion accumulator.
- **Dropped loads.** Loss of pressure can release a clamp or drop a suspended load. Use pilot-operated checks, counterbalance valves, or mechanically held designs, and evaluate against the risk assessment.
- **Hot surfaces and oil.** Oil above about 50–60 °C can burn skin, and tank and line surfaces get hot. Guard or insulate.
- **Fire.** Mineral oil is flammable. Near welding, spatter, or hot work, use fire-resistant fluids (such as water-glycol or phosphate ester, with compatible seals) or shielding. Seal and hose compatibility must be verified for each fluid.
- **Robot integration.** Follow ISO 10218-1/-2 and the machine-level safety standards, and verify safe-state behavior on emergency stop. Pressure release and re-pressurization should be controlled to avoid sudden motion.
- **Standards.** ISO 4413 covers hydraulic safety requirements, and ISO 13849-1 covers safety-related control functions. Verify current revisions.

### Common Failure Modes

| Symptom | Likely Cause | Check or Remedy |
| --- | --- | --- |
| Accumulator provides little or no fluid | Precharge lost or set above minimum working pressure, ruptured bladder | Check precharge with the hydraulic side depressurized, replace the bladder or seals |
| Pressure falls rapidly after pump stop | Leakage in valves or cylinder, spool-type valve in the hold path | Use poppet or pilot-operated check, repair leaks, enlarge accumulator |
| Spongy or slow response | Trapped air, long compliant hose, accumulator in series with load path | Bleed, shorten and stiffen lines, reposition accumulator |
| Oil overheats | Throttling losses, pump running on relief, undersized cooler | Use compensated pump or unloading, add cooling, review circuit |
| Pressure spikes and noise | Fast valve closure, no damping, long lines | Add accumulator near valve, slow valve closure, use shock-damping fitting |
| Pump runs constantly in hold | Leak path, no unloading or compensation | Add unloading valve or compensated pump, find leaks |
| Pressure rises while idle | Thermal expansion in locked circuit | Add thermal relief valve or small expansion accumulator |
| Clamp drifts under load | Spool leakage, worn seals, overrunning load | Poppet valves, pilot checks, counterbalance valves |
| Hose failure | Bend radius, torsion, abrasion, pressure spikes, age | Reroute, protect, replace on schedule, verify rating |
| Valve sticking or erratic motion | Contamination, varnish, wrong viscosity | Improve filtration, check fluid condition, flush |
| Accumulator precharge varies seasonally | Ambient temperature change | Re-check at operating temperature, set precharge using correction |
| Pressure reducer output creeps upward | Back-pressure or thermal effect with no relief path | Add branch relief, check drain line |

Behavior varies with component design, temperature, fluid, and installation, so treat the table as a diagnostic starting point.

### Maintenance

| Item | Typical Practice |
| --- | --- |
| Accumulator precharge | Check at a scheduled interval, commonly after initial commissioning within the first weeks and then periodically (for example every 3–12 months), per manufacturer guidance and local regulation |
| Bladder or diaphragm | Replace per manufacturer interval or on test failure |
| Fluid | Sample for cleanliness (ISO 4406), water content, and acid number, replace per analysis |
| Filter elements | Replace on differential pressure indication or time |
| Hoses | Inspect for abrasion, cracks, leakage, and replace on schedule based on severity of service |
| Relief and safety valves | Verify setting and function periodically |
| Cooler and tank | Clean, check for leaks and level |
| Shell inspection | Follow pressure equipment inspection requirements |
| Records | Keep precharge, setting, and fluid analysis history |

### Applicable Standards

Verify current revisions and applicability.

| Standard | Subject |
| --- | --- |
| ISO 4413 | Hydraulic fluid power: general rules and safety requirements |
| ISO 1219-1, -2 | Graphical symbols and circuit diagrams for fluid power |
| ISO 4406 | Hydraulic fluid cleanliness coding |
| ISO 3448 | Industrial liquid lubricants: viscosity classification |
| ISO 10771 | Hydraulic fluid power: fatigue pressure testing of metal pressure-containing envelopes |
| ISO 8434-1, -2, -3 | Tube fittings (24° cone, 37° flare, O-ring face seal) |
| ISO 11926, SAE J1926 | O-ring boss ports |
| SAE J517 | Hydraulic hose |
| ISO 10218-1, -2 | Industrial robot safety |
| ISO 13849-1 | Safety-related parts of control systems |
| Pressure Equipment Directive (EU), ASME BPVC (US) | Pressure vessel requirements, including accumulators (verify jurisdiction) |

### Related Topics

- Tubing, fittings, and flow sizing
- Pressure regulation and flow control circuits
- Hydraulic fluid selection and contamination control
- Servo-hydraulic force and position control
- Pneumatic-over-hydraulic intensifiers and workholding
- Proportional and servo valve selection
- Heat exchangers and thermal management in compact HPUs
- Fail-safe design and safe-state behavior in tooling circuits
- Electro-hydraulic actuators versus electric actuators for tooling
- Predictive maintenance and condition monitoring of hydraulic systems

**Conclusion**

Hydraulic tooling circuits deliver high force density and stiff, controllable motion, with pressure setting force, flow setting speed, and throttling losses setting the heat budget. Accumulators extend these circuits by supplying peak flow, holding clamp pressure without the pump, damping pulsation and shock, and absorbing thermal expansion, but their sizing depends on precharge, working pressure band, and the polytropic exponent that matches discharge speed. Every accumulator circuit needs an isolation and bleed arrangement, correct nitrogen precharge, relief protection, and a defined safe state on power loss. Validate by measuring pressure, temperature, and response under the worst-case duty cycle, and record all settings for maintenance.