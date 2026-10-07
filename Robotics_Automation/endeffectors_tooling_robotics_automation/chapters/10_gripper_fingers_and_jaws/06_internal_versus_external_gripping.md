## Internal versus External Gripping


Robotic grippers hold a workpiece in one of two fundamental ways: **external gripping** (clamping the outside surfaces of a part by closing the fingers inward) and **internal gripping** (expanding the fingers outward against the inside surface of a bore, cavity, or hollow feature). The choice between them drives finger geometry, jaw travel, gripping force calculation, part access, process compatibility, and failure modes. This reference covers the mechanics, design rules, selection criteria, and practical examples of both methods.

### Definitions and Core Concepts

**External gripping (outside gripping, OD gripping)**

- Fingers approach the part from outside and close toward each other.
- Contact occurs on the outer diameter (OD) or external faces of the part.
- The actuator applies a closing force; the jaw stroke shortens as the part is engaged.

**Internal gripping (inside gripping, ID gripping)**

- Fingers are inserted into a bore, tube, or cavity and then move apart.
- Contact occurs on the inner diameter (ID) or internal walls of the part.
- The actuator applies an opening force; the jaw stroke extends as the part is engaged.

**Key Points**

- Most parallel and angular grippers are double-acting and can perform either method by reversing the actuation direction, although the rated force and stroke may differ between the closing and opening directions (verify against the manufacturer's datasheet).
- The gripper's "stroke" is bidirectional in usage: external gripping uses the closing portion of travel relative to the part's OD, and internal gripping uses the opening portion relative to the part's ID.
- Both methods rely on either **force closure** (friction-based) or **form closure** (geometry-based), or a combination.

```mermaid
flowchart LR
    A[Gripping Method] --> B[External Gripping]
    A --> C[Internal Gripping]
    B --> B1[Fingers close inward]
    B --> B2[Contact on OD / outer faces]
    B --> B3[Clamp force = closing force]
    C --> C1[Fingers open outward]
    C --> C2[Contact on ID / inner walls]
    C --> C3[Clamp force = opening force]
```

### Visual Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="13">
<title>Internal versus External Gripping (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Internal versus External Gripping (svg_diagram)</text>

<text x="150" y="48" text-anchor="middle" font-weight="bold">External Gripping</text>
<rect x="100" y="90" width="100" height="100" fill="#d9e6f2" stroke="#333" stroke-width="2" />
<rect x="55" y="105" width="30" height="70" fill="#888" stroke="#333" />
<rect x="215" y="105" width="30" height="70" fill="#888" stroke="#333" />
<line x1="30" y1="140" x2="52" y2="140" stroke="#c00" stroke-width="3" />
<polygon points="52,140 44,135 44,145" fill="#c00" />
<line x1="270" y1="140" x2="248" y2="140" stroke="#c00" stroke-width="3" />
<polygon points="248,140 256,135 256,145" fill="#c00" />
<text x="150" y="215" text-anchor="middle">Fingers close on OD</text>

<text x="490" y="48" text-anchor="middle" font-weight="bold">Internal Gripping</text>
<rect x="420" y="90" width="140" height="100" fill="#d9e6f2" stroke="#333" stroke-width="2" />
<rect x="450" y="105" width="80" height="70" fill="#fff" stroke="#333" stroke-dasharray="4" />
<rect x="455" y="115" width="20" height="50" fill="#888" stroke="#333" />
<rect x="505" y="115" width="20" height="50" fill="#888" stroke="#333" />
<line x1="470" y1="140" x2="440" y2="140" stroke="#c00" stroke-width="3" />
<polygon points="440,140 448,135 448,145" fill="#c00" />
<line x1="510" y1="140" x2="540" y2="140" stroke="#c00" stroke-width="3" />
<polygon points="540,140 532,135 532,145" fill="#c00" />
<text x="490" y="215" text-anchor="middle">Fingers expand against ID</text>
</svg>

### Force Mechanics

#### Friction-Based (Force-Closure) Gripping

The required total gripping force depends on the part weight, acceleration, friction, and a safety factor. For a two-finger gripper with friction contact:

$$F_g = \frac{m \cdot (g + a) \cdot S}{n \cdot \mu}$$

where:

- $F_g$ = gripping force per finger (N)
- $m$ = part mass (kg)
- $g$ = gravitational acceleration ($9.81\ \text{m/s}^2$)
- $a$ = peak acceleration of the robot motion (m/s²)
- $S$ = safety factor (commonly 1.5 to 2.5 or higher, depending on application)
- $n$ = number of fingers (contact surfaces) sharing the load
- $\mu$ = coefficient of friction between finger pad and part

**Example**

A 2 kg steel sleeve is moved with 5 m/s² acceleration, two fingers, $\mu = 0.3$, $S = 2$:

$$F_g = \frac{2 \cdot (9.81 + 5) \cdot 2}{2 \cdot 0.3} = \frac{59.24}{0.6} \approx 98.7\ \text{N per finger}$$

**Output**

Each finger must deliver roughly 99 N of normal force at the contact. Actual selection must also account for the finger length (moment loading) and manufacturer-rated force at the offset distance.

#### Direction of Load Relative to Grip

The formula above assumes the load direction is parallel to the contact surface (friction must resist sliding). When the part's weight acts against a form-closure feature (e.g., a shoulder, step, or pocket), the friction requirement is reduced significantly and the gripping force can be lower.

#### Internal Gripping: Radial Force and Wall Stress

In internal gripping, the outward radial force loads the part wall in **hoop tension** (for thin-walled cylindrical parts), whereas external gripping loads it in **compression**. For a thin-walled ring under diametrically opposed point loads, the deformation is significant and can cause ovalization.

- External gripping on a thin-walled tube: risk of crushing or ovalization inward.
- Internal gripping on a thin-walled tube: risk of bulging or splitting, especially for brittle materials (ceramics, glass, cast components) or parts with cracks or thin sections near the bore.

[Inference] For thin-walled or brittle parts, three-point or multi-finger (e.g., three-jaw) contact reduces local stress relative to two-finger contact by distributing the load over more contact points.

### Geometry and Finger Design Considerations

#### External Gripping Finger Design

- **Contact surface**: Flat pads for prismatic parts; V-shaped or radiused (matching) pads for cylindrical parts. V-grooves self-center round parts and provide two contact lines per finger.
- **Finger length**: Keep as short as possible to minimize the moment on the jaw guide; the rated force and moment limits are typically specified at a defined distance from the jaw face.
- **Clearance**: The open gripper must clear the part OD plus the approach tolerance and any positioning error.
- **Stepped or shouldered pockets**: Provide form-closure support against axial slip.

#### Internal Gripping Finger Design

- **Finger insertion envelope**: Fingers must fit inside the bore in the closed (retracted) state with clearance, so the minimum bore diameter limits the finger cross-section and therefore its stiffness and strength.
- **Contact surface**: Convex, radiused pads matching a nominal bore radius, or stepped/lipped fingers that engage a bore shoulder or undercut.
- **Chamfers and lead-ins**: Chamfer the fingertips to ease insertion and reduce the risk of catching on bore edges.
- **Finger depth control**: Use a hard stop or the finger shoulder so that the fingers seat at a repeatable depth in the bore.
- **Material relief**: Fingers with segmented (split) profiles distribute contact for larger bores.

#### Comparison of Design Constraints

| Aspect | External Gripping | Internal Gripping |
| --- | --- | --- |
| Finger motion | Closes inward | Opens outward |
| Contact surface | Outside (OD, outer faces) | Inside (ID, cavity walls) |
| Finger stiffness | Generally higher; finger cross-section is less constrained | Limited by bore size; slender fingers deflect more |
| Part loading | Compression on walls | Tension/expansion on walls |
| Access to part | Requires outside clearance around the part | Requires an open bore or cavity |
| Part surface exposure | Outer surface covered by fingers | Outer surface remains fully exposed |
| Range of part sizes per finger set | Smaller stroke usage for a given part | Stroke must fit the bore size range |
| Risk of part damage | Scratches or marks on exterior (cosmetic surface) | Marks on the bore (functional surface) or wall bulging |

### Advantages and Disadvantages

#### External Gripping

**Key Points**

- Advantages:
  - Stronger, stiffer finger design is possible.
  - Wider variety of part shapes can be gripped (prismatic, cylindrical, irregular).
  - Straightforward centering with V-pads or self-centering jaws.
  - Well-suited to high-force, high-payload handling.
- Disadvantages:
  - Fingers block access to the outer surface during processing (e.g., machining, painting, welding the OD).
  - Requires clearance around the part; difficult in dense bins or tight nesting.
  - Not suitable when the part has no accessible outer surface.

#### Internal Gripping

**Key Points**

- Advantages:
  - Leaves the entire outer surface free for machining, inspection, coating, or assembly.
  - Effective for hollow parts: tubes, rings, sleeves, bushings, gears with bores, bottles, containers, and molded housings.
  - Allows tighter part-to-part spacing in trays or on conveyors because no side clearance is needed for fingers.
  - Suitable for nested or stacked parts where only the ID is accessible.
- Disadvantages:
  - Fingers are size-limited by the bore, so they are more compliant and lower in load capacity.
  - Grip force is limited by the wall strength of the part; risk of deforming or cracking thin or brittle walls.
  - Bore surface finish may be marked (problematic for sealing or bearing surfaces).
  - Bore diameter variation directly affects gripping stroke and force, requiring adequate stroke range.
  - Requires a part with an accessible bore or cavity.

### Grip Types Relevant to Each Method

| Gripper type | External use | Internal use |
| --- | --- | --- |
| Parallel two-finger | Very common | Common (reversed actuation) |
| Angular (pivoting) | Common | Less common; limited insertion depth due to swing |
| Three-jaw concentric | Common for round parts | Very common for bores; excellent centering |
| Expanding mandrel / collet | Not applicable | Purpose-built for precision ID gripping |
| Bladder / inflatable | Possible | Common for delicate bores |
| Vacuum | Not applicable (different principle) | Can be used on internal flat surfaces (not true ID gripping) |
| Magnetic | Either, based on part material | Rare |

### Selection Criteria

Use the following decision logic when choosing between internal and external gripping:

```mermaid
flowchart TD
    S[Start: Part to be gripped] --> Q1{Is the outer surface required free for the process?}
    Q1 -- Yes --> Q2{Is there an accessible bore or cavity?}
    Q1 -- No --> Q3{Is there room around the part for fingers?}
    Q2 -- Yes --> Q4{Are walls strong enough for outward radial load?}
    Q2 -- No --> X1[Consider other methods: vacuum, magnetic, custom fixture]
    Q4 -- Yes --> I[Use Internal Gripping]
    Q4 -- No --> X2[Use multi-point internal contact, reduce force, or reconsider]
    Q3 -- Yes --> E[Use External Gripping]
    Q3 -- No --> Q2
```

**Key selection factors**

1. **Process requirements**: Which surfaces must remain accessible (machining, welding, inspection, painting)?
2. **Part geometry**: Presence and diameter tolerance of a bore; wall thickness; overall shape.
3. **Part material and fragility**: Ductility, brittleness, surface finish sensitivity.
4. **Payload and forces**: Total mass, acceleration, and required safety factor.
5. **Positional accuracy**: Concentricity requirements (internal three-jaw and expanding mandrels give excellent centering).
6. **Cycle time and stroke**: Larger strokes take longer; bore size variation may need a larger stroke range.
7. **Environment**: Coolant, chips, and contamination can affect friction and finger wear differently on OD versus ID.

### Practical Examples

#### Example 1: CNC Machine Tending of a Bearing Race

- **Task**: Load and unload rings into a lathe chuck.
- **Approach**: Use external gripping when the ring OD is uniformly machined and the chuck grips the ID; alternatively, use internal gripping when the chuck grips the OD and the gripper must not touch the OD's finished surface.
- **Rationale**: Choose the gripping side opposite the surface that will be clamped or processed next.

#### Example 2: Handling Plastic Bottles

- **Task**: Pick up empty PET bottles from a conveyor.
- **Approach**: Internal gripping via a neck-inserted expanding finger set or a bladder gripper can retain the bottle without deforming the body; external gripping by the neck ring (form closure under the neck support ring) is a common alternative.
- **Considerations**: Thin walls limit grip force; use low pressure and a compliant pad.

#### Example 3: Gear Blank Transfer

- **Task**: Move gear blanks between machining operations.
- **Approach**: Internal three-jaw gripping on the center bore provides concentric locating relative to the gear axis and leaves the teeth (OD) exposed.
- **Considerations**: The bore may be a datum for subsequent operations, so gripping must not mark or distort it; use soft or hardened-and-ground jaws as appropriate.

#### Example 4: Tube Handling for Cutting or Bending

- **Task**: Hold a tube for a laser cut on its outer surface.
- **Approach**: Internal expanding gripper (collet or bladder) holds the tube while the OD remains unobstructed for the cutting head.
- **Considerations**: Cut-through clearance and heat near the internal fingers.

#### Example 5: Sample Pseudocode for Force Selection

```python
def required_grip_force(mass_kg, accel_ms2, mu, safety, n_fingers=2, g=9.81):
    """Return required normal force per finger (N) for friction-based gripping."""
    return (mass_kg * (g + accel_ms2) * safety) / (n_fingers * mu)

# External vs. internal: the formula is identical; what changes is the
# available friction coefficient, allowable contact stress, and finger stiffness.
F_ext = required_grip_force(2.0, 5.0, mu=0.30, safety=2.0)
F_int = required_grip_force(2.0, 5.0, mu=0.25, safety=2.0)  # e.g., oily bore

print(f"External: {F_ext:.1f} N/finger, Internal: {F_int:.1f} N/finger")
```

**Output**

```plaintext
External: 98.7 N/finger, Internal: 118.5 N/finger
```

The lower friction coefficient assumed for the oily bore raises the required force. [Inference] Real coefficients vary with material pairing, lubrication, surface finish, and pad material and must be verified experimentally.

### Failure Modes and Mitigation

| Failure mode | Applies to | Cause | Mitigation |
| --- | --- | --- | --- |
| Part slip or drop | Both | Insufficient force, low $\mu$, high acceleration | Increase force or safety factor, use high-friction pads, add form closure |
| Part deformation | Both (more critical internal for thin walls) | Excessive or localized force | Use multi-point contact, regulate force, use compliant pads |
| Finger deflection | Internal (more critical) | Slender fingers under load | Shorten fingers, use stiffer material, add support |
| Bore damage or scoring | Internal | Hard fingers, debris, misalignment | Soft or polymer pads, chamfered lead-ins, cleaning |
| Off-center pick | Both | Part position error, non-self-centering jaws | Use self-centering jaws, chamfers, compliance devices (e.g., remote center compliance) |
| Jamming on insertion | Internal | Tight clearance, bore chamfer mismatch | Increase clearance in retracted state, add lead-in, use compliance |
| Loss of grip on power failure | Both | Pneumatic pressure loss | Use spring-assisted or self-locking mechanisms; specify fail-safe direction (fail-closed for external, fail-open or fail-locked selection depending on application) |

### Fail-Safe Considerations

- **External gripping**: A spring-return that closes on power loss keeps the part clamped; this is the common default.
- **Internal gripping**: A spring that expands on power loss keeps the part held from inside. Confirm that the gripper model is available or configurable in the spring-to-open (internal-hold) variant, since many grippers offer spring-to-close as the standard option (verify with the manufacturer).

### Integration and Programming Notes

- **Stroke setup**: Configure the gripper's open and closed positions relative to the part dimension and the mode (OD or ID). Many electric grippers use a "grip direction" parameter to define whether the target is reached by closing or opening.
- **Part-presence detection**: Use jaw-position feedback or sensors. For external gripping, a closed position much smaller than expected means the part was missed; for internal gripping, an open position that reaches full stroke means the fingers have not encountered the wall.
- **Force control**: Electric grippers with adjustable force limits make it easier to protect thin-walled parts during internal gripping.
- **Approach and insertion**: Program a slow, guided insertion phase for internal gripping, potentially with force or torque monitoring to detect jams.

```mermaid
sequenceDiagram
    participant R as Robot
    participant G as Gripper
    participant P as Part
    R->>P: Move to approach position
    R->>P: Insert fingers into bore (internal) / surround part (external)
    R->>G: Command grip (open for ID / close for OD)
    G->>P: Apply force to contact surface
    G-->>R: Confirm grip (position and force feedback)
    R->>R: Transfer part
    R->>G: Release command
    G-->>R: Confirm release
    R->>P: Retract fingers
```

### Conclusion

External gripping is generally the default for its finger stiffness, versatility, and simplicity, while internal gripping is chosen when the outside of the part must remain free, when parts are nested or tightly spaced, or when the geometry is inherently hollow. The two methods use the same force-closure fundamentals but differ in finger design constraints, wall loading, and access requirements. Selecting between them requires evaluating process needs, part geometry and fragility, required forces, and centering accuracy together.

**Related Topics**

- Three-jaw concentric gripper design
- Expanding mandrel and collet grippers
- Finger pad materials and friction coefficients
- Form closure versus force closure gripping
- Custom finger design and finger stiffness analysis
- Compliance devices and remote center compliance
- Gripping force calculation and safety factors
- Bladder and inflatable grippers
- Gripper fail-safe and holding mechanisms
- Part presence sensing in grippers