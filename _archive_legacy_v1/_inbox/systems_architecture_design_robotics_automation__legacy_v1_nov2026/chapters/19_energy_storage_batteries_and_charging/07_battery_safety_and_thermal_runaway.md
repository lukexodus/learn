## Battery Safety and Thermal Runaway


### Introduction

Battery safety is the discipline of preventing, detecting, containing, and responding to hazardous battery failures. In robotics and automation, packs are compact, high-energy, frequently charged at speed, exposed to shock and vibration, and often operated near people. A single failed cell can therefore become a fire, toxic-gas, or explosion event.

**Thermal runaway** is a self-accelerating process in which heat generated inside a cell exceeds the heat it can shed, raising temperature, which accelerates exothermic reactions, which generates more heat. Once it begins in a lithium-ion cell it generally cannot be stopped from outside the cell. The engineering goal is therefore to keep cells out of the conditions that start it, and to limit consequences if one cell does fail.

Terms used throughout:

- **Battery Management System (BMS):** the embedded electronics and firmware that measure, protect, and report on the pack.
- **State of Charge (SOC):** the fraction of capacity remaining.
- **Solid Electrolyte Interphase (SEI):** a passivation layer on the anode surface formed from electrolyte decomposition.
- **Thermal propagation:** spread of runaway from a failed cell to its neighbors.
- **Venting:** release of gas and electrolyte through the cell's pressure-relief device.
- **Internal short circuit (ISC):** an unintended conductive path between electrodes inside a cell.

> Note: Temperatures, energies, gas volumes, thresholds, and timings in this reference are illustrative engineering values. Real behavior varies with chemistry, cell format, manufacturer, SOC, age, pack design, and test conditions. Use cell datasheets, abuse-test data, and qualified laboratory testing for any safety decision.

### Hazard Overview

| Hazard | Source | Consequence |
| --- | --- | --- |
| Fire | Ignition of vented flammable electrolyte and gases | Property damage, injury |
| Explosion | Accumulation of vented gas in enclosed space followed by ignition | Overpressure, structural damage |
| Toxic gas release | Decomposition products (for example hydrogen fluoride from fluorinated salts, carbon monoxide) | Health hazard, corrosion |
| Electric shock | Exposed high-voltage conductors, insulation failure | Injury |
| Arc flash | Short circuit on high-current busbars | Burns, equipment damage |
| Chemical exposure | Leaked electrolyte | Irritation, corrosion |
| Projectile ejection | Cell can rupture or vent violently | Mechanical injury |
| Stranded energy | Damaged pack that remains charged | Delayed re-ignition |

### Fundamentals of Thermal Runaway

#### Onset Mechanisms

Runaway begins when a trigger pushes a cell into a regime where internal heat generation exceeds dissipation.

```mermaid
flowchart TD
    A[Abuse or fault trigger] --> B{Trigger category}
    B --> C[Electrical abuse: overcharge, over-discharge, external short]
    B --> D[Thermal abuse: external heating, hot environment]
    B --> E[Mechanical abuse: crush, penetration, vibration damage]
    B --> F[Internal defect: particles, dendrites, lithium plating]
    C --> G[Internal heat generation rises]
    D --> G
    E --> G
    F --> G
    G --> H[Cell temperature rises]
    H --> I[SEI decomposition, exothermic]
    I --> J[Separator shrinkage or melting]
    J --> K[Internal short circuit, more heat]
    K --> L[Cathode decomposition releases oxygen, electrolyte combustion]
    L --> M[Gas generation, venting, fire]
    M --> N[Heat transferred to neighboring cells]
    N --> O[Propagation through pack]
```

#### Staged Temperature Progression

The sequence below is representative for a graphite-anode lithium-ion cell with a layered-oxide cathode. Onset temperatures depend strongly on chemistry and SOC.

| Stage | Approximate temperature (illustrative) | Process |
| --- | --- | --- |
| Normal operation | Below about 60 °C | Standard cell operation |
| Accelerated aging | About 60–80 °C | Faster SEI growth and electrolyte side reactions |
| SEI decomposition | About 80–120 °C | Exothermic breakdown of the anode passivation layer, self-heating can begin |
| Separator collapse | About 120–170 °C, depending on separator material | Shutdown of ion flow, then melting and internal shorting |
| Cathode decomposition | About 150–250 °C, strongly chemistry and SOC dependent | Oxygen release (layered oxides), large heat output |
| Electrolyte combustion and venting | About 200 °C and above | Gas burn, flame, rapid pressure rise |
| Runaway peak | Several hundred °C, above 600 °C reported for some cells | Maximum cell temperature |

Three characteristic temperatures are used to describe a cell's abuse behavior:

- **$T_1$:** onset of detectable self-heating, for example a rate above 0.02 K/min in adiabatic calorimetry.
- **$T_2$:** the temperature at which self-heating becomes uncontrollable (trigger temperature).
- **$T_3$:** maximum temperature reached during runaway.

#### Semenov Thermal Model

The classical Semenov model compares heat generation and loss in a single lumped body. With Arrhenius heat generation:

$$\dot{Q}_{gen}(T) = A\,\Delta H\, m \exp\!\left(-\frac{E_a}{R_g T}\right), \qquad \dot{Q}_{loss}(T) = h A_s (T - T_{amb})$$

where $A$ is a pre-exponential factor, $\Delta H$ the reaction enthalpy, $m$ the reacting mass, $E_a$ the activation energy, $R_g$ the gas constant, $h$ the heat-transfer coefficient, and $A_s$ the surface area. Stability requires the loss curve to intersect the generation curve at a stable point. Runaway occurs when the loss line is tangent to, or lies below, the generation curve, meaning no stable equilibrium exists:

$$\dot{Q}_{gen}(T^*) = \dot{Q}_{loss}(T^*), \qquad \frac{d\dot{Q}_{gen}}{dT}\bigg|_{T^*} = \frac{d\dot{Q}_{loss}}{dT}\bigg|_{T^*}$$

The consequence for design: better cooling (larger $hA_s$) raises the ambient temperature at which runaway can start, but cannot eliminate it, because generation grows exponentially with temperature.

**Example**

```python
import numpy as np

R_G = 8.314  # J/(mol K)

def q_gen(T_k, pre=2.0e14, ea=1.35e5, mass_dh=1.0):
    """Arrhenius self-heating (W), illustrative constants, not a real cell."""
    return mass_dh * pre * np.exp(-ea / (R_G * T_k))

def q_loss(T_k, h_a, t_amb_k):
    return h_a * (T_k - t_amb_k)

def runaway_possible(h_a, t_amb_c, t_lo=300.0, t_hi=700.0, n=4000):
    t_amb_k = t_amb_c + 273.15
    T = np.linspace(max(t_lo, t_amb_k + 0.1), t_hi, n)
    net = q_gen(T) - q_loss(T, h_a, t_amb_k)
    return bool(np.all(net > 0.0))   # generation exceeds loss everywhere: no stable point

for h_a in (0.10, 0.20, 0.40):
    for t_amb in (25, 60, 90):
        print(f"hA={h_a:.2f} W/K, ambient={t_amb:>2} C -> runaway possible: {runaway_possible(h_a, t_amb)}")
```

**Output**

The script prints, for each cooling coefficient and ambient temperature, whether the generation curve stays above the loss line over the whole range considered. As $hA$ increases, the ambient temperature at which this becomes true rises. The constants are placeholders chosen to show the trend, so the specific True/False pattern is not evidence about any real cell and varies with the constants used.

#### Energy Released

Total thermal energy in a runaway is on the order of the cell's stored electrical energy multiplied by a factor of a few, since chemical decomposition and combustion add to the electrical energy. The factor varies with chemistry and SOC and should be taken from calorimetry [Unverified for any specific cell].

**Example**

A 21700 cell of 5 Ah and 3.6 V nominal stores $5 \times 3.6 = 18$ Wh, or about 65 kJ. If runaway releases an additional multiple of that as heat, a 100-cell pack can release on the order of several megajoules, which is enough to ignite neighboring material and overwhelm small heat sinks.

Adiabatic temperature rise of a cell absorbing heat $Q$ with heat capacity $m c_p$:

$$\Delta T = \frac{Q}{m c_p}$$

A 70 g cell with $c_p \approx 900$ J/(kg K) has $m c_p \approx 63$ J/K, so absorbing 30 kJ would raise it by about 480 K in the adiabatic limit. That is why propagation resistance depends on keeping heat from reaching the next cell.

### Failure Triggers

#### Electrical Abuse

| Trigger | Mechanism | Prevention |
| --- | --- | --- |
| Overcharge | Excess lithium extraction from cathode, lithium plating on anode, electrolyte oxidation, heat | Cell voltage monitoring with independent hardware limit, charger limits |
| Over-discharge | Copper current collector dissolution, later plating and shorts on recharge | Undervoltage cutoff, low-voltage recovery rules |
| External short circuit | Very high current, $I^2 R$ heating of cell, tabs, and busbars | Fuses, hardware overcurrent trip, contactors |
| High-rate charge at low temperature | Lithium plating, dendrite formation | Temperature-dependent charge derating, pre-heating |
| Sustained overcurrent | Heating beyond cooling capacity | Current limits, thermal derating |

#### Thermal Abuse

- External fires or hot ambient environments
- Adjacent failing cells or hot electronics
- Failed cooling systems (fan, pump, or coolant loss)
- Localized heating at connectors, busbars, and weld joints due to high resistance

#### Mechanical Abuse

- Crush or penetration from collisions, dropped packs, or fastener intrusion
- Vibration and shock causing tab fatigue, weld cracks, or loosened connections
- Swelling of aged cells deforming the enclosure
- Damage during assembly or swapping

#### Internal Defects and Aging

- Metallic particle contamination from manufacturing, which can pierce the separator
- Lithium plating and dendrite growth from abusive charging
- Separator degradation
- Gas generation and swelling from aging
- Copper dissolution following deep discharge

Internal short circuits are especially difficult because they can develop slowly over weeks, then progress suddenly. Early signs, when present, include elevated self-discharge and unexplained voltage drop during rest.

### Chemistry and Format Differences

| Chemistry | Thermal stability | Notes |
| --- | --- | --- |
| Lithium iron phosphate (LFP) | Higher onset temperatures, lower heat release, no significant oxygen release from the cathode | Lower energy density, still flammable electrolyte, can vent and ignite |
| NMC (layered nickel-manganese-cobalt) | Moderate, worsens as nickel content rises | Oxygen release at elevated temperature |
| NCA | Similar to high-nickel NMC | High energy density |
| Lithium cobalt oxide (LCO) | Lower stability | Used in small consumer cells |
| Lithium titanate (LTO) | Avoids graphite plating, good thermal behavior | Gas generation is a known issue, low energy density |
| Lithium-metal and solid-state | Varies widely by design | Safety claims should be validated per design [Unverified] |
| Nickel-metal hydride | Lower hazard | Can vent hydrogen |
| Lead-acid | No thermal runaway in the lithium sense | Hydrogen evolution during charge, acid hazards |

| Cell format | Safety characteristics |
| --- | --- |
| Cylindrical (for example 18650, 21700) | Steel can, well-characterized pressure vents, small energy per cell, good for propagation design through spacing |
| Prismatic | Larger energy per cell, vent location matters, can swell |
| Pouch | Lightweight, no rigid can, vents readily at seams, sensitive to compression and mechanical damage |

Higher SOC increases runaway severity for a given cell, because more lithium remains in the anode and the cathode is in a more reactive, delithiated state. Shipping regulations and many storage guidelines limit SOC for this reason.

### Gas Release

Vent gas typically contains hydrogen, carbon monoxide, carbon dioxide, methane, ethylene, other hydrocarbons, and vaporized electrolyte solvents, and may contain hydrogen fluoride from decomposition of the lithium salt. Composition depends on chemistry, SOC, and trigger. The gas is flammable and often toxic.

**Example**

A 21700 cell might release on the order of a liter of gas per watt-hour at high SOC (an illustrative order of magnitude, [Unverified] for any specific cell). A 100-cell module of 18 Wh cells at roughly 1 L/Wh could release about 1800 L, approximately 1.8 m³ of gas. In a sealed enclosure of 0.05 m³ this would produce pressures far above the enclosure rating.

Consequences for design:

- **Pressure relief:** Packs need a controlled vent path, sized for the gas generation rate, directing gas away from people and from other cells.
- **Explosion risk:** In enclosed rooms or containers, flammable gas can accumulate and explode once ignited. Charging rooms need ventilation and gas or smoke detection.
- **Toxic exposure:** Firefighting and recovery personnel need appropriate respiratory protection.

### Thermal Propagation

Runaway of one cell becomes a pack-scale event when heat transfer to neighbors is sufficient to trigger them. Heat reaches neighbors by:

- **Conduction** through cell walls, tabs, busbars, and structural contacts
- **Convection** from hot vented gas and ejected material
- **Radiation** from flames and hot surfaces
- **Direct contact** with ejected burning material

A simple lumped propagation model treats each cell as a thermal node with conductance $G$ to its neighbors:

$$m c_p \frac{dT_i}{dt} = \dot{Q}_{i}(T_i) + \sum_{j \in N(i)} G_{ij}\,(T_j - T_i) - G_{amb}(T_i - T_{amb})$$

where $\dot{Q}_i$ is self-heating once the cell exceeds its onset temperature.

**Example**

A one-dimensional row of cells in which the first cell is forced into runaway, with intercell thermal conductance as the design variable.

```python
import numpy as np

def simulate_row(n=8, g_between=0.5, dt=0.05, t_end=300.0,
                 mcp=63.0, t_onset=150.0, q_release=60e3, t_release_s=6.0,
                 g_amb=0.05, t_amb=25.0):
    """Lumped row of cells. Illustrative values, not a real cell or pack.
    A cell 'fails' when it reaches t_onset; it then releases q_release (J) over t_release_s
    while also being limited by the conduction to neighbors."""
    T = np.full(n, t_amb)
    failed = np.zeros(n, dtype=bool)
    remaining = np.zeros(n)
    fail_time = np.full(n, np.nan)
    failed[0] = True
    remaining[0] = q_release
    fail_time[0] = 0.0
    t = 0.0
    while t < t_end:
        q = np.zeros(n)
        for i in range(n):
            if failed[i] and remaining[i] > 0.0:
                step = min(remaining[i], q_release / t_release_s * dt)
                q[i] += step / dt
                remaining[i] -= step
        flux = np.zeros(n)
        for i in range(n):
            if i > 0:
                flux[i] += g_between * (T[i - 1] - T[i])
            if i < n - 1:
                flux[i] += g_between * (T[i + 1] - T[i])
        flux -= g_amb * (T - t_amb)
        T = T + dt * (q + flux) / mcp
        for i in range(n):
            if not failed[i] and T[i] >= t_onset:
                failed[i] = True
                remaining[i] = q_release
                fail_time[i] = t
        t += dt
    return failed, fail_time

for g in (0.2, 1.0, 3.0, 8.0):
    failed, ft = simulate_row(g_between=g)
    print(f"G={g:>4.1f} W/K -> cells failed: {int(failed.sum())}/{len(failed)}")
```

**Output**

The script prints the number of cells that reached runaway for each intercell conductance. At low conductance the heat from the failed cell is not delivered fast enough to raise its neighbor to the onset temperature before the energy release ends, so propagation stops. At high conductance the chain continues down the row. The threshold conductance depends entirely on the chosen constants, so the results illustrate the mechanism and do not predict a real pack.

Design levers for propagation resistance:

- **Spacing and air gaps:** Reduce conduction and radiation, at the cost of volume.
- **Thermal barriers:** Aerogel, ceramic fiber, mica, intumescent materials, or phase-change materials between cells or modules.
- **Heat sinking:** Absorbing heat into a cold plate or metal structure, which can also carry heat to the next cell if unmanaged.
- **Directed venting:** Directing hot gas and particles away from neighbors and out of the pack.
- **Cell-to-cell fusing and compartmentalization:** Isolating electrical paths and physical zones.
- **Lower-energy cells or chemistry:** Choosing LFP or smaller-format cells where energy density allows.

Regulations in some sectors, such as automotive thermal-propagation requirements, define explicit propagation-warning or containment criteria. Industrial robots are covered by a patchwork of battery and machinery standards [Unverified as a general statement], so the applicable requirements depend on product category and region.

### Pack-Level Safety Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 520" width="960" height="520" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Layered Battery Safety Architecture (svg_diagram)</title>
<rect x="0" y="0" width="960" height="520" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Layered Battery Safety Architecture (svg_diagram)</text>
<rect x="20" y="50" width="920" height="80" rx="8" fill="#eef3fb" stroke="#33507a" stroke-width="1.5" />
<text x="40" y="74" font-weight="bold" fill="#111111">Layer 1: Cell selection and design</text>
<text x="40" y="96" font-size="11" fill="#333333">Qualified cells, ceramic-coated separators, pressure vents, current interrupt devices, lot traceability</text>
<text x="40" y="114" font-size="11" fill="#333333">Purpose: reduce the probability that a single cell fails</text>
<rect x="20" y="140" width="920" height="80" rx="8" fill="#e9f6ee" stroke="#2f6b45" stroke-width="1.5" />
<text x="40" y="164" font-weight="bold" fill="#111111">Layer 2: Monitoring and BMS protection</text>
<text x="40" y="186" font-size="11" fill="#333333">Cell voltage, temperature, current sensing, independent hardware trip, derating, charge permission, diagnostics</text>
<text x="40" y="204" font-size="11" fill="#333333">Purpose: keep every cell inside its safe operating area and detect abnormality early</text>
<rect x="20" y="230" width="920" height="80" rx="8" fill="#fff6e5" stroke="#9a6a00" stroke-width="1.5" />
<text x="40" y="254" font-weight="bold" fill="#111111">Layer 3: Electrical protection</text>
<text x="40" y="276" font-size="11" fill="#333333">Fuses, contactors, precharge, insulation monitoring, reverse-polarity protection, creepage and clearance</text>
<text x="40" y="294" font-size="11" fill="#333333">Purpose: interrupt fault current and isolate the pack</text>
<rect x="20" y="320" width="920" height="80" rx="8" fill="#f3eefb" stroke="#5b3a8a" stroke-width="1.5" />
<text x="40" y="344" font-weight="bold" fill="#111111">Layer 4: Thermal and mechanical design</text>
<text x="40" y="366" font-size="11" fill="#333333">Cooling, spacing, barriers, rigid enclosure, vibration isolation, vent path, ingress protection</text>
<text x="40" y="384" font-size="11" fill="#333333">Purpose: prevent overheating and limit propagation if a cell fails</text>
<rect x="20" y="410" width="920" height="80" rx="8" fill="#fdecec" stroke="#8a1c1c" stroke-width="1.5" />
<text x="40" y="434" font-weight="bold" fill="#111111">Layer 5: Detection, response, and facility</text>
<text x="40" y="456" font-size="11" fill="#333333">Gas and smoke detection, alarms, robot safe-state, suppression, ventilation, compartmentalization, emergency procedures</text>
<text x="40" y="474" font-size="11" fill="#333333">Purpose: contain consequences and protect people</text>
<line x1="480" y1="130" x2="480" y2="140" stroke="#33507a" stroke-width="1.5" marker-end="url(#arrs)" />
<line x1="480" y1="220" x2="480" y2="230" stroke="#33507a" stroke-width="1.5" marker-end="url(#arrs)" />
<line x1="480" y1="310" x2="480" y2="320" stroke="#33507a" stroke-width="1.5" marker-end="url(#arrs)" />
<line x1="480" y1="400" x2="480" y2="410" stroke="#33507a" stroke-width="1.5" marker-end="url(#arrs)" />
<text x="480" y="508" text-anchor="middle" font-size="11" fill="#444444">Each layer assumes the previous layer can fail: defense in depth</text>
</svg>

Defense in depth means no single failure, including a BMS firmware fault, should be sufficient to cause a hazardous event.

### Protection and Monitoring

#### Sensing Requirements

| Measurement | Purpose | Notes |
| --- | --- | --- |
| Cell voltage | Overvoltage and undervoltage detection, imbalance | Every series group; accuracy of a few millivolts |
| Pack current | Overcurrent, short circuit, coulomb counting | Fast response for short-circuit detection |
| Cell and connector temperature | Overtemperature, abnormal heating | Placement near likely hot spots (busbars, connectors, cell centers) |
| Rate of temperature rise | Early thermal anomaly | Faster than absolute thresholds |
| Insulation resistance | Ground-fault detection in higher-voltage packs | Required in many vehicle-class designs |
| Pressure or gas | Venting detection | Hydrogen, carbon monoxide, volatile organic compound sensors, or differential pressure |
| Swelling or strain | Aged cell deformation | Research and some production use |

#### Protection Matrix

| Fault | Detection | Response |
| --- | --- | --- |
| Cell overvoltage | AFE comparator and MCU check | Stop charge, open charge path |
| Cell undervoltage | AFE comparator and MCU check | Derate, then open discharge path |
| Short circuit | Hardware comparator or fuse | Trip in microseconds to milliseconds |
| Overcurrent | Time-current curve | Derate, then open |
| Overtemperature | NTC thermistors | Derate, cool, then open |
| Temperature rise rate exceeded | Derivative of temperature | Warn, reduce load, open if sustained |
| Cell voltage collapse | Sudden single-cell drop | Open contactors, latch fault, alarm |
| Sensor failure | Plausibility checks | Safe state |
| Vent gas detected | Gas sensor | Open contactors, alarm, isolate |
| Insulation fault | Isolation monitor | Fault, safe state |

**Example**

```c
#include <stdbool.h>
#include <stdint.h>

#define N_CELLS 14

typedef struct {
    float    v[N_CELLS];       /* volts  */
    float    t_c;              /* hottest sensor, degrees C */
    float    t_prev_c;
    float    dt_s;             /* sample interval */
} Sample;

typedef enum { SAFE_OK, SAFE_WARN, SAFE_TRIP } SafetyLevel;

typedef struct {
    float v_ov, v_uv;          /* cell voltage limits */
    float t_warn, t_trip;      /* absolute temperature limits */
    float dtdt_warn, dtdt_trip;/* degrees C per second */
    float dv_collapse;         /* single-cell drop relative to median */
} Limits;

static float median(const float *v, int n) {
    float a[N_CELLS];
    for (int i = 0; i < n; i++) a[i] = v[i];
    for (int i = 1; i < n; i++) {           /* insertion sort */
        float k = a[i]; int j = i - 1;
        while (j >= 0 && a[j] > k) { a[j + 1] = a[j]; j--; }
        a[j + 1] = k;
    }
    return (n & 1) ? a[n / 2] : 0.5f * (a[n / 2 - 1] + a[n / 2]);
}

SafetyLevel evaluate(const Sample *s, const Limits *lim) {
    SafetyLevel lvl = SAFE_OK;
    float med = median(s->v, N_CELLS);
    float dtdt = (s->t_c - s->t_prev_c) / s->dt_s;

    for (int i = 0; i < N_CELLS; i++) {
        if (s->v[i] >= lim->v_ov || s->v[i] <= lim->v_uv) return SAFE_TRIP;
        if ((med - s->v[i]) >= lim->dv_collapse)           return SAFE_TRIP;
    }
    if (s->t_c >= lim->t_trip || dtdt >= lim->dtdt_trip)   return SAFE_TRIP;
    if (s->t_c >= lim->t_warn || dtdt >= lim->dtdt_warn)   lvl = SAFE_WARN;
    return lvl;
}
```

In production, this logic would be debounced, run on redundant hardware paths, and backed by an independent hardware trip that does not depend on this firmware. The example shows the structure only.

#### Early-Warning Signals

Signals that can precede or accompany runaway, with varying reliability:

- Rising self-discharge or abnormal voltage decay at rest
- Temperature rising faster than predicted by current and thermal model
- Cell-to-cell temperature or voltage divergence
- Venting events (pressure spikes or gas sensor activity, often the earliest reliable sign)
- Increase in internal resistance
- Pack swelling

Model-based and data-driven anomaly detection can flag deviations from expected behavior, with published results varying widely by dataset and protocol [Unverified]. Gas sensing is often cited as providing earlier warning than temperature alone for some failure modes, because venting can precede a large measurable temperature rise at external sensors.

#### Hardware-Independent Protection

Because software can fail, critical limits should be enforced by:

- **AFE or protector IC comparators** that trip without firmware
- **Fuses** sized to interrupt short-circuit current within the contactor and busbar ratings
- **Thermal fuses or thermal cutoffs** on cells or modules where appropriate
- **Cell-level current interrupt devices and pressure vents** built into the cell
- **Watchdog-controlled contactor drive** that de-energizes to the open state on loss of control

Fuse selection should match the prospective fault current, and breaking capacity must exceed it:

$$I_{sc} \approx \frac{V_{pack}}{R_{int} + R_{path}}$$

**Example**

A 48 V pack with internal resistance of 40 mΩ and a 5 mΩ path can deliver about $48/0.045 \approx 1067$ A into a dead short. A fuse or contactor rated to interrupt only 500 A at this voltage is inadequate, regardless of its continuous current rating. DC interruption is harder than AC because there is no natural current zero, so the DC voltage rating of the fuse matters.

#### Cooling and Thermal Derating

The BMS should publish charge and discharge current limits as functions of temperature and SOC, and the robot controller should respect them. Cooling design:

| Method | Capability | Consideration |
| --- | --- | --- |
| Passive conduction to frame | Low to moderate | Simple, adequate for low-rate packs |
| Forced air | Moderate | Fans are a failure point, dust ingress |
| Liquid cold plate | High | Leak risk, pump and coolant management |
| Phase-change materials | Buffers transients and can delay propagation | Adds mass, saturates when fully melted |
| Immersion cooling | Very high | Fluid compatibility and complexity |

### Charging and Operational Safety

- **Charge only within the permitted temperature window.** Lithium plating is a latent failure mode, so charging cold cells at high current can create a defect that surfaces weeks later.
- **Use temperature- and SOC-dependent current limits** and enforce them at both charger and BMS.
- **Supervise charging.** Many facilities limit unattended charging or require detection and suppression.
- **Inspect interfaces.** Contact or connector heating at high current is a common hot spot, so temperature sensors should sit on connectors.
- **Avoid mating or unmating connectors under load.** This causes arcing.
- **Handle damaged packs as hazardous.** A dropped, swollen, or punctured pack should be isolated and quarantined, not recharged.
- **Limit storage SOC.** Long-term storage near 30–60 % SOC reduces both aging and the severity of a failure [Inference based on general guidance].
- **Keep firmware and calibration controlled.** Wrong limits in a configuration file are a latent safety defect.

### Facility and Storage Safety

| Measure | Purpose |
| --- | --- |
| Separation distance and fire-rated partitions | Limit spread between charging positions or pack storage |
| Ventilation and gas exhaust | Prevent accumulation of flammable gas |
| Smoke, heat, and gas detection | Early warning |
| Fire suppression | Cooling and containment, choice of agent depends on the hazard |
| Charging cabinets or containers | Containment and venting |
| Sand or containment buckets and battery-rated fire blankets | Small pack response in some facilities |
| Emergency disconnect | Remove charging power rapidly |
| Signage and procedures | Consistent response by staff |
| Quarantine area for damaged packs | Isolation of packs with latent risk |

Suppression guidance: Water is commonly recommended for lithium-ion fires because it cools the cells and reduces propagation, although it does not extinguish the internal reaction and large quantities can be needed. Gaseous clean agents and dry chemicals suppress flames but may not stop propagation because cells continue to generate heat. The effective choice depends on the pack, the location, and the guidance of the authority having jurisdiction. Follow local fire code and consult a qualified fire protection engineer.

### Robot-Level Integration

- **Safe state coordination.** On a serious battery fault, the BMS opens contactors. The robot controller must be designed so the sudden loss of power results in a safe stop (for example brakes that engage on power loss, and no uncontrolled manipulator motion).
- **Graceful degradation.** Before a trip, the BMS publishes derating so the robot slows, parks, or returns to a safe location.
- **Fault reporting.** Publish fault codes, temperatures, and cell statistics to the robot controller and to the fleet manager. The ROS 2 `sensor_msgs/msg/BatteryState` message carries a health field, but protection must not depend on the robot's general-purpose computer.
- **Emergency stop coordination.** The emergency stop typically removes drive power through the robot's safety circuit, and the BMS contactor logic must be coordinated so that the pack is not opened under full load unless required.
- **Location-aware response.** A robot that detects a fault while in a corridor or near people should move to a designated safe area when it can do so safely, or alarm and stop.
- **Fleet isolation.** The fleet manager should remove a faulted robot from task assignment and prevent docking.
- **Crash and impact handling.** Impact sensors (accelerometer) can trigger a pack inspection flag after a collision or drop.

**Example**

```python
from enum import Enum

class Action(Enum):
    CONTINUE = 0
    DERATE = 1
    RETURN_TO_SAFE_ZONE = 2
    STOP_AND_ALARM = 3

def battery_fault_response(level, in_people_zone, can_move_safely):
    """level: 'ok' | 'warn' | 'trip' from the BMS.
    Returns the robot-level action. Protection (contactor opening) is handled by
    the BMS independently; this is the motion-layer reaction."""
    if level == "ok":
        return Action.CONTINUE
    if level == "warn":
        return Action.DERATE if not in_people_zone else Action.RETURN_TO_SAFE_ZONE
    if can_move_safely and not in_people_zone:
        return Action.RETURN_TO_SAFE_ZONE
    return Action.STOP_AND_ALARM

for args in (("ok", False, True), ("warn", False, True), ("warn", True, True),
             ("trip", False, True), ("trip", True, False)):
    print(args, "->", battery_fault_response(*args).name)
```

**Output**

```plaintext
('ok', False, True) -> CONTINUE
('warn', False, True) -> DERATE
('warn', True, True) -> RETURN_TO_SAFE_ZONE
('trip', False, True) -> RETURN_TO_SAFE_ZONE
('trip', True, False) -> STOP_AND_ALARM
```

If the contactors open on a trip, the robot loses drive power, so "return to safe zone" after a trip is only possible where an independent power source (a bridge battery, or a second pack) remains. Otherwise the robot must stop where it is.

### Functional Safety and Standards

| Standard or framework | Scope |
| --- | --- |
| IEC 62133-2 | Safety of portable sealed lithium cells and batteries |
| IEC 62619 | Safety of industrial secondary lithium cells and batteries |
| UL 1642, UL 2054, UL 2271, UL 1973 | Cell, household and commercial battery, light electric vehicle, and stationary battery safety, respectively |
| UL 9540A | Test method for thermal runaway fire propagation in battery energy storage systems |
| UN 38.3 | Transport testing for lithium batteries |
| ISO 12405 and ISO 6469 | Automotive battery and electrical safety |
| ISO 26262 and IEC 61508 | Functional safety of electrical and electronic systems |
| ISO 13849-1 and IEC 62061 | Safety-related control systems in machinery |
| ISO 3691-4 | Driverless industrial trucks |
| ANSI/RIA R15.08 | Industrial mobile robot safety |
| NFPA 855 | Installation of stationary energy storage systems |
| IEC 62040 and related | Uninterruptible power system requirements |
| GB 38031 (China) and UN GTR 20 | Automotive battery thermal propagation and safety requirements |

Applicability depends on product category, region, and edition, and standards are revised periodically. Confirm the current edition and scope with a certification body.

A typical safety lifecycle:

1. **Hazard analysis and risk assessment** (HARA): identify hazards, estimate severity, exposure, and controllability.
2. **Safety goals and requirements:** for example "the pack shall not propagate thermal runaway beyond one module within a specified time."
3. **Architecture and diagnostics:** choose redundancy and diagnostic coverage to meet the required integrity level.
4. **FMEA and FTA:** failure mode and effects analysis, and fault tree analysis.
5. **Verification and validation:** abuse tests, fault-injection, and environmental tests.
6. **Production controls and traceability:** cell lot tracking, weld inspection, end-of-line testing.
7. **Field monitoring and incident response:** collect failure data, issue corrective action.

### Abuse Testing

| Test | Purpose |
| --- | --- |
| Overcharge | Verify protection stops charge before hazard |
| Over-discharge | Verify undervoltage handling and safe recharge rules |
| External short circuit | Verify fuse and contactor response |
| Crush and penetration | Characterize mechanical abuse response |
| Thermal abuse (heating) | Determine onset and trigger temperatures |
| Vibration, shock, drop | Verify mechanical integrity and connections |
| Forced internal short circuit | Assess behavior under internal defect |
| Thermal propagation | Trigger one cell and observe spread, with the trigger method specified (nail, heater, overcharge) |
| Environmental (humidity, thermal cycling, altitude) | Verify sealing and insulation |
| Fire exposure | Verify enclosure behavior |
| Vent gas analysis | Quantify composition and volume for ventilation design |

Adiabatic calorimetry such as accelerating rate calorimetry (ARC) measures $T_1$, $T_2$, and $T_3$ and heat release for a cell. Tests should be done by qualified laboratories with containment, since a failed test can produce fire and toxic gas.

### Emergency Response and End of Life

- **Isolate power.** De-energize charging and, where safe, disconnect the robot from loads.
- **Evacuate and ventilate.** Gas can be toxic and flammable, and the event may last many minutes to hours.
- **Cool and contain.** Follow the facility's fire response plan, with water for cooling recommended in most published guidance.
- **Expect re-ignition.** Damaged packs may re-ignite hours or days later because residual energy remains, so quarantine and monitor them.
- **Do not attempt to recharge damaged packs.**
- **Transport.** Damaged, defective, or recalled lithium batteries have special shipping requirements under dangerous-goods regulations.
- **Disposal and recycling.** Discharge to a safe state where appropriate and route through certified recyclers.
- **Second life.** Repurposing used packs requires re-qualification, since prior abuse or latent damage may be hidden.

### Design Checklist

| Area | Check |
| --- | --- |
| Cells | Qualified supplier, traceability, datasheet limits respected, abuse data reviewed |
| BMS | Independent hardware protection, redundant sensing, diagnostics, verified limits |
| Electrical | Fuse breaking capacity above prospective fault current, contactor ratings, insulation monitoring |
| Thermal | Cooling sized for worst-case heat, thermal sensor coverage including connectors |
| Mechanical | Enclosure strength, vibration qualification, strain relief, spacing |
| Propagation | Barriers, venting path, compartmentalization, test evidence |
| Charging | Temperature window, derating, interface monitoring, handshake |
| Software | Limit configuration controlled, watchdog, fault latching, tested reset logic |
| Robot integration | Safe stop on power loss, graceful degradation, fault reporting |
| Facility | Ventilation, detection, suppression, storage and quarantine rules |
| Documentation | Hazard analysis, FMEA, test reports, procedures, training |

### Common Pitfalls

- Relying on firmware-only protection with no independent hardware path.
- Sensing temperature only at pack level and missing hot spots at connectors, busbars, or individual cells.
- Choosing a fuse by current rating alone and ignoring DC voltage and interrupt rating.
- Charging cold cells without limits, which creates latent plating damage.
- Assuming LFP cannot burn, when its flammable electrolyte can still vent and ignite.
- Designing a sealed pack with no vent path, so a single cell event over-pressurizes the enclosure.
- Using thermal barriers without testing them in the assembled pack, since real propagation depends on the whole structure.
- Treating a thermal trip as complete safety, when the robot loses power and may stop in an unsafe location.
- Returning a dropped or swollen pack to service.
- Ignoring aging, because safety margins shrink as resistance rises and plating defects accumulate.
- Mixing cells of different age, capacity, or lot within one series string.
- Storing packs at full charge for long periods.
- Neglecting configuration control, so the wrong limits are loaded in production.
- Assuming that passing a standard's test makes a design safe in every application.

**Key Points**

- Thermal runaway is a self-accelerating exothermic process, and once a cell is in runaway it cannot be reliably stopped externally, so safety focuses on prevention, early detection, and containment.
- Triggers are electrical, thermal, mechanical, or internal-defect in origin, and lithium plating and internal shorts can develop latently.
- The Semenov model shows that better cooling raises the tolerable ambient temperature but cannot remove the exponential growth of heat generation.
- Severity rises with SOC, cell energy, and nickel content in the cathode, while LFP has a higher onset temperature and lower heat release but is not inherently non-flammable.
- Vent gas is flammable and toxic, and pack and facility design must give it a controlled exit and ventilation.
- Propagation is governed by heat transfer between cells, and spacing, barriers, heat sinking, and directed venting are the main levers.
- Defense in depth layers cell quality, BMS protection, electrical interruption, thermal and mechanical design, and facility response, so that no single failure causes a hazardous event.
- Fuses and contactors must be rated for DC interrupt capacity, with breaking capacity above prospective fault current $I_{sc} \approx V_{pack}/(R_{int}+R_{path})$.
- Robot-level design must make the loss of battery power a safe state, because opening contactors removes power from motion systems.
- Validation relies on abuse testing, propagation testing, fault injection, and compliance with applicable standards, performed by qualified laboratories.

**Conclusion**

Battery safety in robotics rests on recognizing that a lithium-ion pack stores enough energy to start a fire and that runaway cannot be stopped once it begins. A sound design keeps every cell inside its safe operating area through independent sensing and hardware protection, limits the consequences of a cell failure through venting, barriers, and compartmentalization, and integrates the pack with robot behavior and facility safeguards so that a fault leads to a controlled outcome. Test evidence from qualified laboratories, applicable standards, and disciplined configuration and production control are what turn these design intentions into demonstrated safety.

**Related Topics**

- Lithium-ion degradation mechanisms, lithium plating, and their detection
- Battery management system architecture and functional safety
- Cell-level abuse calorimetry (ARC) and thermal runaway kinetics modeling
- Thermal propagation modeling and barrier material selection
- Gas sensing, off-gas composition analysis, and early-warning detection
- Fire protection engineering for battery charging rooms and storage
- Battery transport, storage regulations, and dangerous-goods classification
- Safe-state design and emergency-stop integration for mobile robots
- Fast and opportunity charging strategies and their effect on safety margins
- Battery end-of-life handling, recycling, and second-life qualification