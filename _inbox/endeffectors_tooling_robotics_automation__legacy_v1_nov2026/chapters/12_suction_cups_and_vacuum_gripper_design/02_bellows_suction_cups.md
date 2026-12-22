## Bellows Suction Cups


A **bellows suction cup** is a vacuum gripping element whose body is a convoluted (accordion-like) elastomer wall topped by a sealing lip. When vacuum is applied, the convolutions collapse axially, so the cup shortens, draws the part toward the gripper, and compensates for height variation, tilt, and surface curvature. This reference covers geometry, convolution count, materials, holding-force and stroke physics, lifting behavior, sizing, mounting, surface interaction, wear, integration, and failure modes for bellows suction cups in robotic end-effectors.

---

### Role and Characteristics

A bellows cup trades stiffness for compliance. It is the standard choice when the part surface is not perfectly flat, when part height varies, or when the part must be lifted gently and with some tolerance to approach error.

| Characteristic | Bellows cup behavior | Implication |
| --- | --- | --- |
| Height compensation | Large axial stroke, multiplied by the number of convolutions | Tolerates Z-position error without a spring plunger |
| Tilt and angle tolerance | Good; the bellows flexes to follow an inclined surface | Suited to angled, curved, or loosely positioned parts |
| Lifting action | Collapses under vacuum and lifts the part by the stroke | Provides a small built-in lift and compensates for part height variation |
| Lateral stiffness | Low to moderate; the bellows can shear and sway | Position accuracy and acceleration capacity are limited compared with flat cups |
| Internal volume | Larger than a flat cup | Longer evacuation time and more air use per cycle |
| Seal on curved or uneven surfaces | Good to very good | Preferred for packaging, molded parts, and curved panels |
| Surface protection | Soft approach and gentle collapse | Suited to delicate or cosmetic parts |
| Wear points | Lip and bellows folds | Folds can crack or fatigue before the lip wears out |

**Key Points**

- Bellows cups favor compliance, tilt tolerance, and height compensation over stiffness and positional accuracy.
- The collapse that provides stroke also adds internal volume and reduces lateral stiffness, so evacuation time and shear capacity are both affected.
- Holding force is governed by the lip and the vacuum, while the bellows determines how the force is delivered under tilt and motion.

---

### Terminology and Units

| Term | Meaning |
| --- | --- |
| Nominal diameter $D$ | Outer diameter of the sealing lip, as given in the catalog |
| Effective diameter $D_{eff}$ | Diameter over which vacuum acts; varies with lip deflection |
| Effective area $A_{eff}$ | $\pi D_{eff}^2/4$ |
| Convolution (fold, pleat) | One accordion-like corrugation of the bellows wall |
| Number of convolutions $N_c$ | Count of folds, commonly 1.5, 2.5, 3.5, or 5.5 in catalogs [Inference: product-dependent] |
| Stroke $s$ | Axial shortening between the free state and the fully collapsed state |
| Free height $H_0$ | Cup height without vacuum or load |
| Collapsed height $H_c$ | Cup height with the bellows fully collapsed |
| Lip | Outer sealing ring that contacts the workpiece |
| Spring rate $k$ | Axial force per unit compression of the bellows |
| Safety factor $SF$ | Ratio of theoretical to required holding force |

All gas-law and flow calculations use **absolute** pressure:

$$p_{abs} = p_{atm} + p_{gauge}$$

with $p_{atm} \approx 101.3$ kPa. Vacuum levels are stated as negative gauge pressure (for example, −60 kPa gauge ≈ 41.3 kPa abs).

---

### Geometry and Anatomy

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" font-family="Arial, Helvetica, sans-serif" font-size="13">

<title>Bellows Suction Cup Anatomy, Cross-Section (svg_diagram)</title>

<rect width="900" height="400" fill="`#ffffff`" />

<text x="450" y="24" text-anchor="middle" font-weight="bold" font-size="16" fill="`#111111`">Bellows Suction Cup Anatomy, Cross-Section (svg_diagram)</text>

<rect x="150" y="330" width="500" height="24" fill="`#d9d9d9`" stroke="`#222222`" stroke-width="2" />

<text x="400" y="372" text-anchor="middle" fill="`#111111`">Workpiece surface</text>

<path d="M 230 330 L 255 300 L 545 300 L 570 330 Z" fill="`#e8f0fe`" stroke="`#222222`" stroke-width="2" />

<path d="M 285 300 L 515 300 L 500 270 L 300 270 Z" fill="`#fff4e0`" stroke="`#222222`" stroke-width="2" />

<path d="M 300 270 L 500 270 L 515 240 L 285 240 Z" fill="`#fff4e0`" stroke="`#222222`" stroke-width="2" />

<path d="M 285 240 L 515 240 L 500 210 L 300 210 Z" fill="`#fff4e0`" stroke="`#222222`" stroke-width="2" />

<rect x="355" y="130" width="90" height="80" fill="`#eeeeee`" stroke="`#222222`" stroke-width="2" />

<line x1="400" y1="85" x2="400" y2="130" stroke="`#222222`" stroke-width="3" />

<rect x="385" y="60" width="30" height="25" fill="`#ffffff`" stroke="`#222222`" stroke-width="2" />

<line x1="700" y1="320" x2="560" y2="320" stroke="`#555555`" stroke-width="1" />

<text x="706" y="324" fill="`#111111`">Sealing lip</text>

<line x1="700" y1="255" x2="518" y2="255" stroke="`#555555`" stroke-width="1" />

<text x="706" y="259" fill="`#111111`">Convolutions (bellows folds)</text>

<line x1="700" y1="170" x2="448" y2="170" stroke="`#555555`" stroke-width="1" />

<text x="706" y="174" fill="`#111111`">Fitting and mounting thread</text>

<line x1="330" y1="72" x2="268" y2="72" stroke="`#555555`" stroke-width="1" />

<text x="262" y="76" text-anchor="end" fill="`#111111`">Vacuum port</text>

<line x1="150" y1="390" x2="650" y2="390" stroke="`#222222`" stroke-width="1.5" />

<line x1="150" y1="384" x2="150" y2="396" stroke="`#222222`" stroke-width="1.5" />

<line x1="650" y1="384" x2="650" y2="396" stroke="`#222222`" stroke-width="1.5" />

<text x="400" y="404" text-anchor="middle" fill="`#111111`"> </text>

<text x="780" y="260" fill="`#111111`"> </text>

<text x="100" y="270" text-anchor="end" fill="`#111111`">Free height H0</text>

<line x1="108" y1="210" x2="108" y2="330" stroke="`#222222`" stroke-width="1.5" />

<line x1="102" y1="210" x2="114" y2="210" stroke="`#222222`" stroke-width="1.5" />

<line x1="102" y1="330" x2="114" y2="330" stroke="`#222222`" stroke-width="1.5" />

</svg>

#### Key Geometric Features

| Feature | Function | Design effect |
| --- | --- | --- |
| Convolution count $N_c$ | Sets total stroke and softness | More folds give more stroke and more tilt tolerance, but lower stiffness and larger volume |
| Fold depth and wall thickness | Sets spring rate and collapse behavior | Thicker walls resist collapse and buckling; thinner walls collapse more easily |
| Lip profile | Makes the seal | A wide, soft lip seals rougher surfaces; a narrow lip gives higher contact pressure |
| Upper fitting | Connects to the vacuum line or mount | Port diameter limits flow |
| Cup angle (conical versus straight bellows) | Changes how the bellows collapses | Conical profiles collapse more uniformly and nest more compactly |
| Internal support ring or ribs | Prevents the lip from folding inward under vacuum | Maintains $A_{eff}$ on large cups |

#### Variants of the Bellows Cup Family

| Variant | Description | Typical use |
| --- | --- | --- |
| 1.5-fold bellows | One and a half convolutions; short stroke | Moderate height compensation with better stiffness |
| 2.5-fold bellows | Two and a half convolutions | General-purpose compensation for packaging and handling |
| 3.5- or 5.5-fold bellows | Long stroke | Large height variation; uneven or stacked parts |
| Conical bellows | Conical wall profile | Uniform collapse; compact; better lip control |
| Oval or elongated bellows | Elongated footprint | Long narrow parts, tubes, and bags |
| Deep bellows with textured lip | Long stroke plus grip texture | Oily or wet curved parts |
| Bellows with integrated flow limiter | Valve in the fitting | Partial-coverage picks and open-cup tolerance |
| Bellows with sensing or position feedback | Switch or sensor detecting collapse | Part-presence detection by stroke [Inference: product-dependent] |

The fold counts above follow common catalog practice, and exact designations vary by manufacturer.

---

### Materials

| Material | Typical hardness (Shore A) [Inference: typical, vendor-dependent] | Strengths | Limitations |
| --- | --- | --- | --- |
| Nitrile rubber (NBR) | ~50 to 60 | Good oil resistance; economical; general-purpose | Limited ozone and UV resistance; may mark parts |
| Silicone (VMQ) | ~40 to 55 | Flexible across a wide temperature range; non-marking and food-grade variants | Lower tear and abrasion resistance; fold cracking under heavy cycling |
| Polyurethane (PU) | ~60 to 90 | Abrasion and cut resistance; long lip life | Stiffer folds reduce compliance; hydrolysis risk in hot, humid conditions [Inference: grade-dependent] |
| Fluoroelastomer (FKM) | ~60 to 75 | High-temperature and chemical resistance | Cost; stiffer folds |
| Ethylene propylene (EPDM) | ~50 to 60 | Steam, ozone, and weather resistance | Poor oil resistance |
| Natural rubber | ~40 to 50 | Soft, high grip | Poor oil and ozone resistance |
| Conductive or antistatic compounds | Varies | Dissipates charge | Often marks parts; check the resistivity range |

#### Material Considerations Specific to Bellows

- **Fold fatigue.** Flexing the folds on every cycle drives fatigue. Softer, more elastic compounds generally tolerate repeated collapse better than hard compounds. [Inference: life depends heavily on compound, stroke utilization, and temperature.]
- **Hardness trade-off.** A soft bellows collapses at low vacuum and conforms well, but it can collapse unevenly or lose lateral stability. A harder bellows holds its shape better and resists swaying, at the cost of requiring deeper vacuum to collapse.
- **Temperature.** Hot parts accelerate hardening and compression set in the folds. Verify the rated range per compound.
- **Chemicals.** Oils, coolants, and cleaning agents attack the fold roots first, where strain is highest.
- **Marking and food use.** Choose non-marking or compliant compounds and confirm declarations per product.

---

### Holding Force and Stroke Physics

#### Theoretical Holding Force

Holding force is determined by the lip seal and the vacuum level, as with any suction cup:

$$F_{th} = \Delta p \cdot A_{eff}, \qquad \Delta p = p_{atm} - p_{cup}, \qquad A_{eff} = \frac{\pi D_{eff}^2}{4}$$

For $n$ cups sharing the load:

$$F_{th,total} = n\,\Delta p\,A_{eff}$$

**Example**

A bellows cup with $D_{eff} = 40$ mm at −60 kPa gauge:

$$A_{eff} = \frac{\pi (0.040)^2}{4} \approx 1.257\times10^{-3}\ \text{m}^2, \qquad F_{th} = 60{,}000 \cdot 1.257\times10^{-3} \approx 75.4\ \text{N}$$

[Inference] For a given nominal diameter, the effective area of a bellows cup is often smaller than that of a flat cup of the same diameter, because the bellows and lip deform under load. Catalog holding-force data should take precedence over nominal diameter.

#### Bellows Spring Force and Net Force

The bellows acts as a spring. Compression by a distance $x$ stores force that opposes collapse:

$$F_{spring} = k\,x$$

During pick, vacuum collapses the bellows until the part is drawn toward the gripper or until the cup reaches a mechanical limit. The net lifting force available is the suction force minus the bellows spring force at the current compression:

$$F_{net} = \Delta p\,A_{eff} - k\,x$$

The spring term is small relative to the suction force for typical cups at normal vacuum, but it matters at low vacuum, for light parts, and when the bellows is highly compressed. [Inference: spring rates are product-specific and should be taken from data sheets or measured.]

#### Required Holding Force and Cup Count

For a vertical lift in which suction alone supports the load:

$$F_{req} = SF \cdot m\,(g + a)$$



$$n \ge \frac{SF\cdot m\,(g+a)}{\Delta p\,A_{eff}}$$

**Example**

A 3 kg molded part is lifted with $a = 3$ m/s², $SF = 2.5$ (curved surface), cups with $D_{eff} = 40$ mm, working vacuum −60 kPa:

$$F_{req} = 2.5\cdot 3\cdot(9.81+3) = 96.1\ \text{N}$$



$$n \ge \frac{96.1}{75.4} = 1.27 \quad\Rightarrow\quad n = 2\ \text{(minimum)}$$

Stability against rotation and moments usually calls for more cups or a wider layout than the force requirement alone.

#### Safety Factors

| Condition | Typical guidance [Inference: application and standard dependent] |
| --- | --- |
| Rigid, smooth, flat part, vertical lift | 1.5 to 2 |
| Curved, textured, or slightly uneven part | 2 to 3 |
| Oily, wet, or flexible parts | 3 or higher |
| Dynamic transport with swing or sway | Higher, with lateral support |
| Hazardous part drop, human exposure | Higher, plus mechanical retention |

#### Stroke and Height Compensation

The total stroke approximately scales with the number of convolutions:

$$s \approx N_c \cdot s_{fold}$$

where $s_{fold}$ is the usable travel per fold (product-specific). A bellows with a larger stroke compensates for larger robot Z error or part height variation. The required stroke should cover:

$$s \ge \delta_{z} + \delta_{tol} + \delta_{margin}$$

with $\delta_z$ the expected Z positioning error, $\delta_{tol}$ the part height tolerance, and $\delta_{margin}$ a margin for approach and seal formation. Using the cup near its stroke limit reduces compliance and accelerates fatigue.

**Example**

Robot Z error is ±1.5 mm, part height tolerance is ±1.0 mm, and a margin of 1.0 mm is applied. The total stroke needed from the free height is:

$$s \ge 1.5 + 1.0 + 1.0 + (1.5 + 1.0) = 5.0\ \text{mm}$$

Counting both sides of the tolerance band (the cup must reach the farthest-away part and also absorb the nearest-in part), this value is a planning estimate. A bellows with a catalog stroke comfortably above 5 mm is a reasonable starting point.

#### Lift-Up Effect

When vacuum collapses the bellows, the part rises toward the gripper by the collapsed stroke. This is useful in picking from a stack or conveyor, because it separates the part from the surface and reduces friction on slide-off. It is a side effect to account for, because the part's position relative to the gripper changes during the pick, and the robot's programmed lift height must allow for it.

#### Lateral Stiffness and Shear

Shear force on a bellows cup is resisted by friction at the lip and by bellows stiffness in shear. The bellows can deflect laterally, so the part sways under acceleration:

$$x_{lat} \approx \frac{F_{lat}}{k_{lat}}$$

with $k_{lat}$ the lateral stiffness of the bellows. [Inference: $k_{lat}$ is low for tall bellows and is best determined from product data or measurement.] Lateral compliance means that the part's position relative to the gripper is not tightly constrained. To limit sway:

- Lower the acceleration or use a smooth motion profile.
- Use shorter bellows (fewer convolutions).
- Add lateral supports, stops, or a rigid pad alongside the cups.
- Increase the number of cups and spread them.
- Use a conical or stiffer bellows geometry.

A combined friction requirement for horizontal transport is:

$$\mu\,(F_{suction} - m\,g) \ge SF\cdot m\,a_{h}$$

where $\mu$ is the lip-to-part friction coefficient. Friction coefficients depend strongly on materials and contamination, and should be measured.

#### Peel and Tilt Tolerance

A bellows follows a tilted surface because one side of the bellows compresses more than the other. The tilt angle that a bellows can absorb depends on the convolution count and fold geometry. [Inference: manufacturers often quote tilt tolerances of several degrees to roughly ten-plus degrees for multi-fold cups, but values are product-specific.] Large tilt reduces $A_{eff}$ on the high side, so the holding force falls with tilt angle.

---

### Evacuation Volume and Response

The convoluted wall encloses more volume than a flat cup of the same diameter, so the cup circuit takes longer to evacuate. For a circuit volume $V$ and effective pumping speed $S_{eff}$ at the cup:

$$t \approx \frac{V}{S_{eff}}\ln\frac{p_i}{p_f}$$

This assumes constant pumping speed, which overestimates speed at deeper vacuum. Manufacturer evacuation-time data take precedence.

**Example**

A bellows cup with fitting and tubing volume of 0.12 L, effective speed $S_{eff} = 24$ L/min (0.4 L/s), evacuated from 101.3 kPa abs to 41.3 kPa abs:

$$t \approx \frac{0.12}{0.4}\ln\frac{101.3}{41.3} = 0.3\cdot 0.897 \approx 0.27\ \text{s}$$

A flat cup with a 0.04 L circuit under the same conditions takes about 0.09 s. The bellows volume triples the evacuation time in this example. Collapse of the bellows during evacuation reduces the cup volume, so the estimate above is conservative. [Inference]

#### Design Implications

- Use a higher-flow generator or a local vacuum tank for fast cycles.
- Place the vacuum valve close to the cup to keep line volume small.
- Choose the fewest convolutions that provide the required stroke.
- Consider a vacuum start slightly before contact to accelerate the pick on high-speed lines, taking care not to draw contaminants before the seal.

---

### Leakage and Surface Interaction

| Surface | Behavior with bellows cups | Mitigation |
| --- | --- | --- |
| Smooth, clean, flat | Good seal; lower stiffness than flat cups | Flat cup if stiffness matters more than compliance |
| Curved (cylindrical, spherical, domed) | Good seal; the bellows follows the curvature | Match cup diameter to curvature radius; use smaller cups on tighter curvature |
| Inclined or tilted | Good tolerance within the cup's tilt range | Align the cup axis near the surface normal where possible |
| Textured, embossed, or slightly rough | Good with a soft lip | Soft compound or wide lip |
| Porous (cardboard, uncoated board) | Poor to moderate; leakage reduces vacuum | High-flow generator; foam pad; larger cups; check coverage |
| Flexible bags, films, and pouches | Good compliance; film may be drawn into the cup | Smaller diameter cups; internal support; low vacuum; avoid pinholes |
| Oily or wet | Seal can be good, but friction falls | Textured lip; higher safety factor; mechanical support |
| Dusty | Debris prevents sealing and abrades the lip | Filters; cleaning; harder lip |
| Hot parts | Rapid aging of rubber | Heat-resistant compound; limit contact time |

#### Film and Bag Handling

Bellows cups are common for flexible packaging, because the folds follow the deforming surface. Flexible material tends to be pulled into the cup under vacuum. This can block the port, seal against the inner wall, or create wrinkles that leak. Smaller diameter cups, a filter or screen at the port, and a controlled vacuum level mitigate these effects. [Inference: the best configuration depends on film thickness, stiffness, and surface finish.]

#### System-Level Leakage Requirement

For leaky surfaces, the generator must satisfy:

$$S_{eff} \gg Q_{leak,total}$$

If leakage approaches the generator's flow capacity at the working vacuum, the achievable vacuum falls sharply. The vacuum reached for a given leak flow should be read from the manufacturer's vacuum-versus-flow curve.

---

### Sizing and Selection

#### Selection Procedure

```mermaid
flowchart TD
    A["Define part: mass, size, surface, curvature, porosity, temperature"] --> B["Define motion: acceleration, orientation, moments"]
    B --> C["Estimate height variation and tilt range"]
    C --> D["Choose convolution count for required stroke"]
    D --> E["Choose safety factor and working vacuum"]
    E --> F["Compute required holding force"]
    F --> G["Choose trial diameter and cup count"]
    G --> H{"Force, shear, and sway margin OK?"}
    H -- No --> I["Adjust diameter, count, vacuum, material, or add lateral support"]
    I --> G
    H -- Yes --> J{"Evacuation time within cycle budget?"}
    J -- No --> K["Fewer convolutions, higher flow, or local tank"]
    K --> G
    J -- Yes --> L["Check generator flow against leakage"]
    L --> M["Validate on hardware with worst-case parts"]
```

#### Choosing the Number of Convolutions

| Requirement | Suggested direction [Inference: guideline only] |
| --- | --- |
| Small height error, high speed, tight position | 1.5-fold or flat cup with plunger |
| General packaging, moderate height variation | 2.5-fold |
| Large height variation, stacked or uneven parts | 3.5- or 5.5-fold |
| Strong tilt or curved surface | More convolutions or conical bellows |
| High lateral acceleration | Fewer convolutions plus lateral support |

#### Cup Diameter and Count

| Aspect | Few large cups | Many small cups |
| --- | --- | --- |
| Force per cup | High | Low |
| Evacuation volume per cup | Larger | Smaller |
| Redundancy | One failed cup loses a large share | Better redundancy |
| Sway control | Large lever arm for tilt | Distributed support |
| Footprint on curved parts | Needs a larger uniform surface | Fits tighter curvature |

#### Layout and Stability

The cup group should enclose the center of gravity (CoG) of the part. For a rigid part and cups of equal stiffness, the load on cup $i$ with a load $F$ offset by $e$ from the cup centroid, and cup positions $x_i$ relative to the centroid, is approximately:

$$F_i = \frac{F}{n} + \frac{F\,e\,x_i}{\sum_j x_j^2}$$

This idealization treats the cups as identical rigid supports. Because bellows cups are compliant, load sharing among them is less uniform than the formula suggests, and the cup with the greatest deflection or best seal can carry more. [Inference] Validate the layout by testing.

**Example**

Three cups at $x = -150$, $0$, and $+150$ mm from the centroid carry a 60 N load offset by $e = 30$ mm. Then $\sum x_j^2 = 2\cdot 0.15^2 = 0.045\ \text{m}^2$. The outer cup at $x = 0.15$ m:

$$F_i = \frac{60}{3} + \frac{60\cdot 0.03\cdot 0.15}{0.045} = 20 + 6 = 26\ \text{N}$$

The outermost cup carries 30 % more than the average, so its capacity governs.

#### Rules of Thumb

[Inference: guidelines, not specifications]

- Use at least three non-collinear cups for stable lifting of a rigid part that can rotate.
- Place cups symmetrically around the CoG.
- Choose cups with diameter small enough to seat entirely within the local flat or uniformly curved area.
- Keep cups away from part edges by at least the lip width.
- Do not use the full stroke routinely. Reserve stroke for tolerance.
- Pair bellows cups with lateral stops where acceleration is high.

---

### Mounting and Integration

| Mounting | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Fixed threaded fitting | Cup screws onto a rigid post | Simple, low cost | Bellows provides all compliance |
| Swivel or ball joint | Cup pivots on a joint | Adds tilt tolerance beyond the bellows | Lower stiffness; may drift under shear |
| Spring plunger | Cup on a spring-loaded stem | More stroke; softer contact | Added mass and length; plunger wear |
| Manifold plate | Cups mounted on an internally ported plate | Compact; low dead volume | Fixed geometry |
| Flexible hose mount | Cup on a short tube | Easy layout changes | Adds dead volume; slower response |
| Quick-change mount | Tool-less cup swap | Fast maintenance | Added leak points |

#### Vacuum Connection

- Match the port size to the cup's outlet and use short, wide tubing to cut dead volume.
- Add a small filter or screen in the fitting for flexible or dusty parts.
- Use a flow limiter where cups can be uncovered, so open cups do not drain the circuit.
- Avoid over-tightening threaded fittings on plastic or elastomer bodies.

#### Approach and Contact

- **Approach speed.** Slow the robot near contact so the lip seats rather than bouncing. [Inference: the best speed depends on bellows stiffness and part mass.]
- **Pre-compression.** Compress the bellows by a fraction of its stroke at contact so that the seal forms and the cup has remaining stroke in both directions.
- **Perpendicularity.** Keep the cup axis within the cup's tilt tolerance, and nearer the surface normal for the best force.
- **Vacuum timing.** Start vacuum at contact or just before, depending on part porosity and cycle time.

#### Collapse Behavior and Position Repeatability

Because the bellows collapses under vacuum, the part height relative to the gripper changes from before-pick to after-pick. For tasks that need repeatable part position in Z, the collapsed height at working vacuum should be used as the reference, and the cup should be run at a vacuum level that fully and consistently collapses it. Intermediate collapse states, for example when vacuum varies, shift part height from cycle to cycle. [Inference] A mechanical stop, a rigid pad that the part contacts at full collapse, or a gripper face plate improves Z repeatability.

---

### Wear, Life, and Maintenance

| Wear mechanism | Cause | Effect |
| --- | --- | --- |
| Fold fatigue and cracking | Repeated flexing at the fold roots | Cracks, leaks, loss of collapse behavior |
| Lip abrasion | Rough or dusty parts | Lip edge rounds off, seal degrades |
| Compression set | Long compression or high temperature | Bellows does not return to free height |
| Chemical attack | Oils, solvents, cleaning agents | Swelling, hardening, or softening of folds |
| Ozone and UV | Outdoor or high-ozone environments | Surface cracking in susceptible compounds |
| Tearing | Sharp edges or burrs | Cuts in lip or bellows |
| Contamination | Dust, oil film, adhesive | Poor seal, slip, part marking |
| Side-loading | Lateral acceleration or misalignment | Uneven fold wear and permanent lean |

**Practices**

- Inspect folds and lips for cracks, flat spots, and permanent lean.
- Clean with a compatible cleaner, and confirm elastomer compatibility before using solvents.
- Replace on condition or on a schedule based on cycle counts. [Inference: life depends heavily on the application. Trend evacuation time, plateau vacuum, and free height to schedule replacement.]
- Keep spare cups for critical stations, and replace cups on a gripper together to keep behavior uniform.
- Record baseline evacuation time, plateau vacuum, and collapsed height when new.

#### Condition Signals

| Signal | Interpretation |
| --- | --- |
| Rising evacuation time | Lip wear, fold cracks, filter loading |
| Lower plateau vacuum | Increased leakage |
| Changed collapsed height | Compression set or fold damage |
| More frequent generator cycling | Rising leak rate |
| Intermittent presence faults | Marginal seal or sway |
| Visible lean or twisted bellows | Side-loading or fatigue |

---

### Comparison with Other Cup Types

| Property | Bellows cup | Flat cup | Foam-seal pad | Oval or elongated cup |
| --- | --- | --- | --- | --- |
| Height compensation | Good to very good | Minimal | Good (foam compression) | Minimal to moderate |
| Tilt and curvature tolerance | Good | Poor | Very good | Moderate |
| Stiffness and positional accuracy | Low to moderate | High | Low | High |
| Shear capacity | Lower | High | Moderate | High |
| Internal volume | Larger | Small | Large | Moderate |
| Evacuation speed | Slower | Fast | Slowest | Moderate |
| Porous or rough surface | Poor to moderate | Poor | Very good | Poor |
| Typical application | Packaging, curved or molded parts, height variation | Sheet metal, glass, smooth panels | Cartons and rough boxes | Long narrow parts |

---

### Application Examples

| Application | Cup choice | Notes |
| --- | --- | --- |
| Packaged goods and trays on conveyors | 2.5-fold bellows, NBR or silicone | Height variation; moderate speed; consider flow limiters |
| Flexible bags and pouches | Small bellows, filtered fitting | Low vacuum; avoid film drawn into the port |
| Molded plastic parts and bottles | Bellows with soft lip | Curved surfaces; non-marking compound if cosmetic |
| Automotive interior trim | Bellows with textured lip | Curved, textured parts; tolerance to position error |
| Stacked cartons and boxes | Large bellows with foam or multi-fold | Check porosity; may need foam pad instead |
| Press and stamping lines (tilted blanks) | PU bellows | Oily, inclined sheets; verify sway control |
| Food handling | Food-grade silicone bellows | Compliance declarations; cleanability |
| Pick from an angled chute or bin | 3.5-fold or 5.5-fold bellows | Large tilt and height tolerance |

---

### Code Examples

#### Python Bellows Sizing Calculator

```python
import math

P_ATM_KPA = 101.3


def to_abs(p_gauge_kpa):
    return P_ATM_KPA + p_gauge_kpa


def effective_area_m2(d_eff_m):
    return math.pi * (d_eff_m / 2.0) ** 2


def holding_force_n(vacuum_kpa, d_eff_m, n_cups=1):
    return abs(vacuum_kpa) * 1000.0 * effective_area_m2(d_eff_m) * n_cups


def net_force_n(vacuum_kpa, d_eff_m, spring_n_per_mm, compression_mm):
    return holding_force_n(vacuum_kpa, d_eff_m) - spring_n_per_mm * compression_mm


def required_force_n(mass_kg, accel_m_s2, safety, g=9.81):
    return safety * mass_kg * (g + accel_m_s2)


def cups_needed(mass_kg, accel_m_s2, safety, vacuum_kpa, d_eff_m):
    f_req = required_force_n(mass_kg, accel_m_s2, safety)
    f_one = holding_force_n(vacuum_kpa, d_eff_m)
    return math.ceil(f_req / f_one), f_req, f_one


def required_stroke_mm(z_error_mm, height_tol_mm, margin_mm):
    return (z_error_mm + height_tol_mm) + margin_mm + (z_error_mm + height_tol_mm) * 0.0 + 0.0


def moment_load_per_cup(total_force_n, offset_m, x_positions_m):
    n = len(x_positions_m)
    sum_x2 = sum(x * x for x in x_positions_m)
    return [total_force_n / n + total_force_n * offset_m * x / sum_x2
            for x in x_positions_m]


def evacuation_time_s(v_l, s_eff_l_s, p_start_abs, p_end_abs):
    return (v_l / s_eff_l_s) * math.log(p_start_abs / p_end_abs)


if __name__ == "__main__":
    n, f_req, f_one = cups_needed(3.0, 3.0, 2.5, -60.0, 0.040)
    print(f"Required force: {f_req:.1f} N")
    print(f"Force per cup: {f_one:.1f} N")
    print(f"Cups needed (force only): {n}")

    f_net = net_force_n(-60.0, 0.040, 0.5, 6.0)
    print(f"Net force with 6 mm compression at 0.5 N/mm: {f_net:.1f} N")

    loads = moment_load_per_cup(60.0, 0.03, [-0.15, 0.0, 0.15])
    print("Per-cup loads (N):", [round(v, 1) for v in loads])

    t_bellows = evacuation_time_s(0.12, 0.4, P_ATM_KPA, to_abs(-60.0))
    t_flat = evacuation_time_s(0.04, 0.4, P_ATM_KPA, to_abs(-60.0))
    print(f"Evacuation time, bellows circuit: {t_bellows:.3f} s")
    print(f"Evacuation time, flat circuit: {t_flat:.3f} s")
```

**Output**

```text
Required force: 96.1 N
Force per cup: 75.4 N
Cups needed (force only): 2
Net force with 6 mm compression at 0.5 N/mm: 72.4 N
Per-cup loads (N): [26.0, 20.0, 14.0]
Evacuation time, bellows circuit: 0.269 s
Evacuation time, flat circuit: 0.090 s
```

In the sizing helper, `required_stroke_mm` returns the tolerance sum plus margin as a simple planning estimate. The spring rate of 0.5 N/mm is an illustrative placeholder, since real values are product-specific.

#### IEC 61131-3 Structured Text: Seal Check and Collapse-Time Wear Trend

```text
VAR_INPUT
    pick_cmd       : BOOL;
    vac_kpa        : REAL;   (* gauge, negative = vacuum *)
END_VAR
VAR_OUTPUT
    seal_ok        : BOOL;
    wear_warning   : BOOL;
    seal_fault     : BOOL;
END_VAR
VAR CONSTANT
    P_SEAL_KPA     : REAL := -50.0;   (* seal threshold: deeper than this = sealed *)
    T_BASE_MS      : REAL := 300.0;   (* baseline time to seal, recorded with new cups *)
    WEAR_RATIO     : REAL := 1.5;     (* warn when time exceeds baseline x ratio *)
END_VAR
VAR
    tSeal          : TON;
    tTimeout       : TON;
    tEvac          : TON;
    evac_ms        : REAL;
END_VAR

(* Seal confirmed when vacuum is deeper than threshold for 80 ms *)
tSeal(IN := pick_cmd AND (vac_kpa <= P_SEAL_KPA), PT := T#80MS);
seal_ok := tSeal.Q;

(* Fault if the seal is not reached within 1.5 s *)
tTimeout(IN := pick_cmd AND NOT seal_ok, PT := T#1500MS);
seal_fault := tTimeout.Q;

(* Measure time from pick command until first reaching the seal threshold *)
tEvac(IN := pick_cmd AND (vac_kpa > P_SEAL_KPA), PT := T#10S);
IF pick_cmd AND (vac_kpa <= P_SEAL_KPA) THEN
    evac_ms := TIME_TO_REAL(tEvac.ET);
END_IF;

IF NOT pick_cmd THEN
    wear_warning := wear_warning OR (evac_ms > T_BASE_MS * WEAR_RATIO);
END_IF;
```

The time-to-seal ratio is an early indicator of lip wear, fold cracks, or filter loading, and the timeout catches a missing part or failed seal. Threshold values are placeholders and must be calibrated per gripper. The elapsed-time conversion is runtime-dependent, so adapt it to the target PLC.

---

### Safety and Standards Considerations

- **Vacuum is not fail-safe.** Loss of supply, power, or a cup seal releases the part. Where a dropped part is hazardous, add mechanical retention, restrict access beneath the load path, and assess the design under ISO 13849-1 or IEC 62061.
- **Sway and swing.** Lateral compliance lets a part swing during acceleration. The swing path, including contact with fixtures and people in collaborative cells, should be part of the risk assessment.
- **Vacuum lifting devices.** Where vacuum is used for lifting loads, specific lifting-device standards and local regulations can apply (for example, EN 13155 for non-fixed load lifting attachments). Applicability depends on the application and jurisdiction. Verify against the relevant requirements.
- **Pneumatic systems.** General rules are in ISO 4414, and graphical symbols are in ISO 1219-1.
- **Robot safety.** Industrial robot requirements are in ISO 10218-1 and -2, and collaborative applications are further treated in ISO/TS 15066.
- **Residual vacuum.** Tanks and lines hold vacuum after power or air is removed. Vent and isolate before maintenance.
- **Material compliance.** Verify food, pharmaceutical, or cleanroom declarations before specifying a compound.
- **Static discharge.** Insulating compounds can build charge on electronic parts. Use antistatic compounds where electrostatic discharge could cause damage.

---

### Troubleshooting

| Symptom | Likely cause | Check or remedy |
| --- | --- | --- |
| Cup does not seal | Dirty or porous surface; worn lip; excessive tilt; part out of reach | Clean surface and lip; check approach height and tilt; replace cup; use a foam pad for porous parts |
| Part swings or sways in transport | Lateral compliance; high acceleration; tall bellows | Reduce acceleration; fewer convolutions; add lateral stops; more or wider-spaced cups |
| Part position varies in Z between picks | Intermediate bellows collapse; vacuum level varies | Ensure full, consistent collapse; add a mechanical stop or face plate |
| Pick response slow | Large bellows volume; long tubing; undersized valve | Fewer convolutions; shorter lines; larger valves; local tank |
| Bellows collapses unevenly or leans | Side-loading; compression set; cup too soft | Check alignment; replace cup; harder compound or conical profile |
| Film or bag drawn into the port | Cup too large; vacuum too deep; no screen | Smaller cups; port screen; reduce vacuum |
| Cracks at fold roots | Fatigue; chemical attack; temperature | Replace; select a compatible, more flexible compound; reduce stroke use |
| Seal lost during acceleration | Low safety factor; vacuum dip; leakage; sway | Recompute with $m(g+a)$; check plateau vacuum; add support |
| Part marked or stained | Compound incompatible or contaminated | Non-marking compound; clean lip; reduce vacuum |
| Vacuum unstable on porous parts | Leak flow comparable to generator capacity | Higher-flow generator; foam seal; larger-area gripper |
| Part sticks on release | Adhesion; electrostatic charge; residual vacuum | Add blow-off; antistatic compound; mechanical stripper |
| Bellows does not fully recover after release | Compression set; high temperature; fatigue | Replace the cup; verify temperature and compound |

**Disclaimer.** The formulas and numeric examples assume idealized conditions: uniform pressure over the effective area, a rigid part, linear moment distribution, constant friction, a linear bellows spring, isothermal gas, and constant pumping speed. Actual behavior varies with bellows geometry and compound, surface condition, temperature, wear, vacuum level, and dynamic loads. Convolution counts, stroke figures, tilt tolerances, hardness ranges, and safety factors are approximate and vendor- or application-dependent. Validate holding force, stroke, and sway behavior with measurements and pick tests on the real hardware, using worst-case parts and surfaces, and confirm safety-related functions against the applicable standards.

---

### Design Checklist

- [ ] Part mass, size, shape, curvature, porosity, surface finish, and temperature characterized
- [ ] Motion profile defined: orientation, peak accelerations, moments
- [ ] Height variation and tilt range estimated, and stroke requirement computed
- [ ] Convolution count chosen as the lowest that covers the stroke need
- [ ] Safety factor chosen for the surface condition and hazard level
- [ ] Working vacuum level chosen within the generator's range
- [ ] Effective diameter and holding force taken from catalog data where available
- [ ] Shear, sway, and moment loading checked, not only vertical force
- [ ] Cup count and layout enclose the CoG, with lateral stops where needed
- [ ] Material chosen for fold fatigue, wear, chemical, temperature, marking, and ESD needs
- [ ] Mounting selected (fixed, swivel, plunger) with compliance needs not duplicated
- [ ] Z repeatability addressed with a mechanical stop or full-collapse operation
- [ ] Evacuation time checked against the cycle budget, including bellows volume
- [ ] Filter and flow limiter considered for flexible, dusty, or partial-coverage picks
- [ ] Generator flow capacity exceeds expected leakage at working vacuum
- [ ] Release method defined (vent, blow-off, stripper)
- [ ] Baseline evacuation time, plateau vacuum, and collapsed height recorded
- [ ] Inspection and replacement schedule defined
- [ ] Mechanical retention and risk assessment completed where part drop is hazardous

---

**Key Points**

- Bellows cups provide height compensation, tilt tolerance, and curvature conformance through their convolutions, at the cost of lateral stiffness and positional accuracy.
- Holding force is approximately $\Delta p\cdot A_{eff}$ per cup, minus a small bellows spring term, and catalog data should be preferred over nominal diameter.
- More convolutions give more stroke and tilt tolerance, but also more volume, slower evacuation, and more sway.
- Collapse under vacuum lifts the part and shifts its Z position, so repeatability needs full collapse or a mechanical stop.
- Fold fatigue is a bellows-specific wear mode, and condition monitoring of evacuation time, plateau vacuum, and free height supports replacement planning.
- Where acceleration is high or position accuracy matters, use fewer convolutions, lateral supports, or a flat cup instead.

**Conclusion**

Bellows suction cups are the compliant counterpart to flat cups. Their convolutions absorb height error, accommodate tilt, and follow curved or textured surfaces, which makes them the usual choice for packaging, molded parts, and loosely positioned workpieces. Good results depend on choosing the fewest convolutions that cover the stroke requirement, sizing for the full load case including shear and sway, laying cups out around the center of gravity with lateral support where needed, and accounting for the larger evacuation volume in the circuit design. Material selection must address fold fatigue as well as lip wear, and Z repeatability needs deliberate treatment because the cup collapses under vacuum. Baselines of evacuation time, plateau vacuum, and collapsed height turn wear into a predictable maintenance event, and where a dropped part is hazardous the design must be backed by risk assessment and mechanical retention.

**Related Topics**

- Flat suction cups: stiffness, shear capacity, and positional accuracy
- Oval and elongated suction cups for long narrow parts
- Foam-seal and sponge vacuum pads for porous and rough surfaces
- Vacuum holding force calculation and safety factors
- Suction cup materials: elastomer properties, fatigue, and marking
- Cup mounting systems: spring plungers, swivel joints, and manifolds
- Multi-cup and multi-zone gripper layout
- Handling flexible films, bags, and pouches with vacuum
- Vacuum generators: ejector and pump selection for leak tolerance
- Blow-off and part release techniques
- Vacuum sensors and monitoring for cup wear detection
- Friction and shear capacity of suction cups