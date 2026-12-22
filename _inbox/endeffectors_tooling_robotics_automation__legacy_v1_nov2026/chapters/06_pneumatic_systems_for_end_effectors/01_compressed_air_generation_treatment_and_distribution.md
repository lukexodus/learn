## Compressed air generation, treatment, and distribution


### Overview

Pneumatic end effectors such as parallel grippers, angular grippers, vacuum ejectors, blow-off nozzles, and tool-changer locking pistons all depend on a utility that is not part of the robot: compressed air. Gripping force, closing time, vacuum level, seal life, and valve reliability all depend on how that air is generated, cleaned, stored, and delivered to the tool.

A compressed air system has three main functional blocks:

- **Generation:** compressors raise ambient air to working pressure, typically in the range of 6 to 8 bar(g) for factory networks.
- **Treatment:** aftercoolers, separators, dryers, and filters remove heat, water, oil, and particles.
- **Distribution:** receivers, piping, drains, and point-of-use conditioning units carry the air to the actuator at a stable pressure.

**Key Points**

- Air at the compressor outlet is hot, saturated with water vapor, and loaded with dust and some oil. Untreated, it harms valves, seals, and ejector nozzles.
- Gripping force scales with the pressure at the actuator, not the pressure at the compressor, so distribution losses and local regulation directly affect grip reliability.
- Energy cost dominates the life-cycle cost of compressed air. Leaks, excess pressure, and poor control are the main waste sources.
- Specifications from end-effector manufacturers are normally expressed in terms of supply pressure range, filtration grade, and ISO 8573-1 purity classes. Follow the datasheet for the actual tool.

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>Compressed Air System Train from Compressor to End Effector (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Compressed Air System Train from Compressor to End Effector (svg_diagram)</text>
<rect x="20" y="60" width="120" height="70" rx="6" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="80" y="88" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">1 Compressor</text>
<text x="80" y="106" text-anchor="middle" font-size="11" fill="currentColor">+ intake filter</text>
<rect x="165" y="60" width="120" height="70" rx="6" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="225" y="88" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">2 Aftercooler</text>
<text x="225" y="106" text-anchor="middle" font-size="11" fill="currentColor">cools discharge air</text>
<rect x="310" y="60" width="120" height="70" rx="6" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="370" y="88" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">3 Water separator</text>
<text x="370" y="106" text-anchor="middle" font-size="11" fill="currentColor">+ condensate drain</text>
<rect x="455" y="60" width="120" height="70" rx="6" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="515" y="88" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">4 Wet receiver</text>
<text x="515" y="106" text-anchor="middle" font-size="11" fill="currentColor">buffer + drain</text>
<rect x="600" y="60" width="120" height="70" rx="6" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="660" y="88" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">5 Dryer</text>
<text x="660" y="106" text-anchor="middle" font-size="11" fill="currentColor">sets pressure dew point</text>
<rect x="600" y="190" width="120" height="70" rx="6" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="660" y="212" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">6 Filters</text>
<text x="660" y="230" text-anchor="middle" font-size="11" fill="currentColor">particulate, coalescing,</text>
<text x="660" y="244" text-anchor="middle" font-size="11" fill="currentColor">carbon (as needed)</text>
<rect x="455" y="190" width="120" height="70" rx="6" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="515" y="218" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">7 Dry receiver</text>
<text x="515" y="236" text-anchor="middle" font-size="11" fill="currentColor">demand buffer</text>
<rect x="310" y="190" width="120" height="70" rx="6" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="370" y="218" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">8 Distribution</text>
<text x="370" y="236" text-anchor="middle" font-size="11" fill="currentColor">main, drops, drains</text>
<rect x="165" y="190" width="120" height="70" rx="6" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="225" y="212" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">9 Point of use</text>
<text x="225" y="230" text-anchor="middle" font-size="11" fill="currentColor">filter-regulator,</text>
<text x="225" y="244" text-anchor="middle" font-size="11" fill="currentColor">shut-off, dump valve</text>
<rect x="20" y="190" width="120" height="70" rx="6" fill="currentColor" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<text x="80" y="212" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">10 Valves and</text>
<text x="80" y="230" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">end effector</text>
<text x="80" y="246" text-anchor="middle" font-size="11" fill="currentColor">gripper / ejector</text>
<line x1="140" y1="95" x2="163" y2="95" stroke="currentColor" stroke-width="2" marker-end="url(#airarr)" />
<line x1="285" y1="95" x2="308" y2="95" stroke="currentColor" stroke-width="2" marker-end="url(#airarr)" />
<line x1="430" y1="95" x2="453" y2="95" stroke="currentColor" stroke-width="2" marker-end="url(#airarr)" />
<line x1="575" y1="95" x2="598" y2="95" stroke="currentColor" stroke-width="2" marker-end="url(#airarr)" />
<line x1="660" y1="130" x2="660" y2="188" stroke="currentColor" stroke-width="2" marker-end="url(#airarr)" />
<line x1="600" y1="225" x2="577" y2="225" stroke="currentColor" stroke-width="2" marker-end="url(#airarr)" />
<line x1="455" y1="225" x2="432" y2="225" stroke="currentColor" stroke-width="2" marker-end="url(#airarr)" />
<line x1="310" y1="225" x2="287" y2="225" stroke="currentColor" stroke-width="2" marker-end="url(#airarr)" />
<line x1="165" y1="225" x2="142" y2="225" stroke="currentColor" stroke-width="2" marker-end="url(#airarr)" />
<text x="380" y="300" text-anchor="middle" font-size="12" fill="currentColor">Condensate drains: stages 2-4, filters, receivers, and all low points of the piping</text>
<text x="380" y="320" text-anchor="middle" font-size="12" fill="currentColor">Air flows 1 to 10; pressure at the gripper = set pressure minus the sum of all drops (svg_diagram)</text>
</svg>

### Compressed Air Fundamentals

#### Pressure and Flow Terms

- **bar(g):** gauge pressure, relative to ambient atmosphere. **bar(a):** absolute pressure, which equals gauge plus about 1.013 bar.
- **Free air delivery (FAD):** the volume flow of air at the compressor inlet conditions, as opposed to the compressed volume at line pressure. Compressor ratings are normally expressed as FAD, for example in m³/min or l/s.
- **Reference conditions:** normal-litre and standard-litre conventions (ANR, ISO 8778 standard reference atmosphere) differ in reference temperature and pressure between catalogues. Check which reference a datasheet uses before comparing consumption figures [Inference: reference conventions vary between manufacturers and regions].

#### Gas Law and Free-Air Conversion

At roughly constant temperature, the free-air volume contained in a compressed volume $V_{act}$ at gauge pressure $p_g$ is:

$$V_{free} = V_{act}\,\frac{p_g + p_0}{p_0}$$

where $p_0 \approx 1.013$ bar is atmospheric pressure. This is how cylinder, gripper, and tubing consumption per cycle is converted to compressor demand.

#### Why Pressure Matters at the End Effector

Pneumatic gripping force is proportional to the gauge pressure at the piston:

$$F_{grip} = \eta\, p_g\, A_{eff}$$

where $\eta$ is mechanical efficiency and $A_{eff}$ is the effective piston area (after any wedge or lever transmission). Dropping from 6 bar(g) to 5 bar(g) lowers force by about 17%, so pressure sag under peak demand weakens the grip.

### Generation

#### Compressor Types

| Type | Principle | Typical use | Notes |
| --- | --- | --- | --- |
| Reciprocating piston | Positive displacement, piston in cylinder | Small workshops, intermittent demand, high pressure | Pulsating flow, higher oil carry-over unless oil-free, more maintenance |
| Rotary screw, oil-injected | Two meshing rotors with oil injected for sealing and cooling | Standard industrial plants | Continuous duty, needs oil removal downstream |
| Rotary screw, oil-free | Rotors compressed without oil in the compression chamber | Food, pharma, electronics | Higher initial cost, lower oil risk |
| Scroll | Orbiting scroll against a fixed scroll | Small cells, laboratories, point-of-use supply | Quiet, often oil-free, limited size |
| Rotary vane | Sliding vanes in an eccentric rotor | Small to medium duty | Compact, moderate efficiency |
| Centrifugal (dynamic) | Impeller raises air velocity, converted to pressure | Very large plants | Not typical for robot cells |

**Oil-free classification** describes the machine's compression chamber. It does not by itself guarantee air quality at the point of use. Ambient oil vapor drawn into the intake, or contamination in the piping, can still affect the delivered air, so ISO 8573-1 class verification is done on the delivered air.

#### Capacity Control

| Control | Behaviour | Typical consequence |
| --- | --- | --- |
| Load/unload | Compressor runs unloaded when pressure reaches the upper setpoint | Simple but wastes energy while idling |
| Modulating inlet throttling | Throttles intake to match demand | Smooth pressure, lower efficiency at part load |
| Start/stop | Motor stops at upper pressure | Used on small units, limited by start frequency |
| Variable speed drive (VSD) | Motor speed follows demand | High part-load efficiency, tight pressure band |
| Multi-compressor sequencing | Controller stages several machines | Avoids several machines idling at once |

#### Thermodynamics and Power

Compression is between isothermal (ideal, with perfect cooling) and adiabatic (no heat removal). The ideal power for flow $\dot V_1$ at inlet pressure $p_1$ compressed to $p_2$ is:

$$P_{iso} = p_1 \dot V_1 \ln\frac{p_2}{p_1}$$



$$P_{ad} = \frac{k}{k-1}\, p_1 \dot V_1 \left[\left(\frac{p_2}{p_1}\right)^{\frac{k-1}{k}} - 1\right]$$

with $k \approx 1.4$ for air. Real power lies above $P_{iso}$ because of internal losses, mechanical losses, and motor efficiency. Two useful performance indicators are:

$$\eta_{iso} = \frac{P_{iso}}{P_{shaft}}, \qquad P_{spec} = \frac{P_{el}}{\dot V_{FAD}}\ \ \text{(kW per m}^3\text{/min)}$$

Typical packaged screw compressors at about 7 bar(g) require in the order of 6 to 8 kW per m³/min of FAD at full load [Inference: varies by machine, load point, and measurement basis].

#### Energy and Heat

- Most electrical input leaves as heat. A large share can be recovered for space heating or process water [Inference: commonly quoted as up to roughly 70 to 90% of input power, depending on the machine and recovery equipment].
- Each extra 1 bar of discharge pressure raises compressor power by roughly 6 to 8% [Inference: rule of thumb that varies with machine and range].
- Compressor intake air should be as cool, clean, and dry as practical, so the compressor room needs adequate ventilation, and the intake should not draw from near hot exhausts, solvent sources, or dust.

### Storage

A **receiver** (air tank) smooths pressure fluctuation, supplies short peaks without starting another compressor, reduces compressor cycling, and gives an extra place for condensate to settle.

| Receiver | Location | Role |
| --- | --- | --- |
| Wet receiver | Between aftercooler/separator and dryer | Settles condensate, buffers pulsation, protects the dryer from flow surges |
| Dry receiver | After dryer and filters | Buffers demand peaks in clean, dry air |
| Point-of-use receiver | Near a high-demand consumer | Supplies short bursts and reduces pressure sag at the tool |

For a demand $Q$ (free air) that must be supplied by the receiver alone during time $t$, with an allowable pressure fall $\Delta p$ in the receiver:

$$V_R = \frac{Q\,t\,p_0}{\Delta p}$$

Pressure vessels are subject to regulation (for example, the Pressure Equipment Directive in the EU and ASME boiler and pressure vessel rules in the US), and require safety valves, drains, and periodic inspection.

### Treatment

#### Why Treat the Air

Compressed air carries water vapor, liquid water, oil aerosols and vapor, dust, rust, and microbes. In end-effector systems these cause:

- seal swelling, corrosion, washed-out grease, and sticking spools in directional valves
- clogged fine nozzles in vacuum ejectors, which reduces vacuum level and increases evacuation time
- freezing in exhausts and cold-ambient piping, especially where expansion cooling occurs
- contamination of product, for example painted parts, electronics, food, and medical items, where exhaust air from grippers or blow-off nozzles touches the product

#### Aftercooler and Water Separator

The aftercooler cools the discharge air, which condenses most of the water vapor as liquid. The separator and drain remove that liquid. This is the cheapest stage of water removal and reduces the load on the dryer.

Condensate amount can be estimated from the humidity ratio $w$, defined by water vapor partial pressure $p_v = \phi\,p_{sat}(T)$ at relative humidity $\phi$:

$$w = 0.622\,\frac{p_v}{p - p_v}$$

The condensate removed per kilogram of dry air is the difference between the inlet humidity ratio and the saturated humidity ratio at line pressure and the aftercooler outlet temperature.

#### Dryers

| Dryer | Typical pressure dew point | Principle | Notes |
| --- | --- | --- | --- |
| Refrigerant (cycling or non-cycling) | About +3 °C | Cools air in a heat exchanger and removes condensate | Lowest running cost, cannot go below freezing |
| Desiccant, heatless | About -40 °C, lower possible | Adsorbs water in a tower, regenerated with purge air | Uses a share of the air as purge [Inference: often in the range of 15 to 20% of rated flow] |
| Desiccant, heated or blower purge, heat of compression | About -40 °C | Regenerates with heat to reduce purge | Higher capital cost, lower purge loss |
| Membrane | Dew point depression, point-of-use | Water vapor permeates a membrane fiber | Small flows, uses purge air, local drying |
| Deliquescent | Limited depression | Absorbent dissolves in captured water | Rare in modern robot cells |

**Pressure dew point (PDP)** is the temperature at which water vapor starts condensing at line pressure. A dew point stated at atmospheric pressure is much lower for the same moisture content. For example, a PDP of -40 °C at 7 bar(g) corresponds to an atmospheric dew point in the neighborhood of -55 to -60 °C [Inference: approximate].

**Dew point margin:** choose a PDP at least about 10 °C below the lowest temperature the piping, valves, or tooling will experience, including outdoor runs, cold stores, and expansion cooling at exhausts [Inference: common guideline, not a guarantee].

#### Filters

| Filter | Removes | Position |
| --- | --- | --- |
| Water separator (cyclone) | Bulk liquid water | After aftercooler, and at point of use |
| General purpose particulate | Dust, rust, desiccant fines (grades commonly from about 5 to 40 µm) | After desiccant dryers, and in point-of-use filter-regulators |
| Coalescing | Oil and water aerosols, fine particles | Before a desiccant dryer, and ahead of sensitive tools |
| High-efficiency coalescing | Very fine aerosols | Ahead of oil-sensitive end effectors |
| Activated carbon | Oil vapor, odors | After coalescing filters, where oil vapor must be controlled |

Mount filters in the correct flow direction, drain them, and replace elements on pressure-drop or schedule indicators. A coalescing filter should be protected from bulk liquid by an upstream separator.

#### ISO 8573-1 Purity Classes

ISO 8573-1:2010 classifies compressed air by solid particles, water, and total oil. Air purity is written as a three-number code, for example `[6:4:4]` for particles, water, and oil in that order. Class 0 means a stricter value defined by agreement between supplier and user.

| Class | Particles per m³ (0.1-0.5 µm) | Particles per m³ (0.5-1 µm) | Particles per m³ (1-5 µm) |
| --- | --- | --- | --- |
| 1 | ≤ 20,000 | ≤ 400 | ≤ 10 |
| 2 | ≤ 400,000 | ≤ 6,000 | ≤ 100 |
| 3 | not specified | ≤ 90,000 | ≤ 1,000 |
| 4 | not specified | not specified | ≤ 10,000 |
| 5 | not specified | not specified | ≤ 100,000 |

| Class | Pressure dew point (water vapor) |
| --- | --- |
| 1 | ≤ -70 °C |
| 2 | ≤ -40 °C |
| 3 | ≤ -20 °C |
| 4 | ≤ +3 °C |
| 5 | ≤ +7 °C |
| 6 | ≤ +10 °C |

| Class | Total oil (aerosol, liquid, vapor) |
| --- | --- |
| 1 | ≤ 0.01 mg/m³ |
| 2 | ≤ 0.1 mg/m³ |
| 3 | ≤ 1 mg/m³ |
| 4 | ≤ 5 mg/m³ |

Liquid water classes 7, 8, and 9 cover cases with liquid water content. Verify the values against the current licensed edition before contractual use.

Gripper and ejector manufacturers usually state required filtration and, in many cases, an ISO 8573-1 class. Use the manufacturer's value for the specific component [Inference: requirements vary by manufacturer and product line].

#### Treatment Train Logic

```mermaid
flowchart TD
    A["Compressor discharge: hot, saturated, with oil and dust"] --> B["Aftercooler"]
    B --> C["Water separator and drain"]
    C --> D["Wet receiver"]
    D --> E{"Required pressure dew point?"}
    E -- "about +3 C, ISO class 4" --> F["Refrigerant dryer"]
    E -- "-40 C or lower, class 2 or 1" --> G["Coalescing pre-filter, desiccant dryer, particulate after-filter"]
    F --> H{"Oil-sensitive end effector or vacuum ejector?"}
    G --> H
    H -- "Yes" --> I["Coalescing filter, optional carbon filter"]
    H -- "No" --> J["General particulate filter"]
    I --> K["Dry receiver and distribution"]
    J --> K
    K --> L["Point-of-use filter-regulator at the tool"]
```

#### Condensate Management

Condensate is a mixture of water, oil, and particles and cannot be discharged untreated in most jurisdictions. Use zero-loss or level-controlled drains instead of timed drains that blow air, and use an oil-water separator before discharge to drain, subject to local rules.

### Distribution

#### Layout

| Layout | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Ring main | Closed loop, air reaches each drop from two directions | Lower pressure drop, stable pressure, allows sectioning | More piping, needs valves for isolation |
| Branch (dead-end) | Tree structure | Simple, cheaper | Pressure sags at far ends, more sensitive to demand peaks |
| Hybrid | Ring with branch drops | Balanced cost and performance | Needs planning |

#### Pipe Materials

| Material | Advantages | Cautions |
| --- | --- | --- |
| Aluminum modular pipe | Light, corrosion-resistant, easy to reconfigure | Check pressure and temperature ratings, quality of joints |
| Stainless steel | Durable, clean | Higher cost |
| Copper | Corrosion-resistant | Cost, joining effort |
| Black or galvanized steel | Familiar, rigid | Rust and scale can be released into the air stream, leading to filter loading |
| Plastic (PA, HDPE, PVC) | Corrosion-free | Use only compressed-air-rated plastic, since some plastics fail unsafely. Check manufacturer's ratings and UV or temperature limits |

#### Installation Practice

- Slope the main gently toward drain points, commonly about 1% (roughly 1 cm per metre) in the flow direction [Inference: guideline].
- Take branches off the **top** of the main with a gooseneck so liquid does not run into drops.
- Fit **drain legs** at low points and at the end of each main.
- Provide **isolation valves** so each zone can be shut down and depressurized for maintenance.
- Minimise elbows, tees, and sharp bends. Add the equivalent length of fittings to the pipe length when calculating drop.
- Keep distribution pipework away from heat sources to avoid re-evaporation and re-condensation cycles.
- Label pipes and valves, and document the layout.

#### Pipe Sizing and Pressure Drop

An empirical engineering formula for pressure drop in a compressed-air pipe is:

$$\Delta p = \frac{450\, q_c^{1.85}\, L}{d^5\, p}$$

where $\Delta p$ is in bar, $q_c$ is free air flow in l/s, $L$ is the length (including equivalent length of fittings) in m, $d$ is the inside diameter in mm, and $p$ is the absolute inlet pressure in bar. It is an approximation for typical industrial ranges, so treat results as first-pass estimates [Inference: accuracy varies with roughness, flow, and fitting details].

Air velocity, which also affects noise and carry-over of condensate, is:

$$v = \frac{4\,\dot V_{FAD}}{\pi d^2}\cdot\frac{p_0}{p}$$

Commonly used guidance keeps main-line velocities in the low single digits to roughly 6 to 10 m/s, and targets a total distribution drop of well under 0.5 bar from compressor room to the farthest tool, with only about 0.1 bar in the main itself [Inference: guidelines that vary by plant and standard].

Doubling the pipe diameter reduces the pressure drop by a factor of about 32 (the $d^5$ term), so a modest increase in diameter often pays back quickly.

#### Leakage

Leaks are the largest hidden demand in many plants. For a hole of area $A$ at upstream absolute pressure $p_u$, choked (sonic) mass flow is:

$$\dot m = C_d A p_u \sqrt{\frac{k}{R T_0}}\left(\frac{2}{k+1}\right)^{\frac{k+1}{2(k-1)}}$$

Choked flow applies while the pressure ratio $p_0/p_u$ is below the critical value $(2/(k+1))^{k/(k-1)} \approx 0.528$ for air. Leak hunting with ultrasonic detectors, scheduled leak surveys, and shut-off of idle sections save energy at no loss of production capacity.

### Point-of-Use Conditioning for End Effectors

#### Typical Components Near the Tool

| Component | Purpose |
| --- | --- |
| Shut-off valve with lock-out | Safe isolation for maintenance |
| Filter-regulator | Local filtration, water separation, and pressure setting |
| Soft-start valve | Slow pressurization to avoid sudden tool motion |
| Dump (exhaust) valve | Fast, safe release of stored air on stop |
| Pressure sensor or switch | Confirms supply pressure and detects pressure loss |
| Flow sensor | Detects leaks and excess consumption |
| Lubricator (only if required) | Adds oil mist to equipment that requires it |

**Lubrication note:** many modern grippers and cylinders are pre-lubricated for life and specify non-lubricated air. Once a component has been run on lubricated air, the factory grease may be washed out, so do not alternate. Follow the manufacturer's instruction for each device.

#### Pressure Regulation

- A regulator sets the downstream pressure and holds it against supply fluctuation, within its accuracy. Choose one with adequate flow capacity for peak demand, otherwise the outlet pressure sags.
- Use precision regulators or electronic proportional regulators where grip force must be adjustable or tightly controlled, as for fragile parts.
- Set the regulator to the lowest pressure that gives reliable grip with the force safety factor, because lower pressure saves air and reduces impact loading.

#### Tubing, Fittings, and Valve Placement

- Larger inside diameter and shorter length give faster actuation and less pressure drop.
- Mount directional valves as close as practical to the gripper, or use valve islands on the robot arm, to reduce the air volume that has to be filled and exhausted on each cycle.
- Use quick-exhaust valves where fast opening is needed.
- Use tubing rated for the pressure and the dynamic flexing of the dress pack. Protect against abrasion and kinks, and use proper strain relief.
- Rotary joints and tool changers that pass air must be rated for flow and leakage, and checked for wear.

#### Flow Characterization of Components

Pneumatic valves, tubing, and fittings are commonly characterized by sonic conductance $C$ and critical pressure ratio $b$ according to ISO 6358. For an upstream pressure $p_1$, downstream pressure $p_2$, and reference density $\rho_0$, the mass flow in the choked region ($p_2/p_1 \le b$) is:

$$\dot m = C\,p_1\,\rho_0\sqrt{\frac{293}{T_1}}$$

and in the subsonic region:

$$\dot m = C\,p_1\,\rho_0\sqrt{\frac{293}{T_1}}\sqrt{1 - \left(\frac{p_2/p_1 - b}{1 - b}\right)^2}$$

The bottleneck of a pneumatic circuit is often the smallest-conductance element, which may be a fitting or a restriction rather than the valve.

#### Vacuum Ejectors

Vacuum ejectors for suction end effectors use compressed air through a venturi nozzle. They are sensitive to supply conditions:

- Supply pressure usually has an optimum below the maximum rating, so check the ejector's performance chart [Inference: model-specific].
- Particles and oil mist foul the fine nozzle and silencer, so fit a filter near the ejector.
- Air-saving functions that switch the ejector off once the vacuum is reached lower consumption.

### Worked Example

A robotic cell has four parallel grippers (each with two strokes of 15 cm³ swept volume, with two 2 m lines of 4 mm inside diameter at 6 bar(g) and 15 cycles per minute each), two vacuum ejectors, and a blow-off nozzle. The script converts consumption to free air, computes design demand with leakage and margin, sizes a point-of-use receiver, estimates main-line drop, computes ideal compressor power, condensate, leak flow, and an indicative gripper fill time.

**Example**

```python
import math

P0 = 101325.0      # Pa, reference atmosphere
BAR = 1.0e5
R_AIR = 287.05     # J/(kg K)


def free_air_per_cycle_l(swept_cm3_per_stroke, strokes, line_id_mm, line_len_m,
                         lines, p_gauge_bar):
    """Free air (litres, at ~1.013 bar abs) used per actuation cycle."""
    swept = swept_cm3_per_stroke * strokes
    line_vol = lines * math.pi / 4 * (line_id_mm / 10) ** 2 * (line_len_m * 100)
    p_ratio = (p_gauge_bar * BAR + P0) / P0
    return (swept + line_vol) * p_ratio / 1000.0


def cell_demand_lpm(consumers, leak_frac=0.10, margin_frac=0.25):
    avg = sum(c["lpm"] * c["duty"] for c in consumers)
    peak = sum(c["lpm"] for c in consumers)
    base = avg * (1 + leak_frac)
    return avg, peak, base * (1 + margin_frac)


def receiver_volume_l(q_lpm, t_s, dp_bar):
    return (q_lpm / 60.0) * t_s * (P0 / BAR) / dp_bar


def pipe_dp_bar(q_ls, length_m, d_mm, p_abs_bar):
    return 450.0 * q_ls ** 1.85 * length_m / (d_mm ** 5 * p_abs_bar)


def compressor_power_kw(fad_m3_min, p_gauge_bar, k=1.4):
    p1 = P0
    p2 = P0 + p_gauge_bar * BAR
    v1 = fad_m3_min / 60.0
    r = p2 / p1
    iso = p1 * v1 * math.log(r)
    adi = k / (k - 1) * p1 * v1 * (r ** ((k - 1) / k) - 1)
    return iso / 1000.0, adi / 1000.0


def condensate_g_per_m3_fad(t_amb_c, rh, psat_amb_pa, t_after_c, psat_after_pa,
                            p_gauge_bar):
    pv = rh * psat_amb_pa
    w_in = 0.622 * pv / (P0 - pv)
    p_abs = P0 + p_gauge_bar * BAR
    w_out = 0.622 * psat_after_pa / (p_abs - psat_after_pa)
    rho_dry = (P0 - pv) / (R_AIR * (t_amb_c + 273.15))
    return (w_in - w_out) * rho_dry * 1000.0


def leak_free_air_lps(d_mm, p_gauge_bar, cd=0.8, k=1.4, t_k=293.15):
    a = math.pi / 4 * (d_mm / 1000) ** 2
    p_up = P0 + p_gauge_bar * BAR
    crit = (2 / (k + 1)) ** (k / (k - 1))
    assert P0 / p_up < crit  # choked
    mdot = (cd * a * p_up * math.sqrt(k / (R_AIR * t_k))
            * (2 / (k + 1)) ** ((k + 1) / (2 * (k - 1))))
    rho0 = P0 / (R_AIR * 293.15)
    return mdot / rho0 * 1000.0


def fill_time_s(vol_l, c_lsbar, b, p_supply_bar_abs, p_target_bar_abs,
                t_k=293.15, dt=0.0005):
    rho0 = 1.185  # kg/m^3 ANR-like reference
    v = vol_l / 1000.0
    p = P0 / BAR
    t = 0.0
    while p < p_target_bar_abs and t < 5.0:
        ratio = p / p_supply_bar_abs
        if ratio <= b:
            flow = 1.0
        else:
            flow = math.sqrt(max(0.0, 1 - ((ratio - b) / (1 - b)) ** 2))
        q_ls = c_lsbar * p_supply_bar_abs * flow
        mdot = q_ls / 1000.0 * rho0
        dp_pa = R_AIR * t_k * mdot / v * dt
        p += dp_pa / BAR
        t += dt
    return t


per_cycle = free_air_per_cycle_l(15.0, 2, 4.0, 2.0, 2, 6.0)
print(f"Free air per gripper cycle : {per_cycle:.3f} l")
print(f"At 20 cycles/min           : {per_cycle*20:.1f} l/min")

consumers = [
    {"name": "4 parallel grippers", "lpm": 4 * per_cycle * 15, "duty": 1.0},
    {"name": "2 vacuum ejectors",   "lpm": 2 * 25.0,           "duty": 0.6},
    {"name": "Blow-off nozzle",     "lpm": 80.0,               "duty": 0.25},
]
for c in consumers:
    print(f"  {c['name']:<20} {c['lpm']:6.1f} l/min  duty {c['duty']:.2f}")
avg, peak, design = cell_demand_lpm(consumers)
print(f"Average demand             : {avg:.1f} l/min")
print(f"Simultaneous peak          : {peak:.1f} l/min")
print(f"Design demand (+10% leak, +25% margin): {design:.1f} l/min")

v_r = receiver_volume_l(400.0, 10.0, 0.5)
print(f"Point-of-use receiver      : {v_r:.0f} l")

dp = pipe_dp_bar(50.0, 100.0, 40.0, 8.0)
print(f"Main line drop (50 l/s, 100 m, 40 mm, 8 bar abs): {dp:.3f} bar")
dp2 = pipe_dp_bar(50.0, 100.0, 32.0, 8.0)
print(f"Same line in 32 mm         : {dp2:.3f} bar")

iso, adi = compressor_power_kw(1.0, 7.0)
print(f"Ideal power, 1 m3/min FAD at 7 bar(g): isothermal {iso:.2f} kW, adiabatic {adi:.2f} kW")

cond = condensate_g_per_m3_fad(30.0, 0.70, 4246.0, 35.0, 5628.0, 7.0)
print(f"Condensate removed upstream of dryer: {cond:.1f} g per m3 FAD")
print(f"For 5 m3/min FAD over 1 h  : {cond*5*60/1000:.2f} kg")

q_leak = leak_free_air_lps(3.0, 7.0)
print(f"3 mm leak at 7 bar(g)      : {q_leak:.1f} l/s free air ({q_leak*0.06:.2f} m3/min)")
p_leak = q_leak * 0.06 * 7.0 * 1.0
print(f"Approx compressor power at 7.0 kW per m3/min: {p_leak:.2f} kW")

t_fill = fill_time_s(0.040, 0.5, 0.3, 7.013, 5.0)
print(f"Unloaded fill of 40 cm3 to 5 bar abs (C=0.5, b=0.3): {t_fill*1000:.0f} ms")
```

**Output**

```text
Free air per gripper cycle : 0.556 l
At 20 cycles/min           : 11.1 l/min
  4 parallel grippers    33.3 l/min  duty 1.00
  2 vacuum ejectors      50.0 l/min  duty 0.60
  Blow-off nozzle        80.0 l/min  duty 0.25
Average demand             : 83.3 l/min
Simultaneous peak          : 163.3 l/min
Design demand (+10% leak, +25% margin): 114.6 l/min
Point-of-use receiver      : 135 l
Main line drop (50 l/s, 100 m, 40 mm, 8 bar abs): 0.076 bar
Same line in 32 mm         : 0.233 bar
Ideal power, 1 m3/min FAD at 7 bar(g): isothermal 3.49 kW, adiabatic 4.76 kW
Condensate removed upstream of dryer: 16.3 g per m3 FAD
For 5 m3/min FAD over 1 h  : 4.88 kg
3 mm leak at 7 bar(g)      : 8.9 l/s free air (0.53 m3/min)
Approx compressor power at 7.0 kW per m3/min: 3.73 kW
Unloaded fill of 40 cm3 to 5 bar abs (C=0.5, b=0.3): 48 ms
```

**Interpretation**

- Tubing volume is a large part of per-cycle consumption. Of the 0.556 l of free air per cycle, the two 2 m tubes account for about 0.35 l, which is why valves placed on or near the gripper save air and cycle time.
- The simultaneous peak (about 163 l/min) is well above the design average (about 115 l/min with leakage and margin), so a local receiver or a generous supply line is needed to keep the pressure steady during peaks.
- Reducing the 100 m main from 40 mm to 32 mm inside diameter raises the drop about threefold (0.076 to 0.233 bar), illustrating the strong effect of diameter.
- A single 3 mm leak at 7 bar(g) wastes roughly 0.5 m³/min. At an assumed 7 kW per m³/min this corresponds to several kilowatts of continuous power, so leak management has significant energy value.
- The fill-time result is an unloaded, isothermal estimate. A real gripper moves a piston against load and friction, so actual stroke times are longer. Behavior varies with valve, tubing, load, and temperature, and should be measured.

### Pressure Budget Example

The lowest compressor pressure that still guarantees tool pressure is the tool requirement plus all downstream drops. An illustrative budget is:

| Item | Pressure (bar) |
| --- | --- |
| Required at end effector (with force margin) | 5.5 |
| Point-of-use filter-regulator and tubing drop | 0.3 |
| Branch drop | 0.2 |
| Main drop | 0.1 |
| Filters at the compressor room | 0.3 |
| Dryer | 0.2 |
| **Minimum compressor pressure (cut-in)** | **6.6** |

A control band of about 0.5 bar then sets the cut-out near 7.1 bar(g). This is only an example, so use measured drops from the actual installation.

### Monitoring and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Weak grip or slow closing | Pressure sag, undersized tube, clogged filter, leak | Gauge at the gripper during the cycle, filter drop, leak test |
| Gripper sticks or moves erratically | Water or oil contamination, lubrication change, dirty valve | Drain filters, check dew point, inspect valve and seals |
| Water in lines | Dryer failure, drain failure, dew point too high for ambient | Check dryer outlet dew point, drains, piping slope |
| Oil in air | Failed coalescing filter, compressor carry-over | Replace elements, check separator, measure oil content |
| Freezing at exhaust | Humid air, high dew point, strong expansion | Lower PDP, add dryer, check ambient |
| Ejector vacuum low or slow | Clogged nozzle or silencer, low or high supply pressure | Clean, check pressure against ejector chart |
| Frequent compressor cycling | Receiver too small, wide demand swings, leaks | Add receiver volume, check leaks, check control |
| Pressure sag in far branches | Undersized pipe, dead-end layout, leak | Measure drop along the line, add loop or larger pipe |

Useful instrumentation includes pressure and dew-point sensors, flow meters, differential-pressure gauges across filters, and power meters on compressors, which together support energy management.

### Safety and Standards

**Safety practice**

- Fit relief valves on receivers and pressure-limiting protection on regulators.
- Provide lock-out and a means of exhausting stored air (dump valve) before maintenance on end effectors. Trapped pressure in a gripper can cause unexpected motion.
- Use hose restraints (whip checks) on high-pressure hose, and keep exhaust away from people. Silence exhausts for noise control.
- Make sure gripper fail-safe states, such as holding a part when pressure drops, are designed, and that supply-pressure monitoring is part of the safety concept.
- Never use compressed air to clean skin or clothing, and never let high-pressure air contact skin.

**Relevant standards** (verify current editions):

| Standard | Subject |
| --- | --- |
| ISO 1217 | Acceptance tests for displacement compressors, including FAD and power |
| ISO 8573 series | Compressed air purity classes and test methods |
| ISO 7183 | Compressed air dryers, specification and performance |
| ISO 12500 series | Test methods for compressed air filters |
| ISO 8778 | Standard reference atmosphere for pneumatic fluid power |
| ISO 6358 series | Flow-rate characteristics of pneumatic components |
| ISO 4414 | General rules and safety requirements for pneumatic systems |
| ISO 11011 | Energy efficiency assessment of compressed air systems |
| Pressure Equipment Directive 2014/68/EU, ASME BPVC Section VIII | Pressure vessel requirements |

### Practical Guidelines

- Inventory all consumers, their duty cycles, and required pressures, then size supply to the combined peak plus leakage and expansion margin.
- Select the lowest pressure that gives reliable function with a force safety factor, and set the compressor for the actual pressure budget rather than an arbitrary high value.
- Match purity to the most sensitive consumer. Treat centrally to a reasonable class, then add local filtration or drying for sensitive tools.
- Use wet and dry receivers, plus a local receiver near high-demand intermittent consumers such as vacuum ejectors and blow-off.
- Install a point-of-use filter-regulator, shut-off, and dump valve on each end-effector supply.
- Keep tubing short and place valves near the tool.
- Drain condensate automatically from all low points and filters, and monitor drain function.
- Run leak surveys on a schedule, and consider flow metering per cell to detect increases.
- Record baseline measurements, such as pressure at the gripper, filter drop, dew point, and compressor specific power, so deviations are detectable.

### Common Mistakes

- Sizing the compressor from average demand and ignoring peaks and leakage.
- Setting the compressor pressure high to hide distribution losses, which wastes energy and raises leak rates.
- Using undersized pipe or small-bore fittings in high-flow branches.
- Taking branches from the bottom of the main, which feeds condensate into the tools.
- Omitting drains, or relying on manual drains that are never opened.
- Choosing a refrigerant dryer for lines exposed to freezing temperatures.
- Adding oil lubrication to equipment that is specified as non-lubricated, or switching between lubricated and non-lubricated supply.
- Feeding precise vacuum ejectors with unfiltered air.
- Reading catalog flow figures in different reference conditions (normal, standard, FAD) as if they were identical.
- Neglecting filter-element replacement until the pressure drop starves the tool.

**Conclusion**

Reliable pneumatic end effectors start well upstream of the gripper. Compressors must deliver the required flow at the right pressure, treatment must remove water, oil, and particles to a class the tool tolerates, and distribution must carry air with small, predictable losses to a local conditioning unit at the tool. Because gripping force follows delivered pressure and tool life follows air quality, a sound system is designed as a whole, from demand inventory through pressure budget, treatment train, piping, and monitoring. Ongoing leak control and measurement keep both performance and energy use within design limits.

**Related Topics**

- Pneumatic gripper force, stroke, and speed characteristics
- Vacuum ejector principles and suction cup sizing
- Directional control valves, valve islands, and flow control for grippers
- ISO 6358 flow characterization and pneumatic circuit timing analysis
- Quick exhaust valves and cycle-time optimization
- Pneumatic tubing, fittings, and robot dress-pack routing
- Rotary unions and pneumatic passthrough in tool changers
- Precision pressure regulation and proportional pneumatic valves
- Air-saving and energy-monitoring strategies for pneumatic cells
- Clean-air requirements in food, pharma, and electronics handling
- Pressure vessel regulation and pneumatic safety design