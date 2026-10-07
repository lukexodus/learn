## TSN Configuration Models


### Overview

TSN is a toolbox of independent mechanisms: time synchronization (IEEE 802.1AS), scheduled traffic (802.1Qbv), preemption (802.1Qbu/802.3br), per-stream filtering and policing (802.1Qci), frame replication and elimination (802.1CB), and shapers such as the Credit-Based Shaper (802.1Qav) and Asynchronous Traffic Shaping (802.1Qcr). Each mechanism has parameters that must be set consistently across every bridge and end station on a stream's path. A **configuration model** defines who collects stream requirements, who decides on paths, schedules, and resource allocation, and how those decisions reach the devices.

IEEE 802.1Qcc (now part of IEEE 802.1Q) defines three models:

1. **Fully distributed model**
2. **Centralized network / distributed user model**
3. **Fully centralized model**

The models differ along two axes: how *user* requirements (talker and listener needs) reach the network, and how *network* configuration (bridge parameters) is computed and applied.

**Key Points**

- The choice of model determines whether global optimization (such as Qbv schedule synthesis or disjoint path selection for 802.1CB) is possible.
- 802.1Qcc defines an information model and roles. It does not define a single wire protocol between the entities, so bindings vary by product and ecosystem.
- Support for each model varies by vendor and product generation. Verify against product conformance statements.

### Roles and Terminology

| Term | Meaning |
| --- | --- |
| **Talker** | End station that is the source of a stream |
| **Listener** | End station that is the sink of a stream |
| **Bridge** | TSN-capable switch that forwards streams and applies shaping and policing |
| **CUC (Centralized User Configuration)** | Logical entity that discovers end stations, collects application requirements, requests streams, and configures end stations |
| **CNC (Centralized Network Configuration)** | Logical entity that knows the topology, computes paths and schedules, and configures bridges |
| **UNI (User/Network Interface)** | The boundary where user requirements are expressed to the network and results are returned |
| **SRP (Stream Reservation Protocol)** | Distributed signaling protocol (MSRP, MVRP, MMRP on the MRP framework) for stream reservation |
| **Stream** | Unidirectional flow from a talker to one or more listeners |
| **Stream ID** | 8-byte identifier: source MAC address plus 16-bit unique ID |

The CUC and CNC are logical functions. They can be separate servers, one controller, part of an engineering tool, or embedded in a device, depending on the product.

### Model Comparison at a Glance

```mermaid
flowchart TB
    subgraph D["1. Fully distributed"]
        DT["Talker"] -->|"MSRP Talker Advertise"| DB1["Bridge"]
        DB1 --> DB2["Bridge"]
        DB2 -->|"Listener Ready"| DL["Listener"]
        DL -.->|"MSRP Listener Ready"| DB2
    end
    subgraph C["2. Centralized network / distributed user"]
        CT["Talker"] -->|"MSRP"| CB1["Bridge"]
        CB1 --> CB2["Bridge"]
        CB2 --> CL["Listener"]
        CB1 <-->|"Requests and results"| CNC1["CNC"]
        CB2 <-->|"Requests and results"| CNC1
    end
    subgraph F["3. Fully centralized"]
        CUC["CUC"] <-->|"UNI"| CNC2["CNC"]
        CNC2 -->|"NETCONF / YANG"| FB1["Bridge"]
        CNC2 -->|"NETCONF / YANG"| FB2["Bridge"]
        CUC -->|"Application protocol"| FT["Talker"]
        CUC -->|"Application protocol"| FL["Listener"]
    end
```

| Aspect | Fully distributed | Centralized network / distributed user | Fully centralized |
| --- | --- | --- | --- |
| **User requirements carried by** | SRP (MSRP declarations) between end stations and bridges | SRP from end stations, relayed to the CNC | CUC sends requests to the CNC over the UNI |
| **Network decisions made by** | Each bridge, hop by hop | CNC, with a global view | CNC, with a global view |
| **Bridge configuration by** | Local, from SRP admission results | CNC, via management protocol | CNC, via management protocol |
| **End station configuration by** | End stations configure themselves | End stations configure themselves from SRP results | CUC configures them |
| **Central entities** | None | CNC | CUC and CNC |
| **Qbv schedule synthesis** | Not practical | Yes | Yes |
| **Disjoint path selection for 802.1CB** | Limited | Yes | Yes |
| **Setup complexity** | Low | Medium | High |
| **Typical fit** | AV bridging, small automotive networks | Networks needing schedules with simple end stations | Industrial automation, engineering-tool-driven systems |

### Model 1: Fully Distributed

#### Architecture

No central controller exists. Talkers and listeners use **SRP** to reserve resources along the path. SRP runs over the **Multiple Registration Protocol (MRP)** framework and includes:

- **MVRP:** registers VLAN membership.
- **MMRP:** registers multicast addresses.
- **MSRP:** registers streams, with attributes `Talker Advertise`, `Talker Failed`, `Listener Ready`, `Listener Ready Failed`, and `Listener Asking Failed`.

#### Operation

1. The talker sends a `Talker Advertise` declaration containing the Stream ID, destination address, VLAN ID, `MaxFrameSize`, `MaxIntervalFrames`, priority, rank, and an accumulated latency field.
2. Each bridge on the path checks whether it can support the stream: enough reservable bandwidth on the egress port, enough queue and forwarding-table resources. If yes, it propagates the declaration with an updated accumulated latency. If not, it converts it to `Talker Failed` and records the failure code and the failing bridge.
3. A listener that wants the stream sends `Listener Ready` back toward the talker. Bridges along the reverse path reserve the bandwidth and configure their forwarding entries.
4. The talker starts transmitting after receiving at least one `Listener Ready`.
5. A listener that leaves or a link that fails withdraws the declaration, and bridges release the reservation.

#### Admission Control

Admission control at each bridge port checks reservable bandwidth per class. For Credit-Based Shaper classes:

$$\sum_{s \in S_c} B_s \le \alpha_c \cdot R$$

where $S_c$ is the set of admitted streams in class $c$, $B_s$ is the bandwidth of stream $s$, $R$ is the port rate, and $\alpha_c$ is the reservable fraction. The stream bandwidth is derived from the advertised parameters:

$$B_s = \frac{N_{frames} \times (L_{max} + L_{ovh}) \times 8}{T_{class\ measurement\ interval}}$$

The **class measurement interval** is 125 µs for AVB class A and 250 µs for class B under the defaults of IEEE 802.1Q. Defaults for the fraction of link capacity that can be reserved (commonly a total of 75% across classes) can be changed [Unverified: varies by configuration].

**Example**

A class A stream advertises `MaxFrameSize` = 224 bytes and `MaxIntervalFrames` = 1. With 20 bytes of preamble and interframe gap and 4 bytes of VLAN tag accounted for in the standard's calculation, take about 248 bytes on the wire per interval:

$$B_s = \frac{248 \times 8}{125 \times 10^{-6}} = 15.87\ \text{Mbit/s}$$

Six such streams on a 100 Mbit/s port use about 95 Mbit/s, which exceeds a 75% cap (75 Mbit/s), so the fifth stream would be the last admitted: 5 × 15.87 = 79.4 Mbit/s already exceeds 75, so only four streams fit (63.5 Mbit/s).

#### Latency Accumulation

The `AccumulatedLatency` field lets the listener know the worst-case latency. Each bridge adds its own port-specific worst-case term:

$$D_{acc} = \sum_{h=1}^{n} D_{port,h}$$

The listener compares $D_{acc}$ with its tolerance. If the latency is too high, it can respond with `Listener Asking Failed`.

#### Strengths and Limits

**Strengths**

- No central point of failure, and no controller to deploy, secure, or replicate.
- Plug-and-play behavior: streams can come and go dynamically.
- Well suited to audio/video bridging and to simple, small networks.

**Limits**

- Each bridge decides locally, so **global schedules (Qbv) cannot be computed**. Gate control lists require knowledge of every stream on every link.
- Reservations are capacity-based (Credit-Based Shaper class bandwidth), which gives bounded but not minimal latency.
- Limited support for disjoint path selection, since MSRP follows the active topology (spanning tree) instead of computing paths.
- Scaling and convergence time of MRP-based registration can be limiting in large networks. The 802.1Qcc enhancements reduce the state and increase the scale [Unverified: measured limits depend on the implementation].

### Model 2: Centralized Network / Distributed User

#### Architecture

End stations still signal their requirements with SRP (MSRP), so they need no CUC and can remain simple. A **CNC** replaces hop-by-hop admission control in the bridges. Bridges forward the SRP declarations (or a representation of them) to the CNC, which decides and configures the network.

#### Operation

1. The CNC discovers the topology (LLDP, IEEE 802.1AB) and reads bridge capabilities through YANG.
2. Talkers and listeners send MSRP declarations, which the bridges relay to the CNC. The information corresponds to the UNI talker and listener groups, mapped from MSRP attributes.
3. The CNC calculates paths, schedules, and shaper parameters, checks resource availability, and programs the bridges.
4. The CNC's decision is reflected back to the end stations via MSRP: a failure is signaled as `Talker Failed`, and success leaves the declaration to propagate as `Talker Advertise` with updated latency and stream parameters.
5. End stations continue to operate on the results of MSRP, so their configuration remains conventional.

#### Limits on What End Stations Can Do

Because MSRP carries no time-aware parameters in its classic form, scheduled talkers cannot be told a specific transmit offset. The 802.1Qcc enhancements to SRP add time-aware traffic specification fields, so that a CNC can compute schedules for streams whose talkers can tolerate a transmit window. Talkers that need exact transmit offsets are better served by the fully centralized model.

#### Strengths and Limits

**Strengths**

- Global optimization of paths and schedules while end stations stay plug-and-play.
- Reuses the existing MSRP behavior of AVB-capable end stations.
- Suitable when the end stations are legacy or cannot be configured by a controller.

**Limits**

- Bridges must relay stream requests to the CNC, so bridge implementations are more complex.
- The end station cannot receive detailed configuration such as a precise transmit offset, unless it supports the enhanced time-aware SRP attributes.
- The CNC is a dependency for new stream admission (but not for running traffic).

### Model 3: Fully Centralized

#### Architecture

Two centralized entities cooperate:

- **CUC:** knows the end stations and the application. It reads device descriptions, gathers the communication relations (who sends what to whom, how often, and with what latency need), sends requests to the CNC, and configures the end stations with the results.
- **CNC:** knows the network. It processes the requests, computes and applies the network configuration, and returns the parameters that end stations need.

No signaling takes place between end stations and bridges. The end stations and bridges are configured out of band.

#### UNI Content

The CUC and CNC exchange the UNI information model, defined in YANG (`ieee802-dot1q-tsn-config-uni`).

| Group | Contents |
| --- | --- |
| **Talker** | `StreamID`, `StreamRank`, `EndStationInterfaces`, `DataFrameSpecification`, `TrafficSpecification` (`Interval`, `MaxFramesPerInterval`, `MaxFrameSize`, `TransmissionSelection`, `TimeAware` with `EarliestTransmitOffset`, `LatestTransmitOffset`, `Jitter`), `UserToNetworkRequirements` (`NumSeamlessTrees`, `MaxLatency`), `InterfaceCapabilities` |
| **Listener** | `StreamID`, `EndStationInterfaces`, `UserToNetworkRequirements`, `InterfaceCapabilities` |
| **Status** | `TalkerStatus`, `ListenerStatus`, `AccumulatedLatency`, `InterfaceConfiguration` (MAC address, VLAN ID, priority, time-aware offset), `FailedInterfaces`, `FailureCode` |

The stream bandwidth follows from the traffic specification:

$$B_{stream} = \frac{N_{frames} \times (L_{max} + L_{ovh}) \times 8}{T_{interval}}$$

#### Sub-Variants: Join Semantics

The standard describes how requests are submitted in a fully centralized system:

- **Join by the CUC for both talker and listener**, typical for industrial engineering tools that know all relationships up front.
- **Sequential talker then listener request:** the talker group is submitted first, and listeners join later, which allows a stream to be added to an existing multicast distribution.

#### Operation

```mermaid
sequenceDiagram
    participant ENG as Engineering tool
    participant CUC
    participant CNC
    participant BR as Bridges
    participant ES as End stations
    CNC->>BR: Discover topology and capabilities (LLDP, NETCONF/YANG)
    ENG->>CUC: Define communication relations
    CUC->>ES: Read capabilities (device description or protocol)
    CUC->>CNC: Join request (talker and listener groups)
    CNC->>CNC: Compute paths, schedules, redundancy, policing
    CNC->>BR: Configure (Qbv, Qci, CB, VLAN, forwarding)
    CNC->>CUC: Status and interface configuration
    CUC->>ES: Configure end stations (VLAN, priority, offset, MAC)
    BR-->>CNC: Operational state and counters
```

1. **Topology and capability discovery** by the CNC.
2. **End station discovery** by the CUC.
3. **Requirement definition** in the engineering tool.
4. **Join request** from CUC to CNC.
5. **Computation** of paths, gate schedules, redundancy trees, and policing parameters.
6. **Bridge configuration** by the CNC.
7. **Status return** with per-end-station parameters.
8. **End station configuration** by the CUC.
9. **Monitoring** and reconfiguration on change.

#### Strengths and Limits

**Strengths**

- Full global optimization: joint path, schedule, and redundancy computation, with exact transmit offsets assigned to talkers.
- Precise end-to-end knowledge supports the tightest latency bounds and the best utilization of scheduled windows.
- Fits industrial engineering workflows, where the system is planned in advance.
- Configuration of Qbv, Qci, and 802.1CB can be produced as one consistent set.

**Limits**

- Requires a CUC and a CNC, and a binding between them, so deployment effort is higher.
- End stations must be configurable by the CUC, and each device family needs a supported configuration path.
- The controllers must be secured and replicated. Running traffic normally continues if a controller fails, but changes cannot be made.
- Scheduling is NP-hard in general. Large networks may need heuristics or incremental scheduling.

### Mapping Configuration Content to Models

| Configuration item | Distributed | Centralized network / distributed user | Fully centralized |
| --- | --- | --- | --- |
| Static forwarding and VLAN membership | MSRP/MVRP/MMRP | CNC (static filtering entries) | CNC |
| Credit-Based Shaper idle slope | Set from reservations at each bridge | CNC | CNC |
| Qbv gate control lists | Not available | CNC | CNC |
| Qbu preemption (express/preemptable) | Local or manual | CNC | CNC |
| Qci stream filters, gates, meters | Manual | CNC | CNC |
| 802.1CB split and recovery | Manual or limited | CNC | CNC |
| Talker transmit offset | Not conveyed | Only with enhanced SRP fields | CUC via `InterfaceConfiguration` |
| End station VLAN, priority, MAC | Talker chooses and advertises | Talker chooses and advertises | CUC assigns |
| Latency guarantee | Accumulated worst case | CNC-computed | CNC-computed, tightest |

### Management Protocols and Data Models

Bridges are typically configured through a network management protocol with standardized YANG models:

| Protocol | Notes |
| --- | --- |
| **NETCONF** (over SSH) | The most common CNC-to-bridge protocol. Supports transactions, candidate datastores, and rollback |
| **RESTCONF** (over HTTPS) | REST mapping of YANG, useful for tool integration |
| **SNMP with MIBs** | Used in some installations, mainly for monitoring |
| **gNMI** | Used in some ecosystems for telemetry and configuration [Unverified: TSN support varies] |

Relevant YANG modules include `ieee802-dot1q-bridge`, `ieee802-dot1q-sched` (Qbv), `ieee802-dot1q-preemption` (Qbu), `ieee802-dot1q-psfp` (Qci), `ieee802-dot1cb-frer` (802.1CB), and `ieee802-dot1cb-stream-identification`. Module names and revisions vary by device [Unverified].

**Example**

A CNC writing a gate schedule to a bridge through NETCONF sends an `edit-config` operation to the candidate datastore, commits, and reads the operational state to confirm:

```xml
<rpc message-id="101" xmlns="urn:ietf:params:xml:ns:netconf:base:1.0">
  <edit-config>
    <target><candidate/></target>
    <config>
      <interfaces xmlns="urn:ietf:params:xml:ns:yang:ietf-interfaces">
        <interface>
          <name>swp1</name>
          <bridge-port xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-bridge">
            <gate-parameter-table xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-sched">
              <gate-enabled>true</gate-enabled>
              <admin-cycle-time>
                <numerator>1</numerator>
                <denominator>1000</denominator>
              </admin-cycle-time>
              <admin-base-time>
                <seconds>1700000000</seconds>
                <nanoseconds>0</nanoseconds>
              </admin-base-time>
              <config-change>true</config-change>
            </gate-parameter-table>
          </bridge-port>
        </interface>
      </interfaces>
    </config>
  </edit-config>
</rpc>
```

The base time is set in the future so that all bridges switch at the same coordinated instant.

### Selecting a Model

| Requirement | Suggested model |
| --- | --- |
| Plug-and-play AV streaming, small network, no controller | Fully distributed |
| Reserved-bandwidth streams with bounded latency, no scheduled traffic | Fully distributed |
| Scheduled (Qbv) traffic with simple, MSRP-capable end stations | Centralized network / distributed user |
| Legacy AVB end stations in a network that also needs global optimization | Centralized network / distributed user |
| Hard real-time cyclic control with exact talker offsets | Fully centralized |
| Redundancy (802.1CB) with computed disjoint paths | Centralized network or fully centralized |
| Engineering-tool-driven plant with known communication relations | Fully centralized |
| Large converged network with mixed criticality | Fully centralized, with the CNC restricted to TSN classes |

Hybrid arrangements are common in practice. For example, a plant may configure scheduled control streams through a CUC/CNC while audio or video devices on the same network keep using SRP for their reservations, provided the CNC accounts for the SRP-reserved bandwidth in its calculations.

### Failure Behavior and Resilience

| Failure | Distributed | Centralized network / distributed user | Fully centralized |
| --- | --- | --- | --- |
| Controller failure | Not applicable | Running streams continue. New admissions blocked | Running streams continue. New requests and changes blocked |
| Bridge failure | Registrations withdraw. Reservations re-form on the new topology | CNC can re-plan affected streams | CNC can re-plan, and 802.1CB covers protected streams meanwhile |
| Talker or listener leaves | Declaration withdraws, and resources release | Same, with CNC update | CUC withdraws the request, and CNC releases resources |
| Time synchronization loss | Affects only time-aware features | Schedules may misalign | Schedules may misalign. Define a safe fallback [Inference] |

Data-plane forwarding does not depend on the controller once configuration is in place, but this depends on the implementation and should be verified.

### Security Considerations

- **Distributed model:** MRP/MSRP registrations are unauthenticated by default, so a rogue device can register streams and consume reservable bandwidth. Port security, IEEE 802.1X, and per-stream policing (802.1Qci) limit the impact.
- **Centralized models:** the CNC and CUC can reconfigure the whole network, so they need strong authentication (SSH keys or TLS certificates), role-based access control, audit logging, and hardened hosts.
- **Device identity:** IEEE 802.1AR secure device identity and 802.1X port authentication support authorization of end stations.
- **Configuration integrity:** version and sign configuration artifacts, and compare each bridge's operational state with the intended state.

### Worked Comparison Example

A machine cell has one PLC (talker), two drives (listeners), and a camera. Links are 1 Gbit/s across four bridges.

**Example**

- **Control stream:** 128-byte frames, 250 µs cycle, hard latency limit of 100 µs, exact transmit alignment required.
- **Camera stream:** 1000-byte frames, moderate rate, loose latency.

Applying each model:

1. **Fully distributed:** MSRP reserves Credit-Based Shaper class bandwidth for both streams. The control stream gets a bounded latency, but interference from the camera stream (frames up to 1000 bytes) and no gate schedule means the worst-case bound may exceed 100 µs, depending on hop count. The PLC cannot be told an exact transmit offset.
2. **Centralized network / distributed user:** the CNC receives the MSRP requests and can build a Qbv schedule with a protected window for the control stream. The PLC keeps its own transmit timing, so the gate window must be wide enough to cover the PLC's timing variation, which lengthens the window.
3. **Fully centralized:** the CUC tells the PLC the exact transmit offset, and the CNC builds narrow gate windows that align with it across all hops, plus 802.1CB redundancy if requested. This gives the tightest windows and the most bandwidth left for the camera.

This shows why hard real-time control streams usually call for the fully centralized model, while loosely constrained streams can use the simpler ones. Actual numbers depend on the devices and the schedule.

### Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| Talker never receives `Listener Ready` (distributed) | Listener did not register, VLAN mismatch (MVRP), or a bridge on the path lacks bandwidth |
| `Talker Failed` at some bridge (distributed) | Insufficient reservable bandwidth, or the failing bridge's port lacks SRP support |
| Streams admitted but latency too high (distributed) | Class-based bounds are looser than the application needs, so a schedule is required |
| CNC cannot admit a relayed MSRP request | CNC does not know the bridge capabilities, or the request lacks time-aware fields |
| CNC returns `Failed` for a stream (centralized) | Capacity or latency cannot be met, or the topology lacks the requested disjoint paths |
| Talker sends outside its assigned window | CUC did not apply the assigned offset, or the talker clock is not synchronized |
| Bridge configuration differs from CNC intent | Partial commit, different `ConfigChange` times, or a device that does not implement a required YANG node |
| Mixed SRP and CNC streams collide | CNC did not account for bandwidth already reserved by SRP |

### Design Guidance

- Decide the model from the strictest stream in the network. One hard real-time stream is enough to justify a centralized design.
- Keep an accurate **inventory** of bridge capabilities (queue count, gate-list length, timing granularity, supported YANG modules) since centralized computation depends on it.
- Use **harmonic cycle times** so that gate lists stay short.
- In hybrid networks, define clearly which traffic classes belong to SRP and which to the CNC, and give the CNC visibility of the SRP reservations.
- Prefer **incremental scheduling** in live networks, and full recomputation in planned maintenance windows.
- Plan **controller redundancy, backup, and access control** from the start.
- Verify results with hardware timestamps, per-stream counters, and gPTP offset monitoring, and compare them with the controller's computed latency.

**Conclusion**

TSN configuration models trade simplicity against control. The fully distributed model uses SRP for plug-and-play reservation but cannot compute global schedules. The centralized network / distributed user model adds a CNC to obtain global optimization while leaving end stations conventional. The fully centralized model adds a CUC and uses the UNI to give both bridges and end stations exact, consistent configuration, which is the basis for hard real-time industrial control. The right choice follows from stream criticality, end station capability, network scale, and the operational effort the owner can support, and many real systems combine models within one network.

**Related Topics**

- IEEE 802.1Qcc Stream Reservation and Configuration (UNI model and CNC computation)
- IEEE 802.1Qat SRP, MSRP, and the MRP framework
- IEEE 802.1Qbv Time-Aware Shaper and schedule synthesis
- IEEE 802.1CB Frame Replication and Elimination and redundancy trees
- IEEE 802.1Qci Per-Stream Filtering and Policing
- NETCONF, RESTCONF, and YANG models for TSN (802.1Qcp, 802.1Qcw)
- IEC/IEEE 60802 TSN profile for industrial automation
- OPC UA FX and PROFINET engineering integration with a CNC
- Online and incremental schedule computation
- Network calculus for worst-case latency verification