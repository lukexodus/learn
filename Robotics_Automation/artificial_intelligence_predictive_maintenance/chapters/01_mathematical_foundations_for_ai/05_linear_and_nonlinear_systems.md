## Linear and Nonlinear Systems


### Overview

Linear and nonlinear systems theory characterizes how systems respond to inputs over time — a foundational perspective for modeling the physical machinery that predictive maintenance systems monitor. Rotating equipment, hydraulic systems, and electrical drives all exhibit dynamic behavior describable through system models, and the linear/nonlinear distinction determines which analytical tools, control strategies, and machine learning modeling approaches are appropriate for fault detection and remaining-life estimation.

### Defining System Linearity

**Key Points**

A system $H$ mapping input $x(t)$ to output $y(t) = H\{x(t)\}$ is **linear** if it satisfies the **superposition principle**, comprising two properties:

**Additivity**: $H\{x_1(t) + x_2(t)\} = H\{x_1(t)\} + H\{x_2(t)\}$

**Homogeneity (scaling)**: $H\{ax(t)\} = aH\{x(t)\}$ for any scalar $a$

Combined: $H\{a_1x_1(t) + a_2x_2(t)\} = a_1H\{x_1(t)\} + a_2H\{x_2(t)\}$

A system violating either property is **nonlinear**. Most real physical systems are only approximately linear over a limited operating range; e.g., a motor's torque-speed relationship is roughly linear near its rated operating point but becomes strongly nonlinear near stall or at high slip.

### State-Space Representation

A general dynamical system can be expressed in state-space form:

$$\dot{\mathbf{x}}(t) = f(\mathbf{x}(t), \mathbf{u}(t))$$



$$\mathbf{y}(t) = g(\mathbf{x}(t), \mathbf{u}(t))$$

where $\mathbf{x}(t)$ is the state vector, $\mathbf{u}(t)$ the input, and $\mathbf{y}(t)$ the output. When $f$ and $g$ are linear functions, this reduces to the **Linear Time-Invariant (LTI)** form:

$$\dot{\mathbf{x}}(t) = A\mathbf{x}(t) + B\mathbf{u}(t)$$



$$\mathbf{y}(t) = C\mathbf{x}(t) + D\mathbf{u}(t)$$

where $A, B, C, D$ are constant matrices. This is the standard formulation used in Kalman filtering for sensor fusion, where the state vector might represent latent degradation variables (e.g., internal wear level) not directly measurable, estimated from indirect sensor observations.

### Linear Time-Invariant (LTI) Systems

**Properties of LTI Systems**

- **Time-invariance**: if $x(t) \to y(t)$, then $x(t-\tau) \to y(t-\tau)$ for any shift $\tau$ — the system's behavior does not change over time (an idealization; real machines exhibit time-varying dynamics as they wear).
- **Impulse response**: an LTI system is fully characterized by its impulse response $h(t)$, the output when the input is a Dirac delta function $\delta(t)$.
- **Convolution**: the output for any input is the convolution of the input with the impulse response:

$$y(t) = (x * h)(t) = \int_{-\infty}^{\infty} x(\tau)h(t-\tau)\,d\tau$$

**Transfer Functions**

Applying the Laplace transform converts convolution into multiplication in the frequency domain:

$$Y(s) = H(s)X(s)$$

where $H(s) = \mathcal{L}\{h(t)\}$ is the **transfer function**. Poles of $H(s)$ (roots of the denominator) determine system stability: a system is stable if all poles have negative real parts.

**Example**

A simple mass-spring-damper model of a machine's vibration response — mass $m$, damping $c$, stiffness $k$ — driven by force $f(t)$:

$$m\ddot{x}(t) + c\dot{x}(t) + kx(t) = f(t)$$

Taking the Laplace transform with zero initial conditions:

$$H(s) = \frac{X(s)}{F(s)} = \frac{1}{ms^2+cs+k}$$

The poles of this transfer function are $s = \dfrac{-c \pm \sqrt{c^2-4mk}}{2m}$. As bearing wear reduces effective damping $c$ over a machine's life, the pole locations shift toward the imaginary axis, increasing resonance amplitude at the system's natural frequency — a mechanism directly exploited in vibration-based predictive maintenance, where a rising resonance peak signals degrading damping.

Below is an SVG diagram illustrating pole locations in the s-plane and their effect on system response:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 440 260">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Pole Locations and Stability (svg_diagram)</text>
<line x1="220" y1="30" x2="220" y2="230" stroke="#999" stroke-width="1" />
<line x1="40" y1="130" x2="400" y2="130" stroke="#999" stroke-width="1" />
<text x="225" y="45" font-family="sans-serif" font-size="10">jw</text>
<text x="390" y="145" font-family="sans-serif" font-size="10">Re</text>
<rect x="40" y="30" width="180" height="200" fill="#27ae60" fill-opacity="0.1" />
<text x="55" y="215" font-family="sans-serif" font-size="10" fill="#1e8449">Stable region</text>
<rect x="220" y="30" width="180" height="200" fill="#c0392b" fill-opacity="0.1" />
<text x="270" y="215" font-family="sans-serif" font-size="10" fill="#c0392b">Unstable region</text>
<circle cx="120" cy="90" r="4" fill="#1e4d8c" />
<circle cx="120" cy="170" r="4" fill="#1e4d8c" />
<text x="90" y="80" font-family="sans-serif" font-size="10" fill="#1e4d8c">healthy: poles far from axis</text>
<circle cx="195" cy="100" r="4" fill="#c0691a" />
<circle cx="195" cy="160" r="4" fill="#c0691a" />
<text x="130" y="245" font-family="sans-serif" font-size="10" fill="#c0691a">degraded: poles migrate toward jw-axis (rising resonance)</text>
</svg>

### Frequency Response and the Fourier Transform

For stable LTI systems, the **frequency response** $H(j\omega)$ (transfer function evaluated on the imaginary axis) describes how the system amplifies or attenuates sinusoidal inputs at each frequency:

$$H(j\omega) = |H(j\omega)|e^{j\phi(\omega)}$$

$|H(j\omega)|$ is the magnitude response; $\phi(\omega)$ is the phase response. This is the theoretical basis of **vibration spectral analysis** (FFT-based fault detection): specific fault types produce energy at characteristic frequencies (e.g., bearing defect frequencies computed from geometry and shaft speed, gear mesh frequencies), and a shift or amplitude increase at these frequencies in the measured frequency response indicates a specific developing fault mode.

### Nonlinear Systems

Nonlinear systems violate superposition and exhibit behaviors impossible in linear systems:

- **Multiple equilibria**: a nonlinear system can have several stable operating points, unlike LTI systems which have at most one equilibrium (for asymptotically stable systems).
- **Limit cycles**: sustained oscillations not driven by periodic input, characteristic of certain rotating-machinery instabilities (e.g., self-excited vibration/whirl in rotor-bearing systems).
- **Chaos**: extreme sensitivity to initial conditions in certain deterministic nonlinear systems, occasionally observed in highly nonlinear mechanical fault conditions such as severe rotor rub.
- **Frequency mixing/harmonics**: nonlinear systems generate output frequencies not present in the input (harmonics, intermodulation), which is precisely why nonlinear fault mechanisms like cracked shafts or looseness produce characteristic harmonic and sub-harmonic vibration signatures absent in a healthy linear-regime machine.

**Common Nonlinearities in Physical Systems**

| Nonlinearity Type | Description | Predictive Maintenance Relevance |
| --- | --- | --- |
| Saturation | Output caps at a maximum regardless of input increase | Sensor saturation at extreme readings; actuator limits |
| Backlash/hysteresis | Output lags input with path-dependent memory | Gear backlash wear; magnetic hysteresis in motor cores |
| Deadzone | No output response below an input threshold | Stiction in valves and bearings |
| Piecewise/friction nonlinearity | Discontinuous behavior (e.g., Coulomb friction) | Bearing friction transitions from static to kinetic |

### Linearization of Nonlinear Systems

Many nonlinear systems can be approximated as linear near an operating point using a first-order Taylor expansion. For $\dot{\mathbf{x}} = f(\mathbf{x}, \mathbf{u})$ linearized around equilibrium $(\mathbf{x}_0, \mathbf{u}_0)$:

$$\delta\dot{\mathbf{x}} \approx \left.\frac{\partial f}{\partial \mathbf{x}}\right|_{\mathbf{x}_0,\mathbf{u}_0} \delta\mathbf{x} + \left.\frac{\partial f}{\partial \mathbf{u}}\right|_{\mathbf{x}_0,\mathbf{u}_0} \delta\mathbf{u}$$

The Jacobian matrices evaluated at the operating point form the linearized $A$ and $B$ matrices, valid for small perturbations $\delta\mathbf{x}, \delta\mathbf{u}$ around $(\mathbf{x}_0, \mathbf{u}_0)$. This is the standard approach for applying linear control and estimation techniques (like the standard Kalman filter) to inherently nonlinear machinery, with the **Extended Kalman Filter (EKF)** re-linearizing at each time step to track a nonlinear system's state (e.g., estimating gradually evolving wear parameters that nonlinearly affect vibration response).

### Discrete-Time Systems and Difference Equations

Since sensor data is sampled at discrete intervals, discrete-time system models are directly relevant:

$$y[n] = \sum_{k=0}^{N} a_k y[n-k] + \sum_{k=0}^{M} b_k x[n-k]$$

This autoregressive-moving-average (ARMA) structure underlies classical time-series forecasting models used for baseline sensor prediction and residual-based anomaly detection: an actual sensor reading that deviates significantly from an ARMA model's prediction may indicate onset of an anomalous condition.

Below is a Mermaid diagram (fenced per specification) contrasting linear and nonlinear modeling pipelines for fault detection:

```mermaid
flowchart TD
    A[Raw Sensor Signal] --> B{System Behavior Near Operating Point?}
    B -->|Approximately Linear| C[LTI Model: Transfer Function / State-Space A,B,C,D]
    B -->|Significantly Nonlinear| D[Nonlinear Model: f(x,u) state equations]
    C --> E[Kalman Filter for State Estimation]
    D --> F[Extended/Unscented Kalman Filter or Nonlinear ML Model]
    E --> G[Residual Generation]
    F --> G
    G --> H{Residual exceeds threshold?}
    H -->|Yes| I[Flag Potential Fault]
    H -->|No| J[Continue Monitoring]
```

### Stability Analysis

**Linear System Stability**: determined entirely by eigenvalues of $A$ in $\dot{\mathbf{x}} = A\mathbf{x}$; stable if all eigenvalues have negative real parts.

**Nonlinear System Stability (Lyapunov's Method)**: a nonlinear system is stable at equilibrium $\mathbf{x}_0$ if there exists a Lyapunov function $V(\mathbf{x})$ satisfying $V(\mathbf{x}_0)=0$, $V(\mathbf{x})>0$ elsewhere nearby, and $\dot{V}(\mathbf{x}) \le 0$ along system trajectories. Lyapunov-based stability arguments are used in nonlinear control design for robotic and actuated systems where predictive maintenance data informs adaptive control that must remain provably stable despite changing (degrading) system parameters.

[Unverified] Whether a specific piece of industrial equipment behaves predominantly linearly or requires explicit nonlinear treatment for accurate fault modeling is equipment- and operating-regime-specific, and should be established empirically (e.g., via frequency-response testing or residual analysis) rather than assumed from general system class.

### Common Pitfalls

- **Assuming linearity outside the valid operating range**: linear approximations of machinery dynamics can fail badly near stall conditions, large displacements, or severe fault states where nonlinear effects dominate.
- **Ignoring time-variance in "LTI" models**: real machines slowly change dynamics as components wear, technically violating the time-invariance assumption; this motivates adaptive or periodically re-identified models rather than a single fixed LTI model over a machine's full lifetime.
- **Misinterpreting harmonic content**: assuming all vibration harmonics indicate faults, when some harmonic content is a normal feature of gear meshing or electrical supply frequency in healthy machines; establishing a healthy baseline spectrum is necessary before flagging harmonic anomalies.
- **Applying standard Kalman filtering to strongly nonlinear systems**: using a linear Kalman filter on a system with significant nonlinearity can produce biased or divergent state estimates; EKF, UKF, or particle filters are more appropriate in such cases.

**Related Topics**

- Linear Algebra for Machine Learning
- Multivariate Calculus and Gradient Methods
- Signal Processing and Fourier Analysis for Condition Monitoring
- Kalman Filtering and State Estimation
- Control Theory for Adaptive Maintenance Systems
- Time-Series Modeling (ARMA/ARIMA) for Sensor Data