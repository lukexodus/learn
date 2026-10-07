## AI-Driven Network Optimization and Anomaly Detection


### Scope and Motivation

AI-driven network optimization and anomaly detection applies statistical learning, machine learning (ML), and deep learning to the telemetry of industrial communication networks. These are networks that carry fieldbus and Industrial Ethernet protocols such as Modbus/TCP, EtherNet/IP (CIP), PROFINET, OPC UA, MQTT, IEC 61850 (GOOSE/Sampled Values), and DNP3. The two goals are related but distinct:

| Goal | Question answered | Typical output |
| --- | --- | --- |
| **Anomaly detection** | "Is the network or process behaving differently from its learned or specified baseline?" | Alert, anomaly score, flagged flow or device |
| **Network optimization** | "How should paths, schedules, bandwidth, and QoS be configured to meet latency, jitter, and reliability targets?" | Predicted load, recommended or applied configuration |

Industrial networks differ from enterprise IT networks in ways that shape every design decision:

- **Determinism over throughput.** Control loops often run at cycle times of 1 ms to 100 ms. Jitter and loss matter more than peak bandwidth.
- **Highly regular traffic.** Most traffic is cyclic (polling, I/O exchange, publish/subscribe), which makes behavioral baselines tractable.
- **Long asset lifecycles.** Devices run for 15 to 25 years, often with no agent support, so monitoring must be passive.
- **Safety and availability constraints.** A false positive that triggers an automated block can stop a production line. AI components are normally kept out of the control path.
- **Scarce labeled attack data.** Supervised approaches are limited, and semi-supervised and unsupervised approaches dominate.

---

### Reference Architecture

The Purdue Model (also called the Purdue Enterprise Reference Architecture) segments industrial systems into levels, from Level 0 (sensors and actuators) through Level 3 (site operations) to Levels 4 and 5 (enterprise). AI components usually sit at Level 3 or in a Level 3.5 DMZ, with lightweight inference at the edge.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="780" height="250" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="780" height="250" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">(svg_diagram) Telemetry-to-Action Pipeline</text>
<rect x="19" y="50" width="112" height="80" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="75" y="84" text-anchor="middle" font-size="11" fill="#111111">Field Devices</text>
<text x="75" y="100" text-anchor="middle" font-size="10" fill="#111111">PLC / RTU / HMI</text>
<text x="75" y="114" text-anchor="middle" font-size="10" fill="#111111">Drives / IEDs</text>
<rect x="145" y="50" width="112" height="80" rx="6" fill="#e0e7ff" stroke="#4338ca" />
<text x="201" y="84" text-anchor="middle" font-size="11" fill="#111111">Mirror Point</text>
<text x="201" y="100" text-anchor="middle" font-size="10" fill="#111111">TAP / SPAN</text>
<text x="201" y="114" text-anchor="middle" font-size="10" fill="#111111">(passive)</text>
<rect x="271" y="50" width="112" height="80" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="327" y="84" text-anchor="middle" font-size="11" fill="#111111">Parser</text>
<text x="327" y="100" text-anchor="middle" font-size="10" fill="#111111">DPI / Zeek / IPFIX</text>
<text x="327" y="114" text-anchor="middle" font-size="10" fill="#111111">protocol fields</text>
<rect x="397" y="50" width="112" height="80" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="453" y="84" text-anchor="middle" font-size="11" fill="#111111">Feature Stream</text>
<text x="453" y="100" text-anchor="middle" font-size="10" fill="#111111">windows, flows,</text>
<text x="453" y="114" text-anchor="middle" font-size="10" fill="#111111">time-series store</text>
<rect x="523" y="50" width="112" height="80" rx="6" fill="#fde2e2" stroke="#b91c1c" />
<text x="579" y="84" text-anchor="middle" font-size="11" fill="#111111">AI Models</text>
<text x="579" y="100" text-anchor="middle" font-size="10" fill="#111111">detection +</text>
<text x="579" y="114" text-anchor="middle" font-size="10" fill="#111111">optimization</text>
<rect x="649" y="50" width="112" height="80" rx="6" fill="#f3e8ff" stroke="#7e22ce" />
<text x="705" y="84" text-anchor="middle" font-size="11" fill="#111111">Actions</text>
<text x="705" y="100" text-anchor="middle" font-size="10" fill="#111111">alerts, tickets,</text>
<text x="705" y="114" text-anchor="middle" font-size="10" fill="#111111">SDN/TSN config</text>
<line x1="131" y1="90" x2="143" y2="90" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="257" y1="90" x2="269" y2="90" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="383" y1="90" x2="395" y2="90" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="509" y1="90" x2="521" y2="90" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="635" y1="90" x2="647" y2="90" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M705,130 L705,190 L75,190 L75,132" fill="none" stroke="#444444" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<text x="390" y="208" text-anchor="middle" font-size="11" fill="#111111">Closed loop: approved configuration changes return to the network (human-in-the-loop)</text>
<text x="390" y="232" text-anchor="middle" font-size="10" fill="#444444">Detection path is out-of-band; it never sits inline with control traffic</text>
</svg>

The same control flow, expressed as the MAPE-K loop (Monitor, Analyze, Plan, Execute over shared Knowledge), which is the standard pattern for autonomic and self-optimizing systems:

```mermaid
flowchart LR
    M[Monitor: packet capture, flows, SNMP, gNMI telemetry] --> A[Analyze: anomaly scores, load forecasts]
    A --> P[Plan: reroute, reschedule, rate-limit, isolate]
    P --> H{Human or policy approval}
    H -->|approved| E[Execute: SDN controller, TSN CNC, switch config]
    H -->|rejected| K
    E --> M
    K[(Knowledge: baselines, topology, asset inventory, models)]
    M --> K
    A --> K
    P --> K
    K --> A
```

---

### Industrial Traffic Characteristics

Models are only as good as the assumptions about the traffic they observe.

| Protocol | Transport | Typical pattern | Anomaly-relevant features |
| --- | --- | --- | --- |
| Modbus/TCP | TCP/502 | Master polls slaves periodically | Function code, register address range, request/response ratio, unit ID |
| EtherNet/IP (CIP) | TCP/44818 (explicit), UDP/2222 (implicit I/O) | Cyclic implicit I/O plus explicit messaging | Requested Packet Interval (RPI), service codes, connection open/close events |
| PROFINET RT/IRT | Layer 2 (EtherType 0x8892) | Cyclic real-time frames, strict cycle | Cycle jitter, frame loss, DCP discovery events |
| OPC UA | TCP/4840 | Client/server and PubSub | Session creation, subscription rate, node access patterns |
| MQTT | TCP/1883, 8883 | Publish/subscribe, often event-driven | Topic cardinality, payload size, retained-message use |
| IEC 61850 GOOSE/SV | Layer 2 multicast | Event-driven (GOOSE) and fixed-rate (SV) | stNum/sqNum sequence behavior, SV sample rate |
| DNP3 | TCP/20000 | Polled plus unsolicited responses | Function codes, unsolicited response frequency |

Two properties drive most detection logic:

1. **Periodicity.** Cyclic flows have a stable inter-arrival time (IAT) distribution. Deviations in mean or variance indicate faults, congestion, or manipulation.
2. **Closed communication graph.** The set of (source, destination, protocol, function) tuples is small and rarely changes. A new talker or a new function code is a strong signal.

---

### Data Acquisition

#### Passive Collection Points

- **Network TAP.** A hardware device that copies traffic without affecting the link. It is preferred for fidelity and fail-safe behavior.
- **SPAN/port mirroring.** A switch feature that mirrors ports to a monitor port. It can drop packets under load and add switch CPU overhead.
- **Flow export (NetFlow/IPFIX/sFlow).** Aggregated per-flow records, lightweight but lacking protocol semantics.
- **Streaming telemetry (gNMI, NETCONF, SNMP).** Device-level counters such as interface utilization, errors, queue depth, and CPU.

#### Protocol-Aware Parsing

Flow records alone miss semantic attacks (for example, a legitimate TCP session issuing a malicious Modbus write). Use deep packet inspection (DPI) to extract application-layer fields.

```bash
# Extract Modbus/TCP fields from a capture (field names may vary by Wireshark version)
tshark -r plant_capture.pcap -Y "modbus" -T fields -E header=y -E separator=, \
  -e frame.time_epoch -e ip.src -e ip.dst \
  -e modbus.func_code -e modbus.reference_num -e modbus.word_cnt \
  > modbus_events.csv
```

Zeek, with its Modbus, DNP3, and ENIP/CIP analyzers, is a common alternative for continuous parsing into structured logs. Available analyzers and log fields depend on the Zeek version and installed packages.

---

### Feature Engineering

Feature quality usually matters more than model complexity in industrial settings.

| Category | Examples |
| --- | --- |
| **Volumetric** | Packets/s, bytes/s, flow count per window |
| **Temporal** | Mean IAT, IAT standard deviation, IAT coefficient of variation, burstiness |
| **Topological** | Unique sources, unique destinations, new-edge indicator, degree changes |
| **Protocol-semantic** | Function-code histogram, read/write ratio, register-address entropy, exception-response rate |
| **Process-aware** | Sensor values and setpoints from the traffic, rate of change, cross-sensor correlation |
| **Device health** | Interface error rate, queue occupancy, retransmission ratio |

Windows are typically fixed-length (for example, 1 s to 60 s) with optional overlap. The window length should be a small multiple of the dominant polling cycle so that periodic structure is preserved.

Shannon entropy of a categorical feature (for example, register addresses accessed) within a window:

$$H(X) = -\sum_{i} p_i \log_2 p_i$$

A sudden rise in register-address entropy is a common signature of scanning or enumeration.

---

### Anomaly Detection Taxonomy

**Anomaly types**

- **Point anomaly.** A single observation is abnormal (for example, a window with 50x normal packet rate).
- **Contextual anomaly.** A value is normal in one context but abnormal in another (for example, a firmware-write function code is normal during a maintenance window but abnormal during production).
- **Collective anomaly.** Individually normal events form an abnormal sequence (for example, a slow, low-rate reconnaissance sweep).

**Detection approaches**

| Approach | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Signature-based | Match known attack patterns | Low false positives for known threats | Misses novel attacks |
| Specification-based | Compare to allowed protocol or process rules | Very precise in closed systems | Rules require expert effort and maintenance |
| Statistical/ML anomaly | Learn a baseline and flag deviations | Detects novel behavior | Needs clean baselines, produces false positives |
| Hybrid | Combine rules with learned models | Best practical balance | More components to maintain |

---

### Algorithms

#### Statistical Process Control

**EWMA (Exponentially Weighted Moving Average)** smooths a metric and highlights small persistent shifts:

$$z_t = \lambda x_t + (1-\lambda) z_{t-1}, \quad 0 < \lambda \le 1$$

An alert is raised when $|z_t - \mu_0|$ exceeds a control limit, commonly $L\sigma\sqrt{\frac{\lambda}{2-\lambda}}$ at steady state.

**CUSUM (Cumulative Sum)** accumulates small deviations, which is useful for detecting slow drift in latency or jitter:

$$S_t = \max\left(0,\ S_{t-1} + (x_t - \mu_0 - k)\right)$$

An alert is raised when $S_t > h$. Here $k$ is the allowance (slack) and $h$ the decision threshold.

**Mahalanobis distance** accounts for feature correlation:

$$d^2(x) = (x-\mu)^\top \Sigma^{-1} (x-\mu)$$

#### Classical Machine Learning

- **Isolation Forest.** It isolates points via random axis-aligned splits, and anomalies have shorter average path lengths. The anomaly score is

$$s(x,n) = 2^{-\frac{E[h(x)]}{c(n)}}, \qquad c(n) = 2H(n-1) - \frac{2(n-1)}{n}$$

where $h(x)$ is the path length of $x$, $n$ is the sample size, and $H(i)$ is the $i$-th harmonic number ($H(i) \approx \ln i + 0.5772$). Scores near 1 indicate anomalies.

- **One-Class SVM.** It learns a boundary around normal data in a kernel space and is sensitive to kernel and $\nu$ choice.
- **Local Outlier Factor (LOF).** It compares local density to neighbors' density and handles clusters of varying density.
- **PCA reconstruction error.** Project to the top-$k$ principal components and flag samples with large residuals.

#### Deep Learning

- **Autoencoder (AE).** It is trained on normal data only, and the reconstruction error is the anomaly score:

$$e(x) = \lVert x - \hat{x} \rVert_2^2$$

- **LSTM/GRU sequence models.** They predict the next window or message, and the prediction error is the score. They suit process-value time series and protocol sequences.
- **Variational autoencoder (VAE).** It adds a probabilistic latent space and can use reconstruction probability as the score.
- **Graph neural networks (GNN).** They model devices as nodes and flows as edges, and are suited to topology-aware detection. They are less common in deployed industrial products.
- **Transformer-based models.** They are used for long-range temporal dependencies in multivariate sensor and traffic data. [Inference] They tend to need more data and compute than the edge hardware commonly found in plants allows.

#### Threshold Selection

A common approach is to set the threshold $\tau$ from a validation set of normal data:

$$\tau = \mu_e + k\,\sigma_e \quad \text{or} \quad \tau = \text{Percentile}_{p}(e_{\text{val}})$$

Choose $k$ or $p$ by the operational cost of false alarms (for example, $p = 99.5$ to $99.99$).

---

### Example: Isolation Forest on Flow-Window Features

This example trains only on normal windows and evaluates on injected anomalies. The data is synthetic and illustrates the workflow, not real plant behavior.

```python
import numpy as np
import pandas as pd
from sklearn.ensemble import IsolationForest
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import classification_report, roc_auc_score

rng = np.random.default_rng(42)

def normal_windows(n):
    return pd.DataFrame({
        "pps":           rng.normal(100, 5, n),      # packets/sec
        "iat_mean_ms":   rng.normal(10, 0.5, n),     # mean inter-arrival time
        "iat_std_ms":    rng.normal(0.4, 0.05, n),   # jitter
        "write_ratio":   rng.normal(0.10, 0.02, n),  # share of write function codes
        "unique_regs":   rng.normal(12, 1, n),       # distinct registers accessed
        "unique_srcs":   np.full(n, 3.0),            # distinct sources
    })

def anomalous_windows(n):
    df = normal_windows(n)
    k = n // 4
    df.loc[:k, "pps"] *= 8                        # flood
    df.loc[k:2*k, "unique_regs"] *= 10            # register scan
    df.loc[2*k:3*k, "iat_std_ms"] *= 12           # timing disruption / replay
    df.loc[3*k:, "unique_srcs"] += 2              # new talkers
    return df

X_train = normal_windows(5000)
X_test_normal = normal_windows(1000)
X_test_anom = anomalous_windows(200)

X_test = pd.concat([X_test_normal, X_test_anom], ignore_index=True)
y_test = np.r_[np.zeros(len(X_test_normal)), np.ones(len(X_test_anom))]

scaler = StandardScaler().fit(X_train)
model = IsolationForest(n_estimators=200, contamination="auto", random_state=42)
model.fit(scaler.transform(X_train))

# score_samples: higher = more normal, so negate for an anomaly score
scores = -model.score_samples(scaler.transform(X_test))

# Threshold from normal validation data (99.5th percentile)
val_scores = -model.score_samples(scaler.transform(normal_windows(2000)))
tau = np.percentile(val_scores, 99.5)
y_pred = (scores > tau).astype(int)

print("ROC AUC:", round(roc_auc_score(y_test, scores), 4))
print(classification_report(y_test, y_pred, target_names=["normal", "anomaly"]))
```

**Output**

Exact numbers vary with the random seed and library version. With this synthetic data, the injected anomalies are far outside the normal distribution, so expect an ROC AUC near 1.0, high recall on the anomaly class, and a false-positive rate near the chosen percentile (about 0.5%). Real plant data is far less separable.

---

### Example: Per-Flow Periodicity Monitor (EWMA and CUSUM)

This detector models each cyclic flow's inter-arrival time. It requires no ML library and is cheap enough for edge devices.

```python
from dataclasses import dataclass

@dataclass
class PeriodicFlowMonitor:
    mu0: float            # expected IAT (e.g., 10.0 ms for a 10 ms cycle)
    sigma: float          # IAT standard deviation during baseline
    lam: float = 0.2      # EWMA smoothing factor
    k_sigma: float = 0.5  # CUSUM slack in units of sigma
    h_sigma: float = 5.0  # CUSUM threshold in units of sigma
    L: float = 3.0        # EWMA control-limit width

    def __post_init__(self):
        self.z = self.mu0
        self.s_pos = 0.0
        self.s_neg = 0.0
        self.ewma_limit = self.L * self.sigma * (self.lam / (2 - self.lam)) ** 0.5

    def update(self, iat: float) -> dict:
        self.z = self.lam * iat + (1 - self.lam) * self.z
        k = self.k_sigma * self.sigma
        h = self.h_sigma * self.sigma
        self.s_pos = max(0.0, self.s_pos + (iat - self.mu0 - k))   # IAT growing (delay, loss)
        self.s_neg = max(0.0, self.s_neg + (self.mu0 - iat - k))   # IAT shrinking (flooding, duplicates)
        return {
            "ewma_alarm": abs(self.z - self.mu0) > self.ewma_limit,
            "cusum_alarm": self.s_pos > h or self.s_neg > h,
        }

mon = PeriodicFlowMonitor(mu0=10.0, sigma=0.4)
stream = [10.1, 9.9, 10.2, 10.0] + [11.0] * 15   # sustained 1 ms drift
for i, iat in enumerate(stream):
    r = mon.update(iat)
    if r["ewma_alarm"] or r["cusum_alarm"]:
        print(f"sample {i}: {r}")
        break
```

A single 1 ms deviation may be within noise for an individual sample, but the sustained drift accumulates in CUSUM and triggers an alarm within a few samples.

---

### Example: Autoencoder (PyTorch)

```python
import torch
import torch.nn as nn

class FlowAE(nn.Module):
    def __init__(self, d_in: int, d_latent: int = 3):
        super().__init__()
        self.enc = nn.Sequential(nn.Linear(d_in, 16), nn.ReLU(), nn.Linear(16, d_latent))
        self.dec = nn.Sequential(nn.Linear(d_latent, 16), nn.ReLU(), nn.Linear(16, d_in))

    def forward(self, x):
        return self.dec(self.enc(x))

def train(model, X_normal: torch.Tensor, epochs=50, lr=1e-3):
    opt = torch.optim.Adam(model.parameters(), lr=lr)
    loss_fn = nn.MSELoss()
    for _ in range(epochs):
        opt.zero_grad()
        loss = loss_fn(model(X_normal), X_normal)
        loss.backward()
        opt.step()
    return model

@torch.no_grad()
def anomaly_score(model, X: torch.Tensor) -> torch.Tensor:
    return ((model(X) - X) ** 2).mean(dim=1)   # per-sample reconstruction error

# Usage (X_* are standardized float32 tensors):
# model = train(FlowAE(d_in=6), X_train)
# tau = torch.quantile(anomaly_score(model, X_val_normal), 0.995)
# alerts = anomaly_score(model, X_test) > tau
```

Train on standardized normal data only. Calibrate $\tau$ on held-out normal data, not on training data, because training error is optimistically low.

---

### Network Optimization

#### Traffic and Load Forecasting

Forecasting models predict utilization, queue depth, or flow volume to enable proactive capacity planning and congestion avoidance.

- **Classical:** ARIMA, SARIMA, exponential smoothing (suited to seasonal shift patterns).
- **ML:** gradient-boosted trees on lag features.
- **Deep:** LSTM, GRU, temporal convolutional networks.

Evaluation metrics:

$$\text{MAE} = \frac{1}{N}\sum_{t}|y_t - \hat{y}_t|, \qquad \text{RMSE} = \sqrt{\frac{1}{N}\sum_{t}(y_t - \hat{y}_t)^2}$$

#### Time-Sensitive Networking (TSN) Scheduling

TSN is a set of IEEE 802.1 standards extending Ethernet with deterministic delivery. IEEE 802.1Qbv defines time-aware shaping with gate control lists (GCLs) that open and close queue gates on a repeating cycle. IEEE 802.1AS provides time synchronization.

Scheduling means assigning each time-critical flow a transmission window per hop so that end-to-end deadlines are met without collisions. This is NP-hard in general. Approaches include:

- Satisfiability modulo theories (SMT) and integer linear programming (ILP) solvers for exact schedules (scalability limits apply).
- Heuristics and metaheuristics (genetic algorithms, simulated annealing) for larger networks.
- Learning-based methods, such as reinforcement learning (RL), that propose schedules or ordering heuristics. [Inference] These are mainly research-stage, and exact solvers or vendor tools remain the norm in production.

The per-hop delay budget:

$$D_{e2e} = \sum_{h \in \text{path}} \left(d^{(h)}_{proc} + d^{(h)}_{queue} + d^{(h)}_{trans} + d^{(h)}_{prop}\right), \qquad d_{trans} = \frac{L}{R}$$

**Example**

A 128-byte frame ($L = 1024$ bits) on a 100 Mbit/s link has a transmission delay of

$$d_{trans} = \frac{1024}{100 \times 10^{6}} = 10.24\ \mu s$$

per hop. This ignores preamble and inter-frame gap. Over 5 hops, transmission alone contributes about 51.2 µs, so queuing delay is the main factor the scheduler must control against a 1 ms deadline.

#### Reinforcement Learning for Adaptive Control

RL formulates optimization as a Markov Decision Process (MDP) $(\mathcal{S}, \mathcal{A}, P, R, \gamma)$. The agent learns a policy $\pi$ maximizing expected discounted return:

$$J(\pi) = \mathbb{E}_{\pi}\left[\sum_{t=0}^{\infty} \gamma^{t} r_t\right]$$

| MDP element | Industrial network example |
| --- | --- |
| State $s_t$ | Link utilization, queue lengths, flow table, current latency percentiles |
| Action $a_t$ | Reroute flow, change queue weight, adjust meter rate, select path |
| Reward $r_t$ | Negative weighted sum of deadline misses, loss, and reconfiguration cost |

Practical constraints:

- Train and validate in a **digital twin** or simulator (for example, ns-3 or OMNeT++) before touching production.
- Bound the action space with hard safety constraints so the agent cannot violate critical-flow guarantees.
- Prefer a human approval step or a staged rollout.

#### Other Optimization Use Cases

| Use case | Technique | Benefit |
| --- | --- | --- |
| Dynamic QoS and bandwidth allocation | Forecasting plus policy engine | Avoids congestion on shared links |
| SDN traffic engineering | Graph optimization, RL | Load-aware path selection |
| Wireless/5G industrial links (URLLC) | Link-quality prediction, handover prediction | Fewer latency spikes |
| Predictive network maintenance | Anomaly detection on interface errors, optical power, PoE | Fault anticipation |
| Energy-aware networking | Traffic-aware port and link power management | Lower consumption, with latency trade-offs |
| Digital twin what-if analysis | Simulation plus learned surrogate models | Safer change validation |

---

### Deployment Considerations

#### Placement

| Layer | Typical workload | Constraints |
| --- | --- | --- |
| Edge (cell/area, near switches) | Lightweight statistical models, small ML, quantized inference | Limited CPU/RAM, no GPU, low latency |
| Site (Level 3) | Feature store, heavier ML/DL, dashboards | Segmented from the enterprise network |
| Cloud/enterprise | Fleet-wide training, model registry, cross-site analytics | Data governance and bandwidth limits |

Model export formats such as ONNX and quantized runtimes (TensorFlow Lite, ONNX Runtime) are commonly used to run trained models on edge hardware.

#### Federated Learning

Federated learning trains a shared model across sites without centralizing raw traffic data. Each site computes local updates and a coordinator aggregates them, for example with FedAvg:

$$w_{t+1} = \sum_{k=1}^{K} \frac{n_k}{n}\, w^{(k)}_{t+1}$$

Here $n_k$ is the number of samples at site $k$ and $n = \sum_k n_k$. It is useful when plants cannot share raw operational data for confidentiality reasons.

#### Concept Drift and Model Lifecycle

Industrial baselines legitimately change with new production recipes, firmware updates, added devices, seasonal load, and maintenance windows. Without handling, drift raises false positives.

- Monitor score distributions and alert rates for shifts.
- Retrain on a schedule or on a drift trigger, using only verified-clean data.
- Version models and keep rollback capability.
- Tag known-change events (maintenance windows, commissioning) as context so they are not flagged as attacks.

---

### Evaluation

#### Metrics

$$\text{Precision} = \frac{TP}{TP+FP}, \quad \text{Recall} = \frac{TP}{TP+FN}, \quad F_1 = \frac{2\,\text{Precision}\cdot\text{Recall}}{\text{Precision}+\text{Recall}}$$



$$\text{FPR} = \frac{FP}{FP+TN}$$

Additional operational metrics:

- **Detection latency.** Time from anomaly onset to alert.
- **Alerts per day per analyst.** The practical alert-fatigue measure.
- **False-positive cost.** Even a 0.1% window-level FPR is large at high window rates. At 1 window/s, 0.1% is about 86 false alerts per day per monitored stream, so aggregate alerts into incidents.
- **Area under ROC (AUC-ROC) and PR (AUC-PR).** AUC-PR is more informative when anomalies are rare.

#### Datasets for Research and Benchmarking

| Dataset | Domain | Notes |
| --- | --- | --- |
| SWaT / WADI | Water treatment / distribution testbeds (iTrust, SUTD) | Process and network data with attack scenarios; access by request |
| HAI | Industrial control testbed (boiler, turbine, water) | Time-series with attacks; versions differ |
| Gas pipeline (Morris et al.) | Modbus-based laboratory testbed | Widely used in Modbus IDS research |
| Electra Modbus | Modbus/TCP traffic with attacks | Network-level focus |
| ToN_IoT | IoT/IIoT telemetry and network traffic | Mixed IT/IoT traffic |

Dataset details, licensing, and versions change, so verify them at the source before use. Models that score highly on a testbed may degrade on real plants because testbed traffic is cleaner and attacks are scripted. [Inference] This generalization gap is a major reason published results should not be taken as expected production performance.

#### Evaluation Pitfalls

- **Temporal leakage.** Use time-ordered splits, not random shuffles, for time-series data.
- **Overlapping windows across train and test** inflate scores.
- **Contaminated baselines.** Training on traffic that already contains an attack teaches the model that the attack is normal.
- **Per-window versus per-event scoring.** Report both.

---

### Security, Safety, and Governance

#### Adversarial and Integrity Risks

- **Evasion.** An attacker shapes traffic (low-and-slow rates, mimicking legitimate function codes) to stay under thresholds.
- **Data poisoning.** Manipulating the training baseline so malicious behavior becomes normal.
- **Model extraction and inference.** Probing alert behavior to learn thresholds.
- **Pipeline compromise.** The monitoring infrastructure itself is a target and must be segmented and hardened.

Mitigations include defense in depth (combine rules, learned models, and process-aware checks), trusted baselining procedures, integrity protection for model artifacts, and ensemble or multi-view detection.

#### Safety Principles

- Keep AI **out-of-band** and passive by default. Detection should not add latency or become a point of failure for control traffic.
- Require **human approval** or bounded policy limits for any automated reconfiguration.
- Provide **explainability** (for example, per-feature contribution via SHAP or feature-deviation reports) so operators can judge whether an alert is plausible.
- Design for **graceful degradation**: if the AI component fails, the plant network must continue to operate unchanged.

#### Relevant Standards and Guidance

- **IEC 62443** covers security for industrial automation and control systems, including zones and conduits and security-level requirements.
- **NIST SP 800-82** gives guidance on industrial control system (ICS) security.
- **MITRE ATT&CK for ICS** is a knowledge base of adversary tactics and techniques useful for mapping detections to behaviors.

---

### Practical Implementation Workflow

1. **Inventory and map.** Build an asset list and communication matrix (who talks to whom, with which protocol and function).
2. **Instrument.** Deploy TAPs or SPAN on key segments. Validate that capture is lossless at peak load.
3. **Parse.** Extract protocol fields with DPI. Store logs in a time-series or columnar store.
4. **Baseline.** Collect a clean, representative baseline spanning production modes, shifts, and maintenance cycles.
5. **Start with rules.** Implement specification-based checks (allowed talkers, allowed function codes, valid register ranges).
6. **Add statistical monitors.** Use EWMA and CUSUM on periodic flows.
7. **Add ML.** Introduce Isolation Forest or autoencoders on window features. Calibrate thresholds on held-out normal data.
8. **Run in shadow mode.** Observe alerts without acting. Measure false positives and tune.
9. **Operationalize.** Integrate with SIEM or ticketing, define triage runbooks, and assign ownership.
10. **Maintain.** Monitor drift, retrain on verified data, and review alerts periodically.

Common tooling (availability varies by environment): Zeek, Suricata, Wireshark/tshark, Arkime for capture and parsing; Kafka for streaming; InfluxDB, TimescaleDB, or ClickHouse for storage; Grafana for dashboards; scikit-learn, PyTorch, and ONNX Runtime for modeling.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Dropped packets on SPAN | Missing data looks like anomalies | Use TAPs, monitor capture loss, alert on it |
| Training on dirty data | Attacks absorbed into baseline | Validate baseline, use specification rules as a cross-check |
| Window length unrelated to polling cycle | Smeared or unstable periodic features | Align windows to multiples of the cycle |
| Single global model for heterogeneous segments | High false positives | Per-segment or per-device-class models |
| Ignoring maintenance and commissioning | Alert storms | Context tagging and change-management integration |
| No explainability | Operators ignore alerts | Show deviating features and affected flows |
| Optimizing only for F1 | Alert fatigue in production | Track alerts per day and incident-level metrics |

---

### Key Points

- Industrial traffic is periodic and topologically stable, which makes behavioral baselining highly effective compared with enterprise IT.
- Combine specification-based rules, statistical process control, and ML rather than relying on any single method.
- Protocol-aware features (function codes, register addresses, sequence numbers) catch semantic attacks that flow-level metrics miss.
- Train anomaly models on verified-normal data only. Calibrate thresholds on held-out normal data and evaluate with time-ordered splits.
- Optimization (forecasting, TSN scheduling, RL-based traffic engineering) should be validated in a digital twin and gated by human approval or hard safety constraints.
- Keep AI components passive and out-of-band so failures cannot affect control traffic.
- Plan for concept drift, adversarial evasion, and data poisoning from the start.

### Conclusion

AI-driven anomaly detection and optimization extend industrial network operations from reactive monitoring to proactive, adaptive management. The strongest results come from pairing the domain structure of industrial traffic (periodicity, closed communication graphs, protocol semantics) with lightweight, explainable models, and from deploying them with safety-first operational controls. Advanced models such as deep sequence networks and RL add value mainly where simpler methods are insufficient and where simulation and governance support their use.

### Related Topics

- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1AS, 802.1CB) scheduling and configuration
- Software-Defined Networking and Intent-Based Networking for industrial environments
- OPC UA PubSub over TSN
- Industrial intrusion detection systems (Zeek, Suricata with ICS rule sets)
- MITRE ATT&CK for ICS and detection engineering
- Digital twins for network simulation (ns-3, OMNeT++)
- Federated learning and privacy-preserving analytics across plants
- Explainable AI (SHAP, LIME) for operational technology alerts
- Private 5G and URLLC for industrial wireless
- Edge AI inference and model quantization (ONNX Runtime, TensorFlow Lite)