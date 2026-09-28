## Denavit-Hartenberg Parameters


### Definition and Scope

Denavit-Hartenberg (DH) parameters are a standardized, minimal four-parameter convention for describing the geometric relationship between consecutive links of a serial kinematic chain, and for systematically assigning coordinate frames to each link. Introduced by Jacques Denavit and Richard Hartenberg in 1955, the DH convention reduces what would otherwise require six independent parameters (three rotational, three translational) per link-to-link transformation down to exactly four, by exploiting a specific, consistent frame-assignment procedure — making it the most widely taught and historically dominant method for deriving serial manipulator forward kinematics.

**Key Points**

- DH parameters achieve a minimal four-parameter-per-joint representation by adopting a specific frame-assignment convention, not by any inherent property of rigid transformations in general
- Two distinct DH conventions exist — "standard" (classic/Denavit-Hartenberg) and "modified" (Craig's convention) — which assign frames differently and produce numerically different (though kinematically equivalent) parameter tables for the same physical robot
- Correct, consistent application of the chosen convention's frame-assignment rules is essential; DH parameters derived by inconsistently mixing rules from the two conventions produce an incorrect kinematic model

---

### 1. The Four DH Parameters

For each joint $i$ connecting link $i-1$ to link $i$, the DH convention defines exactly four parameters:

- **Link Length ($a_i$):** The distance between the $z_{i-1}$ and $z_i$ axes, measured along the common perpendicular ($x_i$ axis).
- **Link Twist ($\alpha_i$):** The angle between the $z_{i-1}$ and $z_i$ axes, measured about the $x_i$ axis.
- **Link Offset ($d_i$):** The distance between the $x_{i-1}$ and $x_i$ axes, measured along the $z_{i-1}$ axis — this is the variable joint parameter for a **prismatic** joint.
- **Joint Angle ($\theta_i$):** The angle between the $x_{i-1}$ and $x_i$ axes, measured about the $z_{i-1}$ axis — this is the variable joint parameter for a **revolute** joint.

For any given joint type, three of these four parameters are fixed constants determined by the robot's physical geometry, and exactly one (either $\theta_i$ for revolute or $d_i$ for prismatic joints) is the variable joint parameter that changes as the robot moves.

---

### 2. Frame Assignment Convention (Standard DH)

#### 2.1 Axis Assignment Rules

- The $z_{i-1}$ axis is assigned along the axis of motion of joint $i$ (the rotation axis for a revolute joint, or the translation direction for a prismatic joint).
- The $x_i$ axis is assigned along the common perpendicular between $z_{i-1}$ and $z_i$, pointing from $z_{i-1}$ toward $z_i$ (when the axes are parallel, the common perpendicular's direction requires a specific convention choice, typically pointing away from the previous joint).
- The $y_i$ axis is determined by the right-hand rule to complete an orthonormal frame (rarely used directly in the parameter definitions themselves, but necessary for a well-defined coordinate frame).
- Frame $i$ (attached to link $i$) is located at the intersection of $x_i$ with $z_i$.

#### 2.2 Special Cases

- **Parallel Consecutive Joint Axes:** When $z_{i-1}$ and $z_i$ are parallel, there is no unique common perpendicular, and $a_i$ can be measured along any mutually perpendicular line — the specific choice affects the numerical parameter values but not the resulting kinematic model, provided the choice is applied consistently.
- **Intersecting Consecutive Joint Axes:** When $z_{i-1}$ and $z_i$ intersect, $a_i = 0$ (no common perpendicular distance to measure), simplifying the corresponding transformation.

**Key Points**

- The $z$-axis-along-joint-axis rule is the foundational assignment that everything else in the DH convention builds from
- Ambiguity in frame placement arises specifically for parallel or intersecting axis cases, requiring the designer to make (and then consistently apply) a specific convention choice
- Because frame assignment is convention-dependent rather than uniquely forced by the robot's geometry, two engineers can derive numerically different (but kinematically equivalent) DH tables for the identical physical robot

---

### 3. The Link Transformation Matrix

#### 3.1 Standard DH Transformation

Given the four parameters, the homogeneous transformation from frame $i-1$ to frame $i$ is the product of four elementary transformations, applied in a specific fixed order:

$$T_i^{i-1} = \text{Rot}_z(\theta_i) \, \text{Trans}_z(d_i) \, \text{Trans}_x(a_i) \, \text{Rot}_x(\alpha_i)$$

Expanded into a single 4×4 matrix:

$$T_i^{i-1} = \begin{bmatrix}
\cos\theta_i & -\sin\theta_i\cos\alpha_i & \sin\theta_i\sin\alpha_i & a_i\cos\theta_i \\
\sin\theta_i & \cos\theta_i\cos\alpha_i & -\cos\theta_i\sin\alpha_i & a_i\sin\theta_i \\
0 & \sin\alpha_i & \cos\alpha_i & d_i \\
0 & 0 & 0 & 1
\end{bmatrix}$$

This single matrix form, parameterized by exactly the four DH values for joint $i$, is what gets chained (matrix-multiplied) across all joints to produce the full forward kinematics chain, as covered under forward and inverse kinematics.

#### 3.2 Standard vs. Modified DH Convention

- **Standard (Classic) DH:** Frame $i$ is placed at the *end* of link $i$ (at the distal joint), and the transformation order is as given above (rotate about $z_{i-1}$, translate along $z_{i-1}$, translate along the new $x_i$, rotate about the new $x_i$).
- **Modified DH (Craig's Convention):** Frame $i$ is placed at the *start* of link $i$ (at the proximal joint), with the elementary transformation order rearranged accordingly:

$$T_i^{i-1} = \text{Rot}_x(\alpha_{i-1}) \, \text{Trans}_x(a_{i-1}) \, \text{Rot}_z(\theta_i) \, \text{Trans}_z(d_i)$$

The two conventions produce numerically different parameter tables and transformation matrix structures for the identical physical robot, and are **not** interchangeable — a parameter table derived under one convention, if applied using the other convention's transformation matrix formula, produces an incorrect kinematic model. This is a frequent source of practical error when combining reference material, textbooks, or software tools that assume different conventions without explicitly stating which one is in use. [Unverified: exact prevalence of each convention varies by textbook, academic tradition, and specific robotics software/toolchain]

**Example**

A 3-DOF articulated robot arm (shoulder, elbow, wrist, all revolute, all axes parallel except the first) has its DH table derived with joint 1's $z_0$ axis vertical (base rotation), and joints 2 and 3's $z$ axes horizontal and parallel to each other (shoulder and elbow flexion). Because joints 2 and 3 have parallel axes, $\alpha_2 = 0$ and $a_2$ equals the physical upper-arm link length; because joint 1's axis is perpendicular to joint 2's axis, $\alpha_1 = 90°$. The resulting four-row DH table (one row per joint, each with $a_i, \alpha_i, d_i, \theta_i$) fully specifies the forward kinematics via the chained transformation product — illustrating how the DH parameters directly encode the physical link geometry (lengths, offsets) and joint axis relationships (twists) in a compact, systematic tabular form.

---

### 4. Practical Derivation Procedure

#### 4.1 Standard Step-by-Step Process

1. **Identify joint axes:** Determine the axis of motion for each joint (rotation axis for revolute, translation direction for prismatic) and label these as the $z_{i-1}$ axes.
2. **Assign frame origins:** Locate each frame origin at the intersection of consecutive joint axes' common perpendicular (or at the intersection point, if the axes intersect).
3. **Assign $x_i$ axes:** Along the common perpendicular between $z_{i-1}$ and $z_i$, resolving the parallel/intersecting special cases per convention.
4. **Measure the four parameters:** For each joint, geometrically measure/derive $a_i$, $\alpha_i$, $d_i$, and $\theta_i$ from the assigned frames.
5. **Tabulate:** Compile all joints' parameters into a single DH table (rows = joints, columns = $a_i, \alpha_i, d_i, \theta_i$), which fully specifies the manipulator's forward kinematics.

#### 4.2 Common Practical Pitfalls

- **Convention Mixing:** Using standard DH frame-assignment rules but the modified DH transformation matrix formula (or vice versa), producing an internally inconsistent and incorrect model.
- **Sign Convention Errors:** Incorrect sign assignment for $\theta_i$, $\alpha_i$ rotation directions relative to the chosen frame orientations, a common source of subtle kinematic errors that may only manifest for specific joint configurations rather than being immediately obvious.
- **Home Configuration Ambiguity:** Failing to clearly specify the robot's "zero" or "home" configuration (the joint values at which the physical robot geometry matches the assumed reference orientation used to derive the DH table), leading to an offset error between the DH-based kinematic model and the physical robot's actual joint encoder zero positions.

---

### 5. Comparison to Alternative Representations

While DH parameters remain the most widely taught convention, the Product of Exponentials (POE) formulation — covered under forward and inverse kinematics — is an increasingly used alternative that defines each joint's contribution via its screw axis expressed directly in a single fixed base frame, avoiding DH's per-link sequential frame-assignment convention and its associated parallel/intersecting-axis ambiguity resolution. POE is often considered more geometrically transparent (screw axes have direct physical meaning as the joint's instantaneous rotation/translation axis) and avoids the standard/modified DH convention-mismatch pitfall entirely, since there is only one standard POE formulation rather than two competing sub-conventions. [Inference: whether an individual engineer or organization prefers DH or POE is substantially influenced by which convention was taught first and by existing toolchain/codebase conventions, rather than a universally agreed technical superiority of one over the other]

---

### 6. DH Frame Assignment Diagram

```mermaid
flowchart TD
    A[Identify Joint Axes] --> B[Assign z_i-1 along joint i axis]
    B --> C{Consecutive Axes Relationship}
    C -->|Skew| D[x_i along common perpendicular]
    C -->|Parallel| E[Common perpendicular ambiguous: choose consistent convention]
    C -->|Intersecting| F[a_i = 0, origin at intersection]
    D --> G[Measure Four Parameters]
    E --> G
    F --> G
    G --> H[a_i: link length]
    G --> I[alpha_i: link twist]
    G --> J[d_i: link offset - variable if prismatic]
    G --> K[theta_i: joint angle - variable if revolute]
    H --> L[Compile DH Table]
    I --> L
    J --> L
    K --> L
    L --> M[Chain Transformation Matrices for Forward Kinematics]
```

---

### 7. DH Parameter Geometric Definitions (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<title>DH Parameters: Link Length, Twist, Offset, Joint Angle (svg_diagram)</title>
<rect x="10" y="10" width="680" height="300" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="30" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Denavit-Hartenberg Parameters (svg_diagram)</text>
<line x1="150" y1="250" x2="150" y2="80" stroke="#1f6f9f" stroke-width="2" />
<text x="150" y="70" font-size="11" text-anchor="middle" font-family="sans-serif">z_i-1</text>
<circle cx="150" cy="250" r="4" fill="#1f6f9f" />
<text x="150" y="270" font-size="10" text-anchor="middle" font-family="sans-serif">frame i-1</text>
<line x1="150" y1="180" x2="450" y2="180" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowD)" />
<text x="300" y="170" font-size="11" text-anchor="middle" font-family="sans-serif">a_i (link length)</text>
<line x1="450" y1="250" x2="450" y2="130" stroke="#d9534f" stroke-width="2" />
<text x="450" y="120" font-size="11" text-anchor="middle" font-family="sans-serif">z_i</text>
<circle cx="450" cy="180" r="4" fill="#333333" />
<text x="450" y="200" font-size="10" text-anchor="middle" font-family="sans-serif">frame i</text>
<line x1="450" y1="180" x2="580" y2="180" stroke="#5cb85c" stroke-width="2" />
<text x="590" y="184" font-size="11" font-family="sans-serif">x_i</text>
<path d="M150,220 A40,40 0 0,1 190,250" fill="none" stroke="#f0ad4e" stroke-width="2" />
<text x="200" y="235" font-size="10" font-family="sans-serif" fill="#f0ad4e">theta_i (about z_i-1)</text>
<path d="M470,150 A30,30 0 0,1 480,180" fill="none" stroke="#f0ad4e" stroke-width="2" />
<text x="510" y="145" font-size="10" font-family="sans-serif" fill="#f0ad4e">alpha_i (about x_i)</text>

<text x="150" y="105" font-size="10" font-family="sans-serif">d_i (along z_i-1,</text>

<text x="150" y="118" font-size="10" font-family="sans-serif">not shown to scale)</text>

</svg>

---

### 8. Comparative Summary: Standard vs Modified DH

| Aspect | Standard (Classic) DH | Modified DH (Craig's) |
| --- | --- | --- |
| Frame $i$ location | End (distal) of link $i$ | Start (proximal) of link $i$ |
| Transformation order | Rot_z, Trans_z, Trans_x, Rot_x | Rot_x, Trans_x, Rot_z, Trans_z |
| $\alpha_i$ association | Associated with joint $i$'s own twist | Associated with the twist between link $i-1$ and $i$ |
| Common in | Many classic textbooks (e.g., Spong, Craig's earlier editions describe both) | Craig's "Introduction to Robotics," many modern robotics libraries |
| Interchangeable with the other? | No — requires matching transformation formula | No — requires matching transformation formula |

**Conclusion**

Denavit-Hartenberg parameters provide a minimal, systematic four-parameter-per-joint convention for describing serial manipulator link geometry and deriving forward kinematics, achieved through a specific, consistent frame-assignment procedure applied uniformly along the kinematic chain. The existence of two non-interchangeable conventions (standard and modified DH) makes consistent application of a single chosen convention's frame-assignment and transformation-matrix rules essential, and understanding this parameterization — including its practical pitfalls around parallel/intersecting axis ambiguity and convention mixing — remains foundational to deriving correct forward kinematics for any serial robotic manipulator, notwithstanding the increasing use of the Product of Exponentials formulation as a convention-ambiguity-free alternative.

**Related Topics**

- Product of Exponentials (POE) formulation as a DH alternative using screw theory
- Forward kinematics chain composition from DH transformation matrices
- Standard vs. modified DH convention pitfalls and conversion between them
- Robot home configuration calibration and encoder zero-offset determination
- Kinematic calibration: identifying actual (as-built) DH parameters from measurement data
- Jacobian derivation from DH-parameterized forward kinematics
- URDF (Unified Robot Description Format) as a practical alternative robot geometry specification
- Parallel and intersecting joint axis special-case handling in DH derivation