## Deadbeat Control


### Overview

**Deadbeat control** is a discrete-time design in which every closed-loop pole is placed at the origin of the $z$-plane. The closed-loop characteristic polynomial becomes $z^n$, so any initial state is driven exactly to zero in at most $n$ sampling periods, where $n$ is the plant order. No continuous-time controller can do this, because continuous-time systems settle only asymptotically. Finite-time settling is possible here only because a sampled-data controller can issue a different control value in each interval.

In a Cyber-Physical System (CPS), deadbeat design appears in high-bandwidth inner loops where a digital controller regulates a physical process through ADC, computation, and a zero-order-hold (ZOH) actuator. Typical cases are motor-drive current loops, grid-tied inverter current control, and nanopositioning stages. Its appeal is the fastest possible response in the sampled-data sense. Its cost is large control effort, high sensitivity to model error, noise amplification, and possible intersample ripple.

**Key Points**

- The closed-loop state matrix is nilpotent ($\Phi_{cl}^n=0$), so the state reaches zero in at most $n$ steps from any initial condition.
- Every closed-loop transfer function is a polynomial in $z^{-1}$ (an FIR system), so every response has finite duration.
- The design is a special case of pole placement. Ackermann's formula with desired polynomial $z^n$ gives the gain directly.
- Settling time is $nT$ and cannot be tuned independently of the sampling period $T$. Shortening $T$ raises the required control amplitude roughly as $1/T^n$.
- Output deadbeat tracking is governed by plant delay and by which plant zeros the design cancels or retains. Cancelling zeros near $z=-1$ produces ringing and intersample ripple.
- The multiple pole at the origin is hypersensitive: a small perturbation $\epsilon$ in the polynomial coefficients splits the poles to radius of order $\epsilon^{1/n}$, and a plant gain error as small as +33% destabilizes the double-integrator design shown below.
- Practical designs relax the settling time (minimum-energy or receding-horizon variants), add saturation handling, and verify robustness by simulation and hardware-in-the-loop (HIL) testing.

### Mathematical Foundations

#### Sampled Plant Model

Consider a continuous plant $\dot x=Ax+Bu$, $y=Cx$ driven through a ZOH with sampling period $T$. Its exact discrete-time model is:

$$x_{k+1}=\Phi x_k+\Gamma u_k,\qquad y_k=Cx_k$$



$$\Phi=e^{AT},\qquad \Gamma=\int_0^{T}e^{As}\,ds\,B$$

A continuous pole $s_i$ maps to a discrete pole $z_i=e^{s_iT}$. A discrete pole at $z=0$ corresponds to $s\to-\infty$, so a deadbeat loop has formally infinite bandwidth on the sampling grid, which is the source of its aggressiveness.

#### Definition and Nilpotency

With state feedback $u_k=-Kx_k$, the closed loop is $x_{k+1}=(\Phi-\Gamma K)x_k$. Deadbeat design chooses $K$ so that:

$$\det\!\left(zI-\Phi+\Gamma K\right)=z^{n}$$

By the Cayley–Hamilton theorem, every square matrix satisfies its own characteristic polynomial, so:

$$(\Phi-\Gamma K)^{n}=0$$

Hence $x_n=(\Phi-\Gamma K)^nx_0=0$ for every $x_0$. A matrix with this property is **nilpotent**. Its Jordan form has only blocks with eigenvalue 0, and the largest block size equals the number of steps needed to reach zero.

#### FIR Property of the Closed Loop

For a deadbeat loop, the sensitivity, complementary sensitivity, and control sensitivity transfer functions are all polynomials in $z^{-1}$. A step disturbance or reference therefore produces a response that reaches an exact steady value after a finite number of samples. This is the frequency-domain statement of finite settling.

#### Existence Condition

A single-input system can be made deadbeat with state feedback if and only if the controllability matrix $W_c=[\Gamma\ \ \Phi\Gamma\ \cdots\ \Phi^{n-1}\Gamma]$ has full rank. More generally, deadbeat state feedback exists if and only if all uncontrollable modes (if any) are already at $z=0$, that is, the system is null-controllable. Plants with pure delays are an example: their delay states are uncontrollable but sit at the origin.

```mermaid
flowchart TD
    A["Sampled plant Phi, Gamma, C"] --> B{"Controllable, or uncontrollable modes only at z = 0?"}
    B -->|"No"| X["Deadbeat state feedback impossible: redesign sensors or actuators"]
    B -->|"Yes"| C["Desired polynomial alpha of z equals z to the n"]
    C --> D["Ackermann: K equals e_n transposed times Wc inverse times Phi to the n"]
    D --> E["Closed-loop matrix is nilpotent: state zero in at most n steps"]
    E --> F["Check control amplitude against actuator limits"]
    F --> G["Check robustness to model error, delay, and noise"]
```

### State-Feedback Deadbeat Design

#### Ackermann's Formula

For a single-input system, Ackermann's formula places the closed-loop poles at the roots of a desired polynomial $\alpha(z)$:

$$K=\begin{bmatrix}0&\cdots&0&1\end{bmatrix}W_c^{-1}\,\alpha(\Phi)$$

For deadbeat design $\alpha(z)=z^n$, so $\alpha(\Phi)=\Phi^n$:

$$K=\begin{bmatrix}0&\cdots&0&1\end{bmatrix}W_c^{-1}\,\Phi^{n}$$

The inverse $W_c^{-1}$ exists only for a controllable pair. Numerically, Ackermann's formula is poorly conditioned for large $n$ [Inference: this is the generally reported behavior, and conditioning depends on the plant]. Higher-order designs should use a numerically robust pole-placement routine or the polynomial method shown later.

#### Interpretation

Deadbeat control inverts the plant's reachability map. The first $n$ control values $u_0,\dots,u_{n-1}$ form the unique sequence that moves $x_0$ to the origin in $n$ steps, and the feedback law regenerates that sequence at every step from the measured state.

#### Worked Example: Double Integrator

A double integrator ($\ddot p=u$, with state $x=[p\ \ v]^\top$) sampled with ZOH has:

$$\Phi=\begin{bmatrix}1&T\\0&1\end{bmatrix},\qquad \Gamma=\begin{bmatrix}T^2/2\\T\end{bmatrix}$$

The controllability matrix and its inverse are:

$$W_c=\begin{bmatrix}T^2/2&3T^2/2\\T&T\end{bmatrix},\qquad W_c^{-1}=\begin{bmatrix}-1/T^2&3/(2T)\\1/T^2&-1/(2T)\end{bmatrix}$$

The last row of $W_c^{-1}$ is $[1/T^2\ \ -1/(2T)]$ and $\Phi^2=\begin{bmatrix}1&2T\\0&1\end{bmatrix}$, so:

$$K=\begin{bmatrix}\dfrac{1}{T^2}&\dfrac{3}{2T}\end{bmatrix}$$

The closed-loop matrix is:

$$\Phi-\Gamma K=\begin{bmatrix}1/2&T/4\\-1/T&-1/2\end{bmatrix}$$

Its trace is 0 and its determinant is $-1/4+1/4=0$, so the characteristic polynomial is $z^2$ and the matrix is nilpotent.

For $T=0.1$ s, $K=[100\ \ 15]$. Starting from $x_0=[1\ \ 0]^\top$ (a unit position error at rest):

- $u_0=-Kx_0=-100$, giving $x_1=[0.5\ \ -10]^\top$
- $u_1=-(100\cdot0.5+15\cdot(-10))=+100$, giving $x_2=[0\ \ 0]^\top$

The state reaches the origin in exactly two samples. The control amplitude is $100$ for a unit displacement, which illustrates the effort/speed trade-off analyzed in a later section.

```python
import numpy as np

T = 0.1
Phi = np.array([[1.0, T], [0.0, 1.0]])
Gam = np.array([[T**2 / 2], [T]])
K = np.array([[1 / T**2, 3 / (2 * T)]])

z = lambda v: round(float(v), 6) + 0.0   # remove -0.0 and round-off residue

x = np.array([[1.0], [0.0]])
for k in range(4):
    u = -(K @ x).item()
    print(f"k={k}  p={z(x[0,0]):7.3f}  v={z(x[1,0]):7.3f}  u={z(u):8.2f}")
    x = Phi @ x + Gam * u
```

**Output**

```plaintext
k=0  p=  1.000  v=  0.000  u= -100.00
k=1  p=  0.500  v=-10.000  u=  100.00
k=2  p=  0.000  v=  0.000  u=   -0.00
k=3  p=  0.000  v=  0.000  u=   -0.00
```

The two `-0.00` entries in the last column are a formatting artifact of the `u` column (it is rounded but not passed through the sign-clearing helper in the print statement). The value is zero up to floating-point round-off.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 345" width="520" height="345" font-family="sans-serif" font-size="12">
<title>Deadbeat Response of a Double Integrator (svg_diagram)</title>
<text x="260" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Deadbeat Response of a Double Integrator (svg_diagram)</text>
<line x1="80" y1="40" x2="80" y2="175" stroke="currentColor" />
<line x1="80" y1="160" x2="440" y2="160" stroke="currentColor" />
<line x1="230" y1="40" x2="230" y2="300" stroke="gray" stroke-dasharray="4,4" />
<line x1="380" y1="40" x2="380" y2="300" stroke="gray" stroke-dasharray="4,4" />
<path d="M80,60 Q155,60 230,110 Q305,160 380,160 L440,160" fill="none" stroke="#3b82f6" stroke-width="2" />
<circle cx="80" cy="60" r="4" fill="#3b82f6" />
<circle cx="230" cy="110" r="4" fill="#3b82f6" />
<circle cx="380" cy="160" r="4" fill="#3b82f6" />
<text x="52" y="64" fill="currentColor">1.0</text>
<text x="52" y="114" fill="currentColor">0.5</text>
<text x="62" y="164" fill="currentColor">0</text>
<text x="90" y="48" fill="currentColor">position p(t)</text>
<line x1="80" y1="200" x2="80" y2="300" stroke="currentColor" />
<line x1="80" y1="250" x2="440" y2="250" stroke="currentColor" />
<polyline points="80,250 80,290 230,290 230,210 380,210 380,250 440,250" fill="none" stroke="#d9534f" stroke-width="2" />
<text x="40" y="214" fill="currentColor">+100</text>
<text x="40" y="294" fill="currentColor">-100</text>
<text x="90" y="212" fill="currentColor">control u(t)</text>
<text x="80" y="318" text-anchor="middle" fill="currentColor">k = 0</text>
<text x="230" y="318" text-anchor="middle" fill="currentColor">k = 1</text>
<text x="380" y="318" text-anchor="middle" fill="currentColor">k = 2</text>
<text x="260" y="337" text-anchor="middle" fill="currentColor">T = 0.1 s, x0 = (1, 0): state exactly zero at k = 2 and control returns to zero</text>
</svg>

#### Multivariable Systems

For a plant with $m$ independent inputs, the settling time is governed by the **controllability index** $\nu$, the smallest integer such that $[\Gamma\ \ \Phi\Gamma\ \cdots\ \Phi^{\nu-1}\Gamma]$ has rank $n$. It satisfies $\nu\ge\lceil n/m\rceil$, so extra actuators can make the loop settle in fewer than $n$ steps. The nilpotent closed-loop matrix then has its largest Jordan block of size $\nu$. Multivariable deadbeat gains are not unique, and the extra freedom can be used to minimize gain norms or decouple the loop.

#### Plants with Delay

For a plant with an input delay of $d$ whole samples, $x_{k+1}=\Phi x_k+\Gamma u_{k-d}$, define the augmented state $\xi_k=[x_k^\top\ \ u_{k-1}^\top\ \cdots\ u_{k-d}^\top]^\top$ of dimension $n+d$ (single input). Deadbeat design on this augmented model settles in $n+d$ steps. The $d$ extra steps are the time taken for already-issued commands to propagate. The delay may include ADC latency, computation time, network transport, and PWM update, and all of it must be counted.

### Deadbeat Observers and Output Feedback

#### Observer Design

When the full state is not measured, a **deadbeat observer** (predictor form) is:

$$\hat x_{k+1}=\Phi\hat x_k+\Gamma u_k+L\,(y_k-C\hat x_k)$$

The estimation error $\tilde x=x-\hat x$ obeys $\tilde x_{k+1}=(\Phi-LC)\tilde x_k$. Choosing $L$ so that $\det(zI-\Phi+LC)=z^n$ makes the error vanish exactly after $n$ samples in the absence of noise and model error. By duality with Ackermann's formula:

$$L=\Phi^{n}\,W_o^{-1}\begin{bmatrix}0\\\vdots\\0\\1\end{bmatrix},\qquad W_o=\begin{bmatrix}C\\C\Phi\\\vdots\\C\Phi^{n-1}\end{bmatrix}$$

The observer requires observability. Because the combined controller and observer are linear, the separation principle holds: the full output-feedback loop has characteristic polynomial $z^{2n}$ and settles within $2n$ samples from arbitrary initial state and initial estimate. With a current estimator (measurement update before the control computation), the total can be shorter [Inference: exact counts depend on the observer structure].

#### Worked Example: Observer for the Double Integrator

With $C=[1\ \ 0]$, $W_o=\begin{bmatrix}1&0\\1&T\end{bmatrix}$ and $W_o^{-1}=\begin{bmatrix}1&0\\-1/T&1/T\end{bmatrix}$. Then:

$$L=\Phi^2\begin{bmatrix}0\\1/T\end{bmatrix}=\begin{bmatrix}2\\1/T\end{bmatrix}$$

The error matrix $\Phi-LC=\begin{bmatrix}-1&T\\-1/T&1\end{bmatrix}$ has zero trace and zero determinant, so it is nilpotent.

#### Noise Amplification

With measurement noise $v_k$, the error evolves as $\tilde x_{k+1}=(\Phi-LC)\tilde x_k-Lv_k$. For this example, using $(\Phi-LC)L=[-1\ \ -1/T]^\top$, the error becomes a two-tap FIR function of the noise:

$$\tilde p_k=-(2v_k-v_{k-1}),\qquad \tilde v_k=-\frac{v_k-v_{k-1}}{T}$$

The velocity estimate is a finite difference of measurements, and the position noise gain is $\sqrt{5}$. If $v_k$ is white quantization noise with step $q$ (standard deviation $q/\sqrt{12}$), the velocity-estimate standard deviation is:

$$\sigma_{\tilde v}=\frac{\sqrt2\,q}{\sqrt{12}\,T}=\frac{q}{T\sqrt6}$$

A deadbeat observer behaves like a differentiator, so its noise gain grows as $1/T$. In noisy or coarsely quantized systems a slower observer (Kalman or pole-placed inside the unit circle) is usually preferable, while the controller can remain deadbeat.

```mermaid
flowchart LR
    R["Reference or setpoint"] --> CTRL["State feedback: u equals minus K times x-hat"]
    CTRL --> ZOH["DAC or PWM with ZOH"]
    ZOH --> PLANT["Plant"]
    PLANT --> SENS["Sensor and ADC"]
    SENS --> OBS["Deadbeat observer: gain L"]
    CTRL -->|"u_k"| OBS
    OBS -->|"x-hat"| CTRL
```

### Polynomial and Transfer-Function Design

#### Ragazzini's Formula

For a unity-feedback loop with a pulse-transfer function plant $G(z)$ and a desired closed-loop response $H(z)$ from reference to output, the controller is:

$$C(z)=\frac{H(z)}{G(z)\,\bigl(1-H(z)\bigr)}$$

Deadbeat tracking of a step reference requires $H(z)$ to be a polynomial in $z^{-1}$ (finite impulse response) with $H(1)=1$ so the steady-state error is zero. The constraints for a physically sound design are:

1. **Causality.** $H(z)$ must contain at least the pure delay of $G(z)$.
2. **Unstable plant zeros.** Every zero of $G$ on or outside the unit circle must also be a zero of $H$. The controller cannot cancel it without creating an unstable hidden mode.
3. **Unstable plant poles.** Every pole of $G$ on or outside the unit circle must be a zero of $1-H$.
4. **Ripple-free tracking.** For the *control signal* to settle in finite time (so no intersample ripple remains), $H$ must contain *all* zeros of $G$, including stable zeros and sampling zeros near $z=-1$.

The minimum number of samples to settle is the plant delay plus the number of zeros that $H$ must contain.

#### Worked Example: Ripple-Free Output Deadbeat for the Double Integrator

The ZOH-sampled double integrator has:

$$G(z)=\frac{T^2(z+1)}{2(z-1)^2}=\frac{T^2}{2}\cdot\frac{z^{-1}(1+z^{-1})}{(1-z^{-1})^2}$$

It has one delay and a sampling zero at $z=-1$. The ripple-free minimal choice puts that zero in $H$, normalized for unit DC gain:

$$H(z)=\frac{z^{-1}+z^{-2}}{2}$$

Then $H/G=(1-z^{-1})^2/T^2$ and $1-H=(1-z^{-1})(2+z^{-1})/2$, which gives:

$$C(z)=\frac{z-1}{T^2\left(z+\tfrac12\right)}$$

The loop gain is $C(z)G(z)=\dfrac{z+1}{2\left(z+\tfrac12\right)(z-1)}$, and $1+CG=0$ reduces to $2z^2=0$, confirming a deadbeat characteristic polynomial. The difference equation is:

$$u_k=-\tfrac12u_{k-1}+\frac{e_k-e_{k-1}}{T^2},\qquad e_k=r_k-y_k$$

```python
import numpy as np

T = 0.1
Phi = np.array([[1.0, T], [0.0, 1.0]])
Gam = np.array([T**2 / 2, T])
z = lambda v: round(float(v), 6) + 0.0

x = np.zeros(2)
u_prev, e_prev, r = 0.0, 0.0, 1.0
for k in range(5):
    y = x[0]
    e = r - y
    u = -0.5 * u_prev + (e - e_prev) / T**2
    print(f"k={k}  y={z(y):6.3f}  e={z(e):6.3f}  u={z(u):8.2f}")
    x = Phi @ x + Gam * u
    u_prev, e_prev = u, e
```

**Output**

```plaintext
k=0  y= 0.000  e= 1.000  u=  100.00
k=1  y= 0.500  e= 0.500  u= -100.00
k=2  y= 1.000  e= 0.000  u=    0.00
k=3  y= 1.000  e= 0.000  u=    0.00
k=4  y= 1.000  e= 0.000  u=    0.00
```

The output reaches the reference in two samples, the control returns to zero, and the response is ripple-free. The control sequence matches the state-feedback deadbeat sequence.

#### RST Polynomial Design with Integral Action

A general two-degree-of-freedom controller $R(z)u=T(z)r-S(z)y$ for plant $A(z)y=B(z)u$ gives the closed-loop characteristic polynomial from the **Diophantine equation**:

$$A(z)R(z)+B(z)S(z)=A_{cl}(z)$$

Choosing $A_{cl}(z)=z^{N}$ makes it deadbeat. The equation is solvable when $A$ and $B$ are coprime, because its Sylvester matrix is then nonsingular. For plant order $n$ with $\deg B\le n-1$ and no integrator in the controller, the minimal solution has $\deg R=\deg S=n-1$ and $N=2n-1$. Forcing an integrator by writing $R=(z-1)R'$ raises the minimum to $N=2n$. These counts correspond to the combined controller and observer settling time, as in the state-space formulation.

**Example**

Take a first-order thermal-type plant $G(z)=b/(z-a)$ with $a=0.9$ and $b=0.1$ (DC gain 1). Forcing integral action, $R=z-1$ and $S=s_1z+s_0$. Matching $(z-a)(z-1)+b(s_1z+s_0)=z^2$ gives $s_1=(1+a)/b=19$ and $s_0=-a/b=-9$. A constant $T=1/b=10$ gives unit DC gain from $r$ to $y$. The control law is:

$$u_{k+1}=u_k+10\,r_k-19\,y_{k+1}+9\,y_k$$

With plant $y_{k+1}=0.9y_k+0.1u_k$, a unit step $r_k=1$ for $k\ge0$, and zero initial conditions:

| $k$ | 0 | 1 | 2 | 3 | 4 |
| --- | --- | --- | --- | --- | --- |
| $y_k$ | 0 | 0 | 1 | 1 | 1 |
| $u_k$ | 0 | 10 | 1 | 1 | 1 |

The output settles two samples after the step. The initial control kick (10 against a steady value of 1) is the price of that speed. A proportional-only design on the same plant, $u_k=(r_k-ay_k)/b$, achieves one-step response but offers no disturbance rejection.

#### Minimum Settling Samples

For a plant $G(z)=z^{-d}B(z^{-1})/A(z^{-1})$ with $\deg B=m$, the shortest ripple-free deadbeat response to a step reference is:

$$H(z)=\frac{z^{-d}B(z^{-1})}{B(1)},\qquad N=d+m \text{ samples}$$

For a ZOH-sampled plant of order $n$ without extra delay, typically $d=1$ and $m=n-1$, so $N=n$, matching the state-feedback result.

### Intersample Behavior, Ringing, and Ripple

A deadbeat design guarantees exact values only *at the sampling instants*. Between samples the continuous plant evolves under a piecewise-constant input, and the continuous output can deviate substantially.

**Ringing** occurs when the controller cancels plant zeros near $z=-1$, creating controller poles there. The control signal then oscillates with alternating sign each sample. These oscillations are invisible in the sampled output if they cancel at the sampling instants.

**Example**

Apply the minimal choice $H(z)=z^{-1}$ to the double integrator (T = 0.1 s, unit step), which cancels the zero at $z=-1$. The controller becomes $C(z)=2(z-1)/(T^2(z+1))$ with a pole on the unit circle at $-1$. The output equals the reference at every sample from $k=1$ onward, but:

- $u_0=2r/T^2=200$, then $u_k=\pm4r/T^2=\mp400$ alternating forever for $k\ge1$
- The velocity alternates between $\pm2r/T=\pm20$
- Between samples $T$ and $2T$ the position is $p(s)=1+20s-200s^2$, which peaks at $1.5$ at $s=0.05$ s, a 50% intersample overshoot, then returns to 1 at the next sample

Including the zero in $H$, as in the earlier ripple-free example, removes both problems at the cost of one extra sample (two instead of one).

**Key Points**

- State-feedback regulation to the origin is naturally ripple-free, because the control becomes exactly zero once the state is zero.
- For output tracking, ripple-free behavior requires $U(z)=\dfrac{H(z)}{G(z)}R(z)$ to be a finite polynomial, which holds only when $H$ contains every zero of $G$.
- Tracking ramp or higher-order references additionally requires the plant to contain enough integrators to hold the control constant in steady state.
- Verify intersample behavior with a continuous-plant simulation, not only a discrete model.

### Control Effort and Settling-Time Trade-offs

#### Scaling with the Sampling Period

For a chain of $n$ integrators, the control is the $n$th derivative of the output, so deadbeat settling in $nT$ seconds demands:

$$|u|_{peak}\sim\frac{|x_1(0)|}{T^{n}}$$

For the double integrator ($n=2$) at $T=0.1$ s the peak is $100$ for a unit step. Halving $T$ quadruples it. Deadbeat control is therefore limited by the actuator, not by the algorithm. Practical consequences:

- Choose $T$ so that $\max|u_0|=\max|K x_0|$ stays within actuator limits for the largest expected disturbance.
- Saturation breaks the finite-settling property, and an integrating or nilpotent loop can wind up. Handle saturation explicitly (see Implementation).
- Deadbeat is rarely suitable when the plant is stiff relative to $T$, or when large step changes are expected, unless the reference is rate-limited or pre-filtered.

#### Relaxing the Settling Time: Minimum-Energy Variant

If the settling horizon $N>n$ is allowed, the extra freedom can be used to reduce control effort. Stack the inputs $U=[u_0\ \cdots\ u_{N-1}]^\top$ and define $W_N=[\Phi^{N-1}\Gamma\ \cdots\ \Phi\Gamma\ \ \Gamma]$. The terminal condition $x_N=0$ requires $W_NU=-\Phi^Nx_0$, and the minimum-norm solution is:

$$U=-W_N^\top\left(W_NW_N^\top\right)^{-1}\Phi^{N}x_0$$

Applying only $u_0$ and recomputing each sample gives a receding-horizon controller with a zero terminal-state constraint, which is a simple form of model predictive control (MPC). For $N=n$ it reduces to ordinary deadbeat control.

```python
import numpy as np

T = 0.1
Phi = np.array([[1.0, T], [0.0, 1.0]])
Gam = np.array([[T**2 / 2], [T]])
x0 = np.array([[1.0], [0.0]])

for N in (2, 3, 4):
    W = np.hstack([np.linalg.matrix_power(Phi, N - 1 - i) @ Gam for i in range(N)])
    U = -W.T @ np.linalg.solve(W @ W.T, np.linalg.matrix_power(Phi, N) @ x0)
    u = np.round(U.ravel(), 6) + 0.0
    seq = ", ".join(f"{v:.1f}" for v in u)
    print(f"N={N}  settle={N*T:.1f}s  peak={np.abs(u).max():6.1f}  energy={(u**2).sum():8.1f}  U=[{seq}]")
```

**Output**

```plaintext
N=2  settle=0.2s  peak= 100.0  energy= 20000.0  U=[-100.0, 100.0]
N=3  settle=0.3s  peak=  50.0  energy=  5000.0  U=[-50.0, 0.0, 50.0]
N=4  settle=0.4s  peak=  30.0  energy=  2000.0  U=[-30.0, -10.0, 10.0, 30.0]
```

One extra sample of settling time halves the peak control, and two extra samples reduce it to 30% of the deadbeat value.

#### Link to Time-Optimal and Constrained Control

Deadbeat control is the minimum-time controller *for a given sampling period when control is unconstrained*. With a saturation limit $u_{max}$, the true minimum-time controller is generally bang-bang with a different structure, and for a linear plant with real eigenvalues it requires up to $n$ switchings. When limits matter, MPC with terminal equality constraint $x_N=0$ and input bounds is the systematic generalization: it recovers deadbeat behavior when the bounds are inactive.

### Robustness and Sensitivity

#### Root Splitting at a Multiple Pole

The deadbeat polynomial $z^n$ has an $n$-fold root at zero. Perturbing the constant coefficient by $\epsilon$ gives $z^n=\epsilon$, so the poles move to radius:

$$|z|=|\epsilon|^{1/n}$$

For $n=2$ and $\epsilon=10^{-4}$, $|z|=0.01$, a hundredfold larger than $\epsilon$. This sensitivity is generic for repeated roots, and in practice it means that small model errors, finite word-length coefficient rounding, and numerical noise all appear as poles of nonzero radius. Proper behavior is typically still stable for small errors, but the response is no longer exactly finite.

#### Gain Mismatch for the Double Integrator

Suppose the true input gain is $(1+\delta)\Gamma$ while the controller uses the nominal $K$. The perturbed closed-loop matrix is $\Phi-(1+\delta)\Gamma K=(\Phi-\Gamma K)-\delta\Gamma K$, which yields the characteristic polynomial:

$$z^2+2\delta z-\delta=0$$

Applying the Jury stability conditions gives stability for $-1<\delta<1/3$. The loop therefore tolerates a gain increase of only 33% but a decrease of 100%. Overestimating how weakly the plant responds (that is, the plant is stronger than modeled) is the dangerous direction.

```python
import numpy as np

T = 0.1
Phi = np.array([[1.0, T], [0.0, 1.0]])
Gam = np.array([[T**2 / 2], [T]])
K = np.array([[1 / T**2, 3 / (2 * T)]])

for d in (-0.5, 0.0, 0.2, 1 / 3, 0.5):
    Acl = Phi - (1 + d) * Gam @ K
    rho = max(abs(np.linalg.eigvals(Acl)))
    print(f"delta={d:6.3f}  spectral radius={rho:.4f}")
```

**Output**

```plaintext
delta=-0.500  spectral radius=0.7071
delta= 0.000  spectral radius=0.0000
delta= 0.200  spectral radius=0.6899
delta= 0.333  spectral radius=1.0000
delta= 0.500  spectral radius=1.3660
```

#### Other Sensitivities

- **Delay and jitter.** A deadbeat loop is designed for an exact delay count. An unmodeled extra sample, or variable computation time, moves poles away from the origin. Fix the input-to-output latency by applying outputs at a defined time point (for example the next timer tick), and include that latency in the model.
- **Measurement noise.** Deadbeat gains act like high-order differentiators. Noise amplification scales with $1/T$ for the velocity channel and worse for higher-order plants. Consider a noise budget before choosing $T$.
- **Unmodeled dynamics.** High-frequency resonances and actuator lag are excited by the aggressive control. Deadbeat design assumes the model is exact up to $z^n$, so unmodeled modes may be destabilized.
- **Finite word length.** Gains scale as $1/T^n$ (for the double integrator at $T=1$ ms, $K_1=10^6$ and $K_2=1500$), which demands wide fixed-point formats or per-unit scaling. Coefficient rounding perturbs the nilpotent structure, and the resulting pole splitting follows the $\epsilon^{1/n}$ rule.
- **Saturation.** When $u$ saturates, the state does not reach zero in $n$ steps, and the estimator must be fed the *applied* (saturated) control to remain consistent.

### Comparison with Other Design Methods

| Method | Settling | Control effort | Robustness | Typical use |
| --- | --- | --- | --- | --- |
| Deadbeat | Exactly $nT$ (state) | Very high | Low | Fast inner loops with accurate models |
| Pole placement (inside unit circle) | Asymptotic, tunable | Moderate | Moderate to good | General digital control |
| LQR / LQG | Asymptotic, optimal trade-off | Tunable by weights | Good (LQR margins) | Multivariable regulation |
| Minimum-energy finite horizon | Exactly $NT$, $N>n$ | Lower than deadbeat | Low to moderate | Smoother finite-time transfers |
| MPC with terminal constraint | Finite, constraint-aware | Respects limits | Model-dependent | Constrained loops |
| Time-optimal (bang-bang) | Minimum with limits | At saturation | Low (chatter) | Point-to-point motion with hard limits |

### Applications in CPS and Industry 4.0

#### Predictive (Deadbeat) Current Control of Drives and Converters

Electrical current in an inductive load with resistance $R$, inductance $L$, and back-EMF $e$ follows $L\,\tfrac{di}{dt}=v-Ri-e$. A ZOH discretization gives $i_{k+1}=a\,i_k+b\,(v_k-e_k)$ with $a=e^{-RT/L}$ and $b=(1-a)/R$ (the Euler approximation uses $a\approx1-RT/L$ and $b\approx T/L$). A one-step deadbeat law is:

$$v_k=e_k+\frac{i^*_{k+1}-a\,i_k}{b}$$

When the computation delays the applied voltage by one sample, the controller predicts $\hat i_{k+1}=a\,i_k+b\,(v_{k-1}-e_{k-1})$ and commands $v_k=\hat e+(i^*_{k+2}-a\hat i_{k+1})/b$. The current then follows the reference with a two-sample lag. Voltage is bounded by the DC link, so large reference steps saturate the command and clamp the correction, and the inductance estimate $\hat L$ must be accurate. A controller gain that is too high relative to the true plant is the dangerous direction, which in this loop corresponds to using an inductance estimate larger than the true value [Inference: verify by simulation for the specific drive, since saturation and PWM effects modify the stability region].

#### Other Uses

- **Nanopositioning and wafer stages.** Settling in a fixed number of samples is attractive when step-and-settle time directly limits throughput; reference shaping (rate-limiting) is used to keep control effort moderate.
- **Robot joint inner loops.** Fast torque or current loops are often deadbeat or nearly deadbeat, with slower outer position and velocity loops cascaded around them.
- **Deadbeat observers for diagnostics.** A finite-time-convergent observer yields residuals that become exactly zero after a known number of samples in the fault-free, noise-free case, which simplifies threshold design [Inference: noise sensitivity limits real-world use].
- **Networked and edge control.** Because settling is finite and known, the loop recovers from a transient (for example a missed packet burst) in a bounded number of samples, provided delay and loss are modeled; this is a design option rather than a guarantee.

### Design Procedure

```mermaid
flowchart TD
    A["Identify plant model and verify accuracy"] --> B["Choose sampling period T from actuator limits and noise budget"]
    B --> C["Build sampled model with ZOH and all delays"]
    C --> D{"Full state measured?"}
    D -->|"Yes"| E["State-feedback deadbeat gain K"]
    D -->|"No"| F["Deadbeat or slower observer L plus gain K"]
    E --> G["Add reference and disturbance path: feedforward or integral action"]
    F --> G
    G --> H["Add saturation handling and anti-windup"]
    H --> I["Simulate continuous plant including intersample behavior"]
    I --> J{"Peak control, ripple, margin to model error acceptable?"}
    J -->|"No"| K["Increase T, relax settling horizon, slow the observer, or reshape the reference"]
    K --> B
    J -->|"Yes"| L["Bit-accurate and HIL tests with timing and jitter"]
    L --> M["Freeze design and document robustness margins"]
```

**Step-by-step summary:**

1. Establish the plant model and quantify its uncertainty, because a deadbeat loop is only as good as its model.
2. Choose $T$ from the peak-control requirement ($|u|_{peak}\sim|x_0|/T^n$), the noise budget, and the computation time available.
3. Build the sampled model with ZOH, including the full delay budget, and check controllability.
4. Compute $K$ with Ackermann's formula or a robust pole-placement routine, and verify that $\Phi-\Gamma K$ is nilpotent numerically.
5. Select an observer if needed; consider a non-deadbeat observer when noise is significant.
6. Add the reference path: for a step, use a steady-state target $(x_{ss},u_{ss})$ so that the *error* state is deadbeat, or use the polynomial RST form with a ripple-free $H(z)$.
7. Add input saturation handling and fix the latency (apply outputs at the next timer tick).
8. Check robustness by sweeping gain, delay, and noise level in simulation, then verify on HIL hardware.

### Implementation

#### Deadbeat Controller with Observer (C)

The following float implementation covers the double-integrator example, using the predictor-form observer from earlier. Cycle times, timer triggering, and numerical behavior depend on the target MCU and toolchain.

```c
#include <stdint.h>

#define T_S    0.001f              /* sampling period (s) */
#define U_MAX  50.0f               /* actuator limit (plant units) */

/* Gains scale as 1/T^n: use per-unit scaling or wide formats in fixed-point */
static const float K1 = 1.0f / (T_S * T_S);
static const float K2 = 1.5f / T_S;
static const float L1 = 2.0f;
static const float L2 = 1.0f / T_S;

static float x1h = 0.0f, x2h = 0.0f;   /* state estimates (position, velocity) */

static inline float clampf(float v, float lo, float hi)
{
    return (v < lo) ? lo : ((v > hi) ? hi : v);
}

/* Call once per period from a timer-triggered ISR.
   y: position measurement, r: position setpoint.
   Returns the control u to be applied at the next timer tick. */
float deadbeat_step(float y, float r)
{
    /* Error coordinates relative to a constant setpoint r:
       the setpoint is an equilibrium of the double integrator with u = 0 */
    float y_err  = y - r;
    float x1_err = x1h;                         /* estimate of (p - r) */

    float e   = y_err - x1_err;                 /* innovation */
    float u   = -(K1 * x1h + K2 * x2h);
    float u_s = clampf(u, -U_MAX, U_MAX);       /* actuator limit */

    /* Observer driven by the APPLIED (saturated) control */
    float x1n = x1h + T_S * x2h + 0.5f * T_S * T_S * u_s + L1 * e;
    float x2n = x2h + T_S * u_s + L2 * e;
    x1h = x1n;
    x2h = x2n;
    return u_s;
}
```

**Notes**

- The observer receives the saturated control so that the estimate stays consistent with the plant when the actuator clips.
- With saturation active, finite-time settling is lost. A common approach is to rate-limit the reference so that the unsaturated deadbeat command stays within limits.
- A one-sample computation delay should be included in the model, or the control should be applied at the next tick with the observer predicting one step ahead.
- Using single-precision float is usually adequate here, but near-integrator states with small increments can suffer absorption. Re-center or use a wider accumulator if needed.

### Verification and Validation

1. **Nilpotency check.** Confirm numerically that $\|(\Phi-\Gamma K)^n\|$ is at round-off level, and check the spectral radius of the quantized gains.
2. **Initial-condition tests.** Verify exact settling from several initial states, including worst-case ones.
3. **Intersample simulation.** Simulate the continuous plant with the ZOH controller and a fine time grid, and examine peak overshoot between samples.
4. **Robustness sweeps.** Vary plant gain, time constants, delay, and noise level (Monte Carlo) and record the spectral radius, settling time, and peak control.
5. **Saturation tests.** Apply large steps and verify recovery without windup or limit cycling.
6. **Quantization and word length.** Run a bit-accurate model with the target number format, since gains scale as $1/T^n$.
7. **Processor- and hardware-in-the-loop.** Measure latency, jitter, and worst-case execution time on target. Jitter directly perturbs the exact delay assumption.
8. **Regression vectors.** Store golden input and output sequences for each firmware and toolchain version.

**Metrics to track**

- Settling time in samples under nominal and perturbed models
- Peak and RMS control signal, and fraction of time saturated
- Spectral radius of the closed loop across the model-uncertainty set
- Intersample peak deviation relative to sampled values
- Noise-induced RMS of control and of state estimates

### Common Pitfalls

- Treating the exact $nT$ settling time as a guarantee in the presence of model error, delay jitter, noise, or saturation.
- Ignoring the control amplitude, which grows as $1/T^n$, and sizing the actuator or $T$ afterward.
- Cancelling plant zeros near or on $z=-1$ (producing ringing) or outside the unit circle (producing internal instability).
- Verifying only sampled outputs and missing intersample ripple.
- Using a deadbeat observer with noisy or coarsely quantized sensors without budgeting the $1/T$ noise gain.
- Forgetting computation and communication delay in the model, which makes a "two-step" loop effectively three or more steps and misplaces the poles.
- Letting the observer run on the commanded rather than the applied (saturated) control.
- Computing deadbeat gains with Ackermann's formula for high-order or poorly conditioned plants without checking the result numerically.
- Applying deadbeat design to plants with fast unmodeled resonances or large parameter variation.

### Summary

| Aspect | Deadbeat behavior |
| --- | --- |
| Closed-loop poles | All at $z=0$; characteristic polynomial $z^n$ |
| State settling | At most $n$ samples (single input); $\nu$ samples for multi-input with controllability index $\nu$ |
| Delay | $n+d$ samples for $d$ whole-sample input delay |
| Output tracking | Minimum $d+m$ samples for ripple-free step tracking |
| Control effort | Roughly $|x_0|/T^n$; very large for small $T$ |
| Robustness | Low; root splitting $\sim\epsilon^{1/n}$ and +33% gain limit in the double-integrator example |
| Observer | Deadbeat observer is a finite-difference estimator; noise gain $\sim1/T$ |
| Intersample | Can ripple; ripple-free requires all plant zeros in $H(z)$ |
| Relaxations | Minimum-energy horizon $N>n$, receding-horizon with terminal constraint, slower observer |

**Conclusion**

Deadbeat control delivers the fastest response achievable in a sampled-data loop by making the closed loop nilpotent, so states and tracking errors vanish exactly in a finite, known number of samples. This property comes from perfect cancellation of dynamics on the sampling grid, which is also why the design is fragile: it demands large control amplitudes, amplifies measurement noise, depends on an exact delay and gain model, and can hide ringing and intersample ripple behind perfect sampled outputs. Sound practice selects the sampling period against actuator and noise limits, retains plant zeros in the closed-loop response for ripple-free behavior, handles saturation explicitly, and verifies robustness by simulation and hardware-in-the-loop testing. When robustness or effort matters more than minimum time, relaxing the settling horizon or moving to a pole-placement, LQ, or constrained-MPC design is usually the better choice.

**Related Topics**

- Pole placement and Ackermann's formula for discrete-time systems
- Discrete-time state-space models and exact ZOH discretization
- Observer design, Kalman filtering, and separation principle
- RST polynomial controllers and Diophantine equation methods
- Minimum-time and time-optimal control with input constraints
- Model predictive control with terminal constraints and finite-horizon problems
- Predictive current control in electric drives and power converters
- Input shaping, reference prefilters, and trajectory generation for motion systems
- Intersample behavior and lifting techniques for sampled-data systems
- Anti-windup design and saturation handling in digital controllers
- Finite word-length effects and numerical conditioning of high-gain controllers
- Delay compensation and Smith-predictor-type structures in sampled-data loops