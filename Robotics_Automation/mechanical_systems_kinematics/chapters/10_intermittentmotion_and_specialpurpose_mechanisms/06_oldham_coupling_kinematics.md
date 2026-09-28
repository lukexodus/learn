## Oldham Coupling Kinematics

### Overview

An Oldham coupling is a three-piece mechanical coupling used to transmit rotary motion and torque between two shafts whose axes are parallel but laterally offset (parallel misalignment), while maintaining constant angular velocity between input and output. The mechanism consists of two hubs, one keyed to each shaft, and an intermediate floating disk (the slider or "spider") that engages both hubs through perpendicular tongue-and-groove slots, allowing the disk to shift position each revolution to accommodate the offset.

**Key Points**

- The Oldham coupling accommodates parallel (radial) shaft misalignment without introducing speed variation between input and output shafts, unlike universal (Hooke's) joints under angular misalignment
- The center disk translates in a circular path relative to the coupling's geometric center as it rotates, tracing a path whose diameter equals the shaft offset
- Torque transmission occurs through two perpendicular sliding tongue-and-groove interfaces, one per hub, offset 90° from each other on the center disk

### Construction and Degrees of Freedom

The coupling comprises three components:

1. **Driving hub**: keyed or clamped to the input shaft, with a diametral tongue (or slot) machined across its face
2. **Driven hub**: keyed or clamped to the output shaft, with a matching diametral tongue (or slot), oriented perpendicular to the driving hub's tongue
3. **Center disk (floating member)**: has a slot on one face engaging the driving hub's tongue, and a perpendicular slot on the opposite face engaging the driven hub's tongue

Because the two slot pairs are oriented at 90° to each other, the center disk has two independent translational degrees of freedom relative to each hub (one along each slot direction), which together permit the disk's center to trace any point within a bounded region — specifically, enough freedom to continuously accommodate a fixed parallel offset between the two shaft axes as the assembly rotates.

### Kinematic Principle

Let the driving shaft axis be at point $O_1$ and the driven shaft axis at point $O_2$, separated by a constant parallel offset $e$:

$$e = |O_1 O_2|$$

As the coupling rotates, the center disk's geometric center $C$ traces a circular path relative to a fixed reference frame. Critically, however, the perpendicular distance from $C$ to each shaft axis, projected onto that shaft's slot direction, must continuously satisfy the constraint imposed by the rigid tongue-and-slot engagement with each hub.

**Angular velocity equivalence**: Because the driving tongue engages the disk with only a sliding (prismatic) constraint — permitting relative translation but not relative rotation about the shaft axis — the center disk rotates at exactly the same angular velocity as the driving hub. The same sliding constraint applies between the disk and the driven hub. Therefore, the disk, the driving hub, and the driven hub all rotate at identical instantaneous angular velocity:

$$\omega_{in} = \omega_{disk} = \omega_{out}$$

This is the defining kinematic property of the Oldham coupling: unlike a single universal joint (which produces a non-constant output angular velocity when transmitting through an angular misalignment), the Oldham coupling transmits perfectly constant angular velocity through a parallel offset, because the misalignment is accommodated by pure translation of the center disk rather than by any relative rotation.

### Center Disk Motion Path

Relative to the midpoint between the two shaft axes, the center disk's centroid $C$ traces a circular path of radius $e/2$, completing one full circuit of this path per shaft revolution. Parameterizing by rotation angle $\phi$ (measured from a reference position):

$$x_C(\phi) = \frac{e}{2}\cos\phi$$



$$y_C(\phi) = \frac{e}{2}\sin\phi$$

This circular locus arises because the disk must simultaneously satisfy two perpendicular sliding constraints (one relative to each hub, each hub itself rotating at the shared angular velocity $\omega$), and the combination of two perpendicular oscillating sliding motions, 90° out of phase, produces circular translation of the disk's center — a kinematic result analogous to how two perpendicular simple-harmonic motions in quadrature combine into circular motion.

### Sliding Velocity at the Tongue-Groove Interface

Since torque transmission occurs via sliding contact between each tongue and its mating groove, there is relative sliding velocity at each interface, which is a primary source of wear in Oldham couplings. The sliding velocity at the driving-hub interface is:

$$v_{slide} = e \cdot \omega \cdot \sin\phi$$

reaching a maximum of $v_{slide,max} = e\omega$ at specific points in the rotation and zero at others (specifically, when the offset direction aligns with that particular slot's axis). This sliding motion, combined with the transmitted torque, produces a distributed contact pressure and frictional loss at the tongue-groove interfaces that governs coupling wear life.

### Torque and Force Transmission

Torque is transmitted from the driving hub to the disk, and from the disk to the driven hub, entirely through the tongue-groove contact surfaces. For a transmitted torque $T$, if the effective contact point is at radius $r$ from the disk center, the tangential force at the interface is approximately:

$$F_t \approx \frac{T}{r}$$

Because this force must be reacted by a sliding (rather than rolling) contact, the coupling designer must account for both the transmitted torque capacity (limited by contact stress on the tongue faces) and the offset-induced side loading on the shaft bearings, since the eccentric motion of the center disk introduces a rotating radial force component onto both shafts, proportional to the offset $e$ and the disk's mass/inertia at operating speed.

[Inference] At higher rotational speeds, the centrifugal effects associated with the disk's circular translation become more significant relative to the torque-transmission loads, which is generally why Oldham couplings are more commonly specified for moderate-speed, moderate-misalignment applications rather than high-speed drives; however, the specific speed threshold at which this becomes limiting depends on the disk's mass, the offset magnitude, and the bearing arrangement of the connected shafts, so it is not governed by a single fixed limit.

### Comparison to Other Misalignment-Accommodating Couplings

| Coupling Type | Misalignment Accommodated | Constant Velocity? | Backlash |
| --- | --- | --- | --- |
| Oldham coupling | Parallel offset | Yes | Low (with close-fit slots) |
| Single universal (Hooke's) joint | Angular | No (velocity fluctuates) | Low |
| Double universal joint (in-line) | Angular (compound) | Yes (if configured correctly) | Low |
| Flexible (elastomeric) coupling | Parallel + angular (limited) | Approximately yes | None (compliant) |
| Bellows coupling | Parallel + angular + axial | Yes | None (compliant) |

The Oldham coupling's distinguishing advantage over flexible/elastomeric couplings is that it uses rigid, positive-contact torque transmission (rather than elastomeric shear), giving it minimal torsional wind-up and precise angular positioning fidelity — a property valuable in motion-control and instrumentation applications, such as coupling encoders or precision stages, where angular position must be transmitted accurately despite parallel shaft offset.

### Oldham Coupling Assembly Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340">
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Oldham Coupling — Exploded Kinematic View (svg_diagram)</text>
<circle cx="150" cy="180" r="70" fill="none" stroke="black" stroke-width="2" />
<rect x="130" y="172" width="40" height="16" fill="white" stroke="black" stroke-width="2" />
<text x="150" y="270" text-anchor="middle" font-family="sans-serif" font-size="12">Driving Hub</text>
<text x="150" y="286" text-anchor="middle" font-family="sans-serif" font-size="10">(vertical tongue)</text>
<rect x="146" y="172" width="8" height="16" fill="black" />
<circle cx="320" cy="180" r="55" fill="none" stroke="black" stroke-width="2" />
<rect x="300" y="172" width="40" height="16" fill="white" stroke="black" stroke-width="1.5" />
<rect x="304" y="150" width="32" height="60" fill="none" stroke="black" stroke-width="1" stroke-dasharray="3,2" />
<text x="320" y="255" text-anchor="middle" font-family="sans-serif" font-size="12">Center Disk</text>
<text x="320" y="271" text-anchor="middle" font-family="sans-serif" font-size="10">(perpendicular slots, both faces)</text>
<circle cx="490" cy="180" r="70" fill="none" stroke="black" stroke-width="2" />
<rect x="482" y="160" width="16" height="40" fill="white" stroke="black" stroke-width="2" />
<rect x="482" y="166" width="16" height="28" fill="black" />
<text x="490" y="270" text-anchor="middle" font-family="sans-serif" font-size="12">Driven Hub</text>
<text x="490" y="286" text-anchor="middle" font-family="sans-serif" font-size="10">(horizontal tongue)</text>
<line x1="220" y1="180" x2="265" y2="180" stroke="black" stroke-width="1" stroke-dasharray="4,3" marker-end="url(#a1)" />
<line x1="375" y1="180" x2="420" y2="180" stroke="black" stroke-width="1" stroke-dasharray="4,3" marker-end="url(#a2)" />
<text x="320" y="320" text-anchor="middle" font-family="sans-serif" font-size="11">Disk slot (dashed) engages driving hub tongue; opposite-face slot (solid) engages driven hub tongue, rotated 90°</text>

</svg>

### Kinematic Constraint Flow

```mermaid
flowchart TD
    A["Driving shaft rotates at omega, axis O1"] --> B["Driving hub tongue engages disk slot (prismatic constraint, no relative rotation)"]
    B --> C["Center disk forced to rotate at omega; disk center C translates along circular locus of radius e/2"]
    C --> D["Disk's perpendicular slot engages driven hub tongue (prismatic constraint, no relative rotation)"]
    D --> E["Driven hub, and driven shaft, forced to rotate at omega, axis O2"]
    E --> F["Result: omega_in = omega_disk = omega_out, constant velocity maintained despite parallel offset e"]
```

### Design and Application Considerations

- **Backlash control**: close-fitting, precision-ground tongue-and-groove surfaces minimize backlash; this is essential in motion-control and servo applications where positional fidelity matters
- **Lubrication**: because torque transmission relies on sliding contact, adequate lubrication (grease-packed or self-lubricating materials such as filled polymers for the disk) is required to manage friction and wear at the tongue-groove interfaces
- **Disk material selection**: lightweight, low-friction materials (e.g., reinforced polymers, aluminum alloys) reduce the eccentric inertial loading transmitted to shaft bearings at higher speeds, compared to a solid steel disk
- **Maximum offset rating**: manufacturers specify a maximum allowable parallel offset for a given coupling size; exceeding it increases sliding velocity, contact stress, and bearing side-loading beyond the rated design envelope
- **Failure mode**: excessive offset, speed, or torque typically manifests as accelerated wear/wallowing of the slot surfaces, increasing backlash over the coupling's service life, rather than sudden catastrophic failure — though torque overload can shear the tongue in an underrated coupling

### Related Topics

- Universal (Hooke's) joint kinematics and velocity fluctuation
- Flexible and elastomeric shaft coupling design
- Bellows coupling kinematics for combined misalignment
- Shaft alignment tolerancing in rotating machinery
- Constant-velocity joint kinematics (automotive CV joints)
- Prismatic joint constraints in mechanism degree-of-freedom analysis