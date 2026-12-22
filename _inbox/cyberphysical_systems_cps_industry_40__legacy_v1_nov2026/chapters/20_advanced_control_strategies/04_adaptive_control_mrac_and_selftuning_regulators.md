## Adaptive Control: MRAC and Self-Tuning Regulators


### Overview

An **adaptive controller** is a controller with adjustable parameters and a mechanism that adjusts them online, so that closed-loop behavior stays acceptable when the plant is uncertain or changes over time (payload variation, wear, friction and temperature drift, changing operating points, product changeovers). Two classical families dominate:

- **Model Reference Adaptive Control (MRAC):** a *reference model* specifies the desired closed-loop response; an adaptation law drives the controller parameters so that the plant output follows the model output. Stability is typically established with Lyapunov arguments.
- **Self-Tuning Regulators (STR):** a *recursive parameter estimator* (usually recursive least squares, RLS) identifies a plant model online, and a *design rule* (pole placement, minimum variance, LQ, PID tuning rules) converts the estimated model into controller parameters. The controller is designed as if the estimates were the true parameters, an approach called **certainty equivalence**.

Both are instances of the same idea (estimate, then control), differing in how the estimator and controller are structured and how stability is analyzed. In Cyber-Physical Systems (CPS) and Industry 4.0, adaptive control appears as self-tuning PID and autotuning functions in PLCs and drives, adaptive motion control under varying inertia, adaptive process control, and as a source of *parameter estimates that double as condition-monitoring signals*.

### The Adaptive Control Landscape

| Approach | Handles | Online Computation | Typical Limitation |
| --- | --- | --- | --- |
| **Fixed robust control** | Bounded uncertainty around a nominal model | None beyond the control law | Conservative when the uncertainty set is large |
| **Gain scheduling** | Known, measurable operating-point dependence | Table lookup or interpolation | Needs off-line design at every operating point; no learning of unknown changes |
| **MRAC** | Unknown or drifting parameters, with a desired reference behavior | Integration of adaptation ODEs | Needs structural assumptions (matching, sign of high-frequency gain); sensitive to unmodeled dynamics without robustification |
| **STR** | Unknown or drifting parameters, stochastic disturbances | Recursive estimation plus controller design each sample | Needs sufficient excitation; transients at start-up; certainty-equivalence risks |
| **Relay autotuning** | One-time (or on-demand) tuning of PID | Short identification experiment | Not continuous adaptation; needs a safe test condition |

**Direct vs indirect adaptation.** *Indirect* schemes estimate plant parameters and then compute controller parameters from them (the standard STR and indirect MRAC). *Direct* schemes parameterize the plant so that the controller parameters appear directly in the estimation model and adapt them without an explicit plant model (standard Lyapunov-based MRAC, implicit STR).

**Key Points**

- Adaptation makes the closed loop *nonlinear and time-varying* even when the plant and controller are linear; linear robustness tools do not apply directly.
- Tracking-error convergence and parameter convergence are different goals: tracking can succeed without the parameters converging to their true values.
- Robustness to unmodeled dynamics, noise, and disturbances requires explicit modifications of the basic algorithms (projection, leakage, dead zones, normalization).

### Foundations: Estimation for Adaptive Control

#### Parameter-Linear Models

Most adaptive schemes rely on a model that is linear in the unknown parameters:

$$y(t)=\theta^{*\top}\varphi(t)$$

where $\theta^*$ is the vector of unknown parameters and $\varphi(t)$ is a *regressor* built from measured (possibly filtered) inputs and outputs. The prediction error is $\varepsilon=y-\hat\theta^\top\varphi$.

#### Gradient and Normalized Gradient Estimator

$$\dot{\hat\theta}=\Gamma\,\frac{\varphi\,\varepsilon}{m^2},\qquad m^2=1+\varphi^\top\varphi,\quad \Gamma=\Gamma^\top\succ0$$

The normalization $m^2$ bounds the update when the regressor is large and keeps the estimator well behaved under unbounded signals.

#### Recursive Least Squares (Discrete Time)

For $y_k=\varphi_k^\top\theta+\text{noise}$ with forgetting factor $\lambda\in(0,1]$:

$$K_k=\frac{P_{k-1}\varphi_k}{\lambda+\varphi_k^\top P_{k-1}\varphi_k},\qquad \hat\theta_k=\hat\theta_{k-1}+K_k\big(y_k-\varphi_k^\top\hat\theta_{k-1}\big),\qquad P_k=\frac{1}{\lambda}\big(I-K_k\varphi_k^\top\big)P_{k-1}$$

$P_k$ is the (scaled) covariance matrix. With $\lambda=1$ the estimator weights all data equally and converges (for a constant parameter) but loses the ability to track changes; with $\lambda<1$ old data are discounted exponentially, giving an effective memory of roughly $1/(1-\lambda)$ samples. Typical choices are about 0.95 to 0.999 (a heuristic; trade-off between tracking speed and noise sensitivity).

#### Persistent Excitation

A regressor $\varphi(t)$ is **persistently exciting (PE)** if there exist $\alpha,T>0$ such that

$$\int_t^{t+T}\varphi(\tau)\varphi(\tau)^\top d\tau\;\succeq\;\alpha I\quad\forall t$$

Under PE, standard gradient and least-squares estimators converge exponentially (gradient) or asymptotically/with bounded error (RLS with forgetting) to the true parameters. Without PE the estimates may wander in directions the data cannot identify; in closed loop, a good regulator drives signals toward constant values, which *reduces* excitation, so a reference signal or a deliberate probing input is often needed.

### Model Reference Adaptive Control (MRAC)

#### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" font-family="sans-serif" font-size="12">
<text x="360" y="20" text-anchor="middle" font-size="14" font-weight="bold">MRAC Architecture (svg_diagram)</text>
<rect x="200" y="40" width="150" height="45" fill="#ffe9b3" stroke="#a87a1f" />
<text x="275" y="60" text-anchor="middle">Reference model</text>
<text x="275" y="76" text-anchor="middle" font-size="11">G_m(s): desired response</text>
<rect x="380" y="85" width="150" height="40" fill="#f3d9f2" stroke="#7a1fa8" />
<text x="455" y="109" text-anchor="middle">Adaptation law</text>
<rect x="200" y="150" width="130" height="45" fill="#d9f2d9" stroke="#2f7d32" />
<text x="265" y="170" text-anchor="middle">Controller</text>
<text x="265" y="186" text-anchor="middle" font-size="11">parameters θ(t)</text>
<rect x="400" y="150" width="130" height="45" fill="#cfe8ff" stroke="#1f5fa8" />
<text x="465" y="170" text-anchor="middle">Plant</text>
<text x="465" y="186" text-anchor="middle" font-size="11">unknown parameters</text>
<circle cx="600" cy="105" r="14" fill="#fff" stroke="#333" />
<text x="600" y="110" text-anchor="middle" font-size="14">Σ</text>
<text x="583" y="88" font-size="11">−</text>
<text x="614" y="132" font-size="11">+</text>
<line x1="30" y1="172" x2="200" y2="172" stroke="#333" stroke-width="1.5" />
<polygon points="200,172 190,167 190,177" fill="#333" />
<text x="40" y="164" font-size="11">r (reference)</text>
<line x1="80" y1="172" x2="80" y2="62" stroke="#333" stroke-width="1.5" />
<line x1="80" y1="62" x2="200" y2="62" stroke="#333" stroke-width="1.5" />
<polygon points="200,62 190,57 190,67" fill="#333" />
<line x1="330" y1="172" x2="400" y2="172" stroke="#333" stroke-width="1.5" />
<polygon points="400,172 390,167 390,177" fill="#333" />
<text x="365" y="164" text-anchor="middle" font-size="11">u</text>
<line x1="530" y1="172" x2="690" y2="172" stroke="#333" stroke-width="1.5" />
<polygon points="690,172 680,167 680,177" fill="#333" />
<text x="680" y="164" text-anchor="end" font-size="11">y</text>
<line x1="600" y1="172" x2="600" y2="119" stroke="#333" stroke-width="1.5" />
<polygon points="600,119 595,129 605,129" fill="#333" />
<line x1="600" y1="172" x2="600" y2="250" stroke="#333" stroke-width="1.5" />
<line x1="600" y1="250" x2="265" y2="250" stroke="#333" stroke-width="1.5" />
<line x1="265" y1="250" x2="265" y2="195" stroke="#333" stroke-width="1.5" />
<polygon points="265,195 260,205 270,205" fill="#333" />
<text x="430" y="243" text-anchor="middle" font-size="11">y (feedback)</text>
<line x1="350" y1="62" x2="600" y2="62" stroke="#333" stroke-width="1.5" />
<line x1="600" y1="62" x2="600" y2="91" stroke="#333" stroke-width="1.5" />
<polygon points="600,91 595,81 605,81" fill="#333" />
<text x="470" y="55" text-anchor="middle" font-size="11">y_m (model output)</text>
<line x1="586" y1="105" x2="530" y2="105" stroke="#333" stroke-width="1.5" />
<polygon points="530,105 540,100 540,110" fill="#333" />
<text x="560" y="98" text-anchor="middle" font-size="11">e</text>
<line x1="380" y1="105" x2="265" y2="105" stroke="#7a1fa8" stroke-width="1.5" />
<line x1="265" y1="105" x2="265" y2="150" stroke="#7a1fa8" stroke-width="1.5" />
<polygon points="265,150 260,140 270,140" fill="#7a1fa8" />
<text x="325" y="123" text-anchor="middle" font-size="11" fill="#7a1fa8">θ update</text>
</svg>

The reference model $G_m(s)$ encodes the desired behavior (rise time, damping, DC gain) and must be *achievable* by the plant structure (relative degree at least that of the plant, actuator limits respected). The tracking error is $e=y-y_m$, and the adaptation law adjusts the controller parameters $\theta(t)$ to drive $e\to0$.

#### Scalar Derivation with a Lyapunov Adaptation Law

Consider the first-order plant with unknown parameters $a$ and $b$ (the sign of $b$ is known):

$$\dot y=-a\,y+b\,u$$

and the reference model

$$\dot y_m=-a_m\,y_m+b_m\,r,\qquad a_m>0$$

Use the control law with adjustable parameters $\theta_1,\theta_2$:

$$u=\theta_1\,r-\theta_2\,y$$

The closed loop is $\dot y=-(a+b\theta_2)\,y+b\theta_1\,r$. **Matching** (perfect model following) requires

$$\theta_1^*=\frac{b_m}{b},\qquad \theta_2^*=\frac{a_m-a}{b}$$

Define the parameter errors $\tilde\theta_i=\theta_i-\theta_i^*$. Subtracting the model from the plant, the error dynamics are

$$\dot e=-a_m\,e+b\,\big(\tilde\theta_1\,r-\tilde\theta_2\,y\big)$$

Take the Lyapunov function

$$V=\tfrac12e^2+\frac{|b|}{2\gamma_1}\tilde\theta_1^2+\frac{|b|}{2\gamma_2}\tilde\theta_2^2,\qquad\gamma_1,\gamma_2>0$$

With the **adaptation law**

$$\dot\theta_1=-\gamma_1\,\mathrm{sgn}(b)\,e\,r,\qquad\dot\theta_2=+\gamma_2\,\mathrm{sgn}(b)\,e\,y$$

the cross terms cancel and

$$\dot V=-a_m\,e^2\le0$$

Hence $e$, $\tilde\theta_1$, $\tilde\theta_2$ are bounded; if the reference is bounded, the plant output and signals are bounded, $e\in L_2$ and $\dot e$ is bounded, so Barbalat's lemma gives $e(t)\to0$. Note that the parameters converge to $\theta^*$ only under persistent excitation; otherwise they simply converge to *some* values that make the tracking error vanish.

**Numeric illustration.** For $a=-1$ (an open-loop unstable plant, $\dot y=y+bu$), $b=3$, $a_m=4$, $b_m=4$ (unity DC gain): $\theta_1^*=4/3\approx1.33$ and $\theta_2^*=(4-(-1))/3=5/3\approx1.67$, and the ideal closed loop is $\dot y=-4y+4r$. The adaptation law finds these values without knowing $a$ or $b$ (only $\mathrm{sgn}(b)=+1$).

#### The MIT Rule

The earlier, heuristic gradient approach adjusts a parameter $\theta$ to minimize $J=\tfrac12e^2$:

$$\dot\theta=-\gamma\,e\,\frac{\partial e}{\partial\theta}$$

For example, for an unknown plant gain $k$ with a feedforward gain $\theta$ ($y=kG(s)\theta r$ and model $y_m=k_0G(s)r$), the sensitivity derivative is $\partial e/\partial\theta=kG(s)r=(k/k_0)\,y_m$, giving $\dot\theta=-\gamma'\,y_m\,e$ with $\gamma'=\gamma k/k_0$. The MIT rule has no general stability guarantee: for large adaptation gain or large reference amplitude the loop can become unstable, so Lyapunov-based laws are preferred whenever they apply.

#### State-Feedback MRAC for Multivariable Systems

Consider $\dot x=Ax+B\Lambda u$ with unknown $A$, an unknown positive diagonal matrix $\Lambda$ (actuator effectiveness), known $B$, and reference model $\dot x_m=A_mx_m+B_mr$ with $A_m$ Hurwitz. The **matching conditions** require ideal gains $K_x^*$, $K_r^*$ satisfying

$$A+B\Lambda K_x^{*\top}=A_m,\qquad B\Lambda K_r^{*\top}=B_m$$

With $u=K_x^\top x+K_r^\top r$ and $e=x-x_m$, the error dynamics are

$$\dot e=A_m\,e+B\Lambda\big(\tilde K_x^\top x+\tilde K_r^\top r\big),\qquad\tilde K=K-K^*$$

Let $P\succ0$ solve $A_m^\top P+PA_m=-Q$ for a chosen $Q\succ0$. The adaptation laws

$$\dot K_x=-\Gamma_x\,x\,e^\top PB,\qquad\dot K_r=-\Gamma_r\,r\,e^\top PB$$

with $\Gamma_x,\Gamma_r\succ0$ give $\dot V=-e^\top Qe\le0$ for $V=e^\top Pe+\mathrm{tr}\big(\tilde K_x^\top\Gamma_x^{-1}\tilde K_x\Lambda\big)+\mathrm{tr}\big(\tilde K_r^\top\Gamma_r^{-1}\tilde K_r\Lambda\big)$, so the tracking error converges to zero. The assumptions (state measurable, matched uncertainty, known sign of $\Lambda$, $A_m$ chosen consistent with the matching conditions) are essential: where they fail, additional machinery (output feedback designs, uncertainty compensation, robust modifications) is needed. If the sign of the high-frequency gain is unknown, Nussbaum-type gains can be used at the cost of poor transients.

#### Output-Feedback MRAC

When only the output is measured and the plant has relative degree greater than one, the classical designs add filters of the input and output to build a regressor and use an error model whose transfer function must be **strictly positive real (SPR)** for a Lyapunov argument to hold. For relative degree one, a reference model with SPR transfer function yields a direct adaptation law; for higher relative degree, an *augmented error* or additional filtering is required [Inference: details depend on the formulation, for example Monopoli's augmented error, so consult a specific design reference before implementation]. The complexity of these constructions is one reason why practitioners often prefer state-feedback MRAC with an observer or an STR for output-feedback problems.

#### Robust Modifications

The basic adaptive laws were shown to be fragile: bounded disturbances can cause **parameter drift** (parameters grow without bound while the error stays small), and unmodeled high-frequency dynamics can destabilize the adaptive loop (this was demonstrated in the early 1980s by robustness analyses of standard MRAC schemes). Standard remedies:

| Modification | Adaptation Law (generic: $\dot\theta=-\Gamma\,\varphi\,e$) | Effect |
| --- | --- | --- |
| **Projection** | $\dot\theta=\mathrm{Proj}(\theta,-\Gamma\varphi e)$ | Keeps $\theta$ inside a known convex bounded set; the preferred modern remedy when bounds are known |
| **$\sigma$-modification (leakage)** | $\dot\theta=-\Gamma(\varphi e+\sigma\theta)$ | Adds damping that bounds the parameters; sacrifices exact convergence of $e$ to zero |
| **$e$-modification** | $\dot\theta=-\Gamma(\varphi e+\sigma|e|\theta)$ | Leakage proportional to the error, so the nominal behavior is less affected near $e=0$ |
| **Dead zone** | Stop adapting when $|e|<\delta$ | Prevents adaptation to noise and unmodeled effects; tracking error bounded by $\delta$ |
| **Normalization** | Divide the update by $1+\varphi^\top\varphi$ | Bounds the update size for large signals |
| **Filtered or slowed adaptation, rate limits** | Low-pass the adaptation signal | Reduces excitation of unmodeled dynamics |

#### Variants and Extensions

- **Composite MRAC:** the adaptation uses both the tracking error and a *prediction error* of a parameter estimator, improving parameter convergence and transients.
- **Concurrent learning:** stored (recorded) data are used in the adaptation law alongside current data, so that parameter convergence requires only a finite-rank condition on the recorded data, not persistent excitation.
- **$\mathcal{L}_1$ adaptive control:** inserts a low-pass filter in the control channel so that fast adaptation does not demand a high-bandwidth control signal; the theory gives transient performance bounds that improve with the adaptation rate while the filter guarantees robustness within its bandwidth.
- **Adaptive control with input saturation:** modified reference models or error modifications that account for the saturated input prevent the adaptation from reacting to errors that are caused by actuator limits.
- **Multiple-model and switching adaptive control:** a bank of estimators or controllers with supervisory switching handles large or abrupt parameter jumps faster than continuous adaptation.

#### Discrete-Time Implementation

Implementing the adaptation law at a sampling period $T_s$ by forward Euler integration gives, for the normalized gradient form,

$$\theta_{k+1}=\theta_k-T_s\,\Gamma\,\frac{\varphi_k\,e_k}{1+\varphi_k^\top\varphi_k}$$

with the parameter vector clamped to its projection set. The controller is evaluated first (using the current $\theta_k$) and the update is applied afterward, so the control computation is not delayed by the adaptation. Large $\Gamma T_s$ products can destabilize the discretized adaptation; choose $\Gamma$ so that the adaptation is much slower than the sampling rate and verify with simulation at the actual $T_s$.

#### Example: Scalar MRAC Simulation (Python)

An illustrative simulation of the scalar example with the Lyapunov adaptation law, integrated with a fixed-step Euler method (parameters are examples; Euler integration with a small step is used only for illustration).

```python
import numpy as np

# True plant:  y' = -a*y + b*u   (a = -1 makes it open-loop unstable); sign(b) known
a, b = -1.0, 3.0
# Reference model: ym' = -am*ym + bm*r
am, bm = 4.0, 4.0
g1, g2 = 5.0, 5.0                 # adaptation gains
sb = np.sign(b)

dt, t_end = 0.001, 60.0
n = int(t_end / dt)
y = ym = 0.0
th1 = th2 = 0.0                   # initial controller parameters (no prior knowledge)
log = np.zeros((n, 5))

for k in range(n):
    t = k * dt
    r = 1.0 if (t % 20.0) < 10.0 else -1.0       # square-wave reference (provides excitation)
    u = th1 * r - th2 * y
    e = y - ym

    ydot  = -a * y + b * u
    ymdot = -am * ym + bm * r
    th1dot = -g1 * sb * e * r                    # Lyapunov adaptation law
    th2dot = +g2 * sb * e * y

    y   += dt * ydot
    ym  += dt * ymdot
    th1 += dt * th1dot
    th2 += dt * th2dot
    log[k] = (t, e, th1, th2, u)

print("final parameters:", th1, th2)
print("ideal parameters:", bm / b, (am - a) / b)   # about 1.333 and 1.667
```

The reference signal switches sign periodically, which excites the loop; with a constant reference the tracking error would still vanish but the parameters would generally not reach their ideal values.

### Self-Tuning Regulators (STR)

#### Architecture

```mermaid
flowchart TD
    R[Reference r] --> C[Controller with adjustable parameters: R, S, T polynomials]
    C --> U[Control u]
    U --> P[Plant with unknown or drifting parameters]
    D[Disturbances and noise] --> P
    P --> Y[Output y]
    Y --> C
    U --> E[Recursive parameter estimator: RLS with forgetting]
    Y --> E
    E --> TH[Estimated plant parameters]
    TH --> DS[Controller design: pole placement, minimum variance, LQ, PID rules]
    SPEC[Design specifications: desired poles, weights, tuning rules] --> DS
    DS --> C
    SUP[Supervisor: excitation check, parameter bounds, saturation logic, fallback] -.gates.-> E
    SUP -.gates.-> DS
```

The loop has two time scales: the fast control loop and the slower parameter estimation and redesign. The design step recomputes the controller every sample (or every few samples) from the latest estimates, using the **certainty-equivalence principle**: the estimates are treated as the true parameters. This ignores estimation uncertainty and can cause poor transients while the estimates are still inaccurate; *cautious* or *dual* controllers account for uncertainty and probing but are more complex and rarely used in practice.

#### Plant Models

A common model is the discrete-time ARMAX structure with delay $d$ (in samples):

$$A(q^{-1})\,y_k=q^{-d}B(q^{-1})\,u_k+C(q^{-1})\,e_k$$

where $q^{-1}$ is the backward shift operator, $A,B,C$ are polynomials in $q^{-1}$, and $e_k$ is white noise. The special case $C=1$ is the ARX model, which is *linear in the parameters* and estimated by ordinary RLS. When $C\neq1$, **extended least squares (ELS)** or recursive maximum likelihood estimates the noise polynomial too, using estimated residuals in the regressor; convergence analysis of ELS typically requires a condition such as $C(z)-\tfrac12$ being SPR.

#### Controller Structure: RST Form

A general linear two-degree-of-freedom controller is

$$R(q^{-1})\,u_k=T(q^{-1})\,r_k-S(q^{-1})\,y_k$$

with feedback polynomials $R,S$ and a feedforward polynomial $T$. The closed-loop characteristic polynomial is $AR+q^{-d}BS$.

#### Design by Pole Placement

Given the (estimated) $A$ and $B$, choose $R,S$ to solve the **Diophantine equation**

$$A\,R+q^{-d}B\,S=A_{cl}$$

where $A_{cl}=A_mA_o$ contains the desired closed-loop poles ($A_m$) and an observer polynomial ($A_o$) whose degree is chosen high enough that a causal solution exists. Well-damped plant zeros may be canceled (factor $B=B^+B^-$ and keep $B^+$ in the closed-loop polynomial); poorly damped or unstable zeros must not be canceled. The solution uses polynomial arithmetic (Sylvester matrix); it requires $A$ and $B$ to be coprime, and the solution becomes ill-conditioned as the estimated model approaches a pole-zero cancellation.

**Worked example (indirect STR, first-order plant).** Plant: $y_{k+1}=-a\,y_k+b\,u_k$ (delay of one sample). Control law $u_k=t_0\,r_k-s_0\,y_k$ (here $R=1$, $S=s_0$, $T=t_0$). The closed loop is

$$y_{k+1}=-(a+b\,s_0)\,y_k+b\,t_0\,r_k$$

To obtain the closed-loop pole $p_m$ and unity DC gain, choose

$$s_0=-\frac{p_m+a}{b},\qquad t_0=\frac{1-p_m}{b}$$

For $a=-0.9$, $b=0.1$, $p_m=0.5$: $s_0=-(0.5-0.9)/0.1=4$ and $t_0=0.5/0.1=5$, which indeed gives $-(a+bs_0)=-(-0.9+0.4)=0.5$. In the STR, $a$ and $b$ are replaced by RLS estimates $\hat a_k,\hat b_k$ obtained from $y_{k+1}=\varphi_k^\top\theta$, with $\varphi_k=[-y_k,\;u_k]^\top$ and $\theta=[a,\;b]^\top$, and $s_0,t_0$ are recomputed every sample.

#### Minimum Variance and Generalized Minimum Variance Control

For the ARMAX model with delay $d$, use the Diophantine identity $C=AF+q^{-d}G$ with $\deg F=d-1$. Then the $d$-step-ahead output is

$$y_{k+d}=\frac{BF}{C}\,u_k+\frac{G}{C}\,y_k+F\,e_{k+d}$$

Setting the predictable part to zero gives the **minimum variance control** law

$$u_k=-\frac{G}{BF}\,y_k$$

which yields $y_k=F\,e_k$, the smallest achievable output variance for the model. It requires $B$ to be stable (minimum-phase plant); otherwise the control signal grows without bound. **Generalized minimum variance** adds a control-effort penalty (minimizing $E\{(Py_{k+d}+Qu_k-Rr_k)^2\}$) and extends the applicability to non-minimum-phase plants. The classical **self-tuning regulator** of this type estimates the parameters of the $d$-step predictor model directly (an *implicit* or direct STR), so that the control law needs no Diophantine solution online.

#### Other Design Rules Used in STRs

- **LQ and LQG self-tuners:** solve a Riccati equation (or spectral factorization) online for the estimated model; more computation, good for MIMO and for non-minimum-phase plants.
- **Self-tuning PID:** estimate a low-order model (first-order plus dead time, or second-order) and apply tuning rules (pole placement, lambda tuning, internal-model-control-based rules) to update the PID parameters; widely used in process control and PLC libraries.
- **Relay autotuning:** an on-demand experiment in which the controller output is replaced by a relay of amplitude $d$, producing a limit cycle of amplitude $a$ and period $P_u$. The describing-function estimate of the ultimate gain is



  $$K_u=\frac{4d}{\pi a}$$

  and tuning rules use $K_u$ and $P_u$ (for instance the Ziegler–Nichols PID rule $K_p=0.6K_u$, $T_i=0.5P_u$, $T_d=0.125P_u$, which is aggressive and is usually softened in practice). The relay test is attractive because the amplitude of the oscillation is controlled by $d$ and the experiment is short.

#### Practical Estimator Issues

| Issue | Description | Remedy |
| --- | --- | --- |
| **Covariance windup / blow-up** | With $\lambda<1$ and little excitation, $P$ grows exponentially, so a later disturbance causes a huge parameter jump | Freeze updates when excitation is low, variable or directional forgetting, upper bound on $\mathrm{tr}(P)$, covariance resetting |
| **Lack of excitation in closed loop** | Good regulation reduces signal activity; parameters become unidentifiable | Reference changes, small probing signals (dither), update only when $\varphi$ is large enough |
| **Closed-loop identifiability** | Feedback correlates input and noise; with a fixed low-order controller some parameter combinations cannot be separated | Ensure controller order or time variation or external excitation provides identifiability |
| **Numerical conditioning** | Loss of symmetry or positive definiteness of $P$ in finite precision | Symmetrize $P$, use square-root or UD-factorized RLS, use double precision where feasible |
| **Estimated model near cancellation** | Diophantine solution becomes ill-conditioned; very large controller gains | Check coprimeness measures, bound the gains, fall back to the previous controller |
| **Sign or magnitude of $\hat b$ near zero** | Division by $\hat b$ in the design (as in the worked example) | Projection of $\hat b$ onto $[b_{min},b_{max}]$ with known sign |
| **Start-up transients** | Initial estimates are poor, certainty equivalence applies a wrong controller | Initialize with a nominal model, limit control and rate, delay adaptation until initial excitation |
| **Noise bias** | Least-squares estimates are biased when noise is colored and the noise model is wrong | ELS, instrumental variables, prefilters |

#### Example: Indirect STR with RLS and Pole Placement (Python)

An illustrative simulation of the first-order worked example, including a noisy plant, an RLS estimator with forgetting, projection of $\hat b$, and an output clamp. Parameter values are examples.

```python
import numpy as np

rng = np.random.default_rng(0)
a_true, b_true = -0.9, 0.1        # unknown to the controller
pm = 0.5                          # desired closed-loop pole
lam = 0.99                        # forgetting factor
u_lim = 50.0

theta = np.array([0.0, 0.05])     # initial estimate of [a, b]; sign of b assumed known (> 0)
P = 1000.0 * np.eye(2)
y = 0.0
hist = []

for k in range(1000):
    r = 1.0 if (k // 100) % 2 == 0 else -1.0       # square-wave reference for excitation
    a_hat, b_hat = theta
    b_hat = max(b_hat, 1e-3)                        # projection: keep b_hat positive and away from zero

    s0 = -(pm + a_hat) / b_hat                      # certainty-equivalence pole placement
    t0 = (1.0 - pm) / b_hat
    u = np.clip(t0 * r - s0 * y, -u_lim, u_lim)

    y_next = -a_true * y + b_true * u + 0.01 * rng.standard_normal()

    phi = np.array([-y, u])                         # y_{k+1} = phi^T [a, b]
    K = P @ phi / (lam + phi @ P @ phi)
    theta = theta + K * (y_next - phi @ theta)
    P = (P - np.outer(K, phi @ P)) / lam
    P = 0.5 * (P + P.T)                             # keep P symmetric

    hist.append((k, a_hat, b_hat, y_next, u))
    y = y_next

print("final estimate [a, b]:", theta, " true:", [a_true, b_true])
```

#### Embedded Implementation of RLS (C)

```c
#include <math.h>

#define NP 2                         /* number of parameters */

typedef struct {
    float theta[NP];                 /* parameter estimates                  */
    float P[NP][NP];                 /* covariance matrix                    */
    float lambda;                    /* forgetting factor (0.95 ... 1.0)     */
    float trace_max;                 /* covariance windup guard              */
    float excite_min;                /* minimum phi'phi to allow an update   */
} rls_t;

/* One RLS update: y = phi' * theta + noise. Returns 1 if an update was applied. */
int rls_update(rls_t *r, const float phi[NP], float y)
{
    float energy = 0.0f;
    for (int i = 0; i < NP; i++) energy += phi[i] * phi[i];
    if (energy < r->excite_min) return 0;           /* not enough excitation: freeze */

    float Pphi[NP];
    float denom = r->lambda;
    for (int i = 0; i < NP; i++) {
        Pphi[i] = 0.0f;
        for (int j = 0; j < NP; j++) Pphi[i] += r->P[i][j] * phi[j];
        denom += phi[i] * Pphi[i];
    }

    float err = y;
    for (int i = 0; i < NP; i++) err -= phi[i] * r->theta[i];

    float K[NP];
    for (int i = 0; i < NP; i++) {
        K[i] = Pphi[i] / denom;
        r->theta[i] += K[i] * err;
    }

    /* P = (P - K * (phi' P)) / lambda, with phi' P = Pphi' for symmetric P */
    for (int i = 0; i < NP; i++)
        for (int j = 0; j < NP; j++)
            r->P[i][j] = (r->P[i][j] - K[i] * Pphi[j]) / r->lambda;

    /* Enforce symmetry and bound the trace to avoid covariance blow-up */
    float tr = 0.0f;
    for (int i = 0; i < NP; i++)
        for (int j = i + 1; j < NP; j++) {
            float s = 0.5f * (r->P[i][j] + r->P[j][i]);
            r->P[i][j] = s;  r->P[j][i] = s;
        }
    for (int i = 0; i < NP; i++) tr += r->P[i][i];
    if (tr > r->trace_max) {
        float scale = r->trace_max / tr;
        for (int i = 0; i < NP; i++)
            for (int j = 0; j < NP; j++) r->P[i][j] *= scale;
    }
    return 1;
}
```

For adaptive laws of MRAC type on a microcontroller, the same pattern applies: compute the control with the current parameters, then update $\theta$ with a normalized gradient step and clamp it to its projection set.

### MRAC and STR Compared

| Aspect | MRAC | STR |
| --- | --- | --- |
| **Design philosophy** | Make the plant follow a reference model | Estimate a plant model, then design a controller for it |
| **Typical form** | Direct (adapt controller parameters) | Indirect (estimate plant) or implicit/direct |
| **Time base** | Often continuous time; implemented discretely | Natively discrete time |
| **Stability tool** | Lyapunov functions, Barbalat's lemma | Recursive-identification analysis (ODE method), positive-realness conditions, supervisory logic |
| **Noise treatment** | Deterministic framework; noise handled by robust modifications | Stochastic framework (ARMAX, minimum variance); noise models explicit |
| **Information on the plant** | Matching conditions, sign of high-frequency gain, relative degree | Model order and delay; minimum-phase for minimum-variance designs |
| **Parameter estimates** | By-product; converge only under PE | Primary object; usable for monitoring and diagnostics |
| **Strengths** | Fast tracking guarantees, explicit transient design via the reference model | Flexible design rules (pole placement, LQ, PID), good fit with PLC and process control practice |
| **Weaknesses** | Sensitivity to unmodeled dynamics and noise without modifications | Certainty-equivalence transients, excitation requirements, numerical issues in estimation |

### Design and Tuning Guidelines

These are heuristics; validate each by simulation and testing on the actual plant.

- **Reference model:** pick damping and bandwidth that the plant and actuators can realistically achieve (limit the reference model bandwidth well below the actuator saturation and unmodeled-dynamics frequencies).
- **Adaptation gain:** larger gains speed up adaptation but increase oscillation, noise sensitivity, and the risk of exciting unmodeled dynamics; choose the adaptation rate slower than the dominant closed-loop dynamics unless the robustness analysis supports faster adaptation.
- **Initial parameters:** start from a nominal robust design (for example, from a prior identification or a digital twin) so the adaptation begins near the desired controller; use projection bounds around the physically plausible range.
- **Forgetting factor and initial covariance (STR):** large initial $P$ gives fast initial convergence but aggressive early updates; $\lambda$ near 1 gives low noise sensitivity but slow tracking.
- **Excitation:** schedule reference changes or low-amplitude probing signals; update parameters only when signals carry information.
- **Sampling period:** fast enough for the loop bandwidth (a common heuristic is 10 to 20 samples per closed-loop rise time) but not so fast that the estimation problem becomes ill-conditioned (very fast sampling makes discrete-time models nearly singular).
- **Saturation handling:** stop or modify adaptation when the actuator is saturated, since the resulting error does not reflect parameter mismatch.

### Safety, Supervision, and Platform Considerations

- **Supervisory logic:** wrap the adaptive controller in a supervisor that monitors parameter bounds, estimator covariance, tracking error, control activity, and saturation; if limits are violated, freeze adaptation, revert to the last good parameter set, or switch to a fixed robust controller.
- **Parameter-set management:** store verified parameter sets in non-volatile memory for restart, with bumpless transfer when adaptation is enabled or disabled.
- **Computation:** RLS with a few parameters is inexpensive (cost grows roughly with the square of the number of parameters); polynomial design and Riccati-based designs cost more, so redesign may be run at a slower rate than the control loop.
- **PLC deployment:** adaptive or autotuning PID blocks are common in vendor libraries; custom STR or MRAC logic can be written in IEC 61131-3 Structured Text or deployed as compiled code called from a cyclic task. Features and limits differ by vendor; use fixed task periods, deterministic execution, and range checks on all adapted parameters.
- **Certification:** time-varying nonlinear controllers are harder to verify than fixed-gain ones; safety-related functions generally use a fixed, certified controller or monitor, with the adaptive layer limited to non-safety performance tuning [Inference: requirements depend on the sector and applicable standards].

### CPS and Industry 4.0 Considerations

- **Parameters as health indicators:** slowly drifting estimates (friction, inertia, gain, time constant, dead time) indicate wear, fouling, or fault conditions; log them and feed them into condition-monitoring and predictive-maintenance analytics.
- **Fleet learning:** share estimated parameter ranges across identical machines to set initial values and projection bounds, and to detect machines whose behavior deviates from the fleet.
- **Digital-twin initialization and validation:** use the twin to generate initial models, test adaptation under simulated faults and changeovers, and validate parameter bounds before deployment.
- **Recipe and product changeovers:** trigger re-adaptation (or switch among stored parameter sets) on a recipe change received from the manufacturing execution layer, and enable probing only in safe states.
- **Networked and distributed loops:** communication delay and jitter enter the plant model seen by the estimator; adaptive schemes should be tested with realistic delays, and adaptation should be gated when data are stale or missing.
- **Security and integrity:** authenticate changes to adaptation gains, bounds, and reference models; log parameter trajectories for audit; protect against adversarial manipulation of measurements, since the adaptation law amplifies persistent signal manipulation into parameter changes.

### Verification and Testing

1. **Simulation with step changes in plant parameters:** change gain, time constants, and delay mid-run and compare adaptation transients with a fixed controller.
2. **Robustness tests:** add measurement noise, bounded disturbances, unmodeled high-frequency dynamics, actuator rate limits, saturation, and sampling delay; check for parameter drift over long runs.
3. **Excitation tests:** run with constant and low-activity references to verify behavior without persistent excitation (no unbounded covariance, no parameter drift).
4. **Monte Carlo analysis:** random initial parameters and plant variations to examine the distribution of transient errors and worst-case control activity.
5. **Software-, processor-, and hardware-in-the-loop:** run the implemented estimator and controller code against a simulated plant, then on the target hardware with fault injection (sensor dropout, stuck actuator, communication loss).
6. **Commissioning:** start with small adaptation gains and tight parameter bounds, enable adaptation under supervision, and widen the bounds gradually while logging parameters, errors, and supervisor events.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| No robust modification in basic MRAC | Parameter drift or instability with noise or unmodeled dynamics | Projection, leakage, dead zone, normalization |
| Unknown sign of the high-frequency gain | Adaptation drives the loop in the wrong direction | Verify the sign by physical reasoning or a short experiment; use Nussbaum gains with caution |
| Reference model unachievable | Parameters saturate or diverge while trying to match the impossible | Match relative degree, respect actuator limits, choose a realistic bandwidth |
| Too high an adaptation gain | Oscillation, excitation of unmodeled dynamics | Reduce $\Gamma$, filter the adaptation signal, simulate with unmodeled dynamics |
| Forgetting with no excitation | Covariance windup, sudden parameter jumps | Excitation check, bounded covariance, directional forgetting |
| Estimating in closed loop without excitation | Biased or unidentifiable estimates | Add reference activity or dither; use identifiability checks |
| Dividing by an estimate near zero | Huge controller gains | Projection on the estimate, minimum-magnitude clamp |
| Canceling unstable or poorly damped plant zeros | Hidden unstable modes, ringing | Cancel only well-damped zeros; use generalized minimum variance or pole placement without cancellation |
| Adaptation during actuator saturation | Wrong parameter updates, windup | Stop adaptation or use saturation-aware error modification |
| Treating certainty equivalence as a guarantee | Poor transients during early adaptation | Initialize from a nominal design; rate- and amplitude-limit the control |
| No fallback | Unsafe behavior when adaptation fails | Supervisor with fixed robust fallback controller |

**Conclusion**

Adaptive control gives a controller the ability to adjust itself to uncertain or changing plants. MRAC drives the plant toward a reference model with adaptation laws derived from Lyapunov functions, delivering guaranteed tracking-error convergence under matching assumptions, while self-tuning regulators combine recursive estimation (usually RLS) with a design rule such as pole placement, minimum variance, LQ, or PID tuning and apply the result under the certainty-equivalence principle. Both depend on practical engineering around the core algorithms: projection and other robustness modifications, sufficient excitation and estimator safeguards, saturation-aware adaptation, supervisory logic with a fixed fallback controller, and careful discrete-time implementation. The parameter estimates themselves are valuable CPS data for monitoring and maintenance. Guarantees hold only under the assumptions stated for each scheme, and performance on a real plant must be confirmed by simulation and testing, since it varies with the plant, noise, excitation, sampling rate, and implementation platform.

**Related Topics**

- Lyapunov stability theory, Barbalat's lemma, and strictly positive real systems
- System identification: least squares, instrumental variables, extended least squares, prediction-error methods
- Persistent excitation and closed-loop identification
- Robust adaptive control, projection operators, and parameter drift
- $\mathcal{L}_1$ adaptive control and fast adaptation
- Composite adaptation and concurrent learning
- Adaptive PID, relay feedback autotuning, and IMC-based tuning rules
- Pole placement and the Diophantine equation (RST controllers)
- Minimum variance, generalized minimum variance, and LQG self-tuners
- Dual control and cautious control
- Multiple-model adaptive control and supervisory switching
- Gain scheduling and linear parameter-varying control
- Adaptive neural-network and learning-based control
- Condition monitoring and predictive maintenance from estimated parameters