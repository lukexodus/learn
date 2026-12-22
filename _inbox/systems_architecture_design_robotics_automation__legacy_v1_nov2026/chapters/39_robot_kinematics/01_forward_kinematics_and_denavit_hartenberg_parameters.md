## Forward Kinematics and Denavit Hartenberg Parameters

### Overview

**Forward kinematics (FK)** computes the pose (position and orientation) of a robot's end-effector, or any intermediate link, from the robot's joint variables. For a serial manipulator with $n$ joints and joint vector $q = (q_1, \dots, q_n)$, FK is a mapping from joint space to the Special Euclidean group $SE(3)$:

$$f: \mathbb{R}^n \rightarrow SE(3), \qquad q \mapsto T^0_n(q)$$

For a serial chain, FK always has exactly one solution. Inverse kinematics (the opposite problem) can have zero, one, several, or infinitely many solutions.

The **Denavit-Hartenberg (DH) convention** is a systematic way to attach coordinate frames to links so that the transform between any two consecutive frames is described by only four parameters, instead of the six needed for a general rigid transform. It was introduced by Denavit and Hartenberg (1955) for mechanisms and adopted for robot manipulators. Two variants are in common use: **standard (distal) DH** and **modified (proximal, Craig) DH**.

**Key Points**

- A homogeneous transformation matrix encodes both rotation and translation in a single $4 \times 4$ matrix, and chained transforms are combined by matrix multiplication.
- Each link-to-link transform in DH has four parameters: $\theta_i$, $d_i$, $a_i$, $\alpha_i$. One of them is the joint variable (angle $\theta_i$ for revolute joints, offset $d_i$ for prismatic joints), and the other three are constants.
- The FK of a serial arm is the ordered product $T^0_n = A_1(q_1)A_2(q_2)\cdots A_n(q_n)$.
- Standard and modified DH use different frame placement rules and different per-link matrices. **Never mix their parameter tables.**
- DH is minimal for common cases but has known weak spots: ambiguity for parallel axes, no clean representation of non-adjacent frame offsets, and poor conditioning for calibration when adjacent axes are nearly parallel.
- Conventions, parameter values, and library APIs differ between sources and software versions. Always verify against the manufacturer's documentation, a CAD model, or a simulator.

### Prerequisites: Rigid-Body Transformations

#### Homogeneous Transformation Matrix

A rigid transform from frame $B$ to frame $A$ is represented as

$$T^A_B = \begin{bmatrix} R^A_B & p^A_B \\ \mathbf{0}^\top & 1 \end{bmatrix} \in SE(3)$$

where $R \in SO(3)$ satisfies $R^\top R = I$ and $\det R = +1$, and $p \in \mathbb{R}^3$ is the position of the origin of $B$ expressed in $A$. A point $x^B$ in frame $B$ maps to frame $A$ by $\tilde{x}^A = T^A_B \tilde{x}^B$, where tildes denote homogeneous coordinates $(x, 1)$.

**Composition and inverse**

$$T^A_C = T^A_B \, T^B_C, \qquad (T^A_B)^{-1} = T^B_A = \begin{bmatrix} R^\top & -R^\top p \\ \mathbf{0}^\top & 1 \end{bmatrix}$$

Matrix multiplication is not commutative, so the order of the product matters. With the column-vector convention used here, successive transforms **expressed in the current moving frame** are multiplied on the right.

#### Elementary Transforms

$$\mathrm{Rot}_z(\theta) = \begin{bmatrix} c_\theta & -s_\theta & 0 & 0 \\ s_\theta & c_\theta & 0 & 0 \\ 0 & 0 & 1 & 0 \\ 0 & 0 & 0 & 1 \end{bmatrix}, \qquad
\mathrm{Rot}_x(\alpha) = \begin{bmatrix} 1 & 0 & 0 & 0 \\ 0 & c_\alpha & -s_\alpha & 0 \\ 0 & s_\alpha & c_\alpha & 0 \\ 0 & 0 & 0 & 1 \end{bmatrix}$$

$\mathrm{Trans}_z(d)$ and $\mathrm{Trans}_x(a)$ are identity matrices with $d$ in entry $(3,4)$ and $a$ in entry $(1,4)$, respectively. Here $c_\theta = \cos\theta$ and $s_\theta = \sin\theta$.

### Serial Manipulator Kinematic Model

- A **link** is a rigid body. Links are numbered $0$ (the fixed base) through $n$ (the last link carrying the tool).
- A **joint** connects two consecutive links. Joint $i$ connects link $i-1$ to link $i$.
- A **revolute (R)** joint rotates about its axis; a **prismatic (P)** joint translates along its axis. Each has one degree of freedom, so an open chain of $n$ such joints has $n$ degrees of freedom.
- A **frame** $\{i\}$ is rigidly attached to link $i$.
- The **joint variable** $q_i$ is $\theta_i$ for R joints and $d_i$ for P joints.

The FK of an open chain is the product of per-link transforms:

$$T^0_n(q) = A_1(q_1)\,A_2(q_2)\cdots A_n(q_n)$$

where $A_i = T^{i-1}_i$ depends only on $q_i$ and constant link geometry. The tool pose in the world is typically

$$T^{W}_{\text{tool}} = T^{W}_{0}\; T^0_n(q)\; T^n_{\text{tool}}$$

with $T^W_0$ the (fixed) base mounting transform and $T^n_{\text{tool}}$ the (fixed) tool center point (TCP) offset.

The end-effector pose is often decomposed into three orthonormal vectors: the **normal** $\mathbf{n}$, **sliding** $\mathbf{s}$, and **approach** $\mathbf{a}$, so that $T^0_n = \begin{bmatrix} \mathbf{n} & \mathbf{s} & \mathbf{a} & \mathbf{p} \\ 0 & 0 & 0 & 1 \end{bmatrix}$.

```mermaid
flowchart LR
    Q["Joint vector q"] --> O["Apply offsets: theta = q + delta"]
    O --> A["Evaluate A(i) for each joint"]
    A --> M["Chain product T = A1 A2 ... An"]
    B["Base transform T_base"] --> W["World pose = T_base * T * T_tool"]
    M --> W
    TL["Tool transform T_tool"] --> W
    W --> X["Extract position and orientation"]
```

### Denavit-Hartenberg Convention (Standard)

#### The Four Parameters

For the transform from frame $\{i-1\}$ to frame $\{i\}$:

| Parameter | Name | Definition | Variable for |
| --- | --- | --- | --- |
| $\theta_i$ | Joint angle | Angle from $x_{i-1}$ to $x_i$, measured about $z_{i-1}$ | Revolute joint |
| $d_i$ | Link offset | Distance along $z_{i-1}$ from $O_{i-1}$ to the point where $x_i$ intersects $z_{i-1}$ | Prismatic joint |
| $a_i$ | Link length | Distance along $x_i$ from that intersection to $O_i$ | Constant |
| $\alpha_i$ | Link twist | Angle from $z_{i-1}$ to $z_i$, measured about $x_i$ | Constant |

In standard DH, the axis of joint $i$ is **$z_{i-1}$**. This index shift is a frequent source of confusion.

#### Why Four Parameters Are Enough

A general rigid transform has six degrees of freedom. If the frames satisfy two constraints, the transform reduces to four parameters:

- **DH1:** the axis $x_i$ is perpendicular to the axis $z_{i-1}$.
- **DH2:** the axis $x_i$ intersects the axis $z_{i-1}$.

When both hold, the transform can be written as a screw motion along and about $z_{i-1}$ (parameters $\theta_i$, $d_i$) followed by a screw motion along and about $x_i$ (parameters $a_i$, $\alpha_i$).

#### Per-Link Transform

$$A_i = \mathrm{Rot}_z(\theta_i)\,\mathrm{Trans}_z(d_i)\,\mathrm{Trans}_x(a_i)\,\mathrm{Rot}_x(\alpha_i)$$



$$A_i = \begin{bmatrix}
\cos\theta_i & -\sin\theta_i\cos\alpha_i & \sin\theta_i\sin\alpha_i & a_i\cos\theta_i \\
\sin\theta_i & \cos\theta_i\cos\alpha_i & -\cos\theta_i\sin\alpha_i & a_i\sin\theta_i \\
0 & \sin\alpha_i & \cos\alpha_i & d_i \\
0 & 0 & 0 & 1
\end{bmatrix}$$

#### Geometry

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="100%" role="img" aria-label="Standard DH parameter geometry">
<rect x="0" y="0" width="780" height="440" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="17" font-weight="bold" fill="#111827">Standard DH Parameter Geometry (svg_diagram)</text>
<line x1="150" y1="400" x2="150" y2="60" stroke="#1f2937" stroke-width="2" marker-end="url(#ah)" />
<text x="160" y="72" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">z(i-1)</text>
<circle cx="150" cy="340" r="4" fill="#1f2937" />
<text x="158" y="358" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">O(i-1)</text>
<line x1="150" y1="340" x2="235" y2="340" stroke="#1f2937" stroke-width="2" marker-end="url(#ah)" />
<text x="240" y="344" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">x(i-1)</text>
<circle cx="150" cy="200" r="4" fill="#1f2937" />
<text x="128" y="192" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">P</text>
<line x1="150" y1="340" x2="92" y2="340" stroke="#9ca3af" stroke-dasharray="4,3" />
<line x1="150" y1="200" x2="92" y2="200" stroke="#9ca3af" stroke-dasharray="4,3" />
<line x1="100" y1="337" x2="100" y2="203" stroke="#b91c1c" stroke-width="2" marker-start="url(#ahr)" marker-end="url(#ahr)" />
<text x="62" y="275" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#b91c1c">d(i)</text>
<line x1="150" y1="200" x2="545" y2="200" stroke="#1f2937" stroke-width="2" marker-end="url(#ah)" />
<text x="550" y="204" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">x(i)</text>
<circle cx="500" cy="200" r="4" fill="#1f2937" />
<text x="508" y="222" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">O(i)</text>
<line x1="500" y1="200" x2="500" y2="246" stroke="#9ca3af" stroke-dasharray="4,3" />
<line x1="153" y1="240" x2="497" y2="240" stroke="#b91c1c" stroke-width="2" marker-start="url(#ahr)" marker-end="url(#ahr)" />
<text x="320" y="258" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#b91c1c">a(i)</text>
<line x1="539" y1="330" x2="455" y2="50" stroke="#1f2937" stroke-width="2" marker-end="url(#ah)" />
<text x="462" y="44" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">z(i)</text>
<line x1="500" y1="330" x2="500" y2="60" stroke="#9ca3af" stroke-dasharray="5,4" />
<path d="M 500 110 A 90 90 0 0 0 474.2 113.8" fill="none" stroke="#b91c1c" stroke-width="2" />
<text x="508" y="122" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#b91c1c">α(i)</text>
<rect x="590" y="240" width="175" height="180" rx="8" fill="#f9fafb" stroke="#9ca3af" />
<text x="677" y="259" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111827">Top view along z(i-1)</text>
<circle cx="640" cy="360" r="6" fill="none" stroke="#1f2937" stroke-width="2" />
<circle cx="640" cy="360" r="1.8" fill="#1f2937" />
<line x1="640" y1="360" x2="745" y2="360" stroke="#1f2937" stroke-width="2" marker-end="url(#ah)" />
<text x="700" y="378" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">x(i-1)</text>
<line x1="640" y1="360" x2="722" y2="303" stroke="#1f2937" stroke-width="2" marker-end="url(#ah)" />
<text x="726" y="298" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">x(i)</text>
<path d="M 690 360 A 50 50 0 0 0 681 331.3" fill="none" stroke="#b91c1c" stroke-width="2" />
<text x="704" y="347" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#b91c1c">θ(i)</text>
<text x="598" y="408" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">z(i-1) points toward the viewer</text>
<text x="230" y="352" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">θ(i): rotation about z(i-1), from x(i-1) to x(i)</text>
<text x="230" y="372" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">d(i): distance along z(i-1), from O(i-1) to P</text>
<text x="230" y="392" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">a(i): distance along x(i), from P to O(i)</text>
<text x="230" y="412" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">α(i): rotation about x(i), from z(i-1) to z(i)</text>
</svg>

#### Frame Assignment Procedure

1. Number the links $0$ to $n$ and the joints $1$ to $n$.
2. Identify the axis of each joint and place $z_{i-1}$ along the axis of joint $i$. The direction sign is arbitrary, but consistent choices keep the table simple.
3. Choose the base frame $\{0\}$: origin on $z_0$ (any convenient point), $x_0$ any direction perpendicular to $z_0$, and $y_0$ completing a right-handed frame.
4. For $i = 1, \dots, n-1$, locate frame $\{i\}$ using the relationship between $z_{i-1}$ and $z_i$ (see the special cases below), then set $y_i = z_i \times x_i$.
5. Place the tool frame $\{n\}$. It is common to align $z_n$ with the approach direction, $x_n$ perpendicular to $z_{n-1}$ (to satisfy DH1), and $y_n$ completing the frame.
6. Read $\theta_i$, $d_i$, $a_i$, $\alpha_i$ for each pair of consecutive frames and tabulate them.
7. Build each $A_i$ and multiply in order.

```mermaid
flowchart TD
    A["Number links 0..n and joints 1..n"] --> B["Place z(i-1) along the axis of joint i"]
    B --> C["Choose base frame O0 on z0 with arbitrary x0"]
    C --> D{"Relation of z(i-1) and z(i)?"}
    D -->|"Skew"| E["x(i) along the common normal, pointing from z(i-1) to z(i)"]
    D -->|"Intersecting"| F["x(i) along z(i-1) cross z(i), origin at the intersection"]
    D -->|"Parallel"| G["x(i) along a common normal, choose origin to simplify d"]
    E --> H["Complete y(i) = z(i) cross x(i)"]
    F --> H
    G --> H
    H --> I["Read theta, d, a, alpha from adjacent frames"]
    I --> J["Build A(i) and multiply T0n = A1 ... An"]
```

#### Special Cases

| Situation | Frame Placement | Consequence |
| --- | --- | --- |
| $z_{i-1}$ and $z_i$ skew (neither parallel nor intersecting) | $x_i$ along the unique common normal, pointing from $z_{i-1}$ to $z_i$ | General case; all four parameters are determined uniquely |
| $z_{i-1}$ and $z_i$ intersect | $O_i$ at the intersection; $x_i$ along $\pm(z_{i-1}\times z_i)$ | $a_i = 0$; sign of $x_i$ is a free choice |
| $z_{i-1}$ and $z_i$ parallel | $x_i$ along a common normal; infinitely many exist | $\alpha_i = 0$ (or $\pi$ if antiparallel); $d_i$ can be chosen to simplify the table (often $0$) |
| Joint $i$ is prismatic | $z_{i-1}$ along the sliding direction | $d_i$ is the variable; $\theta_i$ is constant; origin placement along the axis is arbitrary |
| Frame $\{0\}$ | $z_0$ on joint 1 axis | Origin and $x_0$ are free; choose to match the physical base mounting |
| Frame $\{n\}$ (revolute last joint) | Align $z_n$ with $z_{n-1}$ so only $\theta_n$ varies | A fixed tool transform is appended separately when the TCP is offset |

#### Joint Offsets and the Zero Configuration

The "zero" of $\theta_i$ in the DH table is defined by frame placement, which may not coincide with the controller's zero. Write

$$\theta_i = q_i + \delta_i$$

where $q_i$ is the controller's reported joint value and $\delta_i$ is a constant offset. For prismatic joints use $d_i = q_i + \delta_i$. Offsets are one of the most common sources of FK mismatch with real hardware.

### Modified (Proximal, Craig) DH Convention

In the modified convention, frame $\{i\}$ is attached to the **proximal** end of link $i$, so the axis of joint $i$ is $z_i$ (not $z_{i-1}$). The per-link transform is

$${}^{i-1}A_i = \mathrm{Rot}_x(\alpha_{i-1})\,\mathrm{Trans}_x(a_{i-1})\,\mathrm{Rot}_z(\theta_i)\,\mathrm{Trans}_z(d_i)$$



$${}^{i-1}A_i = \begin{bmatrix}
\cos\theta_i & -\sin\theta_i & 0 & a_{i-1} \\
\sin\theta_i\cos\alpha_{i-1} & \cos\theta_i\cos\alpha_{i-1} & -\sin\alpha_{i-1} & -d_i\sin\alpha_{i-1} \\
\sin\theta_i\sin\alpha_{i-1} & \cos\theta_i\sin\alpha_{i-1} & \cos\alpha_{i-1} & d_i\cos\alpha_{i-1} \\
0 & 0 & 0 & 1
\end{bmatrix}$$

Here $a_{i-1}$ and $\alpha_{i-1}$ describe the geometry of link $i-1$ (between joint axes $i-1$ and $i$), while $\theta_i$ and $d_i$ describe joint $i$.

#### Comparison

| Aspect | Standard (Distal) | Modified (Proximal, Craig) |
| --- | --- | --- |
| Per-link product | $\mathrm{Rot}_z\,\mathrm{Trans}_z\,\mathrm{Trans}_x\,\mathrm{Rot}_x$ | $\mathrm{Rot}_x\,\mathrm{Trans}_x\,\mathrm{Rot}_z\,\mathrm{Trans}_z$ |
| Frame $\{i\}$ attached at | Distal end of link $i$ (on joint $i+1$ axis) | Proximal end of link $i$ (on joint $i$ axis) |
| Axis of joint $i$ | $z_{i-1}$ | $z_i$ |
| Parameters on row $i$ | $\theta_i, d_i, a_i, \alpha_i$ | $\theta_i, d_i, a_{i-1}, \alpha_{i-1}$ |
| Typical sources | Spong, Siciliano, many manufacturer data sheets | Craig, many calibration and dynamics texts |
| Branching/tree structures | Awkward | Natural (each link carries its own parent-relative geometry) |

#### Converting Standard Rows to Modified Rows

Both conventions describe the same chain when the constant parts are regrouped. Standard DH factors as $\prod_i [\mathrm{Rot}_z(\theta_i)\mathrm{Trans}_z(d_i)][\mathrm{Trans}_x(a_i)\mathrm{Rot}_x(\alpha_i)]$, and modified DH as $\prod_i [\mathrm{Rot}_x(\alpha_{i-1})\mathrm{Trans}_x(a_{i-1})][\mathrm{Rot}_z(\theta_i)\mathrm{Trans}_z(d_i)]$. Shifting the $(a, \alpha)$ pair by one row gives:

| Modified row $i$ | Takes from standard table |
| --- | --- |
| $\theta_i$, $d_i$ | Row $i$ ($\theta_i$, $d_i$) |
| $a_{i-1}$, $\alpha_{i-1}$ | Row $i-1$ ($a_{i-1}$, $\alpha_{i-1}$), with $a_0 = \alpha_0 = 0$ |
| Final fixed tool transform | $\mathrm{Trans}_x(a_n)\,\mathrm{Rot}_x(\alpha_n)$ |

The base frame $\{0\}$ is identical in both, so the full chain product is equal. The numerical check in the Implementation section demonstrates this for a planar arm.

#### Modified DH Example: PUMA-Style 6R Arm

The following table has the structure commonly published for the PUMA 560 in the modified convention. Link dimensions $a_2, a_3, d_3, d_4$ depend on the robot model and should be taken from its documentation.

| $i$ | $\alpha_{i-1}$ | $a_{i-1}$ | $d_i$ | $\theta_i$ |
| --- | --- | --- | --- | --- |
| 1 | $0$ | $0$ | $0$ | $\theta_1$ |
| 2 | $-90^\circ$ | $0$ | $0$ | $\theta_2$ |
| 3 | $0$ | $a_2$ | $d_3$ | $\theta_3$ |
| 4 | $-90^\circ$ | $a_3$ | $d_4$ | $\theta_4$ |
| 5 | $90^\circ$ | $0$ | $0$ | $\theta_5$ |
| 6 | $-90^\circ$ | $0$ | $0$ | $\theta_6$ |

### Worked Examples

#### Example 1: Planar 2R Arm

Two revolute joints with parallel axes, link lengths $l_1$ and $l_2$.

| $i$ | $\theta_i$ | $d_i$ | $a_i$ | $\alpha_i$ |
| --- | --- | --- | --- | --- |
| 1 | $\theta_1$ | 0 | $l_1$ | 0 |
| 2 | $\theta_2$ | 0 | $l_2$ | 0 |

Multiplying $A_1 A_2$ and using the angle-sum identities, with $c_{12} = \cos(\theta_1+\theta_2)$ and $s_{12} = \sin(\theta_1+\theta_2)$:

$$T^0_2 = \begin{bmatrix}
c_{12} & -s_{12} & 0 & l_1 c_1 + l_2 c_{12} \\
s_{12} & c_{12} & 0 & l_1 s_1 + l_2 s_{12} \\
0 & 0 & 1 & 0 \\
0 & 0 & 0 & 1
\end{bmatrix}$$

The tool heading is $\phi = \theta_1 + \theta_2$. For $l_1 = 1$, $l_2 = 0.5$, $\theta_1 = 30^\circ$, $\theta_2 = 45^\circ$: $x = \cos 30^\circ + 0.5\cos 75^\circ \approx 0.9954$ and $y = \sin 30^\circ + 0.5\sin 75^\circ \approx 0.9830$.

#### Example 2: SCARA (RRPR)

Two revolute joints with vertical parallel axes, a vertical prismatic joint, and a final revolute (roll) joint. The link twist $\alpha_2 = \pi$ flips $z$ downward so that the prismatic joint extends downward.

| $i$ | $\theta_i$ | $d_i$ | $a_i$ | $\alpha_i$ | Joint |
| --- | --- | --- | --- | --- | --- |
| 1 | $\theta_1$ | 0 | $a_1$ | 0 | R |
| 2 | $\theta_2$ | 0 | $a_2$ | $\pi$ | R |
| 3 | 0 | $d_3$ | 0 | 0 | P |
| 4 | $\theta_4$ | $d_4$ | 0 | 0 | R ($d_4$ constant tool offset) |

Carrying out the product gives

$$T^0_4 = \begin{bmatrix}
c_\phi & s_\phi & 0 & a_1 c_1 + a_2 c_{12} \\
s_\phi & -c_\phi & 0 & a_1 s_1 + a_2 s_{12} \\
0 & 0 & -1 & -d_3 - d_4 \\
0 & 0 & 0 & 1
\end{bmatrix}, \qquad \phi = \theta_1 + \theta_2 - \theta_4$$

The sign on $\theta_4$ arises because rotating about the downward-pointing $z_3$ is a rotation in the opposite sense about the world $z$ axis.

#### Example 3: UR5-Type 6R Arm (Standard DH)

The nominal standard-DH parameters published by the manufacturer for the UR5 are shown below. Individual units may differ slightly because of per-unit calibration.

| $i$ | $\theta_i$ | $d_i$ (m) | $a_i$ (m) | $\alpha_i$ |
| --- | --- | --- | --- | --- |
| 1 | $q_1$ | 0.089159 | 0 | $\pi/2$ |
| 2 | $q_2$ | 0 | -0.425 | 0 |
| 3 | $q_3$ | 0 | -0.39225 | 0 |
| 4 | $q_4$ | 0.10915 | 0 | $\pi/2$ |
| 5 | $q_5$ | 0.09465 | 0 | $-\pi/2$ |
| 6 | $q_6$ | 0.0823 | 0 | 0 |

At $q = \mathbf{0}$, hand evaluation gives the tool position $(a_2 + a_3,\; -(d_4 + d_6),\; d_1 - d_5) = (-0.81725,\; -0.19145,\; -0.005491)$ m. The code in the next section reproduces this.

### Implementation

#### Core NumPy Library

```python
import numpy as np

def dh_standard(theta, d, a, alpha):
    """Standard (distal) DH: Rz(theta) Tz(d) Tx(a) Rx(alpha)."""
    ct, st = np.cos(theta), np.sin(theta)
    ca, sa = np.cos(alpha), np.sin(alpha)
    return np.array([
        [ct, -st * ca,  st * sa, a * ct],
        [st,  ct * ca, -ct * sa, a * st],
        [0.0,      sa,       ca,      d],
        [0.0,     0.0,      0.0,    1.0],
    ])

def dh_modified(theta, d, a_prev, alpha_prev):
    """Modified (proximal, Craig) DH: Rx(alpha_prev) Tx(a_prev) Rz(theta) Tz(d)."""
    ct, st = np.cos(theta), np.sin(theta)
    ca, sa = np.cos(alpha_prev), np.sin(alpha_prev)
    return np.array([
        [ct,       -st,      0.0,     a_prev],
        [st * ca,  ct * ca,  -sa,  -sa * d],
        [st * sa,  ct * sa,   ca,   ca * d],
        [0.0,      0.0,      0.0,      1.0],
    ])

def fk_chain(dh_rows, q, joint_types, transform=dh_standard):
    """
    dh_rows: list of (theta_offset, d_offset, a, alpha) per joint.
             For modified DH pass (theta_offset, d_offset, a_prev, alpha_prev).
    q: joint values (rad for R, meters for P).
    joint_types: string such as "RRPR".
    Returns (T_0n, frames) where frames[i] = T_0i and frames[0] = I.
    """
    T = np.eye(4)
    frames = [T.copy()]
    for (th0, d0, a, alpha), qi, jt in zip(dh_rows, q, joint_types):
        theta = th0 + (qi if jt == "R" else 0.0)
        d = d0 + (qi if jt == "P" else 0.0)
        T = T @ transform(theta, d, a, alpha)
        frames.append(T.copy())
    return T, frames

def print_matrix(T, precision=5):
    for row in np.round(T, precision) + 0.0:   # "+ 0.0" removes negative zeros
        print(" ".join(f"{v:8.{precision}f}" for v in row))
```

#### Planar 2R and the Standard-versus-Modified Check

```python
l1, l2 = 1.0, 0.5
q = np.radians([30.0, 45.0])

std_rows = [(0, 0, l1, 0), (0, 0, l2, 0)]
T_std, _ = fk_chain(std_rows, q, "RR", dh_standard)

x, y = T_std[0, 3], T_std[1, 3]
phi = np.degrees(np.arctan2(T_std[1, 0], T_std[0, 0]))
print(f"x={x:.4f}, y={y:.4f}, phi={phi:.1f} deg")

# Equivalent modified-DH rows: (a_prev, alpha_prev) shifted by one row,
# plus a fixed tool transform Tx(a_n) Rx(alpha_n) appended at the end.
mdh_rows = [(0, 0, 0.0, 0.0), (0, 0, l1, 0.0)]
T_mod, _ = fk_chain(mdh_rows, q, "RR", dh_modified)
T_mod = T_mod @ dh_modified(0.0, 0.0, l2, 0.0)       # tool: Tx(l2)
print(np.allclose(T_std, T_mod))
```

**Output**



```
x=0.9954, y=0.9830, phi=75.0 deg
True
```

#### UR5-Type Arm at the Zero Configuration

```python
UR5 = [
    (0.0, 0.089159,  0.0,      np.pi / 2),
    (0.0, 0.0,      -0.425,    0.0),
    (0.0, 0.0,      -0.39225,  0.0),
    (0.0, 0.10915,   0.0,      np.pi / 2),
    (0.0, 0.09465,   0.0,     -np.pi / 2),
    (0.0, 0.0823,    0.0,      0.0),
]

T, frames = fk_chain(UR5, np.zeros(6), "RRRRRR")
print_matrix(T)
```

**Output**



```
 1.00000  0.00000  0.00000 -0.81725
 0.00000  0.00000 -1.00000 -0.19145
 0.00000  1.00000  0.00000 -0.00549
 0.00000  0.00000  0.00000  1.00000
```

#### Symbolic Derivation with SymPy

```python
import sympy as sp

t1, t2, l1, l2 = sp.symbols("theta1 theta2 l1 l2")

def A(theta, d, a, alpha):
    ct, st, ca, sa = sp.cos(theta), sp.sin(theta), sp.cos(alpha), sp.sin(alpha)
    return sp.Matrix([
        [ct, -st * ca,  st * sa, a * ct],
        [st,  ct * ca, -ct * sa, a * st],
        [0,        sa,       ca,      d],
        [0,         0,        0,      1],
    ])

T = sp.simplify(A(t1, 0, l1, 0) * A(t2, 0, l2, 0))
print(sp.simplify(T[0, 3]))
```

**Output**

The result is equivalent to `l1*cos(theta1) + l2*cos(theta1 + theta2)`. The exact term ordering may differ between SymPy versions.

#### Using a Robotics Library

The Robotics Toolbox for Python provides DH-based robot models. Class names and signatures can differ between versions, so consult the installed version's documentation.

```python
import numpy as np
import roboticstoolbox as rtb
from math import pi

robot = rtb.DHRobot(
    [
        rtb.RevoluteDH(d=0.089159, a=0.0,      alpha= pi / 2),
        rtb.RevoluteDH(d=0.0,      a=-0.425,   alpha=0.0),
        rtb.RevoluteDH(d=0.0,      a=-0.39225, alpha=0.0),
        rtb.RevoluteDH(d=0.10915,  a=0.0,      alpha= pi / 2),
        rtb.RevoluteDH(d=0.09465,  a=0.0,      alpha=-pi / 2),
        rtb.RevoluteDH(d=0.0823,   a=0.0,      alpha=0.0),
    ],
    name="UR5-standard-DH",
)
print(robot.fkine(np.zeros(6)))
```

Modified-DH models in the same library use separate classes (for example `RevoluteMDH`); the parameter semantics follow the proximal convention.

### From Pose to Useful Outputs

#### Orientation Extraction

For $R = R_z(\psi)R_y(\vartheta)R_x(\phi)$ (yaw-pitch-roll, ZYX Euler angles):

$$\psi = \mathrm{atan2}(r_{21}, r_{11}), \qquad
\vartheta = \mathrm{atan2}\!\left(-r_{31},\; \sqrt{r_{11}^2 + r_{21}^2}\right), \qquad
\phi = \mathrm{atan2}(r_{32}, r_{33})$$

At $\vartheta = \pm 90^\circ$ the representation is singular (gimbal lock): $\psi$ and $\phi$ are no longer independently determined. Quaternions or the rotation matrix itself avoid this problem and are preferred for internal computation.

#### Numerical Hygiene

- After long chains or repeated composition, re-orthonormalize $R$ (for example via SVD or quaternion normalization) if drift matters.
- Use `atan2`, not `atan`, to recover angles.
- Small numerical residuals such as $10^{-17}$ appear instead of exact zeros when $\alpha = \pi/2$. Compare with tolerances.

### Connection to the Jacobian

The FK map is the base for velocity kinematics. With the geometric Jacobian relating joint rates to tool linear and angular velocity, $\begin{bmatrix} v \\ \omega \end{bmatrix} = J(q)\,\dot{q}$, each column for standard DH is

$$J_i = \begin{cases}
\begin{bmatrix} z_{i-1} \times (p_n - o_{i-1}) \\ z_{i-1} \end{bmatrix} & \text{revolute joint } i \\[2ex]
\begin{bmatrix} z_{i-1} \\ 0 \end{bmatrix} & \text{prismatic joint } i
\end{cases}$$

where $z_{i-1}$ is the third column of $R^0_{i-1}$ and $o_{i-1}$ is the translation of $T^0_{i-1}$. In modified DH, the joint axis is $z_i$ instead, so the indices shift.

```python
def geometric_jacobian(frames, joint_types):
    """frames from fk_chain with standard DH (frames[i] = T_0i)."""
    p_n = frames[-1][:3, 3]
    J = np.zeros((6, len(joint_types)))
    for i, jt in enumerate(joint_types):
        z = frames[i][:3, 2]
        o = frames[i][:3, 3]
        if jt == "R":
            J[:3, i] = np.cross(z, p_n - o)
            J[3:, i] = z
        else:
            J[:3, i] = z
    return J
```

A good unit test is to compare each column against a finite difference of the FK position, $\big(p(q + \epsilon e_i) - p(q - \epsilon e_i)\big)/(2\epsilon)$.

### DH versus Other Representations

| Representation | Parameters per Joint | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Standard DH | 4 | Minimal, compact tables, widely taught | Frame placement rules are rigid; index shift between axis and frame; awkward for trees |
| Modified DH | 4 | Natural for branching structures; common in dynamics and calibration | Differs from standard; mixing the two is a classic error |
| Product of Exponentials (POE) | Screw axis $\mathcal{S}_i$ (6) plus home pose $M$ | No per-link frame rules; every joint axis expressed in one base frame; smooth parameterization | Needs screw-axis algebra; tables look less like drawings |
| URDF (ROS) | Joint origin ($xyz$, $rpy$) plus axis | Direct 3D geometry and inertial data, tooling support (visualization, planning, simulation) | Not minimal; redundant parameters; no built-in calibration structure |

The POE formulation writes FK as

$$T(q) = e^{[\mathcal{S}_1]q_1}\, e^{[\mathcal{S}_2]q_2} \cdots e^{[\mathcal{S}_n]q_n}\, M$$

where $M$ is the end-effector pose at $q = 0$ and $[\mathcal{S}_i]$ is the matrix form of the screw axis of joint $i$ expressed in the base frame.

#### Mapping Modified DH to URDF

Since $\mathrm{Rot}_z(\theta)$ commutes with $\mathrm{Trans}_z(d)$, the modified DH transform can be rewritten as $\mathrm{Rot}_x(\alpha_{i-1})\mathrm{Trans}_x(a_{i-1})\mathrm{Trans}_z(d_i)\,\mathrm{Rot}_z(\theta_i)$. A URDF joint applies its fixed `origin` transform followed by the joint motion about `axis`, so the first three factors become the origin:

```xml
<joint name="joint_i" type="revolute">
  <parent link="link_im1"/>
  <child  link="link_i"/>
  <!-- xyz = ( a_{i-1}, -d_i*sin(alpha_{i-1}), d_i*cos(alpha_{i-1}) ), rpy = ( alpha_{i-1}, 0, 0 ) -->
  <origin xyz="0.4318 0.0 0.15" rpy="0 0 0"/>
  <axis xyz="0 0 1"/>
  <limit lower="-3.14" upper="3.14" effort="100" velocity="2.0"/>
</joint>
```

Standard DH tables are converted to this form by first regrouping them into modified rows using the shift table given earlier. The numeric values in the XML are placeholders, not a specific robot.

### Limitations and Edge Cases

- **Parallel or nearly parallel adjacent axes:** the common normal is not unique, so $d_i$ is arbitrary, and in calibration the parameters become ill-conditioned because small errors in axis direction cause large changes in $a$ and $d$. Extensions that add a rotation about the $y$ axis (such as the Hayati-Mirmirani modification) are used to avoid this.
- **Non-minimal geometry:** some mechanisms (for example offset wrists or links with complex sensor mounts) need extra fixed transforms before or after the DH chain.
- **Closed-chain and parallel mechanisms:** FK is not a simple product of per-link transforms. For a Stewart platform, IK is closed-form while FK has multiple solutions and is typically solved numerically.
- **Joint coupling and flexibility:** differential joints, belt-coupled axes, gear backlash, and link flexibility are not captured by rigid DH tables.
- **Calibration:** nominal DH values produce nominal pose accuracy. Some manufacturers supply per-unit calibration data, and kinematic calibration refines the parameters against measured poses.
- **Multiple valid DH tables:** because origin placement, axis direction, and $d_i$ for parallel axes are free choices, the same robot can have several correct tables. Two tables can differ yet yield the same end-effector pose, but their intermediate frames will differ.

### Verification and Debugging Checklist

1. Check that each $R$ satisfies $R^\top R \approx I$ and $\det R \approx +1$.
2. Evaluate FK at $q = 0$ and compare with the drawing or CAD model, applying the offsets $\delta_i$ if the controller zero differs.
3. Move one joint at a time and confirm the tool moves along the expected path (an arc for revolute, a line for prismatic).
4. Compare the end-effector pose against a simulator or manufacturer-provided FK for several random configurations.
5. Confirm that the units (degrees versus radians, millimeters versus meters) are consistent across the table and controller.
6. Check the sign of each joint axis, since a reversed $z_{i-1}$ flips the sense of rotation.
7. Check whether the table is standard or modified before reading the rows; the same four columns mean different things.
8. Validate the Jacobian with finite differences when it is derived from the same frames.

### Common Pitfalls

- Mixing standard and modified DH parameters, or using the standard matrix with a modified table.
- Misreading the index shift: in standard DH the axis of joint $i$ is $z_{i-1}$.
- Using degrees where radians are expected.
- Multiplying matrices in the wrong order.
- Forgetting the base transform or the tool transform when comparing with the controller's reported TCP pose.
- Forgetting the joint offsets $\delta_i$ between the DH zero and the controller zero.
- Treating $d_i$ as constant for a prismatic joint, or $\theta_i$ as variable for a prismatic joint.
- Assuming the DH table is unique and expecting two correct tables to be numerically identical frame by frame.
- Relying on floating-point exact zeros after trigonometric evaluation.

**Conclusion**

Forward kinematics gives the unique pose of a serial manipulator's end-effector from its joint values by multiplying one homogeneous transform per link. The Denavit-Hartenberg convention makes this systematic: two geometric rules (DH1 and DH2) for placing frames reduce each link-to-link transform to four parameters, one of which is the joint variable. Standard and modified DH describe the same physical robots with different frame placement and matrix factorizations, and they can be converted by shifting the $(a, \alpha)$ pair by one row. Reliable use depends on consistent conventions, correct joint offsets and base/tool transforms, and verification against a trusted reference such as CAD, a simulator, or manufacturer data.

**Next Steps**

- Inverse Kinematics: Analytical and Numerical Solutions
- Geometric and Analytical Jacobians and Singularity Analysis
- Product of Exponentials Formulation and Screw Theory
- Kinematic Calibration and Parameter Identification
- URDF and SDF Modeling of Kinematic Chains
- Workspace Analysis and Reachability Maps
- Forward Kinematics of Parallel Mechanisms
- Rotation Representations: Euler Angles, Axis-Angle, and Quaternions
- Velocity and Acceleration Propagation for Dynamics