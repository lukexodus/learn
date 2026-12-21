## Wire Arc Additive Manufacturing


### Overview

Wire Arc Additive Manufacturing (WAAM) is an additive manufacturing process in which an electric arc melts a metal wire and deposits it track by track and layer by layer onto a substrate. The arc is the heat source and the wire is the feedstock. A robot or gantry moves the torch relative to the workpiece, and each solidified bead forms the foundation for the next one. ISO/ASTM 52900 places the process in the Directed Energy Deposition (DED) category, which covers processes that fuse material by melting it as it is deposited. Newer terminology revisions label the arc-based branch DED-Arc [Unverified: confirm the current designation].

WAAM adapts established arc welding technology, so it uses commodity welding power sources, welding wire, and industrial robots. Related names include arc-based DED, wire-arc DED, Gas Metal Arc Additive Manufacturing, and process-specific names such as CMT-based additive manufacturing. The vocabulary varies by vendor and region.

Three neighboring processes are often confused with it:

- **Laser wire DED:** a laser melts the wire, giving lower heat input and finer features but a more expensive heat source.
- **Electron beam wire DED:** an electron beam in vacuum melts the wire, giving a very clean atmosphere but a size limit set by the vacuum chamber.
- **Laser powder DED:** a laser melts powder blown into the pool, giving finer resolution and graded compositions but lower deposition rates and powder handling hazards.

**Key Points**

- WAAM has some of the highest deposition rates of any metal AM process, from a few hundred g/h to several kg/h and above [Unverified: process- and machine-dependent].
- Material utilization is very high, often close to 100 percent, because the wire goes straight into the pool.
- Equipment is inexpensive compared with laser or electron beam systems because it reuses welding power sources, wire feeders, torches, and robots.
- Feature resolution is coarse. Bead widths are typically several millimeters and as-built surfaces are wavy, so near-net-shape parts are machined to final dimensions.
- Heat input is high, so heat accumulation, residual stress, distortion, and anisotropy are central engineering concerns.
- The arc process (GMAW, GTAW, or PAW) determines deposition rate, heat input, spatter, and the alloys that can be built.
- Reactive alloys such as titanium need inert-gas shielding well beyond the torch nozzle, using trailing shields or a purged chamber.
- Parts are normally stress relieved or heat treated, machined, and inspected, and critical parts need qualification and nondestructive testing.

### Arc Process Variants

| Variant | Arc and electrode | Role of the wire | Typical deposition rate | Strengths | Limits |
| --- | --- | --- | --- | --- | --- |
| Gas Metal Arc Welding (GMAW), spray or pulsed | Arc between a consumable wire electrode and the workpiece, usually DC electrode positive | Electrode and filler at once | About 2 to 6 kg/h [Unverified] | High rate, simple equipment, wide alloy availability | High heat input, spatter in some modes, wire feed and current are coupled |
| GMAW low-heat variants (CMT, STT, RMD, controlled short circuit) | Digitally controlled short-circuit transfer, sometimes with wire retraction | Electrode and filler | About 0.5 to 3 kg/h [Unverified] | Low heat input, low spatter, good for thin walls and distortion control | Lower rate, proprietary names and waveforms |
| Tandem or double-wire GMAW | Two wires and arcs share one pool | Electrode and filler | Several kg/h up to above 10 kg/h [Unverified] | Highest rates for large structures | Complex tuning, large pool, high heat input |
| Gas Tungsten Arc Welding (GTAW), cold wire | Non-consumable tungsten electrode, wire fed separately | Filler only | About 0.3 to 2 kg/h [Unverified] | Stable clean arc, independent control of heat and wire, good for Ti, Ni, stainless | Lower rate, wire placement sensitivity, tungsten inclusion risk |
| GTAW, hot wire | Wire preheated by resistive current | Filler only | About 1 to 4 kg/h [Unverified] | Higher rate than cold wire at similar heat input | Arcing risk if the wire loses pool contact |
| Plasma Arc Welding (PAW) | Constricted plasma arc from a non-consumable electrode, wire fed separately | Filler only | About 1 to 5 kg/h [Unverified] | Stable arc at low current, high energy density, good for Ti | More complex torch, consumables, direction-dependent lateral wire feed |
| Hybrid arc plus laser or interpass cold work | Arc with a laser assist or rolling, peening, or ultrasonic treatment | Varies | Varies | Improved stability, grain refinement, lower distortion | Added equipment and integration complexity |

**Polarity and cleaning action.** GTAW and PAW on steel, nickel, and titanium usually use DC electrode negative, which puts most of the heat into the workpiece. Aluminum needs AC or variable-polarity operation, where the electrode-positive half cycle breaks up the tenacious oxide layer. GMAW normally uses DC electrode positive for stable metal transfer.

### Process Principle

An arc forms between the electrode and the workpiece and melts both the wire and a shallow layer of the underlying material. The two combine into a molten pool. When the torch moves on, the trailing edge of the pool solidifies into a bead that is partly fused into the layer below. Shielding gas flows around the arc and pool to prevent oxidation and nitrogen pickup. Layers are stacked, usually with the torch raised by one layer height between layers, and the part grows upward.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" width="100%" role="img" aria-label="GMAW-type WAAM torch, arc, melt pool and deposited wall (svg_diagram)">
<title>GMAW-type WAAM torch and deposited wall (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">GMAW-type WAAM torch and deposited wall (svg_diagram)</text>
<polygon points="300,44 400,44 385,150 315,150" fill="#7F7F7F" fill-opacity="0.3" stroke="currentColor" stroke-width="1.5" />
<rect x="343" y="150" width="14" height="30" fill="#7F7F7F" fill-opacity="0.6" stroke="currentColor" />
<line x1="350" y1="34" x2="350" y2="268" stroke="#E6A23C" stroke-width="3" />
<polygon points="345,266 355,266 374,292 326,292" fill="#D9534F" fill-opacity="0.5" />
<line x1="322" y1="156" x2="292" y2="262" stroke="#3B7DD8" stroke-width="2" marker-end="url(#wa_blue)" />
<line x1="378" y1="156" x2="408" y2="262" stroke="#3B7DD8" stroke-width="2" marker-end="url(#wa_blue)" />
<rect x="90" y="340" width="520" height="40" fill="#7F7F7F" fill-opacity="0.3" stroke="currentColor" />
<rect x="190" y="324" width="150" height="16" rx="8" fill="#4F81BD" fill-opacity="0.55" stroke="currentColor" />
<rect x="190" y="308" width="150" height="16" rx="8" fill="#4F81BD" fill-opacity="0.55" stroke="currentColor" />
<rect x="190" y="292" width="150" height="16" rx="8" fill="#4F81BD" fill-opacity="0.55" stroke="currentColor" />
<ellipse cx="352" cy="298" rx="30" ry="12" fill="#D9534F" fill-opacity="0.7" stroke="currentColor" />
<ellipse cx="352" cy="312" rx="58" ry="24" fill="none" stroke="currentColor" stroke-dasharray="5 4" />
<line x1="190" y1="270" x2="270" y2="270" stroke="currentColor" stroke-width="2" marker-end="url(#wa_arrow)" />
<text x="230" y="260" text-anchor="middle" font-size="12" fill="currentColor">Travel direction</text>
<line x1="360" y1="180" x2="572" y2="180" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="390" y1="292" x2="572" y2="292" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="560" y1="180" x2="560" y2="292" stroke="currentColor" marker-start="url(#wa_arrow)" marker-end="url(#wa_arrow)" />
<text x="568" y="240" font-size="12" fill="currentColor">CTWD</text>
<text x="420" y="80" font-size="12" fill="currentColor">Gas nozzle</text>
<line x1="418" y1="77" x2="396" y2="77" stroke="currentColor" />
<text x="420" y="175" font-size="12" fill="currentColor">Contact tip</text>
<line x1="418" y1="172" x2="358" y2="172" stroke="currentColor" />
<text x="40" y="100" font-size="12" fill="currentColor">Wire (consumable electrode)</text>
<line x1="205" y1="97" x2="349" y2="97" stroke="currentColor" />
<text x="285" y="215" text-anchor="end" font-size="12" fill="currentColor">Shielding gas</text>
<line x1="288" y1="212" x2="302" y2="212" stroke="currentColor" />
<text x="430" y="284" font-size="12" fill="currentColor">Arc</text>
<line x1="428" y1="281" x2="372" y2="281" stroke="currentColor" />
<text x="430" y="314" font-size="12" fill="currentColor">Melt pool</text>
<line x1="428" y1="311" x2="382" y2="303" stroke="currentColor" />
<text x="410" y="333" font-size="11" fill="currentColor">Dashed oval: heat-affected zone</text>
<text x="180" y="312" text-anchor="end" font-size="12" fill="currentColor">Deposited layers</text>
<line x1="184" y1="309" x2="190" y2="309" stroke="currentColor" />
<text x="100" y="364" font-size="12" fill="currentColor">Substrate</text>
</svg>

The contact-tip-to-work distance (CTWD) is the distance from the contact tip to the workpiece surface. It sets the wire stick-out, the arc length, and the electrical resistance heating of the wire. In GMAW it also couples to the welding current, because a constant-voltage source reacts to CTWD changes by changing the current.

```mermaid
flowchart TD
    A["CAD model or damaged-part scan"] --> B["Process planning: slicing, toolpath, bead model, parameter set"]
    B --> C["Cell preparation: substrate, wire, gas, fixturing, inert shield if needed"]
    C --> D["Calibration: torch tool center point, arc length, test bead"]
    D --> E["Deposition: synchronized arc, wire feed, and motion"]
    E --> F["Monitoring: arc signals, interpass temperature, bead height"]
    F -->|"Adaptive correction"| E
    E -->|"Layer complete"| G{"Interpass temperature at target?"}
    G -->|"No"| H["Dwell or active cooling"]
    H --> G
    G -->|"Yes"| E
    E -->|"Build complete"| I["Cool-down, stress relief, heat treatment"]
    I --> J["Machining and surface finishing"]
    J --> K["Inspection and qualification testing"]
```

### System Architecture

#### Power Source and Waveform Control

- **Inverter-based sources:** modern sources shape the current waveform at kHz rates. Synergic programs link wire feed speed, current, and voltage so that one setting (usually wire feed speed) selects a coordinated parameter set.
- **Pulsed current:** a high peak current detaches one droplet per pulse and a lower background current maintains the arc. Pulsing gives spray-like transfer at lower mean heat input.
- **Short-circuit-based variants:** the arc alternates between burning and shorting. Digital control of the short-circuit phase (including wire retraction in some systems) lowers current during the short and reduces spatter and heat input.
- **GTAW and PAW sources:** current is independent of wire feed. The wire is fed from a separate feeder, so arc power and deposition rate can be tuned independently.
- **Average power:** for pulsed or short-circuit waveforms the mean arc power is the time average of the instantaneous product, not the product of the mean voltage and mean current:

$$\bar P = \frac{1}{T}\int_0^T u(t)\,i(t)\,dt$$

#### Wire Feed and Torch

- **Feeder:** a push or push-pull feeder with encoder feedback holds wire speed accurate. Push-pull and robot-mounted feeders reduce feed fluctuation over long hose paths.
- **Wire diameter:** GMAW typically uses about 0.8 to 1.6 mm wire, with 1.2 mm common. GTAW and PAW wire may be about 0.8 to 2.4 mm [Unverified: process-dependent].
- **Wire quality:** wire cast, helix, surface cleanliness, and diameter tolerance affect arc stability and geometry. Residual spool curvature makes the wire tip wander in GTAW and PAW.
- **Torch:** water-cooled torches handle long duty cycles. Large builds need torches rated for continuous operation, because duty cycles in welding are normally intermittent.
- **Wire placement (GTAW and PAW):** lateral wire feeding makes the process direction-dependent unless the wire is rotated with the torch or a coaxial arrangement is used.

#### Shielding Gas and Atmosphere

| Gas | Typical use | Notes |
| --- | --- | --- |
| Argon | GTAW and PAW on all alloys, GMAW on aluminum and nickel, titanium in chambers | Stable arc, inert, low cost |
| Argon with 2 to 20 percent CO$_2$ | Carbon and low-alloy steels, GMAW | CO$_2$ improves wetting and penetration but raises spatter and oxidation at high levels |
| Argon with small O$_2$ addition | Stainless steels, GMAW | Stabilizes the arc and improves wetting |
| Argon with helium | Aluminum and copper alloys | Helium raises arc voltage and heat input, which improves fusion and can reduce porosity |
| Trailing shield and backing gas | Titanium and other reactive alloys | Argon covers hot solidified metal until it cools below its oxidation threshold |

| Approach | Description | Typical use |
| --- | --- | --- |
| Torch nozzle only | Gas from the torch shields the pool | Steel, stainless, aluminum, nickel in open air |
| Trailing shield | Extra gas shoe behind the torch | Moderately reactive alloys |
| Local or flexible inert chamber | Purged tent or enclosure around the build zone | Titanium and reactive alloys on large parts |
| Sealed inert chamber | Rigid chamber with oxygen monitoring | Titanium, zirconium, parts with strict oxygen limits |

Titanium picks up oxygen, nitrogen, and hydrogen when hot, which embrittles it. Surface color is a common practical indicator. Silver and light straw tones indicate acceptable shielding, while blue, gray, and white indicate increasing contamination. Chamber oxygen limits of tens of ppm are often specified [Unverified: specification-dependent].

#### Motion Systems

- **Six-axis robot arm:** the most common platform. It offers flexible torch orientation and reasonable reach, but absolute positioning accuracy is lower than a gantry and is usually improved by calibration.
- **Positioner:** a tilt-rotate table or headstock-tailstock keeps the deposition direction aligned with gravity and enables tilted walls and overhang strategies.
- **Gantry:** large Cartesian motion for very large parts, with high rigidity.
- **Hybrid additive-subtractive machine:** deposition head and milling spindle in one machine, so surfaces can be finished before they become inaccessible.
- **Mobile and multi-robot cells:** large structures may be built by several robots, or by robots mounted on rails.

#### Monitoring and Control

| Sensor | Measures | Use |
| --- | --- | --- |
| Arc voltage and current sensing | Arc length, transfer mode, stability | Detecting arc instability, CTWD drift, and defects |
| Infrared camera or pyrometer | Interpass and surface temperature | Dwell control, heat accumulation management |
| Laser line scanner | Bead and layer profile, layer height | Adaptive Z-increment and wire feed correction |
| Welding vision camera | Arc, pool, and wire tip | Operator observation, closed-loop width control |
| Oxygen and humidity sensors | Atmosphere quality | Chamber purge verification for reactive alloys |
| Wire feed monitoring | Motor current and speed | Detecting feed faults |

The commonly used control strategy is layer-by-layer: scan the last layer, compare the measured height with the plan, and adjust the next layer's wire feed speed, travel speed, or Z-increment to correct the error.

### Process Physics

#### Metal Transfer Modes

| Mode | Description | Typical conditions | Characteristics |
| --- | --- | --- | --- |
| Short-circuiting | Wire tip touches the pool, shorts, and transfers metal by surface tension | Low voltage, low current | Low heat input, can be spattery without waveform control |
| Globular | Large droplets, often larger than the wire diameter, fall under gravity | Intermediate current | Irregular, spatter prone, usually avoided |
| Spray | Fine droplets transfer in a stable axial stream | High current above a transition value, argon-rich gas | High rate and penetration, high heat input |
| Pulsed spray | One droplet per pulse at controlled peak current | Pulsed waveform | Spray stability at lower mean heat input |
| Controlled short circuit (CMT and similar) | Digitally controlled short-circuit cycle with low current during the short | Low-energy variants | Low spatter and heat input, good for thin walls |

For GMAW, the wire burn-off rate follows the classical relation:

$$v_w = \alpha I + \beta L_s I^2$$

where $I$ is current, $L_s$ is the electrical stick-out, $\alpha$ describes arc (anode) heating, and $\beta$ describes resistive heating of the stick-out. The constants depend on wire material and diameter. With a constant-voltage source this explains the self-regulating behavior of the arc: a longer CTWD lowers the current and a shorter one raises it.

#### Heat Input

The net heat transferred to the workpiece per unit bead length is:

$$Q = \eta_{arc}\frac{UI}{v}$$

where $U$ is arc voltage, $I$ is current, $v$ is travel speed, and $\eta_{arc}$ is the arc efficiency. Typical values are about 0.7 to 0.9 for GMAW, about 0.6 to 0.8 for GTAW, and about 0.5 to 0.8 for PAW [Unverified: depends on gas, waveform, and measurement method]. Heat input is a first-order descriptor only. Pool geometry also depends on arc pressure, gas composition, surface-active elements, and wire feed.

#### Mass Balance and Bead Geometry

The wire is a solid feedstock of known diameter $d_w$, so deposited volume follows directly from wire feed speed $v_w$ and travel speed $v$:

$$A_w = \frac{\pi d_w^2}{4}, \qquad A_{track} = A_w\frac{v_w}{v} = A_wR_f$$

where $R_f = v_w/v$ is the wire-to-travel ratio. The volume and mass deposition rates are:

$$\dot V = A_wv_w, \qquad \dot m = \rho A_wv_w$$

Approximating a single bead as a parabolic cap of width $w$ and height $h$ gives $A_{track} = \tfrac{2}{3}wh$, so:

$$h \approx \frac{3A_{track}}{2w}$$

Real beads vary between parabolic, circular-segment, and flatter profiles depending on wetting, so these models are approximations and the parameters are calibrated with test beads.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 310" width="100%" role="img" aria-label="Multi-bead overlap geometry for WAAM (svg_diagram)">
<title>Multi-bead overlap geometry (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Multi-bead overlap geometry (svg_diagram)</text>
<rect x="60" y="200" width="360" height="30" fill="#7F7F7F" fill-opacity="0.3" stroke="currentColor" />
<path d="M100,200 Q160,40 220,200 Z" fill="#4F81BD" fill-opacity="0.45" stroke="currentColor" />
<path d="M180,200 Q240,40 300,200 Z" fill="#4F81BD" fill-opacity="0.45" stroke="currentColor" />
<path d="M260,200 Q320,40 380,200 Z" fill="#4F81BD" fill-opacity="0.45" stroke="currentColor" />
<line x1="88" y1="120" x2="400" y2="120" stroke="currentColor" stroke-dasharray="5 4" />
<text x="410" y="124" font-size="12" fill="currentColor">Flat-top layer height</text>
<line x1="88" y1="120" x2="88" y2="200" stroke="currentColor" marker-start="url(#ov_arrow)" marker-end="url(#ov_arrow)" />
<text x="80" y="164" text-anchor="end" font-size="12" fill="currentColor">h</text>
<line x1="100" y1="230" x2="100" y2="262" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="220" y1="230" x2="220" y2="262" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="100" y1="256" x2="220" y2="256" stroke="currentColor" marker-start="url(#ov_arrow)" marker-end="url(#ov_arrow)" />
<text x="130" y="250" text-anchor="middle" font-size="12" fill="currentColor">w</text>
<line x1="160" y1="230" x2="160" y2="288" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="240" y1="230" x2="240" y2="288" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="160" y1="282" x2="240" y2="282" stroke="currentColor" marker-start="url(#ov_arrow)" marker-end="url(#ov_arrow)" />
<text x="200" y="276" text-anchor="middle" font-size="12" fill="currentColor">s</text>
<text x="252" y="286" font-size="12" fill="currentColor">s = 2w/3 for a parabolic bead</text>
<text x="200" y="98" text-anchor="middle" font-size="12" fill="currentColor">Valley (void risk if spacing is too large)</text>
<line x1="200" y1="102" x2="200" y2="148" stroke="currentColor" marker-end="url(#ov_arrow)" />
</svg>

For a layer built from parallel beads with center spacing $s$, the equal-area (flat-top) condition for parabolic beads gives:

$$s = \frac{2}{3}w$$

Another commonly used model, the tangent overlapping model, reports a center spacing of about $0.738w$ for typical arc-bead profiles [Unverified: the factor depends on the wetting angle and the assumed profile]. The resulting layer height for either model is approximately:

$$\Delta z \approx \frac{A_{track}}{s}$$

The tangent model leaves small valleys between beads but gives a lower layer height than the flat-top model for the same wire feed. Practical spacing is tuned experimentally.

**Effective wall width.** A wavy single-bead wall is machined to an equivalent smooth wall of effective width $w_e$. For a parabolic bead the equivalent rectangle has width:

$$w_e = \frac{A_{track}}{h} = \frac{2}{3}w$$

so the machining allowance per side is approximately:

$$a = \frac{w - w_e}{2} = \frac{w}{6}$$

This is an idealized estimate for a stack of aligned beads, and real allowances are larger because of layer-to-layer waviness [Inference].

#### Thermal Field and Cooling Rate

Local heating conducts heat into the substrate and earlier layers. For carbon and low-alloy steels, the cooling time between 800 and 500 °C ($t_{8/5}$) is the standard thermal descriptor. For a thick plate (three-dimensional heat flow) the classical estimate is:

$$t_{8/5} = \frac{Q}{2\pi\lambda}\left(\frac{1}{500-T_0}-\frac{1}{800-T_0}\right)$$

where $Q$ is heat input per unit length, $\lambda$ is thermal conductivity, and $T_0$ is the starting (interpass) temperature in °C. For a thin plate of thickness $d$ (two-dimensional heat flow), the corresponding estimate is:

$$t_{8/5} = \frac{Q^2}{4\pi\lambda\rho c\,d^2}\left[\frac{1}{(500-T_0)^2}-\frac{1}{(800-T_0)^2}\right]$$

where $\rho$ is density and $c$ is specific heat. A WAAM wall behaves like neither case exactly, and heat accumulates as the part grows. The thick-plate formula gives a lower bound on cooling time, and the thin-plate result a higher bound [Inference].

#### Heat Accumulation and Interpass Temperature

As layers stack, heat cannot escape as quickly, so the interpass temperature rises. The pool grows, the bead widens, the layer height shrinks, and cooling rates fall. Left uncontrolled, this causes geometry drift, coarser microstructure, and sagging. The usual control variable is the interpass temperature, measured by pyrometer or infrared camera and held below a target by dwell time or active cooling. A lumped-capacitance estimate of cooling between layers is:

$$T(t) = T_\infty + (T_i - T_\infty)e^{-t/\tau}, \qquad \tau = \frac{\rho cV}{h_{eff}A}$$

and the dwell needed to cool from $T_i$ to a target $T_{target}$ is:

$$t_{dwell} = \tau\ln\frac{T_i - T_\infty}{T_{target} - T_\infty}$$

where $V/A$ is the volume-to-surface ratio of the cooling part, $h_{eff}$ is an effective convective and radiative coefficient, and $T_\infty$ is ambient temperature. The model ignores conduction into the substrate, so it is conservative for small parts and unrealistic for large, massive ones [Inference].

#### Arc Forces, Pool Flow, and Wetting

- **Arc forces:** electromagnetic (Lorentz) forces, plasma drag, and arc pressure depress and stir the pool.
- **Marangoni flow:** surface tension gradients drive flow across the pool. Surface-active elements such as oxygen and sulfur change the gradient and thus the pool shape, with deeper and narrower pools possible at some levels.
- **Wetting angle:** a high contact angle between the bead edge and the substrate promotes lack of fusion and tall narrow beads, while a low angle gives wide flat beads.
- **Humping:** at high travel speed the pool elongates and can become unstable, producing periodic bulges. Lower speed or higher heat input restores a continuous bead.

#### Solidification and Microstructure

Two local quantities set solidification morphology and scale: the thermal gradient $G$ at the liquidus and the solidification front velocity $R$. The ratio $G/R$ governs morphology (planar, cellular, columnar dendritic, equiaxed), and the product $G\cdot R$ is the cooling rate that governs scale. Primary dendrite arm spacing scales approximately as:

$$\lambda_1 \propto G^{-1/2}R^{-1/4}$$

[Inference: exponents are alloy- and model-dependent]. Typical features by alloy family:

| Alloy family | Typical WAAM microstructure |
| --- | --- |
| Carbon and low-alloy steels | Ferrite, bainite, sometimes martensite, with layer-wise banding and tempering of earlier layers by reheating |
| Austenitic stainless steels | Austenite with $\delta$-ferrite, columnar grains through layers |
| Duplex stainless steels | Austenite-ferrite ratio highly sensitive to thermal history |
| Titanium alloys | Large columnar prior-beta grains across many layers, with alpha+beta layer bands |
| Aluminum alloys | Fine cellular or equiaxed structure with porosity if hydrogen is not controlled |
| Nickel alloys | Columnar dendrites with segregation, and Laves phase in some grades |

Columnar grains grow epitaxially from layer to layer, so mechanical properties often depend on build direction. Interpass cold rolling or peening can recrystallize and refine grains in some alloys [Unverified: alloy- and implementation-dependent].

### Process Parameters

| Parameter | Typical range | Primary effect |
| --- | --- | --- |
| Arc current | About 80 to 350 A | Heat input, wire melting, pool size |
| Arc voltage | About 12 to 30 V | Arc length, bead width, transfer mode |
| Travel speed | About 3 to 20 mm/s | Heat input, bead area, bead shape |
| Wire feed speed | About 1 to 12 m/min | Deposition rate, bead area |
| Wire-to-travel ratio $R_f$ | Often about 5 to 20 | Bead cross-section area |
| Wire diameter | About 0.8 to 1.6 mm (GMAW), up to 2.4 mm (GTAW or PAW) | Deposition rate, heat required |
| CTWD | About 10 to 20 mm (GMAW) | Stick-out heating, current, arc stability |
| Bead width | About 3 to 12 mm | Resolution, overlap strategy |
| Layer height | About 1 to 4 mm | Build rate, waviness, stability |
| Shielding gas flow | About 12 to 25 L/min (torch) | Oxidation protection, pool disturbance |
| Interpass temperature | Alloy-dependent, often 100 to 300 °C | Microstructure, geometry stability, cracking |
| Dwell time | Seconds to many minutes | Heat accumulation control |

[Unverified: representative literature ranges that vary widely with process variant, alloy, and equipment. Treat them as screening ranges and confirm with trials.]

**Example parameter sets (illustrative starting points)**

| Case | Wire and gas | Process settings | Notes |
| --- | --- | --- | --- |
| Mild steel wall, controlled short-circuit GMAW | ER70S-6 1.2 mm, Ar with 18 percent CO$_2$ | WFS 5 to 7 m/min, travel 6 to 10 mm/s, about 150 to 200 A, about 16 to 19 V | Layer 2 to 3 mm, width 6 to 8 mm, interpass below about 200 °C |
| Aluminum wall, pulsed GMAW | ER5356 or ER4043 1.2 mm, pure Ar | WFS 5 to 8 m/min, travel 5 to 10 mm/s, about 100 to 150 A | Clean wire and substrate, interpass below about 150 °C |
| Titanium wall, GTAW cold wire | ERTi-5 1.2 to 1.6 mm, Ar torch plus trailing and backing Ar | DC electrode negative, about 150 to 250 A, WFS 1 to 2.5 m/min, travel 2 to 4 mm/s | Chamber or trailing shield essential, interpass below about 250 °C |
| Stainless wall, GMAW | ER316LSi 1.0 to 1.2 mm, Ar with 2 percent CO$_2$ | WFS 4 to 7 m/min, travel 6 to 10 mm/s | Watch heat accumulation and ferrite balance |

[Unverified: starting points only. Calibrate to the specific machine, wire lot, and substrate.]

**Process window regimes**

| Regime | Typical cause | Observed result |
| --- | --- | --- |
| Insufficient energy | Low current or high travel speed | Lack of fusion, narrow tall beads, poor wetting |
| Optimal window | Balanced current, voltage, wire feed, and travel speed | Smooth, repeatable beads with moderate dilution |
| Excess energy | High current or low travel speed | Wide flat beads, high dilution, sagging, distortion |
| Excess wire | High wire feed for the available energy | Tall beads, voids, unstable arc and wire stubbing |

```mermaid
flowchart LR
    WFS["Wire feed speed"] --> I["Arc current"]
    WFS --> RF["Wire-to-travel ratio"]
    V["Travel speed"] --> RF
    V --> HI["Heat input per length"]
    I --> HI
    U["Arc voltage and length"] --> HI
    U --> BW["Bead width and wetting"]
    RF --> AT["Bead cross-section area"]
    AT --> GEO["Bead height and width"]
    BW --> GEO
    HI --> POOL["Pool size and dilution"]
    POOL --> GEO
    HI --> TG["Thermal gradient and cooling rate"]
    IP["Interpass temperature and dwell"] --> TG
    TG --> MS["Microstructure and anisotropy"]
    TG --> RS["Residual stress and distortion"]
    GAS["Shielding gas and wire cleanliness"] --> POR["Porosity and oxidation"]
    GEO --> Q["Bond quality and defects"]
    MS --> Q
    RS --> Q
    POR --> Q
```

### Process Selection

```mermaid
flowchart TD
    A["Define part, alloy, size, and quality needs"] --> B{"Reactive alloy such as Ti or Zr?"}
    B -->|"Yes"| C["GTAW or PAW with trailing shield or inert chamber"]
    B -->|"No"| D{"Aluminum or copper alloy?"}
    D -->|"Yes"| E["Pulsed or low-heat GMAW, or AC or variable-polarity GTAW"]
    D -->|"No"| F{"Required deposition rate"}
    F -->|"Very high, large structures"| G["Spray or pulsed GMAW, tandem GMAW"]
    F -->|"Moderate, thin walls, distortion limits"| H["Controlled short-circuit GMAW"]
    F -->|"Low, high quality, independent heat and wire control"| I["GTAW cold wire or hot wire"]
    C --> J["Add interpass control and monitoring"]
    E --> J
    G --> J
    H --> J
    I --> J
```

### Feedstock and Materials

Most WAAM wire is standard welding wire, available with certified chemistry and lot traceability.

| Alloy family | Common wire examples | WAAM notes |
| --- | --- | --- |
| Carbon and low-alloy steels | ER70S-6, ER80S-G, ER110S-G | Forgiving and cheap, widely used for large structures; high-strength grades can crack without preheat |
| Austenitic stainless steels | ER308LSi, ER316LSi | Common for structures and marine parts; heat accumulation and ferrite balance matter |
| Duplex stainless steels | ER2209 | Austenite-ferrite balance depends on cooling rate; sigma phase risk at long high-temperature exposure [Unverified] |
| Martensitic and PH stainless steels | 410-type, 17-4PH-type | Hardness variation from reheating; post-build heat treatment needed |
| Titanium alloys | ERTi-5 (Ti-6Al-4V), ERTi-2 | Needs inert shielding; columnar prior-beta grains; large aerospace interest |
| Aluminum alloys | ER4043, ER5356, ER2319 | Porosity from hydrogen, oxide films, hot cracking in some compositions; 2319 can be solution treated and aged |
| Nickel alloys | ERNiCrMo-3 (IN625), ERNiFeCr-2 (IN718), Invar-type wires | IN625 deposits readily; IN718 prone to segregation and Laves phase; Invar used for low-expansion tooling |
| Copper alloys | Aluminum bronzes, copper-nickel alloys | Nickel-aluminum bronze used for marine propeller parts; high conductivity needs strong heat input |
| Tool steels and hardfacing alloys | H13-type, cobalt-base and flux-cored wires | Cold cracking risk; preheat, interpass control, tempering |
| Dissimilar and graded builds | Two wires fed at controlled ratios | Compositional gradients possible; brittle intermetallics can form in some pairings |

**Feedstock considerations**

- **Surface cleanliness:** drawing lubricants, moisture, and oxide films cause porosity and arc instability. Aluminum wire and substrate often need mechanical or chemical cleaning, and wire should be stored dry and sealed.
- **Hydrogen control:** hydrogen solubility in liquid aluminum is much higher than in solid aluminum, so any hydrogen source (moisture, hydrocarbons, wire surface) can cause pores.
- **Dimensional tolerance:** diameter variation changes the volume fed per unit length.
- **Spool quality:** layer winding, cast, and helix affect feed stability and tip position.
- **Alloy availability:** only drawable and weldable alloys are available as wire, so brittle or highly crack-prone alloys are limited compared with powder processes.
- **Cost:** welding wire is generally much cheaper per kilogram than atomized powder.

### Toolpath and Build Strategy

- **Slicing:** planar layers are standard. Non-planar and conformal slicing is used for curved surfaces and to reduce stair-stepping.
- **Single-bead walls:** wall thickness is set by bead width. Thicker walls use multi-bead layers with overlap, or weaving (torch oscillation).
- **Weaving:** oscillating the torch across the travel direction widens the pool and produces wider, flatter layers. The total bead width is approximately the bead width plus the oscillation amplitude [Inference: depends on frequency and travel speed].
- **Fill patterns:** contour passes plus raster, offset, or spiral infill. Rotating the raster direction between layers improves uniformity.
- **Start and stop points:** arc starts and stops produce humps or craters, so start positions are staggered between layers. Ramping current and wire speed at starts and ends reduces the effect.
- **Corners and turns:** deceleration at corners increases heat input per length. Modulating current or wire feed with speed, or using smooth continuous paths, reduces over-deposition.
- **Height control:** the Z-increment must match actual layer growth. A mismatch changes CTWD, current, and arc length, which compounds geometric error. Layer scanning with adaptive correction keeps the process stable.
- **Overhangs:** unsupported overhangs are limited to small angles from the build direction. Larger angles use tilted positioners, support structures, or hybrid machining.
- **Heat management:** dwell times, alternating deposition locations, temperature-triggered pauses, and active cooling control accumulation.
- **Build plate strategy:** the part often grows on a thick plate of the same or compatible alloy, which may remain part of the final component or be machined away. Balanced deposition on both sides of the plate reduces distortion.

**Geometric considerations**

- Design to the bead width: minimum feature size is of the order of one bead width, and wall thicknesses come in multiples of it.
- Allow machining stock, typically about one to a few millimeters per surface, on all functional surfaces [Unverified: depends on part size and process stability].
- Avoid small internal cavities and fine holes, which are hard to build and to machine.
- Orient critical load paths with the build orientation properties in mind, since columnar grains can make properties anisotropic.

**Repair and feature-addition workflow**

1. Inspect and 3D scan the part.
2. Define the repair or addition volume and machine away damaged material, leaving smooth transitions.
3. Select a compatible wire, normally the base alloy or a matched composition.
4. Generate the toolpath from the scan and deposit with a small excess allowance.
5. Stress relieve or heat treat as required by the alloy.
6. Machine to final dimensions and inspect.

### Defects and Mitigations

| Defect or symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Porosity | Wire or substrate contamination, moisture, hydrogen (aluminum), shielding gas turbulence | Clean and dry wire and substrate, tune gas flow, control atmosphere |
| Lack of fusion | Low heat input, tall narrow beads, inadequate overlap | Increase current or reduce speed, adjust overlap and wire feed |
| Humping | High travel speed with unstable pool | Reduce travel speed, adjust arc voltage and heat input |
| Wall sagging or collapse | Excess heat input, accumulated heat, inclined walls | Reduce heat input, longer dwell, active cooling |
| Solidification or liquation cracking | Wide freezing range, restraint, segregation | Change wire composition, preheat, lower heat input, revise path |
| Cold cracking | Hard martensitic structures in high-strength steels and tool steels | Preheat, interpass control, tempering |
| Hydrogen cracking in steels | Hydrogen from contaminants combined with hard microstructure | Dry consumables, preheat, low-hydrogen practice |
| Oxidation or discoloration | Inadequate shielding of hot metal, especially titanium | Trailing shield, chamber atmosphere, lower interpass temperature |
| Tungsten inclusions (GTAW and PAW) | Electrode touching the pool or excessive current | Maintain torch standoff, correct electrode size |
| Spatter | Unsuitable transfer mode, high CTWD, wrong gas | Use controlled waveforms, adjust gas and CTWD |
| Arc wander or blow | Magnetic fields, uneven substrate, poor grounding | Improve work clamp placement, demagnetize fixtures, add ground paths |
| Geometry drift | Heat accumulation, Z-increment mismatch | Dwell control, height feedback, adaptive wire feed |
| Wavy surfaces | Bead-to-bead variation, wide beads | Stabilize transfer, plan machining stock, reduce layer height |
| Start and stop humps | Arc ignition and extinction transients | Ramp current and wire feed, stagger start points |
| Distortion | Residual stress in large parts | Balanced deposition, preheat, stiff fixturing, stress relief |
| Anisotropic properties | Columnar grains and layer banding | Interpass working, heat treatment, design for orientation |

### Residual Stress and Distortion

Localized heating and constrained cooling leave tensile residual stresses near the top of the deposit, and the part distorts as layers accumulate. The elastic upper bound for fully constrained thermal contraction is:

$$\sigma \approx E\alpha\Delta T$$

where $E$ is Young's modulus, $\alpha$ is the coefficient of thermal expansion, and $\Delta T$ is the temperature drop. Real stress cannot exceed the local yield strength, which falls with temperature. For steel with $E \approx 200$ GPa, $\alpha \approx 12\times10^{-6}$ K$^{-1}$ and $\Delta T = 500$ K, the bound is about 1200 MPa, which is well above typical yield strengths. Peak residual stresses therefore tend to approach the yield strength [Inference: depends on alloy, restraint, and temperature history].

**Mitigation**

- Preheat the substrate or hold a controlled interpass temperature.
- Use balanced deposition sequences: alternate zones, directions, and sides of the build plate.
- Use thick, stiff substrates and keep the part clamped until stress relief.
- Apply interpass cold rolling or peening where available, which can reduce distortion and refine grains in some alloys [Unverified: equipment- and alloy-dependent].
- Perform stress relief heat treatment before releasing the part from the base plate.
- Use distortion simulation, or compensate geometry in the toolpath, for large components [Unverified: model maturity varies].

### Post-Processing

- **Stress relief:** commonly performed before cutting the part from its substrate and before machining that would release stress.
- **Heat treatment:** annealing for titanium, solution and aging for precipitation-hardening aluminum and nickel alloys, and tempering for martensitic steels. Schedules must be validated on the as-deposited microstructure, which differs from wrought material.
- **Hot isostatic pressing (HIP):** closes internal porosity and lack-of-fusion voids that are not connected to the surface.
- **Machining:** as-built walls are wavy, so material is removed to meet dimensional and surface requirements. Hybrid machines can machine between deposition stages.
- **Surface finishing:** polishing, peening, shot peening, or chemical treatments on functional surfaces.
- **Inspection:** dimensional scanning, dye-penetrant testing, radiography or CT, ultrasonic testing, eddy current testing, and metallography. Mechanical testing in several orientations accompanies qualification.

### Applications

| Application | Description | Why WAAM fits |
| --- | --- | --- |
| Large aerospace structures | Titanium and aluminum frames, spars, brackets | High deposition rate and high material utilization lower the buy-to-fly ratio compared with machining from billet |
| Marine and offshore | Propeller components, hull fittings, valve bodies | Large parts in copper, steel, and nickel alloys at low cost |
| Oil, gas, and energy | Pressure components, pipework fittings, flanges | Weldable alloys, large sizes, short lead times |
| Tooling and dies | Large molds, trim dies, low-expansion tooling | Fast build of large near-net shapes, local property tailoring |
| Structural and construction | Steel nodes, bridge components, architectural parts | Robotic cells at large scale |
| Repair and remanufacturing | Worn shafts, dies, rails, castings | Adds only the missing material onto existing parts |
| Feature addition | Ribs, bosses, and flanges on forged or cast preforms | Hybrid manufacturing with reduced machining waste |
| Rail, defense, and spares | Replacement parts for legacy equipment | Digital inventory and small-batch production |
| Research alloys | Graded structures, alloy screening with dual wires | Independent wire feeds enable in-situ composition change |

Commercial examples include robot-built stainless steel structures, marine propellers from nickel-aluminum bronze, and aerospace titanium parts built by plasma-arc wire deposition [Unverified: confirm current projects, vendors, and certification status].

The key economic metric is the buy-to-fly ratio:

$$BTF = \frac{m_{feedstock}}{m_{final}}$$

where $m_{feedstock}$ is the mass of material purchased and $m_{final}$ is the mass of the finished part. A large forged or billet part can need several to many times the mass of the final component, while a near-net-shape deposit needs only the part plus machining stock (and any substrate that is not reused) [Unverified: ratios vary widely by geometry].

### Process Comparison

| Criterion | WAAM | Laser wire DED | Electron beam wire DED | Laser powder DED | Laser powder bed fusion |
| --- | --- | --- | --- | --- | --- |
| Feedstock | Wire | Wire | Wire | Powder | Powder |
| Heat source | Electric arc | Laser | Electron beam in vacuum | Laser | Laser |
| Deposition rate | High | Moderate | High | Moderate | Low to moderate |
| Feature resolution | Coarse | Millimeter scale | Coarse | Millimeter scale | Fine, sub-millimeter |
| As-built surface | Wavy, needs machining | Wavy | Wavy | Rough | Smoother |
| Heat input | High | Lower | Moderate to high | Lower | Very localized |
| Residual stress and distortion | High | Moderate | Moderate to high | Moderate | High but part-scale limited |
| Material utilization | Very high | Very high | Very high | Moderate | High with powder recycling |
| Atmosphere | Shielding gas, chamber for reactive alloys | Shielding gas or chamber | Vacuum | Shielding gas or chamber | Inert chamber |
| Build size | Very large | Large | Large, vacuum chamber limited | Large | Limited by build chamber |
| Equipment cost | Low to moderate | Moderate to high | High | High | High |
| Geometric complexity | Low to moderate | Moderate | Low to moderate | Moderate | High |
| Powder hazards | None | None | None | Yes | Yes |

Rankings are generalizations and vary by machine, alloy, and process settings.

### Qualification and Standards

| Standard or guide | Scope |
| --- | --- |
| ISO/ASTM 52900 | General additive manufacturing terminology and process categories |
| ASTM F3187 | Guide for directed energy deposition of metals |
| AWS D20.1 | Specification for fabrication of metal components using additive manufacturing |
| DNV-ST-B203 | Additive manufacturing of metallic parts for classification-society applications |
| ISO/ASTM 52920 | Qualification principles for industrial additive manufacturing processes and production sites |
| ISO 15614 series, ISO 9606 series, ISO 3834 | Welding procedure qualification, welder qualification, and welding quality requirements, often adapted to WAAM |
| AWS A5 and ISO 14341, 14343 | Filler wire specifications |
| ASME Boiler and Pressure Vessel Code, Section IX | Welding qualification, relevant for pressure-containing parts |

[Unverified: confirm current editions and applicability for your industry and customer.]

Typical qualification activities include frozen parameter sets and welding procedure specifications, wire lot and chemistry traceability, machine and sensor calibration records, witness coupons built alongside parts, mechanical testing in several build orientations, chemistry checks (including oxygen, nitrogen, and hydrogen for titanium), microstructure and porosity evaluation, and nondestructive testing of finished parts.

### Safety

- **Arc radiation:** the arc emits intense ultraviolet and infrared light that causes eye and skin burns. Use welding helmets with a suitable shade, protective clothing, and screens or enclosures that protect bystanders.
- **Fumes and gases:** welding fume can contain hexavalent chromium (stainless steels), manganese, nickel, and other hazardous compounds, and arcs produce ozone and nitrogen oxides. Use local exhaust ventilation, filtration, and respiratory protection as indicated by the safety data sheets and exposure limits.
- **Electrical hazard:** open-circuit voltage, cable damage, and wet conditions create shock risks. Follow lockout procedures and inspect cables and torches regularly.
- **Robot and cell safety:** industrial robots need guarding, light curtains, interlocks, and safe teaching procedures. Follow the applicable robot safety standards for the region [Unverified].
- **Inert gas hazard:** argon displaces oxygen in enclosed spaces, which makes purged tents and chambers an asphyxiation risk. Use oxygen monitoring and entry procedures.
- **Fire and metal fines:** titanium, aluminum, and magnesium swarf and dust can burn, so keep Class D extinguishing media available and avoid ignition sources.
- **Hot parts and spatter:** wear protective equipment and allow parts to cool before handling.
- **Compressed gas cylinders:** secure cylinders, use regulators rated for the gas, and keep storage areas ventilated.
- **Noise and wire handling:** wire ends are sharp, feeders have pinch points, and arc and cooling systems can be noisy.

### Worked Calculation

The script estimates bead geometry, layer height under two overlap models, deposition rate, machining allowance, heat input, specific electrical energy, thick-plate cooling time, interpass dwell time using a lumped model, and buy-to-fly ratio for a representative mild-steel GMAW wall. It is an illustrative first-order sketch. Real behavior varies with machine, wire, gas, and part geometry.

**Example**

```python
import math


def wire_area_mm2(d_mm):
    return math.pi * d_mm ** 2 / 4.0


def bead_model(d_wire_mm, wfs_m_min, travel_mm_s, width_mm, rho_g_cm3):
    a_w = wire_area_mm2(d_wire_mm)
    v_w = wfs_m_min * 1000.0 / 60.0                  # mm/s
    ratio = v_w / travel_mm_s                        # wire-to-travel ratio
    area = a_w * ratio                               # mm^2, bead area
    height = 3.0 * area / (2.0 * width_mm)           # mm, parabolic cap
    vol_cm3_h = a_w * v_w * 3.6                      # 1 mm^3/s = 3.6 cm^3/h
    mass_kg_h = vol_cm3_h * rho_g_cm3 / 1000.0
    return a_w, v_w, ratio, area, height, vol_cm3_h, mass_kg_h


def heat_input_j_mm(eta, volts, amps, travel_mm_s):
    return eta * volts * amps / travel_mm_s


def t85_thick_plate_s(q_j_mm, k_w_mm_k, t0_c):
    # Thick-plate (3D heat flow) cooling time between 800 C and 500 C
    return q_j_mm / (2.0 * math.pi * k_w_mm_k) * (
        1.0 / (500.0 - t0_c) - 1.0 / (800.0 - t0_c))


def lumped_dwell_s(rho, cp, v_over_a_m, h_eff, t_start_c, t_target_c, t_inf_c):
    tau = rho * cp * v_over_a_m / h_eff
    return tau, tau * math.log((t_start_c - t_inf_c) / (t_target_c - t_inf_c))


if __name__ == "__main__":
    D_W, WFS, V, W = 1.2, 6.0, 10.0, 7.0        # wire mm, m/min, travel mm/s, bead width mm
    RHO = 7.85                                  # g/cm^3, mild steel
    U, I, ETA = 18.0, 180.0, 0.85               # volts, amps, assumed arc efficiency

    a_w, v_w, ratio, area, h, vol_h, mass_h = bead_model(D_W, WFS, V, W, RHO)

    s_tom = 0.738 * W                           # tangent overlapping model spacing
    dz_tom = area / s_tom                       # layer height at that spacing
    w_eff = 2.0 * W / 3.0                       # effective wall width
    allowance = (W - w_eff) / 2.0               # machining allowance per side

    q = heat_input_j_mm(ETA, U, I, V)
    p_arc = U * I
    e_spec = (p_arc / 1000.0) / mass_h          # kWh/kg (arc power only)
    t85 = t85_thick_plate_s(q, k_w_mm_k=0.03, t0_c=150.0)

    tau, dwell = lumped_dwell_s(rho=7850.0, cp=500.0, v_over_a_m=0.0035,
                                h_eff=25.0, t_start_c=400.0,
                                t_target_c=150.0, t_inf_c=25.0)

    wall_len_mm = 300.0
    arc_on_s = wall_len_mm / V
    arc_share = arc_on_s / (arc_on_s + dwell)

    print(f"Wire cross-section: {a_w:.3f} mm^2")
    print(f"Wire feed speed: {v_w:.1f} mm/s")
    print(f"Wire-to-travel ratio: {ratio:.2f}")
    print(f"Track area: {area:.3f} mm^2")
    print(f"Track height (parabolic): {h:.3f} mm")
    print(f"Layer height (TOM spacing): {dz_tom:.3f} mm")
    print(f"Volume deposition rate: {vol_h:.2f} cm^3/h")
    print(f"Mass deposition rate: {mass_h:.3f} kg/h")
    print(f"Effective wall width: {w_eff:.3f} mm")
    print(f"Machining allowance per side: {allowance:.3f} mm")
    print(f"Arc electrical power: {p_arc:.0f} W")
    print(f"Net heat input: {q:.1f} J/mm")
    print(f"Electrical energy per mass: {e_spec:.2f} kWh/kg")
    print(f"t8/5, thick plate, T0 = 150 C: {t85:.2f} s")
    print(f"Thermal time constant: {tau:.1f} s")
    print(f"Dwell from 400 C to 150 C: {dwell:.1f} s ({dwell / 60.0:.1f} min)")
    print(f"Arc-on share of layer cycle: {100.0 * arc_share:.1f} %")
    print(f"Time to deposit 20 kg: {20.0 / mass_h:.2f} h")

    final_kg, deposit_kg, billet_kg = 12.0, 17.0, 90.0
    print(f"Buy-to-fly, WAAM: {deposit_kg / final_kg:.2f}")
    print(f"Buy-to-fly, forging: {billet_kg / final_kg:.2f}")
```

**Output** (illustrative; the last digit may differ slightly by platform)

```plaintext
Wire cross-section: 1.131 mm^2
Wire feed speed: 100.0 mm/s
Wire-to-travel ratio: 10.00
Track area: 11.310 mm^2
Track height (parabolic): 2.424 mm
Layer height (TOM spacing): 2.189 mm
Volume deposition rate: 407.15 cm^3/h
Mass deposition rate: 3.196 kg/h
Effective wall width: 4.667 mm
Machining allowance per side: 1.167 mm
Arc electrical power: 3240 W
Net heat input: 275.4 J/mm
Electrical energy per mass: 1.01 kWh/kg
t8/5, thick plate, T0 = 150 C: 1.93 s
Thermal time constant: 549.5 s
Dwell from 400 C to 150 C: 603.7 s (10.1 min)
Arc-on share of layer cycle: 4.7 %
Time to deposit 20 kg: 6.26 h
Buy-to-fly, WAAM: 1.42
Buy-to-fly, forging: 7.50
```

**Practical notes**

- The arc-on share shows why interpass dwell often dominates the cycle time of thin walls. A process with a 3.2 kg/h rate can have an effective rate far below that once cooling time is counted.
- The arc efficiency (0.85), effective cooling coefficient (25 W/m²K), wall thickness (via V/A), thermal conductivity, and masses are assumed values. Calibrate them against measured temperature histories and real parts.
- The thick-plate $t_{8/5}$ is a lower bound on cooling time. A real thin wall cools more slowly, so check the actual thermal history and the resulting microstructure.
- The lumped dwell model ignores conduction into the substrate, so real dwell times for massive parts are shorter.
- The parabolic height describes a single isolated bead. Multi-bead layers use the overlap-based layer height $A_{track}/s$ together with scanning feedback.
- Pure deposition time ignores travel moves, arc starts and stops, cooling time, repositioning, and inspection stops, which add substantially to real build time.

**Conclusion**

Wire Arc Additive Manufacturing builds metal parts by feeding welding wire into an arc-melted pool, which gives very high deposition rates, high material utilization, low equipment and feedstock cost, and the ability to build very large near-net-shape parts and to repair or add features to existing components. The tradeoffs are coarse resolution, wavy as-built surfaces, high heat input with heat accumulation, residual stress, distortion, and anisotropy, and a narrower feasible alloy set than powder processes. The choice among GMAW, GTAW, and PAW, the control of interpass temperature, the shielding strategy for reactive alloys, clean wire and substrate, adaptive height control, post-build stress relief and heat treatment, machining, and thorough qualification are what make WAAM reliable for production use.

**Related Topics**

- Gas Metal Arc Welding waveforms and low-heat transfer variants
- Plasma arc wire deposition and keyhole behavior
- Hot wire GTAW deposition
- Tandem and double-wire arc deposition
- Laser wire DED and electron beam wire DED
- Interpass cold rolling and ultrasonic peening
- Non-planar slicing and multi-axis toolpath planning
- Adaptive control and in-process monitoring for arc deposition
- Thermal modeling, distortion prediction, and residual stress measurement
- Heat treatment and HIP for arc-deposited materials
- Buy-to-fly analysis and hybrid forging-plus-deposition design
- Qualification, certification, and nondestructive testing of arc-deposited parts