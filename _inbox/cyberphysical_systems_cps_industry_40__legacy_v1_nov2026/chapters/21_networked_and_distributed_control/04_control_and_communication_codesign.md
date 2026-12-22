## Control and Communication Co-Design


### Overview

**Control and communication co-design** is the joint selection of controller parameters and communication-system parameters so that a networked closed loop meets its performance and stability requirements within the limits of the network. Classical engineering practice is *separated*: the control engineer designs a controller assuming an ideal channel (fixed sampling period, no delay, no loss), and the network engineer provisions bandwidth and latency without knowing what the control loops actually need. Separation fails in networked systems because the two designs are **coupled in both directions**:

- **Control to network**: the sampling period, packet size, number of bits, and transmission policy determine the traffic that the network must carry.
- **Network to control**: the resulting utilization determines queuing delay, jitter, and loss, which in turn determine control performance and stability.

Co-design breaks this circularity by treating control performance as a function of communication decisions, and communication feasibility as a function of control requirements, then optimizing across both.

**Key Points**

- Faster sampling improves control performance in isolation but increases network load, which raises delay and loss; the net effect is typically a cost curve with a best interior operating point or a feasibility boundary.
- Stability constraints (delay margin, tolerable loss rate, minimum data rate) become *constraints* on the communication design.
- Shared resources (bandwidth, time slots, CPU time, energy, retransmission budget) are allocated according to how much each loop's performance benefits, not equally.
- Co-design spans several layers: sampling and triggering, scheduling, quantization and bit allocation, retransmission and reliability, and computation placement.

---

### Why Separate Design Is Insufficient

| Assumption in separated design | What actually happens in a networked loop |
| --- | --- |
| Fixed sampling period $h$ | Period is a design variable constrained by bandwidth and schedulability |
| Constant or zero delay | Delay depends on load, which depends on $h$ and on the other loops |
| No loss | Loss depends on channel and congestion; retransmission converts loss into delay |
| Infinite-precision signals | Packets carry finite bits, so quantization error enters the loop |
| Each loop independent | Loops share the medium, so one loop's rate choice affects the others |
| Equal importance of traffic | Control traffic has hard deadlines; its value differs from loop to loop |

A concrete symptom: raising every loop's sampling rate by 2x to "improve performance" can push the network utilization toward 100%, where queuing delay grows sharply and the loops end up *worse* than at the slower rate.

---

### Problem Formulation

Let $\theta$ denote the controller design variables (gains, observer parameters, predictor choice) and $\phi$ the communication design variables (sampling periods $h_i$, schedule, bits $b_i$, retransmission count $n_i$, priority). A general co-design problem is:

$$\min_{\theta,\phi}\ \sum_{i=1}^{N} w_i\,J_i\big(\theta_i,\ h_i,\ \tau_i(\phi),\ p_i(\phi),\ b_i\big)$$

subject to:

- **Network feasibility**: utilization, schedulability, and capacity constraints (e.g., $\sum_i L_i/h_i\le R$).
- **Stability constraints**: $(h_i,\tau_i)$ inside the stable region, loss probability below the mean-square-stability threshold, and bit rate above the data-rate limit.
- **Resource constraints**: CPU utilization, energy budget, memory.
- **Delay and jitter bounds** delivered by the network service class.

Here $J_i$ is a control cost (e.g., stationary variance, LQ cost, settling time, or integral of squared error), $\tau_i$ is the loop delay, $p_i$ the effective loss probability, and $w_i$ the weight reflecting the loop's criticality.

```mermaid
flowchart TD
    R[Requirements: performance, safety, cost] --> M[Plant models and cost functions J_i]
    M --> C[Control design: gains, observers, predictors]
    M --> K[Communication design: periods, schedule, bits, retries, priorities]
    C <--> K
    K --> N[Network analysis: utilization, delay, jitter, loss]
    N --> S{Stability and constraints satisfied?}
    S -- no --> K
    S -- yes --> V[Validation: co-simulation, hardware-in-the-loop]
    V --> D[Deployment and runtime monitoring]
    D -.->|measured delay, loss| K
```

---

### Sampling Period and Network Load

#### The sampling-period trade-off

For a loop with sampling period $h$, three effects compete:

1. **Discretization and sampling error** grows with $h$: slower sampling means longer open-loop intervals between corrections, so the disturbance-induced cost increases.
2. **Network load** grows as $1/h$: the offered utilization from $N$ loops sending packets of $L$ bits on a link of rate $R$ is:

$$\rho(h)=\frac{N\,L}{R\,h}$$

3. **Queuing delay** grows sharply as $\rho\to1$. Using an M/D/1 approximation (a modeling assumption; periodic traffic is not Poisson) with service rate $\mu=R/L$:

$$\tau(h)\approx\frac{L}{R}+\frac{\rho}{2\mu(1-\rho)}$$

The total cost $J(h,\tau(h))$ is therefore finite only inside a **feasible window** of periods: too small $h$ overloads the network (delay exceeds the period), too large $h$ destabilizes or degrades the loop.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 340" width="560" height="340" font-family="sans-serif" font-size="12">
<title>Cost versus Sampling Period, Schematic (svg_diagram)</title>
<text x="280" y="22" text-anchor="middle" font-size="14" font-weight="bold">Cost versus Sampling Period, Schematic (svg_diagram)</text>
<line x1="60" y1="290" x2="520" y2="290" stroke="#333" stroke-width="2" />
<line x1="60" y1="290" x2="60" y2="45" stroke="#333" stroke-width="2" />
<text x="290" y="325" text-anchor="middle">sampling period h</text>
<text x="18" y="170" text-anchor="middle" transform="rotate(-90 18 170)">control cost J</text>
<line x1="140" y1="50" x2="140" y2="290" stroke="#a00" stroke-dasharray="5,4" />
<text x="140" y="44" text-anchor="middle" fill="#a00">overload edge</text>
<line x1="470" y1="50" x2="470" y2="290" stroke="#a00" stroke-dasharray="5,4" />
<text x="470" y="44" text-anchor="middle" fill="#a00">stability edge</text>
<path d="M142,60 C160,200 190,235 230,245 C300,258 380,200 466,60" fill="none" stroke="#1565c0" stroke-width="3" />
<circle cx="225" cy="245" r="6" fill="#2e7d32" />
<text x="225" y="270" text-anchor="middle" fill="#2e7d32">co-designed operating point</text>
<text x="165" y="120" fill="#555">delay and</text>
<text x="165" y="135" fill="#555">congestion dominate</text>
<text x="385" y="120" fill="#555">sampling error</text>
<text x="385" y="135" fill="#555">dominates</text>
</svg>

#### Closed-form period allocation across loops

When several loops share a resource with utilization limit $U$ (for example, link capacity expressed as $\sum_i C_i/h_i\le U$, where $C_i$ is the transmission time of loop $i$'s packet), and each loop's cost is locally approximated as $J_i(h_i)\approx\alpha_i h_i$ (a **modeling assumption** valid only for a limited range of $h_i$), the problem

$$\min_{h_i}\ \sum_i\alpha_i h_i\quad\text{s.t.}\quad\sum_i\frac{C_i}{h_i}=U$$

has the Lagrangian solution:

$$h_i=\sqrt{\frac{C_i}{\alpha_i}}\cdot\frac{\sum_j\sqrt{C_j\alpha_j}}{U}$$

Loops that are more sensitive to slow sampling (large $\alpha_i$) or cheap to transmit (small $C_i$) receive shorter periods. Fitted performance functions (quadratic or exponential in $h$) can replace the linear model with a numerical optimizer. For CPU sharing under Earliest Deadline First scheduling, $U=1$ is the schedulability limit; for Rate Monotonic scheduling the Liu-Layland sufficient bound is $U=N(2^{1/N}-1)$. Network schedulability differs because transmission is typically non-preemptive.

---

### Stability-Aware Resource Constraints

Co-design converts stability theory into communication requirements:

| Control-side result | Communication-side constraint |
| --- | --- |
| Delay margin $\tau_{max}=PM/\omega_c$ (phase margin divided by gain crossover frequency) | End-to-end latency bound the network must guarantee |
| Stable region in the $(h,\tau)$ plane | Joint choice of period and delay budget, not each independently |
| Mean-square stability for Bernoulli loss: scalar unstable plant with pole $a$ requires $p<1/a^2$ (for the best-case gain) | Residual loss target after retransmissions |
| Data-rate theorem: $R>\sum_{|\lambda_i|\ge1}\log_2|\lambda_i|$ bits per sample | Minimum bits per packet and packet rate |
| Maximum allowable transfer interval (MATI) for shared media and scheduling protocols | Maximum gap between a node's transmission opportunities |
| Consecutive-loss tolerance (e.g., $\lambda_o^{N}\lambda_c<1$ in a switched-system analysis) | Redundancy or retransmission to bound burst length |

The **$(h,\tau)$ stable region** is computed per loop from the sampled-data model with delay. For delay $\tau<h$, state $x_k$, and previous input $u_{k-1}$, the exact discretization with zero-order hold is:

$$x_{k+1}=\Phi x_k+\Gamma_0(\tau)u_k+\Gamma_1(\tau)u_{k-1},\quad \Phi=e^{Ah},\ \Gamma_0=\int_0^{h-\tau}e^{As}ds\,B,\ \Gamma_1=e^{A(h-\tau)}\int_0^{\tau}e^{As}ds\,B$$

Stability for fixed $(h,\tau)$ is a spectral-radius test on the augmented closed-loop matrix. The network design must keep every loop inside its stable region with margin.

---

### Control-Aware Network Scheduling

#### Static (time-triggered) schedules

In time-slotted networks (TDMA, PROFINET IRT, the IEEE 802.1Qbv time-aware shaper in Time-Sensitive Networking), transmission windows are precomputed. Co-design chooses periods and slot assignments jointly:

- **Harmonic periods** (powers of two multiples of a base cycle) keep the hyperperiod short and the gate-control list compact.
- Each flow's delay is determined by its slot offset; offsets are chosen so that $\tau_i\le\tau_{max,i}(h_i)$.
- Scheduling is posed as a constraint-satisfaction or optimization problem (integer linear programming, SMT, constraint programming, or heuristics) with control-derived deadlines as constraints and control cost as the objective.
- Time-triggered schedules give nearly constant delay, which simplifies the controller (fixed-delay compensation) at the cost of reserved bandwidth.

#### Dynamic, error-driven scheduling

When the medium cannot serve all nodes at every instant, which node transmits can depend on control urgency:

- **Try-Once-Discard (TOD) / maximum-error-first**: the node with the largest network-induced error transmits next. It provides better stability bounds than fixed-order polling but requires coordination.
- **Round-Robin**: simple and deterministic, with a larger worst-case transfer interval.
- **Priority by control criticality**: assign priorities by loop dynamics and safety relevance rather than by message ID or arrival order (for example, with CAN identifiers or 802.1p classes).

#### Delay bounds for design inputs

Co-design needs *guaranteed* delay bounds, not averages. Sources include network calculus (arrival and service curves), worst-case response-time analysis for fixed-priority non-preemptive buses (CAN), and per-class bounds under time-aware shaping and frame preemption. Measured latency under load should confirm analytical bounds.

---

### Event-Triggered and Self-Triggered Communication

Instead of fixed-period transmission, a sensor transmits when an error condition is violated, such as $\|e(t)\|\ge\sigma\|x(t)\|$ where $e$ is the difference between the last transmitted and the current measurement. The parameter $\sigma\in(0,1)$ is a co-design knob:

- Larger $\sigma$: fewer transmissions, lower load and queuing delay, but a slower convergence rate and larger steady-state error.
- Smaller $\sigma$: performance closer to continuous feedback, higher traffic.

Co-design requirements: a positive minimum inter-event time (no Zeno behavior), a trigger that tolerates the network's maximum delay (typically by reducing $\sigma$ as delay grows), and a fallback periodic transmission ("heartbeat") so that a silent sensor is distinguishable from a failed link. The resulting traffic is bursty, so the network design must provision for peak rather than average load.

---

### Quantization and Bit Allocation

If each loop $i$ sends $b_i$ bits per packet, the high-resolution approximation models quantization-induced cost as:

$$J_i(b_i)\approx J_{i,0}+\kappa_i\,2^{-2b_i}$$

where $\kappa_i$ reflects how much the loop's cost depends on quantization error (a modeling assumption valid when the quantizer is fine enough). With a total bit budget $\sum_i b_i=B$ shared per cycle, minimizing $\sum_i\kappa_i2^{-2b_i}$ gives:

$$b_i=\frac{B}{N}+\frac12\Big(\log_2\kappa_i-\frac1N\sum_j\log_2\kappa_j\Big)$$

Loops with larger $\kappa_i$ get more bits. Allocations are additionally constrained from below by the **data-rate theorem**: for a noiseless digital channel and a discrete-time plant with eigenvalues $\lambda_i$, stabilization requires an average rate above $\sum_{|\lambda_i|\ge1}\log_2|\lambda_i|$ bits per sample. Because the closed-form $b_i$ may be non-integer or below this bound, practical allocation rounds to integers and enforces the lower bound explicitly. Dynamic (zooming) quantizers reduce the bits needed for a given precision at the cost of encoder-decoder state synchronization, which makes them sensitive to packet loss unless acknowledged.

---

### Reliability and Retransmission Budget

Reliable delivery trades delay for loss. With per-attempt loss probability $p$ and $n$ retransmissions:

- Residual loss probability: $p_{res}=p^{n+1}$.
- Delay grows by roughly one retry interval $T_r$ per retransmission: $\tau\approx\tau_0+nT_r$ in the worst case.

Co-design picks $n$ inside a two-sided window:

$$n\ \ge\ n_{min}=\Big\lceil\frac{\ln p_{req}}{\ln p}-1\Big\rceil,\qquad n\ \le\ n_{max}=\Big\lfloor\frac{\tau_{max}-\tau_0}{T_r}\Big\rfloor$$

where $p_{req}$ is the loss target from the stability analysis and $\tau_{max}$ the delay budget. If $n_{min}>n_{max}$, retransmission alone cannot satisfy both: options include redundancy over independent paths (IEEE 802.1CB frame replication, Parallel Redundancy Protocol, High-availability Seamless Redundancy), a higher-reliability radio configuration (lower modulation order, lower coding rate), a control law tolerant to consecutive losses, or a longer sampling period that relaxes the delay budget.

Old data is often worthless: a retransmitted stale sample may be discarded in favor of the next fresh one, so many control protocols use bounded retries with deadline-based discard.

---

### Computation and Communication Co-Design

Placement of the controller (on the machine, at the edge, or in the cloud) trades computing power against communication delay:

- **On-device control**: lowest latency, limited compute; suitable for fast inner loops.
- **Edge control**: moderate latency, more compute; suited to supervisory or model-predictive loops with periods in the tens of milliseconds.
- **Cloud control**: highest latency and variability; typically restricted to slow outer loops, planning, or optimization with a local safe fallback controller.

Hierarchical designs run a fast local loop for stability and a networked outer loop for optimization, so a network failure degrades performance but not safety. Computation delay (task scheduling, solver time) adds to the loop delay and belongs in the same delay budget as the network. Model predictive controllers can send a *sequence* of future inputs in one packet, so the actuator side can bridge lost packets from a buffer, trading packet size for loss tolerance.

---

### Co-Design Variables at a Glance

| Design variable | Improves | Costs |
| --- | --- | --- |
| Shorter sampling period $h$ | Disturbance rejection, delay margin in samples | Network and CPU load, possible queuing delay |
| Higher packet priority | Lower delay and jitter for that loop | Delays other loops |
| Larger reserved time slot | Guaranteed latency | Bandwidth for others |
| More bits per sample | Lower quantization error | Packet size, transmission time |
| More retransmissions | Lower residual loss | Delay and jitter |
| Redundant paths | Loss and failover immunity | Duplicate bandwidth and hardware |
| Event-trigger threshold $\sigma$ (larger) | Lower traffic | Larger error, bursty traffic |
| Predictive (multi-step) packets | Loss tolerance | Packet size, model dependence |
| Controller placement closer to plant | Lower latency | Less compute available |

---

### Example

#### 1. Period allocation under a shared utilization limit

```python
import numpy as np

def allocate_periods(C, alpha, U):
    """Minimize sum(alpha_i*h_i) s.t. sum(C_i/h_i)=U (linear-cost model)."""
    C, alpha = np.asarray(C, float), np.asarray(alpha, float)
    s = np.sum(np.sqrt(C * alpha))
    return np.sqrt(C / alpha) * s / U

C = [1.0, 2.0, 1.0]          # transmission time per packet (ms)
alpha = [4.0, 1.0, 1.0]      # sensitivity of cost to period
h = allocate_periods(C, alpha, U=0.8)
print("periods (ms):", np.round(h, 3))
print("utilization :", np.sum(np.array(C) / h))
```

**Output**

Periods of about 2.759, 7.803, and 5.518 ms, and a utilization of 0.8. The most sensitive, cheapest-to-send loop (first) gets the shortest period.

#### 2. Sampling-period scan with load-dependent delay

A scalar unstable plant $\dot x=ax+bu+w$ is controlled by $u_k=-kx_k$ over a link shared by $N$ identical loops. The scan evaluates the stationary state variance for each $h$, with delay from the M/D/1 approximation (a modeling assumption).

```python
import numpy as np
from scipy.linalg import solve_discrete_lyapunov

a, b, k = 50.0, 1.0, 150.0          # xdot = a x + b u + w, u_k = -k x_k
sigma2 = 1.0                         # process-noise intensity
R, L, N = 10e6, 1000.0, 20           # link rate (bit/s), packet bits, number of loops
mu, t_tx = R / L, L / R

def closed_loop(h, tau):
    """ZOH discretization with delay tau < h; z = [x; u_{k-1}]."""
    Phi = np.exp(a * h)
    G0 = b * (np.exp(a * (h - tau)) - 1.0) / a
    G1 = b * np.exp(a * (h - tau)) * (np.exp(a * tau) - 1.0) / a
    Wd = sigma2 * (np.exp(2 * a * h) - 1.0) / (2 * a)
    Acl = np.array([[Phi - G0 * k, G1], [-k, 0.0]])
    W = np.array([[Wd, 0.0], [0.0, 0.0]])
    return Acl, W

def cost(h):
    rho = N / (mu * h)                         # offered utilization
    if rho >= 0.99:
        return np.inf
    tau = t_tx + rho / (2 * mu * (1 - rho))    # M/D/1 waiting + transmission
    if tau >= h:
        return np.inf
    Acl, W = closed_loop(h, tau)
    if max(abs(np.linalg.eigvals(Acl))) >= 1.0:
        return np.inf                          # outside the stable region
    return solve_discrete_lyapunov(Acl, W)[0, 0]

hs = np.linspace(1e-3, 15e-3, 281)
J = np.array([cost(h) for h in hs])
i = int(np.argmin(J))
print("best h (ms):", hs[i] * 1e3, " cost:", J[i])
print("finite-cost window (ms):", hs[np.isfinite(J)].min() * 1e3, "to", hs[np.isfinite(J)].max() * 1e3)
```

**Output**

The cost is infinite for small $h$ (offered load near or above link capacity, or delay at least as large as the period) and for large $h$ (the sampled loop becomes unstable), so only a finite window of periods is usable. [Inference] Within that window the minimum tends to lie toward the lower end, close to, but not at, the overload edge, because delay rises sharply near saturation. Exact numbers depend on the plant, gain, link parameters, and the delay model, and the M/D/1 formula is only an approximation for periodic traffic.

#### 3. Retransmission window

```python
import math

def retry_window(p, p_req, tau0, T_retry, tau_max):
    n_min = max(0, math.ceil(math.log(p_req) / math.log(p) - 1))
    n_max = math.floor((tau_max - tau0) / T_retry)
    return n_min, n_max, n_min <= n_max

# unstable pole a = 2 -> mean-square loss limit 1/a^2 = 0.25; target 0.05 for margin
print(retry_window(p=0.3, p_req=0.05, tau0=0.4, T_retry=0.5, tau_max=1.5))
```

**Output**

`(2, 2, True)`: exactly two retransmissions meet the loss target (since $0.3^3=0.027<0.05$ while $0.3^2=0.09>0.05$) without exceeding the 1.5 ms delay budget. A slightly tighter delay budget or loss target would make the window empty and force a different measure (redundancy, longer period, or a loss-tolerant controller).

---

### Co-Design Workflow

1. **Characterize each loop**: plant model, disturbance level, performance metric $J_i$, safety criticality.
2. **Derive stability limits**: delay margin or $(h,\tau)$ region, tolerable loss rate, minimum bit rate, MATI.
3. **Characterize the network**: capacity, topology, available service classes, delay bounds, loss behavior.
4. **Formulate the joint problem**: objective, decision variables, constraints (use the formulation above).
5. **Solve**: closed-form allocation for simple models, convex or integer optimization for schedules and bits, search heuristics for non-convex cases.
6. **Design the controller for the resulting network**: delay-aware gains, predictors, loss policy (zero input versus hold-last-input), packet-based control if needed.
7. **Validate by co-simulation and hardware-in-the-loop**: TrueTime and Jitterbug (MATLAB/Simulink based), ns-3 or OMNeT++ coupled to a control model, and real-hardware tests under worst-case load.
8. **Monitor at runtime**: measured delay and loss feed adaptation (period switching, mode change to a degraded but safe controller).
9. **Iterate** when the plant, traffic mix, or network changes.

**Common Pitfalls**

- Optimizing average-case network metrics while stability needs worst-case bounds.
- Using a simplified queuing model (such as M/D/1) outside its validity and trusting its numbers.
- Allocating resources by equal share rather than by control sensitivity.
- Ignoring computation and OS scheduling delay in the loop delay budget.
- Treating retransmission as free; it consumes the delay margin.
- Forgetting the interaction between loops: tuning one loop's rate alters the delay of the others.
- Designing for a fixed network state and not for degraded modes (link failure, interference, congestion).
- Selecting a linear or exponential cost approximation outside its fitted range.

---

### Conclusion

Control and communication co-design replaces the separated "control assumes an ideal network, network assumes arbitrary traffic" practice with a joint optimization in which sampling periods, schedules, priorities, bit budgets, retransmission policies, triggering rules, and computation placement are chosen together with the controller. Stability results (delay margins, loss thresholds, data-rate limits, transfer-interval bounds) become constraints on the communication design, while network analysis supplies the delay, jitter, and loss that enter the control cost. The outcome is a loop that uses scarce shared resources where they most improve performance, with explicit margins and fallback behavior, validated by co-simulation and measurement.

**Related Topics**

- Time-aware shaping and gate-control-list synthesis in Time-Sensitive Networking
- Network calculus for end-to-end delay bounds
- Event-triggered and self-triggered control design
- Quantized control, data-rate theorem, and dynamic quantizers
- Delay- and loss-tolerant controllers (Smith predictor, packet-based model predictive control)
- Co-simulation of control and network (TrueTime, Jitterbug, ns-3, OMNeT++)
- Real-time scheduling theory for control tasks (Earliest Deadline First, Rate Monotonic)
- Edge and cloud offloading of control with safe local fallback