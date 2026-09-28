## The Denavit-Hartenberg Parameter Convention


### Overview

The Denavit-Hartenberg (DH) convention is a systematic method for assigning coordinate frames to the links of a serial manipulator, reducing the description of relative position and orientation between consecutive links to exactly four parameters instead of the six generally required to define an arbitrary rigid-body transformation. This parameter reduction is possible because of two geometric constraints imposed on how consecutive frames are attached to the joint axes, making DH the standard method for deriving forward kinematics of serial robotic manipulators.

### The Four DH Parameters

**Key Points**

For each link $i$ (connecting joint $i$ to joint $i+1$, or frame $i-1$ to frame $i$), four parameters define the transformation:

- $a_i$ (**link length**): the distance from axis $z_{i-1}$ to axis $z_i$, measured along the common normal (the axis $x_i$).
- $\alpha_i$ (**link twist**): the angle from axis $z_{i-1}$ to axis $z_i$, measured about axis $x_i$.
- $d_i$ (**link offset**): the distance from the origin of frame $i-1$ to the intersection of the common normal with axis $z_{i-1}$, measured along axis $z_{i-1}$.
- $\theta_i$ (**joint angle**): the angle from axis $x_{i-1}$ to axis $x_i$, measured about axis $z_{i-1}$.

For a **revolute joint**, $\theta_i$ is the variable (joint) parameter while $a_i, \alpha_i, d_i$ are fixed by link geometry. For a **prismatic joint**, $d_i$ is the variable parameter while $a_i, \alpha_i, \theta_i$ are fixed.

### Frame Assignment Rules

**Key Points**

- The $z_i$ axis is aligned with the axis of joint $i+1$ (the convention used here follows the common textbook assignment where $z_i$ is the axis about which/along which joint $i+1$ moves).
- The $x_i$ axis is directed along the common normal from $z_{i-1}$ to $z_i$; if the two axes intersect, $x_i$ is chosen perpendicular to the plane containing both.
- The $y_i$ axis is determined by the right-hand rule to complete the frame ($y_i = z_i \times x_i$).
- Frame $0$ (the base frame) and frame $n$ (the end-effector frame) are assigned by convention, often with some parameters set to zero for simplicity (e.g., $d_1 = 0$, or aligning frame 0 with frame 1 at the home position).

**Why Only Four Parameters Suffice**

An arbitrary transform between two rigid frames requires six independent parameters (three translation, three rotation). DH reduces this to four because of two constraints built into the frame assignment rule: axis $x_i$ is constructed specifically to be the common normal between $z_{i-1}$ and $z_i$, which enforces (1) that $x_i$ is perpendicular to $z_{i-1}$, and (2) that $x_i$ intersects $z_{i-1}$. These two geometric constraints eliminate two of the six degrees of freedom, leaving exactly $a_i$, $\alpha_i$, $d_i$, $\theta_i$ as the independent quantities.

### The Homogeneous Transformation Matrix

The transformation from frame $i-1$ to frame $i$ is composed of four elementary transformations applied in sequence: rotate about $z_{i-1}$ by $\theta_i$, translate along $z_{i-1}$ by $d_i$, translate along $x_i$ by $a_i$, then rotate about $x_i$ by $\alpha_i$:

$${}^{i-1}_{i}T = \text{Rot}(z, \theta_i) \cdot \text{Trans}(z, d_i) \cdot \text{Trans}(x, a_i) \cdot \text{Rot}(x, \alpha_i)$$

Expanded, this yields the standard DH transformation matrix:

$${}^{i-1}_{i}T =
\begin{bmatrix}
\cos\theta_i & -\sin\theta_i \cos\alpha_i & \sin\theta_i \sin\alpha_i & a_i \cos\theta_i \\
\sin\theta_i & \cos\theta_i \cos\alpha_i & -\cos\theta_i \sin\alpha_i & a_i \sin\theta_i \\
0 & \sin\alpha_i & \cos\alpha_i & d_i \\
0 & 0 & 0 & 1
\end{bmatrix}$$

The overall forward kinematics transformation from base to end-effector is the product of all individual link transforms:

$${}^{0}_{n}T = {}^{0}_{1}T \cdot {}^{1}_{2}T \cdots {}^{n-1}_{n}T$$

The position of the end-effector origin in the base frame is directly read from the fourth column (translation component) of ${}^{0}_{n}T$, and the orientation from the upper-left $3\times3$ rotation submatrix.

```mermaid
flowchart LR
    A["Frame i-1"] -- "Rot(z, theta_i)" --> B["Intermediate 1"]
    B -- "Trans(z, d_i)" --> C["Intermediate 2"]
    C -- "Trans(x, a_i)" --> D["Intermediate 3"]
    D -- "Rot(x, alpha_i)" --> E["Frame i"]
```

### Standard (Distal) vs. Modified (Proximal) DH Convention

**Key Points**

Two variants of the DH convention exist, differing in whether parameters describe the transformation from frame $i-1$ using frame $i$'s axis assignments or vice versa. This distinction is a frequent source of errors when combining kinematic parameters from different textbooks or software packages.

**Standard DH (Denavit-Hartenberg original, sometimes called "distal")**

- $z_i$ is the axis of joint $i+1$ (as described above); frame $i$ is attached to the distal (far) end of link $i$.
- The transformation matrix is as given in the previous section.

**Modified DH (Craig's convention, sometimes called "proximal")**

- $z_i$ is the axis of joint $i$ itself (not joint $i+1$); frame $i$ is attached to the proximal (near) end of link $i$.
- The order of elementary transformations differs: rotate about $x_{i-1}$ by $\alpha_{i-1}$, translate along $x_{i-1}$ by $a_{i-1}$, then rotate about $z_i$ by $\theta_i$, translate along $z_i$ by $d_i$:

$${}^{i-1}_{i}T = \text{Rot}(x, \alpha_{i-1}) \cdot \text{Trans}(x, a_{i-1}) \cdot \text{Rot}(z, \theta_i) \cdot \text{Trans}(z, d_i)$$

- The resulting matrix has a different structure than the standard form, and parameter indices are shifted by one link relative to the standard convention for the same physical robot.

[Unverified] Both conventions are in widespread use across robotics textbooks and commercial simulation/CAD software, so DH parameter tables obtained from different sources for nominally the same robot should never be combined without first confirming which convention each source uses, since mixing them produces an incorrect kinematic model without any error being raised by the matrix algebra itself.

### Worked Example: 2-DOF Planar Manipulator

**Example**

Consider a 2-link planar revolute-revolute (RR) manipulator with link lengths $a_1$ and $a_2$, both joints rotating about axes parallel to $z_0$ (out of the plane), lying entirely in the $x$-$y$ plane. Using standard DH convention:

| Link $i$ | $a_i$ | $\alpha_i$ | $d_i$ | $\theta_i$ |
| --- | --- | --- | --- | --- |
| 1 | $a_1$ | $0$ | $0$ | $\theta_1$ (variable) |
| 2 | $a_2$ | $0$ | $0$ | $\theta_2$ (variable) |

Since $\alpha_i = 0$ for both links (all joint axes parallel, planar manipulator), each individual transform simplifies to:

$${}^{i-1}_{i}T =
\begin{bmatrix}
\cos\theta_i & -\sin\theta_i & 0 & a_i \cos\theta_i \\
\sin\theta_i & \cos\theta_i & 0 & a_i \sin\theta_i \\
0 & 0 & 1 & 0 \\
0 & 0 & 0 & 1
\end{bmatrix}$$

Multiplying ${}^{0}_{1}T \cdot {}^{1}_{2}T$ and extracting the translation components gives the well-known planar 2R forward kinematics result:

$$x = a_1\cos\theta_1 + a_2\cos(\theta_1+\theta_2)$$



$$y = a_1\sin\theta_1 + a_2\sin(\theta_1+\theta_2)$$

**Output**: For $a_1 = 0.5\,m$, $a_2 = 0.4\,m$, $\theta_1 = 30°$, $\theta_2 = 45°$:

$$x = 0.5\cos(30°) + 0.4\cos(75°) = 0.5(0.866) + 0.4(0.259) = 0.433 + 0.104 = 0.537\,m$$



$$y = 0.5\sin(30°) + 0.4\sin(75°) = 0.5(0.5) + 0.4(0.966) = 0.25 + 0.386 = 0.636\,m$$

The end-effector position is $(0.537, 0.636)\,m$ in the base frame.

### SVG: DH Frame Assignment on a Single Link (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400">
<text x="350" y="25" font-size="16" text-anchor="middle" font-weight="bold">DH Frame Assignment Between Consecutive Links (svg_diagram)</text>

<line x1="120" y1="350" x2="120" y2="80" stroke="#1a5276" stroke-width="2" marker-end="url(#arrow)" />
<text x="130" y="90" font-size="14" fill="#1a5276">z(i-1)</text>

<line x1="120" y1="300" x2="260" y2="300" stroke="#1a5276" stroke-width="2" marker-end="url(#arrow)" />
<text x="265" y="305" font-size="14" fill="#1a5276">x(i-1)</text>

<text x="90" y="320" font-size="13">Frame i-1</text>


<line x1="420" y1="300" x2="480" y2="140" stroke="#a93226" stroke-width="2" marker-end="url(#arrow2)" />
<text x="490" y="140" font-size="14" fill="#a93226">z(i)</text>

<line x1="120" y1="300" x2="420" y2="300" stroke="#7d3c98" stroke-width="2" stroke-dasharray="4,3" />
<line x1="420" y1="300" x2="560" y2="300" stroke="#a93226" stroke-width="2" marker-end="url(#arrow2)" />
<text x="565" y="305" font-size="14" fill="#a93226">x(i)</text>

<text x="430" y="320" font-size="13">Frame i</text>



<text x="250" y="290" font-size="13" fill="`#7d3c98`">a(i): common normal length</text>

<text x="130" y="200" font-size="13" fill="`#117864`">theta(i): angle x(i-1) to x(i) about z(i-1)</text>

<text x="440" y="220" font-size="13" fill="`#ca6f1e`">alpha(i): angle z(i-1) to z(i) about x(i)</text>

<text x="60" y="270" font-size="13" fill="`#117864`">d(i): offset along z(i-1)</text>


<circle cx="120" cy="300" r="4" fill="black" />
<circle cx="420" cy="300" r="4" fill="black" />
</svg>

### Common Pitfalls

**Key Points**

- Mixing standard and modified DH conventions when transcribing parameters from different sources, producing a self-consistent but physically incorrect model.
- Incorrect frame assignment at the base and end-effector (frames 0 and n), which do not follow the same $z$-along-joint-axis rule as intermediate frames and are chosen by convention.
- Singularities in parameter assignment when consecutive joint axes are parallel (common normal is not unique — any point along the parallel axes works, so $a_i$ is well-defined but the frame origin location has an extra degree of freedom that must be fixed by convention, often by setting $d_i = 0$).
- Sign ambiguity in $\alpha_i$ and $\theta_i$ depending on the chosen positive direction for the right-hand rule at each joint, which must be applied consistently across the entire kinematic chain.

### Related Topics

- Forward vs. inverse kinematics solution methods (analytical and numerical)
- Jacobian matrix derivation from DH parameters for velocity kinematics
- Product-of-exponentials (POE) / screw theory as an alternative to DH parameterization
- Singularity analysis of serial manipulators
- URDF (Unified Robot Description Format) and its relationship to kinematic parameterization
- Calibration of DH parameters from physical robot measurement data