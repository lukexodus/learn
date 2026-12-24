## Supercapacitors and Hybrid Energy Storage


### Introduction

A **supercapacitor** (also called an ultracapacitor or **Electric Double-Layer Capacitor, EDLC**) stores energy electrostatically at the interface between a high-surface-area electrode and an electrolyte. It has no bulk chemical reaction, so it delivers and absorbs power very quickly, tolerates very large numbers of cycles, and stores far less energy per unit mass than a battery.

A **Hybrid Energy Storage System (HESS)** combines two or more storage technologies, most commonly a battery (high energy, limited power) and a supercapacitor (high power, limited energy), so that each covers the part of the load profile it handles best. The term also covers **hybrid devices** such as the lithium-ion capacitor, which blends battery-type and capacitor-type electrodes in one cell.

In robotics and automation, the load is often pulsed: acceleration peaks, manipulator start-up, regenerative braking, and short dock dwell times. Such loads suit a power buffer in front of an energy store.

Terms used throughout:

- **Battery Management System (BMS):** the embedded electronics and firmware that measure, protect, and report on a battery pack, including publishing charge and discharge limits.
- **State of Charge (SOC):** the fraction of capacity remaining.
- **Equivalent Series Resistance (ESR):** the lumped internal resistance that causes voltage drop and heat under current.
- **Energy Management System (EMS):** the supervisory logic that splits power demand between the storage elements.
- **C-rate:** current expressed as a multiple of rated capacity (1C is the current that would discharge the rated capacity in one hour).

> Note: Numerical values, ratings, lifetimes, and efficiencies in this reference are illustrative engineering values. Real behavior varies with manufacturer, cell design, temperature, voltage, age, and firmware. Use datasheets and validated test data for design decisions.

### Storage Technology Landscape

The two axes that separate storage technologies are **specific energy** (Wh/kg, how long it lasts) and **specific power** (W/kg, how hard it can be pushed). The time to deplete a store at a given power is:

$$t = \frac{E}{P}$$

Plotting specific power against specific energy gives the **Ragone plot**. Supercapacitors sit at high power and low energy, and batteries sit at lower power and higher energy.

| Technology | Specific energy (Wh/kg) | Specific power (W/kg) | Cycle life | Round-trip efficiency | Notes |
| --- | --- | --- | --- | --- | --- |
| EDLC supercapacitor | about 2–10 | about 1,000–10,000+ | hundreds of thousands to millions | about 90–98 % | Voltage falls linearly with charge removed, high self-discharge |
| Lithium-ion capacitor (LIC) | about 10–30 | about 1,000–5,000 | tens of thousands to hundreds of thousands | about 90–97 % | Minimum voltage limit, lower self-discharge than EDLC |
| Lithium titanate (LTO) battery | about 60–100 | about 500–3,000 | thousands to tens of thousands | about 95 % | Fast charge, low energy density |
| Lithium iron phosphate (LFP) battery | about 90–160 | about 200–1,000 (power cells higher) | about 2,000–6,000 | about 92–97 % | Flat voltage curve |
| NMC / NCA battery | about 150–250 | about 200–1,500 | about 500–2,000 | about 92–97 % | Highest energy density |
| Lead-acid battery | about 30–50 | about 100–300 | about 300–1,000 | about 70–85 % | Low cost, heavy |

These are broad illustrative ranges and vary widely between products. Cost per unit energy for supercapacitors is typically far higher than for batteries, and cost per unit power is typically lower [Unverified, varies with market and product].

### Supercapacitor Fundamentals

#### Electric Double Layer

When a voltage is applied across two porous carbon electrodes immersed in an electrolyte, ions accumulate at each electrode surface and form a charged layer separated from the electrode by a distance of a fraction of a nanometer to a few nanometers. The capacitance follows the parallel-plate form:

$$C = \frac{\varepsilon_0 \varepsilon_r A}{d}$$

where $A$ is the effective surface area (activated carbon reaches on the order of 1000–2000 m²/g), $d$ is the charge separation distance, and $\varepsilon_r$ the relative permittivity of the electrolyte. The enormous $A$ and tiny $d$ give capacitances of hundreds to thousands of farads in a single cell.

A practical EDLC cell behaves as **two capacitors in series** (one per electrode), so its terminal capacitance is roughly half of the capacitance of one electrode when the electrodes are equal.

#### Energy and Charge

$$Q = CV, \qquad E = \tfrac{1}{2} C V^2$$

Because voltage falls linearly with stored charge, only part of the stored energy is usable above a minimum operating voltage $V_{min}$ (set by converter limits or load needs):

$$E_{use} = \tfrac{1}{2} C \left(V_{max}^2 - V_{min}^2\right), \qquad \frac{E_{use}}{E_{max}} = 1 - \left(\frac{V_{min}}{V_{max}}\right)^2$$

**Example**

A 3000 F cell rated at 2.7 V:

- Stored energy: $\tfrac{1}{2} \times 3000 \times 2.7^2 = 10{,}935$ J, about 3.04 Wh
- Usable between 2.7 V and 1.35 V (half voltage): $\tfrac{1}{2} \times 3000 \times (7.29 - 1.8225) = 8{,}201$ J, about 2.28 Wh
- Fraction usable: $1 - 0.25 = 75\ \%$

Discharging to half voltage yields 75 % of the energy, and a further discharge to a quarter of the voltage would yield 93.75 %, but with correspondingly higher converter current.

#### Device Families

| Type | Storage mechanism | Voltage behavior | Characteristics |
| --- | --- | --- | --- |
| EDLC (symmetric) | Electrostatic double layer on carbon | Linear with charge | Highest power and cycle life, lowest energy |
| Pseudocapacitor | Fast surface redox reactions (metal oxides, conducting polymers) | Approximately linear | Higher capacitance than EDLC, lower cycle life |
| Asymmetric / hybrid capacitor | One capacitive electrode and one battery-type electrode | Sloped, wider voltage range | Higher energy, for example the lithium-ion capacitor |
| Battery-type hybrid ("supercapattery") | Mix of capacitive and faradaic storage | Between battery and capacitor | Research and niche commercial use [Unverified] |

#### Electrolyte and Voltage Limit

| Electrolyte class | Typical cell voltage | Notes |
| --- | --- | --- |
| Aqueous (sulfuric acid, KOH, neutral salts) | about 0.9–1.2 V | Low cost, low ESR, limited by water electrolysis |
| Organic (acetonitrile or propylene carbonate with quaternary ammonium salts) | about 2.5–3.0 V | Dominant commercial class, flammable solvent |
| Ionic liquids | about 3.0–4.0 V | Wider voltage and temperature window, higher viscosity and cost |

Because energy scales with $V^2$, raising the cell voltage limit has a large payoff, but the higher voltage also accelerates electrolyte decomposition and aging.

#### Packaging and Format

Commercial cells are available as cylindrical cells (tens to a few hundred farads in small sizes, up to several thousand farads in large cans), prismatic cells, and pre-assembled **modules** of series-connected cells with balancing electronics. Modules commonly range from about 12 V to 160 V.

### Electrical Modeling

#### Equivalent Circuit

The simplest model is an ideal capacitance $C$ in series with $R_{ESR}$, with a parallel leakage resistance $R_p$ representing self-discharge. More accurate models use the following elements:

- **Two- or three-branch models:** parallel RC branches with different time constants that represent fast charge redistribution (seconds) and slow redistribution (minutes to hours).
- **Transmission-line models:** distributed RC ladders that represent the porous electrode. They capture the frequency dependence of the impedance.
- **Nonlinear capacitance:** capacitance that rises slightly with voltage.

The impedance spectrum shows capacitive behavior at low frequency, resistive behavior in the mid-frequency range, and inductive behavior at high frequency due to leads and cell construction. The effective ESR therefore depends on the test frequency or pulse duration, and datasheets specify how it was measured.

#### Characterization

A standard method (as in IEC 62391-1, with details depending on edition) discharges at constant current $I$ and measures the time between two voltage thresholds, typically 80 % and 40 % of rated voltage:

$$C = \frac{I\,(t_2 - t_1)}{V_1 - V_2}, \qquad R_{ESR} = \frac{\Delta V_{step}}{I}$$

where $\Delta V_{step}$ is the immediate voltage drop at the start of the discharge, obtained by extrapolating the linear portion back to $t=0$.

**Example**

```python
import numpy as np

I, V_R, C_true, R_true = 100.0, 2.7, 3000.0, 0.0003      # A, V, F, ohm (synthetic cell)
t = np.arange(0.1, 60.0, 0.1)
v = V_R - I * R_true - I * t / C_true                    # ideal C + ESR after the current step

mask = (v <= 0.8 * V_R) & (v >= 0.4 * V_R)               # 80 % to 40 % window
slope, intercept = np.polyfit(t[mask], v[mask], 1)

C_est = -I / slope                                       # slope = -I/C
R_est = (V_R - intercept) / I                            # intercept = V_R - I*R
print(f"C = {C_est:.1f} F, ESR = {R_est * 1e3:.2f} mOhm")
```

**Output**

```plaintext
C = 3000.0 F, ESR = 0.30 mOhm
```

Real data contain relaxation effects and noise, so the fit window, current level, and temperature must be fixed and reported for results to be comparable between cells.

#### Power Capability

Peak power into a matched load is:

$$P_{max} = \frac{V^2}{4\,R_{ESR}}$$

This is a theoretical upper bound at 50 % efficiency. A commonly quoted usable figure of merit (for example in IEC 62391-2, edition-dependent) is about 12 % of the matched value, $P_d \approx 0.12\,V^2/R_{ESR}$, which corresponds to efficient operation. The short-circuit current $V/R_{ESR}$ can reach thousands of amperes.

**Example**

A 2.7 V cell with 0.3 mΩ ESR:

- Matched-load power: $2.7^2/(4 \times 0.0003) = 6{,}075$ W
- Short-circuit current: $2.7/0.0003 = 9{,}000$ A
- Heat at 500 A: $500^2 \times 0.0003 = 75$ W, which the cell and module must dissipate

The short-circuit figure is a safety number and not a usable rating, since a short this severe can damage the cell and is a serious arc and burn hazard.

#### Discharge Behavior

**Constant-current discharge.** The terminal voltage is:

$$V(t) = V_0 - I R_{ESR} - \frac{I\,t}{C}$$

and the time to reach $V_{min}$ is:

$$t = \frac{C\,(V_0 - V_{min} - I R_{ESR})}{I}$$

**Example**

A 500 F module (six 3000 F cells in series, $R_{ESR}$ = 1.8 mΩ) from 16.2 V to 8.1 V at 100 A:

- Initial ESR drop: $100 \times 0.0018 = 0.18$ V
- $t = 500 \times (16.2 - 8.1 - 0.18)/100 = 39.6$ s

**Constant-power discharge.** Loads fed through a regulated converter draw constant power, so current rises as voltage falls: $I = P/V$. Ignoring ESR, the time to go from $V_0$ to $V_{min}$ is:

$$t = \frac{C\,(V_0^2 - V_{min}^2)}{2P}$$

**Example**

The same 500 F module at 1500 W, from 16.2 V to 8.1 V:

- $t = 500 \times (262.44 - 65.61)/(2 \times 1500) \approx 32.8$ s
- Current at the end of the discharge: $1500/8.1 \approx 185$ A, which is 4 times the starting current of about 93 A at 16.2 V

The current rise at low voltage sets the converter and wiring ratings, not the average current.

#### Efficiency and Heat

Energy lost in the ESR is $I^2 R_{ESR}\,t$. For a given pulse, efficiency improves as current falls, so a larger capacitance (lower voltage swing and lower current for the same energy) raises efficiency. Round-trip efficiencies of 90–98 % at moderate rates are commonly reported, and they fall at high current [Unverified for any specific cell].

Thermal considerations:

- Heat in the cell is dominated by $I_{rms}^2 R_{ESR}$, with a small reversible (entropic) term.
- Ripple current from a converter contributes to $I_{rms}$, so the converter switching ripple must be within the cell's ripple rating.
- Cell temperature strongly affects aging (see Aging and Derating).

#### Self-Discharge and Leakage

Supercapacitors lose voltage at rest through leakage, redistribution of charge within the porous electrode, and impurities. A simple leakage-resistor model gives an exponential decay:

$$V(t) = V_0\, e^{-t/(R_p C)}$$

Real self-discharge is faster at first and slows later. Leakage current at a fixed float voltage is commonly specified in the milliamp range for large cells, and it rises with temperature and voltage.

**Example**

A 500 F module with a 2 mA steady leakage current loses voltage at roughly:

$$\frac{dV}{dt} = \frac{I_{leak}}{C} = \frac{0.002}{500} = 4\times10^{-6}\ \text{V/s} \approx 0.35\ \text{V/day}$$

That is about 2 % of 16.2 V per day, which is acceptable for minute-scale buffering, and unsuitable for storing energy over days. This is why supercapacitors are not used for long-term energy storage.

### Series Strings and Cell Balancing

Cell voltage ratings are low (about 2.7 V for organic cells), so modules connect cells in series:

$$V_{mod} = N\,V_{cell}, \qquad C_{mod} = \frac{C_{cell}}{N} \quad \text{(identical cells)}$$

Series cells carry the same charge, so any capacitance mismatch causes unequal voltage, with the **smallest-capacitance cell seeing the highest voltage**. With leakage mismatch, the lowest-leakage cell also drifts upward at rest.

$$V_i = \frac{Q}{C_i}, \qquad Q = \frac{V_{mod}}{\sum_j 1/C_j}$$

**Example**

```python
import numpy as np

def cell_voltages(caps_f, v_total):
    caps = np.asarray(caps_f, dtype=float)
    c_eq = 1.0 / np.sum(1.0 / caps)
    q = c_eq * v_total
    return q / caps

v = cell_voltages([3000.0] * 5 + [2400.0], 16.2)   # one cell 20 % low in capacitance
print(np.round(v, 3))
```

**Output**

```plaintext
[2.592 2.592 2.592 2.592 2.592 3.24 ]
```

The weak cell reaches 3.24 V, which is 0.54 V above its 2.7 V rating, while the module voltage is only at its nominal rated 16.2 V. Overvoltage of this size accelerates degradation and can produce gas and swelling. The module must therefore either derate its voltage or balance the cells.

| Balancing method | Mechanism | Trade-off |
| --- | --- | --- |
| Passive resistor | Fixed resistor across each cell constantly bleeds current, equalizing voltage over time | Simple and cheap, continuous loss, slow against large mismatches |
| Passive switched | A comparator or MCU switches a bleed resistor on only when a cell exceeds a threshold | Lower standby loss, dissipates heat during active balancing |
| Active (capacitor shuttle, inductor, or transformer) | Moves charge from higher cells to lower cells | More efficient and faster, more components and cost |
| Zener or clamp | Shunt regulator clamps each cell near its limit | Dissipates all excess current as heat, simple overvoltage backstop |

A typical BMS-like supervisor for a supercapacitor module measures each cell voltage and the module temperature, and its overvoltage trip is independent of the balancing circuit.

### Aging and Derating

Supercapacitor end of life is commonly defined as a capacitance loss of 20 % (80 % of initial capacitance) or an ESR increase to twice the initial value, though definitions vary by manufacturer.

The main aging drivers are:

- **Voltage:** electrolyte decomposition and gas generation rise rapidly near or above rated voltage.
- **Temperature:** reaction rates follow Arrhenius behavior.
- **Current and ripple:** internal heating.
- **Time at high voltage:** calendar aging.

A widely quoted rule of thumb is that lifetime halves for every 10 °C rise above a reference and for every 0.1–0.2 V of voltage above a lower reference. The exact factors are product specific.

$$L = L_0 \cdot 2^{(T_0 - T)/10} \cdot 2^{(V_0 - V)/\Delta V}$$

**Example**

```python
def life_hours(l0_h, t0_c, t_c, v0, v, dv=0.1):
    """Rule-of-thumb lifetime scaling. dv: voltage step that halves lifetime."""
    return l0_h * 2 ** ((t0_c - t_c) / 10.0) * 2 ** ((v0 - v) / dv)

for t_c, v in ((65, 2.7), (45, 2.7), (25, 2.7), (25, 2.5)):
    h = life_hours(1500.0, 65.0, t_c, 2.7, v)
    print(f"T={t_c} C, V={v:.1f} V -> {h:,.0f} h ({h / 8760:.2f} years)")
```

**Output**

```plaintext
T=65 C, V=2.7 V -> 1,500 h (0.17 years)
T=45 C, V=2.7 V -> 6,000 h (0.68 years)
T=25 C, V=2.7 V -> 24,000 h (2.74 years)
T=25 C, V=2.5 V -> 96,000 h (10.96 years)
```

The rated lifetime of 1500 h at maximum temperature and voltage is the datasheet anchor. Extrapolating beyond the tested range is unreliable, because calendar aging and other mechanisms cap real life. Use manufacturer-provided lifetime curves, and treat the rule of thumb as a design intuition only. The practical lesson is that **operating at 90 % of rated voltage and keeping the module cool buys a large lifetime margin** at a modest cost in stored energy, since energy scales with $V^2$.

### Charging and Protection of Supercapacitor Modules

Charging is usually constant current followed by constant voltage, but since there is no chemical taper, the cell simply holds the voltage limit and current falls to leakage. The CC time is:

$$t_{chg} = \frac{C\,\Delta V}{I}$$

**Example**

The 500 F module charged from 8.1 V to 16.2 V at 50 A: $t = 500 \times 8.1/50 = 81$ s.

Protection and operating rules:

- **Precharge:** A discharged supercapacitor looks like a short circuit. Closing a contactor directly to a bus would cause extreme inrush, so precharge through a resistor or use a current-limited converter soft start.
- **Overvoltage protection:** Cell-level monitoring and a hardware trip, independent of software.
- **Overcurrent protection:** Fuses rated for DC interruption at the module voltage, since a supercapacitor can source very large short-circuit currents.
- **Polarity:** Cells are polarized and must not be reverse-biased, so use keyed connectors.
- **Temperature limits:** Operation is commonly specified from about −40 °C to +65 °C or +85 °C. Low-temperature operation is a strength compared with batteries, since ESR rises but remains usable.
- **Ripple current:** Keep converter ripple within the rated value.
- **Stored energy safety:** Modules remain charged after power is removed. Personnel maintenance requires discharging through a bleed resistor and verifying zero voltage. Transport and storage of modules often require shorted terminals per manufacturer guidance.
- **Mechanical:** Cells can swell and vent at abnormal voltage or temperature, so a pressure path and clearance are needed.

Relevant standards and references include IEC 62391 (fixed EDLC for electronic equipment), IEC 62576 (EDLC for hybrid electric vehicles, test methods), and UL 810A (electrochemical capacitors). Applicability and edition depend on product category and region.

### Lithium-Ion Capacitors and Other Hybrid Devices

A **Lithium-Ion Capacitor (LIC)** uses an activated-carbon cathode, which stores charge capacitively, and a graphite (or similar) anode **pre-doped with lithium**, which stores charge by intercalation. The pre-lithiated anode holds a low, stable potential, which raises the cell voltage window (commonly about 2.2 V to 3.8 V) and increases the energy ($E \propto V^2$).

| Attribute | EDLC | LIC | Li-ion power cell |
| --- | --- | --- | --- |
| Voltage window | about 0–2.7 V (aqueous less) | about 2.2–3.8 V | about 2.5–4.2 V (NMC) |
| Specific energy | about 2–10 Wh/kg | about 10–30 Wh/kg | about 100–200 Wh/kg |
| Self-discharge | High | Lower than EDLC | Low |
| Cycle life | Highest | High | Moderate |
| Minimum voltage | Can go to 0 V | Do not discharge below the minimum (about 2.2 V) | Undervoltage cutoff |
| Safety profile | No thermal runaway in the lithium sense, flammable solvent | Contains lithium, needs lithium-ion style protection and transport handling | Thermal runaway risk |

LICs must not be discharged below their minimum voltage, because the anode potential would rise and dissolve the copper current collector. A protective cutoff is required, and modules with multiple LIC cells need balancing just as EDLC modules do. LICs are regulated as lithium-containing products for transport [Unverified, confirm with current dangerous-goods rules].

Other hybrid devices include:

- **Battery-type electrode plus capacitive electrode in one cell:** under research and niche commercial development [Unverified].
- **High-power lithium titanate (LTO) batteries:** a battery that partially overlaps the supercapacitor niche, with high charge rates and long life, at lower energy density than other lithium-ion chemistries.
- **Flow or fuel-cell hybrids:** fuel cells or flow batteries often pair with supercapacitors to cover load transients, since fuel cells respond slowly to power steps.

### Hybrid Energy Storage Systems

#### Why Hybridize

A battery sized only for peak power is oversized for energy, and a battery sized only for energy is stressed by peaks. Peaks raise resistive heating ($\propto I^2 R$), cause voltage sag that triggers undervoltage limits, limit charge acceptance during regeneration (especially when cold), and are commonly associated with faster aging [Unverified as a universal claim, since benefit depends on chemistry and duty cycle].

A supercapacitor absorbs the high-frequency, high-power part of the demand, and the battery supplies the smoothed, near-average part:

| Benefit | Mechanism |
| --- | --- |
| Lower battery peak current | Supercapacitor covers transient peaks |
| Lower battery RMS current and heat | Battery sees smoothed current |
| Regenerative energy capture | Supercapacitor accepts high-power charge pulses that a battery may refuse |
| Better cold-weather performance | Supercapacitor power capability is less temperature dependent |
| Voltage stability | Less battery voltage sag under pulses |
| Ride-through | Short backup for safe shutdown or hot-swap |
| Potential for smaller battery | Battery sized for energy and average power, subject to lifetime and cost analysis |

The costs are the supercapacitor itself, power electronics (for active topologies), control complexity, volume, and another component with its own safety requirements.

#### Topology Taxonomy

```mermaid
flowchart TD
    A[Hybrid Energy Storage Topologies] --> B[Passive parallel]
    A --> C[Semi-active]
    A --> D[Fully active]
    A --> E[Integrated hybrid cell]
    C --> C1[Converter on battery side, supercapacitor on bus]
    C --> C2[Converter on supercapacitor side, battery on bus]
    D --> D1[Two independent bidirectional converters]
    D --> D2[Multi-input converter]
    E --> E1[Lithium-ion capacitor]
    E --> E2[Battery-capacitor hybrid electrodes]
```

| Topology | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Passive parallel | Supercapacitor and battery connected directly to the bus | No converter, simplest, cheapest | Supercapacitor voltage is tied to battery voltage, so little energy is usable, and sharing is set by impedance only |
| Semi-active, converter on battery | Battery through a DC-DC converter, supercapacitor on the bus | Supercapacitor can swing over a wide voltage, battery current is controllable | Bus voltage varies with supercapacitor state, all battery power flows through the converter |
| Semi-active, converter on supercapacitor | Battery on the bus, supercapacitor through a bidirectional converter | Stable bus at battery voltage, converter sized for the peak share only | Battery current is not directly controlled, relies on control of supercapacitor power |
| Fully active | Both through bidirectional converters | Full control of both sources, bus voltage regulated | Highest cost, two converters, conversion loss on all power |
| Integrated hybrid cell | LIC or hybrid-electrode cell | Compact, no power electronics | Less flexible, limited energy and power ratio |

The semi-active topology with a converter on the supercapacitor side is widely favored when the battery voltage is acceptable for the bus, because the converter handles only the transient share [Inference from general design practice].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Fully Active HESS Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Fully Active HESS Architecture (svg_diagram)</text>
<rect x="30" y="110" width="150" height="80" rx="6" fill="#eef3fb" stroke="#33507a" stroke-width="1.5" />
<text x="105" y="140" text-anchor="middle" font-weight="bold" fill="#111111">Battery Pack</text>
<text x="105" y="160" text-anchor="middle" font-size="11" fill="#333333">energy source, BMS</text>
<text x="105" y="176" text-anchor="middle" font-size="10" fill="#555555">smoothed power</text>
<rect x="30" y="330" width="150" height="80" rx="6" fill="#e9f6ee" stroke="#2f6b45" stroke-width="1.5" />
<text x="105" y="360" text-anchor="middle" font-weight="bold" fill="#111111">Supercapacitor Module</text>
<text x="105" y="380" text-anchor="middle" font-size="11" fill="#333333">cell balancing, protection</text>
<text x="105" y="396" text-anchor="middle" font-size="10" fill="#555555">transient power</text>
<rect x="240" y="110" width="130" height="80" rx="6" fill="#fff6e5" stroke="#9a6a00" stroke-width="1.5" />
<text x="305" y="142" text-anchor="middle" font-weight="bold" fill="#111111">Bidirectional</text>
<text x="305" y="160" text-anchor="middle" font-weight="bold" fill="#111111">DC-DC A</text>
<text x="305" y="178" text-anchor="middle" font-size="10" fill="#555555">battery current control</text>
<rect x="240" y="330" width="130" height="80" rx="6" fill="#fff6e5" stroke="#9a6a00" stroke-width="1.5" />
<text x="305" y="362" text-anchor="middle" font-weight="bold" fill="#111111">Bidirectional</text>
<text x="305" y="380" text-anchor="middle" font-weight="bold" fill="#111111">DC-DC B</text>
<text x="305" y="398" text-anchor="middle" font-size="10" fill="#555555">wide input voltage range</text>
<rect x="240" y="225" width="130" height="70" rx="6" fill="#f3eefb" stroke="#5b3a8a" stroke-width="1.5" />
<text x="305" y="252" text-anchor="middle" font-weight="bold" fill="#111111">Energy Management</text>
<text x="305" y="270" text-anchor="middle" font-weight="bold" fill="#111111">System (EMS)</text>
<text x="305" y="286" text-anchor="middle" font-size="10" fill="#555555">power split, limits</text>
<line x1="450" y1="150" x2="450" y2="370" stroke="#8a1c1c" stroke-width="5" />
<text x="462" y="200" font-size="11" fill="#8a1c1c">DC bus</text>
<rect x="560" y="220" width="190" height="80" rx="6" fill="#fdecec" stroke="#8a1c1c" stroke-width="1.5" />
<text x="655" y="250" text-anchor="middle" font-weight="bold" fill="#111111">Motor Drives and Loads</text>
<text x="655" y="270" text-anchor="middle" font-size="11" fill="#333333">regeneration capable</text>
<text x="655" y="286" text-anchor="middle" font-size="10" fill="#555555">peaks and braking pulses</text>
<line x1="180" y1="150" x2="240" y2="150" stroke="#33507a" stroke-width="3" marker-start="url(#arrh)" marker-end="url(#arrh)" />
<line x1="370" y1="150" x2="450" y2="150" stroke="#33507a" stroke-width="3" marker-start="url(#arrh)" marker-end="url(#arrh)" />
<line x1="180" y1="370" x2="240" y2="370" stroke="#33507a" stroke-width="3" marker-start="url(#arrh)" marker-end="url(#arrh)" />
<line x1="370" y1="370" x2="450" y2="370" stroke="#33507a" stroke-width="3" marker-start="url(#arrh)" marker-end="url(#arrh)" />
<line x1="450" y1="260" x2="560" y2="260" stroke="#33507a" stroke-width="3" marker-start="url(#arrh)" marker-end="url(#arrh)" />
<line x1="305" y1="225" x2="305" y2="190" stroke="#5b3a8a" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrd)" />
<line x1="305" y1="295" x2="305" y2="330" stroke="#5b3a8a" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrd)" />
<line x1="450" y1="240" x2="370" y2="240" stroke="#5b3a8a" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrd)" />
<text x="410" y="232" text-anchor="middle" font-size="10" fill="#5b3a8a">bus V, I</text>
<path d="M240,260 L105,260 L105,190" fill="none" stroke="#5b3a8a" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrd)" />
<path d="M105,260 L105,330" fill="none" stroke="#5b3a8a" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrd)" />
<text x="172" y="254" text-anchor="middle" font-size="10" fill="#5b3a8a">BMS limits, cell V</text>
<line x1="30" y1="445" x2="80" y2="445" stroke="#33507a" stroke-width="3" marker-end="url(#arrh)" />
<text x="90" y="449" font-size="11" fill="#333333">power path (bidirectional)</text>
<line x1="280" y1="445" x2="330" y2="445" stroke="#5b3a8a" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrd)" />
<text x="340" y="449" font-size="11" fill="#333333">measurement and setpoints</text>
</svg>

#### Passive Parallel Connection

With the supercapacitor directly across the battery, the load current splits by impedance. For a battery with open-circuit voltage and resistance $R_b$, a supercapacitor with capacitance $C$ and $R_c$, and a load current step $\Delta I$:

$$I_c(t) = \Delta I\,\frac{R_b}{R_b + R_c}\,e^{-t/\tau}, \qquad I_b(t) = \Delta I - I_c(t), \qquad \tau = C\,(R_b + R_c)$$

The supercapacitor takes the initial share in inverse proportion to resistance, then its voltage relaxes toward the battery voltage and the battery takes over. The buffer only helps for pulses shorter than about $\tau$.

**Example**

A 100 F supercapacitor with 2 mΩ ESR in parallel with a battery of 50 mΩ resistance, for a 40 A load step:

```python
import math

R_b, R_c, C, dI = 0.050, 0.002, 100.0, 40.0
tau = C * (R_b + R_c)
i_c0 = dI * R_b / (R_b + R_c)

print(f"tau = {tau:.1f} s, initial supercap share {i_c0:.2f} A")
for t in (0.0, 1.0, 5.2, 15.0):
    i_c = i_c0 * math.exp(-t / tau)
    print(f"t={t:>4.1f} s: supercap {i_c:5.2f} A, battery {dI - i_c:5.2f} A")
```

**Output**

```plaintext
tau = 5.2 s, initial supercap share 38.46 A
t= 0.0 s: supercap 38.46 A, battery  1.54 A
t= 1.0 s: supercap 31.73 A, battery  8.27 A
t= 5.2 s: supercap 14.15 A, battery 25.85 A
t=15.0 s: supercap  2.15 A, battery 37.85 A
```

The battery sees almost none of the step at first, then the full 40 A after about 15 s ($3\tau$). A load pulse much longer than $\tau$ gets no relief.

The passive connection also wastes most of the supercapacitor's energy. Its voltage moves only as much as the battery voltage does. For a 100 F supercapacitor on a bus that swings between 24 V and 23 V, the usable energy is $\tfrac{1}{2} \times 100 \times (24^2 - 23^2) = 2{,}350$ J, about 0.65 Wh. Passive hybrids therefore suit only very short, low-energy transient smoothing.

#### Converter-Based Topologies

An actively controlled supercapacitor can swing over a wide voltage window, which is where most of its energy is. The converter must cover that voltage range, and it must handle a current that rises as the supercapacitor discharges.

For a boost-direction converter that raises a supercapacitor voltage $V_{sc}$ to a bus $V_{bus}$, the duty cycle is:

$$D = 1 - \frac{V_{sc}}{V_{bus}}$$

and the inductor current ripple on the supercapacitor side is:

$$\Delta I_L = \frac{V_{sc}\,D}{L\,f_{sw}}$$

**Example**

A 24 V bus fed from a 16.2 V to 8.1 V supercapacitor module through a 10 µH inductor at 100 kHz:

- At 16.2 V: $D = 1 - 16.2/24 = 0.325$
- At 8.1 V: $D = 1 - 8.1/24 = 0.6625$
- Ripple at 8.1 V: $8.1 \times 0.6625/(10\times10^{-6} \times 10^{5}) \approx 5.4$ A
- Average inductor current at 1500 W and 8.1 V: about $1500/8.1 = 185$ A, so ripple is about 3 %

Current at that level is usually split across interleaved phases (four phases carry about 46 A each), which also lowers the ripple seen at the supercapacitor.

Design considerations for the converter:

- **Voltage window:** Choosing $V_{min}/V_{max} = 0.5$ gives 75 % usable energy and halves the voltage, so current doubles at the low end. A higher $V_{min}$ lowers converter stress at the cost of usable energy.
- **Bidirectional control:** Current control is the inner loop, bus voltage regulation is the outer loop, and supercapacitor voltage and current limits clamp the command.
- **Soft start and precharge:** Limit inrush when the converter first connects.
- **Efficiency:** Conversion loss applies to all power flowing through the converter, so a semi-active topology that routes only the transient power through the converter reduces total loss.
- **Hardware protection:** Overcurrent, overvoltage, and shoot-through protection independent of firmware.

#### Sizing the Supercapacitor

To support a pulse of power $P_{pk}$ lasting $t_{pk}$, with converter efficiency $\eta$, the energy drawn from the supercapacitor is:

$$E_{req} = \frac{P_{pk}\,t_{pk}}{\eta}, \qquad C_{min} = \frac{2\,E_{req}}{V_{max}^2 - V_{min}^2}$$

This is the minimum capacitance to deliver the energy within the voltage window. Larger capacitance lowers current and loss, because the voltage moves less during the pulse. The end-of-pulse voltage and current are:

$$V_{end} = \sqrt{V_0^2 - \frac{2E_{req}}{C}}, \qquad I_{end} = \frac{P_{pk}/\eta}{V_{end}}$$

**Example**

An autonomous mobile robot needs 2 kW acceleration peaks for 4 s, while the battery is limited to 500 W by design. The supercapacitor covers 1500 W for 4 s through a 95 % efficient converter, on a 16.2 V to 8.1 V module.

```python
import math

def size_supercap(p_w, t_s, eta, v_max, v_min):
    e_req = p_w * t_s / eta
    c_min = 2.0 * e_req / (v_max ** 2 - v_min ** 2)
    return e_req, c_min

def end_of_pulse(c_f, e_req, v0, p_w, eta):
    v_end = math.sqrt(v0 ** 2 - 2.0 * e_req / c_f)
    return v_end, (p_w / eta) / v_end

P, T, ETA, VMAX, VMIN = 1500.0, 4.0, 0.95, 16.2, 8.1
e_req, c_min = size_supercap(P, T, ETA, VMAX, VMIN)
print(f"Required energy {e_req:.0f} J, minimum C {c_min:.1f} F")
for c in (c_min, 150.0, 500.0):
    v_end, i_end = end_of_pulse(c, e_req, VMAX, P, ETA)
    print(f"C={c:6.1f} F -> end voltage {v_end:5.2f} V, end current {i_end:6.1f} A")
```

**Output**

```plaintext
Required energy 6316 J, minimum C 64.2 F
C=  64.2 F -> end voltage  8.10 V, end current  194.9 A
C= 150.0 F -> end voltage 13.35 V, end current  118.3 A
C= 500.0 F -> end voltage 15.40 V, end current  102.5 A
```

The minimum capacitance technically meets the energy need, but the converter must then deliver about 195 A at the end of the pulse. A 500 F module barely sags and cuts the end current roughly in half, and it leaves the module mostly charged for the next pulse. Sizing therefore trades supercapacitor cost and volume against converter current rating, loss, and lifetime (shallow cycling within the window reduces stress).

The recharge side also constrains sizing. The supercapacitor must be recharged between pulses from the battery's surplus power, so the average battery power must exceed the average load power by enough to replenish $E_{req}$ within the pulse period.

#### Quantifying the Battery Benefit

Resistive loss in the battery scales with the mean square of current, $P_{loss} = I_{rms}^2 R_b$. An ideal buffer makes the battery supply the average current, which minimizes $I_{rms}$.

**Example**

A periodic load on a 24 V bus draws 40 A for 10 s and 5 A for 50 s, on a 20 Ah battery:

```python
import math

I_hi, T_hi, I_lo, T_lo, V_BUS = 40.0, 10.0, 5.0, 50.0, 24.0
T = T_hi + T_lo
i_avg = (I_hi * T_hi + I_lo * T_lo) / T
i_rms_direct = math.sqrt((I_hi ** 2 * T_hi + I_lo ** 2 * T_lo) / T)
loss_ratio = i_avg ** 2 / i_rms_direct ** 2

e_buf = (I_hi - i_avg) * T_hi * V_BUS                    # J supplied by the supercapacitor
c_min = 2.0 * e_buf / (16.2 ** 2 - 8.1 ** 2)             # on a 16.2 V to 8.1 V module

print(f"Battery RMS current: direct {i_rms_direct:.2f} A, with buffer {i_avg:.2f} A")
print(f"Battery I^2R loss ratio (buffered / direct): {loss_ratio:.3f}")
print(f"Buffer energy {e_buf:.0f} J, minimum C {c_min:.1f} F")
```

**Output**

```plaintext
Battery RMS current: direct 16.96 A, with buffer 10.83 A
Battery I^2R loss ratio (buffered / direct): 0.408
Buffer energy 7000 J, minimum C 71.1 F
```

In the ideal case, battery resistive loss falls by about 59 %, and peak battery current falls from 40 A (2C on a 20 Ah pack) to about 10.8 A (0.54C). The result ignores converter losses, which reduce the net benefit, and the benefit depends on the load being pulsed, since a constant load gives nothing to smooth. Benefits to battery lifetime depend on chemistry and conditions, and should be validated by testing rather than assumed.

#### Energy Management Strategies

The EMS decides how each watt of load demand is split.

| Strategy | Idea | Trade-off |
| --- | --- | --- |
| Rule-based (state machine) | Fixed thresholds on load power and supercapacitor voltage | Simple and robust, not optimal |
| Low-pass filter (frequency splitting) | Battery takes the low-frequency part, supercapacitor takes the rest | Simple, needs supercapacitor voltage feedback |
| Fuzzy logic | Smooth rule blending | Tuning effort |
| Optimization-based (dynamic programming, ECMS) | Minimizes a cost (loss, aging) over a known or predicted profile | Needs a profile or prediction, dynamic programming is offline |
| Model predictive control (MPC) | Optimizes over a horizon with constraints | Compute cost, needs a model and forecast |
| Learning-based | Policy learned from data | Research stage for many robots [Unverified], needs safety supervision |

Mobile robots often have **predictable mission profiles** (known paths and payloads), which makes predictive strategies attractive, because upcoming acceleration and braking energy can be estimated from the motion plan.

**Example**

A first-order low-pass filter with a supercapacitor voltage correction:

```python
from dataclasses import dataclass

@dataclass
class FilterEms:
    tau_s: float = 4.0
    dt_s: float = 1.0
    v_ref: float = 12.0      # target supercapacitor voltage (V)
    k_v: float = 0.0         # W of battery power per volt of supercapacitor voltage error
    p_bat: float = 0.0       # filter state (W), positive = discharge

    def step(self, p_load, v_sc):
        alpha = self.dt_s / (self.tau_s + self.dt_s)
        self.p_bat += alpha * (p_load - self.p_bat)
        p_bat_cmd = self.p_bat + self.k_v * (self.v_ref - v_sc)   # recharge if supercap is low
        return p_bat_cmd, p_load - p_bat_cmd

ems = FilterEms()
for k in range(1, 6):
    p_b, p_s = ems.step(p_load=1000.0, v_sc=12.0)
    print(f"k={k} battery {p_b:6.1f} W supercap {p_s:6.1f} W")
```

**Output**

```plaintext
k=1 battery  200.0 W supercap  800.0 W
k=2 battery  360.0 W supercap  640.0 W
k=3 battery  488.0 W supercap  512.0 W
k=4 battery  590.4 W supercap  409.6 W
k=5 battery  672.3 W supercap  327.7 W
```

For a step from 0 W to 1000 W, the supercapacitor takes the initial surge and the battery ramps toward the full load with a time constant of 4 s. The correction term (with $k_v > 0$) raises the battery share when the supercapacitor voltage is below target so it recharges, and lowers it when the voltage is above target. A production EMS also clamps the battery command to the BMS's charge and discharge limits, and limits the supercapacitor command by its voltage window, current rating, and temperature.

```mermaid
flowchart TD
    A[Measure load power, supercap voltage, battery limits] --> B[Low-pass filter gives battery power reference]
    B --> C[Add supercap voltage correction]
    C --> D{Battery command within BMS limits?}
    D -- No --> E[Clamp to BMS limit, supercap covers remainder]
    D -- Yes --> F[Supercap power is load minus battery]
    E --> G{Supercap voltage and current within limits?}
    F --> G
    G -- No --> H[Request load derating or motion plan change]
    G -- Yes --> I[Send setpoints to converters]
    H --> I
```

### Robotics Applications

| Application | Role of the supercapacitor | Design note |
| --- | --- | --- |
| Manipulator and actuator peaks | Covers start-up and acceleration current pulses | Size for pulse energy and end-of-pulse current |
| Regenerative braking capture | Accepts high-power braking pulses that a cold or full battery may refuse | Captured energy scales with $\tfrac{1}{2}mv^2$, so low-speed robots gain little |
| Legged and dynamic robots | Buffers impact and jump peaks | Short pulses with high power density |
| Dock fast charging | Supercapacitor-only robots recharge in seconds to minutes at stops | Needs high-current interface and frequent stops |
| Ride-through and safe stop | Keeps logic and brakes alive during a fault or pack swap | Size for the safe-stop duration |
| Cold-environment operation | Retains power capability where batteries derate | Charge acceptance and ESR still vary with temperature |
| Motor-drive DC-link support | Stabilizes bus during transients | Interacts with drive capacitors and precharge |
| Drones and small robots | Burst power for takeoff or manoeuvres | Mass is critical |
| Energy harvesting | Buffers intermittent sources such as solar | Low leakage matters (consider LIC) |

**Example: regenerative capture.** A 1000 kg automated guided vehicle moving at 2 m/s has kinetic energy $\tfrac{1}{2}\times1000\times2^2 = 2000$ J (0.56 Wh). At 70 % round-trip capture, about 1400 J is recoverable per stop. Stopping in 2 s corresponds to about 1 kW average braking power. A 500 F module with a usable window of about 49 kJ absorbs this easily, but the energy per stop is small next to a 518 Wh pack (20 Ah at 25.9 V), about 0.1 % of it. Regeneration gives a large benefit only with frequent stops, heavy or fast vehicles, or a battery that cannot accept charge pulses (cold, near full).

**Example: safe-stop ride-through.** A robot arm needs 150 W for 5 s to reach a safe stop from a 24 V bus. The energy is 750 J, and with a 24 V to 12 V window:

$$C = \frac{2 \times 750}{24^2 - 12^2} = \frac{1500}{432} \approx 3.5\ \text{F}$$

Units of this size are small and cheap, and they provide ride-through that does not depend on the main battery.

**Example: supercapacitor-only vehicle.** A 500 F, 16.2 V module has a usable energy of $\tfrac{1}{2}\times500\times(16.2^2 - 8.1^2) = 49{,}208$ J (13.7 Wh) between 16.2 V and 8.1 V. At 200 W the run time is about $49{,}208/200 = 246$ s, about 4 minutes, and a 50 A recharge takes 81 s. This pattern suits short fixed routes with frequent charging stops, and not long missions.

### Safety Considerations

| Hazard | Cause | Mitigation |
| --- | --- | --- |
| Arc flash and burns | Very high short-circuit current and stored energy | DC-rated fuses, insulated busbars, discharge procedure, touch-safe connectors |
| Electric shock | Charged modules remain energized | Bleed resistors, voltage indicators, lockout procedures |
| Overvoltage on a cell | Capacitance or leakage mismatch | Balancing, cell monitoring, hardware trip |
| Reverse polarity | Wiring error or unbalanced discharge | Keyed connectors, reverse-polarity protection |
| Overtemperature and venting | High RMS current, high ambient, overvoltage | Temperature sensing, derating, vent path |
| Inrush at connection | Discharged capacitor acts as a short | Precharge or soft start |
| LIC deep discharge | Falls below minimum voltage | Undervoltage cutoff |
| Lithium-specific hazards (LIC) | Contains lithium | Lithium-ion style safety, transport handling |
| Flammable electrolyte | Organic solvents | Enclosure design, fire protection |

An EDLC does not undergo lithium-ion style thermal runaway, but it still stores energy that can cause fires and burns, and organic electrolytes are flammable. Hybrid systems also inherit the battery's safety requirements, including independent hardware protection and a defined safe state, and the supervisor must continue to function if the EMS fails.

### Validation and Testing

| Test | Purpose |
| --- | --- |
| Capacitance and ESR characterization | Verify rated values under defined current, window, and temperature |
| Self-discharge and leakage | Measure voltage decay and float current over hours to days |
| Pulse power test | Verify efficiency and heating under the real pulse profile |
| Balancing verification | Introduce capacitance and leakage mismatch, verify cell voltages stay within limits |
| Endurance and accelerated aging | Cycle or float at high voltage and temperature, track capacitance and ESR |
| Thermal survey | Measure cell and busbar temperature at worst-case RMS current |
| Converter characterization | Efficiency across the supercapacitor voltage window, stability, ripple |
| EMS validation | Replay recorded robot power profiles, verify limits and recovery of supercapacitor voltage |
| Fault injection | Sensor failure, communication loss, converter fault, open balancing wire |
| Low-temperature and high-temperature tests | Verify ESR, derating, and protection at the extremes |
| Short-circuit and overvoltage protection tests | Verify fuse and hardware trip behavior |

Validation should use recorded power profiles from the actual robot. A synthetic profile can hide the pulse spectrum that determines whether the supercapacitor fully recharges between pulses.

### Common Pitfalls

- Connecting a supercapacitor passively in parallel and expecting significant energy or long-pulse relief.
- Sizing only from energy and ignoring the converter current rise at low supercapacitor voltage.
- Assuming the full stored energy $\tfrac{1}{2}CV^2$ is usable, when the voltage window limits it.
- Running at rated voltage and high temperature continuously, shortening lifetime.
- Omitting cell balancing or relying only on passive leakage matching, so one cell exceeds its voltage rating.
- Energizing a discharged module without precharge, causing large inrush.
- Using fuses without adequate DC voltage and interrupt rating for a module that can source thousands of amperes.
- Expecting a supercapacitor to hold energy for days, given its self-discharge.
- Discharging a lithium-ion capacitor below its minimum voltage.
- Assuming battery lifetime gains without testing, since they depend on chemistry and duty cycle.
- Ignoring that the supercapacitor must recharge between pulses, so the average battery power budget is too low.
- Sizing the regenerative capture from mass alone while ignoring that captured energy scales with speed squared.
- Letting the EMS be the only protection, instead of independent hardware limits.
- Forgetting that modules remain charged when disconnected, which is a hazard for maintenance and shipping.

**Key Points**

- A supercapacitor stores energy electrostatically in the double layer, giving very high power density, very long cycle life, and low energy density.
- Stored energy is $E = \tfrac{1}{2}CV^2$, and usable energy in a window is $\tfrac{1}{2}C(V_{max}^2 - V_{min}^2)$, so halving the voltage window edge yields 75 % of the energy.
- ESR sets power capability ($P_{max} = V^2/(4R_{ESR})$) and heating, and constant-power loads draw rising current as voltage falls.
- Series strings need balancing, since the lowest-capacitance cell sees the highest voltage.
- Lifetime depends strongly on voltage and temperature, and operating below rated voltage and keeping cool extends it substantially.
- Lithium-ion capacitors raise energy density through a pre-lithiated anode and wider voltage window, with a minimum voltage limit and lithium-related handling.
- A HESS lets the battery supply smoothed power while the supercapacitor covers transients, which lowers battery peak and RMS current and helps regeneration.
- Passive parallel hybrids relieve only pulses shorter than about $\tau = C(R_b + R_c)$, and they waste most supercapacitor energy.
- Converter-based topologies give access to the supercapacitor's full voltage window, at the cost of conversion loss and complexity.
- Sizing trades capacitance against converter current, and the supercapacitor must recharge between pulses.
- An EMS splits power using rules, filters, or predictive optimization, and independent hardware protection stays in place underneath it.
- Stored energy and very high short-circuit current make supercapacitor modules a burn and arc hazard, even without thermal runaway.

**Conclusion**

Supercapacitors and hybrid energy storage address a mismatch between what robots demand, which is brief high-power pulses on top of a modest average, and what batteries are best at, which is storing large amounts of energy. Used as a power buffer behind a converter and managed by an energy management system, a supercapacitor reduces battery peak current and heating, captures regenerative pulses, and provides ride-through. The design depends on modeling the pulse profile honestly, sizing for both energy and converter current, keeping cell voltage and temperature well below limits, and proving the benefit with measured robot power profiles instead of assuming it.

**Related Topics**

- Battery management system architecture and charge-limit communication
- Bidirectional DC-DC converter design and control (interleaved buck-boost)
- Energy management strategies: dynamic programming, ECMS, and model predictive control
- Lithium-ion capacitor and hybrid electrode technologies
- Regenerative braking and energy recovery in mobile robots and manipulators
- Motor-drive DC-link design and precharge circuits
- Battery aging under pulsed loads and charge-acceptance limits at low temperature
- Fast and opportunity charging strategies for supercapacitor and battery fleets
- Battery safety, arc-flash protection, and DC fusing
- Fuel-cell and supercapacitor hybrid power systems for mobile robots