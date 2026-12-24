## Freedom from Interference and Partitioning


Freedom from Interference (FFI) is the property that a fault in one software element cannot cause a failure in another element and thereby violate a safety requirement. Partitioning is the set of architectural techniques that enforce this property. They enforce it by separating elements in space (memory and I/O), in time (CPU scheduling and execution budgets) and in information exchange (communication channels). Together they allow software of different criticality, such as safety-rated motion supervision and non-safety perception or UI code, to share one processor without all of it having to meet the highest integrity requirement.

> This material is technical education, not a substitute for the applicable standards or an assessor's judgement. Clause numbers, register layouts and platform behaviour are version- and vendor-dependent and should be verified against the current documents for the target system.

### Motivation

Safety standards generally use the following rule for software elements that coexist:

- **Default rule:** If software of different integrity levels (ASIL, SIL, DAL or Performance Level) runs in the same execution context, all of it is treated at the highest level among them.
- **Exception:** Lower-integrity elements may coexist with higher-integrity ones if there is sufficient evidence of independence, usually phrased as freedom from interference.

In robotics and automation this matters because modern controllers consolidate functions:

- A safety function such as Safe Torque Off monitoring, Safely Limited Speed or protective-stop handling sits on the same SoC as a motion planner, a perception pipeline and a network stack.
- Qualifying the entire perception and planning stack, including third-party middleware, to the highest integrity level is usually impractical.
- A defect in a lower-integrity function (memory corruption, an infinite loop, an interrupt storm, message flooding) must not be able to disable or corrupt the safety function.

### Terminology

| Term | Meaning |
| --- | --- |
| Element | A software component, task, process or partition treated as a unit in the safety argument |
| Integrity level | The rigor required of an element: ASIL (ISO 26262), SIL (IEC 61508), DAL (DO-178C), PL (ISO 13849-1), or QM for no safety requirement |
| Interference | Any effect where one element's faulty behaviour changes another element's behaviour through a shared resource or interface |
| Cascading failure | A failure of one element that causes failure of another element |
| Common cause failure | A single root cause that produces failures in multiple elements, such as a shared power rail or clock |
| Dependent failure | The umbrella term covering cascading and common cause failures |
| Spatial partitioning | Prevention of unauthorised access to another element's memory or I/O |
| Temporal partitioning | Guarantee that one element cannot deny another its CPU time or resource access |
| Partition | A unit with enforced resource budgets, such as an address space, a time window and a set of devices |
| Coexistence | Allowing elements of different integrity levels to share a platform based on demonstrated independence |
| Black channel | A communication path whose components are not trusted, with end-to-end protection added at the endpoints |

### Standards Landscape

| Domain | Reference | Relevance |
| --- | --- | --- |
| Automotive | ISO 26262-6, Annex D | Describes FFI between software elements with fault categories and example mechanisms |
| Automotive | ISO 26262-9 | Criteria for coexistence of elements and dependent failure analysis |
| General functional safety | IEC 61508-3 | Requires treating mixed-integrity software at the highest level unless independence is shown; informative annex on non-interference between software elements on one computer |
| Aerospace | DO-178C, DO-297, ARINC 653 | Partitioning concepts, integrated modular avionics, and a standard partition scheduling and communication API |
| Aerospace multicore | CAST-32A and EASA AMC 20-193 | Guidance on multicore interference and its effect on timing |
| Machinery | ISO 13849-1, IEC 62061 | Safety-related control system design; independence arguments are made within the software and architecture requirements |
| Rail | EN 50128, EN 50657 | Software independence and safety integrity |
| Industrial communication | IEC 61784-3 profiles (for example PROFIsafe, FSoE) | Black channel safety layers for information exchange |

### Interference Taxonomy

A practical FFI analysis goes through three categories of interference and then through every shared resource that could carry it.

**Timing and execution interference**

- Blocking of a high-integrity element by a lower-integrity one holding a lock or a CPU
- Deadlock and livelock
- Incorrect allocation of execution time, such as a runaway loop or priority misassignment
- Incorrect synchronisation between elements

**Memory interference**

- Corruption of another element's code or data
- Stack overflow or underflow into adjacent memory
- Read access that leaks or consumes data it must not
- Corrupted or inconsistent configuration data shared between elements

**Information exchange interference**

- Repetition, loss, delay or insertion of messages
- Blocking of a communication channel
- Masquerading or incorrect addressing
- Corruption of content
- Asymmetric information, where different receivers get different data from the same sender
- Delivery to only a subset of the intended receivers

**Shared-resource sources of interference**

| Resource | Example interference | Typical countermeasure |
| --- | --- | --- |
| CPU time | Runaway task starves safety task | Time windows, execution budgets, watchdog |
| RAM and stack | Buffer overrun writes into protected region | MMU or MPU, guard regions, stack monitoring |
| Cache and memory bus | Co-runner on another core evicts cache lines or saturates bandwidth | Cache partitioning, bandwidth regulation, core isolation |
| Interrupts | Interrupt storm from a non-safety device | Rate limiting, interrupt routing and priority, masking |
| DMA and bus masters | DMA writes bypass CPU memory protection | IOMMU or SMMU, restricted DMA descriptors |
| Peripherals and I/O | Non-safety code toggles safety output | Peripheral protection units, exclusive device ownership |
| Shared services | Common heap, logging, driver or library state | No shared writable state across partitions, or protected service with its own integrity |
| Clock, power, reset | A fault on a shared rail resets or stalls everything | Hardware-level dependent failure analysis, independent supervision |

### Partitioning Architectures

| Architecture | Isolation strength | Typical use | Notes |
| --- | --- | --- | --- |
| Separate hardware (safety MCU plus application SoC) | Strongest physical separation | Most robot controllers with a dedicated safety controller | Interaction only through a protected link |
| Separation kernel (ARINC 653 style) | Strong, deterministic | Avionics, high-assurance embedded | Static time windows and memory maps |
| Type 1 hypervisor with static partitioning | Strong, depends on hardware support | Mixed-criticality SoCs | Needs IOMMU or SMMU and interrupt controller virtualisation |
| Safety RTOS with MMU or MPU process isolation | Medium to strong | Real-time control with several integrity levels | The RTOS and its configuration must meet the highest integrity level of what it protects |
| Asymmetric multiprocessing with hardware firewalls | Medium to strong | Heterogeneous SoCs (for example safety core plus application cores) | Interconnect and shared memory interference must still be analysed |
| General-purpose OS with containers and cgroups | Weaker | Non-safety or lower-integrity isolation | [Inference] Typically not sufficient alone as the FFI mechanism for high integrity levels, though qualification efforts for Linux exist and vary |
| Language-level isolation (SPARK, safe Rust) | Complementary | Reducing memory error classes inside an element | Does not replace partitioning between elements |

```mermaid
flowchart TB
    subgraph HW["Hardware"]
        CPU["Cores with MMU or MPU"]
        IOMMU["IOMMU or SMMU"]
        TMR["Timers and Watchdog"]
    end
    subgraph SK["Separation Kernel or Hypervisor - highest integrity"]
        SCHED["Static time-window scheduler"]
        MEM["Memory map enforcement"]
        CH["Controlled channels"]
    end
    subgraph P1["Partition A: Safety Functions - ASIL D or SIL 3"]
        SAFE["Safe limits monitor"]
    end
    subgraph P2["Partition B: Motion Control - ASIL B or SIL 2"]
        CTRL["Trajectory control"]
    end
    subgraph P3["Partition C: Perception and Planning - QM"]
        PERC["ROS 2 nodes"]
    end
    HW --> SK
    SK --> P1
    SK --> P2
    SK --> P3
    P3 -.->|"validated channel"| P2
    P2 -.->|"E2E protected channel"| P1
```

### Spatial Partitioning Mechanisms

**Hardware mechanisms**

- **MMU:** Per-partition virtual address spaces with page-level permissions, including write-xor-execute policies.
- **MPU:** A fixed number of regions with base, size and access attributes, common on microcontrollers.
- **IOMMU or SMMU:** Restricts what addresses DMA-capable devices can read or write.
- **Hypervisor stage-2 translation:** Controls what physical memory each guest sees.
- **Peripheral protection units and bus firewalls:** Restrict which bus masters can reach which peripherals.
- **ECC memory:** Detects and corrects bit errors, which is a separate concern from interference but is often required alongside it.

**Software mechanisms**

- Guard pages or guard regions around stacks and buffers
- Stack canaries and stack usage monitoring
- CRC or checksum over safety-relevant configuration, rechecked periodically
- Copy-in and copy-out of data at partition boundaries, with validation
- Linker script control so each partition's code, data and stack sit in known, non-overlapping regions

**Example: Cortex-M style MPU configuration**

The following sketch shows the principle for an ARMv7-M style MPU. Register layouts differ for ARMv8-M and other architectures, so treat the values as illustrative.

```c
#include <stdint.h>

#define MPU_CTRL (*(volatile uint32_t *)0xE000ED94u)
#define MPU_RNR  (*(volatile uint32_t *)0xE000ED98u)
#define MPU_RBAR (*(volatile uint32_t *)0xE000ED9Cu)
#define MPU_RASR (*(volatile uint32_t *)0xE000EDA0u)

#define RASR_ENABLE       (1u << 0)
#define RASR_SIZE(n)      ((uint32_t)(n) << 1)   /* region size = 2^(n+1) bytes */
#define RASR_AP(ap)       ((uint32_t)(ap) << 24)
#define RASR_XN           (1u << 28)
#define RASR_S            (1u << 18)
#define RASR_C            (1u << 17)

#define AP_PRIV_RW_USER_NONE 0x1u  /* privileged RW, unprivileged no access */
#define AP_FULL_ACCESS       0x3u
#define AP_RO_ALL            0x6u

/* base must be aligned to 2^size_log2; size_log2 >= 5 (32 bytes) */
static void mpu_set_region(uint32_t idx, uint32_t base,
                           uint32_t size_log2, uint32_t attrs)
{
    MPU_RNR  = idx;
    MPU_RBAR = base & ~((1u \<\< size_log2) - 1u);
    MPU_RASR = RASR_SIZE(size_log2 - 1u) | attrs | RASR_ENABLE;
}

/* Load the MPU map for the non-safety (QM) partition before switching to it. */
void mpu_load_qm_partition(void)
{
    /* Region 0: QM code, read-only, executable */
    mpu_set_region(0, 0x08040000u, 18u, RASR_AP(AP_RO_ALL) | RASR_C);
    /* Region 1: QM RAM, read/write, never executable */
    mpu_set_region(1, 0x20010000u, 16u,
                   RASR_AP(AP_FULL_ACCESS) | RASR_XN | RASR_S | RASR_C);
    /* Region 2: safety partition RAM, no unprivileged access */
    mpu_set_region(2, 0x20000000u, 16u,
                   RASR_AP(AP_PRIV_RW_USER_NONE) | RASR_XN);

    MPU_CTRL = (1u << 2) | (1u << 0);   /* PRIVDEFENA | ENABLE */
    __asm volatile ("dsb\n isb" ::: "memory");
}
```

**Design points**

- The code that programs the MPU runs in privileged mode and is part of the safety-critical trusted computing base. It inherits the highest integrity level of the partitions it protects.
- A fault in the QM partition that violates its map should trigger a memory management fault handled by trusted code, which then performs the defined fault reaction.
- Verify the configuration at startup and periodically by reading registers back and comparing them with a known-good image.

### Temporal Partitioning Mechanisms

**Scheduling approaches**

- **Static cyclic or time-triggered scheduling:** A repeating major frame is divided into fixed windows, each owned by one partition (the ARINC 653 model).
- **Budget-based scheduling:** Each element has a CPU budget per period, enforced by the kernel (for example constant bandwidth servers or sporadic servers).
- **Fixed-priority scheduling with execution time monitoring:** Priorities decide order, and a monitor enforces a maximum execution time per job.
- **Timing protection in automotive OS profiles:** AUTOSAR OS defines execution budget, inter-arrival time and resource lock time protection, which let the OS stop an element that exceeds its timing contract.

**Supporting mechanisms**

- Windowed watchdogs that must be serviced within an expected interval, ideally serviced by safety-trusted code and not by the supervised element
- Program flow monitoring (logical supervision) to detect skipped or reordered execution
- Interrupt controls: rate limiting, dedicated cores for non-safety interrupts, and masking of untrusted sources during safety windows
- Priority inheritance or ceiling protocols for shared locks, or avoiding shared locks across partitions entirely

**Timing analysis relationships**

For a fixed-priority task $i$ with worst-case execution time $C_i$, blocking time $B_i$ and a set of higher-priority tasks $hp(i)$ with periods $T_j$, the worst-case response time satisfies:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

This is solved iteratively, and schedulability requires $R_i \le D_i$ for each deadline $D_i$.

For a time-partitioned schedule with major frame length $T_{MAF}$ and window lengths $W_k$:

$$\sum_{k} W_k \le T_{MAF}$$

The fault detection and reaction chain must fit inside the fault tolerant time interval of the safety goal:

$$T_{FDTI} + T_{FRTI} \le T_{FTTI}$$

**Multicore effects**

Cores that share caches, memory controllers and interconnects can slow each other down even when software partitions never exchange data. In that case WCET is inflated beyond the isolated value:

$$C_i^{mc} = C_i^{iso} + \Delta_{interference}$$

Common mitigations:

- Assign safety and non-safety work to different cores, and avoid shared last-level cache pressure through way partitioning or page coloring where the hardware supports it
- Regulate memory bandwidth per core
- Use quality-of-service features on the interconnect
- Disable or avoid simultaneous multithreading on cores running safety work
- Measure worst-case interference with adversarial co-runners, because analytical bounds are often pessimistic or unavailable

### Information Exchange Protection

Communication between partitions of different integrity levels is a primary interference path. Whether the channel is shared memory, a message queue, a network or a fieldbus, the receiving higher-integrity element should not trust the sender or the channel.

**Protection measures against the message fault types**

| Fault | Countermeasure |
| --- | --- |
| Corruption | CRC or stronger integrity code over data and header |
| Repetition | Sequence or alive counter, rejecting a repeated value |
| Loss | Sequence counter gap detection, timeout |
| Insertion | Data ID or connection ID, sequence counter |
| Incorrect sequence | Sequence counter ordering |
| Delay | Timeout, timestamps, freshness checks |
| Masquerade or incorrect addressing | Data ID bound to sender and receiver, authentication where threats include security |
| Blocking | Non-blocking send, bounded queues, timeouts on the reader |
| Asymmetric data to multiple receivers | Single-writer data with the same protected frame, or receiver cross-checks |

Automotive profiles (AUTOSAR end-to-end protection) and industrial safety protocols implement variants of this set. The black channel principle puts these checks in the endpoints so that the intermediate network, gateways and drivers need not be developed to the higher integrity level.

```mermaid
sequenceDiagram
    participant S as Sender (QM partition)
    participant C as Channel (untrusted)
    participant R as Receiver (safety partition)
    S-\>\>C: frame with data ID, counter, payload, CRC
    C->>R: frame (may be corrupted, repeated, lost or delayed)
    R->>R: check CRC, data ID, counter step, freshness
    alt all checks pass
        R->>R: accept and use payload
    else any check fails or timeout
        R->>R: discard and enter defined safe state
    end
```

**Example: protected frame check (Python simulation)**

```python
from enum import Enum

class Status(Enum):
    OK = "OK"
    REPEATED = "REPEATED"
    LOST = "LOST"
    CORRUPT = "CORRUPT"
    WRONG_ID = "WRONG_ID"

def crc16_ccitt(data: bytes, crc: int = 0xFFFF) -> int:
    for b in data:
        crc ^= b << 8
        for _ in range(8):
            if crc & 0x8000:
                crc = ((crc << 1) ^ 0x1021) & 0xFFFF
            else:
                crc = (crc << 1) & 0xFFFF
    return crc

def build(data_id: int, counter: int, payload: bytes) -> bytes:
    body = bytes([data_id, counter & 0xFF]) + payload
    return body + crc16_ccitt(body).to_bytes(2, "big")

class Receiver:
    def __init__(self, data_id: int):
        self.data_id = data_id
        self.last = None

    def check(self, frame: bytes) -> Status:
        body, rx_crc = frame[:-2], int.from_bytes(frame[-2:], "big")
        if crc16_ccitt(body) != rx_crc:
            return Status.CORRUPT
        if body[0] != self.data_id:
            return Status.WRONG_ID
        cnt = body[1]
        if self.last is None:
            self.last = cnt
            return Status.OK
        delta = (cnt - self.last) & 0xFF
        if delta == 0:
            return Status.REPEATED
        self.last = cnt
        return Status.OK if delta == 1 else Status.LOST

rx = Receiver(data_id=0x2A)
f1 = build(0x2A, 1, b"\x10\x20")
f2 = build(0x2A, 2, b"\x11\x21")
f4 = build(0x2A, 4, b"\x13\x23")
bad = bytearray(f2); bad[2] ^= 0x01
other = build(0x2B, 5, b"\x00\x00")

tests = [("f1", f1), ("f2", f2), ("f2 again", f2),
         ("f4 (skipped 3)", f4), ("corrupted", bytes(bad)), ("wrong id", other)]
for name, frame in tests:
    print(f"{name:16s} -> {rx.check(frame).value}")
```

**Output**

```text
f1               -> OK
f2               -> OK
f2 again         -> REPEATED
f4 (skipped 3)   -> LOST
corrupted        -> CORRUPT
wrong id         -> WRONG_ID
```

A production implementation also needs a receive timeout (to detect delay and total loss), a defined reaction to each status, protection of the counter state itself, and an integrity code chosen for the required residual error rate. The simple CRC shown here is for illustration only.

### Hypervisors and Separation Kernels

- **Examples of approaches:** Commercial safety hypervisors and separation kernels, open source partitioning hypervisors (such as Jailhouse or Bao style static partitioning), Xen configurations with static assignment, and formally verified microkernels such as seL4. Certification evidence, supported hardware and safety manuals vary by product and version, so verify before relying on them.
- **Static partitioning** assigns cores, memory ranges and devices at configuration time and removes dynamic allocation, which simplifies the safety argument.
- **Hardware prerequisites** include two-stage address translation, an IOMMU or SMMU for DMA masters, a virtualisation-capable interrupt controller, and ideally cache partitioning or bandwidth controls.
- **What the hypervisor does not remove:** Shared caches, memory controllers, interconnects, shared interrupts and shared clocks and power. These need separate analysis.
- The hypervisor, its configuration and the code that loads it are developed to the highest integrity level among the partitions it protects.

### Reference Architecture for a Robot Controller

**Typical split**

- **Safety controller** on a safety-rated processor (often with lockstep cores) implements safety functions such as Safe Torque Off, Safe Stop 1, Safely Limited Speed and safe position monitoring, reading safety inputs and driving safety outputs directly.
- **Application processor** runs the non-safety planner, perception, fleet connectivity and UI, usually on Linux with ROS 2.
- The two sides communicate through a protected link with a black channel safety layer. The safety controller never depends on the application processor for correctness, only (at most) for requests that it validates.

**Isolation within a Linux application processor**

Even where the safety function lives elsewhere, isolating a real-time control process from best-effort workloads improves determinism and limits fault propagation.

```bash
# Boot parameters (kernel command line) to reserve CPUs 2-3 for control:
#   isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3

# Create a cgroup v2 group that confines perception to CPUs 0-1, 2 GiB RAM, 1.5 CPUs of time
sudo mkdir -p /sys/fs/cgroup/perception
echo "+cpu +memory +cpuset" | sudo tee /sys/fs/cgroup/cgroup.subtree_control
echo "0-1"           | sudo tee /sys/fs/cgroup/perception/cpuset.cpus
echo "2G"            | sudo tee /sys/fs/cgroup/perception/memory.max
echo "150000 100000" | sudo tee /sys/fs/cgroup/perception/cpu.max

# Move a perception process into the group
echo "$PERCEPTION_PID" | sudo tee /sys/fs/cgroup/perception/cgroup.procs
```

```c
/* Real-time control process: pin to isolated core, real-time priority, lock memory */
#define _GNU_SOURCE
#include <sched.h>
#include <sys/mman.h>
#include <stdio.h>

int setup_control_process(void)
{
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(2, &set);
    if (sched_setaffinity(0, sizeof(set), &set) != 0) { perror("affinity"); return -1; }

    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) { perror("sched"); return -1; }

    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) { perror("mlockall"); return -1; }
    return 0;
}
```

Behaviour depends on kernel version, configuration (for example real-time patches) and hardware. Additional measures include assigning interrupt affinity away from isolated cores, using separate process address spaces, and applying mandatory access control and syscall filtering to non-safety processes. [Inference] These measures reduce interference and improve determinism but are generally not accepted as sole evidence of FFI for high integrity levels without additional qualification.

### Building the FFI Argument

```mermaid
flowchart TD
    A["Identify elements and integrity levels"] --> B{"Different levels share an execution context?"}
    B -- "No" --> C["Coexistence argument not needed"]
    B -- "Yes" --> D["Identify shared resources"]
    D --> E["Dependent failure analysis"]
    E --> F["Select spatial, temporal and communication mechanisms"]
    F --> G["Develop mechanisms at highest protected integrity level"]
    G --> H["Verify: fault injection, timing analysis, configuration checks"]
    H --> I{"Evidence sufficient?"}
    I -- "No" --> F
    I -- "Yes" --> J["Document in safety case"]
    I -- "Cannot be shown" --> K["Raise all elements to highest integrity level"]
```

**Steps**

1. **Define elements and boundaries.** List the software elements, the integrity level of each, and the safety requirements they must preserve.
2. **Enumerate shared resources.** Include CPU, memory, caches, buses, interrupts, DMA, peripherals, clocks, power, reset, shared libraries, and shared data.
3. **Perform dependent failure analysis.** For each shared resource and interference category, ask how a fault in the lower-integrity element could affect the protected element, and how it would be detected or prevented.
4. **Allocate mechanisms.** Map each identified interference path to a spatial, temporal or communication mechanism, and derive safety requirements for the mechanism.
5. **Develop the enforcing mechanism to the right level.** The kernel, hypervisor, MPU or MMU configuration code, scheduler configuration and monitors must meet the highest integrity level of any element they protect.
6. **Verify.** Combine analysis and test (see below).
7. **Record the argument.** A goal structure works well: the top claim is that the lower-integrity element cannot violate the protected safety requirements. Sub-claims address memory, timing and information exchange, supported by evidence from design reviews, analysis and test results.
8. **Manage change.** Changes to partition maps, budgets, scheduling or the middleware must re-trigger the relevant parts of the analysis.

### Verification Techniques

| Technique | Addresses | Evidence produced |
| --- | --- | --- |
| Fault injection (wild writes, stack overflow, infinite loop, interrupt storm, message flood) | All categories | Demonstrates detection or containment and the defined reaction |
| Negative tests from the QM partition (attempt to write protected memory, access a protected peripheral, call a privileged service with bad arguments) | Memory, I/O | Shows faults trap in trusted code |
| WCET and response time analysis, including adversarial co-runners | Timing | Bounds on execution time and interference |
| Static analysis for runtime errors and coding rule compliance | Memory, timing inside an element | Reduces the likelihood of faults that attempt interference |
| Linker map and configuration review | Memory | Confirms partition regions do not overlap and permissions are as designed |
| Startup and periodic configuration integrity checks | Memory, configuration | Detects corruption of protection settings |
| Review of the enforcing mechanism against its own safety requirements | All | Shows mechanism meets required integrity |
| Long-duration stress and soak testing | Timing, resource exhaustion | Surfaces rare interleavings and leaks |
| Formal methods (information flow, kernel proofs) where available | Memory, information flow | Strong evidence for specific properties within the proof's assumptions |

### Common Pitfalls

- **Trusting pointers and sizes from a lower-integrity caller.** A privileged service that dereferences caller-supplied addresses can be tricked into writing protected memory. Validate ranges, copy data across the boundary, and beware of time-of-check to time-of-use changes.
- **Letting the supervised element service its own watchdog.** A runaway task can keep the watchdog satisfied. Service it from independent, trusted code that checks progress.
- **Forgetting DMA and other bus masters.** Memory protection for CPUs does not restrain a misconfigured DMA engine unless an IOMMU or equivalent protects it.
- **Overlooking shared writable state.** Common heaps, logging buffers, drivers and libraries can carry faults between partitions.
- **Assuming virtualisation equals isolation.** Shared caches, memory bandwidth and interrupts can still couple partitions in time.
- **Ignoring multicore timing effects.** WCET measured on an idle system can be far from the worst case with competing cores.
- **Unprotected configuration.** If a lower-integrity element can alter MPU settings, scheduling tables or channel parameters, the mechanisms are void.
- **Hardware common causes.** Shared power, clock and reset lines need hardware-level dependent failure analysis. Software partitioning cannot address them.
- **Unclear fault reaction.** Detecting interference is not enough. The reaction (restart the partition, degrade function, enter a safe state) must be defined, timed within the fault tolerant time interval, and itself protected.
- **Debug and update paths.** Debug ports, bootloaders and update mechanisms can bypass partitioning if left open.

**Key Points**

- FFI lets software of different integrity levels coexist by showing that faults cannot cascade from the lower to the higher one. Without it, everything in the same context is treated at the highest level.
- Interference is analysed in three categories (timing and execution, memory, information exchange) across every shared resource, including hardware resources invisible to the software architecture.
- Partitioning combines spatial isolation (MMU, MPU, IOMMU), temporal isolation (time windows, budgets, monitors) and protected communication (end-to-end checks, black channel).
- The mechanisms that enforce isolation, including kernel, hypervisor, MPU configuration and monitors, are safety-critical and are developed to the highest integrity level of what they protect.
- Multicore and shared-bus effects can undermine temporal guarantees, so measure and bound interference with adversarial workloads.
- The argument rests on analysis plus evidence: dependent failure analysis, fault injection, timing analysis and configuration verification, recorded in the safety case.
- In robotic systems, the most robust pattern is often a dedicated safety controller with a protected link to the application processor, with partitioning applied inside each processor as needed.

**Next Steps**

**Related Topics**

- Dependent failure analysis and common cause failure assessment
- ASIL decomposition and independence of redundant channels
- ARINC 653 partition scheduling and APEX services
- Hypervisor-based mixed-criticality system design
- Multicore interference analysis and cache and bandwidth partitioning
- Worst-case execution time analysis and schedulability analysis
- AUTOSAR OS memory protection and timing protection
- End-to-end protection and black channel safety communication
- Safety-rated Linux and real-time Linux configuration
- Memory-safe languages in safety-critical software (SPARK, Rust)
- Safety case construction with Goal Structuring Notation
- Fault injection and robustness testing frameworks
- Software tool qualification for partitioning and analysis tools