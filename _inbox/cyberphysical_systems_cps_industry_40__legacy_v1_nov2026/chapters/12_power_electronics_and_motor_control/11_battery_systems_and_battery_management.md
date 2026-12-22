## Battery Systems and Battery Management


### Role in Cyber-Physical Systems and Industry 4.0

A battery system stores electrochemical energy and delivers it as electrical power. It consists of cells, a mechanical and thermal structure, power switching, sensing, and a **battery management system (BMS)**. The BMS is the embedded controller that keeps the cells inside their safe operating area, estimates their internal state, and reports that state to the rest of the machine.

A battery pack is itself a small cyber-physical system. It senses (voltage, current, temperature), computes (state estimation, limit calculation), actuates (contactors, balancing, heaters), and communicates (fieldbus, cloud).

Typical CPS and Industry 4.0 uses:

- **AGVs and AMRs** use 24 V to 80 V packs, often with opportunity charging at stations. Runtime, charge scheduling, and pack lifetime directly affect fleet throughput.
- **Collaborative robots, handheld instruments, and wearables** use compact packs where safety, protection, and fuel gauging are built into the pack.
- **Motor-drive DC buses and regenerative systems** use batteries or supercapacitors for ride-through, peak shaving, and braking-energy recovery, usually behind a bidirectional DC-DC converter (a converter that moves power in either direction between two DC voltage levels).
- **Industrial UPS and DC backup** provide controlled shutdown or ride-through for PLCs, edge computers, and network gear, typically with a 24 V DIN-rail UPS.
- **Stationary energy storage and microgrids** support peak shaving, renewable integration, and backup in factories.
- **Wireless sensor nodes** use primary (non-rechargeable) lithium cells or small rechargeable cells with energy harvesting, where average current in the microamp range determines service life.
- **Fleet analytics and digital twins** use BMS telemetry to estimate capacity fade, schedule maintenance, and optimize charging.

**Key Points**

- A cell is an electrochemical device with limits: voltage window, current, temperature, and aging behavior. The BMS enforces those limits continuously.
- Pack architecture (series count, parallel count) sets voltage, capacity, internal resistance, and what the BMS can measure.
- State of charge (SOC), state of health (SOH), and power limits cannot be measured directly. They are estimated from voltage, current, and temperature using models.
- Safety depends on layered protection: cell-level devices, independent hardware protection, firmware logic, and mechanical and thermal design.
- Standards, test requirements, and chemistry data change over time, so verify against the current edition and the cell datasheet.

### Battery Fundamentals

| Term | Meaning | Unit |
| --- | --- | --- |
| Capacity $Q$ | Charge a cell can deliver between its voltage limits under specified conditions | Ah |
| Energy $E$ | Capacity multiplied by average discharge voltage | Wh |
| C-rate | Current normalized to nominal capacity; 1C discharges the nominal capacity in about one hour | 1/h |
| SOC | Remaining capacity as a fraction of present full capacity | % |
| DOD | Depth of discharge, $1-SOC$ relative to a reference | % |
| SOH | Present condition relative to new (capacity-based or resistance-based) | % |
| OCV | Open-circuit voltage after relaxation, a function of SOC and temperature | V |
| DCIR | Direct-current internal resistance, dependent on pulse duration, SOC, temperature | mΩ |
| SOP | State of power: maximum charge or discharge power available over a short horizon | W |
| Cycle life | Cycles until capacity falls to a defined threshold (commonly 80 % of initial) | cycles |

Basic relationships:

$$I=C_{rate}\,Q_{nom},\qquad E=Q\,V_{nom}$$

For a pack with $n$ cells in series and $m$ cells in parallel (each cell with capacity $Q_{cell}$, nominal voltage $V_{cell}$, and DCIR $R_{cell}$), neglecting interconnect resistance:

$$V_{pack}=nV_{cell},\qquad Q_{pack}=mQ_{cell},\qquad E_{pack}=nm\,V_{cell}Q_{cell},\qquad R_{pack}=\frac{n}{m}R_{cell}+R_{int}$$

where $R_{int}$ is the resistance of busbars, fuses, contactors, and wiring. The naming convention is "$n$S$m$P", such as 16S2P.

Round-trip energy efficiency is typically in the low 90 % range or higher for lithium-ion at moderate rates, and noticeably lower for lead-acid. The difference is dissipated as heat.

### Cell Chemistries

The table gives typical ranges. Values vary with manufacturer, cell format, rate, temperature, and the cycle-life test definition, so confirm against datasheets.

| Chemistry | Nominal cell voltage | Typical voltage window | Specific energy (Wh/kg, cell level) | Typical cycle life | Characteristics |
| --- | --- | --- | --- | --- | --- |
| LFP (lithium iron phosphate) | 3.2 V | 2.5–3.65 V | about 90–180 | about 2000–6000+ | Very flat OCV plateau, good thermal stability, popular in industrial and stationary packs |
| NMC (nickel manganese cobalt) | 3.6–3.7 V | about 3.0–4.2 V | about 150–270 | about 500–2000+ | High energy density, broad use in mobile equipment |
| NCA | about 3.6 V | about 2.5–4.2 V | about 200–270 | about 500–1500 | High energy density, tighter thermal management needs |
| LCO | about 3.7 V | about 3.0–4.2 V | about 150–200 | about 500–1000 | Consumer electronics, limited power and life |
| LMO | 3.7–3.8 V | about 3.0–4.2 V | about 100–150 | about 300–700 | High power, often blended with NMC |
| LTO (lithium titanate) | 2.3–2.4 V | about 1.5–2.8 V | about 50–110 | about 7000–20000 | Fast charging, wide temperature range, low energy density, high cost |
| VRLA lead-acid | 2.0 V | about 1.75–2.4 V | about 30–50 | about 200–1500 (strongly DOD-dependent) | Low cost, float service, UPS, heavy |
| NiMH | 1.2 V | about 1.0–1.45 V | about 60–120 | about 500–1000 | Safe, tolerant, lower energy, notable self-discharge |
| Sodium-ion (emerging) | about 3 V | varies by design | about 100–160 | varies widely | Early commercial stage; attractive for low-temperature behavior and material availability |

**Supercapacitors (EDLCs)** store energy electrostatically. Usable energy between a maximum voltage $V_{max}$ and a minimum voltage $V_{min}$ is:

$$E=\frac12C\left(V_{max}^2-V_{min}^2\right)$$

For a 100 F, 2.7 V cell used down to 2.0 V, $E=0.5\times100\times(7.29-4)=164.5$ J (about 0.046 Wh). They provide very high power and very long cycle life but low energy, so they are used as power buffers alongside batteries. Their voltage falls linearly with discharge, so a converter is normally needed.

### Cell Formats and Construction

| Format | Features | Design considerations |
| --- | --- | --- |
| Cylindrical (such as 18650, 21700, 4680) | Rigid metal can, mass-produced, built-in safety devices in many designs | Many cells in parallel and series, so wiring, fusing, and thermal paths dominate pack design |
| Prismatic | Large capacity per cell, fewer interconnects | Needs compression and busbar design; large cells concentrate more energy per failure |
| Pouch | Flexible foil case, high packing efficiency | Swells with gas and aging; needs structural support and controlled compression |

Common cell-level safety features are a pressure vent, a current interrupt device (CID), and a positive temperature coefficient (PTC) element on some cylindrical cells. These are the last line of defense. They do not replace BMS protection.

### Electrical Behavior and Modeling

The terminal voltage differs from OCV because of ohmic and diffusion effects. A first-order equivalent circuit (Thevenin model) uses an OCV source, a series resistance $R_0$, and one parallel $R_1C_1$ pair. With discharge current $I$ positive:

$$V_t=OCV(SOC,T)-I\,R_0-V_1,\qquad \frac{dV_1}{dt}=-\frac{V_1}{R_1C_1}+\frac{I}{C_1}$$

Discretized with sample time $\Delta t$ and $a=e^{-\Delta t/(R_1C_1)}$:

$$V_{1,k+1}=a\,V_{1,k}+R_1(1-a)I_k$$

Parameters change with SOC, temperature, current direction, and aging. They are typically extracted from a **hybrid pulse power characterization (HPPC)** test (current pulses at multiple SOC points with relaxation between them) or from electrochemical impedance spectroscopy (EIS).

Behaviors the model must accommodate:

- **OCV-SOC shape.** NMC has a sloped curve, so voltage carries SOC information. LFP has a long, very flat plateau, so voltage carries little SOC information between roughly 20 % and 90 % SOC.
- **Hysteresis.** OCV differs slightly between charge and discharge paths, especially for LFP and silicon-containing anodes.
- **Temperature.** Resistance rises sharply in the cold and available capacity and power fall. Heating below the lithium-ion cutoff temperature can be required before charging.
- **Relaxation.** After current stops, voltage takes minutes to hours to settle to OCV, so an OCV reading right after load is biased.

### Aging and Degradation

| Mechanism | Driver | Effect |
| --- | --- | --- |
| SEI growth (solid electrolyte interphase layer on the anode) | Time, high temperature, high SOC | Capacity loss from lithium consumption, resistance rise |
| Lithium plating | Charging at low temperature or high rate, high SOC | Capacity loss and potential internal short circuits; a safety concern |
| Active material loss and particle cracking | Deep cycling, high rates, mechanical stress | Capacity and power fade |
| Electrolyte decomposition and gas generation | High voltage, high temperature | Swelling, resistance rise |
| Sulfation and grid corrosion (lead-acid) | Prolonged low SOC, overcharge, heat | Capacity loss, premature failure |

Aging has a **calendar** component (time at given temperature and SOC) and a **cycle** component (charge throughput, depth, rate, temperature). Reaction rates generally follow an Arrhenius dependence:

$$k=A\,e^{-E_a/(RT)}\quad\Rightarrow\quad AF=\exp\left[\frac{E_a}{R}\left(\frac{1}{T_1}-\frac{1}{T_2}\right)\right]$$

where temperatures are in kelvin, $R=8.314$ J/(mol·K), and $AF$ is the acceleration factor of $T_2$ relative to $T_1$.

**Example**

With an assumed activation energy $E_a=50$ kJ/mol (illustrative, since real values depend on the mechanism and chemistry), the acceleration factor between 25 °C and 45 °C is $\exp[6014\times(1/298.15-1/318.15)]\approx3.55$. Running a pack 20 °C hotter can shorten calendar life by roughly a factor of three to four under these assumptions.

Practical life-extension measures:

- Restrict the operating SOC window (for example 10–90 %), and lower the charge voltage limit if capacity is not critical.
- Limit charge current at low and high temperature.
- Store at moderate SOC and cool temperatures.
- Keep cells thermally uniform, because the warmest cell often ages fastest.

### Pack Architecture and Sizing

Cells in parallel share one voltage, and the current splits according to their resistances. The standard practice is to **parallel cells first into groups, then connect groups in series**. The BMS then needs one voltage channel per parallel group.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">3S2P Pack: Parallel Groups in Series with BMS Taps (svg_diagram)</text>
<rect x="70" y="80" width="140" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="140" y="108" text-anchor="middle" fill="currentColor">Group 1</text>
<text x="140" y="128" text-anchor="middle" fill="currentColor">2 cells in parallel</text>
<rect x="250" y="80" width="140" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="320" y="108" text-anchor="middle" fill="currentColor">Group 2</text>
<text x="320" y="128" text-anchor="middle" fill="currentColor">2 cells in parallel</text>
<rect x="430" y="80" width="140" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="500" y="108" text-anchor="middle" fill="currentColor">Group 3</text>
<text x="500" y="128" text-anchor="middle" fill="currentColor">2 cells in parallel</text>
<line x1="30" y1="115" x2="70" y2="115" stroke="currentColor" stroke-width="2" />
<line x1="210" y1="115" x2="250" y2="115" stroke="currentColor" stroke-width="2" />
<line x1="390" y1="115" x2="430" y2="115" stroke="currentColor" stroke-width="2" />
<line x1="570" y1="115" x2="610" y2="115" stroke="currentColor" stroke-width="2" />
<text x="30" y="104" fill="currentColor">Pack −</text>
<text x="610" y="104" text-anchor="end" fill="currentColor">Pack +</text>
<circle cx="50" cy="115" r="4" fill="currentColor" />
<circle cx="230" cy="115" r="4" fill="currentColor" />
<circle cx="410" cy="115" r="4" fill="currentColor" />
<circle cx="590" cy="115" r="4" fill="currentColor" />
<line x1="50" y1="115" x2="50" y2="215" stroke="currentColor" stroke-width="1.5" />
<line x1="230" y1="115" x2="230" y2="215" stroke="currentColor" stroke-width="1.5" />
<line x1="410" y1="115" x2="410" y2="215" stroke="currentColor" stroke-width="1.5" />
<line x1="590" y1="115" x2="590" y2="215" stroke="currentColor" stroke-width="1.5" />
<text x="56" y="190" fill="currentColor">tap 0</text>
<text x="236" y="190" fill="currentColor">tap 1</text>
<text x="416" y="190" fill="currentColor">tap 2</text>
<text x="596" y="190" fill="currentColor">tap 3</text>
<rect x="40" y="215" width="570" height="45" fill="none" stroke="currentColor" stroke-width="2" />
<text x="325" y="242" text-anchor="middle" fill="currentColor">BMS cell monitor: 3 series channels, each measuring one parallel group</text>
<text x="320" y="285" text-anchor="middle" fill="currentColor">Cells within a group share one voltage, so the BMS cannot see per-cell voltage inside a group</text>
</svg>

Alternative: connect complete series strings in parallel at pack level. This reduces the number of sensing channels per string but needs per-string protection and balancing of string currents. A weak cell then affects only its string, but circulating currents between strings with different voltages must be limited, for example with per-string contactors or pre-connection voltage matching.

**Sizing procedure**

1. Define load profile: average power, peak power and duration, runtime, bus voltage window.
2. Choose chemistry from energy, power, life, temperature, and safety needs.
3. Choose series count so that pack voltage over the full SOC range fits the downstream converter or motor-drive window.
4. Compute required energy at beginning of life, including usable depth of discharge and end-of-life capacity margin.
5. Choose cell capacity and parallel count, then check peak C-rate, voltage sag, I²R loss, and thermal rise.

$$E_{BOL}=\frac{P_{avg}\,t_{run}}{DOD_{usable}\cdot SOH_{EOL}}$$

**Example**

A 48 V-class AGV needs 500 W average for 8 h, peak 4 kW for 10 s, usable 80 % DOD, end-of-life capacity 80 % of initial. Assume a hypothetical 70 Ah LFP prismatic cell with 1 mΩ DCIR and 2 mΩ of interconnect resistance. A 16-cell series string gives 51.2 V nominal.

```python
from math import ceil

def size_pack(p_avg_w, hours, dod, soh_eol, v_cell, q_cell_ah,
              n_series, r_cell_mohm, r_inter_mohm, p_peak_w):
    e_bol = p_avg_w * hours / (dod * soh_eol)          # Wh needed at beginning of life
    q_req = e_bol / (n_series * v_cell)                # Ah needed
    m = ceil(q_req / q_cell_ah)                        # parallel cells per group
    v_pack = n_series * v_cell
    q_pack = m * q_cell_ah
    r_pack = n_series / m * r_cell_mohm + r_inter_mohm # mOhm
    i_peak = p_peak_w / v_pack
    return dict(n_series=n_series, m_parallel=m, e_req_wh=e_bol, q_req_ah=q_req,
                q_pack_ah=q_pack, e_pack_wh=q_pack * v_pack, r_pack_mohm=r_pack,
                i_peak_a=i_peak, c_peak=i_peak / (m * q_cell_ah),
                sag_v=i_peak * r_pack / 1000, loss_w=i_peak**2 * r_pack / 1000)

r = size_pack(500, 8, 0.8, 0.8, 3.2, 70, 16, 1.0, 2.0, 4000)
for k, v in r.items():
    print(f"{k:>12}: {v:.3f}")
```

**Output**

```text
    n_series: 16.000
  m_parallel: 2.000
    e_req_wh: 6250.000
    q_req_ah: 122.070
   q_pack_ah: 140.000
   e_pack_wh: 7168.000
 r_pack_mohm: 10.000
    i_peak_a: 78.125
      c_peak: 0.558
       sag_v: 0.781
      loss_w: 61.035
```

The result is a 16S2P pack of 140 Ah and 7.17 kWh. The 10 s peak is about 0.56C per cell, with 0.78 V of sag and about 61 W of loss. The peak current is computed at nominal voltage, so at a lower SOC the current for the same power is higher. Check the lowest-voltage corner as well.

### Battery Management System Architecture

```mermaid
flowchart LR
    CELLS["Cell groups in series"] --> AFE["Cell monitor AFE: voltage and temperature"]
    NTC["NTC thermistors"] --> AFE
    SHUNT["Current sensor: shunt or Hall"] --> MCU
    AFE -->|"isolated SPI or daisy-chain"| MCU["BMS controller: SOC, SOH, limits, protection logic"]
    CELLS --> HWP["Independent hardware protector"]
    HWP --> DRV
    MCU --> DRV["Contactor or MOSFET drivers"]
    DRV --> SW["Main contactors, pre-charge, fuse"]
    MCU --> BAL["Cell balancing circuits"]
    BAL --> CELLS
    MCU --> THERM["Thermal control: heater, fan, pump"]
    MCU -->|"CAN, Modbus, SMBus"| HOST["Host controller: AGV, drive, UPS, inverter"]
    MCU -->|"charge request"| CHG["Charger"]
    HOST --> GW["Edge gateway: OPC UA, MQTT"]
    GW --> CLOUD["Fleet analytics and digital twin"]
```

**Functions of a BMS**

| Function | Purpose |
| --- | --- |
| Measurement | Cell-group voltages, pack current, temperatures, insulation resistance (for high-voltage packs) |
| Protection | Prevent over/under-voltage, over-current, short circuit, over/under-temperature |
| State estimation | SOC, SOH, SOP, remaining runtime |
| Limit calculation | Continuously compute allowed charge and discharge current (CCL and DCL) |
| Balancing | Equalize cell state of charge |
| Charge management | Command or coordinate with the charger |
| Thermal management | Control heating and cooling |
| Communication and logging | Report to host, record faults, support diagnostics |
| Contactor and pre-charge control | Connect the pack safely to the DC bus |

**Topologies**

| Topology | Description | Trade-offs |
| --- | --- | --- |
| Centralized | One board wired to all cells | Simple, low cost; long harnesses and limited scalability |
| Modular (master-slave) | Module boards with cell monitors report to a master | Scales with series count; needs inter-board communication |
| Distributed | A monitoring node per module or per cell | Short sense wires, flexible; more nodes and cost |
| Wireless BMS | Module monitors communicate by radio | Removes the communication harness; needs deterministic, secure radio design |

### Sensing and Measurement

**Cell voltage.** A multi-channel analog front end (AFE, an integrated circuit that digitizes cell voltages) measures all groups at nearly the same instant. Accuracy is typically on the order of a few millivolts. Measurement error matters most for flat OCV chemistries.

**Illustration.** If the plateau slope is about 1 mV per percent SOC (illustrative value), a 5 mV voltage error corresponds to about 5 % SOC uncertainty if voltage alone is used. This is why LFP packs rely on current integration plus periodic recalibration.

**Current.** A shunt resistor gives high accuracy and bandwidth but dissipates power and requires isolation or high-side sensing. A Hall-effect or fluxgate sensor gives isolation but typically has more offset and temperature drift. Offset and gain error integrate into SOC error, so current sensor quality is a key accuracy driver.

**Temperature.** NTC thermistors on cells, busbars, and connectors. The temperature that matters is the cell core, which differs from the surface temperature, especially under high current. Place sensors at expected hot spots, and monitor busbars and contactors as well.

**Synchronization.** Voltage and current samples should be time-aligned. Misalignment makes dynamic model fits and Kalman filters noisier because instantaneous resistance drops are attributed to the wrong current.

**Plausibility checks.** Compare the sum of group voltages with an independent pack-voltage measurement, check temperature sensors against each other, and detect open sense wires. These checks catch measurement faults before they become safety issues.

### Protection and Disconnect

Protection is layered:

1. **Cell-level devices:** vent, CID, fuses.
2. **Pack-level overcurrent device:** fuse or circuit breaker rated for DC at the pack voltage and fault current.
3. **Independent hardware protector:** a comparator-based circuit that can open the switch on over-voltage, under-voltage, or short circuit without firmware involvement.
4. **BMS firmware:** warnings, derating, and controlled disconnect with debouncing.
5. **Mechanical and thermal design:** spacing, barriers, venting paths.

Illustrative threshold structure for a 16S LFP pack (derive real values from the cell datasheet and a safety analysis):

| Condition | Warning or derate | Trip (open switch) | Notes |
| --- | --- | --- | --- |
| Cell over-voltage | 3.60 V | 3.70 V | Charge current limit goes to zero before trip |
| Cell under-voltage | 2.80 V | 2.50 V | Derate discharge before trip |
| Discharge over-current | Above continuous rating for a set time | Above peak rating or short-circuit threshold | Short circuits need hardware response |
| Charge over-current | Above CCL | Above charge limit | CCL depends on temperature and SOC |
| Over-temperature | 50 °C | 60 °C | Per cell datasheet |
| Low-temperature charge | Reduce current | Inhibit charging below the cell's allowed minimum | Prevents lithium plating |

Add **debounce time** (so noise does not trip the pack) and **hysteresis** on recovery thresholds (so the pack does not chatter at the boundary).

**Switching devices**

- **Back-to-back MOSFETs** (charge and discharge FETs) suit low-voltage and moderate-current packs. Their body diodes oppose each other so each direction can be blocked independently.
- **DC-rated contactors** suit high-current or high-voltage packs. Ordinary AC relays are not suitable because DC arcs do not self-extinguish at zero crossing. Monitor contactor feedback to detect welding.
- **Pre-charge circuit.** A DC bus with large input capacitance, such as that of a motor drive or inverter, draws a large inrush current when connected to a battery. A pre-charge resistor charges the bus capacitance slowly before the main contactor closes.

$$\tau=R_{pre}C_{bus},\qquad t_f=-\tau\ln(1-f)$$

**Example**

For $C_{bus}=2$ mF, $R_{pre}=50\ \Omega$, and a 51.2 V pack:

1. $\tau=50\times0.002=0.1$ s.
2. Time to reach 95 % of pack voltage: $t=-0.1\ln(0.05)\approx0.30$ s.
3. Energy dissipated in the resistor is $\tfrac12C_{bus}V^2=0.5\times0.002\times51.2^2\approx2.62$ J, independent of $R_{pre}$.
4. Initial current is $51.2/50\approx1.02$ A and initial resistor power is $51.2^2/50\approx52$ W, so the resistor must tolerate this brief pulse.

Close the main contactor only when the bus voltage is close to pack voltage (commonly 90–95 %, as set by the design), and use a pre-charge timeout as a fault condition, since a short on the bus would otherwise heat the resistor indefinitely.

**BMS operating states**

```mermaid
stateDiagram-v2
    [*] --> Sleep
    Sleep --> Standby: wake event
    Standby --> Precharge: close request
    Precharge --> Ready: bus voltage reached
    Precharge --> Fault: precharge timeout
    Ready --> Charging: charger connected
    Charging --> Ready: charge complete
    Ready --> Standby: open request
    Ready --> Fault: protection trip
    Charging --> Fault: protection trip
    Fault --> Standby: faults cleared and reset
    Standby --> Sleep: idle timeout
```

**Sleep current.** Over a year, a 100 µA sleep current consumes $0.1\text{ mA}\times8760\text{ h}\approx0.88$ Ah. On a 140 Ah pack, this is about 0.6 % per year, which matters more for small packs and long storage.

### Charging

Lithium-ion cells are charged with **constant current, constant voltage (CC-CV)**. Current is held at a limit until the cell reaches its maximum voltage. Then voltage is held while current decays until it reaches a termination current.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">CC-CV Charge Profile for a Lithium-Ion Cell (svg_diagram)</text>
<line x1="80" y1="40" x2="80" y2="270" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="270" x2="600" y2="270" stroke="currentColor" stroke-width="1.5" />
<text x="596" y="264" text-anchor="end" fill="currentColor">time</text>
<line x1="80" y1="110" x2="520" y2="110" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" stroke-opacity="0.5" />
<text x="74" y="114" text-anchor="end" fill="currentColor">Vmax</text>
<text x="74" y="74" text-anchor="end" fill="currentColor">Icc</text>
<line x1="80" y1="255" x2="520" y2="255" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" stroke-opacity="0.5" />
<text x="74" y="259" text-anchor="end" fill="currentColor">Iterm</text>
<line x1="300" y1="40" x2="300" y2="270" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<line x1="520" y1="100" x2="520" y2="270" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" stroke-opacity="0.5" />
<polyline points="80,215 100,178 140,156 200,140 250,125 300,110 520,110" fill="none" stroke="currentColor" stroke-width="3" />
<polyline points="80,70 300,70 330,118 360,158 400,198 450,233 520,255" fill="none" stroke="currentColor" stroke-width="3" stroke-dasharray="8,4" />
<text x="200" y="165" text-anchor="middle" fill="currentColor">Cell voltage (solid)</text>
<text x="190" y="60" text-anchor="middle" fill="currentColor">Current (dashed)</text>
<text x="305" y="52" fill="currentColor">CC to CV transition</text>
<text x="190" y="292" text-anchor="middle" fill="currentColor">Constant current (CC)</text>
<text x="410" y="292" text-anchor="middle" fill="currentColor">Constant voltage (CV)</text>
<text x="320" y="312" text-anchor="middle" fill="currentColor">Charging ends when current decays to Iterm, a value set by the cell datasheet</text>
</svg>

Charging rules and practices:

- The charge voltage limit, maximum charge current, and permitted temperature window come from the cell datasheet. Typical datasheets prohibit charging lithium-ion cells below about 0 °C, and many require reduced current near the cold and hot ends.
- Lowering the charge voltage limit slightly reduces capacity but typically reduces aging.
- LFP packs generally do not need float charging, and holding them at full voltage for long periods is undesirable.
- The BMS should send the charger a **charge current limit (CCL)** and a **charge voltage limit**, and they should vary with temperature, SOC, and cell spread. A hard trip should be the backstop, not the normal way to end a charge.

Illustrative temperature derating for an LFP cell (replace with the manufacturer's data):

| Cell temperature | Maximum charge rate |
| --- | --- |
| Below 0 °C | 0 (inhibit) |
| 0–10 °C | 0.1C |
| 10–15 °C | 0.3C |
| 15–45 °C | 1C |
| 45–55 °C | 0.3C |
| Above 55 °C | 0 (inhibit) |

**Lead-acid charging** uses a multi-stage profile: bulk (constant current), absorption (constant voltage), and float (lower constant voltage to maintain charge). The float and absorption voltages are temperature-compensated, with a typical coefficient on the order of −3 mV/°C per cell. Use the manufacturer's value.

**Opportunity charging** for AGV fleets uses short, high-current charges at stations during idle times. This increases availability but raises the importance of thermal limits, contact wear, and charge-scheduling logic. Charge scheduling can be treated as a fleet-level optimization problem using SOC, queue, and task data.

### State Estimation: SOC, SOH, and SOP

#### State of Charge

SOC is defined as remaining capacity divided by present full capacity. Three common estimation methods:

**Coulomb counting** integrates current (discharge positive):

$$SOC(t)=SOC(t_0)-\frac{1}{Q_n}\int_{t_0}^{t}\eta\,I(\tau)\,d\tau$$

where $Q_n$ is the present full capacity and $\eta$ is the Coulombic efficiency (close to 1 for discharge and slightly below 1 for charge). It is smooth and responsive but accumulates error from current-sensor offset, gain error, and wrong $Q_n$.

**Example.** A 50 mA offset on a 140 Ah pack over 24 h accumulates $0.05\times24=1.2$ Ah, which is $1.2/140\approx0.86$ % of SOC drift per day. Periodic recalibration is needed.

**OCV lookup** inverts the OCV-SOC curve after the cell has relaxed. It is accurate where the curve is steep and poor where it is flat, and it requires rest periods and handling of hysteresis and temperature.

**Model-based observers** (such as the extended Kalman filter, EKF) combine a current-driven prediction with voltage corrections. For the Thevenin model, with state $\mathbf{x}_k=[SOC_k,\ V_{1,k}]^T$:

$$\mathbf{x}_{k+1}=\begin{bmatrix}SOC_k-\dfrac{\eta\,\Delta t}{3600\,Q_n}I_k\\[6pt] a\,V_{1,k}+R_1(1-a)I_k\end{bmatrix},\qquad y_k=OCV(SOC_k)-R_0I_k-V_{1,k}$$

The Jacobians are $\mathbf{F}=\mathrm{diag}(1,\ a)$ and $\mathbf{H}=\left[\dfrac{dOCV}{dSOC},\ -1\right]$. With process covariance $\mathbf{Q}$ and measurement variance $R$, each cycle applies:

$$\mathbf{K}_k=\frac{\mathbf{P}_k\mathbf{H}^T}{\mathbf{H}\mathbf{P}_k\mathbf{H}^T+R},\quad \hat{\mathbf{x}}_k\leftarrow\hat{\mathbf{x}}_k+\mathbf{K}_k\,(y_{meas}-y_{pred}),\quad \mathbf{P}_k\leftarrow(\mathbf{I}-\mathbf{K}_k\mathbf{H})\mathbf{P}_k$$

followed by the prediction $\mathbf{x}_{k+1}=f(\mathbf{x}_k,I_k)$ and $\mathbf{P}_{k+1}=\mathbf{F}\mathbf{P}_k\mathbf{F}^T+\mathbf{Q}$.

```python
from math import exp
import numpy as np

rng = np.random.default_rng(0)
Qn, R0, R1, C1, dt = 5.0, 0.020, 0.015, 2000.0, 1.0      # single-cell demo parameters
a = exp(-dt / (R1 * C1))
ocv  = lambda s: 3.2 + 0.9 * s + 0.1 * s**2              # synthetic sloped OCV curve
docv = lambda s: 0.9 + 0.2 * s

T = 3000
i_prof = np.where((np.arange(T) % 900) < 600, 5.0, 1.0)  # 1C pulses with lighter load

s, v1 = 0.9, 0.0                                         # true state
x = np.array([0.6, 0.0])                                 # EKF starts with a wrong SOC
P = np.diag([0.1**2, 0.01**2])
Qk = np.diag([1e-9, 1e-7]); Rk = 0.005**2
F = np.array([[1, 0], [0, a]])

for k in range(T):
    i = i_prof[k]
    vm = ocv(s) - R0 * i - v1 + rng.normal(0, 0.005)     # noisy terminal-voltage measurement
    H = np.array([docv(x[0]), -1.0])                     # update step
    yp = ocv(x[0]) - R0 * i - x[1]
    S = H @ P @ H + Rk
    K = P @ H / S
    x = x + K * (vm - yp)
    P = (np.eye(2) - np.outer(K, H)) @ P
    if k in (0, 60, 300, 1000, 2999):
        print(f"t={k:5d}s true={s:.4f} est={x[0]:.4f} err={x[0]-s:+.4f}")
    x = np.array([x[0] - i * dt / (3600 * Qn), a * x[1] + R1 * (1 - a) * i])   # predict step
    P = F @ P @ F.T + Qk
    s = s - i * dt / (3600 * Qn)                         # advance the true cell
    v1 = a * v1 + R1 * (1 - a) * i
```

**Output**

```text
t=    0s true=0.9000 est=0.9058 err=+0.0058
t=   60s true=0.8833 est=0.8838 err=+0.0004
t=  300s true=0.8167 est=0.8164 err=-0.0003
t= 1000s true=0.6889 est=0.6885 err=-0.0004
t=ccc
```

Correction: the final line of the output block above must read as follows (the complete output from the run):

```text
t=    0s true=0.9000 est=0.9058 err=+0.0058
t=   60s true=0.8833 est=0.8838 err=+0.0004
t=  300s true=0.8167 est=0.8164 err=-0.0003
t= 1000s true=0.6889 est=0.6885 err=-0.0004
t= 2999s true=0.2669 est=0.2666 err=-0.0003
```

This demonstration uses a sloped synthetic OCV curve, an exactly matching model, and no current-sensor bias, so it shows the best-case behavior: a wrong initial SOC of 0.60 is corrected within the first few updates. Real packs differ because parameters shift with SOC, temperature, and aging, because current sensors have offset, and because a flat OCV curve (LFP) gives the filter much weaker correction information, so convergence is slower and recalibration points matter more. Results will vary with tuning and cell behavior.

#### State of Health

- **Capacity-based:** $SOH_Q=Q_{now}/Q_{rated}$, measured from a full or partial charge or discharge with accurate current integration.
- **Resistance-based:** $SOH_R=\dfrac{R_{EOL}-R_{now}}{R_{EOL}-R_{new}}$, from a pulse measurement $R=\Delta V/\Delta I$ at a defined pulse length, SOC, and temperature, since the value depends on all three.
- **Incremental capacity analysis:** peaks in $dQ/dV$ shift and shrink as active material and lithium inventory are lost, which gives mechanism-level information from charge curves.
- **Data-driven estimators:** regression or neural models trained on fleet data. They can capture complex behavior but need representative training data and monitoring for drift.

#### State of Power

The available power over a short horizon is limited by the tightest of several constraints: the voltage cutoff, the cell current limit, and the thermal limit. For discharge with the simple resistance model:

$$I_{max}=\min\left(I_{cell,lim},\ \frac{OCV-V_{min}}{R}\right),\qquad P_{max}=I_{max}\left(OCV-I_{max}R\right)$$

The BMS reports these as a discharge current limit (DCL) and a charge current limit (CCL) so the host can derate smoothly rather than hit a hard trip.

### Cell Balancing

In a series string, the weakest cell sets usable capacity: discharge ends when the lowest cell reaches its minimum voltage, and charge ends when the highest cell reaches its maximum. Imbalance arises from capacity mismatch, resistance mismatch, self-discharge differences, and temperature gradients.

| Method | Principle | Characteristics |
| --- | --- | --- |
| Passive | Bleed excess charge from high cells through a resistor | Simple and cheap; wastes energy as heat; low current |
| Active | Move charge between cells with capacitors, inductors, or transformers | Recovers energy and balances faster; more components and complexity |

**Example**

A passive balancer bleeds 100 mA from a 3.6 V cell, so $R=36\ \Omega$ and dissipated power is $P=3.6\times0.1=0.36$ W. Removing a 1 Ah imbalance takes $1/0.1=10$ h. Balancing current is small, so it corrects slow drift, not large defects. For flat-OCV chemistries, voltage-based balancing is reliable only near the top of charge where the curve steepens, so many designs balance during the upper part of the CV phase.

For a parallel group, cells equalize automatically, and the BMS balances groups. A single weak cell inside a group is invisible to the BMS, so fusing and cell selection matter.

### Thermal Management

Heat generation in a cell, with discharge current positive, combines an irreversible and a reversible term:

$$\dot Q=I\,(OCV-V_t)-I\,T\,\frac{\partial OCV}{\partial T}$$

The first term is Joule and polarization heating (approximately $I^2R$), and the second is the entropic term, which can be positive or negative. A lumped thermal model of the pack:

$$C_{th}\frac{dT}{dt}=\dot Q-\frac{T-T_{amb}}{R_{th}}$$

Its time constant is $\tau=R_{th}C_{th}$ and steady-state rise is $\Delta T=\dot Q\,R_{th}$.

**Example**

For the 140 Ah, 10 mΩ pack charged at 1C (140 A), the heat is about $140^2\times0.010=196$ W. Assume $C_{th}=40$ kJ/K (about 40 kg at 1000 J/(kg·K)) and $R_{th}=0.1$ K/W. Then $\tau=4000$ s and $\Delta T_{ss}=19.6$ K. After one hour, $\Delta T=19.6\,(1-e^{-0.9})\approx11.6$ K. This neglects entropic heat, resistance rise at cold temperatures, and gradients inside the pack, so cell core temperatures can exceed readings from surface sensors.

| Approach | Characteristics |
| --- | --- |
| Passive (conduction to enclosure) | No parasitic power; limited heat flux |
| Forced air | Low cost; limited uniformity and ingress protection |
| Liquid (cold plates, immersion) | High heat flux and uniformity; added complexity, leak risk |
| Heating (resistive pads or coolant heating) | Needed to charge in cold environments |
| Phase-change materials | Buffer transient heat; added mass |

Design goals are keeping the maximum temperature within limits and keeping temperature differences between cells small, since a hot cell ages faster and drifts apart from its neighbors.

### Safety, Standards, and Functional Safety

**Thermal runaway.** A cell in abuse (overcharge, internal short, overheating, mechanical damage) can enter self-heating: the SEI layer decomposes, the separator melts, the cathode decomposes (releasing oxygen in some chemistries), and the electrolyte vents and may ignite. Onset temperatures and severity depend on chemistry, SOC, and cell design. LFP generally has a higher onset temperature and releases less oxygen than NMC or NCA, but is not immune. Design measures include cell spacing, thermal barriers, venting paths, fusing, gas or temperature detection, and propagation testing.

**Standards.** Applicability depends on product category and market, so verify the current editions:

| Standard | Scope |
| --- | --- |
| UN 38.3 | Transport tests for lithium cells and batteries (altitude, thermal cycling, vibration, shock, short circuit, impact, overcharge, forced discharge) |
| IEC 62619 | Safety requirements for secondary lithium cells and batteries in industrial applications |
| IEC 62133-2 | Safety for portable sealed lithium cells and batteries |
| UL 1973 | Batteries for stationary and motive auxiliary power |
| UL 9540 and UL 9540A | Energy storage systems and test method for thermal runaway fire propagation |
| NFPA 855 | Installation of stationary energy storage systems |
| ISO 12405 series | Test specifications for lithium-ion traction battery packs in electric road vehicles |
| ISO 26262 | Automotive functional safety (ASIL levels) |
| IEC 61508 and ISO 13849 | Functional safety for electrical systems and machinery safety-related control (SIL and PL levels) |
| ISO 3691-4 | Safety of driverless industrial trucks |
| IEC 62443 | Security for industrial automation and control systems |

**EU Battery Regulation (EU) 2023/1542** adds requirements on carbon footprint, due diligence, labeling, removability, and a digital battery passport for certain industrial and EV batteries. [Unverified: application dates and scope have been subject to amendment; confirm current timelines against the official text.]

**Functional safety practices for the BMS:**

- Independent hardware protection that works even if the microcontroller fails.
- Redundant or cross-checked voltage, current, and temperature measurements, with plausibility checks.
- Watchdog supervision and safe-state defaults (contactors open on loss of power or control).
- Contactor weld detection and pre-charge supervision.
- Insulation (isolation resistance) monitoring for high-voltage packs.
- Fault logging with timestamps and freeze-frame data for diagnostics.
- Failure mode and effects analysis (FMEA) covering sensor failures, communication loss, and charger faults.

### Communication and Industry 4.0 Integration

| Interface | Use |
| --- | --- |
| CAN and CAN FD | Dominant pack-to-host bus for mobile equipment; used with application layers such as SAE J1939 or CANopen device profiles for batteries and chargers (CiA 418 and CiA 419) |
| SMBus (Smart Battery Data) | Portable battery fuel gauge reporting |
| Modbus RTU and TCP | Common in stationary storage and UPS equipment |
| Isolated SPI or daisy-chain links | Between cell monitor ICs on different potentials |
| OPC UA, MQTT | Edge gateway to supervisory systems and cloud |

A typical BMS-to-host message includes pack voltage, current, SOC, SOH, temperature extremes, the charge and discharge current limits, contactor state, and fault flags. Signal scaling is defined in a signal database (DBC file) or the profile.

```python
import struct

def decode_bms_status(frame: bytes) -> dict:
    """Decode a hypothetical 8-byte little-endian BMS status frame."""
    v_raw, i_raw, soc_raw, t_raw, status = struct.unpack("<HhBBH", frame)
    return {
        "pack_v": v_raw * 0.1,       # V, unsigned, 0.1 V per bit
        "pack_i": i_raw * 0.1,       # A, signed, negative means discharge
        "soc_pct": soc_raw * 0.5,    # percent, 0.5 percent per bit
        "temp_c": t_raw - 40,        # degC, offset of -40
        "status": status,
    }

frame = bytes([0x00, 0x02, 0x83, 0xFF, 0x96, 0x41, 0x00, 0x00])
d = decode_bms_status(frame)
print(f"pack_v = {d['pack_v']:.1f} V")
print(f"pack_i = {d['pack_i']:.1f} A")
print(f"soc    = {d['soc_pct']:.1f} %")
print(f"temp   = {d['temp_c']} degC")
print(f"status = 0x{d['status']:04X}")
```

**Output**

```text
pack_v = 51.2 V
pack_i = -12.5 A
soc    = 75.0 %
temp   = 25 degC
status = 0x0000
```

The frame layout, scaling, and sign convention above are illustrative. Real devices define their own, so use the supplier's documentation.

**Edge-to-cloud telemetry.** An edge gateway can publish BMS data over MQTT or expose it as OPC UA nodes. A compact payload might look like:

```json
{
  "ts": "2026-10-01T08:15:00Z",
  "pack_v": 53.84,
  "pack_i": -12.5,
  "soc_pct": 75.0,
  "soh_q_pct": 96.2,
  "soh_r_pct": 94.8,
  "cell_v_min": 3.358,
  "cell_v_max": 3.372,
  "temp_min_c": 24.1,
  "temp_max_c": 26.3,
  "state": "Ready",
  "faults": []
}
```

**Analytics enabled by this data**

- **Capacity fade and resistance growth trends** to forecast end of life and schedule replacement.
- **Cell-spread trends.** A growing voltage spread between groups, or a group that repeatedly hits limits first, flags a weak cell or a failing balancer.
- **Thermal anomalies.** A rising temperature at constant load can indicate failing cooling, loose connections, or rising resistance.
- **Fleet-level charge scheduling** based on SOC, task queue, and charger availability.
- **Digital twin.** A model of the pack, parameterized from field data, predicts runtime and degradation under planned duty cycles.
- **Remaining useful life estimation** from degradation trajectories, with uncertainty bounds.

**Cybersecurity.** A networked BMS is part of the attack surface. Use signed firmware and secure boot, authenticated update procedures, message authentication or counters on safety-relevant bus messages, role-based access for configuration changes (such as limits), and network segmentation per IEC 62443 practices. Treat any remotely adjustable limit as safety-relevant, with range checks enforced in the BMS.

### Other Storage Elements

**Lead-acid and UPS batteries.** Delivered capacity falls with discharge rate, described by Peukert's relation:

$$t=H\left(\frac{C}{IH}\right)^{k}$$

where $C$ is the rated capacity at the $H$-hour rate and $k$ is typically about 1.1–1.3 for lead-acid.

**Example.** For a 100 Ah, 20 h-rate battery with $k=1.2$ discharged at 20 A, $t=20\,(100/400)^{1.2}\approx3.79$ h, so the delivered capacity is about 75.8 Ah, not the ideal 100 Ah (which would give 5 h). Use the manufacturer's discharge tables when sizing UPS runtime.

**Primary cells and low-power nodes.** Average current for a duty-cycled sensor node:

$$I_{avg}=I_{sleep}+I_{active}\frac{t_{active}}{T}$$

**Example.** A node sleeps at 5 µA and draws 20 mA for 50 ms every 60 s: $I_{avg}=5\ \mu\text{A}+20\text{ mA}\times(0.05/60)=5+16.7=21.7\ \mu\text{A}$. A 2600 mAh primary cell would last $2600/0.0217\approx119{,}900$ h (about 13.7 years) in this idealized calculation. Real life is shorter because of self-discharge, temperature, passivation effects in some lithium primary chemistries, and the voltage drop under pulse loads, so check the datasheet pulse capability and shelf life.

**Hybrid storage.** A supercapacitor in parallel with a battery (through a converter) supplies peak pulses, which reduces battery stress and voltage sag, and is used in pulse-load applications such as wireless transmission bursts and braking-energy capture.

### Design Workflow

```mermaid
flowchart TD
    A["Define load profile, runtime, peak power, environment"] --> B["Select chemistry and cell format"]
    B --> C["Choose series and parallel counts"]
    C --> D["Check voltage window, C-rate, sag, losses, thermal rise"]
    D --> E["Select BMS architecture, AFE, current sensor, switches"]
    E --> F["Define protection thresholds and limit logic"]
    F --> G["Design pre-charge, fusing, contactors, insulation monitoring"]
    G --> H["Develop SOC and SOH estimators, balancing, charge control"]
    H --> I["Thermal design and safety analysis"]
    I --> J["Prototype and characterize cells and pack"]
    J --> K{"Meets performance, safety, and standards?"}
    K -->|"No"| C
    K -->|"Yes"| L["Certification testing and production release"]
```

### Verification and Testing

| Test | Purpose |
| --- | --- |
| Capacity test at several rates and temperatures | Baseline capacity, efficiency, and rate capability |
| HPPC and EIS | Extract model parameters (R0, R1, C1) across SOC and temperature |
| Fault injection (over-voltage, under-voltage, over-current, sensor open or short) | Verify trip thresholds, delays, and safe states |
| Short-circuit test | Verify hardware protection and fuse or contactor ratings |
| Pre-charge and contactor tests | Inrush, timeout behavior, weld detection |
| Thermal tests (soak, cycling, cold start, heating) | Verify limits and thermal management |
| Thermal propagation or abuse tests | Verify containment strategy against applicable standards |
| Environmental tests (vibration, shock, humidity, ingress) | Mechanical robustness for the machine environment |
| EMC testing | Verify emissions and immunity of the BMS and communication lines |
| Hardware-in-the-loop (HIL) | Run BMS firmware against simulated cells and faults |
| Long-term cycle and calendar aging | Validate lifetime models and SOH estimators |

### Common Pitfalls

- Sizing from nominal capacity only, ignoring end-of-life capacity, cold-temperature capacity, and voltage sag at the lowest SOC.
- Relying on voltage-based SOC for LFP, where the plateau makes voltage a weak indicator.
- Using poor current sensing, so offset error accumulates in SOC.
- Allowing charging at low temperature, leading to lithium plating and latent safety risk.
- Using sensors that read surface temperature only, missing cell core and busbar hot spots.
- Using AC-rated relays on DC packs, or omitting pre-charge for capacitive loads.
- Having only firmware protection with no independent hardware layer.
- Setting trip thresholds with no hysteresis or debounce, causing nuisance trips or chatter.
- Ignoring weak cells inside parallel groups, which the BMS cannot see individually.
- Treating the BMS as a black box and discarding its data, losing the fleet-level insight it could provide.
- Leaving remotely changeable limits unprotected against unauthorized or erroneous changes.

**Conclusion**

Battery systems combine electrochemistry, power electronics, embedded control, thermal engineering, and safety engineering. Chemistry choice sets the energy, power, life, and safety baseline. Pack architecture sets voltage, capacity, resistance, and what the BMS can observe. The BMS then enforces limits, estimates internal states that cannot be measured directly, balances cells, manages charging and heat, and communicates with the host machine and the plant network.

In CPS and Industry 4.0 equipment, the same data supports fleet scheduling, predictive maintenance, and digital twins, while the safety case rests on layered protection, independent hardware, and careful verification. Cell datasheets, standards editions, and regulations change, so confirm critical limits and requirements for each design.

**Related Topics**

- Equivalent-circuit parameter identification and electrochemical models (single-particle and pseudo-2D)
- Advanced SOC and SOH estimation: sigma-point filters, adaptive filtering, and data-driven methods
- Active balancing circuits and bidirectional DC-DC converter design
- Fast charging, lithium plating detection, and charging-protocol design
- Battery thermal modeling, cooling design, and thermal-runaway propagation analysis
- Functional safety for BMS: ISO 26262, IEC 61508, and ISO 13849 implementation
- Battery cybersecurity: secure boot, authenticated CAN, and IEC 62443 practices
- Fleet energy management and charge scheduling for AGVs and AMRs
- Supercapacitor and hybrid energy storage systems
- Solid-state and sodium-ion battery technologies
- Second-life applications, recycling, and the digital battery passport
- Hardware-in-the-loop testing of battery management systems