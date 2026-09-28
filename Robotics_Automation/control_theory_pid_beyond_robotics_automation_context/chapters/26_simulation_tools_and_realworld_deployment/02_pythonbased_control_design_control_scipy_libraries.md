## Python-Based Control Design (control, scipy libraries)

### Overview

Python has become a standard environment for control system design, analysis, and simulation, primarily through two libraries: the `control` package (formerly `python-control`), which provides MATLAB-like control-systems functionality, and `scipy.signal`/`scipy.optimize`/`scipy.linalg`, which supply foundational numerical routines for linear systems, filtering, and optimization. Together they cover transfer function and state-space modeling, time/frequency response analysis, controller design (PID, pole placement, LQR), and stability analysis, without requiring a commercial toolbox.

### Core Libraries and Their Roles

- **`control`**: Purpose-built for classical and modern control engineering. Provides `TransferFunction`, `StateSpace`, frequency response tools (Bode, Nyquist, root locus), time-domain simulation (`step_response`, `forced_response`), and design functions (`place`, `lqr`, `pid_tuner` utilities in recent versions).
- **`scipy.signal`**: General signal-processing and LTI systems support (`lti`, `TransferFunction`, `StateSpace`, `step`, `impulse`, `bode`). Less control-engineering-specific than `control`, but ubiquitous and dependency-light.
- **`scipy.linalg`**: Matrix operations underlying state-space methods — eigenvalues, `solve_continuous_are` (Riccati equation solver used internally for LQR), matrix exponentials (`expm`) for discretization.
- **`scipy.optimize`**: Used for parameter tuning tasks not natively covered by `control`, such as custom cost-function-based PID tuning.
- **`numpy`**: Underlying array/matrix backend for all of the above.

**Key Points**

- `control` depends on `scipy` and optionally on `slycot` (Fortran-based) for advanced state-space algorithms (e.g., some MIMO Riccati solvers); without `slycot`, `control` falls back to pure-Python/SciPy implementations with reduced functionality for certain MIMO operations. [Unverified: exact feature gaps vary by `control` version.]
- `scipy.signal` and `control` overlap in basic LTI representation but `control` is the more actively maintained option for full control-loop design workflows.

### Installation

```bash
pip install control scipy numpy matplotlib
# Optional, for advanced MIMO algorithms:
pip install slycot
```

### System Representation

**Transfer Function (SISO example)**

$$G(s) = \frac{s + 2}{s^2 + 3s + 2}$$

```python
import control as ct
import numpy as np
import matplotlib.pyplot as plt

# Numerator and denominator coefficients, descending powers of s
num = [1, 2]
den = [1, 3, 2]

G = ct.TransferFunction(num, den)
print(G)
```

**State-Space Representation**

$$\dot{x} = Ax + Bu, \quad y = Cx + Du$$

```python
A = np.array([[0, 1], [-2, -3]])
B = np.array([[0], [1]])
C = np.array([[1, 0]])
D = np.array([[0]])

sys_ss = ct.StateSpace(A, B, C, D)

# Convert between representations
sys_tf = ct.ss2tf(sys_ss)
sys_ss2 = ct.tf2ss(G)
```

### Time-Domain Analysis

```python
t = np.linspace(0, 10, 500)
t_out, y_out = ct.step_response(G, T=t)

plt.plot(t_out, y_out)
plt.xlabel("Time (s)")
plt.ylabel("Amplitude")
plt.title("Step Response")
plt.grid(True)
plt.show()
```

Other common calls: `ct.impulse_response(G)`, `ct.forced_response(G, T=t, U=custom_input)`, and `ct.initial_response(sys_ss, T=t, X0=initial_state)`.

### Frequency-Domain Analysis

```python
# Bode plot
mag, phase, omega = ct.bode_plot(G, dB=True, Hz=False, deg=True)

# Nyquist plot
ct.nyquist_plot(G)

# Gain and phase margins
gm, pm, wg, wp = ct.margin(G)
print(f"Gain Margin: {gm}, Phase Margin: {pm} deg")
```

The gain margin (GM) and phase margin (PM) quantify robustness to loop-gain and phase-lag uncertainty respectively; conventional design targets are approximately PM ≥ 45° and GM ≥ 6 dB, though these thresholds are domain-dependent heuristics rather than fixed requirements.

### PID Controller Design and Simulation

```python
# Define plant
plant = ct.TransferFunction([1], [1, 3, 2])

# PID as a transfer function: C(s) = Kp + Ki/s + Kd*s
Kp, Ki, Kd = 10, 5, 1
pid_num = [Kd, Kp, Ki]
pid_den = [1, 0]
controller = ct.TransferFunction(pid_num, pid_den)

# Closed-loop system (unity feedback)
open_loop = ct.series(controller, plant)
closed_loop = ct.feedback(open_loop, 1)

t = np.linspace(0, 5, 500)
t_out, y_out = ct.step_response(closed_loop, T=t)

plt.plot(t_out, y_out)
plt.axhline(1, color="k", linestyle="--", linewidth=0.7)
plt.title("Closed-Loop Step Response (PID)")
plt.show()
```

**Root Locus for Gain Selection**

```python
ct.root_locus(open_loop)
```

The root locus traces closed-loop pole locations as a scalar loop gain varies from 0 to ∞, supporting graphical selection of gain values that meet damping or settling-time specifications.

### State-Space Design: Pole Placement and LQR

**Pole Placement**

```python
desired_poles = [-2 + 2j, -2 - 2j]
K = ct.place(A, B, desired_poles)
print("State feedback gain K:", K)

# Closed-loop system: u = -Kx
A_cl = A - B @ K
sys_cl = ct.StateSpace(A_cl, B, C, D)
```

**Linear Quadratic Regulator (LQR)**

$$J = \int_0^\infty (x^T Q x + u^T R u)\, dt$$

```python
Q = np.eye(2)   # State weighting
R = np.array([[1]])  # Input weighting

K_lqr, S, E = ct.lqr(A, B, Q, R)
print("LQR gain:", K_lqr)
print("Closed-loop eigenvalues:", E)
```

`ct.lqr` internally solves the continuous-time algebraic Riccati equation (CARE); this can alternatively be done directly via `scipy.linalg.solve_continuous_are(A, B, Q, R)` when the `control` wrapper is not desired.

### scipy.signal Equivalent Workflow

For projects that avoid the `control` dependency:

```python
from scipy import signal

sys = signal.TransferFunction(num, den)
t, y = signal.step(sys)

w, mag, phase = signal.bode(sys)
```

**Key Points**

- `scipy.signal` lacks native root locus, margin computation, and LQR/pole-placement helpers — these must be implemented manually (e.g., `scipy.linalg.solve_continuous_are` for LQR, `numpy.roots` for closed-loop pole tracking).
- `scipy.signal` is preferable in minimal-dependency environments (e.g., embedded toolchains generating reference simulations) where the full `control` API is unnecessary.

### Discretization for Digital Implementation

```python
sys_d = ct.sample_system(sys_ss, Ts=0.01, method='zoh')  # Zero-order hold
```

Discretization converts a continuous-time model into a discrete-time equivalent suitable for implementation on a microcontroller or digital signal processor operating at a fixed sampling period $T_s$; the zero-order hold (ZOH) method is the standard choice when the controller output is held constant between samples.

### Robustness and Sensitivity Analysis

```python
# Sensitivity function S = 1 / (1 + L)
S = ct.feedback(1, open_loop)
# Complementary sensitivity T = L / (1 + L)
T = ct.feedback(open_loop, 1)

# Verify S + T = 1
```

The sensitivity function $S$ characterizes disturbance rejection and the complementary sensitivity $T$ characterizes reference tracking and noise sensitivity; by construction $S + T = 1$ for a standard unity-feedback loop, which formalizes the classical performance/robustness trade-off.

### System Interconnection Example (Block Diagram Algebra)

```mermaid
flowchart LR
    R[Reference r] --> Sum((+/-))
    Sum --> C[Controller C(s)]
    C --> P[Plant G(s)]
    P --> Y[Output y]
    Y -->|Feedback| Sum
```

**Diagram Title: Unity-Feedback Control Loop (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 180">
<text x="10" y="20" font-size="14" fill="black">Unity-Feedback Control Loop (svg_diagram)</text>
<circle cx="90" cy="100" r="16" fill="none" stroke="black" stroke-width="1.5" />
<text x="83" y="105" font-size="12">Σ</text>
<line x1="10" y1="100" x2="74" y2="100" stroke="black" stroke-width="1.5" />
<text x="15" y="90" font-size="11">r(t)</text>
<line x1="106" y1="100" x2="190" y2="100" stroke="black" stroke-width="1.5" />
<rect x="190" y="75" width="90" height="50" fill="none" stroke="black" stroke-width="1.5" />
<text x="205" y="105" font-size="12">C(s)</text>
<line x1="280" y1="100" x2="360" y2="100" stroke="black" stroke-width="1.5" />
<rect x="360" y="75" width="90" height="50" fill="none" stroke="black" stroke-width="1.5" />
<text x="385" y="105" font-size="12">G(s)</text>
<line x1="450" y1="100" x2="560" y2="100" stroke="black" stroke-width="1.5" />
<text x="565" y="105" font-size="11">y(t)</text>
<line x1="530" y1="100" x2="530" y2="150" stroke="black" stroke-width="1.5" />
<line x1="90" y1="150" x2="530" y2="150" stroke="black" stroke-width="1.5" />
<line x1="90" y1="150" x2="90" y2="116" stroke="black" stroke-width="1.5" marker-end="url(#arrow)" />
</svg>

### Common Pitfalls

- Mismatched units between continuous-time (rad/s) and discrete-time (normalized) frequency axes when comparing `scipy.signal` and `control` Bode plots.
- Omitting the `slycot` dependency, silently degrading MIMO Riccati-based design accuracy in some `control` versions. [Unverified: version-specific.]
- Confusing `control.matlab` compatibility-layer function signatures with the native `control` API, which can produce silent argument-order errors in older scripts.

**Next Steps**

- State-space model reduction (balanced truncation) using `control.balred`
- MIMO control design and multivariable frequency response (singular value plots)
- Model Predictive Control (MPC) toolchains built atop `scipy.optimize` or `cvxpy`
- Hardware-in-the-loop (HIL) simulation bridging Python-designed controllers to embedded targets
- Discrete-time PID anti-windup implementation in Python for real-time deployment