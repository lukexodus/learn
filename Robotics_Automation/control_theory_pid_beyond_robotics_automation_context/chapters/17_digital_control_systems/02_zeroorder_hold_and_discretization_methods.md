## Zero-Order Hold and Discretization Methods


### Overview

Digital controllers compute control signals at discrete sampling instants, but the physical actuators and plants they drive operate in continuous time. **Discretization** is the process of converting a continuous-time system description into an equivalent (or approximate) discrete-time description suitable for digital controller design and analysis, and the **zero-order hold (ZOH)** is the standard model of how a discrete control signal is converted back into a continuous-time signal actually applied to the plant. Together, these form the essential bridge between continuous-time plant physics and discrete-time digital controller implementation.

### The Zero-Order Hold

A digital-to-analog converter (DAC) driving an actuator cannot produce a truly continuous signal from discrete controller outputs; the standard and most common approach is the **zero-order hold**, which holds the most recent discrete control value constant across each entire sampling interval:

$$u(t) = u[k], \quad kT_s \leq t < (k+1)T_s$$

```mermaid
flowchart LR
    A["Digital controller computes u[k]"] --> B["Zero-Order Hold: holds u[k] constant"]
    B --> C["Continuous signal u(t) is a staircase function"]
    C --> D["Applied to continuous-time plant"]
    D --> E["Plant output y(t) sampled at next instant"]
    E --> A
```

**Key Points:**

- The ZOH produces a **staircase** (piecewise-constant) approximation of what would ideally be a smoothly varying continuous control signal — this is the simplest and most hardware-natural reconstruction method, since it requires the DAC to simply hold its output register value until the next update.
- The ZOH introduces an inherent **phase lag** relative to an idealized continuous controller, since on average the held value represents the correct control action from half a sampling period in the past — this lag becomes a more significant fraction of the control loop's relevant timescales as the sampling period grows relative to the plant's dynamics, motivating faster sampling for tighter control loops.
- Despite being an approximation, the ZOH admits an **exact** discrete-time equivalent model for linear time-invariant plants, which is why it is the standard basis for most linear digital control discretization (described below), as distinct from being merely a convenient approximation.

### Exact Discretization via Zero-Order Hold (ZOH Discretization)

For a continuous-time LTI plant:

$$\dot{x}(t) = Ax(t) + Bu(t)$$

driven by a ZOH-reconstructed input $u(t) = u[k]$ held constant over $[kT_s, (k+1)T_s)$, the exact discrete-time equivalent system is:

$$x[k+1] = A_d x[k] + B_d u[k]$$



$$A_d = e^{AT_s}, \qquad B_d = \left(\int_0^{T_s} e^{A\tau}d\tau\right)B = A^{-1}(A_d - I)B \quad \text{(when } A \text{ is invertible)}$$

**Key Points:**

- This discretization is **exact** at the sampling instants — meaning $x[k] = x(kT_s)$ precisely matches the true continuous-time state trajectory at each sample time, given a piecewise-constant input — which distinguishes ZOH discretization from the approximate methods (Euler, Tustin) described below.
- When $A$ is singular (not invertible), the matrix exponential integral formula $B_d = A^{-1}(A_d-I)B$ is invalid, and $B_d$ must instead be computed via the series expansion or numerical integration of $\int_0^{T_s}e^{A\tau}d\tau \, B$ directly; most numerical linear algebra libraries (e.g., `scipy.signal.cont2discrete`) handle this internally.
- ZOH discretization is the standard default choice in most control-engineering software (MATLAB's `c2d` with `'zoh'` option, Python's `scipy.signal.cont2discrete`) precisely because it exactly matches the assumption of how the physical DAC/actuator interface behaves.

### Approximate Discretization Methods

For nonlinear systems, or in contexts where the exact matrix-exponential computation is undesirable, several approximate discretization methods are commonly used.

#### Forward Euler Method

$$x[k+1] = x[k] + T_s\left(Ax[k]+Bu[k]\right) \quad \Rightarrow \quad A_d = I + T_sA, \quad B_d = T_sB$$

**Key Points:**

- Simplest to compute — a direct first-order Taylor approximation of the continuous dynamics.
- Can introduce numerical instability even for stable continuous-time systems if $T_s$ is too large relative to the plant's fastest time constants, since the forward Euler stability region is smaller than the true continuous-time stable region — a well-known numerical integration limitation, not unique to control applications.

#### Backward Euler Method

$$x[k+1] = x[k] + T_s\left(Ax[k+1]+Bu[k+1]\right) \quad \Rightarrow \quad A_d = (I - T_sA)^{-1}, \quad B_d = (I-T_sA)^{-1}T_sB$$

**Key Points:**

- Implicit method (requires solving for $x[k+1]$), generally offering better numerical stability properties than forward Euler for stiff systems, at the cost of requiring a matrix inversion at each discretization step (though this inversion is computed once offline for LTI discretization, not online at each control cycle).

#### Tustin's Method (Bilinear Transform)

$$A_d = (I - \tfrac{T_s}{2}A)^{-1}(I+\tfrac{T_s}{2}A), \qquad B_d = (I-\tfrac{T_s}{2}A)^{-1}T_sB$$

Derived from the bilinear (Tustin) mapping $s \approx \frac{2}{T_s}\frac{z-1}{z+1}$, which maps the entire continuous-time stable region (left-half $s$-plane) exactly onto the discrete-time stable region (interior of the unit circle in the $z$-plane).

**Key Points:**

- Preserves stability exactly — a stable continuous-time system discretized via Tustin's method always yields a stable discrete-time system, which is not guaranteed for forward Euler at large $T_s$.
- Introduces **frequency warping**: the mapping between continuous and discrete frequency is nonlinear, meaning frequency-domain characteristics (e.g., a filter's cutoff frequency) shift somewhat from their continuous-time values unless **pre-warping** is applied to compensate — a standard technique in digital filter design using the bilinear transform.
- Widely used for **digital filter design** (e.g., converting an analog anti-aliasing or compensator filter design into digital form) and for discretizing controllers themselves, as distinct from discretizing the plant model.

### Comparison of Discretization Methods

| Method | Formula Type | Exactness | Stability Preservation | Typical Use |
| --- | --- | --- | --- | --- |
| Zero-Order Hold (ZOH) | Matrix exponential | Exact (for piecewise-constant input assumption) | Preserves stability exactly | Standard for plant discretization given a ZOH DAC |
| Forward Euler | Explicit, first-order | Approximate | Not guaranteed for large $T_s$ | Simple simulations, small $T_s$, prototyping |
| Backward Euler | Implicit, first-order | Approximate | Generally good for stiff systems | Stiff dynamics, offline analysis |
| Tustin (Bilinear) | Implicit, rational approximation | Approximate (frequency-warped) | Preserves stability exactly | Digital filter/controller design |
| Runge-Kutta (RK4) | Explicit, higher-order | Approximate, higher accuracy | Improved but not unconditional | Nonlinear system simulation, NMPC internal integration |

### Worked Example: Comparing Discretization Methods

```python
import numpy as np
from scipy.signal import cont2discrete
from scipy.linalg import expm

# Continuous-time plant: simple mass-damper system
# x = [position, velocity], u = force
m, b = 1.0, 0.5
A = np.array([[0, 1], [0, -b/m]])
B = np.array([[0], [1/m]])
C = np.eye(2)
D = np.zeros((2,1))

Ts = 0.1  # sampling period

# --- ZOH discretization (exact) ---
sys_d_zoh = cont2discrete((A, B, C, D), Ts, method='zoh')
Ad_zoh, Bd_zoh = sys_d_zoh[0], sys_d_zoh[1]

# --- Forward Euler discretization ---
Ad_euler = np.eye(2) + Ts*A
Bd_euler = Ts*B

# --- Tustin (bilinear) discretization ---
sys_d_tustin = cont2discrete((A, B, C, D), Ts, method='bilinear')
Ad_tustin, Bd_tustin = sys_d_tustin[0], sys_d_tustin[1]

print("ZOH Ad:\n", Ad_zoh)
print("Forward Euler Ad:\n", Ad_euler)
print("Tustin Ad:\n", Ad_tustin)

print("\nEigenvalues (discrete-time stability requires |eig| < 1):")
print("ZOH:", np.linalg.eigvals(Ad_zoh))
print("Euler:", np.linalg.eigvals(Ad_euler))
print("Tustin:", np.linalg.eigvals(Ad_tustin))
```

**Output** [specific numerical values depend on the chosen $T_s$ and plant parameters]: for a stable continuous-time mass-damper system, ZOH and Tustin discretizations both typically produce discrete-time systems with eigenvalue magnitudes strictly less than 1 (confirming discrete-time stability), consistent with their exact stability-preservation properties; forward Euler's result depends more sensitively on $T_s$ and can approach or exceed the unit circle boundary if $T_s$ is large relative to the plant's time constants, illustrating the numerical stability limitation discussed above.

### Discretization for Nonlinear Systems

For nonlinear continuous-time dynamics $\dot{x}=f(x,u)$, no exact closed-form discretization analogous to the LTI ZOH formula generally exists. Standard practice uses numerical integration to approximate $x_{k+1} = x_k + \int_{kT_s}^{(k+1)T_s} f(x(\tau),u(\tau))\,d\tau$:

- **Forward Euler:** $x_{k+1} = x_k + T_s f(x_k,u_k)$ — simplest, but least accurate for a given $T_s$.
- **Runge-Kutta 4th order (RK4):** evaluates $f$ at four intermediate points within the interval, offering substantially better accuracy for a given step size than Euler methods, and is commonly used inside NMPC solvers (e.g., within acados/CasADi-based formulations) for integrating nonlinear prediction models over the horizon.

$$k_1 = f(x_k,u_k), \; k_2=f(x_k+\tfrac{T_s}{2}k_1,u_k), \; k_3=f(x_k+\tfrac{T_s}{2}k_2,u_k), \; k_4=f(x_k+T_s k_3,u_k)$$



$$x_{k+1} = x_k + \frac{T_s}{6}(k_1+2k_2+2k_3+k_4)$$

### Practical Implications for Digital Control Design

**Key Points:**

- **Choosing $T_s$:** discretization accuracy generally improves as $T_s$ decreases, but this must be balanced against the sampling theorem's Nyquist requirement (an unrelated but interacting constraint concerning sensor signal fidelity) and the real-time computational budget available for the digital controller to execute each cycle.
- **Controller design domain:** a controller can be designed directly in continuous time and then discretized (e.g., via Tustin's method) for digital implementation, or designed directly in discrete time using the plant's discretized model from the outset (as is standard practice for MPC, pole-placement, and most modern digital control design methods) — both approaches are used in practice, with direct discrete-time design generally preferred when the sampling rate is not very fast relative to the plant dynamics, since continuous-to-discrete conversion approximations degrade at coarser sampling rates.
- **ZOH-induced phase lag and control loop design:** because ZOH's average phase lag is roughly half a sampling period, control loops requiring high phase margin at frequencies approaching a significant fraction of the sampling rate should account for this lag explicitly in stability margin analysis, rather than relying solely on a continuous-time design's margins.

### Related Topics

- Sampling Theorem and Aliasing
- Z-Transform and Discrete-Time System Analysis
- Digital Control Loop Design and Stability Margins
- Prediction Models for MPC (nonlinear discretization within NMPC)
- Discrete-Time Pole Placement
- Digital Filter Design (Tustin/Bilinear Transform Applications)
- Runge-Kutta Integration Methods