## Label Application and Marking End-Effectors


### Scope and Positioning

Label application and marking end-effectors put identification, traceability, regulatory, or branding information onto parts, assemblies, packages, and pallets as part of a robotic or automated cell. They fall into two groups:

- **Label application (additive marking):** a pre-printed or print-on-demand adhesive label, tag, or film is picked up, positioned, and pressed onto a surface. Typical content includes serial numbers, barcodes, 2D matrix codes, regulatory marks, warning labels, and shipping labels.
- **Direct marking (in-place marking):** information is written directly into or onto the surface using inkjet, laser, dot-peen, scribing, or electrochemical methods. The tool is a marking head carried by the robot, or a fixed head with the robot presenting the part.

Typical applications include automotive components (VIN and part traceability), electronics and battery packs (cell and module traceability), medical devices (unique device identification), appliances, packaging and logistics (pallet and carton labels), and aerospace parts (permanent part marking).

The end-effector must solve five problems:

1. **Provide** the correct content for the correct part (data integrity and variant handling).
2. **Present** the label or marking head to the surface at the required position, orientation, and distance.
3. **Apply** with controlled pressure, speed, and contact to avoid bubbles, wrinkles, and misalignment, or deliver the marking energy with the correct standoff.
4. **Verify** the result (label presence, position, readability, grade).
5. **Record** the marking event against the part identity for traceability.

Numeric values (pressures, speeds, standoffs, dwell times, dot pitches) are indicative, typical-range figures. Validate them against the label and adhesive supplier data, the marking equipment manufacturer's specifications, and application trials. Behaviour varies with surface energy, texture, temperature, and cleanliness.

**Key Points**

- Label application is governed by adhesive wet-out: the label must contact the surface under controlled pressure, with air displaced progressively from one edge or the center outward.
- Common applicator architectures are tamp, blow-on (air blast), wipe-on (roll-on), wrap-around, and robot-mounted print-and-apply or pre-printed label placement heads.
- Direct marking tools (laser, inkjet, dot-peen) depend on standoff distance, surface quality, and part fixturing, not on adhesive behaviour.
- Verification of barcode and 2D code quality (ISO/IEC 15415, ISO/IEC 15416, and the AIM DPM guideline for direct part marks) and label position is standard practice in traceability-critical applications.
- Data integrity (right content on the right part) is as important as mechanical placement. A perfectly applied wrong label is a quality escape.

---

### Label Fundamentals

#### Label Construction

A pressure-sensitive label is a laminate:

| Layer | Function | Notes |
| --- | --- | --- |
| Face stock | Carries print, defines durability | Paper, polyester (PET), polypropylene (PP), polyimide, vinyl, metallized films |
| Topcoat or overlaminate | Print receptivity, abrasion and chemical resistance | Matches printing method (thermal transfer, inkjet, laser) |
| Adhesive | Bonds label to substrate | Permanent, removable, repositionable, high-tack, freezer grade, high-temperature grade |
| Liner (release backing) | Carries labels and releases them at the dispense edge | Silicone-coated paper or film |

#### Adhesive and Surface Considerations

- **Surface energy:** Low-energy plastics (PE, PP, PTFE) are difficult to bond to and need specific adhesives or surface treatment (flame, corona, plasma). Metals, glass, and many painted surfaces are easier.
- **Texture and curvature:** Rough, textured, or compound-curved surfaces need conformable face stocks and higher contact pressure or wipe-on application.
- **Contamination:** Oils, mold release agents, and dust reduce adhesion. Cleaning or wiping stations may be needed.
- **Temperature:** Application temperature range is adhesive-specific. Cold or hot parts can prevent wet-out [Unverified: limits depend on adhesive grade].
- **Dwell and cure:** Adhesives reach most of their final strength after hours to days. The tool provides initial tack only, so downstream handling must respect that.
- **Out-gassing:** Plastics can release plasticizers or gases, causing bubbles or lift later.

#### Label Formats

- **Roll labels:** Most common for automated applicators, supplied on a core and unwound through the applicator.
- **Fanfold or sheet labels:** Used with sheet-fed or specific printers.
- **Wrap-around and tamper-evident labels:** Used on cylinders and closures.
- **RFID inlay labels:** Embedded tag in the laminate. Placement position and metal proximity matter for read performance [Unverified: depends on tag design and substrate].
- **Printable-in-place blanks:** Used with print-and-apply for variable content.

---

### Applicator Families

#### 1. Tamp Applicator

A cylinder or servo axis moves a vacuum pad carrying the label to the surface, presses it on, and retracts.

- **Operation:** Label is dispensed onto the pad (vacuum holds the label with the adhesive side facing out), the pad advances, presses the label onto the surface, and the vacuum is released as the pad retracts.
- **Pros:** Positive pressure and good positional control, suitable for flat or gently curved surfaces and for moving parts.
- **Cons:** Needs a defined approach direction, contact can trap air under the label, and the pad needs maintenance.
- **Variants:** Soft foam pads, pads with air-assist, and tilt compliance to match the surface.

#### 2. Blow-On (Air-Blast) Applicator

The label is held at the dispense edge and released with a burst of air so it travels a short distance to the surface (typically a few millimetres) and lands without a pad touching it.

- **Pros:** No contact, fast, gentle on delicate surfaces, tolerates some positional variation.
- **Cons:** Less positional accuracy, requires a downstream wipe or roller to complete adhesion, and is sensitive to label size and stiffness.

#### 3. Wipe-On (Roll-On) Applicator

The label is dispensed as the part or the applicator moves, and a roller or brush presses the label progressively onto the surface.

- **Pros:** Progressive pressing from one edge pushes air out, giving good bubble-free results, with continuous application on moving conveyors or robot paths.
- **Cons:** Needs relative motion and a defined contact path, and is sensitive to alignment of motion direction.

#### 4. Wrap-Around Applicator

A series of rollers or belts presses the label around a cylindrical or curved body as it rotates.

- **Pros:** Suitable for bottles, tubes, and cylindrical parts.
- **Cons:** Needs a rotating fixture or station, and tight control of overlap and registration.

#### 5. Robot-Mounted Print-and-Apply or Label Placement Head

The end-effector integrates a label feed, optional thermal-transfer print engine, vacuum pad, and sometimes a pressure roller, and is carried by a robot to apply labels to arbitrarily oriented surfaces.

- **Pros:** High flexibility (multiple faces, multiple orientations, variable position), good for large items and mixed-model lines.
- **Cons:** Mass, dress pack (air, power, data), and cycle time (print and dispense plus robot motion).

#### 6. Corner Wrap and Multi-Face Application

Used for labels that wrap an edge or cover two faces, such as shipping labels on cartons or pallet labels. The head presses one face, then a second motion or tool presses the second face.

#### Comparison of Applicator Families

| Family | Contact | Best for | Positional accuracy | Complexity | Key risk |
| --- | --- | --- | --- | --- | --- |
| Tamp | Pad pressure | Flat or gently curved parts | High | Medium | Trapped air, pad wear |
| Blow-on | Non-contact (airborne) | Delicate or irregular surfaces | Medium | Low-medium | Drift, incomplete adhesion |
| Wipe-on | Roller or brush | Moving parts, bubble-free needs | Medium-high | Medium | Alignment of motion |
| Wrap-around | Rollers or belts | Cylindrical bodies | High (with fixture) | Medium-high | Overlap and skew |
| Robot print-and-apply | Pad plus roller | Flexible, multi-orientation | High | High | Mass, cycle time |
| Corner wrap | Pad then roller | Cartons and pallets | Medium | Medium-high | Fold and wrinkle |

---

### Anatomy of a Robot-Mounted Label End-Effector

```mermaid
flowchart LR
    subgraph Head["Label End-Effector"]
        RL["Label roll and unwinder"] --> PE["Optional print engine"]
        PE --> DE["Dispense edge and peeler plate"]
        DE --> VP["Vacuum pad with label"]
        VP --> PR["Pressure roller or tamp axis"]
        SN["Sensors: gap, label present, distance"] --> CT["Applicator controller"]
        CT --> PE
        CT --> VP
        CT --> PR
    end
    ROB["Robot"] --> Head
    PLC["Cell PLC"] <--> CT
    DB["MES and label data server"] --> CT
    VIS["Vision inspection"] --> PLC
```

#### Key Subsystems

- **Label unwind and rewind:** Roll holder with brake or dancer arm for tension control, and a liner rewind spool. Roll size is limited by tool mass on a robot.
- **Peeler plate (dispense edge):** A sharp edge over which the liner turns sharply, causing the label to release and advance. Edge radius and liner path determine reliable dispensing.
- **Label sensor:** Detects label gap or mark on the liner to stop at the correct position, and detects the end of the roll or missing labels.
- **Print engine (if print-and-apply):** Thermal-transfer or direct-thermal. Prints variable data just before application. Requires ribbon management for thermal transfer.
- **Vacuum pad or grid:** Holds the label by vacuum and releases it on application. Pad design includes a hole pattern that matches label size, and foam or soft lips for conformity.
- **Pressure mechanism:** Pneumatic cylinder, servo, spring-compensated plunger, or compliant roller providing controlled force.
- **Compliance:** A floating or spring-loaded mount allows the pad to follow surface tilt and part tolerance.
- **Air-assist (optional):** Air jets to push the label forward or wipe it down.
- **Controller:** Coordinates dispense, vacuum, motion, and communication with PLC and data sources.

#### Vacuum Holding Estimate

The holding force of a vacuum pad on a label is approximately:

$$F_{hold} = \Delta P \cdot A_{eff}$$

where $\Delta P$ is the pressure differential (atmospheric minus vacuum level) and $A_{eff}$ is the effective sealed area. For example, a vacuum level giving $\Delta P = 40$ kPa over $A_{eff} = 2000$ mm² (0.002 m²) gives $F_{hold} \approx 80$ N, far more than a label's weight, so label holding is rarely force-limited. The actual constraint is airflow: porous face stocks leak, so the hole pattern and flow rate must maintain adequate vacuum, and a pad that is too strong can leave an impression on soft labels.

#### Application Pressure

The pressure on the label during application is:

$$p_{app} = \frac{F_{app}}{A_{contact}}$$

Typical pressure ranges for pressure-sensitive adhesive bonding are modest (on the order of tens to a few hundred kPa) [Unverified: depends on adhesive], and the tool should deliver uniform pressure rather than a high peak at one point. A compliant pad or roller improves uniformity. For a roller, the contact is a narrow band, so line load (N per mm of roller width) is often the practical design parameter.

---

### Application Mechanics

#### Air Entrapment and Wet-Out

Bubbles form when air is trapped between the label and the surface. Strategies:

- **Progressive contact:** Contact the label at one edge or center, then roll outward. Wipe-on and roller-assisted tamp do this naturally.
- **Slight pad curvature:** A convex pad contacts the center first and pushes air outward.
- **Adhesive with air-release channels:** Some labels have micro-channels in the adhesive to allow air to escape.
- **Controlled approach speed:** Slow final approach and a short dwell improve wet-out. Excess speed traps air and risks label skew.

#### Label Placement Accuracy

Placement error comes from several sources:

$$e_{total} \approx \sqrt{e_{robot}^2 + e_{part}^2 + e_{dispense}^2 + e_{drift}^2}$$

where $e_{robot}$ is robot repeatability and TCP error, $e_{part}$ is part position variation (fixture and part tolerance), $e_{dispense}$ is the label's position on the pad after dispense, and $e_{drift}$ is movement of the label during application. This root-sum-of-squares form assumes the contributions are independent. For example, $e_{robot} = 0.2$ mm, $e_{part} = 0.5$ mm, $e_{dispense} = 0.5$ mm, and $e_{drift} = 0.3$ mm give $e_{total} \approx 0.8$ mm. Where the label must sit within a tight window (such as a code that a fixed scanner must read), part location by vision or fixture reduces $e_{part}$ and is often the largest improvement.

#### Curved and Complex Surfaces

- **Convex cylinders:** Wipe-on or wrap-around, with the label centered along the generatrix.
- **Concave or compound curves:** Use conformable face stock, smaller labels, and a compliant pad. Large rigid labels do not conform and may lift.
- **Edges and corners:** Corner wrap needs a flexible face stock and a two-stage press.
- **Textured surfaces:** Use thicker adhesive and higher conformability, and verify adhesion in trials.

#### Orientation and Approach

The applicator axis should be near the surface normal. Tilt causes edge-first contact, skew, and trapped air. Compliance and force sensing help adapt to normal-direction error. For robot-held tools, normal alignment is planned in the path and verified by calibration.

---

### Direct Marking End-Effectors

#### Laser Marking Heads

A laser marking head delivers a focused beam, typically through a scanner (galvanometer mirrors) and a flat-field (F-theta) lens, to modify the surface.

- **Mechanisms:** Annealing (color change by oxidation on metals), engraving or ablation (material removal), foaming, carbonization, and color change in polymers.
- **Laser types:** Fiber lasers (1064 nm class) are common for metals and many plastics. CO2 lasers (10.6 µm) suit organic materials, glass, and many polymers. UV lasers give fine, low-heat marks on sensitive plastics and glass. Choice depends on the material absorption [Unverified: confirm with trials].
- **Standoff and focus:** The working distance must be within the depth of field. Standoff error is a principal cause of poor mark contrast, so robot-mounted heads often include a distance sensor or fixed standoff guide.
- **Safety:** Lasers require enclosure, interlocks, fume extraction, and compliance with laser safety standards (IEC 60825-1 classification, and applicable machine safety practices). Robot-mounted lasers need beam containment even as the robot moves.

The line energy density, a key parameter for marking, can be expressed as:

$$E_{line} = \frac{P}{v}$$

where $P$ is average laser power and $v$ is scan speed. Higher $E_{line}$ increases mark depth or contrast until material damage begins. Pulse frequency, pulse duration, line spacing, and number of passes also matter.

#### Dot-Peen Marking Heads

A hardened stylus (usually carbide) is driven by pneumatic or electromagnetic force to indent the surface in a dot pattern, forming characters or a data matrix.

- **Pros:** Permanent, tolerant of surface condition, and suited to heavy metal parts and cast or forged components.
- **Cons:** Slower than laser, produces noise, and stresses the part surface (not suitable for hardened or thin-walled parts where indentation may damage them).
- **Robot use:** The robot positions the head normal to the surface at a controlled standoff. Compliance and a contact or spring-loaded nose help maintain standoff on irregular surfaces.

#### Scribing (Pin) Markers

A stylus is dragged across the surface in a continuous line, producing deeper, more legible marks than dot-peen for some applications. Slower, with tool wear and more mechanical reaction force.

#### Inkjet Marking Heads

- **Continuous inkjet (CIJ):** Ejects a stream of droplets that are charged and deflected. Suited to fast production lines on varied substrates.
- **Drop-on-demand (DOD) and piezo:** Used for higher-resolution print, including UV-curable inks for plastics.
- **Standoff:** Small gaps (a few millimetres) are required, and print quality degrades with distance and with the relative speed between the head and the surface.
- **Maintenance:** Nozzle clogging, ink and solvent handling, and cleaning cycles.

#### Electrochemical Etching

A stencil and electrolyte on the part surface produce a mark by controlled electric current. Used on conductive metals, giving low-stress, permanent marks. Typically a stationary station, though robot-presented parts are common.

#### Comparison of Marking Technologies

| Technology | Permanence | Substrates | Speed | Part stress | Key considerations |
| --- | --- | --- | --- | --- | --- |
| Laser | High (annealed, engraved) | Metals, many plastics, glass | High | Low (thermal) | Standoff, safety, material response |
| Dot-peen | High | Metals | Medium | Surface indentation | Noise, wear, thin-wall limits |
| Scribe | High | Metals | Low-medium | Surface scoring | Tool wear |
| Inkjet | Medium (ink dependent) | Wide range | High | None | Cleaning, ink adhesion and cure |
| Electrochemical | High | Conductive metals | Medium | Very low | Stencil and electrolyte handling |
| Printed label | Medium (adhesive dependent) | Wide range | High | None | Adhesion, label durability |

For traceability on regulated medical or aerospace parts, direct part marking requirements are set by standards and regulations (for example, unique device identification regulations and aerospace marking specifications), and the permanence and legibility requirements decide the method.

---

### Codes, Data, and Variant Handling

#### Code Types

- **1D barcodes:** Code 128, Code 39, EAN/UPC, and others. Easier to read at distance, less data capacity.
- **2D matrix codes:** Data Matrix (ISO/IEC 16022) and QR Code (ISO/IEC 18004). High density, error correction, and good for small parts and direct marking.
- **Human-readable text:** Often required alongside the code.
- **RFID:** Embedded in a label or fixed to the part, read without line of sight.

#### Data Flow

```mermaid
flowchart TD
    A["Part arrives: ID read by scanner or from MES"] --> B["Retrieve label data: serial, variant, date code"]
    B --> C["Generate label or marking job"]
    C --> D["Print or send job to marker"]
    D --> E["Robot positions applicator or marking head"]
    E --> F["Apply label or mark part"]
    F --> G["Read back code: scanner or vision"]
    G --> H{"Content matches expected data?"}
    H -->|No| X["Reject: remove label, rework, or scrap and alarm"]
    H -->|Yes| I["Grade quality and record result"]
    I --> J{"Grade above threshold?"}
    J -->|No| X
    J -->|Yes| K["Release part, link code to traceability record"]
```

#### Data Integrity Practices

- **Single source of truth:** Label content is generated from the MES or ERP record at the time of marking, not selected manually.
- **Read-back verification:** The applied code is scanned and compared to the expected data to catch printer faults, wrong roll, and wrong job.
- **Variant lockout:** The applicator checks that the loaded label stock matches the part variant (roll identification by barcode on the core or on the first label).
- **Serial uniqueness:** Serial numbers are issued by a controlled counter, and reprints after a failure follow a defined process (void the failed number or reuse under control).
- **Audit trail:** Every marking event logs time, part ID, label ID, operator or station, and verification result.

---

### Illustration: Tamp Applicator Sequence

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="800" height="330" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold">Tamp Label Applicator Sequence (svg_diagram)</text>
<g>
<rect x="30" y="230" width="140" height="30" fill="#7a7a7a" />
<rect x="75" y="70" width="50" height="40" fill="#444" />
<rect x="95" y="110" width="10" height="50" fill="#666" />
<rect x="60" y="160" width="80" height="12" fill="#999" />
<rect x="62" y="172" width="76" height="3" fill="#2e86c1" />
<text x="100" y="285" text-anchor="middle" font-weight="bold">1. Dispense</text>
<text x="100" y="301" text-anchor="middle" font-size="11">label held on vacuum pad</text>
</g>
<g transform="translate(200,0)">
<rect x="30" y="230" width="140" height="30" fill="#7a7a7a" />
<rect x="75" y="70" width="50" height="40" fill="#444" />
<rect x="95" y="110" width="10" height="80" fill="#666" />
<rect x="60" y="190" width="80" height="12" fill="#999" />
<rect x="62" y="202" width="76" height="3" fill="#2e86c1" />
<text x="100" y="285" text-anchor="middle" font-weight="bold">2. Approach</text>
<text x="100" y="301" text-anchor="middle" font-size="11">pad advances to surface</text>
</g>
<g transform="translate(400,0)">
<rect x="30" y="230" width="140" height="30" fill="#7a7a7a" />
<rect x="75" y="70" width="50" height="40" fill="#444" />
<rect x="95" y="110" width="10" height="100" fill="#666" />
<rect x="60" y="210" width="80" height="12" fill="#999" />
<rect x="62" y="222" width="76" height="3" fill="#2e86c1" />
<path d="M85 236 L85 250 M100 236 L100 250 M115 236 L115 250" stroke="#c0392b" stroke-width="2" />
<text x="100" y="285" text-anchor="middle" font-weight="bold">3. Press</text>
<text x="100" y="301" text-anchor="middle" font-size="11">controlled force, vacuum off</text>
</g>
<g transform="translate(600,0)">
<rect x="30" y="230" width="140" height="30" fill="#7a7a7a" />
<rect x="75" y="70" width="50" height="40" fill="#444" />
<rect x="95" y="110" width="10" height="50" fill="#666" />
<rect x="60" y="160" width="80" height="12" fill="#999" />
<rect x="62" y="226" width="76" height="3" fill="#2e86c1" />
<text x="100" y="285" text-anchor="middle" font-weight="bold">4. Retract</text>
<text x="100" y="301" text-anchor="middle" font-size="11">label stays on surface</text>
</g>

<rect x="250" y="40" width="10" height="10" fill="`#2e86c1`" /><text x="265" y="49" font-size="11">label</text>

<rect x="320" y="40" width="10" height="10" fill="#999" /><text x="335" y="49" font-size="11">vacuum pad</text>

<rect x="415" y="40" width="10" height="10" fill="#666" /><text x="430" y="49" font-size="11">tamp rod</text>

<rect x="495" y="40" width="10" height="10" fill="`#7a7a7a`" /><text x="510" y="49" font-size="11">part surface</text>

</svg>

---

### Verification and Inspection

| Check | Method | Detects | Notes |
| --- | --- | --- | --- |
| Label present on liner | Gap or optical sensor | Empty roll, missing label | Triggers roll-change alert |
| Label held on pad | Vacuum pressure or optical sensor | Dispense fault, dropped label | Checked before approach |
| Label on part | Vision, proximity, or presence sensor | Missed application | Final check after retract |
| Position and skew | Vision with edge or feature detection | Misplacement, rotation | Tolerance typically in the order of a millimetre or less [Unverified: application-specific] |
| Wrinkles and bubbles | Vision under angled light, or tactile/ultrasonic methods | Poor wet-out | Reliability depends on label finish and lighting |
| Code readability and grade | Barcode or 2D verifier | Low contrast, damaged print, poor quiet zone | ISO/IEC 15415 (2D), ISO/IEC 15416 (1D), AIM DPM guideline for direct marks |
| Data match | Read-back decode compared to expected data | Wrong label or wrong job | Strongest safeguard against mix-ups |
| Direct-mark depth or contrast | Optical or profile measurement | Insufficient energy or standoff error | Periodic audit measurements |

Lighting matters for both vision-based checks and code reading. Dark-field or diffuse dome lighting suits laser-annealed or dot-peened codes, while coaxial lighting suits shiny labels and polished metal.

---

### Robot Integration

#### Mounting, Dress Pack, and Mass

- Roll-fed print-and-apply heads can be heavy, so roll size, ribbon, and print engine mass are balanced against robot payload and moment limits. Some designs keep the printer stationary and use a short transfer of the printed label to a robot-mounted pad.
- Dress pack includes compressed air, vacuum, power, data cables, and possibly a ribbon or label path. Routing must avoid snagging during wrist rotation.
- A tool changer can allow the robot to swap between label heads, grippers, and other tools.

#### Calibration and Positioning

- **TCP calibration:** The pad center or the marking focal point must be accurately defined in the robot tool frame. Errors move directly into label or mark position.
- **Part localization:** Fixtures or vision locate the part to reduce positional variation. For direct marking, standoff and normal alignment are checked.
- **Compliance:** A floating unit or spring-loaded nose improves contact with irregular surfaces and prevents damage on contact.
- **Distance sensing:** Laser distance sensors or contact switches confirm standoff for lasers and inkjet heads.

#### Motion Planning

- Slow, controlled approach in the last few millimetres before contact, with a consistent approach vector.
- For wipe-on applications, a constant-speed linear path with matched label dispense speed prevents stretching or wrinkling.
- For inkjet and laser marking while moving, synchronize the marking to robot speed using an encoder or position feedback [Inference: accuracy depends on trajectory and latency].
- Avoid sudden acceleration with a label in the air or on the pad, since the label can shift.

#### Safety

- **Laser:** Enclosure, interlocks, beam containment, protective eyewear where required, fume extraction, and compliance with laser safety classification.
- **Inkjet and solvents:** Ventilation, ink handling, and fire safety where solvent-based inks are used.
- **Mechanical:** Pinch and crush hazards in tamp and press motions. Hot surfaces on thermal print heads.
- **Robot cell:** Follows robot safety standards such as ISO 10218-1 and ISO 10218-2, with safety functions designed per ISO 13849-1. Hazard assessment must cover the specific tool.

---

### Practical Example: Placement Error Budget and Verification Logic

The following Python sketch computes a placement error budget, estimates vacuum holding force, and runs a read-back verification. Values are illustrative only.

**Example**

```python
import math

def placement_error(robot, part, dispense, drift):
    return math.sqrt(robot**2 + part**2 + dispense**2 + drift**2)

def vacuum_hold_force(delta_p_kpa, area_mm2):
    return delta_p_kpa * 1e3 * area_mm2 * 1e-6  # N

def verify_label(expected, decoded, grade, min_grade="C"):
    order = {"A": 4, "B": 3, "C": 2, "D": 1, "F": 0}
    if decoded is None:
        return "NOK: unreadable"
    if decoded != expected:
        return "NOK: data mismatch"
    if order[grade] < order[min_grade]:
        return f"NOK: grade {grade} below {min_grade}"
    return "OK"

if __name__ == "__main__":
    e = placement_error(0.2, 0.5, 0.5, 0.3)
    print(f"Placement error (RSS): {e:.2f} mm")
    print(f"Vacuum hold force: {vacuum_hold_force(40, 2000):.0f} N")
    print("Case 1:", verify_label("SN123456", "SN123456", "B"))
    print("Case 2:", verify_label("SN123456", "SN123465", "A"))
    print("Case 3:", verify_label("SN123456", "SN123456", "D"))
    print("Case 4:", verify_label("SN123456", None, "F"))
```

**Output**

```text
Placement error (RSS): 0.80 mm
Vacuum hold force: 80 N
Case 1: OK
Case 2: NOK: data mismatch
Case 3: NOK: grade D below C
Case 4: NOK: unreadable
```

A recipe for a robot print-and-apply station might look like this (illustrative values):

```yaml
recipe: LABEL_ENCLOSURE_LID_V2
label:
  stock: PET_white_50x30
  adhesive: permanent_high_tack
  content: {type: datamatrix, source: mes_serial, human_readable: true}
applicator:
  type: tamp_with_roller
  vacuum_kpa: -40
  approach_speed_mm_s: 120
  final_approach_speed_mm_s: 20
  press_force_N: 15
  dwell_ms: 200
placement:
  target_offset_mm: {x: 12.0, y: 8.0, rot_deg: 0.0}
  tolerance_mm: 1.0
verification:
  presence: vision
  readback: {scanner: fixed_2d, min_grade: C}
  on_nok: {retry: false, divert: rework, log: true}
```

---

### Failure Modes and Diagnostics

| Failure | Symptom | Likely causes | Typical countermeasure |
| --- | --- | --- | --- |
| Label not dispensing | Label stuck on liner | Worn peeler edge, wrong liner path, adhesive creep | Clean or replace peeler plate, check threading |
| Label lost in transit | Missing at application | Weak vacuum, porous face stock, vibration | Increase vacuum, change pad, slow motion |
| Wrinkles or bubbles | Visible lifting or trapped air | Flat approach, high speed, contamination | Progressive contact, slower final approach, cleaning |
| Skewed label | Rotated placement | Tilted tamp, dispense offset, part not located | Check normal alignment, calibrate, fixture part |
| Edge lift | Edges curl up later | Low surface energy, curvature, cold part | Better adhesive, conformable stock, surface treatment |
| Wrong label applied | Content mismatch | Wrong roll, wrong job, data fault | Roll verification, read-back check, lockout |
| Unreadable code | Low grade or fail | Print head wear, ribbon issue, poor surface, glare | Maintain print head, verify ribbon, adjust lighting |
| Weak laser mark | Low contrast | Standoff off focus, dirty lens, low power | Verify distance, clean optics, check parameters |
| Dot-peen mark shallow | Faint dots | Stylus wear, low pressure, standoff | Replace stylus, adjust pressure, check contact |
| Inkjet smearing | Blurred or smudged print | Excess standoff, relative speed, ink cure | Adjust standoff, speed, and curing |
| Double label | Two labels dispensed | Sensor fault, gap detection error | Recalibrate sensor, check liner |
| Ribbon wrinkle (thermal transfer) | Voids in print | Ribbon tension, path | Adjust tension, align ribbon |

---

### Maintenance and Lifecycle

| Item | Wear or risk mechanism | Typical practice |
| --- | --- | --- |
| Thermal print head | Wear, adhesive and dust contamination | Clean on schedule, replace by print length or condition |
| Peeler plate and rollers | Adhesive residue, wear | Clean with approved solvent, inspect edge |
| Vacuum pad and foam | Aging, contamination | Replace periodically |
| Label sensors | Dust, misalignment | Clean and recalibrate |
| Laser optics (lens, protective window) | Contamination, spatter | Clean, replace protective window |
| Dot-peen stylus | Wear | Replace by count or mark quality |
| Inkjet nozzle and filters | Clogging | Purge, clean, replace filters and fluids |
| Pneumatic cylinders and valves | Seal wear, leaks | Inspect and replace seals |
| Scanner and verifier | Drift, dirty window | Calibrate against a reference code card |

Trending of print grade, label placement error, and vacuum level can indicate developing wear before defects occur. Intervals vary with label material, line speed, and cleanliness.

---

### Design and Commissioning Workflow

1. Define content requirements (data fields, code type, size, regulatory and customer specifications) and durability requirements (chemicals, abrasion, temperature, outdoor exposure).
2. Choose label versus direct marking based on permanence, substrate, and regulation.
3. Characterize the surface (material, energy, texture, curvature, cleanliness) and the available application area and access.
4. Select the applicator family or marking technology, and define consumables (label stock, adhesive, ribbon, ink, laser type).
5. Design the end-effector (mass, dress pack, compliance, sensors) and verify reach and clearance by simulation.
6. Define the data flow (MES to printer or marker), serial control, and read-back verification.
7. Run adhesion or mark-quality trials on real parts across the specified temperature and contamination range, including environmental and durability tests where required.
8. Integrate with the robot (TCP, compliance, motion profile) and commission with production parts.
9. Run a capability study on position, quality grade, and data integrity.
10. Establish maintenance intervals, reference verification routines, and audit sampling.

**Conclusion**

Label application and marking end-effectors give robotic cells reliable, traceable identification. Label applicators succeed by controlling adhesive wet-out, which means progressive contact, uniform pressure, correct approach geometry, and a clean, suitable surface. Direct-marking heads succeed by controlling standoff, energy delivery, and part fixturing. In both cases, the mechanical action is only half of the system. Data integrity, read-back verification, code grading, and traceability records determine whether the marking is trustworthy. Robust designs combine a well-matched tool family, compliant and calibrated robot integration, appropriate sensing, and disciplined maintenance.

**Related Topics**

- Print-and-apply systems and thermal-transfer printer integration
- Laser marking safety, enclosures, and beam delivery
- Barcode and 2D code grading (ISO/IEC 15415, ISO/IEC 15416, AIM DPM)
- Unique device identification and aerospace permanent part marking requirements
- Machine vision for inspection of labels and marks
- Surface treatment for adhesion (plasma, corona, flame)
- RFID tag placement and read-range verification
- Vacuum gripper design for flexible and porous materials
- Traceability architectures with MES and ERP integration
- Tape, film, and protective-cover application end-effectors

**Next Steps**

- Run an adhesion trial matrix (surface, temperature, dwell, pressure) for a candidate label on production parts.
- Build a placement error budget and identify whether part localization or tool calibration dominates.
- Define a read-back and data-match logic with reject and rework handling for a mixed-variant line.