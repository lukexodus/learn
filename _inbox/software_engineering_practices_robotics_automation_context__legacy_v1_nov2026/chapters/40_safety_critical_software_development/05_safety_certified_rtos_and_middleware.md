## Safety Certified RTOS and Middleware


A safety certified Real-Time Operating System (RTOS) or middleware is a software platform component developed under a functional safety standard and independently assessed so that integrators can reuse its safety evidence instead of qualifying it from scratch. In robotics and automation, these components sit under safety controllers, motion supervisors, autonomous mobile robot (AMR) navigation stacks and safety gateways. They are rarely a complete safety solution. They provide a trustworthy base, and the integrator still has to build and justify the safety argument of the final system around it.

> This material is technical education, not a substitute for the applicable standards, a vendor's safety manual or an assessor's judgement. Certification scopes, versions and product availability change, so verify them against the current certificate and safety manual before relying on any product.

### What "Safety Certified" Actually Means

A claim such as "ASIL D certified" or "SIL 3 certified" has several parts, and each one limits how far the claim can be reused.

| Element | Meaning | Why it matters |
| --- | --- | --- |
| Assessor and certificate | An independent body (for example TÜV, exida, UL) reviewed the development process and product evidence and issued a certificate or assessment report | The certificate states exactly what was assessed |
| Standard and level | The standard (IEC 61508, ISO 26262, IEC 62304, EN 50128, DO-178C) and the integrity level the work was assessed against | Different standards use different level scales, and equivalence is only approximate |
| Systematic capability (SC) | In IEC 61508, the confidence that an element's systematic faults are controlled to a given level (SC 1 to SC 4) | An SC N element is suitable for use in a safety function up to SIL N. [Inference] Redundant independent channels of SC N elements may support higher SIL under the standard's architectural rules, so check IEC 61508-2 before relying on that |
| Safety Element out of Context (SEooC) | The element was developed against assumed safety requirements and an assumed context, not for one specific product | The integrator must verify that the assumptions match the real system |
| Certified configuration | The exact version, build options, compiler, target CPU and feature subset that were assessed | A different configuration or a newer version may not be covered |
| Safety manual | The document stating assumptions of use, constraints, residual risks and required integrator actions | Ignoring it can void the argument |
| Tool qualification | Confidence in compilers, linkers and analysis tools, such as ISO 26262 Tool Confidence Level (TCL) or IEC 61508 Tool Class (T1 to T3) | Compiler errors can introduce faults that no source-level review will find |

**Random versus systematic faults**

Software has systematic faults, not random hardware failures. A software certificate therefore expresses process rigor and evidence (systematic capability or ASIL suitability), not a failure rate. The safety function's hardware metrics ($PFH_D$, diagnostic coverage, hardware fault tolerance) are analysed separately at the system level.

For reference, IEC 61508 high-demand and continuous mode target ranges for the average frequency of dangerous failure per hour are:

| SIL | $PFH_D$ range (per hour) |
| --- | --- |
| 1 | $10^{-6} \le PFH_D < 10^{-5}$ |
| 2 | $10^{-7} \le PFH_D < 10^{-6}$ |
| 3 | $10^{-8} \le PFH_D < 10^{-7}$ |
| 4 | $10^{-9} \le PFH_D < 10^{-8}$ |

**Compliance routes for software (IEC 61508)**

- **Route 1S:** Compliant development, following the standard's lifecycle and techniques.
- **Route 2S:** Proven in use, based on documented operating experience.
- **Route 3S:** Assessment of non-compliant development, used when pre-existing software was not built under the standard. Open source projects aiming at certification of an existing code base commonly take this route.

### Standards Relevant to Robotics and Automation

| Standard | Domain | Relevance to RTOS and middleware |
| --- | --- | --- |
| IEC 61508 | Generic functional safety | The most common base for general-purpose safety RTOS certification (SIL and SC) |
| ISO 26262 | Road vehicles | ASIL levels, SEooC concept (Part 10), software tool confidence; relevant to AMRs and autonomous vehicles built with automotive-grade stacks |
| ISO 13849-1 and IEC 62061 | Machinery | Safety-related control system design for robot cells; software requirements cover safety-related embedded software |
| ISO 10218 series, ISO 3691-4 | Industrial robots, driverless industrial trucks | Type C standards that reference functional safety design requirements |
| IEC 62304 | Medical device software | Surgical and rehabilitation robots (Class A to C) |
| EN 50128 and EN 50657 | Rail | Often listed in multi-standard certificates |
| DO-178C | Airborne software | Drones and aerospace platforms |
| ISO/SAE 21434 and IEC 62443 | Cybersecurity | Security supports safety because a corrupted safety function is a safety failure |
| ISO 25119 | Agricultural machinery | Field robotics |

**Approximate level correspondence (informative only)**

| Level of rigor | IEC 61508 | ISO 26262 | ISO 13849-1 |
| --- | --- | --- | --- |
| Highest | SIL 3 or SIL 4 | ASIL D | PL e |
| High | SIL 2 | ASIL C or ASIL B | PL d |
| Moderate | SIL 1 | ASIL A | PL c or PL b |

The correspondence is approximate. The standards use different risk models, so it should not be used to claim compliance with one standard from a certificate against another.

### Safety-Relevant RTOS Properties

A certified RTOS typically provides, and documents assumptions for, the following properties:

- **Deterministic scheduling:** Fixed-priority preemptive scheduling, or time-triggered scheduling, with bounded and documented latencies for context switch, interrupt entry and service calls.
- **Bounded blocking:** Priority inheritance or ceiling protocols to bound priority inversion.
- **Static resource allocation:** Objects (tasks, queues, semaphores, timers) are created statically or only during initialisation, and no dynamic heap use occurs in steady state.
- **Spatial isolation:** MMU or MPU based protection between tasks or processes.
- **Temporal isolation:** Execution budget enforcement, inter-arrival time limits, deadline monitoring and watchdog integration.
- **Restricted API subset:** A documented subset of functions, with unsafe or non-deterministic functions excluded from certified use.
- **Error handling policy:** A defined reaction to kernel errors (assertions, stack overflow, invalid arguments) such as an error hook, safe state transition or controlled reset.
- **Health monitoring and diagnostics:** Hooks for stack usage monitoring, program flow checks and periodic integrity checks of kernel data.
- **Multicore support:** Documented behaviour for symmetric or asymmetric multiprocessing, including interference assumptions.
- **Hypervisor or separation kernel features:** For mixed-criticality systems, partitioning mechanisms with documented guarantees.

The general mechanisms behind spatial and temporal isolation (freedom from interference) are independent of the product. A certified RTOS provides and documents them, but the integrator must still configure them correctly for the application.

### Product Landscape

The table summarises publicly stated positions at the time of writing. Vendor claims, versions and scopes change, so confirm each against the current certificate.

| Product | Type | Publicly stated safety position | Notes |
| --- | --- | --- | --- |
| QNX OS for Safety 8.0 (QOS 8.0) | Microkernel POSIX RTOS | Certified by TÜV Rheinland to ISO 26262 ASIL D, IEC 61508 SIL 3, IEC 62304 Class C and ISO/SAE 21434; released as a SEooC; C and C++ toolchains qualified to ISO 26262 TCL3 and IEC 61508 T3 | Stated to be binary compatible with QNX SDP 8.0. Related QNX products include QNX Hypervisor for Safety and add-ons such as a read-only Filesystem for Safety (ASIL B) and Black Channel Communications Technology (ASIL D) |
| Eclipse ThreadX | Small-footprint RTOS | Previously certified by SGS-TÜV Saar for IEC 61508 SIL 4, IEC 62304 Class C, ISO 26262 ASIL D and EN 50128 SW-SIL 4 (6.1 series) | Moved from Microsoft to the Eclipse Foundation as open source. Safety documents are available through the ThreadX Alliance. Certification of newer versions and transfer of certificates have been in progress, so check which exact version is covered |
| Zephyr RTOS | Open source RTOS | The Safety Working Group is pursuing IEC 61508 certification (SIL 3 / SC 3 target) for a limited kernel subset via Route 3S as a SEooC. Written concept approval was obtained in 2024 | Not a completed certification according to the sources reviewed. Treat as work in progress and verify current status |
| Green Hills INTEGRITY | Separation kernel RTOS | Stated as pre-certified to ISO 26262 ASIL D, with qualified compilers and safety-certified runtime libraries | Also used as a base for third-party safety frameworks |
| SafeRTOS (WITTENSTEIN High Integrity Systems) | Safety RTOS in the FreeRTOS style | [Unverified] Commonly cited as certified to IEC 61508 SIL 3 and ISO 26262 ASIL D | A separately developed code base, not simply certified FreeRTOS. Check certificate scope |
| FreeRTOS | Open source RTOS | Not certified as distributed | Often used on the non-safety side or with a separate commercial safety variant |
| VxWorks Cert Edition and VxWorks 653 | Commercial RTOS | [Unverified] Offered with certification evidence for standards such as DO-178C, IEC 61508 and ISO 26262 | Check the specific edition and version |
| SYSGO PikeOS | Separation kernel and hypervisor | [Unverified] Commonly cited with certifications across IEC 61508, ISO 26262, EN 50128 and DO-178C | Check the specific version |
| AUTOSAR Classic OS implementations | Automotive OS | [Unverified] Multiple vendors offer ASIL D certified OS and basic software | Aimed at microcontroller ECUs |
| Linux with safety initiatives (for example ELISA) | General-purpose OS | Not certified as a whole. Community work addresses safety analysis and evidence for specific uses | Usually placed on the non-safety side or protected by a safety island |

### Safety Certified Middleware

Middleware covers communication, data distribution and application frameworks that sit above the OS. Safety certification here is much less common than for kernels, so the available choices are narrow.

| Component | Role | Publicly stated position |
| --- | --- | --- |
| eProsima Safe DDS | Lightweight DDS implementation for embedded targets | Stated as ISO 26262 ASIL D certified for version 3.0, renewing certification from version 2.0. Implements a subset of the DDS standard and interoperates with ROS 2. Documentation mentions RTEMS and microcontroller board support, a UDPv4 transport and TSN-compatible operation |
| Apex.AI Apex.OS and Apex.Middleware | Functionally safe, real-time ROS 2-compatible framework | Vendor states Apex.OS Cert is TÜV Nord certified to ISO 26262 ASIL D. Described as a fork of ROS 2 made deterministic, offered on top of INTEGRITY RTOS. Aimed mainly at automotive use |
| QNX Black Channel Communications Technology | End-to-end safety communication layer | Stated as ISO 26262 ASIL D |
| Fieldbus safety protocols (PROFIsafe, CIP Safety, Safety over EtherCAT, openSAFETY) | Safety communication over standard networks | Certified safety layers following the black channel principle. Widely used for robot cell safety I/O |
| AUTOSAR E2E library | End-to-end protection of data exchange between ECUs and software components | Defined protection profiles. [Unverified] Implementations are available certified from several vendors |
| ROS 2 (standard distributions) | General robotics framework | Not safety certified. The mainstream ROS 2 stack is built on dynamic allocation, discovery and best-effort scheduling assumptions |

**Typical middleware choices in a safety robot**

- **Keep ROS 2 on the non-safety side.** Use it for perception, planning, fleet connectivity and UI. Interoperate with a certified DDS or a protected link where data crosses into the safety domain.
- **Use a minimal certified communication layer on the safety side.** Fixed topology, bounded message sizes and no dynamic discovery in steady state.
- **Rely on end-to-end protection, not network trust.** Whatever the transport, the safety receiver checks integrity, sequence, timing and sender identity.

### Reference Architecture

```mermaid
flowchart TB
    subgraph HW["Hardware: lockstep or redundant cores, MPU/MMU, ECC, watchdog"]
    end
    subgraph OS["Certified RTOS or separation kernel / hypervisor"]
        SCH["Scheduler and timing protection"]
        MEMP["Memory protection"]
        IPC["Controlled IPC"]
    end
    subgraph SAFE["Safety partition (certified middleware + application)"]
        SMW["Certified DDS or safety protocol stack"]
        SAPP["Safety functions: STO, SLS, SS1, monitors"]
    end
    subgraph NONSAFE["Non-safety partition (QM)"]
        ROS["ROS 2 nodes: perception, planning"]
        UI["UI and connectivity"]
    end
    HW --> OS
    OS --> SAFE
    OS --> NONSAFE
    NONSAFE -.->|"E2E protected, validated requests only"| SMW
    SMW --> SAPP
```

**Design principles**

- The safety function must remain correct and able to reach a safe state if the non-safety side crashes, hangs, floods the network or sends malformed data.
- The certified OS and middleware reduce the effort for the lower layers. The integrator still owns requirement allocation, integration, configuration, application code, hardware and the overall safety case.
- Where the hardware provides it, a dedicated safety controller or safety island is often the more robust choice than hosting safety functions on a general application processor.

### Selecting a Certified Platform

```mermaid
flowchart TD
    A["Safety requirements and target integrity level"] --> B["Shortlist products with relevant certificate"]
    B --> C{"Certificate covers my version, CPU, compiler, features?"}
    C -- "No" --> D["Request scope extension, change configuration, or choose another product"]
    C -- "Yes" --> E{"Assumptions of use satisfiable by my system?"}
    E -- "No" --> D
    E -- "Yes" --> F["Check BSP, drivers, middleware and toolchain qualification"]
    F --> G["Plan integration verification and update policy"]
    G --> H["Record in safety case"]
```

**Checklist**

1. **Standard and level fit.** The certificate must name the standard and integrity level needed (or one that your assessor accepts as sufficient).
2. **Exact scope.** Confirm product version, build configuration, compiler and version, target architecture and the list of certified services or APIs.
3. **Assumptions of use.** Read the safety manual and list each assumption and required integrator action, then show how the system satisfies each.
4. **Hardware requirements.** Typical examples are an MPU or MMU, a hardware watchdog, ECC memory, a reliable clock source and specific interrupt controller configuration.
5. **Board support and drivers.** The BSP and device drivers are frequently outside the certificate. Plan to develop or qualify them to the required level.
6. **Toolchain and tool qualification.** Check that the compiler, linker and static analysis tools used for the safety build are qualified or that you have compensating verification measures.
7. **Evidence package.** Confirm what you receive: safety manual, requirements, test reports, traceability, FMEA or equivalent, and configuration baselines. Also check the licensing terms on reuse and audit access.
8. **Maintenance and updates.** Understand how security patches and bug fixes are issued, whether they preserve certification and how long the version is supported.
9. **Performance fit.** Measure latency, jitter, memory footprint and throughput on the actual target.
10. **Cybersecurity posture.** Look at secure boot, access control and update support, since compromise of a safety component is a safety failure.
11. **Lifecycle and vendor risk.** Consider support horizon, availability of certification services and exit strategy.

### Integration Practices

**Configuration management**

- Freeze a certified baseline (OS version, kernel configuration, compiler flags, middleware version) and place it under change control.
- Treat any change to the baseline as a potential change to the safety case that requires impact analysis.

**Restricting the API**

- Use only the services listed in the safety manual for the safety partition.
- Enforce restrictions with coding rules (for example MISRA C or the vendor's subset) and static analysis.

**Static configuration**

- Prefer static creation of tasks, queues and communication entities.
- Disable features not needed in the safety build, such as dynamic discovery or dynamic loading.

**Error handling**

- Implement kernel and middleware error hooks that move the system to a defined safe state within the fault tolerant time interval.
- Treat unexpected return codes from certified APIs as potential faults with a defined reaction, not as ignorable events.

**Monitoring**

- Service the watchdog from trusted code only after progress checks on all monitored tasks, so a runaway task cannot keep it alive.
- Monitor stack usage, execution time budgets and message timeliness.

**Verification at integration**

- Back-to-back tests of safety functions on the real target, including fault injection of timing overruns, corrupted messages and resource exhaustion.
- Measured worst-case execution time and response time under adversarial load.

### Example: Timing Analysis of a Safety Task Set

Response time analysis for fixed-priority preemptive scheduling is a standard way to check that safety tasks meet their deadlines on a certified RTOS. For task $i$ with worst-case execution time $C_i$, blocking time $B_i$ and period $T_j$ for each higher-priority task $j$ in $hp(i)$:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

The equation is solved by fixed-point iteration, and the task is schedulable if $R_i \le D_i$. The inputs must come from measured or analysed bounds (including the OS service times and interrupt latencies stated in the safety manual), not from typical values.

**Example**

```python
import math

# name, C (worst-case execution), T (period), D (deadline), B (blocking)
tasks = [
    ("SafetyMonitor",  1.0,  5.0,  5.0, 0.5),   # highest priority
    ("MotionControl",  2.0, 10.0, 10.0, 0.5),
    ("DiagnosticsLog", 3.0, 20.0, 20.0, 0.0),   # lowest priority
]

def response_time(i):
    _, c, _, d, b = tasks[i]
    r = c + b
    while True:
        interference = sum(
            math.ceil(r / tasks[j][2]) * tasks[j][1] for j in range(i)
        )
        nxt = c + b + interference
        if nxt == r:
            return r
        if nxt > d:
            return nxt          # deadline already exceeded
        r = nxt

for i, (name, c, t, d, b) in enumerate(tasks):
    r = response_time(i)
    status = "OK" if r <= d else "MISS"
    print(f"{name:<15}R={r:5.1f}  D={d:5.1f}  {status}")

u = sum(c / t for _, c, t, _, _ in tasks)
print(f"Utilisation U = {u:.2f}")
```

**Output**

```text
SafetyMonitor  R=  1.5  D=  5.0  OK
MotionControl  R=  3.5  D= 10.0  OK
DiagnosticsLog R=  7.0  D= 20.0  OK
Utilisation U = 0.55
```

### Example: Statically Allocated Safety Task with Deadline Monitoring

The sketch below uses a hypothetical OS abstraction layer (`osal_*`) so that the pattern is independent of any specific certified RTOS. Real product APIs, error hooks and permitted services differ and must follow the vendor's safety manual.

```c
#include <stdint.h>
#include <stdbool.h>
#include "osal.h"   /* hypothetical wrapper over the certified RTOS API */

#define CTRL_PERIOD_US      5000u   /* 5 ms control period */
#define CTRL_DEADLINE_US    4000u   /* must finish within 4 ms of release */
#define MAX_CONSEC_MISSES      2u

/* All objects are statically allocated: no heap use after initialisation. */
static osal_task_t  ctrl_task;
static uint8_t      ctrl_stack[2048] __attribute__((aligned(8)));
static volatile uint32_t ctrl_heartbeat;   /* progress counter read by supervisor */

extern bool control_step(void);            /* safety function, bounded WCET */
extern void enter_safe_state(void);        /* e.g. drive STO output, report fault */

static void control_entry(void *arg)
{
    (void)arg;
    uint32_t misses = 0u;
    osal_time_t release = osal_now();

    for (;;) {
        osal_delay_until(&release, CTRL_PERIOD_US);   /* periodic release */

        osal_time_t start = osal_now();
        bool ok = control_step();
        uint32_t elapsed = osal_elapsed_us(start);

        if (!ok || elapsed > CTRL_DEADLINE_US) {
            if (++misses > MAX_CONSEC_MISSES) {
                enter_safe_state();               /* defined reaction */
            }
        } else {
            misses = 0u;
            ctrl_heartbeat++;                     /* only on a healthy cycle */
        }
    }
}

/* Supervisor task (higher priority, minimal code) services the hardware
   watchdog only if the monitored task made progress since the last check. */
static void supervisor_entry(void *arg)
{
    (void)arg;
    uint32_t last = 0u;
    for (;;) {
        osal_sleep_us(2u * CTRL_PERIOD_US);
        uint32_t now = ctrl_heartbeat;
        if (now != last) {
            last = now;
            hw_watchdog_kick();
        }
        /* else: do not kick, so the watchdog forces the safe reset path */
    }
}

int safety_init(void)
{
    osal_task_cfg_t cfg = {
        .entry = control_entry, .stack = ctrl_stack,
        .stack_size = sizeof ctrl_stack, .priority = OSAL_PRIO_SAFETY_CTRL
    };
    return osal_task_create_static(&ctrl_task, &cfg);
}
```

**Points illustrated**

- Static allocation and no steady-state heap use.
- Deadline monitoring with a limited number of tolerated misses and a defined reaction.
- A watchdog serviced only by trusted supervisory code based on evidence of progress.
- A single entry point for the safe state, which is part of the safety case and typically verified separately.

### Cybersecurity Interaction

- A safety function whose parameters, firmware or messages can be altered by an attacker is not safe in any practical sense. Certified platforms increasingly bundle security certification (for example ISO/SAE 21434 related evidence for QOS 8.0) or provide secure boot and access control.
- Authenticated configuration of safety parameters, signed firmware updates and separation of debug interfaces belong in the same integration plan.
- End-to-end safety protection mechanisms (CRC, counters, data IDs) detect accidental faults. They are not a substitute for authentication against deliberate attackers.

### Common Pitfalls

- **Assuming the certificate covers the whole system.** The certificate covers the assessed element in the stated configuration. Drivers, BSP, application code, hardware and the integration remain the integrator's responsibility.
- **Mismatch of version or configuration.** Building against a newer kernel, a different compiler or an unlisted CPU breaks the link to the certificate.
- **Ignoring assumptions of use.** Unmet assumptions, such as missing memory protection or an unsupported interrupt configuration, undermine the argument.
- **Equating a high-level badge with a rate.** SIL or ASIL on a software element describes development rigor. It does not translate directly into a failure probability.
- **Treating open source status as certification.** Open source availability does not imply certification. Check what has been assessed and for which version.
- **Using ROS 2 or general DDS in the safety path unprotected.** Dynamic discovery, dynamic allocation and best-effort timing are poor fits for the safety side.
- **Forgetting tool qualification.** The compiler and build chain can invalidate source-level assurance if not qualified or compensated.
- **Neglecting updates.** Security patches may force a recertification or an impact analysis, so a plan is needed before the product ships.
- **No exit plan.** Vendor lock-in with proprietary APIs is a long-term risk, so keep application code behind portable abstractions where practical.

**Key Points**

- A safety certified RTOS or middleware is reusable evidence, valid only for its stated standard, level, version, configuration and assumptions of use.
- Most are delivered as SEooC, so the integrator must check that the assumed context matches the actual system and perform the integration, verification and system-level safety case.
- Software certificates express systematic capability or development rigor, while hardware failure metrics are analysed separately.
- Current offerings include QNX OS for Safety 8.0, Eclipse ThreadX (certification continuity under the Eclipse Foundation), Green Hills INTEGRITY, safety-focused DDS and ROS 2-compatible frameworks (Safe DDS, Apex.OS), with Zephyr pursuing IEC 61508 certification for a kernel subset. Always confirm the current certificate scope.
- Middleware certification is rarer than OS certification, and most robotics designs keep ROS 2 on the non-safety side with protected, validated interfaces into the safety partition.
- Static configuration, restricted API use, timing and error monitoring, qualified tools and configuration management are the integrator's main responsibilities.
- Cybersecurity and safety must be planned together because compromise of a safety function is a safety failure.

**Sources Consulted**

- QNX product announcements and product pages for QNX OS for Safety 8.0 (August 2025) and QNX automotive solution briefs
- Zephyr Project documentation: Safety Overview, and Linux Foundation and Zephyr Project announcements on IEC 61508 certification progress
- Eclipse Foundation: ThreadX project blogs, mailing list posts and ThreadX Alliance information
- Open Robotics Discourse: eProsima Safe DDS announcements
- Green Hills Software and Apex.AI joint announcement on INTEGRITY and Apex.OS

### Next Steps

**Related Topics**

- Freedom from interference and partitioning with separation kernels and hypervisors
- Safety Element out of Context (SEooC) development and assumptions of use
- IEC 61508 software lifecycle and Route 1S, 2S and 3S compliance
- Software tool qualification (ISO 26262 TCL, IEC 61508 tool classes)
- Worst-case execution time analysis and schedulability analysis
- End-to-end protection and black channel safety communication
- Safe DDS configuration and ROS 2 interoperability patterns
- AUTOSAR Classic and Adaptive safety mechanisms
- Safety-rated Linux initiatives and their limits
- Safe state design, watchdog and fault reaction architectures
- Cybersecurity for safety systems (IEC 62443, ISO/SAE 21434)
- Safety case construction with Goal Structuring Notation