## Compressed Air Systems and Conditioning


### Overview

A **compressed air system** converts electrical energy into stored pneumatic energy, treats the air to a defined quality, and delivers it at a controlled pressure to pneumatic actuators, valves, tools, and instruments. For PLC-controlled machines, it is the energy supply for the pneumatic final control elements (cylinders, valve islands, grippers, vacuum ejectors, and process valve actuators).

A complete system has two halves:

- **Supply side:** the compressors, aftercoolers, receivers, dryers, filters, and condensate drains that generate and condition the air.
- **Demand side:** the distribution piping, point-of-use conditioning, and consuming equipment.

**Air conditioning** (also called air treatment) means removing water, oil, particles, and other contaminants to the quality that the downstream equipment requires. It is a design decision tied to a quality specification. It is not a default "dry and clean" setting.

**Key Points**

- Atmospheric air carries water vapor, dust, hydrocarbon vapors, and microorganisms. Compression concentrates all of them, and the compressor adds oil and wear particles.
- Water is the dominant contaminant. Compressing air multiplies the water vapor partial pressure by the compression ratio, so most of the vapor condenses as the air cools.
- Quality is specified by standardized purity classes (ISO 8573-1) covering particles, water (as pressure dew point), and oil.
- Treatment equipment adds pressure drop, consumes energy (dryer purge, heaters), and needs maintenance. Specify the quality needed, not the highest quality available.
- Pressure setpoint, leakage, and pressure drop dominate running cost. Electricity is commonly cited as the largest share of the life-cycle cost of a compressed air system [commonly cited; varies by installation].
- PLCs contribute through sequencing of multiple compressors, monitoring of pressure, flow, dew point, and filter condition, condensate drain supervision, and pneumatic dump (exhaust) valves for safe machine states.
- Compressed air stores substantial energy. Pressure vessels, piping, and hoses are governed by safety regulations that differ by jurisdiction.

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="760" height="390" font-family="Arial, Helvetica, sans-serif">
<title>Compressed Air Treatment Train (svg_diagram)</title>
<rect x="0" y="0" width="760" height="390" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Compressed Air Treatment Train (svg_diagram)</text>
<rect x="20" y="50" width="120" height="64" fill="#e3f2fd" stroke="#222222" stroke-width="2" />
<text x="80" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Compressor</text>
<text x="80" y="96" text-anchor="middle" font-size="11" fill="#222222">intake filter + airend</text>
<rect x="165" y="50" width="120" height="64" fill="#fff8e1" stroke="#222222" stroke-width="2" />
<text x="225" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Aftercooler</text>
<text x="225" y="96" text-anchor="middle" font-size="11" fill="#222222">+ separator</text>
<rect x="310" y="50" width="120" height="64" fill="#f1f8e9" stroke="#222222" stroke-width="2" />
<text x="370" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Wet receiver</text>
<text x="370" y="96" text-anchor="middle" font-size="11" fill="#222222">buffer + drain</text>
<rect x="455" y="50" width="120" height="64" fill="#fce4ec" stroke="#222222" stroke-width="2" />
<text x="515" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Pre-filter</text>
<text x="515" y="96" text-anchor="middle" font-size="11" fill="#222222">coalescing, 1 µm</text>
<rect x="600" y="50" width="120" height="64" fill="#e8eaf6" stroke="#222222" stroke-width="2" />
<text x="660" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Dryer</text>
<text x="660" y="96" text-anchor="middle" font-size="11" fill="#222222">refrig. or desiccant</text>
<line x1="140" y1="82" x2="163" y2="82" stroke="#222222" stroke-width="2" marker-end="url(#caArr)" />
<line x1="285" y1="82" x2="308" y2="82" stroke="#222222" stroke-width="2" marker-end="url(#caArr)" />
<line x1="430" y1="82" x2="453" y2="82" stroke="#222222" stroke-width="2" marker-end="url(#caArr)" />
<line x1="575" y1="82" x2="598" y2="82" stroke="#222222" stroke-width="2" marker-end="url(#caArr)" />
<text x="80" y="134" text-anchor="middle" font-size="10.5" fill="#555555">Hot, saturated,</text>
<text x="80" y="148" text-anchor="middle" font-size="10.5" fill="#555555">oil carry-over</text>
<text x="225" y="134" text-anchor="middle" font-size="10.5" fill="#555555">Cooled to ~35 °C,</text>
<text x="225" y="148" text-anchor="middle" font-size="10.5" fill="#555555">bulk water out</text>
<text x="370" y="134" text-anchor="middle" font-size="10.5" fill="#555555">Damps pulsation,</text>
<text x="370" y="148" text-anchor="middle" font-size="10.5" fill="#555555">settles condensate</text>
<text x="515" y="134" text-anchor="middle" font-size="10.5" fill="#555555">Removes oil aerosol,</text>
<text x="515" y="148" text-anchor="middle" font-size="10.5" fill="#555555">droplets, dust</text>
<text x="660" y="134" text-anchor="middle" font-size="10.5" fill="#555555">Sets the pressure</text>
<text x="660" y="148" text-anchor="middle" font-size="10.5" fill="#555555">dew point</text>
<path d="M720,82 L742,82 L742,232 L723,232" fill="none" stroke="#222222" stroke-width="2" marker-end="url(#caArr)" />
<rect x="600" y="200" width="120" height="64" fill="#fce4ec" stroke="#222222" stroke-width="2" />
<text x="660" y="228" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">After-filter</text>
<text x="660" y="246" text-anchor="middle" font-size="11" fill="#222222">particulate, 1 µm</text>
<rect x="455" y="200" width="120" height="64" fill="#f1f8e9" stroke="#222222" stroke-width="2" />
<text x="515" y="228" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Dry receiver</text>
<text x="515" y="246" text-anchor="middle" font-size="11" fill="#222222">peak demand buffer</text>
<rect x="310" y="200" width="120" height="64" fill="#fff8e1" stroke="#222222" stroke-width="2" />
<text x="370" y="228" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Distribution</text>
<text x="370" y="246" text-anchor="middle" font-size="11" fill="#222222">looped mains</text>
<rect x="165" y="200" width="120" height="64" fill="#e3f2fd" stroke="#222222" stroke-width="2" />
<text x="225" y="228" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Point of use</text>
<text x="225" y="246" text-anchor="middle" font-size="11" fill="#222222">FRL + dump valve</text>
<rect x="20" y="200" width="120" height="64" fill="#e8eaf6" stroke="#222222" stroke-width="2" />
<text x="80" y="228" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Actuator</text>
<text x="80" y="246" text-anchor="middle" font-size="11" fill="#222222">cylinder or tool</text>
<line x1="600" y1="232" x2="577" y2="232" stroke="#222222" stroke-width="2" marker-end="url(#caArr)" />
<line x1="455" y1="232" x2="432" y2="232" stroke="#222222" stroke-width="2" marker-end="url(#caArr)" />
<line x1="310" y1="232" x2="287" y2="232" stroke="#222222" stroke-width="2" marker-end="url(#caArr)" />
<line x1="165" y1="232" x2="142" y2="232" stroke="#222222" stroke-width="2" marker-end="url(#caArr)" />
<text x="660" y="284" text-anchor="middle" font-size="10.5" fill="#555555">Catches desiccant dust</text>
<text x="660" y="298" text-anchor="middle" font-size="10.5" fill="#555555">(PLC: filter ΔP)</text>
<text x="515" y="284" text-anchor="middle" font-size="10.5" fill="#555555">Stabilizes header</text>
<text x="515" y="298" text-anchor="middle" font-size="10.5" fill="#555555">pressure</text>
<text x="370" y="284" text-anchor="middle" font-size="10.5" fill="#555555">Pressure drop, leaks</text>
<text x="370" y="298" text-anchor="middle" font-size="10.5" fill="#555555">(PLC: PT, flow)</text>
<text x="225" y="284" text-anchor="middle" font-size="10.5" fill="#555555">Local filter, regulator,</text>
<text x="225" y="298" text-anchor="middle" font-size="10.5" fill="#555555">safe exhaust</text>
<text x="80" y="284" text-anchor="middle" font-size="10.5" fill="#555555">Consumes air at</text>
<text x="80" y="298" text-anchor="middle" font-size="10.5" fill="#555555">set pressure</text>
<rect x="20" y="322" width="700" height="50" fill="#f5f5f5" stroke="#888888" />
<text x="370" y="342" text-anchor="middle" font-size="11" fill="#222222">PLC monitoring points: header pressure (PT), filter ΔP, pressure dew point, flow, compressor run/fault,</text>
<text x="370" y="360" text-anchor="middle" font-size="11" fill="#222222">drain faults, kWh. PLC outputs: compressor sequencing, dryer enable, dump valve, alarms.</text>
</svg>

The ordering of treatment stages matters. Bulk water is removed first (aftercooler separator and receiver), oil aerosol and droplets next (coalescing filter), then the vapor (dryer), and finally dust that the dryer itself may release (after-filter).

### Fundamentals of Compressed Air

#### Pressure, Flow, and Reference Conditions

**Gauge pressure** is measured relative to the atmosphere, and **absolute pressure** includes it:

$$p_{abs}=p_{gauge}+p_{atm}$$

with $p_{atm}\approx1.013$ bar at sea level. Gas laws require absolute pressure and absolute temperature (kelvin).

| Quantity | Conversion |
| --- | --- |
| Pressure | $1\ \text{bar}=100\ \text{kPa}=14.50\ \text{psi}$ |
| Volume flow | $1\ \text{m}^3/\text{min}=16.67\ \text{l/s}=35.31\ \text{cfm}$ |
| Volume flow | $1\ \text{l/s}=2.119\ \text{cfm}=60\ \text{l/min}$ |
| Temperature | $T\,[\text{K}]=T\,[^\circ\text{C}]+273.15$ |

**Free air delivery (FAD)** is the compressor output expressed as the volume of air at intake conditions. Gas volumes change with pressure and temperature, so flow figures are meaningless without a stated basis. Common bases include:

- **ISO 1217 intake conditions:** acceptance-test intake conditions for displacement compressors (approximately 1 bar absolute, 20 °C, dry air).
- **ANR (standard reference atmosphere, ISO 8778):** 20 °C, 100 kPa, 65% relative humidity. Widely used for pneumatic component data.
- **Normal liter (Nl):** 0 °C and 1.01325 bar, dry.
- **SCFM:** reference conditions vary by manufacturer.

Always confirm the reference basis when comparing compressor and component data.

#### Ideal Gas Behavior

For a fixed mass of air at constant temperature (Boyle's law):

$$p_1V_1=p_2V_2$$

The conversion of an actual (compressed) volume to free air volume at an absolute pressure $p_{abs}$:

$$V_{free}=V_{actual}\,\frac{p_{abs}}{p_{atm}}$$

with a further correction by $T_{ref}/T$ when the air temperature differs from the reference temperature.

#### Compression Temperature and Power

Ideal (isentropic) compression from absolute pressure $p_1$ and temperature $T_1$ to $p_2$ raises the temperature to:

$$T_2=T_1\left(\frac{p_2}{p_1}\right)^{\frac{\gamma-1}{\gamma}}\qquad\gamma\approx1.4$$

The minimum theoretical power (isothermal compression, with perfect heat removal) for an intake flow $\dot V_1$:

$$P_{iso}=p_1\dot V_1\ln\left(\frac{p_2}{p_1}\right)$$

The isentropic (adiabatic, no heat removal) power:

$$P_{is}=\frac{\gamma}{\gamma-1}\,p_1\dot V_1\left[\left(\frac{p_2}{p_1}\right)^{\frac{\gamma-1}{\gamma}}-1\right]$$

Real compressors approach the isothermal limit through intercooling, oil injection, or water cooling.

**Example:** A compressor ingests $\dot V_1=0.1$ m³/s (6 m³/min) of air at 30 °C ($T_1=303.15$ K) and compresses it to $p_2=8$ bar absolute ($p_1=1.013$ bar, a ratio of about 7.9; use 8 for round numbers).

$$T_2=303.15\times8^{0.2857}\approx303.15\times1.811\approx549\ \text{K}\approx276\ ^\circ\text{C}$$



$$P_{iso}=101.3\ \text{kPa}\times0.1\ \text{m}^3/\text{s}\times\ln(8)\approx21.1\ \text{kW}$$



$$P_{is}=3.5\times101.3\times0.1\times(1.811-1)\approx28.8\ \text{kW}$$

Real packaged compressors typically draw roughly 6–7.5 kW per m³/min of FAD at about 7 bar [typical benchmark; varies by type, size, and load], so this 6 m³/min machine draws about 36–45 kW. The gap between the 21 kW isothermal minimum and the actual input is why part-load control and waste heat recovery matter. Discharge temperatures of real machines are much lower than the 276 °C adiabatic figure because of oil cooling, staging, and intercooling.

### Contaminants and Air Quality Standards

#### Contaminant Sources and Effects

| Contaminant | Source | Effect on Pneumatic and Process Equipment |
| --- | --- | --- |
| Water vapor and liquid water | Ambient humidity, concentrated by compression | Corrosion, washout of lubricant, freezing in cold lines, valve sticking, sensor and instrument error, microbial growth |
| Oil (aerosol, liquid, vapor) | Compressor lubricant carry-over, ambient hydrocarbon vapors | Seal swelling, valve and orifice fouling, product contamination, contaminated downstream filters |
| Solid particles | Ambient dust, rust and scale from pipes, wear debris, desiccant dust | Abrasion, blocked nozzles and vacuum ejector orifices, sticking spool valves |
| Gases and vapors | Intake pollutants (solvents, exhaust fumes, CO, CO₂, acids) | Odors, corrosion, product contamination, health hazard if used as breathing air |
| Microorganisms | Warm, wet receivers, drains, and piping | Spoilage in food and pharmaceutical contact, biofilm in pipework |

Compressed air treated for general pneumatics is **not** breathing air. Breathing air requires purpose-designed systems and separate standards.

#### Water Vapor and Dew Point

**Relative humidity** $\phi$ is the ratio of water vapor partial pressure $p_v$ to the saturation pressure $p_{sat}(T)$ at the air temperature:

$$\phi=\frac{p_v}{p_{sat}(T)}$$

The **dew point** is the temperature at which air at a given vapor pressure becomes saturated and starts to condense water. The **pressure dew point (PDP)** is the dew point measured at the actual line pressure. It is the specification quantity for compressed air. The **atmospheric dew point** refers to the same air expanded to atmospheric pressure, which is a much lower temperature.

The humidity ratio (mass of vapor per mass of dry air) is:

$$w=0.622\,\frac{p_v}{p-p_v}$$

When air is compressed with no condensation, the vapor partial pressure rises in proportion to the total pressure:

$$p_{v,2}=p_{v,1}\,\frac{p_2}{p_1}$$

Whenever $p_{v,2}$ exceeds the saturation pressure at the post-compression temperature, the excess water condenses.

| Temperature | Saturation Vapor Pressure | Saturated Water Content (at atmospheric pressure) |
| --- | --- | --- |
| 40 °C | 7.38 kPa | 51.1 g/m³ |
| 35 °C | 5.63 kPa | 39.6 g/m³ |
| 30 °C | 4.25 kPa | 30.4 g/m³ |
| 25 °C | 3.17 kPa | 23.1 g/m³ |
| 20 °C | 2.34 kPa | 17.3 g/m³ |
| 10 °C | 1.23 kPa | 9.4 g/m³ |
| 3 °C | 0.76 kPa | 5.9 g/m³ |
| 0 °C | 0.61 kPa | 4.85 g/m³ |
| −20 °C (over ice) | 0.103 kPa | 0.88 g/m³ |
| −40 °C (over ice) | 0.0128 kPa | 0.12 g/m³ |
| −70 °C (over ice) | 0.00026 kPa | 0.0028 g/m³ |

**Example:** A compressor delivers FAD of $0.1$ m³/s (6 m³/min) from ambient air at 30 °C and 70% relative humidity, compresses it to 8 bar absolute, and its aftercooler brings the air to 35 °C.

Intake vapor pressure: $p_{v,1}=0.70\times4.25=2.97$ kPa, so the humidity ratio is:

$$w_1=0.622\times\frac{2.97}{101.3-2.97}\approx0.0188\ \text{kg/kg}$$

After the aftercooler the air is saturated at 35 °C and 800 kPa, so:

$$w_2=0.622\times\frac{5.63}{800-5.63}\approx0.0044\ \text{kg/kg}$$

Dry air mass flow at intake: the dry-air partial pressure is about $101.3-2.97=98.35$ kPa, giving a density of about $1.13$ kg/m³ and a mass flow $\dot m_{dry}\approx0.113$ kg/s. The condensate rate is:

$$\dot m_{cond}=\dot m_{dry}(w_1-w_2)\approx0.113\times0.0144\approx0.00163\ \text{kg/s}\approx5.9\ \text{kg/h}$$

That is about 5.9 liters per hour from a single 6 m³/min compressor, so drains must work reliably. The air leaving at 35 °C and 8 bar still carries about $0.113\times0.0044\times3600\approx1.8$ kg/h of vapor. A refrigerated dryer that cools the air to 3 °C ($p_{sat}\approx0.76$ kPa) lowers $w$ to about $0.0006$ kg/kg and removes roughly another 1.5 kg/h.

**Pressure dew point versus atmospheric dew point:** The 3 °C PDP air carries a vapor pressure of 0.76 kPa at 8 bar. Expanded to atmospheric pressure, the vapor pressure falls by the pressure ratio to about $0.76/8\approx0.095$ kPa, which corresponds to an atmospheric dew point near −21 °C. Specifications must state which dew point applies.

**Freezing margin rule of thumb:** The PDP should be at least about 10 K below the lowest temperature to which any section of piping or equipment is exposed, so that no condensation or ice forms [common guidance; consult the standard or component manufacturer].

#### ISO 8573-1 Purity Classes

ISO 8573-1:2010 classifies compressed air purity for **particles**, **water**, and **oil**. A purity designation is written as the three class numbers in order (for example, ISO 8573-1:2010 [2:4:2] means particle class 2, water class 4, oil class 2). Other parts of the ISO 8573 series define test methods (oil aerosol, humidity, particles, oil vapor, gaseous contaminants, microbiological contaminants, solid particle mass concentration, and liquid water).

**Water classes (pressure dew point):**

| Class | Pressure Dew Point |
| --- | --- |
| 0 | More stringent than Class 1, as specified by the user or supplier |
| 1 | ≤ −70 °C |
| 2 | ≤ −40 °C |
| 3 | ≤ −20 °C |
| 4 | ≤ +3 °C |
| 5 | ≤ +7 °C |
| 6 | ≤ +10 °C |
| 7 | Liquid water content ≤ 0.5 g/m³ |
| 8 | 0.5 < liquid water ≤ 5 g/m³ |
| 9 | 5 < liquid water ≤ 10 g/m³ |

**Oil classes (total oil: aerosol, liquid, and vapor):**

| Class | Total Oil Concentration |
| --- | --- |
| 0 | More stringent than Class 1, as specified by the user or supplier |
| 1 | ≤ 0.01 mg/m³ |
| 2 | ≤ 0.1 mg/m³ |
| 3 | ≤ 1 mg/m³ |
| 4 | ≤ 5 mg/m³ |

**Solid particle classes (particles per m³ in each size band):**

| Class | 0.1–0.5 µm | 0.5–1.0 µm | 1.0–5.0 µm |
| --- | --- | --- | --- |
| 1 | ≤ 20,000 | ≤ 400 | ≤ 10 |
| 2 | ≤ 400,000 | ≤ 6,000 | ≤ 100 |
| 3 | Not specified | ≤ 90,000 | ≤ 1,000 |
| 4 | Not specified | Not specified | ≤ 10,000 |
| 5 | Not specified | Not specified | ≤ 100,000 |

Classes 6 and 7 specify mass concentration instead of particle counts (up to about 5 and 10 mg/m³ respectively). Class 0 is **not** "zero contamination." It is a user-defined, more demanding specification that must be verified by testing. An "oil-free" compressor certified to Class 0 still draws in ambient contaminants, so downstream treatment is still required.

**Typical targets (verify against component data sheets and applicable standards):**

| Application | Typical Target [particle:water:oil] | Typical Treatment |
| --- | --- | --- |
| General plant air and tools | About 6–7:4:4 | Water separator, 5 µm filter, refrigerated dryer |
| Pneumatic automation (cylinders, valve islands) | About 6:4:3–4 or better | Coalescing and particulate filtration, refrigerated dryer, point-of-use filter regulator |
| Outdoor or unheated lines in cold climates | Water class 2–3 | Desiccant dryer, dew point margin to the minimum ambient |
| Instrument air | Per instrument and site specification (for example, ISA-7.0.01: dew point at least 10 K below the minimum ambient, particles ≤ 40 µm, low oil content) [verify edition] | Desiccant dryer, fine filtration |
| Spray painting, precision instrumentation | About 2:4:2 or better, oil-free preferred | Oil-free compressor, fine filtration, carbon adsorber if vapor matters |
| Food and beverage contact | Follow the applicable food-safety code | Oil-free air or Class 1 oil, sterile filtration where required |

### Compressors

#### Compressor Types

| Type | Typical Size | Typical Pressure | Characteristics |
| --- | --- | --- | --- |
| Reciprocating (piston), single-stage | Small to medium | To about 8–10 bar | Low cost, intermittent duty typical for small units, pulsating flow, higher oil carry-over potential |
| Reciprocating, two-stage | Small to large | To about 12–15 bar and above | Better efficiency through intercooling, higher pressure capability |
| Rotary screw, oil-flooded | Small to very large | About 7–13 bar | Continuous duty, smooth flow, oil injected for sealing and cooling, requires oil separation |
| Rotary screw, oil-free | Medium to large | About 7–10 bar | No oil in the compression chamber, higher cost, used where oil-free air is required |
| Scroll | Small | Typically up to about 10 bar | Quiet, compact, oil-free versions available |
| Rotary vane | Small to medium | About 7–10 bar | Simple, relatively quiet, lubricated |
| Centrifugal (dynamic) | Large | About 7–10 bar | High volume at constant pressure, surge limits at low flow, oil-free |

Typical ranges above vary by manufacturer. Always take capacity, pressure, and specific energy from the data sheet.

#### Capacity Control Methods

| Method | Behavior | Notes |
| --- | --- | --- |
| Start/stop | Motor stops when the cut-out pressure is reached | Suits small compressors only; limits motor starts per hour, so it needs a large receiver |
| Load/unload | Compressor keeps running but unloads (inlet closed) at cut-out pressure | Unloaded compressors still draw significant power, often a quarter to a third of full-load power for oil-flooded screws [typical] |
| Inlet modulation | Inlet throttling varies flow | Wide pressure control but poor part-load efficiency |
| Variable speed drive (VSD) | Motor speed follows demand | Efficient at part load, minimum speed limit, ideal as the "trim" machine in a group |
| Multi-compressor sequencing | A controller stages several machines in and out | Base-load fixed-speed machines plus one VSD trim machine is a common arrangement |

A narrow pressure band between cut-in and cut-out saves energy, because every unnecessary bar of discharge pressure raises compressor power. A rule of thumb is that each 1 bar reduction in system pressure reduces compressor energy by roughly 6–8% [commonly cited; varies by compressor type and control mode].

#### Sizing Pneumatic Demand

Estimate actual demand as the sum of each consumer's free air consumption, adjusted for the fraction of time it operates simultaneously, plus allowances for leakage and expansion.

**Cylinder consumption:** For a double-acting cylinder with bore $D$, rod diameter $d$, stroke $L$, and gauge supply pressure $p_g$:

$$V_{free,cycle}=\frac{\pi}{4}\left[D^2+(D^2-d^2)\right]L\,\frac{p_g+p_{atm}}{p_{atm}}$$

This ignores dead volume, tubing, and valve volumes, which add to consumption.

**Example:** A 63 mm bore cylinder with a 25 mm rod and 200 mm stroke operates at 6 bar gauge at 30 cycles per minute.

Extend volume: $\frac{\pi}{4}(0.063)^2(0.2)\approx0.623$ L. Retract volume: $\frac{\pi}{4}(0.063^2-0.025^2)(0.2)\approx0.525$ L. Swept volume per cycle: about 1.149 L. Pressure ratio: $(6+1.013)/1.013\approx6.92$.

$$V_{free,cycle}\approx1.149\times6.92\approx7.95\ \text{L}$$



$$\dot V_{free}=7.95\times\frac{30}{60}\approx3.98\ \text{l/s}\approx0.24\ \text{m}^3/\text{min}$$

**Example (plant demand):**

| Consumer | Quantity | Consumption Each | Simultaneity Factor | Contribution |
| --- | --- | --- | --- | --- |
| 63 mm cylinders, 30 cycles/min | 8 | 3.98 l/s | 0.8 | 25.5 l/s |
| Blow-off nozzles | 2 | 4.0 l/s | 0.5 | 4.0 l/s |
| Vacuum ejectors | 4 | 1.2 l/s | 0.75 | 3.6 l/s |

Subtotal: $33.1$ l/s. Add 15% for leakage: $38.0$ l/s. Add 20% for future expansion: about $45.6$ l/s. A compressor with a FAD of at least about 46 l/s (about 2.8 m³/min, or 97 cfm) at the working pressure is needed. If a heatless desiccant dryer is used, its purge air must be added to the demand.

### Aftercoolers and Receivers

#### Aftercoolers

An **aftercooler** cools the air leaving the compressor to a temperature a few kelvin above the cooling medium (a typical approach is roughly 5–15 K [varies by design]). Cooling condenses most of the water vapor, and a **moisture separator** (centrifugal or baffle type) with an automatic drain removes it. Air-cooled units use a fan and finned core. Water-cooled units use a shell-and-tube or plate heat exchanger and need clean cooling water with flow monitoring.

Most of the electrical energy input to a compressor is rejected as heat, and a large part of it can be recovered as hot water or warm air for space heating or process use [typical for oil-flooded screw packages; recovery fraction depends on the installation].

#### Air Receivers

An **air receiver** (a pressure vessel) provides:

- Storage to cover short peaks above compressor capacity.
- Pulsation damping and a stable header pressure.
- Reduced compressor cycling.
- Condensate settling when installed after the aftercooler (a **wet receiver**).

A **dry receiver** installed after the dryer buffers demand fluctuations with treated air so the dryer sees a steadier flow.

**Sizing for a peak demand:** To cover an excess demand $Q$ (free air) for a time $t$ while pressure falls from $p_{hi}$ to $p_{lo}$:

$$V=\frac{Q\,t\,p_{atm}}{p_{hi}-p_{lo}}$$

**Example:** Peak demand exceeds compressor capacity by 30 l/s for 20 s. Allowed pressure fall: 7.5 bar to 6.6 bar gauge (0.9 bar).

$$V=\frac{30\times20\times1.013}{0.9}\approx675\ \text{L}$$

Select the next standard receiver size, for example 800 or 1000 L.

**Sizing to limit compressor cycling:** For a load/unload compressor of capacity $Q_c$, the shortest cycle occurs at about 50% load, and the minimum cycle time is $t_{min}=4V\Delta p/(Q_cp_{atm})$. Rearranged:

$$V=\frac{Q_c\,p_{atm}\,t_{min}}{4\,\Delta p}$$

**Example:** A 50 l/s compressor with a 0.6 bar control band and a minimum cycle time of 60 s needs:

$$V=\frac{50\times1.013\times60}{4\times0.6}\approx1266\ \text{L}$$

A common rule of thumb for load/unload control is roughly 3–5 US gallons of receiver per cfm of compressor capacity (about 24–40 L per l/s) [rule of thumb; follow the compressor manufacturer's guidance].

**Receiver safety essentials:** a certified safety relief valve sized for the full compressor output with no isolation valve between compressor and valve, a pressure gauge, a drain (automatic where possible), an inspection access, and periodic inspection as required by local pressure equipment regulations.

### Air Dryers

| Dryer Type | Typical Pressure Dew Point | Principle | Main Considerations |
| --- | --- | --- | --- |
| Refrigerated (non-cycling or cycling) | About +3 °C (ISO water class 4) to +10 °C | Cools air in a heat exchanger, condensate is separated | Low running cost, cannot go much below +2 °C because of ice formation, inlet temperature and flow derating |
| Desiccant, heatless (pressure swing) | −40 °C, −70 °C available | Twin towers, one adsorbs while the other is regenerated with a portion of dried air | Purge air consumption typically 15–20% of rated flow [typical], simple, valve cycling |
| Desiccant, externally or internally heated | −40 °C | Heater assists regeneration | Lower purge air loss than heatless, heater energy, more complex |
| Desiccant, blower purge | −40 °C | Heated ambient air blown through the regenerating bed | Very low compressed air loss, higher cost and complexity |
| Heat of compression (HOC) | About −20 °C to −40 °C [varies] | Uses hot discharge air from an oil-free compressor to regenerate | Very low regeneration energy, requires suitable compressor, performance depends on load |
| Membrane | Depends on flow and sweep | Water vapor permeates through hollow fibers | Small flows and point of use, no moving parts, consumes sweep air |
| Deliquescent | Limited depression below inlet temperature (order of 10 K) [vendor dependent] | Salt tablets dissolve while absorbing moisture | Consumable media, corrosive condensate, sensitive to inlet temperature |

**Refrigerated dryers** protect the air only down to the freezing point of water, so they are unsuitable where lines run below that point. Cycling-type units use thermal mass to cut energy when load is light.

**Desiccant dryers** use activated alumina, silica gel, or molecular sieve. They can supply very low dew points but must be protected from liquid water and oil carry-over, which can foul the desiccant. A coalescing pre-filter is essential, and a particulate after-filter is needed to catch desiccant dust. **Dew point dependent switching** (demand control) extends the adsorption cycle based on measured dew point and lowers purge energy.

**Example (heatless desiccant purge):** The plant needs 100 l/s of dried air. With a purge of 15% of inlet flow:

$$Q_{inlet}=\frac{100}{1-0.15}\approx117.6\ \text{l/s}$$

The purge consumes about 17.6 l/s of compressed air. At a specific energy of about 0.108 kWh/m³ (roughly 6.5 kW per m³/min), the purge costs about $17.6\times3.6\times0.108\approx6.8$ kW continuously. This is why refrigerated dryers are preferred wherever +3 °C is acceptable.

```mermaid
flowchart TD
    A["Define application air quality: ISO 8573-1 class for particles, water, and oil"] --> B{"Is a pressure dew point below +3 °C needed, or are lines exposed to freezing?"}
    B -- "No" --> C["Refrigerated dryer, pressure dew point about +3 °C"]
    B -- "Yes" --> D{"Required pressure dew point"}
    D -- "-40 °C" --> E["Desiccant dryer: heatless, heated, blower purge, or heat of compression"]
    D -- "-70 °C" --> F["Desiccant dryer with molecular sieve; confirm capability with the vendor"]
    D -- "Small flow at one machine" --> G["Membrane dryer at the point of use"]
    C --> H{"Is oil vapor or very low oil content required?"}
    E --> H
    F --> H
    G --> H
    H -- "Yes" --> I["Coalescing filter upstream of the dryer, activated carbon adsorber downstream; consider an oil-free compressor"]
    H -- "No" --> J["Coalescing filter upstream of the dryer"]
    I --> K["Particulate after-filter downstream of any desiccant dryer"]
    J --> K
    K --> L["Instrument dew point, filter differential pressure, header pressure, and flow for the PLC"]
```

### Filtration

| Filter Type | Removes | Typical Rating (vendor naming varies) | Notes |
| --- | --- | --- | --- |
| Water separator (centrifugal) | Bulk liquid water, large droplets | Not a fine filter | Installed after the aftercooler and at branch lines |
| Particulate (general purpose) | Dust and solid particles | About 3–5 µm | Protects downstream components |
| Coalescing | Oil aerosol and fine water droplets, fine solids | About 1 µm to 0.01 µm | Aerosols merge into droplets that drain from the bowl |
| Activated carbon adsorber | Oil vapor and odors | Vapor, not liquid | Must follow a coalescing filter, saturates over time and cannot be regenerated, performs poorly in wet air |
| Dust (after-filter) | Desiccant dust and fine particles | About 1 µm or finer | Required downstream of desiccant dryers |
| Sterile | Microorganisms | About 0.01 µm [vendor-specific] | Food, pharmaceutical, and medical uses |

**Order of installation:** water separator, then a coalescing pre-filter, then the dryer, then a particulate after-filter, and then (if oil vapor must be removed) a carbon adsorber. Carbon placed upstream of the coalescing filter is quickly saturated by oil liquid and aerosol.

**Differential pressure:** A clean element typically shows a small differential pressure (on the order of 0.1–0.2 bar at rated flow [typical]), and it rises as the element loads up. Elements are commonly replaced at a differential pressure of about 0.5–0.7 bar or at a fixed interval (often 12 months), whichever comes first [typical; follow the manufacturer]. Because differential pressure depends strongly on flow, comparisons should be made at a reference flow:

$$\Delta p_{norm}\approx\Delta p\left(\frac{Q_{ref}}{Q}\right)^2$$

This is an approximation, since the exponent depends on the element design.

### Condensate Management

Condensate forms at the aftercooler, receivers, dryers, filters, and low points of the piping. If it is not removed, it collects and is carried downstream.

| Drain Type | Operation | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Manual | Operator opens a valve | No power, no parts | Unreliable, often left open and wasting air |
| Timer-controlled solenoid | Opens for a fixed time at fixed intervals | Simple, PLC-controllable | Wastes air if set long, fails to drain if blocked, no feedback |
| Float (mechanical) | Float opens a valve at a set level | No electrical supply | Prone to dirt blockage, can fail open or closed |
| Electronic level-sensing (zero-loss) | Capacitive sensor opens the valve only when condensate is present | No air loss, alarm output available | Needs power, sensor and valve maintenance |

An electronic zero-loss drain with an alarm contact is the preferred choice for PLC supervision. A drain that fails closed floods the filter or receiver, and one that fails open wastes compressed air.

**Condensate disposal:** Condensate from lubricated compressors is an oil-in-water emulsion. It must not be discharged to a sewer without treatment. An **oil-water separator** with an activated carbon polishing stage is a typical solution. Discharge limits for oil content vary by jurisdiction [verify local regulations].

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Draining: Level high or drain interval elapsed
    Draining --> Verify: Minimum open time met and level clear, or maximum open time reached
    Verify --> Idle: Level clear after settle time
    Verify --> Draining: Level still high and retries below limit
    Verify --> Fault: Level still high and retries at limit
    Fault --> Idle: Fault reset by operator
```

### Distribution Piping

#### Layout

- Use a **ring (loop) main** where practical. Air reaches a consumer from two directions, which lowers pressure drop and stabilizes pressure under varying loads. Dead-end branches are acceptable for small, isolated demand.
- Slope mains roughly 1% in the direction of flow, with **drain legs** (drip legs) with automatic drains at low points and ends of lines.
- Take branch lines off the **top** of the main through a gooseneck or tee, so condensate does not run into the branches.
- Install isolation valves so that sections can be shut down for maintenance and leak testing.
- Keep pipe runs straight and minimize fittings. Each elbow or tee adds an equivalent length of straight pipe [take values from the vendor's tables].

#### Materials

| Material | Notes |
| --- | --- |
| Aluminum (anodized or purpose-made systems) | Corrosion-free, lightweight, easy to modify, common in modern installations |
| Stainless steel | Corrosion-resistant, higher cost, used where purity is critical |
| Copper | Corrosion-resistant, good for smaller diameters |
| Galvanized or black steel | Can corrode and shed rust and scale, particularly with wet air |
| Composite and polymer systems rated for compressed air | Only types certified for compressed air by the manufacturer |
| PVC and similar brittle plastics | Avoid. These can fracture violently under pressure and are prohibited for compressed air by many manufacturers and regulations |

#### Pressure Drop Sizing

An empirical formula commonly used for estimating pressure drop in a pipe run [verify with manufacturer charts for the final design]:

$$\Delta p=\frac{450\,q_c^{1.85}\,L}{d^{5}\,p}$$

where $\Delta p$ is the pressure drop in bar, $q_c$ is the free air flow in l/s, $L$ is the pipe length in meters, $d$ is the inner diameter in mm, and $p$ is the initial absolute pressure in bar. Fittings and valves are included as equivalent lengths.

Air velocity should stay moderate to limit noise, erosion, and condensate carry-over. A common guideline is roughly 6 m/s in mains and up to about 15 m/s in short branches [typical guidance]. Actual velocity uses the actual (compressed) flow:

$$v=\frac{Q_{actual}}{A}=\frac{q_c/p_{abs}}{\pi d^2/4}$$

**Example:** A main carries $q_c=60$ l/s FAD over $L=150$ m at 8 bar absolute. Test a 40 mm inner diameter:

$$\Delta p=\frac{450\times60^{1.85}\times150}{40^5\times8}\approx\frac{450\times1947\times150}{1.024\times10^{8}\times8}\approx0.16\ \text{bar}$$

Velocity: $Q_{actual}\approx60/8=7.5$ l/s $=0.0075$ m³/s, $A=\pi(0.04)^2/4=1.257\times10^{-3}$ m², so $v\approx6.0$ m/s. A drop of 0.16 bar is more than the roughly 0.1 bar target often applied to a main [typical design target], so test 50 mm:

$$\Delta p=\frac{450\times1947\times150}{50^5\times8}=\frac{1.314\times10^{8}}{2.5\times10^{9}}\approx0.053\ \text{bar}$$

and $v\approx3.8$ m/s. Oversizing the main is cheap relative to the compressor energy a pressure drop wastes over the system's life.

### Point-of-Use Conditioning and Safe Exhaust

#### Filter-Regulator-Lubricator (FRL) Units

| Element | Function | Selection Notes |
| --- | --- | --- |
| Filter (often with automatic drain) | Final particulate and water removal at the machine | Rating typically 5 µm or 40 µm for general pneumatics [typical] |
| Regulator | Holds a steady downstream (working) pressure | Select range, flow capacity, and relieving or non-relieving type |
| Lubricator (optional) | Adds a fine oil mist | Most modern components are designed for non-lubricated air. Once oil has been used in a system, the original factory grease may be washed out, so keep lubricating |

Pressure drop through the FRL at peak flow reduces the pressure available to the actuator. Size it for the peak flow of the downstream consumers, using the manufacturer's flow versus pressure drop curves.

#### Soft-Start, Dump, and Exhaust Valves

- A **soft-start valve** pressurizes the machine slowly (to a threshold pressure) before opening fully, which avoids sudden actuator motion on startup.
- A **dump (exhaust) valve** exhausts the machine's downstream pressure when it is stopped or when a safety function is triggered. It is typically a solenoid valve that closes the supply and vents the downstream side. If it is part of a safety function (for example, to remove stored energy under an emergency stop), it must be designed per the relevant machine-safety standards and the risk assessment (for example, ISO 4414 for pneumatic fluid power, ISO 13849-1 for the safety-related control system) [verify applicability].
- A **pressure switch or transmitter** downstream of the dump valve lets the PLC confirm "air present" before enabling motion and confirm "air removed" before allowing access.
- A **lockable isolation valve** supports lockout/tagout procedures. Residual pressure must be vented and verified before maintenance.

### Energy Efficiency and Leakage

#### Pressure Setpoint

The compressor pressure setpoint must cover the lowest pressure needed at the farthest consumer plus all the pressure drops between them (piping, dryer, filters, FRL), plus a control margin. Running higher than needed wastes energy and increases leakage and artificial demand (unregulated uses consume more air at higher pressure).

**Example:** The point of use needs 6.0 bar gauge. The FRL drops 0.4 bar at peak flow and the distribution drops 0.2 bar, so the header (measured after treatment) must stay at or above 6.6 bar gauge. A PLC control band is then placed above that value, with treatment pressure drop (for example, 0.5 bar across filters and dryer) added to find the compressor discharge setpoint. Moving a plant from 8.5 to 7.5 bar gauge saves approximately 7% of compressor energy per bar [rule of thumb].

#### Leakage

Leaks typically account for a large share of compressed air production in poorly maintained systems, often cited as 20–30% [commonly cited; varies widely]. For a sharp-edged orifice with choked (sonic) flow (upstream absolute pressure greater than about 1.9 times the downstream pressure), the free air leakage can be estimated as:

$$Q_{leak}\approx0.155\,C_d\,d^2\,p_{abs}\quad\text{(l/s, with }d\text{ in mm and }p_{abs}\text{ in bar)}$$

where $C_d$ is the discharge coefficient (about 0.6–0.8 for sharp-edged holes [typical]). This is an approximation for air near 20 °C.

**Example:** A 3 mm hole at 7 bar gauge (8 bar absolute), $C_d=0.7$:

$$Q_{leak}\approx0.155\times0.7\times9\times8\approx7.8\ \text{l/s}\approx0.47\ \text{m}^3/\text{min}$$

At a specific energy of about 0.108 kWh/m³ (assumed), that is about 3.0 kW continuously. Over 8000 operating hours it uses about 24,300 kWh, which at an assumed electricity price of $0.12/kWh costs about $2,900 per year for a single hole.

**Estimating total leakage with a load/unload compressor:** With all consumers off, measure the compressor's loaded time $T_{load}$ and unloaded time $T_{unload}$ over several cycles:

$$Q_{leak}=Q_c\,\frac{T_{load}}{T_{load}+T_{unload}}$$

For a 50 l/s machine loaded for 18 s of each 60 s cycle, leakage is $50\times18/60=15$ l/s (30% of capacity).

Leak detection uses ultrasonic detectors during quiet periods. Repairs should be tagged, logged, and re-checked.

#### Specific Energy

The **specific energy** of the system, in kWh per m³ of delivered FAD, is the standard benchmark:

$$e_s=\frac{E_{kWh}}{V_{m^3}}$$

Typical well-run 7-bar systems are in the range of roughly 0.10–0.12 kWh/m³ [typical benchmark]. A PLC can trend this value from a kWh meter and a flow meter and flag degradation.

### PLC Integration and Monitoring

#### Instrumentation

| Signal | Typical Device | Interface | Purpose |
| --- | --- | --- | --- |
| Header pressure | Pressure transmitter (4–20 mA) | Analog input | Compressor sequencing, low and high alarms |
| Pressure before and after filters | Pressure transmitters or a differential pressure sensor | Analog input | Filter condition, element replacement scheduling |
| Pressure dew point | Dew point sensor (capacitive or similar) measuring at line pressure | Analog or fieldbus | Dryer performance, air quality permissive |
| Air flow | Thermal mass flow meter | Analog, pulse, or fieldbus | Demand, specific energy, leak trending |
| Compressor status and faults | Compressor controller contacts or fieldbus | Digital or fieldbus | Sequencing and availability |
| Electrical energy | kWh meter | Pulse or fieldbus | Specific energy |
| Condensate drain status | Drain alarm contact | Digital input | Blocked or failed drain detection |
| Downstream pressure at machines | Pressure switch or transmitter | Digital or analog | "Air present" interlock |
| Cooling water or air temperature | Temperature sensor | Analog | Aftercooler and compressor protection |

**Analog scaling:** A 4–20 mA signal is converted by the input module to counts, and the PLC maps counts to engineering units:

$$x=x_{min}+(raw-raw_{min})\,\frac{x_{max}-x_{min}}{raw_{max}-raw_{min}}$$

The count range for 4–20 mA differs between PLC platforms (for example, a normalized range of 0 to 27648 is used by some controllers). Wire-break detection should come from module diagnostics where available.

**Interlocks:** Compressor start permissives should confirm that the dryer is running (ready) and that cooling is available, so that untreated air does not enter the distribution system. Machine start permissives can require "air present" and "air quality OK."

#### Compressor Cascade Control

A PLC sequencer stages compressors by header pressure with different cut-in and cut-out values for each rank, so that the lead machine runs most and the others only help at higher demand. The lead machine rotates for balanced wear.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 390" width="700" height="390" font-family="Arial, Helvetica, sans-serif">
<title>Compressor Cascade Pressure Bands (svg_diagram)</title>
<rect x="0" y="0" width="700" height="390" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Compressor Cascade Pressure Bands (svg_diagram)</text>
<line x1="70" y1="330" x2="640" y2="330" stroke="#e0e0e0" />
<line x1="70" y1="262.5" x2="640" y2="262.5" stroke="#e0e0e0" />
<line x1="70" y1="195" x2="640" y2="195" stroke="#e0e0e0" />
<line x1="70" y1="127.5" x2="640" y2="127.5" stroke="#e0e0e0" />
<line x1="70" y1="60" x2="640" y2="60" stroke="#e0e0e0" />
<line x1="70" y1="50" x2="70" y2="330" stroke="#222222" stroke-width="2" />
<line x1="70" y1="330" x2="640" y2="330" stroke="#222222" stroke-width="2" />
<text x="62" y="334" text-anchor="end" font-size="11" fill="#222222">6.0</text>
<text x="62" y="266.5" text-anchor="end" font-size="11" fill="#222222">6.5</text>
<text x="62" y="199" text-anchor="end" font-size="11" fill="#222222">7.0</text>
<text x="62" y="131.5" text-anchor="end" font-size="11" fill="#222222">7.5</text>
<text x="62" y="64" text-anchor="end" font-size="11" fill="#222222">8.0</text>
<text x="18" y="190" font-size="12" fill="#222222" transform="rotate(-90 18,190)">Header pressure (bar g)</text>
<rect x="100" y="127.5" width="150" height="81" fill="#e3f2fd" stroke="#1976d2" stroke-width="2" />
<rect x="270" y="141" width="150" height="81" fill="#e8f5e9" stroke="#388e3c" stroke-width="2" />
<rect x="440" y="154.5" width="150" height="81" fill="#fff8e1" stroke="#f57c00" stroke-width="2" />
<text x="175" y="121" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Rank 1 (lead)</text>
<text x="345" y="135" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Rank 2</text>
<text x="515" y="148.5" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Rank 3</text>
<text x="175" y="164" text-anchor="middle" font-size="12" fill="#222222">Start at ≤ 6.9</text>
<text x="175" y="180" text-anchor="middle" font-size="12" fill="#222222">Stop at ≥ 7.5</text>
<text x="345" y="178" text-anchor="middle" font-size="12" fill="#222222">Start at ≤ 6.8</text>
<text x="345" y="194" text-anchor="middle" font-size="12" fill="#222222">Stop at ≥ 7.4</text>
<text x="515" y="191" text-anchor="middle" font-size="12" fill="#222222">Start at ≤ 6.7</text>
<text x="515" y="207" text-anchor="middle" font-size="12" fill="#222222">Stop at ≥ 7.3</text>
<line x1="70" y1="87" x2="640" y2="87" stroke="#d32f2f" stroke-width="2" stroke-dasharray="7,4" />
<text x="75" y="82" font-size="11" fill="#d32f2f">High alarm 7.8 bar g</text>
<line x1="70" y1="249" x2="640" y2="249" stroke="#388e3c" stroke-width="2" stroke-dasharray="2,4" />
<text x="75" y="244" font-size="11" fill="#388e3c">Required header minimum 6.6 bar g</text>
<line x1="70" y1="276" x2="640" y2="276" stroke="#f57c00" stroke-width="2" stroke-dasharray="7,4" />
<text x="75" y="271" font-size="11" fill="#f57c00">Low alarm 6.4 bar g</text>
<text x="350" y="362" text-anchor="middle" font-size="11" fill="#555555">Each machine starts as pressure falls through its cut-in and stops at its cut-out.</text>
<text x="350" y="378" text-anchor="middle" font-size="11" fill="#555555">Illustrative values. Rank 1 rotates among the available machines.</text>
</svg>

The following IEC 61131-3 Structured Text function block implements a three-compressor cascade. It ranks the available machines in rotation order, enforces minimum run and stop times, rotates the lead on a pulse, and generates pressure alarms with hysteresis. Array defaults in input declarations, arrays of function block instances, and reading outputs inside the block vary by PLC platform, so adapt as needed. Add a start-spacing delay between machines, and a restart delay after power loss, to avoid simultaneous starts.

```pascal
FUNCTION_BLOCK FB_CompressorCascade
VAR_INPUT
    iPressure   : REAL;                   // Header pressure after treatment, bar g
    iEnable     : BOOL;                   // Master enable
    iAvailable  : ARRAY[1..3] OF BOOL;    // TRUE = healthy and in remote/auto
    iRotate     : BOOL;                   // Pulse (weekly timer or run-hour balance) to change lead
    iCutIn      : ARRAY[1..3] OF REAL := [6.9, 6.8, 6.7];  // Start thresholds by rank, bar g
    iCutOut     : ARRAY[1..3] OF REAL := [7.5, 7.4, 7.3];  // Stop thresholds by rank, bar g
    iMinRun     : TIME := T#2m;           // Minimum run time before a stop is allowed
    iMinStop    : TIME := T#30s;          // Minimum stopped time before a restart is allowed
    iHiAlarm    : REAL := 7.8;            // High pressure alarm, bar g
    iLoAlarm    : REAL := 6.4;            // Low pressure alarm, bar g
END_VAR
VAR_OUTPUT
    qRun        : ARRAY[1..3] OF BOOL;    // Run commands to the compressors
    qLowPress   : BOOL;
    qHighPress  : BOOL;
    qLead       : INT;                    // Current lead machine number
END_VAR
VAR
    lead        : INT := 1;
    rank        : ARRAY[1..3] OF INT;
    tRunMin     : ARRAY[1..3] OF TON;
    tStopMin    : ARRAY[1..3] OF TON;
    rtRotate    : R_TRIG;
    k           : INT;
    j           : INT;
END_VAR

// ---- Lead rotation ----
rtRotate(CLK := iRotate);
IF rtRotate.Q THEN
    lead := (lead MOD 3) + 1;
END_IF;
qLead := lead;

// ---- Rank available machines in rotation order (1 = first to start, last to stop) ----
FOR k := 1 TO 3 DO
    rank[k] := 1;
    FOR j := 1 TO 3 DO
        IF j <> k AND iAvailable[j] THEN
            IF ((j - lead + 3) MOD 3) < ((k - lead + 3) MOD 3) THEN
                rank[k] := rank[k] + 1;
            END_IF;
        END_IF;
    END_FOR;
END_FOR;

// ---- Start/stop logic per machine ----
FOR k := 1 TO 3 DO
    tRunMin[k](IN := qRun[k], PT := iMinRun);
    tStopMin[k](IN := NOT qRun[k], PT := iMinStop);

    IF NOT iEnable OR NOT iAvailable[k] THEN
        qRun[k] := FALSE;                                   // Unavailable or disabled: stop at once
    ELSIF NOT qRun[k] THEN
        IF iPressure <= iCutIn[rank[k]] AND tStopMin[k].Q THEN
            qRun[k] := TRUE;
        END_IF;
    ELSE
        IF iPressure >= iCutOut[rank[k]] AND tRunMin[k].Q THEN
            qRun[k] := FALSE;
        END_IF;
    END_IF;
END_FOR;

// ---- Alarms with 0.2 bar hysteresis ----
IF iPressure < iLoAlarm THEN
    qLowPress := TRUE;
ELSIF iPressure > iLoAlarm + 0.2 THEN
    qLowPress := FALSE;
END_IF;

IF iPressure > iHiAlarm THEN
    qHighPress := TRUE;
ELSIF iPressure < iHiAlarm - 0.2 THEN
    qHighPress := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Header Pressure Behavior | Machine 1 (Lead) | Machine 2 | Machine 3 |
| --- | --- | --- | --- |
| Pressure falls to 6.9 bar | Starts | Off | Off |
| Pressure keeps falling to 6.8 bar | Running | Starts | Off |
| Pressure keeps falling to 6.7 bar | Running | Running | Starts |
| Pressure recovers to 7.3 bar | Running | Running | Stops (if minimum run time has elapsed) |
| Pressure reaches 7.4 bar | Running | Stops | Off |
| Pressure reaches 7.5 bar | Stops | Off | Off |
| Machine 1 faults | Off, ranks shift so the next machine becomes rank 1 | Rank 1 | Rank 2 |
| Pressure below 6.4 bar | Low-pressure alarm active until pressure exceeds 6.6 bar |  |  |

If all machines are unavailable or the plant demand exceeds total capacity, the cascade cannot hold the pressure. The low-pressure alarm and machine-level consumer prioritization (for example, shedding noncritical loads) then become the responses.

#### Condensate Drain Controller with Fault Detection

This function block drains on a level signal or a timer, verifies that the drain actually cleared the level, and raises a fault if repeated attempts fail (a blocked drain). It never leaves the valve open longer than a maximum time, which limits air loss if the level sensor sticks. The behavior of TON timers and CASE statements is platform-dependent in minor details.

```pascal
FUNCTION_BLOCK FB_CondensateDrain
VAR_INPUT
    iEnable     : BOOL := TRUE;
    iLevelHigh  : BOOL;                 // TRUE = condensate present at the drain
    iInterval   : TIME := T#10m;        // Timed drain interval
    iOpenTime   : TIME := T#3s;         // Minimum valve open time
    iMaxOpen    : TIME := T#15s;        // Maximum valve open time
    iMaxRetries : INT  := 3;            // Failed attempts before fault
    iResetFault : BOOL;
END_VAR
VAR_OUTPUT
    qValve      : BOOL;
    qFault      : BOOL;
    qDrainCount : UDINT;
END_VAR
VAR
    state       : INT;                  // 0 = idle, 1 = draining, 2 = verify
    retries     : INT;
    tIdle       : TON;
    tMin        : TON;
    tMax        : TON;
    tSettle     : TON;
END_VAR

IF iResetFault THEN
    qFault  := FALSE;
    retries := 0;
END_IF;

tIdle(IN := (state = 0), PT := iInterval);
tMin(IN := (state = 1), PT := iOpenTime);
tMax(IN := (state = 1), PT := iMaxOpen);
tSettle(IN := (state = 2), PT := T#5s);

IF NOT iEnable OR qFault THEN
    state  := 0;
    qValve := FALSE;                    // Fault or disabled: valve closed
ELSE
    CASE state OF
        0:  // Idle
            qValve := FALSE;
            IF iLevelHigh OR tIdle.Q THEN
                state := 1;
                qDrainCount := qDrainCount + 1;
            END_IF;

        1:  // Draining
            qValve := TRUE;
            IF tMin.Q AND ((NOT iLevelHigh) OR tMax.Q) THEN
                qValve := FALSE;
                state  := 2;
            END_IF;

        2:  // Verify that the level cleared
            qValve := FALSE;
            IF tSettle.Q THEN
                IF iLevelHigh THEN
                    retries := retries + 1;
                    IF retries >= iMaxRetries THEN
                        qFault := TRUE;
                        state  := 0;
                    ELSE
                        state := 1;
                        qDrainCount := qDrainCount + 1;
                    END_IF;
                ELSE
                    retries := 0;
                    state   := 0;
                END_IF;
            END_IF;
    END_CASE;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Condition | qValve | qFault |
| --- | --- | --- |
| Idle, level clear, interval not elapsed | FALSE | FALSE |
| Interval elapsed with no condensate | TRUE for the minimum open time, then FALSE | FALSE |
| Level goes high | TRUE until level clears (after the minimum open time) or the maximum time elapses | FALSE |
| Level cleared after the drain cycle | FALSE | FALSE |
| Level still high after the maximum number of attempts | FALSE | TRUE (blocked drain or failed sensor, valve held closed until reset) |

#### Air Quality Monitor and Production Permissive

This function block computes filter differential pressure, applies on-delays to avoid nuisance alarms, and produces an "air quality OK" permissive. A scaling function converts raw analog counts to engineering units. Raw count ranges and data types depend on the PLC and module.

```pascal
FUNCTION F_ScaleLinear : REAL
VAR_INPUT
    iRaw    : INT;
    iRawMin : INT := 0;
    iRawMax : INT := 27648;
    iEngMin : REAL;
    iEngMax : REAL;
END_VAR

IF iRawMax = iRawMin THEN
    F_ScaleLinear := iEngMin;
ELSE
    F_ScaleLinear := iEngMin +
        (INT_TO_REAL(iRaw - iRawMin) * (iEngMax - iEngMin)) /
        INT_TO_REAL(iRawMax - iRawMin);
END_IF;
END_FUNCTION

FUNCTION_BLOCK FB_AirQualityMonitor
VAR_INPUT
    iPressUp     : REAL;                // Pressure upstream of the filter, bar g
    iPressDown   : REAL;                // Pressure downstream of the filter, bar g
    iDewPoint    : REAL;                // Pressure dew point, deg C
    iDewLimit    : REAL := 3.0;         // Maximum permitted pressure dew point, deg C
    iDpWarn      : REAL := 0.35;        // Filter differential pressure warning, bar
    iDpAlarm     : REAL := 0.60;        // Filter differential pressure alarm, bar
    iDewDelay    : TIME := T#2m;        // Delay before the dew point alarm
    iSensorsOk   : BOOL;                // Transmitter health from module diagnostics
END_VAR
VAR_OUTPUT
    qFilterDp    : REAL;
    qFilterWarn  : BOOL;
    qFilterAlarm : BOOL;
    qDewAlarm    : BOOL;
    qAirOk       : BOOL;                // Production permissive
END_VAR
VAR
    tDpWarn      : TON;
    tDpAlarm     : TON;
    tDew         : TON;
END_VAR

qFilterDp := iPressUp - iPressDown;

tDpWarn(IN  := iSensorsOk AND (qFilterDp >= iDpWarn),  PT := T#30s);
tDpAlarm(IN := iSensorsOk AND (qFilterDp >= iDpAlarm), PT := T#30s);
tDew(IN     := iSensorsOk AND (iDewPoint > iDewLimit), PT := iDewDelay);

qFilterWarn  := tDpWarn.Q;
qFilterAlarm := tDpAlarm.Q;
qDewAlarm    := tDew.Q;

qAirOk := iSensorsOk AND NOT qFilterAlarm AND NOT qDewAlarm;
END_FUNCTION_BLOCK
```

**Output**

| Condition | qFilterWarn | qFilterAlarm | qDewAlarm | qAirOk |
| --- | --- | --- | --- | --- |
| New filter, dew point at +2 °C | FALSE | FALSE | FALSE | TRUE |
| Filter ΔP at 0.40 bar for over 30 s | TRUE | FALSE | FALSE | TRUE |
| Filter ΔP at 0.65 bar for over 30 s | TRUE | TRUE | FALSE | FALSE |
| Dew point above +3 °C for over 2 min | Unchanged | Unchanged | TRUE | FALSE |
| Transmitter fault | FALSE | FALSE | FALSE | FALSE |

The permissive supports production decisions only. It must not replace a safety function. For comparable trending, differential pressure should be normalized to a reference flow, as noted in the filtration discussion.

### Commissioning and Maintenance

| Task | Typical Interval [follow the manufacturer] |
| --- | --- |
| Confirm automatic drains operate, check condensate volume and clarity | Daily |
| Walk the plant for audible leaks, check drain alarms | Weekly to monthly |
| Record filter differential pressures, dryer dew point, compressor temperatures | Weekly or continuous via the PLC |
| Inspect belts, coolers, and cooling water flow | Monthly |
| Replace compressor oil, oil filter, and separator element | Per the compressor schedule (running hours or time) |
| Replace coalescing, particulate, and carbon filter elements | At the differential pressure limit or about every 12 months, whichever comes first |
| Service the dryer (desiccant replacement, valve rebuilds, refrigerant check) | Per the manufacturer, annually for inspection |
| Test safety relief valves, inspect pressure vessels | As required by local regulations |
| Calibrate dew point sensors, pressure transmitters, and flow meters | Annually or per the instrument schedule |
| Perform a full leakage survey | At least annually |

**Commissioning checklist:**

1. Pressure-test piping at the specified test pressure and confirm no leaks.
2. Verify the relief valve set pressure and discharge piping.
3. Confirm drain operation, including the PLC fault logic.
4. Verify the dryer reaches the specified dew point at rated flow and temperature before releasing air to production.
5. Verify compressor sequencing by simulating falling pressure and by simulating machine faults.
6. Measure pressure at the farthest point of use at peak flow.
7. Verify dump valve behavior on emergency stop and loss of power, including residual pressure indication.

### Safety and Compliance

- **Stored energy:** A receiver stores a large amount of energy. For example, a 1 m³ receiver at 8 bar gauge holds about $p_1V\ln(p_1/p_0)\approx901\ \text{kPa}\times1\ \text{m}^3\times\ln(8.9)\approx2$ MJ of expansion energy, comparable to the explosive energy of about half a kilogram of TNT. Vessel integrity, correct relief valves, and inspection are essential.
- **Regulations:** Pressure vessels and piping fall under local rules, such as the Pressure Equipment Directive (2014/68/EU) in Europe, ASME Boiler and Pressure Vessel Code Section VIII, and OSHA 29 CFR 1910.169 for air receivers in the United States [verify jurisdiction and edition].
- **Compressed air for cleaning:** In the United States, OSHA 29 CFR 1910.242(b) limits cleaning air to 30 psi (about 2 bar) at the nozzle, with chip guarding and personal protective equipment [verify current requirements]. Never direct compressed air at skin. It can cause serious injury by injecting air under the skin.
- **Hose and fitting safety:** Use whip-checks or restraint cables on hoses at connections, and rate all components above the maximum system pressure.
- **Lockout/tagout:** Isolate the supply, exhaust all stored pressure, and verify zero pressure before maintenance. Gravity-loaded cylinders can move when pressure is removed.
- **Noise:** Compressors, exhausts, and blow-off nozzles can exceed hearing-protection thresholds. Use silencers and enclosures.
- **Hot surfaces and electrical hazards:** Compressor discharge piping and aftercoolers are hot. Follow electrical safety practice for motors and drives.
- **Breathing air:** Do not use plant compressed air for breathing without a purpose-designed, certified system.

### Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Water in air lines or at actuators | Dryer fault, dryer overloaded or inlet temperature too high, failed drain, piping taken off the bottom of mains | Check dryer dew point and function, repair drains, fix take-off geometry |
| Oil in air lines | Failed separator element in the compressor, overfilled or worn compressor, saturated coalescing filter | Replace separator and filters, check compressor oil level and condition |
| Rust or scale in lines | Corroding steel pipe with wet air | Fix moisture source, flush, consider replacing piping with corrosion-resistant material |
| Low pressure at machines | Undersized piping, clogged filters, leaks, inadequate compressor capacity, FRL undersized | Trend pressure at several points, replace elements, fix leaks, resize components |
| Compressors short-cycle | Receiver too small, control band too narrow, leaks | Increase storage, widen band, reduce leakage |
| Compressor runs continuously but cannot hold pressure | Excess demand or leaks, mechanical wear, blocked intake | Survey leaks, check intake filter and compressor condition |
| Dryer dew point too high | Overload or high inlet temperature, desiccant exhausted, failed valves, refrigerant fault, bypass open | Check inlet conditions, service the dryer, confirm valve operation |
| Frozen lines or condensate in cold areas | Dew point above lowest ambient, refrigerated dryer used in a cold application | Lower the dew point (desiccant dryer) or insulate and heat lines |
| Rapid filter pressure drop increase | Oversized flow, upstream contamination, wrong element | Check flow, source contamination, and element specification |
| Excessive drain air loss | Drain stuck open, timer set too long | Replace with a zero-loss electronic drain, add open-time limits |
| Pneumatic actuator sluggish or sticking | Wet or dirty air, oil washout, insufficient pressure | Verify air quality and pressure at the actuator, service FRL |
| Rising specific energy (kWh per m³) | Leaks, pressure creep, fouled coolers, aging compressor | Trend specific energy, survey leaks, service coolers |
| Dryer or compressor trips on high temperature | Blocked cooler fins, low cooling water flow, poor ventilation | Clean coolers, restore flow, improve room ventilation |

### Best Practices and Common Pitfalls

**Key Points**

- Specify air quality from the equipment requirements using ISO 8573-1 classes, and state whether a dew point is a pressure dew point.
- Size the compressors from a documented demand estimate with simultaneity, leakage, and growth allowances. Confirm the reference conditions of every flow figure.
- Use the lowest pressure that satisfies the farthest consumer plus all pressure drops, and keep the control band narrow.
- Choose a refrigerated dryer when a +3 °C PDP is acceptable. Reserve desiccant dryers for applications that need lower dew points or face freezing conditions.
- Install treatment in the correct order and protect desiccant dryers with a coalescing pre-filter.
- Use zero-loss electronic drains with alarm contacts, and monitor them from the PLC.
- Size mains generously, loop them where possible, slope them, and take branches off the top.
- Measure pressure, flow, dew point, and filter differential pressure continuously, and trend specific energy to catch degradation.
- Pair compressor start permissives with dryer and cooling readiness.
- Provide a safe exhaust (dump) valve and a pressure verification signal on every machine, and follow lockout procedures.

**Common pitfalls**

- Comparing compressor and component flow ratings that use different reference conditions.
- Specifying a pressure dew point but measuring or quoting the atmospheric dew point.
- Using a refrigerated dryer on lines exposed to freezing temperatures.
- Placing a carbon filter upstream of the coalescing filter or in wet air.
- Operating desiccant dryers without a pre-filter, so oil and water contaminate the bed.
- Leaving drains on a timer with no feedback, so failures go unnoticed.
- Running the compressor discharge pressure far above what the plant requires to compensate for undersized piping or clogged filters.
- Letting leakage accumulate because no baseline or periodic survey exists.
- Using PVC or other brittle plastic pipe for compressed air.
- Installing an isolation valve between the compressor and its relief valve.
- Treating the PLC "air OK" permissive as a safety function.

**Conclusion**

A compressed air system succeeds when the generation, treatment, distribution, and point-of-use stages are designed around a stated air quality and a realistic demand profile. Compression concentrates water, so most of the conditioning effort goes into cooling, separating, filtering, and drying the air. Pressure setpoint, pressure drop, and leakage then decide the energy cost. PLC supervision of sequencing, drains, dew point, filter condition, and flow turns the system from a passive utility into a monitored and efficient asset. Ratings, efficiencies, dew points, and regulatory limits vary by product, installation, and jurisdiction, so confirm them against manufacturer data, applicable standards, and measurements taken on the commissioned system.

**Related Topics**

- Pneumatic cylinder sizing and air consumption calculations
- Pneumatic valves, valve islands, and fieldbus manifolds
- Flow control, speed control, and cushioning in pneumatic circuits
- Vacuum generation with ejectors and vacuum pumps
- Pneumatic circuit symbols and schematic drawing (ISO 1219)
- Safe exhaust, soft-start, and pneumatic safety functions (ISO 4414, ISO 13849-1)
- Compressor energy assessment and heat recovery (ISO 11011)
- Compressed air leak detection and management programs
- Dew point and flow instrumentation, and calibration practice
- Hydraulic power units and fluid conditioning
- Variable speed drive (VSD) compressor control and master controllers
- Condensate treatment and environmental discharge compliance