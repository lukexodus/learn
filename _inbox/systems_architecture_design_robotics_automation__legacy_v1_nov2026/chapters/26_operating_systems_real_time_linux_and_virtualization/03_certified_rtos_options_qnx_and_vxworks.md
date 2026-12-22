## Certified RTOS Options: QNX and VxWorks


Robots that work near people, move heavy loads, or carry out medical, aerial, or automotive-grade tasks must show regulators and customers that their software is dependable. A **certified RTOS** is an operating system whose development process and behavior have been independently assessed against a functional safety standard, so that the integrator can reuse that evidence in its own safety case instead of rebuilding it. QNX and VxWorks are the two long-established commercial families that offer this. The certificate is a building block and does not make the finished robot compliant.

### What "Certified" Means

#### Functional Safety Standards Relevant to Robotics

| Domain | Standard | Integrity levels |
| --- | --- | --- |
| Generic electrical/electronic/programmable systems | IEC 61508 | SIL 1–4 |
| Road vehicles (and vehicle-derived robotics) | ISO 26262 | ASIL A–D |
| Medical device software | IEC 62304 | Class A–C |
| Airborne software | DO-178C / ED-12C | DAL E–A |
| Rail | EN 50128 | SIL 0–4 |
| Machinery safety functions | ISO 13849-1, IEC 62061 | PL a–e, SIL CL 1–3 |
| Cybersecurity | ISO/SAE 21434, IEC 62443 | Process and requirement levels |

Industrial robot, mobile robot, and service robot standards (for example the ISO 10218 series, ISO 3691-4, and ISO 13482) typically reference the machinery or generic functional safety standards for the performance of safety functions. Editions are revised periodically, so verify the current edition and its required performance level before designing.

For continuous or high-demand operation, IEC 61508 expresses each SIL as a band of the average probability of dangerous failure per hour (PFH):

| SIL | PFH band (per hour) |
| --- | --- |
| 1 | $10^{-6} \le PFH < 10^{-5}$ |
| 2 | $10^{-7} \le PFH < 10^{-6}$ |
| 3 | $10^{-8} \le PFH < 10^{-7}$ |
| 4 | $10^{-9} \le PFH < 10^{-8}$ |

Software does not fail randomly. For software, the standards instead demand a rigorous development process whose strength is called **systematic capability** (SC). A system-level SIL additionally depends on hardware failure rates, diagnostic coverage, and architecture (for example redundancy), which the OS certificate does not provide.

#### What a Certificate and Evidence Package Contain

- **Independent assessment**: a certificate issued by an accredited body (for example TÜV Rheinland or TÜV SÜD).
- **Safety manual**: the **assumptions of use** and restrictions the integrator must obey (permitted APIs, configuration limits, hardware requirements).
- **Safety Element out of Context (SEooC)**: the OS is developed against assumed requirements, and the integrator must confirm that its real system satisfies those assumptions.
- **Certification artifacts**: requirements, architecture and design, verification and validation results, traceability, and configuration management records.
- **Tool qualification evidence**: compilers and build tools are assigned tool confidence or tool qualification levels, and qualified toolchains reduce the integrator's burden.

#### What a Certificate Does Not Cover

- Drivers, board support packages (BSPs), middleware, and application code, unless the vendor explicitly includes them.
- Features outside the certified configuration or API subset.
- Hardware faults, interference between CPU cores through shared caches and buses, and SoC errata, which the integrator must analyze.
- Third-party frameworks such as ROS 2, which are not developed to a safety standard.
- Any version, compiler, or hardware platform other than those named on the certificate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" font-family="Arial, Helvetica, sans-serif">
<title>Shared Responsibility for Certification Evidence (svg_diagram)</title>
<rect width="900" height="340" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Shared Responsibility for Certification Evidence (svg_diagram)</text>
<rect x="40" y="50" width="420" height="44" fill="#fde68a" stroke="#334155" />
<text x="250" y="77" text-anchor="middle" font-size="13" fill="#111111">System safety case and validation</text>
<rect x="40" y="100" width="420" height="44" fill="#fde68a" stroke="#334155" />
<text x="250" y="127" text-anchor="middle" font-size="13" fill="#111111">Application and safety functions</text>
<rect x="40" y="150" width="420" height="44" fill="#fecaca" stroke="#334155" />
<text x="250" y="177" text-anchor="middle" font-size="13" fill="#111111">Middleware, drivers, BSP (scope varies)</text>
<rect x="40" y="200" width="420" height="44" fill="#bbf7d0" stroke="#334155" />
<text x="250" y="227" text-anchor="middle" font-size="13" fill="#111111">Certified RTOS kernel and listed components</text>
<rect x="40" y="250" width="420" height="44" fill="#bfdbfe" stroke="#334155" />
<text x="250" y="277" text-anchor="middle" font-size="13" fill="#111111">Hardware: SoC, memory, interconnect, sensors</text>
<text x="490" y="77" font-size="12" fill="#111111">Integrator: hazard analysis, safety goals, V&amp;V</text>
<text x="490" y="127" font-size="12" fill="#111111">Integrator: developed to the target integrity level</text>
<text x="490" y="177" font-size="12" fill="#111111">Check what the vendor certifies; else integrator</text>
<text x="490" y="227" font-size="12" fill="#111111">OS vendor: certificate, safety manual, evidence</text>
<text x="490" y="277" font-size="12" fill="#111111">Silicon vendor + integrator: HW metrics, interference</text>
<text x="450" y="322" text-anchor="middle" font-size="12" fill="#444444">Typical division of effort; confirm against the specific vendor evidence package</text>
</svg>

### QNX

#### Product Family and Certification Status

QNX is a division of BlackBerry. The current platform generation is the QNX Software Development Platform (SDP) 8.0, and its safety-certified variant is **QNX OS for Safety (QOS) 8.0**.

- QNX launched QNX OS for Safety 8.0 on 20 August 2025, built on the microkernel architecture of QNX SDP 8.0 and aimed at automotive, industrial, robotics, medical, and defense systems. [embeddedcomputing](https://embeddedcomputing.com/technology/software-and-os/os-filesystems-libraries/qnx-launches-qnx-os-for-safety-qos-80-for-safety-and-security-critical-embedded-systems)
- It is certified by TÜV Rheinland against ISO 26262 ASIL D, IEC 61508 SIL 3, IEC 62304 Class C, and ISO/SAE 21434. [qnx](https://blackberry.qnx.com/en/products/safety-certified/qnx-os-for-safety)
- It is delivered as a certified Safety Element out of Context, so it can be integrated independently of the final application. [embeddedcomputing](https://embeddedcomputing.com/technology/software-and-os/os-filesystems-libraries/qnx-launches-qnx-os-for-safety-qos-80-for-safety-and-security-critical-embedded-systems)
- QNX also supplies C and C++ toolchains qualified to ISO 26262 TCL3 and IEC 61508 TL3, and the OS for Safety is API-compatible with the QNX Neutrino RTOS API. [qnx](https://blackberry.qnx.com/en/products/safety-certified/qnx-os-for-safety)
- A POSIX-compliant read-only filesystem, QNX Filesystem for Safety, is included and certified to ISO 26262 ASIL B. [qnx](https://corigin.qnx.software/en/software/products-and-solutions/qnx-os-and-os-for-safety)
- A product brief lists the C++ library as ASIL D with pending certification to IEC 61508 SIL 3 and IEC 62304 Class C, and the cryptography library as ASIL B / SIL 1 and certifiable to ASIL D / SIL 3. [qnx](https://qnx.software/content/dam/qnx-xwalk/pdf/product-briefs/qnx-os-for-safety-product-brief.pdf)
- For other standards such as IEC 62061, ISO 13849-1, and EN 50128, QNX points customers to custom certification services. [qnx](https://corigin.qnx.software/en/software/products-and-solutions/qnx-os-and-os-for-safety)

Use the vendor's current certificate and safety manual to see which components, versions, and hardware are inside the certified scope. A product brief is not a certificate.

#### Architecture

QNX Neutrino is a **microkernel** OS. The kernel itself is small and handles thread scheduling, inter-process communication (IPC), interrupt dispatch, timers, and the process manager. Everything else runs as ordinary user-space processes, each in its own memory-protected address space:

- Device drivers
- File systems
- The network stack
- Higher-level services

Consequences for dependable systems:

- **Fault containment**: a crashed driver or service terminates one process without bringing down the kernel, and a supervisor can restart it.
- **Spatial isolation** through the MMU, and **temporal isolation** through priority scheduling. QNX describes QOS as designed for both spatial and temporal isolation, defending against internal faults and external threats. [qnx](https://qnx.software/en/software/products-and-solutions/qnx-os-and-os-for-safety)
- **Synchronous message passing** is the native IPC. A client sends a message and blocks until the server replies, which gives a simple, analyzable client/server model. A server thread normally runs at the priority of the client it is serving, so a high-priority client is not delayed by low-priority work in the server.
- **Resource managers** expose services through the filesystem namespace using the POSIX file API (`open`, `read`, `write`, `ioctl`), so drivers and services look uniform to applications.

Scheduling facts:

- Priority-based preemptive scheduling with 256 priority levels, and policies including `SCHED_FIFO`, `SCHED_RR`, and `SCHED_SPORADIC`.
- Unprivileged processes can use only a restricted priority range (commonly up to 63), and higher priorities require privilege.
- The **Adaptive Partitioning Scheduler** can guarantee CPU budgets per partition while letting idle budget be reused. Whether it is part of a particular certified configuration must be checked in the safety manual.
- The **QNX Hypervisor 8.0** hosts guest operating systems (for example Linux) beside QNX. QNX provides free non-commercial access to both SDP 8.0 and Hypervisor 8.0 under its QNX Everywhere program. Safety certification status of the hypervisor must be verified separately. [accessnewswire](https://www.accessnewswire.com/newsroom/en/electronics-and-engineering/qnx-everywhere-expands-global-developer-ecosystem-through-education-inn-1119986)

#### Example: Message-Passing Server and Client

These examples are illustrative. They were not compiled here because no QNX toolchain was available.

```c
/* server.c : motion-command server, one channel, synchronous replies */
#include <errno.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/iomsg.h>
#include <sys/neutrino.h>

#define CMD_SET_VELOCITY (_IO_MAX + 1)      /* user message types must exceed _IO_MAX */

typedef struct { uint16_t type; float target_vel; } cmd_msg_t;
typedef struct { int status; float measured_vel; } reply_msg_t;

int main(void)
{
    int chid = ChannelCreate(0);
    if (chid == -1) { perror("ChannelCreate"); return EXIT_FAILURE; }
    printf("server pid=%d chid=%d\n", getpid(), chid);

    for (;;) {
        cmd_msg_t msg;
        int rcvid = MsgReceive(chid, &msg, sizeof msg, NULL);
        if (rcvid == -1) { perror("MsgReceive"); continue; }
        if (rcvid == 0)  { continue; }              /* pulse, no reply expected */

        reply_msg_t rep = { .status = EOK, .measured_vel = 0.0f };
        if (msg.type == CMD_SET_VELOCITY) {
            /* validate range, apply limits, command the drive ... */
            rep.measured_vel = msg.target_vel;
        } else {
            rep.status = ENOSYS;
        }
        MsgReply(rcvid, EOK, &rep, sizeof rep);
    }
}
```

```c
/* client.c : send one velocity command and wait for the reply */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/iomsg.h>
#include <sys/neutrino.h>
#include <sys/netmgr.h>

#define CMD_SET_VELOCITY (_IO_MAX + 1)

typedef struct { uint16_t type; float target_vel; } cmd_msg_t;
typedef struct { int status; float measured_vel; } reply_msg_t;

int main(int argc, char **argv)
{
    if (argc < 3) { fprintf(stderr, "usage: client <server_pid> <chid>\n"); return 1; }
    pid_t pid = (pid_t)atoi(argv[1]);
    int chid  = atoi(argv[2]);

    int coid = ConnectAttach(ND_LOCAL_NODE, pid, chid, _NTO_SIDE_CHANNEL, 0);
    if (coid == -1) { perror("ConnectAttach"); return 1; }

    cmd_msg_t cmd = { .type = CMD_SET_VELOCITY, .target_vel = 0.5f };
    reply_msg_t rep;
    if (MsgSend(coid, &cmd, sizeof cmd, &rep, sizeof rep) == -1) {
        perror("MsgSend");
        return 1;
    }
    printf("status=%d velocity=%.2f\n", rep.status, rep.measured_vel);
    return 0;
}
```

Typical build and deploy flow (the variant names, paths, and tools depend on the SDP version and target):

```bash
source ~/qnx800/qnxsdp-env.sh                         # set up the SDP environment
qcc -Vgcc_ntoaarch64le -o server server.c             # cross-compile for 64-bit Arm
qcc -Vgcc_ntoaarch64le -o client client.c
scp server client <user>@<target-ip>:/tmp             # copy to a target or QEMU image
```

#### Access and Licensing

QNX is commercially licensed for products. Its free QNX Everywhere license covers SDP 8.0 for individual non-commercial use such as academic work, hobby projects, and learning, and it is not valid for commercial use. Quick-start and custom images exist for Raspberry Pi and QEMU. Commercial robotics products need a commercial license, whose terms (development seats, runtime fees, support) are negotiated with the vendor. [qnx](https://blackberry.qnx.com/en/products/qnx-everywhere)[qnx](https://www.qnx.com/developers/docs/qnxeverywhere/introduction.html)

### VxWorks

#### Product Family and Certification Status

VxWorks is Wind River's RTOS, with a long deployment history in aerospace, defense, industrial, medical, and automotive systems. The VxWorks 7 generation is current. One reference listing showed VxWorks 7 release 25.09 dated 22 August 2025 as the latest release at the time of that snapshot, so check Wind River's site for newer releases. [Wikipedia](https://en.wikipedia.org/wiki/VxWorks)

Safety-certifiable editions are distinct products from the general-purpose VxWorks:

| Product | Purpose |
| --- | --- |
| **VxWorks Cert Edition** | COTS RTOS with certification evidence for airborne, industrial, automotive, and medical standards |
| **VxWorks 653** | ARINC 653 integrated modular avionics platform with strict space and time partitioning |
| General VxWorks (non-cert) | Broad feature set for products that do not need the safety evidence |

Details from Wind River sources:

- Wind River published certification evidence for VxWorks Cert Edition covering ISO 26262 ASIL D and IEC 61508 SIL 3 (certificates issued by TÜV SÜD) and DO-178C DAL A. [helpnetsecurity](https://www.helpnetsecurity.com/?p=103781)
- Wind River states VxWorks has been used in more than 550 safety certification programs by more than 350 customers. [helpnetsecurity](https://www.helpnetsecurity.com/?p=103781)
- Evidence packages are offered as optional items for the different domains, and the IEC 61508 and ISO 26262 packages include a safety manual, the required documentation, and the TÜV SÜD certificate. [windriver](https://www.windriver.com/resource/vxworks-cert-edition-product-overview)
- The product overview also lists IEC 62304 medical device evidence and bundles the Eclipse-based Workbench development suite. [mistralsolutions](https://mistralsolutions.com/defence_products/wind-river-vxworks-cert-platform/)
- The safety portfolio also includes the VxWorks 653 integrated modular avionics platform. [helpnetsecurity](https://www.helpnetsecurity.com/?p=103781)

As with QNX, which VxWorks version, hardware, and configuration the certificate covers must be taken from the vendor's evidence package. Cert Edition restricts the available APIs to a certifiable subset, so applications written against the full VxWorks API surface may need rework.

#### Architecture

- **Wind kernel**: a preemptive, priority-based kernel. Priorities run from 0 (highest) to 255 (lowest), the reverse of QNX's convention. Optional round-robin time slicing applies among equal priorities.
- **Execution models**: tasks may run in kernel mode, or application code can run in **real-time processes (RTPs)**, which are user-mode processes with MMU-enforced memory protection.
- **Synchronization**: binary, counting, and mutual-exclusion semaphores. Mutex semaphores created with the inversion-safe option provide priority inheritance. Message queues, events, and watchdog timers are also available, alongside a POSIX API.
- **Modular configuration**: VxWorks 7 images are built from a configurable source build and an image project, so only required components are included, which helps minimize the certified footprint.
- **Multicore**: SMP and asymmetric (AMP) configurations. Partitioned, virtualized configurations are available through the safety and virtualization products, whose exact scope should be confirmed with Wind River.
- **Languages and tooling**: The VxWorks 7 generation added support for C++17, Boost, Python, and Rust, along with an LLVM-based toolchain and open-source board support packages. It continues to support Ada and SPARK. Which languages and libraries are available in the Cert Edition is narrower than in the general product, so confirm in the safety manual. [sdtimes](https://sdtimes.com/softwaredev/wind-river-addresses-the-next-generation-of-embedded-developers-with-vxworks-release/)[helpnetsecurity](https://helpnetsecurity.com/?p=126161)
- **Robotics ecosystem**: Wind River Labs offers VxWorks-compatible experimental and open-source integrations including ROS 2 and OpenCV. Wind River told The Robot Report that VxWorks supports ROS 2, enabling use cases such as multi-robot teams and production environments on a real-time platform. These are generally outside the certified scope. [designworldonline](https://www.designworldonline.com/?p=516383)[therobotreport](https://www.therobotreport.com/wind-river-new-version-vxworks-software-development/)

#### Example: Priority-Inversion-Safe Mutex and a Control Task

This is illustrative and was not compiled here, because no VxWorks toolchain was available. Function signatures and option flags vary by VxWorks version and by kernel-versus-RTP mode.

```c
#include <vxWorks.h>
#include <taskLib.h>
#include <semLib.h>
#include <sysLib.h>
#include <stdio.h>

static SEM_ID cmdLock;
static volatile float targetVel;

void setTarget(float v)                      /* called from a lower-priority comms task */
{
    semTake(cmdLock, WAIT_FOREVER);
    targetVel = v;
    semGive(cmdLock);
}

static void controlTask(void)
{
    int ticksPerMs = sysClkRateGet() / 1000;   /* requires a 1 kHz (or faster) system clock */
    if (ticksPerMs < 1) ticksPerMs = 1;
    for (;;) {
        float v;
        semTake(cmdLock, WAIT_FOREVER);        /* keep this critical section short */
        v = targetVel;
        semGive(cmdLock);

        /* run control law with v, write actuator outputs */
        (void)v;

        taskDelay(ticksPerMs);                 /* ~1 ms; use POSIX timers for drift-free loops */
    }
}

int startControl(void)
{
    cmdLock = semMCreate(SEM_Q_PRIORITY | SEM_INVERSION_SAFE | SEM_DELETE_SAFE);
    if (cmdLock == SEM_ID_NULL) return ERROR;

    /* priority 50: lower number = higher priority in VxWorks */
    if (taskSpawn("tCtrl", 50, VX_FP_TASK, 8192, (FUNCPTR)controlTask,
                  0, 0, 0, 0, 0, 0, 0, 0, 0, 0) == TASK_ID_ERROR) {
        return ERROR;
    }
    return OK;
}
```

#### Corporate Context

Wind River was acquired by Aptiv; Aptiv announced the agreement on 11 January 2022, and the deal later closed at a reduced price. Ownership and portfolio direction can change, so check the current corporate structure and the product roadmap as part of supplier due diligence. [windriver](https://www.windriver.com/news/press/news-20220111)[eenewseurope](https://www.eenewseurope.com/en/aptivs-wind-river-deal-slashed-to-3-5bn/)

### Side-by-Side Comparison

| Aspect | QNX OS for Safety | VxWorks Cert Edition |
| --- | --- | --- |
| Vendor | QNX (BlackBerry division) | Wind River |
| Kernel design | Microkernel; services and drivers are user-space processes | Wind kernel; kernel-mode tasks and MMU-protected RTPs |
| Native IPC | Synchronous message passing with priority inheritance through the server | Semaphores, message queues, events; POSIX IPC |
| Priority convention | Higher number = higher priority (256 levels) | Lower number = higher priority (0–255) |
| Temporal isolation tools | Priority scheduling, sporadic scheduling, adaptive partitioning (check certified scope) | Priority scheduling; time partitioning via VxWorks 653 for avionics |
| Safety certification | ASIL D, SIL 3, IEC 62304 Class C, and ISO/SAE 21434 certified by TÜV Rheinland | ASIL D and SIL 3 (TÜV SÜD) and DO-178C DAL A evidence; IEC 62304 evidence also offered |
| Avionics (DO-178C) | Not listed in the sources reviewed | Yes, plus VxWorks 653 for ARINC 653 |
| Qualified toolchain | C/C++ toolchains qualified to TCL3 / TL3 | Toolchain bundled in Workbench; verify qualification level |
| API surface | QNX Neutrino API, POSIX-oriented | Native VxWorks API plus POSIX, restricted subset in Cert Edition |
| Virtualization | QNX Hypervisor 8.0 | Wind River virtualization and mixed-criticality products (verify) |
| Robotics ecosystem | BlackBerry has promoted SDP 8.0 with ROS 2 for industrial and medical robots, including a real-time teleoperation demo with haptic feedback | ROS 2 integration through Wind River Labs |
| Free access | Non-commercial SDP 8.0 license under QNX Everywhere | Commercial; evaluation terms from Wind River |
| Typical strengths | Automotive, medical, robotics, mixed-criticality HPC | Aerospace and defense, avionics, industrial, long-lived embedded systems [Video Poster Image +5](https://blackberry.qnx.com/en/products/safety-certified/qnx-os-for-safety) |

### Real-Time Design Considerations

#### Scheduling and Blocking

Both systems use fixed-priority preemptive scheduling, so the standard analysis applies. For task $i$ with execution time $C_i$, period $T_i$, blocking time $B_i$, and higher-priority set $hp(i)$, the response time is the smallest fixed point of:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

The task meets its deadline if $R_i$ is at most its deadline. Key design rules on a certified RTOS:

- Use priority-inheritance (or ceiling) locks for every resource shared across priorities. In VxWorks use inversion-safe mutex semaphores. In QNX use priority-inheriting mutexes, and rely on the priority-following behavior of message passing for client/server paths.
- Bound every critical section, and account for it in $B_i$.
- Avoid dynamic memory allocation in the control path, and pre-allocate and lock memory where the platform allows.
- Keep interrupt handlers minimal, and move work to prioritized threads.
- Account for the measured worst-case execution time on the target hardware, including cache and bus interference from other cores.

#### Mixed-Criticality Architecture

A common robot architecture puts the safety function and the motion-control loop on the certified RTOS, and puts perception, planning, and ROS 2 in a separate non-safety domain (a different partition, a hypervisor guest, or another processor). Data crosses the boundary through a protected channel.

```mermaid
flowchart TB
    subgraph SOC["Multicore SoC with MMU / IOMMU"]
        subgraph RTOS["Certified RTOS domain (QNX OS for Safety or VxWorks Cert Edition)"]
            SM["Safety monitor + safe-stop logic"]
            MC["Motion control loop"]
            CH["End-to-end protected command channel"]
        end
        subgraph NS["Non-safety domain (Linux guest or separate partition)"]
            ROS["ROS 2 perception + planning"]
            UI["UI / cloud connectivity"]
        end
    end
    ROS -->|"setpoints with CRC + counter + timeout"| CH
    CH --> MC
    SM -.->|"supervises"| MC
    MC --> DRV["Drive amplifiers / safe torque off"]
    SM --> DRV
    UI --> ROS
```

Design guidance for this pattern:

- **Treat the non-safety domain as untrusted.** The safety side validates every setpoint (range, rate of change, plausibility) and enforces limits independently.
- **Protect cross-domain data end to end** using a CRC, a sequence counter, a freshness timeout, and a defined behavior on any violation. Safety-rated fieldbus protocols apply the same "black channel" idea at the network level.
- **Prove freedom from interference** between domains: memory (MMU/IOMMU), time (priorities, budgets, or partitions), and shared hardware (cache, memory bandwidth, interrupts).
- **Define the safe state** (for example safe torque off or a controlled stop) and ensure it can be reached without the non-safety domain.

#### ROS 2 and a Certified RTOS

Running ROS 2 on QNX or VxWorks gives it a real-time scheduler and robust process isolation, but it does not make ROS 2 safety-certified. Keep ROS 2 nodes out of the safety path, or confine them to non-safety functions that the safety monitor can override. Check which ROS 2 distributions, middleware implementations (DDS or Zenoh variants), and hardware targets each vendor currently supports, since support lists change.

### A Portable Heartbeat Supervisor Pattern

A supervisor that checks whether monitored tasks make progress at the expected rate is a standard safety mechanism (deadline and liveness monitoring). The sketch below uses only POSIX and C11 atomics, so it runs on QNX, VxWorks (POSIX mode), and Linux. It illustrates the pattern only. Code used for a real safety function must itself be developed to the target integrity level, and it is usually backed by an independent hardware watchdog.

```c
#define _GNU_SOURCE
#include <errno.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdbool.h>
#include <stdio.h>
#include <time.h>

#define NSEC_PER_SEC 1000000000LL

typedef struct {
    const char  *name;
    atomic_uint  beats;          /* incremented by the monitored task once per cycle   */
    unsigned     min_per_window; /* expected minimum beats per supervision window      */
    unsigned     max_per_window; /* expected maximum (detects runaway / too-fast task) */
    unsigned     last_seen;
} heartbeat_t;

static heartbeat_t hb[] = {
    { "velocity_loop", 0, 3, 5, 0 },   /* 5 ms cycle  -> ~4 beats per 20 ms window */
    { "comms",         0, 1, 3, 0 },   /* 10 ms cycle -> ~2 beats per 20 ms window */
};
#define N_HB (sizeof hb / sizeof hb[0])

static atomic_bool g_stop_comms = false;     /* test hook: simulate a stalled task */

static void enter_safe_state(const char *why)
{
    /* In a real system: de-energize drives, assert safe torque off, latch the fault. */
    printf("SAFE STATE: %s\n", why);
}

static void sleep_abs_ns(const struct timespec *t)
{
    while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, t, NULL) == EINTR) { }
}

static void add_ns(struct timespec *t, long long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) { t->tv_nsec -= NSEC_PER_SEC; t->tv_sec++; }
}

static void *worker(void *arg)               /* simulated monitored task */
{
    heartbeat_t *h = arg;
    long long period_ns = (h == &hb[0]) ? 5000000LL : 10000000LL;
    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);
    for (;;) {
        add_ns(&next, period_ns);
        sleep_abs_ns(&next);
        if (h == &hb[1] && atomic_load(&g_stop_comms)) continue;   /* stalled: no beats */
        atomic_fetch_add(&h->beats, 1);
    }
    return NULL;
}

int main(void)
{
    pthread_t tid[N_HB];
    for (size_t i = 0; i < N_HB; i++) pthread_create(&tid[i], NULL, worker, &hb[i]);

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);
    add_ns(&next, 100000000LL);              /* let workers start */
    sleep_abs_ns(&next);
    for (size_t i = 0; i < N_HB; i++) hb[i].last_seen = atomic_load(&hb[i].beats);

    for (int window = 0; window < 100; window++) {      /* 100 x 20 ms = 2 s */
        add_ns(&next, 20000000LL);
        sleep_abs_ns(&next);
        if (window == 50) atomic_store(&g_stop_comms, true);   /* inject fault at ~1 s */

        for (size_t i = 0; i < N_HB; i++) {
            unsigned now   = atomic_load(&hb[i].beats);
            unsigned delta = now - hb[i].last_seen;
            hb[i].last_seen = now;
            if (delta < hb[i].min_per_window || delta > hb[i].max_per_window) {
                printf("window %d: %s delta=%u outside [%u,%u]\n", window, hb[i].name,
                       delta, hb[i].min_per_window, hb[i].max_per_window);
                enter_safe_state("heartbeat violation");
                return 1;
            }
        }
    }
    puts("no violation detected");
    return 0;
}
```

Compile and run on a POSIX system with `gcc -O2 -pthread -std=gnu11 hb_supervisor.c -o hb_supervisor`.

**Output**

```plaintext
window 51: comms delta=0 outside [1,3]
SAFE STATE: heartbeat violation
```

This output came from a Linux run in which the simulated communications task was stalled at about one second. The supervisor flagged it in the next 20 ms window, and the same result appeared on three consecutive runs. Detection latency is bounded by the window length, so choose windows to match the required fault-reaction time.

### Qualification, Process, and Cost

- **Version pinning.** Certificates apply to specific OS versions, hardware, compilers, and configurations. An upgrade can require an impact analysis or re-assessment.
- **Process obligations.** Using a certified OS still requires the integrator to run a compliant lifecycle: hazard analysis, requirements, architecture, verification, traceability, change control, and a safety assessment.
- **Evidence reuse.** The OS evidence mainly shortens the OS portion. Integrators still produce evidence for drivers, BSPs, middleware, and applications.
- **Commercial terms.** Safety-certified editions generally carry licensing, evidence-package, and support costs beyond a general-purpose license. [Inference: structures differ by vendor and contract.] Plan budget, schedule, and the supply horizon (long-term support commitments, BSP availability for the chosen SoC, source access or escrow terms).
- **Ecosystem fit.** Check hardware support for the SoC, available drivers (Ethernet, EtherCAT, CAN, TSN, GPU), the certified network stack options, and how long the vendor supports the chosen release.

### Selecting Among Options

```mermaid
flowchart TD
    A["Robot function with a safety or regulatory requirement"] --> B{"Is a certified OS actually required by the standard or customer?"}
    B -- "No" --> C["Consider PREEMPT_RT Linux or a general RTOS plus system-level safety design"]
    B -- "Yes" --> D{"Primary domain"}
    D -- "Airborne / avionics" --> E["VxWorks Cert Edition or VxWorks 653"]
    D -- "Automotive / medical / industrial robotics" --> F["QNX OS for Safety or VxWorks Cert Edition"]
    D -- "Machinery with simple safety functions" --> G["Certified safety controller or safety PLC may be simpler than an OS"]
    E --> H{"Need Linux / ROS 2 beside the safety function?"}
    F --> H
    H -- "Yes" --> I["Partition: hypervisor or separate cores with protected channel"]
    H -- "No" --> J["Single certified RTOS domain"]
    I --> K["Check vendor scope, hardware list, version, and safety manual"]
    J --> K
```

| Scenario | Considerations |
| --- | --- |
| Surgical or medical robot (IEC 62304 Class C) | OS evidence for Class C is offered by both vendors, so compare hardware support, tooling, and ecosystem fit |
| Aerial robots and drones (DO-178C) | Among the two, VxWorks is the one with listed DAL A evidence and an ARINC 653 product |
| Automotive-grade mobile robot or vehicle-derived platform (ISO 26262) | Both offer ASIL D evidence, and QNX is widely used in automotive compute platforms [Inference] |
| Collaborative arm or AMR (ISO 13849 / IEC 62061) | The OS is only one part of the safety function. Many designs use a certified safety controller or safety-rated components for the stop function and a general OS for everything else |
| Research and prototyping | QNX's free non-commercial license allows development without a purchase, but not commercial use |

Other approaches to evaluate alongside these two: other certified RTOSes and separation kernels (for example INTEGRITY, PikeOS, SAFERTOS), Linux-based safety initiatives, community programs such as the Zephyr safety effort, and dedicated safety hardware. Each has different certification scope and maturity, so verify current status.

### Common Pitfalls

- **Treating the OS certificate as a product certificate.** The robot's safety case still has to be built by the integrator.
- **Leaving the certified configuration.** Enabling uncertified components, calling restricted APIs, or ignoring assumptions of use voids the benefit of the evidence.
- **Uncertified drivers and BSPs in the safety path.** Many faults originate in drivers and board code, which often sit outside the certificate.
- **Ignoring multicore interference.** Shared caches, memory controllers, and interrupts can break timing guarantees even when software isolation is sound.
- **Safety functions that depend on ROS 2 or a non-safety guest.** If the stop function needs them, the system is not independent of them.
- **No defined safe state or unverified fault reaction time.** Measure the full detection-to-safe-state time on the target hardware.
- **Assuming a version bump is free.** A new OS release or compiler can invalidate prior evidence.
- **Priority-number confusion across systems.** QNX treats larger numbers as higher priority and VxWorks treats smaller numbers as higher priority.
- **Skipping worst-case measurement.** Analysis and long-duration measurement under maximum load are both required, and an average is not evidence.
- **Relying on a vendor summary.** Confirm scope, versions, and hardware on the actual certificate and safety manual before committing.

**Key Points**

- A certified RTOS provides reusable independent evidence (certificate, safety manual, artifacts, tool qualification) but not a certified product.
- QNX is a microkernel with message-passing IPC and process-level fault isolation. Its QNX OS for Safety 8.0 is certified by TÜV Rheinland for ASIL D, SIL 3, IEC 62304 Class C, and ISO/SAE 21434. [qnx](https://blackberry.qnx.com/en/products/safety-certified/qnx-os-for-safety)
- VxWorks pairs the Wind kernel with kernel tasks and MMU-protected RTPs. Its Cert Edition has evidence for ASIL D, SIL 3, and DAL A, with VxWorks 653 for ARINC 653 avionics. [helpnetsecurity](https://www.helpnetsecurity.com/?p=103781)
- Priority conventions are opposite (QNX higher number is higher priority, VxWorks lower number), and both need priority-inheritance locks and bounded critical sections.
- The recommended robotics architecture isolates a small certified safety and motion domain from ROS 2 and AI workloads using partitioning and protected data channels.
- Certificates are tied to versions, hardware, and configurations, so verify scope on the vendor's current documents.

**Related Topics**

- Functional Safety Standards: IEC 61508, ISO 26262, ISO 13849
- Safety Element out of Context and Assumptions of Use
- Freedom from Interference and Mixed-Criticality Partitioning
- Type 1 Hypervisors for Robotics (QNX Hypervisor, Xen, Jailhouse)
- ARINC 653 and Time-Space Partitioning
- Tool Qualification and Compiler Confidence Levels
- End-to-End Protection and Black-Channel Communication
- Watchdogs, Liveness Monitoring, and Safe-State Design
- Safety-Rated Fieldbuses: CIP Safety, Fail Safe over EtherCAT
- Linux-Based Safety Approaches (ELISA, SIL2LinuxMP)
- ROS 2 on Commercial RTOS Platforms