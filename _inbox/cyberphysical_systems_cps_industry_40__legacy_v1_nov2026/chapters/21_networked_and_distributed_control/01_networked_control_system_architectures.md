## Networked Control System Architectures


### Overview

A **networked control system (NCS)** is a feedback control system in which sensors, controllers, and actuators exchange information over a shared communication network instead of dedicated point-to-point wiring. The network replaces the ideal, instantaneous, lossless signal path assumed by classical control theory with a resource-limited channel that introduces **delay, jitter, packet loss, quantization, and bandwidth contention**.

**Architecture** here means the structural decision of *where* sensing, estimation, control computation, and actuation reside, *what* travels over the network (raw measurements, state estimates, control commands, setpoints, predicted input sequences), and *how* the network is scheduled and shared. In Industry 4.0 and Cyber-Physical Systems (CPS), these decisions determine determinism, scalability, safety, cost, and the feasibility of moving control computation to edge or cloud platforms.

**Key Points**

- Network imperfections are part of the plant from the controller's perspective; the control design and the network design must be considered together (**control-communication co-design**).
- No single architecture is best: fast, safety-critical inner loops usually stay local or on deterministic networks, while slower supervisory and optimization layers tolerate remote, shared infrastructure.
- Stability and performance are quantified through *delay margins*, *maximum allowable transmission intervals*, *mean-square stability under packet loss*, and *data-rate bounds*; each is derived below.

### Anatomy of an NCS

A single networked loop consists of:

| Element | Role | Network-related concerns |
| --- | --- | --- |
| Sensor node | Samples plant output, optionally pre-processes and timestamps | Sampling jitter, clock synchronization, transmission policy (periodic or event-based) |
| Communication network | Transports sensor and control packets | Medium access, queuing, routing, retransmission, redundancy |
| Controller node | Computes the control law or MPC solution | Computation time, scheduling on a shared processor, buffering |
| Actuator node | Applies commands, usually with a zero-order hold (ZOH) | Hold strategy on loss (zero input or last input), actuation jitter |
| Plant | Physical process | Time constants relative to loop latency |

**Delay decomposition** for one loop traversal:

$$\tau = \tau_{sc} + \tau_c + \tau_{ca},$$

where $\tau_{sc}$ is the sensor-to-controller delay, $\tau_c$ the controller computation time, and $\tau_{ca}$ the controller-to-actuator delay. Each term is the sum of **transmission**, **propagation**, **queuing**, and **processing** components, and the queuing component is the main source of jitter on shared networks.

### Network-Induced Imperfections

| Imperfection | Cause | Effect on control |
| --- | --- | --- |
| Constant delay | Fixed path and cycle structure | Phase lag, reduced stability margin |
| Time-varying delay and jitter | Queuing, contention, wireless retransmissions | Time-varying dynamics, possible instability even if each constant delay is tolerable |
| Packet loss / dropouts | Collisions, interference, buffer overflow, deadline drops | Open-loop operation for some samples |
| Out-of-order delivery | Multipath routing, retransmission | Stale data overwriting fresh data unless sequence numbers are used |
| Quantization | Finite bit budget per packet | Limit cycles, loss of asymptotic stability |
| Bandwidth limits | Shared medium | Constrains sampling rate and number of loops |
| Clock offset and drift | Unsynchronized node clocks | Timestamping errors, jitter in sampling and actuation |
| Cyber attacks | Open or exposed networks | Integrity, availability, and confidentiality loss |

### Mathematical Models

#### Sampled-Data Model with Delay Shorter than the Sampling Period

For $\dot x = Ax+Bu$ sampled with period $h$ and ZOH actuation, with total delay $\tau\in[0,h]$ the discrete model is

$$x_{k+1} = \Phi\,x_k + \Gamma_0(\tau)\,u_k + \Gamma_1(\tau)\,u_{k-1},$$



$$\Phi=e^{Ah},\quad \Gamma_0(\tau)=\int_0^{h-\tau}e^{As}\,ds\,B,\quad \Gamma_1(\tau)=e^{A(h-\tau)}\int_0^{\tau}e^{As}\,ds\,B.$$

The previous input $u_{k-1}$ remains active for the first $\tau$ seconds of the interval and $u_k$ for the remaining $h-\tau$ seconds.

#### Delay Longer than the Sampling Period

For an integer delay of $d$ samples, $x_{k+1}=\Phi x_k+\Gamma u_{k-d}$. Augmenting the state with past inputs gives

$$z_k=\begin{bmatrix}x_k\\u_{k-1}\\ \vdots\\ u_{k-d}\end{bmatrix},\qquad z_{k+1}=\tilde A\,z_k+\tilde B\,u_k,$$

a time-invariant system of order $n+md$ for which standard discrete-time stability and design tools apply. For time-varying delays, the model becomes a switched or parameter-varying system with $\tau_k\in[\tau_{\min},\tau_{\max}]$, analyzed with Lyapunov-Krasovskii functionals or switched-system Lyapunov functions.

#### Packet Loss

- **Bernoulli (i.i.d.) loss**: each packet is lost independently with probability $q$.
- **Markov / Gilbert-Elliott loss**: a two-state (good/bad) channel captures bursty loss.
- **Hold strategies**: *zero-input* (apply $0$ when no packet arrives) or *hold-last-input* (ZOH keeps the previous command); the latter requires an augmented state in the analysis.

The closed loop becomes a **Markov jump linear system** $x_{k+1}=A_{\sigma_k}x_k$. For i.i.d. switching with $\mathbb{P}(\sigma=i)=p_i$, second moments propagate as

$$\mathrm{vec}(P_{k+1})=\Big(\sum_i p_i\,A_i\otimes A_i\Big)\mathrm{vec}(P_k),\qquad P_k=\mathbb{E}[x_kx_k^\top],$$

so the system is **mean-square stable** if and only if

$$\rho\Big(\sum_i p_i\,A_i\otimes A_i\Big)<1,$$

where $\rho(\cdot)$ is the spectral radius and $\otimes$ the Kronecker product.

**Scalar example.** For $x_{k+1}=ax_k+bu_k$ with $|a|>1$, state feedback $u_k=-kx_k$ applied when the packet arrives, and zero input when lost, the condition is $(1-q)(a-bk)^2+qa^2<1$. The best case is deadbeat gain ($bk=a$), which yields the critical loss probability

$$q^\star=\frac{1}{a^2}.$$

An open-loop-unstable plant therefore tolerates only limited loss, and the tolerable fraction shrinks as the plant becomes faster (larger $|a|$).

#### Data-Rate Limitation

For a noiseless digital channel carrying $R$ bits per sampling interval, stabilizing $x_{k+1}=Ax_k+Bu_k$ requires

$$R>\sum_{|\lambda_i(A)|\ge 1}\log_2|\lambda_i(A)|,$$

the **data-rate theorem**. Faster unstable modes demand more bits per sample, regardless of the controller used.

#### Maximum Allowable Transmission Interval (MATI)

For a network that grants access to one node at a time, the **MATI** is the largest interval between consecutive transmissions of every node for which a given protocol (for example round-robin or *try-once-discard*, where the node with the largest error transmits first) preserves stability. Lyapunov-based bounds exist for both scheduling classes; [Inference] they are typically conservative relative to the true stability boundary.

### Network Architectures

#### 1. Direct (Single-Loop) Structure

Sensor, controller, and actuator are separate network nodes; both measurement and command traverse the network each cycle.

- **Pros**: simple, flexible placement of the controller.
- **Cons**: both $\tau_{sc}$ and $\tau_{ca}$ enter the loop, and loss on either path degrades control.

#### 2. Hierarchical (Two-Level) Structure

A local inner controller closes the fast loop at the plant; the network carries **setpoints, references, or parameters** from a remote outer controller and **summarized feedback** in return.

- **Pros**: inner-loop performance and safety are independent of network quality; reduced traffic.
- **Cons**: the outer loop is constrained by the network delay, and coordination logic is required.

This is the dominant pattern in drives, robots, and process skids: local current/velocity loops with remote motion or process supervision.

#### 3. Centralized, Decentralized, and Distributed Control

| Architecture | Information flow | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Centralized | All sensors to one controller, all commands from it | Global optimality, simple coordination | Single point of failure, bandwidth and compute bottleneck, scales poorly |
| Decentralized | Each controller uses only local measurements | Minimal communication, fault-isolating | Ignores interactions, can destabilize coupled loops |
| Distributed | Neighbors exchange information (states, estimates, dual variables) | Scalable, resilient, near-global performance | Convergence and delay analysis, protocol overhead |
| Hierarchical / multi-layer | Supervisory layer above local controllers | Matches organizational and time-scale structure | Interface design, layer-to-layer latency |

#### 4. Edge and Cloud-Based Control

- **Edge control**: controller runs on a nearby industrial PC or edge server on the plant network (one or a few hops, sub-millisecond to milliseconds latency).
- **Cloud control / control-as-a-service**: controller runs in a remote data center; suitable for slow loops, optimization, and supervisory functions.
- **Virtualized PLC (soft PLC)**: IEC 61131-3 runtime in a container or virtual machine on a real-time-capable host.
- **Split architectures**: a fast local safety/stabilizing loop plus a remote higher-level controller (for example model predictive control, MPC) that sends references or predicted input sequences.

**Packet-based (sequence) control**: the remote controller transmits a *sequence* of predicted future inputs; the actuator buffers it and applies the entry that matches the current time, which provides ride-through for delay and short outages.

#### 5. Event-Triggered and Self-Triggered Architectures

An **event-triggered** architecture sends data only when a state-dependent condition indicates that an update is needed for performance; a **self-triggered** one computes the next transmission time from a model. Both reduce network load but need a minimum inter-event time, a watchdog, and acknowledgment/heartbeat logic for loss detection.

#### 6. Wireless and Mobile Architectures

Wireless links (WirelessHART, ISA100.11a, Wi-Fi, 5G) bring mobility and lower installation cost but add path-loss, fading, interference, and retransmission jitter. Common mitigations: redundant paths, channel hopping, link-quality monitoring with controller adaptation, and local fallback behavior for AGVs and mobile robots.

#### 7. Industry 4.0 Layered Reference

| Layer (ISA-95 / Purdue style) | Typical content | Latency tolerance |
| --- | --- | --- |
| Level 0-1: Sensors, actuators, drives | Field I/O, fast loops | Microseconds to milliseconds, deterministic |
| Level 2: Control (PLC, DCS, motion controller) | Regulatory and sequential control | Milliseconds |
| Level 3: Supervision (SCADA, MES) | Coordination, optimization, batch control | Seconds |
| Level 4+: Enterprise / cloud analytics | Planning, digital twin, fleet optimization | Seconds to hours |

The vertical integration trend (OPC UA information models, publish/subscribe, edge gateways) moves data across layers; **control loops should be assigned to the lowest layer that satisfies their latency and determinism requirements**.

### Industrial Network Technologies

| Technology | Medium access / mechanism | Determinism | Typical role |
| --- | --- | --- | --- |
| Modbus RTU/TCP | Master-slave request-response | Low for TCP; serial depends on polling | Legacy devices, simple monitoring |
| PROFIBUS DP | RS-485, master-slave with token passing among masters; up to 12 Mbit/s | Cyclic, deterministic by design | Factory and process I/O |
| CAN / CANopen | CSMA with bitwise priority arbitration; classical CAN up to 1 Mbit/s | Priority-based, bounded for the highest priority | Drives, mobile machines |
| EtherCAT | Master-slave, frame processed on the fly in each slave | High, sub-millisecond cycles possible | Motion control, fast I/O |
| PROFINET RT/IRT | Ethernet with real-time classes; IRT uses reserved time slots | RT: good; IRT: high | Factory automation, motion |
| EtherNet/IP (CIP) | UDP/IP producer-consumer | Moderate; depends on network design | Discrete manufacturing |
| TSN (IEEE 802.1 family) | Standard Ethernet with time-aware shaping (802.1Qbv), frame preemption (802.1Qbu with 802.3br), time sync (802.1AS), redundancy (802.1CB), configuration (802.1Qcc) | Bounded latency for scheduled traffic | Converged IT/OT networks |
| OPC UA PubSub | Publish/subscribe over UDP, Ethernet, TSN, or MQTT | Inherits transport | Interoperable controller-to-controller and controller-to-cloud |
| DDS | Data-centric publish/subscribe with QoS (deadline, reliability, history) | QoS-dependent | Robotics, distributed control |
| WirelessHART | TDMA with channel hopping, 10 ms time slots | Scheduled, moderate | Process monitoring, slow loops |
| 5G URLLC | Ultra-reliable low-latency service class; design targets of about 1 ms latency and very high reliability | Target-based, deployment-dependent | Mobile robots, wireless motion (emerging) |

[Inference] Achievable latency and reliability in a deployment depend on topology, load, configuration, and implementation, and must be validated by measurement rather than taken from nominal figures.

### Compensation and Co-Design Strategies

| Strategy | Mechanism | Typical limitation |
| --- | --- | --- |
| Timestamping and play-out buffer | Convert variable delay into a constant (larger) delay | Adds latency up to the worst-case bound |
| Delay-dependent gain scheduling | Adapt gains to measured delay | Needs delay measurement or estimate |
| State predictor / Smith-type predictor | Propagate the state over the known delay using the model | Needs accurate model and delay; sensitivity to mismatch can be significant |
| Model-based NCS | Local plant model runs between updates; network corrects it | Model quality, update policy |
| Robust design (LMI, small-gain, Lyapunov-Krasovskii) | Guarantee stability for a delay/loss range | Conservatism |
| Packet-based predictive control | Send predicted input sequences | Increased packet size, model dependence |
| Control-scheduling co-design | Optimize periods/priorities jointly with controller parameters | Complex optimization |
| Logical Execution Time (LET) | Fix input/output instants to deterministic points of the period | Latency fixed at one period |
| Redundancy | Parallel paths or duplicated frames (PRP, HSR, IEEE 802.1CB) | Cost, configuration |
| Hold-last-input / local fallback | Actuator behaves safely on missing data | Performance during outages |

### Security of Networked Control

Networked loops expose new failure and attack modes: **availability** (denial of service, jamming), **integrity** (false data injection, tampering), and **authenticity** (replay, spoofing). High-level defenses include authenticated and encrypted transport (for example OPC UA security modes), network segmentation into zones and conduits as described in IEC 62443, residual-based anomaly detection that compares measurements against model predictions, authenticated timestamps and sequence numbers, and a verified safe state for loss of communication.

### Diagrams

```mermaid
flowchart LR
    PL[Plant] --> S[Sensor node]
    S -->|"y_k, tau_sc"| NET{{Shared network}}
    NET -->|"y_k"| C[Controller node]
    C -->|"u_k, tau_ca"| NET
    NET -->|"u_k"| ACT[Actuator node, ZOH]
    ACT --> PL
    CLK[Time synchronization: gPTP / PTP] -.-> S
    CLK -.-> C
    CLK -.-> ACT
```

```mermaid
flowchart TD
    CLOUD["Cloud / enterprise: planning, analytics, digital twin"] -->|"slow setpoints, models"| EDGE["Edge: supervisory control, MPC, virtual PLC"]
    EDGE -->|"references, predicted input sequences"| PLC["Local controller / PLC"]
    PLC -->|"fast loop, deterministic network (TSN / EtherCAT / PROFINET)"| DRV["Drives, actuators, I/O"]
    DRV --> MACH[Machine / process]
    MACH -->|"measurements"| PLC
    PLC -->|"summarized state"| EDGE
    EDGE -->|"KPIs, events"| CLOUD
    PLC -. "local safe-state fallback on link loss" .-> DRV
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="sans-serif" font-size="12">
<title>Loop Delay Components (svg_diagram)</title>
<text x="350" y="20" text-anchor="middle" font-weight="bold">Loop Delay Components (svg_diagram)</text>
<g stroke="#333" fill="#eef3fb">
<rect x="20" y="110" width="90" height="50" />
<rect x="200" y="110" width="110" height="50" fill="#fff7e6" />
<rect x="400" y="110" width="110" height="50" />
<rect x="590" y="110" width="90" height="50" />
</g>
<g text-anchor="middle" fill="#222">
<text x="65" y="140">Sensor</text>
<text x="255" y="140">Network</text>
<text x="455" y="140">Controller</text>
<text x="635" y="140">Actuator</text>
</g>
<g stroke="#333" stroke-width="1.5" marker-end="url(#arrD)">
<line x1="110" y1="135" x2="200" y2="135" />
<line x1="310" y1="135" x2="400" y2="135" />
<line x1="510" y1="135" x2="590" y2="135" />
</g>
<text x="155" y="125" text-anchor="middle" fill="#444">sample</text>
<text x="355" y="125" text-anchor="middle" fill="#444">tau_sc</text>
<text x="550" y="125" text-anchor="middle" fill="#444">tau_c, tau_ca</text>
<line x1="200" y1="190" x2="680" y2="190" stroke="#d62728" stroke-width="2" />
<text x="440" y="212" text-anchor="middle" fill="#d62728">tau = tau_sc + tau_c + tau_ca (loop latency)</text>
<text x="350" y="245" text-anchor="middle" fill="#444">Each delay = transmission + propagation + queuing + processing.</text>
<text x="350" y="265" text-anchor="middle" fill="#444">Queuing is the dominant source of jitter on shared links.</text>
<text x="350" y="285" text-anchor="middle" fill="#888">Schematic illustration only.</text>
</svg>

### Implementation Example (Python)

Four numerical studies:

1. **Delay margin**: scalar unstable plant $\dot x = x+u$ with $u=-3x$ and a pure input delay; numerical bisection on the augmented discrete model versus the analytic margin $\tau^\star=\arccos(a/k)/\sqrt{k^2-a^2}$.
2. **Delay compensation**: plain feedback versus a state-predictor controller for a 0.6 s delay, including sensitivity to delay mismatch.
3. **Packet loss**: mean-square stability via the spectral radius of the second-moment operator, Monte Carlo verification, and the critical loss probability for a two-state unstable plant.
4. **Latency budget**: best-case and worst-case end-to-end latency for a three-hop Ethernet path with and without protection from interfering traffic.

**Example**

```python
import numpy as np
from scipy.linalg import solve_discrete_are

# ===== Demo 1 & 2: delay margin and predictor-based compensation (scalar unstable plant xdot = a x + b u) =====
a, b, kgain = 1.0, 1.0, 3.0                           # plant pole at +1, proportional feedback u = -k x

def loop_matrix(h, d_act, d_pred, kappa):
    """Closed loop of x_{k+1}=ad*x_k + c*u_{k-d_act}, u_k = -kappa*(predicted x_{k+d_pred}).
    State z=[x_k, u_{k-1}, ..., u_{k-D}], D=max(d_act,d_pred), d_act>=1. d_pred=0 -> plain feedback."""
    ad = np.exp(a * h); c = (ad - 1) / a * b; D = max(d_act, d_pred); M = np.zeros((D + 1, D + 1))
    M[0, 0] = ad; M[0, d_act] = c
    M[1, 0] = -kappa * ad ** d_pred
    for j in range(1, d_pred + 1): M[1, j] = -kappa * ad ** (j - 1) * c
    for i in range(2, D + 1): M[i, i - 1] = 1.0
    return M

rho = lambda M: max(abs(np.linalg.eigvals(M)))

h = 0.001
tau_star = np.arccos(a / kgain) / np.sqrt(kgain ** 2 - a ** 2)       # analytic delay margin of xdot = a x - k x(t - tau)
lo, hi = 1, 1000                                                      # bisection for last stable integer delay
while hi - lo > 1:
    mid = (lo + hi) // 2
    lo, hi = (mid, hi) if rho(loop_matrix(h, mid, 0, kgain)) < 1 else (lo, mid)
print("Demo 1: delay margin of u=-3x on xdot = x + u")
print(f"  analytic tau* = {tau_star:.4f} s ; numeric (h={h}s): last stable delay = {lo*h:.3f} s (d={lo}), first unstable = {hi*h:.3f} s")

h = 0.005; d = 120                                                    # 0.6 s delay > tau*
print("\nDemo 2: delay compensation by state prediction, delay = 0.6 s")
print(f"  plain feedback            : spectral radius = {rho(loop_matrix(h, d, 0, kgain)):.4f}")
print(f"  predictor (exact delay)   : spectral radius = {rho(loop_matrix(h, d, d, kgain)):.4f}")
for dm in (100, 110, 130, 140):
    print(f"  predictor, actual delay {dm*h:.3f}s (designed for {d*h:.3f}s): spectral radius = {rho(loop_matrix(h, dm, d, kgain)):.4f}")

# ===== Demo 3: mean-square stability under i.i.d. packet loss (zero input on loss) =====
print("\nDemo 3: packet loss")
a_s, b_s = 1.5, 1.0                                                  # scalar unstable plant x+ = 1.5 x + u
for k_s in (1.5, 1.0):                                                # deadbeat gain, and a gentler gain
    s_cl = (a_s - b_s * k_s) ** 2                                     # closed-loop factor when the packet arrives
    qstar = (1 - s_cl) / (a_s ** 2 - s_cl)                            # solves (1-q) s_cl + q a^2 = 1
    print(f"  k={k_s}: critical loss probability q* = {qstar:.4f}  (rho of E[A kron A] = (1-q)*{s_cl:.2f} + q*{a_s**2:.2f})")
k_s = 1.0; s_cl = (a_s - b_s * k_s) ** 2
rng = np.random.default_rng(0); runs, steps = 2_000_000, 10
for q in (0.2, 0.35, 0.5):
    r = (1 - q) * s_cl + q * a_s ** 2
    x = np.ones(runs)
    for _ in range(steps):
        lost = rng.random(runs) < q
        x = np.where(lost, a_s * x, (a_s - b_s * k_s) * x)
    print(f"  k=1.0, q={q:.2f}: rho = {r:.4f} ({'MS stable' if r < 1 else 'unstable'}); E[x_10^2]: Monte Carlo = {np.mean(x**2):.4g}, theory rho^10 = {r**steps:.4g}")

A = np.array([[1.2, 0.3], [0.0, 0.9]]); B = np.array([[0.0], [1.0]])
P = solve_discrete_are(A, B, np.eye(2), np.eye(1)); K = np.linalg.solve(np.eye(1) + B.T @ P @ B, B.T @ P @ A)
As = A - B @ K
Mq = lambda q: (1 - q) * np.kron(As, As) + q * np.kron(A, A)
lo, hi = 0.0, 1.0
for _ in range(60):
    mid = 0.5 * (lo + hi); lo, hi = (mid, hi) if rho(Mq(mid)) < 1 else (lo, mid)
print(f"  2-state unstable plant (LQR gain, zero input on loss): critical loss probability q* = {lo:.4f}, "
      f"rho(A kron A) with no feedback = {rho(np.kron(A, A)):.3f}")

# ===== Demo 4: end-to-end latency budget for a sensor -> controller -> actuator path =====
rate, hops = 100e6, 3
frame = lambda payload: (max(payload, 46) + 18 + 20) * 8 / rate       # header+FCS (18 B) + preamble/SFD+IFG (20 B)
t_ctl, t_max = frame(64), frame(1500)
t_proc, t_prop, t_compute = 5e-6, 0.5e-6, 100e-6                      # assumed per-hop switch latency, per-hop propagation, controller compute
best_hop = t_ctl + t_proc + t_prop; worst_hop = best_hop + t_max      # worst: one max-size frame already in transmission
best = 2 * hops * best_hop + t_compute; worst = 2 * hops * worst_hop + t_compute
print("\nDemo 4: latency budget (100 Mbit/s, 3 hops per direction, 64 B control frames, 1500 B interferer)")
print(f"  control frame time = {t_ctl*1e6:.2f} us, max frame time = {t_max*1e6:.2f} us")
print(f"  loop latency: best = {best*1e6:.1f} us, worst (no shaping) = {worst*1e6:.1f} us, jitter = {(worst-best)*1e6:.1f} us")
print(f"  share of a 1 ms control period: best = {best/1e-3:.1%}, worst = {worst/1e-3:.1%}")
```

**Output**

```text
Demo 1: delay margin of u=-3x on xdot = x + u
  analytic tau* = 0.4352 s ; numeric (h=0.001s): last stable delay = 0.434 s (d=434), first unstable = 0.435 s

Demo 2: delay compensation by state prediction, delay = 0.6 s
  plain feedback            : spectral radius = 1.0023
  predictor (exact delay)   : spectral radius = 0.9900
  predictor, actual delay 0.500s (designed for 0.600s): spectral radius = 0.9949
  predictor, actual delay 0.550s (designed for 0.600s): spectral radius = 0.9936
  predictor, actual delay 0.650s (designed for 0.600s): spectral radius = 0.9921
  predictor, actual delay 0.700s (designed for 0.600s): spectral radius = 0.9952

Demo 3: packet loss
  k=1.5: critical loss probability q* = 0.4444  (rho of E[A kron A] = (1-q)*0.00 + q*2.25)
  k=1.0: critical loss probability q* = 0.3750  (rho of E[A kron A] = (1-q)*0.25 + q*2.25)
  k=1.0, q=0.20: rho = 0.6500 (MS stable); E[x_10^2]: Monte Carlo = 0.01401, theory rho^10 = 0.01346
  k=1.0, q=0.35: rho = 0.9500 (MS stable); E[x_10^2]: Monte Carlo = 0.6013, theory rho^10 = 0.5987
  k=1.0, q=0.50: rho = 1.2500 (unstable); E[x_10^2]: Monte Carlo = 9.439, theory rho^10 = 9.313
  2-state unstable plant (LQR gain, zero input on loss): critical loss probability q* = 0.6576, rho(A kron A) with no feedback = 1.440

Demo 4: latency budget (100 Mbit/s, 3 hops per direction, 64 B control frames, 1500 B interferer)
  control frame time = 8.16 us, max frame time = 123.04 us
  loop latency: best = 182.0 us, worst (no shaping) = 920.2 us, jitter = 738.2 us
  share of a 1 ms control period: best = 18.2%, worst = 92.0%
```

**Key Points (interpretation)**

- **Demo 1**: the numerical delay margin (0.434 s stable, 0.435 s unstable) matches the analytic $\tau^\star=0.4352$ s; the small gap comes from the 1 ms sampling grid. A delay of about 0.44 s turns a stabilizing proportional gain into a destabilizing one for this plant.
- **Demo 2**: at 0.6 s the plain loop has a spectral radius of 1.0023 (unstable), while the predictor loop has 0.9900, which equals the delay-free closed-loop pole $e^{(a-k)h}$ at $h=0.005$; the predictor removes the delay from the characteristic equation. In this example the predictor stays stable for the tested mismatches of $\pm0.1$ s, but this is a property of this plant and gain, not a general guarantee: predictors for unstable plants can lose stability under delay mismatch, so mismatch must be checked per design.
- **Demo 3**: the second-moment spectral radius crosses 1 at the analytic loss thresholds (0.4444 for the deadbeat gain, 0.3750 for $k=1.0$). Monte Carlo with $2\times10^6$ runs agrees with $\rho^{10}$ within a few percent (the stable cases require many runs because the second moment is dominated by rare loss bursts). For the two-state example with LQR gain, the loop tolerates about 65.8% loss under the zero-input policy, versus an unstable open-loop second-moment radius of 1.44.
- **Demo 4**: under the stated assumptions (100 Mbit/s links, assumed 5 µs switch latency, 0.5 µs propagation, 100 µs compute), unprotected interference from one maximum-size frame per hop raises worst-case loop latency to about 92% of a 1 ms period and creates about 738 µs of jitter. Mechanisms that prevent such blocking (time-aware shaping with guard bands, frame preemption) remove most of that jitter; the numbers are from a simplified model and not measurements.
- All values are for the specific plants, gains, and parameters shown; changing them changes thresholds.

### Design Procedure

1. **Classify loops** by time constant, criticality, and safety function; assign fast and safety-related loops to local or deterministic-network execution.
2. **Choose the architecture** (direct, hierarchical, distributed, edge/cloud split) from the latency and availability requirements.
3. **Select network technology and topology**; define traffic classes (control, safety, diagnostic, best-effort) and prioritization.
4. **Build a latency and loss budget**: transmission, queuing, processing, computation, clock error; include worst-case interference and failure modes.
5. **Check stability**: delay margin, MATI, mean-square loss threshold, data-rate bound for the chosen loop rates and hold strategy.
6. **Select compensation**: buffering, predictor, model-based update, packet-based sequences, robust gains, redundancy.
7. **Co-design schedules and controllers**: periods, priorities, time slots, and controller parameters together.
8. **Define fallback behavior**: timeouts, safe states, degraded modes, reconnection logic.
9. **Secure the network**: segmentation, authentication, monitoring.
10. **Validate**: hardware-in-the-loop or network emulation with delay, jitter, loss injection; monitor loop latency, loss, and control performance in operation.

### Common Pitfalls

- **Designing the controller for the nominal delay only**: jitter and delay variation can destabilize a loop that is stable at the average delay.
- **Ignoring computation and processing delays**: they often rival network delay on edge or virtualized controllers.
- **Assuming losses are independent**: bursty loss (wireless interference, buffer overflow) is worse than Bernoulli loss at the same average rate.
- **Zero-input versus hold-last-input mismatch**: the choice changes both the model and the stability threshold, and may be unsafe for some actuators.
- **No sequence numbers or timestamps**: stale or reordered packets overwrite fresh data.
- **Unsynchronized clocks**: apparent delay and jitter errors corrupt timestamp-based compensation.
- **Over-trusting nominal protocol figures**: measured latency under load and failure scenarios is the relevant number.
- **Predictor sensitivity**: exact-delay predictors can be fragile for unstable or lightly damped plants.
- **Treating the network as an IT service**: control traffic needs reserved bandwidth and bounded latency; shared best-effort traffic can erode margins.
- **Single points of failure**: centralized controllers and unredundant links need explicit failover.

**Conclusion**

Networked control system architectures determine where control computation lives and how information moves between sensors, controllers, and actuators; the network then appears in the loop as delay, jitter, loss, quantization, and bandwidth limits. Quantitative stability tools (delay margins, mean-square loss thresholds, data-rate bounds, MATI) connect network properties to control performance, as the numerical studies showed: a delay of about 0.44 s breaks a proportional loop on a unit-pole plant, a predictor can restore stability when its model and delay are accurate, a loss probability above $1/a^2$ defeats even deadbeat control of a scalar unstable plant, and unprotected interference can consume most of a millisecond cycle. Practical designs layer deterministic local loops, TSN or industrial Ethernet for coordinated control, and edge or cloud services for supervisory tasks, backed by monitoring, redundancy, and security.

**Related Topics**

- Time-Sensitive Networking: time-aware shaper, frame preemption, and stream reservation configuration
- Control and scheduling co-design (periodic, event-triggered, and self-triggered)
- Distributed control: consensus, distributed MPC, and ADMM-based coordination
- Delay-dependent stability analysis with Lyapunov-Krasovskii functionals and LMIs
- Kalman filtering with intermittent observations
- Quantized and data-rate-limited control
- Networked predictive control and packet-based (sequence) control
- Wireless industrial control: WirelessHART, ISA100.11a, and 5G URLLC deployment
- OPC UA PubSub over TSN and DDS for control data exchange
- Cybersecurity for networked control: IEC 62443 zones and conduits, attack detection, and resilient control