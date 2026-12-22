## Gateway Redundancy: VRRP and HSRP

### Overview and Industrial Relevance

A **default gateway** is the router interface that an end device (PLC, HMI, drive, I/O block, gateway, historian client) uses for any destination outside its own IP subnet. On a Layer 3 switch, the gateway is usually a **Switched Virtual Interface (SVI)**, a VLAN interface that routes between VLANs in hardware. Most industrial end devices hold a single static default gateway and cannot run a routing protocol. If that one gateway fails, every routed flow leaving the VLAN stops, even though the rest of the network may be healthy.

**First-Hop Redundancy Protocols (FHRPs)** remove that single point of failure. Two or more routers share a **virtual IP address (VIP)** and a **virtual MAC address (vMAC)**. End devices are configured with the VIP as their gateway, and the router group decides which member currently answers for it.

**What is and is not affected by a gateway failure**

| Traffic | Crosses the gateway? | Impact of gateway loss |
| --- | --- | --- |
| Cyclic I/O within one VLAN (e.g., PROFINET RT, EtherCAT, GOOSE) | No (Layer 2) | None |
| Controller-to-controller messaging in the same subnet | No | None |
| SCADA/historian polling of PLCs in another subnet | Yes | Polling stalls until failover |
| OPC UA, Modbus TCP, EtherNet/IP explicit messaging across subnets | Yes | Sessions may time out or reset |
| Engineering/remote access from IT/OT DMZ | Yes | Access interrupted |
| EtherNet/IP implicit I/O (Class 1) routed across subnets | Yes | Connection timeout possible, depending on the RPI and timeout multiplier |

**Key Points**

- FHRPs protect only the **first hop** (host to gateway). They do not replace a routing protocol that protects paths between routers.
- **HSRP** (Hot Standby Router Protocol) is Cisco proprietary, described in informational RFC 2281. **VRRP** (Virtual Router Redundancy Protocol) is an IETF standard (RFC 3768 for VRRPv2, RFC 5798 for VRRPv3).
- Failover time with default timers can run from a few seconds to about ten seconds. Industrial designs usually tune timers, add tracking, and verify by test.
- Command syntax, defaults, and feature support vary by vendor, platform, and software version. The examples use Cisco IOS-XE style syntax and Linux `keepalived`.

### Alternatives to First-Hop Redundancy

| Approach | How it works | Industrial suitability |
| --- | --- | --- |
| Routing protocol on the host | Host listens to routing updates | Not feasible on PLCs, drives, and most embedded devices |
| ICMP Router Discovery (IRDP, RFC 1256) | Routers advertise themselves; hosts choose | Rarely implemented on industrial devices |
| Multiple static gateways on host | Host tries a second gateway on failure | Uncommon on industrial devices; behavior varies |
| Proxy ARP | Router answers ARP for remote subnets | Fragile, hides misconfiguration, long ARP cache issues |
| Switch stacking / virtual chassis / MLAG | Two switches act as one logical L3 device | Valid and vendor specific; removes the need for an FHRP, with its own failure modes |
| **FHRP (HSRP, VRRP, GLBP)** | Shared VIP and vMAC across routers | Most common approach; works with any device that has a static gateway |

### FHRP Core Concepts

| Term | Meaning |
| --- | --- |
| Group / VRID | Numeric identifier of the virtual router on a segment (HSRP "group", VRRP "VRID") |
| Virtual IP (VIP) | The address end devices use as their default gateway |
| Virtual MAC (vMAC) | MAC address bound to the VIP; moves between routers, so host ARP caches stay valid |
| Active / Master | The router currently answering ARP for the VIP and forwarding traffic sent to the vMAC |
| Standby / Backup | A router ready to take over if the Active/Master fails |
| Priority | Number (higher wins) used to elect the Active/Master |
| Preemption | Allows a higher-priority router to take over from a lower-priority Active/Master |
| Hello / Advertisement | Periodic multicast message that proves the Active/Master is alive |
| Tracking | Lowers a router's priority when a monitored object (uplink, route, probe) fails |

**How it works**

1. The routers in the group exchange hello (HSRP) or advertisement (VRRP) multicast packets on the VLAN.
2. They elect one forwarder based on priority, with the highest interface IP as the tie-breaker.
3. The elected router answers ARP requests for the VIP with the vMAC and forwards frames addressed to the vMAC.
4. If the forwarder stops sending hellos, the next router declares itself the forwarder after a timer expires and starts answering for the same VIP and vMAC.
5. End devices notice nothing except the interruption itself, because their ARP entry (VIP to vMAC) is unchanged.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 490" width="760" height="490" role="img" aria-labelledby="t1 d1">
<title id="t1">First-Hop Redundancy Topology (svg_diagram)</title>
<desc id="d1">Two Layer 3 gateway switches share a virtual IP for a cell VLAN. Each has a tracked uplink to the OT core. An access switch connects end devices that use the virtual IP as their default gateway.</desc>
<rect width="760" height="490" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">First-Hop Redundancy Topology (svg_diagram)</text>
<rect x="100" y="40" width="560" height="34" rx="6" fill="#eeeeee" stroke="#555555" stroke-width="1.5" />
<text x="380" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">OT Core / Upstream Network (routed)</text>
<rect x="90" y="90" width="580" height="140" rx="12" fill="none" stroke="#6a3fa0" stroke-width="1.5" stroke-dasharray="8 5" />
<text x="380" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#6a3fa0">Virtual router: group/VRID 40</text>
<line x1="220" y1="74" x2="220" y2="124" stroke="#555555" stroke-width="2" />
<line x1="540" y1="74" x2="540" y2="124" stroke="#555555" stroke-width="2" />
<text x="212" y="104" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">tracked uplink</text>
<text x="548" y="104" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#111111">tracked uplink</text>
<rect x="120" y="124" width="200" height="72" rx="6" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.5" />
<text x="220" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">GW-SW1: Active / Master</text>
<text x="220" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vlan40 10.10.40.2, priority 120</text>
<text x="220" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Preempt on, tracks uplink</text>
<rect x="440" y="124" width="200" height="72" rx="6" fill="#eef4fb" stroke="#1f5fa8" stroke-width="1.5" />
<text x="540" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">GW-SW2: Standby / Backup</text>
<text x="540" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vlan40 10.10.40.3, priority 100</text>
<text x="540" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Preempt on, tracks uplink</text>
<line x1="320" y1="160" x2="440" y2="160" stroke="#b03030" stroke-width="2" stroke-dasharray="4 3" />
<text x="380" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b03030">Hello / Advert</text>
<text x="380" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b03030">VLAN 40 (L2)</text>
<text x="380" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#6a3fa0">VIP 10.10.40.1 / shared virtual MAC</text>
<rect x="280" y="272" width="200" height="44" rx="6" fill="#eeeeee" stroke="#555555" stroke-width="1.5" />
<text x="380" y="291" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cell Access Switch (L2)</text>
<text x="380" y="307" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">VLAN 40, 10.10.40.0/24</text>
<line x1="220" y1="196" x2="330" y2="272" stroke="#1f5fa8" stroke-width="2.5" />
<line x1="540" y1="196" x2="430" y2="272" stroke="#1f5fa8" stroke-width="2.5" />
<line x1="330" y1="316" x2="180" y2="376" stroke="#2e7d32" stroke-width="2" />
<line x1="380" y1="316" x2="380" y2="376" stroke="#2e7d32" stroke-width="2" />
<line x1="430" y1="316" x2="580" y2="376" stroke="#2e7d32" stroke-width="2" />
<rect x="90" y="376" width="180" height="44" rx="6" fill="#e8f6e8" stroke="#2e7d32" stroke-width="1.5" />
<text x="180" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">PLC 10.10.40.50</text>
<text x="180" y="411" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">gateway 10.10.40.1</text>
<rect x="290" y="376" width="180" height="44" rx="6" fill="#e8f6e8" stroke="#2e7d32" stroke-width="1.5" />
<text x="380" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">HMI 10.10.40.51</text>
<text x="380" y="411" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">gateway 10.10.40.1</text>
<rect x="490" y="376" width="180" height="44" rx="6" fill="#e8f6e8" stroke="#2e7d32" stroke-width="1.5" />
<text x="580" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Drive 10.10.40.52</text>
<text x="580" y="411" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">gateway 10.10.40.1</text>
<text x="380" y="454" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Dashed purple outline: the virtual router formed by both gateways. Dashed red: hello/advertisement path.</text>
<text x="380" y="472" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Only the Active/Master answers ARP for the VIP and forwards frames sent to the virtual MAC.</text>
</svg>

#### Outbound Versus Inbound Traffic

An FHRP controls only the **outbound** direction (host to first-hop router). The **inbound** direction (replies and traffic from other subnets) is determined by routing. On a Layer 3 switch pair, both gateways typically advertise the cell subnet to the core through a routing protocol such as OSPF (Open Shortest Path First, a link-state interior gateway protocol). Return traffic may therefore reach the Standby/Backup gateway first. That is harmless for stateless forwarding but matters when a stateful firewall sits in the path. See the section on Layer 2 and routing design.

### FHRP Protocol Family

| Protocol | Standard | Virtual router roles | Load sharing | Notes |
| --- | --- | --- | --- | --- |
| HSRP (v1, v2) | Cisco proprietary (RFC 2281 informational) | Active, Standby, others Listen | Per-group (multiple groups) | Common on Cisco and Cisco-derived industrial switches |
| VRRP (v2, v3) | IETF (RFC 3768, RFC 5798) | Master, Backup | Per-group (multiple VRIDs) | Multi-vendor; widely available on industrial Layer 3 switches and Linux |
| GLBP | Cisco proprietary | Active Virtual Gateway (AVG), Active Virtual Forwarders (AVF) | Per-host load balancing | Rare in industrial networks |
| CARP / keepalived (VRRP implementation) | Open source | Master, Backup | Per-group | Used on Linux and BSD edge gateways |

Vendors of industrial Layer 3 switches commonly implement VRRP. HSRP is typically limited to Cisco-based platforms, including variants rebranded by automation vendors. Support, licensing level, and VRRP version vary by model and firmware, so verify before design.

### HSRP

#### Versions

| Property | HSRP Version 1 | HSRP Version 2 |
| --- | --- | --- |
| Group range | 0-255 | 0-4095 |
| IPv4 multicast address | 224.0.0.2 | 224.0.0.102 |
| IPv6 support | No | Yes (multicast FF02::66) |
| Transport | UDP port 1985, IP TTL 1 | UDP port 1985, IP TTL 1 |
| Virtual MAC (IPv4) | 0000.0C07.ACxx (xx = group in hex) | 0000.0C9F.Fxxx (xxx = group in hex) |
| Virtual MAC (IPv6) | n/a | 0005.73A0.0xxx |
| Millisecond timers | Platform dependent | Supported |
| Authentication | Plain text; MD5 on many platforms | MD5 (TLV based) and key chains on many platforms |

HSRPv1 and HSRPv2 use different packet formats and **do not interoperate** within a group. The version is configured per interface, and both gateways must use the same one.

#### Roles and States

Only the Active and Standby routers send hellos. All other routers in the group stay in the **Listen** state.

| State | Meaning |
| --- | --- |
| Initial | Starting state; interface not yet up or HSRP just configured |
| Learn | Router does not know the VIP and waits to learn it from the Active router (skipped when the VIP is configured) |
| Listen | Router knows the VIP and monitors hellos but is neither Active nor Standby |
| Speak | Router participates in the election and sends periodic hellos |
| Standby | Candidate to become Active; sends periodic hellos |
| Active | Answers ARP for the VIP, forwards traffic sent to the vMAC, and sends periodic hellos |

```mermaid
stateDiagram-v2
    [*] --> Initial
    Initial --> Learn: Interface up and VIP not configured
    Initial --> Listen: Interface up and VIP configured
    Learn --> Listen: VIP learned from Active hello
    Listen --> Speak: Active and Standby hold timers expired
    Speak --> Standby: Elected as Standby
    Speak --> Active: Elected as Active
    Standby --> Active: Active hold timer expired
    Active --> Speak: Resigns to a higher priority preempting router
    Standby --> Speak: Standby hold timer expired or better candidate
    Active --> Initial: Interface down or HSRP disabled
    Standby --> Initial: Interface down or HSRP disabled
```

#### Election and Preemption

- The **Active** router is the one with the highest priority (range 0-255, default 100). A tie is broken by the highest interface IP address.
- The **Standby** router is the second-best candidate.
- **Preemption is disabled by default.** A higher-priority router that boots later does not take over unless `standby <group> preempt` is configured.
- A router that wants to take over sends a **Coup** message. An Active router that gives up its role sends a **Resign** message.

| HSRP Message | Purpose |
| --- | --- |
| Hello (op code 0) | Periodic keepalive that advertises state, priority, timers, and VIP |
| Coup (op code 1) | Sent by a router that wants to become Active |
| Resign (op code 2) | Sent by an Active router that is giving up the role |

#### Default Timers

| Timer | Default | Notes |
| --- | --- | --- |
| Hello | 3 s | Sent by the Active and Standby routers |
| Hold | 10 s | A router declares its peer down if no hello arrives within this time; use at least 3 times the hello interval |

#### Authentication

HSRP supports plain-text authentication (weak, trivially sniffed) and MD5 authentication, with key chain support on many platforms. Platform support for stronger algorithms varies. Authentication protects against accidental or casual rogue HSRP speakers, but it does not replace Layer 2 access controls.

#### Configuration

**Example: HSRPv2 with tracking, timers, authentication, and delayed preemption (Cisco IOS-XE style)**



```
! GW-SW1: intended Active
ip routing
!
track 10 interface GigabitEthernet1/0/48 line-protocol
!
interface Vlan40
 description Cell VLAN 40 gateway pair
 ip address 10.10.40.2 255.255.255.0
 standby version 2
 standby 40 ip 10.10.40.1
 standby 40 name CELL-GW
 standby 40 priority 120
 standby 40 preempt delay minimum 120
 standby 40 timers msec 500 msec 1500
 standby 40 authentication md5 key-string ChangeMe-Str0ng-Key
 standby 40 track 10 decrement 30
 no shutdown
```



```
! GW-SW2: intended Standby
ip routing
!
track 10 interface GigabitEthernet1/0/48 line-protocol
!
interface Vlan40
 description Cell VLAN 40 gateway pair
 ip address 10.10.40.3 255.255.255.0
 standby version 2
 standby 40 ip 10.10.40.1
 standby 40 name CELL-GW
 standby 40 priority 100
 standby 40 preempt
 standby 40 timers msec 500 msec 1500
 standby 40 authentication md5 key-string ChangeMe-Str0ng-Key
 standby 40 track 10 decrement 30
 no shutdown
```

Notes on this configuration:

- The VIP (`10.10.40.1`) must differ from both physical SVI addresses and sit in the same subnet. A common convention reserves `.1` for the VIP and `.2`/`.3` for the physical gateways. Document this so no end device is assigned the VIP.
- Both gateways track their own uplink (interface `Gi1/0/48` here). When the tracked object goes down, the router's priority drops by 30.
- The `preempt delay minimum 120` makes a recovering high-priority gateway wait 120 seconds before reclaiming the Active role, giving routing adjacencies and ARP tables time to rebuild.
- Timers and authentication must match on both routers. Hello and hold timers are normally configured identically on every member, even though IOS can learn timers from the Active router in some cases [platform dependent].
- Cisco IOS typically disables ICMP redirects on HSRP interfaces by default [version dependent], so devices do not learn the physical gateway address.

#### HSRP for IPv6

HSRPv2 supports IPv6 using a link-local virtual address derived from the virtual MAC, and the Active router sends Router Advertisements for the group.



```
interface Vlan40
 standby version 2
 standby 40 ipv6 autoconfig
 standby 40 priority 120
 standby 40 preempt
```

### VRRP

#### Versions and Standards

| Property | VRRPv2 (RFC 3768) | VRRPv3 (RFC 5798) |
| --- | --- | --- |
| IP versions | IPv4 only | IPv4 and IPv6 |
| IP protocol number | 112 | 112 |
| Multicast address | 224.0.0.18 | 224.0.0.18 (IPv4), FF02::12 (IPv6) |
| IP TTL / Hop Limit | 255 (receivers discard otherwise) | 255 |
| Virtual MAC | 00-00-5E-00-01-{VRID} | IPv4: 00-00-5E-00-01-{VRID}; IPv6: 00-00-5E-00-02-{VRID} |
| VRID range | 1-255 | 1-255 |
| Advertisement interval | Seconds (default 1) | Centiseconds, 12-bit field (default 100 cs = 1 s) |
| Authentication | Removed from the standard (earlier RFC 2338 had it) | None in the standard |

Some vendors add proprietary authentication options to VRRP. The standard relies on the TTL-255 check and link-layer controls instead.

#### Roles and States

| State | Meaning |
| --- | --- |
| Initialize | Waiting for a startup event |
| Backup | Monitors advertisements; takes over if the Master fails |
| Master | Answers ARP/ND for the VIP, forwards traffic sent to the vMAC, and sends advertisements |

Only the Master sends advertisements. Backup routers stay silent unless they become Master.

```mermaid
stateDiagram-v2
    [*] --> Initialize
    Initialize --> Master: Startup and priority is 255 as address owner
    Initialize --> Backup: Startup and priority below 255
    Backup --> Master: Master_Down_Timer expires
    Backup --> Master: Preempt enabled and own priority is higher than Master
    Backup --> Backup: Advertisement received resets Master_Down_Timer
    Master --> Backup: Advertisement with higher priority received
    Master --> Initialize: Shutdown event
    Backup --> Initialize: Shutdown event
```

#### Election, Priority, and the Address Owner

| Priority | Meaning |
| --- | --- |
| 255 | Reserved for the **IP address owner**, the router whose real interface address equals the VIP; it always becomes Master when it is up |
| 1-254 | Normal range; default 100 |
| 0 | Sent by a Master that is shutting down or relinquishing the role, which makes Backups take over quickly |

- The router with the highest priority becomes Master. A tie is broken by the highest primary IP address.
- Unlike HSRP, VRRP allows the VIP to equal a router's real interface address (owner model), although many industrial designs prefer a separate VIP so that both gateways behave symmetrically.
- **Preemption is enabled by default** in the standard, so a recovered higher-priority router normally reclaims the Master role. Address owners always preempt.
- **Accept mode** (RFC 5798) defines whether a Master that is not the address owner accepts packets addressed to the VIP itself. With accept mode disabled, a ping to the VIP may go unanswered even though forwarding works. Platform behavior varies.

#### Timers

Backups declare the Master down using the **Master Down Interval**:

$$T_{\text{down}} = 3 \times T_{\text{adv}} + T_{\text{skew}}$$



$$T_{\text{skew}} = \frac{256 - P}{256} \times T_{\text{adv}}$$

where $T_{\text{adv}}$ is the advertisement interval and $P$ is the Backup's own priority. The skew gives higher-priority Backups a shorter wait, so the best Backup takes over first.

If a Master shuts down gracefully, it sends an advertisement with priority 0, and Backups then wait only $T_{\text{skew}}$ before taking over.

#### Packet Format Summary

| Field | Content |
| --- | --- |
| Version and Type | Version 2 or 3; type 1 = Advertisement |
| Virtual Router ID | VRID (1-255) |
| Priority | 0-255 |
| Count IPvX Addr | Number of virtual addresses in the packet |
| Max Advertisement Interval | Seconds (v2) or centiseconds (v3) |
| Checksum | v3 includes the IP pseudo-header |
| IPvX Address(es) | The virtual IP address(es) |

#### Configuration

**Example: VRRPv3 on two Layer 3 switches (Cisco IOS-XE style)**



```
! GW-SW1: intended Master
fhrp version vrrp v3
track 10 interface GigabitEthernet1/0/48 line-protocol
!
interface Vlan40
 ip address 10.10.40.2 255.255.255.0
 vrrp 40 address-family ipv4
  address 10.10.40.1 primary
  priority 120
  preempt delay minimum 120
  timers advertise 500
  track 10 decrement 30
 exit-vrrp
```



```
! GW-SW2: intended Backup
fhrp version vrrp v3
track 10 interface GigabitEthernet1/0/48 line-protocol
!
interface Vlan40
 ip address 10.10.40.3 255.255.255.0
 vrrp 40 address-family ipv4
  address 10.10.40.1 primary
  priority 100
  timers advertise 500
  track 10 decrement 30
 exit-vrrp
```

Timer units, ranges, tracking keywords, and the default preempt behavior differ between platforms and software releases, so confirm them in the vendor documentation.

**Example: VRRP on a Linux edge gateway with keepalived**

An industrial PC or Linux gateway can take part in a VRRP group. Enable IP forwarding (`net.ipv4.ip_forward=1`) if the host routes traffic.



```
! /etc/keepalived/keepalived.conf (on edge-gw-1)
global_defs {
    router_id EDGE_GW_1
}

vrrp_script chk_uplink {
    script "/usr/bin/ping -c 1 -W 1 10.10.255.2"
    interval 2
    fall 2
    rise 2
    weight -30
}

vrrp_instance OT_VLAN40 {
    state BACKUP
    interface eth0
    virtual_router_id 40
    priority 120
    advert_int 1
    virtual_ipaddress {
        10.10.40.1/24 dev eth0
    }
    track_script {
        chk_uplink
    }
}
```

On the second node, use the same `virtual_router_id` and `virtual_ipaddress` with a lower `priority` (for example 100). When the uplink probe fails, the node's effective priority drops by 30. The host firewall must permit IP protocol 112, for example `iptables -A INPUT -p 112 -j ACCEPT`. Restrict ownership and permissions of any tracking script. Option names and fractional advertisement intervals depend on the keepalived version [verify for your release].

#### VRRP for IPv6

VRRPv3 supports IPv6, where the first virtual address must be a link-local address, and the Master sends Router Advertisements for the virtual router. Hosts using stateless address autoconfiguration (SLAAC, where hosts build addresses from router advertisements) learn the gateway from those advertisements.

### HSRP versus VRRP

| Feature | HSRP | VRRP |
| --- | --- | --- |
| Standardization | Cisco proprietary | IETF standard |
| Transport | UDP 1985 | IP protocol 112 |
| IPv4 multicast address | 224.0.0.2 (v1), 224.0.0.102 (v2) | 224.0.0.18 |
| Roles | Active, Standby, Listen | Master, Backup |
| Who sends hellos | Active and Standby | Master only |
| Default hello / advert | 3 s | 1 s |
| Failure detection | Hold timer (default 10 s) | $3 \times T_{\text{adv}} + T_{\text{skew}}$ (about 3.6 s at defaults) |
| Default priority | 100 | 100 |
| Preemption default | Off | On |
| VIP equals real IP | Not allowed | Allowed (owner, priority 255) |
| Authentication | Plain text and MD5 | None in the standard; vendor extensions only |
| Multi-vendor interoperability | No | Yes (same VRRP version required) |
| Graceful handover | Resign message | Priority 0 advertisement |
| IPv6 | HSRPv2 | VRRPv3 |

**Selection guidance**

- Use **VRRP** when gateways come from different vendors, or when standards compliance and interoperability matter.
- Use **HSRP** when the gateway pair is a homogeneous Cisco-based pair and its authentication and tracking features are desired.
- Never mix HSRP and VRRP in the same group; they are incompatible protocols.

### Failover Timing

When the Active/Master fails, the standby router detects the failure when its timer expires. The timer restarts on every hello, so the failure is detected between $T_{\text{hold}} - T_{\text{hello}}$ and $T_{\text{hold}}$ after the failure for HSRP:

$$T_{\text{hold}} - T_{\text{hello}} \le T_{\text{detect}} \le T_{\text{hold}}$$

For VRRP, the same logic applies with the Master Down Interval:

$$T_{\text{down}} - T_{\text{adv}} \le T_{\text{detect}} \le T_{\text{down}}$$

Total outage seen by an application is approximately:

$$T_{\text{outage}} \approx T_{\text{detect}} + T_{\text{takeover}} + T_{\text{L2}} + T_{\text{app}}$$

where $T_{\text{takeover}}$ covers the new forwarder's state change and its announcement of the vMAC (hello packets sourced from the vMAC and, on many implementations, a gratuitous ARP), $T_{\text{L2}}$ is any Layer 2 reconvergence delay, and $T_{\text{app}}$ is the delay before the application resumes after its own timeouts and retries.

**Example timer sets**

| Protocol | Timers | Detection window | Notes |
| --- | --- | --- | --- |
| HSRP default | hello 3 s, hold 10 s | 7 s to 10 s | Often too slow for routed control traffic |
| HSRP tuned (seconds) | hello 1 s, hold 3 s | 2 s to 3 s |  |
| HSRP tuned (msec) | hello 500 ms, hold 1500 ms | 1.0 s to 1.5 s |  |
| HSRP aggressive | hello 200 ms, hold 750 ms | 0.55 s to 0.75 s | Higher risk of false failovers |
| VRRP default | $T_{\text{adv}}$ = 1 s, $P$ = 100 | 2.61 s to 3.61 s | $T_{\text{skew}} \approx 0.609$ s |
| VRRP tuned | $T_{\text{adv}}$ = 0.5 s, $P$ = 100 | 1.30 s to 1.80 s | $T_{\text{skew}} \approx 0.305$ s |
| VRRP aggressive | $T_{\text{adv}}$ = 0.2 s, $P$ = 100 | 0.52 s to 0.72 s | $T_{\text{skew}} \approx 0.122$ s |
| VRRP graceful shutdown | Priority 0 advertisement | about $T_{\text{skew}}$ (0.61 s at $T_{\text{adv}}$ = 1 s, $P$ = 100) | Only for planned shutdown |

[Inference] Very aggressive timers can cause false failovers when the control plane is busy, when hello packets are delayed by queueing, or in electrically noisy environments. Test with realistic traffic and fault injection before deploying.

[Inference] Cyclic connections that cross the gateway (for example, routed EtherNet/IP Class 1 or OPC UA subscriptions) will often drop if the outage exceeds their connection timeout, which is derived from the update rate and timeout multiplier. Compare the measured failover time to each critical application's timeout.

**Faster detection with BFD:** Bidirectional Forwarding Detection is a lightweight protocol for sub-second failure detection between neighbors. Some platforms allow HSRP to use it (for example, `standby bfd`), but support for VRRP and the achievable intervals vary by platform and software.

### Object Tracking and Priority Design

An FHRP by itself monitors only the hello path on the local VLAN. It does not know whether the Active router still has a working uplink. If the Active gateway loses its uplink but stays alive on the VLAN, it continues to attract end-device traffic and black-holes it (or hairpins it across the inter-switch link). **Tracking** solves this by reducing the router's priority when a monitored object fails.

**Tracked object choices**

| Object | Example | Characteristics |
| --- | --- | --- |
| Interface line-protocol | `track 10 interface Gi1/0/48 line-protocol` | Fast, but detects only local link loss |
| Route reachability | `track 11 ip route 0.0.0.0 0.0.0.0 reachability` | Detects loss of upstream routing |
| IP SLA probe | `track 12 ip sla 10 reachability` | Detects end-to-end failures; slower, depends on probe interval |
| BFD | Platform dependent | Fast detection of remote failures |

**Decrement sizing:** with preemption enabled on the standby router, the decrement $D$ must push the Active router's effective priority below the standby's priority:

$$P_{\text{eff}} = P_{\text{base}} - \sum_{i \in \text{failed}} D_i$$



$$D_{\min} = P_{\text{active}} - P_{\text{standby}} + 1$$

With $P_{\text{active}} = 120$ and $P_{\text{standby}} = 100$, the decrement must be at least 21. A decrement of exactly 20 produces a tie at 100, and the tie is then broken by IP address, which may not match the intended design. Use a larger decrement, such as 30, so the outcome is unambiguous.

**Failure scenario analysis**

| Failure | Without tracking | With tracking and preemption |
| --- | --- | --- |
| Active gateway loses power | Standby takes over after the timer expires | Same |
| Active gateway's uplink fails | Traffic black-holed or hairpinned via the peer link | Priority drops, Standby takes over |
| Standby gateway's uplink fails | Standby is a poor candidate but is not demoted | Priority drops, so it will not take over while its uplink is down |
| Inter-gateway link fails (hellos lost) | Both become Active/Master (split brain) | Same; tracking does not fix it, so add redundant links |
| Access link to the Active gateway fails | Access switch loses its path to the Active router | Depends on topology; usually handled by Layer 2 redundancy |
| Recovered gateway returns | Takes over immediately if it preempts, possibly before routing converges | A preempt delay lets routing converge first |

**Preempt delay.** A router that has just booted may already win the election before its routing adjacencies and ARP tables are rebuilt, which causes a second outage. Set a preempt delay long enough for routing convergence. [Inference] Values from 60 to 180 seconds are common starting points, but measure the actual convergence time on your hardware.

### Load Sharing with Multiple Groups

A single group leaves one gateway idle. To use both, configure **two or more groups** and make each router Active/Master for a different group, usually by alternating per VLAN.

**Example: HSRP active/active per VLAN**



```
! GW-SW1: Active for VLAN 40, Standby for VLAN 50
interface Vlan40
 ip address 10.10.40.2 255.255.255.0
 standby version 2
 standby 40 ip 10.10.40.1
 standby 40 priority 120
 standby 40 preempt
!
interface Vlan50
 ip address 10.10.50.2 255.255.255.0
 standby version 2
 standby 50 ip 10.10.50.1
 standby 50 priority 100
 standby 50 preempt
```



```
! GW-SW2: Standby for VLAN 40, Active for VLAN 50
interface Vlan40
 ip address 10.10.40.3 255.255.255.0
 standby version 2
 standby 40 ip 10.10.40.1
 standby 40 priority 100
 standby 40 preempt
!
interface Vlan50
 ip address 10.10.50.3 255.255.255.0
 standby version 2
 standby 50 ip 10.10.50.1
 standby 50 priority 120
 standby 50 preempt
```

VRRP uses the same approach with different VRIDs. Capacity planning is critical: if the two gateways each run at 60% load, a single survivor must carry 120% and will overload. [Inference] Keep each gateway below roughly 50% of its forwarding capacity in a two-node pair so that one node can carry the combined load after a failure.

GLBP (Cisco proprietary) can balance traffic per host within a single VLAN, but it is uncommon in industrial networks and adds complexity.

### Interaction with Layer 2 and Routing Design

**Layer 2 considerations**

- **Hello path.** Hellos and advertisements travel in the VLAN itself. If the VLAN is pruned from the inter-gateway trunk, or the L2 path between the gateways breaks, both routers may act as Active/Master (**split brain**). Both then claim the vMAC, and switches see the vMAC flapping between ports, causing intermittent loss. Use redundant inter-gateway links (such as an EtherChannel) and make sure the VLAN is allowed on every trunk in the path.
- **Spanning tree alignment.** Rapid Spanning Tree Protocol (RSTP) is a loop-prevention protocol that elects a root bridge and blocks redundant links. Align the Active/Master gateway for a VLAN with that VLAN's RSTP root bridge, so that normal traffic does not take an extra hop across the inter-switch link.
- **Ring protocols.** Industrial rings using the Media Redundancy Protocol (MRP, a ring recovery protocol common in PROFINET networks) or RSTP reconverge on their own timers, independent of the FHRP timers. [Inference] Worst-case outages during combined L2 and L3 failures can therefore be the sum of both recovery times, so test them together.
- **Multicast control traffic.** HSRP, VRRP, and similar protocols use link-local multicast in 224.0.0.0/24. IGMP snooping implementations normally flood these groups, but verify this on your switches, since filtering them breaks the election.
- **Port security.** MAC limits on access or trunk ports may trigger violations when the vMAC moves between ports during a failover. Review port-security settings on gateway-facing ports.

**Routing considerations**

- Both gateways normally advertise the cell subnet into the routing protocol. Inbound traffic follows routing, not the FHRP, so it may arrive at the Standby/Backup gateway, which forwards it on the VLAN.
- When a **stateful firewall** or other stateful device sits upstream, asymmetric flows (outbound through one gateway, inbound through the other) can be dropped. Align routing with the FHRP roles, for example by raising the OSPF interface cost on the Standby gateway's SVI, so that inbound traffic prefers the Active gateway.
- Run OSPF with `passive-interface` on the cell SVIs so that end devices cannot form adjacencies. The cell subnet is still advertised.
- Gateway pairs at the IT/OT demilitarized zone (IDMZ) boundary are often firewalls. Firewall clusters present a shared virtual MAC and IP using vendor HA protocols, and the same tracking and split-brain considerations apply.

**Host configuration**

- Set every end device's default gateway to the **VIP**, never to a physical SVI address.
- If devices use DHCP, set the VIP in DHCP option 3 (router).
- Avoid the `use-bia` option (HSRP using the interface's burned-in MAC instead of the virtual MAC) on industrial segments. It changes the MAC on failover, and devices that ignore gratuitous ARP may keep the stale entry. Platform behavior varies.

### Security

A device that can send HSRP hellos or VRRP advertisements with a higher priority can become the Active/Master and capture or drop all routed traffic for the VLAN.

| Threat | Impact | Mitigation |
| --- | --- | --- |
| Rogue device claims Active/Master with high priority | Man-in-the-middle, denial of service, bypassing of firewall controls | Authentication (HSRP MD5/key chain), Layer 2 access control, port ACLs |
| Spoofed or replayed hellos | Unplanned failovers | MD5 authentication; TTL check on VRRP (TTL 255) |
| Rogue DHCP or ARP spoofing for the VIP | Hosts redirected away from the real gateway | DHCP snooping, Dynamic ARP Inspection |
| Unused ports on the cell VLAN | Easy attachment point for a rogue device | Shut down unused ports; port security |
| Management exposure | Config tampering | SSH, SNMPv3, management ACLs |

**Recommended controls**

- Enable HSRP authentication, preferring MD5 or key chains. Plain-text authentication offers little protection. VRRP's standard has no authentication, so rely on Layer 2 controls.
- On access ports facing end devices, block FHRP control traffic: HSRP (UDP 1985 to 224.0.0.2 and 224.0.0.102) and VRRP (IP protocol 112 to 224.0.0.18). Use a port ACL or equivalent where supported.
- In the **IEC 62443** model, a **zone** is a group of assets with shared security requirements and a **conduit** is the controlled communication path between zones. Treat the gateway pair as part of the zone-to-zone conduit and apply ACLs or firewall policy to the routed traffic.
- Enable syslog and SNMP traps for state changes, and alarm on unexpected transitions. State-change logging helps detect both faults and tampering.

### Verification and Troubleshooting

**Essential commands (Cisco IOS-XE style)**



```
show standby
show standby brief
show standby vlan 40
show vrrp
show vrrp brief
show vrrp all
show track
show ip arp 10.10.40.1
show mac address-table address 0000.0c9f.f028
show logging | include STANDBY|VRRP
debug standby events      ! use cautiously in production
```

**Linux (keepalived)**



```
ip -br addr show eth0
journalctl -u keepalived
tcpdump -n -i eth0 'ip proto 112'
```

For HSRP capture, use `tcpdump -n -i eth0 'udp port 1985'`.

**Output (illustrative; formatting varies by platform and version)**



```
GW-SW1# show standby brief
                     P indicates configured to preempt.
|
Interface   Grp  Pri P State   Active          Standby         Virtual IP
Vl40        40   120 P Active  local           10.10.40.3      10.10.40.1
Vl50        50   100 P Standby 10.10.50.3      local           10.10.50.1
```



```
GW-SW1# show vrrp brief
Interface          Grp A-F Pri Time Own Pre State   Master addr/Group addr
Vl40                40 IPv4 120    0   N  Y  MASTER  10.10.40.2(local) 10.10.40.1
```

**Common Problems**

| Symptom | Likely Cause | What to Check |
| --- | --- | --- |
| Both routers show Active/Master | Hellos not exchanged: VLAN pruned, inter-switch link down, ACL, version mismatch, authentication mismatch | Trunk allowed VLANs, `show standby`, ACLs, HSRP versions, authentication keys |
| MAC flapping messages for the vMAC | Split brain or Layer 2 loop | Switch logs, trunk status, RSTP state |
| Preferred router never becomes Active | Preempt disabled (HSRP default), tracking decrement active, wrong priority | `show standby`, `show track`, priority and preempt settings |
| Long failover | Default timers, no BFD, no tracking | Timers, tracking, application timeout comparison |
| Ping to VIP fails but forwarding works | VRRP accept mode disabled, or ACL | Platform accept-mode setting, ACLs |
| Hosts cannot reach off-subnet after failover | Standby has no route, uplink down, routing not converged | `show ip route`, tracking state, preempt delay |
| Repeated role changes (flapping) | Aggressive timers, congested control plane, unstable uplink | Timers, interface error counters, CPU, logs |
| One-way traffic through a firewall | Asymmetric routing between gateways | OSPF cost alignment, firewall logs |
| Gateway unreachable by one device only | Device uses a physical SVI address or wrong mask | Device gateway setting; ARP table shows vMAC |

**Systematic Troubleshooting Order**

1. Verify Layer 1 and Layer 2: link state, VLAN membership, trunk allowed lists, spanning tree state.
2. Confirm both gateways have the same group number, version, VIP, timers, and authentication.
3. Confirm hellos are sent and received (state output, packet capture).
4. Confirm the elected role matches the design (priority, preempt, tracking state).
5. Confirm the end device's gateway is the VIP and its ARP entry resolves to the vMAC.
6. Confirm routing on both gateways, including the return path.

### Commissioning and Failover Testing

1. **Baseline.** Record the current roles, priorities, tracked-object states, and routing tables. Start a continuous ping from an end device to a remote subnet at a short interval (for example, `ping -i 0.2`, platform permitting), and note the application diagnostics of critical devices.
2. **Planned handover.** Shut down the Active/Master SVI gracefully and measure the outage.
3. **Hard failure.** Remove power from the Active/Master and measure detection and recovery time.
4. **Uplink failure.** Disconnect the Active's tracked uplink and confirm the priority drop and takeover.
5. **Inter-gateway link failure.** Break the hello path in a controlled window and observe the split-brain behavior and recovery.
6. **Recovery.** Restore the failed gateway and measure the preempt-delay behavior and the second (failback) outage.
7. **Combined failures.** Where Layer 2 rings are present, test ring and gateway failures together.
8. **Document** measured outage times, compare them against the application timeouts, and archive the final configurations.

### Design Best Practices

- Use a consistent addressing convention, such as `.1` for the VIP and `.2`/`.3` for the physical gateways, and keep it documented.
- Match group numbers, versions, timers, and authentication on both gateways.
- Configure priorities, preemption, and tracking explicitly, with the decrement at least $P_{\text{active}} - P_{\text{standby}} + 1$.
- Use a preempt delay so a recovered gateway does not take over before routing converges.
- Track the uplinks (and optionally upstream reachability) on both gateways.
- Provide redundant, diverse links between the gateways, and permit the VLAN on every trunk.
- Align the Active/Master with the RSTP root and with the preferred routing path.
- Size each gateway so that one can carry the full load.
- Tune timers to the application's requirements and test the results. Do not choose the most aggressive values by default.
- Authenticate HSRP, block FHRP packets on access ports, and monitor state changes.
- Do not run HSRP and VRRP in the same group, and do not mix FHRP versions within a group.
- Remember that FHRPs protect only the first hop. Keep routing, firewall, and Layer 2 redundancy designed together.

### Practice Exercises

1. A VRRPv3 Backup has priority 90 and the Master advertises every 500 ms. Calculate the Master Down Interval and the detection window.
2. An HSRP gateway pair runs the default timers. What is the range of detection times after the Active fails?
3. The Active gateway has priority 110, the Standby has priority 100, and preemption is enabled on both. What is the minimum tracking decrement for the Active gateway's uplink?
4. Give the virtual MAC addresses for HSRPv1 group 40, HSRPv2 group 40, and VRRP VRID 40 (IPv4).
5. Both gateways report Active for VLAN 40, and the switch logs show the virtual MAC moving between ports. List three probable causes.
6. Two gateways each load-share at 60% utilization. What happens when one fails, and what is the recommended maximum utilization per node?
7. A routed SCADA session to a PLC drops during an 8-second failover, and the application timeout is 2 seconds. What can be done?

**Answers**

1. $T_{\text{skew}} = \frac{256 - 90}{256} \times 0.5 \approx 0.324$ s, so $T_{\text{down}} = 3 \times 0.5 + 0.324 \approx 1.824$ s. The detection window is about 1.324 s to 1.824 s.
2. With hello 3 s and hold 10 s, detection takes between 7 s and 10 s.
3. $D_{\min} = 110 - 100 + 1 = 11$. A decrement of 10 produces a tie at 100, which is then broken by IP address.
4. HSRPv1 group 40 (hex 0x28): `0000.0C07.AC28`. HSRPv2 group 40 (hex 0x028): `0000.0C9F.F028`. VRRP VRID 40: `00-00-5E-00-01-28`.
5. Hellos are not being exchanged. Typical causes are the VLAN pruned or not allowed on the inter-gateway trunk, a failed inter-gateway link, an ACL blocking FHRP packets, mismatched HSRP versions, or mismatched authentication.
6. The survivor would need to carry 120% of one node's capacity, so it overloads. Keep each node below roughly 50% utilization.
7. Reduce detection time with tuned timers or BFD, add tracking so failures are detected sooner, raise the application's timeout or retry tolerance where safe, and verify the improvement by fault-injection testing. A failover time that is still longer than the application timeout calls for a different architecture, such as a stacked or virtual-chassis gateway.

**Key Points**

- FHRPs give hosts with one static gateway a highly available first hop through a shared VIP and vMAC.
- HSRP is Cisco proprietary (hold time default 10 s, preemption off by default); VRRP is an IETF standard (failover about 3.6 s at defaults, preemption on by default).
- Failure detection time is bounded by the hold timer (HSRP) or the Master Down Interval $3 \times T_{\text{adv}} + T_{\text{skew}}$ (VRRP).
- Tracking, with a decrement of at least $P_{\text{active}} - P_{\text{standby}} + 1$, protects against upstream failures that the hello path cannot see.
- Preempt delays, redundant inter-gateway links, and RSTP and routing alignment prevent secondary outages and split brain.
- Authentication, access-port filtering of FHRP packets, and state-change monitoring protect the gateway election from rogue devices.
- Always measure end-to-end failover against the application's timeouts.

**Conclusion**

Gateway redundancy removes the first-hop single point of failure for devices that can hold only one static default gateway. HSRP and VRRP implement the same core idea of a virtual router, but differ in standardization, defaults, and features. The robust industrial design combines tuned timers, uplink tracking, delayed preemption, redundant gateway interconnects, aligned Layer 2 and routing design, and secured control traffic, all validated by structured failover testing.

**Related Topics**

- Bidirectional Forwarding Detection (BFD) integration with HSRP and VRRP
- GLBP and load-balancing gateways
- Stacking, virtual chassis, and MLAG as alternatives to FHRPs
- OSPF design for dual-gateway cell architectures
- IP SLA and object tracking design
- Layer 2 redundancy (RSTP, MRP, PRP, HSR) and its interaction with gateway failover
- IDMZ firewall high-availability clustering
- IPv6 first-hop redundancy and Router Advertisement behavior
- Layer 2 security controls (DHCP snooping, Dynamic ARP Inspection, port security)
- IEC 62443 zones and conduits
- Network monitoring with SNMP traps and syslog for FHRP state changes