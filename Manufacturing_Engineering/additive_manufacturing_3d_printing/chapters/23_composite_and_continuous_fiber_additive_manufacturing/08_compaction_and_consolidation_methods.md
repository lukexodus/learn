## Compaction and Consolidation Methods


### Overview

In continuous fiber additive manufacturing, **compaction** is the application of pressure (usually together with heat) that presses freshly deposited fiber-reinforced material against the substrate or previous layer. It brings surfaces into molecular contact, squeezes out entrained air, and conforms the bead to the layer below. **Consolidation** is the broader outcome: a dense, void-minimized, well-bonded laminate in which the matrix has flowed, wetted the fibers, bonded across layer interfaces, and solidified (by cooling and crystallization for thermoplastics or by crosslinking for thermosets).

Consolidation can happen in two places:

- **In-situ** (during deposition), using a heated nozzle tip, compaction roller, shoe, or a heat source such as a laser, infrared lamp, or hot gas ahead of the nip.
- **Ex-situ** (after printing), using a hot press or compression mold, vacuum bag and oven, autoclave, thermoforming, or related pressure-and-temperature cycles.

In-situ compaction is limited by the short time and low pressure available at the nip. Ex-situ consolidation can apply higher pressure for longer, which is why many structural workflows print a near-net-shape preform and then consolidate it. For example, 9T Labs' Additive Fusion Technology (AFT) combines 3D printing of continuous carbon fiber preforms with consolidation and forming in a compact compression press with a matched-metal mold. [voxelmatters](https://www.voxelmatters.com/addressing-key-challenges-in-composite-am-for-maritime/)

**Key Points**

- Consolidation depends on **pressure, temperature, and time** acting together. The governing physics are intimate contact (asperity flattening), squeeze flow of resin, healing (chain interdiffusion) for thermoplastics, fiber-bed compaction, void compression and dissolution, and cure or crystallization.
- Because the nip dwell time is short (typically a fraction of a second to a few seconds), the available pressure and temperature during in-situ compaction usually set a ceiling on interlayer quality.
- Entrapped gas voids shrink in proportion to applied absolute pressure (Boyle's law), which is why autoclave and press pressures remove voids that a roller cannot.
- Pressure must be held while the matrix cools below its solidification point (or gels, for thermosets), or voids and fibers can spring back.
- Higher pressure increases fiber volume fraction by bleeding out resin, but excessive pressure causes fiber wash-out, waviness, and resin starvation.
- Feedstock quality matters: a roller or press cannot easily remove porosity inside an unimpregnated tow, so consolidation works best on well-impregnated feedstock.
- Process simulation of consolidation can predict crystallinity, deformation, residual stress, final engineering constants, and porosity.

### Terminology and Goals

| Term | Meaning |
| --- | --- |
| Compaction | Mechanical pressing of deposited material onto the substrate (in-situ or ex-situ) |
| Consolidation | Achieving a dense, bonded, low-void solid through pressure, heat, and time |
| Intimate contact | Fraction of the interface in molecular contact after surface asperities flatten |
| Healing (autohesion) | Chain interdiffusion across the interface above the glass transition or melting temperature, giving bond strength |
| Debulking | Removing air and reducing thickness before full consolidation |
| Bulk factor | Ratio of uncompacted to consolidated thickness |
| In-situ consolidation | Compaction and bonding achieved during deposition |
| Ex-situ (post) consolidation | Separate pressure-temperature cycle applied after printing |

The goals of consolidation are low void content, target fiber volume fraction, strong interlayer bonding, controlled crystallinity or cure state, and dimensional accuracy with minimal residual stress.

### Physics of Compaction and Consolidation

#### Mechanisms

During consolidation, several processes occur together and must all finish before the material solidifies:

1. **Asperity flattening and squeeze flow** bring the bead surface into intimate contact with the substrate.
2. **Healing** (thermoplastics) creates molecular bridges across the interface.
3. **Resin percolation** moves matrix transversely through and between fiber layers.
4. **Fiber-bed compaction** raises fiber volume fraction as resin is expelled.
5. **Void collapse and dissolution** remove entrapped gas.
6. **Solidification** by cooling and crystallization (thermoplastics) or by gelation and cure (thermosets) locks in the structure.

#### Squeeze Flow and Intimate Contact

Consider a Newtonian resin layer of thickness $h$ squeezed between plates under mean pressure $P$ in a long strip of half-width $b$ (plane strain lubrication model). The thinning rate is:

$$-\frac{dh}{dt} = \frac{P\,h^3}{4\,\eta\,b^2}$$

and integrating from initial thickness $h_0$ gives:

$$h(t) = \left(\frac{1}{h_0^2} + \frac{P\,t}{2\,\eta\,b^2}\right)^{-1/2}$$

so the time to squeeze from $h_0$ to $h_1$ is:

$$t_{squeeze} = \frac{2\,\eta\,b^2}{P}\left(\frac{1}{h_1^2}-\frac{1}{h_0^2}\right)$$

The scaling is the key lesson: time grows with viscosity $\eta$ and with $(b/h)^2$, and falls inversely with pressure. A dimensionless squeeze number $\Pi = \dfrac{P\,t\,h_1^2}{2\,\eta\,b^2}$ of order 1 or larger indicates the layer can thin to $h_1$ within time $t$. This model is a guide to scaling only: real melts are non-Newtonian, fibers resist flow, and temperature changes during the nip, so actual times are longer.

For thermoplastics, a general form of the intimate-contact model (Lee–Springer type) shows the degree of intimate contact $D_{ic}$ growing with the time integral of pressure over viscosity, $\int P/\eta\,dt$ [Inference: constants and exact form vary between published variants and need calibration for printing].

#### Healing

After intimate contact, polymer chains must diffuse across the interface. Under reptation theory and isothermal conditions the degree of healing is:

$$D_h = \left(\frac{t}{t_w}\right)^{1/4}\quad(t\leq t_w)$$

where $t$ is the time the interface spends above the critical temperature (glass transition for amorphous polymers, melting or crystallization range for semicrystalline polymers) and $t_w$ is the welding time for full healing. The welding time follows an Arrhenius dependence on temperature:

$$t_w(T) = t_{w,0}\exp\left[\frac{E_a}{R}\left(\frac{1}{T}-\frac{1}{T_0}\right)\right]$$

A common estimate of bond strength relative to the fully bonded value is $\sigma_{bond}/\sigma_\infty\approx D_{ic}\,D_h$.

#### Fiber-Bed Compaction and Pressure Partition

Under an applied pressure $P$, load is shared between the resin and the fiber network (Terzaghi effective stress):

$$P = P_r + \sigma_f$$

where $P_r$ is resin pressure and $\sigma_f$ is the stress carried by the fiber bed. Initially the resin carries nearly all of the load and flows outward. As the fiber volume fraction $V_f$ rises, the fibers take over, resin pressure falls, flow slows, and compaction stops when $\sigma_f$ equals the applied pressure. The equilibrium $V_f$ therefore depends on pressure, not time (once flow completes). A widely used constitutive model for the fiber-bed stress magnitude (Gutowski) is:

$$\sigma_f = \frac{3\pi E_f\left(\sqrt{V_f/V_0}-1\right)}{\beta^4\left(\sqrt{V_a/V_f}-1\right)^4}$$

where $V_0$ is the initial (uncompacted) fiber volume fraction, $V_a$ is the maximum achievable fiber fraction (packing limit), $E_f$ is a fiber modulus parameter, and $\beta$ is a fiber-bed geometry factor. The parameters are material and architecture specific and are typically fitted to compaction tests. The stress rises very steeply as $V_f$ approaches $V_a$, so raising pressure beyond a point yields little extra fiber content but increases the risk of fiber distortion.

For constant fiber content (no fiber loss), thickness changes with fiber fraction as:

$$h_f = h_0\,\frac{V_{f,0}}{V_f}$$

#### Void Compression and Removal

For an isolated gas void at pressure equal to the surrounding resin pressure, isothermal ideal-gas behavior gives:

$$V_v = V_{v,0}\,\frac{P_0}{P}$$

using absolute pressures $P_0$ and $P$ and neglecting gas dissolution into the resin, vapor effects, and diffusion. Additionally, surface tension adds a Laplace pressure of $2\gamma/r$ to the gas pressure inside a void of radius $r$. This is small compared with processing pressures but significant for very small voids.

Real void removal involves four processes:

- gas compression,
- dissolution of gas into the resin (Henry's law, faster at high pressure),
- transport with resin flow (voids can be swept out of the laminate edges or into resin-rich regions), and
- avoiding re-expansion when pressure is released or when volatiles vaporize.

Water vapor and other volatiles can grow voids if pressure drops while the matrix is still molten, so pressure should be held until the matrix is solid.

#### Thermal Considerations

The through-thickness thermal diffusivity $\alpha_{th}$ of fiber composites is low, so heating a thick laminate takes time. For a plate of thickness $L$ heated from both faces, the slowest thermal time constant is approximately:

$$\tau = \frac{L^2}{\pi^2\,\alpha_{th}}$$

and heating to near equilibrium takes several time constants. Contact resistance and the thermal mass of the mold usually dominate in real presses, so this is a lower bound. During in-situ compaction, the time above the critical temperature is the thermal window available for healing and squeeze flow, and it depends on heating method, substrate temperature, and cooling rate.

#### Thermoset Considerations

For thermosets, resin viscosity is low and consolidation is mostly resin flow and bleed, but compaction must occur before the resin gels. After gelation, flow stops and the structure is locked in, including any voids. Pressure is usually held through gelation and often through cure to prevent void growth from volatiles or exotherm. Cure shrinkage and the mismatch between fiber and matrix thermal expansion generate residual stress.

### In-Situ Compaction Methods

#### Hardware

| Device | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Heated nozzle tip or ironing foot | Nozzle exit surface presses the bead, layer height smaller than the free bead thickness | Simple, no extra hardware, heat and pressure coincide | Pressure limited by gap and extrusion force, sticking, fiber pinching |
| Rigid roller (steel, aluminum, ceramic) | Line-contact compaction | High pressure, precise thickness | Poor conformability, pressure concentration, matrix sticking if hot |
| Elastomer (silicone) roller | Compliant, conforms to curvature | Longer nip, more uniform pressure, conforms to non-planar surfaces | Temperature limit (roughly a couple of hundred degrees Celsius), wear, harder to model pressure |
| Sliding shoe or trowel | Heated flat shoe slides over the bead | Longer contact length for a given force | Friction, matrix sticking, drags fibers |
| Heated roller | Roller held near matrix temperature | Prevents premature cooling at the nip | Sticking, requires temperature control |
| Segmented or multi-roller head | Several compaction elements | Handles complex or doubly curved surfaces | Complexity, cost |
| Force-controlled (pneumatic or servo) mounting | Maintains set compaction force | Consistent pressure on varying geometry | Requires calibration and control tuning |

Mean nip pressure is the force divided by contact area:

$$P = \frac{F}{l_c\,w}$$

where $F$ is compaction force, $w$ is tape or bead width, and the contact length $l_c$ depends on roller size and compliance. A geometric estimate for a roller of radius $R$ indented by $\delta$ is $l_c\approx2\sqrt{2R\delta-\delta^2}$. Actual contact length for elastomer rollers depends on material and load, so measure it with pressure film where possible. The dwell time is $t_{dwell} = l_c/v$, where $v$ is print speed.

#### Heating Sources

| Source | Mechanism | Advantages | Limitations |
| --- | --- | --- | --- |
| Heated nozzle / hot shoe | Conduction | Simple, compact | Slow for thick material, limited peak temperature |
| Hot gas torch | Convection | Cheap, flexible | Broad heating, oxidation risk, slow |
| Infrared or halogen lamp | Radiation | Fast, controllable | Broad spot, shadowing |
| Diode laser (near-infrared) | Radiation absorbed by carbon fiber | Fast, localized, high power density | Safety, reflectance and shadowing, tight process control needed |
| Induction | Eddy currents in carbon fiber | Heats fibers directly, non-contact | Coil design, field uniformity |
| Joule (resistive) heating | Current through conductive fiber | Heats within tow, fast | Requires electrical contact, uniform conduction |
| Microwave | Absorption in fiber and matrix | Volumetric | Arcing risk, cavity design |
| Ultrasonic or vibration assistance | Friction and shear heating plus vibration | Can lower effective viscosity and aid wetting | Hardware complexity, fiber damage risk |

Systems derived from automated fiber placement use laser or hot-gas heating plus a compaction roller to achieve in-situ consolidation of pre-impregnated thermoplastic tape. This approach tends to be limited by short dwell time, rapid cooling that lowers crystallinity, and residual stress, so some applications still add a post-consolidation step [behavior varies by material, tape, and process].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 335" width="640" height="335" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="335" fill="#fafafa" stroke="#999" />
<text x="20" y="26" font-size="15" font-weight="bold" fill="#222">In-Situ Compaction: Heating, Nip, and Hold Zones (svg_diagram)</text>
<rect x="40" y="205" width="560" height="22" fill="#999" stroke="#666" />
<rect x="80" y="196" width="240" height="9" fill="#2b2b2b" />
<polyline points="130,96 250,126 290,160 298,182 320,196" fill="none" stroke="#2b2b2b" stroke-width="4" />
<circle cx="320" cy="170" r="26" fill="#bbb" stroke="#555" stroke-width="2" />
<circle cx="320" cy="170" r="4" fill="#666" />
<text x="352" y="172" font-size="11" fill="#222">Roller</text>
<line x1="320" y1="104" x2="320" y2="138" stroke="#222" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="330" y="112" font-size="11" fill="#222">Force F</text>
<rect x="385" y="100" width="70" height="22" fill="#c0392b" stroke="#7b241c" />
<text x="420" y="94" font-size="11" text-anchor="middle" fill="#222">Heater</text>
<line x1="395" y1="122" x2="344" y2="198" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="420" y1="122" x2="352" y2="198" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="445" y1="122" x2="360" y2="198" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="470" y1="165" x2="565" y2="165" stroke="#222" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="517" y="156" font-size="11" text-anchor="middle" fill="#222">Motion</text>
<line x1="90" y1="238" x2="290" y2="238" stroke="#222" stroke-width="1.5" />
<line x1="300" y1="238" x2="340" y2="238" stroke="#222" stroke-width="1.5" />
<line x1="348" y1="238" x2="445" y2="238" stroke="#222" stroke-width="1.5" />
<text x="190" y="254" font-size="12" text-anchor="middle" fill="#222">C hold and cool</text>
<text x="320" y="254" font-size="12" text-anchor="middle" fill="#222">B nip</text>
<text x="397" y="254" font-size="12" text-anchor="middle" fill="#222">A heating</text>
<text x="20" y="282" font-size="11" fill="#222">A Heating lowers matrix viscosity and brings the interface above the melt or glass transition</text>
<text x="20" y="299" font-size="11" fill="#222">B Nip pressure acts for the dwell time l/v: asperity flattening, squeeze flow, void compression</text>
<text x="20" y="316" font-size="11" fill="#222">C Pressure and support continue while the matrix cools or gels, preventing void re-expansion</text>
</svg>

#### Force Control and Compliance

Constant-force compaction (spring, pneumatic, or servo actuation with a load cell) gives more repeatable pressure than a fixed gap when the part geometry varies, because a rigid gap setting changes pressure with every dimensional error. Compliant heads also help on non-planar surfaces. Pressure control should account for thermal expansion of the substrate and roller and for wear.

#### Layer-Wise Ironing and Intermediate Pressing

Some processes add an extra pass over each layer, or periodic pressing of the partially built part, to improve interlayer contact. This adds time but can improve density and bonding without a separate post-process.

### Post-Process (Ex-Situ) Consolidation Methods

A separate consolidation step applies higher pressure and longer hold times than are practical in line. Pressure values below are typical orders of magnitude and depend on material and equipment [verify with supplier data and process qualification].

| Method | Typical pressure | How it works | Notes |
| --- | --- | --- | --- |
| Hot press / compression molding | ~1 to several MPa or higher | Matched-metal or flat platens heat and compress the printed preform | High pressure and thickness control, near-net shape, geometry limited by tooling |
| Vacuum bag with oven | Up to about 0.1 MPa (atmosphere) | Evacuated bag presses part during heating | Low pressure, limited for high-viscosity thermoplastics, requires high-temperature bagging materials for PEEK-class matrices |
| Autoclave | Often ~0.3–0.7 MPa for thermoset aerospace parts, higher for some thermoplastics | Gas pressure and heat in a pressure vessel | Uniform pressure on complex shapes, expensive, long cycles |
| Diaphragm, stamp, or press forming | Varies | Preheated flat printed preform shaped under pressure | Combines consolidation with forming |
| Flexible-tool (rubber or elastomer) pressing | Moderate | Elastomer transmits quasi-hydrostatic pressure | Uniform pressure on contoured parts, tool wear |
| Isostatic pressure vessel | Moderate to high | Gas or fluid pressure around the part (in a bag or sealed) | Uniform pressure, limited access and cost [Inference: used mainly in research for polymers] |
| Induction or Joule-assisted pressing | Varies | Fiber self-heats within a press | Fast cycles, requires conductive fiber and field control |
| Oven or autoclave cure (thermoset) | Varies | Completes crosslinking under pressure | Needed when in-situ cure is incomplete |

#### Hybrid Print-Then-Press Workflows

A leading example is 9T Labs' AFT. The workflow starts with design and analysis software, then deposits unidirectional tape filament to build continuous-fiber preforms in a Build Module, then places the preforms in a Fusion Module for compression molding. This final consolidation step merges the preforms, eliminates voids, and outputs lightweight, high-strength net-shape parts. Published work describes using high-performance polymers such as PA12, PPS, PEEK, and PEKK with carbon fiber at fiber volume ratios of up to 60%, with proper post-print consolidation allowing close to zero void content. Related work used continuous fiber preforms with 60% by volume carbon fiber in PEKK made with AFT, combined with discontinuous fiber platelets in compression molding to improve strength and reduce strength variability. [process simulation of the consolidation of an additive manufactured helicopter door hinge +3](https://www.ansys.com/zh-tw/webinars/process-simulation-of-the-consolidation-of-an-additive-manufactured-helicopter-door-hinge)

#### Practical Post-Consolidation Considerations

- **Pressure and flow.** High pressure bleeds resin and raises $V_f$, but transverse flow can wash fibers sideways, cause waviness, and starve edges. Use dams or closed molds to contain flow and match preform volume to the cavity.
- **Hold under pressure while cooling.** For thermoplastics, hold pressure until the part is below the solidification or glass transition temperature to prevent void re-expansion and spring-back.
- **Cooling rate.** Slow cooling raises crystallinity in semicrystalline matrices, which changes stiffness, strength, and shrinkage, while rapid cooling lowers crystallinity and may reduce strength and increase residual stress. Crystallinity can be calculated from calorimetry as $X_c = \dfrac{\Delta H_m - \Delta H_{cc}}{\Delta H_m^0(1-w_f)}\times100\%$, where $\Delta H_m$ and $\Delta H_{cc}$ are the melting and cold-crystallization enthalpies, $\Delta H_m^0$ is the enthalpy of a fully crystalline matrix, and $w_f$ is fiber weight fraction.
- **Thickness control.** Use stops or a target thickness to hit fiber volume fraction, and use the thickness-fiber fraction relation above to size the preform.
- **Release and sticking.** Use release films or coatings suited to the processing temperature.
- **Preform quality.** Preform voids and poor fiber alignment remain after pressing, so consolidation does not repair gross defects such as large gaps or fiber misplacement.

### Selecting a Method

```mermaid
flowchart TD
    A["Start: printed continuous fiber part"] --> B{"Matrix type"}
    B -->|"Thermoplastic"| C{"Void and interlayer target"}
    B -->|"Thermoset"| D{"Cure state after deposition"}
    C -->|"Moderate, low cost"| E["In-situ compaction: heated roller or shoe plus heat source"]
    C -->|"Structural, near zero voids"| F["Print preform then hot press or compression mold"]
    C -->|"Complex shape, uniform pressure"| G["Autoclave or flexible-tool pressing"]
    D -->|"Gelled in situ"| H["In-situ compaction before gel, then post-cure under pressure if needed"]
    D -->|"Partially cured"| I["Press or autoclave to finish consolidation and cure"]
    E --> J{"Void content and bond strength acceptable?"}
    H --> J
    J -->|"No"| F
    J -->|"Yes"| K["Qualify with coupons: density, microscopy, short-beam shear"]
    F --> K
    G --> K
    I --> K
```

| Criterion | In-situ compaction | Hot press / compression mold | Autoclave |
| --- | --- | --- | --- |
| Achievable void content | Moderate, depends on dwell and pressure | Very low possible | Very low possible |
| Geometry freedom | High (tool-free) | Limited by mold | Moderate to high with bagging |
| Cycle time | Included in print time | Extra, minutes to hours | Extra, hours |
| Investment | Low to moderate | Moderate | High |
| Typical use | Prototypes, low-load parts | Structural, production | Aerospace and large parts |

### Process Windows by Matrix Material

The table lists approximate values for orientation only. Grades vary widely, so use supplier data sheets.

| Matrix | Approx. $T_g$ (°C) | Approx. $T_m$ (°C) | Typical consolidation range (°C) | Notes |
| --- | --- | --- | --- | --- |
| PLA | ~60 | ~150–180 | ~180–210 | Low heat resistance, sensitive to moisture degradation |
| PA6 | ~50 | ~220 | ~240–270 | Hygroscopic, dry before processing |
| PA12 | ~40–50 | ~175–180 | ~200–250 | Lower moisture uptake than PA6 |
| PPS | ~90 | ~280 | ~300–340 | Good chemical resistance |
| PEI (amorphous) | ~217 | none | ~340–400 | Processed above $T_g$ |
| PEEK | ~143 | ~343 | ~370–400 | Crystallinity sensitive to cooling rate |
| PEKK | ~160 | ~300–360 (grade dependent) | ~340–390 | Crystallization kinetics depend on grade |

### Parameter Effects and Guidelines

| Parameter | Effect | Risk if excessive |
| --- | --- | --- |
| Pressure ↑ | Faster squeeze flow, voids compress, higher $V_f$ | Fiber wash-out, waviness, resin starvation, tool wear |
| Temperature ↑ | Lower viscosity, faster healing | Matrix degradation, sizing breakdown, volatiles, sticking |
| Dwell time ↑ (lower speed or longer nip) | More squeeze, healing, and void collapse | Lower throughput, overheating of lower layers |
| Cooling rate ↑ | Shorter time above critical temperature | Lower crystallinity, less healing, higher residual stress |
| Fiber tension ↑ | Straighter fibers | Fiber pull-out at turns, thin matrix layers |
| Roller hardness ↑ | Higher peak pressure, thinner nip | Pressure concentration, poor conformity |
| Tape width ↑ | Larger squeeze distance $b$, longer squeeze time | Edge voids, incomplete center contact |
| Substrate temperature ↑ | Longer healing time, lower residual stress | Substrate softening and distortion |

Guidelines:

- Choose pressure from the target fiber volume fraction and the fiber-bed compaction curve, then set time and temperature so that $t_{dwell}$ exceeds the squeeze and healing requirements.
- Preheat the substrate and incoming tape rather than relying on the nip alone to supply heat.
- Hold pressure until the matrix is solid.
- Use pressure film or instrumented rollers to verify actual contact pressure rather than relying on force alone.
- Calibrate with coupon tests (void content, short-beam shear, flexure) before trusting a parameter set.

### Modeling and Simulation

Consolidation models couple heat transfer, resin flow, fiber-bed mechanics, void dynamics, and crystallization or cure kinetics. Published work on AFT parts describes numerical methods that simulate the consolidation step to predict the final degree of crystallization, process-induced deformation, residual stresses, final engineering constants, and porosity. Simulation of a complex part's consolidation is used to investigate how final mechanical properties and residual stresses depend on process conditions. Typical modeling layers include: [mdpi](https://www.mdpi.com/2073-4360/14/16/3429)[ansys](https://www.ansys.com/zh-tw/webinars/process-simulation-of-the-consolidation-of-an-additive-manufactured-helicopter-door-hinge)

- one-dimensional squeeze flow and healing models for the nip,
- thermal models for heating and cooling,
- fiber-bed compaction and resin-flow models for presses, and
- thermo-mechanical finite element models for deformation and residual stress.

### Characterization of Consolidation Quality

| Technique | Measures |
| --- | --- |
| Density with constituent content | Overall void content: $V_v = (1-\rho_{exp}/\rho_{th})\times100\%$ |
| Optical microscopy of polished sections | Void size and location, fiber distribution, interlayer interfaces |
| Micro-computed tomography | 3D void and fiber architecture |
| Ultrasonic C-scan | Attenuation related to voids and delaminations |
| Differential scanning calorimetry | Crystallinity or degree of cure |
| Short-beam shear (ASTM D2344) | Apparent interlaminar shear strength |
| Flexure, tensile, and transverse tests | Matrix- and interface-dominated properties |
| Thickness and areal weight | Fiber volume fraction and bulk factor |

### Worked Examples

**Example 1: Roller Pressure, Dwell, Squeeze Time, and Bonding**

Assume a silicone-type roller of radius $R=15\,\text{mm}$ indented $\delta=1\,\text{mm}$, tape width $w=3\,\text{mm}$, force $F=50\,\text{N}$, and speed $v=20\,\text{mm/s}$. The geometric contact length is $l_c = 2\sqrt{2\times15\times1-1} = 10.77\,\text{mm}$, so the mean pressure is $P = 50/(10.77\times3)\approx1.55\,\text{MPa}$ and the dwell time is $t_{dwell}=10.77/20\approx0.54\,\text{s}$.

To thin a resin-rich layer from $h_0=50\,\mu\text{m}$ to $h_1=10\,\mu\text{m}$ with $b=0.5\,\text{mm}$, the squeeze time for a 200 Pa·s thermoplastic melt at 1.55 MPa is about 0.62 s, slightly longer than the 0.54 s dwell, so the layer would be marginally under-thinned. At 0.5 MPa the squeeze time would be 1.92 s, far longer than the dwell. A low-viscosity thermoset resin (1 Pa·s) needs only about 0.003 s at 1.55 MPa.

With an assumed welding time $t_w=1\,\text{s}$ and $D_{ic}=0.9$, the degree of healing is $D_h=(0.54/1)^{1/4}\approx0.857$ and the bond ratio is about $0.9\times0.857\approx0.77$.

**Example 2: Void Compression**

A printed laminate has 6% voids formed at 0.1 MPa absolute. Under an autoclave pressure of 0.7 MPa gauge (0.8 MPa absolute), compression alone gives $V_v = 6\times0.1/0.8 = 0.75\%$. Under a press pressure of 2.0 MPa gauge (2.1 MPa absolute), $V_v = 6\times0.1/2.1\approx0.29\%$. These are lower bounds from gas compression alone and rely on holding pressure until the matrix solidifies.

**Example 3: Calculations in Python**

The values are illustrative assumptions.

```python
import numpy as np

# 1. Roller contact geometry and mean nip pressure (geometric estimate)
R, delta = 15.0, 1.0              # roller radius and indentation, mm
w_tape, F, v = 3.0, 50.0, 20.0    # tape width (mm), force (N), speed (mm/s)
l_c = 2.0 * np.sqrt(2.0 * R * delta - delta ** 2)
P_nip = F / (l_c * w_tape)        # MPa (N/mm^2)
t_dwell = l_c / v
print(f"Contact length = {l_c:.2f} mm")
print(f"Mean pressure = {P_nip:.2f} MPa")
print(f"Dwell time = {t_dwell:.2f} s")

# 2. Squeeze-flow time to thin a resin-rich layer (Newtonian strip model)
def squeeze_time(eta, b, P, h0, h1):
    return 2.0 * eta * b ** 2 / P * (1.0 / h1 ** 2 - 1.0 / h0 ** 2)

b, h0, h1 = 0.5e-3, 50e-6, 10e-6   # half-width, initial and final thickness (m)
for name, eta in (("thermoplastic melt", 200.0), ("thermoset resin", 1.0)):
    for P in (0.5e6, P_nip * 1e6):
        t = squeeze_time(eta, b, P, h0, h1)
        print(f"{name}, P = {P / 1e6:.2f} MPa: t_squeeze = {t:.3f} s")

# 3. Healing and bond ratio
t_w, D_ic = 1.0, 0.90              # assumed welding time (s), intimate contact
D_h = min(1.0, (t_dwell / t_w) ** 0.25)
print(f"Degree of healing D_h = {D_h:.3f}")
print(f"Bond ratio D_ic * D_h = {D_ic * D_h:.2f}")

# 4. Void compression (isothermal gas, no dissolution)
Vv0 = 6.0                          # % voids formed at 0.1 MPa absolute
for name, P_g in (("no overpressure", 0.0), ("autoclave", 0.7), ("press", 2.0)):
    Vv = Vv0 * 0.1 / (0.1 + P_g)
    print(f"{name} ({P_g:.2f} MPa gauge): Vv = {Vv:.2f} %")

# 5. Through-thickness thermal time constant (both faces heated)
alpha_th = 3.5e-7                  # m^2/s (assumed)
for L in (1.0e-3, 3.0e-3, 6.0e-3):
    tau = L ** 2 / (np.pi ** 2 * alpha_th)
    print(f"Thickness {L * 1e3:.0f} mm: tau = {tau:.1f} s")

# 6. Thickness change with fiber volume fraction (fiber conserved)
h_pre, Vf0, Vf1 = 3.0, 0.48, 0.58
print(f"Thickness after consolidation = {h_pre * Vf0 / Vf1:.2f} mm")
```

**Output**



```
Contact length = 10.77 mm
Mean pressure = 1.55 MPa
Dwell time = 0.54 s
thermoplastic melt, P = 0.50 MPa: t_squeeze = 1.920 s
thermoplastic melt, P = 1.55 MPa: t_squeeze = 0.620 s
thermoset resin, P = 0.50 MPa: t_squeeze = 0.010 s
thermoset resin, P = 1.55 MPa: t_squeeze = 0.003 s
Degree of healing D_h = 0.857
Bond ratio D_ic * D_h = 0.77
no overpressure (0.00 MPa gauge): Vv = 6.00 %
autoclave (0.70 MPa gauge): Vv = 0.75 %
press (2.00 MPa gauge): Vv = 0.29 %
Thickness 1 mm: tau = 0.3 s
Thickness 3 mm: tau = 2.6 s
Thickness 6 mm: tau = 10.4 s
Thickness after consolidation = 2.48 mm
```

Interpretation:

- The nip dwell (0.54 s) is just shorter than the thermoplastic squeeze time at the same pressure (0.62 s), which shows why in-situ compaction of high-viscosity melts is marginal and why raising pressure, lowering speed, or adding post-consolidation is common.
- The thermoset's very short squeeze time shows that resin flow is rarely limiting for liquid resins, so gel timing and void control dominate.
- Void compression alone reduces a 6% void content to under 1% at autoclave or press pressures.
- Thermal equilibration times of seconds to tens of seconds for thick laminates show that heating, not just pressure, controls cycle time. These estimates ignore contact resistance and mold thermal mass, so real cycles are longer.
- Raising $V_f$ from 0.48 to 0.58 reduces a 3.0 mm preform to about 2.48 mm, which guides mold design and thickness stops.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Residual voids after pressing | Insufficient pressure or hold, trapped volatiles, wet feedstock | Raise pressure, hold through cooling, dry material, degas |
| Voids inside tows | Poorly impregnated feedstock | Improve impregnation, since consolidation cannot fully fix dry tow cores |
| Fiber wash-out or waviness | Excess pressure, uncontrolled resin flow | Reduce pressure or rate, contain flow with dams, match preform volume |
| Resin-starved edges | Over-bleed | Limit pressure, use closed or edge-sealed molds |
| Weak interlayer bond | Short dwell, low interface temperature, fast cooling | Slow down, add preheating, raise substrate temperature |
| Matrix sticking to roller | Roller too hot or incompatible surface | Change roller material or coating, control roller temperature |
| Spring-back or void re-expansion | Pressure released before solidification | Hold pressure until below solidification temperature |
| Low crystallinity or brittle part | Cooling too fast | Control mold temperature and cooling rate, anneal if appropriate |
| Warpage or residual stress | Thermal gradients, differential shrinkage | Symmetric layup, uniform cooling, controlled demold temperature |
| Thickness variation | Uneven pressure or resin flow | Use stops or force control, check platen parallelism |

**Conclusion**

Compaction and consolidation convert a printed arrangement of fiber and matrix into a dense, bonded composite. In-situ methods (heated nozzle tips, rollers, and shoes with preheating) are tool-free and flexible but are limited by short dwell times and modest pressure, which restrict squeeze flow, healing, and void removal. Ex-situ methods (hot press, autoclave, vacuum bagging, forming) apply higher pressure for longer and can compress and dissolve entrapped gas, raise fiber volume fraction, and approach void-free laminates, as the print-then-press AFT workflow illustrates. Choosing and tuning a method depends on the matrix, target void content, geometry, and cost, and the underlying relations (squeeze time scaling with viscosity over pressure, healing with time above the critical temperature, fiber-bed stress, and gas compression) provide a rational basis for setting pressure, temperature, and time and for verifying results with density, microscopy, and mechanical tests.

**Related Topics**

- Fiber–matrix adhesion and void formation in printed composites
- Thermoplastic continuous fiber co-extrusion and in-nozzle impregnation
- Thermoset and in-situ cure systems for continuous fiber printing
- Laser-assisted and hot-gas fiber placement for in-situ consolidation
- Crystallization kinetics and cooling-rate control of printed thermoplastics
- Fiber-bed compaction and permeability testing
- Thermo-mechanical simulation of consolidation and residual stress
- Hybrid print-then-mold and overmolding workflows
- Nondestructive inspection of printed composites
- Laminate theory and mechanical testing of consolidated printed parts