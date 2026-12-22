## IGMP Snooping and Multicast Filtering

### Overview

**Multicast** delivers one stream of frames to a group of interested receivers instead of copying it to every host. At Layer 2, an Ethernet switch has no built-in knowledge of which ports have multicast receivers behind them. By default it treats multicast frames like broadcasts and **floods** them out of every port in the VLAN. In a plant network carrying EtherNet/IP implicit I/O, IEC 61850 GOOSE, or video streams, this flooding wastes bandwidth on every device-facing port and can overload low-power controllers, drives, and I/O blocks that must process or discard every frame they receive.

**IGMP (Internet Group Management Protocol)** is the IPv4 protocol that hosts use to tell a router which multicast groups they want to receive. **IGMP snooping** is a switch feature that inspects (snoops) IGMP messages passing through the switch and builds a table of which ports have receivers for which groups. The switch then forwards each multicast stream only to the ports that need it. **Multicast filtering** is the broader set of mechanisms that restrict multicast forwarding, including IGMP snooping, static group entries, unregistered-multicast blocking, and IGMP filters (profiles) that limit which groups a port may join. **MLD (Multicast Listener Discovery) snooping** is the IPv6 equivalent.

**Key Points**

- IGMP snooping is a Layer 2 optimization. It is not defined as a normative bridging protocol by IEEE. Its behavior is described in **RFC 4541** (considerations for IGMP and MLD snooping switches), so implementations differ between vendors.
- Snooping needs an **IGMP querier** on the VLAN to keep group membership state alive. In an isolated industrial VLAN with no multicast router, the switch itself must act as querier.
- Enabling snooping without understanding the multicast sources, receivers, and protocol behavior is a frequent cause of dropped I/O connections.
- Terminology, defaults, and command syntax are vendor-specific.

### Multicast Fundamentals

#### IPv4 Multicast Addressing

IPv4 multicast uses the Class D range `224.0.0.0/4` (`224.0.0.0` to `239.255.255.255`).

| Range | Purpose |
| --- | --- |
| `224.0.0.0/24` | Local network control block (link-local). Not forwarded by routers. Examples: `224.0.0.1` all hosts, `224.0.0.2` all routers, `224.0.0.22` IGMPv3 reports |
| `224.0.1.0/24` | Internetwork control block (for example `224.0.1.129` PTP primary) |
| `232.0.0.0/8` | Source-Specific Multicast (SSM) |
| `239.0.0.0/8` | Administratively scoped (private) multicast, used for local industrial applications |
| `224.0.2.0` to `238.255.255.255` | Globally scoped and other assignments |

#### Mapping IP Multicast to Ethernet MAC Addresses

An IPv4 multicast address maps to an Ethernet multicast MAC address by placing the low-order 23 bits of the IP address into the MAC prefix `01:00:5E`. The mapping is:

$$\text{MAC} = \texttt{01:00:5E} \,\|\, (0 \,\|\, \text{IP}_{22:0})$$

Because an IPv4 multicast address has 28 variable bits (after the fixed `1110` prefix) and only 23 bits are copied, **32 different IP multicast groups map to each MAC address**:

$$\frac{2^{28}}{2^{23}} = 2^{5} = 32$$

For example, `239.1.1.1`, `224.1.1.1`, and `239.129.1.1` all map to MAC `01:00:5E:01:01:01`. A switch that filters on MAC address cannot distinguish them.

IPv6 multicast maps to `33:33:xx:xx:xx:xx`, where the last 32 bits of the IPv6 address are copied into the low four octets.

**Key Points**

- Choose multicast group addresses in a way that avoids MAC aliasing. For example, avoid using two groups that differ only in the 5 ignored bits (the high-order bits other than the lowest 23).
- Addresses of the form `224.0.0.x` and `224.128.0.x` through `239.128.0.x` map to the `01:00:5E:00:00:xx` range that many switches always flood. Using `239.0.0.x` or `239.128.0.x` groups for application traffic can therefore defeat snooping on some platforms. [Inference: the exact set of always-flooded MAC ranges varies by vendor.]

### IGMP Protocol Review

IGMP runs directly over IP (protocol number 2) with TTL 1. It is used between hosts and the local multicast router (or querier).

| Version | RFC | Key Features |
| --- | --- | --- |
| **IGMPv1** | RFC 1112 | Membership reports and general queries. No explicit leave message. Groups time out |
| **IGMPv2** | RFC 2236 | Adds **Leave Group** message and **Group-Specific Query** for fast leave. Querier election |
| **IGMPv3** | RFC 3376 | Adds **source filtering** (INCLUDE/EXCLUDE source lists), enabling SSM. Reports go to `224.0.0.22` |

#### IGMP Message Types

| Message | Sent By | Destination | Purpose |
| --- | --- | --- | --- |
| General Membership Query | Querier | `224.0.0.1` | Asks which groups have members on the link |
| Group-Specific Query | Querier | The group address | Asks whether members remain after a leave |
| Membership Report (v1/v2) | Host | The group address (v2) | Announces membership in a group |
| Leave Group (v2) | Host | `224.0.0.2` | Announces the host leaves a group |
| Membership Report (v3) | Host | `224.0.0.22` | Reports group and source filter state |

#### Timers

| Timer | Default | Meaning |
| --- | --- | --- |
| Query Interval | 125 s | Time between general queries |
| Query Response Interval | 10 s | Maximum delay a host may wait before reporting |
| Robustness Variable | 2 | Number of expected packet losses tolerated |
| Group Membership Interval | See formula | Time before a group is declared to have no members |
| Last Member Query Interval | 1 s | Interval for group-specific queries after a leave |

The group membership interval is:

$$T_{GMI} = (\text{Robustness} \times T_{query}) + T_{response}$$

With defaults, $T_{GMI} = (2 \times 125) + 10 = 260$ s. If a receiver disappears without sending a leave, the stream may continue to be forwarded to its port for up to about 260 s unless the switch uses a shorter timeout or detects link-down.

### How IGMP Snooping Works

```mermaid
sequenceDiagram
    participant Src as Multicast Source (Port 1)
    participant SW as Switch with IGMP Snooping
    participant RxA as Receiver A (Port 2)
    participant RxB as Receiver B (Port 3)
    participant Q as Querier (Port 8)
    Q->>SW: General Query to 224.0.0.1
    SW->>RxA: Flood query to all ports
    SW->>RxB: Flood query to all ports
    RxA->>SW: Report for 239.1.1.1
    Note over SW: Learn: 239.1.1.1 -> Port 2. Port 8 marked as router port
    SW->>Q: Forward report to router/querier port
    Src->>SW: Multicast data to 239.1.1.1
    SW->>RxA: Forward only to Port 2
    Note over RxB: Port 3 receives nothing (no membership)
    RxA->>SW: Leave 239.1.1.1
    SW->>RxA: Group-specific query (fast leave may skip this)
    Note over SW: No report received, remove Port 2 from group
```

The switch performs the following functions:

1. **Snoop queries and reports.** IGMP packets are redirected to the switch CPU. The switch learns, for each VLAN and group, the list of member ports.
2. **Identify router (querier) ports.** A port that receives IGMP queries or multicast routing protocol messages (such as PIM Hello) is marked a **multicast router port**. Reports and often multicast data are forwarded to these ports.
3. **Build the forwarding table.** Entries map `(VLAN, group)` or `(VLAN, source, group)` to an outgoing port list.
4. **Forward selectively.** Known multicast traffic goes to member ports plus router ports. Traffic for groups with no members is handled according to the **unregistered multicast** policy.
5. **Age entries.** If no report refreshes an entry within the membership timeout, the port is removed.
6. **Process leaves.** A leave triggers a group-specific query (standard leave) or immediate removal (fast leave).

#### Report Suppression

In IGMPv1 and IGMPv2, a host that hears another host's report for the same group suppresses its own. A snooping switch typically forwards only one report per group to the router port (report suppression or proxy reporting) to reduce load, but this can hide members. Details differ between platforms.

#### Forwarding Table Example

| VLAN | Group | Member Ports | Router Port |
| --- | --- | --- | --- |
| 10 | 239.1.1.1 | 2, 5 | 8 |
| 10 | 239.1.1.2 | 3 | 8 |
| 20 | 239.2.0.10 | 4, 6, 7 | 8 |

### The IGMP Querier

IGMP snooping does not generate queries. Without queries, hosts do not periodically re-send reports (except after a join or when a query arrives), and the switch's membership entries age out after the group membership interval. Multicast streams then stop reaching receivers, commonly after about 4 to 5 minutes.

| Situation | Querier Source |
| --- | --- |
| VLAN routed by a multicast router or Layer 3 switch | The router acts as querier |
| Isolated industrial VLAN with no router | A switch must be configured as the **IGMP querier** |
| Multiple queriers on one VLAN | **Querier election**: the device with the **lowest IP address** wins (IGMPv2/v3), and others become non-queriers |
| Redundant switches | Configure a primary querier. Others keep querier capability for failover |

**Key Points**

- Exactly one active querier per VLAN is expected. Configure a querier IP address on each VLAN where snooping is enabled and no router is present.
- Some switches use source IP `0.0.0.0` for queries when the VLAN has no IP address, and some hosts ignore such queries. Assign a valid querier address where possible.
- Choose the querier address deliberately so the intended switch wins the election, since the lowest IP address wins.
- In ring topologies with RSTP or MRP, ensure the querier role survives a topology change, and verify that router ports are re-learned after a ring reconfiguration.

### Unregistered Multicast Handling

An **unregistered multicast** (unknown multicast) stream is one for which the switch has no group membership entry, for example because the source starts sending before any receiver joins, or because the application does not use IGMP.

| Policy | Behavior | Effect |
| --- | --- | --- |
| **Flood** (default on many switches) | Send to all ports in the VLAN | Preserves operation of non-IGMP applications, but multicast floods |
| **Forward to router ports only** | Send only to multicast router ports | Reduces flooding while keeping the stream reachable to the router |
| **Drop (filter unknown multicast)** | Discard the stream | Maximum containment, but breaks protocols that do not send IGMP reports |

This policy is critical in industrial networks, because many protocols send multicast **without IGMP**:

| Protocol | Multicast Address / Behavior | IGMP Used |
| --- | --- | --- |
| **EtherNet/IP implicit I/O** | CIP multicast in `239.192.x.x` range, derived from the device address | Yes (consumers send IGMP joins) |
| **PROFINET DCP** | `01:0E:CF:00:00:00` (Layer 2 multicast) | No (Layer 2, not IP) |
| **PROFINET RT alarm and discovery multicast** | Layer 2 multicast MACs | No |
| **IEEE 1588 PTP over UDP/IPv4** | `224.0.1.129` and `224.0.0.107` (peer delay) | Often no joins |
| **IEEE 802.1AS gPTP** | `01:80:C2:00:00:0E` (link-local, not forwarded) | No |
| **IEC 61850 GOOSE / Sampled Values** | Layer 2 multicast `01:0C:CD:01:xx:xx` / `01:0C:CD:04:xx:xx` | No (Layer 2) |
| **LLDP** | `01:80:C2:00:00:0E` | No |
| **mDNS, SSDP** | `224.0.0.251`, `239.255.255.250` | Sometimes |

IGMP snooping only handles **IP multicast** that uses IGMP. Layer 2 multicast such as GOOSE or PROFINET DCP is not covered by IGMP and needs separate treatment (flooding within a VLAN, static MAC multicast entries, or MVRP/MMRP-style registration where supported).

### Multicast Filtering Mechanisms

| Mechanism | Description |
| --- | --- |
| **IGMP snooping** | Dynamic learning of receivers through IGMP |
| **Static multicast group entries** | Administrator manually maps a multicast IP or MAC address to a port list. Useful for protocols without IGMP or for deterministic forwarding |
| **Static router port** | Marks a port as a router/querier port without waiting for queries |
| **Unregistered multicast filtering** | Blocks or restricts streams with no group entry |
| **IGMP profiles / filters** | Define permitted or denied group ranges that a port may join |
| **Max groups per port** | Limits the number of groups a port can join (protects table resources) |
| **IGMP throttling** | Rate-limits IGMP messages to the CPU |
| **Fast leave (immediate leave)** | Removes the port at the first Leave without a group-specific query. Safe only when one receiver per port |
| **IGMP proxy** | The switch consolidates downstream reports and presents itself as a host to the upstream router |
| **Storm control (multicast)** | Rate limits multicast on a port as a backstop |
| **MAC multicast filtering (IEEE 802.1Q MMRP)** | Layer 2 registration of multicast MAC addresses. Rarely implemented in industrial products |

### IGMP Snooping Versions and Source Filtering

| Mode | Behavior |
| --- | --- |
| **IGMPv1/v2 snooping** | Tracks `(VLAN, group)` membership only |
| **IGMPv3 snooping** | Can track `(VLAN, source, group)` for source-specific joins (SSM) |
| **Version compatibility** | If any older-version host or querier is present, the querier or hosts may downgrade to the older version. A v2 router forces v2 behavior for hosts on the link |

Many industrial switches implement IGMPv2 snooping only, and some treat IGMPv3 reports as IGMPv2 (forwarding by group, ignoring source lists). In that case, source filtering does not take effect on the switch. [Inference: the behavior depends on the platform and firmware.]

### Design Considerations for Industrial Networks

#### Typical Topology

```mermaid
flowchart TB
    CORE["Core Switch (IGMP Querier, IP 10.10.10.1)"]
    DS1["Distribution Switch 1 (snooping, non-querier)"]
    DS2["Distribution Switch 2 (snooping, non-querier)"]
    PLC["PLC / Controller (multicast producer)"]
    IO1["Drive (consumer)"]
    IO2["Remote I/O (consumer)"]
    HMI["HMI (no multicast needed)"]
    CORE --- DS1
    CORE --- DS2
    DS1 --- PLC
    DS1 --- IO1
    DS2 --- IO2
    DS2 --- HMI
```

#### Guidelines

1. **Decide whether multicast is needed at all.** Use unicast connections where the protocol allows (for example EtherNet/IP unicast I/O) to avoid multicast complexity.
2. **Place a single querier** per VLAN, preferably on the core or distribution switch with a stable low IP address, and keep another switch ready as backup.
3. **Enable IGMP snooping on every switch in the VLAN.** If one switch in the path does not snoop, that switch floods the stream to all its ports.
4. **Mark the uplink ports toward the querier as router ports**, either learned dynamically or configured statically.
5. **Confirm each multicast producer and consumer** (group addresses, ports, VLANs) in the commissioning documentation.
6. **Avoid group address collisions** in the 32:1 MAC mapping, and avoid addresses that map to the always-flooded `01:00:5E:00:00:xx` range.
7. **Segment multicast-heavy traffic into its own VLAN** so that unrelated devices are not affected and so that snooping and querier settings are isolated.
8. **Set the unregistered multicast policy** to match the protocols present. Drop unknown multicast only after confirming that no required protocol relies on flooding.
9. **Use static entries for Layer 2 multicast** such as GOOSE or PROFINET multicast when the switch cannot learn it dynamically.
10. **Limit blast radius** with per-port multicast storm control and IGMP group limits on untrusted ports.
11. **Test failover.** Verify multicast delivery after a link failure, ring reconfiguration, querier failure, and switch reboot, because behavior varies between vendors.

#### Fast Leave Considerations

Fast leave removes a port from a group as soon as a Leave message arrives, without a group-specific query. This shortens stream removal to near zero and saves bandwidth on ports where a device stops consuming a stream. It is only safe when each port has **one receiver**. If another host behind the same port (for example a downstream unmanaged switch) still needs the stream, fast leave interrupts it until that host re-reports.

#### Querier Timer Tuning for Industrial Use

The default query interval of 125 s and group membership interval of 260 s may be slow to recover state after topology changes. Shorter intervals (for example 30 s) reduce recovery time but increase IGMP traffic and CPU load. For a shorter query interval $T_{query}$ and response interval $T_{response}$:

$$T_{GMI} = (2 \times T_{query}) + T_{response}$$

For $T_{query} = 30$ s and $T_{response} = 10$ s, $T_{GMI} = 70$ s. Some switches also send an **immediate general query on topology change** to rebuild state quickly. [Inference: availability of this feature depends on the platform.]

### Configuration Examples

Syntax varies by vendor and software release. These examples illustrate intent and must be adapted to the platform in use.

#### Cisco-Style CLI Illustration

```text
! Enable snooping globally and for the VLAN
ip igmp snooping
ip igmp snooping vlan 10

! Enable the switch as querier when no multicast router exists
ip igmp snooping querier
ip igmp snooping vlan 10 querier
ip igmp snooping vlan 10 querier address 10.10.10.1
ip igmp snooping vlan 10 querier query-interval 30

! Fast leave only where one receiver per port
ip igmp snooping vlan 10 immediate-leave

! Static router port (uplink toward querier)
ip igmp snooping vlan 10 mrouter interface GigabitEthernet1/0/24

! Static group entry for a receiver that does not send IGMP
ip igmp snooping vlan 10 static 239.192.1.10 interface GigabitEthernet1/0/5

! Drop unregistered multicast (use with care)
! (platform-specific; for example: no ip igmp snooping vlan 10 flood unknown)

! Limit groups per port and filter groups with a profile
ip igmp profile 1
 permit
 range 239.192.0.0 239.192.255.255
interface GigabitEthernet1/0/10
 ip igmp filter 1
 ip igmp max-groups 8
```

```text
show ip igmp snooping
show ip igmp snooping vlan 10
show ip igmp snooping groups
show ip igmp snooping mrouter
show ip igmp snooping querier
```

**Output** (illustrative, abbreviated):

```text
Vlan    Group            Type    Version   Port List
-----------------------------------------------------
10      239.192.1.10     igmp    v2        Gi1/0/2, Gi1/0/5
10      239.192.1.11     igmp    v2        Gi1/0/3

Vlan    ports
----    -----
10      Gi1/0/24(dynamic)

Vlan   IP Address   IGMP Version   Port
10     10.10.10.1   v2             switch
```

#### Generic Industrial Managed Switch Parameters

```text
IGMP snooping:               enabled
IGMP version:                v2
Querier:                     enabled on core switch, IP 10.10.10.1
Query interval:              30 s
Fast leave:                  enabled on device ports only
Router ports:                port 1/23, 1/24 (static)
Unregistered multicast:      flood to router ports only
Static multicast MAC entry:  01-0C-CD-01-00-01 -> ports 1/5, 1/6
```

#### Linux Bridge Snooping

```bash
# Enable IGMP snooping and a querier on bridge br0
ip link set dev br0 type bridge mcast_snooping 1
ip link set dev br0 type bridge mcast_querier 1
ip link set dev br0 type bridge mcast_query_interval 3000   # in 1/100 s: 30 s
ip link set dev br0 type bridge mcast_igmp_version 2

# Do not flood unknown multicast to a given port
bridge link set dev eth2 mcast_flood off

# Enable fast leave on a port with a single receiver
bridge link set dev eth1 fast_leave on

# Mark a port as a multicast router port (permanent)
bridge link set dev eth3 mcast_router 2

# Inspect the multicast database
bridge mdb show
```

#### Host-Side: Joining a Group and Checking Membership

```bash
# Linux: list joined groups per interface
ip maddr show dev eth0
cat /proc/net/igmp

# Force IGMP version 2 on a host interface
sysctl -w net.ipv4.conf.eth0.force_igmp_version=2
```

```python
import socket
import struct

GROUP = "239.192.1.10"
PORT = 2222

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
sock.bind(("", PORT))

# Join the multicast group, which triggers an IGMP membership report
mreq = struct.pack("4s4s", socket.inet_aton(GROUP), socket.inet_aton("0.0.0.0"))
sock.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, mreq)

data, addr = sock.recvfrom(1500)
print(len(data), "bytes from", addr)
```

### Verification and Troubleshooting

#### Capturing IGMP

```bash
# tcpdump: IGMP messages
sudo tcpdump -nn -v -i eth0 igmp

# tcpdump: multicast data for a given group
sudo tcpdump -nn -i eth0 host 239.192.1.10
```

In Wireshark, use the display filters `igmp` for IGMP messages and `ip.dst == 239.192.1.10` for a specific group.

#### Common Problems

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Multicast stream works for a few minutes, then stops | No querier on the VLAN, so membership entries age out (about 260 s with defaults) | Configure an IGMP querier and verify it is active |
| Multicast reaches all ports | Snooping disabled, or unregistered multicast flooded, or a non-snooping switch in the path | Enable snooping on every switch, and check the unregistered multicast policy |
| Multicast never reaches a receiver | Receiver not sending joins, wrong VLAN, group filtered by an IGMP profile, or max groups reached | Capture IGMP at the receiver port, check VLAN, profiles, and limits |
| Stream stops after a ring or topology change | Router ports not re-learned, or membership not rebuilt | Use static router ports and enable queries on topology change |
| Layer 2 multicast (GOOSE, PROFINET) dropped | Unknown multicast filtering drops non-IP multicast | Add static MAC multicast entries, or flood Layer 2 multicast within a dedicated VLAN |
| Two queriers active | Query election failed, or queriers in different VLANs or versions | Keep one querier per VLAN and verify the lowest IP wins |
| Receiver loses stream when another host leaves | Fast leave enabled on a port with multiple receivers | Disable fast leave on shared ports |
| Streams for different groups collide | MAC aliasing: 32 IP groups share one MAC | Re-plan group addresses |
| High switch CPU | Many IGMP messages punted to the CPU, or IGMP flooding from a faulty host | Enable IGMP throttling and storm control |
| Source-specific joins ignored | Switch snoops v2 only and ignores IGMPv3 source lists | Check platform support, or use group-based design |
| Receiver gets stream despite no join | Static group entry, or router port receiving all multicast | Review static entries and router port list |

#### Verification Checklist

1. Confirm snooping and the querier on each VLAN (`show ip igmp snooping`).
2. Confirm that the active querier is the intended switch.
3. Confirm group entries and member ports (`show ip igmp snooping groups`).
4. Check router ports on each switch.
5. Capture traffic at a non-member port to confirm the stream is **not** present.
6. Capture at a member port to confirm the stream **is** present, and measure the rate.
7. Fail a link, reboot a switch, and re-test.
8. Wait longer than the group membership interval to confirm entries persist while the querier is active.

### Interaction with Other Layer 2 Features

| Feature | Interaction |
| --- | --- |
| **VLANs** | Snooping state is kept per VLAN. Each VLAN needs its own querier |
| **Spanning tree / MRP / rings** | Topology changes can flush or invalidate multicast state. Verify re-learning after a change |
| **Link aggregation** | Multicast frames use one member link per hash, and group membership is attached to the logical port |
| **Storm control** | Multicast thresholds protect against floods. Legitimate multicast must stay below the limit |
| **Port mirroring** | A mirror destination port sees mirrored copies regardless of group membership |
| **PTP / TSN** | PTP multicast must reach all nodes in the domain. Exempt PTP from unknown-multicast dropping |
| **Layer 3 multicast (PIM)** | Snooping at Layer 2 complements routed multicast. PIM neighbors are learned as router ports |

### Security Considerations

| Risk | Mitigation |
| --- | --- |
| Rogue querier (a host sending queries with a low IP) takes over election | Restrict querier role to trusted ports, use ACLs or IGMP query filtering on edge ports |
| Rogue joins to receive sensitive streams | Use IGMP profiles and static membership on sensitive ports |
| IGMP flooding to exhaust the CPU or tables | IGMP throttling, max groups per port, and control-plane policing |
| Multicast flood as denial of service | Multicast storm control and unregistered multicast filtering |
| Unauthorized multicast sources | Source-specific multicast (IGMPv3/SSM) where supported, and port-based ACLs |

### Best Practices Summary

1. Enable IGMP snooping on every switch that carries IP multicast, together with exactly one querier per VLAN.
2. Document multicast sources, groups, VLANs, and receivers.
3. Align the unregistered multicast policy with protocols that do not send IGMP.
4. Use static entries for Layer 2 multicast and for devices that do not support IGMP.
5. Select group addresses that avoid MAC aliasing and always-flooded ranges.
6. Use fast leave only on single-receiver ports.
7. Use IGMP profiles, group limits, and storm control for protection.
8. Test behavior after power-up, link failure, ring reconfiguration, and querier failover.

**Conclusion**

IGMP snooping and multicast filtering convert unrestricted multicast flooding into selective forwarding, protecting device-facing ports and bandwidth in industrial networks. Correct operation depends on a reliable IGMP querier, snooping enabled on every switch in the multicast path, appropriate handling of unregistered and Layer 2 multicast, careful group address planning, and protection through IGMP profiles, group limits, and storm control. Because snooping behavior is not strictly standardized and platform defaults differ, validate querier election, router port learning, leave behavior, and failover on the actual hardware during commissioning.

**Related Topics**

- MLD snooping and IPv6 multicast
- PIM sparse mode, PIM-SSM, and routed multicast design
- Multicast MAC address registration (IEEE 802.1Q MMRP) and MVRP
- EtherNet/IP implicit I/O multicast configuration and CIP address allocation
- PROFINET and IEC 61850 Layer 2 multicast handling
- IEEE 1588 PTP and 802.1AS multicast behavior on switches
- Storm control and rate limiting
- VLAN design for multicast segmentation
- Ring redundancy (MRP, DLR) and multicast recovery after topology changes
- Wireshark analysis of IGMP and multicast traffic