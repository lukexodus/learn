## Tool Offset and Mounting Orientation Strategies

A **tool offset** is the rigid transform from the robot's mechanical interface frame (the flange) to the tool center point (TCP) and tool coordinate system. The **mounting orientation** is how the tool is rotated about the flange axis (clocking) and tilted relative to it. Together they decide whether the robot can reach the required poses, how far it stays from wrist singularities and joint limits, how the cables wrap, and how large the loads and calibration errors become. Good strategies set these values by design rather than by trial and error.

**Key Points**

- The tool offset has a position part $\mathbf{p}$ and an orientation part $R$. Both must be correct, because orientation errors grow with lever arm.
- Mounting tilt and clocking are design decisions that change wrist joint angles, singularity margin, cable wrap, and payload moment.
- The controller needs the nominal (CAD) offset as a starting point and a calibrated value for accuracy.
- Each distinct mounting orientation is a separate tool definition and must be calibrated and labeled on its own.

### Reference Frames and Conventions

The mechanical interface coordinate system is the frame attached to the flange. In ISO 9787 it has its origin at the centre of the mechanical interface, with the +Z axis pointing perpendicularly away from the interface. The tool coordinate system has its origin at the TCP, with axes that depend on the tool. As the standard's excerpt indicates, the tool +Z axis normally points in the tool's working direction, and for planar grippers the +Y axis lies in the plane of finger motion [excerpt text is partial]. [services.bis.gov.in +3](https://services.bis.gov.in/tmp/1734855328.pdf)

The flange X direction is tied to the locating feature. One vendor manual, for example, defines the flange X axis along the line from the flange center to the positioning pin hole, pointing away from the pin hole, and defines tool data as the position of the tool's leading end relative to this interface frame. For shaft interfaces, ISO 9409-2 aligns the optional orientation slot with the +Xm axis, so a pin on the end-effector keeps its orientation. Vendors differ in detail, so confirm the X direction and sign for each robot. [manualslib](https://manualslib.com/manual/1389310/Mitsubishi-Electric-Cr750-Q.html?page=170)[iteh](https://cdn.standards.iteh.ai/samples/36579/0797432f66da4a26973fbb1de0fefd50/ISO-9409-2-2002.pdf)

A **tool offset** is the pose of the TCP frame in the flange frame:

$${}^{F}T_{TCP}=\begin{bmatrix}R & \mathbf{p}\\ \mathbf{0}^{T} & 1\end{bmatrix}$$

Controllers differ in how they take the orientation part. Common choices are Euler or roll-pitch-yaw angles, quaternions, and rotation vectors, and units differ between millimeters and meters and between degrees and radians. Check the representation and units on every controller [Unverified for any specific software version].

### Anatomy of a Tool Offset

#### The Offset Stack

A real tool is a stack of parts: an adapter plate, possibly a force/torque sensor, a tool changer, and the end-effector. The offset is the product of the transforms through the stack:

$${}^{F}T_{TCP}=\prod_{i=1}^{n}{}^{i-1}T_{i}$$

Each part contributes a translation (its thickness or height) and possibly a rotation (clocking or tilt).

#### Using the Offset in Motion

For a desired TCP pose in the base frame, the controller computes the flange pose using the inverse offset:

$${}^{B}T_{F}={}^{B}T_{TCP}\left({}^{F}T_{TCP}\right)^{-1}$$

Any error in the offset therefore becomes a TCP error. Orientation error $\theta$ at lever arm $\ell$ gives a displacement of about:

$$\delta\approx\ell\,\theta$$

A 0.5° orientation error on a 200 mm tool moves the tip by about $200\times0.00873\approx1.75$ mm.

#### TCP Offset Versus Center of Gravity

The TCP offset describes where the process point is. The payload center of gravity (CoG) describes where the mass is. They are different points, and the controller needs both. For masses $m_i$ at positions $\mathbf{c}_i$ in the flange frame:

$$\mathbf{c}=\frac{\sum m_i\,\mathbf{c}_i}{\sum m_i}$$

and the inertia about the flange origin follows from the parallel axis theorem:

$$I=I_{cg}+m\left(\|\mathbf{c}\|^{2}\mathbf{1}-\mathbf{c}\,\mathbf{c}^{T}\right)$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-weight="bold" font-size="13" fill="currentColor">Tool Offset and Mounting Tilt, Side View (svg_diagram)</text>
<rect x="240" y="60" width="160" height="14" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="1.5" />
<text x="320" y="52" text-anchor="middle" fill="currentColor">Mechanical interface (flange)</text>
<circle cx="262" cy="67" r="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="252" y="92" text-anchor="end" fill="currentColor">pin hole</text>
<rect x="290" y="74" width="60" height="30" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-width="1.5" />
<line x1="320" y1="74" x2="320" y2="205" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="328" y="212" fill="currentColor">+Zm</text>
<line x1="320" y1="74" x2="395" y2="74" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="402" y="78" fill="currentColor">+Xm</text>
<line x1="320" y1="104" x2="395" y2="234" stroke="currentColor" stroke-opacity="0.35" stroke-width="14" />
<circle cx="395" cy="234" r="4" fill="currentColor" />
<line x1="320" y1="74" x2="395" y2="234" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<text x="388" y="165" fill="currentColor">p (position offset)</text>
<line x1="395" y1="234" x2="420" y2="277" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="426" y="284" fill="currentColor">+Zt</text>
<line x1="395" y1="234" x2="438" y2="209" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="442" y="206" fill="currentColor">+Xt</text>
<path d="M 320 164 A 60 60 0 0 0 350 156" fill="none" stroke="currentColor" stroke-width="1" />
<text x="330" y="180" fill="currentColor">β</text>
<text x="320" y="310" text-anchor="middle" fill="currentColor">Tool offset = position p and rotation R of the TCP frame relative to the flange frame</text>
<text x="320" y="330" text-anchor="middle" fill="currentColor">β: mounting tilt between the tool axis (+Zt) and the flange axis (+Zm)</text>
<text x="320" y="350" text-anchor="middle" fill="currentColor">Clocking: rotation of the tool about +Zm, set by the pin position. Schematic only.</text>
</svg>

### Orientation Strategies

| Strategy | Typical use | Benefits | Costs and limits |
| --- | --- | --- | --- |
| Collinear tool ($Z_t$ along $Z_m$) | Palletizing, vertical pick and place | Simple frames, intuitive jogging, short lever | Wrist can be singular when the tool axis aligns with the forearm |
| Right-angle tool (tool axis ⟂ flange axis) | Horizontal approach, reaching into side openings | Keeps the middle wrist joint away from zero for horizontal tasks | Larger moment, bulkier, more offset |
| Angled tool (typically 30° to 60°) | Mixed approach directions | Shifts wrist joint angles away from singularity | Added adapter, calibration of a compound offset |
| Lateral offset tool | Access around obstacles | Moves tool clear of the arm | Larger sweep when reorienting; extra moment |
| Clocked mounting | Cable and range management | Centers joint 6 range, keeps cables on the far side | Needs multiple pin positions and separate tool data |
| Symmetric or multi-position mounting | Parts with two-fold or four-fold symmetry | Halves or quarters the required roll range | Needs care to keep poses equivalent |
| Dual or multi-tool head | Pick and place with two grippers | Balanced load, fewer swaps | More mass and larger envelope |

#### Collinear Tool

The tool axis lies along the flange axis, so the TCP offset is a pure translation along $Z_m$. This is the simplest case for calibration, jogging in the tool frame, and payload data. The drawback is wrist singularity: when the tool points along the forearm direction, the middle wrist joint is near zero and the first and last wrist axes line up.

#### Right-Angle and Angled Tools

A tilt $\beta$ between the tool axis and the flange axis lets the robot work in postures that keep the wrist away from alignment. A horizontal tool approach with a collinear tool points the flange along the forearm and puts the wrist at a singularity. With a right-angle adapter the same task puts the middle wrist joint near 90°, a robust region. The cost is a longer lever arm and higher moment, so the adapter should be as compact and light as the process allows.

#### Lateral Offsets and Reorientation About the TCP

Many processes reorient the tool about the TCP while the TCP stays at a point on the workpiece (torch weaving, tilt compensation, orbital moves). For a distance $d$ between the wrist center (where the wrist axes meet) and the TCP, a reorientation by $\theta$ about the TCP moves the wrist center by about:

$$\Delta\approx d\,\theta$$

For $d=150$ mm and $\theta=30^\circ$ ($0.524$ rad) that is about 79 mm. For $d=300$ mm it is about 157 mm. Large offsets mean large arm motion for small tool rotations, which affects cycle time and may hit joint limits. A lateral offset $r$ from the joint 6 axis also gives a tangential TCP speed of $v=\omega r$ when joint 6 rotates, which for $r=150$ mm and $\omega=3$ rad/s is 0.45 m/s.

#### Clocking

Clocking is the rotation of the tool about the flange axis. It is set by the position of the locating pin and sets the rotation of the tool frame about $Z_m$. Use it to:

- Center the joint 6 range required by the task, so the joint stays away from its limits and the cables do not over-wrap.
- Place the cable or hose exit on the side away from the process and the workpiece.
- Orient sensor axes to match process directions.

A single-pin flange offers one clocking position. Clocking in steps (for example 90°) needs extra pin holes in the adapter, or separate adapters. Each clocked variant needs its own tool data, and each should be calibrated separately.

#### Symmetry

If a tool has $n$-fold symmetry about its approach axis (a two-finger gripper has 2-fold symmetry), poses rotated by $360^\circ/n$ are equivalent. The required roll range reduces from 360° to $360^\circ/n$, so the controller can choose the equivalent pose that keeps joint 6 near the middle of its range.

#### Multi-Tool Heads

Two tools on opposite sides of the flange axis balance each other. With equal masses $m$ at radius $r$ on opposite sides, the combined CoG lies on the axis and the static moment from the offset cancels. Each tool still needs its own TCP, and the active TCP must be selected correctly for each operation.

#### Sensors and Cameras

A force/torque sensor measures in its own axes. Mount it so its axes line up with the process directions (for example, sensor $Z$ along the approach direction) and enter its pose relative to the flange, so the controller can resolve forces in the tool frame and compensate gravity. A wrist camera needs the transform ${}^{F}T_{C}$ from hand-eye calibration, and the mounting should keep the TCP and the workpiece in the field of view without large offsets that amplify calibration error.

### Singularities and Joint Range

Most six-axis arms use a spherical wrist: axes 4, 5, and 6 meet at a point, with joint 5 in the middle. For that kind of wrist, the wrist determinant is proportional to the sine of the middle joint angle:

$$\det J_{wrist}\propto\sin q_5$$

Near $q_5=0$ (or 180°), axes 4 and 6 line up and the robot cannot freely rotate the tool. To produce a tool angular velocity $\omega$, the outer wrist joints need rates of roughly:

$$\dot q_{4},\,\dot q_{6}\sim\frac{\omega}{\sin q_5}$$

| $q_5$ | $1/\sin q_5$ |
| --- | --- |
| 1° | 57.3 |
| 5° | 11.5 |
| 10° | 5.76 |
| 20° | 2.92 |
| 30° | 2.00 |
| 45° | 1.41 |
| 90° | 1.00 |

Singular geometry varies between robot designs, and some arms have offset wrists. Use the manufacturer's kinematic model for real analysis. The simplified rule is to use mounting tilt so that the task keeps $q_5$ well away from 0° and 180° while staying inside its joint limits.

If the task needs the tool axis to span an angle range $\gamma$ relative to the forearm axis, a mounting tilt $\beta$ shifts the middle joint to roughly $q_5=\gamma+\beta$ in this simplified single-plane model [Inference]. Choosing $\beta$ so that the range $[\beta,\beta+\Delta\gamma]$ is centered near 90° maximizes the margin.

### Reach and Wrist Center

The wrist center position, not the TCP position, determines whether the arm can reach a point. A longer tool pushes the wrist center away from the TCP, so tool offset changes the reachable region. For a horizontal tool pointing outward, the wrist center must be $d$ closer to the base than the TCP, which reduces effective reach. For a tool pointing straight down, the TCP reach in the horizontal plane is unaffected, but the vertical position of the wrist center rises by $d$.

### Determining the Offset

1. **Nominal values from CAD.** Sum the stack: adapter thickness, sensor height, changer height, gripper TCP distance. Include the rotation of any clocked or tilted parts. This gives a good starting offset and shows what to expect during calibration.
2. **Calibration.** Use a multi-point routine that touches a fixed reference point from several orientations to find the TCP position, and an additional step to find the tool axis direction. Vision, tool measuring devices, and laser trackers are alternatives for higher accuracy.
3. **Checking.** Compare the calibrated value with the CAD value. A large difference points to a mounting error, a damaged tool, or a mistake in the stack.
4. **Orientation first for long tools.** The orientation part matters most for long tools, since errors scale with length.
5. **Recalibrate after events.** Crashes, tool changes without precise locating, and tip wear all shift the offset.

**TCP hold test.** Command the robot to rotate the tool about the TCP through several orientations while the TCP should stay put. Measure the deviation with a fixed pointer or dial gauge. The maximum deviation from the mean is a direct check of the offset:

$$e=\max_i\left\|\mathbf{p}_i-\bar{\mathbf{p}}\right\|$$

### Configuration Management

- Name each tool definition so it states the tool, the clocking, and the tilt (for example, `grip_A_clock90`).
- Mark the physical tool with an orientation indicator that matches the pin position.
- Store the nominal and calibrated values with the calibration date.
- Use pin positions or keying so that a tool can only be mounted in the orientations that have valid tool data.
- Require re-verification after any adapter or fastener change.

### Worked Example: Stack, Tilt, Clocking, and Payload

The script below computes the offset for a stack with a clocked gripper, scans standard tilt angles for the best singularity margin in a simplified task, picks a clocking position that keeps joint 6 inside a cable-limited range, estimates the arm motion for reorientation about the TCP, and combines the stack mass and CoG.

```python
import math
import numpy as np

def rot_z(deg):
    a = math.radians(deg); c, s = math.cos(a), math.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

def make_T(R=None, p=(0, 0, 0)):
    M = np.eye(4)
    if R is not None:
        M[:3, :3] = R
    M[:3, 3] = p
    return M

# 1. Offset stack (mm): adapter 25, sensor 30, changer 40, gripper clocked 45 deg
adapter = make_T(p=(0, 0, 25))
sensor = make_T(p=(0, 0, 30))
changer = make_T(p=(0, 0, 40))
gripper_mount = make_T(rot_z(45), (0, 0, 0))
gripper_tcp = make_T(p=(20, 0, 110))       # TCP 110 mm out, 20 mm lateral in gripper axes

F_T_TCP = adapter @ sensor @ changer @ gripper_mount @ gripper_tcp
p = F_T_TCP[:3, 3]
yaw = math.degrees(math.atan2(F_T_TCP[1, 0], F_T_TCP[0, 0]))
print(f"TCP position in flange frame (mm): ({p[0]:.3f}, {p[1]:.3f}, {p[2]:.3f})")
print(f"Tool yaw about +Zm (deg): {yaw:.1f}")

# 2. Mount tilt scan (simplified single-plane model: q5 = gamma + beta)
print("\nMount tilt scan (task: tool axis 0 to 40 deg from forearm axis)")
task_gamma = range(0, 41)
best = None
for beta in (0, 15, 30, 45, 60, 90):
    min_sin = min(abs(math.sin(math.radians(g + beta))) for g in task_gamma)
    amp = float("inf") if min_sin < 1e-9 else 1.0 / min_sin
    print(f"beta={beta:2d} deg: min|sin q5|={min_sin:.3f}, rate amplification={amp:.2f}")
    if best is None or min_sin > best[1]:
        best = (beta, min_sin)
print(f"Best standard tilt: {best[0]} deg")

# 3. Clocking scan for joint 6 range
psi = [-40, 10, 60, 120, 200]   # tool roll angles (deg) the task requires about the approach axis
limit = 150                      # usable joint 6 range, +/- deg, set by cabling
print(f"\nClocking scan (usable joint 6 range +/-{limit} deg)")
results = []
for phi in (0, 90, 180, 270):
    k = min((-1, 0, 1), key=lambda k: max(abs(v - phi + 360 * k) for v in psi))
    vals = [v - phi + 360 * k for v in psi]
    worst = max(abs(v) for v in vals)
    flag = "OK" if worst <= limit else "exceeds limit"
    print(f"phi={phi:3d} deg: q6 range [{min(vals)}, {max(vals)}] deg, "
          f"max |q6|={worst} deg ({flag})")
    results.append((worst, phi))
print(f"Best clocking: {min(results)[1]} deg")

# 4. Arm motion when reorienting about the TCP
print()
for d in (150, 300):
    print(f"Wrist-center-to-TCP distance {d} mm, reorient 30 deg about the TCP: "
          f"wrist center travels ~{d * math.radians(30):.1f} mm")

# 5. Combined payload of the stack
parts = [(0.4, 12.5), (0.6, 40.0), (0.9, 75.0), (1.5, 165.0)]   # (mass kg, CoG z mm)
m_tot = sum(m for m, _ in parts)
z_cg = sum(m * z for m, z in parts) / m_tot
moment = m_tot * 9.81 * z_cg / 1000.0
print(f"\nCombined mass {m_tot:.2f} kg, CoG z = {z_cg:.1f} mm, static moment = {moment:.2f} N*m")
```

**Output**

```plaintext
TCP position in flange frame (mm): (14.142, 14.142, 205.000)
Tool yaw about +Zm (deg): 45.0

Mount tilt scan (task: tool axis 0 to 40 deg from forearm axis)
beta= 0 deg: min|sin q5|=0.000, rate amplification=inf
beta=15 deg: min|sin q5|=0.259, rate amplification=3.86
beta=30 deg: min|sin q5|=0.500, rate amplification=2.00
beta=45 deg: min|sin q5|=0.707, rate amplification=1.41
beta=60 deg: min|sin q5|=0.866, rate amplification=1.15
beta=90 deg: min|sin q5|=0.766, rate amplification=1.31
Best standard tilt: 60 deg

Clocking scan (usable joint 6 range +/-150 deg)
phi=  0 deg: q6 range [-40, 200] deg, max |q6|=200 deg (exceeds limit)
phi= 90 deg: q6 range [-130, 110] deg, max |q6|=130 deg (OK)
phi=180 deg: q6 range [-220, 20] deg, max |q6|=220 deg (exceeds limit)
phi=270 deg: q6 range [50, 290] deg, max |q6|=290 deg (exceeds limit)
Best clocking: 90 deg

Wrist-center-to-TCP distance 150 mm, reorient 30 deg about the TCP: wrist center travels ~78.5 mm
Wrist-center-to-TCP distance 300 mm, reorient 30 deg about the TCP: wrist center travels ~157.1 mm

Combined mass 3.40 kg, CoG z = 101.2 mm, static moment = 3.37 N*m
```

The 20 mm lateral offset in the gripper's own axes appears rotated into the flange frame as $(14.14, 14.14)$ mm. Clocking therefore changes the direction of any lateral offset, which is why each clocked variant needs its own tool data. The tilt and clocking scans use simplified models, and real choices should use the robot's kinematic model and joint limits.

### Strategy Selection

```mermaid
flowchart TD
    A["Define approach directions<br/>and required tool rolls"] --> B{"Tool axis near the<br/>forearm axis for part<br/>of the task?"}
    B -- "Yes" --> C["Add mounting tilt:<br/>angled or right-angle adapter"]
    B -- "No" --> D["Collinear tool"]
    C --> E{"Required tool roll range<br/>fits the usable joint 6 range?"}
    D --> E
    E -- "No" --> F["Choose clocking or exploit<br/>tool symmetry"]
    E -- "Yes" --> G["Keep nominal clocking"]
    F --> H["Check reach, moment,<br/>and cable routing"]
    G --> H
    H --> I["Define tool data for each<br/>mounting variant and calibrate"]
```

```mermaid
flowchart LR
    A["CAD stack offset<br/>(nominal)"] --> B["Enter tool data<br/>in controller"]
    B --> C["Calibrate TCP position<br/>and axis direction"]
    C --> D["TCP hold test<br/>from several orientations"]
    D --> E{"Deviation within<br/>tolerance?"}
    E -- "No" --> F["Inspect mounting,<br/>repeat calibration"]
    F --> C
    E -- "Yes" --> G["Record values<br/>and date"]
    G --> H["Re-verify after crash,<br/>tool change, or wear"]
```

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Entering only the position offset and ignoring orientation | Tool axis misaligned; error grows with tool length | Define and calibrate the full offset |
| Wrong flange X convention or pin sign | Offset rotated about Zm | Check the robot's interface drawing |
| Mixed units or angle representations | Offsets off by orders of magnitude or wrong rotation | Verify units and representation on every controller |
| Using the same tool data for different clocking positions | TCP error after remounting | Separate, named tool data per variant |
| Collinear tool at a singular posture | High joint rates, speed limits, faults | Add tilt or change posture |
| Large lateral offset with large reorientation | Excess arm motion, joint limits | Shorten the offset or reduce reorientation |
| Wrong payload CoG | Dynamics errors, overload faults | Combine masses and CoG for the stack and verify |
| Joint 6 range ignored when picking clocking | Cable wrap, joint limit stops | Center the roll range by clocking |
| Tool wear not compensated | TCP drift | Re-measure at intervals |

### Design Checklist

- Frame conventions and the flange X direction confirmed for the robot
- Offset stack computed from CAD and documented
- Tilt chosen from the wrist singularity analysis
- Clocking chosen for joint 6 range and cable routing
- Symmetry used where the tool allows it
- Lever arm and moment checked against the robot's load limits
- Tool data defined for each mounting variant
- Calibration and TCP hold test completed and recorded
- Payload mass and CoG entered and verified
- Re-verification triggers defined

**Conclusion**

Tool offset and mounting orientation are design variables, not afterthoughts. The offset stack defines where the TCP is. Tilt and clocking decide how the wrist moves, how close it gets to singularities and limits, and how the cables behave. A good strategy starts from the task's approach directions and roll range, selects collinear, angled, or right-angle mounting and a clocking position accordingly, defines tool data for each variant, and verifies the result by calibration and a TCP hold test. Numerical values here are illustrative, so use the robot manufacturer's kinematics, limits, and procedures for final design.

**Related Topics**

- Tool center point (TCP) calibration methods
- Wrist singularities and manipulability analysis
- ISO 9787 coordinate systems and robot frame conventions
- Payload identification and CoG verification
- Hand-eye calibration for wrist-mounted cameras
- Force/torque sensor mounting and gravity compensation
- Dress packs, cable wrap, and joint 6 range management
- Dowel pins, keyed locating, and repeatable mounting
- Multi-tool heads and balanced end-effector design