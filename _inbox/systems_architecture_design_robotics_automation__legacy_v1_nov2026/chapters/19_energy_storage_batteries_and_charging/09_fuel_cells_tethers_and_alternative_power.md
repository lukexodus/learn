## Fuel Cells, Tethers and Alternative Power


### Overview

Battery-electric power is the default for mobile robots, but it is limited by specific energy (energy per unit mass, Wh/kg) and by recharge time. Three families of architectures extend the operating envelope:

1. **Fuel cells** convert the chemical energy of a fuel (usually hydrogen) directly into electricity, decoupling energy capacity (tank size) from power capacity (stack size).
2. **Tethers** move the energy source off the robot entirely. A cable supplies power, and often data, from a ground or vehicle-mounted source, giving unlimited endurance at the cost of mobility.
3. **Alternative power sources and delivery methods** include solar photovoltaics, supercapacitors, combustion generators, radioisotope sources, wireless (contactless) power transfer, conductive rails, and energy harvesting.

In practice, most robust designs are **hybrids**: a primary source sized for average power, plus a battery or supercapacitor sized for transients and emergency reserve.

**Key Points**

- Fuel cells scale energy and power independently; batteries do not.
- Hydrogen has a very high specific energy (about 33.3 kWh/kg, lower heating value), but system-level figures are much lower once tank, stack, and balance-of-plant mass are included.
- A tether turns an energy-storage problem into a power-transmission problem governed by $P_{loss} = I^2 R$. High-voltage DC is the standard remedy.
- Hybridization (fuel cell or tether plus battery) is the norm because the primary source is slow, degrades under load cycling, or can fail.
- Safety (hydrogen handling, high-voltage cables, tether-break contingencies) is a first-order design driver, not an afterthought.

---

### Power Source Landscape

Figures are approximate, vary by product, chemistry, scale, and version, and should be verified against datasheets.

| Source | Approx. specific energy or power | Strengths | Limitations |
| --- | --- | --- | --- |
| Li-ion cell | 150–270 Wh/kg (cell); less at pack level | Mature, efficient, high power | Energy-limited, slow recharge |
| Supercapacitor | 3–10 Wh/kg; very high specific power | Millions of cycles, instant charge | Very low energy, voltage sags with discharge |
| Hydrogen (fuel only, LHV) | about 33,300 Wh/kg | Highest specific energy among common fuels | Low volumetric density, storage mass, safety |
| Methanol (LHV) | about 5,500 Wh/kg | Liquid, easy logistics | Low power density in DMFCs |
| Ammonia (LHV) | about 5,200 Wh/kg | Liquid under moderate pressure, carbon-free | Toxicity, needs cracker or high-temperature cell |
| Gasoline (LHV) | about 12,000 Wh/kg | Easy logistics, high endurance | 15–30% engine efficiency, noise, emissions |
| Radioisotope generator | about 2–3 W(e)/kg, decades of life | Independent of sunlight | Regulatory burden, very low power, cost |
| Solar PV | about 150–250 W/m² peak at module level | No fuel | Weather, area, and mass limited |

---

### Fuel Cell Fundamentals

#### Electrochemistry of the PEM Fuel Cell

A proton exchange membrane fuel cell (PEMFC) splits hydrogen into protons and electrons at the anode. The membrane passes only protons, so the electrons travel through the external load.

- Anode: $H_2 \rightarrow 2H^+ + 2e^-$
- Cathode: $\tfrac{1}{2}O_2 + 2H^+ + 2e^- \rightarrow H_2O$
- Overall: $H_2 + \tfrac{1}{2}O_2 \rightarrow H_2O + \text{heat} + \text{electricity}$

The reversible (thermodynamic) cell voltage follows from the Gibbs free energy change, with $n = 2$ electrons per $H_2$ molecule and Faraday constant $F = 96485\ \text{C/mol}$:

$$E_{rev} = \frac{-\Delta G}{nF} \approx 1.229\ \text{V (25 °C, liquid water)}$$

The Nernst equation corrects this for reactant and product activities:

$$E = E^0 + \frac{RT}{2F}\ln\left(\frac{p_{H_2}\, p_{O_2}^{1/2}}{p_{H_2O}}\right)$$

#### Polarization Curve and Losses

Real cell voltage falls below $E$ due to three loss mechanisms:

$$V_{cell} = E - \eta_{act} - \eta_{ohm} - \eta_{conc}$$

- **Activation loss** (Tafel form, dominant at low current): $\eta_{act} = \frac{RT}{\alpha n F}\ln\frac{i}{i_0}$
- **Ohmic loss** (membrane and contact resistance, dominant in the mid-range): $\eta_{ohm} = i R_{\Omega}$
- **Concentration loss** (mass transport limits, dominant at high current): $\eta_{conc} = -\frac{RT}{nF}\ln\left(1 - \frac{i}{i_L}\right)$

Here $i$ is current density, $i_0$ is exchange current density, $\alpha$ is the charge transfer coefficient, and $i_L$ is the limiting current density.

The practical consequence is that **efficiency is highest at light load and falls as power rises**. The opposite is true of power density. Stacks are typically operated around 0.6–0.75 V per cell as a compromise.

#### Efficiency

On a lower-heating-value (LHV) basis, the thermoneutral voltage is $241.8\ \text{kJ/mol} / (2F) \approx 1.253\ \text{V}$. On a higher-heating-value (HHV) basis it is about 1.481 V.

$$\eta_{stack,LHV} = \mu_f \frac{V_{cell}}{1.253}$$

where $\mu_f$ is fuel utilization (fraction of hydrogen actually consumed, the rest being purged or recirculated). System efficiency is lower because the balance-of-plant (compressor, fans, pumps, controller) consumes power:

$$P_{net} = P_{stack} - P_{BoP}$$

Parasitic loads are commonly cited in the range of roughly 10–20% of stack power, but this varies widely with stack type, size, and operating point.

#### Stack Power, Hydrogen Flow, and Heat

For a stack of $N$ series cells at current $I$:

$$P_{stack} = N\, V_{cell}\, I$$



$$\dot{m}_{H_2} = \frac{N\, I\, M_{H_2}}{2F} \approx 1.045\times10^{-8}\ \text{kg/(s·A·cell)} \cdot N I$$



$$\dot{n}_{O_2} = \frac{N I}{4F}\quad\text{(air flow is this divided by 0.21, times a stoichiometric ratio } \lambda \approx 1.5\text{–}2.5\text{)}$$

Waste heat is approximately (LHV basis, ignoring latent heat of vaporization):

$$Q \approx N I (1.253 - V_{cell})$$

For a 40-cell stack at 38.5 A and 0.65 V/cell, the electrical output is about 1.0 kW and waste heat is about 0.93 kW. **Thermal management is therefore as large a design task as the electrical side.**

---

### Fuel Cell Types

| Type | Electrolyte | Operating temp. | Fuel | Robotics relevance |
| --- | --- | --- | --- | --- |
| PEMFC | Polymer membrane | about 60–80 °C | Pure H2 | Dominant for UAVs, AGVs, forklifts, UGVs; fast start, good dynamics |
| HT-PEMFC | PBI-type membrane | about 120–200 °C | H2, reformate | CO-tolerant, simpler water management, slower start |
| DMFC | Polymer membrane | about 60–90 °C | Methanol solution | Small portable loads; low power density |
| SOFC | Ceramic oxide | about 600–1000 °C | H2, hydrocarbons, ammonia | Long-endurance UAV or APU concepts; slow start, thermal-cycling stress |
| AFC | Alkaline (KOH) | about 60–90 °C | Pure H2, pure O2 | Historically space; CO2-sensitive |
| PAFC / MCFC | Phosphoric acid / molten carbonate | about 150–220 °C / 600–700 °C | H2, reformate | Stationary only |

---

### Fuel Cell System Architecture

A fuel cell is a subsystem, not just a stack. The diagram below shows the typical PEM balance-of-plant.

```mermaid
flowchart LR
    T["H2 Tank"] --> R["Pressure Regulator"]
    R --> V["Supply Valve"]
    V --> A["Stack Anode"]
    A --> RC["Recirculation Ejector or Pump"]
    RC --> A
    A --> P["Purge Valve"]
    AIR["Air Filter"] --> B["Blower or Compressor"]
    B --> H["Humidifier"]
    H --> C["Stack Cathode"]
    C --> EX["Exhaust Water Vapor"]
    CP["Coolant Pump and Radiator"] --> S["Stack"]
    S --> DC["Boost DC-DC Converter"]
    DC --> BUS["DC Bus"]
    CTRL["Stack Controller"] -.-> V
    CTRL -.-> B
    CTRL -.-> CP
    CTRL -.-> P
```

#### Subsystems

- **Hydrogen subsystem:** high-pressure regulator, solenoid valves, pressure and temperature sensors, recirculation (ejector or pump), and a periodic purge valve that removes accumulated nitrogen and water from the anode loop.
- **Air subsystem:** filter, blower or compressor (the largest parasitic load), and humidification (membrane humidifier, or self-humidified design for small stacks).
- **Thermal subsystem:** coolant loop with pump and radiator for liquid-cooled stacks. Small open-cathode stacks use a single fan for both oxidant supply and cooling.
- **Electrical subsystem:** a boost DC-DC converter regulates the wide, load-dependent stack voltage onto the bus. A blocking diode or contactor prevents reverse current, because a fuel cell cannot absorb power.
- **Control subsystem:** monitors total and per-cell voltage, regulates pressures and temperatures, sequences start-up and shutdown, and triggers safe shutdown on faults.

**Key Points**

- A fuel cell can only source power. Regenerative energy and transients must be absorbed by a battery, supercapacitor, or dissipation element.
- Stack voltage drops with current, so a DC-DC converter is required for a stable bus.
- Start-up is not instantaneous. Low-temperature PEM stacks typically need seconds to minutes, and SOFCs far longer. Behavior varies by vendor.

---

### Hydrogen Storage

| Method | Approx. condition | Volumetric density (H2) | Notes |
| --- | --- | --- | --- |
| Compressed gas, 350 bar | Type III/IV vessels | about 24 kg/m³ (about 0.8 kWh/L LHV, fuel only) | Most common for UAVs, UGVs |
| Compressed gas, 700 bar | Type IV vessels | about 40 kg/m³ (about 1.3 kWh/L LHV, fuel only) | Higher density, heavier fittings, higher cost |
| Liquid hydrogen | about −253 °C | about 71 kg/m³ | Boil-off and cryogenic insulation limit small robots |
| Metal hydride | Low pressure, reversible | Good volumetric, poor gravimetric | Endothermic desorption, heavy, inherently safer |
| Chemical carriers | Ammonia, methanol, borohydride, LOHC | Varies | Need reformer, cracker, or direct-fuel cell; added complexity |

System-level gravimetric storage (hydrogen mass divided by hydrogen plus vessel mass) is often a few percent for small compressed-gas tanks and improves with scale. Treat any single figure as [Inference] unless taken from a specific vessel datasheet.

---

### Worked Example: Sizing a Hydrogen System

**Example**

A 1 kW (electrical) PEM stack with 40 cells operates at 0.65 V per cell. Compute the current, hydrogen use, and the mass of hydrogen for a 4-hour mission.

```python
F = 96485.0          # C/mol
M_H2 = 2.016e-3      # kg/mol
LHV_H2 = 33.33       # kWh/kg

def h2_rate_kg_per_h(n_cells, current_a, utilization=1.0):
    return n_cells * current_a * M_H2 / (2 * F) * 3600 / utilization

n_cells, v_cell, p_target = 40, 0.65, 1000.0
i = p_target / (n_cells * v_cell)
rate = h2_rate_kg_per_h(n_cells, i)
eff_lhv = v_cell / 1.253

print(f"Stack current       : {i:.1f} A")
print(f"H2 consumption      : {rate:.4f} kg/h")
print(f"Chemical input (LHV): {rate * LHV_H2:.2f} kW")
print(f"Stack efficiency    : {100 * eff_lhv:.1f} % (LHV, before BoP and utilization)")
print(f"H2 for 4 h mission  : {rate * 4:.3f} kg")
```

**Output**



```
Stack current       : 38.5 A
H2 consumption      : 0.0579 kg/h
Chemical input (LHV): 1.93 kW
Stack efficiency    : 51.9 % (LHV, before BoP and utilization)
H2 for 4 h mission  : 0.231 kg
```

Applying a net system efficiency that accounts for balance-of-plant and purge losses lowers usable electrical output per kilogram of hydrogen, so the real fuel requirement is higher. Budget margin accordingly and validate against measured stack data.

---

### Hybrid Architecture and Energy Management

A fuel cell responds slowly and degrades under aggressive load cycling. A battery (or supercapacitor) responds instantly and absorbs regeneration. Combining them gives each source the role it is best at.

#### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 395" width="780" height="395" font-family="sans-serif" font-size="12">
<title>Hybrid Power Architecture (svg_diagram)</title>
<rect width="780" height="395" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold">Hybrid Fuel Cell, Battery and Tether Power Architecture (svg_diagram)</text>
<rect x="20" y="60" width="95" height="50" fill="#e8f1fb" stroke="#333" />
<text x="67" y="89" text-anchor="middle">H2 Tank</text>
<line x1="115" y1="85" x2="135" y2="85" stroke="#333" marker-end="url(#arr)" />
<rect x="135" y="60" width="95" height="50" fill="#e8f1fb" stroke="#333" />
<text x="182" y="89" text-anchor="middle">Regulator</text>
<line x1="230" y1="85" x2="250" y2="85" stroke="#333" marker-end="url(#arr)" />
<rect x="250" y="60" width="95" height="50" fill="#e8f1fb" stroke="#333" />
<text x="297" y="89" text-anchor="middle">FC Stack</text>
<line x1="345" y1="85" x2="365" y2="85" stroke="#333" marker-end="url(#arr)" />
<rect x="365" y="60" width="110" height="50" fill="#fdf1d8" stroke="#333" />
<text x="420" y="89" text-anchor="middle">Boost DC-DC</text>
<line x1="420" y1="110" x2="420" y2="200" stroke="#333" marker-end="url(#arr)" />
<rect x="30" y="200" width="720" height="12" fill="#444" />
<text x="36" y="194" font-weight="bold">DC Bus</text>
<rect x="555" y="60" width="105" height="50" fill="#e6f4e6" stroke="#333" />
<text x="607" y="82" text-anchor="middle">Motor</text>
<text x="607" y="98" text-anchor="middle">Drives</text>
<rect x="668" y="60" width="105" height="50" fill="#e6f4e6" stroke="#333" />
<text x="720" y="82" text-anchor="middle">Compute</text>
<text x="720" y="98" text-anchor="middle">Sensors</text>
<line x1="607" y1="200" x2="607" y2="110" stroke="#333" marker-end="url(#arr)" />
<line x1="720" y1="200" x2="720" y2="110" stroke="#333" marker-end="url(#arr)" />
<rect x="60" y="250" width="110" height="44" fill="#fdf1d8" stroke="#333" />
<text x="115" y="269" text-anchor="middle">Bidirectional</text>
<text x="115" y="285" text-anchor="middle">DC-DC</text>
<line x1="115" y1="212" x2="115" y2="250" stroke="#333" marker-start="url(#arr)" marker-end="url(#arr)" />
<rect x="60" y="335" width="110" height="44" fill="#fbe6e6" stroke="#333" />
<text x="115" y="354" text-anchor="middle">Battery or</text>
<text x="115" y="370" text-anchor="middle">Supercapacitor</text>
<line x1="115" y1="294" x2="115" y2="335" stroke="#333" marker-start="url(#arr)" marker-end="url(#arr)" />
<rect x="300" y="250" width="120" height="44" fill="#fdf1d8" stroke="#333" />
<text x="360" y="269" text-anchor="middle">Isolated HV</text>
<text x="360" y="285" text-anchor="middle">DC-DC</text>
<line x1="360" y1="250" x2="360" y2="212" stroke="#333" marker-end="url(#arr)" />
<rect x="300" y="335" width="120" height="44" fill="#ececec" stroke="#333" />
<text x="360" y="354" text-anchor="middle">Ground HV DC</text>
<text x="360" y="370" text-anchor="middle">Supply</text>
<line x1="360" y1="335" x2="360" y2="294" stroke="#333" marker-end="url(#arr)" />
<text x="368" y="319" font-size="11">Tether</text>
<rect x="555" y="250" width="200" height="60" fill="#f3e8fb" stroke="#333" />
<text x="655" y="275" text-anchor="middle">Energy Management</text>
<text x="655" y="293" text-anchor="middle">System (EMS)</text>
<line x1="555" y1="272" x2="420" y2="272" stroke="#333" stroke-dasharray="5,4" marker-end="url(#arr)" />
<text x="487" y="266" text-anchor="middle" font-size="10">setpoints</text>
</svg>

The fuel cell feeds the bus through a unidirectional boost converter. The battery connects through a bidirectional converter. An optional tether feeds the bus through an isolated high-voltage converter, and the EMS arbitrates among sources.

#### Topologies

| Topology | Description | Trade-off |
| --- | --- | --- |
| Passive | Fuel cell and battery directly paralleled (with diode) | Simple, but bus voltage and power split are uncontrolled |
| Semi-active | One source behind a DC-DC converter | Moderate cost, partial control |
| Fully active | Every source behind its own converter | Full control and optimization, added mass and loss |

#### Sizing Rules

- Size the fuel cell for the **average** mission power plus converter losses: $P_{fc} \ge P_{avg}/\eta_{conv}$.
- Size the battery for the **energy of excursions above the fuel cell output** and for peak power:

$$E_{batt} \ge \frac{\int \left(P_{load} - P_{fc}\right)^{+} dt}{DoD_{usable}}$$

where $(\cdot)^{+}$ keeps only positive values and $DoD_{usable}$ is the usable depth of discharge.

- Retain enough battery reserve for a safe shutdown, return, or landing if the fuel cell faults.

#### Energy Management Strategies

- **Rule-based / state machine:** thresholds on state of charge (SOC, the fraction of remaining battery capacity) and load. Simple and deterministic, and the most common in fielded systems.
- **Load-following with SOC correction:** the fuel cell tracks load plus a proportional SOC term, with a ramp-rate limit.
- **Equivalent Consumption Minimization Strategy (ECMS):** converts battery energy into an equivalent hydrogen cost and minimizes instantaneous total consumption.
- **Model Predictive Control (MPC):** optimizes the power split over a horizon using a mission forecast.

**Example**

A load-following EMS with SOC correction and a fuel cell ramp-rate limit:

```python
from dataclasses import dataclass

@dataclass
class EmsConfig:
    fc_max_w: float = 1000.0
    fc_min_w: float = 100.0
    ramp_w_per_s: float = 50.0
    soc_target: float = 0.60
    kp: float = 2000.0          # W per unit SOC error

def fc_setpoint(load_w, soc, prev_fc_w, dt, cfg):
    target = load_w + cfg.kp * (cfg.soc_target - soc)
    target = min(max(target, cfg.fc_min_w), cfg.fc_max_w)
    max_step = cfg.ramp_w_per_s * dt
    fc_w = prev_fc_w + max(-max_step, min(max_step, target - prev_fc_w))
    battery_w = load_w - fc_w      # positive = battery discharging
    return fc_w, battery_w

cfg = EmsConfig()
fc = 300.0
for load in [600, 600, 1500]:
    fc, batt = fc_setpoint(load, soc=0.60, prev_fc_w=fc, dt=1.0, cfg=cfg)
    print(f"load={load:5.0f} W  fc={fc:6.1f} W  battery={batt:6.1f} W")
```

**Output**



```
load=  600 W  fc= 350.0 W  battery= 250.0 W
load=  600 W  fc= 400.0 W  battery= 200.0 W
load= 1500 W  fc= 450.0 W  battery=1050.0 W
```

The ramp limit holds the fuel cell to smooth changes while the battery absorbs the burst. Real controllers also need fault handling, hysteresis, and sensor validation, and behavior will vary with the actual stack and converter dynamics.

---

### Fuel Cell Degradation and Operating Practice

Commonly cited degradation mechanisms for PEM stacks (specific thresholds vary by vendor and should be taken from stack documentation):

- **Catalyst degradation:** platinum dissolution and agglomeration, accelerated by high cell potential (idle, open circuit) and by potential cycling.
- **Membrane damage:** chemical thinning and pinholes, worsened by humidity and thermal cycling.
- **Carbon support corrosion:** occurs during start-up, shutdown, and fuel starvation.
- **Flooding and drying:** water imbalance causes voltage instability or rising resistance.
- **Contamination:** CO, sulfur compounds, and ammonia in fuel or air poison the catalyst or membrane.

Mitigations include limiting idle potential with a minimum-load floor, smoothing load with the battery, avoiding repeated fast cold starts, filtering intake air, and monitoring individual cell voltages.

---

### Safety and Standards

Hydrogen-specific hazards:

- Wide flammability range in air (approximately 4–75% by volume) and very low ignition energy.
- Nearly invisible flame in daylight, and no odor unless an odorant is added.
- Hydrogen embrittlement of some metals and rapid permeation through some polymers.
- High-pressure vessel hazards (stored energy, rapid decompression).

Engineering controls: hydrogen leak sensors near tank and stack, ventilation, leak-tight fittings with periodic leak testing, pressure relief devices, flame-resistant routing away from ignition sources, and automatic shutdown valves.

Relevant standard families (verify the current edition and applicability for your jurisdiction and use case):

- IEC 62282 series (fuel cell technologies, including micro fuel cell power system safety)
- ISO 14687 (hydrogen fuel quality)
- ISO 16111 (transportable gas storage devices using reversible metal hydrides)
- Applicable pressure-vessel and dangerous-goods transport regulations, which can restrict shipping and air transport of cylinders

---

### Tethered Power

#### When to Use a Tether

- Robots with a fixed or bounded work volume: tethered UAVs for persistent surveillance or communications relay, pipe and tank crawlers, inspection robots in nuclear or mining environments, facade-cleaning platforms.
- Underwater remotely operated vehicles (ROVs), where the umbilical carries power, video, and control.
- Industrial manipulators, where cable carriers, dress packs, and rotary joints carry power and signals.
- Any robot where unlimited endurance or very high power outweighs the mobility cost.

#### Electrical Design: Why High Voltage

For a constant-power load $P_L$ at the far end of a tether with loop resistance $R_{loop}$ and supply voltage $V_s$:

$$V_L (V_s - V_L) = P_L R_{loop}\quad\Rightarrow\quad V_L = \frac{V_s + \sqrt{V_s^2 - 4 P_L R_{loop}}}{2}$$



$$I = \frac{P_L}{V_L},\qquad P_{loss} = I^2 R_{loop}$$



$$R_{loop} = \rho \frac{2L}{A}\quad (\rho_{Cu} \approx 1.68\times10^{-8}\ \Omega\text{·m})$$

A solution exists only if $V_s^2 \ge 4 P_L R_{loop}$. The maximum deliverable power is $P_{max} = V_s^2/(4R_{loop})$. A constant-power load on a low-voltage line can therefore collapse outright when it demands too much.

**Example**

A 1.5 kW load on a 100 m tether using two 0.2 mm² copper conductors:

```python
import math

def tether_solution(p_load, v_supply, length_m, area_mm2, rho=1.68e-8):
    r_loop = rho * (2 * length_m) / (area_mm2 * 1e-6)
    disc = v_supply**2 - 4 * r_loop * p_load
    if disc < 0:
        return None
    v_load = (v_supply + math.sqrt(disc)) / 2
    i = p_load / v_load
    return r_loop, v_load, i, i * i * r_loop

for vs in (48, 400, 800):
    res = tether_solution(1500, vs, 100, 0.2)
    if res is None:
        print(f"Vs={vs:4d} V  infeasible (exceeds maximum power transfer)")
    else:
        r, vl, i, loss = res
        print(f"Vs={vs:4d} V  V_load={vl:6.1f} V  I={i:5.2f} A  "
              f"loss={loss:6.1f} W ({100 * loss / 1500:4.1f} % of load power)")
```

**Output** (rounded)



```
Vs=  48 V  infeasible (exceeds maximum power transfer)
Vs= 400 V  V_load= 321.7 V  I= 4.66 A  loss= 365.3 W (24.4 % of load power)
Vs= 800 V  V_load= 767.2 V  I= 1.96 A  loss=  64.2 W ( 4.3 % of load power)
```

Here $R_{loop} = 16.8\ \Omega$, so a 48 V supply could deliver at most about 34 W. Raising the voltage cuts current and therefore cuts loss quadratically. The price is an onboard isolated step-down converter (mass, efficiency loss, EMI) and stricter insulation and safety requirements.

The copper alone in this example is about 0.36 kg for 200 m of conductor (volume times density of roughly 8960 kg/m³). Insulation, shielding, strength member, and jacket raise total tether mass noticeably. The per-meter mass is a design input, not a constant.

#### Mechanical Design

- **Strength member:** aramid (e.g., Kevlar-type) or high-modulus polyethylene fibers carry tension so copper does not. Conductors are typically helically laid to tolerate flexing.
- **Weight and drag:** an aerial tether adds weight to the vehicle (for a vertical run of length $L$ and linear density $\lambda$, the extra load is $F = \lambda L g$) and aerodynamic drag in wind. With an assumed $\lambda = 6\ \text{g/m}$ and $L = 100\ \text{m}$, the extra load is about 5.9 N. The real value depends on the cable construction.
- **Catenary sag:** for a horizontally tensioned span with horizontal tension $H$ and weight per unit length $w$, the profile is

$$y(x) = \frac{H}{w}\left(\cosh\frac{w x}{H} - 1\right)$$

- **Bend radius, torsion, and fatigue:** observe the manufacturer's minimum bend radius, avoid twist accumulation, and plan flex-life testing for repeatedly moving cables.
- **Environment:** abrasion, UV, seawater, chemicals, and temperature extremes drive jacket material selection.

#### Tether Management

- **Spool or winch:** motorized reels with tension control pay out and retrieve cable, avoiding slack that can snag and over-tension that can pull the vehicle.
- **Tension loop:** a load cell or motor-current estimate feeds a controller that regulates payout to hold a setpoint tension band.
- **Slip rings or rotary unions:** pass power and data through rotating reels. HV rotary joints need careful insulation design.
- **Underwater tether management systems (TMS):** a intermediate cage or garage decouples vessel heave from the vehicle's tether.
- **Data integration:** fiber optics, twisted pairs with Ethernet, or power-line communication can share the tether, with EMI from switching converters as the main design concern.

#### Safety and Fault Management

- **Insulation monitoring and ground-fault detection** with automatic HV shutoff.
- **Interlocks** that de-energize the tether on connector disconnect or cable break.
- **Arc and overcurrent protection** at the source.
- **Pre-charge and soft-start** to limit inrush into the onboard converter.
- **Tether-loss contingency:** a mobile platform should carry a battery sized to reach a safe state, and an aerial platform may need a recovery device. Regulations for tethered aircraft vary by jurisdiction.
- **Cable inspection regime:** periodic insulation resistance and high-potential testing, plus visual inspection for jacket damage.

---

### Contactless and Conductive Power Delivery

#### Inductive Power Transfer (IPT)

Two magnetically coupled coils, tuned with capacitors to resonate at the operating frequency, transfer power across an air gap:

$$f_0 = \frac{1}{2\pi\sqrt{LC}}$$

The theoretical maximum link efficiency for coupling coefficient $k$ and coil quality factors $Q_1$, $Q_2$ is

$$\eta_{max} = \frac{k^2 Q_1 Q_2}{\left(1 + \sqrt{1 + k^2 Q_1 Q_2}\right)^2}$$

High efficiency therefore needs good coupling (small gap, good alignment) and high-$Q$ coils. Typical uses include AGV opportunity charging pads at stations, contactless energy rails in automated warehouses, and sealed charging for washdown or explosive atmospheres. End-to-end efficiencies in real systems are commonly quoted in the mid-80s to mid-90s percent for well-aligned systems [Inference: varies strongly with gap, alignment, and power electronics].

#### Other Delivery Methods

- **Conductive charging contacts and docking:** simple and efficient, but subject to wear, contamination, and arcing.
- **Busbars and sliding-contact rails:** continuous power for AGVs or gantry robots. Continuous exposure demands shrouding for shock protection.
- **Laser or microwave power beaming:** remote power to UAVs or sensors. End-to-end efficiency is typically low and eye and RF safety constraints are strict.
- **Battery swapping:** trades charging time for mechanical automation and a stock of packs.

---

### Other Alternative Power Sources

#### Solar Photovoltaics

$$P = G\, A\, \eta_{pv}\, \eta_{mppt}$$

where $G$ is irradiance, $A$ is area, and $\eta_{mppt}$ is the efficiency of the maximum power point tracker (MPPT) converter.

**Example**

A 0.5 m² panel at 800 W/m² with 22% cell efficiency and a 95% MPPT yields $800 \times 0.5 \times 0.22 \times 0.95 \approx 83.6\ \text{W}$. With 5 equivalent full-sun hours per day, daily yield is about 0.52 kWh. Solar suits high-altitude long-endurance aircraft, agricultural and planetary rovers, and trickle-charging of monitoring robots. It is rarely sufficient as the sole source for high-power ground robots.

#### Supercapacitors

Usable energy between a maximum and minimum voltage:

$$E = \tfrac{1}{2} C \left(V_{max}^2 - V_{min}^2\right)$$

A 58 F module cycled between 16 V and 8 V stores $\tfrac{1}{2}\times 58 \times (256 - 64) = 5568\ \text{J} \approx 1.55\ \text{Wh}$. They are ideal for peak shaving, regenerative capture, and burst loads, but not for endurance.

#### Internal Combustion Hybrids

A small gasoline or diesel generator in a series-hybrid arrangement supplies electricity to the bus. Fuel energy density is very high and refueling is fast. Drawbacks are acoustic and thermal signature, vibration, emissions, and lower part-load efficiency.

#### Radioisotope Sources

Radioisotope thermoelectric generators convert decay heat to electricity with thermoelectric elements at efficiencies on the order of several percent. They provide decades of low-level power (a multi-mission RTG produces on the order of 100 W electrical) for planetary rovers and remote sensors. Material scarcity, cost, and regulation limit their use to exceptional missions.

#### Energy Harvesting

Vibration, thermal gradients, and ambient RF provide microwatts to milliwatts, which suffices for wireless sensor nodes and not for actuators.

#### Metal-Air and Other Chemistries

Zinc-air and aluminum-air cells offer high specific energy in primary (or mechanically refueled) form, with limited rechargeability. They are niche for long-duration, low-power deployments.

#### Regenerative Energy and Shared DC Buses

In industrial automation, multiple servo drives often share a common DC bus so that one axis's braking energy powers another's acceleration. Excess is absorbed by a braking resistor, a capacitor bank, or an active regeneration unit. Mobile robots use regenerative braking into the battery or supercapacitor.

---

### Source Selection Guide

```mermaid
flowchart TD
    A["Define mission: power, energy, duration"] --> B{"Fixed work volume or base station?"}
    B -- "Yes" --> C{"Tether length and mobility acceptable?"}
    C -- "Yes" --> D["Tethered power with backup battery"]
    C -- "No" --> E["Contactless or rail power, or battery with swapping"]
    B -- "No" --> F{"Mission energy beyond practical battery mass?"}
    F -- "No" --> G["Battery, optional supercapacitor, optional solar trickle"]
    F -- "Yes" --> H{"Hydrogen logistics available?"}
    H -- "Yes" --> I["PEM fuel cell plus battery hybrid"]
    H -- "No" --> J["Liquid-fuel generator hybrid or methanol fuel cell"]
```

| Scenario | Likely good fit | Rationale |
| --- | --- | --- |
| Multi-hour outdoor UAV or UGV, refuel from cylinders | PEM fuel cell plus battery | High energy per mass at multi-hour scale; [Inference] crossover versus batteries depends on mission duration and scale |
| Persistent aerial relay or surveillance near a base | Tethered UAV with HV DC and backup battery | Unlimited endurance, data link included |
| Warehouse AGV fleet with predictable duty cycle | Opportunity charging or inductive pads | Keeps packs small, avoids manual intervention |
| Pipe or tank crawler | Tether or battery with tether recovery | Confined space, reliable power and communications |
| Planetary or remote rover | Solar plus battery, or radioisotope source | No resupply possible |
| Short, repetitive, high-power motion | Supercapacitor plus battery | Peak shaving, regeneration |
| Sensor nodes | Energy harvesting plus small cell | Microwatt-level budgets |

---

### Validation and Testing

- **Fuel cell:** polarization curve characterization across temperature, step-load response, cold-start behavior, fuel-starvation protection, leak-down testing, and endurance cycling under the real duty cycle.
- **Tether:** insulation resistance and high-potential tests, continuity under flex, tension and fatigue tests, EMC measurements near data links, and payout or retrieve cycling.
- **Hybrid EMS:** fault injection (source dropout, sensor failure, converter trip), SOC estimation accuracy, brown-out and recovery behavior, and emergency mode transitions.
- **System:** thermal soak at maximum ambient, vibration and shock, altitude or pressure (for aerial systems), and worst-case mission profile with reserve.

**Failure Mode Summary**

| Failure mode | Effect | Typical mitigation |
| --- | --- | --- |
| Hydrogen leak | Flammable atmosphere | Sensors, ventilation, automatic shutoff |
| Stack flooding or drying | Voltage instability | Purge strategy, humidity and temperature control |
| Fuel cell trip | Loss of primary source | Battery reserve, graceful degradation |
| Converter failure on tether | Loss of power or HV exposure | Isolation, interlocks, redundant protection |
| Tether break or snag | Loss of power and tension | Backup battery, tension limits, release mechanism |
| Battery over-discharge | Loss of transient buffer | SOC limits enforced by EMS |

---

### Design Checklist

1. Quantify the mission profile: average power, peak power, duration, duty cycle, and environment.
2. Choose the primary source by energy and logistics constraints, then size the buffer for transients and contingencies.
3. Budget the balance-of-plant and converter losses, not just stack or source efficiency.
4. Define the energy management strategy and its fault behavior before hardware is frozen.
5. Design thermal management for the waste heat of the chosen source.
6. Specify safety systems (hydrogen detection, HV isolation, tether-loss contingency) against the applicable standards and regulations.
7. Validate on a representative duty cycle, and plan for degradation over the service life.

**Conclusion**

Fuel cells, tethers, and other alternative sources each trade mobility, endurance, complexity, and safety differently. Fuel cells extend endurance by decoupling energy from power, tethers remove the energy source from the robot and demand disciplined high-voltage cable engineering, and solar, supercapacitors, contactless transfer, and generators fill specialized niches. Most real systems combine a primary source with a fast buffer under an energy management layer, and the quality of that integration, including the contingency design, matters as much as the choice of source.

**Related Topics**

- Polarization curve modeling and stack parameter identification
- Reformers, ammonia crackers, and direct-ammonia fuel cells
- Battery state-of-charge and state-of-health estimation for hybrid systems
- Model predictive and learning-based energy management
- Wireless power transfer compensation topologies and foreign-object detection
- Tether dynamics and control for aerial and underwater vehicles
- Functional safety and hazardous-area certification for hydrogen systems
- Thermal management and waste heat utilization in mobile robots