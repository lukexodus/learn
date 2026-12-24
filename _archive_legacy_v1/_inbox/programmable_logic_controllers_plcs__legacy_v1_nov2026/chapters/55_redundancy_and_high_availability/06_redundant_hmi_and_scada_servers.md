## Redundant HMI and SCADA Servers


### Overview

The supervisory layer of a PLC-based control system consists of HMI/SCADA servers (data acquisition, alarming, historian logging, security, and application services) and the clients that operators use to view and command the process. PLCs keep executing control logic if this layer fails, but operators lose visibility, alarm annunciation, command capability, and data logging. Redundant supervisory servers remove that single point of failure.

**Terminology refresher**

- **HMI (Human-Machine Interface)**: the operator-facing display and command application, either a local panel or a client of a SCADA server.
- **SCADA server**: the process that polls PLCs through drivers (native protocols or OPC UA), maintains the tag database, evaluates alarms, logs history, and serves clients.
- **Active / Standby**: the active server owns data acquisition and client service. The standby tracks state and takes over on failure. Some vendors use Primary/Secondary or Master/Backup.
- **Failover / Failback**: the role transfer on failure, and the optional return to the original roles after repair.
- **Split brain**: both servers believe they are active and issue writes or alarms independently.
- **Quorum / Witness**: a third party (a node, a service, or a PLC tag) used to decide which server is allowed to be active when the servers cannot see each other.
- **Store-and-forward**: local buffering of history or events during an outage, replayed to the destination when it is reachable again.
- **Hot standby PLC redundancy**: a pair of PLCs in which the backup tracks the primary and takes over within milliseconds to a few scans. It is a different layer from supervisory redundancy, but the two interact because the servers must reconnect to whichever PLC is controlling.

> Terminology, supported topologies, and timing differ by vendor, product, and version. Verify against the documentation for your exact platform.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 440" width="720" height="440" role="img">
<title>Redundant SCADA Architecture (svg_diagram)</title>
<rect x="0" y="0" width="720" height="440" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Redundant SCADA Architecture (svg_diagram)</text>
<rect x="40" y="44" width="190" height="44" rx="6" fill="#e2f0d9" stroke="#333333" />
<text x="135" y="71" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Operator Client 1</text>
<rect x="265" y="44" width="190" height="44" rx="6" fill="#e2f0d9" stroke="#333333" />
<text x="360" y="71" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Operator Client 2</text>
<rect x="490" y="44" width="190" height="44" rx="6" fill="#e2f0d9" stroke="#333333" />
<text x="585" y="71" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Web / Mobile Client</text>
<line x1="135" y1="88" x2="135" y2="112" stroke="#333333" stroke-width="2" />
<line x1="360" y1="88" x2="360" y2="112" stroke="#333333" stroke-width="2" />
<line x1="585" y1="88" x2="585" y2="112" stroke="#333333" stroke-width="2" />
<line x1="135" y1="112" x2="585" y2="112" stroke="#333333" stroke-width="3" />
<text x="247" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Client Network (VIP / balancer)</text>
<line x1="190" y1="112" x2="190" y2="160" stroke="#333333" stroke-width="2" />
<line x1="530" y1="112" x2="530" y2="160" stroke="#333333" stroke-width="2" />
<rect x="90" y="160" width="200" height="80" rx="6" fill="#d6ecff" stroke="#333333" />
<text x="190" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">SCADA Server A: ACTIVE</text>
<text x="190" y="210" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Drivers, alarms, tags, history</text>
<rect x="430" y="160" width="200" height="80" rx="6" fill="#fff2cc" stroke="#333333" />
<text x="530" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">SCADA Server B: STANDBY</text>
<text x="530" y="210" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Drivers, alarms, tags, history</text>
<line x1="290" y1="185" x2="430" y2="185" stroke="#333333" stroke-width="2" />
<line x1="290" y1="205" x2="430" y2="205" stroke="#333333" stroke-width="2" />
<text x="360" y="178" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Redundancy link</text>
<text x="360" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">heartbeat + sync</text>
<rect x="290" y="252" width="140" height="34" rx="6" fill="#f4d9f4" stroke="#333333" />
<text x="360" y="274" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Witness / Quorum</text>
<line x1="300" y1="262" x2="190" y2="240" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="420" y1="262" x2="530" y2="240" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="130" y1="240" x2="130" y2="330" stroke="#333333" stroke-width="2" />
<line x1="590" y1="240" x2="590" y2="330" stroke="#333333" stroke-width="2" />
<line x1="130" y1="330" x2="590" y2="330" stroke="#333333" stroke-width="3" />
<text x="360" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Control Network (dual path / ring)</text>
<line x1="180" y1="330" x2="180" y2="355" stroke="#333333" stroke-width="2" />
<line x1="360" y1="330" x2="360" y2="355" stroke="#333333" stroke-width="2" />
<line x1="540" y1="330" x2="540" y2="355" stroke="#333333" stroke-width="2" />
<rect x="105" y="355" width="150" height="44" rx="6" fill="#e2f0d9" stroke="#333333" />
<text x="180" y="382" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">PLC 1</text>
<rect x="285" y="355" width="150" height="44" rx="6" fill="#e2f0d9" stroke="#333333" />
<text x="360" y="382" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">PLC 2</text>
<rect x="465" y="355" width="150" height="44" rx="6" fill="#e2f0d9" stroke="#333333" />
<text x="540" y="382" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Redundant PLC Pair</text>
<text x="360" y="424" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Both servers can reach every PLC; only the active server issues writes</text>
</svg>

### Redundancy Layers

Redundancy in the supervisory layer is not a single feature. Each layer can fail independently, and each needs its own mechanism.

| Layer | Failure example | Typical redundancy mechanism |
| --- | --- | --- |
| Server hardware / power | PSU, disk, motherboard failure | Redundant PSUs, RAID, dual feeds, second physical node |
| Operating system / virtualization | OS crash, hypervisor host failure | Second node on separate host, hypervisor HA cluster |
| SCADA application | Service crash, memory leak, hang | Application-level active/standby pair |
| Device communication | Driver fault, PLC connection loss | Redundant drivers, dual connection paths, PLC redundancy awareness |
| Historian / database | Disk full, DB corruption | Store-and-forward, replication, dual historians |
| Alarm service | Service stops | Alarm state synchronization between servers |
| Network | Switch or cable failure | Dual NICs, ring (RSTP), PRP/HSR, separate redundancy link |
| Clients | Client PC failure | Multiple clients, web clients, roaming sessions |
| Identity and licensing | Domain controller or license server down | Redundant directory services, license redundancy or local licenses |

**Key Points**

- Application-level redundancy protects against software faults. Virtualization HA protects against host faults. They solve different problems and are often combined.
- Redundancy is only as strong as its shared dependencies: a single switch, domain controller, license server, or UPS can defeat the pair.
- Do not place both nodes on the same hypervisor host, storage array, power feed, or network switch.

### Redundancy Models

| Model | Behavior | Failover time | Cost and complexity |
| --- | --- | --- | --- |
| Cold standby | Backup is installed but stopped. A person or script starts it. | Minutes to hours | Low |
| Warm standby | Backup is running with configuration synchronized, but drivers or logging may be idle. | Seconds to tens of seconds | Medium |
| Hot standby | Backup runs the full application, tracks runtime state, and promotes automatically. | Typically seconds | Medium to high |
| Active-active (parallel acquisition) | Both servers poll PLCs and serve clients. Clients use either. | Near zero for reads | High, with extra PLC load |
| Load sharing (N+1) | Several active servers split areas. A spare covers any failure. | Seconds | High |

**Parallel acquisition versus forwarded data**

| Approach | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Parallel acquisition | Each server polls PLCs independently. | Standby always has current values and independent history. No dependence on the partner for data. | Doubles PLC communication load. Needs identical alarm evaluation and time alignment. |
| Forwarded data | Only the active server polls and forwards values to the standby. | Lowest PLC load. Works with devices that accept one master. | Standby is stale if the link fails. Standby must start polling on takeover, which adds to failover time. |

### Server Roles and States

```mermaid
stateDiagram-v2
    [*] --> Initializing
    Initializing --> Active: Partner absent and arbitration won
    Initializing --> Resync: Partner is active
    Resync --> Standby: Config, history and alarms reconciled
    Standby --> Active: Partner failure confirmed
    Active --> Standby: Controlled handover
    Active --> Isolated: Partner unreachable and quorum lost
    Isolated --> Active: Quorum regained
    Isolated --> Resync: Partner is active
```

| State | Meaning |
| --- | --- |
| Initializing | Self-checks, license check, partner discovery, role arbitration |
| Active | Owns device writes, serves clients, evaluates and annunciates alarms |
| Standby | Tracks configuration and runtime state, ready to promote |
| Resync | Returning node reconciles configuration, history gaps, and alarm state with the active partner |
| Isolated | Node has lost both the partner and quorum and must not issue writes |

### Synchronization

#### What Is Synchronized

| Data class | Purpose | Typical handling |
| --- | --- | --- |
| Project and configuration | Identical screens, tags, scripts, alarm definitions | Pushed from active to standby, or compared by version or checksum |
| Security configuration | Users, roles, permissions, certificates and trust lists | Synchronized or centrally managed. Drift here causes login failures after failover. |
| Runtime tag values | Standby has current process picture | Parallel polling or forwarded updates |
| Alarm state | Active, acknowledged, shelved, suppressed | Replicated event by event or reconciled after failover |
| Alarm and event journal | Audit trail and reporting | Replicated, or independently logged and merged |
| Historical data | Trend and report continuity | Dual logging, replication, or store-and-forward with backfill |
| Operator-set values | Setpoints and manual overrides held in the server | Replicated, or held in the PLC where they survive server changes |
| Client sessions | Logged-in users and open screens | Usually **not** synchronized. Clients reconnect and re-authenticate. |

#### Configuration Drift

Configuration drift occurs when the two nodes run different project versions or settings. Mitigations:

- Make changes on one node only and propagate them through the product's synchronization mechanism.
- Compare project checksums or version identifiers periodically and alarm on mismatch.
- Keep operating system, runtime, driver, and OPC UA library versions aligned within vendor-supported limits.

#### Time Alignment

Alarm ordering, history merging, and sequence-of-events analysis depend on consistent clocks. Synchronize both servers and PLCs to a common time source such as NTP or PTP. The clock skew between servers should satisfy:

$$|t_A - t_B| \ll T_{poll}$$

where $T_{poll}$ is the fastest polling or logging period. Where possible, take timestamps from the PLC (time-stamped at source) rather than from the server clock, so that either server records identical event times.

### Failure Detection and Failover

#### Heartbeat and Detection

Standby nodes detect failure by missed heartbeats:

$$T_{detect} = N_{miss} \times T_{hb}$$

where $T_{hb}$ is the heartbeat period and $N_{miss}$ is the number of consecutive misses tolerated. Smaller values give faster failover but increase false failovers during transient network or CPU stalls. Use at least two independent heartbeat paths.

#### Failover Time Budget

$$T_{failover} = T_{detect} + T_{decide} + T_{promote} + T_{drivers} + T_{client}$$

where $T_{decide}$ is the arbitration and health check, $T_{promote}$ is the role change, $T_{drivers}$ is the time to open PLC connections, re-register subscriptions and complete the first full poll, and $T_{client}$ is the time for clients to detect the loss and reconnect.

**Example**

Illustrative values, not vendor specifications:

| Component | Value |
| --- | --- |
| $T_{hb}$ | 1 s |
| $N_{miss}$ | 3, so $T_{detect} = 3$ s |
| $T_{decide}$ | 1 s |
| $T_{promote}$ | 2 s |
| $T_{drivers}$ | 5 s |
| $T_{client}$ | 4 s |

$$T_{failover} = 3 + 1 + 2 + 5 + 4 = 15\ \text{s}$$

In a parallel-acquisition design, $T_{drivers}$ is close to zero because the standby is already connected and polling, so the same system could approach $T_{failover} \approx 10$ s.

```mermaid
sequenceDiagram
    participant C as Operator Client
    participant A as Server A Active
    participant B as Server B Standby
    participant P as PLC
    A->>B: Heartbeat and sync data
    A->>P: Poll tags
    P-->>A: Tag values
    A->>C: Tag updates and alarms
    Note over A: Server A fails
    B->>B: Heartbeats missed N times
    B->>P: Read Server A heartbeat tag
    P-->>B: Heartbeat stale
    B->>B: Promote to ACTIVE
    B->>P: Open driver connections and poll
    C->>C: Connection lost, try next server in list
    C->>B: Reconnect and resubscribe
    B->>C: Current values and alarm states
    Note over B: Runs solo, redundancy-lost alarm raised
```

#### Promotion Decision Logic

A standby must not promote on a single piece of evidence. A representative decision table:

| Condition observed by standby | Action |
| --- | --- |
| Partner heartbeat present on any path | Remain standby |
| Heartbeat lost on dedicated redundancy link only | Raise link alarm. Remain standby. |
| Heartbeat lost on all server-to-server paths, but partner heartbeat still fresh in the PLC | Remain standby. Possible partition. Raise alarm. |
| Heartbeat lost on all paths including the PLC, and self is healthy, reaches PLCs, and holds quorum | Promote to active |
| Self is unhealthy (no PLC connectivity, disk fault, service degraded) | Do **not** promote. Report fault. |

Pseudocode for the same logic:

```text
every heartbeat period:
    partnerAliveLAN   = partner_heartbeat_fresh(path = production_lan)
    partnerAliveLink  = partner_heartbeat_fresh(path = redundancy_link)
    partnerAlivePLC   = partner_heartbeat_fresh(path = plc_tag)
    selfHealthy       = drivers_ok AND storage_ok AND services_ok
    haveQuorum        = witness_reachable OR plc_reachable

    if role == STANDBY:
        if partnerAliveLAN OR partnerAliveLink OR partnerAlivePLC:
            reset(missed_counter)
        else:
            missed_counter += 1
        if missed_counter >= N_MISS AND selfHealthy AND haveQuorum:
            promote_to_active()

    if role == ACTIVE AND NOT haveQuorum AND NOT partnerAliveLAN:
        enter_isolated()    # stop writes, keep reading
```

> The thresholds and the use of the PLC as an observer are design choices, not features of any one product. Many commercial packages implement equivalent logic internally with their own rules.

### Split-Brain Prevention

Split brain occurs when a network partition makes both servers believe the partner is dead. Consequences include duplicate or conflicting writes to PLCs, divergent history, and two sets of alarm acknowledgments.

**Safeguards**

- **Multiple independent heartbeat paths**: a dedicated direct link plus the production network.
- **PLC as third-party observer**: each server writes a heartbeat counter and its role claim to a PLC tag. A standby that can still see the partner's fresh heartbeat in the PLC does not promote.
- **Witness or quorum node**: a third machine or service that grants the active role to one server.
- **Write fencing**: only the node holding the active role is permitted to write to devices. A node in the Isolated state is read-only.
- **Single-master device constraints**: some gateways and field devices accept only one TCP connection. In that case, connection ownership itself enforces exclusivity.
- **Non-preemption**: a returning node rejoins as standby and does not forcibly take the role back.

### PLC Communication Considerations

#### Connection and Load Budget

Every server that polls a PLC consumes PLC connections and communication processing capacity:

$$N_{conn,PLC} = N_{servers} \times N_{sessions,per\ server} + N_{other}$$

The result must stay within the PLC's documented connection limit, including engineering tools and other clients.

**Example**

Two servers each hold 6 sessions to one PLC, plus 4 connections for engineering tools and a third-party gateway: $N_{conn,PLC} = 2 \times 6 + 4 = 16$. If the PLC supports 16 connections, there is no headroom for a diagnostic session during a failover. Reduce sessions per server, consolidate subscriptions, or choose forwarded data from a single poller.

Tag read load scales similarly:

$$R_{reads} = N_{servers} \times \frac{N_{tags}}{T_{poll}}$$

With 5,000 tags polled at 1 s by two servers, the demand is 10,000 tag reads per second before block-read optimization. Block reads, subscription (report-by-exception), and grouped scan classes reduce the actual request count.

#### Behavior With Redundant PLCs

When the PLCs themselves are a redundant pair, the supervisory servers must follow the controlling PLC. Common techniques are a virtual or floating IP address managed by the PLC pair, vendor drivers that are redundancy-aware, or a configured primary and secondary address with automatic switching. Verify how the driver identifies the active PLC and how long reconnection takes, because a PLC switchover and a server failover occurring together compound the time to a clean supervisory picture.

#### OPC UA Server Redundancy

OPC UA defines standardized redundancy behavior for servers and clients. The RedundancySupport setting describes the server's mode (None, Cold, Warm, Hot, Transparent, or HotAndMirrored), and a ServiceLevel value (a byte, 0 to 255) lets clients choose the healthiest server. In the specification's ranges, low values indicate maintenance or no data, mid values indicate a degraded server, and high values indicate a healthy server. Clients that implement non-transparent redundancy monitor ServiceLevel and switch servers when it falls. Support and exact behavior vary by product and version.

#### Control Logic Contract With the Supervisory Layer

The PLC should not assume which server is active, and it should tolerate a server change at any moment. Two patterns help:

1. **Supervisory heartbeat monitoring** so the PLC can detect total loss of supervision and enter a safe state or alarm.
2. **Idempotent command handling** so that a command retried by the new active server after failover does not execute twice.

**Example**

```iecst
FUNCTION_BLOCK FB_SupervisoryLink
VAR_INPUT
    uiHeartbeatA : UINT;          // Counter incremented by SCADA Server A
    uiHeartbeatB : UINT;          // Counter incremented by SCADA Server B
    tTimeout     : TIME := T#5s;  // No-change time before a server is declared dead
END_VAR
VAR_OUTPUT
    bServerAAlive    : BOOL;
    bServerBAlive    : BOOL;
    bSupervisoryOK   : BOOL;      // At least one server is alive
    bSupervisoryLost : BOOL;      // No server is alive
END_VAR
VAR
    uiLastA   : UINT;
    uiLastB   : UINT;
    bChangedA : BOOL;
    bChangedB : BOOL;
    fbStaleA  : TON;
    fbStaleB  : TON;
END_VAR

bChangedA := (uiHeartbeatA <> uiLastA);
uiLastA   := uiHeartbeatA;
bChangedB := (uiHeartbeatB <> uiLastB);
uiLastB   := uiHeartbeatB;

// Timer runs while the counter is not changing; any change resets it
fbStaleA(IN := NOT bChangedA, PT := tTimeout);
fbStaleB(IN := NOT bChangedB, PT := tTimeout);

bServerAAlive    := NOT fbStaleA.Q;
bServerBAlive    := NOT fbStaleB.Q;
bSupervisoryOK   := bServerAAlive OR bServerBAlive;
bSupervisoryLost := NOT bSupervisoryOK;
END_FUNCTION_BLOCK
```

```iecst
FUNCTION_BLOCK FB_CommandGate
VAR_INPUT
    udiCmdId  : UDINT;   // Written by SCADA; must change for every new command
    iCmdCode  : INT;     // Command type
    rCmdValue : REAL;    // Command argument
    bAllowed  : BOOL;    // Process interlocks permit the command
END_VAR
VAR_OUTPUT
    udiAckId  : UDINT;   // Echo of last processed command ID
    iResult   : INT;     // 1 = accepted, -1 = rejected, 0 = none
    bExecute  : BOOL;    // One-scan pulse to the command logic
END_VAR
VAR RETAIN
    udiLastId : UDINT;
    bInitDone : BOOL;
END_VAR

bExecute := FALSE;

// On first run, adopt the current ID so a stale command is not replayed
IF NOT bInitDone THEN
    udiLastId := udiCmdId;
    udiAckId  := udiCmdId;
    bInitDone := TRUE;
END_IF;

IF udiCmdId <> udiLastId THEN
    udiLastId := udiCmdId;
    udiAckId  := udiCmdId;
    IF bAllowed THEN
        bExecute := TRUE;
        iResult  := 1;
    ELSE
        iResult  := -1;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Usage notes:

- The SCADA server increments `uiHeartbeatA` or `uiHeartbeatB` at a fixed period (for example every 1 s) that is much longer than the PLC scan time.
- A new active server that finds `udiAckId` equal to its pending command ID knows the command already executed and does not resend it. If `udiAckId` is older, it resends with the same ID, and the PLC either executes it once or ignores a duplicate.
- Interlock logic (`bAllowed`) stays in the PLC, so a failover cannot bypass safety or permissive conditions.
- Behavior of retained variables on cold start versus warm restart varies by controller. Verify retention behavior for your platform.

**Output**

Illustrative PLC diagnostic view during a server failover (values are examples):

```text
t = 0.0 s    HeartbeatA = 4012   HeartbeatB = 3988   A_Alive=TRUE   B_Alive=TRUE
t = 1.0 s    HeartbeatA = 4013   HeartbeatB = 3989
t = 2.0 s    HeartbeatA = 4013   HeartbeatB = 3990   (A stops incrementing)
t = 7.0 s    A_Alive=FALSE (timeout 5 s)   B_Alive=TRUE   SupervisoryOK=TRUE
t = 9.2 s    CmdId from B = 88102   AckId = 88102   Result = 1 (accepted once)
```

### Alarm Handling During Failover

| Concern | Effect | Mitigation |
| --- | --- | --- |
| Alarm state mismatch | Standby shows an alarm as unacknowledged that the operator already acknowledged | Replicate acknowledgment events, or hold alarm state in the PLC |
| Alarm flood on takeover | New active server re-evaluates all conditions and re-annunciates | Synchronize alarm state, use startup suppression delays, use deadbands and on-delays |
| Lost alarm transitions | An alarm that came and went during the gap is never recorded | Use PLC-side alarm timestamping and buffering (sequence-of-events) |
| Duplicate notifications | Both servers send email, SMS, or pager messages | Enable notification only from the active role |
| Shelving and suppression lost | Previously shelved alarms reappear | Replicate shelving, or store it in the PLC or shared database |
| Audit gaps | Operator actions missing in one server's journal | Merge journals on resync, record operator actions in a replicated store |

Operator-visible indicators for redundancy status (which server is active, standby health, sync state) should appear on every client and should alarm when redundancy is lost, so a silent single-server condition is not mistaken for a healthy pair.

### Historian and Data Continuity

Approaches to history continuity:

- **Dual logging**: both servers log independently to local or separate databases. Simple, but histories can differ slightly.
- **Replication**: active writes to its historian and replicates to the standby database. Needs reliable synchronization and conflict handling.
- **Store-and-forward**: when the destination database is unreachable, the server buffers records locally and forwards them later. The buffer size is:

$$S_{buf} = R_{log} \times T_{outage} \times B_{rec}$$

where $R_{log}$ is the logged records per second, $T_{outage}$ is the longest outage to be covered, and $B_{rec}$ is the bytes per record including overhead.

**Example**

With $R_{log} = 5{,}000$ records/s, $T_{outage} = 4\ \text{h} = 14{,}400$ s, and $B_{rec} = 50$ bytes:

$$S_{buf} = 5000 \times 14400 \times 50 = 3.6 \times 10^{9}\ \text{bytes} \approx 3.6\ \text{GB}$$

Provision storage with margin beyond this, and alarm on buffer depth. Backfill after an outage consumes disk, network, and database bandwidth, so schedule or throttle replay to avoid disturbing live operation [Inference: the impact depends on the historian and its throttling options].

For data that must not have gaps, log with PLC-side time stamps and buffering so that the history can be reconstructed regardless of which server was active.

### Client Behavior

| Client type | Failover behavior | Notes |
| --- | --- | --- |
| Thick (installed) client | Configured with an ordered server list. Detects loss, reconnects to the next server. | Shortest client-side delay when configured for fast reconnect |
| Web / thin client | Reconnects through a virtual IP, DNS name, or load balancer. May require refresh or re-login. | Session state may be lost. Health checks on the balancer must reflect the active role. |
| Local HMI panel | Connects directly to PLC or to a server | Consider panels as independent fallback displays |
| Mobile / remote | Through gateway, VPN, or reverse proxy | Gateway must also be redundant |

Design guidance:

- Clients should show a clear connection-loss indication and block commands until the connection is restored.
- Prefer operator commands that are idempotent or confirmed by field feedback, because a command in flight at the instant of failover may or may not have been executed.
- Plan for at least one independent view path (for example, a local panel on critical equipment) that does not depend on the SCADA servers.

### Network and Infrastructure

- **Dual NICs per server**: one for client and supervisory traffic, one for control or device traffic. A separate dedicated link for redundancy traffic keeps synchronization from competing with operations.
- **Redundant switching**: ring topologies with RSTP or vendor ring protocols, or parallel networks such as PRP or HSR for zero-recovery-time paths. Reconvergence time depends on topology and configuration and must be included in the failover time budget.
- **Segmentation**: separate client, server, control, and management networks with controlled conduits between them.
- **Virtual IP or load balancer**: gives clients a stable address. It must follow the active role through health checks.
- **Virtualization**: hypervisor HA restarts a failed virtual machine on another host, which typically takes minutes because the guest operating system must boot. Lockstep fault-tolerance features can reduce this to near zero, but they replicate guest faults too, so they do not protect against operating system or application failures. Use anti-affinity rules so the two application nodes are never placed on the same host.
- **Power**: separate UPS and distribution feeds for each node and its network equipment.

### Security Considerations

Redundancy increases the number of nodes, services, and credentials that must be protected.

- Harden both nodes identically and patch them in a controlled rolling sequence.
- Protect the redundancy link and witness from unauthorized access, because spoofed heartbeats can trigger false failovers.
- Synchronize certificates, trust lists, and credential stores so authentication continues to work after failover.
- Restrict who can force a manual switchover or change redundancy settings.
- Back up configuration from both nodes. Redundancy does not replace backups, change management, or disaster recovery.

### Platform Comparison

> Conceptual guide only. Feature names, modes, and limits change between versions.

| Platform family | Redundancy concept | Notable behavior |
| --- | --- | --- |
| Ignition (Gateway redundancy) | Master and backup gateways linked over a dedicated connection | Configuration synchronized to backup. Backup activity level (cold, warm, or hot) controls how much the backup runs before takeover. Store-and-forward supports history continuity. |
| Siemens WinCC (redundant servers) | Pair of servers monitoring each other | Process-controlling server serves clients. Archive synchronization after a failed server returns. |
| Rockwell FactoryTalk View SE | Primary and secondary HMI servers, plus redundant data servers | Clients switch to the secondary on failure. Directory and data server redundancy are configured separately. |
| AVEVA System Platform / Historian | Redundant application engine pairs, redundant historians | Dedicated redundancy message channel between pair members |
| iFIX and similar SCADA packages | Primary and backup SCADA nodes | Clients fail over between nodes. Data and alarm synchronization options vary. |
| OPC UA (standard) | Server redundancy modes with ServiceLevel | Client-driven server selection in non-transparent modes |

### Maintenance and Rolling Updates

A typical rolling update without loss of supervision:

1. Confirm both nodes are healthy, synchronized, and that configuration versions match.
2. Take the standby out of service, or confirm it is standby and idle.
3. Apply the patch, update, or project change to the standby.
4. Restart the standby and wait for it to reach the synchronized standby state.
5. Perform a controlled manual switchover to the updated node and verify client behavior.
6. Apply the same change to the former active node.
7. Return it to the synchronized standby state and confirm that redundancy is restored.

Whether a mixed-version pair can operate redundantly during the update is platform dependent. Check the vendor's compatibility rules before starting.

### Testing and Validation

| Test | Method | What to verify |
| --- | --- | --- |
| Active server power loss | Remove power from the active server | Measured $T_{failover}$, client reconnection, no duplicate commands |
| Application service kill | Terminate the SCADA process | Detection and promotion on software failure |
| Redundancy link failure | Disconnect the dedicated link | Link alarm. System stays redundant over the remaining path. |
| Full server-to-server partition | Disconnect both server-to-server paths | Exactly one active node, no split brain |
| PLC network loss on active node | Disconnect the active server's control-network port | Active node does not keep the role while blind to the process |
| Standby failure | Stop the standby | Active continues. Redundancy-lost alarm raised. |
| Return and resync | Restart the failed node | Configuration, alarms, and history reconcile. No history gaps beyond expectation. |
| Alarm continuity | Hold alarms active and acknowledged, then fail over | Acknowledgment state preserved, no flood |
| Command in flight | Issue a command and fail over immediately | Command executes at most once |
| Client behavior | Fail over with many clients connected | Reconnect time, session loss, user re-login behavior |
| Concurrent PLC switchover | Fail a PLC pair member and a server together | Combined recovery time within acceptance criteria |
| Rolling update | Perform the maintenance procedure | No loss of supervision |

**Metrics to monitor in production**

- Redundancy state and time spent in non-redundant (solo) operation
- Heartbeat latency and missed-heartbeat counters
- Replication or store-and-forward queue depth and lag
- Failover count and last failover cause
- PLC connection count against limits
- Clock offset between nodes and PLCs
- Configuration checksum or version match

### Availability Impact

For two independent servers, each with availability $A = \frac{MTBF}{MTBF + MTTR}$, an idealized active/standby pair has:

$$A_{pair} = 1 - (1 - A)^2$$

**Example**

Illustrative values: $MTBF = 20{,}000$ h and $MTTR = 4$ h per server, so $A = \frac{20000}{20004} \approx 0.9998$ and:

$$A_{pair} = 1 - (0.0002)^2 \approx 0.99999996$$

This is an upper bound. Real systems lose availability through failover outages, undetected faults, common-cause failures (shared network, storage, power, software defect), and exposure time while running on one node. The expected annual failover outage is approximately:

$$D_{failover} \approx \lambda_{pair} \times T_{failover}$$

With $\lambda_{pair} \approx 2 \times \frac{8760}{20000} = 0.876$ failures per year and $T_{failover} = 15$ s:

$$D_{failover} \approx 0.876 \times 15 \approx 13\ \text{s per year}$$

Short outages of supervisory visibility have different consequences than loss of control, so set the acceptable $T_{failover}$ from operational needs: what the operators can tolerate without sight of the process, and what the process does while unsupervised.

### Common Pitfalls

- **Treating virtualization HA as application redundancy**: a restarted virtual machine means minutes of downtime, and application faults survive the restart.
- **Single shared dependency**: both nodes on one switch, host, storage array, UPS, domain controller, or license server.
- **Unsynchronized alarm state**: operators face alarm floods or lost acknowledgments after failover.
- **PLC connection exhaustion**: two servers plus engineering tools exceed the PLC's connection limit, so the standby cannot connect on takeover.
- **Aggressive heartbeat timing**: false failovers during backups, antivirus scans, or network glitches.
- **No split-brain protection**: both servers write to PLCs after a partition.
- **Configuration drift**: different project, driver, or certificate versions on each node.
- **Time skew**: misordered events and inconsistent history merges.
- **Silent loss of redundancy**: no alarm when the system runs on one node.
- **Untested resync**: failover works in the demonstration, but history and alarm reconciliation fail after a long outage.
- **Non-idempotent commands**: a command retried after failover executes twice.
- **No independent fallback view**: operators have no display of critical equipment when all servers are unavailable.

### Design Checklist

- [ ] Redundancy model (cold, warm, hot, active-active) matches the required recovery time.
- [ ] Failover time budget is calculated and measured, including client reconnection and driver startup.
- [ ] Servers do not share a host, switch, power feed, or storage single point of failure.
- [ ] At least two independent heartbeat paths, plus a witness or PLC-based observer.
- [ ] Write fencing prevents the isolated or standby node from writing to PLCs.
- [ ] PLC connection and polling budgets include both servers plus other clients.
- [ ] Alarm, history, and configuration synchronization are defined and tested.
- [ ] PLC logic monitors supervisory heartbeat and handles duplicate commands safely.
- [ ] Clocks are synchronized across servers and PLCs.
- [ ] Redundancy status is visible to operators and alarms on loss of redundancy.
- [ ] Rolling update procedure is documented and rehearsed.
- [ ] Full failure test matrix executed at commissioning and after major changes.

**Conclusion**

Redundant HMI and SCADA servers keep operators informed and in command when a server, application, or network path fails. Reliable behavior depends on a sound redundancy model, well-defined synchronization of configuration, alarms, and history, a failover time budget that matches operational needs, and strict protection against split brain. The PLC participates by monitoring supervisory heartbeats and handling commands idempotently. Systematic testing of partial failures, resynchronization, and in-flight commands is what confirms that the design works on the specific platform and version in use.

**Related Topics**

- PLC redundancy and controller switchover behavior
- Redundant network topologies (RSTP rings, PRP, HSR)
- OPC UA server and client redundancy and ServiceLevel
- Historian architectures, replication, and store-and-forward tuning
- Alarm management and alarm rationalization (ISA-18.2)
- Virtualization and hypervisor high availability for control systems
- Time synchronization with NTP and PTP in industrial networks
- Disaster recovery and backup strategy for SCADA systems
- Cybersecurity zoning and conduits for redundant supervisory systems (IEC 62443)
- Redundancy acceptance testing (FAT/SAT) for supervisory layers