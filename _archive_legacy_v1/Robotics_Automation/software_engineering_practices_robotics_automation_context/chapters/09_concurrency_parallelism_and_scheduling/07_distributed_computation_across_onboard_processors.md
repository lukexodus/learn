## Distributed Computation Across Onboard Processors


### Overview

Distributed computation across onboard processors refers to partitioning a robot's software workload across multiple physically distinct compute units within the same vehicle or system — separate SoCs, MCUs, and companion computers — rather than running everything on a single processor. This extends the multi-process architecture concepts (fault isolation, IPC) to a setting where the "processes" are additionally separated by a physical hardware and often network boundary, introducing considerations (heterogeneous compute capability, physical interconnect bandwidth/latency, independent power/thermal domains, partial-failure semantics) that pure same-machine multi-process design does not need to address.

### Why Distribute Across Multiple Onboard Processors

```mermaid
flowchart TD
    A[Reasons to Distribute Onboard Compute] --> B[Heterogeneous workload requirements]
    A --> C[Physical/electrical proximity to hardware]
    A --> D[Fault isolation and independent failure domains]
    A --> E[Real-time determinism isolation]
    A --> F[Power/thermal partitioning]
    B --> B1["GPU-class perception vs. MCU-class control"]
    C --> C1["Sensor/actuator driver close to the physical interface"]
    D --> D1["Companion computer crash doesn't halt safety-critical control loop"]
    E --> E1["RTOS/MCU control loop isolated from non-deterministic companion computer"]
```

**Key Points**

- **Heterogeneous workload matching**: a single processor rarely offers the best fit for both GPU-class perception/inference work and MCU-class hard-real-time motor control simultaneously — distributing these onto separate hardware (a companion computer with a capable GPU, and a microcontroller running an RTOS) lets each workload run on hardware actually suited to it, directly connecting to the hardware acceleration and RTOS concepts covered earlier in this chapter and the previous one
- **Physical proximity**: placing a sensor or actuator driver on an MCU physically close to that hardware reduces wiring complexity and signal integrity concerns compared to routing raw sensor signals a longer distance to a centralized compute unit — this is the same motivation introduced under micro-ROS for microcontroller integration, where MCU-hosted drivers connect to a central Agent rather than routing raw signals to a single central computer
- **Fault isolation across the physical/power boundary**: a companion computer running a non-real-time OS (even one patched with `PREEMPT_RT`) crashing or hanging does not, if the architecture is designed correctly, prevent an MCU running an independent RTOS from continuing to execute a safety-critical control loop or safe-stop behavior — this is a stronger isolation guarantee than same-machine multi-process fault isolation provides, since a companion computer's total power loss or kernel panic doesn't share fate with a physically separate MCU on its own power rail
- **Determinism isolation**: keeping hard-real-time control entirely on a dedicated RTOS/MCU, physically separate from a companion computer running heavier, less deterministic workloads (perception, planning, logging), avoids any risk of the companion computer's own scheduling jitter or resource contention affecting the control loop's timing guarantees — a stronger and more architecturally enforced version of the "PREEMPT_RT host + dedicated RTOS/MCU for the innermost loop" hybrid pattern introduced under real-time Linux kernels

### Common Onboard Compute Topologies

```mermaid
flowchart TD
    subgraph Topology1["Companion Computer + Single MCU"]
        CC1[Companion Computer: perception, planning] <-->|serial/UDP, micro-ROS or custom protocol| MCU1[MCU: motor control, IMU]
    end
    subgraph Topology2["Companion Computer + Multiple MCUs"]
        CC2[Companion Computer] <--> MCU2A[MCU: Arm A control]
        CC2 <--> MCU2B[MCU: Arm B control]
        CC2 <--> MCU2C[MCU: Base/mobility control]
    end
    subgraph Topology3["Multiple Companion Computers"]
        CC3A[Companion Computer: Perception/GPU] <-->|network| CC3B[Companion Computer: Planning/Navigation]
        CC3B <--> MCU3[MCU: Control]
    end
```

**Key Points**

- **Companion computer + single MCU**: the simplest distributed topology, typical of small mobile robots and drones — a single-board computer (Raspberry Pi, NVIDIA Jetson, or similar) handles perception and higher-level planning, communicating with one MCU handling low-level motor/sensor I/O, commonly via the micro-ROS architecture introduced earlier or a custom serial protocol
- **Companion computer + multiple MCUs**: appropriate when distinct physical subsystems (multiple arms, a mobile base, a gripper) each warrant their own dedicated, physically local control loop — mirroring the multi-MCU micro-ROS Agent example (multiple MCUs connecting to one Agent over independent transports) shown under micro-ROS for microcontroller integration
- **Multiple companion computers**: larger or more capable robots may distribute even the non-real-time workload itself across multiple more capable processors (e.g., separating perception/GPU-heavy inference onto one board from planning/navigation on another), introducing genuine network-style distributed systems concerns (partial network partition, message ordering across nodes) beyond what a single companion computer + MCU topology needs to address

### Communication Between Onboard Processors

**Key Points**

- The interconnect choice between onboard processors follows the same tradeoffs surveyed under multi-process IPC and lightweight middleware alternatives, but now constrained by what physical interconnect actually exists between the boards — common onboard options include UART/serial, Ethernet, USB, CAN bus, and, for tightly integrated multi-board systems, a shared high-speed interconnect like PCIe
- **CAN bus** deserves specific mention in this context: widely used in automotive and mobile robotics for connecting multiple distributed controllers over a single differential-pair bus, offering good electrical robustness and built-in message prioritization/arbitration, though at comparatively low bandwidth relative to Ethernet — well suited to control/status messages between multiple MCUs rather than bulk sensor data transport
- Between a companion computer and an MCU, the micro-ROS Agent/Client architecture (over serial or UDP, as detailed under micro-ROS for microcontroller integration) is a common ROS2-native choice; between multiple companion computers, standard ROS2 DDS communication over Ethernet is typical, with the same discovery and QoS considerations that apply to any multi-machine ROS2 deployment
- Network-based communication between onboard processors introduces the same interfacing considerations discussed under interfacing across middleware generations when the processors run different generations of software stack (e.g., a legacy MCU firmware speaking a custom protocol alongside a ROS2-native companion computer) — a gateway or bridge pattern is the standard resolution

### Clock Synchronization Across Processors

**Key Points**

- Sensor fusion and any cross-processor timing-sensitive computation (e.g., correlating a camera frame timestamped on one board with an IMU sample timestamped on another) requires the multiple processors' clocks to be synchronized to a common time reference, since each board's local clock otherwise drifts independently
- **PTP (Precision Time Protocol, IEEE 1588)** is a common mechanism for sub-microsecond clock synchronization over Ethernet between onboard processors, more precise than NTP (Network Time Protocol) and appropriate where tight cross-board timestamp correlation matters for sensor fusion accuracy
- For a micro-ROS MCU client connected via the Agent, clock synchronization between the MCU's local time reference and the Agent/companion computer's ROS time is a distinct concern from the Agent's own bridging function, and must be explicitly addressed (via a synchronization protocol exchange between Client and Agent) for MCU-originated sensor timestamps to be meaningfully comparable to companion-computer-originated timestamps [Inference] the specific mechanism and precision achievable will depend on the transport in use (serial vs. UDP) and the specific micro-ROS release's synchronization support, which should be verified against current documentation for a given deployment rather than assumed uniform

### Partial Failure and Degraded-Mode Operation

```mermaid
flowchart TD
    A[Companion computer failure detected] --> B{MCU has independent safe-stop capability?}
    B -->|Yes| C[MCU executes safe-stop / degraded-mode behavior autonomously]
    B -->|No| D[Robot enters undefined/unsafe state — architecture gap]
    E[MCU failure detected by companion computer] --> F{Companion computer can detect loss of MCU heartbeat?}
    F -->|Yes| G[Companion computer halts commands, triggers alert/shutdown]
    F -->|No| H[Companion computer may continue issuing commands to a non-responsive MCU]
```

**Key Points**

- Distributing computation across multiple onboard processors introduces genuine **partial failure**: unlike a single-processor system where a crash typically halts everything at once, a companion computer can fail while an MCU continues running, or vice versa — and the system's behavior in each partial-failure case must be an explicit design decision, not an accident of whatever the hardware happens to do
- A well-designed distributed onboard architecture gives the MCU (or whichever processor handles the most safety-critical, lowest-level control) the ability to recognize loss of communication from the companion computer (e.g., via a heartbeat timeout, directly analogous to the watchdog timer concept introduced under interrupt handling and hardware timers) and autonomously enter a safe-stop or degraded-mode behavior, rather than continuing to act on stale commands or simply halting unpredictably
- Symmetrically, the companion computer should detect loss of its MCU counterpart (via a similar heartbeat/liveness mechanism) and respond appropriately — continuing to issue high-level commands to an unresponsive or crashed MCU serves no purpose and can mask a fault that should instead trigger an alert or higher-level safety response
- This heartbeat/watchdog-based mutual liveness monitoring between physically distributed onboard processors is the direct multi-processor analog of the single-process watchdog timer pattern and the bootloader boot-confirmation pattern introduced elsewhere in this domain — the same underlying principle (detect absence of an expected "I am healthy" signal within a bounded window, and react rather than assume continued correct operation) recurs at the interrupt/hardware level, the firmware-update level, and now the multi-processor system level

### Design Considerations Summary

**Example**

| Consideration | Single-Processor Equivalent | Distributed Onboard-Specific Addition |
| --- | --- | --- |
| Fault isolation | Multi-process (same-machine) | Independent power/failure domains — a full board crash or power loss is isolated |
| Communication | IPC (shared memory, sockets, pipes) | Physical interconnect choice (CAN, Ethernet, serial, USB), each with distinct bandwidth/latency/robustness tradeoffs |
| Clock/time coordination | Shared system clock, no coordination needed | Explicit clock synchronization (PTP/NTP or protocol-specific) required for cross-board timestamp correlation |
| Liveness monitoring | Process supervisor / systemd-style restart | Heartbeat-based mutual liveness detection across physically independent processors, each capable of autonomous degraded-mode response |
| Determinism | Single scheduler's guarantees apply system-wide | Each processor's determinism guarantees are independent — a non-real-time companion computer's jitter cannot affect an MCU's control loop only if genuinely isolated at the hardware/software boundary |

---

**Related Topics**

- CAN bus protocol details and message prioritization/arbitration for multi-controller robotics buses
- PTP (IEEE 1588) configuration for sub-microsecond onboard clock synchronization
- Heartbeat/liveness protocol design and degraded-mode/safe-stop behavior specification
- micro-ROS Agent/Client architecture as a specific companion-computer-to-MCU communication pattern
- Distributed systems failure models (partial failure, network partition) as applied to onboard (rather than networked/cloud) contexts