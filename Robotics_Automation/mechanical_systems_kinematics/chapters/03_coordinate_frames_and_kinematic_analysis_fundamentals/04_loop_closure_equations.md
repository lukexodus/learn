## Loop Closure Equations

### Overview

A **loop closure equation** is a vector (or scalar) equation that enforces the geometric constraint that a closed kinematic chain must, by definition, return to its starting point when traversed around any complete loop. Loop closure equations are the primary analytical tool for **position analysis** of closed-loop mechanisms — they convert the geometric requirement "this chain forms a closed loop" into explicit algebraic equations relating the link lengths and joint variables, which can then be solved (and subsequently differentiated) to obtain the full position, velocity, and acceleration behavior of every link.

---

### The Fundamental Principle

For any closed loop of link vectors $\mathbf{L}_1, \mathbf{L}_2, \ldots, \mathbf{L}_n$ traversed consistently around the loop, the vectors must sum to zero, since starting and ending at the same point means the net displacement around the loop is zero:

$$\sum_{k=1}^{n} \mathbf{L}_k = 0$$

**Key Points**

- [Confirmed] This is a direct consequence of the loop being **closed** — it is precisely the mathematical condition that distinguishes closed kinematic chains from open chains, where no such summation constraint exists.
- [Confirmed] Each link vector in the sum is typically expressed in complex-exponential form ($L_k e^{i\theta_k}$, for planar problems) or as a homogeneous transformation (for spatial problems), with link lengths $L_k$ fixed by design and joint angles $\theta_k$ as the unknowns to be solved.
- The number of independent loop-closure equations needed equals the number of independent closed loops in the mechanism, given by $j - n + 1$ (for $j$ joints and $n$ links) — a single-loop mechanism like the four-bar linkage requires exactly one vector loop equation.

---

### Deriving the Four-Bar Linkage Loop Equation

Consider the standard four-bar linkage: ground link $L_1$ (fixed, along the reference $x$-axis by convention), crank $L_2$ (input, angle $\theta_2$), coupler $L_3$ (angle $\theta_3$), and rocker $L_4$ (output, angle $\theta_4$).

Traversing the loop from the ground pivot $O_2$, along the crank to $A$, along the coupler to $B$, along the rocker back to $O_4$, and finally along the ground link back to $O_2$, the vectors must sum to zero:

$$\mathbf{L}_2 + \mathbf{L}_3 - \mathbf{L}_4 - \mathbf{L}_1 = 0$$

In complex-exponential form:

$$L_2e^{i\theta_2} + L_3e^{i\theta_3} - L_4e^{i\theta_4} - L_1 = 0$$

**Separating into Real and Imaginary Parts**

Using Euler's formula, this single complex vector equation splits into two independent scalar equations:

$$L_2\cos\theta_2 + L_3\cos\theta_3 - L_4\cos\theta_4 - L_1 = 0 \quad \text{(real/x-component)}$$



$$L_2\sin\theta_2 + L_3\sin\theta_3 - L_4\sin\theta_4 = 0 \quad \text{(imaginary/y-component)}$$

**Key Points**

- [Confirmed] Two scalar equations from one planar vector loop equation is exactly sufficient to solve for **two unknowns** — this is why a single-DOF, single-loop planar mechanism (like the four-bar, with $M=1$) has precisely two unknown angles ($\theta_3, \theta_4$) once the single input angle $\theta_2$ is specified.

```mermaid
flowchart TD
    A["Vector Loop: L2*e^(i*theta2) + L3*e^(i*theta3) - L4*e^(i*theta4) - L1 = 0"] --> B[Separate Real Part]
    A --> C[Separate Imaginary Part]
    B --> D["Scalar Equation 1: cosine terms"]
    C --> E["Scalar Equation 2: sine terms"]
    D --> F[Solve simultaneously for theta3, theta4]
    E --> F
```

---

### Solving the Loop Equations: The Freudenstein Method

Directly solving the two simultaneous transcendental equations above for $\theta_3$ and $\theta_4$ is algebraically involved. The standard analytical technique, developed by **Ferdinand Freudenstein**, eliminates $\theta_3$ first to obtain a single equation in $\theta_4$ alone (or vice versa), using the tangent half-angle substitution.

**Freudenstein's Equation (eliminating $\theta_3$):**

$$K_1\cos\theta_4 - K_2\cos\theta_2 + K_3 = \cos(\theta_2 - \theta_4)$$

where $K_1, K_2, K_3$ are constants formed from the link length ratios:

$$K_1 = \frac{L_1}{L_2}, \quad K_2 = \frac{L_1}{L_4}, \quad K_3 = \frac{L_2^2 - L_3^2 + L_4^2 + L_1^2}{2L_2L_4}$$

Applying the **tangent half-angle substitution** $t = \tan(\theta_4/2)$ converts this into a standard quadratic in $t$, solvable via the quadratic formula — yielding up to two real solutions for $\theta_4$ for a given $\theta_2$, corresponding to the two possible **assembly configurations** (branches) of the linkage (commonly called the "open" and "crossed" configurations of the coupler).

**Key Points**

- [Confirmed] The existence of two mathematically valid solutions for a given input angle reflects a genuine physical property of closed-loop linkages: a four-bar linkage generally has two distinct ways it can be physically assembled for the same set of link lengths and the same crank angle, and the loop equation's quadratic nature captures this directly.
- [Confirmed] Freudenstein's equation and its associated $K$ constants are also the standard starting point for **linkage synthesis** (the inverse problem: given desired input-output angle relationships, solve for the link length ratios $K_1, K_2, K_3$ that produce them), rather than only being used for position analysis of an already-dimensioned linkage.

---

### Differentiating the Loop Equation: Velocity and Acceleration Analysis

Because the loop-closure equation holds at every instant in time, it can be **differentiated directly** with respect to time to obtain velocity and acceleration relationships — this is a key advantage of the loop-equation approach, since it produces velocity/acceleration equations automatically consistent with the position solution.

**First derivative (velocity loop equation):**

$$iL_2\omega_2e^{i\theta_2} + iL_3\omega_3e^{i\theta_3} - iL_4\omega_4e^{i\theta_4} = 0$$

(the ground link term vanishes since $L_1$ is constant with fixed direction, contributing zero derivative).

**Second derivative (acceleration loop equation):**

$$\left(iL_2\alpha_2 - L_2\omega_2^2\right)e^{i\theta_2} + \left(iL_3\alpha_3 - L_3\omega_3^2\right)e^{i\theta_3} - \left(iL_4\alpha_4 - L_4\omega_4^2\right)e^{i\theta_4} = 0$$

**Key Points**

- [Confirmed] Since $\theta_2$, $\omega_2 = \dot{\theta}_2$, and $\alpha_2 = \dot{\omega}_2$ are known (the crank is the driven input), and $\theta_3, \theta_4$ are already found from the position-level loop equation, the velocity loop equation is linear in the two remaining unknowns ($\omega_3, \omega_4$) and the acceleration loop equation is linear in ($\alpha_3, \alpha_4$) — both are solved directly via linear algebra (e.g., Cramer's rule) once split into real/imaginary components, without needing further iterative or quadratic solving.
- This differentiate-the-constraint approach generalizes directly to any closed-loop mechanism: position analysis is generally the algebraically hardest step (often transcendental/nonlinear), while velocity and acceleration analysis, obtained by differentiating the already-solved position equation, reduce to linear systems.

---

### Loop Equations for the Slider-Crank Mechanism

For a slider-crank mechanism (crank $L_2$ at angle $\theta_2$, connecting rod $L_3$ at angle $\theta_3$, slider position $d$ along a fixed axis, with possible offset $e$ perpendicular to the slider axis):

$$L_2e^{i\theta_2} + L_3e^{i\theta_3} = d + ie$$

Separating real and imaginary parts:

$$L_2\cos\theta_2 + L_3\cos\theta_3 = d$$



$$L_2\sin\theta_2 + L_3\sin\theta_3 = e$$

**Key Points**

- [Confirmed] Here, the unknowns are $\theta_3$ (connecting rod angle) and $d$ (slider position) — a structurally different unknown pairing than the four-bar case (two unknown *angles*), reflecting that the slider-crank loop equation mixes a rotational unknown with a translational unknown, since the mechanism includes a prismatic (sliding) joint rather than four revolute joints.
- The special case $e = 0$ (no offset, the most common slider-crank configuration such as in a piston engine) directly reduces the second equation to $L_2\sin\theta_2 + L_3\sin\theta_3 = 0$, giving the familiar direct relationship $\sin\theta_3 = -\dfrac{L_2}{L_3}\sin\theta_2$.

---

### Numerical vs. Analytical Solution of Loop Equations

| Approach | Method | Advantages | Limitations |
| --- | --- | --- | --- |
| Analytical (closed-form) | Freudenstein's equation, tangent half-angle substitution | Exact solution; reveals both assembly branches explicitly; fast to evaluate repeatedly | Becomes algebraically intractable for mechanisms with more than one independent loop |
| Numerical (iterative) | Newton-Raphson applied directly to the loop-closure equations | Generalizes readily to multi-loop and spatial mechanisms of arbitrary complexity | Requires a good initial guess; may converge to the "wrong" assembly branch if not carefully initialized; no closed-form insight into solution structure |

**Key Points**

- [Inference] Modern mechanism-analysis and CAD/simulation software typically defaults to numerical (Newton-Raphson or similar) solution of loop-closure equations for general multi-loop and spatial mechanisms, reserving closed-form methods like Freudenstein's equation primarily for single-loop planar teaching examples and initial synthesis work, though the specific solver architecture varies by software package.

**Related Topics**

- Vector representation of link position
- Kinematic chains and closed versus open loops
- Freudenstein's equation and four-bar linkage synthesis
- Velocity and acceleration analysis via the relative velocity method
- Grübler and Kutzbach mobility criteria
- Newton-Raphson methods in mechanism position analysis