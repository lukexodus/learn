## Extended Kalman Filter for Nonlinear Estimation


### Definition and Core Concept

The Extended Kalman Filter (EKF) is a state estimation algorithm for nonlinear systems that applies the standard (linear) Kalman filter's predict-update recursive structure — introduced in Kalman filtering for state estimation — to a nonlinear system by linearizing the system's dynamics and measurement equations about the current state estimate at every time step. Because the exact Kalman filter derivation relies fundamentally on linearity (specifically, that a linear transformation of a Gaussian random variable remains exactly Gaussian, which underlies the tractable covariance propagation equations), it cannot be applied directly to a general nonlinear system; the EKF's core idea is to locally approximate the nonlinear system as linear, at each time step, via a first-order Taylor expansion, and then apply the exact linear Kalman filter equations to this local linear approximation.

For a nonlinear discrete-time system:

$$x_k = f(x_{k-1},u_{k-1})+w_{k-1}, \qquad y_k = h(x_k)+v_k$$

the EKF computes, at each step, the **Jacobian matrices** of $f$ and $h$ evaluated at the current best estimate:

$$F_k = \left.\dfrac{\partial f}{\partial x}\right|_{\hat{x}_{k-1|k-1},u_{k-1}}, \qquad H_k = \left.\dfrac{\partial h}{\partial x}\right|_{\hat{x}_{k|k-1}}$$

and substitutes these locally-linearized matrices in place of the constant $A_d$ and $C$ matrices used in the standard linear Kalman filter's predict-update equations.

### Key Points

- The EKF is **not** provably optimal in the way the standard linear Kalman filter is: because the linearization is only a first-order (local, tangent-plane) approximation of the true nonlinear function, and because a nonlinear transformation of a Gaussian random variable is generally **not** exactly Gaussian, the EKF's computed covariance $P_k$ is only an approximation to the true estimation-error covariance, and its estimate $\hat{x}_k$ is not guaranteed to be the true minimum-mean-squared-error estimate — the EKF is best understood as a widely used, computationally efficient **heuristic** extension of Kalman filtering, not a rigorously optimal nonlinear estimator.
- The quality of the EKF's approximation depends directly on the **degree of nonlinearity** of $f$ and $h$ relative to the size of the actual estimation-error covariance: for mildly nonlinear systems, or when the estimation error remains small (so that the true state stays close to the linearization point at every step), the EKF typically performs very well in practice; for systems with strong nonlinearity or when large transient estimation errors occur (e.g., following a poor initial guess or a sudden disturbance), the linearization can become a poor local approximation, potentially causing the EKF to diverge (its estimate drifting away from the true state, with the computed covariance failing to reflect the actual, larger uncertainty). [Inference: the precise threshold of "mild" versus "strong" nonlinearity at which EKF performance degrades significantly is problem-specific and is typically assessed empirically via simulation for a given application, rather than from a general closed-form criterion.]
- The Jacobians $F_k$ and $H_k$ must be **recomputed at every time step**, evaluated at the current (time-step-specific) state estimate — this is the fundamental structural difference from the linear Kalman filter, where the corresponding matrices $A_d$ and $C$ are fixed, constant matrices computed once; this recomputation is the primary source of the EKF's additional computational burden relative to the linear filter, and also requires that analytical (or accurately computed numerical) derivatives of $f$ and $h$ be available.
- Despite its lack of rigorous optimality guarantees, the EKF remains the **most widely deployed** nonlinear state estimator in practical engineering applications — GPS/INS integrated navigation, robotic localization (SLAM), spacecraft attitude estimation, and battery state-of-charge estimation are all classic application domains — due to its relative computational simplicity, well-understood implementation, and generally adequate performance for the mild-to-moderate nonlinearities typical of many real physical systems.

### EKF Predict-Update Cycle

**Prediction (time update) step**: propagate the state estimate through the *true* nonlinear dynamics function $f$ (not its linearization — only the covariance propagation uses the linearized Jacobian), and propagate the covariance using the Jacobian $F_k$:

$$\hat{x}_{k|k-1} = f(\hat{x}_{k-1|k-1},u_{k-1})$$



$$P_{k|k-1} = F_kP_{k-1|k-1}F_k^T+W_d$$

**Update (measurement update) step**: compute the innovation using the *true* nonlinear measurement function $h$, but compute the Kalman gain using the linearized Jacobian $H_k$:

$$L_k = P_{k|k-1}H_k^T\big(H_kP_{k|k-1}H_k^T+V_d\big)^{-1}$$



$$\hat{x}_{k|k} = \hat{x}_{k|k-1}+L_k\big(y_k-h(\hat{x}_{k|k-1})\big)$$



$$P_{k|k} = (I-L_kH_k)P_{k|k-1}$$

A subtle but important point: the **state and measurement propagation** ($\hat{x}_{k|k-1}=f(\cdot)$ and the innovation $y_k-h(\hat{x}_{k|k-1})$) use the exact, true nonlinear functions, while only the **covariance propagation and gain computation** use the linearized Jacobians — this distinction (nonlinear propagation of the mean, linearized propagation of the covariance) is the precise sense in which the EKF is "extended" from, rather than identical to, a simple linearize-then-apply-standard-Kalman-filter approach.

### EKF Linearization Concept (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">EKF: Local Linearization at Each Time Step (svg_diagram)</text>
<line x1="80" y1="350" x2="820" y2="350" stroke="black" stroke-width="1" />
<line x1="80" y1="60" x2="80" y2="350" stroke="black" stroke-width="1" />
<text x="450" y="380" text-anchor="middle">state x</text>
<text x="30" y="200" text-anchor="middle" transform="rotate(-90 30,200)">f(x)</text>

<path d="M 100 320 Q 300 100 500 150 Q 650 180 780 80" fill="none" stroke="#1a53ff" stroke-width="2.5" />
<text x="650" y="100" font-size="12" fill="#1a53ff">true nonlinear f(x)</text>

<circle cx="400" cy="128" r="6" fill="#cc3300" />
<text x="360" y="115" font-size="12" fill="#cc3300">x_hat(k-1|k-1)</text>

<line x1="250" y1="220" x2="550" y2="60" stroke="#009933" stroke-width="2" stroke-dasharray="6,3" />
<text x="560" y="60" font-size="12" fill="#009933">tangent (Jacobian F_k)</text>

<text x="450" y="400" text-anchor="middle" font-size="12" font-style="italic">Covariance propagates along the tangent line; mean propagates along the true curve</text>

</svg>

### Worked Example: EKF for a Simple Nonlinear Range Measurement

Consider a 1D position-tracking problem where the true dynamics are linear ($x_k=x_{k-1}+w_{k-1}$, a random walk), but the sensor measures **range-squared** rather than position directly (a nonlinear measurement): $y_k=x_k^2+v_k$.

**Jacobian of the measurement function**: $h(x)=x^2 \implies H_k = \dfrac{\partial h}{\partial x}\Big|_{\hat{x}_{k|k-1}} = 2\hat{x}_{k|k-1}$

Suppose at a given step, $\hat{x}_{k|k-1}=3.0$, $P_{k|k-1}=0.5$, $V_d=1.0$, and the measurement $y_k=9.8$.

**Compute the Jacobian at this estimate**: $H_k = 2(3.0)=6.0$

**Compute the Kalman gain**:

$$L_k = \dfrac{P_{k|k-1}H_k}{H_k^2P_{k|k-1}+V_d} = \dfrac{(0.5)(6.0)}{(36)(0.5)+1.0} = \dfrac{3.0}{19.0} \approx 0.158$$

**Compute the innovation using the true nonlinear function**: $h(\hat{x}_{k|k-1}) = (3.0)^2=9.0$, so innovation $=y_k-h(\hat{x}_{k|k-1})=9.8-9.0=0.8$

**Update the estimate**:

$$\hat{x}_{k|k} = 3.0+0.158(0.8) = 3.0+0.126 \approx 3.126$$

**Update the covariance**:

$$P_{k|k} = (1-L_kH_k)P_{k|k-1} = \big(1-(0.158)(6.0)\big)(0.5) = (1-0.948)(0.5) \approx 0.026$$

Note that the innovation was computed using the true nonlinear function $h(x)=x^2$ (giving $9.0$, not a linearized approximation), while the gain computation used the linearized Jacobian $H_k=6.0$ — precisely illustrating the mixed nonlinear-propagation/linearized-covariance structure that defines the EKF, as distinct from a filter that would linearize the measurement function everywhere including the innovation computation itself.

### Practical Implementation Considerations

- **Analytical vs. numerical Jacobians**: when $f$ and $h$ are simple enough for closed-form differentiation, analytical Jacobians are preferred for both computational efficiency and accuracy; for complex nonlinear functions where analytical differentiation is impractical, numerical (finite-difference) approximations of the Jacobians can be substituted, at the cost of additional computation and potential numerical sensitivity to the chosen finite-difference step size. [Inference: the specific trade-off between analytical and numerical Jacobian computation depends on the complexity of the specific nonlinear functions involved and the computational resources available in the target implementation, particularly for real-time embedded applications.]
- **Divergence monitoring and mitigation**: because EKF divergence is a recognized practical risk, implementations often include safeguards such as innovation gating (rejecting or down-weighting measurements whose innovation is implausibly large relative to the predicted covariance, which may indicate either a sensor fault or filter divergence) or covariance inflation (artificially increasing $P$ periodically to prevent the filter from becoming overconfident and subsequently ignoring genuinely informative measurements) — these are standard, widely used practical safeguards rather than part of the core EKF algorithm itself.
- **Initialization sensitivity**: because the EKF's local linearization is only valid near the current estimate, a poor initial state estimate $\hat{x}_0$ (far from the true initial state) combined with strong nonlinearity can cause the very first few update steps to linearize about a poor operating point, potentially leading to early divergence before the filter has a chance to converge — careful initialization (using any available prior information or a dedicated initialization procedure) is a recognized practical concern specific to nonlinear filters like the EKF, less critical for the globally-valid linear Kalman filter.

### EKF vs. Standard (Linear) Kalman Filter vs. Unscented Kalman Filter

| Aspect | Linear Kalman Filter | Extended Kalman Filter (EKF) | Unscented Kalman Filter (UKF) |
| --- | --- | --- | --- |
| System type | Linear only | Nonlinear (via linearization) | Nonlinear (via sigma-point propagation) |
| Optimality guarantee | Provably optimal (minimum-variance, given Gaussian noise) | No rigorous guarantee; approximate | No rigorous guarantee; generally more accurate approximation than EKF |
| Requires derivatives (Jacobians) | No | Yes | No |
| Computational cost | Lowest | Moderate (Jacobian computation each step) | Moderate to higher (multiple sigma-point propagations each step) |
| Robustness to strong nonlinearity | N/A | Can diverge for strong nonlinearity or large initial error | Generally more robust to nonlinearity than EKF |

### Related Topics

- Kalman filtering for state estimation (the linear filter the EKF extends)
- Unscented Kalman Filter and sigma-point methods (derivative-free nonlinear estimation alternative)
- Linear Quadratic Gaussian (LQG) control and its reliance on accurate state estimation
- Jacobian linearization techniques for nonlinear systems (a broader nonlinear-systems-analysis topic)
- Particle filtering (a non-Gaussian, sampling-based nonlinear estimation alternative)
- Sensor fusion and multi-sensor EKF architectures (e.g., GPS/INS integration)