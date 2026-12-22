## Electric gripper sizing procedure


### Purpose and Scope

**Electric gripper sizing** is the structured process of selecting a gripper model, stroke, finger design, and operating parameters so that the gripper holds the workpiece securely through every phase of the handling cycle, stays within its rated mechanical, thermal, and electrical limits, and meets cycle-time and service-life targets.

This reference covers servo-electric parallel grippers (the most common type), with notes on angular, three-jaw centric, and adaptive grippers. It applies to the typical industrial pick-and-place, machine-tending, and assembly context. All numerical examples are illustrative. Final selection must be validated against the manufacturer's datasheet, sizing software, and application limits, since permissible loads, force definitions, and duty-cycle ratings differ by vendor and model.

**Key Points**

- Sizing is iterative. A first-pass force calculation narrows the field, and the finger geometry, moment loads, stroke, speed, and thermal checks confirm or reject the candidate.
- The gripper must be sized for the **worst-case** combination of acceleration, orientation, and process disturbance, not the average cycle.
- Force and moment ratings are only valid when the finger length and offset are within the manufacturer's permitted envelope. Beyond that, the usable force is derated.

### Sizing Workflow Overview

```mermaid
flowchart TD
    A["1. Collect application data: part, process, motion, environment"] --> B["2. Choose gripping principle: force-fit, form-fit, internal, external"]
    B --> C["3. Define finger geometry and contact points"]
    C --> D["4. Calculate required gripping force"]
    D --> E["5. Check stroke and part-size range"]
    E --> F["6. Select candidate gripper size and variant"]
    F --> G["7. Check finger length, offset, and moment/force loads"]
    G --> H{"Within permitted limits?"}
    H -- "No" --> I["Shorten fingers, change size, or change principle"]
    I --> C
    H -- "Yes" --> J["8. Check cycle time, speed, and duty cycle"]
    J --> K["9. Check thermal, electrical, and power supply"]
    K --> L["10. Check service life and environment"]
    L --> M{"All checks passed?"}
    M -- "No" --> I
    M -- "Yes" --> N["11. Define parameters, safety, and verification tests"]
```

### Step 1: Collect Application Data

Missing or optimistic inputs are the most common cause of undersized grippers. Collect the following before calculating anything.

| Category | Data to gather |
| --- | --- |
| Workpiece | Mass $m$, dimensions, center of gravity (CoG) location, material, surface condition (oil, dry, coated), rigidity, maximum allowed contact pressure, width tolerance range, number of variants |
| Gripping geometry | Gripping surfaces, contact area, gripping direction (external or internal), available clearance for fingers |
| Motion profile | Maximum linear acceleration $a$, maximum angular velocity and acceleration, jerk, emergency-stop deceleration, tool orientation range (vertical, horizontal, inverted) |
| Process loads | Insertion forces, press-fit forces, tool reaction forces, machining forces (machine tending), contact or impact events |
| Cycle | Required gripping time, opening time, cycles per hour, dwell (hold) time per cycle, idle time |
| Environment | Ambient temperature range, dust, coolant, chips, washdown, cleanroom class, ATEX or food-contact requirements |
| Interfaces | Supply voltage, available current, fieldbus (IO-Link, EtherCAT, Modbus, digital I/O), mounting interface to robot flange or tool changer |
| Safety | Collaborative operation (force and pressure limits), behavior on power loss, protection against part drop |
| Life | Required service life in cycles or years, maintenance interval |

### Step 2: Choose the Gripping Principle

| Principle | How the part is held | Typical use | Sizing consequence |
| --- | --- | --- | --- |
| Force-fit (friction) | Clamping force $\times$ friction coefficient resists load | Smooth, rigid parts | Force must overcome gravity, acceleration, and process loads through friction |
| Form-fit (positive locking) | Finger geometry (pockets, prongs, V-shapes) mechanically captures the part | Heavy, high-acceleration, or slippery parts | Force requirement drops substantially, but part-specific fingers are required |
| Combined | Form-fit for primary load direction, friction for the rest | Mixed loads | Calculate separately for each load direction |
| External grip | Fingers close onto the outside of the part | Most parts | Stroke measured as closing travel |
| Internal grip | Fingers expand inside a bore or cavity | Rings, tubes, housings | Check wall strength and bore tolerance, and note that expansion force can deform thin parts |

Form-fit gripping is generally preferred when it is feasible, because it reduces the required clamping force, motor size, and energy consumption. Pure friction grips should include a larger safety margin.

### Step 3: Define Finger Geometry

The finger design determines the **effective lever arm** that converts gripper force into moment loads on the guides.

Define and record:

- **Finger length** $L_f$: distance from the gripper jaw mounting face to the contact point along the finger axis.
- **Offset** $e$: perpendicular distance from the guide centerline to the contact point or part center of gravity.
- **Finger mass** $m_f$ and finger center of gravity: affect dynamic loads on the jaws and any required acceleration derating.
- **Number of contact points** $n$: two for a standard two-jaw gripper (one per jaw), more with multi-point pads. Three for three-jaw centric grippers.
- **Contact geometry**: flat pad, V-groove, serrated, soft or compliant insert. The effective friction coefficient depends on this.

**Key Points**

- Keep fingers as short and light as possible. Moment loads scale directly with length.
- Aluminum or carbon-fiber-reinforced polymer fingers lower the moving mass. Steel fingers add mass and reduce permissible acceleration.
- Design fingers for stiffness. Deflection under load shifts the effective gripping point and reduces the positional accuracy of the part.

### Step 4: Calculate Required Gripping Force

#### Force-Fit Gripping (Friction)

For a friction grip where $n$ contacts transfer load, the required gripping force per jaw is

$$F_{G} \ge \frac{S\, m\,(g + a)}{\mu\, n}$$

where $F_G$ is the gripping force per jaw (N), $S$ the safety factor, $m$ the part mass (kg), $g = 9.81\ \mathrm{m/s^2}$, $a$ the peak acceleration acting in the direction that opposes friction (m/s²), $\mu$ the friction coefficient, and $n$ the number of friction contacts.

Here $F_G$ is the normal force exerted by each jaw. In many manufacturer datasheets, the "gripping force" is stated as the **total** force summed across all jaws, or the force **per jaw** at a defined finger length. Always confirm which definition the datasheet uses before comparing a calculated value to a catalog value.

#### Worked Example 1: Vertical Pick, Force-Fit

- Part mass $m = 0.8\ \mathrm{kg}$
- Peak acceleration (vertical, upward start) $a = 6\ \mathrm{m/s^2}$
- Friction coefficient $\mu = 0.25$ (steel pad on lightly oiled steel, conservative)
- Contacts $n = 2$
- Safety factor $S = 2$

$$F_{G} \ge \frac{2 \times 0.8 \times (9.81 + 6)}{0.25 \times 2} = \frac{25.3}{0.5} \approx 50.6\ \mathrm{N\ per\ jaw}$$

Total clamping force (sum of both jaws) is therefore about $101\ \mathrm{N}$ when expressed as a total.

#### Direction of Load Relative to the Grip Plane

The equation above assumes load acts in the plane of the friction surface (for example, gravity pulling a part down between two vertical jaw faces). The effective acceleration term depends on tool orientation and motion direction:

| Orientation / motion | Effective load term in $(g + a)$ |
| --- | --- |
| Vertical grip, lifting up | $g + a$ |
| Vertical grip, lowering | $g - a$ in steady motion, but use $g + a_{decel}$ for braking at the bottom |
| Horizontal grip axis, part slides along jaw faces under gravity | $g$ plus any lateral acceleration $a_{lat}$ combined vectorially |
| Inverted or rotating tool | Evaluate at every orientation in the cycle, and use the worst case |
| Rotation about an axis (centrifugal) | Add $m\,\omega^2 r$ and tangential $m\,\alpha\, r$ terms |

For combined loads, use the resultant vector magnitude:

$$F_{res} = m\sqrt{(g_{eff})^2 + a_x^2 + a_y^2 + a_z^2}$$

where $g_{eff}$ is the gravity component projected onto the load direction. Use the resultant in place of $m(g+a)$.

#### Form-Fit Gripping

For a form-fit grip, the load is carried by finger geometry, and the clamping force only needs to hold the part against positioning disturbances and keep it seated in the pocket. A common practice is to use a reduced equivalent friction requirement.

$$F_{G} \ge \frac{S\, m\,(g + a)}{\mu_{eff}\, n} \quad \text{with a larger effective } \mu_{eff}\text{ or a reduced load share}$$

[Inference: the appropriate reduction depends on pocket depth, part tolerance, and shock loading. Verify the structural strength of the finger pocket against the full inertial load separately.] The finger contact surfaces must carry the shear load, so check bearing stress and finger strength directly (see Step 7).

#### Friction Coefficient Reference

The values below are typical ranges, not design values. Friction varies widely with surface finish, contamination, temperature, and contact pressure. Always test with the real part.

| Contact pair (dry unless noted) | Approximate $\mu$ range |
| --- | --- |
| Steel on steel, dry | 0.15 to 0.25 |
| Steel on steel, oily | 0.05 to 0.12 |
| Aluminum on steel | 0.2 to 0.35 |
| Polyurethane or rubber pad on steel | 0.5 to 0.9 |
| Polyurethane or rubber pad on plastic | 0.4 to 0.8 |
| Serrated hardened steel on steel | 0.4 to 0.6 (indentation contributes) |
| Polymer pad on glass, wet | 0.1 to 0.3 |

[Unverified: values are generic literature ranges. Use a measured value for the actual surface pair.]

#### Choosing the Safety Factor

| Situation | Typical $S$ |
| --- | --- |
| Light, well-known parts, controlled environment, low accelerations | 1.5 to 2 |
| General industrial handling | 2 |
| Uncertain friction, contaminated surfaces, higher dynamics | 2.5 to 3 |
| Emergency-stop deceleration, impact, unknown load collective | 3 or higher |
| Safety-relevant drop risk (above people, hazardous parts) | Per risk assessment, often with additional measures such as form-fit, mechanical self-locking, or catch devices |

The value of $S$ should combine all uncertainty (friction, acceleration, mass, gripper force tolerance) and be justified in the design record.

### Step 5: Check Stroke and Part-Size Range

Required stroke per jaw is

$$s_{req} = \frac{w_{max} - w_{min}}{2} + c_{open} + c_{close}$$

(for a two-jaw external grip with symmetric jaws), where $w_{max}$ and $w_{min}$ are the largest and smallest part widths to be gripped, $c_{open}$ is the clearance wanted at the open position to approach the part, and $c_{close}$ is any reserve at the closed end to allow the controller to detect the part before reaching end-of-travel.

For the **total stroke** (both jaws), the datasheet value usually refers to the sum of both jaws:

$$S_{total} = 2\, s_{req}$$

**Worked Example 2: Stroke Check**

- Part widths: $w_{min} = 38\ \mathrm{mm}$, $w_{max} = 46\ \mathrm{mm}$
- Approach clearance: $c_{open} = 4\ \mathrm{mm}$ per jaw
- Detection reserve: $c_{close} = 1\ \mathrm{mm}$ per jaw

$$s_{req} = \frac{46 - 38}{2} + 4 + 1 = 9\ \mathrm{mm\ per\ jaw}, \qquad S_{total} = 18\ \mathrm{mm}$$

A gripper with at least 18 mm total stroke is required. Choose a model with some margin, and note that stroke often couples to size, so a longer stroke may mean a larger body and lower maximum force.

**Key Points**

- Operating over the **full stroke** is not always rated for full force. Some designs derate force near end-of-travel.
- Ensure the gripped part width does not require the jaws to operate at the extreme end stops, as this reduces position-detection reliability and wear life.
- For multi-variant parts, size to the largest and smallest variants, and consider whether a fixed finger can serve all of them.

### Step 6: Select a Candidate Gripper Size

Use the calculated force and stroke to shortlist models. Pay attention to the following datasheet entries (names vary by vendor):

| Datasheet parameter | What to compare |
| --- | --- |
| Gripping force (nominal or maximum), and its definition | Calculated $F_G$ plus margin, same definition (total versus per jaw, at stated finger length) |
| Adjustable force range | Minimum controllable force must be low enough for delicate parts |
| Stroke (per jaw or total) | $\ge S_{total}$ |
| Maximum and minimum jaw speed | Cycle time |
| Repeat accuracy | Positioning requirement |
| Gripper mass and finger mass limit | Robot payload and acceleration derating |
| Permitted finger length and offset | Step 7 |
| Maximum permissible moments and forces on jaws | Step 7 |
| Duty cycle / ED rating | Step 8 |
| Supply voltage and peak current | Step 9 |
| Protection class (IP rating) | Environment |
| Self-locking or holding mechanism | Safety on power loss |
| Communication interface | Integration |

**Key Points**

- Many electric grippers are specified with a **nominal** (continuous) gripping force and a higher **peak** force available only for a short time. Size on the nominal value unless the application truly needs only short peak holds.
- Self-locking mechanisms (such as a self-locking lead screw or integrated brake) maintain force when power is removed, but the retained force may be lower than the active force, so check the datasheet value specifically.

### Step 7: Check Finger Length, Offset, and Loads on the Guides

#### Force Derating with Finger Length

Gripping force is usually specified at a reference finger length. As the finger gets longer, the **effective** force at the contact point falls because the guide's moment capacity limits the available gripping force. Manufacturers publish derating curves of gripping force versus finger length (and sometimes versus offset). If $L_f$ exceeds the catalog reference, use the derated force from the chart.

[Inference: A simplified first estimate treats force as inversely related to lever arm once the moment limit governs, i.e. $F_{perm} \approx M_{perm}/L_{eff}$. Use the manufacturer's curve for the real value.]

#### Moments and Forces on the Jaw Guides

For a part of mass $m$ held at the finger tip, the main loads on each jaw guide are:

- **Gripping force reaction** $F_G$ acting along the closing axis.
- **Weight and inertial load** $F_w = m(g + a)$ (shared among jaws), acting along the finger axis or perpendicular to the closing axis.
- **Moment from the part CoG offset** $M = F_w \cdot e$ (offset distance from the guide centerline).
- **Moment from the finger length** $M_{L} = F_G \cdot z$ where $z$ is the axial distance from the guide to the force application point (for fingers that apply force away from the guide centerline).
- **Dynamic load from the finger mass**: $F_f = m_f\,a$ applied at the finger CoG.

Combine them, using the sign and direction of each, and compare the results to the permitted moments $M_x, M_y, M_z$ and forces $F_x, F_y, F_z$ from the datasheet.

The standard **combined-load check** takes the form

$$\frac{F_{x}}{F_{x,perm}} + \frac{F_{y}}{F_{y,perm}} + \frac{F_{z}}{F_{z,perm}} + \frac{M_{x}}{M_{x,perm}} + \frac{M_{y}}{M_{y,perm}} + \frac{M_{z}}{M_{z,perm}} \le 1$$

[Inference: Many manufacturers use this linear interaction form, but the exact criterion varies. Use the vendor's formula if one is provided.]

#### Worked Example 3: Moment Check

Using the part from Example 1 ($m = 0.8\ \mathrm{kg}$, $a = 6\ \mathrm{m/s^2}$):

- Weight plus inertia: $F_w = 0.8 \times (9.81 + 6) = 12.65\ \mathrm{N}$
- CoG offset from guide centerline: $e = 0.06\ \mathrm{m}$ (finger length 50 mm plus 10 mm part half-height, illustrative)
- Moment: $M = 12.65 \times 0.06 = 0.76\ \mathrm{N\,m}$
- Datasheet limit (hypothetical): $M_{perm} = 4.0\ \mathrm{N\,m}$
- Utilization from this term: $0.76 / 4.0 = 0.19$

Add the other terms (finger mass, gripping-force moment) to the sum and verify the total is below 1. A target utilization below 0.7 to 0.8 leaves useful margin for shock and tolerance, though the required margin depends on the application [Inference].

#### Finger Strength

Check bending stress at the finger root:

$$\sigma_b = \frac{M_{root}}{W}, \qquad W = \frac{b h^2}{6}\ \text{(rectangular section)}$$

where $b$ is the section width and $h$ the section height in the bending direction. Require $\sigma_b \le \sigma_{allow}/S_{finger}$, where $\sigma_{allow}$ comes from the finger material yield or fatigue limit.

Check deflection at the tip:

$$\delta = \frac{F L_f^3}{3 E I}, \qquad I = \frac{b h^3}{12}$$

Excessive tip deflection reduces effective gripping force and positioning accuracy. For thin or long fingers made from low-modulus materials (such as plastics), deflection often governs before stress does.

Also check **contact pressure** against the part:

$$p = \frac{F_G}{A_{contact}} \le p_{allow}$$

Thin-walled, soft, or coated parts may need a larger contact area, a compliant pad, or a lower force.

### Step 8: Check Speed, Cycle Time, and Duty Cycle

#### Time Budget

The gripping cycle breaks down as

$$t_{cycle} = t_{close} + t_{force} + t_{hold} + t_{release} + t_{open} + t_{wait}$$

where $t_{close}$ is the free-travel closing time, $t_{force}$ is the force build-up time after contact, $t_{hold}$ is the hold duration while the robot moves the part, $t_{release}$ is the release time, $t_{open}$ is the opening travel time, and $t_{wait}$ is any remaining idle time.

For a trapezoidal jaw velocity profile with peak velocity $v_{max}$, acceleration $a_j$, and travel $s$ (each jaw):

$$t_{move} = \frac{s}{v_{max}} + \frac{v_{max}}{a_j} \qquad (\text{if } s \ge v_{max}^2/a_j)$$

For short strokes, the profile becomes triangular and peak speed is not reached:

$$t_{move} = 2\sqrt{\frac{s}{a_j}} \qquad (\text{if } s < v_{max}^2/a_j)$$

**Worked Example 4: Closing Time**

- Per-jaw travel $s = 9\ \mathrm{mm} = 0.009\ \mathrm{m}$
- $v_{max} = 0.1\ \mathrm{m/s}$, $a_j = 1.0\ \mathrm{m/s^2}$ (illustrative)
- Check: $v_{max}^2 / a_j = 0.01\ \mathrm{m}$. Since $0.009 < 0.01$, the profile is triangular.

$$t_{move} = 2\sqrt{\frac{0.009}{1.0}} = 2 \times 0.0949 \approx 0.19\ \mathrm{s}$$

If the production takt requires 0.15 s for closing, this gripper (or parameter set) is not suitable. A faster model or a shorter stroke would be needed.

#### Duty Cycle and Hold Time

Electric grippers maintaining a high gripping force generate heat in the motor, even without movement, because holding torque requires continuous current. The **thermal duty** therefore depends on force level and hold time, not only on the number of movements.

Define the effective duty ratio:

$$ED = \frac{t_{on}}{t_{on} + t_{off}}$$

where $t_{on}$ is the time at elevated current (force build-up and hold) and $t_{off}$ the time at low or zero load. Manufacturers frequently publish permitted duty ratios as a function of gripping force, ambient temperature, and mounting conditions. A gripper with a self-locking mechanism may hold position at low or zero current after force is applied, which significantly reduces thermal load for long holds [Inference: confirm the specific model and hold behavior].

#### Thermal Estimation (Simplified)

For a first-order thermal model, the steady-state winding temperature rise is

$$\Delta T = R_{th}\, P_{loss}, \qquad P_{loss} \approx R_{w}\, i_{rms}^2$$

with thermal resistance $R_{th}$ (K/W), winding resistance $R_w$ (Ω), and RMS current $i_{rms}$ (A). The RMS current over a cycle is

$$i_{rms} = \sqrt{\frac{\sum_k i_k^2\, t_k}{t_{cycle}}}$$

Compare $T_{amb} + \Delta T$ to the permitted motor and electronics temperature limit. Use the manufacturer's thermal data where available, since $R_{th}$ depends on housing, mounting, and cooling [Inference: a lumped one-node model ignores heat-up transients and is a coarse estimate].

### Step 9: Check Electrical and Control Requirements

| Item | What to verify |
| --- | --- |
| Supply voltage | Nominal and tolerance, including voltage drop along the cable at peak current |
| Peak current | Power supply and cable cross-section sized for the peak, not only the average |
| Logic versus power supply | Whether the supply can be separated so that a motor-power cut-off retains controller communication |
| Fieldbus and I/O | Protocol, cycle time, parameter access, grip-result data |
| Cable | Suitable for continuous flexing (robot dress pack), length limits, and shielding |
| Emergency behavior | Gripper reaction to power loss, emergency stop, and communication loss |
| Control features | Force control, position control, part-detection, programmable profiles, teach function |

Voltage drop along a cable is $\Delta V = I_{peak}\,R_{cable}$, with $R_{cable} = \rho\,\frac{2\,l}{A}$ (copper $\rho \approx 0.0172\ \Omega\,\mathrm{mm^2/m}$). For a 5 m cable of 0.5 mm² cross-section carrying 4 A, $R_{cable} \approx 0.34\ \Omega$ and $\Delta V \approx 1.4\ \mathrm{V}$, which may matter for a 24 V system with a narrow tolerance.

### Step 10: Check Service Life and Environment

#### Service Life

Compare the required number of cycles to the manufacturer's rated life for the actual load collective. Rated life is typically stated for specific conditions (load, stroke, lubrication, temperature). Operating at higher loads reduces life significantly, so use the manufacturer's life calculation method where one exists.

For bearing-type guides, the nominal rating life follows

$$L_{10} = \left(\frac{C}{P}\right)^{3} \times 10^{6}\ \text{(for ball bearings; unit as revolutions or distance depending on formulation)}$$

where $C$ is the dynamic load rating and $P$ the equivalent dynamic load. Because actual gripper life depends on stroke distribution, contamination, and lubricant, treat this as an indicator and prefer the manufacturer's published guidance.

#### Environmental Checks

| Condition | Consideration |
| --- | --- |
| Dust, chips, coolant | IP rating, wiper seals, positive-pressure air purge options |
| Washdown, food | Stainless steel or coated surfaces, hygienic design, food-grade lubricant |
| Cleanroom | Particle emission class, sealed housings |
| High or low temperature | Derate duty cycle at high ambient. Check lubricant and plastics at low temperature |
| Magnetic or welding fields | Electromagnetic compatibility (EMC), sensor immunity |
| Vibration and shock | Mounting torque, thread locking, finger fastener security |
| Collaborative use | Compliance with force and pressure limits (ISO/TS 15066) and related safety requirements |

### Step 11: Define Parameters and Verify

After a candidate passes all checks, define the operating parameters:

- **Gripping force setpoint** $F_{set}$, typically the calculated required force plus margin, but not above the maximum permitted for the part or gripper.
- **Gripping velocity** (approach speed): high enough for takt, low enough to avoid impact at contact.
- **Part-detection window** (min and max width) for grip-result classification.
- **Release strategy**: release force or position, and any blow-off or retract behavior.
- **Fail behavior** on loss of power or communication.

Then verify on the real system:

1. **Static hold test**: apply nominal force and verify no slip with a margin load (for example 1.5 to 2 times part weight added through a test fixture).
2. **Dynamic test**: run the worst-case motion profile at full speed with the real part, and observe slip, part shift, and gripper position stability.
3. **Force measurement**: use a gripping-force measurement device (load-cell between jaws) to confirm that actual force matches the setpoint. Compare against the datasheet at the actual finger length.
4. **Thermal test**: run the worst-case duty cycle until temperature stabilizes and check against limits.
5. **Variant test**: confirm all part variants (minimum and maximum width, surface condition) are held reliably.
6. **Fault injection**: simulate power or air-supply (if hybrid) loss, communication loss, and emergency stop, and verify the part-retention behavior.

### Sizing Worked Example: End-to-End

**Example**

**Application:** A 6-axis collaborative-class robot transfers machined aluminum housings between a CNC machine and a conveyor.

| Input | Value |
| --- | --- |
| Part mass | $m = 1.2\ \mathrm{kg}$ |
| Part width range (gripping axis) | 58 to 62 mm |
| Surface | Machined aluminum, light coolant residue |
| Grip type | External, two-jaw, serrated steel pads |
| Peak acceleration (any direction) | $a = 8\ \mathrm{m/s^2}$ |
| Orientation | Variable, including horizontal grip axis |
| Friction (estimate) | $\mu = 0.2$ (conservative, oily aluminum) |
| Safety factor | $S = 2.5$ |
| Finger length | $L_f = 70\ \mathrm{mm}$, CoG offset $e = 0.08\ \mathrm{m}$ |
| Cycle target | Close in under 0.4 s |

**Step A: Force.** Worst case, load is combined gravity plus acceleration. A conservative bound adds the magnitudes:

$$F_{G} \ge \frac{S\, m\,(g + a)}{\mu\, n} = \frac{2.5 \times 1.2 \times (9.81 + 8)}{0.2 \times 2} = \frac{53.4}{0.4} \approx 133.6\ \mathrm{N\ per\ jaw}$$

[Inference: simple scalar addition of $g$ and $a$ is intentionally conservative. A vector resultant can give a smaller value for specific motion directions.]

**Step B: Stroke.**

$$s_{req} = \frac{62 - 58}{2} + 5 + 1 = 8\ \mathrm{mm\ per\ jaw}, \qquad S_{total} = 16\ \mathrm{mm}$$

**Step C: Moment.**

$$F_w = 1.2 \times (9.81 + 8) = 21.4\ \mathrm{N}, \qquad M = 21.4 \times 0.08 = 1.71\ \mathrm{N\,m}$$

Assume the candidate datasheet permits $M_{perm} = 6\ \mathrm{N\,m}$ at this finger length, giving a utilization of $0.29$ for this term.

**Step D: Selection.** Search for a gripper that provides at least 134 N per jaw (268 N total, if the vendor quotes total force) at a 70 mm finger length, with at least 16 mm total stroke. Because the required force is high, the designer should consider **form-fit finger geometry** (a pocket or shoulder on the housing) to lower the required clamping force. If a shoulder carries the gravity and inertial load directly, the clamping force may drop to a positioning level, and a smaller gripper may be adequate.

**Step E: Time.** Check that closing in under 0.4 s is achievable for 8 mm per jaw travel at the selected model's speed rating. With an assumed $a_j = 1.0\ \mathrm{m/s^2}$, the triangular-profile closing time is $2\sqrt{0.008/1.0} \approx 0.18\ \mathrm{s}$, which meets the target before adding force build-up time.

**Step F: Verify.** Run the static and dynamic tests described in Step 11, and measure actual force at the finger tip.

**Conclusion of example:** The friction-only design demands a large, expensive gripper, while a form-fit redesign substantially reduces the requirement. This is a common outcome of sizing, where the first calculation points to a geometry change instead of a bigger gripper.

### Sizing Calculator Template in Python

```python
"""Electric gripper first-pass sizing helper (illustrative)."""
import math
from dataclasses import dataclass

G = 9.81


@dataclass
class Application:
    mass_kg: float
    accel_ms2: float          # peak acceleration in the worst-case direction
    mu: float                 # friction coefficient (pad on part)
    contacts: int             # number of friction contacts, n
    safety_factor: float
    w_min_mm: float
    w_max_mm: float
    clearance_open_mm: float  # per jaw
    reserve_close_mm: float   # per jaw
    cog_offset_m: float       # offset from guide centerline
    jaw_accel_ms2: float      # assumed jaw acceleration profile
    jaw_vmax_ms: float        # assumed max jaw velocity


def required_force_per_jaw(app: Application) -> float:
    return (app.safety_factor * app.mass_kg * (G + app.accel_ms2)) / (
        app.mu * app.contacts
    )


def required_total_stroke_mm(app: Application) -> float:
    per_jaw = (app.w_max_mm - app.w_min_mm) / 2.0 \
        + app.clearance_open_mm + app.reserve_close_mm
    return 2.0 * per_jaw


def moment_nm(app: Application) -> float:
    return app.mass_kg * (G + app.accel_ms2) * app.cog_offset_m


def move_time_s(travel_m: float, vmax: float, accel: float) -> float:
    if travel_m >= vmax ** 2 / accel:
        return travel_m / vmax + vmax / accel
    return 2.0 * math.sqrt(travel_m / accel)


def evaluate(app: Application, cand: dict) -> dict:
    """cand keys: force_total_n, stroke_total_mm, m_perm_nm, force_is_total (bool)."""
    f_req_jaw = required_force_per_jaw(app)
    f_req = f_req_jaw * (2 if cand["force_is_total"] else 1)
    stroke_req = required_total_stroke_mm(app)
    m = moment_nm(app)
    per_jaw_travel_m = (stroke_req / 2.0) / 1000.0
    t_close = move_time_s(per_jaw_travel_m, app.jaw_vmax_ms, app.jaw_accel_ms2)
    return {
        "force_required_n": round(f_req, 1),
        "force_ok": cand["force_total_n"] >= f_req,
        "stroke_required_mm": round(stroke_req, 1),
        "stroke_ok": cand["stroke_total_mm"] >= stroke_req,
        "moment_nm": round(m, 2),
        "moment_utilization": round(m / cand["m_perm_nm"], 2),
        "close_time_s": round(t_close, 3),
    }


if __name__ == "__main__":
    app = Application(
        mass_kg=1.2, accel_ms2=8.0, mu=0.2, contacts=2, safety_factor=2.5,
        w_min_mm=58, w_max_mm=62, clearance_open_mm=5, reserve_close_mm=1,
        cog_offset_m=0.08, jaw_accel_ms2=1.0, jaw_vmax_ms=0.1,
    )
    candidate = {
        "force_total_n": 300, "stroke_total_mm": 20,
        "m_perm_nm": 6.0, "force_is_total": True,
    }
    for k, v in evaluate(app, candidate).items():
        print(f"{k:22s} {v}")
```

**Output**

Representative output (matches the end-to-end example values):

```text
force_required_n       267.2
force_ok               True
stroke_required_mm     16.0
stroke_ok              True
moment_nm              1.71
moment_utilization     0.29
close_time_s           0.179
```

The script only performs the first-pass checks. Finger deflection, combined-load interaction, thermal behavior, and service life must still be verified with the manufacturer's data.

### Special Gripper Configurations

#### Three-Jaw Centric Grippers

For $n = 3$ jaws at $120^\circ$ spacing, the friction load is shared across three contacts, and the clamping force per jaw reduces correspondingly. For an axial load (for example, a cylindrical part held with its axis vertical):

$$F_{G} \ge \frac{S\, m\,(g + a)}{\mu\, n}, \qquad n = 3$$

For a **radial or torque load** about the part axis, the transmitted torque is

$$T = \mu\, F_G\, n\, r$$

with $r$ the radius of the contact circle, so the required force per jaw is $F_G \ge T_{req}/(\mu\,n\,r)$. Evaluate both axial and torque requirements and use the greater.

#### Angular Grippers

Angular grippers rotate jaws about a pivot. The gripping force at the fingertip depends on the jaw angle and finger length:

$$F_{tip} = \frac{M_{jaw}(\theta)}{L_f}$$

where $M_{jaw}(\theta)$ is the moment capacity at jaw angle $\theta$. Because force varies with angle, check the force at the **actual gripping angle**, not just the nominal maximum.

#### Internal (Expanding) Grips

Internal gripping adds a check on the **hoop stress** of the part wall. For a thin ring, a radial expansion pressure creates hoop stress

$$\sigma_h \approx \frac{p\, r}{t}$$

with internal pressure $p$, radius $r$, and wall thickness $t$. Keep it well below the material limit.

#### Adaptive and Soft Grippers

Adaptive finger grippers (underactuated, fin-ray style, or multi-segment) distribute force across several contact points. The effective friction and contact geometry become geometry-dependent, so use the manufacturer's performance data or empirical tests, as analytical formulas are less reliable [Inference].

### Common Sizing Mistakes

| Mistake | Consequence | Prevention |
| --- | --- | --- |
| Using catalog force without the finger-length derating | Force at the part is lower than expected | Use the vendor force-versus-length chart |
| Confusing per-jaw and total force | Factor-of-two error | Read the datasheet definition and note it in the calculation |
| Ignoring acceleration and emergency-stop decel | Part drops during dynamic motion | Include peak acceleration in all directions and E-stop events |
| Optimistic friction coefficient | Slip on contaminated or wet parts | Use a conservative $\mu$ and verify by test |
| Oversized fingers and heavy fixtures | Exceeds permitted moments, shortens life | Minimize finger mass and length, then recheck moments |
| Sizing on the peak force rating | Overheating during long holds | Size on continuous or nominal force and check duty cycle |
| Ignoring part tolerance | Gripper cannot detect or hold extremes | Include $w_{min}$ and $w_{max}$ in stroke and detection window |
| No margin for pad wear | Force reserve disappears over time | Plan for pad replacement and trend hold margin |
| Selecting purely on cost | Inadequate life or limits | Evaluate lifecycle cost and verified limits |
| Omitting the robot payload check | Total tool mass exceeds capacity | Add gripper, fingers, cabling, and part mass to the payload calculation |
| Skipping verification tests | Undetected slip in production | Always run static, dynamic, and thermal tests |

### Robot Payload and Tool Mass Check

The gripper mass counts toward the robot's payload and affects the maximum permissible acceleration. Total tool load is

$$m_{tool} = m_{gripper} + m_{fingers} + m_{adapter} + m_{cables} + m_{part}$$

The center of gravity of the combined tool should be compared against the robot's permitted payload-versus-offset diagram. The moment of inertia of the tool also limits wrist-axis dynamics. A heavier gripper can force the robot to reduce speed, so a slightly more expensive but lighter gripper can pay back in cycle time.

### Documentation of the Sizing Decision

Record the following so the selection is auditable and reproducible:

- All input data and assumptions, including friction, acceleration, and safety factors.
- Force, stroke, moment, thermal, and life calculations with referenced datasheet values and revision numbers.
- Finger drawings, material, and mass.
- Selected gripper model, size, options (self-locking, sensors, IP rating).
- Verification test plan and measured results.
- Open risks and conditions under which the sizing is no longer valid (for example, a new part variant or higher speed).

### Quick-Reference Checklist

1. Define part, motion, process, environment, and interfaces.
2. Choose force-fit, form-fit, or combined gripping, and external or internal.
3. Design fingers short, stiff, and light, and record $L_f$, offset, and mass.
4. Calculate $F_G$ with a justified $\mu$ and $S$ for every load direction.
5. Confirm stroke covers part tolerance plus approach clearance and detection reserve.
6. Shortlist grippers, matching the force definition and finger-length reference.
7. Check forces and moments on the guides, finger strength, and tip deflection.
8. Check closing time, speed, and thermal duty for hold-heavy cycles.
9. Check supply, cabling, interface, and failure behavior.
10. Check life, environment, and robot payload.
11. Verify with measurement and tests, and document the decision.

**Conclusion**

Sizing an electric gripper moves from the **process requirement** (what force and motion the part demands) through the **gripper envelope** (stroke, force at finger length, permitted moments, speed, thermal duty) to **verification on the real system**. The first-pass force equation $F_G \ge S\,m\,(g+a)/(\mu\,n)$ is only the entry point, and the finger geometry, moment loads, duty cycle, and environment frequently decide the final model. Treating form-fit geometry, light stiff fingers, and measured friction as design variables, rather than fixed inputs, usually yields a smaller, cheaper, and longer-lived solution than simply selecting a larger gripper. Manufacturer data and sizing software remain the authority for permissible limits.

**Next Steps**

- Build a spreadsheet or script that implements the force, stroke, moment, time, and thermal checks against a shortlist of datasheets.
- Measure the real friction coefficient for the actual pad and part surface pair, including contaminated conditions.
- Prototype fingers with form-fit features and compare required force against the friction-only design.
- Run the static, dynamic, and thermal verification tests, and record results with the sizing documentation.

**Related Topics**

- Finger and pad design, materials, and wear management
- Gripping force control and force estimation in electric grippers
- Gripper diagnostics and condition data
- Tool changer selection and payload analysis
- Collaborative gripper safety and force and pressure limits
- IO-Link and fieldbus integration of smart grippers
- Thermal management and duty-cycle analysis of servo-electric actuators
- Form-fit gripper finger design and part-specific tooling
- Adaptive and soft gripper selection