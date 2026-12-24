## Additive Friction Stir Deposition


### Scope and Definitions

**Additive Friction Stir Deposition (AFSD)** is a solid-state metal additive manufacturing process in which a rotating, non-consumable, hollow tool forces solid feedstock (rod, bar, powder, granules, or machining chips) through its bore onto a substrate. Friction and severe plastic deformation at the tool face and the feedstock-substrate interface soften the feedstock to a viscoplastic state, and the tool's forging pressure and traverse motion deposit it as a layer that is metallurgically bonded to the layer below. The material never melts. AFSD descends from **friction stir welding (FSW)**, invented at TWI (UK) in 1991, in which a rotating tool stirs two workpieces together below the solidus. It is commercialized primarily by MELD Manufacturing Corporation (Virginia, USA), which grew out of Aeroprobe Corporation [Unverified corporate history], and is also called *additive friction stir (AFS)*, *friction stir additive manufacturing (FSAM, in a broader sense)*, or *MELD-type deposition*. In the ISO/ASTM 52900 taxonomy it is most often treated as a **directed energy deposition**-like process, although the energy is mechanical and no beam or arc is used [classification varies by reference].

| Term | Meaning |
| --- | --- |
| **Hollow tool** | Rotating non-consumable tool with a central bore through which feedstock is pushed |
| **Shoulder / tool face** | Annular bottom face of the tool, often with scroll or spiral features, that shears and forges the plasticized material |
| **Feedstock** | Solid rod or bar, powder, granules, or chips supplied through the bore |
| **Feed rate ($v_f$)** | Axial speed at which feedstock is pushed through the tool |
| **Traverse speed ($v$)** | Speed of the tool along the deposition path |
| **Rotation speed ($\omega$)** | Tool angular velocity, usually quoted in rpm |
| **Layer height ($h$)** | Thickness of one deposited layer, set mainly by the feed-to-traverse ratio |
| **Track width ($w$)** | Width of a deposited bead, close to the tool shoulder diameter plus flash |
| **Flash** | Material extruded sideways beyond the intended track edge |
| **Deposition efficiency ($\eta_d$)** | Fraction of fed mass that ends up in the deposit rather than as flash or residue |
| **Interpass temperature** | Substrate or deposit temperature when the next layer starts |
| **Kissing bond / lack of bond** | Interface region where oxide or surface contamination was not disrupted, so contact exists but metallurgical bonding does not |
| **Dynamic recrystallization (DRX)** | Formation of new strain-free grains during hot deformation, the origin of the fine grain structure |

**Key Points**

- AFSD is solid-state, so it avoids solidification porosity, hot cracking, solute segregation, and the large residual stresses typical of fusion-based metal AM.
- The microstructure is fine-grained and equiaxed because of dynamic recrystallization, and the process is attractive for alloys that are difficult to weld, such as many 2xxx and 7xxx aluminum alloys.
- Deposition rates are far higher than powder bed fusion (on the order of kilograms per hour for large machines [Unverified, varies by tool size and alloy]), but resolution is coarse: feature size is limited by the tool diameter, and parts are near-net-shape preforms that need machining.
- The feedstock can be recycled material (chips, turnings, powder), which allows direct solid-state recycling into feedstock-shaped deposits.
- AFSD can deposit dissimilar metals and particle-reinforced composites, and can repair or clad existing components.
- There is **no pin** (or only a minimal feature) engaged in the substrate in the typical hollow-tool configuration, so interface bonding depends on shear flow, forging pressure, and temperature, not on mechanical stirring through the interface.

### Process Principle

#### Deposition Cycle

1. The substrate is clamped rigidly to a backing plate, and the tool is positioned above the start point.
2. The tool rotates and the feedstock is pushed downward until it contacts the substrate. Friction between the rotating tool face, feedstock end, and substrate heats and softens the feedstock.
3. Once the feedstock plasticizes, the tool presses it onto the substrate under axial force, and the plasticized material spreads under the shoulder, filling the region under the tool face.
4. The tool traverses along the toolpath while the feedstock continues to be fed. Material is sheared and forged behind the tool, leaving a bead of width close to the shoulder diameter and a height set by the feed-to-traverse ratio.
5. At the end of a track, the tool stops feeding, lifts or steps over, and starts the next track. After a full layer, the tool (or build stage) moves up by one layer height.
6. After the deposit is complete, the part is cooled, machined to final geometry, and heat-treated or inspected as required.

```mermaid
flowchart TD
    A["Select alloy and feedstock format: rod, powder, chips"] --> B["Slice CAD at target layer height h and plan raster or contour paths"]
    B --> C["Clamp substrate rigidly, set tool and feedstock"]
    C --> D["Spin tool, contact feedstock with substrate, plasticize"]
    D --> E["Forge and traverse: feed v_f, traverse v, rotation omega"]
    E --> F{"Torque, force, temperature in process window?"}
    F -- "No" --> G["Adjust rpm, feed or traverse, add interpass cooling"]
    G --> E
    F -- "Yes" --> H{"Layer complete?"}
    H -- "No" --> I["Step over, run adjacent overlapping track"]
    I --> E
    H -- "Yes" --> J{"Last layer?"}
    J -- "No" --> K["Raise tool by h, optional dwell or surface scan"]
    K --> E
    J -- "Yes" --> L["Cool, release clamps, machine to net shape"]
    L --> M["Heat treat, NDT, metallography, mechanical tests"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="820" height="470" font-family="sans-serif" font-size="13">
<rect width="820" height="470" fill="#ffffff" />
<text x="410" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">AFSD Hollow-Tool Schematic (svg_diagram)</text>
<rect x="340" y="44" width="140" height="34" rx="6" fill="#e8f0fe" stroke="#333" stroke-width="2" />
<text x="410" y="66" text-anchor="middle" fill="#111">Spindle (rotation ω)</text>
<rect x="360" y="78" width="30" height="172" fill="#f5f5f5" stroke="#333" stroke-width="2" />
<rect x="430" y="78" width="30" height="172" fill="#f5f5f5" stroke="#333" stroke-width="2" />
<rect x="390" y="78" width="40" height="190" fill="#cfd8e6" stroke="#333" stroke-width="2" />
<rect x="330" y="250" width="60" height="18" fill="#ddd" stroke="#333" stroke-width="2" />
<rect x="430" y="250" width="60" height="18" fill="#ddd" stroke="#333" stroke-width="2" />
<rect x="150" y="268" width="250" height="22" fill="#b8c4d6" stroke="#333" stroke-width="2" />
<rect x="150" y="290" width="340" height="22" fill="#a7b4c8" stroke="#333" stroke-width="2" />
<rect x="150" y="312" width="340" height="22" fill="#98a6bc" stroke="#333" stroke-width="2" />
<ellipse cx="410" cy="282" rx="82" ry="16" fill="#ffd9a8" stroke="#c60" stroke-width="2" opacity="0.85" />
<polygon points="330,268 312,272 330,276" fill="#ffd9a8" stroke="#c60" stroke-width="1" />
<polygon points="490,268 508,272 490,276" fill="#ffd9a8" stroke="#c60" stroke-width="1" />
<rect x="110" y="334" width="420" height="36" fill="#d6dde8" stroke="#333" stroke-width="2" />
<text x="320" y="357" text-anchor="middle" fill="#111">Substrate</text>
<rect x="90" y="370" width="460" height="26" fill="#ccc" stroke="#333" stroke-width="2" />
<text x="320" y="388" text-anchor="middle" fill="#111">Backing plate and rigid fixture</text>
<text x="200" y="283" fill="#111">Layer N</text>
<text x="200" y="305" fill="#111">Layer N-1</text>
<text x="200" y="327" fill="#111">Layer N-2</text>
<line x1="560" y1="130" x2="560" y2="215" stroke="#080" stroke-width="3" marker-end="url(#afsd_a)" />
<text x="572" y="165" fill="#080">Feed v_f</text>
<text x="572" y="183" fill="#080">and axial force F_z</text>
<line x1="560" y1="300" x2="680" y2="300" stroke="#333" stroke-width="2" marker-end="url(#afsd_a)" />
<text x="560" y="292" fill="#222">Travel direction v</text>
<line x1="470" y1="150" x2="580" y2="110" stroke="#555" stroke-width="1" />
<text x="585" y="108" fill="#111">Hollow rotating tool</text>
<line x1="410" y1="200" x2="330" y2="200" stroke="#555" stroke-width="1" />
<text x="140" y="204" fill="#111">Solid feedstock in the bore</text>
<line x1="430" y1="282" x2="610" y2="250" stroke="#c60" stroke-width="1" />
<text x="615" y="248" fill="#c60">Plasticized zone</text>
<text x="615" y="266" fill="#c60">under the shoulder</text>
<text x="515" y="262" fill="#555" font-size="11">flash</text>
<text x="410" y="430" text-anchor="middle" fill="#222">Feedstock is forced through the tool bore, plasticized by friction, and forged onto the layer below</text>
</svg>

### Process Variants and Neighboring Processes

| Process | Feedstock and tool | Bonding mechanism | Typical output |
| --- | --- | --- | --- |
| **AFSD (hollow tool)** | Rod, powder, chips fed through a rotating hollow tool | Frictional plasticization, forging, shear flow, diffusion | Large near-net preforms, repair, cladding |
| **Stacked-plate friction stir AM** | Plates stacked, FSW tool with pin passes through layers | Pin stirs the lap interface | Blocky multi-layer plate stacks |
| **Friction surfacing** | Consumable rod rotates against a substrate with no feed through a tool | Frictional heating and forging of the rod end | Thin coatings (typically sub-millimeter to a few millimeters) |
| **Friction stir processing (FSP) / cladding** | Non-consumable pin tool, powder or inserts in grooves | Pin stirs second phase into the matrix | Surface composites, local property modification |
| **Friction extrusion (related)** | Feedstock consolidated and extruded through a die by a rotating tool | Frictional heating and extrusion | Wires, rods, tubes from powder or chips |
| **Cold spray (related)** | Powder accelerated in a gas jet | Impact-driven plastic deformation | Coatings, near-net forms |

Friction surfacing is believed to date to a 1941 patent by Klopstock and Neelands [Unverified], and AFSD can be read as a way of combining friction surfacing's deposit mechanism with FSW-style machine stiffness and a feed-through tool.

### Feedstock Formats and Materials

#### Feedstock Formats

| Format | Characteristics | Considerations |
| --- | --- | --- |
| **Solid rod / bar** (round or square, on the order of 10 mm across [Unverified]) | Highest density, easiest feed control, standard for qualified builds | Needs a clean surface and a tight fit in the bore |
| **Powder** | Allows alloy blending and composites, can use off-spec or atomized powder | Packing density and flow in the bore affect feed consistency, a sealed feed chamber is typical |
| **Chips / granules / turnings** | Direct recycling of machining swarf | Contamination (oils, oxides, mixed alloys) must be controlled |
| **Pre-blended or layered rods** | Dissimilar or gradient chemistry | Interdiffusion is limited by the low temperature |

#### Materials Demonstrated

| Material class | Examples | Notes |
| --- | --- | --- |
| Aluminum alloys | 1xxx, 5xxx, 6061, 2024, 2219, 7075 | Most mature, low tool wear, good flow at moderate temperature |
| Magnesium alloys | AZ31, AZ91 | Needs fire-safety practices for chips and powder |
| Copper and copper alloys | Pure Cu, Cu-Ni, brass | High thermal conductivity demands more power |
| Steels | Low-alloy and stainless steel | Tool wear and tool material limits become important |
| Titanium alloys | CP Ti, Ti-6Al-4V | Inert shielding and robust tooling needed [development status varies] |
| Nickel alloys | Inconel-type | High flow stress, aggressive on tools [development status varies] |
| Metal matrix composites | Al with SiC, Al2O3, or B4C particles | Particle distribution is improved by stirring |
| Dissimilar combinations | Al on Cu, Al on steel (substrate/deposit pairs) | Limited intermetallic growth due to low temperature, interface needs testing |

The harder and higher-melting the alloy, the greater the tool wear, spindle torque, and process temperature, so maturity falls from aluminum toward nickel and titanium alloys [Inference from general FSW experience].

### Equipment and Tooling

| Subsystem | Role | Notes |
| --- | --- | --- |
| Machine frame (gantry or heavy CNC) | Reacts axial and lateral forces | Axial force commonly in the multi-kN to tens-of-kN range depending on tool size and alloy [Unverified] |
| Spindle with through-bore | Provides torque and speed while allowing feed-through | Power range depends on tool diameter and alloy, from a few kW to tens of kW [Unverified] |
| Feed mechanism | Pushes feedstock through the bore at a controlled speed | Servo or hydraulic, synchronized with traverse |
| Hollow tool | Heat generation, forging, shaping | H13-type tool steels for aluminum, tungsten-based or refractory alloys for steels and titanium [Inference, general FSW practice] |
| Tool-face features | Control material flow | Scroll, spiral, or stepped patterns encourage radial flow and consolidation |
| Fixturing and backing plate | Prevents lift-off and lateral slip | Often thick plates, sometimes with heating or cooling channels |
| Sensors | Torque, axial force, temperature, position | Thermocouples near the tool face, infrared cameras, spindle current |
| Atmosphere control | Typically none for aluminum | Shielding gas or enclosures for reactive alloys |

#### Tool Design Considerations

- **Shoulder diameter** sets the bead width and the heat-generating area. Larger tools raise deposition rate and required power and force, and coarsen feature resolution.
- **Bore diameter and fit** control feedstock friction inside the tool and the risk of sticking or buckling of the rod.
- **Face features** change radial flow: scrolls draw material inward and promote consolidation, while flat faces produce more outward flash.
- **Tool material and coating** govern wear, galling, and contamination of the deposit with tool material.
- **Cooling** of the tool body protects bearings and the feed system.

### Governing Relations

#### Mass Conservation and Layer Height

The mass balance for a rod of cross-sectional area $A_f$ fed at $v_f$ and deposited as a bead of width $w$ and height $h$ at traverse speed $v$ is:

$$w\,h\,v=\eta_d\,A_f\,v_f \quad\Rightarrow\quad h=\frac{\eta_d\,A_f\,v_f}{w\,v}$$

with $A_f=\pi d_f^2/4$ for a round rod. The layer height therefore scales with the **feed-to-traverse ratio** $\Phi=v_f/v$:

$$h=\eta_d\,\frac{A_f}{w}\,\Phi$$

Raising feed or lowering traverse speed thickens the layer, and excessive feed produces flash and pile-up, while insufficient feed produces underfill and voids. For overlapping tracks with step-over $s<w$, the effective width in the steady state is approximately $s$, so $h\approx\eta_d A_f v_f/(s\,v)$ [Inference, depends on how the overlap region redistributes material].

The deposited mass rate is:

$$\dot m_d=\eta_d\,\rho\,A_f\,v_f$$

#### Torque, Power, and Heat Generation

A sticking-contact model for the shoulder annulus between the bore radius $R_f$ and the outer shoulder radius $R_s$, with a uniform interfacial shear stress $\tau$, gives the torque and power:

$$M=\frac{2\pi}{3}\,\tau\,\left(R_s^{3}-R_f^{3}\right),\qquad Q=\omega M$$

For full sticking, $\tau$ approaches the temperature-dependent shear flow stress $\sigma_y(T)/\sqrt3$, and for sliding $\tau=\mu p$ with friction coefficient $\mu$ and contact pressure $p$. The axial force relates to the mean contact pressure by:

$$F_z=p\,\pi\left(R_s^{2}-R_f^{2}\right)$$

The heat input per unit track length and the specific energy per unit deposited mass are:

$$q_l=\frac{Q}{v},\qquad e_m=\frac{Q}{\dot m_d}$$

These are scaling estimates. The shear stress falls steeply as temperature rises (thermal softening), so the model's $\tau$ is an effective value that must be fitted or measured. Torque measured at the spindle gives a direct measurement of $Q$ and is the most practical process signature.

#### Temperature

Interface temperatures in friction-stir-type processes are often reported as a large fraction of the absolute melting temperature (roughly 0.6 to 0.9 $T_m$ in FSW of aluminum [Unverified for AFSD, Inference by analogy]). The temperature is self-limiting because softening reduces $\tau$ and heat generation, so the process tends to stay below the solidus when it is operated stably. Increasing $\omega$ raises power and temperature, and increasing $v$ lowers heat per unit length.

#### Deformation and Recrystallized Grain Size

The strain rate and temperature are combined in the **Zener-Hollomon parameter**:

$$Z=\dot\varepsilon\exp\!\left(\frac{Q_a}{RT}\right),\qquad d\propto Z^{-n}$$

where $Q_a$ is an apparent activation energy for hot deformation, $R$ is the gas constant, and $n$ is an empirical exponent. Higher $Z$ (higher strain rate or lower temperature) produces finer recrystallized grains. Because the strain rate and temperature are not directly accessible inside the deposit, $Z$ is used as an interpretive framework to relate parameters to grain size, not as a predictive tool [Inference].

### Bonding Mechanism

Layer-to-layer and deposit-to-substrate bonding in AFSD results from a combination of mechanisms, whose relative contributions are still discussed in the literature [Inference on dominance].

1. **Oxide and surface film disruption:** shear flow under high pressure fragments native oxide films and spreads them in the plastic flow, exposing nascent metal.
2. **Intimate contact under forging pressure:** the axial force closes asperity gaps and microvoids at the interface.
3. **Thermally assisted atomic diffusion and interfacial recrystallization:** at the elevated temperature, diffusion across the interface and recrystallization across the original boundary promote metallurgical continuity.
4. **Mechanical interlocking:** the viscoplastic flow of the feedstock fills the substrate's surface roughness, and any grooves or machined features.

If any of these fail (for example insufficient temperature or pressure, or a thick oxide), the interface retains **kissing bonds**: regions in intimate contact but without metallurgical bonding, which can pass visual and conventional ultrasonic inspection [detectability depends on the method].

### Process Parameters

| Parameter | Role | Effect |
| --- | --- | --- |
| Rotation speed $\omega$ | Heat generation and strain rate | Higher $\omega$ raises temperature, softens the material, and improves flow, but can cause overheating, coarsening, or melting of low-melting phases |
| Traverse speed $v$ | Heat per length, layer height, productivity | Low $v$ raises heat input and thickens the layer, high $v$ can cause underfill and poor bonding |
| Feed rate $v_f$ | Material supply | Sets layer height at fixed $v$ and $w$, excess feed gives flash and excess pile-up |
| Axial (forging) force | Consolidation pressure and heat | Insufficient force leaves voids, excessive force thins the deposit and increases tool wear |
| Tool diameter | Bead width and feature size | Larger tools raise rate and power but lower resolution |
| Tool-face geometry | Radial flow | Controls edge quality and flash |
| Step-over $s$ | Overlap between tracks | Too large leaves gaps, too small causes excess build-up |
| Interpass temperature / dwell | Thermal history | Prevents heat accumulation, affects grain coarsening and precipitates |
| Substrate preheat | Start-up and first-layer bonding | Reduces the thermal gradient and helps the first layer bond |
| Substrate surface condition | Oxide, contamination | Cleaning and machining before deposition improve first-layer quality |
| Feedstock cleanliness | Oxide and lubricant contamination | Contaminants lower bond quality |

Indicative ranges for aluminum alloys are rotation speeds of a few hundred rpm, traverse and feed speeds on the order of 50 to 500 mm/min, and layer heights of roughly 1 to 6 mm, but the usable windows depend strongly on alloy, tool size, and machine [Unverified, indicative only]. Typical practice is to establish a **process window** by single-track trials, where the acceptable region in $(\omega,\ v,\ v_f)$ space is bounded by underfill (too little heat or feed), flash and overheating (too much), and tool-force limits.

### Microstructure and Properties

#### Microstructure

| Region | Characteristics |
| --- | --- |
| **Deposit interior** | Fine, equiaxed, recrystallized grains (commonly a few micrometers [Unverified]), fragmented and dispersed oxide and second-phase particles |
| **Layer interface** | Narrow band that may show a grain-size or texture discontinuity, oxide traces, or elongated grains |
| **Deposit-substrate interface** | Bond line with a thermo-mechanically affected zone in the substrate |
| **Substrate HAZ** | Thermal effect only, with precipitate coarsening or overaging in heat-treatable alloys |
| **Flash and edges** | Less consolidated, possibly higher porosity, generally machined away |

Each new layer reheats the layers below it, so the lower layers see multiple thermal cycles. In non-heat-treatable alloys this mostly affects grain size modestly, while in precipitation-hardened alloys (2xxx, 6xxx, 7xxx) it can overage or dissolve strengthening precipitates, which makes post-deposition solution treatment and aging a common step [alloy dependent].

#### Property Trends

| Property | Typical observation | Notes |
| --- | --- | --- |
| Hardness and strength | For non-heat-treatable alloys, close to or above the wrought base metal. For heat-treatable alloys, lower as-deposited and recoverable by heat treatment | Study-dependent, verify against the specific alloy and temper [Unverified] |
| Ductility | Often high because of refined, defect-free grains | Reduced by interface defects |
| Anisotropy | Differences between build direction (across layers) and in-plane (along layers) due to the layer interfaces and texture | Build-direction elongation and fatigue are the properties most affected by interface quality |
| Fatigue | Sensitive to interface voids, kissing bonds, and surface roughness | Machined surfaces and HIP-free dense deposits perform better |
| Residual stress | Typically lower than in fusion AM, but non-zero, with the substrate constraint and cooling history controlling distortion | Rigid fixturing and symmetric toolpaths reduce distortion |
| Corrosion | Comparable to wrought in many cases, but contamination from tool wear or oxide inclusions can matter | Alloy-specific testing needed |

Quantitative property values reported for AFSD vary widely among alloys, machines, and qualification programs. The statements above are qualitative and should be checked against current published data and customer specifications.

### Defects and Mitigation

| Defect | Typical cause | Mitigation |
| --- | --- | --- |
| **Kissing bond / lack of bond at layer interface** | Insufficient temperature or pressure, oxide or contamination at the interface | Raise heat input or force, clean surfaces, machine or brush between layers if needed, tune step-over |
| **Voids and porosity at track edges or between tracks** | Underfill, step-over too large, low forging pressure | Increase feed ratio, reduce step-over, raise force |
| **Excess flash and pile-up** | Overfeed, overheating, large step-over overlap | Reduce feed ratio or rotation speed, adjust face features |
| **Underfill and groove** | Low feed, high traverse speed | Increase $\Phi$, reduce $v$ |
| **Edge sag and non-vertical walls** | Material flows outward from the plasticized region | Plan wall offsets, include machining allowance, adjust path at corners |
| **Overheating and grain coarsening** | High $\omega$, short dwell, heat accumulation | Interpass cooling, lower $\omega$, closed-loop temperature control |
| **Feedstock sticking, buckling, or jamming** | Bore friction, poor fit, rod curvature, soft rod at heated tool | Tool bore finishing, lubricant-free clean feedstock, feed force monitoring |
| **Tool wear and tool-material pickup** | Hard alloys, high loads | Use appropriate tool alloys and coatings, schedule inspection, analyze deposit for contamination |
| **Distortion of substrate** | Clamping and thermal gradients | Rigid and symmetric fixturing, backing plate with thermal control |
| **Hot shortness or liquation in susceptible alloys** | Local temperature approaching the solidus | Lower heat input, verify with thermocouples |
| **Surface roughness** | Process nature, scroll marks | Plan machining allowance |

### Toolpath Planning and Design

- **Slicing:** slice the CAD model at the target layer height $h$ that corresponds to the chosen $\Phi$ and tool size. Layers are thick (millimeters), so the stair-step is coarse, and net-shape finishing relies on machining.
- **Path strategies:** raster fill with controlled step-over for solid regions, contour paths for walls, and alternating directions between layers to balance asymmetry in the flow and heat.
- **Track start and end:** start-up and shut-down regions have different heights and temperatures, so toolpaths either stagger start points or place them in regions to be machined away.
- **Feature size:** minimum wall thickness is approximately one track width, set by the tool diameter plus flash. Fine features are not directly depositable.
- **Overhangs:** the forged material needs support from below, so overhangs, hollow sections, and internal channels are generally not built directly and are produced by machining a solid preform or by depositing on a shaped substrate or sacrificial support [Inference, a general constraint].
- **Machining allowance:** a stock allowance of several millimeters per surface is typical, to remove flash and rough edges [Unverified, varies by system].
- **Hybrid operation:** machining between layers or after the build, and substrate machining before repair deposition, are common.
- **Repair planning:** the damaged region is machined to a clean groove geometry, then filled with AFSD, then machined back to profile.

### Process Monitoring and Control

| Signal | Source | What it tells you |
| --- | --- | --- |
| Spindle torque | Spindle drive current or torque sensor | Power input, flow stress, onset of sticking, or feed problems |
| Axial force | Load cell or machine axis load | Forging pressure and feed state |
| Feed force | Feed drive current | Rod resistance, jamming, or underfill |
| Temperature | Thermocouples in the tool or substrate, IR camera | Thermal state, closest proxy for the interface temperature |
| Layer height / deposit profile | Laser line scanner or touch probe | Geometry deviation, input for adaptive layer correction |
| Position and speed logs | Machine controller | Traceability |

Common control approaches include:

- **Feedforward scheduling:** setting $\omega$, $v$, and $v_f$ from a validated process window for the alloy and tool.
- **Temperature or torque control:** adjusting $\omega$ (and sometimes $v$) to hold a target temperature or torque, which compensates for heat accumulation as the build grows. Commercial systems offer closed-loop temperature control of this kind [Unverified, vendor and version dependent].
- **Layer-to-layer height correction:** scanning the deposit and adjusting feed ratio or the starting height of the next layer.
- **Statistical process control:** monitoring torque and force statistics for drifts that indicate tool wear or feedstock changes.

Non-destructive evaluation includes ultrasonic phased array, X-ray CT for voids, dye penetrant for surface-breaking defects, and metallography on sacrificial test coupons. Kissing bonds are difficult to detect with conventional methods, so destructive or coupon-based verification is often combined with process-signature monitoring.

### Worked Example: Layer Height, Mass Rate, and Power

**Example**

Given: a round aluminum rod with $d_f=10$ mm fed at $v_f=200$ mm/min, track width $w=30$ mm, traverse speed $v=150$ mm/min, deposition efficiency $\eta_d=0.85$, density $\rho=2.70\times10^{-3}$ g/mm³, rotation 300 rpm, shoulder radius $R_s=19$ mm (38 mm diameter), bore radius $R_f=5$ mm, and an assumed effective shear stress $\tau=10$ MPa.

1. **Rod area:** $A_f=\pi\,(10)^2/4=78.54$ mm².
2. **Fed volume rate:** $78.54\times200=15{,}708$ mm³/min.
3. **Deposited volume rate:** $0.85\times15{,}708=13{,}352$ mm³/min.
4. **Layer height:** $h=\dfrac{13{,}352}{w\,v}=\dfrac{13{,}352}{30\times150}=2.967$ mm.
5. **Mass rates:** fed $=15{,}708\times2.70\times10^{-3}=42.41$ g/min, deposited $=0.85\times42.41=36.05$ g/min $=2.163$ kg/h.
6. **Angular velocity:** $\omega=300\times2\pi/60=31.42$ rad/s.
7. **Shoulder torque:**



   $$M=\frac{2\pi}{3}\times10\ \text{N/mm}^2\times\left(19^3-5^3\right)\ \text{mm}^3=2.0944\times10\times6734\approx1.410\times10^{5}\ \text{N·mm}=141.0\ \text{N·m}$$
8. **Power:** $Q=\omega M=31.42\times141.0\approx4{,}431$ W $=4.43$ kW.
9. **Heat per length:** $v=150/60=2.5$ mm/s, so $q_l=4{,}431/2.5=1{,}772$ J/mm $=1.77$ kJ/mm.
10. **Specific energy:** $e_m=4{,}431\ \text{W}\Big/\,(36.05/60\ \text{g/s})=7{,}374$ J/g $\approx7.37$ kJ/g.

For comparison, heating aluminum from room temperature to its melting point and melting it requires roughly 1 kJ/g. The specific energy in step 10 is several times larger, and because the process does not melt the material, this shows that most of the mechanical input is conducted into the substrate, the tool, and the previously deposited layers, or dissipated in flash, not that the deposit is overheated. The result depends on the assumed $\tau$ and should be treated as a scaling estimate, to be compared with measured spindle torque. [Inference]

Now consider a thin wall deposited with the same parameters: 30 mm wide, 200 mm long, and 60 mm tall, with 10 s of repositioning per layer.

1. **Layers:** $60/2.967=20.2$, so 20 layers (59.3 mm).
2. **Time per track:** $200/2.5=80$ s, so per layer $80+10=90$ s and in total $20\times90=1{,}800$ s $=0.50$ h.
3. **Deposited mass:** $20\times30\times2.967\times200\times2.70\times10^{-3}=961.3$ g.
4. **Mean mass rate including repositioning:** $0.9613\ \text{kg}/0.50\ \text{h}=1.92$ kg/h.

The mean rate (1.92 kg/h) is lower than the instantaneous rate during deposition (2.16 kg/h) because of repositioning time, and interpass cooling dwells would reduce it further.

### Code Example: AFSD Parameter and Build Planner

```python
import numpy as np

RHO_AL = 2.70e-3  # g/mm^3

def afsd_layer_height(d_feed_mm, v_feed_mm_min, width_mm, v_trav_mm_min, eta=0.85):
    """Layer height from mass conservation: w*h*v = eta * A_f * v_f."""
    area = np.pi * d_feed_mm**2 / 4.0
    return eta * area * v_feed_mm_min / (width_mm * v_trav_mm_min)

def mass_rates(d_feed_mm, v_feed_mm_min, eta=0.85, rho=RHO_AL):
    """Fed and deposited mass rates in g/min."""
    area = np.pi * d_feed_mm**2 / 4.0
    fed = area * v_feed_mm_min * rho
    return fed, eta * fed

def shoulder_power(rpm, Rs_mm, Rf_mm, tau_MPa):
    """Sticking-contact shoulder torque and power (scaling estimate)."""
    omega = rpm * 2.0 * np.pi / 60.0
    M_Nm = (2.0 * np.pi / 3.0) * tau_MPa * (Rs_mm**3 - Rf_mm**3) / 1000.0
    return omega, M_Nm, omega * M_Nm

def wall_plan(length_mm, height_mm, width_mm, h_mm, v_trav_mm_min, t_rep_s, rho=RHO_AL):
    """Layer count, build time (s) and deposited mass (g) for a single-track-wide wall."""
    n_layers = int(round(height_mm / h_mm))
    t_track = length_mm / (v_trav_mm_min / 60.0)
    t_total = n_layers * (t_track + t_rep_s)
    mass_g = n_layers * width_mm * h_mm * length_mm * rho
    return n_layers, t_total, mass_g

h = afsd_layer_height(10, 200, 30, 150, 0.85)
fed, dep = mass_rates(10, 200, 0.85)
omega, M, P = shoulder_power(300, 19, 5, 10)
v_mm_s = 150 / 60.0
n, t_total, mass = wall_plan(200, 60, 30, h, 150, 10)

print(f"layer height = {h:.3f} mm")
print(f"fed = {fed:.2f} g/min, deposited = {dep:.2f} g/min")
print(f"omega = {omega:.2f} rad/s, torque = {M:.2f} N*m, power = {P/1000:.2f} kW")
print(f"heat per length = {P / v_mm_s / 1000:.2f} kJ/mm")
print(f"specific energy = {P / (dep / 60.0) / 1000:.2f} kJ/g")
print(f"wall: {n} layers, {t_total/3600:.2f} h, {mass:.1f} g, {mass/1000/(t_total/3600):.2f} kg/h")
```

**Output**



```
layer height = 2.967 mm
fed = 42.41 g/min, deposited = 36.05 g/min
omega = 31.42 rad/s, torque = 141.04 N*m, power = 4.43 kW
heat per length = 1.77 kJ/mm
specific energy = 7.37 kJ/g
wall: 20 layers, 0.50 h, 961.3 g, 1.92 kg/h
```

The planner assumes steady-state deposition, a constant efficiency $\eta_d$, and a constant effective shear stress. Real builds need $\eta_d$ and $\tau$ calibrated from single-track trials and spindle torque logs, and the layer height will drift with temperature and tool wear.

### Applications

- **Large aerospace and defense preforms:** near-net-shape aluminum structures as an alternative to forging or machining from billet, which reduces buy-to-fly ratio for large parts.
- **Repair and remanufacturing:** filling damaged or worn regions on components, with the low heat input limiting distortion compared with welding-based repair.
- **Cladding and coatings:** corrosion-resistant or wear-resistant layers deposited on existing parts.
- **Dissimilar-metal and graded structures:** joining or layering metals that are hard to fusion-weld.
- **Metal matrix composites:** particle-reinforced deposits from composite feedstock.
- **Recycling:** direct consolidation of chips or powder into solid deposits without remelting [qualification of recycled-feedstock builds is application specific].
- **Tooling and fixtures:** large, low-cost metal preforms.

### Comparison with Related Processes

| Aspect | AFSD | Wire arc AM | Laser powder DED | Laser powder bed fusion | Cold spray |
| --- | --- | --- | --- | --- | --- |
| Energy source | Friction and plastic work | Electric arc | Laser | Laser | Gas kinetic energy |
| Melting | No | Yes | Yes | Yes | No |
| Feedstock | Rod, powder, chips | Wire | Powder | Powder | Powder |
| Deposition rate | High (kg/h range) | High | Moderate | Low | High |
| Resolution | Coarse | Coarse | Moderate | Fine | Moderate |
| Porosity | Low, interface defects possible | Possible | Possible | Possible | Possible, post-processing needed |
| Residual stress | Low to moderate | High | Moderate to high | High | Low |
| Hard-to-weld alloys | Suitable | Limited | Limited | Limited | Suitable |
| Overhangs and internal features | Very limited | Limited | Limited | Good | Limited |
| Tool or consumable wear | Tool wear significant for hard alloys | Contact tip wear | Nozzle wear | Recoater wear | Nozzle erosion |

### Post-Processing and Qualification

1. **Machining:** remove flash, rough edges, and the as-deposited surface, and finish to net shape.
2. **Heat treatment:** solution treatment and aging for precipitation-hardened alloys to recover strength. Distortion during quench must be managed [alloy and geometry dependent].
3. **Hot isostatic pressing (HIP):** can close residual interface voids in some cases, but is not always needed for well-bonded deposits [Inference].
4. **Inspection:** CT, ultrasound, penetrant, and sectioning, plus witness coupons for tensile, fatigue, and bend tests in build and in-plane directions.
5. **Qualification:** based on customer specifications, process control documentation, calibration records, and statistically significant test data. AM-specific standards for friction-stir deposition are limited, so qualification typically draws on general AM frameworks (ISO/ASTM 52900 terminology, ASTM F42 and ISO/TC 261 committee guidance) and FSW practices [verify current standards status].

### Safety and Operational Notes

- **Rotating tools and high forces:** guarding and interlocks are essential, and tool fracture can eject fragments.
- **Hot surfaces and flash:** flash and freshly deposited material remain hot for a long time because of the large thermal mass.
- **Metal dust and chips:** machining and powder feedstock produce dust, and magnesium and titanium chips and powders are combustible, so housekeeping and appropriate extinguishers are required.
- **Feedstock handling:** powder feedstock requires containment, respiratory protection, and grounding for combustible dusts.
- **Noise and vibration:** high spindle loads can create significant noise.
- **Fixture integrity:** the large axial and lateral forces make fixture inspection a routine safety check.

**Conclusion**

Additive Friction Stir Deposition builds metal parts by forcing solid feedstock through a rotating hollow tool and forging the plasticized material layer by layer below its melting point. It yields refined recrystallized microstructures, handles alloys that are difficult to weld, deposits at high rates, and accepts recycled feedstock, but it offers coarse resolution, limited geometric freedom, significant machine and tool forces, and interface-quality risks such as kissing bonds. Sound practice relies on a validated process window (feed-to-traverse ratio, rotation speed, force), torque and temperature monitoring, interpass thermal management, machining of net-shape allowances, and post-deposition heat treatment and inspection.

**Related Topics**

- Friction stir welding fundamentals and tool design
- Stacked-plate friction stir additive manufacturing
- Friction surfacing and friction stir cladding
- Friction extrusion of powders, chips, and wire
- Hot deformation, dynamic recrystallization, and Zener-Hollomon modeling
- Thermal and thermo-mechanical simulation of solid-state deposition
- Metal matrix composite feedstock for solid-state AM
- Solid-state recycling of machining chips
- Post-build heat treatment of aluminum alloys
- Non-destructive evaluation of kissing bonds and solid-state interfaces
- Cold spray additive manufacturing