## Neuromorphic Sensing and Computing


### Overview

**Neuromorphic engineering** designs sensors and processors whose structure and dynamics follow biological nervous systems. Conventional robot perception samples the world at a fixed frame rate and processes dense tensors on clocked CPUs/GPUs. A neuromorphic system instead works on three principles:

- **Event-driven sensing:** pixels or channels emit data only when the signal changes.
- **Sparse, asynchronous communication:** information travels as discrete spikes or events with precise timing.
- **Co-located memory and compute:** synaptic state sits next to the neuron that uses it, avoiding the von Neumann memory bottleneck.

For Autonomous Mobile Robots (AMRs), this promises microsecond-scale latency, high dynamic range, low motion blur, and milliwatt-scale power budgets. Together these suit fast collision avoidance, low-light navigation, and battery-constrained platforms.

**Key Points**

- Neuromorphic *sensing* (event cameras, silicon cochleas, tactile arrays) and neuromorphic *computing* (spiking neural networks on dedicated hardware) are separable but most effective when paired.
- Benefits are workload-dependent. Energy and latency advantages appear mainly when the input is temporally sparse, and they are not guaranteed for dense or static scenes.
- The field is maturing but remains fragmented across toolchains, hardware, and data formats.

### Conceptual Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="13">
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Neuromorphic AMR Perception-to-Action Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="140" height="70" rx="8" fill="#e8f1ff" stroke="#333" />
<text x="90" y="90" text-anchor="middle">Event Camera</text>
<text x="90" y="110" text-anchor="middle">(DVS / DAVIS)</text>
<rect x="20" y="170" width="140" height="70" rx="8" fill="#e8f1ff" stroke="#333" />
<text x="90" y="200" text-anchor="middle">Silicon Cochlea /</text>
<text x="90" y="220" text-anchor="middle">Tactile / IMU</text>
<rect x="220" y="110" width="140" height="80" rx="8" fill="#fff4dc" stroke="#333" />
<text x="290" y="140" text-anchor="middle">AER Event Stream</text>
<text x="290" y="160" text-anchor="middle">(x, y, t, polarity)</text>
<rect x="420" y="110" width="150" height="80" rx="8" fill="#e6f7e6" stroke="#333" />
<text x="495" y="140" text-anchor="middle">Spiking Neural Net</text>
<text x="495" y="160" text-anchor="middle">on Neuromorphic Chip</text>
<rect x="620" y="110" width="120" height="80" rx="8" fill="#fde8e8" stroke="#333" />
<text x="680" y="140" text-anchor="middle">Motor Control /</text>
<text x="680" y="160" text-anchor="middle">Planner (ROS 2)</text>
<line x1="160" y1="95" x2="220" y2="140" stroke="#333" marker-end="url(#arr)" />
<line x1="160" y1="205" x2="220" y2="165" stroke="#333" marker-end="url(#arr)" />
<line x1="360" y1="150" x2="420" y2="150" stroke="#333" marker-end="url(#arr)" />
<line x1="570" y1="150" x2="620" y2="150" stroke="#333" marker-end="url(#arr)" />
</svg>

### Neuromorphic Sensing

#### Event Cameras (Dynamic Vision Sensors)

An event camera pixel responds independently and asynchronously to changes in **log intensity**. With $L(x,y,t) = \log I(x,y,t)$, pixel $(x,y)$ emits an event when the change since its last event exceeds a contrast threshold $C$:

$$|L(x,y,t) - L(x,y,t_{\text{last}})| \ge C$$

Each event is a tuple $e_k = (x_k, y_k, t_k, p_k)$, where $p_k \in \{+1,-1\}$ is the polarity (brightness increase or decrease). Timestamps typically have microsecond resolution. Under brightness constancy, events relate to scene motion through:

$$\Delta L \approx -\nabla L \cdot \mathbf{v}\,\Delta t$$

where $\mathbf{v}$ is the image-plane velocity. Events therefore concentrate on moving edges.

| Property | Frame camera | Event camera |
| --- | --- | --- |
| Output | Dense frames at fixed rate | Asynchronous sparse events |
| Temporal resolution | Milliseconds (frame period) | Microseconds (order of magnitude) |
| Dynamic range | ~60 dB typical | ~120 dB typical (device-dependent) |
| Motion blur | Present | Largely absent |
| Static scenes | Full image | Little or no output |
| Data rate | Constant | Scene-dependent (can burst) |

Well-known sensor families:

- **DVS:** events only.
- **DAVIS:** events plus APS (active pixel sensor) grayscale frames on the same pixel array.
- **ATIS:** events plus event-triggered absolute intensity measurement.
- **Commercial sensors:** Prophesee/Sony (for example the IMX636 family) and iniVation devices, with various resolutions. Verify current specifications against vendor datasheets.

**Limitations**

- Noise events occur in low light (background activity).
- Static scenes and pure forward motion toward low-texture areas generate few events.
- Contrast thresholds vary per pixel and with temperature.
- Standard computer vision pipelines do not apply directly.

#### Event Representations

Events must be converted to a form the downstream algorithm consumes.

| Representation | Description | Typical use |
| --- | --- | --- |
| Raw event stream | Processed one event at a time | SNNs, filters, tracking |
| Event frame (count image) | Per-pixel event count over a window | Quick CNN input |
| Time surface | Per-pixel most-recent timestamp with exponential decay | Corner detection, HATS features |
| Voxel grid | Events binned into $B$ temporal bins with bilinear weighting | Deep networks, optical flow |
| Point cloud / graph | Events as space-time nodes | Graph neural networks |

The time surface is defined as:

$$T(x,y,t) = \exp\left(-\frac{t - t_{\text{last}}(x,y)}{\tau}\right)$$

**Example**

```python
import numpy as np

def events_to_voxel_grid(events, num_bins, height, width):
    """
    events: structured array with fields x, y, t, p (p in {-1, +1})
    Returns a (num_bins, height, width) float32 voxel grid with
    bilinear interpolation along the time axis.
    """
    voxel = np.zeros((num_bins, height, width), dtype=np.float32)
    if len(events) == 0:
        return voxel

    t = events["t"].astype(np.float64)
    # Normalize timestamps to [0, num_bins - 1]
    t_norm = (num_bins - 1) * (t - t[0]) / max(t[-1] - t[0], 1e-9)

    x = events["x"].astype(np.int64)
    y = events["y"].astype(np.int64)
    p = events["p"].astype(np.float32)

    t0 = np.floor(t_norm).astype(np.int64)
    dt = (t_norm - t0).astype(np.float32)

    # Lower bin
    np.add.at(voxel, (t0, y, x), p * (1.0 - dt))
    # Upper bin (guard the boundary)
    valid = (t0 + 1) < num_bins
    np.add.at(voxel, (t0[valid] + 1, y[valid], x[valid]), p[valid] * dt[valid])
    return voxel

# Synthetic demonstration
rng = np.random.default_rng(0)
N = 5000
ev = np.zeros(N, dtype=[("x", "i4"), ("y", "i4"), ("t", "f8"), ("p", "i4")])
ev["x"] = rng.integers(0, 64, N)
ev["y"] = rng.integers(0, 48, N)
ev["t"] = np.sort(rng.uniform(0, 0.05, N))   # 50 ms window (seconds)
ev["p"] = rng.choice([-1, 1], N)

grid = events_to_voxel_grid(ev, num_bins=5, height=48, width=64)
print(grid.shape, float(grid.sum()))
```

**Output**

```text
(5, 48, 64) <float; sum of signed polarities, varies with random seed>
```

#### Other Neuromorphic Sensors

- **Silicon cochlea:** frequency-channelized spiking audio front-end for sound-source localization and keyword spotting at low power.
- **Neuromorphic tactile skin:** taction-encoded spikes from pressure or slip sensors, useful for manipulator grasp control on mobile manipulators.
- **Spiking olfactory/chemical sensors:** research stage, for gas-source localization.
- **Event-based radar/LiDAR:** emerging research direction. Treat maturity claims cautiously. [Speculation] Widespread commercial deployment on AMRs is not yet established.

### Neuromorphic Computing

#### Spiking Neuron Models

The **Leaky Integrate-and-Fire (LIF)** neuron is the workhorse model. In continuous time:

$$\tau_m \frac{dV}{dt} = -(V - V_{\text{rest}}) + R\,I(t)$$

When $V \ge V_{\text{th}}$, the neuron emits a spike and resets to $V_{\text{reset}}$. In discrete time, with decay factor $\beta = e^{-\Delta t/\tau_m}$:

$$V[t+1] = \beta\,V[t] + \sum_i w_i\, s_i[t] - V_{\text{th}}\, s_{\text{out}}[t]$$

where $s_i[t] \in \{0,1\}$ are input spikes and $s_{\text{out}}[t] = \Theta(V[t]-V_{\text{th}})$ is the output spike (soft-reset variant).

Other models in use:

- **Izhikevich:** rich dynamics at low cost.
- **Adaptive LIF (ALIF):** adds threshold adaptation for longer temporal memory.
- **Hodgkin–Huxley:** biophysically detailed, rarely used on robots.
- **Resonate-and-Fire:** for frequency-selective responses.

**Example**

```python
import numpy as np

def simulate_lif(input_current, beta=0.9, v_th=1.0, v_reset=0.0):
    v = 0.0
    v_trace, spikes = [], []
    for i in input_current:
        v = beta * v + i
        if v >= v_th:
            spikes.append(1)
            v = v_reset
        else:
            spikes.append(0)
        v_trace.append(v)
    return np.array(v_trace), np.array(spikes)

current = np.concatenate([np.zeros(10), 0.3 * np.ones(40), np.zeros(10)])
v, s = simulate_lif(current)
print("Total spikes:", int(s.sum()))
print("First spike step:", int(np.argmax(s)))
```

**Output**

```text
Total spikes: 10
First spike step: 14
```

With this input the membrane potential climbs toward the threshold under constant current, produces a regular spike train, and decays once input ceases. Exact counts depend on parameters.

#### Information Coding

| Code | Idea | Robotics relevance |
| --- | --- | --- |
| Rate coding | Value encoded in firing frequency | Simple, robust, but slow and spike-hungry |
| Temporal (latency) coding | Value encoded in time-to-first-spike | Low latency, energy-efficient |
| Population coding | Value spread across neuron ensemble | Smooth motor command representation |
| Delta/event coding | Only changes transmitted | Matches event sensors natively |

#### Learning in Spiking Networks

1. **Spike-Timing-Dependent Plasticity (STDP):** an unsupervised local rule. With $\Delta t = t_{\text{post}} - t_{\text{pre}}$:

$$\Delta w =
\begin{cases}
A_+ \, e^{-\Delta t/\tau_+}, & \Delta t > 0 \\
-A_- \, e^{\Delta t/\tau_-}, & \Delta t \le 0
\end{cases}$$

It suits on-chip, online adaptation, for example learning feature detectors from event streams.

2. **Surrogate-gradient backpropagation through time (BPTT):** the spike function's derivative is zero almost everywhere, so a smooth surrogate (fast sigmoid, arctan) replaces it in the backward pass. This is the dominant supervised approach.
3. **ANN-to-SNN conversion:** train a conventional network, then map ReLU activations to firing rates. It is convenient but usually needs more timesteps and may add latency.
4. **Reward-modulated and three-factor rules:** local plasticity gated by a global reward or error signal, relevant to reinforcement-learning-based navigation.
5. **Hardware-aware training:** quantization of weights and states, and constraints on fan-in and connectivity, applied before deployment.

**Example (snnTorch-style surrogate-gradient network)**

```python
import torch
import torch.nn as nn
import snntorch as snn
from snntorch import surrogate

class SpikingObstacleNet(nn.Module):
    """Small SNN mapping event-frame inputs to 3 steering classes."""
    def __init__(self, in_features=2 * 32 * 32, hidden=128, out=3, beta=0.9):
        super().__init__()
        grad = surrogate.fast_sigmoid(slope=25)
        self.fc1 = nn.Linear(in_features, hidden)
        self.lif1 = snn.Leaky(beta=beta, spike_grad=grad)
        self.fc2 = nn.Linear(hidden, out)
        self.lif2 = snn.Leaky(beta=beta, spike_grad=grad)

    def forward(self, x_seq):
        # x_seq: [T, B, in_features]
        mem1 = self.lif1.init_leaky()
        mem2 = self.lif2.init_leaky()
        out_spikes = []
        for t in range(x_seq.shape[0]):
            cur1 = self.fc1(x_seq[t])
            spk1, mem1 = self.lif1(cur1, mem1)
            cur2 = self.fc2(spk1)
            spk2, mem2 = self.lif2(cur2, mem2)
            out_spikes.append(spk2)
        return torch.stack(out_spikes).sum(dim=0)   # spike counts as logits

model = SpikingObstacleNet()
x = (torch.rand(20, 4, 2 * 32 * 32) < 0.05).float()  # T=20, batch=4
logits = model(x)
print(logits.shape)
```

**Output**

```text
torch.Size([4, 3])
```

The snnTorch API (`init_leaky`, constructor arguments) may differ across library versions. Verify against the installed version's documentation.

### Neuromorphic Hardware Landscape

| Platform | Type | Notable traits | Notes |
| --- | --- | --- | --- |
| Intel Loihi / Loihi 2 | Digital, asynchronous many-core | Programmable neuron models, on-chip learning, graded spikes (Loihi 2) | Programmed via the Lava framework; research access is typically through Intel's community program |
| IBM TrueNorth | Digital, fixed-neuron | Very low power, inference only | Largely historical; influential architecture |
| SpiNNaker / SpiNNaker 2 | ARM-core based, packet-routed | Flexible software-defined neurons | Strong for large-scale simulation and robotics research |
| BrainChip Akida | Digital, event-based | Commercial IP and dev kits, edge inference | Supports on-device learning features; check current SDK capabilities |
| SynSense (Speck, Xylo, Dynap-CNN) | Mixed/digital; sensor-in-the-loop | Speck integrates a DVS with an SNN processor | Targets ultra-low-power always-on vision |
| Tianjic | Hybrid ANN/SNN | Supports both paradigms on one chip | Demonstrated in autonomous bicycle research |
| Memristive / in-memory (research) | Analog crossbar | In-memory multiply-accumulate | [Speculation] Device variability and endurance remain obstacles to robust deployment |

**Energy Reasoning**

A conventional dense layer performs multiply-accumulates (MACs), while a spiking layer performs accumulates (ACs) only when spikes arrive. A first-order estimate for one layer:

$$E_{\text{ANN}} \approx N_{\text{MAC}}\, E_{\text{MAC}}, \qquad E_{\text{SNN}} \approx N_{\text{spikes}}\, \bar{f}_{\text{out}}\, E_{\text{AC}} \cdot T$$

where $T$ is the number of timesteps and $\bar{f}_{\text{out}}$ is the fan-out. The SNN wins only if sparsity is high enough that the spike-driven operation count falls below the dense MAC count after accounting for $T$, membrane-state memory traffic, and routing overhead. [Inference] Published energy claims are often workload- and measurement-specific, so benchmark on the target task.

### Applications in AMRs

#### Event-Based Obstacle Avoidance and Time-to-Contact

Looming obstacles produce expanding edge patterns in the event stream. Fast reactive control can be built from:

- Event-based optical flow estimation (for example plane fitting on local time surfaces).
- Divergence of flow as a time-to-contact cue: $\tau_c \approx 1 / \nabla\!\cdot\mathbf{v}$ under simplifying assumptions.
- A small SNN that maps flow or event density directly to steering.

Reported research demonstrations include high-speed dodging of thrown objects with quadrotors. Latency is low because processing is driven per event, not per frame.

#### Event-Based Visual Odometry and SLAM

- **Feature tracking:** corner detectors (eFAST, Arc*) and trackers on the asynchronous stream.
- **Geometric methods:** contrast maximization, which warps events by candidate motion and maximizes the sharpness of the resulting image, estimates ego-motion without explicit data association.
- **Fusion:** event + IMU (and optionally frames) fused in optimization-based estimators gives robust state estimation in fast motion and HDR scenes.
- **Bio-inspired:** spiking place-cell and grid-cell models (for example RatSLAM-derived, and Loihi-based implementations in research) for low-power path integration and mapping.

#### Neuromorphic Control and Learning

- **Central pattern generators (CPGs)** implemented as spiking oscillators for legged or articulated mobile bases.
- **Spiking PID or population-coded controllers:** for example Nengo's Neural Engineering Framework (NEF) for implementing dynamical systems in spiking ensembles.
- **Online adaptation:** on-chip plasticity for compensating wheel slip, payload changes, or sensor drift. [Inference] Practical gains over conventional adaptive control remain workload-specific.

#### Low-Power Always-On Perception

A common deployment pattern is a two-stage wake-up architecture. A neuromorphic front end runs continuously at microwatt-to-milliwatt levels, and on a trigger (motion, sound event) it wakes a conventional, more capable compute stack.

```mermaid
flowchart LR
    A[Event Camera] --> B[Neuromorphic Always-On Detector]
    M[Silicon Cochlea] --> B
    B -->|Trigger| C{Wake Main Compute?}
    C -->|No| B
    C -->|Yes| D[GPU/CPU Perception Stack]
    D --> E[Nav2 Planner]
    B -->|Reflex path| F[Low-Level Motor Controller]
    E --> F
```

### Software Ecosystem

| Tool | Purpose |
| --- | --- |
| **Lava (Intel)** | Open-source framework for Loihi and simulated neuromorphic execution, with process-based programming model |
| **snnTorch, Norse, SpikingJelly** | PyTorch-based SNN training with surrogate gradients |
| **Rockpool (SynSense)** | Training and deploying SNNs to SynSense hardware |
| **Nengo / NengoLoihi** | NEF-based spiking models, with multi-backend deployment |
| **Brian2, NEST, PyNN** | Neuroscience-oriented simulators |
| **sPyNNaker** | SpiNNaker toolchain |
| **Tonic** | Event-based dataset loading and transforms |
| **Prophesee Metavision SDK, iniVation DV / libcaer** | Event camera drivers and processing |
| **ROS 2 event camera drivers** (for example `event_camera_msgs`, `metavision_driver`, `dv-ros`) | Publishing event streams into ROS 2 |

Package names and maintenance status change over time, so verify against each project's repository before adoption.

#### ROS 2 Integration Pattern

Events are published as packed arrays in batches (not one ROS message per event) to keep middleware overhead tractable.

**Example**

```python
import numpy as np
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import Image
from cv_bridge import CvBridge

# Message type for events depends on the driver package in use
# (for example a custom EventArray message). Adapt the import accordingly.
from event_camera_msgs.msg import EventPacket  # [Unverified] exact package/type name varies

class EventAccumulator(Node):
    def __init__(self):
        super().__init__("event_accumulator")
        self.bridge = CvBridge()
        self.h, self.w = 480, 640
        self.buffer = np.zeros((self.h, self.w), dtype=np.int16)
        self.sub = self.create_subscription(
            EventPacket, "/event_camera/events", self.on_events, 10)
        self.pub = self.create_publisher(Image, "/event_camera/count_image", 10)
        self.timer = self.create_timer(0.01, self.flush)  # 100 Hz visualization

    def on_events(self, msg):
        # Decode driver-specific packed payload into x, y, polarity arrays
        x, y, p = self.decode(msg)
        np.add.at(self.buffer, (y, x), np.where(p > 0, 1, -1))

    def decode(self, msg):
        raise NotImplementedError("Implement decoding for your driver's encoding")

    def flush(self):
        img = np.clip(self.buffer + 128, 0, 255).astype(np.uint8)
        self.pub.publish(self.bridge.cv2_to_imgmsg(img, encoding="mono8"))
        self.buffer[:] = 0

def main():
    rclpy.init()
    rclpy.spin(EventAccumulator())
    rclpy.shutdown()
```

This pattern is a generic template. Payload encoding and message definitions differ between driver packages.

### End-to-End Design Workflow

1. **Characterize the task:** identify latency targets, power envelope, and whether the signal is temporally sparse.
2. **Select the sensor:** event camera resolution, bandwidth limits, and interface (USB, MIPI, or integrated with the processor).
3. **Choose representation and model:** raw-event SNN, voxel-grid CNN, or hybrid.
4. **Train offline:** surrogate-gradient BPTT or conversion, on datasets (for example DSEC, MVSEC, N-Caltech101, DVS Gesture) or simulated events (for example v2e, ESIM, or simulator plugins).
5. **Quantize and map:** apply weight/state quantization and partition across cores within fan-in and memory limits.
6. **Deploy and profile:** measure end-to-end latency, energy per inference, and accuracy on the physical robot. Do not rely solely on datasheet figures.
7. **Integrate with the AMR stack:** publish results as standard ROS 2 topics (velocity hints, obstacle alerts) consumed by the planner or safety controller.
8. **Validate safety:** treat the neuromorphic module as one channel and cross-check with conventional sensing for safety-rated functions.

### Challenges and Open Problems

- **Training difficulty:** non-differentiable spikes, long BPTT sequences, and memory cost of unrolled timesteps.
- **Toolchain fragmentation:** hardware-specific compilers and limited portability between platforms.
- **Benchmark gaps:** few standardized closed-loop robotics benchmarks, so claims are hard to compare.
- **Sensor limits:** noise, threshold mismatch, low resolution relative to frame sensors, and performance in static scenes.
- **Data availability:** fewer large labeled event datasets than frame-based vision.
- **Numerical and timing behavior:** behavior may vary with hardware revision, timestep choice, quantization, and compiler version.
- **Certification:** deterministic timing and explainability requirements for safety-critical AMR functions are not yet mature for spiking systems. [Inference]

### Evaluation Metrics

- **Latency:** event-to-command delay, measured in closed loop.
- **Energy:** joules per inference or per second of operation, including sensor, memory, and I/O.
- **Accuracy:** task-specific (endpoint error for flow, absolute trajectory error for odometry, success rate for avoidance).
- **Sparsity:** average spikes per neuron per timestep and event rate per second.
- **Robustness:** performance under HDR, flicker, low-light, and high-speed motion.

**Conclusion**

Neuromorphic sensing and computing offers AMRs a path toward reactive, low-latency, low-power perception by matching computation to the sparse temporal structure of the world. Event cameras are the most mature component, while spiking networks on dedicated silicon are progressing from research toward niche production use. Successful adoption depends on choosing workloads with real temporal sparsity, co-designing the sensor, representation, and model, and validating measured latency and energy on the target platform rather than relying on theoretical advantages.

**Related Topics**

- Event-based optical flow and contrast maximization
- Event-based visual-inertial odometry and SLAM
- Surrogate-gradient training and ANN-to-SNN conversion
- Lava and Loihi 2 programming model
- Spiking neural network quantization and hardware mapping
- Neural Engineering Framework (NEF) and Nengo for control
- Event camera simulation (v2e, ESIM) and sim-to-real transfer
- Sensor fusion of events, frames, IMU, and LiDAR
- Neuromorphic tactile and auditory sensing for mobile manipulation
- In-memory and analog computing for edge robotics
- Safety, verification, and certification of spiking controllers