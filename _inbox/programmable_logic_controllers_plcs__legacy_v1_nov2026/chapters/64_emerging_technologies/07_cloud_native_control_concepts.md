## Cloud Native Control Concepts


### Introduction and Scope

Cloud-native control applies the engineering patterns of modern cloud computing to industrial control. These patterns include containers, declarative configuration, orchestration, automated delivery, and observability. Control logic that once ran only on a dedicated PLC (Programmable Logic Controller) CPU can also run as a software workload on standard industrial computing hardware. This is often called a virtual PLC (vPLC), software-defined PLC, or software-defined automation. Fieldbus I/O stays physical and is reached over a deterministic network.

The topic spans six areas:

- **Compute:** real-time Linux, hypervisors, and container runtimes on industrial PCs or edge servers.
- **Orchestration:** Kubernetes and lightweight variants used to place and supervise control workloads.
- **Deterministic networking:** Time-Sensitive Networking (TSN), precision time synchronization, and OPC UA FX.
- **Control software models:** IEC 61131-3 runtimes in containers and IEC 61499 distributed function blocks.
- **Lifecycle:** GitOps, signed artifacts, virtual commissioning, and observability.
- **Governance:** cybersecurity, functional safety boundaries, and high availability.

> Behavioral note: product names, kernel features, Kubernetes behavior, and vendor support matrices change between releases. Statements about specific products or versions describe typical behavior and may vary. Verify against vendor documentation and test on the exact hardware, kernel, and runtime versions you deploy.

### Terminology

| Term | Meaning in this context |
| --- | --- |
| **Cloud native** | The CNCF (Cloud Native Computing Foundation) describes it as scalable applications built with containers, service meshes, microservices, immutable infrastructure, and declarative APIs, and managed through automation. |
| **Cloud-connected** | A conventional PLC that sends data to a cloud service. The control logic itself is unchanged. |
| **Cloud-based control** | Control logic executing in a remote data center. This is rarely suitable for fast closed loops because of latency and jitter. |
| **Edge-native control** | Cloud-native tooling running on-premises, close to the machine or process. This is the dominant practical model. |
| **Virtual PLC (vPLC)** | A PLC runtime packaged as a container or virtual machine and executed on general-purpose hardware. |
| **Software-defined automation** | The broader idea of decoupling control applications from dedicated controller hardware. |
| **Control plane vs. data plane** | The orchestration layer (scheduling, configuration) vs. the real-time path (cyclic I/O and control execution). |
| **Declarative configuration** | The desired state is described in files (for example YAML), and a controller reconciles reality to match. |
| **Immutable infrastructure** | Workloads are replaced with new versioned images instead of being modified in place. |
| **Bumpless transfer** | A switchover between redundant controllers that causes no step change in outputs. |

### Motivation and Trade-offs

**Drivers**

- **Hardware decoupling:** control applications can move between compute nodes without rewriting, which reduces obsolescence risk.
- **Consolidation:** multiple controllers' workloads share fewer, better-utilized industrial PCs.
- **Faster, repeatable delivery:** versioned images and automated pipelines replace manual, per-controller downloads.
- **Scale management:** hundreds of sites can be managed through declarative fleet configuration.
- **IT/OT convergence:** the same observability, security, and update tooling used by IT is reused in operations technology (OT).
- **Virtual commissioning:** the same image that runs in production runs against simulated I/O in test.

**Costs and risks**

- New skill requirements (Linux, containers, networking, orchestration) for controls teams.
- Real-time determinism must be engineered explicitly, because it is not the default.
- Larger attack surface (general-purpose OS, container runtime, orchestration API).
- Vendor licensing, certification, and support matrices may not cover every container or hypervisor combination.
- Safety functions generally cannot move into this stack without certified components.

### Traditional vs. Cloud-Native Control

| Aspect | Traditional PLC | Cloud-native control |
| --- | --- | --- |
| Runtime location | Proprietary controller CPU | Container or VM on edge hardware |
| Determinism | Provided by firmware and RTOS | Engineered with RT kernel, CPU isolation, and TSN |
| I/O | Backplane or integrated fieldbus | Remote I/O over EtherCAT, PROFINET, or OPC UA FX |
| Deployment | Engineering tool download | Pipeline delivering signed images |
| Redundancy | Vendor-specific redundant pairs | Application-level hot standby and orchestrated failover |
| Updates | Firmware and project download in a stop window | Rolling or standby-first update with controlled switchover |
| Monitoring | Diagnostic buffer, vendor tools | Metrics, logs, and traces through standard stacks |
| Scalability | Add controllers | Add nodes and schedule workloads |
| Security model | Perimeter and network segmentation | Segmentation plus workload identity, RBAC, and image provenance |
| Typical cycle times | Sub-millisecond to tens of ms | Depends on engineering effort. Sub-millisecond is achievable on tuned systems but not guaranteed [Inference] |

### Workload Placement by Timing Criticality

The first design decision is which workload belongs where. Hard real-time work stays on isolated, tuned resources. Everything else benefits from the elasticity of the wider cluster.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 350" width="820" height="350" role="img">

<title>Workload Placement by Timing Criticality (svg_diagram)</title>

<rect width="820" height="350" fill="`#ffffff`" />

<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111111`">Workload Placement by Timing Criticality (svg_diagram)</text>

<text x="250" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Workload class</text>

<text x="645" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Execution domain</text>

<rect x="30" y="62" width="440" height="72" rx="8" fill="`#fdecea`" stroke="`#c62828`" stroke-width="2" />

<text x="46" y="88" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#8e0000`">Hard real-time (cycle roughly 0.25 to 10 ms)</text>

<text x="46" y="112" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">PLC cyclic tasks, motion control, fieldbus master</text>

<rect x="500" y="62" width="290" height="72" rx="8" fill="`#fdecea`" stroke="`#c62828`" stroke-width="2" />

<text x="515" y="90" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Isolated CPU cores, PREEMPT_RT kernel,</text>

<text x="515" y="110" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">or a dedicated hypervisor partition</text>

<line x1="470" y1="98" x2="500" y2="98" stroke="`#555555`" stroke-width="2" />

<rect x="30" y="148" width="440" height="72" rx="8" fill="`#fff8e1`" stroke="`#f9a825`" stroke-width="2" />

<text x="46" y="174" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#8d6e00`">Soft real-time (roughly 10 ms to 1 s)</text>

<text x="46" y="198" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">OPC UA server, HMI back end, alarming, gateways</text>

<rect x="500" y="148" width="290" height="72" rx="8" fill="`#fff8e1`" stroke="`#f9a825`" stroke-width="2" />

<text x="515" y="176" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Shared cores on the same edge node,</text>

<text x="515" y="196" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Guaranteed or Burstable pods</text>

<line x1="470" y1="184" x2="500" y2="184" stroke="`#555555`" stroke-width="2" />

<rect x="30" y="234" width="440" height="72" rx="8" fill="`#e8f4ea`" stroke="`#2e7d32`" stroke-width="2" />

<text x="46" y="260" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#1b5e20`">Non-real-time (seconds and longer)</text>

<text x="46" y="284" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Historian, analytics, MES link, ML training, fleet management</text>

<rect x="500" y="234" width="290" height="72" rx="8" fill="`#e8f4ea`" stroke="`#2e7d32`" stroke-width="2" />

<text x="515" y="262" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Edge cluster, private cloud,</text>

<text x="515" y="282" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">or public cloud</text>

<line x1="470" y1="270" x2="500" y2="270" stroke="`#555555`" stroke-width="2" />

<text x="410" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#555555`">Timing figures are typical guides. Actual limits depend on the process and must be validated.</text>

</svg>

### Reference Architecture

The guiding principle is that **the data plane must not depend on the control plane**. If the orchestrator, registry, or cloud link fails, running control workloads must keep executing and keep driving I/O.

```mermaid
flowchart TB
    subgraph FIELD["Field Level"]
        IO["Remote I/O and Drives"]
        SAFE["Safety PLC and Safety I/O"]
    end
    subgraph NET["Deterministic Network"]
        TSN["TSN switches - gPTP, scheduled traffic"]
    end
    subgraph EDGE["Edge Cluster - on premises"]
        subgraph RT["Real-time node pool - isolated cores"]
            VPLC1["vPLC primary"]
            VPLC2["vPLC hot standby"]
            MOT["Soft motion or fieldbus master"]
        end
        subgraph GP["General node pool"]
            OPC["OPC UA server and gateways"]
            HMI["HMI and alarm services"]
            HIST["Historian and message broker"]
            OBS["Metrics, logs, traces"]
        end
        K8S["Orchestrator control plane - Kubernetes or K3s"]
    end
    subgraph SITE["Plant and Enterprise"]
        GIT["Git repository and CI pipeline"]
        REG["Signed image registry"]
        CLOUD["Cloud analytics and fleet management"]
    end
    IO --- TSN
    TSN --- MOT
    TSN --- VPLC1
    TSN --- VPLC2
    SAFE -. "safety network, independent" .- IO
    VPLC1 <--> VPLC2
    VPLC1 --> OPC
    OPC --> HMI
    OPC --> HIST
    HIST --> CLOUD
    GIT --> REG
    REG --> K8S
    K8S -. "schedules, never in the cyclic path" .-> RT
    K8S --> GP
    OBS --> CLOUD
```

### Core Concepts

#### Containers, Virtual Machines, and Partitioning

| Option | Isolation | Real-time potential | Notes |
| --- | --- | --- | --- |
| Bare-metal RTOS or Linux | None needed | Highest | Traditional soft PLC model with no orchestration benefits |
| Container on PREEMPT_RT Linux | Process and namespace isolation sharing one kernel | High with tuning | Lightest weight. A shared kernel means a kernel fault affects all workloads. |
| VM with pinned vCPUs (for example KVM) | Hardware-assisted | Medium to high with tuning | Stronger isolation. Virtualization adds scheduling layers and some jitter. |
| Static partitioning hypervisor (for example Jailhouse, ACRN, Xen configurations) | Strong, static resource partitions | High | Often used to host an RT partition beside a general-purpose OS [Inference: product suitability varies] |

The Linux PREEMPT_RT patch set was merged into the mainline kernel in version 6.12, which makes a fully preemptible kernel available without out-of-tree patches in current distributions. Vendor-supported RT kernels may still differ.

#### Container Orchestration

Kubernetes expresses desired state declaratively and reconciles it continuously. The objects most relevant to control workloads are:

| Object | Role in control deployments |
| --- | --- |
| **Pod** | Smallest scheduling unit. One vPLC runtime usually maps to one pod. |
| **StatefulSet** | Stable identity and storage, suited to a runtime with retentive data. |
| **DaemonSet** | One instance per node, used for node-level agents such as time sync or metrics exporters. |
| **ConfigMap / Secret** | Runtime parameters and credentials kept outside the image. |
| **PersistentVolumeClaim** | Storage for retentive variables and logs. |
| **Namespace** | Boundary for access control and network policy, for example one per production line. |
| **NodeSelector, affinity, taints and tolerations** | Pin real-time workloads to the dedicated RT node pool. |
| **PriorityClass** | Prevents less important pods from preempting control pods under resource pressure. |
| **NetworkPolicy** | Restricts which workloads may communicate. |
| **Custom Resource Definition and Operator** | Extend the API with domain objects such as a control application, with automation for upgrade and failover logic. |

Lightweight distributions (for example K3s, MicroK8s) and edge-oriented projects (for example KubeEdge) reduce footprint for small industrial PCs. Capabilities vary by distribution and version.

**Important limitation:** default Kubernetes failure handling is designed for stateless web services. With default settings, detection of a failed node and rescheduling of its pods typically takes tens of seconds to minutes (node-monitor grace period, then pod eviction toleration defaults). That behavior is version and configuration dependent. It is far too slow for control continuity. Control-grade redundancy must therefore be implemented at the application level (a hot standby runtime), with the orchestrator handling the slower tasks of restoring the redundancy pair.

#### Real-Time Host Tuning

A container shares the host kernel, so real-time behavior is determined by host configuration:

- **PREEMPT_RT kernel** for bounded kernel preemption latency.
- **CPU isolation** (`isolcpus`, `nohz_full`, `rcu_nocbs`) to keep scheduler ticks, RCU callbacks, and unrelated tasks off dedicated cores.
- **IRQ affinity** to steer device interrupts to housekeeping cores.
- **Kubernetes CPU Manager (static policy)** to give Guaranteed-QoS pods with integer CPU requests exclusive cores, combined with the **Topology Manager** to align CPUs and devices on one NUMA node.
- **Memory locking** (`mlockall`, `CAP_IPC_LOCK`) and optionally hugepages to avoid page-fault latency.
- **Power management:** limit deep C-states and frequency scaling on RT cores, because wake-up latency adds jitter.
- **Disable or pin** non-essential services, SMT siblings, and firmware features such as system management interrupts (SMIs) where the platform allows [Inference: effectiveness depends on firmware].

#### Deterministic Networking and Time

- **IEEE 802.1AS (gPTP)** provides a common time base.
- **IEEE 802.1Qbv** provides time-aware traffic scheduling so cyclic frames get reserved windows.
- **IEEE 802.1Qbu with IEEE 802.3br** provides frame preemption for lower worst-case latency.
- **IEEE 802.1CB** provides seamless redundancy through frame replication and elimination.
- **IEEE 802.1Qci** provides per-stream filtering and policing.
- **IEC/IEEE 60802** defines a TSN profile for industrial automation.
- **OPC UA FX (Field eXchange)** builds on OPC UA PubSub and TSN to standardize controller-to-controller and controller-to-device communication across vendors. Product availability and maturity vary.
- **PTP in practice:** run PTP daemons (for example linuxptp with hardware timestamping NICs) on the host. Containers then consume the disciplined system clock.
- **Container network attachment:** the default overlay or bridge networks add latency and jitter. Real-time paths typically use a secondary interface through Multus CNI with macvlan, a host-device assignment, or SR-IOV virtual functions. Fieldbus masters that require raw Ethernet frame access (such as EtherCAT or PROFINET) generally need the NIC or a VF assigned directly to the pod, plus `CAP_NET_RAW`.

#### Control Software Models

| Model | Description | Cloud-native fit |
| --- | --- | --- |
| **IEC 61131-3 runtime in a container** | The familiar LD, FBD, ST, and SFC languages executed by a vendor runtime image | Lowest migration effort. Reuses existing programs and skills. |
| **IEC 61499 function blocks** | Event-driven, distributable function blocks with explicit application-to-device mapping. Eclipse 4diac and its FORTE runtime are open-source examples. | Natural fit for distributing logic across nodes |
| **Open Process Automation (O-PAS)** | A standard from The Open Group's Open Process Automation Forum for interoperable, vendor-neutral process control with OPC UA based connectivity. Scope and component names evolve by version. | Architectural reference for distributed control nodes |
| **Microservices for supervisory functions** | Alarm management, recipe handling, batch coordination, and data contextualization as independent services | Best match for the non-real-time and soft real-time tiers |
| **Modular plants (for example Module Type Package)** | Self-describing process modules integrated by an orchestration layer | Complements container-based module controllers |

#### Messaging and Data Integration

| Mechanism | Typical use | Notes |
| --- | --- | --- |
| OPC UA client/server | Browsing, configuration, and moderate-rate data access | Strong information modeling |
| OPC UA PubSub | Publisher/subscriber data distribution, optionally over TSN | Underpins OPC UA FX |
| MQTT with Sparkplug | Lightweight edge-to-enterprise publishing with a defined payload and state model | Broker becomes a critical service |
| DDS | Data-centric publish/subscribe with QoS policies | Common in robotics and some control stacks |
| Streaming platforms (for example Kafka) | High-volume event streams into analytics | Not in the cyclic control path |

A unified namespace pattern, where one broker hierarchy exposes plant state, is common at the soft real-time and non-real-time tiers.

#### Declarative Delivery and GitOps

- **Everything as code:** PLC project sources or exported artifacts, container manifests, network policies, and node configuration live in Git.
- **Pull-based reconciliation:** a GitOps agent (for example Argo CD or Flux) applies the repository state to the cluster and detects drift.
- **Immutable, versioned artifacts:** images are pinned by version or digest, never by a floating tag such as `latest`.
- **Supply chain controls:** image signing (for example Sigstore cosign), software bills of materials (SPDX or CycloneDX), vulnerability scanning (for example Trivy or Grype), and admission policies that reject unsigned images.
- **Process-aware change windows:** automatic synchronization is usually inappropriate for control workloads. Use manual sync gates and allowed maintenance windows.

#### High Availability

A hot-standby pair runs two runtime instances. The primary executes control and drives outputs. The standby tracks state and takes over on failure. The essential elements are:

- A heartbeat over a dedicated redundant link.
- State synchronization (variables, timers, sequence states) at a defined rate.
- A deterministic election and fencing rule to prevent both instances driving outputs (split brain).
- Bumpless transfer.

The failover time budget is:

$$T_{failover} = T_{detect} + T_{elect} + T_{start} + T_{sync}$$

and it must satisfy:

$$T_{failover} + T_{margin} \le T_{tolerable}$$

where $T_{detect}$ is failure detection time, $T_{elect}$ is arbitration time, $T_{start}$ is time to start a cold instance (zero for a hot standby), $T_{sync}$ is state resynchronization time, $T_{margin}$ is engineering margin, and $T_{tolerable}$ is the maximum interruption the process or the I/O watchdog accepts.

#### Observability

Control-relevant signals are cycle execution time, cycle jitter, overrun counts, task priority inversions, CPU and memory pressure on RT cores, PTP offset, network packet loss on the fieldbus interface, and redundancy state. Common building blocks are Prometheus for metrics, Grafana for dashboards, OpenTelemetry for traces and metrics collection, and a log aggregator such as Loki. The monitoring stack must observe the control workload without perturbing it. Collect on housekeeping cores and avoid heavy in-cycle instrumentation.

#### Security

Apply IEC 62443 concepts (zones and conduits, least privilege, defense in depth) to the new layers:

| Layer | Controls |
| --- | --- |
| Host | Minimal hardened OS, secure boot where supported, disk encryption for secrets, timely patching with a tested rollback |
| Container | Minimal base images, read-only root filesystem, dropped capabilities with only required ones added (for example `SYS_NICE`, `IPC_LOCK`, `NET_RAW`), seccomp and AppArmor or SELinux profiles, no privileged containers unless justified |
| Orchestrator | RBAC with least privilege, restricted API server exposure, audit logging, encrypted secrets, admission control |
| Network | NetworkPolicy default deny, VLAN or TSN stream segmentation, separate management and fieldbus networks, firewalls at IT/OT boundaries |
| Identity | Workload identity (for example SPIFFE/SPIRE) and mutual TLS for non-real-time services. Do not insert a service mesh proxy into microsecond-scale paths. |
| Supply chain | Signed images, provenance, scanned dependencies, controlled registries |

#### Functional Safety Boundary

Safety functions (emergency stop, safe torque off, light curtains, safety interlocks) belong on certified safety controllers and safety-rated I/O. They follow standards such as IEC 61508, IEC 61511 (process industry), and ISO 13849 or IEC 62061 (machinery). A standard-container vPLC is not a certified safety platform. Keep the safety network and logic independent, so loss of the container platform drives the process to a safe state without needing it.

### Quantitative Design: Latency and Schedulability

#### Control Loop Latency Budget

$$T_{loop} = t_{in} + t_{up} + t_{exec} + t_{down} + t_{out} + J_{max} \le T_{deadline}$$

where $t_{in}$ and $t_{out}$ are the I/O update contributions, $t_{up}$ and $t_{down}$ are network transit times, $t_{exec}$ is the worst-case execution time of the control task, $J_{max}$ is the worst-case scheduling jitter, and $T_{deadline}$ is the loop deadline.

**Example:** a 4 ms loop with $t_{in}=0.5$ ms, $t_{up}=0.1$ ms, $t_{exec}=0.8$ ms, $t_{down}=0.1$ ms, $t_{out}=0.5$ ms, and $J_{max}=0.3$ ms gives:

$$T_{loop} = 0.5 + 0.1 + 0.8 + 0.1 + 0.5 + 0.3 = 2.3\ \text{ms}$$

The margin is $4 - 2.3 = 1.7$ ms, which is $42.5\%$ of the deadline.

#### CPU Utilization on an Isolated Core

For fixed-priority rate-monotonic scheduling of $n$ periodic tasks, a sufficient (not necessary) schedulability condition is:

$$U = \sum_{i=1}^{n}\frac{C_i}{T_i} \le n\left(2^{1/n}-1\right)$$

where $C_i$ is the worst-case execution time and $T_i$ the period of task $i$.

**Example:** three tasks with $(C,T) = (0.15, 1)$ ms, $(0.6, 4)$ ms, and $(2.0, 20)$ ms give:

$$U = 0.15 + 0.15 + 0.10 = 0.40$$

The bound for $n=3$ is $3(2^{1/3}-1)\approx 0.78$, so $0.40 \le 0.78$ and the set is schedulable under this test. Real systems must also account for interrupts, cache and memory-bandwidth contention, and runtime overhead.

#### Failover Budget Comparison

**Hot standby example:** heartbeat period $T_h = 10$ ms and a threshold of $k=3$ missed beats give $T_{detect} = kT_h = 30$ ms. With $T_{elect}=10$ ms, $T_{start}=0$ (already running), and $T_{sync}=0$ (state mirrored continuously):

$$T_{failover} = 30 + 10 + 0 + 0 = 40\ \text{ms}$$

Against a fieldbus watchdog of 100 ms, the margin is 60 ms. A cold restart orchestrated by default Kubernetes failure handling would take far longer, so it cannot meet such a requirement.

#### Deployment Location Suitability

| Location | Typical latency to machine | Suitable workloads |
| --- | --- | --- |
| Same-machine edge node | Microseconds to sub-millisecond on a tuned LAN | Hard real-time control, motion |
| Line or plant edge cluster | Sub-millisecond to a few milliseconds | Soft real-time control coordination, supervision |
| Private data center | Single to tens of milliseconds [Inference: depends on topology] | Supervisory, batch, historians |
| Public cloud | Commonly tens of milliseconds or more, with variable jitter [Inference] | Analytics, optimization, fleet management, digital twins. Not closed-loop control of fast processes. |

### Worked Example 1: Real-Time Node Configuration

**Example:** tune a four-core to eight-core industrial PC so cores 2 to 5 run real-time control workloads and cores 0 to 1 handle the OS, interrupts, and Kubernetes system components.

Kernel command line (for example in `/etc/default/grub`):

```text
GRUB_CMDLINE_LINUX="isolcpus=managed_irq,domain,2-5 nohz_full=2-5 rcu_nocbs=2-5 irqaffinity=0-1 processor.max_cstate=1"
```

Kubelet configuration:

```yaml
apiVersion: kubelet.config.k8s.io/v1beta1
kind: KubeletConfiguration
cpuManagerPolicy: static
cpuManagerPolicyOptions:
  full-pcpus-only: "true"
cpuManagerReconcilePeriod: 5s
topologyManagerPolicy: single-numa-node
reservedSystemCPUs: "0-1"
```

Node labeling and tainting so only control workloads land on the RT pool:

```bash
kubectl label node rt-node-01 node-role.example/control-rt=true
kubectl taint node rt-node-01 dedicated=control-rt:NoSchedule
```

Measure the result on an isolated core with `cyclictest` (from the rt-tests package):

```bash
sudo cyclictest -m -p95 -a3 -t1 -i1000 -D1h -q
```

**Output** (illustrative, hardware dependent):

```text
T: 0 ( 2417) P:95 I:1000 C:3600000 Min:      3 Act:      6 Avg:      5 Max:     38
```

Values are wake-up latencies in microseconds. The maximum over a long run, under realistic load (stress, network traffic, storage I/O), is what matters for design, not the average. Run the test for hours or days under worst-case load before trusting a margin.

> Behavioral notes: parameter names, valid option sets, and defaults differ across kernel and Kubernetes versions. Changing kernel parameters requires a bootloader update and reboot. Kubelet CPU manager policy changes require draining the node and removing the old CPU manager state file. Firmware settings (SMIs, power states) can dominate latency [Inference].

### Worked Example 2: Deploying a vPLC With Kubernetes Manifests

**Example:** deploy a vPLC runtime with Guaranteed QoS, exclusive CPUs, a secondary network for control traffic, and restricted access. The image name is a placeholder. Your vendor's runtime image, licensing, and required capabilities will differ.

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: control
---
apiVersion: scheduling.k8s.io/v1
kind: PriorityClass
metadata:
  name: control-critical
value: 1000000
globalDefault: false
description: "Real-time control workloads"
---
apiVersion: k8s.cni.cncf.io/v1
kind: NetworkAttachmentDefinition
metadata:
  name: control-net
  namespace: control
spec:
  config: |
    {
      "cniVersion": "0.3.1",
      "type": "macvlan",
      "master": "enp3s0",
      "mode": "bridge",
      "capabilities": { "ips": true },
      "ipam": { "type": "static" }
    }
---
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: vplc-line1
  namespace: control
spec:
  serviceName: vplc-line1
  replicas: 1
  selector:
    matchLabels:
      app: vplc-line1
  template:
    metadata:
      labels:
        app: vplc-line1
      annotations:
        k8s.v1.cni.cncf.io/networks: '[{"name":"control-net","ips":["192.168.10.11/24"]}]'
    spec:
      priorityClassName: control-critical
      nodeSelector:
        node-role.example/control-rt: "true"
      tolerations:
        - key: dedicated
          operator: Equal
          value: control-rt
          effect: NoSchedule
      terminationGracePeriodSeconds: 30
      containers:
        - name: runtime
          image: registry.example.local/control/vplc-runtime:1.4.2
          resources:
            requests:
              cpu: "2"
              memory: 2Gi
            limits:
              cpu: "2"
              memory: 2Gi
          securityContext:
            allowPrivilegeEscalation: false
            readOnlyRootFilesystem: true
            capabilities:
              drop: ["ALL"]
              add: ["SYS_NICE", "IPC_LOCK", "NET_RAW"]
          ports:
            - containerPort: 4840
              name: opcua
          startupProbe:
            httpGet: { path: /healthz, port: 8080 }
            failureThreshold: 30
            periodSeconds: 2
          livenessProbe:
            httpGet: { path: /healthz, port: 8080 }
            periodSeconds: 5
            failureThreshold: 3
          volumeMounts:
            - name: retain
              mountPath: /var/lib/vplc/retain
            - name: tmp
              mountPath: /tmp
      volumes:
        - name: tmp
          emptyDir: {}
  volumeClaimTemplates:
    - metadata:
        name: retain
      spec:
        accessModes: ["ReadWriteOnce"]
        resources:
          requests:
            storage: 1Gi
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: vplc-line1-ingress
  namespace: control
spec:
  podSelector:
    matchLabels:
      app: vplc-line1
  policyTypes: ["Ingress"]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels:
              name: supervisory
      ports:
        - protocol: TCP
          port: 4840
```

**Key design points**

- `requests` equal `limits` with an integer CPU count yields Guaranteed QoS, which lets the static CPU manager assign exclusive cores.
- Real-time scheduling needs `CAP_SYS_NICE`, and memory locking needs `CAP_IPC_LOCK`. Dropping all other capabilities limits exposure.
- Whether a non-root user can effectively use added capabilities depends on the container runtime and image design. Capabilities added to a non-root process may not be effective without ambient capability support, so evaluate this per runtime [Inference].
- Retentive data lives on a PersistentVolumeClaim, so it survives pod replacement.
- Macvlan is suitable for OPC UA, Modbus, and other non-isochronous traffic. Isochronous fieldbus masters (EtherCAT, PROFINET IRT) generally need a host-device or SR-IOV assignment and are not shown here.
- Control-grade failover is not provided by this manifest. A second instance (hot standby) with the application-level redundancy mechanism of your runtime is required.
- Cgroup RT runtime limits (for example `cpu.rt_runtime_us` under cgroup v1 with RT group scheduling) can prevent `SCHED_FIFO` inside containers. Behavior depends on kernel configuration and cgroup version.

### Worked Example 3: Measuring Cycle Jitter in C

**Example:** a minimal periodic task using an absolute-time sleep, `SCHED_FIFO`, and locked memory. It reports lateness against the intended wake time, which is the quantity that determines cycle jitter for a cyclic control task.

```c
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <time.h>
#include <sched.h>
#include <sys/mman.h>

#define NSEC_PER_SEC 1000000000LL

static inline void ts_add_ns(struct timespec *t, int64_t ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) {
        t->tv_nsec -= NSEC_PER_SEC;
        t->tv_sec++;
    }
}

static inline int64_t ts_diff_ns(const struct timespec *a,
                                 const struct timespec *b) {
    return (int64_t)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC
           + (a->tv_nsec - b->tv_nsec);
}

int main(int argc, char **argv) {
    int64_t period_ns    = (argc > 1) ? atoll(argv[1]) : 1000000;  /* 1 ms  */
    long    cycles       = (argc > 2) ? atol(argv[2])  : 60000;
    int64_t threshold_ns = (argc > 3) ? atoll(argv[3]) : 100000;   /* 100 us */

    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0)
        perror("sched_setscheduler (need CAP_SYS_NICE or root)");
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0)
        perror("mlockall (need CAP_IPC_LOCK or root)");

    struct timespec next, now;
    clock_gettime(CLOCK_MONOTONIC, &next);

    int64_t min = INT64_MAX, max = INT64_MIN, sum = 0;
    long misses = 0;

    for (long i = 0; i < cycles; i++) {
        ts_add_ns(&next, period_ns);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        clock_gettime(CLOCK_MONOTONIC, &now);

        int64_t late = ts_diff_ns(&now, &next);   /* lateness in ns */
        if (late < min) min = late;
        if (late > max) max = late;
        sum += late;
        if (late > threshold_ns) misses++;

        /* ... cyclic control work would execute here ... */
    }

    printf("period_ns=%lld cycles=%ld threshold_ns=%lld\n",
           (long long)period_ns, cycles, (long long)threshold_ns);
    printf("latency min/avg/max (us): %.1f / %.1f / %.1f\n",
           min / 1000.0, (double)sum / cycles / 1000.0, max / 1000.0);
    printf("deadline misses (> threshold): %ld\n", misses);
    return 0;
}
```

Compile and run pinned to an isolated core:

```bash
gcc -O2 -o jitter jitter.c
sudo taskset -c 3 ./jitter 1000000 60000 100000
```

**Output** (illustrative, hardware dependent):

```text
period_ns=1000000 cycles=60000 threshold_ns=100000
latency min/avg/max (us): 4.1 / 7.8 / 41.6
deadline misses (> threshold): 0
```

Run the same program inside the container on the target node, and compare it with the bare-host result to quantify the container's contribution. A passing short run is not proof. Validate over long durations under maximum system load.

### Worked Example 4: GitOps With Controlled Change Windows

**Example:** an Argo CD project that permits synchronization of control workloads only in a defined maintenance window and only manually.

```yaml
apiVersion: argoproj.io/v1alpha1
kind: AppProject
metadata:
  name: plant-control
  namespace: argocd
spec:
  description: Control workloads for Plant A
  sourceRepos:
    - https://git.example.local/plant/line1-control.git
  destinations:
    - server: https://kubernetes.default.svc
      namespace: control
  syncWindows:
    - kind: allow
      schedule: "0 22 * * 6"
      duration: 4h
      applications: ["*"]
      manualSync: true
---
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: line1-control
  namespace: argocd
spec:
  project: plant-control
  source:
    repoURL: https://git.example.local/plant/line1-control.git
    targetRevision: release/2026.11
    path: overlays/line1
  destination:
    server: https://kubernetes.default.svc
    namespace: control
  # No syncPolicy.automated block: synchronization is manual
```

The pipeline that feeds this repository follows the supply-chain gates required for control software:

```mermaid
flowchart LR
    A["Commit PLC sources and manifests"] --> B["Build runtime image"]
    B --> C["Scan image and generate SBOM"]
    C --> D["Sign image"]
    D --> E["Virtual commissioning - simulated I/O"]
    E --> F["Unit and regression tests"]
    F --> G["Hardware-in-the-loop test"]
    G --> H["Human approval and change record"]
    H --> I["Release branch updated"]
    I --> J["Manual sync inside maintenance window"]
    J --> K["Update standby, verify, switch over, update former primary"]
    E -->|fail| A
    F -->|fail| A
    G -->|fail| A
```

### Zero-Downtime Update Pattern for Control

Web-style canary and blue-green rollouts assume independent, interchangeable replicas. Control applications own outputs and process state, so use a state-aware sequence:

1. Confirm the process state allows an update (for example, a sequence at a safe hold point).
2. Update the standby runtime and verify that it starts, synchronizes, and reports healthy.
3. Execute a bumpless switchover so the updated instance becomes primary.
4. Observe the updated primary under production load for an agreed period.
5. Update the former primary, which becomes the new standby.
6. Keep the previous image and project version available for rollback, and rehearse the rollback.

Version compatibility between the two runtime versions (state format, retentive variable layout) must be confirmed with the vendor before a mixed-version pair is allowed [Inference: support differs by product].

### Worked Example 5: Alerting on Control Health

**Example:** Prometheus alert rules for cycle overruns and jitter. Metric names are illustrative. The real names depend on the runtime's exporter.

```yaml
groups:
  - name: vplc-health
    rules:
      - alert: VplcCycleOverrun
        expr: increase(vplc_cycle_overrun_total[1m]) > 0
        labels:
          severity: critical
        annotations:
          summary: "Cycle overrun on {{ $labels.pod }}"

      - alert: VplcJitterHigh
        expr: |
          histogram_quantile(0.99,
            sum(rate(vplc_cycle_jitter_seconds_bucket[5m])) by (le, pod)
          ) > 0.0002
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "p99 jitter above 200 us on {{ $labels.pod }}"

      - alert: VplcRedundancyDegraded
        expr: vplc_redundancy_state != 1
        for: 30s
        labels:
          severity: critical
        annotations:
          summary: "Redundant pair not healthy for {{ $labels.pod }}"
```

Alerting complements, and does not replace, the controller's own watchdogs and diagnostics. An alert path through the network must never be the only mechanism that drives the process to a safe state.

### Migration Strategy

A staged path limits risk:

1. **Assess:** classify each controller's tasks by timing and safety criticality, and by dependency on proprietary hardware features.
2. **Containerize non-critical services first:** gateways, historians, HMI back ends, alarm services, and protocol converters.
3. **Establish the platform:** an edge cluster, time synchronization, TSN network design, observability, and a secure supply chain.
4. **Pilot soft real-time control:** a non-critical line with a hot-standby pair and a physical PLC as a fallback.
5. **Validate over time:** long-duration jitter, load, failover, and update rehearsals before production.
6. **Expand deliberately:** add lines and tiers only after operations teams own the new skills and runbooks.

```mermaid
flowchart TD
    A["Candidate control function"] --> B{"Safety function?"}
    B -->|Yes| C["Keep on certified safety controller"]
    B -->|No| D{"Hard real-time under 1 ms?"}
    D -->|Yes| E["Dedicated tuned node or conventional PLC until validated"]
    D -->|No| F{"Process tolerates failover interruption?"}
    F -->|No| G["Hot standby with application-level redundancy"]
    F -->|Yes| H["Single instance with fast restart and monitoring"]
    E --> I["Pilot with fallback and long-duration validation"]
    G --> I
    H --> I
    I --> J["Operate under change control and observability"]
```

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Occasional large latency spikes | Firmware SMIs, deep C-states, or shared-core interference | Disable or tune power states, isolate cores, check platform firmware settings |
| `SCHED_FIFO` request denied in container | Missing `CAP_SYS_NICE` or cgroup RT runtime limit | Add the capability and check the cgroup version and RT group scheduling configuration |
| Pod not given exclusive CPUs | QoS is not Guaranteed, non-integer CPU request, or static policy not active | Match requests and limits, use integer CPUs, and verify the kubelet policy and state file |
| Fieldbus master cannot send raw frames | Overlay or macvlan interface lacks raw access or isochronous behavior | Assign a NIC or SR-IOV VF directly and grant `CAP_NET_RAW` |
| Both redundant instances drive outputs | No fencing or arbitration on loss of the heartbeat link | Use redundant heartbeat paths and a deterministic arbitration rule |
| Control pauses when orchestrator is down | Control path depends on API server, DNS, or a remote license server | Remove dependencies from the data plane and verify by failure testing |
| Slow recovery after node failure | Relying on default Kubernetes eviction timing | Use application-level hot standby |
| Retentive data lost after replacement | State stored in the container filesystem | Use a PersistentVolume and tested backup and restore |
| Update changes behavior | Floating image tags or unpinned dependencies | Pin by digest, test the exact artifact, keep a rollback image |
| Time offset between nodes | PTP misconfiguration or non-hardware timestamping | Verify PTP offset metrics and switch support for gPTP |
| Vendor support refused | Runtime run outside the supported OS, kernel, or container matrix | Confirm the support matrix before deployment |
| Licensing fails after rescheduling | License bound to hardware identity | Use vendor mechanisms for virtual or floating licenses and plan for failover nodes |

### Best Practices

- Design so the real-time data plane keeps running without the orchestrator, the registry, and any cloud link.
- Keep safety functions on certified safety hardware and a separate network.
- Specify and measure worst-case latency and jitter under maximum load on the target hardware before committing a design.
- Pin images by version or digest, sign them, and scan them, and keep the full artifact chain reproducible.
- Prefer manual or window-gated synchronization for control workloads and rehearse rollback.
- Implement control redundancy at the application level and test failover and split-brain behavior deliberately.
- Separate networks and namespaces for management, fieldbus, supervisory, and enterprise traffic.
- Reserve dedicated nodes and cores for real-time workloads and keep monitoring agents on housekeeping cores.
- Use virtual commissioning to run the identical image against simulated I/O in continuous integration.
- Confirm vendor support, licensing, and certification for the exact combination of runtime, OS, kernel, and hardware.
- Retain a documented fallback to conventional controller hardware for the pilot period.
- Train operations and maintenance staff on the new troubleshooting tools and runbooks before go-live.

**Key Points**

- Cloud-native control reuses containers, declarative configuration, orchestration, and automated delivery for industrial control, with real-time behavior engineered explicitly.
- The practical model is edge-native: control runs on-premises, and the public cloud serves non-real-time analytics and fleet functions.
- Real-time determinism depends on PREEMPT_RT, CPU isolation, interrupt steering, exclusive CPU assignment, and TSN with precise time synchronization.
- Default Kubernetes failure handling is too slow for control continuity, so redundancy must be application-level.
- The control plane must never be in the cyclic path, and the control workload must survive loss of the orchestrator.
- Safety functions remain on certified safety platforms.
- GitOps, signed artifacts, and virtual commissioning provide repeatable, auditable change management, but updates to control workloads need process-state-aware sequencing.
- Security follows IEC 62443 principles and extends to the host, container runtime, orchestrator, and supply chain.

**Conclusion**

Cloud-native control moves automation from fixed, hardware-bound controllers toward portable, centrally managed software. The benefits of consolidation, repeatable delivery, and fleet-scale operations are real, but they are earned through disciplined engineering of determinism, redundancy, security, and change management. Teams that keep the real-time data plane independent of the orchestration layer, validate worst-case timing on their own hardware, and retain certified safety functions on separate platforms can adopt these patterns incrementally without compromising process reliability.

**Related Topics**

- Real-time Linux tuning and latency measurement (PREEMPT_RT, cyclictest, kernel tracing)
- Time-Sensitive Networking configuration and IEC/IEEE 60802 profiles
- OPC UA FX, OPC UA PubSub, and information modeling
- IEC 61499 and Eclipse 4diac application design
- Open Process Automation Standard (O-PAS) architecture
- Kubernetes for edge: K3s, KubeEdge, and device plugins
- Multus CNI, SR-IOV, and container networking for fieldbus access
- Hot-standby redundancy design and bumpless transfer
- GitOps, software supply chain security, and SBOM management
- Virtual commissioning and digital twins
- IEC 62443 security zones and conduits for container platforms
- Functional safety lifecycle (IEC 61508, IEC 61511, ISO 13849)
- Unified Namespace and Sparkplug-based data architecture
- Observability for industrial systems (Prometheus, OpenTelemetry)