## Linear Quadratic Gaussian (LQG) Control


### Definition and Core Concept

Linear Quadratic Gaussian (LQG) control is an optimal output-feedback control design technique that combines the Linear Quadratic Regulator (LQR, a related topic, providing optimal state feedback under a quadratic cost) with a Kalman filter (a related topic, providing optimal state estimation under stochastic process and measurement noise) to produce a complete controller for linear systems where the full state is not directly measurable and where the system is subject to random disturbances and sensor noise. LQG extends the deterministic separation principle (covered as a related topic in the state-space control chapter) into the stochastic setting: the LQR gain and the Kalman filter gain are each computed independently — via their own respective, separately-posed optimization problems — and then combined by using the Kalman filter's state estimate $\hat{x}$ in place of the true state in the LQR feedback law.

The plant model underlying LQG explicitly includes stochastic disturbances:

$$\dot{x}(t) = Ax(t)+Bu(t)+w(t), \qquad y(t)=Cx(t)+v(t)$$

where $w(t)$ is **process noise** (zero-mean, white, Gaussian, with covariance intensity $W$) representing unmodeled disturbances or plant uncertainty, and $v(t)$ is **measurement noise** (zero-mean, white, Gaussian, with covariance intensity $V$) representing sensor imperfection. The LQG cost functional retains the same quadratic form as LQR, but is now evaluated as an **expected value** over the randomness introduced by $w(t)$ and $v(t)$:

$$J = E\left[\int_0^\infty \big(x^TQx+u^TRu\big)dt\right]$$

### Key Points

- The **stochastic separation principle** (sometimes distinguished as the certainty equivalence principle) establishes that the optimal solution to this combined stochastic optimization problem takes the form $u=-K\hat{x}$, where $K$ is exactly the same LQR gain that would be computed for the deterministic problem using $Q$ and $R$ alone (ignoring noise), and $\hat{x}$ is produced by a Kalman filter designed using exactly the same procedure as if state estimation were the only objective (ignoring the downstream control use of the estimate) — the two design problems remain independent, mirroring the deterministic separation principle's structure precisely, but now justified rigorously within a stochastic-optimality framework rather than as a convenient decoupling of an already-specified $K$ and $L$.
- The **Kalman filter** computes its steady-state gain $L$ (sometimes denoted $L_{kf}$ to distinguish from a general Luenberger observer gain) by solving a **separate** algebraic Riccati equation — the **filter Riccati equation** — which is structurally dual to the LQR's controller Riccati equation, with $W$ and $V$ (the noise intensities) playing the role that $Q$ and $R$ play in the LQR problem; this filter-side ARE is:

$$A\Sigma+\Sigma A^T-\Sigma C^TV^{-1}C\Sigma+W=0, \qquad L_{kf}=\Sigma C^TV^{-1}$$

where $\Sigma$ is the steady-state estimation-error covariance. This is the dual of the LQR's controller ARE ($A^TP+PA-PBR^{-1}B^TP+Q=0$, $K=R^{-1}B^TP$) in exactly the same sense that observer design is dual to state-feedback design in the deterministic Ackermann's-formula setting — $A\leftrightarrow A^T$, $B\leftrightarrow C^T$, $Q\leftrightarrow W$, $R\leftrightarrow V$.

- **A critical limitation, not shared with pure LQR**: the guaranteed robustness margins that full-state-feedback LQR possesses (at least $60°$ phase margin, $-6\ \text{dB}$ to infinite gain margin) are **not automatically preserved** when the estimated state $\hat{x}$ from a Kalman filter (or any observer) is used instead of the true state — this is a well-documented and historically significant limitation of LQG control: the combined LQG loop transfer function can, in principle, have arbitrarily poor robustness margins despite both the LQR and Kalman-filter sub-designs individually being "optimal," because the separation principle guarantees only the correctness of pole placement in the noise-free/nominal case, not preservation of the frequency-domain robustness properties at the plant input.
- **Loop Transfer Recovery (LTR)** is a design technique developed specifically to address this robustness limitation: by artificially inflating the process noise intensity $W$ (in the filter design) or the control weighting $R$ (in specific formulations) in a structured way and taking a limiting procedure, the LQG loop transfer function at the plant input can be made to approach (asymptotically "recover") the loop shape — and hence the robustness margins — of the full-state-feedback LQR design, at the cost of aggressive (large-gain) Kalman filter dynamics; LTR is a distinct, more advanced topic addressing precisely this LQG robustness caveat.

### LQG Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">LQG Control Architecture (svg_diagram)</text>


<rect x="360" y="80" width="220" height="90" fill="#e6f0ff" stroke="black" />
<text x="470" y="105" text-anchor="middle">Plant</text>
<text x="470" y="123" text-anchor="middle">x_dot = Ax+Bu+w(t)</text>
<text x="470" y="141" text-anchor="middle">y = Cx+v(t)</text>
<text x="330" y="70" font-size="12" fill="#cc3300">w(t) process noise</text>
<text x="600" y="70" font-size="12" fill="#cc3300">v(t) measurement noise</text>

<rect x="360" y="240" width="220" height="90" fill="#fff2cc" stroke="black" />
<text x="470" y="265" text-anchor="middle">Kalman Filter</text>
<text x="470" y="283" text-anchor="middle">x_hat_dot = A x_hat + Bu</text>
<text x="470" y="301" text-anchor="middle">+ L_kf(y - C x_hat)</text>
<text x="470" y="319" text-anchor="middle">(dual ARE: A,C,W,V)</text>
<line x1="470" y1="170" x2="470" y2="240" stroke="black" marker-end="url(#arrow10)" />
<text x="480" y="210" font-size="12">y(t)</text>

<rect x="120" y="240" width="150" height="90" fill="#ffe6e6" stroke="black" />
<text x="195" y="270" text-anchor="middle">LQR Gain K</text>
<text x="195" y="288" text-anchor="middle">(independent ARE:</text>
<text x="195" y="306" text-anchor="middle">A,B,Q,R)</text>
<line x1="360" y1="285" x2="270" y2="285" stroke="black" marker-end="url(#arrow10)" />
<text x="310" y="275" font-size="12">x_hat</text>
<line x1="120" y1="285" x2="60" y2="285" stroke="black" />
<line x1="60" y1="285" x2="60" y2="125" stroke="black" />
<line x1="60" y1="125" x2="360" y2="125" stroke="black" marker-end="url(#arrow10)" />
<text x="150" y="115" font-size="12">u = -K x_hat</text>

<text x="470" y="370" text-anchor="middle" font-size="13" font-style="italic">K and L_kf designed independently (stochastic separation)</text>

</svg>

### Duality Structure: LQR vs. Kalman Filter

| Element | LQR (Controller) | Kalman Filter (Estimator) |
| --- | --- | --- |
| Riccati equation | $A^TP+PA-PBR^{-1}B^TP+Q=0$ | $A\Sigma+\Sigma A^T-\Sigma C^TV^{-1}C\Sigma+W=0$ |
| Gain formula | $K=R^{-1}B^TP$ | $L_{kf}=\Sigma C^TV^{-1}$ |
| "Input" matrix role | $B$ | $C^T$ |
| State-penalty / process-noise role | $Q$ | $W$ |
| Control-penalty / measurement-noise role | $R$ | $V$ |
| Existence condition | Stabilizability of $(A,B)$, detectability of $(A,Q^{1/2})$ | Detectability of $(A,C)$ (dual: stabilizability of $(A^T,C^T)$), stabilizability of $(A,W^{1/2})$ (dual) |

### Worked Example: Constructing the LQG Controller

Continuing with the familiar plant:

$$A = \begin{bmatrix} 0 & 1 \\ -2 & -3 \end{bmatrix}, \quad B=\begin{bmatrix}0\\1\end{bmatrix}, \quad C=\begin{bmatrix}1&0\end{bmatrix}$$

**LQR sub-design**: using $Q=\begin{bmatrix}10&0\\0&1\end{bmatrix}$, $R=1$ (as in the LQR worked example), the resulting gain was computed as $K\approx\begin{bmatrix}1.742&0.674\end{bmatrix}$.

**Kalman filter sub-design**: suppose process noise intensity is estimated as $W=\begin{bmatrix}0.01&0\\0&0.01\end{bmatrix}$ (small, representing modest unmodeled disturbance) and measurement noise intensity $V=0.1$ (representing sensor noise on the position measurement). Solving the filter Riccati equation for $\Sigma$ (structurally analogous to the LQR worked-example ARE solution, but with $A\to A^T$, $B\to C^T$, $Q\to W$, $R\to V$ substituted) would yield a specific $\Sigma$ and corresponding $L_{kf}=\Sigma C^TV^{-1}$. [Inference: carrying out this specific numeric filter-ARE solution follows the identical scalar-quadratic solving procedure demonstrated in the LQR worked example, substituted with the dual matrices; the specific numeric result depends on the exact chosen $W,V$ values and is not separately re-derived step-by-step here, since the algebraic method is identical to the one already shown.]

**Combined LQG controller**: the final implementable controller is the Kalman filter (using $L_{kf}$ computed as above) feeding its estimate $\hat{x}$ into the fixed LQR gain $K\approx\begin{bmatrix}1.742&0.674\end{bmatrix}$, giving $u=-K\hat{x}$ — by the stochastic separation principle, this combination is guaranteed optimal for the stated stochastic LQG cost, without needing to jointly re-optimize $K$ and $L_{kf}$ together as a single coupled problem.

### Practical Considerations

- **Noise intensity specification ($W$, $V$)**: unlike the LQR weighting matrices $Q,R$ (which are genuinely free design parameters reflecting engineering priorities), $W$ and $V$ are, in principle, meant to reflect the *actual statistical characteristics* of the real process and measurement noise — in practice, however, they are frequently used as additional **tuning knobs** in a manner similar to $Q,R$, since true noise statistics are rarely known precisely; this practical dual role (physical noise model versus tuning parameter) is a recognized aspect of applied LQG design. [Inference: the degree to which $W,V$ are treated as "true" noise statistics versus free tuning parameters varies by application and practitioner philosophy, and is not a fixed convention.]
- **Order of the resulting controller**: the combined LQG controller has the same state dimension as the plant, $n$ (from the Kalman filter), making it a **dynamic** (not static) output-feedback controller of order $n$ — in contrast to the static gain $K$ of full-state-feedback LQR, the LQG controller itself is a dynamical system with its own internal states (the filter states) that must be implemented and initialized.
- **When LTR or robustness re-verification is warranted**: given the documented lack of automatic robustness-margin preservation, a completed LQG design is typically re-evaluated via direct frequency-domain analysis (computing the actual loop transfer function at the plant input with the combined controller in place) before being considered final, particularly for applications where robustness to unmodeled dynamics or parameter variation is a significant concern — this re-verification step is a standard, recommended practice specifically because of the robustness caveat noted above, not an optional afterthought.

### LQG vs. LQR vs. Deterministic Observer-Based Pole Placement

| Aspect | LQR (full-state) | LQG | Deterministic Pole Placement + Luenberger Observer |
| --- | --- | --- | --- |
| State availability assumed | Full state measured | State estimated (noisy measurements) | State estimated (assumed noise-free in the basic formulation) |
| Optimality | Optimal for chosen quadratic cost | Optimal for chosen quadratic cost under stochastic noise | Not derived from an optimization; poles chosen directly |
| Robustness guarantee | Yes (60° phase margin, etc.) | Not automatic; may require LTR | Not automatic; depends entirely on chosen pole locations |
| Requires noise statistics | No | Yes ($W$, $V$) | No |
| Underlying decoupling principle | N/A (single design) | Stochastic separation / certainty equivalence | Deterministic separation principle |

### Related Topics

- Linear Quadratic Regulator (LQR) and the algebraic Riccati equation
- Kalman filtering (the dual optimal-estimation problem underlying LQG)
- Separation principle and its stochastic (certainty equivalence) extension
- Loop transfer recovery (LTR) and LQG robustness limitations
- Weighting matrix selection (extended here to noise-intensity selection for $W$, $V$)
- Full-order state observers (the deterministic analog of the Kalman filter within LQG)