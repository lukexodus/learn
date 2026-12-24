## Fluid Power Maintenance and Troubleshooting


### Overview

Fluid power systems transmit energy through pressurized fluid. **Pneumatics** uses compressed air, typically 4–10 bar, and **hydraulics** uses incompressible oil, typically 70–350 bar. In an automated machine, a Programmable Logic Controller (PLC) switches solenoid valves, reads position and pressure sensors, and sequences actuators. The PLC cannot see what happens inside the fluid circuit, so maintenance and troubleshooting require three skills:

1. Understanding the physical failure modes of fluid, valves, pumps, seals and actuators.
2. Using instrumentation and the PLC to observe symptoms.
3. Following a disciplined diagnostic method that separates control-side faults (logic, I/O, wiring, sensors) from power-side faults (pressure, flow, contamination, leakage, wear).

**Key Points**

- Most fluid power failures are gradual. Contamination, heat, leakage and wear degrade performance well before a hard failure, so trends detect problems earlier than alarms do.
- Fluid condition (cleanliness, moisture, temperature, viscosity) is the largest single driver of component life. Industry sources commonly attribute the majority of hydraulic failures to contamination; exact percentages vary by source.
- Energy isolation and stored-energy release must precede any hands-on work.
- Always separate "the PLC commanded it" from "the actuator did it" by checking the output state, the coil, the valve spool, the pressure, the motion and the feedback sensor in order.
- A PLC can implement cycle counting, travel-time supervision, filter differential-pressure alarms and temperature and pressure trending with little added hardware.

[Inference] Thresholds, intervals and efficiency figures in this reference are typical industry guidelines. Behavior and limits vary by manufacturer, fluid, duty cycle and environment, so the component datasheet and machine documentation take precedence.

---

### Safety First: Energy Isolation and Stored Energy

**Hazards specific to fluid power**

- **Stored pressure** remains in lines, cylinders, manifolds and accumulators after the pump stops or the air supply is shut off.
- **Gravity-loaded actuators** (vertical cylinders, press rams, lifts) can fall when a valve is released or a line is opened.
- **Fluid injection injury**: a pinhole hydraulic leak can inject oil through skin. This is a medical emergency, so seek immediate care. Never check for leaks with hands; use cardboard or a purpose-made paddle.
- **Hot oil and surfaces**: reservoirs and lines can exceed 60 °C.
- **Whipping hoses** and flying fittings on failure, plus **pneumatic noise** and ejected debris.
- **Unexpected motion** when a PLC output or a stuck valve spool changes state.

**Applicable standards (reference)**

- OSHA 29 CFR 1910.147 (lockout/tagout, USA).
- ISO 14118 (prevention of unexpected start-up).
- ISO 4413 (hydraulic) and ISO 4414 (pneumatic) general safety requirements for systems and components.
- ISO 12100 (machinery risk assessment principles).

**Isolation and verification sequence**

1. Notify operators and stop the machine in its normal sequence.
2. Isolate and lock out electrical power (motor starters, control power as required).
3. Shut off and lock out the pneumatic supply with a lockable shut-off/exhaust valve, or stop the hydraulic pump.
4. Release stored fluid energy: exhaust pneumatic lines, relieve hydraulic pressure through the designated manual relief or bleed valve, and discharge accumulators with the manufacturer's procedure.
5. Block, support or mechanically restrain any load that could move under gravity.
6. Verify zero pressure at a gauge or test point, not just by closed valves.
7. Only then disconnect fittings, remove components or open the circuit.

**PLC-specific safety notes**

- A de-energized PLC output does not guarantee a safe actuator state. Spring-return, detented and double-solenoid valves can hold or default to a position that applies pressure.
- Forcing outputs in the PLC during troubleshooting can create sudden motion, so confirm that the area is clear and that guarding and interlocks are in place.
- Software alarms and trips are not safety functions. Safety-related functions (e.g., dumping hydraulic pressure on a guard opening) require safety-rated components and logic designed per the risk assessment.

---

### Pneumatic vs Hydraulic Maintenance Concerns

| Aspect | Pneumatic | Hydraulic |
| --- | --- | --- |
| Working medium | Compressed air (compressible) | Mineral/synthetic/water-based oil (nearly incompressible) |
| Typical pressure | 4–10 bar | 70–350 bar |
| Dominant contaminants | Water/condensate, compressor oil carry-over, particulates, rust | Particles, water, air (aeration), heat-degraded oil, varnish |
| Leak consequence | Wasted energy, pressure drop, noise | Fluid loss, slip hazards, fire risk, environmental release, injection injury |
| Energy-loss indicator | Compressor run time, supply pressure sag | Oil temperature rise, pump flow loss |
| Fluid inspection | Condensate, filter bowls, dryer dew point | Oil sampling, particle count, viscosity, water content |
| Key wear items | Cylinder seals, valve seals/spools, filter elements, silencers | Pump/motor internals, valve spools, seals, hoses, filters, accumulator bladders |
| Failure speed | Often gradual loss of force/speed | Gradual loss, but contamination damage can accelerate rapidly |

---

### Failure Mode Landscape

| Failure Mechanism | Fluid Power Cause | Typical Effect |
| --- | --- | --- |
| Abrasive wear | Hard particles in clearances (spools, pumps) | Internal leakage, reduced efficiency, heat |
| Erosion | High-velocity fluid carrying particles | Valve edge wear, loss of metering control |
| Cavitation | Pump inlet restriction, high viscosity, suction air leak | Noise, pitting, flow loss |
| Aeration/foaming | Air ingress, low oil level, return line above oil level | Spongy motion, noise, oxidation |
| Thermal degradation | High oil temperature, hot spots | Oxidation, varnish, seal hardening, sticking valves |
| Corrosion | Water in oil or compressed air | Rust, seized components, sticking spools |
| Seal failure | Wrong fluid compatibility, heat, scoring, side loads | External and internal leakage |
| Mechanical misalignment | Cylinder side load, bent rod | Premature rod seal/bearing failure |
| Electrical | Coil burnout, voltage drop, loose connector, output module fault | Valve fails to shift or shifts erratically |
| Control logic/sensors | Mispositioned sensors, timer settings, scan-time effects | Nuisance faults, timeouts, false positions |

---

### Preventive and Predictive Maintenance Programs

**Maintenance strategies**

- **Time-based (calendar)**: tasks at fixed intervals (e.g., monthly filter inspection).
- **Usage-based**: tasks triggered by cycles or running hours, which the PLC can count (e.g., valve cycle count, pump run hours).
- **Condition-based/predictive**: tasks triggered by measured condition (e.g., filter differential pressure, oil particle count, travel-time drift).
- **Run-to-failure**: acceptable only for low-criticality, low-cost, non-hazardous parts.

**Typical pneumatic PM schedule (guideline)**

| Interval | Task |
| --- | --- |
| Daily/shift | Drain condensate from filters, receivers and drop legs (unless auto-drains are fitted and verified); check regulator setpoint and supply pressure; listen for leaks |
| Weekly | Check lubricator oil level and drip rate (if lubricated system); inspect filter bowls; verify auto-drain operation |
| Monthly | Inspect tubing and fittings; check cylinder rod condition and mounting; inspect silencers; check solenoid manifold LEDs and manual overrides |
| Quarterly | Leak survey (ultrasonic or soap solution); replace or inspect filter elements per differential pressure; verify cylinder cushions and flow control settings |
| Annually | Replace filter elements and regulator diaphragms as needed; check dryer performance (dew point); review valve cycle counts against rated life; verify pressure switch and gauge calibration |

**Typical hydraulic PM schedule (guideline)**

| Interval | Task |
| --- | --- |
| Daily/shift | Check oil level, temperature, pressure, unusual noise/vibration; look for leaks; read filter indicators |
| Weekly | Inspect hoses, fittings and guards; check breather/desiccant condition; verify cooler/fan operation |
| Monthly | Take oil sample (live-zone) for particle count, water and viscosity trends; inspect for hose abrasion and wetting; check motor/pump coupling |
| Quarterly | Check accumulator precharge (with system pressure released); verify relief valve settings and pressure switch setpoints; clean cooler fins |
| Annually | Replace filter elements per condition/schedule; check pump volumetric efficiency; inspect reservoir interior if oil analysis indicates sludge/varnish; test safety-related hydraulic components; review hose replacement plan |

---

### Pneumatic System Maintenance

#### Air Preparation (Filter-Regulator-Lubricator, FRL)

- **Filter**: removes particles and bulk liquid. A common general-purpose element is rated around 5–40 µm; coalescing filters (down to roughly 0.01 µm) remove oil aerosols for sensitive equipment. Replace elements by differential pressure or schedule, and drain bowls regularly.
- **Regulator**: sets working pressure. Check for creep (downstream pressure rising at zero flow), which indicates a damaged seat, and for setpoint drift.
- **Lubricator** (only if the equipment requires it): uses a pneumatic-grade oil at the manufacturer's drip rate. [Inference] Components that were originally lubricated generally must continue to be lubricated, because the lubricant washes out the factory grease.
- **Dryers**: refrigerated dryers reduce the pressure dew point to about +3 °C. Desiccant dryers reach −20 °C to −70 °C. A common guideline is a dew point at least about 10 °C below the lowest ambient temperature the lines see, to avoid condensation and freezing.
- **Air quality classes**: ISO 8573-1 classifies compressed air by particles, water and oil. Component manufacturers specify the class they require.

#### Leakage Management

Leaks in industrial compressed air systems are commonly cited as consuming a significant share (often quoted as 20–30%) of compressor output. This is an industry estimate that varies by plant.

**Detection methods**: ultrasonic leak detectors (which sense the high-frequency noise of turbulent leaks, commonly near 40 kHz), soap-solution testing, and pressure-decay tests on an isolated section.

**Pressure-decay leak estimate**

For an isolated section of volume $V$ whose pressure falls from $p_1$ to $p_2$ over time $t$, the approximate free-air leakage flow is:

$$Q_{leak} \approx \frac{V \cdot (p_1 - p_2)}{t \cdot p_{atm}}$$

with $p_{atm} \approx 1.013$ bar and temperature changes ignored.

**Example**: An isolated section holds $V = 50$ L. Pressure drops from 6.0 bar to 5.7 bar in 60 s.

$$Q_{leak} \approx \frac{50 \times 0.3}{60 \times 1.013} = 0.247\ \text{L/s} \approx 14.8\ \text{L/min (free air)}$$

#### Cylinders and Valves

- **Cylinders**: inspect rod for scoring, rust or pitting, which destroys rod wipers and seals. Check mounting alignment (side load shortens life), cushion adjustment, and flow control orientation (meter-out is typical for double-acting cylinders to stabilize motion).
- **Directional valves**: sticking spools result from moisture, varnish or lack of lubrication. Pilot-operated valves require a minimum pilot pressure, so low supply pressure can prevent shifting even when the coil is energized.
- **Silencers/mufflers**: clogged exhaust silencers restrict exhaust flow and slow cylinders, so replace them when dirty.
- **Tubing and fittings**: look for kinks, abrasion, UV-cracked tubing and loose push-in fittings.

**Theoretical cylinder force**

$$F = p \cdot A$$

Extension area: $A_{ext} = \frac{\pi D^2}{4}$. Retraction (annulus) area: $A_{ret} = \frac{\pi (D^2 - d^2)}{4}$, where $D$ is the bore diameter and $d$ is the rod diameter.

**Example**: bore 50 mm, rod 20 mm, supply 6 bar ($6\times10^5$ Pa).

- $A_{ext} = \frac{\pi (0.05)^2}{4} = 1.964\times10^{-3}\ \text{m}^2$, so $F_{ext} \approx 1178$ N.
- $A_{ret} = \frac{\pi (0.05^2 - 0.02^2)}{4} = 1.649\times10^{-3}\ \text{m}^2$, so $F_{ret} \approx 990$ N.

These are theoretical values before friction and back pressure. A force deficit relative to the calculated value points to low pressure, restricted supply, seal leakage or excess friction.

---

### Hydraulic System Maintenance

#### Fluid Selection, Level and Temperature

- **Viscosity** is the most critical fluid property. Common industrial grades are ISO VG 32, 46 and 68. Viscosity that is too low increases internal leakage and wear. Viscosity that is too high causes cavitation, high losses and sluggish cold starts.
- **Level**: low oil level promotes aeration and overheating. Check with the system in the state specified by the manufacturer, since cylinder positions change the reservoir level.
- **Temperature**: a typical target for mineral oil is roughly 40–50 °C, with sustained operation above about 60 °C generally avoided. [Inference] A commonly cited rule of thumb is that oxidation-driven oil life roughly halves for each 10 °C of sustained operation above about 60 °C; the real rate depends on the fluid and conditions.
- **Breathers**: use desiccant or filtered breathers sized for the reservoir air exchange. Replace them when the indicator shows saturation.

#### Contamination Control

**Particle cleanliness code, ISO 4406**: reports particle counts per mL of fluid as three range numbers, for particles ≥4 µm(c), ≥6 µm(c) and ≥14 µm(c). Each increase of one code number doubles the particle-count range.

| Code | Particles per mL |
| --- | --- |
| 21 | >10,000 to 20,000 |
| 20 | >5,000 to 10,000 |
| 19 | >2,500 to 5,000 |
| 18 | >1,300 to 2,500 |
| 17 | >640 to 1,300 |
| 16 | >320 to 640 |
| 15 | >160 to 320 |
| 14 | >80 to 160 |
| 13 | >40 to 80 |
| 12 | >20 to 40 |
| 11 | >10 to 20 |
| 10 | >5 to 10 |

A reading of **18/16/13** means 1,300–2,500 particles/mL at ≥4 µm(c), 320–640 at ≥6 µm(c), and 40–80 at ≥14 µm(c).

**Indicative target cleanliness codes** ([Inference] typical industry guidance; the component manufacturer's requirement overrides):

| Component Class | Typical Target |
| --- | --- |
| Servo valves | 16/14/11 |
| Proportional valves, piston pumps | 17/15/12 |
| Vane pumps, general directional valves | 18/16/13 |
| Gear pumps, basic cylinders | 19/17/14 to 20/18/15 |

**Filter performance**: the beta ratio $\beta_x$ is the number of particles of size $x$ upstream divided by the number downstream:

$$\beta_x = \frac{N_{upstream}}{N_{downstream}}, \qquad \eta_x = \left(1 - \frac{1}{\beta_x}\right)\times 100\%$$

For example, $\beta_x = 200$ gives 99.5% capture efficiency at size $x$, and $\beta_x = 1000$ gives 99.9%.

**Filter locations**

- **Suction strainer**: coarse protection for the pump. A clogged strainer causes cavitation.
- **Pressure filter**: protects sensitive downstream valves.
- **Return-line filter**: captures wear debris returning to the reservoir.
- **Off-line (kidney-loop) filtration**: continuously cleans and chills the oil, independent of the main circuit.

**Water contamination**: free or dissolved water causes corrosion, additive depletion and reduced film strength. [Inference] A common alarm guideline for mineral oil is about 500 ppm (0.05%), with limits depending on the fluid and manufacturer. Laboratory Karl Fischer titration quantifies water content.

**Oil sampling best practice**

- Sample from a consistent location, from a turbulent live zone (not from the reservoir bottom or a stagnant line), with the system at operating temperature.
- Use clean, pre-cleaned bottles and flush the sampling valve first.
- Typical analyses: particle count (ISO 4406), viscosity, water content, total acid number (TAN), elemental spectroscopy for wear metals.
- Trend results over time rather than judging a single sample.

#### Pumps, Motors, Valves, Cylinders

**Pump volumetric efficiency**

$$\eta_v = \frac{Q_{actual}}{Q_{theoretical}}, \qquad Q_{theoretical} = V_d \cdot n$$

where $V_d$ is displacement per revolution and $n$ is shaft speed.

**Example**: $V_d = 45$ cm³/rev at 1500 rpm gives $Q_{theoretical} = 45 \times 1500 = 67{,}500$ cm³/min = 67.5 L/min. A flow meter at working pressure reads 61.9 L/min.

$$\eta_v = \frac{61.9}{67.5} = 0.917 = 91.7\%$$

Internal slip is 5.6 L/min. If the pump's baseline was 95% (3.4 L/min slip), the extra slip indicates wear. [Inference] Many maintenance programs flag pumps for evaluation when volumetric efficiency falls roughly 5–10 percentage points below baseline; use the manufacturer's criteria where available. Use the measured shaft speed, since induction motor slip reduces speed under load.

**Heat from internal leakage and throttling**

Energy dissipated across a restriction (relief valve, worn spool, throttle) becomes heat:

$$P_{heat}\ [\text{kW}] = \frac{\Delta p\ [\text{bar}] \cdot Q\ [\text{L/min}]}{600}$$

Example: 20 L/min passing across a 100 bar pressure drop dissipates $\frac{100 \times 20}{600} = 3.33$ kW.

The upper-bound heating rate (no heat dissipation to surroundings) for an oil mass $m$ with specific heat $c_p$ is:

$$\frac{dT}{dt} = \frac{P_{heat}}{m \cdot c_p}$$

With 200 L of oil (≈174 kg at 0.87 kg/L) and $c_p \approx 1.9$ kJ/(kg·K), $m\,c_p \approx 330.6$ kJ/K. So $\frac{dT}{dt} = \frac{3.33}{330.6} \approx 0.010$ K/s, or about 0.6 K/min (≈36 K/h) in the absence of cooling. A system that has begun to overheat with no change in duty typically has a worsening internal leak or a failing cooler.

**Cylinder travel time**

$$v = \frac{Q}{A}, \qquad t = \frac{L}{v}$$

Example: 100 mm bore, 300 mm stroke, 20 L/min supply. $A = 7.854\times10^{-3}$ m², $Q = 3.333\times10^{-4}$ m³/s, so $v = 0.0424$ m/s and $t = 7.07$ s. If slip and leakage reduce effective flow by 10%, $t \approx 7.85$ s. A drift in measured travel time of this size is detectable by PLC supervision and indicates pump wear, cylinder piston-seal bypass or valve leakage.

**Valves**: spool sticking from varnish or fine contamination causes sluggish or incomplete shifting. Pressure-control valves (relief, reducing) can drift or chatter. Solenoid-operated valves are sensitive to low voltage and to debris in the pilot stage.

**Hoses**: inspect for cracks, blistering, abrasion, kinks, bulges near fittings, exposed reinforcement and leakage at crimps. Replace per the hose manufacturer's and standards' guidance (e.g., SAE J1273 recommendations) and on the basis of inspection results, not only age.

#### Accumulator Maintenance

An accumulator stores pressurized fluid against a nitrogen gas precharge.

- **Always** release hydraulic pressure on the fluid side before checking or adjusting the gas precharge. Charge only with dry nitrogen. Never use air or oxygen.
- Precharge is typically set to a fraction of the minimum working pressure (commonly around 80–90% for bladder-type accumulators; follow the manufacturer's chart).
- Precharge pressure changes with gas temperature. Using absolute temperatures and pressures:

$$p_2 = p_1 \cdot \frac{T_2}{T_1}$$

**Example**: precharge set to 90 bar gauge at 20 °C (293.15 K). Absolute pressure is $90 + 1.013 = 91.013$ bar. At 50 °C (323.15 K): $p_2 = 91.013 \times \frac{323.15}{293.15} = 100.33$ bar absolute ≈ 99.3 bar gauge. Check precharge at a stable, documented temperature, or correct for temperature using the manufacturer's data.

- Loss of precharge shows up as shorter pump-off cycles, pressure ripple, hammer and bladder damage.

---

### Condition Monitoring with the PLC

A PLC reads sensors continuously, so it can trend fluid power health at little added cost. Typical measurements:

| Signal | Sensor | PLC Interface | What It Reveals |
| --- | --- | --- | --- |
| System pressure | Pressure transmitter (4–20 mA or 0–10 V) | Analog input | Pump wear, relief setting drift, leaks |
| Oil temperature | RTD (Pt100) or thermocouple | Analog/RTD input | Cooling failure, internal leakage, overload |
| Oil level | Level transmitter or float switch | Analog or digital input | Leaks, aeration risk |
| Filter differential pressure | ΔP transmitter or ΔP switch | Analog/digital input | Element loading, bypass condition |
| Flow | Turbine/gear flow meter | Pulse/analog input | Pump slip, actuator speed |
| Cylinder position | Reed/proximity switch, magnetostrictive sensor | Digital/analog/fieldbus | Travel time, drift, stalling |
| Valve command and cycle count | Internal PLC data | PLC logic | Remaining valve life |
| Air supply pressure | Pressure transmitter | Analog input | Compressor/dryer/regulator faults, leaks |
| Motor current | Current transducer or drive data | Analog/fieldbus | Pump loading, bearing wear |

**Design guidance**

- Establish a **baseline** (travel times, pressures, temperatures, currents) when the machine is known to be healthy, and compare against it.
- Use **warning** and **alarm** levels separately: warnings schedule maintenance, alarms stop or restrict operation.
- Use **on-delay timers and hysteresis** on alarms to avoid nuisance trips from transients (pressure spikes, cold-start filter ΔP, oil sloshing).
- Include **wire-break and out-of-range detection** on 4–20 mA signals. NAMUR NE43 defines a valid measuring range of 3.8–20.5 mA with failure signaling at or below 3.6 mA or at or above 21 mA.
- Log trends in a historian or data logger, and publish key health indicators (e.g., via OPC UA or MQTT) to a Computerized Maintenance Management System (CMMS) for work-order generation.

(svg_diagram) Fluid power condition monitoring architecture:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" role="img" aria-label="Fluid Power Condition Monitoring Architecture (svg_diagram)">
<title>Fluid Power Condition Monitoring Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="420" fill="#ffffff" stroke="#999999" />
<text x="400" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Fluid Power Condition Monitoring Architecture (svg_diagram)</text>
<rect x="20" y="50" width="220" height="330" rx="8" fill="#eaf2fb" stroke="#3b6ea5" />
<text x="130" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Fluid Power Process</text>
<rect x="35" y="85" width="190" height="55" rx="5" fill="#ffffff" stroke="#3b6ea5" />
<text x="130" y="117" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Pump / Motor / Compressor</text>
<rect x="35" y="150" width="190" height="55" rx="5" fill="#ffffff" stroke="#3b6ea5" />
<text x="130" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Filters / Reservoir / Dryer</text>
<rect x="35" y="215" width="190" height="55" rx="5" fill="#ffffff" stroke="#3b6ea5" />
<text x="130" y="247" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Solenoid Valves / Manifold</text>
<rect x="35" y="280" width="190" height="55" rx="5" fill="#ffffff" stroke="#3b6ea5" />
<text x="130" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Cylinders / Actuators</text>
<rect x="290" y="50" width="190" height="330" rx="8" fill="#eef7ee" stroke="#4a8a4a" />
<text x="385" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Field Sensors</text>
<rect x="305" y="80" width="160" height="38" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="385" y="104" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Pressure transmitter</text>
<rect x="305" y="128" width="160" height="38" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="385" y="152" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Oil temperature (RTD)</text>
<rect x="305" y="176" width="160" height="38" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="385" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Level sensor</text>
<rect x="305" y="224" width="160" height="38" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="385" y="248" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Filter differential pressure</text>
<rect x="305" y="272" width="160" height="38" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="385" y="296" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Flow meter</text>
<rect x="305" y="320" width="160" height="38" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="385" y="344" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Position / reed switches</text>
<rect x="520" y="50" width="130" height="330" rx="8" fill="#fdf3e1" stroke="#c28a1e" />
<text x="585" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">PLC</text>
<text x="585" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Analog inputs</text>
<text x="585" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Scaling, filtering</text>
<text x="585" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Alarm logic</text>
<text x="585" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Trends, counters</text>
<text x="585" y="280" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Interlocks</text>
<text x="585" y="320" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Digital outputs</text>
<rect x="675" y="90" width="115" height="60" rx="5" fill="#f3eefb" stroke="#6b4aa5" />
<text x="732" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HMI / Alarms</text>
<rect x="675" y="190" width="115" height="60" rx="5" fill="#f3eefb" stroke="#6b4aa5" />
<text x="732" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Historian</text>
<rect x="675" y="290" width="115" height="60" rx="5" fill="#f3eefb" stroke="#6b4aa5" />
<text x="732" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">CMMS / Work Order</text>
<line x1="240" y1="215" x2="288" y2="215" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="480" y1="215" x2="518" y2="215" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="650" y1="120" x2="673" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="650" y1="220" x2="673" y2="220" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="650" y1="320" x2="673" y2="320" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<path d="M585,380 V405 H130 V382" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="357" y="398" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Digital outputs: valve solenoids, pump contactor</text>
</svg>

---

### Diagnostic PLC Programming Patterns

The following examples use IEC 61131-3 Structured Text. Function and type names (e.g., `TIME_TO_REAL`), retentive-memory declarations and I/O addressing vary by platform and PLC vendor, so adapt them to the target environment and test on a simulator before deploying.

#### Pattern 1: Cylinder Travel-Time Supervision

Measures the time between a motion command and the arrival sensor, flags timeouts, flags slow travel against a baseline, detects impossible sensor combinations, and counts strokes.

```pascal
FUNCTION_BLOCK FB_CylMonitor
VAR_INPUT
    xCmdExtend      : BOOL;
    xCmdRetract     : BOOL;
    xSensExtended   : BOOL;
    xSensRetracted  : BOOL;
    tTimeout        : TIME := T#3S;     // hard timeout for any stroke
    tBaseExt        : TIME := T#800MS;  // healthy extend time (commissioning baseline)
    tBaseRet        : TIME := T#700MS;  // healthy retract time
    rWarnPct        : REAL := 25.0;     // slow-travel warning threshold (% above baseline)
    xReset          : BOOL;
END_VAR
VAR_OUTPUT
    xFaultTimeout   : BOOL;
    xFaultSensors   : BOOL;
    xWarnSlowExt    : BOOL;
    xWarnSlowRet    : BOOL;
    tLastExt        : TIME;
    tLastRet        : TIME;
    udiStrokes      : UDINT;
END_VAR
VAR
    xMoving         : BOOL;
    tonTravel       : TON;
    rtArrExt        : R_TRIG;
    rtArrRet        : R_TRIG;
    tPrevElapsed    : TIME;
END_VAR

// A single cylinder cannot be at both ends at once
xFaultSensors := xSensExtended AND xSensRetracted;

// Supervise travel while a command is active and the target sensor is not yet reached
xMoving := (xCmdExtend AND NOT xSensExtended) OR (xCmdRetract AND NOT xSensRetracted);
tonTravel(IN := xMoving, PT := tTimeout);

// Arrival edges (qualified by the matching command)
rtArrExt(CLK := xCmdExtend AND xSensExtended);
rtArrRet(CLK := xCmdRetract AND xSensRetracted);

// TON.ET resets in the same scan that IN falls, so use the previous scan's elapsed time.
// tPrevElapsed > 0 filters out commands issued when the cylinder is already at the target.
IF rtArrExt.Q AND (tPrevElapsed > T#0S) THEN
    tLastExt   := tPrevElapsed;
    udiStrokes := udiStrokes + 1;
    xWarnSlowExt := TIME_TO_REAL(tLastExt) > TIME_TO_REAL(tBaseExt) * (1.0 + rWarnPct / 100.0);
END_IF;

IF rtArrRet.Q AND (tPrevElapsed > T#0S) THEN
    tLastRet   := tPrevElapsed;
    udiStrokes := udiStrokes + 1;
    xWarnSlowRet := TIME_TO_REAL(tLastRet) > TIME_TO_REAL(tBaseRet) * (1.0 + rWarnPct / 100.0);
END_IF;

IF tonTravel.Q THEN
    xFaultTimeout := TRUE;     // latched until reset
END_IF;

IF xReset THEN
    xFaultTimeout := FALSE;
    xWarnSlowExt  := FALSE;
    xWarnSlowRet  := FALSE;
END_IF;

tPrevElapsed := tonTravel.ET;
END_FUNCTION_BLOCK
```

**Output** (illustrative behavior for a cylinder with an 800 ms extend baseline and a 25% warning threshold):

| Scenario | `tLastExt` | `xWarnSlowExt` | `xFaultTimeout` |
| --- | --- | --- | --- |
| Healthy stroke | ≈ 0.80 s | FALSE | FALSE |
| Worn seal or weak supply, slow stroke | ≈ 1.15 s | TRUE (above 1.00 s) | FALSE |
| Sensor misaligned or valve stuck, no arrival within 3 s | not updated | unchanged | TRUE (latched) |
| Both sensors active at once | n/a | n/a | `xFaultSensors` = TRUE |

Travel-time resolution equals the PLC scan time, so this method suits time constants well above the scan cycle.

#### Pattern 2: 4–20 mA Scaling with Wire-Break Detection

```pascal
FUNCTION_BLOCK FB_AnalogIn
VAR_INPUT
    iRaw    : INT;                  // raw counts from the analog module
    iRawLo  : INT  := 0;            // counts at 4 mA (module dependent)
    iRawHi  : INT  := 27648;        // counts at 20 mA (module dependent)
    rEuLo   : REAL := 0.0;          // engineering value at 4 mA, e.g. 0 bar
    rEuHi   : REAL := 250.0;        // engineering value at 20 mA, e.g. 250 bar
END_VAR
VAR_OUTPUT
    rValue  : REAL;
    xFault  : BOOL;
END_VAR
VAR
    rSpan   : REAL;
    rFrac   : REAL;
END_VAR

rSpan := INT_TO_REAL(iRawHi - iRawLo);
rFrac := INT_TO_REAL(iRaw - iRawLo) / rSpan;

// NE43-style failure band: below 3.6 mA (-2.5 % of span) or above 21 mA (106.25 % of span)
xFault := (rFrac < -0.025) OR (rFrac > 1.0625);

IF NOT xFault THEN
    rValue := rEuLo + rFrac * (rEuHi - rEuLo);   // hold last good value on fault
END_IF;
END_FUNCTION_BLOCK
```

The scaling relationship is:

$$EU = EU_{lo} + \frac{I - 4}{16}\,(EU_{hi} - EU_{lo})$$

Raw count ranges for 4–20 mA differ between vendors and modules (some modules also provide hardware wire-break diagnostics), so confirm the module datasheet.

#### Pattern 3: Hydraulic Power Unit Supervision

```pascal
FUNCTION_BLOCK FB_HpuSupervisor
VAR_INPUT
    rOilTempC       : REAL;
    rOilLevelPct    : REAL;
    rSysPressBar    : REAL;
    rFilterDpBar    : REAL;
    xPumpRunning    : BOOL;
    xReset          : BOOL;
    rDpWarnBar      : REAL := 3.0;    // example: warn near the element's bypass setting
    rTempWarmC      : REAL := 35.0;   // ignore filter dP when oil is cold (high viscosity)
    rTempAlarmC     : REAL := 65.0;
    rLevelLowPct    : REAL := 20.0;
    rPressMinBar    : REAL := 100.0;  // minimum acceptable pressure while running
END_VAR
VAR_OUTPUT
    xWarnFilter     : BOOL;
    xAlarmOverTemp  : BOOL;
    xAlarmLowLevel  : BOOL;
    xAlarmLowPress  : BOOL;
    xTripPump       : BOOL;
END_VAR
VAR
    tonFilter       : TON;
    tonTemp         : TON;
    tonLevel        : TON;
    tonPressRun     : TON;
    tonPressLow     : TON;
END_VAR

// Filter dP warning: only when oil is warm, with delay to ignore transients
tonFilter(IN := (rFilterDpBar > rDpWarnBar) AND (rOilTempC > rTempWarmC), PT := T#10S);
xWarnFilter := tonFilter.Q;

// Over-temperature (latched)
tonTemp(IN := rOilTempC > rTempAlarmC, PT := T#5S);
IF tonTemp.Q THEN xAlarmOverTemp := TRUE; END_IF;

// Low level with long delay to ignore sloshing (latched)
tonLevel(IN := rOilLevelPct < rLevelLowPct, PT := T#10S);
IF tonLevel.Q THEN xAlarmLowLevel := TRUE; END_IF;

// Low pressure only after a start-up allowance
tonPressRun(IN := xPumpRunning, PT := T#5S);
tonPressLow(IN := tonPressRun.Q AND (rSysPressBar < rPressMinBar), PT := T#3S);
IF tonPressLow.Q THEN xAlarmLowPress := TRUE; END_IF;

// Reset only when the condition has cleared
IF xReset THEN
    IF NOT tonTemp.Q     THEN xAlarmOverTemp := FALSE; END_IF;
    IF NOT tonLevel.Q    THEN xAlarmLowLevel := FALSE; END_IF;
    IF NOT tonPressLow.Q THEN xAlarmLowPress := FALSE; END_IF;
END_IF;

// Software protective stop (not a safety function)
xTripPump := xAlarmOverTemp OR xAlarmLowLevel;
END_FUNCTION_BLOCK
```

Filter differential pressure rises when oil is cold because viscosity is high. That is why the filter warning is qualified by oil temperature. Many mechanical bypass indicators include a similar thermal lockout.

#### Pattern 4: Valve Cycle Counting for Usage-Based Maintenance

```pascal
FUNCTION_BLOCK FB_ValveCycleCounter
VAR_INPUT
    xCoil           : BOOL;                    // solenoid command signal
    udiServiceLimit : UDINT := 5000000;        // from valve datasheet life rating or plant policy
    xResetCount     : BOOL;                    // after valve replacement
END_VAR
VAR_OUTPUT RETAIN
    udiCycles       : UDINT;                   // retained across power cycles (platform dependent)
END_VAR
VAR_OUTPUT
    xServiceDue     : BOOL;
    rLifeUsedPct    : REAL;
END_VAR
VAR
    rtCoil          : R_TRIG;
END_VAR

rtCoil(CLK := xCoil);
IF rtCoil.Q THEN
    udiCycles := udiCycles + 1;
END_IF;

IF xResetCount THEN
    udiCycles := 0;
END_IF;

rLifeUsedPct := UDINT_TO_REAL(udiCycles) / UDINT_TO_REAL(udiServiceLimit) * 100.0;
xServiceDue  := udiCycles >= udiServiceLimit;
END_FUNCTION_BLOCK
```

Pump and motor run hours can be accumulated similarly with a one-minute pulse timer. Persist the counters in retentive memory so that a power cycle does not erase wear history.

---

### Systematic Troubleshooting Methodology

**Recommended six-step approach**

1. **Make safe.** Apply the isolation and verification sequence before touching components. Where live troubleshooting is unavoidable, use a defined, risk-assessed procedure.
2. **Gather information.** Ask the operator what changed and when. Read the HMI alarms, PLC diagnostics and trend history, and check recent maintenance and oil analysis results.
3. **Define the symptom precisely.** Quantify it. Is it slow, weak, noisy, hot, drifting, erratic or dead? Compare it with the baseline travel time, pressure, temperature and current.
4. **Form hypotheses and test the simplest and most likely first.** Check supply (air/oil level, pump running, valves open, pressure), then electrical (output LED, coil voltage, sensor state), then mechanical (jammed load, misalignment), then internal wear (leakage tests).
5. **Isolate with the half-split method.** Divide the system into halves (control side vs power side) and test the midpoint, e.g., "Is the solenoid shifting?" Manual overrides on valves separate PLC and electrical faults from fluid faults.
6. **Correct the root cause, verify and document.** Replacing a failed part without finding why it failed invites a repeat. For example, a failed pump is also a contamination or cavitation event that requires filter and suction checks. Record the symptom, cause, action and parts used.

```mermaid
flowchart TD
    A["Fault reported"] --> B["Make safe: isolate and release stored energy"]
    B --> C["Gather data: alarms, trends, operator input, recent changes"]
    C --> D["Restore energy safely for diagnosis"]
    D --> E{"PLC output ON and coil energized?"}
    E -- No --> F["Electrical or logic fault: check interlocks, forced states, output module, wiring, fuse, coil resistance"]
    E -- Yes --> G{"Valve shifts with manual override or audible click?"}
    G -- No --> H["Valve fault: low pilot pressure, stuck spool, weak coil, debris"]
    G -- Yes --> I{"Supply pressure and flow correct at the valve?"}
    I -- No --> J["Supply fault: pump, compressor, regulator, relief valve, filter, leaks, low fluid level"]
    I -- Yes --> K{"Actuator moves?"}
    K -- No --> L["Mechanical or internal fault: jammed load, seal bypass, cushion or flow control setting"]
    K -- Yes --> M{"Feedback sensor changes state?"}
    M -- No --> N["Sensor fault: alignment, wiring, sensor type, PLC input, filtering"]
    M -- Yes --> O["Performance fault: compare to baseline for speed, force, temperature"]
    F --> P["Repair and verify"]
    H --> P
    J --> P
    L --> P
    N --> P
    O --> P
    P --> Q["Find root cause, document, update PM or alarms"]
```

**Useful diagnostic techniques**

- **Pressure and flow tests**: gauges and a flow meter at test points isolate the pump, relief valve and downstream restrictions.
- **Thermal imaging**: a hot valve body or hot line (without a heat source) indicates fluid passing through a leak or restriction.
- **Ultrasonic inspection**: detects air leaks and internal leakage across valves.
- **Manual overrides and PLC output forcing**: separate control-side from power-side faults (with the safety caution noted earlier).
- **Substitution of known-good parts**: a quick check for coils, sensors and cartridge valves, provided the root cause is confirmed afterward.
- **Oscilloscope or logging of the coil and pressure signals**: reveals slow-shifting valves and voltage sag.

---

### Troubleshooting Guides

#### Pneumatic Symptoms

| Symptom | Likely Causes | Checks and Remedies |
| --- | --- | --- |
| Cylinder does not move | No supply pressure; valve not shifting; pilot pressure too low; blocked exhaust; load jam | Check gauge at valve; verify coil and manual override; check minimum pilot pressure; clear silencer; check mechanics |
| Cylinder slow | Low pressure; undersized or kinked tubing; flow control set too tight or installed backward; clogged silencer; worn seals | Check pressure at the cylinder during motion (not static); inspect flow controls; replace silencer; test seal leakage |
| Jerky or stick-slip motion | Dry or damaged seals; load variation; wrong flow-control method; low-friction needs | Use meter-out control; replace seals; check lubrication needs per manufacturer |
| Weak force | Low pressure; leaking piston seal; regulator creep or sag | Compare actual to calculated $F = pA$; measure pressure under load; seal bypass test |
| Water in lines/valves | Dryer failure; no condensate drainage; ambient temperature drops below dew point | Drain; check dryer dew point; add or repair auto-drains; slope lines to drop legs |
| Excess air consumption | Leaks; stuck-open valve; oversized exhaust flow | Leak survey; pressure-decay test; check for continuous venting |
| Regulator pressure creeps up | Damaged seat or diaphragm | Replace regulator or repair kit |
| Intermittent timeouts | Marginal sensor position; low supply during peak demand | Reposition sensor; log supply pressure at peak; check receiver and line sizing |

#### Hydraulic Symptoms

| Symptom | Likely Causes | Checks and Remedies |
| --- | --- | --- |
| No pressure | Pump not turning or wrong rotation; coupling failed; suction blocked; relief valve stuck open; low oil level | Verify motor rotation; inspect coupling; check suction strainer and level; test relief valve |
| Low pressure or low force | Worn pump (low $\eta_v$); relief set low or leaking; internal leakage in valve or cylinder | Measure flow and efficiency; verify relief setting; isolate and test branches |
| No or low flow, slow actuators | Pump wear; suction restriction; cold oil; internal leakage | Check inlet conditions; check temperature; measure pump output flow; compare cylinder travel time to baseline |
| Noisy pump (whine/knock) | Cavitation; aeration; clogged strainer; air in suction line; misalignment; worn bearings | Check oil level and viscosity; inspect suction line joints; replace strainer; check alignment |
| Oil overheating | Dirty or failed cooler; low oil level; excessive relief valve flow; internal leakage; wrong viscosity | Clean cooler; check cooler fan and water flow; check relief valve flow; check viscosity grade |
| Foamy or milky oil | Air ingress; low level; high return velocity; water contamination | Inspect suction fittings; fix return line; take oil sample for water content |
| Jerky actuator motion | Air in system; sticking valve; low accumulator precharge; cylinder binding | Bleed air; check valve spools; check precharge; check mechanical alignment |
| Cylinder drifts under load | Internal leakage in the piston seal or in a leaking directional or holding valve | Pressurize and block; observe drift versus spec; test holding valve; replace seals |
| Pressure spikes or hammer | Fast valve closure; no accumulator damping; failed accumulator | Slow valve shifting; add or recharge accumulator; adjust cushions |
| Excessive pressure | Relief valve failure or wrong setting; pressure compensator fault | Check relief and compensator; use a calibrated gauge |
| Rapid filter clogging | High ingression; component wear shedding debris; wrong filter | Oil analysis; inspect breather and seals; check pump and valve wear |
| Erratic proportional or servo valve behavior | Contaminated pilot stage; electrical drive fault; dither or calibration loss | Verify cleanliness code; check amplifier and command signal; replace pilot filter |

#### Electrical and PLC Interface Faults

| Symptom | Likely Causes | Checks and Remedies |
| --- | --- | --- |
| Output LED on, valve not shifting | Open coil; loose connector; low coil voltage; blown output protection downstream | Measure voltage at the coil; measure coil resistance; check connector and cable |
| Output LED off, command expected | Logic interlock not satisfied; output forced off; module fault; fuse | Check program state and force table; inspect module diagnostics and fuse |
| Valve shifts weakly or only sometimes | Voltage drop in long cable; coil overheating; contaminated armature | Measure voltage under load; check coil temperature; clean or replace valve |
| Repeated coil burnout | Stuck armature (for AC coils, high inrush stays on); overvoltage; overheating; moisture | Fix mechanical or pilot sticking; verify supply voltage; improve sealing |
| Sensor reads wrong state | Magnet or proximity out of range; wrong sensor type (PNP/NPN); wiring | Reposition; check LED on the sensor; check input module sinking/sourcing |
| Noisy or flickering input | EMI; poor shielding or grounding; contact bounce | Shielded cable; separate from power wiring; add input filter or debounce in logic |
| Analog value out of range | Wire break; blown loop power; wrong scaling; failed transmitter | Measure loop current; verify scaling; replace transmitter |

**Coil diagnostic example**: a 24 VDC, 4 W coil draws $I = P/V = 4/24 = 0.167$ A and has a cold resistance of roughly $R = V^2/P = 24^2/4 = 144\ \Omega$. A reading near 0 Ω suggests a shorted turn, and an open circuit suggests a broken winding. Copper resistance rises about 0.39% per °C, so a hot coil reads higher than a cold one. Compare against the nameplate or datasheet and consider temperature.

---

### Test Procedures

**Pneumatic pressure-decay leak test**

1. Isolate the section and fill it to working pressure.
2. Close the supply, record $p_1$, wait for time $t$ and record $p_2$.
3. Calculate $Q_{leak}$ using the formula in the pneumatic section, then compare it with the allowed value or previous results.

**Hydraulic pump flow and efficiency test**

1. Install a calibrated flow meter and pressure gauge in the pump discharge test circuit (with a loading valve downstream), following the machine manual.
2. Warm the oil to normal operating temperature.
3. Measure flow at several pressures (e.g., low, mid and rated). Compute $\eta_v = Q_{actual}/(V_d \cdot n)$ using the measured speed.
4. Compare with the baseline and datasheet curves.

**Cylinder internal leakage (bypass) test**

1. Extend (or retract) the cylinder against a mechanical stop or full stroke.
2. Disconnect or cap the blind-side or rod-side port per the procedure, pressurize the opposite side, and observe the leakage from the open port.
3. Compare to the manufacturer's allowable leakage, using safe procedures to prevent unintended motion.

**Relief valve setting check**

1. Install a calibrated gauge near the relief valve.
2. Slowly raise pressure by blocking an actuator or using a load valve, noting the cracking and full-flow pressures.
3. Reset only to the system's specified value, then lock the adjustment.

**Solenoid valve response time**

Log the PLC output rising edge versus the pressure-switch or position-sensor change. A response time that lengthens over months suggests coil weakening, spool sticking or reduced pilot pressure.

**Accumulator precharge check**

Release fluid-side pressure, connect a precharge gauge kit to the gas valve, read the nitrogen pressure with temperature noted and adjust per the manufacturer's procedure.

---

### Worked Examples

**Example 1: Slow hydraulic press extend stroke**

- **Symptom**: the press extend stroke time increased from 7.07 s to about 7.85 s over several months. This matches roughly a 10% reduction in effective flow ($7.07/0.9 \approx 7.85$ s).
- **Investigation**: oil temperature trend has risen by about 8 °C at the same duty. A flow test shows 61.9 L/min against a 67.5 L/min theoretical output, so $\eta_v = 91.7\%$ (baseline 95%).
- **Interpretation**: increased pump slip is converting energy to heat and reducing speed. Oil analysis shows a ISO 4406 code of 20/18/15, well above the target for the pump type, and wear metals are elevated.
- **Action**: change filters, correct the source of ingression (a failed breather), flush the oil, and either evaluate or replace the pump. Add PLC travel-time and temperature warnings so the next drift is caught earlier.

**Example 2: Pneumatic cylinder intermittent timeout fault**

- **Symptom**: a pick-and-place cylinder occasionally triggers `xFaultTimeout` at 3 s, with no consistent pattern.
- **Investigation**: logged `tLastExt` values vary 0.8–1.0 s normally, but supply pressure sags to 4.2 bar when a neighboring machine starts. Reed-switch position was marginal, and the sensor LED flickers near the end of stroke.
- **Interpretation**: both a marginal sensor mount and supply sag contribute.
- **Action**: reposition the sensor to the center of its detection window, add a local receiver or a larger supply line, and add a supply-pressure low warning to the PLC.

**Example 3: Repeated solenoid coil failures**

- **Symptom**: an AC solenoid valve coil burns out every few weeks.
- **Investigation**: the coil is energized but the valve armature does not fully seat, due to varnish and debris from poor air quality. With an unseated armature, an AC coil's inrush current persists.
- **Interpretation**: replacing the coil alone treats the symptom.
- **Action**: clean or replace the valve, fix the upstream filtration or dryer, and add a valve cycle counter and manifold inspection to the PM plan.

---

### Documentation, KPIs and Spare Parts

**Documentation to keep**

- Current fluid power schematics using ISO 1219 symbols, with component tags matching the PLC I/O list.
- Documented setpoints: relief valve settings, regulator pressures, accumulator precharge, flow-control positions, pressure-switch settings.
- Baseline readings: travel times, pressures, temperatures, motor currents, oil cleanliness codes.
- Maintenance history, oil analysis reports, and root-cause findings.
- Labeled test points, sample valves and lockout points.

**Reliability metrics**

- **Mean Time Between Failures**: $MTBF = \frac{\text{total operating time}}{\text{number of failures}}$
- **Mean Time To Repair**: $MTTR = \frac{\text{total repair time}}{\text{number of repairs}}$
- **Availability**:

$$A = \frac{MTBF}{MTBF + MTTR}$$

Example: $MTBF = 800$ h and $MTTR = 4$ h gives $A = \frac{800}{804} = 99.5\%$.

- **Overall Equipment Effectiveness (OEE)** combines availability, performance and quality. Fluid power faults mainly affect availability (stoppages) and performance (slow cycles).

**Spare parts strategy**: stock critical, long-lead or high-failure items (pilot valves, solenoid coils, filter elements, seal kits, hoses of common sizes, pressure transmitters and a spare pump or cartridge for critical machines). Keep stored seals and hoses in clean, cool, dark conditions, rotate stock, and handle open ports with caps and plugs.

---

### Common Mistakes and Best Practices

**Common mistakes**

- Working on a system before verifying zero energy, including accumulators and loaded cylinders.
- Replacing parts without finding the root cause (e.g., installing a new pump into contaminated oil).
- Pouring oil from open containers or using unfiltered fill carts, which adds particles and water.
- Measuring static pressure and concluding the system is healthy, when pressure under load and flow are what matter.
- Adjusting flow controls or relief valves to hide a wear problem, which can raise heat and accelerate failure.
- Using the wrong fluid, mixing incompatible oils or using incompatible seal materials.
- Ignoring cold-start effects when setting filter ΔP alarms.
- Leaving PLC outputs forced after troubleshooting.
- Not recording baselines, which makes later comparison guesswork.

**Best practices**

- Treat fluid cleanliness and temperature as primary maintenance targets.
- Use the PLC to trend travel times, pressures, temperatures and cycle counts, and set both warning and alarm levels.
- Standardize filter, breather, seal and hose replacement on documented intervals or measured condition.
- Train staff in lockout/tagout, stored-energy release and injection-injury awareness.
- Close every repair with documented root cause and a preventive action.

**Conclusion**

Reliable fluid power depends on controlling fluid condition, detecting degradation early and diagnosing faults methodically. Preventive schedules keep the fluid, filters, seals and valves in good condition. PLC-based supervision of travel times, pressures, temperatures and cycle counts turns hidden wear into visible trends. A structured troubleshooting approach that separates control-side, valve-side, supply-side and actuator-side faults finds root causes faster, with safe energy isolation underlying every step.

**Related Topics**

- ISO 4406 cleanliness targets and oil analysis interpretation
- Hydraulic filtration design and kidney-loop systems
- Compressed air system audits and leak management programs
- Proportional and servo-hydraulic valve diagnostics
- Accumulator safety and sizing
- Hydraulic and pneumatic circuit design with ISO 1219 symbols
- Predictive maintenance analytics and IIoT data pipelines (OPC UA, MQTT)
- CMMS integration and automated work-order generation
- Safety-rated fluid power control (safe pressure dump, valve monitoring)
- Reliability-centered maintenance (RCM) and failure modes and effects analysis (FMEA)