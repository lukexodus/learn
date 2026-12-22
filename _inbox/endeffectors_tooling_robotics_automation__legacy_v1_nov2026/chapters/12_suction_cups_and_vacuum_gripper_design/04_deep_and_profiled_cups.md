## Deep and Profiled Cups


A **deep cup** is a vacuum gripping element with a tall, cup-shaped or conical body and a relatively large internal volume, whose lip sits well below the fitting so it can reach into recesses, seal on strongly curved surfaces, and wrap around convex shapes. A **profiled cup** is a cup whose sealing lip, body, or contact face is deliberately shaped to match a specific part geometry or surface condition: concave or convex contour matching, grooved or ribbed contact faces, angled lips, spherical or cylindrical profiles, and custom molded shapes. Together these cups cover cases where flat and bellows cups cannot seal, such as domes, bottles, balls, tubes, ribbed housings, and textured or contoured surfaces. This reference covers geometry, variants, materials, holding-force physics for curved contact, profile matching, volume and evacuation effects, mounting, leakage, wear, integration, and failure modes for deep and profiled cups in robotic end-effectors.

---

### Role and Characteristics

Deep and profiled cups are selected when the surface is not flat enough for a flat cup and when bellows compliance alone does not give a reliable seal or a repeatable position.

| Characteristic | Deep or profiled cup behavior | Implication |
| --- | --- | --- |
| Surface conformity | Lip and body deform around or into a curved surface; profiled lips match a defined contour | Seals on domes, cylinders, spheres, and ribbed or contoured parts |
| Reach | Tall body places the lip away from the fitting | Reaches into recesses and clears nearby features |
| Internal volume | Large for deep cups | Slower evacuation, more air use per cycle, larger release volume |
| Height compensation | Moderate; depends on wall flexibility | Some tolerance to Z error, usually less than a multi-fold bellows |
| Lateral stiffness | Low to moderate; tall walls can sway | Part position is less tightly constrained than with a flat cup |
| Seal on textured surfaces | Good with grooved, soft, or wide profiled lips | Reduces leakage on embossed or leather-grain surfaces |
| Part-specific fit | A profiled lip can be molded to one geometry | Highest holding force and positioning for that part, poor for others |
| Wear points | Lip, wall flex zones, and profile edges | Wall fatigue and lip wear both limit life |

**Key Points**

- Deep cups buy reach and conformity with volume and reduced stiffness. Profiled cups buy fit with loss of versatility.
- Holding force still follows the pressure differential times the area enclosed by the lip, but on a curved surface the force direction and the seal geometry both change.
- Larger internal volume dominates the evacuation time, so the pneumatic circuit must be designed around it.

---

### Terminology and Units

| Term | Meaning |
| --- | --- |
| Deep cup | Cup with a tall wall, typically a depth comparable to or larger than its lip diameter [Inference: product-dependent] |
| Profiled cup | Cup with a lip, face, or body shaped to a target contour |
| Lip diameter $D$ | Outer diameter of the sealing lip |
| Effective diameter $D_{eff}$ | Diameter of the area over which vacuum acts, smaller than $D$ because of lip width and deflection |
| Depth $h$ | Axial height from the lip plane to the fitting |
| Surface radius of curvature $R$ | Radius of the part surface at the contact zone (positive convex, negative concave) |
| Sagitta $g$ | Gap between a flat lip plane and a curved surface at the lip edge |
| Contact profile | Shape of the lip face (flat, concave, convex, grooved, angled) |
| Nesting | Property of a cup to fit into a recess or around a convex feature |
| Spring rate $k$ | Axial force per unit compression of the body |
| Safety factor $SF$ | Ratio of theoretical to required holding force |

All gas-law and flow work uses **absolute** pressure:

$$p_{abs} = p_{atm} + p_{gauge}$$

with $p_{atm} \approx 101.3$ kPa. Vacuum levels are given as negative gauge pressure (for example, −60 kPa gauge ≈ 41.3 kPa abs).

---

### Geometry and Anatomy

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" font-family="Arial, Helvetica, sans-serif" font-size="13">

<title>Deep Cup on a Convex Part and Profiled Cup on a Concave Part (svg_diagram)</title>

<rect width="900" height="430" fill="`#ffffff`" />

<text x="450" y="24" text-anchor="middle" font-weight="bold" font-size="16" fill="`#111111`">Deep Cup on a Convex Part and Profiled Cup on a Concave Part (svg_diagram)</text>

<text x="230" y="56" text-anchor="middle" font-weight="bold" fill="`#111111`">Deep cup on a dome</text>

<path d="M 100 390 Q 230 250 360 390 Z" fill="`#d9d9d9`" stroke="`#222222`" stroke-width="2" />

<text x="230" y="410" text-anchor="middle" fill="`#111111`">Convex part (radius R)</text>

<path d="M 140 330 L 170 160 L 290 160 L 320 330 Z" fill="`#e8f0fe`" stroke="`#222222`" stroke-width="2" />

<rect x="205" y="110" width="50" height="50" fill="`#eeeeee`" stroke="`#222222`" stroke-width="2" />

<line x1="230" y1="75" x2="230" y2="110" stroke="`#222222`" stroke-width="3" />

<line x1="380" y1="250" x2="316" y2="320" stroke="`#555555`" stroke-width="1" />

<text x="384" y="254" fill="`#111111`">Sealing lip</text>

<line x1="380" y1="200" x2="300" y2="200" stroke="`#555555`" stroke-width="1" />

<text x="384" y="204" fill="`#111111`">Deep wall (depth h)</text>

<text x="670" y="56" text-anchor="middle" font-weight="bold" fill="`#111111`">Profiled cup in a recess</text>

<path d="M 520 300 L 560 300 L 580 350 L 760 350 L 780 300 L 820 300 L 820 390 L 520 390 Z" fill="`#d9d9d9`" stroke="`#222222`" stroke-width="2" />

<text x="670" y="410" text-anchor="middle" fill="`#111111`">Concave seat in the part</text>

<path d="M 590 345 L 610 210 L 730 210 L 750 345 Z" fill="`#fff4e0`" stroke="`#222222`" stroke-width="2" />

<rect x="645" y="160" width="50" height="50" fill="`#eeeeee`" stroke="`#222222`" stroke-width="2" />

<line x1="670" y1="125" x2="670" y2="160" stroke="`#222222`" stroke-width="3" />

<line x1="590" y1="345" x2="750" y2="345" stroke="`#c0392b`" stroke-width="3" />

<text x="670" y="268" text-anchor="middle" fill="`#111111`">Lip profile matches seat</text>

<text x="450" y="426" text-anchor="middle" fill="`#111111`">Deep cups follow curvature through wall deformation; profiled cups match a defined contour.</text>

</svg>

#### Key Geometric Features

| Feature | Function | Design effect |
| --- | --- | --- |
| Depth $h$ | Sets reach and internal volume | Greater depth gives more reach and conformity but more volume and sway |
| Wall thickness and taper | Sets stiffness and collapse behavior | Thick or conical walls resist buckling and sway; thin walls conform more easily |
| Lip profile | Sets how the seal forms on the surface | Concave profiles nest on convex parts; convex profiles enter recesses; grooved profiles break surface films |
| Lip width and angle | Sets sealing pressure distribution | Wide lips tolerate roughness; steep angles tolerate tilt |
| Internal support structure | Prevents inward lip collapse under vacuum | Maintains $A_{eff}$ on tall or thin-walled cups |
| Fitting and port | Connects to the vacuum line | Port diameter limits flow into a large volume |
| Insert or core | Reduces dead volume or adds a rigid stop | Faster evacuation; limits collapse and position drift |

#### Variants

| Variant | Description | Typical use |
| --- | --- | --- |
| Deep conical cup | Tall conical wall, large lip | Domed or convex parts, spherical items, large radii |
| Deep cylindrical cup | Tall straight wall | Recessed surfaces, parts with raised neighbors |
| Deep cup with core insert | Rigid or foam insert reduces internal volume | Faster pick and release |
| Concave-lip profiled cup | Lip face curved to match a convex part | Balls, bottle shoulders, rounded caps |
| Convex-lip profiled cup | Lip face curved to enter a concave seat | Dished parts, bowl-shaped items |
| Cylinder-matched profiled cup | Lip radius matched to a tube or can | Tubes, cans, round bars |
| Grooved or ribbed-face cup | Concentric or radial grooves on the contact face | Wet, oily, or film-covered surfaces |
| Angled-lip cup | Lip plane inclined relative to the axis | Picking from inclined surfaces or chutes |
| Custom molded profiled cup | Lip molded to a specific part contour | Dedicated tooling for one part family |
| Textured-face profiled cup | Micro-pattern on the lip | Glossy or sticky surfaces |
| Profiled cup with sealing skirt | Soft outer skirt around a stiffer lip | Rough or slightly irregular surfaces |

Catalog names vary by manufacturer, so the variant names above are descriptive and not a standard.

---

### Materials

Material choice sets conformity, grip, wear, temperature range, chemical resistance, and marking.

| Material | Typical hardness (Shore A) [Inference: typical, vendor-dependent] | Strengths | Limitations |
| --- | --- | --- | --- |
| Nitrile rubber (NBR) | ~40 to 60 | Oil resistance; economical; general-purpose | Limited ozone and UV resistance; may mark parts |
| Silicone (VMQ) | ~30 to 55 | Soft, conforms well, wide temperature range, non-marking and food-grade grades | Lower abrasion and tear resistance; can attract dust |
| Polyurethane (PU) | ~60 to 90 | Abrasion and cut resistance; holds profile shape | Stiffer, so less conformity; hydrolysis risk in hot humid use [Inference: grade-dependent] |
| Fluoroelastomer (FKM) | ~60 to 75 | High-temperature and chemical resistance | Cost; lower grip |
| EPDM | ~40 to 60 | Steam, ozone, and weather resistance | Poor oil resistance |
| Natural rubber | ~30 to 50 | Very soft, high grip | Poor oil and ozone resistance |
| Conductive or antistatic compounds | Varies | Dissipates charge | Often marks parts; check resistivity |
| Dual-hardness molded cups | Soft lip over a stiffer body | Conforming seal with stable wall | Higher cost; limited catalog range |

#### Material Considerations for Deep and Profiled Cups

- **Wall stiffness versus conformity.** A soft deep wall follows curvature but sways and can buckle. A harder wall resists sway and collapses predictably but needs a better-matched surface. A dual-hardness design separates the two functions.
- **Profile retention.** A profiled lip only works while it keeps its shape. Compression set and swelling change the contour, so profile-matched cups need compounds with low compression set and compatibility with the process fluids. [Inference: profile life is usually set by lip wear and set, not by fatigue.]
- **Wall fatigue.** Tall walls flex on every cycle. Elastic compounds generally tolerate repeated flexing better than hard ones.
- **Marking.** The large contact area of profiled cups can leave a visible ring or contour. Use non-marking compounds and test on sample parts if the finish is cosmetic.
- **Temperature.** Hot parts accelerate hardening and set in the lip and walls. Verify the rated range per compound.

---

### Holding Force Physics

#### Force on a Curved Contact

The holding force of a cup is still the pressure differential acting over the area enclosed by the seal:

$$F_{th} = \Delta p \cdot A_{eff}, \qquad \Delta p = p_{atm} - p_{cup}$$

On a flat surface, this force acts along the cup axis. On a curved surface the lip encloses a spherical cap or cylindrical patch, and the useful force is the component of the pressure force along the lifting direction. Atmospheric pressure acts on the outside of the part surface and the cup pressure acts inside the sealed zone, so the net force on the part is the pressure differential times the area projected onto a plane perpendicular to the lifting direction. For a cup with its axis along the lift direction, the relevant area is the projected area of the sealed patch, which is the area enclosed by the lip as seen along the axis:

$$A_{proj} = \frac{\pi D_{eff}^2}{4}$$

so the axial holding force is $F = \Delta p\,A_{proj}$, the same relation as for a flat cup of the same projected diameter. The curved surface area is larger than the projected area, but it does not add axial force.

**Example**

A deep cup with projected effective diameter $D_{eff} = 60$ mm on a spherical part at −50 kPa gauge:

$$A_{proj} = \frac{\pi(0.060)^2}{4} = 2.827\times10^{-3}\ \text{m}^2, \qquad F_{th} = 50{,}000\cdot 2.827\times10^{-3} \approx 141.4\ \text{N}$$

[Inference] Catalog holding-force data, where published for a given cup and surface radius, should take precedence over this estimate, because lip deflection on curved surfaces reduces the effective diameter below the nominal value.

#### Tilted Cup Axis

If the cup axis is inclined by an angle $\phi$ from the lift direction (for example, when gripping the side of a curved part), only the axial component acts upward, and the remainder acts as shear on the lip:

$$F_{lift} = F_{th}\cos\phi, \qquad F_{lat} = F_{th}\sin\phi$$

The seal must also resist the lateral component by friction and by the geometry of the lip. For part weight $W = m g$ supported by suction alone on a vertical surface ($\phi = 90^\circ$), friction must carry the entire weight:

$$\mu\,F_{th} \ge SF\cdot m\,(g+a)$$

**Example**

A cup with $F_{th} = 120$ N is pressed against a vertical wall of a part of mass 3 kg with $\mu = 0.6$ and $SF = 2$, with negligible acceleration:

$$\mu F_{th} = 0.6\cdot 120 = 72\ \text{N}, \qquad SF\cdot m g = 2\cdot 3\cdot 9.81 = 58.9\ \text{N}$$

The friction capacity of 72 N exceeds the 58.9 N requirement, so a single cup would hold in this idealized case. Friction coefficients vary strongly with surface condition and should be measured. A margin for oil, moisture, and lip wear is usually needed.

#### Required Holding Force and Cup Count

For a lift in which suction alone supports the load along the cup axis:

$$F_{req} = SF\cdot m\,(g + a)$$



$$n \ge \frac{SF\cdot m\,(g+a)}{\Delta p\,A_{proj}\cos\phi}$$

**Example**

A 2 kg bottle is lifted with $a = 3$ m/s², $SF = 2.5$, and cups with $A_{proj} = 2.827\times10^{-3}$ m² at −50 kPa, axis aligned with the lift ($\phi = 0$):

$$F_{req} = 2.5\cdot 2\cdot(9.81+3) = 64.1\ \text{N}, \qquad n \ge \frac{64.1}{141.4} = 0.45 \Rightarrow n = 1\ \text{(force only)}$$

A single cup satisfies the force requirement, but stability and moment capacity usually call for more than one cup unless the cup is large and the part is compact and centered.

#### Safety Factors

| Condition | Typical guidance [Inference: application and standard dependent] |
| --- | --- |
| Rigid, smooth part with matched profile, vertical lift | 1.5 to 2 |
| Curved part with a generic deep cup | 2 to 3 |
| Textured, oily, or wet curved surfaces | 3 or higher |
| Flexible or thin-walled parts | 3 or higher, with support |
| Inclined or vertical surface gripping (friction-dependent) | 3 or higher |
| Hazardous part drop, human exposure | Higher, plus mechanical retention |

#### Shear, Sway, and Moments

A deep wall deflects laterally under shear, so the part sways relative to the gripper. The lateral displacement is approximately:

$$x_{lat} \approx \frac{F_{lat}}{k_{lat}}$$

with $k_{lat}$ the lateral stiffness of the cup body. [Inference: $k_{lat}$ falls steeply with depth and is best taken from product data or measured.] To limit sway:

- Use a shorter or conical body, or a dual-hardness cup with a stiffer wall.
- Add a core or insert that limits collapse and lateral travel.
- Add lateral stops or a rigid face plate alongside the cup.
- Use more cups, spread around the center of gravity.
- Reduce acceleration or smooth the motion profile.

A matched profile adds mechanical constraint, because the lip nests on the part, which reduces sliding and rotation about the cup axis. A profile-matched cup on a spherical or cylindrical part resists rotation about the axis only through friction, so the moment about the cup axis is limited by:

$$M_{z,cap} \approx \mu\,F_{th}\,r_{eff}$$

where $r_{eff}$ is an effective friction radius of the contact (on the order of 60 to 70 % of the lip radius for a uniform annular contact, [Inference: depends on the pressure distribution]).

---

### Profile Matching and Curvature Compatibility

#### Sagitta of a Flat Lip on a Curved Surface

A flat lip of diameter $D$ placed on a convex surface of radius $R$ leaves a gap at the lip edge of:

$$g \approx \frac{D^2}{8R}$$

**Example**

A 40 mm lip on a sphere of radius 100 mm:

$$g \approx \frac{(0.040)^2}{8\cdot 0.100} = 2.0\ \text{mm}$$

A gap of 2 mm exceeds what a stiff flat lip can close, so a soft deep cup, a bellows, or a profiled lip is required. The gap grows with the square of the lip diameter, so reducing cup diameter is a direct way to improve sealing on tight curvature, at the cost of holding force.

#### Curvature Match

For a cylinder gripped with a cup whose lip is matched to radius $R_c$ on a part of radius $R_p$, the residual mismatch gives a gap of order:

$$\delta \approx \frac{D^2}{8}\left|\frac{1}{R_p} - \frac{1}{R_c}\right|$$

[Inference] This is a first-order estimate for a lip diameter small relative to the radii. If $\delta$ is within the lip's compliance (a few tenths of a millimeter for soft lips on clean surfaces, product-dependent), the cup seals reliably, and a single profile covers a range of part radii around its nominal.

**Example**

A cup matched to $R_c = 40$ mm with $D = 30$ mm is used on parts with $R_p = 45$ mm:

$$\delta \approx \frac{(0.030)^2}{8}\left|\frac{1}{0.045} - \frac{1}{0.040}\right| = 1.125\times10^{-4}\cdot|22.22 - 25.00| = 1.125\times10^{-4}\cdot 2.78 \approx 3.1\times10^{-4}\ \text{m}$$

The residual gap is about 0.31 mm, which a soft profiled lip can typically absorb. A part radius of 60 mm would give a larger mismatch and call for a different profile.

#### Concave and Recessed Surfaces

A convex-lip profiled cup enters a concave seat, and a deep cup can reach a recessed surface. Both depend on clearance around the cup wall. The wall must not touch raised features when the cup is compressed. The effective lip must lie fully on the recessed surface, so the recess must be wider than the lip plus the positioning error of the robot.

#### Texture and Grooves

Grooves on the lip face drain moisture and break oil films, which improves friction on wet or oily parts. On very smooth, dry surfaces, grooves add leak paths, so a plain lip seals better. [Inference: the net effect depends on the groove geometry and the surface condition.]

---

### Evacuation Volume and Response

A deep cup encloses a larger volume than a flat or bellows cup of the same lip diameter, so evacuation and release take longer. For a circuit volume $V$ and effective pumping speed $S_{eff}$ at the cup:

$$t \approx \frac{V}{S_{eff}}\ln\frac{p_i}{p_f}$$

This assumes constant pumping speed, which overestimates speed at deep vacuum. Manufacturer evacuation-time data take precedence.

**Example**

A deep cup with internal volume 0.25 L, plus fitting and tubing of 0.05 L, total $V = 0.30$ L, with $S_{eff} = 30$ L/min (0.5 L/s), evacuated from 101.3 kPa abs to 51.3 kPa abs (−50 kPa gauge):

$$t \approx \frac{0.30}{0.5}\ln\frac{101.3}{51.3} = 0.6\cdot 0.680 \approx 0.41\ \text{s}$$

A flat cup with a 0.04 L circuit under the same conditions takes about $0.08\cdot0.680 = 0.054$ s. The deep cup's volume raises evacuation time roughly seven-fold in this example.

#### Reducing Volume and Response Time

| Measure | Effect |
| --- | --- |
| Core insert or foam filler in the cup | Reduces internal volume directly |
| Shorter body or conical profile | Less volume for the same lip diameter |
| Generator with higher flow, or a local vacuum tank | Shorter evacuation time |
| Valve and tee close to the cup | Smaller line volume |
| Larger port and tubing | Higher conductance into the volume |
| Pre-evacuation with a tank | Fast equalization at contact |

The release time grows with volume too. Passive venting through a restricted path has a time constant $\tau = V/C$, so deep cups often need a dedicated blow-off or a large vent path.

---

### Leakage and Surface Interaction

| Surface | Behavior with deep or profiled cups | Mitigation |
| --- | --- | --- |
| Convex dome or sphere | Good seal with a soft deep cup or concave-lip profile | Match lip diameter to radius; check sagitta |
| Cylinder (can, tube, bottle body) | Good with a cylinder-matched profile; moderate with a generic deep cup | Align the lip with the surface; match radius |
| Concave or recessed seat | Good with a convex-lip or deep cup that fits the recess | Check clearance and entry tolerance |
| Ribbed or contoured housing | Good with a custom profiled lip; poor with generic cups | Mold a lip to the contour or use zones |
| Textured, embossed, leather-grain | Good with soft grooved or skirted lips | Wide skirt; higher flow generator |
| Glossy plastic bottle or blister | Good seal, low friction | Plain lip; check slip; add support |
| Wet or oily curved surface | Friction falls | Grooved lip; higher safety factor |
| Thin, flexible, or soft-walled parts (squeeze bottles, pouches) | Wall deforms under vacuum | Lower vacuum; smaller cups; internal support |
| Porous or perforated | Gas passes through the part | Foam-sealed pad; high-flow generator |
| Dusty | Particles block the seal | Filters; cleaning cycles |

#### System-Level Leakage Requirement

The generator must satisfy:

$$S_{eff} \gg Q_{leak,total}$$

If leakage approaches generator capacity at the working vacuum, the achievable vacuum falls sharply. Read the vacuum reached at a given leak flow from the manufacturer's vacuum-versus-flow curve. A deep cup on a rough surface has a large lip perimeter and a large volume, so both the leak load and the evacuation time need checking.

---

### Sizing and Selection

#### Selection Procedure

```mermaid
flowchart TD
    A["Define part: shape, radius of curvature, mass, surface, fragility"] --> B["Define motion: acceleration, orientation, gripping direction"]
    B --> C{"Surface flat enough for a flat or bellows cup?"}
    C -- Yes --> D["Use flat or bellows cup"]
    C -- No --> E{"Single repeatable part geometry?"}
    E -- Yes --> F["Profiled cup matched to contour"]
    E -- No --> G["Deep soft cup or dual-hardness cup"]
    F --> H["Choose lip diameter from sagitta and radius match"]
    G --> H
    H --> I["Choose safety factor and working vacuum"]
    I --> J["Compute projected holding force and cup count"]
    J --> K{"Force, shear, sway, and moment margin OK?"}
    K -- No --> L["Add cups, core insert, stops, or change body"]
    L --> H
    K -- Yes --> M{"Evacuation time within cycle budget?"}
    M -- No --> N["Reduce volume, raise flow, add tank, move valve"]
    N --> H
    M -- Yes --> O["Check generator flow vs leakage, validate on hardware"]
```

#### Choosing Between Deep, Profiled, and Other Cups

| Situation | Suggested direction [Inference: guidelines, not specifications] |
| --- | --- |
| Single, repeatable curved part, high rate | Profiled cup matched to the part |
| Varying curved parts, moderate rate | Deep soft cup, possibly with a core insert |
| Convex part with small radius | Smaller lip diameter, deep soft cup |
| Part in a recess | Convex-lip profiled cup or deep cylindrical cup |
| Slight curvature, some height variation | Bellows cup |
| Flat part with texture | Flat cup with textured lip |
| Large mismatch between part and cup profile | Different profile or smaller lip diameter |

#### Cup Diameter and Count

| Aspect | Few large deep cups | Many small cups |
| --- | --- | --- |
| Force per cup | High | Low |
| Sagitta on curved parts | Large gap | Smaller gap |
| Evacuation volume | Large | Smaller per cup, similar in total |
| Sway | Large lever arm, more sway | Better distributed |
| Redundancy | One failed cup loses a large share | Better redundancy |
| Footprint | Needs a large uniform surface | Fits tight curvature |

#### Layout and Stability

The cup group should enclose the center of gravity (CoG). For cups at positions $x_i$ relative to the group centroid and a load $F$ offset by $e$, the approximate load on cup $i$ is:

$$F_i = \frac{F}{n} + \frac{F\,e\,x_i}{\sum_j x_j^2}$$

This treats cups as identical rigid supports on a rigid part, which is an idealization. Compliant deep cups share load unevenly, and the cup with the best seal or the least deflection often carries more. [Inference] Validate the layout by testing.

**Example**

Three deep cups at $x = -80$, $0$, and $+80$ mm carry a 40 N load offset by $e = 20$ mm. Then $\sum x_j^2 = 2\cdot 0.08^2 = 0.0128\ \text{m}^2$. The outer cup at $x = 0.08$ m:

$$F_i = \frac{40}{3} + \frac{40\cdot 0.02\cdot 0.08}{0.0128} = 13.3 + 5.0 = 18.3\ \text{N}$$

The outermost cup carries about 37 % more than the average, so its capacity governs.

#### Rules of Thumb

[Inference: guidelines, not specifications]

- Choose the smallest lip diameter that gives sufficient force, because sagitta grows with the square of the diameter.
- Use at least three non-collinear cups for stable lifting of a rigid part that can rotate, unless a single profiled cup nests the part.
- Reduce dead volume with a core or a shorter body where cycle time matters.
- Keep clearance around the cup wall so it does not touch neighboring features during compression.
- Use profiled cups only where the part geometry is stable and repeatable, and keep spare cups for the dedicated profile.
- Pair deep cups with lateral stops or a face plate when acceleration is high.

---

### Mounting and Integration

| Mounting | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Fixed threaded fitting | Cup screws onto a rigid post | Simple and stiff | Wall provides all compliance |
| Spring plunger | Cup on a spring-loaded stem | Extra stroke; softer contact | Added length and mass; plunger wear; use an anti-rotation design for profiled cups |
| Swivel or ball joint | Cup pivots on a joint | Tilt tolerance beyond the cup wall | Lower stiffness; profiled cups can rotate out of alignment |
| Keyed or flatted base | Cup indexed to the mount | Holds a profile orientation | Needs a machined interface |
| Manifold plate | Cups on an internally ported plate | Compact; low dead volume | Fixed geometry |
| Quick-change mount | Tool-less cup swap | Fast changeover between profiles | Extra leak points |
| Angled adapter | Cup axis tilted relative to the mount | Reaches inclined surfaces | Adds a lateral load path |

#### Orientation and Indexing

A profiled cup that matches a non-axisymmetric contour (an oval shoulder, a ribbed housing) must hold its angular position relative to the part. Use a keyed stem, a two-fastener base, or an alignment pin. Orientation errors reduce the area of contact, and the profile then fails to seal.

#### Vacuum Connection

- Match the port to the cup outlet, and use short, wide tubing, because the larger volume makes conductance more important.
- Add a screen or small filter at the fitting for dusty parts and soft-walled parts that can be drawn into the port.
- Use a flow limiter where cups may be uncovered.
- Place the vacuum valve close to the cup to limit line volume, and consider a local tank for fast cycles.

#### Approach and Contact

- **Approach direction.** Align the cup axis with the local surface normal within the cup's tilt tolerance, and approach along the axis.
- **Approach speed.** Slow the robot near contact so the lip seats rather than bouncing. [Inference: the best speed depends on wall stiffness and part mass.]
- **Pre-compression.** Compress the wall by part of its stroke so the seal forms and some stroke remains for tolerance.
- **Vacuum timing.** Start vacuum at contact for clean smooth parts and slightly before contact for textured or porous parts.
- **Positioning accuracy.** A profiled lip needs lateral positioning within a fraction of the lip width, and a robot or vision system must deliver this accuracy.

---

### Comparison with Other Cup Types

| Property | Deep or profiled cup | Flat cup | Bellows cup | Oval cup | Foam-seal pad |
| --- | --- | --- | --- | --- | --- |
| Curved surface sealing | Very good | Poor | Good | Moderate | Very good |
| Recess reach | Good | Poor | Moderate | Poor | Poor |
| Part-specific fit | Excellent (profiled) | None | None | None | None |
| Stiffness and positional accuracy | Low to moderate | High | Low to moderate | High | Low |
| Internal volume | Large | Small | Moderate to large | Moderate | Large |
| Evacuation speed | Slow | Fast | Moderate | Moderate | Slowest |
| Versatility across part types | Low (profiled) to moderate (deep) | High for flat parts | High | Moderate | High for porous parts |
| Typical application | Bottles, balls, domes, tubes, ribbed housings | Sheet metal, glass, panels | Packaging, height variation | Profiles, strips | Cartons, porous boards |

---

### Application Examples

| Application | Cup choice | Notes |
| --- | --- | --- |
| Plastic and glass bottles | Deep cup or cylinder-matched profiled cup | Check shoulder geometry; use a plain lip on glossy surfaces |
| Cans and cylindrical containers | Cylinder-matched profiled cup | Match radius; consider rolling and rotation about the axis |
| Domed lids and caps | Deep soft cup or concave-lip profile | Check sagitta; use a core insert for speed |
| Balls and spherical items | Concave-lip profiled cup | Match radius; use a small lip for small spheres |
| Automotive housings with ribs | Custom molded profiled cup | Dedicated tooling per part family |
| Dished or bowl-shaped parts | Convex-lip profiled cup | Check entry clearance |
| Parts picked from inclined chutes | Angled-lip or deep cup | Include lateral force from tilt |
| Textured or leather-grain interior trim | Soft skirted profiled cup | High-flow generator |
| Soft-walled squeeze bottles and pouches | Small deep cup with filtered fitting | Low vacuum; avoid drawing wall into the port |
| Food items with curved surfaces (fruit, domed packaging) | Food-grade silicone deep cup | Compliance declarations; cleanability |

---

### Wear, Life, and Maintenance

| Wear mechanism | Cause | Effect |
| --- | --- | --- |
| Lip abrasion | Rough or dusty parts | Lip edge rounds off, seal degrades |
| Wall flex fatigue | Repeated compression of a tall wall | Cracks and permanent lean |
| Compression set | Long compression or high temperature | Profile or free height changes |
| Profile distortion | Set, swelling, or chemical attack | Matched profile no longer fits the part |
| Chemical attack | Oils, solvents, cleaning agents | Swelling, hardening, or softening |
| Ozone and UV | Outdoor or high-ozone use | Surface cracking in susceptible compounds |
| Tearing | Sharp edges or burrs | Cuts in lip or wall |
| Side-loading | Lateral acceleration or misalignment | Uneven wear and permanent lean |
| Contamination | Dust, oil film, adhesive residue | Poor seal, slip, marking |
| Insert or core detachment | Repeated flex or chemical exposure | Volume changes, loose debris |

**Practices**

- Inspect lips, walls, and profile contours for wear, cracks, and distortion.
- Clean with a compatible cleaner, and confirm elastomer compatibility before using solvents.
- Replace on condition or on a cycle-count schedule. [Inference: life depends heavily on the application. Trend evacuation time, plateau vacuum, and free height to schedule replacement.]
- Keep spare profiled cups, since custom profiles have longer lead times.
- Replace cups on a gripper together to keep behavior uniform.
- Record baseline evacuation time, plateau vacuum, and free height when new.

#### Condition Signals

| Signal | Interpretation |
| --- | --- |
| Rising evacuation time | Lip wear, wall cracks, filter loading |
| Lower plateau vacuum | Increased leakage or profile distortion |
| Changed free height or visible lean | Compression set or side-loading |
| Presence fault on one cup only | Local lip damage or misalignment |
| Growing slip or rotation of the part | Lip wear, contamination, or profile mismatch |
| Intermittent faults after a part change | Profile not matched to the new geometry |

---

### Code Examples

#### Python Deep and Profiled Cup Calculator

```python
import math

P_ATM_KPA = 101.3


def to_abs(p_gauge_kpa):
    return P_ATM_KPA + p_gauge_kpa


def projected_area_m2(d_eff_m):
    return math.pi * (d_eff_m / 2.0) ** 2


def holding_force_n(vacuum_kpa, d_eff_m, n_cups=1):
    return abs(vacuum_kpa) * 1000.0 * projected_area_m2(d_eff_m) * n_cups


def required_force_n(mass_kg, accel_m_s2, safety, g=9.81):
    return safety * mass_kg * (g + accel_m_s2)


def cups_needed(mass_kg, accel_m_s2, safety, vacuum_kpa, d_eff_m, tilt_deg=0.0):
    f_req = required_force_n(mass_kg, accel_m_s2, safety)
    f_one = holding_force_n(vacuum_kpa, d_eff_m) * math.cos(math.radians(tilt_deg))
    return math.ceil(f_req / f_one), f_req, f_one


def friction_hold_ok(f_th_n, mu, mass_kg, accel_m_s2, safety, g=9.81):
    return mu * f_th_n, safety * mass_kg * (g + accel_m_s2)


def sagitta_m(d_lip_m, radius_m):
    return d_lip_m ** 2 / (8.0 * radius_m)


def profile_mismatch_m(d_lip_m, r_part_m, r_cup_m):
    return d_lip_m ** 2 / 8.0 * abs(1.0 / r_part_m - 1.0 / r_cup_m)


def moment_load_per_cup(total_force_n, offset_m, x_positions_m):
    n = len(x_positions_m)
    sum_x2 = sum(x * x for x in x_positions_m)
    return [total_force_n / n + total_force_n * offset_m * x / sum_x2
            for x in x_positions_m]


def evacuation_time_s(v_l, s_eff_l_s, p_start_abs, p_end_abs):
    return (v_l / s_eff_l_s) * math.log(p_start_abs / p_end_abs)


if __name__ == "__main__":
    f_one = holding_force_n(-50.0, 0.060)
    print(f"Axial holding force per cup: {f_one:.1f} N")

    n, f_req, _ = cups_needed(2.0, 3.0, 2.5, -50.0, 0.060)
    print(f"Required force: {f_req:.1f} N, cups needed (force only): {n}")

    cap, req = friction_hold_ok(120.0, 0.6, 3.0, 0.0, 2.0)
    print(f"Friction capacity: {cap:.1f} N, requirement: {req:.1f} N")

    print(f"Sagitta, 40 mm lip on R=100 mm: {sagitta_m(0.040, 0.100) * 1000:.2f} mm")

    mm = profile_mismatch_m(0.030, 0.045, 0.040)
    print(f"Profile mismatch, 30 mm lip, R_part=45, R_cup=40: {mm * 1000:.2f} mm")

    loads = moment_load_per_cup(40.0, 0.02, [-0.08, 0.0, 0.08])
    print("Per-cup loads (N):", [round(v, 1) for v in loads])

    t_deep = evacuation_time_s(0.30, 0.5, P_ATM_KPA, to_abs(-50.0))
    t_flat = evacuation_time_s(0.04, 0.5, P_ATM_KPA, to_abs(-50.0))
    print(f"Evacuation time, deep cup circuit: {t_deep:.3f} s")
    print(f"Evacuation time, flat cup circuit: {t_flat:.3f} s")
```

**Output**

```text
Axial holding force per cup: 141.4 N
Required force: 64.1 N, cups needed (force only): 1
Friction capacity: 72.0 N, requirement: 58.9 N
Sagitta, 40 mm lip on R=100 mm: 2.00 mm
Profile mismatch, 30 mm lip, R_part=45, R_cup=40: 0.31 mm
Per-cup loads (N): [18.3, 13.3, 8.3]
Evacuation time, deep cup circuit: 0.408 s
Evacuation time, flat cup circuit: 0.054 s
```

The per-cup loads follow the signed convention of the load-sharing formula, with the cup on the far side carrying less. The calculator treats the cup as a rigid, uniformly loaded seal, and the results are scaling estimates and not design capacities.

#### IEC 61131-3 Structured Text: Seal Check with Slip and Wear Trend

```text
VAR_INPUT
    pick_cmd       : BOOL;
    vac_kpa        : REAL;   (* gauge, negative = vacuum *)
END_VAR
VAR_OUTPUT
    seal_ok        : BOOL;
    wear_warning   : BOOL;
    seal_fault     : BOOL;
    leak_warning   : BOOL;
END_VAR
VAR CONSTANT
    P_SEAL_KPA     : REAL := -40.0;    (* seal threshold *)
    P_HOLD_KPA     : REAL := -45.0;    (* plateau expected while holding *)
    T_BASE_MS      : REAL := 450.0;    (* baseline time to seal with new cups *)
    WEAR_RATIO     : REAL := 1.5;      (* warn when time exceeds baseline x ratio *)
END_VAR
VAR
    tSeal          : TON;
    tTimeout       : TON;
    tEvac          : TON;
    tLeak          : TON;
    evac_ms        : REAL;
END_VAR

(* Seal confirmed when vacuum is deeper than threshold for 100 ms *)
tSeal(IN := pick_cmd AND (vac_kpa <= P_SEAL_KPA), PT := T#100MS);
seal_ok := tSeal.Q;

(* Fault if the seal is not reached within 2 s *)
tTimeout(IN := pick_cmd AND NOT seal_ok, PT := T#2S);
seal_fault := tTimeout.Q;

(* Leak warning: sealed, but plateau drifts shallower than the hold level *)
tLeak(IN := seal_ok AND (vac_kpa > P_HOLD_KPA), PT := T#500MS);
leak_warning := tLeak.Q;

(* Measure time from pick command until first reaching the seal threshold *)
tEvac(IN := pick_cmd AND (vac_kpa > P_SEAL_KPA), PT := T#10S);
IF pick_cmd AND (vac_kpa <= P_SEAL_KPA) THEN
    evac_ms := TIME_TO_REAL(tEvac.ET);
END_IF;

IF NOT pick_cmd THEN
    wear_warning := wear_warning OR (evac_ms > T_BASE_MS * WEAR_RATIO);
END_IF;
```

The time-to-seal ratio is an early indicator of lip wear, wall cracks, or profile distortion, and the plateau drift check flags a slowly opening leak. Because deep cups have large volume, the baseline time and timeouts are longer than for flat cups. Threshold values are placeholders and must be calibrated per gripper. The elapsed-time conversion is runtime-dependent, so adapt it to the target PLC.

---

### Safety and Standards Considerations

- **Vacuum is not fail-safe.** Loss of supply, power, or the seal releases the part. Rounded parts such as bottles and balls can roll or bounce after a drop. Add mechanical retention, restrict access beneath the load path, and assess the design under ISO 13849-1 or IEC 62061.
- **Sway and swing.** Deep walls let the part swing during acceleration. Include the swing path in the risk assessment, especially in collaborative cells.
- **Gripping on vertical or inclined surfaces.** Holding relies on friction, which falls sharply with oil, moisture, or wear. Use higher safety factors and consider mechanical support.
- **Vacuum lifting devices.** Where vacuum is used for lifting loads, lifting-device standards and local regulations can apply (for example, EN 13155 for non-fixed load lifting attachments). Applicability depends on the application and jurisdiction. Verify against the relevant requirements.
- **Pneumatic systems.** General rules are in ISO 4414, and graphical symbols are in ISO 1219-1.
- **Robot safety.** Industrial robot requirements are in ISO 10218-1 and -2, and collaborative applications are further treated in ISO/TS 15066.
- **Residual vacuum.** Tanks, lines, and large cup volumes hold vacuum after power or air is removed. Vent and isolate before maintenance.
- **Blow-off.** Large volumes need stronger or longer release pulses, and the ejection velocity of light parts needs control.
- **Material compliance.** Verify food, pharmaceutical, or cleanroom declarations before specifying a compound.
- **Static discharge.** Insulating compounds can build charge on electronic parts. Use antistatic compounds where electrostatic discharge could cause damage.

---

### Troubleshooting

| Symptom | Likely cause | Check or remedy |
| --- | --- | --- |
| Cup does not seal on a curved part | Lip too large for the radius; profile mismatch; lip too stiff | Check sagitta; smaller lip; softer lip; matched profile |
| Seal forms but part rotates about the cup axis | Low friction; wet or glossy surface; profile not nested | Grooved or textured lip; higher vacuum; additional cup; keyed profile |
| Part slides on a vertical surface | Friction capacity below weight plus acceleration | Add cups; textured lip; mechanical support; recompute with friction |
| Part sways in transport | Tall wall; high acceleration | Shorter body; core insert; lateral stops; lower acceleration |
| Pick response slow | Large cup volume; narrow tubing; undersized valve | Core insert; shorter body; larger valve and tubing; local tank |
| Release is slow or the part clings | Large volume; restricted vent; adhesion | Add or strengthen blow-off; enlarge vent path; mechanical stripper |
| Soft-walled part collapses or is drawn into the port | Vacuum too deep; cup too large | Lower vacuum; smaller cup; port screen; internal support |
| Profile no longer fits | Compression set; swelling; wear | Replace; check compound compatibility; review temperature |
| Leakage rises over weeks | Lip wear; wall cracks; loaded filter | Inspect and clean; replace; check filter pressure drop |
| Cup leans or sits crooked | Side-loading; fatigue; compression set | Check alignment; replace; add lateral support |
| Intermittent seal after a part change | Profile matched to the old geometry | Use the correct profile; add a quick-change mount |
| Cup wall contacts neighboring features | Insufficient clearance; excessive compression | Increase clearance; reduce compression; use a shorter cup |
| Part marked with a ring | Compound incompatible or contaminated; large contact patch | Non-marking compound; clean lip; reduce vacuum |
| Vacuum unstable on textured parts | Leak flow comparable to generator capacity | Skirted lip; higher-flow generator; foam pad |

**Disclaimer.** The formulas and numeric examples assume idealized conditions: uniform pressure over the projected area, a rigid part, constant friction, first-order geometry for sagitta and profile mismatch, linear load sharing, isothermal gas, and constant pumping speed. Actual behavior varies with cup geometry and compound, surface condition, temperature, wear, vacuum level, and dynamic loads. Depth definitions, hardness ranges, safety factors, and tolerances are approximate and application- or vendor-dependent. Validate holding force, sealing, sway, and release behavior with measurements and pick tests on the real hardware, using worst-case parts and surfaces, and confirm safety-related functions against the applicable standards.

---

### Design Checklist

- [ ] Part shape, radius of curvature, mass, surface finish, wall flexibility, and fragility characterized
- [ ] Motion profile defined: orientation, gripping direction, peak accelerations, moments
- [ ] Choice made between flat, bellows, deep, and profiled cups, with the reason recorded
- [ ] Lip diameter chosen from sagitta or profile mismatch, not only from force
- [ ] Profile geometry and tolerance verified against the part's radius range
- [ ] Safety factor chosen for the surface condition, gripping direction, and hazard level
- [ ] Working vacuum level chosen within the generator's range
- [ ] Projected area and holding force taken from catalog data where available
- [ ] Friction-dependent holding checked for vertical and inclined surfaces
- [ ] Sway, shear, and moment loading checked, not only axial force
- [ ] Cup count and layout enclose the CoG, with lateral stops where needed
- [ ] Material chosen for conformity, profile retention, wear, chemical, temperature, marking, and ESD needs
- [ ] Mounting selected, with anti-rotation or keyed indexing for non-axisymmetric profiles
- [ ] Volume reduction considered (core insert, shorter body, conical profile)
- [ ] Evacuation and release time checked against the cycle budget
- [ ] Filter and flow limiter considered for dusty, soft-walled, or partial-coverage picks
- [ ] Generator flow capacity exceeds expected leakage at working vacuum
- [ ] Robot positioning accuracy sufficient for the profile
- [ ] Blow-off or release method defined for the large volume
- [ ] Baseline evacuation time, plateau vacuum, and free height recorded
- [ ] Inspection, spare profile stock, and replacement schedule defined
- [ ] Mechanical retention and risk assessment completed where part drop is hazardous

---

**Key Points**

- Deep cups provide reach and conformity to curved and recessed surfaces, and profiled cups provide a matched seal for a specific contour, both at the cost of volume, stiffness, or versatility.
- Axial holding force is the pressure differential times the projected area enclosed by the lip, and the extra curved surface area does not add axial force.
- Sagitta grows with the square of the lip diameter, so smaller lips seal better on tight curvature, and profile mismatch sets how far a profiled cup tolerates part variation.
- Vertical or inclined gripping depends on friction, which needs a higher safety factor and measured coefficients.
- Large internal volume dominates evacuation and release time, and core inserts, shorter bodies, tanks, and nearby valves reduce it.
- Profiled cups need keyed mounting, accurate positioning, and spare stock, and their life is often set by profile distortion and lip wear.

**Conclusion**

Deep and profiled cups extend vacuum gripping to bottles, cans, domes, spheres, recessed seats, ribbed housings, and textured surfaces that flat and bellows cups cannot seal reliably. Good results depend on selecting the lip diameter from the sagitta or profile mismatch, sizing the force from the projected area with a safety factor that reflects friction-dependent holding, and controlling sway with stiffer bodies, inserts, and lateral stops. The larger internal volume has to be handled in the pneumatic design through volume reduction, high-flow generation, nearby valves, and a strong release path. Profiled cups give the best fit for stable part families, provided mounting keeps them indexed and positioning accuracy is adequate. Baselines of evacuation time, plateau vacuum, and free height make wear and profile drift visible, and where a dropped part is hazardous the design needs risk assessment and mechanical retention.

**Related Topics**

- Flat suction cups: stiffness, shear capacity, and positional accuracy
- Bellows suction cups: compliance, stroke, and tilt tolerance
- Oval and elongated cups for long narrow parts
- Foam-seal and sponge vacuum pads for porous and rough surfaces
- Vacuum holding force calculation and safety factors
- Friction and shear capacity of suction cups
- Suction cup materials: elastomer properties, compression set, and marking
- Cup mounting systems: keyed bases, spring plungers, and quick-change interfaces
- Handling bottles, cans, and rounded packaging with vacuum
- Custom molded cups and part-specific gripper tooling
- Vacuum generators: ejector and pump selection for large-volume cups
- Blow-off and part release techniques