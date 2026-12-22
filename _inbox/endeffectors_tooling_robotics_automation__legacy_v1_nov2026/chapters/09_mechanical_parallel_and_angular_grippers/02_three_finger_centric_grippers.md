## Three Finger Centric Grippers


### Overview

A **three finger centric gripper** (also called a **3-jaw centering gripper** or **3-jaw concentric gripper**) is a mechanical end-effector with three jaws spaced 120° apart around a common axis. All three jaws move **radially and simultaneously** toward (or away from) that axis, driven by a single actuator through a coupling mechanism. Because the motion is synchronized, the part is forced onto the gripper axis regardless of its diameter within the stroke range. This is called **self-centering** or **concentric clamping**.

The kinematics are the same idea as a lathe chuck: three jaws, one common center. The gripper is the standard choice for round or roughly round parts.

In end-effector and tooling work, three finger centric grippers are used for:

- Machine tending of turned parts, shafts, discs, flanges, and rings
- Handling of cylindrical workpieces such as tubes, bottles, cans, and caps
- Internal gripping of bores, sleeves, and hollow parts
- Assembly of round components where axial alignment matters
- Laboratory and medical handling of vials, tubes, and cylindrical containers
- Tool and electrode handling where the axis of the part must be controlled

**Key Points**

- Three contact points define a **unique stable planar position**, so a round part is both centered and held without over-constraint.
- The part axis coincides with the gripper axis, so **concentricity** is a built-in property of the mechanism, not a result of robot accuracy alone.
- Grip force is shared among three jaws, which gives good holding of round parts with a **lower contact stress per jaw** than a two-jaw design of the same total force.
- The main limits are part geometry (round or three-fold-symmetric shapes work best), larger body size for a given stroke, and a more complex mechanism and higher cost than a two-finger parallel gripper.

### Prerequisite Concepts

Each of these ideas is used in later sections.

1. **Radial direction**: a direction pointing straight toward or away from a central axis. Three jaws at 120° spacing each move along such a direction.
2. **Self-centering**: a mechanism whose symmetric motion forces the part center onto the mechanism axis.
3. **Force fit versus form fit**: a *force fit* holds the part by friction from clamping force. A *form fit* holds it by matching geometry (for example, a step or groove on the part).
4. **Friction**: the maximum friction force is $F_f = \mu N$, with $\mu$ the coefficient of friction and $N$ the normal force.
5. **Moment (torque) of a force**: $M = F\,d$, with $d$ the perpendicular distance from the line of force to the pivot.
6. **V-contact on a cylinder**: where a flat or V-shaped jaw touches a cylinder, the contact normal is not along the jaw motion direction in all geometries; for jaws that touch at points on the cylinder, the normal points toward the cylinder center.
7. **Static determinacy**: three contact points on a circle give a unique equilibrium for a symmetric load. A fourth jaw would not make all four contact simultaneously unless the part is perfectly round.
8. **Safety factor**: a multiplier applied to a required force to cover uncertainty.

### Concrete Picture First

Place a coin on a table and push toward it from three directions at once with three pencils spaced evenly around it. However the coin started, it slides until all three pencils touch it, and then its center sits exactly at the middle of the three pencils. A three finger centric gripper does this with three rigid jaws, and holds the part there.

(svg_diagram) Layout seen from the part axis:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" font-family="sans-serif" font-size="13">
<title>Three Finger Centric Gripper, Axial View (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Three Finger Centric Gripper, Axial View (svg_diagram)</text>
<circle cx="320" cy="215" r="150" fill="none" stroke="currentColor" stroke-width="2" />
<text x="320" y="385" text-anchor="middle" fill="currentColor">Gripper body</text>
<circle cx="320" cy="215" r="55" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="320" y="219" text-anchor="middle" fill="currentColor">Part</text>
<rect x="305" y="105" width="30" height="45" fill="none" stroke="currentColor" stroke-width="2" />
<text x="320" y="96" text-anchor="middle" fill="currentColor">Jaw 1</text>
<line x1="320" y1="62" x2="320" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#ta)" />
<g transform="rotate(120 320 215)">
<rect x="305" y="105" width="30" height="45" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="320" y1="62" x2="320" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#ta)" />
</g>
<g transform="rotate(240 320 215)">
<rect x="305" y="105" width="30" height="45" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="320" y1="62" x2="320" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#ta)" />
</g>
<text x="500" y="300" fill="currentColor">Jaws 2 and 3 at 120°</text>
<text x="500" y="318" fill="currentColor">Arrows: radial closing</text>
<line x1="320" y1="215" x2="320" y2="160" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" />
</svg>

### Operating Principle

A **drive** (pneumatic piston, electric motor, or hydraulic piston) produces a linear or rotary output. A **synchronizing mechanism** converts it into equal radial travel of all three jaws. The jaws slide in **radial guides** in the gripper body.

Because the three jaws are mechanically coupled, they always sit at the same radius, so the part center is held on the gripper axis. If the part diameter is $D$ and jaw contact points lie at radius $r_c$ from the axis, then in the ideal case $r_c = D/2$ for all three jaws.

**Common synchronizing mechanisms**

| Mechanism | How it works | Traits |
| --- | --- | --- |
| **Wedge or cone drive** | A central piston carries a cone or sloped surfaces. Moving it axially pushes three radially guided jaws outward or inward through angled surfaces | Compact, high force gain, good guidance, widely used in pneumatic grippers |
| **Scroll (spiral) plate** | A rotating plate with a spiral groove drives three jaws radially, like a lathe scroll chuck | Large stroke, very good centering, usually used with a motor |
| **Lever or toggle linkage** | A central piston drives three levers that convert axial motion to radial motion | Force gain near end of stroke, partial self-locking |
| **Cam plate** | A rotating plate with three cam slots moves the jaws | Compact, adjustable force curve |
| **Rack-and-pinion or gear train** | A central drive gear meshes with three jaw racks | Smooth motion, accurate synchronization |
| **Ball screw plus wedge (electric)** | A motor-driven screw moves a wedge element | Controllable force and position |

[Inference] A purely rigid synchronization can over-constrain a part that is not round. Some designs include a small compliance so the jaws accept minor out-of-round shapes.

```mermaid
flowchart LR
    A["Power source: compressed air, motor, or hydraulic supply"] --> B["Actuator: central piston or rotary motor"]
    B --> C["Synchronizing mechanism: wedge, scroll, lever, cam, or gear"]
    C --> D["Radial guides in body"]
    D --> E["Three jaws"]
    E --> F["Jaw inserts or fingers"]
    F --> G["Round workpiece on axis"]
    S["Sensors: jaw position, force, part present"] -.-> B
    S -.-> E
```

### Grip Types

| Grip type | Description | Typical use |
| --- | --- | --- |
| **External grip** | Jaws close inward on the outside of the part | Shafts, discs, bottles, flanges, rings |
| **Internal grip** | Jaws expand outward inside a bore | Sleeves, tubes, rings, cups, hollow castings |
| **Form-fit grip** | Jaw inserts engage a step, groove, or collar on the part | Heavy parts, vertical lifts, parts with shoulders |
| **Force-fit (friction) grip** | Retention depends on clamping force and friction | Smooth cylinders and regular round parts |

### Actuation Types

#### Pneumatic

A central piston (single or double acting) drives a wedge or lever mechanism.

- **Advantages**: high force for the size, fast, low cost, robust, compliant.
- **Limitations**: needs air supply and valves, force depends on pressure, limited position control.
- **Force relation** for the central piston with bore $D_p$ and gauge pressure $p$: $F_{piston} = p\,\dfrac{\pi D_p^2}{4}\,\eta$. The jaw force then depends on the mechanism's force-gain ratio.
- **Spring-close variants** hold the part on loss of air. Spring-open variants release it.

#### Electric

A servo or stepper motor drives a screw, scroll, or gear train.

- **Advantages**: adjustable stroke and force, position and force feedback, digital communication.
- **Limitations**: higher cost, lower force per size than pneumatic, motor heating at sustained holding force.
- **Self-locking** screw or worm designs hold force without power or with reduced power.

#### Hydraulic

Used for heavy-duty parts with very high force. They need a power unit and sealing, and are not suited to clean environments.

### Kinematics and Force Transmission

#### Wedge Mechanism

With wedge angle $\alpha$ measured from the jaw travel direction, ideal force and stroke relationships for a wedge pushing a jaw sideways are:

$$F_{jaw} = \frac{F_{in}}{\tan\alpha}, \qquad x_{jaw} = x_{in}\tan\alpha$$

With friction coefficient $\mu_w$ at the sliding surfaces (friction angle $\rho = \arctan\mu_w$), the transmitted jaw force is reduced:

$$F_{jaw} \approx \frac{F_{in}}{\tan(\alpha + \rho)}$$

[Inference] This is a standard simplified wedge relation and applies when friction acts on the wedge face; real mechanisms have additional losses at guide surfaces, so use the manufacturer's figures.

**Key Points**

- A smaller wedge angle gives more force gain but less jaw travel per piston stroke.
- With a small enough angle, the wedge becomes **self-locking**: friction prevents the jaw force from pushing the wedge back. This holds the part when pressure is lost, but can also make release require positive force.

#### Total Grip Force

Datasheets usually specify the grip force either per jaw or as a total. The relationship is:

$$F_{total} = 3\,F_{jaw}$$

[Unverified] Manufacturers differ on whether the quoted number is per jaw or total. Confirm the definition before sizing.

### Grip Force Calculation

#### Geometry of Contact

For an **external grip on a cylinder** with three point or narrow line contacts at 120° spacing, each jaw presses radially (normal pointing toward the part axis) with force $F_G$, and friction acts tangentially along the part surface.

**Resisting an axial load (a part held vertically, with gravity pulling it out of the jaws)**

Each of the three contacts provides friction $\mu F_G$ along the axis. The total friction capacity is $3\mu F_G$. The load to resist is the weight plus inertia:

$$F_{load} = m\,(g + a)$$

Required grip force per jaw, with safety factor $S$:

$$F_G = \frac{m\,(g + a)\,S}{3\,\mu}$$

Compare this with the two-finger parallel relation $F_G = m(g+a)S/(2\mu)$. For equal friction, a three-jaw gripper needs about two thirds of the per-jaw force and the **total** clamp force is $3F_G = m(g+a)S/\mu$, which is the **same total** as for two jaws ($2F_G$ in the two-jaw case equals $m(g+a)S/\mu$). The advantage of three jaws is lower contact stress per jaw and automatic centering, not a lower total force.

**Resisting a torque about the part axis (tangential slip)**

With the part of radius $r$ held by three friction contacts, the friction torque capacity is:

$$T_{f} = 3\,\mu\,F_G\,r$$

Required: $T_{f} \ge T_{load}\,S$, giving

$$F_G = \frac{T_{load}\,S}{3\,\mu\,r}$$

**Combined axial and torsional load.** The friction force at each contact is limited in magnitude, so axial and tangential components combine vectorially:

$$\sqrt{\left(\frac{F_{ax}}{3}\right)^2 + \left(\frac{T_{load}}{3r}\right)^2} \le \frac{\mu F_G}{S}$$

(assuming even load sharing among the three contacts, and the safety factor applied to the load side).

#### V-Shaped Jaw Inserts

If each jaw has a V-groove or the jaws contact the cylinder along two lines, the effective friction rises. For a V-groove with included angle $2\beta$ (the angle between the two contact faces), the normal force on each face for a total radial force $F_G$ is:

$$N = \frac{F_G}{2\sin\beta}$$

and the effective friction coefficient is $\mu_{eff} = \mu/\sin\beta$. [Inference] Real contact pressure then depends on the part's local stiffness, so the formula is an idealization for rigid, perfectly seated contact.

#### Internal Grip

For an internal grip in a bore of radius $r$, the jaws push outward, so the normal force is directed away from the axis. The friction relations above apply with the same $\mu$ and the bore radius.

| Typical safety factors | Value |
| --- | --- |
| Low-risk, smooth motion, known friction | 2 |
| Typical industrial use | 2 to 3 |
| High acceleration, shock, uncertain friction, or hazardous drop | 4 or more |

[Unverified] Safety factors vary by company practice and by standard; confirm applicable requirements.

### Worked Example 1: Sizing for a Vertical Lift

**Requirement:** Lift a steel shaft of mass $m = 3.0$ kg, diameter 40 mm, with a robot that accelerates at up to $a = 6\ \text{m/s}^2$. Jaw inserts are polyurethane on dry steel, $\mu = 0.5$. Safety factor $S = 2$. The shaft is gripped externally with three jaws.

```python
import math

m  = 3.0       # kg
a  = 6.0       # m/s^2 (worst case, adds to gravity)
g  = 9.81      # m/s^2
mu = 0.5       # polyurethane on steel (assumed)
S  = 2.0       # safety factor
n  = 3         # jaws

F_load = m * (g + a)
F_G = F_load * S / (n * mu)

print(f"Load to resist: {F_load:.2f} N")
print(f"Required grip force per jaw: {F_G:.2f} N")
print(f"Total clamp force (sum of 3 jaws): {n*F_G:.2f} N")
```

**Output** (computed by hand from the formulas)

```text
Load to resist: 47.43 N
Required grip force per jaw: 63.24 N
Total clamp force (sum of 3 jaws): 189.72 N
```

**Interpretation.** Each jaw must supply at least about 63 N, or about 190 N in total. If the datasheet lists total grip force, choose a model with total force above 190 N at the actual finger length and operating pressure, after applying the manufacturer's derating. Confirm the definition (per jaw or total) before selecting.

### Worked Example 2: Torque Resistance

**Requirement:** During a screw-driving step, a round cap of radius $r = 25$ mm must resist a torque of $T_{load} = 1.2$ N·m. Pad friction $\mu = 0.6$, $S = 2.5$.

$$F_G = \frac{1.2 \times 2.5}{3 \times 0.6 \times 0.025} = \frac{3.0}{0.045} \approx 66.7\ \text{N per jaw}$$

The total clamp force is about 200 N. [Inference] If the cap is thin-walled or soft, 200 N could deform it; in that case, use larger-radius contacts, softer pads, an internal form fit, or an external fixture that takes the torque instead of the gripper.

### Worked Example 3: Stroke and Diameter Range

**Requirement:** Handle round parts from 30 mm to 60 mm in diameter, with 3 mm radial clearance when open.

- Open diameter needed: $60 + 2\times3 = 66$ mm
- Closed diameter: 30 mm
- Radial travel per jaw: $(66 - 30)/2 = 18$ mm

Select a gripper whose **radial stroke per jaw** is at least 18 mm, with margin for tolerance and wear, for example 20 mm or more. [Inference] Confirm whether the datasheet gives per-jaw radial stroke or total diametral change (twice per jaw radially).

If the gripper's native stroke is smaller, use **custom jaw inserts** at a different radial offset, or swap to **stepped jaws** that cover two diameter bands.

### Part Centering and Accuracy

**Centering accuracy** is how closely the part axis aligns with the gripper axis after closing. Sources of error:

- Jaw-to-jaw position differences from manufacturing tolerance and wear
- Backlash in the synchronizing mechanism
- Jaw and finger deflection under load
- Insert wear and contamination
- Part out-of-roundness (three points define a circle, but an out-of-round part will sit slightly off center)

[Unverified] Manufacturers quote **repeat accuracy** and **concentricity** values that depend on model and load; use datasheet figures.

**Out-of-round parts.** For a part with a lobed (three-fold) shape, three jaws can seat on it consistently. For parts with an even number of lobes (for example, a square or oval), the three jaws may leave the part tilted or off center. Check by drawing the actual contact geometry.

**Part tilt.** Three contact points at the same axial height constrain the part position in the plane, but do not fix tilt. If the part is long and the jaws grip near one end, the free end can swing. Use two axial grip positions (two sets of jaws) or a supporting stop.

### Jaw and Finger Design

**Design guidelines**

- **Keep jaws and fingers short and stiff**: the moment on the guide grows with the distance from the guide, and deflection reduces both grip force and centering accuracy.
- **Equal jaw mass**: three identical, symmetric jaw sets avoid unbalanced loading and keep the motion synchronized.
- **Replaceable inserts**: use polyurethane, rubber, or soft metal inserts to protect the part and raise friction. Use hardened inserts for rough castings.
- **Contact geometry**: flat pads suit large-diameter cylinders; V-groove inserts suit smaller cylinders and give two-line contact.
- **Axial stops**: a shoulder or stop sets the axial position of the part relative to the jaws.
- **Form-fit**: grooves or steps matched to part features help against slip.
- **Internal gripping**: use expanding fingers with correct bore-diameter range and a chamfered lead-in.
- **Mounting**: use dowel pins and screws for repeatable re-installation after changeovers.
- **Quick-change**: many systems use quick-change jaw interfaces, which shorten changeover.

**Cantilever deflection of a jaw finger** under radial load $F$ at length $L$, with stiffness $EI$:

$$\delta = \frac{F\,L^3}{3\,EI}$$

**Example:** An aluminum finger (assumed $E\approx 69$ GPa) with a rectangular section $b = 15$ mm wide and $t = 8$ mm thick in the bending direction, $L = 40$ mm, carrying $F = 65$ N at the tip:

- $I = bt^3/12 = 0.015 \times (0.008)^3/12 = 6.4\times10^{-10}\ \text{m}^4$
- $\delta = 65 \times 0.040^3 / (3 \times 69\times10^{9} \times 6.4\times10^{-10}) = 4.16\times10^{-3}/132.5 \approx 0.031$ mm

[Inference] This deflection is small for general handling but can matter for precision assembly, and it is the same in all three jaws only if the load is shared evenly.

### Moment and Load Limits

Each jaw guide has allowable forces and moments, as given in the datasheet. Moments come from:

- **Finger offset**: radial or axial distance between the contact point and the guide.
- **Part weight and inertia**: the part's load acts at its center of gravity, which may be away from the gripper axis.
- **External forces**: insertion forces, process forces, or collisions.

**Design checks**

- Include the worst-case acceleration, for example $m(g + a)$.
- Check the **combined load** utilization:

$$\sum_i \frac{\text{load}_i}{\text{limit}_i} \le 1$$

where the sum runs over the datasheet's force and moment components. [Unverified] Manufacturers use different combined-load criteria; follow the datasheet's formula.

**Key Points**

- Keep the part's center of gravity as close as possible to the gripper axis and the gripper body.
- A three-jaw gripper tolerates **axial load** well, since the load is shared by three jaws.
- Heavy overhanging parts produce **tilting moments** that act on all jaw guides unevenly, so verify with the datasheet's moment ratings.

### Technical Specifications

| Specification | Meaning | What to check |
| --- | --- | --- |
| **Stroke per jaw (radial)** | Radial travel of each jaw | Confirm per jaw versus diametral; must cover part range plus clearance |
| **Grip force** | Force at specified pressure or current, at a stated finger length | Per jaw versus total; derating with finger length |
| **Gripping diameter range** | Min and max part diameter with standard jaws | Includes effect of jaw inserts |
| **Opening and closing time** | Time to complete the stroke | Cycle time budget |
| **Repeat accuracy / concentricity** | Position consistency and centering | Needed for assembly and machining |
| **Max finger length and mass** | Rated limits | Include custom jaw mass |
| **Moment and force limits** | Allowable loads on jaw guides | Combined load check |
| **Weight** | Gripper mass | Robot payload, especially for cobots |
| **Supply** | Air pressure or voltage | Cell compatibility |
| **IP rating / environment** | Dust and liquid protection | Coolant, washdown, cleanroom |
| **Lifetime** | Cycles before maintenance | Service planning |
| **Safe-state behavior** | Behavior on power or pressure loss | Spring-close or self-locking options |

### Sensing, Feedback, and Control

**Sensors**

- **Position switches**: magnetic reed or Hall sensors detect open and closed positions.
- **Analog position sensing**: gives jaw radius, which allows part-diameter verification.
- **Motor encoder** (electric): position and speed; motor current estimates force.
- **Force or pressure sensing**: pressure transducers on pneumatic lines, or strain gauges in jaws.
- **Part-present detection**: infers presence from jaw position when closed.

**Control practices**

- **Position control**: move to a specified diameter.
- **Force control**: limit current or torque to cap clamp force.
- **Velocity control**: slow near contact to limit impact.
- **Diameter verification**: after closing, compare the measured diameter with the expected range to detect missing parts or wrong parts.
- **Flow control valves** (pneumatic): limit closing speed to avoid shock.

**Key Points**

- For fragile parts, use a two-stage command: fast approach, then slow force-limited closing.
- Part-presence verification by jaw position is a simple way to detect missed picks and drops.

### Fail-Safe and Safety Considerations

- **Loss of power or pressure**: choose spring-close, self-locking, or hold-on-failure designs when a dropped part is hazardous. Choose spring-open if release is the safe state.
- **Check valves and accumulators**: for pneumatic grippers, these can maintain pressure briefly. [Inference] They do not replace a mechanical safe state for hazardous drops.
- **Pinch and crush hazards**: the gaps between closing jaws can trap fingers. For collaborative use, limit force and speed, and use guarded designs.
- **Collaborative standards**: ISO/TS 15066 (biomechanical contact limits) and ISO 10218 (industrial robot safety) are commonly referenced. [Unverified] Confirm current editions and how they apply to grippers in your risk assessment.
- **Stored energy**: spring-loaded and pressurized volumes need safe release before servicing.
- **Dropped-part risk**: use guards, nets, or secondary retention for heavy or overhead parts.
- **Maintenance**: inspect jaw guides, seals, and inserts; lubricate per manufacturer instructions.

### Comparison with Other Gripper Types

| Property | Three finger centric | Two finger parallel | Angular | Vacuum |
| --- | --- | --- | --- | --- |
| Jaw motion | Radial, three-way | Linear, two-way | Pivoting arc | None |
| Self-centering | On axis (round parts) | On a line | Arc-dependent | N/A |
| Best part shape | Round, three-fold symmetric | Prismatic, many shapes | Round, long, irregular | Flat, smooth |
| Contact stress per jaw | Lower for the same total force | Higher | Varies | Distributed |
| Part tilt control | Moderate (three points) | Moderate | Moderate | Low |
| Complexity and cost | Higher | Lower | Lower | Low to moderate |
| Body size for given stroke | Larger | Smaller | Compact | N/A |

[Unverified] These comparisons are generalizations. Specific products may depart from them.

### Selection Procedure

```mermaid
flowchart TD
    A["Define part: diameter range, length, mass, material, surface, fragility"] --> B["Define motion: acceleration, orientation, cycle time, process torque"]
    B --> C["Choose grip type: external, internal, force-fit or form-fit"]
    C --> D["Compute grip force: axial load, torque, combined, with friction and safety factor"]
    D --> E["Choose actuation: pneumatic, electric, hydraulic"]
    E --> F["Pick size: radial stroke, diameter range, force at actual finger length"]
    F --> G["Check moments and combined load limits"]
    G --> H{"Within limits?"}
    H -- "No" --> I["Shorten fingers, reduce load, or select a larger gripper"]
    I --> F
    H -- "Yes" --> J["Design jaw inserts, stops, and clearances"]
    J --> K["Add sensing, speed control, and fail-safe behavior"]
    K --> L["Validate with prototype slip, drop, and cycle tests"]
```

**Step-by-step checklist**

1. Record **part data**: diameter range with tolerance, mass, material, surface, fragility, shape (round or not).
2. Record **motion and process loads**: acceleration, shock, torque, axial forces, cycle time.
3. Choose **grip type** (external or internal) and decide if a **form fit** can be added.
4. Compute **required grip force** from axial and torsional loads with friction and safety factor.
5. Pick **actuation type** from environment and control needs.
6. Choose a **gripper size** with enough radial stroke and force at the actual finger length.
7. Check **moment and force limits** with inertial loads included.
8. Design **jaw inserts** and axial stops, and check deflection and clearance.
9. Specify **sensors and control**, including diameter verification.
10. Define **safe-state behavior** and complete the risk assessment.
11. **Test** with real parts: slip, torque, drop, and endurance tests.

### Common Problems and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Part slips axially | Grip force too low, low $\mu$, high acceleration | Raise force within limits, use higher-friction inserts, add form fit, reduce acceleration |
| Part rotates in the jaws | Torque exceeds friction capacity | Increase force, larger-radius contact, serrated or form-fit inserts, or fixture the torque elsewhere |
| Part off-center or tilted | Out-of-round part, worn jaws, grip near one end, finger deflection | Check geometry, replace inserts, use two axial grip positions, stiffen jaws |
| Part marked or deformed | Force too high, hard inserts, small contact area | Force-controlled gripper, soft inserts, wider contact |
| Jaw play or wear | Overloaded moments, long fingers | Shorten fingers, reduce load, choose larger model, replace guide components |
| Slow or uneven closing (pneumatic) | Supply restriction, contamination, worn seals | Check tubing, valves, filtration, and seals |
| Part dropped at power loss | Wrong safe-state design | Spring-close or self-locking variant, secondary retention |
| Overheating (electric) | Sustained high holding current | Self-locking mechanism, reduced holding force, duty cycle limits |
| Jaws jam | Debris, coolant residue, damaged guides | Clean, add covers or wipers, replace parts |

### Applications

- **Machine tending**: turned shafts, discs, rings, and flanges loaded into lathes and chucks, often with long-stroke or double-gripper heads.
- **Packaging and bottling**: bottles, cans, jars, and caps, often with soft or contoured inserts.
- **Assembly**: round components requiring axis alignment, such as bearings, bushings, and gears.
- **Internal gripping**: sleeves, pipes, and rings picked from inside.
- **Medical and laboratory**: tubes, vials, and centrifuge containers with force limits.
- **Tool handling**: round tool shanks, electrodes, and fixtures.
- **Cobot work**: integrated electric three-jaw grippers with force limiting.

### Conclusion

A three finger centric gripper uses three synchronized radial jaws at 120° spacing to center a round part on the gripper axis while clamping it. Sizing follows the friction relations $F_G = \dfrac{m(g+a)S}{3\mu}$ for axial loads and $F_G = \dfrac{T_{load}S}{3\mu r}$ for torque, then checks stroke range, moment limits, and finger deflection. Three jaws give built-in concentricity and lower contact stress per jaw, at the cost of a larger and more complex body than a two-finger parallel gripper. Matching actuation type, jaw inserts, sensing, and safe-state behavior to the application, and validating with real parts, turns a catalog selection into a reliable gripping solution.

[Unverified] I cannot verify product-specific figures such as friction coefficients, safety factors, and force-derating behavior against current manufacturer datasheets; treat them as planning estimates and confirm them for the specific gripper, inserts, and part you select.

### Related Topics

- Two finger parallel grippers and their force sizing
- Angular (pivoting) grippers and their kinematics
- Lathe chuck and scroll mechanism kinematics
- Jaw insert and quick-change system design
- Electric servo gripper control and force sensing
- Pneumatic circuit design for grippers (valves, regulators, speed control)
- Grasp stability analysis, friction cones, and form closure
- Collaborative gripper safety (ISO/TS 15066, risk assessment)