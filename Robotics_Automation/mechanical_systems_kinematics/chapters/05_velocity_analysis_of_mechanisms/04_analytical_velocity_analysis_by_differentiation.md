## Analytical Velocity Analysis by Differentiation

### Overview

**Analytical velocity analysis by differentiation** determines the angular and linear velocities of every link in a mechanism by directly differentiating the already-solved position-level loop-closure equation with respect to time. This approach — sometimes called the **differentiated loop equation method** — is the analytical counterpart to the graphical velocity polygon method, and is the standard technique used in computational mechanism analysis, since it converts velocity determination into a straightforward **linear** algebraic problem, in contrast to the generally nonlinear/transcendental nature of position analysis itself.

---

### General Principle

**Key Points**

- [Confirmed] Because the vector loop-closure equation $\sum \mathbf{L}_k = 0$ holds true at **every instant in time** as a mechanism moves, it can be differentiated directly with respect to time without altering its validity — the derivative of a constant (zero) is still zero, so $\frac{d}{dt}\left(\sum \mathbf{L}_k\right) = 0$ holds throughout the motion.
- [Confirmed] Because each link length $L_k$ is constant (rigid-body assumption) but each link angle $\theta_k(t)$ generally varies with time, differentiating a link vector $\mathbf{L}_k = L_ke^{i\theta_k}$ using the chain rule produces a term proportional to the corresponding angular velocity $\omega_k = \dot\theta_k$, since only the angle — not the length — depends on time.
- The resulting **velocity loop equation** is **linear** in the unknown angular velocities, even though the original position loop equation was nonlinear (transcendental) in the unknown angles — this linearity is the central practical advantage of the differentiation approach, since linear systems are solved directly (e.g., via Cramer's rule or matrix inversion) without any iterative search.

---

### Four-Bar Linkage: Derivation of the Velocity Loop Equation

Starting from the position-level vector loop equation for a four-bar linkage (ground $L_1$, crank $L_2$, coupler $L_3$, rocker $L_4$):

$$L_2e^{i\theta_2} + L_3e^{i\theta_3} - L_4e^{i\theta_4} - L_1 = 0$$

Differentiating with respect to time (recalling $\frac{d}{dt}e^{i\theta} = i\dot\theta e^{i\theta} = i\omega e^{i\theta}$, and that $L_1$, being constant in both magnitude and direction along the fixed ground link, has zero derivative):

$$iL_2\omega_2e^{i\theta_2} + iL_3\omega_3e^{i\theta_3} - iL_4\omega_4e^{i\theta_4} = 0$$

**Separating into Real and Imaginary Components**

Using Euler's formula and separating real (x) and imaginary (y) parts yields two linear scalar equations in the unknowns $\omega_3$ and $\omega_4$ (since $\omega_2$ and $\theta_2, \theta_3, \theta_4$ are all already known — $\theta_2$ is the driven input, $\omega_2 = \dot\theta_2$ is the specified input angular velocity, and $\theta_3, \theta_4$ were already found from the position-level analytical solution):

$$-L_2\omega_2\sin\theta_2 - L_3\omega_3\sin\theta_3 + L_4\omega_4\sin\theta_4 = 0$$



$$L_2\omega_2\cos\theta_2 + L_3\omega_3\cos\theta_3 - L_4\omega_4\cos\theta_4 = 0$$

**Key Points**

- [Confirmed] These two equations, rearranged into matrix form, constitute a standard **2×2 linear system**:

$$\begin{bmatrix} -L_3\sin\theta_3 & L_4\sin\theta_4 \\ L_3\cos\theta_3 & -L_4\cos\theta_4 \end{bmatrix}\begin{bmatrix}\omega_3\\ \omega_4\end{bmatrix} = \begin{bmatrix}L_2\omega_2\sin\theta_2\\ -L_2\omega_2\cos\theta_2\end{bmatrix}$$

solvable directly via matrix inversion or Cramer's rule, with no iteration required.

```mermaid
flowchart TD
    A["Position loop equation already solved: theta2, theta3, theta4 known"] --> B[Differentiate loop equation once w.r.t. time]
    B --> C["Velocity loop equation: linear in omega3, omega4"]
    C --> D[Separate into real and imaginary scalar equations]
    D --> E["2x2 linear system in omega3, omega4"]
    E --> F["Solve directly via Cramer's rule or matrix inversion"]
```

---

### Worked Example via Cramer's Rule

Writing the linear system as $\mathbf{A}\boldsymbol{\omega} = \mathbf{b}$, Cramer's rule gives each unknown as a ratio of determinants:

$$\omega_3 = \frac{\det(\mathbf{A}_3)}{\det(\mathbf{A})}, \qquad \omega_4 = \frac{\det(\mathbf{A}_4)}{\det(\mathbf{A})}$$

where $\mathbf{A}_3$ and $\mathbf{A}_4$ are the coefficient matrix $\mathbf{A}$ with its first or second column, respectively, replaced by the right-hand-side vector $\mathbf{b}$.

**Key Points**

- [Confirmed] The determinant $\det(\mathbf{A})$ vanishing indicates the system is singular — this occurs precisely at a **toggle position** (see toggle positions and limit positions), where the mechanism's force-transmission path locks and the velocity relationship between links becomes indeterminate from a purely kinematic standpoint (an infinitesimal input motion at the crank would require an undefined output response), consistent with the physical description of a toggle configuration.

---

### Extension to the Slider-Crank Mechanism

For a slider-crank mechanism (crank $L_2$ at angle $\theta_2$, connecting rod $L_3$ at angle $\theta_3$, slider position $d$, no offset):

**Position equations:**

$$L_2\cos\theta_2 + L_3\cos\theta_3 = d \qquad L_2\sin\theta_2 + L_3\sin\theta_3 = 0$$

**Differentiating with respect to time:**

$$-L_2\omega_2\sin\theta_2 - L_3\omega_3\sin\theta_3 = \dot d \qquad L_2\omega_2\cos\theta_2 + L_3\omega_3\cos\theta_3 = 0$$

**Key Points**

- [Confirmed] The second equation directly isolates $\omega_3$ without needing matrix methods, since it contains only one unknown once $\theta_2, \theta_3, \omega_2$ are known: $\omega_3 = -\dfrac{L_2\omega_2\cos\theta_2}{L_3\cos\theta_3}$.
- [Confirmed] Substituting this result into the first equation gives the slider's linear velocity $\dot d$ directly — this two-step sequential elimination (rather than a full 2×2 matrix solve) is possible here specifically because the slider-crank's position equations were also solvable by direct sequential elimination (rather than requiring Freudenstein-style simultaneous elimination), reflecting the same underlying structural simplicity noted in analytical position analysis using loop equations.

---

### General Matrix Formulation for Multi-Loop and Spatial Mechanisms

For mechanisms with multiple independent loops or spatial (3D) topology, the velocity loop equations generalize to:

$$\mathbf{J}(\mathbf{q})\,\dot{\mathbf{q}} = \mathbf{0} \quad \text{or, with a specified input,} \quad \mathbf{J}(\mathbf{q})\,\dot{\mathbf{q}} = \mathbf{c}$$

where $\mathbf{q}$ is the vector of all joint variables, $\dot{\mathbf{q}}$ their time derivatives (the unknowns), and $\mathbf{J}(\mathbf{q})$ is the **Jacobian matrix** of the loop-closure constraint function — the same Jacobian that appears in the Newton-Raphson iteration used for numerical position analysis.

**Key Points**

- [Confirmed] This is not a coincidence: the Jacobian matrix used in Newton-Raphson position solving and the coefficient matrix used in analytical velocity analysis are the **same matrix**, evaluated at the same configuration — differentiating the constraint equations for velocity analysis produces exactly the Jacobian that governs local sensitivity of the constraint to changes in the joint variables, which is precisely what Newton-Raphson also requires at each iteration.
- [Confirmed] This shared Jacobian is also the mathematical object whose singularity signals both a Newton-Raphson convergence failure (in position analysis) and a kinematic singularity/toggle position (in velocity analysis) — a unifying insight connecting position, velocity, and singularity analysis under a single matrix framework.
- [Inference] In robotic manipulator kinematics specifically, this same Jacobian concept (relating joint velocities to end-effector velocity, $\dot{\mathbf{x}} = \mathbf{J}(\boldsymbol{\theta})\dot{\boldsymbol{\theta}}$) is the direct extension of this linkage-analysis Jacobian to open serial chains, and is commonly computed via a structured column-by-column construction method (relating each joint's contribution to end-effector velocity) rather than by symbolic differentiation of a loop equation, since open chains have no loop-closure constraint to differentiate in the first place — though the underlying linear velocity-mapping concept is the same.

---

### Analytical Differentiation Method Compared to Alternatives

| Aspect | Analytical Differentiation | Velocity Polygon (Graphical) | Instantaneous Center Method |
| --- | --- | --- | --- |
| Mathematical basis | Direct time-differentiation of the position loop equation | Sequential graphical application of relative velocity equation | Kennedy's theorem and geometric instant center location |
| Result type | Linear system, solved exactly via matrix methods | Vector diagram, measured to scale | Ratio of distances on a geometric construction |
| Precision | Limited only by numerical precision | Limited by drafting/measurement accuracy | Limited by drafting/measurement accuracy |
| Singularity detection | Directly signaled by vanishing determinant of the coefficient matrix | Not directly signaled; polygon may become visually degenerate | Not directly applicable (instant centers can go to infinity, less immediately obvious as a singularity) |
| Suitability for repeated evaluation across a motion cycle | Excellent — same linear system re-solved rapidly at each configuration | Poor — full reconstruction needed each time | Poor — full reconstruction needed each time |
| Suitability for spatial/multi-loop mechanisms | Excellent — generalizes directly via the Jacobian matrix framework | Poor — 3D vector diagrams are difficult to construct/read by hand | Poor — instant center concept does not extend cleanly to 3D |

**Related Topics**

- Loop closure equations
- Analytical position analysis using loop equations
- Relative velocity method and velocity polygons
- Toggle positions and limit positions
- Newton-Raphson methods in mechanism position analysis
- Manipulator Jacobian matrices in robotics