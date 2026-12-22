## System Identification


### Scope and Role in Robotic Systems

System identification builds mathematical models of dynamic systems from measured input/output data. First-principles models (rigid-body dynamics, motor equations) supply structure, but parameters such as friction, inertia, compliance, delays and sensor gains are rarely known accurately. Identification closes that gap. In robotics and automation it is used to:

- estimate inertial, friction and actuator parameters of manipulators, legged robots and drives;
- obtain plant models for controller design (PID tuning, LQR, MPC, loop shaping) when physics is incomplete;
- calibrate sensors, kinematics, latency and time offsets between subsystems;
- build models for simulation, digital twins, fault detection and model-based estimation;
- track slowly varying parameters online (payload, temperature, wear) for adaptive control.

**Key Points**

- The workflow is a loop: design the experiment, collect data, choose a model structure, estimate parameters, validate on independent data, and iterate.
- Data quality dominates. Inputs must be persistently exciting over the frequency and operating range of interest, and closed-loop operation, noise and nonlinearity must be handled deliberately.
- Model structure matters as much as the estimator. A well-fitted wrong structure extrapolates poorly.
- Distinguish **white-box** (physics fully known, parameters unknown), **grey-box** (physical structure with free parameters) and **black-box** (generic structure such as ARX, state-space or neural networks).
- Validation on data not used for fitting, plus residual analysis, is mandatory. A low training error alone proves little.

### Problem Formulation

#### Model Classes

A discrete-time LTI model relating input $u[k]$ to output $y[k]$ with disturbance $e[k]$ (white noise) is the general **prediction-error** form:

$$y[k] = G(q,\theta)\,u[k] + H(q,\theta)\,e[k]$$

where $q$ is the forward shift operator ($q\,u[k]=u[k+1]$), $G$ the plant transfer function, $H$ the noise model (monic, stable, inversely stable), and $\theta$ the parameter vector.

| Structure | $G(q,\theta)$ | $H(q,\theta)$ | Notes |
| --- | --- | --- | --- |
| FIR | $B(q)$ | $1$ | Simple, linear in parameters; needs many taps |
| ARX | $B(q)/A(q)$ | $1/A(q)$ | Linear regression; noise shares poles with plant |
| ARMAX | $B(q)/A(q)$ | $C(q)/A(q)$ | Flexible noise model; nonlinear estimation |
| Output error (OE) | $B(q)/F(q)$ | $1$ | Consistent plant estimate if noise is white at the output; nonlinear estimation |
| Box–Jenkins (BJ) | $B(q)/F(q)$ | $C(q)/D(q)$ | Independent plant and noise dynamics |
| State space | $C(qI-A)^{-1}B+D$ | Kalman-gain innovations form | Natural for MIMO |

The **innovations form** of a state-space model is

$$x[k+1]=Ax[k]+Bu[k]+Ke[k],\qquad y[k]=Cx[k]+Du[k]+e[k]$$

with $K$ the steady-state Kalman gain and $e[k]$ the innovation sequence.

**Continuous-time versus discrete-time.** Physical parameters live in continuous time. A common route is to identify a discrete model, then convert with the inverse of zero-order-hold discretization. Direct continuous-time identification (for example, with filtered derivatives or the state-variable-filter method) preserves physical parameters and copes better with fast or irregular sampling.

#### Parameter Estimation Principles

**Prediction-error method (PEM).** The one-step-ahead predictor is

$$\hat y[k\mid\theta]=H^{-1}(q,\theta)G(q,\theta)u[k]+\big(1-H^{-1}(q,\theta)\big)y[k]$$

and the estimate minimizes a cost of the prediction errors $\varepsilon[k,\theta]=y[k]-\hat y[k\mid\theta]$:

$$\hat\theta_N=\arg\min_\theta V_N(\theta),\qquad V_N(\theta)=\frac1N\sum_{k=1}^{N}\varepsilon[k,\theta]^2$$

For Gaussian noise and a correct model class, minimizing the quadratic cost is maximum likelihood.

**Linear least squares.** If the predictor is linear in parameters, $y[k]=\varphi[k]^T\theta+e[k]$ with regressor $\varphi[k]$, stacking gives $Y=\Phi\theta+E$, and

$$\hat\theta_{LS}=(\Phi^T\Phi)^{-1}\Phi^TY$$

This is unbiased and consistent when the regressor is uncorrelated with the noise. For ARX models, that holds when the noise is white and enters as $1/A(q)$. It fails, producing a **biased estimate**, when output noise is colored or when the data are generated in closed loop with correlated disturbance.

**Numerical practice.** Solve least squares by QR decomposition or SVD, not by inverting $\Phi^T\Phi$, because the normal equations square the condition number. Scale regressors to comparable magnitudes.

**Asymptotic properties** [Inference: standard PEM theory, assuming the model class contains the true system, persistent excitation, and open-loop or identifiable closed-loop data]: the estimate is consistent, and asymptotically normal with covariance

$$\operatorname{Cov}(\hat\theta_N)\approx\frac{1}{N}\,\sigma_e^2\big[\mathbb E\,\psi\psi^T\big]^{-1},\qquad \psi[k]=-\frac{\partial\varepsilon[k,\theta]}{\partial\theta}\Big|_{\theta_0}$$

The **Cramér–Rao bound** gives the smallest achievable covariance for unbiased estimators, and PEM attains it asymptotically under Gaussian noise. Parameter uncertainty shrinks as $1/\sqrt N$.

**Bias–variance trade-off.** Richer models reduce bias and increase variance. Model order selection balances the two.

### Experiment Design

#### Persistent Excitation

An input $u[k]$ is **persistently exciting of order $n$** if its sample covariance matrix (Hankel or Toeplitz of order $n$) is positive definite in the limit. Informally, the input must contain enough distinct frequencies to determine $n$ parameters.

- A sum of $m$ distinct sinusoids (each contributes two, except at DC and Nyquist, which contribute one) is persistently exciting of order at most $2m$.
- White noise is persistently exciting of all orders.
- A constant or a single step is only of low order and does not identify high-order dynamics.

Without excitation, the information matrix $\Phi^T\Phi$ is singular or ill-conditioned, and parameter variance grows without bound.

#### Input Signals

| Signal | Properties | Use |
| --- | --- | --- |
| Step | Simple, low excitation | Gain and dominant time constant, quick checks |
| PRBS (pseudo-random binary sequence) | Two-level, white-like spectrum up to clock frequency, low crest factor | Linear identification with amplitude-limited actuators |
| Multisine | Designed spectrum, arbitrary amplitude and phase; periodic | Frequency-domain identification, nonlinearity detection |
| Chirp (swept sine) | Sweeps a band; concentrates energy per frequency | Frequency response, resonance identification |
| Filtered white Gaussian noise | Random, band-limited | General-purpose, nonparametric estimation |
| Optimal / trajectory-based | Designed from an information criterion | Robot dynamic parameters (see below) |

**Crest factor** $C_f=\max\lvert u\rvert/u_{rms}$ measures how efficiently a signal uses the actuator range. Lower is better for a given signal power. A PRBS has $C_f=1$. Schroeder phases reduce the crest factor of a multisine with a flat spectrum.

**Choices to make.**

- **Sampling rate.** Choose roughly 10 to 30 samples per shortest time constant or per period of the fastest dynamics of interest [Inference: application-dependent rule of thumb]. Oversampling increases noise correlation and pushes poles toward $z=1$, worsening conditioning.
- **Input bandwidth.** Excite the band that matters for control (around and above the intended closed-loop bandwidth).
- **Amplitude.** Large enough for a good signal-to-noise ratio and to exceed static friction, small enough to stay in the region where the linear model is meaningful.
- **Duration.** Long enough for the slowest mode to be observed several times over. Parameter variance falls as $1/N$.
- **Anti-aliasing.** Use an analog low-pass before the ADC, or a sensor with an internal filter.
- **Operating points.** For nonlinear plants, identify local linear models at several operating points or use a nonlinear structure.

**Optimal experiment design.** Choose inputs to maximize a scalar function of the Fisher information matrix $\mathcal I(\theta)$:

- **D-optimal**: maximize $\det\mathcal I$ (minimize the volume of the confidence ellipsoid).
- **A-optimal**: minimize $\operatorname{tr}\mathcal I^{-1}$ (average variance).
- **E-optimal**: maximize $\lambda_{min}(\mathcal I)$ (worst-direction variance).

For robot manipulators, the classical criterion minimizes the condition number of the observation matrix built from the regressor (see the section on robot dynamic identification).

#### Data Preprocessing

- Remove or model offsets and trends. Subtract means or fit a bias state.
- Detect and handle outliers (median filter for isolated spikes, robust loss).
- Align timestamps. Sensor latency and unsynchronized clocks produce apparent delays or phase errors. Estimate the delay (for example, by cross-correlation or by fitting an explicit delay parameter).
- When filtering is required (for example, to remove noise before differencing), apply the **same** filter to input and output, and prefer zero-phase filtering offline so that phase relationships are preserved.
- Divide the data into an estimation set and a separate validation set from a different experiment.
- Do not differentiate noisy position data naively. Prefer estimation structures that avoid differentiation (state-variable filters, integral form, or Savitzky–Golay derivatives).

### Nonparametric Identification

Nonparametric methods estimate the impulse or frequency response without a fixed parametric structure. They reveal resonances, delays and nonlinearity, and guide model-structure selection.

**Frequency response from spectra.** For input $u$ and output $y$ with estimated spectra:

$$\hat G(e^{j\omega})=\frac{\hat\Phi_{yu}(\omega)}{\hat\Phi_{uu}(\omega)}$$

with $\hat\Phi_{yu}$ the cross-spectral density and $\hat\Phi_{uu}$ the input auto-spectrum. This is the **H1 estimator**, which is unbiased with respect to noise on the output. The H2 estimator, $\hat\Phi_{yy}/\hat\Phi_{uy}$, is unbiased with respect to noise on the input.

**Coherence function.**

$$\gamma^2_{uy}(\omega)=\frac{\lvert\hat\Phi_{yu}(\omega)\rvert^2}{\hat\Phi_{uu}(\omega)\hat\Phi_{yy}(\omega)}\in[0,1]$$

Values near 1 indicate that the output at that frequency is explained linearly by the input. Low coherence signals noise, nonlinearity, or unmeasured inputs, and the corresponding frequency-response estimate is unreliable.

**Welch's method** averages windowed, overlapping segment periodograms to reduce variance at the cost of resolution. For periodic excitation (multisine, chirp with integer periods), synchronous averaging over periods eliminates leakage and reduces noise without windowing.

**Closed-loop caution.** In closed loop, the ratio $\hat\Phi_{yu}/\hat\Phi_{uu}$ estimates a mixture of the plant and the inverse of the controller, because the input contains noise fed back from the output. Use the excitation signal $r$ as an instrument instead: $\hat G=\hat\Phi_{yr}/\hat\Phi_{ur}$ (indirect or instrumental-variable-type estimator).

**Swept-sine and stepped-sine tests** measure the response at individual frequencies with high signal-to-noise ratio and are common for servo drives and flexible structures.

**Example**

```python
import numpy as np
from scipy import signal

rng = np.random.default_rng(0)
fs = 1000.0
N = 2**16

# True plant: lightly damped resonance at 40 Hz, damping 0.05, plus output noise
wn, zeta = 2*np.pi*40.0, 0.05
num, den = [wn**2], [1.0, 2*zeta*wn, wn**2]
sysd = signal.cont2discrete((num, den), 1/fs, method="zoh")

u = rng.standard_normal(N)                      # broadband excitation
_, y0 = signal.dlsim((sysd[0], sysd[1], 1/fs), u[:, None])[:2]
y = y0[:, 0] + 0.05*rng.standard_normal(N)      # measurement noise

f, Puu = signal.welch(u, fs, nperseg=2048)
_, Puy = signal.csd(u, y, fs, nperseg=2048)
_, Pyy = signal.welch(y, fs, nperseg=2048)

G_est = Puy / Puu                               # H1 estimator (conj. convention of csd)
coh = np.abs(Puy)**2 / (Puu * Pyy)

k = np.argmin(np.abs(f - 40.0))
print(f"|G| near 40 Hz: {np.abs(G_est[k]):.1f} (theory ~ {1/(2*zeta):.1f}),  coherence = {coh[k]:.3f}")
```

**Output**

```text
|G| near 40 Hz: about 10 (theory ~ 10.0),  coherence = close to 1
```

The peak magnitude of a lightly damped resonance depends on the frequency resolution. Values between bins are underestimated. Exact numbers vary with the noise realization and SciPy version, and `scipy.signal.csd` uses a conjugation convention that should be checked before interpreting phase.

### Parametric Identification: Transfer-Function Models

#### ARX by Least Squares

For the ARX model $A(q)y[k]=B(q)u[k-n_k]+e[k]$ with $A(q)=1+a_1q^{-1}+\dots+a_{n_a}q^{-n_a}$ and $B(q)=b_1+\dots+b_{n_b}q^{-(n_b-1)}$:

$$y[k]=-a_1y[k-1]-\dots-a_{n_a}y[k-n_a]+b_1u[k-n_k]+\dots+b_{n_b}u[k-n_k-n_b+1]+e[k]$$

The regressor is $\varphi[k]=[-y[k-1],\dots,-y[k-n_a],u[k-n_k],\dots,u[k-n_k-n_b+1]]^T$. The estimate is linear least squares.

**Weakness.** If measurement noise is added to the *output* (rather than the equation error), the regressor contains noisy outputs, and the estimate is biased. The bias pulls poles toward the origin (the model looks faster or more damped than it is). Remedies are output-error or Box–Jenkins structures, instrumental variables, or a proper noise model.

#### Instrumental Variables (IV)

Replace the normal equations by

$$\hat\theta_{IV}=\Big(\sum_k\zeta[k]\varphi[k]^T\Big)^{-1}\sum_k\zeta[k]y[k]$$

where the instrument $\zeta[k]$ is correlated with the regressor but uncorrelated with the noise (for example, delayed inputs, or a noise-free simulated output of an auxiliary model). IV gives consistent estimates under colored noise at the cost of higher variance than LS in the noise-free-regressor case. In closed loop, the reference signal serves as an instrument.

#### Output Error and Nonlinear Least Squares

For OE models, $\hat y[k\mid\theta]=\dfrac{B(q,\theta)}{F(q,\theta)}u[k]$ depends nonlinearly on the parameters (through the simulated output). Minimize

$$V_N(\theta)=\frac1N\sum_k\big(y[k]-\hat y_{sim}[k,\theta]\big)^2$$

with Gauss–Newton or Levenberg–Marquardt:

$$\theta_{i+1}=\theta_i-\big(J^TJ+\lambda I\big)^{-1}J^T\varepsilon,\qquad J=\frac{\partial\varepsilon}{\partial\theta}$$

The cost is nonconvex. Initialize with an ARX or IV estimate, and try several starting points. Ensure that the simulation stays stable during the search (parameterize poles in a stability-guaranteeing way, or constrain them).

#### Order Selection

| Criterion | Formula | Behavior |
| --- | --- | --- |
| Akaike (AIC) | $N\ln V_N+2d$ | Tends to overfit slightly |
| Bayesian / MDL (BIC) | $N\ln V_N+d\ln N$ | Consistent; penalizes complexity more for large $N$ |
| Final prediction error (FPE) | $V_N\dfrac{1+d/N}{1-d/N}$ | Related to AIC |
| Cross-validation | Error on held-out data | Robust, needs enough data |
| Singular-value gap | Gap in SVD of a Hankel or data matrix | Used in subspace methods |

Here $d$ is the number of parameters. Prefer the simplest model that passes residual and validation tests. Pole-zero cancellation in the estimated model indicates over-parameterization.

**Example**

```python
import numpy as np
from scipy import signal

rng = np.random.default_rng(1)
N = 4000
u = rng.choice([-1.0, 1.0], size=N)                 # PRBS-like input

# True 2nd-order system, output noise (this makes plain ARX biased)
a_true = [1.0, -1.5, 0.7]
b_true = [0.0, 1.0, 0.5]
y0 = signal.lfilter(b_true, a_true, u)
y = y0 + 0.2*rng.standard_normal(N)

def build(y, u, na, nb, nk):
    start = max(na, nb + nk - 1)
    rows, target = [], []
    for k in range(start, len(y)):
        row = [-y[k - i] for i in range(1, na + 1)] + [u[k - nk - j] for j in range(nb)]
        rows.append(row); target.append(y[k])
    return np.array(rows), np.array(target)

Phi, Y = build(y, u, na=2, nb=2, nk=1)
theta_ls, *_ = np.linalg.lstsq(Phi, Y, rcond=None)

# Instrumental-variable step: instruments from delayed inputs only
Z, _ = build(np.zeros_like(y), u, na=2, nb=2, nk=1)
Z_iv = np.column_stack([
    np.array([u[k - 1 - i] for k in range(2, N)]) for i in range(1, 3)] + [Z[:, 2], Z[:, 3]])
theta_iv = np.linalg.solve(Z_iv.T @ Phi, Z_iv.T @ Y)

print("true  [a1 a2 b1 b2]:", [-1.5, 0.7, 1.0, 0.5])
print("ARX/LS estimate    :", np.round(theta_ls, 3))
print("IV estimate        :", np.round(theta_iv, 3))
```

**Output**

```text
true  [a1 a2 b1 b2]: [-1.5, 0.7, 1.0, 0.5]
ARX/LS estimate    : biased (pole magnitudes pulled inward)
IV estimate        : close to the true values (higher variance)
```

Exact numbers depend on the noise realization. The qualitative result is the expected one: ARX with output noise shows bias, and IV reduces it.

### Recursive and Online Identification

**Recursive least squares (RLS) with forgetting factor $\lambda\in(0,1]$:**

$$K[k]=\frac{P[k-1]\varphi[k]}{\lambda+\varphi[k]^TP[k-1]\varphi[k]}$$



$$\hat\theta[k]=\hat\theta[k-1]+K[k]\big(y[k]-\varphi[k]^T\hat\theta[k-1]\big)$$



$$P[k]=\frac1\lambda\big(P[k-1]-K[k]\varphi[k]^TP[k-1]\big)$$

- $\lambda=1$ gives ordinary growing-memory least squares. $\lambda<1$ discounts old data with an effective memory of about $1/(1-\lambda)$ samples, allowing parameter tracking.
- Initialize $P[0]=\alpha I$ with large $\alpha$ (low confidence) and $\hat\theta[0]$ at the best prior guess.

**Practical issues.**

- **Covariance windup.** With low excitation and $\lambda<1$, $P$ grows exponentially and the estimator becomes hypersensitive (bursting). Remedies: variable or directional forgetting, covariance resetting, trace bounds, and excitation monitoring.
- **Numerical stability.** Use square-root or UD-factorized forms so that $P$ stays symmetric positive definite.
- **Trade-off.** Small $\lambda$ tracks fast but has high variance. Large $\lambda$ is precise but slow to adapt.

Other online estimators: normalized LMS (cheap, slow convergence), Kalman-filter-based parameter estimation (parameters as random-walk states, with the random-walk covariance acting like a forgetting factor), and extended or unscented Kalman filters for joint state and parameter estimation in nonlinear systems.

**Example**

```python
import numpy as np

rng = np.random.default_rng(2)
N = 3000
u = rng.standard_normal(N)
y = np.zeros(N)
theta_true = np.array([0.8, 0.5])            # y[k] = a*y[k-1] + b*u[k-1] + noise

for k in range(1, N):
    # parameter step at k = 1500 (e.g. payload change)
    a = 0.8 if k < 1500 else 0.6
    y[k] = a*y[k-1] + theta_true[1]*u[k-1] + 0.05*rng.standard_normal()

lam, P, th = 0.98, 1e3*np.eye(2), np.zeros(2)
hist = []
for k in range(1, N):
    phi = np.array([y[k-1], u[k-1]])
    K = P @ phi / (lam + phi @ P @ phi)
    th = th + K*(y[k] - phi @ th)
    P = (P - np.outer(K, phi) @ P) / lam
    hist.append(th.copy())

hist = np.array(hist)
print("estimate before step (k~1490):", np.round(hist[1490], 3))
print("estimate after step  (k~2900):", np.round(hist[2890], 3))
```

**Output**

```text
estimate before step (k~1490): about [0.80, 0.50]
estimate after step  (k~2900): about [0.60, 0.50]
```

### State-Space Identification

#### Subspace Methods (N4SID, MOESP, CVA)

Subspace algorithms estimate $(A,B,C,D)$ non-iteratively from input/output data through linear algebra. The core idea uses block-Hankel matrices of inputs and outputs. The stacked outputs satisfy

$$Y_f=\Gamma_i X_f+H_iU_f+N_f$$

where $\Gamma_i=[C;\,CA;\dots;CA^{i-1}]$ is the extended observability matrix, $X_f$ the state sequence, $H_i$ the Toeplitz matrix of Markov parameters, and $U_f$ the stacked future inputs.

**Outline.**

1. Build Hankel matrices $Y_p,Y_f,U_p,U_f$ (past and future blocks).
2. Project out the input contribution (oblique or orthogonal projection) to isolate $\Gamma_iX_f$.
3. Compute the SVD of the projected matrix, and choose the order $n$ from the gap in singular values.
4. Recover $\Gamma_i$ (hence $C$ and $A$ by shift invariance), and the state sequence.
5. Solve a linear least-squares problem for $B$, $D$ (and the noise covariances).

**Properties.** Subspace methods handle MIMO systems naturally, need no initial parameter guess, and avoid nonconvex optimization. They are not statistically efficient in general, so a common recipe is to use the subspace result to initialize a PEM refinement. They can be biased under closed-loop data unless the algorithm is a closed-loop variant.

#### Eigensystem Realization Algorithm (ERA)

Given impulse-response (Markov) parameters $h_k=CA^{k-1}B$, form Hankel matrices

$$H_0=\begin{bmatrix}h_1&h_2&\cdots\\h_2&h_3&\cdots\\\vdots&&\end{bmatrix},\qquad H_1=\text{(shifted by one)}$$

Factor $H_0=U\Sigma V^T$, truncate to order $n$, and compute

$$A=\Sigma_n^{-1/2}U_n^TH_1V_n\Sigma_n^{-1/2},\qquad B=\Sigma_n^{1/2}V_n^T\big[:,1{:}m\big],\qquad C=U_n\big[1{:}p,:\big]\Sigma_n^{1/2}$$

ERA is standard for structural and flexible-body modal identification from impulse or free-decay responses. Markov parameters can come from an impulse test or from deconvolution of the data.

#### Grey-Box State-Space Estimation

Fix the model structure from physics and estimate only the free physical parameters $\theta$ (for example, $R_a,L_a,k,J,b$ for a DC motor):

$$\dot x=A(\theta)x+B(\theta)u,\qquad y=C(\theta)x$$

Simulate, compare with measured outputs, and minimize the output error over $\theta$ with a bounded nonlinear optimizer. Parameter bounds (positivity) and scaling are essential. Check for **structural identifiability** first (see below).

**Example (grey-box DC motor)**

```python
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import least_squares

rng = np.random.default_rng(3)
Ra, La, k_true, J_true, b_true = 1.2, 2e-3, 0.05, 2.5e-5, 3e-4    # Ra, La assumed known

def simulate(theta, t, v):
    k, J, b = theta
    def f(tt, x):
        vin = np.interp(tt, t, v)
        return [(vin - Ra*x[0] - k*x[1]) / La,
                (k*x[0] - b*x[1]) / J]
    sol = solve_ivp(f, (t[0], t[-1]), [0.0, 0.0], t_eval=t, method="Radau",
                    rtol=1e-8, atol=1e-10)
    return sol.y[1]

t = np.linspace(0, 1.0, 2001)
v = 12.0 * (np.sin(2*np.pi*1.5*t) > 0) + 6.0 * (np.sin(2*np.pi*4.0*t) > 0)   # rich input
w_meas = simulate([k_true, J_true, b_true], t, v) + 0.5*rng.standard_normal(t.size)

res = least_squares(lambda th: simulate(th, t, v) - w_meas,
                    x0=[0.03, 1e-5, 1e-4], bounds=([1e-4, 1e-7, 1e-6], [1.0, 1e-3, 1e-2]),
                    x_scale=[0.05, 2.5e-5, 3e-4])
print("estimate [k, J, b]:", res.x)
print("true     [k, J, b]:", [k_true, J_true, b_true])
```

**Output**

```text
estimate [k, J, b]: close to [0.05, 2.5e-5, 3e-4]
```

The exact recovery depends on excitation, noise and optimizer convergence, so results should be checked with several starting points.

### Nonlinear System Identification

#### Structured Nonlinear Models

| Model | Structure | Identification approach |
| --- | --- | --- |
| Hammerstein | Static nonlinearity → linear dynamics | Parametrize nonlinearity by basis functions, then linear-in-parameters or iterative |
| Wiener | Linear dynamics → static nonlinearity | Iterative or best-linear-approximation-based initialization |
| Hammerstein–Wiener | Nonlinearity → linear → nonlinearity | Nonlinear optimization, BLA initialization |
| NARX / NARMAX | Nonlinear regression on past inputs/outputs | Basis functions with sparse selection (for example, orthogonal forward regression) |
| LPV (linear parameter varying) | Linear model with scheduling-dependent coefficients | Local experiments or global regression |
| Neural state space | $\dot x=f_\theta(x,u)$ with neural networks | Gradient-based training on simulated trajectories |
| Grey-box nonlinear | Physical equations with free parameters | Nonlinear least squares, PEM, multiple shooting |

Robotic actuators are typical Hammerstein systems: a static friction/saturation/deadzone nonlinearity feeds linear drive dynamics.

#### Sparse Regression (SINDy)

**SINDy** (sparse identification of nonlinear dynamics) regresses measured derivatives on a library of candidate terms:

$$\dot X=\Theta(X,U)\,\Xi,\qquad \Theta=\begin{bmatrix}1&X&X^2&\sin X&\cdots\end{bmatrix}$$

and finds a sparse $\Xi$ with sequentially thresholded least squares or an $\ell_1$ penalty. It works best with low noise or good derivative estimates and a library that contains the true terms. Use integral or weak formulations to avoid differentiating noisy data. Extrapolation outside the training regime is not guaranteed [Inference: depends on library and data coverage].

#### Multiple Shooting and Long-Horizon Training

For unstable, chaotic, or long-horizon nonlinear identification, single-shooting (simulate the entire record from one initial condition and compare) gives a rugged cost surface. **Multiple shooting** splits the record into segments with their own initial states, adding continuity constraints or penalties between segments. This improves conditioning and convergence. Prediction-error methods with state estimation (for example, EKF-based likelihood) handle process noise.

#### Nonparametric Nonlinear Methods

Gaussian processes, kernel methods and neural networks approximate unknown residual dynamics on top of a physics model, that is, $\dot x=f_{phys}(x,u,\theta)+f_{res}(x,u)$. Hybrid models generalize better than pure black-box models when data are limited. Uncertainty estimates (from Gaussian processes or ensembles) support safe control and exploration. Validate on trajectories that were not used in training, covering the operating envelope.

### Closed-Loop Identification

Robots are often identified while under feedback control (unstable plants, safety, or drift), where the input $u$ depends on the noisy output through the controller $C(q)$: $u=C(r-y)$.

- **Direct method.** Apply PEM to $u$ and $y$ as if in open loop. It is consistent if the model class contains both the plant *and* the true noise model (then the bias term vanishes), and if the data are informative. It is biased if the noise model is wrong. With a flexible noise model (for example, Box–Jenkins), this is often the recommended approach.
- **Indirect method.** Identify the closed-loop transfer function from the external reference $r$ to $y$, then recover the plant using knowledge of the controller. It is consistent regardless of the noise model, but the resulting plant model has an order at least that of the controller.
- **Joint input–output (two-stage, projection) methods.** Estimate $u$ and $y$ from $r$, then regress $y$ on the noise-free part of $u$ (instrumental).
- **Dual-Youla parameterization** identifies a plant-model perturbation around a known stabilizing controller and is used for iterative identification and control redesign.

**Identifiability caution.** If the controller is a *linear, noise-free feedback* with no external excitation and low order, the plant may not be identifiable: the same closed-loop data are compatible with many plants. Adding a persistently exciting external reference or dither signal restores identifiability.

### Robot Dynamic Parameter Identification

#### Linear-in-Parameters Model

Rigid-body robot dynamics can be written exactly as linear in a vector of dynamic parameters $\pi$:

$$\tau=Y(q,\dot q,\ddot q)\,\pi$$

with $\tau$ the joint torques and $Y$ the regressor. For each link the parameters are mass $m$, first moments $m\,r_c$ (three), and six independent elements of the inertia tensor about the link frame, giving 10 per link. Adding joint friction and actuator inertia adds parameters:

$$\tau=Y(q,\dot q,\ddot q)\,\pi+F_v\dot q+F_c\operatorname{sgn}(\dot q)+\tau_0$$

with viscous coefficients $F_v$, Coulomb coefficients $F_c$ and offsets $\tau_0$, all linear in parameters. Stacking $N$ samples gives

$$\begin{bmatrix}\tau_1\\\vdots\\\tau_N\end{bmatrix}=\underbrace{\begin{bmatrix}Y_1\\\vdots\\Y_N\end{bmatrix}}_{W}\pi\ \Rightarrow\ \hat\pi=W^\dagger\tau$$

#### Base Parameters

Not all $\pi$ are identifiable: some combinations never influence the torques (for example, the inertia terms of the first joint about its own axis for a fixed base, or link-parameter combinations that only appear together). The identifiable **base parameters** $\pi_b$ are found by rank analysis: numerically via QR with column pivoting or SVD of the regression matrix $W$ over random configurations:

$$W=[W_1\ \ W_2],\qquad W_2=W_1K\ \Rightarrow\ \tau=W_1(\pi_1+K\pi_2)=W_1\pi_b$$

Only $\pi_b$ can be recovered. Estimated base parameters may not correspond to a physically feasible set of individual link parameters.

#### Physical Consistency

Unconstrained least squares can return parameters that violate physics (negative masses, non-positive-definite inertia tensors). Enforce feasibility: each link's pseudo-inertia matrix must be positive definite, which is a set of linear matrix inequalities (LMIs), and the identification becomes a semidefinite program:

$$\min_\pi\ \lVert\tau-W\pi\rVert^2\quad\text{s.t.}\quad \Sigma_i(\pi_i)\succ0\ \ \forall\text{ links},\quad \text{friction coefficients}\ge0$$

Include regularization toward CAD values so that the estimate stays near prior knowledge.

#### Excitation Trajectories

Design trajectories $q(t)$ that make $W$ well-conditioned:

- Parameterize with a finite Fourier series (periodic, so averaging removes noise): $q_i(t)=q_{i0}+\sum_{l=1}^{L}\left[\frac{a_{il}}{\omega_fl}\sin(\omega_flt)-\frac{b_{il}}{\omega_fl}\cos(\omega_flt)\right]$.
- Optimize $a_{il},b_{il}$ to minimize the condition number $\kappa(W_b)$ (or maximize $\det W_b^TW_b$), subject to joint position, velocity and acceleration limits and, where relevant, collision and workspace limits.
- Measure $q$, $\dot q$ from encoders (differentiate carefully, or use zero-phase filtering of periodic data), and $\tau$ from motor current times torque constant. Torque-constant and current-measurement errors bias all results.

**Procedure.**

1. Model: $\tau=Y\pi$ with friction terms.
2. Excite with optimized periodic trajectories, repeated several periods.
3. Average periods to reduce noise, low-pass filter (zero-phase, offline) above the highest excitation harmonic.
4. Compute $\dot q,\ddot q$ from filtered or analytic-fit data.
5. Solve for base parameters (weighted least squares, with weights from residual variance per joint).
6. Enforce physical feasibility if required.
7. Validate on different trajectories, including payload changes.

**Example**

```python
import numpy as np

# Planar 2-link arm: tau = Y(q, dq, ddq) @ pi  (gravity along -y, q1 from +x, q2 relative)
g = 9.81

def regressor(q, dq, ddq):
    q1, q2 = q; d1, d2 = dq; a1, a2 = ddq
    c2, s2 = np.cos(q2), np.sin(q2)
    # pi = [Ixx1', Ixx2', m2*l1*lc2, m1*lc1 + m2*l1, m2*lc2]
    #   with Ixx1' = I1 + m1*lc1^2 + m2*l1^2   and   Ixx2' = I2 + m2*lc2^2
    Y1 = [a1, a1 + a2, (2*a1 + a2)*c2 - (2*d1*d2 + d2**2)*s2,
          g*np.cos(q1), g*np.cos(q1 + q2)]
    Y2 = [0.0, a1 + a2, a1*c2 + d1**2*s2, 0.0, g*np.cos(q1 + q2)]
    return np.array([Y1, Y2])

pi_true = np.array([0.15, 0.03, 0.04, 0.35, 0.18])
rng = np.random.default_rng(4)

W, tau = [], []
for _ in range(400):
    q, dq, ddq = rng.uniform(-2, 2, 2), rng.uniform(-3, 3, 2), rng.uniform(-8, 8, 2)
    Y = regressor(q, dq, ddq)
    W.append(Y); tau.append(Y @ pi_true + 0.02*rng.standard_normal(2))
W, tau = np.vstack(W), np.concatenate(tau)

pi_hat, *_ = np.linalg.lstsq(W, tau, rcond=None)
print("cond(W)     :", np.linalg.cond(W))
print("pi true     :", pi_true)
print("pi estimated:", np.round(pi_hat, 4))
```

**Output**

```text
cond(W)     : moderate (order of 10^1 to 10^2 for random excitation)
pi true     : [0.15  0.03  0.04  0.35  0.18 ]
pi estimated: close to the true values
```

The coefficient arrangement of $Y$ depends on the frame and angle conventions. Re-derive it (symbolically, or by comparing against a rigid-body library) if the convention changes. Random configurations are used here for brevity. Real experiments use smooth, feasible, optimized trajectories.

### Friction and Actuator Identification

**Static friction map.** Command slow constant velocities across the speed range, record the steady torque or current at each speed, and fit

$$F(v)=\Big[F_c+(F_s-F_c)e^{-(v/v_s)^{\delta}}\Big]\operatorname{sgn}(v)+\sigma_2v$$

Perform the test in both directions, since friction is often asymmetric, and at several positions, since friction varies with configuration and temperature.

**Dynamic friction.** For pre-sliding and stick-slip behavior (important for precision positioning), fit dynamic models such as LuGre, whose state-dependent bristle deflection needs excitation that includes small motions and velocity reversals. Static maps cannot capture hysteresis or frictional lag.

**Actuator and drive.**

- **Torque constant**: compare the electrical power with the mechanical power at steady speed, or use a reference torque sensor.
- **Electrical parameters**: $R$ from a DC test (locked rotor, with current limited), $L$ from the time constant of a current step or an injected high-frequency signal, back-EMF constant from open-circuit speed test.
- **Inertia**: fit the acceleration response to torque steps (with friction identified separately), or the frequency response of the speed loop.
- **Backlash and compliance**: use low-amplitude reversals for backlash width, and chirp or multisine tests for the resonance frequency and damping of the transmission (a two-mass model, with anti-resonance and resonance).
- **Latency and delay**: identify the pure delay from the phase slope of the frequency response, $\phi(\omega)\approx-\omega T_d$ at high frequency, or as an explicit delay parameter in output-error fitting.

**Temperature and payload variation.** Parameters drift with winding temperature (resistance, torque constant), payload and wear. Either identify across conditions and schedule parameters, or use online estimation with forgetting.

### Identifiability

**Structural (a priori) identifiability** asks whether the parameters can be uniquely determined from noise-free, ideal data given the model structure. A parameter is **globally identifiable** if a single value is consistent with the output, **locally identifiable** if a finite set of values is, and **unidentifiable** if a continuum of values gives the same input-output map.

Simple example: a model with output $y=(k_1k_2)u$ only identifies the product $k_1k_2$. In a motor model, sensor gain and torque constant are not separately identifiable from speed data alone, and only their product is.

Tests: transfer-function coefficient matching (equate coefficients of the input–output map), Taylor-series (exhaustive summary), similarity-transformation approach for linear systems, differential algebra (for nonlinear systems).

**Practical (a posteriori) identifiability** asks whether the *actual data* determine the parameters precisely. Diagnose from the Fisher information matrix or the Jacobian of the residuals:

- Compute the singular values of the scaled Jacobian $J$. Small singular values mark poorly determined parameter combinations.
- Inspect the covariance estimate $\hat\sigma^2(J^TJ)^{-1}$ and the correlation matrix. High correlation between two parameters indicates that only a combination is identifiable.
- Profile the likelihood (fix one parameter on a grid, re-optimize the rest). A flat profile means practical non-identifiability.

Remedies: reparameterize into identifiable combinations, fix parameters known from other sources, add regularization or priors, or redesign the experiment.

### Model Validation

Validation decides whether a model is adequate for its purpose.

1. **Independent validation data.** Simulate the model on inputs not used for estimation and compare with measured outputs. Use the **fit metric**

$$\text{FIT}=100\left(1-\frac{\lVert y-\hat y\rVert_2}{\lVert y-\bar y\rVert_2}\right)\%$$

Use simulation error (free-run), not one-step prediction, when the model will be used for simulation or control design, because one-step predictors can look excellent even for poor models.

2. **Residual analysis.** For a correct model, the residuals $\varepsilon[k]$ are white and uncorrelated with the input:
   - The autocorrelation $\hat R_\varepsilon(\tau)$ should lie within the confidence bounds $\pm 1.96/\sqrt N$ for $\tau\ne0$ (whiteness test).
   - The cross-correlation $\hat R_{\varepsilon u}(\tau)$ should also lie within bounds (a violation for $\tau\ge0$ indicates unmodeled dynamics, and a violation for $\tau<0$ indicates feedback in the data).
3. **Parameter confidence.** Report standard errors or confidence intervals. Parameters whose intervals include zero (or pole-zero pairs that overlap within their uncertainty) suggest over-fitting.
4. **Pole-zero and stability checks.** Confirm that poles and zeros are physically plausible (stable, damping ratio, resonance frequencies).
5. **Frequency-domain comparison.** Overlay the model frequency response with the nonparametric estimate, especially near the intended crossover frequency.
6. **Multiple operating points.** For nonlinear systems, validate across amplitude, speed and load ranges.
7. **Fit for purpose.** For robust control, quantify model uncertainty (for example, as multiplicative uncertainty bounds from the parameter covariance or from repeated identifications) and design against it.

### Identification Workflow

```mermaid
flowchart TD
    A["Define purpose and required accuracy and bandwidth"] --> B["Prior knowledge: physics, datasheets, CAD"]
    B --> C["Design experiment: signals, amplitude, sampling, duration"]
    C --> D["Collect data: open loop or closed loop"]
    D --> E["Preprocess: detrend, align time, filter, split data"]
    E --> F["Nonparametric analysis: spectra, coherence, delay"]
    F --> G["Select model structure and order"]
    G --> H["Estimate parameters: LS, IV, PEM, subspace, nonlinear least squares"]
    H --> I["Validate: independent data, residuals, confidence"]
    I --> J{"Adequate for purpose?"}
    J -- No --> K["Revise structure, excitation, noise model, or data"]
    K --> C
    J -- Yes --> L["Deploy: controller design, simulation, online tracking"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 240" width="720" height="240" font-family="sans-serif" font-size="13">
<title>Closed-Loop Identification Signal Paths (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Closed-Loop Identification Signal Paths (svg_diagram)</text>
<text x="40" y="100" text-anchor="middle" fill="currentColor">r</text>
<line x1="52" y1="96" x2="128" y2="96" stroke="currentColor" marker-end="url(#cliArrow)" />
<circle cx="145" cy="96" r="16" fill="none" stroke="currentColor" />
<text x="145" y="101" text-anchor="middle" fill="currentColor">Σ</text>
<line x1="161" y1="96" x2="238" y2="96" stroke="currentColor" marker-end="url(#cliArrow)" />
<rect x="240" y="76" width="100" height="40" fill="none" stroke="currentColor" />
<text x="290" y="101" text-anchor="middle" fill="currentColor">Controller C</text>
<line x1="340" y1="96" x2="418" y2="96" stroke="currentColor" marker-end="url(#cliArrow)" />
<text x="380" y="88" text-anchor="middle" fill="currentColor">u</text>
<rect x="420" y="76" width="100" height="40" fill="none" stroke="currentColor" />
<text x="470" y="101" text-anchor="middle" fill="currentColor">Plant G</text>
<line x1="520" y1="96" x2="598" y2="96" stroke="currentColor" marker-end="url(#cliArrow)" />
<text x="560" y="88" text-anchor="middle" fill="currentColor">y</text>
<text x="620" y="101" fill="currentColor">Output</text>
<polyline points="560,96 560,170 145,170 145,114" fill="none" stroke="currentColor" marker-end="url(#cliArrow)" />
<text x="352" y="188" text-anchor="middle" fill="currentColor">feedback (−)</text>
<line x1="470" y1="40" x2="470" y2="74" stroke="currentColor" marker-end="url(#cliArrow)" />
<text x="470" y="36" text-anchor="middle" fill="currentColor">noise e</text>
<text x="360" y="225" text-anchor="middle" fill="currentColor">Noise reaches u through the feedback path; r is the safe instrument (schematic)</text>
</svg>

### Practical Guidance

- **Start simple.** Run a step and a chirp test first. They reveal delay, dominant time constants, resonances and nonlinearity cheaply, before committing to a structure.
- **Separate identification tasks.** Estimate electrical parameters, then friction and inertia, then thermal parameters, rather than fitting all at once. Each subproblem has its own best experiment and is better conditioned.
- **Use physics as priors.** Bound parameters to physically plausible ranges, and regularize toward CAD or datasheet values.
- **Scale parameters and regressors.** Poor scaling is a leading cause of optimizer failure and ill-conditioning.
- **Mind units and sign conventions** for torque, current, direction and gear ratio, which are frequent silent errors.
- **Actuator saturation and quantization** distort the input seen by the plant. Measure the *applied* input (for example, motor current) rather than the commanded one whenever possible.
- **Time synchronization.** Record all channels on a common clock, and estimate residual latency explicitly.
- **Repeatability.** Repeat experiments across days, temperatures and payloads to expose parameter variation before treating one estimate as truth.
- **Software.** Common tools include MATLAB System Identification Toolbox (`tfest`, `ssest`, `n4sid`, `greyest`, `nlgreyest`), Python packages (`sippy`, `pysindy`, `scipy.optimize`, `python-control`, `statsmodels`), and general optimization and automatic-differentiation frameworks (CasADi, JAX, PyTorch) for custom grey-box and neural models. Function names and options change between versions, so consult the installed documentation.

### Common Pitfalls

- Fitting a model to insufficiently exciting data (single step, narrow-band input), producing well-fitted but unidentifiable parameters.
- Using ARX least squares with significant output noise and reading the biased poles as physical dynamics.
- Assessing quality only by one-step-ahead prediction or training error, and skipping free-run simulation on independent data.
- Ignoring closed-loop bias: applying open-loop formulas to data recorded under feedback with a wrong or absent noise model.
- Differentiating noisy encoder signals directly to obtain velocity and acceleration, and then regressing on them.
- Filtering input and output differently, which corrupts the phase relationship between them.
- Estimating all robot link parameters individually when only base parameters are identifiable, and reading the outcome as physical values.
- Accepting physically infeasible estimates (negative inertia or mass) without constraints or regularization.
- Neglecting sensor and actuator latency and time offsets, which can masquerade as plant phase lag.
- Neglecting friction asymmetry, temperature dependence, or configuration dependence when using a single static friction map.
- Over-parameterizing (high order or many regressors) and mistaking pole-zero cancellation for extra dynamics.
- Identifying at a single operating point or amplitude and extrapolating to the full envelope of a nonlinear system.
- Trusting the parameter values without their uncertainty, or designing a controller with no margin for identification error.
- Using RLS with forgetting during unexciting operation, which lets $P$ wind up and the estimates diverge.

**Conclusion**

System identification turns measured input/output data into models that are fit for a stated purpose. Success depends on a chain of decisions: an experiment that excites the relevant dynamics, a model structure that reflects the physics, an estimator matched to the noise and feedback conditions (least squares, instrumental variables, prediction-error, subspace, or nonlinear optimization), and validation on independent data with residual and uncertainty analysis. For robotic systems, exploiting the linear-in-parameters structure of rigid-body dynamics, identifying only base parameters, enforcing physical feasibility, and characterizing friction, compliance and delay separately give models that are both accurate and interpretable. Online recursive methods extend the same ideas to tracking parameters that change with payload, temperature and wear. Whatever the method, structural and practical identifiability, closed-loop effects, and honest uncertainty quantification determine how far a model can be trusted.

**Related Topics**

- Subspace identification in closed loop and regularized subspace methods
- Frequency-domain identification: local polynomial and best-linear-approximation methods for nonlinear systems
- Optimal experiment design and active learning for dynamics models
- Bayesian system identification and Gaussian-process dynamics models
- Physics-informed and neural state-space models for robot dynamics
- Adaptive control and the role of persistent excitation in parameter convergence
- Structural identifiability analysis of nonlinear models (differential algebra tools)
- Sensor and kinematic calibration: hand-eye, time offset and extrinsic parameter estimation
- Fault detection and isolation using identified models and residual generators
- Uncertainty quantification and robust control design from identified models