## Cloud Based and Edge Based Control


### Overview

**Cloud based control** executes some or all control computation (state estimation, optimization, supervisory logic, or even the regulatory loop itself) on remote, elastically provisioned compute reached over a wide-area network (WAN). **Edge based control** executes control computation on compute located physically near the process (an industrial PC, edge server, gateway, or virtualized PLC on the plant network), typically one network hop or a few hops from sensors and actuators.

Both approaches sit within the field of **Networked Control Systems (NCS)**, where the feedback loop is closed through a communication network that introduces delay, jitter, and packet loss. They are central to Industry 4.0 because they enable software-defined automation: control logic is decoupled from proprietary hardware, deployed as software artifacts (containers, virtual machines, IEC 61499 applications), updated over the air, and orchestrated at scale.

**Key Points**

- Placement of a control function is dictated primarily by the **loop's timing requirement** (cycle time, tolerable delay, tolerable jitter) versus the **network and compute latency budget** available at each layer.
- The cloud offers elasticity, fleet-wide data, and heavy compute (large optimization, ML training); the edge offers low latency, determinism, autonomy during WAN outages, and data locality.
- Most production architectures are **hierarchical or hybrid**: hard real-time loops stay on or near the device, soft real-time control and inference run at the edge, and slow optimization, analytics, and learning run in the cloud.
- Safety functions are not delegated to the cloud; they remain local and independent.

---

### Layered Control Hierarchy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-label="Layered control placement">
<rect width="760" height="440" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Layered Control Placement (svg_diagram)</text>
<rect x="40" y="50" width="680" height="80" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="380" y="78" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111827">Cloud Layer</text>
<text x="380" y="98" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Fleet optimization, ML training, digital twins, MES/ERP analytics</text>
<text x="380" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Loop timescale: ~50 ms to hours</text>
<line x1="380" y1="132" x2="380" y2="158" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="395" y="150" font-family="sans-serif" font-size="11" fill="#374151">WAN / 5G core / VPN (tens of ms, variable jitter)</text>
<rect x="40" y="160" width="680" height="80" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="380" y="188" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111827">Edge / Fog Layer</text>
<text x="380" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Containerized soft real-time control, MPC, vision inference, orchestration</text>
<text x="380" y="226" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Loop timescale: ~1 ms to seconds</text>
<line x1="380" y1="242" x2="380" y2="268" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="395" y="260" font-family="sans-serif" font-size="11" fill="#374151">Plant LAN: TSN / OPC UA PubSub / private 5G (sub-ms to few ms)</text>
<rect x="40" y="270" width="680" height="70" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="380" y="298" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111827">Field Controller Layer (PLC / Motion Controller / Drive)</text>
<text x="380" y="320" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Hard real-time loops and safety logic. Cycle: ~50 µs to 10 ms</text>
<line x1="380" y1="342" x2="380" y2="368" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="395" y="360" font-family="sans-serif" font-size="11" fill="#374151">Fieldbus / industrial Ethernet / hardwired I/O</text>
<rect x="40" y="370" width="680" height="50" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="380" y="400" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Physical Process: Sensors, Actuators, Plant</text>
</svg>

The timescales above are typical orders of magnitude; real systems vary by vendor, process, and network design.

**Control function placement guide**

| Control function | Typical cycle / time scale | Typical placement |
| --- | --- | --- |
| Current / torque loop in a servo drive | 20–100 µs | Drive (device) |
| Velocity / position motion loop | 0.25–4 ms | Motion controller, PLC, or real-time edge node |
| Discrete machine logic (IEC 61131-3 scan) | 1–20 ms | PLC or real-time virtual PLC |
| Regulatory process PID (flow, temperature, pressure) | 100 ms–seconds | PLC / DCS controller, or edge virtual controller |
| Supervisory MPC, set-point optimization | seconds–minutes | Edge, or cloud with edge fallback |
| Vision-based or learning-based inference in the loop | 10–100 ms | Edge (GPU/accelerator) |
| Production scheduling, fleet optimization, model training | minutes–hours | Cloud |
| Functional safety (E-stop, safe torque off, interlocks) | Safety-rated, deterministic | Local safety controller only |

---

### Architectural Patterns

#### Pattern 1: Device-Local Control with Cloud Supervision

The loop runs entirely on a PLC or embedded controller. The cloud receives telemetry and sends back parameters (tuning, recipes, schedules). This is the most conservative pattern and the dominant one in practice.

#### Pattern 2: Edge-Based Control

The control law executes on an edge node (industrial PC, edge server, or virtual PLC), connected to I/O via deterministic networking. Benefits include centralized management of many loops, hardware consolidation, and the ability to run heavier algorithms than a PLC supports. The edge node is typically on the plant network and under the operator's administrative control.

#### Pattern 3: Cloud-Based Control (Control as a Service)

Measurements are streamed to a cloud service; the controller computes inputs and returns them to the plant. This is feasible only when the loop's dynamics are slow relative to round-trip time (RTT), or when delay-tolerant control techniques are applied (predictive compensation, sequence transmission, event-triggering).

#### Pattern 4: Hybrid Cloud-Edge Control

A cloud optimizer (for example a large nonlinear MPC) computes a **sequence of future inputs or references**. An edge executor buffers and applies them, adding a local feedback correction loop. If the cloud link degrades, the edge executor falls back to an autonomous local controller. This pattern combines the cloud's compute with the edge's reliability.

#### Pattern 5: Hierarchical Fog / Multi-Tier

Several tiers (device, line-level edge, site-level edge/fog, regional cloud, central cloud) are arranged so that each tier handles the control functions matching its latency envelope. Higher tiers supply slower, coarser decisions to lower tiers.

```mermaid
flowchart TD
    subgraph CLOUD["Cloud"]
        C1["Fleet optimizer / MPC"]
        C2["ML training"]
        C3["Digital twin"]
    end
    subgraph EDGE["Edge"]
        E1["Edge executor with input buffer"]
        E2["Local fallback controller"]
        E3["Inference runtime"]
        E4["Orchestrator and monitoring"]
    end
    subgraph DEV["Device"]
        D1["PLC / motion controller"]
        D2["Safety controller"]
    end
    subgraph PLANT["Process"]
        P1["Sensors"]
        P2["Actuators"]
    end
    C1 -->|"input sequence / setpoints"| E1
    E1 -->|"state estimates, telemetry"| C1
    C2 -->|"model artifacts"| E3
    C3 <-->|"sync"| E4
    E1 --> D1
    E2 --> D1
    E3 --> E1
    D1 --> P2
    P1 --> D1
    D2 -->|"safe stop"| P2
    P1 --> D2
```

---

### Comparative Analysis

| Attribute | Cloud Based Control | Edge Based Control |
| --- | --- | --- |
| Typical one-way latency | 10–100+ ms (regional WAN), variable | 0.1–10 ms (LAN/TSN) |
| Jitter | High, hard to bound | Low, boundable with TSN and real-time OS |
| Determinism | Best-effort unless dedicated links | Achievable (hard/firm real-time) |
| Compute elasticity | Very high | Limited by local hardware |
| Offline / WAN outage behavior | Loop interrupted without local fallback | Loop continues autonomously |
| Data locality and privacy | Data leaves the premises | Data stays on-site |
| Fleet-wide learning and optimization | Strong (aggregated data) | Limited to local data unless synchronized |
| Management and updates | Centralized, fast | Requires remote orchestration to scale |
| Cybersecurity exposure | Larger attack surface (internet-facing) | Smaller, but physical-adjacent to the process |
| Cost model | OpEx, pay-per-use, egress fees | CapEx for hardware plus maintenance |
| Suitable loop bandwidth | Low (slow processes, supervisory) | Medium to high |

---

### Networked Control Fundamentals

#### Delay Model

The end-to-end loop delay decomposes as:

$$\tau = \tau_{sc} + \tau_{c} + \tau_{ca}$$

where $\tau_{sc}$ is the sensor-to-controller delay (sampling, queuing, transmission, propagation), $\tau_c$ is the computation delay, and $\tau_{ca}$ is the controller-to-actuator delay. For analysis, these are often lumped into a single input delay $\tau$ (constant or time-varying).

Beyond delay, networks introduce **jitter** (variation in $\tau$), **packet dropouts**, **out-of-order delivery**, and **clock offset** between nodes. Each degrades control performance in a different way: delay erodes phase margin, jitter produces an effectively time-varying system, and dropouts remove samples entirely.

#### Plant With Input Delay

A continuous-time plant with input delay:

$$\dot{x}(t) = A x(t) + B u(t - \tau)$$

Under sampling period $T$ and integer delay $d = \tau / T$, the discrete-time model is:

$$x_{k+1} = \Phi x_k + \Gamma u_{k-d}$$

where $\Phi = e^{AT}$ and $\Gamma = \int_0^T e^{As} ds \, B$. The delay can be absorbed by augmenting the state with a shift register of past inputs:

$$z_k = \begin{bmatrix} x_k \\ u_{k-1} \\ u_{k-2} \\ \vdots \\ u_{k-d} \end{bmatrix}$$

The augmented system $z_{k+1} = \tilde{\Phi} z_k + \tilde{\Gamma} u_k$ is a standard delay-free discrete system of higher order, to which standard state-feedback or LQR synthesis applies. The cost is a state dimension that grows linearly with $d$.

#### Delay Margin

For a loop with gain crossover frequency $\omega_c$ and phase margin $PM$ (in radians), an additional pure delay $\tau$ subtracts $\omega_c \tau$ radians of phase at crossover. The loop remains stable (to first order) while:

$$\tau < \tau_{max} = \frac{PM}{\omega_c}$$

**Example (analytical, scalar integrator):** Consider $\dot{x}(t) = u(t-\tau)$ with proportional feedback $u = -K_p x$. The closed loop is $\dot{x}(t) = -K_p x(t-\tau)$, which is asymptotically stable if and only if:

$$K_p \tau < \frac{\pi}{2}$$

With $K_p = 2\ \mathrm{s^{-1}}$, the maximum tolerable delay is $\tau_{max} = \pi/4 \approx 0.785$ s. A cloud RTT of tens of milliseconds is easily tolerated by this slow loop, whereas a fast loop is not (see the latency budget example below).

---

### Latency Budget Analysis

A latency budget enumerates every contribution to $\tau$ and compares the total against the delay margin.

| Component | Edge-based (ms) | Cloud-based, regional (ms) |
| --- | --- | --- |
| Sensor sampling / ADC | 0.2 | 0.2 |
| Field network hop | 0.1 | 0.1 |
| Gateway ingress / protocol conversion | 0.3 | 0.5 |
| WAN uplink | 0 | 15 |
| Control computation | 0.2 | 3 |
| WAN downlink | 0 | 15 |
| Gateway egress | 0.2 | 0.5 |
| Actuator update | 0.2 | 0.2 |
| **Total (nominal)** | **1.2** | **34.5** |

These numbers are illustrative; real values depend on hardware, network topology, load, and protocol stack, and the cloud figure excludes jitter and tail latency.

**Example: fast loop with $\omega_c = 500$ rad/s and $PM = 60° \approx 1.047$ rad**

- Delay margin: $\tau_{max} = 1.047 / 500 \approx 2.1$ ms.
- Edge placement ($\tau = 1.2$ ms): phase loss $= 500 \times 0.0012 = 0.6$ rad $\approx 34.4°$, leaving $PM \approx 25.6°$. The loop is stable but with reduced margin; the design must account for this delay explicitly.
- Cloud placement ($\tau = 34.5$ ms): phase loss $= 500 \times 0.0345 = 17.25$ rad $\approx 988°$. The loop is unstable regardless of tuning at this bandwidth.

**Conclusion of the example:** The loop bandwidth must either be reduced drastically (to a bandwidth where $\omega_c \tau$ is small, for example $\omega_c \tau \lesssim 0.3$ rad as a rule of thumb [Inference: heuristic, not a universal bound]) or the fast portion of the loop must remain local.

---

### Delay Compensation Techniques

#### Smith Predictor

For a plant $P(s)e^{-\tau s}$ with controller $C(s)$ and an internal plant model $P_m(s)$ with delay $\tau_m$, the Smith predictor feeds back a model-based prediction of the undelayed output. With a perfect model ($P_m = P$, $\tau_m = \tau$), the closed-loop characteristic equation becomes:

$$1 + C(s) P(s) = 0$$

so the delay no longer appears in the characteristic equation, only as a pure output lag. Limitations: the classical form is not suitable for open-loop unstable plants, and performance is sensitive to model mismatch and delay uncertainty (especially for time-varying network delay).

#### State Prediction

Given a measurement $x_k$ that is $d$ steps old by the time the control input will take effect, predict the state forward using the known past inputs:

$$\hat{x}_{k+d} = \Phi^{d} x_k + \sum_{i=0}^{d-1} \Phi^{d-1-i} \Gamma u_{k+i-d}$$

and compute $u_{k} = -K \hat{x}_{k+d}$. This is equivalent to the augmented-state approach and requires an accurate model.

#### Packet-Based Predictive Control (Sequence Transmission)

Instead of a single input, the cloud sends a **sequence** of predicted future inputs. The edge buffer applies the appropriate element each cycle, so that dropped or late packets are covered by previously received predictions. The cloud MPC problem, with the initial state predicted forward over the known delay, is:

$$\min_{u_{k|k}, \dots, u_{k+N-1|k}} \sum_{i=0}^{N-1} \left( \| x_{k+i|k} - x^{ref} \|_Q^2 + \| u_{k+i|k} \|_R^2 \right) + \| x_{k+N|k} \|_P^2$$

subject to $x_{k+i+1|k} = \Phi x_{k+i|k} + \Gamma u_{k+i|k}$, input and state constraints, and $x_{k|k} = \hat{x}_{k+d}$.

The sequence length $N$ must exceed the worst-case consecutive delay-plus-dropout duration (in samples) for the buffer to bridge gaps. Stability with dropouts depends on terminal ingredients and buffer logic; formal guarantees require analysis specific to the chosen scheme.

```mermaid
sequenceDiagram
    participant P as Plant
    participant E as Edge Executor
    participant C as Cloud MPC
    P->>E: Measurement x(k)
    E->>C: State x(k) with timestamp (uplink)
    C->>C: Predict x(k+d) over known delay
    C->>C: Solve MPC over horizon N
    C-->>E: Input sequence u(k+d) to u(k+d+N-1) (downlink)
    E->>E: Store sequence in buffer
    loop Every control period
        E->>P: Apply buffered input plus local feedback correction
    end
    Note over E: If buffer is empty or stale, switch to fallback controller
```

#### Event-Triggered and Self-Triggered Control

Transmission to the cloud occurs only when needed, which reduces bandwidth and cloud load. A common trigger condition on the error $e(t) = x(t) - x(t_k)$ between the current state and the last transmitted state $x(t_k)$:

$$\| e(t) \| > \sigma \| x(t) \|, \quad 0 < \sigma < 1$$

When the condition is violated, a new measurement is sent and the input is updated. The threshold $\sigma$ trades communication rate against performance; a minimum inter-event time must be guaranteed to avoid Zeno behavior.

#### Model-Based Networked Control

The controller side maintains a model of the plant that runs open-loop between measurement updates. When a measurement arrives, the model state is reset. During dropouts, the controller continues using the model's prediction. Performance degrades gracefully with model error and dropout length.

---

### Edge Based Control Implementation

#### Software Stack

- **Real-time operating system or kernel:** Linux with the PREEMPT_RT patch set (merged into mainline in recent kernel versions; verify availability for your kernel version), a Xenomai/RTAI co-kernel, or a real-time hypervisor partition. Core isolation (`isolcpus`, `nohz_full`, `rcu_nocbs`) and IRQ affinity pinning reduce jitter.
- **Virtualization / containers:** Containers (Docker, containerd) for application packaging; Kubernetes distributions for the edge (K3s, KubeEdge, MicroK8s) for orchestration. Where strict isolation and determinism are needed, a partitioning hypervisor (for example Jailhouse, Xen, or a vendor real-time hypervisor) can host a real-time guest next to a general-purpose guest.
- **Control runtimes:** Virtual PLC runtimes (IEC 61131-3), IEC 61499 runtimes (for example Eclipse 4diac FORTE), soft-motion stacks, ROS 2 with real-time executors, or custom C/C++/Rust control services.
- **Communication:** OPC UA client/server and OPC UA PubSub (UDP or over TSN), MQTT (including Sparkplug B), DDS, EtherCAT master (software), PROFINET controller, and Modbus/TCP gateways.
- **Observability:** Prometheus/OpenTelemetry metrics, latency histograms, deadline-miss counters, and structured logs.

#### Deterministic Networking

- **IEEE 802.1AS** provides time synchronization (gPTP).
- **IEEE 802.1Qbv** (time-aware shaper) schedules traffic classes in time windows.
- **IEEE 802.1Qbu / 802.3br** (frame preemption) lets high-priority frames interrupt low-priority ones.
- **IEEE 802.1CB** (frame replication and elimination) provides seamless redundancy.
- **Private 5G / 5G URLLC:** 3GPP defines targets on the order of 1 ms user-plane latency and very high reliability for ultra-reliable low-latency communication. These are design targets; achieved performance in deployments varies with configuration and radio conditions.
- **OPC UA FX (Field eXchange)** targets standardized controller-to-controller and controller-to-device communication over OPC UA, including TSN.

#### Example: Kubernetes Deployment for a Real-Time Edge Controller

The manifest below requests Guaranteed QoS (requests equal limits), which together with the kubelet static CPU manager policy allows exclusive CPU cores for the pod. Exact behavior depends on the Kubernetes version, kubelet configuration, and host kernel setup.

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: line1-edge-controller
  labels:
    app: edge-controller
spec:
  replicas: 1
  strategy:
    type: Recreate          # avoid two controllers driving the same actuators
  selector:
    matchLabels:
      app: edge-controller
  template:
    metadata:
      labels:
        app: edge-controller
    spec:
      nodeSelector:
        node-role/realtime: "true"
      containers:
        - name: controller
          image: registry.example.local/control/line1-controller:1.4.2
          resources:
            requests:
              cpu: "2"
              memory: 512Mi
            limits:
              cpu: "2"
              memory: 512Mi
          securityContext:
            capabilities:
              add: ["SYS_NICE"]   # allow SCHED_FIFO / SCHED_RR
          env:
            - name: CONTROL_PERIOD_US
              value: "1000"
            - name: OPCUA_ENDPOINT
              value: "opc.tcp://plc-gw.line1.local:4840"
          readinessProbe:
            httpGet:
              path: /ready
              port: 8080
            periodSeconds: 2
```

Notes: `strategy: Recreate` is chosen to prevent two active controllers during rollout (a split-brain risk). Production deployments typically add a leader-election or hardware interlock mechanism for redundancy.

---

### Cloud Based Control Implementation

#### Typical Architecture

1. **Edge gateway** collects data from the PLC/field devices (OPC UA, Modbus, fieldbus) and publishes it securely (MQTT over TLS, AMQP, or HTTPS/gRPC).
2. **Ingestion layer** (message broker, stream processor) receives time-stamped telemetry.
3. **Control service** (stateless or state-externalized microservice) computes control actions, often with a warm-started solver for MPC.
4. **Command channel** returns set-points or input sequences to the edge gateway or executor, which validates them (range, rate limits, plausibility) before applying them.
5. **Digital twin / model repository** provides plant models for estimation and optimization.

#### Cloud Control Service Requirements

- **Time stamping and sequence numbers** on all messages to detect staleness and reordering.
- **Idempotent, bounded commands:** each command carries a validity window and is rejected by the edge if expired.
- **Warm-start and solver time limits:** the optimizer returns the best feasible solution within a deadline rather than blocking.
- **Redundancy:** multiple availability zones; but note that failover time itself adds to the control gap, so the edge must be able to ride through it.
- **Protocol choices:** MQTT with QoS 0/1 for telemetry; avoid retransmission-heavy transports for fresh control data, since a retransmitted stale sample is worse than a dropped one. [Inference: this depends on the application's delay tolerance.]

#### Example: Cloud MPC With Edge Executor (Python)

The code below illustrates the edge-side executor that applies a cloud-computed input plan and falls back to a local PID when the plan is missing or expired. It is a simplified scalar illustration; real deployments need real-time scheduling, clock synchronization, and rigorous testing.

```python
from dataclasses import dataclass
from typing import List, Optional


@dataclass
class Plan:
    t0: float               # edge-clock time at which u[0] becomes valid (seconds)
    dt: float               # sample period of the plan (seconds)
    u: List[float]          # feed-forward input sequence from cloud MPC
    ref: List[float]        # predicted reference/output trajectory from cloud


class PID:
    def __init__(self, kp, ki, kd, dt, u_min, u_max):
        self.kp, self.ki, self.kd, self.dt = kp, ki, kd, dt
        self.u_min, self.u_max = u_min, u_max
        self.integral = 0.0
        self.prev_err = 0.0

    def step(self, ref, y):
        err = ref - y
        deriv = (err - self.prev_err) / self.dt
        u_unsat = self.kp * err + self.integral + self.kd * deriv
        u = min(max(u_unsat, self.u_min), self.u_max)
        # conditional integration as simple anti-windup
        if u == u_unsat:
            self.integral += self.ki * err * self.dt
        self.prev_err = err
        return u

    def preload(self, target_u, ref, y):
        """Bumpless transfer: set integral so output matches target_u now."""
        err = ref - y
        self.integral = target_u - self.kp * err
        self.prev_err = err


class HybridExecutor:
    CLOUD_ASSISTED = "CLOUD_ASSISTED"
    EDGE_AUTONOMOUS = "EDGE_AUTONOMOUS"

    def __init__(self, pid: PID, fallback_ref: float, u_min: float, u_max: float):
        self.pid = pid
        self.fallback_ref = fallback_ref
        self.u_min, self.u_max = u_min, u_max
        self.plan: Optional[Plan] = None
        self.mode = self.EDGE_AUTONOMOUS
        self.last_u = 0.0

    def on_plan(self, plan: Plan):
        # In practice: authenticate, check sequence number, range, and rate limits.
        self.plan = plan

    def _select(self, now: float):
        p = self.plan
        if p is not None and now >= p.t0:
            idx = int((now - p.t0) / p.dt)
            if idx < len(p.u):
                return self.CLOUD_ASSISTED, p.ref[idx], p.u[idx]
        return self.EDGE_AUTONOMOUS, self.fallback_ref, 0.0

    def step(self, now: float, y: float) -> float:
        mode, ref, u_ff = self._select(now)
        if mode != self.mode:
            # keep the actuator command continuous across the handover
            self.pid.preload(self.last_u - u_ff, ref, y)
            self.mode = mode
        u = u_ff + self.pid.step(ref, y)
        u = min(max(u, self.u_min), self.u_max)
        self.last_u = u
        return u
```

The fallback authority limits (`u_min`, `u_max`, rate limits) should be set conservatively so that autonomous operation is always safe, even if less efficient.

#### Example: Simulating the Effect of Loop Delay (Python)

This script reproduces the scalar-integrator example $\dot{x} = u(t-\tau)$, $u = -K_p x$ using forward-Euler discretization, to contrast edge-scale and cloud-scale delays.

```python
import numpy as np


def simulate(tau, kp=2.0, T=0.01, t_end=30.0, x0=1.0):
    n = int(t_end / T)
    d = int(round(tau / T))            # delay in samples
    x = np.zeros(n + 1)
    x[0] = x0
    u = np.zeros(n + d + 1)            # u[k] is the input applied at step k
    for k in range(n):
        u[k + d] = -kp * x[k]          # computed from x[k], takes effect d steps later
        x[k + 1] = x[k] + T * u[k]
    return x


for tau in (0.005, 0.05, 0.5, 0.7, 0.9):
    x = simulate(tau)
    print(f"tau={tau:5.3f}s  |x(end)|={abs(x[-1]):.3e}  max|x|={np.max(np.abs(x)):.3e}")
```

**Output (expected qualitative behavior; exact values depend on discretization):** For $\tau = 5$ ms and $50$ ms the state decays smoothly toward zero. For $\tau = 0.5$ s and $0.7$ s the response is increasingly oscillatory but still decays. For $\tau = 0.9$ s, above the theoretical limit of about $0.785$ s, the state grows without bound.

---

### Reliability, Fail-Operational Design, and Degradation

A cloud-assisted architecture must define explicit operating modes and transitions.

```mermaid
stateDiagram-v2
    [*] --> CloudAssisted
    CloudAssisted --> EdgeAutonomous: heartbeat timeout or plan expired
    EdgeAutonomous --> CloudAssisted: link restored and bumpless handover complete
    EdgeAutonomous --> SafeState: edge fault or watchdog trip
    CloudAssisted --> SafeState: safety trip
    SafeState --> EdgeAutonomous: operator reset and checks passed
```

**Key Points**

- **Watchdogs and heartbeats:** both directions monitor liveness; a missed-heartbeat threshold triggers the mode change.
- **Command validity windows:** every cloud command has an expiry timestamp; stale commands are discarded.
- **Bumpless transfer:** controller states (integrators, filters) are initialized at handover so that actuator commands remain continuous.
- **Rate and range limiters at the edge:** the edge enforces plant-protecting limits regardless of what the cloud requests.
- **Independent safety layer:** safety instrumented functions (for example per IEC 61508 / IEC 61511 / ISO 13849) run on dedicated, certified hardware and do not depend on cloud or edge availability.
- **Shadow mode and canary rollout:** new controller versions run in shadow (computing but not actuating) and are compared with the active controller before being granted authority.
- **Redundancy of the edge node:** active/standby or active/active pairs with deterministic state synchronization; failover time must be shorter than the plant's tolerable gap, or the device-level controller must bridge it.
- **Time synchronization:** gPTP (IEEE 802.1AS) or PTP (IEEE 1588) on the plant network, with NTP/PTP-derived time for cloud time stamps. Clock offset directly affects the validity window logic.

---

### Security Considerations

- **Segmentation:** follow IEC 62443 zones and conduits. The control zone should not be reachable from the internet; outbound-only connections from the edge (for example via a broker) reduce the attack surface.
- **Identity and encryption:** mutual TLS with per-device certificates; OPC UA security modes Sign or SignAndEncrypt; certificate lifecycle automation.
- **Zero-trust principles:** authenticate and authorize every service-to-service call, and apply least privilege to control commands.
- **Software supply chain:** signed container images, SBOMs, vulnerability scanning, and controlled promotion pipelines (GitOps) to the edge.
- **Secure update:** staged and reversible over-the-air updates, with rollback.
- **Command integrity:** signature or MAC on set-point and plan messages, plus sanity limits at the edge, so that a compromised cloud account cannot directly drive the plant out of its safe envelope.
- **Data protection:** data residency and intellectual property constraints often motivate edge processing and selective upload.

---

### Cloud-Edge Learning and Digital Twin Integration

- **Train in the cloud, infer at the edge:** models (neural-network surrogates, anomaly detectors, learned controllers) are trained on aggregated fleet data and exported (for example to ONNX) for low-latency inference on edge accelerators.
- **Digital twin synchronization:** the twin receives edge telemetry, is used for what-if optimization, and pushes updated parameters (model coefficients, set-point schedules) back to the edge.
- **Federated learning:** model updates, not raw data, are shared, helping with privacy constraints. [Inference: practical benefit depends on data heterogeneity and communication cost.]
- **Model drift monitoring:** the edge tracks prediction residuals and triggers retraining or fallback to a conservative controller if residuals exceed limits.
- **5G Multi-access Edge Computing (MEC), ETSI:** places application servers inside or near the radio access network, offering a standardized edge hosting environment for mobile assets such as AGVs.

---

### Reference Models and Standards

- **RAMI 4.0** and **IIRA** provide layered reference architectures for Industry 4.0 and industrial internet systems.
- **IEC 61131-3** (PLC languages) and **IEC 61499** (distributed, event-driven function blocks) are the main programming models for portable control logic; IEC 61499 is particularly suited to distributing applications across devices and edge nodes.
- **OPC UA** (IEC 62541) and **OPC UA PubSub** for information modeling and data exchange; **Asset Administration Shell** for digital twin metadata.
- **Open Process Automation Standard (O-PAS)** from The Open Group targets interoperable, vendor-neutral process control based on a distributed control node concept.
- **NAMUR Open Architecture (NOA)** adds a monitoring-and-optimization side channel on top of the core automation, allowing cloud and edge analytics without interfering with the core control loop.
- **IEEE 1934** (OpenFog reference architecture) for fog computing, **ETSI MEC** for multi-access edge computing.
- **IEC 62443** for industrial cybersecurity; **IEC 61508 / 61511 / ISO 13849** for functional safety.

---

### Performance Metrics and Validation

- **Latency:** report percentiles (p50, p99, p99.9, maximum) rather than only the mean, because control stability depends on worst-case delay.
- **Jitter:** standard deviation and peak-to-peak of the loop period or delay.
- **Deadline miss ratio:** fraction of cycles in which the output was not produced before the deadline.
- **Availability:** of the edge node, cloud service, and communication link, considered separately and combined.
- **Control performance indices:** for example integral absolute error and integral squared error,

$$IAE = \int_0^{T_f} |e(t)| \, dt, \qquad ISE = \int_0^{T_f} e(t)^2 \, dt$$

compared across placements (local, edge, cloud) under identical disturbances.

- **Hardware-in-the-loop and network emulation:** test with injected delay, jitter, and loss (for example Linux `tc netem`) and with the plant simulated in real time, to measure degradation and verify mode transitions.
- **Stability verification:** delay-dependent Lyapunov-Krasovskii analysis, linear matrix inequality (LMI) conditions, or switched-system analysis for time-varying delay and dropouts. Analytical bounds are typically conservative; simulation and test complement them.

---

### Worked Scenarios

**Scenario 1: Conveyor line speed control.** A line's velocity loop (cycle 2 ms) runs on a PLC. A cloud service optimizes line speed set-points every minute based on upstream queue state and energy price. Set-points are bounded and rate-limited at the edge. Loss of the cloud link leaves the line running at the last valid set-point.

**Scenario 2: Building HVAC with cloud MPC.** Thermal dynamics have time constants of many minutes, so a cloud RTT of hundreds of milliseconds is negligible. The cloud solves a weather- and tariff-aware MPC every 5–15 minutes; the local controller handles actuator-level control and safety limits. Edge fallback uses the standard scheduled set-points.

**Scenario 3: Vision-guided robot cell.** Image inference runs on an edge GPU (latency tens of milliseconds) feeding target poses to the robot controller, whose servo loops run locally at sub-millisecond rates. The cloud is used only for model training and fleet performance analytics.

**Scenario 4: AGV fleet.** Each AGV runs local obstacle avoidance and safety scanning on board. A site edge server performs traffic management and path planning; the cloud handles fleet-level scheduling and map learning. Private 5G or Wi-Fi 6 connects vehicles, with onboard autonomy covering coverage gaps.

---

### Design Methodology

1. **Characterize the loop:** plant dynamics, required bandwidth, delay margin, tolerance to dropouts, and the consequence of failure.
2. **Compute the latency budget** for each candidate placement, including tail latency, and compare against the delay margin.
3. **Select the placement:** keep fast, safety-relevant loops local; move functions to the edge when they benefit from consolidation or heavier compute; move to the cloud only functions that tolerate the delay or can be made tolerant by prediction or sequence transmission.
4. **Choose compensation techniques** (state prediction, Smith predictor, MPC sequence transmission, event-triggering) matching the delay statistics.
5. **Define degradation modes** and bumpless transfer logic.
6. **Secure the architecture** (segmentation, authentication, signed artifacts, command limits).
7. **Validate** with network emulation, hardware-in-the-loop, and staged rollout (shadow, canary).
8. **Operate:** monitor latency, deadline misses, and control quality continuously; maintain update and rollback procedures.

**Common Pitfalls**

- Judging feasibility by mean latency instead of worst-case or tail latency.
- Ignoring clock offset between cloud and edge when using timestamps for validity windows.
- Using reliable (retransmitting) transports for time-critical control data, which delays fresh data behind stale data.
- Allowing two controllers to command the same actuator during failover or rollout (split brain).
- Letting cloud outages propagate to the plant because no autonomous fallback exists.
- Over-trusting cloud-supplied commands without local range, rate, and plausibility checks.
- Running containerized control on a general-purpose kernel configuration and expecting deterministic timing without isolation and tuning.
- Treating delay as constant when the network introduces significant jitter, invalidating fixed-delay compensation.

**Conclusion**

Cloud based and edge based control are complementary placement strategies for the same control problem. The edge provides low-latency, deterministic, autonomous execution close to the process; the cloud provides scale, global optimization, and learning. Robust Industry 4.0 architectures decide placement per control function using a quantitative latency budget and delay-margin analysis, apply delay-tolerant control techniques where functions are moved away from the device, and always retain a local, safe fallback.

---

### Related Topics

**Related Topics**

- Networked Control Systems stability under delay and packet loss (Lyapunov-Krasovskii, LMIs)
- Event-triggered and self-triggered control
- Model Predictive Control (explicit MPC, embedded MPC, distributed MPC)
- Time-Sensitive Networking (TSN) configuration and scheduling
- OPC UA PubSub and OPC UA FX
- 5G URLLC, network slicing, and multi-access edge computing
- Virtual PLCs and software-defined automation
- IEC 61499 and Eclipse 4diac application design
- Real-time Linux tuning (PREEMPT_RT, CPU isolation, cyclictest)
- Kubernetes at the industrial edge (K3s, KubeEdge) and GitOps deployment
- Digital twins and the Asset Administration Shell
- Industrial cybersecurity (IEC 62443) and zero-trust architectures
- Federated learning and edge AI deployment
- Fault-tolerant and redundant control architectures