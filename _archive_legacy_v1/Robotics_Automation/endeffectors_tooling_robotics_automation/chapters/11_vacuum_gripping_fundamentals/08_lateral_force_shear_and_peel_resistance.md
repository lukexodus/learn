## Lateral Force, Shear, and Peel Resistance


Vacuum produces a force normal to the workpiece surface. Any load that is not aligned with the cup axis, whether from horizontal acceleration, a vertical-face hold, an off-center center of mass (CoM), a process force, or a tall part swinging under motion, must be carried by friction, lip stiffness, and the geometry of the cup pattern. Lateral (shear) loads cause the part to slide relative to the cups, while moment loads cause peel, in which cup edges lift progressively until the seal breaks. Because normal capacity is usually much larger than shear or peel capacity, many real failures occur in cases where total axial force was correctly sized. Designing for lateral force, shear, and peel means checking sliding, tilting, and lip roll separately from axial lift, and adding compliance, supports, or mechanical stops where vacuum alone is not enough.

### Fundamentals

#### Load Directions Relative to a Cup

| Load type | Direction | Primary resisting mechanism | Typical failure |
| --- | --- | --- | --- |
| Axial (normal) tension | Along the cup axis, away from the surface | Pressure differential, $F = \Delta p \cdot A_{eff}$ | Seal breaks, part drops |
| Shear (lateral) | Parallel to the surface | Friction $\mu F_N$, lip stiffness, mechanical stops | Part slides, lip rolls or tears |
| Moment (peel or tilt) | Rotation about an axis in the surface plane | Distribution of normal force across a spread cup pattern | Edge cups lift, seal peels open |
| Torsion (twist) | Rotation about the cup axis | Friction over the lip contact area, lip stiffness, multiple cups | Part rotates on the cups |

#### Governing Relationships

Normal capacity of one sealed cup at the working vacuum:

$$F_{N,cup} = \Delta p_{work} \cdot A_{eff}$$

Friction-limited shear capacity, assuming the normal force is provided only by vacuum:

$$F_{shear,max} = \mu \, F_N$$

Required normal force for a shear load $F_h$ with safety factor $S$:

$$F_{N,req} = \frac{F_h \, S}{\mu}$$

Key points:

- The friction coefficient $\mu$ must be measured for the actual lip material, surface, and contamination state. Oil and water can lower it substantially, and dry smooth surfaces can raise it. [Inference: published coefficients vary widely and are indicative only.]
- The normal force available includes the vacuum force plus or minus any load component along the cup axis. A part pulling away from the cup reduces the effective normal force, while a part pressing into it raises it.
- Lip stiffness contributes a small additional lateral resistance, but the lip can roll or deflect, so treat friction as the design basis and lip stiffness as a bonus that is not relied upon.
- Because friction depends on normal force, shear capacity rises with vacuum level and cup area, but on leaky surfaces the working vacuum may be low, so shear capacity must be computed at the working vacuum.

### Sources of Lateral Load

- **Horizontal acceleration:** $F_h = m\,a_h$, from robot moves, rotations, and stops. Emergency-stop deceleration is often the peak.
- **Gravity on inclined or vertical holds:** Component of weight parallel to the cup face, $F_h = m g \sin\theta$ for a face inclined at angle $\theta$ from horizontal.
- **Centripetal and tangential acceleration in rotational moves:** $a_c = \omega^2 r$ and $a_t = \alpha r$ at radius $r$ from the rotation axis.
- **Process forces:** Pressing, insertion, wiping, labeling, marking, drilling, or contact with fixtures.
- **Impact and collision at pick or place:** Short peak loads at contact.
- **Sloshing or shifting contents:** Liquid- or granule-filled parts, bags, and loose bundles create dynamic load changes.
- **Drag from air or hoses:** Air resistance on large sheets at speed, and tugging from routed tubes or cables.

Combined lateral load from a moving part along a direction with acceleration vector $\vec a$:

$$\vec F_{load} = m\,(\vec g + \vec a)$$

Resolve this into components normal and tangential to the cup faces, then apply the checks below to each cup.

### Shear Resistance

#### Shear Capacity of a Cup Group

For $n$ cups of equal normal capacity holding a part in shear, with the same $\mu$ and no axial load component, total shear capacity is approximately:

$$F_{shear,total} = \mu \sum_{i=1}^{n} F_{N,i} = \mu\, n\, \Delta p_{work} A_{eff}$$

and the design requires:

$$F_{shear,total} \geq F_h \, S$$

For a hold on a vertical face where weight itself is a shear load, this becomes the friction-based formula:

$$F_{N,req} = \frac{m\,(g + a)\,S}{\mu}$$

#### Angled Faces

For a face inclined at angle $\theta$ from horizontal (cups underneath at $\theta = 0$ hold the part in tension-free compression; cups on a vertical face at $\theta = 90^\circ$), the weight components normal and tangential to the cup face give:

$$F_{T} = m\,(g + a)\sin\theta, \qquad F_{N,load} = m\,(g + a)\cos\theta$$

Depending on whether the normal component presses the part into or pulls it away from the cups, the friction condition is:

$$\mu\,\big(F_{vac} \mp F_{N,load}\big) \geq F_T\,S$$

with the sign chosen for the geometry (minus if the load pulls the part away from the cup). A conservative simplification is to size the vacuum force to satisfy both the axial and shear conditions independently and take the larger.

#### Lip Behavior Under Shear

- **Elastic deflection:** The lip and cup body deflect laterally under shear, so the part shifts slightly before sliding starts. This affects positional accuracy.
- **Lip roll and fold-over:** A soft or flexible lip can roll under sustained shear, reducing the effective sealed area and possibly breaking the seal.
- **Sliding:** Once shear exceeds $\mu F_N$, the part slides; continued sliding scuffs the lip and the part surface.
- **Stick-slip:** Alternating stick and slip creates vibration, marks, and inconsistent release.
- **Type dependence:** Flat cups are stiffest laterally, bellows and deep cups are the most compliant and can sway, and oval cups are stiffer along the long axis than the short one.

#### Improving Shear Capacity

- Increase $\mu$ with textured or ribbed lip faces, higher-friction compounds, or by removing oil.
- Increase normal force with larger or more cups, or higher working vacuum.
- Use harder, stiffer lips or flat cups where lateral rigidity matters.
- Use mechanical stops: locating pins, edge rails, side pads, or a support frame so the cups mainly carry axial load.
- Reduce lateral acceleration and jerk through the motion profile.
- Orient the pick so that gravity and acceleration act axially through the cups whenever possible.
- Use a form-fit nest or cradle so the vacuum only retains the part.

### Peel Resistance

#### How Peel Occurs

Peel begins when a moment on the part lifts one edge of a cup or one cup of a pattern, reducing the normal force there while increasing it on the opposite side. As the lifted lip loses contact, the seal on that cup opens, its vacuum collapses, its share of the load transfers to the remaining cups, and the failure can propagate. Common triggers include:

- A CoM offset from the cup pattern centroid.
- A tall part whose CoM sits high above the cup plane during horizontal acceleration.
- Flexible parts that bend and curl away from the cup edges.
- Narrow cup spacing relative to the part size.
- Inertial and process moments, including gripping a part by one end.
- Vibrations that momentarily reduce contact pressure at the lip.

#### Peel and Tilt Analysis

Take the tilt axis at the line through the outermost restraining cups on the side opposite the lifting edge. The restoring moment from cups at perpendicular distances $r_i$ from this axis is:

$$M_{res} = \sum_i F_{vac,i}\, r_i$$

and the load moment about the same axis includes weight offset, acceleration acting at CoM height, and external forces:

$$M_{load} = F_v\, e + m\,a_h\, h_{CoM} + M_{ext}$$

where $F_v = m(g + a_v)$ is the vertical load, $e$ is the horizontal offset of the CoM from the axis, $a_h$ is the horizontal acceleration, and $h_{CoM}$ is the CoM height above the cup sealing plane. The design condition is:

$$M_{res} \geq M_{load}\,S$$

Because $M_{res}$ grows with distance from the tilt axis, spreading the cups is more effective than adding cups near the center.

#### Load Distribution on a Cup Pattern

For a rigid plate held by $n$ equal cups at coordinates $(x_i, y_i)$ relative to the pattern centroid, an axial load $F_z$ applied at offsets $(e_x, e_y)$ and additional moments $M_x = F_z e_y$ and $M_y = F_z e_x$ give a first-order force on cup $i$:

$$F_i = \frac{F_z}{n} + \frac{M_x\, y_i}{\sum y_j^2} + \frac{M_y\, x_i}{\sum x_j^2}$$

(signs depend on moment direction). The worst cup must satisfy:

$$F_{i,max}\,S \leq \Delta p_{work} \cdot A_{eff}$$

and cups with negative computed force (net tension lift-off tendency in the opposite sense) indicate peel risk. This treats the part and cups as rigid and linear; real compliance changes the distribution, so treat this as a first-order check and confirm by test.

#### Torsion About the Cup Axis

A single cup resists twisting through friction over its lip contact ring. An approximate torque capacity for a lip contact ring of mean radius $r_m$ is:

$$T_{max} \approx \mu\, F_N\, r_m$$

This is small for a single small cup, so parts that must resist twisting, such as during a rotating move or a screw-driving action, should use multiple cups spaced apart or an oval cup, where the torque arm is the distance between cups:

$$T_{max,pattern} \approx \mu\,\sum_i F_{N,i}\, r_i$$

with $r_i$ the distance of each cup from the twist axis.

### Illustration: Shear and Peel Load Paths

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="12">
<title>Shear and Peel Load Paths on Vacuum Cups (svg_diagram)</title>
<text x="360" y="20" text-anchor="middle" font-weight="bold">Shear and Peel Load Paths on Vacuum Cups (svg_diagram)</text>


<text x="180" y="46" text-anchor="middle" font-weight="bold">Shear: friction limits</text>

<rect x="120" y="60" width="90" height="14" fill="`#90a4ae`" stroke="#333" />

<polygon points="130,74 200,74 215,100 115,100" fill="`#b0bec5`" stroke="#333" />

<rect x="60" y="100" width="220" height="30" fill="`#cfd8dc`" stroke="#333" />

<text x="170" y="120" text-anchor="middle">Part</text>

<line x1="290" y1="115" x2="340" y2="115" stroke="`#c62828`" stroke-width="3" />

<polygon points="342,115 330,109 330,121" fill="`#c62828`" />

<text x="315" y="105" text-anchor="middle" fill="`#c62828`">F_h</text>

<line x1="120" y1="145" x2="70" y2="145" stroke="`#2e7d32`" stroke-width="3" />

<polygon points="68,145 80,139 80,151" fill="`#2e7d32`" />

<text x="100" y="163" text-anchor="middle" fill="`#2e7d32`">mu x F_N</text>

<text x="180" y="200" text-anchor="middle">Slides when F_h exceeds mu x F_N</text>



<text x="540" y="46" text-anchor="middle" font-weight="bold">Peel: moment lifts an edge</text>

<rect x="440" y="60" width="200" height="12" fill="`#90a4ae`" stroke="#333" />

<polygon points="450,72 490,72 500,96 440,96" fill="`#b0bec5`" stroke="#333" />

<polygon points="590,72 630,72 640,96 580,96" fill="`#b0bec5`" stroke="#333" />

<polygon points="420,110 660,100 660,130 420,130" fill="`#cfd8dc`" stroke="#333" />

<line x1="400" y1="150" x2="400" y2="118" stroke="`#c62828`" stroke-width="3" />

<polygon points="400,116 394,128 406,128" fill="`#c62828`" />

<text x="400" y="168" text-anchor="middle" fill="`#c62828`">Lifting edge</text>

<circle cx="620" cy="118" r="4" fill="#333" />

<text x="620" y="150" text-anchor="middle">Tilt axis</text>

<text x="540" y="200" text-anchor="middle">Wide spacing raises restoring moment</text>

<line x1="30" y1="250" x2="690" y2="250" stroke="#333" stroke-width="1" />
<text x="360" y="275" text-anchor="middle">Red: applied load; green: resisting friction</text>
</svg>

### Design Workflow

```mermaid
flowchart TD
    A[Define part mass, CoM height and offset, surface, orientation] --> B[Determine peak accelerations in all directions including E-stop]
    B --> C[Resolve load into normal, shear, and moment components]
    C --> D[Measure friction on real surface in worst contamination state]
    D --> E[Check axial capacity: F = delta p work x A with safety factor]
    E --> F[Check shear: friction capacity vs lateral load]
    F --> G[Check peel and tilt: restoring moment vs load moment]
    G --> H{Worst-loaded cup within capacity?}
    H -- No --> I[Widen spacing, add cups, raise friction, add stops, reduce acceleration]
    I --> E
    H -- Yes --> J{Stiffness and sway acceptable?}
    J -- No --> K[Use stiffer cups, guides, or mechanical support]
    K --> E
    J -- Yes --> L[Prototype and test pull-off, shear, peel, and fast cycle]
    L --> M[Set vacuum thresholds and document design basis]
```

### Worked Example 1: Horizontal Acceleration on a Lifted Sheet

**Example**

A flat sealed steel sheet of mass $m = 5.0$ kg is lifted horizontally by four cups (cups on top) and moved with a peak horizontal acceleration of $a_h = 6\ \text{m/s}^2$ and vertical acceleration $a_v = 3\ \text{m/s}^2$. The safety factor is $S = 2$, working vacuum is $\Delta p = 60\ \text{kPa}$, each cup has an effective diameter of 40 mm, and the measured friction coefficient is $\mu = 0.6$. The CoM lies 40 mm below the cup plane (the sheet hangs below the cups, so it is treated as a load below the sealing plane).

Effective area per cup:

$$A_{eff} = \frac{\pi (0.040)^2}{4} = 1.257 \times 10^{-3}\ \text{m}^2$$

Normal capacity per cup and total:

$$F_{N,cup} = 60{,}000 \times 1.257 \times 10^{-3} = 75.4\ \text{N}, \qquad F_{N,total} = 301.6\ \text{N}$$

Axial load:

$$F_v = m\,(g + a_v) = 5.0 \times 12.81 = 64.1\ \text{N}$$

Axial check: $F_v\,S = 128.1\ \text{N} \leq 301.6\ \text{N}$. Adequate.

Shear load and capacity. The normal force available for friction is the vacuum force less the axial load that pulls the sheet away from the cups:

$$F_h = m\,a_h = 5.0 \times 6 = 30\ \text{N}$$



$$F_{shear,total} = \mu\,(F_{N,total} - F_v) = 0.6 \times (301.6 - 64.1) = 142.5\ \text{N}$$

Shear check: $F_h\,S = 60\ \text{N} \leq 142.5\ \text{N}$. Adequate.

Overturning moment from horizontal acceleration, with the CoM 0.040 m from the sealing plane and cups on a rectangle of half-width $0.10$ m in the direction of acceleration (two cups on each side):

$$M_h = m\,a_h\,h_{CoM} = 5.0 \times 6 \times 0.040 = 1.2\ \text{N·m}$$

Restoring moment about the trailing cup line, with two cups at $r = 0.20$ m from that axis (the leading side) and the vacuum force reduced by the axial load share is approximated by using the net normal capacity of those two cups:

$$M_{res} \approx 2 \times (F_{N,cup} - F_v/4) \times 0.20 = 2 \times (75.4 - 16.0) \times 0.20 = 23.8\ \text{N·m}$$

Peel check: $M_h\,S = 2.4\ \text{N·m} \leq 23.8\ \text{N·m}$. Adequate.

**Output**

| Check | Demand (with $S$) | Capacity | Result |
| --- | --- | --- | --- |
| Axial | 128.1 N | 301.6 N | Pass |
| Shear | 60 N | 142.5 N | Pass |
| Peel moment | 2.4 N·m | 23.8 N·m | Pass |

**Conclusion**

For this low, flat load, all three checks pass with margin, and shear (about 2.4 times demand) is the tightest ratio relative to axial (about 2.4 as well), so both need attention when parameters change. If $\mu$ dropped to 0.25 on an oily surface, shear capacity would fall to about 59 N and no longer meet the 60 N demand, showing how strongly friction controls the design. The moment check here is a simplified static estimate that ignores dynamic sway and part flexure; confirm by test. Actual behavior may vary with surface, lip, and hardware.

### Worked Example 2: Tall Part and Peel

**Example**

A tall box of mass $m = 4.0$ kg is held on its top face by two cups spaced $s = 0.12$ m apart along the direction of motion. The CoM is $h_{CoM} = 0.25$ m below the cup sealing plane. Peak horizontal acceleration along the cup line is $a_h = 5\ \text{m/s}^2$, the safety factor is $S = 2$, each cup has normal capacity $F_{N,cup} = 60$ N, and the vertical load is $F_v = m(g + a_v)$ with $a_v = 2\ \text{m/s}^2$.

Vertical load and per-cup share:

$$F_v = 4.0 \times 11.81 = 47.2\ \text{N}, \qquad \frac{F_v}{2} = 23.6\ \text{N}$$

Overturning moment from horizontal acceleration:

$$M_h = m\,a_h\,h_{CoM} = 4.0 \times 5 \times 0.25 = 5.0\ \text{N·m}$$

The moment is carried by a couple in the two cups, one increasing and the other reducing tension. The change in force on each cup is:

$$\Delta F = \frac{M_h}{s} = \frac{5.0}{0.12} = 41.7\ \text{N}$$

The cup that carries the higher load has:

$$F_{max} = \frac{F_v}{2} + \Delta F = 23.6 + 41.7 = 65.3\ \text{N}$$

The factored demand is:

$$F_{max}\,S = 130.6\ \text{N} > F_{N,cup} = 60\ \text{N}$$

The design fails on peel. Widening the spacing to $s = 0.30$ m:

$$\Delta F = \frac{5.0}{0.30} = 16.7\ \text{N}, \qquad F_{max} = 23.6 + 16.7 = 40.3\ \text{N}, \qquad F_{max}\,S = 80.6\ \text{N}$$

which still exceeds 60 N, so the design also needs larger cups or a lower acceleration. With larger cups of $F_{N,cup} = 90$ N and $s = 0.30$ m:

$$F_{max}\,S = 80.6\ \text{N} \leq 90\ \text{N}$$

**Output**

| Configuration | Spacing | Worst-cup force (with $S$) | Cup capacity | Result |
| --- | --- | --- | --- | --- |
| Original | 0.12 m | 130.6 N | 60 N | Fail |
| Wider spacing only | 0.30 m | 80.6 N | 60 N | Fail |
| Wider spacing and larger cups | 0.30 m | 80.6 N | 90 N | Pass |

**Conclusion**

Tall parts convert horizontal acceleration into a large moment because the lever arm is the CoM height, and the resisting couple is only as large as the cup spacing allows. Widening spacing cut the peak cup load by about 38%, but the remaining shortfall required larger cups; reducing horizontal acceleration or adding a support cradle would also help. The analysis is a rigid, static estimate, so validate with peel tests on real parts and account for dynamic sway.

### Effects That Reduce Real-World Resistance

| Effect | Impact | Mitigation |
| --- | --- | --- |
| Oil, coolant, or water on the surface | Lower $\mu$, so lower shear capacity | Ribbed or textured lip, degreasing, more cups, stops, axial pick orientation |
| Low working vacuum on leaky parts | Lower normal force, so lower friction and peel capacity | Higher-flow generator, foam or softer lip, larger area |
| Worn, glazed, or contaminated lip | Lower friction, less consistent seal | Inspection, cleaning, scheduled replacement |
| Compliant cups (bellows, deep) | Sway and lower lateral stiffness | Stiffer cups, guides, smoother motion profile |
| Flexible or thin parts | Progressive peel at cup edges | Intermediate cups, support plate, smaller cups |
| Vibration and stick-slip | Momentary loss of contact pressure and friction | Damped mounts, smoother profile, stiffer cups |
| Tall parts or high CoM | Large overturning moment | Widen spacing, lower the CoM relative to cups, add support |
| Impact at contact | Lip bounce and uneven seating | Reduced approach speed, compliant fittings, dwell |
| Temperature extremes | Changes lip stiffness and friction | Suitable elastomer, verify by test |
| Emergency stops | Load spikes above normal acceleration | Include stopping deceleration in $a$ |

### Mechanical Aids for Lateral and Peel Loads

- **Locating pins and edge stops:** Constrain lateral motion so the cups carry mostly axial load and friction is not the sole shear path.
- **Support frames, nests, and cradles:** Provide form-fit support under or around the part, with vacuum as the retention aid.
- **Side pads or clamps:** Small pneumatic or fixed pads on the sides resist lateral acceleration.
- **Backing plates for flexible parts:** Prevent curl and edge peel of thin sheets.
- **Stiff cup mounts and guides:** Reduce sway of compliant cups while allowing axial compensation.
- **Anti-rotation features:** Keyed nests or multiple spaced cups for torsion resistance.
- **Mass and CoM management:** Position pickup points near the CoM, and reduce tooling mass that adds inertia.

### Motion Planning and Control

- Limit horizontal acceleration and jerk, especially for tall, oily, or leak-limited parts.
- Use smooth S-curve profiles to reduce excitation of sway in compliant cups.
- Include emergency-stop deceleration, which can be much larger than normal motion, when setting the design load.
- Slow the approach to the pick and place points to avoid impact-induced lip bounce.
- Confirm the vacuum threshold before motion and consider reduced acceleration until vacuum stabilizes.
- Program a grip-loss reaction, such as a controlled stop, if vacuum drops during transport.
- Where possible, orient the part so that the dominant inertial load acts axially through the cups.

### Verification and Testing

- **Pull-off test:** Measure normal force to failure per cup and for the pattern.
- **Shear test:** Pull the part parallel to the surface with a force gauge at working vacuum to obtain sliding force and in-situ $\mu$, on real surfaces in worst-case contamination.
- **Peel test:** Apply a controlled moment or an offset load with a lever arm, and note which cup releases first and at what load.
- **Torsion test:** Apply a torque to the part about the cup axis and measure slip.
- **Full-speed cycle test with load margin:** Run the actual program with an added mass equal to the safety-factor margin, logging vacuum for dips during acceleration and stops.
- **Fault tests:** Open one cup or one circuit deliberately and verify holding and sensing response.
- **Worst-case parts:** Test the oiliest, smoothest-when-wet, tallest, heaviest, most flexible, and highest-CoM parts.
- **Endurance and periodic re-verification:** Track lip wear and friction, and re-test after cup replacement, program changes, or process changes.

### Common Problems and Mitigations

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Part slides during lateral moves | Shear demand exceeds friction capacity | Larger or more cups, ribbed lip, degrease, mechanical stops, lower acceleration |
| Edge cup lifts and vacuum collapses | Peel from CoM offset or tall part | Center pattern on CoM, widen spacing, add support |
| Part swings on bellows or deep cups | Low lateral stiffness | Stiffer cups, guides, smoother motion profile, wider spacing |
| Thin sheet curls off at corners | Flex-induced peel | Intermediate cups, support plate, smaller cups |
| Part rotates about the cup axis | Low torsional capacity | Multiple spaced cups, oval cups, anti-rotation stops |
| Works at low speed, fails at speed | Design ignored dynamic loads | Redesign with peak and E-stop acceleration, retest at full speed |
| Works clean, fails oily | Friction reduced by fluid | Design from measured wet $\mu$, ribbed lip, stops, nest |
| Lip rolls or folds under load | Soft lip with high shear | Stiffer or flatter cup, mechanical stops, lower load |
| Marking or scuffing along slip direction | Repeated micro-sliding | Reduce shear, non-marking lip, stops, smoother profile |
| Inconsistent hold across cycles | Lip wear or glazing, varying contamination | Scheduled inspection and replacement, cleaning station |
| Single failed cup drops the part | No redundancy, shared circuit | Independent circuits, flow-limiting fittings, verify N-1 capacity |

### Best-Practice Checklist

- Treat axial, shear, peel, and torsion as separate checks, and pass all of them.
- Use the working vacuum reached under leakage, not the generator maximum, in every capacity calculation.
- Measure friction on the real surface in worst-case contamination, and size shear-loaded holds from it.
- Include peak and emergency-stop accelerations, and the combined effect of gravity and motion, in the load vector.
- Account for CoM height and offset, and check the worst-loaded cup with the rigid-plate distribution.
- Spread the cup pattern as wide as the part allows, center it on the CoM, and keep it clear of edges and features.
- Prefer axial load paths, and add locating pins, stops, or a nest wherever shear or moment is significant.
- Use stiffer cups where lateral accuracy matters, and add guides or smoother profiles for compliant cups.
- Add intermediate support for thin, flexible, or long-span parts.
- Provide redundancy through independent circuits or flow-limiting fittings, and verify capacity after a single-cup failure.
- Validate with pull-off, shear, peel, torsion, fault, and full-speed cycle tests on worst-case parts, and re-verify after wear or process changes.

### Standards and References

- Robot and machinery safety for end-effectors: ISO 10218-1/-2 (industrial robots), ISO/TS 15066 (collaborative operation), and ISO 12100 (risk assessment and risk reduction).
- Gripper characteristics and object-handling terminology: ISO 14539; confirm the applicable edition and scope.
- Vacuum lifting devices in lifting applications are covered by separate machinery standards (for example EN 13155 in Europe); these may not apply to robot end-effectors, so verify applicability for the project.
- Manufacturer datasheets and application guides for cups and generators are the primary source for effective area, holding force, lateral stiffness, and recommended safety factors.

**Related Topics**

- Holding force calculation and safety factors
- Cup sizing, quantity, and layout design
- Suction cup types: flat, bellows, oval, deep, and foam
- Suction cup materials and friction behavior
- Handling curved, textured, and oily surfaces
- Center of mass estimation and moment analysis for handling
- Mechanical supports, nests, and stops for vacuum-assisted handling
- Motion profile design and jerk limiting for payload handling
- Vacuum sensing, thresholds, and grip verification
- Fail-safe design and redundancy for vacuum handling