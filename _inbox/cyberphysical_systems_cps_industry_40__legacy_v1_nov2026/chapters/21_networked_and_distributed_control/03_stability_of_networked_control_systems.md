## Stability of Networked Control Systems


### Overview

A **Networked Control System (NCS)** is a feedback loop in which sensor measurements and control commands travel over a shared digital communication network instead of dedicated wiring. The network introduces **time delay**, **delay variation (jitter)**, **packet loss (dropout)**, **out-of-order delivery**, **quantization and finite data rate**, and **scheduling-induced sampling irregularity**. Each of these changes the mathematical nature of the closed loop: a fixed linear time-invariant (LTI) system becomes a time-delay system, a time-varying system, a switched system, or a stochastic jump system.

**Stability analysis of an NCS** asks: *under which bounds on delay, loss, sampling interval, and bit rate does the closed loop remain stable, and with what performance guarantee?* The answer depends on how the network behavior is modeled (worst-case bounded, probabilistic, or protocol-defined) and which notion of stability is required.

**Key Points**

- No single framework covers all network effects; the main families are time-delay systems, switched/asynchronous systems, Markov jump linear systems, hybrid/impulsive models, input-output (small-gain) methods, and information-theoretic limits.
- Deterministic (worst-case) guarantees are conservative but certifiable; stochastic guarantees are less conservative but hold only in the stated probabilistic sense.
- Unstable plants impose hard limits: the faster the unstable pole, the less delay, loss, and quantization the loop can tolerate.
- Sufficient conditions (typically LMIs) are common; exact necessary-and-sufficient conditions exist only for restricted cases.

---

### Problem Setting and Notation

Consider a continuous-time plant with a sampled-data controller:

$$\dot x(t) = A x(t) + B u(t), \qquad y(t)=Cx(t)$$

The sensor samples at instants $t_k$ (nominal period $h$), packets travel to the controller, and the control command travels back to a zero-order-hold (ZOH) actuator. Collecting the network effects:

- Sensor-to-controller delay $\tau^{sc}_k$ and controller-to-actuator delay $\tau^{ca}_k$; the combined loop delay is $\tau_k=\tau^{sc}_k+\tau^{c}_k+\tau^{ca}_k$ (with $\tau^c_k$ the computation time).
- Loss indicator $\gamma_k\in\{0,1\}$ ($\gamma_k=1$ means the packet is received).
- Sampling interval $h_k=t_{k+1}-t_k$, possibly time-varying.

A **Lyapunov function** $V(x)>0$ whose value decreases along trajectories certifies asymptotic stability of an equilibrium. For delay systems the state is a function segment, so a **Lyapunov-Krasovskii functional** $V(x_t)$ plays the same role.

---

### Stability Notions

| Notion | Meaning | Typical use |
| --- | --- | --- |
| Asymptotic / exponential stability | $x(t)\to 0$, with an exponential rate for the latter | Deterministic delay and dropout bounds |
| Robust stability | Stability for every delay or loss pattern within a set | Worst-case certification |
| Mean-square stability (MSS) | $\lim_{k\to\infty}E\|x_k\|^2=0$ for every initial state | Random loss and delay |
| Almost-sure stability | $P(\lim_{k\to\infty}x_k=0)=1$ | Sample-path behavior under random loss |
| Input-to-state stability (ISS), $\mathcal L_2$ gain | Bounded state/output for bounded disturbance | Performance with disturbances |
| Weakly hard / $(m,K)$-firm stability | Stability when at most $m$ losses occur in any $K$ consecutive packets | Deadline-miss tolerant control |

Mean-square stability and almost-sure stability are different. Mean-square stability controls the second moment and can be violated by rare large excursions, whereas almost-sure stability concerns typical trajectories. For many systems, mean-square stability is the stricter requirement (see the scalar example below).

---

### Modeling Frameworks

```mermaid
flowchart TD
    N[NCS stability analysis] --> D[Delay-centric]
    N --> L[Loss-centric]
    N --> S[Sampling and scheduling]
    N --> I[Information-centric]
    D --> D1[Delay-differential equations]
    D --> D2[Discrete switched systems with augmented state]
    D --> D3[Input-output / small-gain]
    L --> L1[Asynchronous dynamical systems]
    L --> L2[Markov jump linear systems]
    L --> L3[Intermittent-observation estimation]
    S --> S1[Hybrid / impulsive models, MATI]
    S --> S2[Sampled-data as input delay]
    S --> S3[Event-triggered control]
    I --> I1[Data-rate theorem]
    I --> I2[Quantization with logarithmic or dynamic quantizers]
```

| Framework | Network assumption | Guarantee | Typical tool |
| --- | --- | --- | --- |
| Time-delay (DDE) | Constant or bounded delay | Deterministic, delay-dependent | Frequency sweep, Lyapunov-Krasovskii LMIs |
| Switched / polytopic discrete | Bounded varying delay | Deterministic | Common or parameter-dependent Lyapunov LMIs |
| Asynchronous dynamical systems | Bounded loss rate or bounded consecutive loss | Deterministic | Average dwell time, multiple Lyapunov functions |
| Markov jump linear systems (MJLS) | Bernoulli or Markov loss/delay | Mean-square | Coupled Lyapunov LMIs, spectral radius test |
| Hybrid / impulsive with protocols | Bounded transmission interval, scheduling protocol | Deterministic | Lyapunov-based MATI bounds |
| Small-gain / IQC | Delay as bounded uncertainty | Robust stability | Frequency-domain norms |
| Information-theoretic | Finite bit rate, erasure channels | Necessary and sufficient (restricted classes) | Data-rate inequalities |

---

### Delay-Based Stability Analysis

#### Continuous-time delay systems

With a state-feedback law $u(t)=Kx(t-\tau)$ the closed loop is:

$$\dot x(t) = A x(t) + A_d\, x(t-\tau), \qquad A_d = BK$$

The characteristic equation is:

$$\det\!\big(sI - A - A_d e^{-s\tau}\big)=0$$

This is a quasi-polynomial with infinitely many roots, so stability requires all roots in the open left half-plane. Two classes of conditions exist:

- **Delay-independent**: stability holds for every $\tau\ge0$ (more restrictive, but no knowledge of delay needed).
- **Delay-dependent**: stability holds for $\tau\in[0,\tau_{max})$ and the question is to compute or bound $\tau_{max}$ (the **delay margin**).

Increasing delay can only destabilize through roots crossing the imaginary axis, so for LTI systems stable at $\tau=0$, the delay margin is found from the smallest $\tau$ at which a root sits on the imaginary axis.

**Scalar worked case.** For $\dot x=-\alpha x(t)-\beta x(t-\tau)$ with $\alpha\ge 0,\ \beta>0$ and $\alpha+\beta>0$:

- If $\beta\le\alpha$, the system is stable for all $\tau\ge0$ (delay-independent).
- If $\beta>\alpha$, the first imaginary-axis crossing occurs at $\omega=\sqrt{\beta^2-\alpha^2}$ and the delay margin is:

$$\tau_{max}=\frac{\arccos(-\alpha/\beta)}{\sqrt{\beta^2-\alpha^2}}$$

For $\alpha=0$ this reduces to $\tau_{max}=\pi/(2\beta)$.

#### Frequency-domain delay margin

For a loop transfer function $L(s)$ with gain crossover $\omega_c$ and phase margin $PM$ (radians), a delay in the loop adds phase lag $\omega\tau$, so for a single crossover frequency:

$$\tau_{max}=\frac{PM}{\omega_c}$$

Higher closed-loop bandwidth directly reduces tolerable delay.

#### Small-gain (robust) condition

Treat the delay at the plant input as multiplicative uncertainty. Since

$$1+L(s)e^{-s\tau}=\big(1+L(s)\big)\Big(1+T(s)\big(e^{-s\tau}-1\big)\Big), \qquad T=\frac{L}{1+L}$$

and $|e^{-j\omega\tau}-1|\le\min(\omega\tau,\,2)$, a **sufficient** condition for stability with delay up to $\tau$ (given the nominal loop is stable) is:

$$|T(j\omega)|\,\min(\omega\tau,2)<1\quad\forall\omega$$

This is conservative but cheap, and it works for time-varying or uncertain delays when combined with scaled small-gain arguments.

#### Lyapunov-Krasovskii approach

For time-varying delay $0\le\tau(t)\le h$, a typical functional is:

$$V(x_t)=x^TPx+\int_{t-h}^{t}x^TQx\,ds+h\int_{-h}^{0}\!\int_{t+\theta}^{t}\dot x^TR\dot x\,ds\,d\theta,\qquad P,Q,R\succ0$$

Bounding $\dot V$ with Jensen's or Wirtinger's integral inequality (or free-weighting matrices) reduces the condition $\dot V<0$ to a **Linear Matrix Inequality** whose feasibility certifies stability for all delays in $[0,h]$ (and possibly with a bound on $\dot\tau$). Different inequalities and functional structures give different conservatism; the exact matrix form depends on the chosen method, so use a reference formulation and a semidefinite-programming solver rather than hand derivation.

#### Sampled-data as input delay

A ZOH controller applying $u(t)=Kx(t_k)$ for $t\in[t_k,t_{k+1})$ can be written as $u(t)=Kx(t-\tau(t))$ with $\tau(t)=t-t_k$, a sawtooth delay with $\dot\tau=1$ and $\tau(t)\le h_{max}$. Applying the Lyapunov-Krasovskii analysis above gives a **maximum allowable sampling period** (MASP). Network delay then adds to the sawtooth: $\tau(t)=t-t_k+\tau_k$.

---

### Discrete-Time Analysis with Time-Varying Delay

For a delay shorter than the sampling period ($\tau_k<h$) and ZOH actuation, the exact sampled model is:

$$x_{k+1}=\Phi x_k+\Gamma_0(\tau_k)u_k+\Gamma_1(\tau_k)u_{k-1}$$



$$\Phi=e^{Ah},\quad \Gamma_0(\tau)=\int_0^{h-\tau}\!e^{As}ds\,B,\quad \Gamma_1(\tau)=e^{A(h-\tau)}\!\int_0^{\tau}\!e^{As}ds\,B$$

With $z_k=[x_k^T\ u_{k-1}^T]^T$ and feedback $u_k=Kx_k$:

$$z_{k+1}=\underbrace{\begin{bmatrix}\Phi+\Gamma_0(\tau_k)K & \Gamma_1(\tau_k)\\ K & 0\end{bmatrix}}_{A_{cl}(\tau_k)}z_k$$

Because $\tau_k$ varies, $A_{cl}(\tau_k)$ is a time-varying matrix. Standard approaches:

1. **Common quadratic Lyapunov function (CQLF)** for a finite set of modes $\{A_i\}$: find $P\succ0$ with



   $$A_i^TPA_i-P\prec0\quad\forall i$$

   This guarantees stability under *arbitrary* switching among the modes.
2. **Polytopic embedding**: express $A_{cl}(\tau)\in\mathrm{co}\{A_1,\dots,A_N\}$ using a Taylor or Cayley-Hamilton expansion of the matrix exponentials with a conservative remainder bound, then apply the CQLF or parameter-dependent Lyapunov LMIs on the vertices.
3. **Dwell-time / average-dwell-time conditions**: if delay changes slowly, multiple Lyapunov functions give less conservative bounds.
4. **Long delays ($\tau_k>h$)**: augment the state with more past inputs, $z_k=[x_k^T\ u_{k-1}^T\cdots u_{k-d}^T]^T$, where $d=\lceil\tau_{max}/h\rceil$; dimension grows with the delay-to-period ratio.

Checking the LMI only at sampled grid values of $\tau$ is a heuristic, not a proof for the continuum of delays, unless a polytopic embedding is established.

---

### Packet Dropout Analysis

#### Deterministic: asynchronous dynamical systems

With loss, the closed loop switches between two modes: a **closed-loop mode** $A_c$ (packet received, e.g., $A+BK$ in discrete time) and an **open-loop mode** $A_o$ (packet lost: zero input gives $A$; hold-last-input gives a different matrix).

If a common Lyapunov matrix $P\succ0$ satisfies

$$A_c^TPA_c\preceq\lambda_c^2P\ (\lambda_c<1),\qquad A_o^TPA_o\preceq\lambda_o^2P\ (\lambda_o\ge1)$$

then over $k$ steps with $n_c$ receptions and $n_o$ losses, $V_k\le\lambda_c^{2n_c}\lambda_o^{2n_o}V_0$. Writing $r=n_o/k$ for the long-run loss fraction, exponential stability follows if:

$$(1-r)\ln\lambda_c+r\ln\lambda_o<0\iff r<\frac{\ln(1/\lambda_c)}{\ln\lambda_o+\ln(1/\lambda_c)}$$

A **maximum consecutive losses** version: if at most $N$ consecutive packets are lost between receptions, stability holds if $\lambda_o^{N}\lambda_c<1$ (under the same common-Lyapunov assumption). These conditions are sufficient and depend on the choice of $P$ and the loss policy.

#### Stochastic: Markov jump linear systems

For random loss, model the closed loop as $x_{k+1}=A_{\gamma_k}x_k$.

**Bernoulli (i.i.d.) loss** with reception probability $1-p$: the second-moment matrix $E[x_kx_k^T]$ evolves through $E[A_\gamma\otimes A_\gamma]$, so the system is mean-square stable if and only if:

$$\rho\Big((1-p)\,A_c\otimes A_c+p\,A_o\otimes A_o\Big)<1$$

Equivalently, there exists $P\succ0$ such that:

$$(1-p)A_c^TPA_c+p\,A_o^TPA_o-P\prec0$$

**Markov-chain loss** (bursty, with transition probabilities $\pi_{ij}$ among modes): mean-square stability holds if and only if there exist $P_i\succ0$ with:

$$\sum_{j}\pi_{ij}A_j^TP_jA_j-P_i\prec0\quad\forall i$$

(coupled Lyapunov inequalities). Delay can be added by modeling it as a Markov chain over delay states and augmenting the state.

**Scalar illustration of mean-square versus almost-sure stability.** For $x_{k+1}=(a-\gamma_kL)x_k$ with $P(\gamma_k=0)=p$:

- Mean-square stability: $p\,a^2+(1-p)(a-L)^2<1$. Choosing $L=a$ makes the best case, and the condition becomes $p<1/a^2$.
- Almost-sure stability: the Lyapunov exponent $p\ln|a|+(1-p)\ln|a-L|<0$. With $L=a$ the second term is $-\infty$, so the state is reset to zero at the first reception, and almost-sure stability holds for any $p<1$.

The gap shows that tolerating rare long loss bursts in the mean-square sense is far more demanding than surviving typical sample paths.

#### Estimation under intermittent observations

When measurements are lost, a Kalman filter's error covariance becomes a random process. For $x_{k+1}=ax_k+w_k$ with unstable $|a|>1$ and i.i.d. measurement arrival probability $\lambda$, the expected error covariance remains bounded if and only if $\lambda>\lambda_c=1-1/a^2$ (scalar case). For vector systems, $\lambda_c$ is characterized by bounds that depend on the unstable eigenvalues of $A$ and the observability structure; the exact threshold is known for restricted classes only.

**Acknowledgment protocol matters.** With **TCP-like** (acknowledged) transport the controller knows which control packets arrived, so a separation principle between estimator and controller holds. With **UDP-like** (unacknowledged) transport it does not, and optimal estimator-controller design is substantially harder.

---

### Scheduling Protocols and Maximum Allowable Transfer Interval

When several sensors and actuators share a medium, only some nodes transmit at each instant. A hybrid (impulsive) model treats the network-induced error $e$ (difference between the last transmitted and true values) as a state that grows between transmissions and is reset at them according to the **scheduling protocol**, such as Round-Robin or Try-Once-Discard (TOD, largest-error-first).

The **Maximum Allowable Transfer Interval (MATI)** is the largest time between successive transmissions (per node) that preserves stability. Lyapunov-based results express it as a decreasing function of: (i) the Lipschitz-type constant of the error dynamics, (ii) the gain of the nominal closed loop with respect to the error, and (iii) the contraction rate of the protocol. Closed-form expressions exist in the literature; their exact form depends on the formulation chosen. Faster plant dynamics, more nodes, and weaker protocols (e.g., Round-Robin versus TOD) reduce the MATI.

---

### Quantization and Data-Rate Limits

Even with zero delay and no loss, a finite-rate channel can destabilize an unstable plant. The **data-rate theorem** gives, for a noiseless digital channel and a plant with eigenvalues $\lambda_i(A)$ (discrete-time), the necessary and essentially sufficient condition on the average bit rate $R$ (bits per sample):

$$R>\sum_{|\lambda_i(A)|\ge 1}\log_2|\lambda_i(A)|$$

Practical implications:

- Each unstable mode costs bits in proportion to the logarithm of its growth rate.
- Encoder-decoder schemes with **dynamic zooming** (adaptive quantizer range) achieve the bound; static uniform quantizers generally only give practical or ultimate boundedness.
- **Logarithmic quantizers** (quantization error proportional to signal magnitude) allow sector-bound analysis and quantifiable coarseness limits for stabilization.
- Over an erasure channel with unbounded packet size, the loss limit $p\,a^2<1$ for a scalar unstable plant (mean-square) is the corresponding fundamental constraint; with finite packet size, both the bit and loss conditions interact.

---

### Event-Triggered and Self-Triggered Networked Control

Instead of periodic transmission, the sensor transmits only when a condition on the error is violated, e.g., $\|e(t)\|\ge\sigma\|x(t)\|$. Benefits: less traffic, hence lower queuing delay and loss. Stability analysis must additionally ensure:

- **Exclusion of Zeno behavior**: a positive minimum inter-event time exists.
- **Robustness to delay**: the trigger threshold $\sigma$ must be reduced as the maximum network delay grows so that the same Lyapunov decrease persists.

Self-triggered control computes the next transmission time from the current state and plant model, removing continuous monitoring.

---

### Example

#### 1. Delay margin of a scalar delay system (analytic versus simulation)

```python
import numpy as np

def delay_margin(alpha, beta):
    """Delay margin for xdot = -alpha*x(t) - beta*x(t - tau)."""
    if beta <= alpha:
        return np.inf                       # delay-independent stability
    return np.arccos(-alpha / beta) / np.sqrt(beta**2 - alpha**2)

def simulate(alpha, beta, tau, T=200.0, dt=1e-3):
    n, d = int(T / dt), int(round(tau / dt))
    x = np.ones(n + d + 1)                  # history x(t)=1 for t<=0
    for i in range(d, d + n):               # forward Euler on the DDE
        x[i + 1] = x[i] + dt * (-alpha * x[i] - beta * x[i - d])
    return float(np.max(np.abs(x[-int(10 / dt):])))

alpha, beta = 1.0, 2.0
print("tau_max =", delay_margin(alpha, beta))
for tau in (1.0, 1.5):
    print("tau =", tau, " late-time |x| =", simulate(alpha, beta, tau))
```

**Output**

- `tau_max` evaluates to about 1.209 (since $\arccos(-0.5)/\sqrt3\approx1.209$).
- For `tau = 1.0` (below the margin) the late-time amplitude is essentially zero; for `tau = 1.5` (above it) the oscillation grows to a large amplitude. Exact amplitudes depend on the integration step and horizon, since forward Euler introduces discretization error.

#### 2. Mean-square stability under Bernoulli packet loss

```python
import numpy as np

def ms_radius(A, B, K, p):
    """Spectral radius of the second-moment operator, zero-input-on-loss policy."""
    Ac = A + B @ K                          # packet received
    Ao = A                                  # packet lost -> zero input
    M = (1 - p) * np.kron(Ac, Ac) + p * np.kron(Ao, Ao)
    return max(abs(np.linalg.eigvals(M)))

def critical_loss(A, B, K, step=1e-3):
    p = 0.0
    while p < 1.0:
        if ms_radius(A, B, K, p) >= 1.0:
            return p
        p += step
    return 1.0

A = np.array([[1.2]]); B = np.array([[1.0]]); K = np.array([[-1.2]])
print("critical loss probability ~", critical_loss(A, B, K))
```

**Output**

The printed value is approximately 0.69, consistent with the analytical threshold $1/a^2=1/1.44\approx0.694$. For vector plants the scan is a numerical test of the same Kronecker condition; the radius need not be monotone in $p$, so a grid scan reports the first crossing found, not a guaranteed global boundary.

#### 3. Common Lyapunov certificate for delay-switched modes

```python
import numpy as np
import cvxpy as cp
from scipy.linalg import expm

def aug_closed_loop(A, B, K, h, tau):
    """z_{k+1} = Acl z_k, z=[x; u_{k-1}], u_k = K x_k, delay tau < h."""
    n, m = B.shape
    M = np.zeros((n + m, n + m)); M[:n, :n] = A; M[:n, n:] = B
    Eh = expm(M * (h - tau)); Et = expm(M * tau)
    Phi = expm(A * h)
    G0 = Eh[:n, n:]                         # int_0^{h-tau} e^{As} ds B
    G1 = Eh[:n, :n] @ Et[:n, n:]            # e^{A(h-tau)} int_0^{tau} e^{As} ds B
    top = np.hstack([Phi + G0 @ K, G1])
    bot = np.hstack([K, np.zeros((m, m))])
    return np.vstack([top, bot])

A = np.array([[0., 1.], [0., 0.]]); B = np.array([[0.], [1.]])
K = np.array([[-1.0, -1.5]])                # illustrative gain, not tuned
h = 0.1
modes = [aug_closed_loop(A, B, K, h, tau) for tau in np.linspace(0, 0.9 * h, 7)]

N = modes[0].shape[0]
P = cp.Variable((N, N), symmetric=True)
eps = 1e-6
cons = [P >> eps * np.eye(N)] + [Ai.T @ P @ Ai - P << -eps * np.eye(N) for Ai in modes]
prob = cp.Problem(cp.Minimize(0), cons)
prob.solve(solver=cp.SCS)
print(prob.status)
```

**Output**

The script prints a solver status such as `optimal` (a common quadratic Lyapunov function exists for the gridded delay values) or `infeasible`. The result depends on the gain `K`, the period `h`, and the delay grid, and SDP solver behavior may vary with version and tolerances. Because only grid values of $\tau$ are tested, `optimal` is evidence, not a proof for all delays in the interval, unless a polytopic embedding is also established.

---

### Design Guidance

1. **Define the network model first**: bounded delay, bounded consecutive losses, or probabilistic loss. The choice determines which stability theorem applies.
2. **Compute margins early**: delay margin from the frequency response, MASP and MATI from Lyapunov or hybrid analysis, and loss thresholds from the mean-square condition.
3. **Prefer margins with safety factor**: designing at the analytical limit leaves no room for model error or unmodeled jitter.
4. **Choose the loss policy deliberately**: zero input versus hold-last-input changes the open-loop mode $A_o$ and therefore the tolerable loss rate.
5. **Co-design sampling and network load**: shorter sampling improves the continuous-time approximation but raises traffic, queuing delay, and loss.
6. **Account for unstable plant dynamics**: the fastest unstable pole sets the hard limit on delay, loss, and bit rate.
7. **Validate with co-simulation**: tools such as TrueTime and Jitterbug (MATLAB/Simulink based), ns-3 or OMNeT++ coupled with a control model, and hardware-in-the-loop tests.
8. **Define safe behavior outside the analyzed envelope**: watchdogs, fail-safe actuator states, and graceful degradation when delay or loss exceeds the assumed bounds.

**Common Pitfalls**

- Analyzing with average delay or loss when guarantees require worst-case bounds.
- Treating LMI feasibility on a coarse delay grid as proof for all delays.
- Ignoring jitter that pushes sampling intervals beyond the analyzed maximum.
- Assuming i.i.d. loss when the real channel is bursty (use Markov models).
- Confusing mean-square and almost-sure stability when reading results.
- Neglecting computation and actuator-interface delays in the total loop delay.
- Assuming a separation principle holds when the protocol does not acknowledge packets.

---

### Conclusion

Stability of networked control systems extends classical stability theory to loops with delay, loss, irregular sampling, scheduling, and finite data rate. Delay is handled through delay-differential equation methods, frequency-domain margins, and Lyapunov-Krasovskii functionals; time-varying delay through switched and polytopic discrete models; loss through asynchronous (deterministic) and Markov jump (stochastic) analysis; shared-medium scheduling through MATI bounds; and finite bit rate through the data-rate theorem. Practical designs combine a clearly stated network model, certified margins with safety factors, a considered loss policy, and validation by co-simulation and testing.

**Related Topics**

- Lyapunov-Krasovskii functionals, Wirtinger-based inequalities, and LMI solvers
- Markov jump linear systems and stochastic stability
- Smith predictor and predictive (packet-based) networked control
- Event-triggered and self-triggered control design
- Kalman filtering with intermittent observations and TCP-like versus UDP-like protocols
- Data-rate theorem, quantized control, and dynamic quantizers
- Co-simulation of control and network (TrueTime, Jitterbug, ns-3, OMNeT++)
- Distributed and multi-agent control over networks (consensus under delay and loss)