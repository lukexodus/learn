## Redundancy and Failover in SCADA Systems


### Overview

Redundancy in SCADA systems is the deliberate duplication of critical components—servers, networks, power, and communication paths—so that the failure of any single element does not interrupt process monitoring or control. Failover is the automated (or manual) mechanism by which a standby component assumes responsibility when the primary component fails.

Redundancy design targets two related but distinct metrics:

$$MTBF \text{ (Mean Time Between Failures)}, \quad MTTR \text{ (Mean Time To Repair/Recover)}$$

System availability is commonly expressed as:

$$A = \frac{MTBF}{MTBF + MTTR}$$

Redundant architectures primarily work by driving the effective $MTTR$ toward zero for the overall system, even though individual components still fail.

### Levels of Redundancy in a SCADA Architecture

```mermaid
flowchart TB
    subgraph Field["Field Level"]
        PLC_A[PLC Primary]
        PLC_B[PLC Standby]
    end
    subgraph Net["Network Level"]
        SW1[Switch A]
        SW2[Switch B]
    end
    subgraph Server["Server Level"]
        SCADA_A[SCADA Server Primary]
        SCADA_B[SCADA Server Standby]
        HIST_A[Historian Primary]
        HIST_B[Historian Standby]
    end
    subgraph Client["Client Level"]
        HMI1[HMI Client 1]
        HMI2[HMI Client 2]
    end
    PLC_A --- SW1
    PLC_A --- SW2
    PLC_B --- SW1
    PLC_B --- SW2
    SW1 --- SCADA_A
    SW2 --- SCADA_B
    SCADA_A --- HIST_A
    SCADA_B --- HIST_B
    SCADA_A --- HMI1
    SCADA_B --- HMI2
```

**Key Points**

- Redundancy is typically layered: field-device redundancy, network path redundancy, server redundancy, and client-side redundancy each address different failure modes independently.
- A design that duplicates the SCADA server but leaves a single non-redundant network switch as a common point of failure has not achieved true fault tolerance — this is referred to as a **single point of failure (SPOF)**.
- [Inference] A thorough redundancy audit typically involves drawing the full data path from field device to client display and identifying every component that appears only once.

### PLC-Level Redundancy

**Hot Standby (Active/Standby)**

Two PLCs run the same control program; one is active and drives outputs, while the other continuously receives state synchronization data and is ready to take over.

- **Bumpless transfer**: On failover, the standby PLC assumes control without a discontinuity in output values or a re-initialization of program state (e.g., timers, counters, latched bits retain their values).
- [Confirmed] Rockwell ControlLogix and Siemens S7-1500H product lines both offer PLC redundancy schemes with synchronized memory and bumpless switchover, though exact synchronization mechanisms and switchover times are vendor- and firmware-specific.

**Dual/Triple Modular Redundancy (TMR)**

Used in high-integrity or safety-critical applications (e.g., safety instrumented systems, SIS). Three PLCs execute the same logic in parallel; a voting mechanism compares outputs and uses majority agreement to mask a single faulty unit.

$$\text{Output} = \text{majority}(O_1, O_2, O_3)$$

**Key Points**

- TMR tolerates a single unit failure without any interruption or failover event, since the two remaining units continue to agree.
- [Inference] TMR is generally reserved for SIL 3 (Safety Integrity Level 3) applications given the added hardware and engineering cost relative to simple hot-standby schemes.

### Network Redundancy

**Ring Topology with Rapid Spanning Tree Protocol (RSTP) or Media Redundancy Protocol (MRP)**

```mermaid
flowchart LR
    A[Switch 1] --- B[Switch 2]
    B --- C[Switch 3]
    C --- D[Switch 4]
    D --- A
```

- In a ring, if any single link breaks, traffic automatically reroutes around the remaining path.
- **RSTP**: General-purpose Ethernet standard; typical reconvergence times are on the order of milliseconds to a few seconds depending on network size and configuration. [Inference] Actual reconvergence time depends heavily on the number of switches in the ring and specific vendor implementation, so this should be validated for the specific network under design.
- **MRP** (IEC 62439-2): Purpose-built for industrial Ethernet rings, generally offering faster and more deterministic reconvergence than RSTP because it is designed specifically for ring topologies rather than arbitrary mesh topologies.

**Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR)**

Defined in IEC 62439-3, these protocols send duplicate frames over two independent network paths simultaneously; the receiving node accepts the first frame to arrive and discards the duplicate.

- **PRP**: Uses two entirely separate LANs (LAN A and LAN B); a doubly-attached node (DANP) sends every frame on both.
- **HSR**: Used in ring topologies; nodes forward frames in both directions around the ring.
- **Key distinction from RSTP/MRP**: PRP/HSR achieve **zero-time** failover because both paths are always active, rather than relying on a detect-then-reroute cycle.

### SCADA Server Redundancy

**Architectural Patterns**

| Pattern | Description | Failover Behavior |
| --- | --- | --- |
| Hot standby | Standby server continuously mirrors primary's live data | Near-instantaneous failover; standby already has current process values |
| Warm standby | Standby server is running but not continuously synchronized | Failover requires a brief resynchronization/catch-up period |
| Cold standby | Standby server is powered off or idle until manually activated | Failover requires manual intervention and startup time; longest recovery |

**Key Points**

- In hot-standby SCADA server pairs, both servers typically poll the field devices independently and maintain synchronized real-time databases, so either can drive HMI clients without a data gap.
- A **heartbeat** mechanism (periodic health-check messages between primary and standby) is used to detect failure; the standby promotes itself to primary only after failing to receive a heartbeat within a configured timeout.
- **Split-brain** is a failure mode where a network partition causes both servers to believe the other has failed, resulting in both simultaneously acting as primary. This is a serious risk requiring reconciliation logic when the partition heals.

```mermaid
stateDiagram-v2
    [*] --> Primary_Active
    Primary_Active --> Standby_Promoting: Heartbeat timeout
    Standby_Promoting --> Standby_Active: Promotion complete
    Standby_Active --> Primary_Active: Original primary recovers and syncs as new standby
    Primary_Active --> Primary_Active: Heartbeat OK
```

**Mitigating Split-Brain**

- A third, independent **quorum/witness** node or arbitration service that both servers must reach agreement through before promoting.
- Redundant heartbeat paths (e.g., both over the primary network and over a separate serial or dedicated link) so a single network fault does not falsely trigger promotion.

### Historian Redundancy

**Key Points**

- Historian redundancy commonly relies on **collector-level buffering**: if the historian server is unreachable, the data collector buffers samples locally and forwards them once connectivity resumes, preventing data loss during the outage window.
- Some historian products support **backfilling and gap-filling**, reconciling data collected by a redundant collector during the primary's downtime into a single unified archive.
- [Unverified] The specific buffering duration and reconciliation guarantees vary substantially by product and license tier; consult the specific historian vendor's redundancy documentation for guaranteed data-loss bounds.

### Client / HMI Redundancy

- **Multiple HMI clients**: Since most SCADA architectures separate the client (display/interaction) from the server (data acquisition/control logic), losing one operator workstation does not affect the underlying control functions — remaining workstations continue to display live data.
- **Thin-client/terminal-server architectures**: Centralize application logic on redundant servers, with clients acting as lightweight display terminals; a client failure only affects that single operator seat.

### Power Redundancy

**Key Points**

- **Uninterruptible Power Supplies (UPS)** provide short-term bridging power during utility interruption, sized to cover expected outage durations or bridge to standby generation.
- **Redundant power supplies (N+1)** within a single PLC rack or server chassis allow one power supply to fail without a loss of power to the device.
- [Inference] A complete redundancy design typically maps every level of computing/network redundancy against the power domains feeding it, since dual servers fed from the same single non-redundant circuit breaker still constitute a SPOF at the power level.

### Failover Testing Considerations

**Key Points**

- Failover mechanisms are only as reliable as their last tested execution; an untested standby that has silently drifted out of synchronization can fail to take over correctly when actually needed.
- Common testing approaches include scheduled failover drills (deliberately triggering a failover during a maintenance window) and injected-fault testing (simulating network partition, power loss, or process crash).
- Testing should verify not only that failover occurs, but that it is **bumpless** — that no control discontinuity, alarm flood, or historian data gap results from the transition.

### Practical Example: Heartbeat Health Check (Pseudocode)

```text
// Simplified redundant server heartbeat logic
state = "STANDBY"
timeout = 5  // seconds
last_heartbeat_received = current_time()

loop every 1 second:
    if state == "STANDBY":
        if heartbeat_received_from_primary():
            last_heartbeat_received = current_time()
        elif (current_time() - last_heartbeat_received) > timeout:
            state = "PROMOTING"
            sync_latest_known_state()
            state = "ACTIVE"
            broadcast_role_change("ACTIVE")
    elif state == "ACTIVE":
        send_heartbeat()
        poll_field_devices()
        update_realtime_database()
```

This illustrates the core detect-then-promote cycle; production implementations add quorum checks, data reconciliation, and role-conflict resolution to avoid split-brain scenarios.

### Common Standards and References

| Standard/Protocol | Scope |
| --- | --- |
| IEC 62439-3 | PRP and HSR seamless redundancy protocols |
| IEC 62439-2 | Media Redundancy Protocol (MRP) |
| IEC 61508 / IEC 61511 | Functional safety, informing TMR and SIS redundancy requirements |
| IEEE 802.1D/802.1w | Spanning Tree Protocol / Rapid Spanning Tree Protocol |

**Next Steps**

- Safety Instrumented Systems (SIS) architecture and Safety Integrity Levels (SIL)
- Detailed comparison of RSTP, MRP, PRP, and HSR reconvergence characteristics
- Disaster recovery planning for SCADA: offsite backups, cold-site vs. warm-site strategies
- Cybersecurity implications of redundant network paths (attack surface considerations)
- Load balancing vs. redundancy distinctions in distributed SCADA architectures