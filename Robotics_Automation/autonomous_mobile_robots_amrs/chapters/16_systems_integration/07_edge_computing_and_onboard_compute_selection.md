## Edge Computing and Onboard Compute Selection


### Overview

**Edge computing** places computation physically close to where data is produced, rather than in a remote data center. For an Autonomous Mobile Robot (AMR), the "edge" has two tiers:

- **Onboard (far-edge) compute:** processors mounted on the robot that run perception, localization, planning, control, and safety-adjacent software in real time.
- **Site edge compute:** on-premises servers or gateways in the facility that run fleet-level services (traffic management, map serving, video analytics, model serving) with low-latency links to robots.

Beyond these tiers sits **cloud compute**, used for non-real-time workloads such as analytics, model training, and long-term storage.

**Onboard compute selection** is the engineering process of choosing processors, accelerators, memory, storage, I/O, and thermal/power design so the robot's software stack meets its latency, reliability, and cost targets within the robot's power and space budget.

Design goals:

- **Determinism:** control and safety loops meet deadlines every cycle.
- **Sufficient throughput:** perception and planning keep pace with sensor data rates.
- **Power and thermal fit:** compute fits the battery budget and the enclosure's cooling capacity.
- **Robustness:** tolerates vibration, temperature, dust, and electrical noise.
- **Longevity and maintainability:** supply availability, software support, and upgrade paths over the fleet's lifetime.
- **Autonomy under disconnection:** the robot operates safely when the network is down.

### Where Computation Runs

#### Placement Tiers

| Tier | Typical Latency to Robot | Typical Workloads | Dependence on Network |
| --- | --- | --- | --- |
| Microcontroller / real-time controller | Microseconds to milliseconds | Motor control, encoder handling, safety I/O, watchdogs | None |
| Onboard main compute | Milliseconds | SLAM/localization, obstacle detection, local planning, sensor fusion | None |
| Site edge server | Tens of milliseconds (Wi-Fi/5G) | Fleet traffic management, multi-robot planning, shared perception, model serving | Required, with fallback |
| Cloud | Hundreds of milliseconds and up | Analytics, training, OTA management, digital twins | Required, non-critical |

```mermaid
flowchart TD
    subgraph Robot
        MCU[Real-time MCU: motor control, safety I/O]
        SBC[Onboard compute: perception, localization, planning]
        MCU <--> SBC
    end
    subgraph Site Edge
        EDGE[Edge server: fleet traffic, shared perception, model serving]
    end
    subgraph Cloud
        CLOUD[Cloud: analytics, training, OTA]
    end
    SBC <-- Wi-Fi / 5G --> EDGE
    EDGE <-- WAN --> CLOUD
```

#### Workload Placement Rules of Thumb

- **Keep on the robot:** anything whose failure or delay could cause a collision, loss of localization, or unsafe motion. Obstacle avoidance and safety functions never depend on the network.
- **Move to site edge:** compute that benefits from a shared view (multi-robot coordination, shared maps) or is too heavy for onboard hardware, provided the robot degrades safely when the link drops.
- **Move to cloud:** batch and offline work such as model training, fleet-wide analytics, and log mining.

The **latency budget** of a loop determines placement. A loop with period $T$ and required end-to-end deadline $D$ must satisfy:

$$t_{sense} + t_{transport} + t_{compute} + t_{actuate} \le D$$

If $t_{transport}$ has high variance (wireless), loops with tight $D$ belong onboard.

### Workload Characterization

Selecting hardware starts from a quantified workload, not from a product catalog.

#### Typical AMR Software Workloads

| Workload | Compute Character | Typical Rate |
| --- | --- | --- |
| Wheel odometry / motor control | Hard real-time, tiny compute | 1-10 kHz |
| Sensor drivers (LiDAR, IMU, cameras) | I/O bound, moderate CPU | Sensor rate |
| 2D LiDAR SLAM / localization (e.g., particle filter, scan matching) | CPU-bound, moderate | 10-40 Hz |
| Visual or visual-inertial SLAM | CPU/GPU-heavy, memory-bandwidth sensitive | 15-60 Hz |
| 3D LiDAR processing / point-cloud filtering | CPU or GPU, memory-bandwidth heavy | 10-20 Hz |
| Deep-learning perception (detection, segmentation) | GPU/NPU accelerator | 5-30 Hz per stream |
| Local planner / trajectory optimization (e.g., MPC) | CPU, latency-sensitive | 10-50 Hz |
| Global planner and costmaps | CPU, bursty | 1-10 Hz |
| Behavior/task logic, fleet client | Light CPU | Event-driven |
| Telemetry, logging, recording | I/O and storage bound | Continuous |

Rates are representative. Actual figures depend on the algorithm and configuration.

#### Sizing Approach

1. **Inventory sensors and data rates.** Bandwidth per sensor:

$$B_{sensor} = W \cdot H \cdot b \cdot f \quad \text{(camera)}, \qquad B_{lidar} = N_{pts} \cdot s_{pt} \cdot f$$

where $W, H$ are resolution, $b$ is bytes per pixel, $f$ is frame rate, $N_{pts}$ is points per scan, and $s_{pt}$ is bytes per point.

Example: a 1920x1080 RGB camera at 30 Hz produces $1920 \times 1080 \times 3 \times 30 \approx 187$ MB/s uncompressed. Four such cameras approach 750 MB/s, which significantly loads USB, MIPI CSI, or Ethernet interfaces and memory bandwidth.

2. **Profile the software** on a candidate or dev platform: CPU utilization per core, GPU utilization, memory footprint, memory bandwidth, and per-stage latency.
3. **Apply headroom.** A common practice is to target sustained utilization well below saturation (for example, 50-70% average CPU and GPU) so that bursts, thermal throttling, and future features do not break deadlines. [Inference] The exact headroom target depends on how deterministic the software must be.
4. **Model the worst case,** not the mean. Deadlines are missed at the tail (99th and 99.9th percentile latency), not at the average.
5. **Include the future.** Software grows, and fleet hardware is difficult to swap. Reserve capacity for planned features over the product lifetime.

### Compute Architecture Options

#### Processor Classes

| Class | Strengths | Weaknesses | Typical Role in an AMR |
| --- | --- | --- | --- |
| Microcontroller (Cortex-M, etc.) | Hard real-time, low power, low cost, deterministic | Limited compute and memory | Motor drivers, safety I/O, sensor preprocessing |
| Embedded application CPU (Arm Cortex-A, e.g., Raspberry Pi-class, NXP i.MX, Rockchip) | Low power, low cost | Limited throughput, limited accelerator support | Light-duty AMRs, 2D navigation |
| x86 industrial PC (Intel Core / Atom, AMD Ryzen Embedded) | High single-thread performance, broad software compatibility, PCIe expandability | Higher power, more heat | General-purpose AMR main computer |
| Embedded GPU SoC (NVIDIA Jetson family) | CPU + GPU + accelerators in one module, CUDA ecosystem | Power and thermal design, vendor-specific software stack | Vision-heavy and deep-learning-heavy AMRs |
| SoC with NPU (Qualcomm, Rockchip, Hailo add-in, etc.) | Efficient neural inference | Toolchain and model-support limitations | Perception offload at low power |
| FPGA / SoC-FPGA (AMD/Xilinx Zynq, Intel Agilex/Cyclone) | Deterministic low-latency pipelines, custom I/O | Development complexity | Sensor pre-processing, custom safety logic |
| Discrete GPU (PCIe) | Highest throughput | Power, size, and cost | Large AMRs with heavy perception |

Product families and specifications change frequently. Verify current parts, power modes, and software support in vendor documentation before selecting.

#### CPU vs GPU vs NPU vs FPGA

| Accelerator | Best For | Considerations |
| --- | --- | --- |
| CPU | Branch-heavy, serial logic; planners; ROS 2 middleware | Core count and cache matter; SIMD extensions help vision |
| GPU | Parallel workloads: CNN inference, point-cloud ops, stereo, visual SLAM front ends | Memory copies between host and device can dominate latency; use zero-copy or unified memory where available |
| NPU / DLA / TPU-class | Fixed-function neural inference at low power | Limited operator support; model must be converted and often quantized |
| FPGA | Fixed, low-latency dataflow; custom interfaces | Long development cycle; less flexible |

#### Heterogeneous Design: Two-Domain Pattern

A widespread architecture splits compute into two domains:

- **Real-time domain:** MCU or safety controller running an RTOS or bare metal for motor control, encoders, watchdogs, and safety I/O.
- **High-level domain:** Linux-based main compute for perception, localization, planning, and communications.

The domains communicate over a defined interface (CAN, EtherCAT, UART, SPI, or shared memory on multi-domain SoCs). The high-level domain sends velocity or torque commands, and the real-time domain enforces limits and stops the robot if commands stop arriving.

A **safety-rated controller** (safety PLC or safety MCU) handles protective stops and safety-rated sensor inputs independently of the main compute, so that a crash or hang in the high-level software cannot defeat protective functions. Design to applicable functional-safety standards (for example, ISO 3691-4 for driverless industrial trucks and ISO 13849 for safety-related control system parts); confirm applicability for the product and market.

### Key Selection Criteria

#### Performance Metrics

- **CPU:** core count, clock, single-thread performance, cache size, supported instruction sets.
- **GPU/accelerator:** trillions of operations per second (TOPS) or TFLOPS for a stated precision. TOPS figures are peak values at specific precisions (INT8, FP16) and rarely reflect real model throughput, so benchmark your own models.
- **Memory bandwidth and capacity:** often the real bottleneck for perception. Bandwidth in GB/s and total RAM (unified vs. discrete) both matter.
- **Storage:** NVMe SSD for logging, map storage, and fast boot; endurance (TBW) matters for continuous recording.
- **I/O:** enough of the right ports for sensors and actuators.

#### I/O Requirements Checklist

| Interface | Typical Use |
| --- | --- |
| Gigabit / multi-gigabit Ethernet (with PoE where useful) | 3D LiDAR, IP cameras, PTP time sync |
| USB 3.x | Cameras, depth sensors (watch shared bandwidth and cable quality) |
| MIPI CSI | Low-latency embedded cameras |
| GMSL / FPD-Link | Long-cable automotive-grade camera links |
| CAN / CAN FD | Motor drives, BMS, safety devices |
| EtherCAT | Deterministic drive networks |
| RS-232 / RS-485 | Legacy sensors, some scanners |
| GPIO / digital I/O | Bumpers, buttons, indicators |
| PCIe / M.2 | NVMe, accelerator cards, cellular modems |
| Wi-Fi / 5G modem | Fleet connectivity |

#### Power and Thermal

Compute power draws from the same battery that drives the robot, so it directly reduces runtime.

$$t_{runtime} = \frac{E_{battery}}{P_{drive} + P_{compute} + P_{sensors} + P_{other}}$$

Example: a 2.4 kWh battery with a mean 400 W total load (of which 60 W is compute) runs about 6 h. Adding 40 W of compute lowers the runtime to $2400 / 440 \approx 5.45$ h, a reduction of roughly 9%.

Thermal considerations:

- **Thermal design power (TDP)** is a nominal figure. Sustained load, ambient temperature, and enclosure limit whether the processor throttles.
- **Passive vs. active cooling:** fanless designs avoid dust ingestion and moving parts but limit sustained power. Industrial environments favor sealed, conduction-cooled enclosures.
- **Thermal throttling** causes latency spikes. Validate under worst-case ambient temperature and full workload, and monitor temperatures in software.
- **Power modes:** many SoCs offer configurable power/performance modes. Choose and test a fixed mode for deployment, since frequency scaling can add jitter.

Use dedicated power-conversion hardware with adequate margin, brown-out protection, and clean handling of battery voltage transients from motor regeneration and startup.

#### Environmental and Reliability

- Operating temperature range (commercial vs. industrial vs. extended).
- Ingress protection (IP rating) suited to dust and washdown.
- Shock and vibration tolerance, including connector retention and locked-in cabling.
- Conformal coating or sealed enclosures for humid or dusty environments.
- **ECC memory** for error resilience where the platform supports it. [Inference] The benefit depends on the environment and the failure cost, and it is uncommon in low-cost embedded modules.
- Supply longevity: industrial-grade parts often have multi-year availability guarantees. Consumer-grade boards may be discontinued quickly.

#### Software and Ecosystem

- **Operating system:** Linux (commonly Ubuntu-based or Yocto-built images) is typical for the high-level domain. Verify the OS and kernel versions supported for the chosen hardware.
- **ROS 2 support:** check that the target ROS 2 distribution and its dependencies are supported on the CPU architecture (x86-64 or aarch64).
- **Drivers and BSP:** availability and maintenance of board support packages, GPU drivers, and camera drivers.
- **AI toolchains:** vendor inference runtimes and model converters (for example, TensorRT-style engines, ONNX Runtime, OpenVINO, or vendor NPU SDKs). Operator coverage and quantization support vary.
- **Containerization:** Docker or similar runtime support, including GPU pass-through, for reproducible deployment.
- **Security features:** secure boot, TPM or hardware root of trust, disk encryption.
- **Long-term software support:** security patches and kernel updates over the fleet lifetime.

#### Cost and Lifecycle

- **Bill of materials (BOM)** matters at fleet scale: a per-unit difference is multiplied by fleet size.
- **Total cost of ownership:** include integration effort, spares, support contracts, and replacement cycles.
- **Module vs. board vs. box:** a system-on-module with a custom carrier board reduces size and cost at volume but requires hardware design. Off-the-shelf industrial PCs or developer kits speed prototyping but may lack robustness or long-term availability.
- **Upgrade path:** modular compute (swappable module or standard form factor) allows later upgrades without redesigning the robot.

### Selection Workflow

```mermaid
flowchart TD
    A[Define requirements: speed, payload, environment, safety level] --> B[Inventory sensors and data rates]
    B --> C[Profile reference software workload on dev hardware]
    C --> D[Identify bottlenecks: CPU, GPU, memory bandwidth, I/O]
    D --> E[Shortlist candidate platforms]
    E --> F[Benchmark real workloads on candidates]
    F --> G[Thermal and power validation in target enclosure]
    G --> H{Meets latency, power, cost, and reliability targets?}
    H -- No --> E
    H -- Yes --> I[Select platform and define headroom]
    I --> J[Plan lifecycle: supply, OS support, spares, upgrades]
```

#### Weighted Decision Matrix

A weighted scoring method makes trade-offs explicit:

$$S_j = \sum_{i} w_i \, s_{ij}, \qquad \sum_i w_i = 1$$

where $w_i$ is the weight of criterion $i$ (performance, power, cost, ecosystem, longevity, reliability) and $s_{ij}$ is the normalized score of candidate $j$. Weights are a business decision. Sensitivity analysis (varying weights) shows whether the ranking is stable.

Example (illustrative only):

| Criterion | Weight | Candidate A (x86 industrial PC) | Candidate B (Embedded GPU module) | Candidate C (Arm SBC) |
| --- | --- | --- | --- | --- |
| Perception throughput | 0.25 | 0.7 | 0.9 | 0.3 |
| Power efficiency | 0.20 | 0.4 | 0.7 | 0.9 |
| Software ecosystem | 0.20 | 0.9 | 0.8 | 0.6 |
| Reliability / industrial grade | 0.15 | 0.9 | 0.7 | 0.4 |
| Unit cost | 0.10 | 0.5 | 0.5 | 0.9 |
| Longevity / supply | 0.10 | 0.8 | 0.7 | 0.4 |
| **Weighted score** | 1.00 | 0.70 | 0.75 | 0.51 |

Scores are hypothetical and shown only to demonstrate the method. Real values must come from benchmarking and vendor data.

### Reference Configurations

| AMR Class | Typical Sensors | Compute Approach (Illustrative) |
| --- | --- | --- |
| Light indoor transport, 2D navigation | 2D LiDAR, IMU, wheel odometry, bumpers | Embedded Arm CPU or small x86 module plus MCU; no GPU required |
| Warehouse tugger / pallet mover | 2D/3D LiDAR, safety scanners, cameras for pallet detection | x86 industrial PC or embedded GPU module, separate safety controller |
| Vision-centric AMR | Multiple RGB/depth cameras, LiDAR | Embedded GPU SoC or x86 + discrete GPU, high-bandwidth camera interfaces |
| Outdoor / mixed environments | 3D LiDAR, GNSS, cameras, radar | High-end embedded GPU or automotive-class compute, extended temperature range |

These are starting points. The right choice depends on workload measurements.

### Real-Time Considerations

#### Achieving Determinism on the Onboard Computer

Linux is not hard real-time by default. Techniques to reduce jitter:

- **PREEMPT_RT** kernel patches or a vendor real-time kernel for bounded scheduling latency (verify support for the chosen platform).
- **CPU isolation and affinity:** pin critical threads to dedicated cores (`isolcpus`, `taskset`) and keep interrupts and background tasks off them.
- **Real-time scheduling policies** (`SCHED_FIFO`, `SCHED_DEADLINE`) for control threads, with care to avoid starvation of the rest of the system.
- **Memory locking** (`mlockall`) and pre-allocation to avoid page faults in critical loops.
- **Avoid dynamic allocation** and blocking calls in real-time paths.
- **Disable power-saving features** that add wake-up latency on critical cores (frequency scaling, deep C-states), balanced against the power budget.
- **Offload hard real-time work** to an MCU or real-time co-processor when deadlines are strict.

#### Measuring Latency

Measure the full pipeline from sensor timestamp to actuator command. Useful tools include `cyclictest` for scheduling jitter, ROS 2 tracing (for example, `ros2_tracing`), and custom timestamps at each stage. Report percentiles and maximum, not only the mean.

Let $L_i$ be the latency of stage $i$. Pipeline latency is approximately

$$L_{total} = \sum_i L_i + L_{queue}$$

where $L_{queue}$ captures buffering and scheduling delays, which tend to dominate the tail.

### Middleware and Data Flow Efficiency

Compute selection interacts with software architecture.

- **ROS 2 / DDS overhead:** serialization and copies between nodes consume CPU and memory bandwidth. Use **intra-process communication**, **composable nodes**, and **zero-copy or shared-memory transports** to cut overhead for large messages such as images and point clouds. Availability of zero-copy transports depends on the DDS implementation and message types.
- **Quality of Service (QoS) tuning:** sensor streams typically use best-effort, low-depth queues, whereas commands and state use reliable delivery.
- **Hardware-accelerated pipelines:** use GPU/ISP/hardware video decoders and zero-copy buffers between capture, preprocessing, and inference to avoid host-device copies.
- **Message throttling and downsampling:** reduce point-cloud density or image resolution where the algorithm allows.

### Model Optimization for Edge Inference

Deep-learning perception is often the largest compute consumer.

| Technique | Effect | Trade-off |
| --- | --- | --- |
| Quantization (FP32 to FP16/INT8) | Lower latency, memory, and power | Possible accuracy loss; needs calibration data |
| Pruning | Fewer parameters and operations | Requires retraining; irregular sparsity may not speed up on all hardware |
| Knowledge distillation | Small model approximates a larger one | Extra training effort |
| Architecture choice (efficient backbones, e.g., MobileNet/EfficientNet-style, compact detectors) | Better accuracy per FLOP | Task-specific validation needed |
| Operator fusion and compilation (vendor inference engines) | Faster execution | Hardware/toolchain lock-in |
| Batching and frame-skipping | Higher throughput | Batching adds latency; skipping reduces temporal resolution |
| Region-of-interest processing | Less data per frame | Needs a reliable proposal mechanism |

Deployment flow: train in a framework, export to an interchange format (for example, ONNX), convert with the platform's runtime, benchmark latency and accuracy on the target device, and iterate.

**Accuracy vs. latency must be evaluated on the target hardware.** Published benchmarks on other hardware do not transfer reliably.

Simple utilization check for a perception pipeline with $n$ streams, each running a model of latency $t_m$ at rate $f$:

$$U_{accel} = n \cdot f \cdot t_m \le U_{max}$$

If $U_{accel}$ approaches 1, the accelerator saturates and queues grow. Keep $U_{max}$ below a conservative bound. [Inference] A bound around 0.6-0.8 is a common starting point, but the appropriate value depends on jitter tolerance.

### Site-Edge Servers and Offloading

Some sites deploy an on-premises **edge server** for shared services.

#### Candidate Workloads

- Fleet traffic management and multi-robot path coordination.
- Shared or infrastructure-mounted perception (fixed cameras, blind-corner monitoring).
- Centralized map storage, map merging, and map distribution.
- Model serving for heavy models that do not fit onboard.
- Simulation, digital twin, and replay analysis.

#### Design Requirements

- **Graceful degradation:** if the link fails, robots continue safely with onboard capabilities, possibly at reduced speed or capability.
- **Network quality:** Wi-Fi roaming, 5G private networks, and QoS configuration determine achievable latency and jitter. Measure coverage and roaming behavior on site.
- **Time synchronization:** NTP or PTP across robots and servers for consistent timestamps.
- **Redundancy:** clustering or hot standby for edge servers that gate operational capability.
- **Hardware:** rack or ruggedized servers with GPUs for inference, sized for peak fleet load.

Offload decision rule of thumb: offload a task only if the achievable network latency plus remote compute time meets the deadline with margin, and the task can fail safely.

$$t_{uplink} + t_{remote} + t_{downlink} + t_{jitter\_margin} < D$$

### Software Deployment and Lifecycle on Edge Devices

- **Reproducible images:** build immutable OS images (Yocto, Ubuntu Core, or similar) or use containers with pinned dependencies.
- **Over-the-air (OTA) updates:** support A/B partitions with rollback, signed updates, staged rollout, and health checks. A failed update must never brick a robot.
- **Configuration management:** version-controlled parameters per robot and per site.
- **Remote monitoring:** CPU/GPU utilization, temperatures, memory, disk health, and per-node latency exported to the fleet dashboard.
- **Logging and storage management:** rotate and cap logs, and trigger high-rate recording only on events to avoid filling storage.
- **Hardware health:** SMART data for SSDs, thermal event counters, and watchdog resets.
- **Watchdogs:** hardware and software watchdogs restart hung processes and drive the robot to a safe state.

### Security on Edge Compute

- **Secure boot and measured boot** to ensure only signed firmware and OS load.
- **Disk encryption** for maps and logs that may contain sensitive facility or personal data.
- **Hardened network stack:** minimal open ports, firewall rules, authenticated and encrypted fleet links (TLS, mutual authentication).
- **Secrets management:** per-device credentials stored in a TPM or secure element, rotated on a schedule.
- **Least privilege:** containers and services run without unnecessary privileges, and safety-related processes are isolated from general applications.
- **Physical access controls:** debug ports (JTAG, UART, USB) disabled or protected in production units.
- **Supply-chain and update integrity:** verify signatures on all packages and images.

### Validation and Testing

1. **Benchmark on real workloads:** run the actual software stack, not synthetic benchmarks alone, and record CPU/GPU utilization, latency percentiles, and memory bandwidth.
2. **Soak test:** run for many hours at maximum realistic load to expose thermal throttling, memory leaks, and storage exhaustion.
3. **Thermal chamber / worst-case ambient tests** in the actual enclosure.
4. **Power tests:** measure compute power across operating modes and verify runtime budgets.
5. **Fault injection:** disconnect sensors, saturate the CPU, drop network links, corrupt storage, and cut power abruptly to verify safe behavior and recovery.
6. **EMC and vibration testing:** confirm the compute unit tolerates the electrical and mechanical environment. Compliance testing requirements depend on jurisdiction and product class.
7. **Latency regression tests** in continuous integration on target hardware, so software changes do not silently break timing.

Observed results vary with hardware revision, driver and kernel versions, and configuration, so re-validate after any significant change.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Sizing from peak TOPS specifications | Real model throughput far below expectations | Benchmark actual models on target hardware |
| Ignoring memory bandwidth | Perception stalls despite spare compute | Profile bandwidth; use zero-copy paths |
| No thermal validation in the enclosure | Throttling and latency spikes in the field | Test at worst-case ambient with full load |
| Sizing for the mean, not the tail | Missed deadlines intermittently | Design for 99th/99.9th percentile latency |
| Zero headroom | No room for future features or updates | Reserve capacity and plan the upgrade path |
| USB camera bandwidth contention | Dropped frames, unstable streams | Distribute cameras across controllers; prefer dedicated links for critical cameras |
| Depending on the network for safety | Unsafe behavior during link loss | Keep safety and obstacle avoidance onboard |
| Choosing consumer boards for industrial duty | Failures, discontinuation, poor support | Use industrial-grade parts with lifecycle guarantees |
| Unmanaged OTA updates | Bricked robots or fleet-wide regressions | A/B partitions, staged rollout, rollback |
| Overlooking OS and driver support windows | Security and compatibility gaps over the fleet lifetime | Verify long-term support before committing |

### Diagram: Onboard Compute Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 400" width="660" height="400" font-family="sans-serif" font-size="12">
<title>Onboard compute architecture (svg_diagram)</title>
<rect x="0" y="0" width="660" height="400" fill="#ffffff" stroke="#cccccc" />
<text x="330" y="24" text-anchor="middle" font-weight="bold">Onboard Compute Architecture (svg_diagram)</text>

<rect x="20" y="60" width="140" height="150" fill="#e8f1fa" stroke="#1f77b4" />
<text x="90" y="80" text-anchor="middle" font-weight="bold">Sensors</text>
<text x="90" y="105" text-anchor="middle">LiDAR (Ethernet)</text>
<text x="90" y="125" text-anchor="middle">Cameras (MIPI/GMSL/USB)</text>
<text x="90" y="145" text-anchor="middle">IMU (SPI/UART)</text>
<text x="90" y="165" text-anchor="middle">Safety scanners</text>
<text x="90" y="185" text-anchor="middle">Encoders / bumpers</text>

<rect x="240" y="60" width="200" height="150" fill="#eaf6ea" stroke="#2ca02c" />
<text x="340" y="80" text-anchor="middle" font-weight="bold">High-Level Compute (Linux)</text>
<text x="340" y="105" text-anchor="middle">CPU: planning, ROS 2</text>
<text x="340" y="125" text-anchor="middle">GPU/NPU: perception</text>
<text x="340" y="145" text-anchor="middle">NVMe: maps, logs</text>
<text x="340" y="165" text-anchor="middle">Wi-Fi / 5G modem</text>
<text x="340" y="185" text-anchor="middle">Secure boot, TPM</text>

<rect x="240" y="250" width="200" height="60" fill="#fff4e5" stroke="#ff7f0e" />
<text x="340" y="272" text-anchor="middle" font-weight="bold">Real-Time MCU / Drive Control</text>
<text x="340" y="292" text-anchor="middle">Velocity loops, watchdog</text>

<rect x="480" y="250" width="160" height="60" fill="#fdeaea" stroke="#d62728" />
<text x="560" y="272" text-anchor="middle" font-weight="bold">Safety Controller</text>
<text x="560" y="292" text-anchor="middle">Protective stop, STO</text>

<rect x="240" y="340" width="200" height="40" fill="#f3e8fa" stroke="#9467bd" />
<text x="340" y="365" text-anchor="middle" font-weight="bold">Motor Drives / Actuators</text>

<rect x="480" y="60" width="160" height="150" fill="#f5f5f5" stroke="#666666" />
<text x="560" y="80" text-anchor="middle" font-weight="bold">Site Edge / Fleet</text>
<text x="560" y="105" text-anchor="middle">Traffic manager</text>
<text x="560" y="125" text-anchor="middle">Shared perception</text>
<text x="560" y="145" text-anchor="middle">Model serving</text>
<text x="560" y="165" text-anchor="middle">OTA / monitoring</text>

<line x1="160" y1="135" x2="240" y2="135" stroke="#333333" />
<line x1="440" y1="135" x2="480" y2="135" stroke="#333333" stroke-dasharray="5,3" />
<line x1="340" y1="210" x2="340" y2="250" stroke="#333333" />
<line x1="340" y1="310" x2="340" y2="340" stroke="#333333" />
<line x1="480" y1="280" x2="440" y2="280" stroke="#333333" />
<line x1="90" y1="210" x2="90" y2="280" stroke="#333333" />
<line x1="90" y1="280" x2="480" y2="280" stroke="#d62728" stroke-dasharray="4,3" />
<text x="120" y="272" fill="#d62728">Safety I/O path (independent of main compute)</text>
</svg>

### Key Points

- Place workloads by deadline and failure consequence: safety and obstacle avoidance stay onboard, shared and heavy services can live at the site edge, and offline work belongs in the cloud.
- Size from measured workloads on real hardware, and design for tail latency with explicit headroom.
- Treat memory bandwidth, I/O bandwidth, and thermal limits as first-class constraints alongside raw compute.
- Use a two-domain architecture with a real-time controller and a separate safety controller, so high-level software faults cannot defeat protective functions.
- Evaluate ecosystem, long-term software support, and hardware lifecycle, since these often outweigh peak performance in fleet deployments.
- Optimize models for the target accelerator and validate accuracy and latency on that hardware.
- Design OTA updates, monitoring, and security in from the start.

### Conclusion

Edge computing and onboard compute selection determine whether an AMR meets its latency, safety, runtime, and cost targets. Effective choices follow a measured workflow: characterize sensors and software workloads, choose an architecture that separates real-time, high-level, and safety domains, evaluate CPUs, GPUs, NPUs, and FPGAs against real benchmarks, and validate power, thermal, and determinism in the actual enclosure. Site-edge servers extend capability for shared workloads, provided robots degrade safely when connectivity is lost. Lifecycle concerns such as OS support, OTA updates, security, and supply longevity should weigh as heavily as raw performance. Specific hardware capabilities and software support change quickly, so verify against current vendor documentation and validate empirically on target hardware.

### Related Topics

- NVIDIA Jetson, x86 industrial PC, and NPU platform comparison and benchmarking
- PREEMPT_RT tuning and real-time Linux for robotics
- ROS 2 zero-copy transports, composable nodes, and executor tuning
- TensorRT, ONNX Runtime, OpenVINO, and quantization workflows
- Functional safety architecture (ISO 13849, ISO 3691-4) and safety controllers
- Thermal design and power budgeting for mobile robots
- Private 5G and Wi-Fi roaming for edge offloading
- OTA update frameworks (A/B partitions, staged rollout, rollback)
- Secure boot, TPM, and device identity management
- Fleet-level edge orchestration (Kubernetes at the edge, k3s)