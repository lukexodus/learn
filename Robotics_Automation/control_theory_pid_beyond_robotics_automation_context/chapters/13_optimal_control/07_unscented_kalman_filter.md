## Unscented Kalman Filter


### Definition and Core Concept

The Unscented Kalman Filter (UKF) is a nonlinear state estimation algorithm that avoids explicit analytical linearization of the system's dynamics and measurement functions — the defining mechanism of the Extended Kalman Filter (EKF, a related topic) — and instead propagates a small, deterministically chosen set of sample points through the true nonlinear functions directly, reconstructing an approximate mean and covariance of the resulting transformed distribution from these propagated points. The UKF is built on the **unscented transform**, a technique for approximating how a probability distribution's mean and covariance change under a nonlinear transformation, which is generally more accurate than a first-order Taylor-series linearization (the EKF's approach) for the same computational order of complexity, particularly for systems with significant nonlinearity.

The central intuition behind the unscented transform is captured by its own frequently cited justification: "it is easier to approximate a probability distribution than it is to approximate an arbitrary nonlinear function or transformation" — rather than linearizing $f(x)$ and propagating a Gaussian through the linear approximation (as the EKF does), the UKF selects a small set of carefully chosen points (**sigma points**) that capture the mean and covariance of the *input* distribution exactly, propagates each sigma point through the *actual*, unmodified nonlinear function $f(x)$, and then reconstructs the mean and covariance of the *output* distribution from the transformed sigma points.

### Key Points

- The UKF requires **no Jacobian computation** at any step, in contrast to the EKF's requirement for analytical or numerical derivatives of $f$ and $h$ at every time step — this is a significant practical advantage for systems where the nonlinear functions are complex, non-differentiable at certain points, or where deriving analytical Jacobians is impractical or error-prone.
- The **unscented transform is accurate to at least second order** (matching the true mean and covariance of the transformed distribution exactly, for any nonlinearity, up to and including quadratic terms in the Taylor expansion of $f$) for any nonlinear function, whereas the EKF's first-order linearization is accurate only to first order — this formal accuracy improvement is the core theoretical justification for the UKF's generally superior empirical performance on moderately-to-strongly nonlinear problems, though for many simpler physical systems the observed practical difference between EKF and UKF performance may be modest.
- Sigma points are chosen using a specific, deterministic algorithm (not randomly sampled, distinguishing the UKF from Monte-Carlo-based methods such as particle filtering): for an $n$-dimensional state, exactly $2n+1$ sigma points are generated, symmetrically distributed around the current mean estimate at a distance determined by the current covariance (via a matrix square root) and a small set of tunable scaling parameters.
- The UKF's computational cost, while generally higher than the EKF's per-step cost (due to needing $2n+1$ function evaluations of $f$ and $h$ per step, rather than one function evaluation plus one Jacobian evaluation), scales similarly with state dimension $n$ and remains substantially lower than sampling-based methods like particle filtering, which typically require many more sample points (often hundreds or thousands) to achieve comparable estimation accuracy — this positions the UKF as a middle-ground technique in terms of both computational cost and estimation accuracy/robustness to nonlinearity, between the EKF and full particle-filter approaches.

### Sigma Point Generation

For a state estimate $\hat{x}$ (dimension $n$) with covariance $P$, the standard sigma point set (using the common scaled unscented transform formulation) is generated as:

$$\chi_0 = \hat{x}$$



$$\chi_i = \hat{x}+\left(\sqrt{(n+\lambda)P}\right)_i, \quad i=1,\ldots,n$$



$$\chi_i = \hat{x}-\left(\sqrt{(n+\lambda)P}\right)_{i-n}, \quad i=n+1,\ldots,2n$$

where $\left(\sqrt{(n+\lambda)P}\right)_i$ denotes the $i$-th column of the matrix square root (typically computed via Cholesky decomposition) of the scaled covariance matrix, and $\lambda$ is a scaling parameter ($\lambda=\alpha^2(n+\kappa)-n$, with tunable parameters $\alpha$ typically small and positive, e.g., $10^{-3}\le\alpha\le1$, and $\kappa$ often set to $0$ or $3-n$) that controls the spread of the sigma points around the mean.

Each sigma point carries an associated **weight** for reconstructing the mean and covariance:

$$W_0^{(m)} = \dfrac{\lambda}{n+\lambda}, \qquad W_0^{(c)} = \dfrac{\lambda}{n+\lambda}+(1-\alpha^2+\beta)$$



$$W_i^{(m)} = W_i^{(c)} = \dfrac{1}{2(n+\lambda)}, \quad i=1,\ldots,2n$$

where $\beta$ (typically $\beta=2$, optimal for Gaussian distributions) is an additional tunable parameter incorporating prior knowledge about the distribution's shape into the covariance-reconstruction weighting specifically.

### UKF Predict-Update Cycle

**Prediction step**: propagate each sigma point through the true nonlinear dynamics function, then reconstruct the predicted mean and covariance from the weighted set of propagated points:

$$\chi_i^{(k|k-1)} = f\big(\chi_i^{(k-1|k-1)},u_{k-1}\big), \quad i=0,\ldots,2n$$



$$\hat{x}_{k|k-1} = \sum_{i=0}^{2n}W_i^{(m)}\chi_i^{(k|k-1)}$$



$$P_{k|k-1} = \sum_{i=0}^{2n}W_i^{(c)}\big(\chi_i^{(k|k-1)}-\hat{x}_{k|k-1}\big)\big(\chi_i^{(k|k-1)}-\hat{x}_{k|k-1}\big)^T+W_d$$

**Update step**: regenerate (or reuse) sigma points around the predicted state, propagate each through the true nonlinear measurement function, and use the resulting cross-covariance between state and predicted measurement to compute the Kalman-style gain and correction:

$$\gamma_i = h\big(\chi_i^{(k|k-1)}\big), \quad \hat{y}_k = \sum_{i=0}^{2n}W_i^{(m)}\gamma_i$$



$$P_{yy} = \sum_{i=0}^{2n}W_i^{(c)}(\gamma_i-\hat{y}_k)(\gamma_i-\hat{y}_k)^T+V_d, \qquad P_{xy}=\sum_{i=0}^{2n}W_i^{(c)}\big(\chi_i^{(k|k-1)}-\hat{x}_{k|k-1}\big)(\gamma_i-\hat{y}_k)^T$$



$$L_k = P_{xy}P_{yy}^{-1}, \qquad \hat{x}_{k|k}=\hat{x}_{k|k-1}+L_k(y_k-\hat{y}_k), \qquad P_{k|k}=P_{k|k-1}-L_kP_{yy}L_k^T$$

### Sigma Point Propagation Concept (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">UKF: Sigma Point Propagation (svg_diagram)</text>

<text x="180" y="60" text-anchor="middle" font-weight="bold">Input Distribution</text>

<ellipse cx="180" cy="180" rx="100" ry="70" fill="`#e6f0ff`" stroke="black" stroke-dasharray="4,3" />

<circle cx="180" cy="180" r="6" fill="`#cc3300`" />

<text x="180" y="200" text-anchor="middle" font-size="11">mean (sigma0)</text>

<circle cx="180" cy="120" r="5" fill="`#009933`" />

<circle cx="180" cy="240" r="5" fill="`#009933`" />

<circle cx="120" cy="180" r="5" fill="`#009933`" />

<circle cx="240" cy="180" r="5" fill="`#009933`" />

<text x="180" y="270" text-anchor="middle" font-size="11">2n+1 sigma points</text>

<text x="450" y="180" text-anchor="middle" font-size="20">→ f(x) →</text>

<text x="700" y="60" text-anchor="middle" font-weight="bold">Output Distribution</text>

<path d="M 620 250 Q 650 100 780 130 Q 830 150 780 250 Q 720 300 620 250 Z" fill="`#ffe6e6`" stroke="black" stroke-dasharray="4,3" />

<circle cx="700" cy="170" r="6" fill="`#cc3300`" />

<text x="700" y="190" text-anchor="middle" font-size="11">reconstructed mean</text>

<circle cx="740" cy="120" r="5" fill="`#009933`" />

<circle cx="660" cy="240" r="5" fill="`#009933`" />

<circle cx="650" cy="150" r="5" fill="`#009933`" />

<circle cx="760" cy="220" r="5" fill="`#009933`" />

<text x="450" y="380" text-anchor="middle" font-size="13" font-style="italic">Each sigma point passes through the TRUE nonlinear f(x); no Jacobian needed</text>

</svg>

### Worked Example: Sigma Point Generation for a 2D State

Given $\hat{x}=\begin{bmatrix}3.0\\1.0\end{bmatrix}$, $P=\begin{bmatrix}1.0&0\\0&0.25\end{bmatrix}$, $n=2$, using standard parameters $\alpha=0.001$, $\kappa=0$, $\beta=2$.

**Compute $\lambda$**: $\lambda=\alpha^2(n+\kappa)-n = (0.001)^2(2)-2 \approx -2.000002 \approx -2$ (for small $\alpha$, $\lambda\approx-n$, a commonly noted near-degenerate limiting case). [Inference: this specific choice of $\alpha=0.001$ produces $\lambda$ very close to $-n$, which is a known edge case in the standard scaled unscented transform parameterization; many practical implementations use a moderately larger $\alpha$ (e.g., $\alpha=0.1$ to $1$) specifically to avoid this near-degenerate scaling, so this example illustrates the formula mechanically rather than recommending this particular parameter choice.]

Using $\lambda=-2$ for illustration despite the noted near-degeneracy: $n+\lambda=2+(-2)=0$, which would make the sigma-point spread computation ill-defined (division/scaling by zero) — this numerically demonstrates precisely why practitioners avoid extremely small $\alpha$ in practice. [Inference: a well-posed worked example would use a more moderate $\alpha$; this outcome is presented specifically to illustrate the practical parameter-selection pitfall rather than to complete a numerically valid sigma-point calculation with this particular parameter choice.]

**Repeating with $\alpha=1$, $\kappa=0$**: $\lambda=(1)^2(2)-2=0$, so $n+\lambda=2$.

$$\sqrt{(n+\lambda)P} = \sqrt{2}\begin{bmatrix}1&0\\0&0.5\end{bmatrix} = \begin{bmatrix}1.414&0\\0&0.707\end{bmatrix}$$

(using $\sqrt{P}=\begin{bmatrix}1&0\\0&0.5\end{bmatrix}$ for this diagonal $P$, then scaling by $\sqrt{2}$).

**Sigma points:**

$$\chi_0 = \begin{bmatrix}3.0\\1.0\end{bmatrix}$$



$$\chi_1 = \begin{bmatrix}3.0\\1.0\end{bmatrix}+\begin{bmatrix}1.414\\0\end{bmatrix} = \begin{bmatrix}4.414\\1.0\end{bmatrix}, \quad \chi_2=\begin{bmatrix}3.0\\1.0\end{bmatrix}+\begin{bmatrix}0\\0.707\end{bmatrix}=\begin{bmatrix}3.0\\1.707\end{bmatrix}$$



$$\chi_3 = \begin{bmatrix}3.0\\1.0\end{bmatrix}-\begin{bmatrix}1.414\\0\end{bmatrix} = \begin{bmatrix}1.586\\1.0\end{bmatrix}, \quad \chi_4=\begin{bmatrix}3.0\\1.0\end{bmatrix}-\begin{bmatrix}0\\0.707\end{bmatrix}=\begin{bmatrix}3.0\\0.293\end{bmatrix}$$

These five sigma points ($2n+1=5$ for $n=2$) would each be passed through the true nonlinear $f(x)$ and $h(x)$ functions in the predict and update steps respectively, with the weights $W_0^{(m)}=\lambda/(n+\lambda)=0/2=0$, $W_i^{(m)}=1/(2(n+\lambda))=1/4=0.25$ for $i=1,\ldots,4$ used to reconstruct the propagated mean and covariance as detailed in the predict-update equations above.

### UKF Tuning Parameters

| Parameter | Typical Range | Effect |
| --- | --- | --- |
| $\alpha$ | $10^{-4}$ to $1$ | Controls the spread of sigma points around the mean; small $\alpha$ places points close to the mean (better for highly nonlinear functions where the linearization region is small), but risks numerical ill-conditioning as shown in the worked example above |
| $\kappa$ | Often $0$ or $3-n$ | Secondary scaling parameter, sometimes set to ensure specific higher-order-moment matching properties for particular distribution assumptions |
| $\beta$ | $2$ for Gaussian priors | Incorporates prior knowledge of the distribution's shape into the covariance-reconstruction weight of the central sigma point specifically |

### UKF vs. EKF: Practical Comparison

| Aspect | UKF | EKF |
| --- | --- | --- |
| Linearization required | No | Yes (Jacobians of $f$ and $h$) |
| Theoretical accuracy | Matches true mean/covariance to 2nd order (any nonlinearity) | Matches to 1st order only |
| Function evaluations per step | $2n+1$ (both predict and update) | $1$ (plus Jacobian evaluation) |
| Suitability for strongly nonlinear or non-differentiable functions | Better suited; no derivative required | Can perform poorly or fail if derivatives are unavailable or the function has discontinuities |
| Tuning complexity | Requires selecting $\alpha,\beta,\kappa$ | No equivalent tuning parameters (aside from noise covariances shared by both) |
| Typical practical performance for mildly nonlinear systems | Often comparable to EKF | Often comparable to UKF |

### Related Topics

- Kalman filtering for state estimation (the linear filter both EKF and UKF extend)
- Extended Kalman Filter for nonlinear estimation (the Jacobian-based alternative)
- Particle filtering (a sampling-based nonlinear/non-Gaussian estimation alternative with higher computational cost)
- Linear Quadratic Gaussian (LQG) control, extendable to nonlinear plants via UKF-based state estimation
- Cholesky decomposition and matrix square roots (used in sigma-point generation)
- Sensor fusion architectures for nonlinear systems (e.g., UKF-based SLAM and navigation)