## Oval and Elongated Cups


An **oval cup** (also called an elongated, elliptical, or slot-shaped suction cup) is a vacuum gripping element whose sealing lip follows a stretched outline: a rounded rectangle, an ellipse, or a "racetrack" shape with two semicircular ends joined by straight sides. It combines a large effective area with a narrow footprint. Oval cups are used on long, narrow parts such as profiles, tubes, strips, battens, and narrow trays, where a round cup of equal area would overhang the part edges. This reference covers geometry, variants, materials, holding-force physics with anisotropic loading, orientation, sizing, layout, surface interaction, mounting, wear, integration, and failure modes of oval and elongated cups in robotic end-effectors.

---

### Role and Characteristics

An oval cup is a flat or bellows cup with a non-circular footprint. It inherits the stiffness or compliance of its family and adds directional behavior: strength and stability differ along the long axis and the short axis.

| Characteristic | Oval cup behavior | Implication |
| --- | --- | --- |
| Footprint | Long and narrow | Fits on narrow parts without overhanging the edges |
| Effective area | Large relative to footprint width | More holding force per unit part width than a round cup |
| Moment resistance along the long axis | High; the lip spans a long lever arm | Resists tipping of a long part about its transverse axis |
| Moment resistance across the short axis | Lower; the footprint is narrow | Part can roll about its long axis if loaded off-center |
| Shear capacity | High along both axes for flat versions; direction-dependent in detail | Orient the long axis to the dominant load direction |
| Internal volume | Moderate; larger than a small round flat cup of equal width | Evacuation slower than a round flat cup, faster than a deep bellows |
| Seal sensitivity | Longer lip perimeter, so more length to leak | Needs a flat, even contact strip along the full length |
| Curvature tolerance | Good across the short axis if the part is cylindrical and aligned; poor along a curved long axis | Match the long axis to the straight direction of the part |

**Key Points**

- An oval cup puts large area on narrow parts, and its orientation relative to the part and the load matters.
- The long lip perimeter raises leakage risk where the surface is not flat along the full length.
- Oval cups come as flat and bellows types, so the flat versus bellows trade-off (stiffness versus compliance) still applies.

---

### Terminology and Units

| Term | Meaning |
| --- | --- |
| Major axis length $L$ | Outer length of the sealing lip along the long axis |
| Minor axis width $W$ | Outer width of the sealing lip across the short axis |
| Aspect ratio $AR$ | $L/W$ |
| Effective length $L_{eff}$, width $W_{eff}$ | Dimensions over which vacuum acts; smaller than $L$, $W$ because of lip deflection and lip width |
| Effective area $A_{eff}$ | Area of the vacuum region; depends on the shape model |
| Lip width $b$ | Width of the sealing band |
| Racetrack (stadium) shape | Rectangle with semicircular ends |
| Support ribs | Internal webs that keep the lip from collapsing inward |
| Stroke $s$ | Axial travel (relevant for bellows and plunger-mounted versions) |
| Safety factor $SF$ | Ratio of theoretical to required holding force |

All gas-law and flow work uses **absolute** pressure:

$$p_{abs} = p_{atm} + p_{gauge}$$

with $p_{atm} \approx 101.3$ kPa. Vacuum levels are given as negative gauge pressure (for example, −60 kPa gauge ≈ 41.3 kPa abs).

---

### Geometry and Anatomy

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" font-family="Arial, Helvetica, sans-serif" font-size="13">

<title>Oval Suction Cup, Plan View and Section (svg_diagram)</title>

<rect width="900" height="420" fill="`#ffffff`" />

<text x="450" y="24" text-anchor="middle" font-weight="bold" font-size="16" fill="`#111111`">Oval Suction Cup, Plan View and Section (svg_diagram)</text>

<text x="240" y="56" text-anchor="middle" font-weight="bold" fill="`#111111`">Plan view (from the part side)</text>

<rect x="80" y="90" width="320" height="130" rx="65" ry="65" fill="`#e8f0fe`" stroke="`#222222`" stroke-width="3" />

<rect x="98" y="108" width="284" height="94" rx="47" ry="47" fill="`#ffffff`" stroke="`#222222`" stroke-width="2" />

<line x1="150" y1="155" x2="330" y2="155" stroke="`#888888`" stroke-width="2" stroke-dasharray="6,4" />

<line x1="150" y1="125" x2="150" y2="185" stroke="`#888888`" stroke-width="2" />

<line x1="240" y1="112" x2="240" y2="198" stroke="`#888888`" stroke-width="2" />

<line x1="330" y1="125" x2="330" y2="185" stroke="`#888888`" stroke-width="2" />

<circle cx="240" cy="155" r="9" fill="`#eeeeee`" stroke="`#222222`" stroke-width="2" />

<line x1="80" y1="250" x2="400" y2="250" stroke="`#222222`" stroke-width="1.5" />

<line x1="80" y1="244" x2="80" y2="256" stroke="`#222222`" stroke-width="1.5" />

<line x1="400" y1="244" x2="400" y2="256" stroke="`#222222`" stroke-width="1.5" />

<text x="240" y="272" text-anchor="middle" fill="`#111111`">Major axis length L</text>

<line x1="430" y1="90" x2="430" y2="220" stroke="`#222222`" stroke-width="1.5" />

<line x1="424" y1="90" x2="436" y2="90" stroke="`#222222`" stroke-width="1.5" />

<line x1="424" y1="220" x2="436" y2="220" stroke="`#222222`" stroke-width="1.5" />

<text x="442" y="160" fill="`#111111`">Minor axis width W</text>

<text x="240" y="296" text-anchor="middle" fill="`#111111`">Dashed line: major axis. Ribs and center port shown inside the lip.</text>

<text x="690" y="56" text-anchor="middle" font-weight="bold" fill="`#111111`">Section along the major axis</text>

<rect x="520" y="330" width="340" height="22" fill="`#d9d9d9`" stroke="`#222222`" stroke-width="2" />

<text x="690" y="372" text-anchor="middle" fill="`#111111`">Workpiece surface</text>

<path d="M 540 330 L 565 270 L 815 270 L 840 330 Z" fill="`#e8f0fe`" stroke="`#222222`" stroke-width="2" />

<rect x="670" y="215" width="40" height="55" fill="`#eeeeee`" stroke="`#222222`" stroke-width="2" />

<line x1="690" y1="180" x2="690" y2="215" stroke="`#222222`" stroke-width="3" />

<line x1="600" y1="330" x2="610" y2="280" stroke="`#888888`" stroke-width="2" />

<line x1="690" y1="330" x2="690" y2="280" stroke="`#888888`" stroke-width="2" />

<line x1="780" y1="330" x2="770" y2="280" stroke="`#888888`" stroke-width="2" />

<text x="690" y="205" text-anchor="middle" fill="`#111111`">Vacuum port</text>

<text x="690" y="305" text-anchor="middle" fill="`#111111`">Vacuum chamber</text>

<text x="450" y="404" text-anchor="middle" fill="`#111111`">Long lip perimeter increases leak sensitivity; ribs keep the lip from folding inward.</text>

</svg>

#### Key Geometric Features

| Feature | Function | Design effect |
| --- | --- | --- |
| Aspect ratio $AR$ | Sets how narrow the footprint is for a given area | Higher $AR$ fits narrower parts but weakens the short-axis stability and increases lip perimeter per unit area |
| Lip width $b$ | Contact band | A wide lip tolerates unevenness; a narrow lip raises sealing pressure but is more leak-prone on rough surfaces |
| Internal support ribs | Prevent inward collapse under vacuum | Maintain $A_{eff}$ on long spans; add dead volume |
| End radius | Corner shape of the footprint | Large radii reduce stress concentration and corner leaks; tight corners can lift first |
| Port location and count | Single center port or multiple ports | Long cups may use two ports to equalize vacuum along the length |
| Body style (flat or bellows) | Sets compliance and stroke | See variants below |

#### Variants

| Variant | Description | Typical use |
| --- | --- | --- |
| Flat oval cup | Low-profile, stiff lip with ribbed interior | Extrusions, strips, narrow sheets, profiles with flat top faces |
| Oval bellows cup | Convoluted wall, long stroke | Narrow parts with height variation or slight tilt; tubes |
| Racetrack (stadium) cup | Parallel sides with semicircular ends | Long profiles, boards, battens; better corner sealing than a rectangular outline |
| Rectangular cup with rounded corners | Near-rectangular footprint | Boards and rectangular trays where maximum area is wanted |
| Elongated cup with double lip | Two concentric lips | Redundant sealing along long lengths |
| Oval cup with textured lip | Pattern on the contact face | Oily or wet narrow parts |
| Oval foam-sealed pad | Foam frame in an oval footprint | Narrow porous parts such as boards and narrow cartons |
| Multi-port elongated cup | Two or more ports | Even evacuation along long cups |

Catalog designations for oval, elongated, and racetrack cups vary by manufacturer, so the nomenclature above is descriptive and not a standard.

---

### Materials

Material selection follows the same logic as for round cups: hardness, wear, grip, temperature, chemical resistance, and marking.

| Material | Typical hardness (Shore A) [Inference: typical, vendor-dependent] | Strengths | Limitations |
| --- | --- | --- | --- |
| Nitrile rubber (NBR) | ~50 to 70 | Oil resistance; economical; general-purpose | Limited ozone and UV resistance; may mark parts |
| Silicone (VMQ) | ~40 to 60 | Wide temperature range; soft; non-marking and food-grade grades | Lower abrasion and tear resistance |
| Polyurethane (PU) | ~60 to 95 | Abrasion and cut resistance; stiffness; long lip life | Less compliance; hydrolysis risk in hot, humid conditions [Inference: grade-dependent] |
| Fluoroelastomer (FKM) | ~60 to 80 | High-temperature and chemical resistance | Cost; lower grip |
| EPDM | ~50 to 70 | Weather, ozone, and steam resistance | Poor oil resistance |
| Natural rubber | ~40 to 60 | Soft, high grip | Poor oil and ozone resistance |
| Conductive or antistatic compounds | Varies | Dissipates charge | Often marks parts; check resistivity |

#### Materials Considerations Specific to Elongated Shapes

- **Lip stiffness along the length.** A soft lip on a long cup can ripple or lift along the straight sides when the part is slightly bowed. A harder lip or internal ribs help maintain contact. [Inference: the right balance depends on part flatness and cup length.]
- **Stiffer compounds on long flat cups** resist lateral deformation but need a flatter, cleaner surface to seal.
- **Marking** can appear as a long visible band on a narrow part. Use non-marking compounds where cosmetic quality matters, and test on samples.
- **Temperature.** Long lips on hot extruded profiles accelerate compression set. Verify the rated temperature range per compound.

---

### Holding Force Physics

#### Effective Area for an Oval Footprint

For a racetrack shape with straight length $L_s$ and end-circle diameter $W_{eff}$, the effective area is the rectangle plus one full circle:

$$A_{eff} = L_s\,W_{eff} + \frac{\pi W_{eff}^2}{4}, \qquad L_{eff} = L_s + W_{eff}$$

For an ellipse with effective semi-axes $a$ and $b$:

$$A_{eff} = \pi\,a\,b$$

For a rounded rectangle, the area is approximately $L_{eff}W_{eff}$ less the corner losses. Catalog values for holding force or effective area take precedence over geometric estimates, because the lip width and deflection reduce $A_{eff}$ below the outer dimensions.

**Example**

A racetrack cup has effective width $W_{eff} = 20$ mm and effective straight length $L_s = 60$ mm (so $L_{eff} = 80$ mm):

$$A_{eff} = 0.060\cdot 0.020 + \frac{\pi\,(0.020)^2}{4} = 1.200\times10^{-3} + 3.14\times10^{-4} = 1.514\times10^{-3}\ \text{m}^2$$

At −60 kPa gauge:

$$F_{th} = 60{,}000 \cdot 1.514\times10^{-3} \approx 90.8\ \text{N}$$

A round cup of 20 mm diameter has $A_{eff} \approx 3.14\times10^{-4}$ m² and provides only about 18.8 N at the same vacuum. The oval cup gives about 4.8 times the force on the same part width.

#### Theoretical Holding Force

$$F_{th} = \Delta p\cdot A_{eff}, \qquad \Delta p = p_{atm} - p_{cup}$$

For $n$ cups sharing the load:

$$F_{th,total} = n\,\Delta p\,A_{eff}$$

#### Required Holding Force and Cup Count

For a vertical lift in which suction alone supports the load:

$$F_{req} = SF\cdot m\,(g + a)$$



$$n \ge \frac{SF\cdot m\,(g+a)}{\Delta p\,A_{eff}}$$

**Example**

A 4 kg aluminum profile, 1.2 m long and 30 mm wide, is lifted with $a = 3$ m/s² and $SF = 2$ using racetrack cups with $A_{eff} = 1.514\times10^{-3}$ m² at −60 kPa:

$$F_{req} = 2\cdot 4\cdot(9.81+3) = 102.5\ \text{N}, \qquad n \ge \frac{102.5}{90.8} = 1.13 \Rightarrow n = 2\ \text{(minimum)}$$

A 1.2 m profile carried on two cups also needs a layout that limits sag and tipping, so the cup count and spacing are usually set by stability, not force (see layout).

#### Safety Factors

| Condition | Typical guidance [Inference: application and standard dependent] |
| --- | --- |
| Smooth, flat, clean, rigid profile; vertical lift | 1.5 to 2 |
| Slightly bowed, textured, or painted profiles | 2 to 3 |
| Oily or wet parts | 3 or higher |
| Flexible, thin, or long parts that can sag or flutter | 3 or higher, plus support |
| Hazardous part drop, human exposure | Higher, plus mechanical retention |

#### Direction-Dependent Loading

Two loading directions matter on an oval cup: along the major axis and along the minor axis.

**Shear along either axis** is resisted by friction at the lip:

$$F_{shear,cap} = \mu\,F_n$$

where $F_n$ is the normal force from suction (less any weight supported in compression) and $\mu$ the friction coefficient. The friction capacity is the same in principle in both directions for a flat cup, but the geometry changes how a load is shared across the lip. Friction coefficients depend strongly on materials, contamination, and moisture, and should be measured.

**Moment resistance** is where the two axes differ. The moment capacity of a cup about an axis scales with the second moment of its vacuum area about that axis. For a rectangular footprint of length $L_{eff}$ (along $x$) and width $W_{eff}$ (along $y$), treating the pressure as uniform:

$$M_{x,cap} \sim \Delta p\cdot\frac{L_{eff}\,W_{eff}^2}{6}\quad(\text{tilt about the long axis})$$



$$M_{y,cap} \sim \Delta p\cdot\frac{W_{eff}\,L_{eff}^2}{6}\quad(\text{tilt about the short axis})$$

The ratio of the two is:

$$\frac{M_{y,cap}}{M_{x,cap}} = \frac{L_{eff}}{W_{eff}} = AR_{eff}$$

These are idealizations. They assume a uniform pressure over a rigid rectangular footprint, a part that does not deform, and a seal that stays intact until the pressure on the lightly loaded edge falls to zero (the "kern" limit of the pressure distribution). Real cups lose seal earlier, since the lip must stay in contact. They indicate scaling and are not a design capacity. [Inference: a derating factor from product data or test is needed.]

**Example**

For $L_{eff} = 80$ mm, $W_{eff} = 20$ mm and $\Delta p = 60$ kPa:

$$M_{y,cap} \sim 60{,}000\cdot\frac{0.020\cdot 0.080^2}{6} = 60{,}000\cdot 2.133\times10^{-5} = 1.28\ \text{N·m}$$



$$M_{x,cap} \sim 60{,}000\cdot\frac{0.080\cdot 0.020^2}{6} = 60{,}000\cdot 5.33\times10^{-6} = 0.32\ \text{N·m}$$

The cup resists tilt about its short axis (a see-saw along its length) four times better than tilt about its long axis (rolling across its width). A narrow part carried on a single oval cup is therefore prone to rolling about the cup's long axis if the CoG is offset sideways.

#### Peel Behavior

An oval cup tends to peel from an end if the part flexes along the length. Tilt about the cup's short axis lifts one end and exposes a large perimeter segment. A bellows version tolerates tilt better than a flat version. For long flexible parts, several shorter cups spaced along the length are usually more reliable than one very long cup.

#### Dynamic Effects

- **Acceleration** raises effective weight to $m(g+a)$ in vertical motion.
- **Long parts act as levers.** The end of a long part moves through larger displacements under rotation, and bending or vibration of the part can break the seal at the cup ends.
- **Impact on contact** adds a transient that can lift one end of a long flat cup. Approach slowly and parallel to the surface.

---

### Orientation and Alignment

Orientation selection follows from the part geometry and the dominant load:

| Part and load | Preferred cup orientation | Reason |
| --- | --- | --- |
| Long narrow part, long axis horizontal | Long axis of the cup along the part | Footprint fits the part; large area; high resistance to tipping about the transverse axis |
| Part with dominant acceleration along its length | Long axis along the acceleration | Friction and the lever arm of the lip resist along-length shear |
| Part with dominant sideways acceleration | Check stability; add cups or a side stop | The cup is narrow across, so rolling capacity is lower |
| Off-center CoG across the width | Use two cups spread across, or a wider cup | Increases rolling-moment capacity |
| Cylindrical tube | Long axis along the tube axis, bellows or soft lip | The short axis follows the curvature; the long axis stays straight |
| Curved long axis (arched profile) | Short cups or segmented cups | A long rigid lip cannot follow a curved long axis |

For a cylinder of radius $R$ gripped across the short axis of the cup with width $W$, the lip-to-surface gap at the edges (sagitta) is approximately:

$$g \approx \frac{W^2}{8R}$$

**Example**

For a tube of radius 40 mm and a cup width $W = 20$ mm:

$$g \approx \frac{(0.020)^2}{8\cdot 0.040} = 1.25\ \text{mm}$$

A gap of 1.25 mm across the width is more than a stiff flat lip can close, so a soft lip or bellows cup is required. The sagitta grows with the square of the width, so a narrower cup helps on a tight radius. The relation assumes a circular cross-section and a cup axis through the tube center.

---

### Leakage and Surface Interaction

| Surface | Behavior with oval cups | Mitigation |
| --- | --- | --- |
| Flat, smooth, clean | Excellent seal; strong hold | Standard flat oval cup |
| Slightly bowed along the length | Lip lifts at one end or in the middle | Shorter cups; soft or bellows version; more cups |
| Cylindrical, aligned | Good with a soft lip or bellows | Orient the long axis along the tube; check sagitta |
| Cylindrical, misaligned (long axis across the curve) | Large gap along the lip | Realign; use a round or short cup |
| Rough or textured | Leak along lip grooves | Softer or wider lip; foam pad; higher flow generator |
| Porous (boards, cartons) | Gas passes through the part | Foam-sealed oval pad; high-flow generator |
| Perforated or with slots | Direct leak path | Position the cup on solid areas; use smaller cups |
| Oily or wet | Friction falls | Textured lip; higher safety factor |
| Thin sheet metal strip | Strip flexes under vacuum; edges lift | Support under the strip; shorter cups; ribbed cup |
| Dusty | Particles block the seal | Filters; cleaning cycles; harder lip |

#### Perimeter and Leak Length

The seal length of a racetrack footprint is approximately:

$$P \approx 2L_s + \pi W_{eff}$$

For $L_s = 60$ mm and $W_{eff} = 20$ mm, $P \approx 183$ mm, compared with about 63 mm for a 20 mm round cup. [Inference] If surface roughness makes leakage roughly proportional to seal length, the oval cup has about three times the leak path for roughly five times the force. The ratio of force to seal length is better for the oval cup, which is why it is effective on narrow flat parts, but a rough or uneven surface along the full length can still dominate the leakage budget.

#### System-Level Leakage Requirement

The generator must satisfy:

$$S_{eff} \gg Q_{leak,total}$$

If leakage approaches generator capacity at the working vacuum, the achievable vacuum falls sharply. The vacuum reached at a given leak flow should be read from the manufacturer's vacuum-versus-flow curve.

---

### Sizing and Selection

#### Selection Procedure

```mermaid
flowchart TD
    A["Define part: length, width, mass, flatness, surface, curvature"] --> B["Define motion: acceleration, orientation, moments"]
    B --> C["Choose flat or bellows body from height and tilt tolerance"]
    C --> D["Choose cup width W to fit inside the part with edge margin"]
    D --> E["Choose cup length L from required area"]
    E --> F["Choose safety factor and working vacuum"]
    F --> G["Compute holding force and moment capacity"]
    G --> H{"Force, shear, and rolling margin OK?"}
    H -- No --> I["Lengthen cup, add cups, widen spread, or change body type"]
    I --> E
    H -- Yes --> J{"Seal along full length on this surface?"}
    J -- No --> K["Shorter cups, soft lip, bellows, or foam pad"]
    K --> E
    J -- Yes --> L["Check evacuation time and generator flow vs leakage"]
    L --> M["Validate on hardware with worst-case parts"]
```

#### Choosing Width, Length, and Aspect Ratio

| Decision | Guidance [Inference: guidelines, not specifications] |
| --- | --- |
| Width $W$ | Select to fit within the flat part of the surface, keeping at least the lip width from each edge |
| Length $L$ | Choose from required area, limited by how far the surface stays flat along the length |
| Aspect ratio | Moderate aspect ratios (roughly 2 to 4) balance area with rolling stability; very high ratios behave like a line seal and are sensitive to bowing |
| One long cup versus several short cups | Several shorter cups tolerate bowing and part flexing and give redundancy; one long cup gives a compact footprint and lower fitting count |
| Flat versus bellows | Flat for rigid, accurate, flat parts; bellows for height variation, tilt, or curvature |

#### Cup Count and Layout

For a long part, the layout is set by sag, tipping, and load sharing. The cup group should enclose the CoG, and cups should be spread along the length to limit bending.

For cups at positions $x_i$ relative to the group centroid carrying a total load $F$ offset by $e$ along the length, the approximate load on cup $i$ is:

$$F_i = \frac{F}{n} + \frac{F\,e\,x_i}{\sum_j x_j^2}$$

This treats the cups as identical rigid supports on a rigid part, and is an idealization. For a long flexible part, sag redistributes load toward the cups nearest the CoG, and compliant cups deflect unevenly. [Inference] Validate by testing.

**Example**

Three oval cups at $x = -400$, $0$, and $+400$ mm carry a 50 N load offset by $e = 40$ mm. Then $\sum x_j^2 = 2\cdot 0.4^2 = 0.32\ \text{m}^2$. The outer cup at $x = 0.4$ m:

$$F_i = \frac{50}{3} + \frac{50\cdot 0.04\cdot 0.4}{0.32} = 16.7 + 2.5 = 19.2\ \text{N}$$

The outermost cup carries about 15 % more than average, so its capacity governs.

#### Sag of Long Parts

A long beam supported at its ends deflects under its own weight. For a uniform beam of weight $w$ per unit length, length $\ell$, modulus $E$, and second moment of area $I$, the midspan deflection with two end supports is:

$$\delta = \frac{5\,w\,\ell^4}{384\,E\,I}$$

Cups placed inward from the ends (about 20 % of the length from each end for a two-point lift) reduce the midspan deflection and the end-droop together. [Inference: the best placement depends on the beam stiffness and the tolerance for droop. A common starting point for a two-support lift of a uniform beam is placement about 0.21 of the length from each end, which equalizes the peak bending moments in a simple model.] Deflection under vacuum pick can open the seal at the cup ends, so stiff, short cups and moderate spacing are preferred for flexible profiles.

#### Rules of Thumb

[Inference: guidelines, not specifications]

- Use at least two cups spread along the length for any part longer than a few cup lengths, and more if the part is flexible.
- Keep cups at least the lip width away from edges, and keep the long axis parallel to the straight direction of the part.
- Prefer several moderate-length cups over one very long cup on a part that may bow or flex.
- Add a side stop or a second row of cups if sideways acceleration is high, because the cup is narrow across.
- Avoid placing the cup across a seam, hole, or step in the part.

---

### Mounting and Integration

| Mounting | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Fixed threaded fitting or plate mount | Cup bolted or screwed to a rigid base | Stiff and simple | No height or tilt compensation |
| Two-hole or slot-mount base | Cup flange fixed with two screws | Resists rotation about the port axis | Needs a machined mounting surface |
| Spring plunger | Cup on a spring-loaded stem | Height compensation; gentle contact | Rotation of the stem can turn the cup; use a keyed or anti-rotation plunger |
| Swivel or ball joint | Cup pivots | Tilt tolerance | Lower stiffness; the cup can rotate unless constrained |
| Manifold bar | Several cups on one internally ported bar | Compact; low dead volume | Fixed spacing |
| Flexible hose connection | Short tube to the cup | Easy layout adjustment | Adds dead volume; slower response |

#### Anti-Rotation

An oval cup must hold its orientation relative to the part. A cup on a single round threaded post can rotate under shear and misalign. Use mounts with two fasteners, a keyed stem, a flat on the fitting, or a locknut with an anti-rotation feature. A rotated cup on a narrow part may overhang the edge and lose seal.

#### Vacuum Connection

- Use a port sized to the cup's outlet, with short, wide tubing.
- For long cups, a second port or a centered port with an internal channel helps even out the vacuum along the length. [Inference: product-dependent]
- Add a filter or screen in the fitting for dusty parts.
- Add a flow limiter where cups may be uncovered.

#### Evacuation Time

For a circuit volume $V$ and effective pumping speed $S_{eff}$ at the cup:

$$t \approx \frac{V}{S_{eff}}\ln\frac{p_i}{p_f}$$

This assumes constant pumping speed and overestimates speed at deep vacuum. Manufacturer data take precedence.

**Example**

For a flat oval cup with internal volume 0.03 L and fittings plus tubing 0.03 L, total $V = 0.06$ L, with $S_{eff} = 24$ L/min (0.4 L/s), evacuated from 101.3 kPa abs to 41.3 kPa abs:

$$t \approx \frac{0.06}{0.4}\ln\frac{101.3}{41.3} = 0.15\cdot 0.897 \approx 0.13\ \text{s}$$

#### Approach and Contact

- **Parallelism.** Keep the long axis of the lip parallel to the surface, since tilt about the short axis opens an end.
- **Approach speed.** Slow the robot near contact so the lip seats without bouncing.
- **Compression.** Use a small compression of the lip or stroke so that the seal forms along the full length.
- **Vacuum timing.** Start vacuum at contact for clean smooth parts, and slightly before contact for rough parts.

---

### Comparison with Other Cup Types

| Property | Oval or elongated cup | Round flat cup | Round bellows cup | Foam-seal pad |
| --- | --- | --- | --- | --- |
| Fit on narrow parts | Excellent | Poor to moderate | Poor to moderate | Moderate (oval pad) |
| Area per unit part width | High | Low | Low | High |
| Rolling stability across the width | Lower | Equal in all directions | Equal but compliant | Moderate |
| Along-length moment capacity | High | Equal in all directions | Lower | Moderate |
| Tolerance to bowing along the length | Low (flat) to moderate (bellows) | High (small footprint) | High | High |
| Seal perimeter | Long | Short | Short | Long |
| Orientation sensitivity | High | None | None | Moderate |
| Typical application | Profiles, tubes, strips, boards | General sheet and panel | Packaging, curved parts | Cartons and porous boards |

---

### Wear, Life, and Maintenance

| Wear mechanism | Cause | Effect |
| --- | --- | --- |
| Lip abrasion | Rough extrusions, dust, burrs | Lip edge rounds off, seal degrades along the length |
| Uneven end wear | Tilt about the short axis during contact | Ends wear faster, and leaks start at the ends |
| Compression set | Long compression or high temperature | Lip does not recover to flat |
| Chemical attack | Oils, coolants, cleaning agents | Swelling, hardening, or softening |
| Ozone and UV | Outdoor or high-ozone use | Surface cracking in susceptible compounds |
| Tearing | Sharp edges or burrs at the part | Cuts in the lip |
| Rib or insert fatigue | Repeated flex | Reduced support and lip collapse |
| Contamination | Dust, oil film, adhesive residue | Poor seal, slip, marking |
| Rotation of the cup in its mount | Loose fastening under shear | Misalignment and edge overhang |

**Practices**

- Inspect lips for nicks, flat spots, and uneven end wear.
- Clean the lip with a compatible cleaner, and confirm elastomer compatibility before using solvents.
- Replace on condition or on a cycle-count schedule. [Inference: life depends heavily on the application. Trend evacuation time and plateau vacuum to schedule replacement.]
- Check anti-rotation hardware and torque at defined intervals.
- Record baseline evacuation time and plateau vacuum when new.

#### Condition Signals

| Signal | Interpretation |
| --- | --- |
| Rising evacuation time | Lip wear, leaks at ends, filter loading |
| Lower plateau vacuum | Increased leakage |
| Intermittent presence faults | Marginal seal on a bowed or worn surface |
| Presence fault on one cup only | Local lip damage or misalignment |
| Visible ripple or lift along the lip | Lip too soft or part bowed |

---

### Application Examples

| Application | Cup choice | Notes |
| --- | --- | --- |
| Aluminum or plastic extrusions | Flat racetrack cups, PU or NBR | Spread two or more cups along the length; check flatness along the top face |
| Wood battens and narrow boards | Oval foam-sealed pads or rounded-rectangular cups | Porous surface; high-flow generator |
| Narrow sheet-metal strips and brackets | Flat oval cups with ribs and textured lip | Oily surfaces; add support to limit strip flutter |
| Tubes and pipes | Oval bellows or soft-lip cups with the long axis along the tube | Check sagitta; small width cups for tight radii |
| Narrow trays and long cartons | Oval bellows cups | Moderate height variation; consider flow limiters |
| Glass strips and mirror profiles | Flat silicone oval cups, non-marking | Edge distance control; non-marking compound |
| Plastic trim and molded rails | Oval cups with soft lip | Slight curvature along the length; use shorter cups |
| Window and door frame profiles | Rounded-rectangular flat cups | Long parts; multiple cups with spacing set by sag |

---

### Code Examples

#### Python Oval Cup Calculator

```python
import math

P_ATM_KPA = 101.3


def to_abs(p_gauge_kpa):
    return P_ATM_KPA + p_gauge_kpa


def racetrack_area_m2(l_straight_m, w_eff_m):
    return l_straight_m * w_eff_m + math.pi * w_eff_m ** 2 / 4.0


def racetrack_perimeter_m(l_straight_m, w_eff_m):
    return 2.0 * l_straight_m + math.pi * w_eff_m


def holding_force_n(vacuum_kpa, area_m2, n_cups=1):
    return abs(vacuum_kpa) * 1000.0 * area_m2 * n_cups


def required_force_n(mass_kg, accel_m_s2, safety, g=9.81):
    return safety * mass_kg * (g + accel_m_s2)


def cups_needed(mass_kg, accel_m_s2, safety, vacuum_kpa, area_m2):
    f_req = required_force_n(mass_kg, accel_m_s2, safety)
    f_one = holding_force_n(vacuum_kpa, area_m2)
    return math.ceil(f_req / f_one), f_req, f_one


def moment_capacity_nm(vacuum_kpa, l_eff_m, w_eff_m):
    dp = abs(vacuum_kpa) * 1000.0
    m_short_axis_tilt = dp * w_eff_m * l_eff_m ** 2 / 6.0
    m_long_axis_roll = dp * l_eff_m * w_eff_m ** 2 / 6.0
    return m_short_axis_tilt, m_long_axis_roll


def sagitta_m(width_m, radius_m):
    return width_m ** 2 / (8.0 * radius_m)


def moment_load_per_cup(total_force_n, offset_m, x_positions_m):
    n = len(x_positions_m)
    sum_x2 = sum(x * x for x in x_positions_m)
    return [total_force_n / n + total_force_n * offset_m * x / sum_x2
            for x in x_positions_m]


def evacuation_time_s(v_l, s_eff_l_s, p_start_abs, p_end_abs):
    return (v_l / s_eff_l_s) * math.log(p_start_abs / p_end_abs)


if __name__ == "__main__":
    area = racetrack_area_m2(0.060, 0.020)
    print(f"Effective area: {area * 1e6:.0f} mm^2")
    print(f"Seal perimeter: {racetrack_perimeter_m(0.060, 0.020) * 1000:.0f} mm")

    f_one = holding_force_n(-60.0, area)
    print(f"Force per cup at -60 kPa: {f_one:.1f} N")

    n, f_req, _ = cups_needed(4.0, 3.0, 2.0, -60.0, area)
    print(f"Required force: {f_req:.1f} N, cups needed (force only): {n}")

    m_tilt, m_roll = moment_capacity_nm(-60.0, 0.080, 0.020)
    print(f"Moment capacity (short-axis tilt): {m_tilt:.2f} N*m")
    print(f"Moment capacity (long-axis roll): {m_roll:.2f} N*m")

    print(f"Sagitta on R=40 mm, W=20 mm: {sagitta_m(0.020, 0.040) * 1000:.2f} mm")

    loads = moment_load_per_cup(50.0, 0.04, [-0.4, 0.0, 0.4])
    print("Per-cup loads (N):", [round(v, 1) for v in loads])

    t = evacuation_time_s(0.06, 0.4, P_ATM_KPA, to_abs(-60.0))
    print(f"Evacuation time: {t:.3f} s")
```

**Output**

```text
Effective area: 1514 mm^2
Seal perimeter: 183 mm
Force per cup at -60 kPa: 90.8 N
Required force: 102.5 N, cups needed (force only): 2
Moment capacity (short-axis tilt): 1.28 N*m
Moment capacity (long-axis roll): 0.32 N*m
Sagitta on R=40 mm, W=20 mm: 1.25 mm
Per-cup loads (N): [19.2, 16.7, 14.2]
Evacuation time: 0.134 s
```

The moment capacities are idealized scaling values from a uniform-pressure rigid-footprint model and are not design capacities. The evacuation time rounds to 0.13 s in the worked example above.

#### IEC 61131-3 Structured Text: Per-Cup Seal Monitoring

```text
VAR_INPUT
    pick_cmd       : BOOL;
    vac_a_kpa      : REAL;   (* gauge, cup or zone A, negative = vacuum *)
    vac_b_kpa      : REAL;   (* gauge, cup or zone B *)
END_VAR
VAR_OUTPUT
    seal_ok        : BOOL;
    imbalance_warn : BOOL;
    seal_fault     : BOOL;
END_VAR
VAR CONSTANT
    P_SEAL_KPA     : REAL := -50.0;   (* seal threshold *)
    IMBALANCE_KPA  : REAL := 15.0;    (* allowed difference between zones *)
END_VAR
VAR
    tSealA         : TON;
    tSealB         : TON;
    tTimeout       : TON;
    tImb           : TON;
END_VAR

(* Each zone must reach the seal threshold for 80 ms *)
tSealA(IN := pick_cmd AND (vac_a_kpa <= P_SEAL_KPA), PT := T#80MS);
tSealB(IN := pick_cmd AND (vac_b_kpa <= P_SEAL_KPA), PT := T#80MS);
seal_ok := tSealA.Q AND tSealB.Q;

(* Fault if both zones are not sealed within 1.5 s *)
tTimeout(IN := pick_cmd AND NOT seal_ok, PT := T#1500MS);
seal_fault := tTimeout.Q;

(* Imbalance warning: one end or cup seals worse than the other *)
tImb(IN := seal_ok AND (ABS(vac_a_kpa - vac_b_kpa) > IMBALANCE_KPA), PT := T#300MS);
imbalance_warn := tImb.Q;
```

Two sensing points, one near each end of a long cup or on two cups of a pair, expose a local leak or a rolling tilt that a single sensor would average out. Threshold values are placeholders and must be calibrated per gripper.

---

### Safety and Standards Considerations

- **Vacuum is not fail-safe.** Loss of supply, power, or the seal releases the part. A long part that releases at one end can swing or fall in an unpredictable direction. Add mechanical retention, restrict access beneath the load path, and assess the design under ISO 13849-1 or IEC 62061.
- **Long, heavy, or sharp parts.** Profiles and tubes may have sharp edges and large inertia. Include the swing path and end-of-part motion in the risk assessment, especially in collaborative cells.
- **Vacuum lifting devices.** Where vacuum is used for lifting loads, lifting-device standards and local regulations can apply (for example, EN 13155 for non-fixed load lifting attachments). Applicability depends on the application and jurisdiction. Verify against the relevant requirements.
- **Pneumatic systems.** General rules are in ISO 4414, and graphical symbols are in ISO 1219-1.
- **Robot safety.** Industrial robot requirements are in ISO 10218-1 and -2, and collaborative applications are further treated in ISO/TS 15066.
- **Residual vacuum.** Tanks and lines hold vacuum after power or air is removed. Vent and isolate before maintenance.
- **Material compliance.** Verify food, pharmaceutical, or cleanroom declarations before specifying a compound.
- **Static discharge.** Insulating compounds can build charge on electronic parts. Use antistatic compounds where electrostatic discharge could cause damage.

---

### Troubleshooting

| Symptom | Likely cause | Check or remedy |
| --- | --- | --- |
| Cup does not seal along its full length | Part bowed or uneven; lip worn; cup tilted about the short axis | Check flatness; use shorter cups or a bellows version; replace the cup; align parallel |
| Leak starts at one end | End wear; tilt; part flexing | Inspect ends; improve parallelism; add a cup; use a stiffer part support |
| Part rolls about the long axis | Narrow footprint; CoG offset sideways; low rolling capacity | Add a second row of cups; widen the spread; use a wider cup; add a side stop |
| Part sags and peels at the ends | Long flexible part; cups too far apart or too close to the ends | Move cups inward; add cups; use stiffer support |
| Cup rotates in its mount | Single round thread; loose fastener | Use a two-hole base, key, or anti-rotation feature; torque fasteners |
| Cup overhangs the part edge | Misalignment; cup too wide | Realign; select a narrower cup; improve positioning accuracy |
| Large gap on a tube | Cup oriented across the curvature or too wide | Orient the long axis along the tube; reduce width; use a soft or bellows cup |
| Pick response slow | Long tubing; undersized valve; large cup volume | Shorten lines; larger valves; move valves near the cup |
| Vacuum uneven along a long cup | Single port on a very long cup | Use a two-port cup or an internal channel; use two shorter cups |
| Leakage increases over weeks | Lip wear; contamination; loaded filter | Inspect and clean the lip; replace; check filter pressure drop |
| Part marked along a band | Compound incompatible or contaminated | Non-marking compound; clean the lip; reduce vacuum |
| Vacuum unstable on porous boards | Leak flow comparable to generator capacity | Foam-sealed oval pad; higher-flow generator |
| Part sticks on release | Adhesion; electrostatic charge; residual vacuum | Add blow-off; antistatic compound; mechanical stripper |

**Disclaimer.** The formulas and numeric examples assume idealized conditions: uniform pressure over the effective area, a rigid part and footprint, a linear distribution of moment loads, constant friction, an ideal beam model for sag, isothermal gas, and constant pumping speed. Actual behavior varies with lip geometry and material, surface condition, flatness along the length, temperature, wear, vacuum level, and dynamic loads. Aspect ratios, hardness ranges, safety factors, and placement fractions are approximate and application- or vendor-dependent. Validate holding force, moment capacity, and seal behavior with measurements and pick tests on the real hardware, using worst-case parts and surfaces, and confirm safety-related functions against the applicable standards.

---

### Design Checklist

- [ ] Part length, width, mass, flatness along the length, curvature, porosity, and surface finish characterized
- [ ] Motion profile defined: orientation, peak accelerations along and across the part, moments
- [ ] Flat or bellows body chosen from height variation and tilt tolerance
- [ ] Cup width selected to fit inside the part with edge margin
- [ ] Cup length selected from the required area and the flat length available
- [ ] Safety factor chosen for the surface condition and hazard level
- [ ] Working vacuum level chosen within the generator's range
- [ ] Effective area and holding force taken from catalog data where available
- [ ] Rolling (long-axis) and tilting (short-axis) moment capacities checked
- [ ] Sagitta checked on cylindrical parts
- [ ] Cup count and spacing set for stability, sag, and load sharing
- [ ] Anti-rotation mounting selected
- [ ] Material chosen for wear, chemical, temperature, marking, and ESD needs
- [ ] Evacuation time checked against the cycle budget
- [ ] Filter and flow limiter considered for dusty or partial-coverage picks
- [ ] Generator flow capacity exceeds expected leakage at working vacuum
- [ ] Per-cup or per-end vacuum monitoring considered for long parts
- [ ] Release method defined (vent, blow-off, stripper)
- [ ] Baseline evacuation time and plateau vacuum recorded
- [ ] Inspection and replacement schedule defined
- [ ] Mechanical retention and risk assessment completed where part drop is hazardous

---

**Key Points**

- Oval and elongated cups deliver large holding force on narrow parts, because area grows with length while width stays small.
- Strength is direction-dependent: along-length moment capacity scales with $L_{eff}^2$ and rolling capacity with $W_{eff}^2$, so the aspect ratio sets how much more stable the cup is against tilting than against rolling.
- The long seal perimeter makes the cup sensitive to bowing, roughness, and tilt along its length, so shorter or bellows cups are often better on parts that are not flat.
- Orientation matters: align the long axis with the straight direction of the part and the dominant load, and on tubes keep it along the axis.
- Anti-rotation mounting keeps the cup aligned with the part under shear.
- For long parts, cup spacing is governed by sag, tipping, and load sharing as much as by holding force.

**Conclusion**

Oval and elongated cups solve a specific problem: gripping narrow, long parts with enough area to carry the load without overhanging the edges. Their performance depends on choosing width to fit the part, length to match the flat extent along the surface, and body type (flat or bellows) to match tolerance and curvature. Because the footprint is anisotropic, orientation, rolling stability, and anti-rotation mounting need explicit attention, and the longer seal perimeter raises sensitivity to bowing and surface condition. For long parts, spreading several cups to control sag and load sharing usually matters more than raw force. Baselines of evacuation time and plateau vacuum, ideally monitored at more than one point on a long cup, convert wear and local leaks into predictable maintenance, and where a dropped part is hazardous the design needs risk assessment and mechanical retention.

**Related Topics**

- Flat suction cups: stiffness, shear capacity, and positional accuracy
- Bellows suction cups: compliance, stroke, and tilt tolerance
- Foam-seal and sponge vacuum pads for porous and rough surfaces
- Vacuum holding force calculation and safety factors
- Moment loading and cup layout for long parts
- Suction cup materials: elastomer properties, wear, and marking
- Cup mounting systems: anti-rotation bases, spring plungers, and manifolds
- Handling tubes, profiles, and extrusions with vacuum
- Multi-cup and multi-zone gripper layout
- Vacuum generators: ejector and pump selection for leak tolerance
- Blow-off and part release techniques
- Vacuum sensors and per-zone monitoring