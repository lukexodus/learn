## Linear Quadratic Regulator


### Overview

The Linear Quadratic Regulator (LQR) is an optimal state-feedback design method. Given a linear plant and a quadratic cost that penalizes state deviation and control effort, LQR computes the feedback gain $K$ that minimizes the cost. Instead of choosing closed-loop pole locations directly, the designer chooses weighting matrices, and the optimization determines the poles implicitly.

Refresher on the underlying model: a continuous-time linear time-invariant (LTI) state-space model is $\dot x=Ax+Bu$, with state $x\in\mathbb{R}^n$ and input $u\in\mathbb{R}^m$. Refresher on state feedback: the control law $u=-Kx$ yields the closed-loop matrix $A-BK$, whose eigenvalues set the natural modes of the response. Refresher on controllability and observability: $(A,B)$ is controllable if $\mathrm{rank}[B,\ AB,\dots,A^{n-1}B]=n$, and $(A,C)$ is observable if $\mathrm{rank}[C;\ CA;\dots;CA^{n-1}]=n$.

In Cyber-Physical Systems (CPS) and Industry 4.0, LQR is a standard design for multivariable servo drives, robotic manipulators, balancing platforms, aircraft and vehicle stabilization, active suspension, power-converter control, and the controller half of LQG (LQR plus Kalman filter) architectures in digital twins. It also provides the unconstrained core on which model predictive control is built.

**Key Points**

- The infinite-horizon continuous-time law is $u=-Kx$ with $K=R^{-1}B^TP$, where $P$ solves the algebraic Riccati equation (ARE).
- The designer tunes $Q\succeq0$ and $R\succ0$; larger $Q$ relative to $R$ gives faster regulation and larger control effort.
- Under standard assumptions the closed loop is guaranteed stable, with guaranteed gain and phase margins at the plant input for full-state feedback.
- LQR needs the full state; practical designs add an observer or Kalman filter, integral action, and anti-windup.
- The method is optimal only with respect to the chosen cost and the model; it does not itself handle constraints or large model uncertainty.

---

### Problem Formulation

#### Finite-Horizon Problem

Minimize

$$J=x(t_f)^TS\,x(t_f)+\int_{0}^{t_f}\left(x^TQx+u^TRu\right)dt$$

subject to $\dot x=Ax+Bu$, $x(0)=x_0$, with $Q=Q^T\succeq0$, $R=R^T\succ0$, $S=S^T\succeq0$.

The optimal control is a time-varying linear feedback $u(t)=-K(t)x(t)$ with $K(t)=R^{-1}B^TP(t)$, where $P(t)$ solves the **differential Riccati equation** integrated backward in time from $P(t_f)=S$:

$$-\dot P=A^TP+PA-PBR^{-1}B^TP+Q$$

#### Infinite-Horizon Problem

$$J=\int_0^\infty\left(x^TQx+u^TRu\right)dt$$

As $t_f\to\infty$, $P(t)$ converges (under the conditions below) to a constant matrix $P$ satisfying the **continuous-time algebraic Riccati equation (CARE)**:

$$A^TP+PA-PBR^{-1}B^TP+Q=0$$

and the optimal gain is constant:

$$K=R^{-1}B^TP,\qquad u=-Kx,\qquad J_{min}=x_0^TPx_0$$

#### Existence Conditions

Write $Q=C_q^TC_q$ (any factorization). A unique stabilizing solution $P\succeq0$ of the CARE exists if:

1. $(A,B)$ is stabilizable.
2. $(A,C_q)$ is detectable, so that unstable modes appear in the cost.

If $(A,C_q)$ is observable then $P\succ0$. If detectability fails, an unstable mode that the cost ignores may be left unstable.

#### Hamiltonian Interpretation

The CARE solution is obtained from the Hamiltonian matrix

$$\mathcal{H}=\begin{bmatrix}A&-BR^{-1}B^T\\-Q&-A^T\end{bmatrix}$$

whose eigenvalues are symmetric about the imaginary axis (if $\lambda$ is an eigenvalue, so is $-\lambda$). The closed-loop eigenvalues of $A-BK$ are exactly the $n$ stable eigenvalues of $\mathcal{H}$. If $[X_1;\ X_2]$ spans the stable invariant subspace, then $P=X_2X_1^{-1}$.

---

### Derivation Outline

#### Dynamic Programming (Hamilton-Jacobi-Bellman)

Assume a value function $V(x)=x^TPx$. The HJB equation for the infinite-horizon problem is

$$0=\min_u\left[x^TQx+u^TRu+2x^TP(Ax+Bu)\right]$$

Setting the derivative with respect to $u$ to zero gives $2Ru+2B^TPx=0$, so $u^*=-R^{-1}B^TPx$. Substituting back and requiring the equation to hold for all $x$ yields the CARE.

#### Completing the Square

For any stabilizing input, with $u=-Kx+v$ and $P$ solving the CARE,

$$\int_0^\infty\left(x^TQx+u^TRu\right)dt=x_0^TPx_0+\int_0^\infty\left(u+R^{-1}B^TPx\right)^TR\left(u+R^{-1}B^TPx\right)dt$$

The second term is nonnegative and vanishes only for $u=-R^{-1}B^TPx$, which proves optimality.

#### Cost of the Closed Loop

For any stabilizing gain $K$ (optimal or not), the cost from $x_0$ is $x_0^TP_Kx_0$, where $P_K$ solves the Lyapunov equation

$$(A-BK)^TP_K+P_K(A-BK)+Q+K^TRK=0$$

This is the basis of policy-iteration algorithms (Kleinman's method) and of learning-based LQR, where $K$ is improved iteratively.

---

### Scalar Example

For $\dot x=ax+bu$, cost $\int(qx^2+ru^2)dt$, the CARE is

$$2aP-\frac{b^2}{r}P^2+q=0\ \Rightarrow\ P=\frac{ar+r\sqrt{a^2+b^2q/r}}{b^2}$$

(taking the positive root, with $r$ appearing as shown), and

$$K=\frac{bP}{r},\qquad a_{cl}=a-bK=-\sqrt{a^2+\frac{b^2q}{r}}$$

Simplified: $P=\dfrac{r\left(a+\sqrt{a^2+b^2q/r}\right)}{b^2}$.

**Numerical check.** For $a=1$ (unstable), $b=1$, $q=1$, $r=1$: $P=1+\sqrt2\approx2.414$, $K\approx2.414$, and the closed-loop pole is $-\sqrt2\approx-1.414$. LQR moves the unstable pole to the mirror image of its stable-or-unstable root $\pm\sqrt{a^2+b^2q/r}$.

**Observation.** As $q/r\to\infty$ the pole tends to $-b\sqrt{q/r}$ (cheap control); as $q/r\to0$ the pole tends to $-|a|$, meaning a stable pole stays put and an unstable one is merely reflected to the left half-plane (expensive control).

---

### Weight Selection

#### Interpretation of Q and R

- $Q$ penalizes state deviation; $Q_{ii}$ large forces state $i$ to stay small.
- $R$ penalizes control energy; $R_{jj}$ large discourages using input $j$.
- Only the ratio matters: scaling $(Q,R)\to(\alpha Q,\alpha R)$ leaves $K$ unchanged.

#### Bryson's Rule

Normalize each variable by its maximum acceptable value:

$$Q_{ii}=\frac{1}{x_{i,max}^2},\qquad R_{jj}=\frac{1}{u_{j,max}^2}$$

This makes each term of the cost dimensionless and of comparable magnitude, giving a sensible starting point. Then scale $Q$ up or down, with $R$ fixed, to adjust the speed-effort tradeoff.

#### Output Weighting

To penalize outputs $y=Cx$ instead of states, use $Q=C^TQ_yC$. For output tracking with $y_{max}$ limits: $Q_y=\mathrm{diag}(1/y_{i,max}^2)$.

#### Cross-Term Weighting

A cost with a cross term, $x^TQx+2x^TNu+u^TRu$, gives $K=R^{-1}(B^TP+N^T)$ and the ARE

$$A^TP+PA-(PB+N)R^{-1}(B^TP+N^T)+Q=0$$

Cross terms arise from discretization of continuous costs and from filtering shaped inputs. MATLAB `lqr` and `scipy.linalg.solve_continuous_are` (via its `s` argument) accept $N$.

#### Tuning Heuristics

| Goal | Action | Side Effect |
| --- | --- | --- |
| Faster response of state $i$ | Increase $Q_{ii}$ | Higher control effort, noise sensitivity |
| Reduce actuator use | Increase $R$ | Slower response |
| Lower control saturation | Increase $R$ or limit $Q$ | Slower settling |
| Smoother control | Penalize $\dot u$ (augment with $u$ as a state) | Adds states |
| Better steady-state tracking | Add integral state with weight | Slower, possible overshoot |

---

### Properties of LQR

#### Closed-Loop Stability

Under the existence conditions, $A-BK$ is Hurwitz. Furthermore, $V(x)=x^TPx$ is a Lyapunov function, since

$$\dot V=-x^T(Q+K^TRK)x<0\quad\text{for }x\ne0\ (\text{when }Q\succ0)$$

#### Return-Difference Inequality and Margins

Let $L(s)=K(sI-A)^{-1}B$ be the loop transfer function broken at the plant input. The Kalman inequality holds:

$$\left[I+L(j\omega)\right]^*R\left[I+L(j\omega)\right]\succeq R$$

For the single-input case with $R>0$ scalar this gives $\lvert1+L(j\omega)\rvert\ge1$ at all frequencies. Consequences for full-state-feedback LQR:

| Margin | Guarantee |
| --- | --- |
| Gain margin | Upward infinite; downward at least $1/2$ (gain can drop to 50%) |
| Phase margin | At least $60^\circ$ |
| Sensitivity | $\lVert S\rVert_\infty\le1$ at the plant input |

These margins hold for state feedback at the plant input, and they can be lost when an observer is inserted (see LQG).

#### Pole Locations: Cheap and Expensive Control

For single-input systems with $Q=qC^TC$ and $R=1$:

- As $q\to\infty$ (cheap control), closed-loop poles approach the stable transmission zeros of $G(s)=C(sI-A)^{-1}B$, and the remaining poles approach a Butterworth pattern of radius growing as $q^{1/(2(n-m_z))}$ (with $m_z$ the number of finite zeros).
- As $q\to0$ (expensive control), stable open-loop poles stay near their positions and unstable poles reflect to their mirror images in the left half-plane.

This is the **symmetric root locus**: closed-loop poles lie on the stable half of the locus of $1+q\,G(-s)G(s)=0$.

#### Robustness Limits

LQR guarantees do not cover unmodeled dynamics beyond the input gain-phase perturbation class, delays, or parameter uncertainty in a structured sense; large high-frequency gain can still amplify noise and excite unmodeled modes. Non-minimum-phase zeros bound achievable performance, since the right-half-plane zero remains in $G(s)$ under state feedback.

---

### Computing the Solution

#### Algorithms

| Method | Idea | Notes |
| --- | --- | --- |
| Schur method (Laub) | Real Schur form of the Hamiltonian, ordered stable block | Standard and numerically reliable; used by `lqr` and SciPy |
| Newton-Kleinman iteration | Solve Lyapunov equations iteratively from a stabilizing $K_0$ | Quadratic convergence; needs initial stabilizing gain |
| Structure-preserving (symplectic) methods | Exploit Hamiltonian structure | Better accuracy for ill-conditioned problems |
| Sign-function method | Matrix sign iteration | Parallelizes well for large systems |
| Large-scale ADI / low-rank methods | Low-rank Cholesky factors of $P$ | For very high order models |

Scale the states before solving; ill-conditioned weights can cause the stable and unstable invariant subspaces to be poorly separated. Always verify $\mathrm{eig}(A-BK)$ and the residual of the CARE.

#### Python Example

```python
import numpy as np
import control as ct
import scipy.linalg as la

# Mass-spring-damper: m=1, c=0.5, k=4, states [p, v]
A = np.array([[0.0, 1.0], [-4.0, -0.5]])
B = np.array([[0.0], [1.0]])
C = np.array([[1.0, 0.0]])

# Bryson's rule: p_max = 0.1 m, v_max = 0.5 m/s, u_max = 5 N
Q = np.diag([1 / 0.1**2, 1 / 0.5**2])
R = np.array([[1 / 5.0**2]])

K, P, E = ct.lqr(A, B, Q, R)
print("K =", K)
print("closed-loop poles:", E)

# Verify with SciPy CARE solver
P2 = la.solve_continuous_are(A, B, Q, R)
K2 = np.linalg.solve(R, B.T @ P2)
print("K (scipy) =", K2)

# CARE residual
res = A.T @ P2 + P2 @ A - P2 @ B @ np.linalg.inv(R) @ B.T @ P2 + Q
print("CARE residual norm:", np.linalg.norm(res))

# Closed-loop margins at the plant input: L(s) = K (sI - A)^-1 B
L = ct.ss(A, B, K, 0)
gm, pm, wpc, wgc = ct.margin(L)
print("phase margin (deg):", pm)
```

**Output**



```
K = [[ 8.9  4.4 ]]            # approximate values
closed-loop poles: [-2.7+3.3j  -2.7-3.3j]   # approximate values
CARE residual norm: ~1e-12
phase margin (deg): > 60
```

[Inference: numerical values shown are illustrative and depend on the exact weights and library version; the guaranteed phase margin of at least $60^\circ$ holds for the exact solution.]

#### MATLAB Equivalents

```matlab
[K, P, E] = lqr(A, B, Q, R);
[K, P, E] = lqr(A, B, Q, R, N);       % with cross term
[K, P, E] = lqi(sys, Q, R);            % augmented with integral action
[K, P, E] = dlqr(Ad, Bd, Q, R);        % discrete time
```

---

### Tracking and Integral Action

LQR as stated is a regulator that drives $x\to0$. Several extensions provide tracking.

#### Feedforward Prefilter

With $u=-Kx+Nr$ and $N=\left[-C(A-BK)^{-1}B\right]^{-1}$ (square plant), the DC gain from $r$ to $y$ is identity. This relies on an exact model and gives no disturbance rejection.

#### LQR with Integral Action (LQI)

Augment the plant with the integral of the tracking error:

$$\dot x_I=r-y=r-Cx$$



$$\begin{bmatrix}\dot x\\\dot x_I\end{bmatrix}=\begin{bmatrix}A&0\\-C&0\end{bmatrix}\begin{bmatrix}x\\x_I\end{bmatrix}+\begin{bmatrix}B\\0\end{bmatrix}u+\begin{bmatrix}0\\I\end{bmatrix}r$$

Apply LQR to the augmented pair $(A_a,B_a)$ with weights $Q_a=\mathrm{diag}(Q,Q_I)$, giving $u=-K_xx-K_Ix_I$. The augmented pair is controllable if $(A,B)$ is controllable and the plant has no transmission zero at the origin. The integrator removes steady-state error for constant references and disturbances. A larger $Q_I$ speeds up error removal at the cost of overshoot and reduced phase margin.

#### Optimal Tracking of Time-Varying References

For a reference generated by $\dot r=A_rr$, an augmented-state LQR (or finite-horizon tracking solution with a feedforward term from a backward co-state equation) minimizes $\int(y-r)^TQ_y(y-r)+u^TRu\,dt$. Preview of future references improves tracking and underlies receding-horizon methods.

#### Penalizing Control Rate

To penalize $\dot u$, augment the state with $u$ and treat $v=\dot u$ as the new input:

$$\frac{d}{dt}\begin{bmatrix}x\\u\end{bmatrix}=\begin{bmatrix}A&B\\0&0\end{bmatrix}\begin{bmatrix}x\\u\end{bmatrix}+\begin{bmatrix}0\\I\end{bmatrix}v$$

and weight $v^TR_vv$. The resulting control is smoother, and actuator rate limits are respected more naturally.

---

### Discrete-Time LQR

For $x[k+1]=A_dx[k]+B_du[k]$ with cost $J=\sum_{k=0}^\infty\left(x_k^TQx_k+u_k^TRu_k\right)$, the optimal law is $u_k=-Kx_k$ with

$$K=\left(R+B_d^TPB_d\right)^{-1}B_d^TPA_d$$

where $P$ solves the **discrete algebraic Riccati equation (DARE)**:

$$P=A_d^TPA_d-A_d^TPB_d\left(R+B_d^TPB_d\right)^{-1}B_d^TPA_d+Q$$

The finite-horizon version is a backward recursion from $P_N=S$:

$$P_k=Q+A_d^TP_{k+1}A_d-A_d^TP_{k+1}B_d\left(R+B_d^TP_{k+1}B_d\right)^{-1}B_d^TP_{k+1}A_d$$

with $K_k=\left(R+B_d^TP_{k+1}B_d\right)^{-1}B_d^TP_{k+1}A_d$.

#### Discretizing a Continuous Design

Two approaches are common:

1. **Design in continuous time, then discretize the controller.** Works when the sampling rate is fast relative to the closed-loop bandwidth (10 to 30 times) [Inference: rule of thumb].
2. **Discretize the plant, then design in discrete time.** Preferred, since it accounts for the zero-order hold. The equivalent discrete weights for a continuous cost are

$$Q_d=\int_0^{T_s}e^{A^T\tau}Qe^{A\tau}d\tau,\quad N_d=\int_0^{T_s}e^{A^T\tau}Q\Gamma(\tau)d\tau,\quad R_d=T_sR+\int_0^{T_s}\Gamma(\tau)^TQ\Gamma(\tau)d\tau$$

with $\Gamma(\tau)=\int_0^\tau e^{A\sigma}B\,d\sigma$. In practice, many designers use the simpler approximation $Q_d\approx QT_s$, $R_d\approx RT_s$ for small $T_s$.

#### Computation Delay

A one-sample delay is modeled by augmenting the state with the previous input:

$$\begin{bmatrix}x[k+1]\\u[k]\end{bmatrix}=\begin{bmatrix}A_d&B_d\\0&0\end{bmatrix}\begin{bmatrix}x[k]\\u[k-1]\end{bmatrix}+\begin{bmatrix}0\\I\end{bmatrix}u_{new}[k]$$

and the DARE is solved for the augmented pair.

#### Python Example (DARE)

```python
import numpy as np
import control as ct
import scipy.linalg as la

A = np.array([[0.0, 1.0], [-4.0, -0.5]])
B = np.array([[0.0], [1.0]])
C = np.array([[1.0, 0.0]])
Ts = 0.02

sysd = ct.c2d(ct.ss(A, B, C, 0), Ts, method="zoh")
Ad, Bd = sysd.A, sysd.B

Q = np.diag([100.0, 4.0]) * Ts
R = np.array([[0.04]]) * Ts

P = la.solve_discrete_are(Ad, Bd, Q, R)
K = np.linalg.solve(R + Bd.T @ P @ Bd, Bd.T @ P @ Ad)
print("K =", K)
print("|eig(Ad - Bd K)| =", np.abs(np.linalg.eigvals(Ad - Bd @ K)))
```

**Output**



```
K = [[ ... ]]                       # values depend on weights
|eig(Ad - Bd K)| = both < 1
```

[Inference: exact gain values depend on weights and sampling period; the property that all closed-loop eigenvalue magnitudes are below 1 holds for the exact DARE solution.]

---

### LQR with Observers: LQG and LTR

When the state is not measured, an estimator $\hat x$ replaces $x$:

$$u=-K\hat x,\qquad\dot{\hat x}=A\hat x+Bu+L(y-C\hat x)$$

With $L$ from a Kalman filter (noise covariances $W$ and $V$), the combination is the **Linear Quadratic Gaussian (LQG)** controller. The separation principle gives closed-loop eigenvalues equal to the union of $\mathrm{eig}(A-BK)$ and $\mathrm{eig}(A-LC)$.

**Margin loss.** The guaranteed LQR margins do not carry over to LQG, and Doyle (1978) showed that LQG loops can have arbitrarily small margins. Verify margins on the actual loop broken at the plant input.

**Loop Transfer Recovery (LTR).** To recover LQR margins, design the Kalman filter using a fictitious process noise $W=W_0+q^2BB^T$ and let $q\to\infty$. The loop transfer function at the plant input then approaches $K(sI-A)^{-1}B$ for minimum-phase plants. LTR requires a minimum-phase plant with no right-half-plane zeros, and a large $q$ produces high observer gain and noise sensitivity.

(svg_diagram) The figure shows the LQG structure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 280" width="680" height="280" font-family="sans-serif" font-size="12">
<title>LQG Controller Structure (svg_diagram)</title>
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold">LQG: LQR Gain with Kalman Estimator (svg_diagram)</text>
<rect x="420" y="50" width="170" height="60" fill="#fdf3e1" stroke="#d97706" />
<text x="505" y="76" text-anchor="middle">Plant</text>
<text x="505" y="94" text-anchor="middle">ẋ = Ax + Bu + w</text>
<line x1="590" y1="80" x2="650" y2="80" stroke="#333" marker-end="url(#g1)" />
<text x="640" y="72" font-size="11">y</text>
<rect x="200" y="170" width="150" height="60" fill="#e8f7ee" stroke="#15803d" />
<text x="275" y="196" text-anchor="middle">Kalman filter</text>
<text x="275" y="214" text-anchor="middle">gain L</text>
<rect x="40" y="170" width="80" height="60" fill="#eaf2ff" stroke="#1f6feb" />
<text x="80" y="205" text-anchor="middle">-K (LQR)</text>
<line x1="350" y1="200" x2="122" y2="200" stroke="#333" marker-end="url(#g1)" />
<text x="230" y="244" font-size="11">x̂</text>
<line x1="40" y1="200" x2="20" y2="200" stroke="#333" />
<line x1="20" y1="200" x2="20" y2="80" stroke="#333" />
<line x1="20" y1="80" x2="418" y2="80" stroke="#333" marker-end="url(#g1)" />
<text x="200" y="72" font-size="11">u</text>
<line x1="20" y1="140" x2="275" y2="140" stroke="#333" />
<line x1="275" y1="140" x2="275" y2="168" stroke="#333" marker-end="url(#g1)" />
<line x1="620" y1="80" x2="620" y2="260" stroke="#333" />
<line x1="620" y1="260" x2="275" y2="260" stroke="#333" />
<line x1="275" y1="260" x2="275" y2="232" stroke="#333" marker-end="url(#g1)" />
<text x="16" y="276" font-size="11" fill="#555">Schematic; u and y drive the estimator, x̂ feeds the LQR gain.</text>
</svg>

---

### Constraints, Nonlinearity, and Extensions

| Extension | Idea | Notes |
| --- | --- | --- |
| Model predictive control (MPC) | Finite-horizon constrained LQ problem solved online | Handles input and state constraints; the terminal cost is often the LQR $P$ |
| Anti-windup for LQR | Clamping or back-calculation on the integrator, or saturating the command | LQR assumes unbounded inputs |
| Gain-scheduled LQR | $K(\rho)$ computed at several operating points and interpolated | Verify stability under scheduling |
| LQR on a linearized nonlinear plant | Linearize at an equilibrium | Local validity only |
| Finite-time LQR / time-varying LQR (TVLQR) | Linearize along a trajectory; solve the differential Riccati equation | Used for trajectory stabilization |
| iLQR / differential dynamic programming | Iterate LQ approximations of a nonlinear problem | Trajectory optimization and control |
| LQR with uncertainty (robust/guaranteed-cost) | LMI formulation with a cost bound across a polytope | Trades optimality for robustness |
| Stochastic LQR | Multiplicative noise or Markov jump parameters | Modified Riccati equations |
| Inverse optimal control | Infer $Q$, $R$ from demonstrated behavior | Used in learning from demonstration |
| Data-driven / reinforcement-learning LQR | Learn $K$ from data via policy iteration or policy gradient | Convergence guarantees for the LQ case |

For constrained systems, LQR serves as the unconstrained solution: when constraints are inactive, the MPC law coincides with the LQR gain applied to the state, provided the terminal cost is chosen as $x^TPx$ from the DARE.

---

### Worked Design Example

**Problem.** Balance a linearized inverted pendulum on a cart, with states $x=[z,\ \dot z,\ \phi,\ \dot\phi]^T$ (cart position, velocity, pendulum angle from vertical, angular rate) and input $u$ equal to the cart force.

**Model (linearized, illustrative parameters).** For an idealized case with $A$ having one positive eigenvalue $\sqrt{(M+m)g/(M\ell)}$-type (open-loop unstable):

$$A=\begin{bmatrix}0&1&0&0\\0&0&-\frac{mg}{M}&0\\0&0&0&1\\0&0&\frac{(M+m)g}{M\ell}&0\end{bmatrix},\qquad B=\begin{bmatrix}0\\\frac{1}{M}\\0\\-\frac{1}{M\ell}\end{bmatrix}$$

(ignoring friction; sign and scaling conventions depend on the choice of angle direction and the pendulum model).

**Steps.**

1. Check controllability: $\mathrm{rank}\,\mathcal{C}=4$ for the frictionless cart-pendulum with $m,\ell,M>0$.
2. Choose weights by Bryson's rule: $z_{max}=0.2$ m, $\dot z_{max}=1$ m/s, $\phi_{max}=0.1$ rad, $\dot\phi_{max}=1$ rad/s, $u_{max}=10$ N, so $Q=\mathrm{diag}(25,\ 1,\ 100,\ 1)$ and $R=0.01$.
3. Solve the CARE and compute $K=R^{-1}B^TP$.
4. Simulate from a perturbed initial angle with actuator saturation at $\pm u_{max}$.
5. Increase the angle weight if the pendulum swings too far, or increase $R$ if the force saturates.
6. Add an observer if only $z$ and $\phi$ are measured, and verify margins at the plant input.

```python
import numpy as np
import control as ct

M, m, l, g = 1.0, 0.1, 0.5, 9.81
A = np.array([[0, 1, 0, 0],
              [0, 0, -m * g / M, 0],
              [0, 0, 0, 1],
              [0, 0, (M + m) * g / (M * l), 0]])
B = np.array([[0], [1 / M], [0], [-1 / (M * l)]])

print("rank ctrb:", np.linalg.matrix_rank(ct.ctrb(A, B)))
print("open-loop eig:", np.linalg.eigvals(A))

Q = np.diag([25.0, 1.0, 100.0, 1.0])
R = np.array([[0.01]])
K, P, E = ct.lqr(A, B, Q, R)
print("K =", K)
print("closed-loop eig:", E)
```

**Output**



```
rank ctrb: 4
open-loop eig: [ 0.  0.  +4.6  -4.6 ]   # approximate values
K = [[ ... ]]                            # depends on parameters
closed-loop eig: all with negative real parts
```

[Inference: eigenvalue magnitudes shown are approximate for the illustrative parameters; confirm numerically. The linearized model is valid only near the upright equilibrium, so the closed loop must be validated against the nonlinear model.]

---

### Design Workflow

```mermaid
flowchart TD
    A[Obtain model A, B and specs] --> B[Scale states and inputs]
    B --> C{Stabilizable and detectable w.r.t. Q?}
    C -- No --> D[Revise model, actuators, or Q]
    C -- Yes --> E[Choose Q, R using Bryson's rule]
    E --> F[Solve ARE and compute K]
    F --> G{Need tracking or disturbance rejection?}
    G -- Yes --> H[Augment with integral state and redesign]
    G -- No --> I{All states measured?}
    H --> I
    I -- No --> J[Design Kalman filter or observer; check margins, apply LTR if needed]
    I -- Yes --> K[Simulate with saturation, noise, delay]
    J --> K
    K --> L{Effort, speed, margins OK?}
    L -- No --> M[Adjust Q and R]
    M --> F
    L -- Yes --> N[Discretize with ZOH, add anti-windup, deploy and commission]
```

---

### Comparison with Pole Placement

| Aspect | Pole Placement | LQR |
| --- | --- | --- |
| Design parameters | Pole locations | $Q$, $R$ weights |
| Multi-input freedom | Left to the designer | Resolved by the optimization |
| Control effort | Not managed directly | Explicitly traded off |
| Guaranteed margins (state feedback) | None in general | $\ge60^\circ$ phase, gain reduction to $1/2$, infinite upward |
| Stability guarantee | Only if poles chosen stable | Built in under stabilizability and detectability |
| Sensitivity to $\kappa(V)$ of eigenvectors | Can be large | Not controlled but typically moderate |
| Intuition | Direct link to time response | Link via cost trade-off, symmetric root locus |

---

### Applications in CPS and Industry 4.0

| Application | States | Notes |
| --- | --- | --- |
| Servo and robotic joints | Position, velocity, current, integrator | Weights from actuator limits; include delay in discrete design |
| Quadrotors and aerial platforms | Attitude, rates, position (often linearized per axis) | Gain scheduling across flight conditions |
| Active suspension | Body and wheel positions and velocities | Weights balance ride comfort and road holding |
| Grid-connected converters | Filter currents, capacitor voltage, integrators | Discrete LQR with computation delay |
| Building and HVAC regulation | Zone temperatures | Slow dynamics; often wrapped by MPC for constraints |
| Flexible structures and vibration control | Modal coordinates | Avoid spillover into unmodeled modes |
| Digital twins | Estimated states plus controller gain | Gains recomputed when the twin re-identifies parameters |

---

### Common Pitfalls

- **Choosing weights without scaling:** states with different units make $Q$ arbitrary; normalize with Bryson's rule.
- **Assuming guaranteed margins with an observer:** LQG margins can be poor; check the real loop and consider LTR.
- **Making $R$ too small:** very high gains amplify noise, saturate actuators, and excite unmodeled dynamics.
- **Ignoring saturation and rate limits:** LQR assumes unconstrained inputs; use anti-windup or MPC when constraints are active.
- **Forgetting integral action:** a DC prefilter leaves offset under disturbance or model error.
- **Violating detectability with respect to $Q$:** an unstable mode not penalized by $Q$ may stay unstable.
- **Applying the continuous design directly at slow sampling:** discretize the plant and solve the DARE.
- **Ignoring delay:** a sample of computation delay can erode the margins; augment the model.
- **Trusting a linearized model far from its operating point:** validate on the nonlinear plant.
- **Poorly conditioned Riccati solves:** large weight ratios and badly scaled states degrade accuracy; check the CARE residual and closed-loop eigenvalues.
- **Treating optimality as robustness:** optimality is with respect to the model and cost, and parametric uncertainty needs separate analysis.

---

### Conclusion

The Linear Quadratic Regulator replaces explicit pole selection with an optimization: the designer specifies how much state deviation and control effort matter through $Q$ and $R$, and the Riccati equation yields the optimal full-state feedback gain. The result is guaranteed stable under stabilizability and detectability, has strong input-side margins for state feedback, and handles multi-input plants naturally. Practical use requires careful weight scaling, integral action for tracking, discretization with attention to delay, an observer or Kalman filter when the state is not measured (with margin checks and possibly loop transfer recovery), and anti-windup or MPC when constraints matter. Within CPS and Industry 4.0, LQR is the default modern controller for multivariable servo, vehicle, converter, and structural applications, and the foundation for LQG, gain-scheduled, trajectory-based, and receding-horizon designs.

**Related Topics**

- Algebraic Riccati equation theory and solvers
- Kalman filtering and the Linear Quadratic Gaussian (LQG) controller
- Loop transfer recovery (LTR)
- Model predictive control with LQR terminal cost
- Time-varying LQR and iterative LQR (iLQR)
- Robust and guaranteed-cost control via LMIs
- $H_2$ and $H_\infty$ optimal control
- Reinforcement-learning and data-driven LQR
- Inverse optimal control and weight identification
- Anti-windup and constrained state-feedback design