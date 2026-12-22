## Controllability and Observability


### Overview

Controllability and observability are the two structural properties of a state-space model that determine whether feedback control and state estimation are possible at all. They were introduced by R. E. Kalman around 1960 and underlie pole placement, observer design, LQR, Kalman filtering, and minimal realizations.

Refresher on the underlying model: a continuous-time linear time-invariant (LTI) state-space model is $\dot{x}=Ax+Bu$, $y=Cx+Du$, with state $x\in\mathbb{R}^n$, input $u\in\mathbb{R}^m$, and output $y\in\mathbb{R}^p$. The matrices $A$, $B$, $C$, $D$ are the system, input, output, and feedthrough matrices.

- **Controllability** asks: can the input drive the state from any initial value to any desired value in finite time?
- **Observability** asks: can the initial state (and hence the whole state trajectory) be reconstructed from finite records of the input and output?

In Cyber-Physical Systems (CPS) and Industry 4.0, these properties decide where actuators and sensors must be placed, whether a digital-twin estimator can recover unmeasured variables, whether a fault can be detected from available measurements, and whether a model contains hidden modes that classical transfer-function analysis would miss.

**Key Points**

- Controllability depends only on the pair $(A,B)$; observability depends only on the pair $(A,C)$.
- Both are generic properties: most randomly chosen $(A,B)$ pairs are controllable, but physical symmetries and decoupled subsystems frequently break them.
- The two notions are dual: $(A,B)$ is controllable if and only if $(A^T,B^T)$ is observable.
- Rank tests are exact in theory but numerically fragile; Gramian-based and PBH-based measures describe *how* controllable or observable a mode is.
- Weaker properties, stabilizability and detectability, are what stabilization and estimation actually require.

---

### Controllability

#### Definition

The system (or pair $(A,B)$) is **controllable** if, for every initial state $x_0$ and every target state $x_1$, there exists a finite time $t_1>0$ and an input $u(t)$ on $[0,t_1]$ that steers $x(0)=x_0$ to $x(t_1)=x_1$. For LTI systems, controllability to the origin, from the origin (reachability), and between arbitrary states are equivalent in continuous time. In discrete time, controllability (to zero) and reachability can differ when $A$ is singular.

#### Kalman Rank Test

Form the controllability matrix

$$\mathcal{C}=\begin{bmatrix}B&AB&A^2B&\cdots&A^{n-1}B\end{bmatrix}\in\mathbb{R}^{n\times nm}$$

The pair $(A,B)$ is controllable if and only if $\mathrm{rank}(\mathcal{C})=n$. The Cayley-Hamilton theorem guarantees that powers $A^kB$ with $k\ge n$ add no new directions, so $n$ blocks suffice.

For a single-input system, $\mathcal{C}$ is square, and controllability is equivalent to $\det\mathcal{C}\ne0$.

#### Worked Example: Controllable System

For $A=\begin{bmatrix}0&1\\-2&-3\end{bmatrix}$, $B=\begin{bmatrix}0\\1\end{bmatrix}$:

$$AB=\begin{bmatrix}1\\-3\end{bmatrix},\qquad\mathcal{C}=\begin{bmatrix}0&1\\1&-3\end{bmatrix},\qquad\det\mathcal{C}=-1\ne0$$

The system is controllable.

#### Worked Example: Uncontrollable System

For $A=\begin{bmatrix}-1&0\\0&-2\end{bmatrix}$, $B=\begin{bmatrix}1\\0\end{bmatrix}$:

$$\mathcal{C}=\begin{bmatrix}1&-1\\0&0\end{bmatrix},\qquad\mathrm{rank}\,\mathcal{C}=1<2$$

The second state is decoupled from the input. Physically, this resembles two independent tanks where only the first receives inflow.

#### Controllable Subspace

The column space of $\mathcal{C}$ is the **controllable (reachable) subspace**: the set of states reachable from the origin. Its dimension equals $\mathrm{rank}(\mathcal{C})$. Any state outside it cannot be reached, regardless of the input.

#### Minimum-Energy Control

For a controllable system, the controllability Gramian over $[0,t_1]$ is

$$W_c(t_1)=\int_0^{t_1}e^{A\tau}BB^Te^{A^T\tau}\,d\tau\succ0$$

and the input of minimum energy $\int_0^{t_1}\lVert u\rVert^2dt$ that drives the state from $0$ to $x_1$ is

$$u^*(t)=B^Te^{A^T(t_1-t)}W_c(t_1)^{-1}x_1$$

with energy cost $x_1^TW_c(t_1)^{-1}x_1$. Directions with small Gramian eigenvalues require large control energy, so a system can be controllable in the rank sense yet practically hard to control.

#### Hautus (PBH) Test

$(A,B)$ is controllable if and only if

$$\mathrm{rank}\begin{bmatrix}\lambda I-A&B\end{bmatrix}=n\quad\text{for every eigenvalue }\lambda\text{ of }A$$

Equivalently, no left eigenvector $v^TA=\lambda v^T$ satisfies $v^TB=0$. The PBH test identifies *which* modes are uncontrollable and is better suited than the rank test to numerical computation.

---

### Observability

#### Definition

The pair $(A,C)$ is **observable** if the initial state $x_0$ is uniquely determined by the output $y(t)$ and input $u(t)$ over some finite interval $[0,t_1]$. Since the effect of a known $u$ can be subtracted, observability depends only on the free response $y(t)=Ce^{At}x_0$.

#### Kalman Rank Test

$$\mathcal{O}=\begin{bmatrix}C\\CA\\CA^2\\\vdots\\CA^{n-1}\end{bmatrix}\in\mathbb{R}^{np\times n}$$

$(A,C)$ is observable if and only if $\mathrm{rank}(\mathcal{O})=n$.

#### Worked Example: Mass-Spring-Damper

States $x=[p,\dot p]^T$ with $A=\begin{bmatrix}0&1\\-4&-0.5\end{bmatrix}$.

- **Position measurement**, $C=\begin{bmatrix}1&0\end{bmatrix}$: $CA=\begin{bmatrix}0&1\end{bmatrix}$, so $\mathcal{O}=I$, rank 2, observable. Velocity can be reconstructed from the position history.
- **Velocity measurement**, $C=\begin{bmatrix}0&1\end{bmatrix}$: $CA=\begin{bmatrix}-4&-0.5\end{bmatrix}$, so $\mathcal{O}=\begin{bmatrix}0&1\\-4&-0.5\end{bmatrix}$, $\det=4\ne0$, observable.

Both sensor choices work here, but they differ in noise sensitivity and conditioning.

#### Worked Example: Unobservable System

$A=\begin{bmatrix}-1&0\\0&-2\end{bmatrix}$, $C=\begin{bmatrix}1&0\end{bmatrix}$:

$$\mathcal{O}=\begin{bmatrix}1&0\\-1&0\end{bmatrix},\qquad\mathrm{rank}\,\mathcal{O}=1$$

The second state never influences the output, so it cannot be reconstructed.

#### Unobservable Subspace

The null space of $\mathcal{O}$ is the **unobservable subspace**: initial states that produce identically zero output. Two initial states differing by a vector in this subspace give indistinguishable outputs.

#### Observability Gramian

For the finite interval,

$$W_o(t_1)=\int_0^{t_1}e^{A^T\tau}C^TCe^{A\tau}\,d\tau\succ0$$

and the output energy of the free response is $\int_0^{t_1}\lVert y\rVert^2dt=x_0^TW_o(t_1)x_0$. Small Gramian eigenvalues indicate state directions that produce weak output signatures and are therefore noise-sensitive to estimate.

#### Hautus (PBH) Test

$(A,C)$ is observable if and only if

$$\mathrm{rank}\begin{bmatrix}\lambda I-A\\C\end{bmatrix}=n\quad\text{for every eigenvalue }\lambda\text{ of }A$$

Equivalently, no right eigenvector $Av=\lambda v$ satisfies $Cv=0$.

---

### Duality

| Property | Controllability of $(A,B)$ | Observability of $(A,C)$ |
| --- | --- | --- |
| Matrix | $\mathcal{C}=[B,\ AB,\dots,A^{n-1}B]$ | $\mathcal{O}=[C;\ CA;\dots;CA^{n-1}]$ |
| Gramian equation (stable $A$) | $AW_c+W_cA^T=-BB^T$ | $A^TW_o+W_oA=-C^TC$ |
| Dual statement | $(A,B)$ controllable | $(A^T,B^T)$ observable |

Every theorem about one property has a mirror image for the other. In particular, the Luenberger observer gain for $(A,C)$ is computed by applying the pole-placement algorithm to $(A^T,C^T)$.

---

### Gramians for Stable Systems

For a Hurwitz $A$ (all eigenvalues in the open left half-plane), infinite-horizon Gramians exist and solve Lyapunov equations:

$$AW_c+W_cA^T+BB^T=0,\qquad A^TW_o+W_oA+C^TC=0$$

- $W_c\succ0$ if and only if $(A,B)$ is controllable; $W_o\succ0$ if and only if $(A,C)$ is observable.
- The eigenvalues of $W_c$ measure how much input energy is required to reach each state direction.
- The eigenvalues of $W_o$ measure how much output energy each initial state direction generates.
- **Hankel singular values** $\sigma_i=\sqrt{\lambda_i(W_cW_o)}$ are invariant under similarity transformation and quantify the joint controllability-observability of each mode. They drive balanced truncation model reduction.

Both Gramians change under a state coordinate change $x=Tz$ (as $W_c\to T^{-1}W_cT^{-T}$), but their product's eigenvalues do not.

---

### Canonical Forms

#### Controllable Canonical Form

For a single-input system with characteristic polynomial $s^n+a_{n-1}s^{n-1}+\dots+a_0$:

$$A_c=\begin{bmatrix}0&1&\cdots&0\\\vdots&&\ddots&\vdots\\0&0&\cdots&1\\-a_0&-a_1&\cdots&-a_{n-1}\end{bmatrix},\qquad B_c=\begin{bmatrix}0\\\vdots\\0\\1\end{bmatrix}$$

Any controllable single-input pair can be transformed to this form by $T=\mathcal{C}\,\mathcal{C}_c^{-1}$, where $\mathcal{C}_c$ is the controllability matrix of the canonical pair. The form makes the coefficients of the characteristic polynomial explicit, which is the basis of Ackermann's pole-placement formula.

#### Observable Canonical Form

The transpose structure, with $A_o=A_c^T$ and $C_o=B_c^T$, plays the same role for observer design.

#### Modal (Diagonal) Form

For distinct eigenvalues, $A=\mathrm{diag}(\lambda_i)$ in modal coordinates. Then mode $i$ is controllable iff row $i$ of $B$ is nonzero and observable iff column $i$ of $C$ is nonzero. This provides immediate insight into sensor and actuator placement.

---

### Kalman Decomposition

A suitable similarity transformation splits the state into four parts:

| Subspace | Controllable | Observable |
| --- | --- | --- |
| $x_{co}$ | Yes | Yes |
| $x_{c\bar o}$ | Yes | No |
| $x_{\bar co}$ | No | Yes |
| $x_{\bar c\bar o}$ | No | No |

The transfer function $G(s)=C(sI-A)^{-1}B+D$ reflects only the $x_{co}$ block, which is the **minimal realization**. The other blocks correspond to pole-zero cancellations that vanish from $G(s)$ but persist in the internal dynamics.

(svg_diagram) The figure below shows the signal-flow structure of the Kalman decomposition.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<title>Kalman Decomposition Structure (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Kalman Decomposition (svg_diagram)</text>

<text x="14" y="154">u</text>

<line x1="26" y1="150" x2="130" y2="150" stroke="#333" marker-end="url(#k1)" />

<rect x="132" y="50" width="150" height="50" fill="#e8f7ee" stroke="#15803d" />
<text x="207" y="72" text-anchor="middle">controllable</text>
<text x="207" y="88" text-anchor="middle">unobservable</text>
<rect x="132" y="125" width="150" height="50" fill="#eaf2ff" stroke="#1f6feb" />
<text x="207" y="147" text-anchor="middle">controllable</text>
<text x="207" y="163" text-anchor="middle">observable (minimal)</text>
<rect x="132" y="200" width="150" height="50" fill="#f3f4f6" stroke="#6b7280" />
<text x="207" y="222" text-anchor="middle">uncontrollable</text>
<text x="207" y="238" text-anchor="middle">unobservable</text>
<rect x="372" y="125" width="150" height="50" fill="#fdf3e1" stroke="#d97706" />
<text x="447" y="147" text-anchor="middle">uncontrollable</text>
<text x="447" y="163" text-anchor="middle">observable</text>
<line x1="282" y1="150" x2="370" y2="150" stroke="#333" marker-end="url(#k1)" />
<line x1="522" y1="150" x2="600" y2="150" stroke="#333" marker-end="url(#k1)" />
<text x="606" y="154">y</text>

<text x="16" y="285" font-size="11" fill="#555">Schematic only; the exact coupling arrows depend on the chosen coordinates. Only the minimal block maps u to y.</text>

</svg>

---

### Stabilizability and Detectability

| Property | Condition | Needed For |
| --- | --- | --- |
| Stabilizable | Every uncontrollable mode is stable (Re $\lambda<0$) | Existence of a stabilizing state feedback $u=-Kx$ |
| Detectable | Every unobservable mode is stable | Existence of a convergent observer |

The PBH test restricted to eigenvalues with $\mathrm{Re}\,\lambda\ge0$ checks these properties. For LQR to have a stabilizing solution, $(A,B)$ must be stabilizable and $(A,Q^{1/2})$ detectable. For Kalman filtering, $(A,C)$ must be detectable and $(A,\,G\,W^{1/2})$ stabilizable in the noise-input sense.

**Example.** $A=\mathrm{diag}(-1,2)$, $B=[1,\ 0]^T$: the uncontrollable mode $\lambda=2$ is unstable, so the pair is not stabilizable. Replacing the uncontrollable eigenvalue with $-2$ makes it stabilizable although still not controllable.

---

### Consequences for Control and Estimation Design

#### Pole Placement

For a controllable single-input pair, state feedback $u=-Kx$ can place the closed-loop eigenvalues of $A-BK$ at any desired locations (complex ones in conjugate pairs). Ackermann's formula for the single-input case:

$$K=\begin{bmatrix}0&\cdots&0&1\end{bmatrix}\mathcal{C}^{-1}\,p_d(A)$$

where $p_d$ is the desired characteristic polynomial. Uncontrollable modes keep their open-loop eigenvalues under any feedback, so they cannot be moved.

#### Observer Design

For an observable pair $(A,C)$, the Luenberger observer

$$\dot{\hat x}=A\hat x+Bu+L(y-C\hat x)$$

has error dynamics $\dot e=(A-LC)e$, whose eigenvalues can be placed arbitrarily by choosing $L$. Unobservable modes remain with their open-loop eigenvalues in the estimator.

#### Separation Principle

For LTI systems, the state-feedback gain $K$ and the observer gain $L$ can be designed independently, and the combined closed loop has the union of the eigenvalues of $A-BK$ and $A-LC$. This requires controllability (or stabilizability) of $(A,B)$ and observability (or detectability) of $(A,C)$. The principle does not extend generally to nonlinear systems.

#### Hidden Modes and Internal Stability

A cancellation of an unstable pole by a controller zero produces a transfer function that looks stable while an internal state grows. State-space analysis with the full Kalman decomposition exposes this.

#### Realization Theory

A realization is minimal (smallest possible $n$) if and only if it is both controllable and observable. The minimal order equals the McMillan degree of $G(s)$.

---

### Discrete-Time Systems

For $x[k+1]=A_dx[k]+B_du[k]$, $y[k]=Cx[k]$:

- The same rank tests hold with $\mathcal{C}$ and $\mathcal{O}$ built from $(A_d,B_d)$ and $(A_d,C)$.
- A discrete system is **reachable** iff $\mathrm{rank}\,\mathcal{C}=n$. Controllability to zero is weaker, and a system with nilpotent $A_d$ can be controllable to zero without being reachable.
- Sampling can destroy controllability or observability of a controllable continuous-time system when the sampling period is pathological: for an oscillatory mode $\lambda=\sigma\pm j\omega_d$, trouble can occur when $\omega_d T_s=k\pi$ for a nonzero integer $k$ (a resonance with the sampling frequency). Selecting $T_s<\pi/\omega_{d,\max}$ avoids this for a single sampled input.
- Finite-time observability is related to the **deadbeat observer**, which converges in at most $n$ steps for observable discrete systems.

---

### Nonlinear and Time-Varying Extensions

| Class | Concept |
| --- | --- |
| LTV systems | Controllability from the Gramian $W_c(t_0,t_1)=\int\Phi(t_1,\tau)B(\tau)B(\tau)^T\Phi(t_1,\tau)^Td\tau\succ0$; no simple rank test in general |
| Nonlinear affine systems | Lie-bracket rank condition (Chow-Rashevskii): controllability determined by the span of $g_i$, $[g_i,g_j]$, $[f,g_i]$, and iterated brackets |
| Local linearization | Controllability of the linearization at an equilibrium implies local controllability; the converse can fail (for example, systems whose linearization is uncontrollable but whose nonlinear brackets span the space) |
| Nonlinear observability | Observability rank condition using Lie derivatives of $h$ along $f$: $\mathrm{span}\{dh,\,dL_fh,\,dL_f^2h,\dots\}$ |
| Differential flatness | Sufficient structure for trajectory planning; related to dynamic feedback linearization |

The unicycle or car-like robot is the classic example: its linearization about any equilibrium is uncontrollable, yet the nonlinear system is controllable, because the Lie-bracket of the forward and rotation vector fields generates sideways motion.

---

### Numerical Computation

#### Python Examples

```python
import numpy as np
import control as ct
import scipy.linalg as la

A = np.array([[0.0, 1.0], [-4.0, -0.5]])
B = np.array([[0.0], [1.0]])
C = np.array([[1.0, 0.0]])

Co = ct.ctrb(A, B)
Ob = ct.obsv(A, C)

print("rank(ctrb) =", np.linalg.matrix_rank(Co))
print("rank(obsv) =", np.linalg.matrix_rank(Ob))
print("singular values ctrb:", np.linalg.svd(Co, compute_uv=False))
print("singular values obsv:", np.linalg.svd(Ob, compute_uv=False))

# Infinite-horizon Gramians (A must be Hurwitz)
Wc = la.solve_continuous_lyapunov(A, -B @ B.T)
Wo = la.solve_continuous_lyapunov(A.T, -C.T @ C)
print("eig(Wc):", np.linalg.eigvalsh(Wc))
print("eig(Wo):", np.linalg.eigvalsh(Wo))

# Hankel singular values
hsv = np.sqrt(np.sort(np.linalg.eigvals(Wc @ Wo).real)[::-1])
print("Hankel singular values:", hsv)
```

**Output**



```
rank(ctrb) = 2
rank(obsv) = 2
singular values ctrb: [1.4 0.7]       # approximate values
singular values obsv: [1.0 1.0]       # approximate values
Hankel singular values: [0.4 0.3]     # approximate values
```

[Inference: numerical values shown are illustrative approximations and depend on library version and solver; run the script to obtain exact values.]

#### PBH Test Implementation

```python
def pbh_controllability(A, B, tol=1e-9):
    """Return list of (eigenvalue, is_controllable_mode) for each eigenvalue of A."""
    n = A.shape[0]
    results = []
    for lam in np.linalg.eigvals(A):
        M = np.hstack([lam * np.eye(n) - A, B])
        s = np.linalg.svd(M, compute_uv=False)
        results.append((lam, s[-1] > tol))
    return results

def pbh_observability(A, C, tol=1e-9):
    n = A.shape[0]
    results = []
    for lam in np.linalg.eigvals(A):
        M = np.vstack([lam * np.eye(n) - A, C])
        s = np.linalg.svd(M, compute_uv=False)
        results.append((lam, s[-1] > tol))
    return results
```

The smallest singular value of the PBH matrix at each eigenvalue measures how far that mode is from being uncontrollable or unobservable. The tolerance must be chosen relative to the scaling of $A$, $B$, $C$.

#### Numerical Pitfalls

- The matrix $\mathcal{C}$ becomes ill-conditioned rapidly with $n$ because its columns $A^kB$ align with the dominant eigenvector, so rank tests on the raw matrix can report false rank deficiency for moderate $n$ (often noticeable beyond $n\approx6$ to $10$, depending on the matrix) [Inference: threshold is problem-dependent].
- Prefer staircase (Hessenberg-based) algorithms, as in MATLAB `ctrbf` and `obsvf` or SLICOT routines, and Gramian or PBH-based distance measures.
- Scale states and inputs to comparable magnitudes before testing.
- Distance to uncontrollability can be computed as $\min_{\lambda\in\mathbb{C}}\sigma_{\min}[\lambda I-A\ \ B]$, which provides a quantitative robustness figure.

---

### Degree of Controllability and Observability

Binary tests do not describe practical difficulty. Common quantitative measures:

| Measure | Definition | Interpretation |
| --- | --- | --- |
| Smallest Gramian eigenvalue | $\lambda_{\min}(W_c)$ | Energy to reach the hardest direction |
| Gramian condition number | $\lambda_{\max}/\lambda_{\min}$ | Anisotropy of controllability |
| Trace of inverse Gramian | $\mathrm{tr}(W_c^{-1})$ | Average control energy |
| Distance to uncontrollability | $\min_\lambda\sigma_{\min}[\lambda I-A\ B]$ | Robustness of the property to perturbation |
| Hankel singular values | $\sqrt{\lambda_i(W_cW_o)}$ | Joint importance of each mode |
| PBH modal measure | $\lVert v_i^TB\rVert$ for left eigenvector $v_i$ | Per-mode controllability |

For sensor and actuator placement, these measures are optimized (for example, maximizing $\lambda_{\min}(W_o)$ or $\mathrm{tr}(W_o)$ over candidate sensor sets), often with greedy or convex relaxation methods.

---

### Sensor and Actuator Placement in CPS

#### Procedure

1. Build or identify the state-space model of the plant, using physically meaningful, well-scaled states.
2. Enumerate candidate actuator columns $b_j$ and sensor rows $c_k$ based on feasible hardware locations.
3. Evaluate the PBH modal measures or Gramians for each candidate to see which modes each device reaches.
4. Choose a minimal set that renders all unstable and slow modes controllable and observable with acceptable energy and noise gain.
5. Check robustness to loss of a device (fault tolerance) by recomputing the properties after removing each element.

#### Example: Two-Tank System

For two tanks in series with $A=\begin{bmatrix}-a_1&0\\a_1&-a_2\end{bmatrix}$ and inflow into tank 1 only ($B=[1,\ 0]^T$):

- Controllable if $a_1\ne0$, since the input reaches tank 2 through tank 1.
- Measuring only $h_1$ ($C=[1,\ 0]$) gives $\mathcal{O}=\begin{bmatrix}1&0\\-a_1&0\end{bmatrix}$, rank 1: not observable, because tank 2's level does not affect $h_1$. Measuring $h_2$ ($C=[0,\ 1]$) gives $\mathcal{O}=\begin{bmatrix}0&1\\a_1&-a_2\end{bmatrix}$ with $\det=-a_1\ne0$: observable. The downstream sensor sees the whole chain.

This illustrates a general rule for cascade processes: place sensors downstream of the dynamics to be estimated.

#### Redundancy and Faults

Actuator or sensor failure changes $B$ or $C$ and may destroy a property. Fault-tolerant designs require that $(A,B)$ and $(A,C)$ remain controllable and observable after the loss of any single device in the specified failure set, which can be checked by repeating the rank tests for each reduced configuration.

---

### Process Flow for Verification

```mermaid
flowchart TD
    A[State-space model A, B, C] --> B[Scale states and inputs]
    B --> C[Compute eigenvalues of A]
    C --> D[PBH test per eigenvalue]
    D --> E{All modes controllable?}
    E -- No --> F{Uncontrollable modes stable?}
    F -- Yes --> G[Stabilizable: design continues]
    F -- No --> H[Add or relocate actuators]
    E -- Yes --> I[Controllable]
    A --> J[PBH observability test]
    J --> K{All modes observable?}
    K -- No --> L{Unobservable modes stable?}
    L -- Yes --> M[Detectable: estimator feasible]
    L -- No --> N[Add or relocate sensors]
    K -- Yes --> O[Observable]
    G --> P[Compute Gramians and Hankel values]
    I --> P
    M --> P
    O --> P
    P --> Q{Margins adequate?}
    Q -- No --> R[Redesign placement or scaling]
    Q -- Yes --> S[Proceed to controller and observer design]
```

---

### Summary of Tests

| Test | Controllability | Observability |
| --- | --- | --- |
| Kalman rank | $\mathrm{rank}[B,\ AB,\dots,A^{n-1}B]=n$ | $\mathrm{rank}[C;\ CA;\dots;CA^{n-1}]=n$ |
| PBH | $\mathrm{rank}[\lambda I-A,\ B]=n\ \forall\lambda$ | $\mathrm{rank}[\lambda I-A;\ C]=n\ \forall\lambda$ |
| Gramian | $W_c(t_1)\succ0$ | $W_o(t_1)\succ0$ |
| Modal (diagonal $A$) | Each row of $B$ nonzero | Each column of $C$ nonzero |
| Canonical form | Transformable to controllable form | Transformable to observable form |
| Weaker property | Stabilizable | Detectable |

---

### Common Pitfalls

- **Testing only the transfer function:** pole-zero cancellations hide uncontrollable or unobservable modes that still affect internal states.
- **Trusting rank on an ill-conditioned matrix:** both false positives and false negatives occur; use SVD-based measures and scaling.
- **Confusing controllability with stabilizability:** an uncontrollable stable mode is harmless for stabilization, an uncontrollable unstable mode is fatal.
- **Ignoring repeated eigenvalues with a single input:** a single input cannot control a repeated eigenvalue that has more than one independent eigenvector (geometric multiplicity above 1), since the PBH rank condition fails.
- **Assuming sampling preserves properties:** pathological sampling periods can destroy controllability or observability of an oscillatory mode.
- **Treating the linearization as the final word for nonlinear systems:** a nonlinear system may be controllable although its linearization is not.
- **Overlooking actuator saturation:** controllability in the linear sense assumes unbounded inputs; with bounds, only the null-controllable region (and for unstable $A$, a bounded set) is reachable.
- **Assuming observability implies good estimates:** weak Gramian directions lead to large estimation error under noise.
- **Neglecting parameter uncertainty:** structural zeros in $B$ or $C$ may become small nonzero values in practice, producing a nominally controllable but nearly uncontrollable system.

---

### Conclusion

Controllability and observability determine whether inputs can steer a system's state and whether outputs reveal it. The Kalman rank, PBH, and Gramian tests give complementary answers: rank tests give a yes or no, PBH identifies the offending modes, and Gramians quantify difficulty and underpin balanced model reduction. Duality ties the two properties together, so every design tool for state feedback has an observer counterpart. Stabilizability and detectability are the minimal conditions needed for stabilization and estimation, while minimal realizations are exactly those that are both controllable and observable. In CPS and Industry 4.0 practice, these tools guide actuator and sensor placement, fault-tolerance analysis, digital-twin estimator design, and model reduction, provided that numerical conditioning, sampling effects, saturation, and nonlinearity are taken into account.

**Related Topics**

- State feedback and pole placement (Ackermann, Bass-Gura, robust pole assignment)
- Luenberger observers and the separation principle
- Linear Quadratic Regulator (LQR) and Riccati equations
- Kalman filtering and the LQG controller
- Balanced realization and model order reduction
- Minimal realization algorithms (Ho-Kalman)
- Sensor and actuator placement optimization
- Nonlinear controllability (Lie-bracket conditions) and differential flatness
- Fault detection and isolation using observers
- Structural controllability of networked systems