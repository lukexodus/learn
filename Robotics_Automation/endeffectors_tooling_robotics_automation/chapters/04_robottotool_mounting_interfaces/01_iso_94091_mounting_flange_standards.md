## ISO 9409-1 Mounting Flange Standards


### Overview

ISO 9409-1 ("Manipulating industrial robots — Mechanical interfaces — Part 1: Plates") defines the geometry of the **mechanical interface plate** at the end of an industrial robot's wrist. It standardizes the flange so that an end-effector, tool changer master plate, or adapter plate can be bolted to a robot from any manufacturer that conforms to the standard.

The standard governs **geometry only**. It defines:

- The outer diameter of the flange
- The pitch circle diameter (PCD) of the bolt pattern
- The number and size of threaded holes
- The location and tolerance of the centering (locating) feature
- The position of the dowel/locating pin hole that fixes angular orientation

It does **not** define payload capacity, electrical or pneumatic interfaces, or the tool-side hardware beyond the mating geometry. Those are set by the robot or tool manufacturer.

**Key Points**

- ISO 9409-1 is a **plate (flange) interface** standard. ISO 9409-2 covers the *shaft* interface, which is a different standard.
- Flanges are identified by a designation such as `ISO 9409-1-50-4-M6`, encoding the PCD, the number of holes, and the thread size.
- The interface is a **positive-locating, bolted** joint. Torque transmission relies on bolt preload friction plus a locating pin.
- Details such as exact tolerances, edition-specific dimensions, and minor revisions should be confirmed against the current published edition of the standard. [Unverified] Some dimension values below are reproduced from commonly cited tables and may differ by edition.

### Designation System

A flange designation follows this pattern:



```
ISO 9409-1-<A>-<n>-<M>
```

| Field | Meaning | Example |
| --- | --- | --- |
| `A` | Pitch circle diameter of the bolt pattern (mm), with the letter `A` denoting the plate form in some editions | `50` |
| `n` | Number of threaded holes | `4` |
| `M` | Metric thread size of the holes | `M6` |

Some editions and manufacturer catalogs write the designation with a letter form suffix (for example, `ISO 9409-1-50-4-M6`). The core information is always the PCD, hole count, and thread.

### Common Flange Sizes

The table below lists commonly cited sizes in the standard's series. [Unverified] Verify each row against the current edition before using it for a design release.

| Designation | PCD (mm) | Holes | Thread | Typical Robot Class |
| --- | --- | --- | --- | --- |
| ISO 9409-1-25-4-M4 | 25 | 4 | M4 | Very small / desktop robots |
| ISO 9409-1-31.5-4-M5 | 31.5 | 4 | M5 | Small collaborative and SCARA class |
| ISO 9409-1-40-4-M6 | 40 | 4 | M6 | Small robots, light payloads |
| ISO 9409-1-50-4-M6 | 50 | 4 | M6 | Widely used on small to medium articulated robots |
| ISO 9409-1-63-6-M6 | 63 | 6 | M6 | Medium payload robots |
| ISO 9409-1-80-6-M8 | 80 | 6 | M8 | Medium to heavy payload robots |
| ISO 9409-1-100-6-M8 | 100 | 6 | M8 | Heavy payload robots |
| ISO 9409-1-125-12-M10 | 125 | 12 | M10 | Heavy payload robots |
| ISO 9409-1-160-12-M12 | 160 | 12 | M12 | Very heavy payload robots |
| ISO 9409-1-200-12-M12 | 200 | 12 | M12 | Very heavy payload robots |

**Key Points**

- As the size grows, both the **hole count** and the **thread diameter** increase to carry higher moment and torque loads.
- Robots in the same payload class from different manufacturers frequently share a flange size, which is the practical benefit of the standard.
- A robot's datasheet states which ISO 9409-1 size its flange conforms to. Some robots use manufacturer-specific flanges that only resemble the standard, so always compare dimensions.

### Anatomy of the Interface

An ISO 9409-1 flange has four functional features:

1. **Mounting face**: a flat, machined annular surface. Flatness and surface finish control how evenly the tool seats.
2. **Threaded bolt pattern**: holes equally spaced on the PCD. Bolts pass through the tool-side plate into the robot's threaded holes.
3. **Centering feature**: a spigot (protruding pilot) or recess (counterbore) at the center of the face. It locates the tool concentric to the flange axis.
4. **Locating pin hole**: a dowel hole on the PCD, offset from the regular bolt spacing, that fixes the **angular orientation** of the tool.

```mermaid
flowchart TD
    A[Robot wrist flange<br/>ISO 9409-1] --> B[Mounting face<br/>flat contact surface]
    A --> C[Threaded bolt pattern<br/>n holes on PCD]
    A --> D[Centering feature<br/>spigot or recess]
    A --> E[Dowel pin hole<br/>angular orientation]
    B --> F[Tool-side plate / adapter]
    C --> F
    D --> F
    E --> F
    F --> G[End-effector or tool changer master]
```

### Geometry Illustration

The SVG below sketches a top view of a 6-hole flange with the bolt circle, center pilot, and dowel pin location. Proportions are schematic, not to scale.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 360 380" width="360" height="380" role="img" aria-label="ISO 9409-1 flange top view (svg_diagram)">
<title>ISO 9409-1 Flange Top View (svg_diagram)</title>
<text x="180" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">ISO 9409-1 Flange Top View (svg_diagram)</text>
<circle cx="180" cy="200" r="140" fill="#f2f2f2" stroke="#333" stroke-width="2" />
<circle cx="180" cy="200" r="100" fill="none" stroke="#0066cc" stroke-width="1.5" stroke-dasharray="6,4" />
<circle cx="180" cy="200" r="40" fill="#ffffff" stroke="#333" stroke-width="2" />
<circle cx="180" cy="100" r="9" fill="#ffffff" stroke="#333" stroke-width="2" />
<circle cx="266.6" cy="150" r="9" fill="#ffffff" stroke="#333" stroke-width="2" />
<circle cx="266.6" cy="250" r="9" fill="#ffffff" stroke="#333" stroke-width="2" />
<circle cx="180" cy="300" r="9" fill="#ffffff" stroke="#333" stroke-width="2" />
<circle cx="93.4" cy="250" r="9" fill="#ffffff" stroke="#333" stroke-width="2" />
<circle cx="93.4" cy="150" r="9" fill="#ffffff" stroke="#333" stroke-width="2" />
<circle cx="223" cy="113.4" r="5" fill="#cc3300" stroke="#333" stroke-width="1.5" />
<text x="180" y="205" text-anchor="middle" font-family="sans-serif" font-size="11">Center pilot</text>
<text x="300" y="120" font-family="sans-serif" font-size="11" fill="#0066cc">Pitch circle (PCD)</text>
<text x="235" y="98" font-family="sans-serif" font-size="11" fill="#cc3300">Dowel hole</text>
<text x="180" y="365" text-anchor="middle" font-family="sans-serif" font-size="11">Outer diameter with 6 threaded holes on PCD</text>
</svg>

### Load Transfer Mechanics

The flange joint carries three load categories from the tool into the robot wrist:

- **Axial force** $F_z$ along the flange axis (tool weight, process force)
- **Bending moment** $M_b$ about axes in the flange plane (payload center of gravity offset, side loads)
- **Torque** $M_z$ about the flange axis (rotational process loads, wrist acceleration)

**Torque transmission.** Torque is carried mainly by **friction** between the mating faces, generated by bolt preload, with the dowel pin and centering feature providing positive location and a shear backup. A simplified friction-based estimate is:

$$M_{z,\text{friction}} = \mu \cdot n \cdot F_p \cdot r_{\text{eff}}$$

where:

- $\mu$ is the friction coefficient between the mating faces
- $n$ is the number of bolts
- $F_p$ is the preload per bolt
- $r_{\text{eff}}$ is the effective friction radius, approximated by half the PCD, $r_{\text{eff}} \approx \text{PCD}/2$

**Bolt preload from tightening torque.** A commonly used short-form relation is:

$$T = K \cdot d \cdot F_p$$

where $T$ is the tightening torque, $K$ is the nut factor (torque coefficient), $d$ is the nominal thread diameter, and $F_p$ is the resulting preload. [Inference] $K$ is often taken near 0.2 for lightly lubricated steel fasteners, but the true value depends on surface finish, lubrication, and thread condition, so it should be taken from the fastener supplier or verified experimentally.

**Bending moment capacity** is governed by the bolt circle. A conservative check treats the bolts on the tension side of the moment axis as carrying the load. For $n$ bolts on a circle of radius $R = \text{PCD}/2$, the worst-loaded bolt sees an axial tension of approximately:

$$F_{\text{bolt,max}} \approx \frac{2 M_b}{n \cdot R} + \frac{F_z}{n}$$

This expression is a simplified idealization that assumes rigid flanges and evenly distributed bolts. Real joints deviate because of flange stiffness, prying action, and preload effects, so a full joint analysis should follow a recognized fastener standard such as VDI 2230. [Unverified] Behavior may vary with plate thickness, material, and surface condition.

**Example**

Estimate the friction torque capacity of a `ISO 9409-1-50-4-M6` flange using assumed values.

Assumptions:

- 4 bolts, M6, property class 8.8
- Preload per bolt $F_p = 6000$ N (assumed for illustration)
- $\mu = 0.15$ (assumed for a dry steel-on-steel joint)
- PCD = 50 mm, so $r_{\text{eff}} = 25$ mm = 0.025 m

$$M_{z,\text{friction}} = 0.15 \times 4 \times 6000 \times 0.025 = 90 \text{ N·m}$$

**Output**

$$M_{z,\text{friction}} \approx 90 \text{ N·m}$$

This number is illustrative only. Real flange ratings come from the robot manufacturer, and a safety factor should be applied for dynamic loading. [Speculation] Actual capacity under repeated acceleration cycles is generally lower than the static friction estimate.

### Tool-Side Adapter Plate Design

Most end-effectors do not mate directly to the robot flange. An **adapter plate** converts from the ISO 9409-1 pattern to the tool's own bolt pattern. Key design features:

- **Robot-side face**: reproduces the ISO 9409-1 pattern with clearance holes (or through-holes with counterbores for socket head cap screws), a mating spigot or recess, and a dowel pin hole.
- **Tool-side face**: carries the pattern of the gripper, tool changer, or process tool.
- **Material**: commonly aluminum alloy (light weight) or steel (stiffness, wear resistance). Lower mass reduces the payload consumed by tooling.
- **Fastener strategy**: socket head cap screws with hardened washers or thread-locking measures for vibration resistance.
- **Cable and pneumatic pass-through**: relief slots or through-bores for services, positioned so they do not intersect bolt or dowel holes.

**Example: Adapter plate specification (schematic)**



```
Adapter Plate: AP-9409-50-to-TC
Robot side:  ISO 9409-1-50-4-M6 (4 x through hole, dowel hole, pilot recess)
Tool side:   Tool changer master pattern (manufacturer-specific)
Material:    6061-T6 aluminum, hard anodized
Thickness:   15 mm (typical starting point, verify by stiffness analysis)
Fasteners:   4 x M6 socket head cap screw, property class 12.9 [Unverified: confirm rating against the robot manual]
```

### Tolerancing and Fit

The functional tolerances that matter most in the interface are:

| Feature | Purpose | Consequence of Poor Tolerance |
| --- | --- | --- |
| Centering diameter fit | Concentric location of tool to flange axis | Tool runout, TCP offset, imbalance |
| Dowel hole position and fit | Angular orientation and repeatable re-mounting | Rotational misalignment, inconsistent TCP after tool swaps |
| Face flatness and perpendicularity | Even preload distribution | Uneven clamping, micro-slip, fretting |
| Bolt hole position tolerance | Bolt alignment through both plates | Assembly interference, uneven bolt loading |

The centering fit is typically a **close-clearance or transition-type fit** so the tool can be assembled by hand yet remain accurately located. [Unverified] The exact tolerance class specified in the standard should be read from the current edition, since it can vary between the spigot and recess forms.

### Integration with the Tool Center Point (TCP)

Mounting a tool on the flange defines a **kinematic chain** from the flange frame to the TCP. The flange frame is the reference frame at the center of the mounting face, with the $Z$ axis usually pointing outward along the flange normal. A TCP offset is expressed as a homogeneous transform:

$$\mathbf{T}_{\text{flange}}^{\text{TCP}} = \begin{bmatrix} \mathbf{R} & \mathbf{p} \\ \mathbf{0}^T & 1 \end{bmatrix}$$

where $\mathbf{R}$ is the $3 \times 3$ rotation matrix and $\mathbf{p}$ is the translation vector from the flange origin to the TCP.

The dowel pin fixes the rotation of the tool about the flange $Z$ axis, so after a tool change or reinstall, $\mathbf{R}$ is repeatable to within the dowel fit tolerance. Without a dowel, the tool could rotate by a bolt-clearance amount, and the TCP would need re-teaching.

**Example: Storing a TCP relative to the flange (Python)**

```python
import numpy as np

def make_tcp_transform(tx, ty, tz, rx_deg=0.0, ry_deg=0.0, rz_deg=0.0):
    """Build a 4x4 flange-to-TCP transform (ZYX Euler order)."""
    rx, ry, rz = np.radians([rx_deg, ry_deg, rz_deg])

    Rx = np.array([[1, 0, 0],
                   [0, np.cos(rx), -np.sin(rx)],
                   [0, np.sin(rx),  np.cos(rx)]])
    Ry = np.array([[ np.cos(ry), 0, np.sin(ry)],
                   [0, 1, 0],
                   [-np.sin(ry), 0, np.cos(ry)]])
    Rz = np.array([[np.cos(rz), -np.sin(rz), 0],
                   [np.sin(rz),  np.cos(rz), 0],
                   [0, 0, 1]])

    R = Rz @ Ry @ Rx
    T = np.eye(4)
    T[:3, :3] = R
    T[:3, 3] = [tx, ty, tz]
    return T

# Example: gripper whose fingertips are 120 mm along flange Z,
# with a 45 degree rotation about Z fixed by the dowel pin.
T_flange_tcp = make_tcp_transform(0.0, 0.0, 0.120, rz_deg=45.0)
print(np.round(T_flange_tcp, 4))
```

**Output**



```
[[ 0.7071 -0.7071  0.      0.    ]
 [ 0.7071  0.7071  0.      0.    ]
 [ 0.      0.      1.      0.12  ]
 [ 0.      0.      0.      1.    ]]
```

### Payload and Moment Considerations

Robots specify payload as mass at a defined center of gravity distance from the flange face. Tools must respect three limits:

1. **Rated payload mass**, including the adapter plate, tool changer, gripper, and workpiece.
2. **Maximum moment of inertia** about the flange axes.
3. **Center of gravity offset** from the flange, since a distant CoG increases the bending moment on the bolted joint.

The bending moment from a tool with mass $m$ and CoG offset $L$ from the flange axis under gravity is approximately:

$$M_b = m \cdot g \cdot L$$

Dynamic motion adds inertial terms, so real peak loads exceed this static value. [Inference] For fast moves, peak moments are commonly estimated by adding acceleration to gravity, but the correct method depends on the robot's motion profile and should be checked with the manufacturer's load calculation tool.

**Example**

A 4.0 kg gripper with its combined CoG 0.10 m from the flange axis:

$$M_b = 4.0 \times 9.81 \times 0.10 = 3.92 \text{ N·m}$$

**Output**

$$M_b \approx 3.9 \text{ N·m (static, gravity only)}$$

### Assembly Procedure

1. **Inspect** the mating faces for burrs, debris, and damage. Clean with a lint-free cloth and a suitable solvent.
2. **Verify the designation** on the robot flange matches the tool-side pattern (PCD, hole count, thread, dowel position).
3. **Install the dowel pin** in the tool-side plate (or robot flange, per the design), ensuring it seats fully.
4. **Engage the centering feature**, then rotate slightly until the dowel aligns and the tool seats flat.
5. **Insert fasteners** and hand-start all bolts before torquing.
6. **Torque in a star (cross) pattern** in stages, for example 30%, 60%, then 100% of the specified torque, to draw the plates down evenly.
7. **Record** the torque values and mark the fasteners with a witness (torque stripe) mark.
8. **Re-teach or verify the TCP**, and update the payload configuration in the robot controller.
9. **Check** for looseness after an initial run-in period.

**Key Points**

- Use the **fastener grade and torque specified by the robot manufacturer**, since ISO 9409-1 itself does not fix a universal torque.
- Never enlarge or re-drill the flange holes.
- Keep the joint free of oil or grease unless the manufacturer's torque value assumes lubrication.

### Common Failure Modes

| Failure Mode | Likely Cause | Mitigation |
| --- | --- | --- |
| Tool loosening / fretting | Insufficient preload, vibration, or contaminated faces | Correct torque, clean faces, thread-locking compound where permitted |
| TCP drift after tool swap | Missing or worn dowel pin, unlocated rotation | Use dowel, inspect for wear, re-verify TCP |
| Tool runout | Centering fit worn or poorly toleranced | Replace worn spigot/recess, inspect fit |
| Flange cracking | Overload, impact, oversized moment from long tooling | Reduce CoG offset, add collision protection, verify payload |
| Bolt fatigue | Cyclic loading near or above design limit | Larger or additional bolts, higher-grade fasteners, reduced loads |

### Relationship to Other Interfaces

- **ISO 9409-2** covers shaft-type mechanical interfaces and is a separate standard.
- **Tool changers** commonly have a master plate that conforms to ISO 9409-1 on the robot side and a proprietary locking mechanism on the tool side.
- **Collision protection devices**, **compliance devices**, and **force/torque sensors** are often mounted between the flange and the tool. Many of these sensors provide an ISO 9409-1 pattern on both faces so they stack inline.
- **Collaborative robot flanges** frequently follow ISO 9409-1 sizes but may add manufacturer-specific electrical connectors alongside the mechanical interface.

### Design Checklist

- [ ] Confirm the robot's flange designation from the datasheet (do not assume).
- [ ] Verify PCD, hole count, thread, dowel position, and centering feature against the current standard edition.
- [ ] Include the adapter plate, sensors, and tool changer mass in the payload budget.
- [ ] Calculate the CoG and moments of inertia of the full tool assembly.
- [ ] Specify fastener grade, torque, and tightening sequence.
- [ ] Provide dowel location for repeatable orientation.
- [ ] Plan cable and hose routing around the flange.
- [ ] Define and document the TCP transform.

**Conclusion**

ISO 9409-1 gives the robotics industry a common mechanical language at the wrist: a defined bolt circle, centering feature, and dowel location that lets tooling move between compatible robots. The standard sets the geometry, while load ratings, torque values, and tool-side details remain the responsibility of the robot and tooling manufacturers. Correct use depends on confirming the flange designation, respecting payload and moment limits, and controlling assembly quality.

**Related Topics**

- ISO 9409-2 shaft interface standard
- Robot tool changers (manual and automatic) and master/tool plate design
- Tool Center Point (TCP) calibration methods
- Payload identification and load estimation
- Collision protection and compliance devices
- Force/torque sensor mounting and flange stacking
- Bolted joint analysis (VDI 2230)
- Cable and pneumatic routing at the robot wrist
- Collaborative robot flange variants and safety considerations