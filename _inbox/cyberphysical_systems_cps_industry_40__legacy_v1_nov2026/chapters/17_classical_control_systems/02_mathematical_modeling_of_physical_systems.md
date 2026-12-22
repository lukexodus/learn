## Mathematical Modeling of Physical Systems


### Purpose and Scope

A **mathematical model** is a set of equations that describes how the inputs, states, and outputs of a physical system relate over time. In Cyber-Physical Systems (CPS) and Industry 4.0, models are used to:

- Design and tune controllers (PID, state feedback, model predictive control)
- Simulate plant behavior before commissioning (model-in-the-loop, hardware-in-the-loop)
- Build digital twins that mirror a physical asset
- Detect faults and anomalies by comparing measured behavior with predicted behavior
- Estimate unmeasured quantities (state observers, soft sensors)

**Model classification**

| Axis | Options |
| --- | --- |
| Knowledge source | White-box (first principles), gray-box (physics with fitted parameters), black-box (data-driven) |
| Linearity | Linear or nonlinear |
| Time dependence | Time-invariant or time-varying |
| Time representation | Continuous-time or discrete-time |
| Spatial structure | Lumped-parameter (ODEs) or distributed-parameter (PDEs) |
| Uncertainty | Deterministic or stochastic |

Classical control mostly works with **lumped, linear, time-invariant (LTI)** models, usually obtained by linearizing a nonlinear model near an operating point.

**Key Points**

- A model is always an approximation. Its fidelity must match the purpose, such as controller design versus plant simulation.
- Every modeling decision (what to neglect, which nonlinearities to keep) is an assumption that should be recorded.
- The same mathematical forms (first-order and second-order systems) appear across mechanical, electrical, fluid, and thermal domains.

### Modeling Workflow

```mermaid
flowchart TD
    A["Define purpose and system boundary"] --> B["Identify variables: inputs, outputs, states, disturbances"]
    B --> C["State assumptions and neglected effects"]
    C --> D["Apply physical laws and constitutive relations"]
    D --> E["Obtain ODE model"]
    E --> F{"Nonlinear?"}
    F -- "Yes" --> G["Linearize about operating point"]
    F -- "No" --> H["Transform: transfer function or state-space"]
    G --> H
    H --> I["Estimate parameters: datasheets, experiments, identification"]
    I --> J["Validate against measured data"]
    J --> K{"Fit acceptable?"}
    K -- "No" --> C
    K -- "Yes" --> L["Use for control design, simulation, digital twin"]
```

### Fundamental Principles

Most lumped physical models combine three kinds of relations:

1. **Conservation or balance laws**: Newton's second law, Kirchhoff's laws, conservation of mass, conservation of energy.
2. **Constitutive (element) relations**: the behavior of individual components, such as Hooke's law for a spring, Ohm's law for a resistor, and Fourier-type heat conduction.
3. **Interconnection laws**: how elements are joined, such as force balance at a node or voltage sum around a loop.

Many domains use paired variables:

| Domain | Effort (across) | Flow (through) | Energy storage |
| --- | --- | --- | --- |
| Translational mechanical | Force $F$ | Velocity $v$ | Mass (kinetic), spring (potential) |
| Rotational mechanical | Torque $\tau$ | Angular velocity $\omega$ | Inertia, torsional spring |
| Electrical | Voltage $v$ | Current $i$ | Inductor (magnetic), capacitor (electric) |
| Hydraulic | Pressure $p$ | Volumetric flow $q$ | Tank (potential), inertance |
| Thermal | Temperature $T$ | Heat flow $\dot{Q}$ | Thermal capacitance |

Power is the product of effort and flow, and energy is its time integral. This is why the same equation structures recur across domains. The effort/flow pairing shown here follows the force-current analogy convention, and some textbooks pair the variables differently (see the analogy section below).

### Translational Mechanical Systems

**Elements**

- **Mass** $m$: $F = m\,\dot{v} = m\,\ddot{x}$
- **Linear spring** $k$: $F = k\,(x_1 - x_2)$
- **Viscous damper** $b$: $F = b\,(\dot{x}_1 - \dot{x}_2)$

**Mass-spring-damper**

Applying Newton's second law to a single mass driven by force $F(t)$:

$$m\ddot{x} + b\dot{x} + kx = F(t)$$

Taking the Laplace transform with zero initial conditions gives the transfer function:

$$G(s) = \frac{X(s)}{F(s)} = \frac{1}{ms^2 + bs + k}$$

Standard second-order parameters:

$$\omega_n = \sqrt{\frac{k}{m}}, \qquad \zeta = \frac{b}{2\sqrt{km}}$$

so that

$$G(s) = \frac{1/m}{s^2 + 2\zeta\omega_n s + \omega_n^2}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 230" width="520" height="230" role="img" style="color:#444">
<title>Mass-Spring-Damper System (svg_diagram)</title>
<text x="10" y="18" font-size="14" font-family="sans-serif" fill="currentColor">Mass-Spring-Damper System (svg_diagram)</text>
<line x1="30" y1="40" x2="30" y2="190" stroke="currentColor" stroke-width="4" />
<polyline points="30,75 60,75 70,55 90,95 110,55 130,95 150,55 170,95 180,75 200,75" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="30" y1="150" x2="100" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="100" y="135" width="60" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="130" y1="141" x2="130" y2="159" stroke="currentColor" stroke-width="3" />
<line x1="130" y1="150" x2="200" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="200" y="45" width="100" height="135" fill="none" stroke="currentColor" stroke-width="2.5" />
<line x1="30" y1="190" x2="420" y2="190" stroke="currentColor" stroke-width="2" />
<line x1="300" y1="112" x2="400" y2="112" stroke="currentColor" stroke-width="2.5" marker-end="url(#arrowhead)" />
<text x="340" y="102" font-size="14" font-family="sans-serif" fill="currentColor">F(t)</text>
<text x="242" y="118" font-size="16" font-family="sans-serif" fill="currentColor">m</text>
<text x="112" y="45" font-size="14" font-family="sans-serif" fill="currentColor">k</text>
<text x="125" y="128" font-size="14" font-family="sans-serif" fill="currentColor">b</text>
<line x1="250" y1="32" x2="320" y2="32" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="326" y="36" font-size="14" font-family="sans-serif" fill="currentColor">x(t)</text>
<text x="10" y="215" font-size="12" font-family="sans-serif" fill="currentColor">Frictionless surface; x(t) measured from the spring's natural length</text>
</svg>

**Example: multi-mass system**

For two masses $m_1$ and $m_2$ connected by spring $k_{12}$ and damper $b_{12}$, with $m_1$ also tied to a wall by spring $k_1$ and driven by force $F$:

$$m_1\ddot{x}_1 + b_{12}(\dot{x}_1 - \dot{x}_2) + k_{12}(x_1 - x_2) + k_1 x_1 = F$$



$$m_2\ddot{x}_2 + b_{12}(\dot{x}_2 - \dot{x}_1) + k_{12}(x_2 - x_1) = 0$$

The recipe is one force-balance equation per mass, using each element's constitutive relation. Such coupled models arise in flexible conveyors, robot arms with compliant joints, and gantry axes.

### Rotational Mechanical Systems

The rotational counterparts are:

- **Inertia** $J$: $\tau = J\dot{\omega} = J\ddot{\theta}$
- **Torsional spring** $k_t$: $\tau = k_t(\theta_1 - \theta_2)$
- **Rotational damper** $b_r$: $\tau = b_r(\dot{\theta}_1 - \dot{\theta}_2)$

$$J\ddot{\theta} + b_r\dot{\theta} + k_t\theta = \tau(t)$$

**Gear trains and reflected quantities**

For an ideal gear pair with ratio $N = N_{load}/N_{motor}$ (load-side teeth over motor-side teeth):

$$\theta_m = N\,\theta_L, \qquad \tau_L = N\,\tau_m$$

A load inertia $J_L$ reflected to the motor shaft appears as $J_L/N^2$, so the equivalent motor-side inertia is:

$$J_{eq} = J_m + \frac{J_L}{N^2}$$

High gear ratios therefore make the load inertia look small to the motor. This is why geared servo axes are less sensitive to load variation, at the cost of backlash and compliance.

### Electrical Systems

**Elements**

- **Resistor** $R$: $v = Ri$
- **Inductor** $L$: $v = L\,\dfrac{di}{dt}$
- **Capacitor** $C$: $i = C\,\dfrac{dv}{dt}$

**Laws**: Kirchhoff's Voltage Law (voltages around a loop sum to zero) and Kirchhoff's Current Law (currents at a node sum to zero).

**Series RLC circuit**

With input $v_{in}$ and output taken as the capacitor voltage $v_C$:

$$L\frac{di}{dt} + Ri + v_C = v_{in}, \qquad i = C\frac{dv_C}{dt}$$



$$LC\,\ddot{v}_C + RC\,\dot{v}_C + v_C = v_{in}$$



$$\frac{V_C(s)}{V_{in}(s)} = \frac{1}{LCs^2 + RCs + 1}$$

Here $\omega_n = 1/\sqrt{LC}$ and $\zeta = \dfrac{R}{2}\sqrt{\dfrac{C}{L}}$.

**Example: RC low-pass filter** (used for sensor signal conditioning)

$$\frac{V_{out}(s)}{V_{in}(s)} = \frac{1}{RCs + 1}$$

This is a first-order system with time constant $\tau = RC$ and cutoff frequency $f_c = \dfrac{1}{2\pi RC}$.

**Ideal inverting op-amp**

For an inverting amplifier with input impedance $Z_1(s)$ and feedback impedance $Z_f(s)$:

$$\frac{V_{out}(s)}{V_{in}(s)} = -\frac{Z_f(s)}{Z_1(s)}$$

This is the basis of analog PID implementations, with $Z_f$ and $Z_1$ chosen as combinations of resistors and capacitors.

### Electromechanical Systems: Armature-Controlled DC Motor

The DC motor is a core actuator model in drives, robotics, and conveyor systems. It couples an electrical equation to a mechanical one.

**Equations**

- Electrical (armature circuit): $v = Ri + L\dfrac{di}{dt} + K_e\,\omega$
- Torque generation: $\tau_m = K_t\, i$
- Mechanical: $J\dfrac{d\omega}{dt} + b\,\omega = K_t\, i - \tau_L$

Here $K_e$ is the back-EMF constant, $K_t$ is the torque constant, and $\tau_L$ is the load torque disturbance. In SI units $K_t = K_e$ numerically.

**Transfer function** (with $\tau_L = 0$):

$$\frac{\Omega(s)}{V(s)} = \frac{K_t}{(Js + b)(Ls + R) + K_t K_e}$$

**Reduced model when $L$ is negligible**:

$$\frac{\Omega(s)}{V(s)} = \frac{K_{dc}}{\tau_m s + 1}, \qquad K_{dc} = \frac{K_t}{Rb + K_t K_e}, \quad \tau_m = \frac{RJ}{Rb + K_t K_e}$$

The electrical time constant $L/R$ is typically much smaller than the mechanical one, so this first-order approximation is common in practice. It should be checked against the actual motor parameters.

**State-space form** with $x = [\,i,\ \omega\,]^T$, input $u = v$:

$$\dot{x} = \begin{bmatrix} -R/L & -K_e/L \\ K_t/J & -b/J \end{bmatrix} x + \begin{bmatrix} 1/L \\ 0 \end{bmatrix} u, \qquad y = \begin{bmatrix} 0 & 1 \end{bmatrix} x$$

Position is obtained by adding $\dot{\theta} = \omega$ as a third state.

### Fluid Systems

**Single tank (liquid level)**

Mass conservation for a tank of cross-sectional area $A$, level $h$, inflow $q_{in}$, and outflow $q_{out}$:

$$A\frac{dh}{dt} = q_{in} - q_{out}$$

For turbulent outflow through an orifice or valve, $q_{out} = k\sqrt{h}$ (with $k$ lumping discharge coefficient, orifice area, and gravity). The model is therefore **nonlinear**:

$$A\frac{dh}{dt} = q_{in} - k\sqrt{h}$$

**Linearization** about steady state $(h_0, q_0)$ where $q_0 = k\sqrt{h_0}$. Let $\delta h = h - h_0$ and $\delta q_{in} = q_{in} - q_0$:

$$\delta q_{out} \approx \frac{k}{2\sqrt{h_0}}\,\delta h = \frac{1}{R_f}\,\delta h, \qquad R_f = \frac{2\sqrt{h_0}}{k}$$



$$A\,\delta\dot{h} = \delta q_{in} - \frac{\delta h}{R_f} \quad\Rightarrow\quad \frac{\delta H(s)}{\delta Q_{in}(s)} = \frac{R_f}{AR_f s + 1}$$

The linearized tank is a first-order system with time constant $\tau = AR_f$ and gain $R_f$. Both depend on the operating level $h_0$, so the model is only valid near the chosen operating point.

### Thermal Systems

**Lumped thermal model**

For a body with thermal capacitance $C_t$ (J/K), heat input $q$ (W), and thermal resistance $R_t$ (K/W) to the ambient at temperature $T_{amb}$:

$$C_t\frac{dT}{dt} = q - \frac{T - T_{amb}}{R_t}$$

With $\theta = T - T_{amb}$:

$$\frac{\Theta(s)}{Q(s)} = \frac{R_t}{R_t C_t s + 1}$$

This first-order model is used for ovens, heaters, motor windings, and 3D-printer hot ends. The lumped assumption holds when internal temperature gradients are small, so check it for large or poorly conducting bodies.

### Domain Analogies

Equation structures map across domains. Two standard analogies exist:

| Mechanical (translational) | Force-voltage analogy | Force-current analogy |
| --- | --- | --- |
| Force $F$ | Voltage $v$ | Current $i$ |
| Velocity $v$ | Current $i$ | Voltage $v$ |
| Mass $m$ | Inductance $L$ | Capacitance $C$ |
| Damper $b$ | Resistance $R$ | Conductance $1/R$ |
| Spring $k$ | Inverse capacitance $1/C$ | Inverse inductance $1/L$ |

Thermal and fluid analogs follow the same pattern: a tank's capacitance $A$ is analogous to electrical capacitance, a valve's resistance $R_f$ to electrical resistance, and the first-order tank, thermal, RC, and DC-motor (reduced) models all share the form $K/(\tau s + 1)$.

### Mathematical Representations

**Differential equation (time domain)**

The most direct physical description, e.g. $m\ddot{x} + b\dot{x} + kx = F$.

**Transfer function (frequency domain)**

For an LTI system with zero initial conditions:

$$G(s) = \frac{Y(s)}{U(s)} = \frac{b_m s^m + \dots + b_0}{s^n + a_{n-1}s^{n-1} + \dots + a_0}, \quad m \le n$$

- **Poles** are roots of the denominator and determine stability and natural modes.
- **Zeros** are roots of the numerator and shape the response.
- The system is **BIBO stable** if all poles have strictly negative real parts.

**State-space (modern representation)**

$$\dot{x}(t) = Ax(t) + Bu(t), \qquad y(t) = Cx(t) + Du(t)$$

For the mass-spring-damper with $x = [x_1,\ x_2]^T = [\text{position},\ \text{velocity}]^T$:

$$A = \begin{bmatrix} 0 & 1 \\ -k/m & -b/m \end{bmatrix}, \quad B = \begin{bmatrix} 0 \\ 1/m \end{bmatrix}, \quad C = \begin{bmatrix} 1 & 0 \end{bmatrix}, \quad D = 0$$

The transfer function is recovered from state-space by:

$$G(s) = C(sI - A)^{-1}B + D$$

The eigenvalues of $A$ equal the poles of $G(s)$ when the realization is minimal (controllable and observable).

**Block diagram algebra**

| Configuration | Equivalent transfer function |
| --- | --- |
| Series (cascade) | $G_1 G_2$ |
| Parallel | $G_1 + G_2$ |
| Negative feedback | $\dfrac{G}{1 + GH}$ |
| Positive feedback | $\dfrac{G}{1 - GH}$ |

For complex signal-flow graphs, Mason's gain formula computes the overall transfer function systematically.

**Key Points**

- State-space handles multi-input multi-output (MIMO), time-varying, and nonlinear systems naturally, while transfer functions are limited to single-input single-output LTI analysis (matrix transfer functions extend this to MIMO).
- Choice of states is not unique. Physical states (position, velocity, current) are preferred because they map to sensors.
- Initial conditions matter in the time domain. Transfer functions assume they are zero.

### Linearization of Nonlinear Models

Most real systems are nonlinear. Given $\dot{x} = f(x, u)$ and an equilibrium $(x_0, u_0)$ with $f(x_0, u_0) = 0$, define $\delta x = x - x_0$ and $\delta u = u - u_0$. A first-order Taylor expansion gives:

$$\delta\dot{x} \approx A\,\delta x + B\,\delta u, \qquad A = \left.\frac{\partial f}{\partial x}\right|_{(x_0,u_0)}, \quad B = \left.\frac{\partial f}{\partial u}\right|_{(x_0,u_0)}$$

**Example: damped pendulum**

$$ml^2\ddot{\theta} + b\dot{\theta} + mgl\sin\theta = \tau$$

With states $x_1 = \theta$, $x_2 = \dot{\theta}$:

$$\dot{x}_1 = x_2, \qquad \dot{x}_2 = \frac{1}{ml^2}\left(\tau - b x_2 - mgl\sin x_1\right)$$

Jacobian:

$$A(x_1) = \begin{bmatrix} 0 & 1 \\ -\dfrac{g}{l}\cos x_1 & -\dfrac{b}{ml^2} \end{bmatrix}, \qquad B = \begin{bmatrix} 0 \\ \dfrac{1}{ml^2} \end{bmatrix}$$

- At the **downward equilibrium** $\theta_0 = 0$: $\cos 0 = 1$, giving $A_{22\text{-row}} = [-g/l,\ -b/(ml^2)]$. The poles are stable (for $b > 0$).
- At the **upright equilibrium** $\theta_0 = \pi$: $\cos\pi = -1$, giving $[+g/l,\ -b/(ml^2)]$. One pole is in the right half-plane, so the equilibrium is unstable and requires feedback.

**Validity**: the linear model is accurate only for small deviations. The acceptable range depends on how strongly the system is nonlinear, so validate by comparing against the nonlinear simulation.

### Time-Domain Characteristics

**First-order system** $G(s) = \dfrac{K}{\tau s + 1}$, unit step response:

$$y(t) = K\left(1 - e^{-t/\tau}\right)$$

The response reaches about 63.2% of its final value at $t = \tau$ and about 98% at $t = 4\tau$.

**Second-order underdamped system** ($0 < \zeta < 1$):

| Metric | Formula |
| --- | --- |
| Damped frequency | $\omega_d = \omega_n\sqrt{1 - \zeta^2}$ |
| Percent overshoot | $M_p = 100\,e^{-\pi\zeta/\sqrt{1 - \zeta^2}}\ \%$ |
| Peak time | $t_p = \pi/\omega_d$ |
| Settling time (2% criterion, approximate) | $t_s \approx 4/(\zeta\omega_n)$ |

Pole locations: $s = -\zeta\omega_n \pm j\omega_d$.

| Damping ratio | Behavior |
| --- | --- |
| $\zeta = 0$ | Undamped, sustained oscillation |
| $0 < \zeta < 1$ | Underdamped, oscillatory decay |
| $\zeta = 1$ | Critically damped |
| $\zeta > 1$ | Overdamped, two real poles |

### Discretization for Digital Implementation

CPS controllers run on PLCs, microcontrollers, or industrial PCs at a fixed sample time $T_s$, so continuous models must be converted to discrete-time.

**Zero-order hold (exact for piecewise-constant input)**

$$x_{k+1} = A_d x_k + B_d u_k, \qquad A_d = e^{AT_s}, \quad B_d = A^{-1}(A_d - I)B$$

The expression for $B_d$ requires $A$ to be invertible. Otherwise compute it via the matrix exponential of an augmented matrix, which is what numerical libraries do.

**Forward Euler (simple, can destabilize stiff or fast dynamics)**

$$x_{k+1} \approx x_k + T_s\,f(x_k, u_k) \quad\Rightarrow\quad A_d \approx I + AT_s$$

**Tustin (bilinear) transform (preserves stability, introduces frequency warping)**

$$s \approx \frac{2}{T_s}\cdot\frac{z - 1}{z + 1}$$

**Sampling rate guidance**: a common practical guideline is to sample 10 to 30 times faster than the desired closed-loop bandwidth. The suitable rate depends on the application, actuator limits, and measurement noise.

### System Identification and Parameter Estimation

When first-principles parameters are unknown, they can be estimated from experimental data.

**Step-response method (first-order plant)**

1. Apply a step of size $\Delta u$ and wait for steady state.
2. Gain: $K = \Delta y_{ss}/\Delta u$.
3. Time constant $\tau$: the time at which the output reaches 63.2% of $\Delta y_{ss}$.
4. If there is a pure transport delay $\theta_d$, fit $G(s) = \dfrac{K e^{-\theta_d s}}{\tau s + 1}$ (a first-order-plus-dead-time model, common for thermal and chemical processes).

**Least-squares ARX fitting (discrete first-order)**

Model: $y_k = a\,y_{k-1} + b\,u_{k-1} + e_k$. Stack the data into $Y = \Phi\,\theta + E$ with $\theta = [a,\ b]^T$:

$$\hat{\theta} = (\Phi^T\Phi)^{-1}\Phi^T Y$$

The equivalent continuous time constant (ZOH) is $\tau = -T_s/\ln a$.

**Example: least-squares identification in Python**

```python
import numpy as np

rng = np.random.default_rng(0)

# True discrete plant: y[k] = 0.9*y[k-1] + 0.1*u[k-1] + noise
a_true, b_true, Ts = 0.9, 0.1, 0.1
N = 500
u = rng.choice([0.0, 1.0], size=N)          # random binary excitation
y = np.zeros(N)
for k in range(1, N):
    y[k] = a_true*y[k-1] + b_true*u[k-1] + 0.005*rng.standard_normal()

# Regression matrix and least-squares solution
Phi = np.column_stack([y[:-1], u[:-1]])
Y = y[1:]
theta, *_ = np.linalg.lstsq(Phi, Y, rcond=None)
a_hat, b_hat = theta

tau_hat = -Ts / np.log(a_hat)               # continuous time constant
dc_gain = b_hat / (1 - a_hat)

print(f"a_hat = {a_hat:.3f}, b_hat = {b_hat:.3f}")
print(f"tau   = {tau_hat:.3f} s, DC gain = {dc_gain:.3f}")
```

**Output** (approximate; exact values vary with random seed and library version):



```
a_hat = 0.90, b_hat = 0.10
tau   = 0.95 s, DC gain = 1.00
```

The true values give $\tau = -0.1/\ln 0.9 \approx 0.949$ s and a DC gain of $0.1/(1 - 0.9) = 1$.

**Key Points**

- The excitation signal must be rich enough to expose the dynamics. A single small step may not identify higher-order behavior.
- Always validate on a separate dataset that was not used for fitting.
- Gray-box identification (fitting only physical parameters such as $J$, $b$, $K_t$) usually generalizes better than black-box fits.

### Practical Simulation Examples

**Example: mass-spring-damper analysis with SciPy**

```python
import numpy as np
from scipy import signal

m, b, k = 1.0, 0.5, 2.0

A = np.array([[0.0, 1.0], [-k/m, -b/m]])
B = np.array([[0.0], [1.0/m]])
C = np.array([[1.0, 0.0]])
D = np.array([[0.0]])
sys = signal.StateSpace(A, B, C, D)

wn = np.sqrt(k/m)
zeta = b / (2*np.sqrt(k*m))
poles = np.linalg.eigvals(A)
overshoot = 100*np.exp(-np.pi*zeta/np.sqrt(1 - zeta**2))

t, y = signal.step(sys, T=np.linspace(0, 30, 3000))

print("poles       :", np.round(poles, 4))
print(f"wn          : {wn:.4f} rad/s")
print(f"zeta        : {zeta:.4f}")
print(f"overshoot   : {overshoot:.1f} %")
print(f"final value : {y[-1]:.3f}  (expected 1/k = {1/k:.3f})")
```

**Output** (approximate):



```
poles       : [-0.25+1.3919j -0.25-1.3919j]
wn          : 1.4142 rad/s
zeta        : 0.1768
overshoot   : 56.9 %
final value : 0.500  (expected 1/k = 0.500)
```

**Example: DC motor with full electrical and mechanical dynamics**

```python
import numpy as np
from scipy import signal

# Typical textbook parameters (SI units)
J, b, K, R, L = 0.01, 0.1, 0.01, 1.0, 0.5   # K = Kt = Ke

num = [K]
den = [J*L, J*R + b*L, b*R + K*K]            # (Js+b)(Ls+R) + K^2
G = signal.TransferFunction(num, den)

poles = np.roots(den)
dc_gain = K / (b*R + K*K)

t, w = signal.step(G, T=np.linspace(0, 3, 600))

print("den coefficients:", den)
print("poles           :", np.round(poles, 3))
print(f"DC gain         : {dc_gain:.4f} rad/s per V")
print(f"w(3 s)          : {w[-1]:.4f} rad/s")
```

**Output** (approximate):



```
den coefficients: [0.005, 0.06, 0.1001]
poles           : [-9.998 -2.002]
DC gain         : 0.0999 rad/s per V
w(3 s)          : 0.0957 rad/s
```

The slow pole near $-2$ rad/s dominates (mechanical time constant of about 0.5 s) and the fast pole near $-10$ rad/s reflects the electrical dynamics. Exact printed digits may vary by library version and platform.

**Example: nonlinear tank versus its linearization**

```python
import numpy as np
from scipy.integrate import solve_ivp

A_t, k = 2.0, 1.0                 # area, outflow coefficient
h0 = 1.0
q0 = k*np.sqrt(h0)                # steady inflow for level h0
Rf = 2*np.sqrt(h0)/k
dq = 0.2*q0                       # +20% inflow step

def nonlinear(t, h):
    return [(q0 + dq - k*np.sqrt(max(h[0], 0.0)))/A_t]

def linear(t, dh):
    return [(dq - dh[0]/Rf)/A_t]

t_eval = np.linspace(0, 30, 300)
hn = solve_ivp(nonlinear, [0, 30], [h0], t_eval=t_eval).y[0]
hl = h0 + solve_ivp(linear, [0, 30], [0.0], t_eval=t_eval).y[0]

print(f"nonlinear final level : {hn[-1]:.3f}")
print(f"linearized final level: {hl[-1]:.3f}")
```

The nonlinear steady state satisfies $\sqrt{h} = (q_0 + \Delta q)/k$, giving $h = 1.44$ here. The linearized model predicts $h_0 + R_f \Delta q = 1.40$. The gap grows with the size of the step, which illustrates the limited validity range of a linearized model.

### Modeling in CPS and Industry 4.0

- **Digital twins**: physics-based models (often exported as Functional Mock-up Units under the FMI standard) run alongside the real asset and are kept in sync via sensor data and parameter estimation.
- **Virtual commissioning**: PLC logic and drive tuning are tested against plant models (software-in-the-loop, hardware-in-the-loop) before touching physical equipment.
- **Predictive maintenance**: drift in identified parameters (rising friction $b$, falling thermal resistance, changing motor resistance $R$) can indicate wear or faults.
- **Model-based security and anomaly detection**: residuals between measured outputs and model predictions can reveal sensor spoofing, actuator tampering, or process manipulation. Detection thresholds must be tuned to model error and noise, so false-alarm rates depend on model quality.
- **Tooling**: MATLAB/Simulink, Modelica-based tools (OpenModelica, Dymola), Python (SciPy, python-control, FMPy), and vendor tools for PLC and drive commissioning. Specific tool capabilities vary by version.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Ignoring actuator saturation | Predicted response unachievable, integrator windup | Add saturation blocks, anti-windup |
| Neglecting friction (Coulomb, stiction) | Limit cycles, steady-state error at low speeds | Include nonlinear friction model |
| Unmodeled backlash or compliance | Instability in geared or flexible drives | Model joint elasticity, measure backlash |
| Unmodeled sensor or communication delay | Phase loss, reduced stability margin | Include dead-time or networked-delay model |
| Using a linearized model outside its range | Large prediction errors | Gain scheduling, nonlinear control, or re-linearize |
| Unit inconsistency | Wrong parameter scale | Use SI throughout, document units |
| Overfitting identification data | Poor generalization | Cross-validate, prefer physical parameters |
| Treating parameters as constant | Degraded performance with temperature or wear | Robust design, adaptive or periodic re-identification |

**Conclusion**

Mathematical modeling converts physical behavior into equations that can be analyzed, simulated, and controlled. The workflow is to define the purpose, apply conservation laws and constitutive relations, linearize if needed, express the result as a transfer function or state-space model, estimate parameters, and validate against data. Mechanical, electrical, fluid, and thermal systems reduce to a small family of first-order and second-order building blocks, and electromechanical devices such as the DC motor combine them. In CPS and Industry 4.0 these models underpin controller design, digital twins, virtual commissioning, and model-based monitoring.

**Related Topics**

- Laplace Transform and Transfer Functions
- Block Diagrams and Signal Flow Graphs
- Time-Domain Analysis of First- and Second-Order Systems
- Stability Analysis (Routh-Hurwitz, Root Locus)
- Frequency-Response Methods (Bode, Nyquist)
- PID Controller Design and Tuning
- State-Space Analysis, Controllability, and Observability
- Discrete-Time Systems and the Z-Transform
- System Identification and Parameter Estimation
- Digital Twins and Co-Simulation (FMI)
- Model Predictive Control