## Kernel Architectures: Monolithic, Microkernel, and Hypervisor


A **Cyber-Physical System (CPS)** couples computation with physical processes through sensors and actuators, and **Industry 4.0** applies that coupling to connected, automated manufacturing. A **Real-Time Operating System (RTOS)** is a kernel designed to give bounded, analyzable timing to the work it schedules. A **kernel** is the privileged software layer that manages the CPU, memory, interrupts, and devices on behalf of applications. How much functionality is placed inside that privileged layer, and how that layer is separated from or shared with other software, defines the kernel architecture. The three architectures covered here are **monolithic** (most services inside the kernel), **microkernel** (a minimal kernel with services in user space), and **hypervisor** (a layer that partitions hardware among multiple operating system instances). The choice affects determinism, fault containment, certification effort, and the ability to consolidate mixed-criticality functions on one device.

### Foundational Concepts

**Key Points**

- **Privilege separation**: CPUs provide at least two execution modes. Code in the privileged mode (kernel mode, supervisor mode, EL1 on Armv8-A) can access all hardware. Code in the unprivileged mode (user mode, EL0) is restricted and must request services through **system calls**.
- **Trusted Computing Base (TCB)**: the set of software and hardware that must be correct for the system's security and safety guarantees to hold. Smaller TCBs are easier to analyze, review, and certify.
- **Mechanism versus policy**: a *mechanism* is how something is done (for example, a context switch). A *policy* is what decision is made (for example, which task runs next). Microkernel designs push policy out of the kernel where practical.
- **Fault containment**: the ability to confine a software fault to one component. A fault inside a privileged component can corrupt the whole system. A fault inside an isolated user-space component is contained.
- Real-time suitability depends on **bounded kernel latency**, not on the architecture label alone. Each architecture can be implemented with good or poor timing behavior.

| Term | Definition |
| --- | --- |
| System call | Controlled entry from user mode into the kernel |
| Address space | The set of memory mappings visible to a program |
| Device driver | Software that controls a hardware peripheral |
| Inter-Process Communication (IPC) | Kernel-mediated data and control transfer between isolated components |
| Capability | An unforgeable token that grants specific access rights to a kernel object |
| Virtual Machine (VM) | A software-presented hardware environment hosting a guest operating system |
| Hypervisor | Software (or firmware) that creates and runs VMs |
| Partition | A fixed allocation of resources (memory, CPU time, devices) to one software component |

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" aria-label="Comparison of monolithic, microkernel, and hypervisor architectures">
<title>Kernel Architecture Comparison (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#12263a">Kernel Architecture Comparison (svg_diagram)</text>
<rect x="15" y="45" width="280" height="405" rx="8" fill="#f4f8fc" stroke="#2b5d8a" stroke-width="2" />
<text x="155" y="68" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#12263a">Monolithic</text>
<rect x="30" y="80" width="250" height="40" rx="4" fill="#e6f2e0" stroke="#3f7a2e" />
<text x="155" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">User mode: applications</text>
<rect x="30" y="130" width="250" height="215" rx="4" fill="#dcebfa" stroke="#2b5d8a" />
<text x="155" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#12263a">Kernel mode (one image)</text>
<rect x="42" y="160" width="106" height="30" rx="3" fill="#ffffff" stroke="#2b5d8a" />
<text x="95" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Scheduler</text>
<rect x="162" y="160" width="106" height="30" rx="3" fill="#ffffff" stroke="#2b5d8a" />
<text x="215" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Memory mgmt</text>
<rect x="42" y="200" width="106" height="30" rx="3" fill="#ffffff" stroke="#2b5d8a" />
<text x="95" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">File system</text>
<rect x="162" y="200" width="106" height="30" rx="3" fill="#ffffff" stroke="#2b5d8a" />
<text x="215" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Network stack</text>
<rect x="42" y="240" width="106" height="30" rx="3" fill="#ffffff" stroke="#2b5d8a" />
<text x="95" y="260" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Device drivers</text>
<rect x="162" y="240" width="106" height="30" rx="3" fill="#ffffff" stroke="#2b5d8a" />
<text x="215" y="260" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">IPC, sync</text>
<text x="155" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Direct function calls inside</text>
<text x="155" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">one address space</text>
<rect x="30" y="355" width="250" height="35" rx="4" fill="#eeeeee" stroke="#555555" />
<text x="155" y="377" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Hardware</text>
<text x="155" y="420" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Large TCB, fast internal calls</text>
<rect x="310" y="45" width="280" height="405" rx="8" fill="#fdf8ec" stroke="#a87b00" stroke-width="2" />
<text x="450" y="68" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#12263a">Microkernel</text>
<rect x="325" y="80" width="250" height="150" rx="4" fill="#e6f2e0" stroke="#3f7a2e" />
<text x="450" y="98" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#12263a">User mode (isolated servers)</text>
<rect x="335" y="108" width="72" height="30" rx="3" fill="#ffffff" stroke="#3f7a2e" />
<text x="371" y="128" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">App</text>
<rect x="414" y="108" width="72" height="30" rx="3" fill="#ffffff" stroke="#3f7a2e" />
<text x="450" y="128" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">File server</text>
<rect x="493" y="108" width="72" height="30" rx="3" fill="#ffffff" stroke="#3f7a2e" />
<text x="529" y="128" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">Net server</text>
<rect x="335" y="148" width="108" height="30" rx="3" fill="#ffffff" stroke="#3f7a2e" />
<text x="389" y="168" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">User-space driver</text>
<rect x="457" y="148" width="108" height="30" rx="3" fill="#ffffff" stroke="#3f7a2e" />
<text x="511" y="168" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">User-space driver</text>
<text x="450" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Communicate only through IPC</text>
<rect x="325" y="245" width="250" height="100" rx="4" fill="#fdf1d6" stroke="#a87b00" />
<text x="450" y="265" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#12263a">Microkernel (kernel mode)</text>
<text x="450" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Address spaces, threads,</text>
<text x="450" y="308" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">scheduling, IPC,</text>
<text x="450" y="326" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">interrupt delivery</text>
<rect x="325" y="355" width="250" height="35" rx="4" fill="#eeeeee" stroke="#555555" />
<text x="450" y="377" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Hardware</text>
<text x="450" y="420" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Small TCB, IPC cost on every service call</text>
<rect x="605" y="45" width="280" height="405" rx="8" fill="#f9eef7" stroke="#8a3f7e" stroke-width="2" />
<text x="745" y="68" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#12263a">Hypervisor</text>
<rect x="620" y="80" width="120" height="150" rx="4" fill="#e6f2e0" stroke="#3f7a2e" />
<text x="680" y="98" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#12263a">VM 1 (safety)</text>
<rect x="630" y="110" width="100" height="50" rx="3" fill="#ffffff" stroke="#3f7a2e" />
<text x="680" y="132" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">RTOS</text>
<text x="680" y="147" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">control app</text>
<rect x="630" y="170" width="100" height="50" rx="3" fill="#ffffff" stroke="#3f7a2e" />
<text x="680" y="192" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">Own kernel</text>
<text x="680" y="207" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">and drivers</text>
<rect x="750" y="80" width="120" height="150" rx="4" fill="#e6f2e0" stroke="#3f7a2e" />
<text x="810" y="98" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#12263a">VM 2 (general)</text>
<rect x="760" y="110" width="100" height="50" rx="3" fill="#ffffff" stroke="#3f7a2e" />
<text x="810" y="132" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">Linux</text>
<text x="810" y="147" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">HMI, cloud</text>
<rect x="760" y="170" width="100" height="50" rx="3" fill="#ffffff" stroke="#3f7a2e" />
<text x="810" y="192" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">Own kernel</text>
<text x="810" y="207" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#12263a">and drivers</text>
<rect x="620" y="245" width="250" height="100" rx="4" fill="#f3e1f0" stroke="#8a3f7e" />
<text x="745" y="265" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#12263a">Hypervisor (highest privilege)</text>
<text x="745" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">CPU, memory, interrupt</text>
<text x="745" y="308" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">and device partitioning,</text>
<text x="745" y="326" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">virtual channels</text>
<rect x="620" y="355" width="250" height="35" rx="4" fill="#eeeeee" stroke="#555555" />
<text x="745" y="377" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Hardware (multicore SoC)</text>
<text x="745" y="420" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Isolates whole OS instances</text>
</svg>

### Monolithic Kernels

In a **monolithic kernel**, the scheduler, memory manager, file systems, network stacks, and device drivers all execute in privileged mode within one address space. Components call each other with ordinary function calls, so internal communication is cheap.

#### Characteristics

| Aspect | Description |
| --- | --- |
| Structure | One kernel image; subsystems share data structures directly |
| Internal communication | Direct function calls and shared memory (no context switch) |
| Driver location | Inside the kernel, at full privilege |
| Fault behavior | A bug in any kernel component (including a driver) can corrupt kernel memory and crash the whole system |
| TCB size | Large; for example, the Linux kernel contains tens of millions of lines of source code (the figure varies by version and configuration) |
| Extensibility | Loadable kernel modules (Linux) or build-time configuration |

**Key Points**

- Monolithic design favors throughput and low internal overhead, and it benefits from a large existing driver and protocol ecosystem.
- The very large privileged code base makes **exhaustive timing and correctness analysis impractical**. Certification for the highest safety levels is correspondingly difficult. [Inference: this is a general engineering consensus, and specific certification efforts exist for restricted Linux configurations and are evolving.]
- Many small RTOS kernels (FreeRTOS, ThreadX, RT-Thread Nano, and similar) are technically "monolithic" in that kernel, drivers, and application run in a single privilege domain. On such systems the whole image is small enough to review, so the TCB concern is different from that of a general-purpose monolithic kernel.

#### Real-Time Monolithic Kernels

Two broad approaches exist for real-time work on a monolithic design:

1. **Make the monolithic kernel itself preemptible and bounded.** Linux with the **PREEMPT_RT** configuration converts most spinlocks into priority-inheriting sleeping locks and makes most kernel code preemptible, and threaded interrupt handlers let interrupt work be scheduled by priority. PREEMPT_RT was merged into the mainline Linux kernel (6.12 onward). Latency bounds depend on hardware, configuration, drivers, and workload, so they must be measured on the target.
2. **Run a real-time kernel alongside the general-purpose kernel (co-kernel / dual-kernel).** A small real-time core takes interrupts first and schedules real-time threads, and Linux runs as the lowest-priority task. Xenomai (Cobalt core, using the I-pipe or Dovetail interrupt-pipeline layer) is a well-known example. This approach can give tight latency but requires maintaining the co-kernel patch for each kernel version, and real-time threads must use the co-kernel's services to retain guarantees.

```mermaid
flowchart TD
    A["Hardware interrupt"] --> B{"Real-time approach"}
    B -- "PREEMPT_RT" --> C["Threaded IRQ handler scheduled by priority"]
    C --> D["Real-time thread (SCHED_FIFO or SCHED_DEADLINE)"]
    B -- "Dual-kernel" --> E["Interrupt pipeline delivers to co-kernel first"]
    E --> F["Co-kernel runs real-time thread"]
    E --> G["Linux runs only when no real-time work is pending"]
```

#### Loadable Modules and Driver Risk

Dynamic modules add flexibility, but each loaded module runs with full kernel privilege. A faulty or malicious driver can compromise the system, and a driver that disables interrupts for long periods adds unbounded latency. For real-time systems, audit drivers for interrupt-disabled sections and long non-preemptible paths.

### Microkernels

A **microkernel** keeps in privileged mode only the minimal mechanisms that cannot be implemented safely outside it. In the classic formulation (Liedtke's minimality principle), a function belongs in the kernel only if moving it outside would prevent the system from implementing the required functionality. Typical in-kernel mechanisms are:

- Address-space management (mapping primitives)
- Thread management and scheduling mechanism
- **IPC** between isolated components
- Interrupt delivery to user-space handlers

File systems, network stacks, and device drivers run as **user-space servers** that communicate with clients through IPC.

#### Characteristics

| Aspect | Description |
| --- | --- |
| Structure | Tiny privileged kernel plus unprivileged servers |
| Internal communication | IPC across address-space boundaries |
| Driver location | User space, with access to its device granted by the kernel |
| Fault behavior | A crashed driver or server can be restarted without taking down the kernel |
| TCB size | Small; some microkernels are on the order of ten thousand lines of code [Unverified: exact sizes vary by kernel, architecture, and version] |
| Extensibility | Add or replace servers without modifying the kernel |

```mermaid
sequenceDiagram
    participant App as Application (user mode)
    participant K as Microkernel (kernel mode)
    participant FS as File server (user mode)
    participant Drv as Storage driver (user mode)
    App->>K: IPC send (read request)
    K->>FS: Deliver message, switch to server
    FS->>K: IPC send (block request)
    K->>Drv: Deliver message, switch to driver
    Drv->>Drv: Program device, wait for interrupt
    Drv->>K: IPC reply (data)
    K->>FS: Deliver reply
    FS->>K: IPC reply (file data)
    K->>App: Deliver reply, resume application
```

A request that a monolithic kernel serves with one system call and a few function calls may here involve several IPC round trips and context switches. Kernel designers therefore concentrate on making IPC fast.

#### IPC Cost Model

Let $t_{ipc}$ be the one-way worst-case IPC cost (including the context switch) and $k$ the number of IPC hops in a service request. The added latency relative to a direct call is approximately:

$$\Delta L \approx k \cdot t_{ipc}$$

For a request that traverses an application, a file server, and a driver, with a reply returning along the same path, $k = 4$ message transfers (two requests, two replies). Because $t_{ipc}$ is bounded and small in well-designed microkernels, $\Delta L$ is bounded and can be included in the response-time analysis of the calling task. [Unverified: actual IPC latencies range from sub-microsecond to several microseconds depending on the kernel, CPU, and cache state, so measure them on the target.]

#### Capability-Based Access Control

Many modern microkernels (seL4, Fiasco.OC, and others) use **capabilities** to control access. A capability is an unforgeable reference to a kernel object together with a set of rights. A component can only invoke objects for which it holds a capability, and it can delegate (possibly with reduced rights) only what it already holds. This enforces **least privilege**: a user-space driver receives a capability to its device's memory-mapped registers and its interrupt, and nothing else.

#### Real-Time Properties

Microkernels suit real-time and safety-critical work for several reasons:

- The small kernel has short, bounded non-preemptible paths, which supports tight interrupt and scheduling latency bounds.
- Priority-based scheduling and IPC with **priority inheritance** (or donation of scheduling contexts) let a high-priority client's timing depend on a server without unbounded inversion.
- Drivers in user space can be assigned priorities and CPU budgets like any other thread, so a misbehaving driver cannot silently run in privileged mode.
- Some microkernels (for example seL4 with its mixed-criticality scheduling extensions) provide explicit time-budget enforcement. [Unverified: availability of specific features varies by kernel version and configuration.]

#### Notable Examples

| Kernel | Notes |
| --- | --- |
| QNX Neutrino | Commercial microkernel RTOS with message-passing IPC, used widely in automotive and industrial systems; offers safety-certified editions |
| seL4 | Open-source microkernel with a published formal proof of functional correctness and of information-flow properties for specific verified configurations; proofs apply to those configurations and assumptions |
| INTEGRITY (Green Hills) | Commercial RTOS with a separation-kernel design used in avionics and other safety-critical domains |
| PikeOS (SYSGO) | Separation kernel with a microkernel architecture and a hypervisor role, certified for several safety standards |
| Fiasco.OC / L4Re | Capability-based L4-family microkernel and runtime environment |
| MINIX 3, Zircon (Fuchsia) | Microkernel-style or hybrid designs oriented toward fault isolation |

The statement that seL4's proof covers a given build holds only for the specific architecture, configuration, and assumptions stated by the project. Check the current project documentation before relying on it.

### Related Architectures

The boundary between categories is not sharp.

| Architecture | Description |
| --- | --- |
| **Hybrid kernel** | Microkernel-inspired structure, but with many services (often drivers and file systems) kept in kernel mode for speed (Windows NT family and macOS XNU are commonly described this way) |
| **Exokernel** | Exposes hardware resources with minimal abstraction, leaving abstractions to application-level library operating systems |
| **Unikernel** | A single-purpose image combining the application and a minimal library OS in one address space, usually run on a hypervisor |
| **Library OS / RTOS-as-library** | The kernel is linked into the application as a library (typical for microcontroller RTOSes) |
| **Separation kernel** | A kernel whose primary purpose is to enforce partitioned, information-flow-controlled execution of components (see MILS below) |

### Hypervisors

A **hypervisor** (virtual machine monitor) runs at a privilege level above operating system kernels and presents each guest with a virtual or partitioned hardware environment. Each guest runs its own kernel, which may be a different architecture (for example Linux alongside an RTOS). The hypervisor itself is a kernel-like layer that controls CPU, memory, interrupts, and devices.

#### Types

| Type | Description | Examples |
| --- | --- | --- |
| **Type 1** (bare-metal) | Runs directly on hardware | Xen, PikeOS hypervisor, Jailhouse (partitioning), ACRN, Bao, Xvisor, QNX Hypervisor, seL4 CAmkES VM framework |
| **Type 2** (hosted) | Runs as an application on a host OS | VirtualBox, VMware Workstation |
| **Hybrid / kernel-integrated** | Hypervisor functions are provided by a host kernel module | KVM in Linux |

Type 1 designs are the usual choice for real-time CPS because the host-OS layer would otherwise sit in the timing path. The classification of KVM varies in the literature, since KVM turns the Linux kernel into the hypervisor. Treat Type 1/Type 2 labels as descriptive rather than strict.

#### Hardware Virtualization Support

Modern processors provide hardware assistance so the hypervisor does not have to emulate privileged instructions:

| Architecture | Feature |
| --- | --- |
| Armv8-A | **EL2** hypervisor exception level; stage-2 address translation; virtual interrupt controller support (GIC virtualization extensions) |
| Armv8-R | EL2 with an MPU-based memory system (Armv8-R AArch64 adds a stage-2 MPU option for deterministic, MMU-less virtualization) |
| x86-64 | Intel VT-x with EPT; AMD-V with NPT |
| RISC-V | The H (hypervisor) extension |

**Two-stage address translation** is central. Stage 1 (managed by the guest) maps guest-virtual to guest-physical addresses. Stage 2 (managed by the hypervisor) maps guest-physical to real physical addresses. The hypervisor controls what physical memory each guest can reach, regardless of what the guest's own page tables say.

```mermaid
flowchart LR
    A["Guest virtual address"] -->|"Stage 1: guest page tables"| B["Guest physical address"]
    B -->|"Stage 2: hypervisor tables"| C["Machine physical address"]
    C --> D["RAM or device memory"]
```

The worst-case cost of a memory translation miss grows because both stages must be walked. For a 4-level stage-1 and 4-level stage-2 structure on a hardware walker, the worst-case number of memory references for one translation is bounded by:

$$N_{walk} = (n_1 + 1)(n_2 + 1) - 1$$

where $n_1$ and $n_2$ are the numbers of levels in the two stages. With $n_1 = n_2 = 4$ this gives $N_{walk} = 24$ memory references, compared with 4 for native translation. TLB caching hides this in the common case, but the worst case matters for timing analysis. [Unverified: real walkers use intermediate caches, so measured costs are lower and hardware-dependent.]

#### Resource Partitioning Strategies

| Resource | Static partitioning | Shared / scheduled |
| --- | --- | --- |
| CPU | Dedicate cores to each VM (pinning) | Time-multiplex vCPUs on shared cores with a scheduler |
| Memory | Fixed physical ranges per VM | Dynamic allocation or ballooning |
| Devices | **Pass-through** (assign a device exclusively to one VM, using an IOMMU for DMA protection) | **Virtualized or paravirtualized** devices shared among VMs |
| Interrupts | Route specific interrupts directly to a specific VM | Virtual interrupts injected by the hypervisor |
| Cache / memory bandwidth | Cache coloring, hardware partitioning features (for example Arm MPAM, Intel RDT where available) | Best effort |

**Key Points**

- **Static partitioning hypervisors** (Jailhouse, Bao, and similar designs) assign cores, memory, and devices at boot and perform little or no run-time scheduling. They add minimal overhead and are easier to analyze, at the price of lower resource utilization.
- An **IOMMU** (System MMU on Arm, VT-d on Intel) restricts which memory a DMA-capable device may access. Without it, a pass-through device can use DMA to overwrite memory belonging to other partitions.
- **Interrupt latency** in a VM includes hypervisor routing time unless the interrupt is delivered directly to the guest (hardware-supported direct injection, where available).
- **Shared hardware** (last-level caches, memory controllers, interconnect) creates **interference** between partitions even with perfect software isolation, which must be handled in timing analysis.

#### Inter-Partition Communication

Because VMs do not share memory by default, communication uses hypervisor-provided channels:

- **Shared-memory regions** with a notification (doorbell) interrupt and a lock-free ring buffer for data exchange. Virtio is a common standard for such interfaces.
- **Virtual network interfaces** between VMs.
- **Message channels or ports**, as in ARINC 653 sampling and queuing ports (see below).

#### Hypervisor Real-Time Overheads

The latency of an event delivered to a guest can be modeled as:

$$L_{guest} = L_{hw} + L_{hyp} + L_{inject} + L_{guest\_irq}$$

where $L_{hw}$ is hardware interrupt latency, $L_{hyp}$ is hypervisor handling and routing time, $L_{inject}$ is the time to inject the virtual interrupt (and possibly switch to the target vCPU), and $L_{guest\_irq}$ is the guest kernel's own interrupt latency. [Inference: this decomposition is a modeling aid, and the individual terms must be measured for the target platform.] With dedicated cores and directly delivered interrupts, $L_{hyp}$ and $L_{inject}$ can be small.

### Partitioning Standards and Models

#### ARINC 653

**ARINC 653** (an avionics standard) defines **time and space partitioning** for safety-critical systems:

- **Spatial partitioning**: each partition has its own protected memory region.
- **Temporal partitioning**: the kernel executes partitions according to a fixed, repeating **major frame** divided into **partition windows**. A partition runs only in its windows regardless of what other partitions do.

For a major frame of length $T_{MAF}$ with partition $p$ owning windows of total length $W_p$, the CPU fraction guaranteed to $p$ is:

$$U_p = \frac{W_p}{T_{MAF}}$$

and $\sum_p U_p \le 1$. A partition's real-time tasks must be schedulable within the supply that its windows provide. Worst-case waiting time before a ready task can run is bounded by the longest gap between windows of its partition, $T_{MAF} - W_p$ in the case of a single window per frame.

```mermaid
gantt
    title Major frame with three partitions (illustrative, 20 ms)
    dateFormat X
    axisFormat %s
    section Core 0
    Flight control partition : 0, 8
    Navigation partition     : 8, 5
    Maintenance partition    : 13, 3
    Flight control partition : 16, 4
```

#### MILS

**MILS** (Multiple Independent Levels of Security / Safety) is an architecture concept in which a small separation kernel enforces isolation, and components of different criticality are placed in separate partitions that communicate only through controlled channels. The goal is to keep the highest-assurance part small enough to verify, while hosting complex lower-assurance software (for example a Linux guest) in isolated partitions.

### Comparison

| Criterion | Monolithic | Microkernel | Hypervisor (partitioning) |
| --- | --- | --- | --- |
| Privileged code size | Large (general-purpose) or small (tiny RTOS) | Small | Small to medium (static partitioning is smallest) |
| Fault containment | Weak inside the kernel | Strong for user-space servers | Strong between VMs; each VM has its own kernel |
| Service call cost | Low (direct calls) | Higher (IPC hops) | Native inside a VM; added cost for cross-VM calls and some device accesses |
| Timing analyzability | Hard for large kernels; easier for tiny ones | Good (short bounded kernel paths) | Good with static partitioning and dedicated cores; harder with oversubscription |
| Driver ecosystem | Largest (Linux) | Smaller; porting required | Reuses guest OS drivers (Linux in a VM) |
| Reuse of legacy software | High | Needs POSIX compatibility layer or port | High (run unmodified guest OS) |
| Certification path | Difficult for large kernels | Established for several commercial microkernels | Established for several commercial separation kernels and hypervisors |
| Typical CPS role | Gateways, HMIs, cloud-connected edge nodes; microcontroller RTOS | Safety-critical controllers, automotive, medical, industrial | Consolidating control, safety, and general-purpose OS on one SoC |
| Main risk | One bug compromises everything | IPC overhead; fewer ready-made components | Shared-hardware interference; hypervisor is single point of failure |

```mermaid
flowchart TD
    A["New CPS compute platform"] --> B{"Safety or security assurance required for a function?"}
    B -- No --> C{"Small microcontroller with tight RAM and flash?"}
    C -- Yes --> D["Compact monolithic RTOS (single image)"]
    C -- No --> E["Linux with PREEMPT_RT or similar"]
    B -- Yes --> F{"Must also run a large general-purpose OS?"}
    F -- Yes --> G["Hypervisor or separation kernel with a safety partition"]
    F -- No --> H["Microkernel RTOS with isolated servers"]
    G --> I["Static partitioning, IOMMU, interference control"]
```

### Industry 4.0 Use Cases

| Scenario | Architecture Choice | Rationale |
| --- | --- | --- |
| Servo drive firmware on a microcontroller | Single-image monolithic RTOS | Tight resources; the image is small enough to review |
| Safety controller (for example emergency stop logic) | Microkernel or certified separation kernel | Fault containment, bounded latency, certification evidence |
| Soft PLC plus HMI plus cloud connector on one industrial PC | Hypervisor hosting an RTOS partition and a Linux partition | Real-time control isolated from the general-purpose software stack |
| Edge gateway aggregating fieldbus data to a cloud platform | Linux with PREEMPT_RT, possibly in containers | Rich networking and protocol support; soft to firm real-time needs |
| Autonomous mobile robot with perception and motion control | Hypervisor or mixed-criticality system | Perception stack (Linux) separated from motion safety functions |
| Legacy equipment retrofit | Hypervisor consolidating old and new software | Run legacy guest OS images unchanged |

### Worked Example: Consolidating Control and Gateway Functions

Consider an industrial controller SoC with four application cores. Requirements: a 1 ms hard real-time motion loop, a safety function that must stay available if the gateway software crashes, and a Linux-based gateway publishing telemetry to a cloud platform. A static-partitioning hypervisor design is described here.

**Example**

Partition plan (illustrative):

| Partition | Cores | Memory | Devices | Guest |
| --- | --- | --- | --- | --- |
| P0: motion and safety | Core 0 (dedicated) | Fixed 64 MB range | Motor PWM and encoder timers, safety I/O (pass-through) | RTOS |
| P1: gateway and HMI | Cores 1 to 3 | Fixed 1 GB range | Ethernet NIC, display, storage (pass-through) | Linux |

Illustrative configuration in the style of a static-partitioning hypervisor (the syntax is schematic and differs between products such as Jailhouse and Bao):

```c
/* Schematic partition description (not valid for any specific hypervisor) */
partition p0_motion = {
    .cpus        = { 0 },
    .ram         = { .base = 0x40000000, .size = 0x04000000 },
    .devices     = { PWM0, ENC0, SAFETY_IO, TIMER_CORE0 },
    .interrupts  = { IRQ_ENC0, IRQ_TIMER_CORE0, IRQ_SAFETY },  /* routed directly to P0 */
    .entry       = 0x40000000,
    .criticality = HIGH,
};

partition p1_gateway = {
    .cpus        = { 1, 2, 3 },
    .ram         = { .base = 0x80000000, .size = 0x40000000 },
    .devices     = { ETH0, DISPLAY0, SDMMC0 },
    .interrupts  = { IRQ_ETH0, IRQ_DISPLAY0, IRQ_SDMMC0 },
    .entry       = 0x80000000,
    .criticality = LOW,
};

shared_region telemetry_ring = {
    .base  = 0x7F000000, .size = 0x00100000,
    .owners = { { p0_motion, RW }, { p1_gateway, RO } },  /* P1 reads telemetry; cannot write into P0 data */
    .doorbell_irq = IRQ_VIRT_TELEMETRY,
};
```

The one-directional shared region means a compromised or crashed gateway can read published telemetry but cannot alter motion-control state through that channel. The gateway may still need to send configuration to P0. Provide a second channel in the opposite direction and have P0 validate every message (length, range, authentication) before use.

A minimal C sketch of the producer side in P0 (single-producer, single-consumer ring in the shared region, using C11 atomics with acquire/release ordering):

```c
#include <stdatomic.h>
#include <stdint.h>
#include <string.h>

#define RING_SLOTS 64u                       /* power of two */

typedef struct {
    uint32_t seq;
    int32_t  position;
    int32_t  current_ma;
} telem_t;

typedef struct {
    _Atomic uint32_t head;                   /* written only by P0 (producer) */
    _Atomic uint32_t tail;                   /* written only by P1 (consumer) */
    telem_t          slot[RING_SLOTS];
} telem_ring_t;

/* Placed at the shared region base by the platform configuration */
extern telem_ring_t *const telemetry_ring;

extern void hyp_ring_doorbell(void);          /* placeholder: notify P1 through the hypervisor */

int telem_push(const telem_t *t)
{
    uint32_t head = atomic_load_explicit(&telemetry_ring->head, memory_order_relaxed);
    uint32_t tail = atomic_load_explicit(&telemetry_ring->tail, memory_order_acquire);

    if ((head - tail) >= RING_SLOTS) {
        return -1;                            /* full: drop; the control loop never blocks */
    }
    telemetry_ring->slot[head & (RING_SLOTS - 1u)] = *t;
    atomic_store_explicit(&telemetry_ring->head, head + 1u, memory_order_release);
    hyp_ring_doorbell();
    return 0;
}
```

The consumer in P1 mirrors this logic. In this arrangement the consumer needs write access to the `tail` field, so the shared region requires finer permissions than a flat read-only mapping, for example a separate page for `tail` writable by P1. The earlier read-only schematic is a simplification. A production design must set page-granular permissions to match the actual write ownership of each field.

**Output**

Expected behavior (design intent, to be verified by measurement):

```text
Motion loop (P0, core 0):   period 1 ms, jitter bounded by hardware timer and guest RTOS latency
Gateway crash (P1):         P0 continues running; hypervisor can restart P1
Telemetry ring full:        P0 drops sample, increments a drop counter, never blocks
Illegal P1 access to P0 RAM: stage-2 fault, trapped by the hypervisor
```

**Design Notes**

- **Dedicated core for P0** avoids CPU scheduling interference. Shared caches and memory controllers still couple the partitions, so the motion loop's worst-case execution time must be measured or analyzed with the gateway generating maximum memory traffic. Use cache partitioning or bandwidth regulation where the hardware supports it.
- **Pass-through devices with an IOMMU** keep each partition's DMA confined to its own memory.
- **Hypervisor monitoring** should include a watchdog on P0 that forces a safe output state if the motion loop stops, independent of P1's health.
- **Boot and update paths** deserve the same isolation: use secure boot for hypervisor and partition images, and update partitions independently.
- Real products differ in configuration syntax, supported guests, and available hardware features, so treat the listings above as schematic.

### Security Considerations

- A smaller TCB reduces the attack surface that must be hardened and reviewed. A flaw in the hypervisor or microkernel compromises every component above it, so these layers deserve the strongest assurance effort.
- **Side channels**: partitions sharing caches, branch predictors, or memory controllers can leak information or interfere in timing. Mitigations include core and cache partitioning and disabling simultaneous multithreading where relevant. Effectiveness depends on the hardware, and microarchitectural vulnerabilities continue to be discovered.
- **Driver isolation**: user-space drivers (microkernel) and IOMMU-confined pass-through devices (hypervisor) limit what a compromised driver can reach. Monolithic kernels need other controls such as module signing, mandatory access control, and minimal driver sets.
- **Secure boot and attestation** establish that the kernel or hypervisor image is the intended one, which supports both safety and security objectives.

### Verification, Certification, and Measurement

| Activity | Notes |
| --- | --- |
| Kernel latency measurement | Use tools such as `cyclictest` on Linux, or external GPIO toggling with a logic analyzer on any platform. Measure under worst-case system load. |
| IPC and context-switch benchmarking | Microkernel IPC and hypervisor trap costs should be measured on the target CPU, with realistic cache states. |
| Interference testing | Run the real-time partition while stressing memory bandwidth and caches in other partitions. |
| Formal verification | Proof of kernel properties (seL4) covers specific configurations and assumptions. System-level safety still depends on correct use. |
| Safety certification | Standards such as IEC 61508 (industrial), ISO 26262 (automotive), DO-178C with ARINC 653 (avionics), and IEC 62304 (medical) define evidence requirements. Certified kernels reduce but do not eliminate the integrator's responsibilities. Requirements depend on the applicable standard and risk assessment. |

**Key Points**

- A certified or verified kernel is one component of a safety argument. Application code, configuration, hardware, and integration all need their own evidence.
- Timing guarantees must be validated end to end, including interrupt routing, hypervisor overhead, and shared-hardware interference.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Equating "microkernel" with "real-time" | Assumes timing guarantees that depend on the scheduler, IPC design, and drivers | Verify scheduling policy, IPC priority handling, and measured latencies |
| Ignoring IPC cost in a microkernel design | Chatty server chains inflate latency | Reduce hop counts, batch requests, use shared memory for bulk data |
| Running a hard real-time task inside a non-RT Linux guest | Deadline misses due to guest kernel latency | Place hard real-time work in an RTOS partition or use PREEMPT_RT with measurement |
| Oversubscribing vCPUs for real-time guests | Unbounded scheduling delay from other VMs | Pin vCPUs to dedicated cores |
| Pass-through device without an IOMMU | DMA can corrupt other partitions | Enable and configure the IOMMU or System MMU for every DMA-capable device |
| Assuming VM isolation covers timing | Shared caches and memory controllers still cause interference | Cache partitioning, bandwidth regulation, worst-case testing |
| Putting a safety function in the same partition as a general-purpose OS | Large TCB and fault propagation | Separate partitions by criticality |
| Treating the hypervisor as invulnerable | Single point of failure | Keep it minimal, assure it, and monitor it independently |
| Loading unreviewed kernel modules in a monolithic RTOS system | Long interrupt-disabled sections or crashes | Audit drivers; restrict modules; test worst-case latency |
| Comparing architectures by micro-benchmarks only | Misleading conclusions for the real workload | Benchmark representative end-to-end paths |
| Mixing up classification labels (Type 1 vs Type 2, hybrid kernels) | Wrong assumptions about the timing path | Examine the actual software layering on the target |
| Assuming proofs transfer to any build | False assurance | Check the proven configuration, assumptions, and version |

**Conclusion**

Monolithic, microkernel, and hypervisor architectures represent different placements of the privilege boundary and the isolation boundary. Monolithic kernels give low internal overhead and the richest ecosystem, but large privileged code complicates timing analysis and fault containment (unless the kernel is a compact RTOS). Microkernels shrink the trusted code base and contain faults in user-space servers, at the cost of IPC overhead that must be bounded and budgeted. Hypervisors partition whole operating systems, which allows real-time, safety, and general-purpose software to share one platform, provided that cores, memory, devices, and shared hardware resources are partitioned and verified. In practice, CPS and Industry 4.0 products combine these approaches: a compact RTOS on microcontrollers, a certified microkernel or separation kernel for safety functions, and a hypervisor consolidating control with Linux-based connectivity. The decision rests on the criticality of each function, the available hardware isolation features, the required certification evidence, and end-to-end measurements on the target.

**Related Topics**

- Separation kernels and the MILS architecture in depth
- seL4 capabilities, CAmkES, and mixed-criticality scheduling
- ARINC 653 partition scheduling and health monitoring
- Static-partitioning hypervisors: Jailhouse, Bao, and Xen on Arm
- Virtio and inter-VM communication design
- IOMMU and System MMU configuration for DMA isolation
- Cache partitioning and memory-bandwidth regulation (Arm MPAM, Intel RDT)
- Linux PREEMPT_RT tuning, `SCHED_DEADLINE`, and dual-kernel Xenomai
- Armv8-R virtualization for MMU-less real-time systems
- Mixed-criticality scheduling theory
- Containers and cgroups for real-time edge workloads
- Secure boot, remote attestation, and trusted execution environments
- Functional safety certification for operating systems and hypervisors