## Vacuum generation with ejectors


### Purpose and Scope

An **ejector** (also called a vacuum generator, venturi pump, or air-driven vacuum pump) produces vacuum from compressed air with no moving parts. Compressed air is accelerated through a nozzle, and the resulting high-velocity jet entrains and removes air from a suction port. Ejectors are the most common vacuum source for robotic end-effectors, because they are light, compact, maintenance-light, fast to respond, and can be mounted directly on the gripper close to the cups.

This reference covers the operating principle, performance characteristics, single-stage and multi-stage designs, sizing, control and energy-saving functions, filtration, integration, diagnostics, and verification. All numerical examples are illustrative. Performance figures such as maximum vacuum, suction flow, and air consumption vary by manufacturer, model, and supply pressure, so final selection must be validated against the manufacturer's datasheet and verified on the real system.

**Key Points**

- An ejector converts **pneumatic energy** (compressed air flow at pressure) into **vacuum** through momentum transfer in a nozzle and diffuser.
- Ejector performance is described by three coupled quantities: **maximum vacuum**, **suction flow rate**, and **compressed-air consumption**. They trade off against each other.
- Ejectors are inexpensive to buy but can be expensive to run, because they consume compressed air continuously unless an **air-saving** function is used.

### Operating Principle

#### Venturi Effect

Compressed air enters a converging-diverging (de Laval) nozzle. In the converging section the air accelerates and its static pressure falls. In the nozzle throat, flow reaches sonic velocity if the supply pressure is high enough, and in the diverging section it becomes supersonic. The high-speed jet exits into a mixing chamber that is connected to the vacuum (suction) port. Because the jet pressure is low and the jet entrains surrounding air through viscous shear, air is drawn from the suction port. The mixed flow then passes through a diffuser, where velocity falls and static pressure recovers to roughly atmospheric pressure at the exhaust.

The key momentum idea can be written for the mixing section as a conservation of momentum between the primary (motive) jet and the secondary (suction) flow:

$$\dot{m}_p\,v_p + \dot{m}_s\,v_s \approx (\dot{m}_p + \dot{m}_s)\,v_m$$

where $\dot{m}_p$ and $v_p$ are the mass flow and velocity of the primary (compressed air) jet, $\dot{m}_s$ and $v_s$ are those of the suction flow, and $v_m$ is the velocity of the mixed stream [Inference: this is a simplified one-dimensional ideal model that neglects wall friction and pressure change in the mixing section].

#### Operating Principle Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">

<title>Single-Stage Ejector Cross-Section (svg_diagram)</title>

<rect x="0" y="0" width="760" height="330" fill="`#ffffff`" />

<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111111`">Single-Stage Ejector Cross-Section (svg_diagram)</text>

<polygon points="120,130 260,150 400,150 560,130 560,210 400,190 260,190 120,210" fill="`#eef3fb`" stroke="`#333333`" stroke-width="1.5" />

<polygon points="40,150 120,150 120,190 40,190" fill="`#fff4e0`" stroke="`#333333`" stroke-width="1.5" />

<polygon points="120,150 260,160 260,180 120,190" fill="`#fff4e0`" stroke="`#333333`" stroke-width="1" />

<rect x="560" y="140" width="130" height="60" fill="`#e9f6ec`" stroke="`#333333`" stroke-width="1.5" />

<rect x="290" y="70" width="60" height="80" fill="`#f3e9f7`" stroke="`#333333`" stroke-width="1.5" />

<line x1="60" y1="170" x2="250" y2="170" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ea)" />

<line x1="320" y1="70" x2="320" y2="150" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ea)" transform="rotate(180 320 110)" />

<line x1="400" y1="170" x2="680" y2="170" stroke="`#333333`" stroke-width="1.5" marker-end="url(#ea)" />

<text x="80" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Compressed air</text>

<text x="80" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">inlet (P)</text>

<text x="200" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Converging-diverging nozzle</text>

<text x="320" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Vacuum port (V) to cups</text>

<text x="330" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Mixing chamber and diffuser</text>

<text x="625" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Exhaust (E) via silencer</text>

<text x="380" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Primary jet entrains suction air; velocity converts back to pressure in the diffuser</text>

</svg>

#### Choked Flow and the Role of Supply Pressure

For a given nozzle throat area $A_t$, the compressed-air mass flow through a choked (sonic) nozzle is

$$\dot{m}_p = C_d\,A_t\,p_0\sqrt{\frac{\gamma}{R\,T_0}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{\gamma-1}}}$$

where $C_d$ is the discharge coefficient, $p_0$ the absolute supply (stagnation) pressure, $T_0$ the supply temperature, $\gamma = 1.4$ for air, and $R = 287\ \mathrm{J/(kg\,K)}$. Choked flow means the mass flow is **proportional to the absolute supply pressure** and independent of downstream pressure. Therefore:

- **Air consumption rises roughly linearly with supply pressure.**
- Each ejector has an **optimum supply pressure** (often around 4 to 6 bar gauge, depending on nozzle design) at which maximum vacuum and suction flow per unit of air are best. Above the optimum, extra air gives little extra vacuum and can reduce vacuum because of increased turbulence and shock losses in the diffuser [Inference: the exact optimum is model-specific, and datasheets show it explicitly].

**Worked Example 1: Nozzle Air Consumption**

- Nozzle throat diameter $d_t = 1.0\ \mathrm{mm}$, so $A_t = 7.85 \times 10^{-7}\ \mathrm{m^2}$
- $C_d = 0.9$, $p_0 = 6\ \mathrm{bar\ gauge} = 7.013 \times 10^{5}\ \mathrm{Pa}$ absolute, $T_0 = 293\ \mathrm{K}$

The choked-flow constant is

$$\sqrt{\frac{1.4}{287 \times 293}\left(\frac{2}{2.4}\right)^{6}} = \sqrt{1.665\times10^{-5} \times 0.3349} = \sqrt{5.576\times10^{-6}} = 2.361\times10^{-3}$$



$$\dot{m}_p = 0.9 \times 7.85\times10^{-7} \times 7.013\times10^{5} \times 2.361\times10^{-3} \approx 1.17\times10^{-3}\ \mathrm{kg/s}$$

With air density at standard reference conditions of about $1.2\ \mathrm{kg/m^3}$, this is about $9.8\times10^{-4}\ \mathrm{m^3/s} \approx 58\ \mathrm{L/min}$ (normal liters per minute, approximately). This is representative of a small ejector with a 1 mm nozzle [Inference: real values depend on nozzle profile and are given in the datasheet].

### Performance Characteristics

#### Characteristic Curve

Every ejector has a characteristic curve relating **suction flow $Q_s$** to **vacuum level $\Delta p$** at a given supply pressure. Key points on the curve:

| Point | Condition | Meaning |
| --- | --- | --- |
| Free flow | Suction port open to atmosphere, $\Delta p \approx 0$ | Maximum suction flow $Q_{s,max}$ |
| Maximum vacuum | Suction port blocked, $Q_s \approx 0$ | $\Delta p_{max}$, typically about 85% to 93% vacuum for single-stage designs [Unverified: varies by model] |
| Operating point | Cup on part, with leakage $Q_L$ | Intersection of curve with the leakage characteristic |

The curve is roughly a falling relationship. As the vacuum level rises, the suction flow the ejector can deliver falls toward zero.

#### Leakage and Operating Point

A cup on a non-porous part has very low leakage, so the operating point sits near the maximum-vacuum end of the curve. A cup on a porous or rough part leaks more, so the operating point moves toward higher flow and lower vacuum. The practical vacuum at the cup is

$$\Delta p_{op}: \quad Q_{s}(\Delta p_{op}) = Q_{L}(\Delta p_{op})$$

where $Q_L$ is the total leakage flow through the seal, part, and fittings. Therefore the **holding force of the gripper is set by the intersection of the ejector curve and the leakage curve**, not by the maximum vacuum alone.

```mermaid
flowchart LR
    A["Supply pressure and nozzle size"] --> B["Ejector characteristic curve: flow vs vacuum"]
    C["Cup, part surface, tubing: leakage characteristic"] --> D["Operating point"]
    B --> D
    D --> E["Vacuum level at the cup"]
    E --> F["Holding force = vacuum x effective cup area"]
```

#### Three Performance Quantities

| Quantity | Symbol | Typical unit | Notes |
| --- | --- | --- | --- |
| Maximum vacuum | $\Delta p_{max}$ | kPa, mbar, or % vacuum | Reached only with sealed suction port |
| Suction flow rate (free-air) | $Q_s$ | L/min or m³/h (normal) | Often quoted at free flow, and also at specific vacuum levels |
| Air consumption | $Q_p$ | L/min (normal) | At the rated supply pressure |
| Evacuation time | $t_{ev}$ | s | For a stated volume to a stated vacuum |

Datasheets often express flow in **normal liters per minute (NL/min or ANR)** referenced to standard conditions. Check the reference conditions before comparing models.

#### Efficiency Metrics

A useful comparison metric is the **air-to-suction ratio**:

$$\eta_{flow} = \frac{Q_s}{Q_p}$$

where higher values mean more suction flow per unit of compressed air. Ejectors optimized for **high vacuum** have low ratio at low vacuum levels, while ejectors optimized for **high flow** have a high ratio but lower maximum vacuum.

A pneumatic power estimate for the compressed air consumed (isothermal reference) is

$$P_{air} = p_{atm}\,Q_p\,\ln\!\left(\frac{p_{supply}}{p_{atm}}\right)$$

where $Q_p$ is in m³/s at atmospheric conditions and pressures are absolute.

**Worked Example 2: Air Power**

- $Q_p = 58\ \mathrm{L/min} = 9.67\times10^{-4}\ \mathrm{m^3/s}$, $p_{supply} = 7.013\ \mathrm{bar\ abs}$, $p_{atm} = 1.013\ \mathrm{bar}$

$$P_{air} = 1.013\times10^{5} \times 9.67\times10^{-4} \times \ln(6.92) = 97.96 \times 1.935 \approx 190\ \mathrm{W}$$

This shows the large energy cost of compressed air when an ejector runs continuously. Compressor efficiency further raises the electrical energy needed, so the true cost is higher than the isothermal air power [Inference: typical compressed-air systems deliver a small fraction of electrical input as useful pneumatic power].

### Ejector Types and Configurations

#### Single-Stage Ejector

One nozzle and one diffuser. Simple, compact, and robust.

- Lower maximum vacuum than multi-stage designs, but good flow at low vacuum.
- Sensitive to supply pressure variation.
- Suited to porous or leaky parts when a high-flow nozzle is used, and to simple non-porous applications.

#### Multi-Stage Ejector

Several nozzle and diffuser stages in series, with the exhaust of one stage entraining flow from additional chambers. Multi-stage designs deliver **much higher suction flow at moderate vacuum** for a given air consumption, because the later stages recover more of the jet's energy.

| Property | Single-stage | Multi-stage |
| --- | --- | --- |
| Maximum vacuum | High (typically about 85% to 93%) [Unverified: model-dependent] | Similar or slightly lower |
| Suction flow at moderate vacuum | Lower | Substantially higher |
| Air consumption per unit suction flow | Higher | Lower (more efficient) |
| Tolerance to contamination | Better (larger passages) | Lower (small internal passages and check flaps can clog) |
| Typical use | Non-porous, smooth parts, small systems | Larger systems, many cups, moderately leaky parts |
| Noise | Typically higher | Lower with good silencers, though multi-chamber designs vary |

[Inference: the efficiency and flow gains of multi-stage designs depend on the specific stage geometry. Check datasheet curves.]

#### Inline, Compact, and Cartridge Types

| Form | Description | Use |
| --- | --- | --- |
| Inline ejector | Single housing placed in the tubing | Simple retrofit |
| Compact ejector with integrated valves | Includes supply valve, blow-off valve, filter, vacuum sensor, and silencer in one body | Preferred for robot end-effectors, one unit per cup group |
| Cartridge or modular ejector | Replaceable ejector cartridge in a manifold | Easy service and nozzle swap |
| Manifold-mounted ejector bank | Multiple ejectors on a shared air supply | Multi-zone area grippers |
| In-cup or "zero-hose" ejector | Ejector integrated at the cup | Minimizes volume and response time |

#### Pressure and Flow Variants

Manufacturers typically offer several nozzle sizes per body. Smaller nozzles give lower air consumption with higher achievable vacuum on tight (non-porous) loads. Larger nozzles give higher suction flow, better for leakage and large volumes. Selecting the nozzle that matches the application is often the most effective optimization.

### Sizing an Ejector

#### Step 1: Define the Vacuum Requirement

From the holding force calculation, determine the minimum **vacuum level $\Delta p_{req}$** at the cup that provides the needed force with the safety factor. A common pragmatic target for non-porous parts is around 60% to 75% vacuum. Set the ejector's maximum vacuum comfortably above that so the operating point on the curve does not rest at the very end of the capability.

#### Step 2: Estimate Volume and Evacuation Time Requirement

The volume to evacuate is the cup volume plus tubing and fitting volume:

$$V = N_c\,V_{cup} + V_{tube} + V_{fittings}$$

The time to evacuate this volume to the target vacuum, for an approximately constant effective pumping speed $Q_{eff}$, is

$$t_{ev} \approx \frac{V}{Q_{eff}}\,\ln\!\left(\frac{p_{atm}}{p_{atm} - \Delta p_{req}}\right)$$

Rearranged for the required effective suction flow:

$$Q_{eff,req} \approx \frac{V}{t_{ev}}\,\ln\!\left(\frac{p_{atm}}{p_{atm} - \Delta p_{req}}\right)$$

Because the ejector's pumping speed drops as vacuum rises, apply a correction factor, commonly **1.5 to 3** for the effective average [Inference: the factor depends on how steeply the real curve falls over the required vacuum range]. Use the datasheet's published evacuation time for a reference volume where available.

**Worked Example 3: Required Suction Flow for a Time Target**

- 4 cups, each with internal volume 8 mL, tubing and fittings 40 mL: $V = 4\times0.008 + 0.040 = 0.072\ \mathrm{L}$
- Target $\Delta p = 60\ \mathrm{kPa}$, $t_{ev}$ target = 0.15 s

$$\ln\!\left(\frac{101.3}{41.3}\right) = 0.897$$



$$Q_{eff,req} \approx \frac{0.072}{0.15}\times0.897 \times 60 \approx 25.8\ \mathrm{L/min}$$

Applying a correction factor of 2 for ejector curve fall-off, the ejector should provide an average suction flow near 52 L/min over the range, so it should have a free-flow rating comfortably above this. Check the datasheet curve at 40 to 50 kPa.

#### Step 3: Allow for Leakage

For porous or leaky parts, the ejector must supply the leakage flow at the target vacuum, in addition to evacuating the volume:

$$Q_s(\Delta p_{req}) \ge Q_L(\Delta p_{req})\cdot S_{leak}$$

where $S_{leak}$ is a margin (commonly 1.2 to 2). Leakage must be **measured or estimated for the real part**. For cardboard and similar porous parts, leakage often dominates and a high-flow multi-stage or large-nozzle ejector is required.

#### Step 4: Select Nozzle and Supply Pressure

Pick the ejector whose characteristic curve at the available supply pressure meets both the evacuation-time and leakage requirements. Check:

- The **air consumption** is acceptable for the compressed-air supply capacity.
- The **supply tubing** is large enough that pressure at the ejector inlet is at the rated value during operation. Pressure drops across long or narrow lines reduce the achievable vacuum and flow.
- Operating at the **manufacturer's optimum pressure**, with a regulator on the ejector supply when line pressure varies.

#### Step 5: Check the Compressed-Air Supply

The plant must supply the peak air demand of all ejectors that operate at the same time. For $N_e$ ejectors with duty fraction $D$:

$$Q_{supply} \ge N_e\,Q_p\,D \cdot S_{margin}$$

Use a supply line and fittings with adequate cross-section. As a design principle, minimize pressure drop between the regulator and the ejector.

#### Sizing Procedure Overview

```mermaid
flowchart TD
    A["1. Required vacuum from holding force calculation"] --> B["2. Volume to evacuate and cycle-time target"]
    B --> C["3. Required effective suction flow with curve-fall-off factor"]
    C --> D["4. Estimate leakage of the real part and surface"]
    D --> E["5. Select single-stage or multi-stage, and nozzle size"]
    E --> F["6. Read datasheet curve at supply pressure"]
    F --> G{"Flow and vacuum meet requirements?"}
    G -- "No" --> H["Change nozzle, stage count, supply pressure, or split into zones"]
    H --> E
    G -- "Yes" --> I["7. Check air consumption and supply line capacity"]
    I --> J["8. Define control: valves, air-saving, blow-off, sensor"]
    J --> K["9. Verify evacuation time, vacuum level, and hold on the real part"]
```

### Control Functions in Compact Ejectors

Modern compact ejectors integrate a set of functions that reduce cycle time and compressed-air use.

| Function | Description | Benefit |
| --- | --- | --- |
| Supply valve (vacuum on/off) | Solenoid valve admitting compressed air to the nozzle | Switches vacuum generation |
| Blow-off (release) valve | Short pulse of compressed air into the vacuum circuit | Breaks vacuum fast and releases the part |
| Adjustable blow-off | Throttle or timer sets pulse intensity or duration | Prevents part displacement, and clears cups |
| Vacuum sensor or switch | Measures vacuum level at the ejector or the circuit | Part detection, process monitoring |
| Air-saving (auto-shutoff) | Turns the nozzle supply off when vacuum exceeds an upper threshold, and restarts below a lower threshold | Large reduction in air consumption |
| Non-return (check) valve | Holds vacuum when supply is off | Enables air-saving, and gives short-term hold on power loss |
| Silencer / exhaust diffuser | Reduces exhaust noise | Noise protection |
| Filter | Protects the ejector from dust and debris | Prevents clogging |
| IO-Link or fieldbus interface | Digital parameterization and diagnostics | Setpoints, counters, condition data |

#### Air-Saving Control Logic

The air-saving function uses two thresholds with hysteresis:

- **$H_{off}$ (switch-off threshold)**: When vacuum rises above this level, the supply valve closes and the check valve holds the vacuum.
- **$H_{on}$ (switch-on threshold)**: When vacuum decays below this level through leakage, the supply valve opens again.

The thresholds must satisfy

$$\Delta p_{req} < H_{on} < H_{off} \le \Delta p_{max}$$

so that vacuum never falls below the required level between restarts, with margin for dynamic events.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Evacuating: Pick command
    Evacuating --> Holding: Vacuum above H_off, valve closes
    Holding --> Evacuating: Vacuum below H_on, valve reopens
    Holding --> Releasing: Release command
    Evacuating --> Releasing: Release command
    Releasing --> Idle: Blow-off finished
```

#### Duty Fraction and Air Savings

With air-saving, the nozzle is on only a fraction $D$ of the hold time. For a leakage flow $Q_L$ at the cup, the hold-time decay time constant is $\tau = V/Q_L$ (see the vacuum decay model). The duty fraction in steady holding is approximately

$$D \approx \frac{t_{on}}{t_{on} + t_{off}}, \qquad t_{off} \approx \tau\,\ln\!\left(\frac{H_{off}}{H_{on}}\right)$$

[Inference: this treats leakage as linear and evacuation time as short compared with the off time, so use measured behavior for real systems.]

**Worked Example 4: Air Savings**

- Ejector consumption $Q_p = 58\ \mathrm{L/min}$, hold time per cycle 4 s, cycle time 5 s
- Without air-saving: the ejector runs for about 4.5 s of each 5 s cycle (vacuum on from before pick until release), $\approx 52\ \mathrm{L/min}$ average
- With air-saving, evacuation takes 0.2 s, and decay is slow, so the valve reopens once during the hold, for about 0.1 s: total on-time about 0.3 s per cycle

$$Q_{avg} \approx 58 \times \frac{0.3}{5} \approx 3.5\ \mathrm{L/min}$$

This is a reduction of roughly 90% for tight non-porous loads. For leaky parts, the saving is much smaller, because the ejector must run most of the time to hold vacuum. [Inference: the saving depends strongly on leakage, which should be measured.]

### Filtration, Contamination, and Silencers

Contamination is the main cause of ejector performance loss.

| Issue | Effect | Mitigation |
| --- | --- | --- |
| Dust or particles drawn from the part | Clogs the diffuser, check flaps, and valves | Inline vacuum filter between cups and ejector, with replaceable element |
| Moisture or oil in the compressed air | Corrosion, nozzle contamination, valve sticking | Compressed-air dryer, coalescing filter, lubricant-free operation |
| Water, coolant, or liquid drawn into the cup | Flooding of the ejector and filter | Liquid separator, filter with float, or drip loop |
| Blocked silencer | Back-pressure at the exhaust reduces vacuum and flow | Clean or replace silencer, and select larger silencers for dirty areas |
| Nozzle contamination or wear | Reduced vacuum and flow, and higher air use | Compressed-air filtration (typically fine filtration), nozzle replacement |

**Key Points**

- Install a **vacuum-side filter** (commonly tens of micrometers or finer) between the cup and the ejector. It is the single most effective way to extend ejector life.
- Provide **clean, dry compressed air** to the ejector. Particle, water, and oil classes under ISO 8573-1 are used to specify air quality, and manufacturers state the minimum class required.
- Monitor **filter pressure drop or evacuation time** to schedule replacement before performance drops below the safe margin.
- Exhaust back-pressure from a clogged or undersized silencer reduces performance, so include the exhaust path in maintenance.

### Noise

The exhaust jet produces high noise, often well above 80 dB(A) for unsilenced operation [Unverified: depends on size and supply pressure]. Silencers reduce noise at the cost of some back-pressure. Air-saving also reduces noise by switching the jet off during holding. Check workplace noise limits that apply in your region, and choose silenced ejectors for operator-adjacent cells.

### Placement and Integration on the End-Effector

#### Mounting Guidelines

- **Mount the ejector close to the cups** to minimize the vacuum volume and response time. A decentralized design, with one compact ejector per cup or per small cup group, usually gives shorter evacuation and release times, and a failure in one zone does not affect others.
- Use **short, large-bore, stiff tubing** between ejector and cups. The tube volume is evacuated on every cycle, and small bores restrict flow. Soft or kinking tubing collapses under vacuum.
- Provide **adequate exhaust clearance**, with the silencer outlet not blocked and not directed at the operator or into dirty areas.
- Avoid placing the ejector where **liquids or chips** can enter the exhaust port.
- Ensure **orientation** requirements are met, since some ejectors with internal flaps or floating elements are orientation-sensitive [Inference: verify the datasheet].

#### Centralized versus Decentralized Generation

| Aspect | Centralized (one generator for many cups) | Decentralized (generators near cups) |
| --- | --- | --- |
| Tubing volume | Larger | Smaller |
| Response and release time | Slower | Faster |
| Redundancy | Single point of failure | Independent circuits |
| Air supply tubing | Fewer lines on the robot | One air line to each ejector |
| Cost | Lower component count | Higher component count |
| Weight on robot | Lower at the tool if generator is off-robot | Higher at the tool |

#### Supply Line and Pressure Considerations

Pressure drop in supply tubing reduces the vacuum performance. Use a regulator close to the ejector set to the manufacturer's optimum pressure, and size the supply line for peak flow. Long lines with small bores, quick couplers, and tool changers with restrictive passages are common causes of reduced performance. Some tool changer air passages are small, so check their flow capacity.

### Cycle Time Optimization

The total vacuum cycle time includes the following contributions:

$$t_{vac} = t_{valve,on} + t_{ev} + t_{hold} + t_{valve,off} + t_{release}$$

| Contribution | Reduction measures |
| --- | --- |
| Valve response | Integrated valves, short pilot lines |
| Evacuation time | Smaller volume, higher-flow nozzle, multi-stage, short tubing |
| Release time | Blow-off valve with adequate flow, short tubing, and low check-valve resistance |
| Pick detection | Vacuum sensor with a defined threshold, and then immediate motion |

Starting robot motion on a **vacuum-reached signal** rather than a fixed delay removes wasted waiting while guarding against premature motion on a leaky pick.

#### Blow-Off Considerations

The blow-off pulse should be strong enough to break the vacuum and detach the part, and short enough to avoid blowing light parts away. Typical blow-off durations are in the range of tens to a few hundred milliseconds. For clean release, blow-off may be timed to start slightly before the robot lowers, or paired with a robot retract. Excessive blow-off uses air and may disturb small parts.

### Condition Monitoring and Diagnostics

| Indicator | Description | Possible cause of deviation |
| --- | --- | --- |
| Evacuation time to reach threshold | Time from valve on to $H_{off}$ | Clogged filter, worn nozzle, leaking tubing or cups, low supply pressure |
| Maximum vacuum reached | Peak level on a sealed pick | Nozzle wear, supply pressure, exhaust blockage |
| Vacuum decay rate in holding | Rate of fall with supply off | Cup wear, leaking fittings, part porosity |
| Air-saving duty ratio | Fraction of time the nozzle is on | Rising leakage |
| Supply pressure at the ejector | Pressure at inlet | Regulator drift, leakage, restricted supply line |
| Pick-fail counters | Count of picks not reaching threshold | Misalignment, worn cups, wrong part |
| Valve actuation counters | Count of solenoid switching | Predictive valve replacement |

A rising evacuation time or duty ratio, normalized for part and supply pressure, is one of the most useful early warnings of filter blockage, cup wear, or leakage. Compare against a **baseline recorded at commissioning** with new cups and a clean filter.

### Python Helper for First-Pass Ejector Checks

```python
"""Ejector first-pass sizing helper (illustrative)."""
import math

P_ATM_KPA = 101.3


def choked_air_flow_kg_s(d_throat_mm: float, p_gauge_bar: float,
                         cd: float = 0.9, t0_k: float = 293.0) -> float:
    gamma, r = 1.4, 287.0
    area = math.pi * (d_throat_mm * 1e-3) ** 2 / 4.0
    p0 = (p_gauge_bar + 1.013) * 1e5
    k = math.sqrt(gamma / (r * t0_k)
                  * (2.0 / (gamma + 1.0)) ** ((gamma + 1.0) / (gamma - 1.0)))
    return cd * area * p0 * k


def kg_s_to_nl_min(m_dot: float, rho_n: float = 1.2) -> float:
    return m_dot / rho_n * 1000.0 * 60.0


def required_suction_flow_lpm(volume_l: float, t_ev_s: float, dp_kpa: float,
                              curve_factor: float = 2.0) -> float:
    p_target = P_ATM_KPA - dp_kpa
    q = (volume_l / t_ev_s) * math.log(P_ATM_KPA / p_target) * 60.0
    return q * curve_factor


def air_power_w(q_lpm: float, p_gauge_bar: float) -> float:
    q_m3s = q_lpm / 1000.0 / 60.0
    p_abs = p_gauge_bar + 1.013
    return 1.013e5 * q_m3s * math.log(p_abs / 1.013)


def air_saving_average_flow_lpm(q_p_lpm: float, t_on_s: float,
                                t_cycle_s: float) -> float:
    return q_p_lpm * t_on_s / t_cycle_s


if __name__ == "__main__":
    m = choked_air_flow_kg_s(1.0, 6.0)
    q_p = kg_s_to_nl_min(m)
    print(f"Nozzle air flow: {m*1e3:.2f} g/s = {q_p:.0f} NL/min")
    print(f"Air power: {air_power_w(q_p, 6.0):.0f} W")
    q_req = required_suction_flow_lpm(0.072, 0.15, 60.0)
    print(f"Required average suction flow (x2): {q_req:.0f} L/min")
    print(f"Air-saving average flow: "
          f"{air_saving_average_flow_lpm(q_p, 0.3, 5.0):.1f} NL/min")
```

**Output**

Representative output (consistent with the worked examples, with small rounding differences):

```text
Nozzle air flow: 1.17 g/s = 58 NL/min
Air power: 190 W
Required average suction flow (x2): 52 L/min
Air-saving average flow: 3.5 NL/min
```

### Ejector Versus Other Vacuum Sources

| Criterion | Ejector | Electric vacuum pump (vane, diaphragm) | Regenerative blower |
| --- | --- | --- | --- |
| Vacuum level | High (up to about 90%) | High (diaphragm and vane pumps) | Low (typically up to about 20 to 30 kPa) [Unverified] |
| Flow capacity | Low to moderate per unit | Moderate to high | High |
| Energy source | Compressed air | Electricity | Electricity |
| Efficiency | Low, improved with air-saving | Higher | Higher for large leaky loads |
| Weight at the tool | Very low | Higher, usually off-tool | Higher, off-tool |
| Response time | Fast (short hoses) | Slower (long hoses, large volume) | Slower |
| Maintenance | Low (filters, silencers) | Higher (wear parts, motors) | Low to moderate |
| Typical robot-tool use | Very common | Common for fixed or large systems | Porous or large-area grippers |

Ejectors are generally the preferred choice for lightweight, decentralized, fast pick-and-place. Pumps or blowers are better when air cost is high, leakage is large, or many cups run continuously, though the best choice depends on the whole system [Inference].

### Safety and Fail-Safe Aspects

- **Loss of compressed air** collapses the vacuum. A **non-return valve** retains vacuum briefly, but the hold time depends on leakage and should be measured.
- For loads whose drop could harm people or cause serious damage, use **redundancy**: independent ejectors per circuit, vacuum sensors on each, and mechanical support. See the holding force and safety factor guidance for composite safety factors and redundancy practices.
- Compressed-air safety applies. Do not direct blow-off or exhaust at people, and use silencers or guards on high-velocity exhaust.
- Vacuum monitoring alone is not a certified safety function. Where a risk assessment requires one, use components and architectures validated to the applicable functional safety standards (for example ISO 13849-1) [Inference: confirm regional requirements].

### Commissioning and Verification

| Test | Method | Pass criterion |
| --- | --- | --- |
| Supply pressure check | Measure pressure at the ejector inlet under flow | At or above the datasheet optimum, within tolerance |
| Maximum vacuum | Block the suction port, record steady vacuum | Within the datasheet range |
| Evacuation time | Time from valve on to threshold with the real cup and tubing | At or below the cycle target with margin |
| Operating point | Measure vacuum with the real part on the cups | At or above the required $\Delta p$ for the holding force with safety factor |
| Leakage and decay | Cut the supply (with check valve) and record decay | Hold time above the required time to safe state |
| Air-saving cycle | Run a cycle and record duty ratio | Acceptable air use, thresholds not chattering |
| Release | Test blow-off at the target part | Clean release without displacing the part |
| Worst case | Repeat with worn cups, partly clogged filter, minimum supply pressure | Still meets requirements |
| Baseline recording | Store evacuation time and decay data | Reference for later diagnostics |

### Common Mistakes

| Mistake | Consequence | Prevention |
| --- | --- | --- |
| Selecting on maximum vacuum alone | Insufficient flow on leaky parts | Match the flow curve to measured leakage |
| Ignoring the supply line | Low inlet pressure, poor vacuum | Measure pressure at the ejector under flow |
| Running above the optimum pressure | Higher air use, no extra vacuum | Regulate to the datasheet optimum |
| No vacuum-side filter | Clogged ejector, rising evacuation time | Install and maintain a filter |
| Long, narrow, or soft tubing | Slow evacuation, collapse under vacuum | Short, rigid, large-bore tubing |
| Air-saving thresholds too close to required vacuum | Vacuum falls below requirement in transients | Set thresholds with margin and hysteresis |
| Same ejector for porous and tight parts | Poor performance on one or wasteful on the other | Choose nozzle per part class or use adjustable configurations |
| Blocked or undersized silencer | Back-pressure, vacuum loss | Maintain and size the silencer |
| No baseline data | Cannot detect gradual degradation | Record commissioning values |
| Treating vacuum monitoring as safety | Unsafe design for hazardous loads | Use redundancy and certified safety architectures |

### Quick-Reference Checklist

1. Derive the required vacuum and force from the holding force calculation.
2. Estimate evacuation volume, cycle-time target, and leakage on the real part.
3. Choose single-stage (high vacuum, small flow) or multi-stage (high flow, efficiency) and a nozzle size.
4. Read the characteristic curve at your actual supply pressure, and confirm the operating point.
5. Check air consumption, regulator, and supply-line capacity.
6. Add filter, silencer, check valve, vacuum sensor, and blow-off as the application requires.
7. Enable air-saving with hysteresis thresholds that preserve the vacuum margin.
8. Mount close to the cups with short, rigid tubing, and provide exhaust clearance.
9. Verify evacuation time, operating-point vacuum, decay, and release on the real system.
10. Record a baseline and trend evacuation time and duty ratio.

**Key Points**

- Ejectors turn compressed air into vacuum through a nozzle-diffuser momentum exchange, with air consumption proportional to nozzle area and absolute supply pressure when choked.
- The **characteristic curve** and the **leakage curve** together set the operating vacuum. Maximum vacuum is only relevant on a tight, sealed load.
- **Single-stage** ejectors favor high vacuum and robustness. **Multi-stage** ejectors favor suction flow and efficiency at moderate vacuum.
- **Air-saving** with a check valve can cut air use by a large factor on tight loads, but gives little saving on leaky ones.
- Filtration, correct supply pressure, short tubing, and silencer care determine long-term performance.
- Condition data such as evacuation time and duty ratio provide early warning of wear and leakage.

**Conclusion**

Ejector-based vacuum generation offers a light, fast, and maintenance-friendly source for robotic end-effectors, at the cost of high compressed-air consumption unless air-saving is used. Sound design starts with the required vacuum and evacuation time, matches the ejector's characteristic curve to the measured leakage of the real part, supplies the ejector at its optimum pressure through an adequate air line, and protects it with filtration and silencing. Integrated valves, sensors, and air-saving logic then deliver fast, efficient, and diagnosable operation. Manufacturer data and on-system verification remain the final authority for performance claims.

**Next Steps**

- Obtain datasheet characteristic curves for candidate ejectors, and overlay measured leakage curves from the real parts.
- Measure evacuation time, operating vacuum, and decay on a prototype, and set air-saving thresholds with margin.
- Define a baseline and condition-monitoring plan using evacuation time, duty ratio, and supply pressure.
- Evaluate decentralized ejector placement and redundancy for safety-relevant loads.

**Related Topics**

- Holding force calculation and safety factors
- Vacuum cup types, materials, and selection
- Electric vacuum pumps and regenerative blowers
- Foam grippers and area grippers for porous surfaces
- Vacuum sensing, switches, and part-present detection
- Compressed-air quality, filtration, and ISO 8573-1
- Energy-saving control and compressed-air cost analysis
- Vacuum circuit design: tubing, valves, and manifolds
- Gripper diagnostics and condition data