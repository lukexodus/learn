## Lie Groups SO(3) and SE(3)


### Overview

A **Lie group** is a group that is also a smooth manifold, such that the group operations (multiplication and inversion) are smooth maps. **$SO(3)$**, the Special Orthogonal group, is the Lie group of 3D rotations. **$SE(3)$**, the Special Euclidean group, is the Lie group of 3D rigid-body motions (rotation plus translation). Their associated **Lie algebras** $\mathfrak{so}(3)$ and $\mathfrak{se}(3)$ are the tangent spaces at the identity and give a linear vector-space description of infinitesimal motion.

In Robotics & Automation, this framework underlies angular and spatial velocity, the manipulator Jacobian, screw theory, attitude and pose estimation (multiplicative EKF, invariant filters), pose-graph SLAM, bundle adjustment, geometric control, and motion planning on manifolds. Its central value is that it allows calculus and optimization to be performed on rotations and poses without singular parameterizations and without leaving the constraint set.

A refresher on the underlying objects: a **rotation matrix** $R \in SO(3)$ is a $3\times3$ matrix with $R^\top R = I$ and $\det R = +1$; a **homogeneous transformation matrix** is a $4\times4$ matrix $T = \begin{bmatrix} R & \mathbf{t} \\ \mathbf{0}^\top & 1\end{bmatrix}$ that maps points by $\mathbf{p}' = R\mathbf{p} + \mathbf{t}$. These matrices are the concrete (matrix Lie group) realizations of $SO(3)$ and $SE(3)$.

**Key Points**

- $SO(3)$ is a compact, connected, 3-dimensional Lie group; $SE(3)$ is a non-compact, connected, 6-dimensional Lie group.
- Both are **non-commutative** (non-Abelian): the order of composition matters.
- $\mathfrak{so}(3)$ is the space of $3\times3$ skew-symmetric matrices, isomorphic to $\mathbb{R}^3$; $\mathfrak{se}(3)$ is isomorphic to $\mathbb{R}^6$ (twists).
- The **exponential map** takes Lie-algebra elements to group elements (Rodrigues' formula for $SO(3)$); the **logarithm map** is its local inverse.
- The exponential map is **surjective** for both groups but not injective, and the logarithm has ambiguities (at rotation angle $\pi$ for $SO(3)$).
- Composition does not correspond to vector addition in the algebra; the **Baker–Campbell–Hausdorff (BCH)** formula and the **Jacobians** relate the two.
- Estimation and optimization are performed with **small perturbations in the tangent space** ($R \leftarrow R\exp([\delta\boldsymbol{\phi}]_\times)$), which keeps iterates on the manifold.
- The **adjoint** representation moves twists and perturbations between frames.

### Group Definitions

#### $SO(3)$

$$SO(3) = \{R \in \mathbb{R}^{3\times3} \;:\; R^\top R = I,\ \det R = +1\}$$

Group axioms hold under matrix multiplication: closure ($R_1R_2 \in SO(3)$), associativity, identity ($I$), and inverse ($R^{-1} = R^\top \in SO(3)$). It is a subgroup of the orthogonal group $O(3)$ (which also includes reflections, $\det = -1$).

- **Dimension:** 3 (nine entries minus six orthonormality constraints).
- **Topology:** compact and connected. Topologically it is real projective 3-space $\mathbb{RP}^3$, and it is doubly covered by the unit quaternions $S^3 \cong SU(2)$. It is **not simply connected**: a $2\pi$ rotation about an axis is a loop that cannot be contracted, while a $4\pi$ rotation can.
- **Commutativity:** non-Abelian in 3D. (The planar group $SO(2)$ is Abelian and isomorphic to the circle $S^1$.)

#### $SE(3)$

$$SE(3) = \left\{ T = \begin{bmatrix} R & \mathbf{t} \\ \mathbf{0}^\top & 1\end{bmatrix} \;:\; R \in SO(3),\ \mathbf{t} \in \mathbb{R}^3 \right\}$$

- **Dimension:** 6.
- **Topology:** as a manifold, $SE(3) \cong SO(3) \times \mathbb{R}^3$ (non-compact because of the translation).
- **Group structure:** a **semidirect product** $SE(3) = \mathbb{R}^3 \rtimes SO(3)$, not a direct product, because rotation acts on translation:

$$(R_1,\mathbf{t}_1)\cdot(R_2,\mathbf{t}_2) = (R_1R_2,\ R_1\mathbf{t}_2 + \mathbf{t}_1)$$



$$(R,\mathbf{t})^{-1} = (R^\top,\ -R^\top\mathbf{t})$$

The semidirect structure is why $SE(3)$ composition cannot be handled by treating rotation and translation independently, and why the exponential map's translation part is $V\mathbf{v}$ rather than $\mathbf{v}$ (see below).

### Group Properties Summary

| Property | $SO(3)$ | $SE(3)$ |
| --- | --- | --- |
| **Matrix size** | $3\times3$ | $4\times4$ |
| **Dimension** | 3 | 6 |
| **Compact** | Yes | No |
| **Abelian** | No | No |
| **Algebra** | $\mathfrak{so}(3) \cong \mathbb{R}^3$ | $\mathfrak{se}(3) \cong \mathbb{R}^6$ |
| **Structure** | Simple group | Semidirect product $\mathbb{R}^3 \rtimes SO(3)$ |
| **Universal cover** | $SU(2) \cong S^3$ (unit quaternions) | $\mathbb{R}^3 \rtimes SU(2)$ (unit dual quaternions) |
| **Action** | Rotates vectors: $R\mathbf{p}$ | Moves points: $R\mathbf{p} + \mathbf{t}$ |
| **Inverse** | $R^\top$ | $(R^\top, -R^\top\mathbf{t})$ |

### Lie Algebra $\mathfrak{so}(3)$

#### Tangent Space at the Identity

Differentiate the constraint $R(s)^\top R(s) = I$ along a curve through the identity, $R(0) = I$:

$$\dot{R}^\top R + R^\top\dot{R} = 0 \quad\Rightarrow\quad \dot{R}(0)^\top + \dot{R}(0) = 0$$

so tangent vectors at the identity are skew-symmetric matrices:

$$\mathfrak{so}(3) = \{ W \in \mathbb{R}^{3\times3} : W^\top = -W \}$$

The space is 3-dimensional, matching the group dimension.

#### Hat and Vee Operators

For $\boldsymbol{\omega} = (\omega_1, \omega_2, \omega_3)^\top$:

$$[\boldsymbol{\omega}]_\times = \boldsymbol{\omega}^\wedge = \begin{bmatrix} 0 & -\omega_3 & \omega_2 \\ \omega_3 & 0 & -\omega_1 \\ -\omega_2 & \omega_1 & 0\end{bmatrix}, \qquad [\boldsymbol{\omega}]_\times\mathbf{v} = \boldsymbol{\omega}\times\mathbf{v}$$

The **vee** operator $(\cdot)^\vee$ is the inverse, extracting $\boldsymbol{\omega}$ from a skew-symmetric matrix. The hat map is a vector-space isomorphism $\mathbb{R}^3 \to \mathfrak{so}(3)$.

#### Lie Bracket

The Lie bracket of the matrix algebra is the **matrix commutator**, $[A,B] = AB - BA$. Under the hat isomorphism it becomes the cross product:

$$\big[[\mathbf{a}]_\times,\ [\mathbf{b}]_\times\big] = [\mathbf{a}\times\mathbf{b}]_\times$$

The bracket measures the failure of commutativity and is central to the BCH formula. The three basis generators $G_1, G_2, G_3$ (hat matrices of the standard basis vectors) satisfy $[G_i, G_j] = \epsilon_{ijk}G_k$.

#### Useful Identities

$$[\mathbf{a}]_\times\mathbf{b} = -[\mathbf{b}]_\times\mathbf{a}, \qquad [\mathbf{a}]_\times^2 = \mathbf{a}\mathbf{a}^\top - \|\mathbf{a}\|^2 I, \qquad R[\mathbf{a}]_\times R^\top = [R\mathbf{a}]_\times$$

The last identity (covariance of the hat operator under rotation) is the basis of the $SO(3)$ adjoint.

### Exponential and Logarithm Maps on $SO(3)$

#### Exponential Map (Rodrigues' Formula)

For $\boldsymbol{\omega} \in \mathbb{R}^3$ with $\theta = \|\boldsymbol{\omega}\|$:

$$R = \exp([\boldsymbol{\omega}]_\times) = I + \frac{\sin\theta}{\theta}[\boldsymbol{\omega}]_\times + \frac{1-\cos\theta}{\theta^2}[\boldsymbol{\omega}]_\times^2$$

This is the axis–angle rotation by $\theta$ about $\hat{\mathbf{k}} = \boldsymbol{\omega}/\theta$. The closed form follows from $[\hat{\mathbf{k}}]_\times^3 = -[\hat{\mathbf{k}}]_\times$, which collapses the matrix-exponential series. For small $\theta$, use the Taylor expansions $\sin\theta/\theta \approx 1 - \theta^2/6$ and $(1-\cos\theta)/\theta^2 \approx 1/2 - \theta^2/24$.

#### Logarithm Map

$$\theta = \arccos\!\left(\frac{\operatorname{tr}R - 1}{2}\right), \qquad \log R = \frac{\theta}{2\sin\theta}(R - R^\top), \qquad \boldsymbol{\omega} = (\log R)^\vee$$

| Case | Handling |
| --- | --- |
| $\theta \approx 0$ | Use $\boldsymbol{\omega} \approx \tfrac12(R-R^\top)^\vee$ (first-order). |
| $0 < \theta < \pi$ | Use the formula above; the logarithm is unique. |
| $\theta \approx \pi$ | $R - R^\top \to 0$; recover the axis from the symmetric part ($R + I = 2\hat{\mathbf{k}}\hat{\mathbf{k}}^\top$ at $\pi$); the sign of the axis is ambiguous. |
| Numerical robustness | Compute $\theta = \operatorname{atan2}(\|\mathbf{a}\|, (\operatorname{tr}R - 1)/2)$ with $\mathbf{a} = \tfrac12(R-R^\top)^\vee$, and re-orthonormalize $R$ first. |

**Properties of the map.**

- $\exp$ is **surjective** onto $SO(3)$ (every rotation is a rotation about some axis) but **not injective**: $\boldsymbol{\omega}$ and $\boldsymbol{\omega} + 2\pi n\hat{\mathbf{k}}$ give the same $R$.
- Restricting to the ball $\|\boldsymbol{\omega}\| < \pi$ gives a diffeomorphism onto $SO(3)$ minus the half-turn rotations; antipodal points on the sphere $\|\boldsymbol{\omega}\| = \pi$ are identified.
- $\exp(-[\boldsymbol{\omega}]_\times) = \exp([\boldsymbol{\omega}]_\times)^{-1} = R^\top$.
- $\exp([\boldsymbol{\omega}_1]_\times)\exp([\boldsymbol{\omega}_2]_\times) \ne \exp([\boldsymbol{\omega}_1 + \boldsymbol{\omega}_2]_\times)$ in general; equality holds when the vectors are parallel.

### Lie Algebra $\mathfrak{se}(3)$ and Exponential Coordinates

#### Definition and Twists

Differentiating a curve $T(s)$ in $SE(3)$ at the identity gives

$$\mathfrak{se}(3) = \left\{ [\boldsymbol{\xi}]^\wedge = \begin{bmatrix} [\boldsymbol{\omega}]_\times & \mathbf{v} \\ \mathbf{0}^\top & 0\end{bmatrix} : \boldsymbol{\omega},\mathbf{v} \in \mathbb{R}^3 \right\}$$

with the 6-vector $\boldsymbol{\xi} = (\mathbf{v}, \boldsymbol{\omega})$ called a **twist** (or **exponential coordinates** of $SE(3)$). Ordering of the components $(\mathbf{v},\boldsymbol{\omega})$ versus $(\boldsymbol{\omega},\mathbf{v})$ differs between textbooks (for example, Lynch and Park use $(\boldsymbol{\omega},\mathbf{v})$, while Barfoot and Sophus use $(\mathbf{v},\boldsymbol{\omega})$), and the block layout of adjoints and Jacobians depends on this choice.

#### Body and Spatial Twists

For a moving frame $T(t)$:

$$[\boldsymbol{\xi}_b]^\wedge = T^{-1}\dot{T} \quad\text{(body twist)}, \qquad [\boldsymbol{\xi}_s]^\wedge = \dot{T}T^{-1} \quad\text{(spatial twist)}$$

For the rotational part: $R^\top\dot{R} = [\boldsymbol{\omega}_b]_\times$ and $\dot{R}R^\top = [\boldsymbol{\omega}_s]_\times$, with $\boldsymbol{\omega}_s = R\boldsymbol{\omega}_b$. The linear parts differ in meaning: the body linear velocity is $\mathbf{v}_b = R^\top\dot{\mathbf{t}}$, whereas the spatial "linear velocity" $\mathbf{v}_s = \dot{\mathbf{t}} - \boldsymbol{\omega}_s\times\mathbf{t}$ is the velocity of the (imagined) body-fixed point currently at the world origin, not the velocity of the body origin.

#### Exponential Map on $SE(3)$

$$T = \exp([\boldsymbol{\xi}]^\wedge) = \begin{bmatrix} R & V\mathbf{v} \\ \mathbf{0}^\top & 1\end{bmatrix}, \quad R = \exp([\boldsymbol{\omega}]_\times)$$



$$V = I + \frac{1-\cos\theta}{\theta^2}[\boldsymbol{\omega}]_\times + \frac{\theta - \sin\theta}{\theta^3}[\boldsymbol{\omega}]_\times^2, \qquad \theta = \|\boldsymbol{\omega}\|$$

$V$ is the **left Jacobian of $SO(3)$**. When $\boldsymbol{\omega} = \mathbf{0}$, $V = I$ and $T$ is a pure translation by $\mathbf{v}$. The logarithm inverts this: compute $\boldsymbol{\omega} = \log(R)^\vee$, then $\mathbf{v} = V^{-1}\mathbf{t}$, with

$$V^{-1} = I - \tfrac12[\boldsymbol{\omega}]_\times + \left(\frac{1}{\theta^2} - \frac{1+\cos\theta}{2\theta\sin\theta}\right)[\boldsymbol{\omega}]_\times^2$$

(with small-angle series near $\theta \to 0$).

#### Screw Interpretation

**Chasles' theorem**: every rigid displacement is a rotation by $\theta$ about an axis line combined with a translation $d$ along that line (a **screw motion**). The twist $\boldsymbol{\xi}$ encodes the screw axis (a Plücker line), the **pitch** $h = d/\theta$, and the magnitude. In the **Product of Exponentials (PoE)** formulation, a serial robot's forward kinematics is

$$T(\mathbf{q}) = e^{[\mathcal{S}_1]q_1}e^{[\mathcal{S}_2]q_2}\cdots e^{[\mathcal{S}_n]q_n}\,M$$

with joint screw axes $\mathcal{S}_i$ and home configuration $M$. This avoids the per-link frame bookkeeping and parameter conventions of Denavit–Hartenberg.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" width="700" height="400" font-family="sans-serif" font-size="13">
<title>Lie Group and Lie Algebra Relationship (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Manifold and Tangent Space at Identity (svg_diagram)</text>
<ellipse cx="200" cy="230" rx="150" ry="110" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="200" y="330" text-anchor="middle" fill="#1d4ed8" font-weight="bold">Group manifold G (SO(3) / SE(3))</text>
<circle cx="200" cy="230" r="5" fill="#0f172a" />
<text x="212" y="248" fill="#0f172a">I (identity)</text>
<circle cx="290" cy="180" r="5" fill="#dc2626" />
<text x="300" y="176" fill="#dc2626">T = exp(xi)</text>
<path d="M200 230 Q 250 170 290 180" stroke="#dc2626" stroke-width="2" fill="none" />
<polygon points="470,110 660,130 630,260 440,240" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="550" y="280" text-anchor="middle" fill="#15803d" font-weight="bold">Lie algebra g (tangent space at I)</text>
<circle cx="540" cy="185" r="5" fill="#0f172a" />
<text x="520" y="205" fill="#0f172a">0</text>
<circle cx="600" cy="165" r="5" fill="#dc2626" />
<text x="590" y="152" fill="#dc2626">xi (twist)</text>
<line x1="540" y1="185" x2="600" y2="165" stroke="#dc2626" stroke-width="2" />
<path d="M600 160 C 520 60, 380 90, 296 174" stroke="#334155" stroke-width="2" fill="none" stroke-dasharray="6 4" />
<text x="440" y="70" fill="#334155">exp</text>
<path d="M296 190 C 380 300, 520 300, 600 175" stroke="#334155" stroke-width="2" fill="none" stroke-dasharray="6 4" />
<text x="440" y="316" fill="#334155">log</text>

<text x="350" y="380" text-anchor="middle" font-style="italic">Schematic: exp maps tangent vectors to the manifold, log maps back (local inverse)</text>

</svg>

The diagram is schematic and not dimensionally exact.

### Relationship Between the Structures

```mermaid
flowchart LR
    RV["Rotation vector w in R^3"] -->|"hat"| so3["Lie algebra so(3)<br/>skew-symmetric 3x3"]
    so3 -->|"exp (Rodrigues)"| SO3["Lie group SO(3)"]
    SO3 -->|"log"| so3
    so3 -->|"vee"| RV
    TW["Twist xi in R^6"] -->|"hat"| se3["Lie algebra se(3)<br/>4x4 matrices"]
    se3 -->|"exp (with V matrix)"| SE3["Lie group SE(3)"]
    SE3 -->|"log"| se3
    se3 -->|"vee"| TW
    SO3 -->|"subgroup: t = 0"| SE3
    SE3 -->|"project: take R block"| SO3
    Q["Unit quaternion S^3"] -->|"double cover (2-to-1)"| SO3
    DQ["Unit dual quaternion"] -->|"double cover (2-to-1)"| SE3
```

### Composition, BCH, and Jacobians

#### Baker–Campbell–Hausdorff Formula

For Lie-algebra elements $A, B$:

$$\log(e^Ae^B) = A + B + \tfrac12[A,B] + \tfrac1{12}\big([A,[A,B]] + [B,[B,A]]\big) + \cdots$$

For $\mathfrak{so}(3)$, with rotation vectors $\boldsymbol{\omega}_1,\boldsymbol{\omega}_2$:

$$\boldsymbol{\omega}_{12} \approx \boldsymbol{\omega}_1 + \boldsymbol{\omega}_2 + \tfrac12\,\boldsymbol{\omega}_1\times\boldsymbol{\omega}_2 + \cdots$$

For a small right increment $\delta\boldsymbol{\phi}$ applied to a finite rotation $\boldsymbol{\omega}$, the first-order BCH result uses the **right Jacobian** $J_r$:

$$\log\!\big(\exp([\boldsymbol{\omega}]_\times)\exp([\delta\boldsymbol{\phi}]_\times)\big)^\vee \approx \boldsymbol{\omega} + J_r^{-1}(\boldsymbol{\omega})\,\delta\boldsymbol{\phi}$$



$$\log\!\big(\exp([\delta\boldsymbol{\phi}]_\times)\exp([\boldsymbol{\omega}]_\times)\big)^\vee \approx \boldsymbol{\omega} + J_l^{-1}(\boldsymbol{\omega})\,\delta\boldsymbol{\phi}$$

#### Left and Right Jacobians of $SO(3)$

$$J_l(\boldsymbol{\omega}) = I + \frac{1-\cos\theta}{\theta^2}[\boldsymbol{\omega}]_\times + \frac{\theta-\sin\theta}{\theta^3}[\boldsymbol{\omega}]_\times^2, \qquad J_r(\boldsymbol{\omega}) = J_l(-\boldsymbol{\omega}) = J_l(\boldsymbol{\omega})^\top$$

The left Jacobian $J_l$ equals the matrix $V$ in the $SE(3)$ exponential. Inverses exist for $\theta < 2\pi$ (small-angle series should be used near zero). Relations: $J_l(\boldsymbol{\omega}) = R\,J_r(\boldsymbol{\omega})$.

**Relation to angular velocity.** For a rotation-vector trajectory $\boldsymbol{\omega}(t)$:

$$\boldsymbol{\omega}_b = J_r(\boldsymbol{\omega})\,\dot{\boldsymbol{\omega}}, \qquad \boldsymbol{\omega}_s = J_l(\boldsymbol{\omega})\,\dot{\boldsymbol{\omega}}$$

so the time derivative of the rotation vector equals the angular velocity only near the identity or for rotation about a fixed axis.

#### Left and Right Perturbations

| Convention | Update | Perturbation frame |
| --- | --- | --- |
| **Right (body)** | $R \leftarrow R\exp([\delta\boldsymbol{\phi}]_\times)$ | Body frame |
| **Left (world)** | $R \leftarrow \exp([\delta\boldsymbol{\phi}]_\times)R$ | World frame |

They are related by $\delta\boldsymbol{\phi}_{\text{world}} = R\,\delta\boldsymbol{\phi}_{\text{body}}$. The same distinction applies to $SE(3)$ with $\delta\boldsymbol{\xi}$. Jacobians derived under one convention are incorrect under the other.

**Useful derivative facts (right perturbation):**

$$\frac{\partial (R\mathbf{p})}{\partial \delta\boldsymbol{\phi}}\bigg|_{\delta\boldsymbol{\phi}=0} = -R[\mathbf{p}]_\times, \qquad \frac{\partial (R^\top\mathbf{p})}{\partial \delta\boldsymbol{\phi}}\bigg|_{\delta\boldsymbol{\phi}=0} = [R^\top\mathbf{p}]_\times$$

### Adjoint Representation

The **adjoint** of a group element describes how a Lie-algebra element expressed in one frame appears in another, via conjugation $\operatorname{Ad}_g(X) = gXg^{-1}$.

#### $SO(3)$

$$\operatorname{Ad}_R = R \quad\text{on rotation vectors},\qquad R[\boldsymbol{\omega}]_\times R^\top = [R\boldsymbol{\omega}]_\times$$

Consequence: $R\exp([\boldsymbol{\omega}]_\times)R^\top = \exp([R\boldsymbol{\omega}]_\times)$, which converts a right perturbation to a left perturbation.

#### $SE(3)$

For twist ordering $(\mathbf{v},\boldsymbol{\omega})$:

$$\operatorname{Ad}_T = \begin{bmatrix} R & [\mathbf{t}]_\times R \\ 0 & R\end{bmatrix}$$

For ordering $(\boldsymbol{\omega},\mathbf{v})$ the diagonal blocks and the coupling block are permuted accordingly. The adjoint satisfies:

$$T\exp([\boldsymbol{\xi}]^\wedge)T^{-1} = \exp([\operatorname{Ad}_T\boldsymbol{\xi}]^\wedge)$$



$$\operatorname{Ad}_{T_1T_2} = \operatorname{Ad}_{T_1}\operatorname{Ad}_{T_2}, \qquad \operatorname{Ad}_{T}^{-1} = \operatorname{Ad}_{T^{-1}}$$

Applications: re-expressing twists and Jacobian columns between frames, converting body-frame to spatial-frame perturbations, and transforming wrenches (forces and torques) using the dual, $\operatorname{Ad}_T^\top$.

The **adjoint operator** $\operatorname{ad}_{\boldsymbol{\xi}}$ of the algebra ($\operatorname{ad}_{\boldsymbol{\xi}_1}\boldsymbol{\xi}_2 = [\boldsymbol{\xi}_1,\boldsymbol{\xi}_2]$, the Lie bracket of twists) governs the derivative of $\operatorname{Ad}$ and appears in the dynamics (for example, the Coriolis terms of rigid-body equations).

### Geodesics, Interpolation, and Distance

The **bi-invariant** metric on $SO(3)$ gives geodesics of the form $R(t) = R_0\exp(t\log(R_0^\top R_1))$, with constant angular velocity and the shortest rotation between two orientations (equivalent to quaternion SLERP). The geodesic distance is:

$$d(R_0,R_1) = \|\log(R_0^\top R_1)\| = \arccos\!\left(\frac{\operatorname{tr}(R_0^\top R_1) - 1}{2}\right) \in [0,\pi]$$

On $SE(3)$, the analogous interpolation $T(t) = T_0\exp(t\log(T_0^{-1}T_1))$ follows a constant screw (ScLERP). Note that $SE(3)$ has no bi-invariant Riemannian metric; the rotation and translation weights in any distance are a modeling choice, so a "geodesic distance" on $SE(3)$ depends on the chosen metric [Inference]. A common practical distance combines the rotation angle and translation norm with an application-specific weight.

### Practical Example: Exponential and Logarithm Maps in Python

**Example**

```python
import numpy as np


def hat3(w):
    return np.array([[0.0, -w[2], w[1]],
                     [w[2], 0.0, -w[0]],
                     [-w[1], w[0], 0.0]])


def vee3(W):
    return np.array([W[2, 1], W[0, 2], W[1, 0]])


def coeffs(theta, eps=1e-6):
    """Return (sin(t)/t, (1-cos t)/t^2, (t-sin t)/t^3) with small-angle series."""
    if theta < eps:
        t2 = theta * theta
        return 1.0 - t2 / 6.0, 0.5 - t2 / 24.0, 1.0 / 6.0 - t2 / 120.0
    return (np.sin(theta) / theta,
            (1.0 - np.cos(theta)) / theta**2,
            (theta - np.sin(theta)) / theta**3)


def exp_so3(w):
    a, b, _ = coeffs(np.linalg.norm(w))
    K = hat3(w)
    return np.eye(3) + a * K + b * (K @ K)


def left_jacobian(w):
    _, b, c = coeffs(np.linalg.norm(w))
    K = hat3(w)
    return np.eye(3) + b * K + c * (K @ K)


def log_so3(R):
    a = vee3(0.5 * (R - R.T))
    s = np.linalg.norm(a)
    theta = np.arctan2(s, 0.5 * (np.trace(R) - 1.0))
    if theta < 1e-8:
        return a
    return (theta / s) * a          # valid for theta < pi


def exp_se3(xi):
    """xi = (v, w). Returns 4x4 transform."""
    v, w = xi[:3], xi[3:]
    T = np.eye(4)
    T[:3, :3] = exp_so3(w)
    T[:3, 3] = left_jacobian(w) @ v
    return T


def log_se3(T):
    R, t = T[:3, :3], T[:3, 3]
    w = log_so3(R)
    v = np.linalg.solve(left_jacobian(w), t)
    return np.concatenate([v, w])


def adjoint_se3(T):
    """Adjoint for twist ordering (v, w)."""
    R, t = T[:3, :3], T[:3, 3]
    Ad = np.zeros((6, 6))
    Ad[:3, :3] = R
    Ad[:3, 3:] = hat3(t) @ R
    Ad[3:, 3:] = R
    return Ad


def hat6(xi):
    M = np.zeros((4, 4))
    M[:3, :3] = hat3(xi[3:])
    M[:3, 3] = xi[:3]
    return M


# 1. SO(3) round trip
w = np.array([0.3, -0.5, 0.8])
R = exp_so3(w)
print("SO(3) round trip:", np.allclose(log_so3(R), w))

# 2. Rotation vectors do not add
w1, w2 = np.array([np.pi / 2, 0, 0]), np.array([0, np.pi / 2, 0])
print("exp(w1)exp(w2) == exp(w1+w2):", np.allclose(exp_so3(w1) @ exp_so3(w2), exp_so3(w1 + w2)))

# 3. Adjoint on SO(3): R exp(w) R^T = exp(R w)
Rg = exp_so3(np.array([0.2, 0.4, -0.1]))
print("SO(3) adjoint identity:", np.allclose(Rg @ exp_so3(w) @ Rg.T, exp_so3(Rg @ w)))

# 4. SE(3) round trip
xi = np.array([0.5, -0.2, 0.1, 0.1, 0.4, -0.3])
T = exp_se3(xi)
print("SE(3) round trip:", np.allclose(log_se3(T), xi))

# 5. Translation part is V v, not v
print("t equals v:", np.allclose(T[:3, 3], xi[:3]))

# 6. SE(3) adjoint identity: T0 exp(xi) T0^-1 = exp(Ad_T0 xi)
T0 = exp_se3(np.array([1.0, 2.0, -1.0, 0.3, -0.2, 0.5]))
lhs = T0 @ exp_se3(xi) @ np.linalg.inv(T0)
rhs = exp_se3(adjoint_se3(T0) @ xi)
print("SE(3) adjoint identity:", np.allclose(lhs, rhs))

# 7. Perturbation update stays on the manifold
Rk = exp_so3(w)
for _ in range(1000):
    Rk = Rk @ exp_so3(np.array([1e-3, -2e-3, 5e-4]))
print("still orthonormal:", np.allclose(Rk.T @ Rk, np.eye(3), atol=1e-12))
```

**Output**

```text
SO(3) round trip: True
exp(w1)exp(w2) == exp(w1+w2): False
SO(3) adjoint identity: True
SE(3) round trip: True
t equals v: False
SE(3) adjoint identity: True
still orthonormal: True
```

**Notes on the example**

- The maps are teaching implementations. Production libraries (for example Sophus, Manif, GTSAM, `pytransform3d`, SciPy `Rotation`, and Pinocchio) provide vectorized, edge-case-tested equivalents; conventions (twist ordering, left/right Jacobian naming) differ between them.
- `log_so3` is valid for rotation angles below $\pi$; robust code adds the half-turn branch described above.
- The small-angle threshold `1e-6` and the final orthonormality tolerance are illustrative and should be chosen per application and precision [Inference].
- Printed booleans are deterministic for the given inputs; exact floating-point residuals vary by platform.

### Representation Comparison

| Property | Lie algebra coordinates ($\boldsymbol{\omega}$, $\boldsymbol{\xi}$) | Matrix ($R$, $T$) | Unit quaternion / dual quaternion |
| --- | --- | --- | --- |
| **Parameters** | 3 / 6 (minimal) | 9 / 16 (redundant) | 4 / 8 (redundant) |
| **Global chart** | No (singular at $\theta = \pi$ boundary) | Yes | Yes (double cover) |
| **Composition** | Convert first (BCH) | Matrix product | Quaternion product |
| **Best use** | Optimization increments, velocities, Jacobians | Kinematics, frame transforms | Storage, filtering, interpolation |
| **Constraint handling** | None needed | Re-orthonormalize | Renormalize |

No three-parameter chart can be global and singularity-free for $SO(3)$ because of its topology; the Lie-algebra chart is centered at the current estimate and stays well conditioned when increments are small.

### Robotics and Automation Applications

| Domain | Use of $SO(3)$ / $SE(3)$ Structure |
| --- | --- |
| **Manipulator kinematics and PoE** | Forward kinematics as products of $\exp$ of joint screws; the space Jacobian columns are $\operatorname{Ad}$-transformed screw axes. |
| **Manipulator Jacobian and dynamics** | Body and spatial twists; wrenches transform by $\operatorname{Ad}^\top$; Coriolis terms use $\operatorname{ad}$. |
| **Attitude estimation** | Multiplicative EKF and invariant EKF keep the state on the manifold and propagate a 3-dimensional error in $\mathfrak{so}(3)$. |
| **Visual and LiDAR SLAM** | Pose-graph and bundle-adjustment optimization with residuals $\log(T_{ij}^{-1}T_i^{-1}T_j)$ and Gauss–Newton or Levenberg–Marquardt on the manifold. |
| **Preintegration (IMU)** | On-manifold preintegrated rotation, velocity, and position increments use exponential maps and right Jacobians. |
| **Geometric control** | Attitude and pose error defined on $SO(3)$ or $SE(3)$; for example $e_R = \tfrac12(R_d^\top R - R^\top R_d)^\vee$. |
| **Trajectory generation** | Geodesic and screw interpolation between waypoints with a time-scaling profile. |
| **Calibration** | Hand-eye and extrinsic calibration solved as manifold least squares. |
| **Motion planning** | Sampling, distance metrics, and collision-free path smoothing on $SO(3)$ and $SE(3)$ configuration spaces. |
| **Learning** | Pose regression with Lie-algebra outputs, or continuous parameterizations (6D rotation) to avoid discontinuities [Inference]. |

### On-Manifold Optimization Workflow

For a cost $f(\mathcal{X})$ over states in $SO(3)$ or $SE(3)$ (or products of them):

1. Linearize about the current estimate $\bar{\mathcal{X}}$ using a tangent-space perturbation: $\mathcal{X} = \bar{\mathcal{X}}\oplus\delta$, with $\oplus$ defined as $\bar{\mathcal{X}}\exp([\delta]^\wedge)$ (right) or $\exp([\delta]^\wedge)\bar{\mathcal{X}}$ (left).
2. Compute Jacobians $\partial f/\partial\delta$ using the derivative rules and Jacobians above.
3. Solve the linear system for $\delta^\star$ (Gauss–Newton, Levenberg–Marquardt, or a filter update).
4. Retract: $\bar{\mathcal{X}} \leftarrow \bar{\mathcal{X}}\oplus\delta^\star$.
5. Repeat until convergence.

The retraction via $\exp$ keeps every iterate a valid rotation or pose, so no normalization constraint is required inside the solver. For filters, the covariance lives in the 3- or 6-dimensional tangent space, which avoids the singular covariance that arises from treating the four quaternion components as independent.

### Architectural Considerations

- **Fix and document conventions project-wide.** Specify twist ordering ($(\mathbf{v},\boldsymbol{\omega})$ vs. $(\boldsymbol{\omega},\mathbf{v})$), left vs. right perturbation, body vs. spatial twist, and active vs. passive interpretation at every interface. Mismatch is the dominant source of silent Jacobian bugs.
- **Centralize `hat`, `vee`, `exp`, `log`, `Ad`, and Jacobians** in one tested manifold library, with small-angle and near-$\pi$ branches, rather than duplicating per module.
- **Choose representations by role.** Use matrices or quaternions for stored state, Lie-algebra coordinates for increments, velocities, and optimizer variables, and convert at boundaries.
- **Test derivatives numerically.** Validate every analytic Jacobian against finite differences taken through the manifold retraction (not element-wise on matrix entries).
- **Guard the singular region.** Handle $\theta \to 0$ (series) and $\theta \to \pi$ (axis extraction, sign ambiguity) in a single place, and define behavior for logged or differenced data near the boundary.
- **Normalize after long compositions.** Re-orthonormalize $R$ (SVD projection) and reset the bottom row of $T$ periodically in long-running integrators.
- **Metric choice on $SE(3)$.** Make the rotation-versus-translation weighting explicit and documented wherever a distance or cost mixes them.
- **Safety-relevant limits.** Compute orientation and pose limits from singularity-free quantities (for example the geodesic angle to a reference), and specify behavior for invalid or non-finite transforms at ingestion.
- **Validation suite.** Include identity, small angles, $\theta$ near $\pi$, random group elements, exp/log round trips, adjoint identities, and perturbation-Jacobian finite-difference checks.

### Common Pitfalls

- Adding rotation vectors or twists to compose motions instead of using the group product or BCH.
- Using $\mathbf{v}$ instead of $V\mathbf{v}$ for the translation part of $\exp$ on $SE(3)$.
- Mixing left and right perturbation conventions between the Jacobian derivation and the update rule.
- Confusing body twists with spatial twists, or treating the spatial linear component as the velocity of the body origin.
- Using $\dot{\boldsymbol{\omega}}$ (derivative of the rotation vector) as if it were angular velocity, ignoring $J_r$ or $J_l$.
- Ignoring the $\theta = \pi$ ambiguity of $\log$, producing jumps or wrong axes in logged data.
- Forgetting small-angle series, yielding `NaN` from $0/0$ near the identity.
- Applying an $SE(3)$ adjoint with the wrong twist-ordering block layout.
- Treating $SE(3)$ as a direct product $SO(3)\times\mathbb{R}^3$ when composing, or interpolating rotation and translation with a metric that ignores frame dependence without stating the choice.
- Taking finite differences element-wise on matrix entries rather than through the retraction.
- Assuming a bi-invariant distance exists on $SE(3)$.
- Not re-orthonormalizing rotation blocks in long integration loops.

**Conclusion**

$SO(3)$ and $SE(3)$ provide the rigorous geometric setting for rotations and rigid motions: smooth manifolds with group structure, whose tangent spaces $\mathfrak{so}(3)$ and $\mathfrak{se}(3)$ supply linear coordinates for velocities and small increments. The exponential and logarithm maps, the adjoint representation, the BCH formula, and the left and right Jacobians link finite motion to infinitesimal motion and enable estimation, optimization, and control that respect the constraint set by construction. The price is convention discipline (twist ordering, perturbation side, body versus spatial frames), careful handling of singular regions of the logarithm, and awareness of the semidirect structure and metric limitations of $SE(3)$. Robust architectures centralize a tested manifold library, document conventions at every interface, store state in singularity-free forms, and confine minimal-coordinate representations to local, tangent-space computations.

**Related Topics**

- Rotation Matrices and Their Properties
- Quaternions and Dual Quaternions
- Homogeneous Transformation Matrices
- Screw Theory, Twists, and Chasles' Theorem
- Product of Exponentials Formulation
- Baker–Campbell–Hausdorff Formula and Jacobians of $SO(3)$ and $SE(3)$
- Adjoint Representation and Wrench Transformation
- Manipulator Jacobian and Spatial Velocity
- Multiplicative and Invariant Extended Kalman Filters
- Pose Graph Optimization and On-Manifold Gauss–Newton
- IMU Preintegration on Manifolds
- Geometric Control on $SO(3)$ and $SE(3)$