## Distributed Estimation and Sensor Networks


### Overview

A **sensor network** is a set of spatially distributed nodes, each with sensing, computation, and communication capability, that jointly observe a physical process (a machine, a plant, a fleet of vehicles, an environment). **Distributed estimation** is the problem of letting every node (or a designated subset) compute an accurate estimate of a common quantity, such as a state, parameter, or target track, using its own measurements and information exchanged only with neighboring nodes, without a central fusion center.

In Cyber-Physical Systems and Industry 4.0, this arises in condition monitoring and predictive maintenance, indoor localization and tracking, distributed state estimation for power grids, soft sensing across process units, multi-robot perception, and digital-twin synchronization. Distribution is motivated by scalability, robustness to node and link failure, limited bandwidth and energy, latency requirements, and data ownership.

**Key Points**

- The central idea is that **information is additive**: in the information (inverse-covariance) form of the Kalman filter, each sensor contributes a term that is simply summed. Distributed algorithms approximate this sum using consensus, diffusion, or covariance intersection.
- The target is to approach the performance of a **centralized estimator** (and ultimately the Cramér-Rao bound) using only neighbor communication.
- Estimates from different nodes are correlated through common process noise and shared measurements; ignoring this causes **inconsistent** (over-confident) estimates. Covariance intersection fuses estimates safely without knowing the correlations.
- **Collective observability** (the system is observable from all sensors together, though not necessarily from each one) and **network connectivity** are the basic conditions for distributed estimation to work.
- Network imperfections (delay, loss, limited bandwidth, asynchrony, node failure, malicious data) are part of the estimator design.

---

### Sensor Network Fundamentals

#### Node architecture

A node typically contains a sensing unit (transducer and analog-to-digital converter), a processing unit (microcontroller or edge processor), a communication unit (radio or wired interface), a power unit (battery, harvesting, or mains), and optionally actuation. Energy, memory, and processing are limited in battery-powered nodes, which makes communication-efficient and computation-light algorithms essential.

#### Topologies and communication technologies

| Topology | Description | Typical use |
| --- | --- | --- |
| Star | All nodes talk to one gateway | Simple deployments, low latency, single point of failure |
| Tree / cluster-tree | Hierarchy with cluster heads aggregating data | Energy-efficient aggregation |
| Mesh | Multi-hop links among peers | Robust industrial wireless, distributed algorithms |
| Ad hoc / mobile | Time-varying links among mobile nodes | Robot and vehicle networks |

Technologies include IEEE 802.15.4 (basis of Zigbee, WirelessHART, ISA100.11a with time-slotted channel hopping), Bluetooth Low Energy, Wi-Fi, LoRaWAN for long-range low-rate links, 5G (including massive machine-type communication), ultra-wideband for ranging and localization, and wired industrial Ethernet with Time-Sensitive Networking for deterministic latency.

#### Constraints that shape algorithm design

- **Energy**: radio transmission usually dominates consumption. A common first-order radio model gives transmit energy $E_{TX}(k,d)=kE_{elec}+k\,\varepsilon_{amp}\,d^{\gamma}$ and receive energy $E_{RX}(k)=kE_{elec}$ for $k$ bits over distance $d$ with path-loss exponent $\gamma\ge2$, which shows why reducing message size and range matters.
- **Bandwidth and latency**: low data rates and shared channels limit the number and size of messages.
- **Unreliable links**: loss, interference, and variable delay.
- **Clocks**: each node's clock drifts, so measurements need synchronization or timestamp correction.
- **Heterogeneity**: different sensor types, accuracy, sampling rates, and fault behavior.

---

### Estimation Foundations

#### System and measurement model

For a linear process observed by $N$ sensors:

$$x_{k+1}=Ax_k+w_k,\quad w_k\sim\mathcal N(0,Q);\qquad z_{i,k}=H_ix_k+v_{i,k},\quad v_{i,k}\sim\mathcal N(0,R_i)$$

where $x_k\in\mathbb R^n$ is the state, $z_{i,k}$ the measurement of node $i$, and the noises are independent. The model is **collectively observable** if $(A,\,[H_1^T\cdots H_N^T]^T)$ is observable, even if each pair $(A,H_i)$ is not.

#### Centralized Kalman filter and information form

The Kalman filter propagates the estimate $\hat x$ and covariance $P$. In **information form**, with information matrix $Y=P^{-1}$ and information vector $y=Y\hat x$:

$$\text{Prediction: }\ Y_{k|k-1}=\big(AY_{k-1|k-1}^{-1}A^T+Q\big)^{-1},\qquad y_{k|k-1}=Y_{k|k-1}A\,Y_{k-1|k-1}^{-1}y_{k-1|k-1}$$



$$\text{Update: }\ Y_{k|k}=Y_{k|k-1}+\sum_{i=1}^NH_i^TR_i^{-1}H_i,\qquad y_{k|k}=y_{k|k-1}+\sum_{i=1}^NH_i^TR_i^{-1}z_{i,k}$$

The update is a **sum over sensors**, so a distributed algorithm needs each node to obtain (an approximation of) the two sums $\sum_iS_i$ with $S_i=H_i^TR_i^{-1}H_i$ and $\sum_iu_i$ with $u_i=H_i^TR_i^{-1}z_{i,k}$.

For static parameter estimation, the same additivity gives the weighted least-squares estimate $\hat\theta=\big(\sum_iH_i^TR_i^{-1}H_i\big)^{-1}\sum_iH_i^TR_i^{-1}z_i$, whose error covariance equals the inverse of the summed Fisher information, which is also the Cramér-Rao bound for the Gaussian linear case.

#### Consensus refresher

In **average consensus**, each node repeatedly replaces its value with a weighted average of its neighbors' values, $\xi^{l+1}=W\xi^{l}$ with a doubly stochastic weight matrix $W$ consistent with the graph (for example, Metropolis weights $w_{ij}=1/(1+\max(d_i,d_j))$). For a connected undirected graph, all nodes converge to the network average at a rate set by the second-largest eigenvalue modulus of $W$. Multiplying the converged average by $N$ gives the sum.

---

### Architectures

| Architecture | Who fuses | Communication | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| Centralized | One fusion center | All measurements to the center | Optimal estimate | Single point of failure, bandwidth bottleneck, latency |
| Hierarchical / clustered | Cluster heads then a root | Two-level aggregation | Reduced traffic, energy-efficient | Cluster-head failure, added latency |
| Decentralized (all-to-all) | Every node | Broadcast to everyone | Each node has full information | Does not scale in links |
| Distributed (neighbor-only) | Every node using neighbors | Local exchange | Scalable, robust, no center | Approximate, needs iterations or consistency-safe fusion |

```mermaid
flowchart TD
    D[Distributed estimation] --> K[Kalman-type filters]
    D --> O[Consensus observers]
    D --> M[Optimization-based: MHE, ADMM]
    D --> B[Bayesian: particle filters, track fusion]
    D --> P[Parameter estimation: diffusion LMS]
    K --> K1[Consensus on measurements]
    K --> K2[Consensus on information / covariance intersection]
    K --> K3[Kalman-consensus filter]
    K --> K4[Diffusion Kalman filter]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 320" width="600" height="320" font-family="sans-serif" font-size="12">
<title>Sensor Network with Distributed Fusion (svg_diagram)</title>
<text x="300" y="22" text-anchor="middle" font-size="14" font-weight="bold">Sensor Network with Distributed Fusion (svg_diagram)</text>
<circle cx="300" cy="150" r="22" fill="#ffe0b3" stroke="#532" stroke-width="2" />
<text x="300" y="154" text-anchor="middle">target x</text>
<g stroke="#555" stroke-width="2">
<line x1="120" y1="90" x2="240" y2="60" />
<line x1="240" y1="60" x2="400" y2="60" />
<line x1="400" y1="60" x2="500" y2="110" />
<line x1="500" y1="110" x2="500" y2="220" />
<line x1="500" y1="220" x2="380" y2="270" />
<line x1="380" y1="270" x2="220" y2="270" />
<line x1="220" y1="270" x2="110" y2="210" />
<line x1="110" y1="210" x2="120" y2="90" />
<line x1="240" y1="60" x2="380" y2="270" stroke-dasharray="6,4" />
</g>
<g stroke="#a00" stroke-width="1.5" stroke-dasharray="3,3">
<line x1="240" y1="60" x2="288" y2="135" />
<line x1="400" y1="60" x2="312" y2="135" />
<line x1="500" y1="220" x2="320" y2="165" />
</g>
<g fill="#d6f5d6" stroke="#252" stroke-width="2">
<circle cx="240" cy="60" r="16" />
<circle cx="400" cy="60" r="16" />
<circle cx="500" cy="220" r="16" />
</g>
<g fill="#cfe8ff" stroke="#235" stroke-width="2">
<circle cx="120" cy="90" r="16" />
<circle cx="500" cy="110" r="16" />
<circle cx="380" cy="270" r="16" />
<circle cx="220" cy="270" r="16" />
<circle cx="110" cy="210" r="16" />
</g>
<text x="20" y="302" fill="#252">green: nodes that measure the target</text>
<text x="270" y="302" fill="#235">blue: relay and fusion nodes</text>
<text x="440" y="302" fill="#555">solid: communication links</text>
<text x="440" y="316" fill="#a00">dotted red: sensing</text>
</svg>

---

### Distributed Estimation Algorithms

#### 1. Consensus on measurements (information sums by consensus)

Each node forms local contributions $u_i=H_i^TR_i^{-1}z_{i,k}$ and $S_i=H_i^TR_i^{-1}H_i$, runs $L$ consensus iterations on $(u_i,S_i)$ to approximate their network averages $\bar u,\bar S$, and then runs the information filter with $N\bar u$ and $N\bar S$:

$$Y_i^{k|k}=Y_i^{k|k-1}+N\bar S_i^{(L)},\qquad y_i^{k|k}=y_i^{k|k-1}+N\bar u_i^{(L)}$$

As $L\to\infty$ every node reproduces the centralized filter. With finite $L$, nodes only approximately agree and the approximation error can break consistency or stability; $N$ must be known or estimated (for example by a counting consensus).

#### 2. Consensus on information and covariance intersection

Instead of exchanging raw measurements, each node performs a local Kalman update with its own data and then **fuses** its information pair $(Y_i,y_i)$ with those of its neighbors using weights $\pi_{ij}\ge0$, $\sum_j\pi_{ij}=1$ over the closed neighborhood:

$$Y_i^{f}=\sum_{j\in\mathcal N_i\cup\{i\}}\pi_{ij}Y_j,\qquad y_i^{f}=\sum_{j\in\mathcal N_i\cup\{i\}}\pi_{ij}y_j$$

This is the multi-node form of **covariance intersection (CI)**. For two estimates $(\hat x_a,P_a)$ and $(\hat x_b,P_b)$ with unknown cross-correlation, CI computes

$$P_c^{-1}=\omega P_a^{-1}+(1-\omega)P_b^{-1},\qquad P_c^{-1}\hat x_c=\omega P_a^{-1}\hat x_a+(1-\omega)P_b^{-1}\hat x_b,\quad \omega\in[0,1]$$

with $\omega$ often chosen to minimize the trace or determinant of $P_c$. The key property is **consistency**: the fused covariance is never over-confident, whatever the (unknown) correlation between the two estimates. Consensus-on-information filters built on this idea are known to be stable under collective observability and a connected network, and they avoid the "double counting" of shared information, at the price of conservative (larger) covariances than the centralized filter.

**Why naive averaging of estimates fails.** If two nodes both incorporated the same earlier measurement or are driven by the same process noise, treating their estimates as independent and fusing them by the standard Kalman fusion formula reduces the covariance too much. Repeated across iterations ("rumor propagation") this produces estimates that are confidently wrong. CI and information-weighted consensus avoid this.

#### 3. Kalman-consensus and diffusion filters

- **Kalman-consensus filter (KCF)**: each node runs a local Kalman filter that incorporates the measurements of its neighbors (as in the information update above restricted to the neighborhood) and adds a **consensus term** pulling its estimate toward its neighbors' estimates, $\hat x_i\leftarrow\hat x_i+\gamma\,P_i\sum_{j\in\mathcal N_i}(\hat x_j-\hat x_i)$, where the gain depends on the local covariance. Convergence of estimation error requires collective observability and connectivity, and the choice of $\gamma$ matters.
- **Diffusion Kalman filter** (adapt-then-combine): first each node adapts using its local (and neighbor) measurements, $\psi_i=\hat x_i^-+K_i(z_i-H_i\hat x_i^-)$, then combines the intermediate estimates $\hat x_i=\sum_ja_{ji}\psi_j$ with nonnegative weights. It needs only one exchange of estimates per step, which makes it communication-light.

#### 4. Distributed observers with consensus

A deterministic alternative uses Luenberger-type observers with a consensus coupling term:

$$\hat x_i^{k+1}=A\Big[\hat x_i^k+\sum_jw_{ij}(\hat x_j^k-\hat x_i^k)\Big]+L_i\big(z_i^k-H_i\hat x_i^k\big)$$

The stacked estimation error evolves linearly, and stability is achieved by choosing gains $L_i$ and consensus weights so that the stacked error matrix is Schur (all eigenvalues inside the unit circle); this can be done by LMI design. Collective observability and connectivity are necessary conditions, but not sufficient on their own: gains must be designed jointly (for instance via the observability decomposition of each node and information exchange for the unobservable parts).

#### 5. Optimization-based estimation

- **Distributed moving-horizon estimation (MHE)** solves a finite-window least-squares problem with constraints (physical bounds, nonnegativity), splitting it across nodes with ADMM or dual decomposition. It handles constraints and nonlinearity better than Kalman filters at a higher computational cost.
- **Distributed state estimation in power systems** partitions the grid into areas, each running a local weighted-least-squares estimator and coordinating through boundary variables (iterative ADMM or a two-level scheme).

#### 6. Bayesian and nonlinear methods

- **Distributed particle filters** exchange particle sets, weighted samples, or Gaussian-mixture summaries; communication cost grows with the number of particles unless compressed.
- **Track-to-track fusion** combines local tracks of multiple targets, using CI or information-matrix fusion with corrections for common process noise.
- **Distributed extended and unscented Kalman filters** apply the information-form ideas to linearized or sigma-point models, with the usual caveats about linearization error.
- **Set-membership estimators** maintain bounded sets instead of covariances (useful with bounded noise and for fusion without probabilistic assumptions).

#### 7. Distributed parameter estimation: adaptive networks

For estimating a common parameter vector $w^\ast$ from streaming data $(d_i(k),u_i(k))$ with $d_i=u_iw^\ast+v_i$, the **diffusion LMS** (adapt-then-combine) algorithm is:

$$\psi_i=w_i+\mu\,u_i^T\big(d_i-u_iw_i\big),\qquad w_i=\sum_{j}a_{ji}\psi_j$$

It combines local stochastic-gradient adaptation with neighbor averaging and tracks slowly varying parameters, with a mean-square performance that improves with network size relative to isolated nodes.

---

### Network Imperfections and Their Treatment

| Imperfection | Effect on estimation | Typical remedy |
| --- | --- | --- |
| Measurement delay and out-of-order arrival | Stale information used as current | Timestamps, buffering and re-computation (retrodiction), out-of-sequence measurement algorithms |
| Packet loss | Missing updates | Predict-only steps at the affected node; Kalman filtering with intermittent observations (error covariance bounded only if the arrival probability exceeds a threshold that depends on the unstable dynamics) |
| Limited bandwidth | Cannot send full information | Quantization, sending only innovations, reduced-order messages, sparse updates |
| Asynchronous sampling and clocks | Misaligned data | Time synchronization, interpolation to a common time base, asynchronous filter variants |
| Time-varying topology | Weights change | Jointly connected graphs, time-varying doubly stochastic weights |
| Node and link failure | Lost sensing coverage | Redundancy and collective observability with margin, re-weighting |
| Event-triggered transmission | Silence between messages | Update filters on "no message" as a bounded-innovation measurement (send-on-delta schemes) |
| Faulty or malicious sensors | Biased or adversarial data | Innovation-based fault detection, resilient fusion, secure state estimation |

Additional notes:

- **Message size.** Exchanging information-form pairs costs about $n(n+1)/2+n$ numbers per message for an $n$-dimensional state (a symmetric matrix plus a vector), versus $n$ for estimates alone; low-rate links may therefore favor estimate-only schemes such as diffusion or consensus observers.
- **Innovation test for fault detection.** The normalized innovation $\nu^TS^{-1}\nu$ (with $\nu=z-H\hat x^-$ and innovation covariance $S$) follows a chi-square distribution under the nominal model, so values above a threshold flag outliers or faults.
- **Secure estimation.** In the noiseless setting, a linear system can tolerate up to $s$ arbitrarily corrupted sensors (detecting and correcting them) if and only if the system remains observable after removing any $2s$ sensors; in practice, noise requires robust (for example, $\ell_1$-based or median-based) decoders.
- **Estimation under packet loss for unstable dynamics.** For a scalar unstable plant $x_{k+1}=ax_k+w_k$ observed through a channel that delivers measurements with probability $\lambda$, the expected error covariance remains bounded only if $\lambda>1-1/a^2$; faster unstable dynamics demand more reliable sensing.

---

### Sensor Selection, Scheduling, and Resource Management

Because energy and bandwidth are scarce, which sensors measure, and when, becomes part of the design.

- **Sensor selection**: choose a subset $\mathcal S$ of at most $m$ sensors to maximize information, for instance $f(\mathcal S)=\log\det\big(Y_0+\sum_{i\in\mathcal S}S_i\big)$. This set function is monotone and submodular, so a greedy algorithm (add the sensor with the largest marginal gain) achieves at least a $(1-1/e)$ fraction of the optimal value for the cardinality-constrained problem.
- **Duty cycling and sleep scheduling**: nodes sleep when the estimation error is low and wake when uncertainty grows or an event is detected.
- **In-network aggregation**: partial sums or fused estimates are forwarded along tree or cluster structures, reducing the number of transmissions.
- **Event-triggered and innovation-triggered communication**: transmit only when the new measurement differs sufficiently from the prediction.
- **Topology control**: clustering (for example, LEACH-style rotation of cluster heads) and transmit-power control to extend network lifetime.

---

### Localization, Synchronization, and Tracking

**Node self-localization.** Positions of nodes are estimated from range or signal measurements: received signal strength (RSSI), time of arrival, time difference of arrival, angle of arrival, or hop-count methods (such as DV-hop), often with a few anchor nodes of known position. **Cooperative localization** exchanges relative measurements among nodes and solves a distributed least-squares or message-passing problem. Accuracy is bounded by geometry (dilution of precision) and measurement error; indoor industrial environments suffer from multipath, so ultra-wideband ranging is common.

**Target tracking.** Nonlinear measurements (range, bearing) lead to extended or unscented filters, particle filters, or multi-hypothesis trackers; **data association** (which measurement belongs to which target) is a major difficulty with multiple targets.

**Time synchronization.** A node's clock is modeled as $C_i(t)=\alpha_it+\beta_i$ with skew $\alpha_i$ and offset $\beta_i$. Protocols such as RBS, TPSN, and FTSP, the precision time protocol (PTP) for wired networks, and **consensus-based synchronization** (nodes adjust virtual clocks toward neighbors' values, $\tau_i\leftarrow\tau_i+\varepsilon\sum_ja_{ij}(\tau_j-\tau_i)$, and estimate relative skew) align nodes without a master. Synchronization errors translate directly into measurement timing errors, which is significant for fast-moving targets.

---

### Applications in CPS and Industry 4.0

- **Condition monitoring and predictive maintenance**: vibration, temperature, and current sensors across machines; distributed filtering of health indicators and edge-level anomaly detection.
- **Process monitoring**: soft sensors and state estimators across coupled process units, with measurement validation and reconciliation.
- **Indoor localization and asset tracking**: UWB, RFID, and Wi-Fi/BLE positioning of tools, AGVs, and workers.
- **Multi-robot perception and mapping**: cooperative state estimation and SLAM-like map fusion among robots.
- **Power systems**: distributed state estimation across control areas, phasor measurement fusion.
- **Digital twins**: keeping the twin synchronized with the plant using fused, possibly delayed and asynchronous sensor streams.
- **Environmental and infrastructure monitoring**: structural health, pipelines, air and water quality.

---

### Implementation Considerations

- **Data model and transport**: publish/subscribe layers (MQTT, DDS as used in ROS 2, OPC UA PubSub) for neighbor message exchange; deterministic wireless (WirelessHART, ISA100.11a time-slotted schemes) or TSN when timing guarantees are needed.
- **Message content**: timestamps, sequence numbers, node identifiers, quality flags, and (for information-form filters) the information pair with the time of validity.
- **Numerical aspects**: keep information matrices symmetric positive definite (square-root or UD forms), guard against singular matrices at initialization (use a small prior information), and bound conditioning.
- **Calibration and drift**: sensor bias estimation, augmenting the state with bias terms, periodic recalibration.
- **Edge deployment**: fixed-point or low-power arithmetic, limited horizons, and fixed iteration counts per sampling period.
- **Validation**: simulate with realistic delay, loss, and clock models; monitor consistency with the normalized estimation error squared (NEES), $\epsilon_k=(x_k-\hat x_k)^TP_k^{-1}(x_k-\hat x_k)$, whose average over runs should be near the state dimension $n$ for a consistent filter.

**Performance metrics**: mean-squared error versus the centralized filter and the Cramér-Rao bound, consistency (NEES), disagreement among nodes, convergence time, communication cost (bytes per step per node), energy per estimate, and latency.

---

### Example

#### 1. Consensus-on-information filter versus centralized Kalman filter

A constant-velocity target (position and velocity) is observed in noise by two of four nodes (nodes 0 and 1 measure position). Nodes 2 and 3 have no sensor. The nodes form a ring and run an information-form Kalman filter with one round of information fusion (Metropolis weights) per time step. The centralized filter uses both measurements. A run without fusion shows the benefit of communication.

```python
import numpy as np

dt, q = 0.1, 0.05
A = np.array([[1.0, dt], [0.0, 1.0]])
Q = q * np.array([[dt**3 / 3, dt**2 / 2], [dt**2 / 2, dt]])
H = np.array([[1.0, 0.0]]); R = np.array([[1.0]])
Ri = np.linalg.inv(R); S = H.T @ Ri @ H
sensing = [True, True, False, False]
nbrs = {0: [1, 3], 1: [0, 2], 2: [1, 3], 3: [2, 0]}
N = 4

W = np.zeros((N, N))                         # Metropolis weights on the ring
for i in range(N):
    for j in nbrs[i]:
        W[i, j] = 1.0 / (1 + max(len(nbrs[i]), len(nbrs[j])))
    W[i, i] = 1.0 - W[i].sum()

def predict(Y, y):
    P = np.linalg.inv(Y); xh = A @ (P @ y)
    Pn = A @ P @ A.T + Q
    Yn = np.linalg.inv(Pn)
    return Yn, Yn @ xh

def run(fuse, T=400, seed=0):
    rng = np.random.default_rng(seed)
    Lq = np.linalg.cholesky(Q)
    x = np.array([0.0, 1.0])
    Y = [np.linalg.inv(100 * np.eye(2)) for _ in range(N)]
    y = [np.zeros(2) for _ in range(N)]
    Yc, yc = Y[0].copy(), y[0].copy()
    err = np.zeros((T, N)); errc = np.zeros(T)
    for k in range(T):
        x = A @ x + Lq @ rng.standard_normal(2)
        z = {i: H @ x + rng.standard_normal(1) for i in range(N) if sensing[i]}
        for i in range(N):                                  # local predict + update
            Y[i], y[i] = predict(Y[i], y[i])
            if sensing[i]:
                Y[i] = Y[i] + S
                y[i] = y[i] + H.T @ Ri @ z[i]
        Yc, yc = predict(Yc, yc)                            # centralized filter
        for i in z:
            Yc = Yc + S; yc = yc + H.T @ Ri @ z[i]
        if fuse:                                            # one CI / consensus round
            Yn = [sum(W[i, j] * Y[j] for j in range(N)) for i in range(N)]
            yn = [sum(W[i, j] * y[j] for j in range(N)) for i in range(N)]
            Y, y = Yn, yn
        for i in range(N):
            err[k, i] = (np.linalg.solve(Y[i], y[i])[0] - x[0]) ** 2
        errc[k] = (np.linalg.solve(Yc, yc)[0] - x[0]) ** 2
    return np.sqrt(err[200:].mean(axis=0)), np.sqrt(errc[200:].mean())

for fuse in (True, False):
    rmse, rmse_c = run(fuse)
    print("fusion" if fuse else "no fusion", "node RMSE:", np.round(rmse, 3),
          " centralized RMSE:", round(float(rmse_c), 3))
```

**Output**

With fusion, all four nodes (including nodes 2 and 3 that have no sensor) reach a bounded position error that is larger than the centralized filter's, because the fusion step is conservative. Without fusion, the sensing nodes (0 and 1) still track well from their own data, while nodes 2 and 3 have no information and their errors are large (they only propagate the prior and the model). Exact RMSE values depend on the random seed, noise levels, and the weights.

#### 2. Weighted least squares by consensus on information sums

Six nodes measure the same scalar $\theta$ with different noise variances. Each node runs average consensus on its pair $(z_i/\sigma_i^2,\ 1/\sigma_i^2)$; the ratio of the two averages equals the centralized weighted least-squares estimate, and the number of nodes $N$ cancels, so it need not be known.

```python
import numpy as np

z = np.array([10.2, 9.8, 10.5, 9.9, 10.1, 10.0])
var = np.array([0.1, 0.2, 0.5, 0.1, 0.3, 0.2])
N = len(z)

W = np.zeros((N, N))                         # ring with Metropolis weights (degree 2 each)
for i in range(N):
    for j in ((i - 1) % N, (i + 1) % N):
        W[i, j] = 1.0 / 3.0
    W[i, i] = 1.0 / 3.0

num, den = z / var, 1.0 / var                # local information contributions
for _ in range(60):
    num, den = W @ num, W @ den              # consensus on both quantities

est = num / den                              # every node's estimate
central = np.sum(z / var) / np.sum(1.0 / var)
print("node estimates       :", np.round(est, 5))
print("centralized WLS      :", round(central, 5))
print("unweighted mean (bad):", round(z.mean(), 5))
```

**Output**

All six node estimates converge to the centralized weighted least-squares value of about 10.0377, whereas the unweighted mean is about 10.0833. For this ring with Metropolis weights, the second-largest eigenvalue modulus is $2/3$, so 60 iterations reduce the disagreement by a factor of roughly $(2/3)^{60}$, far below printing precision.

---

### Design Workflow

1. **Define the estimation objective**: states or parameters, required accuracy, latency, and update rate.
2. **Model the process and sensors**: dynamics, noise statistics, nonlinearities; verify collective observability and quantify the information each node contributes.
3. **Choose the network structure**: topology, links, communication technology, and which nodes fuse; check connectivity and redundancy.
4. **Select the algorithm family**: consensus on measurements (needs many iterations), consensus on information or CI (robust consistency), diffusion (low communication), distributed observers (deterministic guarantees), MHE/ADMM (constraints).
5. **Budget communication**: messages per step, message size, iterations per sampling period, energy; compare against bandwidth and latency limits.
6. **Handle imperfections**: timestamps and delay compensation, loss rules, asynchronous operation, event-triggered updates, fault detection and resilient fusion.
7. **Optimize resources**: sensor selection and duty cycling, in-network aggregation.
8. **Validate**: Monte Carlo simulation (consistency via NEES, error versus centralized and Cramér-Rao bound), network-in-the-loop tests with delay and loss, and field trials.
9. **Operate and monitor**: online fault and drift detection, adaptive noise tuning, graceful degradation when nodes or links fail.

**Common Pitfalls**

- Fusing node estimates as if independent, leading to over-confident, inconsistent results.
- Running too few consensus iterations per time step and assuming centralized performance.
- Assuming local observability when only collective observability holds, so isolated nodes diverge.
- Ignoring timestamps and clock offsets when combining measurements from different nodes.
- Overlooking the cost of exchanging full covariance matrices on low-rate links.
- Using unweighted averaging when sensors have very different noise levels.
- Treating the absence of a message as no information in event-triggered schemes.
- Designing for a fixed topology without considering link failures and node churn.
- Neglecting security: a single corrupted sensor can bias a naive averaging scheme without bound.

---

### Conclusion

Distributed estimation exploits the additive structure of information to let a network of sensing nodes achieve estimates close to those of a centralized fusion center while using only local communication. Consensus-based schemes approximate the information sums, covariance-intersection fusion guarantees consistency despite unknown correlations, diffusion and observer-based methods trade accuracy for lighter communication, and optimization-based methods handle constraints. Practical sensor networks add the realities of delay, loss, limited bandwidth, drifting clocks, energy limits, and faulty or malicious nodes, so estimator design is inseparable from network design, sensor scheduling, and resource management. In Industry 4.0 settings, these methods underpin scalable monitoring, localization, and digital-twin synchronization with resilience to component failure.

**Related Topics**

- Covariance intersection variants and fusion under unknown correlations
- Kalman filtering with intermittent observations and delayed measurements
- Distributed moving-horizon estimation and ADMM-based state estimation
- Distributed particle filtering and multi-target tracking
- Secure and resilient state estimation under sensor attacks
- Time synchronization protocols and consensus-based clock synchronization
- Cooperative localization and ultra-wideband positioning
- Sensor selection and scheduling with submodular optimization
- Adaptive networks and diffusion learning
- Digital twin synchronization and edge analytics for condition monitoring