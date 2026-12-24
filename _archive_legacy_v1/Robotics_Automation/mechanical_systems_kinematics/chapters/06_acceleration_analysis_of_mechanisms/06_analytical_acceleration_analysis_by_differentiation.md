## Analytical Acceleration Analysis by Differentiation


### Conceptual Foundation

Analytical acceleration analysis determines link accelerations by differentiating closed-form position equations with respect to time, rather than constructing scaled vector diagrams. Where graphical methods (acceleration polygons, Klein's construction) solve the relative-acceleration vector equation geometrically at a single configuration, the analytical approach expresses the mechanism's position as an explicit or implicit function of a single input variable (typically the crank angle $\theta$), then applies successive time differentiation to obtain velocity and acceleration expressions valid for any configuration.

This method is the basis of computational kinematic analysis and is required whenever:

- Accelerations must be evaluated at many configurations (e.g., over a full crank rotation) — impractical to redraw graphically at each step.
- High numerical precision is required, exceeding manual drafting accuracy.
- The mechanism is to be simulated, optimized, or embedded in a control/dynamics model.

### General Approach: Vector Loop Method

The standard analytical technique represents each link as a position vector and writes a closed vector loop equation for the mechanism, then differentiates it twice.

**Step 1 — Vector loop equation.** For a mechanism with links represented as complex-number or vector quantities, the loop-closure condition is written as a sum equal to zero (or equal to a fixed vector for open point-tracking):

$$\sum_i \vec{r}_i = \vec{r}_1 + \vec{r}_2 + \cdots + \vec{r}_n = 0$$

Each link vector is commonly expressed in complex exponential form:

$$\vec{r}_i = r_i e^{j\theta_i}$$

where $r_i$ is the constant link length and $\theta_i$ is the (possibly time-varying) orientation angle of that link.

**Step 2 — First differentiation (velocity level).**

$$\frac{d}{dt}\left(\sum_i r_i e^{j\theta_i}\right) = \sum_i r_i \dot{\theta}_i \, j e^{j\theta_i} = 0$$

This produces the velocity-loop equation, linear in the unknown angular velocities $\dot\theta_i$. Separating into real and imaginary parts gives two scalar equations, solvable for up to two unknowns (consistent with one-DOF planar mechanisms having one input and typically two unknowns per loop, e.g., $\dot\theta_3$ and $\dot\theta_4$ in a four-bar).

**Step 3 — Second differentiation (acceleration level).**

$$\frac{d^2}{dt^2}\left(\sum_i r_i e^{j\theta_i}\right) = \sum_i r_i\left(j\ddot{\theta}_i - \dot{\theta}_i^2\right) e^{j\theta_i} = 0$$

Expanding the differentiation carefully (product rule applied to $\dot\theta_i \, j e^{j\theta_i}$):

$$\frac{d}{dt}\left(j\dot\theta_i e^{j\theta_i}\right) = j\ddot\theta_i e^{j\theta_i} + j\dot\theta_i \left(j\dot\theta_i e^{j\theta_i}\right) = \left(j\ddot\theta_i - \dot\theta_i^2\right)e^{j\theta_i}$$

This produces the acceleration-loop equation, linear in the unknown angular accelerations $\ddot\theta_i$ (the $\dot\theta_i^2$ terms are already known from the velocity-level solution, so they act as known forcing terms, not additional unknowns). Separating real and imaginary parts again yields two scalar equations, solved simultaneously for the unknown angular accelerations.

### Worked Example: Four-Bar Linkage

**Configuration:** Fixed link $O_2O_4 = d$ (link 1), crank $O_2A = a$ (link 2, input, angle $\theta_2$), coupler $AB = b$ (link 3, angle $\theta_3$), rocker $O_4B = c$ (link 4, angle $\theta_4$).

**Loop-closure equation** (vectors summing around the closed loop):

$$a e^{j\theta_2} + b e^{j\theta_3} = d + c e^{j\theta_4}$$

**Velocity level** (differentiate once, $\dot\theta_2 = \omega_2$ known and typically constant, so $\ddot\theta_2 = 0$ for this example):

$$a\omega_2 \, j e^{j\theta_2} + b\dot\theta_3 \, j e^{j\theta_3} = c\dot\theta_4 \, j e^{j\theta_4}$$

Separating into real ($\cos$) and imaginary ($\sin$) parts gives two linear equations in the two unknowns $\dot\theta_3$ and $\dot\theta_4$, solvable by standard linear algebra (e.g., Cramer's rule):

$$-a\omega_2 \sin\theta_2 - b\dot\theta_3\sin\theta_3 = -c\dot\theta_4\sin\theta_4$$



$$a\omega_2\cos\theta_2 + b\dot\theta_3\cos\theta_3 = c\dot\theta_4\cos\theta_4$$

**Acceleration level** (differentiate again, with $\ddot\theta_2 = 0$):

$$a\omega_2^2\, e^{j\theta_2} \cdot(-1) + b\left(j\ddot\theta_3 - \dot\theta_3^2\right)e^{j\theta_3} = c\left(j\ddot\theta_4 - \dot\theta_4^2\right)e^{j\theta_4}$$

**[Inference]** The sign convention above follows from $\frac{d}{dt}(j\omega e^{j\theta}) = (j\alpha - \omega^2)e^{j\theta}$; some textbooks present this with the centripetal term written as $-\omega^2$ explicitly separated from the tangential $j\alpha$ term for clarity, which is algebraically equivalent.

Expanding real and imaginary components:

$$-a\omega_2^2\cos\theta_2 - b\ddot\theta_3 \sin\theta_3 - b\dot\theta_3^2\cos\theta_3 = -c\ddot\theta_4\sin\theta_4 - c\dot\theta_4^2\cos\theta_4$$



$$-a\omega_2^2\sin\theta_2 + b\ddot\theta_3\cos\theta_3 - b\dot\theta_3^2\sin\theta_3 = c\ddot\theta_4\cos\theta_4 - c\dot\theta_4^2\sin\theta_4$$

This is a linear system in $\ddot\theta_3$ and $\ddot\theta_4$ (all $\dot\theta_3$, $\dot\theta_4$ terms are already known numerically from the velocity-level solution at this configuration), solvable in matrix form:

$$\begin{bmatrix} -b\sin\theta_3 & c\sin\theta_4 \\ b\cos\theta_3 & -c\cos\theta_4 \end{bmatrix} \begin{bmatrix} \ddot\theta_3 \\ \ddot\theta_4 \end{bmatrix} = \begin{bmatrix} a\omega_2^2\cos\theta_2 + b\dot\theta_3^2\cos\theta_3 - c\dot\theta_4^2\cos\theta_4 \\ a\omega_2^2\sin\theta_2 + b\dot\theta_3^2\sin\theta_3 - c\dot\theta_4^2\sin\theta_4 \end{bmatrix}$$

Once $\ddot\theta_3$ and $\ddot\theta_4$ are obtained, the acceleration of any point on the coupler or rocker follows by substitution back into the differentiated position vector for that point.

### Worked Example: Slider-Crank Mechanism (Closed-Form Differentiation)

**Position:**

$$x_B(\theta) = r\cos\theta + \sqrt{l^2 - r^2\sin^2\theta}$$

**Velocity** (chain rule, $\dot\theta = \omega$ constant):

$$v_B = \dot{x}_B = -r\omega\sin\theta - \frac{r^2\omega\sin\theta\cos\theta}{\sqrt{l^2 - r^2\sin^2\theta}}$$

**Acceleration** (differentiate $v_B$ again with respect to time, applying the quotient and chain rules):

$$a_B = \ddot{x}_B = -r\omega^2\cos\theta - r\omega^2\left[\frac{\cos(2\theta)}{\sqrt{1-\lambda^2\sin^2\theta}} + \frac{\lambda\sin^4\theta}{\left(1-\lambda^2\sin^2\theta\right)^{3/2}}\right]$$

where $\lambda = r/l$ is the crank-to-rod ratio. **[Inference]** Different textbooks present this expression in slightly varying algebraic groupings depending on how the quotient rule expansion is arranged; all forms are equivalent once fully simplified, but intermediate-step presentations differ.

**Common approximation** (small $\lambda$, first-order truncation, widely used in engine design):

$$a_B \approx -r\omega^2\left(\cos\theta + \lambda\cos 2\theta\right)$$

This approximate form is standard in reciprocating engine balancing analysis because it isolates the primary ($\cos\theta$) and secondary ($\cos 2\theta$) harmonic components of piston acceleration, which directly drive primary and secondary inertia force balancing calculations.

### Matrix / Jacobian Formulation for General Mechanisms

For mechanisms with more than one loop or many bodies, the differentiation approach generalizes into a Jacobian-based formulation. Writing the full set of loop-closure constraints as $\vec{\Phi}(\vec{q}) = 0$, where $\vec{q}$ is the vector of all generalized coordinates:

**Velocity level:**

$$\Phi_q \dot{\vec{q}} = 0 \quad \Rightarrow \quad \dot{\vec{q}} = -\Phi_q^{-1}\Phi_t$$

**Acceleration level:**

$$\Phi_q \ddot{\vec{q}} = -\dot{\Phi}_q\dot{\vec{q}} \quad \Rightarrow \quad \ddot{\vec{q}} = \Phi_q^{-1}\left(-\dot{\Phi}_q\dot{\vec{q}}\right)$$

where $\Phi_q$ is the constraint Jacobian (partial derivatives of the constraint equations with respect to each coordinate). **[Inference]** This formulation is the standard basis for numerical multibody dynamics solvers, since it generalizes cleanly beyond single-loop mechanisms and lends itself directly to matrix computation.

### Comparison with Graphical Methods

| Aspect | Analytical Differentiation | Graphical (Polygon/Klein) |
| --- | --- | --- |
| Precision | Limited only by numerical solver precision | Limited by drafting/measurement accuracy |
| Repeated configurations | Efficient — re-evaluate closed-form expressions | Requires redrawing at each configuration |
| Insight into instantaneous geometry | Less immediate/visual | Direct visual/geometric intuition |
| Complexity for multi-loop mechanisms | Systematic (Jacobian generalizes) | Becomes cumbersome for many loops |
| Tooling | Suited to computer implementation (symbolic or numeric) | Manual, hand-drafted |
| Behavior across full cycle | Naturally produces continuous functions of $\theta$ | Point-by-point only |

### Procedure Summary

```mermaid
flowchart TD
    A[Write position loop-closure equation in terms of input angle theta] --> B[Differentiate once w.r.t. time: velocity-loop equation]
    B --> C[Separate real and imaginary or x/y components]
    C --> D[Solve linear system for unknown angular velocities]
    D --> E[Differentiate again w.r.t. time: acceleration-loop equation]
    E --> F[Substitute known velocity-level results as forcing terms]
    F --> G[Separate real and imaginary or x/y components again]
    G --> H[Solve linear system for unknown angular accelerations]
    H --> I[Substitute into point-position vectors to get linear point accelerations]
```

### Common Pitfalls

- **Forgetting the $-\dot\theta^2$ centripetal term during the second differentiation:** a common algebra error is differentiating $j\dot\theta e^{j\theta}$ as if $\dot\theta$ were constant, dropping the product-rule contribution that generates the $-\dot\theta^2 e^{j\theta}$ term.
- **Treating $\ddot\theta_2$ as always zero without checking the problem statement:** many worked examples assume constant crank speed for simplicity, but real driving mechanisms (e.g., a motor with torque ripple) may impose nonzero $\ddot\theta_2$, which must then be retained as a known input term rather than dropped.
- **Sign errors when separating real/imaginary parts:** consistent bookkeeping of $\cos\theta_i \leftrightarrow$ real part and $\sin\theta_i \leftrightarrow$ imaginary part must be maintained through both differentiation stages; inconsistent conventions between the velocity and acceleration equations are a frequent source of error.
- **Confusing generalized-coordinate acceleration $\ddot{q}$ with Cartesian point acceleration:** for multi-body/Jacobian formulations, $\ddot{\vec q}$ gives angular/joint-variable accelerations; recovering the linear acceleration of a specific physical point still requires an additional substitution into that point's position-vector expression.

**Related Topics:**

- Acceleration polygons (general relative-acceleration polygon method)
- Klein construction for slider-crank mechanisms
- Complex-number (vector-loop) method for velocity analysis
- Multibody dynamics and constraint Jacobian formulations
- Reciprocating engine primary and secondary inertia force balancing
- Numerical methods for solving nonlinear position-loop equations (Newton-Raphson)