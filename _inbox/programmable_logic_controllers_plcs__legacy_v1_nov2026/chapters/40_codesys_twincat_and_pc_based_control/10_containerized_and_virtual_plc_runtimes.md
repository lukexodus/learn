## Containerized and Virtual PLC Runtimes


### Overview

A **virtual PLC (vPLC)** is a programmable logic controller whose runtime executes as software on general-purpose compute (an industrial PC, an edge server, a data center host, or a cloud platform) instead of on a dedicated controller device. A **containerized PLC runtime** is a vPLC packaged as an OCI container image (the open container image format used by Docker, Podman and Kubernetes). It runs as an isolated process group on a shared Linux kernel. A **VM-based vPLC** runs the PLC runtime inside a guest operating system on a hypervisor.

Related terms are often confused:

| Term | Meaning | Typical use |
| --- | --- | --- |
| **Soft PLC** | A PLC runtime installed directly on a PC operating system | Machine control on an industrial PC |
| **Virtual PLC / vPLC** | A soft PLC decoupled from specific hardware and run as a virtualized or containerized instance | Centralized, scalable control |
| **Containerized PLC** | A vPLC packaged and deployed as an OCI container | Orchestrated, IT-style deployment |
| **PLC simulator / emulator** | Software that imitates a controller for testing (not intended for production control) | Offline testing, commissioning rehearsal, training |
| **Virtual commissioning** | Testing control code against a simulated plant model | Reducing on-site commissioning time |

**Key Points**

- A simulator is not a production runtime. Production vPLC runtimes are designed and licensed for real-time control of physical processes.
- The I/O is almost always **remote**: the vPLC reaches field devices over industrial Ethernet (for example PROFINET, EtherCAT, EtherNet/IP or OPC UA) rather than through a local backplane.
- The determinism of a vPLC is a property of the entire stack (hardware, firmware settings, host kernel, container or VM configuration, network), not of the runtime alone.

### Motivation and Trade-offs

| Benefit | Explanation |
| --- | --- |
| Hardware independence | The control application runs on any supported x86-64 or ARM host instead of being tied to a specific controller model |
| Consolidation | Many control instances share one host, reducing cabinet space, wiring and power supplies |
| Scalability | Instances are created or removed in software, and resources are scaled by adding host capacity |
| IT tooling | Image registries, CI/CD pipelines, orchestration, centralized logging and monitoring |
| Fast updates and recovery | Replacing a container image or restoring a snapshot can take seconds to minutes |
| Fault containment | Splitting an application into several isolated instances limits the impact of a failure or attack |

| Cost / Risk | Explanation |
| --- | --- |
| Determinism engineering | Jitter bounds must be designed, configured and measured |
| Shared-resource interference | CPU caches, memory bandwidth and interrupts are shared between workloads |
| Host as single point of failure | A host failure takes down all instances unless redundancy is designed |
| Skills gap | Requires Linux, networking and container knowledge on top of automation knowledge |
| Cybersecurity scope | The host, container engine and orchestrator become part of the control system's attack surface |
| Lifecycle governance | Host OS, kernel, engine and runtime versions must be managed together |
| Licensing | Runtime licensing models for virtual instances (including network or container-bound licenses) must be planned |

### Virtualization Foundations for Control

#### Containers

A **container** is a set of processes isolated by Linux kernel features:

- **Namespaces** isolate what a process can see (PID, network, mount, IPC, UTS, user).
- **cgroups** (control groups) limit and account for resources (CPU, memory, I/O).
- **Capabilities, seccomp and LSMs** (such as AppArmor or SELinux) restrict privileges.

A container **shares the host kernel**. There is no guest kernel and no hypervisor scheduling layer, so the real-time behavior of a containerized PLC is governed by the host kernel (for example one with the PREEMPT_RT patch set, which makes the Linux kernel largely preemptible for bounded latency) and by how the container's threads are scheduled and pinned.

Common container engines and runtimes include Docker, Podman and containerd. Orchestrators include Kubernetes and OpenShift.

#### Hypervisors and Virtual Machines

A **hypervisor** (KVM, Hyper-V, Xen, or vendor-integrated hypervisors) runs guest operating systems. For control workloads, relevant techniques are:

- **vCPU pinning**: dedicate host cores to specific virtual CPUs.
- **Device passthrough** (VT-d/IOMMU): give a VM exclusive access to a physical NIC or other device.
- **SR-IOV**: split a NIC into virtual functions that bypass the hypervisor's software switch.
- **Partitioning hypervisors** (for example Jailhouse- or ACRN-style): statically assign cores and devices with minimal runtime scheduling overhead. [Inference] These are used for the strictest isolation needs, and availability depends on the platform.

#### Containers versus VMs for Control

| Aspect | Container | Virtual machine |
| --- | --- | --- |
| Kernel | Shared with host | Separate guest kernel |
| Startup time | Typically seconds | Typically tens of seconds |
| Footprint | Small | Larger (guest OS) |
| Isolation strength | Process-level (kernel shared) | Stronger (hardware virtualization boundary) |
| Real-time path | Host kernel scheduler | Hypervisor plus guest scheduler |
| Mixed OS support | Linux containers only (on a Linux host) | Windows and Linux guests |
| Typical control use | Many lightweight vPLC instances | Isolation of a Windows HMI next to a real-time runtime, or legacy runtime hosting |

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 460" width="780" height="460" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Containerized vPLC Reference Architecture (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Containerized vPLC Reference Architecture (svg_diagram)</text>
<rect x="20" y="36" width="500" height="410" rx="8" fill="#f8fafc" stroke="#334155" />
<text x="270" y="54" text-anchor="middle" font-size="12" font-weight="bold" fill="#0f172a">Edge Host / Industrial Server (x86-64 or ARM64)</text>
<rect x="40" y="66" width="140" height="70" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="110" y="96" text-anchor="middle" font-size="12" fill="#111">vPLC A</text>
<text x="110" y="114" text-anchor="middle" font-size="11" fill="#111">container, cores 2-3</text>
<rect x="190" y="66" width="140" height="70" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="260" y="96" text-anchor="middle" font-size="12" fill="#111">vPLC B</text>
<text x="260" y="114" text-anchor="middle" font-size="11" fill="#111">container, cores 4-5</text>
<rect x="340" y="66" width="160" height="70" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="420" y="96" text-anchor="middle" font-size="12" fill="#111">Virtual Safety PLC</text>
<text x="420" y="114" text-anchor="middle" font-size="11" fill="#111">container, core 6</text>
<rect x="40" y="150" width="460" height="44" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="270" y="170" text-anchor="middle" font-size="12" fill="#111">Non-real-time containers</text>
<text x="270" y="186" text-anchor="middle" font-size="11" fill="#111">HMI, edge gateway, analytics, logging (cores 0-1)</text>
<rect x="40" y="208" width="460" height="44" rx="6" fill="#d1fae5" stroke="#047857" />
<text x="270" y="228" text-anchor="middle" font-size="12" fill="#111">Container engine (Docker / Podman / containerd)</text>
<text x="270" y="244" text-anchor="middle" font-size="11" fill="#111">or hypervisor (KVM / vendor hypervisor)</text>
<rect x="40" y="266" width="460" height="54" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="270" y="288" text-anchor="middle" font-size="12" fill="#111">Linux host kernel (PREEMPT_RT)</text>
<text x="270" y="306" text-anchor="middle" font-size="11" fill="#111">isolated cores, IRQ affinity, cgroups, PTP clock sync</text>
<rect x="40" y="334" width="460" height="40" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="270" y="351" text-anchor="middle" font-size="12" fill="#111">Network path to fieldbus</text>
<text x="270" y="366" text-anchor="middle" font-size="11" fill="#111">macvlan / ipvlan / SR-IOV / NIC passthrough</text>
<rect x="40" y="388" width="460" height="42" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="270" y="414" text-anchor="middle" font-size="12" fill="#111">Hardware: multi-core CPU, RAM, dedicated NICs</text>
<rect x="570" y="44" width="190" height="62" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="665" y="68" text-anchor="middle" font-size="12" fill="#111">Engineering and</text>
<text x="665" y="86" text-anchor="middle" font-size="12" fill="#111">Orchestration</text>
<text x="665" y="100" text-anchor="middle" font-size="10" fill="#111">Kubernetes, vendor server</text>
<rect x="570" y="150" width="190" height="60" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="665" y="176" text-anchor="middle" font-size="12" fill="#111">Industrial Ethernet</text>
<text x="665" y="194" text-anchor="middle" font-size="11" fill="#111">VLAN / TSN switch</text>
<rect x="570" y="250" width="190" height="50" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="665" y="280" text-anchor="middle" font-size="12" fill="#111">Remote I/O stations</text>
<rect x="570" y="320" width="190" height="50" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="665" y="350" text-anchor="middle" font-size="12" fill="#111">Drives and field devices</text>
<line x1="500" y1="354" x2="545" y2="354" stroke="#334155" stroke-width="2" />
<line x1="545" y1="354" x2="545" y2="180" stroke="#334155" stroke-width="2" />
<line x1="545" y1="180" x2="570" y2="180" stroke="#334155" stroke-width="2" />
<line x1="665" y1="210" x2="665" y2="250" stroke="#334155" stroke-width="2" />
<line x1="665" y1="300" x2="665" y2="320" stroke="#334155" stroke-width="2" />
<line x1="570" y1="75" x2="520" y2="75" stroke="#0369a1" stroke-width="2" stroke-dasharray="6 4" />
</svg>

**Key Points**

- Real-time instances get dedicated, isolated CPU cores. Non-real-time containers use the remaining cores.
- Fieldbus traffic uses dedicated network interfaces or isolated virtual interfaces.
- Management traffic (orchestration, engineering) uses a separate path from control traffic.

### Vendor and Platform Implementations

The products below are examples of how the major ecosystems realize virtual or containerized control. Capabilities, versions and licensing change, so confirm details in the vendor's current documentation before design decisions.

#### CODESYS Virtual Control SL

**CODESYS Virtual Control SL** is an IEC 61131-3 compatible CODESYS soft PLC runtime designed for container technology. It is distinct from **CODESYS Control for Linux SL**, which is the conventional soft PLC installed directly on a Linux device.

| Aspect | Documented characteristics |
| --- | --- |
| Host platforms | Debian Linux, Red Hat Enterprise Linux and Yocto Linux; x86-64, ARM and ARM64 CPUs |
| Prerequisite | A container engine (Docker or Podman) |
| Instantiation | Installed and instantiated from the CODESYS Development System, via Linux commands or scripts, or via orchestration tools such as Kubernetes or OpenShift, or via the CODESYS Automation Server |
| Tooling | An SL Deploy Tool; recent releases (2026) added export of a Docker Compose file from the deploy tool |
| Fieldbus on x86 | Recent releases added XDP (eXpress Data Path) support for EtherCAT and PROFINET on x86 devices |
| Redundancy | Release notes mention redundancy improvements |
| Safety | **CODESYS Virtual Safe Control SL** is positioned as a virtual safety controller for IEC 61508 SIL 3 |
| Real-time hints | A vendor demo setup used Podman with Intel Time Coordinated Computing (TCC) and Cache Allocation Technology (CAT) to limit interference from a co-located AI workload |

The vendor demo figures depend on that specific hardware and workload. They are not guarantees for other systems.

#### Siemens SIMATIC S7-1500V

The **SIMATIC S7-1500V**, introduced in 2023, is an entirely virtual PLC based on the S7-1500 function set. It is provided and deployed as a **Siemens Industrial Edge** application: it is downloaded as an Industrial Edge app, managed centrally and run with the Industrial Edge Runtime. It is configured with the TIA Portal, so existing S7-1500 engineering workflows apply. Siemens positions it as part of its Industrial Operations X initiative and does not bundle it with a specific industrial PC. Advanced multi-axis motion tasks are recommended for classic hardware controllers according to analyst commentary, so check the current function limits.

#### Beckhoff TwinCAT/BSD and Hypervisor

**TwinCAT/BSD** combines the TwinCAT runtime with FreeBSD. It is not Linux based, but it addresses the same goals:

- **Jails**: FreeBSD's built-in container technology.
- **TwinCAT/BSD Hypervisor**: runs virtual machines alongside TwinCAT real-time applications. A Windows HMI can run in a VM, so a Windows restart does not interrupt machine control.
- **Docker containers**: delivered through a Linux VM that acts as Docker host, with host-only networks between the real-time side and the container host.
- **Device passthrough**: GPU, USB or network interfaces can be assigned to a VM.
- **ZFS snapshots**: back up and restore VM states.

This pattern keeps the real-time runtime on the host and puts non-real-time workloads (HMI, analytics) in virtual machines. It is the inverse of putting the PLC itself in a container.

#### Other Platforms

| Platform | Notes |
| --- | --- |
| **PLCnext Control** | Linux based controllers with OCI container support on supported devices in newer firmware releases. Containers are intended for non-real-time companion workloads next to the real-time runtime |
| **ctrlX CORE** (Bosch Rexroth) | App-based Linux platform. A virtual variant for running on PCs or VMs exists. [Unverified] Confirm current availability and scope in vendor documentation |
| **OpenPLC** | Open-source runtime that is commonly containerized for education and prototyping. Real-time guarantees depend on the host |
| **Eclipse 4diac FORTE** | Open-source IEC 61499 runtime that can be built for Linux and containerized |
| **Vendor emulators** (for example PLCSIM-type products, Logix emulation products) | Intended for testing and training, not as production control runtimes |

### Real-Time Engineering of the Host

#### Host Tuning Checklist

| Area | Technique | Purpose |
| --- | --- | --- |
| Kernel | PREEMPT_RT kernel | Bounded scheduling latency |
| CPU isolation | `isolcpus`, `nohz_full`, `rcu_nocbs` boot parameters | Keep housekeeping work and ticks off real-time cores |
| IRQ affinity | `irqaffinity=` and per-IRQ affinity | Keep device interrupts off real-time cores |
| Power management | Fixed performance governor, limit deep C-states | Avoid wake-up latency and frequency transitions |
| SMT | Disable or avoid sharing sibling threads | Reduce cache and pipeline contention |
| Cache | Cache partitioning (for example Intel CAT, as part of TCC) where supported | Limit last-level cache interference |
| Memory | Memory locking, pre-allocated memory, huge pages where appropriate | Avoid page faults and swapping |
| Time | PTP (IEEE 1588) with `ptp4l`/`phc2sys`, or NTP via chrony | Consistent timestamps and synchronized distributed control |
| Network | Dedicated NICs, VLANs, TSN where required, XDP or kernel-bypass paths where the runtime supports them | Predictable fieldbus latency |
| Housekeeping | Keep logging, monitoring and container engine daemons on non-real-time cores | Protect cyclic tasks |

Boot parameter example (illustrative; adapt to CPU topology and kernel version):

```text
isolcpus=2-6 nohz_full=2-6 rcu_nocbs=2-6 irqaffinity=0-1 processor.max_cstate=1
```

#### Container Settings for Real-Time Instances

```bash
# Dedicated network attached to a physical NIC used for fieldbus traffic
docker network create -d macvlan \
  --subnet=192.168.10.0/24 --gateway=192.168.10.1 \
  -o parent=eno2 plc_macvlan

# Run a vPLC instance pinned to isolated cores
docker run -d --name vplc-a \
  --restart unless-stopped \
  --cpuset-cpus="2,3" \
  --cap-add=SYS_NICE --cap-add=IPC_LOCK \
  --ulimit rtprio=99 --ulimit memlock=-1 \
  --network plc_macvlan --ip 192.168.10.21 \
  -v vplc-a-data:/var/opt/plc \
  registry.example.com/vplc/runtime:1.0
```

Meaning of the key options:

- `--cpuset-cpus` pins the container's threads to the listed cores.
- `SYS_NICE` allows the runtime to set real-time scheduling policies and priorities.
- `IPC_LOCK` and `memlock` allow locking memory.
- `rtprio=99` raises the permitted real-time priority limit.
- A named volume stores retain data and configuration outside the container's writable layer.

[Inference] Some real-time scheduling configurations of containers depend on kernel options (for example real-time group scheduling) and the cgroup version in use. Follow the runtime vendor's documented container settings, because requirements differ between products.

#### Docker Compose Example

```yaml
services:
  vplc-a:
    image: registry.example.com/vplc/runtime:1.0
    cpuset: "2,3"
    cap_add:
      - SYS_NICE
      - IPC_LOCK
    ulimits:
      rtprio: 99
      memlock:
        soft: -1
        hard: -1
    networks:
      plc_net:
        ipv4_address: 192.168.10.21
    volumes:
      - vplc-a-data:/var/opt/plc
    restart: unless-stopped

networks:
  plc_net:
    driver: macvlan
    driver_opts:
      parent: eno2
    ipam:
      config:
        - subnet: 192.168.10.0/24
          gateway: 192.168.10.1

volumes:
  vplc-a-data:
```

The image name is a placeholder. Use the image and configuration provided by the runtime vendor (some vendors generate the Compose file from their deploy tool).

#### Kubernetes Example

Kubernetes can place and restart vPLC pods, but it does not itself provide real-time guarantees. Dedicated CPUs require the kubelet **CPU Manager** with the `static` policy, and the pod must be in the **Guaranteed** QoS class (integer CPU requests equal to limits).

```yaml
# Kubelet configuration fragment on the control node (illustrative)
cpuManagerPolicy: static
topologyManagerPolicy: single-numa-node
reservedSystemCPUs: "0,1"
```

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: vplc-a
  annotations:
    k8s.v1.cni.cncf.io/networks: plc-macvlan   # secondary network via a CNI such as Multus
spec:
  nodeSelector:
    node-role/control: "true"
  containers:
    - name: runtime
      image: registry.example.com/vplc/runtime:1.0
      resources:
        requests: { cpu: "2", memory: "1Gi" }
        limits:   { cpu: "2", memory: "1Gi" }
      securityContext:
        capabilities:
          add: ["SYS_NICE", "IPC_LOCK"]
      volumeMounts:
        - name: plc-data
          mountPath: /var/opt/plc
  volumes:
    - name: plc-data
      persistentVolumeClaim:
        claimName: vplc-a-data
```

**Key Points**

- Kubernetes orchestration (scheduling, rollout, restart) operates on a timescale of seconds. Control loop timing is handled entirely inside the pod by the runtime and host kernel.
- Use node labels and taints so that only control workloads land on real-time tuned nodes.
- Secondary network interfaces (macvlan, SR-IOV via Multus) carry fieldbus traffic. The default pod network is unsuitable for deterministic traffic.

### Timing and Capacity Analysis

#### End-to-End Reaction Time

For a vPLC with remote I/O, the worst-case reaction time from an input change to the resulting output change is the sum of the delays along the path:

$$R_{max} = T_{in} + T_{net,up} + T_{task} + C_{max} + T_{net,down} + T_{out}$$

Where:

- $T_{in}$ is the remote I/O input sampling period.
- $T_{net,up}$ and $T_{net,down}$ are the worst-case network transit and queuing delays.
- $T_{task}$ is the vPLC task interval (a change can arrive just after a cycle starts).
- $C_{max}$ is the worst-case execution time including scheduling jitter.
- $T_{out}$ is the remote I/O output update period.

**Example**

| Term | Value |
| --- | --- |
| $T_{in}$ | 2 ms |
| $T_{net,up}$ | 0.2 ms |
| $T_{task}$ | 5 ms |
| $C_{max}$ | 1 ms |
| $T_{net,down}$ | 0.2 ms |
| $T_{out}$ | 2 ms |

$$R_{max} = 2 + 0.2 + 5 + 1 + 0.2 + 2 = 10.4\ \text{ms}$$

If the process requires a reaction within 8 ms, this design fails regardless of container quality. Shorten the task interval or the I/O update periods.

#### Jitter

Task jitter over a measurement window is:

$$J = t_{max} - t_{min}$$

where $t_{max}$ and $t_{min}$ are the largest and smallest observed intervals (or activation latencies). Measure over long windows under worst-case load, including the neighbors on the same host.

#### Instance Density

For $m$ isolated cores, a target maximum per-core utilization $U_{max}$, and an instance that uses a fraction $u$ of one core, the number of instances is bounded by:

$$N = \left\lfloor \frac{m \cdot U_{max}}{u} \right\rfloor$$

**Example:** with $m=6$, $U_{max}=0.6$ and $u=0.15$:

$$N = \left\lfloor \frac{6 \times 0.6}{0.15} \right\rfloor = 24$$

This is an upper estimate for CPU only. Memory bandwidth, cache contention, interrupt load and network capacity often reduce the usable density, so validate by testing at the target instance count.

#### Verifying the Host

```bash
cat /proc/cmdline
cat /sys/devices/system/cpu/isolated
uname -a
# Latency test pinned to an isolated core (run on host or in a privileged test container)
sudo cyclictest -a2 -t1 -p95 -i1000 -m -l 600000 -q
```

**Output** (illustrative only, not a benchmark)

```text
BOOT_IMAGE=/vmlinuz ... isolcpus=2-6 nohz_full=2-6 rcu_nocbs=2-6 irqaffinity=0-1
2-6
Linux edge01 6.x.y-rt PREEMPT_RT ...
T: 0 ( 2201) P:95 I:1000 C: 600000 Min:      5 Act:      8 Avg:      9 Max:     41
```

Values are in microseconds. Run the test while all other containers are busy to expose interference.

### Networking Patterns

| Pattern | Description | Trade-off |
| --- | --- | --- |
| Host network | Container uses the host network stack directly | Lowest overhead, weakest isolation |
| macvlan / ipvlan | Container gets its own L2/L3 identity on a physical NIC | Good isolation, host cannot reach the container via the same parent NIC by default |
| SR-IOV virtual function | Container or VM gets a hardware virtual function of the NIC | Low latency, needs NIC and driver support |
| NIC passthrough to VM | VM owns the physical NIC | Strong isolation, NIC unavailable to the host |
| Bridge/overlay | Software-switched virtual networks | Convenient for IT traffic, usually unsuitable for cyclic real-time fieldbus traffic |
| XDP / kernel-bypass paths | Runtime processes fieldbus frames close to the driver | Lower latency, requires runtime and NIC support |

Design rules:

- Keep **control traffic**, **management traffic** and **IT/cloud traffic** on separate interfaces or VLANs.
- Use IEEE 802.1 TSN (Time-Sensitive Networking) features where bounded latency across switches is required. The switches and end devices must support the chosen profile.
- Keep fieldbus devices in a controlled network zone. Remote I/O should not be reachable from the IT network.

### Lifecycle and Orchestration

#### Build, Test, Deploy Pipeline

```mermaid
flowchart TD
    A[Control application source in version control] --> B[Build project / export application]
    B --> C[Automated test against simulated plant]
    C --> D[Package runtime image + application + config]
    D --> E[Sign image and publish to private registry]
    E --> F[Deploy to staging host with real-time tuning]
    F --> G{Timing and I/O checks pass?}
    G -->|no| B
    G -->|yes| H[Roll out to production hosts]
    H --> I[Monitor cycle time, jitter, overruns]
    I -->|regression| J[Roll back to previous image]
```

#### Update Strategies

| Strategy | Description | Consideration |
| --- | --- | --- |
| Stop and replace | Stop the old instance, start the new one | Process must tolerate a short control interruption |
| Warm standby switchover | Start the new instance, synchronize, then switch outputs | Requires runtime support for redundancy or state transfer |
| Rolling by line/cell | Update instances one production cell at a time | Limits blast radius |
| Snapshot rollback | Restore a VM or volume snapshot | Needs stored retain/state data discipline |

#### Redundancy and Failover

Orchestrator-level restart (for example a pod rescheduled to another node) typically takes seconds to tens of seconds. [Inference] That is usually too slow to keep a continuous process running without interruption. For high availability:

- Use runtime-level **redundancy** (hot standby with state synchronization) where the vendor provides it.
- Place primary and standby on different hosts and different power and network paths.
- Define the safe state of the process for the duration of a failover.
- Avoid relying on VM live migration for real-time control without validating its timing impact.

#### State and Persistence

- **Retain data** (values that survive restart) and runtime configuration must live on a persistent volume, not in the container's writable layer.
- Define backup and restore procedures for volumes, and test restoring on a different host.
- Beware of flash wear on edge devices that write frequently.

### Functional Safety

A virtual safety controller (for example a product positioned for IEC 61508 SIL 3) uses software techniques such as two-channel execution with mutual cross-checking instead of relying on certified hardware. One vendor describes both channels running sequentially in one process on one CPU core while checking each other.

Considerations:

- Safety certification applies to a defined configuration and scope. Obey the vendor's safety manual (supported hosts, container engine, kernel conditions, I/O and network protocol such as PROFIsafe).
- Safe I/O is still reached over a safety protocol on an industrial network. Roundtrip times and watchdog times of the safe protocol must meet the application's safety reaction time.
- Do not co-locate non-safety workloads in a way that violates the safety manual's independence and interference assumptions.

[Inference] Acceptance of a virtual safety controller can also depend on the machine builder's risk assessment and the approving body. Confirm with them.

### Security

A vPLC deployment adds the host OS, container engine and orchestrator to the control system's security scope. Align the design with **IEC 62443**, the industrial automation cybersecurity standard series (zones and conduits, security levels, secure development and system lifecycle).

| Layer | Measure |
| --- | --- |
| Host | Minimal OS image, secure boot where available, disk encryption where appropriate, only required services, timely kernel and package updates |
| Engine | Rootless or least-privilege configuration where the runtime allows it, restricted API socket access |
| Container | Drop unneeded capabilities (add only those the runtime vendor requires), read-only root file system where supported, seccomp and AppArmor/SELinux profiles, no `--privileged` unless unavoidable |
| Image supply chain | Private registry, signed images, vulnerability scanning, SBOM, pinned versions (no `latest` tag) |
| Network | Separate control, management and IT zones, firewall rules between zones, no direct exposure of fieldbus segments |
| Access | Role-based access, individual accounts, MFA for orchestrator and registry, protected secrets |
| Runtime | Enable the runtime's own security features (encrypted communication, user management, OPC UA security policies) |
| Operations | Central logging, intrusion monitoring, documented patch process |

**Blast radius:** splitting an application into several isolated vPLC instances limits the effect of a failure or compromise of one instance. A shared host or shared kernel remains a common failure and attack domain, so hardening the host is essential.

### Observability

| Metric | Why it matters |
| --- | --- |
| Task cycle time and execution time | Detects approach to the deadline |
| Task jitter and overrun counters | Direct measure of determinism |
| Host CPU load per isolated core | Verifies isolation |
| Context switches and migrations of real-time threads | Reveals pinning or isolation failures |
| NIC errors, drops, queue depths | Detects network-induced timing problems |
| Clock offset (PTP/NTP) | Detects time sync problems |
| Container restarts and health | Detects crashes and resource kills |
| Temperature and throttling | Edge hosts can reduce frequency when hot |

Use the runtime's own diagnostics for task statistics and export host and container metrics to a monitoring system. Alarm on **trends** (growing jitter, rising overruns), not only on failures.

### Design Patterns and Anti-Patterns

**Recommended patterns**

- One vPLC instance per machine, cell or functional unit, so updates and faults are localized.
- Real-time instances on dedicated, isolated cores with dedicated NICs.
- Real-time runtime on the host or in dedicated instances. HMI, analytics and cloud connectors in separate non-real-time containers or VMs.
- Infrastructure described as code (Compose files, Kubernetes manifests) and kept in version control.
- Validation test suite covering timing, I/O mapping and failover, run on every host image change.

**Anti-patterns**

| Anti-pattern | Problem |
| --- | --- |
| Running vPLCs on a shared general-purpose virtualization cluster with no CPU pinning or isolation | Unbounded jitter from noisy neighbors |
| Using the default container bridge network for fieldbus traffic | Added latency and jitter, wrong traffic domain |
| Using `latest` image tags | Unintended runtime changes |
| Writing retain data into the container layer | Data loss on recreation |
| Automatic orchestrator rescheduling of control pods without process-level safe-state design | Uncontrolled process interruptions |
| Treating a simulator as a production runtime | No real-time or support guarantees |
| Ignoring host firmware (BIOS) settings such as power states | Hidden latency spikes |

### Migration Approach

1. **Classify applications** by cycle time, jitter tolerance, safety level and I/O topology. Start with non-critical, slower processes (for example cycle times of tens of milliseconds and above).
2. **Move I/O to the network** (remote I/O) if the current design uses a local backplane.
3. **Build a reference host** with documented kernel, BIOS and container settings, and validate timing.
4. **Pilot** one cell with a hardware fallback.
5. **Establish operations**: monitoring, patching, backup/restore and incident response before scaling.
6. **Scale** by templates and automation, and extend to faster or safety-related tasks only after measured evidence.

### Selection Checklist

| Question | Why |
| --- | --- |
| What are the required cycle time and worst-case reaction time? | Determines feasibility of containerized versus dedicated hardware |
| Which fieldbus protocols are needed, and does the runtime support them in a container? | Protocol and NIC access constraints |
| Is functional safety required? | Requires a certified virtual safety product and an approved configuration |
| Which host OS and engine does the vendor support? | Unsupported stacks lose support and certification |
| How are licenses bound (host, container, network license server)? | Failover and scaling need licensing that follows the instance |
| What is the redundancy concept? | Defines availability design |
| Who operates the host and the orchestrator (OT or IT)? | Defines responsibilities and update windows |
| Which cybersecurity requirements apply (IEC 62443 level, customer policies)? | Drives host and network design |
| What is the exit path? | Ability to move the application back to hardware or to another host |

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Sporadic task overruns | Shared cores, IRQs on real-time cores, power-state transitions | Verify isolation and affinity, disable deep C-states, rerun latency test under load |
| Jitter appears only when a neighbor container is busy | Cache or memory bandwidth contention | Use cache partitioning where supported, reduce co-location, pin and separate workloads |
| Instance cannot set real-time priority | Missing capability or ulimit | Add the vendor-required capability and `rtprio` limit, check engine and cgroup configuration |
| Fieldbus devices not found from the container | Wrong network mode, VLAN or NIC mapping | Check macvlan/SR-IOV setup, parent interface, VLAN tags and firewall |
| Cycle time unstable after a kernel or host update | Kernel change, driver change, microcode update | Re-run timing validation, keep a known-good host image for rollback |
| Retain data lost after container recreation | Data stored in the container layer | Move to a persistent volume |
| License errors after failover or rescheduling | License bound to host identity | Use the vendor's network or container-compatible licensing model |
| Clock drift between instances | No PTP/NTP discipline | Configure time synchronization on the host and share it as designed |
| Orchestrator evicts or throttles the pod | CPU limit or QoS class misconfigured | Use Guaranteed QoS with integer CPUs and the static CPU manager policy |

**Key Points**

- A containerized PLC shares the host kernel, so real-time performance is engineered at the host level: PREEMPT_RT, core isolation, IRQ affinity, power settings and dedicated NICs.
- VMs give stronger isolation and mixed-OS support at the price of a hypervisor scheduling layer. Beckhoff-style designs use VMs for non-real-time workloads next to a host-resident real-time runtime.
- Production vPLC offerings include CODESYS Virtual Control SL (container based, Docker/Podman, Kubernetes-orchestratable, with a virtual safety variant) and the SIMATIC S7-1500V (delivered as a Siemens Industrial Edge app).
- Remote I/O over industrial Ethernet is the normal I/O model, so the end-to-end reaction time budget includes network and I/O update times, not only the PLC task.
- Orchestration provides lifecycle automation, but control continuity relies on runtime-level redundancy and a defined safe state.
- The host, engine and orchestrator are part of the control system's attack surface and need IEC 62443-aligned hardening.
- All timing claims must be validated by measurement on the target hardware, under worst-case load.

**Conclusion**

Containerized and virtual PLC runtimes move control logic from fixed controller hardware to software that is deployed, scaled and updated like IT workloads. Their benefits (consolidation, hardware independence, rapid updates, fault containment) are real, but they depend on disciplined real-time host engineering, a deterministic network design, a clear availability and safety concept, and IT/OT security governance. Successful adoption starts with well-characterized applications, a validated reference host and a measured, incremental rollout.

**Related Topics**

- PREEMPT_RT tuning, `isolcpus`, `nohz_full`, and Intel TCC/CAT cache partitioning
- Linux cgroups v2, container runtimes and rootless containers in OT environments
- Kubernetes CPU Manager, Topology Manager and Multus/SR-IOV secondary networks
- Time-Sensitive Networking (IEEE 802.1) and PTP (IEEE 1588) design
- Remote I/O over PROFINET, EtherCAT and OPC UA for virtual controllers
- Runtime redundancy and hot-standby architectures
- Virtual safety controllers and IEC 61508 / ISO 13849 considerations
- IEC 62443 zones and conduits for edge virtualization platforms
- IEC 61499 and Eclipse 4diac for distributed, containerized control
- Virtual commissioning and digital twin testing of PLC code
- TwinCAT/BSD Hypervisor, jails and VM-based HMI separation
- Software-defined automation and Industrial Edge management platforms