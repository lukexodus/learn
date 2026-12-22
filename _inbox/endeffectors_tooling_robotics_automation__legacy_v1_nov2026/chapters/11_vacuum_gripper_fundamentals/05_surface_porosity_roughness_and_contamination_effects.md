## Surface Porosity, Roughness, and Contamination Effects

### Overview

A vacuum cup holds a load only while its lip forms a seal and the vacuum source can keep the cavity at the design vacuum level. Real workpiece surfaces threaten both conditions:

- **Porosity** lets air flow *through* the material into the cup cavity.
- **Roughness** lets air flow *under* the lip through micro-channels.
- **Contamination** opens gaps with particles, lowers friction with films, and fouls the vacuum circuit.

Each effect reduces holding force by lowering the achievable vacuum level $\Delta P$, by lowering the friction coefficient $\mu$ that resists sliding, or by both.

**Key Points**

- Holding force is $F_{cup} = \eta\,\Delta P\,A$. Leakage lowers $\Delta P$ because the vacuum source must remove air as fast as it leaks in. A source that reaches deep vacuum on an airtight test plate may reach only a small fraction of that on a porous or rough load.
- Leakage through narrow channels grows with the **cube** of the gap height, so a modest increase in effective gap can multiply the leak rate several times.
- Friction ($\mu$) governs shear and lateral-acceleration capacity. Oil and moisture can reduce $\mu$ from about 0.5 to 0.1–0.3, which multiplies the required vacuum force for side-mounted or fast-moving loads by 2 to 5 times.
- Porous loads call for **high-flow, lower-vacuum** sources (blowers, high-flow ejectors, large pumps), larger cup area, foam or sealing-pad interfaces, and sometimes surface sealing.
- Rough or textured loads call for **soft, wide, structured, or foam lips**. Roughness average (Ra) alone is not a sufficient descriptor, because waviness, lay direction, steps, and seams often dominate.
- Contamination is also a *system* problem: dust and liquids degrade filters, valves, ejector nozzles, and cup elastomers, so leak rate and vacuum response drift over time.
- All coefficients and ranges below are design starting points. Real behavior varies with cup compound, surface lot, temperature, humidity, and wear, so validate with the actual parts.

### Conceptual View

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 270" width="800" height="270" role="img" font-family="sans-serif" font-size="11">
<title>Surface condition effects on vacuum cup sealing (svg_diagram)</title>
<text x="400" y="16" text-anchor="middle" font-weight="bold" font-size="13" fill="currentColor">Surface condition effects on cup sealing (svg_diagram)</text>

<text x="102" y="40" text-anchor="middle" font-weight="bold" fill="currentColor">1. Smooth, non-porous</text>

<line x1="102" y1="88" x2="102" y2="58" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />

<polygon points="62,70 142,70 162,125 42,125" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="20" y="125" width="164" height="45" fill="none" stroke="currentColor" stroke-width="2" />

<text x="102" y="152" text-anchor="middle" fill="currentColor">Workpiece</text>

<text x="102" y="195" text-anchor="middle" fill="currentColor">Seal holds, leak is about zero</text>

<text x="102" y="211" text-anchor="middle" fill="currentColor">Full ΔP is reachable</text>

<text x="297" y="40" text-anchor="middle" font-weight="bold" fill="currentColor">2. Rough surface</text>

<line x1="297" y1="88" x2="297" y2="58" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />

<polygon points="257,70 337,70 357,125 237,125" fill="none" stroke="currentColor" stroke-width="2" />

<path d="M215,125 L225,129 L235,123 L245,129 L255,123 L265,129 L275,123 L285,129 L295,123 L305,129 L315,123 L325,129 L335,123 L345,129 L355,123 L365,129 L379,125 L379,170 L215,170 Z" fill="none" stroke="currentColor" stroke-width="2" />

<line x1="222" y1="104" x2="246" y2="121" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />

<line x1="372" y1="104" x2="348" y2="121" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />

<text x="297" y="152" text-anchor="middle" fill="currentColor">Workpiece</text>

<text x="297" y="195" text-anchor="middle" fill="currentColor">Micro-channels under the lip</text>

<text x="297" y="211" text-anchor="middle" fill="currentColor">Leak grows with gap cubed</text>

<text x="492" y="40" text-anchor="middle" font-weight="bold" fill="currentColor">3. Porous material</text>

<line x1="492" y1="88" x2="492" y2="58" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />

<polygon points="452,70 532,70 552,125 432,125" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="410" y="125" width="164" height="45" fill="none" stroke="currentColor" stroke-width="2" />

<circle cx="425" cy="140" r="1.8" fill="currentColor" />

<circle cx="440" cy="158" r="1.8" fill="currentColor" />

<circle cx="455" cy="146" r="1.8" fill="currentColor" />

<circle cx="535" cy="148" r="1.8" fill="currentColor" />

<circle cx="552" cy="136" r="1.8" fill="currentColor" />

<circle cx="563" cy="156" r="1.8" fill="currentColor" />

<line x1="470" y1="168" x2="470" y2="132" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />

<line x1="492" y1="168" x2="492" y2="132" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />

<line x1="514" y1="168" x2="514" y2="132" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />

<text x="492" y="195" text-anchor="middle" fill="currentColor">Air flows through the material</text>

<text x="492" y="211" text-anchor="middle" fill="currentColor">Needs high flow, larger area</text>

<text x="687" y="40" text-anchor="middle" font-weight="bold" fill="currentColor">4. Contaminated</text>

<line x1="687" y1="88" x2="687" y2="58" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />

<polygon points="647,70 727,70 747,125 627,125" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="605" y="125" width="164" height="45" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="610" y="126" width="154" height="3" fill="currentColor" />

<circle cx="633" cy="121" r="4" fill="none" stroke="currentColor" stroke-width="1.5" />

<circle cx="741" cy="122" r="3" fill="none" stroke="currentColor" stroke-width="1.5" />

<line x1="612" y1="104" x2="630" y2="117" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />

<text x="687" y="152" text-anchor="middle" fill="currentColor">Oil film and particles</text>

<text x="687" y="195" text-anchor="middle" fill="currentColor">Particles open gaps</text>

<text x="687" y="211" text-anchor="middle" fill="currentColor">Film lowers friction μ</text>

<text x="400" y="248" text-anchor="middle" fill="currentColor">F_cup = η·ΔP·A holds only while the seal holds; shear capacity is limited by μ times the contact force</text>

</svg>

### Foundations: Holding Force, Friction, and Flow

The relationships below are the basis for every effect in this topic.

**Symbols**

| Symbol | Meaning | Unit |
| --- | --- | --- |
| $m$ | Load mass | kg |
| $g$ | Gravitational acceleration, 9.81 | m/s² |
| $a_v$, $a_h$ | Peak vertical and horizontal accelerations | m/s² |
| $\Delta P$ | Gauge vacuum differential, $P_{atm} - P_{cup}$ | Pa or kPa |
| $A$ | Effective sealed area of one cup, $\pi d^2/4$ | m² |
| $\eta$ | Derating factor for lip deformation and geometry | none |
| $\mu$ | Static friction coefficient between cup lip and load | none |
| $\mu_{air}$ | Dynamic viscosity of air, about $1.81\times10^{-5}\ \text{Pa·s}$ (not the friction coefficient) | Pa·s |
| $S$ | Safety factor | none |
| $Q_{free}$ | Free-air suction flow of the vacuum source at zero vacuum | L/min |
| $\Delta P_{max}$ | Maximum vacuum of the source at zero flow | kPa |
| $G$ | Leak conductance, free-air leak flow per unit vacuum | L/min per kPa |

**Holding force of one cup**

$$F_{cup} = \eta\,\Delta P\,A$$

**Required vacuum force for two common load cases.** For a horizontal suction surface (cups on top, load hanging in tension) with lateral acceleration:

$$F_{vac,req} = S\,m\left[(g + a_v) + \frac{a_h}{\mu}\right]$$

For a vertical suction surface (cups on a side face, load carried by friction):

$$F_{vac,req} = S\,\frac{m\,(g + a_v)}{\mu}$$

Friction enters both cases. In the vertical case the whole weight is divided by $\mu$, and in the horizontal case the lateral term is divided by $\mu$.

**Required vacuum level for $n$ cups**

$$\Delta P_{req} = \frac{F_{vac,req}}{n\,\eta\,A}$$

**Vacuum level actually reached.** The operating vacuum is where the source's flow capability equals the leak flow. Many sources have a roughly decreasing suction-flow curve versus vacuum, which can be approximated as linear:

$$Q_s(\Delta P) \approx Q_{free}\left(1 - \frac{\Delta P}{\Delta P_{max}}\right)$$

If leakage is approximately proportional to vacuum, $Q_L = G\,\Delta P$, then setting $Q_s = Q_L$ gives:

$$\Delta P_{op} = \frac{Q_{free}}{G + Q_{free}/\Delta P_{max}}$$

[Inference] Real ejector and pump curves are nonlinear and real leaks are not exactly linear in $\Delta P$, so this model illustrates trends and supports first-pass sizing. Use manufacturer flow-versus-vacuum curves and measured leakage for final design.

### Surface Porosity

#### Mechanism

A porous load, such as corrugated cardboard, uncoated paper, wood, particleboard, foam, fabric, sintered parts, or perforated sheet, lets atmospheric air pass through the material into the cup cavity. The cup cannot seal against it because the *load itself* is leaky. Leakage has three paths:

1. **Through-flow** across the thickness of the material directly under the cup.
2. **In-plane flow** beneath the lip, through the material's own structure (for example, along corrugation flutes or paper fibers) from the surrounding atmosphere.
3. **Seam, hole, and edge leakage** where the cup overlaps a joint, perforation, cut edge, or damaged region.

For slow viscous flow through a uniform porous medium, Darcy's law gives the through-flow:

$$Q = \frac{k\,A_p\,\Delta P}{\mu_{air}\,L}$$

where $k$ is the permeability (m²), $A_p$ is the porous area exposed within the cup, and $L$ is the flow path length (the material thickness). Leakage scales with exposed area, so larger cups on a porous load increase $G$ roughly in proportion to their area. [Inference] Real materials are anisotropic and non-uniform, and open-cell foams and coarse materials deviate from Darcy behavior at higher flow, so measure leakage rather than computing it.

#### Porosity Classes and Strategies

| Class | Typical examples | Behavior | Typical strategy |
| --- | --- | --- | --- |
| Non-porous, sealed | Glass, sheet metal, glossy plastic, coated board | Very low leakage | Standard flat cups, high-vacuum source |
| Lightly porous | Coated cardboard, laminated board, closed-skin wood composites | Moderate leakage, partly lip-dependent | Ejector with adequate flow, soft lips |
| Moderately porous | Uncoated carton, corrugated board, plywood, fabric | Significant through-flow | High-flow ejector or pump, foam or soft lips, larger cups |
| Highly porous | Open-cell foam, mesh, perforated or sintered parts, textile rolls | Leak can dominate | Blower or high-flow source, sealing foam pads, multi-zone gripper, surface sealing or masking |

#### Effect on Holding Force: Flow Balance

As derived in the foundations, increasing $G$ drives $\Delta P_{op}$ down quickly. With an ejector of $Q_{free} = 60\ \text{L/min}$ and $\Delta P_{max} = 85\ \text{kPa}$, and a 50 mm effective cup diameter with $\eta = 0.85$:

| Surface | $G$ (L/min per kPa) | $\Delta P_{op}$ (kPa) | Force per cup (N) | Fraction of non-porous case |
| --- | --- | --- | --- | --- |
| Non-porous | 0.05 | 79.4 | 132 | 100% |
| Lightly porous | 0.5 | 49.8 | 83 | 63% |
| Moderately porous | 2.0 | 22.2 | 37 | 28% |
| Highly porous | 5.0 | 10.5 | 17.6 | 13% |

Holding force falls far faster than intuition suggests, because the source flow capacity is already consumed by leakage. A load that is "obviously held" by a quick test on a non-porous plate may be held at only a small fraction of that force.

#### Vacuum Source Selection for Porous Loads

| Source type | Typical maximum vacuum | Typical flow capability | Suitability |
| --- | --- | --- | --- |
| Single-stage ejector | About −85 to −90 kPa | Low to moderate | Non-porous and lightly porous loads |
| Multi-stage or high-flow ejector | About −80 to −90 kPa | Moderate to high | Moderately porous loads |
| Rotary vane or claw pump | About −90 to −99 kPa | Moderate to high | Large-volume or continuous operation |
| Side-channel or regenerative blower | About −15 to −35 kPa | Very high (hundreds to thousands of L/min) | Highly porous loads such as cartons, panels, and textiles |

[Inference] These ranges are typical product-class values and vary by manufacturer and model, so check datasheet curves. Blowers deliver low vacuum, so the cup area must be larger to compensate: the required area is $A_{total} = F_{vac,req} / (\eta\,\Delta P_{op})$, and low $\Delta P$ means a large $A_{total}$.

#### Line Losses, Filtration, and Valves

- **Line and fitting resistance** matters when flow is high. The pressure drop along tubing and fittings means the vacuum at the cup is lower than at the source. Use short, large-bore lines and low-restriction fittings for high-flow applications.
- **Filtration** is essential because porous loads shed dust and fibers that are drawn into the system. Use an in-line filter near the cup or gripper and a service schedule.
- **Flow-limiting or self-closing valves** per cup keep uncovered cups from bleeding the whole manifold, which is critical for multi-zone grippers picking partial or varying layouts.
- **Check valves** in the vacuum line hold residual vacuum after supply loss, but a leaky load drains them quickly.

#### Air Consumption and Energy

Ejector air consumption is largely constant while the ejector runs. A load with high leakage forces continuous operation. Air-saving ejector modes, which cycle the ejector on and off based on vacuum level, depend on the system staying sealed, so on leaky loads they may cycle continuously, fail to turn off, or fail to hold the load between cycles.

#### Cup and Gripper Design for Porous Loads

- **Foam cups** and sponge-rubber pads deform to follow irregular surfaces and restrict flow through the interface. They need a vacuum source with a flow reserve.
- **Large-area vacuum plates or foam-covered grippers** spread the load across a large area at low vacuum, which suits cartons and panels.
- **Surface sealing** of the load (film, lamination, coating, or a sealing liner placed by a sacrificial layer) can cut leakage by an order of magnitude when it is acceptable for the product.
- **Masking** of known holes, perforations, or open zones prevents wasted flow.

### Surface Roughness

#### Roughness Descriptors

Surface texture is described by parameters such as Ra (arithmetic mean roughness), Rz (mean peak-to-valley height), and Rt (total height), defined in standards such as ISO 4287 and its successor ISO 21920-2. Practical vacuum gripping depends on several scales:

| Feature | Scale | Effect on sealing |
| --- | --- | --- |
| Roughness | Micrometers | Micro-channels under the lip (leak paths) |
| Waviness | Tenths of a millimeter to millimeters | Gaps over the width of the lip; needs cup compliance |
| Texture and embossing | Fractions of a millimeter to millimeters | Large leak channels; needs soft or foam lips |
| Steps, labels, seams | Tenths of a millimeter and larger | Sealing fails at the discontinuity |
| Lay direction | Orientation of machining marks | Leakage is higher along grooves that cross the lip |

#### Leakage Through Gaps

When a lip rests on a rough surface, residual gaps form between peaks. For viscous flow through a narrow parallel-plate channel of gap height $h$ and width $w$, the volumetric flow at the mean pressure is:

$$Q_{gap} = \frac{w\,h^{3}\,\Delta P}{12\,\mu_{air}\,L_s}$$

where $L_s$ is the seal path length (the lip contact width). Leakage depends on $h^3$: doubling the effective gap raises the leak by a factor of 8. Converting to free-air equivalent flow multiplies by $P_{mean}/P_{atm}$, which is about 0.70 for a 60 kPa vacuum. [Inference] The effective gap under a loaded lip is not a direct function of Ra. It depends on lip hardness, contact pressure, and surface peak distribution, so use this model for sensitivity analysis and not as a prediction.

#### Effect on Friction

- Roughness changes friction through both adhesion and deformation of the lip. Very smooth, clean surfaces give high adhesion with soft lips but are easily degraded by contamination.
- Moderate roughness can raise interlocking but reduce real contact area and lip sealing. [Inference] Friction versus roughness is not monotonic, so test the actual lip compound on the actual surface.
- **Lay direction** matters. Shear parallel to grooves can behave differently from shear across them.

#### Lip Selection by Surface Condition

| Surface condition | Examples | Lip and cup strategy |
| --- | --- | --- |
| Ra of about 1.6 µm or finer | Ground metal, glass, polished or smooth molded plastics, painted sheet | Standard flat cups; structured or ribbed lips for oily or high-shear cases |
| Ra of about 1.6 to 12.5 µm | Machined or rolled sheet, fine sanded wood, light texture | Soft lips (for example, 40 to 60 Shore A), double-lip or ribbed cups, verify leak rate |
| Ra above about 12.5 µm or visible texture | Castings, rough wood, embossed or grained surfaces, concrete | Foam or sponge-rubber cups, wide lips, higher-flow source |
| Wavy or sloped | Formed sheet, curved panels | Bellows cups or compliant cups, with attention to lateral stiffness |

[Inference] These Ra bands are heuristic starting points, not vendor-guaranteed limits. Waviness, steps, and contamination commonly override Ra.

#### Steps, Labels, Seams, and Embossing

A label edge, tape, weld seam, or emboss line under the lip creates a localized gap that the lip must bridge. Leakage again scales with the cube of the gap height, so even a 0.1 mm step can overwhelm a small ejector. Options include relocating cups to avoid features, using foam or very soft lips, increasing lip width, or using cups with a deep lip skirt.

#### Wear

Abrasive surfaces (castings, sand-blasted parts, glass-filled plastics, raw concrete, and burrs) wear the lip, round its edge, and gradually increase the leak gap. Selecting wear-resistant compounds such as polyurethane, shortening replacement intervals, and tracking leak trends are standard responses.

### Contamination

#### Types and Effects

| Contaminant | Typical sources | Primary effects |
| --- | --- | --- |
| Dry dust, powder, debris | Machining, cardboard, flour, talc, mold release powder | Particles under the lip create gaps; filters and ejectors clog |
| Oils and lubricants | Stamped sheet metal, coolant, rust-protective oil, mold release | Friction drops (often to about 0.1); lip swelling in incompatible compounds |
| Water, condensation, humidity | Washing, chilled or frozen products, wet environments | Friction drops (about 0.2 to 0.3); liquid can be drawn into the system |
| Adhesive, tape, labels, residue | Packaging, protective films | Gaps at edges; sticking; lip fouling |
| Plasticizers and migrating additives | Soft plastics and rubbers | Film formation; cup degradation |
| Silicone and other wetting-impairment substances | Silicone cups, lubricants | Transfer to product; paint defects in finishing lines |
| Static-attracted particles | Plastic films, polymers | Dust adhesion at the surface and cup |
| Metal chips, shavings, swarf | Machining | Gaps, lip cuts, and system damage |

#### Friction Reduction

The load cases in the foundations are inversely proportional to $\mu$ for shear-dominated loading. Typical design values:

| Condition | Typical design $\mu$ | Required force relative to dry (vertical case) |
| --- | --- | --- |
| Dry, clean | About 0.5 | 1× |
| Wet | About 0.2 to 0.3 | About 1.7× to 2.5× |
| Oily | About 0.1 | About 5× |

These are commonly used design starting values, not guaranteed properties. Actual friction depends on cup compound, wear state, surface finish, film thickness, and temperature, so test with the real contaminated parts.

#### Seal Impairment and Liquid Effects

- A particle larger than the micro-gaps in the lip contact holds the lip off the surface locally. Soft lips can encapsulate small particles, but large or sharp particles still create leak paths.
- A thin water or oil film can *improve* sealing by filling micro-channels, but it reduces friction and can be drawn into the system.
- Liquid ingestion can foul ejectors, flood filters, corrode components, and (in cold environments) freeze. A liquid separator or water trap and a sump or drain are standard protection.
- Wet or very smooth, clean glass-like surfaces can also cause **stiction**, where the load resists release even after vacuum is vented. A controlled blow-off pulse breaks the seal.

#### System Fouling

Dust and liquids accumulate in cups, tubing, filters, ejector nozzles, silencers, and valves. Effects include reduced flow capacity, slower vacuum build-up, higher blow-off pressure, sticking valves, and drifting sensor readings. The result is a gradual loss of margin that can appear as intermittent drops long before a hard failure.

#### Product Contamination and Material Compatibility

Cups can also *contaminate* the product. Marking, color transfer, and chemical residue are concerns in food, pharma, cleanroom, electronics, and painted-surface handling. Compounds vary in non-marking behavior, food-contact compliance, and silicone content.

| Compound | General tendencies |
| --- | --- |
| NBR (nitrile) | Good oil and fuel resistance, economical, general purpose; limited ozone and UV resistance; non-marking variants exist |
| Silicone | Soft, wide temperature range, non-marking options; low abrasion resistance; poor oil resistance; silicone transfer is unacceptable in many paint shops |
| Polyurethane | High wear and tear resistance, good oil resistance; can degrade by hydrolysis in hot, humid conditions |
| EPDM | Good water and steam resistance; poor resistance to mineral oils |
| FKM (fluoroelastomer) | High temperature and broad chemical resistance; stiffer and costlier |

These are general tendencies, so verify against the manufacturer's chemical resistance and compliance data for the exact compound and fluid.

### Combined Sizing Procedure

1. **Characterize the surface** by porosity (measured leak), roughness and waviness, features (labels, seams), and contamination (worst case).
2. **Choose lip and cup type** by the surface condition tables.
3. **Estimate or measure the leak conductance** $G$ for the cups and load.
4. **Solve the flow balance** for $\Delta P_{op}$ with the source's curve.
5. **Compute cup force** $F_{cup} = \eta\,\Delta P_{op}\,A$.
6. **Select the worst-case friction** $\mu$ and apply the load-case formulas with the safety factor $S$.
7. **Add the peel and moment checks** and verify vacuum build-up time.
8. **Validate** on worst-case parts, then set monitoring thresholds.

```mermaid
flowchart TD
    A["Characterize surface: porosity, Ra/Rz, waviness, contamination"] --> B{"Air passes through the material?"}
    B -- "Yes" --> C["Measure leak conductance G; choose high-flow source, foam cups, sealing or lining"]
    B -- "No" --> D{"Rough, textured, or stepped?"}
    C --> D
    D -- "Yes" --> E["Soft or structured lips, foam, wider lip; estimate gap leakage"]
    D -- "No" --> F{"Oil, moisture, dust, or film present?"}
    E --> F
    F -- "Yes" --> G["Use worst-case mu; add filters, cleaning, mechanical support; check elastomer compatibility"]
    F -- "No" --> H["Use dry design mu"]
    G --> I["Solve flow balance for operating delta P"]
    H --> I
    I --> J["Compute cup force and apply load case with safety factor S"]
    J --> K{"Capacity sufficient?"}
    K -- "No" --> L["Add cups or area, raise flow, reduce leakage or acceleration"]
    L --> I
    K -- "Yes" --> M["Validate on worst-case samples and set monitoring thresholds"]
```

#### Measuring Leak Conductance by Pressure Decay

Evacuate the gripper (with the load in place) and its lines, total volume $V$, to $\Delta P_0$. Then isolate it from the source and record the vacuum decay. For a leak whose throughput is proportional to vacuum, with conductance $C_L$:

$$\Delta P(t) = \Delta P_0\,e^{-C_L t/V} \qquad C_L = \frac{V}{t}\ln\frac{\Delta P_0}{\Delta P(t)}$$

For $C_L$ in L/s and $P_{atm} \approx 101.3\ \text{kPa}$, the free-air leak conductance used in the flow balance is approximately:

$$G \approx 0.59\,C_L \quad \text{(L/min per kPa)}$$

This method also checks that the measured $G$ reflects the *real* gripper and load. [Inference] Non-linear leaks and temperature effects add error, so repeat at the working vacuum range.

### Worked Examples

**Example 1: Porous carton with an ejector versus a blower**

Given: corrugated carton, $m = 4\ \text{kg}$, four 50 mm effective-diameter cups on the top face, $\eta = 0.85$, $S = 2$, $a_v = 3\ \text{m/s}^2$, $a_h = 2\ \text{m/s}^2$, $\mu = 0.5$. The ejector has $Q_{free} = 60\ \text{L/min}$ and $\Delta P_{max} = 85\ \text{kPa}$. The carton's measured leak is $G = 5\ \text{L/min per kPa}$ (highly porous).

Required vacuum force:

$$F_{vac,req} = 2 \cdot 4\left[(9.81 + 3) + \frac{2}{0.5}\right] = 8 \cdot 16.81 = 134.5\ \text{N}$$

Required vacuum level with $A = 1.963\times10^{-3}\ \text{m}^2$:

$$\Delta P_{req} = \frac{134.5}{4 \cdot 0.85 \cdot 1.963\times10^{-3}} = 20.2\ \text{kPa}$$

Operating vacuum on this load:

$$\Delta P_{op} = \frac{60}{5 + 60/85} = 10.5\ \text{kPa}$$

**Output**

- $10.5\ \text{kPa} < 20.2\ \text{kPa}$ required, so the design **fails**. The available force is only about $4 \cdot 17.6 = 70\ \text{N}$ against a required 134.5 N.
- **Fix A, reduce leakage.** A sealing liner that cuts $G$ to 1 L/min per kPa gives $\Delta P_{op} = 60/(1 + 0.706) = 35.2\ \text{kPa}$, and the total force is about 235 N, which **passes**.
- **Fix B, change the source and cup size.** A blower with $Q_{free} = 600\ \text{L/min}$ and $\Delta P_{max} = 25\ \text{kPa}$, with 63 mm cups ($A = 3.117\times10^{-3}\ \text{m}^2$), needs $\Delta P_{req} = 12.7\ \text{kPa}$. Scaling leakage with area gives $G \approx 5 \times (3.117/1.963) \approx 7.9$, so $\Delta P_{op} = 600/(7.9 + 24) = 18.8\ \text{kPa}$ and the total force is about 199 N, which **passes**.
- With the same blower and the original 50 mm cups, $\Delta P_{op} \approx 20.7\ \text{kPa}$ gives only about a 3% margin over the requirement, which is not robust. Larger cups give a healthier margin.

**Example 2: Leakage through roughness-induced gaps**

Given: one 50 mm cup, circumferential leak path $w = \pi \cdot 0.05 = 0.157\ \text{m}$, lip contact width $L_s = 3\ \text{mm}$, $\Delta P = 60\ \text{kPa}$, $\mu_{air} = 1.81\times10^{-5}\ \text{Pa·s}$.

For $h = 20\ \mu\text{m}$:

$$Q_{gap} = \frac{0.157 \cdot (20\times10^{-6})^3 \cdot 60000}{12 \cdot 1.81\times10^{-5} \cdot 0.003} \approx 1.16\times10^{-4}\ \text{m}^3/\text{s} \approx 6.9\ \text{L/min}$$

**Output**

| Effective gap $h$ | Leak at mean pressure (L/min) | Approx. free-air equivalent (L/min) |
| --- | --- | --- |
| 5 µm | 0.11 | 0.08 |
| 20 µm | 6.9 | 4.9 |
| 50 µm | 108 | 76 |

- Leakage rises by a factor of about 64 between 5 µm and 20 µm... in fact by 64 for a fourfold gap increase ($4^3$), and by 15.6 between 20 µm and 50 µm ($2.5^3$).
- At 50 µm a single cup would draw more free air at 60 kPa than the whole 60 L/min ejector can supply at that vacuum level (about 17.6 L/min), so the vacuum would collapse to a much lower level.
- [Inference] Absolute values are order-of-magnitude. The point is the cubic sensitivity, which is why soft or foam lips (that reduce the effective gap) are far more effective than slightly raising the vacuum.

**Example 3: Oil film on a side-gripped part**

Given: vertical suction surface, $m = 3\ \text{kg}$, $a_v = 2\ \text{m/s}^2$, $S = 2$, 50 mm cups at $\Delta P = 60\ \text{kPa}$ with $\eta = 0.85$ (so 100.1 N per cup).

$$F_{vac,req} = \frac{S\,m\,(g + a_v)}{\mu} = \frac{2 \cdot 3 \cdot 11.81}{\mu} = \frac{70.9}{\mu}\ \text{N}$$

**Output**

| Surface | $\mu$ | Required force (N) | Cups needed (100.1 N each) |
| --- | --- | --- | --- |
| Dry | 0.5 | 141.7 | 2 |
| Wet | 0.25 | 283.4 | 3 |
| Oily | 0.1 | 708.6 | 8 |

- Going from dry to oily friction multiplies the required force by 5 and the cup count from 2 to 8, even though the weight is only 29 N.
- When the oily case dictates this many cups, a mechanical support (lip, fork, or locator), a pre-cleaning station, or a top-mounted grip with the load hanging in tension is usually a better design than adding cups.

### Mitigation Strategies

**For porosity**

- Pair high-flow sources (blowers, high-flow ejectors, pumps) with larger or foam cups.
- Seal, line, or mask the load surface where the process allows.
- Use per-cup flow-limiting valves and zoned gripper layouts to avoid bleed from uncovered cups.
- Keep tubing short and large-bore, and filter at the cup or gripper.

**For roughness**

- Use soft, wide, structured, double-lip, or foam lips to cut the effective gap.
- Place cups away from seams, steps, labels, and embossed features.
- Use wear-resistant compounds on abrasive parts and plan replacement intervals.

**For contamination**

- Clean the pick surface (wipe, air knife, ionized air, or washing) at an upstream station.
- Use in-line filters, dirt traps, and liquid separators, with a replacement schedule.
- Add mechanical restraint so friction is not the only holding mechanism.
- Choose cup compounds compatible with oils, solvents, humidity, cleanroom, food-contact, and paint-shop requirements, including silicone-free grades where needed.
- Use controlled blow-off to break stiction and clear debris from lips.
- Use the worst-case $\mu$ in design and enforce a conservative safety factor.

### Monitoring and Maintenance

| Item | Method | Starting-point interval |
| --- | --- | --- |
| Cup lip condition | Visual inspection for wear, cuts, swelling, marking | Per shift to weekly |
| Vacuum build-up time | Log time to reach the pick threshold, track trend | Continuous |
| Leak rate | Pressure-decay or flow test on a reference part | Weekly to monthly |
| Filters and separators | Differential pressure or inspection; replace on schedule | Weekly to monthly |
| Ejector nozzles and silencers | Inspect and clean for clogging | Monthly to quarterly |
| Cup replacement | Preventive replacement by cycle count or wear | By duty cycle |

[Inference] These intervals are starting points that depend heavily on dust level, duty cycle, and material, so adjust them from logged data. Rising build-up time and falling steady-state vacuum are early warnings of fouling, wear, or a change in the incoming surface condition.

Use vacuum switches or analog sensors with hysteresis, and gate motion on a threshold *above* the calculated required vacuum.

### Verification and Testing

1. **Build a worst-case sample set**: most porous, roughest, most contaminated, and most oily parts that production can deliver.
2. **Pull-off test** at the working vacuum on those samples.
3. **Slip (shear) test** with representative contamination and humidity.
4. **Leak measurement** by pressure decay or flow measurement with the load present.
5. **Dynamic test** at maximum accelerations and emergency stops, logging vacuum and observing slip.
6. **Endurance test** with contaminated parts to check wear, marking, filter loading, and vacuum drift.
7. **Retest** after any change in material lot, coating, lubricant, cup compound, or motion profile.

Behavior may vary with temperature, humidity, supply-pressure fluctuation, and aging, so treat results as valid only for the tested conditions.

### Common Failure Modes

| Failure mode | Typical cause | Detection or prevention |
| --- | --- | --- |
| Vacuum never reaches threshold | Porous load or large leak overwhelms the source | Measure $G$; use a higher-flow source, foam cups, or sealing |
| Drops during transport on a wet or oily part | Friction lower than assumed | Use worst-case $\mu$; add support; clean the part |
| Intermittent pick failures | Particles under the lip or a seam in the pick zone | Reposition cups; soft or foam lips; clean or blow off |
| Gradual loss of vacuum margin | Clogged filters, nozzles, or silencers | Monitor build-up time; scheduled maintenance |
| Cup swelling or softening | Incompatible fluid and elastomer | Check chemical compatibility; change compound |
| Part sticks on release | Stiction on smooth, wet, or clean surfaces | Controlled blow-off pulse; textured lips |
| Marks or residue on products | Cup compound transfer or silicone contamination | Non-marking or silicone-free grades; cleaning |
| Ejector runs continuously | Air-saving mode defeated by leakage | Use a higher-flow source; reduce leakage |
| Edge or lip wear on abrasive parts | Rough or abrasive surface | Wear-resistant compound; shorter replacement interval |

**Conclusion**

Surface condition decides whether the theoretical holding force $F_{cup} = \eta\,\Delta P\,A$ is available in practice. Porosity and roughness drain the vacuum source, so the achievable vacuum level must be found from a flow balance between source capacity and leakage. Because gap leakage scales with the cube of the gap height, the lip's ability to conform to the surface is often more decisive than raising the nominal vacuum. Contamination attacks the problem from two sides: it lowers friction (which dominates shear and lateral-acceleration capacity) and it degrades the seal and the vacuum system over time. Reliable design measures leakage, uses worst-case friction, selects lips, cups, and sources suited to the surface, adds mechanical restraint where friction is unreliable, and validates on the dirtiest, roughest, and most porous parts the process will see, with monitoring in place to catch drift.

**Related Topics**

- Vacuum cup types and lip geometries: flat, bellows, foam, oval, and structured-lip cups
- Elastomer and cup-material selection: NBR, silicone, polyurethane, EPDM, and FKM
- Vacuum generation: ejectors, rotary vane and claw pumps, and regenerative blowers
- Flow-versus-vacuum curves and leakage-compensated source sizing
- Vacuum line sizing, filtration, and liquid separation
- Multi-zone and foam-pad grippers for cartons, panels, and bags
- Horizontal and vertical lifting and acceleration effects, including friction-limited shear loading
- Vacuum monitoring, leak detection, and predictive maintenance
- Cleanroom, food-contact, and paint-shop vacuum gripping requirements
- Release behavior, blow-off, and stiction control