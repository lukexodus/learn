## Discrete Transfer Functions and Difference Equations

### Overview

Discrete transfer functions and difference equations are the discrete-time analogues of continuous-time transfer functions and differential equations, providing the standard mathematical language for describing, analyzing, and implementing digital controllers and discretized plant models. Where a continuous-time system is described by a differential equation and analyzed via the Laplace transform, a discrete-time system is described by a **difference equation** and analyzed via the **Z-transform**, yielding a **discrete transfer function** expressed in the complex variable $z$.

### Difference Equations

A linear, constant-coefficient difference equation relates the current output sample to past output samples and past/current input samples:

$$y[k] + a_1y[k-1] + \cdots + a_ny[k-n] = b_0u[k] + b_1u[k-1] + \cdots + b_mu[k-m]$$

or, solved explicitly for the current output:

$$y[k] = -a_1y[k-1] - \cdots - a_ny[k-n] + b_0u[k] + b_1u[k-1] + \cdots + b_mu[k-m]$$

**Key Points:**

- This form is directly implementable in software or embedded firmware as a **recursive computation**: at each sampling instant, the controller computes $y[k]$ from a finite history of stored past input and output values — this is precisely how digital controllers (including discretized PID) are implemented in practice.
- The number of past output terms $n$ determines the system's **order**; a first-order difference equation depends on one past output sample, second-order on two, and so on.
- This is structurally identical in form to the ARX model structure used in recursive parameter estimation for self-tuning regulators, since both describe the same class of linear discrete-time input-output relationships.

### The Z-Transform

The Z-transform converts a discrete-time sequence $x[k]$ into a function of the complex variable $z$:

$$X(z) = \sum_{k=0}^{\infty}x[k]z^{-k}$$

**Key Points:**

- The Z-transform plays the same structural role for discrete-time systems that the Laplace transform plays for continuous-time systems: it converts difference equations into algebraic equations in $z$, converts convolution (the discrete-time analogue of the continuous convolution integral) into multiplication, and provides a natural domain for frequency-response and stability analysis.
- The **time-shift property** is central to converting difference equations into transfer functions: a signal delayed by $k$ samples, $x[n-k]$, transforms to $z^{-k}X(z)$ — meaning $z^{-1}$ acts as a "one-sample delay operator," which is the key algebraic tool for the derivation below.

### Deriving the Discrete Transfer Function

Applying the Z-transform to both sides of the general difference equation (using the time-shift property, and assuming zero initial conditions):

$$Y(z) + a_1z^{-1}Y(z) + \cdots + a_nz^{-n}Y(z) = b_0U(z) + b_1z^{-1}U(z) + \cdots + b_mz^{-m}U(z)$$

Solving for the ratio $Y(z)/U(z)$ gives the **discrete transfer function**:

$$G(z) = \frac{Y(z)}{U(z)} = \frac{b_0 + b_1z^{-1} + \cdots + b_mz^{-m}}{1 + a_1z^{-1} + \cdots + a_nz^{-n}}$$

Multiplying numerator and denominator by $z^n$ to clear negative powers yields the equivalent, more commonly displayed form:

$$G(z) = \frac{b_0z^n + b_1z^{n-1} + \cdots + b_mz^{n-m}}{z^n + a_1z^{n-1} + \cdots + a_n}$$

### Block Diagram: Difference Equation ↔ Transfer Function ↔ Implementation

```mermaid
flowchart LR
    A["Difference Equation: y[k] = -a1*y[k-1] + b0*u[k] + ..."] --> B["Z-Transform"]
    B --> C["Discrete Transfer Function G(z) = Y(z)/U(z)"]
    C --> D["Pole/Zero Analysis, Frequency Response"]
    A --> E["Direct Recursive Software Implementation"]
```

### Poles, Zeros, and Discrete-Time Stability

The **poles** of $G(z)$ are the roots of the denominator polynomial (values of $z$ where $G(z)\to\infty$), and the **zeros** are the roots of the numerator polynomial (values of $z$ where $G(z)=0$).

**Key Points:**

- A discrete-time LTI system is stable (in the bounded-input-bounded-output sense) if and only if **all poles lie strictly inside the unit circle** in the complex $z$-plane, i.e., $|z_i| < 1$ for every pole $z_i$ — this is the discrete-time analogue of the continuous-time requirement that all poles lie in the strict left-half $s$-plane.
- A pole exactly on the unit circle ($|z_i|=1$) corresponds to a marginally stable mode (e.g., a pure oscillation or a pure integrator, analogous to a pole at the origin of the $s$-plane in continuous time) — bounded but non-decaying.
- The mapping $z = e^{sT_s}$ relates continuous-time pole locations $s$ to their discrete-time equivalents $z$ under exact (ZOH) discretization; this is why a stable continuous-time pole (negative real part) always maps to $|z|<1$, consistent with ZOH discretization preserving stability exactly.

### Worked Example: First-Order Discrete System

Consider a discretized first-order plant (e.g., a DC motor's velocity dynamics after ZOH discretization) with difference equation:

$$y[k] = 0.8\,y[k-1] + 0.5\,u[k-1]$$

Applying the Z-transform:

$$Y(z) = 0.8z^{-1}Y(z) + 0.5z^{-1}U(z)$$



$$G(z) = \frac{Y(z)}{U(z)} = \frac{0.5z^{-1}}{1-0.8z^{-1}} = \frac{0.5}{z-0.8}$$

The single pole is at $z=0.8$, which satisfies $|0.8|<1$, confirming the system is discrete-time stable.

```python
import numpy as np
from scipy.signal import dlti, dstep

# Discrete transfer function G(z) = 0.5 / (z - 0.8)
num = [0.5]
den = [1, -0.8]
Ts = 0.1

sys = dlti(num, den, dt=Ts)

# Check pole location directly
poles = np.roots(den)
print(f"Poles: {poles}")
print(f"Stable (all |pole| < 1): {np.all(np.abs(poles) < 1.0)}")

# Step response
t, y = dstep(sys, n=30)
print(f"\nFirst 10 step response samples:")
print(np.array(y).flatten()[:10])

# --- Implementing the difference equation directly (recursive form) ---
def simulate_difference_eq(u_seq, a=0.8, b=0.5):
    y = np.zeros(len(u_seq))
    for k in range(1, len(u_seq)):
        y[k] = a*y[k-1] + b*u_seq[k-1]
    return y

u_step = np.ones(30)
y_direct = simulate_difference_eq(u_step)
print(f"\nDirect difference-equation simulation (first 10 samples):")
print(y_direct[:10])
```

**Output**: both methods — using `scipy`'s transfer-function-based step response and directly simulating the recursive difference equation — should produce matching output sequences, since they describe the same underlying system; the output approaches a steady-state value of $0.5/(1-0.8) = 2.5$ as $k\to\infty$, consistent with the final value theorem applied to a stable discrete transfer function with a unit step input.

### Relationship Between Transfer Function Order and Difference Equation Structure

| Transfer Function Form | Difference Equation | System Order |
| --- | --- | --- |
| $G(z) = \dfrac{b_0}{z-a_1}$ | $y[k]=a_1y[k-1]+b_0u[k-1]$ | First-order |
| $G(z) = \dfrac{b_0z+b_1}{z^2+a_1z+a_2}$ | $y[k]=-a_1y[k-1]-a_2y[k-2]+b_0u[k-1]+b_1u[k-2]$ | Second-order |
| $G(z) = \dfrac{\sum b_iz^{-i}}{1+\sum a_iz^{-i}}$ | General $n$-th order recursive form | $n$-th order |

### Discretized Controllers as Discrete Transfer Functions

A common practical application is expressing a discretized PID controller as a discrete transfer function. Using Tustin's method to discretize the continuous PID transfer function $C(s)=K_p + K_i/s + K_ds$ yields a discrete controller of the form:

$$C(z) = \frac{q_0 + q_1z^{-1} + q_2z^{-2}}{1-z^{-1}}$$

which, expanded via the Z-transform relationship, directly yields the **velocity form** (incremental) difference equation commonly implemented in embedded PID code:

$$\Delta u[k] = u[k]-u[k-1] = q_0e[k]+q_1e[k-1]+q_2e[k-2]$$

**Key Points:**

- This form is widely used in embedded digital PID implementations because it naturally handles actuator saturation and controller-mode switching (e.g., manual-to-automatic transfer) more gracefully than the positional (absolute) form, since it only ever commands an *increment* to the previous output rather than recomputing an absolute value from scratch.

### Discrete Transfer Function vs. State-Space Representation

| Property | Discrete Transfer Function $G(z)$ | Discrete State-Space $(A_d,B_d,C_d,D_d)$ |
| --- | --- | --- |
| Represents | Input-output relationship (SISO natural form) | Full internal state evolution |
| MIMO systems | Requires transfer function matrix, less natural | Naturally handles multiple states/inputs/outputs |
| Direct implementation | Recursive difference equation | Matrix-vector recursion $x[k+1]=A_dx[k]+B_du[k]$ |
| Common use | Classical digital control design (PID discretization, root locus in $z$-plane) | Modern state-space methods (MPC, LQR, Kalman filtering) |
| Conversion | `tf2ss` / `ss2tf` conversions available in most control software | Same |

### Frequency Response and the Unit Circle

Just as continuous-time frequency response is obtained by evaluating $G(s)$ along the imaginary axis ($s=j\omega$), discrete-time frequency response is obtained by evaluating $G(z)$ along the **unit circle**:

$$G(e^{j\omega T_s}), \quad \omega \in [0, \pi/T_s]$$

where the upper limit $\pi/T_s$ corresponds exactly to the Nyquist frequency $f_s/2$ (in rad/s), directly connecting discrete transfer function frequency analysis to the sampling theorem's frequency-domain limits.

### Related Topics

- Zero-Order Hold and Discretization Methods
- Sampling Theorem and Aliasing
- Z-Transform Properties and Inverse Z-Transform
- Discrete-Time Pole Placement and Root Locus in the Z-Plane
- State-Space Representation of Discrete-Time Systems
- Digital PID Implementation (Positional vs. Velocity Form)
- Self-Tuning Regulators (ARX model structure)
- Discrete-Time Frequency Response and Bode Analysis