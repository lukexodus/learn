## Redundant SCADA Design


### Introduction and Scope

A Supervisory Control and Data Acquisition (SCADA) system supervises Programmable Logic Controllers (PLCs) and Remote Terminal Units (RTUs). It acquires data, stores it, raises alarms, shows displays to operators, and relays operator commands back to the controllers. Its main parts are:

- **I/O servers and drivers**, which communicate with field devices.
- **SCADA servers**, which hold the live **tag database** (the named data points with addresses, scaling, alarms, and logging rules), evaluate alarms, and serve clients.
- **Historians and databases**, which archive values and events.
- **Clients**, which present data and accept commands.

Redundant SCADA design adds duplicate components, paths, and procedures so that one failure does not cause loss of supervision. Redundancy raises availability. It does not replace backups, security, or safety systems.

**Key Points**

- Redundancy is designed per layer: field, PLC, network, I/O server, SCADA server, historian, database, clients, power, time, and site.
- The weakest unprotected element in the chain sets the achievable availability.
- Failover coverage, meaning the probability that failover actually works, usually matters more than raw hardware reliability.
- A silent loss of redundancy is the most common real-world failure, so monitoring and alarming the standby state is mandatory.
- The PLC keeps control when SCADA is lost. SCADA redundancy supports supervision and does not replace controller-level or safety-system design.
- Terminology and behavior differ between vendors, so confirm details in the documentation of the platform in use.

---

### Availability Fundamentals

#### Core Formulas

Availability is the fraction of time a system is able to perform its function:

$$A = \frac{MTBF}{MTBF + MTTR}$$

$MTBF$ is the mean time between failures, and $MTTR$ is the mean time to repair. Unavailability is $U = 1 - A$.

For components that must all work (a series chain):

$$A_{series} = \prod_{i=1}^{n} A_i$$

For redundant components where any one suffices, assuming independent failures:

$$A_{parallel} = 1 - \prod_{i=1}^{n}(1 - A_i)$$

**Example**

A supervision chain has three elements: SCADA server (0.9998), network (0.9999), and PLC (0.9995).

$$A_{series} = 0.9998 \times 0.9999 \times 0.9995 \approx 0.99920$$

This is roughly 7.0 hours of downtime per year ($8760 \times 0.0008$). If only the weakest element, the PLC, is duplicated:

$$A_{PLC,pair} = 1 - (0.0005)^2 = 0.99999975$$



$$A_{series} \approx 0.9998 \times 0.9999 \times 0.99999975 \approx 0.99970$$

Downtime falls to roughly 2.6 hours per year. Duplicating the weakest link gives the largest gain, and the remaining unduplicated elements then dominate.

#### Failover Coverage

The parallel formula assumes failover is instant and always works. A more realistic simplified model for an active-standby pair is:

$$D \approx 8760\lambda\left[cT_f + (1-c)MTTR\right] + 8760U^{2}$$

where:

- $D$ is expected downtime in hours per year.
- $\lambda = 1/MTBF$ is the failure rate of the active node.
- $T_f$ is the failover time in hours.
- $c$ is the failover coverage (probability that failover succeeds).
- The second term is the probability that both nodes are down at once.

**Example**

With $MTBF = 50{,}000$ h, $MTTR = 8$ h, and $T_f = 5$ s, compare a single server with a pair at different coverage values.

```python
HOURS_PER_YEAR = 8760

def single_downtime_s(mtbf_h, mttr_h):
    u = mttr_h / (mtbf_h + mttr_h)
    return u * HOURS_PER_YEAR * 3600

def pair_downtime_s(mtbf_h, mttr_h, t_failover_s, coverage):
    lam = 1.0 / mtbf_h
    u = mttr_h / (mtbf_h + mttr_h)
    tf_h = t_failover_s / 3600.0
    failover_h = HOURS_PER_YEAR * lam * (coverage * tf_h + (1 - coverage) * mttr_h)
    both_down_h = HOURS_PER_YEAR * u ** 2
    return (failover_h + both_down_h) * 3600

MTBF, MTTR, TF = 50_000, 8, 5
print(f"Single server : {single_downtime_s(MTBF, MTTR):8.1f} s/yr")
for c in (0.90, 0.95, 0.99, 1.00):
    print(f"Pair, c={c:.2f}  : {pair_downtime_s(MTBF, MTTR, TF, c):8.1f} s/yr")
```

**Output**



```
Single server :   5044.9 s/yr
Pair, c=0.90  :    506.2 s/yr
Pair, c=0.95  :    253.9 s/yr
Pair, c=0.99  :     52.1 s/yr
Pair, c=1.00  :      1.7 s/yr
```

The result shows that failover coverage dominates. Improving $c$ from 0.90 to 0.99 gains far more than any hardware change. Coverage is improved by testing failover, monitoring standby health, and preventing configuration drift.

#### Common-Cause Failures

Duplicated nodes often share causes of failure: the same software bug, the same patch, the same expired certificate, the same power feed, or the same configuration error. The beta-factor model (used in IEC 61508) treats a fraction $\beta$ of failures as common to both nodes:

$$U_{pair} \approx \beta U + \left[(1-\beta)U\right]^{2}$$

**Example**

With $U \approx 0.00016$ (from the example above) and $\beta = 0.05$, the common-cause term is $\beta U \approx 8.0 \times 10^{-6}$, about 250 seconds per year. The independent term is $U^2 \approx 2.6 \times 10^{-8}$, about 1 second per year. The common-cause term is larger by a factor above 300. The $\beta$ value here is illustrative [Inference], since real values depend on the design. The practical lesson is to diversify power, paths, locations, and patch timing, and to avoid single points of configuration.

---

### Redundancy Requirements: RTO, RPO, and Failure Scenarios

Before choosing an architecture, define measurable targets:

| Term | Meaning |
| --- | --- |
| Availability target | Required uptime of supervision, for example expressed as allowable downtime per year |
| RTO (Recovery Time Objective) | Maximum acceptable time to restore supervision after a failure |
| RPO (Recovery Point Objective) | Maximum acceptable data loss, measured in time |
| Failure scenarios | The list of failures the system must survive (single component, single site, double failure) |
| Degraded-mode behavior | What operators can still see and do while running without redundancy |

**Illustrative classification** (a planning aid, not a standard):

| Class | Example Processes | Typical RTO | Typical RPO | Typical Design |
| --- | --- | --- | --- | --- |
| Critical | Pipeline leak detection, grid control, water treatment | Seconds | Zero or near zero | Hot standby at every layer, redundant control center |
| Important | Production lines, utilities | Seconds to a few minutes | Seconds to minutes | Hot or warm servers, store-and-forward history |
| Standard | Non-critical monitoring, reporting | Minutes to hours | Minutes to hours | Single server with fast restore from backup or virtualization HA |

Always state which failures are in scope. A design that survives a single failure may not survive a double failure, a site loss, or a cyberattack.

**Safety and control independence.** SCADA is a supervisory layer. The PLC must continue controlling the process, with defined behavior on loss of supervision. Safety functions belong in an independent safety system and must never depend on SCADA availability.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 600" width="900" height="600" role="img" aria-label="Redundant SCADA reference architecture">
<title>Redundant SCADA Reference Architecture (svg_diagram)</title>
<rect width="900" height="600" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Redundant SCADA Reference Architecture (svg_diagram)</text>
<line x1="20" y1="134" x2="60" y2="134" stroke="#2b6cb0" stroke-width="3" />
<text x="66" y="138" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Network A</text>
<line x1="20" y1="154" x2="60" y2="154" stroke="#dd6b20" stroke-width="3" />
<text x="66" y="158" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Network B</text>
<rect x="140" y="50" width="620" height="60" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="450" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a365d">Operator and Engineering Clients</text>
<text x="450" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Server list: SCADA-A, SCADA-B with auto-reconnect</text>
<line x1="262" y1="110" x2="262" y2="160" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="278" y1="110" x2="278" y2="160" stroke="#dd6b20" stroke-width="2.5" />
<line x1="622" y1="110" x2="622" y2="160" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="638" y1="110" x2="638" y2="160" stroke="#dd6b20" stroke-width="2.5" />
<rect x="140" y="160" width="260" height="80" rx="8" fill="#eaf7ee" stroke="#2f855a" stroke-width="2" />
<text x="270" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#22543d">SCADA Server A (Active)</text>
<text x="270" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Drivers, tags, alarms, history</text>
<rect x="500" y="160" width="260" height="80" rx="8" fill="#eaf7ee" stroke="#2f855a" stroke-width="2" />
<text x="630" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#22543d">SCADA Server B (Standby)</text>
<text x="630" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Drivers, tags, alarms, history</text>
<line x1="402" y1="205" x2="498" y2="205" stroke="#444444" stroke-width="2" />
<polygon points="402,205 412,200 412,210" fill="#444444" />
<polygon points="498,205 488,200 488,210" fill="#444444" />
<text x="450" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">Sync + heartbeat</text>
<rect x="340" y="265" width="220" height="40" rx="6" fill="#f7f0ff" stroke="#6b46c1" stroke-width="2" />
<text x="450" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Witness / Arbiter (quorum)</text>
<line x1="380" y1="265" x2="340" y2="240" stroke="#6b46c1" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="520" y1="265" x2="560" y2="240" stroke="#6b46c1" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="262" y1="240" x2="262" y2="345" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="278" y1="240" x2="278" y2="365" stroke="#dd6b20" stroke-width="2.5" />
<line x1="622" y1="240" x2="622" y2="345" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="638" y1="240" x2="638" y2="365" stroke="#dd6b20" stroke-width="2.5" />
<line x1="140" y1="345" x2="760" y2="345" stroke="#2b6cb0" stroke-width="3" />
<line x1="140" y1="365" x2="760" y2="365" stroke="#dd6b20" stroke-width="3" />
<text x="770" y="349" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Control Net A</text>
<text x="770" y="369" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Control Net B</text>
<circle cx="262" cy="345" r="4" fill="#2b6cb0" />
<circle cx="278" cy="365" r="4" fill="#dd6b20" />
<circle cx="622" cy="345" r="4" fill="#2b6cb0" />
<circle cx="638" cy="365" r="4" fill="#dd6b20" />
<line x1="222" y1="400" x2="222" y2="345" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="318" y1="400" x2="318" y2="365" stroke="#dd6b20" stroke-width="2.5" />
<line x1="582" y1="400" x2="582" y2="345" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="678" y1="400" x2="678" y2="365" stroke="#dd6b20" stroke-width="2.5" />
<circle cx="222" cy="345" r="4" fill="#2b6cb0" />
<circle cx="318" cy="365" r="4" fill="#dd6b20" />
<circle cx="582" cy="345" r="4" fill="#2b6cb0" />
<circle cx="678" cy="365" r="4" fill="#dd6b20" />
<rect x="140" y="400" width="260" height="70" rx="8" fill="#fff5e6" stroke="#c05621" stroke-width="2" />
<text x="270" y="430" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#7b341e">PLC A (Primary)</text>
<text x="270" y="450" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Control logic continues without SCADA</text>
<rect x="500" y="400" width="260" height="70" rx="8" fill="#fff5e6" stroke="#c05621" stroke-width="2" />
<text x="630" y="430" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#7b341e">PLC B (Standby)</text>
<text x="630" y="450" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Synchronized program and state</text>
<line x1="402" y1="435" x2="498" y2="435" stroke="#444444" stroke-width="2" />
<polygon points="402,435 412,430 412,440" fill="#444444" />
<polygon points="498,435 488,430 488,440" fill="#444444" />
<text x="450" y="424" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">Redundancy link</text>
<line x1="270" y1="470" x2="270" y2="510" stroke="#555555" stroke-width="2" />
<line x1="630" y1="470" x2="630" y2="510" stroke="#555555" stroke-width="2" />
<rect x="140" y="510" width="620" height="44" rx="8" fill="#ffffff" stroke="#744210" stroke-width="2" />
<text x="450" y="537" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Remote I/O and Field Devices (dual-port or ring topology)</text>
<rect x="140" y="566" width="620" height="28" rx="6" fill="#fffbe6" stroke="#b7791f" stroke-width="1.5" />
<text x="450" y="585" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">UPS A feeds Server A and PLC A. UPS B feeds Server B and PLC B.</text>
</svg>

The diagram shows these design principles:

- Each node has two network connections on separate paths (A and B).
- The server pair has a dedicated synchronization and heartbeat link, plus a witness for arbitration.
- Each PLC is on both control networks, and the pair uses its own redundancy link.
- Power sources are separated per node.

---

### Redundancy Layers

| Layer | Typical Redundancy Method | What It Protects Against |
| --- | --- | --- |
| Field sensors and actuators | Duplicated or voted sensors (for example 2oo3) for critical measurements, handled in the PLC or safety system | Instrument failure |
| Remote I/O | Dual-port adapters, ring topologies | I/O module or cable failure |
| PLC / RTU | Hot-standby controller pair | CPU, power supply, or communication module failure |
| Control and SCADA network | Dual networks, ring protocols, parallel redundancy | Switch, cable, or port failure |
| I/O server / drivers | Dual driver instances, redundant OPC UA servers | Driver crash, gateway failure |
| SCADA server | Active-standby or active-active pair | Server hardware, OS, or application failure |
| Alarm service | Synchronized alarm state across the pair | Loss of alarm history or acknowledgement state |
| Historian and database | Replication, clustering, store-and-forward | Data loss, storage failure |
| Clients | Multiple stations, server lists, load-balanced web access | Workstation failure, client disconnect |
| Power and cooling | Dual feeds, UPS A/B, generators | Power loss, UPS failure |
| Time synchronization | Multiple NTP or PTP sources | Clock source failure |
| Site | Backup control center or disaster recovery site | Site-wide loss |

Redundancy at one layer does not compensate for gaps at another. Assess the chain from sensor to operator screen.

---

### Redundancy Modes and Topologies

#### Hot, Warm, and Cold Standby

| Mode | Standby State | Failover Behavior | Typical Recovery Time [Inference] |
| --- | --- | --- | --- |
| Cold | Installed but stopped, started on demand | State is rebuilt from backup or configuration | Minutes to tens of minutes |
| Warm | Running and partially synchronized | Some state or connections must be established at failover | Tens of seconds to a few minutes |
| Hot | Running and fully synchronized | Near-seamless takeover | Seconds or less |

The ranges are typical orders of magnitude, and actual times depend on the platform, project size, and configuration.

#### Active-Standby versus Active-Active

| Aspect | Active-Standby | Active-Active (Load Sharing) |
| --- | --- | --- |
| Operation | One node serves, the other waits | Both nodes serve simultaneously |
| Complexity | Lower | Higher (state consistency, load balancing) |
| Capacity | Each node sized for 100 percent load | Each node must also handle 100 percent load after a failure |
| Failure behavior | Promotion and client switch | Remaining node absorbs load, possible overload |
| Typical use | Most SCADA servers and PLC pairs | Web or application tiers, scalable gateways |

For both modes, size every node to carry the entire load alone ("N+1" sizing). If both nodes run above about 50 percent utilization in an active-active pair, a single failure can overload the survivor [Inference: the exact threshold depends on workload and headroom policy].

#### Failback Policy

- **Non-preemptive (recommended default):** after the failed node is repaired, it rejoins as standby and the roles stay as they are. This avoids an extra disturbance.
- **Preemptive:** the preferred node reclaims the active role automatically. This risks flapping and unplanned switchovers.

---

### SCADA Server Redundancy

#### Data Acquisition Strategies

| Strategy | How It Works | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Dual-poll (independent acquisition) | Both servers poll the PLCs themselves | Standby has live data, fast failover | Doubles PLC communication load, alarm states must be synchronized |
| Active-only poll with replication | Active server polls, replicates values to standby | Lower PLC load | Standby data depends on replication, driver connections start at failover |
| Redundant OPC UA servers | Client connects to one or more redundant servers and selects by health | Standards-based, vendor-neutral | Depends on server redundancy support and client behavior |
| Edge / MQTT store-and-forward | Edge nodes publish to a broker, SCADA subscribes | Decoupled, buffers during outages | Needs broker redundancy and a defined topic namespace |

PLC communication capacity is limited, particularly on small controllers. Check the maximum number of simultaneous connections before choosing dual-poll.

#### What to Synchronize

| Data | Synchronization Method | Notes |
| --- | --- | --- |
| Configuration (tags, UDTs, displays, scripts, users, alarm definitions) | Replicated from active to standby, or deployed from a controlled engineering source | Treat divergence as a defect |
| Live tag values | Independent polling or replication | Depends on acquisition strategy |
| Alarm state (active, acknowledged, shelved, suppressed) | Replicated continuously | Prevents acknowledged alarms from reappearing as new after failover |
| Event and audit journal | Replicated or written to a shared replicated database | Needed for traceability |
| Historian data | Dual write, replication, or store-and-forward | See the historian section below |
| Client sessions | Usually not synchronized | Clients reconnect and reopen displays |
| Licenses and certificates | Installed separately on each node | Expiry on one node can cause a failed failover |

#### Health Scoring

A running process is not necessarily a healthy one. A node should publish a **health score** that reflects whether it can actually do its job, and the standby should promote based on that score and not on simple liveness. OPC UA formalizes this idea with a `ServiceLevel` value from 0 to 255.

**Example** (illustrative weights, adapt to the project):

| Condition | Score Deduction |
| --- | --- |
| Start value | 255 |
| No PLC driver connection | minus 150 |
| Historian or database not writable | minus 40 |
| Standby not synchronized | minus 20 |
| Tag update age exceeds threshold | minus 60 |
| Server in maintenance mode | forced to 0 |

---

### Failure Detection, Arbitration, and Failover

#### Heartbeat and Detection

- Nodes exchange heartbeats over a dedicated link and, ideally, over a second independent path (for example, a direct crossover cable plus the production network).
- A failure is declared after $N_{miss}$ consecutive missed heartbeats.
- Use **application-level** health checks in addition to network pings. An operating system can respond to ping while the SCADA service is hung.

#### Split-Brain Prevention

A split-brain condition occurs when both nodes believe they are active, which can cause duplicate writes, divergent alarm states, and data inconsistency. Common countermeasures:

- A second heartbeat path, so that one link failure is not read as a peer failure.
- A **witness** or quorum member (a third node, a network arbiter, or even a PLC heartbeat tag that both servers can read).
- **Fencing**, where an isolated active node demotes itself.
- Writing only from the node that currently holds the active role, enforced by the platform or by PLC-side validation.

#### Failover Decision Logic

```mermaid
flowchart TD
    A["Standby detects missed heartbeat"] --> B{"N consecutive misses?"}
    B -- No --> A0["Keep monitoring"]
    B -- Yes --> C{"Peer reachable on second path?"}
    C -- Yes --> D["Raise network fault alarm and do not promote"]
    C -- No --> E{"Witness reachable?"}
    E -- No --> F["Stay standby and raise quorum-lost alarm"]
    E -- Yes --> G{"Does witness still see peer?"}
    G -- Yes --> H["Stay standby and raise link-fault alarm"]
    G -- No --> I["Promote to active"]
    I --> J["Start polling and alarm evaluation"]
    J --> K["Publish role change to clients"]
    K --> L["Raise loss-of-redundancy alarm"]
```

#### Node Role State Model

```mermaid
stateDiagram-v2
    [*] --> Initializing
    Initializing --> Syncing: Active peer found
    Initializing --> Active: No peer found and quorum granted
    Syncing --> Standby: Synchronization complete
    Standby --> Syncing: Synchronization lost
    Standby --> Active: Peer failure confirmed by quorum
    Active --> Standby: Manual switchover
    Active --> Failed: Local fault
    Standby --> Failed: Local fault
    Failed --> Initializing: Repaired and restarted
    Active --> Maintenance: Operator request
    Standby --> Maintenance: Operator request
    Maintenance --> Initializing: Maintenance complete
```

#### Failover Sequence

```mermaid
sequenceDiagram
    participant A as Server A (Active)
    participant B as Server B (Standby)
    participant W as Witness
    participant P as PLC
    participant C as Clients
    A->>B: Heartbeat
    Note over A: Server A fails
    B->>B: Heartbeats missed, threshold reached
    B->>W: Query peer status
    W-->>B: Peer not reachable
    B->>B: Promote to active
    B->>P: Open or activate driver connections
    P-->>B: Tag values
    B-->>C: Role change published
    C->>B: Reconnect and resubscribe
    B-->>C: Current values and alarm state
    B->>B: Raise loss-of-redundancy alarm
```

#### Failover Time Budget

$$T_{failover} = T_{detect} + T_{decide} + T_{promote} + T_{resync} + T_{reconnect}$$

with $T_{detect} = T_{hb} \times N_{miss}$.

**Example**

| Phase | Value |
| --- | --- |
| Detection (1 s heartbeat, 3 misses) | 3.0 s |
| Decision (witness query) | 0.5 s |
| Promotion (start services) | 1.5 s |
| Resynchronization of data | 0 s (dual-poll) |
| Client reconnection | 2.0 s |
| **Total** | **7.0 s** |

Shorter detection windows reduce failover time but increase the risk of false failovers on a busy network. Choose the heartbeat interval and miss count from measured network jitter.

#### Conservative Promotion Logic

```python
def decide_role(self_role, hb_primary_ok, hb_secondary_ok, witness_ok, witness_sees_peer):
    """Return the action a node should take. Promote only with quorum evidence."""
    peer_alive = hb_primary_ok or hb_secondary_ok
    if self_role == "STANDBY":
        if peer_alive:
            return "STAY_STANDBY"
        if not witness_ok:
            return "STAY_STANDBY_ALARM"   # cannot prove the peer is down
        if witness_sees_peer:
            return "STAY_STANDBY_ALARM"   # peer alive, only our link failed
        return "PROMOTE"
    if self_role == "ACTIVE":
        if not peer_alive and not witness_ok:
            return "DEMOTE_SELF"          # isolated node steps down (fencing)
        return "STAY_ACTIVE"
    raise ValueError(self_role)

print(decide_role("STANDBY", False, False, True, False))
print(decide_role("STANDBY", False, False, True, True))
print(decide_role("STANDBY", False, False, False, False))
print(decide_role("ACTIVE", False, False, False, False))
```

**Output**



```
PROMOTE
STAY_STANDBY_ALARM
STAY_STANDBY_ALARM
DEMOTE_SELF
```

The policy for an isolated active node is a design decision. Stepping down prevents split-brain but removes supervision if the witness and peer link fail together. Document the chosen policy and its rationale.

---

### PLC and RTU Redundancy

#### Controller Redundancy Concepts

A redundant (hot-standby) controller pair runs the same program, with the primary executing outputs and the standby synchronized through a dedicated link. If the primary fails, the standby takes over, ideally with bumpless transfer of outputs. Examples of product families that offer this include Siemens S7-1500R/H and S7-400H, Rockwell ControlLogix redundancy, and Schneider Modicon M580 Hot Standby. Switchover behavior, synchronization limits, and supported programming features vary by family and firmware, so check the vendor documentation.

#### How SCADA Connects to a Redundant PLC Pair

| Approach | Description | Considerations |
| --- | --- | --- |
| Single virtual address | The pair presents one IP address (or a controller-managed connection) that follows the primary | Simplest for SCADA, brief communication interruption at switchover |
| Two separate connections | SCADA connects to each PLC and selects the primary using a status tag | Needs selection logic and careful quality handling |
| Dual-poll with arbitration | Both servers poll both PLCs and choose consistent data | Highest connection count |

**Example** (vendor-neutral selection expression when two connections are used):



```
// Expression tag: use the value from whichever PLC reports itself as primary
Level_PV_Active =
    IF( PLC_A_IsPrimary AND PLC_A_Conn_Good, PLC_A_Level_PV,
    IF( PLC_B_IsPrimary AND PLC_B_Conn_Good, PLC_B_Level_PV,
        <hold last good value and set quality to Bad> ))
```

#### Heartbeat Between PLC and SCADA

The PLC increments a counter every second. SCADA verifies that the counter keeps changing. Separately, SCADA writes its own heartbeat so the PLC can detect loss of supervision and move to a defined state.



```
FUNCTION_BLOCK FB_Heartbeat
VAR_INPUT
    Enable  : BOOL;
END_VAR
VAR_OUTPUT
    Counter : UINT;
END_VAR
VAR
    tmr : TON;
END_VAR

tmr(IN := Enable AND NOT tmr.Q, PT := T#1s);
IF tmr.Q THEN
    IF Counter = 65535 THEN
        Counter := 0;
    ELSE
        Counter := Counter + 1;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

SCADA-side stale detection (vendor-neutral Python):

```python
import time

class HeartbeatMonitor:
    def __init__(self, timeout_s):
        self.timeout_s = timeout_s
        self.last_value = None
        self.last_change = None

    def update(self, value, quality_good, now=None):
        now = time.monotonic() if now is None else now
        if self.last_change is None:
            self.last_change = now
        if quality_good and value != self.last_value:
            self.last_value = value
            self.last_change = now
        return (now - self.last_change) > self.timeout_s   # True means stale

mon = HeartbeatMonitor(timeout_s=5)
values = [10, 11, 12] + [12] * 7
for t, v in enumerate(values):
    if mon.update(v, True, now=float(t)):
        print(f"Heartbeat stale at t={t} s -> raise communication alarm")
        break
```

**Output**



```
Heartbeat stale at t=8 s -> raise communication alarm
```

#### Command Handling During Failover

Commands issued near a switchover can be lost or duplicated. Design for this:

- Use explicit commands (start, stop, open, close) and not toggle commands.
- Use a pulse pattern where SCADA sets a command bit and the PLC acts on it and then resets it. A command that sticks after a communication loss can cause an unexpected action later.
- Have operators confirm the result from a status feedback tag and not from the command tag.
- Validate setpoints and permissives in the PLC, and do not trust SCADA values blindly.
- Define PLC behavior on SCADA watchdog timeout (hold last setpoints, switch to local setpoints, or move to a safe state, as the process requires).

---

### Communication and Network Redundancy

#### Network Redundancy Technologies

| Technology | Standard / Origin | Principle | Recovery Behavior |
| --- | --- | --- | --- |
| RSTP | IEEE 802.1D / 802.1w | Spanning tree blocks redundant links and unblocks them on failure | Recovery time depends on topology and vendor, from sub-second to seconds [Inference] |
| MRP | IEC 62439-2 | Ring with a redundancy manager | Standard profile specifies a maximum recovery time of 200 ms, with faster profiles available |
| DLR | ODVA, EtherNet/IP | Device-level ring with a ring supervisor | Fast recovery in typical configurations, device dependent [Inference] |
| PRP | IEC 62439-3 | Two independent parallel LANs, frames sent on both, duplicates discarded | Zero recovery time |
| HSR | IEC 62439-3 | Ring where frames travel both directions | Zero recovery time |
| Link aggregation (LACP) | IEEE 802.1AX | Multiple physical links in one logical link | Fast failover of a member link |
| Gateway redundancy (VRRP, HSRP) | IETF / vendor | Shared virtual gateway address across routers | Seconds, configurable |

PRP and HSR require nodes and switches (or redundancy boxes) that support them. Not all SCADA servers and PLCs do.

#### Network Design Rules

- Do not let both paths share a single switch, power source, cable tray, or patch panel.
- Put each node's two network interfaces on different switches.
- Run the server synchronization and heartbeat link on a dedicated path (a direct cable or isolated VLAN) so that production traffic cannot starve it.
- Use managed switches with monitoring (SNMP or equivalent), and alarm on link loss. A failed redundant link otherwise goes unnoticed until the second failure.
- Test ring protocol recovery with the actual traffic load, because published recovery times assume specific conditions.

#### OPC UA Server Redundancy

OPC UA defines redundancy support that a server advertises through the `RedundancySupport` property. Typical values are None, Cold, Warm, Hot, Transparent, and HotAndMirrored. In **non-transparent** redundancy, the server exposes the list of redundant servers (`ServerUriArray`) and a `ServiceLevel` value, and the client decides which server to use. In **transparent** redundancy, failover is hidden behind one endpoint.

| ServiceLevel Range | Meaning |
| --- | --- |
| 0 | Maintenance |
| 1 | No data (server running but not usable) |
| 2 to 199 | Degraded |
| 200 to 255 | Healthy |

Client guidelines:

- Subscribe to `ServiceLevel` and switch servers when the current server degrades and another is healthy.
- Re-create subscriptions and monitored items after switching if the redundancy mode requires it.
- Use secure channel settings (message security mode, security policy, certificates) on all redundant endpoints, with the same trust configuration.

#### WAN, RTU, and Multi-Channel Telemetry

- Use diverse communication paths (for example fiber plus cellular, radio, or satellite) and avoid shared infrastructure.
- Protocols such as DNP3 allow an outstation to be configured with multiple masters, and IEC 60870-5-104 defines redundancy connection groups. Confirm behavior in the device and master documentation.
- Configure unsolicited reporting and event buffering in outstations so data survives short link outages.
- Keep RTU-local data logging so history can be backfilled after a long outage.

---

### Historian, Alarm, and Database Redundancy

#### Historian Strategies

| Strategy | Description | Trade-offs |
| --- | --- | --- |
| Store-and-forward at the collector | Collector buffers locally when the historian is unreachable and forwards later | Protects against short outages, limited by buffer size |
| Dual write | Collector writes to two historians | No gap after failure, doubles write load, needs duplicate handling |
| Replication | Primary historian replicates to a secondary | Standby available for queries, replication lag defines RPO |
| Backfill from source | Re-read data buffered in PLC, RTU, or edge gateway | Needs device-side buffering |

When data is merged after an outage, deduplicate on tag identity plus timestamp, and mark backfilled values so trends show their origin.

#### Database Replication

| Replication Mode | RPO | Trade-off |
| --- | --- | --- |
| Synchronous | Zero (commit confirmed on both nodes) | Adds write latency, a failed standby can block writes unless configured otherwise |
| Asynchronous | Equal to replication lag | Lower latency, recent transactions may be lost at failover |

Database clustering features (for example, availability groups or streaming replication in common relational databases) provide the mechanisms, but they need correct quorum and fencing setup just like SCADA servers.

#### Alarm Redundancy

- Replicate alarm state so acknowledgements, shelving, and suppression survive failover.
- Send external notifications (email, SMS, pager) only from the active node, or deduplicate them. Otherwise operators receive duplicate or conflicting messages after a switchover.
- Alarm the loss of redundancy itself, with a priority that matches how long the system can run unprotected.
- Keep an alarm and event journal in a database that survives a single server failure.

---

### Client Redundancy

| Client Type | Redundancy Technique |
| --- | --- |
| Thick client | Configure a server list so the client reconnects to the standby, install on several stations |
| Thin client / terminal sessions | Redundant session hosts behind a connection broker, profile data on resilient storage |
| Web (HTML5) client | Load balancer with health checks across redundant web servers, session handling configured for reconnect |
| Mobile client | Same as web, usually read-only |
| Engineering station | At least one spare, with project backups available |

Client design practices:

- Provide at least two operator stations on separate power and network paths for critical areas.
- Show a clear indication when the connected server is not the active one, and when data quality is bad or stale.
- Keep a local fallback for the most critical operations (for example, a local HMI panel at the PLC) for the case where all SCADA servers are lost.
- Avoid heavy client-side scripts that depend on the server connection, because they stall during failover.

---

### Power, Time, and Physical Diversity

#### Power and Environment

- Feed each redundant node from a separate UPS and power distribution unit, ideally from different upstream feeders.
- Use dual power supplies on servers, switches, and PLC racks, connected to A and B sources.
- Size UPS runtime to cover generator start or an orderly shutdown, and test it.
- Separate redundant nodes into different racks, cabinets, or rooms where the risk justifies it. This reduces common-cause failures from cooling, fire, water, or maintenance error.
- Route redundant cables along different paths.

#### Time Synchronization

Redundancy decisions, historian merges, and event ordering depend on consistent clocks.

- Use at least two NTP sources (or redundant PTP grandmasters where sub-millisecond accuracy is needed).
- Keep both SCADA nodes synchronized to the same sources, and monitor clock offset.
- Handle time zone and UTC consistently across all nodes.
- Timestamp fast event sequences at the PLC or RTU, because SCADA scan times cannot resolve them.

---

### Virtualization and Infrastructure

| Approach | Recovery Mechanism | Typical Behavior [Inference] |
| --- | --- | --- |
| Hypervisor HA restart | A failed host's virtual machines restart on another host | Recovery takes the time of a VM boot plus application start, often minutes |
| Hypervisor fault tolerance (lockstep) | A shadow VM runs in lockstep and takes over | Fast takeover, with platform limits on VM size and features |
| Application-level redundancy on VMs | SCADA's own active-standby pair runs on separate hosts | Fastest recovery, preserves application state |

Guidelines:

- Never place both redundant SCADA nodes on the same physical host. Use anti-affinity rules.
- Avoid a single shared storage array as a single point of failure for both nodes.
- Hypervisor HA protects against host failure but not against a hung application inside a healthy VM, so combine it with application health monitoring.
- Keep the infrastructure patch plan compatible with the SCADA vendor's supported configurations.

---

### Multi-Site and Disaster Recovery

For site-level failures, use a backup control center or disaster recovery site.

| Model | Description | Considerations |
| --- | --- | --- |
| Hot standby site | Backup control center continuously receives data and can take over quickly | Highest cost, requires data replication and operator readiness |
| Warm standby site | Systems running with periodic synchronization | Moderate takeover time |
| Cold site | Equipment or images ready, data restored on demand | Long recovery time |
| Hub-and-spoke with local autonomy | Site SCADA runs locally and forwards data to a central system | Sites continue operating if the central system fails |

Key design points:

- **Control authority:** define which center may issue commands, and make the handover explicit (for example, a control-authority token) so that two centers never command the same equipment at once.
- **Data replication:** choose replication mode against RPO, and plan bandwidth for the burst after a link outage.
- **Edge buffering:** gateways and RTUs store data during link loss and forward on recovery. In MQTT with Sparkplug B, edge nodes can use primary host state information and rebirth requests to resynchronize with a recovering SCADA host, and brokers should be clustered for availability.
- **Exercises:** rehearse site failover with operators, not only with engineers.

---

### Tag Design for Redundancy

Redundancy should be visible and measurable through tags.

| Tag | Purpose |
| --- | --- |
| `Redundancy/Role` | Active, Standby, Unknown, or Maintenance for each node |
| `Redundancy/PeerStatus` | Health of the other node |
| `Redundancy/SyncState` | Synchronized, Syncing, or Out-of-Sync |
| `Redundancy/HealthScore` | Numeric health used for promotion decisions |
| `Redundancy/FailoverCount` | Number of failovers since a reference time |
| `Redundancy/LastFailoverTime` | Timestamp of the most recent role change |
| `PLC/<Name>/HB` and `HB_Stale` | PLC heartbeat counter and its stale-detection result |
| `PLC/<Name>/IsPrimary` | Primary or standby state of each controller in a pair |
| `Driver/<Name>/Connected` | Connection status for each communication path |
| `Network/<Switch>/LinkState` | Link and ring status from managed switches |

Alarms to configure:

- Loss of redundancy (standby down, out of sync, or in maintenance).
- Failover occurred.
- Heartbeat stale (PLC or peer).
- Configuration drift detected.
- Certificate or license nearing expiry on either node.
- Ring broken or single link down.

**Quality handling.** During switchover, values may briefly carry bad or uncertain quality. Decide per tag whether to freeze the last good value, show a fault indication, or use a substitute, and make sure alarm logic does not treat bad-quality data as a valid reading.

---

### Platform Examples

Names and features vary by product and version. Confirm details, licensing requirements, and limits in the current vendor documentation.

| Platform | Typical Redundancy Concept |
| --- | --- |
| Ignition (Inductive Automation) | Master and backup gateways with configuration synchronized from the master, selectable backup activity levels, and store-and-forward for history |
| Siemens WinCC | Redundancy option pairing two servers with project synchronization and archive synchronization after recovery |
| Rockwell FactoryTalk View SE | Primary and secondary HMI servers, with options for redundant directory and data servers |
| AVEVA System Platform | Redundant application engine pairs over a dedicated redundancy channel, with historian store-and-forward |
| GE iFIX | Primary and backup SCADA nodes, with the backup taking over when the primary stops |

---

### Security Considerations

- **Redundancy is not backup.** Corruption, accidental deletion, and ransomware replicate to the standby. Keep offline or immutable backups of tag databases, project files, historian data, and certificates, and test restores.
- **Isolate the synchronization link.** Use a dedicated or segmented path and restrict it to the required ports and nodes.
- **Manage certificates on both nodes.** Install matching trust lists and renew certificates on all redundant endpoints before expiry. An expired certificate on the standby is a classic failed-failover cause.
- **Patch both nodes.** Use a documented rolling patch process, and keep versions within the vendor's supported mixed-version window.
- **Maintain least privilege.** Apply the same roles and permissions on both nodes, and audit configuration changes.
- **Segment networks.** Follow the IEC 62443 zones-and-conduits model, and keep witness and arbitration services inside the protected zone.
- **Protect remote access.** Use VPN or a hardened gateway with multi-factor authentication to reach both nodes.

Security controls reduce risk but do not guarantee protection, so combine them with monitoring and incident response procedures.

---

### Failure Mode Analysis

| Failure | Detection | Effect Without Redundancy | Mitigation |
| --- | --- | --- | --- |
| Server hardware failure | Heartbeat loss | Loss of supervision | Hot or warm standby server |
| OS or application hang with host alive | Application-level health check | Frozen displays, stale data | Functional health scoring and watchdog |
| Single network link or port failure | Link-state alarm | Partial or total loss of communication | Dual interfaces, ring or parallel network |
| Network switch failure | Switch monitoring, link loss | Loss of segment | Dual switches, separate power |
| Primary PLC failure | Controller redundancy status | Loss of control | Hot-standby controller pair |
| PLC communication module failure | Driver quality, heartbeat stale | SCADA blind to that PLC | Redundant communication modules or dual paths |
| Split-brain between servers | Dual-active detection, witness | Duplicate writes, alarm divergence | Second heartbeat path, quorum, fencing |
| Historian or database outage | Write failure alarm | Data gap | Store-and-forward, replication |
| Configuration drift between nodes | Periodic comparison | Failover to a node with different behavior | Controlled deployment and drift checks |
| Certificate or license expiry | Expiry monitoring | Failed connection or unlicensed standby | Expiry alarms, renewal procedure |
| Power feed or UPS failure | Power monitoring | Loss of one or both nodes | Dual feeds, separate UPS per node |
| Time source failure | Clock offset monitoring | Misordered events, bad historian merges | Multiple NTP or PTP sources |
| Client station failure | Session loss | Loss of one operator view | Multiple stations, server lists |
| WAN link loss | Link and channel status | Loss of remote site data | Diverse paths, RTU buffering |
| Site loss | Site monitoring | Total loss of supervision | Backup control center |

---

### Testing and Commissioning

| Test | Method | Pass Criteria |
| --- | --- | --- |
| Server failover (graceful) | Stop the active service | Standby promotes within the specified time, no alarm loss |
| Server failover (abrupt) | Remove power or network from the active node | Same as above, clients reconnect, data resumes |
| Network path failure | Disconnect one path, then the other | No loss of data or only the specified interruption |
| Ring recovery | Break the ring at several points | Recovery within the specified time under load |
| Split-brain test | Break only the heartbeat link | Standby does not promote when peer is alive |
| PLC switchover | Force primary controller failure | Outputs bumpless within process tolerance, SCADA reconnects |
| Alarm continuity | Acknowledge and shelve alarms, then fail over | States preserved, no duplicate notifications |
| Historian outage | Stop the historian, then restore | Data buffered and backfilled without gaps or duplicates |
| Double failure | Fail a second element during recovery | System behaves as documented |
| Failback / rejoin | Restore the failed node | Node rejoins as standby and resynchronizes |
| Load test | Run with realistic tag count, clients, and alarm storm | Failover time stays within the target under load |
| Power test | Remove each feed and UPS | No unintended loss of either node |

Document the measured failover times and repeat the tests after major changes (platform upgrade, firmware update, network change). Testing on a live process requires an agreed procedure and operator coordination.

#### Configuration Drift Check

A simple comparison of tag exports from both nodes can reveal divergence before it causes a failed failover:

```python
import csv
import hashlib

def load(path):
    with open(path, newline="") as f:
        return {row["TagPath"]: row for row in csv.DictReader(f)}

def row_hash(row):
    payload = "|".join(f"{k}={row[k]}" for k in sorted(row))
    return hashlib.sha256(payload.encode()).hexdigest()

a, b = load("server_a_tags.csv"), load("server_b_tags.csv")
only_a = sorted(a.keys() - b.keys())
only_b = sorted(b.keys() - a.keys())
changed = sorted(t for t in a.keys() & b.keys() if row_hash(a[t]) != row_hash(b[t]))

print(f"Only on A: {len(only_a)}  Only on B: {len(only_b)}  Different: {len(changed)}")
for t in changed[:10]:
    print("DIFF", t)
```

**Output** (illustrative)



```
Only on A: 0  Only on B: 1  Different: 2
DIFF Plant1/Tank01/Level_PV
DIFF Plant1/Pump01/Speed_SP
```

---

### Operations and Maintenance

#### Rolling Maintenance Procedure

1. Confirm the standby is healthy, synchronized, and has a high health score.
2. Notify operators and record the planned switchover.
3. Perform a manual switchover so the standby becomes active.
4. Verify client connections, data quality, alarm state, and historian logging on the new active node.
5. Patch or service the former active node, then restart it.
6. Wait until it rejoins as standby and reports synchronized.
7. Leave the roles as they are (non-preemptive), unless a policy requires switching back.
8. Repeat for the other node if needed, and record the results.

#### Operating Practices

- Treat "loss of redundancy" as a real alarm with an owner and a response time.
- Perform periodic planned failovers so that failover capability is proven and not assumed.
- Keep spare hardware, licenses, certificates, and a documented rebuild procedure.
- Place both nodes under change control, and review configuration drift reports regularly.
- Train operators on degraded-mode operation and on local fallback procedures.

---

### Common Pitfalls

- Duplicating servers while leaving a single switch, UPS, or PLC as a single point of failure.
- Running both redundant nodes on one hypervisor host or one storage array.
- Using only network ping for health, so a hung application is not detected.
- Having no witness or second heartbeat path, which allows split-brain.
- Never testing failover, which leaves coverage unknown.
- Allowing configuration to diverge because changes are made on one node only.
- Ignoring licensing, certificates, or driver activation on the standby.
- Setting heartbeat thresholds so aggressively that normal network jitter triggers failovers.
- Sending duplicate notifications from both nodes.
- Using toggle commands that can double-execute around a switchover.
- Assuming SCADA redundancy provides data backup, protection against ransomware, or safety integrity.
- Failing to alarm the loss of redundancy, so the system runs unprotected for weeks.

---

### Troubleshooting

| Symptom | Likely Cause | Suggested Action |
| --- | --- | --- |
| Both servers show Active | Heartbeat path failure with no arbitration | Restore the link, add a second path or witness, verify fencing |
| Standby never promotes | Quorum not available, heartbeat misconfigured | Check witness reachability, thresholds, and role priorities |
| Frequent unplanned failovers | Aggressive heartbeat settings, network jitter, overloaded node | Increase miss count, measure jitter, check CPU and network load |
| Failover works but clients stay disconnected | Clients lack the standby address | Configure the client server list or a virtual address |
| Alarms reappear as new after failover | Alarm state not synchronized | Check alarm replication settings and sync status |
| Duplicate email or SMS notifications | Both nodes sending notifications | Restrict notifications to the active node |
| Gaps in trends after outage | Store-and-forward disabled or buffer exhausted | Enable buffering, increase buffer size, check backfill |
| Standby has bad tag quality | Driver not active on standby or PLC connection limit reached | Check acquisition strategy and PLC connection capacity |
| Failover succeeds in test but fails in production | Configuration drift, expired certificate, license difference | Run drift check, verify certificates and licenses on both nodes |
| PLC pair switchover causes long SCADA outage | Driver reconnect settings, address change handling | Tune timeouts and reconnection, consider a virtual address |
| Ring recovery slower than specified | Load, unsupported devices in ring, misconfigured manager | Verify ring settings and test with realistic traffic |

---

### Design Checklist

- Availability, RTO, RPO, and in-scope failure scenarios are defined and approved.
- Safety functions and PLC control do not depend on SCADA availability.
- Every layer from sensor to operator screen has been assessed for single points of failure.
- Redundant nodes have separate power, network paths, and (where justified) physical locations.
- Servers are sized so each node can carry the full load.
- Acquisition strategy is chosen and PLC connection capacity is verified.
- Heartbeat uses a second path, and a witness or quorum mechanism prevents split-brain.
- Health scoring reflects functional state, not only liveness.
- Failback policy is defined (non-preemptive by default).
- Configuration, alarm state, and event journals are synchronized, and drift is monitored.
- Historian and database have store-and-forward or replication matching the RPO.
- Notifications are deduplicated across nodes.
- Commands are explicit, pulse-based, and validated in the PLC.
- Redundancy state, heartbeat, and link tags are defined and alarmed.
- Certificates, licenses, and patch versions are managed on both nodes.
- Backups are independent of redundancy and restore-tested.
- Failover has been tested abruptly, under load, and with double failures, and results are documented.
- Operators are trained on degraded operation and fallback procedures.

**Conclusion**

Redundant SCADA design combines duplicated components with reliable detection, arbitration, synchronization, and tested procedures. Availability comes from protecting every layer in the chain, from instruments and PLCs through networks, servers, and clients to power and sites. Failover coverage and common-cause failures usually limit real-world performance more than hardware failure rates. Strong designs use dedicated heartbeat paths and a witness to avoid split-brain, monitor standby health continuously, keep configuration identical across nodes, handle commands and alarms safely across switchover, and rehearse failure regularly. The PLC and safety systems keep the process safe independently of supervision.

**Related Topics**

- OPC UA redundancy models and ServiceLevel handling in clients
- PRP and HSR deployment for zero-recovery-time networks
- Redundant PLC architectures and bumpless transfer
- Historian replication and time-series database clustering
- Quorum, fencing, and consensus mechanisms for industrial clusters
- IEC 62443 zones and conduits for redundant SCADA networks
- Disaster recovery planning and control center failover exercises
- Alarm management and notification design for redundant systems
- Virtualization and hyperconverged infrastructure for SCADA
- Store-and-forward design for edge gateways and MQTT Sparkplug B
- Reliability engineering: FMEA, fault tree analysis, and beta-factor modeling
- Safety Instrumented Systems and their independence from SCADA