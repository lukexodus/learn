## UDP, Multicast, and IGMP Snooping


### Overview

User Datagram Protocol (UDP, RFC 768) is a connectionless, message-oriented transport protocol. It provides no delivery guarantee, no ordering, no retransmission, and no congestion control. Those omissions are the reason it is the preferred transport for cyclic, time-critical industrial traffic. A lost sample is superseded by the next cycle, so retransmitting stale data would add latency without value.

Multicast delivers one packet stream to a group of interested receivers, and the Internet Group Management Protocol (IGMP, RFC 2236 for v2 and RFC 3376 for v3) lets hosts announce which groups they want. IGMP snooping lets Layer 2 switches observe that signaling so multicast frames are forwarded only to ports with interested receivers rather than flooded to every port in the VLAN.

**Key Points**

- UDP adds only ports, length, and an optional checksum (mandatory in IPv6) on top of IP, giving minimal overhead and no added queueing or retransmission delay.
- Industrial protocols using UDP include EtherNet/IP implicit I/O (port 2222), EtherNet/IP discovery (port 44818 UDP), PROFINET RT/DCP (mostly Layer 2 Ethernet frames, with UDP for RPC/CM on port 34964), OPC UA PubSub over UDP (typically port 4840 or configured multicast), IEC 61850 GOOSE and Sampled Values (Layer 2 multicast Ethernet frames, not UDP), and SNMP, NTP, and Syslog.
- Multicast without snooping behaves like broadcast at Layer 2 and can saturate slow device ports.
- IGMP snooping needs an IGMP querier on the segment, otherwise group memberships time out and traffic stops.

---

### UDP Fundamentals

#### Header Format

The UDP header is 8 bytes:

| Field | Size | Description |
| --- | --- | --- |
| Source Port | 16 bits | Optional (may be 0) |
| Destination Port | 16 bits | Identifies the receiving application |
| Length | 16 bits | Header plus payload in bytes (minimum 8) |
| Checksum | 16 bits | Covers a pseudo-header, UDP header, and data |

For comparison, the TCP header is at least 20 bytes, and TCP adds handshake and ACK traffic.

#### Characteristics

| Property | UDP | TCP |
| --- | --- | --- |
| Connection setup | None | Three-way handshake |
| Delivery guarantee | No | Yes |
| Ordering | No | Yes |
| Message boundaries | Preserved (one datagram per send) | Byte stream, boundaries not preserved |
| Congestion control | None built in | Built in |
| Multicast and broadcast | Supported | Unicast only |
| Latency variability | Low | Higher under loss |

#### Maximum Datagram Size

The UDP length field allows up to 65,535 bytes total, but practical limits are set by the path MTU. With a 1500-byte Ethernet MTU:

$$MaxPayload_{UDP} = MTU - IPHeader - UDPHeader = 1500 - 20 - 8 = 1472\ \text{bytes}$$

Larger datagrams are fragmented by IP. If any fragment is lost, the entire datagram is lost, and fragmentation adds reassembly overhead and load on embedded devices. Industrial designs typically keep payloads below the MTU.

#### Wire-Level Overhead Example

A 16-byte cyclic I/O payload on Ethernet:

$$Frame = 14_{Eth} + 20_{IP} + 8_{UDP} + 16_{payload} + 4_{FCS} = 62\ \text{bytes}$$

The minimum Ethernet frame is 64 bytes, so this frame is padded to 64. Adding the 8-byte preamble and 12-byte interframe gap, the wire occupancy is 84 bytes, which is 672 bits, or 6.72 microseconds at 100 Mbit/s.

#### Reliability Handled by the Application

Because UDP provides nothing beyond delivery attempts, industrial protocols build their own mechanisms:

- **Sequence counters** to detect loss and reordering (for example, the EtherNet/IP encapsulated sequence count and the CIP connected-transport sequence number).
- **Connection timeouts** based on a multiplier of the update rate. In EtherNet/IP, the Requested Packet Interval (RPI) multiplied by the timeout multiplier defines when a connection is declared lost.
- **Watchdogs** on the consumer side, which trigger a safe state upon missing data.

**Example:** A Python UDP consumer with a sequence check and a watchdog:

```python
import socket
import struct
import time

WATCHDOG_S = 0.030      # declare loss after 30 ms without data
last_seq = None
last_rx = time.monotonic()

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
sock.bind(("0.0.0.0", 2222))
sock.settimeout(WATCHDOG_S)

while True:
    try:
        data, addr = sock.recvfrom(1500)
        last_rx = time.monotonic()
        (seq,) = struct.unpack_from(">H", data, 0)   # 16-bit sequence at offset 0 (example layout)

        if last_seq is not None:
            gap = (seq - last_seq) & 0xFFFF
            if gap == 0:
                continue                     # duplicate, ignore
            if gap > 1:
                print(f"Lost {gap - 1} datagram(s) before seq {seq}")
        last_seq = seq
        # process payload data[2:] ...
    except socket.timeout:
        print("Watchdog expired: entering safe state")
        # drive outputs to safe values, raise alarm
```

**Output:** Under normal operation nothing is printed. If two datagrams go missing, the consumer prints the count of lost datagrams. If the producer stops, the watchdog message appears after 30 ms. The packet layout is illustrative only, since real protocols define their own headers.

---

### Broadcast, Unicast, and Multicast

| Delivery Mode | Destination MAC | Destination IP | Receivers |
| --- | --- | --- | --- |
| Unicast | Device MAC | Device IP | One |
| Broadcast | `FF:FF:FF:FF:FF:FF` | Subnet broadcast or `255.255.255.255` | Every host in the broadcast domain |
| Multicast | `01:00:5E:xx:xx:xx` | `224.0.0.0/4` | Hosts that joined the group |

Multicast is efficient for the producer/consumer model, where one source (for example a drive or I/O block) feeds several consumers (PLC, HMI, historian) using a single stream rather than one unicast copy each.

#### IPv4 Multicast Address Ranges

| Range | Purpose |
| --- | --- |
| `224.0.0.0/24` | Link-local control (for example `224.0.0.1` all hosts, `224.0.0.2` all routers, `224.0.0.22` IGMPv3 reports). Never forwarded by routers. |
| `224.0.1.0` to `238.255.255.255` | Globally scoped |
| `232.0.0.0/8` | Source-specific multicast (SSM) |
| `239.0.0.0/8` | Administratively scoped (private use, recommended for plant networks) |

Industrial deployments usually take groups from `239.0.0.0/8`. EtherNet/IP allocates its I/O multicast addresses starting from `239.192.1.0` by default, based on the device's IP address through an algorithm defined in the CIP specification.

#### Multicast IP-to-MAC Mapping

The lower 23 bits of the IPv4 group address map into the fixed `01:00:5E` prefix (with the next bit set to 0):

$$MAC = 01{:}00{:}5E{:}(\text{IP}_{2}\ \&\ 0x7F){:}\text{IP}_{3}{:}\text{IP}_{4}$$

**Example:** Group `239.192.1.5`:

- Octets: 239, 192, 1, 5
- Second octet 192 = `0xC0`, masked with `0x7F` gives `0x40`
- MAC = `01:00:5E:40:01:05`

Because the top 5 bits of the group's 28 significant bits are dropped, 32 different IP groups share each MAC address. For example, `239.0.1.5` and `239.128.1.5` both map to `01:00:5E:00:01:05`. A switch working at Layer 2 cannot distinguish them, so group addresses with overlapping lower 23 bits should be avoided in the same VLAN. Ranges such as `x.0.0.y` and `x.128.0.y` should also be avoided, because they collide with the link-local `224.0.0.x` MACs, which switches always flood.

#### Sending and Receiving Multicast in Code

```python
import socket
import struct

GROUP = "239.192.1.5"
PORT = 2222
IFACE = "192.168.10.10"      # local interface address

# ---------- Sender ----------
tx = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
tx.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_TTL, 1)              # keep on local segment
tx.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_IF, socket.inet_aton(IFACE))
tx.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_LOOP, 0)             # do not loop back to self
tx.sendto(b"\x00\x01payload", (GROUP, PORT))

# ---------- Receiver ----------
rx = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
rx.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
rx.bind(("", PORT))                                                        # bind to port; on Linux may bind to GROUP to filter
mreq = struct.pack("4s4s", socket.inet_aton(GROUP), socket.inet_aton(IFACE))
rx.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, mreq)           # triggers an IGMP Membership Report
data, addr = rx.recvfrom(1500)
```

Calling `IP_ADD_MEMBERSHIP` causes the host's IP stack to emit an IGMP Membership Report, which is the message a snooping switch uses to learn the receiver's location.

**Note on TTL:** The multicast TTL defaults to 1, which confines traffic to the local subnet. Raising it is only meaningful if multicast routing (PIM) is deployed.

---

### IGMP

IGMP operates between hosts and their local multicast router (or querier). It is carried directly in IP (protocol number 2) and is not a transport protocol.

#### Versions

| Version | RFC | Key Features |
| --- | --- | --- |
| IGMPv1 | 1112 | Join and periodic query only, no explicit leave |
| IGMPv2 | 2236 | Adds Leave Group message and group-specific query, enabling fast leave |
| IGMPv3 | 3376 (updated by 4604) | Adds source filtering (INCLUDE and EXCLUDE modes) for SSM, reports sent to `224.0.0.22` |

#### Message Types (IGMPv2)

| Message | Sent By | Destination | Purpose |
| --- | --- | --- | --- |
| General Membership Query | Querier | `224.0.0.1` | Ask for all groups on the segment |
| Group-Specific Query | Querier | The group address | Ask if members remain after a Leave |
| Membership Report | Host | The group address | Join or answer a query |
| Leave Group | Host | `224.0.0.2` | Announce departure |

#### Timers (Defaults, IGMPv2)

| Timer | Default | Meaning |
| --- | --- | --- |
| Query Interval | 125 s | Period between general queries |
| Query Response Interval | 10 s | Maximum delay for hosts to respond |
| Group Membership Interval | $2 \times 125 + 10 = 260$ s | Time before a group without reports is considered dead |
| Last Member Query Interval | 1 s | Interval between group-specific queries after a leave |

$$GroupMembershipInterval = (Robustness \times QueryInterval) + QueryResponseInterval,\quad Robustness = 2$$

Timers are configurable, and industrial deployments often shorten the query interval so switch tables refresh and recover faster after topology changes.

#### Join, Query, and Leave Sequence

```mermaid
sequenceDiagram
    participant Src as Multicast Source
    participant SW as Switch (IGMP Snooping)
    participant Q as Querier
    participant R1 as Receiver 1
    participant R2 as Receiver 2 (not joined)
    Q->>SW: General Query to 224.0.0.1
    SW->>R1: Flood query on all ports
    SW->>R2: Flood query on all ports
    R1->>SW: Membership Report for 239.192.1.5
    Note over SW: Learns group 239.192.1.5 is on R1 port and marks router port
    SW->>Q: Forward report toward querier port
    Src->>SW: Multicast stream 239.192.1.5
    SW->>R1: Forward stream
    Note over R2: Receives nothing
    R1->>SW: Leave Group 239.192.1.5
    SW->>R1: Group-specific query (if last member)
    Note over SW: No report received, so port removed from group
```

---

### IGMP Snooping

#### The Problem Without Snooping

A Layer 2 switch has no knowledge of IP groups. It sees a destination MAC in the multicast range, finds no entry in its MAC address table (multicast MACs are never a source address, so they are never learned), and floods the frame to all ports in the VLAN. Consequences:

- Every device receives every multicast stream, including devices that never requested it.
- Low-end devices (drives, sensors, I/O modules) with small CPUs can be overloaded processing unwanted frames.
- Uplinks and slow (10 or 100 Mbit/s) ports can be saturated.

**Example:** Twenty producers each sending 64-byte frames at 1 kHz (about 0.67 Mbit/s each on the wire, counting preamble and gap) generate roughly 13.4 Mbit/s of multicast. Without snooping, every port sees that load, which is about 13% of a 100 Mbit/s access port even if the device needs only one of those streams.

$$Load_{per\ producer} = 84\ \text{B} \times 8 \times 1000\ \text{Hz} = 672{,}000\ \text{bit/s}$$

#### How Snooping Works

The switch inspects IGMP packets that traverse it (typically by punting them to its CPU) and builds a table mapping group to member ports:

1. **Reports and joins:** When a Membership Report for group G arrives on port P, the switch adds P to G's forwarding entry.
2. **Router or querier port:** Ports where queries arrive (or that are statically designated) are marked as mrouter ports, and reports are forwarded to them so upstream devices learn about membership.
3. **Forwarding:** Multicast data for G is forwarded only to member ports and mrouter ports.
4. **Leaves and aging:** A Leave triggers a group-specific query. If no report follows, or if the membership timer expires, the port is removed.
5. **Unknown multicast:** Traffic for groups with no snooping entry is either flooded (default on many switches) or dropped, depending on configuration. Some vendors flood only to mrouter ports.

```mermaid
flowchart LR
    S[Producer 239.192.1.5] --> SW{{Switch with IGMP Snooping}}
    SW -->|Member port| A[Consumer PLC]
    SW -->|Member port| B[Consumer HMI]
    SW -. no forwarding .-> C[Drive - not joined]
    SW -. no forwarding .-> D[I/O Block - not joined]
    Q[IGMP Querier] --> SW
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Multicast forwarding with and without IGMP snooping">
<title>Multicast Forwarding: Flooding vs IGMP Snooping (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" fill="#111">Multicast Forwarding: Flooding vs IGMP Snooping (svg_diagram)</text>

<text x="160" y="50" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Without Snooping</text>

<rect x="120" y="70" width="80" height="34" fill="`#d6eaf8`" stroke="`#1f618d`" />

<text x="160" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Switch</text>

<rect x="20" y="10" width="0" height="0" fill="none" />

<rect x="10" y="150" width="70" height="30" fill="`#fdebd0`" stroke="`#b9770e`" />

<text x="45" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Member</text>

<rect x="90" y="150" width="70" height="30" fill="`#fadbd8`" stroke="`#c0392b`" />

<text x="125" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Non-member</text>

<rect x="170" y="150" width="70" height="30" fill="`#fadbd8`" stroke="`#c0392b`" />

<text x="205" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Non-member</text>

<rect x="250" y="150" width="70" height="30" fill="`#fadbd8`" stroke="`#c0392b`" />

<text x="285" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Non-member</text>

<line x1="140" y1="104" x2="45" y2="150" stroke="`#c0392b`" stroke-width="2" />

<line x1="150" y1="104" x2="125" y2="150" stroke="`#c0392b`" stroke-width="2" />

<line x1="170" y1="104" x2="205" y2="150" stroke="`#c0392b`" stroke-width="2" />

<line x1="180" y1="104" x2="285" y2="150" stroke="`#c0392b`" stroke-width="2" />

<text x="160" y="215" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#c0392b`">Frames flooded to all ports</text>

<text x="480" y="50" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">With IGMP Snooping</text>

<rect x="440" y="70" width="80" height="34" fill="`#d6eaf8`" stroke="`#1f618d`" />

<text x="480" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Switch</text>

<rect x="330" y="150" width="70" height="30" fill="`#d5f5e3`" stroke="`#1e8449`" />

<text x="365" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Member</text>

<rect x="410" y="150" width="70" height="30" fill="`#f2f3f4`" stroke="`#7f8c8d`" />

<text x="445" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Non-member</text>

<rect x="490" y="150" width="70" height="30" fill="`#f2f3f4`" stroke="`#7f8c8d`" />

<text x="525" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Non-member</text>

<rect x="570" y="150" width="62" height="30" fill="`#d5f5e3`" stroke="`#1e8449`" />

<text x="601" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Member</text>

<line x1="460" y1="104" x2="365" y2="150" stroke="`#1e8449`" stroke-width="2" />

<line x1="500" y1="104" x2="601" y2="150" stroke="`#1e8449`" stroke-width="2" />

<text x="480" y="215" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#1e8449`">Frames sent only to member ports</text>

</svg>

#### IGMP Querier

Snooping depends on regular queries to refresh membership. In a purely Layer 2 industrial network with no multicast router, no device generates queries. The consequence is that after the initial group membership timer (around 260 s by default) the switch ages out entries, and multicast delivery may stop or revert to flooding, depending on the vendor. The fix is to enable an **IGMP snooping querier** on one switch per VLAN (usually the core or distribution switch, chosen through lowest-IP election among queriers).

Design rules:

- Exactly one active querier per VLAN and subnet.
- The querier's source IP should be a valid address in the subnet (some switches send queries from `0.0.0.0`, which certain devices ignore [Unverified: behavior depends on device stack]).
- Match the IGMP version (v2 or v3) to what the endpoint devices support. Many legacy industrial devices only support IGMPv2.

#### Fast Leave (Immediate Leave)

When only one receiver is connected per port (typical in industrial access layers), the switch can drop the port from the group immediately on a Leave rather than sending group-specific queries and waiting. This reduces the time unwanted traffic continues to flow to a device that has stopped consuming.

Fast leave is unsafe on ports with multiple receivers (for example an unmanaged switch downstream), because one host's Leave would cut off the others.

#### Example Configuration (Cisco IOS-Style)



```
! Enable snooping globally and per VLAN
ip igmp snooping
ip igmp snooping vlan 10

! Enable the switch as a querier for VLAN 10
ip igmp snooping querier
ip igmp snooping querier address 192.168.10.1
ip igmp snooping vlan 10 querier
ip igmp snooping querier query-interval 30

! Fast leave on an access interface with a single device
interface GigabitEthernet1/0/5
 switchport access vlan 10
 ip igmp snooping vlan 10 immediate-leave

! Drop unknown multicast rather than flooding (platform dependent)
ip igmp snooping vlan 10 flood-unknown disable

! Verification
show ip igmp snooping groups
show ip igmp snooping querier
show ip igmp snooping mrouter
```

Command syntax varies by vendor, platform, and software version. Consult the specific switch documentation. Industrial switch vendors (Hirschmann, Moxa, Siemens SCALANCE, Cisco IE) use different command-line and web-interface options for the same functions.

---

### Industrial Protocol Use Cases

#### EtherNet/IP Implicit (Class 1) I/O

- Transport: UDP port 2222, with data encapsulated in the CIP Common Packet Format.
- Producers typically send multicast (or unicast, when configured as point-to-point) at the RPI, commonly between 2 ms and 100 ms.
- Multicast address range and TTL are configured through the TCP/IP Interface Object (class `0xF5`), whose attributes include multicast configuration and TTL.
- Without IGMP snooping, every I/O multicast stream reaches every port. This is a widely documented cause of communication faults on EtherNet/IP networks with many adapters.
- Unicast-only configuration (point-to-point connections) avoids the need for snooping but increases producer load and bandwidth when multiple consumers exist.

#### OPC UA PubSub over UDP

- Publishers send NetworkMessages to a multicast group (for example `opc.udp://239.0.0.1:4840`) or to a unicast address.
- IGMP snooping is needed to keep traffic away from uninterested subscribers.
- Related Layer 2 alternative: PubSub over Ethernet (`opc.eth://`) using multicast MAC addresses and VLAN priority, often combined with TSN.

#### IEC 61850 GOOSE and Sampled Values

- These are Layer 2 multicast Ethernet frames (EtherTypes `0x88B8` GOOSE and `0x88BA` SV), not IP/UDP. IGMP does not apply because there is no IP layer.
- Switches control the flooding through VLAN segmentation and static multicast MAC filters, or through GMRP or MMRP-style dynamic registration on some platforms.
- Mentioned here because it is often confused with IP multicast.

#### PROFINET

- PROFINET RT cyclic data uses Layer 2 frames (EtherType `0x8892`), and IO Controller and Device relations are normally unicast at Layer 2 for RT_Class_1. Multicast or broadcast appear in DCP discovery and in specific configurations such as Media Redundancy or Shared Devices.
- Cyclic I/O does not depend on IGMP snooping. The UDP portion (RPC on port 34964) is unicast.

#### Time Synchronization (PTP and NTP)

- IEEE 1588 PTP over UDP uses ports 319 (event) and 320 (general) and multicast group `224.0.1.129` (default domain) for IPv4.
- Switches without PTP awareness (boundary or transparent clock) add variable queueing delay to sync messages, degrading accuracy. In addition, PTP multicast should not be filtered by snooping tables incorrectly.
- Layer 2 PTP profiles (for example IEEE 802.1AS and the power-utility profile) use multicast MAC `01:80:C2:00:00:0E` or `01:1B:19:00:00:00`.

---

### Troubleshooting Multicast and IGMP

#### Common Faults

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Multicast works for about 4 to 5 minutes, then stops | No querier, membership timer expired | `show ip igmp snooping querier`, enable a querier |
| Multicast reaches all ports | Snooping disabled on VLAN, or group maps into `224.0.0.x` MAC range | Snooping status, group address planning |
| Consumer never receives data | Consumer did not send a Report, or wrong IGMP version, or the switch is blocking reports | Packet capture on consumer port, filter `igmp` |
| Duplicate or unexpected traffic on some ports | Overlapping IP-to-MAC mappings (32:1 ambiguity) | Compare lower 23 bits of groups |
| Intermittent loss after topology change | Mrouter port not relearned after redundancy switchover (RSTP, MRP) | Timer settings, static mrouter ports |
| Traffic stops after leaving one of two receivers behind an unmanaged switch | Fast leave enabled on a shared port | Disable immediate-leave on that port |
| Multiple queriers | Overlapping querier configurations | Election result, one querier per VLAN |

#### Wireshark Display Filters

| Filter | Purpose |
| --- | --- |
| `igmp` | All IGMP messages |
| `igmp.type == 0x11` | Membership Queries |
| `igmp.type == 0x16` | IGMPv2 Membership Reports |
| `igmp.type == 0x17` | IGMPv2 Leave Group |
| `igmp.type == 0x22` | IGMPv3 Membership Reports |
| `eth.dst[0:3] == 01:00:5e` | Any IPv4 multicast frames |
| `udp.port == 2222` | EtherNet/IP implicit I/O |
| `ip.dst == 239.192.1.5` | Traffic for one group |

#### Command-Line Verification on Linux

```bash
# Groups this host has joined
ip maddr show dev eth0
cat /proc/net/igmp

# Force IGMP version for a compatibility test
sudo sysctl -w net.ipv4.conf.eth0.force_igmp_version=2

# Capture IGMP and multicast data
sudo tcpdump -i eth0 -n 'igmp or (dst net 239.0.0.0/8)'
```

---

### Design Guidance

1. **Enable IGMP snooping and a single querier on every VLAN that carries IP multicast.**
2. **Plan group addresses** inside `239.0.0.0/8`, avoiding overlap of the lower 23 bits between groups in the same VLAN, and avoiding `x.0.0.y` and `x.128.0.y` patterns.
3. **Segment by VLAN** so that multicast domains remain small, and separate I/O multicast from IT traffic.
4. **Use fast leave only on single-host access ports.**
5. **Limit multicast TTL** to 1 unless routing across subnets is deliberately designed (PIM sparse or dense mode, plus IGMP on routers).
6. **Prefer unicast for small numbers of consumers** if device or switch limitations make multicast fragile.
7. **Apply QoS** (802.1p priority or DSCP marking) so cyclic UDP traffic gets priority over bulk traffic.
8. **Rate-limit or storm-control** multicast and broadcast on access ports to protect end devices from faults.
9. **Test failover** under redundancy protocols (RSTP, MRP, PRP/HSR) to confirm the multicast tables and querier behave correctly after topology changes.
10. **Document and monitor** switch IGMP tables, querier identity, and multicast bandwidth per VLAN.

**Conclusion**

UDP supplies the low-overhead, connectionless transport required by cyclic industrial communication, and multicast lets one producer feed multiple consumers efficiently. Because a Layer 2 switch floods multicast by default, IGMP snooping with a properly configured querier is essential to confine streams to interested receivers and protect resource-constrained devices. Most real-world failures trace back to a missing querier, mismatched IGMP versions, overlapping multicast MAC mappings, or misapplied fast leave. Exact defaults and command syntax differ by vendor and firmware, so validate behavior on the target hardware.

**Related Topics**

- IGMPv3 Source-Specific Multicast and PIM Routing
- MLD Snooping for IPv6 Multicast
- VLANs and 802.1Q/802.1p Priority Tagging
- Quality of Service and DSCP Marking
- Storm Control and Broadcast Domain Design
- EtherNet/IP CIP Implicit Messaging and RPI Tuning
- OPC UA PubSub Transport Mappings
- IEEE 1588 Precision Time Protocol
- Time-Sensitive Networking (TSN) Traffic Shaping
- Redundancy Protocols (RSTP, MRP, PRP, HSR) and Multicast Convergence