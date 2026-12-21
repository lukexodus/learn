## Plasma Arc and Gas Tungsten Arc Deposition


### Overview

**Directed Energy Deposition (DED)** builds metal parts by feeding material (wire or powder) into a melt pool created by a focused energy source that moves along a toolpath. Arc-based DED uses an electric arc as the energy source. Two non-consumable-electrode arc processes dominate this family:

- **Gas Tungsten Arc (GTA) deposition**: a free-burning arc between a non-consumable tungsten electrode and the workpiece, with filler added separately. It is the additive form of gas tungsten arc welding (GTAW/TIG).
- **Plasma Arc (PA) deposition**: a constricted arc, forced through a water-cooled copper nozzle, between a tungsten electrode and the workpiece. It is the additive form of plasma arc welding (PAW), and the powder-fed variant is called plasma transferred arc (PTA).

When the feedstock is wire, these processes are grouped under **Wire Arc Additive Manufacturing (WAAM)**: wire is melted by an arc and deposited bead-on-bead and layer-on-layer. Because the electrode is non-consumable, the heat source (current, voltage) and the material feed (wire feed speed, powder feed rate) are decoupled. This is the main difference from consumable-electrode gas metal arc deposition, where wire feed speed and current are coupled.

**Key Points**

- Heat input and deposition rate can be tuned independently, which gives a stable, spatter-free process with good bead control.
- GTA deposition gives high-quality, low-spatter deposits at modest deposition rates, typically about 0.5 to 2 kg/h.
- Plasma arc deposition gives a stiffer, more energy-dense arc, better tolerance to standoff variation, and often higher deposition rates than GTA, at the cost of a more complex torch and consumables.
- Both processes need inert shielding (argon or argon-helium) and, for reactive metals such as titanium, extended shielding or an inert chamber.
- Typical applications are large, near-net-shape components in titanium, nickel alloys, steels, and aluminum, plus hardfacing and cladding.

### Process Fundamentals

#### Arc physics and energy transfer

In both processes, an electric arc is a plasma column sustained between the electrode and the workpiece. With the electrode as cathode (DC electrode negative, DCEN), most of the heat appears at the anode, which is the workpiece, so the melt pool receives most of the energy.

The net heat delivered to the workpiece per unit travel length is the **heat input**:

$$Q = \frac{\eta V I}{v_t}$$

where $Q$ is heat input (J/mm), $\eta$ is arc thermal efficiency (dimensionless), $V$ is arc voltage (V), $I$ is welding current (A), and $v_t$ is torch travel speed (mm/s).

Reported arc efficiencies vary with gas, electrode geometry, and measurement method. Commonly cited ranges are about 0.6 to 0.8 for GTAW and somewhat lower, about 0.5 to 0.7, for constricted plasma arcs, because the nozzle absorbs part of the energy. [Inference: exact values depend on equipment and calorimetry method, so treat these as indicative.]

#### Material deposition rate

For wire feedstock with diameter $d_w$ and wire feed speed $v_{wf}$:

$$\dot{V}_w = \frac{\pi d_w^2}{4}\, v_{wf}, \qquad \dot{m} = \rho\, \dot{V}_w\, \eta_d$$

where $\dot{V}_w$ is volumetric deposition rate (mm³/s), $\rho$ is alloy density, and $\eta_d$ is deposition efficiency. Deposition efficiency is close to 1 for wire processes, since there is essentially no overspray. For powder PTA it is lower, as some powder is not captured by the pool.

#### Bead geometry relationships

The cross-sectional area of a single bead is approximately:

$$A_b = \frac{\dot{V}_w\, \eta_d}{v_t}$$

A common simplification models the bead profile as a parabola of width $w$ and height $h$:

$$A_b \approx \frac{2}{3}\, w\, h \quad\Rightarrow\quad h \approx \frac{3 A_b}{2 w}$$

The parabolic profile is also used in overlapping-bead path planning. In the tangent overlapping model, the center-to-center bead spacing for multi-bead layers is commonly reported as about $0.738\,w$, so that valleys between beads fill to the same height as the bead crowns. [Inference: this ratio is model-derived and should be validated experimentally for each alloy and process window.]

#### Thermal behavior

The classical Rosenthal solution for a moving point source on a semi-infinite body gives the quasi-steady temperature field:

$$T - T_0 = \frac{\eta P}{2\pi k R}\exp\left(-\frac{v\,(R+\xi)}{2\alpha}\right)$$

where $P = VI$ is arc power, $k$ is thermal conductivity, $\alpha$ is thermal diffusivity, $R$ is the distance from the source, $\xi$ is the coordinate along the travel direction, and $v$ is travel speed. It over-predicts peak temperatures near the pool and neglects heat accumulation in thin walls, but it is useful for estimating how cooling rate scales with heat input and travel speed.

In a thin-wall build, heat accumulates layer by layer. Pool size, layer height, and cooling rate drift unless interpass temperature or dwell time is controlled.

#### Arc voltage and arc length

At fixed current and shielding gas, arc voltage rises approximately linearly with arc length:

$$V \approx V_{0} + E_c\, L_a$$

where $V_0$ lumps the near-electrode voltage drops, $E_c$ is the arc column electric field, and $L_a$ is arc length. Arc voltage control (AVC) uses this relationship to hold torch height constant as layers build up, which is essential for GTA deposition because the arc is sensitive to length.

### Torch Configurations

The schematic below compares the two torch types.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 370" role="img" font-family="sans-serif">
<title>GTA and Plasma Arc Deposition Torch Comparison (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">GTA vs Plasma Arc Deposition Torches (svg_diagram)</text>

<path d="M140 60 L140 160 L160 175 L220 175 L240 160 L240 60 Z" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="190" y1="50" x2="190" y2="186" stroke="currentColor" stroke-width="5" />
<path d="M190 186 L165 252 L215 252 Z" fill="orange" fill-opacity="0.45" stroke="orange" stroke-width="1" />
<ellipse cx="190" cy="258" rx="38" ry="10" fill="red" fill-opacity="0.35" stroke="currentColor" />
<rect x="80" y="262" width="220" height="38" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="295" y1="200" x2="205" y2="252" stroke="currentColor" stroke-width="3" />
<text x="190" y="42" text-anchor="middle" font-size="12" fill="currentColor">Tungsten electrode</text>
<text x="135" y="110" text-anchor="end" font-size="12" fill="currentColor">Gas cup</text>
<text x="150" y="225" text-anchor="end" font-size="12" fill="currentColor">Free-burning arc</text>
<text x="300" y="196" font-size="12" fill="currentColor">Filler wire</text>
<text x="190" y="286" text-anchor="middle" font-size="12" fill="currentColor">Substrate / previous layers</text>
<text x="190" y="330" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">GTA: broad arc cone</text>

<path d="M500 60 L500 175 L525 195 M640 60 L640 175 L615 195" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M520 60 L520 130 L550 172 L550 180 L590 180 L590 172 L620 130 L620 60 Z" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="570" y1="50" x2="570" y2="140" stroke="currentColor" stroke-width="5" />
<path d="M562 180 L578 180 L576 252 L564 252 Z" fill="orange" fill-opacity="0.5" stroke="orange" stroke-width="1" />
<ellipse cx="570" cy="258" rx="24" ry="10" fill="red" fill-opacity="0.35" stroke="currentColor" />
<rect x="460" y="262" width="220" height="38" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="665" y1="205" x2="582" y2="252" stroke="currentColor" stroke-width="3" />
<text x="570" y="42" text-anchor="middle" font-size="12" fill="currentColor">Tungsten electrode (recessed)</text>
<text x="495" y="110" text-anchor="end" font-size="12" fill="currentColor">Shield gas cup</text>
<text x="570" y="160" text-anchor="middle" font-size="11" fill="currentColor">Constricting nozzle</text>
<text x="552" y="225" text-anchor="end" font-size="12" fill="currentColor">Constricted arc</text>
<text x="670" y="200" font-size="12" fill="currentColor">Filler wire</text>
<text x="570" y="286" text-anchor="middle" font-size="12" fill="currentColor">Substrate / previous layers</text>
<text x="570" y="330" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">PA: narrow, stiff arc column</text>
</svg>

#### GTA torch

- **Electrode**: non-consumable tungsten with oxide additives. Lanthanated and ceriated electrodes are common modern choices, and thoriated electrodes are increasingly avoided because of radioactivity. The tip is ground to a defined included angle, which affects arc constriction and penetration.
- **Polarity**: DCEN for steels, nickel alloys, and titanium. AC, or adjustable-balance AC, for aluminum and magnesium, where the electrode-positive half-cycle cleans the oxide film.
- **Shielding**: argon, or argon-helium blends. Helium raises arc voltage and heat input and widens the pool. Small hydrogen additions are used for some austenitic stainless steels but are unsuitable for titanium and many ferritic or high-strength steels because of hydrogen-related defects.
- **Wire feeding**: cold wire (fed at ambient temperature) or **hot wire**, where the wire is resistively preheated by a separate power source to increase deposition rate without increasing arc heat input.

#### Plasma arc torch

- **Constricting nozzle**: a water-cooled copper orifice squeezes the arc, raising current density, arc temperature, and energy density.
- **Two gas streams**: an inner **orifice (plasma) gas**, usually argon, forms the plasma, and an outer **shielding gas** protects the pool.
- **Pilot arc**: a low-current arc between the electrode and the nozzle ionizes the gas and permits reliable arc ignition before the main (transferred) arc is established to the workpiece.
- **Transferred vs non-transferred**: in a transferred arc, the workpiece is part of the circuit and receives most of the heat, as in WAAM wire deposition. In a non-transferred arc, the arc stays between the electrode and the nozzle, and the plasma jet delivers heat, which is used in some thermal spraying and cladding contexts.
- **Operating modes**: for additive work the torch is normally run in *melt-in* mode, with a modest orifice gas flow and a stable shallow pool. High-flow keyhole mode is generally for full-penetration welding rather than deposition.
- **Standoff**: the plasma arc is stiffer and less sensitive to standoff changes than the GTA arc, so it tolerates torch-to-work distance variation better. This is useful when the layer height drifts.

#### Plasma transferred arc (PTA) powder deposition

PTA uses a plasma arc to melt a pool on the substrate while powder is carried by an inert gas stream through ports in the torch into the pool. It is widely used for hardfacing and cladding with nickel-based, cobalt-based (Stellite-type), iron-based, and carbide-reinforced powders, and has also been used for bulk buildup.

### Feedstock Delivery

| Approach | Description | Notes |
| --- | --- | --- |
| Lateral wire feed | Wire enters the pool from the side, at a fixed angle | Most common. The wire direction relative to travel changes on curved paths, so the torch or wire feeder must rotate, or the feed direction must be handled in the path planning |
| Front or back feed | Wire is fed ahead of or behind the arc along travel | Front feeding generally gives a smoother wetting and more stable bead than back feeding |
| Hot wire | Wire preheated by a dedicated current source | Raises deposition rate without raising arc heat input. The wire current must be controlled to avoid wire arcing or stubbing |
| Dual wire | Two wires fed into one pool | Enables in-situ alloying (for example titanium-aluminum intermetallics) and compositional grading |
| Powder (PTA) | Powder through torch ports | Good for cladding and graded compositions, with deposition efficiency below that of wire |

### Process Parameters

The ranges below are indicative values reported in the literature and used in practice. They vary widely with alloy, wire diameter, equipment, and wall geometry, so treat them as starting points for process development. [Unverified: exact windows are application-specific.]

| Parameter | GTA wire deposition | Plasma arc wire deposition |
| --- | --- | --- |
| Current | ~100 to 250 A | ~80 to 300 A |
| Arc voltage | ~10 to 16 V | ~18 to 30 V |
| Travel speed | ~2 to 8 mm/s | ~2 to 10 mm/s |
| Wire diameter | ~0.8 to 1.6 mm | ~1.0 to 1.6 mm |
| Wire feed speed | ~0.5 to 3 m/min | ~1 to 4 m/min |
| Shielding gas | Ar or Ar-He, ~10 to 25 L/min | Ar, ~10 to 20 L/min |
| Orifice gas | n/a | Ar, ~0.5 to 3 L/min |
| Typical deposition rate | ~0.5 to 2 kg/h | ~1 to 4 kg/h |

**Interaction of parameters**

- Increasing wire feed speed at fixed travel speed increases bead area (and layer height).
- Increasing current at fixed wire feed speed widens the pool and flattens the bead.
- Increasing travel speed narrows and lowers the bead, and at extreme speeds causes humping or discontinuous beads.
- Pulsed current is often used to control heat accumulation and refine the microstructure. Low-frequency pulsing (about 0.5 to 10 Hz) modulates heat input, and high-frequency pulsing makes the arc stiffer and narrower.

### Materials

| Alloy family | Examples | Notes |
| --- | --- | --- |
| Titanium alloys | Ti-6Al-4V, CP-Ti | The dominant GTA/PA WAAM material. Needs oxygen-free shielding, with trailing shields or an inert chamber, because the metal is reactive at elevated temperature |
| Nickel superalloys | Inconel 625, 718 | Susceptible to solidification and liquation cracking and to segregation (for example Laves phase in 718) |
| Steels | Austenitic and duplex stainless, low-alloy, tool steels | Austenitic steels are relatively forgiving. High-strength steels need thermal control to avoid brittle microstructures |
| Aluminum alloys | 2319, 4043, 5356 | AC or variable-polarity operation is used for oxide cleaning. Hydrogen porosity is the main defect, so clean wire and dry gas are critical |
| Refractory and intermetallic | Niobium, Ti-Al intermetallics | Often processed via dual-wire in-situ alloying or in inert chambers |
| Hardfacing | Stellite-type, Ni-WC composites | Usually PTA powder |

### Microstructure and Properties

**Key Points**

- **Columnar grains**: heat flows mainly toward the substrate, so grains grow epitaxially across layers along the build direction. In Ti-6Al-4V, this produces large columnar prior-β grains that can span many layers.
- **Anisotropy**: mechanical properties (strength, ductility, fatigue) often differ between build and travel directions as a result of columnar grains and layer interfaces.
- **Banding**: repeated reheating produces layered microstructural bands, with the coarse or fine features set by interpass temperature and heat input.
- **Residual stress and distortion**: repeated thermal cycles produce significant tensile stresses near the substrate and build interfaces, and distortion after the part is released from its fixture.
- **Refinement strategies**: pulsed arcs, interlayer cold rolling or peening, ultrasonic vibration, controlled interpass temperature, and alloy design. The effectiveness of each is alloy- and geometry-dependent.
- **Post-processing**: stress-relief heat treatment, solution and aging for precipitation-hardened alloys, hot isostatic pressing (HIP) to close internal porosity, and machining of surfaces.

### Defects and Mitigation

| Defect | Cause | Mitigation |
| --- | --- | --- |
| Porosity | Contaminated wire (oil, moisture, oxide), poor shielding, hydrogen in aluminum | Clean and dry wire, verify gas purity and flow, control atmosphere, store wire properly |
| Lack of fusion | Low heat input, excessive travel speed, poor overlap | Raise current or lower speed, adjust bead spacing |
| Hot cracking | Solidification and liquation in susceptible nickel and aluminum alloys | Optimize composition and heat input, control restraint |
| Tungsten inclusions | Electrode touching the pool or wire, overloaded electrode | Maintain torch height, size the electrode properly, use AVC |
| Oxidation and discoloration | Inadequate inert shielding, especially for titanium | Trailing shield, backing gas, inert chamber, and cool-down under shield |
| Humping and undercut | Excessive travel speed or current | Reduce speed, adjust wire feed and torch angle |
| Stubbing or wire instability | Wire feed misalignment, hot-wire arcing | Align wire to the pool leading edge, tune the hot-wire current |
| Arc start and stop defects | Unstable arc at start and crater at end | Use ramp-up and ramp-down, stagger start and stop positions between layers |
| Heat accumulation | Short interpass dwell in thin walls | Interpass temperature limits, active cooling, dwell times |
| Surface waviness | Layer-on-layer bead profile | Allow machining stock, optimize bead spacing |

For titanium, surface color serves as an informal oxidation indicator: bright silver or light straw indicates good shielding, while blue or gray-white deposits indicate contamination and likely loss of ductility. [Inference: acceptance criteria should follow the applicable specification, not color alone.]

### Process Planning and Control

#### Workflow

```mermaid
flowchart TD
    A[CAD model] --> B[Slicing into layers]
    B --> C[Toolpath planning<br/>contours, infill, bead spacing]
    C --> D[Parameter selection<br/>current, wire feed, travel speed]
    D --> E[Deposition with<br/>torch, wire feeder, robot or gantry]
    E --> F{In-process monitoring}
    F -->|Height deviation| G[Adjust travel speed<br/>or wire feed]
    G --> E
    F -->|Interpass temp too high| H[Dwell or active cooling]
    H --> E
    F -->|Layer OK| I[Next layer]
    I --> E
    E --> J[Stress relief / HIP / heat treatment]
    J --> K[Machining and inspection]
```

#### Path planning considerations

- **Slicing**: layers are typically slightly thicker than conventional AM layers, often 1 to 3 mm, because bead height is set by arc energy and feed rate.
- **Bead overlap**: for wide walls and solid volumes, use a validated overlap model, and offset or space beads accordingly.
- **Start/stop strategy**: avoid starting and stopping at the same location in every layer, since this accumulates height errors.
- **Torch orientation**: for lateral wire feeding, orientation of the wire relative to travel direction affects bead consistency.
- **Corners and thin walls**: speed and heat adjustments are often needed at corners, since heat concentrates and the bead geometry changes.

#### Closed-loop layer height control

Since $h \propto \dot{V}_w / (w\, v_t)$, a simple proportional correction for a measured layer height $h_k$ against a target $h^*$ is:

$$v_{t,k+1} = v_{t,k}\,\frac{h_k}{h^*}$$

If the measured layer is too tall, speed increases, and if it is too short, speed decreases. This ignores changes in bead width, so practical systems also adjust wire feed speed or current, and use limits to avoid leaving the stable process window.

#### Sensing

- **Arc voltage** for torch height (AVC).
- **Infrared pyrometers and thermal cameras** for interpass temperature and pool size.
- **Laser line scanners** for bead profile and layer height.
- **Vision cameras with arc filters** for pool and wire position.
- **Current, voltage, and wire feed logging** for process signature and quality records.

### Equipment Architecture

| Subsystem | Role |
| --- | --- |
| Power source | Inverter-based DC/AC, with pulse and, for aluminum, adjustable-polarity waveforms. For plasma, a plasma console providing pilot arc and gas control |
| Torch | Water-cooled GTA or plasma torch, with a nozzle and electrode assembly |
| Wire feeder (and hot-wire supply) | Precise, controlled wire feed with consistent tension and alignment |
| Motion system | Six-axis robot, often with a two-axis positioner, or a gantry or CNC |
| Gas system | Regulated argon (and helium) with flow control, and orifice gas for plasma |
| Cooling | Water chiller for torch and nozzle |
| Shielding enclosure | Trailing shield, local shield, or an inert-gas chamber for reactive alloys |
| Sensing and control | Thermal, optical, and electrical sensing integrated with the process controller |
| Fixturing and substrate | Rigid clamping and a baseplate that matches the build alloy |

### Comparison with Other Directed Energy Deposition Processes

| Aspect | GTA | Plasma arc | Gas metal arc | Laser DED | Electron beam DED |
| --- | --- | --- | --- | --- | --- |
| Energy density | Lower | Medium | Medium | High | High |
| Deposition rate | Low to medium | Medium to high | High | Low to medium | Medium to high |
| Spatter | Very low | Very low | Higher, process-dependent | Very low | Very low |
| Feed/heat decoupling | Yes | Yes | No (consumable electrode) | Yes | Yes |
| Standoff tolerance | Low | Higher | Medium | Depends on optics | Depends on setup |
| Atmosphere | Inert gas | Inert gas | Inert gas | Inert gas or chamber | Vacuum |
| Surface finish and accuracy | Moderate | Moderate | Rougher | Best of the group | Moderate |
| Equipment cost | Low | Low to medium | Low | High | High |

### Quality, Standards, and Safety

- **Standards**: terminology and categorization follow ISO/ASTM 52900, where these processes fall under Directed Energy Deposition. Fabrication and qualification references include AWS D20.1/D20.1M and classification-society guidance such as DNV-ST-B203. [Unverified: check the currently published editions and any applicable industry-specific requirements.]
- **Non-destructive testing**: radiography, ultrasonic testing, computed tomography, and surface inspection, selected to suit geometry and alloy.
- **Process qualification**: record the parameter set, wire lot and chemistry, gas purity, and interpass temperatures, and qualify with test coupons.
- **Safety**: arc UV and visible radiation (use appropriate lens shades and shielding), fumes and ozone (local extraction), hot surfaces, high-frequency start (electrical and EMI hazards), compressed gas handling, and oxygen displacement risk in inert chambers.

### Example

**Example**: GTA wire deposition of a titanium alloy thin wall, with parameters computed from the relationships above.

Assumptions: $I = 150$ A, $V = 12$ V, $\eta = 0.7$, $v_t = 3$ mm/s, wire diameter $d_w = 1.2$ mm, wire feed speed $v_{wf} = 1.5$ m/min (25 mm/s), Ti-6Al-4V density about $4.43\times10^{-3}$ g/mm³, $\eta_d \approx 1$, and target bead width $w = 6$ mm.

```python
import math

# Process inputs
I, V, eta = 150.0, 12.0, 0.7          # A, V, arc efficiency
v_t = 3.0                              # travel speed, mm/s
d_w = 1.2                              # wire diameter, mm
v_wf = 25.0                            # wire feed speed, mm/s (1.5 m/min)
rho = 4.43e-3                          # g/mm^3
eta_d = 1.0                            # deposition efficiency
w = 6.0                                # target bead width, mm

# Heat input (J/mm)
Q = eta * V * I / v_t

# Volumetric and mass deposition rate
V_dot = math.pi * d_w**2 / 4 * v_wf * eta_d   # mm^3/s
m_dot_kg_h = rho * V_dot * 3600 / 1000        # kg/h

# Bead area and parabolic-profile height
A_b = V_dot / v_t                              # mm^2
h = 3 * A_b / (2 * w)                          # mm

# Overlap spacing from the tangent overlapping model
spacing = 0.738 * w

print(f"Heat input:       {Q:.0f} J/mm")
print(f"Deposition rate:  {m_dot_kg_h:.2f} kg/h")
print(f"Bead area:        {A_b:.2f} mm^2")
print(f"Layer height:     {h:.2f} mm")
print(f"Bead spacing:     {spacing:.2f} mm")
```

**Output**



```
Heat input:       420 J/mm
Deposition rate:  0.45 kg/h
Bead area:        9.42 mm^2
Layer height:     2.36 mm
Bead spacing:     4.43 mm
```

The result is a modest deposition rate, typical of GTA deposition of titanium, and a layer height of about 2.4 mm for a 6 mm wide wall. If the measured layer height in a trial comes out 10% too low, the proportional correction above suggests reducing travel speed by about the same fraction, then rechecking bead width and pool stability. Actual bead geometry depends on wetting, gas, and thermal state, and will differ from this idealized model.

**Conclusion**

Gas tungsten arc and plasma arc deposition are mature, low-cost, spatter-free routes for building large near-net-shape metal parts. The GTA process offers precise, decoupled control of heat and feed at moderate deposition rates, while the plasma arc offers a stiffer, more energy-dense arc with better standoff tolerance and typically higher productivity. Successful use depends on shielding quality, thermal management (interpass temperature and heat accumulation), validated bead-overlap and path planning, and closed-loop control of layer height.

**Related Topics**

- Wire Arc Additive Manufacturing (WAAM) with consumable-electrode arc processes
- Hot-wire and dual-wire feeding strategies
- Variable polarity plasma arc for aluminum
- Powder-fed plasma transferred arc cladding and hardfacing
- Laser and electron beam directed energy deposition
- Interpass temperature control and thermal modeling
- Residual stress management and interlayer rolling
- Toolpath planning and bead overlap modeling
- In-process monitoring and closed-loop control
- Post-processing: heat treatment, HIP, and machining