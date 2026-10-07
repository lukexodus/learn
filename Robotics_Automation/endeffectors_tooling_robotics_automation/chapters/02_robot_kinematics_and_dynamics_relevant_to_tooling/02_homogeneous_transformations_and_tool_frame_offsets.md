## Homogeneous Transformations and Tool Frame Offsets


### Overview

A **homogeneous transformation** is a $4 \times 4$ matrix that encodes both the orientation and the position of one coordinate frame relative to another. It lets a robot programmer or controller express rotation and translation in a single matrix, so that chains of frames (world, base, flange, tool, workpiece) can be composed with ordinary matrix multiplication. A **tool frame offset** is the constant homogeneous transform from the robot's flange (mechanical interface) to a frame attached to the end-effector's working point. Together, these tools answer the core tooling question: given where the robot's joints put the flange, where is the tool tip, and given where the tool tip must go, where must the flange be?

Refresher on the **Tool Center Point (TCP)**: the TCP is the working reference point of an end-effector (for example, a welding wire tip or the midpoint between gripper fingertips), and the tool frame is the coordinate frame attached at that point. The tool frame offset is the numerical description of the TCP relative to the flange.

**Key Points**

- A homogeneous transform ${}^{A}T_{B}$ describes frame $\{B\}$ as seen from frame $\{A\}$ and also maps coordinates from $\{B\}$ into $\{A\}$.
- Composition is matrix multiplication, and order matters because rotations and translations do not commute.
- The tool offset ${}^{F}T_{T}$ is constant for a rigidly mounted tool, while the flange pose ${}^{B}T_{F}(\mathbf{q})$ changes with joint angles.
- Inverting a transform is inexpensive and numerically stable when exploiting the structure $R^{T}$ and $-R^{T}\mathbf{p}$.

---

### Rigid Body Motion and the Need for Homogeneous Coordinates

A rigid transformation of a point $\mathbf{x}$ in 3D consists of a rotation $R$ followed by a translation $\mathbf{p}$:

$$\mathbf{x}' = R\,\mathbf{x} + \mathbf{p}$$

This is an affine operation, not a linear one, because of the additive $\mathbf{p}$. Chaining several such operations by hand produces nested expressions such as $R_2(R_1\mathbf{x} + \mathbf{p}_1) + \mathbf{p}_2$. Appending a fourth coordinate equal to 1 to each point (homogeneous coordinates) turns the affine map into a single matrix product:

$$\begin{bmatrix} \mathbf{x}' \\ 1 \end{bmatrix} = \begin{bmatrix} R & \mathbf{p} \\ \mathbf{0}^{T} & 1 \end{bmatrix} \begin{bmatrix} \mathbf{x} \\ 1 \end{bmatrix}$$

The matrix

$$T = \begin{bmatrix} R & \mathbf{p} \\ \mathbf{0}^{T} & 1 \end{bmatrix} \in SE(3)$$

is a member of the **Special Euclidean group** $SE(3)$, the set of all rigid-body motions in 3D. Directions (free vectors) use a fourth coordinate of 0, so they rotate but do not translate:

$$\begin{bmatrix} \mathbf{v}' \\ 0 \end{bmatrix} = T \begin{bmatrix} \mathbf{v} \\ 0 \end{bmatrix} \quad \Rightarrow \quad \mathbf{v}' = R\,\mathbf{v}$$

#### Properties of the Rotation Block

$R \in SO(3)$ satisfies:

$$R^{T}R = I, \qquad \det R = +1$$

The columns of $R$ are the unit axes of the child frame expressed in the parent frame. This gives a direct way to read a transform: for ${}^{A}T_{B}$, the first three columns of the rotation block are the directions of $\hat{x}_B$, $\hat{y}_B$, $\hat{z}_B$ in $\{A\}$, and $\mathbf{p}$ is the origin of $\{B\}$ in $\{A\}$.

---

### Anatomy and Interpretation

| Element | Meaning |
| --- | --- |
| ${}^{A}T_{B}$ | Pose of frame $\{B\}$ relative to frame $\{A\}$ |
| Rotation block ${}^{A}R_{B}$ | Orientation of $\{B\}$ axes expressed in $\{A\}$ |
| Position ${}^{A}\mathbf{p}_{B}$ | Origin of $\{B\}$ expressed in $\{A\}$ |
| Point mapping | ${}^{A}\mathbf{x} = {}^{A}T_{B}\,{}^{B}\mathbf{x}$ |

A transform has two equivalent interpretations, and switching between them prevents confusion:

1. **Description**: it describes where frame $\{B\}$ sits relative to $\{A\}$.
2. **Mapping**: it converts coordinates of a point from $\{B\}$ into $\{A\}$.
3. **Operator** (a third reading): it moves a point or frame by the rigid motion it encodes.

---

### Elementary Transformations

The building blocks are pure rotations about the coordinate axes and pure translations.

#### Basic Rotations

$$R_x(\theta) = \begin{bmatrix} 1 & 0 & 0 \\ 0 & \cos\theta & -\sin\theta \\ 0 & \sin\theta & \cos\theta \end{bmatrix}$$



$$R_y(\theta) = \begin{bmatrix} \cos\theta & 0 & \sin\theta \\ 0 & 1 & 0 \\ -\sin\theta & 0 & \cos\theta \end{bmatrix}$$



$$R_z(\theta) = \begin{bmatrix} \cos\theta & -\sin\theta & 0 \\ \sin\theta & \cos\theta & 0 \\ 0 & 0 & 1 \end{bmatrix}$$

#### Pure Translation

$$\text{Trans}(\mathbf{d}) = \begin{bmatrix} I & \mathbf{d} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$$

#### Pure Rotation as a $4 \times 4$ Matrix

$$\text{Rot}(R) = \begin{bmatrix} R & \mathbf{0} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$$

Any rigid transform decomposes as a translation followed by a rotation in a specific order:

$$T = \text{Trans}(\mathbf{p})\,\text{Rot}(R)$$

Note that $\text{Trans}(\mathbf{p})\,\text{Rot}(R)$ equals the matrix above, whereas $\text{Rot}(R)\,\text{Trans}(\mathbf{p})$ would yield position $R\mathbf{p}$ instead, a different transform.

---

### Composition and Order of Operations

Given ${}^{A}T_{B}$ and ${}^{B}T_{C}$, the pose of $\{C\}$ relative to $\{A\}$ is:

$${}^{A}T_{C} = {}^{A}T_{B}\;{}^{B}T_{C}$$

Written out in blocks:

$${}^{A}T_{C} = \begin{bmatrix} {}^{A}R_{B}\,{}^{B}R_{C} & {}^{A}R_{B}\,{}^{B}\mathbf{p}_{C} + {}^{A}\mathbf{p}_{B} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$$

Reading rule for chains: adjacent inner frame labels cancel (${}^{A}T_{B}\,{}^{B}T_{C}$ yields ${}^{A}T_{C}$).

#### Post-Multiplication Versus Pre-Multiplication

| Multiplication | Motion interpretation | Typical use |
| --- | --- | --- |
| Post-multiply: $T_{new} = T\,\Delta$ | $\Delta$ is applied in the **current (moving) frame** | Tool-relative jogging, "move 10 mm along tool Z" |
| Pre-multiply: $T_{new} = \Delta\,T$ | $\Delta$ is applied in the **fixed (reference) frame** | World-relative jogging, "move 10 mm along world X" |

**Example: Tool-Relative Versus World-Relative Motion**

Let the TCP pose in the base frame be ${}^{B}T_{T}$. To advance the tool 10 mm along its own approach axis ($\hat{z}_T$):

$${}^{B}T_{T}^{new} = {}^{B}T_{T}\,\text{Trans}\left([0, 0, 10]^{T}\right)$$

To instead advance it 10 mm along the base $z$-axis:

$${}^{B}T_{T}^{new} = \text{Trans}\left([0, 0, 10]^{T}\right)\,{}^{B}T_{T}$$

If the tool is tilted, these produce different tip positions, illustrating why the order of multiplication encodes which frame the motion is expressed in.

#### Non-Commutativity

Generally $T_1 T_2 \neq T_2 T_1$. For instance, rotating 90° about $z$ and then translating along $x$ differs from translating along $x$ and then rotating 90° about $z$ (in the fixed-frame sense). This is the reason tool offsets must be specified with a defined order and convention.

---

### Inversion of Homogeneous Transforms

Because $R^{-1} = R^{T}$, the inverse is computed without a general matrix inversion:

$$T^{-1} = \begin{bmatrix} R^{T} & -R^{T}\mathbf{p} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$$

Verification:

$$T\,T^{-1} = \begin{bmatrix} R\,R^{T} & -R\,R^{T}\mathbf{p} + \mathbf{p} \\ \mathbf{0}^{T} & 1 \end{bmatrix} = \begin{bmatrix} I & \mathbf{0} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$$

The inverse reverses the frame relationship: $({}^{A}T_{B})^{-1} = {}^{B}T_{A}$.

This structured inverse is faster, and it preserves orthogonality better than a generic numerical inverse, which matters when repeated compositions accumulate floating-point error.

---

### The Kinematic Chain and Tool Offset

#### Frame Chain

```mermaid
flowchart LR
    B["Base {B}"] -->|"^B T_F(q): forward kinematics"| F["Flange {F}"]
    F -->|"^F T_T: tool offset (constant)"| T["Tool / TCP {T}"]
    B -->|"^B T_U: user frame (fixture calibration)"| U["User frame {U}"]
    U -->|"^U T_O: object/part offset"| O["Workpiece {O}"]
    T -. "TCP is driven to coincide with a target on {O}" .-> O
```

#### Forward Direction: Where Is the Tool Tip?

$${}^{B}T_{T} = {}^{B}T_{F}(\mathbf{q})\;{}^{F}T_{T}$$

Here ${}^{B}T_{F}(\mathbf{q})$ comes from the robot's forward kinematics (for example, a chain of Denavit-Hartenberg link transforms), and ${}^{F}T_{T}$ is the tool offset.

#### Inverse Direction: Where Must the Flange Be?

To place the TCP at a desired pose ${}^{B}T_{T}^{*}$, the flange target passed to inverse kinematics is:

$${}^{B}T_{F}^{*} = {}^{B}T_{T}^{*}\;\left({}^{F}T_{T}\right)^{-1}$$

This is what a robot controller computes internally every time a Cartesian target is commanded with a non-default TCP active.

#### Composite Chain to a Workpiece Feature

For a target defined on a fixture-mounted part:

$${}^{B}T_{T}^{*} = {}^{B}T_{U}\;{}^{U}T_{O}\;{}^{O}T_{G}$$

where $\{G\}$ is a goal frame on the workpiece (for example, a grasp frame). The controller needs the flange pose:

$${}^{B}T_{F}^{*} = {}^{B}T_{U}\;{}^{U}T_{O}\;{}^{O}T_{G}\;\left({}^{F}T_{T}\right)^{-1}$$

**Key Points**

- If the fixture moves, only ${}^{B}T_{U}$ changes.
- If the part variant changes, only ${}^{U}T_{O}$ or ${}^{O}T_{G}$ changes.
- If the tool changes, only ${}^{F}T_{T}$ changes.
- This modularity is the main engineering benefit of representing the cell as a frame chain.

---

### Tool Frame Offsets in Detail

#### Definition

The tool frame offset is the constant transform:

$${}^{F}T_{T} = \begin{bmatrix} {}^{F}R_{T} & {}^{F}\mathbf{p}_{T} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$$

The vector ${}^{F}\mathbf{p}_{T}$ is the **translational offset** (the TCP location from the flange origin, in flange coordinates), and ${}^{F}R_{T}$ is the **rotational offset** (the tool axes relative to the flange axes).

#### Decomposing Offsets by Mounting Geometry

Many tools are described in stages: an adapter plate, a changer, a body, and a working element. Each stage contributes its own transform, and the total offset is their product:

$${}^{F}T_{T} = {}^{F}T_{P}\;{}^{P}T_{C}\;{}^{C}T_{K}\;{}^{K}T_{T}$$

where $\{P\}$ is the adapter plate, $\{C\}$ the tool changer, $\{K\}$ the tool body, and $\{T\}$ the working point. Composing stages lets an engineer swap an adapter or finger length by editing one factor.

**Example: Gripper With Adapter, Changer, and Extended Fingers**

| Stage | Transform | Description |
| --- | --- | --- |
| Flange to adapter plate | $\text{Trans}(0,0,20)$ mm | 20 mm thick adapter |
| Adapter to changer | $\text{Trans}(0,0,45)$ mm | Changer master and tool plates stacked |
| Changer to gripper body | $\text{Trans}(0,0,60)$ mm | Gripper housing height to the finger mounting face |
| Gripper body to TCP | $\text{Trans}(0,0,95)$ mm | Finger length to the grasp plane |

Total translation: $20 + 45 + 60 + 95 = 220$ mm along flange $z$. If the fingers are replaced by ones 15 mm longer, only the last factor changes to 110 mm, giving 235 mm.

#### Pure-Translation Offsets and Orientation-Preserving Tools

If the tool axes are parallel to the flange axes, ${}^{F}R_{T} = I$ and the offset is a pure translation. Then orientation reorientation about the TCP reduces to rotating the flange about a point, and the tool orientation equals the flange orientation.

#### Tilted Tools

Many tools mount at an angle. A torch inclined by $\alpha$ about the flange $y$-axis with a tip located at $\mathbf{p}$ is:

$${}^{F}T_{T} = \begin{bmatrix} R_y(\alpha) & \mathbf{p} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$$

**Example: Numerical Torch Offset**

Let $\alpha = 20^\circ$, $\mathbf{p} = [50,\;0,\;300]^{T}$ mm. Then $\cos 20^\circ \approx 0.9397$ and $\sin 20^\circ \approx 0.3420$:

$${}^{F}T_{T} \approx \begin{bmatrix} 0.9397 & 0 & 0.3420 & 50 \\ 0 & 1 & 0 & 0 \\ -0.3420 & 0 & 0.9397 & 300 \\ 0 & 0 & 0 & 1 \end{bmatrix}$$

The tool's approach axis ($\hat{z}_T$) expressed in the flange frame is the third column of $R$: $[0.3420,\;0,\;0.9397]^{T}$, tilted 20° from the flange $z$-axis.

---

### Worked Example: From Joint Angles to Tool Tip

Consider a simplified planar-in-3D illustration with a flange pose in the base frame given by:

$${}^{B}T_{F} = \begin{bmatrix} 0 & -1 & 0 & 600 \\ 1 & 0 & 0 & 200 \\ 0 & 0 & 1 & 400 \\ 0 & 0 & 0 & 1 \end{bmatrix}$$

This is a 90° rotation about $z$ with the flange origin at $(600, 200, 400)$ mm. The tool offset is a pure translation of $[0,\,0,\,-150]^{T}$ mm (a tool hanging 150 mm below along flange $-z$ direction, as when the flange faces down) with no rotation.

**Step 1**: Compute the TCP position in the base frame:

$${}^{B}\mathbf{p}_{T} = {}^{B}R_{F}\,{}^{F}\mathbf{p}_{T} + {}^{B}\mathbf{p}_{F}$$



$$= \begin{bmatrix} 0 & -1 & 0 \\ 1 & 0 & 0 \\ 0 & 0 & 1 \end{bmatrix} \begin{bmatrix} 0 \\ 0 \\ -150 \end{bmatrix} + \begin{bmatrix} 600 \\ 200 \\ 400 \end{bmatrix} = \begin{bmatrix} 0 \\ 0 \\ -150 \end{bmatrix} + \begin{bmatrix} 600 \\ 200 \\ 400 \end{bmatrix} = \begin{bmatrix} 600 \\ 200 \\ 250 \end{bmatrix} \text{ mm}$$

**Step 2**: Orientation: since ${}^{F}R_{T} = I$, ${}^{B}R_{T} = {}^{B}R_{F}$, the same 90° rotation about $z$.

**Interpretation**: The rotation about $z$ did not move the tip laterally because the offset lies entirely along the rotation axis. If the offset had an $x$ component, the tip would sweep around the flange axis as the flange rotated. This is precisely why an accurate lateral offset matters for tools that are not coaxial with the rotating flange axis.

---

### Rotation Parameterizations and Conversion

Controllers accept tool offsets in different orientation formats. The transform matrix is unambiguous, but vendor parameter sets are not.

| Format | Parameters | Advantages | Cautions |
| --- | --- | --- | --- |
| Rotation matrix | 9 (3 independent) | Direct composition | Redundant, requires orthonormality |
| Euler angles (RPY, ZYX, ZYZ) | 3 | Human-readable | Sequence and frame convention vary; gimbal lock |
| Axis-angle (rotation vector) | 3 | Compact | Singular near $\theta = 0$ for axis extraction; angle wrap at $\pi$ |
| Unit quaternion | 4 | No gimbal lock; smooth interpolation | Double cover ($q$ and $-q$ are the same rotation) |

#### Euler Angle Convention Example (ZYX / Yaw-Pitch-Roll)

For the intrinsic ZYX sequence (rotate about $z$ by $\psi$, then about the new $y$ by $\theta$, then about the new $x$ by $\phi$):

$$R = R_z(\psi)\,R_y(\theta)\,R_x(\phi)$$

The same numerical triple $(\phi, \theta, \psi)$ used with a different sequence yields a different rotation. [Unverified] Vendor conventions for angle order, units, and intrinsic versus extrinsic interpretation differ across manufacturers and can differ across firmware versions, so confirm the convention in the controller manual before entering values.

#### Conversions

Quaternion $\mathbf{q} = (q_w, q_x, q_y, q_z)$ to rotation matrix:

$$R = \begin{bmatrix} 1 - 2(q_y^2 + q_z^2) & 2(q_x q_y - q_z q_w) & 2(q_x q_z + q_y q_w) \\ 2(q_x q_y + q_z q_w) & 1 - 2(q_x^2 + q_z^2) & 2(q_y q_z - q_x q_w) \\ 2(q_x q_z - q_y q_w) & 2(q_y q_z + q_x q_w) & 1 - 2(q_x^2 + q_y^2) \end{bmatrix}$$

Axis-angle to matrix (Rodrigues' formula), with unit axis $\hat{\mathbf{k}}$ and angle $\theta$:

$$R = I + \sin\theta\,[\hat{\mathbf{k}}]_{\times} + (1 - \cos\theta)\,[\hat{\mathbf{k}}]_{\times}^{2}$$



---

### Implementation in Code

```python
import numpy as np

def Rx(t):
    c, s = np.cos(t), np.sin(t)
    return np.array([[1, 0, 0], [0, c, -s], [0, s, c]])

def Ry(t):
    c, s = np.cos(t), np.sin(t)
    return np.array([[c, 0, s], [0, 1, 0], [-s, 0, c]])

def Rz(t):
    c, s = np.cos(t), np.sin(t)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

def make_T(R=None, p=None):
    T = np.eye(4)
    if R is not None:
        T[:3, :3] = R
    if p is not None:
        T[:3, 3] = p
    return T

def invert_T(T):
    R, p = T[:3, :3], T[:3, 3]
    Ti = np.eye(4)
    Ti[:3, :3] = R.T
    Ti[:3, 3] = -R.T @ p
    return Ti

def compose(*Ts):
    out = np.eye(4)
    for T in Ts:
        out = out @ T
    return out

def orthonormalize(R):
    """Project a drifting rotation matrix back onto SO(3) using SVD."""
    U, _, Vt = np.linalg.svd(R)
    Rn = U @ Vt
    if np.linalg.det(Rn) < 0:
        U[:, -1] *= -1
        Rn = U @ Vt
    return Rn

# Example: tilted torch offset and TCP pose in the base frame
T_F_T = make_T(Ry(np.deg2rad(20.0)), [50.0, 0.0, 300.0])
T_B_F = make_T(Rz(np.deg2rad(90.0)), [600.0, 200.0, 400.0])

T_B_T = compose(T_B_F, T_F_T)               # where is the tool tip?
T_B_T_goal = make_T(np.eye(3), [700, 100, 300])
T_B_F_goal = compose(T_B_T_goal, invert_T(T_F_T))  # where must the flange be?

# Transform a point defined in the tool frame (for example, a point on the tool axis) into base coordinates
p_tool = np.array([0.0, 0.0, 25.0, 1.0])
p_base = T_B_T @ p_tool
print(np.round(T_B_T, 3))
print(np.round(p_base[:3], 3))
```

#### Using a Library

```python
# With SciPy: build transforms from Euler angles and quaternions
from scipy.spatial.transform import Rotation as Rot
import numpy as np

R = Rot.from_euler("ZYX", [90, 20, 0], degrees=True).as_matrix()  # intrinsic ZYX
q = Rot.from_matrix(R).as_quat()   # returns (x, y, z, w) ordering in SciPy
```

[Unverified] The quaternion component ordering differs between libraries (SciPy uses scalar-last $(x, y, z, w)$, whereas many robotics stacks and papers use scalar-first); verify the ordering of the library or controller in use.

---

### Frame Offsets: Position-Only, Orientation-Only, and Combined

| Offset type | Transform form | Typical case |
| --- | --- | --- |
| Translation only | $\text{Trans}(\mathbf{d})$ | Straight gripper with axes parallel to the flange |
| Rotation only | $\text{Rot}(R)$ | A tool whose origin is at the flange center but axes are rotated |
| Combined | $\text{Trans}(\mathbf{d})\,\text{Rot}(R)$ | Tilted torch or offset-mounted gripper |
| Composite (multi-stage) | Product of stage transforms | Adapter, changer, body, and working element |

#### Order of Composition Within a Single Offset

When an offset is specified as "translate then rotate," the matrix is $\text{Trans}(\mathbf{d})\,\text{Rot}(R)$, whose position column is $\mathbf{d}$. When specified as "rotate then translate along the new axes," the matrix is the same product interpreted in the moving frame. When specified as "rotate then translate along the old axes," the matrix is $\text{Rot}(R)\,\text{Trans}(\mathbf{d})$ with position column $R\mathbf{d}$. Mixing up these readings is a common source of errors, so state the convention explicitly when documenting a tool.

---

### Transforming Points, Vectors, and Wrenches Between Frames

#### Points and Free Vectors

- Point: ${}^{A}\mathbf{x} = {}^{A}R_{B}\,{}^{B}\mathbf{x} + {}^{A}\mathbf{p}_{B}$
- Direction vector: ${}^{A}\mathbf{v} = {}^{A}R_{B}\,{}^{B}\mathbf{v}$ (translation does not apply)

#### Velocities and the Adjoint

A tool frame offset also changes how velocities and forces map between the flange and the tool point. The **adjoint transformation** of a transform $T = (R, \mathbf{p})$ acts on twists $\mathcal{V} = [\boldsymbol{\omega};\,\mathbf{v}]$ (angular over linear):

$$\text{Ad}_{T} = \begin{bmatrix} R & 0 \\ [\mathbf{p}]_{\times}R & R \end{bmatrix}$$

so that a twist in frame $\{B\}$ maps to frame $\{A\}$ as ${}^{A}\mathcal{V} = \text{Ad}_{{}^{A}T_{B}}\,{}^{B}\mathcal{V}$. In particular, the linear velocity of a point offset by $\mathbf{r}$ from the rotation center is:

$$\mathbf{v}_{tip} = \mathbf{v}_{flange} + \boldsymbol{\omega} \times \mathbf{r}$$

This is why a small angular velocity of the flange yields a large tip velocity for a long tool.

Wrenches $\mathcal{F} = [\mathbf{f};\,\boldsymbol{\tau}]$ (force over torque) transform with the transpose-based rule:

$${}^{A}\mathcal{F} = \text{Ad}_{{}^{B}T_{A}}^{T}\;{}^{B}\mathcal{F}$$

For a force $\mathbf{f}$ applied at a tool tip at offset $\mathbf{r}$ from a force/torque sensor origin (with aligned axes), the sensor measures the torque:

$$\boldsymbol{\tau}_{sensor} = \mathbf{r} \times \mathbf{f} + \boldsymbol{\tau}_{tip}$$

This is the lever-arm effect that requires the sensor-to-TCP offset to be correct when computing contact forces at the tool tip.

---

### Error Sensitivity of Tool Offsets

The tip position in the base frame is:

$$\mathbf{x}_{tip} = \mathbf{p}_F + R_F\,\mathbf{t}$$

with flange rotation $R_F$ and offset $\mathbf{t} = {}^{F}\mathbf{p}_{T}$.

**Translation error**: an offset error $\delta\mathbf{t}$ produces $\delta\mathbf{x} = R_F\,\delta\mathbf{t}$, with constant magnitude but a direction that rotates with the flange.

**Rotation error**: a small rotational error $\delta\boldsymbol{\theta}$ in the tool axis leads to a tip error of approximately:

$$\delta\mathbf{x} \approx R_F\,(\delta\boldsymbol{\theta} \times \mathbf{t})$$

with magnitude up to $|\delta\boldsymbol{\theta}|\,|\mathbf{t}|$. For a 250 mm tool and a 0.4° error ($\approx 0.00698$ rad), the tip error reaches about $250 \times 0.00698 \approx 1.75$ mm.

#### Effect of Rotation During Reorientation

A flange rotation $R_\Delta$ applied about the flange center moves the tip by:

$$\Delta\mathbf{x} = (R_\Delta - I)\,R_F\,\mathbf{t}$$

For a correct TCP, the controller compensates so the tip stays fixed. For an incorrect TCP, the residual is proportional to the offset error, which is the basis of the reorientation verification test.

---

### Estimating a Tool Offset From Measurements

#### Position Offset by Pivot Calibration

Touch a fixed point $\mathbf{r}$ from $n$ flange poses $(R_i, \mathbf{p}_i)$. The unknowns $\mathbf{t}$ and $\mathbf{r}$ satisfy:

$$R_i\,\mathbf{t} - \mathbf{r} = -\mathbf{p}_i$$

Stacking all $n$ poses gives a linear least squares problem:

$$\begin{bmatrix} R_1 & -I \\ \vdots & \vdots \\ R_n & -I \end{bmatrix} \begin{bmatrix} \mathbf{t} \\ \mathbf{r} \end{bmatrix} = \begin{bmatrix} -\mathbf{p}_1 \\ \vdots \\ -\mathbf{p}_n \end{bmatrix}$$

The condition of this system improves when the flange orientations cover a wide range of rotation axes and angles.

#### Orientation Offset by Hand-Eye-Like Methods

If the tool carries a measurable feature (for example, a sensor or a camera), the full ${}^{F}T_{T}$ can be estimated via the classical $AX = XB$ hand-eye formulation. For two robot motions with flange relative transform $A_i$ and corresponding measured tool-frame relative transform $B_i$:

$$A_i\,X = X\,B_i, \quad X = {}^{F}T_{T}$$

Solving requires at least two motions with non-parallel rotation axes. [Inference] Practical accuracy depends on measurement noise and motion diversity, and results should be verified with a reorientation test.

```python
import numpy as np

def solve_pivot(flange_poses):
    """flange_poses: list of 4x4 ^B T_F for touches on one fixed point.
    Returns (t, r): tip offset in flange frame and the fixed point in base frame."""
    A, b = [], []
    for T in flange_poses:
        R, p = T[:3, :3], T[:3, 3]
        A.append(np.hstack([R, -np.eye(3)]))
        b.append(-p)
    A, b = np.vstack(A), np.concatenate(b)
    x, res, rank, sv = np.linalg.lstsq(A, b, rcond=None)
    return x[:3], x[3:], sv   # inspect singular values for conditioning
```

---

### Numerical Considerations

| Issue | Description | Mitigation |
| --- | --- | --- |
| Orthogonality drift | Repeated multiplication accumulates floating-point error so $R$ departs from $SO(3)$ | Re-orthonormalize using SVD or quaternion normalization |
| Unit mismatch | Mixing millimeters and meters in the translation block | Use one length unit throughout; convert at interfaces |
| Angle units | Degrees versus radians | Verify controller units; wrap angles consistently |
| Gimbal lock | Euler angle representation degenerates at certain poses | Use quaternions or rotation matrices internally |
| Ill-conditioned calibration | Touch-up poses with similar orientations | Use diverse orientations; examine singular values |
| Left/right multiplication mistakes | Wrong-order composition gives plausible but incorrect poses | Track frame labels; write chains as ${}^{A}T_{B}\,{}^{B}T_{C}$ |

**Example: Numerical Drift Check**

```python
def rot_error(R):
    return np.linalg.norm(R.T @ R - np.eye(3))   # should be near machine epsilon

# After long compositions, if rot_error(R) > 1e-9, re-orthonormalize.
```

---

### Practical Guidelines for Tool Frame Offsets

1. **Define frames explicitly**: name every frame and document its origin and axis directions with a sketch.
2. **Adopt a consistent axis convention**: for example, tool $z$ along the approach direction and $x$ along the jaw opening or travel direction, forming a right-handed frame.
3. **Use meters or millimeters consistently**, and match the controller's unit and angle conventions.
4. **Separate geometry from dynamics**: the tool offset (geometry) is distinct from payload mass, center of gravity, and inertia (dynamics), and both must be configured.
5. **Build offsets from stages**: keep adapter, changer, body, and working point as separate documented transforms, then combine.
6. **Verify by reorientation**: rotate about the TCP and confirm the tip remains stationary.
7. **Re-verify after events**: collisions, tool changes without precision changers, and wear can shift the effective offset.
8. **Keep the tool, user, and base frames separate** so that changing a tool or fixture requires editing only one transform.

---

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Multiplying in the wrong order | Tip lands at a mirrored or rotated location | Write the chain with matching frame labels; test with a simple known case |
| Forgetting the inverse tool offset when solving for the flange | Flange target equals TCP target | Apply ${}^{B}T_{F}^{*} = {}^{B}T_{T}^{*}\,({}^{F}T_{T})^{-1}$ |
| Treating orientation offset as a pure translation | Reorientation about the TCP sweeps the tip | Include the full rotation block when the tool is tilted |
| Confusing intrinsic and extrinsic Euler angles | Tool axis points in an unexpected direction | Check the convention and cross-check by converting to a matrix |
| Applying a translation to a direction vector | Direction vectors gain spurious offsets | Use a fourth component of 0 for directions |
| Mixing units | Offsets off by a factor of 1000 | Standardize units and validate with a known distance |
| Using the flange center as the pivot for tool reorientation | Tool tip moves when the operator expects it to stay fixed | Select the calibrated TCP before jogging in tool mode |

---

### Conclusion

Homogeneous transformations provide a compact, composable language for describing where every element of a robotic cell sits relative to every other. The $4 \times 4$ matrix ${}^{A}T_{B}$ combines rotation and translation, composition by matrix multiplication chains frames together, and the structured inverse $\left[R^{T},\, -R^{T}\mathbf{p}\right]$ reverses them cheaply. The tool frame offset ${}^{F}T_{T}$ is the constant link between the robot flange and the tool's working point; combined with forward kinematics it locates the tool tip, and inverted in the flange-target equation it lets the controller compute the flange pose that will place the tip at a desired location. Accurate offsets, consistent conventions, awareness of rotation-parameterization pitfalls, and verification by reorientation tests are the practical foundation of reliable tool-relative programming.

**Related Topics**

- Denavit-Hartenberg parameters and forward kinematics of serial manipulators
- Inverse kinematics and singularities at the wrist
- Rotation representations: quaternions, Euler conventions, and interpolation (SLERP)
- Lie group formulations: $SE(3)$, twists, and screw theory
- Tool Center Point calibration methods (pivot, multi-point, vision-based)
- User-frame and work-object calibration
- Jacobians, velocity mapping, and force transformation at the tool
- Hand-eye calibration for camera-equipped end-effectors
- Payload identification and dynamic compensation
- Kinematic calibration and absolute accuracy of industrial robots