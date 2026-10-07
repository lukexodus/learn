## Virtual PLCs and Software-Defined Automation


### 1. Overview

A **virtual PLC (vPLC)** is a programmable logic controller whose control runtime (the scan/cycle engine that executes IEC 61131-3 or IEC 61499 logic) runs as software on general-purpose or industrial compute hardware (an industrial PC, an edge server, or a data-center cluster) instead of on a dedicated, vendor-specific controller. The runtime may live in a bare-metal real-time OS, a virtual machine, or a container.

**Software-Defined Automation (SDA)** is the broader architectural approach in which control functions, I/O access, networking, and lifecycle management are decoupled from specific hardware and expressed as software artifacts. These are deployed, scaled, updated, and recovered through orchestration and automation tooling, similar to IT infrastructure practice.

Terminology that is often confused:

| Term | Meaning | Typical use |
| --- | --- | --- |
| Soft PLC | PLC runtime on a PC/IPC, usually tied to one machine | Machine control, motion |
| Emulated/simulated PLC | Software model of a PLC for testing (for example, a vendor simulator) | Virtual commissioning, FAT |
| Virtual PLC (vPLC) | Production runtime in a VM or container, hardware-independent | Plant-level or line-level control |
| Software-defined automation | Architecture: decoupled hardware, software-defined I/O and networks, orchestrated control | Whole-plant or enterprise strategy |
| Universal/Virtual Automation Controller | Vendor or consortium terms for hardware-agnostic control nodes | Marketing and standards language |

**Key Points**

- A vPLC is only as deterministic as the platform beneath it (hardware, firmware, hypervisor or kernel, virtual network).
- Software-defined automation is an architecture and operating model; a vPLC is one building block.
- Production vPLC deployments require real-time engineering, time synchronization, deterministic networking, redundancy design, and cybersecurity controls.
- Safety-rated functions (SIL/PL) generally remain on certified safety hardware; safety-certified virtual runtimes are emerging and certification scope is vendor- and version-dependent [Unverified].

### 2. Motivation and Drivers

- **Lifecycle mismatch:** Hardware PLCs often remain in service for 15 to 25 years, while IT platforms refresh every 3 to 5 years. Decoupling software from hardware lets the control application outlive the hardware.
- **Consolidation:** Many small controllers can be consolidated onto fewer servers (consolidation ratios depend on cycle times and load; there is no universal figure).
- **Operational agility:** Version-controlled projects, automated deployment, rollback, and repeatable environments (an "Industrial DevOps" approach).
- **Scalability and flexibility:** Re-deploy control logic to another node without rewiring I/O, provided I/O is network-accessible.
- **Data and analytics proximity:** Control, historian, analytics, and AI workloads can share an edge platform.
- **Resilience:** Automated failover and re-provisioning when the platform is designed for it.

Counterweights: determinism risk, a larger cyber-attack surface, more complex skill requirements (OT plus IT), vendor licensing models, and the cost of high-availability platforms.

### 3. Reference Architecture

The following figure shows the layered separation in a software-defined automation system compared with a classical hardware-bound design.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="100%" role="img">
<rect x="0" y="0" width="900" height="520" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Software-Defined Automation Layered Architecture (svg_diagram)</text>
<rect x="40" y="50" width="820" height="60" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="450" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Engineering and Lifecycle Layer</text>
<text x="450" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">IEC 61131-3 / IEC 61499 IDE, Git, CI/CD, artifact registry, digital twin, configuration management</text>
<rect x="40" y="125" width="820" height="60" rx="6" fill="#fff4e6" stroke="#e8590c" />
<text x="450" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Orchestration and Management Layer</text>
<text x="450" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Scheduler, health monitoring, failover policy, secrets, certificates, monitoring and logging</text>
<rect x="40" y="200" width="260" height="140" rx="6" fill="#ebfbee" stroke="#2f9e44" />
<text x="170" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">vPLC Workload A</text>
<text x="170" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Control runtime (container/VM)</text>
<text x="170" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Isolated CPU cores, RT priority</text>
<text x="170" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">OPC UA server, fieldbus master</text>
<rect x="320" y="200" width="260" height="140" rx="6" fill="#ebfbee" stroke="#2f9e44" />
<text x="450" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">vPLC Workload B</text>
<text x="450" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Control runtime (container/VM)</text>
<text x="450" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Standby / hot-redundant instance</text>
<text x="450" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">State synchronization link</text>
<rect x="600" y="200" width="260" height="140" rx="6" fill="#f3f0ff" stroke="#7048e8" />
<text x="730" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Non-Real-Time Workloads</text>
<text x="730" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">HMI/SCADA, historian, analytics</text>
<text x="730" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Edge AI, protocol gateways</text>
<text x="730" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Lower priority, separate cores</text>
<rect x="40" y="355" width="820" height="50" rx="6" fill="#fff9db" stroke="#f08c00" />
<text x="450" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Virtualization / Real-Time OS Layer</text>
<text x="450" y="396" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">PREEMPT_RT Linux, partitioning hypervisor, KVM/Xen, container runtime, IOMMU, SR-IOV</text>
<rect x="40" y="418" width="820" height="40" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="450" y="443" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Industrial compute hardware: IPC / edge server (TSN-capable NICs, PTP hardware clock)</text>
<rect x="40" y="471" width="820" height="38" rx="6" fill="#ffe3e3" stroke="#c92a2a" />
<text x="450" y="495" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Deterministic network (TSN / PROFINET / EtherCAT) to remote I/O, drives, sensors</text>
</svg>

**Layer responsibilities**

1. **Compute hardware:** Industrial PCs or servers. Features that matter: hardware timestamping NICs (IEEE 1588 PHC), virtualization extensions (VT-x/AMD-V), IOMMU (VT-d/AMD-Vi), SR-IOV-capable NICs, ECC memory, and BIOS/UEFI options for disabling power-saving states.
2. **Virtualization / RTOS layer:** Provides isolation and real-time scheduling guarantees. Options are covered in section 5.
3. **Workload layer:** vPLC runtimes and co-located non-real-time workloads, separated by CPU and memory partitioning.
4. **Orchestration layer:** Placement, health checking, restart or failover, configuration distribution, and secret and certificate management.
5. **Engineering layer:** Programming, testing, versioning, and deployment pipelines.

### 4. Deployment Models

| Model | Description | Determinism | Typical fit |
| --- | --- | --- | --- |
| Native soft PLC on RTOS | Runtime runs directly on a real-time OS (for example, PREEMPT_RT Linux or a vendor RTOS) | Highest among software options | Motion control, fast machine control |
| Hypervisor-partitioned | Real-time partition for the vPLC plus a general-purpose partition on the same hardware | High (hardware-assisted isolation) | Mixed workloads on one IPC |
| VM-based vPLC | Runtime inside a KVM/Xen/VMware-style VM with pinned vCPUs and pass-through NICs | Medium to high with tuning | Process control, line control |
| Container-based vPLC | Runtime in an OCI container on an RT-tuned host kernel | Medium to high with tuning | Edge, orchestrated fleets |
| Orchestrated cluster | Containers or VMs managed by a scheduler with failover | Depends on node tuning; failover time is not hard real-time | Plant-wide, process industries |
| Cloud-hosted control | Control logic executes in a remote data center | Latency generally unsuitable for fast loops; suited to supervisory or slow processes [Inference] | Slow batch, optimization layers |

**Key Points**

- The real-time-critical data path (I/O exchange, cyclic task) should avoid shared, non-deterministic components such as default virtual bridges.
- Orchestration governs placement and recovery, not the cyclic control path itself.

### 5. Real-Time Engineering

#### 5.1 Timing model

Let the control task period be $T_c$. The end-to-end loop latency from sensor event to actuator response is:

$$L = L_{in} + L_{net,up} + L_{exec} + L_{net,down} + L_{out}$$

where $L_{in}$ and $L_{out}$ are I/O module sampling and update delays, $L_{net,up}$ and $L_{net,down}$ are network transit delays, and $L_{exec}$ is the time from data arrival until the output is produced (which includes waiting for the next cycle if the task is cycle-synchronous).

The worst-case execution time must satisfy:

$$WCET + J_{max} \le T_c$$

where $J_{max}$ is the maximum scheduling jitter (the deviation between ideal and actual task start). Jitter is often the limiting factor rather than average execution time.

**Effect of delay on control stability.** A pure delay $T_d$ in a feedback loop with gain crossover frequency $\omega_c$ reduces phase margin by:

$$\Delta\phi = \omega_c T_d \quad \text{(radians)}$$

**Example:** A loop with a crossover frequency of 50 Hz ($\omega_c = 2\pi \cdot 50 \approx 314.2$ rad/s) and an added delay of 1 ms loses $314.2 \times 0.001 \approx 0.314$ rad, which is about $18°$ of phase margin. A loop designed with 45° margin would drop to roughly 27°, which may be acceptable or not depending on the application.

Sampled-data implementations also add roughly $T_c/2$ of effective delay from the zero-order hold, so a larger cycle time costs margin even without extra latency.

#### 5.2 Schedulability for multiple cyclic tasks

For $n$ periodic tasks scheduled with fixed priorities (rate-monotonic assignment) on one core, a sufficient utilization bound is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is the WCET and $T_i$ is the period of task $i$. For earliest-deadline-first scheduling the bound is $U \le 1$ (ideal conditions).

**Example:** Three tasks with $(C,T)$ = (0.2 ms, 1 ms), (0.3 ms, 2 ms), (1.0 ms, 10 ms):

$$U = 0.2 + 0.15 + 0.10 = 0.45 \le 3(2^{1/3}-1) \approx 0.78$$

The set is schedulable under the rate-monotonic bound. When consolidating several vPLCs on one core, include hypervisor and interrupt overhead in $C_i$ and keep a safety margin.

#### 5.3 Real-time techniques

| Technique | Purpose |
| --- | --- |
| PREEMPT_RT kernel | Makes most kernel code preemptible; bounded scheduling latency |
| CPU isolation (`isolcpus`, `nohz_full`, `rcu_nocbs`) | Keeps housekeeping work and ticks off the real-time cores |
| IRQ affinity | Steers device interrupts away from real-time cores (or pins NIC queue IRQs to specific cores) |
| `SCHED_FIFO` / `SCHED_DEADLINE` | Fixed-priority or deadline scheduling for control threads |
| `mlockall` and hugepages | Avoids page faults and reduces TLB misses |
| Disabling deep C-states, fixed CPU frequency | Removes wake-up latency from power management |
| Cache partitioning (Intel RDT/CAT, where available) | Limits cache interference ("noisy neighbor") |
| Device pass-through (VFIO) or SR-IOV | Gives the vPLC direct, low-latency NIC access |
| Hardware time stamping and PTP | Aligns clocks across controllers and I/O |
| BIOS/UEFI tuning | Disabling hyper-threading or SMT on RT cores, disabling SMI sources where possible |

**Example: kernel command line for an RT host (4-core CPU, cores 2 and 3 reserved for control)**

```bash
# /etc/default/grub (illustrative; parameters vary by CPU, kernel, and distribution)
GRUB_CMDLINE_LINUX="isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3 irqaffinity=0,1 \
  processor.max_cstate=1 intel_idle.max_cstate=0 intel_pstate=disable \
  default_hugepagesz=1G hugepagesz=1G hugepages=4 \
  intel_iommu=on iommu=pt tsc=reliable nosoftlockup"
```

**Example: validating latency with `cyclictest`**

```bash
# Run on the isolated cores for 24 hours, 200 µs interval, SCHED_FIFO priority 95
sudo cyclictest --mlockall --smp --priority=95 --interval=200 \
  --affinity=2,3 --histogram=400 --duration=24h --quiet
```

**Output** (illustrative values, not measured data)

```text
# Histogram summary per thread
T: 0 ( 2310) P:95 I:200 C:432000000 Min:  3 Act:  5 Avg:  5 Max:  38
T: 1 ( 2311) P:95 I:200 C:432000000 Min:  3 Act:  4 Avg:  5 Max:  41
```

A vPLC platform should be accepted against the **maximum** observed latency under worst-case load (stress tests with co-located workloads, network floods, and storage activity), not the average. Behavior varies by hardware, firmware, kernel version, and hypervisor.

### 6. Virtualization and Containerization Options

| Technology | Strengths | Considerations |
| --- | --- | --- |
| PREEMPT_RT Linux host with containers | Low overhead, simple, widely used for edge | Container runtime and orchestration add jitter sources that must be tuned |
| Linux with Xenomai/co-kernel approach | Very low latency via a dual-kernel design | Specialized real-time API and driver ecosystem [Unverified for specific products] |
| KVM with pinned vCPUs, VFIO NIC pass-through | Strong isolation, mature tooling | Needs careful NUMA, IRQ, and timer configuration |
| Type-1 partitioning hypervisors (Jailhouse, ACRN, Xen, vendor hypervisors) | Static partitioning and strong real-time isolation | Fewer dynamic features; more integration work |
| General-purpose hypervisors (VMware-style) | Operational maturity, live migration, HA features | Hard real-time determinism requires vendor-supported tuning; live migration can disturb timing |
| Fault-tolerant server platforms | Hardware-level redundancy with a standard OS | Cost; product capabilities are vendor-specific |

**Example: running a vPLC container with real-time settings (illustrative)**

```bash
docker run -d --name vplc-line1 \
  --cpuset-cpus="2,3" \
  --cap-add=SYS_NICE --cap-add=IPC_LOCK \
  --ulimit rtprio=95 --ulimit memlock=-1 \
  --network=none \                     # attach a dedicated NIC/VF below
  --device=/dev/ptp0 \
  registry.plant.local/automation/vplc-runtime:1.4.2

# Move a dedicated NIC virtual function into the container namespace
sudo ip link set dev enp3s0v0 netns "$(docker inspect -f '{{.State.Pid}}' vplc-line1)"
```

**Example: Kubernetes pod with guaranteed QoS and a secondary real-time network**

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: vplc-line1
  annotations:
    k8s.v1.cni.cncf.io/networks: tsn-fieldnet   # Multus secondary network
spec:
  nodeSelector:
    automation.example.com/rt-node: "true"
  containers:
  - name: runtime
    image: registry.plant.local/automation/vplc-runtime:1.4.2
    securityContext:
      capabilities:
        add: ["SYS_NICE", "IPC_LOCK"]
    resources:
      requests:
        cpu: "2"
        memory: "4Gi"
        hugepages-1Gi: "2Gi"
      limits:
        cpu: "2"            # integer CPUs + requests == limits => Guaranteed QoS
        memory: "4Gi"
        hugepages-1Gi: "2Gi"
```

For exclusive core assignment, the kubelet typically needs the static CPU Manager policy (and, on multi-socket systems, a NUMA-aware Topology Manager policy). Scheduler and kubelet behavior varies by Kubernetes version and runtime. Orchestrator restarts take seconds, which is not equivalent to bumpless real-time failover.

### 7. Deterministic Networking and I/O

#### 7.1 Why the network is central

In a hardware PLC, the backplane connects CPU and I/O deterministically. In a vPLC, I/O is typically **remote**, so the network becomes the backplane. The network must provide bounded latency, bounded jitter, and loss protection.

#### 7.2 Time-Sensitive Networking (TSN) refresher

TSN is a set of IEEE 802.1 and 802.3 standards that add deterministic behavior to standard Ethernet. Relevant building blocks:

| Standard | Function |
| --- | --- |
| IEEE 802.1AS | Time synchronization profile of PTP (generalized PTP, gPTP) |
| IEEE 802.1Qbv | Time-aware shaper: gate-controlled schedules per traffic class |
| IEEE 802.1Qbu / IEEE 802.3br | Frame preemption: express frames interrupt preemptable frames |
| IEEE 802.1CB | Frame replication and elimination for redundancy (FRER) |
| IEEE 802.1Qci | Per-stream filtering and policing |
| IEEE 802.1Qcc | Stream reservation and centralized configuration (CUC/CNC model) |
| IEC/IEEE 60802 | TSN profile for industrial automation [status: version-dependent] |

**Latency budget example.** For a 1 ms cycle with four hops of store-and-forward switching on 1 Gbit/s links, a 128-byte frame requires about $128 \times 8 / 10^9 \approx 1.02\,\mu s$ per hop for serialization (plus switch processing and any interference from a maximum-size frame, about $12.3\,\mu s$ at 1 Gbit/s without preemption). Scheduled traffic with 802.1Qbv guard bands is configured so that this interference is eliminated for the critical class.

**Example: Linux `taprio` (802.1Qbv emulation or offload) schedule**

```bash
# Illustrative: 3 traffic classes, 1 ms cycle, scheduled class gets a protected window
sudo tc qdisc replace dev enp3s0 parent root handle 100 taprio \
  num_tc 3 \
  map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 \
  queues 1@0 1@1 2@2 \
  base-time 1000000000 \
  sched-entry S 01 300000 \
  sched-entry S 02 200000 \
  sched-entry S 04 500000 \
  clockid CLOCK_TAI \
  flags 0x2        # full hardware offload where NIC and driver support it
```

Behavior depends on the NIC, driver, and kernel version.

**Example: Time synchronization with linuxptp**

```bash
# Synchronize the NIC's hardware clock to the grandmaster (gPTP profile)
sudo ptp4l -i enp3s0 -f /etc/linuxptp/gPTP.cfg -m

# Synchronize CLOCK_REALTIME/TAI to the NIC PHC
sudo phc2sys -s enp3s0 -c CLOCK_REALTIME -w -m
```

Target offsets are application-dependent; sub-microsecond synchronization is typically sought for TSN schedules, and achievable accuracy depends on hardware timestamping and the network design.

#### 7.3 Fieldbus and I/O access from a vPLC

| Protocol | vPLC consideration |
| --- | --- |
| PROFINET IO (RT/IRT) | RT class is feasible in software with a suitable NIC and stack; IRT relies on specialized hardware; PROFINET over TSN is the software-friendlier direction |
| EtherCAT | Master runs as a real-time software stack with a dedicated, driver-supported NIC (or an EtherCAT-capable master adapter); virtualization requires NIC pass-through |
| EtherNet/IP (CIP) | Implicit messaging over UDP; achievable with tuned networks, QoS, and multicast management |
| Modbus TCP | Not deterministic; suited to slow signals and legacy devices |
| OPC UA client/server | Supervisory and configuration data, typically not the hard real-time path |
| OPC UA PubSub (UDP/Ethernet, optionally over TSN) | Cyclic, publisher-subscriber data exchange; TSN-enabled variants target deterministic exchange |
| OPC UA FX (Field eXchange) | Specification series for controller-to-controller and controller-to-device interoperability; vendor and product support is evolving [Unverified] |
| MQTT / Sparkplug B | Telemetry to IT/edge layers; not for control loops |

**Key Points**

- The hard real-time I/O path should use a **dedicated NIC** (pass-through or SR-IOV virtual function) instead of a shared virtual bridge.
- Remote I/O modules and drives must tolerate controller migration, which requires connection re-establishment and consistent output-state handling (fail-safe or hold-last-value behavior).

### 8. Programming Models

#### 8.1 IEC 61131-3

IEC 61131-3 defines five PLC languages: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Sequential Function Chart (SFC), and Instruction List (IL, deprecated in the third edition). Its execution model is a cyclic task scan. A vPLC runtime normally preserves this model, so existing code is portable if vendor-specific libraries are not used.

**Example: Structured Text PI controller with clamping anti-windup and bumpless tracking (useful for hot standby state alignment)**

```pascal
FUNCTION_BLOCK FB_PI
VAR_INPUT
    SP       : REAL;
    PV       : REAL;
    Kp       : REAL := 1.0;
    Ti       : REAL := 10.0;     // integral time [s]
    Ts       : REAL := 0.010;    // task period [s], must match task configuration
    OutMin   : REAL := 0.0;
    OutMax   : REAL := 100.0;
    Track    : BOOL;             // TRUE on standby or manual: follow external output
    TrackVal : REAL;
END_VAR
VAR_OUTPUT
    Out      : REAL;
END_VAR
VAR
    I        : REAL;             // integral contribution
    Err      : REAL;
    Unsat    : REAL;
END_VAR

Err := SP - PV;

IF Track THEN
    I   := TrackVal - Kp * Err;  // align integrator so Out == TrackVal (bumpless)
    Out := TrackVal;
ELSE
    I     := I + (Kp * Ts / Ti) * Err;
    Unsat := Kp * Err + I;
    Out   := LIMIT(OutMin, Unsat, OutMax);
    I     := I - (Unsat - Out);  // clamp integrator when saturated
END_IF
```

The period `Ts` must equal the actual task period; in a virtualized environment, monitor the task's measured cycle time and jitter, and raise a diagnostic when overruns occur.

#### 8.2 IEC 61499

IEC 61499 is an event-driven function block architecture for distributed automation. Applications are composed of function blocks connected by event and data flows, and then **mapped to devices** at deployment time. This separation of application from topology is a natural fit for software-defined automation, because the same application model can be redeployed to different runtime nodes. Open implementations include Eclipse 4diac (with the FORTE runtime); commercial implementations exist (for example, Schneider Electric's EcoStruxure Automation Expert) [Unverified for current product naming and versions].

#### 8.3 Interchange and testing

- **PLCopen XML (IEC 61131-10)** supports exchanging projects between tools.
- **Unit testing and simulation:** Test function blocks with a test framework and simulated I/O in CI; run integration tests against a virtual plant model before production.
- **Virtual commissioning:** Connect the vPLC to a digital twin (process or machine simulation) to validate logic and interlocks before site installation.

### 9. Lifecycle and DevOps for Automation

**Example: CI/CD pipeline stages for control software**

```mermaid
flowchart LR
    A["Engineer commits project to Git"] --> B["CI: compile and static analysis"]
    B --> C["Unit tests with simulated I/O"]
    C --> D["Integration test against digital twin"]
    D --> E["Package signed artifact"]
    E --> F["Publish to artifact registry"]
    F --> G{"Approval gate"}
    G -->|"Approved"| H["Deploy to standby instance"]
    H --> I["Verify state, diagnostics, timing"]
    I --> J["Switchover to updated instance"]
    J --> K["Update former primary"]
    G -->|"Rejected"| L["Return to engineering"]
```

**Example: illustrative GitLab CI configuration**

```yaml
stages: [build, test, package, deploy]

build:
  stage: build
  script:
    - plc-cli compile --project line1.project --out build/       # placeholder CLI
    - plc-cli lint --project line1.project

test:
  stage: test
  script:
    - plc-cli test --suite tests/unit --io-sim sim/line1.yaml

package:
  stage: package
  script:
    - cosign sign-blob --key "$SIGNING_KEY" build/line1.app
  artifacts:
    paths: [build/]

deploy-standby:
  stage: deploy
  when: manual            # human approval gate for production changes
  script:
    - ./deploy.sh --target vplc-line1-standby --artifact build/line1.app
```

Tool names such as `plc-cli` are placeholders; real toolchains are vendor-specific.

Practices specific to production control:

- Treat every change as a controlled change with approval, traceability, and a rollback path.
- Use **online change** or download-and-switchover procedures supported by the runtime; do not assume that container image replacement is a safe control update.
- Record runtime version, library versions, and configuration as part of the artifact (an SBOM).

### 10. High Availability and Redundancy

**Availability** of a component is:

$$A = \frac{MTBF}{MTBF + MTTR}$$

For $n$ independent redundant instances where at least one must be operational:

$$A_{sys} = 1 - (1 - A)^n$$

**Example:** If one instance has $A = 0.999$ (about 8.76 hours of downtime per year), a hot-standby pair has theoretically $A_{sys} = 1 - 0.001^2 = 0.999999$ (about 32 seconds per year). Real systems fall short of this because failures are correlated (shared host, shared network, shared power, common software defect) and switchover is not instantaneous.

#### Redundancy patterns

| Pattern | Description | Notes |
| --- | --- | --- |
| Cold standby | Re-provision on failure | Recovery in seconds to minutes; not bumpless |
| Warm standby | Standby loaded but not synchronized | Process state may need re-initialization |
| Hot standby | Cyclic state synchronization; standby tracks the primary | Switchover within a few control cycles is possible with suitable runtimes |
| Multi-node fault-tolerant platform | Hardware lockstep or platform-level fault tolerance | Transparent to the application; vendor-specific |
| Network redundancy | PRP/HSR or TSN FRER (IEEE 802.1CB) | Zero-recovery-time path redundancy |

```mermaid
sequenceDiagram
    participant IO as Remote I/O
    participant P as vPLC Primary
    participant S as vPLC Standby
    participant O as Orchestrator

    P->>S: Cyclic state synchronization
    P-->>O: Heartbeat
    IO->>P: Cyclic input data
    P->>IO: Cyclic output data
    Note over P: Host or runtime failure
    O->>O: Heartbeat timeout detected
    O->>S: Promote to primary
    S->>IO: Establish connection and take over outputs
    IO->>S: Cyclic input data
    S->>IO: Cyclic output data
    O->>P: Recover or rebuild failed node
```

**Key Points**

- Live migration of a general-purpose VM generally introduces pauses that are not compatible with hard real-time control cycles; control-plane failover should be designed as an application-level hot standby instead [Inference, platform-dependent].
- Define the I/O behavior during switchover (hold last value, safe state, or bumpless transfer) per process hazard analysis.
- Test failover under load and at the plant's worst-case operating conditions.

### 11. Cybersecurity

Software-defined automation increases attack surface because the controller becomes software on a platform with general-purpose components. Align the design with **IEC 62443**, the series of standards for industrial automation and control system security. Its zone-and-conduit model groups assets into zones with equal security requirements, connected by controlled conduits.

| Threat | Control |
| --- | --- |
| Hypervisor or container escape | Hardened host OS, minimal images, non-root runtime where possible, dedicated virtualization hosts for control, patch management |
| Compromised IT workload sharing a host | CPU, memory, and NIC partitioning; separate hosts or hardware-enforced partitions for critical control |
| Malicious or tampered application image | Signed artifacts, verified at deploy time (supply chain controls), SBOM |
| Network pivoting | Segmentation per zone/conduit, firewalls, deny-by-default rules |
| Credential and key exposure | Central secret and certificate management, hardware-backed key storage (TPM/HSM) |
| Untrusted protocol access | OPC UA with Sign&Encrypt, certificate trust lists, role-based access |
| Denial of service on shared resources | Resource limits, traffic policing (802.1Qci), real-time scheduling isolation |
| Boot or firmware tampering | Secure boot, measured boot, firmware update governance |

**Example: OPC UA client connecting to a vPLC with signing and encryption**

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://vplc-line1.plant.local:4840"
SECURITY = ("Basic256Sha256,SignAndEncrypt,"
            "certs/client_cert.der,certs/client_key.pem,certs/server_cert.der")

async def main():
    client = Client(url=URL)
    await client.set_security_string(SECURITY)
    async with client:
        # Node identifiers are runtime-specific; this one is illustrative
        level = client.get_node("ns=4;s=|var|vPLC.Application.GVL.Tank1_Level")
        print("Tank1_Level =", await level.read_value())

asyncio.run(main())
```

**Output** (illustrative)

```text
Tank1_Level = 63.7
```

Regulatory requirements (for example, EU cybersecurity and product regulation) may apply to products and operators; confirm obligations for your jurisdiction and role.

### 12. Standards and Industry Initiatives

| Initiative / Standard | Relevance to vPLC and SDA |
| --- | --- |
| IEC 61131-3 | PLC programming languages and execution model |
| IEC 61499 | Event-driven, distributed function blocks and device mapping |
| IEC 62443 | Industrial cybersecurity; zones and conduits |
| IEC 61508 / ISO 13849 | Functional safety; safety functions remain subject to certified implementations |
| IEEE 802.1 TSN, IEC/IEEE 60802 | Deterministic Ethernet and industrial profile |
| OPC UA (including PubSub and FX) | Vendor-neutral information model, secure communication, controller interoperability |
| O-PAS (The Open Group Open Process Automation Standard) | Standards-based, interoperable, open process control architecture using OPC UA and concepts such as distributed control nodes |
| NAMUR Open Architecture (NOA) | Secure side-channel for monitoring and optimization without modifying the core automation [version-dependent] |
| ISA-95 / IEC 62264 | Enterprise-control integration model |
| PLCopen | Motion function blocks, XML exchange |

### 13. Migration Path (Illustrative Maturity Stages)

This staging is a descriptive framework, not a standardized model [Inference].

| Stage | Description | Key risk |
| --- | --- | --- |
| 0. Hardware PLC | Proprietary hardware, vendor tooling | Lifecycle lock-in |
| 1. Soft PLC on IPC | Runtime on an industrial PC | Single point of failure per machine |
| 2. Virtualized control | vPLC in hypervisor-based partitions | Determinism tuning, skills |
| 3. Orchestrated control | Containers, automated deployment, monitoring | Orchestration jitter, failover design |
| 4. Software-defined automation | Hardware-independent apps, IEC 61499 or equivalent modeling, standardized interoperability | Ecosystem maturity, vendor support |

**Practical migration steps**

1. Inventory control loops by cycle time, jitter tolerance, and criticality.
2. Start with loops that tolerate cycle times of 10 ms or more and have relaxed jitter tolerance; keep very fast motion and safety functions on dedicated hardware until proven.
3. Build a lab platform and run qualification tests (latency histograms, stress tests, failover tests).
4. Establish the network foundation (time synchronization, segmentation, TSN where required).
5. Introduce version control and CI/CD for the control code before orchestrating production.
6. Pilot on a non-critical line, then expand.

### 14. Hardware PLC versus vPLC Comparison

| Attribute | Hardware PLC | Virtual PLC |
| --- | --- | --- |
| Determinism | Designed in; vendor-characterized | Platform-dependent; must be validated |
| Lifecycle | Long, vendor-supported | Software can be redeployed; platform refresh cycles are shorter |
| Scalability | Add controllers | Add compute and instances |
| Availability | Vendor redundancy options | Designed via clustering, hot standby, redundant networks |
| I/O | Backplane or local fieldbus | Remote I/O over the network |
| Cybersecurity | Smaller attack surface | Larger surface; stronger controls required |
| Safety | Certified safety CPUs available | Certified virtual safety runtimes are limited [Unverified] |
| Cost model | Capital hardware | Software licensing plus platform and operations costs |
| Skills | Automation engineers | OT and IT combined skills |

### 15. Troubleshooting and Failure Modes

| Symptom | Likely causes | Mitigation |
| --- | --- | --- |
| Sporadic cycle overruns | SMIs, C-state exit latency, cache or memory-bandwidth contention, page faults, timer or RCU activity on RT cores | BIOS tuning, `isolcpus`/`nohz_full`, `mlockall`, cache allocation, reduce co-located load |
| Jitter increases under network load | Shared virtual switch, missing traffic shaping, interrupt storms | Dedicated NIC or VF, TSN schedules, IRQ pinning |
| I/O connection drops | Clock drift, packet loss, multicast storms, watchdog too tight | PTP health monitoring, QoS, tuned watchdog times |
| Failover with output glitches | Unsynchronized state, wrong I/O fail-safe behavior | State synchronization, tracking blocks, hold or safe-state settings |
| Time offset alarms | Grandmaster change, asymmetric path, missing hardware timestamping | Enable HW timestamping, monitor offset, redundant grandmaster |
| Licensing or dongle failures | USB dongle not passed through, host change | License servers or virtual licenses, plan for failover hosts |
| Orchestrator restarts runtime unexpectedly | Aggressive liveness probes, resource eviction | Guaranteed QoS, tolerant probes, node taints for RT workloads |
| Performance regression after update | Kernel, driver, or microcode change | Re-run latency qualification after every platform change |

### 16. Design Checklist

- Define worst-case latency and jitter requirements per control loop.
- Select the platform and validate with long-duration stress tests (hours to days under worst-case load).
- Dedicate cores, memory, and NICs to real-time workloads.
- Establish time synchronization with hardware timestamping and monitoring.
- Design I/O behavior for controller loss and switchover.
- Implement redundancy at compute, network, and power levels, and test failure scenarios.
- Apply IEC 62443 zones and conduits, signed artifacts, and secure boot.
- Version-control the entire control stack (application, runtime version, platform configuration).
- Keep functional safety on certified implementations unless a certified virtual alternative is formally approved for the application.
- Plan for operations: monitoring, patching windows, backups, and documented recovery procedures.

**Conclusion**

Virtual PLCs and software-defined automation decouple control logic from proprietary hardware, enabling consolidation, faster change, and longer application lifecycles. The tradeoff is that determinism, availability, and security become properties of an engineered platform instead of a purchased controller. Success depends on real-time tuning and verification, deterministic networking (time synchronization, TSN, dedicated I/O paths), application-level redundancy, disciplined DevOps practice, and a security architecture based on IEC 62443. Platform behavior varies with hardware, firmware, kernel or hypervisor version, and runtime, so every deployment requires its own qualification.

**Related Topics**

- IEC 61499 function block design and device mapping
- Time-Sensitive Networking configuration models (CUC/CNC) and IEC/IEEE 60802
- OPC UA PubSub and OPC UA FX controller-to-controller communication
- PTP/gPTP grandmaster design and time-sync monitoring
- Real-time Linux tuning (PREEMPT_RT, cache allocation, IRQ management)
- Container orchestration for edge and OT (Kubernetes, Multus, CPU/Topology Manager)
- Hot-standby and PRP/HSR/FRER redundancy design
- Virtual commissioning and digital twins
- Open Process Automation (O-PAS) and NAMUR Open Architecture
- IEC 62443 zone-and-conduit design for virtualized control
- Functional safety in virtualized environments (IEC 61508, hypervisor-based mixed-criticality)
- Industrial DevOps: testing, SBOM, signed deployments