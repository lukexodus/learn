## Long Stroke and Wide Opening Grippers


### Overview

A **long stroke gripper** is a mechanical end-effector whose jaws travel a large distance relative to the size of the gripper body. A **wide opening gripper** is one whose open jaw span is large enough to accept a broad range of part sizes, or to clear large parts and obstacles on approach. The two terms overlap. In practice, "long stroke" usually describes **linear (parallel) jaw travel**, and "wide opening" usually describes the **total span or swing** available between the open jaws, which can be produced by linear travel or by angular (pivoting) motion.

These grippers are used when a single gripper must handle:

- Parts of very different sizes without a tool change (mixed-product lines, format changeover)
- Large or bulky parts such as boxes, crates, panels, and housings
- Parts that must be approached with generous clearance because of positioning error
- Parts that must be reached over or between obstacles
- Variable-size workpieces in machine tending, packaging, and logistics

**Key Points**

- Long stroke is **not free**. For a given actuator, a longer stroke usually means a **larger body, a heavier gripper, lower stiffness, lower grip force per unit size, and slower cycle times**.
- Stroke is quoted in different ways. Confirm whether a datasheet gives **stroke per jaw** or **total stroke** (both jaws combined), because the difference is a factor of two.
- Guide design matters more as stroke grows. Long jaw travel puts the finger load farther from the guide at some positions, which raises the moment on the guide.
- Several alternative architectures achieve a wide opening without a very long body, including **telescoping jaws, belt-driven or rack-driven jaws, angular swing jaws, and gripper-plus-slide combinations**.

### Prerequisite Concepts

Each of these ideas is used in later sections.

1. **Stroke**: the distance a jaw (or both jaws combined) travels from fully open to fully closed. **Opening width** is the gap between the jaws when open.
2. **Stroke per jaw versus total stroke**: for two symmetric jaws, total change in gap = $2 \times$ stroke per jaw.
3. **Moment (torque) of a force**: $M = F\,d$, where $d$ is the perpendicular distance from the line of force to the point of interest. A load at the end of a long finger creates a large moment on the jaw guide.
4. **Mechanical advantage (force gain)**: the ratio of output force to input force of a mechanism. Mechanisms with a large force gain usually produce small output travel for a given input travel.
5. **Work (energy) conservation in an ideal mechanism**: $F_{in}\,x_{in} = F_{out}\,x_{out}$. A mechanism that moves the jaw farther per unit input motion delivers less force for the same input.
6. **Friction and efficiency**: real mechanisms lose energy to friction, so the output force is the ideal value multiplied by an efficiency $\eta < 1$.
7. **Beam deflection**: a cantilever of length $L$ loaded at the tip by $F$ deflects by $\delta = FL^3/(3EI)$, with $E$ the modulus and $I$ the second moment of area.
8. **Safety factor**: a multiplier applied to a required force to cover uncertainty.

### Concrete Picture First

Think of a parking brake lever versus a sailboat's boom. A short lever moves a small distance with great force. A long boom sweeps a large distance but has far less leverage. Grippers behave the same way: a gripper that opens very wide moves its jaws a long way, so for the same drive force it clamps with less force and its jaws are more flexible. The engineering task is to buy the stroke you need and no more, and to recover force and stiffness through the mechanism, the guide, and the finger design.

(svg_diagram) Stroke definitions:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img" font-family="sans-serif" font-size="13">
<title>Stroke and Opening Width Definitions (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Stroke and Opening Width Definitions (svg_diagram)</text>
<rect x="100" y="45" width="500" height="55" fill="none" stroke="currentColor" stroke-width="2" />
<text x="350" y="78" text-anchor="middle" fill="currentColor">Gripper body and guide rail</text>
<rect x="105" y="100" width="40" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="555" y="100" width="40" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="105" y="150" width="20" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="575" y="150" width="20" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="255" y="150" width="20" height="90" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<rect x="425" y="150" width="20" height="90" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<line x1="125" y1="260" x2="255" y2="260" stroke="currentColor" stroke-width="1.5" marker-start="url(#ls)" marker-end="url(#ls)" />
<text x="190" y="278" text-anchor="middle" fill="currentColor">stroke per jaw</text>
<line x1="575" y1="260" x2="445" y2="260" stroke="currentColor" stroke-width="1.5" marker-start="url(#ls)" marker-end="url(#ls)" />
<text x="510" y="278" text-anchor="middle" fill="currentColor">stroke per jaw</text>
<line x1="125" y1="300" x2="575" y2="300" stroke="currentColor" stroke-width="1" marker-start="url(#ls)" marker-end="url(#ls)" />
<text x="350" y="318" text-anchor="middle" fill="currentColor">Fully open gap</text>
<text x="350" y="200" text-anchor="middle" fill="currentColor">Closed position (dashed)</text>
</svg>

### Why Stroke Costs Force, Stiffness, and Size

#### Force-Stroke Trade-Off in the Drive

For a pneumatic piston of bore diameter $D$ and stroke $s_p$, the available force is $F = p\,\pi D^2/4$, independent of stroke, but the **cylinder length** grows with stroke, and the **air volume per cycle** is $V = \pi D^2 s_p/4$. Longer stroke therefore means a longer body, more air consumption, and a longer fill time, which slows the cycle.

For an electric drive, the time to travel a stroke $s$ with a trapezoidal profile (acceleration $a_m$, peak velocity $v_{max}$) is, when the peak velocity is reached:

$$t = \frac{s}{v_{max}} + \frac{v_{max}}{a_m}$$

and, when the stroke is too short to reach peak velocity:

$$t = 2\sqrt{\frac{s}{a_m}}$$

**Example:** $s = 100$ mm, $v_{max} = 0.25$ m/s, $a_m = 2$ m/s². The distance needed to reach $v_{max}$ is $v_{max}^2/a_m = 0.03125$ m (accelerate plus decelerate), which is below 0.1 m, so peak velocity is reached:

$$t = \frac{0.1}{0.25} + \frac{0.25}{2} = 0.4 + 0.125 = 0.525\ \text{s}$$

Doubling the stroke to 200 mm gives $t = 0.8 + 0.125 = 0.925$ s. Cycle time scales almost linearly with stroke once peak velocity is reached.

#### Force Gain Versus Travel in a Mechanism

For an ideal mechanism, work is conserved, so grip force $F_G$ for an input force $F_{in}$ and strokes $x_{in}$ (input) and $x_{jaw}$ (per jaw output) satisfies:

$$F_G\,x_{jaw} \approx \eta\,F_{in}\,x_{in} \quad\Rightarrow\quad F_G = \eta\,F_{in}\,\frac{x_{in}}{x_{jaw}}$$

For a wedge or cam mechanism with wedge angle $\alpha$ measured from the jaw travel direction, $x_{jaw} = x_{in}\tan\alpha$ and $F_G = F_{in}/\tan\alpha$. A long jaw stroke therefore requires a **larger wedge angle** (or a longer input stroke), which lowers the force gain.

**Example:** A piston with 100 N effective force and 12 mm input stroke drives a wedge. For $\alpha = 15^\circ$, $x_{jaw} = 12\tan15^\circ = 3.2$ mm and $F_G \approx 100/\tan 15^\circ = 373$ N (before friction). For $\alpha = 45^\circ$, $x_{jaw} = 12$ mm and $F_G \approx 100$ N. Quadrupling jaw travel cuts ideal grip force by almost four times, as the work relation predicts.

[Inference] This is why wedge grippers tend to have **short strokes and high force**, while long-stroke grippers more often use **direct piston drive, rack-and-pinion, belt, or screw drives**.

**Key Points**

- A long stroke from a **high-gain mechanism** is not possible. Either the input stroke grows (bigger body) or the force gain falls.
- Datasheets for long-stroke models usually show **lower grip force per body size** than short-stroke models. [Unverified] Typical comparisons depend on the product family; check the datasheet.

### Architectures for Long Stroke and Wide Opening

| Architecture | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| **Direct piston drive, long cylinder** | Each jaw rides on or is attached to a long piston or rod | Simple, high force over the full stroke, fast | Long body, large air use, needs guide support |
| **Rack and pinion (long rack)** | Piston- or motor-driven pinion moves two racks in opposite directions | Symmetric motion, self-centering, smooth | Backlash, rack length grows body size |
| **Belt-driven jaws** | A toothed belt links the two jaws so one moving jaw drives the other opposite | Long stroke at low weight, synchronized | Belt stretch lowers stiffness and force holding; belt wear |
| **Lead or ball screw, opposed threads** | One screw with left and right threads moves both jaws | Controllable force and position, self-locking possible | Screw length and critical speed limit stroke; slower |
| **Linear motor or voice coil direct drive** | Motor force acts on the jaw directly | Fast, programmable | Cost, heat, limited holding force without power |
| **Telescoping jaws** | Nested sliders extend the reach of a short-stroke drive | Wide opening in a compact retracted body | Reduced stiffness, added play |
| **Angular (swing) jaws** | Jaws rotate about pivots | Very wide opening for a small body | Arc motion, force falls with finger length |
| **Gripper on a slide** | A standard gripper is mounted on a separate linear axis that carries both jaws sideways | Any practical stroke, uses standard parts | Extra axis, cost, more integration |
| **Adjustable finger position** | Fingers mount on jaws in multiple positions or on T-slots | Manual format changeover, no motion needed | Not automatic, needs setup time |
| **Servo or multi-position pneumatic** | Intermediate stops or servo control set several open widths | Faster cycle (open only as wide as needed) | More components and controls |

```mermaid
flowchart TD
    A["Required opening width and part size range"] --> B{"Is a standard gripper stroke sufficient?"}
    B -- "Yes" --> C["Use a standard parallel gripper"]
    B -- "No" --> D{"Is arc motion acceptable and force light?"}
    D -- "Yes" --> E["Angular or pivoting gripper"]
    D -- "No" --> F{"Need high force and stiffness?"}
    F -- "Yes" --> G["Long cylinder or rack and pinion parallel gripper"]
    F -- "No" --> H{"Need programmable stroke and force?"}
    H -- "Yes" --> I["Electric gripper with screw or belt drive"]
    H -- "No" --> J["Belt-driven or telescoping parallel gripper"]
    G --> K{"Stroke still insufficient?"}
    I --> K
    J --> K
    K -- "Yes" --> L["Gripper on a slide axis, or adjustable fingers with changeover"]
    K -- "No" --> M["Proceed to finger and force design"]
```

### Moment and Guide Load Considerations

With long strokes, the guide carries the finger loads over a wide range of jaw positions. Two effects matter:

1. **Finger offset moment**: a load $F$ at distance $d$ from the guide produces $M = F\,d$. Longer fingers raise this moment, and the load capacity quoted at a given finger length must be derated for longer fingers.
2. **Jaw overhang at full open**: at full stroke, the jaw's support on the guide is reduced, because the jaw slides farther from the center of the body. The effective support length of the guide carriage shortens, which can lower the allowable moment at the open position. [Unverified] Some manufacturers give a moment rating that depends on jaw position; check the datasheet.

The combined-load check is:

$$\frac{F_{z}}{F_{z,max}} + \frac{M_x}{M_{x,max}} + \frac{M_y}{M_{y,max}} + \frac{M_z}{M_{z,max}} \le 1$$

where $F_z$ is the force along the finger length and $M_x$, $M_y$, $M_z$ are the moments about the three axes. [Unverified] Manufacturers use different combined-load criteria; follow the specific datasheet's formula.

**Key Points**

- Check moments at the **worst-case jaw position**, usually full open with the finger loaded.
- Long fingers and long strokes compound each other. If both are needed, choose a larger body or a gripper with a broad guide base (for example, a wide cross-roller or dual-rail guide).
- Keep the part's center of gravity as close to the guide as possible.

### Grip Force Calculation for Wide Opening Use

The friction relation for a two-jaw external grip is the same as for any parallel gripper:

$$F_G = \frac{m\,(g + a)\,S}{2\,\mu}$$

where $F_G$ is the force per jaw, $m$ the part mass, $a$ the worst-case acceleration, $S$ the safety factor, and $\mu$ the friction coefficient.

Wide-opening grippers often handle **large, light parts** (boxes, panels), where the main design issue is not weight but **the force available at the extreme positions of the stroke**, and **the stiffness of long fingers**.

#### Worked Example 1: Box Handling with Variable Size

**Requirement:** Handle cartons 100 to 300 mm wide, mass up to 4 kg, robot acceleration $a = 4\ \text{m/s}^2$. Pad friction $\mu = 0.5$ (rubber on cardboard, assumed), $S = 2.5$. Open clearance of 20 mm on each side of the widest carton.

```python
import math

m  = 4.0
a  = 4.0
g  = 9.81
mu = 0.5
S  = 2.5

# Force
F_load = m * (g + a)
F_G = F_load * S / (2 * mu)

# Stroke
w_min, w_max, clr = 100.0, 300.0, 20.0     # mm
open_gap   = w_max + 2 * clr               # needed open width
closed_gap = w_min                         # smallest part width
total_stroke = open_gap - closed_gap
stroke_per_jaw = total_stroke / 2

print(f"Load to resist: {F_load:.2f} N")
print(f"Required grip force per jaw: {F_G:.2f} N")
print(f"Open gap needed: {open_gap:.0f} mm")
print(f"Total stroke needed: {total_stroke:.0f} mm")
print(f"Stroke per jaw: {stroke_per_jaw:.0f} mm")
```

**Output** (computed by hand from the formulas)

```text
Load to resist: 55.24 N
Required grip force per jaw: 138.10 N
Open gap needed: 340 mm
Total stroke needed: 240 mm
Stroke per jaw: 120 mm
```

**Interpretation.** Each jaw needs at least about 138 N at the contact, with 120 mm of stroke per jaw. A standard short-stroke gripper (for example, 10 to 40 mm per jaw [Unverified: typical order of magnitude]) cannot cover this range. Options:

- A **long-stroke rack-and-pinion or belt-driven parallel gripper** with at least 120 mm per jaw
- A **gripper on a slide axis**
- **Two-position or multi-position** grippers if cartons come in discrete sizes
- Angular jaws, if the pad geometry and arc motion are acceptable for cartons

At full open the cartons' narrow dimension may also need a closed position with only small clearance, so confirm that the gripper can also reach the smallest part with the pads fully closed.

#### Worked Example 2: Stroke from Tolerance, Format Range, and Overtravel

**Requirement:** Handle trays 180 to 220 mm wide with ±3 mm positioning error and 5 mm approach clearance per side. A fixed finger geometry is used.

- Widest tray with positioning error and clearance: $220 + 2\times(3 + 5) = 236$ mm open gap
- Narrowest tray: 180 mm
- Required total stroke: $236 - 180 = 56$ mm, or 28 mm per jaw
- Add a stroke margin for wear and tolerance stack (for example, 10 to 20%): about 31 to 34 mm per jaw [Inference: margin is a planning choice]

Choose a gripper with at least 32 to 35 mm per jaw stroke, and confirm it supplies the required force **at the actual finger length and across the stroke**.

### Finger Stiffness and Long Fingers

Wide-opening applications frequently use long fingers to reach over a part or around an obstacle. A long cantilever finger bends under load:

$$\delta = \frac{F\,L^3}{3\,EI}$$

and stiffness falls with $L^3$. Doubling finger length reduces stiffness by a factor of eight.

**Example:** Two aluminum fingers (assumed $E \approx 69$ GPa), both $b = 20$ mm wide, $t = 10$ mm thick (bending direction), carrying $F = 138$ N at the tip.

- $I = bt^3/12 = 0.020 \times 0.010^3/12 = 1.667\times10^{-9}\ \text{m}^4$
- Short finger, $L = 60$ mm: $\delta = 138 \times 0.060^3 / (3\times69\times10^9\times1.667\times10^{-9}) = 0.0298/345 = 0.086$ mm
- Long finger, $L = 150$ mm: $\delta = 138 \times 0.150^3 / 345 = 0.4658/345 \approx 1.35$ mm

The long finger deflects about 1.35 mm under the same load, a factor of $(150/60)^3 \approx 15.6$ larger. [Inference] Such deflection can change the real grip force (if the actuator is position-controlled) and the part position. Mitigations:

- Use a **deeper finger section**: stiffness scales with $t^3$, so increasing thickness from 10 mm to 15 mm raises stiffness by $3.375\times$
- Use a **box or ribbed section**, or a **truss/frame finger** with a lightweight lattice
- Use **materials with higher stiffness-to-weight ratio** (for example, carbon fiber tube or steel inserts), though cost and machining differ
- **Support** the finger tip with a second guide or a part-contact backing plate where possible
- Use **force control** so deflection does not lower the grip force

**Finger mass** also matters. The moving mass of the jaw plus finger sets the closing dynamics, and for long strokes, high mass raises the stopping energy at the end of stroke. [Inference] Use cushioning, speed control, or soft-stop profiles to avoid impact damage.

### Dynamics of Long Strokes

#### Impact at End of Stroke

For a jaw assembly of mass $m_j$ moving at peak velocity $v$, the kinetic energy at the end of stroke is $\tfrac{1}{2}m_jv^2$. For pneumatic grippers, a long stroke at high supply pressure gives a high end-of-stroke speed, with a corresponding shock.

**Example:** $m_j = 0.6$ kg and $v = 0.5$ m/s gives $E_k = 0.5\times0.6\times0.25 = 0.075$ J. This can be absorbed by internal cushioning or an elastomer stop, but a repeated impact shortens life. Use **flow-control valves** (meter-out) to limit speed, and use **soft-stop or deceleration profiles** on electric grippers.

#### Synchronization

For belt-, rack-, or screw-driven symmetric designs, the two jaws move together. A loose belt or worn rack gives **asymmetric closing**, and the part center shifts. Check synchronization, tension, and backlash during setup and maintenance.

#### Resonance and Vibration

Long fingers have lower natural frequency $f_n \approx \dfrac{1}{2\pi}\sqrt{\dfrac{k}{m_{eff}}}$, with $k = 3EI/L^3$ the tip stiffness and $m_{eff}$ the effective mass. Robot motion can excite this frequency and cause oscillation of the held part. [Inference] Keep $f_n$ well above the robot's motion bandwidth, and consider damping or stiffening.

### Electric and Pneumatic Choices for Long Stroke

| Aspect | Pneumatic long stroke | Electric long stroke |
| --- | --- | --- |
| Force over stroke | Nearly constant (piston) | Controllable, set by current and mechanism |
| Speed | Fast, set by flow control | Programmable profile |
| Intermediate positions | Needs extra stops or valves | Any position by command |
| Stroke adjustment | Mechanical stops | Software |
| Air use | Grows with stroke volume | None |
| Holding at power loss | Depends on spring or check valve | Self-locking screw or brake possible |
| Part-size verification | Needs position sensor | Built-in via encoder |
| Heat | Low | Motor heating at sustained hold |
| Cost | Lower | Higher |

[Unverified] These comparisons are generalizations; specific products may depart from them.

**Key Points**

- Electric grippers give **format changeover without mechanical adjustment**, because the stroke is set by software, which is a major benefit when part sizes change often.
- Pneumatic grippers give a **simple, high-force** solution when only two or three positions are needed.
- For very wide opening, **adjustable stroke with an intermediate stop** (open just wide enough) saves cycle time.

### Sensing and Control

**Position sensing** is especially useful with long strokes because it enables:

- **Part-size verification**: after closing, the measured jaw gap confirms that the correct part is held.
- **Missed-pick detection**: if the jaws close fully, no part is present.
- **Adaptive opening**: open only as wide as the part requires plus clearance, which shortens cycle time.

**Control practices**

- Use **two-stage closing**: fast approach to a position just before the part, then slow force-limited closing.
- Use **jaw-gap tolerance windows**: reject closures outside a window around the expected part width.
- For pneumatic grippers, use **analog position sensors** to get continuous feedback.
- For belt-driven designs, monitor **belt condition** through position error or motor current changes.

**Cycle-time estimate with adaptive opening.** If the open gap is set to the part width plus clearance $c$, the stroke traveled each cycle is only $2c$ per side (approach) rather than the full stroke. With $v_{max}= 0.25$ m/s and $a_m=2$ m/s², a 10 mm approach per jaw takes $t = 2\sqrt{0.010/2} = 0.141$ s (peak velocity not reached), versus 0.525 s for a 100 mm full-stroke move. [Inference] Adaptive opening can therefore cut open and close time substantially when sizes vary.

### Fail-Safe and Safety Considerations

- **Loss of power or pressure**: select spring-close, self-locking, or hold-on-failure variants when a dropped part is hazardous. Long-stroke grippers often lack the large force gain needed for self-locking, so a **mechanical lock or brake** may be necessary. [Inference]
- **Large swept zone**: wide opening creates a large pinch and crush zone between jaws and between jaws and fixtures. Keep people and equipment out of the open envelope, and use guards or light curtains where required.
- **Collaborative use**: limit force and speed, use finger covers and soft pads, and consider whether the wide opening creates entrapment risks. ISO/TS 15066 and ISO 10218 are commonly referenced. [Unverified] Confirm current editions and how they apply to grippers in your risk assessment.
- **Stored energy**: springs, pressurized volumes, and belt tension must be safely released before servicing.
- **Dropped-part risk**: for large or heavy parts, add secondary retention, guards, or nets.
- **Maintenance**: inspect guides, belts, racks, and seals for wear, since long stroke means more travel and more wear surface per cycle.

### Comparison of Approaches for Wide Opening

| Property | Long-stroke parallel | Angular (swing) | Gripper on slide | Telescoping | Adjustable fingers (manual) |
| --- | --- | --- | --- | --- | --- |
| Opening for body size | Moderate to large | Very large | Any | Large | Limited by body |
| Contact motion | Parallel, linear | Arc | Parallel | Parallel | Parallel |
| Grip force at full open | Good | Lower, falls with finger length | Good | Lower | Good |
| Stiffness | Moderate | Lower | Depends on slide | Lower | High |
| Automatic format change | Yes (electric) or limited (pneumatic) | Limited | Yes | Yes | No |
| Complexity and cost | Moderate | Low | Higher | Higher | Low |
| Body size and weight | Larger | Compact | Larger | Moderate | Compact |

[Unverified] These comparisons are generalizations. Specific products may depart from them.

### Selection Procedure

1. Record **part data**: minimum and maximum dimensions with tolerance, mass, material, surface, fragility.
2. Record **motion data**: acceleration, orientation, cycle time target, positioning error of the robot and part.
3. Compute **required open gap** (largest part plus clearance and positioning error) and **closed gap** (smallest part). The difference gives **total stroke**, and half of it is **stroke per jaw** for a symmetric gripper.
4. Compute **required grip force** with friction and safety factor.
5. Pick an **architecture** (parallel long stroke, angular, slide-mounted, telescoping) from the force, stiffness, and cycle-time needs.
6. Choose **actuation type** based on the need for intermediate positions and format changeover.
7. Select a **gripper size** with enough stroke and force **at the actual finger length and across the stroke**.
8. Check **moment and combined-load limits** at the worst-case jaw position.
9. Design **fingers** for stiffness and low mass, and check deflection and natural frequency.
10. Specify **sensing and control**, including part-size verification and adaptive opening.
11. Define **safe-state behavior** and complete the risk assessment.
12. **Test** with real parts: extremes of size, maximum acceleration, repeated cycles, and drop tests.

### Common Problems and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Insufficient opening | Stroke quoted as total, not per jaw; fingers offset inward | Recheck stroke definition and finger mounting; use outward-offset fingers, or a larger model |
| Grip force too low at wide opening | Mechanism gain falls with stroke; long fingers | Check force versus stroke curve; shorten fingers; choose a larger model |
| Part shifts off center | Belt stretch, rack backlash, or unsynchronized jaws | Re-tension belt, check gear mesh, replace worn parts |
| Finger deflection | Long, thin fingers | Increase finger section depth, use ribs or frame, shorten finger |
| Jaw play at full open | Reduced guide support, wear | Choose a broader guide, reduce finger length, replace guide components |
| Slow cycle time | Full stroke each cycle | Use adaptive opening, intermediate stops, or higher-speed drive |
| Hard impact at end of stroke | Unrestricted speed, heavy jaws | Flow-control valves, cushioning, soft-stop profiles, lighter fingers |
| Part dropped at power loss | No safe-state design | Spring-close, mechanical lock, brake, or secondary retention |
| Vibration of held part | Low finger natural frequency | Stiffen fingers, shorten them, tune motion profile |
| Overheating (electric) | Sustained high holding current | Self-locking mechanism, reduced holding force, duty cycle limit |

### Applications

- **Mixed-format packaging and palletizing**: cartons, trays, and crates of varying sizes handled by one gripper.
- **Machine tending** of large blanks, castings, and housings with generous positioning tolerance.
- **Logistics and depalletizing**: boxes of mixed dimensions.
- **Large-panel and sheet handling** where two long-stroke grippers share a frame.
- **Reaching into racks, bins, and pockets** with angular or telescoping jaws.
- **Laboratory handling** of racks and plates of varying format with electric long-stroke grippers.
- **Flexible manufacturing cells** where electric grippers change stroke by software without tool change.

### Conclusion

Long stroke and wide opening grippers extend jaw travel or swing so that one gripper can handle a wide size range or clear generous tolerances. The cost is paid in body size, lower force gain (since $F_G = \eta F_{in}\,x_{in}/x_{jaw}$), reduced guide support at full open, lower finger stiffness (which falls with $L^3$), and longer cycle times. Stroke per jaw is found from $\tfrac{1}{2}(W_{open} - W_{closed})$ with clearance and tolerance included, force from $F_G = \dfrac{m(g+a)S}{2\mu}$, and the design must be checked at the worst-case jaw position for moments, finger deflection, and impact energy. Architectures range from long cylinders, rack-and-pinion, belt, and screw drives to angular jaws and slide-mounted grippers. Electric drives add software-set stroke and part-size verification, while pneumatic drives provide simple, high-force action at a few positions.

[Unverified] I cannot verify product-specific figures such as stroke ranges, friction coefficients, safety factors, and force-derating behavior against current manufacturer datasheets; treat them as planning estimates and confirm them for the specific gripper, pads, and part you select.

### Related Topics

- Two finger parallel grippers and their force sizing
- Angular and pivoting grippers and arc kinematics
- Three finger centric grippers and scroll mechanisms
- Rack-and-pinion, belt, and screw drive mechanisms for gripper jaws
- Linear guide selection and moment capacity
- Finger design: stiffness, mass, and quick-change interfaces
- Electric servo gripper control, force sensing, and adaptive opening
- Collaborative gripper safety (ISO/TS 15066, risk assessment)