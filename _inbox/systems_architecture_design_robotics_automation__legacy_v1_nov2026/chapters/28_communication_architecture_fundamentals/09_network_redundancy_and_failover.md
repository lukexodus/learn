## Network Redundancy and Failover


### Overview

**Network redundancy** is the deliberate provision of more communication resources (links, switches, paths, power feeds, controllers, time sources, or software services) than the minimum needed for normal operation, so that the failure of any single element does not interrupt the service. **Failover** is the process by which traffic or responsibility moves from a failed (or degraded) element to a healthy alternative. The two are inseparable: redundancy without a fast, correct, and tested failover mechanism provides only an illusion of protection.

In robotics and automation the stakes are physical. A communication outage can stop a production line, leave a mobile robot without commands, desynchronize a multi-axis motion, or force a safety function into its safe state. Typical requirements therefore differ sharply from office IT:

- **Recovery time** measured in milliseconds rather than seconds, because control loops and watchdogs run on cycles of 1–10 ms.
- **Deterministic behavior** during and after the fault, not merely "eventual" reconvergence.
- **Single-fault tolerance** as a design baseline, with explicit treatment of common-cause failures.
- **Visibility**: a lost redundant path must raise an alarm, because the next fault would then cause an outage.

**Key Points**

- Redundancy addresses **availability** (the system keeps working); it does not by itself provide **functional safety** (the system behaves safely when it fails). The two goals can pull in opposite directions in voting architectures.
- Recovery time is the sum of **detection, decision, switchover, reconvergence, and application resume** delays. Detection usually dominates unless the mechanism is designed for zero-time recovery.
- **Parallel redundancy** (sending every frame over two independent paths and discarding duplicates) achieves effectively zero recovery time. **Reconfiguring redundancy** (ring or spanning-tree protocols) must detect, then re-route, and therefore loses frames during recovery.
- Independence is the central design property. Two paths that share a switch, a power feed, a cable tray, or a firmware defect are one path for the purpose of reliability analysis.
- Failure detection involves a trade-off between **speed and false positives**; aggressive timers produce spurious failovers that can be worse than the faults they avoid.
- Behavior, timers, and recovery times vary by vendor, firmware version, and configuration. Treat figures in this document as typical orders of magnitude and validate them on the actual hardware.

### Terminology

| Term | Meaning |
| --- | --- |
| **Availability** | Fraction of time a service is operational |
| **Reliability** | Probability of operating without failure over a stated interval |
| **Fault / error / failure** | A defect, its manifestation in state, and the externally visible deviation from service |
| **Single point of failure (SPOF)** | An element whose failure alone interrupts the service |
| **Fault tolerance** | Continued correct service despite faults |
| **Fail-safe** | On failure, the system enters a state that avoids harm (often stopping) |
| **Fail-operational** | On failure, the system continues to provide (possibly degraded) service |
| **Hot / warm / cold standby** | Standby that is running and synchronized / running but needing catch-up / powered down or unconfigured |
| **Active/active** | Both resources carry traffic or share work simultaneously |
| **Active/standby** | One resource carries traffic; the other waits |
| **Failback** | Returning from the backup to the repaired primary |
| **Split brain** | Two parts of a redundant system each believe they are the sole active authority |
| **Coverage** | Probability that a failure is detected and handled correctly by the redundancy mechanism |
| **MTBF / MTTR** | Mean time between failures / mean time to repair |
| **Common-cause failure (CCF)** | A single event or defect that disables multiple redundant elements |
| **Gray (partial) failure** | A degraded state (loss, latency, corruption) that evades simple liveness checks |

### Dependability Mathematics

#### Availability and Downtime

For a repairable element:

$$A = \frac{MTBF}{MTBF + MTTR}$$

| Availability | Downtime per year |
| --- | --- |
| 99% | 87.6 hours |
| 99.9% | 8.76 hours |
| 99.99% | 52.6 minutes |
| 99.999% | 5.26 minutes |
| 99.9999% | 31.5 seconds |

#### Series and Parallel Composition

Elements that must all work (a chain of components in the path) combine as a product; independent redundant elements, any of which suffices, combine through their unavailabilities:

$$A_{series} = \prod_i A_i \qquad A_{parallel} = 1 - \prod_i (1 - A_i)$$

Example: two independent paths each with $A = 0.999$ give $A_{parallel} = 1 - 0.001^2 = 0.999999$, an improvement from three nines to six nines on paper.

#### Common-Cause Failures Dominate

Real redundant pairs are not fully independent. In a simple beta-factor model, a fraction $\beta$ of each element's failures is common to both. With single-element unavailability $U = 0.001$ and $\beta = 0.05$:

$$U_{pair} \approx \beta U + \left((1-\beta)U\right)^2 = 5.0\times10^{-5} + 9.0\times10^{-7} \approx 5.1\times10^{-5}$$

Availability is about 99.995%, not 99.9999%. The common-cause term dominates, which is why diversity (separate cabinets, separate power feeds, separate cable routes, ideally different firmware versions) matters more than adding a third identical path.

#### Repairable Redundant Pair and Silent Failures

For two redundant units, each with failure rate $\lambda$, repaired at rate $\mu = 1/MTTR$, with $\lambda \ll \mu$ and perfect failover, the system failure rate and mean time to system failure are approximately:

$$\lambda_{sys} \approx \frac{2\lambda^2}{\mu} \qquad MTTF_{sys} \approx \frac{\mu}{2\lambda^2}$$

Take $\lambda = 10^{-4}\ \text{h}^{-1}$ (MTBF of 10,000 h):

| Scenario | MTTR | $MTTF_{sys}$ |
| --- | --- | --- |
| Failures noticed and repaired promptly | 24 h | $\frac{1/24}{2\times10^{-8}} \approx 2.1\times10^{6}$ h (about 238 years) |
| First failure goes **undetected** until the annual inspection | 8,760 h | $\frac{1/8760}{2\times10^{-8}} \approx 5.7\times10^{3}$ h (about 238 days) |

The same hardware yields a thousand-fold difference in system lifetime depending only on whether loss of redundancy is **detected and repaired**. Monitoring redundancy state is part of the redundancy design, not an optional extra.

#### Imperfect Coverage

If failover succeeds only with probability $c$ (coverage), a failure of the active element becomes a system failure with probability $1-c$. Adding this term:

$$\lambda_{sys} \approx 2\lambda(1-c) + \frac{2\lambda^2}{\mu}$$

With $c = 0.99$ and the same $\lambda$ and a 24 h MTTR: $2\times10^{-4}\times0.01 + 4.8\times10^{-7} \approx 2.5\times10^{-6}\ \text{h}^{-1}$, so $MTTF_{sys} \approx 4.0\times10^{5}$ h (about 46 years). Coverage, not redundancy count, is now the limiting factor. This is why failover mechanisms must be **tested** (fault injection), not only configured.

### Failure Modes

| Category | Examples | Detection difficulty |
| --- | --- | --- |
| **Link** | Cable break, connector fatigue (especially on moving robot cables), SFP failure, EMI-induced errors | Low for hard loss; moderate for intermittent errors |
| **Port / interface** | NIC failure, driver hang, PHY auto-negotiation fault | Moderate |
| **Switch / node** | Hardware fault, firmware crash, reboot, memory exhaustion | Low to moderate |
| **Power** | Single feed loss, supply failure, brownout, UPS fault | Often visible, but causes correlated failures |
| **Configuration / human** | Wrong VLAN, loop created by a patch cable, mismatched redundancy parameters | Moderate; often silent until failure |
| **Software** | Bug in redundancy protocol stack, resource leak, crash loop | High (common-cause across identical units) |
| **Congestion / performance** | Overload after failover, microbursts, queue overflow | Moderate; looks like loss or latency |
| **Gray failures** | Link passes small heartbeat frames but drops or corrupts large frames; one-way failures; high latency without loss | High |
| **Babbling node** | A device floods the network with traffic (stuck transmitter, storm) | Moderate; requires policing |
| **Time source** | Loss or error of the synchronization master | Moderate |
| **External / environmental** | Temperature, vibration, water, fire, damage to a shared conduit | Site-specific |

Gray failures deserve particular attention: a liveness check that exercises a different path or message size than real traffic can report "healthy" while the application suffers. Health checks should resemble real traffic (same VLAN, priority class, and representative size) and ideally be complemented by application-level indicators such as deadline misses and loss counters.

### Redundancy Strategies

#### Dimensions of Redundancy

- **Spatial (hardware) redundancy**: duplicated links, switches, controllers, power supplies.
- **Temporal redundancy**: retransmission, repeated command transmission, retry after timeout.
- **Information redundancy**: error detection and correction codes, sequence numbers, redundant encoding.
- **Functional / diverse redundancy**: different implementations or technologies performing the same function to reduce common-cause failures.

#### Redundancy Patterns

| Pattern | Description | Strength | Weakness |
| --- | --- | --- | --- |
| **1+1 active/standby** | One active, one idle backup | Simple; backup unaffected by load | Failover delay; backup may harbor latent faults |
| **1+1 active/active** | Both carry traffic | Faster apparent recovery; verified continuously | After failure the survivor must carry both loads |
| **N+1** | N active units share one spare | Cost-efficient | Only one failure tolerated; complex state handling |
| **Parallel redundancy (duplicate and discard)** | Every frame sent on both paths | Zero recovery time; continuous verification of both paths | Doubles traffic; needs independent paths |
| **Ring** | Closed loop, one segment logically blocked or traffic sent both ways | Low cabling cost | Recovery time or load penalties; ring-wide dependency |
| **Voting (2oo3 and similar)** | Majority of replicated channels decides | Masks a faulty channel | Cost; voter is itself a potential single point |

Standby readiness matters for controllers and stateful services:

| Standby type | State | Switchover | Use |
| --- | --- | --- | --- |
| **Cold** | Not running | Seconds to minutes | Non-critical services |
| **Warm** | Running, partially synchronized | Hundreds of ms to seconds | Supervisory systems |
| **Hot** | Running, fully synchronized | Milliseconds to tens of ms | Real-time controllers |

#### Redundancy for Availability Versus Safety

Voting architectures trade availability against safety (spurious trips). Notation "MooN" means M out of N channels must agree to act.

| Architecture | Behavior | Tendency |
| --- | --- | --- |
| **1oo1** | Single channel | No fault tolerance |
| **1oo2** | Either channel can trigger the safe action | High safety; more spurious trips (lower availability) |
| **2oo2** | Both channels must agree to trigger | Fewer spurious trips; lower safety (a failed channel can block the action) |
| **2oo3** | Majority vote | Balances safety and availability; higher cost |

Network redundancy that improves availability (for example duplicate paths for a control stream) is distinct from the redundancy used inside a safety function. Safety communication generally uses a safety protocol layered on top of the network (the *black channel* principle: the underlying network is untrusted and the safety layer detects corruption, loss, delay, repetition, and misordering using its own counters, timeouts, and CRCs). Network redundancy reduces the rate of safety-layer timeouts but does not replace the safety layer. [Inference] Whether a particular redundancy mechanism may be credited in a safety argument depends on the applicable standard, the tool or device qualification, and the assessing body.

### Topologies

| Topology | Single-fault tolerance | Typical recovery | Cabling / cost | Notes |
| --- | --- | --- | --- | --- |
| **Line (daisy chain)** | None (a break isolates downstream nodes) | None | Lowest | Common for drives and I/O; add a return path to form a ring |
| **Star (single switch)** | Link failure isolates one node; switch is a SPOF | None for switch failure | Moderate | Simple, switch is critical |
| **Dual star / dual-homed** | Link or one switch | Depends on protocol | Higher | Each node connects to two switches |
| **Ring** | One link or one node (protocol dependent) | ms to seconds, or zero with HSR | Low to moderate | Needs a ring protocol; ring size affects recovery |
| **Parallel (two independent LANs)** | One entire LAN | Zero | Highest (duplicate infrastructure) | PRP-style; strongest independence |
| **Partial / full mesh** | Multiple, topology dependent | Depends on routing protocol | High | More paths; needs loop prevention |

For mobile robots, the "topology" extends to wireless access: overlapping access-point coverage and multiple radios form the redundant layer.

### Anatomy of Recovery Time

$$T_{recover} = T_{detect} + T_{decide} + T_{switch} + T_{converge} + T_{resume}$$

| Phase | Meaning | Examples |
| --- | --- | --- |
| $T_{detect}$ | Time until the fault is noticed | Link-down signal, missed heartbeats, BFD timeout |
| $T_{decide}$ | Time to select the new path or primary | Election, hold-down timers, topology computation |
| $T_{switch}$ | Time to reprogram forwarding or move responsibility | Unblocking a port, moving a virtual IP, flushing address tables |
| $T_{converge}$ | Time for the rest of the network to learn the change | Forwarding table relearning, routing update, multicast group reconvergence |
| $T_{resume}$ | Time for applications to resume useful work | Reconnect, re-handshake, rediscovery, state resynchronization |

The requirement is $T_{recover,max} < T_{tol}$, where $T_{tol}$ is the process tolerance (for example a watchdog of three missed cycles). Compute $T_{tol}$ from the process, then select the mechanism.

#### Detection Mechanisms

| Mechanism | Scope | Typical detection time |
| --- | --- | --- |
| **Physical link loss** (carrier / link pulses) | Single link, adjacent devices | Microseconds to milliseconds |
| **Protocol keepalive / test frames** (ring, spanning tree hello) | Ring or tree | Configured interval times a miss count |
| **BFD** (Bidirectional Forwarding Detection, RFC 5880) | Layer 3 next hop or path | $\text{DetectMult} \times \text{negotiated interval}$, for example $3 \times 50\ \text{ms} = 150\ \text{ms}$ |
| **Ethernet CFM** (IEEE 802.1ag / ITU-T Y.1731) | Layer 2 service path | Configured continuity-check interval times a miss count |
| **Application heartbeat / liveliness lease** | End to end | Application defined |
| **Watchdog / deadline monitoring** | Process level | Defined by cycle time |
| **Signal quality / error counters** | Gray failures, degrading links | Trend based, seconds to minutes |

Link-level detection cannot see failures beyond the adjacent device (for example a dead switch behind a healthy link, or a failure two hops away), so end-to-end or path-level detection is still needed.

#### Speed Versus False Positives

For a heartbeat with period $T_{hb}$ declared failed after $N_{miss}$ consecutive missed heartbeats, the detection delay lies between $(N_{miss}-1)T_{hb}$ and $N_{miss}T_{hb}$, depending on where in the period the fault occurs. Example: $T_{hb} = 10\ \text{ms}$, $N_{miss} = 3$ gives 20–30 ms.

If heartbeat loss probability is $p$ per message (assumed independent), the rate of spurious failovers from $N_{miss}$ consecutive losses is approximately:

$$r_{false} \approx f_{hb} \cdot p^{N_{miss}}$$

With $f_{hb} = 100\ \text{Hz}$, $p = 10^{-3}$, $N_{miss} = 3$: $r_{false} = 100 \times 10^{-9} = 10^{-7}\ \text{s}^{-1}$, about one spurious failover every 116 days. Reducing $N_{miss}$ to 2 gives $10^{-4}\ \text{s}^{-1}$, roughly one every 2.8 hours. Real losses are bursty and correlated, so the independent-loss estimate is optimistic; measure actual loss patterns on the production network.

Mitigations: hysteresis, hold-down timers on failback, flap dampening, and use of multiple independent indicators before declaring a failure.

### Mechanisms by Layer

#### Physical and Power

- **Dual power feeds** from independent sources, with devices that accept two supplies; separate protected circuits and ideally separate upstream distribution.
- **UPS** sized for ride-through of the longest expected transfer or controlled shutdown time. Check UPS and transfer-switch behavior as part of the failover test.
- **Cable path diversity**: route primary and secondary cables in different trays and conduits; avoid a shared point where one mechanical event cuts both.
- **Moving-robot cabling**: use rated high-flex cables and strain relief; track connector and cable lifetimes because flex fatigue is a leading cause of intermittent faults.
- **Port and fiber choices**: consider fiber to avoid EMI-related errors and ground-loop problems in electrically noisy areas.
- **Cabinet and thermal separation** of redundant devices to avoid shared environmental failures.

#### Layer 2 Mechanisms

**Spanning Tree Family (STP, RSTP, MSTP; IEEE 802.1D / 802.1Q).** Loop-prevention protocols that block redundant links and reactivate them upon failure. Classic STP can take tens of seconds to converge; Rapid Spanning Tree typically recovers in a fraction of a second to a few seconds depending on topology, edge-port configuration, and implementation. [Implementation dependent] Recovery is usually too slow and too variable for tight control loops, but acceptable for supervisory and IT-style traffic. Configure edge ports as such (so that end devices do not trigger topology changes), enable BPDU protection on edge ports, and use root protection to keep the root bridge placement under control.

**Link Aggregation (IEEE 802.1AX, LACP) and host bonding.** Multiple physical links are bundled into one logical link. Traffic is distributed by hashing flows, so a single flow uses a single member (no per-flow bandwidth gain). Failure of a member shifts flows to the others. Detection depends on link state or LACP timers (the fast LACP timer sends control frames every second; link-down detection is faster). Multi-chassis variants spanning two switches are vendor specific. On Linux hosts, **active-backup bonding** provides simple NIC-level failover without switch cooperation.

**Media Redundancy Protocol (MRP, IEC 62439-2).** A ring protocol used widely with PROFINET. One node acts as the **Media Redundancy Manager (MRM)**; the others are **Media Redundancy Clients (MRC)**. In normal operation the manager blocks one of its ring ports for ordinary traffic while sending test frames around the ring in both directions. If test frames stop arriving, the manager unblocks the port, and topology-change messages tell clients to flush their forwarding tables. MRP defines selectable maximum recovery-time profiles (commonly 500 ms, 200 ms, and faster profiles such as 30 ms or 10 ms). [Implementation dependent: the profiles available depend on the device hardware and the edition of the standard supported.]

**Device Level Ring (DLR, ODVA, EtherNet/IP).** A ring protocol for embedded-switch devices. A ring supervisor sends beacon frames in both directions, blocks one port for normal traffic during normal operation, and unblocks it when beacons are lost. Recovery is on the order of milliseconds to tens of milliseconds [check ODVA specification and device data sheets].

**Ring and cable redundancy in motion buses.** EtherCAT supports cable redundancy: the master uses two ports, closing the line into a ring, so a single cable break leaves two functioning line segments; recovery is typically within a few cycles and master-side hot standby is also available (vendor specific). SERCOS III uses a ring with automatic switch to line operation when a break occurs. These mechanisms exploit the cyclic, master-driven structure of the bus rather than general-purpose protocols.

**Parallel Redundancy Protocol (PRP, IEC 62439-3).** Two completely independent LANs (LAN A and LAN B) connect every doubly attached node (DANP). The sender transmits each frame on both LANs; the receiver accepts the first copy and discards the later duplicate. PRP appends a **Redundancy Control Trailer (RCT)** of 6 bytes to each frame, containing a 16-bit sequence number, a 4-bit LAN identifier, a 12-bit size field, and a 16-bit suffix. Because both copies are always sent, there is **no recovery time** for a single failure, and the health of both LANs is exercised continuously. The cost is duplicated infrastructure and double traffic. Single-attached nodes connect through a **RedBox**.

**High-availability Seamless Redundancy (HSR, IEC 62439-3).** Nodes form a ring in which each node has two ring ports. A sender transmits the frame, tagged with an HSR header, in both directions around the ring; the destination accepts the first copy and discards the second. Recovery time is zero for a single break, without a second network, at the cost of increased ring load and the requirement that every ring node supports HSR. Ring size and frame-rate planning must account for the doubled traffic on the ring.

**IEEE 802.1CB Frame Replication and Elimination for Reliability (FRER).** The Time-Sensitive Networking (TSN) counterpart of parallel redundancy: **Time-Sensitive Networking** is a family of IEEE 802.1 standards adding time synchronization, scheduled transmission, stream policing, and reliability to Ethernet. In FRER, a **sequence generation** function adds a sequence number (carried in a redundancy tag, the R-TAG, with a 16-bit sequence number) to each frame of a stream. A **replication** function copies the frame onto multiple member streams that take disjoint paths through the network, and an **elimination** function (sequence recovery) at a merge point discards duplicates. Unlike PRP, FRER can be applied selectively to chosen streams and on chosen network segments, and it operates on arbitrary topologies provided disjoint paths exist. Stream identification, path selection, and scheduling are typically configured through TSN configuration mechanisms (for example IEEE 802.1Qcc models). [Inference] Practical deployment depends on switch and end-station support, and on whether schedules and policing are configured consistently on all member paths.

**PROFINET MRPD.** A PROFINET IRT (isochronous real-time) feature (Media Redundancy for Planned Duplication) that duplicates planned real-time frames over both ring directions for zero recovery time in synchronized rings.

#### Comparison of Layer 2 Redundancy Mechanisms

| Mechanism | Principle | Typical single-fault recovery | Frame loss on fault | Topology | Cost / complexity |
| --- | --- | --- | --- | --- | --- |
| **RSTP / MSTP** | Block redundant links, reconverge | Hundreds of ms to seconds (implementation dependent) | Yes | Any (meshed) | Low |
| **LACP / bonding** | Link bundle, flow hashing | Tens of ms to about a second | Possible | Point to point (dual link) | Low |
| **MRP** | Ring with manager and test frames | 10 ms to 500 ms (profile dependent) | Yes, during recovery | Ring | Low to moderate |
| **DLR** | Ring with beacon supervisor | Milliseconds to tens of ms | Yes, during recovery | Ring | Low to moderate |
| **EtherCAT / SERCOS ring** | Master-managed ring | A few cycles | Possible | Ring | Low |
| **PRP** | Two independent LANs, duplicate and discard | Zero | No | Dual LAN | High |
| **HSR** | Ring, both directions simultaneously | Zero | No | Ring (HSR nodes) | Moderate |
| **802.1CB FRER** | Replicate stream over disjoint paths, eliminate | Zero (when disjoint paths survive) | No | Arbitrary | Moderate to high (configuration) |
| **PROFINET MRPD** | Planned duplicate real-time frames in IRT ring | Zero | No | Ring | Moderate |

Required recovery decides the shortlist:

| Required single-fault recovery | Candidate mechanisms |
| --- | --- |
| Seconds acceptable | RSTP/MSTP, LACP, VRRP with default timers, application reconnect |
| Hundreds of milliseconds | Tuned RSTP, MRP (500/200 ms), BFD with routing, fast bonding |
| Tens of milliseconds | MRP fast profiles, DLR, hardware-assisted rings |
| Effectively zero | PRP, HSR, 802.1CB FRER, PROFINET MRPD |

#### Layer 3 Mechanisms

- **First-hop (gateway) redundancy**: VRRP (RFC 5798), or vendor equivalents, lets two routers share a virtual IP address so hosts keep one default gateway. A backup declares the master down after:

$$T_{master\_down} = 3 \times T_{adv} + T_{skew}, \qquad T_{skew} = \frac{256 - \text{priority}}{256} \times T_{adv}$$

With $T_{adv} = 1\ \text{s}$ and priority 100: $T_{skew} = 156/256 \approx 0.61\ \text{s}$, so $T_{master\_down} \approx 3.6\ \text{s}$. Faster advertisement intervals, or BFD-assisted failover where supported, shorten this.

- **Equal-cost multipath (ECMP)**: spreads flows across several paths and re-hashes upon path loss; combine with BFD for fast detection.
- **Dynamic routing** (for example OSPF, BGP) reconverges around failures; convergence is tuned with fast hello timers, BFD, and route summarization. Use judiciously inside a cell; many cells prefer static, well-defined paths for predictability.
- **Address and cache effects**: after a virtual IP or MAC moves, neighbors need updated ARP/ND entries (gratuitous ARP or unsolicited neighbor advertisements), and DNS-based failover is limited by record TTLs and client caching.
- **Multicast**: after topology changes, multicast group membership state (for example IGMP snooping tables) must be rebuilt; make sure a querier exists after a failover, or multicast streams (including some discovery protocols) will stall until memberships time out.

#### Transport and Session Layer

- **TCP** connections do not survive path changes that alter endpoints, and a dead path can leave a connection apparently open for minutes (default keepalives and retransmission timeouts are long). Use shorter keepalives and the Linux `TCP_USER_TIMEOUT` option for robot-facing connections.
- **Multipath TCP and QUIC** support multiple paths or connection migration so a session can survive a change of network interface; check support on target platforms and middleboxes.
- **Application reconnect** should use exponential backoff with random jitter (to prevent synchronized reconnection storms after an outage), and must re-establish session state, not merely the socket.
- **Idempotent operations and sequence numbers** make retransmission after failover safe (a motion command executed twice is a hazard).

#### Middleware and Application Layer

| Technology | Redundancy mechanisms |
| --- | --- |
| **DDS** (Data Distribution Service: OMG data-centric publish–subscribe middleware) | `OWNERSHIP` set to `EXCLUSIVE` with `OWNERSHIP_STRENGTH` lets several redundant publishers write the same data instance; readers accept data only from the strongest writer that is alive, and automatically switch to the next-strongest when liveliness or deadline policies indicate the strongest has failed. `LIVELINESS` lease durations and `DEADLINE` periods set detection time. Redundant network interfaces and discovery behavior are implementation specific. |
| **ROS 2** | Exposes liveliness and deadline QoS and their events; ownership arbitration is not part of the standard ROS 2 QoS profile (check the middleware if needed). Typical patterns are redundant nodes plus a multiplexer or arbiter that chooses among command sources by priority and timeout (the `twist_mux` package for velocity commands is an example), and lifecycle-managed nodes that can be activated on demand. |
| **OPC UA** | Server redundancy modes (cold, warm, hot, transparent, and non-transparent variants) are defined; servers publish a `ServiceLevel` value indicating health, and clients choose the server with the best level. Subscriptions can be transferred between sessions (`TransferSubscriptions`) to avoid data gaps on reconnect. |
| **MQTT** | Client-side lists of broker addresses, broker clustering (vendor specific), persistent sessions (queued QoS 1 and 2 messages), retained messages for state recovery, and Last Will and Testament messages for presence changes. |
| **gRPC and similar RPC** | Client-side load balancing and health checking, deadlines, and retries on idempotent methods. |

Functional redundancy through multiple sources always needs an **arbitration rule** (who is in control), a **liveness criterion** (when is a source considered failed), a **hold-down on failback**, and a **fencing mechanism** (how stale sources are prevented from acting). The supervisor example below illustrates these elements.

#### Time Synchronization Redundancy

Distributed control and TSN depend on a common time base. IEEE 802.1AS (generalized Precision Time Protocol, gPTP) selects a grandmaster with the **Best Master Clock Algorithm (BMCA)** and re-elects when it fails; the transition can take time and cause transient time steps. Practices:

- Deploy more than one grandmaster-capable clock with distinct priorities and independent GNSS or reference sources.
- Use devices with a stable local oscillator (holdover) to bridge outages.
- Where supported, use redundancy features of the profile in use (for example multiple domains or hot-standby grandmaster mechanisms in newer editions of the standard; check device support).
- Monitor offset, path delay, and grandmaster identity; alarm on grandmaster changes.

#### Wireless and Cellular

| Technique | Purpose | Caveats |
| --- | --- | --- |
| **Overlapping access-point coverage** with fast roaming (IEEE 802.11r fast BSS transition, 802.11k/v assisted roaming) | Reduce handover interruption for mobile robots | Interruption varies widely by client and infrastructure; test while the robot moves along its actual routes |
| **Dual radios / dual bands** on the robot | Independent links; protects against single-radio or single-AP failure | Needs a mechanism to select or aggregate; interference may correlate |
| **Multi-link operation** (Wi-Fi 7) | Simultaneous use of multiple links by one device | Emerging; check client and infrastructure support |
| **Cellular redundancy** (for example 5G with dual connectivity or packet duplication features; two PDU sessions) | Higher reliability for URLLC-class traffic | [Unverified] achievable behavior depends on operator configuration, core network placement, and device support |
| **Multi-WAN / SD-WAN** with a cellular backup | Cloud or site-to-site connectivity | Failover detection and state-handling limits apply |
| **Local autonomy and store-and-forward** | Robot continues safely when the infrastructure is unavailable | Defined degraded modes and buffer bounds are required |

#### Edge and Cloud Connectivity

For fleets and cloud-connected cells, design for **loss of the uplink as a normal condition**: keep control loops local, buffer telemetry with bounded storage and a drop policy, run essential services (for example a map server or fleet manager) on redundant edge nodes with a consensus-based or quorum-based control plane, and reconcile state when connectivity returns.

### Controller and Service Redundancy

#### Bumpless Transfer

For hot-standby controllers (for example redundant PLCs), the standby continuously receives the active controller's state (program variables, integrators, setpoints) through a dedicated synchronization link and tracks the process inputs. At switchover, the new active unit takes over outputs from the **last synchronized state**, ideally without a visible disturbance (a *bumpless* transfer). Design points:

- A dedicated, redundant synchronization link (separate from the process network).
- Defined behavior for outputs during the transfer interval (hold last value, or continue from synchronized state).
- Consistent firmware and configuration on both units, enforced by comparison.
- Tests that cover switchover under load, not only at idle.

PROFINET system redundancy variants (for example S2 and R1 system redundancy) and vendor hot-standby solutions implement these ideas with defined device behavior; consult the specific product documentation.

#### Split Brain and Fencing

When the links between redundant peers fail, but both peers remain alive, each may conclude the other has died and assume control, with two controllers commanding the same actuators. Prevention:

- **Quorum**: use an odd number of voters or a third witness, so only one side can hold a majority.
- **Leader election with epochs (terms)**: consensus protocols such as Raft assign monotonically increasing epoch numbers; any stale leader can be recognized by its epoch.
- **Fencing tokens**: actuators or downstream services reject commands carrying an epoch lower than the highest they have seen.
- **Physical arbitration**: a hardware-wired signal or a safety-rated mechanism that ensures only one output stage is enabled.
- **Independent heartbeat paths**: more than one communication path between peers, so the loss of one path is not misread as peer death.

### Practical Examples

#### Example 1: Active-Backup Bonding on a Linux Controller

Two NICs connect to two different switches. The bond keeps one interface active and moves to the other upon link failure.

```yaml
# /etc/netplan/60-bond.yaml  (Netplan; adapt to your distribution's network stack)
network:
  version: 2
  renderer: networkd
  ethernets:
    eth0: {}
    eth1: {}
  bonds:
    bond0:
      interfaces: [eth0, eth1]
      addresses: [192.168.10.20/24]
      parameters:
        mode: active-backup
        mii-monitor-interval: 10     # check link state every 10 ms
        primary: eth0
```

Verification and a fault drill:

```bash
cat /proc/net/bonding/bond0          # shows the currently active slave and link states
sudo ip link set dev eth0 down       # simulate a link failure (test environment only)
cat /proc/net/bonding/bond0          # active slave should now be eth1
ping -i 0.01 192.168.10.1            # observe the number of lost replies during the switch
```

**Output** (abridged and illustrative; formatting varies by kernel version)

```text
Bonding Mode: fault-tolerance (active-backup)
Primary Slave: eth0 (primary_reselect always)
Currently Active Slave: eth1
MII Status: up
MII Polling Interval (ms): 10
```

Notes: bonding detects loss of the local link, not failures beyond the adjacent switch port. Consider adding ARP monitoring (a bonding option) or an application-level heartbeat to detect upstream failures. Both switches must be in the same Layer 2 domain, and topology-change handling on the switches determines how quickly the network relearns the host's MAC address on the new port.

#### Example 2: Gateway Redundancy with VRRP (keepalived)

```text
# /etc/keepalived/keepalived.conf on the primary gateway
vrrp_instance VI_CELL {
    state MASTER
    interface eth0
    virtual_router_id 51
    priority 120
    advert_int 1
    virtual_ipaddress {
        192.168.10.1/24
    }
}

# On the backup gateway: state BACKUP, priority 100, otherwise identical
```

With `advert_int 1` the backup takes over after roughly three seconds (see the formula above), which is acceptable for supervisory traffic but not for control loops. Where sub-second gateway failover is needed, use shorter advertisement intervals if the implementation supports them, or design the control traffic to avoid depending on a routed gateway at all.

#### Example 3: Detecting Dead TCP Connections Quickly (Python, Linux)

```python
import socket

def robot_socket(host: str, port: int) -> socket.socket:
    s = socket.create_connection((host, port), timeout=2.0)
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)       # no Nagle delay for small messages
    s.setsockopt(socket.SOL_SOCKET, socket.SO_KEEPALIVE, 1)
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPIDLE, 5)      # first probe after 5 s idle
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPINTVL, 1)     # probe every 1 s
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPCNT, 3)       # give up after 3 failed probes
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_USER_TIMEOUT, 3000)  # ms to wait for ACK of sent data
    return s
```

An idle dead connection is detected after about $5 + 3 \times 1 = 8$ seconds by keepalive; unacknowledged data is abandoned after the 3 s user timeout. These options are Linux specific, and shorter values increase false-positive risk on lossy links.

#### Example 4: Reconnect with Backoff and Jitter

```python
import random
import time

def reconnect_forever(connect, max_delay=5.0):
    """connect() must return a ready session or raise an exception."""
    delay = 0.1
    while True:
        try:
            return connect()
        except OSError:
            time.sleep(random.uniform(0, delay))          # "full jitter" avoids synchronized retries
            delay = min(max_delay, delay * 2)
```

After reconnecting, the application must re-establish state (subscriptions, sessions, resynchronized counters) and must treat commands in flight at the time of failure as *unknown*, not as lost or delivered.

#### Example 5: Redundant Source Supervisor with Hold-Down and Fencing Epoch

The supervisor selects among redundant command sources (for example two redundant controllers or perception pipelines) using heartbeat timeouts, immediate failover, delayed failback, and an epoch that downstream consumers can use to reject stale sources.

```python
from dataclasses import dataclass

@dataclass
class Source:
    name: str
    priority: int                       # lower number = preferred
    last_heartbeat: float = float("-inf")

class FailoverSupervisor:
    def __init__(self, sources, timeout_ms, hold_down_ms):
        self.sources = {s.name: s for s in sources}
        self.timeout_ms = timeout_ms
        self.hold_down_ms = hold_down_ms
        self.healthy_since = {}
        self.active = None
        self.epoch = 0

    def heartbeat(self, name, now):
        s = self.sources[name]
        if now - s.last_heartbeat > self.timeout_ms:
            self.healthy_since[name] = now          # (re)start the hold-down clock
        s.last_heartbeat = now

    def is_alive(self, name, now):
        return now - self.sources[name].last_heartbeat <= self.timeout_ms

    def evaluate(self, now):
        alive = sorted((s for s in self.sources.values() if self.is_alive(s.name, now)),
                       key=lambda s: s.priority)
        if not alive:
            return self._switch(None, now, "no healthy source -> safe state")
        if self.active is None or not self.is_alive(self.active, now):
            reason = "initial election" if self.active is None else "failover"
            return self._switch(alive[0].name, now, reason)
        best = alive[0]
        if best.name != self.active and now - self.healthy_since[best.name] >= self.hold_down_ms:
            return self._switch(best.name, now, "failback after hold-down")
        return self.active

    def _switch(self, name, now, reason):
        if name != self.active:
            self.epoch += 1
            print(f"t={now/1000:5.2f}s epoch={self.epoch} {self.active} -> {name} ({reason})")
            self.active = name
        return self.active

class FencedActuator:
    def __init__(self):
        self.highest_epoch = 0
    def apply(self, epoch, command):
        if epoch < self.highest_epoch:
            return False                 # stale source (for example a split-brain survivor): reject
        self.highest_epoch = epoch
        return True

sup = FailoverSupervisor([Source("A", 0), Source("B", 1)], timeout_ms=300, hold_down_ms=2000)
for now in range(0, 6001, 100):                 # 100 ms ticks, times in milliseconds
    if not (1000 <= now < 3000):                # source A is silent from 1.0 s to 3.0 s
        sup.heartbeat("A", now)
    sup.heartbeat("B", now)
    sup.evaluate(now)
```

**Output**

```text
t= 0.00s epoch=1 None -> A (initial election)
t= 1.30s epoch=2 A -> B (failover)
t= 5.00s epoch=3 B -> A (failback after hold-down)
```

A last heartbeated at 0.9 s and was declared failed at 1.3 s (detection time bounded by the 300 ms timeout plus the tick granularity). Failback waited until A had been continuously healthy for 2 s, preventing a second disturbance from a flapping source. The supervisor itself is a single point of failure in this sketch; production designs replicate it (for example through consensus or a hardware arbiter), and the epoch must travel to consumers through a reliable channel.

#### Example 6: Duplicate Elimination for Parallel Redundancy

The following sketch captures the core of sequence-based duplicate elimination used by PRP-style and FRER-style receivers: a sliding window over 16-bit sequence numbers accepts the first copy of each frame and discards later copies, even if the paths deliver frames out of order.

```python
class VectorRecovery:
    """Illustrative sliding-window duplicate elimination (not a full 802.1CB implementation)."""
    def __init__(self, history=32):
        self.history = history
        self.mask = (1 << history) - 1
        self.latest = None
        self.window = 0                 # bit i set => sequence (latest - i) was already accepted

    def accept(self, seq: int) -> bool:
        if self.latest is None:
            self.latest, self.window = seq, 1
            return True
        diff = ((seq - self.latest + 0x8000) & 0xFFFF) - 0x8000    # signed 16-bit difference
        if diff > 0:                                               # newer than anything seen
            self.window = ((self.window << diff) | 1) & self.mask
            self.latest = seq
            return True
        age = -diff
        if age >= self.history or (self.window >> age) & 1:        # too old, or duplicate
            return False
        self.window |= 1 << age                                    # late frame first seen now
        return True

rx = VectorRecovery()
arrivals = [("A", 1), ("B", 1), ("A", 2), ("B", 2), ("A", 3), ("B", 3),   # both paths healthy
            ("B", 4), ("B", 5), ("B", 6)]                                  # path A fails after seq 3
for path, seq in arrivals:
    print(f"{path}:{seq} -> {'deliver' if rx.accept(seq) else 'discard duplicate'}")
```

**Output**

```text
A:1 -> deliver
B:1 -> discard duplicate
A:2 -> deliver
B:2 -> discard duplicate
A:3 -> deliver
B:3 -> discard duplicate
B:4 -> deliver
B:5 -> deliver
B:6 -> deliver
```

The delivered stream (1 through 6) has no gap across the failure of path A, which is why parallel redundancy has zero recovery time: there is no switchover event, only the continued arrival of copies on the surviving path.

### Diagrams

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="760" height="350" font-family="Helvetica, Arial, sans-serif" font-size="12.5">
<rect x="0" y="0" width="760" height="350" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#1f2937">Parallel Redundancy over Two Independent LANs (svg_diagram)</text>
<rect x="30" y="130" width="140" height="90" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="100" y="158" text-anchor="middle" font-weight="bold" fill="#1e3a8a">Sender</text>
<text x="100" y="177" text-anchor="middle" fill="#1e3a8a">dual-attached node</text>
<text x="100" y="196" text-anchor="middle" fill="#1e3a8a">adds sequence number</text>
<rect x="590" y="130" width="140" height="90" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="660" y="158" text-anchor="middle" font-weight="bold" fill="#14532d">Receiver</text>
<text x="660" y="177" text-anchor="middle" fill="#14532d">dual-attached node</text>
<text x="660" y="196" text-anchor="middle" fill="#14532d">first copy wins</text>
<rect x="290" y="55" width="180" height="60" rx="10" fill="#fef3c7" stroke="#b45309" />
<text x="380" y="82" text-anchor="middle" font-weight="bold" fill="#78350f">LAN A</text>
<text x="380" y="100" text-anchor="middle" fill="#78350f">switches, cables, power A</text>
<rect x="290" y="235" width="180" height="60" rx="10" fill="#fce7f3" stroke="#be185d" />
<text x="380" y="262" text-anchor="middle" font-weight="bold" fill="#831843">LAN B</text>
<text x="380" y="280" text-anchor="middle" fill="#831843">switches, cables, power B</text>
<line x1="170" y1="150" x2="288" y2="90" stroke="#374151" stroke-width="2" marker-end="url(#parrow)" />
<line x1="170" y1="200" x2="288" y2="260" stroke="#374151" stroke-width="2" marker-end="url(#parrow)" />
<line x1="470" y1="90" x2="588" y2="150" stroke="#374151" stroke-width="2" marker-end="url(#parrow)" />
<line x1="470" y1="260" x2="588" y2="200" stroke="#374151" stroke-width="2" marker-end="url(#parrow)" />

<text x="215" y="108" text-anchor="middle" fill="`#4b5563`">copy 1 (seq n)</text>

<text x="215" y="252" text-anchor="middle" fill="`#4b5563`">copy 2 (seq n)</text>

<line x1="505" y1="105" x2="535" y2="135" stroke="#b91c1c" stroke-width="3" />
<line x1="535" y1="105" x2="505" y2="135" stroke="#b91c1c" stroke-width="3" />
<text x="520" y="152" text-anchor="middle" fill="#b91c1c">fault on LAN A</text>

<text x="380" y="330" text-anchor="middle" fill="`#4b5563`">A fault on one LAN loses one copy; the other copy still arrives, so recovery time is zero</text>

</svg>

```mermaid
stateDiagram-v2
    [*] --> Initializing
    Initializing --> PrimaryActive: primary healthy
    PrimaryActive --> StandbyActive: primary heartbeat timeout
    StandbyActive --> PrimaryActive: primary healthy for hold-down period
    PrimaryActive --> SafeState: no healthy source
    StandbyActive --> SafeState: no healthy source
    SafeState --> PrimaryActive: primary healthy
    SafeState --> StandbyActive: standby healthy
```

```mermaid
flowchart TD
    A["Define fault model and process tolerance (watchdog, missed-cycle budget)"] --> B{"Must single-fault recovery be effectively zero?"}
    B -->|"Yes"| C["Parallel redundancy: PRP, HSR, 802.1CB FRER, PROFINET MRPD"]
    B -->|"No"| D{"Is recovery within tens of ms enough?"}
    D -->|"Yes"| E["Industrial ring: MRP fast profiles, DLR, EtherCAT or SERCOS ring"]
    D -->|"No"| F{"Is recovery within hundreds of ms to seconds enough?"}
    F -->|"Yes"| G["RSTP/MSTP, LACP or active-backup bonding, VRRP with BFD"]
    F -->|"No"| H["Application-level reconnect and redundant services"]
    C --> I["Add power, path, and device diversity"]
    E --> I
    G --> I
    H --> I
    I --> J["Monitor redundancy state, then test failover with fault injection"]
```

### Capacity and Sizing

After a failure, the surviving resources carry the load that the failed resource carried. For $N$ equal paths sharing load evenly, utilization after a single failure becomes:

$$\rho_{post} = \rho_{pre} \times \frac{N}{N-1}$$

For two uplinks each running at 60%, the survivor would need to carry 120% of its capacity, so queues grow and latency and loss spike precisely during the fault. Guideline: keep each member of a 1+1 active/active pair at or below about 50% of capacity for critical traffic, or use traffic classes so that non-critical traffic is shed (via prioritization and policing) when capacity drops.

Other sizing considerations:

- **Ring protocols**: the number of nodes affects recovery time (more nodes add per-hop processing), so respect vendor limits for the configured recovery profile.
- **HSR and PRP**: account for duplicated traffic when budgeting bandwidth. In HSR, a frame occupies capacity in both ring directions.
- **Rebuild storms**: after recovery, flooding, rediscovery, or state resynchronization can create bursts; rate-limit discovery and bulk synchronization traffic.
- **Path latency asymmetry**: with active/active or parallel paths of different latency, receivers must handle reordering and delay differences (a sequence-window approach, as in the example above, handles this).

### Monitoring Redundancy Health

Because a silent loss of redundancy turns the next single fault into an outage, monitor the *redundancy state* itself:

| What to monitor | Why |
| --- | --- |
| Ring status (manager state, blocked port, ring-open alarms) | Detects an open ring that is still carrying traffic |
| Link state, error counters (CRC, drops), optical power | Detects degrading links before failure |
| Per-path counters in PRP/HSR/FRER (frames received on each path, duplicates discarded, single-path-only counts) | A path that delivers nothing is silently failed |
| Active/standby role, synchronization status of controller pairs | Detects a standby that is no longer in sync |
| Configuration consistency (hash or diff between redundant devices) | Detects drift |
| Topology change counters, MAC-flap events, loop-detection events | Detects instability and loops |
| Time synchronization offset, grandmaster identity | Detects timing degradation |
| Power state (UPS on battery, single feed loss) | Detects loss of power redundancy |
| Failover event log with timestamps and measured recovery times | Verifies that real recoveries meet requirements |

Tools and sources include SNMP and LLDP, device syslog and telemetry, protocol-specific MIBs, and fieldbus diagnostic interfaces. A degraded-redundancy condition should raise an alarm with maintenance priority proportional to the exposure window computed from MTTR and the failure rate.

### Testing and Validation

Redundancy that has not been tested under fault should be treated as unverified.

| Test | Method | What it verifies |
| --- | --- | --- |
| **Link pull / port disable** | Unplug cables or disable ports during live traffic, repeatedly | Detection and recovery time distribution |
| **Switch power cycle** | Remove power from one device at a time | Device-level fault handling, boot-time behavior of the rejoining device |
| **Controller switchover under load** | Trigger failover while the process is active | Bumpless behavior, output continuity |
| **Impairment injection** | Delay, jitter, loss, and reordering using tools such as Linux `tc netem` or hardware impairment devices | Sensitivity of detection thresholds and false-positive behavior |
| **Split-brain scenarios** | Cut synchronization links while peers remain powered | Fencing and arbitration |
| **Failback** | Restore the failed element | No second disturbance; hold-down behavior |
| **Double fault** | Fail the second path or device after the first | Behavior at the limit of the design (safe state entered correctly) |
| **Long-duration soak** | Run for days with periodic faults | Rare race conditions, resource leaks, flapping |
| **Configuration change** | Apply planned changes to one side while the other carries traffic | Maintainability without outage |

Measure recovery time with the actual application traffic: send timestamped frames at a high rate (for example 1 kHz) and count the gap in received sequence numbers or the maximum inter-arrival time around each fault. Report percentiles and the maximum over many repetitions, not an average. A requirement such as "recovery below 30 ms" must be shown over hundreds of fault events, because rare long recoveries (for example from topology-change flooding or table relearning) are what violate it.

### Security Considerations

- **Redundancy protocols are attack surfaces.** Spanning tree, ring, and gateway-redundancy protocols are typically unauthenticated; a malicious or misconfigured device could claim the root or manager role, trigger topology changes, or create loops. Use BPDU guard, root guard, port security, and disable unused ports and protocols.
- **Segment management and redundancy control traffic** from process traffic; protect switch management planes with authentication and a separate management network that is itself redundant where needed.
- **Authenticated and encrypted links** (for example IEEE 802.1AE MACsec) must be accounted for in recovery behavior: a failover onto a path that must renegotiate keys adds delay. Include security handshakes in the $T_{resume}$ budget.
- **Denial of service** can mimic failure: flooding may trigger unnecessary failovers. Use stream policing (such as IEEE 802.1Qci), storm control, and rate limits to protect critical flows and avoid cascading failovers.
- **Single administrative control** of both paths (a shared management account or automation) can convert one mistake into a common-cause outage. Stage changes: apply to one side, verify, then the other.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| "Redundant" paths share a switch, power feed, conduit, or firmware | One fault removes both paths | Trace the full dependency chain; apply diversity at each level |
| Redundancy loss not monitored | Hidden single point of failure; outage on the next fault | Alarm on ring-open, standby out-of-sync, single-path counters |
| Failover never tested | Unknown coverage; failures discovered in production | Scheduled fault-injection drills and acceptance tests |
| Aggressive detection timers | Spurious failovers and flapping | Hysteresis, hold-down on failback, multiple detection signals |
| Immediate automatic failback | Second disturbance, or oscillation if the primary is unstable | Hold-down period; manual or controlled failback for critical processes |
| Survivor path undersized | Overload and loss exactly during the fault | Size for N−1 operation; prioritize critical classes |
| Spanning tree edge ports misconfigured | Topology changes from end devices; unplanned reconvergence | Edge-port configuration and BPDU guard |
| Unmanaged switches in a redundant ring or tree | Loops and storms | Use managed devices with the redundancy protocol enabled everywhere |
| Gratuitous ARP / multicast querier / DNS TTL ignored | Traffic continues to the dead path after the failover | Plan address-table and cache refresh; ensure a querier on both sides |
| TCP connections stuck on a dead path | Application hang for minutes | Short keepalive and user timeout; application heartbeats |
| Both controllers believe they are active | Conflicting commands, possible hazard | Quorum, epochs, fencing, hardware arbitration |
| Synchronization link shared with the process network | Peer failure detection coupled to the network fault | Dedicated and, ideally, redundant synchronization links |
| Identical software on both redundant units | Common-cause software failure | Staggered updates, diversity where justified, canary changes |
| Time synchronization ignored in the design | Loss or step of time during failover disrupts scheduled traffic | Redundant grandmasters, holdover, monitoring |
| Relying on redundancy to meet safety requirements | Unjustified safety claim | Use safety protocols and architectures assessed against the applicable standards |

### Design Checklist

1. **State the fault model**: which single faults must be tolerated (link, device, power, controller, time source), and which double faults must lead to a defined safe state.
2. **Derive the process tolerance** $T_{tol}$ (watchdog, missed-cycle budget, acceptable motion disturbance) and set the recovery-time requirement with margin.
3. **Select the mechanism class** from the required recovery time (see the decision flowchart), then confirm device and firmware support.
4. **Verify independence**: enumerate shared dependencies (power, location, cable route, firmware, administrator control) and remove or accept each explicitly.
5. **Size for N−1 operation** and define traffic priorities for the degraded state.
6. **Define arbitration and fencing** for redundant sources and controllers; avoid split brain by design.
7. **Choose detection settings** by computing detection delay and false-positive rate; add hold-down on failback.
8. **Plan the whole recovery chain**, including address tables, multicast state, discovery, session re-establishment, and time synchronization.
9. **Instrument and alarm** the redundancy state, with maintenance procedures sized to the exposure window.
10. **Test with fault injection** before commissioning and after every significant change, and record measured recovery times as acceptance evidence.
11. **Document** the topology, the protocol roles (managers, masters, priorities), the expected behavior during each fault, and the recovery procedures.

**Conclusion**

Network redundancy and failover turn a communication architecture from a chain of single points of failure into a system that tolerates the faults that inevitably occur over decades of industrial service. The essential engineering steps are to define the fault model and the process tolerance, choose a mechanism whose recovery time fits that tolerance (reconfiguring protocols for hundreds of milliseconds, industrial rings for tens of milliseconds, and parallel redundancy for effectively zero recovery), guarantee genuine independence of the redundant elements, and manage the full recovery chain from detection to application resume. Quantitative analysis shows that common-cause failures, imperfect coverage, and undetected loss of redundancy dominate real-world availability, so diversity, fault-injection testing, and continuous monitoring of redundancy state are as important as the redundant hardware itself. Finally, availability mechanisms should be kept distinct from functional safety: safety functions rely on dedicated safety protocols and assessed architectures, with network redundancy lowering the frequency of safe-state trips rather than replacing the safety layer.

**Related Topics**

- IEC 62439 high-availability automation network protocols (MRP, PRP, HSR, and related profiles)
- IEEE 802.1CB FRER stream configuration and disjoint path computation with IEEE 802.1Qcc
- Spanning tree tuning, edge ports, and loop protection
- Link aggregation (IEEE 802.1AX) and host bonding modes
- BFD, VRRP, and fast reroute techniques at Layer 3
- PROFINET system redundancy (S2, R1) and media redundancy (MRP, MRPD)
- EtherCAT cable redundancy and master hot standby
- OPC UA server redundancy and subscription transfer
- DDS ownership, liveliness, and deadline QoS for redundant publishers
- Raft consensus, leader election, and fencing tokens
- Hot-standby controller design and bumpless transfer
- Redundant time synchronization: BMCA, holdover, multi-domain PTP
- Wireless roaming, dual-radio, and 5G redundant transmission for mobile robots
- Reliability modeling: Markov models, fault trees, common-cause analysis
- Fault-injection and chaos testing for cyber-physical systems
- Functional safety communication: black channel and safety protocols