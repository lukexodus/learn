## Controller and Server Redundancy


### Overview

**Controller and Server Redundancy** is the practice of duplicating the compute nodes of an industrial automation system (PLCs, DCS controllers, SCADA servers, historians, OPC servers, HMI/engineering servers) so that the failure of any single node does not interrupt the controlled process or the supervisory function. Network redundancy (ring topologies, PRP/HSR, RSTP) protects the *paths* between nodes. Controller and server redundancy protects the *endpoints* themselves.

The design goal is to minimize the **switchover time** and preserve **process state** (bumpless transfer) when a fault occurs, without introducing new single points of failure or spurious failovers.

**Key Points**

- Controllers are protected by hardware-level or protocol-level redundancy with deterministic failover (typically milliseconds to a few hundred milliseconds).
- Servers (SCADA, historian, OPC UA, MES gateway) are usually protected by software clustering, virtualization HA, or application-level primary/standby pairs, with failover in seconds to minutes.
- The redundant pair must be synchronized (state, configuration, and I/O access) so the survivor continues the process from the last known good state.
- Redundancy raises availability only if failure modes are independent, so common-cause failures (shared power, shared switch, shared software bug) must be designed out.

### Availability Fundamentals

Availability $A$ of a component is:

$$A = \frac{MTBF}{MTBF + MTTR}$$

For a 1-out-of-2 (parallel) redundant pair of independent identical units with individual availability $A_1$:

$$A_{sys} = 1 - (1 - A_1)^2$$

For a 2-out-of-3 (TMR) voting arrangement with identical units:

$$A_{2oo3} = 3A_1^2 - 2A_1^3$$

**Example**

A controller has $A_1 = 0.999$ (about 8.76 hours downtime per year).

$$A_{sys} = 1 - (1 - 0.999)^2 = 1 - 10^{-6} = 0.999999$$

This is roughly 31.5 seconds of downtime per year *in the ideal case*. Real systems fall short of this because of imperfect failover coverage $c$ (the probability that a failure is detected and switched over successfully), common-cause failures, and switchover time itself. A more realistic model includes coverage:

$$A_{sys} \approx 1 - (1 - A_1)^2 - (1 - c)\,\cdot\,2(1 - A_1)$$

The uncovered-failure term usually dominates, which is why **diagnostic coverage** and **failover testing** matter more than adding a third node.

### Redundancy Architectures

| Architecture | Description | Failover Behavior | Typical Use |
| --- | --- | --- | --- |
| Cold standby | Spare unpowered or unconfigured; manually swapped | Minutes to hours | Non-critical equipment, spares strategy |
| Warm standby | Spare powered, configured, not synchronized in real time | Seconds to minutes | Servers, historians |
| Hot standby | Spare powered, running, continuously synchronized | Milliseconds to seconds | PLCs, DCS controllers, SCADA servers |
| Active/Active (load sharing) | Both nodes serve simultaneously | Near-zero (surviving node absorbs load) | Server farms, OPC gateways |
| Lockstep / Dual modular | Two CPUs execute identical instructions cycle by cycle with comparison | Zero (fault detected by comparison) | Safety and high-integrity controllers |
| TMR (2oo3) | Three units vote on outputs | Zero, masks single faults | Safety systems, turbine control |

### Controller Redundancy

#### Hot-Standby Controller Pair

In a hot-standby pair, one controller is **Primary** (owns outputs) and the other is **Secondary/Standby** (tracks state, ready to assume control). Both run the same program image.

Core mechanisms:

1. **Synchronization link**: a dedicated, often proprietary, high-speed link (fiber or copper) between the two CPUs carrying state data. It is separate from the plant control network so that heavy control traffic cannot delay synchronization.
2. **State transfer**: the primary transmits program variables, timers, counters, PID integrator states, and sequence step data to the standby, either as complete image copies or as deltas at the end of each scan.
3. **I/O access**: both controllers must reach the same I/O. This is done via redundant I/O networks (dual-homed remote I/O), shared I/O chassis, or redundant communication adapters.
4. **Health monitoring**: heartbeat, watchdog, self-diagnostics, and comparison of scan status.
5. **Arbitration**: a deterministic rule decides which node is primary, avoiding a "split brain" where both believe they own outputs.

```mermaid
flowchart LR
    subgraph CTRL[Redundant Controller Pair]
        P[Primary Controller]
        S[Standby Controller]
        P <-->|Sync link: state, heartbeat| S
    end
    SW1[Control Network A]
    SW2[Control Network B]
    RIO[Dual-homed Remote I/O]
    HMI[SCADA / HMI Server]
    P --- SW1
    S --- SW1
    P --- SW2
    S --- SW2
    SW1 --- RIO
    SW2 --- RIO
    SW1 --- HMI
    SW2 --- HMI
```

#### Bumpless Transfer

**Bumpless transfer** means that outputs do not exhibit a step, spike, or drop when control transfers from primary to standby. Requirements:

- The standby's internal states (PID integral term, ramp generators, filters, sequencer step) match the primary at the moment of switchover.
- Output modules hold last state or receive the new controller's identical value within the module's fail-safe/hold timeout.
- Scan-cycle alignment: the standby resumes from the last *synchronized* scan, so up to one scan of process update may be replayed or lost.

If the sync data is one scan old and the plant dynamics are slow relative to the scan time, the effect is negligible. For fast processes (motion, high-speed packaging), the maximum acceptable switchover time must be compared against the physical process time constants.

#### Failure Detection and Switchover Triggers

Typical triggers for switchover (product behavior varies by vendor and version):

- CPU hardware fault or watchdog timeout
- Loss of power to the primary
- Loss of the primary's connection to I/O or to the control network
- Major program fault (stop mode) on the primary
- Manual operator or engineering command (used for maintenance and online upgrades)
- Failed synchronization or mismatch detected by diagnostics

**Switchover time** can be modeled as:

$$T_{switch} = T_{detect} + T_{decide} + T_{takeover} + T_{io\_settle}$$

Where $T_{detect}$ is the fault detection latency (often bounded by the heartbeat period times a miss count), $T_{decide}$ is arbitration, $T_{takeover}$ is the time to activate outputs and connections, and $T_{io\_settle}$ is the time for I/O modules and connected devices to accept the new owner. For many commercial PLC redundancy systems this total lies in the tens to hundreds of milliseconds; exact values depend on the platform, program size, and network design [Unverified for any specific product, consult vendor specifications].

#### Split-Brain Prevention

A **split brain** occurs when the sync link fails but both controllers are still healthy, and both attempt to become primary. Mitigations:

- Use **redundant sync channels** (two independent links).
- Use a **third-party arbiter**: a shared I/O signal, disk (quorum), or a witness node.
- Enforce a fixed role priority so the designated secondary never promotes itself while it can still see the primary via any other path.
- Design the I/O modules to accept commands from only one owner (output ownership locking).

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> Primary: Wins arbitration
    Init --> Standby: Loses arbitration
    Standby --> Primary: Primary failed (heartbeat lost, all paths)
    Primary --> Standby: Manual switchover / demoted
    Primary --> Faulted: Internal fault
    Standby --> Faulted: Internal fault
    Faulted --> Init: Repair and reset
    Standby --> Standby: State synchronization
```

#### Synchronization Modes

| Mode | Description | Trade-off |
| --- | --- | --- |
| End-of-scan sync | State copied once per scan | Simple; adds scan-time overhead proportional to data size |
| Event/Delta sync | Only changed data is sent | Lower bandwidth; more complex tracking |
| Lockstep | Instruction-level or cycle-level identical execution with comparison | Highest determinism; requires matched hardware |
| Application-level sync | Program explicitly marks variables to synchronize | Flexible; risk of forgetting critical variables |

**Example: Sizing sync overhead**

Assume 20,000 bytes of tagged state must synchronize each scan over a 100 Mbit/s link:

$$T_{sync} = \frac{20{,}000 \times 8}{100 \times 10^{6}} = 1.6\ \text{ms (raw transfer)}$$

Adding protocol overhead and processing (say a factor of 2 to 3) puts the practical figure near 3 to 5 ms of added scan time [Inference, actual overhead depends on the implementation]. If the control scan is 10 ms, this is a significant fraction and may justify reducing the synchronized data set.

### Safety Controller Redundancy

Safety-rated controllers (SIL 2/3 under IEC 61508 and IEC 61511 or PL d/e under ISO 13849) use redundancy for both safety integrity and availability.

- **1oo2 (one-out-of-two)**: either channel can trip the process. Improves safety (low probability of failure on demand) but reduces availability (either channel's spurious fault trips).
- **2oo2**: both channels must agree to trip. Improves availability but weakens safety.
- **1oo2D**: 1oo2 with diagnostics, where a diagnosed fault in one channel lets the other channel continue.
- **2oo3 (TMR)**: majority voting masks a single fault in either direction, offering both high safety and high availability.

Safety redundancy is certified at the product and architecture level. Redundancy for availability in a *standard* control system does not confer safety certification. Keep the safety and basic process control functions logically and physically segregated per applicable standards.

### Redundancy in Control Protocols

Several industrial protocols define or support controller redundancy directly.

#### PROFINET System Redundancy (S2) and Controller Redundancy

- **S2 system redundancy**: an IO device maintains two Application Relations (ARs) with two IO controllers, one primary and one backup, both active in the communication sense. The device accepts outputs only from the controller whose AR is flagged primary.
- **R1 / R2 network redundancy** is a network concept (e.g., MRP, which is not controller redundancy).
- Switchover is coordinated by the controllers, and the IO device changes the active data source without needing reconfiguration.

#### EtherNet/IP and CIP

- Redundant controllers appear to the network as a single logical device or as a pair, depending on the vendor's implementation.
- I/O adapters accept connections from the current primary; upon switchover the new primary re-establishes or takes over connections. Connection **RPI** and **timeout multiplier** settings determine whether outputs hold or fall to a safe state during switchover.

#### Modbus TCP

- Modbus has no native redundancy semantics. Redundancy is implemented at the application or gateway level, typically with a **virtual IP address** (floating IP) that moves to the surviving node, or with a client that polls both servers and selects the healthy one.
- Because Modbus TCP connections are stateful, a floating IP change forces clients to reconnect. Clients should implement reconnect logic with bounded retry intervals.

#### OPC UA Server Redundancy

OPC UA defines redundancy in its specification (Part 4). Key concepts:

- **ServerRedundancy** object and **RedundancySupport** modes: `None`, `Cold`, `Warm`, `Hot`, `HotAndMirrored`, and `Transparent`.
- **Non-transparent redundancy**: the client is aware of redundant servers, retrieves the list of redundant server URIs, monitors the `ServiceLevel` value (0 to 255), and connects to the server with the highest service level.
- **Transparent redundancy**: the server set presents as a single endpoint (for example, behind a virtual IP), and failover is hidden from the client.
- **Client redundancy**: `RedundantServerSet` and related client-side session management to keep subscriptions alive across failover.

```mermaid
sequenceDiagram
    participant C as OPC UA Client
    participant S1 as Server 1 (ServiceLevel 255)
    participant S2 as Server 2 (ServiceLevel 200)
    C->>S1: CreateSession, Subscribe
    S1-->>C: Data changes
    Note over S1: Fault occurs
    C->>S1: Publish request (no response, timeout)
    C->>S2: Read ServiceLevel
    S2-->>C: ServiceLevel = 255 (promoted)
    C->>S2: CreateSession, recreate subscriptions
    S2-->>C: Data changes resume
```

**Client-side failover pseudocode**

```python
# Illustrative pseudocode for OPC UA non-transparent redundancy.
# Library-specific API names will differ.
import time

SERVERS = ["opc.tcp://srv-a:4840", "opc.tcp://srv-b:4840"]
SERVICE_LEVEL_HEALTHY = 200  # threshold, site-defined

def read_service_level(client):
    # Node id for ServiceLevel is standard: ns=0;i=2267
    return client.get_node("ns=0;i=2267").get_value()

def select_best_server():
    best, best_level = None, -1
    for url in SERVERS:
        try:
            c = connect(url, timeout=2.0)
            level = read_service_level(c)
            if level > best_level:
                if best: best.disconnect()
                best, best_level = c, level
            else:
                c.disconnect()
        except Exception:
            continue
    return best, best_level

def run():
    while True:
        client, level = select_best_server()
        if client is None:
            time.sleep(1.0)
            continue
        sub = client.create_subscription(period_ms=500, handler=on_data)
        sub.subscribe_nodes(MONITORED_NODES)
        while True:
            time.sleep(1.0)
            try:
                if read_service_level(client) < SERVICE_LEVEL_HEALTHY:
                    break            # re-evaluate; a better server may exist
            except Exception:
                break                # connection lost, fail over
        client.disconnect()
```

### Server Redundancy

Servers in industrial systems include SCADA/HMI servers, historians, alarm servers, OPC/data gateways, batch and MES servers, engineering/asset management servers, and domain/infrastructure services (DNS, DHCP, Active Directory, time servers).

#### SCADA Server Redundancy Models

1. **Hot-standby pair (application-level)**: Primary and standby SCADA servers both poll field devices (or only the primary polls with the standby receiving replicated data). The standby monitors the primary via heartbeat and promotes itself on failure. Clients (operator stations) connect to a service name or virtual IP and reconnect to the new primary.
2. **Active/Active with polling on both**: Both servers poll field devices independently, which doubles field traffic but shortens failover because the standby already has current data.
3. **Cluster (OS-level)**: Windows Server Failover Clustering (WSFC), Linux Pacemaker/Corosync, with shared or replicated storage and a cluster IP.
4. **Virtualization HA**: VMware vSphere HA, Microsoft Hyper-V failover clustering, or Proxmox HA restarts the VM on another host after host failure. Fault Tolerance features (e.g., lockstep VM replication) can eliminate restart time at higher resource cost.

```mermaid
flowchart TB
    subgraph OPS[Operator Layer]
        HMI1[HMI Client 1]
        HMI2[HMI Client 2]
    end
    subgraph SRV[SCADA Server Pair]
        PS[Primary Server]
        SS[Standby Server]
        PS <-->|Heartbeat + data replication| SS
    end
    subgraph FIELD[Control Layer]
        PLC1[Redundant PLC Pair]
        RTU[RTU / Gateways]
    end
    HMI1 --> VIP((Virtual IP / Service Name))
    HMI2 --> VIP
    VIP --> PS
    VIP -.-> SS
    PS --> PLC1
    SS --> PLC1
    PS --> RTU
    SS --> RTU
```

#### Data Continuity: Historian and Alarm Redundancy

- **Historian**: use **dual collectors** (two collectors read the same tags and write to two historians) or **store-and-forward** buffering at the collector so data is retained during outages and back-filled afterward. Synchronize historians using vendor replication or interface failover.
- **Alarms and events**: alarm state (acknowledged, shelved, suppressed) must be replicated between servers so operators do not see re-annunciation or lost acknowledgments after failover.
- **Time synchronization**: both servers must share a common time source (NTP or PTP) so time-stamped data merges without gaps or overlaps. Timestamps should originate at the source device when possible (sequence-of-events recording).

#### Storage and Configuration Synchronization

| Data Type | Synchronization Method | Consideration |
| --- | --- | --- |
| Project/configuration files | File replication, DFS, rsync, or vendor mechanism | Version control; avoid editing on the standby |
| Real-time tag database | In-memory replication over dedicated link | Bandwidth and latency of the sync link |
| Historical database | Database mirroring / log shipping / Always On (SQL), streaming replication (PostgreSQL) | Sync vs async replication trade-off (RPO) |
| Security and user accounts | Directory services replication | Local accounts must be kept identical |

**Recovery objectives**

- **RTO (Recovery Time Objective)**: the maximum tolerable time to restore service.
- **RPO (Recovery Point Objective)**: the maximum tolerable data loss, expressed as time.

Synchronous replication gives an RPO near zero at the cost of write latency. Asynchronous replication reduces latency but can lose the most recent transactions on failover.

#### Cluster Quorum and Fencing

To prevent split brain in server clusters:

- **Quorum**: a majority of votes is required for the cluster to operate. Two-node clusters need a **witness** (file share, cloud, or disk witness) as a third vote.
- **Fencing (STONITH: Shoot The Other Node In The Head)**: before the survivor takes over, it forcibly powers off or isolates the suspect node (via IPMI/iLO/iDRAC, smart PDUs, or storage reservations) so that a hung-but-alive node cannot continue writing.
- **Heartbeat network**: use a dedicated network, ideally redundant, and independent of the production network.

**Example: Pacemaker resource definition (illustrative)**

```bash
# Illustrative Pacemaker/pcs configuration for an active/passive SCADA service.
# Resource agent names, timeouts, and fencing devices depend on the environment.

pcs cluster setup scada-cluster node-a node-b
pcs cluster start --all

# Fencing (required for safe production operation)
pcs stonith create fence-a fence_ipmilan \
    ip=10.10.1.11 username=admin password=SECRET lanplus=1 \
    pcmk_host_list=node-a
pcs stonith create fence-b fence_ipmilan \
    ip=10.10.1.12 username=admin password=SECRET lanplus=1 \
    pcmk_host_list=node-b

# Floating IP that clients use
pcs resource create scada-vip ocf:heartbeat:IPaddr2 \
    ip=192.168.10.100 cidr_netmask=24 op monitor interval=5s

# The SCADA service itself (systemd unit)
pcs resource create scada-svc systemd:scada-server \
    op monitor interval=10s timeout=20s \
    op start timeout=60s op stop timeout=60s

# Keep the IP and the service together, start IP first
pcs constraint colocation add scada-svc with scada-vip INFINITY
pcs constraint order scada-vip then scada-svc

# Prefer node-a; allow failback policy to be set explicitly
pcs constraint location scada-svc prefers node-a=100
pcs resource defaults resource-stickiness=200   # discourage automatic failback
```

**Key Points for the example**

- The `resource-stickiness` value greater than the location preference prevents automatic failback, which avoids a second disruption when the failed node returns. Failback is then a planned, operator-initiated event.
- Fencing is mandatory when shared or replicated storage is used. Without it, a partitioned node can corrupt data.

### Network Integration of Redundant Endpoints

Redundant nodes are only as available as their network attachment.

- **Dual-homing**: connect each node to two independent switches (or independent network segments) using NIC teaming, bonding (Linux active-backup), or protocol-level redundancy (PRP, HSR, MRP).
- **Separation of traffic**: keep the synchronization/heartbeat network, control network, and supervisory/IT network on distinct VLANs or physical networks.
- **MAC/IP behavior on failover**: a floating IP requires a **gratuitous ARP** so switches and neighbors update their tables. Verify that industrial switches accept and quickly relearn the new MAC-to-port binding.
- **Switch failover interplay**: RSTP convergence (hundreds of ms to seconds) can exceed controller failover time. Prefer MRP, PRP, or HSR for the paths where sub-100 ms recovery is needed.
- **Multicast and Layer 2 protocols**: EtherNet/IP implicit messaging and PROFINET RT depend on Layer 2 behavior. Confirm IGMP snooping and querier behavior after a switch or node failover.

```mermaid
flowchart TB
    subgraph LAN_A[Network A]
        SWA[Switch A]
    end
    subgraph LAN_B[Network B]
        SWB[Switch B]
    end
    subgraph NODEP[Primary Node]
        P_A[NIC 1]
        P_B[NIC 2]
    end
    subgraph NODES[Standby Node]
        S_A[NIC 1]
        S_B[NIC 2]
    end
    P_A --- SWA
    S_A --- SWA
    P_B --- SWB
    S_B --- SWB
    NODEP <-->|Dedicated sync link| NODES
```

### Common Failure Modes and Mitigations

| Failure Mode | Consequence | Mitigation |
| --- | --- | --- |
| Split brain | Two owners of outputs or data corruption | Redundant heartbeat paths, quorum/witness, fencing, output ownership locking |
| Common-cause failure | Both nodes fail together | Separate power feeds/UPS, diverse cooling, staggered software patching, physical separation |
| Undetected standby failure (latent fault) | Failover fails when needed | Continuous diagnostics, periodic scheduled switchover tests, monitoring of standby health |
| Sync desynchronization | Standby holds stale/incorrect state | Sync-status monitoring; block switchover if unsynchronized; alarm on desync |
| Software bug replicated to both nodes | Simultaneous crash | Software diversity for safety systems, staged updates, tested rollback |
| Failover flapping | Repeated oscillation between nodes | Hysteresis, hold-down timers, no automatic failback |
| Client not reconnecting | Loss of visibility although server recovered | Client reconnect logic, subscription re-creation, testing of clients |
| Configuration drift | Different behavior after failover | Automated configuration synchronization, checksums, change control |
| Shared dependency (DNS, AD, NTP) | Both nodes affected by infrastructure loss | Redundant infrastructure services, local caching, IP-based fallback |

### Maintenance and Online Changes

Redundancy supports **online upgrades and modifications**:

1. Verify both nodes are healthy and synchronized.
2. Upgrade the standby (firmware, OS patch, program change).
3. Confirm the standby returns to a synchronized state.
4. Perform a controlled switchover.
5. Upgrade the former primary (now standby).
6. Resynchronize and optionally return to the original role.

Not every change is supported online (for example, some firmware revisions require matched versions, or some program structure edits force a full download). Check vendor documentation for supported online-change scenarios and version compatibility, since behavior varies by product and release.

### Testing and Validation

Redundancy that is not tested is an assumption, not a feature.

**Test plan checklist**

1. **Functional switchover**: manual switchover under load; record output behavior and duration.
2. **Fault injection**: pull power, disconnect sync link, disconnect one network, halt CPU/service, kill process, fill disk.
3. **Split-brain test**: disconnect the sync link only while both nodes are healthy; verify only one node retains output control.
4. **Client behavior**: verify HMI, historian collectors, and OPC clients reconnect and resume subscriptions.
5. **Data integrity**: check for gaps or duplicates in the historian; verify alarm states after failover.
6. **Failback**: confirm return to the original node is controlled and does not produce a disturbance.
7. **Repeatability**: repeat tests multiple times, and at different process states, to expose race conditions.
8. **Documentation**: record measured $T_{switch}$ against the requirement and retain results in the validation package (FAT/SAT).

**Example: Monitoring script for a sync-status tag (illustrative)**

```python
# Illustrative monitor: alarm if the standby is not synchronized for too long.
import time

MAX_UNSYNC_SECONDS = 30

def monitor(read_tag, raise_alarm, clear_alarm):
    unsync_since = None
    while True:
        synced = bool(read_tag("Redundancy.StandbySynchronized"))
        role_ok = read_tag("Redundancy.Role") in ("Primary", "Standby")
        now = time.monotonic()

        if synced and role_ok:
            unsync_since = None
            clear_alarm("REDUNDANCY_DEGRADED")
        else:
            unsync_since = unsync_since or now
            if now - unsync_since > MAX_UNSYNC_SECONDS:
                raise_alarm("REDUNDANCY_DEGRADED",
                            "Standby not synchronized; failover not assured")
        time.sleep(1.0)
```

### Design Guidelines

- Define **requirements first**: maximum tolerable switchover time, RTO, RPO, and the consequence of a failed failover.
- Match the redundancy level to the process criticality; over-engineering adds complexity, which itself creates failure modes.
- Eliminate single points of failure in the entire chain: power supplies, UPS, switches, cabling routes, I/O modules, field devices, time sources, and infrastructure services.
- Prefer deterministic, vendor-supported redundancy for controllers; use standards-based mechanisms (OPC UA redundancy, cluster software) for servers.
- Make the **standby observable**: expose sync status, role, and diagnostic counters to operators and monitoring systems.
- Avoid automatic failback unless there is a specific reason for it.
- Segregate safety and basic control functions.
- Plan for **cybersecurity**: redundant pairs double the attack surface for synchronization links. Keep sync links isolated, and apply IEC 62443 zone and conduit principles.
- Validate with fault-injection tests during FAT and SAT, and repeat periodically (proof testing).

### Relevant Standards and References

- IEC 61508 and IEC 61511: functional safety architectures (1oo2, 2oo3, and so on)
- IEC 62439-3: PRP and HSR (network-level redundancy for endpoints)
- IEC 62439-2: MRP (Media Redundancy Protocol)
- IEC 61158 / IEC 61784: fieldbus profiles including PROFINET
- OPC UA specification, Part 4 (Services), Redundancy section, and Part 5 (Information Model)
- IEC 62443: industrial cybersecurity
- IEC 61131-3: PLC programming, relevant to variable retention and synchronization design

**Conclusion**

Controller and server redundancy raises availability by removing the endpoint as a single point of failure, but its value depends on correct synchronization, unambiguous role arbitration, independent failure modes, and rigorous testing. Controllers rely on hot-standby or lockstep mechanisms with bumpless transfer and millisecond-scale switchover, while servers use clustering, virtualization HA, or application-level primary/standby pairs with RTO and RPO targets. Protocol-level features (PROFINET S2, OPC UA `ServiceLevel`-based redundancy) and network-level features (dual-homing, PRP/HSR, MRP) must be designed together with the endpoints.

**Related Topics**

- Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR)
- Media Redundancy Protocol (MRP) and Ring Topologies
- OPC UA Redundancy: Client and Server Models
- PROFINET System Redundancy (S2) and R1/R2 Network Redundancy
- Safety System Architectures: 1oo2, 2oo3, and SIL Verification
- Cluster Quorum, Fencing, and Split-Brain Prevention
- Virtualization HA and Fault Tolerance for SCADA
- Historian Redundancy and Store-and-Forward Data Collection
- Availability Modeling: Markov Chains and Reliability Block Diagrams
- Redundant Power Supply and UPS Design
- Time Synchronization Redundancy (NTP, PTP Grandmaster Failover)
- Cybersecurity for Redundant Systems (IEC 62443 Zones and Conduits)