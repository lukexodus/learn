## Complex Number and Matrix Methods in Planar Kinematics

### Overview

Planar (2D) mechanism kinematics can be formulated using two mathematically equivalent but notationally distinct algebraic frameworks: **complex number representation**, which encodes a planar vector as a single complex quantity $Le^{i\theta}$, and **matrix (homogeneous transformation) representation**, which encodes position and orientation using 2×2 rotation matrices or 3×3 homogeneous transformation matrices. Both frameworks solve identical underlying loop-closure and relative-motion relationships; the choice between them is primarily a matter of computational convenience, generalizability, and consistency with adjacent tools (e.g., robotics software that extends naturally to 3D).

---

### Complex Number Method

A planar vector of magnitude $L$ and direction $\theta$ (measured from the positive $x$-axis) is represented as a complex number:

$$\mathbf{L} = Le^{i\theta} = L\cos\theta + iL\sin\theta$$

**Key Points**

- [Confirmed] The real part corresponds to the $x$-component and the imaginary part to the $y$-component — this is a direct one-to-one correspondence with standard 2D Cartesian vector notation, not an approximation or alternative physical model.
- Rotation of a vector by an additional angle $\phi$ is achieved by simple multiplication: $Le^{i\theta} \cdot e^{i\phi} = Le^{i(\theta+\phi)}$, which is computationally simpler than the equivalent 2×2 rotation matrix multiplication, though both produce identical results.
- Differentiation of $e^{i\theta}$ with respect to time automatically produces the correctly rotated (perpendicular) velocity direction via the chain rule, since $\frac{d}{dt}e^{i\theta} = i\dot{\theta}e^{i\theta}$, and multiplication by $i$ geometrically represents a 90° counterclockwise rotation.

**Loop-Closure Equation in Complex Form**

For a four-bar linkage:

$$L_2e^{i\theta_2} + L_3e^{i\theta_3} - L_4e^{i\theta_4} - L_1 = 0$$

Separated into real and imaginary components to yield two scalar equations solvable for two unknown angles (see loop closure equations for the full derivation and Freudenstein's equation solution method).

**Velocity and Acceleration by Differentiation**

$$\dot{\mathbf{L}} = iL\omega e^{i\theta} \qquad \ddot{\mathbf{L}} = iL\alpha e^{i\theta} - L\omega^2 e^{i\theta}$$

**Key Points**

- [Confirmed] The tangential acceleration term ($iL\alpha e^{i\theta}$) and the normal/centripetal term ($-L\omega^2e^{i\theta}$) emerge automatically and separately from straightforward differentiation, without needing to separately invoke a cross-product rule as required in standard Cartesian vector mechanics.

```mermaid
flowchart TD
    A["Complex representation: L = L * e^(i*theta)"] --> B[Differentiate once]
    B --> C["Velocity: i*L*omega*e^(i*theta)"]
    A --> D[Differentiate twice]
    D --> E["Tangential: i*L*alpha*e^(i*theta)"]
    D --> F["Normal/centripetal: -L*omega^2*e^(i*theta)"]
```

---

### Matrix (Homogeneous Transformation) Method

The matrix method represents planar position and orientation using a **2×2 rotation matrix** combined with a translation vector, typically packaged into a single **3×3 homogeneous transformation matrix** for compact chaining:

$$R(\theta) = \begin{bmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{bmatrix}$$



$$T(\theta, d_x, d_y) = \begin{bmatrix} \cos\theta & -\sin\theta & d_x \\ \sin\theta & \cos\theta & d_y \\ 0 & 0 & 1 \end{bmatrix}$$

A point $\mathbf{p} = [x, y, 1]^T$ (in homogeneous coordinates, with the appended 1 enabling translation to be folded into matrix multiplication) transforms as:

$$\mathbf{p}' = T(\theta, d_x, d_y)\,\mathbf{p}$$

**Key Points**

- [Confirmed] The homogeneous coordinate convention (appending a 1 to the position vector) is specifically what allows both rotation and translation to be combined into a single matrix multiplication, rather than requiring separate rotation-then-addition steps — this is the same underlying technique used in the 4×4 homogeneous transforms of the Denavit-Hartenberg convention for 3D robotic manipulator kinematics.
- Chaining multiple links' transformations is achieved by successive matrix multiplication: $T_{0\to n} = T_{0\to1}\,T_{1\to2}\cdots T_{n-1\to n}$, directly paralleling the complex-number product rule for compounding rotations, but generalizing more naturally to sequences involving both rotation and translation at each stage.

**Velocity via Matrix Differentiation**

Differentiating the rotation matrix with respect to time introduces the **angular velocity (skew-symmetric) matrix** $S(\omega)$:

$$\dot{R}(\theta) = \omega\begin{bmatrix} -\sin\theta & -\cos\theta \\ \cos\theta & -\sin\theta \end{bmatrix} = S(\omega)R(\theta), \quad S(\omega) = \begin{bmatrix} 0 & -\omega \\ \omega & 0 \end{bmatrix}$$

**Key Points**

- [Confirmed] The skew-symmetric matrix $S(\omega)$ is the 2D planar special case of the general 3D angular velocity skew-symmetric matrix used in spatial rigid-body kinematics (where $S(\boldsymbol{\omega})$ becomes a 3×3 matrix representing the cross-product operation $\boldsymbol{\omega} \times$), making the matrix method directly extensible to 3D in a way the complex-number method is not.

```mermaid
flowchart TD
    A[Homogeneous Transformation T of theta, dx, dy] --> B[Encodes rotation R of theta]
    A --> C[Encodes translation dx, dy]
    B --> D[Chain via matrix multiplication across links]
    C --> D
    D --> E["Differentiate: introduces skew-symmetric angular velocity matrix S(omega)"]
```

---

### Side-by-Side Comparison

| Aspect | Complex Number Method | Matrix Method |
| --- | --- | --- |
| Dimensionality | Restricted to 2D (planar) only | Extends naturally to 3D (as 4×4 homogeneous transforms) |
| Notation compactness for rotation | Very compact — multiplication by $e^{i\phi}$ | Requires 2×2 (or larger) matrix multiplication |
| Combined rotation + translation | Handled by direct vector/complex addition | Handled naturally within a single homogeneous matrix multiplication |
| Differentiation for velocity/acceleration | Direct chain-rule differentiation of $e^{i\theta}$ | Requires the skew-symmetric angular velocity matrix formalism |
| Standard use case | Classical planar linkage analysis (four-bar, slider-crank) via Freudenstein-style methods | Serial robotic manipulator kinematics (D-H convention), general spatial mechanism software |
| Extension to serial chains with many links | Workable but notation grows less elegant with chain length | Naturally scalable — chained matrix multiplication handles any number of links uniformly |
| Relationship to spatial (3D) methods | No direct generalization (complex numbers are inherently 2D) | Direct generalization — the 2D matrix method is the dimensional reduction of the general spatial homogeneous transform approach |

---

### Worked Example: Four-Bar Position Solution, Both Methods

**Complex number formulation:**

$$L_2e^{i\theta_2} + L_3e^{i\theta_3} - L_4e^{i\theta_4} - L_1 = 0$$

solved via Freudenstein's equation and tangent half-angle substitution (see loop closure equations for the full derivation).

**Matrix formulation (equivalent loop-closure condition):**

Expressing the same loop as a chain of 2×2 rotations applied to unit link-length vectors, scaled by each link's length, and requiring the vector sum to close:

$$L_2\begin{bmatrix}\cos\theta_2\\ \sin\theta_2\end{bmatrix} + L_3\begin{bmatrix}\cos\theta_3\\ \sin\theta_3\end{bmatrix} - L_4\begin{bmatrix}\cos\theta_4\\ \sin\theta_4\end{bmatrix} - \begin{bmatrix}L_1\\ 0\end{bmatrix} = \begin{bmatrix}0\\0\end{bmatrix}$$

**Key Points**

- [Confirmed] This matrix-based scalar-component form is algebraically **identical** to separating the complex-number loop equation into real and imaginary parts — both produce the exact same pair of scalar trigonometric equations, confirming the two methods are equivalent representations of the same geometric constraint rather than competing physical models.

---

### Extension to Robotic Manipulator Kinematics

While classical planar linkage analysis has historically favored complex-number methods, the **matrix method is the standard approach in robotics** because serial manipulator kinematics require chaining many links, often in 3D, using the **Denavit-Hartenberg (D-H) convention**:

$$^{i-1}T_i = \text{Rot}_z(\theta_i)\,\text{Trans}_z(d_i)\,\text{Trans}_x(a_i)\,\text{Rot}_x(\alpha_i)$$



$$^{0}T_n = \,^{0}T_1\,^{1}T_2\cdots\,^{n-1}T_n$$

**Key Points**

- [Confirmed] This 4×4 homogeneous transform chain is the direct 3D generalization of the 3×3 planar homogeneous transform introduced above — the underlying mathematical structure (rotation matrix + translation vector packaged for chained multiplication) is unchanged, only the dimensionality increases.
- [Inference] Because most modern mechanism and robotics software is built around general spatial (3D) kinematic solvers, the matrix method has become the more common computational backbone in commercial CAD and robotics simulation tools, even for planar problems, whereas complex-number methods remain more prevalent in textbook derivations and hand-calculation teaching contexts for classical linkages — though specific tool architecture varies by vendor.

**Related Topics**

- Loop closure equations
- Vector representation of link position
- Denavit-Hartenberg convention and homogeneous transformations
- Freudenstein's equation and four-bar linkage synthesis
- Angular velocity and the skew-symmetric matrix formalism
- Graphical versus analytical analysis methods