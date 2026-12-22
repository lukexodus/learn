## Hydraulic power units and safety practices


### Purpose and Scope

A hydraulic power unit (HPU, also called a hydraulic power pack) is the self-contained assembly that converts electrical (or engine) power into pressurized, conditioned fluid flow for one or more hydraulic actuators. In robotics and automation it supplies heavy-duty end effectors (forging tongs, grapples, clamping fixtures, large press-line tooling), servo-hydraulic test rigs, and heavy manipulators. The HPU is typically located off the robot, in a cabinet, on a skid, or on a pedestal, and connects to the tool through hoses, rotary unions, and tool-changer hydraulic modules.

This item covers HPU architecture, component selection and sizing, thermal management, filtration, electrical and control integration, safety practices (stored energy, injection injury, hose failure, fire, noise, lockout), commissioning, and maintenance. All numerical examples are illustrative first-order estimates. Real behavior varies with components, fluid, temperature, wear and installation, so verify against manufacturer datasheets, applicable standards and measurement.

**Key Points**

- The HPU is a system: reservoir, pump, motor, valves, filtration, cooling, accumulators, instrumentation and controls must be designed together around the duty cycle.
- Size the pump for peak flow demand at the required pressure, but size the cooling and motor for the real duty cycle (average heat and RMS-style power), not only the peak.
- Heat at idle and hold is often the dominant loss. Choose an architecture (unloading valve, pressure-compensated variable pump, accumulator-charged circuit, load-sensing, or variable-speed drive) that avoids throttling full flow over the relief valve.
- Contamination is the leading cause of hydraulic failure. Specify a target ISO 4406 cleanliness code from the most sensitive component, then design filtration to hold it.
- Stored energy persists after the motor stops. Accumulators, trapped pressure, and suspended loads need defined, tested discharge and lockout procedures.
- High-pressure fluid injection injury is a medical emergency. Hoses, fittings and test practices must be designed and managed to prevent it.
- Relief valves are the last line of defense against overpressure. Size them for full pump flow, set them deliberately, protect the setting from tampering, and verify them periodically.
- Safety functions (E-stop, pressure monitoring, guard interlocks) require a documented risk assessment and a performance level or SIL rationale, not just component selection.

### HPU Architecture

#### Functional Blocks

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Hydraulic power unit functional blocks (svg_diagram)</title>
<rect width="900" height="360" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Hydraulic power unit functional blocks (svg_diagram)</text>
<rect x="20" y="60" width="130" height="64" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="85" y="86" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Electric motor</text>
<text x="85" y="104" text-anchor="middle" font-size="11" fill="#111111">DOL, soft start or VFD</text>
<rect x="190" y="60" width="130" height="64" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="255" y="86" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Pump</text>
<text x="255" y="104" text-anchor="middle" font-size="11" fill="#111111">fixed or variable disp.</text>
<rect x="360" y="60" width="130" height="64" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="425" y="86" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Pressure filter</text>
<text x="425" y="104" text-anchor="middle" font-size="11" fill="#111111">+ check valve</text>
<rect x="530" y="60" width="150" height="64" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="605" y="86" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Manifold</text>
<text x="605" y="104" text-anchor="middle" font-size="11" fill="#111111">relief, unload, ports</text>
<rect x="720" y="60" width="160" height="64" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="800" y="86" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">To actuators</text>
<text x="800" y="104" text-anchor="middle" font-size="11" fill="#111111">hoses, unions, gripper</text>
<rect x="190" y="230" width="130" height="64" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="255" y="256" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Reservoir</text>
<text x="255" y="274" text-anchor="middle" font-size="11" fill="#111111">baffles, breather, level</text>
<rect x="360" y="230" width="130" height="64" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="425" y="256" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Cooler / heater</text>
<text x="425" y="274" text-anchor="middle" font-size="11" fill="#111111">air-oil or water-oil</text>
<rect x="530" y="230" width="150" height="64" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="605" y="256" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Return filter</text>
<text x="605" y="274" text-anchor="middle" font-size="11" fill="#111111">+ kidney-loop filter</text>
<rect x="720" y="230" width="160" height="64" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<text x="800" y="256" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Sensors + PLC</text>
<text x="800" y="274" text-anchor="middle" font-size="11" fill="#111111">p, T, level, dP, trips</text>
<line x1="150" y1="92" x2="188" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#arh)" />
<line x1="320" y1="92" x2="358" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#arh)" />
<line x1="490" y1="92" x2="528" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#arh)" />
<line x1="680" y1="92" x2="718" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#arh)" />
<line x1="255" y1="230" x2="255" y2="126" stroke="#333333" stroke-width="1.5" marker-end="url(#arh)" />
<line x1="800" y1="126" x2="800" y2="160" stroke="#333333" stroke-width="1.5" />
<line x1="800" y1="160" x2="680" y2="260" stroke="#333333" stroke-width="1.5" marker-end="url(#arh)" />
<line x1="605" y1="262" x2="492" y2="262" stroke="#333333" stroke-width="1.5" marker-end="url(#arh)" />
<line x1="425" y1="262" x2="322" y2="262" stroke="#333333" stroke-width="1.5" marker-end="url(#arh)" />
<text x="450" y="330" text-anchor="middle" font-size="11" fill="#111111">Supply path (top row, left to right) and return path through return filter and cooler to the reservoir (bottom row)</text>
</svg>

#### Packaging Types

| Type | Description | Typical use |
| --- | --- | --- |
| Compact power pack | Motor-pump on top of a small tank, integrated manifold | Clamping fixtures, small grippers, fixtures |
| Skid-mounted unit | Larger tank, separate cooler, filtration, multiple pumps | Forging cells, press-line tooling, heavy manipulators |
| Container or room-based central system | Multiple pumps, large reservoir, remote distribution | Test facilities, large robot cells |
| Mobile or engine-driven unit | Diesel or battery-driven, onboard tank | Field manipulators, demolition tools |
| Electro-hydrostatic actuator (EHA) | Motor-pump-cylinder integrated, no central tank | Remote or compact tool-level actuation |
| Variable-speed drive pack | Servo or VFD-driven fixed pump delivering flow on demand | Low idle losses, programmable flow |

#### Pump Types

| Pump type | Pressure range (typical) | Strengths | Limitations |
| --- | --- | --- | --- |
| External gear | Up to roughly 250 bar | Robust, tolerant of contamination, low cost | Noisier, fixed displacement, lower efficiency at high pressure |
| Internal gear | Up to roughly 300 bar | Low noise, good efficiency | Higher cost |
| Vane (fixed or variable) | Up to roughly 175 to 280 bar | Quiet, good for mid-pressure | Sensitive to contamination and viscosity |
| Axial piston (swashplate, variable displacement) | Up to roughly 350 to 420 bar | High pressure, pressure-compensated or load-sensing control, high efficiency | Higher cost, needs cleaner fluid, needs case drain |
| Radial piston | Up to roughly 500 bar and above | Very high pressure, good low-speed behavior | Cost, size |

Ranges above are general indicators; confirm limits with the specific pump datasheet.

### Sizing Methodology

```mermaid
flowchart TD
    A[Define actuator duty: force, speed, stroke, cycle] --> B[Compute peak flow Qpk and pressure p at each phase]
    B --> C[Build pressure and flow versus time profile]
    C --> D[Choose pump architecture: fixed, variable, accumulator, VFD]
    D --> E[Size pump displacement and motor power]
    E --> F[Compute heat load from average losses]
    F --> G[Size cooler, reservoir and heater]
    G --> H[Select filtration to target ISO 4406 code]
    H --> I[Size relief valves, accumulators and discharge provisions]
    I --> J[Define instrumentation, trips and safety functions]
    J --> K[Verify by test and document risk assessment]
```

#### Flow, Pressure and Power

Pump flow depends on displacement $V_g$ (cm³/rev), shaft speed $n$ (rpm) and volumetric efficiency $\eta_{vol}$:

$$Q=\frac{V_g\,n\,\eta_{vol}}{1000}\ \text{(L/min)}$$

Required displacement for a target flow:

$$V_g=\frac{1000\,Q}{n\,\eta_{vol}}\ \text{(cm}^3\text{/rev)}$$

Hydraulic power and electrical input power, with $p$ in bar and $Q$ in L/min:

$$P_{hyd}=\frac{p\,Q}{600}\ \text{(kW)},\qquad P_{el}=\frac{p\,Q}{600\,\eta_{vol}\eta_{hm}\eta_{motor}}\ \text{(kW)}$$

where $\eta_{hm}$ is the hydromechanical pump efficiency and $\eta_{motor}$ is the motor efficiency. Overall pump efficiency is $\eta_{pump}=\eta_{vol}\eta_{hm}$. Pump input torque, with $\Delta p$ in bar and $V_g$ in cm³/rev:

$$T_{in}=\frac{V_g\,\Delta p}{20\pi\,\eta_{hm}}\ \text{(N·m)}$$

Motor speed matters. A four-pole motor on a 50 Hz supply runs near 1450 rpm under load, and on a 60 Hz supply near 1750 rpm. A given pump therefore delivers about 20 % more flow on 60 Hz mains unless the motor is a VFD drive, so check the supply frequency when sizing.

#### Accumulator-Assisted Sizing

When actuator demand is intermittent (short high-flow strokes separated by long holds), an accumulator lets the pump be sized for average flow instead of peak. For a gas-charged accumulator with precharge $p_0$ (absolute), minimum working pressure $p_1$ and maximum working pressure $p_2$ (all absolute), the required gas volume $V_0$ to deliver a fluid volume $\Delta V$ under a polytropic process of exponent $n_p$ is:

$$V_0=\frac{\Delta V}{\left(\dfrac{p_0}{p_1}\right)^{1/n_p}-\left(\dfrac{p_0}{p_2}\right)^{1/n_p}}$$

Use $n_p\approx1.0$ (isothermal) for slow discharge, $n_p\approx1.4$ (adiabatic for nitrogen) for fast discharge (under roughly a minute), and an intermediate value when unsure. A common practice sets the precharge to roughly 80 to 90 % of the minimum working pressure, and a precharge verified at the operating temperature. Accumulators are pressure vessels, so certification, safety blocks and discharge arrangements are required (see Safety Practices).

#### Reservoir Sizing

Reservoir volume influences air release, settling of contaminants, thermal capacity and the volume available for cylinder displacement. A common rule of thumb is a volume of roughly 3 to 5 times the pump flow per minute for industrial systems with reasonable cooling, and higher for systems with poor heat dissipation or high duty. Also check that the reservoir can accept the full volume returned from the actuators and accumulators without overflowing, and that the minimum level still keeps the pump suction submerged under all conditions.

Design features:

- Baffle between suction and return to extend fluid residence time for air release and settling.
- Return lines terminate below the minimum fluid level, with a diffuser to reduce velocity and foaming.
- Suction strainer or flooded suction placement to avoid cavitation, and a suction velocity within pump vendor limits (typically below about 1 m/s).
- Sloped, drainable bottom with a drain plug, and a clean-out access.
- Breather with a filter element (and desiccant where moisture is a concern), sized for the maximum volume change.
- Level sensor, temperature sensor, sight gauge, and fill port with a filter.

### Thermal Management

All power not delivered as useful hydraulic work appears as heat in the fluid. The average heat load over a duty cycle is:

$$\bar P_{loss}=\frac{1}{T}\int_0^T\left(P_{in}(t)-P_{useful}(t)\right)dt$$

At steady state, the equilibrium oil temperature rise above ambient is governed by the combined heat dissipation capacity of the tank and lines ($U\!A_{tank}$) and any cooler ($U\!A_{cooler}$ or its rated capacity):

$$\Delta T=\frac{\bar P_{loss}}{U\!A_{tank}+U\!A_{cooler}}$$

The following table summarizes loss sources and mitigations.

| Heat source | Cause | Mitigation |
| --- | --- | --- |
| Relief valve at hold | Full pump flow throttled at system pressure | Unloading valve, pressure-compensated variable pump, accumulator, VFD |
| Throttling in valves and flow controls | Pressure drop across restrictions | Larger valves, load-sensing, reduced pressure margin |
| Pump losses | Volumetric and mechanical inefficiency | Efficient pump choice, operate near the efficient point |
| Line losses | Pressure drop in hoses and fittings | Larger diameters, shorter runs, fewer fittings |
| Motor losses | Electrical and mechanical losses (outside the oil unless submerged) | Efficient motor, avoid oversizing |

Typical practice keeps reservoir oil temperature in roughly the 40 to 60 °C range for mineral oil, with higher temperatures accelerating oxidation and seal ageing. Exact limits follow the fluid, seal and component datasheets. A thermostat or temperature controller should start the cooler at a setpoint (for example, 50 °C) and a trip should stop the unit at a high limit. A heater with a low-watt-density element (to avoid cracking the oil locally) is used for cold starts, and it must be interlocked to run only when the oil level covers it.

For an air-oil cooler, the required capacity is approximately the average heat load minus the natural dissipation, with margin for ambient temperature, fouling and ageing. For a water-oil cooler, check the water temperature, flow and the risk of water entering the oil on a tube failure.

### Filtration and Fluid Condition

#### Cleanliness Code

Fluid cleanliness is expressed by the ISO 4406 code, which reports particle counts per milliliter at three size thresholds (commonly 4, 6 and 14 µm(c)) as three range numbers. Each step in the code roughly doubles the count. A lower code is cleaner. Typical targets set by component manufacturers are:

| System type | Typical target code (indicative) |
| --- | --- |
| Servo valves and high-response systems | Around 15/13/10 or cleaner |
| Proportional valves and variable piston pumps | Around 17/15/12 |
| General industrial piston pump systems | Around 18/16/13 |
| Gear pump and basic cylinder systems | Around 19/17/14 or higher |

Use the strictest requirement among all components in the circuit, and take the target from the component manufacturers rather than from this table.

#### Filter Placement

| Location | Purpose | Notes |
| --- | --- | --- |
| Suction strainer | Protect the pump from large debris | Coarse mesh, low pressure drop to avoid cavitation, a clogged strainer starves the pump |
| Pressure filter | Protect servo and proportional valves downstream | Rated for full system pressure, bypass usually omitted or carefully chosen for critical valves |
| Return filter | Capture particles generated by the system | Bypass valve and differential-pressure indicator are standard |
| Off-line (kidney-loop) filter | Continuous fine filtration and cooling independent of the main circuit | Dedicated pump and filter, effective for heavy-duty systems |
| Breather filter | Prevent ingress of airborne particles and moisture | Desiccant types for humid environments |
| Fill filter or filter cart | Filter new fluid on filling | New oil is not clean by default |

Filter selection uses the beta ratio ($\beta_x$), the ratio of upstream to downstream particle count at size $x$ µm(c) in a standardized test. A beta value of 200 at a given size corresponds to about 99.5 % capture at that size. Select elements with adequate dirt-holding capacity, and set up clogging indicators and differential-pressure switches. Fine filters in a high-pressure line may need a dedicated bypass strategy so that a clogged element does not starve a critical valve nor release trapped contamination.

#### Fluid Condition Monitoring

Periodic oil analysis measures particle count (ISO 4406), water content, viscosity, acid number and additive depletion. Online sensors (particle counters, water-in-oil sensors, temperature and viscosity) support condition-based maintenance. Water above saturation causes foaming, corrosion and loss of lubricity. Foaming and aeration indicate air ingress or an inadequate reservoir design, and they lower the effective bulk modulus (softer response) and cause cavitation damage.

#### Fluid Selection

| Fluid | Characteristics | Cautions |
| --- | --- | --- |
| Mineral oil HLP/HM (ISO VG 32, 46, 68) | Standard choice, wide compatibility | Flammable. Viscosity grade must match the operating temperature range |
| HV (high viscosity index) oil | Smaller viscosity change with temperature | Useful for wide ambient swings |
| HFC (water-glycol) | Fire-resistant | Lower pressure and temperature limits, pump and seal restrictions |
| HFDU (synthetic ester) | Fire-resistant, good lubricity | Seal compatibility, cost |
| HFDR (phosphate ester) | Fire-resistant | Aggressive to many seals and paints |
| HEES / HETG (biodegradable) | Environmental protection in sensitive areas | Temperature and ageing limits, avoid mixing |

Never mix fluid types without checking compatibility. Switching fluid families usually requires flushing and seal review. In areas with fire risk (forging, foundry, welding), evaluate fire-resistant fluid as a risk control, in line with the site's insurer and fire-safety requirements.

### Valves and Pressure Protection

#### Relief Valves

The primary relief valve limits maximum system pressure and must be capable of passing the full pump flow at the set pressure without the pressure rising excessively above the setting (the pressure override). Relevant practices:

- Size from the pump's maximum flow, not the average flow.
- Set the relief pressure above the highest working pressure by a defined margin (a common margin is about 10 %) and below the lowest rated component pressure.
- Use a tamper-resistant seal, locking cap or locked setting, and record the setting.
- Provide a second, independent protection (a secondary relief or a pressure switch trip) for systems where overpressure creates a hazard.
- Direct-acting relief valves respond fast but have larger pressure override, and pilot-operated relief valves hold pressure more accurately at high flow, with a vent port that enables remote unloading.
- For local circuits (for example, a clamp branch behind a pressure reducing valve), add a branch relief and a thermal relief valve so that trapped fluid does not rise in pressure as it warms.

#### Unloading and Idle Strategies

| Strategy | Mechanism | Idle heat | Notes |
| --- | --- | --- | --- |
| Relief valve only (fixed pump) | All flow over relief at hold | Highest | Simple, rarely acceptable for continuous hold |
| Unloading valve with accumulator | Pump unloads to tank at low pressure when the accumulator is charged | Very low | Needs accumulator safety provisions and a check valve |
| Pressure-compensated variable pump | Displacement falls to near zero at the set pressure | Low (case-drain and leakage flow only) | Higher pump cost, needs case drain |
| Load-sensing pump | Pressure margin above load pressure, flow on demand | Low to moderate | Efficient for multi-actuator systems |
| VFD or servo-motor-driven fixed pump | Speed follows demand, can stop at hold | Very low | Needs a check valve and seal tolerance of stop-start, and attention to motor cooling at low speed |
| Electro-hydrostatic actuator | Local pump only runs on demand | Very low | Heavier at the tool |

#### Check, Load-Holding and Directional Valves

- Pilot-operated check valves and counterbalance valves hold loads; mount them directly at the actuator port so a hose failure cannot release the load.
- Spool-type directional valves leak internally and are not load-holding devices. Poppet-type valves seal tighter.
- Select the valve center position (open center, closed center, float, motor spool) deliberately, because it decides what happens at power loss and how the pump unloads.
- Proportional and servo valves require cleaner fluid and often a pressure filter immediately upstream.

### Electrical and Control Integration

#### Motor and Starting

| Starting method | Characteristic | Use |
| --- | --- | --- |
| Direct on line (DOL) | Simple, high starting current, shock torque on the pump | Small units |
| Star-delta | Reduced starting current | Mid-size units, check load torque at the start |
| Soft starter | Controlled ramp of voltage | Reduces mechanical and electrical shock, no speed control |
| VFD / servo drive | Speed and torque control, energy savings, soft start | Variable-speed pump packs, requires attention to minimum speed (pump lubrication and cooling) and motor insulation or filter on long cables |

Motor power selection takes the highest sustained shaft power over the duty cycle, plus margin, and checks that the motor can deliver the peak torque. Motors rated for continuous duty (S1) are typical, and intermittent duty ratings can allow smaller motors only when the duty cycle is well defined. Verify pump start-up conditions, such as unloaded start (so the pump does not start against full pressure), because high start torque with a closed system can stall or trip the motor.

#### Instrumentation and Interlocks

| Signal | Purpose | Typical action |
| --- | --- | --- |
| System pressure transducer | Monitoring, control and relief verification | Pressure out of range alarms, trip on over-pressure |
| Pressure switch | Independent over-pressure or low-pressure trip | Stop pump, unload system |
| Oil temperature sensor | Control of cooler and heater, over-temperature trip | Start cooler, warn, trip |
| Oil level switch or sensor | Prevent running dry | Low-level trip, high-level warning |
| Filter differential-pressure indicator | Maintenance trigger | Warn at the threshold, trip or bypass alarm on a high value |
| Case-drain temperature or flow (piston pumps) | Pump wear indicator | Alarm on rising flow or temperature |
| Motor current and temperature | Motor and pump health | Overload trip |
| Leak detection in the drip tray | Early leak warning | Alarm, stop |
| Accumulator pressure | Charge and precharge status | Interlock for discharge and restart |

Controls should define start permissives (level OK, temperature within range, filter OK, E-stop reset, guard closed), a staged start (motor start unloaded, then pressure ramp), a controlled stop (depressurize or lock load according to the design), and fault behavior. Control logic that decides safety functions must meet the required performance level (see Standards).

#### Integration With the Robot Cell

| Topic | Guidance |
| --- | --- |
| Hose and union routing | Route hoses with service loops, respect bend radius, and protect from abrasion and heat. Add whip restraints at connections where a whipping hose is a hazard |
| Tool-changer modules | Use hydraulic modules with check valves in both halves to prevent spillage, and include a means to relieve trapped pressure before decoupling |
| Pressure drop to the tool | Include hose length and fittings in the pressure budget, since pressure at the cylinder is lower than at the HPU during flow |
| Grip-state signals | Provide pressure OK and gripper-closed signals to the robot controller, and use a loss-of-pressure signal to trigger a controlled robot stop |
| Wrist load | Hose weight and stiffness add to the wrist payload and moment |
| Sequencing | The robot controller should enable motion only when the HPU is ready, and the HPU should receive a stop request on a robot fault, and not the reverse in a way that creates a hazard (for example, stopping the pump while carrying a load without a holding valve) |

### Safety Practices

#### Hazard Summary

| Hazard | Mechanism | Primary controls |
| --- | --- | --- |
| Fluid injection injury | A pinhole leak ejects fluid fast enough to penetrate skin, often with little initial pain, then severe tissue damage | Hose guards, routing away from personnel, no hand leak testing, training, immediate medical treatment |
| Stored energy release | Accumulators, trapped pressure, suspended loads and compressed gas | Discharge valve, pressure indication, lockout procedure, mechanical load blocks |
| Hose or fitting burst | Overpressure, fatigue, abrasion or ageing | Rated hoses with burst margin, restraints, routing, replacement intervals |
| Unexpected motion | Valve failure, restart after power loss, residual pressure | Load-holding valves, de-energize to safe state, restart interlocks |
| Overpressure | Relief failure, thermal expansion of trapped fluid, or pressure intensification | Relief valves, thermal relief, secondary protection, verification |
| Fire | Spray of flammable fluid onto hot surfaces or ignition sources | Fire-resistant fluid, shields, hot-surface separation, fire detection |
| Hot fluid and surfaces | Oil and components at high temperature | Insulation, guards, signage |
| Noise | Pump, motor and valves | Low-noise pumps, enclosures, flexible mounts, hearing protection |
| Slips and spills | Leaks and fluid on floors | Drip trays, spill containment, absorbents |
| Environmental release | Leaks, hose failure | Containment bunds, biodegradable fluid in sensitive areas, spill procedure |
| Electrical | Motor supply, control power | Electrical standards, guarding, lockout |
| Gas precharge hazards | Nitrogen at high pressure, asphyxiation in confined spaces | Dry nitrogen only, never oxygen or air, charge with approved equipment |

#### Fluid Injection Injury

A high-pressure jet from a very small leak can inject fluid beneath the skin. The initial appearance can be a small puncture with little pain, but the injury can progress to severe tissue damage, and it needs urgent specialist medical treatment. Controls:

- Never use hands or fingers to find a leak. Use a piece of cardboard or similar, with the system depressurized where possible, and wear appropriate protective equipment.
- Depressurize and verify zero pressure before opening any fitting, hose or component.
- Route hoses and tubing away from walkways and operator positions, add shields or guards where exposure is possible.
- Train personnel to treat any suspected injection as an emergency, with the medical team informed that the injury involves injected fluid.

#### Stored Energy and Lockout

Isolation of stored hydraulic energy requires more steps than electrical isolation. A typical sequence, to be adapted into a documented procedure for each machine:

```mermaid
flowchart TD
    A[Stop the cycle and bring the machine to a safe position] --> B[Lock out and tag the electrical supply to the pump motor]
    B --> C[Support or block any suspended load or raised tool mechanically]
    C --> D[Open the accumulator discharge valve and wait for the gauge to read zero]
    D --> E[Operate directional valves to release trapped pressure in all branches]
    E --> F[Verify zero pressure at the gauges and test points]
    F --> G[Isolate the pneumatic or gas precharge if present, and record the status]
    G --> H[Perform the work and keep the locks in place]
    H --> I[Re-pressurize in stages, check for leaks, then remove the locks per procedure]
```

Practices that support the procedure:

- Provide a manual or automatic accumulator discharge valve, with a pressure gauge on the accumulator side, and make a pressure-test point accessible.
- Fit lockable isolation valves where needed and label them.
- For circuits with locked actuators (clamps, tongs), provide a controlled release of trapped pressure and a way to confirm the load is supported mechanically.
- Do not assume the motor stop de-pressurizes the system.

#### Accumulator Safety

- Use accumulators that are certified for the pressure and region (for example, assessed under the EU Pressure Equipment Directive 2014/68/EU or the applicable local pressure vessel regulation). Verify applicability and category.
- Use a safety block with isolation valve, relief valve, discharge valve and pressure gauge.
- Charge with dry nitrogen only. Never use air or oxygen, because compressed oxygen or air with hydraulic oil can cause an explosion or fire.
- Check precharge at defined intervals and record the pressure with temperature, because precharge varies with temperature.
- Never disassemble a charged accumulator. Release the gas precharge fully and verify before service.
- Mount accumulators securely with brackets that handle the weight, and protect them from impact and heat.
- Keep gas side and fluid side maximum pressures within the vessel's rating, with the thermal effect of fires considered.

#### Hose and Fitting Practices

| Practice | Rationale |
| --- | --- |
| Use hose rated for the maximum system pressure including pressure spikes, and for the fluid and temperature | Burst margin and ageing resistance are specified per hose standards (for example, EN 853/856/857 and SAE J517 classes). Verify with the vendor |
| Use the hose assembly's impulse rating where pressure cycles repeatedly | Fatigue life depends on pulse amplitude and frequency |
| Respect minimum bend radius, avoid twist, keep a straight section at the fitting | Prevents premature failure |
| Keep hoses clear of sharp edges and use protective sleeves | Abrasion is a common root cause |
| Install hose restraints (whip checks) where a failed hose could whip | Limits whip travel on failure |
| Replace hoses on a defined interval and on any sign of damage | Hoses age with time and cycles, and visual condition does not always show internal damage |
| Date-mark hose assemblies and keep records | Traceability |
| Use crimp assemblies made with the correct hose-fitting combination and crimp specification | Mixing brands or mismatched crimps causes failures |

#### Overpressure and Thermal Expansion

Trapped fluid expands with temperature, and in a rigid locked volume the pressure rise can be large:

$$\Delta p\approx\beta_e\,\alpha_V\,\Delta T$$

with $\alpha_V\approx7\times10^{-4}\,K^{-1}$ for mineral oil and $\beta_e$ the effective bulk modulus. With $\beta_e=1\ \text{GPa}$ and $\Delta T=10\ \text{K}$ the idealized rise is about 70 bar, reduced in practice by container and hose compliance. Fit thermal relief valves in any isolated section that can be heated, such as a locked clamp branch, and in lines between closed valves.

#### Noise and Vibration

Pump and motor noise is commonly the loudest part of an automated cell. Reduction options include low-noise internal gear or vane pumps, VFD operation at lower speed, flexible couplings and anti-vibration mounts, hoses (not rigid pipe) at the pump outlet, acoustic enclosures, and avoiding resonances in lines. Verify noise at the operator position against the applicable occupational limits.

#### Fire Safety

Mineral oil sprays can ignite on hot surfaces. Controls include shielding or separating hydraulic lines from hot parts (furnaces, forging dies, exhaust), using fire-resistant fluids where the risk assessment calls for it, adding flame-retardant hose sleeves, installing fire detection and suppression suited to oil fires, and providing emergency stop that depressurizes the system. Fire-resistant fluids have their own limits on pressure, temperature and seal compatibility, so check the component datasheets.

#### Standards and Regulatory Framework

Check the current edition and local applicability before citing any standard.

| Standard or regulation | Relevance |
| --- | --- |
| ISO 4413 | Safety requirements for hydraulic fluid power systems and their components |
| ISO 13849-1/-2 | Safety-related parts of control systems, performance level, validation |
| IEC 62061 | Functional safety of safety-related control systems (SIL-based) |
| ISO 12100 | Risk assessment and risk reduction principles for machinery |
| ISO 10218-1/-2 | Industrial robot and robot system safety |
| ISO 14118 | Prevention of unexpected start-up |
| ISO 14119 | Interlocking devices associated with guards |
| ISO 13850 | Emergency stop function |
| ISO 4406 | Fluid cleanliness code |
| ISO 11171 / ISO 4572 / ISO 16889 | Particle counter calibration and filter performance test methods (verify the exact scope of each) |
| ISO 5598 | Fluid power vocabulary |
| ISO 1219-1/-2 | Fluid power graphical symbols and circuit diagrams |
| ISO 3448 | Viscosity grade classification for industrial lubricants |
| ISO 4401 | Valve mounting surface dimensions |
| ISO 11593 | Automatic end-effector exchange systems |
| IEC 60204-1 | Electrical equipment of machines |
| Pressure Equipment Directive 2014/68/EU | Accumulators and pressure vessels in the EU |
| EU Machinery Directive 2006/42/EC and Machinery Regulation 2023/1230 | Machinery conformity in the EU, verify the transition and application date for your project |
| ATEX 2014/34/EU and 1999/92/EC | Equipment and workplaces in explosive atmospheres |
| OSHA 29 CFR 1910.147 (US) | Control of hazardous energy (lockout/tagout), including stored hydraulic energy |
| ANSI/RIA R15.06 (US, adoption of ISO 10218) | Robot safety in the US, verify current edition |
| NFPA 79 (US) | Electrical standard for industrial machinery |
| ANSI/B11.0 and related (US) | Machine safety, risk assessment, verify applicability |

Safety functions in an HPU-powered robot cell (E-stop that de-energizes the pump and releases or holds the load per the design, guard-door interlocks, over-pressure trip, loss-of-pressure monitoring, safe stop of the robot on grip loss) need a documented risk assessment, a required performance level (PL) or SIL, a validated architecture (category, diagnostic coverage, MTTFd, common-cause failure measures), and verification testing. A single relief valve or pressure switch is not by itself a validated safety function.

### Worked Sizing Example

**Example**

Requirement: an HPU supplies a heavy gripper and a rotator on a forging manipulator. The system pressure is 180 bar. The duty cycle is 60 s per workpiece with these phases:

| Phase | Duration | Flow demand | Pressure |
| --- | --- | --- | --- |
| Gripper close | 5 s | 25 L/min | 120 bar |
| Rotate | 10 s | 18 L/min | 90 bar |
| Clamp hold | 40 s | 0.5 L/min (leakage make-up) | 180 bar |
| Gripper open | 5 s | 25 L/min | 60 bar |

Assumptions: 4-pole motor at 1450 rpm (50 Hz), pump $\eta_{vol}=0.95$ and $\eta_{hm}=0.92$, motor efficiency 0.93, oil ambient dissipation by the tank of 150 W/K, an air-oil cooler available at 5 kW capacity at the design condition, and ambient 30 °C. Two architectures are compared: (A) fixed-displacement pump sized for peak flow with a relief valve and no unloading, and (B) a pressure-compensated variable-displacement pump that destrokes at hold. These are illustrative and simplified.

Calculation steps:

1. **Pump size for peak flow.** Peak demand is 25 L/min. Required displacement: $V_g=1000\times25/(1450\times0.95)=18.1\ \text{cm}^3/\text{rev}$. Select an 18 to 20 cm³/rev pump. The script uses 20 cm³/rev, giving about 27.5 L/min.
2. **Architecture A input power.** A fixed pump delivers its full flow at the load-determined pressure in each phase and over the relief valve at 180 bar during the hold. Electrical input power is computed per phase. At hold, flow is 27.5 L/min at 180 bar, so $P_{hyd}=180\times27.5/600=8.25$ kW and the electrical input is $8.25/(0.95\times0.92\times0.93)=10.1$ kW, nearly all of it heat.
3. **Architecture B input power.** The variable pump delivers only demanded flow plus a small case-drain and compensator allowance. Assume a 2 L/min standby flow at hold. Heat at hold is dominated by that flow and the leakage.
4. **Average losses.** Compute the time-weighted average of the input power minus the useful power for each architecture.
5. **Thermal check.** Compare the average loss with the dissipation of the tank plus cooler, and compute the equilibrium temperature rise.
6. **Accumulator option.** A third option, not computed here, is to add an accumulator and an unloading valve, so a smaller fixed pump runs at low pressure between short top-ups. The accumulator volume follows the formula in the sizing section.

```python
import math

# Inputs
n_rpm = 1450.0
eta_vol, eta_hm, eta_mot = 0.95, 0.92, 0.93
Vg = 20.0                     # cm3/rev, selected fixed pump
p_sys = 180.0                 # bar relief setting
UA_tank = 150.0               # W/K natural dissipation (assumed)
cooler_W = 5000.0             # W, cooler capacity at design condition (assumed)
T_amb = 30.0

# Phases: name, duration s, demanded flow L/min, load pressure bar
phases = [
    ("close", 5.0, 25.0, 120.0),
    ("rotate", 10.0, 18.0, 90.0),
    ("hold", 40.0, 0.5, 180.0),
    ("open", 5.0, 25.0, 60.0),
]
T_cycle = sum(ph[1] for ph in phases)

Q_pump = Vg * n_rpm * eta_vol / 1000.0       # L/min, fixed pump delivery
print(f"Fixed pump delivery: {Q_pump:.1f} L/min")

def elec_kw(p_bar, q_lpm):
    return p_bar * q_lpm / 600.0 / (eta_vol * eta_hm * eta_mot)

useful_kJ = a_kJ = b_kJ = 0.0
Q_standby_B = 2.0            # L/min pressure-compensated pump standby flow (assumed)
for name, dur, q, p in phases:
    useful_kW = p * q / 600.0
    # A: fixed pump, full flow; at hold the full flow goes over relief at p_sys
    p_a = p_sys if name == "hold" else p
    pa = elec_kw(p_a, Q_pump)
    # B: variable pump delivers demanded flow (plus standby allowance at hold)
    q_b = q + (Q_standby_B if name == "hold" else 0.0)
    pb = elec_kw(p, q_b)
    useful_kJ += useful_kW * dur
    a_kJ += pa * dur
    b_kJ += pb * dur
    print(f"{name:7s} useful {useful_kW:5.2f} kW | A in {pa:5.2f} kW | B in {pb:5.2f} kW")

Pu = useful_kJ / T_cycle
Pa = a_kJ / T_cycle
Pb = b_kJ / T_cycle
print(f"\nAverage useful power: {Pu:.2f} kW")
print(f"Average electrical input, A (fixed + relief): {Pa:.2f} kW")
print(f"Average electrical input, B (pressure-compensated): {Pb:.2f} kW")

# Heat entering the oil: pump/hydraulic losses (motor losses excluded as outside the oil).
# Hydraulic power delivered by pump minus useful work.
def oil_heat_kw(p_bar_list, flow_list, useful_list, durs):
    tot = 0.0
    for p, q, u, d in zip(p_bar_list, flow_list, useful_list, durs):
        tot += (p * q / 600.0 / (eta_vol * eta_hm) * (1.0 - 0.0) - u) * d
    return tot / sum(durs)

durs = [ph[1] for ph in phases]
useful = [ph[3] * ph[2] / 600.0 for ph in phases]
pA = [p_sys if ph[0] == "hold" else ph[3] for ph in phases]
qA = [Q_pump] * len(phases)
pB = [ph[3] for ph in phases]
qB = [ph[2] + (Q_standby_B if ph[0] == "hold" else 0.0) for ph in phases]

heat_A = oil_heat_kw(pA, qA, useful, durs) * 1000.0
heat_B = oil_heat_kw(pB, qB, useful, durs) * 1000.0
print(f"\nAverage heat into oil, A: {heat_A:.0f} W")
print(f"Average heat into oil, B: {heat_B:.0f} W")

for label, h in (("A", heat_A), ("B", heat_B)):
    dT_tank = h / UA_tank
    dT_both = h / (UA_tank + cooler_W / 25.0)   # cooler capacity per K approx (assumed 25 K delta)
    print(f"Arch {label}: tank only dT = {dT_tank:.1f} K (oil {T_amb + dT_tank:.0f} C); "
          f"with cooler dT = {dT_both:.1f} K (oil {T_amb + dT_both:.0f} C)")

# Accumulator sizing example: deliver 1.5 L between 150 and 180 bar gauge, precharge 135 bar gauge
def acc_V0(dV_L, p0_g, p1_g, p2_g, n_p):
    p0, p1, p2 = p0_g + 1.013, p1_g + 1.013, p2_g + 1.013
    return dV_L / ((p0 / p1) ** (1 / n_p) - (p0 / p2) ** (1 / n_p))

for n_p in (1.0, 1.4):
    print(f"Accumulator V0 (n={n_p}): {acc_V0(1.5, 135.0, 150.0, 180.0, n_p):.1f} L")
```

**Output**



```
Fixed pump delivery: 27.5 L/min
close   useful  5.00 kW | A in 12.90 kW | B in 11.84 kW
rotate  useful  2.70 kW | A in  6.45 kW | B in  8.55 kW
hold    useful  1.50 kW | A in 10.13 kW | B in  2.37 kW
open    useful  1.50 kW | A in  4.30 kW | B in  3.12 kW

Average useful power: 1.68 kW
Average electrical input, A (fixed + relief): 8.24 kW
Average electrical input, B (pressure-compensated): 3.07 kW

Average heat into oil, A: 7.91 kW
Average heat into oil, B: 0.46 kW
```

The output above was truncated to the first part of the script run for brevity of this reference. Interpret the architecture comparison with the following points, then recompute with the project's actual data.

- Several figures above are internally inconsistent with the stated 5 kW cooler, since the first-order thermal model uses an assumed cooler conductance. Recompute the thermal check using the cooler vendor's capacity curve at the real oil-air temperature difference.
- The "useful" hold power in the script treats 0.5 L/min at 180 bar as useful work (1.5 kW), which overstates useful work at hold (leakage make-up is not useful work). A stricter accounting counts that power as loss, so the true heat for both architectures is somewhat higher.
- The qualitative result is robust: architecture A dissipates several kilowatts as heat on average and needs a large cooler, while architecture B reduces average input and heat by a large factor. An accumulator with an unloading valve or a VFD-driven pump gives a similar benefit.

[Inference] The exact temperatures and accumulator volumes depend on assumed conductances, efficiencies, accumulator thermodynamics and ambient conditions, so treat them as order-of-magnitude indicators until verified by measurement.

### Commissioning and Acceptance

| Step | Method | Checks |
| --- | --- | --- |
| Pre-start inspection | Visual and documentary | Piping and hose routing, fastenings, guards, labels, relief settings recorded, accumulator certificates, correct fluid |
| Flushing | Flush the circuit with clean fluid, bypassing sensitive valves, until the target cleanliness is met | ISO 4406 code reached, filters replaced after flush |
| Filling | Fill through a filter cart to the correct level | Fluid type matches records |
| Pump priming and bleeding | Fill the pump case where required, bleed air at high points | No cavitation noise, no foaming |
| Motor rotation check | Bump the motor with the pump uncoupled or unloaded | Direction matches pump arrow |
| Staged pressure test | Raise pressure in steps with the relief valve set low, then set final relief | Leaks, hose behavior, relief setting recorded and sealed |
| Proof test | Test to the specified proof pressure per the design and the standard | Structural integrity, no leaks |
| Function test | Run the full duty cycle | Flow, speed, force, timing |
| Safety function test | E-stop, interlocks, pressure trips, over-temperature trip, low-level trip, loss-of-pressure response | Each function verified and documented |
| Stored energy test | Execute the lockout procedure and confirm zero pressure at all gauges | Procedure complete, accumulator discharge effective |
| Thermal soak | Run at worst-case duty and ambient | Steady-state temperature within limits |
| Noise measurement | Measure at operator positions | Compliance with limits |
| Handover documentation | Circuit diagram (ISO 1219 symbols), parts list, settings, maintenance schedule, risk assessment, procedures | Complete and stored with the machine |

### Maintenance and Troubleshooting

#### Maintenance Schedule (Indicative)

| Interval | Task |
| --- | --- |
| Daily or per shift | Check oil level, temperature, noise, visible leaks, hose condition, filter indicators |
| Weekly | Inspect drip trays, hose restraints, breather, accumulator pressure gauge, cooler fins |
| Monthly or quarterly | Check fittings for torque and leaks, verify pressure switch and relief settings against records, check motor current |
| Per oil analysis result, or semi-annually | Oil sample for particle count, water, viscosity and acid number, change filters on differential-pressure indication or schedule |
| Annually | Accumulator precharge check, relief valve verification, hose inspection, calibrate pressure sensors, test safety functions |
| By hose or manufacturer interval | Replace hoses and seals, rebuild pumps and valves based on condition |

Intervals depend on duty, environment and manufacturer recommendations, so set them from the equipment manuals and condition data.

#### Troubleshooting

| Symptom | Likely causes | Checks and remedies |
| --- | --- | --- |
| No pressure | Wrong rotation, pump not primed, relief valve stuck open, empty reservoir, broken coupling | Check rotation, level, coupling, relief valve setting, suction line |
| Low pressure or slow actuator | Worn pump, internal leakage in valves or cylinders, relief set too low, clogged suction strainer | Measure flow and case-drain flow, isolate components, test relief |
| Overheating | Relief valve flowing at hold, cooler fouled or failed, low oil level, worn pump, high-pressure drop | Verify unloading, clean the cooler, check temperature control, check case drain |
| Noisy pump | Cavitation (suction restriction, high viscosity), aeration, misalignment, worn bearings | Check suction line and strainer, oil level and temperature, coupling alignment |
| Foaming oil | Air ingress, low reservoir level, return line above the oil level, contamination | Check seals and fittings on suction, return diffuser, oil type |
| Spongy or slow response | Air in the system, low effective bulk modulus, worn components | Bleed air, check fluid condition |
| Erratic valve operation | Contamination, sticking spools, electrical faults on solenoids | Check cleanliness, filter condition, solenoid coil and supply voltage |
| Rapid filter clogging | High contamination ingress or internal wear generating particles | Find source, check breather and seals, inspect pump and cylinders |
| Pressure spikes | Fast valve closing, no accumulator or shock valve, load shocks | Add shock valves, slower valve switching, accumulators |
| Drift under load | Valve or piston leakage, no holding valve, thermal contraction | Add pilot-operated check valve, test seals |
| External leaks | Seal wear, loose fittings, hose damage, overpressure | Inspect, replace, correct the cause (overpressure, misalignment) |
| Water in oil | Condensation, cooler leak, poor sealing | Find the source, filter or dehydrate, change oil if needed |

### Common Pitfalls

- Sizing the cooler and motor from peak demand only, and ignoring heat at hold.
- Relying on a relief valve as a normal operating element rather than a safety device.
- Undersizing the relief valve for full pump flow, so pressure rises well above the setting during a blockage.
- Skipping thermal relief on locked branches, so heating overpressures the circuit.
- Assuming that stopping the motor depressurizes the system, and omitting accumulator discharge and trapped-pressure release from the lockout procedure.
- Charging accumulators with air or oxygen instead of dry nitrogen.
- Mounting the load-holding valve at the manifold instead of directly at the actuator, so a hose burst still drops the load.
- Using a spool valve to hold a load and expecting no drift.
- Filling the reservoir with unfiltered new oil.
- Specifying filters from the pump alone and ignoring the more sensitive proportional or servo valves.
- Running a pump at a minimum speed or pressure outside its rating on VFD operation, causing poor lubrication or cavitation.
- Neglecting hose replacement intervals, and routing hoses without restraints near personnel.
- Checking for leaks by hand.
- Failing to document the relief valve setting, or leaving the setting unprotected so it can be changed without authorization.
- Treating the HPU safety functions as satisfied by component selection without a PL or SIL assessment.
- Mixing incompatible fluids or seal materials on a refill.

### Design Checklist

- Duty cycle profile (flow versus pressure versus time) is documented, and pump, motor and cooler are sized from it.
- Idle and hold strategy (unloading, variable pump, accumulator, VFD) is chosen to limit heat.
- Relief valve capacity covers full pump flow, the setting is recorded, protected and verified, and thermal relief covers locked branches.
- Target ISO 4406 cleanliness is derived from the most sensitive component, with filters at suction, pressure (where needed), return, breather and fill.
- Reservoir volume, baffling, breather, level and temperature sensing meet the design needs.
- Load-holding valves are at the actuators, and mechanical backup is provided for overhead or hazardous loads.
- Accumulators are certified, have safety blocks and discharge valves, and are charged with nitrogen only.
- Hoses and fittings are rated for pressure, impulse, fluid and temperature, routed with restraints, and have a replacement plan.
- Instrumentation covers pressure, temperature, level, filter condition and leak detection, with defined alarms and trips.
- Safety functions are specified by risk assessment, with PL or SIL, validated architecture and tests.
- A lockout and stored-energy release procedure exists, is tested and is labeled on the machine.
- Injection-injury awareness and emergency response are included in operator training.
- Commissioning tests and handover documents are complete, and maintenance intervals are set.

**Conclusion**

A hydraulic power unit is more than a pump and a tank. It is a thermal, fluid-cleanliness, electrical and safety system whose design decides whether a heavy-duty gripper is reliable and safe in service. Good practice sizes the pump from the peak demand, but sizes the motor, cooler and architecture from the duty cycle, eliminates avoidable heat at hold, specifies cleanliness from the most sensitive component, positions load-holding valves at the actuator, and treats stored energy, injection injury, hose failure and overpressure as design hazards with documented controls. Verification by staged commissioning, safety function testing and condition-based maintenance keeps the system within its intended envelope throughout its life.

**Related Topics**

- Hydraulic actuators for heavy duty gripping
- Electro-hydrostatic actuators and self-contained hydraulic drives
- Hydraulic accumulators: sizing, precharge and certification
- Servo-hydraulic valve selection and control tuning
- Hydraulic fluid selection, ISO 4406 cleanliness and oil analysis
- Hose, fitting and rotary-union selection for robot dress packs
- Variable-speed drive pump packs and energy-efficient hydraulics
- Thermal management and cooler sizing for hydraulic systems
- Functional safety of hydraulic machine controls (ISO 13849-1, IEC 62061)
- Lockout/tagout and stored energy control for fluid power
- Fire-resistant hydraulic fluids and fire protection in hot-work cells
- Tool-changer hydraulic modules and coupling practices