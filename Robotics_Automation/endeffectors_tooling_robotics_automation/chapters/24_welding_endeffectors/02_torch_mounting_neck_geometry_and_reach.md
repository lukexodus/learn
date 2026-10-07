## Torch Mounting, Neck Geometry, and Reach


### Overview and Scope

In a robotic arc welding cell, the torch mounting and neck geometry determine whether the torch can physically reach the joint, at what work and travel angles, with what standoff, and with what margin against collisions and cable wear. **Reach** in this context has two layers. The first is the robot's kinematic reach (the set of positions and orientations the wrist flange can attain). The second is the torch's effective reach, which is the robot reach modified by the mounting interface, collision sensor, neck bend, torch length, and TCP (tool center point, the reference point of the tool, usually the wire tip or electrode tip) location.

- **Torch mounting** covers the mechanical interface between the robot flange and the torch: adapter plates, insulating flanges, collision sensors, clamps, quick-change couplings, and through-arm or external cable routing.
- **Neck geometry** covers the gooseneck (the bent tube between torch body and consumables): its bend angle, length, offset, and cross-section, together with nozzle and contact-tip dimensions.
- **Reach planning** covers the choice of geometry and mounting so that every seam can be welded with acceptable torch angles, collision clearance, and wrist joint margins.
- **TCP definition** links the geometry to the robot program. The TCP transform must be accurate and repeatable after every consumable change or collision.

**Key Points**

- Neck bend angle trades joint accessibility against wrist reach and cable stress. No single neck suits every joint in a cell.
- Every millimeter of torch extension and every degree of bend changes the TCP position relative to the flange. Geometry should be captured in a tool transform, never estimated by eye.
- Collision sensors and insulating flanges add length and offset between the flange and the torch, which reduce available reach and move the TCP.
- Wrist joint singularities and joint limits often limit welding reach before arm link lengths do, so the neck angle should be chosen so the wrist stays in a comfortable configuration.
- Ratings, dimensions, and standard neck angles vary by manufacturer and model, so confirm against the manufacturer's drawings.

### Torch Mounting Architecture

#### Mounting Stack

A typical robotic torch is mounted as a stack of components between the wrist flange and the wire tip:

```mermaid
flowchart LR
    F["Robot wrist flange (ISO 9409-1 pattern)"] --> A["Adapter plate"]
    A --> I["Electrical insulator"]
    I --> C["Collision sensor / breakaway"]
    C --> M["Torch mount / clamp or quick-change"]
    M --> B["Torch body"]
    B --> N["Neck (gooseneck)"]
    N --> T["Tip holder, contact tip, nozzle"]
    T --> W["TCP at wire or electrode tip"]
```

Each layer contributes length, offset, mass, and compliance. The stack also must keep the weld current path off the robot, which is the purpose of the insulator.

#### Mounting Styles

| Style | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Hollow-wrist (through-arm) torch | Power cable, gas, wire, and control lines pass through the wrist and forearm; the torch mounts on the flange axis | Clean cable routing, torch axis coincident with the flange axis, repeatable motion, less snagging | Wrist and robot model specific; limited cable-change flexibility; torch rotation limited by cable twist capacity |
| External dress pack, offset mount | Torch clamps to a bracket on the forearm or flange, cables run outside the arm | Flexible, easy to service, suited to standard robots | Cable snagging, larger swept volume, wrist motion must accommodate the service loop |
| Fixed torch, robot moves part | Torch held stationary on a stand; robot or positioner moves the workpiece | Short cables, protected hoses, stable TCP | Part size and mass limited by payload |
| Gantry or cartesian mounting | Torch on linear axes, often with a rotator | Large work envelope, simple kinematics | Less orientation freedom |
| Quick-change coupling | Torch head detaches from a standing adapter | Fast torch swap, supports multi-process cells | Adds length, mass, and repeatability tolerance |

**Hollow-wrist versus external mounting.** With a hollow wrist, the torch axis usually lies along the sixth-axis rotation axis, so rotating joint 6 spins the torch about its own axis and leaves the TCP close to the rotation axis. With an external bracket, the torch is offset from joint 6, and rotation swings the TCP on an arc. The TCP offset from the axis of rotation affects how much the TCP moves when the wrist reorients, which matters for tight corners and orientation changes.

#### Flange Interface

- Robot flanges commonly follow the ISO 9409-1 pattern (mounting circle and dowel holes), so adapter plates can be made to a standard bolt pattern. Verify the pattern and size for each robot model.
- Dowel pins or a precision register fix the rotational position of the adapter so the torch orientation is repeatable when removed and refitted.
- Use the manufacturer's specified bolt grade and torque, and thread-locking where recommended, since welding cells have vibration and heat cycles.

#### Electrical Insulation

- An insulating flange or plate isolates the torch from the robot so weld current cannot flow through gearing, bearings, and electronics. The insulator is rated for voltage, temperature, and mechanical load.
- Insulation must also cover the fasteners (insulating sleeves and washers), because a bolt that bridges the insulator defeats it.
- Check isolation resistance during commissioning and after collisions or maintenance.

#### Collision Sensor (Breakaway)

- A collision sensor sits between the flange and the torch. It deflects on overload and signals the controller to stop the robot.
- Two common design families are spring-loaded (adjustable trip force) and magnetic or pneumatic. Resettable designs return to position after a minor contact, which preserves the TCP.
- The sensor adds length and sometimes a lateral offset. A sensor with considerable compliance can also allow the torch to sag or vibrate, so stiffness matters in addition to trip threshold.
- Set the trip threshold from the torch's permitted load, the torch's moment arm, and the application's dynamics. A sensitivity that is too low risks damage, and one that is too high causes nuisance stops.
- After a trip, verify the TCP with a check station, since a bent neck or shifted mount changes the tool frame.

**Stiffness estimate.** For a torch of effective length $L$ from the collision sensor pivot to the TCP, a lateral force $F$ at the TCP produces a moment $M=FL$ at the sensor. A sensor trip moment of $M_{trip}$ therefore corresponds to a tip trip force of approximately

$$F_{trip}\approx\frac{M_{trip}}{L}$$

so a longer neck reduces the tip force at which the sensor trips. This simple estimate ignores dynamic effects and the sensor's specific geometry.

### Neck Geometry

#### Components and Terminology

- **Neck (gooseneck, torch neck).** A bent tube, usually copper alloy or brass with insulation and, for water-cooled torches, internal coolant passages, carrying current and gas to the consumables.
- **Bend angle $\theta$.** The deflection of the neck relative to the torch body axis. Common stock values are discrete steps (for example straight, 22°, 36°, 45°, and others), so check the manufacturer's catalog.
- **Neck length $L_n$.** The length along the neck from the torch body to the tip holder.
- **Consumable stack.** Tip holder (diffuser), contact tip, and nozzle. Their combined length, plus the stickout, sets the distance from the neck end to the TCP.
- **Stickout and CTWD.** Electrical stickout is the wire length beyond the contact tip. Contact-tip-to-work distance (CTWD) is the tip-to-workpiece distance, which includes stickout when the nozzle is flush or recessed.
- **Nozzle profile.** Cylindrical, conical, or bottleneck. Conical and bottleneck nozzles give better access into narrow joints, with less gas coverage if the outlet is small.

#### Planar Neck Kinematics

For a planar model, let the torch body axis be the $x$-axis pointing forward, and let the neck be a straight segment of length $L_n$ bent by angle $\theta$ from that axis, followed by the consumable stack of length $L_c$ (tip holder, contact tip, stickout to the TCP) along the same bent direction. The TCP position relative to the bend-start point is:

$$\mathbf{p}_{tcp}=\begin{bmatrix}L_b+(L_n+L_c)\cos\theta\\ (L_n+L_c)\sin\theta\end{bmatrix}$$

where $L_b$ is the straight length of the body before the bend begins. The TCP therefore has a forward reach of $L_b+(L_n+L_c)\cos\theta$ and a lateral offset of $(L_n+L_c)\sin\theta$ from the body axis.

Consequences:

- **Lateral offset grows with bend angle.** A larger $\theta$ moves the TCP farther off the flange or wrist axis, which improves access into corners but increases the swing of the TCP when the wrist rotates.
- **Forward reach shrinks with bend angle.** The $\cos\theta$ term reduces the forward extent, which reduces reach along the body axis.
- **Inclusive angle to the joint.** If the torch body is held at an angle $\alpha$ to the joint surface, the electrode or wire approach angle is $\alpha\pm\theta$, depending on the direction of the bend. The neck bend effectively lets the wrist stay at a more comfortable orientation while the wire reaches the required angle.

#### Transform Composition

The tool frame (from flange to TCP) is a chain of rigid transforms:

$$T_{tcp}^{flange}=T_{adapter}\,T_{insulator}\,T_{sensor}\,T_{mount}\,T_{neck}(\theta)\,T_{consumables}$$

Each element is a rotation and translation. With the pure bend in the $xz$-plane, the neck transform is a rotation $R_y(\theta)$ followed by translation along the bent axis. Because these chain multiplicatively, an error in any link propagates to the TCP, with errors in early links amplified by the downstream lever arm. The controller's tool frame is typically a single transform measured by calibration, and the individual links are only used for design and diagnostics.

**Tip-position sensitivity to bend error.** An angular error $\delta\theta$ in the bend (for example a bent neck after a collision) displaces the tip by approximately

$$\delta p\approx(L_n+L_c)\,\delta\theta$$

For $L_n+L_c=150$ mm and $\delta\theta=1°\approx0.01745$ rad, the tip shifts by about 2.6 mm, which exceeds typical seam-tracking tolerances for thin-sheet welds. This is why TCP verification after any collision is standard practice.

#### Neck Angle Selection

| Neck style | Typical use | Benefits | Drawbacks |
| --- | --- | --- | --- |
| Straight (0°) | Open joints, flat and horizontal welds, hollow-wrist torches pointed along the wrist axis | Simplest TCP, coaxial with the wrist, minimal offset | Poor access into corners, wrist may need to bend awkwardly |
| Small bend (about 20° to 25°) | General purpose, slight access improvement | Low offset, compact | Moderate access gain |
| Medium bend (about 35° to 45°) | Common robotic default for fillets, lap joints, corners | Good balance of access and reach | TCP offset larger, wrist reorientation swings the tip |
| Large bend (above 45°) | Restricted joints, inside corners, deep channels | Accesses difficult positions | Stronger lateral offset, more wrist rotation needed, increased sensitivity to bend error |
| Extended or offset necks | Deep access, long reach into fixtures | Reaches into enclosures | Less stiffness, tip deflection, higher thermal and mass loads |

[Inference] Standardizing on one or two neck angles across a cell reduces spares, TCP definitions, and programming variation, at the cost of accepting suboptimal access for a few joints. Use a neck change only where a specific joint cannot be welded with the standard neck.

#### Neck Length, Stiffness, and Thermal Considerations

- **Longer neck, more flexibility.** Tip deflection $\delta$ under a lateral load follows beam theory, approximately

$$\delta\approx\frac{F\,L^3}{3EI}$$

for a cantilever of length $L$, elastic modulus $E$, and second moment of area $I$. The cubic dependence on length means that a modest extension sharply increases deflection. Dynamic loads from robot acceleration and cable drag contribute, so keep extended necks for situations that need them.

- **Thermal load.** Current-carrying necks heat through resistive loss, and the arc radiates heat onto the nozzle. Water-cooled necks allow higher current for a given size. Air-cooled necks must be derated for high duty cycles. Duty-cycle ratings are given for defined conditions in standards such as IEC 60974-7, and should be confirmed for the torch in use.
- **Mass and moment.** Longer, heavier necks raise the torch's mass and moment about the flange. Check the robot's payload and moment ratings, including the collision sensor, cables, and wire feeder if it is arm-mounted.

### Reach: From Robot Workspace to Torch Workspace

#### Reach Layers

1. **Robot workspace.** The volume in which the wrist center can be placed, limited by link lengths and joint limits.
2. **Flange pose set.** The positions and orientations the flange can achieve, which is smaller than the wrist-center volume once orientation requirements are included.
3. **TCP pose set.** The flange pose set composed with the tool transform, which is what must cover the seam.
4. **Collision-free set.** The portion of the TCP pose set that avoids the fixture, workpiece, cables, and the robot itself.

The usable region is the intersection of these layers, plus joint-margin and singularity buffers.

#### Torch Angles

For a welded seam with travel direction $\hat t$ and joint surface normal $\hat n$:

- **Work angle.** The angle of the torch axis relative to the workpiece surface, measured in the plane perpendicular to the travel direction. For a T-joint fillet, a typical work angle is about 45° to each plate, although the actual value depends on the joint and process.
- **Travel angle.** The tilt of the torch axis toward (push) or away from (drag) the travel direction. Push angles of roughly 5° to 15° are common for MIG on steel, and the choice depends on process and material. Forehand and backhand (drag) techniques affect penetration and bead shape.
- **Wire aim.** Where the wire points relative to the joint root, which influences fusion on each plate.

If the torch tool axis is $\hat z_{tool}$ and the desired approach direction is $\hat a$, the tilt from the desired direction is

$$\phi=\arccos\left(\hat z_{tool}\cdot\hat a\right)$$

and the planner limits $\phi$ to the process tolerance, often a few degrees for travel angle and somewhat more for work angle.

#### Minimum Reach to Hold Angles

To weld a joint at depth $h$ inside a channel of half-width $w$, the torch with bent neck must fit. A simplified access condition for a torch with nozzle outer radius $r_n$ and a required approach angle $\beta$ from the channel wall is

$$\frac{w}{\tan\beta}\ge h\ \ \text{(torch axis meets the joint without hitting the wall)}\quad\text{and}\quad w\ge r_n+c$$

where $c$ is a clearance margin. The first inequality is a planar approximation that ignores the nozzle's finite body, and the second requires the nozzle to fit the channel. Real checks use a CAD model of the torch, including the neck, nozzle, and collision sensor, and compute swept-volume interference in simulation.

#### Wrist Reorientation and Neck Offset

When the torch is offset from the wrist rotation axis by a perpendicular distance $d$ (caused by the neck bend or an external bracket), reorienting the wrist by $\Delta\psi$ about that axis displaces the TCP by approximately

$$\Delta p\approx d\,\Delta\psi$$

The robot must compensate with arm motion to keep the TCP on the seam. Large offsets therefore need more arm motion for wrist reorientation, and they can cause reach shortfalls near workspace limits. A neck that reduces the offset (straighter, shorter) makes wrist motions cheaper, while a more bent neck makes the orientation range easier at the expense of the offset.

#### Approach Clearance

- **Collision envelope.** Include nozzle, neck, collision sensor, cables, and brackets in the collision model. The envelope should be conservative near fixtures and clamps.
- **Cable swing.** External dress packs sweep outward as joints rotate. Model the dress pack or define exclusion zones.
- **Retract and approach paths.** Plan entry and exit paths with clearance at both ends, including when a torch cleaning station is reached.

### Joint-Level Reach Considerations

- **Wrist singularity.** When wrist joints 4 and 6 align (joint 5 near zero in common six-axis geometries), the orientation becomes ill-conditioned. Avoid configurations where the welding torch orientation places joint 5 near that zero. A bent neck can shift the operating point away from this singularity, and this is a main practical reason for using bent necks on robots with a 0°-axis wrist.
- **Joint limits and cable twist.** Hollow-wrist robots limit joint 6 rotation because cables twist inside the wrist. Plan orientations so the required rotation range stays within the allowed twist, and avoid seams that force continuous rotation in one direction.
- **Reach margin.** Keep the planned TCP poses within a margin (often 10% or more of reach) from the workspace boundary, and away from joint limits, to give room for tracking corrections and TCP changes.
- **Positioner coordination.** When a positioner rotates or tilts the workpiece, the robot can keep the torch in a favorable orientation, and many joints become reachable at optimum angles. Coordinated motion adds kinematic freedom that reduces the demand on neck geometry.

### Worked Example: Neck and Reach Evaluation

**Example**

The following Python code computes the TCP offset for several neck angles in a planar model, the tip displacement from a bend error, and a simple access check for a joint in a channel. All dimensions are illustrative.

```python
from dataclasses import dataclass
from math import cos, sin, radians, tan, degrees, atan


@dataclass(frozen=True)
class TorchGeometry:
    body_len: float = 120.0     # mm, straight length before the bend (L_b)
    neck_len: float = 90.0      # mm, neck length (L_n)
    consumable_len: float = 60.0  # mm, tip holder + tip + stickout to TCP (L_c)
    nozzle_radius: float = 10.0   # mm, nozzle outer radius


def tcp_position(g: TorchGeometry, bend_deg: float):
    """Planar TCP position relative to the start of the torch body."""
    th = radians(bend_deg)
    reach = g.neck_len + g.consumable_len
    x = g.body_len + reach * cos(th)   # forward
    y = reach * sin(th)                # lateral offset from body axis
    return x, y


def tip_shift_from_bend_error(g: TorchGeometry, err_deg: float) -> float:
    return (g.neck_len + g.consumable_len) * radians(err_deg)


def channel_access_ok(g: TorchGeometry, half_width: float, depth: float,
                      approach_deg: float, clearance: float = 3.0) -> bool:
    """Planar approximation: nozzle must fit, and the approach line must clear the wall."""
    fits = half_width >= g.nozzle_radius + clearance
    if approach_deg <= 0:
        return fits
    # horizontal distance available before the approach line reaches the depth
    line_ok = half_width / tan(radians(approach_deg)) >= depth
    return fits and line_ok


if __name__ == "__main__":
    g = TorchGeometry()
    print("Neck angle | forward reach (mm) | lateral offset (mm)")
    for ang in (0, 22, 36, 45):
        x, y = tcp_position(g, ang)
        print(f"{ang:>9}° | {x:>18.1f} | {y:>19.1f}")

    print()
    print(f"Tip shift for 1° bend error : {tip_shift_from_bend_error(g, 1.0):.2f} mm")
    print("Channel 30 mm half-width, 40 mm deep, 35° approach:",
          channel_access_ok(g, 30.0, 40.0, 35.0))
    print("Channel 14 mm half-width, 40 mm deep, 35° approach:",
          channel_access_ok(g, 14.0, 40.0, 35.0))
```

**Output**

```text
Neck angle | forward reach (mm) | lateral offset (mm)
        0° |              270.0 |                 0.0
       22° |              259.1 |                56.2
       36° |              242.3 |                88.2
       45° |              226.1 |               106.1

Tip shift for 1° bend error : 2.62 mm
Channel 30 mm half-width, 40 mm deep, 35° approach: True
Channel 14 mm half-width, 40 mm deep, 35° approach: False
```

The table shows the expected trade-off. Moving from a straight neck to a 45° neck gains about 106 mm of lateral offset and costs roughly 44 mm of forward reach. A 1° bend error shifts the tip by about 2.6 mm, which is why the TCP must be re-verified after a collision. The narrow 14 mm half-width channel fails the check because the nozzle radius plus clearance (13 mm) fits, but the approach line clears the wall only over a horizontal distance of about 20 mm, which is less than the 40 mm depth. The model is planar and ignores the collision sensor, cables, and the robot wrist, so final decisions need a full 3D simulation check.

### TCP Definition, Verification, and Drift

- **Definition point.** The TCP is commonly at the wire tip (MIG), the electrode tip (TIG), or a defined point below the nozzle (plasma). Orientation axes are usually defined with $z$ along the wire or electrode, pointing toward the work.
- **Calibration methods.** Four-point (or six-point) touch-up to a fixed reference, a fixed pointer gauge, or an automatic TCP station with laser or light-curtain sensors. The least-squares formulation minimizes the spread of the computed reference point over several orientations.
- **Sources of drift.** Consumable change (contact tip length, wire stickout), nozzle replacement, neck bending, loosening of clamps, and thermal expansion.
- **Check strategy.** Verify TCP at defined intervals and after every collision, consumable change, or torch swap. A tolerance band of about half the seam-tracking tolerance is a reasonable starting design target, as an inference rather than a standard.
- **Wire stickout variation.** Wire cutting to a repeatable length at a cleaning station keeps the TCP stable for MIG, while TIG relies on tungsten grinding to a consistent stickout.
- **Tool-frame update.** Apply the correction $\Delta T$ to the tool transform, noting the multiplication order in the frame where it was measured.

### Cable Routing and Its Effect on Reach

- **Service loop.** External dress packs need slack that accommodates all joint motion without over-bending or over-stretching. Too little slack tightens reach and pulls the torch, and too much slack snags.
- **Minimum bend radius.** Cable, wire liner, and hose each have a minimum bend radius. Tight bends raise wire feed friction and cause early failure.
- **Twist allowance.** Through-arm cable packs accommodate a limited rotation of joint 6 and sometimes joint 4. Program orientations that avoid unwinding through the limit mid-weld.
- **Feeder location.** An arm-mounted feeder shortens the liner path and improves feed, but adds mass and moves the center of gravity. Check payload and moment with the feeder, torch, sensor, and cables.
- **Cable drag on tracking.** Stiff cables exert forces on the torch that deflect the TCP. Reduce drag with a balanced dress pack and support brackets.

### Selection Workflow

```mermaid
flowchart TD
    A["Collect joint set: types, depths, angles, fixture clearances"] --> B["Choose mounting style: hollow-wrist, external, or fixed torch"]
    B --> C["Select candidate neck angles and lengths"]
    C --> D["Build tool transform including sensor, insulator, adapter"]
    D --> E["Simulate reach and collisions in 3D cell model"]
    E --> F{"All seams reachable with required torch angles?"}
    F -- "No" --> G["Adjust neck angle, length, positioner, or fixture"]
    G --> C
    F -- "Yes" --> H{"Wrist joints clear of singularities and limits?"}
    H -- "No" --> I["Change neck angle or work-piece orientation"]
    I --> C
    H -- "Yes" --> J["Check payload, moment, and cable twist"]
    J --> K["Define TCP, calibrate, and set check intervals"]
    K --> L["Commission with trial welds and verify clearances"]
```

### Mounting Geometry Trade-offs

| Design choice | Improves | Costs |
| --- | --- | --- |
| Larger neck bend | Access to corners and recesses | Larger TCP offset, more wrist motion, higher bend-error sensitivity |
| Longer neck | Reach into fixtures and deep joints | Lower stiffness, more mass and moment, thermal load |
| Hollow-wrist mounting | Clean routing, coaxial torch axis | Robot-specific, twist limits |
| External bracket offset | Flexible mounting on standard robots | Larger swept volume, cable snagging |
| Thicker collision sensor | Higher threshold, better shock absorption | More length and offset, reduced reach |
| Quick-change coupling | Fast torch exchange | Extra length, repeatability stack-up |
| Slimmer nozzle | Better access | Reduced gas coverage, lower thermal capacity |
| Positioner coordination | Favorable torch angles with simple necks | Cost, programming complexity, cycle-time considerations |

### Common Pitfalls

- Choosing the neck angle from a catalog picture instead of checking reach and wrist configuration in simulation.
- Forgetting the added length and offset of the insulator, collision sensor, and quick-change when computing reach.
- Leaving the TCP at a nominal value after a consumable change or collision, which produces standoff and aim errors.
- Using an extended neck without checking stiffness, tip deflection, and thermal capacity.
- Choosing necks that force the wrist near a singularity, resulting in speed limits and orientation errors.
- Ignoring cable twist and minimum bend radius, leading to early cable failure and erratic wire feed.
- Setting the collision sensor threshold without considering the neck length and moment arm.
- Bridging the electrical insulator with metal fasteners or brackets, which allows weld current into the robot.
- Modeling only the torch nozzle in collision checking and neglecting the sensor, cables, and brackets.
- Treating catalog ratings and dimensions as universal, without confirming against the specific manufacturer and model.

**Conclusion**

Torch mounting, neck geometry, and reach form a coupled design problem. The mounting stack (adapter, insulator, collision sensor, and coupling) sets the base position and offset of the torch. The neck bend and length then set the TCP offset, lateral access, and stiffness. The robot's workspace, wrist joint limits, singularities, and cable routing finally decide which of the torch poses are achievable. Good designs choose a small set of standard necks, define and routinely verify the TCP, simulate full-torch collision envelopes in the cell model, and keep the wrist in a well-conditioned configuration with margin from limits. Changes in any link, such as a bent neck or a new sensor, propagate directly to the tip, so calibration and verification are part of the mounting design rather than afterthoughts.

**Related Topics**

- Collision sensors and breakaway mounts: trip thresholds, reset behavior, and TCP recovery
- TCP calibration methods and automatic torch check stations
- Hollow-wrist robots, dress pack design, and cable life management
- Wire feeder placement and liner routing for robotic MIG
- Robot kinematics: wrist singularities, joint limits, and reachability maps
- Welding positioners and coordinated multi-axis motion
- Torch angle planning: work angle, travel angle, and wire aim
- Offline programming and collision-checking for welding cells
- Seam tracking sensors and their mounting relative to the torch
- Torch cleaning stations and consumable change effects on TCP
- Thermal rating and duty cycle of air-cooled and water-cooled necks