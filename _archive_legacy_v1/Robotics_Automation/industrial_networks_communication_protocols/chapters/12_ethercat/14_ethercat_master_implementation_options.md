## EtherCAT Master Implementation Options


An EtherCAT master (MainDevice) needs no special network hardware, only a standard Ethernet port, because all real-time frame processing is done by the EtherCAT Slave Controllers (ESCs) in the slaves (SubDevices). The master is therefore a **software stack** (occasionally assisted by dedicated hardware) that scans the network, configures slaves, runs the EtherCAT State Machine (ESM), exchanges cyclic process data, handles acyclic mailbox traffic (CoE, FoE, EoE), and manages Distributed Clocks (DC). The choice of master implementation determines achievable cycle time, jitter, feature coverage, licensing, and integration effort. Master requirements are described by the EtherCAT Technology Group (ETG) in ETG.1500 (master classes) and related documents; product capabilities, licences, and versions change over time, so the specifics below should be verified against each vendor's or project's current documentation.

### Refresher: What a Master Must Do

The master is the only node that initiates communication. Its duties fall into these groups:

- **Network access**: transmit and receive raw Ethernet frames with EtherType 0x88A4.
- **Configuration**: scan slaves, assign station addresses, set up SyncManagers and FMMUs, apply startup commands, from an online scan or from an ENI file generated from ESI files.
- **State control**: drive each slave through Init, Pre-Op, Safe-Op, and Op, and handle errors and recovery.
- **Cyclic exchange**: send process data datagrams (typically LRW) each cycle and validate the working counter (WKC).
- **Acyclic services**: mailbox protocols such as CoE SDO access, FoE firmware transfer, EoE tunneling.
- **Synchronization**: measure propagation delays, write offsets, and send drift compensation datagrams (ARMW/FRMW) each cycle for DC.
- **Optional features**: cable redundancy, Hot Connect groups, master redundancy, Safety over EtherCAT (FSoE) transport.

### Architecture Layers of a Master Stack

| Layer | Function |
| --- | --- |
| Application interface | API or fieldbus abstraction used by the PLC runtime, motion control, or user code |
| Process image manager | Maps PDO data to application variables; exposes inputs and outputs |
| Mailbox handler | Queues and dispatches CoE, FoE, EoE, SoE, AoE requests |
| State machine manager | Requests and monitors ESM transitions per slave |
| Configuration engine | Online scan or ENI import; startup commands; SyncManager, FMMU, and DC setup |
| Frame scheduler | Builds datagrams, sets the index (Idx), matches responses, computes expected WKC |
| DC manager | Delay measurement, offset write, drift compensation, master timer control |
| Link layer (driver) | Sends and receives raw Ethernet frames through a NIC |
| Real-time platform | OS scheduling, timers, interrupt handling |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="12">
<title>EtherCAT Master Stack Layers (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">EtherCAT Master Stack Layers (svg_diagram)</text>
<rect x="120" y="40" width="520" height="34" fill="#dbeafe" stroke="#1e40af" />
<text x="380" y="62" text-anchor="middle">Application (PLC runtime, motion control, user code)</text>
<rect x="120" y="82" width="250" height="34" fill="#fef9c3" stroke="#854d0e" />
<text x="245" y="104" text-anchor="middle">Process image manager</text>
<rect x="390" y="82" width="250" height="34" fill="#fef9c3" stroke="#854d0e" />
<text x="515" y="104" text-anchor="middle">Mailbox handler (CoE, FoE, EoE)</text>
<rect x="120" y="124" width="166" height="34" fill="#fce7f3" stroke="#9d174d" />
<text x="203" y="146" text-anchor="middle">State machine manager</text>
<rect x="297" y="124" width="166" height="34" fill="#fce7f3" stroke="#9d174d" />
<text x="380" y="146" text-anchor="middle">Configuration engine</text>
<rect x="474" y="124" width="166" height="34" fill="#fce7f3" stroke="#9d174d" />
<text x="557" y="146" text-anchor="middle">DC manager</text>
<rect x="120" y="166" width="520" height="34" fill="#dcfce7" stroke="#166534" />
<text x="380" y="188" text-anchor="middle">Frame scheduler (datagrams, Idx, expected WKC)</text>
<rect x="120" y="208" width="520" height="34" fill="#ede9fe" stroke="#5b21b6" />
<text x="380" y="230" text-anchor="middle">Link layer driver (raw Ethernet, EtherType 0x88A4)</text>
<rect x="120" y="250" width="520" height="34" fill="#f3f4f6" stroke="#374151" />
<text x="380" y="272" text-anchor="middle">NIC / real-time OS / timers</text>
<text x="380" y="315" text-anchor="middle" fill="#444">Cycle time and jitter are set mostly by the bottom two layers</text>
</svg>

### Implementation Categories

| Category | Description | Typical strengths | Typical limits |
| --- | --- | --- | --- |
| **Commercial PLC runtime** | Master integrated in a soft-PLC or motion runtime (for example Beckhoff TwinCAT) | Complete tooling, configuration editor, diagnostics, vendor support | Tied to a platform and licence model |
| **Commercial embeddable stack** | Library sold for integration into custom products (for example acontis EC-Master, Koenig-PA EtherCAT master, and stacks from vendors such as Hilscher) | Multiple OS and CPU ports, real-time drivers, redundancy and hot connect, conformance support | Licence cost and per-target integration |
| **Open-source user-space stack** | Library running in user space over raw sockets or pcap (for example SOEM) | Portable, small, easy to embed and learn | Jitter depends on OS and driver; feature subset |
| **Open-source kernel-space master** | Master running inside the OS kernel with dedicated or patched NIC drivers (for example the IgH EtherCAT Master for Linux) | Low latency and jitter on Linux with real-time patches; wide feature set | Kernel module maintenance; NIC driver support |
| **Language-specific libraries** | Bindings or native implementations for higher-level languages (for example Python bindings to SOEM, or native Rust implementations) | Fast prototyping, safe or scripting-friendly APIs | Real-time capability limited by language runtime and OS |
| **Hardware-assisted master** | Dedicated communication processor or FPGA that runs the master stack independent of the host OS | Very low jitter; host CPU offloaded; deterministic | Hardware cost; vendor-specific interface |

[Unverified: product names, ports, licences, and feature lists change between releases; confirm against current vendor and project documentation.]

### Commercial Runtime: TwinCAT

- Beckhoff TwinCAT integrates the EtherCAT master into its real-time kernel extension for Windows, with configuration through the engineering environment (ESI import, online scan, ENI handling).
- Provides cable redundancy, Hot Connect, DC modes including master shift, mailbox protocols, and extensive diagnostics.
- Suited to applications already using the Beckhoff ecosystem; portability to other platforms is limited by the platform.

### Commercial Stacks for Embedding

- Stacks such as **acontis EC-Master** and **Koenig-PA** are delivered as libraries with source or binary distribution, targeting many OSes (Linux with PREEMPT_RT, RTOS, Windows real-time extensions) and CPU architectures.
- They usually include optimized link-layer drivers for common NICs, an ENI-based configuration flow, DC support with master timer synchronization, cable redundancy, Hot Connect, mailbox protocols, and optional master redundancy and FSoE transport.
- They often support ETG master conformance testing and provide tools for configuration and diagnostics. [Unverified: extent of ETG.1500 class support varies by product.]

### Open-Source Option: SOEM

**Simple Open EtherCAT Master (SOEM)** is a compact C library.

**Key Points**

- Runs in user space and accesses the NIC through raw sockets on Linux (or pcap-style interfaces on other systems).
- Reads the SII EEPROM and, for CoE devices, can read PDO mapping via SDO, so ESI/ENI files are not required for basic operation.
- Provides scan, configuration, cyclic process data, SDO access, FoE, DC configuration, and a redundancy mode. [Unverified: verify exact feature set for the version in use.]
- Jitter is governed by the OS scheduler and network stack; achieving low jitter typically requires a real-time OS configuration and careful thread design.
- Licensing is a mix of open-source terms and commercial options; verify the licence before product use.

```c
/* Illustrative SOEM-style real-time loop; API names vary by version. */
#define _GNU_SOURCE
#include <time.h>
#include <sched.h>
#include <string.h>
#include "ethercat.h"

#define CYCLE_NS 1000000L   /* 1 ms */

static char IOmap[4096];

static void add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) { t->tv_nsec -= 1000000000L; t->tv_sec++; }
}

int run_master(const char *ifname)
{
    if (ec_init(ifname) <= 0) return -1;
    if (ec_config_init(FALSE) <= 0) return -2;
    ec_config_map(&IOmap);
    ec_configdc();
    ec_statecheck(0, EC_STATE_SAFE_OP, EC_TIMEOUTSTATE * 4);

    /* real-time priority for the cyclic thread */
    struct sched_param sp = { .sched_priority = 80 };
    sched_setscheduler(0, SCHED_FIFO, &sp);

    ec_slave[0].state = EC_STATE_OPERATIONAL;
    ec_send_processdata();
    ec_receive_processdata(EC_TIMEOUTRET);
    ec_writestate(0);

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (;;) {
        add_ns(&next, CYCLE_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        ec_send_processdata();
        int wkc = ec_receive_processdata(EC_TIMEOUTRET);
        /* compare wkc with expected: outputs*2 + inputs, then use IOmap */
        (void)wkc;
    }
}
```

**Output** (illustrative)

```text
ec_init on eth0 succeeded.
12 slaves found and configured.
All slaves reached OPERATIONAL, cycle 1000 us, WKC = 30/30
```

### Open-Source Option: IgH EtherCAT Master for Linux

**Key Points**

- Implemented as a **Linux kernel module** with a user-space library and command-line tool (`ethercat`) for configuration and diagnostics.
- Uses either a **generic driver** (works with many NICs through the kernel's raw packet interface) or **native, patched NIC drivers** that bypass the network stack for lower latency and jitter.
- Master activation, process data exchange, and domain handling are exposed through a C API in which the application creates a master, configures slaves and PDO entries, registers **domains**, then runs a cyclic task.
- Offers a wide feature set including mailbox protocols, DC, and redundancy through backup devices. [Unverified: verify per version.]
- Real-time behavior depends on the kernel configuration (PREEMPT_RT or a co-kernel such as Xenomai) and on NIC driver support; kernel module maintenance across kernel versions is a practical cost.
- Widely used as the EtherCAT layer in some open-source motion and robotics frameworks. [Unverified: check current integrations before relying on them.]

```mermaid
flowchart LR
    APP[Application: cyclic task] --> LIB[IgH user-space library]
    LIB --> KM[Master kernel module]
    KM --> DRV{Driver type}
    DRV -->|native patched driver| NIC1[NIC hardware]
    DRV -->|generic driver| STACK[Kernel raw packet path] --> NIC2[NIC hardware]
    NIC1 --> NET[EtherCAT network]
    NIC2 --> NET
```

### Language-Specific Libraries

| Approach | Notes |
| --- | --- |
| **Python bindings to a C master** | Convenient for lab setups, test benches, and non-real-time scripting; the interpreter and garbage collection are not deterministic, so cycles are typically slow or jittery unless the cyclic loop is kept in native code |
| **Native Rust master libraries** | Aim for memory safety and async operation on Linux, Windows, or bare metal; maturity and feature coverage vary by project [Unverified] |
| **ROS or framework wrappers** | Integrate a C master into a robotics middleware; cycle time is bounded by the underlying master and the middleware's scheduling |

These options are best suited to prototyping, diagnostics tools, and applications with relaxed timing.

### Hardware-Assisted Masters

- **Communication coprocessors** (for example dedicated network controllers running a master stack on a separate core) execute the cyclic scheduler and DC control independent of the host OS. The host exchanges process data through a shared memory or bus interface.
- **FPGA masters** implement frame generation and reception in logic, achieving very small and predictable jitter, with a soft CPU or host for configuration.
- Benefits: deterministic timing, offloaded host CPU, suitable for very short cycles. Costs: hardware dependency, vendor-specific configuration flow, and fewer choices of OS and language.

### Real-Time Platform Considerations

| Platform | Typical approach |
| --- | --- |
| **Linux with PREEMPT_RT** | Fully preemptible kernel, SCHED_FIFO threads, CPU isolation (`isolcpus`, `nohz_full`), high-resolution timers, tuned interrupt affinity |
| **Linux with co-kernel (for example Xenomai)** | Real-time domain separate from the general kernel; needs real-time NIC drivers |
| **Windows with real-time extension** | Vendor-provided real-time subsystem (for example the one used by TwinCAT or third-party stacks) |
| **RTOS (VxWorks, QNX, RTEMS, FreeRTOS, and others)** | Vendor ports of commercial stacks; direct driver access and short interrupt latency |
| **Bare metal / MCU** | Master on an embedded SoC with an integrated MAC; smallest jitter, most integration effort |

Link-layer access options on Linux include raw sockets (`AF_PACKET`, optionally with memory-mapped rings), kernel-bypass or zero-copy mechanisms (for example `AF_XDP`), and dedicated native drivers. [Inference: lower-overhead paths generally reduce jitter but increase driver and portability effort.]

### Timing Model and Jitter Budget

The achievable cycle time is bounded below by the network path plus the master's software time:

$$T_{cycle,min} \approx T_{frame} + N\,T_{fwd} + T_{cable} + T_{tx} + T_{rx} + T_{app}$$

where $T_{tx}$ and $T_{rx}$ are the master's driver transmit and receive latencies and $T_{app}$ is the cyclic application computation time.

For **DC-synchronous** operation, the master's send time must land before SYNC0 on every slave with margin for its jitter $J_{master}$:

$$T_{send} + T_{frame} + d_{last} + T_{proc} + J_{master} < T_{SYNC0}$$

**Example**

For a 1 ms cycle, a frame time of 20 µs, a propagation delay to the last slave of 25 µs, slave processing of 30 µs, and measured master jitter of 50 µs:

$$20 + 25 + 30 + 50 = 125\ \mu s$$

The master must transmit at least about 125 µs before SYNC0, so a master shift of around 150 µs leaves a reasonable margin [Inference: margins must be set from measured jitter on the actual platform].

**Key Points**

- Jitter, not average latency, usually limits software masters. Measure it with a long-running histogram (for example with `cyclictest` on Linux) under full system load.
- A worst-case outlier that delays the frame past SYNC0 causes a sync error or a one-cycle latency increase.
- Network load from other traffic must be kept off the EtherCAT NIC.

### Master Classes and Feature Coverage

ETG.1500 defines master classes that describe feature sets. In summary:

| Class | Description |
| --- | --- |
| **Class A** | Full-featured master: complete configuration, cyclic and acyclic communication (at least CoE), DC, diagnostics; intended for standalone controllers |
| **Class B** | Reduced feature set for simpler devices and applications |

[Unverified: the exact feature lists per class are defined in ETG.1500; consult the current revision.]

A feature checklist for comparing implementations:

| Feature | Question to ask |
| --- | --- |
| ENI import and ESI handling | Can it consume ENI files, or does it only scan online? |
| Distributed Clocks | Does it support DC-synchronous master timing (bus shift, master shift)? |
| Cable redundancy | Are two ports supported, with correct WKC summation? |
| Hot Connect | Are groups and separate datagrams supported? |
| Mailbox protocols | CoE, FoE, EoE, SoE, AoE, VoE coverage? |
| Complete Access | Supported for CoE? |
| FSoE transport | Is the safety container passed through unmodified? |
| Master redundancy | Any hot-standby concept? |
| Multiple cycle tasks | Different cycle rates for different slave groups? |
| Diagnostics | Working counter, topology change events, ESC error counters, AL Status Code reporting |
| EtherCAT G / P | Support for gigabit line rates and branch controllers? |

### Selection Guide

| Requirement | Suitable direction |
| --- | --- |
| Fast start, existing Beckhoff hardware | Commercial PLC runtime |
| Custom product across several OS and CPU targets | Commercial embeddable stack |
| Low budget, Linux, cycle around a millisecond, tolerance for tuning | SOEM or IgH master with PREEMPT_RT |
| Lowest Linux latency and full feature set with in-house kernel expertise | IgH master with native driver |
| Rapid prototyping, test benches, diagnostics scripts | Language bindings over a C master |
| Very short cycles, deterministic jitter, host offload | Hardware-assisted master |
| Certification or ETG conformance evidence | Commercial stack with conformance support |

```mermaid
flowchart TD
    A[Start: requirements] --> B{Hard real-time, cycle under about 250 us?}
    B -- Yes --> C{Host offload or lowest jitter needed?}
    C -- Yes --> D[Hardware-assisted master]
    C -- No --> E[Commercial stack with RT drivers, or IgH with native driver]
    B -- No --> F{Need vendor support and conformance?}
    F -- Yes --> G[Commercial runtime or embeddable stack]
    F -- No --> H{Linux available?}
    H -- Yes --> I[SOEM or IgH with PREEMPT_RT]
    H -- No --> J[Commercial RTOS port or bare-metal stack]
```

### Configuration Approaches

| Approach | Description | Trade-off |
| --- | --- | --- |
| **Online scan at startup** | Master reads the network and SII/CoE data and builds the configuration dynamically | Simple, but slave order and identity are not validated against a design |
| **ENI-driven** | Master loads an ENI file generated offline from ESI files | Reproducible and verifiable; requires a configuration tool |
| **Code-driven** | Application code configures slaves, PDOs, and DC explicitly (typical for IgH and SOEM applications) | Full control; more application code and maintenance |
| **Hybrid** | Scan for identity, compare against an expected list, apply code or ENI settings | Balances flexibility and safety |

Production systems commonly verify that the discovered topology, vendor IDs, product codes, and revisions match the expected configuration before starting.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Sporadic WKC errors | Missed cycles, lost frames, marginal cabling | Master timing histogram; ESC error counters near 0x0300 to 0x0310 |
| Slaves drop to Safe-Op | SM watchdog expiry from late or missing outputs | Watchdog setting (register 0x0420) against cycle time and jitter |
| DC sync errors (AL Status Code 0x0030 to 0x0037) | Master cycle not locked to DC, or SYNC0 start time invalid | Master shift, timer control loop, and 0x092C |
| Cycle time cannot go lower | Driver or OS latency dominates | Try a lower-latency link layer, CPU isolation, or a hardware-assisted option |
| Mailbox timeouts | Acyclic traffic in the cyclic thread or slow polling | Move mailbox handling to a lower-priority thread; use the mailbox-state FMMU |
| Works on one PC, fails on another | NIC or driver differences, power management | Disable interrupt coalescing and energy-saving features; test with a supported NIC |
| Configuration mismatch after slave replacement | Revision or ESI mismatch | Compare identity in SII with the ESI and ENI |

### Design Considerations

**Key Points**

- Decide the **timing requirement first** (cycle time and tolerable jitter), then choose the platform and stack that can prove it under load.
- Dedicate a **network interface** to EtherCAT and keep other traffic off it.
- Separate the **cyclic real-time task** from mailbox, diagnostics, and user-interface work, and pin it to an isolated CPU core where possible.
- Choose a master whose **feature set** covers your needs for DC, redundancy, Hot Connect, and mailbox protocols before committing.
- Use **ENI-driven or validated configuration** for production, and check the actual network against it at startup.
- Measure jitter with the **real application load** and thermal conditions, not on an idle system.
- Plan for **licensing, support, and long-term maintenance** (kernel version dependencies for kernel-space masters, OS lifecycle for commercial ports).
- For safety functions, keep the master's role limited to **transporting** FSoE data unchanged; safety properties come from the certified safety layers.
- Behavior, features, and performance vary between products and versions; consult vendor documentation and validate on the target hardware.

### Common Pitfalls

- **Running a user-space master without real-time scheduling**: Causes cycle jitter and watchdog trips.
- **Sharing the EtherCAT NIC with other traffic**: Adds unpredictable latency.
- **Power-saving features left enabled** (CPU C-states, NIC energy-efficient Ethernet): Produce latency spikes.
- **Blocking the cyclic thread on SDO or file transfers**: Missed cycles and slave watchdog expiry.
- **Comparing WKC incorrectly on redundant or Hot Connect networks**: False alarms or missed faults.
- **Assuming a free-running master timer stays aligned to DC**: The send time slowly walks across SYNC0.
- **Choosing by peak cycle-time claims alone**: Real limits depend on slave count, payload size, and platform jitter.
- **Ignoring kernel or OS upgrades** for kernel-space masters: Modules and patched drivers may stop building or working.
- **Skipping identity validation at startup**: A wrong or replaced slave can silently produce a wrong process image.

### Conclusion

EtherCAT masters range from full commercial PLC runtimes, through embeddable commercial stacks and open-source libraries (user-space or kernel-space), to language bindings and hardware-assisted implementations. All rely on standard Ethernet access, so the deciding factors are real-time behavior of the platform, feature coverage (DC, redundancy, Hot Connect, mailbox protocols, FSoE transport), configuration workflow, support, and licensing. A sound choice starts from the required cycle time and jitter, is verified by measurement under full load on the target hardware, isolates the cyclic task and the network interface, validates the discovered network against an expected configuration, and keeps acyclic and diagnostic work out of the real-time path.

**Related Topics**

- ETG.1500 Master Classes and Conformance
- Master Timer Control for DC-Synchronous Operation
- PREEMPT_RT Linux Tuning for EtherCAT
- NIC Driver Selection and Kernel-Bypass Link Layers
- ENI Generation from ESI Files
- Cable Redundancy and Master Redundancy Concepts
- Jitter Measurement and Cycle Time Validation
- Mailbox Handling and Acyclic Task Design
- FSoE Transport Requirements for Masters
- Master Support for EtherCAT G and EtherCAT P