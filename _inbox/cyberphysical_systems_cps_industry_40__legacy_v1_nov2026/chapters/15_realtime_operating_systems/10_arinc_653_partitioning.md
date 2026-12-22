## ARINC 653 Partitioning

### Overview

ARINC 653 is an avionics standard for **Integrated Modular Avionics (IMA)**. It defines a software architecture in which multiple applications of different criticality levels share one computing platform without interfering with each other. The mechanism is **partitioning**, which has two enforced dimensions:

- **Spatial partitioning:** each partition owns a protected memory region and cannot read or write another partition's code, data, or stack.
- **Temporal partitioning:** each partition receives a guaranteed, fixed slice of processor time. No partition can steal time from another or delay it.

The standard also defines an application-to-OS interface (**APEX**, APplication/EXecutive), a **Health Monitoring (HM)** framework for fault containment, and configuration tables that statically define the whole system. The concept maps well onto cyber-physical systems that consolidate safety-critical control, monitoring, and connectivity onto shared hardware, which is a common goal in Industry 4.0 platforms.

**Key Points**

- Partitioning is **static**: memory maps, schedules, and communication channels are fixed at configuration time, which supports certification and determinism.
- A **partition** is the unit of isolation, analogous to a process address space plus a guaranteed time budget. Each partition contains one or more **processes** (tasks) that the partition's own scheduler runs.
- Partitions communicate only through OS-mediated **ports** and **channels**, never through shared memory that the application controls directly.
- The goal is **robust partitioning**: a fault in one partition must not propagate to others, which lets software of different Design Assurance Levels (DAL) coexist.

### Standard Structure

ARINC 653 is published in several parts. Content and numbering vary by supplement revision, so check the current edition.

| Part | Title (typical) | Content |
| --- | --- | --- |
| Part 0 | Overview of ARINC 653 | Introduction and concepts |
| Part 1 | Required Services | APEX services: partition, process, time, ports, intra-partition communication, health monitoring |
| Part 2 | Extended Services | Optional services such as file system, logbook, service access points, multiple module schedules |
| Part 3 | Conformity Test Specification | Test procedures for Part 1 and Part 2 conformance |
| Part 4 | Subset Services | A reduced service set for smaller safety-critical systems |
| Part 5 | Core Software Recommended Capabilities | Guidance on core-software capabilities supporting the architecture |

Later supplements to Part 1 add features such as an XML configuration format and multicore considerations (version-dependent).

### Architecture

An ARINC 653 **module** is a hardware platform plus the core software that hosts partitions. The layers are:

1. **Hardware:** CPU, MMU/MPU, hardware timer, I/O devices.
2. **Core module software:** partition scheduler, memory manager, port/channel manager, Health Monitor, and device or I/O handling. This is typically a safety-certified kernel or hypervisor.
3. **APEX interface:** the standardized service API that applications call.
4. **Partitions:** application code, sometimes with a partition-level runtime such as an Ada, C, or POSIX layer.

```mermaid
flowchart TB
    subgraph P1["Partition 1 - Flight Control, DAL A"]
        A1["Application Processes"] --> B1["APEX Interface"]
    end
    subgraph P2["Partition 2 - Cabin Display, DAL C"]
        A2["Application Processes"] --> B2["APEX Interface"]
    end
    subgraph P3["Partition 3 - Maintenance, DAL D"]
        A3["Application Processes"] --> B3["APEX Interface"]
    end
    B1 --> K["Core Module Software: Partition Scheduler, Memory Manager, Port and Channel Manager, Health Monitor"]
    B2 --> K
    B3 --> K
    K --> H["Hardware: CPU, MMU or MPU, Timer, I/O Devices"]
```

### Spatial Partitioning

Spatial partitioning is enforced by the hardware **Memory Management Unit (MMU)** or **Memory Protection Unit (MPU)**, configured by the core software from the system's configuration tables.

**Mechanisms**

- Each partition has its own memory regions (code, read-only data, read/write data, stack, heap) with explicit permissions: read, write, execute.
- Partition code runs in a lower-privilege CPU mode (user mode). Only the core software runs in the privileged mode.
- An illegal access (write to code, access outside the partition's regions, or execution of data) raises a hardware exception. The core software captures it and passes it to the Health Monitor as a `MEMORY_VIOLATION`.
- Device registers are mapped only into the partitions authorized to use them. DMA-capable devices must be constrained (for example by an IOMMU) or controlled by trusted code, because DMA can bypass the CPU's MMU. Whether this is available depends on the platform.

**Typical Memory Map (Illustrative)**

| Region | Partition | Permissions | Size |
| --- | --- | --- | --- |
| Kernel code/data | Core software | Privileged only | 1 MiB |
| FCS_CODE | Flight Control | R-X | 1 MiB |
| FCS_DATA | Flight Control | RW- | 512 KiB |
| DISP_CODE | Display | R-X | 4 MiB |
| DISP_DATA | Display | RW- | 8 MiB |
| Port buffers | Core software | Mediated via APEX | As configured |

Memory used by ports is owned and copied by the core software. A partition never receives a pointer into another partition's memory.

### Temporal Partitioning

Temporal partitioning gives each partition deterministic CPU access through a **static, cyclic, time-triggered schedule** defined at the module level.

**Terminology**

- **Major Frame (MAF):** the schedule repeats every MAF. It is usually the least common multiple of the partition periods.
- **Partition window:** a contiguous time interval, with a start offset and a duration, during which one partition owns the CPU.
- **Partition period** $T_i$ and **duration** $D_i$: the partition must receive a window of at least $D_i$ every $T_i$.

The core software preempts a partition when its window ends, regardless of what its processes are doing. An overrunning partition cannot delay the next one. Implementations differ in whether unused window time is returned to an idle loop or reclaimed, and the standard's intent is that it is **not** donated to other partitions.

**Schedule Constraints**

$$MAF = \operatorname{lcm}(T_1, T_2, \dots, T_n)$$



$$\sum_{k=1}^{n_w} d_k + \sum_{k=1}^{n_w} \delta_{cs,k} \le MAF$$

Here $d_k$ is the duration of window $k$, $n_w$ is the number of windows per MAF, and $\delta_{cs,k}$ is the partition-switch overhead. Some implementations account for this overhead inside the window and some outside, so check the vendor documentation.

The time budget of partition $i$ per MAF is:

$$B_i = \frac{MAF}{T_i} \cdot D_i$$

The utilization of the schedule is:

$$U = \sum_{i=1}^{n} \frac{D_i}{T_i}$$

### Worked Example: Schedule Design

**Example**

A module hosts four partitions with a 100 ms Major Frame.

| Partition | Name | Period $T_i$ | Duration $D_i$ | Windows per MAF |
| --- | --- | --- | --- | --- |
| P1 | Flight Control | 25 ms | 6 ms | 4 |
| P2 | Navigation | 50 ms | 8 ms | 2 |
| P3 | Display | 100 ms | 20 ms (split in two 10 ms windows) | 2 |
| P4 | Maintenance | 100 ms | 8 ms | 1 |

Window table (offsets in ms from MAF start; switch overhead is assumed to be included in each duration):

| Offset | Duration | Partition |
| --- | --- | --- |
| 0 | 6 | P1 |
| 6 | 8 | P2 |
| 14 | 10 | P3 |
| 25 | 6 | P1 |
| 31 | 10 | P3 |
| 41 | 8 | P4 |
| 50 | 6 | P1 |
| 56 | 8 | P2 |
| 75 | 6 | P1 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 830 270" width="830" height="270" font-family="sans-serif" font-size="12">
<text x="415" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Module Schedule over One 100 ms Major Frame (svg_diagram)</text>
<line x1="70" y1="38" x2="70" y2="215" stroke="currentColor" stroke-opacity="0.5" stroke-dasharray="4 3" />
<line x1="245" y1="38" x2="245" y2="215" stroke="currentColor" stroke-opacity="0.2" stroke-dasharray="4 3" />
<line x1="420" y1="38" x2="420" y2="215" stroke="currentColor" stroke-opacity="0.2" stroke-dasharray="4 3" />
<line x1="595" y1="38" x2="595" y2="215" stroke="currentColor" stroke-opacity="0.2" stroke-dasharray="4 3" />
<line x1="770" y1="38" x2="770" y2="215" stroke="currentColor" stroke-opacity="0.5" stroke-dasharray="4 3" />
<text x="8" y="69" fill="currentColor">P1 Flight Ctrl</text>
<text x="8" y="109" fill="currentColor">P2 Navigation</text>
<text x="8" y="149" fill="currentColor">P3 Display</text>
<text x="8" y="189" fill="currentColor">P4 Maintenance</text>
<line x1="70" y1="78" x2="770" y2="78" stroke="currentColor" stroke-opacity="0.2" />
<line x1="70" y1="118" x2="770" y2="118" stroke="currentColor" stroke-opacity="0.2" />
<line x1="70" y1="158" x2="770" y2="158" stroke="currentColor" stroke-opacity="0.2" />
<line x1="70" y1="198" x2="770" y2="198" stroke="currentColor" stroke-opacity="0.2" />
<rect x="70" y="50" width="42" height="28" fill="#9ecae1" stroke="#31688e" />
<rect x="245" y="50" width="42" height="28" fill="#9ecae1" stroke="#31688e" />
<rect x="420" y="50" width="42" height="28" fill="#9ecae1" stroke="#31688e" />
<rect x="595" y="50" width="42" height="28" fill="#9ecae1" stroke="#31688e" />
<text x="91" y="68" text-anchor="middle" fill="#111">6 ms</text>
<text x="266" y="68" text-anchor="middle" fill="#111">6 ms</text>
<text x="441" y="68" text-anchor="middle" fill="#111">6 ms</text>
<text x="616" y="68" text-anchor="middle" fill="#111">6 ms</text>
<rect x="112" y="90" width="56" height="28" fill="#a1d99b" stroke="#2e7d32" />
<rect x="462" y="90" width="56" height="28" fill="#a1d99b" stroke="#2e7d32" />
<text x="140" y="108" text-anchor="middle" fill="#111">8 ms</text>
<text x="490" y="108" text-anchor="middle" fill="#111">8 ms</text>
<rect x="168" y="130" width="70" height="28" fill="#fdd0a2" stroke="#b45f06" />
<rect x="287" y="130" width="70" height="28" fill="#fdd0a2" stroke="#b45f06" />
<text x="203" y="148" text-anchor="middle" fill="#111">10 ms</text>
<text x="322" y="148" text-anchor="middle" fill="#111">10 ms</text>
<rect x="357" y="170" width="56" height="28" fill="#dadaeb" stroke="#54278f" />
<text x="385" y="188" text-anchor="middle" fill="#111">8 ms</text>
<line x1="70" y1="215" x2="770" y2="215" stroke="currentColor" />
<line x1="70" y1="215" x2="70" y2="221" stroke="currentColor" />
<line x1="245" y1="215" x2="245" y2="221" stroke="currentColor" />
<line x1="420" y1="215" x2="420" y2="221" stroke="currentColor" />
<line x1="595" y1="215" x2="595" y2="221" stroke="currentColor" />
<line x1="770" y1="215" x2="770" y2="221" stroke="currentColor" />
<text x="70" y="236" text-anchor="middle" fill="currentColor">0</text>
<text x="245" y="236" text-anchor="middle" fill="currentColor">25</text>
<text x="420" y="236" text-anchor="middle" fill="currentColor">50</text>
<text x="595" y="236" text-anchor="middle" fill="currentColor">75</text>
<text x="770" y="236" text-anchor="middle" fill="currentColor">100 ms</text>
<text x="415" y="258" text-anchor="middle" fill="currentColor">Allocated 68 ms, unallocated slack 32 ms, schedule utilization U = 0.68</text>
</svg>

**Output**

Allocated time and utilization:

$$U = \frac{6}{25} + \frac{8}{50} + \frac{20}{100} + \frac{8}{100} = 0.24 + 0.16 + 0.20 + 0.08 = 0.68$$

Maximum gap ("blackout") between consecutive windows of the same partition, including wrap-around into the next MAF:

| Partition | Window intervals (ms) | Largest gap $G_i$ |
| --- | --- | --- |
| P1 | [0,6) [25,31) [50,56) [75,81) | 19 ms |
| P2 | [6,14) [56,64) | 42 ms |
| P3 | [14,24) [31,41) | 73 ms (from 41 to 114) |
| P4 | [41,49) | 92 ms |

(P1's windows are 6 ms long, so the 75 ms window ends at 81 ms. The gap to the next MAF's window at 100 is 19 ms.)

### Response-Time Reasoning Inside a Partition

Consider a single process with worst-case execution time $C$ inside a partition that gets exactly one window of length $D$ every period $T$ (uniformly spaced), with no competing processes and negligible overhead. The worst case occurs when the process is released immediately after the window closes. Its worst-case response time is:

$$R_{max} = C + \left\lceil \frac{C}{D} \right\rceil (T - D)$$

For P1 ($D = 6$ ms, $T = 25$ ms):

- $C = 4$ ms: $R_{max} = 4 + 1 \times 19 = 23$ ms.
- $C = 10$ ms: $R_{max} = 10 + 2 \times 19 = 48$ ms. The process waits 19 ms, runs 6 ms, waits 19 ms, then runs the remaining 4 ms.

With multiple processes, preemption by higher-priority processes adds interference terms that must be analysed against the partition's supply of time. Hierarchical scheduling analysis commonly uses the partition's supply bound function. For non-uniform window layouts, exact analysis uses the actual window table rather than the uniform-spacing formula.

### Partition Operating Modes

A partition is always in one of four modes. The mode determines which resources can be created and whether process scheduling is active.

| Mode | Description |
| --- | --- |
| `IDLE` | Partition is not executing. Its windows are not used for execution. |
| `COLD_START` | Initialization after a cold restart. Only the initialization context runs, and resources are created. |
| `WARM_START` | Initialization after a warm restart, with the partition's state partially preserved if the implementation allows. |
| `NORMAL` | All created processes are eligible for scheduling. Resource creation is no longer allowed. |

```mermaid
stateDiagram-v2
    [*] --> COLD_START: Module power-on or reset
    COLD_START --> NORMAL: SET_PARTITION_MODE NORMAL
    WARM_START --> NORMAL: SET_PARTITION_MODE NORMAL
    NORMAL --> COLD_START: Restart request or HM action
    NORMAL --> WARM_START: Restart request or HM action
    NORMAL --> IDLE: SET_PARTITION_MODE IDLE or HM shutdown
    COLD_START --> IDLE: SET_PARTITION_MODE IDLE
    WARM_START --> IDLE: SET_PARTITION_MODE IDLE
    IDLE --> COLD_START: Restart by module-level action
```

**Note:** Creating processes, ports, buffers, and other resources is restricted to the initialization modes. A resource-creation call in `NORMAL` mode returns `INVALID_MODE`. The exact set of permitted calls per mode can vary with the standard's supplement.

### Process Model Inside a Partition

A partition contains multiple **processes** that share the partition's address space. The partition's own scheduler runs them with **fixed-priority preemptive scheduling**, and same-priority processes are served FIFO by ready time. A partition cannot see or affect other partitions' processes.

**Process Attributes**

| Attribute | Meaning |
| --- | --- |
| `NAME` | Process identifier |
| `ENTRY_POINT` | Start address of the process |
| `STACK_SIZE` | Stack size in bytes |
| `BASE_PRIORITY` | Initial priority |
| `PERIOD` | Release period in nanoseconds, or `INFINITE_TIME_VALUE` for aperiodic |
| `TIME_CAPACITY` | Relative deadline budget, or `INFINITE_TIME_VALUE` |
| `DEADLINE` | `HARD` or `SOFT` |

**Process States:** `DORMANT`, `READY`, `RUNNING`, `WAITING`.

**Key Services (APEX):** `CREATE_PROCESS`, `START`, `DELAYED_START`, `STOP`, `STOP_SELF`, `SUSPEND`, `RESUME`, `SET_PRIORITY`, `PERIODIC_WAIT`, `TIMED_WAIT`, `GET_TIME`, `REPLENISH`, `LOCK_PREEMPTION`, `UNLOCK_PREEMPTION`.

`SYSTEM_TIME_TYPE` is a signed 64-bit nanosecond value in the standard's C binding. Real time keeps advancing while a partition is not scheduled, so a process deadline can expire while the partition is inactive. Detection of that expiry typically occurs once the partition is next scheduled, though implementation details vary.

### Intra-Partition Communication and Synchronization

Processes inside one partition communicate and synchronize with APEX objects:

| Object | Purpose |
| --- | --- |
| Buffer | Bounded FIFO message queue between processes |
| Blackboard | Single-message display board; the latest message is held until cleared |
| Semaphore | Counting semaphore with priority or FIFO wait queue |
| Event | Binary condition flag to signal state changes |
| Mutex | Mutual exclusion with priority-based waiting (provided in later supplements) |

These objects live entirely within the partition's memory and do not cross partition boundaries.

### Inter-Partition Communication

Partitions exchange data only through **ports** connected by **channels**. The channels and their endpoints are defined statically in the configuration tables. Partitions cannot create or reroute them at run time. The core software copies messages between partition memory spaces.

**Port Types**

| Property | Sampling Port | Queuing Port |
| --- | --- | --- |
| Message storage | Exactly one message, overwritten by each new write | FIFO queue with configured depth |
| Reading | Non-destructive, returns the latest value | Destructive, removes the oldest message |
| Typical use | Periodic state data (sensor values, aircraft state) | Event or command streams where no message may be lost |
| Validity | `VALID` or `INVALID` based on message age versus `REFRESH_PERIOD` | Not applicable |
| Blocking | Never blocks | Optional blocking with timeout on send or receive |
| Fan-out | One source to one or more destinations | One source to one destination |
| Overflow | Not applicable | Send fails with timeout or `INVALID_CONFIG`-class status if the queue is full; behavior depends on the timeout |

```mermaid
flowchart LR
    S["Source Partition: Sampling Port SOURCE"] -->|"Sampling Channel"| D1["Destination Partition A: Sampling Port DESTINATION"]
    S -->|"Sampling Channel"| D2["Destination Partition B: Sampling Port DESTINATION"]
    Q1["Producer Partition: Queuing Port SOURCE"] -->|"Queuing Channel, FIFO"| Q2["Consumer Partition: Queuing Port DESTINATION"]
```

**Properties and Design Guidance**

- Because messages are copied and not shared, a faulty sender cannot corrupt the receiver's memory. It can only supply bad data, so receivers should validate content (range checks, sequence counters, CRCs).
- Sampling ports avoid backpressure, so a slow consumer never blocks a producer. This is important for temporal isolation.
- A queuing port with a blocking receive uses the partition's own time budget while it waits, so a waiting process consumes no time from other partitions.
- Messages between modules (separate computing platforms) typically travel over a deterministic network such as AFDX (ARINC 664 Part 7), accessed through the same port abstraction.

### Health Monitoring

The **Health Monitor (HM)** detects, contains, and recovers from faults according to static HM tables.

**Typical Error Codes:** `DEADLINE_MISSED`, `APPLICATION_ERROR`, `NUMERIC_ERROR`, `ILLEGAL_REQUEST`, `STACK_OVERFLOW`, `MEMORY_VIOLATION`, `HARDWARE_FAULT`, `POWER_FAIL`.

**Levels of Handling**

| Level | Scope | Example recovery actions |
| --- | --- | --- |
| Process | One process in a partition | Application error handler runs: stop and restart the process, log, or escalate |
| Partition | A whole partition | `IGNORE`, `IDLE`, `COLD_START`, `WARM_START` |
| Module | The whole module | `IGNORE`, `SHUTDOWN`, `RESET` |

```mermaid
flowchart TD
    E["Fault detected: deadline miss, memory violation, numeric error, hardware fault"] --> T["HM table lookup: error code and system state"]
    T -->|"Process level"| H1{"Error handler process created?"}
    H1 -->|"Yes"| H2["Handler runs: stop or restart process, log, or escalate"]
    H1 -->|"No"| P["Escalate to partition level"]
    H2 -->|"Escalate"| P
    T -->|"Partition level"| P
    P --> PA["Action: IGNORE, IDLE, COLD_START, WARM_START"]
    T -->|"Module level"| M["Action: IGNORE, SHUTDOWN, RESET"]
```

**Example HM Table (Illustrative)**

| Error | Detected by | Level | Action |
| --- | --- | --- | --- |
| `DEADLINE_MISSED` | Partition scheduler | Process | Invoke error handler; handler restarts process |
| `MEMORY_VIOLATION` | MMU fault | Partition | `COLD_START` of the faulting partition |
| `STACK_OVERFLOW` | Stack guard | Process | Error handler stops and restarts process |
| `HARDWARE_FAULT` | CPU/bus error | Module | `RESET` |
| `POWER_FAIL` | Power monitor | Module | Orderly `SHUTDOWN` |

The module integrator owns the module-level HM table, and each application supplier owns its partition's HM table and error handler.

### Configuration Tables

All partitioning aspects are defined in configuration data, typically XML with vendor tools to validate and generate binary tables. The snippet below is **illustrative and simplified**. Element and attribute names differ between standard revisions and vendors.

```xml
<Module Name="FMS_MODULE" MajorFrameSeconds="0.100">

  <Partition Id="1" Name="FCS" Criticality="LEVEL_A" EntryPoint="partition_entry">
    <MemoryRegion Name="FCS_CODE" Size="0x00100000" Access="EXECUTE_READ"/>
    <MemoryRegion Name="FCS_DATA" Size="0x00080000" Access="READ_WRITE"/>
    <SamplingPort Name="IMU_IN" Direction="DESTINATION"
                  MaxMessageSize="12" RefreshPeriodSeconds="0.050"/>
    <QueuingPort  Name="CMD_OUT" Direction="SOURCE"
                  MaxMessageSize="16" MaxNbMessages="8"/>
  </Partition>

  <!-- Partitions 2..4 omitted for brevity -->

  <Schedule Name="NOMINAL">
    <Window PartitionId="1" OffsetSeconds="0.000" DurationSeconds="0.006"/>
    <Window PartitionId="2" OffsetSeconds="0.006" DurationSeconds="0.008"/>
    <Window PartitionId="3" OffsetSeconds="0.014" DurationSeconds="0.010"/>
    <Window PartitionId="1" OffsetSeconds="0.025" DurationSeconds="0.006"/>
    <!-- remaining windows omitted -->
  </Schedule>

  <Connection Name="IMU_CHANNEL">
    <Source Partition="IMU_SRC" Port="IMU_OUT"/>
    <Destination Partition="FCS" Port="IMU_IN"/>
  </Connection>

  <HealthMonitor>
    <ModuleTable>...</ModuleTable>
    <PartitionTable PartitionId="1">...</PartitionTable>
  </HealthMonitor>
</Module>
```

Port names used in application code (`"IMU_IN"`, `"CMD_OUT"`) must match the configuration exactly.

### APEX Programming Example

**Example**

A flight-control partition reads a sampling port, computes a command, and sends it through a queuing port. The C code follows the ARINC 653 C binding style. The header file name and some types are vendor-specific, and exact signatures should be checked against the target platform's APEX implementation.

```c
#include <string.h>
#include "apex_api.h"   /* vendor-specific APEX header */

typedef struct { float roll, pitch, yaw; } imu_msg_t;                  /* 12 bytes */
typedef struct { float aileron, elevator, rudder; unsigned seq; } cmd_msg_t; /* 16 bytes */

static SAMPLING_PORT_ID_TYPE g_imu_in;
static QUEUING_PORT_ID_TYPE  g_cmd_out;
static PROCESS_ID_TYPE       g_ctrl_pid;

extern void compute_control_law(const imu_msg_t *in, cmd_msg_t *out);
extern void enter_degraded_mode(void);

static void control_process(void)
{
    RETURN_CODE_TYPE rc;
    imu_msg_t        imu;
    cmd_msg_t        cmd = {0};
    MESSAGE_SIZE_TYPE len;
    VALIDITY_TYPE    validity;

    for (;;) {
        READ_SAMPLING_MESSAGE(g_imu_in, (MESSAGE_ADDR_TYPE)&imu,
                              &len, &validity, &rc);

        if (rc == NO_ERROR && validity == VALID) {
            compute_control_law(&imu, &cmd);
            cmd.seq++;
            /* Timeout 0: do not block if the queue is full */
            SEND_QUEUING_MESSAGE(g_cmd_out, (MESSAGE_ADDR_TYPE)&cmd,
                                 sizeof cmd, 0, &rc);
        } else {
            enter_degraded_mode();      /* stale or missing input */
        }

        PERIODIC_WAIT(&rc);             /* sleep until next period */
    }
}

static void error_handler(void)
{
    ERROR_STATUS_TYPE status;
    RETURN_CODE_TYPE  rc;

    GET_ERROR_STATUS(&status, &rc);
    switch (status.ERROR_CODE) {
        case DEADLINE_MISSED:
            /* Application-defined policy: log, restart process, or escalate */
            break;
        default:
            break;
    }
}

void partition_entry(void)              /* runs in COLD_START or WARM_START */
{
    RETURN_CODE_TYPE       rc;
    PROCESS_ATTRIBUTE_TYPE attr;

    CREATE_SAMPLING_PORT("IMU_IN", sizeof(imu_msg_t), DESTINATION,
                         50000000LL /* 50 ms refresh */, &g_imu_in, &rc);

    CREATE_QUEUING_PORT("CMD_OUT", sizeof(cmd_msg_t), 8, SOURCE,
                        FIFO, &g_cmd_out, &rc);

    CREATE_ERROR_HANDLER((SYSTEM_ADDRESS_TYPE)error_handler, 4096, &rc);

    memset(&attr, 0, sizeof attr);
    strncpy(attr.NAME, "CTRL", sizeof attr.NAME - 1);
    attr.ENTRY_POINT   = (SYSTEM_ADDRESS_TYPE)control_process;
    attr.STACK_SIZE    = 8192;
    attr.BASE_PRIORITY = 10;
    attr.PERIOD        = 25000000LL;    /* 25 ms, matches partition period */
    attr.TIME_CAPACITY = 6000000LL;     /* 6 ms deadline budget */
    attr.DEADLINE      = HARD;

    CREATE_PROCESS(&attr, &g_ctrl_pid, &rc);
    START(g_ctrl_pid, &rc);

    SET_PARTITION_MODE(NORMAL, &rc);    /* leave initialization; scheduling begins */
}
```

**Notes**

- Resource creation (`CREATE_*`) is done only during initialization, before `SET_PARTITION_MODE(NORMAL)`.
- The return code of every APEX call should be checked in production code. It is omitted for most calls above to keep the example short.
- Periodic release timing relative to partition windows depends on the implementation and on `START` versus `DELAYED_START` semantics.

### Multicore Considerations

Multicore processors improve throughput and consolidation, but they introduce **interference channels** that can break temporal isolation:

- Shared last-level caches, memory controllers, and interconnects mean one core's memory traffic can slow another's.
- Shared peripherals and DMA engines add contention points.
- Cache and TLB state left by the previous partition can lengthen the next partition's execution.

**Common Mitigations**

- Core pinning and static partition-to-core assignment.
- Cache partitioning (for example, page coloring), where the hardware or software supports it.
- Memory bandwidth regulation and bounded-interference WCET analysis.
- Synchronized partition windows across cores, in which all cores switch partitions together (a simple approach that limits interference to within the same partition).

Certification guidance for multicore avionics processors includes CAST-32A and the derived regulatory documents (EASA AMC 20-193 and FAA AC 20-193). Later ARINC 653 supplements address multicore, though the details are version-dependent.

### Certification and Robust Partitioning

- **DO-178C** (software) assigns Design Assurance Levels from A (catastrophic failure condition) to E (no safety effect). Partitioning allows software of different levels to share a platform, with the lower-level software not required to meet higher-level objectives, provided the partitioning argument holds.
- **DO-297 / ED-124** (IMA guidance) supports incremental acceptance. Platform suppliers, application suppliers, and integrators produce and reuse certification evidence independently.
- **FAA AC 20-170** gives US guidance on IMA development and approval.
- The partitioning argument typically covers spatial isolation, temporal isolation, correct communication channels, and fault containment through the HM.

### Implementations

| Product | Notes |
| --- | --- |
| VxWorks 653 | Commercial ARINC 653 RTOS (Wind River) |
| INTEGRITY-178 | Commercial separation-kernel RTOS (Green Hills) |
| PikeOS | Commercial separation kernel and hypervisor (SYSGO) |
| LynxOS-178 | Commercial RTOS with ARINC 653 support (Lynx) |
| DEOS | Time- and space-partitioned RTOS (DDC-I) |
| XtratuM | Hypervisor with ARINC 653-style partitioning, used in space and research |
| POK | Open-source partitioned kernel for research and teaching |

Product capabilities, certification status, and supported processors vary by version and should be verified with each vendor.

### Application to CPS and Industry 4.0

ARINC 653 targets avionics, but the pattern of static time and space partitioning applies to other cyber-physical domains:

- **Industrial controllers:** consolidating a safety PLC function, a motion-control loop, and an IIoT/OPC UA gateway on one multicore SoC, with the gateway isolated from the control loop. [Inference] This is an architectural mapping rather than a requirement of ARINC 653 itself.
- **Space systems:** time- and space-partitioned onboard software (for example, hypervisor-based platforms).
- **Rail and automotive:** mixed-criticality consolidation using separation kernels or hypervisors, with domain safety standards (EN 50128, ISO 26262) governing the assurance argument. AUTOSAR OS offers comparable memory and timing protection but a different configuration model.
- **Cybersecurity:** partitioning also reduces the attack surface, since a compromised network-facing partition cannot reach control-loop memory. The security argument also depends on the correctness of the kernel and its configuration.

### Design Workflow

1. **Identify functions and criticality:** assign each function a DAL (or safety level) and group them into partitions.
2. **Budget resources:** estimate WCET per process and memory per partition, including stack, heap, and buffers.
3. **Define periods and durations:** set partition periods from the fastest control loop that must run in each partition, and compute the MAF.
4. **Generate the schedule:** place windows to satisfy periods, minimize blackout gaps, and leave slack. Account for partition-switch overhead.
5. **Define channels:** specify port names, directions, message sizes, queue depths, and refresh periods.
6. **Author HM tables:** define module, partition, and process-level responses for each error code.
7. **Validate:** verify configuration with the vendor tool, run schedulability analysis, and test with fault injection (deadline overrun, illegal access, queue overflow).
8. **Integrate and certify:** supply per-partition evidence and the integrator's partitioning argument.

### Common Pitfalls

- **Ignoring switch overhead and cache effects:** partition windows that look feasible on paper may overrun in practice after cache and TLB refill.
- **Stale sampling data:** a consumer that ignores the `VALIDITY` flag may act on old data.
- **Queue overflow:** a producer that sends faster than the consumer drains can see timeouts or drops. Size queues from worst-case rates.
- **Large blackout gaps:** a partition with one long window per MAF may meet its budget but miss latency requirements. Split windows when latency matters.
- **Unbounded process loops:** a process that never calls `PERIODIC_WAIT` or blocks can consume the whole window. This is contained by temporal partitioning but wastes the partition's own budget.
- **Assuming `NORMAL`-mode resource creation:** ports and processes must be created during initialization.
- **Multicore interference:** assuming single-core timing analysis still holds after enabling additional cores.

**Key Points**

- Spatial partitioning uses MMU/MPU protection, and temporal partitioning uses a static cyclic schedule with fixed windows.
- Partition operating modes (`IDLE`, `COLD_START`, `WARM_START`, `NORMAL`) control when resources can be created and when processes run.
- Sampling ports carry latest-value data with a validity check. Queuing ports carry ordered, lossless message streams.
- Health Monitoring is a three-level, table-driven mechanism (process, partition, module) that contains faults.
- Schedule feasibility rests on $\sum d_k + \sum \delta_{cs,k} \le MAF$ and on per-partition blackout and response-time analysis.
- Behavior details (window overhead accounting, deadline detection timing, supported services) vary by supplement and vendor.

**Conclusion**

ARINC 653 partitioning delivers fault containment and deterministic timing through static design: fixed memory regions, fixed time windows, and predefined communication channels. These properties make mixed-criticality integration certifiable, which is why the model is central to modern IMA avionics and a reference architecture for other safety-critical CPS.

**Related Topics**

- Integrated Modular Avionics (IMA) and DO-297
- DO-178C Design Assurance Levels
- Separation kernels and MILS architectures
- Hypervisor-based partitioning (type-1 hypervisors for embedded systems)
- Hierarchical real-time scheduling and supply bound functions
- Worst-Case Execution Time (WCET) analysis for partitioned systems
- Multicore interference analysis (CAST-32A, AMC 20-193)
- AFDX / ARINC 664 deterministic networking
- Mixed-criticality scheduling
- AUTOSAR OS memory and timing protection
- Health monitoring and fault-injection testing