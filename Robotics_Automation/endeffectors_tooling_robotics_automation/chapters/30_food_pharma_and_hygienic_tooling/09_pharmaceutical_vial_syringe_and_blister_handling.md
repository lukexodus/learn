## Pharmaceutical Vial, Syringe, and Blister Handling


### Scope and Context

This topic covers the end-effectors, container-contact tooling, and handling strategies used to move, orient, fill, close, inspect, and pack three pharmaceutical container families:

1. **Vials** are glass (or polymer) containers closed with an elastomeric stopper and an aluminum crimp cap, typically for injectables and lyophilized products.
2. **Syringes and cartridges** are prefillable barrels, usually glass or cyclic-olefin polymer, that are supplied sterile in nested trays.
3. **Blisters** are thermoformed or cold-formed cavity packs sealed with foil, mostly for oral solid-dose products.

Vials and syringes are usually handled in aseptic, particle-controlled environments. Blisters are usually handled in controlled but unclassified or lower-grade areas, where the main concerns are dust, moisture barrier, and seal integrity. The tooling problems differ accordingly: glass is hard, brittle, and unforgiving of scratches and impact, while blister foil is thin, easily creased, and easily pierced.

**Key Points**

- Handling must protect three things at once: the product, the container (glass, elastomer, foil), and the cleanroom's unidirectional airflow.
- Minimizing human interventions is a core requirement for sterile lines. Robots and servo-driven mechanisms inside isolators or restricted access barrier systems (RABS) replace manual handling.
- Container format standards (ISO 8362 for vials, ISO 11040 for syringes) define dimensions, but real lots vary within tolerance, so grippers need compliance.
- Gripping force is chosen from friction, mass, and acceleration, then limited by what the container surface can tolerate.
- Every tool that moves above or near open containers is part of the contamination-control strategy and must be qualified.

### Container Formats and Handling Implications

#### Vials

Vials follow ISO 8362-1 for tubular glass (nominal sizes designated with an "R" suffix, such as 2R, 6R, 10R, 20R, 50R, 100R). Nominal outer diameters range from about 16 mm (2R and 4R) through 22 mm, 24 mm, and 30 mm, up to roughly 40 mm and 47 mm for the largest sizes [verify exact dimensions and tolerances against the current edition of the standard]. Most are closed with 13 mm or 20 mm neck finishes.

| Attribute | Handling implication |
| --- | --- |
| Borosilicate (Type I) or molded glass | Brittle. Glass-to-glass contact scratches the surface and generates particles. |
| Bottom and shoulder geometry | Variable height and wall tolerance affect gripper positioning and stopper seating height. |
| Elastomeric stopper (bromobutyl or chlorobutyl, often fluoropolymer-coated) | Can be tacky, so feeders and insertion tools need smooth, hygienic, low-static surfaces. |
| Lyophilization stopper (slotted or legged) | Partially seated to allow vapor escape, then fully seated in the freeze dryer. The partial seat must be preserved during transfer. |
| Crimp cap (aluminum with plastic flip-off) | Crimping force and final geometry affect container closure integrity. |
| Low-volume and cryogenic vials | Light containers are easily tipped. Cold embrittlement of tooling materials must be assessed. |

#### Syringes and Cartridges

Prefillable glass syringe barrels are dimensioned under ISO 11040 (the 11040-4 part addresses glass barrels). Common volumes include 1 mL long, 2.25 mL, 3 mL, and 5 mL, plus polymer (COP/COC) variants. Cartridges (such as pen-injector and dental formats) are handled similarly in nests.

| Attribute | Handling implication |
| --- | --- |
| Flange | Supports the syringe in the nest and provides a gripping and indexing surface. |
| Staked needle with rigid or flexible needle shield | Needle-stick risk and shield-integrity requirements. Syringes are commonly filled from the open back end with the shield in place. |
| Luer-lock or Luer-slip tip with tip cap | Tip cap seating and orientation matter during denesting and placement. |
| Plunger stopper | Inserted after filling, either under vacuum or with a vented tube, to control the trapped air bubble. |
| Plunger rod | Installed after stoppering, often with orientation and thread-engagement checks. |
| Siliconized barrel | Silicone oil affects friction and can contaminate grippers and nests. Keep contact away from the lubricated glide path. |

Syringes are typically supplied as a **nest** (a tray that supports syringes by their flanges, usually tip-down) inside a **tub** sealed with a gas-permeable lid such as Tyvek, and an outer bag. This is the ready-to-use (RTU) presentation, commonly sterilized by ethylene oxide, gamma, or electron beam depending on the supplier and container [behavior varies by supplier].

#### Blisters

| Layer / format | Notes for handling |
| --- | --- |
| PVC, PVC/PVDC, PVC/PCTFE | Thermoformed cavity film. It deforms under squeeze force and can crack when cold. |
| Cold-form aluminum laminate ("Alu-Alu") | High barrier, but creasing or pinching creates pinholes. |
| Lidding foil (hard-temper aluminum with heat-seal lacquer and print) | Printed surface, so scratch-sensitive. A flat, sealed foil face is the usual vacuum-pick surface. |
| Flange and seal area | The seal web is where the pack tolerates contact. Cavities are not for gripping. |
| Perforations | Weak lines. Bending forces during handling can open them prematurely. |

### Regulatory and Cleanroom Framework (Indicative)

| Area | Reference | Relevance to tooling |
| --- | --- | --- |
| Sterile manufacturing (EU) | EU GMP Annex 1 | Contamination control strategy, Grade A critical zone, intervention control, closure of sterile containers |
| Aseptic processing (US) | FDA guidance on sterile drug products produced by aseptic processing, 21 CFR 211 | Expectations for equipment design and personnel intervention |
| Aseptic processing standard | ISO 13408 series | Aseptic processing of health care products, including isolators |
| Cleanroom classification | ISO 14644-1 | Airborne particle classes. Grade A is commonly associated with ISO 5. |
| Equipment suitability for cleanrooms | ISO 14644-14 | Assessment of equipment by airborne particle concentration |
| Vial standards | ISO 8362 series | Dimensions and tolerances of injection vials and closures |
| Syringe standards | ISO 11040 series | Prefillable syringe components and dimensions |
| Needle-based injection systems | ISO 11608 series | Autoinjector and pen-injector assembly requirements |
| Packaging materials GMP | ISO 15378 | Quality system for primary packaging materials |
| Particulate in injections | USP <788>, <790>, <1790> | Subvisible and visible particulates, visual inspection |
| Package integrity | USP <1207> | Container closure integrity testing principles |
| Equipment qualification | EU GMP Annex 15, GAMP 5 | IQ/OQ/PQ and validation lifecycle |
| Robot safety | ISO 10218-1/-2, ISO/TS 15066 | Industrial and collaborative robot safety |
| Serialization | US DSCSA, EU Falsified Medicines Directive framework | Unique identification of secondary packs (and in some regimes, units) |

Verify current editions and jurisdictional applicability before relying on any of these for a project. For Grade A, EU Annex 1 gives guidance values for unidirectional airflow velocity (commonly cited as 0.36 to 0.54 m/s at the working position) and requires the airflow to be demonstrated through visualization studies. The classification limits for airborne particles at Grade A (for example 3,520 particles per m³ at ≥0.5 µm) are stated in the Annex. Confirm the current values there.

### Aseptic Fill-Finish Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 290" width="900" height="290" font-family="Arial, sans-serif" font-size="12">
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold">Aseptic Vial and Syringe Fill-Finish Flow (svg_diagram)</text>
<rect x="305" y="52" width="435" height="128" fill="#e8f5e9" stroke="#2e7d4f" stroke-width="2" stroke-dasharray="8 5" />
<rect x="25" y="70" width="125" height="90" fill="#eef2f7" stroke="#34495e" stroke-width="2" />
<text x="87" y="100" text-anchor="middle" font-weight="bold">1. Infeed</text>
<text x="87" y="120" text-anchor="middle">Tub, nest, or</text>
<text x="87" y="138" text-anchor="middle">bulk containers</text>
<rect x="170" y="70" width="125" height="90" fill="#eef2f7" stroke="#34495e" stroke-width="2" />
<text x="232" y="100" text-anchor="middle" font-weight="bold">2. Transfer</text>
<text x="232" y="120" text-anchor="middle">Decon, RTP/DPTE,</text>
<text x="232" y="138" text-anchor="middle">e-beam, VHP</text>
<rect x="315" y="70" width="125" height="90" fill="#fdf2d9" stroke="#b7791f" stroke-width="2" />
<text x="377" y="100" text-anchor="middle" font-weight="bold">3. De-nest</text>
<text x="377" y="120" text-anchor="middle">Lift, orient,</text>
<text x="377" y="138" text-anchor="middle">index containers</text>
<rect x="460" y="70" width="125" height="90" fill="#fdf2d9" stroke="#b7791f" stroke-width="2" />
<text x="522" y="100" text-anchor="middle" font-weight="bold">4. Fill</text>
<text x="522" y="120" text-anchor="middle">Pump, nozzle,</text>
<text x="522" y="138" text-anchor="middle">fill-weight check</text>
<rect x="605" y="70" width="125" height="90" fill="#fdf2d9" stroke="#b7791f" stroke-width="2" />
<text x="667" y="100" text-anchor="middle" font-weight="bold">5. Stopper</text>
<text x="667" y="120" text-anchor="middle">Vacuum or vented</text>
<text x="667" y="138" text-anchor="middle">tube insertion</text>
<rect x="750" y="70" width="125" height="90" fill="#eef2f7" stroke="#34495e" stroke-width="2" />
<text x="812" y="100" text-anchor="middle" font-weight="bold">6. Close and pack</text>
<text x="812" y="120" text-anchor="middle">Crimp, inspect,</text>
<text x="812" y="138" text-anchor="middle">label, case</text>
<line x1="150" y1="115" x2="168" y2="115" stroke="#34495e" stroke-width="2" marker-end="url(#arr)" />
<line x1="295" y1="115" x2="313" y2="115" stroke="#34495e" stroke-width="2" marker-end="url(#arr)" />
<line x1="440" y1="115" x2="458" y2="115" stroke="#34495e" stroke-width="2" marker-end="url(#arr)" />
<line x1="585" y1="115" x2="603" y2="115" stroke="#34495e" stroke-width="2" marker-end="url(#arr)" />
<line x1="730" y1="115" x2="748" y2="115" stroke="#34495e" stroke-width="2" marker-end="url(#arr)" />
<text x="522" y="200" text-anchor="middle" font-weight="bold" fill="#2e7d4f">Grade A critical zone (isolator or RABS)</text>
<text x="450" y="235" text-anchor="middle" font-size="12">Robot or servo EOAT: soft-contact fingers, vent-free covers, filtered exhaust, VHP-compatible materials</text>
<text x="450" y="255" text-anchor="middle" font-size="12">Stoppered containers remain protected by Grade A air until crimping is complete (per Annex 1 guidance)</text>
</svg>

### Vial Handling

#### Infeed and De-nesting

Vials arrive either in **nested trays** (RTU) or as **bulk** containers that are washed, depyrogenated in a tunnel, and fed onto a conveyor.

- **Nested vials:** After tub opening or transfer into the isolator, a de-nesting tool lifts a row or full layer. Options include multi-finger grippers, inflatable-bladder grippers, and neck-clamp heads, depending on the vial geometry and nest design.
- **Bulk vials:** Starwheels, guide rails, and screw conveyors move vials in single file. Contact is sliding, so wear-resistant, low-friction polymers (such as UHMW-PE or PEEK) are common, with the intent of limiting particle generation.
- **Presence and orientation:** Optical sensors or cameras confirm vial presence and cap-less neck condition before filling. A "no vial, no fill" interlock prevents dosing into an empty position.

#### Gripper Strategies for Vials

| Gripper | Contact | Strengths | Limitations |
| --- | --- | --- | --- |
| Servo-electric parallel fingers with silicone pads | Body or neck | Programmable force and stroke, no exhaust air in the zone | Needs force limiting and pad cleanability |
| Neck-clamp heads | Under the neck ring or bead | Frees the vial body, gentle on printed or coated surfaces | Dependent on neck geometry and tolerance |
| Inflatable-bladder heads | Inside or around the body | Conforming, gentle | Bladder wear and cleaning validation burden |
| Vacuum on top surface (for sealed or capped packs) | Cap or stopper top | Fast | Not appropriate for open vials, and the exhaust is a contamination consideration |
| Starwheel with timed release | Body | Simple, high speed | Sliding contact generates particles if not tuned |

#### Filling

Dosing technologies include rotary piston pumps, peristaltic pumps (often single-use for biologics), and time-pressure systems. Tooling concerns for the handling system include:

- **Nozzle position:** Fill needles or nozzles descend into the vial. Vial tolerances and tilting affect clearance, so alignment is typically verified during setup.
- **Fill-weight control:** In-process weighing is performed on all containers or on a statistical sample. A robot or servo mechanism may pull samples for checking and return or reject them.
- **Drip control:** Suck-back and anti-drip designs prevent contamination of the vial neck, which affects stopper seating and seal quality.

#### Stoppering

Stoppers are supplied RTU (pre-sterilized, in bags with transfer ports) or as ready-to-sterilize (RTS) components. Stoppering tools commonly include:

- **Stopper feeder:** Vibratory bowls or hopper-and-track systems. Static and tackiness can cause jams, so ionization and surface treatments are used [behavior varies with stopper coating and humidity].
- **Placement tool:** A pick-up tube or plunger places the stopper on the vial neck. For lyophilized products, the stopper is placed in the partially seated (vented) position.
- **Seating tool:** A ram or pressing plate seats the stopper fully for liquid products. For lyophilized products, final seating occurs inside the freeze dryer by shelf closure.
- **Verification:** Stopper presence and height are checked by camera or sensor. A missing stopper blocks capping through an interlock ("no stopper, no cap").

#### Lyophilizer Loading and Unloading

Partially stoppered vials are moved onto freeze-dryer shelves. Approaches include trays (loaded manually or by an automatic loading system) and "trayless" push-in rows or layers. Key handling issues:

- **Vial tilt and toppling** during transfer, which can dislodge partial stoppers and expose product.
- **Row-pushing alignment** between the conveyor and the shelf, since shelf-edge gaps and shelf level matter.
- **Dust and glass fragments** near the freeze-dryer door, which needs a dedicated airflow strategy.
- **Cleaning and material choice** for any tray or pusher that enters a freeze-dryer under temperature cycling.

#### Capping and Crimping

Crimping seals the stopper under the aluminum cap. Annex 1 describes capping as either an aseptic process or a clean process outside the aseptic core, provided stoppered vials remain protected by Grade A air until the cap is crimped [confirm exact wording in the current text].

- **Crimp head:** Mechanical or servo-driven, forming the aluminum skirt around the glass bead.
- **Particle control:** Crimping generates aluminum particles, so extraction near the head is typical.
- **Crimp quality monitoring:** Force or position monitoring and visual checks detect loose, tilted, or missing caps.

#### Inspection, Weighing, and Container Closure Integrity

- **Automated visual inspection (AVI):** Vials are handled by spin-and-brake or rotary systems to detect particles, cracks, fill-level errors, and cosmetic defects. Gentle handling is essential because the inspection itself can create or release particles.
- **Container closure integrity testing (CCIT):** Deterministic methods such as vacuum decay, high-voltage leak detection (HVLD), helium leak, and headspace analysis are chosen according to the product (liquid or lyophilized) and detection limits [method suitability varies by container and product].
- **Reject handling:** Defective containers are diverted through a controlled rejection chute or tray, not mixed with accepted units.

### Syringe and Cartridge Handling

#### Tub, Nest, and Transfer

RTU syringe lines remove the tub's outer bag, decontaminate the tub surface (VHP, e-beam, or another validated process), and move it into the Grade A zone. Inside, the tub lid is peeled and the nest is lifted out (**de-tubbing**). Depending on the design, the nest sits on a tooling carrier or conveyor.

#### Fill and Stopper

Syringes are typically filled from the back end with the needle shield in place. Because a syringe is a closed system after plunger insertion, handling must also manage trapped air.

- **Vacuum stoppering:** The syringe (or the whole nest) is placed in a chamber under reduced pressure. The plunger stopper is inserted, and the chamber is vented to atmosphere, which compresses any residual bubble.
- **Vented-tube stoppering:** A tube vents the air as the stopper is inserted, which avoids a vacuum chamber but needs precise control.

**Bubble volume under vacuum stoppering:** With an ideal-gas, isothermal approximation, the residual bubble volume at atmospheric pressure is:

$$V_{atm} = V_{vac} \cdot \frac{p_{vac}}{p_{atm}}$$

Where $V_{vac}$ is the bubble volume at the vacuum level during insertion, $p_{vac}$ is the absolute chamber pressure at insertion, and $p_{atm}$ is atmospheric pressure. This neglects liquid compressibility and dissolved-gas exchange, so measured bubble sizes can differ.

#### Gripping and Handling Syringes

| Handling step | Typical tooling | Notes |
| --- | --- | --- |
| Nest lift | Multi-pin or multi-finger plate | Lifts a nest of syringes by the nest tray, not the barrels |
| Syringe pick | Soft-contact fingers or flange grippers | Contact at the flange or barrel shoulder avoids the siliconized glide path |
| Needle shield handling | Gripper with shield-presence sensing | Verifies shield seating and prevents needle exposure |
| Plunger rod insertion | Screw-in or push-in tool with torque and force monitoring | Checks thread engagement and rod orientation |
| Labeling and backstop | Rotary label applicator, backstop applicator | Labels are applied after filling, and handling avoids contacting wet labels |
| Autoinjector or pen assembly | Multi-station assembly cell with pick-and-place | Assembly requirements fall under device standards such as ISO 11608 |

#### Needle Safety

For staked-needle syringes, tooling must protect operators during maintenance and rejection handling. Needle-shield presence detection, rejection tubes that shroud needles, and closed sharps containers are typical.

### Blister Handling

#### Blister Line Flow

```mermaid
flowchart LR
    A["Film unwind (formable web)"] --> B["Cavity forming (heat and pressure, or cold-form)"]
    B --> C["Product feed (tablet, capsule)"]
    C --> D["In-line vision (cavity fill check)"]
    D --> E["Lidding foil seal"]
    E --> F["Emboss lot and expiry, perforate"]
    F --> G["Punch blister cards"]
    G --> H["Reject gate"]
    H --> I["Robot or pusher transfer"]
    I --> J["Cartoning (leaflet and carton)"]
    J --> K["Case packing and serialization"]
```

#### Product Feeding and Cavity Filling

- **Brush-box and rotary feeders:** Tablets or capsules flow over the moving web, and brushes seat them in cavities. Tablet friability and static influence fill reliability.
- **Vision-guided pick-and-place:** For multi-product or clinical packs, a camera locates and identifies each tablet, and a vacuum-nozzle array places it into a specific cavity.
- **Dust control:** Extraction at feeding points reduces airborne API dust. This is a worker-safety and cross-contamination issue, particularly for potent compounds.
- **Cavity verification:** Cameras detect empty, broken, or incorrect tablets before sealing, and the reject system removes failing cards.

#### Blister Card Pick-and-Place

After punching, blister cards move on conveyors or into stacks. Delta or SCARA robots then place cards into cartons, and pusher-bucket systems insert stacks.

| Challenge | Tooling response |
| --- | --- |
| Cavity crushing or puncture | Do not squeeze cavities. Grip or suction only on flat foil or flange areas. |
| Foil scratching or print damage | Soft pads or foam, with low surface pressure |
| Pinholes in cold-form laminate | Avoid sharp bends, folding, or pinching during stacking and transfer |
| Seal opening at perforations | Limit bending moments. Hold cards flat during acceleration. |
| Dust or tablet fragments in vacuum line | Add filters and traps. Clean on a schedule. |
| Mixed formats | Format-specific cup plates or adaptive suction pads with zoned vacuum |

#### Blister Integrity Verification

Checks commonly include vacuum or dye-ingress leak tests, visual seal inspection, and seal-strength checks according to the validated method [method choice is product- and pack-specific]. Handling tooling must not compromise tested packs. Test samples are removed through controlled paths and recorded for batch documentation.

### EOAT Design for Pharmaceutical Cleanrooms

#### Design Principles

- **Airflow compatibility:** Grade A zones rely on unidirectional flow. EOAT and robot geometry should avoid creating turbulence over open containers. Airflow visualization (smoke studies) is used to demonstrate this under static and dynamic conditions.
- **Motion strategy:** Place moving mechanisms (motors, belts, cables) downstream of open product where possible, or beneath the work plane. Keep fast, long-stroke motion away from open containers.
- **Surface design:** Smooth, crevice-free surfaces, radiused corners, sealed fasteners, and drainable geometry that tolerates repeated decontamination.
- **Material compatibility:** Choose materials that resist the cleaning agents and decontamination method (VHP, peracetic acid, alcohol, steam) without shedding or leaching.
- **Particle generation:** Prefer rolling or non-contact motion over sliding. Select low-wear materials, and keep lubricated parts enclosed or use cleanroom-rated lubricants.
- **Compressed air and vacuum:** Filter exhaust from pneumatic devices and ejectors, or use servo-electric tooling that does not exhaust into the critical zone. Vacuum lines carry in-line filters.

#### Material Selection

| Material | Typical use | Notes |
| --- | --- | --- |
| 316L stainless steel (often electropolished) | Frames, nozzles, product-contact parts | Standard for cleanability and corrosion resistance |
| PEEK, PPSU, PTFE, UHMW-PE | Guides, fingers, wear plates | Low particle generation and chemical resistance, though behavior depends on grade |
| Silicone (platinum-cured) | Gripper pads, bladders, seals | Soft contact. Compatibility with VHP and with silicone-sensitive products should be assessed. |
| EPDM, FKM | Gaskets and seals | Chemical and temperature compatibility varies by compound |
| Anodized aluminum | Structure outside the critical zone | Confirm compatibility with cleaning agents [Inference: coating damage can become a particle source] |
| Glass-contact polymers | Pads touching glass | Documentation for compliance with the relevant material regimes is required |

#### Robots and Cleanroom Suitability

Robots for isolators and Grade A zones commonly feature smooth, sealed enclosures, VHP-resistant covers or surfaces, internal vacuum or positive-pressure sealing, and cable routing designed to limit particle shedding. Cleanroom suitability can be assessed by airborne particle testing (for example with the approach in ISO 14644-14), and some manufacturers publish suitability ratings [the rating scheme and results vary by vendor].

### Gripper, Vacuum, and Throughput Calculations

#### Friction Clamp Force

For a gripper holding a container by friction between opposing pads:

$$F_n = \frac{S \cdot m \,(g + a)}{n \cdot \mu}$$

Where $F_n$ is the normal force per contact, $S$ is the safety factor, $m$ is the container mass (including contents), $g = 9.81\ \text{m/s}^2$, $a$ is peak acceleration, $n$ is the number of friction contacts, and $\mu$ is the friction coefficient. The mean contact pressure on a pad of area $A_{pad}$ is:

$$p = \frac{F_n}{A_{pad}}$$

Compare $p$ against what the container surface can tolerate. For glass, contact pressure is rarely the sole concern. Point loads, edge contact, and impact are the usual cause of breakage and scratches [limits depend on glass type, wall thickness, and surface condition, and are established by testing].

#### Vacuum Pick of Flat Packs

The ideal holding force of one vacuum cup is:

$$F_h = \Delta p \cdot \frac{\pi d^2}{4}$$

Where $\Delta p$ is the pressure differential (Pa) and $d$ is the effective cup diameter (m). Real capacity is lower because of leakage, cup deformation, and line losses. The required holding force for a lift is $S \cdot m (g + a)$.

#### Throughput

$$R = \frac{60 \cdot n_{pick}}{t_{cycle}}$$

Where $R$ is containers per minute, $n_{pick}$ is containers handled per cycle, and $t_{cycle}$ is cycle time in seconds.

**Example**

```python
import math

G = 9.81  # m/s^2

def clamp_force(m_kg, a_ms2, safety, mu, n_contacts=2):
    """Normal force per friction contact."""
    return safety * m_kg * (G + a_ms2) / (mu * n_contacts)

def vacuum_capacity(delta_p_pa, diameter_m):
    """Ideal holding force of one vacuum cup."""
    return delta_p_pa * math.pi * (diameter_m / 2) ** 2

def bubble_at_atm(v_vac_ul, p_vac_mbar, p_atm_mbar=1013.25):
    """Isothermal ideal-gas bubble volume after venting to atmosphere."""
    return v_vac_ul * p_vac_mbar / p_atm_mbar

# Case 1: 10R vial filled with 10 mL, soft silicone pads on the body
m_vial = 0.021       # kg (assumed filled mass)
fn = clamp_force(m_vial, a_ms2=6.0, safety=3.0, mu=0.5)
pad_area = 0.008 * 0.010  # m^2 (8 mm x 10 mm pad)
pressure_kpa = fn / pad_area / 1000
print(f"Clamp normal force per pad: {fn:.2f} N")
print(f"Mean pad contact pressure: {pressure_kpa:.2f} kPa")

# Case 2: blister card lifted by foil-side vacuum cups on a delta robot
m_card = 0.025       # kg
accel = 15.0         # m/s^2
required = 2.5 * m_card * (G + accel)
ideal = vacuum_capacity(40_000, 0.020)   # -40 kPa, 20 mm cup
derated = ideal * 0.5                     # 50% allowance for leakage
cups = max(2, math.ceil(required / derated))
print(f"Blister required holding force: {required:.2f} N")
print(f"Ideal cup capacity: {ideal:.2f} N")
print(f"Derated cup capacity (50%): {derated:.2f} N")
print(f"Cups used (min 2 for stability): {cups}")

# Case 3: syringe de-nesting head, one row of 10 per 2.0 s cycle
rate = 60 * 10 / 2.0
nest_time = 100 / 10 * 2.0
print(f"Head throughput: {rate:.0f} syringes/min")
print(f"Time to empty one 100-syringe nest: {nest_time:.1f} s")

# Case 4: residual bubble after vacuum stoppering
bubble = bubble_at_atm(v_vac_ul=25.0, p_vac_mbar=50.0)
print(f"Residual bubble at atmospheric pressure: {bubble:.2f} uL")
```

**Output**



```
Clamp normal force per pad: 1.00 N
Mean pad contact pressure: 12.45 kPa
Blister required holding force: 1.55 N
Ideal cup capacity: 12.57 N
Derated cup capacity (50%): 6.28 N
Cups used (min 2 for stability): 2
Head throughput: 300 syringes/min
Time to empty one 100-syringe nest: 20.0 s
Residual bubble at atmospheric pressure: 1.23 uL
```

These are first-pass estimates built on assumed values for mass, friction coefficient, and derating. Actual performance depends on the container surface (dry, wet, or siliconized), humidity, vacuum losses, and tolerances, so confirm with trials on the real containers.

### Controls, Vision, and Interlocks

- **Vision inspection:** Cameras verify container presence, orientation, cap and stopper presence, fill level, label content, and print quality. Results trigger reject gates.
- **Interlock logic:** Typical interlocks include no container, no fill; no stopper, no cap; and no syringe, no plunger. Their purpose is to prevent dosing or closing of invalid units.
- **Recipe management:** A product recipe sets gripper stroke and force, vacuum level, nest pitch, fill volume, stopper insertion depth, and crimp parameters.
- **Data integrity:** Process data, alarms, and audit trails are recorded under electronic-record requirements, such as 21 CFR Part 11 and EU Annex 11.
- **Condition monitoring:** Vacuum-level trending, gripper force and position profiles, and servo load can signal wear before a failure produces defects. IO-Link or fieldbus diagnostics commonly provide the data.
- **Safety:** Robot cells follow ISO 10218. Sharp tooling (needles, shields) and pinch points must be addressed even in collaborative applications under ISO/TS 15066.

### Tool Selection Logic

```mermaid
flowchart TD
    A["Container type?"] --> B{"Sterile or aseptic zone?"}
    B -->|Yes| C{"Vial, syringe, or cartridge?"}
    B -->|No| D["Blister or oral solid dose"]
    C -->|Vial| E["Neck-clamp or soft-finger servo gripper; starwheel for bulk"]
    C -->|Syringe or cartridge| F["Nest-plate lift; flange or barrel soft-contact gripper"]
    D --> G{"Pick surface?"}
    G -->|Flat foil| H["Vacuum cups with filters and zone control"]
    G -->|Stack or carton insertion| I["Pusher bucket or finger set"]
    E --> J{"Open container exposed?"}
    F --> J
    J -->|Yes| K["No vacuum exhaust in zone; servo-electric; smoke-study validated path"]
    J -->|No| L["Filtered exhaust acceptable; follow cleaning-validation plan"]
```

### Validation and Qualification

- **User requirements specification (URS):** States container formats, throughput, grade of the environment, materials, cleaning and decontamination method, and acceptance criteria.
- **Risk assessment (FMEA or similar):** Evaluates breakage, particle generation, mix-ups, mis-stoppering, and loss of Grade A protection.
- **Qualification (IQ/OQ/PQ):** Installation, operational, and performance qualification of the equipment and tooling. A GAMP 5-style approach is common for automated systems.
- **Airflow visualization:** Smoke studies under static and dynamic conditions show that unidirectional flow is maintained over critical operations, including robot motion.
- **Particle monitoring:** Viable and non-viable monitoring in the critical zone during operation, with alert and action limits.
- **Aseptic process simulation (media fill):** Growth medium replaces product and exercises interventions, setup, and changeover to challenge the aseptic process. Tooling interventions are included in the simulated scenarios.
- **Cleaning and decontamination validation:** Shows that cleaning and VHP (or other) cycles reach the required reduction on the actual tooling surfaces, including hard-to-reach features.
- **Container closure integrity:** Qualification of capping, crimping, and stoppering processes by suitable CCIT methods.
- **Change control:** Any change to a finger pad, nest plate, vacuum cup, or program parameter on a qualified line goes through change control, with revalidation as determined by risk.

### Failure Modes and Mitigations

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Glass breakage or chipping | Excess grip force, impact, misaligned nest, glass-to-glass contact | Force-limited servo grippers, compliant pads, tuned acceleration, crash detection |
| Particle generation near open containers | Sliding contact, worn pads, unfiltered exhaust, shedding materials | Low-wear materials, filtered or electric actuation, reduced sliding, smoke-study validation |
| Vial tipping or toppling | Narrow base, vibration, too-high acceleration, poor guide design | Guide rails, lower acceleration, lowered pick height, container-specific format parts |
| Stopper jam or mis-seat | Tacky stoppers, static, misaligned insertion tube, vial height variance | Ionization, feeder tuning, height compensation, presence and height sensing |
| Trapped air or large bubble in syringe | Vent tube blockage, vacuum level error, wrong insertion depth | Monitor vacuum, verify stopper depth, in-process bubble checks |
| Needle shield dislodged | Excess gripping force on shield, impact during nest handling | Contact only at barrel or flange, shield-presence sensing |
| Loose or missing cap | Crimp head wear, wrong cap height, stopper not seated | Crimp force or position monitoring, closure integrity testing, interlock on stopper presence |
| Blister cavity crushed or foil pierced | Gripping or suction on cavity, sharp pad edges | Contact only on flat foil or flange, soft pads, zoned vacuum |
| Blister pinholes (Alu-Alu) | Folding or creasing during stacking or transfer | Flat-stack control, bending-radius limits, leak testing |
| Cross-contamination or mix-up | Wrong format part, incomplete line clearance | Coded format parts, line-clearance checks, vision verification of labels and print |
| Contaminated tooling after intervention | Improper decontamination, glove contact | Defined intervention procedures, re-decontamination, glove integrity testing |

### Format Changeover

Changeovers between container sizes (for example 2R to 10R vials, or 1 mL to 2.25 mL syringes) are a significant fraction of line downtime. Practices include:

- **Tool-free or glove-compatible change parts:** Quick-release clamps and locating pins that can be operated through isolator gloves.
- **Coded identification:** Color or RFID coding and recipe verification to prevent wrong parts being installed.
- **Servo-driven adjustment:** Guides, nest plates, and fill positions move to recipe positions without manual measurement.
- **Line clearance:** Removal of all previous containers, stoppers, caps, labels, and documentation before start-up, followed by first-unit checks.
- **Decontamination after changeover:** Any new part entering the critical zone is cleaned and decontaminated by a validated route before use.

### Emerging Trends

- **Closed-system and gloveless filling:** Fully automated isolators and RABS designs that reduce or eliminate manual interventions, relying on robots for setup tasks such as stopper-bag handling and sampling.
- **Single-use fluid paths and contact parts:** Pre-sterilized components reduce cleaning validation, at the cost of consumables and waste [Inference: the net benefit depends on batch size and cleaning burden].
- **Small-batch and personalized medicine:** Flexible fill-finish for cell and gene therapies uses cryogenic vials and low-volume containers, which require grippers and materials suitable for very low temperatures and for tiny, light vessels.
- **Pharmacy and IV compounding automation:** Robots handle vials and syringes during automated preparation of patient-specific doses, with needle-handling and weighing verification.
- **Machine vision and AI-assisted inspection:** Improved defect detection in visual inspection and in tablet recognition for blister packing, subject to validation of the algorithms.
- **Digital twins and virtual commissioning:** Simulation of pick patterns, nest handling, and clearances before hardware installation [Inference: benefits depend on model fidelity].

**Conclusion**

Handling pharmaceutical vials, syringes, and blisters requires tooling that serves three goals at once: preserve the product and sterility, protect the container, and keep contamination controls intact. Vials and syringes demand gentle, low-particle, decontamination-compatible grippers working within unidirectional airflow, with careful control of stoppering, trapped air, and closure integrity. Blisters demand foil-side, filtered vacuum or pusher-based handling that avoids cavity damage, pinholes, and print damage. Across all three, gripper sizing from mass, acceleration, and friction gives a starting point, but validated performance comes from trials, smoke studies, cleaning and decontamination validation, media fills, and container closure integrity testing. Specific values, limits, and behaviors in this reference are typical and vary with the container, product, equipment, and governing regulation.

**Related Topics**

- Isolator and RABS design for robotic fill-finish
- VHP decontamination cycles and material compatibility
- Servo-electric versus pneumatic grippers in Grade A zones
- Stopper feeding, handling, and seating mechanics
- Lyophilizer automatic loading and unloading systems
- Container closure integrity testing methods and detection limits
- Automated visual inspection and handling for injectables
- Prefilled syringe assembly and autoinjector automation
- Blister packaging machine tooling and format changeover
- Delta robot pick-and-place for pharmaceutical secondary packaging
- Aseptic process simulation (media fill) design
- Cleaning validation for end-effectors and format parts
- Serialization and aggregation for vial, syringe, and blister packs
- Cryogenic vial and cell-therapy container handling