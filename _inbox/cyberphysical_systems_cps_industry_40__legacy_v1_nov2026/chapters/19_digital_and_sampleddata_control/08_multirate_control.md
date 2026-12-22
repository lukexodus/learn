## Multirate Control


### Overview

A **multirate control system** updates different signals, loops, or computations at different sampling periods. A single-rate digital controller assumes that every sensor is read, and every actuator is updated, at the same period $T$. Real Cyber-Physical Systems (CPS) rarely work that way:

- Sensors differ widely in speed. A MEMS gyroscope may deliver 1 kHz data, a GNSS receiver 10 Hz, a vision system 30 Hz, and a gas analyzer one value every few seconds.
- Actuators and power stages (PWM, servo drives) can often be updated much faster than the measurement that drives them.
- Cascaded loops (current, speed, position) have bandwidths separated by roughly an order of magnitude each, so running every loop at the fastest rate wastes computation.
- CPU time, bus bandwidth, and network capacity are shared. Assigning each loop only the rate it needs is cheaper than a uniform fast rate.

The key mathematical fact is that a system with several sampling rates is **periodic time-varying**, not time-invariant, even when the plant is linear time-invariant (LTI). Its behavior repeats every **frame period** $T_f$, the least common multiple of all sampling periods (the **hyperperiod**). The standard tool is **lifting**, which stacks the signals inside one frame into vectors and turns the periodic system into an LTI system at the frame rate.

**Key Points**

- Multirate control covers two distinct ideas: (a) one control problem with signals at different rates (dual-rate sensing and actuation, multirate estimation), and (b) cascaded loops running at different rates.
- The plant is still LTI at the base (fastest) rate. The periodic time variation comes from the sampling pattern and from the controller.
- Lifting preserves stability, controllability, and observability information, and converts rate-changing systems into LTI systems with larger input and output dimensions.
- Fast actuation with slow sensing can recover controllability that slow-rate sampling loses (pathological sampling of oscillatory modes). Fast sensing with slow actuation can recover observability.
- A lifted controller must be **block-causal**: the control applied at a fast instant can depend only on measurements available by then.
- Rate transitions (decimation, upsampling, hold) are part of the loop. They add delay, can alias, and need anti-alias filtering and deterministic buffering.
- Schedulability, phase offsets, jitter, and data consistency across rates are design variables, not implementation afterthoughts.

### Rates in Typical CPS Hierarchies

The following ranges are indicative and vary by application, hardware, and vendor [Inference].

| Layer or loop | Typical period | Role |
| --- | --- | --- |
| Power-stage current loop | 50–200 µs | Torque or phase-current regulation |
| Velocity loop | 0.5–2 ms | Speed regulation, disturbance rejection |
| Position / trajectory loop | 1–10 ms | Motion tracking |
| Inertial navigation (IMU propagation) | 1–5 ms | State prediction |
| Camera or lidar update | 20–100 ms | Position or pose correction |
| GNSS update | 100 ms–1 s | Absolute position correction |
| PLC process regulation (flow, pressure) | 10–100 ms | Process loops |
| Temperature, level, composition loops | 0.1–60 s | Slow process loops |
| Edge supervisory optimization (MPC, scheduling) | 1 s–minutes | Setpoint generation |
| Cloud analytics, digital-twin synchronization | seconds–hours | Monitoring, model updating |

### Taxonomy of Multirate Structures

Terminology varies across the literature. The following convention is used here.

| Structure | Input (actuation) | Output (sensing) | Typical case | Main benefit |
| --- | --- | --- | --- | --- |
| Multirate input (fast actuation, slow sensing) | Updated every $T$ | Measured every $NT$ | Vision-guided positioning, slow analyzers | Restores controllability; more freedom per frame |
| Multirate output (fast sensing, slow actuation) | Updated every $NT$ | Measured every $T$ | Slow actuator or network update with fast sensor | Restores observability; output-feedback from stacked samples |
| Cascade multirate | Inner loop fast, outer loop slow | Each loop senses at its own rate | Current/speed/position | Compute savings, time-scale separation |
| Multirate estimation | Model propagated at fast rate | Several sensors at several rates | IMU + GNSS + camera fusion | Fuses all information at the rate of the fastest consumer |
| Non-integer ratio | Periods not integer multiples |  | 1 kHz vs 400 Hz | Requires hyperperiod analysis |
| Asynchronous / event-driven | No fixed period |  | Event-triggered sampling | Outside the periodic framework |

For a **dual-rate** system, define the **base period** $T$ and the integer **rate ratio** $N$, so the slow period is $NT$ and the frame period is $T_f=NT$.

### Rate Transitions

A rate transition moves a signal from one sampling period to another. Two refreshers underpin everything that follows. A **zero-order hold (ZOH)** keeps a value constant until the next update. **Aliasing** is the folding of frequencies above half the sampling frequency into the baseband.

#### Fast to Slow: Decimation

A **decimator** (downsampler) keeps every $N$-th sample:

$$y_s[k]=y_f[kN]$$

Its spectrum is the sum of $N$ shifted and stretched copies of the input spectrum:

$$Y_s\!\left(e^{j\omega}\right)=\frac{1}{N}\sum_{m=0}^{N-1}Y_f\!\left(e^{j(\omega-2\pi m)/N}\right)$$

Frequency content of the fast signal above $\pi/N$ (in fast-rate normalized frequency) folds onto the baseband. An **anti-alias (decimation) filter** with cutoff near $\pi/N$ must precede the downsampler.

The simplest decimation filter is the **block average** (integrate-and-dump):

$$y_s[k]=\frac{1}{N}\sum_{i=0}^{N-1}y_f[kN-i]$$

Its frequency response magnitude is $\left|\dfrac{\sin(\omega N/2)}{N\sin(\omega/2)}\right|$, which has nulls at the slow-rate harmonics $\omega=2\pi m/N$, and its group delay is $(N-1)/2$ fast samples. Higher-order filters (cascaded integrator-comb filters, Butterworth, FIR) give sharper roll-off at the cost of more delay. That delay belongs in the slow loop's phase budget.

#### Slow to Fast: Upsampling and Hold

An **upsampler** inserts $N-1$ zeros between slow samples, so $Y(z)=X(z^N)$ and spectral images appear at multiples of $2\pi/N$. An interpolation filter removes the images. The simplest interpolator is the ZOH, which repeats each value $N$ times:

$$H_{ZOH,N}(z)=\frac{1-z^{-N}}{1-z^{-1}}=1+z^{-1}+\dots+z^{-(N-1)}$$

On average a ZOH adds a delay of $(N-1)/2$ fast samples. Alternatives are the first-order (linear) hold, which needs one future slow sample and therefore adds delay, and **model-based prediction**, which propagates a plant model between slow samples (used in estimators).

#### Non-Integer Ratios

For a rational ratio $L/M$, upsample by $L$, low-pass filter at $\min(\pi/L,\ \pi/M)$, and downsample by $M$. When two loops run at 1 kHz and 400 Hz (periods 1 ms and 2.5 ms), the hyperperiod is 5 ms, containing 5 fast and 2 slow executions. The pattern of which fast tick coincides with a slow tick is not uniform, so every analysis must cover the whole hyperperiod.

#### Deterministic Data Transfer

Between tasks of different rates, data must be transferred consistently:

| Transition | Common mechanism | Delay consequence |
| --- | --- | --- |
| Slow output to fast input | Hold register, updated atomically | Zero delay if the slow result is ready before the next fast tick; otherwise up to one slow period |
| Fast output to slow input | Sample the latest value, or average/filter over the slow interval | Filter group delay |
| Between different priorities or cores | Double buffering with atomic swap | Fixed, known latency |

Model-based design tools provide rate-transition blocks that insert such holds or buffers. Whether a delay is inserted depends on the tool and its settings, so the actual transfer latency should be confirmed in the generated code.

### Lifting

**Lifting** (also called block or frame conversion) stacks the signals inside one frame so that a periodic system becomes LTI at the frame rate.

#### Lifted Model of the Fast-Rate Plant

Consider the plant sampled at the base period $T$ with a ZOH:

$$x_{i+1}=\Phi x_i+\Gamma u_i,\qquad y_i=Cx_i$$

with $\Phi=e^{AT}$ and $\Gamma=\int_0^{T}e^{As}\,ds\,B$. Over frame $k$ (base samples $kN,\dots,kN+N-1$), define:

$$X_k=x_{kN},\qquad U_k=\begin{bmatrix}u_{kN}\\ \vdots\\ u_{kN+N-1}\end{bmatrix},\qquad Y_k=\begin{bmatrix}y_{kN}\\ \vdots\\ y_{kN+N-1}\end{bmatrix}$$

Iterating the fast-rate model $N$ times gives the lifted system:

$$X_{k+1}=\Phi^{N}X_k+\Gamma_N U_k,\qquad \Gamma_N=\begin{bmatrix}\Phi^{N-1}\Gamma&\cdots&\Phi\Gamma&\Gamma\end{bmatrix}$$



$$Y_k=\mathcal O_N X_k+\mathcal T_N U_k,\qquad \mathcal O_N=\begin{bmatrix}C\\ C\Phi\\ \vdots\\ C\Phi^{N-1}\end{bmatrix}$$

where $\mathcal T_N$ is block lower-triangular with zero diagonal blocks and entries $C\Phi^{i-j-1}\Gamma$ for $i>j$.

#### Properties of the Lifted System

- **Stability:** the periodic closed loop is stable if and only if all eigenvalues of the lifted closed-loop matrix (equivalently, the Floquet multipliers of the periodic loop) lie inside the unit circle.
- **Reachability:** the states reachable after one frame are those reachable in $N$ fast steps. The lifted pair is controllable if and only if the fast-rate pair $(\Phi,\Gamma)$ is controllable. The state can be driven to any target in one frame if $N$ is at least the controllability index (equal to $n$ for a single-input plant).
- **Observability:** the stacked outputs determine the initial state of the frame if $N$ is at least the observability index.
- **Norm preservation:** lifting is a norm-preserving isomorphism of signals, so $\ell_2$ and $\mathcal H_\infty$-type performance measures carry over to the lifted domain.
- **Slow-rate ZOH is a special case:** a slow-rate input held over the frame corresponds to $U_k=\mathbf 1_N\otimes u_k$, which restricts the lifted input to an $m$-dimensional subspace of the available $Nm$ dimensions.

#### Causality Constraint

A lifted controller maps $Y$ to $U$ through a matrix (or dynamic system). For a physically realizable controller, the lifted feedthrough must be **block lower-triangular**: the control applied at fast instant $i$ may depend on measurements taken at or before instant $i$ (minus any computation delay). A lifted design that ignores this constraint yields a gain that cannot be implemented. In particular, the control at the start of a frame cannot use outputs measured later in that same frame, so a controller using stacked fast outputs has at least a one-frame delay for the stacked data.

### Worked Example: Dual-Rate Control Rescues a Pathological Sampling Rate

**Setup.** A harmonic oscillator $\ddot p=-\omega^2p+u$ (state $x=[p\ \ v]^\top$, measured position) is sampled with a ZOH at period $h$. The sampled model is:

$$\Phi=\begin{bmatrix}\cos\omega h&\dfrac{\sin\omega h}{\omega}\\-\omega\sin\omega h&\cos\omega h\end{bmatrix},\qquad \Gamma=\begin{bmatrix}\dfrac{1-\cos\omega h}{\omega^2}\\ \dfrac{\sin\omega h}{\omega}\end{bmatrix}$$

Controllability of a ZOH-sampled system fails when the sampling frequency is such that two eigenvalues whose real parts are equal and whose imaginary parts differ by a multiple of $2\pi/h$ coincide after discretization (the Kalman–Ho–Narendra condition). For this oscillator the eigenvalues are $\pm j\omega$, and the condition is violated at $\omega h=m\pi$.

**Slow rate.** Take $h=\pi/\omega$. Then $\Phi=-I$ and $\Gamma=[2/\omega^2\ \ 0]^\top$. The controllability matrix $[\Gamma\ \ \Phi\Gamma]=[\Gamma\ \ -\Gamma]$ has rank 1. No slow-rate feedback can influence the velocity channel, and the output is also unobservable in the velocity because $C\Phi=-C$.

**Dual-rate.** Use a fast base period $T=\pi/(2\omega)$ and $N=2$, so the slow period is $2T=\pi/\omega$. Now:

$$\Phi_T=\begin{bmatrix}0&1/\omega\\-\omega&0\end{bmatrix},\quad \Gamma_T=\begin{bmatrix}1/\omega^2\\1/\omega\end{bmatrix},\quad \Phi_T^2=-I$$



$$\Gamma_2=\begin{bmatrix}\Phi_T\Gamma_T&\Gamma_T\end{bmatrix}=\begin{bmatrix}1/\omega^2&1/\omega^2\\-1/\omega&1/\omega\end{bmatrix},\qquad \det\Gamma_2=\frac{2}{\omega^3}\ne0$$

The lifted input matrix has full rank, so any state can be reached in one frame. Holding $u$ constant over the frame gives $\Gamma_2[1\ \ 1]^\top=[2/\omega^2\ \ 0]^\top$, which reproduces the rank-deficient slow-rate model. Giving up the hold constraint is what restores controllability. The one-frame deadbeat sequence (control that reaches the origin in a finite number of steps) follows from $\Phi_T^2X+\Gamma_2U=0$:

$$U=-\Gamma_2^{-1}\Phi_T^2X=\Gamma_2^{-1}X=\begin{bmatrix}\omega^2/2&-\omega/2\\ \omega^2/2&\omega/2\end{bmatrix}\begin{bmatrix}p\\v\end{bmatrix}$$

For $\omega=1$ and $x_0=[1\ \ 0]^\top$, this gives $u_0=u_1=0.5$. Stepping the fast model: $x_1=[0.5\ \ -0.5]^\top$ and $x_2=[0\ \ 0]^\top$.

```python
import numpy as np

w = 1.0                      # oscillator frequency (rad/s)
T = np.pi / (2 * w)          # fast period; slow period 2T = pi/w is pathological
c, s = np.cos(w * T), np.sin(w * T)
Phi = np.array([[c, s / w], [-w * s, c]])
Gam = np.array([(1 - c) / w**2, s / w])

z = lambda v: round(float(v), 6) + 0.0     # clear round-off residue and negative zero

Ps = Phi @ Phi                              # frame-to-frame state matrix (= -I)

# Slow-rate ZOH: input held for 2T
Gs = Phi @ Gam + Gam
print("rank, slow ZOH :", np.linalg.matrix_rank(np.column_stack([Gs, Ps @ Gs]), tol=1e-9))

# Lifted fast-input model: X+ = Ps X + GN U with U = [u0; u1]
GN = np.column_stack([Phi @ Gam, Gam])
print("rank, lifted   :", np.linalg.matrix_rank(np.column_stack([GN, Ps @ GN]), tol=1e-9))

x = np.array([1.0, 0.0])
U = -np.linalg.solve(GN, Ps @ x)            # one-frame deadbeat
print(f"U = [{z(U[0]):.3f}, {z(U[1]):.3f}]")
for k in range(2):
    print(f"k={k}  p={z(x[0]):.3f}  v={z(x[1]):.3f}  u={z(U[k]):.3f}")
    x = Phi @ x + Gam * U[k]
print(f"k=2  p={z(x[0]):.3f}  v={z(x[1]):.3f}")
```

**Output**

```plaintext
rank, slow ZOH : 1
rank, lifted   : 2
U = [0.500, 0.500]
k=0  p=1.000  v=0.000  u=0.500
k=1  p=0.500  v=-0.500  u=0.500
k=2  p=0.000  v=0.000
```

In this example the control within the frame is computed open-loop from the state measured at the frame start. In practice, a model-based estimator supplies the state between slow measurements, and feedback corrects at each slow update.

### Fast Sensing, Slow Actuation

When the sensor runs at $T$ but the actuator updates at $NT$ (for example, a slow network link or a slow valve), the stacked fast outputs of the previous frame carry extra information. Under slow-rate holding, the lifted output map is $Y_k=\mathcal O_NX_k+\mathcal T_N(\mathbf 1_N\otimes I)u_k$.

- If $N$ is at least the observability index, $\mathcal O_N$ has full column rank, so $X_k$ can be reconstructed from the stacked outputs and the known inputs of that frame.
- **Fast output sampling (FOS)** feedback uses a gain on the stacked fast outputs (and past inputs) of earlier frames, so that the slow-rate loop achieves the closed-loop pole locations of a full state-feedback design without an explicit dynamic observer. The control for frame $k$ uses data up to frame $k-1$, so one frame of delay is inherent.
- Periodic output feedback is a related idea in which the gain varies with the position inside the frame.

Both approaches are sensitive to measurement noise because they invert $\mathcal O_N$. The conditioning of $\mathcal O_N$ worsens when the dynamics are slow relative to $T$ (all rows become nearly parallel), so a dynamic observer is usually better conditioned.

### Cascade Multirate Control

In a cascade, an inner loop regulates a fast variable and its setpoint is the output of a slower outer loop. Each loop runs at its own rate.

```mermaid
flowchart LR
    PR["Position loop: period 5 ms"] -->|"speed reference, held"| SR["Speed loop: period 1 ms"]
    SR -->|"current reference, held"| CR["Current loop: period 100 us"]
    CR --> PWM["PWM stage and power converter"]
    PWM --> M["Motor and load"]
    M -->|"phase current, fast sampled"| CR
    M -->|"speed, filtered and decimated"| SR
    M -->|"position, decimated"| PR
```

#### Rate Selection Rules

The following guidelines are rules of thumb, not guarantees.

- Inner-loop closed-loop bandwidth should be roughly 5–10 times the outer-loop bandwidth, so the outer loop sees the inner loop as nearly instantaneous.
- Each loop's period should satisfy the usual phase budget for its own crossover frequency $\omega_c$. The ZOH contributes about $\omega_cT/2$ radians of phase lag at crossover, and keeping $\omega_cT$ in roughly the 0.1–0.35 range keeps that loss to a few degrees.
- Choose integer ratios $N$ between adjacent loops, with timers derived from a common base clock, so loops stay phase-locked and no beat patterns appear.

**Example**

Illustrative numbers for a servo drive:

| Loop | Period $T_i$ | Crossover $\omega_c$ | $\omega_cT_i$ | ZOH phase loss $\approx\omega_cT_i/2$ |
| --- | --- | --- | --- | --- |
| Current | 100 µs | 3000 rad/s | 0.30 | 0.15 rad ($\approx8.6^\circ$) |
| Speed | 1 ms | 300 rad/s | 0.30 | 0.15 rad ($\approx8.6^\circ$) |
| Position | 5 ms | 30 rad/s | 0.15 | 0.075 rad ($\approx4.3^\circ$) |

The ratios are $N=10$ (current to speed) and $N=5$ (speed to position), and the bandwidth separation is 10 at each stage. If computation adds one sample of delay in the current loop, a further 0.30 rad ($\approx17^\circ$) is lost at crossover in that loop, which must be budgeted separately.

#### What the Outer Loop Actually Sees

The outer loop's plant is the inner closed loop plus the rate transitions. Three effects need to be modeled when the separation is not extreme:

1. **Hold and decimation delay.** The slow loop's reference reaches the fast loop as a held value, and the fast loop's measurement reaches the slow loop through a decimation filter. Together they add roughly $NT/2$ plus the filter delay.
2. **Inner-loop dynamics.** The inner closed-loop transfer function has its own phase lag near the outer crossover.
3. **Update-phase interaction.** The outer command is applied at a fast tick determined by the phase offset, so its latency inside the frame is fixed but must be known.

Final verification uses a periodic simulation or the lifted/monodromy check described in the stability section, not just the approximation that the inner loop equals unity.

#### Anti-Windup Across Rates

When the inner loop saturates (current limit), the outer integrator keeps accumulating unless it is told. The fast loop should export a **saturation indicator or the applied (clamped) command** to the slow loop through the rate-transition buffer, so the outer anti-windup uses the actual limited signal. Back-calculation or conditional integration in the outer loop then works on the slow-rate copy of that information.

### Multirate Estimation and Sensor Fusion

Many CPS use a model propagated at the fast rate and corrected whenever a (slower) measurement arrives. The fast-rate model is LTI, and only the measurement pattern is periodic.

**Kalman filter refresher.** A Kalman filter alternates a *time update* (predict the state and its covariance) and a *measurement update* (correct them with a measurement of known noise covariance).

Time update at every base tick:

$$\hat x^-_{i+1}=\Phi\hat x_i+\Gamma u_i,\qquad P^-_{i+1}=\Phi P_i\Phi^\top+Q$$

Measurement update at ticks where sensor $s$ delivers data:

$$K=P^-H_s^\top\left(H_sP^-H_s^\top+R_s\right)^{-1},\quad \hat x=\hat x^-+K\left(y_s-H_s\hat x^-\right),\quad P=(I-KH_s)P^-$$

At ticks without new data, $\hat x=\hat x^-$ and $P=P^-$. The covariance therefore **grows between measurements and drops at updates**, and its steady state is periodic with the frame period. Sensors with different rates simply use different $(H_s,R_s)$ at their own ticks. When several sensors arrive at the same tick, they can be processed sequentially (if their noises are independent) or stacked into one update.

```mermaid
flowchart TD
    A["Every base tick: time update with the applied input"] --> B{"New measurement available?"}
    B -->|"No"| C["Keep predicted estimate, covariance grows by Q"]
    B -->|"Yes, negligible latency"| D["Measurement update with sensor-specific H and R"]
    B -->|"Yes, with latency"| E["Rewind to measurement timestamp, apply update, replay stored inputs"]
    C --> A
    D --> A
    E --> A
```

#### Worked Example: Periodic Covariance of a Dual-Rate Filter

A scalar random walk $x_{i+1}=x_i+w_i$ has process-noise variance $Q=0.01$ per base step. It is measured directly every $N=5$ steps with measurement-noise variance $R=0.04$.

Let $P^-$ be the prior variance immediately before a measurement update. The update gives $P^+=P^-R/(P^-+R)$, and then $N$ prediction steps give $P^-_{next}=P^++NQ$. The periodic steady state solves $P^-=P^-R/(P^-+R)+q$ with $q=NQ=0.05$, which simplifies to:

$$\left(P^-\right)^2-qP^--qR=0\ \Rightarrow\ P^-=\frac{q+\sqrt{q^2+4qR}}{2}=\frac{0.05+\sqrt{0.0105}}{2}\approx0.0762$$

and $P^+\approx0.0262$. Between updates, the variance grows linearly by $Q$ per step.

```python
Q, R, N = 0.01, 0.04, 5
Pm = 1.0                                    # prior variance just before a measurement
for _ in range(200):                        # iterate the periodic Riccati recursion
    Pp = Pm * R / (Pm + R)                  # measurement update
    Pm = Pp + N * Q                         # N prediction steps until the next measurement
Pp = Pm * R / (Pm + R)
print("j :" + "".join(f"{j:8d}" for j in range(N + 1)))
print("P :" + "".join(f"{Pp + j * Q:8.4f}" for j in range(N + 1)))
```

**Output**

```plaintext
j :       0       1       2       3       4       5
P :  0.0262  0.0362  0.0462  0.0562  0.0662  0.0762
```

The estimate is most uncertain just before each measurement and best just after it. A downstream controller that is sensitive to estimate quality should account for this periodic pattern (for example by scheduling its most demanding actions right after updates) [Inference: benefit depends on the application].

#### Delayed and Out-of-Sequence Measurements

Slow sensors such as cameras often deliver data with latency: a measurement stamped at time $t_m$ arrives at $t_a>t_m$. Common approaches:

- **Rewind and replay:** keep a buffer of states, covariances, and inputs covering the worst-case latency, apply the update at the stamped tick, and recompute forward. The buffer length is at least $\lceil\tau_{max}/T\rceil$ ticks.
- **State augmentation (stochastic cloning):** store a copy of the state at the measurement time inside the filter and update it with the delayed measurement. This is exact for linear models but enlarges the state.
- **Ignore the delay:** acceptable only when the latency is much smaller than the dominant time constants.

Time stamping must come from a common clock. Unsynchronized clocks across sensors and controllers turn latency into unmodeled jitter.

### Periodic and Optimal Multirate Control

Once the problem is expressed as a periodic system $x_{i+1}=\Phi_ix_i+\Gamma_iu_i$ with $\Phi_{i+N}=\Phi_i$, standard optimal design extends to the periodic case.

**Periodic LQR.** For cost $\sum_i x_i^\top Qx_i+u_i^\top Ru_i$, the backward Riccati recursion runs around the frame until it converges to a periodic solution:

$$P_i=Q+\Phi_i^\top P_{i+1}\Phi_i-\Phi_i^\top P_{i+1}\Gamma_i\left(R+\Gamma_i^\top P_{i+1}\Gamma_i\right)^{-1}\Gamma_i^\top P_{i+1}\Phi_i$$



$$K_i=\left(R+\Gamma_i^\top P_{i+1}\Gamma_i\right)^{-1}\Gamma_i^\top P_{i+1}\Phi_i,\qquad u_i=-K_ix_i,\qquad P_{i+N}=P_i$$

When the plant is LTI at the base rate, the matrices are constant and the periodicity arises from the information pattern: which states are measured when. The practical structure is then a **periodic estimator** (as above) feeding a state-feedback gain, and the separation of estimator and controller design holds for periodic gains in the lifted sense.

**Move blocking in MPC.** In model predictive control (MPC), the optimizer chooses a sequence of future inputs by solving a finite-horizon problem each step. A multirate version uses a **non-uniform input grid**: control moves at the base period $T$ over the first few steps, then longer intervals later in the horizon (for example $4\times T$, then $4\times2T$). This lengthens the horizon while keeping the number of decision variables small, which reduces computation. Fast constraints (actuator limits) can still be enforced at the base rate over the early part of the horizon.

**Generalized holds and zeros.** Sampling a continuous plant can introduce *sampling zeros*, some of which are unstable for fast sampling of plants with relative degree three or higher. Multirate input (and, in continuous time, generalized hold functions) gives extra freedom that can in principle assign the zeros of the sampled model [Inference: the practical benefit depends on model accuracy and noise].

### Stability and Frequency-Domain Analysis

#### Monodromy and Floquet Multipliers

For a periodic closed loop $x_{i+1}=A_{cl,i}x_i$ with period $N$, the **monodromy matrix** is the product over one frame:

$$M=A_{cl,N-1}A_{cl,N-2}\cdots A_{cl,1}A_{cl,0}$$

The loop is asymptotically stable if and only if $\rho(M)<1$, where $\rho$ is the spectral radius. The eigenvalues of $M$ are the Floquet multipliers and equal the closed-loop eigenvalues of the lifted system. Individual factors $A_{cl,i}$ may have eigenvalues outside the unit circle even when $M$ is stable, and the converse holds as well, so checking each phase separately is not sufficient.

#### Frequency Response of Multirate Systems

A multirate system does not have a single transfer function. A sinusoidal input at frequency $\omega$ produces an output containing $\omega$ and its **alias components** at $\omega+2\pi m/(NT)$. Analysis tools are:

- the **lifted transfer function** evaluated on the unit circle at the frame rate, whose singular values bound the gain over all alias components,
- the **harmonic transfer function** of linear periodically time-varying systems,
- generalized Nyquist criteria for multirate sampled-data systems, developed in classical work on multirate feedback (for example the switch-decomposition approach of Kranc and later state-space formulations).

When the rate ratio is large and filters are good, the alias components are small and a single-rate approximation at each loop's own rate is accurate. The approximation degrades as the ratio shrinks toward 2–3 or when the plant has resonances near the slow Nyquist frequency.

#### Time-Scale Separation

The singular-perturbation view treats the fast loop as reaching its quasi-steady state instantly relative to the slow loop. It gives design rules (the bandwidth separation above) but no guarantee at finite ratio. Final proof of stability for a finite ratio comes from the monodromy check or lifted analysis with the actual rate transitions and delays.

### Scheduling, Timing, and Phase

#### Execution Pattern

Loops of different periods are scheduled on a shared processor from a common timer. Phase offsets stagger the slow loops so that they do not all execute on the same fast tick.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 270" width="720" height="270" font-family="sans-serif" font-size="12">
<title>Multirate Execution Pattern with Phase Offset (svg_diagram)</title>
<text x="360" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Multirate Execution Pattern with Phase Offset (svg_diagram)</text>
<line x1="100" y1="30" x2="100" y2="215" stroke="gray" stroke-dasharray="3,4" />
<line x1="170" y1="30" x2="170" y2="215" stroke="gray" stroke-dasharray="3,4" />
<line x1="240" y1="30" x2="240" y2="215" stroke="gray" stroke-dasharray="3,4" />
<line x1="310" y1="30" x2="310" y2="215" stroke="gray" stroke-dasharray="3,4" />
<line x1="380" y1="30" x2="380" y2="215" stroke="gray" stroke-dasharray="3,4" />
<line x1="450" y1="30" x2="450" y2="215" stroke="gray" stroke-dasharray="3,4" />
<line x1="520" y1="30" x2="520" y2="215" stroke="gray" stroke-dasharray="3,4" />
<line x1="590" y1="30" x2="590" y2="215" stroke="gray" stroke-dasharray="3,4" />
<line x1="660" y1="30" x2="660" y2="215" stroke="gray" stroke-dasharray="3,4" />
<text x="100" y="42" fill="currentColor">Fast loop, period T</text>
<rect x="100" y="48" width="28" height="22" fill="#3b82f6" fill-opacity="0.4" stroke="#3b82f6" />
<rect x="170" y="48" width="28" height="22" fill="#3b82f6" fill-opacity="0.4" stroke="#3b82f6" />
<rect x="240" y="48" width="28" height="22" fill="#3b82f6" fill-opacity="0.4" stroke="#3b82f6" />
<rect x="310" y="48" width="28" height="22" fill="#3b82f6" fill-opacity="0.4" stroke="#3b82f6" />
<rect x="380" y="48" width="28" height="22" fill="#3b82f6" fill-opacity="0.4" stroke="#3b82f6" />
<rect x="450" y="48" width="28" height="22" fill="#3b82f6" fill-opacity="0.4" stroke="#3b82f6" />
<rect x="520" y="48" width="28" height="22" fill="#3b82f6" fill-opacity="0.4" stroke="#3b82f6" />
<rect x="590" y="48" width="28" height="22" fill="#3b82f6" fill-opacity="0.4" stroke="#3b82f6" />
<rect x="660" y="48" width="28" height="22" fill="#3b82f6" fill-opacity="0.4" stroke="#3b82f6" />
<text x="100" y="102" fill="currentColor">Mid loop, period 4T, phase 0</text>
<rect x="100" y="108" width="28" height="22" fill="#2e8b57" fill-opacity="0.4" stroke="#2e8b57" />
<rect x="380" y="108" width="28" height="22" fill="#2e8b57" fill-opacity="0.4" stroke="#2e8b57" />
<rect x="660" y="108" width="28" height="22" fill="#2e8b57" fill-opacity="0.4" stroke="#2e8b57" />
<text x="100" y="162" fill="currentColor">Slow loop, period 8T, phase 2T</text>
<rect x="240" y="168" width="28" height="22" fill="#d9534f" fill-opacity="0.4" stroke="#d9534f" />
<line x1="100" y1="215" x2="700" y2="215" stroke="currentColor" stroke-width="2" />
<text x="100" y="232" text-anchor="middle" fill="currentColor">0</text>
<text x="170" y="232" text-anchor="middle" fill="currentColor">1</text>
<text x="240" y="232" text-anchor="middle" fill="currentColor">2</text>
<text x="310" y="232" text-anchor="middle" fill="currentColor">3</text>
<text x="380" y="232" text-anchor="middle" fill="currentColor">4</text>
<text x="450" y="232" text-anchor="middle" fill="currentColor">5</text>
<text x="520" y="232" text-anchor="middle" fill="currentColor">6</text>
<text x="590" y="232" text-anchor="middle" fill="currentColor">7</text>
<text x="660" y="232" text-anchor="middle" fill="currentColor">8</text>
<text x="360" y="254" text-anchor="middle" fill="currentColor">Base tick index. Boxes show execution time; the phase offset keeps the slow loop off the mid-loop ticks.</text>
</svg>

#### Utilization and Schedulability

For periodic tasks with execution times $C_i$ and periods $T_i$, processor utilization is $U=\sum_i C_i/T_i$. Under **rate-monotonic scheduling** (shorter period gets higher priority) with implicit deadlines, the classical Liu–Layland sufficient bound for $n$ tasks is:

$$U\le n\left(2^{1/n}-1\right)$$

which is $0.828$ for $n=2$, $0.780$ for $n=3$, and approaches $\ln2\approx0.693$ as $n$ grows. Exceeding the bound does not prove failure, since exact response-time analysis may still show schedulability.

**Example**

Three loops: current (10 kHz, worst-case execution 20 µs), speed (1 kHz, 40 µs), and position (200 Hz, 60 µs):

$$U=\frac{20}{100}+\frac{40}{1000}+\frac{60}{5000}=0.200+0.040+0.012=0.252$$

This is well below the three-task bound of $0.780$, so the set is schedulable with margin under rate-monotonic priorities (ignoring interrupt overhead, blocking, and bus contention, which must be added in a real analysis).

#### Jitter and Latency Control

- Preemption by the fast loop delays the slow loop's completion by a variable amount. Applying the slow output at a **fixed point** (for example the next fast tick or next slow tick) turns variable latency into a constant, known delay.
- Interleave the heavy slow computations across several fast ticks (**task slicing**) when a single slow execution would otherwise consume a large fraction of a fast period. The result becomes available after the last slice, which adds a constant delay to the slow loop that must be modeled.
- Trigger ADC conversion and PWM updates from the same hardware timer that defines the base tick, to minimize sampling jitter at the fast rate.
- On distributed systems, time-aware networking with synchronized clocks (for example IEEE 802.1AS / IEEE 1588 with scheduled traffic) keeps phase relationships among nodes fixed.

### Implementation

#### Rate-Divided Cascade in C

The following sketch runs three loops from one base timer. It uses hold registers for slow-to-fast transfer, applies the current-loop output on the next tick for a constant latency, and staggers the position loop by a phase offset. Execution times, interrupt latency, and floating-point behavior depend on the target MCU and toolchain.

```c
#include <stdint.h>

#define N_SPD   10u   /* speed loop   : every 10th base tick (1 ms at a 100 us base) */
#define N_POS   50u   /* position loop: every 50th base tick (5 ms)                  */

/* Counters hold the phase. cnt_spd fires on calls 10, 20, 30, ...
   cnt_pos starts at 5 and fires on calls 45, 95, 145, ... (5 mod 10),
   so the position loop never lands on a speed-loop tick.
   Counters are used instead of one free-running tick count, because a
   32-bit tick counter wraps at 2^32, which is not a multiple of 50, and
   the loop phases would jump at the wrap. */
static uint16_t cnt_spd = 0u;
static uint16_t cnt_pos = 5u;

static float spd_ref = 0.0f;    /* hold register: position loop -> speed loop */
static float iq_ref  = 0.0f;    /* hold register: speed loop    -> current loop */
static float u_next  = 0.0f;    /* current-loop output, applied on the next tick */

extern float pos_ref;
extern float read_position(void);     /* already decimated and filtered */
extern float read_speed(void);        /* already decimated and filtered */
extern float read_current(void);      /* sampled at the base rate        */
extern float pos_ctrl(float r, float y);
extern float spd_ctrl(float r, float y);
extern float cur_ctrl(float r, float y);
extern void  pwm_apply(float u);

void base_tick_isr(void)              /* hardware timer, period T_base */
{
    /* 1. Apply the output computed on the previous tick: constant one-tick latency */
    pwm_apply(u_next);

    /* 2. Slow loops first, so the fast loop sees the newest reference */
    if (++cnt_pos == N_POS) {
        cnt_pos = 0u;
        spd_ref = pos_ctrl(pos_ref, read_position());
    }
    if (++cnt_spd == N_SPD) {
        cnt_spd = 0u;
        iq_ref = spd_ctrl(spd_ref, read_speed());
    }

    /* 3. Fastest loop every tick */
    u_next = cur_ctrl(iq_ref, read_current());
}
```

**Notes**

- If a slow loop is too expensive for the ISR, run it as a lower-priority task and transfer its result through a **double buffer** with an atomic index swap. Read the buffer at the start of the fast tick, never mid-update.
- The speed and position inputs should come from a decimation filter that runs over the fast samples, not from a raw sample that can alias.
- Export the fast loop's saturation status to `spd_ctrl` and `pos_ctrl` so their integrators can stop accumulating while the clamp is active.
- Include the one-tick output latency and the decimation filter delay in the models used to tune the slower loops.

### Industry 4.0 and CPS Considerations

- **Automation hierarchy.** Real-time control stays in controllers and drives with deterministic fieldbus or Time-Sensitive Networking (TSN) transport. Edge nodes run medium-rate supervisory and optimization layers. Cloud services work on much slower timescales. Each boundary is a rate transition with its own delay and loss characteristics.
- **Publish rates versus control rates.** Industrial data models and publish/subscribe middleware (for example OPC UA PubSub) deliver data at configured intervals that are generally unrelated to the control period of the consumer. A consumer should treat such data as a slow, delayed, possibly irregular measurement and fuse it with the estimator pattern above rather than hold it blindly.
- **Digital twins.** A twin is a slow-rate (or event-driven) copy of the physical system. Its synchronization rate, latency, and the model fidelity at that rate determine whether it can be used for closed-loop correction or only for monitoring.
- **Event-triggered and self-triggered sampling** replace the fixed period with a state-dependent trigger to save bandwidth. They are an aperiodic alternative to multirate sampling, with a more complex stability analysis.
- **Safety and criticality.** Safety-relevant fast loops are kept local, with deterministic scheduling. Slower, less critical layers can tolerate jitter and occasional loss. Mixed-criticality scheduling must prevent a slow low-criticality task from delaying a fast high-criticality one.
- **Clock synchronization.** Phase relationships between nodes at different rates require synchronized clocks. Clock drift appears as slowly varying phase error and eventually as missed or duplicated samples at the rate transitions.

### Design Procedure

```mermaid
flowchart TD
    A["List signals, sensors, actuators, and their natural rates"] --> B["Set performance targets and bandwidth per loop"]
    B --> C["Choose base period T from the fastest loop and phase budget"]
    C --> D["Choose integer ratios N for slower loops: bandwidth separation 5 to 10 times"]
    D --> E["Design rate transitions: anti-alias filters, holds, buffers"]
    E --> F["Build periodic or lifted model including all delays"]
    F --> G["Design: cascade loops, periodic gains, or estimator plus state feedback"]
    G --> H{"Monodromy spectral radius below 1 with margin?"}
    H -->|"No"| I["Adjust ratios, bandwidths, filter delay, or add fast actuation or sensing"]
    I --> D
    H -->|"Yes"| J["Check schedulability, utilization, and worst-case execution times"]
    J --> K{"Timing feasible?"}
    K -->|"No"| L["Slow non-critical loops, add phase offsets, slice computation"]
    L --> D
    K -->|"Yes"| M["Simulate with rate transitions, saturation, and noise"]
    M --> N["HIL tests: measure latency and jitter per rate"]
    N --> O["Freeze rates and phases; document margins"]
```

**Step-by-step summary**

1. Inventory every signal with its natural bandwidth, noise, and latency, and decide which loops need which rate.
2. Select the base period from the fastest loop's phase budget and the converter/actuator capabilities.
3. Choose integer ratios, bandwidth separations, and the phase offsets of the slow loops.
4. Design the rate transitions with anti-alias filters and deterministic buffers, and record their delays.
5. Build the lifted or periodic model that includes rate transitions, filters, and computation delays.
6. Design each loop (cascade tuning, periodic gains, or estimator plus state feedback), enforcing block causality for lifted designs.
7. Verify stability with the monodromy matrix, then verify timing with a utilization and response-time analysis.
8. Validate by simulation and hardware-in-the-loop (HIL), measuring actual latency and jitter at each rate.

### Verification and Validation

1. **Monodromy check.** Compute $\rho(M)$ for the full closed loop (including rate-transition filters and delays) and sweep plant parameters and delays.
2. **Lifted analysis.** Inspect the singular values of the lifted closed-loop transfer function to see alias amplification.
3. **Rate-transition tests.** Inject sinusoids near the slow Nyquist frequency to confirm anti-alias filtering and check for spurious low-frequency content.
4. **Fault scenarios.** Test missed slow samples, delayed or out-of-order measurements, and saturation of the inner loop.
5. **Timing measurement.** Measure worst-case execution time per loop, end-to-end latency per rate transition, and jitter of the sample instants on target hardware.
6. **Phase and drift.** For distributed systems, test clock offsets and drift between nodes.
7. **Regression vectors.** Keep golden input/output sequences covering at least one full hyperperiod.

**Metrics to track**

- Spectral radius of the monodromy matrix across the uncertainty set
- Phase margin of each loop, including hold and filter delay
- Estimation error and covariance peaks just before measurement updates
- Processor utilization and worst-case response time per task
- End-to-end latency and jitter at each rate boundary

### Common Pitfalls

- Analyzing the multirate system with a single-rate transfer function and missing alias components and frame-dependent behavior.
- Using a non-integer or drifting rate ratio between loops that are supposed to be phase-locked.
- Decimating without an anti-alias filter, or including the filter but omitting its delay from the slow loop's phase budget.
- Designing a lifted controller without enforcing block causality, so the gain cannot be implemented.
- Running slow and fast loops on the same tick without phase offsets, producing periodic CPU load spikes and jitter in the fast loop.
- Applying slow outputs "as soon as computed," which converts computation-time variation into delay variation.
- Using a free-running tick counter with modulo logic whose period is not a multiple of the loop ratios, so phases shift when the counter wraps.
- Letting the outer integrator wind up because the inner loop's saturation status never crosses the rate boundary.
- Holding a delayed slow measurement as if it were current, instead of timestamping it and applying it at the correct time.
- Treating the bandwidth separation rule as a proof of stability at small rate ratios.
- Forgetting that clock drift between distributed nodes becomes a time-varying rate ratio.

### Summary

| Aspect | Multirate behavior |
| --- | --- |
| System class | Periodic time-varying with frame period $T_f=NT$ (LTI at the base rate for an LTI plant) |
| Analysis tool | Lifting to an LTI system; monodromy matrix and Floquet multipliers |
| Fast input, slow output | Lifted input dimension $Nm$; one-frame reachability if $N\ge$ controllability index |
| Fast output, slow input | Lifted output dimension $Np$; observability if $N\ge$ observability index |
| Rate transitions | Decimation needs anti-alias filtering; holds add about $(N-1)/2$ fast samples of delay |
| Cascade design | Inner bandwidth about 5–10 times outer; integer ratios; export saturation status upward |
| Estimation | Time update every tick, measurement update when data arrives; covariance periodic |
| Scheduling | Utilization and rate-monotonic bound; phase offsets; fixed-point output application |
| Main risks | Aliasing, uncounted delays, jitter, non-causal lifted gains, phase drift |

**Conclusion**

Multirate control matches each signal and loop to the rate it actually needs, saving computation and bandwidth while keeping fast dynamics under fast regulation. The price is that the loop becomes periodically time-varying, so stability, performance, and frequency response must be analyzed over a full frame, typically through lifting and the monodromy matrix. Used deliberately, multirate structures can do more than save resources: fast actuation restores controllability that slow sampling loses, fast sensing restores observability, and multirate estimators fuse sensors of very different speeds. Robust practice combines integer rate ratios from a common clock, properly filtered and buffered rate transitions, an honest delay budget at every boundary, phase-staggered and schedulable task sets, and validation on target hardware that measures real latency and jitter.

**Related Topics**

- Lifting techniques and sampled-data $\mathcal H_\infty$ control (continuous lifting)
- Periodic systems, Floquet theory, and periodic Riccati equations
- Multirate and sensor-fusion Kalman filtering, including delayed and out-of-sequence measurements
- Fast output sampling and periodic output feedback
- Cascade control tuning and anti-windup design across loops
- Real-time scheduling: rate-monotonic analysis, response-time analysis, and mixed-criticality systems
- Time-Sensitive Networking, clock synchronization, and deterministic fieldbus communication
- Event-triggered and self-triggered control
- Multirate model predictive control and move blocking
- Sample-rate conversion, decimation filters, and anti-aliasing design
- Generalized hold functions and sampling-zero assignment
- Hardware-in-the-loop testing of multirate firmware