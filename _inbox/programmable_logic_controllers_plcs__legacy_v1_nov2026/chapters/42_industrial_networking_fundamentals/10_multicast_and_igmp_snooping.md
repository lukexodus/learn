## Multicast and IGMP Snooping


### Introduction and Industrial Context

Ethernet networks deliver data in three basic ways:

| Delivery type | Description | Example |
| --- | --- | --- |
| Unicast | One sender to one receiver | A SCADA server reading tags from one PLC |
| Broadcast | One sender to every device in the broadcast domain | ARP requests, DHCP discovery |
| Multicast | One sender to a selected group of receivers | A producer sending cyclic I/O data to several consumers |

Multicast is attractive when the same data must reach several devices, because the sender transmits a single stream regardless of how many receivers exist. In industrial networks, **EtherNet/IP implicit (produced/consumed) I/O** can use multicast, as can time synchronization (PTP), some drive and motion protocols, video streams, and various discovery mechanisms.

The difficulty is that a Layer 2 switch, by default, treats multicast like broadcast and **floods** it out every port in the VLAN. A few multicast I/O streams can then saturate slow device ports, raise CPU load on controllers and drives, and cause connection timeouts. **IGMP snooping** is the switch feature that prevents this by forwarding multicast only to ports that have asked for it.

Two concepts this topic builds on:

- A **MAC address table** (forwarding database) maps unicast MAC addresses to switch ports, learned from the source address of incoming frames. Multicast destination addresses are never learned this way, since they never appear as a source address.
- A **VLAN** is a logical Layer 2 broadcast domain. Multicast flooding is confined to the VLAN where it originates unless a router forwards it.

> Features, defaults, command syntax, and menu names vary by vendor, model, and firmware. Confirm details in the manufacturer's documentation for the exact equipment in use.

**Key Points**

- Without multicast control, a switch floods multicast traffic to every port in the VLAN, which can overload constrained devices.
- IGMP snooping lets a switch learn which ports have interested receivers and forward multicast only there.
- IGMP snooping needs an **IGMP querier** on each VLAN, or group memberships age out and multicast delivery stops.
- Multicast crossing subnets requires multicast routing (for example PIM), which is configured separately from snooping.
- Many problems blamed on "the network" in EtherNet/IP systems trace back to a missing querier, snooping disabled on one switch, or mismatched multicast settings.

---

### IPv4 Multicast Addressing

#### Address Range

IPv4 multicast addresses occupy `224.0.0.0/4`, which is `224.0.0.0` through `239.255.255.255`. These are **destination-only** addresses. They identify a group, never a single host, and never appear as a source address.

| Range | Name | Use |
| --- | --- | --- |
| `224.0.0.0/24` | Link-local (local network control block) | Routing protocols, IGMP, and similar. Never forwarded by routers. TTL is typically 1 |
| `224.0.1.0` – `238.255.255.255` | Globally scoped (internetwork control and others) | Assigned by IANA for specific uses |
| `232.0.0.0/8` | Source-Specific Multicast (SSM) | Used with IGMPv3 source filtering |
| `239.0.0.0/8` | Administratively scoped | Private use inside an organization, analogous to RFC 1918 for unicast |

Well-known link-local groups include:

| Address | Purpose |
| --- | --- |
| `224.0.0.1` | All hosts on the local network |
| `224.0.0.2` | All routers on the local network |
| `224.0.0.22` | IGMPv3 membership reports |
| `224.0.0.251` | mDNS |
| `224.0.1.129` | PTPv2 (primary) |

Industrial multicast groups should normally come from the administratively scoped block `239.0.0.0/8`. EtherNet/IP devices commonly derive their default multicast addresses from a vendor-defined algorithm within the `239.192.0.0/16` portion. [Unverified: confirm the exact allocation scheme and any configurable base address in the current ODVA specification and the device documentation.]

#### Mapping Multicast IP Addresses to MAC Addresses

Ethernet delivers frames using MAC addresses, so each IPv4 multicast address maps to a multicast MAC address in the range `01:00:5E:00:00:00` to `01:00:5E:7F:FF:FF`.

The rule is: place the fixed prefix `01:00:5E` in the first 24 bits, set the next bit to 0, and copy the **low-order 23 bits** of the IP address into the remaining 23 bits.

**Example**

Map `239.192.1.5` to its MAC address.

| Step | Value |
| --- | --- |
| IP in binary | `11101111.11000000.00000001.00000101` |
| Low 23 bits | `1000000.00000001.00000101` (that is, drop the first 9 bits) |
| Second octet low 7 bits | `192 = 11000000`, keep `1000000` = `0x40` |
| Third octet | `1` = `0x01` |
| Fourth octet | `5` = `0x05` |

**Output**

MAC address: `01:00:5E:40:01:05`

Only 23 of the 28 variable bits of an IPv4 multicast address are used, so 5 bits are lost. As a result, $2^{5} = 32$ different IP multicast groups map to the same MAC address.

$$N_{overlap} = 2^{28 - 23} = 32$$

This **address overlap** matters in industrial networks: a switch that forwards on MAC address alone (as basic IGMP snooping implementations do) cannot distinguish groups that share a MAC, so a port subscribed to one group may also receive traffic for another group that maps to the same MAC. Planning multicast addresses so that active groups do not collide in the low 23 bits avoids this. For example, `239.192.1.5` and `239.64.1.5` map to the same MAC (`01:00:5E:40:01:05`).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 270" width="800" height="270" font-family="monospace">
<rect x="0" y="0" width="800" height="270" fill="#ffffff" />
<text x="400" y="24" font-size="16" text-anchor="middle" fill="#111111" font-weight="bold">IPv4 Multicast to MAC Mapping: 239.192.1.5 (svg_diagram)</text>
<text x="20" y="52" font-size="13" fill="#111111">IPv4 address (32 bits)</text>
<rect x="20" y="60" width="90" height="40" fill="#e6e6e6" stroke="#111111" />
<rect x="110" y="60" width="190" height="40" fill="#cfe3ff" stroke="#111111" />
<rect x="300" y="60" width="200" height="40" fill="#ffd9b3" stroke="#111111" />
<rect x="500" y="60" width="280" height="40" fill="#ffd9b3" stroke="#111111" />
<text x="65" y="85" font-size="13" text-anchor="middle" fill="#111111">1110 + 5 bits</text>
<text x="205" y="85" font-size="12" text-anchor="middle" fill="#111111">dropped bits (5 + 4)</text>
<text x="400" y="85" font-size="12" text-anchor="middle" fill="#111111">low 23 bits start here</text>
<text x="640" y="85" font-size="12" text-anchor="middle" fill="#111111">copied into MAC low 23 bits</text>
<text x="20" y="135" font-size="13" fill="#111111">Multicast MAC (48 bits)</text>
<rect x="20" y="143" width="240" height="40" fill="#9cc2ff" stroke="#111111" />
<rect x="260" y="143" width="30" height="40" fill="#e6e6e6" stroke="#111111" />
<rect x="290" y="143" width="490" height="40" fill="#ffbf80" stroke="#111111" />
<text x="140" y="168" font-size="13" text-anchor="middle" fill="#111111">01:00:5E (fixed prefix)</text>
<text x="275" y="168" font-size="13" text-anchor="middle" fill="#111111">0</text>
<text x="535" y="168" font-size="13" text-anchor="middle" fill="#111111">23 bits from the IP address</text>
<text x="20" y="215" font-size="14" fill="#111111">239.192.1.5 -&gt; 01:00:5E:40:01:05</text>
<text x="20" y="240" font-size="13" fill="#111111">32 IP groups share each multicast MAC address (5 bits are discarded)</text>
</svg>

---

### Why Multicast Floods Without Snooping

When a switch receives a frame whose destination MAC is a multicast address, it finds no entry in its MAC table, because multicast MACs are never learned as sources. It therefore floods the frame out all ports in the VLAN, exactly like an unknown unicast or broadcast.

**Example: the cost of flooding**

A producer sends an I/O stream of 100 packets per second, each 200 bytes of payload plus headers (about 250 bytes on the wire). A single stream is:

$$R = 100 \times 250 \times 8 = 200{,}000 \text{ bit/s} = 0.2\ \text{Mbit/s}$$

With 40 such producers in one VLAN, every port receives:

$$R_{port} = 40 \times 0.2 = 8\ \text{Mbit/s}$$

On a 100 Mbit/s device port, that is 8 percent of the link. It is also 4,000 packets per second that each device must receive and process (or at least discard in hardware or software). A device with a small embedded CPU, such as a drive or compact I/O block, may be disturbed by such a load even though the bandwidth looks low. Without snooping, a device that is not a member of any group still receives all of it.

```mermaid
flowchart LR
    P["Producer - sends to 239.192.1.5"] --> SW["Switch without IGMP snooping"]
    SW --> C1["Consumer - member of group"]
    SW --> D1["Drive - not a member, still receives traffic"]
    SW --> D2["Remote I/O - not a member, still receives traffic"]
    SW --> H["HMI - not a member, still receives traffic"]
```

---

### Internet Group Management Protocol (IGMP)

IGMP is the protocol hosts use to tell the local network which multicast groups they want to receive. It operates between hosts and the nearest multicast router (or querier). It is carried directly in IP packets (IP protocol number 2) with a TTL of 1, so it never leaves the local segment.

#### IGMP Versions

| Version | Defined in | Key characteristics |
| --- | --- | --- |
| IGMPv1 | RFC 1112 | Basic join. No explicit leave message. Memberships expire by timeout only |
| IGMPv2 | RFC 2236 | Adds explicit **Leave Group** messages and group-specific queries. Most common in industrial networks |
| IGMPv3 | RFC 3376 | Adds **source filtering** (include or exclude lists of source addresses), enabling Source-Specific Multicast. Reports go to `224.0.0.22` |

Devices on one VLAN may use different versions, and the querier and switches must cope with the mix. Many industrial devices support IGMPv2, and some support v3. [Unverified: check each device and switch for the IGMP versions it supports and for how it handles version mixing.]

#### IGMPv2 Message Types

| Message | Sent by | Sent to | Purpose |
| --- | --- | --- | --- |
| General Membership Query | Querier | `224.0.0.1` | Asks "which groups have members on this network?" |
| Group-Specific Query | Querier | The group address | Asks whether anyone still wants one particular group (sent after a Leave) |
| Membership Report | Host | The group address | Joins a group, or answers a query |
| Leave Group | Host | `224.0.0.2` | Announces the host no longer wants the group |

#### Join and Leave Behavior

1. A host that wants a group sends an **unsolicited Membership Report** for it (a join).
2. The querier periodically sends **General Queries**. Each host that is a member starts a random timer within the maximum response time and sends a report when it expires. If it hears another host report the same group first, it suppresses its own report (report suppression, which IGMPv3 removes).
3. When a host leaves, it sends a **Leave Group** message. The querier responds with Group-Specific Queries to check whether other members remain. If none answer, the group is removed.

```mermaid
sequenceDiagram
    participant Q as Querier
    participant H1 as Host 1
    participant H2 as Host 2
    H1->>Q: Membership Report for 239.192.1.5 (join)
    Q->>H1: General Query (periodic, to 224.0.0.1)
    Q->>H2: General Query (periodic, to 224.0.0.1)
    H1->>Q: Membership Report for 239.192.1.5
    H1->>Q: Leave Group for 239.192.1.5
    Q->>H1: Group-Specific Query for 239.192.1.5
    Note over Q: No report received - group removed
```

#### IGMP Timers and Defaults

The following are the typical IGMPv2 defaults from the RFC. Actual products may use different values.

| Parameter | Typical default | Meaning |
| --- | --- | --- |
| Query interval | 125 seconds | Time between General Queries |
| Query response interval | 10 seconds | Maximum time hosts wait before responding |
| Robustness variable | 2 | Tolerance for packet loss |
| Last member query interval | 1 second | Time between Group-Specific Queries after a Leave |

The group membership interval, after which a group with no reports is removed, is:

$$T_{membership} = (\text{robustness} \times \text{query interval}) + \text{response interval}$$

With the defaults above:

$$T_{membership} = (2 \times 125) + 10 = 260\ \text{seconds}$$

A switch that does not see a report for a group for about 260 seconds removes the port from that group, and multicast delivery to that port stops. If there is no querier, hosts never receive queries, so they never refresh their reports, and the groups time out. This is the classic failure mode for IGMP snooping without a querier.

#### Querier Election

Only one device per VLAN acts as the active **querier**. When several devices are capable, they elect the one with the **lowest IP address** as querier (in IGMPv2). The others stay silent but monitor, and take over if the querier disappears.

---

### IGMP Snooping

#### What It Does

IGMP snooping is a switch feature, not part of the IGMP protocol itself. The switch inspects IGMP messages that pass through it and builds a table of which ports lead to members of which groups. It then forwards each multicast stream only to the ports in the corresponding group entry, plus the ports that lead to a router or querier.

| Snooped event | Switch action |
| --- | --- |
| Membership Report seen on port X | Add port X to the group entry (or refresh it) |
| Leave Group seen on port X | Check whether other members remain (depending on configuration, send a Group-Specific Query or remove the port quickly) |
| Query seen on port Y | Mark port Y as a **router port (mrouter port)** where queriers or multicast routers sit |
| Entry timer expires without a refresh | Remove the port from the group |

The switch always forwards multicast data to router ports, since multicast routers or queriers must receive all group traffic to forward it onward. Control traffic in the `224.0.0.0/24` block is typically flooded regardless of snooping, because many local protocols depend on it.

```mermaid
flowchart LR
    P["Producer - sends to 239.192.1.5"] --> SW["Switch with IGMP snooping"]
    SW --> C1["Consumer - joined group, receives stream"]
    SW -. "no traffic" .-> D1["Drive - not a member"]
    SW -. "no traffic" .-> D2["Remote I/O - not a member"]
    SW -. "no traffic" .-> H["HMI - not a member"]
```

#### The IGMP Snooping Table

A snooping switch keeps entries that associate a group (or its multicast MAC) with a set of ports.

**Example (conceptual display)**

| VLAN | Group | Member ports | Router ports |
| --- | --- | --- | --- |
| 31 | 239.192.1.5 | 3, 7 | 24 |
| 31 | 239.192.1.9 | 7, 12 | 24 |
| 32 | 239.192.2.5 | 4 | 24 |

Port 24 is the uplink toward the querier, so it receives all multicast traffic for the VLAN.

#### IGMP Querier on Switches

In a typical plant, the querier is a router or Layer 3 switch with a VLAN interface. In an isolated control network where no router exists in the VLAN, **a managed switch must be configured to act as the querier**, otherwise snooping tables time out.

Rules for a reliable design:

| Rule | Reason |
| --- | --- |
| Exactly one querier per VLAN (others in standby) | Multiple active queriers cause confusion. Election normally resolves this, but mixed vendor behavior can differ |
| Enable the querier on the switch with the lowest IP address if you want it to win predictably | Election by lowest IP address |
| Give the querier switch an IP address in that VLAN | Queries need a source IP address, and some switches send queries with source `0.0.0.0` if none is configured, which other devices may ignore |
| Configure the same IGMP version across devices where possible | Avoids version fallback and compatibility surprises |
| Enable snooping on every switch in the multicast path | A single switch with snooping disabled floods the whole segment behind it |
| Enable snooping and the querier on the **same VLAN** that carries the multicast | Settings are per VLAN on most platforms |

#### Handling of Unknown Multicast

An important vendor-specific setting is how the switch treats multicast groups that have no snooping entry (for example, a stream sent before any receiver has joined, or a protocol that does not use IGMP).

| Option | Behavior | Effect |
| --- | --- | --- |
| Flood unknown multicast | Forward to all ports in the VLAN | Safe for non-IGMP protocols, but can flood |
| Drop unknown multicast | Discard until a member appears | Efficient, but can break protocols that do not send IGMP reports |
| Forward only to router ports | Send unknown groups only toward routers | Common compromise |

Industrial protocols that use multicast without IGMP (some discovery and synchronization mechanisms) can fail if unknown multicast is dropped. Check which protocols run on the network before changing this setting.

#### Fast Leave (Immediate Leave)

When a Leave arrives, a snooping switch normally waits for the Group-Specific Query exchange to confirm no other members exist on that port. **Fast leave** (or immediate leave) removes the port immediately on a Leave message. It is only safe on ports with a **single receiver**, because if several hosts share the port (through a downstream hub or unmanaged switch), a leave from one would cut off the others. On device-level ports connecting a single industrial device, fast leave reduces unnecessary traffic after a connection closes. Support and defaults vary by vendor.

#### Multicast Flooding Across Daisy Chains and Rings

Many industrial devices contain an embedded two-port switch. These may or may not implement IGMP snooping. A device with no snooping forwards multicast out its second port, so a line or ring of such devices passes the full multicast load along the chain. [Inference: if a chain of embedded switches is attached to a snooping switch, the snooping benefit ends at the first non-snooping device, so check the product documentation for each device in the line.]

---

### Multicast in Industrial Protocols

| Protocol or function | Multicast use | Notes |
| --- | --- | --- |
| EtherNet/IP implicit I/O (CIP produced/consumed) | Producers can send to a multicast group, and consumers join it. Unicast is also supported | Multicast is the default for many producers, and is configurable (unicast or multicast) per connection in many products. Check each device |
| PTP / IEEE 1588 | Uses multicast groups such as `224.0.1.129` in the default UDP/IPv4 profile | Transparent and boundary clocks may handle these groups specially. Follow the PTP profile requirements |
| PROFINET | RT cyclic frames are Layer 2 and use unicast or special multicast MAC addresses, not IP multicast | Not controlled by IGMP snooping. PROFINET uses its own mechanisms, so IGMP snooping settings usually do not affect it, though some switches have separate multicast filtering that does. [Unverified: confirm with the vendor] |
| Modbus TCP | None. Unicast TCP only | Not affected by IGMP snooping |
| OPC UA | Discovery can use multicast (mDNS). PubSub can use UDP multicast | Check the configuration of the specific stack |
| Video and camera streaming | Often multicast RTP streams | High bandwidth, so plan snooping and sizing carefully |
| mDNS, SSDP, LLMNR and similar discovery | Link-local multicast in `224.0.0.0/24` or a few fixed addresses | Normally flooded. Not helped by snooping |

#### EtherNet/IP Multicast Details

In EtherNet/IP, a connection from a producer to consumers can carry I/O data in UDP packets sent to port `2222`. When multicast is used:

- The producer's multicast address is allocated by the device according to its configuration, and the consumers join that group using IGMP.
- Many devices send IGMP Membership Reports when a connection opens, and Leave messages when it closes.
- The **IP TTL** of multicast packets is set by the producer. Some products default to a TTL of 1, which prevents multicast from being routed. If I/O must cross a routed boundary, the TTL must be raised in the device configuration, and multicast routing must be enabled. Many designs avoid this by keeping multicast I/O within one VLAN.
- Unicast can be selected for a connection to avoid multicast entirely. This is simpler where there is only one consumer per producer, or where the network cannot be configured for multicast control. It costs bandwidth when several consumers need the same data, because the producer sends separate copies.

| Choice | Advantages | Disadvantages |
| --- | --- | --- |
| Multicast I/O with IGMP snooping | One stream serves many consumers. Efficient with several consumers | Requires snooping and a querier on every switch. More complex to troubleshoot |
| Unicast I/O | No multicast infrastructure needed. Simple behavior | Sender duplicates data for each consumer. Not suitable for large fan-out |
| Multicast without snooping | Works out of the box on any switch | Floods every port. Acceptable only for tiny, closed networks |

---

### Multicast Routing (Overview)

IGMP snooping operates inside one VLAN. To move multicast **between subnets**, routers must run a multicast routing protocol.

| Component | Role |
| --- | --- |
| IGMP (host to router) | Tells the local router which groups have members on each interface |
| PIM (Protocol Independent Multicast) | Builds multicast distribution trees between routers. Common modes are PIM Sparse Mode and PIM Dense Mode |
| Rendezvous Point (RP) | In PIM sparse mode, a meeting point where sources and receivers find each other |
| RPF (Reverse Path Forwarding) check | A router accepts a multicast packet only if it arrives on the interface it would use to reach the source, preventing loops |
| TTL scoping | A packet's TTL limits how many router hops it can cross |

Most plant-floor designs avoid multicast routing by keeping a producer and its consumers in a single VLAN. If I/O must cross VLANs, the design needs PIM configured on the Layer 3 devices, correct TTL values, an RP where required, and firewall rules that permit multicast. This adds complexity, so prefer unicast connections across routed boundaries where feasible.

---

### Design Guidelines

- **Decide the delivery method per connection.** Use unicast where a producer has one consumer, and multicast only where several consumers share the data.
- **Keep multicast within a VLAN** where possible, so no multicast routing is needed.
- **Enable IGMP snooping on every switch in the path**, on the same VLAN as the traffic.
- **Provide exactly one querier per VLAN.** Use a router or Layer 3 switch if one exists in the VLAN, or configure a managed switch as the querier.
- **Give the querier an IP address in the VLAN** and ensure it wins the election predictably.
- **Plan multicast address allocation** from `239.0.0.0/8`, and avoid groups that map to the same multicast MAC as other active groups (the low 23 bits of the IP address).
- **Segment high-volume multicast** such as video into its own VLAN so it cannot flood control devices.
- **Use QoS** to protect cyclic I/O when multicast and bulk traffic share links.
- **Check embedded switches** in field devices for snooping support, and keep lines of non-snooping devices short.
- **Document** the multicast groups, producers, consumers, and which switch is the querier.
- **Test with real traffic**, including failover of the querier and of redundant paths.

#### Redundancy and Querier Failover

In a ring or redundant topology, a topology change (for example, when a spanning tree or ring protocol reconfigures) can leave stale multicast entries pointing at the old path. Switches handle this in different ways:

- Some send out general queries after a topology change so hosts report again quickly.
- Some flush the snooping table.
- Some rely on hosts' periodic reports.

[Inference: after a ring recovery, multicast I/O can take longer to resume than unicast I/O, depending on how the switch handles snooping tables during the change. Measure recovery of multicast I/O during commissioning rather than assuming it matches the ring recovery time.]

If the querier fails, a standby querier takes over after the "other querier present" timeout, which is typically longer than the query interval. Reducing the query interval shortens recovery, at the cost of more IGMP traffic. In many industrial systems, a shorter query interval than the 125-second default is used. [Unverified: confirm the vendor's recommended query interval, because the right value depends on the application and the device behavior.]

---

### Configuration Examples

#### Conceptual Switch Configuration (Cisco IOS Style)

Syntax differs across vendors. The example shows the logic only.



```
ip igmp snooping
ip igmp snooping vlan 31

ip igmp snooping querier
ip igmp snooping querier address 10.20.31.2
ip igmp snooping vlan 31 immediate-leave

interface Vlan31
 ip address 10.20.31.2 255.255.255.0

interface GigabitEthernet1/0/3
 description PLC producer
 switchport mode access
 switchport access vlan 31
```

Useful verification commands in the same style:



```
show ip igmp snooping groups
show ip igmp snooping querier
show ip igmp snooping mrouter
show ip igmp snooping vlan 31
```

#### Layer 3 Switch With a PIM-Enabled VLAN Interface (Conceptual)



```
ip multicast-routing
interface Vlan31
 ip address 10.20.31.1 255.255.255.0
 ip pim sparse-mode
 ip igmp version 2
```

This is only needed if multicast must cross VLAN boundaries.

#### Linux Host: Joining a Group and Viewing Memberships



```
ip maddr show dev eth0
cat /proc/net/igmp
```

#### Windows Host: Viewing Multicast Memberships



```
netsh interface ip show joins
```

---

### Code Examples

#### Python: Mapping an IPv4 Multicast Address to a MAC Address

```python
import ipaddress

def multicast_mac(ip: str) -> str:
    addr = ipaddress.IPv4Address(ip)
    if not addr.is_multicast:
        raise ValueError("Not a multicast address")
    low23 = int(addr) & 0x7FFFFF
    mac = 0x01005E000000 | low23
    return ":".join(f"{(mac >> s) & 0xFF:02x}" for s in range(40, -8, -8))

for g in ["239.192.1.5", "239.64.1.5", "224.0.0.251"]:
    print(g, "->", multicast_mac(g))
```

**Output**



```
239.192.1.5 -> 01:00:5e:40:01:05
239.64.1.5 -> 01:00:5e:40:01:05
224.0.0.251 -> 01:00:5e:00:00:fb
```

`239.192.1.5` and `239.64.1.5` map to the same MAC address, which shows the 32-to-1 overlap.

#### Python: Detecting Multicast MAC Collisions in a Group Plan

```python
import ipaddress
from collections import defaultdict

groups = ["239.192.1.5", "239.192.1.6", "239.64.1.5", "239.192.2.5", "239.128.1.6"]

def mac_key(ip):
    return int(ipaddress.IPv4Address(ip)) & 0x7FFFFF

by_mac = defaultdict(list)
for g in groups:
    by_mac[mac_key(g)].append(g)

for key, members in by_mac.items():
    if len(members) > 1:
        print(f"MAC suffix {key:06x} shared by: {members}")
print("Check complete")
```

**Output**



```
MAC suffix 400105 shared by: ['239.192.1.5', '239.64.1.5']
MAC suffix 400106 shared by: ['239.192.1.6', '239.128.1.6']
Check complete
```

#### Python: Computing IGMP Group Membership Interval

```python
def membership_interval(robustness: int, query_interval: int, response_interval: int) -> int:
    return robustness * query_interval + response_interval

print(membership_interval(2, 125, 10))
print(membership_interval(2, 30, 10))
```

**Output**



```
260
70
```

A shorter query interval (30 seconds) reduces the membership timeout from 260 seconds to 70 seconds.

#### Python: Estimating Flooded Multicast Load per Port

```python
def flood_load_mbps(streams: int, pkts_per_sec: int, wire_bytes: int) -> float:
    return streams * pkts_per_sec * wire_bytes * 8 / 1_000_000

load = flood_load_mbps(streams=40, pkts_per_sec=100, wire_bytes=250)
print(f"Flooded load per port: {load:.1f} Mbit/s")
print(f"Share of a 100 Mbit/s port: {load / 100:.0%}")
print(f"Packets per second per port: {40 * 100}")
```

**Output**



```
Flooded load per port: 8.0 Mbit/s
Share of a 100 Mbit/s port: 8%
Packets per second per port: 4000
```

#### Python: Joining a Multicast Group and Receiving Data

```python
import socket
import struct

GROUP = "239.192.1.5"
PORT = 2222

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
sock.bind(("", PORT))

mreq = struct.pack("4s4s", socket.inet_aton(GROUP), socket.inet_aton("0.0.0.0"))
sock.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, mreq)
sock.settimeout(5)

try:
    data, addr = sock.recvfrom(2048)
    print(f"Received {len(data)} bytes from {addr}")
except socket.timeout:
    print("No multicast data received within 5 seconds")
```

**Output (example, depends on whether a producer is sending)**



```
No multicast data received within 5 seconds
```

The `IP_ADD_MEMBERSHIP` call makes the host send an IGMP Membership Report, which a snooping switch uses to open the port to the group. Binding to port `2222` on a machine that also runs EtherNet/IP software may conflict with it, so use a test port in practice.

#### Python: Sending a Test Multicast Packet

```python
import socket

GROUP = "239.192.1.5"
PORT = 5005

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
sock.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_TTL, 1)
sock.sendto(b"multicast test", (GROUP, PORT))
print("Sent test packet to", GROUP)
```

**Output**



```
Sent test packet to 239.192.1.5
```

A TTL of 1 keeps the packet inside the local network. Use test groups and ports that do not collide with production traffic.

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| I/O connections work for a few minutes, then time out | No querier. Snooping entries expire after the membership interval | Enable a querier on the VLAN and verify it with the switch's querier status |
| Multicast reaches all ports (devices that are not members see the stream) | Snooping disabled on a switch in the path, disabled for that VLAN, or a non-snooping device in the line | Enable snooping on every switch and the correct VLAN, check embedded switches in field devices |
| Consumer receives no data, but the producer is sending | Receiver not joined, receiver port not in the snooping table, or unknown multicast is dropped | Check the snooping group table, verify the receiver sends reports, review unknown-multicast handling |
| Multicast works on one switch, not across an uplink | Uplink port not recognized as a router port, so the stream is not forwarded toward the consumers | Verify the querier is reachable through the uplink, or set the port as a static mrouter port |
| Multicast stops after a ring or spanning tree change | Stale snooping table or no query after the topology change | Check the switch's topology-change handling, shorten the query interval, retest failover |
| Two switches both send queries | Multiple active queriers | Configure one querier and rely on election, or disable the querier on the others |
| Querier election picks an unintended switch | The lowest IP address wins | Adjust querier addresses, or disable the querier on the unwanted switch |
| Multicast works within a VLAN but not across subnets | No multicast routing, TTL of 1 on packets, or firewall blocking | Enable PIM on routers, raise the TTL in the producer, permit multicast in firewall rules, or use unicast |
| Streams arrive at some devices that should not receive them | Multicast MAC overlap between groups | Re-plan group addresses so active groups differ in the low 23 bits |
| Fast-leave causes dropouts on a shared port | Several hosts behind one port, and one leaves | Disable fast leave on ports with more than one receiver |
| Devices with low CPU capacity drop connections during bursts | Flooded multicast load | Enable snooping, move high-volume streams to their own VLAN, or use unicast connections |
| Link utilization on all ports is high with little unicast traffic | Multicast flood from a source such as a video stream | Capture traffic, identify the source, apply snooping or a separate VLAN |
| PTP or discovery stops working after enabling snooping with "drop unknown multicast" | Protocol uses multicast without IGMP | Change the unknown multicast setting, or follow the PTP profile configuration guidance |

#### Diagnostic Approach

1. **Confirm the traffic exists.** Capture on a mirror (SPAN) port, and look for UDP packets to the group address.
2. **Check the querier.** Verify exactly one querier is active on the VLAN and that it sends queries.
3. **Check membership.** Verify the consumer sends IGMP reports when its connection opens.
4. **Read the switch tables.** Compare the snooping group table and router ports with the expected consumers and uplinks.
5. **Check every hop.** Repeat steps 2 to 4 for each switch between producer and consumer.
6. **Check device settings.** Verify multicast versus unicast selection, the producer's TTL, and the IGMP version.

**Wireshark display filters**

| Goal | Filter |
| --- | --- |
| All IGMP messages | `igmp` |
| Membership reports | `igmp.type == 0x16` (IGMPv2 report) or `igmp.type == 0x22` (IGMPv3 report) |
| Leave messages | `igmp.type == 0x17` |
| General queries | `igmp.type == 0x11` |
| Traffic to one group | `ip.dst == 239.192.1.5` |
| EtherNet/IP I/O traffic | `udp.port == 2222` |
| All multicast frames | `eth.dst[0] & 1` |

---

### Best Practices

- Use managed switches with IGMP snooping and a querier wherever multicast I/O is present.
- Decide per connection whether to use unicast or multicast, and prefer unicast where there is one consumer.
- Keep a producer and all its consumers in the same VLAN, so no multicast routing is needed.
- Enable snooping on every switch in the path, per VLAN, and provide exactly one active querier per VLAN with an IP address in that VLAN.
- Allocate multicast addresses from `239.0.0.0/8`, and check for collisions in the low 23 bits.
- Verify how each switch treats unknown multicast, and match the setting to the protocols in use.
- Use fast leave only on ports with a single receiver.
- Move high-bandwidth multicast, such as video, into its own VLAN.
- Check the snooping behavior of embedded switches in field devices before building long lines or rings.
- Test multicast I/O recovery after link failures, ring recovery, and querier failover during commissioning.
- Document the multicast groups, producers, consumers, querier location, and the relevant switch settings, and back them up with the switch configurations.
- Control multicast across zone boundaries with firewall rules that name the groups and ports allowed.

---

**Conclusion**

Multicast lets one producer serve many consumers efficiently, but a plain Ethernet switch treats it as a flood, so uncontrolled multicast can overload field devices and disrupt I/O connections. IGMP snooping solves this by forwarding each group only to the ports that joined it, and it depends on a working querier to keep memberships alive. Reliable designs keep multicast inside a VLAN, enable snooping on every switch in the path, assign exactly one querier, plan group addresses to avoid MAC overlap, and verify behavior during topology changes. Where multicast adds more complexity than it saves, unicast connections remain a simple and robust alternative.

**Related Topics**

- Managed and unmanaged switches
- VLANs and network segmentation
- EtherNet/IP implicit I/O and CIP connections
- IGMPv3 and Source-Specific Multicast
- PIM multicast routing
- Routers, gateways, and NAT
- Quality of Service for real-time industrial traffic
- PTP / IEEE 1588 time synchronization
- Ring redundancy (RSTP, MRP, DLR)
- Industrial firewalls and multicast policy
- Network diagnostics with Wireshark
- PROFINET Layer 2 communication and multicast MAC addresses