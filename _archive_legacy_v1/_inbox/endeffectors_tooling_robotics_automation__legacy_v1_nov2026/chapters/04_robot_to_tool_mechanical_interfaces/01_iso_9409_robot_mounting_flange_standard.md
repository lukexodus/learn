## ISO 9409 Robot Mounting Flange Standard

ISO 9409 is the international standard family for the **mechanical interface between a manipulating industrial robot and its end-effector**. It defines the bolt pattern, centering feature, and orientation pin of the flange on the last robot axis. Any tool built to the same designation therefore bolts onto any robot built to that designation, whatever the manufacturer. Grippers, force/torque sensors, tool changers, welding torches, and adapter plates all rely on this interface.

### Scope and Structure of the Standard

The standard is published in two parts under the general title *Manipulating industrial robots — Mechanical interfaces*.

| Part | Title (short) | Interface type | Typical use |
| --- | --- | --- | --- |
| ISO 9409-1 | Plates | Flat flange with a centering feature, threaded holes, and a dowel pin hole | The dominant interface on modern robots, cobots, and tooling |
| ISO 9409-2 | Shafts | Cylindrical shaft with a key | Legacy or light-duty tools |

The standard standardizes **geometry only**: diameters, hole counts, thread sizes, and tolerances. It does not specify payload, torque, or moment ratings. Those come from the robot manufacturer, the tool manufacturer, the material, and the fasteners.

Edition numbers and detailed dimensions are version-dependent. Check the current edition of ISO 9409-1 and ISO 9409-2 before releasing a drawing for manufacture.

**Key Points**

- ISO 9409-1 is a *geometric* interoperability standard, not a load-rating standard.
- The designation string encodes the pitch circle diameter, the number of threaded holes, and the thread size.
- A centering feature gives radial location, a dowel pin gives angular (clocking) location, and the bolts supply clamping force.
- Robot flange and tool flange are mating counterparts with complementary geometry.

### Designation Scheme

An ISO 9409-1 interface is identified by a string of the form:

```plaintext
ISO 9409-1-<d1>-<n>-M<thread>
```

| Field | Meaning | Example (`50-4-M6`) |
| --- | --- | --- |
| `d1` | Pitch circle diameter (PCD) of the threaded holes, in mm | 50 mm |
| `n` | Number of threaded holes | 4 |
| `M<thread>` | Metric thread size of the holes | M6 |

Some catalogs write the decimal with a comma (`31,5`) and some insert a form letter (for example `9409-1-A-50`). Both appear in practice, as in `ISO 9409-1-31,5-4-M5` versus `ISO 9409-1-31.5-4-M5`.

### Flange Geometry

A Part 1 flange consists of five functional features:

1. **Mounting face.** A flat, perpendicular face that carries axial and moment loads through friction.
2. **Centering feature.** A spigot on one side and a mating recess on the other, giving radial location to a close (H7-type) fit. In the common 50-4-M6 pattern the centering diameter is Ø31.5 mm.
3. **Threaded holes.** `n` holes of the stated thread, equally spaced on the PCD.
4. **Positioning (dowel) pin hole.** A reamed hole, typically H7, that fixes rotational orientation. This matters for tool alignment, cable routing, and repeatable tool-center-point (TCP) calibration.
5. **Outer diameter.** The overall flange envelope. For the 50-4-M6 pattern it is Ø63 mm.

A published wrist drawing for this designation shows the Ø31.5 centering diameter, the Ø63 outer diameter, and four holes at 90° spacing offset by 45°. [marginallyclever](https://www.marginallyclever.com/wp-content/uploads/2020/06/Wrist-DIN-EN-ISO-9409-1-50-4-M6-Drawing-v3.pdf)

#### Common Designations

The designations below are all in industrial use. Tool changer catalogs list interfaces such as 31.5-4-M5, 40-4-M6, 63-4-M6, 80-6-M8, 125-11-M10, and 160-11-M10 or M12. They also list 100-6-M8. [staubli](https://www.staubli.com/cz/en/fluid-connectors/products/robotic-tool-changers/model-overview.html)[staubli](https://www.staubli.com/bg/en/fluid-connectors/products/robotic-tool-changers/model-overview.html)

| Designation | PCD $d_1$ (mm) | Holes | Thread | Centering Ø (mm) |
| --- | --- | --- | --- | --- |
| ISO 9409-1-31.5-4-M5 | 31.5 | 4 | M5 | 20 [Inference] |
| ISO 9409-1-40-4-M6 | 40 | 4 | M6 | 25 [Inference] |
| ISO 9409-1-50-4-M6 | 50 | 4 | M6 | 31.5 |
| ISO 9409-1-63-4-M6 | 63 | 4 | M6 | 40 [Inference] |
| ISO 9409-1-80-6-M8 | 80 | 6 | M8 | 50 [Inference] |
| ISO 9409-1-100-6-M8 | 100 | 6 | M8 | 63 [Inference] |
| ISO 9409-1-125-11-M10 | 125 | 11 | M10 | 80 [Inference] |
| ISO 9409-1-160-11-M10 | 160 | 11 | M10 (M12 variant listed) | 100 [Inference] |

Only the 50 → 31.5 centering diameter is confirmed in the sources inspected. The other centering diameters follow the standard's preferred-number progression and **must be verified against the standard's dimension tables** before design use. Large sizes use a non-uniform hole pattern (for example 11 holes), so their layout cannot be derived from simple equal spacing.

#### Face View of the 50-4-M6 Flange

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 520" width="520" height="520" role="img" font-family="sans-serif" font-size="12">
<text x="260" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">ISO 9409-1-50-4-M6 Flange Face View (svg_diagram)</text>
<line x1="60" y1="240" x2="460" y2="240" stroke="currentColor" stroke-width="0.6" stroke-dasharray="10 3 2 3" />
<line x1="260" y1="95" x2="260" y2="385" stroke="currentColor" stroke-width="0.6" stroke-dasharray="10 3 2 3" />
<circle cx="260" cy="240" r="126" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="260" cy="240" r="100" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<circle cx="260" cy="240" r="63" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="330.7" cy="169.3" r="12" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="189.3" cy="169.3" r="12" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="189.3" cy="310.7" r="12" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="330.7" cy="310.7" r="12" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="260" cy="140" r="12" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<text x="260" y="425" text-anchor="middle" fill="currentColor">Outer circle: Ø63 mm | Dashed circle: Ø50 mm PCD | Inner circle: Ø31.5 mm centering feature</text>
<text x="260" y="446" text-anchor="middle" fill="currentColor">4 open circles: M6 threaded holes, spaced 90° apart, offset 45° from the pin axis</text>
<text x="260" y="467" text-anchor="middle" fill="currentColor">1 shaded circle: Ø6 H7 dowel pin hole (angular position per the standard drawing)</text>
<text x="260" y="495" text-anchor="middle" fill="currentColor" font-style="italic">Schematic, approximately 4 px per mm</text>
</svg>

#### Positioning Pin

The dowel pin removes the rotational ambiguity that the 4-bolt (or 6-bolt) pattern would otherwise leave. Pin diameter scales with flange size. For example, flange adapters for the 31.5-4-M5 and 50-4-M6 interfaces use 3 mm and 6 mm positioning pins respectively. Pin sizes for other designations are not covered here. Take them from the standard or the robot's documentation. [orientalmotor](https://www.orientalmotor.com/products/pdfs/opmanuals/HL-17227E.pdf)

A representative real-world implementation is a force/torque sensor whose tool side has a 50 mm bolt circle, M6 threaded holes, and an H7 indexing hole for a 6 mm dowel pin, matching ISO 9409-1-50-4-M6. [robotiq](https://assets.robotiq.com/website-assets/support_documents/document/online/FT_Sensor_Instruction_Manual_Web_20190322.zip/FT_Sensor_Instruction_Manual_Web/Content/Specifications.htm)

### Forms and Variants

Catalogs and CAD libraries often carry form letters such as "A" in `9409-1-A-50`. The standard distinguishes forms by their centering-feature arrangement. The exact letter-to-feature mapping (spigot versus recess) should be taken from the standard itself [Unverified]. Practical consequences:

- Gender convention (which side carries the spigot) varies between robot and tool vendors, so check both flange drawings before ordering.
- Non-ISO "near-compatible" patterns exist. One example is an adapter that adds a second pin circle, such as an adapter plate with a 63 mm PCD for four M6 screws and a 61.4 mm PCD for two M6 indexing pins. Vendor-specific patterns of this kind are not ISO 9409-1 conformant. [robotiq](https://assets.robotiq.com/website-assets/support_documents/document/online/Hand-E_Instruction_Manual_Web_20190306.zip/Hand-E_Instruction_Manual_Web/Content/8.%20Spare%20Parts,%20Kits%20and%20Accessories.htm)

### ISO 9409-2 (Shafts)

Part 2 defines a cylindrical shaft interface with a keyway, retained axially by a clamping or set-screw arrangement. It is applied to light tools and older robots. It gives lower torsional stiffness, no standardized clocking pin, and weaker moment capacity than the flange plate. It appears far less often than Part 1 on current equipment. Dimensions should be taken from the standard.

### Who Uses the Interface

Many collaborative and industrial robots expose an ISO 9409-1-50-4-M6 tool flange. Examples include Universal Robots UR3e through UR16e and several Yaskawa models. Cobot flanges from Universal Robots, Franka, and AUBO follow the same pattern. Check the manufacturer's current mechanical drawing, because variants exist between product lines. [graspmonkey](https://www.graspmonkey.de/en/blogs/news/iso-9409-1-die-schnittstelle-zwischen-roboter-und-werkzeug)[researchgate](https://www.researchgate.net/figure/The-flanges-of-a-few-collaborative-robots-following-ISO-9409-1-50-4-M6-standard-a_fig4_380279452)

### Load Transfer Through the Joint

The flange is a bolted, friction-grip joint. The centering feature and dowel pin set the position, but under normal operation the bolt preload transmits the loads.

**Bolt preload from tightening torque** (simplified):

$$F_i = \frac{T}{K\,d}$$

where $T$ is tightening torque, $d$ is the nominal bolt diameter, and $K \approx 0.2$ is a typical nut factor. $K$ varies with lubrication and surface condition.

**Torsional slip capacity** about the flange axis (friction only):

$$T_{slip} = \mu \, n \, F_i \, \frac{d_1}{2}$$

where $\mu$ is the friction coefficient between faces, $n$ is the bolt count, and $d_1$ is the PCD. A design safety factor of 2 or more is normal. This model ignores the contribution of dowel pins and centering fits, and it assumes the clamp force is not relieved by external tilting moments or axial pull. Joints with high tilting moments should be checked with a rigorous method such as VDI 2230 or FEA.

**Worked Example**

For an ISO 9409-1-50-4-M6 joint with M6 screws tightened to 9 N·m, $\mu = 0.15$, and $K = 0.2$:

$$F_i = \frac{9}{0.2 \times 0.006} = 7500\ \text{N per bolt}$$



$$T_{slip} = 0.15 \times 4 \times 7500 \times 0.025 = 112.5\ \text{N·m}$$

For reference, an M6 class 8.8 screw has a tensile stress area of about 20.1 mm² and a proof strength of about 580 MPa, giving a proof load near 11.7 kN. A 7.5 kN preload is therefore roughly 64% of proof. These figures are illustrative. Use the torque and screw grade specified by the robot manufacturer, because behavior varies with materials, lubrication, and coatings.

### Interface Stack and Selection Workflow

```mermaid
flowchart LR
    R["Robot wrist flange<br/>ISO 9409-1-50-4-M6"] --> A["Adapter plate<br/>(only if patterns differ)"]
    A --> S["F/T sensor<br/>(optional)"]
    S --> C["Tool changer<br/>master side"]
    C --> T["Tool changer<br/>tool side"]
    T --> G["Gripper / end-effector"]
```

```mermaid
flowchart TD
    A["Read robot flange designation<br/>from manufacturer drawing"] --> B{"Tool flange has<br/>identical designation?"}
    B -- Yes --> C["Check gender: spigot vs recess,<br/>pin Ø and clocking"]
    B -- No --> D["Design or buy an adapter plate"]
    D --> E["Check added mass, offset,<br/>and stiffness loss"]
    C --> F["Verify payload and moment<br/>against robot rating"]
    E --> F
    F --> G["Specify screws, grade,<br/>torque, and locking method"]
    G --> H["Re-measure TCP and payload<br/>in the robot controller"]
```

### Adapter Plate Design Guidelines

When a tool and robot use different designations, an adapter plate bridges them. Adapter plates add mass, lever arm, and compliance, so keep them as thin and light as the joint loads allow.

- **Material.** Aluminum alloys (6061/7075) for lightweight designs and hardened steel for high-load or wear-prone joints.
- **Thickness.** Choose it for bolt-thread engagement and stiffness. A common rule is at least 1 to 1.5 × the thread diameter of engagement in a threaded hole.
- **Pin fit.** Ream the dowel hole to H7 and use pins in a locational fit. Avoid press-fitting pins into soft aluminum without a steel bushing, because repeated assembly wears the hole.
- **Tolerance stack.** Locate the centering and pin features from a single datum set. Large stack-ups degrade repeatability when tools are swapped.
- **Mass and center of gravity.** Include the adapter in the payload mass and center-of-gravity (CoG) data entered in the controller.
- **Cable and air routing.** Route services through the flange bore when its diameter allows, and keep the pin position consistent so hoses and cables always exit on the same side.

### Mounting Procedure

1. Clean both faces and remove burrs, paint, or oil from the mating surfaces. A contaminated face lowers $\mu$ and the slip capacity.
2. Check the dowel pin and centering feature for damage.
3. Engage the centering feature and insert the dowel pin before any screw.
4. Install the screws finger-tight in a cross pattern.
5. Tighten in two or three passes to the specified torque, working in a star or diagonal sequence.
6. Mark the screws with a torque stripe so loosening is visible during maintenance.
7. In the robot controller, enter the tool's mass, CoG, and TCP, then verify the TCP with a calibration routine.

Where vibration is significant, use the screw locking method the manufacturer recommends (for example, medium-strength thread-locking adhesive or wedge-locking washers). Suitability is application-dependent.

### Inspection and Verification

Typical checks on a new tool flange or adapter plate:

- Pitch circle diameter and hole positions, measured on a coordinate measuring machine (CMM).
- Centering diameter and fit, checked with a plug/ring gauge or CMM.
- Perpendicularity and flatness of the mounting face.
- Dowel hole diameter and position relative to the centering axis.
- Thread quality, checked with a go/no-go gauge.

### Practical Example: Parsing a Designation and Generating the Hole Layout

The script below parses a designation string, produces hole coordinates for uniformly spaced patterns, and estimates joint slip torque. The pin angle is taken as a parameter because the angular position should be confirmed against the standard's drawing or the robot's CAD model [Unverified].

```python
import math
import re

PATTERN = re.compile(
    r"^ISO 9409-1-(?P<pcd>\d+(?:[.,]\d+)?)-(?P<n>\d+)-M(?P<thread>\d+)$"
)

def parse_designation(text):
    m = PATTERN.match(text.strip())
    if not m:
        raise ValueError(f"Not an ISO 9409-1 designation: {text!r}")
    pcd = float(m["pcd"].replace(",", "."))
    return pcd, int(m["n"]), int(m["thread"])

def hole_layout(pcd_mm, n_holes, first_hole_deg=45.0, pin_deg=90.0):
    if n_holes > 6:
        raise NotImplementedError("Non-uniform patterns: use the standard drawing")
    r = pcd_mm / 2.0
    holes = []
    for k in range(n_holes):
        a = math.radians(first_hole_deg + k * 360.0 / n_holes)
        holes.append((r * math.cos(a), r * math.sin(a)))
    p = math.radians(pin_deg)
    return holes, (r * math.cos(p), r * math.sin(p))

def bolt_preload_n(torque_nm, thread_mm, k=0.2):
    return torque_nm / (k * thread_mm / 1000.0)

def slip_torque_nm(n, preload_n, mu, pcd_mm):
    return mu * n * preload_n * (pcd_mm / 2.0) / 1000.0

designation = "ISO 9409-1-50-4-M6"
pcd, n, thread = parse_designation(designation)
holes, pin = hole_layout(pcd, n)
f = bolt_preload_n(9.0, thread)
t = slip_torque_nm(n, f, 0.15, pcd)

print(f"Designation: {designation}")
print(f"PCD: {pcd:.1f} mm, holes: {n}, thread: M{thread}")
for i, (x, y) in enumerate(holes, 1):
    print(f"Hole {i}: ({x:.3f}, {y:.3f})")
print(f"Pin: ({pin[0]:.3f}, {pin[1]:.3f})")
print(f"Preload per bolt: {f:.0f} N")
print(f"Slip torque: {t:.1f} N·m")
```

**Output**

```plaintext
Designation: ISO 9409-1-50-4-M6
PCD: 50.0 mm, holes: 4, thread: M6
Hole 1: (17.678, 17.678)
Hole 2: (-17.678, 17.678)
Hole 3: (-17.678, -17.678)
Hole 4: (17.678, -17.678)
Pin: (0.000, 25.000)
Preload per bolt: 7500 N
Slip torque: 112.5 N·m
```

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming "same PCD" means compatible | Wrong thread, centering, or pin size | Match the full designation and check drawings |
| Omitting the dowel pin | Tool rotates slightly under load; TCP drifts | Always install the pin; re-verify TCP |
| Over-torquing or using the wrong screw grade | Stripped threads or flange distortion | Follow the manufacturer's torque and grade |
| Ignoring adapter mass and offset | Payload overload, reduced accuracy | Add adapter to payload data; model the offset |
| Mixing gender conventions | Parts do not mate | Check spigot/recess on both sides |
| Dirty or painted faces | Lower friction, joint slip | Clean faces; keep them bare |
| Treating the flange as the payload limit | Overload of wrist axes | Use the robot's rated payload and moment limits |

### Related Standards

- **ISO 9409-2**: shaft interface (see above).
- **ISO 11593**: automatic end effector exchange systems (tool changers), which are typically built to attach to ISO 9409-1 flanges. Verify the current edition and scope.
- **ISO 8373**: robot vocabulary, including end-effector and mechanical interface definitions.
- **ISO 10218-1/-2** and **ISO/TS 15066**: robot and collaborative robot safety, which govern the tooling hazards that the mounted end-effector introduces.
- **VDI 2230**: systematic calculation of highly stressed bolted joints, useful for the flange joint.

**Conclusion**

ISO 9409-1 is the common mechanical language of robot tooling. Its designation string (`d1`-`n`-`M<thread>`) identifies the pattern, and the centering feature and dowel pin locate the tool. Bolt preload carries the load through friction. Interchangeability depends on matching the full designation and its detail features, not just the bolt circle. Load capacity must always be checked separately against the robot, the tool, and the bolted-joint design.

**Related Topics**

- ISO 9409-2 shaft interface details
- Bolted joint analysis for tool flanges (VDI 2230)
- Automatic tool changers and their master/tool-side interfaces
- Adapter plate design and tolerance stack-up
- Force/torque sensor mounting and payload compensation
- TCP calibration and payload identification
- Quick-change couplings for collaborative robots
- Robot wrist load ratings and moment limits