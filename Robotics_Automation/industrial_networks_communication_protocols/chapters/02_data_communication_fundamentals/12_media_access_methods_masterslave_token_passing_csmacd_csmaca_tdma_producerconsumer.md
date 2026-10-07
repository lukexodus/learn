## Media Access Methods (Master-Slave, Token Passing, CSMA/CD, CSMA/CA, TDMA, Producer-Consumer)


### Overview

A **media access method** (also called a medium access control or MAC method) is the set of rules that determines which node may transmit on a shared communication medium, and when. Without such rules, simultaneous transmissions collide and corrupt each other. In the OSI model, media access control is the responsibility of the **data link layer**, specifically its MAC sublayer.

In industrial networks, the choice of access method largely determines whether the network is **deterministic** (guaranteed maximum delivery time), how efficiently bandwidth is used, and how the network behaves under load or fault.

**Key Points**

- Access methods fall into two broad families: **controlled (deterministic) access**, where transmission rights are explicitly granted (master-slave, token passing, TDMA), and **contention-based access**, where nodes compete for the medium (CSMA/CD, CSMA/CA).
- **Producer-consumer** is a data-distribution model layered above the MAC that changes *who receives* data and *how it is addressed*, rather than a pure arbitration scheme.
- Determinism, jitter, bandwidth efficiency, and fault behavior differ significantly among the methods.
- Modern switched full-duplex Ethernet removes collisions entirely, so CSMA/CD is largely historical in current industrial installations, while CSMA/CA remains relevant in wireless links.

### Key Terminology

| Term | Definition |
| --- | --- |
| Shared medium | A single physical channel used by multiple nodes |
| Collision | Two or more simultaneous transmissions that corrupt each other |
| Determinism | Ability to guarantee an upper bound on message delivery time |
| Jitter | Variation in delivery latency between successive messages |
| Latency | Time from message ready-to-send to complete reception |
| Slot | A fixed time interval assigned for transmission |
| Cycle time | The period over which all scheduled transmissions repeat |
| Arbitration | The process of deciding which node gains the medium |
| Backoff | A randomized waiting period before retransmission |
| Contention window | The range from which a random backoff value is chosen |

### Classification of Access Methods

```mermaid
flowchart TD
    A[Media Access Methods] --> B[Controlled Access]
    A --> C[Contention-Based Access]
    A --> D[Data Distribution Model]
    B --> B1[Master-Slave / Polling]
    B --> B2[Token Passing]
    B --> B3[TDMA]
    C --> C1[CSMA/CD]
    C --> C2[CSMA/CA]
    C --> C3[CSMA/CR - bitwise arbitration]
    D --> D1[Producer-Consumer]
```

### Master-Slave (Polling)

#### Description

One node, the **master**, controls all communication. Slaves transmit only when addressed by the master. The master initiates every transaction, so no collisions occur.

#### Operation

1. The master sends a request addressed to a specific slave (or a broadcast).
2. The addressed slave processes the request and returns a response.
3. The master proceeds to the next slave in its polling list.

```mermaid
sequenceDiagram
    participant M as Master
    participant S1 as Slave 1
    participant S2 as Slave 2
    participant S3 as Slave 3
    M->>S1: Request
    S1-->>M: Response
    M->>S2: Request
    S2-->>M: Response
    M->>S3: Request
    S3-->>M: Response
    Note over M: Cycle repeats
```

#### Polling Cycle Time

For $N$ slaves, if each transaction takes request time $t_{req,i}$, slave turnaround time $t_{ta,i}$, and response time $t_{resp,i}$, the polling cycle time is approximately:

$$T_{cycle} = \sum_{i=1}^{N} \left( t_{req,i} + t_{ta,i} + t_{resp,i} \right)$$

This bound is what makes polling deterministic: the worst-case time before a given slave is served again is bounded by $T_{cycle}$ (assuming no retries and no slave failures).

#### Variants

- **Single master**: Modbus RTU/ASCII, PROFIBUS DP (one class 1 master), HART (primary master).
- **Multi-master with master-slave per master**: PROFIBUS DP with several masters combines master-slave polling with token passing among masters.
- **Cyclic + acyclic**: PROFIBUS DP performs cyclic I/O polling and inserts acyclic parameter requests in reserved time.

#### Advantages

- Simple to implement and to analyze.
- Deterministic and collision-free.
- Low cost on slave devices (slaves need no arbitration logic).

#### Disadvantages

- The master is a single point of failure.
- Slaves cannot send urgent data spontaneously; event latency depends on the polling cycle.
- Polling wastes bandwidth on slaves with no new data.
- Slave-to-slave communication must be relayed through the master.
- Cycle time grows linearly with slave count.

**Example**

A Modbus RTU master reads holding registers from three slave drives:

```plaintext
Master -> Slave 1: [01][03][00 00][00 02][CRC]     (Read 2 registers)
Slave 1 -> Master: [01][03][04][data x4][CRC]
Master -> Slave 2: [02][03][00 00][00 02][CRC]
Slave 2 -> Master: [02][03][04][data x4][CRC]
...
```

Each frame begins with the slave address, followed by the function code, data, and a CRC (per the Modbus specification).

### Token Passing

#### Description

A special frame called a **token** circulates among nodes. Only the node currently holding the token may transmit. When it finishes (or its **token holding time** expires), it passes the token to the next node in a defined order. No collisions occur because only one node transmits at a time.

#### Logical Ring

Token passing requires a defined successor for every node, forming a **logical ring** that may run over a physical bus, star, or ring. Nodes maintain a list of predecessor and successor addresses. Protocols must handle:

- **Token loss**: detected by a timeout; a node regenerates the token.
- **Duplicate tokens**: detected and resolved to restore a single token.
- **Ring maintenance**: adding new nodes (gap update) and removing failed nodes.

```mermaid
flowchart LR
    N1((Node 1)) -- token --> N2((Node 2))
    N2 -- token --> N3((Node 3))
    N3 -- token --> N4((Node 4))
    N4 -- token --> N1
```

#### Timing Behavior

If a token circulates among $N$ nodes and each node may hold the token for at most $T_{hold}$, the worst-case token rotation time is:

$$T_{rot,max} = N \cdot T_{hold} + T_{token\_pass}$$

where $T_{token\_pass}$ represents the cumulative token transfer overhead across the ring. This bounded rotation time is the source of token passing's determinism.

In PROFIBUS, a **target token rotation time** ($T_{TR}$) is configured. A master that receives the token early may use the surplus time for lower-priority (acyclic) traffic; a master that receives it late may send only high-priority messages.

#### Advantages

- Deterministic with a bounded, calculable worst-case access delay.
- Fair access; no starvation.
- Efficient at high load (no collision losses, unlike CSMA/CD).
- Supports peer-to-peer communication among token holders.

#### Disadvantages

- Overhead when the network is lightly loaded (nodes wait for the token even with nothing to send).
- Token loss or a failed node complicates recovery.
- Ring management adds protocol complexity.
- Latency increases with node count.

#### Industrial and Legacy Uses

PROFIBUS (token passing among masters), IEEE 802.4 Token Bus (historical, used in MAP), IEEE 802.5 Token Ring (historical, office LANs), FDDI, and ControlNet (which uses a related scheduled-token concept, CTDMA, discussed below).

**Example**

Three PROFIBUS masters (A, B, C) share a bus. Master A holds the token, polls its own slaves cyclically, then passes the token to B. B does likewise and passes it to C. C passes it back to A, completing one rotation.

### CSMA/CD (Carrier Sense Multiple Access with Collision Detection)

#### Description

CSMA/CD is the classic shared-medium Ethernet method (IEEE 802.3). Nodes listen before transmitting and monitor during transmission to detect collisions.

#### Operation

1. **Carrier sense**: the node listens; if the medium is busy, it waits until it becomes idle.
2. **Transmit**: when idle, the node begins transmitting while continuing to listen.
3. **Collision detection**: if another node transmits simultaneously, the node detects the abnormal signal condition.
4. **Jam signal**: the detecting node sends a brief jam signal so all nodes recognize the collision.
5. **Backoff**: each colliding node waits a random time using **truncated binary exponential backoff** and retries, up to a maximum number of attempts (16 in IEEE 802.3) before reporting failure.

```mermaid
flowchart TD
    A[Frame ready] --> B{Medium idle?}
    B -- No --> B
    B -- Yes --> C[Transmit and listen]
    C --> D{Collision detected?}
    D -- No --> E[Transmission complete]
    D -- Yes --> F[Send jam signal]
    F --> G{Attempts exceeded?}
    G -- Yes --> H[Abort, report error]
    G -- No --> I[Random backoff]
    I --> B
```

#### Backoff Algorithm

After the $n$-th collision, the node chooses a random integer $k$ uniformly from:

$$k \in \{0, 1, 2, \dots, 2^{m} - 1\}, \quad m = \min(n, 10)$$

and waits $k$ slot times before retrying, where one slot time is 512 bit times for 10/100 Mbps Ethernet (per IEEE 802.3).

#### Minimum Frame Size and Collision Domain

For collisions to be detected, a sender must still be transmitting when the collision signal returns. This imposes the constraint:

$$T_{frame,min} \geq 2 \cdot T_{prop,max}$$

where $T_{prop,max}$ is the maximum one-way propagation delay across the collision domain. This is why classic Ethernet defines a 64-byte minimum frame and limits the maximum network diameter.

#### Non-Determinism

Collisions and random backoff mean that delivery time has no hard upper bound under load: a frame can, in principle, suffer up to 16 attempts before being dropped. This made shared-medium Ethernet unsuitable for hard real-time control in the early days of industrial Ethernet adoption.

#### Relevance Today

- **Switched full-duplex Ethernet** gives each link a dedicated transmit and receive path, so collisions do not occur and CSMA/CD is effectively disabled (auto-negotiation in full-duplex mode).
- CSMA/CD remains relevant for legacy half-duplex segments, hubs, and certain multidrop Ethernet variants (such as 10BASE-T1S, which the IEEE 802.3cg standard specifies for multidrop use with PLCA, physical layer collision avoidance, to improve determinism; verify details against the standard).

#### Advantages

- Simple, fully distributed, no central controller.
- Excellent efficiency at low to moderate load.
- Nodes can be added or removed without reconfiguring the ring or schedule.

#### Disadvantages

- Non-deterministic under load.
- Efficiency collapses under heavy load due to collisions.
- Limited by collision-domain diameter constraints.

### CSMA/CA (Carrier Sense Multiple Access with Collision Avoidance)

#### Description

CSMA/CA is used where collisions **cannot be reliably detected** by the transmitting node, most notably in wireless networks, where a node cannot listen while transmitting on the same channel. Instead of detecting collisions, the protocol tries to **avoid** them and uses acknowledgments to detect losses.

#### Operation (IEEE 802.11 Distributed Coordination Function)

1. The node senses the channel; if idle for a **DIFS** (DCF Interframe Space) period, it may transmit.
2. If busy, the node waits until idle, then defers for DIFS plus a **random backoff** counter drawn from the contention window.
3. The backoff counter decrements only while the channel is idle; when it reaches zero, the node transmits.
4. The receiver sends an **ACK** after a **SIFS** (Short Interframe Space); no ACK implies a collision or loss, so the sender doubles its contention window and retries.
5. Optionally, **RTS/CTS** (Request to Send / Clear to Send) exchange reserves the medium and mitigates the **hidden node problem**.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    participant O as Other Nodes
    S->>R: RTS
    R-->>S: CTS
    Note over O: Hear CTS, set NAV and defer
    S->>R: Data
    R-->>S: ACK
```

#### Hidden Node Problem

Two nodes may both be within range of a receiver but out of range of each other, so neither senses the other's transmission and both transmit simultaneously, colliding at the receiver. RTS/CTS combined with the **Network Allocation Vector (NAV)** (a virtual carrier-sense timer) reduces this.

#### CSMA/CR (Bitwise Arbitration) - Related Variant

CAN uses **CSMA/CR (Collision Resolution)** or non-destructive bitwise arbitration, sometimes described as CSMA/CA in older literature (note the terminology differs between sources). Nodes transmit an identifier bit by bit; a dominant bit (0) overrides a recessive bit (1) on the bus, and a node that sends recessive but reads dominant stops transmitting. The lowest identifier value wins arbitration without destroying the winning frame. This gives priority-based, deterministic access for the highest-priority message.

```plaintext
Node A ID: 0 1 1 0 0 1 ...  (11-bit ID)
Node B ID: 0 1 0 1 1 1 ...
                 ^ B sends dominant (0), A sends recessive (1)
                 A detects mismatch and backs off; B continues.
```

#### Advantages

- Works where collision detection is impossible (wireless).
- Simple and distributed; no central scheduler needed (in DCF mode).
- CSMA/CR (CAN) provides deterministic behavior for the highest-priority traffic.

#### Disadvantages

- Overhead from interframe spaces, backoff, and ACKs reduces throughput.
- Non-deterministic in 802.11 DCF mode; latency and jitter vary with load.
- Hidden and exposed node problems in wireless deployments.
- CAN's lower-priority messages can be delayed indefinitely under sustained high-priority load.

#### Typical Industrial Uses

Wi-Fi (IEEE 802.11) for mobile equipment, AGVs, and tablets; CAN, CANopen, and DeviceNet for bitwise arbitration on wired buses; some IEEE 802.15.4-based systems use CSMA/CA in contention periods (for example, in some ZigBee configurations).

### TDMA (Time Division Multiple Access)

#### Description

The time axis is divided into repeating **cycles**, each subdivided into fixed **slots**. Each node is assigned one or more slots and may transmit only during its own slot. A common time reference (clock synchronization) is essential.

```mermaid
gantt
    title TDMA Cycle Structure (one cycle)
    dateFormat  X
    axisFormat %s
    section Slots
    Sync/Beacon   :0, 1
    Node 1        :1, 2
    Node 2        :2, 3
    Node 3        :3, 4
    Node 4        :4, 5
    Acyclic/Free  :5, 7
```

#### Key Design Elements

- **Time synchronization**: a master or beacon distributes a common reference. Clock drift must remain smaller than the **guard time** placed between slots.
- **Slot allocation**: static (fixed at configuration) or dynamic (negotiated by a scheduler).
- **Guard time**: a small gap between slots to absorb propagation delays and synchronization error.

#### Cycle Time and Utilization

For $N$ slots, each of duration $T_{slot}$ with guard time $T_{guard}$, the cycle time is:

$$T_{cycle} = N \cdot (T_{slot} + T_{guard})$$

The channel utilization for payload transmission can be approximated as:

$$\eta = \frac{N \cdot T_{payload}}{T_{cycle}}$$

where $T_{payload}$ is the useful data time within each slot. Guard times, synchronization frames, and slot headers reduce $\eta$.

#### Industrial Implementations

| Technology | TDMA Characteristics |
| --- | --- |
| **PROFINET IRT** | Divides the communication cycle into a reserved isochronous (real-time) phase and an open phase for standard TCP/IP traffic; requires hardware support and scheduled transmission times |
| **SERCOS III** | Fixed cycle with a real-time channel and an IP channel; master controls timing |
| **ControlNet** | Uses CTDMA (Concurrent Time Domain Multiple Access) with a Network Update Time (NUT) split into scheduled, unscheduled, and guardband periods |
| **WirelessHART** | TDMA slots of 10 ms with channel hopping (TSCH-style), providing deterministic scheduling and interference resilience |
| **ISA100.11a** | Time-slotted operation with channel hopping and support for flexible slot durations |
| **TTEthernet / Time-Sensitive Networking (IEEE 802.1Qbv)** | Time-aware shaper opens and closes gates on a fixed schedule for scheduled traffic |
| **FlexRay** | Automotive; static segment (TDMA) plus dynamic segment (minislotting) |

[Details of slot durations and cycle limits vary by standard version and hardware; verify against the specific specification.]

#### Advantages

- Highly deterministic with very low jitter.
- No collisions and no arbitration overhead during operation.
- Predictable bandwidth allocation per node.
- Well suited to motion control and synchronized I/O.

#### Disadvantages

- Requires precise time synchronization.
- Unused slots waste bandwidth (static allocation is inefficient for bursty traffic).
- Less flexible; adding nodes often requires reconfiguring the schedule.
- Failure of the synchronization master can disrupt the whole network unless a backup is provided.

**Example**

A four-node TDMA network with a 1 ms cycle: 100 µs sync frame, four 200 µs node slots (including guard time), and the remaining 100 µs reserved for acyclic messages. Node 2 always transmits from 300 µs to 500 µs of each cycle, giving predictable, jitter-free access.

### Producer-Consumer

#### Description

The **producer-consumer** model (also called the **publisher-subscriber** model) is a data-distribution paradigm in which a data source (the **producer**) transmits data identified by a **connection or message identifier**, rather than by the address of a specific destination. Any number of nodes (**consumers**) that are configured to accept that identifier receive and use the data simultaneously. It contrasts with the **source-destination** (client-server) model, where every transfer is addressed to one specific node.

```mermaid
flowchart LR
    P[Producer<br/>Encoder value ID=0x101] --> BUS{{Network}}
    BUS --> C1[Consumer 1<br/>Drive]
    BUS --> C2[Consumer 2<br/>PLC]
    BUS --> C3[Consumer 3<br/>HMI]
```

#### Source-Destination vs. Producer-Consumer

| Aspect | Source-Destination (Master-Slave) | Producer-Consumer |
| --- | --- | --- |
| Addressing | Destination node address | Data identifier (connection ID) |
| One-to-many delivery | Requires multiple messages | Single transmission, many receivers |
| Bandwidth usage | Multiplied per consumer | Constant regardless of consumer count |
| Synchronization | Data arrives at different times | Consumers receive data simultaneously |
| Flexibility | Consumers depend on the requester | Consumers can join without changing the producer |

#### Implementations

- **CIP (Common Industrial Protocol)**, used by **EtherNet/IP, DeviceNet, and ControlNet**: connections are established between producers and consumers; **implicit (I/O) messaging** uses producer-consumer connections, commonly over UDP with multicast on EtherNet/IP, while **explicit messaging** uses request-response.
- **Foundation Fieldbus HSE and H1**: the **publisher-subscriber** model distributes process variables via a link active scheduler (H1 pairs scheduled publisher-subscriber with client-server for other traffic).
- **CAN and CANopen**: message-oriented addressing by identifier, where **PDOs (Process Data Objects)** are broadcast by producers and consumed by any node configured to receive that COB-ID.
- **OPC UA PubSub** and **MQTT** (Industrial IoT): broker-based or broker-less publish-subscribe variants; MQTT uses topics and a broker rather than direct multicast.
- **DDS (Data Distribution Service)**: data-centric publish-subscribe with QoS policies, used in some industrial and robotics systems.

#### Relationship to Media Access

Producer-consumer is **not itself a MAC arbitration method**. It operates above medium arbitration and is combined with an underlying access scheme:

- In **DeviceNet**, producer-consumer messages are sent on a CAN bus, which uses CSMA/CR arbitration to gain medium access.
- In **ControlNet**, producer-consumer messages are sent within scheduled slots using CTDMA.
- In **EtherNet/IP**, producer-consumer traffic uses switched Ethernet (full-duplex, collision-free) with multicast filtering (such as IGMP snooping) to limit unnecessary flooding.
- In **Foundation Fieldbus H1**, a **Link Active Scheduler** grants the right to publish using compel-data messages, a form of scheduled control.

#### Multicast Considerations on Ethernet

Producer-consumer over Ethernet typically uses **multicast** addressing. Without controls, a switch floods multicast frames to all ports. **IGMP snooping** and IGMP querier configuration allow the switch to forward multicast traffic only to ports with subscribed consumers. Misconfigured multicast can degrade determinism and consume bandwidth on unrelated ports. [Behavior varies by switch vendor and configuration.]

#### Bandwidth Comparison

For one data producer and $C$ consumers, with message size $S$ bytes and update rate $f$ per second:

- **Source-destination** (unicast per consumer): $B_{SD} = C \cdot S \cdot f$
- **Producer-consumer** (single multicast/broadcast): $B_{PC} = S \cdot f$

The saving grows linearly with the number of consumers, which is significant for data such as a shared encoder position or process value.

#### Advantages

- Efficient bandwidth use for one-to-many distribution.
- Time-coherent data across consumers (all receive the same sample).
- Easy to add consumers without changing the producer.
- Reduced network traffic compared with repeated unicast polling.

#### Disadvantages

- Requires connection or subscription configuration.
- Multicast handling must be managed on Ethernet networks.
- Reliability mechanisms (ACKs, retransmissions) are harder for one-to-many delivery, so implicit messaging often tolerates loss and uses **connection timeouts and sequence counts** to detect it.
- Diagnostics require tracking connection relationships rather than simple addresses.

**Example**

In EtherNet/IP, a remote I/O module (producer) publishes its input data every 10 ms using a multicast Class 1 connection. The PLC and an HMI both consume the same data stream. The I/O module sends one packet per interval; both consumers receive it, and each monitors a connection timeout (a multiple of the update rate) to detect loss.

### Determinism and Performance Comparison

| Method | Determinism | Jitter | Efficiency (Light Load) | Efficiency (Heavy Load) | Fault Sensitivity |
| --- | --- | --- | --- | --- | --- |
| Master-Slave | High (bounded polling cycle) | Low to moderate | Moderate (polls idle slaves) | Good | Master failure halts network |
| Token Passing | High (bounded rotation time) | Moderate | Lower (token overhead) | High | Token loss requires recovery |
| CSMA/CD | Low (probabilistic) | High under load | High | Poor (collisions) | Robust (no central point) |
| CSMA/CA (802.11 DCF) | Low | High | Moderate | Moderate | Robust; hidden nodes an issue |
| CSMA/CR (CAN) | High for top-priority frames | Low for high priority | High | Good | Low-priority starvation possible |
| TDMA | Very high | Very low | Lower (idle slots wasted) | High | Sync loss disrupts cycle |
| Producer-Consumer | Depends on the underlying MAC | Depends on the underlying MAC | High (multicast) | High | Depends on configuration |

### Protocol-to-Access-Method Mapping

| Protocol / Technology | Primary Access Method(s) |
| --- | --- |
| Modbus RTU / ASCII | Master-slave (polling) |
| Modbus TCP | Client-server over switched Ethernet |
| PROFIBUS DP / PA | Token passing among masters + master-slave to slaves |
| CAN / CANopen / DeviceNet | CSMA/CR (bitwise arbitration); producer-consumer/PDO |
| ControlNet | CTDMA (scheduled) with producer-consumer |
| EtherNet/IP | Switched full-duplex Ethernet; producer-consumer (CIP) |
| PROFINET RT / IRT | Switched Ethernet; IRT uses time-scheduled (TDMA-like) phases |
| EtherCAT | Master-controlled summation frame (master-slave with on-the-fly processing) |
| SERCOS III | TDMA-style cycle with master control |
| Foundation Fieldbus H1 | Link Active Scheduler (scheduled + token) with publisher-subscriber |
| WirelessHART | TDMA with channel hopping |
| Wi-Fi (802.11) | CSMA/CA (DCF), optionally polled or scheduled modes |
| Classic 10BASE5 / 10BASE2 / hub-based Ethernet | CSMA/CD |

### Selection Guidelines

1. **Hard real-time motion control**: choose TDMA-scheduled or master-controlled summation-frame methods (PROFINET IRT, EtherCAT, SERCOS III, TSN).
2. **Simple, low-cost, low-speed control**: master-slave polling (Modbus RTU) is often sufficient.
3. **Multiple masters needing fair access**: token passing (PROFIBUS) provides bounded access delay.
4. **Priority-driven event traffic on a bus**: CSMA/CR (CAN-based protocols).
5. **Mobile or wireless equipment**: CSMA/CA (Wi-Fi) for flexibility, or TDMA/channel-hopping (WirelessHART, ISA100.11a) for reliable process instrumentation.
6. **Shared data with many consumers**: producer-consumer with multicast, ensuring IGMP snooping is configured.
7. **General plant Ethernet**: switched full-duplex Ethernet, where CSMA/CD is inactive and QoS or TSN provide the determinism needed.

### Common Pitfalls

- **Assuming Ethernet is always non-deterministic**: switched full-duplex networks with proper design, QoS, and scheduling can deliver bounded latencies; the non-determinism belongs to shared half-duplex CSMA/CD.
- **Confusing CSMA/CA with CSMA/CR**: 802.11 uses randomized backoff with ACKs; CAN uses non-destructive bitwise arbitration. The names are similar, but the mechanisms differ.
- **Ignoring polling-cycle growth**: adding slaves to a master-slave network increases every slave's update time.
- **Poorly tuned token rotation time** in PROFIBUS, causing missed real-time deadlines or starved acyclic traffic.
- **Insufficient guard time or clock accuracy** in TDMA systems, leading to slot overlap.
- **Unmanaged multicast** in producer-consumer networks, flooding all ports and saturating uplinks.
- **Treating producer-consumer as a MAC method**: it defines data distribution semantics, not medium arbitration.
- **Mixing time-critical and best-effort traffic** without prioritization or scheduling.

**Conclusion**

Media access methods trade off determinism, efficiency, flexibility, and fault tolerance. Controlled methods (master-slave, token passing, TDMA) deliver predictable timing by explicitly scheduling who transmits when, while contention methods (CSMA/CD, CSMA/CA) offer simple, distributed operation at the cost of probabilistic timing. Producer-consumer complements these by making data distribution efficient and time-coherent. Real industrial protocols usually combine a MAC method with a data-distribution model, so understanding each layer separately is essential for design and troubleshooting.

**Related Topics**

- Data link layer framing, addressing, and error detection (CRC)
- CAN bus arbitration, bit timing, and error handling
- PROFIBUS token rotation timing ($T_{TR}$) and bus parameters
- IEEE 802.3 Ethernet full-duplex operation, auto-negotiation, and half-duplex legacy
- IEEE 802.11 DCF, PCF/HCF, and QoS extensions
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1AS, 802.1CB)
- Clock synchronization: IEEE 1588 Precision Time Protocol (PTP)
- CIP connection management: implicit vs. explicit messaging
- IGMP snooping and multicast management in industrial switches
- OPC UA PubSub and MQTT for Industrial IoT data distribution
- Real-time performance metrics: latency, jitter, and cycle time analysis