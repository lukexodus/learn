## Reduced-Order Observers


### Definition and Core Concept

A reduced-order observer is a state estimator that reconstructs only the portion of the state vector that is **not** already directly available from measurement, rather than re-estimating the entire state as a full-order (Luenberger) observer does. Since directly measured states are already known exactly (up to sensor noise) from $y(t)=Cx(t)$, re-estimating them via a full-order observer is, in a strict sense, redundant — a reduced-order observer exploits this by partitioning the state vector into a measured portion and an unmeasured portion, and constructing a dynamic estimator only for the latter, reducing the observer's dimension from $n$ to $n-p$ (for $p$ independent, directly measured state combinations).

For the common case where the output directly equals a subset of the state variables (i.e., $C$ selects $p$ of the $n$ states directly), the state vector is partitioned as $x = \begin{bmatrix}x_a\\x_b\end{bmatrix}$, where $x_a$ (dimension $p$) is measured directly ($x_a=y$) and $x_b$ (dimension $n-p$) must be estimated. The system is correspondingly partitioned:

$$\begin{bmatrix}\dot{x}_a\\\dot{x}_b\end{bmatrix} = \begin{bmatrix}A_{aa}&A_{ab}\\A_{ba}&A_{bb}\end{bmatrix}\begin{bmatrix}x_a\\x_b\end{bmatrix}+\begin{bmatrix}B_a\\B_b\end{bmatrix}u$$

### Key Points

- The reduced-order observer estimates only $x_b$, using $\dot{x}_a = A_{aa}x_a+A_{ab}x_b+B_au$ (rearranged, since $x_a=y$ is known) as an effective "measurement" of a linear combination of $x_b$ and its derivative, and $\dot{x}_b=A_{ba}x_a+A_{bb}x_b+B_bu$ as the dynamics to be estimated.
- Because $x_a$ is measured exactly (in the idealized noise-free formulation), the reduced-order observer's error dynamics are governed by the **sub-block** $A_{bb}$ modified by an observer gain acting only on the $x_b$-estimation problem — the design reduces to a pole-placement problem of dimension $n-p$ rather than $n$, analogous in form to full-order observer design but applied to a smaller effective system.
- A key practical drawback is that the reduced-order observer's implementation requires **differentiating the measured output** $y(t)$ (since the effective measurement of $x_b$-related dynamics involves $\dot{x}_a=\dot{y}$), which is undesirable in practice because differentiation amplifies high-frequency measurement noise; the standard implementation technique avoids explicit differentiation through an algebraic change of variables (introducing an auxiliary estimator state $z = \hat{x}_b - Ly$ or equivalent), so that no derivative of $y$ actually appears in the realized observer equations.
- Reduced-order observers are most beneficial when measurement noise on the already-measured states is a significant concern: a full-order observer would blend the noisy direct measurement with a model-based estimate (potentially producing an estimate of $x_a$ that is actually *less* accurate than the raw measurement itself, depending on gain tuning), whereas a reduced-order observer simply uses the raw measurement for $x_a$ directly and reserves estimation effort for the genuinely unmeasured states.

### Standard Design Procedure

**Step 1 — Partition the system** into measured ($x_a$) and unmeasured ($x_b$) state blocks, and the corresponding $A_{aa}, A_{ab}, A_{ba}, A_{bb}, B_a, B_b$ sub-matrices, given a state-space realization where $C$ isolates $p$ state variables directly (or after a similarity transformation that puts the system into such a form, if $C$ does not already select individual states directly).

**Step 2 — Formulate the reduced-order estimation problem** analogous to the full-order case, but using $(A_{bb}, A_{ab})$ in place of $(A,C)$: the reduced-order observer's error dynamics will be governed by $A_{bb}-L_rA_{ab}$, where $L_r$ (dimension $(n-p)\times p$) is the reduced-order observer gain to be designed — this substitution is the dual-problem analog exploited in full-order observer design, applied here to the sub-block structure.

**Step 3 — Design $L_r$ via pole placement** on the $(n-p)$-dimensional problem, using Ackermann's formula or canonical-form coefficient matching applied to the pair $(A_{bb}, A_{ab})$ treated as an "$(A,C)$-like" observability pair, exactly as in full-order observer design but at reduced dimension.

**Step 4 — Construct the implementable observer equations**, introducing the auxiliary variable $z=\hat{x}_b-L_ry$ to eliminate the need to differentiate $y(t)$:

$$\dot{z} = (A_{bb}-L_rA_{ab})z+\big[(A_{bb}-L_rA_{ab})L_r+A_{ba}-L_rA_{aa}\big]y+(B_b-L_rB_a)u$$



$$\hat{x}_b = z+L_ry$$

This is the standard "practical form" of the reduced-order observer, implementable directly since it requires only $y(t)$, $u(t)$, and $z(t)$ (the observer's own internal state), with no explicit derivative of $y$ appearing anywhere in the realized equations.

### Reduced-Order Observer Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Reduced-Order Observer Structure (svg_diagram)</text>


<rect x="60" y="80" width="200" height="90" fill="#e6f0ff" stroke="black" />
<text x="160" y="105" text-anchor="middle">Plant</text>
<text x="160" y="123" text-anchor="middle">x_a = y (measured directly)</text>
<text x="160" y="141" text-anchor="middle">x_b (unmeasured)</text>

<text x="30" y="115" font-size="12">u(t)</text>

<line x1="10" y1="115" x2="60" y2="115" stroke="black" marker-end="url(#arrow7)" />

<line x1="10" y1="115" x2="10" y2="330" stroke="black" />

<line x1="10" y1="330" x2="400" y2="330" stroke="black" marker-end="url(#arrow7)" />

<text x="200" y="345" font-size="12">u(t)</text>

<text x="290" y="115" font-size="12">y(t) = x_a</text>

<line x1="260" y1="115" x2="340" y2="115" stroke="black" marker-end="url(#arrow7)" />

<line x1="340" y1="115" x2="340" y2="290" stroke="black" />

<line x1="340" y1="290" x2="400" y2="290" stroke="black" marker-end="url(#arrow7)" />

<text x="345" y="200" font-size="12">y(t)</text>


<rect x="400" y="270" width="240" height="100" fill="#fff2cc" stroke="black" />
<text x="520" y="295" text-anchor="middle">Reduced Observer (dim n-p)</text>
<text x="520" y="313" text-anchor="middle">z_dot = (Abb - Lr Aab) z</text>
<text x="520" y="331" text-anchor="middle">+ [...] y + (Bb - Lr Ba) u</text>
<text x="520" y="349" text-anchor="middle">x_b_hat = z + Lr y</text>

<rect x="700" y="290" width="160" height="60" fill="#e6ffe6" stroke="black" />
<text x="780" y="315" text-anchor="middle">x_b_hat(t)</text>
<text x="780" y="333" text-anchor="middle">(combined w/ x_a=y)</text>
<line x1="640" y1="320" x2="700" y2="320" stroke="black" marker-end="url(#arrow7)" />
</svg>

### Worked Example: Reduced-Order Observer for a Second-Order System

Given:

$$A = \begin{bmatrix} 0 & 1 \\ -2 & -3 \end{bmatrix}, \quad C = \begin{bmatrix}1&0\end{bmatrix}$$

(same plant as the full-order observer worked example). Here $x_a = x_1$ (measured, $p=1$) and $x_b=x_2$ (unmeasured, $n-p=1$), giving the partition:

$$A_{aa}=0,\quad A_{ab}=1,\quad A_{ba}=-2,\quad A_{bb}=-3,\quad B_a=0,\quad B_b=1$$

**Step 2–3 — Design $L_r$ (a scalar here, since $n-p=1$).** The reduced-order error dynamics are governed by the scalar $A_{bb}-L_rA_{ab} = -3-L_r$. Choose a desired reduced-observer pole at $s=-15$ (fast, consistent with the observer-faster-than-controller guideline):

$$-3-L_r = -15 \implies L_r = 12$$

**Step 4 — Construct implementable equations.** With $A_{aa}=0$, $B_a=0$:

$$\dot{z} = (A_{bb}-L_rA_{ab})z+\big[(A_{bb}-L_rA_{ab})L_r+A_{ba}-L_rA_{aa}\big]y+(B_b-L_rB_a)u$$



$$\dot{z} = (-15)z+\big[(-15)(12)+(-2)-0\big]y+(1-0)u = -15z+(-182)y+u$$



$$\hat{x}_2 = z+12y$$

**Verification**: substituting $\hat{x}_2=z+12y$ and differentiating, using $\dot{y}=\dot{x}_1=x_2$ (true dynamics), confirms the estimation error $e_2=x_2-\hat{x}_2$ satisfies $\dot{e}_2=-15e_2$ — decaying at the designed rate of $s=-15$, with no explicit differentiation of $y$ appearing in the realized $z$-dynamics equation above (the term that would naively require $\dot{y}$ has been algebraically absorbed into the auxiliary state definition). [Inference: this verification follows the standard derivation pattern for reduced-order observers; the specific numeric coefficient $-182$ above follows directly from substituting the given numeric matrices into the standard formula, rather than being independently re-derived from first principles in this summary.]

### Reduced-Order Observer Dimension Scaling

For a general system with $n$ states and $p$ independent output measurements, the reduced-order observer has dimension $n-p$, compared to the full-order observer's dimension $n$ — for a system with many outputs relative to its state dimension (a densely instrumented plant), this reduction can be substantial, directly reducing the real-time computational burden of the observer's differential (or difference, in discrete time) equation.

| Aspect | Full-Order Observer | Reduced-Order Observer |
| --- | --- | --- |
| Observer state dimension | $n$ | $n-p$ |
| Uses raw measurement directly for $x_a$ | No — re-estimates all states including measured ones | Yes — $x_a=y$ used directly, only $x_b$ estimated |
| Requires differentiation in naive form | No | Yes, in naive form; standard implementation eliminates it via the auxiliary-state change of variables |
| Computational cost | Higher (larger state dimension) | Lower (smaller state dimension) |
| Noise handling for already-measured states | Blends raw measurement with model prediction (potentially degrading accuracy if gain is poorly tuned) | Uses raw measurement as-is (no re-blending) |

### Practical and Design Considerations

- **When to prefer reduced-order over full-order**: reduced-order observers are most advantageous when measured states are considered highly trustworthy (low sensor noise) and computational resources are constrained (e.g., high-sample-rate embedded control), since avoiding re-estimation of already-known states saves both computation and avoids potentially degrading a good measurement with a model-based blend.
- **When full-order may still be preferred**: if measured signals are themselves noisy, a full-order observer's blending of measurement and model prediction can, with appropriately tuned gains, produce a smoother, lower-variance overall state estimate (including for the measured states) than using the raw noisy measurement directly — this is a genuine trade-off rather than a strict superiority of one approach, and is closely related to the more general noise-optimal estimation trade-offs addressed rigorously by Kalman filtering. [Inference: the specific noise levels at which this trade-off favors full-order over reduced-order design depend on the sensor and plant characteristics of the particular application.]
- **Generalization beyond scalar output**: the worked example above uses $p=1$ for clarity; the same partitioning and dual-pole-placement procedure generalizes directly to $p>1$ measured outputs, with $L_r$ becoming a matrix of dimension $(n-p)\times p$ and the pole-placement sub-problem correspondingly of dimension $n-p$.

### Related Topics

- Full-order state observers (Luenberger observer) and their design procedure
- Controllability and observability (the observability requirement, applied here to the reduced sub-block pair)
- Ackermann's formula (applicable to the reduced-order sub-block pole-placement problem)
- Separation principle (extends to reduced-order observer and state-feedback combinations)
- Kalman filtering (optimal, noise-aware alternative addressing the measurement-blending trade-off)
- Discrete-time observer design for digital control implementations