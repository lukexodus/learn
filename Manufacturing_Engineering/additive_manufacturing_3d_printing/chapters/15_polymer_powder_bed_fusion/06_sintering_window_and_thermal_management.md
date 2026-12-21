## Sintering Window and Thermal Management


### Overview

In Polymer Powder Bed Fusion (PBF), each layer of powder (typically 80-120 µm thick) is spread, selectively fused by a laser or by an infrared-absorbing agent plus a lamp, and then covered by the next layer. The unfused powder must stay loose and recoatable for hours while the fused regions must stay molten long enough to coalesce and bond to the layer below. Both requirements are controlled by temperature, which makes thermal management the central engineering problem of the process.

The key concept is the **sintering window**: the temperature gap between where a semi-crystalline polymer begins to melt on heating and where it begins to crystallize on cooling. The powder bed is held inside this gap so that the energy needed to fuse a layer is small and the fused layer does not solidify before it has bonded.

**Key Points**

- Semi-crystalline polymers melt at a higher temperature than they recrystallize (supercooling). This gap makes PBF possible.
- The bed temperature should sit a few kelvin below the melting onset and well above the crystallization onset. Too low causes curling, warping, and recoater crashes. Too high causes caking, dimensional growth, and faster powder aging.
- Thermal management covers the whole cycle: powder preheating, bed and chamber heating, energy input, inter-layer timing, and controlled cool-down.
- Temperature uniformity across the bed, in the Z direction, and over time matters as much as the nominal setpoint.
- Values quoted here are indicative. Window width and bed temperature depend on the powder grade, its thermal history, the machine, and the measurement protocol, so validate them for the specific system.

---

### Foundations of the Sintering Window

#### Semi-Crystalline Thermal Transitions

A semi-crystalline polymer contains ordered crystalline regions embedded in a disordered amorphous matrix.

- On heating, the crystals melt over a temperature range, observed as an endothermic peak.
- On cooling from the melt, crystals nucleate and grow only after some **supercooling** below the melting temperature, observed as an exothermic peak at a lower temperature.
- **Amorphous** polymers have no sharp melting transition. They soften gradually near their glass transition, so they have no usable window of this type, and they tend to produce porous, weak parts in PBF.

#### Definitions

| Term | Meaning |
| --- | --- |
| $T_{m,onset}$ | Onset temperature of the melting endotherm on heating, found by tangent construction on a DSC curve |
| $T_{c,onset}$ | Onset temperature of the crystallization exotherm on cooling |
| $T_{bed}$ | Setpoint (or measured surface temperature) of the powder bed during the build |
| Sintering window $\Delta T_{sw}$ | Gap between melting onset and crystallization onset |
| Differential Scanning Calorimetry (DSC) | A thermal analysis method that measures heat flow into or out of a small sample while it is heated or cooled at a controlled rate (ISO 11357) |

$$\Delta T_{sw} = T_{m,onset} - T_{c,onset}$$

The bed temperature should satisfy:

$$T_{c,onset} < T_{bed} < T_{m,onset}$$

In practice $T_{bed}$ is typically set a few kelvin below $T_{m,onset}$ [Inference: the exact margin is machine and material specific, since sensor accuracy, bed uniformity, and caking tolerance all matter].

#### Why the Window Matters

| Condition | Consequence |
| --- | --- |
| $T_{bed}$ too low (near or below $T_{c,onset}$) | The fused layer crystallizes and shrinks while the part is still being built. Edges curl, layers delaminate, and the recoater can collide with raised regions |
| $T_{bed}$ within the window, near $T_{m,onset}$ | Fused layers stay molten or soft long enough to coalesce and bond. Only a small energy input is needed to fuse |
| $T_{bed}$ too high (near or above $T_{m,onset}$) | Unfused powder sinters into cakes and clumps, accuracy falls from thermal growth, and powder aging accelerates |

#### Illustration: Build-Cycle Thermal Profile

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img" aria-labelledby="bcTitle">
<title id="bcTitle">Build-Cycle Thermal Profile (svg_diagram)</title>
<rect x="0" y="0" width="640" height="340" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Build-Cycle Thermal Profile (svg_diagram)</text>
<line x1="70" y1="280" x2="600" y2="280" stroke="#333" stroke-width="2" />
<line x1="70" y1="280" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="335" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111">Time</text>
<text x="20" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111" transform="rotate(-90 20 165)">Bed temperature</text>
<rect x="70" y="100" width="530" height="70" fill="#27ae60" fill-opacity="0.15" stroke="#27ae60" stroke-dasharray="5,4" />
<text x="596" y="96" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">T_m,onset</text>
<text x="596" y="186" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#2471a3">T_c,onset</text>
<text x="500" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1e8449">sintering window</text>
<path d="M 70 268 C 110 268 120 112 175 112 L 385 112 C 435 112 450 215 520 245 C 550 257 575 262 595 264" fill="none" stroke="#111" stroke-width="3" />
<polyline points="215,112 219,84 223,112 247,112 251,84 255,112 279,112 283,84 287,112 311,112 315,84 319,112 343,112 347,84 351,112" fill="none" stroke="#c0392b" stroke-width="2" />
<text x="283" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">fused regions exceed T_m during exposure</text>
<line x1="175" y1="50" x2="175" y2="280" stroke="#999" stroke-dasharray="3,3" />
<line x1="385" y1="50" x2="385" y2="280" stroke="#999" stroke-dasharray="3,3" />
<text x="122" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Warm-up</text>
<text x="280" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Build (near-isothermal bed)</text>
<text x="490" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Controlled cool-down</text>
</svg>

---

### Measuring the Sintering Window

#### DSC Protocol

A typical protocol follows ISO 11357-3 for melting and crystallization behavior.

1. Weigh a small powder sample (a few milligrams) into a sealed pan, with an inert purge gas.
2. Heat through the melting range at a defined rate (10 K/min is common). This is the **first heating**.
3. Hold briefly above the melting range, then cool at a defined rate to record crystallization.
4. Heat again (the **second heating**).
5. Determine $T_{m,onset}$ (tangent method) from the heating curves and $T_{c,onset}$ from the cooling curve.

#### Interpretation Pitfalls

| Pitfall | Explanation |
| --- | --- |
| First-heating versus second-heating melting behavior | Powder made by precipitation can show a higher or double melting peak on first heating because of its initial crystal structure. This disappears after the sample has been melted once. The first heating describes the virgin powder and the second describes the material after it has been fused [Inference: magnitude depends on the grade and manufacturing route] |
| Scan rate dependence | Crystallization onset moves with cooling rate. Real cooling in a powder bed is much slower than 10 K/min, which pushes the actual onset toward higher temperatures and narrows the effective window [Inference: use slower-rate and isothermal measurements to check] |
| Used powder differs from virgin powder | Powder that has spent hours near its melting point (aged powder) can show shifted peaks and a changed window |
| Sensor offset | The DSC temperature scale and the machine's pyrometer or thermal camera do not agree exactly. Machine setpoints are therefore calibrated empirically, not copied from DSC data |
| Contamination | A second polymer or foreign material appears as an extra peak or a shifted onset |

Complementary measurements include hot-stage microscopy (watching particles coalesce and crystallize), isothermal DSC (measuring crystallization time at a constant temperature), rheometry (melt viscosity versus temperature), and fast-scanning DSC for the high cooling rates seen in fused regions.

#### Indicative Thermal Characteristics of Common PBF Polymers

| Material | Melting peak (approx.) | Crystallization peak (approx.) | Window character | Bed temperature level |
| --- | --- | --- | --- | --- |
| PA12 | ~176-185 °C | ~140-150 °C | Wide, forgiving | ~165-180 °C [Inference: machine specific] |
| PA11 | ~185-200 °C | ~150-170 °C | Moderate to wide | Somewhat above PA12 [Inference] |
| TPU | Broad melting range, roughly ~120-180 °C | Broad, grade dependent | Poorly defined, tight control needed | Grade specific, typically well below PA12 [Inference] |
| PP | ~140-165 °C | ~100-125 °C | Narrow in practice | Grade specific [Unverified] |
| PEEK | ~340-343 °C | Grade and cooling-rate dependent, well below $T_m$ | Moderate in absolute terms, but at very high temperature | On the order of 300 °C or higher [Unverified: machine specific] |

All values are indicative, vary by grade and DSC method, and are not process specifications.

---

### Crystallization Kinetics and Layer Timing

The window is a thermodynamic concept. What matters during a build is **how long** a fused region stays molten or soft before it crystallizes, because that time must be longer than the time needed for coalescence and for the next layer to bond to it.

#### Avrami Description

Isothermal crystallization is commonly described by the Avrami equation:

$$X(t) = 1 - \exp\left(-k\,t^{n}\right)$$

where $X$ is the relative crystallinity (0 to 1), $k$ is a rate constant that depends strongly on temperature, and $n$ is the Avrami exponent, related to nucleation type and growth dimensionality. The half-crystallization time is:

$$t_{1/2} = \left(\frac{\ln 2}{k}\right)^{1/n}$$

The crystallization rate is zero at the melting temperature, rises to a maximum at an intermediate temperature between the glass transition and the melting point, and falls again near the glass transition. Isothermal data are usually fitted over a limited temperature range, and this description is a simplification for the non-isothermal conditions of a real build [Inference].

#### Layer Time and Interlayer Bonding

A fused layer is subsequently covered by cold-ish fresh powder, exposed to the lamp or laser again, and held at bed temperature while later layers build above it. Three timing effects follow.

| Effect | Cause | Result |
| --- | --- | --- |
| Short layer time (small cross-sections, few parts) | Little time for heat to leave the fused region between exposures | Heat accumulation, local overheating, growth, and surface defects |
| Long layer time (large cross-sections) | Surface cools before re-exposure | Surface moves toward $T_{c,onset}$, curl risk rises, and interlayer bonding weakens |
| Recoating with cold powder | A fresh powder layer removes heat from the surface | Local temperature dip, so heated feed powder helps keep the surface stable |

Part layouts therefore affect the thermal state of a build, not just the geometry.

---

### Thermal Architecture of PBF Machines

#### Laser-Based Systems (SLS)

| Component | Function |
| --- | --- |
| Feed (supply) bed heater | Preheats fresh powder so the recoated layer does not chill the surface |
| Build chamber and wall heaters | Hold the surrounding ambient near the bed temperature to reduce edge losses |
| Overhead radiant heaters | Keep the top surface of the bed at the target temperature |
| Build piston and platform heating | Control the thermal state of the lower bed |
| Laser | Delivers the incremental energy needed to melt selected regions |
| Inert atmosphere (often nitrogen) | Limits oxidation of the hot powder [Unverified: atmosphere practice depends on system and material] |

#### Agent-Based Systems (MJF, High Speed Sintering)

A print carriage deposits an infrared-absorbing fusing agent where fusion is wanted. A detailing agent can be applied near edges to limit heat spread into surrounding powder. A lamp then sweeps the layer, heating the agent-coated regions above $T_m$ while uncoated powder stays below it. The thermal approach changes accordingly:

- The bed is preheated, and energy input is split between preheating lamps and the fusing lamp.
- Selectivity depends on absorption contrast between agent-coated and uncoated powder, not on a scanning beam.
- Part placement and agent density change local heat input and hence part growth ("thermal bleed").
- Some systems use removable build units and a separate cooling station so printing and cooling run in parallel [Unverified: system specific].

#### Temperature Sensing and Control

| Sensor or method | Typical use | Limitation |
| --- | --- | --- |
| Pyrometers | Spot measurement of bed surface temperature for feedback control | Emissivity assumptions, limited spatial coverage |
| Thermal (IR) cameras | Whole-bed temperature maps, detection of cold and hot spots | Calibration, emissivity and window transmission effects |
| Thermocouples | Heater, wall, and platform temperatures | Measure local hardware temperature, not the powder surface |
| Heater power logs | Indirect indicator of heat losses and bed stability | Needs interpretation |

Control is commonly a multi-zone loop (for example PID control per heater zone). Uniformity of a few kelvin across the bed is a typical goal [Unverified: actual specifications are machine specific].

---

### Energy Balance and Energy Density

#### Energy Needed to Fuse a Volume of Powder

Starting from a powder bed at $T_{bed}$, the theoretical minimum energy per unit bed volume to raise the powder to a target melt temperature $T_{target}$ and melt it is:

$$Q_{min} = \rho_{bulk}\left[c_p\left(T_{target} - T_{bed}\right) + \Delta H_f\right]$$

where $\rho_{bulk}$ is the powder bulk density, $c_p$ is specific heat capacity, and $\Delta H_f$ is the heat of fusion of the material actually melting (from DSC). Because heat of fusion is a large share of $Q_{min}$ and sensible heat depends on $T_{target} - T_{bed}$, **a hotter bed lowers the energy the laser or lamp must supply.**

The applied volumetric energy density in laser sintering is:

$$E_v = \frac{P}{v\,h\,t}$$

where $P$ is laser power, $v$ scan speed, $h$ hatch spacing, and $t$ layer thickness. Only part of $E_v$ becomes useful heat in the powder:

$$\eta_{eff}\,E_v \ge Q_{min}$$

where $\eta_{eff}$ is an effective coupling fraction that lumps absorptance, reflection, conduction beyond the exposed volume, and other losses. This is a first-order sizing relation, and real fusion also needs enough time above $T_m$ for coalescence [Inference].

#### Transient Heat Conduction Model

Process simulation typically solves a transient heat equation with source terms:

$$\rho c_p \frac{\partial T}{\partial t} = \nabla\cdot\left(k\nabla T\right) + \dot{q}_{abs} + \rho\,\Delta H_c\,\frac{\partial X}{\partial t}$$

where $k$ is thermal conductivity, $\dot{q}_{abs}$ is the absorbed laser or lamp power per unit volume, $\Delta H_c$ is the heat released on crystallization, and $X$ is the crystalline fraction. Melting appears as an apparent heat capacity peak or enthalpy term. The thermal conductivity of loose powder is much lower than that of consolidated polymer, and it jumps when powder fuses, so the model must update $k$ and $\rho$ with the state of the material.

#### Thermal Diffusivity

$$\alpha = \frac{k}{\rho c_p}$$

Thermal diffusivity governs how fast temperature disturbances spread. Loose polymer powder has low diffusivity, which is why parts cool slowly inside the powder cake.

---

### Thermal Gradients, Shrinkage, and Warpage

#### Sources of Dimensional Error

| Source | Mechanism |
| --- | --- |
| Thermal contraction | Fused material contracts as it cools from the build temperature to room temperature |
| Crystallization shrinkage | Crystals pack more densely than the amorphous melt, so the specific volume drops as crystallinity develops |
| Non-uniform cooling | Regions that cool or crystallize earlier shrink earlier, creating internal stress |
| Thermal growth | Heat conducted into surrounding powder sinters an extra shell onto the part |

An approximate relation for volumetric shrinkage from crystallization, with specific volumes $v_a$ (amorphous) and $v_c$ (crystalline), and crystallinity $X_c$, is:

$$\frac{\Delta V}{V} \approx X_c\,\frac{v_a - v_c}{v_a}$$

For a constrained element, the thermal stress from a temperature change $\Delta T$ scales as:

$$\sigma \approx E\,\alpha_{th}\,\Delta T$$

where $E$ is modulus and $\alpha_{th}$ is the coefficient of thermal expansion. Because the modulus rises sharply as the material solidifies, stress that develops after crystallization is the damaging part.

Polypropylene and other polymers with strong, fast crystallization show larger crystallization shrinkage and a greater tendency to warp than polyamides [Inference: magnitude depends on grade and nucleation].

#### Common Defects Linked to Thermal Management

| Defect | Thermal cause | Typical corrective direction |
| --- | --- | --- |
| Curl at corners or edges | Bed edge or surface too cold, surface near $T_{c,onset}$ | Raise bed or chamber temperature within the window, improve edge heating |
| Warped flat parts | Large cross-sections cooling unevenly | Orient to reduce flat area in XY, add ribs or support geometry, slow the cool-down |
| Caking and hard cake | Bed temperature too high or build too long | Lower bed temperature, shorten thermal exposure, tune the heater zones |
| Orange peel surface | Powder too viscous or energy insufficient for coalescence, often with aged powder | Raise energy slightly, refresh powder, check temperature stability |
| Dimensional growth or rounded details | Excess energy or heat bleed into surrounding powder | Reduce energy, adjust scaling, use edge-limiting strategies |
| Z-direction brittleness | Interlayer bonding poor because the surface cooled between layers | Improve surface temperature stability, review layer time and energy |
| Recoater streaks or crashes | Raised curled regions, cold spots, cohesive powder | Correct the thermal cause first, then inspect recoater and powder |

---

### Cooling, Crystallinity, and Annealing

#### Cool-Down Phase

After the last layer, the build (the "part cake" of parts plus surrounding powder) cools. This phase is long because powder conducts heat poorly. Modeling the cake as a slab of half-thickness $L$ cooling with fixed boundary temperatures, the slowest-decaying thermal mode has a time constant:

$$\tau = \frac{4L^{2}}{\pi^{2}\alpha}$$

For $L = 0.15$ m and a powder-cake diffusivity of about $1.3\times10^{-7}$ m²/s, $\tau$ is on the order of 19 hours. Active cooling, a shorter build height, and boundary conditions that differ from the idealization all change the real value, so this is an order-of-magnitude estimate [Inference].

#### Why Cooling Rate Matters

| Cooling approach | Effect |
| --- | --- |
| Slow, uniform cooling inside the powder cake | Parts crystallize uniformly, residual stress and warpage are lower, and the cake protects thin features |
| Rapid cooling or early removal from the powder | Faster crystallization on the outside, more residual stress, and a risk of warpage and surface oxidation while hot |
| Rapid quench of a single region | Low crystallinity at the surface, with property gradients between surface and core |

Crystallinity influences stiffness, strength, density, and dimensional stability. Higher-temperature materials such as PEEK are especially sensitive, and **post-build annealing** (holding below the melting point for a defined period) can raise crystallinity and relieve stress. Annealing schedules are material and geometry specific [Unverified].

#### Packing Density and Thermal Mass

Dense nesting provides more thermal mass, which stabilizes temperature but lengthens cooling. Sparse builds cool faster but expose the powder to many layers of heat for little part volume, and every layer carries a recoat and reheating cost. Build height, part spacing, and total fused area per layer all alter the thermal behavior of a build and should be kept consistent between a qualification build and production builds.

---

### Thermal Exposure and Powder Aging

Unfused powder spends the entire build near $T_{bed}$. This long thermal exposure slowly changes the polymer: polyamides post-condense (end groups continue reacting, raising molecular weight and melt viscosity), and most polymers oxidize. The result is rougher surfaces and lower elongation. The refresher on mechanism is that these reactions are thermally activated, so their rate follows an Arrhenius form:

$$\frac{r(T_2)}{r(T_1)} = \exp\left[\frac{E_a}{R}\left(\frac{1}{T_1}-\frac{1}{T_2}\right)\right]$$

where $E_a$ is an apparent activation energy, $R$ is the gas constant, and temperatures are absolute.

**Example**

Assume an apparent activation energy of 100 kJ/mol (illustrative, not a measured value for any grade). Raising the bed from 170 °C (443 K) to 175 °C (448 K) gives:

$$\frac{r(448\ \text{K})}{r(443\ \text{K})} = \exp\left[\frac{100000}{8.314}\left(\frac{1}{443}-\frac{1}{448}\right)\right] \approx 1.35$$

A 5 K increase accelerates the assumed aging reaction by roughly 35 %. A hotter bed therefore lowers the required laser energy and reduces curl, but it also ages the powder faster and increases caking, which is the core trade-off of choosing $T_{bed}$.

---

### Material-Specific Thermal Strategies

| Material | Thermal priorities | Typical measures |
| --- | --- | --- |
| PA12 | Forgiving window. Powder aging and yellowing from long exposure | Stable bed temperature, refresh strategy, avoid unnecessarily high bed temperature |
| PA11 | Slightly higher temperatures than PA12. High ductility depends on good coalescence | Confirm the machine's temperature capability, maintain surface temperature stability |
| TPU | Broad, gradual melting and a sticky powder. Moisture sensitive | Tight temperature control, dry powder, careful lattice and wall design, gentle depowdering |
| PP | Narrow practical window and large crystallization shrinkage | High thermal uniformity, orientation to limit flat areas, sometimes nucleated or modified grades |
| PEEK | Very high bed temperature, strong thermal gradients, oxidation risk, slow controlled cooling | High-temperature machine with heated chamber and recoater, conservative powder reuse, annealing |

---

### Process Monitoring and Optimization

#### Monitoring Approaches

- **Layer-wise thermal imaging** detects cold or hot regions, recoater problems, and drift between builds.
- **Heater duty logging** shows when heat losses change, for example through insulation wear or chamber leaks.
- **Test geometries** such as flat plates at the corners and center of the bed show thermal non-uniformity as warpage.
- **Witness specimens** (tensile, density) connect thermal conditions to measured properties.

#### Simulation

Finite element or finite volume models solving the transient heat equation (with enthalpy and crystallization terms) can predict temperature fields, residual stress, and warpage, and support nesting and orientation decisions. Accuracy depends on measured temperature-dependent thermal properties and on calibration against thermal camera data [Inference].

#### Tuning Workflow

```mermaid
flowchart TD
    A[Measure DSC: Tm onset, Tc onset, window] --> B[Set initial bed temperature a few K below Tm onset]
    B --> C[Run thermal test build with plates in corners and center]
    C --> D{Defects observed?}
    D -- Curl or warpage --> E[Raise bed or chamber temperature, improve edge heating, review orientation]
    D -- Caking or growth --> F[Lower bed temperature, reduce energy, shorten build time]
    D -- Poor coalescence --> G[Check powder age, moisture, energy density]
    D -- None --> H[Measure density, tensile, dimensions]
    E --> C
    F --> C
    G --> C
    H --> I{Meets specification?}
    I -- No --> C
    I -- Yes --> J[Lock parameters and add monitoring]
```

#### Design for Thermal Management

- Avoid large, thin, flat sections lying in the XY plane, or orient them at an angle.
- Keep wall thickness reasonably uniform to reduce differential cooling.
- Place parts away from the coldest bed zones identified by a thermal map, and keep spacing consistent between builds.
- Balance the cross-section per layer to avoid very short and very long layer times within one build where possible.
- For agent-based processes, account for local heat input and thermal bleed when placing parts close together.

---

### Example

A short Python script to evaluate bed margins inside the window, the theoretical minimum fusing energy, the applied energy density, and the cake cooling time constant:

```python
import math

def sintering_window(tm_onset_c, tc_onset_c):
    """Window width in degrees C from DSC onset temperatures."""
    return tm_onset_c - tc_onset_c

def bed_margins(t_bed_c, tm_onset_c, tc_onset_c):
    """Distance below melting onset and above crystallization onset."""
    return tm_onset_c - t_bed_c, t_bed_c - tc_onset_c

def min_energy_density(rho_bulk_g_cm3, cp_j_gk, t_bed_c, t_target_c, dh_j_g):
    """Theoretical minimum fusing energy per bed volume in J/mm^3."""
    j_per_g = cp_j_gk * (t_target_c - t_bed_c) + dh_j_g
    return j_per_g * rho_bulk_g_cm3 / 1000.0   # J/cm^3 -> J/mm^3

def applied_energy_density(p_w, v_mm_s, h_mm, t_mm):
    """Volumetric energy density P/(v*h*t) in J/mm^3."""
    return p_w / (v_mm_s * h_mm * t_mm)

def slab_time_constant_h(half_thickness_m, k, rho, cp):
    """Slowest-mode cooling time constant of a slab, in hours."""
    alpha = k / (rho * cp)
    return 4 * half_thickness_m**2 / (math.pi**2 * alpha) / 3600.0

# Illustrative inputs (not a validated parameter set)
tm_on, tc_on, t_bed = 175, 150, 170
window = sintering_window(tm_on, tc_on)
below_tm, above_tc = bed_margins(t_bed, tm_on, tc_on)
q_min = min_energy_density(rho_bulk_g_cm3=0.45, cp_j_gk=2.5,
                           t_bed_c=t_bed, t_target_c=190, dh_j_g=105)
e_v = applied_energy_density(p_w=30, v_mm_s=5000, h_mm=0.3, t_mm=0.1)
tau_h = slab_time_constant_h(half_thickness_m=0.15, k=0.15, rho=450, cp=2500)

print(f"Sintering window: {window} C")
print(f"Margin below melt onset: {below_tm} C")
print(f"Margin above crystallization onset: {above_tc} C")
print(f"Theoretical minimum energy density: {q_min:.3f} J/mm^3")
print(f"Applied energy density: {e_v:.3f} J/mm^3")
print(f"Theoretical share of applied energy: {q_min / e_v:.2f}")
print(f"Slowest-mode cooling time constant: {tau_h:.1f} h")
```

**Output**

```text
Sintering window: 25 C
Margin below melt onset: 5 C
Margin above crystallization onset: 20 C
Theoretical minimum energy density: 0.070 J/mm^3
Applied energy density: 0.200 J/mm^3
Theoretical share of applied energy: 0.35
Slowest-mode cooling time constant: 19.0 h
```

In this illustration the bed sits 5 °C below the melting onset and 20 °C above the crystallization onset. About a third of the applied energy equals the theoretical minimum, and the remainder stands for absorptance, reflection, and conduction losses together with the extra heating needed for coalescence. The cooling time constant shows why large powder cakes cool over many hours. All inputs are illustrative.

---

### Troubleshooting Summary

| Observation | Possible thermal cause | Typical response |
| --- | --- | --- |
| Parts curl at the bed edges only | Cold edge zones, uneven heater power | Re-balance heater zones, move parts inward, check chamber insulation |
| Warpage rises on larger builds | Longer layer times, stronger gradients | Raise bed temperature slightly within the window, reduce flat cross-sections, slow cool-down |
| Cake is hard to break up | Bed temperature too high or exposure too long | Lower bed temperature, shorten build, review powder aging |
| Surface roughness increases over time | Powder aging and viscosity rise, or insufficient energy | Refresh powder, verify temperature stability, adjust energy modestly |
| Dimensions differ between builds | Different thermal mass, layout, or cooling | Standardize nesting density and cool-down, recalibrate scaling factors |
| Surface hot spots on the thermal camera | Heat accumulation in short layers | Alter layout to add cross-section per layer, adjust exposure timing |
| Excess yellowing or darkening | Long hot exposure, oxygen, or agent residue | Shorten thermal exposure, review atmosphere, raise refresh ratio |

---

### Safety Notes

- The heated chamber, powder bed, and build unit remain hot for many hours, so allow adequate cool-down and use thermal protection.
- Fine polymer powders are combustible dusts. Follow applicable standards (for example NFPA 652 and NFPA 660 in the United States or ATEX in the European Union) and the manufacturer's guidance.
- High-temperature systems such as those used for PEEK have much higher surface temperatures and need additional thermal safety measures.
- Opening a hot chamber to air can oxidize hot powder and parts, so follow the machine's cool-down procedure.

**Conclusion**

The sintering window, the gap between the melting onset and the crystallization onset of a semi-crystalline polymer, determines where a powder bed can be operated. The bed temperature should sit a few kelvin below the melting onset, high enough to keep fused layers from crystallizing mid-build and to reduce the laser or lamp energy required, but low enough to avoid caking, growth, and rapid powder aging. Thermal management extends this single setpoint into a system problem: uniform multi-zone heating, stable feed and surface temperatures, appropriate layer timing, controlled cooling, and monitoring with thermal imaging and test builds. DSC data give the starting point, but the validated bed temperature and cooling schedule for a given machine, powder lot, and geometry are the authoritative values.

**Related Topics**

- Differential Scanning Calorimetry methods and interpretation for polymer powders
- Crystallization kinetics, Avrami analysis, and fast-scanning calorimetry
- Powder aging, refresh rates, and reuse strategies
- Selective Laser Sintering versus Multi Jet Fusion thermal control
- Thermal imaging and closed-loop control in polymer PBF
- Transient thermal and residual stress simulation of PBF builds
- Warpage compensation, orientation, and nesting strategies
- Post-build annealing and crystallinity control
- High-temperature PBF systems and PAEK family materials
- Volumetric energy density, scan strategy, and laser parameter optimization