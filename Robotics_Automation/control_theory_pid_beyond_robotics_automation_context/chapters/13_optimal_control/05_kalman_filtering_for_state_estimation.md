## Kalman Filtering for State Estimation


### Definition and Core Concept

The Kalman filter is a recursive, statistically optimal state estimator for linear systems subject to Gaussian process and measurement noise, producing the minimum-mean-squared-error estimate of the state vector given all available noisy measurements up to the current time. It generalizes the full-order Luenberger observer (a related, deterministic topic) to explicitly account for stochastic disturbances: rather than an engineer choosing observer poles via pole placement based on a desired error-decay rate, the Kalman filter computes its gain by solving an optimization problem that directly incorporates the known (or assumed) statistical properties of the process noise and measurement noise, producing the gain that is provably optimal — in the minimum-variance sense — given those statistics.

For the continuous-time stochastic system:

$$\dot{x}(t) = Ax(t)+Bu(t)+w(t), \qquad y(t) = Cx(t)+v(t)$$

with $w(t)$ (process noise, covariance intensity $W$) and $v(t)$ (measurement noise, covariance intensity $V$) both zero-mean, white, Gaussian, and mutually uncorrelated, the steady-state (continuous-time) Kalman filter takes the same structural form as a Luenberger observer:

$$\dot{\hat{x}}(t) = A\hat{x}(t)+Bu(t)+L_{kf}\big(y(t)-C\hat{x}(t)\big)$$

but with the gain $L_{kf}$ computed from the solution of a dedicated Riccati equation rather than chosen via pole placement.

### Key Points

- The Kalman filter gain minimizes the **estimation-error covariance** $\Sigma = E[ee^T]$ (where $e=x-\hat{x}$) in steady state, and is computed as:

$$L_{kf} = \Sigma C^TV^{-1}$$

where $\Sigma$ solves the **filter algebraic Riccati equation**:

$$A\Sigma+\Sigma A^T-\Sigma C^TV^{-1}C\Sigma+W=0$$

This is structurally dual to the LQR controller Riccati equation (a related topic), with the substitutions $A\to A^T$, $B\to C^T$, $Q\to W$, $R\to V$ — a direct consequence of the same controllability/observability duality that relates deterministic pole placement to Luenberger observer design, now applied within the optimal-estimation framework.

- **Existence and uniqueness** of the stabilizing solution $\Sigma\succeq0$ requires $(A,C)$ to be **detectable** (a weaker condition than full observability, sufficient here since only the unstable modes need to be observable for a well-posed steady-state estimation problem) and $(A,W^{1/2})$ to be **stabilizable** — the direct dual of the LQR existence conditions (stabilizability of $(A,B)$, detectability of $(A,Q^{1/2})$).
- Unlike a Luenberger observer, where poles are chosen by the engineer according to a rule of thumb (e.g., several times faster than the controller poles), the Kalman filter's gain — and hence its implicit "pole locations" — emerges from the noise statistics $W$ and $V$: a **larger $W$ relative to $V$** (more process noise relative to measurement noise, i.e., the model is less trustworthy than the sensor) produces a **larger gain** $L_{kf}$, causing the filter to trust the measurement more heavily and converge faster; a **smaller $W$ relative to $V$** (a more trustworthy model, noisier sensor) produces a **smaller gain**, causing the filter to trust its own model-based prediction more and rely less on each individual noisy measurement.
- The Kalman filter is provably the **best linear unbiased estimator** (a specific optimality property, sometimes summarized as BLUE) under the stated Gaussian noise assumptions, and is in fact the minimum-mean-squared-error estimator among *all* estimators (not just linear ones) when the noise is exactly Gaussian — this strong, provable optimality (rather than merely reasonable or heuristic performance) is the central theoretical justification for its widespread use, distinguishing it from an arbitrarily-tuned observer gain.

### Discrete-Time Kalman Filter: Predict-Update Cycle

In practice, most Kalman filter implementations operate in **discrete time** (matching digital sampling of sensors), structured as a two-step recursive cycle at each time step $k$:

**Prediction (time update) step**: propagate the state estimate and its error covariance forward using the system model, before the new measurement arrives:

$$\hat{x}_{k|k-1} = A_d\hat{x}_{k-1|k-1}+B_du_{k-1}$$



$$P_{k|k-1} = A_dP_{k-1|k-1}A_d^T+W_d$$

**Update (measurement update) step**: correct the predicted estimate using the new measurement $y_k$, computing the **Kalman gain** $L_k$ specific to this time step:

$$L_k = P_{k|k-1}C^T\big(CP_{k|k-1}C^T+V_d\big)^{-1}$$



$$\hat{x}_{k|k} = \hat{x}_{k|k-1}+L_k\big(y_k-C\hat{x}_{k|k-1}\big)$$



$$P_{k|k} = (I-L_kC)P_{k|k-1}$$

where subscripts $A_d, B_d, W_d, V_d$ denote the discrete-time equivalents of the continuous-time matrices (obtained via standard discretization). This predict-update structure is the canonical form in which the Kalman filter is almost universally implemented, allowing the gain $L_k$ to vary at each time step (particularly useful during an initial transient before the covariance reaches steady state) rather than using a single fixed steady-state gain throughout.

### Kalman Filter Predict-Update Cycle (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Discrete Kalman Filter: Predict-Update Cycle (svg_diagram)</text>

<rect x="60" y="120" width="240" height="120" fill="#e6f0ff" stroke="black" />
<text x="180" y="150" text-anchor="middle" font-weight="bold">Predict</text>
<text x="180" y="175" text-anchor="middle">x_hat(k|k-1) = Ad x_hat(k-1|k-1)</text>
<text x="180" y="193" text-anchor="middle">+ Bd u(k-1)</text>
<text x="180" y="211" text-anchor="middle">P(k|k-1) = Ad P Ad^T + Wd</text>
<rect x="440" y="120" width="240" height="140" fill="#fff2cc" stroke="black" />
<text x="560" y="150" text-anchor="middle" font-weight="bold">Update</text>
<text x="560" y="175" text-anchor="middle">L_k = P C^T (C P C^T + Vd)^-1</text>
<text x="560" y="193" text-anchor="middle">x_hat(k|k) = x_hat(k|k-1)</text>
<text x="560" y="211" text-anchor="middle">+ L_k(y_k - C x_hat(k|k-1))</text>
<text x="560" y="229" text-anchor="middle">P(k|k) = (I - L_k C) P(k|k-1)</text>
<line x1="300" y1="180" x2="440" y2="180" stroke="black" marker-end="url(#arrow11)" />
<text x="360" y="170" font-size="12">y_k arrives</text>
<line x1="680" y1="220" x2="750" y2="220" stroke="black" />
<line x1="750" y1="220" x2="750" y2="330" stroke="black" />
<line x1="750" y1="330" x2="180" y2="330" stroke="black" />
<line x1="180" y1="330" x2="180" y2="240" stroke="black" marker-end="url(#arrow11)" />
<text x="450" y="350" font-size="12">next time step k+1: feed x_hat(k|k), P(k|k) forward</text>
</svg>

### Worked Example: One Update Step

Given a scalar (first-order) system for simplicity: $A_d=1$ (a random-walk-like position model), $C=1$ (direct position measurement), with predicted state $\hat{x}_{k|k-1}=5.0$ and predicted covariance $P_{k|k-1}=2.0$, and measurement noise variance $V_d=1.0$.

**Compute the Kalman gain**:

$$L_k = \dfrac{P_{k|k-1}C^T}{CP_{k|k-1}C^T+V_d} = \dfrac{2.0}{2.0+1.0} = \dfrac{2.0}{3.0} \approx 0.667$$

**Suppose the measurement arrives**: $y_k = 5.9$.

**Update the estimate**:

$$\hat{x}_{k|k} = 5.0+0.667(5.9-5.0) = 5.0+0.667(0.9) = 5.0+0.600 = 5.600$$

**Update the covariance**:

$$P_{k|k} = (1-0.667)(2.0) = (0.333)(2.0) \approx 0.667$$

The updated covariance $P_{k|k}\approx0.667$ is smaller than the predicted $P_{k|k-1}=2.0$, reflecting that incorporating the new measurement has genuinely reduced estimation uncertainty — this reduction in covariance at every update step (as long as $V_d<\infty$, i.e., the measurement carries some information) is a general property of the Kalman update equation, not specific to this numeric example. The Kalman gain of $\approx0.667$ (moderately weighting the new measurement against the prior prediction) reflects the *relative* magnitudes of $P_{k|k-1}=2.0$ (prediction uncertainty) and $V_d=1.0$ (measurement uncertainty) — had $V_d$ been much smaller (a very trustworthy sensor), the gain would approach 1 (nearly full trust in the new measurement); had $V_d$ been much larger (an unreliable sensor), the gain would approach 0 (nearly full trust in the prediction, largely ignoring the new measurement).

### Extended and Unscented Kalman Filters (Nonlinear Extensions)

The standard Kalman filter, as derived above, applies strictly to **linear** systems; for nonlinear systems $\dot{x}=f(x,u)+w$, $y=h(x)+v$, two widely used extensions exist:

- **Extended Kalman Filter (EKF)**: linearizes the nonlinear dynamics and measurement functions about the current state estimate at each time step (via a first-order Taylor expansion, computing Jacobians $\partial f/\partial x$ and $\partial h/\partial x$), then applies the standard linear Kalman filter equations using these locally linearized matrices — a widely used, computationally efficient approximation, but one whose optimality guarantees no longer hold exactly (only approximately, and only for mild nonlinearity / small estimation errors relative to the curvature of the nonlinearity).
- **Unscented Kalman Filter (UKF)**: avoids explicit linearization by propagating a deterministically chosen set of sample points (**sigma points**) through the true nonlinear functions directly, then reconstructing the mean and covariance of the propagated distribution from these transformed points — generally providing better accuracy than the EKF for systems with significant nonlinearity, at moderately increased computational cost, without requiring analytical Jacobian computation. [Inference: the specific accuracy improvement of UKF over EKF is problem-dependent and is most pronounced for systems with strong nonlinearity; for near-linear systems, the two approaches produce very similar results, and neither is universally superior across all nonlinear estimation problems.]

### Kalman Filter vs. Luenberger Observer

| Aspect | Kalman Filter | Luenberger Observer |
| --- | --- | --- |
| Gain design basis | Statistically optimal (minimizes estimation-error covariance) given noise statistics $W,V$ | Pole placement — engineer chooses desired error-decay rate directly |
| Requires noise statistics | Yes | No |
| Time-varying gain (discrete form) | Yes, natively (gain $L_k$ varies each step until steady state) | No, typically a fixed gain from a one-time pole-placement design |
| Optimality guarantee | Provably minimum-variance (given correct, Gaussian noise assumptions) | No formal optimality guarantee; performance depends on engineering judgment in pole selection |
| Steady-state relationship | Steady-state continuous-time Kalman gain is a specific Luenberger gain, computed via the dual Riccati equation rather than by direct pole placement | General — encompasses any pole-placement choice, not tied to a specific noise model |

### Related Topics

- Full-order state observers (the deterministic, pole-placement-based counterpart)
- Linear Quadratic Regulator (LQR) and the dual controller Riccati equation
- Linear Quadratic Gaussian (LQG) control (combining Kalman filtering with LQR)
- Separation principle and its stochastic (certainty equivalence) extension
- Controllability, observability, stabilizability, and detectability (existence conditions for the filter Riccati equation)
- Extended and Unscented Kalman filtering for nonlinear state estimation