## Parallel Grippers


A parallel gripper moves its jaws along parallel linear paths so that the finger contact faces stay parallel to each other throughout the stroke. This makes it the most common industrial gripper for parts with opposing flat or cylindrical faces. This topic covers the operating principle, internal drive mechanisms, guide and bearing designs, force and stroke behavior, finger design, sizing and moment checks, air supply and control, sensing, variants, and maintenance and troubleshooting for pneumatic parallel grippers.

### Fundamentals

**Key Points**

- Jaws travel in straight lines, so finger faces remain parallel over the full stroke. This gives predictable contact geometry regardless of part width within the stroke range.
- A pneumatic piston, acting through a transmission (direct, wedge, lever, rack and pinion, or scotch yoke), drives one or both jaws.
- Most designs are **centering** (both jaws move symmetrically); some are **single-jaw-driven** or **datum-jaw** designs in which one jaw serves as a reference.
- Grip force is set by supply pressure, piston area, and transmission ratio, and is derated by finger length and offset.
- Catalog values (force, stroke, timing, moment ratings, repeatability) are quoted at stated conditions and vary by manufacturer and model; verify with vendor data and testing.

### Terminology

| Term | Meaning |
| --- | --- |
| Jaw (base jaw) | Moving carriage on the gripper body to which fingers are mounted |
| Finger | Application-specific contact element mounted on the jaw |
| Stroke per jaw | Travel of one jaw; total stroke is the sum for a two-jaw gripper |
| Gripping force | Force at the finger contact, usually quoted at a reference finger length, sum of both jaws |
| Centering | Symmetric jaw motion about the gripper centerline |
| Repeatability | Variation in jaw position over repeated cycles under the same conditions |
| Permissible moment ($M_x$, $M_y$, $M_z$) | Maximum static moments the jaw guides can carry |
| Permissible finger length | Maximum distance from jaw reference to contact point at stated force |
| External grip | Fingers close on the outside of the part |
| Internal grip | Fingers open against the inside of a bore or cavity |
| Datum jaw | Jaw treated as a fixed reference for locating the part |

### Operating Principle

```mermaid
flowchart LR
    A[Compressed air to close port] --> B[Piston moves]
    B --> C[Transmission: wedge, lever, rack and pinion, or direct]
    C --> D[Jaws translate on guides toward centerline]
    D --> E[Fingers contact part]
    E --> F[Grip force builds to pressure-set level]
    F --> G[Position sensor reports closed state]
```

Air is admitted to the close chamber while the open chamber vents (or the reverse for opening). The piston force $F_p = p_g A_p$ (less friction) is converted to jaw motion by the transmission. When the fingers contact the part, motion stops and force builds to the level determined by pressure and mechanism.

$$F_p = p_g\,\frac{\pi D^2}{4}\,\eta$$

where $D$ is piston diameter, $p_g$ is gauge pressure, and $\eta$ is mechanical efficiency.

### Drive Mechanisms

| Mechanism | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Direct piston per jaw | Each jaw carries its own piston | Simple, compact, force independent of jaw position | Jaw synchronization not mechanically enforced |
| Wedge-hook drive | Piston-driven wedge with inclined slots moves jaws | High force multiplication, near-constant force over stroke, robust | Wedge friction losses; needs good lubrication |
| Rack and pinion | Piston rack engages a pinion that drives two racks | Mechanical synchronization, centering | Backlash affects centering repeatability |
| Lever or toggle linkage | Linkage converts piston motion to jaw motion | Compact, high force at end of stroke | Force varies with jaw position |
| Scotch yoke | Crank and slot convert piston motion | Compact | Force varies over stroke |
| Single-piston T-slot or cam | Cam surfaces drive jaws | Compact bodies | Wear at cam surfaces |

#### Wedge-hook drive force

For a wedge of half-angle $\alpha$ driven by piston force $F_p$, the ideal force at each jaw is:

$$F_{jaw} = \frac{F_p}{2\tan\alpha}$$

Including friction coefficient $\mu_w$ on the wedge faces, the effective ratio decreases; a simplified relation is:

$$F_{jaw} \approx \frac{F_p}{2}\,\frac{1 - \mu_w\tan\alpha}{\tan\alpha + \mu_w}$$

[Inference: this simplified friction form is illustrative; real wedge drives include guide friction, contact geometry, and lubrication effects, so use vendor force charts].

**Example**

Piston: $D = 25$ mm, $p_g = 6$ bar, $\eta = 0.9$. Wedge half-angle $\alpha = 25°$, $\mu_w = 0.08$.

$$F_p = 0.6 \times \frac{\pi (25)^2}{4} \times 0.9 = 0.6 \times 490.9 \times 0.9 = 265.1\ \text{N}$$



$$F_{jaw} \approx \frac{265.1}{2} \times \frac{1 - 0.08 \times 0.4663}{0.4663 + 0.08} = 132.6 \times \frac{0.9627}{0.5463} = 132.6 \times 1.762 = 233.6\ \text{N}$$

**Output**

Each jaw delivers about 234 N in this idealized model, for roughly 467 N total gripping force. The high multiplication ratio of a wedge drive is the reason wedge-type parallel grippers deliver large force from a small piston.

### Guide and Bearing Designs

The jaw guide determines moment capacity, rigidity, and life.

| Guide type | Characteristics | Typical use |
| --- | --- | --- |
| Cross-roller or recirculating ball guide | High rigidity, low friction, high moment capacity | Precision and heavy-load grippers |
| T-slot sliding guide | Compact, robust, tolerant of contamination | General-purpose |
| Dovetail guide | Good rigidity in small footprint | Compact grippers |
| Plain bearing on hardened rails | Simple, low cost | Light-duty |
| Flat guide with backlash adjustment | Adjustable play | Where wear compensation is required |

Guide clearance and preload set play and repeatability. Wear increases play over time, which degrades centering and increases moment sensitivity.

### Force, Stroke, and Finger Length Effects

#### Force at the finger

Catalog gripping force is the sum of both jaws at a specified pressure and finger length. As finger length $L$ or offset $d$ increases beyond the rated reference, guide moments increase and permissible force decreases.

$$M_x = F_{grip,jaw}\,e_z, \qquad M_y = F_{load}\,L, \qquad M_z = F_{load}\,e_y$$

where $e_z$ and $e_y$ are offsets of the contact point from the jaw centerline in the respective directions. Definitions of $M_x$, $M_y$, $M_z$ axes differ by manufacturer, so consult the datasheet drawing.

#### Combined load check

A conservative interaction check for a jaw guide:

$$\frac{F_z}{F_{z,perm}} + \frac{M_x}{M_{x,perm}} + \frac{M_y}{M_{y,perm}} + \frac{M_z}{M_{z,perm}} \le 1$$

The exact criterion is manufacturer specific; use the vendor's method where published.

**Example**

Two-jaw gripper with permissible values $F_{z,perm} = 1000$ N, $M_{x,perm} = 14$ N·m, $M_{y,perm} = 14$ N·m, $M_{z,perm} = 14$ N·m. Applied: $F_z = 150$ N, $M_x = 2.0$ N·m, $M_y = 1.5$ N·m, $M_z = 1.0$ N·m.

$$\frac{150}{1000} + \frac{2.0}{14} + \frac{1.5}{14} + \frac{1.0}{14} = 0.15 + 0.143 + 0.107 + 0.071 = 0.471$$

**Output**

Utilization is about 0.47, giving a reserve of roughly 53%, adequate for moderate dynamics. Higher acceleration, shock, or emergency-stop loading would need additional margin.

#### Finger length force derating

For a simple estimate of effective force with an extended finger, vendor charts are preferred. A rough scaling of the guide's moment allowance:

$$F_{allow}(L) \approx F_{rated}\,\frac{L_{ref}}{L}\quad (L > L_{ref})$$

[Inference: linear scaling is conservative for moment-limited designs but ignores stiffness and wear; use manufacturer derating curves for design values].

### Grip Force Selection

Required grip force for friction grip with $n$ contact surfaces, coefficient $\mu$, safety factor $S$, and load $F_{load} = m(g + a)$:

$$F_{grip,total} = \frac{S\,F_{load}}{\mu}$$

The gripper's catalog force at the working pressure and actual finger length must meet or exceed this value.

**Example**

Part mass 1.2 kg, peak acceleration 6 m/s², polyurethane pads with $\mu = 0.5$, $S = 2$:

$$F_{load} = 1.2 \times (9.81 + 6) = 18.97\ \text{N}$$



$$F_{grip,total} = \frac{2 \times 18.97}{0.5} = 75.9\ \text{N}$$

**Output**

The total gripping force needed at the pads is about 76 N. A gripper rated for at least this force at the actual finger length and working pressure would be chosen, with the pressure regulator set to provide the required force without exceeding the part's crush limit.

### Pressure, Force, and Speed Relationships

- Force is approximately proportional to supply pressure above the minimum operating pressure:

$$\frac{F_2}{F_1} \approx \frac{p_2}{p_1}$$

- Closing speed is set by flow: throttle valves in the exhaust line (meter-out) limit jaw speed and improve stability.
- Larger stroke and heavier fingers reduce the achievable speed for a given supply.
- Minimum operating pressure and maximum permissible pressure are specified by the vendor and must be respected.

### Finger Design

#### Interface and mounting

| Aspect | Guidance |
| --- | --- |
| Mounting | Screwed to jaw with dowel pins or a locating slot for repeatable positioning |
| Length | As short as possible to reduce moment and deflection |
| Section | Deep in the bending direction; use ribs and pockets to save mass |
| Material | Aluminum for low mass; steel where stiffness or wear demands; polymers or 3D-printed materials for lightweight or prototype fingers |
| Contact pads | Polyurethane or rubber for friction and part protection; hardened steel or serrated inserts for rigid, high-force grips; replaceable inserts to manage wear |
| Geometry | V-shapes for round parts, flat faces for prismatic parts, form-fit pockets for irregular parts |
| Lead-ins | Chamfers to widen capture range |

Finger tip deflection under tip force $F$ for a rectangular cantilever:

$$\delta = \frac{F L^3}{3 E I}, \qquad I = \frac{b h^3}{12}$$

**Example**

Aluminum finger ($E = 70$ GPa), $L = 50$ mm, $b = 16$ mm, $h = 8$ mm, tip force 80 N:

$$I = \frac{16 \times 8^3}{12} = 682.7\ \text{mm}^4$$



$$\delta = \frac{80 \times 50^3}{3 \times 70000 \times 682.7} = \frac{1.0 \times 10^{7}}{1.434 \times 10^{8}} = 0.070\ \text{mm}$$

**Output**

Each finger deflects about 0.07 mm at the tip, consuming about 0.14 mm of the closed-width tolerance across both fingers. Deflection grows with the cube of length, so shortening the finger is the most effective remedy.

#### Finger mass and speed

Finger mass adds to the moving mass and to tool weight, slowing actuation and lowering the robot's achievable acceleration. Lightening pockets, thin webs, and lighter materials help provided stiffness remains adequate.

### Stroke and Opening Selection

Required stroke combines part tolerance, approach clearance, and clamp reserve:

$$S_{req} = \Delta D + 2c + s_{clamp}$$

Pneumatic parallel grippers usually offer fixed stroke; intermediate stop kits or adjustable stroke limiters can reduce opening and improve cycle time. Where multiple part widths must be handled with one gripper, consider models with adjustable stroke, quick-change fingers, or a switch to an electric gripper with programmable positions.

### Centering and Datum Behavior

| Configuration | Behavior | Use |
| --- | --- | --- |
| Synchronized centering (rack and pinion, wedge, lever) | Part centered on gripper axis regardless of size | Placing parts at a fixed pose, round parts |
| Independent pistons | Jaws move independently; centering depends on balanced pressures and friction | Simple designs, where centering is not critical |
| Single-jaw-driven with fixed datum | One jaw fixed; part locates against it | Precise reference location |

Centering repeatability is affected by backlash, guide clearance, and unequal friction. If the part rests on a surface, the part must be free to slide during closing, or the gripper will be forced to shift the part or fail to center it.

### Internal and External Gripping

| Mode | Force source | Notes |
| --- | --- | --- |
| External | Close chamber | Typical rated force may differ between closing and opening; check the datasheet |
| Internal | Open chamber | Annular area on the open side is smaller when a rod is present, so force may be lower |

For internal grips, the fingers must fit into the bore with clearance at the closed position, and the pressure on the open stroke must be sufficient. Thin-walled parts risk deformation, so force should be limited.

### Fail-Safe Variants

| Variant | Behavior on air loss | Notes |
| --- | --- | --- |
| Double-acting | Grip force decays with pressure | Add pilot-operated check valves or accumulators to retain |
| Single-acting, spring closing (normally closed) | Spring closes and holds | Fixed, lower force set by spring; air opens |
| Single-acting, spring opening (normally open) | Opens on air loss | Suitable for parts that should release on fault |
| Double-acting with integrated spring safety | Spring assists retention when air is lost | Force retained is spring-defined and usually lower than the pressurized grip force |

Select the fail-safe direction based on the risk assessment. Dropping a heavy part and releasing a part clamped in a machine can have very different consequences.

### Air Supply and Control

| Component | Guidance |
| --- | --- |
| Filter-regulator | Point-of-use unit sized for peak flow, filter grade per vendor specification |
| Valve | 5/2 solenoid for double-acting; 3/2 for single-acting; mount close to gripper |
| Flow control | Meter-out throttle check valves to set speed and reduce impact |
| Tubing | Short runs with adequate inner diameter; robot-rated dynamic tubing where routed through moving cables |
| Pressure | Use the lowest pressure that meets force needs with margin; respect vendor minimum and maximum |
| Air quality | Clean, dry air; use non-lubricated air unless the gripper is specified for lubrication |

Air consumption per cycle for a double-acting parallel gripper follows the swept chamber volumes plus tubing:

$$V_{cycle,free} = \left(V_{close} + V_{open} + V_{tubing}\right)\frac{p_g + p_{atm}}{p_{atm}}$$

**Example**

Piston $D = 25$ mm, stroke of piston 10 mm; both chambers approximately swept once per cycle; tubing volume 0.008 L per side at 6 bar gauge:

$$V_{swept} = \frac{\pi (25)^2}{4} \times 10 = 4909\ \text{mm}^3 = 0.0049\ \text{L}$$



$$V_{cycle,free} = (0.0049 \times 2 + 0.008 \times 2) \times 6.92 = 0.0258 \times 6.92 = 0.178\ \text{NL}$$

**Output**

About 0.18 NL per cycle. Tubing volume exceeds the swept volume, so placing the valve close to the gripper reduces consumption and response time.

### Sensing

| Sensor type | Function |
| --- | --- |
| Magnetic reed or Hall sensors in body slots | Detect piston end positions (open, closed) |
| Adjustable multi-position sensors | Detect an intermediate position (part present window) |
| Analog position sensor | Measures jaw position for part-size verification |
| Inductive proximity sensors | Detect jaw or finger position mechanically |
| Pressure switch | Confirms supply or grip pressure |

A common logic for part detection with two end-position sensors and a closed-position window:

- **Open sensor active:** jaws fully open.
- **Closed sensor active (with no part):** empty grip; jaws reached the end of stroke.
- **Neither active after close command with timeout elapsed:** part gripped (jaws stopped mid-stroke on the part), when the part width falls between the open and closed sensor positions.

```python
def interpret_gripper_state(open_sensor, closed_sensor, close_commanded, elapsed_s, timeout_s=0.5):
    """Interpret end-position sensors of a pneumatic parallel gripper."""
    if open_sensor and not closed_sensor:
        return "OPEN"
    if closed_sensor and close_commanded:
        return "EMPTY_GRIP"          # jaws reached full closure with no part
    if close_commanded and not open_sensor and not closed_sensor:
        return "PART_GRIPPED" if elapsed_s >= timeout_s else "MOVING"
    return "UNKNOWN"

print(interpret_gripper_state(False, False, True, 0.6))
print(interpret_gripper_state(False, True, True, 0.6))
print(interpret_gripper_state(True, False, False, 0.0))
```

**Output**

```plaintext
PART_GRIPPED
EMPTY_GRIP
OPEN
```

This logic relies on the part width lying inside the sensor window; for parts close to full stroke, an intermediate sensor or analog feedback provides more reliable verification.

### Variants and Related Designs

| Variant | Description | Use |
| --- | --- | --- |
| Long-stroke parallel | Extended stroke via longer body and guide | Wide part range; lower moment capacity |
| Compact or slim parallel | Reduced body height or width | Tight spaces, multi-gripper tools |
| Heavy-duty parallel | Large guides, high moment rating | Heavy parts, long fingers |
| Wide-stroke or dual-piston | Two pistons for higher force or stroke | High force |
| Sealed or washdown | Sealed body, stainless parts | Food, pharma, wet environments |
| Cleanroom or low-particle | Sealed, vacuum-extracted exhaust | Semiconductor and medical |
| High-temperature | Special seals and lubricants | Hot forging, foundry |
| Sensor-integrated | Built-in analog position feedback | Part-size verification |
| Adjustable-stroke | Mechanical stroke limit | Cycle time and part-family flexibility |

### Application Guidelines

| Application | Recommended features |
| --- | --- |
| Machine tending (prismatic parts) | Heavy-duty guide, form-fit or serrated fingers, spring-retained fail-safe |
| Assembly of small parts | Compact centering gripper, light fingers, position sensing |
| Handling of round parts (shafts, cylinders) | V-fingers with centering drive |
| Fragile or coated parts | Soft pads, reduced pressure, force regulation, flow control |
| High-speed pick and place | Short stroke, light fingers, meter-out tuning, valve close to gripper |
| Oily or wet environments | Sealed guides, textured pads, form closure |

### Failure Modes and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Weak grip | Low pressure at the gripper, regulator droop, worn seals, long fingers | Measure pressure at port while cycling; leak test; check finger length against derating curve |
| Off-center or inconsistent grip | Guide wear, backlash, unbalanced friction, part sticking to support | Measure jaw play; check support surface; inspect wedge or rack |
| Slow or jerky motion | Undersized tubing, incorrect throttling, contamination, meter-in flow control | Verify tubing diameter, switch to meter-out, check air quality |
| Guide binding | Contamination, side loads, lack of lubrication | Clean and re-lubricate per manual; verify loads and moments |
| Fingers loose or shifting | Worn dowels, loose screws | Torque check, replace locating pins |
| Air leak at exhaust | Piston seal wear | Replace seals |
| Sensor signal unstable | Sensor position drift, magnet weakening, cable damage | Reposition sensor, replace cable |
| Drops on air loss | Double-acting design without retention | Add retention valves or choose spring-closed variant |
| Crushed parts | Over-pressure, no force control | Reduce pressure with a regulator; use soft pads |

### Maintenance

1. Inspect finger mounting, dowels, and screws at scheduled intervals.
2. Check jaw play by hand or with a dial indicator; compare with manufacturer limits.
3. Lubricate guides and wedge surfaces according to the manual; avoid mixing incompatible lubricants.
4. Verify air quality and drain filters regularly.
5. Replace pads and seals as a preventive measure based on cycle count or condition.
6. Log cycle count and compare with rated service life (commonly given in millions of cycles under stated conditions).

Rated service life depends on load, finger length, speed, contamination, and lubrication, so conditions differing from the rating will change actual life.

### Selection Checklist

1. Define part geometry, mass, gripped feature, tolerance band, and surface condition.
2. Compute worst-case load including acceleration and emergency stop, then required grip force with a safety factor and a validated friction coefficient.
3. Compute required stroke including tolerance, clearance, and clamp reserve.
4. Choose external or internal grip and centering versus datum behavior.
5. Design the finger (length, section, contact material) and compute deflection.
6. Select gripper size using vendor force charts at the working pressure and actual finger length.
7. Verify moments and forces against permissible values with the vendor interaction method.
8. Define fail-safe behavior and select single-acting, double-acting, or retention valving.
9. Specify air supply, valves, flow control, and tubing near the gripper.
10. Add sensing appropriate to the required verification.
11. Confirm total tool mass against the robot payload and cycle time targets.
12. Validate with parts at tolerance extremes, worst-case trajectories, and air-loss tests.

### Conclusion

Parallel grippers combine a simple kinematic idea (jaws that stay parallel over the stroke) with well-developed mechanisms for force generation, synchronization, and guidance. Their performance is governed by piston area and pressure, the transmission ratio, guide capacity, and the finger design that carries force to the part. Correct selection accounts for finger length derating, moment loads, stroke needs, fail-safe behavior, and air-supply quality, and depends on manufacturer data and testing because ratings are conditional and vary by model.

**Related Topics**

- Angular (pivoting) pneumatic grippers
- Three-jaw and multi-jaw centering grippers
- Wedge-hook and rack-and-pinion drive mechanisms
- Finger design for form-fit, V-groove, and compliant contact
- Pilot-operated check valves and fail-safe pneumatic circuits
- Position feedback and part-presence detection for pneumatic grippers
- Guide bearing selection and moment capacity
- Electric parallel grippers versus pneumatic parallel grippers
- Cleanroom, washdown, and high-temperature gripper variants