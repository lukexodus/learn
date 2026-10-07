## Denavit-Hartenberg Parameterization

### Overview

The Denavit-Hartenberg (DH) convention is a systematic method for assigning coordinate frames to each link of a serial kinematic chain and describing the transformation between consecutive links using exactly four parameters, rather than the six parameters (three rotational, three translational) generally required for an arbitrary rigid transformation. This reduction from six to four parameters is possible because of specific frame-assignment rules that exploit the structure of revolute/prismatic joint chains, and it is the basis for the forward kinematics transformation chain $T_i(\theta_i)$ referenced when composing full manipulator kinematics.

### The Four DH Parameters

For each link $i$, relative to link $i-1$:

| Parameter | Symbol | Description |
| --- | --- | --- |
| Link length | $a_i$ | Distance along $x_i$ from $z_{i-1}$ to $z_i$ |
| Link twist | $\alpha_i$ | Angle about $x_i$ from $z_{i-1}$ to $z_i$ |
| Link offset | $d_i$ | Distance along $z_{i-1}$ from $x_{i-1}$ to $x_i$ |
| Joint angle | $\theta_i$ | Angle about $z_{i-1}$ from $x_{i-1}$ to $x_i$ |

**Key Points**

- For a **revolute** joint, $\theta_i$ is the variable joint parameter; $a_i, \alpha_i, d_i$ are fixed by mechanical design
- For a **prismatic** joint, $d_i$ is the variable joint parameter; $a_i, \alpha_i, \theta_i$ are fixed
- This reduction to four parameters (versus six for a general transform) is only valid under the specific frame-assignment rules below — it is not a general-purpose transformation parameterization

### Frame Assignment Rules

**Key Points**

- The $z_i$ axis is aligned with the axis of joint $i+1$ (the joint connecting link $i$ to link $i+1$) — rotation axis for revolute, translation axis for prismatic
- The $x_i$ axis is directed along the common normal between $z_{i-1}$ and $z_i$, pointing from $z_{i-1}$ toward $z_i$
- The origin of frame $i$ is placed at the intersection of $x_i$ and $z_i$
- **Special cases requiring judgment**: when consecutive joint axes are parallel, the common normal is not uniquely defined (infinitely many common normals exist), and a specific origin choice must be made by convention (often placed to zero out $d_i$ or $a_i$ where possible); when consecutive axes intersect, $a_i = 0$ by definition since there is no common normal length to measure

### Individual Link Transformation Matrix

The transformation from frame $i-1$ to frame $i$ decomposes into four elementary transformations, applied in sequence:

$$T_i = \text{Rot}_z(\theta_i) \, \text{Trans}_z(d_i) \, \text{Trans}_x(a_i) \, \text{Rot}_x(\alpha_i)$$

Expanded into a single matrix (standard/non-modified DH convention):

$$T_i = \begin{bmatrix}
\cos\theta_i & -\sin\theta_i\cos\alpha_i & \sin\theta_i\sin\alpha_i & a_i\cos\theta_i \\
\sin\theta_i & \cos\theta_i\cos\alpha_i & -\cos\theta_i\sin\alpha_i & a_i\sin\theta_i \\
0 & \sin\alpha_i & \cos\alpha_i & d_i \\
0 & 0 & 0 & 1
\end{bmatrix}$$

The full manipulator forward kinematics is the ordered product of these per-link matrices:

$$T_{base}^{ee} = T_1(\theta_1) \, T_2(\theta_2) \cdots T_n(\theta_n)$$

### Standard vs. Modified DH Convention

**Key Points**

- **Standard (classic/Denavit-Hartenberg original) convention**: frame $i$ is attached at the far end of link $i$ (the end nearer joint $i+1$); parameters describe the transformation looking "backward" toward frame $i-1$
- **Modified DH convention (Craig's convention)**: frame $i$ is attached at the near end of link $i$ (the end nearer joint $i$); this shifts which frame each parameter is measured relative to, producing a structurally different-looking (though equally valid) parameter table for the identical physical robot
- This is a frequent source of implementation errors: a DH table sourced from one textbook/reference using one convention, combined with code implementing the other convention's matrix formula, produces silently incorrect kinematics that can appear plausible across large parts of the workspace before failing
- There is no universal notational standard across robotics literature and software libraries; verifying which convention a given parameter table or matrix formula assumes is a necessary first step before use

### DH Frame Assignment Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320">
\<style\>
.link { stroke: #4a6fa5; stroke-width: 4; }
.axis-z { stroke: #2e7d32; stroke-width: 2; }
.axis-x { stroke: #c62828; stroke-width: 2; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
.param { font-family: sans-serif; font-size: 11px; fill: #b8860b; font-style: italic; }
\</style\>
<line class="link" x1="60" y1="260" x2="220" y2="180" />
<line class="link" x1="220" y1="180" x2="420" y2="220" />
<line class="link" x1="420" y1="220" x2="600" y2="140" />
<line class="axis-z" x1="220" y1="180" x2="220" y2="90" marker-end="url(#az)" />
<text class="label" x="228" y="95">z_{i-1}</text>
<line class="axis-z" x1="420" y1="220" x2="420" y2="130" marker-end="url(#az)" />
<text class="label" x="428" y="135">z_i</text>
<line class="axis-x" x1="220" y1="180" x2="330" y2="180" marker-end="url(#ax)" />
<text class="label" x="335" y="185">x_i (common normal)</text>

<text class="param" x="240" y="150">α_i (twist about x_i)</text>

<text class="param" x="250" y="205">a_i (length along x_i)</text>

<text class="param" x="230" y="115">θ_i (angle about z_{i-1})</text>

<text class="param" x="430" y="175">d_i (offset along z_i)</text>

<circle cx="220" cy="180" r="4" fill="#222" />
<circle cx="420" cy="220" r="4" fill="#222" />
<text class="label" x="55" y="280">Base</text>
<text class="label" x="600" y="130">Link i+1</text>
</svg>

### DH Table Construction Procedure

```mermaid
flowchart TD
    A[Identify all joint axes in kinematic chain] --> B[Assign z_i along each joint's motion axis]
    B --> C[Assign x_i along common normal between z_i-1 and z_i]
    C --> D[Place origin at intersection of x_i and z_i]
    D --> E[Measure a_i: distance along x_i]
    E --> F[Measure alpha_i: angle about x_i]
    F --> G[Measure d_i: distance along z_i-1]
    G --> H[Measure theta_i: angle about z_i-1]
    H --> I{More joints remaining?}
    I -->|Yes| B
    I -->|No| J[Compile full DH parameter table]
    J --> K[Construct per-link Ti matrices]
    K --> L[Compose into full forward kinematics chain]
```

### Worked Example: 3-DOF Articulated Arm (Shoulder-Elbow-Wrist, Planar)

| Link | $a_i$ | $\alpha_i$ | $d_i$ | $\theta_i$ (variable) |
| --- | --- | --- | --- | --- |
| 1 | 0 | 90° | $L_1$ | $\theta_1$ |
| 2 | $L_2$ | 0° | 0 | $\theta_2$ |
| 3 | $L_3$ | 0° | 0 | $\theta_3$ |

Here link 1's twist of $90°$ orients the shoulder rotation axis perpendicular to the subsequent elbow/wrist plane, a common pattern for arms combining a waist-rotation joint with a planar shoulder-elbow linkage.

### Practical Considerations

- **Software tooling**: modern robotics frameworks (e.g., ROS/MoveIt via URDF) increasingly specify kinematic structure through explicit joint origin transforms and axes rather than raw DH tables, since URDF's representation avoids the common-normal ambiguity and standard/modified convention confusion — DH parameters may still be derived from a URDF model for algorithms or documentation that specifically require them
- **Verification**: after constructing a DH table, forward kinematics should be validated at a known reference configuration (e.g., all joint variables at zero) against the physical or CAD-modeled robot pose, since sign errors in $\alpha_i$ or convention mismatches often still produce a matrix that is orthonormal and "looks correct" without independent validation
- **Zero/home configuration definition**: the choice of where $\theta_i = 0$ or $d_i = 0$ is defined (home position) is a design decision that must be consistently documented, since downstream consumers of the DH table (motion planners, calibration routines) assume a specific home configuration

### Conclusion

DH parameterization provides a compact, systematic, four-parameter-per-link description of serial manipulator geometry, reducing the general six-parameter rigid transformation to four via structured frame-assignment rules. While convention ambiguity (standard vs. modified) and edge cases (parallel or intersecting axes) require care, DH parameters remain a foundational and widely-referenced representation across robotics education, legacy industrial robot documentation, and kinematic analysis tooling.

### Related Topics

- Forward kinematics of manipulators
- Modified (Craig's) DH convention vs. standard convention
- Product-of-exponentials (POE) and screw theory as DH alternatives
- URDF (Unified Robot Description Format) kinematic specification
- Manipulator Jacobian derivation from DH parameters
- Inverse kinematics and the Pieper criterion
- Kinematic calibration (identifying true DH parameters of a physical robot)