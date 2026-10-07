## Pick-and-Place Nozzles for SMT Components


### Purpose and Scope

A pick-and-place nozzle is the vacuum end-effector of a surface-mount technology (SMT) placement machine. It picks a component from a feeder (tape, tray, or tube), carries it through vision alignment, and releases it onto solder paste on a printed circuit board (PCB). Tooling on this scale has to hold parts as small as 0.4 mm × 0.2 mm (01005) and as large as BGAs or connectors of tens of millimeters and several grams. It has to do so tens of thousands of times per hour without damaging the part, leaving contamination, or shifting the part's position.

The nozzle is a small, cheap, consumable item, yet it influences several things at once:

- **Pick yield:** missed picks, vertical (standing) picks, and lost parts in transit
- **Placement accuracy:** the part's position relative to the nozzle axis after pick-up
- **Component integrity:** cracked ceramic capacitors, marked or scratched bodies, and lens damage
- **Process cleanliness:** silicone transfer, particles, and flux contamination
- **ESD safety:** charge generation and discharge through the contact surface
- **Throughput:** nozzle changes, blow-off timing, and vacuum response time

This topic covers machine context, nozzle anatomy, vacuum physics, geometry and sizing rules, nozzle families, materials and wear, ESD and contamination, vision interaction, process parameters, maintenance, troubleshooting, worked calculations, example code, and a procurement template.

Nozzle part numbers, shank dimensions, and flange geometry are proprietary to each machine vendor. Interchangeability between platforms is not guaranteed, so confirm dimensions and tolerances against the specific platform before substituting a third-party nozzle.

### SMT Placement Machine Context

#### Machine Architectures and Nozzle Implications

| Architecture | Operating principle | Nozzle implications |
| --- | --- | --- |
| Rotary-turret placer (chip shooter) | A turret of spindles picks at a fixed feeder position and places at a fixed board position while the feeder table or board moves | Very high throughput on small and medium parts. Each spindle carries a nozzle sized for a limited range of packages |
| Gantry placer, multi-spindle head | An XY gantry moves a head with several spindles between feeders and board | Mixed nozzle sets on one head. Nozzle changers extend the part range |
| Gantry placer, single-nozzle or few-nozzle fine-pitch head | Slower, more accurate placement with force control | Large, heavy, odd-form, and fine-pitch parts. Specialized nozzles and grippers |
| Modular line (mixed heads) | High-speed heads for chips, flexible heads for ICs and odd parts | Nozzle strategy is defined per module |
| Benchtop and manual vacuum pen | Operator-held or small-gantry vacuum pickup | Prototyping and rework. Same physics, simpler controls |

Throughput ranges from a few thousand components per hour on small benchtop machines to well over 100,000 per hour on high-speed platforms. [Inference] Exact figures depend on the platform, the component mix, and the measurement convention. At high speed, the available pick window and vacuum response time are short (milliseconds), so the vacuum path design matters as much as the tip.

#### Cycle Elements Involving the Nozzle

1. **Nozzle selection and change:** nozzle loaded on the spindle, or exchanged at a nozzle station.
2. **Pick:** Z descent to the pick height, vacuum on, brief dwell, lift.
3. **Vacuum verification:** a pressure or flow sensor confirms the part is held.
4. **Vision alignment:** a camera measures the part's offset and angle relative to the nozzle axis.
5. **Transport:** XY motion and theta rotation at controlled acceleration.
6. **Place:** Z descent to the place height with controlled force, vacuum off, short blow-off.
7. **Retract:** the nozzle lifts clear without dragging the part.

### Nozzle Anatomy and Function

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 500" width="820" height="500" role="img" aria-label="Cross-section of an SMT vacuum nozzle holding a chip component above a carrier tape pocket">
<title>Vacuum Nozzle Anatomy, Cross-Section (svg_diagram)</title>
<rect width="820" height="500" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">Vacuum Nozzle Anatomy, Cross-Section (svg_diagram)</text>
<rect x="340" y="40" width="40" height="30" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<rect x="300" y="70" width="120" height="60" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<rect x="325" y="130" width="70" height="150" fill="#d1d5db" stroke="#374151" stroke-width="2" />
<circle cx="325" cy="142" r="5" fill="#1f2937" />
<circle cx="395" cy="142" r="5" fill="#1f2937" />
<rect x="250" y="280" width="220" height="12" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<polygon points="330,292 390,292 375,360 345,360" fill="#d1d5db" stroke="#374151" stroke-width="2" />
<polygon points="352,40 368,40 368,292 364,360 356,360 352,292" fill="#ffffff" stroke="#374151" stroke-width="1" />
<line x1="360" y1="250" x2="360" y2="100" stroke="#1e3a8a" stroke-width="2" marker-end="url(#nzarr)" />
<rect x="320" y="360" width="80" height="32" fill="#fecaca" stroke="#7f1d1d" stroke-width="2" />
<rect x="320" y="360" width="16" height="32" fill="#94a3b8" stroke="#7f1d1d" stroke-width="1" />
<rect x="384" y="360" width="16" height="32" fill="#94a3b8" stroke="#7f1d1d" stroke-width="1" />
<polygon points="200,372 314,372 314,392 406,392 406,372 520,372 520,396 414,396 414,404 306,404 306,396 200,396" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<text x="560" y="56">Vacuum line to generator and sensor</text>
<text x="560" y="101">Nozzle holder on head spindle</text>
<text x="560" y="146">O-ring seal at holder interface</text>
<text x="560" y="219">Shank (stainless steel or aluminum)</text>
<text x="560" y="290">Reflector / vision flange</text>
<text x="560" y="336">Tapered tip body</text>
<text x="560" y="377">Component (top face is pick surface)</text>
<text x="560" y="421">Embossed carrier tape pocket</text>
<text x="235" y="234" text-anchor="end">Vacuum bore, diameter d</text>
<text x="235" y="355" text-anchor="end">Contact face (flat, dissipative)</text>
<text x="235" y="381" text-anchor="end">Terminations (not pick surface)</text>
</g>
<g stroke="#6b7280" stroke-width="1">
<line x1="555" y1="52" x2="382" y2="52" />
<line x1="555" y1="97" x2="422" y2="97" />
<line x1="555" y1="142" x2="402" y2="142" />
<line x1="555" y1="215" x2="396" y2="215" />
<line x1="555" y1="286" x2="472" y2="286" />
<line x1="555" y1="332" x2="382" y2="332" />
<line x1="555" y1="373" x2="402" y2="373" />
<line x1="555" y1="417" x2="480" y2="397" />
<line x1="240" y1="230" x2="352" y2="230" />
<line x1="240" y1="351" x2="346" y2="359" />
<line x1="240" y1="377" x2="319" y2="377" />
</g>
<text x="410" y="462" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hold force: F = ΔP_eff × A. The tip face stays inside the component outline and clear of the terminations.</text>
<text x="410" y="482" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">[Inference] Rule of thumb: bore d is about 0.6 to 0.8 of the smallest top dimension. Confirm with vendor guidance.</text>
</svg>

| Element | Function | Design considerations |
| --- | --- | --- |
| Shank | Mechanical interface to the head spindle or nozzle holder | Vendor-specific diameter, length, and locking feature. Runout of the shank adds directly to placement error |
| Seal (O-ring or press fit) | Seals the vacuum path between shank and holder | Worn or hardened seals cause leakage and weak vacuum |
| Vacuum bore | Channel connecting the vacuum source to the contact face | Diameter sets hold force and open-flow rate. Smooth walls and no burrs reduce clogging |
| Tip body | Transitions from shank to contact face | Taper and wall thickness give clearance to neighboring parts and a stiff, low-mass structure |
| Contact face | Surface that touches the component | Flatness, edge radius, roughness, and material govern sealing, marking, ESD behavior, and wear |
| Reflector or vision flange | Provides a defined background for the machine vision system | Color, reflectivity, and diameter are matched to the vision lighting scheme |
| Floating or spring-loaded stroke (on some designs) | Absorbs Z-height variation and limits touchdown force | Spring rate and travel set the contact force window |
| Identification (color code, marking, or code) | Lets operators and machines identify the nozzle | Important for nozzle changer and nozzle library accuracy |

### Component Packages and Pick-Surface Characteristics

Package size designations use two conventions: imperial (for example, 0402) and metric (for example, 1005). The same physical part has different names in each. For example, imperial 0402 is metric 1005 (1.0 mm × 0.5 mm).

| Package (imperial / metric) | Approximate body size (mm) | Approximate mass | Top-surface and nozzle notes |
| --- | --- | --- | --- |
| 01005 / 0402 | 0.4 × 0.2 | Order of tens of micrograms | Extremely small bore, adhesion-dominated release, tight pick-position tolerance |
| 0201 / 0603 | 0.6 × 0.3 | About 0.1–0.2 mg | Small bore, low blow-off pressure, fine pick-position control |
| 0402 / 1005 | 1.0 × 0.5 | About 0.5–0.7 mg | Bore smaller than the body width. Vertical pick risk in the pocket |
| 0603 / 1608 | 1.6 × 0.8 | About 2 mg | Standard micro-chip nozzle |
| 0805 / 2012 | 2.0 × 1.25 | About 5 mg | Standard chip nozzle |
| 1206 / 3216 | 3.2 × 1.6 | About 10 mg and up | Larger bore possible |
| SOT-23, SOD, small diodes and transistors | A few mm | A few to tens of mg | Flat top, often with a marking and a slight mold-line. Avoid the leads |
| MELF, cylindrical bodies | A few mm | Tens of mg | Curved top. V-groove or concave nozzle profile |
| Tantalum and polymer capacitors | A few mm | Tens of mg | Flat molded top, polarity marking |
| SOIC, TSSOP, QFN, small BGA | 3–15 mm | Tens to hundreds of mg | Flat mold-compound top. Single large bore or multi-hole nozzle |
| QFP, large BGA, shielded modules | 14–45 mm | Hundreds of mg to several grams | Large bore, high flow, possibly a rubber seal and a force-controlled place |
| Connectors, crystals, inductors, LEDs, switches, electrolytic capacitors | Varies | Varies | Odd-form. May need special nozzles, pick-up caps, or grippers |

Masses are order-of-magnitude values for common construction. Real parts vary by manufacturer and construction, so use the data sheet.

**Pick surface criteria.** A usable vacuum pick surface is:

- Flat (or matched by the nozzle profile) and large enough for the bore plus a sealing land
- Free of recesses, marking pits, or raised features inside the contact area
- Over or near the center of mass, so the part does not tilt or swing
- Non-fragile where the nozzle presses, with no thin molded lenses or exposed die

### Vacuum Pick Physics

#### Holding Force

The vacuum force on the component is approximately:

$$F_v = \Delta P_{eff}\, A$$

$\Delta P_{eff}$ is the pressure difference across the component at the contact area, and $A$ is the area over which it acts. For a sealed cup, $A$ is the area enclosed by the sealing lip. For a flat-face nozzle with a small bore, the pressure on the surrounding land falls between the vacuum level and ambient. The effective area then lies between the bore area and the face area. The bore area is therefore a conservative lower bound, and $\Delta P_{eff}$ is lower than the gauge reading at the generator because of line losses, partial leakage, and surface roughness.

#### Force Requirement During Motion

When a part hangs under the nozzle, the normal force pressing it against the face is $N = F_v - m(g + a_z)$, where $a_z$ is upward acceleration. Lateral acceleration $a_{xy}$ is resisted by friction $\mu N$. The vacuum force must therefore satisfy:

$$F_v \ge SF\left[m(g+a_z) + \frac{m\,a_{xy}}{\mu}\right]$$

with $m$ the part mass, $\mu$ the friction coefficient between part and face (a value around 0.3 is a conservative planning assumption [Inference]), and $SF$ a safety factor (for example, 2). The lateral term dominates for small parts, because $1/\mu$ amplifies the lateral inertia. High-speed transport accelerations therefore drive the vacuum requirement more than gravity does.

#### Scaling: Why Micro-Components Fail at Release, Not Pick

Weight scales with volume ($L^3$), while capillary, van der Waals, and electrostatic adhesion scale roughly with length or area ($L$ to $L^2$). As a part shrinks, adhesion grows relative to weight. [Inference] At 0201 and 01005 size, adhesive forces can be comparable to or exceed the part's weight. A vacuum nozzle that holds a 0201 securely can therefore still fail to release it, and the part stays on the nozzle or flips during blow-off. For micro-components, the design problem shifts from holding force to **controlled release**, which involves:

- Small contact area and low tip surface energy
- Careful charge control (see the ESD section)
- A short, low-pressure blow-off pulse
- A clean, dry, non-sticky nozzle face

#### Orifice Flow When No Part Is Present

With the nozzle open to atmosphere, flow through the bore is limited by the orifice. Flow becomes choked (sonic) when the ratio of downstream to upstream absolute pressure is at or below about 0.528. The choked mass flow is:

$$\dot m = C_d\,A\,P_0\sqrt{\frac{\gamma}{R\,T_0}}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{2(\gamma-1)}}$$

with $C_d$ the discharge coefficient (around 0.8 as a planning value [Inference]), $P_0$ upstream (atmospheric) pressure, $\gamma = 1.4$ for air, $R = 287\ \text{J/(kg·K)}$, and $T_0$ the absolute temperature. Open-nozzle flow is useful in three ways:

- It sizes the vacuum generator or ejector. A large-bore nozzle can draw hundreds of liters per minute when open.
- It sets the vacuum level at which a missed pick appears as a leak.
- It gives the signal contrast between "part present" and "part absent."

#### Vacuum Response Time

For a vacuum passage of volume $V$ evacuated at effective pumping speed $S_{eff}$ at the head, the first-order time constant is:

$$\tau = \frac{V}{S_{eff}}$$

The vacuum level approaches its final value as $1 - e^{-t/\tau}$. Time to reach 90 % of the final change is $t_{90} = \tau\ln(10) \approx 2.3\,\tau$. Reducing dead volume (short tubing, small internal chambers, the vacuum valve placed near the head) shortens $\tau$ and allows shorter pick dwell. Blow-off adds a mirrored delay when the line is re-pressurized.

#### Vacuum Generation Options

| Source | Characteristics | Typical use |
| --- | --- | --- |
| Central vacuum pump with per-spindle valves | Stable vacuum level, long lines add dead volume | Multi-spindle rotary and gantry heads |
| Per-head or per-spindle ejector (venturi) | Compact, fast, uses compressed air | Gantry heads, benchtop machines |
| Per-spindle micro-pump | Compact, no compressed air | Specialized heads |
| Vacuum with proportional control | Adjustable level by component type | Delicate or very small parts |

Typical pick vacuum is in the range of roughly −50 to −90 kPa gauge, depending on the part, the nozzle bore, and the machine. [Inference] These figures vary by platform, so use the machine's process library as the starting point.

### Nozzle Geometry Design Rules

1. **Bore diameter.** The bore must be smaller than the smallest dimension of the top surface so the part cannot be drawn into it, and large enough to provide hold force and clear flux or dust. A common starting rule is a bore of about 0.6 to 0.8 times the smallest top-surface dimension. [Inference] The best value depends on the part and must be confirmed in trials.
2. **Tip face outer diameter.** Keep the face inside the component outline with margin, so the nozzle does not appear as extra silhouette in vision measurement and does not touch adjacent features or terminations.
3. **Face flatness and parallelism.** Face flatness and perpendicularity to the shank axis determine sealing. A tilted face allows leakage and causes the part to cant under vacuum.
4. **Edge radius.** Slight edge radius on the tip avoids scratching mold compounds and avoids point-load stress on ceramic bodies.
5. **Wall thickness at the face.** A thin wall gives a clean pick on tiny parts but wears fast. Wall thickness trades life against clearance.
6. **Surface finish.** A smooth face reduces particle shedding and adhesion by roughness. A rougher face can improve friction for sliding resistance. [Inference] The best finish depends on the material and part.
7. **Contact over the center of mass.** An off-center bore causes the part to tilt, which shifts its apparent position after pick.
8. **Clearance to neighboring components.** The nozzle's tip and shoulder must clear taller neighboring parts at the place location. If $r_n(h)$ is the nozzle outer radius at height $h$ above the PCB, and $w$ is the half-width of the part being placed, then the clearance requirement to a neighbor of height $h$ at gap $g_{gap}$ is:

$$g_{gap} \ge r_n(h) - w + \delta$$

where $\delta$ covers placement tolerance, nozzle runout, and theta rotation. Place densely packed parts with slim, tapered nozzles.

9. **Compliance and stroke.** A spring-loaded or floating nozzle absorbs Z-height variation in tape pockets and PCB flatness. It reduces peak touchdown force and avoids cracking ceramic parts.
10. **Multiple-hole and sealed-cup designs.** Large or porous tops use several smaller holes or a compliant seal to spread the vacuum, which reduces tilting and prevents part flexing.

### Nozzle Families by Application

```mermaid
flowchart TD
    A["Start: component data sheet and tape or tray format"] --> B{"Flat, unobstructed top surface?"}
    B -->|"Yes"| C{"Smallest top dimension below about 1 mm?"}
    C -->|"Yes"| D["Micro-chip nozzle: small bore, hard wear-resistant tip, ESD-safe, low blow-off"]
    C -->|"No"| E{"Heavy or wide top surface?"}
    E -->|"No"| F["Standard single-bore flat-face nozzle sized to the part"]
    E -->|"Yes"| G["Large-bore, multi-hole, or compliant cup nozzle with high-flow vacuum"]
    B -->|"No"| H{"Curved or cylindrical top?"}
    H -->|"Yes"| I["V-groove or concave profile nozzle for MELF and cylinders"]
    H -->|"No"| J{"Delicate dome or lens?"}
    J -->|"Yes"| K["Ring or cup nozzle contacting the shoulder, soft non-marking tip"]
    J -->|"No"| L["Mechanical gripper, pick-up cap, or pick-up pad approach"]
    D --> M["Check ESD path, vision visibility, neighbor clearance, tip material"]
    F --> M
    G --> M
    I --> M
    K --> M
    L --> M
    M --> N["Validate: pick and place trials, vacuum signature, placement accuracy"]
```

| Nozzle family | Typical applications | Key features | Cautions |
| --- | --- | --- | --- |
| Micro-chip nozzle | 01005, 0201, 0402 | Tiny bore (often well under 0.3 mm), hard thin-wall tip, precise alignment | Clogs easily, wears quickly, sensitive to pick position and release adhesion |
| Standard chip nozzle | 0603 to 1206 | Single bore, flat face, durable | Match tip face to body so it does not rest on terminations |
| Small-IC nozzle | SOT, SOD, SOIC, small QFN | Larger bore, flat face | Avoid mold-line steps and marking recesses |
| Large-IC nozzle | QFP, BGA, large QFN | Large bore or multiple holes, optional rubber face | High air flow demand, tilt control |
| Rubber-tip or cup nozzle | Parts with rough, porous, or uneven tops; large flat shells | Compliant seal that adapts to the surface | Wear and compression set, silicone transfer, marking |
| V-groove or concave nozzle | MELF resistors, cylindrical diodes, crystals | Cradles the curved body | Orientation sensitivity, rolling in the pocket |
| Ring or cup nozzle | Domed LEDs, lenses, optical parts | Contacts the shoulder or frame, avoids the optical surface | Soft tip, low contact stress, no marking |
| Shield-can and large flat nozzle | EMI shield cans, large flat modules | Large face area, possibly multiple bores | Flexing of thin metal, high-flow vacuum |
| Tall-component nozzle | Electrolytic capacitors, tall connectors | Long, narrow reach with clearance | Rigidity, tilt, higher center of mass |
| Mechanical gripper | Leaded parts, parts without a flat top | Jaws grip body or leads | Slower, adds mass, requires a defined grip surface |
| Pick-up cap or pad approach | Connectors and parts without a flat top | A flat cap, or a polyimide pad on the part, provides a pick surface | Cap or pad must survive reflow if it remains in place. Otherwise it is removed afterward |

Bare die handling with collets is related to chip nozzles but follows different requirements (die attach, die protection). It is a separate handling topic.

### Materials and Wear

| Material | Typical role | Advantages | Limitations |
| --- | --- | --- | --- |
| Stainless steel | Shank and general tip body | Strong, machinable, corrosion-resistant | Wears under abrasive parts. Hard metal on charged parts discharges abruptly if not grounded through a dissipative path |
| Plated brass or aluminum | Lightweight bodies | Low mass, cost | Plating can flake or wear. Soft base metal dents |
| Tungsten carbide | Wear-resistant tips | Very high hardness, long life | Brittle, higher cost, conductive without a dissipative element |
| Alumina or zirconia ceramic | Micro-chip and wear-critical tips | Hard, stable, low wear | Insulative (charging) unless an ESD-grade or coated variant is used. Can chip |
| ESD-grade engineering polymer (for example, carbon-filled PEEK or similar) | Dissipative tips and bodies | Controlled resistance, low mass | Lower wear resistance, filler can shed under abrasion |
| Silicone rubber | Compliant tips and cups | Good seal on uneven surfaces | Silicone transfer to parts, compression set, wear, marking risk on some surfaces |
| Nitrile (NBR) or polyurethane | Cups and pads | Abrasion resistance | Some grades leave marks or outgas. Check compatibility |
| Fluoroelastomer (FKM) | Seals, some cups | Chemical and temperature resistance | Stiffer, cost |

Wear of the tip face is governed by abrasive contact with the component and dust. A first-order wear volume model (Archard's relation) is:

$$V = K\,\frac{F_N\,s}{H}$$

where $V$ is worn volume, $K$ a dimensionless wear coefficient, $F_N$ the normal load, $s$ the sliding distance, and $H$ the hardness of the softer surface. High hardness, low contact force, and minimal sliding (no scrubbing at touchdown) reduce wear. Worn faces lose flatness, which causes leakage, tilt, and missed picks.

### ESD and Contamination Considerations

#### ESD

ESD-safe tooling is tooling that limits charge generation and provides a controlled dissipative path to ground, so that charged parts or tools do not deliver damaging discharge to electrostatic-discharge-sensitive (ESDS) devices. A commonly used window for a contact element is a resistance to ground of about 1×10⁶ to under 1×10⁹ Ω, but the limits come from the site's ESD control program and the governing standard edition (for example, ANSI/ESD S20.20 or IEC 61340-5-1). Specific points for SMT nozzles:

- Ground the nozzle through the shank, holder, spindle, and head. Anodized or painted interfaces can isolate the nozzle, so verify continuity.
- For ESDS packages (ICs, sensors, memory), prefer a dissipative contact face over bare metal. Bare metal contacting a charged package can produce a fast, high-current discharge into the package.
- Ceramic tips are insulative. If used on ESDS parts, specify an ESD-grade ceramic or a dissipative coating.
- Carrier-tape and cover-tape peeling can charge components. Ionizers at the feeder area reduce charge on parts before pick.
- Low humidity increases charge generation. Check the site specification.
- Verify tip-to-ground resistance at incoming inspection and during routine checks, using a consistent small-probe method and recording the data.

#### Contamination

- **Silicone.** Silicone nozzles and lubricants can transfer siloxanes, which risk interfering with solder wetting and conformal coating adhesion. [Inference] Sensitivity depends on the process and materials, so validate before adopting silicone tips in a process that is sensitive to it.
- **Flux and paste.** Paste splatter and flux residue clog bores and build up on faces. This is the most common contamination cause of missed picks.
- **Particles and plating flakes.** Worn plating and filler shed particles onto the PCB and optics.
- **Marking.** Soft rubber tips and hard tips with debris can mark or scratch mold compounds and lens surfaces.
- **Cleaning agents.** Use cleaners that are compatible with the nozzle material (some solvents attack rubber and certain plastics).

### Vision Interface

Most SMT machines measure each picked part in an upward-looking camera or a flying vision system. The result is the offset in X, Y and the angle about the nozzle axis, which the machine uses to correct the placement. The nozzle is part of the vision scene.

- **Background control.** The reflector or flange behind the part gives a defined background, and the machine's lighting is tuned to the nozzle design. Changing nozzle color or finish can change the contrast and cause mismeasurement.
- **Nozzle visibility.** A tip face wider than the part outline shows around the part and corrupts the silhouette. Keep the face inside the outline.
- **Shiny or textured faces.** Reflections from a bright face can bleed into the part image. Matte or dark-finish faces reduce this.
- **Nozzle runout.** Measurement is relative to the nozzle axis, so a bent shank or eccentric tip adds error that the vision system cannot separate from component offset.
- **Wear and fouling.** Dirt and wear change the image and the part's seated position.
- **Part shape checks.** Many systems also compare measured dimensions with the part library to reject wrong parts, tilted parts, and parts seated on edge.

Vision correction removes pick-position error but not errors that occur afterward: slip during transport, shifts at release, and a part displaced by blow-off. Those are controlled by vacuum strength, motion profile, and release control.

### Pick-and-Place Cycle and Process Parameters

```mermaid
flowchart TD
    A["Nozzle selected or changed at nozzle station"] --> B["Pre-pick check: vacuum reading on open nozzle"]
    B --> C{"Open-nozzle reading in range?"}
    C -->|"No"| D["Flag clog or leak, clean or swap nozzle"]
    C -->|"Yes"| E["Move over feeder pick point"]
    E --> F["Z descent to pick height with soft touchdown"]
    F --> G["Vacuum ON and brief dwell"]
    G --> H["Z lift at controlled speed"]
    H --> I{"Vacuum check shows part held?"}
    I -->|"No"| J["Retry pick or discard, count pick error"]
    J --> E
    I -->|"Yes"| K["Move over vision station, measure offset and angle"]
    K --> L{"Part shape and size within tolerance?"}
    L -->|"No"| M["Reject to discard bin"]
    L -->|"Yes"| N["Move to board, apply rotation and offset correction"]
    N --> O["Z descent to place height with controlled force"]
    O --> P["Vacuum OFF and short blow-off pulse"]
    P --> Q["Lift and verify nozzle clear of part"]
    Q --> R["Next cycle"]
```

**Illustrative parameter ranges.** These are starting points for process development. [Inference] Real values are machine-, nozzle-, and part-dependent and must be set from the machine's component library and validated.

| Parameter | Purpose | Illustrative starting range or approach |
| --- | --- | --- |
| Pick vacuum level | Hold force and seal | Roughly −50 to −90 kPa gauge at the generator. Lower for fragile or thin parts |
| Pick height offset | Contact and seal at touchdown | Set from component thickness and tape pocket depth, with slight press into the compliance stroke to seal |
| Z speed near touchdown | Limits impact and rebound | Slow soft-landing zone. Small parts need the gentlest profile |
| Pick dwell | Time for vacuum to build and hold-check | A few ms to tens of ms. Depends on vacuum response time $\tau$ |
| Lift speed after pick | Avoids part drop and lateral slip | Moderate. Heavier parts need slower lift |
| Transport acceleration | Inertial load on the part | Machine-limited. Reduce for tall, heavy, or high-aspect-ratio parts |
| Place force or depth | Seating into paste without squeeze-out or cracking | Typically well under 1 N for small chips, rising to several newtons for larger packages. Follow component maker guidance and verify on the machine |
| Vacuum break and blow-off | Release without displacement | Short pulse, low pressure for micro-components. Longer or stronger for heavier parts |
| Retract speed | Avoids pulling the part off the paste | Slow initial lift after release |

**Placement into paste.** The nozzle presses the part terminals into solder paste. Excess force or depth squeezes paste out and risks bridging, and it also stresses ceramic capacitors. Insufficient force reduces paste contact and increases skew or tombstone risk during reflow. Force-controlled placement heads limit the contact load, and spring-loaded nozzles reduce sensitivity to board height variation.

**Vacuum state signatures.** A pressure sensor on the head gives a signal that characterizes the pick:

| State | Vacuum signature (relative to calibrated open and seated levels) | Likely meaning |
| --- | --- | --- |
| Open nozzle, no part | Close to the open-nozzle (leaky) level | Normal before pick. After pick, a missed pick |
| Part held with good seal | Near the seated (blocked-bore) level | Good pick |
| Intermediate level | Between open and seated | Partial seal, tilted part, worn face, part with rough top |
| Deep vacuum with no part | Near seated level before pick | Clogged nozzle or blocked line |
| Unstable or oscillating | Vacuum fluctuates during transport | Marginal seal, part rocking, intermittent leak |

### Nozzle Management

- **Nozzle library.** The machine stores per-nozzle data: shank type, tip geometry, vision parameters, and approved parts. Matching the library entry to the physical nozzle is essential, so use identification features and verify them during setup.
- **Automatic nozzle changer (ANC).** A station holding multiple nozzles lets the head swap tips between components. Changes cost time, so optimization software groups parts by nozzle to limit exchanges.
- **Nozzle assignment per head or spindle.** Rotary heads assign one nozzle per spindle. Mixed-size jobs need careful assignment to avoid over-subscribing nozzle types.
- **Usage counters.** Track picks per nozzle and set replacement thresholds from pick-error trends, not from a fixed number alone.
- **Automatic inspection.** Some machines check nozzle presence, tip condition, or contamination with a camera or vacuum test, and alert or swap automatically.
- **Changer maintenance.** Contamination in the changer or the shank interface can leak vacuum or misalign the nozzle. Clean and inspect the changer and holder.

### Maintenance, Cleaning, and Inspection

| Task | Method | Notes |
| --- | --- | --- |
| Visual inspection | Magnification (for example, 10× to 50×) of face and bore | Look for chips, burrs, wear marks, residue, and bore deformation |
| Vacuum test on open nozzle | Compare reading with the calibrated open-nozzle level | Detects partial clogs without disassembly |
| Cleaning | Soft wipe with a compatible solvent (for example, isopropyl alcohol), ultrasonic bath for bore and body, then dry with filtered air | Do not enlarge or scratch the bore. If using a cleaning wire or needle, use the vendor-approved size, and take care not to damage the tip |
| Seal replacement | Replace O-rings and inspect seat | Hardened or flattened seals cause leakage |
| Shank and holder check | Inspect for dirt, wear, bending, and lock engagement | Eccentricity adds placement error |
| ESD resistance check | Tip-to-ground measurement with a consistent method | Record results and trend them |
| Replacement | By condition (wear, damage, repeated clogging) and by usage counter | Micro-chip nozzles wear faster than larger nozzles |

Set the inspection interval from the pick-error trend and part sensitivity. [Inference] Micro-component lines often need more frequent checks than lines with larger parts.

### Failure Modes and Corrective Actions

| Symptom | Likely causes | Corrective action |
| --- | --- | --- |
| Missed pick (no part on nozzle) | Clogged bore, worn or tilted face, low vacuum, wrong nozzle, pick position off-center, cover-tape adhesion | Clean or replace nozzle, check vacuum and filters, re-teach pick position, check feeder and tape tension |
| Part picked on edge (standing part) | Bore too large, off-center pick, deep or wide pocket | Reduce bore, correct pick offset, adjust pick height, add a side-view or shape check |
| Part drops in transit | Insufficient seal, excessive acceleration, rough top surface, leakage | Increase vacuum, switch to a compliant face or multi-hole nozzle, reduce acceleration |
| Part shifts after vision | Slip or tilt under acceleration, weak seal | Better seal and face, lower acceleration, check face flatness |
| Part stays on nozzle at release | Adhesion (static, moisture, flux), slow vacuum break | Add ionization, shorter and cleaner break, low-pressure blow-off, clean the face |
| Part displaced at release | Blow-off too strong, bounce on contact | Reduce blow-off pressure and duration, soften touchdown |
| Cracked ceramic capacitors | Excess place force, hard nozzle on corner, impact | Lower place force, use compliance, adjust nozzle and soft-landing |
| Marked or scratched bodies | Rough or contaminated tip, abrasive material, rubber marks | Smoother tip, clean, change material, lower contact force |
| Tombstone or skew after reflow | Insufficient or uneven placement into paste, pick offset | Verify place height and force, check nozzle wear and centering, review pad and paste design |
| Placement offset trend | Bent shank, worn tip, loose holder, vision contamination | Check runout, replace tip, clean vision window and reflector |
| Vacuum unstable | Seal leaks, kinked or contaminated line, worn valve | Replace seals, clean and inspect lines, test valve |
| ESD-related damage or charge-related pick issues | Isolated nozzle, insulative tip, ungrounded feeder tape, low humidity | Verify ground path, switch to a dissipative face, add ionization, control humidity |
| Contamination on boards | Silicone, flux transfer, plating flakes | Change tip material, improve cleaning, inspect plating condition |

Behavior varies with the machine, nozzle design, feeder condition, humidity, and part lot. Validate each nozzle, part, and feeder combination under production conditions.

### Special Cases

#### 01005 and Smaller Micro-Components

- Bore sizes approach 0.1 mm, so even small flux or dust particles clog them. Filter the compressed air and vacuum lines at point of use.
- Pick-position tolerance inside the pocket is tight, so feeder accuracy and pocket tolerance matter as much as the nozzle.
- Release is adhesion-limited. Use low-pressure blow-off, ionization, and clean tips.
- Machine vision resolution and nozzle runout begin to compete with part dimensions, so inspect and replace nozzles frequently. [Inference] Practical process windows are narrow, so run capability studies before committing a product.

#### Tall, Heavy, or Top-Heavy Parts

- Put the vacuum over the center of mass, and use a larger face area or multiple holes.
- Reduce transport acceleration, and consider slower Z moves for heavy parts.
- Check that the nozzle reach fits through neighbors at the place location.

#### LEDs, Lenses, and Optical Parts

- Avoid contact with the optical surface. Use a ring or cup nozzle that touches the frame, or a soft tip designed for the package.
- Use non-marking, non-silicone materials if lens contamination is a risk.

#### Parts Without a Flat Top

- Use a pick-up cap, a polyimide pad that survives reflow, or a mechanical gripper. When a cap or pad must stay on the part through reflow, confirm that it tolerates the thermal profile and does not shift the part.

#### Fine-Pitch and Large BGAs

- Large nozzles with a sealed face or multiple holes avoid package flexing.
- Check coplanarity and warpage. Force-controlled placement limits damage.
- Vision alignment of balls or leads may use a different lighting or camera mode than chip parts.

### Worked Calculations

**1. Hold-force margin for a 0402 chip.**

Mass $m = 0.65\ \text{mg}$, bore $d = 0.30\ \text{mm}$, effective differential pressure 55 kPa, $a_z = 20\ \text{m/s}^2$, $a_{xy} = 30\ \text{m/s}^2$, $\mu = 0.3$, $SF = 2$.

$$A = \pi\left(\frac{0.30\times10^{-3}}{2}\right)^2 \approx 7.07\times10^{-8}\ \text{m}^2$$



$$F_v = 55\times10^{3}\times7.07\times10^{-8} \approx 3.9\ \text{mN}$$



$$F_{req} = 2\left[0.65\times10^{-6}(9.81+20) + \frac{0.65\times10^{-6}\times30}{0.3}\right] \approx 0.17\ \text{mN}$$

The hold force exceeds the requirement (including the safety factor) by about 23×. Holding is therefore not the limiting factor for chips of this size. Wrong pick position, adhesion at release, and tilt are the usual causes of failure. The margin is calculated from the bore area with an assumed effective differential pressure. Real margins are lower when leakage or surface roughness reduces the pressure at the face.

**2. Heavy part: 35 mm BGA.**

Mass 6 g, bore 10 mm, effective differential pressure 40 kPa, $a_z = a_{xy}$ reduced to 10 m/s², $\mu = 0.3$, $SF = 2$:

$$F_v \approx 40\times10^{3}\times7.85\times10^{-5} \approx 3.14\ \text{N}$$



$$F_{req} = 2\left[6\times10^{-3}(9.81+10) + \frac{6\times10^{-3}\times10}{0.3}\right] \approx 0.64\ \text{N}$$

The margin is about 4.9×. This is much tighter than for a chip, which is why heavy parts need large bores, reduced acceleration, and high-flow vacuum.

**3. Open-nozzle flow and choke check.**

For a 0.5 mm bore, $A = 1.96\times10^{-7}\ \text{m}^2$. With $C_d = 0.8$, $\gamma = 1.4$, $R = 287$, and $T_0 = 293.15\ \text{K}$, the choked mass flow is about $3.75\times10^{-5}\ \text{kg/s}$. Dividing by an air density of 1.204 kg/m³ gives about 1.87 L/min. At −50 kPa gauge, the pressure ratio is $(101.325-50)/101.325 \approx 0.507$, so flow is choked. At −30 kPa gauge, the ratio is about 0.70, so flow is not choked. Open flow scales with $d^2$, so a 6 mm bore passes about 270 L/min under the same conditions, which sizes the ejector or pump for large nozzles.

**4. Vacuum response time.**

Passage volume $V = 3\ \text{cm}^3 = 0.003\ \text{L}$ and effective pumping speed $S_{eff} = 0.5\ \text{L/s}$:

$$\tau = \frac{0.003}{0.5} = 6\ \text{ms},\qquad t_{90} = \tau\ln(10) \approx 13.8\ \text{ms}$$

Halving the dead volume halves both values and allows a shorter pick dwell. The values are illustrative and depend on the real generator and line.

**5. Weight versus adhesion scaling.**

Halving every linear dimension of a part reduces its mass by a factor of 8 ($L^3$), but only reduces a force that scales with $L$ by a factor of 2. The ratio of adhesion to weight therefore rises by 4× per halving. This is the reason for the shift from hold-limited to release-limited behavior as parts shrink.

### Example Code

The first script evaluates the hold-force margin for several packages, the open-nozzle choked flow, the pressure ratio, and the vacuum response time. The second classifies vacuum readings into pick states. Both use only the standard library. All input values are illustrative.

**Example**

```python
import math

G = 9.81
GAMMA = 1.4
R_AIR = 287.0
T0 = 293.15
P_ATM = 101_325.0
RHO_AIR = 1.204


def bore_area_m2(d_mm):
    return math.pi * (d_mm * 1e-3 / 2.0) ** 2


def hold_force_n(d_mm, dp_eff_kpa):
    return dp_eff_kpa * 1e3 * bore_area_m2(d_mm)


def required_force_n(mass_mg, a_z, a_xy, mu=0.3, sf=2.0):
    m = mass_mg * 1e-6
    return sf * (m * (G + a_z) + m * a_xy / mu)


def open_flow_lpm(d_mm, cd=0.8):
    k = math.sqrt(GAMMA / (R_AIR * T0)) * (2 / (GAMMA + 1)) ** ((GAMMA + 1) / (2 * (GAMMA - 1)))
    mdot = cd * bore_area_m2(d_mm) * P_ATM * k
    return mdot / RHO_AIR * 1000.0 * 60.0


def pressure_ratio(gauge_kpa):
    return (P_ATM + gauge_kpa * 1e3) / P_ATM


parts = [
    # name,            mass_mg, bore_mm, dp_eff_kpa, a_z, a_xy
    ("0201 chip",        0.15,   0.15,    55.0,     20.0, 30.0),
    ("0402 chip",        0.65,   0.30,    55.0,     20.0, 30.0),
    ("0603 chip",        2.0,    0.50,    55.0,     20.0, 30.0),
    ("1206 chip",       10.0,    1.00,    50.0,     20.0, 30.0),
    ("SOIC-8",          75.0,    3.00,    50.0,     15.0, 20.0),
    ("TQFP-100 14x14", 700.0,    6.00,    45.0,     10.0, 15.0),
    ("BGA 35x35",     6000.0,   10.00,    40.0,     10.0, 10.0),
]

print(f"{'part':<16}{'m [mg]':>8}{'d [mm]':>8}{'F_hold [mN]':>13}{'F_req [mN]':>12}{'margin':>9}")
for name, m, d, dp, az, axy in parts:
    fh = hold_force_n(d, dp) * 1e3
    fr = required_force_n(m, az, axy) * 1e3
    print(f"{name:<16}{m:>8.2f}{d:>8.2f}{fh:>13.3f}{fr:>12.3f}{fh / fr:>8.1f}x")

print("\nOpen-nozzle (no part) choked flow, Cd = 0.8")
for d in (0.15, 0.30, 0.50, 1.00, 3.00, 6.00):
    print(f"d = {d:>4.2f} mm -> {open_flow_lpm(d):>7.2f} L/min")

print("\nPressure ratio p_downstream/p_atm")
for g in (-30, -50, -70):
    r = pressure_ratio(g)
    print(f"{g:>4} kPa gauge -> {r:.3f} ({'choked' if r <= 0.528 else 'not choked'})")

v_l, s_lps = 0.003, 0.5
tau = v_l / s_lps
print(f"\ntau = {tau * 1e3:.1f} ms, t90 = {tau * math.log(10) * 1e3:.1f} ms")

print("\n--- vacuum state classifier ---")
OPEN_KPA, SEATED_KPA = -18.0, -72.0   # calibrated per nozzle, gauge kPa


def frac(r):
    return (r - OPEN_KPA) / (SEATED_KPA - OPEN_KPA)


def pre_pick(r):
    return "CLOGGED" if frac(r) > 0.5 else "OK"


def post_pick(r):
    f = frac(r)
    if f >= 0.85:
        return "PICK_OK"
    if f >= 0.40:
        return "PARTIAL_SEAL"
    return "MISSED_PICK"


for r in (-18.5, -41.0, -66.0):
    print(f"pre-pick  {r:>6.1f} kPa -> {pre_pick(r)}")
for r in (-70.0, -60.0, -40.0, -30.0, -20.0):
    print(f"post-pick {r:>6.1f} kPa -> frac={frac(r):.2f} {post_pick(r)}")
```

**Output**

```plaintext
part              m [mg]  d [mm]  F_hold [mN]  F_req [mN]   margin
0201 chip           0.15    0.15        0.972       0.039    25.0x
0402 chip           0.65    0.30        3.888       0.169    23.0x
0603 chip           2.00    0.50       10.799       0.519    20.8x
1206 chip          10.00    1.00       39.270       2.596    15.1x
SOIC-8             75.00    3.00      353.429      13.721    25.8x
TQFP-100 14x14    700.00    6.00     1272.345      97.734    13.0x
BGA 35x35        6000.00   10.00     3141.593     637.720     4.9x

Open-nozzle (no part) choked flow, Cd = 0.8
d = 0.15 mm ->    0.17 L/min
d = 0.30 mm ->    0.67 L/min
d = 0.50 mm ->    1.87 L/min
d = 1.00 mm ->    7.49 L/min
d = 3.00 mm ->   67.41 L/min
d = 6.00 mm ->  269.62 L/min

Pressure ratio p_downstream/p_atm
 -30 kPa gauge -> 0.704 (not choked)
 -50 kPa gauge -> 0.507 (choked)
 -70 kPa gauge -> 0.309 (choked)

tau = 6.0 ms, t90 = 13.8 ms

--- vacuum state classifier ---
pre-pick   -18.5 kPa -> OK
pre-pick   -41.0 kPa -> OK
pre-pick   -66.0 kPa -> CLOGGED
post-pick  -70.0 kPa -> frac=0.96 PICK_OK
post-pick  -60.0 kPa -> frac=0.78 PARTIAL_SEAL
post-pick  -40.0 kPa -> frac=0.41 PARTIAL_SEAL
post-pick  -30.0 kPa -> frac=0.22 MISSED_PICK
post-pick  -20.0 kPa -> frac=0.04 MISSED_PICK
```

The margins use the bore area as the effective area and an assumed effective differential pressure. They indicate trends between package sizes and are not a prediction of real machine behavior. The classifier's thresholds (0.85 and 0.40 of the open-to-seated span) are placeholders to be calibrated per nozzle and machine.

### Procurement and Specification Template

```yaml
smt_nozzle_spec:
  item: vacuum_pick_and_place_nozzle
  machine_platform: per_vendor_platform_and_head
  interface:
    shank_type: per_machine_drawing
    seal: o_ring_or_press_fit_per_machine
    identification: color_code_or_marking_per_library
  application:
    component_family: chip_0402_to_1206
    component_top_surface: flat_molded_or_ceramic
    min_top_dimension_mm: 0.5
  geometry:
    bore_diameter_mm: 0.30
    tip_face_od_mm: per_part_outline_minus_margin
    face_flatness_um_max: per_vendor_drawing
    face_perpendicularity_to_axis: per_vendor_drawing
    edge_radius: required
    surface_roughness_ra_um_max: per_application
  materials:
    tip: esd_grade_ceramic_or_dissipative_polymer
    body: stainless_steel_or_aluminum
    seals: fkm_or_nitrile
    prohibited: [silicone_in_wetting_sensitive_processes, flaking_plating]
  esd:
    tip_to_machine_ground_ohm: {min: 1.0e6, max: 1.0e9}
    test_method: documented_two_point_small_probe
    ground_path: shank_holder_spindle_head_continuity_required
  vision:
    face_color_and_finish: per_machine_vision_guide
    reflector_geometry: per_machine_drawing
  performance:
    vacuum_open_nozzle_range_kpa: calibrated_per_nozzle
    vacuum_seated_range_kpa: calibrated_per_nozzle
    runout_um_max: per_vendor_drawing
    expected_life_picks: per_supplier_data_and_process_trend
  cleanliness:
    cleaning: ultrasonic_and_dry_before_shipment
    packaging: individually_bagged_or_tubed
  documentation:
    certificate_of_conformance: required
    material_certificates: required
    resistance_test_report: required
    dimensional_inspection_report: required
```

Numerical values in this template are placeholders. Replace them with the machine vendor's drawings, the component maker's guidance, and the site's ESD and contamination requirements.

### Standards and Documentation

| Document | Subject | Relevance |
| --- | --- | --- |
| IPC-9850 | Surface mount placement equipment characterization | Placement accuracy and repeatability test methods that include nozzle effects |
| IPC-7351 | Generic requirements for surface mount design and land pattern | Land patterns and component outlines that set clearance and placement targets |
| IPC-A-610 | Acceptability of electronic assemblies | Placement acceptance criteria |
| EIA-481 and IEC 60286-3 | Taping of surface mount components for automated handling | Carrier tape and pocket dimensions that define pick conditions |
| ANSI/ESD S20.20 and IEC 61340-5-1 | ESD control programs | ESD requirements for tooling and handling |
| ANSI/ESD STM11.13 | Two-point resistance measurement | Method basis for tip-to-ground checks |
| Component maker data sheets and package drawings | Pick surface, mass, maximum force | Primary source for nozzle selection |
| Machine vendor documentation | Nozzle libraries, interfaces, vacuum parameters | Authoritative for compatibility |

Standard titles, editions, and limits change over time. Confirm against the current published versions.

**Key Points**

- The nozzle is a small vacuum end-effector that determines pick yield, placement accuracy, component integrity, and process cleanliness in SMT assembly.
- Hold force follows $F_v = \Delta P_{eff}A$. Transport acceleration, which the lateral inertia term $m\,a_{xy}/\mu$ amplifies, drives the requirement more than gravity does.
- For chip components the hold-force margin is large, so failures come from pick position, tilt, clogging, and adhesion at release. Heavy parts have much smaller margins and need larger bores, multi-hole or sealed faces, and reduced acceleration.
- Bore and face are sized to the part: a bore smaller than the smallest top dimension, a face inside the outline, and contact over the center of mass.
- Choose the nozzle family by top-surface geometry and part sensitivity: micro-chip, standard chip, IC, rubber cup, V-groove, ring or cup, gripper, or pick-up cap.
- Material choice trades wear life, sealing, ESD behavior, and contamination risk. Hard tips resist wear. Dissipative tips protect ESDS parts. Silicone tips can transfer siloxanes.
- Vacuum sensing provides pick verification and early warning of clogs and leaks, once calibrated per nozzle.
- Vision measures part position relative to the nozzle axis, so nozzle runout, face color, and tip width all affect accuracy.
- Maintenance by condition (cleaning, seal replacement, inspection, ESD resistance checks) keeps pick error trends low. Micro-component lines need the tightest regime.
- Process parameters and numerical ranges in this topic are illustrative starting points. Validate each nozzle, part, feeder, and machine combination.

**Conclusion**

A pick-and-place nozzle is a precision vacuum interface whose design touches fluid mechanics, tribology, electrostatics, optics, and process control. A well-chosen nozzle has a bore and face matched to the component, a hard or compliant tip suited to the part, a verified ESD path, a clean and flat face, and a calibrated vacuum signature that exposes problems early. Nozzle selection and maintenance are therefore process-engineering decisions rather than catalog picks. They are validated against pick yield, placement accuracy, component damage, and contamination data under production conditions.

**Related Topics**

- Electrostatic Discharge (ESD) Safe Tooling
- Vacuum Gripper and Nozzle Design for Micro-Components
- Cleanroom Classification and Particle Control
- Die Collets and Bare Die Pick-and-Place Tools
- Mechanical Grippers for Odd-Form and Through-Hole Components
- Vacuum Generators, Ejectors, and Pneumatic Circuit Design
- Machine Vision and Lighting for Component Alignment
- Feeder Design: Tape, Tray, and Tube Feeders
- Force-Controlled Placement Heads and Compliance
- Placement Accuracy Characterization and IPC-9850 Methods