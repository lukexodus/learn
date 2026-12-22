## Needle grippers for fabrics and composites

### Overview

A **needle gripper** is a mechanical-penetration end-effector. An array of fine, sharp needles is driven into the surface of a porous, fibrous, or air-permeable material. The needles hold it by friction and mechanical interlock with the fibers, with no sealed surface or adhesive needed. Needle grippers are widely used for:

- Dry fiber textiles (carbon, glass, and aramid woven fabrics, non-crimp fabrics (NCF), and multiaxial fabrics) in composite preform manufacturing
- Technical textiles, nonwovens, felts, and insulation mats
- Open-cell foams and some sandwich core materials
- Cut-ply handling, kitting, stacking, and draping in resin transfer molding (RTM), infusion, and automated preforming lines

Vacuum grippers have difficulty with these materials because air flows through the surface. Needle grippers do not depend on a sealed surface, so they work on air-permeable and rough textures. The trade-off is that they leave small local fiber disturbances, so process planning must account for the pick zone.

**Key Points**

- Holding is achieved by needle-to-fiber friction and interlock, not by pressure differential.
- Needles are commonly inclined and converging so the lifting load increases interlock.
- Pick locations should be chosen with local fiber disturbance in mind (for example in trim allowance).
- Capacity depends strongly on fabric architecture, needle geometry, and penetration depth, so empirical validation is required.
- All numeric ranges in this reference are indicative and vary by manufacturer, material, and design.

### Operating Principle

When the gripper is pressed on the textile, a pneumatic actuator extends the needles through the surface layers. When the load is lifted, each needle snags and wedges fibers. If the needles converge toward each other, the fibers between them are trapped, and lifting increases the clamping effect. Retracting the needles releases the fibers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img">
<title>Needle Gripper Working Principle (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="20" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">Needle Gripper Working Principle (svg_diagram)</text>
<rect x="200" y="50" width="240" height="60" fill="#dfe6ee" stroke="#222222" />
<text x="320" y="85" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">Pneumatic actuator body</text>
<rect x="220" y="110" width="200" height="16" fill="#b8c4d2" stroke="#222222" />
<text x="320" y="122" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Needle carrier</text>
<rect x="190" y="140" width="260" height="8" fill="#9aa7b5" stroke="#222222" />
<rect x="150" y="170" width="340" height="36" fill="#f2d7a0" stroke="#222222" />
<line x1="155" y1="181" x2="485" y2="181" stroke="#8a6d2f" stroke-dasharray="6,3" />
<line x1="155" y1="193" x2="485" y2="193" stroke="#8a6d2f" stroke-dasharray="6,3" />
<line x1="240" y1="126" x2="295" y2="198" stroke="#222222" stroke-width="2.5" />
<line x1="400" y1="126" x2="345" y2="198" stroke="#222222" stroke-width="2.5" />
<line x1="295" y1="198" x2="295" y2="140" stroke="#555555" stroke-dasharray="4,3" />
<text x="277" y="162" font-family="sans-serif" font-size="12" fill="#222222">β</text>
<line x1="510" y1="170" x2="510" y2="198" stroke="#222222" />
<line x1="505" y1="170" x2="515" y2="170" stroke="#222222" />
<line x1="505" y1="198" x2="515" y2="198" stroke="#222222" />
<text x="520" y="188" font-family="sans-serif" font-size="12" fill="#222222">h</text>
<line x1="470" y1="100" x2="470" y2="55" stroke="#222222" stroke-width="2" marker-end="url(#arr)" />
<text x="480" y="80" font-family="sans-serif" font-size="12" fill="#222222">Lift</text>
<text x="20" y="120" font-family="sans-serif" font-size="11" fill="#222222">Needle carrier</text>
<text x="20" y="147" font-family="sans-serif" font-size="11" fill="#222222">Stripper plate</text>
<text x="20" y="192" font-family="sans-serif" font-size="11" fill="#222222">Fabric / preform</text>
<text x="320" y="230" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Inclined, converging needles (angle β from surface normal, penetration depth h)</text>
<text x="320" y="320" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Converging needles wedge fibers between them; the lift load increases interlock.</text>
</svg>

#### Gripping Mechanisms

| Mechanism | Description |
| --- | --- |
| Frictional hold | Fibers press radially against the needle shaft; resistance to pull-out scales with contact length and diameter |
| Mechanical interlock | Inclined needles bear against fibers, so the pull direction is blocked by fiber tows |
| Wedge/pinch effect | Converging needle pairs trap the fiber bundle between them |
| Barb engagement | Notched or barbed needles (similar to felting needles) catch fibers; this raises holding force but also fiber damage and release difficulty |

### Gripper Architecture

#### Main Components

- **Needles**: hardened steel or stainless steel, often with a hard or low-friction coating (coating benefit is [Inference] and depends on the material handled).
- **Needle carrier**: holds the needle pattern and moves relative to the housing.
- **Actuator**: usually a double-acting pneumatic piston that extends and retracts the carrier; electric actuators are used where stroke or speed control is needed.
- **Guide plate**: reduces free needle length, which prevents bending and buckling.
- **Stripper (press-down) plate**: holds the material down during needle retraction so fibers do not follow the needles.
- **Position sensors**: reed or inductive sensors for the extended and retracted end positions.
- **Mounting interface**: typically a robot flange (for example ISO 9409-1) through an adapter.
- **Optional vacuum assist**: supports the ply between needle points or seals coated fabrics (hybrid designs).

#### Common Variants

| Variant | Description | Typical Use |
| --- | --- | --- |
| Actuated straight needles | Needles extend and retract by cylinder | General dry-fabric pick-and-place |
| Fixed needles with stripper | Needles are static; a stripper plate pushes the material off | Compact, simple designs |
| Curved/hooked needles | Needles rotate or curve into the material | Thin or loosely structured textiles |
| Needle-vacuum hybrid | Needles plus suction zones | Large plies, coated or partially sealed materials |
| Modular array/grid | Many independently switched needle modules | Large plies, draping, form-following handling |

### Material Suitability

| Material | Suitability | Notes |
| --- | --- | --- |
| Dry carbon woven fabric | High | Check tow spreading and distortion at needle sites |
| Dry glass fabric | High | Generally tolerant of needle holes |
| Non-crimp fabric (NCF) | High | Needles may enter between stitching; stitch breakage is possible |
| Aramid fabric | Medium | Tough fibers may deflect or dull needles |
| Nonwovens, felts, insulation | High | Naturally compatible |
| Open-cell foam | Medium–High | Check tear-out under dynamic loads |
| Knits | Medium | Risk of snags, ladders, or loop damage |
| Prepreg (tacky resin) | Low–Medium | Resin contamination on needles and fiber disturbance are risks; trial required |
| Coated or laminated fabrics (airbag-type) | Low | Coating damage and leak paths |
| Films, leather, dense cured laminates | Not suitable | Needles cannot penetrate cleanly or leave visible marks |

### Needle Design Parameters

| Parameter | Typical Range [Inference] | Effect |
| --- | --- | --- |
| Diameter $d$ | ~0.3–1.0 mm | Larger values increase stiffness and contact area but also fiber damage |
| Penetration depth $h$ | ~2–10 mm, set per material | Greater depth increases capacity but raises the risk of double-picking plies |
| Inclination angle $\beta$ | ~15°–45° from surface normal | Larger angles increase interlock but reduce effective penetration |
| Number of needles $N$ | ~4–60 per module | Capacity scales with $N$ with a group efficiency below 1 |
| Spacing | Several fabric tow widths | Tight spacing causes group shadowing |
| Tip geometry | Conical, ball-point, trocar | Ball-point tips push fibers aside rather than cutting them |
| Surface finish | Polished, coated | Lower friction aids release but reduces holding force |

Fiber diameters are small (carbon filaments are about 5–7 µm, glass about 10–25 µm) compared with needle diameters. A needle therefore displaces many filaments or tow bundles locally. A round or ball-point tip minimizes breakage compared with a sharp cutting tip.

### Holding Force Model

The following is a simplified, idealized model for early sizing. Real capacity must be established by pull-out tests on the actual material.

For one needle inclined at angle $\beta$ to the surface normal and inserted to normal depth $h$, the length embedded in the material is:

$$L_{in} = \frac{h}{\cos\beta}$$

The axial friction capacity, with $\mu$ the friction coefficient and $p_r$ the effective radial fiber contact pressure (empirical, usually unknown), is:

$$f_{ax} = \mu\, p_r\, \pi\, d\, L_{in}$$

A vertical lift load $F$ on the needle has an axial component $F\cos\beta$. Ignoring bearing against fibers, the single-needle vertical capacity is:

$$F_{v,max} \approx \frac{f_{ax}}{\cos\beta}$$

For $N$ needles with group efficiency $\eta \le 1$ (accounting for overlap, fiber crowding, and uneven load sharing):

$$F_{total} = \eta\, N\, F_{v,max}$$

The required holding force for a ply of mass $m$ under maximum acceleration $a$, with safety factor $S$, is:

$$F_{req} = S\, m\,(g + a)$$

Rearranging gives the minimum needle count:

$$N \ge \frac{F_{req}}{\eta\, F_{v,max}}$$

[Inference] $\mu$ and $p_r$ depend on fabric architecture, fiber type, sizing/binder, humidity, and needle surface; the model above captures trends only. Use measured per-needle holding force $f_n$ with a statistical design value such as:

$$F_{allow} = \bar{f}_n - k\,\sigma_{f}$$

where $\bar{f}_n$ is the mean, $\sigma_f$ the standard deviation, and $k$ a coverage factor chosen per risk tolerance (for example 3).

#### Needle Buckling During Insertion

A needle driven into the material must not buckle. With Young's modulus $E$, second moment of area $I=\pi d^4/64$, free (unguided) length $L$, and end-condition factor $K$ (2.0 for a cantilever):

$$P_{cr} = \frac{\pi^2 E I}{(K L)^2}$$

Guide plates shorten $L$ and raise the buckling margin considerably.

### Pick-and-Place Cycle

```mermaid
flowchart TD
    A["Approach pick pose"] --> B["Contact: stripper plate touches ply"]
    B --> C["Extend needles"]
    C --> D{"Extended sensor reached?"}
    D -- No --> F["Fault: retract and retry"]
    D -- Yes --> E["Dwell and lift"]
    E --> G{"Lift check passed?"}
    G -- No --> F
    G -- Yes --> H["Transport"]
    H --> I["Place on tool surface"]
    I --> J["Hold down with stripper and retract needles"]
    J --> K{"Retracted sensor reached?"}
    K -- No --> F
    K -- Yes --> L["Depart and repeat"]
```

#### Key Cycle Considerations

1. **Pre-contact**: Keep the stripper plate parallel to the ply and apply light pressure so the ply does not move during insertion.
2. **Insertion**: Throttle needle speed so fibers are displaced rather than torn.
3. **Dwell**: Allow a short pause so engagement stabilizes before lifting.
4. **Lift check**: Use a force/torque sensor or robot payload check to confirm the ply is held.
5. **Release**: Press the stripper onto the surface while the needles retract, then lift away.

### Multi-Needle Layout and Pick Planning

- Distribute modules to limit sagging and edge curl for large flexible plies; the number of grippers is often governed by drape and edge control rather than weight.
- Place needle clusters near the centroid and along edges, but keep some distance from the cut edge to avoid fiber pull-out.
- Position pick zones in trim allowance or non-structural areas where practical.
- Pick across the tow direction pattern so a lateral pull does not slide tows out of the weave.
- For picking a single ply from a stack, limit penetration depth to roughly the thickness of one ply, and add a weight or vision check to detect double picks.

### Example

The following calculation sizes a needle gripper for a dry carbon fabric ply and checks the cylinder force and needle buckling margin. The per-needle holding force of 0.5 N and group efficiency of 0.7 are illustrative assumptions and must be replaced with pull-out test data.

```python
import math

G = 9.81

def required_hold_force(mass_kg, accel_ms2, safety):
    """Total vertical holding force required (N)."""
    return safety * mass_kg * (G + accel_ms2)

def needles_required(f_req, f_needle, eta_group):
    """Minimum needle count for a given requirement."""
    return math.ceil(f_req / (f_needle * eta_group))

def cylinder_force(bore_mm, pressure_bar, efficiency=0.85):
    """Theoretical extend force of a pneumatic cylinder (N)."""
    area = math.pi * (bore_mm / 1000.0) ** 2 / 4.0
    return pressure_bar * 1e5 * area * efficiency

def euler_buckling_load(d_mm, free_len_mm, e_gpa=200.0, k=2.0):
    """Euler buckling load of a round needle (N)."""
    d = d_mm / 1000.0
    length = free_len_mm / 1000.0
    inertia = math.pi * d ** 4 / 64.0
    return math.pi ** 2 * (e_gpa * 1e9) * inertia / (k * length) ** 2

ply_len, ply_wid, areal_density = 0.60, 0.40, 300.0  # m, m, g/m^2
mass = ply_len * ply_wid * areal_density / 1000.0

f_req = required_hold_force(mass, accel_ms2=5.0, safety=3.0)
n = needles_required(f_req, f_needle=0.5, eta_group=0.7)
f_cyl = cylinder_force(bore_mm=20, pressure_bar=6.0)
p_cr = euler_buckling_load(d_mm=0.8, free_len_mm=20.0)

print(f"Ply mass: {mass:.4f} kg")
print(f"Required holding force: {f_req:.2f} N")
print(f"Needles required: {n}")
print(f"Cylinder force: {f_cyl:.1f} N")
print(f"Needle Euler buckling load: {p_cr:.1f} N")
```

**Output**

```text
Ply mass: 0.0720 kg
Required holding force: 3.20 N
Needles required: 10
Cylinder force: 160.2 N
Needle Euler buckling load: 24.8 N
```

**Interpretation**

- Weight alone requires only about 10 needles, so the force budget is small.
- In practice a $0.6 \times 0.4$ m flexible ply would use several modules (for example four or more) to control drape and edge lift, which raises the actual needle count.
- The cylinder force is shared across all needles; confirm that the insertion force per needle stays well below the buckling load (here about 24.8 N for a 0.8 mm needle with 20 mm free length).

### Control and Integration

#### Pneumatic Circuit

- A 5/2 or 5/3 valve drives the double-acting cylinder.
- Meter-out flow controls set the insertion and retraction speeds.
- Reed or inductive sensors confirm the extended and retracted end positions.
- A pressure switch can monitor supply pressure.
- A defined loss-of-air behavior (spring return or hold position) must be chosen deliberately; it determines whether the part is retained or released if supply pressure is lost.

#### Sequence Logic (IEC 61131-3 Structured Text)

```iecst
FUNCTION_BLOCK FB_NeedleGripper
VAR_INPUT
    xGrip        : BOOL;   // TRUE = request needles extended
    xReset       : BOOL;   // fault reset
    xNeedlesOut  : BOOL;   // sensor: needles fully extended
    xNeedlesIn   : BOOL;   // sensor: needles fully retracted
    tMoveTimeout : TIME := T#1S;
END_VAR
VAR_OUTPUT
    xValveExtend  : BOOL;
    xValveRetract : BOOL;
    xGripped      : BOOL;
    xReleased     : BOOL;
    xFault        : BOOL;
END_VAR
VAR
    iState  : INT := 0;    // 0 released, 1 extending, 2 gripped, 3 retracting, 9 fault
    tonMove : TON;
END_VAR

tonMove(IN := (iState = 1) OR (iState = 3), PT := tMoveTimeout);

CASE iState OF
    0:  // released
        xValveExtend := FALSE;
        xValveRetract := TRUE;
        xGripped := FALSE;
        xReleased := xNeedlesIn;
        IF xGrip AND xNeedlesIn THEN
            iState := 1;
        END_IF

    1:  // extending
        xValveRetract := FALSE;
        xValveExtend := TRUE;
        xReleased := FALSE;
        IF xNeedlesOut THEN
            iState := 2;
        ELSIF tonMove.Q THEN
            iState := 9;
        END_IF

    2:  // gripped
        xGripped := TRUE;
        IF NOT xGrip THEN
            iState := 3;
        END_IF

    3:  // retracting
        xGripped := FALSE;
        xValveExtend := FALSE;
        xValveRetract := TRUE;
        IF xNeedlesIn THEN
            iState := 0;
        ELSIF tonMove.Q THEN
            iState := 9;
        END_IF

    9:  // fault: retract and wait for reset
        xValveExtend := FALSE;
        xValveRetract := TRUE;
        xGripped := FALSE;
        IF xReset AND xNeedlesIn THEN
            iState := 0;
        END_IF
END_CASE

xFault := (iState = 9);
```

The robot program should only command extension while the stripper plate is in contact with the ply, and only command retraction after the part is positioned on the tool surface.

#### Grip Verification

End-position sensors confirm needle motion, not engagement in the fabric. Use an additional check such as:

- a lift-and-verify move with a force/torque sensor or robot payload estimation,
- a weight or vision check for double picks,
- a capacitive or inductive part-present sensor where the material allows (carbon is electrically conductive).

### Effect on Composite Quality

Needle penetration creates local fiber displacement, which can appear as:

- small gaps or resin-rich channels after infusion,
- local waviness or misalignment around needle sites,
- broken filaments in tight weaves,
- stitch breakage in NCF.

**Mitigation strategies**

- Choose the smallest diameter and shallowest depth that meet the holding requirement.
- Use ball-point or round tips on weaves with tight filament spacing.
- Place pick points in trim allowance or non-critical zones.
- Qualify the process with coupon testing; for example, compare tensile and compression properties of panels made with and without needle handling (for example ASTM D3039 tensile testing), and inspect with microscopy or CT where needed.

[Inference] The knockdown on mechanical properties is typically small when pick zones are confined to trim areas, but the actual effect depends on the layup, fiber architecture, and loading, and must be verified per application.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Ply drops during transport | Insufficient needle count, depth, or angle; wet/lubricated fibers | Increase needle count or depth; add grippers; verify pull-out data |
| Ply sticks to needles on release | No stripper or insufficient hold-down; barbed needles | Add or increase stripper pressure; use smooth needles; slow the retraction |
| Double pick (extra plies lifted) | Needles too long or too deep | Reduce depth; use steeper tip angle or shorter needles |
| Visible fiber damage or distortion | Needle too large or sharp; high insertion speed | Use ball-point tips; reduce speed; reduce diameter |
| Needle bending or breakage | Misalignment, hard contact with the tool surface, buckling | Add guide plate; check stroke and clearance; add compliance |
| Reduced holding over time | Worn or dulled tips; resin or sizing contamination | Inspect, clean, and replace needles on a schedule |
| Fiber pull-out at the ply edge | Needles too near the edge | Move needles inward from the cut edge |
| Inconsistent grip across batches | Material variation (binder, sizing, humidity) | Re-validate per material batch; adjust parameters |

### Safety Considerations

- Needles are a puncture hazard to operators during setup, tool change, and maintenance. Use guards, covers, and a defined safe state with needles retracted when idle.
- Perform a risk assessment per ISO 12100 and ISO 10218-2 for robot cells. Sharp end-effectors are a particular concern in collaborative operation; refer to ISO/TS 15066 and perform application-specific validation.
- Define loss-of-air behavior: retracted needles release the load (drop hazard); locked needles retain it (but the part cannot be freed without maintenance action).
- Follow ISO 4414 for pneumatic system safety.
- Use protective covers when storing and transporting grippers.

### Maintenance and Wear

- Inspect needles regularly for burrs, bending, dulling, and contamination.
- Replace needles as a set where practical so holding force remains uniform.
- Carbon and glass fibers are abrasive, and needle wear rate depends on the handled material and cycle count [Inference]; define the replacement interval from trend data, such as a measured drop in holding force.
- Clean resin, sizing, and fiber residue from needle shafts and guide holes.
- Check guide plate and carrier alignment and the stripper plate flatness.

### Validation Testing

A basic pull-out test rig consists of a load cell, a fixed sample clamp, a needle module, and a linear axis that pulls the module away at a controlled speed.

**Suggested procedure**

1. Condition the material samples (humidity and temperature affect friction).
2. Mount the sample flat with its fiber orientation recorded.
3. Insert the needles using the production cycle parameters.
4. Pull at a constant rate and record the peak and plateau force.
5. Repeat for each factor combination (diameter, angle, depth, needle count, spacing, material).
6. Compute $\bar{f}_n$ and $\sigma_f$ for use in the design allowable.
7. Inspect the needle sites visually or by microscope for fiber damage.

**Design of experiments factors**

| Factor | Levels (example) |
| --- | --- |
| Needle diameter | 0.5, 0.8 mm |
| Inclination angle | 20°, 30°, 40° |
| Penetration depth | 3, 5, 8 mm |
| Fabric type | Woven, NCF |
| Pull direction | Vertical, lateral |

### Comparison with Other Surface Grippers for Fabrics

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Needle gripper | Mechanical penetration of fibers | Works on porous, air-permeable materials; strong hold | Leaves needle marks; unsuitable for films and dense laminates |
| Vacuum (suction cups, high-flow) | Pressure differential | Non-invasive on sealed surfaces | Leaks through porous textiles; needs high flow |
| Bernoulli (non-contact) | Airflow-generated low pressure | Gentle, non-contact | Limited holding force; sensitive to porosity |
| Electroadhesion | Electrostatic attraction | Works on some thin or flexible materials | Dependent on material dielectric and moisture; conductive carbon fabrics need evaluation |
| Cryogenic (ice) gripper | Freezing a moisture film to bond | No mechanical marks | Needs moisture and cooling; thermal cycle time |
| Dry adhesive (microstructured) | Van der Waals adhesion | Clean, residue-free on smooth surfaces | Poor on rough or fibrous textiles |

```mermaid
flowchart TD
    S["Start: material to handle"] --> Q1{"Surface air-permeable or porous?"}
    Q1 -- No --> V["Vacuum suction cups likely sufficient"]
    Q1 -- Yes --> Q2{"Needle marks acceptable?"}
    Q2 -- No --> A["Consider cryogenic, electroadhesion, or high-flow vacuum"]
    Q2 -- Yes --> Q3{"Pick zone in trim or non-critical area?"}
    Q3 -- No --> B["Reduce needle size and depth, validate quality, or choose another gripper"]
    Q3 -- Yes --> N["Needle gripper recommended"]
```

### Advanced Configurations

- **Needle-vacuum hybrids** use suction to support the ply between needle points and to flatten edges.
- **Modular needle grids** with individually switched modules can adapt to ply outline and enable draping motions.
- **Adjustable-pitch needle fields** allow different ply sizes on one tool.
- **Sensorized needle modules** integrate force or position monitoring per module to detect poor engagement.
- **Draping end-effectors** use needle modules on articulated arms to apply shear and form the ply over a 3D tool surface.

### Conclusion

Needle grippers provide a robust, vacuum-independent way to handle dry fabrics, nonwovens, and similar porous materials in composite manufacturing. Their performance depends on a combination of needle diameter, angle, depth, count, and the fabric architecture. A reliable design therefore pairs a first-pass analytical estimate with pull-out testing, controlled pick locations, a stripper mechanism for clean release, grip verification, and a well-defined safety concept. Quality impact on the final part must be qualified for each application.

**Related Topics**

- Pull-out testing and statistical design allowables for textile grippers
- Vacuum and high-flow gripper design for porous materials
- Cryogenic (ice) grippers for textile handling
- Electroadhesion grippers for flexible sheets
- Gecko-inspired and microstructured dry adhesive grippers
- Preform draping and automated ply stacking cells
- Pneumatic actuator selection and valve circuits for end-effectors
- Collaborative-robot safety for sharp end-effectors (ISO 10218, ISO/TS 15066)
- Force/torque grip verification and double-pick detection
- Composite quality inspection (microscopy, CT, coupon testing)