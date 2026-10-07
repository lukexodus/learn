## Adjustable and Multi-Position Finger Systems


Adjustable and multi-position finger systems are gripper finger and jaw designs that can be reconfigured, either manually or automatically, to handle different part sizes, shapes, or grip locations without fabricating a new set of fingers for each variant. They trade the rigidity and simplicity of a dedicated, single-purpose finger for flexibility, shorter changeover time, and reduced tooling inventory. They are common in high-mix production, packaging, machine tending, palletizing, and flexible assembly cells.

### Fundamentals and Motivation

#### Why Adjustability Matters

- **High-mix, low-volume production:** Many part variants share one cell; dedicated fingers for each would multiply tooling cost and changeover time.
- **Stroke limitation:** A gripper's stroke is fixed. Adjustable finger position extends the effective grip range beyond the native jaw travel.
- **Tooling inventory reduction:** One adjustable finger family can replace many custom finger sets.
- **Faster changeover:** Repositioning or swapping a locating feature is quicker than removing and re-teaching an entire finger.
- **Prototyping and development:** Adjustable fingers let engineers find the right grip location before committing to machined custom fingers.

#### Fundamental Trade-Offs

| Attribute | Fixed Dedicated Fingers | Adjustable / Multi-Position Fingers |
| --- | --- | --- |
| Rigidity | Highest (single piece or minimal joints) | Lower (extra joints, clamps, and slides add compliance) |
| Positional repeatability | Highest | Depends on the locating method; can be good with hard stops and pinned positions |
| Changeover time | Longest (swap the full finger) | Short (adjust or reposition) |
| Part-specific optimization | Best | Compromise |
| Tooling variety needed | High | Lower |
| Mass at the gripper | Minimal | Higher (added mechanism) |
| Cost per variant | Higher across many variants | Lower across many variants |
| Failure points | Fewer | More (clamps, pins, actuators) |

A key design rule: every added adjustment joint adds compliance and stack-up tolerance, so add adjustability only where the application needs it.

### Categories of Adjustable Finger Systems

#### Classification by Adjustment Method

1. **Manual, tool-based adjustment:** A person loosens and retightens fasteners to move the finger or the tip.
2. **Manual, tool-free adjustment:** Levers, cams, knobs, or spring-loaded plungers allow adjustment by hand.
3. **Indexed (discrete) positions:** Hole patterns, detents, or serrated (Hirth-style or rack) interfaces provide repeatable fixed positions.
4. **Continuous (infinite) positions:** Slots, sliding rails, or clamped rods allow any position within a range.
5. **Automatic, actuated adjustment:** A servo, stepper, or pneumatic axis repositions the fingers under program control.
6. **Modular, swappable tips:** A common finger base accepts different tips through quick-change interfaces.
7. **Self-adapting (passive) fingers:** Underactuated or compliant mechanisms conform to different shapes without explicit adjustment.

#### Comparison of Methods

| Method | Repeatability | Speed of Change | Rigidity | Typical Use |
| --- | --- | --- | --- | --- |
| Slotted fingers with clamp screws | Moderate | Slow to moderate | Moderate | Prototyping, low-changeover cells |
| Pinned hole-pattern fingers | High | Moderate | High | Repeatable sets of known part sizes |
| Serrated or toothed interface | High | Moderate | High | Stepped positions with strong hold |
| Rail and clamp (continuous) | Moderate | Moderate | Moderate | Wide size ranges with occasional changes |
| Quick-change tip interface | High | Fast | High | Frequent switching between defined tips |
| Servo-driven repositioning axis | High (encoder-limited) | Very fast, automatic | Moderate | Fully automated mixed-model lines |
| Underactuated or compliant fingers | N/A (adaptive) | None required | Lower | Unstructured or highly variable shapes |

### Mechanical Design of Manual Adjustment

#### Slot and Clamp Systems

- A finger with a machined slot slides along a base and is fixed with one or more clamp screws.
- Use **two or more fasteners** or a clamped dovetail or T-slot to resist rotation about a single screw.
- Add **locating edges or dowel-pin holes** to reproduce known positions, so the screw only clamps rather than locates.
- Friction clamping capacity limits the load: the holding force must exceed the applied gripping and inertial load with a margin.

Clamping capacity from a screw preload $F_p$ over $n$ screws with friction coefficient $\mu_c$ at the clamp interface:

$$F_{hold} = n \, \mu_c \, F_p$$

The required holding force must exceed the sum of grip reaction and inertial loads times a safety factor $S$:

$$F_{hold} \geq S \, (F_{grip,reaction} + m_{part}\, a)$$

Torque-to-preload conversion depends on thread friction and lubrication, so the preload should be specified from the fastener manufacturer's data and torque method rather than assumed. [Inference: the torque-to-preload relationship varies notably with surface condition, so torque-controlled assembly alone gives a wide preload scatter.]

#### Indexed Positions and Detents

- **Hole patterns:** A grid of dowel or screw holes at fixed pitch $p$ gives discrete finger positions. The step size equals the pitch, so choose $p$ to match the range of part-size increments.
- **Serrated interface (toothed clamping):** Mating serrated faces lock the finger at discrete steps and resist slip under high load far better than a plain friction clamp.
- **Spring plunger or ball detents:** Fast, tool-free indexing, with holding force limited by spring load, so better suited to light payloads.
- **Rack-and-pinion or lead-screw with lock:** Fine adjustment with a locking mechanism.

Number of reachable positions across an adjustment range $L$ with pitch $p$:

$$N_{pos} = \left\lfloor \frac{L}{p} \right\rfloor + 1$$

Where two fingers must move symmetrically about the gripper centerline, use a **mirrored scale or a symmetric pattern** so both jaws set to the same graduation. Some designs use a centered, opposing-thread lead screw (one right-hand and one left-hand thread) so that turning a single knob moves both fingers symmetrically.

#### Continuous Adjustment

- **Sliding rail with locking cam or clamp lever:** Infinite positioning inside the travel; use a graduated scale or a digital indicator for repeatability.
- **Telescoping or extensible fingers:** Adjust finger length; watch bending stiffness because deflection scales with the cube of the cantilever length.

Deflection of a finger of effective length $L_f$ treated as a cantilever with tip load $F$, modulus $E$, and second moment of area $I$:

$$\delta = \frac{F \, L_f^3}{3 E I}$$

This shows why extending a finger sharply increases deflection, with corresponding loss of grip accuracy and force transmission. Keep extension to the minimum needed and use stiffer cross-sections or ribbing.

### Multi-Position Grip Strategies

#### Multi-Step (Stepped) Fingers

- **Stepped or terraced jaws:** Different steps on one finger grip different diameters or thicknesses; the robot selects the step by adjusting the approach or the jaw stroke.
- **Dual-diameter and multi-diameter V-grooves:** Several V-grooves of different sizes along the finger length accommodate a range of round parts.
- **Combined internal and external grip:** The same jaw pair grips a part on its outer surface by closing, or on an inner bore by expanding, using different finger features.

#### Dual-Position and Multi-Zone Gripping

- **Dual-station grippers:** Two independent gripper pairs on one body, allowing pick-and-place exchange (pick the new part while holding the old).
- **Multi-position grippers on an indexing or rotating head:** A turret or rotary head presents different finger sets, and the robot selects one by rotating it into position.
- **Pivoting or flip-over fingers:** A finger that flips or swivels between two orientations, exposing two different tip profiles.

#### Programmable Stroke as Adjustability

- **Electric grippers with programmable position:** Software sets jaw opening, allowing different part widths with one physical finger set. This is often the simplest adjustability for parts within the stroke range.
- **Pneumatic grippers with adjustable stroke stops or intermediate position sensors:** Mechanical or magnetic stops limit the open or closed position, and some designs offer three-position variants (open, intermediate, closed).

### Automatic and Actuated Adjustment

#### Servo-Driven Finger Repositioning

- A servo or stepper axis, often a lead screw or belt drive, moves the finger carriage along a rail.
- The robot or PLC commands a recipe-based finger position for each part type.
- Encoders provide position feedback; a homing routine (reference to a hard stop or a sensor) establishes the zero.
- Design considerations include backlash, stiffness under grip reaction load, and holding without power (self-locking lead screw, brake, or locking pin).

Positioning resolution for a lead-screw axis with lead $\ell$ and encoder resolution $r$ counts per revolution:

$$\Delta x = \frac{\ell}{r}$$

Actual accuracy is usually limited by backlash, screw error, and mechanical deflection rather than encoder resolution.

#### Pneumatic Multi-Position Actuation

- **Stacked or tandem cylinders** give several discrete stroke positions (for example, two cylinders in series provide three or four positions).
- **Adjustable end stops** with hard positive locations offer high repeatability at low cost.
- **Locking cylinders** hold position if air pressure is lost.

#### Self-Adjusting and Adaptive Approaches

- **Underactuated fingers:** Linkage-based fingers with fewer actuators than degrees of freedom, closing around a part until contact and distributing force across segments.
- **Fin Ray-type and compliant fingers:** Structures that deform passively to conform to varied shapes; they reduce the need for adjustment but offer less positional precision.
- **Soft-robotic fingers:** Pneumatic or fluidic chambers adapt to shape; suited to delicate or irregular items.
- **Granular jamming grippers:** A membrane filled with granules conforms to the object and then stiffens under vacuum.
- **Sensor-guided adaptation:** Vision or tactile feedback drives finger position, grip location, or force during the pick.

### Modular and Quick-Change Finger Architectures

#### Finger Base with Interchangeable Tips

- A **standard base finger** carries a **quick-change tip interface**; different tips (flat pad, V-block, form-fit, soft pad, needle) are swapped for each part family.
- Locating features (dowel pins, dovetails, keyed slots, or tapered seats) reproduce tip position; clamping features (screws, cams, or spring latches) retain it.
- Aluminum blank fingers can be machined to suit a part, or a family of 3D-printed tips can be produced quickly for prototyping.

#### Automatic Finger Changing

- **Finger-change stations:** The robot places its current fingers in a rack and picks up a different set, using an automatic tool changer at the finger level or a gripper-level changer.
- **Tool-changer versus finger-changer:** Changing the whole gripper is simpler for large differences; changing only the fingers keeps the gripper body and reduces the number of stored assemblies.
- **Considerations:** Air and signal pass-through (if the fingers contain sensors), locking reliability, cleanliness of interface surfaces, and cycle time of the change.

#### Modular Construction Systems

- **Construction-kit grippers:** Standardized rails, clamps, posts, and pads let users build custom fingers without machining.
- **Standard T-slot or aluminum profile bases** allow rapid layout changes.
- **Reference documentation:** Record each configuration with settings, positions, and photos so it can be reproduced.

### Illustration: Adjustment Concepts

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="sans-serif" font-size="12">
<title>Adjustable Finger Concepts (svg_diagram)</title>
<text x="350" y="20" text-anchor="middle" font-weight="bold">Adjustable Finger Concepts (svg_diagram)</text>


<text x="115" y="48" text-anchor="middle" font-weight="bold">Slotted, clamped</text>

<rect x="30" y="60" width="170" height="24" fill="`#90a4ae`" stroke="#333" />

<rect x="60" y="66" width="90" height="12" rx="6" fill="`#eceff1`" stroke="#333" />

<circle cx="90" cy="72" r="4" fill="#333" />

<rect x="150" y="84" width="24" height="70" fill="`#607d8b`" stroke="#333" />

<text x="115" y="180" text-anchor="middle">Continuous position,</text>

<text x="115" y="196" text-anchor="middle">friction clamp</text>



<text x="350" y="48" text-anchor="middle" font-weight="bold">Indexed hole pattern</text>

<rect x="265" y="60" width="170" height="24" fill="`#90a4ae`" stroke="#333" />

<circle cx="285" cy="72" r="4" fill="`#eceff1`" stroke="#333" />

<circle cx="315" cy="72" r="4" fill="`#eceff1`" stroke="#333" />

<circle cx="345" cy="72" r="4" fill="#333" />

<circle cx="375" cy="72" r="4" fill="`#eceff1`" stroke="#333" />

<circle cx="405" cy="72" r="4" fill="`#eceff1`" stroke="#333" />

<rect x="333" y="84" width="24" height="70" fill="`#607d8b`" stroke="#333" />

<text x="350" y="180" text-anchor="middle">Discrete positions,</text>

<text x="350" y="196" text-anchor="middle">pin-located</text>



<text x="585" y="48" text-anchor="middle" font-weight="bold">Servo-driven carriage</text>

<rect x="500" y="60" width="170" height="24" fill="`#90a4ae`" stroke="#333" />

<line x1="510" y1="72" x2="660" y2="72" stroke="#333" stroke-width="2" stroke-dasharray="4,3" />

<rect x="510" y="50" width="30" height="44" fill="`#ffb74d`" stroke="#333" />

<text x="525" y="46" text-anchor="middle" font-size="10">Motor</text>

<rect x="590" y="84" width="24" height="70" fill="`#607d8b`" stroke="#333" />

<text x="585" y="180" text-anchor="middle">Programmable position,</text>

<text x="585" y="196" text-anchor="middle">recipe-driven</text>

<line x1="30" y1="240" x2="670" y2="240" stroke="#333" stroke-width="2" />
<text x="115" y="262" text-anchor="middle">Lower cost, slower change</text>
<text x="585" y="262" text-anchor="middle">Higher cost, automatic change</text>
<polygon points="670,240 660,235 660,245" fill="#333" />
</svg>

### Selection Workflow

```mermaid
flowchart TD
    A[Characterize part family: sizes, shapes, masses, surfaces] --> B{Variation within gripper stroke?}
    B -- Yes --> C[Use programmable or stepped stroke with fixed fingers]
    B -- No --> D{Changeover frequency?}
    D -- Rare --> E[Manual adjustable or slotted fingers]
    D -- Frequent, known set --> F[Indexed positions or quick-change tips]
    D -- Frequent, automated line --> G{Number of variants?}
    G -- Few --> H[Multi-position gripper or turret head]
    G -- Many --> I[Servo-driven fingers or automatic finger changer]
    C --> J[Validate rigidity, repeatability, and grip force]
    E --> J
    F --> J
    H --> J
    I --> J
    J --> K{Meets accuracy and cycle-time needs?}
    K -- No --> L[Reduce joints, add hard stops, or use dedicated fingers]
    K -- Yes --> M[Document settings and add verification sensors]
    L --> J
```

### Worked Example

**Example**

A cell handles round housings in three sizes, with outside diameters of 40 mm, 55 mm, and 70 mm. The parallel gripper has 20 mm total stroke, so the 30 mm spread between sizes cannot be covered by stroke alone. The parts are 1.2 kg, with a friction coefficient of 0.5 (pad on part), $n = 2$ contact surfaces, acceleration $a = 6\ \text{m/s}^2$, and a safety factor $S = 2$. Changeovers occur several times per shift with a known set of three sizes.

Step 1: required grip force per finger (vertical and inertial combined):

$$F_g = \frac{m (g + a) S}{n \mu} = \frac{1.2 \times (9.81 + 6) \times 2}{2 \times 0.5} \approx 38.0\ \text{N}$$

Step 2: choose the adjustment method. Because the size set is known and changeovers are frequent, an indexed-position finger with dowel-pin holes is selected. The nominal jaw spacing must move by the difference between diameters, so each finger shifts by half the difference:

$$\Delta x_{finger} = \frac{55 - 40}{2} = 7.5\ \text{mm}, \quad \Delta x_{finger} = \frac{70 - 55}{2} = 7.5\ \text{mm}$$

A hole pitch of $p = 7.5\ \text{mm}$ gives the three required positions, so three holes per finger are drilled at 7.5 mm spacing (positions 0, 7.5, and 15 mm).

Step 3: check that the stroke covers each configuration. At each indexed position, the gripper needs to open a bit wider than the part for clearance. With 20 mm stroke and about 4 mm clearance per side, the residual stroke is comfortably within the range for all three positions once the fingers are indexed.

Step 4: check clamp holding. Each finger uses two screws with a friction coefficient $\mu_c = 0.15$ at the clamp interface and a screw preload of $F_p = 3{,}000\ \text{N}$:

$$F_{hold} = n \mu_c F_p = 2 \times 0.15 \times 3{,}000 = 900\ \text{N}$$

Required holding, using the grip reaction along the slide direction as the dominant load (dowel pins carry the location, so the clamp only needs to resist stray loads):

$$F_{req} = S\,(F_{grip,reaction} + m a) = 2 \times (38.0 + 1.2 \times 6) \approx 90.4\ \text{N}$$

**Output**

The 900 N holding capacity is roughly ten times the 90 N requirement, so the clamp is adequate, and the dowel pins provide the repeatable position. Three pin-located positions at 7.5 mm pitch cover all three diameters, and the jaws keep a full-stroke reserve for approach clearance.

**Conclusion**

Indexed pin locations give repeatable, fast changeover for a known size set, with a clamp margin that keeps the pins from carrying load. The calculation uses idealized friction and preload values, so verify holding force and position repeatability on the built assembly, and confirm that finger stiffness under load keeps deflection within the tolerance needed for the part. Actual results may vary.

### Stiffness, Accuracy, and Repeatability Considerations

#### Sources of Error in Adjustable Systems

- **Joint compliance:** Every clamped interface deflects under load; treat the series of joints as springs in series.
- **Tolerance stack-up:** Slot clearance, pin-to-hole clearance, and clamp seating all add to the position error.
- **Backlash:** In lead-screw and rack systems, direction of approach changes final position; approach from the same direction each time.
- **Thermal effects:** Differential expansion between finger and base materials shifts position.
- **Wear and fretting at adjustment interfaces:** Repeated repositioning wears locating surfaces and pins.
- **Human setting error:** Manual adjustment depends on operator technique; mistake-proofing features reduce it.

Effective stiffness of joints in series:

$$\frac{1}{k_{total}} = \sum_{i} \frac{1}{k_i}$$

The softest joint dominates, so improving the least stiff element gives the most benefit.

#### Improving Accuracy

- Use **hard stops and dowel pins for location**, and clamps only for retention.
- Use **kinematic or over-constrained but precise locating** features (for example, a pin and a diamond pin) to avoid over-constraint conflict.
- **Approach positions from a consistent direction** to eliminate backlash effects.
- Add **verification sensors** (proximity, magnetic, or encoder-based) that confirm the finger position before the cycle starts.
- **Calibrate** with a reference part or gauge after each changeover.
- **Minimize cantilever length** and finger mass to lift natural frequency and reduce deflection.

### Mistake-Proofing and Setup Verification

- **Color-coding and numbered positions** on fingers and bases.
- **Keyed or asymmetric interfaces** so a tip or finger cannot be installed backwards or on the wrong side.
- **Position sensors per configuration** that report which position is set, interlocked with the recipe in the controller.
- **Go/no-go check parts** placed in the gripper before starting production.
- **Vision-based verification** of finger configuration.
- **Interlocks:** The program refuses to start if the detected configuration does not match the selected part recipe.
- **Setup sheets and photographs** at the cell, with a clear standard work procedure.

### Control and Programming Aspects

- **Recipe management:** Store finger positions, gripper stroke, grip force, and speed as part of each product recipe.
- **Part-presence and part-size detection:** Use jaw position feedback at closed-on-part to confirm the correct size was picked; a mismatch indicates a wrong part or a wrong configuration.
- **Adaptive grip force:** Scale force to the detected part type or mass.
- **Coordinated motion:** For servo-driven fingers, sequence finger repositioning during robot transit so it does not add to cycle time.
- **Tool center point (TCP) management:** If adjustment changes the geometry of the grip point, update or select the corresponding TCP per configuration.
- **Safety:** Automatic finger movement is a pinch and crush hazard; apply appropriate guarding, force limits, and risk assessment.

### Application Examples

- **Machine tending (CNC loading):** Stepped or dual-diameter jaws with manual index for different bar or blank sizes, or automatic finger change between operations.
- **Packaging and case handling:** Adjustable-width fingers or servo-driven fingers to match different package widths.
- **Bottle and container handling:** Adjustable V-fingers or interchangeable neck-grip inserts for varied diameters.
- **Automotive assembly:** Multi-position grippers that pick different subassembly variants on a mixed-model line.
- **Electronics and small-part assembly:** Fine-adjust fingers with micrometer-style positioning for precise placement.
- **Logistics and palletizing:** Adjustable clamp-style fingers for different box sizes.
- **Research and prototyping:** Modular construction kits and 3D-printed variants for fast iteration.

### Common Problems and Mitigations

| Symptom | Likely Cause | Mitigation |
| --- | --- | --- |
| Finger position drifts during production | Insufficient clamp preload, vibration, worn locating surfaces | Increase preload, add dowel pins or serrated interface, replace worn parts |
| Part location varies after changeover | Reliance on friction clamp for location, operator error | Use pin-located positions, add mistake-proofing and verification sensors |
| Fingers deflect under load | Excess extension, low cross-section, compliant joints | Shorten fingers, ribbing or stiffer material, reduce joint count |
| Jaws not centered on gripper axis | Asymmetric adjustment, unequal settings | Use a mirrored scale, opposing-thread lead screw, or synchronized setting |
| Slow changeover | Many fasteners, tool-dependent adjustment | Tool-free levers or cams, quick-change interfaces |
| Wrong configuration run | No setup verification | Position sensors, recipe interlock, keyed interfaces |
| Wear at adjustment interface | Frequent repositioning of soft materials | Hardened pins and bushings, replaceable locating inserts |
| Backlash in servo axis | Lead-screw play | Preloaded nut, consistent approach direction, brake or lock |
| Loss of position on power loss | Non-self-locking drive | Self-locking screw, brake, or mechanical lock |
| Interference with part or fixture at some positions | Not verified across full adjustment range | CAD or physical check of every configuration, including clearance |

### Design Guidelines and Best-Practice Checklist

- Define the part family (size range, mass, shape, surface class) before selecting an adjustment strategy.
- Prefer programmable stroke first when part variation sits within the gripper's travel.
- Choose the simplest mechanism that meets the changeover frequency: pinned holes for known sets, sliding clamps for continuous ranges, servo axes for automatic changes.
- Separate location from clamping: pins or hard stops locate, screws or cams retain.
- Keep the finger length, mass, and number of joints to a minimum.
- Design symmetric adjustments so both jaws move by equal amounts about the centerline.
- Include mistake-proofing, position sensing, and recipe interlocks.
- Verify clearance and grip performance at every configuration, not only the nominal one.
- Specify torque values and preload for clamping fasteners and inspect them periodically.
- Include a homing or reference routine and a verification step after each changeover.
- Document each configuration with settings, photographs, and part numbers.
- Consider safety, including pinch hazards and guarding for automatic adjustment.
- Compare total cost of ownership against dedicated fingers, including changeover time and scrap.

### Standards and References

- Robot and machinery safety for automatic adjustment axes: ISO 10218-1/-2 (industrial robots), ISO/TS 15066 (collaborative operation), and ISO 12100 (risk assessment).
- Gripper and end-effector characteristics and interfaces: ISO 9409-1 (mechanical interface for manipulating industrial robots) and ISO 14539 (object handling with grasp-type grippers); confirm the applicable editions and scope.
- Manufacturer documentation for grippers, finger blanks, and quick-change systems should be treated as the primary source for stroke, force, torque, and mounting specifications.

**Related Topics**

- Gripper finger material selection and surface treatments
- Quick-change finger and tool changer interfaces
- Custom and 3D-printed form-fit gripper fingers
- Underactuated, Fin Ray-type, and soft-robotic adaptive fingers
- Servo-electric gripper programming and recipe management
- Tactile and force sensing for grasp verification
- Finger wear, inspection, and replacement
- Anti-marking and delicate surface protection
- Mistake-proofing and setup verification in flexible cells
- Total cost of ownership for end-of-arm tooling