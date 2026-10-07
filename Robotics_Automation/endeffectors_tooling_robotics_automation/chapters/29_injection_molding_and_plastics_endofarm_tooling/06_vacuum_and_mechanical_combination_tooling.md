## Vacuum and Mechanical Combination Tooling


### Overview

**Vacuum and mechanical combination tooling** is end-of-arm tooling (EOAT) that uses two or more holding principles on the same tool to handle a single part or a mixed set of items. The most common pairing is **vacuum cups** (suction on a smooth or gently curved surface) with **mechanical grippers** (jaws, fingers, hooks, pins, or shape-fit nests that clamp, hook, or support the part). Other combinations add **magnetic**, **needle**, or **electrostatic** holding to the same frame.

Combination tooling exists because no single holding method covers every case in injection molding automation:

- **Vacuum alone** fails on parts with porous, textured, or oily surfaces, parts that are too small or too curved to seal, and parts that are still soft and dimple under suction.
- **Mechanical gripping alone** can mark cosmetic surfaces, needs access around the part, and may not fit tightly packed cavities.
- **Combining them** provides redundancy, extra stability against torque and tipping, and the ability to handle the part and its feed system (or parts and inserts) in a single mold entry.

Typical applications include:

- **Part plus sprue/runner:** cups hold the molded parts while a jaw gripper holds the sprue or runner.
- **Large or heavy parts:** cups carry the main load and mechanical supports or clamps resist rotation and sideways forces.
- **Parts with mixed surfaces:** cups on a flat panel, hooks or clips on edges, locating pins in holes.
- **Dual-function loading and unloading:** one side unloads finished parts (vacuum or mechanical), the other loads inserts (mechanical or magnetic) or labels (vacuum or electrostatic).
- **Safety-critical holds:** vacuum as the primary hold, with a mechanical catch that prevents a drop on air loss.

**Key Points**

- The combination should assign each method the job it does best: vacuum for **supporting and carrying** a surface, mechanical elements for **locating, resisting shear and torque, and providing fail-safe retention**.
- Each added method adds **mass, plumbing, sensing, and timing complexity**. Use the simplest combination that meets the requirement.
- Sequencing matters: the order of vacuum on, gripper close, ejector forward, and release determines whether the part is captured cleanly or fought over by two holding systems.
- Presence verification must cover **every holding element that matters**, because a single missed hold can crush the mold.
- Values and behaviors are typical. Verify against datasheets, mold drawings, and trials on real parts.

---

### When to Combine Methods

| Situation | Problem With Single Method | Combination Solution |
| --- | --- | --- |
| Heavy or large part | Vacuum cups alone tip or slip under acceleration | Cups carry the load, mechanical stops or clamps resist shear and rotation |
| Textured or slightly porous surface | Poor seal, leakage | Mechanical clamp or hook on an edge, with cups assisting where sealing is possible |
| Curved or irregular part | Cups cannot seal everywhere | Shape-fit nest or fingers locate the part, cups provide hold on the best surface |
| Cosmetic surface on one side | Clamping marks the surface | Vacuum on the hidden side, mechanical support only on non-visible areas |
| Part with sprue/runner attached | Different geometry for each | Cups on parts, jaw gripper on sprue |
| Parts that can drop and harm the mold | Loss of vacuum drops the part | Mechanical catch, hook, or support that retains the part on air loss |
| Part and insert in the same cycle | Different holding needs | Vacuum for parts, mechanical or magnetic holding for inserts |
| Soft or warm part | Clamping deforms it, vacuum dimples it | Distributed support with low-vacuum cups and soft mechanical contact |

---

### Combination Architectures

**1. Parallel hold on the same part (redundant or load-sharing)**

Both vacuum and mechanical elements contact the same part and share the load. Used for heavy, large, or high-acceleration handling, and where a drop is unacceptable.

**2. Functional split on the same part (locate plus carry)**

Mechanical elements (pins, fingers, nests) **locate** the part in a fixed position while vacuum **holds** it against the locators. This is common in precise placement tasks such as insert and label loading.

**3. Split by item (different methods for different objects)**

Parts are held by vacuum, sprues or runners by jaws, inserts by magnets or pins. Each element works independently, and the tool shares a frame and a common controller.

**4. Staged hold (one method hands off to another)**

Vacuum captures the part at the mold, then a mechanical gripper takes over for transport, or the reverse. This adds time and complexity, so it is usually reserved for tough handling problems.

**5. Fail-safe catch**

A passive or spring-loaded mechanical element (a lip, hook, or cradle) sits under or beside the part. Under normal operation vacuum holds the part. On air or power loss, the catch prevents the part falling into the mold.

```mermaid
flowchart TD
    A["Part and handling requirement"] --> B{"Vacuum alone reliable?"}
    B -- "Yes" --> V["Vacuum-only tool"]
    B -- "No" --> C{"Mechanical alone reliable?"}
    C -- "Yes" --> M["Mechanical-only tool"]
    C -- "No" --> D{"Main problem?"}
    D -- "Load / shear / tipping" --> E["Parallel hold: cups + clamps or stops"]
    D -- "Placement accuracy" --> F["Locate + carry: pins/nests + vacuum"]
    D -- "Mixed items (part + sprue + insert)" --> G["Split by item: cups + jaw gripper + pin/magnet"]
    D -- "Drop on air loss unacceptable" --> H["Fail-safe catch + vacuum"]
```

---

### Combination Tool Anatomy (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif" font-size="12">
<title>Combination EOAT Layout (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Combination EOAT Layout (svg_diagram)</text>
<rect x="270" y="34" width="100" height="26" fill="#cfd8dc" stroke="#455a64" />
<text x="320" y="52" text-anchor="middle">Robot flange</text>
<rect x="100" y="60" width="440" height="22" fill="#90a4ae" stroke="#37474f" />
<text x="320" y="76" text-anchor="middle">Main tooling plate with vacuum manifold and air manifold</text>
<polygon points="150,82 190,82 180,120 160,120" fill="#4fc3f7" stroke="#0277bd" />
<polygon points="250,82 290,82 280,120 260,120" fill="#4fc3f7" stroke="#0277bd" />
<text x="220" y="140" text-anchor="middle" fill="#0d47a1">Vacuum cups</text>
<rect x="130" y="150" width="180" height="40" fill="#ffcc80" stroke="#e65100" />
<text x="220" y="175" text-anchor="middle">Molded part</text>
<rect x="380" y="82" width="50" height="50" fill="#a5d6a7" stroke="#2e7d32" />
<text x="405" y="150" text-anchor="middle" fill="#1b5e20">Jaw gripper</text>
<rect x="396" y="132" width="18" height="50" fill="#fff59d" stroke="#f9a825" />
<text x="405" y="198" text-anchor="middle">Sprue</text>
<rect x="470" y="82" width="12" height="70" fill="#ce93d8" stroke="#6a1b9a" />
<text x="476" y="170" text-anchor="middle" fill="#4a148c">Locating pin</text>
<rect x="80" y="150" width="40" height="12" fill="#ef9a9a" stroke="#c62828" />
<text x="100" y="180" text-anchor="middle" fill="#b71c1c">Catch lip</text>
<rect x="60" y="230" width="520" height="30" fill="#e0e0e0" stroke="#616161" />
<text x="320" y="250" text-anchor="middle">Sensors: vacuum switch, gripper position, part-present</text>
<text x="320" y="290" text-anchor="middle" fill="#37474f">Vacuum carries the part, jaw holds the sprue, pin locates, catch lip retains on air loss</text>
</svg>

---

### Force and Load Analysis

#### Required Holding Force

For a part of mass $m$ handled at peak acceleration $a$ with safety factor $SF$, the total required holding capability (vertical case) is:

$$F_{req}=m\,(g+a)\cdot SF$$

#### Load Sharing Between Methods

When vacuum and mechanical elements share the load, the combined capacity is approximated by summing contributions, with a **derating factor** for each:

$$F_{total}=\eta_{v}\,F_{vac}+\eta_{m}\,F_{mech}\ge F_{req}$$

where $\eta_{v}$ and $\eta_{m}$ are derating factors (0 to 1) accounting for leakage, wear, misalignment, and uneven load sharing. [Inference] Parallel holds rarely share loads evenly, because stiffness and contact timing differ. For safety-critical designs, size **each method alone** to carry the load, then treat the combination as redundancy rather than counting on both.

**Vacuum contribution:**

$$F_{vac}=n_{c}\,\Delta P\,A_{c}$$

where $n_{c}$ is the number of cups, $\Delta P$ is the vacuum differential, and $A_{c}$ is the effective sealed area per cup.

**Mechanical contribution (friction clamp):**

$$F_{mech}=\mu\,F_{clamp}\,n_{f}$$

where $\mu$ is the friction coefficient, $F_{clamp}$ is the clamp force per face, and $n_{f}$ is the number of friction faces.

**Example**

A part has $m=0.50\ \text{kg}$, peak acceleration $a=20\ \text{m/s}^2$, and $SF=2$:

$$F_{req}=0.50\,(9.81+20)\cdot 2\approx 29.8\ \text{N}$$

Vacuum: two 30 mm cups at 50 kPa vacuum differential, with $A_{c}\approx 7.07\times10^{-4}\ \text{m}^2$:

$$F_{vac}=2\times 50{,}000\times 7.07\times10^{-4}\approx 70.7\ \text{N}$$

Mechanical: two rubber-faced fingers at $F_{clamp}=15\ \text{N}$ each, $\mu=0.4$, $n_{f}=2$ faces:

$$F_{mech}=0.4\times 15\times 2=12\ \text{N}$$

Combined with $\eta_{v}=0.6$ and $\eta_{m}=0.7$:

$$F_{total}=0.6\times 70.7+0.7\times 12\approx 42.4+8.4=50.8\ \text{N}$$

**Output:** About 50.8 N available against 29.8 N required, a margin of about 1.7 times. Vacuum alone (42.4 N after derating) already exceeds the requirement, so the mechanical fingers serve mainly as **locating and anti-rotation elements and a backup**, not as the primary holder. If the design must survive complete vacuum loss, the fingers would need to carry 29.8 N on their own, which they cannot at 8.4 N. In that case, increase finger clamp force or add a mechanical catch.

#### Torque and Tipping

Off-center parts create a moment about the cup axis. For a part whose center of mass is offset by distance $d$ from the cup center:

$$M=m\,(g+a)\,d$$

A single cup resists moment only through its seal geometry, which is weak. Use **two or more cups spread apart**, or add a mechanical locator that resists rotation. The resisting moment from two cups separated by distance $s$ is approximately:

$$M_{res}\approx F_{cup}\cdot s$$

[Inference] This is a simplified couple model assuming the cups act as vertical holders with the part rigid. Actual capacity depends on cup compliance and part stiffness.

#### Shear Loading

For horizontal acceleration, vacuum holds mainly by friction between cup and part:

$$F_{shear,cap}=\mu\,F_{normal}$$

Because $\mu$ for rubber on plastic is often 0.3 to 0.6 [Inference: surface condition dependent], a cup that easily lifts a part may still slide under lateral acceleration. Mechanical **side stops or locating pins** remove this limitation by taking lateral load as direct contact.

---

### Sequencing and Timing

Combination tools must coordinate multiple actions. A typical sequence for parts plus sprue:

1. Robot enters the open mold.
2. **Vacuum on** as cups approach contact (pre-vacuum builds pressure drop before contact).
3. **Ejector forward**, pushing parts onto the cups, and the sprue ejector lifts the sprue into the gripper's reach.
4. **Jaw gripper closes** on the sprue.
5. **Confirm holds:** vacuum level above threshold and gripper position consistent with sprue present.
6. **Ejector back**, robot exits.
7. **Mold area free** signal is given only after confirmation.
8. Outside the mold: part released (vacuum off plus blow-off), sprue released (gripper opens) at separate drop positions or in sequence.

**Conflict avoidance**

- Do not clamp a part with mechanical fingers **while the ejector is still pushing it** unless the clamp moves with the part.
- Avoid pulling vacuum on a part still held by a mechanical element in a way that stresses it (the two methods should not fight each other).
- Release order matters: if vacuum releases first, a partially clamped part may tilt; if the clamp releases first, the part may slip off the cups. Choose the order to match the part geometry, and verify in trials.

```mermaid
flowchart TD
    A["Mold open end position"] --> B{"Interlocks OK?"}
    B -- "No" --> Z["Hold outside mold, alarm"]
    B -- "Yes" --> C["Robot enters mold"]
    C --> D["Vacuum ON (pre-vacuum on approach)"]
    D --> E["Ejector forward, part meets cups"]
    E --> F["Jaw gripper closes on sprue / mechanical clamp closes"]
    F --> G{"Vacuum OK AND gripper position OK AND part-present OK?"}
    G -- "No" --> Y["Retry once or stop, alarm"]
    G -- "Yes" --> H["Ejector back, robot exits"]
    H --> I["Signal mold area free, mold closes"]
    H --> J["Move to deposit position"]
    J --> K["Release sequence: clamp open, vacuum OFF + blow-off"]
    K --> L["Release confirmed, return to standby"]
```

**Timing budget (illustrative, 2-cavity mold with sprue):**

| Phase | Time (s) | Notes |
| --- | --- | --- |
| Entry | 0.45 | Servo vertical stroke |
| Pre-vacuum + contact | 0.15 | Overlapped with final approach |
| Ejector forward + sprue lift | 0.25 | Overlapped with grip |
| Jaw close + confirm | 0.15 | Pneumatic gripper, position sensor |
| Exit | 0.45 | Starts after all holds confirmed |
| **Approx. in-mold total** | **~1.45** | Compare against mold-open dwell |

In-mold time must satisfy:

$$t_{entry}+t_{grip}+t_{eject}+t_{exit}\le t_{window}$$

Adding mechanical elements typically adds grip-confirm time and may add a rotation or reposition step.

---

### Vacuum Circuit Design for Combination Tools

- **Zoned vacuum:** Separate circuits for cups serving different parts, so one leak does not collapse the others.
- **Per-circuit pressure switches** or analog vacuum sensors to confirm each hold.
- **Check valves** per cup or group, so a failed cup does not drop the rest.
- **Small internal volume:** Short tubing and compact manifolds improve response.
- **Blow-off** (short air pulse) at release, with a timer tuned to the part mass.
- **Vacuum reservoir plus check valve** to hold vacuum briefly on air loss, giving time for a controlled stop.
- **Filtering** of the vacuum line to protect generators from resin dust.

Evacuation time estimate:

$$t_{evac}\approx\frac{V}{Q}\ln\!\left(\frac{p_{0}}{p_{t}}\right)$$

[Inference] This is a lower bound, because real generators lose flow as vacuum deepens. Verify by measurement.

### Pneumatic and Mechanical Actuation

- **Gripper selection:** Parallel grippers for centering on symmetric features, angular grippers for compact envelopes. Check force versus air pressure and versus finger length, because force often drops as finger length increases.
- **Fail-safe grip:** Spring-closed or lock-on-air-loss grippers hold the part when air is lost. Decide the preferred failure state for each function.
- **Valve placement:** Mount valves close to actuators to shorten response time.
- **Speed control:** Flow control valves on cylinders limit shock and bounce.
- **Position sensing:** Magnetic reed or Hall sensors on grippers report open, closed, and intermediate positions. An intermediate position often indicates a part is held.
- **Compliance:** Spring-loaded fingers, floating mounts, or lead-in chamfers absorb small misalignments between the tool and the part.
- **Electric grippers:** Servo or stepper-driven grippers offer programmable force, stroke, and speed and feedback on width, which supports verification and gentle handling. [Inference] They are heavier and costlier than pneumatic grippers, so check payload impact.

---

### Mechanical Design: Mass, Stiffness, and Layout

The EOAT counts against the robot's rated payload:

$$m_{EOAT}+m_{parts}\le m_{rated}$$

Combination tools are heavier than single-method tools because they carry extra actuators, valves, manifolds, and sensors. Evaluate:

- **Moment loads** at the wrist and arm tip, especially for off-center grippers.
- **Center of mass location**, kept near the flange axis when possible.
- **Stiffness**, via the cantilever deflection estimate:

$$\delta=\frac{F L^{3}}{3 E I}$$

**Example**

An aluminum bar arm $L=250\ \text{mm}$, section 30 mm by 12 mm bending about the thin axis, $I=\frac{30\cdot 12^{3}}{12}=4320\ \text{mm}^4$, $E=69{,}000\ \text{N/mm}^2$, tip load $F=30\ \text{N}$:

$$\delta=\frac{30\cdot 250^{3}}{3\cdot 69{,}000\cdot 4320}\approx 0.52\ \text{mm}$$

**Output:** About 0.5 mm of deflection. Acceptable for loose-fit nests, but borderline for tight-tolerance pins. Increase depth, shorten the arm, or add a rib if alignment is critical.

- **Natural frequency:** A lighter, stiffer tool settles faster after stops:

$$f_{n}=\frac{1}{2\pi}\sqrt{\frac{3EI}{L^{3}\,m_{eff}}}$$

- **Adjustability:** Slotted plates, slide-and-clamp brackets, and graduated scales allow repositioning for different molds without rebuilding the tool.
- **Quick-change coupling:** Locating pins and keyed pneumatic and vacuum couplings give repeatable changeovers.
- **Materials:** Aluminum plates and extrusion for frames, hardened steel for jaw faces and wear surfaces, carbon fiber for long light arms, 3D-printed polymers for prototype nests (check temperature and stiffness limits near hot molds).

---

### Contact Surfaces and Part Care

- **Distribute contact:** Contact pressure $p=F/A$ should stay below the part's yield strength at its current temperature. Warm parts mark and deform easily.
- **Soft interfaces** (silicone, PU) for mechanical pads on cosmetic or warm parts. Hard serrated faces for sprues and runners, where marks are irrelevant.
- **Avoid mold-release and oil contamination** on contact faces, which lowers $\mu$ and seal quality.
- **Minimum necessary vacuum:** High vacuum on thin or warm walls causes dimples and sink marks.
- **Static control:** Ionizers reduce part cling and dust attraction, especially with thin films and small parts.
- **Wear management:** Abrasive resins (glass-filled, mineral-filled) wear cups and pads quickly. Schedule replacement as sets.

---

### Sensing and Interlocks

Because combination tools have several holding elements, define what "held" means:

| Element | Verification Method |
| --- | --- |
| Vacuum cup group | Pressure switch or analog vacuum threshold |
| Jaw gripper on sprue | Position sensor (intermediate = holding), plus optional presence sensor |
| Locating pin / nest | Proximity or fiber-optic sensor confirming part seated |
| Magnetic hold | Hall or proximity sensor on the held item |
| Catch lip / support | Often passive, verified by the part-present sensor |
| Whole tool | Combined "all holds confirmed" logic before mold-area-free |

**Logic rules**

- **AND logic** for critical holds: all required elements must confirm before the mold area is declared free.
- **Retry policy:** At most one retry for some processes, and stop on repeated failures.
- **Release verification:** Confirm parts left the tool at the deposit position, so a stuck part is not carried back into the mold.
- **Diagnostics:** Log which element failed. Distinguishing vacuum failure from gripper failure speeds troubleshooting.

Typical machine-robot interfaces include **Euromap 12**, **Euromap 67 / 67.1**, **Euromap 73**, and **SPI AN-102**. [Inference] Signal assignments depend on the standard version and the machine builder, so confirm against the interface manual.

---

### Safety Considerations

- **Mold protection:** A dropped or retained item in the mold can destroy it on closing. Part-present verification is a critical safety function.
- **Stored energy and fail-safe states:** Define the behavior on loss of air, vacuum, or power for each element. Use check valves, reservoirs, spring-closed grippers, and mechanical catches deliberately.
- **Pinch and crush points:** Combination tools add moving fingers and clamps, creating pinch points between fingers, between the tool and mold, and at rotating heads.
- **Hot surfaces:** Parts and sprues are hot, so guard and label.
- **Pneumatic hazards:** Vent and lock out stored pressure before maintenance. Blow-off air can eject debris.
- **Electrostatic and magnet hazards** where used (ionizer high voltage, strong magnet pinch and interference).
- **Applicable standards (verify current editions):** ISO 10218-1/-2, ISO 13849-1, ISO 20430, ANSI/PMMI B151.1, and ISO 4414 (pneumatic fluid power safety).

---

### Design Workflow

1. **Collect inputs:** part drawings, surfaces and critical zones, mold layout and open stroke, ejector map, machine and robot data, cycle target.
2. **Identify what each method must do:** carry, locate, resist shear, retain on air loss, handle sprue or insert.
3. **Choose the combination architecture** (parallel, locate plus carry, split by item, staged, or catch).
4. **Size each method alone,** then size combined capacity with derating.
5. **Lay out the tool,** checking envelope, ejector clearance, balance, and mass.
6. **Design the vacuum and pneumatic circuits,** with zoning, check valves, and fail-safe states.
7. **Define the sequence and release order,** avoiding conflicts between methods.
8. **Plan sensing and interlocks,** with AND logic for critical holds.
9. **Prototype and tune,** often with 3D-printed brackets first.
10. **Validate:** extended runs, deliberate faults (loss of vacuum, loss of air, missed sprue), and confirmation that the mold cannot close in those cases.

---

### Common Failure Modes and Troubleshooting

| Symptom | Likely Causes | Typical Countermeasures |
| --- | --- | --- |
| Part slides sideways on cups during travel | Insufficient friction, high lateral acceleration | Add side stops or locating pins, reduce acceleration, change cup type |
| Part rotates about the cup | Single cup, off-center load | Add a second cup, add an anti-rotation locator |
| Vacuum and gripper compete, part distorted | Poor sequencing, over-constrained part | Retime actions, add compliance, release one method before the other |
| Part released unevenly, tilts and drops | Release order wrong | Release the supporting element last, add blow-off, adjust timing |
| Part not detected as held, though gripped | Sensor misaligned, wrong threshold | Re-aim sensors, recalibrate vacuum threshold, verify gripper intermediate position |
| Marks at mechanical contact points | Hard pads, high clamp force, hot part | Softer pads, lower force, larger area, longer cooling |
| Dimples under cups | High vacuum on warm, thin wall | Lower vacuum, larger or softer cups, longer cooling |
| Sprue slips or is missed | Misaligned gripper, ejector timing off | Realign, adjust timing, refit jaw faces |
| Dropped part on air loss | No fail-safe design | Add check valves, vacuum reservoir, spring-closed gripper, mechanical catch |
| Tool bounce, mis-picks | Excess mass, low stiffness | Lighten and stiffen the tool, tune acceleration |
| Intermittent faults | Dirt, vibration, loose fittings | Clean and re-aim sensors, secure mounting, re-torque fittings |
| Cycle time too long | Sequential actions, long vacuum lines | Overlap actions, shorten lines, upgrade generators |

---

### Maintenance and Best Practices

- **Inspect cups and pads** on a schedule, and replace as sets for consistent performance.
- **Check gripper seals, guides, and finger wear.** Re-torque fasteners after initial runs and periodically.
- **Clean or replace vacuum filters** and verify generator performance.
- **Verify sensor aim and thresholds** after any mold or tool change.
- **Document each setup:** cup positions, gripper stroke and force, vacuum levels, timings, and release order per mold.
- **Use quick-change features** with keyed couplings to prevent cross-connection.
- **Test the safety chain** periodically, including simulated loss of vacuum and air.
- **Standardize components** across tools to reduce spares and training.
- **Review the need for each method** after trials. If one method turns out to be redundant, removing it reduces mass, cost, and failure points.

**Conclusion**

Vacuum and mechanical combination tooling uses each holding method where it is strongest: vacuum to carry surfaces gently and quickly, mechanical elements to locate, resist shear and torque, handle sprues and inserts, and retain parts when power or air is lost. The design challenges are weight, sequencing, avoiding conflicts between methods, and confirming every critical hold before the mold closes. A sound design assigns a clear role to each element, sizes critical methods independently where redundancy matters, defines fail-safe states deliberately, and validates behavior under fault conditions on real parts.

**Related Topics**

- Take-out robot tooling for molded parts
- Sprue and runner picker design
- In-mold labeling and insert loading tooling
- Fail-safe pneumatic and vacuum circuit design
- Electric and servo grippers for molding automation
- Vacuum generation: venturi ejectors vs. central pumps
- Part-present sensing and quality gating
- Lightweight EOAT design with additive manufacturing and carbon composites
- Machine-robot interfaces: Euromap 12/67/73 and OPC UA
- Safety design for molding automation under ISO 10218 and ISO 13849