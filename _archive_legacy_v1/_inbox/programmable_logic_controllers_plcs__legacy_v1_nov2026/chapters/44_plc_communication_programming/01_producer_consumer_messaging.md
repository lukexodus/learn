## Producer Consumer Messaging


### Overview

**Producer/consumer messaging** is a communication model in which a data source (the **producer**) transmits data once onto a network, identified by a connection or tag identifier rather than by a destination address, and any number of interested nodes (the **consumers**) can receive that same transmission simultaneously. The producer does not need to know who is listening, and consumers do not poll the producer.

This contrasts with the classic **source/destination (master/slave, client/server, polled)** model, in which each data transfer is an individual request from one node to one specific node, so delivering the same data to several nodes requires several separate transactions.

In PLC systems the model is best known from **EtherNet/IP and the Common Industrial Protocol (CIP)**, where it underlies **produced/consumed tags** between Logix-family controllers, **implicit I/O messaging** between scanners and adapters, and multicast data distribution. Comparable publish/subscribe ideas appear in PROFINET (cyclic provider/consumer relations), OPC UA PubSub, and MQTT, although each has different mechanics. Behavior, limits, and terminology vary by protocol version, vendor, and product, so verify details against the relevant specification and device documentation.

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| **Producer** | A node that sends a data block onto the network, tagged with an identifier. |
| **Consumer** | A node that receives and uses a produced data block. |
| **Connection** | A logical relationship, established before data flows, that reserves resources and defines the identifiers, size, rate, and timeout of a data exchange. |
| **Connection ID (CID)** | A 32-bit identifier carried in CIP I/O data packets, which tells a receiver which connection the data belongs to. |
| **Implicit messaging** | Time-critical, cyclic I/O data exchange over UDP, where the meaning of the data is defined in advance by the connection configuration (the packet carries little or no protocol overhead describing it). Also called I/O messaging. |
| **Explicit messaging** | On-demand request/response messaging over TCP (or UDP) in which each message carries a service code and object path, used for configuration, diagnostics, and acyclic reads/writes. |
| **RPI (Requested Packet Interval)** | The period at which a connection's data is produced, requested by the originator. The actual rate is the **API (Actual Packet Interval)** that the target accepts. |
| **Multicast** | A one-to-many IP delivery method in which a packet addressed to a group address is delivered to all group members. |
| **Unicast** | A one-to-one IP delivery. |
| **Scanner / Originator** | The node that opens a connection (for example, a PLC acting as I/O master). |
| **Adapter / Target** | The node that receives the connection request (for example, a remote I/O block). |

### Conceptual Model

#### Source/Destination Versus Producer/Consumer

```mermaid
flowchart LR
    subgraph SD["Source/destination (polled) model"]
        M["Master"] -->|"Request 1"| S1["Node 1"]
        M -->|"Request 2"| S2["Node 2"]
        M -->|"Request 3"| S3["Node 3"]
        S1 -->|"Response 1"| M
        S2 -->|"Response 2"| M
        S3 -->|"Response 3"| M
    end
    subgraph PC["Producer/consumer model"]
        P["Producer"] ==>|"One multicast transmission"| N["Network"]
        N -.-> C1["Consumer 1"]
        N -.-> C2["Consumer 2"]
        N -.-> C3["Consumer 3"]
    end
```

In the source/destination model, distributing one value to three nodes costs six frames (three requests and three responses). In the producer/consumer model, it costs one frame, independent of the number of consumers (when multicast is used).

#### Key Properties

- **One-to-many efficiency:** The producer transmits once, which reduces network traffic and controller processing load.
- **Time coherence:** All consumers receive the same data at (approximately) the same moment, which is valuable for synchronized operation across machines.
- **Decoupling:** Producers do not track consumers, so consumers can be added without changing the producer. [Inference: for connected CIP implementations, adding a consumer still requires that consumer to establish its own connection to the producer, as described below.]
- **Connected delivery with supervision:** Connections use a timeout (a multiple of the RPI), allowing consumers to detect that a producer has stopped.
- **Data is not acknowledged per packet** in implicit messaging. Detection of loss relies on timeouts and sequence counters.

### Producer/Consumer in EtherNet/IP and CIP

#### Protocol Layers

| Layer | Content |
| --- | --- |
| Application | CIP objects, services, and the Connection Manager |
| Encapsulation | EtherNet/IP encapsulation header (carries commands such as RegisterSession, SendRRData, SendUnitData) |
| Transport | TCP port 44818 for explicit messaging, UDP port 2222 for implicit I/O data, and UDP 44818 for some discovery/explicit traffic |
| Network | IP (unicast or multicast) |
| Data link / physical | Ethernet (IEEE 802.3) |

The ports above are standard assignments. Verify the behavior of specific devices and firewalls.

#### Connection Establishment

Producers and consumers do not simply broadcast. A **CIP connection** is first established using the **Forward_Open** service sent (over explicit messaging on TCP) to the Connection Manager object of the target. The Forward_Open carries, among other parameters:

- The **O→T (originator to target)** and **T→O (target to originator)** connection parameters, each including a connection size, a transport type (point-to-point or multicast), and a priority.
- The **RPI** for each direction.
- The **timeout multiplier**, which sets the connection timeout as a multiple of the RPI.
- The **connection path**, which identifies the target assembly or object instances.
- Connection serial number, originator vendor ID, and originator serial number, which together uniquely identify the connection.

The target's reply (the Forward_Open response) returns the **connection IDs** and the accepted **API** for each direction.

```mermaid
sequenceDiagram
    participant O as Originator (PLC scanner)
    participant T as Target (adapter)
    O->>T: TCP 44818: RegisterSession
    T-->>O: Session handle
    O->>T: SendRRData with Forward_Open (RPI, sizes, path, transport types)
    T-->>O: Forward_Open response (connection IDs, API)
    loop Every RPI
        O->>T: UDP 2222: Output data (O to T connection)
        T-->>O: UDP 2222: Input data (T to O connection, unicast or multicast)
    end
    Note over O,T: Each side monitors the other with a connection timeout
    O->>T: Forward_Close (or timeout)
```

#### Transport Classes and Packet Content

CIP I/O connections commonly use **Transport Class 1** (with a 16-bit sequence count) for data exchange without acknowledgment, or **Class 0** (no sequence count) in some applications. A typical I/O data packet carries:

- The **Connection ID** in the Sequenced Address Item (so the receiver can match it to a connection).
- A **sequence number** (so duplicates or out-of-order packets can be detected).
- Optionally a **Run/Idle header** (a 32-bit field in the O→T direction that tells an adapter whether the scanner is in Run mode or Program/Idle mode).
- The **application data** (the assembly content).

The packet does not describe the data format. Both sides agree on it at connection time, which keeps the packets short and the processing fast.

#### Multicast and Unicast Transport

For the T→O direction, a connection can be:

| Mode | Behavior |
| --- | --- |
| **Point-to-point (unicast)** | The data is sent to the originator's IP address only. |
| **Multicast** | The data is sent to a multicast group address, so any node that joins the group and has a valid connection can consume it. |

In a multicast arrangement, the first originator opens a connection that the target produces as multicast. Subsequent consumers (**listen-only connections**, or additional originators that request the same multicast connection) attach to the same data stream. The target address comes from the CIP **TCP/IP Interface object**, which defines the multicast address range allocation algorithm (an address derived from the device's IP address, in the 239.192.x.x range by default). [Inference: specifics of address assignment are vendor-dependent when manually configured.]

**Important network implications:**

- Layer 2 switches flood unknown multicast traffic to all ports by default. Unmanaged switches therefore broadcast multicast I/O to every device, which can overload low-capability devices and reduce performance.
- **IGMP snooping** (with an **IGMP querier** on the network) limits multicast forwarding to the ports that have joined the group. This is a standard design practice for EtherNet/IP networks that use multicast.
- The IP **TTL** for CIP multicast defaults to 1 in many implementations, which keeps the traffic within the local subnet unless the configuration is changed. Verify with the device.
- Using unicast for connections that only have a single consumer avoids multicast issues at the cost of losing the one-to-many efficiency.

#### Listen-Only and Input-Only Connections

| Connection type | Purpose |
| --- | --- |
| **Exclusive owner** | The full bidirectional I/O connection. Only one originator can own a given set of outputs. |
| **Input only** | A connection that consumes the input data without sending outputs, and does not control the device. The adapter's inputs are produced even if no other controller is present. |
| **Listen only** | A connection that consumes input data only while an owner connection exists (it depends on another connection). It requires a multicast T→O transport. |

These types allow additional controllers or monitoring devices to consume the data produced by a remote I/O adapter without contending for control.

### Produced and Consumed Tags (Logix Controller-to-Controller)

In Rockwell Automation Logix 5000 controllers, producer/consumer messaging is exposed as **produced tags** and **consumed tags**, which give a very simple programming model for controller-to-controller data exchange without writing message instructions.

#### Concept

- A **produced tag** is a controller-scoped tag that the controller makes available to other controllers on the network, via a configured **number of allowable consumers**.
- A **consumed tag** is a controller-scoped tag in a consuming controller that mirrors a produced tag in a remote controller. It specifies the **producer controller**, the **remote tag name**, the **RPI**, and optionally the **connection options**.
- The data types of the produced tag and the consumed tag must match exactly (same structure, same element sizes).
- The tags are **controller-scoped** and must use a user-defined type (UDT) or an array/base type. Many versions restrict produced and consumed tags to specific data types (BOOL, SINT, INT, DINT, REAL, arrays of those, and UDTs built from those). Some data types (for example, STRING in certain versions, and certain system structures) are not permitted. Verify against the programming software documentation.

```mermaid
flowchart LR
    subgraph PC1["Controller A (producer)"]
        PT["Produced tag: Line1_Status (UDT)"]
    end
    subgraph PC2["Controller B (consumer)"]
        CT1["Consumed tag: A_Line1_Status"]
    end
    subgraph PC3["Controller C (consumer)"]
        CT2["Consumed tag: A_Line1_Status"]
    end
    PT ==>|"Produced at RPI (multicast)"| CT1
    PT ==>|"Produced at RPI (multicast)"| CT2
```

#### Configuration Steps (General Approach)

The exact menus differ by software version (for example, Studio 5000 Logix Designer), so this is a general outline.

1. **Add the controllers to the I/O configuration** of each project. The producer's project must list each consumer controller (as a module in its I/O tree), and each consumer's project must list the producer controller.
2. **Create the produced tag** in the producer: Edit tag properties, set **Type** to *Produced*, and set the **Connection** option for the maximum number of consumers.
3. **Create the consumed tag** in each consumer: set **Type** to *Consumed*, select the **producer controller**, enter the **remote tag name** (and optionally the **RPI**), using an identical data type.
4. **Download** to all controllers.
5. **Verify** connection status and data in each controller. Confirm that the consumed tag's **ConnectionFaulted** member (in the connection status structure) is 0 and the data changes as expected.

#### Connection Count and Capacity

Each consumed tag opens a connection (or shares one, depending on how the connection to the producer is arranged), and controllers and communication modules have **limited connection counts**. Check the controller's and communication module's specifications, because produced/consumed tags, I/O modules, and message instructions all draw from the same pool. Combining multiple related items into a single UDT (a **structure**) reduces the number of tags and connections required. [Inference: whether multiple consumed tags to the same producer share one underlying connection depends on the platform and version.]

#### Data Size Limits

Produced and consumed tag sizes are limited. As a typical figure, the maximum size is around 500 bytes for a standard (non-large) connection. Larger connection sizes (around 4000 bytes) are possible with Large Forward Open support on supporting hardware, firmware, and network modules. Verify exact limits in the product manuals.

#### Status and Fault Handling

Each consumed tag has an associated connection status structure (for example, `<tagname>.ConnectionFaulted`, `<tagname>.RunMode`, `<tagname>.ConnectionStatus`), which should be monitored to distinguish **fresh data from stale data**. If the producer stops, the consumer retains the last value in the tag and sets the fault bit only after the timeout expires.

**Example: Structured Text monitoring a consumed tag**

The tag and member names below are illustrative. Actual status member names and availability vary by platform and software version.

```pascal
// Consumed tag: A_Line1_Status (UDT with .Running, .Speed, .FaultCode)
// Associated connection status: A_Line1_Status.ConnectionFaulted

IF A_Line1_Status.ConnectionFaulted THEN
    // Data is stale or invalid: use a safe fallback, raise an alarm
    Line1_DataValid := FALSE;
    Line1_Speed_Use := 0.0;
ELSE
    Line1_DataValid := TRUE;
    Line1_Speed_Use := A_Line1_Status.Speed;
END_IF;
```

**Example: Data coherency using a sequence counter**

The producer increments a counter each scan, and the consumer checks that it advances, which detects a stalled producer even when the connection itself still reports healthy (for example, if the producing task stopped running).

```pascal
// Producer side
Produced.Heartbeat := Produced.Heartbeat + 1;   // UINT wraps at 65535
Produced.Speed     := Line1_Speed;
Produced.Running   := Line1_Running;

// Consumer side
IF Consumed.Heartbeat <> LastHeartbeat THEN
    LastHeartbeat := Consumed.Heartbeat;
    HeartbeatTimer.IN := FALSE;
ELSE
    HeartbeatTimer.IN := TRUE;       // TON with PT := T#2S
END_IF;
HeartbeatTimer(PT := T#2S);
ProducerAlive := NOT HeartbeatTimer.Q;
```

### Implicit I/O Messaging Between Scanner and Adapter

The same producer/consumer mechanism underlies ordinary remote I/O. An **adapter** (for example, a distributed I/O block) **produces** its input data (T→O) and **consumes** the scanner's output data (O→T). The scanner **consumes** the inputs and **produces** the outputs.

#### Assemblies

CIP adapters expose their I/O data through **Assembly objects** (class 0x04). Each assembly instance is a defined block of bytes grouping several attributes (for example, inputs from several sensor modules). A connection's path references:

- an **input assembly instance** (data produced by the adapter),
- an **output assembly instance** (data consumed by the adapter), and
- an optional **configuration assembly instance** (data sent with the Forward_Open to set device parameters).

The instance numbers and sizes are defined by the device vendor (see the EDS file or the manual), and must match exactly or the Forward_Open fails.

#### RPI and Timeout

The **timeout** of a connection is:

$$T_{timeout} = RPI \times 2^{(multiplier + 2)}$$

where the encoded **timeout multiplier** field in the Forward_Open is an integer from 0 to 7, giving factors of 4, 8, 16, 32, 64, 128, 256, and 512 times the RPI. [Inference: some vendor tools present the multiplier as a simple number of missed packets rather than the encoded form.]

**Example:** RPI = 20 ms and multiplier = 0 (factor 4) gives a timeout of 80 ms. If four consecutive packets are missed, the connection is declared faulted.

#### Bandwidth Estimation

For a connection exchanging $S$ bytes of payload at period $RPI$, the on-wire frame (Ethernet header, IP, UDP, and CIP overhead included) can be approximated as $S + 42$ bytes of header plus CIP overhead, and further 8 preamble, 4 FCS, and 12 inter-frame gap bytes. A simplified estimate of the bandwidth consumed per connection per direction is:

$$B \approx \frac{8\,(S + H)}{RPI}$$

where $H$ is the total per-packet overhead in bytes (typically around 80–100 bytes for CIP over UDP, including layer 1 and layer 2 overhead). [Inference: the exact overhead depends on whether the Run/Idle header and the sequence number are included and on the Ethernet padding.]

**Example:** 40 connections each carrying 32 bytes every 10 ms, with $H = 90$:

$$B \approx 40 \times \frac{8 \times (32 + 90)}{0.010} = 40 \times 97{,}600 = 3.9\ \text{Mbit/s per direction}$$

This is about 3.9% of a 100 Mbit/s link, but the controller's own port aggregates all of this traffic, and the **packets-per-second (PPS)** rate of the controller's communication interface is often a stricter limit than the bit rate. For this example the controller handles $40 \times 100 = 4000$ packets/s each way (producing and consuming), which must be within the module's rated PPS capacity. Verify this specification in the product literature.

### Timing, Determinism, and Latency

#### RPI Versus Actual Delivery

The RPI sets the **production period**, not the guaranteed delivery time. Delivery time includes:

- the **producer's task or scan timing** (the producer typically samples its data at the RPI boundary and, depending on the platform, may not synchronize to the program scan),
- **network latency** (switch queueing and forwarding),
- the **consumer's processing** (the consumer's own task period reading the consumed data).

For a produced/consumed tag, the worst-case age of the data when used by the consumer's program can be approximated as:

$$T_{age,max} \approx T_{task,P} + RPI + T_{net} + T_{task,C}$$

where $T_{task,P}$ is the interval at which the producer updates the produced tag in its program, $RPI$ is the connection production period, $T_{net}$ is the network transit delay, and $T_{task,C}$ is the consumer's task period for the logic that uses the data. [Inference: this first-order bound assumes asynchronous cycles and no packet loss.]

**Example:** Producer task 20 ms, RPI 20 ms, network 1 ms, consumer task 50 ms gives about $20 + 20 + 1 + 50 = 91$ ms worst-case age. A process requiring 50 ms reaction time cannot be met with this arrangement, regardless of the data rate configuration.

#### Factors That Affect Determinism

| Factor | Effect |
| --- | --- |
| Unmanaged switches with multicast | Multicast flooding increases load and jitter on every port |
| Absent IGMP querier | Group memberships time out, and multicast delivery may stop or flood unpredictably |
| Network load and queueing | Increases latency variation for lower-priority traffic |
| QoS configuration (DSCP/802.1p) | Prioritizes I/O traffic over explicit and other traffic (CIP defines default DSCP values, and support depends on the device and switch) |
| Controller communication module load | High PPS or many connections increases processing delay |
| Time synchronization (CIP Sync / IEEE 1588 PTP) | Allows timestamped data and coordinated actions across controllers |

For applications that need hard synchronization (for example, motion), CIP Sync and CIP Motion add precise time distribution on top of producer/consumer exchange. [Inference: this is a separate, specialized mechanism and has its own configuration requirements.]

### Reliability, Fault Detection, and Fail-Safe Behavior

#### Connection Supervision

- **Timeouts** detect lost producers or consumers. After a timeout, a consumer typically reports a connection fault and may stop the dependent I/O.
- **Sequence numbers** detect duplicated or out-of-order packets, and a consumer can ignore a packet with an older sequence number.
- **Run/Idle flag** lets the consumer know whether the producer is actively running or in program mode, so an adapter can set outputs to a defined state.

#### Behavior on Fault

Define, for every consumer, what happens when data becomes invalid:

| Event | Options |
| --- | --- |
| Producer stops or connection times out | Hold last state, set to zero, or use a configured fail-safe value |
| Producer enters Program mode | Output module "program mode" action (hold or clear), configured per module |
| Network cable pulled | Connection timeout, then the fault action above |
| Consumer restarts | Outputs to initial values until a connection is re-established |

Holding the last value on outputs can be hazardous (for example, a conveyor that keeps running). The safe state belongs in the application risk assessment. Standard (non-safety) producer/consumer data must **not** be used for safety functions. Safety data uses **CIP Safety**, which adds its own CRC, timestamp, connection counters, and timeouts over the same transport (black channel principle).

```mermaid
stateDiagram-v2
    [*] --> Closed
    Closed --> Opening: Forward_Open request
    Opening --> Established: Forward_Open response OK
    Opening --> Closed: Rejected or timeout
    Established --> Established: Data received within timeout
    Established --> Faulted: Timeout expires (no data)
    Faulted --> Opening: Retry or reconnect
    Established --> Closed: Forward_Close
    Faulted --> Closed: Connection removed
```

### Design Patterns and Best Practices

#### Data Grouping

- Group related values in a **single UDT** to ensure they arrive coherently (a single produced tag is transferred as one packet within the size limit, so its members are consistent with each other). Separate tags are separate transfers and may be from different scans. [Inference: guaranteed atomicity depends on the platform. Packets larger than a single packet may be fragmented on some implementations.]
- Keep the produced structure small. Large structures increase bandwidth and processing. Put infrequently changing data in a separate, slower connection or use explicit messaging.
- Include **handshake fields**, a heartbeat, and a status word in every produced structure.

#### Data Quality and Naming

- Use a consistent naming convention that identifies the producer, such as `P_<Source>_<Function>` for produced tags, and `C_<Source>_<Function>` for consumed ones.
- Add a **version or structure ID** field when the UDT may evolve, so consumers can detect mismatches.
- Use fixed-size, explicitly typed fields. Avoid relying on implicit padding, because UDT layout can differ across versions or platforms. [Inference: alignment rules depend on the vendor.]

#### Scaling to Many Consumers

- Use **multicast** with IGMP snooping when many consumers need the same data.
- Verify the producer's **maximum number of consumers** setting. A produced tag that exceeds it will refuse additional connections.
- Plan for the **connection budget** of both producer and consumer controllers.
- Consider an **intermediate data server** (for example, a dedicated controller or a software gateway) to distribute data to many consumers.

#### Choosing Between Mechanisms

| Mechanism | Use when |
| --- | --- |
| **Produced/consumed tags** | Frequent, structured, cyclic exchange between controllers of a compatible platform, with one or a few producers and several consumers |
| **Message (MSG) instruction / explicit messaging** | Occasional, event-driven reads and writes, access to non-produced tags, or to devices on other platforms |
| **Implicit I/O connection with a generic adapter profile** | Cyclic data exchange with a device or controller using assembly instances |
| **OPC UA or MQTT** | Integration with IT systems or multi-vendor environments, where information modeling or cloud connectivity is needed |

### Producer/Consumer Concepts in Other Protocols

| Protocol | Mechanism |
| --- | --- |
| **PROFINET IO** | A cyclic **provider/consumer** relation: IO devices provide input data to an IO controller, and the controller provides outputs. Data is sent in prioritized Ethernet frames (RT) or in scheduled slots (IRT). Established through an **Application Relation (AR)** and **Communication Relations (CR)**. Controller-to-controller exchange uses I-Device or controller coupling. |
| **EtherCAT** | A master-initiated frame circulates through all slaves, each of which reads and writes its portion on the fly (a form of shared-frame distribution rather than a multicast model). |
| **OPC UA PubSub** | A **publisher** sends **DataSetMessages** to a transport (UDP multicast, MQTT broker, or TSN), and **subscribers** receive them. Uses a configured data set definition (metadata) and writer/reader groups. Separate from OPC UA client/server. |
| **MQTT** | Broker-based **publish/subscribe** with topic-based routing. The broker decouples publishers and subscribers. Quality of service levels (0, 1, 2) define delivery guarantees. |
| **Modbus (RTU/TCP)** | Master/slave or client/server request-response. Not producer/consumer. |
| **DNP3 / IEC 60870-5-104** | Controlled station reports by exception to a master (unsolicited responses and events). Not a multicast producer/consumer in the same sense. |
| **IEC 61850 GOOSE** | Publisher/subscriber over Layer 2 multicast, for fast peer-to-peer messaging in substations, using retransmission instead of acknowledgment. |

### Troubleshooting

| Symptom | Likely causes | What to check |
| --- | --- | --- |
| Consumed tag shows `ConnectionFaulted` constantly | Wrong producer path, mismatched tag name or data type, missing consumer entry in the producer, controller not in Run mode | Producer's I/O tree includes this consumer; tag names match exactly; UDT definitions are identical; allowable consumer count is sufficient |
| Connection works then drops intermittently | Network congestion, multicast flooding, IGMP issues, cabling faults, RPI too fast for the network or controller | Switch statistics, IGMP querier status, module PPS, error counters, increase RPI |
| Data arrives late or in bursts | Large task periods, switch queueing, QoS not configured | Task periods, network load, switch priority settings |
| Forward_Open rejected | Wrong assembly instance or size, unsupported RPI, connection limit reached, electronic keying mismatch | Extended status code in the controller's module fault description, vendor manual, EDS or profile version |
| Consumers receive data but values are wrong | Data type or UDT mismatch, byte order or layout differences, stale producer | Compare UDT definitions, compare producer value with consumer value, check heartbeat |
| Network slows when a multicast connection starts | Unmanaged switch is flooding multicast to all ports | Use managed switches with IGMP snooping, or use unicast |
| Too many connections error | Communication module or controller connection limit exceeded | Review connection usage in the project and the module specification |

**Useful tools:** Controller connection diagnostics pages, Wireshark with the CIP/EtherNet/IP dissectors (filter on `enip`, `cip`, or UDP 2222), managed switch IGMP and port statistics, and vendor network analysis software.

**Example: Wireshark display filters (illustrative)**

```text
enip                      # all EtherNet/IP encapsulated traffic
cip.service == 0x54       # Forward_Open requests
udp.port == 2222          # implicit I/O data
igmp                      # multicast group membership messages
```

The Forward_Open service code 0x54 and the large variant (0x5B) are standard CIP codes, but dissector field names vary between Wireshark versions.

### Producer/Consumer Compared With Polling

| Aspect | Producer/consumer | Polled (source/destination) |
| --- | --- | --- |
| Traffic for $N$ consumers | One transmission (with multicast) | $N$ request/response pairs |
| Consumer count scaling | Excellent | Linear increase in traffic and load |
| Data freshness | Pushed at a fixed rate | Dependent on the polling schedule |
| Timing coherence across consumers | High | Lower (consumers receive data at different times) |
| Producer awareness of consumers | Minimal | Complete (master addresses each) |
| Per-packet acknowledgment | None in implicit messaging | Response confirms each request |
| Configuration | Connection setup, multicast and switch planning | Simple addressing, often easier to start |
| Typical use | Cyclic I/O, controller-to-controller data, synchronized systems | Parameter reads/writes, diagnostics, simple serial networks |

### Worked Design Example

**Scenario:** Three packaging lines, each with a Logix controller, must share the status of a central mixer controller (running state, batch ID, setpoints, fault word). The mixer sends this data to all three controllers at 50 ms.

**Design:**

1. Define a UDT `MixerStatus` with `Heartbeat` (UINT), `Running` (BOOL), `BatchID` (DINT), `TankLevel` (REAL), `TempSP` (REAL), and `FaultWord` (DINT). Its size is below 50 bytes.
2. On the mixer controller, create the produced tag `Mixer_Status` of type `MixerStatus`, allowing 3 consumers. Add each line controller to the mixer's I/O configuration.
3. On each line controller, add the mixer to the I/O configuration and create a consumed tag `Mixer_Status` of the same UDT, with RPI = 50 ms.
4. Use a managed switch with IGMP snooping and a querier so that the multicast flows only to the three line controllers.
5. In each consumer, monitor `ConnectionFaulted` and the heartbeat. If the mixer is unavailable, the line holds the current batch and alarms the operator, but does not start a new batch.

**Bandwidth check:** With a 100-byte total frame, the traffic is $8 \times 100 / 0.05 = 16$ kbit/s, which is negligible. The controller connection count is the real constraint: the mixer uses 3 consumer connections (or 1 multicast stream plus 3 consumer registrations, depending on platform), plus its I/O connections.

**Latency check:** Worst-case age with a 20 ms mixer task, 50 ms RPI, 1 ms network time, and a 20 ms consumer task is $20 + 50 + 1 + 20 = 91$ ms. This is acceptable for status and setpoint data. If a 25 ms interlock between lines was needed, this mechanism would require a faster RPI and tasks, or a hardwired signal.

**Output:** The line controllers show the mixer data updated every 50 ms with the mixer's heartbeat incrementing. Unplugging the mixer's Ethernet cable causes `ConnectionFaulted` to become TRUE in all three consumers after the connection timeout (for example, 200 ms with a factor of 4 at 50 ms RPI), and the fallback logic activates.

### Common Mistakes

| Mistake | Consequence | Prevention |
| --- | --- | --- |
| Not monitoring connection status | Stale data used as if current | Always check the fault bit and a heartbeat |
| Setting the RPI as fast as possible | Overloaded controller communication module and network | Choose the slowest RPI that satisfies the process need |
| Using multicast on unmanaged switches | Flooding and degraded performance | Use managed switches with IGMP snooping or unicast |
| Producing very large structures | Fragmentation, high load, long delays | Keep structures small, split by update rate |
| Mismatched UDT definitions | Connection fault or misinterpreted data | Maintain a single shared definition and version identifier |
| Ignoring the connection budget | Errors when adding devices later | Track connection usage during design |
| Treating RPI as guaranteed latency | Timing violations | Calculate end-to-end age including task periods and network |
| Using standard data for safety functions | Non-compliant system | Use certified safety protocols and devices |

**Key Points**

- Producer/consumer messaging transmits data once, identified by a connection identifier, so many consumers can receive it simultaneously, which is efficient and time-coherent compared with polling.
- In EtherNet/IP/CIP, connections are established with Forward_Open, then implicit I/O data flows over UDP at the RPI, supervised by a timeout and sequence numbers.
- Logix produced/consumed tags provide a simple controller-to-controller interface, but they are limited by connection counts, data size, and exact type matching.
- The RPI defines production period, not guaranteed latency. End-to-end data age includes the producer's and consumer's task periods and the network delay.
- Multicast requires managed switches with IGMP snooping and a querier to avoid flooding.
- Always monitor connection status and a heartbeat, and define the fail-safe behavior for every consumer.
- Standard producer/consumer data is not safety data. Safety functions use CIP Safety or equivalent certified protocols.
- Related publish/subscribe concepts exist in PROFINET, OPC UA PubSub, MQTT, and IEC 61850 GOOSE, but each has distinct mechanics.

**Conclusion**

Producer/consumer messaging is a foundational communication model for modern PLC networks. It replaces repeated point-to-point requests with a single, identified transmission that any number of authorized consumers can use, which lowers traffic, improves synchronization, and simplifies controller-to-controller programming. Its benefits depend on sound engineering: a correct connection and RPI configuration, multicast-aware network design, realistic timing analysis, explicit supervision of data validity, and well-defined behavior when producers or consumers fail.

**Next Steps**

- EtherNet/IP and CIP object model: assemblies, EDS files, and the Connection Manager
- Explicit messaging and the MSG instruction for acyclic communication
- Multicast and IGMP snooping design for industrial networks
- CIP Sync, IEEE 1588 PTP, and CIP Motion
- CIP Safety and safety data exchange between controllers
- PROFINET provider/consumer relations, I-Device, and controller coupling
- OPC UA PubSub and MQTT Sparkplug B for OT-to-IT publishing
- Network diagnostics with Wireshark and controller-based tools
- Controller connection and communication module capacity planning