## Soft PLCs and Virtual PLCs


### Introduction and Scope

A **hardware PLC** is a purpose-built controller with proprietary firmware, a dedicated real-time operating system, and a backplane or fieldbus for I/O. A **soft PLC** moves the control runtime onto a general-purpose computing platform, usually an industrial PC, which runs it as software alongside an operating system. A **virtual PLC (vPLC)** goes a step further. The soft PLC runtime executes inside a virtual machine or a container on shared infrastructure, such as an edge server, a plant data center, or a private cloud. It is managed with IT tooling and is decoupled from both the physical controller and the physical I/O.

Two baseline concepts are used throughout:

- **Scan cycle (cyclic execution):** The runtime periodically samples inputs, executes the user program, and writes outputs. Its period $T_{cyc}$ is set by a task configuration.
- **IEC 61131-3 execution model:** A configuration contains resources. Each resource contains tasks and programs. A runtime instance typically hosts one resource. A virtual PLC is the same model packaged as a deployable, instantiable unit.

**Key Points**

- The IEC 61131-3 languages (LD, FBD, ST, SFC) are unchanged. What changes is the execution platform, the I/O path, the failure model, the operating model, and the attack surface.
- Determinism is the central engineering challenge. Real-time behavior must be designed, tuned, and measured. It does not come automatically from virtualization.
- Product capabilities, supported hardware, real-time figures, and certification status change between releases. Verify them against the vendor documentation for the exact version in use.

---

### Taxonomy and Terminology

| Term | Definition | Typical host | Typical use |
| --- | --- | --- | --- |
| Hardware PLC | Dedicated controller with proprietary firmware | Controller CPU module | General machine and process control |
| Soft PLC (software controller) | Runtime installed on a PC-class device and bound to it | Industrial PC with real-time OS or extension | Machine control, motion, PC-based control |
| Virtual PLC (vPLC) | Soft PLC packaged for VMs or containers, orchestrated as a fleet | Edge server, hypervisor host, Kubernetes node | Consolidated, scalable, software-defined automation |
| Simulated or emulated PLC | Engineering-side tool that mimics a controller for testing | Engineer's PC | Logic testing, training, virtual commissioning |
| Hypervisor-partitioned controller | Real-time partition and general-purpose partition on one device | Multi-core SoC or IPC | Combined control and HMI or analytics on one box |

A simulator is not a production vPLC. It may not meet determinism, security, or certification requirements, and it may differ from the real firmware in subtle ways. A vPLC runtime is the same runtime software that is deployed in production, which makes it a more faithful test target when the runtime is shared.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 350" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Hard, Soft, and Virtual PLC Stacks (svg_diagram)</title>
<rect x="0" y="0" width="900" height="350" fill="#ffffff" stroke="#cccccc" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Hard, Soft, and Virtual PLC Stacks (svg_diagram)</text>
<text x="150" y="50" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Hardware PLC</text>
<text x="450" y="50" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Soft PLC</text>
<text x="750" y="50" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Virtual PLC</text>
<rect x="20" y="60" width="260" height="44" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="150" y="79" text-anchor="middle" font-size="11" fill="#111111">IEC 61131-3 application</text>
<text x="150" y="94" text-anchor="middle" font-size="11" fill="#111111">one application per controller</text>
<rect x="20" y="112" width="260" height="44" rx="6" fill="#e6f4f2" stroke="#0f766e" />
<text x="150" y="131" text-anchor="middle" font-size="11" fill="#111111">Proprietary firmware runtime</text>
<text x="150" y="146" text-anchor="middle" font-size="11" fill="#111111">fixed by the vendor</text>
<rect x="20" y="164" width="260" height="44" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="150" y="183" text-anchor="middle" font-size="11" fill="#111111">Embedded RTOS</text>
<text x="150" y="198" text-anchor="middle" font-size="11" fill="#111111">closed, tightly coupled to firmware</text>
<rect x="20" y="216" width="260" height="44" rx="6" fill="#e6f4f2" stroke="#0f766e" />
<text x="150" y="235" text-anchor="middle" font-size="11" fill="#111111">Dedicated controller hardware</text>
<text x="150" y="250" text-anchor="middle" font-size="11" fill="#111111">CPU module, memory, battery or NVRAM</text>
<rect x="20" y="268" width="260" height="44" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="150" y="287" text-anchor="middle" font-size="11" fill="#111111">Backplane I/O and fieldbus</text>
<text x="150" y="302" text-anchor="middle" font-size="11" fill="#111111">local and remote modules</text>
<rect x="320" y="60" width="260" height="44" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="450" y="79" text-anchor="middle" font-size="11" fill="#111111">IEC 61131-3 application</text>
<text x="450" y="94" text-anchor="middle" font-size="11" fill="#111111">one or few per device</text>
<rect x="320" y="112" width="260" height="44" rx="6" fill="#e6f4f2" stroke="#0f766e" />
<text x="450" y="131" text-anchor="middle" font-size="11" fill="#111111">Soft PLC runtime</text>
<text x="450" y="146" text-anchor="middle" font-size="11" fill="#111111">installed as software on the OS</text>
<rect x="320" y="164" width="260" height="44" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="450" y="183" text-anchor="middle" font-size="11" fill="#111111">Real-time OS or real-time extension</text>
<text x="450" y="198" text-anchor="middle" font-size="11" fill="#111111">Linux PREEMPT_RT, RTOS, Windows RT</text>
<rect x="320" y="216" width="260" height="44" rx="6" fill="#e6f4f2" stroke="#0f766e" />
<text x="450" y="235" text-anchor="middle" font-size="11" fill="#111111">Industrial PC or embedded PC</text>
<text x="450" y="250" text-anchor="middle" font-size="11" fill="#111111">x86 or ARM, bound to this device</text>
<rect x="320" y="268" width="260" height="44" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="450" y="287" text-anchor="middle" font-size="11" fill="#111111">Local I/O cards and fieldbus master</text>
<text x="450" y="302" text-anchor="middle" font-size="11" fill="#111111">EtherCAT, PROFINET, CAN, serial</text>
<rect x="620" y="60" width="260" height="44" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="750" y="79" text-anchor="middle" font-size="11" fill="#111111">IEC 61131-3 applications</text>
<text x="750" y="94" text-anchor="middle" font-size="11" fill="#111111">many instances, one per line or cell</text>
<rect x="620" y="112" width="260" height="44" rx="6" fill="#e6f4f2" stroke="#0f766e" />
<text x="750" y="131" text-anchor="middle" font-size="11" fill="#111111">Runtime image in container or VM</text>
<text x="750" y="146" text-anchor="middle" font-size="11" fill="#111111">versioned, signed, redeployable</text>
<rect x="620" y="164" width="260" height="44" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="750" y="183" text-anchor="middle" font-size="11" fill="#111111">RT host OS, hypervisor or container engine</text>
<text x="750" y="198" text-anchor="middle" font-size="11" fill="#111111">plus orchestrator and fleet management</text>
<rect x="620" y="216" width="260" height="44" rx="6" fill="#e6f4f2" stroke="#0f766e" />
<text x="750" y="235" text-anchor="middle" font-size="11" fill="#111111">Shared edge server or data center</text>
<text x="750" y="250" text-anchor="middle" font-size="11" fill="#111111">hardware independent, pooled resources</text>
<rect x="620" y="268" width="260" height="44" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="750" y="287" text-anchor="middle" font-size="11" fill="#111111">Remote I/O over deterministic Ethernet</text>
<text x="750" y="302" text-anchor="middle" font-size="11" fill="#111111">TSN, EtherCAT, PROFINET, OPC UA FX</text>
<text x="450" y="337" text-anchor="middle" font-size="10" fill="#333333">Coupling to hardware decreases from left to right. Operational complexity and IT skill requirements increase.</text>
</svg>

---

### Reference Architecture

A vPLC deployment has six layers. Each one must be specified, because a weakness in any layer limits the determinism of the whole stack.

```mermaid
flowchart TB
    subgraph IT["IT and cloud layer"]
        MES["MES, SCADA, historian"]
        CLOUD["Cloud analytics and fleet dashboards"]
    end
    subgraph MGMT["Management plane"]
        ORCH["Orchestrator: Kubernetes, edge management, vendor server"]
        REG["Signed image registry and Git repository"]
        ENG["Engineering tools: IDE and CI"]
    end
    subgraph HOST["Edge server: real-time host"]
        OS["RT Linux or hypervisor, isolated cores, tuned firmware"]
        subgraph INST["PLC instances"]
            P1["vPLC A"]
            P2["vPLC B"]
            P3["vPLC C"]
        end
        SIDE["Non-RT workloads: AI inference, gateways, HMI"]
    end
    subgraph NET["Deterministic network"]
        TSN["TSN or real-time Ethernet switches, PTP time"]
    end
    subgraph FIELD["Field layer"]
        RIO1["Remote I/O and drives"]
        RIO2["Safety I/O"]
        DEV["Sensors, actuators"]
    end
    ENG --> REG
    REG --> ORCH
    ORCH --> HOST
    P1 --> TSN
    P2 --> TSN
    P3 --> TSN
    TSN --> RIO1
    TSN --> RIO2
    RIO1 --> DEV
    RIO2 --> DEV
    HOST -->|"OPC UA, MQTT"| MES
    MES --> CLOUD
```

| Layer | Responsibility | Key design question |
| --- | --- | --- |
| Hardware | CPU cores, caches, NICs, clocks | Are there hardware-assisted isolation and time features, such as cache partitioning and TSN-capable NICs? |
| Host OS or hypervisor | Scheduling, interrupt routing, isolation | Is the kernel preemptible, and are cores isolated for real-time work? |
| Virtualization | Container or VM encapsulation | Is overhead bounded and measured? |
| PLC runtime | Task scheduler, I/O drivers, fieldbus stack | Which runtime, which version, and which fieldbus masters are supported in this packaging? |
| Network | Transport of cyclic I/O and sync | Is latency bounded, and is time synchronized? |
| Management | Deployment, updates, monitoring, backup | Who owns it, and how are changes controlled? |

---

### Execution Platforms and Virtualization Options

#### Operating System Options

| Option | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Linux with PREEMPT_RT | Fully preemptible kernel, threaded interrupts, real-time priorities | Open, widely supported, container-friendly | Needs careful tuning. Driver quality affects latency |
| Linux with a co-kernel | Separate real-time core alongside Linux | Very low latency | Less common, with a more specialized toolchain |
| Real-time extension on Windows | Real-time subsystem runs beside Windows | Familiar IT environment | Dependency on the vendor extension and host patch cycle |
| FreeBSD-based real-time OS | Vendor-curated BSD distribution | Hardened, small | Smaller ecosystem |
| Commercial RTOS | Purpose-built scheduler | Strong determinism | Less alignment with IT tooling |

Standard Linux can be adapted for real-time use with the PREEMPT_RT patch set. Practitioners generally place a real-time operating system under the PLC runtime in virtual PLC stacks. [automation](https://www.automation.com/article/taking-a-look-at-the-virtual-plc-technology-stack)

#### Virtualization Models

| Model | Isolation | Overhead | Determinism | Notes |
| --- | --- | --- | --- | --- |
| Container on RT host | Process-level (namespaces, cgroups) | Very low | High if cores and interrupts are isolated | Shares the host kernel. A host kernel fault affects all instances |
| Full VM (type 1 hypervisor) | Strong (separate kernel) | Low to moderate | Medium to high with pinned vCPUs and passthrough | Separate guest kernel per instance. Needs a real-time-aware hypervisor configuration |
| Static partitioning hypervisor | Hardware-enforced partitions | Very low | Very high | Used for mixed-criticality devices. A real-time partition can run next to a general-purpose Linux partition |
| Bare-metal soft PLC | None | None | Highest | No consolidation benefit |

Some vendors offer partitioning on embedded SoCs. In one such design, the Jailhouse hypervisor divides hardware resources so that a real-time OS such as FreeRTOS or Zephyr runs concurrently with a feature-rich Linux with minimal performance impact. [promwad](https://promwad.com/industries/industrial/virtual-plc-solution)

**Key Points**

- Containers have the lowest overhead but share one kernel. VMs have stronger fault isolation but add an interrupt and timer virtualization path.
- Live migration, snapshotting, memory ballooning, and CPU overcommit are standard IT features that must be disabled or constrained for real-time PLC guests.
- Mixed-criticality consolidation (PLC next to AI inference or HMI) needs hardware or software mechanisms to prevent interference. One CODESYS reference demonstration uses a Red Hat real-time kernel and Intel cache allocation features so that AI workloads run beside PLC containers while the PLCs keep their real-time capability. [codesys](https://codesys.com/products/codesys-runtime/vplc-demo.html)

---

### Real-Time Fundamentals

#### Timing Model

For a periodic task with period $T$, release times are $r_k = r_0 + kT$. The task starts executing at $s_k$ and completes at $f_k$. Then:

$$j_k = s_k - r_k \qquad R_k = f_k - r_k = j_k + C_k$$

where $j_k$ is the scheduling jitter (wake-up latency), $C_k$ is the execution time, and $R_k$ is the response time. The task meets its deadline $D \le T$ if:

$$\max_k R_k = J_{max} + C_{max} \le D$$

The worst-case jitter is the sum of several components:

$$J_{max} \approx J_{timer} + J_{irq} + J_{sched} + J_{virt} + J_{cache} + J_{hw}$$

These terms are timer resolution and interrupt latency, interrupt storms, scheduler preemption, virtualization overhead (VM exits and virtual timer paths), cache and memory-bus interference, and hardware effects (SMIs, power-state transitions). The values depend on hardware, firmware, and kernel version.

#### End-to-End Loop Latency

With remote I/O, the control loop includes the network and the I/O device's own cycle. A conservative worst-case input-to-output latency is:

$$T_{loop,max} \approx T_{io} + L_{in} + T_{cyc} + J_{max} + C_{max} + L_{out} + T_{io}$$

The first $T_{io}$ is the wait for the remote input sample. $L_{in}$ is the network transit to the controller. $T_{cyc}$ is the wait for the next task start. $L_{out}$ is the transit back. The last $T_{io}$ is the wait for the remote output update. This is a simplified model. Isochronous modes, time-aware scheduling, and shared-cycle designs can reduce these terms.

**Example**: With $T_{io}=1\ \text{ms}$, $L_{in}=0.1\ \text{ms}$, $T_{cyc}=2\ \text{ms}$, $J_{max}=0.15\ \text{ms}$, $C_{max}=0.4\ \text{ms}$, and $L_{out}=0.1\ \text{ms}$:

$$T_{loop,max} \approx 1 + 0.1 + 2 + 0.15 + 0.4 + 0.1 + 1 = 4.75\ \text{ms}$$

#### Sources of Jitter and Mitigations

| Source | Symptom | Mitigation |
| --- | --- | --- |
| Shared interrupts | Latency spikes during network or disk activity | Route non-real-time interrupts to housekeeping cores (IRQ affinity) |
| Timer tick and RCU callbacks | Periodic small stalls | Tickless isolated cores, RCU callback offloading |
| CPU power states and frequency scaling | Wake-up latency, variable speed | Limit C-states, use a fixed-performance governor |
| SMT sibling interference | Execution time variance | Disable SMT or leave siblings idle on real-time cores |
| Cache and memory-bandwidth contention | Execution time variance when neighbors are busy | Cache partitioning and memory-bandwidth allocation where supported, plus core isolation |
| NUMA remote access | Higher memory latency | Keep the instance's cores, memory, and NIC on one NUMA node |
| Page faults | Occasional large stalls | Lock memory, pre-fault stacks and heaps |
| Firmware events (SMIs) | Unexplained latency spikes in the hundreds of microseconds | Choose platforms with tuned firmware, and test for them |
| Virtualization exits | Added timer and interrupt latency | Pin vCPUs, use passthrough or SR-IOV for NICs, tune the hypervisor |

#### Host Tuning Example (Linux)

**Example**

```text
# /etc/default/grub (excerpt). Isolate cores 2-5 for real-time work, run housekeeping on cores 0-1
GRUB_CMDLINE_LINUX="isolcpus=2-5 nohz_full=2-5 rcu_nocbs=2-5 irqaffinity=0,1 \
  processor.max_cstate=1 intel_idle.max_cstate=1"
```

Parameter names, availability, and semantics depend on the kernel version and CPU vendor. Verify them in the kernel documentation for the deployed version.

#### Minimal Cyclic Task

A soft PLC runtime is, at its core, a periodic real-time thread. The following C sketch shows the essential mechanisms: a fixed-priority real-time policy, locked memory, core pinning, and an absolute-time sleep to avoid cumulative drift.

**Example**

```c
#define _GNU_SOURCE
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <time.h>
#include <sys/mman.h>

#define PERIOD_NS 1000000L   /* 1 ms nominal cycle */
#define N_CYCLES  60000      /* 60 s run */
#define RT_CPU    3          /* an isolated core */

static void ts_add_ns(struct timespec *t, long ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) { t->tv_nsec -= 1000000000L; t->tv_sec++; }
}
static int64_t ts_diff_ns(const struct timespec *a, const struct timespec *b) {
    return (int64_t)(a->tv_sec - b->tv_sec) * 1000000000LL + (a->tv_nsec - b->tv_nsec);
}
static void plc_scan(void) { /* read inputs -> execute program -> write outputs */ }

int main(void) {
    cpu_set_t set; CPU_ZERO(&set); CPU_SET(RT_CPU, &set);
    if (sched_setaffinity(0, sizeof(set), &set)) { perror("affinity"); return 1; }
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp)) { perror("sched_setscheduler"); return 1; }
    if (mlockall(MCL_CURRENT | MCL_FUTURE)) { perror("mlockall"); return 1; }

    struct timespec next, now;
    int64_t max_jitter = 0;
    clock_gettime(CLOCK_MONOTONIC, &next);
    for (int k = 0; k < N_CYCLES; k++) {
        ts_add_ns(&next, PERIOD_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        clock_gettime(CLOCK_MONOTONIC, &now);
        int64_t jitter = ts_diff_ns(&now, &next);     /* wake-up latency */
        if (jitter > max_jitter) max_jitter = jitter;
        plc_scan();
    }
    printf("cycles=%d max_wakeup_latency_us=%.1f\n", N_CYCLES, max_jitter / 1000.0);
    return 0;
}
```

**Output**

An illustrative result, not a measurement. Actual values depend on hardware, firmware, kernel, and load:

```text
cycles=60000 max_wakeup_latency_us=41.0
```

#### Latency Qualification

A short test does not characterize the tail of the latency distribution. If no deadline miss occurs in $n$ independent cycles, the approximate 95 percent upper confidence bound on the per-cycle miss probability is given by the "rule of three":

$$p_{miss} \lesssim \frac{3}{n}$$

**Example**: A 1 ms cycle observed for 24 hours without a miss has $n = 86.4 \times 10^{6}$ cycles, so $p_{miss} \lesssim 3.5 \times 10^{-8}$. That is up to about three misses per day at the bound. Systems with strict miss limits therefore need much longer or accelerated testing. Cycles may be correlated, so treat this as a rough guide. [Inference]

A standard approach combines a stress test (concurrent CPU, network, and disk load on the non-real-time cores) with a latency histogram tool, run for hours to days.

```text
# Illustrative: run a latency test on isolated cores 2-5 while the host is under load
cyclictest -m -a 2-5 -t 4 -n -p 90 -i 1000 -D 1h -h 200 -q
```

**Key Points**

- Report maximum latency and high percentiles, not the average. Control loops fail on the worst case.
- Measure inside the final production configuration (host, firmware, instance count, co-located workloads). A result from an idle lab host is not transferable.
- Re-run qualification after any change to firmware, kernel, hypervisor, or runtime version.

---

### I/O Connectivity and Deterministic Networking

A vPLC has no backplane. All I/O arrives over Ethernet from remote I/O, drives, and smart devices, or from a fieldbus master hosted on the same machine.

#### Connectivity Options

| Option | Description | Considerations |
| --- | --- | --- |
| Remote I/O via PROFINET, EtherNet/IP, or EtherCAT | Standard industrial protocols over Ethernet | Real-time frame handling and NIC access from within the container or VM |
| Dedicated NIC passed through to the instance | Direct device assignment, or SR-IOV virtual function | Low latency, but less flexible migration |
| Bridged or macvlan virtual NIC | Software switching | Easy to deploy, but adds latency and jitter |
| Local fieldbus master card (PCIe) | Hardware master on the host | Predictable, but ties the instance to that host |
| OPC UA FX or OPC UA Pub/Sub over TSN | Vendor-neutral controller-to-controller and controller-to-device communication | Emerging, with a maturity that varies by vendor [verify] |
| Gateway to legacy buses | Protocol converters | Added latency and an extra failure point |

Isochronous or hardware-assisted modes in some protocols (for example IRT in PROFINET) depend on dedicated hardware in the controller and cannot be assumed to be available to a virtualized runtime. Check the vendor's supported real-time classes and cycle times for each hosting model.

#### Time-Sensitive Networking (TSN)

TSN is a set of IEEE 802.1 standards that add bounded latency to standard Ethernet: time synchronization (IEEE 802.1AS), scheduled traffic (802.1Qbv time-aware shaper), and frame preemption (802.1Qbu with 802.3br). The IEC/IEEE 60802 profile defines a TSN profile for industrial automation.

Serialization delay of a frame of $L$ bytes on a link of rate $R$ is:

$$t_{tx} = \frac{8L}{R}$$

**Example**: A maximum-size Ethernet frame occupies about 1542 bytes on the wire (1522 bytes of frame, 8 bytes of preamble, 12 bytes of inter-frame gap). On a 100 Mbit/s link:

$$t_{tx} = \frac{8 \times 1542}{100 \times 10^{6}} \approx 123\ \mu\text{s}$$

On a 1 Gbit/s link it is about 12.3 µs. Without preemption or scheduled gates, a real-time frame can wait this long behind a non-real-time frame already in transmission. This is one reason real-time and best-effort traffic should be separated or shaped.

#### Propagation and Remote Placement

Propagation in optical fiber is about $v \approx 2 \times 10^{8}\ \text{m/s}$, so:

$$t_{prop} = \frac{d}{v}$$

A distance of 1000 km contributes about 5 ms one way, and about 10 ms round trip, before any switching, queuing, or WAN variability. Hosting a vPLC across a wide-area link is therefore limited to slow processes. Hard real-time loops need the controller near the process, typically at the machine, line, or plant edge.

#### Time Synchronization

A vPLC fleet depends on a common time base for timestamps, coordinated motion, and event correlation.

- **PTP (IEEE 1588, with the 802.1AS profile for TSN):** Sub-microsecond accuracy is possible with hardware timestamping in the NIC.
- **NTP:** Millisecond-class accuracy on a quiet network. Suitable for logging and non-real-time functions.
- In Linux hosts, `ptp4l` synchronizes the NIC's hardware clock and `phc2sys` steers the system clock. Containers share the host clock, while VMs need a virtual clock mechanism or their own PTP client. Verify behavior per platform.

---

### Vendor and Open-Source Landscape

Product naming, packaging, and capabilities evolve quickly. The following summary reflects documentation reviewed at the time of writing. Verify details for the exact release.

- **Siemens SIMATIC S7-1500V.** Introduced in 2023, it is an entirely virtual controller modeled on the S7-1500 in function and operation, independent of specific hardware, run on machines with the Industrial Edge runtime, centrally updated through Industrial Edge Management, and compatible with TIA Portal projects. A separate S7-1500 Software Controller runs on supported industrial PCs [Unverified: supported host systems depend on version]. [siemens](https://news.siemens.com/de-de/new-simatic-s7-1500-virtual-plc-vplc-industrial-edge/)
- **CODESYS Virtual Control SL.** The runtime can be installed on any architecture that supports containers or hypervisors and VMs, and can be instantiated as often as needed. The Linux variant uses Docker or Podman container technology, with a deploy tool to transfer images and manage instances. Orchestration is possible through Kubernetes or OpenShift, or through the vendor's Automation Server. A safety-certified variant (Virtual Safe Control SL) has been announced, so verify its current certification scope. One vendor-reported early system had a plant-level IT server with 128 cores replacing 32 conventional controllers and serving 320 bus nodes under real-time conditions. This is a vendor-reported result. [CODESYS Virtual Control SL +2](https://codesys.com/products/codesys-runtime/codesys-virtual-control-sl.html)
- **Phoenix Contact Virtual PLCnext Control.** Announced in September 2026, it decouples automation from dedicated hardware, supports the IEC 61131-3 languages plus C++ and C#, and can run multiple virtual control instances in parallel on shared infrastructure, from devices to data centers. [phoenixcontact](https://www.phoenixcontact.com/en-pc/events-and-news/news/virtual-plc-next-control-brings-software-defined-automation-to-industrial-applications)
- **Rockwell Automation.** FactoryTalk Logix Echo is an emulation platform. Version 2 offers more than 20 variants of the ControlLogix 5580 platform, GuardLogix catalogs for safety tasks, and multiple chassis per license. It is positioned for testing and virtual commissioning. SoftLogix is a legacy soft controller family, and Rockwell now recommends ControlLogix, including in-chassis compute modules, in its place. Verify whether any production virtualization offering exists in the target release. [arcweb](https://www.arcweb.com/node/131971)[rockwellautomation](https://www.rockwellautomation.com/en-id/products/hardware/programmable-controllers/softlogix-controllers.html)
- **Beckhoff TwinCAT.** A PC-based runtime on Windows with a real-time kernel, or on TwinCAT/BSD. Support for hosting under hypervisors and the associated real-time guarantees depend on the product version and a vendor support matrix [verify].
- **Bosch Rexroth ctrlX CORE.** Linux-based ctrlX OS with an app-based architecture. A virtual variant exists for development and testing. Its suitability for production hosting needs vendor confirmation [Unverified].
- **Schneider Electric EcoStruxure Automation Expert.** Software-defined automation based on IEC 61499 with software-based controller runtimes [Unverified: current product naming and packaging].
- **Third-party orchestration.** Software Defined Automation describes cloud-style management of existing PLCs, Git-based version control of PLC code, and virtualization of PLCs on edge servers. A published test used an ESXi hypervisor, a Debian guest, a CODESYS runtime, and EtherCAT, and concluded that virtual PLCs can serve factory automation tasks that tolerate response times of roughly 5 to 10 ms. That study used older software versions, and current stacks may behave differently. [drivesncontrols](https://drivesncontrols.com/virtual-plcs-will-turn-factories-into-software-systems/)[softwaredefinedautomation](https://www.softwaredefinedautomation.io/sda-old/resources/blog/dear-vplc-how-real-time-are-you/)
- **OpenPLC (open source).** An open IEC 61131-3 runtime for single-board computers and PCs. It is well suited to education and prototyping. It does not come with industrial certification or vendor support.

| Aspect | Hardware PLC | Soft PLC on IPC | Virtual PLC |
| --- | --- | --- | --- |
| Scaling model | Add a controller | Add an IPC | Add instances, add hosts |
| Typical cycle time | Down to sub-millisecond | Sub-millisecond to milliseconds | Milliseconds typical, lower with tuning [measure] |
| Hardware dependency | High | Medium | Low |
| Update model | Firmware download per device | Software update per PC | Centrally managed image rollout |
| Failure blast radius | One controller | One PC | Potentially many instances per host |
| Required skills | Automation | Automation and PC | Automation, IT, networking, security |
| Safety certification | Mature | Available for specific platforms | Emerging, verify per product |

---

### Programming Model Considerations

IEC 61131-3 code is largely portable in principle. In practice, a move to a vPLC changes several runtime assumptions.

| Topic | Hardware PLC | Virtual PLC |
| --- | --- | --- |
| Retentive data | Battery-backed RAM or non-volatile memory | Files or volumes on persistent storage. Write frequency and storage wear matter |
| Power loss | Controller loses power with the machine | Host may stay up while I/O network drops, or vice versa. UPS and shutdown handling are needed |
| Start-up order | Controller and I/O power up together | I/O devices may be online before the instance. Define start-up synchronization |
| I/O image update | Hardware-defined | Network-defined, with possible partial updates when links drop |
| Task watchdog | Firmware-enforced | Runtime-enforced. Host-level stalls can also trigger it |
| Time source | Local clock | Host clock, PTP, or NTP. Clock steps can break timers |
| Debugging | Dedicated online connection | Network connection to the instance. Access control matters |

**Example**: A portable function block can monitor the cycle regularity of a task. The platform-specific part (reading a monotonic nanosecond time) is isolated in a caller-supplied input.

```pascal
FUNCTION_BLOCK FB_CycleJitterMonitor
VAR_INPUT
    ulNowNs    : ULINT;   // monotonic timestamp in ns, supplied by a platform-specific wrapper
    ulPeriodNs : ULINT;   // nominal task period in ns
    ulLimitNs  : ULINT;   // alarm threshold for the absolute period error
    xReset     : BOOL;
END_VAR
VAR_OUTPUT
    liMaxErrNs : LINT;    // largest absolute period error observed
    diOverruns : DINT;    // count of cycles exceeding the limit
    xAlarm     : BOOL;
END_VAR
VAR
    ulPrev     : ULINT;
    xFirst     : BOOL := TRUE;
    liErr      : LINT;
END_VAR

IF xReset THEN
    liMaxErrNs := 0;
    diOverruns := 0;
    xAlarm := FALSE;
    xFirst := TRUE;
END_IF

IF xFirst THEN
    xFirst := FALSE;
ELSE
    liErr := ULINT_TO_LINT(ulNowNs - ulPrev) - ULINT_TO_LINT(ulPeriodNs);
    IF liErr < 0 THEN
        liErr := -liErr;
    END_IF
    IF liErr > liMaxErrNs THEN
        liMaxErrNs := liErr;
    END_IF
    IF liErr > ULINT_TO_LINT(ulLimitNs) THEN
        diOverruns := diOverruns + 1;
        xAlarm := TRUE;
    END_IF
END_IF
ulPrev := ulNowNs;
```

The application measures its own execution regularity, but this does not capture jitter that occurs before the task starts if the timestamp is taken inside the task. Combine it with host-level latency measurement. Expose the outputs through OPC UA for fleet monitoring.

---

### Deployment and Orchestration

#### Container Deployment Example

**Example**

```bash
# Illustrative only. Image name, mount paths, and required capabilities are vendor-specific.
docker run -d --name vplc-line1 \
  --cpuset-cpus="2,3" \
  --cap-add=SYS_NICE --cap-add=IPC_LOCK \
  --ulimit rtprio=95 --ulimit memlock=-1 \
  --network plc_macvlan --ip 192.168.10.21 \
  --read-only --tmpfs /tmp \
  -v vplc1-retain:/var/lib/plc \
  registry.example.com/plc/runtime:1.4.2
```

Granting real-time scheduling to a container depends on the kernel configuration, the container runtime, and the cgroup version. Consult the vendor and runtime documentation.

#### Kubernetes Deployment Example

Kubernetes was designed for elastic IT workloads. Using it for control requires constraining its scheduling freedom. A Pod gets exclusive cores only when its CPU and memory requests equal its limits (Guaranteed quality of service), the CPU requests are whole integers, and the kubelet runs the static CPU manager policy.

**Example**

```yaml
# Kubelet configuration on the real-time node (excerpt)
apiVersion: kubelet.config.k8s.io/v1beta1
kind: KubeletConfiguration
cpuManagerPolicy: static
topologyManagerPolicy: single-numa-node
reservedSystemCPUs: "0,1"
```

```yaml
# Secondary network for fieldbus traffic (requires a multi-network CNI such as Multus)
apiVersion: k8s.cni.cncf.io/v1
kind: NetworkAttachmentDefinition
metadata:
  name: plc-fieldbus
spec:
  config: |
    { "cniVersion": "0.3.1", "type": "macvlan", "master": "enp3s0",
      "mode": "bridge", "ipam": { "type": "static" } }
```

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: vplc-line1
  labels: { app: vplc, line: line1 }
  annotations:
    k8s.v1.cni.cncf.io/networks: '[{ "name": "plc-fieldbus", "ips": ["192.168.10.21/24"] }]'
spec:
  nodeSelector:
    node-role.example.com/realtime: "true"
  containers:
  - name: runtime
    image: registry.example.com/plc/runtime:1.4.2   # placeholder image
    securityContext:
      allowPrivilegeEscalation: false
      readOnlyRootFilesystem: true
      capabilities:
        drop: ["ALL"]
        add: ["SYS_NICE", "IPC_LOCK", "NET_RAW"]
    resources:
      requests: { cpu: "2", memory: "1Gi" }
      limits:   { cpu: "2", memory: "1Gi" }
    volumeMounts:
    - { name: retain, mountPath: /var/lib/plc }
  volumes:
  - name: retain
    persistentVolumeClaim: { claimName: vplc-line1-retain }
```

Production designs normally use a StatefulSet for stable identity, add pod anti-affinity to separate redundant partners across nodes, and set disruption budgets so that maintenance does not drain every instance at once. Automatic rescheduling of a failed Pod can restart a controller in an unsafe state if no start-up procedure is defined, so define the restart behavior.

#### Delivery Pipeline

```mermaid
flowchart LR
    A["Commit PLC project to Git"] --> B["Build and static analysis"]
    B --> C["Unit tests on soft PLC runtime"]
    C --> D["Integration test with plant model"]
    D --> E["Package signed runtime image plus application"]
    E --> F["Staging cell with hardware-in-the-loop"]
    F --> G{"Approval gate"}
    G -->|"Approved"| H["Rollout to production instances"]
    G -->|"Rejected"| A
    H --> I["Monitor: latency, health, alarms"]
    I -->|"Regression"| J["Rollback to previous image"]
```

A change to a running vPLC should follow a controlled procedure: a maintenance window or a defined safe state, a verified backup of application and retained data, and a tested rollback path. A rolling update across a fleet is not automatically safe for control, because each instance steers a physical process.

---

### Capacity Planning and Consolidation

#### CPU Utilization

For an instance running tasks with execution times $C_i$ and periods $T_i$, the utilization is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For rate-monotonic scheduling of independent periodic tasks sharing a core, the Liu and Layland sufficient bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

This is about 0.78 for three tasks and approaches 0.69 for many. PLC runtimes have platform-specific scheduling, overheads, and dependencies, so treat it as an estimate.

**Example**: An instance has a fast task $(C,T) = (0.15, 1)$ ms, a medium task $(0.3, 5)$ ms, and a slow task $(1.0, 20)$ ms:

$$U = 0.15 + 0.06 + 0.05 = 0.26$$

On a dedicated core with a utilization target of 0.5, a second similar instance could share the core arithmetically. Sharing increases jitter risk, so many designs dedicate cores to real-time instances and accept lower density.

#### Instance Density

With $N_{core}$ cores reserved for instances and one dedicated core per instance, the maximum number of instances is $N_{inst} = N_{core}$. If instances share cores up to a target utilization $U_{target}$, then:

$$N_{inst} \approx N_{core}\left\lfloor \frac{U_{target}}{U_{inst}} \right\rfloor$$

**Example**: A 16-core host reserves 2 cores for the host and interrupts, leaving 14. With dedicated cores, 14 instances are possible. With $U_{inst}=0.15$ and $U_{target}=0.5$, up to $14 \times 3 = 42$ is arithmetically possible, but shared cores raise latency variance. Memory, NIC capacity, and cache pressure also limit density. Verify by measurement.

Memory sizing follows $M_{total} \approx M_{host} + \sum_i M_i + M_{headroom}$, with no overcommit and memory locked for real-time instances.

#### Network Capacity

Cyclic traffic for one I/O connection with payload $P$ bytes, frame overhead $O$ bytes, and update period $T_{upd}$ requires roughly:

$$B = \frac{8\,(P + O)}{T_{upd}}$$

Summing over all connections gives the load on the host NIC and on the switch uplinks. Include headroom for bursts and for non-real-time traffic on shared links.

---

### Availability, Redundancy, and Failover

Consolidation concentrates risk. A single host failure can stop every instance it carries, so design for failure explicitly.

#### Availability Basics

$$A = \frac{MTBF}{MTBF + MTTR}$$

For a redundant pair with independent failures and ideal failover:

$$A_{pair} = 1 - (1 - A)^{2}$$

**Example**: If one host-and-instance stack has $A = 0.999$, an ideal pair gives $A_{pair} = 1 - 10^{-6} = 0.999999$. Real systems fall short of this because of common-cause failures (shared power, shared network, shared firmware or hypervisor defects, shared software versions) and imperfect failover.

#### Failover Timing

The failover time must be shorter than what the process and the I/O devices tolerate:

$$T_{fo} = N_{miss}\,T_{hb} + T_{promote} + T_{reconnect} < T_{tol}$$

where $T_{hb}$ is the heartbeat period, $N_{miss}$ the number of missed heartbeats before declaring failure, $T_{promote}$ the time to activate the standby, $T_{reconnect}$ the time to re-establish I/O connections, and $T_{tol}$ the shortest of the process tolerance and the I/O watchdog time.

**Example**: With $T_{hb}=2\ \text{ms}$, $N_{miss}=3$, $T_{promote}=4\ \text{ms}$, and $T_{reconnect}=10\ \text{ms}$, then $T_{fo}=20\ \text{ms}$. If the I/O watchdog is $24\ \text{ms}$, the margin is thin. Reconnection often dominates, so check how the protocol stack in use handles controller switchover [vendor dependent].

State replication bandwidth for a hot standby with $S$ bytes of state every $T_{sync}$:

$$B_{sync} = \frac{8\,S}{T_{sync}}$$

**Example**: $S = 4096$ bytes every $10\ \text{ms}$ gives $B_{sync} \approx 3.3\ \text{Mbit/s}$.

```mermaid
sequenceDiagram
    participant PRI as Primary vPLC (Host A)
    participant STB as Standby vPLC (Host B)
    participant IO as Remote I/O
    PRI->>IO: Cyclic outputs
    PRI->>STB: State sync and heartbeat
    Note over PRI: Host A fails
    STB->>STB: Missed heartbeats exceed threshold
    STB->>STB: Promote to active, load last synced state
    STB->>IO: Take over connections, apply outputs
    Note over IO: Outputs held or substituted during the gap
```

**Key Points**

- Place redundant partners on different hosts, on different power feeds, and on separate network paths where possible.
- Define what the I/O does during the switchover gap (hold last value, substitute value, or safe state).
- Test failover under load and with real I/O, not only in a lab.
- Do not rely on generic VM high-availability features (such as automatic restart or live migration) for real-time control without verifying the resulting behavior.

---

### Functional Safety

Safety functions are governed by standards such as IEC 61508, ISO 13849, and IEC 62061. They require certified components and validated programs. The standard control path of a vPLC is not a safety function.

- Safety communication protocols such as PROFIsafe, CIP Safety, and FSoE use a black-channel principle. They can run over standard networks because the safety layer detects corruption, loss, delay, and misrouting.
- A virtual controller can host safety logic only if the runtime, its platform requirements, and its deployment constraints are part of a certified configuration. The certification typically covers specific software versions and constraints on the host, so a safety-rated container does not make an arbitrary host safe. Verify the certificate scope.
- Dedicated safety hardware (safety relays, safety PLCs, safety remote I/O) remains common, with the vPLC reading a status signal.
- Any change to a safety application or its runtime requires the re-validation process defined in the safety plan.

---

### Cybersecurity

Consolidated infrastructure increases both the value and the exposure of the controller. Align the design with IEC 62443 concepts (zones and conduits, security levels, secure development, component requirements).

| Threat or weakness | Control |
| --- | --- |
| Compromise of the host or hypervisor affects all instances | Minimal host OS, hardened configuration, restricted management access, patch process with testing |
| Container escape or privilege misuse | Drop capabilities, read-only root filesystem, no privileged containers, seccomp and mandatory access control profiles |
| Tampered images or application | Signed images and applications, trusted registry, software bills of materials |
| Lateral movement between IT and OT | Zones and conduits, firewalls with allow-lists, separate management and control networks |
| Weak remote access | Multi-factor authentication, role-based access, session logging, jump hosts |
| Secrets in images or configs | Secrets stored in a managed vault, rotated certificates |
| Denial of service on the real-time network | Traffic shaping, ingress filtering, rate limits, TSN stream reservation |
| Orchestrator misconfiguration | Admission policies, change approvals, audit logs |

Patching a shared host affects every instance on it. Plan maintenance windows, drain instances in a controlled way, and test patches against the real-time qualification (a patch can change latency).

---

### Industry 4.0 Integration

A vPLC is easier to integrate with IT systems because it already lives in an IT-style environment.

- **OPC UA** exposes variables, alarms and conditions, methods, and information models. The OPC UA server can run in the same runtime or in a sidecar.
- **MQTT** carries event and telemetry data to brokers, historians, and cloud services, using retained messages for the latest state.
- **Digital twin and virtual commissioning:** The same runtime image runs against a plant model before hardware exists, which closes the gap between simulation and production.
- **Edge analytics and AI:** Inference or anomaly-detection containers run on the same server, subject to strict resource isolation so they cannot disturb control tasks.
- **Fleet operations:** Central dashboards track version, health, jitter, restarts, and licensing across hundreds of instances.
- **Architectural reference models:** The Open Process Automation Standard (O-PAS) aims at interoperable, standards-based distributed control, and NAMUR Open Architecture (NOA) defines a monitoring and optimization side channel that does not affect the core control path. Check the current releases.

**Example**: A health message published by a vPLC fleet agent:

```json
{
  "timestamp": "2026-10-04T10:12:44.200Z",
  "instance": "vplc-line1",
  "host": "edge-srv-03",
  "runtimeVersion": "1.4.2",
  "state": "RUN",
  "taskPeriodUs": 2000,
  "wakeupLatencyUs": { "p99": 18, "p9999": 41, "max": 63 },
  "cycleOverruns": 0,
  "ioConnections": { "configured": 12, "healthy": 12 },
  "ptpOffsetNs": 85,
  "redundancy": { "role": "primary", "partnerReachable": true }
}
```

---

### Use Cases and Selection Criteria

| Use case | Suitability | Notes |
| --- | --- | --- |
| Discrete factory lines with cycle times of roughly 10 ms or more | Good | Common early adopter domain |
| Process control, batch, and utilities | Good | Slow dynamics, strong benefit from central management |
| Building and infrastructure automation | Good | Even remote or cloud-hosted designs are feasible |
| Coordinated motion at 1 to 4 ms | Possible with careful design | Needs a validated stack, deterministic network, and often local placement |
| High-speed motion, sub-millisecond loops | Usually local hardware or drives | Keep fast loops in drives or dedicated controllers |
| Safety-critical functions | Only with certified configurations | Verify the certificate scope |
| Remote or cloud hosting of fast loops | Not suitable | Propagation and WAN variability dominate |

```mermaid
flowchart TD
    S["Candidate control function"] --> Q1{"Cycle time requirement"}
    Q1 -->|"Below 1 ms"| H["Keep on local hardware or in drives"]
    Q1 -->|"1 ms to 10 ms"| Q2{"Qualified RT stack and deterministic network available?"}
    Q1 -->|"Above 10 ms"| Q3{"Need for consolidation, scaling, central management?"}
    Q2 -->|"Yes"| V["Virtual PLC with measured latency evidence"]
    Q2 -->|"No"| SP["Soft PLC on dedicated IPC or hardware PLC"]
    Q3 -->|"Yes"| V
    Q3 -->|"No"| SP
    V --> Q4{"Safety function involved?"}
    Q4 -->|"Yes"| SF["Certified safety platform and validated configuration"]
    Q4 -->|"No"| DONE["Proceed with redundancy and security design"]
```

**Benefits**

- Hardware independence and reduced spare-part variety.
- Consolidation of many controllers on one managed platform.
- Central deployment, versioning, monitoring, and rollback.
- Identical runtime for simulation, test, and production.
- Easier co-location of analytics and data services.

**Costs and risks**

- Real-time engineering effort and continuing qualification.
- Larger blast radius for a single failure.
- IT-OT skills requirements and organizational ownership questions.
- Dependency on network quality for every I/O point.
- Less mature safety certification and fewer proven references in some domains.

---

### Common Pitfalls and Best Practices

**Key Points**

- **Testing on an idle host:** Qualify with the full set of co-located workloads and under stress.
- **Ignoring firmware and power management:** BIOS settings, SMIs, and C-states can dominate worst-case latency.
- **Snapshot restore of a running controller:** Restoring a VM snapshot rewinds the controller state while the physical process continues. This can cause dangerous mismatches. Avoid snapshot-based recovery for live controllers.
- **Live migration and memory ballooning enabled by default:** Disable or restrict them for real-time guests.
- **CPU overcommit:** Pin cores and avoid sharing real-time cores with other workloads.
- **Virtual NIC bottlenecks:** A software bridge in the data path adds jitter. Use passthrough, SR-IOV, or tuned virtual interfaces where required.
- **Licensing and dongles:** Check how runtime licenses bind to hosts, containers, or hardware identifiers, and how they behave during failover.
- **Unplanned restarts by the orchestrator:** Define a safe start-up sequence and restart policies.
- **Unsynchronized clocks:** Event correlation and coordinated functions need a controlled time source.
- **Forgetting retentive storage:** Persist retained data on durable storage and test recovery from host failure.
- **Mixing management and control traffic:** Separate them and shape the traffic.
- **Assuming portability:** Verify libraries, I/O drivers, and timing semantics on the target runtime. Do not rely on language compatibility alone.

**Best practices**

- Treat the host platform as part of the controller. Document it as a controlled configuration (hardware model, firmware, kernel, hypervisor, runtime version).
- Keep real-time fast loops near the process and move slower, aggregate functions to central hosts.
- Define a latency budget, measure it, and monitor it continuously in operation with alarms on high percentiles.
- Use redundancy across failure domains and test failover regularly.
- Manage everything as code (images, configurations, and applications in version control), with signed artifacts and approval gates.
- Start with non-critical functions to build operational experience, then expand.
- Keep a fallback path (such as a spare hardware controller or a previous runtime image) for the first production deployments.

---

### Practice Exercises

1. **Latency budget.** A 2 ms task reads from remote I/O with a 1 ms cycle. The measured worst-case values are network transit 0.12 ms each way, wake-up jitter 0.2 ms, and execution 0.5 ms. Compute $T_{loop,max}$ and identify which terms you would target first to cut it by 25 percent.
2. **Qualification duration.** A 500 µs cycle must have a miss probability below $10^{-9}$ per cycle at 95 percent confidence. How many error-free cycles are required, and how long is the test?
3. **Serialization delay.** Compute the worst-case blocking delay caused by one maximum-size frame on 100 Mbit/s and on 1 Gbit/s links. Explain how frame preemption or scheduled gates change the result.
4. **Density planning.** A host has 24 cores, with 4 reserved for the host. Each instance has tasks $(0.1, 1)$, $(0.4, 5)$, and $(2, 50)$ ms. Compute $U_{inst}$ and the instance count for dedicated cores and for shared cores with $U_{target}=0.4$. Discuss the risks of the shared option.
5. **Failover design.** Choose $T_{hb}$ and $N_{miss}$ for a pair whose I/O watchdog is 40 ms, with $T_{promote}=5\ \text{ms}$ and $T_{reconnect}=12\ \text{ms}$. Justify the margin and describe what happens in the gap.
6. **Availability.** Compute the availability of a pair where each stack has 99.5 percent availability, assuming independence. Then discuss two common-cause failures that would invalidate the assumption.
7. **Host tuning lab.** On a Linux machine with a real-time kernel, reproduce the cyclic-task example with and without core isolation, under a CPU stress workload. Compare latency histograms and explain the differences.
8. **Security review.** Draft a zone-and-conduit diagram for a three-line vPLC deployment with a shared edge server, a management network, and an MES connection. List the controls on each conduit.
9. **Migration plan.** Outline how to migrate a hardware PLC application to a vPLC, including the changes to retentive data handling, start-up order, I/O connectivity, and testing.

---

**Conclusion**

Soft PLCs and virtual PLCs move the control runtime from dedicated hardware to software that can be installed, replicated, and managed like other IT workloads. The IEC 61131-3 application model stays recognizable, but the engineering focus shifts to real-time host tuning, deterministic networking, failure-domain design, security hardening, and lifecycle automation. Virtual PLCs fit best where cycle times of several milliseconds or more are acceptable, where consolidation and central management create real value, and where the surrounding network and platform can be qualified by measurement. Fast loops, safety functions, and sites without IT capability are often better served by local hardware or certified platforms. Because vendors are releasing and revising virtual controller products rapidly, verify capabilities, certification scope, and supported configurations against current documentation before committing to a design.

**Related Topics**

- Real-time Linux (PREEMPT_RT) tuning and latency analysis
- Time-Sensitive Networking (IEEE 802.1AS, 802.1Qbv, IEC/IEEE 60802)
- OPC UA FX and OPC UA Pub/Sub for controller-to-controller communication
- IEC 61499 distributed function block architecture and software-defined automation
- Container orchestration for OT: Kubernetes, edge management systems, GitOps
- Mixed-criticality systems and static partitioning hypervisors
- Virtual commissioning and digital twins for control code
- Redundancy architectures and high availability for control systems
- IEC 62443 zones, conduits, and secure development for control platforms
- Certified virtual safety controllers and the black-channel principle
- Open Process Automation Standard (O-PAS) and NAMUR Open Architecture
- Edge AI co-location with deterministic control workloads