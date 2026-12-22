## Two Finger Parallel Grippers


### Overview

A **two finger parallel gripper** is a mechanical end-effector in which two opposing fingers (jaws) translate linearly toward and away from each other along a common axis, keeping the gripping surfaces **parallel** throughout the stroke. The fingers close on a workpiece from opposite sides and hold it by **clamping force** (external grip) or by pushing outward against an inside surface (internal grip).

It is the most common gripper type in industrial automation because it is simple, predictable, easy to size, and compatible with a very wide range of parts and actuation methods.

In end-effector and tooling work, two finger parallel grippers are used for:

- Machine tending (loading and unloading CNC machines, presses, and test stations)
- Pick-and-place of boxes, trays, bottles, housings, shafts, and castings
- Assembly and kitting
- Palletizing of small parts and packaging
- Laboratory automation and collaborative robot (cobot) applications

**Key Points**

- Parallel motion keeps the fingertip surfaces aligned with the part, which gives stable, repeatable contact and a predictable part location along the gripper axis.
- Grip force depends on the **actuator**, the **internal mechanism** (wedge, lever, rack-and-pinion, ball screw), and the **finger length** (the force is quoted at a specified distance from the gripper body).
- The core sizing question is not only "how strong is the gripper?" but "will the part stay held under acceleration, friction limits, and finger moment loads?"
- Most failures in practice come from **undersized grip force, overlong fingers, and exceeded moment ratings**, not from the actuator itself.

### Prerequisite Concepts

These ideas are used in every later section.

1. **Force, mass, and acceleration**: $F = ma$. A part with mass $m$ held by a robot that accelerates at $a$ experiences an inertial force $ma$ in addition to its weight $mg$.
2. **Weight**: $W = mg$, with $g = 9.81\ \text{m/s}^2$.
3. **Friction**: the maximum friction force between two surfaces is $F_f = \mu N$, where $\mu$ is the coefficient of friction and $N$ is the normal (squeezing) force. Friction is what holds a part in a friction grip.
4. **Moment (torque) of a force**: $M = F\,d$, where $d$ is the perpendicular distance from the pivot point to the line of force.
5. **Safety factor**: a multiplier applied to the calculated requirement to cover uncertainty (surface condition, shock, wear).
6. **Form fit versus force fit**: a *form fit* (shape-locking) holds the part by geometry, such as a pocket that matches the part. A *force fit* (friction grip) holds the part by squeezing so friction resists slipping.
7. **Single-acting versus double-acting actuator**: single-acting actuators drive motion in one direction and use a spring for return; double-acting actuators drive motion actively in both directions.
8. **Stroke**: the total travel of each jaw (or of both jaws combined, depending on the manufacturer's definition).

### Concrete Picture First

Think of your thumb and forefinger picking up a coin lying flat. Both fingers move toward each other along one line, and their pads stay flat against the coin edges. A two finger parallel gripper does the same thing with two rigid fingers. If the fingers tilted as they closed, as an angular gripper's do, they would contact the coin on one corner first. Parallel motion avoids that.

(svg_diagram) Basic layout:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img" font-family="sans-serif" font-size="13">
<title>Two Finger Parallel Gripper Layout (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Two Finger Parallel Gripper Layout (svg_diagram)</text>
<rect x="200" y="50" width="300" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="350" y="90" text-anchor="middle" fill="currentColor">Gripper body (actuator and guide)</text>
<rect x="215" y="120" width="40" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="445" y="120" width="40" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="235" y="150" text-anchor="middle" fill="currentColor">Jaw</text>
<text x="465" y="150" text-anchor="middle" fill="currentColor">Jaw</text>
<rect x="255" y="180" width="20" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="425" y="180" width="20" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<text x="245" y="290" text-anchor="middle" fill="currentColor">Finger</text>
<text x="455" y="290" text-anchor="middle" fill="currentColor">Finger</text>
<rect x="305" y="215" width="90" height="55" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5 3" />
<text x="350" y="247" text-anchor="middle" fill="currentColor">Part</text>
<line x1="215" y1="195" x2="255" y2="195" stroke="currentColor" stroke-width="1.5" marker-end="url(#pa)" />
<line x1="485" y1="195" x2="445" y2="195" stroke="currentColor" stroke-width="1.5" marker-end="url(#pa)" />
<text x="150" y="190" text-anchor="middle" fill="currentColor">close</text>
<text x="550" y="190" text-anchor="middle" fill="currentColor">close</text>
<line x1="275" y1="310" x2="425" y2="310" stroke="currentColor" stroke-width="1" marker-start="url(#pa)" marker-end="url(#pa)" />
<text x="350" y="326" text-anchor="middle" fill="currentColor">Jaw opening (stroke)</text>
</svg>

### Operating Principle

A **drive element** (piston, motor-driven screw, or similar) produces a force or torque. A **kinematic mechanism** converts it into equal and opposite linear motion of two jaws. The jaws slide on a **guide** (linear guideway, T-slot, or dovetail) that carries the loads from the fingers. The **fingers** (often custom-made) attach to the jaws and contact the part.

Because both jaws are mechanically coupled, they move **symmetrically**: the part center is stabilized on the gripper centerline, which is called **self-centering**.

[Inference] Some designs use independently driven or compliant fingers instead; these are "parallel" in motion but are not self-centering. Check the datasheet for the specific model.

(svg_diagram) Force and motion flow:

```mermaid
flowchart LR
    A["Power source: compressed air, motor, or hydraulic supply"] --> B["Actuator: piston or rotary motor"]
    B --> C["Mechanism: wedge, lever, rack and pinion, or screw"]
    C --> D["Guide: linear slide or T-slot"]
    D --> E["Jaws"]
    E --> F["Fingers or gripping inserts"]
    F --> G["Workpiece"]
    S["Sensors: position, force, part present"] -.-> B
    S -.-> E
```

### Grip Types

| Grip type | Description | Typical use |
| --- | --- | --- |
| **External grip** | Fingers close inward on the outer surfaces of the part | Blocks, shafts, housings, boxes |
| **Internal grip** | Fingers open outward inside a bore, tube, or cavity | Rings, cups, bottles with open necks, castings with bores |
| **Form-fit grip** | Finger geometry matches part shape; friction is secondary | Irregular or high-value parts |
| **Force-fit (friction) grip** | Holding force relies on friction from clamp force | Smooth or regular parts |

### Actuation Types

#### Pneumatic Parallel Grippers

Compressed air acts on one or more pistons. A common arrangement uses one piston to drive a wedge or rack that moves both jaws.

- **Advantages**: high force for the size, fast, simple, low cost, robust, inherently compliant.
- **Limitations**: needs an air supply and valves, force varies with pressure, low position control, no easy force modulation.
- **Force relation** (for a direct piston with bore diameter $D$ at gauge pressure $p$):

$$F_{piston} = p\,\frac{\pi D^2}{4}\,\eta$$

where $\eta$ is mechanical efficiency. The grip force $F_G$ at the fingertip depends on the internal mechanism; the datasheet gives it at a specified pressure and finger length.

- **Pressure scaling**: grip force is approximately proportional to supply pressure. [Inference] If a datasheet gives force at 6 bar, then at 4 bar the force is roughly two thirds of that value (assuming linear behavior and constant friction); check the manufacturer's force-vs-pressure chart.
- **Single-acting variants**: spring-return or spring-close. Spring-close variants hold the part if air fails (useful for safe states). Spring-open variants release on air loss.

#### Electric Parallel Grippers

A servo, stepper, or brushless motor drives a lead screw, ball screw, rack-and-pinion, or cam mechanism.

- **Advantages**: programmable stroke, adjustable force and speed, position and force feedback, digital communication, no compressed air.
- **Limitations**: higher cost, force-to-size ratio often below pneumatic, motor heating at sustained holding force, response limited by inertia.
- **Force from motor torque** (screw-driven design with lead $l$ and efficiency $\eta$):

$$F = \frac{2\pi\,\eta\,\tau}{l}$$

per driving screw, with $\tau$ the motor torque after any reduction. With two jaws driven by one screw through a symmetric mechanism, the total grip force follows the mechanism's ratio.

- **Self-locking**: many screw or worm-driven designs hold force without power or with reduced power, which helps against power loss and heating.

#### Hydraulic Parallel Grippers

Used in heavy-duty settings (forging, foundry, large-load handling). They offer very high force and stiffness but need a hydraulic power unit and sealing, and they are not suitable for clean environments.

#### Other Drive Options

- **Magnetic or voice-coil drives**: fast, light grippers for small parts. [Unverified] They typically have low force and short stroke; verify against product data.
- **Pneumatic-electric hybrids**: pneumatic force with electric position sensing or valve control.
- **Manual or passive grippers**: lockable, used in fixtures or testing.

### Internal Mechanisms

| Mechanism | How it works | Traits |
| --- | --- | --- |
| **Wedge hook** | A piston-driven wedge pushes the jaws sideways via angled surfaces | Compact, strong, good guidance, high force transmission |
| **Rack and pinion** | Piston-driven pinion moves two racks in opposite directions | Symmetric motion, smooth, wide stroke |
| **Lever / toggle** | Linkage amplifies force near the end of stroke | High force at end of stroke, partial self-locking |
| **Direct piston drive** | Each jaw acts as or is attached to a piston | Simple, fast, long stroke possible |
| **Lead or ball screw** | Rotary motor drives a screw with opposing threads or a symmetric linkage | Controllable force, position feedback |
| **Cam or scissor** | Cam profile drives the jaws | Compact, tailored force curve |

**Checkpoint**

*Q: Why do many grippers use a wedge or toggle mechanism instead of a direct piston?*

*A:* Wedge and toggle designs give a large force gain and good jaw guidance in a compact package, and some designs partly self-lock, which helps retain the part if pressure drops.

### Guidance and Load Capacity

The fingers attach to the jaws, and any force applied away from the guide center produces **moments** at the jaw guide. Datasheets state maximum allowed moments and forces:

- $M_x$: moment about the axis along the jaw travel direction (rolling)
- $M_y$: moment about the axis perpendicular to jaw travel and parallel to the gripper face (pitching)
- $M_z$: moment about the axis along the finger length (yawing)
- $F_z$: allowed force along the finger length
- $F_x$ or $F_y$: allowed side forces

A common design check combines loads into a utilization ratio:

$$\frac{F_z}{F_{z,max}} + \frac{M_x}{M_{x,max}} + \frac{M_y}{M_{y,max}} + \frac{M_z}{M_{z,max}} \le 1$$

[Unverified] Manufacturers use different combined-load criteria; follow the specific datasheet's formula.

**Moment from finger length.** A part of weight $W$ held at distance $d$ from the jaw guide produces a moment $M = W\,d$ on the guide. Longer fingers increase $M$ and reduce usable payload.

**Key Points**

- Keep finger length **as short as practical**.
- Place the part's center of gravity as close to the gripper body as possible.
- Account for acceleration in $M$: replace $W$ with $m(g + a)$ in the worst direction.
- Grip force quoted in datasheets assumes a specific finger length or a derating curve. Exceeding that length reduces the available force.

### Grip Force Calculation

#### Step 1: Friction Grip Force

For a friction (force-fit) grip, each of two fingers contributes a friction force $\mu F_G$ (assuming each finger pushes with force $F_G$). The total friction force available to resist the load is $2\mu F_G$.

The load to resist is the weight plus inertial effects:

$$F_{load} = m\,(g + a)$$

Using the worst-case acceleration direction (for example, upward robot acceleration adds to gravity).

Required grip force per finger, with safety factor $S$:

$$F_G = \frac{m\,(g + a)\,S}{2\,\mu}$$

[Inference] This assumes the load acts parallel to the finger surfaces (vertical grasp of a vertical-face part) and a coefficient of friction that is known and stable.

#### Step 2: Different Orientations

When the part is held with fingers horizontal and the load is perpendicular to the gripping direction, the friction formula above applies. If the load acts along the gripping axis (part being pulled out or pushed between the fingers), the grip direction must not allow the part to slide; here, form fit or stops are needed.

| Typical safety factors | Value |
| --- | --- |
| Low-risk, smooth motion, known friction | 2 |
| Typical industrial use | 2 to 3 |
| High acceleration, shock, uncertain friction, or hazardous drop | 4 or more |

[Unverified] Safety factors vary by company practice and by standard; confirm applicable requirements.

#### Step 3: Typical Friction Coefficients

| Pair | Approximate $\mu$ |
| --- | --- |
| Steel on steel, dry, smooth | about 0.1 to 0.2 |
| Steel on steel, oily | lower than dry; can be below 0.1 |
| Polyurethane or rubber pad on metal | about 0.4 to 0.8 |
| Serrated or textured pads on metal | effective values higher but can mark the part |

[Unverified] These ranges are generalizations; actual $\mu$ depends on surface finish, contamination, and pressure. Measure for the actual part and pad.

### Worked Example 1: Pneumatic Gripper Sizing

**Requirement:** Hold a 2.0 kg cast aluminum housing with a robot moving at up to $a = 5\ \text{m/s}^2$. Pads are polyurethane on dry metal with $\mu = 0.5$. Safety factor $S = 2$. The gripper is a two-finger design, with the part held vertically between flat faces. Fingers are 60 mm long, and the gripper's datasheet quotes force at 40 mm finger length.

```python
import math

m  = 2.0      # kg
a  = 5.0      # m/s^2 (worst-case, adds to gravity)
g  = 9.81     # m/s^2
mu = 0.5      # polyurethane on metal (assumed)
S  = 2.0      # safety factor
n_fingers = 2

F_load = m * (g + a)                   # N
F_G_total = F_load * S / mu            # total clamp force needed (both fingers share via friction)
# Friction from 2 contact faces: 2 * mu * F_G >= F_load * S  ->  F_G >= F_load*S/(2*mu)
F_G_per_finger = F_load * S / (n_fingers * mu)

print(f"Load to resist: {F_load:.2f} N")
print(f"Required grip force per finger (F_G): {F_G_per_finger:.2f} N")
print(f"Total clamp force if summed: {2*F_G_per_finger:.2f} N")
```

**Output** (computed by hand from the formulas)

```text
Load to resist: 29.62 N
Required grip force per finger (F_G): 59.24 N
Total clamp force if summed: 118.48 N
```

**Interpretation.** Each finger must press with at least about 59 N. Because the grip force in datasheets is usually quoted as the **total** gripping force (sum of both jaws) unless stated otherwise [Unverified: this varies by manufacturer, check the definition], the sizing target may be interpreted as either about 59 N (per finger) or about 118 N (total). Always confirm which definition the datasheet uses before selecting a model.

**Finger length correction.** The datasheet force applies at 40 mm, but the fingers are 60 mm long. The derating factor depends on the manufacturer's chart. [Inference] If the chart shows, for example, a 15% reduction at 60 mm for the chosen model, the selected gripper must provide at least $59.24/0.85 \approx 69.7$ N per finger at the nominal length. Use the real chart rather than this assumed value.

**Moment check.** The part's center of gravity is about 60 mm from the jaw guide. Weight-induced moment:

$$M = m\,(g + a)\,d = 2.0 \times 14.81 \times 0.060 = 1.78\ \text{N·m}$$

Compare this against the datasheet's $M_x$, $M_y$, or $M_z$ limit for the corresponding orientation, depending on how the load is oriented relative to the jaw. If $M$ exceeds a rating (or the combined utilization exceeds 1), choose a larger gripper or shorten the fingers.

### Worked Example 2: Electric Gripper Force Adjustment

**Scenario:** A delicate plastic housing of 0.3 kg is to be held with limited force to avoid deformation. The robot's acceleration is 3 m/s², $\mu = 0.4$, $S = 2$.

- $F_{load} = 0.3 \times (9.81 + 3) = 3.84$ N
- Required per finger: $F_G = 3.84 \times 2 / (2 \times 0.4) = 9.6$ N

An electric gripper with force control can be set to about 10 to 12 N, below the part's deformation limit. A pneumatic gripper of similar size might deliver tens to hundreds of newtons at 6 bar, and would need a pressure regulator to reduce the force; [Inference] this makes it less suited to delicate parts unless low-pressure regulation is added.

### Finger Design

Fingers are often custom parts mounted to the jaws, and they determine whether the gripper works with the actual part.

**Design guidelines**

- **Keep fingers short and stiff**: deflection reduces grip force and positional accuracy. Cantilever deflection under load $F$ at length $L$ with stiffness $EI$ is $\delta = F L^3 / (3EI)$.
- **Minimize mass**: finger mass adds to the moving payload and, for pneumatic grippers, affects closing dynamics. Use aluminum, engineered plastic, or 3D-printed materials where loads allow; use hardened steel only where wear demands it.
- **Pads and inserts**: use replaceable polyurethane, rubber, or soft metal pads to protect the part and raise friction. Use serrated or hardened inserts for rough castings.
- **Contact geometry**: a V-groove on each finger self-centers round parts and gives two-line contact for stability. A flat pad suits flat or prismatic surfaces.
- **Form-fit features**: pockets, steps, or locating pins provide positive retention against slip.
- **Part presence and clearance**: include chamfers or lead-in features to tolerate positioning error.
- **Interference check**: confirm fingers clear neighboring parts, the workpiece's other features, and fixtures when open.
- **Mounting**: use dowel pins plus screws for repeatable finger re-installation after a change.
- **Fatigue and stress**: calculate bending at the finger root. For a rectangular finger of width $b$ and thickness $t$ loaded by $F$ at length $L$: $\sigma = 6FL/(b t^2)$. Compare against the material's allowable stress with a safety factor.

**Example:** An aluminum finger (6061-T6, assumed yield about 240 MPa [Unverified: typical value]) of width $b = 20$ mm, thickness $t = 8$ mm, length $L = 60$ mm carries 60 N at the tip:

$$\sigma = \frac{6 \times 60 \times 0.060}{0.020 \times 0.008^2} = \frac{21.6}{1.28\times10^{-6}} \approx 16.9\ \text{MPa}$$

This is far below yield, so strength is not the problem. Deflection is more critical: with $E \approx 69$ GPa and $I = bt^3/12 = 8.53\times10^{-10}\ \text{m}^4$, $\delta = FL^3/(3EI) = 60 \times 0.060^3 / (3 \times 69\times10^{9} \times 8.53\times10^{-10}) \approx 0.073$ mm. [Inference] That value is acceptable for many tasks but may matter for precision assembly.

### Technical Specifications

| Specification | Meaning | What to check |
| --- | --- | --- |
| **Stroke (per jaw or total)** | Travel available | Confirm whether the quote is per jaw or total; part size range plus tolerance must fit |
| **Grip force** | Force at specified pressure or current, at a stated finger length | Total versus per-finger definition; derating with finger length |
| **Opening and closing time** | Time to complete a stroke | Cycle time budget, especially for pneumatic and electric differences |
| **Repeat accuracy** | Return-to-position consistency | Needed for assembly and insertion |
| **Max finger length / weight** | Rated limits for fingers | Include custom finger mass |
| **Moment and force limits** | $M_x, M_y, M_z, F_z$ ratings | Combined load check |
| **Weight** | Gripper body mass | Affects robot payload and cobot ratings |
| **Operating pressure / voltage** | Supply requirement | Compatibility with the cell |
| **IP rating / environment** | Dust and liquid protection | Washdown, machining coolant, cleanroom |
| **Lifetime** | Cycles before maintenance | Service planning |
| **Safe-state behavior** | What happens at power or pressure loss | Single-acting or self-locking options |

### Sensing, Feedback, and Control

**Sensors**

- **End-of-stroke or position switches**: magnetic reed or Hall sensors detect open and closed positions.
- **Analog position sensors**: provide continuous jaw position for part-size verification.
- **Motor encoders** (electric grippers): position and speed; current gives a force estimate.
- **Force or pressure sensing**: pressure sensors on pneumatic lines, or strain gauges in fingers or jaws.
- **Part-present detection**: infers presence from jaw position when closed.

**Control modes (electric grippers)**

- **Position control**: move to a specified jaw opening.
- **Force control**: close with a limited current or torque, which limits clamp force.
- **Velocity control**: manage the closing speed to avoid impact.
- **Grip detection**: stall detection or current threshold marks contact.

**Key Points**

- Closing speed affects impact force on fragile parts. Many electric grippers close fast to near contact, then slow to force-limited approach.
- For pneumatic grippers, use **flow-control valves** (speed controllers) to limit closing speed and avoid impact.
- Use **part-presence verification**: after closing, check that the jaw position matches the expected part width within tolerance. This detects missed picks and drops.
- Combine **two-stage commands** (approach, then grip) for sensitive parts.

### Fail-Safe and Safety Considerations

- **Loss of power or pressure**: choose a design that fails to the safe state for the application. Spring-close or self-locking drives hold the part. Spring-open drives release it. Select based on a risk assessment.
- **Holding check valves or accumulators**: for pneumatic grippers, a check valve can maintain pressure during a brief supply loss. [Inference] This does not replace a mechanical safe-state design for hazardous drops.
- **Pinch hazards**: the gap between closing fingers can trap fingers or hands. For collaborative operation, use force-limited (and speed-limited) grippers and guarded finger designs.
- **Collaborative standards**: ISO/TS 15066 gives biomechanical limits for contact in collaborative operation, and ISO 10218 covers industrial robot safety. [Unverified] Confirm which editions apply and how they treat grippers and tools in your risk assessment.
- **Stored energy**: remove or protect springs and pressurized volumes when servicing.
- **Dropped-part risk**: consider guards, nets, or secondary retention for heavy parts or overhead operations.
- **Maintenance**: inspect jaws, guides, and fasteners; lubricate per manufacturer; replace pads and seals at intervals.

### Comparison with Other Gripper Types

| Property | Two finger parallel | Angular (pivoting) | Three finger centric | Vacuum | Magnetic |
| --- | --- | --- | --- | --- | --- |
| Jaw motion | Linear, parallel | Pivoting arc | Linear, three-way symmetric | None | None |
| Part centering | Self-centering on line | Arc-dependent | Centers on axis (round parts) | Not applicable | Not applicable |
| Stroke for given size | Moderate to large | Larger opening for same footprint | Moderate | Not applicable | Not applicable |
| Part geometry | Prismatic, cylindrical, many shapes | Round, long, irregular | Round parts | Flat, smooth surfaces | Ferromagnetic parts |
| Finger flexibility | High (custom fingers) | High | Moderate | N/A | N/A |
| Typical cost | Low to moderate | Low | Moderate | Low to moderate | Moderate |

[Unverified] These comparisons are generalizations. Specific products can depart from them.

### Selection Procedure

```mermaid
flowchart TD
    A["Define part: size range, mass, material, surface, fragility"] --> B["Define motion: acceleration, orientation, cycle time"]
    B --> C["Choose grip type: external, internal, force-fit or form-fit"]
    C --> D["Compute required grip force with friction and safety factor"]
    D --> E["Choose actuation: pneumatic, electric, hydraulic"]
    E --> F["Pick gripper size with stroke and force at actual finger length"]
    F --> G["Check moments and combined load limits"]
    G --> H{"Within limits?"}
    H -- "No" --> I["Shorten fingers, reduce mass, or select larger gripper"]
    I --> F
    H -- "Yes" --> J["Design fingers and pads, check deflection and clearance"]
    J --> K["Add sensing, speed control, and fail-safe behavior"]
    K --> L["Validate with prototype drop and cycle tests"]
```

**Step-by-step checklist**

1. Record the **part data**: dimensions and tolerance range, mass, material, surface, fragility, and orientation during handling.
2. Record **motion data**: maximum acceleration, jerk or shock, orientation changes, and cycle time target.
3. Choose **grip type** (external, internal) and whether **form fit** can be added.
4. Compute **required grip force** with friction and safety factor.
5. Pick **actuation type** from environment and control needs.
6. Choose a **gripper size** with enough stroke (part tolerance plus clearance) and force **at the actual finger length**.
7. Check **moment and force limits**, including inertial loads.
8. Design **fingers** for stiffness, low mass, correct pads, and clearance.
9. Specify **sensors and control**: part-present checks, speed control, force limits.
10. Define **safe-state behavior** and complete the risk assessment.
11. **Test** with real parts: slip tests under maximum acceleration, repeated cycles, and drop recovery.

### Worked Example 3: Stroke and Tolerance Check

**Requirement:** Handle parts ranging from 40 mm to 48 mm wide, with 2 mm clearance each side when open.

- Open width needed: $48 + 2 \times 2 = 52$ mm
- Closed width must reach: 40 mm
- Required total stroke (jaw-to-jaw opening range): $52 - 40 = 12$ mm

If the gripper datasheet quotes **stroke per jaw**, the total change in opening is twice the per-jaw value, so a model with 6 mm per jaw covers exactly 12 mm and has no margin. Choose at least a model with a margin (for example, 8 mm per jaw, [Inference] giving 16 mm total) to allow for finger offsets, wear, and tolerance stack.

### Common Problems and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Part slips during motion | Grip force too low, low $\mu$, high acceleration | Raise force (within limits), use higher-friction pads, add form fit, reduce acceleration |
| Part marks or deformation | Force too high, hard pads | Use force-controlled gripper, soft pads, larger contact area |
| Jaw play or wear | Overloaded moments, long fingers | Shorten fingers, reduce load, replace guide components, choose larger model |
| Slow or uneven closing (pneumatic) | Supply restriction, unbalanced flow controls, contaminated seals | Check tubing size, valves, filtration, and lubrication per manufacturer |
| Part dropped at power loss | Wrong safe-state design | Use spring-close or self-locking variant, add secondary retention |
| Inaccurate pick position | Finger deflection, uneven pads, asymmetric part | Stiffen fingers, check alignment, use locating features |
| Overheating (electric) | Sustained high holding current | Use self-locking mechanism, reduce holding force, add duty cycle limits |
| Vibration or chatter | Resonant finger, loose mounting | Shorten fingers, add dowel pins, tighten fasteners, damp the structure |

### Applications

- **Machine tending**: long-stroke grippers with robust fingers handle blanks and finished parts, often with double-gripper heads to swap parts in one motion.
- **Assembly**: electric grippers with force control and position feedback handle insertion-sensitive parts.
- **Packaging and palletizing**: wide-stroke pneumatic grippers handle cartons, bottles, and trays.
- **Medical and laboratory**: small electric grippers with force limits handle tubes, vials, and plates, often with clean surfaces and low particle generation.
- **Cobot work**: integrated electric grippers with built-in force limiting and soft finger covers.
- **Food handling**: grippers with hygienic materials, washdown-rated bodies, and food-safe pads. [Unverified] Confirm material approvals for food contact with the manufacturer and applicable regulations.

### Conclusion

A two finger parallel gripper converts an actuator's force into symmetric, parallel linear jaw motion that clamps a part by force fit or form fit. Its success depends on correct **grip force sizing** from the friction relation $F_G = \dfrac{m(g+a)S}{2\mu}$, on respecting **moment and finger-length limits**, on well-designed **fingers and pads**, and on matching **actuation type** (pneumatic, electric, hydraulic) and **safe-state behavior** to the application. A structured selection procedure and real-part validation tests turn a catalog choice into a reliable cell.

[Unverified] I cannot verify product-specific figures such as friction coefficients, safety factors, and force-derating behavior against current manufacturer datasheets; treat them as planning estimates and confirm them for the specific gripper, pads, and part you select.

### Related Topics

- Angular (pivoting) grippers and their kinematics
- Three finger centric and multi-finger grippers
- Finger and jaw design, including soft pads and quick-change systems
- Electric servo gripper control and force sensing
- Pneumatic circuit design for grippers (valves, regulators, speed control)
- Vacuum and magnetic gripping as alternatives
- Collaborative gripper safety (ISO/TS 15066, risk assessment)
- Grasp stability analysis, friction cones, and form closure