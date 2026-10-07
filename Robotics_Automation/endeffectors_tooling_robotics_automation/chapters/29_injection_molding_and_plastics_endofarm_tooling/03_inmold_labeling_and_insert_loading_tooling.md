## In-Mold Labeling and Insert Loading Tooling


### Overview

**In-mold labeling (IML)** places a pre-printed plastic label into the open mold cavity before injection. The molten resin then fuses with the label (or, for some systems, encapsulates it), so the decoration becomes a permanent, scuff-resistant part of the molded wall. **Insert loading** places a separate component (a threaded metal insert, terminal, pin, bushing, magnet, bearing, electrical contact, or pre-molded plastic part) into the mold so that the injected resin locks it in place. This second process is also called **insert molding** or, for metal components set in a polymer body, **overmolding** onto an insert.

Both processes use a robot or dedicated loader whose **end-of-arm tooling (EOAT)** must do two things on every cycle: **load** (place labels or inserts into the open mold with high positional accuracy and hold them there until the mold closes) and, for most cells, **unload** (remove the finished parts). Most installations therefore use a **dual-function tool**: one side loads, and the other side extracts.

Tooling for these processes is more demanding than basic take-out tooling because:

- **Placement accuracy** is often ±0.1 to ±0.5 mm [Inference: depends on label size, cavity design, and the application].
- **Retention** is required while the mold closes and clamps. The label or insert must not shift, fall, or wrinkle.
- **Handling is delicate:** thin films, static-charged labels, and small hot or oily inserts.
- **Timing is tight:** loading happens inside the mold-open window and adds to in-mold robot time.
- **Mold safety is critical:** a missing, misplaced, or dropped insert can damage the mold on closing.

**Key Points**

- IML tooling typically uses **vacuum** or **electrostatic charge** to hold the label, while the mold retains it by **vacuum ports** or **static charge** in the cavity.
- Insert loading tooling typically uses **mechanical grippers**, **magnetic holding**, **vacuum**, or **pin/shape-fit nests**, with mold-side retention (pins, magnets, vacuum).
- Presence verification of every label and insert is a **critical safety function**.
- Dual-function (load plus unload) tools keep the cycle short by exchanging parts in a single mold entry.
- Values and behaviors here are typical. Verify against the mold design, robot/gripper datasheets, and the machine interface manual.

---

### Process Comparison

| Aspect | In-Mold Labeling | Insert Loading |
| --- | --- | --- |
| Item loaded | Thin printed polymer label (often polypropylene, PP, or polyethylene, PE, film, ~30 to 100 µm for many labels [Inference]) | Metal or plastic components (threaded inserts, pins, terminals, magnets, bushings) |
| Main holding methods on EOAT | Vacuum, electrostatic, or combined | Mechanical grippers, magnets, vacuum, pins or nests |
| Mold-side retention | Vacuum ports, electrostatic charge, or both | Locating pins, magnets, vacuum, undercut seats |
| Key risk | Wrinkles, misplacement, static cling, label shift during injection | Missed/misseated insert, dropped insert, mold damage |
| Typical sensors | Label present, vacuum level | Insert present, orientation, position |
| Typical applications | Food tubs, lids, cups, containers, caps | Electronics connectors, fasteners, automotive trim, medical devices |

---

### In-Mold Labeling Tooling

#### Label Types and Their Handling Implications

| Label Type | Notes |
| --- | --- |
| Pre-cut, stacked (cut-and-stack) | Labels supplied as a stack in a magazine; EOAT picks the top label |
| Reel-fed with in-line cutting | Labels cut from a reel at the cell; may be fed to a pickup station |
| Wrap-around or side-wall labels | Cover the cylindrical wall; usually applied with a rotating or wrap tool |
| Flat/bottom/lid labels | Applied to a flat cavity face |

Matching the label material to the molded resin (commonly PP labels on PP parts) is important for adhesion and recyclability. [Inference] Material compatibility and heat-seal behavior should be confirmed with the label supplier.

#### Holding Methods on the EOAT

**1. Vacuum pickup**

Vacuum cups or a **vacuum plate** (a flat plate with many small holes or porous material) pull the label against the tool surface. This is the most common IML method for label pickup.

Holding force:

$$F_{vac}=\Delta P\cdot A_{eff}$$

where $\Delta P$ is the vacuum differential and $A_{eff}$ is the sealed area of the label covering open ports. Labels are very light, so force is rarely a limit. The real issues are **leakage**, **edge lift**, and **deformation**.

**Example**

A 100 mm by 60 mm flat label of 1 g, held by a plate with an effective sealed area of 2,000 mm² at 40 kPa vacuum:

$$F_{vac}=40{,}000\ \text{Pa}\times 2.0\times10^{-3}\ \text{m}^2=80\ \text{N}$$

The label's weight is about $0.001\times 9.81\approx 0.01\ \text{N}$.

**Output:** The theoretical force is thousands of times the weight. Even with large losses, the vacuum margin is huge, so design effort should go to **flatness, edge sealing, port layout, and release**, not to force.

**2. Electrostatic holding**

An **electrostatic (ESD) charge** applied to the label or the tool surface attracts the thin insulating film. In many IML systems the label is charged on the loader (or the mold) so that it clings to the mold cavity wall until injection. Charge level, humidity, and contamination affect holding. [Inference] Electrostatic retention depends strongly on ambient humidity and surface cleanliness, so monitoring is recommended.

**3. Combined vacuum and electrostatic**

Some systems use vacuum for transport and a charge for holding in the mold. This allows a clean release at the cavity without needing to break a vacuum while the tool withdraws.

#### Tool Construction for IML

- **Porous or perforated surface plates** with small holes (diameter chosen to avoid marking the label) and a zoned vacuum manifold.
- **Zoned vacuum** so a partial label does not bleed vacuum for the whole plate.
- **Soft contact surfaces** or anti-static coatings to protect the print.
- **Shaped forms** that match the cavity geometry (cylindrical forms for round container walls, flat plates for lids and bottoms).
- **Static control:** ionizer bars at the pick station and at the tool to neutralize unwanted charge, and static charge generation where deliberate.
- **Light mass and rigid frame:** labels are placed with small clearances, so tool deflection directly affects accuracy.

#### Mold-Side Label Retention

- **Vacuum ports in the cavity wall:** small ports pull the label to the cavity surface until it is encapsulated. Vacuum is released at injection start or after the cavity is filled, as the process requires.
- **Electrostatic charge on the mold:** a charging electrode applies charge when the label is placed.
- **Fit and clearance:** the label must be slightly smaller than the cavity feature to avoid buckling, while meeting cosmetic requirements.

**Wrinkle prevention:** Use smooth release, avoid rapid tool withdrawal that disturbs the label, and maintain flatness through consistent vacuum timing.

#### IML Sequence

```mermaid
flowchart TD
    A["Mold open, molded parts ejected"] --> B["Dual-function EOAT enters mold"]
    B --> C["Unload side picks finished parts"]
    C --> D["Load side presents labels at cavity"]
    D --> E["Mold vacuum or charge ON, label transferred"]
    E --> F["Tool vacuum OFF, label released"]
    F --> G{"Label present sensor OK?"}
    G -- "No" --> H["Stop, alarm, no mold close"]
    G -- "Yes" --> I["EOAT exits mold"]
    I --> J["Mold area free, mold closes"]
    J --> K["Injection fills cavity, label fuses to resin"]
    I --> L["Deposit finished parts, pick fresh labels"]
```

#### IML Placement Accuracy

Placement error has several contributors:

$$\epsilon_{total}\approx\sqrt{\epsilon_{robot}^{2}+\epsilon_{tool}^{2}+\epsilon_{label}^{2}+\epsilon_{mold}^{2}}$$

where $\epsilon_{robot}$ is robot repeatability, $\epsilon_{tool}$ is tool deflection and fit, $\epsilon_{label}$ is label pickup offset on the tool, and $\epsilon_{mold}$ is retention shift. [Inference] A root-sum-square estimate assumes independent random contributors; systematic offsets add linearly and should be tuned out.

**Example**

With $\epsilon_{robot}=0.05$ mm, $\epsilon_{tool}=0.08$ mm, $\epsilon_{label}=0.15$ mm, and $\epsilon_{mold}=0.10$ mm:

$$\epsilon_{total}\approx\sqrt{0.05^{2}+0.08^{2}+0.15^{2}+0.10^{2}}\approx 0.21\ \text{mm}$$

**Output:** About 0.21 mm. The label pickup offset dominates, so improving the label presentation (stack alignment, edge stops, or a vision check) gives the largest accuracy gain.

---

### Insert Loading Tooling

#### Common Insert Types

- **Threaded inserts** (brass, steel, stainless) for screw fastening
- **Pins and shafts**
- **Electrical terminals and contacts**
- **Bushings and bearings**
- **Magnets**
- **Stamped metal parts** and lead frames
- **Pre-molded plastic parts** (two-stage molding)

#### Holding Methods on the EOAT

| Method | How It Works | Best For | Limitations |
| --- | --- | --- | --- |
| Mechanical gripper (parallel/angular) | Clamps the insert body | Larger or robust inserts | Needs access; clamping may mark finished faces |
| Pin or mandrel pickup | Pin enters the insert's bore or thread | Threaded inserts and bushings | Insert must be oriented; tool pin wears |
| Magnetic | Magnet holds ferrous inserts | Steel inserts, simple release | Not for brass or aluminum; residual magnetism |
| Vacuum | Cups or ports on a flat face | Flat, smooth inserts, stampings | Fails with oily, porous, or small-faced inserts |
| Shape-fit nest or cradle | Geometry supports the insert | Odd shapes, delicate parts | Requires precise presentation |

**Gripping force estimate**

$$F_{n}=\frac{m\,(g+a)\cdot SF}{\mu\cdot n}$$

**Example**

A steel insert with $m=0.020\ \text{kg}$, $a=25\ \text{m/s}^2$, $SF=3$, $\mu=0.3$, and $n=2$:

$$F_{n}=\frac{0.020\,(9.81+25)\cdot 3}{0.3\cdot 2}\approx 3.5\ \text{N per face}$$

**Output:** A light grip suffices. Oil on the insert can reduce $\mu$ significantly, so verify with real parts and consider shape-fit or pin retention.

**Magnetic holding** gives pull force $F_{mag}$ that must exceed the dynamic load:

$$F_{mag}\ge m\,(g+a)\cdot SF$$

Magnet force falls rapidly with air gap and depends on the insert's material and thickness, so check against the magnet datasheet at the real gap. [Inference] Small air gaps from paint, oil, or burrs can reduce pull force substantially.

#### Feeding and Presentation

Inserts are normally fed from:

- **Vibratory bowl feeders** or **centrifugal feeders** that orient and escapement them to a pickup point
- **Linear tracks or magazines** for larger or delicate inserts
- **Tray or tape-and-reel** presentation for electronic parts

The EOAT picks from a **fixed pickup station**, so the feeder and the tool must be positioned together. A **verification sensor** at the pickup (presence, orientation) prevents a bad insert from reaching the mold.

#### Multi-Insert Tools

For multi-cavity molds, the tool loads several inserts at once:

- **Fixed-pitch tools** match the cavity spacing and load all inserts in one stroke.
- **Variable-pitch tools** adjust spacing between pick (feeder pitch) and place (cavity pitch), often with pneumatic or servo spreading.
- **Individual part-present sensing** per position, so one missing insert is flagged.

#### Mold-Side Retention of Inserts

The insert must stay put while the mold closes and while the melt flows past it.

- **Locating pins or bores:** a pin in the mold fits the insert's hole or thread.
- **Magnets** embedded in the mold hold ferrous inserts.
- **Vacuum ports** hold flat inserts.
- **Spring-loaded or clip retainers** hold inserts against the cavity wall.
- **Shut-off geometry:** surfaces on the insert must seal against the mold so resin does not flash into threads or contact areas.

Injection pressure and melt flow can push an insert. [Inference] Retention features should be validated at actual process pressures, not just at rest.

#### Insert Sequence

```mermaid
flowchart TD
    A["Feeder presents inserts"] --> B{"Insert present and oriented at pickup?"}
    B -- "No" --> Z["Alarm, hold cycle"]
    B -- "Yes" --> C["EOAT picks inserts"]
    C --> D["Mold opens, parts ejected"]
    D --> E["EOAT enters, unload side removes finished parts"]
    E --> F["Load side places inserts onto mold pins or seats"]
    F --> G{"All inserts seated, sensed?"}
    G -- "No" --> Z
    G -- "Yes" --> H["Tool releases, EOAT exits"]
    H --> I["Mold area free, mold closes"]
    I --> J["Injection overmolds inserts"]
    H --> K["Deposit finished parts, pick next inserts"]
```

---

### Dual-Function Tool Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<title>Dual-Function Load and Unload EOAT (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Dual-Function Load and Unload EOAT (svg_diagram)</text>
<rect x="270" y="36" width="100" height="26" fill="#cfd8dc" stroke="#455a64" />
<text x="320" y="54" text-anchor="middle">Robot flange</text>
<rect x="150" y="62" width="340" height="22" fill="#90a4ae" stroke="#37474f" />
<text x="320" y="78" text-anchor="middle">Rotating or shuttle tool frame</text>
<rect x="150" y="84" width="130" height="90" fill="#e3f2fd" stroke="#1565c0" />
<text x="215" y="108" text-anchor="middle" fill="#0d47a1">UNLOAD side</text>
<text x="215" y="126" text-anchor="middle">Cups / grippers</text>
<text x="215" y="144" text-anchor="middle">Finished parts</text>
<rect x="360" y="84" width="130" height="90" fill="#fff3e0" stroke="#e65100" />
<text x="425" y="108" text-anchor="middle" fill="#bf360c">LOAD side</text>
<text x="425" y="126" text-anchor="middle">Label plate or</text>
<text x="425" y="144" text-anchor="middle">insert grippers</text>
<rect x="150" y="200" width="130" height="50" fill="#b0bec5" stroke="#37474f" />
<text x="215" y="230" text-anchor="middle">Stationary mold half</text>
<rect x="360" y="200" width="130" height="50" fill="#b0bec5" stroke="#37474f" />
<text x="425" y="230" text-anchor="middle">Moving mold half</text>
<line x1="215" y1="174" x2="215" y2="198" stroke="#1565c0" stroke-dasharray="4 3" />
<line x1="425" y1="174" x2="425" y2="198" stroke="#e65100" stroke-dasharray="4 3" />
<text x="320" y="280" text-anchor="middle" fill="#37474f">One mold entry: unload finished parts, load labels or inserts</text>
</svg>

**Common dual-tool layouts**

- **Rotating head (flip or swivel):** The tool rotates 180° so the unload face and load face swap positions. Needs a rotary actuator and careful mass balance.
- **Shuttle or slide tool:** One face is offset sideways to engage the cavity, then the other. Compact but needs extra stroke.
- **Side-by-side tool:** Both functions are on one plate; the robot makes two precise moves in the mold. Simple, with more in-mold time.
- **Separate robots:** A second robot loads while the first unloads. Used on complex molds, with more cost and coordination.

---

### Cycle-Time Integration

In-mold time for a dual-function tool:

$$t_{in\text{-}mold}=t_{entry}+t_{unload}+t_{swap}+t_{load}+t_{exit}$$

where $t_{swap}$ is the rotation or shuttle time. Overlap actions where possible:

- Start unload vacuum on approach.
- Rotate or shuttle while the ejector retracts.
- Begin the retention (mold vacuum or charge) as the label nears the cavity.
- Start exit as soon as presence is confirmed.

**Illustrative budget for a 4-cavity IML mold** (values illustrative):

| Phase | Time (s) | Notes |
| --- | --- | --- |
| Entry | 0.45 | Servo stroke into mold |
| Unload (grip + ejector) | 0.30 | Overlapped with entry |
| Swap (rotate) | 0.25 | Rotary actuator |
| Load labels + confirm | 0.30 | Mold vacuum on, tool vacuum off |
| Exit | 0.45 | Starts after presence confirmed |
| **Approx. in-mold total** | **~1.75** | Compare against machine mold-open dwell |

Work outside the mold (depositing parts, picking the next labels or inserts) runs in parallel with cooling.

---

### Mass, Moment, and Stiffness

The tool plus held items must stay within robot limits:

$$m_{EOAT}+m_{items}\le m_{rated}$$

Dual-function tools are heavier due to rotary actuators and two sets of manifolds. Check **moment loads** at the wrist and keep the center of mass near the axis of rotation to limit inertial loads during swap. [Inference] Rotary actuators with unbalanced loads can exceed their rated moment, so confirm against the actuator datasheet.

Stiffness drives placement accuracy. Cantilever deflection:

$$\delta=\frac{F L^{3}}{3 E I}$$

Reduce $L$, increase section depth, and use ribs. Tool vibration after a fast stop (settling time) can cause label wrinkles or inaccurate placement. Tune acceleration and add dwell if needed.

---

### Environmental, Quality, and Safety Considerations

**Process and quality**

- **Static control:** Ionizers prevent labels from clinging to the wrong surface or attracting dust.
- **Humidity and temperature:** Affect static and label stiffness.
- **Cleanliness:** Dust or flash on label plates or mold vents causes defects. Clean on a schedule.
- **Mold temperature:** Hot mold surfaces can soften labels or inserts on contact. Limit dwell time in the mold before closing.
- **Label orientation and print quality:** Vision inspection at the pickup station or on the finished part detects flipped, mispositioned, or missing labels.
- **Insert contamination:** Oil or chips on inserts reduce grip and bond. Specify clean inserts.

**Safety and mold protection**

- **Presence verification:** Every label or insert must be confirmed present and seated before the mold closes. A missing or double-loaded item can damage the mold.
- **Mold-area-free logic:** The robot signals clear only after the presence check passes.
- **Stored energy:** Loss of air or power may drop an insert or label into the mold. Define the safe state: hold vacuum with check valves and reservoirs, or retain mechanical grip.
- **Electrostatic hazard:** High-voltage charging equipment requires guarding, grounding, and compliance with applicable electrical safety rules. Electrostatic discharge in the presence of flammable solvents is an ignition risk, so confirm area classification.
- **Magnet hazards:** Strong magnets pose pinch hazards and can affect pacemakers and sensors.
- **Pinch and crush points:** Between tool, mold, and platens.
- **Applicable standards (verify current editions):** ISO 10218-1/-2, ISO 13849-1, ISO 20430, ANSI/PMMI B151.1, and any food-contact or medical regulations that apply to the product.

**Machine-robot interfaces:** Common standards include **Euromap 12**, **Euromap 67 / 67.1**, **Euromap 73**, and **SPI AN-102**. [Inference] Signal assignments depend on standard version and machine builder, so confirm in the interface manual.

---

### Design Workflow

1. **Collect inputs:** part and label/insert drawings, mold layout (cavity pitch, ejector map, retention features), mold open stroke, machine and robot data, cycle target.
2. **Choose the loading concept:** IML (label) or insert, single or dual-function tool, and single or multi-cavity.
3. **Select holding methods** for pickup, transfer, and mold-side retention.
4. **Design the presentation system:** label magazine, feeder, or tray, with presence and orientation sensing.
5. **Size holding force** and verify vacuum or magnet margins with real parts.
6. **Lay out the tool,** checking the envelope, balance, and mass budget.
7. **Plan sensing and interlocks:** presence, seating, vacuum or charge level, and mold-area-free.
8. **Define the fail-safe state** for loss of air or power.
9. **Prototype and tune:** adjust timing, vacuum, charge, and placement offsets.
10. **Validate:** run long cycles, test deliberate missing-item and double-item faults, and confirm the mold cannot close in those cases.

---

### Common Failure Modes and Troubleshooting

| Symptom | Likely Causes | Typical Countermeasures |
| --- | --- | --- |
| Label wrinkles | Uneven vacuum or charge, tool bounce, warm label | Zone vacuum, tune release timing, reduce acceleration, check label storage |
| Label shifts during closing or injection | Weak mold retention, static loss, flow pressure | Increase mold vacuum or charge, hold until encapsulated, check label size |
| Label missed or double-picked | Stack sticking, static, worn pickup | Fan or ionize the stack, adjust separation, replace the vacuum surface |
| Label not released from tool | Slow vacuum decay, charge residue | Add blow-off, neutralize charge, shorten lines |
| Insert dropped in mold | Weak hold, oily insert, air loss | Add pins or shape-fit, clean inserts, add check valves |
| Insert misseated | Misaligned tool, worn pins, insert tolerance | Re-teach, replace pins, add lead-in chamfers |
| Flash around insert | Poor shut-off, insert shifted | Improve shut-off geometry, check retention, adjust process |
| Intermittent presence fault | Sensor misaim, dirt, vibration | Re-aim, clean, shield, secure mounting |
| Cycle time too long | No overlap, slow swap, slow vacuum build | Overlap motions, upgrade rotary actuator, shorten lines |

---

### Maintenance and Best Practices

- **Inspect vacuum surfaces** for clogged holes, wear, and contamination. Clean per schedule.
- **Check ionizers and charging equipment** for output and cleanliness.
- **Replace locating pins and gripper pads** on a wear schedule.
- **Verify sensors** after every mold or tool change.
- **Document each setup:** vacuum levels, charge settings, offsets, timings, and feeder settings per mold.
- **Use quick-change couplings** with locating features for repeatable changeovers.
- **Test the safety chain** periodically, including missed-item detection.
- **Control label and insert storage:** humidity, cleanliness, and first-in-first-out use.

**Conclusion**

In-mold labeling and insert loading tooling combines precise handling with mold-side retention and strict presence verification. Holding force is rarely the limiting factor. Accuracy, retention during closing and injection, static and contamination control, dual-function cycle overlap, and conservative interlocks determine whether a cell runs reliably. The best results come from designing the tool, the mold retention features, and the feeding system as one integrated system.

**Related Topics**

- Electrostatic charging systems for IML
- Vacuum plate and porous-surface design for thin-film handling
- Insert feeding: vibratory bowls, magazines, and tape-and-reel presentation
- Vision-guided label and insert placement and inspection
- Two-shot and overmolding automation
- Rotary and shuttle dual-function tool design
- Take-out robot tooling for molded parts
- Machine-robot interfaces: Euromap 12/67/73 and OPC UA
- Fail-safe pneumatic and vacuum circuit design
- Safety design for molding automation under ISO 10218 and ISO 13849