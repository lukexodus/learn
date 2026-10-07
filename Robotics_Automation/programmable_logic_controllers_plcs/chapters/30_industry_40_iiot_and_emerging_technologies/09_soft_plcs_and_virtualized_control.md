## Soft PLCs and Virtualized Control


### Overview

A **soft PLC** (software PLC) is a PLC runtime implemented as software that executes IEC 61131-3 programs (and often IEC 61499 or other models) on general-purpose or industrial computing hardware, such as an industrial PC (IPC), embedded computer, or server, instead of on a dedicated, proprietary controller. **Virtualized control** extends this idea by decoupling the control runtime from specific hardware: the control application runs inside a virtual machine (VM), container, or orchestrated cluster, and is provisioned, scaled, and recovered through IT-style infrastructure. It is a central element of **software-defined automation** and the **virtual PLC (vPLC)** concept.

**Key Points**

- A soft PLC runs the same kind of cyclic scan (read inputs, execute logic, write outputs) as a hardware PLC, but the timing guarantees come from the **real-time capabilities of the host platform** (real-time OS, real-time kernel extension, or hypervisor configuration) rather than from a purpose-built controller.
- Determinism is the central engineering concern. General-purpose operating systems, virtualization layers, shared CPU caches, and non-real-time networks introduce jitter unless deliberately mitigated and measured.
- I/O connectivity typically depends on a **real-time fieldbus** (EtherCAT, PROFINET, EtherNet/IP, POWERLINK, Sercos) or on remote I/O, since a server generally lacks native backplane I/O.
- Safety functions remain in certified safety controllers or safety-rated runtimes; they are not delegated to a general-purpose virtualized environment unless the platform is explicitly certified for that purpose.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Soft PLC | PLC runtime delivered as software on general-purpose hardware |
| Hard PLC | Dedicated controller hardware with an embedded runtime |
| Slot PLC / PC-based control | Controller implemented on an IPC, often with a real-time extension and fieldbus master |
| Virtual PLC (vPLC) | Soft PLC running in a VM or container, decoupled from specific hardware |
| Software-defined automation | Architecture where control functions are software services separated from hardware |
| Real-time hypervisor | Hypervisor that partitions CPU cores and guarantees bounded scheduling latency for selected guests |
| Workload consolidation | Running control, HMI, analytics, and other workloads on shared hardware |
| Control-as-a-Service | Provisioning control runtimes as managed services (edge or private cloud) |

---

### Soft PLC Architecture

```mermaid
flowchart TB
    subgraph Host["Industrial PC / Server Hardware"]
        subgraph OS["Real-Time Capable OS Layer"]
            RT[Real-Time Kernel or Extension<br/>PREEMPT_RT, RTOS, RT Subsystem]
            RTC[PLC Runtime<br/>IEC 61131-3 Task Scheduler]
            IOM[Fieldbus Master<br/>EtherCAT / PROFINET / EtherNet/IP]
            RT --> RTC --> IOM
        end
        GPOS[General-Purpose Workloads<br/>HMI, Analytics, Web Services]
        RT -. core isolation .- GPOS
    end
    ENG[Engineering Workstation<br/>Programming and Debug] -->|Download| RTC
    IOM <-->|Real-time Ethernet| IO[Remote I/O, Drives, Sensors]
    RTC <-->|OPC UA / MQTT| UP[SCADA, MES, Edge, Cloud]
```

#### Core Components

1. **Runtime engine:** Compiles or interprets IEC 61131-3 languages (LD, FBD, ST, SFC, IL where supported) and executes them cyclically in prioritized tasks.
2. **Real-time execution environment:** Provides bounded scheduling latency, high-resolution timers, and priority-based preemption.
3. **Fieldbus master / I/O drivers:** Exchange process data with devices at defined cycle times.
4. **Communication services:** OPC UA server/client, MQTT, Modbus TCP, REST, and vendor protocols.
5. **Persistence layer:** Retentive variables, recipes, and configuration stored on non-volatile media.
6. **Engineering and diagnostics:** Online change, breakpoints, trace, logging, and remote management.

---

### Real-Time Foundations

#### Sources of Non-Determinism

- OS scheduler latency and priority inversion
- Interrupts and device drivers (network, storage, graphics)
- CPU power management (C-states, frequency scaling) and thermal throttling
- Shared caches and memory bandwidth contention
- System Management Interrupts (SMIs) from firmware
- Virtualization overhead, VM exits, and hypervisor scheduling
- Garbage collection or dynamic allocation inside the runtime
- Network jitter on non-real-time Ethernet

#### Real-Time Implementation Approaches

| Approach | Description | Considerations |
| --- | --- | --- |
| Real-time kernel extension | A real-time co-kernel or subsystem runs beside a general-purpose OS | Strong determinism; vendor-specific |
| Dedicated RTOS | Control runtime runs on an RTOS (for example VxWorks, QNX, or similar) | High determinism; different ecosystem |
| Linux with PREEMPT_RT | Fully preemptible kernel patch set, tuned with isolated cores | Open, flexible; requires careful tuning and validation |
| Real-time hypervisor | Partitions cores between a real-time guest and general-purpose guests | Strong isolation; added complexity |
| Container on tuned RT Linux host | Control runtime containerized with pinned cores and RT scheduling | Portable; determinism depends on host configuration |

[Unverified] The suitability of a given approach depends on the required cycle time, jitter tolerance, and hardware, and must be established by measurement on the target platform.

#### Timing Metrics

For a periodic control task with nominal period $T$, the release time of job $k$ is ideally $t_k = kT$. Measured **jitter** is the deviation of actual start times:

$$J_k = t_k^{\text{actual}} - kT$$

Worst-case jitter is $J_{\max} = \max_k |J_k|$. A common design requirement is that $J_{\max}$ remains small relative to $T$ and to the process dynamics.

**Task schedulability** (utilization of a single-core fixed-priority system with $n$ periodic tasks, computation times $C_i$, and periods $T_i$):

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For rate-monotonic scheduling, the classical sufficient (not necessary) bound is

$$U \le n\left(2^{1/n} - 1\right)$$

which approaches $\ln 2 \approx 0.693$ as $n$ grows. Real systems must also account for I/O latency, interrupts, and blocking, so measured margins are essential.

**Control-loop impact of delay.** A pure delay $\tau$ contributes phase lag at the loop crossover frequency $\omega_c$:

$$\Delta\phi = -\omega_c \tau$$

Added latency and jitter from virtualization reduce phase margin, so delay-sensitive loops (fast motion control) are the most demanding candidates for virtualization.

---

### Virtualization Models for Control

#### Level 1: Soft PLC on Bare-Metal RT Host

The runtime runs directly on an IPC with a real-time OS or extension. This is the most mature PC-based control model.

#### Level 2: Soft PLC in a Real-Time Hypervisor Partition

A hypervisor assigns dedicated cores and I/O devices (for example, a network interface via passthrough) to a real-time guest, isolating it from general-purpose guests.

#### Level 3: Containerized Soft PLC

The runtime is packaged as a container image, run with CPU pinning, real-time scheduling classes, and dedicated network interfaces.

#### Level 4: Orchestrated Virtual PLC (Software-Defined Control)

Multiple vPLC instances run on a cluster of edge servers under an orchestrator (for example, Kubernetes variants adapted for real-time), with automated failover, scaling, and lifecycle management. Real-time behavior over shared networks typically relies on **Time-Sensitive Networking (TSN)** or dedicated deterministic segments.

```mermaid
flowchart LR
    subgraph Cluster["Edge Compute Cluster"]
        N1[Node A<br/>vPLC 1, vPLC 2]
        N2[Node B<br/>vPLC 3, Standby vPLC 1]
        ORCH[Orchestrator<br/>Scheduling, Health, Failover]
        ORCH --> N1
        ORCH --> N2
    end
    TSN[TSN-Capable Network<br/>Deterministic Traffic Classes]
    IO1[Remote I/O Cell 1]
    IO2[Remote I/O Cell 2]
    N1 <--> TSN
    N2 <--> TSN
    TSN <--> IO1
    TSN <--> IO2
    MGMT[Management and Monitoring<br/>Images, Versions, Logs] --> ORCH
```

#### Comparison of Deployment Models

| Attribute | Hard PLC | Soft PLC (bare metal) | Soft PLC (hypervisor) | Containerized vPLC | Orchestrated vPLC |
| --- | --- | --- | --- | --- | --- |
| Determinism | Highest, hardware-defined | High, if tuned | High with core isolation | Moderate to high, host-dependent | Depends on host and network |
| Hardware flexibility | Low | Medium | High | High | Very high |
| Workload consolidation | Low | Medium | High | High | Very high |
| Lifecycle automation | Limited | Moderate | Moderate | High | Very high |
| Operational complexity | Low | Medium | High | Medium to high | High |
| Typical use | Machine control, safety | Motion, machine control | Consolidated cell control | Edge control services | Software-defined plants |

---

### I/O and Networking

Because servers lack backplane I/O, a soft PLC typically reaches the process through:

- **EtherCAT master** (software master running with real-time NIC drivers)
- **PROFINET IO controller** (software stack, often with specialized NICs)
- **EtherNet/IP scanner**
- **Remote I/O and drive interfaces** over deterministic Ethernet
- **OPC UA over TSN and OPC UA FX** (Field eXchange) as an emerging vendor-neutral controller-to-controller and controller-to-device approach [Unverified: maturity and product availability vary by vendor]

#### Networking Considerations

- **Dedicated NICs** for real-time fieldbus traffic, isolated from IT traffic.
- **NIC passthrough** (for example SR-IOV or PCI passthrough) in virtualized setups to bypass virtual switches and reduce jitter.
- **TSN (IEEE 802.1)** standards provide time synchronization (802.1AS), scheduled traffic (802.1Qbv), frame preemption (802.1Qbu/802.3br), and redundancy (802.1CB).
- **Precision Time Protocol (PTP)** for clock synchronization across controllers, drives, and I/O.

Bandwidth estimate for cyclic process data on a fieldbus segment:

$$B \approx \frac{N_{\text{dev}} \cdot s_{\text{frame}} \cdot 8}{T_{\text{cycle}}}$$

where $N_{\text{dev}}$ is the number of devices, $s_{\text{frame}}$ is the average frame size in bytes (including protocol overhead), and $T_{\text{cycle}}$ is the cycle time. This is an approximation; protocol framing, bundling, and topology alter the result.

---

### Practical Examples

#### Example 1: Structured Text Program Portable Across Runtimes

A well-structured IEC 61131-3 program is largely portable across soft and hard runtimes at the language level, although libraries, I/O mappings, and task configuration remain vendor-specific.

```iecst
PROGRAM PRG_Heater
VAR
    rTemp        : REAL;          // Mapped from I/O
    rSetpoint    : REAL := 60.0;
    rOutPct      : REAL;          // Mapped to I/O
    fbPid        : FB_PID;        // Vendor or library PID block
    bEnable      : BOOL;
END_VAR

fbPid(
    PV       := rTemp,
    SP       := rSetpoint,
    ENABLE   := bEnable,
    KP       := 2.5,
    TI       := T#30S,
    TD       := T#0S,
    OUT_MIN  := 0.0,
    OUT_MAX  := 100.0,
    OUT      => rOutPct
);
```

**Output**

`rOutPct` is driven by the PID block each task cycle. `FB_PID` is a placeholder: parameter names, units, and behavior differ across libraries, so verify against the target runtime.

#### Example 2: Task Configuration Concept

A typical soft PLC task configuration assigns priorities and cycle times to separate tasks so time-critical logic preempts slower logic.



```
Task: FastControl     Type: Cyclic   Interval: 1 ms     Priority: 1   Program: PRG_Motion
Task: MainControl     Type: Cyclic   Interval: 10 ms    Priority: 5   Program: PRG_Heater, PRG_Sequence
Task: Diagnostics     Type: Cyclic   Interval: 100 ms   Priority: 15  Program: PRG_Diag
Task: Background      Type: Free-running  Priority: 30  Program: PRG_Logging
```

**Key Points**

- Assign the shortest interval to the highest priority (rate-monotonic style).
- Monitor **task execution time and overrun counters**; an overrun indicates the cycle budget was exceeded.

#### Example 3: Tuning a Linux Host for a Real-Time Control Guest

Illustrative host preparation steps for a PREEMPT_RT Linux host. Parameters and paths vary by distribution, kernel, and hardware; validate each setting on the target system.

```bash
# 1. Kernel command line (GRUB): isolate cores 2-3 for the control runtime
#    and reduce interference
#    GRUB_CMDLINE_LINUX="isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3 \
#      irqaffinity=0,1 processor.max_cstate=1 intel_idle.max_cstate=0 \
#      nosoftlockup tsc=reliable"

# 2. Set CPU governor to performance on isolated cores
for c in 2 3; do
  echo performance | sudo tee /sys/devices/system/cpu/cpu$c/cpufreq/scaling_governor
done

# 3. Move IRQs away from isolated cores (example for one IRQ number)
echo 3 | sudo tee /proc/irq/<IRQ_NUMBER>/smp_affinity

# 4. Run the PLC runtime pinned to the isolated cores with a real-time policy
sudo taskset -c 2,3 chrt -f 80 /opt/plc/runtime --config /etc/plc/runtime.conf
```

**Output**

The runtime executes on cores that the scheduler and most interrupts avoid, with FIFO real-time scheduling at priority 80. The effect must be verified with latency measurements (see Example 4).

#### Example 4: Measuring Scheduling Latency

The `cyclictest` tool (from the rt-tests suite) measures wake-up latency, a standard first check of host determinism.

```bash
sudo cyclictest --mlockall --smp --priority=90 --interval=1000 \
                --distance=0 --duration=24h --histogram=400 \
                --affinity=2,3 > latency_histogram.txt
```

**Output**

A histogram of wake-up latencies with the maximum observed value. Test under representative **stress conditions** (CPU, memory, network, and disk load, plus the actual workloads) and for durations long enough to capture rare events. Observed maxima from short tests do not bound the worst case. [Inference] Long-duration testing under load is generally needed before trusting a configuration for production.

#### Example 5: Containerized Soft PLC with Resource Isolation

```yaml
services:
  vplc:
    image: registry.example.com/control/vplc-runtime:4.2.1
    cpuset: "2,3"                 # Pin to isolated cores
    cap_add:
      - SYS_NICE                  # Allow real-time scheduling
      - IPC_LOCK                  # Allow memory locking
    ulimits:
      rtprio: 95
      memlock: -1
    network_mode: host            # Or dedicated NIC via macvlan/passthrough
    restart: unless-stopped
    volumes:
      - plc-retain:/var/plc/retain
      - ./config:/etc/plc:ro
volumes:
  plc-retain:
```

**Key Points**

- `cpuset` pinning, memory locking, and real-time priorities help a container behave deterministically, but they only work when the **host kernel and CPU isolation are configured correctly**.
- Avoid overlay networking and software bridges on the real-time data path; prefer host networking, dedicated NICs, or passthrough.
- Retentive data must live on persistent volumes with defined write behavior (flush and power-loss handling).

#### Example 6: Software Watchdog and Overrun Monitoring (Structured Text)

```iecst
FUNCTION_BLOCK FB_TaskHealth
VAR_INPUT
    tCycleExpected : TIME := T#10MS;
    tCycleMeasured : TIME;         // From runtime diagnostic
    udiOverrunCnt  : UDINT;        // From runtime diagnostic
    tJitterLimit   : TIME := T#1MS;
END_VAR
VAR_OUTPUT
    bJitterWarn    : BOOL;
    bOverrunAlarm  : BOOL;
    bHealthy       : BOOL;
END_VAR
VAR
    udiOverrunLast : UDINT;
    tDeviation     : TIME;
END_VAR

IF tCycleMeasured > tCycleExpected THEN
    tDeviation := tCycleMeasured - tCycleExpected;
ELSE
    tDeviation := tCycleExpected - tCycleMeasured;
END_IF

bJitterWarn   := tDeviation > tJitterLimit;
bOverrunAlarm := udiOverrunCnt > udiOverrunLast;
udiOverrunLast := udiOverrunCnt;

bHealthy := NOT bJitterWarn AND NOT bOverrunAlarm;
```

**Output**

`bHealthy` drops when jitter exceeds the limit or a new overrun is recorded, allowing the program to raise diagnostics or move to a safe state. How runtime diagnostics are exposed (system function blocks, system variables) is vendor specific.

---

### High Availability and Redundancy

Virtualized control makes redundancy more flexible but does not remove the need for careful design.

| Pattern | Description | Notes |
| --- | --- | --- |
| Cold standby | Backup instance started after failure | Longest recovery; simplest |
| Warm standby | Backup loaded and synchronized periodically | Moderate recovery time |
| Hot standby (state synchronized) | Backup mirrors controller state and takes over rapidly | Requires state replication and deterministic switchover; bumpless transfer must be validated |
| Fault-tolerant hardware/hypervisor | Lockstep or checkpointed VM execution | Vendor-specific; overhead and certification vary |
| Orchestrator-managed failover | Cluster restarts or moves a vPLC to healthy node | Restart time may exceed the process tolerance unless combined with hot standby |

Availability of a redundant pair, assuming independent failures with availability $A$ per unit:

$$A_{\text{pair}} = 1 - (1 - A)^2$$

This ignores common-cause failures (shared network, power, software bugs) and switchover time, which often dominate real availability. [Inference] Software faults replicated across identical standby instances can defeat redundancy, so diversity or staged rollout is a consideration.

**Key Points**

- Validate **bumpless transfer**: outputs and control state must remain consistent through switchover.
- Define recovery behavior explicitly: fail-safe outputs, hold-last-value, or controlled stop.
- Test failover under load and during faults, not just in idle conditions.

---

### Lifecycle and DevOps for Control

Virtualized control brings IT-style practices into OT:

- **Version control** of PLC code, configuration, and infrastructure definitions.
- **Continuous integration:** Automated compile, static analysis, unit tests, and simulation on every commit.
- **Virtual commissioning:** Test the control application against a plant model (software-in-the-loop) before deployment.
- **Immutable images:** Runtime and dependencies packaged as versioned, signed images.
- **Staged rollout:** Development, test, staging, and production, with rollback.
- **Configuration management:** Declarative infrastructure (for example, deployment manifests) with peer review.
- **Backup and restore:** Program, retained data, and configuration.

```mermaid
flowchart LR
    A[Commit PLC Code and Config] --> B[Automated Build and Static Analysis]
    B --> C[Unit and Simulation Tests<br/>Virtual Plant Model]
    C --> D{Tests Pass?}
    D -->|No| A
    D -->|Yes| E[Sign and Publish Artifact]
    E --> F[Deploy to Test Environment<br/>Virtual or HIL]
    F --> G[Approval and Change Control]
    G --> H[Staged Production Rollout]
    H --> I[Monitor Timing and Health]
    I -.->|Rollback if degraded| H
```

---

### Security Considerations

Soft PLCs inherit the threat surface of general-purpose computing (OS vulnerabilities, hypervisor flaws, container escape, supply chain).

- **Network segmentation:** Follow IEC 62443 zones and conduits; isolate the real-time fieldbus network from IT and cloud networks.
- **Hardening:** Minimal OS images, disabled unused services, secure boot, and measured boot where available.
- **Isolation:** Least-privilege containers (non-root, restricted capabilities), read-only file systems, and strong hypervisor partitioning.
- **Supply chain integrity:** Signed images and artifacts, software bills of materials (SBOM), and vulnerability scanning.
- **Patch management:** Coordinated OS, hypervisor, runtime, and library updates with regression testing of timing behavior, since patches can alter real-time performance.
- **Access control:** Role-based access, multi-factor authentication for engineering access, and audit logging of downloads and online changes.
- **Secure communications:** OPC UA security policies with certificates, TLS for MQTT and HTTPS.
- **Shared-resource risks:** Co-located workloads (HMI, analytics) increase the risk of interference and lateral movement; prefer strong separation.

---

### Safety Considerations

- Standard soft PLC and vPLC platforms are **not safety-rated by default**. Safety functions (emergency stop, safe torque off, guard interlocking) generally belong in certified safety controllers or safety I/O using protocols such as PROFIsafe, CIP Safety, or FSoE (Fail Safe over EtherCAT).
- [Unverified] Some vendors offer safety-certified software runtimes or partitioned platforms; certification scope, SIL/PL level, and constraints are product specific and must be verified in the vendor's certificate and safety manual.
- Applicable functional safety standards include IEC 61508, IEC 62061, and ISO 13849-1. Compliance requires a documented safety lifecycle, not just a certified component.
- Treat virtualization and orchestration changes (host updates, migration, scaling) as changes to the control system subject to management of change.

---

### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Hardware independence and flexibility | Determinism depends on tuning, validation, and platform choice |
| Workload consolidation (control, HMI, analytics on shared hardware) | Added complexity and larger attack surface |
| High computational power and memory | Skill gap spanning control, real-time Linux, virtualization, networking, security |
| Easier scaling, cloning, and migration | Fieldbus master and I/O driver compatibility constraints |
| Modern DevOps: CI/CD, testing, version control | Certification and validation burden in regulated industries |
| Faster hardware refresh and reduced obsolescence risk | Vendor licensing models and ecosystem lock-in |
| Simulation and digital-twin integration | Timing regressions after OS, driver, or firmware updates |
| Flexible redundancy and recovery options | Long industrial lifecycles conflict with fast IT update cadences |

---

### Suitability Assessment

| Application | Typical Suitability for Virtualized Control |
| --- | --- |
| Slow process control (temperature, level, flow; cycles of 100 ms to seconds) | Generally well suited |
| Discrete machine sequencing (cycles of 10 to 50 ms) | Suitable with a tuned real-time host |
| Motion control with fast loops (sub-millisecond to 1 ms) | Feasible on bare-metal or hypervisor-partitioned soft PLC platforms; demanding for containerized or orchestrated setups |
| High-speed synchronized multi-axis motion | Typically bare-metal or tightly integrated PC-based control |
| Safety functions | Only with certified safety-rated platforms; otherwise separate safety controllers |
| Batch and continuous process plants (large scale consolidation) | Active area of software-defined control; requires availability and validation planning |

[Inference] These ranges are indicative. Actual suitability depends on loop dynamics, jitter tolerance, and the measured performance of the specific platform.

---

### Vendor and Ecosystem Landscape

Illustrative examples (offerings, naming, and availability change; verify against current vendor documentation):

| Category | Examples |
| --- | --- |
| PC-based control platforms | Beckhoff TwinCAT, CODESYS Control (runtime on many IPC and embedded targets), B&R Automation Runtime, Bosch Rexroth ctrlX CORE and ctrlX OS |
| Vendor software controllers | Siemens SIMATIC S7-1500 Software Controller, Rockwell Automation software-based control offerings, Schneider Electric software-defined automation and virtual control offerings |
| Open and community ecosystem | OpenPLC, CODESYS-based runtimes, IEC 61499 runtimes (for example Eclipse 4diac) |
| Virtualization and real-time platforms | Real-time hypervisors, PREEMPT_RT Linux distributions, Kubernetes variants adapted for edge |
| Open-standards initiatives | OPC UA FX, TSN profiles (IEC/IEEE 60802), and industry alliances for software-defined automation |

---

### Design Guidelines and Best Practices

1. **Define timing requirements first.** Specify cycle time, allowable jitter, and worst-case latency from the process dynamics before choosing an architecture.
2. **Match architecture to determinism needs.** Use bare-metal or hypervisor-partitioned real-time hosts for demanding loops; use containerized or orchestrated vPLCs where timing tolerance allows.
3. **Isolate real-time from non-real-time workloads.** Use core isolation, dedicated NICs, memory locking, and separate hypervisor partitions.
4. **Measure, do not assume.** Benchmark latency and jitter under peak load on the exact hardware, firmware, and software stack, for extended durations.
5. **Standardize hardware and software baselines.** Fix BIOS settings (disable power saving and SMI sources where possible), kernel versions, and driver versions.
6. **Re-validate after every change.** OS, firmware, driver, and runtime updates can change timing.
7. **Design fail-safe behavior.** Define outputs and states for controller failure, overrun, and communication loss.
8. **Keep safety independent.** Use certified safety controllers and protocols.
9. **Engineer redundancy end to end.** Include network, power, storage, and I/O paths, not only the compute node.
10. **Secure the platform.** Apply IEC 62443 practices, hardening, signed artifacts, and controlled access.
11. **Use simulation and CI.** Automate tests with virtual plant models before deployment.
12. **Monitor continuously.** Track task execution time, overruns, jitter, CPU and memory, temperature, and I/O health.
13. **Plan lifecycle.** Align OS and hypervisor support windows with plant lifecycles; document rollback procedures.
14. **Start small.** Pilot with non-critical loops, then expand as confidence and operational experience grow.

---

### Common Challenges

- **Jitter and latency spikes** from firmware (SMIs), power management, or unexpected driver behavior.
- **I/O and fieldbus compatibility:** Not all masters, NICs, and drivers perform equally under virtualization.
- **Timing regressions** after updates to kernel, hypervisor, or firmware.
- **Skills and organizational gaps** between OT engineers and IT/infrastructure teams.
- **Vendor lock-in and licensing complexity** for runtimes, hypervisors, and orchestration.
- **Validation in regulated industries,** where changes to the platform trigger revalidation.
- **Failover time versus process tolerance,** especially for orchestrator-driven restarts.
- **Cybersecurity exposure** from converged IT/OT infrastructure.
- **Diagnostic complexity:** Root-causing a timing problem across application, OS, hypervisor, and network layers.

---

### Implementation Roadmap

1. **Identify candidate applications** and classify by timing criticality and safety impact.
2. **Establish timing and availability requirements** (cycle time, jitter, recovery time objective).
3. **Select the architecture:** soft PLC on IPC, hypervisor partition, containerized vPLC, or orchestrated cluster.
4. **Select the platform and I/O approach:** runtime, fieldbus master, NICs, and TSN or dedicated network design.
5. **Prototype and benchmark:** Run latency tests under stress and with representative I/O.
6. **Design the security model:** Zones, conduits, hardening, identity, and patching process.
7. **Design redundancy and failure behavior,** and test switchover and recovery.
8. **Build the toolchain:** Version control, CI, simulation, artifact signing, and deployment automation.
9. **Pilot on a non-critical process,** run in parallel or shadow mode where possible.
10. **Commission with change control,** including documentation and operator training.
11. **Operate and monitor:** Track timing, health, and security; schedule patch and regression cycles.
12. **Scale using templates,** and review lessons learned before expanding to critical processes.

---

### Illustration: Hard PLC versus Virtualized Control

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" font-family="Arial, sans-serif" font-size="13">
<title>Hard PLC versus Virtualized Control (svg_diagram)</title>
<text x="410" y="22" text-anchor="middle" font-weight="bold">Hard PLC versus Virtualized Control (svg_diagram)</text>

<text x="180" y="52" text-anchor="middle" font-weight="bold">Hard PLC</text>

<rect x="40" y="65" width="280" height="60" rx="8" fill="`#e6f4ea`" stroke="`#2e7d32`" />

<text x="180" y="90" text-anchor="middle">Dedicated Controller</text>

<text x="180" y="108" text-anchor="middle" font-size="11">Proprietary RTOS + Runtime + Backplane I/O</text>

<rect x="40" y="150" width="280" height="45" rx="8" fill="`#eceff1`" stroke="`#455a64`" />

<text x="180" y="177" text-anchor="middle">Sensors, Actuators, Drives</text>

<line x1="180" y1="125" x2="180" y2="150" stroke="#333" stroke-width="2" marker-end="url(#vpArrow)" />

<text x="180" y="225" text-anchor="middle" font-size="12">Control tied to specific hardware</text>

<text x="600" y="52" text-anchor="middle" font-weight="bold">Virtualized Control</text>

<rect x="440" y="65" width="320" height="110" rx="8" fill="`#f3e5f5`" stroke="`#6a1b9a`" />

<text x="600" y="83" text-anchor="middle" font-size="12">Industrial Server / Edge Cluster</text>

<rect x="455" y="92" width="90" height="36" rx="6" fill="`#e6f4ea`" stroke="`#2e7d32`" />

<text x="500" y="115" text-anchor="middle" font-size="12">vPLC 1</text>

<rect x="555" y="92" width="90" height="36" rx="6" fill="`#e6f4ea`" stroke="`#2e7d32`" />

<text x="600" y="115" text-anchor="middle" font-size="12">vPLC 2</text>

<rect x="655" y="92" width="90" height="36" rx="6" fill="`#fff4e5`" stroke="`#ef6c00`" />

<text x="700" y="115" text-anchor="middle" font-size="12">HMI / Edge</text>

<rect x="455" y="136" width="290" height="30" rx="6" fill="`#e8f0fe`" stroke="`#3b5998`" />

<text x="600" y="156" text-anchor="middle" font-size="12">RT Hypervisor or RT Linux Host</text>

<rect x="480" y="200" width="240" height="40" rx="8" fill="`#fff4e5`" stroke="`#ef6c00`" />

<text x="600" y="225" text-anchor="middle" font-size="12">Deterministic Network (TSN / Fieldbus)</text>

<line x1="600" y1="175" x2="600" y2="200" stroke="#333" stroke-width="2" marker-end="url(#vpArrow)" />

<rect x="480" y="265" width="240" height="40" rx="8" fill="`#eceff1`" stroke="`#455a64`" />

<text x="600" y="290" text-anchor="middle" font-size="12">Remote I/O, Drives, Sensors</text>

<line x1="600" y1="240" x2="600" y2="265" stroke="#333" stroke-width="2" marker-end="url(#vpArrow)" />

<text x="180" y="290" text-anchor="middle" font-size="12">Determinism by design</text>

<text x="180" y="308" text-anchor="middle" font-size="12">Determinism by configuration and validation</text>

</svg>

---

### Summary

**Conclusion**

Soft PLCs and virtualized control move the PLC runtime from dedicated hardware to software running on industrial PCs, real-time hypervisors, containers, and orchestrated edge clusters. This delivers hardware independence, workload consolidation, modern DevOps practices, flexible redundancy, and easier integration with analytics and simulation. The trade-off is that determinism, availability, and security become properties of a carefully engineered and continuously validated platform rather than inherent characteristics of a purpose-built controller. Successful implementations define timing requirements first, isolate real-time workloads with core pinning and dedicated networking (often TSN or a real-time fieldbus), measure latency and jitter under realistic load for extended periods, design explicit fail-safe and failover behavior, and apply strong cybersecurity and change control. Safety functions remain in certified safety systems unless a platform is explicitly certified for them. Platform capabilities, standards, and products evolve, so verify details against current vendor documentation and validate behavior on the target hardware.

**Related Topics**

- IEC 61131-3 runtime architecture and task scheduling
- IEC 61499 and distributed, event-driven control
- Real-time Linux (PREEMPT_RT), CPU isolation, and latency measurement
- Real-time hypervisors and mixed-criticality systems
- Time-Sensitive Networking (TSN) and IEEE/IEC 60802 profiles
- OPC UA FX and OPC UA over TSN
- EtherCAT, PROFINET, and EtherNet/IP software masters and scanners
- Containers and Kubernetes for industrial edge
- Software-defined automation and Control-as-a-Service
- High availability, redundancy, and bumpless transfer
- Virtual commissioning and digital twins
- CI/CD and DevOps for PLC development
- IEC 62443 security for virtualized control systems
- Functional safety (IEC 61508, ISO 13849) and safety-rated software runtimes
- Edge computing and edge-capable PLCs