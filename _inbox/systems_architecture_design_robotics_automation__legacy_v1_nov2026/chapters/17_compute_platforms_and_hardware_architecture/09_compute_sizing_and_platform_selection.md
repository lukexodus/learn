## Compute Sizing and Platform Selection

### Overview

**Compute sizing** is the quantitative process of estimating how much processing, memory, bandwidth, I/O, and power a robotic or automation system needs, including margin for worst-case timing, thermal limits, and future growth. **Platform selection** is the structured choice of hardware (microcontroller, real-time processor, application SoC, embedded GPU module, x86 industrial computer, FPGA, or a combination) and the supporting software ecosystem that satisfies those sized requirements at acceptable cost, risk, and lifecycle.

The two activities are inseparable. Sizing without a candidate platform produces abstract numbers that cannot be validated; selection without sizing produces choices driven by marketing figures (peak TOPS, core counts) rather than by the workload. A sound process moves from requirements to workload characterization, to demand estimates with margins, to candidate filtering, to scoring, to prototype validation, and back to sizing whenever measurement contradicts estimates.

**Key Points**

- Size against the *worst-case sustained* workload, not the average or the datasheet peak.
- Separate workloads by timing class (hard real-time, soft real-time, throughput, background); they usually belong on different compute domains.
- Vendor peak TOPS figures overstate delivered performance; achievable utilization on real models is often a fraction of peak and must be measured.
- Memory bandwidth, I/O interfaces, thermal envelope, and software support frequently decide the outcome more than raw compute.
- Every estimate in this material is a starting point. Numbers marked as heuristics should be replaced by measurements on the actual target.

### Platform Selection Funnel

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 465" width="760" height="465" font-family="sans-serif">
<rect x="0" y="0" width="760" height="465" fill="#ffffff" />
<text x="380" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Platform Selection Funnel (svg_diagram)</text>
<rect x="60" y="44" width="640" height="46" fill="#dbeafe" stroke="#444" />
<text x="380" y="72" font-size="14" text-anchor="middle" fill="#111">1. Requirements and constraints (function, timing, safety, environment, cost)</text>
<rect x="95" y="98" width="570" height="46" fill="#dbeafe" stroke="#444" />
<text x="380" y="126" font-size="14" text-anchor="middle" fill="#111">2. Workload characterization (rates, deadlines, ops, bytes, footprint)</text>
<rect x="130" y="152" width="500" height="46" fill="#cffafe" stroke="#444" />
<text x="380" y="180" font-size="14" text-anchor="middle" fill="#111">3. Demand sizing with utilization and growth margins</text>
<rect x="165" y="206" width="430" height="46" fill="#d1fae5" stroke="#444" />
<text x="380" y="234" font-size="14" text-anchor="middle" fill="#111">4. Gating filters: long-list to short-list</text>
<rect x="200" y="260" width="360" height="46" fill="#dcfce7" stroke="#444" />
<text x="380" y="288" font-size="14" text-anchor="middle" fill="#111">5. Weighted scoring and sensitivity</text>
<rect x="235" y="314" width="290" height="46" fill="#fef9c3" stroke="#444" />
<text x="380" y="342" font-size="14" text-anchor="middle" fill="#111">6. Prototype and validate on target</text>
<rect x="270" y="368" width="220" height="46" fill="#ffedd5" stroke="#444" />
<text x="380" y="396" font-size="14" text-anchor="middle" fill="#111">7. Decision and lifecycle plan</text>

<text x="380" y="444" font-size="12" text-anchor="middle" fill="#111">Any failed validation feeds back to sizing (step 3) or to candidate selection (step 4).</text>

</svg>

### Requirements Elicitation

Sizing begins with requirements expressed as measurable quantities. Ambiguous statements ("real-time", "fast enough") must be converted into numbers with units.

| Category | Example measurable requirements |
| --- | --- |
| Functional | Number and type of sensors, actuators, axes; supported algorithms (SLAM, DNN detection, motion planning); autonomy level |
| Timing | Control loop rates (for example 1 kHz servo loop), end-to-end latency budgets (sensor to actuator), allowed jitter, deadline miss policy (hard vs. soft) |
| Throughput | Frames per second per camera, points per second per LiDAR, inferences per second per model |
| Safety | Target safety integrity (for example a performance level or SIL), safe stop time, required diagnostic coverage |
| Environmental | Ambient temperature range, shock and vibration, ingress protection, EMC class, fanless requirement |
| Power | Power envelope (W), battery capacity, allowed idle and peak draw |
| Physical | Size, weight, connector types, mounting |
| Lifecycle | Years of supply availability, software support duration, field-update method |
| Cost | Unit cost target at volume, non-recurring engineering (NRE) budget, certification budget |
| Compliance and security | Applicable standards, secure boot, encrypted storage, remote-update authentication |

**Latency budgets from physical requirements.** Many timing requirements derive from safety or dynamics. A vehicle moving at speed $v$ travels a distance $d = v \cdot L$ during a total reaction latency $L$. For a mobile robot at 1.5 m/s with a 200 ms perception-to-actuation latency, $d = 1.5 \times 0.2 = 0.3$ m of travel before the response begins, which directly limits the allowable sensing range and braking margin. Tightening the budget to 100 ms halves that distance.

### Workload Taxonomy

Classifying each function by timing class determines its compute domain.

| Timing class | Typical rate | Deadline character | Typical compute demand | Suitable compute domain |
| --- | --- | --- | --- | --- |
| Hard real-time control | 1-20 kHz (current, velocity, position loops) | Missed deadline is a failure; jitter of microseconds matters | Small, fixed cost (tens to hundreds of microseconds) | MCU, real-time core (Cortex-R or M class), FPGA, dedicated drive electronics |
| Firm/soft real-time estimation and planning | 50-1000 Hz state estimation; 10-100 Hz local planning | Occasional misses tolerated with degraded quality | Moderate CPU, sometimes floating-point or vector heavy | Real-time capable CPU cores, RTOS or tuned Linux |
| Perception throughput | 10-60 Hz per sensor | Latency and throughput both matter; queues can build | Very high (DNN inference, point-cloud processing, stereo) | GPU, NPU/DLA, FPGA, vector-capable CPU |
| Mapping, localization, global planning | 1-20 Hz | Soft; results age gracefully | Moderate to high; memory-heavy maps | Application CPU cores, GPU offload for parts |
| Background services | Best effort | None | Low to moderate | Any leftover capacity, isolated from real-time domains |
| Safety monitoring | Fixed, often 100 Hz-1 kHz | Deterministic, independent of the main compute | Small | Safety-rated MCU or safety PLC |

### Sizing Methodology

**Step 1: Enumerate pipelines and tasks.** List every periodic task and event-driven pipeline with its rate, deadline, and data sources. Include middleware, drivers, logging, visualization, and health monitoring, since these consume resources and cause interference.

**Step 2: Characterize each task.** For each, estimate or measure:

- compute cost (CPU worst-case execution time $C_i$, or operations per inference $F_m$),
- memory footprint (resident set, model weights, buffers),
- memory traffic (bytes per second read and written),
- I/O (interface, bandwidth, interrupt rate),
- timing sensitivity (deadline, jitter tolerance).

**Step 3: Compute demand.** The principal formulas follow.

*CPU utilization of periodic tasks.* With worst-case execution time $C_i$ and period $T_i$:

$$U = \sum_{i} \frac{C_i}{T_i}$$

*DNN accelerator demand.* With inference rate $r_m$ (per second) and operations per inference $F_m$ for model $m$, achievable utilization $\eta$ (fraction of peak actually delivered), and headroom factor $h \ge 1$:

$$P_{req} = \frac{h}{\eta} \sum_{m} r_m F_m$$

*Memory capacity.*

$$M_{total} = M_{OS} + M_{middleware} + \sum_m M_{model,m} + M_{buffers} + M_{maps} + M_{headroom}$$

*End-to-end latency.* For a chain of stages, worst-case latency is the sum of per-stage worst-case latencies, and each asynchronously sampled periodic stage can add up to one full period of waiting:

$$L_{e2e} = \sum_{i} \left( L_{proc,i} + T_{wait,i} \right)$$

*Multicore speedup limit (Amdahl's law).* If a fraction $p$ of a task is parallelizable across $n$ cores:

$$S = \frac{1}{(1-p) + p/n}$$

A task with $p = 0.8$ gains at most a $5\times$ speedup no matter how many cores are added, so serial sections and synchronization must be sized separately.

**Step 4: Add margins.** Common heuristics (marked [Inference]; adapt to program risk):

- keep average CPU utilization of soft real-time domains at or below roughly 60-70%;
- keep real-time task sets comfortably below their schedulability bound;
- design accelerators to a sustained, not burst, throughput;
- reserve growth of 1.5x to 3x over the lifecycle for models and features that will be added after release;
- derate all performance to worst-case ambient temperature.

**Step 5: Convert to platform requirements.** The result is a requirement vector: real-time core count and speed, accelerator dense TOPS at a stated precision, memory capacity and sustained bandwidth, interface counts, power, and thermal limits.

**Step 6: Validate by measurement.** Run representative workloads on candidate hardware or development kits, measure real values, and update the model.

### Sizing Real-Time CPU Workloads

Hard and firm real-time tasks are sized by *schedulability analysis*, not by average utilization. Two results are widely used for a single processor with fixed-priority preemptive scheduling.

**Refresher: Rate Monotonic Scheduling (RMS).** Priorities are assigned by period (shorter period, higher priority). A sufficient (not necessary) utilization test for $n$ independent periodic tasks with deadlines equal to periods is:

$$U \le n\left(2^{1/n} - 1\right)$$

For $n = 4$ the bound is about 0.757; it approaches $\ln 2 \approx 0.693$ as $n$ grows. Earliest Deadline First (EDF) scheduling can reach $U \le 1$ on a single processor.

**Refresher: Response-Time Analysis (RTA).** An exact test for fixed-priority tasks computes the worst-case response time $R_i$ of task $i$ by fixed-point iteration, where $hp(i)$ is the set of higher-priority tasks:

$$R_i = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

The task set is schedulable if $R_i \le D_i$ for every task.

**Example**

A control computer runs four tasks (times in microseconds; priorities by rate monotonic order):

```python
import math

def ceil_div(a, b):
    return -(-a // b)

def response_times(tasks):
    """tasks: list of (name, C_us, T_us), sorted highest priority first (shortest T first)."""
    results = {}
    for i, (name, C, T) in enumerate(tasks):
        R = C
        while True:
            interference = sum(ceil_div(R, Tj) * Cj for (_, Cj, Tj) in tasks[:i])
            R_next = C + interference
            if R_next == R:
                break
            if R_next > T:              # deadline = period; already unschedulable
                R = R_next
                break
            R = R_next
        results[name] = R
    return results

tasks = [
    ("joint_servo",     200,  1000),   # 1 kHz
    ("state_estimator", 800,  5000),   # 200 Hz
    ("mpc_controller", 2500, 10000),   # 100 Hz
    ("safety_monitor", 1000, 20000),   # 50 Hz
]

U = sum(C / T for _, C, T in tasks)
n = len(tasks)
bound = n * (2 ** (1 / n) - 1)
print(f"U = {U:.3f}, RMS bound = {bound:.3f}")
for name, R in response_times(tasks).items():
    T = next(t for (nm, _, t) in tasks if nm == name)
    print(f"{name:16s} R = {R:5d} us  deadline = {T:6d} us  {'OK' if R <= T else 'MISS'}")
```

**Output** (computed from the algorithm above)

| Task | C (us) | T (us) | Worst-case response R (us) | Result |
| --- | --- | --- | --- | --- |
| joint_servo | 200 | 1000 | 200 | OK |
| state_estimator | 800 | 5000 | 1000 | OK |
| mpc_controller | 2500 | 10000 | 4300 | OK |
| safety_monitor | 1000 | 20000 | 6500 | OK |

Total utilization is $0.20 + 0.16 + 0.25 + 0.05 = 0.66$, below the four-task RMS bound of about 0.757, so both tests agree.

**Cautions when applying this to real hardware**

- $C_i$ must be a *measured worst-case* under load, not a typical run. Cache and DRAM contention from other cores, GPUs, and DMA masters can inflate execution time; apply an inflation factor established by stress testing.
- Include interrupt handlers, context-switch cost, and kernel activity as additional high-priority load.
- On multicore processors, the single-processor bounds apply per core with *partitioned* scheduling (each task pinned). Global scheduling across cores has different, more complex analysis.
- Shared resources (locks, buses) introduce blocking terms that RTA extensions must include.
- Behavior varies with the operating system, kernel configuration, and hardware; validate with latency measurement tools on the target.

### Sizing DNN and Perception Workloads

**Peak versus delivered.** Accelerator datasheets quote *peak* tera-operations per second (TOPS), usually for INT8 and often including structured sparsity, which can double the headline figure. Delivered throughput depends on:

- model architecture (memory-bound layers such as depthwise convolutions and elementwise operations utilize far less than large convolutions),
- precision (FP16 and INT8 differ, and unsupported layers fall back to slower engines),
- batch size (real-time robotics often runs batch size 1 for latency),
- memory bandwidth (the shared DRAM budget bounds every accelerator),
- software stack maturity (compiler fusion, kernel selection, calibration quality).

Use *dense* figures unless the model was trained and compiled to use the vendor's sparsity feature. Counting a multiply-accumulate as two operations is standard; confirm that model FLOPs and vendor TOPS use the same convention.

**Refresher: Roofline model.** Attainable performance is limited by $\min(P_{peak}, I \cdot BW)$, where $I$ is arithmetic intensity (operations per byte of DRAM traffic) and $BW$ is sustained memory bandwidth. Kernels with $I$ below the ridge point $P_{peak}/BW$ are memory-bound and cannot reach peak TOPS regardless of compute capacity.

**Example: DNN demand calculator**

```python
def dnn_requirement(models, utilization=0.30, headroom=1.3):
    """models: list of (name, gflops_per_inference, rate_hz). Returns TOPS."""
    total_gflops_s = 0.0
    for name, gflops, rate in models:
        demand = gflops * rate
        total_gflops_s += demand
        print(f"{name:26s} {gflops:6.1f} GFLOP x {rate:5.1f} Hz = {demand:8.1f} GFLOP/s")
    effective_tops = total_gflops_s / 1000.0
    peak_needed = effective_tops / utilization * headroom
    print(f"Effective demand: {effective_tops:.2f} TOPS")
    print(f"Required dense peak at eta={utilization}, headroom={headroom}: {peak_needed:.1f} TOPS")
    return peak_needed

dnn_requirement([
    ("detector (6 cams x 30 Hz)",   29.0, 180.0),
    ("segmentation (2 cams x 15 Hz)", 120.0, 30.0),
    ("LiDAR detector (10 Hz)",      60.0,  10.0),
])
```

**Output** (computed from the stated assumptions)

| Model | GFLOP per inference | Rate (Hz) | Demand (GFLOP/s) |
| --- | --- | --- | --- |
| Detector (6 cameras at 30 Hz) | 29 | 180 | 5,220 |
| Segmentation (2 cameras at 15 Hz) | 120 | 30 | 3,600 |
| LiDAR detector | 60 | 10 | 600 |
| **Total effective** |  |  | **9,420 (9.42 TOPS)** |

With an assumed 30% delivered utilization and 1.3x headroom, the required *dense* peak is $9.42 / 0.30 \times 1.3 \approx 40.8$ TOPS. The 29, 120, and 60 GFLOP model costs and the 30% utilization are placeholders; substitute the profiled cost of the actual models and the measured utilization of the candidate accelerator.

**Reducing demand before buying more compute**

- Lower input resolution or use region-of-interest processing.
- Quantize to INT8 (with calibration or quantization-aware training) or FP16.
- Fuse layers and use an optimizing compiler (for example TensorRT, TVM, OpenVINO, vendor SDKs).
- Batch multiple camera streams so weights are fetched once per batch.
- Skip frames adaptively, or run heavy models at lower rates with lightweight trackers between them.
- Distill or prune models where accuracy allows.

**Measure on the candidate.** Vendor tools report delivered latency and throughput for your model. For example, on an NVIDIA platform:

```bash
# Profile an ONNX model with FP16 (and INT8 with calibration) on the GPU
trtexec --onnx=detector.onnx --fp16 --shapes=images:1x3x640x640 --warmUp=500 --iterations=200

# Run on a deep learning accelerator core with GPU fallback for unsupported layers
trtexec --onnx=detector.onnx --int8 --useDLACore=0 --allowGPUFallback
```

Report latency percentiles, throughput, and power together. Generic industry benchmarks (MLPerf Inference edge scenarios, MLPerf Tiny for microcontrollers) help compare classes of hardware, but your own models and pre/post-processing are the authoritative test.

### Sizing Memory Capacity and Bandwidth

**Capacity.** Add resident footprints; do not forget accelerator working memory (workspace and activation buffers), maps (occupancy grids, point-cloud maps, feature maps), image and point-cloud queues, and the file-system page cache for logging. On unified-memory SoCs, GPU allocations come out of the same pool as CPU memory.

| Component | Example estimate |
| --- | --- |
| OS, drivers, middleware | 1.5-2 GB |
| Perception models (weights + activations + workspace) | 2-4 GB |
| Camera and sensor buffer pools | 1-2 GB |
| Maps and localization data | 1-3 GB |
| Planning, application, containers | 1-2 GB |
| Logging cache and headroom (about 25%) | 2-3 GB |
| **Total (illustrative)** | **9-16 GB, so select 16 GB** |

**Bandwidth.** Sum the traffic of every pipeline stage (each stage reads and writes each frame) and compare to *sustained* DRAM bandwidth, which is typically well below the theoretical peak $BW_{peak} = f_{transfer} \times W_{bus}/8$. A common design practice is to keep total sustained traffic at or below roughly 50-60% of peak [Inference; a margin, not a standard]. Shared-memory SoCs divide this budget among CPU, GPU, accelerators, ISP, and DMA.

### Sizing I/O and Interconnect

Interfaces are hard constraints: a platform with too few camera ports or too little PCIe cannot be rescued by faster cores.

**Bandwidth of common sources**

- One 1920x1080 camera, 12-bit RAW at 30 fps: $1920 \times 1080 \times 12 \times 30 = 746$ Mbit/s (about 0.75 Gbit/s).
- One 1920x1080 camera, uncompressed 8-bit RGB at 30 fps: $1920 \times 1080 \times 3 \times 30 \times 8 = 1.49$ Gbit/s, which does *not* fit on a 1 Gbit/s Ethernet link.
- A 3D LiDAR producing 2.6 million points per second at 16 bytes per point: about 41.6 MB/s (0.33 Gbit/s).

| Interface | Typical use | Approximate capacity (class-level) |
| --- | --- | --- |
| MIPI CSI-2 (D-PHY) | Camera modules on the board | Up to a few Gbit/s per lane depending on version |
| GMSL / FPD-Link (serializer links) | Cameras over longer cable runs | Multi-Gbit/s per link |
| USB 3.x | Industrial cameras, depth cameras | 5-10 Gbit/s signaling; sustained payload lower |
| Gigabit / 10 Gigabit Ethernet | LiDAR, IP cameras, networking | 1 / 10 Gbit/s; protocol overhead applies |
| PCIe | NVMe, GPUs, accelerators, FPGAs | Gen3 about 0.985 GB/s per lane; Gen4 about 1.97 GB/s per lane per direction |
| CAN FD | Drives, sensors, body electronics | Up to several Mbit/s in the data phase |
| EtherCAT / TSN Ethernet | Deterministic servo networks | 100 Mbit/s to 1 Gbit/s, microsecond-class synchronization |

Also size: interrupt load, DMA channels, GPIO and PWM/encoder counts for motor control, time synchronization (PTP/hardware timestamping) support, and the number of independent camera capture engines. Confirm from the reference manual that the *combination* of interfaces you need can be enabled simultaneously, since pin multiplexing and lane sharing often prohibit some combinations.

### Power and Thermal Sizing

**Compute power as a robot budget item.** On a battery-powered platform, runtime is $t = E / P_{total}$. For a 500 Wh battery with 300 W of non-compute load:

- 40 W of compute: $500 / 340 \approx 1.47$ h
- 15 W of compute: $500 / 315 \approx 1.59$ h, an improvement of about 8%.

The value of lower-power compute depends on how large the compute share of total power is; for small mobile or wearable robots it dominates, for large manipulators it may be negligible.

**Thermal design.** Junction temperature follows $T_j = T_a + P \cdot R_{\theta JA}$, where $R_{\theta JA}$ is the effective junction-to-ambient thermal resistance of the complete enclosure and heat sink. For example (illustrative), $T_a = 55\,^{\circ}\mathrm{C}$, $P = 25$ W, and $R_{\theta JA} = 1.6\,^{\circ}\mathrm{C/W}$ give $T_j = 55 + 40 = 95\,^{\circ}\mathrm{C}$, which may be at or beyond the throttle point of the device. Consequences:

- Modern processors throttle clocks near thermal limits, silently cutting delivered performance. Size for *sustained* performance at *worst-case ambient*, not the benchmark result at room temperature.
- Vendors define configurable power modes (for example, capped wattage profiles); the delivered TOPS in a low-power mode can be far below the headline figure.
- Fanless or sealed enclosures need conduction cooling design early; fans add wear-out and ingress-protection issues.
- Verify with a thermal chamber test while the full workload runs.

### Platform Classes and Their Fit

The following classes describe typical roles. Product families change frequently; verify all specifications against current datasheets.

| Class | Typical strengths | Typical limits | Common robotics roles |
| --- | --- | --- | --- |
| Microcontroller (Cortex-M) | Deterministic timing, low power, rich motor-control peripherals, low cost | Limited memory and compute, no MMU, no heavy perception | Servo loops, drive control, sensor front-ends, safety monitors |
| Real-time / crossover processor (Cortex-R, i.MX RT, industrial multicore MPUs) | Real-time performance with more memory and connectivity; often integrated fieldbus and TSN | Modest AI capability | Motion controllers, gateways, cell controllers |
| Arm application SoC / SBC (Linux) | Good performance per watt, broad ecosystem, low cost, optional small NPU | Weak or absent heavy accelerators on low-end parts; real-time behavior needs tuning | Mobile robot navigation, HMI, lightweight vision |
| Embedded GPU/AI module | High dense-TOPS per watt, mature AI toolchains, integrated ISP/camera interfaces, unified memory | Shared-memory bandwidth contention, real-time determinism needs care, vendor lock-in to SDK | Perception-heavy AMRs, drones, manipulators with vision |
| x86 industrial computer | Highest CPU single-thread performance, easy expansion (PCIe), standard OS support, ECC options, wide software compatibility | Higher power and cost; discrete GPU adds power and PCIe transfer costs | Cell controllers, vision servers, soft-PLC, simulation/HIL |
| x86 + discrete GPU | Highest throughput | Highest power, cooling, cost; PCIe copies | Fixed-installation heavy vision, multi-robot edge servers |
| FPGA / SoC-FPGA | Deterministic microsecond-latency pipelines, custom I/O and protocols, hardware safety logic, sensor fusion in fabric | Longer development, specialist skills, less flexible for changing DNNs | Servo and encoder interfaces, low-latency vision, custom fieldbus |
| Dedicated AI accelerator (M.2/PCIe or USB module, NPU) | Adds inference capacity to a host cheaply and at low power | Limited operator support, quantization constraints, host bottlenecks | Adding vision to existing controllers |
| Automotive/functional-safety SoC | Lockstep cores, ECC, safety documentation, long qualification | Cost, restricted access, long lead times | Safety-critical mobile platforms |
| Edge/cloud server | Elastic capacity | Network latency and availability | Fleet analytics, training, non-real-time planning |

**Heterogeneous partitioning is the norm.** Few robots fit on one processor class. A common architecture places each timing class on the right domain and connects them with defined interfaces (shared memory with inter-processor messaging such as RPMsg/OpenAMP, Ethernet/TSN, CAN FD, or PCIe).

```mermaid
flowchart TB
    subgraph SENS["Sensors"]
        CAMS["Cameras"]
        LID["LiDAR"]
        IMU["IMU and encoders"]
    end
    subgraph AI["Perception and planning domain: AI SoC or GPU module, Linux"]
        PERC["DNN perception"]
        SLAM["Localization and mapping"]
        PLAN["Planning"]
    end
    subgraph RT["Real-time control domain: MCU or real-time core, RTOS"]
        EST["State estimation"]
        CTRL["Servo and velocity loops"]
    end
    subgraph SAFE["Safety domain: safety MCU or safety PLC"]
        SMON["Safety monitor, safe stop, speed limits"]
    end
    CAMS --> PERC
    LID --> SLAM
    IMU --> EST
    PERC --> PLAN
    SLAM --> PLAN
    PLAN -->|"setpoints over RPMsg, Ethernet or CAN FD"| CTRL
    EST --> CTRL
    CTRL --> ACT["Drives and actuators"]
    SMON -.->|"independent shutdown path"| ACT
    SMON -.->|"heartbeat and watchdog"| CTRL
```

Partitioning options within a single chip include *asymmetric multiprocessing* (Linux on application cores and an RTOS on real-time cores of the same SoC) and *hypervisor-based partitioning* (for example Jailhouse, Xen, or commercial safety hypervisors) that isolates workloads of different criticality. Both reduce, but do not eliminate, shared cache and memory interference; verify by measurement.

**First-pass platform-class decision flow** (thresholds are rules of thumb [Inference], not standards):

```mermaid
flowchart TD
    A["Start: sized workload and constraints"] --> B{"Hard real-time loop at kHz rates or microsecond determinism?"}
    B -- "Yes" --> C["Dedicated MCU, real-time core or FPGA for that loop"]
    B -- "No" --> D{"Dense DNN demand above roughly 10 TOPS effective?"}
    C --> D
    D -- "Yes" --> E{"Power budget above roughly 60 W with cooling available?"}
    D -- "No" --> F["Arm application SoC or industrial CPU, optional small NPU"]
    E -- "Yes" --> G["x86 with discrete GPU, or high-end embedded GPU module"]
    E -- "No" --> H["Embedded GPU or NPU module sized to dense TOPS"]
    F --> I{"Safety-rated function required?"}
    G --> I
    H --> I
    I -- "Yes" --> J["Add safety MCU or safety PLC with independent shutdown path"]
    I -- "No" --> K["Proceed to scoring and prototyping"]
    J --> K
```

### Safety, Security, and Compliance Implications

Compute platform choice constrains what safety and security claims are feasible.

- **Functional safety.** Applicable standards depend on the application (for example IEC 61508 as a generic basis, ISO 13849 and IEC 62061 for machinery, ISO 10218 for industrial robots, ISO 26262 for automotive-derived systems). Requirements often push toward safety-rated MCUs or PLCs with lockstep cores, ECC on memories, hardware watchdogs, independent clocks, and a *safe torque off* path that does not depend on the main computer. Complex Linux-based compute is usually kept out of the safety function or contained by an independent monitor.
- **ECC.** Error-correcting memory protects against bit flips; some embedded SoCs offer inline ECC on LPDDR at a bandwidth cost, others do not.
- **Cybersecurity.** For connected systems (IEC 62443 series for industrial automation), require secure boot, hardware root of trust or secure element, encrypted storage, signed and authenticated updates, and isolation of network-facing services. Verify that the candidate's security features are usable and supported in the vendor BSP.
- **Certification evidence.** Safety-oriented parts come with safety manuals and failure-rate data; commodity parts generally do not. Budget for certification effort.

### Software Ecosystem, Support, and Lifecycle

Software support frequently determines the true cost and schedule.

- **Operating system and real-time support.** Confirm the availability and quality of real-time Linux (PREEMPT_RT patches), RTOS options (Zephyr, FreeRTOS, VxWorks, QNX, and others), and hypervisor support on the specific silicon revision.
- **Vendor board support package (BSP) quality.** Check kernel version currency, driver completeness (camera ISP, accelerators, CAN, PCIe), upstream status of patches, and how security fixes are delivered.
- **Middleware and frameworks.** Confirm support for the required robotics stack (for example ROS 2 distributions and their target OS versions), container runtimes, and accelerated libraries.
- **Toolchains.** DNN compilers, profilers, debuggers, and trace tools; check that they support the models and operators you use.
- **Longevity.** Industrial customers commonly require multi-year supply commitments (10 years or more is not unusual for industrial modules [Inference; varies by vendor]) and predictable end-of-life notice. Consumer-oriented boards may be discontinued quickly.
- **Supply chain.** Identify second sources or pin-compatible alternatives; assess allocation risk for advanced processors and memory.
- **Update and manufacturing.** Secure over-the-air update, factory provisioning, and diagnostics access.
- **Vendor lock-in.** Proprietary accelerator SDKs speed early development but complicate migration. Isolate hardware-specific code behind a hardware abstraction layer and keep models in a portable format (for example ONNX) where possible.

**Module versus custom board.** A system-on-module (SoM) on a carrier board shortens time to market and offloads high-speed design (DRAM, power sequencing); a fully custom board lowers unit cost at scale. The break-even volume is

$$N_{BE} = \frac{NRE_{custom}}{C_{SoM,unit} - C_{custom,unit}}$$

For example, with 250,000 USD of extra NRE for a custom design and a unit saving of 60 USD, $N_{BE} \approx 4{,}167$ units. Include certification, requalification after silicon changes, and support costs; the model should use total cost of ownership rather than unit cost alone.

### Selection Methodology: Gating and Weighted Scoring

**Stage 1: Gating (must-have) filters.** Eliminate candidates that violate any hard requirement: insufficient interfaces, missing safety features, operating temperature range, supply commitment, unavailable OS support, or power envelope. Gating avoids scoring options that can never ship.

**Stage 2: Weighted decision matrix.** Score the survivors (for example 1-5) on weighted criteria. Weights should be agreed *before* scoring to avoid rationalizing a preferred option.

**Example (illustrative scores, not product benchmarks)**

| Criterion | Weight | A: Embedded GPU module | B: x86 + discrete GPU | C: Safety MCU + Arm AI SoC |
| --- | --- | --- | --- | --- |
| Delivered perception performance | 0.25 | 5 | 5 | 3 |
| Real-time determinism | 0.20 | 3 | 3 | 5 |
| Power and thermal | 0.15 | 3 | 1 | 4 |
| Software ecosystem | 0.15 | 5 | 5 | 3 |
| Safety and compliance | 0.10 | 2 | 2 | 4 |
| Unit cost | 0.10 | 3 | 2 | 4 |
| Longevity and supply | 0.05 | 4 | 4 | 4 |
| **Weighted total** | 1.00 | **3.75** | **3.35** | **3.80** |

```python
weights = {"perf":0.25, "rt":0.20, "power":0.15, "sw":0.15, "safety":0.10, "cost":0.10, "life":0.05}
scores = {
    "A_gpu_module": {"perf":5,"rt":3,"power":3,"sw":5,"safety":2,"cost":3,"life":4},
    "B_x86_dgpu":   {"perf":5,"rt":3,"power":1,"sw":5,"safety":2,"cost":2,"life":4},
    "C_hybrid":     {"perf":3,"rt":5,"power":4,"sw":3,"safety":4,"cost":4,"life":4},
}

def total(s, w):
    return sum(w[k] * s[k] for k in w)

for name, s in scores.items():
    print(f"{name:14s} {total(s, weights):.2f}")

# Sensitivity: raise perception weight by 0.10 (renormalize) and see whether the winner changes
w2 = dict(weights); w2["perf"] += 0.10
norm = sum(w2.values()); w2 = {k: v / norm for k, v in w2.items()}
print("With higher perception weight:")
for name, s in scores.items():
    print(f"{name:14s} {total(s, w2):.2f}")
```

The totals 3.75 and 3.80 are nearly tied. A near-tie is a signal to do a sensitivity analysis (as above), and to reconsider the architecture: the scores suggest a **hybrid** design that combines a high-performance perception module with a separate safety MCU and real-time controller captures the strengths of both options A and C. The matrix supports a decision; it does not replace prototyping.

### Prototyping and Validation

Validate the sizing assumptions on representative hardware before committing.

**What to measure and how**

| Metric | Target source | Method |
| --- | --- | --- |
| Real-time jitter and worst-case latency | Timing requirements | `cyclictest` under load, hardware timers, GPIO toggling with logic analyzer |
| End-to-end latency percentiles (p50, p99, max) | Latency budget | Timestamped replay of recorded sensor data through the full pipeline |
| DNN latency and throughput | Sizing | Vendor profiler (for example `trtexec`), full pipeline with pre/post-processing |
| CPU utilization per core, run-queue length | Utilization headroom | `perf`, `top`/`htop`, tracing |
| Memory footprint and bandwidth | Capacity and bandwidth budget | `tegrastats` or platform equivalents, `perf`, benchmark tools (STREAM) |
| Power (average, peak) | Power envelope | External power analyzer at the supply input, not only on-chip sensors |
| Temperature and throttling | Thermal design | Thermal chamber at maximum ambient with full workload; log clock frequencies |
| Reliability | Lifecycle requirements | 24-72 hour soak tests, fault injection, power-cycling, watchdog tests |

```bash
# Real-time latency measurement with a concurrent memory/CPU stress workload
sudo cyclictest -m -S -p90 -i200 -h400 -D 1h --policy=fifo > cyclic.hist &
stress-ng --cpu 4 --vm 2 --vm-bytes 1G --timeout 3600s
wait
```

Interpret `cyclictest` maxima carefully: they characterize kernel and platform latency for that configuration, and results depend on kernel configuration, isolation, drivers, and system load. Repeat after each significant software or hardware change.

**Validation practice**

- Use recorded data (for example bag files) so workloads are repeatable and identical across candidates.
- Run with *all* subsystems active: logging, visualization, networking, and accelerators together. Interference is the dominant cause of surprises.
- Test at worst-case ambient temperature and with degraded power sources.
- Record which power mode and clock settings were used; delivered performance depends on them.
- Update the sizing model with measured values and re-derive margins.

### Growth, Scalability, and Upgrade Paths

- **Headroom strategy.** Decide explicitly between over-provisioning at design time (higher unit cost, simpler updates) and planning field-replaceable compute modules (lower initial cost, upgrade effort). Consider pin- or footprint-compatible module families that offer scaling of performance.
- **Software portability.** Containerized services, hardware abstraction layers, and portable model formats reduce the cost of moving workloads to a faster platform.
- **Workload migration.** Plan for moving hot functions between CPU, GPU, and accelerators as models evolve.
- **Edge and cloud offload.** Non-real-time tasks (map merging, analytics, model training, fleet management) can move off-robot, but network latency, bandwidth, and outages mean that safety and control loops must remain local and function without connectivity.
- **Fleet economics.** Multiply per-unit compute cost and power by fleet size and duty cycle when comparing options.

### Worked Example: Warehouse Autonomous Mobile Robot

**Requirements (assumed)**

- Sensors: 4 cameras (1080p, 15 fps for inference), one 3D LiDAR at 10 Hz, one 2D safety laser scanner, IMU at 200 Hz, wheel encoders at 1 kHz.
- Functions: localization and mapping, DNN obstacle and pallet detection, path planning at 10 Hz, velocity control at 1 kHz, safe stop.
- Constraints: speed 1.5 m/s, latency budget 150 ms (about 0.225 m of travel), power for compute at most 30 W, fanless sealed enclosure, ambient up to 45 degrees Celsius.

**Sizing steps**

1. *Timing domains.* The wheel-drive current loops run inside motor drives; the 1 kHz velocity loop and state estimation run on a real-time MCU; the safety laser scanner connects to an independent safety controller that can cut torque; navigation and perception run on a Linux compute module.
2. *DNN demand.* A detector of about 29 GFLOP per frame at $4 \times 15 = 60$ inferences per second requires $60 \times 29 = 1.74$ TFLOP/s effective. With 30% delivered utilization and 1.3x headroom: $1.74 / 0.30 \times 1.3 \approx 7.5$ dense TOPS.
3. *CPU.* Localization, costmap, planner, and middleware are profiled at about three fully loaded cores on a reference machine; with 65% target utilization, at least five comparable cores, and Linux housekeeping on a separate core.
4. *Memory.* Perception 3 GB, maps 2 GB, OS and middleware 2 GB, buffers 1 GB, headroom about 25%: about 10 GB, so choose 16 GB (which also gives room for model growth).
5. *Bandwidth.* Camera ingest is $4 \times 186.6 = 746$ MB/s before processing; with roughly 6 passes and DNN traffic, a total of a few GB/s to about 10 GB/s [Inference], well within the sustained bandwidth of a mid-range 128-bit LPDDR interface.
6. *I/O.* Four camera inputs (CSI or serializer links), one Ethernet for LiDAR, CAN FD or EtherCAT to the real-time MCU and drives, a second Ethernet for fleet connectivity, and NVMe for logging.
7. *Power and thermal.* A module configured at a 25-30 W mode with conduction cooling to the chassis; validate sustained clocks at 45 degrees Celsius.

**Result.** A mid-range embedded AI module (delivering roughly 10-40 dense TOPS class after derating) plus a real-time MCU and an independent safety controller. A discrete-GPU x86 system would exceed the power and thermal limits; a single low-end Arm SoC would not meet the DNN demand; both are eliminated at the gating stage. The remaining risk items to validate are bandwidth contention between the perception workload and navigation, and thermal throttling in the sealed enclosure.

### Common Pitfalls

- **Sizing to peak TOPS** and ignoring delivered utilization, sparsity assumptions, unsupported operators, or memory-bound layers.
- **Sizing to average load** rather than worst-case sustained load and worst-case timing under interference.
- **Ignoring shared memory bandwidth** on unified-memory SoCs, where accelerators degrade CPU real-time tasks.
- **Underestimating pre- and post-processing**, which can consume as much time as the DNN inference itself.
- **Neglecting thermal derating** and power-mode limits, so field performance falls below bench results.
- **Choosing by benchmark headline**, not by BSP maturity, driver availability, and long-term support.
- **Putting safety functions on complex, uncertified compute** without an independent monitor.
- **Insufficient interfaces** discovered late (camera ports, PCIe lanes, CAN channels, pin-mux conflicts).
- **No growth margin**, forcing a redesign at the first model upgrade.
- **Scoring without sensitivity analysis**, hiding near-ties and weighting bias.
- **Skipping prototype validation**, or validating only with a subset of the production workload.
- **Overlooking lifecycle and supply risk** for parts with short availability windows.

### Design Checklist

1. Convert every requirement to a measurable number with units, including latency budgets derived from safety distance.
2. Classify each function by timing class and assign it to a compute domain.
3. Estimate CPU worst-case execution times, and check schedulability (utilization bound and response-time analysis) with contention inflation.
4. Compute DNN demand in effective TOPS, convert to required dense peak using measured or conservatively assumed utilization, and apply headroom.
5. Sum memory capacity and sustained bandwidth; keep bandwidth utilization within a defined margin.
6. Inventory I/O: interface counts, bandwidths, simultaneous-enable feasibility, time synchronization.
7. Determine power, thermal, environmental, and mechanical envelope; size for sustained performance at worst-case ambient.
8. Identify safety, security, and compliance requirements and select the hardware features they demand.
9. Gate candidates on hard requirements; score survivors with pre-agreed weights and run sensitivity analysis.
10. Prototype with recorded real workloads on candidate hardware, stress with all co-runners, and measure the metrics in the validation table.
11. Update the sizing model with measurements and confirm margins.
12. Document assumptions, lifecycle plan, second sources, and upgrade path; revisit whenever workloads change.

**Conclusion**

Compute sizing and platform selection is an engineering discipline that turns system requirements into a defensible hardware choice. The reliable approach separates workloads by timing class, quantifies compute, memory, bandwidth, I/O, power, and thermal demand with explicit margins, filters candidates by hard constraints, scores the remainder transparently, and then confirms the decision by measurement on representative hardware under full load. In practice the best answer is usually heterogeneous, with real-time control, safety, and high-throughput perception on domains matched to their needs, and it remains valid only as long as the assumptions behind it are re-checked as the workload evolves.

**Related Topics**

- Memory hierarchy, cache behavior, and DRAM bandwidth budgeting
- Real-time operating systems, PREEMPT_RT Linux, and latency analysis
- Schedulability analysis, WCET estimation, and multicore interference
- GPU, NPU, and DLA architectures; model quantization and compiler optimization for edge inference
- FPGA and SoC-FPGA design for deterministic low-latency pipelines
- Asymmetric multiprocessing, hypervisors, and mixed-criticality partitioning
- Functional safety architectures: safety MCUs, lockstep, diagnostics, and safe torque off
- Industrial cybersecurity: secure boot, hardware root of trust, and IEC 62443
- Thermal design and power management for embedded and fanless systems
- Sensor interfaces and industrial networks (MIPI CSI, GMSL, EtherCAT, TSN, CAN FD)
- Total cost of ownership and make-or-buy analysis for compute hardware
- Edge-cloud offloading architectures for fleets of robots