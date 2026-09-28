## Analytical Position Analysis Using Loop Equations

### Overview

**Analytical position analysis** is the process of solving a mechanism's vector loop-closure equations algebraically or numerically to obtain exact joint positions and link angles at a specified input value, without relying on scaled drawing. This is the computational backbone of modern mechanism analysis: once formulated, the resulting equations can be evaluated rapidly across an entire motion cycle, differentiated directly to obtain velocity and acceleration (see loop closure equations), and embedded into optimization routines for mechanism synthesis.

---

### General Procedure

**Key Points**

- [Confirmed] Analytical position analysis always begins from the same starting point as the graphical method: the vector loop-closure equation, $\sum \mathbf{L}_k = 0$, expressing that the link vectors around each independent closed loop must sum to zero.
- The number of scalar equations obtained equals twice the number of independent vector loops (for planar mechanisms, since each planar vector equation splits into two scalar components), and this must match the number of unknown position variables for the system to be exactly solvable.
- Position analysis is generally the algebraically hardest step in a full kinematic analysis (frequently transcendental/nonlinear in the unknown angles), whereas the subsequent velocity and acceleration analyses reduce to linear systems once the position solution is known (see loop closure equations for the differentiation procedure).

---

### The Four-Bar Linkage: Freudenstein's Analytical Solution

For a four-bar linkage with ground link $L_1$, crank $L_2$ (input, angle $\theta_2$), coupler $L_3$, and rocker $L_4$ (output, angle $\theta_4$), the vector loop equation is:

$$L_2e^{i\theta_2} + L_3e^{i\theta_3} - L_4e^{i\theta_4} - L_1 = 0$$

Separated into scalar components:

$$L_2\cos\theta_2 + L_3\cos\theta_3 - L_4\cos\theta_4 - L_1 = 0$$



$$L_2\sin\theta_2 + L_3\sin\theta_3 - L_4\sin\theta_4 = 0$$

**Eliminating $\theta_3$: Freudenstein's Equation**

Rearranging both equations to isolate the $\theta_3$ terms, squaring, and adding to eliminate $\theta_3$ via the identity $\sin^2\theta_3 + \cos^2\theta_3 = 1$ yields **Freudenstein's equation**, a single equation relating only $\theta_2$ and $\theta_4$:

$$K_1\cos\theta_4 - K_2\cos\theta_2 + K_3 = \cos(\theta_2 - \theta_4)$$

with the Freudenstein constants:

$$K_1 = \frac{L_1}{L_2}, \qquad K_2 = \frac{L_1}{L_4}, \qquad K_3 = \frac{L_2^2 - L_3^2 + L_4^2 + L_1^2}{2L_2L_4}$$

**Solving via the Tangent Half-Angle Substitution**

Substituting $t = \tan(\theta_4/2)$ (so that $\cos\theta_4 = \frac{1-t^2}{1+t^2}$ and $\sin\theta_4 = \frac{2t}{1+t^2}$) converts Freudenstein's equation into a standard **quadratic in $t$**:

$$At^2 + Bt + C = 0$$

where the coefficients $A$, $B$, $C$ are functions of $\theta_2$ and the constants $K_1, K_2, K_3$. Solving via the quadratic formula:

$$t = \frac{-B \pm \sqrt{B^2 - 4AC}}{2A}$$

then recovering $\theta_4 = 2\tan^{-1}(t)$.

**Key Points**

- [Confirmed] The $\pm$ in the quadratic formula produces **two solutions** for $\theta_4$ at a given $\theta_2$, corresponding directly to the two physical assembly branches (open/crossed configurations) also seen in the graphical arc-intersection method — this is a genuine property of the closed-loop geometry, not a solution artifact.
- [Confirmed] Once $\theta_4$ is known, $\theta_3$ is recovered directly by back-substitution into either original scalar loop equation (a simple algebraic solve, since it is now the only remaining unknown).
- [Confirmed] The discriminant $B^2 - 4AC$ becoming exactly zero identifies a **toggle position** — the limiting configuration where the two assembly branches coincide, corresponding to the extreme (dead-center) positions of a rocker's oscillation.

```mermaid
flowchart TD
    A["Vector loop equation: L2e^(i*theta2) + L3e^(i*theta3) - L4e^(i*theta4) - L1 = 0"] --> B[Separate into real and imaginary scalar equations]
    B --> C[Eliminate theta3 algebraically]
    C --> D["Freudenstein's equation in theta2 and theta4"]
    D --> E["Tangent half-angle substitution: t = tan(theta4/2)"]
    E --> F["Quadratic equation in t"]
    F --> G["Two roots -> two assembly branches"]
    G --> H["Back-substitute to find theta3"]
```

---

### Analytical Position Analysis of the Slider-Crank Mechanism

For a slider-crank with crank $L_2$ (angle $\theta_2$), connecting rod $L_3$ (angle $\theta_3$), and slider position $d$ along the fixed axis (no offset, $e=0$):

$$L_2\cos\theta_2 + L_3\cos\theta_3 = d$$



$$L_2\sin\theta_2 + L_3\sin\theta_3 = 0$$

**Key Points**

- [Confirmed] Unlike the four-bar case, this system admits a **direct closed-form solution** without needing Freudenstein-style elimination, because the second equation isolates $\theta_3$ immediately: $\sin\theta_3 = -\dfrac{L_2}{L_3}\sin\theta_2$, giving $\theta_3 = \sin^{-1}\left(-\dfrac{L_2}{L_3}\sin\theta_2\right)$ directly.
- Substituting this result into the first equation gives the slider position directly as an explicit function of $\theta_2$:

$$d(\theta_2) = L_2\cos\theta_2 + L_3\cos\left(\sin^{-1}\left(-\frac{L_2}{L_3}\sin\theta_2\right)\right) = L_2\cos\theta_2 + \sqrt{L_3^2 - L_2^2\sin^2\theta_2}$$

- [Confirmed] This explicit, non-iterative closed-form result is why the slider-crank position problem is often introduced before the four-bar linkage in mechanism-analysis coursework — it demonstrates the loop-equation method without requiring the more involved Freudenstein elimination and tangent half-angle procedure.

---

### Numerical (Newton-Raphson) Position Analysis

For mechanisms where closed-form elimination is impractical (multi-loop mechanisms, spatial mechanisms, or mechanisms with more complex joint arrangements), the loop-closure equations are solved **numerically** using iterative root-finding, most commonly the **Newton-Raphson method**.

**General Formulation**

Writing the loop-closure equations as a vector function $\mathbf{f}(\mathbf{q}) = 0$, where $\mathbf{q}$ is the vector of unknown position variables, Newton-Raphson iterates:

$$\mathbf{q}_{k+1} = \mathbf{q}_k - \mathbf{J}^{-1}(\mathbf{q}_k)\,\mathbf{f}(\mathbf{q}_k)$$

where $\mathbf{J}(\mathbf{q})$ is the Jacobian matrix of partial derivatives $\partial f_i/\partial q_j$, evaluated at the current estimate $\mathbf{q}_k$.

**Key Points**

- [Confirmed] Newton-Raphson requires an initial guess $\mathbf{q}_0$ sufficiently close to the true solution to converge reliably; a poor initial guess can cause convergence to the wrong assembly branch or to fail to converge at all — this is a direct numerical analog of the graphical method's need to select the correct arc-intersection branch by continuity.
- [Confirmed] For a sequence of closely-spaced input angles being analyzed across a full motion cycle, a standard and effective practice is to use the **previous step's converged solution as the initial guess** for the next step, which both improves convergence speed and naturally enforces continuity onto the correct assembly branch throughout the motion cycle.
- [Inference] Multi-loop and spatial mechanisms are generally analyzed via Newton-Raphson or similar numerical methods in practice, since closed-form elimination analogous to Freudenstein's equation becomes algebraically intractable as loop count and spatial complexity increase, though the specific numerical solver architecture (Newton-Raphson, Broyden's method, homotopy continuation, etc.) varies by software implementation.

```mermaid
flowchart TD
    A[Formulate loop-closure equations as f(q) = 0] --> B[Choose initial guess q0]
    B --> C[Compute Jacobian J of f with respect to q]
    C --> D["Update: q_next = q - J_inverse * f(q)"]
    D --> E{Converged within tolerance?}
    E -->|No| C
    E -->|Yes| F[Position solution obtained]
    F --> G[Use as initial guess for next input angle step]
```

---

### Closed-Form vs. Numerical Analytical Methods

| Aspect | Closed-Form (Freudenstein-type) | Numerical (Newton-Raphson-type) |
| --- | --- | --- |
| Applicability | Single-loop planar mechanisms with tractable elimination (four-bar, slider-crank) | General — multi-loop, spatial, or complex joint arrangements |
| Solution branches | Both branches obtained explicitly and simultaneously (quadratic roots) | Only the branch nearest the initial guess is found per solve |
| Speed | Very fast — direct algebraic evaluation | Fast per iteration, but requires multiple iterations to converge |
| Robustness | No convergence concerns — always yields both exact roots | Convergence not guaranteed; sensitive to initial guess quality |
| Insight into mechanism behavior | High — reveals toggle positions directly via the discriminant | Lower direct insight; toggle positions must be detected separately (e.g., via Jacobian singularity) |
| Typical use case | Textbook analysis, initial synthesis, single-loop mechanism design | General-purpose mechanism/CAD simulation software, multi-loop and spatial systems |

**Key Points**

- [Confirmed] A Newton-Raphson solver's Jacobian $\mathbf{J}(\mathbf{q})$ becoming singular (non-invertible) at a given configuration corresponds directly to a toggle/dead-center position — the numerical analog of the closed-form method's discriminant vanishing — since both signal the same underlying geometric condition (the mechanism instantaneously losing its ability to be driven further in the current direction).

**Related Topics**

- Loop closure equations
- Graphical position layout of linkages
- Freudenstein's equation and four-bar linkage synthesis
- Graphical versus analytical analysis methods
- Toggle positions and dead-center configurations
- Complex number and matrix methods in planar kinematics