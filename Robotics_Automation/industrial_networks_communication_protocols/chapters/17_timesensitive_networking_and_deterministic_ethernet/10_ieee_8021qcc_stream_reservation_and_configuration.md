## IEEE 802.1Qcc Stream Reservation and Configuration


### Overview

**IEEE 802.1Qcc (Stream Reservation Protocol Enhancements and Performance Improvements)** is an amendment, now merged into IEEE 802.1Q (Clause 46 for the User/Network Configuration information model, with related material in Clauses 35 and 12), that defines how TSN streams are **requested, admitted, configured, and monitored**. Earlier TSN work such as IEEE 802.1Qav (Credit-Based Shaper) and the original Stream Reservation Protocol (SRP, IEEE 802.1Qat) assumed a fully distributed model built for audio/video bridging. Scheduled traffic (IEEE 802.1Qbv), frame replication (IEEE 802.1CB) and per-stream policing (IEEE 802.1Qci) need globally computed schedules, paths, and gate parameters, and that cannot be negotiated hop by hop in a practical way.

802.1Qcc therefore does three things:

1. It enhances **SRP** (the fully distributed model) with faster convergence, larger scale, and support for more stream types.
2. It defines a **centralized configuration model** built around two logical entities: the **Centralized User Configuration (CUC)** and the **Centralized Network Configuration (CNC)**.
3. It defines a **common information model** for talker and listener requirements (the **User/Network Configuration Information**, or UNI) and for the resulting configuration returned to end stations.

**Key Points**

- 802.1Qcc is a **configuration architecture and data model**. It does not define a wire protocol between CUC and CNC. Implementations commonly use NETCONF/YANG or RESTCONF, or an application-specific mapping such as OPC UA FX or PROFINET engineering tools.
- The CNC computes **paths, schedules (Qbv), redundancy (802.1CB) and policing (Qci)** parameters, then programs bridges.
- Feature support, protocol bindings, and supported topology sizes vary by vendor and product generation. Verify against product conformance statements.

### Configuration Models

The standard defines three models, differing in where user requirements and network decisions are made.

| Model | Description | Typical use |
| --- | --- | --- |
| **Fully distributed** | Talkers and listeners signal requirements with SRP (MSRP). Each bridge performs admission control locally, with no central entity | Audio/video bridging, small automotive or professional AV networks |
| **Centralized network / distributed user** | Talkers and listeners still signal with SRP-like exchange, but a CNC receives the requests and configures bridges centrally | Networks needing computed schedules while end stations remain simple |
| **Fully centralized** | End stations are configured by a CUC, and bridges are configured by a CNC. No user-side signaling occurs in the network | Industrial automation, where an engineering tool knows the whole system |

```mermaid
flowchart TB
    subgraph "Fully centralized model"
        ENG["Engineering tool / application"] --> CUC["CUC (Centralized User Configuration)"]
        CUC <-->|"Join / stream requests and results (UNI)"| CNC["CNC (Centralized Network Configuration)"]
        CNC -->|"NETCONF / YANG"| B1["Bridge 1"]
        CNC -->|"NETCONF / YANG"| B2["Bridge 2"]
        CNC -->|"NETCONF / YANG"| B3["Bridge 3"]
        CUC -->|"Vendor or application protocol"| T["Talker end station"]
        CUC -->|"Vendor or application protocol"| L["Listener end station"]
    end
    T --> B1
    B1 --> B2
    B2 --> B3
    B3 --> L
```

### Entities and Roles

| Entity | Role |
| --- | --- |
| **Talker** | Source of a stream. It has a transmit capability (interval, frame size, latency needs) |
| **Listener** | Sink of a stream. It has receive requirements (maximum acceptable latency) |
| **CUC** | Discovers end stations and their capabilities, collects application requirements, sends stream requests to the CNC, and configures end stations with the returned parameters |
| **CNC** | Knows the topology, computes paths and schedules, checks resource availability, configures bridges, and returns results to the CUC |
| **Bridge** | Time-aware network element that implements TSN features and accepts CNC configuration |

The CUC and CNC are logical functions. They may run on separate servers, in one controller, inside an engineering tool, or (for the CNC) even on a bridge, depending on the product.

### End-to-End Workflow

1. **Discovery of topology.** The CNC learns the physical topology and bridge capabilities, commonly by LLDP (IEEE 802.1AB) and by reading bridge YANG data (supported features, queue count, gate-list length, link speeds).
2. **Discovery of end stations.** The CUC learns end station capabilities, typically from device descriptions (for example IODD, GSDML, or AutomationML/EDS-style files) or by protocol queries.
3. **Requirement collection.** The application defines streams: who talks, who listens, cycle, frame size, and latency requirement.
4. **Stream request (Join).** The CUC sends the CNC a request for each stream, containing a Talker group and one or more Listener groups.
5. **Path and schedule computation.** The CNC selects paths, allocates bandwidth, and synthesizes gate schedules, redundancy trees and policing parameters.
6. **Bridge configuration.** The CNC programs the bridges (Qbv gate control lists, Qci filters/gates/meters, 802.1CB stream identification and recovery, VLAN membership, forwarding entries).
7. **Result return.** The CNC returns a status and the parameters end stations need (destination MAC, VLAN ID, priority, transmission offset within the cycle) to the CUC.
8. **End station configuration.** The CUC configures talkers and listeners.
9. **Operation and monitoring.** Bridges and stations run with the configuration, and the CNC/CUC monitor status. A change in topology or requirements can trigger reconfiguration.

### The User/Network Interface (UNI)

The UNI is the information model exchanged between the CUC and CNC. It is expressed in YANG (`ieee802-dot1q-tsn-config-uni`) with two logical parts: the request and the response.

#### Talker Group

| Element | Meaning |
| --- | --- |
| `StreamID` | 8-byte identifier (source MAC address plus a 16-bit unique ID) |
| `StreamRank` | Importance of the stream, used for priority when resources are scarce (a lower rank value means higher importance in the standard's convention) |
| `EndStationInterfaces` | Talker's interface (MAC address and interface name) |
| `DataFrameSpecification` | Frame identification fields the talker will use (destination MAC, VLAN, priority, IP fields) |
| `TrafficSpecification` | Traffic description: `Interval`, `MaxFramesPerInterval`, `MaxFrameSize`, `TransmissionSelection`, and optionally `TimeAware` parameters |
| `UserToNetworkRequirements` | `NumSeamlessTrees` (redundant paths wanted) and `MaxLatency` |
| `InterfaceCapabilities` | What the interface supports (VLAN tagging, CB-aware, cb-stream-iden-type-list) |

#### Listener Group

| Element | Meaning |
| --- | --- |
| `StreamID` | Identifies the stream being requested |
| `EndStationInterfaces` | Listener's interface |
| `UserToNetworkRequirements` | Number of seamless trees and maximum latency the listener tolerates |
| `InterfaceCapabilities` | Capabilities of the listener interface |

#### Status Group

The CNC returns a status for each stream:

| Element | Meaning |
| --- | --- |
| `TalkerStatus` / `ListenerStatus` | `None`, `Ready`, `PartialFailed`, or `Failed`, describing whether the stream is set up |
| `AccumulatedLatency` | Worst-case latency calculated by the CNC for the path |
| `InterfaceConfiguration` | Values for the end station to apply: MAC address, VLAN ID, priority, time-aware offset |
| `FailedInterfaces` | Which interface or bridge failed, if any |
| `FailureCode` | Reason (see table below) |

Selected failure codes:

| Code group | Meaning |
| --- | --- |
| 1 to 4 | Insufficient bandwidth, insufficient bridge resources, insufficient bandwidth for traffic class, stream ID in use |
| 5 to 8 | Stream destination address already in use, stream preempted by higher rank, latency changed, egress port not AVB capable |
| 9 to 13 | Use of Qbv cycle time not supported, or other resource, VLAN, or MAC table problems |
| 14 and above | Related to redundancy, path constraints, and end-station-specific errors |

Code numbers follow the standard's table. Confirm exact values against the edition your tools implement [Unverified].

### Traffic Specification and the Time-Aware Model

The **TrafficSpecification** defines the load:

$$B_{stream} = \frac{N_{frames} \times (L_{max} + L_{ovh}) \times 8}{T_{interval}}$$

where $N_{frames}$ is `MaxFramesPerInterval`, $L_{max}$ is `MaxFrameSize` in bytes, $L_{ovh}$ is per-frame overhead in bytes (preamble, SFD, interframe gap, and any tags such as VLAN or R-TAG), and $T_{interval}$ is `Interval`.

**Example**

A stream sends 2 frames per 500 µs interval, with a 100-byte maximum frame size (MaxFrameSize covering the Ethernet frame as defined by the standard) plus 20 bytes of preamble and interframe gap.

$$B_{stream} = \frac{2 \times 120 \times 8}{500 \times 10^{-6}} = 3.84\ \text{Mbit/s}$$

For a 1 Gbit/s link, this consumes 0.384% of link capacity.

For scheduled traffic, the **TimeAware** portion of the traffic specification has three parameters:

| Parameter | Meaning |
| --- | --- |
| `EarliestTransmitOffset` | Earliest time within the interval at which the talker may begin sending |
| `LatestTransmitOffset` | Latest time within the interval at which transmission can start |
| `Jitter` | Range of transmit-time variation of the talker's own timing |

Offsets are measured relative to the start of the cycle, which is anchored to synchronized time (IEEE 802.1AS). The CNC uses this window to place the stream in the gate schedule. In the **user-network** result, the CNC may **assign** a specific `TimeAwareOffset` that the talker must obey (configuring the talker's transmit time), so that the talker and bridge gates are aligned.

The talker's transmit window width is $W_{tx} = T_{latest} - T_{earliest}$. A wider window gives the CNC more scheduling freedom but forces larger gate windows or guard margins in bridges, so a narrow window supports tighter latency.

### Path, Schedule and Resource Computation

The CNC solves a joint problem. It must satisfy:

- **Path constraints:** reachability, disjointness for redundancy, VLAN membership, and topology limits.
- **Bandwidth constraints:** the sum of stream rates on every link stays within the reservable fraction of link capacity, per traffic class.
- **Queue and buffer constraints:** the number of queues and their sizes per port.
- **Schedule constraints:** no two scheduled frames overlap on a link, gate windows fit within the cycle, and the gate-control-list entry count fits hardware limits.
- **Latency constraints:** the accumulated latency is at most the `MaxLatency` requested by each listener.

The link utilization for a traffic class $c$ on link $\ell$ is:

$$U_{\ell,c} = \frac{\sum_{s \in S_{\ell,c}} B_s}{R_\ell} \le U_{max,c}$$

where $S_{\ell,c}$ is the set of streams on the link in class $c$, $R_\ell$ is the link rate, and $U_{max,c}$ is a design limit that leaves headroom for other traffic.

The accumulated latency for a path is the sum of per-hop terms:

$$D_{acc} = \sum_{h=1}^{n}\left(d_{tx,h} + d_{proc,h} + d_{wait,h} + d_{prop,h}\right) \le D_{max}$$

with $d_{wait,h}$ set by the schedule. The scheduling problem is NP-hard in general, so real CNCs use ILP or SMT solvers, constraint programming, or heuristics, and often restrict cycle times to divisors of a common hyperperiod.

**Key Points**

- A schedule that is valid on paper still depends on time synchronization error and on each device's timing granularity. The CNC should include margins for both.
- For dynamic (online) requests, the CNC may use incremental scheduling that avoids moving already-admitted streams. This is faster but can be less efficient than a full recomputation.

### What the CNC Configures

| Function | Standard | CNC output |
| --- | --- | --- |
| Forwarding and VLANs | IEEE 802.1Q | Static filtering entries (destination MAC and VLAN to egress ports), VLAN membership |
| Time-Aware Shaper | IEEE 802.1Qbv | Gate control lists, base time, cycle time, per port |
| Frame preemption | IEEE 802.1Qbu / 802.3br | Express or preemptable assignment for each traffic class |
| Credit-Based Shaper | IEEE 802.1Qav | Idle slope for each reserved class |
| Per-stream filtering and policing | IEEE 802.1Qci | Stream filters, stream gates, flow meters |
| Frame replication and elimination | IEEE 802.1CB | Stream identification, sequence generation, split, and recovery entries |
| Cyclic queuing and forwarding | IEEE 802.1Qch | Cycle times and queue mapping |
| Asynchronous traffic shaping | IEEE 802.1Qcr | Per-flow committed rate and burst |
| Time synchronization | IEEE 802.1AS | Domain and role selection where managed centrally |

Configuration reaches bridges through management interfaces, most commonly **NETCONF over SSH with YANG**, or RESTCONF. The relevant YANG modules include `ieee802-dot1q-bridge`, `ieee802-dot1q-sched` (Qbv), `ieee802-dot1q-psfp` (Qci), `ieee802-dot1cb-frer` (CB), and `ieee802-dot1q-stream-filters-gates` [Unverified: module names and revisions vary by device].

### SRP and the Distributed Model

The **Stream Reservation Protocol** is the distributed alternative and remains part of 802.1Q. It operates with the **Multiple Registration Protocol (MRP)** framework and has three parts:

- **MMRP/MVRP:** registration of multicast addresses and VLANs (the latter is used for stream VLAN membership).
- **MSRP (Multiple Stream Registration Protocol):** talkers advertise streams (`Talker Advertise`), listeners respond (`Listener Ready` / `Listener Ready Failed` / `Listener Asking Failed`), and each bridge along the path checks that it has resources.

SRP admission control at a bridge port checks the reservable bandwidth. For class A/B streams with the Credit-Based Shaper, it verifies that the sum of reserved rates stays under the configured cap:

$$\sum_{s} B_s \le \alpha_c \cdot R$$

where $\alpha_c$ is the fraction of link rate reservable for class $c$ (commonly up to 75% across classes, per the AVB defaults) [Unverified: varies by configuration].

The 802.1Qcc enhancements to SRP include support for more traffic classes and scale, faster convergence of registrations, and the ability to convey **time-aware** stream parameters so that MSRP can work together with a scheduler, a hybrid known as the **centralized network / distributed user** model. Pure SRP cannot compute global Qbv schedules by itself.

| Aspect | Fully distributed (SRP) | Fully centralized (CUC/CNC) |
| --- | --- | --- |
| Decision point | Each bridge, hop by hop | CNC, with a global view |
| Schedules (Qbv) | Not computed | Computed and distributed |
| Redundancy (CB) | Limited | Path and tree computation |
| Setup complexity | Low | Higher (needs controller and models) |
| Scalability of optimization | Simple admission checks | Depends on solver, potentially heavy |
| Single point of failure | None | Controller, unless it is replicated |
| Best fit | AV, automotive | Industrial and mixed-criticality networks |

### Configuration Example

A simplified stream request in the UNI model, in XML form, is illustrative only. Actual encodings depend on the tool chain.

**Example**

```xml
<tsn-uni xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-tsn-config-uni">
  <stream-list>
    <stream-id>00-11-22-33-44-55:00-01</stream-id>
    <request>
      <talker>
        <stream-rank>
          <rank>0</rank>
        </stream-rank>
        <end-station-interfaces>
          <mac-address>00-11-22-33-44-55</mac-address>
          <interface-name>eth0</interface-name>
        </end-station-interfaces>
        <data-frame-specification>
          <ieee802-mac-addresses>
            <destination-mac-address>01-00-5E-00-10-01</destination-mac-address>
          </ieee802-mac-addresses>
          <ieee802-vlan-tag>
            <priority-code-point>6</priority-code-point>
            <vlan-id>100</vlan-id>
          </ieee802-vlan-tag>
        </data-frame-specification>
        <traffic-specification>
          <interval>
            <numerator>1</numerator>
            <denominator>1000</denominator>
          </interval>
          <max-frames-per-interval>1</max-frames-per-interval>
          <max-frame-size>128</max-frame-size>
          <transmission-selection>0</transmission-selection>
          <time-aware>
            <earliest-transmit-offset>0</earliest-transmit-offset>
            <latest-transmit-offset>50000</latest-transmit-offset>
            <jitter>1000</jitter>
          </time-aware>
        </traffic-specification>
        <user-to-network-requirements>
          <num-seamless-trees>2</num-seamless-trees>
          <max-latency>200000</max-latency>
        </user-to-network-requirements>
      </talker>
      <listener-list>
        <index>0</index>
        <end-station-interfaces>
          <mac-address>66-77-88-99-AA-BB</mac-address>
          <interface-name>eth0</interface-name>
        </end-station-interfaces>
        <user-to-network-requirements>
          <num-seamless-trees>2</num-seamless-trees>
          <max-latency>200000</max-latency>
        </user-to-network-requirements>
      </listener-list>
    </request>
  </stream-list>
</tsn-uni>
```

The frame interval is 1 ms (numerator 1, denominator 1000 seconds). `NumSeamlessTrees` of 2 asks the CNC to provide two disjoint paths with 802.1CB, and `MaxLatency` is expressed in nanoseconds (200 µs). Element names and units follow the model but must be checked against the schema of the tool in use [Unverified].

**Output** (illustrative status returned by the CNC)

```xml
<status-info>
  <talker-status>ready</talker-status>
  <listener-status>ready</listener-status>
  <accumulated-latency>87400</accumulated-latency>
  <interface-configuration>
    <interface-list>
      <mac-address>00-11-22-33-44-55</mac-address>
      <interface-name>eth0</interface-name>
      <config-list>
        <index>0</index>
        <ieee802-vlan-tag>
          <priority-code-point>6</priority-code-point>
          <vlan-id>100</vlan-id>
        </ieee802-vlan-tag>
        <time-aware-offset>
          <time-aware-offset>120000</time-aware-offset>
        </time-aware-offset>
      </config-list>
    </interface-list>
  </interface-configuration>
</status-info>
```

Here the CNC accepted the stream, computed an 87.4 µs accumulated latency (within the 200 µs limit), and assigned a transmit offset of 120 µs within the cycle for the talker to apply.

### Worked Example: Two-Stream Reservation

A controller sends a 128-byte frame every 1 ms to a drive (Stream A). A camera sends 1000-byte frames at a lower priority, 10 per 10 ms (Stream B). Links are 1 Gbit/s.

**Example**

1. **Bandwidth of Stream A:** frame plus 20 bytes of overhead is 148 bytes.



   $$B_A = \frac{148 \times 8}{10^{-3}} = 1.184\ \text{Mbit/s}$$
2. **Bandwidth of Stream B:** frame plus overhead is 1020 bytes, with 10 frames per 10 ms.



   $$B_B = \frac{10 \times 1020 \times 8}{10 \times 10^{-3}} = 8.16\ \text{Mbit/s}$$
3. **Utilization:** together they use about 0.93% of a 1 Gbit/s link, well under any reasonable cap.
4. **Class mapping:** the CNC maps Stream A to the scheduled (TAS-protected) class with a gate window, and Stream B to a lower reserved class shaped by a rate-based shaper.
5. **Gate window for Stream A:** frame time is $\frac{148 \times 8}{10^9} = 1.18\ \mu s$. The window adds a margin for synchronization error and talker jitter, for example 5 µs, giving a gate window of about 6.2 µs per hop.
6. **Guard band:** the interfering frame is a 1500-byte best-effort or Stream B frame. Without preemption the guard band is about 12.3 µs. With preemption enabled, the CNC can shrink it, and it configures the express/preemptable mapping accordingly.
7. **Result:** the CNC returns transmit offsets and VLAN/priority values to both talkers, programs gate lists on the bridges, and reports `Ready` with an accumulated latency for each stream.

The margins and processing figures are illustrative and device-dependent [Inference].

### Dynamic Changes and Lifecycle

- **Adding a stream:** the CUC submits a new request, and the CNC either finds room in the existing schedule or recomputes. Incremental scheduling minimizes disruption to established streams.
- **Removing a stream:** the CNC releases resources and updates the bridge tables.
- **Schedule changes:** Qbv and Qci use admin/oper structures with a future `ConfigChange` time, so all bridges can switch at a coordinated instant.
- **Topology change:** a link or bridge failure is detected through LLDP or management events. The CNC can re-plan affected streams, with FRER covering the interim for protected streams.
- **Preemption by rank:** if resources are scarce, a stream with a better `StreamRank` can displace a lower-ranked one, and the displaced stream receives a failure code.

### Security and Operations

- **Management-plane security:** NETCONF over SSH with strong authentication (and RESTCONF over TLS) is the norm. The CNC holds the ability to reconfigure the entire network, so it is a high-value target that needs role-based access control, logging, and hardened hosts.
- **End station authentication:** the CUC should verify that requests come from authorized engineering tools and devices. IEEE 802.1X and IEEE 802.1AR (secure device identity) are common building blocks.
- **Configuration integrity:** version and sign schedule artifacts, and verify the operational state of each bridge after a change.
- **Controller redundancy:** the CNC and CUC are single points of failure for changes (not for running traffic). Running streams normally keep operating with the last configuration if the controller is unavailable, since data-plane forwarding does not depend on it. Replicate the controller and back up configurations.
- **Monitoring:** compare each bridge's operational values (`OperBaseTime`, `OperControlList`, stream counters, gPTP offset) with the CNC's intended state, and alarm on drift.

### Common Deployment Patterns

| Pattern | Description |
| --- | --- |
| **OPC UA FX with TSN** | OPC UA Field eXchange uses a CUC-like function inside its engineering and connection management, and a CNC for the network |
| **PROFINET over TSN** | The PROFINET engineering tool acts as the CUC, and a CNC (vendor-specific or per IEC/IEEE 60802) configures the network |
| **CC-Link IE TSN** | Uses TSN mechanisms with vendor tools handling the configuration |
| **Automotive Ethernet** | Often uses offline-computed static configurations flashed into switches, in place of an online CNC |
| **Converged IT/OT plant network** | A CNC configures TSN classes on top of a standard VLAN design, and unmanaged traffic stays best-effort |
| **5G–TSN integration** | The 5G system acts as a virtual TSN bridge, with the CNC configuring it through the 5G network exposure and TSN translator functions |

IEC/IEEE 60802 profiles these mechanisms for industrial automation, selecting the features, models, and conformance behavior, so multi-vendor networks interoperate [Unverified: exact scope depends on published edition].

### Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| Stream request returns `Failed` with a bandwidth code | Link or class capacity exceeded, or the reservable fraction is set too low |
| `PartialFailed` for some listeners | One listener's path lacks capacity or does not meet its latency limit |
| Latency requirement not met | Path too long, gate windows too wide, or schedule cannot be placed within the cycle |
| Stream accepted but frames dropped at the bridge | Talker not applying the assigned offset, VLAN, or priority, or PSFP gates misaligned with the talker |
| Schedules differ across bridges | `ConfigChange` applied at different times, or the base time was in the past |
| Redundant stream has only one path | Topology lacks disjoint paths, or a bridge does not support 802.1CB |
| CNC cannot read bridge capabilities | Device does not expose the required YANG modules, or NETCONF access is blocked |
| Reconfiguration disrupts running streams | Full recomputation used where incremental scheduling would avoid moving admitted streams |
| Time-aware streams jitter after a grandmaster change | Time error temporarily exceeds the schedule margin |

### Design Guidance

- Choose the configuration model deliberately: fully centralized for industrial systems with scheduled traffic, fully distributed for simple AV cases.
- Give the CNC an **accurate topology and capability inventory**. Wrong link speeds, queue counts, or gate-list limits produce schedules that the hardware cannot realize.
- Keep **cycle times harmonic** (divisors of one hyperperiod) to limit gate-control-list length and simplify computation.
- Reserve **headroom** on each class and link, and include synchronization error and talker jitter margins in every window.
- Prefer **incremental** scheduling for live networks, and full recomputation for planned maintenance windows.
- Use **redundancy trees** (`NumSeamlessTrees`) selectively, since each protected stream consumes bandwidth on every path.
- Verify results with **hardware timestamps and counters** after deployment, and compare them against the CNC's `AccumulatedLatency`.
- Secure and replicate the controller functions, and archive every deployed configuration.

**Conclusion**

IEEE 802.1Qcc turns TSN from a set of independent mechanisms into a manageable system. It defines the CUC and CNC roles, the UNI information model for stream requirements and results, and the enhancements to SRP for distributed cases. The CNC's central view allows it to compute paths, gate schedules, redundancy trees, and policing parameters together, and to return the exact parameters end stations need. The trade-offs are a dependence on accurate topology and capability data, computational effort for scheduling, and the need to secure and replicate the controller. In practice, industrial adoption depends on how the CUC-to-CNC exchange is bound to real engineering tools and profiles such as IEC/IEEE 60802 and OPC UA FX.

**Related Topics**

- IEEE 802.1Qbv Time-Aware Shaper and schedule synthesis algorithms
- IEEE 802.1CB Frame Replication and Elimination and redundancy tree computation
- IEEE 802.1Qci Per-Stream Filtering and Policing parameter derivation
- IEEE 802.1Qat SRP and MSRP protocol operation
- IEEE 802.1Qca path control and reservation
- NETCONF, RESTCONF and YANG models for TSN (802.1Qcp, 802.1Qcw, 802.1CBcv)
- IEC/IEEE 60802 TSN profile for industrial automation
- OPC UA FX and PROFINET engineering integration with a CNC
- 5G-TSN integration and virtual TSN bridge configuration
- Online and incremental schedule computation, and worst-case latency verification with network calculus