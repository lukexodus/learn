## Angular and Pivoting Grippers


### Overview

An **angular gripper** (also called a **pivoting**, **radial**, or **swing-jaw gripper**) is a mechanical end-effector in which each jaw rotates about a fixed pivot axis in the gripper body. The jaw tips therefore travel along **circular arcs** rather than straight lines. In the common two-jaw version, the jaws open like a pair of tongs or a beak, and close on the workpiece from opposite sides.

Because the jaw tips sweep an arc, the gripper can open **wide relative to its body size**. Typical total opening angles range from about 30° to 180° for standard industrial models [Unverified: verify against specific product data]. Some versions open to 180° so the jaws lie flat and out of the way.

In end-effector and tooling work, angular grippers are used for:

- Gripping long or slender parts (rods, tubes, shafts) from the side
- Handling parts that must be reached over an obstacle or out of a deep pocket
- Applications where a wide opening is needed in a compact space
- Gripping round parts, irregular shapes, and parts with varied size
- Low-cost, light-duty pick-and-place
- Cobot and small-robot tooling where weight and envelope are tight

**Key Points**

- Jaw motion is **rotary**, so the contact point on a part **moves along an arc** as the jaw closes. The part position at the moment of contact depends on the part size.
- The gripper is **not strictly self-centering on a line** in the same way as a parallel gripper. Self-centering exists only about the symmetry plane between the two jaws, and the part height changes with its size.
- Grip force depends on the actuator, the internal mechanism, and the **lever arm** (distance from the pivot to the contact point). Force falls as the contact point moves outward.
- Strengths are wide opening, compactness, and low cost. Weaknesses are arc motion, finger length sensitivity, and lower precision than parallel designs.

### Prerequisite Concepts

Each of these ideas is used in later sections.

1. **Moment (torque) of a force**: $M = F\,d$, where $d$ is the perpendicular distance from the pivot to the line of force.
2. **Lever arm**: the perpendicular distance from a pivot to the line of action of a force. A longer arm gives more motion and less force for the same torque.
3. **Arc motion**: a point at radius $R$ from a pivot, rotated through angle $\theta$ (radians), travels an arc length $s = R\theta$. Its coordinates are $(R\cos\theta,\ R\sin\theta)$ relative to the pivot.
4. **Torque balance**: for a rigid jaw at rest, the torque from the actuator about the pivot equals the torque from the contact force about the same pivot.
5. **Friction**: the maximum friction force is $F_f = \mu N$, with $\mu$ the coefficient of friction and $N$ the normal force.
6. **Force fit versus form fit**: a *force fit* holds a part by friction from clamping force; a *form fit* holds it by matching geometry.
7. **Single-acting versus double-acting actuator**: single-acting drives motion in one direction with a spring return; double-acting drives it actively in both directions.
8. **Safety factor**: a multiplier applied to a required force to cover uncertainty.

### Concrete Picture First

Picture a pair of kitchen tongs. Squeezing the handles rotates each arm around a hinge, and the tips sweep toward each other along arcs. The tips can open far apart while the handles move only a little. Now picture the tongs gripping a small egg and then a large orange: the tips meet the object at different heights relative to the hinge. An angular gripper works like this, with the hinge in the body and a pneumatic piston or motor in place of your hand.

(svg_diagram) Layout of a two-jaw angular gripper:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img" font-family="sans-serif" font-size="13">
<title>Two-Jaw Angular Gripper (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Two-Jaw Angular Gripper (svg_diagram)</text>
<rect x="240" y="45" width="220" height="80" fill="none" stroke="currentColor" stroke-width="2" />
<text x="350" y="90" text-anchor="middle" fill="currentColor">Gripper body (actuator)</text>
<circle cx="270" cy="135" r="7" fill="currentColor" />
<circle cx="430" cy="135" r="7" fill="currentColor" />
<text x="270" y="158" text-anchor="middle" fill="currentColor">Pivot</text>
<text x="430" y="158" text-anchor="middle" fill="currentColor">Pivot</text>
<line x1="270" y1="135" x2="305" y2="290" stroke="currentColor" stroke-width="6" />
<line x1="430" y1="135" x2="395" y2="290" stroke="currentColor" stroke-width="6" />
<text x="250" y="215" text-anchor="end" fill="currentColor">Jaw</text>
<text x="450" y="215" fill="currentColor">Jaw</text>
<rect x="320" y="270" width="60" height="40" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5 3" />
<text x="350" y="295" text-anchor="middle" fill="currentColor">Part</text>
<path d="M205 270 A 150 150 0 0 1 270 285" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="200" y1="300" x2="215" y2="300" stroke="currentColor" stroke-width="1.5" marker-end="url(#ag)" />
<text x="150" y="318" fill="currentColor">tip arc path</text>
<line x1="500" y1="300" x2="485" y2="300" stroke="currentColor" stroke-width="1.5" marker-end="url(#ag)" />
<text x="520" y="318" fill="currentColor">closing</text>
<text x="350" y="360" text-anchor="middle" fill="currentColor">Jaws rotate about fixed pivots; tips move on arcs</text>
</svg>

### Operating Principle

A **drive element** (piston, motor, or similar) produces linear or rotary output. A **mechanism** converts it into rotation of the jaws about their pivots. The mechanism may couple the jaws so they move together, or each jaw may be driven separately.

**Common mechanisms**

| Mechanism | How it works | Traits |
| --- | --- | --- |
| **Piston with cam or slot** | A central piston carries a pin that slides in angled slots in both jaws, rotating them in opposite directions | Compact, good synchronization, widely used in pneumatic angular grippers |
| **Piston with linkage** | A piston drives a connecting rod and crank on each jaw | Simple, high force near end of stroke (toggle effect) |
| **Rack and pinion** | A piston-driven rack turns a pinion segment on each jaw | Smooth motion, accurate synchronization |
| **Gear train** | Meshing gear sectors on two jaws, driven by a motor or piston | Precise, symmetric motion |
| **Direct cylinder per jaw** | Each jaw has its own actuator | Independent motion, asymmetric opening, more parts |
| **Motor with worm or cam** | A rotary motor drives a worm or cam, rotating the jaws | Adjustable force, self-locking possible |

```mermaid
flowchart LR
    A["Power source: compressed air, motor, or hydraulic supply"] --> B["Actuator: piston or rotary motor"]
    B --> C["Mechanism: cam slot, linkage, rack and pinion, or gear train"]
    C --> D["Pivot bearings in body"]
    D --> E["Two swinging jaws"]
    E --> F["Fingers or gripping inserts"]
    F --> G["Workpiece"]
    S["Sensors: jaw angle, force, part present"] -.-> B
    S -.-> E
```

### Kinematics of Jaw Motion

#### Contact Point Position

Take a jaw of effective length $R$ (pivot to contact point) with the pivot offset from the gripper centerline by a horizontal distance $a_p$. Let $\theta$ be the jaw angle measured from the vertical direction (the direction pointing straight down from the pivot). Then, for the left jaw, the tip position relative to the gripper centerline is:

$$x_{tip}(\theta) = -a_p + R\sin\theta, \qquad y_{tip}(\theta) = -R\cos\theta$$

with $x$ horizontal toward the centerline (positive toward the center for the left jaw, so closing increases $x_{tip}$ as $\theta$ increases) and $y$ vertical downward from the pivot axis.

Closing on a part of half-width $w$ (so each jaw must reach $x_{tip} = -w$ relative to the centerline when using a centerline-origin convention) means the jaw angle at contact satisfies:

$$R\sin\theta_c = a_p - w \quad\Rightarrow\quad \theta_c = \arcsin\!\left(\frac{a_p - w}{R}\right)$$

The contact height below the pivot is then $y_c = R\cos\theta_c$, so **a smaller part lets the jaw swing further, which changes the contact height**. For a fixed jaw length this means the part's vertical position in the jaws varies with its size.

#### Example: Contact Height Shift

Take $R = 60$ mm and $a_p = 30$ mm. For parts of half-width $w = 10$ mm and $w = 20$ mm:

- $w = 10$ mm: $\sin\theta_c = 20/60 = 0.333$, $\theta_c = 19.5^\circ$, $y_c = 60\cos19.5^\circ = 56.6$ mm
- $w = 20$ mm: $\sin\theta_c = 10/60 = 0.167$, $\theta_c = 9.6^\circ$, $y_c = 60\cos9.6^\circ = 59.2$ mm

The contact height changes by about 2.6 mm across this size range. [Inference] This is acceptable for many handling tasks, but it can matter in precision assembly or where a stop sets the part height.

#### Tip Velocity and Opening

The jaw tip speed is $v = R\,\dot\theta$. A longer jaw increases tip speed and opening width for a given angular speed, and also increases the moment on the pivot for a given contact force.

**Opening width** between jaw tips (symmetric jaws, each at angle $\theta$ from vertical, opening outward) is approximately:

$$W_{open} = 2\,(a_p + R\sin\theta_{open})$$

when the jaws swing outward away from the centerline with angle $\theta_{open}$ measured outward (the sign convention reverses relative to closing).

### Torque and Grip Force

#### Torque to Force

The actuator produces a torque $\tau_j$ on each jaw about its pivot. The contact force acts at distance $R$ (the lever arm, taken perpendicular to the force direction). In the ideal case:

$$F_G = \frac{\tau_j}{R_\perp}$$

where $R_\perp$ is the perpendicular distance from the pivot to the line of the contact force. If the contact force is horizontal and the contact point is at depth $y_c$ below the pivot, then $R_\perp = y_c$ for a horizontal force.

[Inference] Because $R_\perp$ grows when the contact point is farther from the pivot, **the same actuator gives less grip force with longer fingers**. Manufacturers state grip force at a **specified finger length** and give a derating chart.

#### Piston Drive with Cam Slot

With a piston force $F_p$ acting on a pin that drives a slot at angle $\beta$ to the piston axis (slot inclined so the pin pushes the jaw sideways), a first-order estimate of the torque on each jaw is:

$$\tau_j = \frac{F_p}{2}\,\tan\beta\;r_s$$

with $r_s$ the pin-to-pivot distance (the lever arm of the pin force). Friction reduces this by an efficiency $\eta$:

$$\tau_j \approx \eta\,\frac{F_p}{2}\,\tan\beta\;r_s$$

[Inference] This is a simplified relation. Real slots have varying angle, and the datasheet curve of grip force versus jaw angle is more reliable.

#### Force Varies with Jaw Angle

In a linkage or cam mechanism, the force gain varies with jaw angle. In toggle-type linkages, the gain rises sharply as the linkage straightens, giving high clamping force near the closed end of the stroke and low force when the jaws are wide open. [Unverified] Manufacturers publish grip-force-versus-angle behavior for some models; use the datasheet.

**Key Points**

- Grip force is **not constant over the stroke** for many angular designs.
- Grip force is quoted at a stated **pressure**, **finger length**, and often at the **closed or contact angle**.
- If the part contacts the jaws at a wide angle, the available force can be lower than the nominal value. Check the force at the actual contact angle.

### Grip Force Calculation

#### Friction Grip, Two Jaws

For an external friction grip with two jaws each pressing with force $F_G$ on opposite sides of the part:

$$F_G = \frac{m\,(g + a)\,S}{2\,\mu}$$

where $m$ is the part mass, $a$ the worst-case acceleration, $S$ the safety factor, and $\mu$ the friction coefficient. This relation assumes the contact forces are along the line between the jaws and friction acts along the part surface (vertical grip of a part held with horizontal contact normals).

#### Effect of Contact Angle

In an angular gripper the contact normal is not always horizontal. If the jaw contact surface is flat and mounted at angle $\theta$ to the vertical, and the jaw presses with a force $F_J$ along the jaw's own direction of motion (perpendicular to the jaw radius at the contact point), the horizontal component that actually clamps the part is:

$$F_{G,h} = F_J \cos\theta$$

and the vertical component $F_J\sin\theta$ pushes the part up or down depending on the jaw geometry. [Inference] Many designs use contact pads that stay approximately vertical or use V-shaped fingers to compensate. When the fingers are fixed to the jaw and rotate with it, the contact face tilts through the stroke, so check the contact angle at the actual part size.

#### Round Parts with V-Fingers

For a round part of radius $r$ held in two V-grooved fingers of included angle $2\beta$, the normal force on each groove face is:

$$N = \frac{F_G}{2\sin\beta}$$

and the effective friction coefficient is $\mu_{eff} = \mu/\sin\beta$. [Inference] This is an idealization with perfectly rigid, perfectly seated contact. It also shows that V-grooves improve holding and give a self-centering action for round parts.

#### Safety Factors

| Typical safety factors | Value |
| --- | --- |
| Low-risk, smooth motion, known friction | 2 |
| Typical industrial use | 2 to 3 |
| High acceleration, shock, uncertain friction, or hazardous drop | 4 or more |

[Unverified] Safety factors vary by company practice and by standard; confirm applicable requirements.

### Worked Example 1: Sizing an Angular Gripper for a Rod

**Requirement:** Pick a steel rod of mass $m = 0.8$ kg and diameter 25 mm from a rack, moving at up to $a = 4\ \text{m/s}^2$. Jaw inserts are polyurethane on dry steel, $\mu = 0.5$. Safety factor $S = 2$. The gripper has two jaws with V-grooved fingers of included half-angle $\beta = 45^\circ$.

```python
import math

m  = 0.8      # kg
a  = 4.0      # m/s^2
g  = 9.81     # m/s^2
mu = 0.5      # polyurethane on steel (assumed)
S  = 2.0
beta = math.radians(45)    # V half-angle

F_load = m * (g + a)

# Flat pads (no V-groove)
F_G_flat = F_load * S / (2 * mu)

# V-groove: effective friction coefficient mu/sin(beta)
mu_eff = mu / math.sin(beta)
F_G_V = F_load * S / (2 * mu_eff)

print(f"Load to resist: {F_load:.2f} N")
print(f"F_G flat pads: {F_G_flat:.2f} N per jaw")
print(f"mu_eff with V-groove: {mu_eff:.3f}")
print(f"F_G with V-groove: {F_G_V:.2f} N per jaw")
```

**Output** (computed by hand from the formulas)

```text
Load to resist: 11.05 N
F_G flat pads: 22.09 N per jaw
mu_eff with V-groove: 0.707
F_G with V-groove: 15.62 N per jaw
```

**Interpretation.** With flat pads each jaw needs about 22 N; with 45° V-grooves the requirement drops to about 16 N per jaw, because the V-groove increases the normal force on the contact faces. Select a gripper whose force **at the actual finger length** exceeds the requirement. Confirm whether the datasheet quotes force per jaw or total.

### Worked Example 2: Finger Length Derating

**Scenario:** A datasheet gives 40 N grip force per jaw at a finger length of 30 mm (measured from the pivot to the contact point). The planned fingers contact the part at 50 mm.

Torque is approximately constant for a given piston force, so the force scales with the inverse of the lever arm:

$$F_{50} \approx F_{30}\,\frac{30}{50} = 40 \times 0.6 = 24\ \text{N}$$

[Inference] This is a first-order estimate that assumes constant actuator torque. Real grippers publish derating charts, and those charts take priority. If the requirement is 22 N per jaw, a 24 N margin is only about 9% above it, which is thin. Shorten the fingers, or select a larger model.

### Worked Example 3: Opening and Reach Check

**Requirement:** Reach over a 90 mm wide pocket to grip a part 20 mm wide at the bottom.

For two jaws of length $R = 70$ mm and pivot spacing $2a_p = 50$ mm ($a_p = 25$ mm), the jaw angle needed to open the tips to a width of 100 mm (clearance beyond the 90 mm pocket) is found from $W_{open} = 2(a_p + R\sin\theta) = 100$ mm:

$$a_p + R\sin\theta = 50\ \text{mm} \;\Rightarrow\; \sin\theta = \frac{50 - 25}{70} = 0.357,\quad \theta = 20.9^\circ$$

so each jaw needs to swing at least about 21° outward from vertical. Closing on the 20 mm part (half-width 10 mm) needs $\sin\theta_c = (25 - 10)/70 = 0.214$, giving $\theta_c = 12.4^\circ$ inward. The total sweep is about $20.9 + 12.4 = 33.3^\circ$ per jaw, well within the usual range of angular grippers. [Inference] Check that the jaw bodies and any finger mounting hardware also clear the pocket walls, not only the tips.

### Fingers and Jaw Design

**Design guidelines**

- **Keep fingers short**: grip force falls with finger length, and deflection and moments rise.
- **Match jaw arc to part**: the contact point moves in an arc, so design the finger pad so the part touches at the intended place across the size range.
- **Use V-grooves or curved pads for round parts**: this gives self-centering and higher effective friction.
- **Use angled or tilted contact faces carefully**: because the finger rotates with the jaw, flat pads tilt as the jaw closes. Design the pad angle for the contact angle at the typical part size.
- **Minimize mass**: finger mass adds to the moving inertia. Use aluminum, engineered plastic, or 3D-printed materials where loads allow.
- **Replaceable pads**: soft pads protect the part and raise friction. Serrated or hardened inserts suit rough parts.
- **Mounting**: use dowel pins plus screws for repeatable re-installation after changeover.
- **Clearance**: check the full arc of every point on the finger, including at wide open, against the part, fixtures, and neighboring items.

**Cantilever deflection** of a finger under tip load $F$ at length $L$, with stiffness $EI$:

$$\delta = \frac{F\,L^3}{3\,EI}$$

**Example:** An aluminum finger (assumed $E \approx 69$ GPa), width $b = 12$ mm and thickness $t = 6$ mm in the bending direction, $L = 40$ mm, carrying 24 N at the tip:

- $I = bt^3/12 = 0.012 \times 0.006^3 / 12 = 2.16\times10^{-10}\ \text{m}^4$
- $\delta = 24 \times 0.040^3 / (3 \times 69\times10^{9} \times 2.16\times10^{-10}) = 1.536\times10^{-3}/44.7 \approx 0.034$ mm

[Inference] This deflection is small for general handling.

### Technical Specifications

| Specification | Meaning | What to check |
| --- | --- | --- |
| **Opening angle** | Total or per-jaw swing | Confirm per jaw versus total; must cover reach and part range |
| **Grip force** | Force at specified pressure or current, finger length, and angle | Per jaw versus total; derating with finger length |
| **Gripping moment (torque)** | Torque at each jaw pivot | Useful for custom finger design |
| **Opening and closing time** | Time to sweep the stroke | Cycle time budget |
| **Repeat accuracy** | Position consistency | Needed for assembly |
| **Max finger length and mass** | Rated limits | Include custom finger mass |
| **Moment and force limits** | Allowable loads on pivot bearings | Combined load check |
| **Weight** | Body mass | Robot payload, especially cobots |
| **Supply** | Air pressure or voltage | Cell compatibility |
| **IP rating / environment** | Dust and liquid protection | Coolant, washdown, cleanroom |
| **Lifetime** | Cycles before maintenance | Service planning |
| **Safe-state behavior** | Behavior on power or pressure loss | Spring-close, spring-open, or self-locking |

### Load Limits and Bearing Considerations

Each jaw pivots on bearings or bushings with limits on radial load and moment.

- Side forces, torsion on the finger, and inertial loads all create loads on the pivot.
- For long fingers, the moment at the pivot from the part's weight and acceleration can reach the allowable value even when grip force looks sufficient.
- Include the worst-case dynamic load $m(g + a)$ in the check.

A combined load check takes the form:

$$\sum_i \frac{\text{load}_i}{\text{limit}_i} \le 1$$

[Unverified] Manufacturers use different combined-load criteria; follow the datasheet's formula.

**Key Points**

- Angular grippers generally have **lower load capacity and stiffness** at the finger than parallel grippers of the same size, because the load acts through pivots and a longer effective lever.
- Avoid using the jaw as a lever, for example to pry or push, unless rated for it.
- Avoid side loading of the jaws in the direction of the pivot axis.

### Sensing, Feedback, and Control

**Sensors**

- **Position switches**: magnetic reed or Hall sensors detect open and closed positions.
- **Analog angle or position sensing**: gives jaw angle, which allows part-size verification.
- **Motor encoder** (electric): position and speed; motor current estimates force.
- **Pressure or force sensing**: pressure transducers on pneumatic lines, or strain gauges in fingers.
- **Part-present detection**: infers presence from the jaw angle when closed.

**Control practices**

- **Position control**: move to a specified angle.
- **Force control**: limit current or torque to cap clamp force.
- **Velocity control**: slow near contact to limit impact.
- **Part verification**: compare the closed angle with the expected value to detect missing or wrong parts.
- **Flow control valves** (pneumatic): limit swing speed to avoid shock and rebound.

**Key Points**

- Because the contact point moves along an arc, use a **two-stage motion** for delicate parts: fast approach, then slow force-limited closing.
- Part-presence verification by jaw angle is a simple way to detect missed picks and drops.

### Fail-Safe and Safety Considerations

- **Loss of power or pressure**: choose spring-close or self-locking designs when a dropped part is hazardous; choose spring-open when release is the safe state.
- **Pinch and crush hazards**: the wide swing of the jaws creates a large sweep zone. For collaborative use, limit force and speed, and use guarded designs and finger covers.
- **Swing zone**: keep people and equipment out of the arc swept by open fingers.
- **Collaborative standards**: ISO/TS 15066 and ISO 10218 are commonly referenced. [Unverified] Confirm current editions and how they apply to grippers in your risk assessment.
- **Stored energy**: spring-loaded and pressurized volumes need safe release before servicing.
- **Dropped-part risk**: use guards, nets, or secondary retention for heavy or overhead parts.
- **Maintenance**: inspect pivot bearings, seals, and pads; lubricate per manufacturer instructions.

### Comparison with Other Gripper Types

| Property | Angular / pivoting | Two finger parallel | Three finger centric | Vacuum |
| --- | --- | --- | --- | --- |
| Jaw motion | Rotary arc | Linear, parallel | Radial, three-way | None |
| Opening for body size | Large | Moderate | Moderate | N/A |
| Contact point | Moves along an arc | Stays on a line | Stays on radial lines | N/A |
| Self-centering | Partial (symmetry plane only) | On a line | On axis | N/A |
| Part geometry | Round, long, irregular | Prismatic and many shapes | Round | Flat, smooth |
| Guidance stiffness | Lower | Higher | Higher | N/A |
| Position precision | Lower | Higher | Higher | Low |
| Typical cost | Low | Low to moderate | Moderate | Low to moderate |

[Unverified] These comparisons are generalizations. Specific products may depart from them.

### Selection Procedure

```mermaid
flowchart TD
    A["Define part: size range, mass, material, surface, fragility"] --> B["Define motion: acceleration, orientation, cycle time"]
    B --> C["Check reach and opening: jaw length, swing angle, obstacles"]
    C --> D["Choose grip type: external or internal, force fit or form fit"]
    D --> E["Compute grip force with friction, contact angle, and safety factor"]
    E --> F["Choose actuation: pneumatic or electric"]
    F --> G["Pick size: force at actual finger length and contact angle"]
    G --> H["Check pivot loads and combined load limits"]
    H --> I{"Within limits?"}
    I -- "No" --> J["Shorten fingers, reduce load, or select a larger gripper"]
    J --> G
    I -- "Yes" --> K["Design fingers, pads, and clearance over the full arc"]
    K --> L["Add sensing, speed control, and fail-safe behavior"]
    L --> M["Validate with prototype slip, drop, and cycle tests"]
```

**Step-by-step checklist**

1. Record **part data**: size range and tolerance, mass, material, surface, fragility, orientation.
2. Record **motion data**: acceleration, shock, cycle time, access constraints.
3. Check **reach and opening**: the jaw swing must clear obstacles and open beyond the part.
4. Choose **grip type** and decide whether a **form fit** can be added.
5. Compute **required grip force** with friction, contact angle, and safety factor.
6. Pick **actuation type** from the environment and control needs.
7. Choose a **gripper size** with enough force at the actual finger length and contact angle.
8. Check **pivot loads** with inertial effects included.
9. Design **fingers and pads** and check the full arc for interference.
10. Specify **sensors and control**, including part verification.
11. Define **safe-state behavior** and complete the risk assessment.
12. **Test** with real parts under maximum acceleration, with repeated cycles and drop tests.

### Common Problems and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Part slips | Grip force too low, low $\mu$, tilted pads, high acceleration | Raise force within limits, use V-grooves or higher-friction pads, correct pad angle, reduce acceleration |
| Part height varies from pick to pick | Arc motion with varying part size | Add a stop, adjust pad geometry, or use a parallel gripper |
| Grip force lower than expected | Long fingers, wide contact angle | Shorten fingers, check the force-versus-angle curve, choose a larger model |
| Part marked or deformed | Force too high, hard pads, small contact area | Force-controlled gripper, soft pads, wider contact |
| Jaw play or wear | Overloaded pivot moments, side loading | Shorten fingers, reduce load, replace bearings |
| Jaws collide with fixtures | Arc sweep not checked | Re-check the full swept envelope, shorten fingers, or reduce opening |
| Slow or uneven swing (pneumatic) | Supply restriction, contamination, worn seals | Check tubing, valves, filtration, and seals |
| Part dropped at power loss | Wrong safe-state design | Spring-close or self-locking variant, secondary retention |
| Overheating (electric) | Sustained high holding current | Self-locking mechanism, reduced holding force, duty cycle limits |

### Applications

- **Pick-and-place of mixed parts** where wide opening and low cost matter.
- **Long or slender parts**: rods, tubes, and profiles gripped from the side.
- **Reaching into racks, trays, and pockets**, where the jaws open beyond the pocket width.
- **Packaging** of bottles and cylindrical items using V-fingers.
- **Machine tending** of light parts with limited space.
- **Cobot and small-robot tooling**, where body weight and envelope are tight.
- **Laboratory handling** of tubes and vials, with force limits.

### Conclusion

An angular or pivoting gripper rotates its jaws about fixed pivots so the tips sweep arcs. This gives a large opening for a compact body at low cost, but the contact point moves with part size, force depends on finger length and jaw angle, and guidance stiffness is lower than in parallel grippers. Sizing follows the friction relation $F_G = \dfrac{m(g+a)S}{2\mu}$, adjusted for V-grooves and contact angle, and finger-length derating such as $F \approx F_{ref}\,L_{ref}/L$ as a first estimate. Checking the full swept envelope, pivot loads, and safe-state behavior, then validating with real parts, turns a catalog selection into a reliable gripping solution.

[Unverified] I cannot verify product-specific figures such as friction coefficients, safety factors, opening angles, and force-derating behavior against current manufacturer datasheets; treat them as planning estimates and confirm them for the specific gripper, pads, and part you select.

### Related Topics

- Two finger parallel grippers and their force sizing
- Three finger centric grippers and scroll mechanism kinematics
- Linkage and toggle mechanism analysis for grippers
- Jaw insert and quick-change system design
- Electric servo gripper control and force sensing
- Pneumatic circuit design for grippers (valves, regulators, speed control)
- Grasp stability analysis, friction cones, and form closure
- Collaborative gripper safety (ISO/TS 15066, risk assessment)