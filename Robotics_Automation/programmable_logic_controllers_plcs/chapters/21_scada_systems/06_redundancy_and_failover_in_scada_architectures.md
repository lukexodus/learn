## Redundancy and failover in SCADA architectures


### Overview

Redundancy in a Supervisory Control and Data Acquisition (SCADA) system is the deliberate duplication of critical components (servers, networks, communication paths, power, controllers, and data stores) so that the failure of one element does not cause loss of supervision. **Failover** is the process by which a standby element takes over the function of a failed primary element, either automatically or by operator action. Together they raise availability, which is the fraction of time the system delivers its required function.

| Concept | Definition |
| --- | --- |
| Redundancy | Provision of additional or duplicate components to tolerate failure |
| Failover | Transfer of function from a failed component to a standby component |
| Failback | Return of function to the original component after repair |
| Single point of failure (SPOF) | A component whose failure alone stops the function |
| Availability | Proportion of time a system is operational |
| RTO (recovery time objective) | Maximum acceptable time to restore function |
| RPO (recovery point objective) | Maximum acceptable amount of data loss, expressed as time |
| Switchover time | Interval during which the function is unavailable or degraded while control transfers |

**Key Points**

- Redundancy addresses hardware, software, network, and power failures, but it does not protect against shared design flaws, misconfiguration, or malicious actions that are replicated to both units.
- Control and protective logic should stay in the PLC, RTU, or safety system so that a SCADA outage, even without redundancy, does not stop the process. SCADA redundancy protects supervision, data collection, and operator command capability.
- Every redundant design adds complexity, and complexity itself causes failures. Design only the redundancy that requirements justify, and verify it by test.
- Failover mechanisms, timings, and licensing vary by vendor and product version, so confirm behavior in product documentation and by testing.

### Availability Fundamentals

Availability of a single component from its mean time between failures (MTBF) and mean time to repair (MTTR):

$$A = \frac{MTBF}{MTBF + MTTR}$$

For $n$ independent units in parallel, where the function continues if at least one unit works:

$$A_{parallel} = 1 - \prod_{i=1}^{n}(1 - A_i)$$

For components in series (all must work), availability is the product:

$$A_{series} = \prod_{i=1}^{n} A_i$$

A system is only as available as its weakest series element, so duplicating a server while leaving a single network switch or single power feed in place limits the gain. Availability is often described in "nines":

| Availability | Approximate downtime per year |
| --- | --- |
| 99% | About 87.6 hours |
| 99.9% | About 8.76 hours |
| 99.99% | About 52.6 minutes |
| 99.999% | About 5.26 minutes |

The parallel formula assumes independent failures. Shared power, shared software defects, shared network paths, and common maintenance errors violate that assumption, so treat computed values as upper bounds.

**Example** (comparing single, redundant, and series-limited designs):

```python
def availability(mtbf_h, mttr_h):
    return mtbf_h / (mtbf_h + mttr_h)

def parallel(*avail):
    p = 1.0
    for a in avail:
        p *= (1 - a)
    return 1 - p

def series(*avail):
    s = 1.0
    for a in avail:
        s *= a
    return s

server = availability(mtbf_h=20000, mttr_h=8)      # ~0.9996
switch = availability(mtbf_h=100000, mttr_h=4)

single = series(server, switch)
dual_server_single_switch = series(parallel(server, server), switch)
dual_both = series(parallel(server, server), parallel(switch, switch))

hours = 8760
for label, a in [("Single server + single switch", single),
                 ("Dual server + single switch", dual_server_single_switch),
                 ("Dual server + dual switch", dual_both)]:
    print(f"{label}: A={a:.8f}  downtime={(1-a)*hours*60:.1f} min/yr")
```

**Output**

```text
Single server + single switch: A=0.99956000  downtime=231.1 min/yr
Dual server + single switch: A=0.99996000  downtime=21.0 min/yr
Dual server + dual switch: A=1.00000000  downtime=0.0 min/yr
```

The MTBF and MTTR values are illustrative assumptions, and the last line rounds to zero only because failures are assumed independent and failover instantaneous, which real systems do not achieve. The example shows that the single switch becomes the dominant limit once the servers are duplicated.

### Redundancy Layers in a SCADA Architecture

```mermaid
flowchart TB
    subgraph CC[Primary Control Center]
        SRVA[SCADA Server A - Primary]
        SRVB[SCADA Server B - Standby]
        HISA[(Historian A)]
        HISB[(Historian B)]
        SRVA <-->|heartbeat + state sync| SRVB
        SRVA --> HISA
        SRVB --> HISB
        HISA <-->|replication| HISB
    end
    subgraph NET[Redundant Network]
        SWA[Switch A / Ring path 1]
        SWB[Switch B / Ring path 2]
    end
    subgraph OPS[Operator Layer]
        CL1[HMI Client 1]
        CL2[HMI Client 2]
    end
    subgraph REM[Remote Site]
        RTU[RTU / PLC with dual comm interfaces]
    end
    subgraph BKP[Backup Control Center]
        SRVC[SCADA Server C - Disaster Recovery]
    end
    SRVA --- SWA
    SRVA --- SWB
    SRVB --- SWA
    SRVB --- SWB
    CL1 --- SWA
    CL2 --- SWB
    SWA -->|Path 1: radio or fiber| RTU
    SWB -->|Path 2: cellular| RTU
    CC -.->|data replication| BKP
```

| Layer | What is duplicated | Typical failure covered |
| --- | --- | --- |
| Servers | Primary and standby SCADA servers | Hardware fault, OS crash, application failure |
| Front-end / communication servers | Duplicate protocol processors and channel interfaces | Driver fault, port failure |
| Historian and databases | Mirrored or clustered archives | Disk failure, database corruption |
| Operator clients | Multiple workstations, thin clients, or web clients | Client hardware failure |
| Local network | Ring or dual networks, redundant switches | Cable break, switch failure |
| Wide-area communications | Dual paths (for example, fiber plus cellular) | Link outage, carrier fault |
| Remote controllers | Dual CPU or redundant PLC/RTU pairs | Controller failure at critical sites |
| Power | UPS, generator, dual feeds, battery and solar at remote sites | Mains failure |
| Site | Backup or disaster-recovery control center | Building loss, regional event |

### Server Redundancy Models

| Model | Description | Failover behavior | Considerations |
| --- | --- | --- | --- |
| Cold standby | Spare server is installed but powered off or idle | Manual start and restore, minutes to hours | Lowest cost, largest data and time gap |
| Warm standby | Standby is running and periodically synchronized | Automatic or manual, seconds to minutes | Some recent state may be lost |
| Hot standby | Standby is running and continuously synchronized | Automatic, typically seconds or less | Needs reliable synchronization link and split-brain protection |
| Active-active (load sharing) | Both servers serve clients and share load | Surviving server absorbs load | Each server must handle full load alone, more complex state handling |
| Clustered / virtualized | Hypervisor or cluster software restarts workloads on another host | Restart time of the virtual machine or service | Depends on shared storage and cluster design |

Failover times differ widely by product, configuration, and tag count. [Unverified: quoted failover times in datasheets are typically measured under specific conditions, so measure on the actual system.]

#### What Must Be Synchronized

| State | Why it matters |
| --- | --- |
| Real-time tag values | Operators see current data immediately after failover |
| Active alarm and acknowledgment state | Prevents lost or re-announced alarms |
| Shelved and suppressed alarm lists | Hidden alarms must remain hidden and visible in their lists |
| Operator command state and pending actions | Avoids duplicated or dropped commands |
| Configuration and project changes | Standby must run the same version |
| User sessions and permissions | Consistent security behavior |
| Historian data | Continuity of the archive |
| Time and clock state | Consistent timestamps |

#### Failure Detection

The standby detects primary failure through a combination of mechanisms:

| Mechanism | Description |
| --- | --- |
| Heartbeat | Periodic messages between servers over a dedicated link, failure declared after a number of missed beats |
| Watchdog | Local supervisor detects a hung application or operating system |
| Health checks | Application-level tests of services, database, and communications |
| Quorum or witness | A third party arbitrates when the two servers cannot see each other |
| Communication supervision | Loss of field communications from the primary while the standby still has them |

A rough failover time is:

$$T_{failover} \approx T_{detect} + T_{decide} + T_{promote} + T_{client\ reconnect}$$

The detection time is often a multiple of the heartbeat interval. For example, a 1 s heartbeat with 3 missed beats gives about 3 s of detection alone. Aggressive settings shorten failover but increase the risk of false failovers during brief network glitches, so tune to the environment.

**Example** (estimating failover time and a heartbeat trade-off):

```python
def failover_time(hb_interval_s, missed_beats, decide_s, promote_s, reconnect_s):
    detect = hb_interval_s * missed_beats
    return detect + decide_s + promote_s + reconnect_s

for hb, missed in [(1.0, 3), (0.5, 3), (0.2, 5)]:
    t = failover_time(hb, missed, decide_s=0.5, promote_s=2.0, reconnect_s=3.0)
    print(f"heartbeat={hb}s missed={missed} -> failover ~ {t:.1f} s")
```

**Output**

```text
heartbeat=1.0s missed=3 -> failover ~ 8.5 s
heartbeat=0.5s missed=3 -> failover ~ 7.0 s
heartbeat=0.2s missed=5 -> failover ~ 6.5 s
```

The decision, promotion, and reconnect times are illustrative assumptions and vary by product.

#### Split-Brain

Split-brain occurs when both servers believe they are primary, typically because the heartbeat link fails while both servers remain healthy. Both may then poll devices, issue commands, and write to the historian, creating conflicting data and possible duplicate commands.

| Prevention | Description |
| --- | --- |
| Multiple independent heartbeat paths | For example, a dedicated crossover link plus the main network plus a serial or hardware link |
| Quorum or witness node | A third node or shared resource decides which server may be primary |
| Fencing / shutdown of the peer | Node that loses arbitration stops its services |
| Field-side arbitration | Controller or gateway accepts commands from only one master at a time |
| Alarm on loss of a heartbeat path | Detects degradation before both paths fail |

### Network Redundancy

| Technology | Description | Notes |
| --- | --- | --- |
| RSTP (Rapid Spanning Tree) | Loop-free redundant topology with reconvergence after a link failure | Reconvergence time depends on topology and settings |
| MRP (Media Redundancy Protocol) | Ring protocol with fast recovery, common in PROFINET environments | Ring manager and clients, defined recovery times by class |
| HSR (High-availability Seamless Redundancy) | Ring where frames are sent both directions, zero recovery time | Requires supporting devices |
| PRP (Parallel Redundancy Protocol) | Two independent parallel networks with duplicate frames, zero recovery time | Requires dual-attached nodes and two full networks |
| Link aggregation / dual NICs | Multiple interfaces on a server or device | Need correct configuration to avoid loops or single-path behavior |
| Dual-homed routing and firewalls | Redundant gateways and firewall pairs | Requires state synchronization for firewall pairs |

Recovery times vary by protocol, topology size, and vendor implementation. Verify by pulling cables during testing, not only from datasheets.

**Design rules:**

1. Keep redundant paths physically diverse (different cable routes, different switches, different power feeds) so one event does not remove both.
2. Avoid shared single elements such as one patch panel, one power strip, or one cabinet for both paths.
3. Monitor both paths continuously and alarm on degradation of either one, since a redundant system running on one path is one failure from an outage.

### Communication Path Redundancy to Remote Sites

| Configuration | Description | Considerations |
| --- | --- | --- |
| Primary plus backup path | Radio or fiber primary, cellular backup | Automatic switchover and return logic must be defined |
| Dual master polling | Both servers can reach the RTU and one polls at a time | Prevents duplicate polling and conflicting commands |
| Dual RTU interfaces | RTU supports two communication ports or two masters | Confirm the protocol supports multiple masters and how events are shared |
| Multiple SCADA masters and event buffering | Events buffered in the RTU can be delivered to whichever master is active | Requires care to avoid lost or duplicate events after switchover |
| Store-and-forward at the RTU | Data held during a complete outage | Buffer sized for the longest design outage |

Path switching in the field can be based on link-quality thresholds, missed-poll counts, or heartbeat messages. Setting these too sensitively causes flapping between paths, so add hysteresis and hold-down timers.

**Example** (path selection with hold-down to avoid flapping):

```python
class PathSelector:
    def __init__(self, fail_threshold=3, hold_down_s=30):
        self.active = "primary"
        self.miss = 0
        self.fail_threshold = fail_threshold
        self.hold_down_s = hold_down_s
        self.last_switch = -10**9

    def poll_result(self, ok, now_s):
        self.miss = 0 if ok else self.miss + 1
        can_switch = (now_s - self.last_switch) >= self.hold_down_s
        if self.active == "primary" and self.miss >= self.fail_threshold and can_switch:
            self.active, self.last_switch, self.miss = "backup", now_s, 0
        return self.active

sel = PathSelector()
results = [(True, 0), (False, 10), (False, 20), (False, 30), (True, 40)]
for ok, t in results:
    print(f"t={t}s ok={ok} active={sel.poll_result(ok, t)}")
```

**Output**

```text
t=0s ok=True active=primary
t=10s ok=False active=primary
t=20s ok=False active=primary
t=30s ok=False active=backup
t=40s ok=True active=backup
```

The example switches after three consecutive missed polls and does not automatically fail back. Failback policy (immediate, timed, or manual) should be an explicit design decision.

### Controller and Field-Level Redundancy

| Approach | Description | Consideration |
| --- | --- | --- |
| Redundant PLC pair | Primary and secondary controllers run the same program and synchronize state | Bumpless transfer depends on synchronization design and I/O architecture |
| Redundant I/O | Dual I/O modules or dual networks to remote I/O | Adds cost, needed for critical loops |
| Dual RTU | Two RTUs at a critical site | Requires arbitration of outputs |
| Voting architectures (for example, 2oo3) | Multiple sensors or logic solvers vote | Used mainly for safety and critical measurements |
| Hardwired fallback | Independent hardwired protection remains active | Ensures a safe state if all supervisory and control layers fail |

Safety instrumented functions follow functional-safety standards (such as IEC 61511 or IEC 61508) and are designed independently of SCADA redundancy. SCADA redundancy must not be relied on as a safety layer.

### Data Redundancy and Recovery

| Mechanism | Description |
| --- | --- |
| Historian mirroring or clustering | Two historians receive the same data |
| Collector store-and-forward | Buffer at the collector holds data during a historian outage |
| Database replication | Synchronous (no data loss, higher latency) or asynchronous (small loss window, lower latency) |
| RAID and redundant storage | Protects against single disk failure |
| Backups | Scheduled, versioned, offline or immutable copies of projects, databases, and configuration |
| Configuration versioning | Ensures the standby runs the same project as the primary |

Two objectives frame the design. The RTO defines how quickly service must return. The RPO defines how much data can be lost. Synchronous replication supports an RPO near zero at the cost of latency and dependency on the link, while asynchronous replication accepts a small window of potential loss. Redundancy is not a substitute for backup, because both copies replicate corruption, deletion, and ransomware.

### Disaster Recovery and Backup Control Centers

| Option | Description | Recovery time (typical range) |
| --- | --- | --- |
| Cold site | Space and infrastructure, systems restored from backup | Longest |
| Warm site | Systems installed and periodically updated | Moderate |
| Hot site | Fully synchronized system ready to take over | Shortest |
| Distributed operation | Multiple control centers each able to supervise all or part of the system | Depends on design |

A backup control center must be geographically separated enough to avoid a shared event, have independent communications and power, and be exercised regularly. A plan that has never been tested should be assumed not to work.

| Consideration | Practice |
| --- | --- |
| Which center is authoritative | Define who controls at any time to avoid two centers commanding the same site |
| Remote-site addressing | RTUs must accept the backup master (address and security configuration) |
| Data currency | Replication frequency sets the data gap on switchover |
| Operator readiness | Staff know the procedure and have access, credentials, and workstations |
| Return to normal | Defined process for failback and resynchronization |

### Power Redundancy

| Element | Practice |
| --- | --- |
| Servers and network gear | Dual power supplies fed from separate circuits, UPS with monitored runtime |
| Control center | Generator with automatic transfer switch and fuel management |
| Remote sites | Battery and solar sizing for the required autonomy, low-battery alarms |
| Communications equipment | Same protection as the RTU, since a powered RTU with a dead radio is offline |

Battery capacity for autonomy can be estimated from average load $P$, autonomy time $T$, system voltage $V$, depth of discharge $DoD$, and derating factor $k$:

$$C_{Ah} = \frac{P \times T}{V \times DoD \times k}$$

Values depend on battery chemistry, temperature, and aging, so use manufacturer data.

### Client Redundancy and User Experience

| Aspect | Practice |
| --- | --- |
| Multiple operator stations | More than one console can supervise each area |
| Automatic reconnection | Clients detect failover and reconnect to the new primary |
| Session preservation | Screens, filters, and login state are restored where the platform supports it |
| Visible status | Display which server is primary and the health of the redundancy pair |
| Web and thin clients | Connect through a virtual address or load balancer, so client configuration does not change on failover |

A virtual IP address or DNS-based name that moves with the active server simplifies client configuration. Verify how quickly clients detect the change, because cached name resolution or stale sessions can delay recovery.

### Monitoring and Alarming of the Redundancy System Itself

A redundant system running in a degraded state gives no warning unless the degradation is alarmed.

| Monitored item | Alarm condition |
| --- | --- |
| Server role | Unexpected role change or failover event |
| Heartbeat paths | Loss of any path |
| Synchronization state | Standby out of sync or lagging |
| Network paths and rings | Link down, ring broken, topology change |
| Communication paths to remotes | Path failure, active path is the backup |
| Power | UPS on battery, low runtime, generator fault |
| Storage and databases | Replication lag, disk failure, low free space |
| Configuration | Version mismatch between primary and standby |
| Certificate and license expiry | Expired items that cause failover to fail |

These system-health alarms should follow the site's alarm philosophy and appear to the appropriate operators or maintenance staff.

### Security Considerations

| Concern | Practice |
| --- | --- |
| Replicated compromise | Malware, misconfiguration, or a malicious change on the primary can replicate to the standby, so keep offline and immutable backups |
| Synchronization link | Dedicated, isolated link with restricted access, since it carries sensitive state |
| Standby hardening | Standby servers receive the same patching, hardening, and monitoring as the primary |
| Access control | Individual accounts and role-based permissions apply identically to both servers |
| Backup site exposure | Backup control center and replication channels follow the same segmentation rules (ISA/IEC 62443 zones and conduits) |
| Patching redundant pairs | Patch the standby first, fail over, then patch the former primary, and record each step under change control |
| Remote access | Secure gateway with multi-factor authentication, logged, and not exposed directly to external networks |

### Design Workflow

```mermaid
flowchart TD
    A[Define availability, RTO, RPO, and consequence of outage per function] --> B[Identify single points of failure across servers, network, comms, power, site]
    B --> C[Select redundancy level per layer based on requirements and cost]
    C --> D[Design synchronization, failure detection, and split-brain prevention]
    D --> E[Design network and communication path diversity]
    E --> F[Design data replication, backup, and disaster recovery]
    F --> G[Configure monitoring and alarms for redundancy health]
    G --> H[Factory acceptance test with induced failures]
    H --> I[Site acceptance test: pull cables, power off servers, fail links]
    I --> J[Document procedures: failover, failback, patching, recovery]
    J --> K[Train operators and maintenance staff]
    K --> L[Periodic failover drills and design review]
    L --> C
```

### Testing and Commissioning

| Test | Method |
| --- | --- |
| Primary server failure | Power off or disconnect the primary and measure failover time and data continuity |
| Standby failure | Fail the standby and confirm the primary continues and an alarm is raised |
| Heartbeat loss | Remove each heartbeat path and confirm correct behavior, including no split-brain |
| Network failure | Break ring links and fail switches, then measure reconvergence |
| Communication path failure | Disable the primary path to a remote site and confirm switchover, event continuity, and failback behavior |
| Alarm state continuity | Confirm active, acknowledged, and shelved alarms are preserved through failover |
| Command handling | Issue commands during failover and confirm no duplication or loss |
| Historian continuity | Verify no gaps or duplicates in archived data after failover and reconnection |
| Client behavior | Confirm clients reconnect and display correct state |
| Power loss | Remove mains and verify UPS, generator transfer, and low-battery alarms |
| Disaster recovery drill | Operate from the backup center and then return, following the written procedure |
| Restore test | Restore a backup to a separate system and confirm operation |
| Version mismatch | Attempt to sync mismatched configurations and confirm detection |

Failure tests on live systems must follow site safety and change-control procedures, and should be scheduled with operations, because induced failures can briefly degrade supervision.

### Common Problems and Troubleshooting

| Symptom | Likely causes | Corrective action |
| --- | --- | --- |
| Failover does not occur | Misconfigured heartbeat, standby out of sync, licensing, firewall blocking sync | Review redundancy configuration, sync status, and network rules |
| Unnecessary failovers | Heartbeat too aggressive, network jitter, resource exhaustion on primary | Tune timeouts, investigate load and network quality |
| Split-brain | Heartbeat link failure with both servers healthy | Add independent heartbeat paths and a quorum or witness |
| Lost or duplicated alarms after failover | Alarm state not synchronized, both servers alarming | Verify state synchronization and single alarm-generation authority |
| Historian gaps after failover | Collectors not buffered, no store-and-forward, replication lag | Enable buffering and verify replication and duplicate handling |
| Clients do not reconnect | Cached addresses, no virtual address, session timeouts | Use a virtual address or name, and tune client reconnect settings |
| Remote site flaps between paths | Sensitive switching thresholds, unstable backup link | Add hysteresis and hold-down timers |
| Both network paths fail together | Shared cable route, shared power, or shared switch | Improve physical diversity and remove shared elements |
| Standby differs from primary | Unsynchronized project or patch mismatch | Enforce configuration versioning and pair patching procedure |
| Backup site cannot take over | Remote sites reject its address or credentials, stale replication | Exercise the backup center regularly and keep remote configuration current |
| Redundancy silently degraded | No alarms on redundancy health | Add monitoring and alarms for all redundant elements |
| Data corrupted on both servers | Corruption or malware replicated | Restore from offline or immutable backups |

### Best Practices

1. Start from requirements: define availability, RTO, and RPO per function, and duplicate only what those justify.
2. Eliminate single points of failure across servers, networks, communications, power, and site, and remember series elements limit overall availability.
3. Keep control and safety functions in the PLC, RTU, or safety system, independent of SCADA redundancy.
4. Use multiple independent heartbeat paths plus arbitration to prevent split-brain.
5. Synchronize alarm, command, and configuration state, not only real-time values.
6. Provide physically diverse network and communication paths, and monitor both paths so degradation is alarmed.
7. Define failover and failback policies explicitly, with hysteresis to prevent flapping.
8. Use store-and-forward buffering at collectors and remotes so outages do not create data gaps.
9. Maintain offline or immutable backups, because redundancy does not protect against corruption or malicious change.
10. Test failures at commissioning and periodically afterward, including disaster-recovery drills, and update procedures under change control.

**Conclusion**

Redundancy and failover in SCADA architectures protect supervision, data collection, and operator command capability against component, network, power, and site failures. Effective designs begin with availability, recovery time, and recovery point objectives, identify single points of failure across every layer, and add redundancy where the consequence of outage justifies the cost and complexity. Hot-standby servers with synchronized state, diverse network and communication paths, redundant historians and store-and-forward buffering, controlled power, and a tested backup control center form the technical foundation. Split-brain prevention, explicit failover and failback policies, monitoring of the redundancy system itself, and separate backups guard against the ways redundancy commonly fails. Because vendor behavior and timings differ, verified testing, documented procedures, and regular drills are what turn a redundant design into dependable availability.

**Related Topics**

- SCADA architecture and components
- Master terminal units and remote terminal units
- Historian databases and data logging
- Industrial Ethernet redundancy protocols (RSTP, MRP, HSR, PRP)
- Disaster recovery and business continuity for control systems
- Redundant PLC and controller architectures
- Functional safety and safety instrumented systems (IEC 61508, IEC 61511)
- Time synchronization and store-and-forward event handling
- Patch management for redundant industrial systems
- Industrial cybersecurity zones and conduits (ISA/IEC 62443)