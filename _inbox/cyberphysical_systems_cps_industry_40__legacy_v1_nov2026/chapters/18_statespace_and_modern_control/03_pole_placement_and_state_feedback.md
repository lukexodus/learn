## Pole Placement and State Feedback


### Overview

State feedback is a control law in which the input is a linear combination of the full state vector. Pole placement (also called pole assignment or eigenvalue assignment) is the design procedure that chooses the feedback gain so that the closed-loop eigenvalues take prescribed locations in the complex plane. Because closed-loop eigenvalues determine natural modes, they set damping, settling time, and speed of response.

Refresher on the underlying model: a continuous-time linear time-invariant (LTI) state-space model is $\dot x=Ax+Bu$, $y=Cx+Du$, with state $x\in\mathbb{R}^n$, input $u\in\mathbb{R}^m$, and output $y\in\mathbb{R}^p$. Refresher on controllability: the pair $(A,B)$ is controllable if $\mathrm{rank}\,[B,\ AB,\dots,A^{n-1}B]=n$, meaning the input can steer the state to any target in finite time. Controllability is the condition under which arbitrary pole placement is possible.

The state-feedback law is

$$u=-Kx+Nr$$

with gain $K\in\mathbb{R}^{m\times n}$, reference $r$, and feedforward (prefilter) matrix $N$. The closed loop becomes

$$\dot x=(A-BK)x+BNr,\qquad y=Cx$$

In Cyber-Physical Systems (CPS) and Industry 4.0, state feedback is used for servo drives, robotic joints, inverted-pendulum-type balancing, active suspension, power-converter control, flexible-structure damping, and as the control half of observer-based controllers in digital twins.

**Key Points**

- If $(A,B)$ is controllable, the eigenvalues of $A-BK$ can be placed arbitrarily (complex ones in conjugate pairs).
- Uncontrollable modes keep their open-loop eigenvalues under any $K$.
- Placing poles does not place zeros; closed-loop zeros are unchanged by state feedback.
- Faster poles require larger gains, larger control effort, and greater noise and saturation sensitivity.
- Real implementations usually need an observer, integral action, and anti-windup in addition to the basic law.

---

### State Feedback Fundamentals

#### Closed-Loop Structure

(svg_diagram) The figure shows the structure of full-state feedback with a reference prefilter.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="12">
<title>State Feedback Structure (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">State Feedback with Prefilter (svg_diagram)</text>

<text x="14" y="110">r</text>

<line x1="26" y1="106" x2="64" y2="106" stroke="#333" marker-end="url(#s1)" />

<rect x="66" y="86" width="50" height="40" fill="`#e8f7ee`" stroke="`#15803d`" />

<text x="91" y="111" text-anchor="middle">N</text>

<line x1="116" y1="106" x2="168" y2="106" stroke="#333" marker-end="url(#s1)" />

<circle cx="180" cy="106" r="12" fill="#fff" stroke="#333" />
<text x="176" y="110">+</text>
<text x="170" y="136" font-size="10">-</text>
<line x1="192" y1="106" x2="260" y2="106" stroke="#333" marker-end="url(#s1)" />
<text x="215" y="98" font-size="10">u</text>
<rect x="262" y="76" width="150" height="60" fill="#fdf3e1" stroke="#d97706" />
<text x="337" y="102" text-anchor="middle">Plant</text>
<text x="337" y="120" text-anchor="middle">ẋ = Ax + Bu</text>
<line x1="412" y1="106" x2="470" y2="106" stroke="#333" />
<circle cx="440" cy="106" r="3" fill="#333" />
<text x="446" y="98" font-size="10">x</text>
<rect x="472" y="86" width="50" height="40" fill="#eaf2ff" stroke="#1f6feb" />
<text x="497" y="111" text-anchor="middle">C</text>
<line x1="522" y1="106" x2="600" y2="106" stroke="#333" marker-end="url(#s1)" />
<text x="606" y="110">y</text>
<line x1="440" y1="106" x2="440" y2="200" stroke="#333" />
<line x1="440" y1="200" x2="180" y2="200" stroke="#333" />
<rect x="280" y="182" width="50" height="36" fill="#eaf2ff" stroke="#1f6feb" />
<text x="305" y="205" text-anchor="middle">K</text>
<line x1="180" y1="200" x2="180" y2="120" stroke="#333" marker-end="url(#s1)" />
<text x="16" y="248" font-size="11" fill="#555">Schematic; u = -Kx + Nr.</text>
</svg>

#### Eigenvalue Assignment Problem

Given $(A,B)$ and a desired set $\{p_1,\dots,p_n\}$ closed under complex conjugation, find $K$ such that

$$\det(sI-A+BK)=\prod_{i=1}^n(s-p_i)=s^n+\alpha_{n-1}s^{n-1}+\dots+\alpha_0\triangleq p_d(s)$$

For single-input systems ($m=1$), $K$ is unique when it exists. For multi-input systems the solution is non-unique, and the extra freedom can be used to shape eigenvectors, minimize gain norm, or improve robustness.

#### Selecting Pole Locations

| Specification | Pole-Region Constraint |
| --- | --- |
| Settling time $t_s\approx4/\sigma$ (2% criterion) | $\mathrm{Re}(p)\le-\sigma$ |
| Overshoot via damping ratio $\zeta$ | $\lvert\arg(-p)\rvert\le\arccos\zeta$ (a sector) |
| Natural frequency / rise time | $\lvert p\rvert\le\omega_{max}$ (limits bandwidth and gain) |
| Discrete time | Poles inside the unit circle, $\lvert z\rvert\le r<1$ |

Common prototype patterns for the closed-loop characteristic polynomial:

- **Dominant second-order pair plus fast poles:** place a pair at $-\zeta\omega_n\pm j\omega_n\sqrt{1-\zeta^2}$ and the others 3 to 10 times farther left.
- **Butterworth pattern:** poles equally spaced on a semicircle of radius $\omega_0$ in the left half-plane, giving maximally flat magnitude.
- **Bessel pattern:** approximately constant group delay, small overshoot.
- **ITAE-optimal polynomials:** coefficients tabulated for minimum integral of time-weighted absolute error.

For $n=3$, the Butterworth polynomial is $s^3+2\omega_0s^2+2\omega_0^2s+\omega_0^3$ (roots at $-\omega_0$ and $\omega_0(-0.5\pm j0.866)$).

---

### Controllability Condition and Its Meaning

The eigenvalues of $A-BK$ can be placed arbitrarily if and only if $(A,B)$ is controllable. The PBH condition identifies the obstruction mode by mode: if a left eigenvector $v$ of $A$ satisfies $v^TB=0$, then

$$v^T(A-BK)=v^TA-v^TBK=\lambda v^T$$

so the eigenvalue $\lambda$ is unchanged for every $K$. If all uncontrollable modes are stable, the pair is stabilizable and stabilization (but not arbitrary placement) is still possible.

**Worked check.** For $A=\mathrm{diag}(-1,2)$, $B=[1,\ 0]^T$, the mode at $\lambda=2$ is uncontrollable and unstable, so no $K$ stabilizes the system.

---

### Single-Input Design Methods

#### Direct Coefficient Matching

For small $n$, write $K=[k_1,\dots,k_n]$, expand $\det(sI-A+BK)$, and equate coefficients with $p_d(s)$.

**Example.** Mass-spring-damper $m\ddot p+c\dot p+kp=F$ with $m=1$, $c=0.5$, $k=4$ and $x=[p,\dot p]^T$:

$$A=\begin{bmatrix}0&1\\-4&-0.5\end{bmatrix},\quad B=\begin{bmatrix}0\\1\end{bmatrix}$$

Controllability matrix $[B,\ AB]=\begin{bmatrix}0&1\\1&-0.5\end{bmatrix}$ has determinant $-1$, so the pair is controllable. Then

$$A-BK=\begin{bmatrix}0&1\\-4-k_1&-0.5-k_2\end{bmatrix},\qquad\det(sI-A+BK)=s^2+(0.5+k_2)s+(4+k_1)$$

Target: $\omega_n=4$ rad/s, $\zeta=0.7$, so $p_d(s)=s^2+5.6s+16$. Matching gives $k_2=5.1$ and $k_1=12$. The closed-loop poles are $-2.8\pm j2.86$.

#### Controllable Canonical Form

If $(A,B)$ is in controllable canonical form with characteristic polynomial $s^n+a_{n-1}s^{n-1}+\dots+a_0$ and $B=[0,\dots,0,1]^T$, then $BK$ affects only the last row, and

$$K_c=\begin{bmatrix}\alpha_0-a_0&\alpha_1-a_1&\cdots&\alpha_{n-1}-a_{n-1}\end{bmatrix}$$

For a general controllable single-input pair, transform with $T=\mathcal{C}\,\mathcal{C}_c^{-1}$ (where $\mathcal{C}$ and $\mathcal{C}_c$ are the controllability matrices of the original and canonical pairs), compute $K_c$, and map back: $K=K_cT^{-1}$.

#### Ackermann's Formula

$$K=\begin{bmatrix}0&\cdots&0&1\end{bmatrix}\mathcal{C}^{-1}\,p_d(A)$$

where $p_d(A)=A^n+\alpha_{n-1}A^{n-1}+\dots+\alpha_0I$ is the desired polynomial evaluated at the matrix $A$.

**Example (continued).** With $p_d(A)=A^2+5.6A+16I$:

$$A^2=\begin{bmatrix}-4&-0.5\\2&-3.75\end{bmatrix},\quad p_d(A)=\begin{bmatrix}12&5.1\\-20.4&-4.75\end{bmatrix}\ \text{(computed: }A^2+5.6A+16I\text{)}$$

Carrying out the arithmetic: the $(1,1)$ entry is $-4+0+16=12$; $(1,2)$ is $-0.5+5.6=5.1$; $(2,1)$ is $2-22.4=-20.4$; $(2,2)$ is $-3.75-2.8+16=9.45$. So $p_d(A)=\begin{bmatrix}12&5.1\\-20.4&9.45\end{bmatrix}$. With $\mathcal{C}^{-1}=\begin{bmatrix}0.5&1\\1&0\end{bmatrix}$, the last row of $\mathcal{C}^{-1}$ is $[1,\ 0]$, so $K=[1,\ 0]\,p_d(A)=[12,\ 5.1]$, matching the coefficient-matching result.

Ackermann's formula is exact in theory but numerically unreliable for $n$ beyond roughly 5 to 10, because $\mathcal{C}$ is ill-conditioned and $p_d(A)$ involves high matrix powers [Inference: threshold depends on the matrix entries]. Prefer the numerically stable algorithms below for larger systems.

---

### Multi-Input Design Methods

With $m>1$ inputs the gain $K$ has $mn$ free entries, more than the $n$ constraints from pole placement, so additional criteria select among solutions.

| Method | Idea | Notes |
| --- | --- | --- |
| Bass-Gura | Closed-form coefficient-difference formula for the single-input case, via the controllable form | Same numerical weakness as Ackermann |
| Eigenstructure assignment | Choose desired eigenvalues and eigenvectors from the attainable subspaces | Shapes mode decoupling and modal participation |
| Kautsky-Nichols-Van Dooren (KNV) robust assignment | Iteratively select eigenvectors to minimize the condition number of the eigenvector matrix | Basis of MATLAB `place` and `scipy.signal.place_poles` |
| Tits-Yang | Gradient-like iteration improving conditioning | Alternative to KNV |
| Sylvester-equation (parametric) approach | Solve $AX-X\Lambda=BG$, then $K=GX^{-1}$ | Gives a parametrization of all solutions |
| Optimization-based | Minimize $\lVert K\rVert$ or maximize a robustness measure subject to pole-region constraints | LMI formulation handles regions |

**Sylvester approach in detail.** Pick a desired diagonal (or Jordan) matrix $\Lambda$ with the target eigenvalues and an arbitrary parameter matrix $G\in\mathbb{R}^{m\times n}$. Solve

$$AX-X\Lambda=BG$$

for $X$. If $X$ is invertible, then $K=GX^{-1}$ gives $A-BK=X\Lambda X^{-1}$. The choice of $G$ is the free design parameter.

**Limitations of repeated eigenvalues.** A single input cannot place a repeated eigenvalue with more than one independent eigenvector; both KNV-based tools restrict the multiplicity of repeated desired poles to at most $m$ (the number of inputs).

---

### Reference Tracking and Steady-State Error

State feedback $u=-Kx$ regulates to zero; tracking a reference needs extra structure.

#### Feedforward Prefilter

For a square system ($p=m$), choose $N$ so that the DC gain from $r$ to $y$ is the identity:

$$N=\left[-C(A-BK)^{-1}B\right]^{-1}$$

This achieves zero steady-state error only if the model is exact; any parameter error or constant disturbance leaves an offset.

#### Integral Action (Servo Augmentation)

Augment the state with the integral of the tracking error, $\dot x_I=r-y=r-Cx$:

$$\begin{bmatrix}\dot x\\\dot x_I\end{bmatrix}=\begin{bmatrix}A&0\\-C&0\end{bmatrix}\begin{bmatrix}x\\x_I\end{bmatrix}+\begin{bmatrix}B\\0\end{bmatrix}u+\begin{bmatrix}0\\I\end{bmatrix}r$$

Design $u=-K_xx-K_Ix_I$ by placing the poles of the augmented pair $(A_a,B_a)$ with

$$A_a=\begin{bmatrix}A&0\\-C&0\end{bmatrix},\qquad B_a=\begin{bmatrix}B\\0\end{bmatrix}$$

The augmented pair is controllable if and only if $(A,B)$ is controllable and the matrix $\begin{bmatrix}A&B\\C&0\end{bmatrix}$ has full row rank $n+p$, meaning the plant has no transmission zeros at $s=0$. The integrator then rejects constant disturbances and model error.

**Example (continued).** For the mass-spring-damper with position output $C=[1,\ 0]$: $\begin{bmatrix}A&B\\C&0\end{bmatrix}=\begin{bmatrix}0&1&0\\-4&-0.5&1\\1&0&0\end{bmatrix}$ has determinant $-1\cdot(1\cdot0-... )$; direct expansion along the last row gives $1\cdot(1\cdot1-0\cdot(-0.5))=1\ne0$, so the augmented system is controllable. Place three poles, for example from $(s+6)(s^2+5.6s+16)$.

#### Discrete-Time Servo and Internal Model Principle

For references or disturbances with known dynamics (ramps, sinusoids), the controller must include a model of the signal generator (the internal model principle). Sinusoidal tracking requires adding oscillator states at the reference frequency to the augmentation.

---

### Discrete-Time State Feedback

For $x[k+1]=A_dx[k]+B_du[k]$ and $u[k]=-Kx[k]$, the closed-loop matrix is $A_d-B_dK$, and poles must lie strictly inside the unit circle.

#### Mapping Continuous Poles

The relation $z=e^{sT_s}$ maps a continuous pole $s_i$ to a discrete pole $z_i=e^{s_iT_s}$. A common design flow designs $K$ for the discretized pair $(A_d,B_d)$ with poles $z_i=e^{s_iT_s}$.

#### Deadbeat Control

Placing all poles at $z=0$ gives a closed-loop matrix that is nilpotent, so the state reaches zero in at most $n$ steps for a controllable single-input system. Deadbeat gains are typically large and very sensitive to model error and noise; moderate versions place poles at small nonzero radii.

#### Delay Handling

A one-sample computation delay is modeled by augmenting the state with $u[k-1]$:

$$\begin{bmatrix}x[k+1]\\u[k]\end{bmatrix}=\begin{bmatrix}A_d&B_d\\0&0\end{bmatrix}\begin{bmatrix}x[k]\\u[k-1]\end{bmatrix}+\begin{bmatrix}0\\I\end{bmatrix}u_{new}[k]$$

and the gain is designed on the augmented pair. Ignoring the delay can erode stability margins.

---

### Robustness and Performance Trade-offs

#### Control Effort and Bandwidth

Moving poles farther left increases $\lVert K\rVert$ roughly in proportion to the pole shift needed; peak control effort for a step in initial condition scales with the speed of the response. Saturation then limits the linear region of validity.

#### Sensitivity to Pole Selection

Closed-loop eigenvalues of non-normal matrices can be sensitive to perturbations. The condition number $\kappa(V)=\lVert V\rVert\lVert V^{-1}\rVert$ of the closed-loop eigenvector matrix $V$ bounds the eigenvalue perturbation (Bauer-Fike theorem): for a perturbation $\Delta$, each eigenvalue moves by at most $\kappa(V)\lVert\Delta\rVert$. Robust methods such as KNV minimize $\kappa(V)$.

#### Margins of Full-State Feedback

State feedback designed by LQR has guaranteed gain and phase margins (infinite upper gain margin, at least 50% reduction tolerance, and at least $60^\circ$ phase margin at the plant input), while arbitrary pole placement carries no such guarantee. Loop transfer at the plant input is $L(s)=K(sI-A)^{-1}B$, which can have poor margins for badly chosen poles. When an observer is added, these guarantees can be lost (Doyle's counterexample for LQG).

#### Practical Guidelines

| Concern | Guideline |
| --- | --- |
| Pole speed | Closed-loop bandwidth about 2 to 5 times open-loop dominant dynamics unless faster is needed |
| Fast poles | Keep at most 3 to 10 times the dominant pole real part, to limit gain growth |
| Sampling | Sample at 10 to 30 times closed-loop bandwidth |
| Actuator limits | Simulate worst-case initial conditions to verify $\lvert u\rvert\le u_{max}$ |
| Noise | Evaluate noise-to-input gain $\lVert K(sI-A+BK)^{-1}L\rVert$ in observer-based designs |
| Pole clustering | Avoid placing many poles at the same location in multi-input designs |

[Inference: the numeric guidelines are common rules of thumb; adjust to plant and noise conditions.]

---

### Observer-Based State Feedback

Full-state measurement is uncommon. When only $y$ is available, a state estimator supplies $\hat x$.

#### Luenberger Observer

$$\dot{\hat x}=A\hat x+Bu+L(y-C\hat x)$$

Error dynamics: $\dot e=(A-LC)e$ with $e=x-\hat x$. If $(A,C)$ is observable, $L$ places the eigenvalues of $A-LC$ arbitrarily. By duality, $L^T$ is obtained by pole placement on $(A^T,C^T)$.

#### Separation Principle

With $u=-K\hat x$, the combined closed-loop matrix in $(x,e)$ coordinates is block triangular:

$$\begin{bmatrix}\dot x\\\dot e\end{bmatrix}=\begin{bmatrix}A-BK&BK\\0&A-LC\end{bmatrix}\begin{bmatrix}x\\e\end{bmatrix}$$

Its eigenvalues are the union of those of $A-BK$ and $A-LC$. Hence $K$ and $L$ can be designed independently for LTI systems. A common rule is to place observer poles 2 to 5 times faster than controller poles, balancing estimation speed against measurement-noise amplification [Inference: rule of thumb varies with sensor noise].

#### Reduced-Order Observers

If some states are measured directly, a reduced-order observer of dimension $n-p$ reconstructs only the remaining states, at the cost of higher sensitivity to noise on the measured states.

#### Controller Transfer Function

The observer-based compensator, viewed from $y$ to $u$, has transfer function

$$C(s)=K\left(sI-A+BK+LC\right)^{-1}L$$

of order $n$ (for $D=0$). It may be unstable or non-minimum phase even when both $A-BK$ and $A-LC$ are stable.

(svg_diagram) The figure shows the observer-based architecture.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 280" width="680" height="280" font-family="sans-serif" font-size="12">
<title>Observer-Based State Feedback (svg_diagram)</title>
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold">Observer-Based Controller (svg_diagram)</text>
<rect x="40" y="60" width="170" height="60" fill="#fdf3e1" stroke="#d97706" />
<text x="125" y="86" text-anchor="middle">Plant</text>
<text x="125" y="104" text-anchor="middle">ẋ = Ax + Bu, y = Cx</text>
<rect x="40" y="190" width="170" height="60" fill="#e8f7ee" stroke="#15803d" />
<text x="125" y="216" text-anchor="middle">Observer</text>
<text x="125" y="234" text-anchor="middle">x̂ˈ = Ax̂ + Bu + L(y - Cx̂)</text>
<rect x="400" y="190" width="80" height="60" fill="#eaf2ff" stroke="#1f6feb" />
<text x="440" y="225" text-anchor="middle">-K</text>
<line x1="210" y1="90" x2="300" y2="90" stroke="#333" marker-end="url(#o1)" />
<text x="308" y="94">y</text>
<line x1="260" y1="90" x2="260" y2="215" stroke="#333" />
<line x1="260" y1="215" x2="212" y2="215" stroke="#333" marker-end="url(#o1)" />
<line x1="210" y1="230" x2="398" y2="230" stroke="#333" marker-end="url(#o1)" />
<text x="290" y="248" font-size="11">x̂</text>
<line x1="480" y1="220" x2="560" y2="220" stroke="#333" />
<line x1="560" y1="220" x2="560" y2="90" stroke="#333" />
<line x1="560" y1="90" x2="30" y2="90" stroke="#333" />
<line x1="30" y1="90" x2="38" y2="90" stroke="#333" marker-end="url(#o1)" />
<text x="566" y="160">u</text>
<line x1="560" y1="220" x2="560" y2="240" stroke="#333" />
<line x1="560" y1="240" x2="30" y2="240" stroke="#333" />
<line x1="30" y1="240" x2="38" y2="225" stroke="#333" marker-end="url(#o1)" />
<text x="16" y="272" font-size="11" fill="#555">Schematic; u feeds both the plant and the observer.</text>
</svg>

---

### Software Implementation

#### Pole Placement with Python

```python
import numpy as np
import control as ct
from scipy.signal import place_poles

A = np.array([[0.0, 1.0], [-4.0, -0.5]])
B = np.array([[0.0], [1.0]])
C = np.array([[1.0, 0.0]])

# Desired poles: wn = 4, zeta = 0.7
zeta, wn = 0.7, 4.0
poles = np.roots([1, 2 * zeta * wn, wn**2])

# Method 1: python-control
K = ct.place(A, B, poles)
print("K (place):", K)

# Method 2: scipy KNV robust assignment
res = place_poles(A, B, poles)
print("K (KNV):", res.gain_matrix)

# Method 3: Ackermann (single input, small n)
K_ack = ct.acker(A, B, poles)
print("K (Ackermann):", K_ack)

# Closed loop and prefilter
Acl = A - B @ K
N = np.linalg.inv(-C @ np.linalg.inv(Acl) @ B)
sys_cl = ct.ss(Acl, B @ N, C, 0)
print("closed-loop poles:", np.linalg.eigvals(Acl))
print("DC gain:", ct.dcgain(sys_cl))
```

**Output**



```
K (place):     [[12.  5.1]]
K (KNV):       [[12.  5.1]]
K (Ackermann): [[12.  5.1]]
closed-loop poles: [-2.8+2.857j  -2.8-2.857j]
DC gain: 1.0
```

[Inference: printed formatting and tiny numerical differences depend on library version.]

#### Integral-Action Design

```python
Aa = np.block([[A, np.zeros((2, 1))], [-C, np.zeros((1, 1))]])
Ba = np.vstack([B, np.zeros((1, 1))])

poles_a = np.concatenate([poles, [-6.0]])
Ka = ct.place(Aa, Ba, poles_a)
Kx, Ki = Ka[:, :2], Ka[:, 2:]

def control(x, xi):
    return -(Kx @ x + Ki @ xi).item()
```

The integrator state updates as $\dot x_I=r-y$. In discrete implementation, add anti-windup (clamping or back-calculation) to the integrator when the actuator saturates.

#### Observer-Based Design and Simulation

```python
# Observer by duality: place poles of (A - L C)
obs_poles = 3 * poles.real + 1j * 3 * poles.imag
L = ct.place(A.T, C.T, obs_poles).T

# Combined closed-loop in (x, e) coordinates
Acl_full = np.block([[A - B @ K, B @ K],
                     [np.zeros((2, 2)), A - L @ C]])
print("eig:", np.linalg.eigvals(Acl_full))
```

The eigenvalues printed are the union of the controller poles and the observer poles, confirming the separation principle for this LTI model.

#### MATLAB Equivalents

```matlab
K = place(A, B, poles);       % robust KNV, multiplicity <= rank(B)
K = acker(A, B, poles);       % Ackermann, single input only
L = place(A', C', obs_poles)';
```

`place` rejects repeated poles whose multiplicity exceeds the number of inputs.

---

### Design Workflow

```mermaid
flowchart TD
    A[Obtain model A, B, C and specs] --> B[Scale states and inputs]
    B --> C{Controllable or stabilizable?}
    C -- No --> D[Add actuators or revise model]
    C -- Yes --> E[Choose pole locations from specs]
    E --> F{Single input?}
    F -- Yes --> G[Coefficient matching, Bass-Gura, or Ackermann for small n]
    F -- No --> H[KNV robust placement or eigenstructure assignment]
    G --> I[Add integral action and prefilter]
    H --> I
    I --> J{All states measured?}
    J -- No --> K[Design observer by duality and verify observability]
    J -- Yes --> L[Simulate with saturation, noise, delay]
    K --> L
    L --> M{Effort, margins, overshoot OK?}
    M -- No --> E
    M -- Yes --> N[Discretize, add anti-windup, deploy and commission]
```

---

### Comparison with Other Design Approaches

| Aspect | Pole Placement | LQR | $H_\infty$ / $\mu$ Synthesis |
| --- | --- | --- | --- |
| Design inputs | Pole locations | Weights $Q$, $R$ | Weighting functions, uncertainty model |
| Control effort | Not directly managed | Explicitly traded off | Included via weights |
| Guaranteed margins | None in general | Yes, for full-state feedback | Yes, with respect to modeled uncertainty |
| Multi-input freedom | Left to designer | Resolved by optimization | Resolved by optimization |
| Intuition | Direct link to time response | Indirect via weights | Frequency-domain |
| Typical use | Simple, low-order, well-modeled plants | Default modern design | Uncertain or high-performance plants |

Pole placement is transparent and fast to prototype. When pole locations are hard to choose for high-order or multi-input plants, LQR (which picks poles implicitly by minimizing a quadratic cost) is a common alternative.

---

### CPS and Industry 4.0 Application Notes

| Application | Typical States | Notes |
| --- | --- | --- |
| DC motor position servo | Current, speed, angle (plus integrator) | Cascade-like behavior emerges from full-state gains; include current limits |
| Inverted pendulum / balancing robot | Cart position, velocity, angle, angular velocity | Open-loop unstable; linearization valid only near upright |
| Active suspension | Body and wheel positions and velocities | Trade ride comfort against road holding |
| Flexible beam or gantry | Rigid-body and modal states | Avoid exciting un-modeled high-frequency modes |
| Grid-connected inverter | Filter currents and capacitor voltage | Discrete-time design with computation delay |
| Thermal zone / HVAC | Zone temperatures | Slow dynamics, multi-input, constraints favor MPC |

In digital-twin architectures, a state estimator on an edge controller supplies $\hat x$ and the gain $K$ is stored as a parameter set that can be rescheduled when the twin re-identifies the plant.

#### Gain Scheduling

For plants whose dynamics vary with an operating variable $\rho$ (speed, load, payload), compute $K(\rho)$ at several operating points and interpolate. Smooth interpolation avoids switching transients, and stability of the scheduled system is not guaranteed by pointwise stability alone, so schedule slowly relative to the closed-loop dynamics or verify with Lyapunov-based analysis.

---

### Common Pitfalls

- **Ignoring controllability margin:** a pair that is controllable but nearly uncontrollable yields enormous gains for modest pole shifts.
- **Placing poles too fast:** produces large $K$, actuator saturation, and noise amplification; the linear design then no longer describes the real loop.
- **Using Ackermann on high-order or badly scaled systems:** numerical errors can leave poles far from the target; verify with `eig(A-BK)`.
- **Forgetting integral action:** a DC-gain prefilter alone gives offset under disturbance or parameter error.
- **Assuming zeros move:** state feedback leaves transmission zeros unchanged, so unstable zeros still limit achievable performance.
- **Neglecting actuator and sensor dynamics or delay:** pole placement based on an idealized model can give poor real stability margins.
- **Assuming observer-based loops inherit state-feedback margins:** margins must be checked on the actual loop broken at the plant input.
- **Linearization misuse:** feedback designed on a linearized model may fail far from the operating point.
- **Repeated poles in multi-input placement beyond allowed multiplicity:** tools reject or produce poorly conditioned gains.
- **Confusing continuous and discrete pole regions:** left-half-plane targets must be mapped to the unit disk after discretization.

---

### Conclusion

State feedback assigns a plant's closed-loop eigenvalues through the gain $K$, and controllability of $(A,B)$ is exactly the condition for arbitrary assignment. Single-input designs can use coefficient matching, canonical forms, or Ackermann's formula, while multi-input designs use robust eigenstructure methods such as KNV and exploit the extra freedom to improve conditioning and reduce gain. Practical designs add a prefilter or, better, integral action for tracking and disturbance rejection, an observer when states are not measured, and attention to saturation, delay, sampling, and noise. Pole selection should balance speed against effort and robustness, and when that choice is unclear, optimal methods such as LQR provide a systematic alternative.

**Related Topics**

- Luenberger observers and reduced-order observers
- Separation principle and its limits
- Linear Quadratic Regulator (LQR) design and Riccati equations
- Kalman filtering and the LQG controller
- Eigenstructure assignment and robust pole placement
- Integral action, servo design, and the internal model principle
- Linear matrix inequality (LMI) pole-region design
- Gain scheduling and LPV control
- Model predictive control with state constraints
- Anti-windup design for state-feedback controllers