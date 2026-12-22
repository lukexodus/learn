## Mounting Standards and Flange Interfaces


### Overview

A **mounting interface** (or **mechanical interface**) is the standardized physical connection between a robot's final link (the wrist) and the end effector. The **flange** is the machined face at the end of the robot arm that defines this connection through its diameter, bolt pattern, locating feature, and surface geometry. Standardizing the interface lets grippers, tool changers, sensors, and process tools from different suppliers mount on robots from different manufacturers with predictable fit, alignment, and load transfer.

The interface serves four functions simultaneously:

- **Structural:** transfers payload, moment, torque, and process loads between tool and robot.
- **Locational:** repeatably positions the tool relative to the robot's flange frame, which is the origin of the tool center point (TCP) transform chain.
- **Utility:** in many designs, passes through or routes compressed air, vacuum, electrical power, signals, and fieldbus.
- **Safety and serviceability:** defines how the tool is retained, how it is released, and how it is protected from overload.

**Key Points**

- The most widely used standard for the robot-side flange is **ISO 9409-1** (manipulating industrial robots, mechanical interfaces, Part 1: plates). Other parts of the ISO 9409 family address shafts, and some robot manufacturers use proprietary or modified patterns, so compatibility must always be verified against the robot's documentation.
- A flange pattern specifies a **pitch circle diameter (PCD)**, bolt count and thread size, a **locating (centering) feature** such as a spigot or pin bore, and one or more **dowel pin holes** for angular orientation.
- Mounting accuracy depends on the **fit class of the centering feature**, **dowel pin tolerance**, **flatness and perpendicularity** of the mating faces, and **bolt preload**.
- The interface is part of the load path, so bolt sizing, preload, and joint design must be checked against the combined axial, shear, moment, and torsional loads.
- Adapter plates are common and bridge a standard flange to a tool changer, sensor, or tool. Each additional plate adds mass, flange-to-TCP distance, and tolerance stack-up.

### Standards Landscape

| Standard / Document | Scope | Notes |
| --- | --- | --- |
| **ISO 9409-1** | Mechanical interface, plate type, for manipulating industrial robots | Defines flange diameter series, PCD, bolt pattern, centering feature, dowel pin positions. Verify the current edition. |
| **ISO 9409-2** | Mechanical interface, shaft type | Used for shaft-type wrist connections. Verify applicability and the current edition. |
| **ISO 9283** | Performance criteria and test methods for manipulating industrial robots | Relevant to accuracy and repeatability, which govern what the interface must preserve. |
| **ISO 10218-1/-2** | Safety requirements for industrial robots and robot systems | Covers hazards such as tool drop and mechanical retention. |
| **ISO/TS 15066** | Collaborative robot operation | Tool geometry, sharp edges, and pinch points at the interface matter for collaborative use. |
| **ISO 13849-1 / IEC 62061** | Safety-related control systems | Applies if tool presence or lock state is part of a safety function. |
| **ISO 262 / ISO 724 / ISO 898-1** | Metric thread series, basic dimensions, and fastener mechanical properties | Used when specifying and verifying fasteners. |
| **ISO 2768 / ISO 286** | General tolerances, limits and fits | Used to specify centering feature fits. |
| **ISO 1101 / ASME Y14.5** | Geometrical product specification (GD&T) | Used to specify flatness, perpendicularity, position of bolt patterns. |
| **Manufacturer interface drawings** | Robot-specific flange definition | Authoritative for the particular robot, including any deviations from ISO 9409-1. |

[Inference] Edition years, series designations, and exact dimensional tables change over time and differ between the plate and shaft parts of the standard, so dimensional values should always be taken from the current published standard and the robot manufacturer's drawing rather than from summaries.

### Anatomy of a Flange Interface

```mermaid
flowchart TB
    R[Robot Wrist: Last Link] --> F[Flange Face]
    F --> C[Centering Feature: Spigot or Bore]
    F --> B[Bolt Circle: Threaded Holes at PCD]
    F --> D[Dowel Pin Hole: Angular Orientation]
    F --> U[Utility Ports: Air / Electrical / Signal]
    F --> A[Adapter Plate]
    A --> T[Tool Changer / Sensor / Tool Mount]
    T --> E[End Effector]
    C -.->|Radial location| A
    D -.->|Clocking| A
    B -.->|Clamping preload| A
```

#### Core Geometric Elements

| Element | Purpose | Typical Characteristics |
| --- | --- | --- |
| **Mounting face (flange face)** | Axial contact surface that carries the clamp load and defines the tool plane | Ground or finish-machined, flat, perpendicular to the wrist axis |
| **Pitch circle diameter (PCD)** | Diameter of the circle on which the bolt holes lie | Defined by the standard for each size designation |
| **Bolt holes (threaded in the robot flange)** | Clamp the adapter or tool to the flange | Metric threads, count (commonly 4, 6, or 8, depending on size), blind or through |
| **Centering feature (spigot / pilot / bore)** | Radial location of the tool relative to the wrist axis | A cylindrical protrusion or recess with a close-tolerance fit |
| **Dowel pin hole(s)** | Establishes angular orientation (clocking) and resists shear | One or two pin positions, close-tolerance bore |
| **Wrist axis (Z of flange frame)** | Reference axis of the final joint | The flange frame origin and axis directions are defined here by the manufacturer |
| **Cable and hose passages** | Utility routing, including hollow-wrist designs | Defined by the robot, not typically by ISO 9409-1 |

#### Flange Frame Convention

The flange frame $\{F\}$ is attached to the mounting face. Its origin lies at a defined point on the face (commonly the center of the flange), with the Z axis normal to the face and pointing away from the robot. The X axis direction is tied to the dowel pin or an indexed reference mark, which is why the **dowel pin establishes the rotational reference**. The TCP transform is then defined relative to this frame:

$$^{B}T_{TCP} = {}^{B}T_{F}(\mathbf{q}) \cdot {}^{F}T_{TCP}$$

If a tool is mounted rotated by one dowel position relative to the programmed assumption, the entire TCP definition rotates with it. Orientation conventions differ between vendors, so verify the direction of X and Z against the controller documentation.

### Centering and Fit Selection

The centering feature provides radial location, usually with a **spigot (male) on one part and a bore (female) on the other**. The fit determines both accuracy and ease of assembly.

| Fit Type | Effect | Typical Use |
| --- | --- | --- |
| **Clearance fit (for example, H7/g6)** | Easy assembly; small radial play | Common for tool mounting and adapter plates where repeated assembly is expected |
| **Transition fit (for example, H7/h6 or H7/js6)** | Very small clearance or interference; high locating accuracy | Precision applications; assembly may need care |
| **Interference/press fit** | Permanent or semi-permanent; no play | Rarely used for tool interfaces because it hinders removal |

[Inference] The specific tolerance grades used by a given robot flange depend on its manufacturer and series; the table above describes general fit practice rather than a defined ISO 9409-1 requirement.

**Radial play** between a spigot of diameter $d_s$ and bore of diameter $d_b$ is

$$\delta_r = \frac{d_b - d_s}{2}$$

and this play contributes directly to the lateral positioning error of the tool, before accounting for dowel pin clearance.

### Dowel Pins and Angular Location

Dowel pins establish the angular orientation and take shear loads so that bolts need only provide clamping force.

- **Pin position tolerance** and **pin-bore clearance** determine angular repeatability.
- With a single pin and a centering feature, the pin removes rotation about the wrist axis, and the centering feature removes lateral translation. The pin should typically locate in a **round hole on one side and a relieved (diamond or slotted) hole on the other** when two pins are used, so the interface is not over-constrained.
- The angular error from pin clearance $c$ at a pin located at radius $r_p$ from the axis is approximately

$$\delta\theta \approx \frac{c}{r_p}$$

**Example:** a total pin-bore clearance of 0.02 mm at a pin radius of 25 mm gives

$$\delta\theta \approx \frac{0.02}{25} = 8\times10^{-4}\ \text{rad} \approx 0.046^\circ$$

At the tip of a tool 200 mm from the flange, this angular error produces a lateral error of about $200 \times 8\times10^{-4} = 0.16\ \text{mm}$. This shows why tool length magnifies interface orientation errors.

### Bolted Joint Design

#### Load Path

The bolt group must resist:

- **Axial force** $F_z$ along the wrist axis (tool weight and process thrust).
- **Shear force** $F_x, F_y$ perpendicular to the axis.
- **Bending moment** $M_x, M_y$ about axes in the flange plane.
- **Torsion** $M_z$ about the wrist axis.

Shear and torsion are ideally carried by **friction from clamp preload plus the dowel pins**, not by the bolt shanks. Bending moment appears as varying tension across the bolt circle.

#### Bolt Tension Under Moment

For $n$ identical bolts on a circle of radius $R = \text{PCD}/2$, the peak additional bolt tension due to a bending moment $M$ is approximately (assuming the joint rotates about a diameter and the flange behaves rigidly):

$$\Delta F_{b,max} \approx \frac{2\,M}{n\,R}$$

[Inference] This is a simplified estimate based on a rigid-flange, linear load distribution assumption; the exact value depends on the joint stiffness ratio and the position of the neutral axis, so detailed design should follow a recognized bolted-joint method such as VDI 2230 or an equivalent.

**Example:** a moment $M = 60\ \text{N·m}$ on 6 bolts at a pitch radius $R = 0.0315\ \text{m}$ (PCD 63 mm):

$$\Delta F_{b,max} \approx \frac{2 \times 60}{6 \times 0.0315} \approx 635\ \text{N}$$

This extra tension must be small compared with the bolt preload, or the joint can separate on the tension side.

#### Torque Resistance by Friction

With total clamp force $F_{clamp} = n\,F_{pre}$, friction coefficient $\mu$, and an effective friction radius $r_f$, the torque the joint can resist by friction alone is approximately

$$M_{z,friction} \approx \mu\,n\,F_{pre}\,r_f$$

**Example:** $n = 6$, $F_{pre} = 6000\ \text{N}$, $\mu = 0.15$, $r_f = 0.03\ \text{m}$:

$$M_{z,friction} \approx 0.15 \times 6 \times 6000 \times 0.03 = 162\ \text{N·m}$$

A safety factor $S$ is applied to the combined load, and dowel pins provide an additional, positive shear path. Friction coefficients vary with surface finish, lubrication, and contamination, so conservative values should be used.

#### Preload and Tightening

Preload relates to tightening torque through the nut factor:

$$T = K\,F_{pre}\,d$$

where $d$ is the nominal bolt diameter and $K$ is the empirical nut factor (commonly 0.15 to 0.25 for typical metric fasteners, depending on lubrication and surface condition [Inference: verify per fastener class and finish]).

**Example:** M6 bolts, target preload $F_{pre} = 6000\ \text{N}$, $K = 0.2$:

$$T = 0.2 \times 6000 \times 0.006 = 7.2\ \text{N·m}$$

Practical guidance:

- Use bolts of an appropriate property class (for example, 8.8, 10.9, or 12.9 per ISO 898-1) and respect the robot manufacturer's specified size and tightening torque, since the flange threads may limit the permissible torque.
- Tighten in a **star (cross) pattern** and in **stages** (for example, 30%, 60%, 100% of the final torque) to seat the faces evenly.
- Control **thread engagement length** in the robot flange; insufficient engagement risks thread stripping, while excessive length may bottom out.
- Use **threadlocking compounds or locking washers** where vibration is present, and verify they are compatible with the specified torque and friction conditions.
- Re-check torque after initial operation and periodically, according to the manufacturer's guidance.

#### Fastener Hole and Thread Considerations

| Consideration | Guidance |
| --- | --- |
| Thread engagement | Typically at least about 1 to 1.5 times the nominal diameter in steel, longer in aluminum [Inference: verify per material and load] |
| Blind holes | Avoid bottoming; leave clearance beyond the bolt end |
| Thread inserts | Consider helical inserts in aluminum flanges for repeated assembly |
| Washers | Use hardened washers where the tool plate material is soft |
| Corrosion and wash-down | Use stainless or coated fasteners suited to the environment, while verifying strength class |

### Flatness, Perpendicularity, and Surface Condition

Mating faces must be clean, flat, and burr-free. Specify with GD&T:

- **Flatness** of the mounting face, so the tool seats evenly and bolt tightening does not distort it.
- **Perpendicularity** of the face to the centering axis, which governs tool axis tilt.
- **Position tolerance** of the bolt holes and dowel holes relative to the centering feature.
- **Surface roughness** appropriate for sealing (if utilities pass through) and for friction.

Tool axis tilt arising from a face perpendicularity error $\epsilon_\perp$ over the flange diameter $D$ is approximately

$$\delta\theta \approx \frac{\epsilon_\perp}{D}$$

and, as with dowel play, it is amplified at the tool tip by the tool length.

### Adapter Plates

#### Purpose

An adapter plate transitions between the robot's flange pattern and a different pattern (for example, a tool changer, force/torque sensor, compliance device, or a gripper with its own standard). Typical roles:

- Convert between **two bolt patterns or PCDs**.
- Raise or offset the tool to provide **clearance**.
- Provide **utility routing** (air and cable pass-through).
- Provide a **mounting base for sensors** (cameras, proximity sensors) or an **electrical isolation layer** (insulating plates for arc welding).

#### Design Rules

1. **Minimize thickness and mass.** Every added millimeter increases the moment arm to the TCP and every gram reduces available payload.
2. **Match the centering and dowel features** on the robot side to the standard, and provide appropriate features on the tool side.
3. **Maintain stiffness.** Use ribs or choose a stiffer material, since an adapter that flexes causes positioning errors and may couple vibration.
4. **Control tolerances.** Machine both faces and both sets of locating features in a single setup where practical, so that the two sides stay concentric and parallel.
5. **Choose material to suit the environment.** Aluminum is light and common; steel or stainless steel offers higher stiffness and durability; engineered plastics are used for electrical isolation (verify strength).
6. **Account for assembly access.** Provide clearance for tools to reach bolt heads, or use counterbored holes or through-bolts where space is limited.
7. **Provide keying or asymmetry** where a tool must only mount in one orientation, so that the TCP definition remains valid.

#### Stack-Up Effects

The assembly between the robot flange and the process point forms a stack of components (adapter, sensor, changer, compliance device, tool). Each contributes mass, length, and tolerance:

$$m_{tool,max} = m_{robot\ rated} - \sum m_{interface\ items} - m_{tool} - m_{workpiece}$$



$$L_{TCP} = \sum L_i$$

The robot's load chart (mass versus center-of-gravity offset) must be checked for the full stack, and the moment at the flange grows with $L_{TCP}$.

**Positional error stack-up** (independent random contributions) is estimated as

$$\delta_{stack} \approx \sqrt{\sum_i \delta_i^2}$$

while systematic offsets add linearly. Fewer interfaces generally yield better accuracy.

### Common Interface Formats Beyond ISO 9409-1

| Interface | Description | Typical Context |
| --- | --- | --- |
| **Robot-manufacturer proprietary flanges** | Vendor-specific bolt patterns and centering | Some robot series, especially certain cobots and small robots |
| **Cobot quick-connect flanges** | Quick-lock or twist-lock mechanical interface, often with integrated electrical connector | Collaborative robots; mechanical, electrical, and communication connection in a single motion |
| **Tool changer master/tool plates** | Two-part automatic coupling (see the tool-changer topic) | Multi-tool cells |
| **Hollow-wrist flanges** | Large central bore for routing cables and hoses through the wrist | Welding, painting, and dress-pack applications |
| **Machine-tool style tapers (e.g., HSK, BT, CAT, Morse)** | Tapered shank in a spindle | CNC spindles and robotic machining tools |
| **Threaded flange (e.g., through-bolt with center screw)** | Single large central fastening | Light-duty or special-purpose tools |
| **Pin-and-clamp (bayonet) interfaces** | Rotational engagement | Lighter or manually changed tools |
| **Dovetail and rail interfaces** | Linear clamp on a rail or dovetail | Gantry and linear-axis tooling |
| **Magnetic or electro-permanent mounts** | Magnetically retained coupling | Light tools; load and field limits |

[Inference] Products and interface names evolve quickly, particularly for collaborative robots, so compatibility should be confirmed with the specific robot and tool documentation.

### Utility Pass-Through at the Flange

The interface often has to carry more than structural loads.

| Utility | Interface Consideration |
| --- | --- |
| **Compressed air / vacuum** | O-ring sealed ports or face seals; port size affects flow; check the seal groove and surface finish |
| **Electrical power and signals** | Connector at the flange or on the adapter; keyed and locking; consider current rating and contact cycle life |
| **Fieldbus / Ethernet** | Shielded connectors; maintain shield continuity; observe minimum bend radius on cables |
| **Cooling fluids** | Leak-free fittings, drip-free couplings if disconnected regularly |
| **Hollow wrist routing** | Cable twist capacity and bend radius within the wrist; dress-pack design to avoid snagging |
| **Welding current** | Dedicated isolated path; do not allow current through bearings or the structural flange |

For arc welding and similar processes, an **electrically insulating adapter** between the robot and the tool prevents stray current from passing through the robot's bearings, gears, and electronics.

### Special Considerations by Application

| Application | Interface Considerations |
| --- | --- |
| **Palletizing / heavy handling** | High moment loads; robust bolt circle; check the load chart carefully; consider dowel pins in tension-shear |
| **Welding** | Electrical isolation; breakaway protection between flange and torch; spatter protection of the interface faces |
| **Machining / deburring** | High stiffness required; short stack; consider the process force direction relative to the bolt pattern |
| **Painting / hazardous zones** | Explosion-protected construction; sealed and smooth interfaces to ease cleaning; avoid materials that generate sparks |
| **Cleanroom / semiconductor** | Low particulate generation; sealed fasteners; low outgassing lubricants and coatings |
| **Food and washdown** | Hygienic design, stainless steel, sealed interfaces, crevice-free where possible |
| **Collaborative robots** | Smooth, rounded external geometry; limited payload; lightweight stack; consider pinch points at interface seams |
| **High-speed pick-and-place** | Minimize mass and inertia; stiff, short stack to limit vibration |
| **Inspection / metrology** | Thermally stable materials; high repeatability; kinematic or precision locating features |

### Design and Selection Procedure

1. **Identify the robot's interface** from its documentation: standard (ISO 9409-1 size designation or proprietary), PCD, thread size and count, centering feature, dowel position, maximum thread engagement, and permitted tightening torque.
2. **Define the tool stack:** list every item between the flange and the process point (adapter, sensor, compliance device, changer, tool) with its mass, length, and center of gravity.
3. **Compute total mass and center of gravity**, then check the result against the robot's load chart.
4. **Estimate interface loads:** static and dynamic axial, shear, moment, and torque, including process loads and acceleration effects, with a safety factor.
5. **Select or design the adapter plate:** pattern conversion, centering and dowel features, materials, isolation if required, and utility routing.
6. **Size the fasteners:** property class, number, preload, and tightening torque. Check bolt tension under moment, and friction plus pin capacity for shear and torsion.
7. **Specify tolerances:** flatness, perpendicularity, position tolerance of locating features, fits for centering and dowel pins.
8. **Define the orientation convention:** how the tool's X axis relates to the dowel position, and set keying features so the tool cannot be mounted incorrectly.
9. **Plan the TCP and payload data entry:** calibrate the TCP after mounting and identify the payload data.
10. **Plan assembly and maintenance:** access for tightening, cleaning, torque re-checks, wear inspection.
11. **Validate** with a mounting repeatability check (remove and re-mount the tool, then measure the shift of a reference feature) and a loaded test.

#### Pseudocode Example: Interface Load Check

```python
# Illustrative first-pass check of bolt group tension and friction torque capacity.
# Simplified rigid-flange model; use a recognized bolted-joint method (e.g., VDI 2230) for final design.

import math

def check_flange_joint(n_bolts, pcd_m, preload_n, mu, r_friction_m,
                       moment_nm, torque_nm, axial_n, safety=2.0):
    R = pcd_m / 2.0

    # Peak extra bolt tension from the bending moment (simplified).
    dF_moment = 2.0 * moment_nm / (n_bolts * R)

    # Axial load shared equally by bolts (compressive thrust relieves, tensile adds).
    dF_axial = axial_n / n_bolts

    peak_tension = preload_n + (dF_moment + max(dF_axial, 0.0))

    # Friction torque capacity (clamp force reduced by tensile loading).
    clamp_total = max(n_bolts * preload_n - max(axial_n, 0.0), 0.0)
    m_z_cap = mu * clamp_total * r_friction_m

    return {
        "peak_bolt_tension_n": peak_tension,
        "joint_separation_risk": dF_moment > preload_n,   # extra tension exceeds preload
        "friction_torque_capacity_nm": m_z_cap,
        "torsion_ok_by_friction": m_z_cap >= safety * torque_nm,
    }
```

### Mounting Procedure (Practical Workflow)

1. **Verify compatibility:** confirm the tool or adapter pattern matches the robot flange, including the dowel pin position and thread length.
2. **Inspect and clean** both mating faces, the centering feature, and the pin holes. Remove burrs, debris, and any corrosion protection film that is not intended to remain.
3. **Check seals** (O-rings, gaskets) and lightly lubricate per instructions.
4. **Fit the dowel pin(s)** and engage the centering feature, seating the tool squarely without forcing.
5. **Install the bolts** with the specified property class, washers, and thread-locking measures.
6. **Tighten in a star pattern in stages** to the specified torque with a calibrated torque wrench.
7. **Mark the fasteners** (torque stripe) to make loosening visible.
8. **Connect utilities**, route cables with strain relief and a minimum bend radius, and leave slack for wrist rotation.
9. **Update controller data:** the tool's TCP, mass, center of gravity, and, where relevant, I/O mapping.
10. **Run verification motions** at reduced speed, then calibrate or verify the TCP, and perform a payload identification if the controller supports it.

### Safety and Standards

- **Tool retention:** a tool that detaches in operation is a serious hazard. Use correct fasteners, torque, and thread-locking, and consider secondary retention (a safety strap or secondary lock) for heavy tools or overhead handling, as determined by the risk assessment.
- **Tool changers:** if an automatic coupling is part of the stack, its lock must hold on loss of air or power, as covered in the tool changer topic.
- **Pinch and shear points:** interface seams, adapter edges, and cable exits can create hazards in collaborative applications. Round edges, cover gaps, and keep protrusions to a minimum.
- **Lockout during mounting:** work on the flange only with the robot in a safe, locked-out state (power isolated, brakes engaged, stored energy such as pneumatics released), and support the tool's weight during installation and removal.
- **Mass and balance:** verify the payload with the robot manufacturer's load chart. Overloading can stress the wrist, brake, and gearbox, and may invalidate safety functions.
- **Safety functions dependent on the tool:** speed and position limits that refer to the TCP depend on a correct tool definition, so changes to the mounting configuration require re-validation.
- **Relevant standards (verify current editions):** ISO 9409-1/-2, ISO 10218-1/-2, ISO/TS 15066, ISO 12100 (risk assessment), ISO 13849-1 / IEC 62061 (safety-related control).
- **Behavior disclaimer:** dimensions, ratings, tolerances, and tightening specifications differ by robot model and manufacturer and must be confirmed from official documentation and validated in the actual installation.

### Common Failure Modes and Mitigations

| Failure | Likely Cause | Mitigation |
| --- | --- | --- |
| Tool loosens during operation | Insufficient preload, vibration, no locking measure, wrong bolt class | Correct torque, thread locking, torque stripe, scheduled re-check |
| Position shift after remounting | Debris on faces, damaged centering feature or pin, inconsistent pin engagement | Clean faces, inspect pins and bores, replace worn dowels, use a repeatability check |
| Tool axis tilted | Face perpendicularity error, uneven tightening, particles under the face | Check face quality, tighten in stages in a star pattern, clean thoroughly |
| Bolt fatigue or breakage | Oscillating moment loads exceed the design, low preload | Increase preload or bolt size, add bolts, reduce moment arm, review the load path |
| Thread damage in the flange | Overtorque, wrong thread length, cross-threading, repeated assembly | Use torque limits, correct bolt length, thread inserts, careful start by hand |
| Fretting and wear at the interface | Micromotion from insufficient clamping or dowel play | Increase preload, improve fit, replace worn components |
| TCP definition invalid after mounting | Tool mounted rotated by a dowel position, or in the wrong orientation | Key the interface, verify the axis convention, recalibrate |
| Excess flange-to-TCP length | Too many stacked items | Combine functions, shorten the stack, use integrated components |
| Payload overload alarm or reduced accuracy | Tool mass or center of gravity out of range | Recalculate the stack, lighten components, update payload data |
| Stray welding current damage | No electrical isolation | Insulating adapter, correct earth return |
| Leaks at the interface | Damaged O-ring, poor sealing surface | Replace seals, check surface finish and groove dimensions |
| Corrosion or seized fasteners | Moisture, dissimilar metals | Appropriate coatings, anti-seize rated for the torque values, material compatibility |

### Maintenance and Inspection

- **Periodic torque checks** on flange and adapter bolts, particularly after commissioning and after any collision.
- **Visual inspection** of faces, centering features, and dowel pins for wear, burrs, and fretting marks.
- **Seal replacement** according to condition or schedule.
- **Cable and connector inspection** at the interface, since the flange region sees repeated flexing.
- **Re-verification of TCP and payload data** after maintenance or any component change.
- **Documentation:** keep drawings, torque values, bolt classes, and a revision record of the tool stack.

### Example Application Scenarios

**Example 1: Gripper mounted via an adapter plate**

A parallel gripper has its own bolt pattern that differs from the robot flange. A machined aluminum adapter converts the pattern, with centering and dowel features on the robot side per the robot's flange drawing, and the controller's TCP and payload are updated after mounting. A remove-and-remount test with a dial indicator on a reference feature verifies repeatability.

**Example 2: Welding torch with an insulating interface**

An insulating plate between the flange and a collision protector isolates welding current from the robot structure. The stack length is minimized to reduce moment loads, and the dowel orientation is keyed so the torch neck direction matches the TCP X axis convention.

**Example 3: Heavy palletizing tool**

A large vacuum gripper creates a high bending moment at the flange. The designer computes bolt tension under moment, increases the number of bolts and preload, adds a secondary retention strap, and verifies the full stack against the robot load chart at the tool's center of gravity.

**Example 4: Cobot with a quick-connect flange**

A lightweight gripper attaches through a manufacturer-supplied quick-connect interface that provides a mechanical lock and a combined electrical and communication connection. The user verifies the lock engagement indication, enters the tool data, and runs the payload estimation routine before production.

**Example 5: Precision inspection head**

A camera head mounts on a thermally stable adapter with a tight-fit centering feature and two dowel pins (one round, one relieved). The mounting repeatability is measured with a reference artifact, and the TCP is established by a hand-eye calibration.

### Conclusion

Mounting standards and flange interfaces define how every end effector becomes part of a robot. ISO 9409-1 and the robot manufacturers' own flange drawings specify the bolt circle, centering feature, and dowel locations that give a repeatable position and orientation, while good practice in bolted-joint design, tolerance specification, adapter plate design, and assembly procedure preserves accuracy and keeps the joint secure under combined axial, shear, moment, and torsion loads. Every added component lengthens the stack, adds mass and tolerance, and shifts the tool center point, so the interface should be treated as a designed subsystem and not an afterthought. Verify dimensions and ratings against current official documentation, since details differ by robot and manufacturer, and validate mounting repeatability, TCP, and payload data in the actual installation.

**Related Topics**

- Tool Changers and Quick Change Interfaces
- Tool Center Point Definition and Calibration
- Compliance Devices and Collision Protection
- Wrist Force Torque Sensing
- Bolted Joint Design and Preload Analysis (VDI 2230)
- GD&T for Interface Features
- Payload and Load Chart Verification
- Dress Packs and Cable Management
- Electrical Isolation for Welding Tools
- Cobot Quick-Connect Interfaces