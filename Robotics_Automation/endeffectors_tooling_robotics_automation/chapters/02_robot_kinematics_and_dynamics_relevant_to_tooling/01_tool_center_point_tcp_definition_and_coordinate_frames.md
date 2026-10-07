## Tool Center Point (TCP) Definition and Coordinate Frames


### Overview

The **Tool Center Point (TCP)** is a reference point, defined together with an orientation, that represents the "working location" of an end-effector. It is the point the robot controller drives along a programmed path: when a program commands a Cartesian move, the controller moves the TCP, not the flange, to the target pose. Examples of TCP locations include the tip of a welding wire (stick-out point), the center of the contact plane between vacuum cups and a workpiece, the midpoint between gripper fingertips, the tip of a dispensing needle, or the center of a screwdriver bit face.

A TCP is not just a point. It is a full **rigid-body transformation** (position plus orientation) from the robot's mechanical interface (the **flange** or tool mounting plate) to a frame attached to the tool. This frame is commonly called the **tool frame**, **TCP frame**, or **tool coordinate system**. Correctly defining it is a prerequisite for path accuracy, process quality, safe reorientation about the tool tip, and correct dynamic compensation.

**Key Points**

- The TCP frame is a homogeneous transform ${}^{F}T_{TCP}$ from the flange frame to the tool frame.
- All Cartesian motion, orientation changes (reorientation about the TCP), and tool-relative jogging depend on this transform.
- Terminology differs by vendor (TCP, tool data, tool frame, TOOL, UTOOL, tooldata), but the underlying mathematics is the same.
- The TCP transform describes geometry; it is separate from the payload definition (mass, center of gravity, inertia), which describes dynamics.

---

### The Chain of Coordinate Frames

A robot cell contains several coordinate frames linked by rigid transforms. Understanding the chain is essential to knowing what the TCP is defined relative to.

| Frame | Symbol | Description |
| --- | --- | --- |
| World (cell) frame | $\{W\}$ | Fixed reference for the whole cell, often a defined point on the floor or a fixture |
| Base (robot) frame | $\{B\}$ | Attached to the robot's fixed base; origin typically at the base of axis 1 |
| Flange frame | $\{F\}$ | Attached to the robot's mechanical interface (last link); also called the mechanical interface frame (ISO 9787 defines robot coordinate systems, and ISO 9409-1 defines the flange interface) |
| Tool frame (TCP) | $\{T\}$ | Attached to the tool; origin at the TCP |
| User/work-object frame | $\{U\}$ | Attached to a fixture, table, or workpiece; used to program relative to the part |
| Object frame | $\{O\}$ | Attached to the workpiece itself, offset from the user frame |

```mermaid
flowchart LR
    W["World frame {W}"] -->|"^W T_B (installation)"| B["Base frame {B}"]
    B -->|"^B T_F (forward kinematics, joint-dependent)"| F["Flange frame {F}"]
    F -->|"^F T_T (TCP calibration, fixed)"| T["Tool frame / TCP {T}"]
    W -->|"^W T_U (user-frame calibration)"| U["User frame {U}"]
    U -->|"^U T_O (part offset)"| O["Object frame {O}"]
    T -. "goal: align {T} with {O} or a path point" .-> O
```

The pose of the TCP in the base frame is the composition:

$${}^{B}T_{T} = {}^{B}T_{F}(\mathbf{q}) \; {}^{F}T_{T}$$

where $\mathbf{q}$ is the vector of joint angles, ${}^{B}T_{F}(\mathbf{q})$ is the forward kinematics of the robot to the flange, and ${}^{F}T_{T}$ is the constant TCP transform. Only the first factor changes as the robot moves; the second is a property of the mounted tool.

If the workpiece pose is known in the base frame as ${}^{B}T_{O}$, then the tool-to-object error the controller must drive to identity (for perfect alignment) is:

$${}^{T}T_{O} = \left({}^{B}T_{T}\right)^{-1} {}^{B}T_{O}$$



---

### Homogeneous Transform Representation

A rigid-body pose in 3D is represented by a $4 \times 4$ homogeneous transformation matrix:

$$T = \begin{bmatrix} R & \mathbf{p} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$$

where $R \in SO(3)$ is a $3 \times 3$ rotation matrix and $\mathbf{p} \in \mathbb{R}^{3}$ is the position of the frame origin expressed in the parent frame. Key properties:

- Composition: ${}^{A}T_{C} = {}^{A}T_{B}\,{}^{B}T_{C}$
- Inverse:

$$T^{-1} = \begin{bmatrix} R^{T} & -R^{T}\mathbf{p} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$$

- A point $\mathbf{x}_T$ expressed in the tool frame maps to the flange frame as $\begin{bmatrix}\mathbf{x}_F \\ 1\end{bmatrix} = {}^{F}T_{T}\begin{bmatrix}\mathbf{x}_T \\ 1\end{bmatrix}$.

#### Example: A Simple Welding Torch TCP

A torch is bolted to the flange with its wire tip located 280 mm along the flange $z$-axis and offset 60 mm along $x$, and the torch is tilted 15° about the flange $y$-axis.

$$R = R_y(15^\circ) = \begin{bmatrix} \cos 15^\circ & 0 & \sin 15^\circ \\ 0 & 1 & 0 \\ -\sin 15^\circ & 0 & \cos 15^\circ \end{bmatrix} \approx \begin{bmatrix} 0.9659 & 0 & 0.2588 \\ 0 & 1 & 0 \\ -0.2588 & 0 & 0.9659 \end{bmatrix}$$



$$\mathbf{p} = \begin{bmatrix} 60 \\ 0 \\ 280 \end{bmatrix} \text{ mm}$$

So ${}^{F}T_{T}$ has this $R$ and $\mathbf{p}$. If the controller is told to move the TCP to a seam point, it uses this transform to compute where the flange must be.

---

### Position and Orientation Parameterizations

Robot vendors store the orientation part of the TCP in different formats. The same rotation can be expressed several ways, and confusing them is a frequent source of errors.

| Representation | Parameters | Notes |
| --- | --- | --- |
| Euler angles / RPY | 3 angles (for example $\alpha,\beta,\gamma$) | Convention-dependent (axis order, intrinsic vs. extrinsic); subject to gimbal lock |
| Axis-angle (rotation vector) | 3 values ($\theta\hat{\mathbf{k}}$) | Compact; common in some collaborative robot interfaces |
| Unit quaternion | 4 values ($q_w, q_x, q_y, q_z$) | No gimbal lock; used internally by many controllers and libraries |
| Rotation matrix | 9 values | Unambiguous; redundant |

**Common vendor conventions (verify against the specific controller manual, since conventions and units vary by model and software version):**

| Vendor / Controller | TCP data name | Typical orientation format |
| --- | --- | --- |
| FANUC | UTOOL (tool frame number) | $X, Y, Z, W, P, R$ (degrees) |
| ABB | `tooldata` (`tframe`, `tload`) | Position in mm plus quaternion for orientation |
| KUKA | `TOOL_DATA` / `$TOOL` | $X, Y, Z, A, B, C$ (Euler-type angles, degrees) |
| Universal Robots | TCP setting | Position plus rotation vector (axis-angle, radians) |
| Yaskawa | Tool file | $X, Y, Z, Rx, Ry, Rz$ |

[Unverified] Exact field names and angle conventions can differ between controller generations and firmware versions; confirm in the manufacturer's documentation before entering values manually.

**Example: Converting Axis-Angle to a Rotation Matrix (Rodrigues' formula)**

For a rotation of angle $\theta$ about a unit axis $\hat{\mathbf{k}}$:

$$R = I + \sin\theta\, [\hat{\mathbf{k}}]_{\times} + (1 - \cos\theta)\, [\hat{\mathbf{k}}]_{\times}^{2}$$

where $[\hat{\mathbf{k}}]_{\times}$ is the skew-symmetric matrix of $\hat{\mathbf{k}}$.

```python
import numpy as np

def skew(k):
    return np.array([[0, -k[2], k[1]],
                     [k[2], 0, -k[0]],
                     [-k[1], k[0], 0]])

def rotvec_to_matrix(rv):
    theta = np.linalg.norm(rv)
    if theta < 1e-12:
        return np.eye(3)
    k = rv / theta
    K = skew(k)
    return np.eye(3) + np.sin(theta) * K + (1 - np.cos(theta)) * (K @ K)

def make_T(R, p):
    T = np.eye(4)
    T[:3, :3] = R
    T[:3, 3] = p
    return T

# Tool 280 mm out along flange Z, rotated 15 deg about Y
rv = np.array([0.0, np.deg2rad(15.0), 0.0])
T_F_T = make_T(rotvec_to_matrix(rv), np.array([60.0, 0.0, 280.0]))
print(np.round(T_F_T, 4))
```

---

### Default TCP and the Flange Frame

Before any tool is defined, controllers use a **default TCP**, which coincides with the flange frame (an identity transform). Jogging in "tool" mode with the default TCP rotates the robot about the center of the flange face, not about the actual tool tip. Reorientation with a correctly defined TCP causes the tool tip to remain stationary in space while the tool rotates about it.

Some controllers allow multiple stored tool frames (for example, numbered tool slots) that can be selected in the program. This supports multi-tool systems, tool changers, and dual-gripper heads, where each functional point has its own TCP.

---

### TCP Calibration Methods

The goal of calibration is to determine ${}^{F}T_{T}$ (position, and orientation when required) accurately. Three families of methods exist.

#### 1. Numeric (CAD-Based) Entry

The TCP transform is calculated from the tool's CAD model and typed directly into the controller.

- **Pros**: fast, no touch-up movement, repeatable across identical tools.
- **Cons**: ignores manufacturing tolerances, assembly errors, and wear; accuracy is limited by how well the physical tool matches the CAD.

Useful for grippers with well-machined mounting faces where the nominal geometry is trusted, and as an initial estimate before refinement.

#### 2. Multi-Point (Touch-Up) Position Calibration

The robot is jogged so the tool tip touches the same fixed reference point (for example, a sharp pointer or a calibration cone) from several different orientations, typically 4 to 6 poses. Because the tip location $\mathbf{r}$ in the base frame is fixed while the flange poses differ, the tip position in the flange frame $\mathbf{t}$ can be solved from:

$$R_{i}\,\mathbf{t} + \mathbf{p}_{i} = \mathbf{r} \quad \text{for } i = 1, \dots, n$$

where $(R_i, \mathbf{p}_i)$ is the flange pose in the base frame for the $i$-th touch. Subtracting the equation for pose $i$ from pose $j$ eliminates $\mathbf{r}$:

$$(R_{i} - R_{j})\,\mathbf{t} = \mathbf{p}_{j} - \mathbf{p}_{i}$$

Stacking the equations for multiple pairs yields an overdetermined linear system, solved by least squares:

$$\begin{bmatrix} R_{1} - R_{2} \\ R_{2} - R_{3} \\ \vdots \\ R_{n-1} - R_{n} \end{bmatrix} \mathbf{t} = \begin{bmatrix} \mathbf{p}_{2} - \mathbf{p}_{1} \\ \mathbf{p}_{3} - \mathbf{p}_{2} \\ \vdots \\ \mathbf{p}_{n} - \mathbf{p}_{n-1} \end{bmatrix} \quad \Rightarrow \quad \hat{\mathbf{t}} = \left(A^{T}A\right)^{-1}A^{T}\mathbf{b}$$

The residual, computed as the spread of the estimated tip positions in the base frame, indicates calibration quality. Diverse orientations (large rotation differences between touches) improve the conditioning of the problem; nearly identical orientations make $A$ ill-conditioned.

```python
import numpy as np

def calibrate_tcp_position(flange_poses):
    """
    flange_poses: list of 4x4 arrays ^B T_F for touches on the same fixed point.
    Returns t (3,) tip position in the flange frame and the fixed point r in base frame.
    Solves the stacked system [R_i  -I][t; r] = -p_i via least squares.
    """
    A_rows, b_rows = [], []
    for T in flange_poses:
        R, p = T[:3, :3], T[:3, 3]
        A_rows.append(np.hstack([R, -np.eye(3)]))
        b_rows.append(-p)
    A = np.vstack(A_rows)
    b = np.concatenate(b_rows)
    x, *_ = np.linalg.lstsq(A, b, rcond=None)
    return x[:3], x[3:]

# Usage: t_flange, r_base = calibrate_tcp_position(poses)
```

This formulation solves for both the unknown tip offset $\mathbf{t}$ and the unknown fixed point $\mathbf{r}$ simultaneously, which is the standard "pivot calibration" approach.

#### 3. Orientation Calibration

Position calibration gives only the TCP origin. To define orientation (for example, the direction of the tool $z$-axis along a torch axis or a gripper approach direction), additional steps are used:

- **Two-point / three-point methods**: the robot is moved so the tool axis is aligned with a known direction (for example, along a reference edge or gauge), and the axis direction is recorded.
- **Alignment to a known frame**: the tool is made to coincide with a calibrated user frame or reference block; the orientation is derived from the flange pose at alignment.
- **Vision-assisted or laser-based calibration**: automatic measurement systems (touch probes, light-curtain or camera-based TCP measurement units) determine the tip position and axis direction with higher repeatability than manual jogging.

**Practical guidance:**

- Use a sharp, rigid pointer or reference fixture and avoid touching soft or deformable features.
- Choose calibration orientations spanning wide angular ranges (at least 30° to 45° differences are commonly recommended in practice).
- Repeat calibration after any collision, tool change without a precise changer, or tool wear (for example, wire cut-back in welding).
- Record the calibration residual; a large residual signals poor measurement or a bent tool.

---

### Choosing TCP Placement and Axis Convention

#### Where to Place the Origin

| Tool type | Recommended TCP origin | Rationale |
| --- | --- | --- |
| Arc welding torch | Wire tip at the nominal stick-out | Path control and seam tracking act on the wire tip |
| Spot welding gun | Center of the electrode tips contact point | Force and position are defined at the electrode contact |
| Parallel gripper | Midpoint between jaw contact surfaces at the grasp plane | Symmetric grasp centering simplifies part placement |
| Vacuum gripper | Center of the cup pattern on the part surface plane | Aligns the pick location with the part's surface |
| Dispensing needle | Needle tip | Bead placement is referenced to the needle tip |
| Screwdriver | Center of the bit tip, on the screw axis | Torque axis and insertion direction coincide |
| Deburring/grinding tool | Contact point of the tool on the surface (or tool center for ball-end tools) | Contact-based processes benefit from a contact-referenced TCP |

#### Axis Convention

A widely used convention (not universal) is to align the tool $z$-axis with the **approach direction**, pointing from the tool toward the workpiece, so that a positive tool-$z$ move advances the tool into the part. Common secondary conventions:

- Tool $x$-axis along the direction of travel or along the gripper's jaw opening direction.
- Tool $y$ completes the right-handed frame: $\hat{\mathbf{y}} = \hat{\mathbf{z}} \times \hat{\mathbf{x}}$.

Adopting a consistent convention across all tools in a cell reduces programming errors, particularly when tools are exchanged.

```mermaid
flowchart TD
    A[Mount tool on flange] --> B{Tool geometry trusted?}
    B -- Yes --> C[Enter CAD-derived TCP numerically]
    B -- No --> D[Perform multi-point touch-up calibration]
    C --> E[Calibrate orientation if process needs it]
    D --> E
    E --> F[Verify by reorientation test]
    F --> G{Tip drift within tolerance?}
    G -- No --> D
    G -- Yes --> H[Enter payload data and save tool data]
```

---

### Verification of the TCP

After calibration, verify the result with a **reorientation test**: jog the robot in tool-reorientation mode so it rotates about the TCP (about each tool axis in turn) with the tool tip near a fixed reference point.

- If the TCP is correct, the tip stays fixed in space; only the tool orientation changes.
- If the tip visibly sweeps or wobbles, the TCP has an error. The magnitude of tip movement grows with the angle rotated and with the offset error.

For a TCP position error vector $\Delta\mathbf{t}$ in the flange frame, a reorientation of the flange by rotation $R_{\Delta}$ moves the tip by approximately:

$$\Delta\mathbf{x} \approx (R_{\Delta} - I)\,\Delta\mathbf{t}$$

so a 5 mm offset error and a 30° reorientation can displace the tip by roughly $2\,\sin(15^\circ) \times 5\ \text{mm} \approx 2.6\ \text{mm}$, consistent with the observed sweep. This relationship explains why long tools with small angular errors, or tools with imprecise offsets, produce large tip errors.

**Other checks:**

- Compare a taught point at two very different tool orientations; the tip location should coincide.
- Measure a known distance (for example, between two touches on a gauge) and compare with the true value.
- Track TCP drift periodically (for example, weekly for welding, or after any collision) using an automated TCP checking unit where available.

---

### TCP Error Propagation and Accuracy

An error in the TCP directly translates to a Cartesian positioning error at the tool tip. The tip position in the base frame is:

$$\mathbf{x}_{tip} = \mathbf{p}_{F} + R_{F}\,\mathbf{t}$$

where $(R_F, \mathbf{p}_F)$ is the flange pose. If $\mathbf{t}$ carries an error $\delta\mathbf{t}$, the tip error is:

$$\delta\mathbf{x} = R_{F}\,\delta\mathbf{t}$$

This has two implications:

- The error magnitude equals $|\delta\mathbf{t}|$ regardless of orientation, but its direction rotates with the flange, so the error appears to change as the tool reorients.
- Orientation errors in the TCP produce position errors that scale with the distance from the flange to the tool tip: a small angular error $\delta\theta$ over a tool length $L$ gives a tip error of about $L\,\delta\theta$ (for small angles). For example, a 0.5° error over a 300 mm tool produces about $300 \times 0.00873 \approx 2.6$ mm at the tip.

**Consequence for application:** Processes with tight tolerances (laser welding, precision dispensing, screwdriving into small holes) require careful TCP calibration and periodic verification. Compliance devices and tactile or vision-based correction can compensate for residual errors, but do not replace a correct TCP.

---

### TCP Versus Payload Definition

The TCP and payload are separate but related tool parameters; both must be configured for accurate control.

| Parameter | Describes | Effect if wrong |
| --- | --- | --- |
| TCP transform ${}^{F}T_{T}$ | Geometry: where the working point is and how it is oriented | Path errors, wrong reorientation behavior, misplaced process points |
| Payload mass $m$ | Mass of tool plus carried part | Dynamic model error, reduced accuracy, possible overload faults |
| Payload center of gravity $\mathbf{c}$ | CoG position relative to the flange | Incorrect gravity and inertial compensation, motor torque errors |
| Payload inertia tensor $I$ | Rotational inertia about the CoG | Incorrect dynamic compensation during rapid reorientation |

The payload's CoG is generally different from the TCP; for example, a torch's mass center is near the torch body, not at the wire tip. Setting the CoG equal to the TCP is a common mistake. Many controllers offer load identification routines that estimate payload parameters by moving the robot through test motions and measuring joint torques; the accuracy of such routines depends on the robot model and its sensing.

---

### Dynamic and Changing TCPs

Several scenarios require the TCP to change during operation.

| Scenario | Handling |
| --- | --- |
| Tool changer with multiple tools | Store a separate tool frame per tool; select the correct one after each change; use precise, repeatable changers to avoid recalibration |
| Gripper holding a part | Optionally define a second TCP at the part's functional point (for example, the point to be placed), or transform the grasped part's frame into the tool frame |
| Wear (welding wire, electrodes, abrasives) | Automatic TCP correction routines, wire-cut-and-measure cycles, or scheduled recalibration |
| Multi-function head (gripper plus dispenser) | Multiple frames for each functional point, selected by process step |
| External TCP (stationary tool) | The tool is fixed in the cell and the robot holds the part; the "TCP" refers to a frame on the part, and paths are defined relative to the stationary tool |

#### External (Stationary) TCP

In applications such as polishing, deburring against a fixed belt or spindle, or dispensing onto a held part, the tool is fixed and the robot moves the workpiece. Vendors implement this as an "external TCP" or "fixed tool" mode: the path is defined for the part frame relative to a stationary tool frame. Mathematically:

$${}^{B}T_{part\_in\_tool} = \left({}^{B}T_{T_{ext}}\right)^{-1}\,{}^{B}T_{F}\,{}^{F}T_{part}$$

where ${}^{B}T_{T_{ext}}$ is the fixed pose of the stationary tool frame in the base frame and ${}^{F}T_{part}$ is the transform from the flange to the grasped part frame (which must be calibrated by the grasp pose).

---

### Tool Frame Interaction with User and Object Frames

Programming relative to the part is done by combining the tool frame with a user (work) frame.

**Motion definition:** A target expressed in the user frame as ${}^{U}T_{target}$ yields a base-frame target:

$${}^{B}T_{target} = {}^{B}T_{U}\,{}^{U}T_{target}$$

and the controller solves inverse kinematics so that ${}^{B}T_{F}\,{}^{F}T_{T} = {}^{B}T_{target}$, that is:

$${}^{B}T_{F} = {}^{B}T_{target}\,\left({}^{F}T_{T}\right)^{-1}$$

Consequently, if the fixture shifts, only ${}^{B}T_{U}$ needs recalibration and all taught points relative to it remain valid. If the tool is replaced, only ${}^{F}T_{T}$ changes, and existing paths defined for the TCP remain valid after recalibration, illustrating the value of separating tool, user, and base frames.

**Example: Tool Offset Compensation After a Tool Swap**

A gripper of length 200 mm is replaced by a longer gripper of 230 mm. Without updating the TCP, every programmed point would place the fingertips 30 mm off. After updating ${}^{F}T_{T}$ with $\mathbf{p} = [0,\,0,\,230]^{T}$ mm, the same program places the fingertips at the intended positions, and the flange automatically stops 30 mm farther from the part.

---

### Software and Integration Examples

#### Setting a TCP in ROS 2 (URDF)

In ROS-based systems, a tool frame is usually a fixed link/joint appended to the robot description, and the planning group's end-effector link is set to it.

```xml
<link name="tool0"/>          <!-- flange frame -->
<link name="tcp_link"/>       <!-- tool center point frame -->

<joint name="tool0_to_tcp" type="fixed">
  <parent link="tool0"/>
  <child link="tcp_link"/>
  <origin xyz="0.060 0.0 0.280" rpy="0 0.2618 0"/>  <!-- 15 deg about Y in radians -->
</joint>
```

Motion planning frameworks (for example, MoveIt) use the specified tip link as the target of Cartesian goals, so declaring `tcp_link` as the end-effector tip link makes planning target the TCP.

#### Setting a TCP on a Universal Robots Controller (URScript)

```python
# Set TCP: [x, y, z, rx, ry, rz], meters and axis-angle radians
set_tcp(p[0.060, 0.0, 0.280, 0.0, 0.2618, 0.0])
# Set payload: mass (kg), center of gravity [x, y, z] (meters)
set_payload(2.4, [0.0, 0.0, 0.10])
```

[Unverified] Command signatures and available options can vary by software version; consult the current URScript manual for the installed release.

#### TCP Transform Composition in Python

```python
import numpy as np

def compose(*Ts):
    out = np.eye(4)
    for T in Ts:
        out = out @ T
    return out

def invert(T):
    R, p = T[:3, :3], T[:3, 3]
    Ti = np.eye(4)
    Ti[:3, :3] = R.T
    Ti[:3, 3] = -R.T @ p
    return Ti

# Given: base->flange from forward kinematics, flange->tcp from calibration
def tcp_pose_in_base(T_B_F, T_F_T):
    return compose(T_B_F, T_F_T)

# Required flange pose to place TCP at a desired base-frame pose
def flange_for_desired_tcp(T_B_T_desired, T_F_T):
    return compose(T_B_T_desired, invert(T_F_T))
```

---

### Common Pitfalls and Troubleshooting

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Using the default (flange) TCP | Tool sweeps during reorientation; taught points shift with orientation | Define and select the correct TCP before teaching points |
| Wrong Euler-angle convention | Tool axis points in an unexpected direction | Confirm axis order, intrinsic/extrinsic convention, and units (degrees vs. radians) |
| Insufficient orientation diversity in multi-point calibration | High residual, poorly conditioned solution | Add touches with larger angular separation across different axes |
| Bent or worn tool after a collision | TCP no longer matches physical tip | Recalibrate; inspect and replace damaged tooling |
| Confusing TCP with payload CoG | Dynamic errors, protective stops, sag | Configure TCP (geometry) and payload (mass, CoG, inertia) separately |
| Points taught with one TCP, program run with another | Systematic offset in all positions | Store tool frame selection with each program; validate after changes |
| Poor tool-changer repeatability | Position drift after swaps | Use precision changers; recalibrate or apply changer offsets |
| Ignoring thermal expansion or wire stick-out variation | Slow drift in process accuracy | Schedule TCP checks; use automatic wire-measure or touch-sensing cycles |
| Left-handed or inconsistent axes | Mirrored motions | Enforce right-handed frames and consistent axis conventions across tools |

---

### Quick Reference: TCP Workflow

1. Mount the tool and confirm all interfaces are secure (loose tools invalidate calibration).
2. Choose the TCP origin and axis convention appropriate to the process.
3. Obtain an initial estimate from CAD or measurement.
4. Refine using multi-point calibration, with diverse orientations, and calibrate orientation if the process requires it.
5. Store the tool frame in a numbered slot or named tool data object.
6. Enter payload mass, CoG, and inertia separately.
7. Verify with reorientation tests and known-distance checks.
8. Document the TCP values, calibration date, method, and residual.
9. Schedule periodic verification and recalibration after collisions or tool changes.

---

### Conclusion

The Tool Center Point is the bridge between the robot's kinematic chain and the physical task: it is a rigid transform ${}^{F}T_{T}$ from the flange to a frame attached to the tool's working point, and every Cartesian motion, reorientation, and process-relative movement depends on it. Understanding the chain of frames (world, base, flange, tool, user, object), the homogeneous-transform mathematics, and the calibration methods (numeric, multi-point, and orientation-based) allows an engineer to define, verify, and maintain TCPs accurately. Because TCP errors map directly to tip errors that grow with tool length and reorientation angle, disciplined calibration, verification by reorientation tests, and separation of the TCP from the payload definition are essential for repeatable, high-quality robotic processes.

**Related Topics**

- Forward and inverse kinematics of serial manipulators (Denavit-Hartenberg and product-of-exponentials formulations)
- User-frame and work-object calibration procedures
- Payload identification and dynamic compensation (mass, center of gravity, inertia)
- Tool changer repeatability and multi-tool frame management
- Automatic TCP measurement systems (laser, touch, and vision-based)
- Robot absolute accuracy versus repeatability and kinematic calibration
- Rotation representations (quaternions, Euler conventions, singularities)
- Force/torque sensing frames and gravity compensation at the tool
- External TCP and stationary-tool programming strategies
- Offline programming and simulation of tool frames