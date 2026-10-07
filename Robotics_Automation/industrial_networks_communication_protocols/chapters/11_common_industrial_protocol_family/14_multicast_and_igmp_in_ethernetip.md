## Multicast and IGMP in EtherNet/IP


### Introduction

EtherNet/IP uses IP multicast to let a single producer deliver the same cyclic I/O data to several consumers with one packet. Multicast is defined for the target-to-originator (T→O) direction of implicit connections, and it depends on the **Internet Group Management Protocol (IGMP)** so that hosts can announce which multicast groups they want and switches can forward traffic only where it is needed. Correct multicast behavior on an industrial network depends on three things working together: the CIP multicast address allocation rules, host group membership signaling, and switch features such as IGMP snooping and an IGMP querier.

**Refresher: Implicit I/O messaging.** Implicit messaging exchanges cyclic connected UDP datagrams on port 2222 on a producer/consumer basis. Each connection has a network connection ID, an RPI, and a direction (O→T or T→O). There are no acknowledgments or retransmissions.

**Refresher: Forward_Open.** Forward_Open (service 0x54, or Large Forward_Open 0x5B) is the Connection Manager service that establishes a CIP connection. Its network connection parameters select the connection type (point-to-point or multicast) for each direction.

**Refresher: IGMP.** IGMP is the IPv4 protocol hosts use to join and leave multicast groups, and that routers or queriers use to poll group membership. IGMPv2 is defined in RFC 2236 and IGMPv3 in RFC 3376.

### Key Points

- Multicast is selected per connection through the **Connection Type** field (bits 13-14) of the network connection parameters
- The **target** normally chooses the T→O multicast address, derived from its **TCP/IP Interface Object** multicast configuration, and returns it to the originator in a **Sockaddr Info item (type 0x8001)** in the Forward_Open reply
- The default multicast range begins at **239.192.1.0**, within the administratively scoped block 239.192.0.0/14 [Inference: default start and count values are set by the TCP/IP Interface Object attributes and may be changed by the device vendor or user]
- Consumers join the group by sending an **IGMP membership report**; switches use **IGMP snooping** to forward the group only to member ports
- Without snooping, a switch treats multicast like broadcast and **floods it to all ports**; without an **IGMP querier**, snooping tables can age out and traffic may stop
- Multicast frames use a MAC address in the range 01:00:5E:xx:xx:xx, formed from the low 23 bits of the IP address
- The default multicast **TTL is 1**, so packets do not cross routers unless configured otherwise

### Why Multicast Is Used

| Scenario | Unicast Result | Multicast Result |
| --- | --- | --- |
| One adapter's inputs consumed by one controller | One stream; simple | One stream; requires IGMP handling |
| One adapter's inputs consumed by a controller and an HMI or a second controller | One stream per consumer, duplicating load on the adapter | One stream regardless of consumer count |
| Listen-only and input-only connections | Not possible without owner's unicast destination | Required: listeners join the owner's multicast stream |
| Many adapters to one controller | Same in either case | Same; multicast adds group management |

The main benefit is reduced load on the producer and the producer's uplink when several consumers need the same data. The main cost is added network configuration and the risk of flooding if the network is not prepared for multicast.

### Multicast in the Forward_Open

#### Connection Type Field

The network connection parameters word contains a 2-bit connection type:

| Value | Type | Typical Use |
| --- | --- | --- |
| 0 | Null | Connection closing or unused direction |
| 1 | Multicast | T→O inputs shared by several consumers |
| 2 | Point-to-point | Unicast; default for most O→T outputs |

O→T multicast is possible in the specification but is unusual in practice; most implementations use point-to-point for O→T and choose multicast or point-to-point for T→O [Inference: based on common scanner and adapter behavior; verify with the device manuals].

#### Address Communication in the Reply

For a multicast T→O connection, the target returns the group address in a **Sockaddr Info item**:

| Field | Size (bytes) | Description |
| --- | --- | --- |
| sin_family | 2 | AF_INET (2), big-endian |
| sin_port | 2 | UDP port (2222), big-endian |
| sin_addr | 4 | Multicast group address, big-endian |
| sin_zero | 8 | Zero padding |

Unlike most EtherNet/IP fields, the Sockaddr Info contents are transmitted in **network byte order (big-endian)**, while the item type and length fields around it are little-endian.

```mermaid
sequenceDiagram
    participant O as Originator
    participant SW as Managed Switch
    participant T as Target
    O->>T: Forward_Open (T to O type = multicast)
    T-->>O: Reply with Sockaddr Info item, group 239.192.1.x
    O->>SW: IGMP Membership Report for 239.192.1.x
    SW->>SW: Snooping table adds originator port to group
    loop Every RPI
        T->>SW: UDP 2222 to 239.192.1.x
        SW->>O: Forwarded only to member ports
    end
    O->>T: Forward_Close
    O->>SW: IGMP Leave Group
```

### Multicast Address Allocation

The **TCP/IP Interface Object (Class 0xF5)** contains an attribute called **Mcast Config** (attribute 9) that controls how a device allocates multicast addresses for its connections.

| Member | Meaning |
| --- | --- |
| Alloc Control | 0 = use the default algorithm; 1 = use the Num Mcast and Mcast Start Addr values |
| Reserved | Zero |
| Num Mcast | Number of multicast addresses to allocate |
| Mcast Start Addr | First multicast address in the range |

With the default algorithm, the range starts at 239.192.1.0 and the count is derived from the device's capacity. Each device picks an address from its range using its host ID, so two devices on the same subnet normally use different groups:

$$\text{Address} = \text{Start Addr} + \big((\text{HostID} - 1)\ \bmod\ \text{Num Mcast}\big)$$

where the host ID is the host portion of the device IP address determined by the subnet mask. This formula follows the general structure of the CIP allocation description. Confirm details against the current ODVA specification and the device documentation [Inference: exact algorithm details vary by specification edition and device].

**Worked example.** With Start Addr 239.192.1.0, Num Mcast 32, and a device at 192.168.1.10 on a /24 network (host ID 10):

$$\text{Offset} = (10 - 1)\ \bmod\ 32 = 9 \Rightarrow 239.192.1.9$$

Two devices whose host IDs differ by a multiple of Num Mcast would map to the same group, which is legal but means their traffic is delivered together to every port that joined that group.

### Layer 2 Mapping

IPv4 multicast addresses map to Ethernet multicast MAC addresses by placing the low 23 bits of the IP address into the MAC prefix 01:00:5E:

$$\text{MAC} = \texttt{01:00:5E} \,\|\, (\text{IP} \;\&\; \texttt{0x007FFFFF})$$

| IP Multicast Address | Multicast MAC |
| --- | --- |
| 239.192.1.9 | 01:00:5E:40:01:09 |
| 239.192.1.10 | 01:00:5E:40:01:0A |
| 239.0.1.9 | 01:00:5E:00:01:09 |
| 239.128.1.9 | 01:00:5E:00:01:09 |

The last two rows show a well-known consequence: because only 23 of the 28 significant group bits are copied, **32 different IP groups share each MAC address**. Groups that differ only in the upper 5 bits of the group ID (for example 239.0.x.x and 239.128.x.x) collide at layer 2. Switches that forward by MAC address (many do) cannot distinguish them, so a port that joins one group may also receive traffic for its aliased groups.

### IGMP Fundamentals

| Message | Sent By | Purpose |
| --- | --- | --- |
| Membership Query (general) | Querier | Asks all hosts which groups they belong to |
| Membership Query (group-specific) | Querier | Asks whether any member remains for one group |
| Membership Report | Host | Announces membership; sent on join and in reply to queries |
| Leave Group (IGMPv2) | Host | Announces departure from a group |

IGMP versions in industrial use:

| Version | Notes |
| --- | --- |
| IGMPv1 | No leave message; membership expires by timeout only |
| IGMPv2 | Adds explicit Leave and group-specific queries; the most common in EtherNet/IP deployments |
| IGMPv3 | Adds source-specific filtering; support in industrial devices varies [Inference: depends on device firmware] |

Standard timers (IGMPv2 defaults; values are configurable and vary by switch):

| Timer | Default | Role |
| --- | --- | --- |
| Query interval | 125 s | Period between general queries |
| Query response interval | 10 s | Maximum delay for hosts to respond |
| Group membership interval | about 260 s | Time before an unrefreshed membership expires |

$$T_{membership} = (\text{Robustness} \times T_{query}) + T_{response} = (2 \times 125) + 10 = 260\ \text{s}$$

### IGMP Snooping

**IGMP snooping** lets a Layer 2 switch inspect IGMP messages and build a table mapping multicast groups to ports.

| Switch Behavior | Without Snooping | With Snooping |
| --- | --- | --- |
| Unknown multicast frames | Flooded to all ports in the VLAN | Forwarded only to member ports and router/querier ports |
| Consumer connects | No action needed | Must send a report to be added |
| Consumer stops listening | Frames still flood | Membership ages out or is removed on Leave |

Consequences of flooding on an industrial network include unnecessary load on every device port, degraded jitter, and adapters having to process (and discard) multicast for groups they do not consume. Small adapters with limited CPU can be pushed into connection faults by heavy multicast flooding, though the exact tolerance varies by device.

Snooping features commonly configured on managed switches:

| Feature | Description |
| --- | --- |
| Snooping enable per VLAN | Turns on group-based forwarding |
| Querier enable | Switch generates general queries when no router does |
| Querier address | Source IP for queries; must be a valid address on the subnet |
| Fast leave / immediate leave | Removes a port immediately on a Leave message; safe only when one host is attached per port |
| Unknown multicast handling | Floods or drops multicast for groups with no members |
| Router-port or mrouter-port learning | Ports toward an upstream multicast router or querier |

### IGMP Querier

Snooping relies on periodic queries to keep the table current. In a network with no multicast router, an **IGMP querier** must exist on each VLAN.

| Situation | Result |
| --- | --- |
| Snooping on, no querier present | Hosts may report once at join; entries age out after the membership interval, then multicast stops or floods depending on switch behavior |
| One querier | Normal operation |
| Several queriers | An election normally selects the one with the lowest IP address; the others go quiet |

The classic failure pattern is that I/O works after commissioning but stops or turns into flooding a few minutes later, once the initial membership entries expire without any query refreshing them.

```mermaid
flowchart TB
    Q["IGMP Querier - lowest IP wins"] -->|"General Query every 125 s"| SW1["Managed Switch A"]
    SW1 --> C1["Controller - reports membership"]
    SW1 --> SW2["Managed Switch B"]
    SW2 --> H1["HMI - reports membership"]
    SW2 --> A1["Adapter - producer, sends to group"]
    A1 -->|"UDP 2222 to group"| SW2
    SW2 -->|"Forward to member ports only"| SW1
```

### Multicast Connection Ownership

Multicast enables connection types that share a single producer.

| Connection Type | Description | Multicast Role |
| --- | --- | --- |
| Exclusive Owner | Controls outputs and configuration; opens the T→O connection | Usually chooses multicast or unicast for T→O |
| Input Only | Consumes inputs, sends only a heartbeat assembly | Joins the T→O stream; often a separate multicast connection |
| Listen Only | Attaches to a multicast T→O stream already opened by another originator | Requires the T→O stream to be multicast |

A Listen Only connection depends on an owner connection existing. If the owner closes, the listen-only connection typically closes as well, because the multicast producer stops. Behavior varies by adapter firmware, so consult the device documentation.

### Design and Configuration Guidance

| Practice | Rationale |
| --- | --- |
| Use managed switches with IGMP snooping on all I/O VLANs | Prevents multicast flooding |
| Ensure exactly one active querier per VLAN | Keeps group memberships refreshed |
| Place the querier on a reliable, always-on switch | Avoids losing queries when an edge switch reboots |
| Confirm consistent IGMP version across switches and hosts | Avoids version mismatches and downgrade behavior |
| Use unicast T→O where only one consumer exists | Removes dependency on multicast management |
| Avoid unmanaged switches in multicast networks | Unmanaged switches flood multicast |
| Keep the multicast TTL at 1 unless routing is required | Contains traffic to the local subnet |
| Choose address ranges that avoid MAC aliasing | Prevents unintended delivery on shared MAC addresses |
| Segment I/O traffic with VLANs | Limits the scope of any flooding |
| Verify multicast behavior after switch reboots and topology changes | Detects querier and table-aging problems |

**Routed multicast.** Crossing a router requires a multicast routing protocol (commonly PIM) and a TTL greater than 1 configured in the TCP/IP Interface Object (attribute 8, TTL Value). Routed EtherNet/IP I/O is uncommon and adds latency and configuration complexity [Inference: guidance based on typical deployments].

### Example

**Example: Python listener that joins an EtherNet/IP multicast group**

The following sketch joins a T→O multicast group and reads the sequenced-address connection ID and sequence number from each datagram. It assumes the connection was opened by another originator and that you know the group address.

```python
import socket
import struct

GROUP = "239.192.1.9"     # returned by the target in the Sockaddr Info item
PORT = 2222
IFACE = "192.168.1.50"    # local interface address

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
sock.bind(("", PORT))

# ip_mreq: multicast group address + local interface address
mreq = struct.pack("4s4s", socket.inet_aton(GROUP), socket.inet_aton(IFACE))
sock.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, mreq)
sock.settimeout(2.0)

try:
    while True:
        try:
            pkt, src = sock.recvfrom(1500)
        except socket.timeout:
            print("No multicast traffic - check snooping, querier, and firewall")
            continue
        # CPF: item count(2), 0x8002 type(2), length(2), conn ID(4), seq(4), 0x00B1 ...
        count, t1, l1, conn_id, enc_seq = struct.unpack_from("<HHHII", pkt, 0)
        print(f"{src[0]} conn=0x{conn_id:08X} seq={enc_seq} bytes={len(pkt)}")
finally:
    sock.setsockopt(socket.IPPROTO_IP, socket.IP_DROP_MEMBERSHIP, mreq)
    sock.close()
```

**Output**

```plaintext
192.168.1.10 conn=0x55667788 seq=1201 bytes=58
192.168.1.10 conn=0x55667788 seq=1202 bytes=58
192.168.1.10 conn=0x55667788 seq=1203 bytes=58
```

Values are illustrative. Binding to `""` and joining with `IP_ADD_MEMBERSHIP` behaves differently across operating systems (for example, Windows generally requires binding to a specific interface address), so adapt the socket setup to the platform. The operating system emits the IGMP membership report on the join call, and a host firewall must allow inbound UDP 2222.

**Example: Inspecting the multicast MAC mapping**

```python
import ipaddress

def multicast_mac(ip):
    addr = int(ipaddress.IPv4Address(ip))
    low23 = addr & 0x007FFFFF
    return "01:00:5e:%02x:%02x:%02x" % ((low23 >> 16) & 0x7F, (low23 >> 8) & 0xFF, low23 & 0xFF)

for g in ("239.192.1.9", "239.0.1.9", "239.128.1.9"):
    print(g, "->", multicast_mac(g))
```

**Output**

```plaintext
239.192.1.9 -> 01:00:5e:40:01:09
239.0.1.9 -> 01:00:5e:00:01:09
239.128.1.9 -> 01:00:5e:00:01:09
```

The last two groups map to the same MAC address, illustrating aliasing.

### Troubleshooting

| Symptom | Probable Cause | Remedy |
| --- | --- | --- |
| Multicast I/O connection times out within minutes of starting | No IGMP querier; snooping entries aged out | Enable a querier on the VLAN |
| All devices on the segment show high traffic and jitter | Snooping disabled or unknown multicast flooded | Enable snooping; set unknown multicast to drop where supported |
| Listen-only connection fails to open | Owner connection is unicast, or owner not active | Configure the owner's T→O as multicast |
| Consumer receives no data but Forward_Open succeeded | Membership report not reaching the switch; host firewall blocking UDP 2222 | Capture with `igmp` filter; check host firewall |
| Adapter faults when unrelated devices start | Flooding from another multicast source in the same VLAN | Segment with VLANs; limit unknown multicast |
| Multicast works on one switch but not across an uplink | Uplink not learned as a router or querier port | Configure static mrouter port or enable proper querier |
| Two devices unexpectedly receive each other's data | Address collision or MAC aliasing | Adjust Mcast Config ranges |
| Traffic stops after a switch reboot | Querier lost; table lost until next report | Redundant querier design; verify after restart |

Wireshark filters:

| Goal | Filter |
| --- | --- |
| IGMP messages | `igmp` |
| Queries only | `igmp.type == 0x11` |
| Reports (v2) | `igmp.type == 0x16` |
| Leave | `igmp.type == 0x17` |
| I/O to a specific group | `ip.dst == 239.192.1.9 && udp.port == 2222` |
| Forward_Open replies | `cip.service == 0x54` |

Field names and behavior may differ between Wireshark versions. Behavior varies by switch vendor and firmware, so verify with the specific equipment in use.

### Security and Reliability Considerations

- Multicast I/O is **unauthenticated and unencrypted** in standard EtherNet/IP; any host that joins the group can observe the data, and any host can send to the group if not filtered
- **CIP Security** protects implicit traffic with DTLS, but its handling of multicast connections is more constrained than unicast, so support depends on the device and specification edition [Unverified: multicast support within CIP Security varies by product]
- A rogue host sending IGMP queries with a lower IP address can win querier election and disrupt group management, so restrict IGMP sources with port security or ACLs where the switch supports it
- Multicast flooding can act as a denial-of-service on constrained devices; VLAN segmentation and storm control on switch ports limit the impact
- The single querier is a dependency for availability, so consider redundant, well-managed queriers and monitor for their presence

### Conclusion

Multicast lets an EtherNet/IP producer serve many consumers with one stream, and it underpins listen-only and input-only connections. It relies on the target's address allocation, the originator's IGMP membership signaling, and a network configured with IGMP snooping and a querier. Most multicast problems in the field come from missing or misconfigured snooping and queriers, and from layer 2 aliasing or flooding, so verifying group membership with packet captures and testing behavior across switch restarts are essential parts of commissioning.

### Related Topics

- TCP/IP Interface Object multicast attributes (Mcast Config, TTL Value)
- Forward_Open Sockaddr Info items and network connection parameters
- Listen-only, input-only, and exclusive-owner connection design
- IGMP snooping, querier election, and fast leave configuration
- VLAN segmentation and storm control for industrial networks
- Multicast MAC aliasing and address planning
- Routed multicast and PIM in industrial architectures
- CIP Security and multicast considerations
- Device Level Ring and IGMP behavior during ring reconfiguration
- Wireshark analysis of IGMP and multicast I/O traffic