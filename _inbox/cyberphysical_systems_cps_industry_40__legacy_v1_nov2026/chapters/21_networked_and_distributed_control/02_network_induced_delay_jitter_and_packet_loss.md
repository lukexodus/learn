## Network Induced Delay, Jitter, and Packet Loss


### Overview

In a **Networked Control System (NCS)**, the sensor, controller, and actuator exchange data over a shared communication network (industrial Ethernet, fieldbus, Wi-Fi, 5G, TSN) instead of dedicated point-to-point wiring. The network introduces three imperfections that a classical, ideal-channel control design does not account for:

- **Network-induced delay**: the time between a packet being produced at the source and being usable at the destination.
- **Jitter**: the variation of that delay from packet to packet (or from cycle to cycle).
- **Packet loss (dropout)**: a packet that never arrives, arrives corrupted, or arrives too late to be useful.

These effects degrade control performance (overshoot, oscillation, reduced bandwidth) and can destabilize the closed loop. In Cyber-Physical Systems and Industry 4.0 deployments (motion control, robot cells, process automation, remote operation), understanding them is a prerequisite for choosing a network technology, setting the sampling period, and designing a delay- and loss-aware controller.

**Key Points**

- Delay shifts the phase of the loop; jitter makes the effective loop time-varying; loss removes samples or control updates.
- The three effects are coupled: retransmission converts loss into extra delay and jitter, and a late packet is functionally a lost packet.
- Stability analysis must treat the loop as a time-delay, time-varying, or stochastic switched system rather than a fixed LTI system.
- Mitigation is two-sided: network-side (determinism, scheduling, redundancy) and control-side (prediction, buffering, robust or co-designed controllers).

---

### Networked Control Loop Structure

A typical NCS loop has two network traversals per cycle:

- **Sensor-to-controller delay** $\tau^{sc}_k$
- **Controller computation delay** $\tau^{c}_k$
- **Controller-to-actuator delay** $\tau^{ca}_k$

The total loop (sensor-to-actuator) delay at sample $k$ is:

$$\tau_k = \tau^{sc}_k + \tau^{c}_k + \tau^{ca}_k$$

```mermaid
flowchart LR
    P[Plant] -->|y| S[Sensor / Sampler]
    S -->|packet, delay tau_sc| N1((Network))
    N1 --> C[Controller]
    C -->|packet, delay tau_ca| N2((Network))
    N2 --> A[Actuator / Hold]
    A -->|u| P
    N1 -. loss .-> X1[dropped]
    N2 -. loss .-> X2[dropped]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" font-family="sans-serif" font-size="12">
<title>Loop Delay Decomposition (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="14" font-weight="bold">Loop Delay Decomposition (svg_diagram)</text>
<line x1="40" y1="200" x2="680" y2="200" stroke="#444" stroke-width="2" />
<text x="680" y="220" text-anchor="end">time</text>
<rect x="60" y="90" width="90" height="40" fill="#cfe8ff" stroke="#235" />
<text x="105" y="115" text-anchor="middle">Sample y_k</text>
<rect x="150" y="140" width="160" height="40" fill="#ffe0b3" stroke="#532" />
<text x="230" y="165" text-anchor="middle">tau_sc (network)</text>
<rect x="310" y="90" width="100" height="40" fill="#d6f5d6" stroke="#252" />
<text x="360" y="115" text-anchor="middle">tau_c (compute)</text>
<rect x="410" y="140" width="170" height="40" fill="#ffe0b3" stroke="#532" />
<text x="495" y="165" text-anchor="middle">tau_ca (network)</text>
<rect x="580" y="90" width="90" height="40" fill="#cfe8ff" stroke="#235" />
<text x="625" y="115" text-anchor="middle">Apply u_k</text>
<line x1="60" y1="60" x2="580" y2="60" stroke="#a00" stroke-width="1.5" marker-end="url(#a)" />
<text x="320" y="52" text-anchor="middle" fill="#a00">total loop delay tau_k = tau_sc + tau_c + tau_ca</text>
<text x="60" y="240">t = kh</text>
<text x="580" y="240">t = kh + tau_k</text>
</svg>

---

### Sources of Network-Induced Delay

Per-hop packet delay decomposes into four classical components, plus protocol-specific access delay:

$$d = d_{proc} + d_{queue} + d_{trans} + d_{prop} + d_{access}$$

| Component | Meaning | Typical behavior |
| --- | --- | --- |
| $d_{proc}$ | Header parsing, forwarding lookup, protocol stack, driver and OS scheduling | Microseconds in hardware switches; tens of µs to ms in software stacks |
| $d_{queue}$ | Waiting behind other packets in output queues | Variable; dominant jitter source under load |
| $d_{trans}$ | Serialization of the frame onto the link: $L/R$ | Deterministic for a given frame length $L$ and rate $R$ |
| $d_{prop}$ | Signal travel time: $D/v$ | Roughly 5 µs per km in copper or fiber ($v \approx 2\times10^{8}$ m/s) |
| $d_{access}$ | Waiting for the right to transmit (MAC layer) | Protocol dependent (see below) |

**Transmission delay and head-of-line blocking.** A maximum-size Ethernet frame (1500 byte payload, about 1538 bytes on the wire including preamble and inter-frame gap) takes about 123 µs at 100 Mbit/s and about 12 µs at 1 Gbit/s. A small, urgent control frame that arrives just after a large non-critical frame has started transmission must wait for it to finish (without frame preemption). This is a classical source of microsecond-scale jitter on converged networks.

**Store-and-forward switching.** Each store-and-forward switch receives the entire frame before forwarding, adding at least $L/R$ per hop plus internal switching latency. For $n$ hops the minimum latency grows approximately linearly in $n$.

**Queuing delay models.** For a single-server queue with arrival rate $\lambda$ and service rate $\mu$ (utilization $\rho=\lambda/\mu$):

$$W_{M/M/1} = \frac{1}{\mu-\lambda}, \qquad W^{q}_{M/D/1} = \frac{\rho}{2\mu(1-\rho)}$$

Both diverge as $\rho \to 1$, which is why industrial networks are usually engineered for low utilization or use traffic scheduling rather than relying on average load.

**MAC-layer access delay by technology**

- **CSMA/CD (legacy shared Ethernet)**: random backoff after collisions gives unbounded, non-deterministic delay. Full-duplex switched Ethernet removes collisions but not queuing.
- **CAN / CAN FD**: bitwise priority arbitration; the highest-priority message has bounded delay, lower priorities suffer blocking by higher-priority traffic plus one in-progress frame.
- **CSMA/CA (Wi-Fi)**: contention window and backoff, plus retransmissions at the link layer; delays vary strongly with channel load and interference.
- **TDMA / time-slotted (PROFINET IRT, TTEthernet, TSN time-aware shaper, WirelessHART, ISA100.11a)**: delay is determined by slot schedule, bounded and highly repeatable.
- **Polling / master-slave (Modbus, PROFIBUS, EtherCAT)**: delay is tied to the master cycle; EtherCAT processes frames on the fly, giving very low and repeatable latency.
- **Cellular (4G/5G)**: scheduling grants, HARQ retransmissions, handovers; 5G URLLC targets about 1 ms with very high reliability, but achieving it depends on configuration and deployment.

**Non-network contributions.** In practice, end-to-end delay also includes ADC and sampling alignment, controller task scheduling (OS jitter), serialization in application layers (e.g., OPC UA encoding), and actuator interface delay. Application-level delay is often larger than wire-level delay.

---

### Classification of Delay

- **Constant delay**: fixed $\tau$; can be absorbed into the plant model and compensated systematically.
- **Bounded time-varying delay**: $\tau_k \in [\tau_{min}, \tau_{max}]$; allows robust or worst-case analysis.
- **Random delay**: described by a probability distribution or a Markov chain over delay states.
- **Short delay**: $\tau_k < h$ (sampling period); at most one control update in transit.
- **Long delay**: $\tau_k > h$; multiple packets in flight, possible out-of-order arrival.
- **One-way vs round-trip**: one-way delay requires synchronized clocks to measure; round-trip delay can be measured with a single clock but hides asymmetry.

---

### Jitter

**Definition.** Jitter is the deviation of packet delay (or inter-arrival time) from its nominal or mean value. Several metrics are in use:

- **Peak-to-peak jitter**: $J_{pp} = d_{max} - d_{min}$
- **Standard deviation of delay**: $\sigma_d = \sqrt{\frac{1}{N}\sum_{k}(d_k-\bar d)^2}$
- **Cycle (period) jitter**: $e_k = (t_{k}-t_{k-1}) - h$, deviation of the actual period from the nominal period $h$.
- **RFC 3550 interarrival jitter estimator**, a running smoothed estimate. With send timestamps $S_i$ and receive timestamps $R_i$:

$$D(i-1,i) = (R_i - R_{i-1}) - (S_i - S_{i-1}), \qquad J_i = J_{i-1} + \frac{|D(i-1,i)| - J_{i-1}}{16}$$

**Causes of jitter**

- Queuing variation from cross-traffic and head-of-line blocking
- Contention and backoff on shared media
- Operating system scheduling latency and interrupt handling
- Wireless fading, interference, and link-layer retransmissions
- Clock drift and imperfect synchronization between nodes
- Garbage collection or non-real-time application stacks

**Effect on control.** Jitter converts a fixed-period loop into one with time-varying sampling and delay. A controller designed assuming constant $h$ and $\tau$ sees varying effective gains and phase lag. Jitter in sampling instants also injects an error roughly proportional to the signal slope:

$$\varepsilon \approx \dot y(t)\,\Delta t$$

where $\Delta t$ is the sampling-time error, which matters for fast-moving signals (e.g., servo position, current loops).

**Mitigation**

- **De-jitter (playout) buffer**: hold every packet until a fixed deadline $\tau_{buf} \ge \tau_{max}$, converting variable delay into a constant (larger) delay. Trades latency for determinism.
- **Time-triggered communication**: transmit and sample according to a global schedule.
- **Clock synchronization**: IEEE 1588 PTP or IEEE 802.1AS (gPTP) provide sub-microsecond alignment when hardware timestamping is used (achievable accuracy depends on hardware and topology).
- **Traffic prioritization and shaping**: VLAN priority (IEEE 802.1p), time-aware shaper (IEEE 802.1Qbv), frame preemption (IEEE 802.1Qbu/802.3br).
- **Real-time OS and kernel tuning**: PREEMPT_RT, CPU isolation, fixed-priority scheduling for the control task and network thread.

---

### Packet Loss

**Causes**

- **Congestion**: buffer overflow at switches and routers
- **Bit errors**: noise, EMI near drives and welders (frame fails CRC and is discarded)
- **Collisions** on shared media
- **Wireless impairments**: fading, shadowing, interference, handover
- **Late arrival**: packets that miss the control deadline are treated as lost by many controllers
- **Software issues**: socket buffer overruns, task overload

**Loss models**

- **Bernoulli (i.i.d.)**: each packet is lost independently with probability $p$. Simple, widely used in analysis.
- **Gilbert-Elliott (two-state Markov)**: a Good state and a Bad state with transition probabilities $P_{GB}$ and $P_{BG}$, and per-state loss probabilities $k$ (Good) and $h$ (Bad). The stationary probabilities and average loss are:

$$\pi_B = \frac{P_{GB}}{P_{GB}+P_{BG}}, \quad \pi_G = 1-\pi_B, \quad \bar p = \pi_G k + \pi_B h$$

In the simplest variant ($k=0$, $h=1$) the mean burst length is $1/P_{BG}$. Bursty loss is usually more harmful to control than i.i.d. loss with the same average rate.

- **Deterministic or $(m,K)$-firm models**: at most $m$ losses in any window of $K$ consecutive packets, matching weakly-hard real-time guarantees.

**Retransmission trade-off.** Reliable transport converts loss into delay:

- With per-attempt loss probability $p$, the expected number of transmissions is $1/(1-p)$.
- With at most $n$ retransmissions, the residual loss probability is $p^{n+1}$.
- Each retransmission adds at least one round-trip or timeout interval, so delay and jitter grow with $p$.

For control data this is often undesirable: a retransmitted old sample can be less useful than waiting for the next fresh sample. Hence cyclic real-time protocols typically use UDP-like or raw Ethernet transport with no retransmission, whereas configuration and diagnostics use reliable transport such as TCP.

**Redundancy-based reliability.** Parallel Redundancy Protocol (PRP), High-availability Seamless Redundancy (HSR), and IEEE 802.1CB Frame Replication and Elimination for Reliability (FRER) send duplicates over disjoint paths, so that a single path failure causes no loss and no recovery delay.

---

### Impact on Control Performance and Stability

#### Delay in the continuous-time loop

For a plant $\dot x = Ax + Bu$ with feedback $u(t)=-Kx(t-\tau)$, the closed loop becomes a delay-differential equation, with characteristic equation containing $e^{-s\tau}$ (infinitely many roots).

**Scalar example.** Consider $\dot x(t) = -c\,x(t-\tau)$ with $c>0$. The system is asymptotically stable if and only if:

$$c\,\tau < \frac{\pi}{2}$$

Increasing either the gain or the delay eventually produces oscillation and then instability.

**Delay margin from frequency response.** For a loop with gain crossover frequency $\omega_c$ and phase margin $PM$ (in radians), a pure delay adds phase lag $\omega_c\tau$, so the loop remains stable for:

$$\tau < \tau_{max} = \frac{PM}{\omega_c}$$

This explains why high-bandwidth loops tolerate far less delay than slow ones.

#### Sampled-data model with short delay ($\tau_k<h$)

With zero-order hold and sampling period $h$:

$$x_{k+1} = \Phi\,x_k + \Gamma_0(\tau_k)\,u_k + \Gamma_1(\tau_k)\,u_{k-1}$$



$$\Phi=e^{Ah},\quad \Gamma_0(\tau)=\int_0^{h-\tau}e^{As}ds\,B,\quad \Gamma_1(\tau)=e^{A(h-\tau)}\int_0^{\tau}e^{As}ds\,B$$

Augmenting the state with the previous input, $z_k=[x_k^T\ u_{k-1}^T]^T$:

$$z_{k+1} = \begin{bmatrix}\Phi & \Gamma_1(\tau_k)\\ 0 & 0\end{bmatrix} z_k + \begin{bmatrix}\Gamma_0(\tau_k)\\ I\end{bmatrix} u_k$$

When $\tau_k$ varies, the closed-loop matrix is time-varying, so stability analysis uses tools such as common or parameter-dependent Lyapunov functions, switched-system analysis, or Linear Matrix Inequalities (LMIs).

#### Packet loss as a stochastic switched system

Let $\gamma_k\in\{0,1\}$ indicate whether the control packet arrived (with $P(\gamma_k=0)=p$). With a "zero input on loss" policy:

$$x_{k+1} = A x_k + \gamma_k B u_k$$

**Scalar illustration.** For $x_{k+1}=a x_k + \gamma_k u_k$ with feedback $u_k=-L x_k$:

$$x_{k+1} = (a-\gamma_k L)\,x_k$$

Mean-square stability requires $E[(a-\gamma_k L)^2]<1$, i.e.:

$$p\,a^2 + (1-p)(a-L)^2 < 1$$

The left side is minimized at $L=a$, giving the condition $p\,a^2<1$, so an unstable scalar plant ($|a|>1$) can be mean-square stabilized only if:

$$p < \frac{1}{a^2}$$

The faster the unstable dynamics, the lower the tolerable loss rate. This is consistent with the known critical-arrival-probability results for intermittent observations (Sinopoli et al.), where the scalar threshold has the same form.

For **correlated (bursty) loss** the appropriate model is a **Markov Jump Linear System (MJLS)**, with mode transition matrix derived from the loss/delay Markov chain; mean-square stability is then checked by coupled Lyapunov or LMI conditions. Delay can likewise be modeled as a Markov chain over delay states (Nilsson's formulation).

---

### Compensation and Mitigation Strategies

#### Control-side techniques

| Technique | Idea | Notes |
| --- | --- | --- |
| **Smith predictor** | Uses a plant model to predict the undelayed output and removes the delay from the characteristic equation (for the nominal model) | Sensitive to model mismatch; helps most with constant, known delay |
| **State predictor / observer** | Propagate the last received state forward by the known or estimated delay | Requires timestamps to know the delay |
| **Timestamping** | Each packet carries its sampling time so the controller knows its age | Needs synchronized clocks |
| **Hold-last-input vs zero-input** | Policy applied by the actuator on loss | Hold-last is usually better for slow dynamics; zero input may be safer for some unstable or safety-critical plants |
| **Packet-based (predictive) control** | Controller sends a sequence of $N$ future control inputs in one packet; the actuator buffer plays the next one on loss | Trades bandwidth for loss robustness |
| **Delay-dependent robust control ($H_\infty$, LMI)** | Design with $\tau_{max}$ and a loss bound as constraints | Conservative but with guarantees |
| **Gain scheduling on measured delay** | Adapt gains using measured or estimated delay | Requires reliable delay measurement |
| **Event-triggered / self-triggered control** | Transmit only when needed | Reduces load and hence queuing delay and loss |
| **Buffering to a constant delay** | Equalize variable delay up to $\tau_{max}$ | Simplifies design but adds latency |
| **Sampling period co-design** | Choose $h$ considering network load: smaller $h$ means more traffic and potentially more delay and loss | Control performance versus network performance trade-off |

#### Network-side techniques

- **Time-Sensitive Networking (TSN)**:
  - IEEE 802.1AS: time synchronization
  - IEEE 802.1Qbv: time-aware shaper (scheduled gates per traffic class)
  - IEEE 802.1Qbu / 802.3br: frame preemption
  - IEEE 802.1Qav: credit-based shaper
  - IEEE 802.1CB: frame replication and elimination
- **Deterministic industrial Ethernet**: PROFINET IRT, EtherCAT, POWERLINK, SERCOS III, CC-Link IE TSN.
- **OPC UA PubSub over TSN** for vendor-neutral deterministic publish/subscribe.
- **Deterministic Networking (DetNet, IETF)** for routed (layer 3) deterministic flows.
- **5G URLLC** with configured grants and network slicing for wireless control (performance depends on deployment and configuration).
- **Network engineering**: segmentation with VLANs, low utilization targets, short topologies (fewer hops), QoS marking, shielded cabling to reduce bit errors, redundancy rings (MRP, RSTP) with known recovery time.

---

### Typical Requirements by Application

The following values are approximate, order-of-magnitude figures that vary by standard, vendor, and use case:

| Application | Cycle time | Jitter tolerance | Loss tolerance |
| --- | --- | --- | --- |
| High-performance motion control (servo drives) | about 31 µs to 1 ms | sub-microsecond to about 1 µs | Essentially none per cycle |
| Robot cell / PLC-to-drive control | about 1 to 10 ms | tens of µs to about 1 ms | Very low; a few consecutive losses at most |
| PLC-to-PLC coordination | about 10 to 100 ms | ms scale | Low |
| Process automation (flow, temperature, pressure) | about 100 ms to seconds | tens of ms | Moderate |
| Remote monitoring and supervisory data | seconds or more | Not critical | Tolerant (data can be retransmitted) |

---

### Measurement and Characterization

- **Ping / ICMP echo**: coarse round-trip time; not representative of real-time traffic and affected by OS stack latency.
- **Hardware timestamping** (NIC or switch PHY level) with PTP: required for sub-microsecond one-way measurements.
- **Packet capture (Wireshark, tcpdump)**: inter-arrival analysis, sequence-number gap detection for loss.
- **Traffic generators**: iperf3 (throughput, UDP jitter, loss), TSN-capable testers for scheduled traffic.
- **Real-time latency tools**: `cyclictest` for OS scheduling latency on the end nodes.
- **Application-level logging**: log send timestamp, receive timestamp, and sequence number inside the control application to measure what the loop actually experiences.

**Best practice**: measure under realistic and worst-case load (background traffic, all nodes active), report percentiles (e.g., 99th, 99.999th) and maximum, not only the mean.

---

### Example

#### Jitter estimation (RFC 3550 style) and loss detection

```python
def analyze(packets):
    """packets: list of (seq, send_ts, recv_ts) in arrival order; times in seconds."""
    J = 0.0
    prev = None
    seen = set()
    for seq, s, r in packets:
        seen.add(seq)
        if prev is not None:
            D = (r - prev[1]) - (s - prev[0])
            J += (abs(D) - J) / 16.0
        prev = (s, r)
    first, last = min(seen), max(seen)
    expected = last - first + 1
    lost = expected - len(seen)
    return {"jitter_s": J, "loss_ratio": lost / expected}
```

#### Gilbert-Elliott loss generator

```python
import random

def gilbert_elliott(n, p_gb=0.02, p_bg=0.3, loss_good=0.0, loss_bad=1.0, seed=1):
    rng = random.Random(seed)
    state_bad = False
    lost = []
    for _ in range(n):
        if state_bad:
            state_bad = rng.random() >= p_bg      # stay bad with prob 1 - p_bg
        else:
            state_bad = rng.random() < p_gb       # go bad with prob p_gb
        p = loss_bad if state_bad else loss_good
        lost.append(rng.random() < p)
    return lost
```

#### Closed-loop simulation with delay and loss

A scalar unstable plant $x_{k+1}=a x_k + u_{applied}+w_k$ is controlled over a lossy, delayed network. The actuator applies the newest packet that has arrived and either holds the last value or applies zero when nothing new arrives.

```python
import numpy as np

def simulate(a=1.2, L=1.0, p_loss=0.1, max_delay=2, hold=True,
             N=200, trials=500, seed=0):
    rng = np.random.default_rng(seed)
    ms = []
    for _ in range(trials):
        x, u_app, latest = 1.0, 0.0, -1
        arrivals = {}                       # arrival_step -> [(gen_step, u)]
        for k in range(N):
            u = -L * x                      # controller acts on measurement x_k
            if rng.random() >= p_loss:      # packet survives
                d = int(rng.integers(0, max_delay + 1))
                arrivals.setdefault(k + d, []).append((k, u))
            fresh = False
            for g, uu in arrivals.pop(k, []):
                if g > latest:              # discard out-of-order older packets
                    latest, u_app, fresh = g, uu, True
            if not fresh and not hold:
                u_app = 0.0                 # zero-input policy
            x = a * x + u_app + 0.01 * rng.standard_normal()
        ms.append(x * x)
    return float(np.mean(ms))

for p in (0.0, 0.1, 0.3):
    print(p, simulate(p_loss=p))
```

**Output**

The printed mean-square state grows as `p_loss` and `max_delay` increase. For this unstable plant there is a loss/delay level beyond which the mean-square value diverges rather than settling near the noise floor. Exact numbers depend on `a`, `L`, the random seed, and the delay distribution, so values will vary between runs and parameter choices. Comparing `hold=True` and `hold=False` shows how the actuator policy changes the tolerable loss rate.

---

### Design Workflow

1. Identify the loop's required bandwidth, phase margin, and sampling period $h$.
2. Compute the delay margin $\tau_{max}=PM/\omega_c$ (or the LMI-based bound for the discrete model) to obtain the delay budget.
3. Budget the delay: sensor/ADC, stack, network (per hop), controller, actuator interface.
4. Select the network technology and topology (deterministic scheduling if the budget is tight).
5. Measure delay, jitter, and loss under worst-case load; compare with the budget.
6. Choose the compensation strategy (buffering, prediction, loss policy, packet-based control).
7. Validate by co-simulation of control and network (e.g., with network simulators such as ns-3 or OMNeT++ coupled to a control model) and by hardware-in-the-loop tests.
8. Define safe-state behavior when delay or loss exceeds the assumed bounds (watchdogs, fail-safe actuator states).

---

### Common Pitfalls

- Designing the controller with the mean delay and ignoring the worst case.
- Treating retransmission as free: it hides loss but inflates delay and jitter.
- Measuring only wire-level latency while OS and application stack delays dominate.
- Assuming loss is i.i.d. when real channels (especially wireless) are bursty.
- Ignoring clock offset when computing one-way delay.
- Treating late packets as delivered; for control, a stale sample may be worse than a held one.
- Overloading the network by choosing an unnecessarily small sampling period.

---

### Conclusion

Network-induced delay, jitter, and packet loss are the defining non-idealities of networked control. Delay reduces phase margin, jitter makes the loop time-varying, and loss removes information; together with retransmission interplay they determine whether a distributed loop is stable and performs adequately. Robust deployment combines quantitative delay and loss budgets, deterministic or well-engineered networks (TSN, industrial Ethernet, redundancy), precise measurement under worst-case conditions, and control strategies designed explicitly for imperfect channels.

**Related Topics**

- Time-Sensitive Networking (TSN) scheduling and time-aware shaper configuration
- Time synchronization with IEEE 1588 PTP and IEEE 802.1AS
- Stability analysis of time-delay systems (Lyapunov-Krasovskii functionals, LMIs)
- Markov Jump Linear Systems for networked control
- Smith predictor and predictive networked control design
- Event-triggered and self-triggered control
- Co-simulation of control and network (ns-3, OMNeT++, Modelica)
- 5G URLLC and wireless industrial control
- Redundancy protocols (PRP, HSR, FRER) and fail-safe behavior