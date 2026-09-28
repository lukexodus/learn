## The Freudenstein Equation for Function Generation


### Overview

The Freudenstein equation is a closed-form analytical relationship between the input and output angles of a planar four-bar linkage, derived by algebraically eliminating the unknown coupler angle from the linkage's vector loop-closure equations. It is the foundational tool for **function generation synthesis** — designing a four-bar linkage so that its output angle tracks a prescribed function of the input angle at a discrete set of precision points — and remains one of the few dimensional synthesis problems in mechanism design with a fully linear, closed-form solution procedure.

### Four-Bar Linkage Geometry and Loop-Closure Equation

**Key Points**

A planar four-bar linkage consists of four links: the fixed ground link (length $r_1$), the input crank ($r_2$), the coupler ($r_3$), and the output rocker ($r_4$), connected in a closed loop by four revolute joints. Defining $\theta_2$ as the input crank angle and $\theta_4$ as the output rocker angle (both measured from the ground link), the vector loop-closure equation for the linkage is:

$$r_2 e^{i\theta_2} + r_3 e^{i\theta_3} - r_4 e^{i\theta_4} - r_1 = 0$$

(equivalently written in $x$-$y$ component form using cosines and sines). This equation implicitly relates $\theta_2$, $\theta_3$ (coupler angle), and $\theta_4$ for any valid linkage configuration, but the coupler angle $\theta_3$ is generally not of direct interest for function-generation purposes — it is an intermediate variable to be eliminated.

```mermaid
flowchart LR
    A["Ground / Frame (r1)"] --- B["Input Crank (r2)<br/>angle theta2"]
    A --- C["Output Rocker (r4)<br/>angle theta4"]
    B --- D["Coupler (r3)<br/>angle theta3"]
    D --- C
```

### Derivation: Eliminating the Coupler Angle

**Key Points**

Separating the loop-closure equation into $x$ and $y$ components and isolating the coupler-angle terms on one side:

$$r_3\cos\theta_3 = r_1 + r_4\cos\theta_4 - r_2\cos\theta_2$$



$$r_3\sin\theta_3 = r_4\sin\theta_4 - r_2\sin\theta_2$$

Squaring both equations and adding them together eliminates $\theta_3$ using the identity $\cos^2\theta_3 + \sin^2\theta_3 = 1$. Expanding the squared terms and collecting like terms produces, after division by $2r_2r_4$, the standard **Freudenstein equation**:

$$K_1\cos\theta_4 - K_2\cos\theta_2 + K_3 = \cos(\theta_2 - \theta_4)$$

where the three **Freudenstein constants** are defined purely in terms of the four link lengths:

$$K_1 = \frac{r_1}{r_2}, \qquad K_2 = \frac{r_1}{r_4}, \qquad K_3 = \frac{r_2^2 - r_3^2 + r_4^2 + r_1^2}{2\,r_2\,r_4}$$

The critical structural feature of this result is that the equation is **linear in $K_1, K_2, K_3$** even though the underlying relationship between $\theta_2$ and $\theta_4$ is transcendental (trigonometric) — this linearity is what makes synthesis to multiple precision points a tractable linear algebra problem rather than a nonlinear one.

```mermaid
flowchart TD
    A["Loop-Closure Equation<br/>(vector form, contains theta3)"] --> B["Separate into x, y<br/>components; isolate<br/>coupler-angle terms"]
    B --> C["Square both equations,<br/>add: eliminates theta3<br/>via sin^2+cos^2=1"]
    C --> D["Freudenstein Equation<br/>K1 cos(theta4) - K2 cos(theta2)<br/>+ K3 = cos(theta2 - theta4)"]
```

### Analysis Mode: Given Dimensions, Find Output Angle

**Key Points**

When link lengths (and hence $K_1, K_2, K_3$) are already known, the Freudenstein equation can be used in **analysis mode** to compute the output angle $\theta_4$ for any given input angle $\theta_2$. Rearranging into the standard form for solving $\theta_4$:

$$A(\theta_2)\cos\theta_4 + B(\theta_2)\sin\theta_4 + C(\theta_2) = 0$$

where $A = K_1 - K_2\cos\theta_2\cdot(\text{grouping term})$; in practice this is more directly solved using the tangent half-angle substitution $t = \tan(\theta_4/2)$, converting the trigonometric equation into a quadratic in $t$, which is then solved using the standard quadratic formula. The **two roots of this quadratic correspond to the two assembly branches (circuits)** of the four-bar linkage (commonly described as "open" and "crossed" configurations of the coupler), a direct analytical manifestation of the same branch-multiplicity phenomenon encountered generally in mechanism kinematics.

### Synthesis Mode: Three-Precision-Point Function Generation

**Key Points**

In **synthesis mode**, the goal is reversed: given a set of desired input-output angle pairs $(\theta_{2,i}, \theta_{4,i})$ that the linkage must satisfy exactly (the **precision points**), solve for the unknown link-length ratios $K_1, K_2, K_3$. Because the Freudenstein equation is linear in these three constants, exactly **three precision points** yield exactly three linear equations in three unknowns — a uniquely solvable linear system (generically, absent a degenerate/singular coefficient matrix):

# $$ \begin{bmatrix} \cos\theta_{4,1} & -\cos\theta_{2,1} & 1 \ \cos\theta_{4,2} & -\cos\theta_{2,2} & 1 \ \cos\theta_{4,3} & -\cos\theta_{2,3} & 1 \end{bmatrix} \begin{bmatrix} K_1 \ K_2 \ K_3 \end{bmatrix}

\begin{bmatrix}

\cos(\theta_{2,1}-\theta_{4,1}) \

\cos(\theta_{2,2}-\theta_{4,2}) \

\cos(\theta_{2,3}-\theta_{4,3})

\end{bmatrix}

$$

Solving via matrix inversion or Gaussian elimination gives $K_1, K_2, K_3$ directly, from which the link-length ratios are recovered:

$$\frac{r_1}{r_2} = K_1, \quad \frac{r_1}{r_4} = K_2$$

with $r_3$ obtained by substituting $K_3$ and the now-known $r_1, r_2, r_4$ ratios back into the $K_3$ definition. One overall scale factor remains free — the synthesis determines only the relative proportions of the four links, and a physical size (e.g., choosing $r_1$ or $r_2$ to a specific length) is selected separately based on packaging or application constraints.

### Worked Example: Three-Point Function Generation

**Example**

Design a four-bar linkage whose output angle $\theta_4$ approximates the function $\theta_4 = \theta_2^2 / 90°$ (an arbitrary illustrative function-generation target) over an input range, matched exactly at three precision points. Selecting the input angles $\theta_2 = 30°, 60°, 90°$ (measured from a chosen input reference) gives target outputs via the desired function: $\theta_4 = 10°, 40°, 90°$ (again, relative to a chosen output reference position — a starting-angle offset is typically incorporated separately and is not shown here for clarity of the core method).

**Step 1 — Build the coefficient matrix and right-hand side:**

Row 1 ($\theta_2=30°, \theta_4=10°$): $\cos10°=0.985$, $\cos30°=0.866$, $\cos(30°-10°)=\cos20°=0.940$

Row 2 ($\theta_2=60°, \theta_4=40°$): $\cos40°=0.766$, $\cos60°=0.5$, $\cos(60°-40°)=\cos20°=0.940$

Row 3 ($\theta_2=90°, \theta_4=90°$): $\cos90°=0$, $\cos90°=0$, $\cos(90°-90°)=\cos0°=1.0$

# $$ \begin{bmatrix} 0.985 & -0.866 & 1 \ 0.766 & -0.5 & 1 \ 0 & 0 & 1 \end{bmatrix} \begin{bmatrix} K_1 \ K_2 \ K_3 \end{bmatrix}

\begin{bmatrix} 0.940 \ 0.940 \ 1.0 \end{bmatrix}

$$

**Step 2 — Solve the linear system:**

From row 3 directly: $K_3 = 1.0$.

Substituting into rows 1 and 2:

$$0.985K_1 - 0.866K_2 = 0.940 - 1.0 = -0.060$$



$$0.766K_1 - 0.5K_2 = 0.940 - 1.0 = -0.060$$

Solving this $2\times2$ system (elimination): multiply the second equation by $(0.866/0.5) = 1.732$: $1.327K_1 - 0.866K_2 = -0.104$. Subtracting the first equation: $(1.327-0.985)K_1 = -0.104-(-0.060)$, giving $0.342K_1 = -0.044$, so $K_1 \approx -0.129$.

Substituting back: $0.766(-0.129) - 0.5K_2 = -0.060 \Rightarrow -0.099 - 0.5K_2 = -0.060 \Rightarrow K_2 = -0.078$.

**Output**: $K_1 \approx -0.129$, $K_2 \approx -0.078$, $K_3 = 1.0$. Since $K_1 = r_1/r_2$ and $K_2 = r_1/r_4$, the negative values indicate that, with the sign/angle conventions used in this derivation, achieving this particular function requires either a reflected linkage orientation or reference-angle offsets different from the simplified assumption used here (a standard occurrence in Freudenstein synthesis, resolved in practice by adjusting the reference/offset angles for $\theta_2$ and $\theta_4$ and re-solving). [Inference] A complete practical synthesis would iterate on the choice of reference angle offsets and precision-point spacing (e.g., using Chebyshev spacing to minimize structural error between precision points) before finalizing link proportions, and would verify the resulting linkage via Grashof and transmission-angle checks as discussed below.

### Precision Point Selection: Structural Error and Chebyshev Spacing

**Key Points**

Because a three-precision-point Freudenstein solution matches the target function exactly only at those three points, the actual generated function deviates from the desired continuous function between precision points — this deviation is called **structural error**. The choice of *where* along the input range to place the three precision points significantly affects the magnitude of this error.

**Chebyshev spacing** is the classical recommendation for minimizing the maximum structural error across the design range $[\theta_{2,start}, \theta_{2,end}]$, placing precision points at:

$$\theta_{2,j} = \theta_{2,mid} - \frac{\Delta\theta_2}{2}\cos\left(\frac{(2j-1)\pi}{2n}\right), \quad j = 1, \ldots, n$$

where $n$ is the number of precision points (3 in the standard case), $\theta_{2,mid}$ is the midpoint of the design range, and $\Delta\theta_2$ is the total range span. This spacing (derived from Chebyshev polynomial root placement, a classical result in approximation theory) tends to distribute the structural error more evenly across the range than evenly-spaced precision points, generally reducing the worst-case (peak) deviation. [Inference] "Generally reduces" reflects the classical approximation-theory motivation for this spacing choice; the actual structural error achieved for a specific target function and range should still be verified numerically after synthesis rather than assumed automatically minimal for every possible target function.

### Design Verification After Synthesis

**Key Points**

A dimension set obtained from the Freudenstein equations satisfies the precision-point equations algebraically, but several additional checks are required before accepting the design:

- **Grashof condition check**: verify $s + l$ vs. $p + q$ (shortest plus longest link length compared to the sum of the two intermediate lengths) to confirm the linkage achieves the intended full-rotation (Grashof) or oscillating (non-Grashof) behavior for the application.
- **Branch/circuit consistency**: confirm that the linkage can move continuously between all precision points along a single assembly branch, without requiring disassembly and reassembly in a different configuration — the algebraic solution does not automatically guarantee this.
- **Transmission angle check**: verify the transmission angle (angle between coupler and output link) remains within an acceptable range (commonly targeted within roughly 40°-140°) throughout the full motion cycle, not merely at the precision points, since poor transmission angle elsewhere in the cycle indicates high bearing loads and reduced mechanical efficiency even if the precision points themselves are satisfied exactly.

### Extensions Beyond Three Precision Points

**Key Points**

- More than three precision points make the linear system over-determined (more equations than the three unknowns $K_1, K_2, K_3$ allow), generally with no exact solution; this is addressed either by **least-squares fitting** (minimizing total squared error across all points rather than satisfying any point exactly) or by using a linkage topology with additional free parameters (e.g., a six-bar linkage, which has more independent dimensional parameters than a four-bar and can accommodate additional exact precision points).
- Freudenstein-type analytical elimination has been extended in the mechanism synthesis literature to other planar and some spatial mechanism topologies beyond the basic four-bar, though the resulting equations are correspondingly more complex than the compact three-constant form derived here for the four-bar case.

### Related Topics

- Type, number, and dimensional synthesis (the broader synthesis framework this method fits within)
- Grashof's criterion and four-bar linkage mobility classification
- Transmission angle analysis and optimization in linkage design
- Path generation and motion generation synthesis for coupler-point and rigid-body guidance tasks
- Chebyshev spacing and structural error minimization in approximate function generation
- Six-bar linkage synthesis for extended precision-point capacity