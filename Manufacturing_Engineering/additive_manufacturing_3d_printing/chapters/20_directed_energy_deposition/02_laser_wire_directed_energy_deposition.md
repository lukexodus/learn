## Laser Wire Directed Energy Deposition


### Overview

Laser Wire Directed Energy Deposition (LW-DED) is an additive manufacturing process in which a focused laser beam melts a continuously fed metal wire together with a thin surface layer of the substrate or previously deposited material. The molten pool solidifies behind the moving head into a track, and tracks are stacked into layers and parts. ISO/ASTM 52900 places it in the Directed Energy Deposition category, defined as processes in which focused thermal energy fuses materials by melting them as they are deposited.

Common names include laser wire additive manufacturing (LWAM), laser metal deposition with wire (LMD-w), wire-laser metal deposition, and laser wire cladding when used for coatings. Naming varies by vendor and region.

Three neighboring processes are often confused with it:

- **Laser powder DED (LP-DED):** a laser melts metal powder blown through a nozzle into the pool.
- **Wire Arc Additive Manufacturing (WAAM):** an electric arc, not a laser, melts the wire.
- **Electron beam wire DED:** an electron beam in vacuum melts the wire.

**Key Points**

- The wire is both the feedstock and a thermal load on the pool. The cross-section of each track is set mainly by the ratio of wire feed speed to travel speed.
- Material utilization is very high, often close to 100 percent, because the wire goes directly into the pool without overspray.
- Wire is generally cheaper, cleaner, and safer to handle than metal powder, and it avoids powder-related combustible dust hazards.
- Feature resolution and surface finish are coarse, at millimeter scale with visible bead waviness, so parts are normally built near-net-shape and machined.
- The central process stability issue is the wire-pool interaction: stubbing (the wire hits solid metal), stable liquid bridging, and droplet transfer.
- Lateral wire feeding makes the process direction dependent. Coaxial and multi-beam optics remove that dependence at the cost of more complex heads.
- Laser heat input is lower and more controllable than in arc processes, which gives smaller heat-affected zones and finer microstructures. Deposition rates are usually lower than those of arc processes.
- Reactive alloys such as titanium need inert gas shielding or a purged chamber.
- Reflective alloys (aluminum, copper) are harder at near-infrared wavelengths because absorptivity is low.

### Process Principle

A laser creates a molten pool on the workpiece. The wire is fed toward the pool at a controlled angle so that its tip enters the leading edge of the pool. The pool melts the wire, which merges with the liquid. As the head moves on, the trailing edge of the pool solidifies into a track partly fused into the layer beneath. The beam can also strike the wire directly, which preheats it before it reaches the pool.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 380" width="100%" role="img" aria-label="Laser wire DED with lateral wire feed: laser head, wire nozzle, melt pool and deposited track (svg_diagram)">
<title>Laser wire DED with lateral wire feed (svg_diagram)</title>
<text x="340" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Laser wire DED with lateral wire feed (svg_diagram)</text>
<polygon points="270,40 370,40 350,100 290,100" fill="#7F7F7F" fill-opacity="0.3" stroke="currentColor" stroke-width="1.5" />
<polygon points="292,100 348,100 322,285" fill="#D9534F" fill-opacity="0.4" />
<line x1="520" y1="70" x2="405" y2="190" stroke="#7F7F7F" stroke-width="14" stroke-linecap="round" />
<line x1="405" y1="190" x2="337" y2="284" stroke="#E6A23C" stroke-width="3" />
<line x1="240" y1="170" x2="285" y2="262" stroke="#3B7DD8" stroke-width="2" marker-end="url(#arrowblue)" />
<rect x="90" y="300" width="500" height="60" fill="#7F7F7F" fill-opacity="0.3" stroke="currentColor" />
<rect x="110" y="284" width="190" height="16" rx="8" fill="#4F81BD" fill-opacity="0.55" stroke="currentColor" />
<ellipse cx="322" cy="294" rx="36" ry="12" fill="#D9534F" fill-opacity="0.7" stroke="currentColor" />
<ellipse cx="322" cy="305" rx="62" ry="22" fill="none" stroke="currentColor" stroke-dasharray="5 4" />
<line x1="480" y1="272" x2="570" y2="272" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="525" y="262" text-anchor="middle" font-size="12" fill="currentColor">Travel direction</text>
<text x="390" y="52" font-size="12" fill="currentColor">Laser head</text>
<line x1="388" y1="49" x2="366" y2="55" stroke="currentColor" />
<text x="100" y="120" font-size="12" fill="currentColor">Laser beam</text>
<line x1="170" y1="117" x2="298" y2="130" stroke="currentColor" />
<text x="530" y="130" font-size="12" fill="currentColor">Wire nozzle</text>
<line x1="528" y1="127" x2="470" y2="127" stroke="currentColor" />
<text x="430" y="242" font-size="12" fill="currentColor">Filler wire</text>
<line x1="428" y1="239" x2="376" y2="236" stroke="currentColor" />
<text x="235" y="168" text-anchor="end" font-size="12" fill="currentColor">Shielding gas</text>
<text x="410" y="318" font-size="12" fill="currentColor">Melt pool</text>
<line x1="408" y1="315" x2="358" y2="296" stroke="currentColor" />
<text x="150" y="270" font-size="12" fill="currentColor">Deposited track</text>
<line x1="180" y1="273" x2="180" y2="284" stroke="currentColor" />
<text x="110" y="345" font-size="12" fill="currentColor">Substrate / previous layers</text>
<text x="400" y="348" font-size="12" fill="currentColor">Dashed oval: heat-affected zone</text>
</svg>

The wire enters at the front of the pool, in the travel direction, which is the most commonly reported arrangement for stable transfer [Unverified: configuration-dependent]. The track trails behind the pool.

```mermaid
flowchart TD
    A["CAD model or damaged-part scan"] --> B["Process planning: slicing, toolpath, wire-to-travel ratio"]
    B --> C["Machine preparation: substrate, wire loading, atmosphere purge"]
    C --> D["Start sequence: laser on, pool forms, wire advances"]
    D --> E["Deposition with synchronized wire feed and motion"]
    E --> F["Monitoring: pool, height, temperature, wire feed"]
    F -->|"Closed-loop correction"| E
    E -->|"Build complete"| G["End sequence: wire stops and retracts, laser ramps down"]
    G --> H["Stress relief, heat treatment, HIP if needed"]
    H --> I["Machining and finishing"]
    I --> J["Inspection and qualification testing"]
```

#### Wire Transfer Modes

The behavior of the wire tip relative to the pool determines whether the deposit is clean and repeatable.

| Mode | Description | Typical cause | Result |
| --- | --- | --- | --- |
| Stubbing | The wire tip reaches unmelted solid metal before the pool and pushes against it | Too little heat for the wire feed speed, or the tip positioned ahead of the pool | Wire buckles, the head or wire is deflected, track is interrupted |
| Continuous liquid bridge | The wire tip stays in contact with the pool and metal flows into it continuously | Balanced power, feed speed, and tip position | Smooth, repeatable tracks (the target mode) |
| Droplet (globular) transfer | The wire tip melts above the pool and droplets fall in intermittently | Too much energy delivered to the wire, wire speed too low, or tip too far above the pool | Irregular beads, spatter, poor dimensional control |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="100%" role="img" aria-label="Three wire transfer modes: stubbing, continuous bridge, droplet transfer (svg_diagram)">
<title>Wire transfer modes (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Wire transfer modes (svg_diagram)</text>
<g transform="translate(20,30)">
<polygon points="110,20 150,20 130,198" fill="#D9534F" fill-opacity="0.25" />
<rect x="0" y="200" width="200" height="40" fill="#7F7F7F" fill-opacity="0.3" stroke="currentColor" />
<ellipse cx="130" cy="200" rx="35" ry="11" fill="#D9534F" fill-opacity="0.7" stroke="currentColor" />
<line x1="10" y1="100" x2="55" y2="198" stroke="#E6A23C" stroke-width="3" />
<circle cx="55" cy="198" r="3" fill="#E6A23C" />
<text x="100" y="262" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">1. Stubbing</text>
<text x="100" y="280" text-anchor="middle" font-size="11" fill="currentColor">Tip hits unmelted metal</text>
</g>
<g transform="translate(240,30)">
<polygon points="80,20 120,20 100,198" fill="#D9534F" fill-opacity="0.25" />
<rect x="0" y="200" width="200" height="40" fill="#7F7F7F" fill-opacity="0.3" stroke="currentColor" />
<ellipse cx="100" cy="200" rx="45" ry="12" fill="#D9534F" fill-opacity="0.7" stroke="currentColor" />
<line x1="20" y1="100" x2="88" y2="199" stroke="#E6A23C" stroke-width="3" />
<text x="100" y="262" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">2. Continuous bridge</text>
<text x="100" y="280" text-anchor="middle" font-size="11" fill="currentColor">Tip submerged; stable bridge</text>
</g>
<g transform="translate(460,30)">
<polygon points="80,20 120,20 100,198" fill="#D9534F" fill-opacity="0.25" />
<rect x="0" y="200" width="200" height="40" fill="#7F7F7F" fill-opacity="0.3" stroke="currentColor" />
<ellipse cx="100" cy="200" rx="45" ry="12" fill="#D9534F" fill-opacity="0.7" stroke="currentColor" />
<line x1="20" y1="70" x2="72" y2="150" stroke="#E6A23C" stroke-width="3" />
<circle cx="80" cy="170" r="6" fill="#E6A23C" />
<text x="100" y="262" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">3. Droplet (globular)</text>
<text x="100" y="280" text-anchor="middle" font-size="11" fill="currentColor">Tip above pool; droplet falls</text>
</g>
</svg>

```mermaid
flowchart TD
    A["Observe wire-pool interaction"] --> B{"Wire tip behavior"}
    B -->|"Hits unmelted solid ahead of pool"| C["Stubbing"]
    B -->|"Stays inside pool"| D["Continuous bridge: stable"]
    B -->|"Melts above pool, droplets fall"| E["Droplet transfer"]
    C --> C1["Raise laser power or reduce wire feed speed"]
    C --> C2["Move tip into leading edge of pool"]
    E --> E1["Raise wire feed speed or lower laser intensity on wire"]
    E --> E2["Lower tip toward pool surface"]
    D --> D1["Hold parameters, monitor height and temperature"]
```

#### Wire Feed Direction

| Wire entry | Description | Characteristics |
| --- | --- | --- |
| Front (leading) | Wire approaches the pool from ahead of the laser in the travel direction | Commonly reported as the most stable arrangement [Unverified: study-dependent] |
| Side (lateral) | Wire approaches perpendicular to travel | Workable for straight tracks, but geometry shifts as travel direction changes relative to the wire |
| Rear (trailing) | Wire enters behind the beam | Generally reported as less stable, and rarely used [Unverified] |
| Coaxial or multi-beam | Wire is fed along the beam axis, with optics distributing the laser around it | Direction independent, so suited to arbitrary multi-axis toolpaths |

### System Architecture

#### Laser Sources

| Source | Typical wavelength | Notes |
| --- | --- | --- |
| Fiber laser | About 1.07 µm | Common; high efficiency, flexible fiber delivery |
| Disk laser | About 1.03 µm | High beam quality at high power |
| Direct diode laser | About 0.9 to 1.0 µm | Rectangular or top-hat spots possible; lower beam quality; widely used for cladding and multi-beam heads |
| Nd:YAG and CO$_2$ | 1.064 µm and 10.6 µm | Legacy; CO$_2$ has low metal absorptivity |
| Blue and green lasers | About 0.45 to 0.53 µm | Emerging; improve absorptivity on copper [Unverified: maturity varies] |

Typical power ranges from a few hundred watts in small and desktop-scale systems to several kilowatts in industrial systems. Some commercial machines use several low-power diode beams that converge on a central wire [Unverified: confirm current specifications of any given machine].

#### Optics and Beam-Wire Configurations

| Configuration | Description | Advantages | Limits |
| --- | --- | --- | --- |
| Single beam, lateral wire | One round or rectangular spot, wire from one side | Simple, inexpensive, flexible optics | Direction dependent; needs wire reorientation, a rotary head, or restricted toolpaths |
| Annular (ring) beam, coaxial wire | Optics reshape the beam into a ring around a central wire channel | Direction independent | Complex optics, delicate alignment, power distribution is sensitive |
| Multi-beam, coaxial wire | Several beams symmetrically arranged around the wire | Direction independent, relatively compact | Pool symmetry depends on beam balance |
| Rectangular or top-hat spot | Spot reshaped to a wide, uniform profile | Wider tracks, lower peak intensity on the wire, higher deposition rates | Wider pool changes wetting and overlap behavior |

The spot at the work plane is usually a few millimeters in diameter and is chosen to cover both the wire tip and the pool, commonly about two to four times the wire diameter [Unverified: system-dependent].

#### Wire Delivery

- **Spool and path:** wire is supplied on spools or drums and travels through a straightener, feeder, and liner to a guide tip at the head. Friction and bends in the liner affect feed stability.
- **Feeder:** push or push-pull feeders with encoders keep wire speed accurate. The feed rate is synchronized to travel speed so the wire-to-travel ratio is held constant through accelerations and corners.
- **Wire diameter:** commonly about 0.8 to 1.6 mm, with thinner wire used for small features and lower heat input [Unverified: varies by system].
- **Wire cast and helix:** residual curvature from spooling makes the tip wander off the commanded position. Straighteners and good guide tips compensate.
- **Hot wire:** an electric current passes through the wire between two contact points (or between the wire and the workpiece). Resistive heating warms the wire before it enters the pool, so the laser has to supply less energy for the same feed rate. The electrical heating power is:

$$P_{el} = \frac{I^2 \rho_e L}{A_w}$$

where $I$ is current, $\rho_e$ is electrical resistivity of the wire (which rises with temperature), $L$ is the heated length, and $A_w$ is the wire cross-section area. Hot wire can raise deposition rate and efficiency, but it adds a risk of arcing if the wire loses contact with the pool [Unverified: benefits depend on alloy and setup].

#### Atmosphere Control

| Approach | Description | Typical use |
| --- | --- | --- |
| Local shielding | Inert gas flows from the head onto the pool | Steels, stainless steels, nickel alloys |
| Trailing shield | Gas shoe covering hot solidified metal behind the pool | Titanium and other moderately reactive alloys in open air |
| Inert chamber or glovebox | Sealed enclosure purged to low oxygen and moisture | Titanium, zirconium, refractory and highly reactive alloys |

Titanium picks up oxygen and nitrogen when hot, which embrittles it. Shielding is typically needed until the metal cools below a threshold on the order of 400 to 600 °C [Unverified: specification-dependent].

#### Motion Systems

- **Gantry:** Cartesian motion with a tilt-rotate table, suited to large and accurate builds.
- **Robot arm:** flexible 6-axis reach and large envelopes, with lower absolute accuracy that is often corrected by calibration or sensing.
- **Positioner:** tilt-rotate tables or headstock-tailstock fixtures keep the deposition direction near the local gravity and surface normal.
- **Hybrid additive-subtractive machine:** deposition and milling in one machine, so surfaces can be machined between deposition stages.

#### Monitoring and Control

| Sensor | Measures | Use |
| --- | --- | --- |
| Coaxial or side melt pool camera | Pool width, shape, intensity | Laser power or speed adjustment |
| Pyrometer | Pool or surface temperature | Interlayer temperature control |
| Laser line scanner or height sensor | Layer height and profile | Z-increment correction, wire feed adjustment |
| Wire feed monitoring | Feed motor current or torque, wire speed | Detecting stubbing, buckling, or liner friction |
| Wire position camera | Wire tip location relative to the pool | Verifying tip alignment |
| Electrical contact sensing (hot wire systems) | Wire-pool contact | Detecting loss of the liquid bridge |
| Oxygen and humidity sensors | Atmosphere quality | Chamber purge verification |

### Process Physics

#### Mass Balance and Track Geometry

The wire is a solid feedstock of known diameter $d_w$, so the deposited mass rate follows directly from wire feed speed $v_w$:

$$A_w = \frac{\pi d_w^2}{4}, \qquad \dot m = \eta_m \rho A_w v_w$$

where $\rho$ is wire density and $\eta_m$ is material utilization (near 1 for wire). The cross-sectional area of a track at travel speed $v$ is:

$$A_{track} = \eta_m A_w \frac{v_w}{v} = \eta_m A_w R_f$$

where $R_f = v_w/v$ is the wire-to-travel ratio, the single most important geometric control variable. Approximating a single track as a parabolic cap of width $w$ and height $h$ gives $A_{track} = \tfrac{2}{3}wh$, so:

$$h \approx \frac{3A_{track}}{2w}$$

For a single-track wall of width $w$, the layer height is approximately $\Delta z \approx A_{track}/w$. For a flat layer made of parallel tracks with center spacing $s$, it is approximately $\Delta z \approx A_{track}/s$.

For parabolic profiles, an equal-area overlap model fills the valleys between neighboring tracks when $s = \tfrac{2}{3}w$. Another common model, the tangent overlapping model from the arc-based literature, gives $s \approx 0.738w$ [Unverified: validity for laser wire tracks depends on wetting]. Practical overlap is tuned experimentally.

#### Energy Balance

The minimum power needed to melt the wire at the commanded feed rate is:

$$P_{melt} = \dot m\left[\bar c_p(T_m - T_0) + L_f\right]$$

where $\bar c_p$ is the mean specific heat, $T_m$ is the melting temperature, $T_0$ is the starting temperature, and $L_f$ is the latent heat of fusion. The actual laser power must also form the pool, melt part of the substrate, and cover losses:

$$P \approx \frac{P_{melt}}{\eta_a f_w}$$

where $\eta_a$ is the absorptivity and $f_w$ is the fraction of absorbed energy that ends up melting the wire. The remainder conducts into the workpiece, melts substrate, or is lost to radiation and convection [Inference: $f_w$ depends heavily on head configuration, pool size, and travel speed]. The linear energy and energy per unit mass are:

$$E_l = \frac{P}{v}, \qquad E_m = \frac{P}{\dot m}$$

Typical laser wire linear energy is on the order of tens to a few hundred J/mm, lower than arc-based processes, which often run higher [Unverified: parameter-dependent].

#### Transfer Stability

Stable transfer requires the wire to melt at the same rate it is fed while its tip remains in the pool.

- Feed speed too high for the available heat: the tip reaches cold metal and **stubs**.
- Feed speed too low or energy on the wire too high: the tip melts above the pool and **droplets** form.
- Between those limits lies a window that widens with a well-positioned tip, sufficient pool volume, and sensible wire angle.

Tip position matters as much as power. A tip in the leading part of the pool, at a height just above or within the surface, tolerates more variation than one hovering above the pool [Unverified: reported experimentally, magnitudes vary by setup].

#### Wetting, Humping, and Surface Tension

The track edge meets the substrate at a contact (wetting) angle. A high contact angle indicates poor wetting, which raises the risk of lack of fusion at track edges. At high travel speed the pool elongates and narrows, and surface tension can drive periodic bulging known as humping. Surface-active elements such as oxygen and sulfur change surface tension gradients and thus the thermocapillary (Marangoni) flow in the pool.

#### Thermal Field and Heat Accumulation

Heat conducts into the substrate and previous layers while the part grows. In thin walls and small features the heat cannot escape quickly, so interlayer temperature rises, the pool grows, and the track widens and sags unless corrected by dwell times, power reduction, or alternating deposition locations. Interlayer temperature is therefore a controlled quantity, usually via pyrometer feedback or dwell scheduling.

#### Solidification and Microstructure

Two local quantities set solidification morphology and scale: the thermal gradient $G$ at the liquidus and the solidification front velocity $R$. The ratio $G/R$ governs morphology (planar, cellular, columnar dendritic, equiaxed), and the product $G\cdot R$ is the cooling rate that governs scale. Primary dendrite arm spacing scales approximately as:

$$\lambda_1 \propto G^{-1/2}R^{-1/4}$$

[Inference: exponents are alloy- and model-dependent]. Typical results include epitaxial columnar grains growing across layers, layer-wise banding from reheating, and direction-dependent properties.

#### Wire Feed Mechanics

A pushed wire can buckle between feeder and guide tip. The Euler critical load for a column of unsupported length $L$ is:

$$F_{cr} = \frac{\pi^2 E I}{(K L)^2}, \qquad I = \frac{\pi d_w^4}{64}$$

where $E$ is Young's modulus, $I$ is the second moment of area, and $K$ is the end-condition factor. The critical load falls with the square of free length and rises steeply with wire diameter ($d_w^4$), so thin wire needs short unsupported spans and low-friction liners.

### Process Parameters

| Parameter | Typical range | Primary effect |
| --- | --- | --- |
| Laser power | About 0.5 to 6 kW | Pool size, wire melting capacity, dilution |
| Spot diameter at work plane | About 1.5 to 5 mm | Track width, intensity on wire, resolution |
| Wire diameter | About 0.8 to 1.6 mm | Deposition rate, track size, heat required |
| Wire feed speed | About 0.5 to 6 m/min | Deposition rate, track area |
| Travel speed | About 3 to 30 mm/s | Heat input, track area, cooling rate |
| Wire-to-travel ratio $R_f$ | Often about 1.5 to 6 | Track cross-section area |
| Wire feed angle | About 20 to 60 degrees to the surface | Transfer stability, tip position |
| Wire tip position | Leading part of pool, near the beam | Bridge stability |
| Layer height | About 0.3 to 1.5 mm | Build rate, surface finish, standoff stability |
| Overlap | About 30 to 50 percent of track width | Layer flatness, void risk |
| Shielding gas flow | About 10 to 30 L/min | Oxidation protection, pool disturbance |
| Hot wire current | About 50 to 200 A, where used | Preheating, deposition rate |
| Interlayer temperature or dwell | Seconds to minutes, or a target temperature | Heat accumulation, microstructure |

[Unverified: representative literature ranges that vary widely with machine, optics, and alloy. Use as screening values and confirm with trials.]

Typical deposition rates for laser wire systems are on the order of a few tenths of a kilogram per hour to a couple of kilograms per hour, and higher with high power and hot wire [Unverified].

**Process window regimes**

| Regime | Typical cause | Observed result |
| --- | --- | --- |
| Insufficient energy | Low power or high wire speed | Stubbing, poor fusion, lack of fusion |
| Optimal window | Balanced power, wire speed, travel speed, tip position | Continuous bridge, dense, uniform tracks |
| Excess energy | High power or low speed | Droplet transfer, large pool, dilution, sagging, distortion |
| Excess wire | High wire speed at fixed power | Tall narrow beads, voids, buckling |

```mermaid
flowchart LR
    P["Laser power"] --> HI["Heat input and pool size"]
    V["Travel speed"] --> HI
    V --> RF["Wire-to-travel ratio"]
    WF["Wire feed speed"] --> RF
    RF --> AT["Track cross-section area"]
    HI --> TR["Wire transfer stability"]
    WF --> TR
    TP["Wire tip position and angle"] --> TR
    AT --> GEO["Track height and width"]
    HI --> GEO
    HI --> TG["Thermal gradient and solidification rate"]
    TG --> MS["Microstructure and anisotropy"]
    TR --> Q["Bond quality and defects"]
    GEO --> Q
    MS --> Q
```

### Feedstock and Materials

Most laser wire feedstock is standard welding or cladding wire, available in many alloys with certified chemistry and lot traceability.

| Alloy family | Common wire examples | LW-DED notes |
| --- | --- | --- |
| Carbon and low-alloy steels | ER70S-6 and similar | Forgiving, low cost, used for large structures and repair |
| Stainless steels | ER308L, ER316L, duplex grades | Widely used; watch ferrite balance and heat accumulation |
| Titanium alloys | ERTi-5 (Ti-6Al-4V), ERTi-2 | Common for aerospace structures; needs strong shielding; columnar prior-beta grains |
| Nickel alloys | IN625 (ERNiCrMo-3), IN718 (ERNiFeCr-2) | IN625 deposits readily; IN718 shows segregation and Laves phase and needs heat treatment |
| Aluminum alloys | ER4043, ER5356, and others | Difficult: low absorptivity at 1 µm, hydrogen porosity, oxide films, hot cracking in some compositions |
| Copper alloys | Aluminum bronzes, other Cu wires | Difficult because of high reflectivity and conductivity at near-infrared wavelengths |
| Tool and hard-facing alloys | H13-type wire, cobalt-base and flux-cored wires | Hard grades risk cold cracking; preheat and tempering are common |
| Dissimilar and graded builds | Two wires fed at controlled ratios | Compositions can be graded; some pairings form brittle intermetallics |

**Feedstock considerations**

- **Surface condition:** drawing lubricants, moisture, and oxide films cause porosity and spatter. Cleaning, dry storage, and protected spooling matter, especially for titanium and aluminum.
- **Dimensional tolerance:** diameter variation changes the volume fed per unit length, so a tight tolerance supports accurate geometry.
- **Spool quality:** layer winding and residual cast affect feed stability and tip position.
- **Alloy availability:** only alloys that can be drawn into wire are available. Brittle or high-strength alloys (including some high gamma-prime nickel superalloys) are harder to obtain as wire than as powder [Unverified: availability varies by supplier].
- **Alloying flexibility:** in-situ alloying is limited compared with powder feeding unless multiple wires are fed together.
- **Cost:** wire is generally cheaper per kilogram than atomized powder, and nearly all of it ends up in the part.

### Toolpath and Build Strategy

- **Slicing:** planar layers are standard. Non-planar and conformal slicing is used on curved surfaces or to reduce stair-stepping.
- **Directional dependence:** with a lateral wire feed, the wire must stay on the leading side. The head or the part is rotated as the toolpath changes direction, or the path is restricted to preferred directions. Coaxial optics remove this constraint.
- **Walls:** a single-track wall has a thickness set by track width. Wider walls use oscillation (weaving), multiple tracks with overlap, or contour plus infill.
- **Fill patterns:** contour passes with raster, offset, or spiral infill. Rotating the raster direction between layers improves uniformity.
- **Start sequence:** the laser turns on first so a pool forms, then the wire advances into it. Starting the wire early causes stubbing.
- **End sequence:** the wire stops and retracts slightly before the laser ramps down, which prevents the wire from freezing into the solidifying pool.
- **Corners and turns:** deceleration changes deposition per unit length. Because wire feed is synchronized to travel speed, tracks remain consistent, but heat input per length still rises at slow corners, so laser power is often modulated with speed.
- **Start and stop points:** staggered between layers to prevent stacked humps.
- **Height control:** the Z-increment must match the actual layer growth. Mismatch changes the standoff, tip position, and spot size. Height sensing and adaptive adjustment of wire feed or Z-increment correct drift.
- **Overhangs:** limited to small angles from vertical. Larger overhangs use part or head tilting, support, or hybrid machining.
- **Heat management:** dwell times, alternating deposition locations, and temperature-triggered pauses limit heat accumulation.

**Repair workflow**

1. Inspect and 3D scan the damaged part.
2. Define the repair volume and machine away damaged material, leaving smooth transitions.
3. Select a compatible wire, usually the base alloy or a matched composition.
4. Generate a toolpath from the scan and deposit with a small excess allowance.
5. Stress relieve or heat treat as the alloy and application require.
6. Machine to final dimensions and inspect.

### Defects and Mitigations

| Defect or symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Stubbing | Insufficient heat for feed speed, tip ahead of pool | Raise power, reduce feed speed, reposition tip |
| Droplet transfer and spatter | Excess energy on wire, tip above pool, low feed speed | Lower intensity on wire, lower the tip, raise feed speed |
| Lack of fusion | Low energy, tall narrow beads, inadequate overlap | Raise power or lower speed, adjust overlap and $R_f$ |
| Porosity | Wire surface contamination, moisture, hydrogen (aluminum), shielding turbulence | Clean and dry wire, tune gas flow, control atmosphere |
| Solidification or liquation cracking | Wide freezing range, restraint, segregation | Preheat, change wire composition, lower heat input, revise path |
| Strain-age cracking | Precipitation-hardening nickel alloys during post-build heat treatment | Controlled heating schedules [Unverified: alloy-specific] |
| Cold cracking | Hard martensitic structures in tool steels | Preheat, interpass temperature control, tempering |
| Oxidation or discoloration | Inadequate shielding of hot metal | Trailing shield, chamber atmosphere |
| Geometry drift (wall widening, sagging) | Heat accumulation, Z-increment mismatch | Dwell times, power reduction, height feedback |
| Humps and craters at start and stop | Transient pool and wire conditions | Ramp laser and feed, stagger start points |
| Wire buckling or feed instability | Friction in liner, long unsupported span, stubbing | Short free length, low-friction liner, feed monitoring |
| Wavy surface | Track-to-track variation, transfer instability | Stabilize transfer, adjust overlap, plan machining allowance |
| Low absorptivity (aluminum, copper) | Reflective surface at near-infrared wavelengths | Higher power, shorter wavelength lasers, surface preparation [Unverified] |

### Residual Stress and Distortion

Local heating and constrained cooling leave tensile residual stress near the top of the deposit. For fully constrained thermal contraction, the elastic upper bound is:

$$\sigma \approx E\alpha\Delta T$$

where $E$ is Young's modulus, $\alpha$ is the coefficient of thermal expansion, and $\Delta T$ is the temperature drop. Real stress cannot exceed local yield strength, so this is only an upper bound for illustration.

**Mitigation**

- Preheat the substrate or hold a controlled interpass temperature.
- Alternate deposition zones and directions to balance stresses.
- Use thick, stiff substrates, and keep the part clamped until stress relief.
- Apply stress relief heat treatment before cutting the part from the base plate.
- Use in-process rolling or peening where available [Unverified: equipment-dependent].

### Post-Processing

- **Stress relief:** commonly performed before removing the part from its base plate and before machining that would release stress.
- **Hot isostatic pressing (HIP):** closes internal porosity and lack-of-fusion voids that are not connected to the surface.
- **Heat treatment:** annealing, solution and aging, or tempering as alloy and application require. Schedules must be validated on the as-deposited microstructure, which differs from wrought material.
- **Machining:** as-built walls are wavy, so a machining allowance of about one to a few millimeters per surface is typical [Unverified: depends on part size and process stability].
- **Surface finishing:** polishing, peening, or chemical treatments on functional surfaces.
- **Inspection:** dimensional scanning, dye-penetrant, radiography or CT, ultrasonic testing, and metallography.

### Applications

| Application | Description | Why LW-DED fits |
| --- | --- | --- |
| Large near-net-shape parts | Aerospace brackets and frames, pressure vessel components | High material efficiency, large builds, low feedstock cost |
| Repair and remanufacturing | Dies, molds, shafts, turbine components, rails | Adds only the missing material onto existing parts |
| Feature addition | Bosses, flanges, and ribs on forgings and castings | Reduces machining waste on hybrid preforms |
| Coatings and cladding | Wear- and corrosion-resistant overlays | Metallurgical bond, controlled dilution |
| Marine, energy, oil and gas | Large steel and nickel-alloy components | Wire availability, lower cost, large scale |
| Graded and dissimilar structures | Composition varied along the build with two wires | Dual-wire feeding allows compositional change |
| Tooling | Hard-faced and repaired tooling | Local property tailoring |

### Process Comparison

| Criterion | LW-DED | LP-DED | Arc-based wire DED (WAAM) | Electron beam wire DED | LPBF |
| --- | --- | --- | --- | --- | --- |
| Feedstock | Wire | Powder | Wire | Wire | Powder |
| Heat source | Laser | Laser | Electric arc | Electron beam in vacuum | Laser |
| Material utilization | Very high | Moderate, depends on catchment | Very high | Very high | High with powder recycling |
| Deposition rate | Moderate | Moderate | High | High | Low to moderate |
| Feature resolution | Millimeter scale | Millimeter scale | Coarser | Coarser | Fine, sub-millimeter |
| As-built surface | Wavy, needs machining | Rough | Roughest | Rough | Smoother |
| Heat input | Lower, well controlled | Lower | Higher | Moderate | Very localized |
| Atmosphere | Inert gas or chamber | Inert gas or chamber | Shielding gas or chamber | Vacuum | Inert chamber |
| Alloy availability | Limited to drawn wires | Broad | Limited to wires | Limited to wires | Broad |
| Multi-material | Limited, dual wire | Excellent | Limited | Limited | Limited |
| Repair on existing parts | Good | Excellent | Good | Limited by vacuum chamber | Difficult |
| Equipment cost | Moderate to high | High | Lower | High | High |
| Powder hazards | None | Combustible dust, handling | None | None | Combustible dust, handling |

Rankings are generalizations and vary by machine, alloy, and parameters.

### Qualification and Standards

| Standard or guide | Scope |
| --- | --- |
| ISO/ASTM 52900 | General additive manufacturing terminology and process categories |
| ASTM F3187 | Guide for directed energy deposition of metals |
| AWS D20.1 | Specification for fabrication of metal components using additive manufacturing |
| NASA-STD-6030 | Additive manufacturing requirements for spaceflight systems |
| AWS A5 filler metal specifications (e.g., A5.9 stainless, A5.14 nickel, A5.16 titanium, A5.18 carbon steel) | Wire chemistry and classification |

[Unverified: confirm current editions and applicability for your industry and customer.]

Qualification typically covers frozen parameter sets, wire lot and chemistry traceability, machine calibration records, witness coupons built with parts, mechanical testing in several orientations, chemistry checks (including oxygen, nitrogen, and hydrogen for titanium), microstructure and porosity evaluation, and nondestructive testing of finished parts.

### Safety

- **Laser radiation:** industrial DED lasers are Class 4. Use interlocked enclosures and wavelength-rated eyewear. Specular reflections from the wire and the pool can redirect the beam, so enclosure design must account for them.
- **Wire handling:** cut wire ends are sharp, and feeders and rollers present pinch points. Do not handle wire near a running feeder.
- **Fume and particulates:** use extraction and filtration. Alloys containing nickel, cobalt, or chromium have specific exposure limits, so consult safety data sheets.
- **Inert gas hazard:** argon displaces oxygen. Chambers and enclosed spaces need oxygen monitoring and entry procedures.
- **Fire:** titanium and aluminum fines and swarf can burn. Keep Class D extinguishing media available and avoid ignition sources.
- **Hot parts and spatter:** wear protective equipment and let parts cool before handling.
- **Electrical safety:** hot wire systems carry current in the wire and contact tubes, so follow lockout and insulation procedures.

### Worked Calculation

The script computes wire cross-section, track area, track height, deposition rate, minimum melt power, estimated laser power, linear energy, laser energy per kilogram, and the wire speed needed for a target layer height. It is an illustrative first-order sketch for a Ti-6Al-4V wire. Real behavior varies with machine, optics, wire, and atmosphere.

**Example**

```python
import math


def wire_track_metrics(d_wire_mm, wire_speed_mm_s, travel_mm_s,
                       width_mm, density_g_cm3):
    wire_area = math.pi * d_wire_mm ** 2 / 4.0            # mm^2
    ratio = wire_speed_mm_s / travel_mm_s                 # wire-to-travel ratio
    area = wire_area * ratio                              # mm^2, track area
    height = 3.0 * area / (2.0 * width_mm)                # mm, parabolic cap
    vol_rate_cm3_h = wire_area * wire_speed_mm_s * 3.6    # 1 mm^3/s = 3.6 cm^3/h
    mass_rate_g_h = vol_rate_cm3_h * density_g_cm3
    return wire_area, ratio, area, height, vol_rate_cm3_h, mass_rate_g_h


def melt_power_w(mass_rate_g_h, cp_j_kg_k, t_melt_c, t0_c, latent_j_kg):
    mdot_kg_s = mass_rate_g_h / 3600.0 / 1000.0
    return mdot_kg_s * (cp_j_kg_k * (t_melt_c - t0_c) + latent_j_kg)


def wire_speed_for_height(d_wire_mm, travel_mm_s, width_mm, height_mm):
    wire_area = math.pi * d_wire_mm ** 2 / 4.0
    area = 2.0 * width_mm * height_mm / 3.0
    return area * travel_mm_s / wire_area


if __name__ == "__main__":
    d_w = 1.2        # mm wire diameter
    v_w = 25.0       # mm/s wire feed speed (1.5 m/min)
    v = 10.0         # mm/s travel speed
    w = 4.0          # mm track width (assumed)
    rho = 4.43       # g/cm^3 (Ti-6Al-4V)

    a_w, ratio, area, h, vol_h, mass_h = wire_track_metrics(d_w, v_w, v, w, rho)
    p_melt = melt_power_w(mass_h, cp_j_kg_k=700.0, t_melt_c=1650.0,
                          t0_c=25.0, latent_j_kg=290000.0)

    eta_a = 0.40     # absorptivity (assumed)
    f_w = 0.30       # fraction of absorbed energy melting the wire (assumed)
    p_laser = p_melt / (eta_a * f_w)

    print(f"Wire cross-section:        {a_w:.3f} mm^2")
    print(f"Wire-to-travel ratio:      {ratio:.2f}")
    print(f"Track area:                {area:.3f} mm^2")
    print(f"Track height (parabolic):  {h:.3f} mm")
    print(f"Volume deposition rate:    {vol_h:.2f} cm^3/h")
    print(f"Mass deposition rate:      {mass_h:.1f} g/h")
    print(f"Min. melt power (wire):    {p_melt:.1f} W")
    print(f"Estimated laser power:     {p_laser:.0f} W")
    print(f"Linear energy:             {p_laser / v:.1f} J/mm")
    print(f"Laser energy per mass:     {p_laser / 1000.0 / (mass_h / 1000.0):.2f} kWh/kg")
    print(f"Pure deposition time for 50 cm^3: {50.0 / vol_h:.2f} h")

    vw_target = wire_speed_for_height(d_w, v, w, 1.0)
    print(f"Wire speed for 1.0 mm layer: {vw_target:.2f} mm/s ({vw_target * 0.06:.2f} m/min)")
```

**Output**

```plaintext
Wire cross-section:        1.131 mm^2
Wire-to-travel ratio:      2.50
Track area:                2.827 mm^2
Track height (parabolic):  1.060 mm
Volume deposition rate:    101.79 cm^3/h
Mass deposition rate:      450.9 g/h
Min. melt power (wire):    178.8 W
Estimated laser power:     1490 W
Linear energy:             149.0 J/mm
Laser energy per mass:     3.30 kWh/kg
Pure deposition time for 50 cm^3: 0.49 h
Wire speed for 1.0 mm layer: 23.58 mm/s (1.41 m/min)
```

**Practical notes**

- The minimum melt power covers only heating and melting the wire. Real laser power is several times larger because of reflection, conduction into the workpiece, and pool formation.
- Absorptivity (0.40), the wire-melting fraction (0.30), track width (4.0 mm), and the thermophysical values are assumed. Calibrate them against measured tracks.
- The pure deposition time ignores travel moves, dwell times, laser-off segments, and start and stop effects, which add substantially to real build time.
- The parabolic height estimate describes a single isolated track. Stacked layers need the overlap-based layer height $A_{track}/s$ and sensor feedback to hold height.

**Conclusion**

Laser Wire DED builds metal parts by feeding wire into a laser-generated melt pool. It offers very high material utilization, low-cost standard feedstock, no powder handling hazards, and lower and better-controlled heat input than arc-based wire processes. The tradeoffs are coarse resolution, wavy as-built surfaces, a narrower alloy palette than powder processes, and a dependence on stable wire-pool interaction, where the wire-to-travel ratio, tip position, and heat input must stay inside the bridging window. Reliable results rely on tuned transfer parameters, controlled atmospheres for reactive alloys, thermal management, post-build heat treatment and machining, and thorough qualification.

**Related Topics**

- Laser powder DED and powder catchment efficiency
- Wire Arc Additive Manufacturing (WAAM)
- Electron beam wire DED
- Hot wire laser cladding
- Coaxial wire feeding optics and multi-beam heads
- Melt pool and wire-feed monitoring and closed-loop control
- Dual-wire feeding for functionally graded materials
- Non-planar and multi-axis toolpath planning
- Interlayer temperature control and heat accumulation
- Residual stress measurement and distortion prediction
- Heat treatment and HIP for DED materials
- Qualification and nondestructive testing of DED parts