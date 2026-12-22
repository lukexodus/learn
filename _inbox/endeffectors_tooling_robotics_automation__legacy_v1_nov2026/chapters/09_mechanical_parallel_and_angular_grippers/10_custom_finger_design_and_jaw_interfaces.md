## Custom Finger Design and Jaw Interfaces


### Purpose and Scope

Standard fingers rarely match a real workpiece. A custom finger is the part-specific element between the gripper's jaw and the workpiece. It sets how the part is located, how load is transferred and how stiff, light and repeatable the grip is. The jaw interface is the mechanical connection between the finger and the jaw. It sets how accurately the finger is positioned, how much load it can carry and how quickly it can be changed.

This reference covers both mechanical parallel grippers (jaws on linear guides) and angular grippers (jaws on pivots). It covers:

- Requirements capture and gripping strategy
- Jaw interface design: datums, pins, screws, blanks and quick-change systems
- Contact geometry: flat, serrated, V-prism, nested and internal grips
- Structural sizing for stiffness, stress, mass and natural frequency
- Materials, contact pads and manufacturing methods, including additive manufacturing
- Functional integration such as sensing and air channels
- Verification and failure analysis

**Key Points**

- A finger is a cantilever. Its stiffness scales with the cube of the section depth in the force direction, and its deflection with the cube of its length.
- The finger's job is to keep the contact point as close to the jaw as the part allows, with the least mass that still gives adequate stiffness.
- The interface must carry grip-force moments, inertial loads and process forces. Its screws must hold preload, and its pins must carry shear and fix position.
- Grippers have a datasheet-defined interface, and its screw sizes, thread depths and tightening torques govern. Interface details vary by manufacturer and series.
- Form-fit features and well-chosen contact pads reduce the required grip force. This allows shorter fingers or a smaller gripper.
- Validate designs by measurement, including grip force at the fingertip, tip gap, deflection and the behavior at maximum robot acceleration.

### Terminology

| Term | Meaning |
| --- | --- |
| Jaw | Moving element of the gripper that rides on the guide (parallel) or pivots (angular) |
| Finger | Part-specific element attached to the jaw that reaches the workpiece |
| Finger blank | Pre-machined bar or plate with a ready interface pattern, to which only the contact geometry is added |
| Contact pad or insert | Replaceable element at the contact surface that sets friction, hardness and wear |
| Interface | Mounting face, fastener pattern and locating features between jaw and finger |
| Datum | Reference surface or feature that defines finger position (mounting face, pin bore, slot) |
| Closed gap $G_0$ | Distance between the opposing contact surfaces with the jaws fully closed |
| Lever arm $L$ | Distance from the guide reference plane to the finger contact center |
| Overhang $\ell$ | Length of the finger acting as a cantilever, from the interface to the contact center |
| Form-fit | Load carried by finger geometry (shoulders, pockets, undercuts) |
| Force-fit | Load carried by friction from grip force |
| TCP | Tool center point; finger length and offset change its position |

### Finger System Anatomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 400" width="680" height="400" role="img" aria-label="Finger System Anatomy (svg_diagram)" font-family="sans-serif" font-size="12">
<title>Finger System Anatomy (svg_diagram)</title>
<text x="20" y="24" font-size="14" font-weight="bold" fill="currentColor">Finger System Anatomy (svg_diagram)</text>
<rect x="190" y="44" width="300" height="50" fill="#888" fill-opacity="0.25" stroke="currentColor" stroke-width="1.5" />
<text x="340" y="74" text-anchor="middle" fill="currentColor">Gripper body and jaw guides</text>
<rect x="200" y="94" width="90" height="34" fill="#888" fill-opacity="0.4" stroke="currentColor" />
<rect x="390" y="94" width="90" height="34" fill="#888" fill-opacity="0.4" stroke="currentColor" />
<rect x="200" y="128" width="90" height="16" fill="#3d8fe8" fill-opacity="0.35" stroke="currentColor" />
<rect x="390" y="128" width="90" height="16" fill="#3d8fe8" fill-opacity="0.35" stroke="currentColor" />
<circle cx="215" cy="136" r="3" fill="currentColor" />
<circle cx="275" cy="136" r="3" fill="currentColor" />
<circle cx="245" cy="136" r="4" fill="none" stroke="currentColor" />
<circle cx="405" cy="136" r="3" fill="currentColor" />
<circle cx="465" cy="136" r="3" fill="currentColor" />
<circle cx="435" cy="136" r="4" fill="none" stroke="currentColor" />
<rect x="262" y="144" width="28" height="126" fill="#888" fill-opacity="0.35" stroke="currentColor" />
<rect x="390" y="144" width="28" height="126" fill="#888" fill-opacity="0.35" stroke="currentColor" />
<rect x="290" y="205" width="12" height="56" fill="#e8a33d" fill-opacity="0.6" stroke="currentColor" />
<rect x="378" y="205" width="12" height="56" fill="#e8a33d" fill-opacity="0.6" stroke="currentColor" />
<rect x="302" y="195" width="76" height="80" fill="#e8a33d" fill-opacity="0.25" stroke="currentColor" stroke-dasharray="5 3" />
<text x="340" y="300" text-anchor="middle" fill="currentColor">Workpiece</text>
<line x1="175" y1="111" x2="200" y2="111" stroke="currentColor" />
<text x="170" y="115" text-anchor="end" fill="currentColor">Jaw</text>
<line x1="175" y1="136" x2="200" y2="136" stroke="currentColor" />
<text x="170" y="140" text-anchor="end" fill="currentColor">Interface (screws, pins)</text>
<line x1="175" y1="190" x2="262" y2="190" stroke="currentColor" />
<text x="170" y="194" text-anchor="end" fill="currentColor">Finger body</text>
<line x1="175" y1="233" x2="290" y2="233" stroke="currentColor" />
<text x="170" y="237" text-anchor="end" fill="currentColor">Contact pad / insert</text>
<line x1="225" y1="252" x2="262" y2="252" stroke="currentColor" stroke-width="2" marker-end="url(#fa)" />
<text x="200" y="256" fill="currentColor">F_f</text>
<line x1="455" y1="252" x2="418" y2="252" stroke="currentColor" stroke-width="2" marker-end="url(#fa)" />
<text x="460" y="256" fill="currentColor">F_f</text>
<line x1="480" y1="94" x2="540" y2="94" stroke="currentColor" stroke-dasharray="5 3" />
<line x1="418" y1="233" x2="540" y2="233" stroke="currentColor" stroke-dasharray="5 3" />
<line x1="530" y1="94" x2="530" y2="233" stroke="currentColor" stroke-width="1.5" marker-start="url(#fa)" marker-end="url(#fa)" />
<text x="538" y="168" fill="currentColor">L (lever arm)</text>
<text x="20" y="338" font-size="11" fill="currentColor">Load path: workpiece, contact pad, finger body, interface (screws and pins), jaw, guide</text>
<text x="20" y="356" font-size="11" fill="currentColor">Interface datums: mounting face, locating pin and slot, screw pattern</text>
<text x="20" y="374" font-size="11" fill="currentColor">Interface moment is approximately F_f times the distance from the contact to the pivot edge of the interface</text>
</svg>

### Design Workflow

```mermaid
flowchart TD
    A["Capture part, process and gripper data"] --> B["Select grip strategy: force-fit, form-fit or combined"]
    B --> C["Define contact geometry and pad material"]
    C --> D["Choose jaw interface: fixed, blank or quick-change"]
    D --> E["Size finger body for stiffness, mass and stress"]
    E --> F["Check interface: screws, pins, preload, separation"]
    F --> G["Verify gripper limits: grip force, finger load, finger length"]
    G --> H{"All checks pass?"}
    H -- "No" --> I["Shorten, lighten, stiffen or change strategy"]
    I --> C
    H -- "Yes" --> J["Select manufacturing method and finish interface faces"]
    J --> K["Prototype, measure grip force and test at max acceleration"]
    K --> L{"Requirements met?"}
    L -- "No" --> I
    L -- "Yes" --> M["Release drawing, spare pads and maintenance plan"]
```

### Requirements Capture

Collect these inputs before sketching any geometry:

- **Workpiece:** mass, center of gravity, dimensions at the gripping surfaces and their tolerances, surface finish, hardness and fragility. Also record the damage limit (maximum contact pressure or force).
- **Process:** robot acceleration and deceleration, including emergency stop. Also record gripper orientation relative to gravity and any process forces such as insertion, pressing or screwing.
- **Environment:** temperature, coolant, oil, dust, washdown, cleanroom class, food contact, ESD and magnetic fields.
- **Gripper data:** interface pattern, screw size and maximum thread depth, tightening torque, maximum finger length and mass, rated grip force and its reference distance, and finger-load limits (axial force and moments).
- **Handling needs:** part-presence detection, changeover frequency, number of part variants and available air or electrical supply.
- **Safety context:** collaborative operation, pinch points and required behavior at power or air loss.

### Gripping Strategy

Required total grip force for friction gripping follows from the part mass $m$, a safety factor $S$, gravity $g$, the maximum acceleration $a_{max}$ and the effective friction coefficient $\mu_{eff}$:

$$F_{G,req} = \frac{S \cdot m \cdot (g + a_{max})}{\mu_{eff}}$$

This is a conservative scalar form that assumes gravity and acceleration act together along the contact faces. $F_{G,req}$ is the sum over all fingers.

| Strategy | Load transfer | Finger design consequence |
| --- | --- | --- |
| Force-fit | Friction from grip force | Simple fingers; contact pad friction and surface condition dominate; longer fingers need more force |
| Form-fit | Finger geometry carries weight and inertia | Part-specific fingers; grip force only secures the part; lower guide loads |
| Combined | Geometry carries most load, friction the remainder | Lowest grip force; needs defined part orientation and position |

Custom fingers pay off most when form-fit features reduce grip force. Lower force reduces jaw-guide moment, wear, part marking and possibly the gripper size.

### Jaw Interfaces

#### Interface Elements

A robust interface has three functional parts:

1. **Mounting face:** a flat surface that carries compressive and friction loads (flatness and perpendicularity matter).
2. **Locating features:** dowel pins, a keyway or a locating slot that fix position and carry shear.
3. **Fasteners:** screws that provide clamp force and resist separation.

#### Interface Types

| Type | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Screws plus dowel pins | Tapped holes in the jaw, locating bores for pins | Most rigid and repeatable; widely used | Slow changeover; needs precise bores |
| Screws plus keyway or slot | Slot in jaw or finger fixes lateral position | Easy to machine; tolerant of pitch errors | Position along one axis only unless combined with a pin |
| Finger blank | Standard pre-machined blank with interface; tips machined to suit | Short lead time; standardized | Limited envelope; more material to remove |
| Clamped dovetail or T-slot | Finger slides into a profile and is clamped | Adjustable position; flexible | Lower stiffness; clamp creep and loosening possible |
| Quick-change (ball-lock, wedge, lever clamp) | Tool-free or tool-reduced connection | Fast changeover; supports multi-part lines | Added mass and cost; stiffness and repeatability depend on design |
| Adapter plate | Converts one interface pattern to another | Allows third-party or legacy fingers | Adds mass and one more joint; reduces stiffness |

Avoid stacking several interfaces. Each added joint reduces stiffness, adds mass and adds position error.

#### Datum Scheme and Locating Features

- Use the mounting face as the primary datum. Control its flatness and perpendicularity to the locating bores on the finger drawing.
- Use a cylindrical pin and a second feature (a relieved or diamond pin, or a slot) to fix rotation without over-constraining. Two full round pins on a pattern with limited tolerance can bind during assembly.
- Typical locating bore and pin fits are H7 bores with m6 or h6 pins. Use the fits specified by the gripper manufacturer when provided [Inference: the specific fit class varies by manufacturer and series].
- Locate finger pairs relative to the gripper centerline. Machine both fingers of a pair in one setup or one program so that the closed gap $G_0$ and the V-axis symmetry are controlled together.

#### Screws and Threads

- Use the screw size, strength class and maximum screw-in depth specified in the gripper datasheet. A screw longer than the allowed depth can bottom out in the jaw, contact internal parts or damage the thread.
- Use the specified tightening torque. Exceeding it can strip jaw threads or deform the jaw.
- Common rules of thumb for thread engagement are about $1\,d$ in steel and $1.5\,d$ to $2\,d$ in aluminum, or thread inserts in aluminum [Inference: rule of thumb, verify per application].
- Secure screws against vibration. Options include medium-strength anaerobic thread-locker or wedge-locking washers. Avoid simple split washers on hard joints.
- Keep screws and tapped holes in the finger when the finger is a polymer part with metal inserts. Do not rely on bare polymer threads for repeated assembly.

#### Interface Load Analysis

Each finger transmits grip force $F_f$, weight and inertia, and any process forces into the jaw. Two checks apply.

**Separation check.** For a finger mounted on a jaw face with overhang beyond the face, the grip force produces a moment $M = F_f \cdot \ell_o$ about the edge of the interface nearest the contact. With $n_s$ screws in a row at distance $c$ from that pivot edge, the simplified screw tension is:

$$T_s \approx \frac{F_f \, \ell_o}{n_s \, c}$$

The joint stays closed while this external tension remains below the screw preload. The decompression moment capacity is approximately $n_s \, F_{pre}\, c$. This pivot-edge model neglects elastic load distribution, prying and preload-loss effects, so use finite element or a screw-joint standard (for example VDI 2230) for critical joints.

**Shear check.** Shear from weight and inertia is carried by friction from clamp force plus the dowel pins:

$$V \le \mu_j \, n_s \, F_{pre} + V_{pins}$$

Treat pins as the primary shear carrier for shock loads, and do not count on friction alone.

#### Quick-Change Finger Systems

Quick-change systems let an operator or a robot swap fingers for new parts. Typical mechanisms are ball-lock pins, wedge or cam clamps, lever clamps and dovetails with an index pin.

- Choose a design with a hardened datum and a clamp that seats the finger against it. Repeatability can approach that of pinned interfaces, but confirm the manufacturer's published value.
- Check the rated load and moment of the quick-change interface. It can be lower than the gripper jaw's own limits.
- Check the added mass and the length it adds to the finger lever arm.
- Provide protection against contamination, as chips and dust in the seat degrade repeatability.
- For automatic finger change, add a finger rack, presence sensing and a verified lock confirmation before the robot moves.

#### Finger Blanks

A blank carries the interface and a generic body. The user machines only the contact geometry. This shortens lead time, since the interface is standard, and keeps interface quality consistent. The drawback is extra material and mass if the part geometry needs only a short finger, so lightening cuts may be needed.

### Finger Geometry and Contact Strategy

#### Contact Geometry Options

| Contact type | Use | Notes |
| --- | --- | --- |
| Flat, smooth | Flat parts with finished surfaces | Low friction; no centering; check parallelism |
| Flat, serrated | Raw, forged or oily steel parts | Teeth bite into the surface; marks the part; the tooth material must be harder than the part surface |
| V-prism | Round parts, shafts, tubes | Self-centering; two contact lines per finger; higher effective friction |
| Nest (conformal profile) | Known shapes, castings, housings | Spreads load; supports form-fit; needs part-specific machining |
| Shoulder, hook or pocket | Heavy parts, smooth surfaces | Geometry carries weight; grip force only secures |
| Pin or stop | Datum for position | Defines part location before closing; pins should be replaceable |
| Elastomer pad | Delicate or smooth parts | High friction and compliance; lower stiffness; contaminated surface degrades friction |
| Internal expanding finger | Bores and tubes | Grips from inside; closing force vs opening force depends on the gripper |
| Floating or swivel pad | Non-parallel faces | Adapts to angle; adds compliance and complexity |

#### V-Finger Mechanics

For V-shaped contact faces with half-angle $\beta$ (half the included angle) and force $F_f$ per finger along the closing direction, the normal force on each face is:

$$N = \frac{F_f}{2\sin\beta}$$

For loads along the groove axis (for example a vertical shaft held by V-grooves cut along the finger), friction on the two faces per finger gives:

$$\mu_{eff} = \frac{\mu}{\sin\beta}$$

For a part of radius $R$, torque capacity about its own axis with two opposed V-fingers (four contact lines) is:

$$T_{slip} = \frac{2\,\mu\,R\,F_f}{\sin\beta}$$

Design effects:

- A narrower V gives higher effective friction but higher face loads and stronger sensitivity of jaw position to part diameter.
- For symmetric opposed V-fingers on a centric gripper, a diameter change $\Delta D$ changes each jaw's closing position by $\Delta D / (2\sin\beta)$. For a 90° V, this is about $0.707\,\Delta D$ per finger. The effect is useful for part-size detection from jaw position.
- Loads perpendicular to the groove axis within the V plane are carried mostly by normal forces on the faces rather than friction, provided both faces stay in contact.
- Verify the V angle and the finger-to-finger alignment. A twist between the two V-grooves reduces the effective contact to edges.

#### Contact Pressure

Nominal contact pressure on the part is:

$$p = \frac{F_f}{A_c}$$

where $A_c$ is the real contact area. Compare it with the part's allowable pressure. For line contacts (a cylinder in a flat or V), the real contact is a narrow strip and local pressure is far above nominal. Use a Hertz contact estimate for delicate or hardened surfaces.

#### Stroke Budget and Finger Gap

For a symmetric two-jaw gripper with stroke $s$ per jaw, closed gap $G_0$, maximum and minimum part widths $W_{max}$ and $W_{min}$, approach clearance $c$ per side and a reserve $r$ at each end of the stroke:

$$\frac{W_{min} - G_0}{2} \ge r \qquad \text{and} \qquad s - \left(\frac{W_{max} - G_0}{2} + c\right) \ge r$$

A reserve of 1 mm to 2 mm per jaw is common practice [Inference]. Gripping at a stroke end prevents reliable part-presence detection and removes tolerance margin. For parts with widely different sizes, use stepped contact surfaces so each size grips in the middle of the stroke range.

#### Angular Gripper Specifics

Angular gripper fingertips move on an arc of radius $r$ about the jaw pivot. At jaw angle $\theta$ from the closed position:

- The tip moves laterally by $r\sin\theta$.
- The tip moves along the finger axis by $r(1-\cos\theta)$.
- The contact face rotates by $\theta$ relative to the part.

For a 60 mm finger at 15°, the axial tip shift is about $60 \times (1-\cos 15°) \approx 2.0$ mm. Design consequences:

- Set the finger face angle so contact surfaces are parallel to the part at the nominal grip angle.
- Over the part's tolerance band the tilt is small. With $\Delta\theta = \Delta x / (r\cos\theta)$, a 0.2 mm lateral change on a 60 mm finger is about 3.3 mrad. Even so, use crowned or cylindrical pads where edge contact must be avoided.
- Grip force falls as finger length grows, because the force is approximately torque divided by the perpendicular lever arm. Keep fingers short.
- Check both closing and opening force. Some designs have different values.

### Structural Design of the Finger

#### Cantilever Model

Treat the finger as a cantilever of length $\ell$ with a rectangular section of width $w$ and thickness $t$ (thickness measured along the force direction):

$$I = \frac{w\,t^3}{12}, \qquad \sigma = \frac{F_f\,\ell\,(t/2)}{I}, \qquad \delta = \frac{F_f\,\ell^3}{3\,E\,I}, \qquad k = \frac{3\,E\,I}{\ell^3}$$

Key consequences:

- Doubling the thickness along the force direction increases stiffness eight times. Doubling the length reduces it eight times.
- Aluminum is about three times more flexible than steel for the same section. Because its density is about a third as high, a deeper section with the same mass is much stiffer.
- Tip deflection reduces effective stroke and grip force, since the finger acts as a spring in series with the mechanism.
- Most fingers are stiffness-limited and not strength-limited. Check stress anyway at stress concentrations, as fatigue governs for cyclic loading.

Offset contact introduces torsion $T = F_f\, e$ where $e$ is the offset between the force line and the finger shear center. Reduce $e$ or use closed or boxed sections where torsion matters.

#### Dynamic Behavior

A finger with tip mass $m_{tip}$ and distributed mass $m_{beam}$ has an approximate first natural frequency:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m_{tip} + \frac{33}{140}\,m_{beam}}}$$

Use it to confirm that finger vibration after closing or after robot motion is well above the excitation content. A margin of five to ten times the main excitation frequency is a common target [Inference]. This single-degree-of-freedom model ignores interface compliance, which typically lowers the real frequency, so confirm critical designs by modal analysis or an impact test.

#### Mass and Inertia

- Finger mass adds to the moving mass of the jaws. It slows opening and closing, increases air consumption (pneumatic) and increases inertial moments on the guide, approximately $m_f\, a\, z_f$ where $z_f$ is the finger's center of gravity distance from the guide.
- Keep the finger center of gravity close to the guide and keep finger pairs symmetric.
- Lightening methods: pockets and slots away from the neutral axis, ribs, topology optimization and lattice structures (additive). Keep material where bending stress and stiffness demand it.
- Keep stress concentrations low: generous fillets at the interface and at section changes, no sharp internal corners and no holes near highly stressed edges.

#### Thermal Effects

Finger length changes with temperature as $\Delta L = \alpha\, L\, \Delta T$. For a 100 mm aluminum finger ($\alpha \approx 23\times10^{-6}$ per K) and $\Delta T = 40$ K, the change is about 0.09 mm. For steel ($\alpha \approx 12\times10^{-6}$ per K) it is about 0.05 mm. For hot parts, use insulating pads or heat shields and check differential expansion between finger and jaw.

### Materials and Contact Pads

#### Finger Body Materials

| Material | $E$ (approx.) | Density (approx.) | Typical use | Cautions |
| --- | --- | --- | --- | --- |
| Aluminum (6061, 6082, 7075) | 70 GPa | 2700 to 2810 kg/m³ | General fingers; low mass | Soft contact surfaces; hard anodize or inserts for wear |
| Tool or alloy steel | 210 GPa | 7850 kg/m³ | Wear-intensive, high-load fingers | Heavy; corrosion protection |
| Stainless steel (304, 316L) | 190 to 200 GPa | About 8000 kg/m³ | Washdown, food, medical | Thread galling; lower strength than alloy steel |
| Titanium (Ti-6Al-4V) | About 110 GPa | About 4430 kg/m³ | High strength-to-weight | Cost; machining difficulty |
| CFRP | Layup dependent | About 1600 kg/m³ | Very long, light fingers | Directional stiffness; needs metal interface inserts |
| POM, PEEK | 2.8 to 3.6 GPa | 1300 to 1410 kg/m³ | Non-marking, chemical resistance, cleanroom | Low stiffness; creep |
| PA12 (SLS, MJF) | 1.5 to 1.8 GPa | About 1010 kg/m³ | Prototypes, light parts, complex shapes | Moisture, creep, anisotropy |

Values are indicative. Use the datasheet of the specific grade and process.

#### Contact Pad Materials

| Pad type | Indicative $\mu$ on dry steel | Typical use | Notes |
| --- | --- | --- | --- |
| Hardened serrated steel insert | 0.25 to 0.50 | Raw or oily steel parts | Needs surface deformation; marks the part |
| Carbide or diamond-coated insert | Higher bite | Hard parts | Costly; replace as a unit |
| Soft metal (aluminum, brass) | 0.15 to 0.30 | Finished parts, reduced marking | Wears faster |
| POM, PA, UHMW-PE | 0.15 to 0.30 | Non-marking contact | Creep under constant load |
| Polyurethane, Shore 60A to 90A | 0.40 to 0.80 | Smooth, delicate, uneven parts | Compliance reduces position accuracy |
| Silicone or soft rubber | 0.80 or higher | Soft or fragile parts | Attracts dust; wears and swells with some media |

These are indicative ranges only. Oil, coolant, dust and wear can lower friction by a factor of two to five. Measure the real pairing.

Design practice for pads:

- Make pads replaceable. Hold them with screws, dovetails or press fits. Avoid adhesive alone on heavily loaded pads.
- Keep pad thickness small. Thick elastomer pads add compliance, mass and a position uncertainty.
- Specify pad hardness and wear limits on the drawing and plan a replacement interval.
- For serrated inserts, tooth pitch and depth define bite, marking and wear. A tooth material harder than the part surface is needed to bite into it.

### Manufacturing Methods

| Method | Typical tolerance (achievable) | Best for | Notes |
| --- | --- | --- | --- |
| CNC milling | Roughly ±0.02 to 0.05 mm | Most metal fingers | Finish interface faces and bores in one setup |
| Wire EDM | Roughly ±0.005 to 0.01 mm | Hardened inserts, V-grooves, precise profiles | Good for matched finger pairs |
| Laser-cut and bent sheet | Roughly ±0.1 mm or worse after bending | Light, low-cost brackets | Stiffness limited; add ribs or folds |
| Polymer additive (FDM, SLS, MJF, SLA) | Roughly ±0.1 to 0.3 mm | Prototypes, light parts, internal channels | Anisotropy; creep; moisture |
| Metal additive (AlSi10Mg, 316L, Ti-6Al-4V) | Machine critical faces after printing | Lattice-lightened, integrated air channels | Machine interface faces and bores; check support removal |
| Urethane casting | Depends on mold | Pads and soft tips | Short runs of elastomeric contact surfaces |
| Hybrid (metal interface plate plus printed tip) | Controlled at the interface | Fast custom tips with a reliable interface | Best mix of speed and rigidity |

Tolerances depend on part size, material and supplier. Confirm with the manufacturing partner.

**Additive manufacturing guidelines**

- Orient the part so primary tensile stress runs along the layers, not across layer boundaries.
- Use metal inserts, steel washers or a machined metal plate at the interface. Polymers creep under screw preload and lose clamp force.
- Provide a machined datum face and reamed locating bores on printed metal parts.
- Allow for moisture uptake and creep in polyamides, and review stiffness after conditioning.
- Add ribs and fillets, and avoid thin walls at the interface. Minimum wall thickness depends on the process and material.

**Surface treatment**

Hard anodizing on aluminum adds dimensional growth (roughly half the coating thickness per surface) and a hard surface layer. Mask or machine datum faces and bores after coating when they must stay in tolerance. Nitriding or hardening improves wear of steel contact surfaces but can cause distortion, so finish after heat treatment.

### Functional Integration

- **Part-presence and position sensing:** use jaw-position feedback or integrated sensors. Design the contact so that the "part gripped" signal falls inside the stroke range. Use a sensor target or a pin that the part itself actuates when needed.
- **Air and vacuum channels:** drill or print channels for blow-off, cleaning or vacuum assist. Keep channel entry sealed at the interface with an O-ring or a flat gasket.
- **Cable and tube routing:** route lines so they do not hit the part or the jaw motion, and relieve strain at the finger.
- **Tactile and force sensing:** integrated sensors increase finger mass and length. Include them in the stiffness and frequency calculations.
- **Coolant and chips:** use drain holes, sloped surfaces and shielded seats for machine-tending applications.
- **Cleanroom and hygiene:** use smooth surfaces, minimal crevices and materials compatible with the cleaning agent. Food-contact applications require materials certified under the applicable regulation.
- **ESD:** use dissipative materials or grounding for electronics handling.
- **Tool center point:** define the TCP at the finger contact center and update it for each finger design.

### Safety and Fault Tolerance

- **Power or pressure loss:** confirm that the part is retained or released as intended. Use spring-assisted or lockable grippers, or check valves, and design finger geometry to prevent part ejection on loss of force.
- **Design fuse:** it is common practice to make the finger the weakest element, so that a crash damages a replaceable finger and not the gripper guide [Inference: design philosophy, confirm against the application].
- **Collaborative applications:** round edges, avoid pinch points, add finger covers where needed and assess grip force, speed and contact forces against the applicable collaborative safety requirements (for example ISO/TS 15066 content, which is largely incorporated into the current revision of ISO 10218; verify the edition applicable to the project).
- **Sharp-edge control:** deburr and chamfer all edges that operators can reach.
- **Guarding and signage:** the finger swept volume is a hazard. Include it in the risk assessment.

### Worked Calculation

**Example**

Problem: design aluminum V-fingers to hold a steel shaft vertically and check the finger structure and jaw interface.

Given:

- Steel shaft, diameter 30 mm ($R = 0.015$ m), mass $m = 1.8$ kg, diameter tolerance band 0.4 mm
- Shaft held with its axis vertical, V-grooves cut along the finger length, so weight acts along the groove and friction carries it
- 90° V ($\beta = 45°$), serrated contact surfaces with $\mu = 0.20$, safety factor $S = 2.5$, maximum acceleration $a = 4\ \mathrm{m/s^2}$
- Operating total grip force 240 N from two fingers, so $F_f = 120$ N per finger
- Finger plate section $w = 30$ mm by $t = 10$ mm, overhang $\ell = 60$ mm, tip hardware (pad block and V insert) 30 g
- Interface: two M4 8.8 screws in a row at $c = 18$ mm behind the pivot edge, contact $\ell_o = 60$ mm from the pivot edge, assumed preload 3 kN per screw from the specified tightening torque, joint friction $\mu_j = 0.15$

```python
import math

G = 9.81

# ---------- Inputs ----------
m, a, S, mu = 1.8, 4.0, 2.5, 0.20        # kg, m/s^2, safety factor, friction
beta = math.radians(45.0)                # V half-angle
R = 0.015                                # part radius, m
F_op_total, n_f = 240.0, 2               # N total, number of fingers
d_tol = 0.4                              # mm, diameter tolerance band

w, t, ell = 30.0, 10.0, 60.0             # mm, finger plate section and overhang
m_tip = 0.030                            # kg, pad block and V insert at the tip
materials = {                            # E in GPa, density in kg/m^3
    "Aluminum": (70.0, 2700.0),
    "Titanium": (110.0, 4500.0),
    "Steel": (210.0, 7850.0),
}

n_s, c, ell_o = 2, 0.018, 0.060          # screws, m, m
preload, mu_j = 3000.0, 0.15             # N per screw (assumed), joint friction

# ---------- Grip force with V-finger friction ----------
mu_eff = mu / math.sin(beta)
F_req = S * m * (G + a) / mu_eff
sf_eff = mu_eff * F_op_total / (m * (G + a))
F_f = F_op_total / n_f
N_face = F_f / (2 * math.sin(beta))
jaw_shift = d_tol / (2 * math.sin(beta))
T_slip = 2 * mu * R * F_f / math.sin(beta)

print(f"mu_eff (V-finger)         : {mu_eff:.3f}")
print(f"Required total grip force : {F_req:.1f} N")
print(f"Operating total force     : {F_op_total:.1f} N (effective safety factor {sf_eff:.2f})")
print(f"Force per finger          : {F_f:.1f} N, normal force per V face: {N_face:.1f} N")
print(f"Jaw position change over tolerance band: {jaw_shift:.3f} mm per finger")
print(f"Slip torque about part axis (no safety factor): {T_slip:.2f} N·m")

# ---------- Finger as cantilever ----------
I = w * t**3 / 12.0                      # mm^4
M = F_f * ell                            # N*mm
sigma = M * (t / 2) / I                  # MPa
vol = w * t * ell * 1e-9                 # m^3
print(f"Finger root moment: {M/1000:.2f} N·m, bending stress {sigma:.1f} MPa")

for name, (E, rho) in materials.items():
    k = 3 * E * 1e3 * I / ell**3         # N/mm
    delta = F_f / k                      # mm
    m_beam = rho * vol                   # kg
    m_eff = 33 / 140 * m_beam + m_tip    # kg
    f_n = math.sqrt(k * 1e3 / m_eff) / (2 * math.pi)
    print(f"{name:<9s}  plate={m_beam*1000:6.1f} g  delta={delta:.3f} mm  f_n={f_n:5.0f} Hz")

# ---------- Jaw interface (pivot-edge model) ----------
M_o = F_f * ell_o                        # N*m
T_each = M_o / (n_s * c)
M_decomp = n_s * preload * c
V_each = m * (G + a) / n_f
shear_cap = mu_j * n_s * preload

print(f"Screw tension from moment: {T_each:.0f} N per screw ({100*T_each/preload:.1f}% of assumed preload)")
print(f"Decompression moment: {M_decomp:.0f} N·m (margin {M_decomp/M_o:.1f}x)")
print(f"Shear per finger: {V_each:.1f} N, friction capacity of joint: {shear_cap:.0f} N")
```

**Output**

```plaintext
mu_eff (V-finger)         : 0.283
Required total grip force : 219.7 N
Operating total force     : 240.0 N (effective safety factor 2.73)
Force per finger          : 120.0 N, normal force per V face: 84.9 N
Jaw position change over tolerance band: 0.283 mm per finger
Slip torque about part axis (no safety factor): 1.02 N·m
Finger root moment: 7.20 N·m, bending stress 14.4 MPa
Aluminum   plate=  48.6 g  delta=0.049 mm  f_n= 1219 Hz
Titanium   plate=  81.0 g  delta=0.031 mm  f_n= 1404 Hz
Steel      plate= 141.3 g  delta=0.016 mm  f_n= 1708 Hz
Screw tension from moment: 200 N per screw (6.7% of assumed preload)
Decompression moment: 108 N·m (margin 15.0x)
Shear per finger: 12.4 N, friction capacity of joint: 900 N
```

Interpretation:

- 240 N exceeds the required 219.7 N. The effective safety factor is 2.73, slightly above the 2.5 target, so a small increase in operating force is not needed.
- Bending stress is low (14.4 MPa against a typical aluminum yield above 200 MPa), so stiffness and mass drive the design. Use generous fillets at the root and check fatigue for high-cycle use.
- Aluminum gives 0.049 mm tip deflection and a first frequency near 1.2 kHz with a plate mass of 48.6 g. Steel is stiffer (0.016 mm) but 2.9 times heavier. Titanium sits in between. The frequency model neglects interface compliance and is an estimate [Inference].
- The interface check passes by a wide margin. The screw tension is about 7 percent of the assumed preload, and the decompression moment is 15 times the applied moment. These results depend on achieving the assumed preload with the tightening torque the gripper datasheet allows.
- Interface and finger checks do not replace the gripper's own limits. The grip force moment about the jaw guide, $F_f$ times the lever arm to the guide, must still be checked against the datasheet limits with the combined-load criterion.

### Verification and Commissioning

1. Inspect interface flatness, perpendicularity and bore positions on the first article. Check closed gap $G_0$ and V-axis symmetry as a pair.
2. Assemble with the specified screws and torque. Confirm screw length does not bottom out in the jaw.
3. Measure grip force at the fingertip with a force sensor at the operating pressure or current and the real finger length.
4. Measure friction with a pull test using the real part and the real pad, including expected contamination.
5. Measure tip deflection under load and compare with the calculation.
6. Run the robot at maximum acceleration and at emergency stop with a real or dummy part, and check there is no slip or movement.
7. Test loss-of-power behavior (air off, power off).
8. Verify repeatability after a defined cycle count, and trend jaw-tip play, pad wear and screw preload.
9. Document the drawing, material, hardness, pad replacement interval and tightening torque.

### Failure Modes and Diagnostics

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Part slips | Pad worn, contaminated or wrong material; grip force low | Measure friction; replace pad; revise strategy |
| Position error after changeover | Dirty seat, worn pins, loose screws | Clean interface; inspect pins and bores; check torque |
| Finger loosens during use | Preload loss, vibration, polymer creep | Use thread-locker or locking washers; use metal inserts |
| Cracked finger | Fatigue at a notch or fillet | Add fillets; increase section; check material and heat treatment |
| Excessive vibration after closing | Low finger stiffness or high tip mass | Raise section depth; reduce mass; reduce closing speed |
| Part marking | Serration too aggressive or pressure too high | Increase contact area; use softer pads; reduce force |
| Jaw guide play | Finger too long or heavy; overload | Check finger load limits; shorten or lighten the finger |
| Finger tilts in service | Interface plate too short or one screw loose | Increase pattern spacing; check pin fit |

### Common Mistakes

- Designing the finger around the part and ignoring the gripper's finger length, mass and load limits.
- Adding length "for clearance" without recalculating guide moment, deflection and frequency.
- Using only screws for a precision interface, so position depends on clearance holes.
- Over-constraining position with two tight round pins at an uncertain pitch.
- Using polymer threads or polymer clamping faces for repeated assembly.
- Choosing pad materials from catalog friction values without testing contaminated surfaces.
- Machining the two fingers of a pair separately and losing symmetry.
- Placing the gripping point at the end of the stroke.
- Forgetting that thick anodizing or plating changes datum face dimensions.
- Ignoring the added weight and length of quick-change adapters in the payload and finger-load calculation.

**Conclusion**

Custom finger design balances three requirements: reliable, centered and damage-free part contact; a stiff, light structure; and a rigid, repeatable, serviceable jaw interface. Start from the gripping strategy and favor form-fit features that lower the required grip force. Put the contact as close to the jaw as the part allows and size the finger for stiffness and natural frequency. Treat the interface as an engineered joint with defined datums, a pin and a slot or diamond pin to avoid over-constraint, a specified screw pattern and a checked preload. The gripper's own limits and the manufacturer's interface specification govern. Measure grip force, deflection and slip on the real part before release.

**Related Topics**

- Gripper size selection and finger load limits
- Contact pad materials, friction measurement and surface treatments
- Quick-change finger systems and automatic finger change stations
- Additive manufacturing for fingers: process selection, orientation and hybrid designs
- Finite element and modal analysis of finger structures
- Screw-joint design and preload calculation (VDI 2230 approach)
- Form-fit finger design for heavy, oily or irregular parts
- Internal (bore) gripping and expanding fingers
- Compliant and floating fingers for tolerance compensation
- Grip force monitoring and part-presence sensing
- Collaborative gripper safety: force limiting and pinch-hazard assessment
- Gripper maintenance, wear monitoring and pad replacement planning