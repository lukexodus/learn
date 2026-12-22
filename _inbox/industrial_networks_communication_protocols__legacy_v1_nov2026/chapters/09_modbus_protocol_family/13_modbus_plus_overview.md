## Modbus Plus Overview

### Introduction and Positioning

**Modbus Plus** (MB+) is a proprietary, token-passing, peer-to-peer local area network developed by Modicon, now part of Schneider Electric. It was designed for communication between programmable controllers, operator interfaces, host computers, drives, and I/O devices on a plant floor. The application layer carries Modbus-style register-oriented commands, but the network below that layer is entirely different from Modbus serial or Modbus TCP.

Modbus Plus uses an HDLC-style data link with token passing at 1 Mbps, while Modbus RTU uses master/slave polling, and the two share only the Modbus application protocol. The specification is owned by Schneider Electric and is proprietary. [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/modbus-plus-protocol-technical-reference-and-implementation-guide)[industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/modbus-plus-protocol-specification-engineering-reference)

**Key Points**

- Modbus Plus is a *separate network technology*, not a transport variant of Modbus TCP or RTU. A Modbus Plus node cannot connect directly to a Modbus RTU bus or to Ethernet without a bridge or gateway.
- Any node can originate messages when it holds the token, so there is no permanent master (peer-to-peer).
- It is a legacy technology. New designs generally use Ethernet with Modbus TCP, but installed Modbus Plus networks remain in service and are usually maintained or migrated through bridges and gateways.

### Key Characteristics

| Characteristic | Value or Behavior |
| --- | --- |
| Medium access | Token passing (deterministic, no collisions) |
| Data rate | Fixed 1 Mbit/s (no configurable baud rate) |
| Physical layer | Shielded twisted pair, RS-485 style signaling |
| Topology | Linear trunk with drops, terminated at both ends |
| Node addresses | 1–64 per network |
| Nodes per cable segment | Up to 32 |
| Maximum segment length | About 450 m (1500 ft) |
| Extension | Repeaters extend length and node count (up to the 64-address limit) |
| Application services | Read/write data (MSTR), global data broadcast (Peer Cop), program access, statistics |
| Interconnection | Bridges join separate Modbus Plus networks, each with its own token |
| Ownership | Proprietary (Schneider Electric) |

Schneider Electric catalog data lists 32 devices per segment and 64 on all segments, with a maximum of 450 m per segment and 1800 m with three repeaters. Product data for a Modbus Plus network interface module restates the 1 Mbit/s rate for 0–450 m per segment, or 0–1800 m per segment using three repeaters. [electrika](https://storage.electrika.com/flips/3000-schn-ctrl-modicon-12/files/assets/basic-html/page-138.html)[one-elec](https://www.one-elec.com/en/standard-network-interface-module-stb-modbus-plus-1-mbit-s-stbnmp2212.html)

Published figures from secondary sources are not fully consistent (for example, some describe 64 nodes per segment or 500 m). This reference follows the manufacturer's catalog figures. Always confirm limits against the planning guide for the specific hardware, such as the *Modbus Plus Network Planning and Installation Guide* (document 890 USE 100).

### Network Topology

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 380" width="860" height="380" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Modbus Plus Segments, Repeater, and Bridges (svg_diagram)</title>
<rect x="0" y="0" width="860" height="380" fill="#ffffff" stroke="#999999" />
<text x="430" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Modbus Plus Segments, Repeater, and Bridges (svg_diagram)</text>
<text x="215" y="58" text-anchor="middle" font-size="12" fill="#111111">Segment 1 (up to 32 nodes, about 450 m)</text>
<text x="645" y="58" text-anchor="middle" font-size="12" fill="#111111">Segment 2 (beyond the repeater)</text>
<line x1="30" y1="100" x2="400" y2="100" stroke="#1a4fa0" stroke-width="4" />
<rect x="14" y="90" width="16" height="20" fill="#dddddd" stroke="#666666" />
<text x="22" y="124" text-anchor="middle" font-size="10" fill="#111111">term.</text>
<rect x="400" y="80" width="60" height="40" rx="5" fill="#fff4d6" stroke="#b07400" stroke-width="2" />
<text x="430" y="104" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Repeater</text>
<line x1="460" y1="100" x2="830" y2="100" stroke="#1a4fa0" stroke-width="4" />
<rect x="830" y="90" width="16" height="20" fill="#dddddd" stroke="#666666" />
<text x="838" y="124" text-anchor="middle" font-size="10" fill="#111111">term.</text>
<line x1="80" y1="100" x2="80" y2="150" stroke="#333333" stroke-width="2" />
<line x1="175" y1="100" x2="175" y2="150" stroke="#333333" stroke-width="2" />
<line x1="270" y1="100" x2="270" y2="150" stroke="#333333" stroke-width="2" />
<line x1="365" y1="100" x2="365" y2="150" stroke="#333333" stroke-width="2" />
<rect x="40" y="150" width="80" height="55" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="80" y="173" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Node 1</text>
<text x="80" y="190" text-anchor="middle" font-size="11" fill="#111111">PLC</text>
<rect x="135" y="150" width="80" height="55" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="175" y="173" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Node 3</text>
<text x="175" y="190" text-anchor="middle" font-size="11" fill="#111111">HMI</text>
<rect x="230" y="150" width="80" height="55" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="270" y="173" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Node 7</text>
<text x="270" y="190" text-anchor="middle" font-size="11" fill="#111111">PC + adapter</text>
<rect x="325" y="150" width="80" height="55" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="365" y="173" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Node 12</text>
<text x="365" y="190" text-anchor="middle" font-size="11" fill="#111111">PLC</text>
<line x1="520" y1="100" x2="520" y2="150" stroke="#333333" stroke-width="2" />
<line x1="610" y1="100" x2="610" y2="150" stroke="#333333" stroke-width="2" />
<line x1="700" y1="100" x2="700" y2="150" stroke="#333333" stroke-width="2" />
<line x1="790" y1="100" x2="790" y2="150" stroke="#333333" stroke-width="2" />
<rect x="480" y="150" width="80" height="55" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="520" y="173" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Node 14</text>
<text x="520" y="190" text-anchor="middle" font-size="11" fill="#111111">PLC</text>
<rect x="570" y="150" width="80" height="55" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="610" y="173" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Node 20</text>
<text x="610" y="190" text-anchor="middle" font-size="11" fill="#111111">Drive</text>
<rect x="660" y="150" width="80" height="55" rx="6" fill="#fff4d6" stroke="#b07400" stroke-width="2" />
<text x="700" y="173" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Node 25</text>
<text x="700" y="190" text-anchor="middle" font-size="11" fill="#111111">Bridge</text>
<rect x="750" y="150" width="80" height="55" rx="6" fill="#fff4d6" stroke="#b07400" stroke-width="2" />
<text x="790" y="173" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Node 30</text>
<text x="790" y="190" text-anchor="middle" font-size="11" fill="#111111">Multiplexer</text>
<line x1="700" y1="205" x2="700" y2="268" stroke="#333333" stroke-width="2" marker-end="url(#a3)" />
<line x1="790" y1="205" x2="790" y2="268" stroke="#333333" stroke-width="2" marker-end="url(#a3)" />
<rect x="540" y="270" width="190" height="55" rx="6" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="635" y="293" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Second Modbus Plus network</text>
<text x="635" y="310" text-anchor="middle" font-size="11" fill="#111111">(its own, independent token)</text>
<rect x="738" y="270" width="112" height="55" rx="6" fill="#f0f0f0" stroke="#666666" stroke-width="2" />
<text x="794" y="293" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Serial Modbus</text>
<text x="794" y="310" text-anchor="middle" font-size="11" fill="#111111">slaves (RS-485)</text>
<text x="430" y="355" text-anchor="middle" font-size="12" fill="#111111">Token passes in ascending address order within each network. Bridges join networks, repeaters extend one network.</text>
</svg>

### Physical Layer and Cabling

| Aspect | Description |
| --- | --- |
| Cable | Shielded twisted pair, characteristic impedance about 120 Ω, dedicated Modbus Plus cable |
| Wiring | Trunk cable with **taps** or drop connections to each node, with the shield continuous along the trunk |
| Termination | Terminators at both physical ends of each segment |
| Drops | Short, length-limited drop cables from tap to node (the planning guide specifies the limits) |
| Repeaters | Regenerate the signal, extend the cable length, and allow more nodes than a single segment supports |
| Connectors | Typically 9-pin D-subminiature on module ports (pin assignments are hardware-specific) |

Exceeding 32 nodes or 450 m of cable calls for a repeater, which raises capacity toward 64 devices and extends the network distance. [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/adding-plcs-to-modbus-plus-network-hardware-configuration-guide)

**Key Points**

- Plan the total length, drop lengths, and node count against the vendor guide *before* installation, because marginal installations show as intermittent token loss.
- Use the specified cable type. General-purpose RS-485 or Ethernet cable does not match the electrical characteristics the network was engineered for.

### Data Link Layer and Token Passing

#### Basic Operation

Each node has an address from 1 to 64. The token passes from each node to the next higher active address, wrapping around after the highest, and only the node holding the token may originate a message. A node that holds the token may send its pending message or messages and may update its global data, then passes the token on. Nodes learn which other nodes are active by observing token passes, so the logical ring forms and repairs itself as nodes join or leave. [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/modbus-plus-protocol-specification-engineering-reference)

A **node's state** (as reflected in its status indicators) describes where it stands in the process of joining the ring. The following conceptual state model summarizes the typical states; names are descriptive, not official.

```mermaid
stateDiagram-v2
    [*] --> MonitorOffline: Power-up or reset
    MonitorOffline --> SoleStation: No other node heard
    MonitorOffline --> NeverGettingToken: Token passes heard, token never received
    MonitorOffline --> DuplicateStation: Same address heard on network
    MonitorOffline --> Active: Token received
    NeverGettingToken --> Active: Token received
    SoleStation --> Active: Other nodes appear
    DuplicateStation --> MonitorOffline: Address corrected, node restarted
    Active --> MonitorOffline: Token lost or node reset
```

#### Frame Format

The data link layer is HDLC-based, with link-level error detection that includes a CRC. The exact frame layout is proprietary. Conceptually, a data frame carries start and end flags, destination and source addressing, a frame type or control field, routing information for multi-network paths, the Modbus-style command with its data, and a CRC. [Unverified: the field-level layout is not public in complete form.]

#### Token Rotation Time

The time for the token to circulate once, the **token rotation time** $T_{rot}$, determines how often each node can transmit and how fresh its global data is. A simple model sums the time spent at every node:

$$T_{rot} = \sum_{i=1}^{N}\left(T_{tok,i} + T_{msg,i} + T_{glob,i}\right)$$

where $N$ is the number of active nodes, $T_{tok,i}$ is the token-pass time, $T_{msg,i}$ is the time to send node $i$'s data messages, and $T_{glob,i}$ is the time for its global data. Transmission time at 1 Mbit/s is:

$$T_{bits} = \frac{N_{bits}}{10^{6}}\ \text{s}$$

so a 255-byte frame (2040 bits) needs about 2.04 ms of line time before overhead and bit-stuffing effects.

**Example**

Illustrative assumptions (not measured values): 16 nodes, a token pass costs 0.05 ms, and a node sending a 100-byte message uses 1.0 ms of line time including overhead.

- All 16 nodes sending: $T_{rot} \approx 16 \times (0.05 + 1.0) = 16.8$ ms.
- Only 4 nodes sending, 12 merely passing the token: $T_{rot} \approx 4 \times 1.05 + 12 \times 0.05 = 4.8$ ms.

The same network can therefore have very different rotation times depending on traffic. Treat the result as an estimate, because the real figure depends on the hardware and the controller's scheduling. [Inference: actual timing depends on module firmware and configured message load.] Use the network statistics reported by the devices to measure real rotation time.

### Addressing and Routing

Each node is identified by its address (1–64) within its own network. Messages that must cross networks use **routing**: the message carries routing fields that identify the sequence of nodes to traverse, so a node on one network can reach a node on another through bridges. Each message contains routing fields defining its source and destination, and each network performs its token passing independently. [cmco](https://prod.cmco.com/globalassets/resources/legacy-manuals/power-and-motion-technology/controls/impulse-g--vg-s3/option-cards-accessories-and-industrial-communications/144-42141-modbus-plus-drive-communication.pdf?la=en)

A common implementation uses five routing bytes, each naming the node to forward to on the successive network, with the final byte identifying the destination device. [Unverified: the number of routing fields and their handling can vary by device and software.]

| Scenario | Routing |
| --- | --- |
| Destination on the same network | Only the destination node address is needed, remaining routing fields are zero |
| Destination on another network through a bridge | First routing field names the bridge node, the next names the destination on the far network |
| Destination is a serial Modbus slave behind a multiplexer | Routing names the multiplexer node, then the serial slave address |

### Services

#### Explicit Data Transfer with MSTR

The **MSTR** (master) function block, available in Modicon controller programming environments, lets a program in one controller initiate read or write transactions to another node. It is controlled through a **control block**, a short block of registers that defines the operation, and uses a **data area** that holds the data being sent or received.

A typical control block layout for Modbus Plus (illustrative; register meaning and count can vary by controller and software version):

| Control block word | Meaning |
| --- | --- |
| 1 | Operation (for example, write, read, get local statistics, clear local statistics, write global data, read global data, get remote statistics) |
| 2 | Error or status code returned by the block |
| 3 | Data length (number of registers) |
| 4 | Starting register in the remote device |
| 5–9 | Routing fields (destination node first for a single network, additional fields for multi-network paths) |

**Example**

To read 10 registers starting at remote register 100 from node 7 on the same network, the program sets the operation to *read*, the data length to 10, the start register to 100, and the first routing field to 7. After the block completes, the data area holds the 10 registers, and the status word reports success or an error code. This corresponds, at the application level, to the familiar Modbus "read holding registers" request.

Maximum transfer sizes per MSTR operation depend on the controller and operation, and are on the order of 100–125 registers. [Unverified: confirm in the controller's communications guide.]

#### Global Data and Peer Cop

**Global data** is a cooperative broadcast service. While passing the token, a node can write to a global database that is broadcast to all nodes, and other nodes monitor token passes and extract the data if they are programmed to do so. The service is commonly configured through **Peer Cop**, a configuration facility that defines, for each node, which global data to publish and which other nodes' data to receive, and (on supporting devices) directed "specific" data exchanged between particular node pairs. [cmco](https://prod.cmco.com/globalassets/resources/legacy-manuals/power-and-motion-technology/controls/impulse-g--vg-s3/option-cards-accessories-and-industrial-communications/144-42141-modbus-plus-drive-communication.pdf?la=en)

| Feature | Behavior |
| --- | --- |
| Publishing | Each node publishes a block of words (up to 32, controller dependent) with each token pass |
| Receiving | Other nodes subscribe to selected publishers and map the data into local registers |
| Update rate | Tied to the token rotation time |
| Programming | Configuration-based, with no ladder logic needed to move the data |
| Directed data | Specific input and output blocks between configured node pairs (limits are controller dependent) |

**Example**

Node 5 publishes 8 words of status data. Node 9's Peer Cop configuration subscribes to those 8 words from node 5 and maps them into eight consecutive local holding registers. The controller's program on node 9 simply reads those registers, and the values update once per token rotation.

#### MSTR versus Peer Cop

| Aspect | MSTR | Peer Cop / Global Data |
| --- | --- | --- |
| Initiation | Program-driven, on demand | Automatic with every token pass |
| Best for | Infrequent transfers, larger blocks, targeted access | Continuous status, interlock bits, small shared data |
| Programming | Ladder or function-block logic, error handling in the program | Configuration table in each participating node |
| Adding a node | Only the new node needs programming if it initiates | Existing nodes may need configuration updates to subscribe |
| Typical failure mode | Transaction error or timeout visible in the status word | Stale data if the publisher stops (use heartbeats or health indicators) |

For critical control data, add a counter or heartbeat and check it, since a subscriber otherwise cannot tell whether the data it holds is current.

#### Program Access and Statistics

- **Programming path**: engineering software can connect through Modbus Plus to reach and program a controller on the network, which makes the network a maintenance channel as well as a data channel.
- **Statistics**: nodes maintain counters and status, including token rotation information, message counts, error counts, and which nodes are active. MSTR operations and host utilities can read local and remote statistics.

### Hardware Ecosystem

| Category | Examples |
| --- | --- |
| Controller ports | Built-in Modbus Plus ports on many Modicon controllers (for example, 984 and Quantum families) |
| Network option modules | Modules that add Modbus Plus ports to a controller platform |
| Host adapters | PC adapter cards (ISA, PCI, or PCMCIA types) with driver software and a programming interface |
| Remote I/O and drives | Network interface modules for I/O islands (for example, an Advantys STB Modbus Plus network interface module) and drives with Modbus Plus options |
| HMI | Operator panels with Modbus Plus ports |
| Network infrastructure | Taps, terminators, repeaters, and bridges |
| Bridge and multiplexer devices | Bridge Plus to join networks, bridge multiplexers to attach serial Modbus devices |

For example, the STB Modbus Plus network interface module is specified at 1 Mbit/s with up to 32 devices per segment and up to 64 across all segments. [one-elec](https://www.one-elec.com/en/standard-network-interface-module-stb-modbus-plus-1-mbit-s-stbnmp2212.html)

Availability of these products has declined as the platform aged. Spare parts planning is a major part of maintaining a Modbus Plus installation.

### Bridging and Gateways

Several patterns connect Modbus Plus to the rest of a plant network.

| Device or approach | Purpose |
| --- | --- |
| Bridge Plus | Connects two Modbus Plus networks so messages can be routed between them, each network keeping its own token |
| Bridge multiplexer | Connects serial Modbus RS-232 or RS-485 devices to Modbus Plus, with each serial device reachable through the multiplexer's node and routing |
| Modbus Plus to Modbus TCP gateway | Lets Ethernet clients access devices on Modbus Plus (available from Schneider Electric and third parties) |
| Controller with both ports | A controller that has a Modbus Plus port and an Ethernet module can act as a data bridge using program logic |
| Host adapter with software | A PC connected to Modbus Plus acting as a data server for SCADA |

A gateway must translate node addressing, because Modbus TCP clients use IP address plus Unit ID, while Modbus Plus uses node address and routing path. Typical products map a Unit ID or a TCP port to a routing path. [Inference: configuration steps differ between products.]

### Comparison with Other Modbus Transports

| Property | Modbus Plus | Modbus RTU / ASCII | Modbus TCP |
| --- | --- | --- | --- |
| Medium access | Token passing | Master polls, slaves respond | Client/server over TCP |
| Roles | Peer-to-peer | Single master, many slaves | Multiple clients, multiple servers |
| Data rate | 1 Mbit/s fixed | Typically 9.6–115.2 kbit/s | 10/100/1000 Mbit/s Ethernet |
| Addressing | Node 1–64 plus routing | Slave address 1–247 | IP address plus Unit ID |
| Broadcast data | Global data with every token pass | Address 0 broadcast (no reply) | Not defined at the Modbus level |
| Determinism | Bounded by token rotation | Bounded by master polling schedule | Depends on the Ethernet network |
| Standardization | Proprietary | Open specification | Open specification |
| Typical status today | Legacy installations | Widespread | Default for new work |

### Diagnostics and Troubleshooting

Modbus Plus ports usually have a status indicator that blinks in patterns describing the node's state, and host utilities display the active nodes and statistics. A utility named MBPSTAT can list the active node addresses and statistics when an adapter is connected to the same network. [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/finding-modbus-plus-node-addresses-with-mbpstat-utility)

#### Status Indicator Patterns

Typical indicator patterns on Modicon Modbus Plus ports are listed below. [Version-dependent: verify against the specific module's manual.]

| Indicator pattern | Meaning |
| --- | --- |
| Rapid regular blinking (about six flashes per second) | Normal operation: the node is participating in token passing |
| One flash per second | Node is listening after power-up and has not yet joined the ring |
| Two flashes, then a pause | Node hears token passing but never receives the token |
| Three flashes, then a pause | Node hears no other nodes (sole station) |
| Four flashes, then a pause | Duplicate node address detected |

#### Common Faults

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Node stays in "listening" or "never gets token" pattern | Wiring fault, missing termination, wrong cable, excessive drop length | Check termination at both ends, cable type, and drop lengths against the planning guide |
| Duplicate address indication | Two nodes configured with the same address | Assign unique addresses |
| Node appears and disappears | Marginal cable, poor shield, loose tap, too many nodes without a repeater | Test the cable run, verify the node count and length limits |
| Rising token rotation time | Too many nodes, heavy MSTR traffic or large global data blocks | Reduce traffic, split into separate networks with a bridge |
| MSTR transactions return errors or time out | Wrong routing, destination offline, destination path busy | Check routing fields, node status, and whether the destination has free communication paths |
| Peer Cop data stale | Publisher offline or its configuration changed | Add a heartbeat counter and monitor Peer Cop health status |
| Network disturbed when a device is plugged in | Faulty device or tap affecting the whole segment | Disconnect nodes one at a time to isolate the fault |

**Key Points**

- Because all nodes share one token, a single faulty node, tap, or cable section can degrade the whole segment. Isolate by segmenting at taps.
- Record the network statistics when the installation is healthy, so there is a baseline to compare against during faults.

### Security Considerations

Modbus Plus was designed for closed, trusted plant networks and has no authentication or encryption. Any device that can attach to the cable can read or write data and, if the network supports it, access the program path of controllers. Physical access to the cable and to host adapters is therefore equivalent to access to the control system. Gateways to Ethernet extend that exposure, so treat a Modbus Plus gateway as a security boundary component:

- restrict which Ethernet clients may reach it,
- block write access where it is not needed,
- keep it on a segmented network, and
- control physical access to cabinets and ports.

### Legacy Status and Migration

Modbus Plus remains in service in older Modicon installations but is considered a legacy network. Migration usually combines gradual replacement with bridges.

```mermaid
flowchart TD
    A[Existing Modbus Plus installation] --> B{Controllers replaceable?}
    B -- Yes --> C[Replace with Ethernet-capable controllers]
    B -- No --> D{Need Ethernet access to data?}
    C --> E[Re-implement data exchange with Modbus TCP or Ethernet services]
    D -- Yes --> F[Add Modbus Plus to Modbus TCP gateway]
    D -- No --> G[Keep as is, plan spares and documentation]
    F --> H[Map node and routing path to Unit ID or port]
    H --> I[Migrate nodes in stages]
    E --> I
    G --> J[Monitor obsolescence and spares]
```

#### Feature Mapping to Modern Equivalents

| Modbus Plus feature | Typical modern replacement |
| --- | --- |
| MSTR read/write | Modbus TCP client messaging (many Modicon controllers support MSTR over Ethernet with a different control block, or newer explicit messaging blocks) |
| Peer Cop global data | Ethernet global data services, I/O scanning, or cyclic client polling |
| Token-based determinism | Switched Ethernet with segmentation and quality-of-service or industrial Ethernet profiles with real-time features |
| Serial devices via multiplexer | RTU-to-TCP gateways |
| Programming over the network | Programming over Ethernet with access control |

[Inference: exact equivalents depend on the controller family and software version, so review the manufacturer's migration guidance.]

#### Migration Checklist

1. Inventory all nodes, their addresses, firmware, and the data exchanged (MSTR blocks and Peer Cop tables).
2. Document routing paths and any dependencies on global data.
3. Choose a staged approach: bridge first, replace nodes later.
4. Re-implement Peer Cop data exchanges deliberately, including freshness checks.
5. Test timing, since replacing a token-based network with Ethernet changes latency behavior.
6. Retire the Modbus Plus cable and bridges only when no nodes depend on them.

### Best Practices

- Follow the vendor's cabling, termination, drop-length, and node-count rules exactly, and keep a segment map.
- Keep node addresses documented and unique across each network.
- Minimize large or frequent MSTR transfers, and prefer a few larger transfers to many small ones within device limits.
- Use heartbeat counters with Peer Cop data and monitor Peer Cop health.
- Baseline token rotation time and statistics at commissioning.
- Split a heavily loaded network into several networks joined by bridges.
- Keep spares for modules, taps, terminators, and repeaters, since replacement parts are increasingly hard to source.
- Plan a documented migration path to Ethernet rather than extending a legacy network.

**Conclusion**

Modbus Plus is a proprietary 1 Mbit/s token-passing network that gave Modicon controllers peer-to-peer communication, shared global data, remote programming, and multi-network routing long before Ethernet became common on the plant floor. It reuses the Modbus data model but has its own physical layer, HDLC-based data link, addressing (nodes 1–64, routing through bridges), and services (MSTR and Peer Cop). Its performance is governed by token rotation time, and its reliability depends on disciplined cabling and termination. Today it is mostly encountered in installed base systems, where the practical tasks are diagnosing token problems, maintaining spares, bridging to Ethernet, and planning migration to Modbus TCP.

**Related Topics**

- Modbus data model and function codes
- Modbus RTU framing and master/slave polling
- Modbus TCP and RTU to TCP gateways
- HDLC framing fundamentals
- Token-passing network principles and token rotation analysis
- MSTR function block and Peer Cop configuration in Modicon controllers
- RS-485 physical layer: termination, shielding, and drop design
- Network option modules and host adapter software interfaces
- Migrating legacy control networks to industrial Ethernet
- Security segmentation for legacy fieldbus gateways (IEC 62443)