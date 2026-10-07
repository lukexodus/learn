## BACnet Services and Transport Options


### Overview

BACnet (ANSI/ASHRAE 135, ISO 16484-5) separates **application services** from **transport options**. Services (ReadProperty, WriteProperty, Who-Is, SubscribeCOV, and others) are defined at the application layer and are independent of the data link. Data links (BACnet/IP, MS/TP, ISO 8802-3 Ethernet, and others) carry the same network protocol data unit (NPDU) and application protocol data unit (APDU) formats, so a BACnet router can move messages between media without translating the application content.

**Key Points**

- Services are grouped into functional categories and are either **confirmed** (acknowledged) or **unconfirmed**.
- Each transport option defines its own MAC addressing, framing, media access method, and practical limits, while sharing the same BACnet network layer.
- Transport choice affects throughput, latency, device count, cable topology, and broadcast handling, but not object or service semantics.
- Which services and links a device supports is declared in its PICS and BIBBs; behavior can vary by vendor and standard revision.

### Layered View of Services and Transport

```mermaid
flowchart TD
    APP[Application Layer: Services and APDUs] --> NET[Network Layer: NPDU and Routing]
    NET --> IP[BACnet/IP: UDP 47808 with BVLL]
    NET --> MSTP[MS/TP: RS-485 Token Passing]
    NET --> ETH[ISO 8802-3 Ethernet: LLC 802.2]
    NET --> SC[BACnet/SC: WebSocket over TLS]
    NET --> PTP[PTP: EIA-232]
```

### BACnet Services

#### Service Categories

| Category | Representative Services | Purpose |
| --- | --- | --- |
| Object Access | `ReadProperty`, `ReadPropertyMultiple`, `ReadRange`, `WriteProperty`, `WritePropertyMultiple`, `CreateObject`, `DeleteObject`, `AddListElement`, `RemoveListElement` | Read, write, and manage objects and properties |
| Device and Object Discovery | `Who-Is`, `I-Am`, `Who-Has`, `I-Have` | Dynamic device and object binding |
| Change of Value | `SubscribeCOV`, `SubscribeCOVProperty`, `ConfirmedCOVNotification`, `UnconfirmedCOVNotification` | Event-driven data delivery |
| Alarm and Event | `ConfirmedEventNotification`, `UnconfirmedEventNotification`, `AcknowledgeAlarm`, `GetEventInformation`, `GetAlarmSummary`, `GetEnrollmentSummary` | Alarm delivery and acknowledgment |
| File Access | `AtomicReadFile`, `AtomicWriteFile` | File transfer |
| Remote Device Management | `DeviceCommunicationControl`, `ReinitializeDevice`, `TimeSynchronization`, `UTCTimeSynchronization`, `ConfirmedTextMessage`, `UnconfirmedTextMessage` | Device-level control and maintenance |
| Virtual Terminal | `VT-Open`, `VT-Data`, `VT-Close` | Terminal sessions (rarely implemented) |

#### Confirmed vs Unconfirmed Services

| Aspect | Confirmed | Unconfirmed |
| --- | --- | --- |
| Response | Required: SimpleACK, ComplexACK, Error, Reject, or Abort | None |
| Reliability | Invoke ID, timeout, retries | Best effort |
| Typical examples | `ReadProperty`, `WriteProperty`, `SubscribeCOV` | `Who-Is`, `I-Am`, `UnconfirmedCOVNotification`, `TimeSynchronization` |
| Traffic impact | Higher (request plus response) | Lower, often broadcast |

Timing parameters that govern confirmed services are `APDU_Timeout` (default commonly 3000 ms) and `Number_Of_APDU_Retries` (default commonly 3); both are configurable in the Device object.

#### APDU Types

| APDU Type | Function |
| --- | --- |
| Confirmed-Request | Carries a confirmed service request with invoke ID |
| Unconfirmed-Request | Carries an unconfirmed service |
| SimpleACK | Success acknowledgment with no data |
| ComplexACK | Success acknowledgment with result data |
| SegmentACK | Acknowledges segments of a segmented message |
| Error | Service failed (error class and code) |
| Reject | Request was malformed or unsupported |
| Abort | Transaction terminated |

#### Segmentation

When a request or response exceeds the maximum APDU size a peer accepts, segmentation splits it across multiple APDUs with a window-based acknowledgment scheme. Devices advertise `Segmentation_Supported` (SEGMENTED_BOTH, SEGMENTED_TRANSMIT, SEGMENTED_RECEIVE, NO_SEGMENTATION) and `Max_APDU_Length_Accepted` in `I-Am`. Typical maximum APDU sizes by link:

| Data Link | Maximum APDU Length (typical) |
| --- | --- |
| MS/TP | 480 octets |
| BACnet/IP | 1476 octets |
| ISO 8802-3 Ethernet | 1476 octets |

Many constrained MS/TP devices do not support segmentation, so large reads (such as `Object_List`) must be performed by array index, one element at a time.

#### Key Service Behaviors

**Dynamic device binding**

`Who-Is` may be sent as a global broadcast, or with a device instance range (low and high limits) to reduce responses. Devices reply with `I-Am`, which conveys the device identifier, max APDU length, segmentation support, and vendor ID. The client then caches the device-to-MAC binding.

**ReadPropertyMultiple**

Batches multiple object and property reads into one transaction, reducing round trips. It is especially valuable on MS/TP, where each transaction consumes token-passing bandwidth.

**Change of Value**

A subscription produces an initial notification and subsequent notifications when Present_Value changes by more than `COV_Increment` (analog) or the state changes (binary and multi-state), or when Status_Flags change. Subscriptions carry a lifetime and must be renewed. Some servers limit the number of concurrent subscriptions, so capacity depends on the device.

**WriteProperty with priority**

Writes to commandable objects supply a priority (1 to 16). Writing NULL at a priority relinquishes that slot. See the Priority_Array behavior of the target object.

**Time synchronization**

`TimeSynchronization` (local time) and `UTCTimeSynchronization` (UTC) are unconfirmed services, commonly broadcast. Authorization to accept them is controlled by the receiving device.

#### Sequence: Read, Subscribe, Notify

```mermaid
sequenceDiagram
    participant C as Client
    participant D as Device
    C->>D: Who-Is (broadcast)
    D-->>C: I-Am
    C->>D: ReadPropertyMultiple(AI1: Present_Value, Units)
    D-->>C: ComplexACK
    C->>D: SubscribeCOV(AI1, confirmed, lifetime 300 s)
    D-->>C: SimpleACK
    D->>C: ConfirmedCOVNotification (initial)
    C-->>D: SimpleACK
    D->>C: ConfirmedCOVNotification (value change)
    C-->>D: SimpleACK
```

### Network Layer Common to All Transports

- The **NPDU** carries a version (always 1), a control octet, optional destination and source network and MAC addresses, a hop count, and either an APDU or a network-layer message.
- **Network numbers** range from 1 to 65534; network 65535 is the global broadcast network.
- **Routers** connect two or more networks and forward based on network number. The BACnet internetwork must not contain loops (one path between any two devices).
- Network-layer messages include `Who-Is-Router-To-Network`, `I-Am-Router-To-Network`, `I-Could-Be-Router-To-Network`, `Reject-Message-To-Network`, `Router-Busy-To-Network`, `Router-Available-To-Network`, `Initialize-Routing-Table`, and `What-Is-Network-Number`.
- Broadcast types are local (on one network), remote (directed to a specific network), and global (all networks).

### Transport Option 1: BACnet/IP (Annex J)

#### Architecture

BACnet/IP carries BACnet messages in UDP datagrams. The default UDP port is 47808 (0xBAC0), and additional ports may be used to create multiple BACnet networks on one IP subnet. A **BACnet Virtual Link Layer (BVLL)** header precedes the NPDU and emulates the MAC-level broadcast and unicast semantics BACnet requires.

```text
[ IP header ][ UDP header (dst port 47808) ][ BVLC header ][ NPDU ][ APDU ]
```

The BVLC header is 4 octets: type (0x81 for BACnet/IP over IPv4), function, and a 2-octet length.

#### BVLC Functions

| Function | Purpose |
| --- | --- |
| `Original-Unicast-NPDU` | Directed message to one device |
| `Original-Broadcast-NPDU` | Local broadcast on the subnet |
| `Forwarded-NPDU` | Message forwarded by a BBMD, carrying the original source address |
| `Distribute-Broadcast-To-Network` | Foreign device asks BBMD to distribute a broadcast |
| `Register-Foreign-Device` | Foreign device registers with a BBMD (with time-to-live) |
| `Read/Write-Broadcast-Distribution-Table` | BDT management |
| `Read-Foreign-Device-Table`, `Delete-Foreign-Device-Table-Entry` | FDT management |
| `Secure-BVLL` | Reserved for secured transport |

#### Addressing

The BACnet/IP MAC address is 6 octets: the 4-octet IPv4 address followed by the 2-octet UDP port. IPv6 support (BACnet/IPv6, Annex U) uses a 3-octet VMAC and different BVLL functions, with IPv6 multicast in place of broadcast.

#### Broadcast Management

IP routers do not forward broadcasts by default, so BACnet/IP uses BBMDs:

| Element | Role |
| --- | --- |
| **BBMD** | One per IP subnet participating in a multi-subnet BACnet network; forwards broadcasts to peer BBMDs |
| **BDT** | Broadcast Distribution Table: peer BBMD addresses and distribution masks |
| **FDT** | Foreign Device Table: devices registered from outside the BACnet subnets |
| **Foreign device** | A device on a subnet with no BBMD that registers with a remote BBMD |

Two distribution methods exist:

| Method | Mechanism | Requirement |
| --- | --- | --- |
| Two-hop | BBMD unicasts to peer BBMDs, which rebroadcast locally | Works through any IP routing |
| One-hop | BBMD sends directed broadcast to the remote subnet | Requires IP routers to permit directed broadcasts |

```mermaid
flowchart LR
    subgraph S1[Subnet 10.1.1.0/24]
        A[Device A]
        B1[BBMD 1]
    end
    subgraph S2[Subnet 10.2.2.0/24]
        C[Device C]
        B2[BBMD 2]
    end
    subgraph S3[Subnet 10.3.3.0/24]
        F[Foreign Device]
    end
    B1 <-->|Unicast Forwarded-NPDU| B2
    F -->|Register-Foreign-Device| B1
    A --- B1
    C --- B2
```

#### Characteristics

| Attribute | Value |
| --- | --- |
| Speed | Determined by Ethernet (10/100/1000 Mbit/s) |
| Topology | Star or ring using switches |
| Device count | Limited by IP addressing and broadcast domain design |
| Latency | Low; suited to supervisory and high-throughput needs |
| Strengths | Uses standard IT infrastructure, high bandwidth, easy integration |
| Limitations | Broadcast management (BBMD), reliance on IT networking, unauthenticated by default |

#### Design Notes

- Use exactly one BBMD per IP subnet in a multi-subnet BACnet network; multiple BBMDs on one subnet can duplicate broadcasts.
- Keep BACnet on a dedicated VLAN where practical to contain broadcasts.
- NAT complicates BACnet/IP because addresses are embedded in the BACnet MAC. Foreign device registration or BACnet/SC is usually a better fit than NAT traversal. [Inference: some vendors offer NAT-aware BBMD options; behavior depends on the product.]
- Non-default UDP ports must be allowed by firewalls, and both ends must agree on the port.

### Transport Option 2: MS/TP (Master-Slave/Token-Passing)

#### Architecture

MS/TP is a BACnet data link over EIA-485 (RS-485) twisted pair. Master nodes pass a token in ascending MAC address order. Only a node holding the token may initiate transmission (up to `Max_Info_Frames` frames per token hold). Slave nodes never hold the token and only reply when polled by a master.

#### Addressing

| MAC Range | Node Type |
| --- | --- |
| 0 to 127 | Master nodes (eligible to hold the token) |
| 128 to 254 | Slave nodes |
| 255 | Broadcast |

MAC addresses must be unique on the segment. The MS/TP network is a single BACnet network with its own network number, and reaching it from IP requires a BACnet router.

#### Frame Structure

| Field | Size | Description |
| --- | --- | --- |
| Preamble | 2 octets | 0x55, 0xFF |
| Frame Type | 1 octet | Token, Poll For Master, Reply To Poll For Master, Test Request/Response, BACnet Data Expecting Reply, BACnet Data Not Expecting Reply, Reply Postponed, and others |
| Destination Address | 1 octet | MAC of recipient |
| Source Address | 1 octet | MAC of sender |
| Length | 2 octets | Data length |
| Header CRC | 1 octet | 8-bit CRC of header |
| Data | 0 to 501 octets | NPDU and APDU |
| Data CRC | 2 octets | 16-bit CRC (present when data length is nonzero) |

The 501-octet data limit yields the typical 480-octet maximum APDU after NPDU overhead.

#### Key Parameters

| Parameter | Meaning |
| --- | --- |
| `Max_Master` | Highest master MAC address that will be polled; setting it to the actual highest master reduces poll overhead |
| `Max_Info_Frames` | Maximum data frames a node may send per token hold |
| `Tusage_timeout`, `Tno_token`, `Treply_timeout` | Timers governing token usage and recovery |
| Baud rate | 9600, 19200, 38400, 57600, 76800, 115200 typical; some products support higher, though interoperability varies |

All devices on a segment must use the same baud rate. Auto-baud detection exists in some devices but is not universal.

#### Physical Layer Guidance

| Item | Typical Guidance |
| --- | --- |
| Cable | Shielded twisted pair, 120 ohm characteristic impedance, low capacitance |
| Topology | Daisy chain (bus); avoid stars and long stubs |
| Termination | 120 ohm resistors at both physical ends only |
| Biasing | One bias network on the segment (per the EIA-485 practice used by the vendor set) |
| Length | Up to about 1200 m at lower baud rates; shorter at higher rates |
| Node count | Up to 32 unit loads per segment without a repeater; lower-load transceivers permit more, and repeaters extend segments |
| Shield | Ground at one point only |

#### Throughput Estimate

A rough token cycle time grows with the number of masters and the frames sent per hold. A simplified model of a single frame's transmission time is:

$$T_{frame} = \frac{N_{octets} \times 10}{baud}$$

using 10 bits per octet (start, 8 data, stop; MS/TP uses 8N1 framing). For example, a 30-octet frame at 38400 baud takes about $\frac{30 \times 10}{38400} \approx 7.8$ ms, plus token passing and turnaround delays. Actual cycle times depend on device implementation and timer settings, so measure on the live segment. [Inference: the simplified model omits interframe gaps and reply delays.]

#### Characteristics

| Attribute | Value |
| --- | --- |
| Speed | Low (tens of kbit/s), suitable for field-level controllers |
| Topology | Daisy-chain bus |
| Determinism | Bounded by token rotation but degrades with masters and load |
| Strengths | Low cost wiring, long cable runs, common in VAV and unitary controllers |
| Limitations | Limited bandwidth, no segmentation in many devices, sensitive to wiring quality |

#### Design Notes

- Prefer COV subscriptions and `ReadPropertyMultiple` over rapid single-property polling.
- Keep the master count moderate (commonly a few dozen at most) and place high-traffic devices on IP.
- Use routers or repeaters instead of exceeding unit-load or length limits.
- Verify that no two masters share a MAC address; duplicates cause token loss and instability.
- Set `Max_Master` to the highest assigned master address; leaving it at 127 wastes time polling empty addresses.

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> USE_TOKEN: Token received
    USE_TOKEN --> DONE_WITH_TOKEN: Frames sent or Max_Info_Frames reached
    DONE_WITH_TOKEN --> PASS_TOKEN: Pass to next station
    PASS_TOKEN --> IDLE: Token accepted
    PASS_TOKEN --> POLL_FOR_MASTER: Token not accepted
    POLL_FOR_MASTER --> PASS_TOKEN: Master found
    IDLE --> NO_TOKEN: Silence timeout (Tno_token)
    NO_TOKEN --> POLL_FOR_MASTER: Attempt to regenerate token
```

### Transport Option 3: BACnet Ethernet (ISO 8802-3)

#### Architecture

The ISO 8802-3 option carries BACnet messages directly in Ethernet frames using IEEE 802.2 Logical Link Control (LLC) with no IP layer. The LLC header uses DSAP and SSAP of 0x82, and control 0x03 (unnumbered information). The BACnet MAC address is the 6-octet Ethernet MAC address.

```text
[ Ethernet dst MAC ][ src MAC ][ Length ][ LLC: 0x82 0x82 0x03 ][ NPDU ][ APDU ]
```

#### Characteristics

| Attribute | Value |
| --- | --- |
| Speed | 10/100/1000 Mbit/s |
| Addressing | Ethernet MAC address, no IP configuration required |
| Broadcast | Native Ethernet broadcast within the layer-2 domain |
| Routing | Not routable by IP routers; requires a BACnet router to reach other networks |
| Adoption | Uncommon in current products; BACnet/IP has largely replaced it |

#### Considerations

- Because it bypasses IP, it cannot cross IP routers, VPNs, or firewalls in the ordinary way, which restricts use to a single layer-2 domain.
- No BBMD is needed within one layer-2 domain because broadcast is native.
- Product support has declined, and many current devices do not implement it. [Inference: verify support in the PICS before designing around it.]

### Other Transport Options

| Option | Summary |
| --- | --- |
| BACnet/SC (Annex AB) | Encrypts and authenticates BACnet over WebSocket with TLS 1.3 and mutual certificates; uses a hub (primary and failover) with optional direct node-to-node connections; addresses NAT and IT-security concerns; uses a 6-octet VMAC |
| Point-to-Point (PTP) | EIA-232 serial link for dial-up or direct connection, with connection establishment and heartbeat handling |
| BACnet/ZigBee (Annex O) | Wireless mesh option defined in the standard; limited adoption |
| BACnet/IPv6 (Annex U) | IPv6 variant of BACnet/IP using multicast and 3-octet VMACs |
| LonTalk (Annex H) | Tunneling over LonTalk in earlier revisions; largely obsolete |

### Transport Comparison

| Attribute | BACnet/IP | MS/TP | ISO 8802-3 Ethernet | BACnet/SC |
| --- | --- | --- | --- | --- |
| Medium | Ethernet, Wi-Fi | RS-485 | Ethernet | Ethernet, Wi-Fi |
| Transport | UDP/IP | Token passing | LLC over Ethernet | WebSocket/TLS/TCP/IP |
| Speed | 10 Mbit/s to 1 Gbit/s | About 9.6 to 115.2 kbit/s | 10 Mbit/s to 1 Gbit/s | 10 Mbit/s to 1 Gbit/s |
| Max APDU | 1476 | 480 | 1476 | 1476 |
| MAC address | IP plus port (6 octets) | 1 octet | Ethernet MAC (6 octets) | VMAC (6 octets) |
| Routing across IP | Yes, with BBMD | Via router | No | Yes |
| Security | None built in | None built in | None built in | TLS 1.3 mutual authentication |
| Typical role | Supervisory and controller backbone | Field-level controllers | Legacy | Secure, modern deployments |

### Routing Between Transports

A BACnet router bridges networks of different data links (for example IP to MS/TP), joining them into one internetwork. Each side has its own network number.

```mermaid
flowchart TD
    WS[Workstation] --- IPNET[Network 100: BACnet/IP]
    IPNET --- RTR[BACnet Router]
    RTR --- MSTP1[Network 200: MS/TP Trunk 1]
    RTR --- MSTP2[Network 300: MS/TP Trunk 2]
    MSTP1 --- V1[VAV MAC 1]
    MSTP1 --- V2[VAV MAC 2]
    MSTP2 --- V3[VAV MAC 3]
    MSTP2 --- V4[VAV MAC 4]
```

Design implications:

- A router with multiple MS/TP ports isolates token rotation per trunk and improves performance.
- Global `Who-Is` broadcasts are forwarded to all networks, so use instance-range limits to reduce traffic.
- Remote devices are addressed as network number plus MAC; the router learns the path through network-layer routing messages.

### Practical Examples

**Example**

A `Who-Is` limited to device instances 1000 to 1999, then a `ReadPropertyMultiple`, using BACpypes3 (API varies by version, illustrative only):

```python
import asyncio
from bacpypes3.app import Application
from bacpypes3.argparse import SimpleArgumentParser

async def main():
    args = SimpleArgumentParser().parse_args()
    app = Application.from_args(args)
    try:
        i_ams = await app.who_is(1000, 1999)
        for i_am in i_ams:
            print(i_am.pduSource, i_am.iAmDeviceIdentifier)

        if i_ams:
            addr = i_ams[0].pduSource
            values = await app.read_property_multiple(
                addr,
                ["analog-input,1", ["present-value", "units"]],
            )
            print(values)
    finally:
        app.close()

asyncio.run(main())
```

**Output** (illustrative)

```text
192.168.1.50:47808 ('device', 1001)
[(<ObjectIdentifier analog-input,1>, <PropertyIdentifier present-value>, None, 21.7), ...]
```

**Example**

Conceptual BBMD configuration for two subnets:

```yaml
bbmd:
  local_address: 10.1.1.5:47808
  broadcast_distribution_table:
    - address: 10.1.1.5:47808
      mask: 255.255.255.255   # two-hop: unicast to peer
    - address: 10.2.2.5:47808
      mask: 255.255.255.255
  foreign_device_table:
    max_entries: 16
    ttl_seconds: 600
```

**Example**

MS/TP segment settings for a 12-master trunk:

```yaml
mstp:
  baud_rate: 38400
  mac_address: 1
  max_master: 12
  max_info_frames: 5
  termination: 120_ohm_at_both_ends
  biasing: single_point
```

### Traffic and Performance Considerations

- **Polling versus COV**: COV lowers steady-state traffic; polling suits values that need guaranteed periodic refresh or devices lacking COV.
- **Batching**: `ReadPropertyMultiple` and `WritePropertyMultiple` reduce transaction counts, at the cost of larger APDUs that may need segmentation.
- **Broadcast control**: limit `Who-Is` scope; avoid frequent global discovery on large internetworks.
- **Time-out tuning**: raise `APDU_Timeout` on slow or heavily routed paths to avoid spurious retries.
- **MS/TP rate matching**: use routers to concentrate high-traffic devices on IP and leave MS/TP for low-rate field points.
- **Alarm delivery**: use confirmed notifications for critical alarms and configure recipient lists with retry behavior in Notification Class objects.

### Security Considerations

- BACnet/IP, MS/TP, and Ethernet transports provide no authentication or encryption by default; any device reachable on the network can send `WriteProperty` or `ReinitializeDevice` unless the device restricts them (for example through `DeviceCommunicationControl` passwords, which are weak).
- Segment BACnet traffic with VLANs and firewalls, and restrict UDP 47808 (and any nonstandard ports).
- Limit BBMD peer and foreign-device registration to known addresses.
- Prefer **BACnet/SC** where devices support it; it provides mutual authentication and encryption and simplifies traversal of IT firewalls.
- Use VPNs or SC hubs for remote access instead of exposing BACnet/IP to the internet.
- Monitor for unexpected `Who-Is` sweeps, `WriteProperty` at high priorities, and `ReinitializeDevice` requests.

### Common Pitfalls

- Placing multiple BBMDs on one subnet, causing duplicated broadcasts.
- Duplicate device instance numbers or duplicate MS/TP MAC addresses.
- Mismatched baud rates or missing termination on MS/TP segments.
- Setting `Max_Master` too high, wasting token-pass time.
- Attempting to read large properties from a non-segmenting MS/TP device without using array indexes.
- Assuming a device supports `ReadPropertyMultiple`, COV, or segmentation without checking the PICS.
- Relying on NAT for BACnet/IP without accounting for embedded addresses.
- Treating a router-less mix of transports as one network; each transport segment needs its own network number and a router between them.

**Conclusion**

BACnet separates a uniform set of application services from interchangeable transport options. BACnet/IP dominates supervisory and backbone networks and depends on BBMDs for multi-subnet broadcasts, MS/TP serves cost-sensitive field controllers with limited bandwidth and strict wiring rules, ISO 8802-3 Ethernet is a legacy layer-2 option, and BACnet/SC adds secure connectivity for modern deployments. Sound designs match traffic patterns to transport capability, use COV and multi-property services to conserve bandwidth, isolate segments with routers, and verify each device's PICS and BTL listing. Actual limits and behaviors vary by vendor and standard revision.

**Related Topics**

- BACnet/SC hub configuration, certificates, and failover
- BBMD and foreign-device design for multi-site networks
- MS/TP wiring, biasing, and troubleshooting with protocol analyzers
- BACnet routing table management and network number planning
- COV subscription capacity planning
- Alarm and event algorithms and Notification Class configuration
- BACnet/IPv6 deployment
- BACnet Web Services (Annex W) and REST access
- Wireshark analysis of BACnet traffic
- Gateway mapping between BACnet and Modbus, LonWorks, and OPC UA