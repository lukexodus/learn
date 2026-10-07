## Machine Tending End-Effectors for CNC and Injection Molding


### Scope and Terminology

**End-effector** and **end-of-arm tooling (EOAT)** both mean the tooling at the end of a robot or handling-device arm that physically interacts with the workpiece. In machine tending, the EOAT picks raw material or molded or machined parts, moves them into and out of a production machine, and sometimes also locates, orients, cleans, or verifies them.

This topic covers two related but different application domains:

- **CNC machine tending:** Loading blanks into, and unloading finished parts from, lathes, machining centers, mills, and grinders. The EOAT works inside a chip- and coolant-contaminated work zone, and the workpiece is clamped by the machine's own chuck, vise, or fixture.
- **Injection molding take-out:** Removing molded parts, sprues, and runners from an open mold, and optionally loading inserts or in-mold labels (IML) before the mold closes. The EOAT works in a narrow mold opening, often with hot, soft, or cosmetically sensitive parts.

Both domains share the same objectives: reliable part handling, a short non-productive exchange time, safe interaction with the machine, and repeatable positioning.

**Key Points**

- Machine tending EOAT is judged mainly by **exchange time** (how long the machine waits for the part swap), **reliability** (no drops, no mis-seated parts), and **fit** (door opening, mold daylight, tool clearance).
- CNC tending is dominated by **gripper and jaw design**, **double-gripper exchange**, **chip and coolant management**, and **chuck/vise loading with compliance**.
- Injection molding take-out is dominated by **vacuum and mechanical gripping**, **lightweight modular EOAT structures**, **mold-envelope constraints**, **part temperature and cosmetics**, and the **handling-device-to-machine interface**.
- Gripping and vacuum forces must be sized with the **acceleration of the motion** and a **safety factor**, not with part weight alone.
- Both domains need **part-presence verification** and **fail-safe holding** on loss of air, vacuum, or power.
- Numbers such as friction coefficients, temperature limits, and safety factors vary with materials, vendors, and conditions, so validate them with trials on the actual part and machine.

### Application Landscape

| Parameter | CNC machine tending | Injection molding take-out |
| --- | --- | --- |
| Workpiece state | Raw bar, billet, casting, forging, or machined part. Often oily, with chips. | Molded part, sprue/runner, or insert. Often warm and sometimes soft. |
| Environment | Coolant, chips, oil mist, swarf. IP65–IP67 tooling is common. | Dry, but with heat, mold release agents, and occasional flash or plastic fines. Cleanroom variants exist. |
| Typical handling device | 6-axis articulated robot, collaborative robot, gantry loader, or built-in machine loader. | Cartesian servo take-out robot, sprue picker, or 6-axis robot for post-processing. |
| Cycle-time driver | Door open to door closed time, since the spindle is idle during the exchange. | Mold-open window, since the robot must be clear before the mold closes. |
| Primary grip method | Parallel or concentric mechanical grippers, internal expanding grippers, and vacuum or magnetic grippers for flat stock. | Vacuum cups, needle grippers, sprue grippers, and custom form-fit nests. |
| Accuracy demands | High when inserting into a chuck or fixture (tens of micrometers to sub-millimeter, with compliance). | Moderate for take-out. High for insert loading and IML (often around ±0.1 mm or better). |
| Typical EOAT mass | Medium. Often 2–15 kg including the double gripper. | Low. Often under 3–8 kg to preserve take-out speed. |
| Machine interface | M-codes, discrete I/O, fieldbus, or door and chuck interlocks. | EUROMAP 67 / EUROMAP 73 hardwired signals, SPI-style interfaces, or OPC UA-based EUROMAP 77. |
| Main failure consequence | A crashed chuck, a damaged part, or a collision with a tool or turret. | A mold crash on closing, a damaged mold surface, or a dropped part. |

### CNC Machine Tending End-Effectors

#### Workpiece and Machine Types

The machine type determines the EOAT approach:

- **CNC lathes:** Parts are cylindrical or disc-shaped and are held in a three-jaw or two-jaw chuck or a collet. The EOAT must center the part to the chuck axis and push it to a stop or seat. The turret and tool envelope limit the EOAT's depth.
- **Vertical and horizontal machining centers:** Parts are prismatic blanks or castings clamped in vises, fixtures, or on pallets. The EOAT must place the part precisely against locating surfaces, often through a narrow door.
- **Grinders and gear machines:** Parts are often shafts or gears gripped on journals or bores. Precision and gentle handling are critical.
- **Multi-operation cells:** The robot handles the part between machines, a wash station, a deburring station, a gauge, and an output conveyor, so the EOAT must support more than one grip.

#### Gripper Types

| Gripper type | Strengths | Limitations | Typical use |
| --- | --- | --- | --- |
| Pneumatic parallel (2-finger) | Simple, fast, high force for size, low cost. | Fixed or limited stroke, no force or position control, and force depends on supply pressure. | Prismatic blanks and standard shafts. |
| Pneumatic 3-finger concentric | Self-centering on round parts. | Limited for non-round or irregular shapes. | Lathe blanks and round bars. |
| Electric servo gripper | Programmable force, speed, and stroke. Position feedback detects part presence and size. | Higher cost, and slower or lower force in a given size. | Mixed part families and delicate or finished parts. |
| Angular gripper | Large opening angle in a compact body. | Force varies with jaw angle. | Tight door and envelope constraints. |
| Internal (expanding) gripper | Grips a bore from inside, which frees the outside surface. | Needs a clean bore, and the bore diameter must match the gripper size. | Rings, sleeves, hollow gear blanks. |
| Vacuum gripper | Handles flat or sheet-like parts without jaws. | Needs a clean, non-porous surface. Coolant and oil film reduce hold. | Plates, sheet blanks, and some flat finished parts. |
| Magnetic gripper | Handles ferromagnetic parts with one-sided access. | Residual magnetism attracts chips. Not for non-ferrous materials. | Steel plates and blanks. |
| Self-locking or hydraulic-assisted gripper | Holds the part on loss of air. | More complex and heavier. | Heavy parts and safety-critical holding. |

#### Jaw Design

Jaws are usually custom-machined per part family. Key design choices:

- **Contact geometry:** Flat, serrated, or V-shaped contact for round parts. For a symmetric V-jaw with included angle $\alpha$ and jaw clamping force $F_g$, the normal force on each V-face is:

$$N = \frac{F_g}{2\sin(\alpha/2)}$$

This raises the contact force on the faces relative to the jaw force and gives form-closure against loads perpendicular to the V axis. It also helps resist axial slip along the cylinder.

- **Material:** Aluminum or steel jaws for raw, robust parts. Plastic or soft inserts such as polyurethane or acetal for finished or delicate surfaces. Hardened or serrated inserts for rough forgings.
- **Stroke and range:** Jaws must cover the full diameter range of the part family, including the rough-stock tolerance.
- **Clearance:** The jaws must clear the chuck jaws, fixture, and tool during insertion.
- **Wear and replaceability:** Use replaceable jaw inserts so wear does not require a full re-machine.
- **Weight:** Pocketed or lattice-style jaws reduce mass, which reduces robot inertia.

#### Double-Gripper (Dual-Gripper) Exchange

A **double gripper** carries two independent gripping stations on one EOAT. It lets the robot hold a raw blank in one station while using the other to grab the finished part, so the exchange happens in one machine entry.

Machine utilization depends on the swap time $t_{swap}$ the spindle sits idle:

$$U = \frac{t_{cut}}{t_{cut} + t_{swap}}$$

For a 90 s cut time, an 18 s single-gripper swap gives $U \approx 83.3\%$, while a 9 s double-gripper swap gives $U \approx 90.9\%$.

Common double-gripper layouts:

- **Side-by-side (offset pitch):** Both grippers face the same direction and the robot shifts one pitch between unload and load. This is simple and compact, but the pitch must fit through the door.
- **Back-to-back (180°):** The robot flips the wrist to swap stations. Fewer lateral clearance demands, but it requires wrist rotation inside the work zone.
- **Perpendicular (90°):** Suited to workpieces that must be re-oriented between pick and place.

Design trade-offs: a double gripper adds mass, width, and cost, so it only pays off when the exchange time is a meaningful fraction of the cycle.

(Illustration: raw-blank station A and finished-part station B on a shared bracket.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="760" height="390" role="img">
<title>Double-Gripper EOAT Schematic (svg_diagram)</title>
<rect width="760" height="390" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Double-Gripper EOAT Schematic (svg_diagram)</text>
<rect x="330" y="50" width="100" height="28" fill="#cfd8dc" stroke="#37474f" />
<text x="380" y="69" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Flange</text>
<line x1="430" y1="64" x2="450" y2="64" stroke="#37474f" />
<text x="455" y="68" font-family="Arial, sans-serif" font-size="12" fill="#111111">Robot flange (ISO 9409-1)</text>
<rect x="340" y="78" width="80" height="24" fill="#b0bec5" stroke="#37474f" />
<text x="380" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Changer</text>
<line x1="420" y1="90" x2="450" y2="90" stroke="#37474f" />
<text x="455" y="94" font-family="Arial, sans-serif" font-size="12" fill="#111111">Quick-change / compliance unit</text>
<rect x="180" y="102" width="400" height="22" fill="#90a4ae" stroke="#37474f" />
<text x="380" y="117" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Mounting bracket</text>
<rect x="215" y="124" width="100" height="60" fill="#81c784" stroke="#2e7d32" />
<text x="265" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Gripper A</text>
<rect x="225" y="184" width="14" height="56" fill="#455a64" />
<rect x="291" y="184" width="14" height="56" fill="#455a64" />
<rect x="239" y="196" width="52" height="36" fill="#ffb74d" stroke="#e65100" />
<text x="265" y="219" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Raw</text>
<rect x="445" y="124" width="100" height="60" fill="#81c784" stroke="#2e7d32" />
<text x="495" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Gripper B</text>
<rect x="455" y="184" width="14" height="56" fill="#455a64" />
<rect x="521" y="184" width="14" height="56" fill="#455a64" />
<rect x="469" y="196" width="52" height="36" fill="#4fc3f7" stroke="#0277bd" />
<text x="495" y="219" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Done</text>
<rect x="372" y="124" width="16" height="50" fill="#ffd54f" stroke="#f57f17" />
<line x1="372" y1="178" x2="372" y2="198" stroke="#f57f17" stroke-width="2" />
<line x1="380" y1="178" x2="380" y2="198" stroke="#f57f17" stroke-width="2" />
<line x1="388" y1="178" x2="388" y2="198" stroke="#f57f17" stroke-width="2" />
<line x1="380" y1="204" x2="380" y2="276" stroke="#f57f17" stroke-dasharray="4 3" />

<text x="265" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">A: carries raw blank</text>

<text x="495" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">B: receives finished part</text>

<text x="380" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Blow-off nozzle (chip and coolant purge)</text>

<text x="30" y="326" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Swap sequence: 1) Robot enters the open machine with A loaded and B empty.</text>

<text x="30" y="344" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">2) B grips the finished part, then the chuck releases.</text>

<text x="30" y="362" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">3) Robot shifts one gripper pitch, A inserts the raw blank, the chuck clamps, and the robot exits.</text>

</svg>

#### Chip, Coolant, and Contamination Management

The machine work zone is hostile to tooling. Typical countermeasures:

- **Sealed grippers:** Choose grippers rated for coolant and chips (often IP65–IP67). Seal ratings do not remove the need to purge and inspect.
- **Blow-off nozzles:** Mount air nozzles on the EOAT to clear the chuck jaws, fixture seats, and the part itself before and after seating. Pulse the air only during the exchange to save compressed air.
- **Sealing air or positive pressure:** Feed low-pressure air through gripper guideways to keep chips and coolant out. Vendor support and configuration vary.
- **Wipers and scrapers:** Fit wiper seals on piston rods and linear guides, and cover exposed rails with bellows where possible.
- **Smooth, shedding geometry:** Avoid pockets and horizontal ledges that trap chips on the EOAT.
- **Materials:** Use anodized aluminum, stainless steel, or coated surfaces. Check seal compatibility with the coolant chemistry, since some coolants attack certain elastomers.
- **Thermal considerations:** Freshly machined parts and chips can be hot, so avoid heat-sensitive plastics near the grip zone.

#### Compliance and Chuck Loading

Inserting a part into a chuck or fixture requires aligning the part with a seat to within the chuck's centering capability. Misalignment can jam or damage the part, jaws, or robot.

- **Compliance devices:** A floating or remote-center-compliance (RCC) unit between the flange and the gripper allows lateral and angular deflection during insertion and then re-centers. Lock-out compliance units can be rigidified for fast transit.
- **Chamfers and lead-ins:** Add chamfers on parts and fixtures where possible.
- **Seat verification:** The chuck must clamp on a fully seated part. Typical methods include chuck jaw stroke monitoring, air-gauge back-pressure sensing at the seat face, and proximity sensing on the fixture.
- **Soft handoff:** Let the robot hold the part while the chuck closes so the chuck's own self-centering sets the final position, then release the gripper only after clamp confirmation.
- **Low-speed insertion:** Move at reduced speed in the final approach and use force/torque or current monitoring where available.

#### Collaborative Robot Tending Considerations

Collaborative robots (cobots) are common for low-volume CNC tending. Key EOAT implications:

- **Payload budget:** Cobots often have limited payload (commonly in the range of a few to about 20 kg including EOAT), so lightweight grippers and jaws matter.
- **Safety-by-design:** Rounded jaws, limited gripper force, no sharp edges, and pinch-point review are needed. Collaborative-operation requirements are described in ISO 10218 and ISO/TS 15066. Verify the current edition, because the standards have been revised.
- **Flexibility:** Quick-change fingers and multi-station EOAT help with part variety and fast changeover.
- **Electric grippers:** Force-limited electric grippers fit cobot cells well because force and speed are programmable.

### Injection Molding Take-Out End-Effectors

#### Take-Out Process Overview

Take-out robots (typically Cartesian servo robots mounted on the stationary platen or machine frame) and sprue pickers remove parts and runners from the mold. A typical sequence:

1. The mold opens fully and the machine signals mold-open and robot-enable conditions.
2. The robot's vertical arm enters the mold area, with the EOAT positioned at the ejector side of the part.
3. The EOAT activates vacuum or closes grippers. Timing is coordinated with the ejector stroke.
4. The EOAT confirms part presence using vacuum or position sensors.
5. The robot retracts, clears the mold area, and signals that the mold may close.
6. The robot rotates or moves the part to a placement, cooling, inspection, or conveyor location and releases it.

Insert loading, in-mold labeling, and overmolding add steps: pick the insert or label, enter the mold, place it on pins or in a cavity, verify placement, and retreat before mold close.

#### EOAT Structure and Modularity

Take-out EOAT is usually built from lightweight modular components:

- **Main frame:** Aluminum tube, extruded profile, or sheet-aluminum plate to minimize mass and maximize stiffness-to-weight.
- **Adjustable mounting:** Sliding clamps, T-slots, cross-bars, and swivel joints let operators reposition cups and grippers for different cavity layouts.
- **Spring-loaded cup stems:** Compensate for height differences and allow slight misalignment.
- **Vacuum manifolds:** Distribute vacuum to multiple cups, often with zone control so rows or groups can be switched independently.
- **Quick-disconnects:** Pneumatic and vacuum fittings, plus connector-based electrical interfaces, enable fast EOAT changeover when the mold changes.
- **Additive-manufactured parts:** Custom nests, cup holders, and brackets printed in nylon (PA12), carbon-fiber-filled nylon, or similar. Verify strength, wear, and temperature limits for the intended duty.

#### Gripping Methods

| Method | How it works | Best for | Limits |
| --- | --- | --- | --- |
| Vacuum cups | Pressure difference holds the part on a surface. | Flat or smooth parts, containers, caps, lids. | Poor on porous, textured, or contaminated surfaces. Can mark cosmetic surfaces. |
| Mechanical gripper (pneumatic) | Fingers clamp on part features. | Parts with protrusions, handles, or gripping zones. | Needs a gripping feature and enough clearance in the mold. |
| Sprue gripper | Clamps the cold sprue or runner stub. | Removing sprues, runners, and parts held by them. | Needs a defined sprue geometry. |
| Needle gripper | Slim needles pierce and angle into soft material. | Foam, rubber, soft elastomers, and textiles. | Leaves marks, so it is unsuitable for cosmetic parts. |
| Internal gripper (expanding) | Expands in a bore or opening. | Closures, rings, and hollow parts. | Needs a suitable bore and appropriate wall strength. |
| Form-fit nest | Part-shaped holder with vacuum or mechanical retention. | Complex shapes and cosmetically sensitive parts. | Requires custom design and is not easily reconfigured. |
| Electrostatic or vacuum plate | Holds labels (IML) or films. | In-mold labels and thin films. | Needs a controlled charge and a clean surface. |

#### Vacuum System Design

A **venturi ejector** (vacuum generator) uses compressed air flowing through a nozzle to create vacuum, while a **vacuum pump** provides vacuum from a central or local source. Key design choices:

- **Cup type:** Flat cups for smooth flat surfaces. Bellows cups for curved or uneven parts and height compensation. Foam cups for rough or porous surfaces.
- **Cup material:** Silicone for hot parts and low marking. Nitrile for general-purpose use. Polyurethane for abrasion resistance. Fluoroelastomer for chemical or high-temperature needs.

| Cup material | Approximate temperature behavior | Notes |
| --- | --- | --- |
| Nitrile (NBR) | Moderate. Roughly up to about 70–100 °C. | General-purpose and cost-effective. May mark light surfaces. |
| Silicone | Higher. Often rated to roughly 180–200 °C. | Good for hot parts and low marking. Lower abrasion resistance. |
| Polyurethane (PU) | Moderate. Often below about 80 °C. | Wear resistant. Less suitable for hot parts. |
| Fluoroelastomer (FKM) | High. Often to roughly 200 °C. | Chemical resistance and high-temperature use. |

These ranges are approximate. Confirm them against supplier datasheets for the actual compound.

- **Vacuum level and flow:** Higher vacuum generates more holding force but needs a tighter seal. Porous or leaky parts need higher flow rather than higher vacuum.
- **Filtration:** Use inline filters to protect generators and valves from plastic dust and fines.
- **Monitoring:** Use vacuum switches or analog vacuum sensors to confirm part presence and detect leaks. Distinct thresholds can detect "part present", "no part", and "partial hold".
- **Reservoirs and check valves:** Help maintain hold during brief supply interruptions and reduce response time. Behavior varies by circuit design.
- **Release:** Use a controlled blow-off pulse to release parts cleanly and avoid sticking.

#### Mold Envelope Constraints

The EOAT must operate inside the mold opening, so geometry is the first design check:

- **Daylight and stroke:** The EOAT, arm, and part must fit between the open mold halves with margin. Typical designs keep a clearance margin, often on the order of 10–20 mm or more depending on the process [Inference, verify per machine and mold].
- **Tie-bar spacing:** The EOAT and any fixed hardware must clear the tie bars on entry and exit.
- **Ejector and core-pull motion:** The EOAT must not collide with ejectors, slides, or lifters, and the sequence must allow for their timing.
- **Entry direction:** Top-entry, side-entry, or in-mold entry depends on the machine and mold layout.
- **Cavity layout:** The EOAT must match cavity pitch, row count, and cooling or hot-runner geometry. Thermal expansion of the mold can shift cavity positions slightly, so some adjustability helps.

#### Hot Parts, Cosmetics, and Cleanroom

- **Temperature:** Many parts come out warm and can deform if gripped too hard or held too long. Use cooling air, soft cups, or form-fit nests to support the part.
- **Cosmetic parts:** Avoid contact with Class A or high-gloss surfaces. Use large soft cups on non-visible faces or form-fit nests with soft contact materials.
- **Static electricity:** Plastic parts can pick up dust or stick to tooling. Ionizers or antistatic materials can help.
- **Cleanroom and medical:** Use stainless or surface-treated materials, low-particulate seals, filtered exhaust, and ISO-class-appropriate designs. Medical molding often adds extra validation requirements.

#### In-Mold Labeling and Insert Loading

- **IML:** The EOAT picks a label from a magazine, holds it using vacuum or electrostatic charge, positions it in the cavity, and releases it. Label position accuracy, static management, and clean release are critical.
- **Insert loading:** The EOAT picks metal or plastic inserts and places them on locating pins or in pockets. Magnets or vacuum assist retention. Verify insert presence before the mold closes, because a missing or misplaced insert can cause mold damage.
- **Combined take-out and load:** A dual-function EOAT with one section for unloading and one for loading reduces total in-mold time.

#### Handling-Device-to-Machine Interface

The robot and molding machine exchange signals so the mold does not close on the robot:

- **EUROMAP 67 and EUROMAP 73:** Standardized hardwired electrical interfaces between injection molding machines and handling devices. Signals typically include mold-open position reached, a robot-in-mold-area-free signal that enables mold close, ejector and core-pull enables, and a reject or fault indication. Naming and details vary by revision, so verify against the current standard and the machine documentation.
- **SPI-style interfaces:** North American practice often follows SPI-defined robot-to-machine interface conventions, with similar signal sets. Verify the specific revision.
- **EUROMAP 77 (OPC UA):** An OPC UA-based interface for communication between injection molding machines and handling devices, enabling richer data exchange than discrete I/O. Verify the supported version and profile with the machine and robot vendors.
- **Safety:** Mold-area safety signals must be treated as safety functions and wired and validated accordingly.

### Force and Sizing Calculations

#### Friction Grip Force

For a friction grip with $n$ friction surfaces, coefficient of friction $\mu$, part mass $m$, motion acceleration $a$, and safety factor $S$, the normal force each jaw must apply is:

$$F_g = \frac{m\,(g + a)\,S}{\mu\,n}$$

where $g = 9.81\ \text{m/s}^2$. Use the largest acceleration along the load direction, including braking and emergency-stop deceleration. A form-fit grip needs less friction force, because geometry resists part motion.

#### Vacuum Holding Force

The theoretical holding force of one cup with effective area $A$ at gauge vacuum $\Delta P$ is:

$$F_v = \Delta P \cdot A,\qquad A = \frac{\pi d^2}{4}$$

In practice, apply a derating factor $\eta$ (for leakage, surface finish, cup deformation, and inclination), so the usable force per cup is $\eta F_v$. For a part held on a vertical surface so that the load acts parallel to the cup face (shear load), the required normal vacuum force must also account for friction:

$$\mu\,F_{v,total} \ge m\,(g + a)\,S$$

The required number of cups is the required force divided by the usable force per cup, rounded up.

#### Payload and Moment

The robot payload check includes the EOAT, the parts, and any accessories:

$$m_{total} = m_{EOAT} + n_{parts}\,m_{part}$$

The static moment at the wrist from a center of mass offset by distance $d$ is:

$$M = m_{total}\,g\,d$$

The inertia about the wrist axis is:

$$J = J_{cm} + m_{total}\,d^2$$

Compare these with the robot's rated wrist torque and inertia. Many robots derate allowable payload with center-of-mass offset, so use the manufacturer's load chart.

#### Worked Examples

**Example**

Two calculations: a lathe blank in a friction grip, and a molded part on vacuum cups.

```python
import math

G = 9.81  # m/s^2

def friction_grip_force_per_jaw(mass_kg, accel_ms2, mu, n_surfaces, safety):
    """Normal force each jaw must apply (N) for a friction grip."""
    return mass_kg * (G + accel_ms2) * safety / (mu * n_surfaces)

def vacuum_cups_required(mass_kg, accel_ms2, vacuum_kpa, cup_d_mm,
                         safety, mu=None, derate=0.7):
    """Return (usable force per cup, required force, cups needed).

    If mu is given, treat the load as a shear load on a vertical surface.
    """
    area_m2 = math.pi * (cup_d_mm / 1000.0) ** 2 / 4.0
    f_cup = vacuum_kpa * 1000.0 * area_m2 * derate
    load = mass_kg * (G + accel_ms2) * safety
    required = load / mu if mu else load
    return f_cup, required, math.ceil(required / f_cup)

def utilization(t_cut_s, t_swap_s):
    return t_cut_s / (t_cut_s + t_swap_s)

# 2.5 kg steel blank, 5 m/s^2, mu = 0.15, two jaws, safety factor 2
f_jaw = friction_grip_force_per_jaw(2.5, 5.0, 0.15, 2, 2.0)
print(f"Friction grip: {f_jaw:.1f} N per jaw")

# 0.4 kg molded part held on a vertical face, 10 m/s^2,
# -60 kPa, 30 mm cups, mu = 0.5, safety factor 4, derate 0.7
f_cup, req, n = vacuum_cups_required(0.4, 10.0, 60.0, 30.0, 4.0, mu=0.5)
print(f"Vacuum: {f_cup:.1f} N per cup, {req:.1f} N required, {n} cups")

# Machine utilization, single versus double gripper
print(f"Utilization single: {utilization(90, 18)*100:.1f} %, "
      f"double: {utilization(90, 9)*100:.1f} %")
```

**Output**

```text
Friction grip: 246.8 N per jaw
Vacuum: 29.7 N per cup, 63.4 N required, 3 cups
Utilization single: 83.3 %, double: 90.9 %
```

The vacuum example shows why derating matters. The theoretical force of about 42.4 N per cup falls to about 29.7 N usable, so three cups are needed where two might look sufficient on paper. Friction coefficients and derating factors depend on surfaces, contamination, and temperature, so validate them with trials.

### Mechanical Interface and Utilities

- **Robot flange:** Industrial robots commonly use the ISO 9409-1 flange pattern. Use dowel pins for repeatable orientation and match the pattern size to the robot.
- **Tool changers:** Automatic changers let one robot switch between EOATs, such as a gripper for raw blanks and a different one for finished parts, or different grippers for different mold sets. Consider locking-force margin, repeatability, utility pass-through, and added mass and length.
- **Pneumatic lines:** Provide separate lines for gripper open and close, vacuum, blow-off, and sealing air. Use properly sized tubing to keep response time short.
- **Electrical:** Use industrial connectors (commonly M8 or M12) for sensors and electric grippers. Provide strain relief and keep cable bend radii safe.
- **Cable management:** Use dress packs or routed hoses that survive wrist rotation without snagging in the machine.
- **Fieldbus and IO-Link:** Smart grippers, vacuum generators, and sensors increasingly use IO-Link (IEC 61131-9) for diagnostics and parameterization. Behavior varies by vendor.

### Sensing and Control

Common sensing functions:

- **Gripper position (open, closed, intermediate):** Magnetic reed or Hall sensors, or integrated feedback in electric grippers.
- **Part presence:** Gripper stroke between thresholds, vacuum level thresholds, inductive or optical sensors, or air-gauge back-pressure.
- **Part seated in fixture or chuck:** Air gauge, proximity switch, chuck jaw position, or clamp pressure feedback.
- **Collision detection:** Compliance-unit trip sensors, robot current or torque monitoring, or force/torque sensors.
- **Condition monitoring:** Cycle counters, vacuum leak trends, and gripper force or stroke trends help predict wear.

(Illustration: typical cell handshake between robot, cell controller, and CNC machine.)

```mermaid
sequenceDiagram
    participant R as Robot
    participant C as Cell controller
    participant M as CNC machine
    M->>C: Cycle complete
    C->>M: Request door open
    M-->>C: Door open confirmed
    C->>R: Start exchange
    R->>M: Enter and grip finished part
    R->>M: Request chuck open
    M-->>R: Chuck open confirmed
    R->>R: Withdraw finished part and index to raw blank
    R->>M: Insert raw blank
    R->>M: Request chuck close
    M-->>R: Chuck clamped and part seated
    R->>R: Release and retreat outside work zone
    R-->>C: Robot clear
    C->>M: Close door and start cycle
```

Typical interface signals for CNC tending include door open/close, chuck or vise open/close and clamped status, cycle start, machine ready, and an air-blow or coolant-wash request. The exact signals vary by machine builder, and many cells use M-codes or fieldbus bits mapped by the integrator.

### Safety and Fail-Safe Design

- **Loss of air or vacuum:** A gripper that opens on air loss can drop a part into the machine or onto personnel. Use spring-assisted or self-locking grippers, check valves, and vacuum reservoirs where drops are hazardous. Evaluate hold time for the specific design.
- **Loss of power:** Electric grippers with non-back-drivable mechanisms or brakes can retain parts. Confirm behavior for the specific model.
- **Stored energy:** Pressurized or spring-loaded elements can move when disconnected. Include lockout and venting procedures.
- **Pinch and crush hazards:** Guard or limit gripper force and speed where people may reach. Collaborative applications need a risk assessment covering the EOAT and workpiece, not only the robot.
- **Machine-robot interlocks:** The machine door, spindle, and chuck must be interlocked with the robot's position so the spindle cannot start while the robot is inside. In molding, the mold must not close while the EOAT is in the mold area.
- **Standards:** Relevant standards include ISO 12100 (risk assessment principles), ISO 10218 (industrial robot safety), and machine-specific standards. Editions change, so verify the current versions and local regulations.
- **Sharp tooling:** Cover needles, nozzles, and sharp edges.

### Design Workflow

```mermaid
flowchart TD
    A["Define part family, material, and tolerances"] --> B["Identify process: CNC lathe, CNC mill, or molding"]
    B --> C["Choose grip principle: friction, form-fit, vacuum, magnetic, internal"]
    C --> D["Size force with acceleration and safety factor"]
    D --> E["Check envelope: door opening, daylight, tie-bar spacing"]
    E --> F{"Cycle time target met?"}
    F -- "No" --> G["Add second gripper, reduce mass, shorten strokes"]
    G --> D
    F -- "Yes" --> H["Add sensing, purge air, and fail-safe holding"]
    H --> I["Define machine interface and interlocks"]
    I --> J["Validate: dry run, trial parts, endurance run"]
```

### Technology Selection Guide

| Situation | Recommended EOAT approach |
| --- | --- |
| Round bar blanks for a lathe, high volume | Pneumatic 3-finger or parallel gripper with double-gripper layout, blow-off nozzle, and compliance unit. |
| Mixed small-batch parts on a CNC | Electric servo gripper with quick-change jaws, possibly on a cobot. |
| Prismatic blanks into a vise | Parallel gripper with serrated jaws or form-fit nest, with seat verification. |
| Hollow rings or sleeves | Internal expanding gripper. |
| Flat steel plates | Magnetic or vacuum gripper, with chip-aware cleaning. |
| Flat, smooth molded lids | Flat vacuum cups on a lightweight frame with vacuum monitoring. |
| Curved molded parts | Bellows cups or form-fit nests. |
| Sprue and runner removal | Sprue gripper on a dedicated sprue picker. |
| Soft elastomer parts | Needle gripper, if marking is acceptable. |
| Cosmetic high-gloss parts | Soft form-fit nest with contact on non-visible faces. |
| IML or insert loading | Dedicated loading section with electrostatic or vacuum retention and placement verification. |

### Commissioning Checklist

1. Verify the EOAT mass, center of mass, and payload data entered in the robot controller.
2. Dry-run all motions at reduced speed with no part, checking collisions with the door, chuck, tools, mold halves, ejectors, and tie bars.
3. Confirm that air, vacuum, and electrical connections are secure and that fail-safe behavior works as designed.
4. Calibrate sensors, including gripper position, vacuum thresholds, and seat detection.
5. Run with trial parts at low speed, then ramp to production speed.
6. Validate all machine interlocks and safety signals, including loss-of-signal and emergency stop cases.
7. Run an endurance trial and record drop events, vacuum trends, jaw wear, and cycle-time stability.
8. Document the setup parameters, spare parts, and changeover procedure.

### Maintenance and Troubleshooting

**Maintenance considerations**

- Inspect jaws, cups, and seals regularly. Wear intervals vary with duty, abrasives, and temperature.
- Clean or replace vacuum filters and check ejector performance.
- Check gripper stroke, backlash, and lubrication as the manufacturer specifies.
- Check blow-off nozzle alignment and clogging.
- Verify sensor mounting and cable condition.
- Keep spare jaws, cups, and sensors on hand for critical cells.

| Symptom | Likely causes | Typical remedies |
| --- | --- | --- |
| Part drops during transfer | Insufficient grip force or vacuum, worn jaws or cups, contamination, or excessive acceleration. | Recalculate force with the real acceleration, replace wear parts, clean surfaces, and reduce acceleration. |
| Part not fully seated in chuck | Chips on the seat, misalignment, or too little compliance. | Add or tune blow-off, improve lead-in chamfers, and adjust compliance. |
| Vacuum level drops over time | Clogged filter, worn cups, or leaking fittings. | Replace filters and cups, and leak-test the circuit. |
| Marks on cosmetic surface | Cup contact on visible face, high vacuum, or hard cup material. | Move contact to hidden faces, use soft or larger cups, and lower vacuum. |
| Gripper slow or sticking | Contamination, worn seals, low air pressure, or lack of lubrication. | Clean, replace seals, check supply pressure, and relubricate if required. |
| Cycle time too long | Heavy EOAT, long strokes, or a single-gripper sequence. | Reduce mass, shorten motion paths, and consider a double gripper. |
| Intermittent part-present faults | Sensor misalignment, a marginal vacuum threshold, or coolant or plastic fines. | Re-tune thresholds, clean sensors, and protect sensing points. |
| Mold or machine collision | Incorrect envelope, timing error, or signal fault. | Recheck EOAT dimensions, interlocks, and signal sequence, and use compliance or collision sensors as protection. |

Symptoms and remedies vary with the specific machine, tooling, and process, so treat this table as a starting point for diagnosis.

### Emerging Practices

- **Smart end-effectors:** Electric grippers and vacuum generators with integrated sensing and IO-Link diagnostics support condition monitoring and automatic recipe changeover.
- **Vision-guided loading:** Cameras and bin-picking let a robot load randomly presented blanks, which places new demands on gripper geometry and approach clearances.
- **Additive-manufactured jaws and nests:** Custom, lightweight geometries cut lead time and mass, but strength, wear, and thermal behavior should be validated.
- **Flexible multi-part-family tooling:** Quick-change fingers and adaptive jaws reduce changeover time in high-mix environments.
- **OPC UA-based interfaces:** Richer data exchange between molding machines and handling devices supports traceability and automated setup, depending on vendor support.

**Conclusion**

Machine tending end-effectors succeed when the grip principle, geometry, sensing, and machine interface are designed together around the cycle. In CNC tending, a robust gripper with well-designed jaws, a double-gripper exchange, contamination control, compliant insertion, and seat verification delivers high spindle utilization. In injection molding, lightweight modular EOAT with well-monitored vacuum or mechanical gripping, fit to the mold envelope, and a reliable handshake with the machine give fast, safe take-out. In both cases, force and vacuum sizing must include dynamic loads and derating, and fail-safe behavior must be planned for loss of air, vacuum, or power. Validate every assumption with trials on the real part and machine.

**Related Topics**

- Vacuum Gripper Design and Vacuum Generator Sizing
- Parallel and Concentric Gripper Mechanics and Force Calculation
- Quick-Change Tool Changers and Compliance Devices
- Jaw and Finger Design, Including Additive-Manufactured Fingers
- Part Presence and Seat Verification Sensing
- Robot-to-Machine Interfaces: EUROMAP 67, EUROMAP 73, EUROMAP 77 (OPC UA), and CNC Door/Chuck Handshakes
- Collaborative Robot Machine Tending and ISO 10218 / ISO/TS 15066 Safety
- In-Mold Labeling and Insert Loading Tooling
- Sprue Pickers and Cartesian Take-Out Robot Kinematics
- Lights-Out Manufacturing Cells and Part Buffering
- Safety Standards and Risk Assessment for Robotic Machine Tending