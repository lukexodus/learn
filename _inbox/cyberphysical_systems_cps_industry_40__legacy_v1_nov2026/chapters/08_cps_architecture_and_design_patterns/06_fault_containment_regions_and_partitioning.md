## Fault Containment Regions and Partitioning

<syllabot_broad_topic/>

### Overview

Cyber-Physical Systems (CPS) in Industry 4.0, automotive, avionics, and process automation increasingly consolidate functions of different criticality onto shared computing and communication hardware. Consolidation reduces weight, cost, and wiring, but it also creates paths by which a fault in one function can corrupt another. Two closely related concepts address this problem:

- **Fault Containment Region (FCR)**: The set of system elements that can be affected by a single fault, and outside of which the fault's *immediate* effects cannot propagate. The term is associated with Hermann Kopetz's work on time-triggered architectures and dependable distributed systems.
- **Partitioning**: The set of architectural mechanisms (spatial, temporal, and communication isolation) used to create and enforce boundaries between software or hardware elements, so that an error in one partition cannot cause failure in another. Partitioning is a principal means of realizing FCRs on shared platforms.

Related terminology used across standards:

| Term | Meaning | Source Context |
| --- | --- | --- |
| **Fault Containment Unit (FCU)** | Unit of hardware or software that a single fault can affect as a whole | Kopetz, TTA literature |
| **Error containment region (ECR)** | Region within which an error is prevented from propagating further | Kopetz, TTA literature |
| **Freedom from interference (FFI)** | Absence of cascading failures between elements that could violate a safety requirement | ISO 26262 |
| **Robust partitioning** | Partitioning that guarantees isolation even under faulty or malicious partition behavior | ARINC 653, DO-297 |
| **Separation / segregation** | Physical or logical independence of redundant or differently critical functions | IEC 61508, DO-178C |
| **Independence** | Absence of common cause or common mode dependencies | ISO 26262, IEC 61508 |

**Key Points**

- A fault is contained only if **all** propagation channels (shared hardware, shared memory, CPU time, communication, power, clock, and environment) are controlled.
- Partitioning provides **spatial** isolation (memory, I/O), **temporal** isolation (CPU and bus time), and **communication** isolation (controlled, monitored channels).
- Containment is a precondition for **fault tolerance by redundancy**: replicas must lie in different FCRs, or a single fault defeats them all.
- Mixed-criticality integration (for example, ASIL-D control with QM infotainment) depends on demonstrating freedom from interference.

---

### Core Concepts

#### Fault, Error, Failure Chain

The classical chain of dependability terminology is:

$$\text{Fault} \rightarrow \text{Error} \rightarrow \text{Failure}$$

- **Fault**: The adjudged or hypothesized cause of an error (for example, a bit flip, a design bug, a wire break).
- **Error**: Part of the system state that deviates from the correct state.
- **Failure**: Deviation of delivered service from the specified service, observable at the component boundary.

A failure of one component is a fault for the component that depends on it, which allows faults to cascade. An FCR limits this cascade at a chosen boundary.

#### Fault Containment Region

An FCR is defined *with respect to a fault model*. Properties:

1. **Boundary defined by shared resources**: Two elements are in the same FCR if one fault (such as a power supply failure or a shared-clock fault) can affect both.
2. **Relative to a fault hypothesis**: A separate power supply does not help against a common design fault in identical software.
3. **Immediate effects only**: A fault inside an FCR may still produce erroneous *messages* that leave the region; the FCR guarantees only that the fault's *direct* effects (for example, a short circuit or memory overwrite) are confined. Erroneous outputs must be handled by **error containment**.

#### Fault Containment vs. Error Containment

| Aspect | Fault Containment | Error Containment |
| --- | --- | --- |
| Concern | Prevent direct physical or logical impact on other units | Prevent propagation of erroneous data or behavior through legitimate interfaces |
| Typical mechanisms | Physical separation, separate power/clock, MMU/MPU isolation, bus guardians | Message validation, voting, plausibility checks, end-to-end protection, gateways |
| Example | A short on ECU A does not damage ECU B | ECU B rejects an out-of-range value received from ECU A |

#### Fault Hypothesis and Failure Modes

Design begins with a **fault hypothesis** stating which faults are assumed, at what rate, and with what behavior.

| Failure Mode | Description | Containment Difficulty |
| --- | --- | --- |
| **Fail-silent (crash)** | Node stops producing output | Lower; omission is detectable |
| **Omission** | Some messages are not sent or received | Lower to moderate |
| **Timing (early/late)** | Correct value at the wrong time | Moderate; requires time-triggered or timed checks |
| **Value / arbitrary-but-consistent** | Wrong values, same to all receivers | Moderate; detectable by plausibility or replication |
| **Byzantine (arbitrary, inconsistent)** | Different wrong values to different receivers | Highest; requires specific redundancy and agreement protocols |
| **Babbling idiot** | Node transmits continuously or outside its slot | Requires bus guardian or gateway filtering |

The number of replicas required grows with the fault model. For Byzantine tolerance of $f$ faulty nodes with unauthenticated messages, the classical result requires:

$$N \ge 3f + 1$$

nodes (with oral messages), and the connectivity must be at least $2f + 1$. With authenticated (signed) messages, agreement can tolerate more faults under certain conditions. For fail-silent nodes, $f + 1$ replicas suffice to tolerate $f$ faults.

---

### Sources of Fault Propagation

Any resource shared between two elements is a potential propagation path. A checklist derived from common safety analyses (for example, ISO 26262 Part 6 Annex D, Part 9 dependent failure analysis):

| Resource Class | Propagation Mechanism | Typical Countermeasure |
| --- | --- | --- |
| **Memory (spatial)** | Wild pointer or buffer overflow overwrites another element's data or code | MMU/MPU, memory protection units, ECC, stack guards, type-safe languages |
| **CPU time (temporal)** | Overrun, infinite loop, or excessive interrupts starve other tasks | Timing protection (execution budgets), time-triggered scheduling, watchdogs |
| **Communication** | Corrupted, delayed, repeated, or masqueraded messages; bus flooding | End-to-end (E2E) protection, CRC, sequence counters, bus guardians, TSN policing |
| **Peripherals / I/O** | Misconfiguration of shared device registers | I/O MPU, IOMMU, driver partitioning |
| **Shared services** | Faulty OS, hypervisor, or middleware affects all clients | Qualified/certified kernels, minimal trusted computing base |
| **Clock / time base** | Faulty clock desynchronizes or disturbs all users | Redundant clocks, fault-tolerant clock synchronization |
| **Power supply / ground** | Brown-out, surge, ground shift | Separate supplies, isolation, monitoring |
| **Thermal / mechanical / EMI** | Overheating, vibration, or interference affects co-located devices | Physical separation, shielding, derating |
| **Common design / software** | Same bug in every replica | Design diversity, N-version programming (with limits) |
| **Environment / systematic** | Radiation (single-event upsets), lightning, maintenance error | Hardening, ECC, lockstep cores, process controls |

---

### Partitioning

#### Dimensions of Partitioning

```mermaid
flowchart TB
    P[Partitioning] --> S[Spatial Partitioning]
    P --> T[Temporal Partitioning]
    P --> C[Communication Partitioning]
    S --> S1[MMU / MPU memory regions]
    S --> S2[Separate address spaces]
    S --> S3[I/O access control - IOMMU]
    T --> T1[Fixed time windows]
    T --> T2[Execution-time budgets]
    T --> T3[Time-triggered schedules]
    C --> C1[Bounded channels - ports]
    C --> C2[Bus guardians / TSN policing]
    C --> C3[E2E protection and gateways]
```

**Spatial partitioning**: Each partition has exclusive access to its memory and I/O regions; access outside the region traps to a supervisor. Implemented with an MMU (virtual memory) or a simpler MPU on microcontrollers.

**Temporal partitioning**: Each partition receives guaranteed CPU time regardless of the behavior of others. Two families:

- **Static (time-driven) windows**: A fixed major frame is divided into partition windows (ARINC 653 model). Guarantees are simple to certify but idle time within a window is wasted.
- **Budget-based (server) scheduling**: Each partition gets a budget $B_i$ per replenishment period $P_i$ (for example, sporadic or deferrable servers, AUTOSAR OS timing protection). Better utilization, more complex analysis.

For a static schedule with partition windows of length $W_i$ in a major frame $M$:

$$\sum_{i=1}^{n} W_i + W_{sys} \le M, \qquad \text{guaranteed share of partition } i = \frac{W_i}{M}$$

**Communication partitioning**: Partitions exchange data only through predefined, typed, size-limited channels whose senders and receivers are fixed at configuration time. Bandwidth and timing on shared networks are protected by scheduling (TDMA), shaping and policing (for example, IEEE 802.1Qbv, 802.1Qci), or bus guardians.

#### Partition Resource Budget Check

For a partition with an internal task set scheduled fixed-priority within window budget $B$ per period $P$ (periodic-server model), a common sufficient check is that supply exceeds demand over any interval $t$:

$$\text{sbf}(t) \ge \text{dbf}(t) \quad \forall t > 0$$

where $\text{sbf}(t)$ is the supply bound function of the partition's resource reservation and $\text{dbf}(t)$ is the demand bound function of its tasks. For a periodic resource $(P, B)$, a commonly cited lower bound on supply is

$$\text{sbf}(t) = \begin{cases} 0 & t \le P - B \\ \left\lfloor \tfrac{t - (P-B)}{P} \right\rfloor B + \max\!\big(0,\ t - 2(P-B) - P\left\lfloor \tfrac{t-(P-B)}{P} \right\rfloor \big) & \text{otherwise} \end{cases}$$

(hierarchical scheduling analysis; exact forms vary by model and source).

---

### Partitioning Mechanisms and Architectures

#### Hypervisors and Separation Kernels

| Approach | Description | Notes |
| --- | --- | --- |
| **Separation kernel** | Minimal kernel providing only partitioning primitives (memory, time, communication) | Basis for MILS (Multiple Independent Levels of Security/Safety); small enough for formal verification |
| **Type-1 (bare-metal) hypervisor** | Runs guests (RTOS, Linux) in isolated virtual machines using hardware virtualization | Examples: PikeOS, XtratuM, Jailhouse (static partitioning), Xen, QNX Hypervisor, Zephyr-based and Bao hypervisors |
| **RTOS with memory protection** | Tasks/processes with MPU-enforced regions | Common in AUTOSAR Classic (OS-Applications) |
| **Containers** | OS-level isolation with namespaces and cgroups | Weaker isolation (shared kernel); suited for non-safety-critical edge workloads |
| **Hardware partitioning** | Physically separate cores, ECUs, or chips | Strongest isolation; highest cost and weight |
| **Trusted execution environments** | Arm TrustZone, RISC-V PMP-based enclaves | Protect secure-world assets; partial help for safety isolation |

[Unverified: specific product capabilities and certification status change over time; consult vendor documentation.]

#### ARINC 653 (Avionics)

ARINC 653 defines an APEX API for **Integrated Modular Avionics (IMA)**.

- Each **partition** has private memory and a fixed time window inside a repeating **major time frame**.
- Inside a partition, **processes** (threads) are scheduled by a partition-local scheduler.
- Inter-partition communication uses **sampling ports** (latest-value semantics, with validity flag and refresh period) and **queuing ports** (FIFO messages), configured statically.
- A **Health Monitor** handles faults at process, partition, or module level according to configured recovery actions.

```mermaid
flowchart LR
    subgraph HW[Core Module - Shared Hardware]
        subgraph MF[Major Frame]
            W1[Window: Partition A - Flight Control]
            W2[Window: Partition B - Navigation]
            W3[Window: Partition C - Cabin Display]
        end
    end
    W1 -->|sampling port| W2
    W2 -->|queuing port| W3
    HM[Health Monitor] -.->|fault handling| W1
    HM -.-> W2
    HM -.-> W3
```

#### AUTOSAR Classic Protection Mechanisms

AUTOSAR OS supports **OS-Applications** with:

- **Memory protection**: each OS-Application has its own data/code regions enforced by the MPU.
- **Timing protection**: execution budget per task/ISR, minimum inter-arrival time enforcement, and lock-time limits.
- **Service protection**: invalid OS service calls are detected.
- **Trusted vs. non-trusted** OS-Applications, with trusted code allowed to run unprotected.
- **E2E library** for protecting data exchanged between software components (CRC, counters, data ID, timeout).
- **Watchdog manager** for alive, deadline, and logical supervision.

#### Time-Triggered Architectures and Bus Guardians

In time-triggered networks such as TTP/C and FlexRay, each node may transmit only in its statically assigned slot. A **bus guardian**, ideally independent of the node's controller and clock, enforces this by gating the transmitter. This contains the **babbling idiot** failure mode and turns timing violations into detectable omissions. A **star coupler with central guardian** further contains **spatial proximity faults** and can filter semantically invalid frames.

#### Time-Sensitive Networking Policing

On TSN Ethernet, per-stream filtering and policing (IEEE 802.1Qci) drops frames exceeding their reserved rate or size, and the Time-Aware Shaper (IEEE 802.1Qbv) confines scheduled traffic to gated windows. Together these limit interference between traffic classes on shared links; frame preemption (IEEE 802.1Qbu/802.3br) reduces blocking by lower-priority frames.

---

### Fault Tolerance Built on Fault Containment Regions

FCRs are the foundation for redundancy. If two replicas share a fault mechanism, they are not independent.

#### Redundancy Patterns

| Pattern | Structure | Requirement on FCRs |
| --- | --- | --- |
| **Duplex with comparison (fail-silent)** | Two channels compare outputs; on mismatch, silence | Channels in separate FCRs; comparator itself must be trustworthy |
| **Triple Modular Redundancy (TMR)** | Three replicas plus majority voter | Replicas and voter in distinct FCRs; masks one fault |
| **Lockstep cores** | Two cores execute the same instructions with a delayed comparator | Detects transient/permanent faults within a chip; common-cause faults (clock, power, design) remain shared |
| **Primary/backup (standby)** | Backup takes over on failure detection | Needs detection of primary failure and state synchronization |
| **Command/monitor (1oo1D, 1oo2D)** | Function channel plus independent monitor | Monitor must be independent, often simpler and of higher integrity |
| **Design diversity** | Different implementations or hardware | Reduces common-cause design faults; effectiveness is limited if specifications are shared |

#### TMR Reliability

For three independent replicas, each with reliability $R$, and a perfect voter, system reliability is:

$$R_{TMR} = 3R^2 - 2R^3$$

TMR improves on a single unit ($R_{TMR} > R$) only when $R > 0.5$. If a fraction $\beta$ of failures is due to a common cause (beta-factor model), the effective unavailability is dominated by the common-cause term, which is why independent FCRs and diversity are essential:

$$\lambda_{CCF} = \beta \lambda, \qquad \lambda_{ind} = (1-\beta)\lambda$$

The failure rate of the redundant system is then approximately bounded below by $\lambda_{CCF}$, regardless of the number of replicas (the beta-factor model is a simplification; actual values are derived from standards, field data, or assessment checklists).

#### Example: 2-out-of-3 Voter

```python
from collections import Counter

def vote_2oo3(a, b, c, tolerance=None):
    """Majority vote for three replica outputs.
    Returns (value, faulty_index or None). Raises if no majority exists."""
    values = [a, b, c]
    if tolerance is not None:
        # Approximate voting for analog values
        for i in range(3):
            others = [values[j] for j in range(3) if j != i]
            if abs(others[0] - others[1]) <= tolerance:
                agree = (others[0] + others[1]) / 2.0
                if abs(values[i] - agree) > tolerance:
                    return agree, i
                return (sum(values) / 3.0), None
        raise RuntimeError("No majority: fail-safe transition required")
    counts = Counter(values)
    value, n = counts.most_common(1)[0]
    if n >= 2:
        faulty = None if n == 3 else next(i for i, v in enumerate(values) if v != value)
        return value, faulty
    raise RuntimeError("No majority: fail-safe transition required")

print(vote_2oo3(100.0, 100.2, 350.0, tolerance=1.0))
print(vote_2oo3(5, 5, 5))
try:
    vote_2oo3(1, 2, 3)
except RuntimeError as e:
    print("Error:", e)
```

**Output**

```text
(100.1, 2)
(5, None)
Error: No majority: fail-safe transition required
```

The voter masks the single erroneous replica (index 2) and identifies it for diagnosis. The voter itself must reside in its own FCR (or be replicated), otherwise it becomes a single point of failure.

---

### Mixed-Criticality and Freedom from Interference

#### Standards Context

| Domain | Standard | Relevant Concept |
| --- | --- | --- |
| Automotive | ISO 26262 (Part 6, Part 9) | Freedom from interference, ASIL decomposition, dependent failure analysis |
| Generic functional safety | IEC 61508 | Independence between elements of different SIL, systematic capability |
| Avionics | DO-178C, DO-297 (IMA), ARINC 653 | Robust partitioning, incremental acceptance of modules |
| Railway | EN 50129 / EN 50128 | Safety-related vs. non-safety-related separation |
| Industrial machinery | ISO 13849, IEC 62061 | Category architectures, common cause failure evaluation |
| Security | IEC 62443 | Zones and conduits as containment for cyber attacks |

The exact normative wording and requirements should be taken from the current edition of each standard.

#### ASIL Decomposition and Independence

ISO 26262 permits decomposing a requirement with a high ASIL into redundant requirements of lower ASIL assigned to **sufficiently independent** elements (for example, ASIL D into ASIL B(D) + ASIL B(D)). The decomposition is valid only if the independence argument holds, which requires FCR-style evidence of no shared failure causes (dependent failure analysis, DFA).

#### Freedom-from-Interference Argument Structure

1. Identify shared resources between elements of different integrity.
2. For each resource, enumerate interference modes (spatial, temporal, information exchange).
3. Specify a mechanism that prevents or detects each mode, with a reaction time within the fault tolerant time interval (FTTI).
4. Verify with analysis, testing, and fault injection.

$$t_{detect} + t_{react} \le \text{FTTI}$$

where $t_{detect}$ is the detection latency of the monitor and $t_{react}$ is the time to reach a safe state.

#### Multicore Interference

On multicore processors, shared caches, memory controllers, interconnects, and DRAM introduce timing interference that MPU/MMU isolation does not address. Mitigation strategies include:

- Cache partitioning or coloring
- Memory-bandwidth regulation (for example, hardware or software throttling)
- Core pinning of partitions and disabling of unneeded shared features
- Measurement-based and analytical interference bounds

[Inference: the effectiveness of each mitigation depends on the specific SoC micro-architecture and must be validated on the target hardware.]

---

### Industry 4.0 and CPS Application Patterns

| Application | Containment Concern | Typical Approach |
| --- | --- | --- |
| **Software-defined vehicle / zonal architecture** | Consolidated HPCs host ADAS, body, and infotainment | Hypervisor with safety partitions, zonal controllers as I/O FCRs, E2E-protected service communication |
| **Virtual PLC / soft-PLC on edge** | Non-real-time workloads share host with real-time control | Real-time Linux with CPU isolation (`isolcpus`, cgroups), or hypervisor partitions; TSN NIC with traffic classes |
| **Safety PLC and standard PLC coexistence** | Safety functions must survive faults in standard logic | Separate safety CPU, black-channel safety protocols (PROFIsafe, CIP Safety, FSoE) that treat the network as untrusted |
| **Robotic work cell** | Motion controller, perception, and safety supervision integrated | Independent safety controller and safe torque off (STO) hardware path; perception partition isolated from motion control |
| **IIoT gateway / edge** | Cloud connectivity may introduce attacks or overload | Network segmentation (IEC 62443 zones and conduits), data diodes, containerized apps with resource limits |
| **Avionics IMA** | Many aircraft functions share core modules | ARINC 653 partitions, AFDX/TTEthernet with bandwidth allocation gaps and traffic policing |
| **Process plants** | Common-cause events (fire, power loss) | Physical separation, redundant I/O, independent Safety Instrumented Systems (SIS) per IEC 61511 |

#### Black Channel Principle

Functional-safety fieldbus protocols treat the communication path as a **black channel** that may corrupt, delay, repeat, reorder, insert, or masquerade messages. Safety is achieved at the endpoints using:

| Threat | Countermeasure |
| --- | --- |
| Corruption | CRC |
| Repetition, loss, insertion, reordering | Sequence numbers |
| Delay | Timeout / watchdog |
| Masquerade | Unique connection or data ID, authentication |
| Wrong addressing | Source/destination identifiers |

This makes the network transparent to safety assessment, so a fault in the (unqualified) network is contained at the endpoint by error detection.

#### Example: End-to-End Protected Message Check (Python)

```python
import zlib
from dataclasses import dataclass

DATA_ID = 0x1A2B
MAX_AGE_MS = 30
MAX_SEQ_GAP = 1

@dataclass
class Frame:
    data_id: int
    seq: int
    ts_ms: int
    payload: bytes
    crc: int

def make_frame(seq, ts_ms, payload):
    body = DATA_ID.to_bytes(2, "big") + seq.to_bytes(1, "big") + payload
    return Frame(DATA_ID, seq, ts_ms, payload, zlib.crc32(body))

class E2EReceiver:
    def __init__(self):
        self.last_seq = None

    def check(self, f: Frame, now_ms: int) -> str:
        body = f.data_id.to_bytes(2, "big") + f.seq.to_bytes(1, "big") + f.payload
        if zlib.crc32(body) != f.crc:          return "CRC_ERROR"
        if f.data_id != DATA_ID:               return "WRONG_ID"
        if now_ms - f.ts_ms > MAX_AGE_MS:      return "TIMEOUT"
        if self.last_seq is not None:
            gap = (f.seq - self.last_seq) % 256
            if gap == 0:                       return "REPEATED"
            if gap > MAX_SEQ_GAP:              return "SEQ_GAP"
        self.last_seq = f.seq
        return "OK"

rx = E2EReceiver()
f1 = make_frame(1, 100, b"\x10\x20")
print(rx.check(f1, 110))                        # OK
print(rx.check(f1, 115))                        # REPEATED
f3 = make_frame(3, 120, b"\x11\x22")
print(rx.check(f3, 125))                        # SEQ_GAP
f4 = make_frame(4, 130, b"\x33")
f4.payload = b"\x34"                            # corruption in transit
print(rx.check(f4, 135))                        # CRC_ERROR
print(rx.check(make_frame(5, 100, b"\x01"), 200))  # TIMEOUT
```

**Output**

```text
OK
REPEATED
SEQ_GAP
CRC_ERROR
TIMEOUT
```

Each detected error class corresponds to one interference mode of the communication channel. On detection, the receiving application enters a defined degraded or safe behavior instead of consuming the data.

---

### Reference Architecture with Fault Containment Regions

```mermaid
flowchart TB
    subgraph FCR1[FCR 1 - Channel A: own supply, clock, CPU]
        A_IN[Sensor A] --> A_CPU[Controller A]
        A_CPU --> A_OUT[Output A]
    end
    subgraph FCR2[FCR 2 - Channel B: own supply, clock, CPU]
        B_IN[Sensor B] --> B_CPU[Controller B]
        B_CPU --> B_OUT[Output B]
    end
    subgraph FCR3[FCR 3 - Independent Monitor / Voter]
        MON[Comparator and Safety Monitor]
    end
    subgraph FCR4[FCR 4 - Non-Safety Partition: diagnostics, cloud gateway]
        GW[Edge Gateway]
    end
    A_OUT --> MON
    B_OUT --> MON
    MON --> ACT[Actuator with Safe State - e.g. STO]
    MON -.->|one-way, validated data| GW
```

Design remarks:

- The monitor is a separate FCR, typically simpler than the function channels.
- The link toward the non-safety gateway is one-directional and validated so that faults or attacks from the gateway cannot reach safety functions.
- The actuator has a **safe state** reachable by de-energization, giving a fail-safe path even if the electronic channels fail.

---

### Design Methodology

1. **Define the fault hypothesis**: Fault types, rates, and behaviors (fail-silent, arbitrary), including systematic and environmental faults.
2. **Identify required independence**: From safety goals and redundancy needs, determine which elements must be in different FCRs.
3. **Allocate functions to FCRs**: Group elements that share fate by design (for example, elements that share a power rail) and separate those needing independence.
4. **Select partitioning mechanisms**: Spatial, temporal, and communication measures per shared resource.
5. **Specify interfaces and contracts**: Define allowed interactions, message semantics, rates, and reactions to violated assumptions.
6. **Perform dependent failure analysis**: Search for common-cause and cascading failures (FMEA, FTA, common-cause checklists, zonal analysis).
7. **Define error detection and reaction**: Monitors, watchdogs, and degradation strategies within the FTTI.
8. **Verify and validate**: Static analysis, timing analysis, fault injection (software and hardware), penetration testing where security-relevant, and long-duration tests.
9. **Maintain during operation**: Configuration control, update procedures that do not invalidate partitioning, and runtime health monitoring.

```mermaid
flowchart TD
    A[Fault hypothesis] --> B[Independence requirements]
    B --> C[Allocate functions to FCRs]
    C --> D[Select spatial / temporal / communication partitioning]
    D --> E[Dependent failure analysis]
    E --> F{Residual shared causes?}
    F -->|Yes| C
    F -->|No| G[Define detection and reaction within FTTI]
    G --> H[Verify: analysis, test, fault injection]
    H --> I[Operate: health monitoring and controlled updates]
```

---

### Verification Techniques

| Technique | Purpose | Notes |
| --- | --- | --- |
| **Fault injection** | Evidence that faults are contained and detected | Software-implemented (SWIFI), hardware (pin-level, radiation), simulation-based |
| **Dependent failure analysis** | Identify shared causes | Structured checklists, zonal safety analysis |
| **FMEA / FTA** | Trace failure modes and combinations | Basis for diagnostic coverage estimates |
| **WCET and schedulability analysis** | Bound temporal behavior and budgets | Multicore interference complicates bounds |
| **Formal verification of separation kernels** | High assurance of isolation | Effort-intensive; applied to small trusted computing bases |
| **Robustness / negative testing** | Verify reaction to invalid inputs and interface abuse | Part of partition boundary testing |
| **Runtime monitoring** | Detect violations in operation | Requires defined fallback actions |

---

### Common Pitfalls

- **Assuming logical separation equals physical independence**: Software partitions on one chip still share power, clock, and silicon; a single hardware fault affects all of them.
- **Ignoring shared resources on multicore SoCs** (caches, memory controllers, interconnect), leading to unexpected temporal interference.
- **Monitor not independent of the monitored function**: A watchdog driven by the same faulty clock or software loop fails together with it.
- **Voter as a single point of failure**: Redundant channels feed a non-redundant voter.
- **Confusing fault containment with error containment**: Physical isolation does not protect against a valid-looking but wrong message.
- **Common-cause faults in identical replicas**: Identical software or hardware shares design faults; diversity or diagnostic measures are needed.
- **Trusting the network**: Omitting end-to-end protection because the bus has CRCs at lower layers.
- **Static partition configuration errors**: Wrong window lengths, memory maps, or port routing silently break isolation; use configuration validation tools and reviews.
- **Updates that bypass partitioning**: Over-the-air or maintenance updates modifying partition contents without re-verifying isolation.
- **Unbounded degradation behavior**: No defined safe state, or a reaction slower than the FTTI.
- **Security and safety treated separately**: An attacker who compromises a low-criticality partition may exploit hypervisor or interface flaws to reach safety functions.

---

**Conclusion**

Fault Containment Regions define where a single fault's direct effects stop, and partitioning is the collection of spatial, temporal, and communication mechanisms that enforces those boundaries on shared CPS platforms. Together with error containment (validation, voting, end-to-end protection) they enable redundancy, mixed-criticality integration, and certification arguments such as freedom from interference and ASIL decomposition. Effective designs begin with an explicit fault hypothesis, allocate functions to FCRs according to required independence, analyze all shared resources including clocks, power, and multicore hardware, and verify the result through analysis and fault injection. In Industry 4.0, the same principles apply from zonal vehicle architectures and virtual PLCs to IMA avionics, where consolidation continues to increase the importance of provable isolation.

**Related Topics**

- Freedom from interference and dependent failure analysis (ISO 26262)
- ARINC 653 APEX services and Health Monitoring
- Hypervisors and separation kernels (MILS)
- Multicore interference analysis and cache partitioning
- Byzantine fault tolerance and interactive consistency
- Fault-tolerant clock synchronization
- Bus guardians and TSN stream policing (IEEE 802.1Qci)
- Black channel safety protocols (PROFIsafe, CIP Safety, FSoE)
- Runtime assurance and Simplex architecture
- Fault injection methodologies
- Security zoning with IEC 62443 zones and conduits
- Common-cause failure modeling (beta-factor and alternatives)