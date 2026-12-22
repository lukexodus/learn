## Routers, Gateways, and NAT


### Introduction and Industrial Context

A switch connects devices inside one broadcast domain. To move traffic between different IP subnets, between a plant network and an enterprise network, or between a machine and a remote service, a **Layer 3 device** is required. In industrial networks that device is a router, a Layer 3 switch, or a firewall acting as a router. Three related ideas cover most of what a PLC engineer needs:

- **Routers** forward IP packets between networks based on a routing table.
- **Default gateways** are the router addresses that hosts use to reach everything outside their own subnet.
- **Network Address Translation (NAT)** rewrites IP addresses (and sometimes port numbers) in packets as they cross a boundary. In industrial work it is most often used to connect many identical machines to one plant network, or to share a single address toward an outside network.

Two concepts this topic builds on:

- A **subnet** is a range of IP addresses defined by an address and a subnet mask (or prefix length). Hosts in the same subnet reach each other directly using ARP and Ethernet. Hosts in different subnets must send traffic through a router.
- A **VLAN** is a logical Layer 2 broadcast domain on a managed switch, normally mapped to one IP subnet. Traffic between VLANs must pass through a Layer 3 device.

Routing and NAT questions appear throughout PLC projects: a SCADA server that cannot reach a PLC in another cell, an HMI that can ping local devices but nothing beyond, identical machines from an OEM that clash when connected to the same plant network, or a remote support connection that works one way only.

> Features, defaults, command syntax, and menu names vary by vendor, model, and firmware. Confirm details in the manufacturer's documentation for the exact equipment in use.

**Key Points**

- A router connects different IP subnets and makes forwarding decisions per packet using its routing table.
- A host sends traffic for remote subnets to its **default gateway**. Without a correct gateway, only same-subnet communication works.
- Routing must work in both directions. A packet that arrives but has no return route produces one-way communication.
- NAT changes addresses in transit. It solves address conflicts but breaks the end-to-end addressing assumption, and some industrial protocols are sensitive to it.
- NAT is not a security mechanism. Use firewalls and access rules to control traffic.
- Layer 2 protocols (for example PROFINET RT) and broadcast-based discovery cannot cross a router.

---

### Routing Fundamentals

#### What a Router Does

A router receives a frame, removes the Layer 2 header, examines the destination IP address, finds the best matching route, decrements the Time To Live (TTL) field, and builds a new Layer 2 frame for the next hop or the final destination.

| Action | Description |
| --- | --- |
| Route lookup | Compares the destination IP address with entries in the routing table and selects the most specific match |
| TTL decrement | Reduces the IPv4 TTL by 1, and drops the packet (sending an ICMP Time Exceeded message) if it reaches 0. This prevents endless routing loops |
| Re-framing | Replaces the source and destination MAC addresses for the next link |
| Checksum update | Recomputes the IPv4 header checksum because the TTL changed |
| Forwarding | Sends the packet out of the chosen interface to the next hop |

**Key idea:** the source and destination **IP** addresses stay the same end to end (unless NAT changes them), while the **MAC** addresses change at every Layer 3 hop.

#### The Routing Table

Each entry in a routing table typically contains:

| Field | Meaning |
| --- | --- |
| Destination network | Network address and prefix, for example `10.20.31.0/24` |
| Next hop | IP address of the next router, or "directly connected" |
| Outgoing interface | The interface used to send the packet |
| Metric | A cost used to compare routes learned by the same method |
| Administrative distance (or preference) | A trust ranking between different route sources (connected, static, dynamic protocols). The exact values are vendor specific |

Routes come from three sources:

| Source | Description | Industrial use |
| --- | --- | --- |
| Directly connected | Created automatically when an interface has an IP address and is up | Always present |
| Static | Entered manually by an administrator | Most common in plant networks, because topologies are stable and predictable |
| Dynamic (OSPF, RIP, BGP, EIGRP) | Learned from neighboring routers | Large plants, multi-site WANs, and networks with redundant paths |

#### Longest Prefix Match

When several routes match a destination, the router chooses the one with the **longest prefix** (the most specific route).

**Example**

A router has these routes:

| Route | Next hop |
| --- | --- |
| `0.0.0.0/0` | 10.20.30.254 (default route) |
| `10.20.0.0/16` | 10.20.30.2 |
| `10.20.31.0/24` | 10.20.30.3 |

A packet for `10.20.31.50` matches all three. The `/24` route has the longest prefix, so it is chosen and the packet goes to `10.20.30.3`. A packet for `10.20.99.5` matches the `/16` and the default route, so it goes to `10.20.30.2`. A packet for `8.8.8.8` matches only the default route.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="800" height="260" font-family="monospace">
<rect x="0" y="0" width="800" height="260" fill="#ffffff" />
<text x="400" y="24" font-size="16" text-anchor="middle" fill="#111111" font-weight="bold">Longest Prefix Match Example (svg_diagram)</text>
<rect x="20" y="45" width="360" height="40" fill="#e6e6e6" stroke="#111111" />
<text x="200" y="70" font-size="14" text-anchor="middle" fill="#111111">Destination 10.20.31.50</text>
<rect x="20" y="105" width="360" height="36" fill="#cfe3ff" stroke="#111111" />
<text x="30" y="128" font-size="13" fill="#111111">0.0.0.0/0 matches (prefix 0)</text>
<rect x="20" y="145" width="360" height="36" fill="#9cc2ff" stroke="#111111" />
<text x="30" y="168" font-size="13" fill="#111111">10.20.0.0/16 matches (prefix 16)</text>
<rect x="20" y="185" width="360" height="36" fill="#ffbf80" stroke="#111111" />
<text x="30" y="208" font-size="13" fill="#111111">10.20.31.0/24 matches (prefix 24) - chosen</text>
<text x="420" y="128" font-size="13" fill="#111111">All three routes include the destination.</text>
<text x="420" y="168" font-size="13" fill="#111111">The router prefers the most specific route:</text>
<text x="420" y="208" font-size="13" fill="#111111">the one with the longest prefix length.</text>
</svg>

#### Directly Connected, Static, and Default Routes

- A **connected route** exists for each active router interface.
- A **static route** says "to reach network X, send to next hop Y". The next hop must itself be reachable on a connected network.
- A **default route** (`0.0.0.0/0`) matches anything not matched by a more specific route. It points toward the exit of the network, such as the plant firewall or a site router.

**Example (conceptual, vendor syntax varies)**



```
ip route 10.20.31.0 255.255.255.0 10.20.30.3
ip route 0.0.0.0 0.0.0.0 10.20.30.254
```

#### Dynamic Routing Protocols (Overview)

| Protocol | Type | Notes |
| --- | --- | --- |
| RIP | Distance vector | Simple, slow convergence, limited scale. Rarely chosen for new designs |
| OSPF | Link state | Common in enterprise and plant backbones. Fast convergence and hierarchical areas |
| EIGRP | Advanced distance vector | Cisco-originated, widely used in Cisco environments |
| BGP | Path vector | Used between organizations and large WANs, rarely inside a plant |

Most PLC networks use static routes because the topology rarely changes and static routes are easy to audit. Dynamic routing is worth considering when many routers and redundant paths exist. [Inference: static routing is also easier for control engineers to troubleshoot, which is a common reason it is preferred on the plant floor.]

#### Router, Layer 3 Switch, and Firewall

| Device | Strengths | Typical industrial role |
| --- | --- | --- |
| Router | Rich routing features, WAN interfaces, VPN | Site connections, remote access, machine-to-plant boundaries |
| Layer 3 switch | Hardware-speed routing between VLANs using Switch Virtual Interfaces (SVIs) | Plant backbone and inter-VLAN routing |
| Industrial firewall (with routing) | Routing plus stateful filtering, inspection, VPN, and NAT | Zone boundaries, IT/OT separation, machine-builder cell protection |
| Industrial security or NAT router | Compact DIN-rail unit combining routing, firewall, and 1:1 NAT | Placing a machine behind a single address on the plant network |

---

### Default Gateways

#### How a Host Decides

Before sending, a host applies its own subnet mask to the destination:

1. Compute `source IP AND mask` and `destination IP AND mask`.
2. If the results are equal, the destination is local. The host resolves its MAC with ARP and sends directly.
3. If different, the host sends the frame to its **default gateway**, resolving the gateway's MAC with ARP.

```mermaid
flowchart TD
    A["Host builds packet for destination IP"] --> B{"Destination in own subnet?"}
    B -- "Yes" --> C["ARP for destination MAC"]
    C --> D["Send frame directly"]
    B -- "No" --> E{"Default gateway configured?"}
    E -- "No" --> F["Cannot send - network unreachable"]
    E -- "Yes" --> G["ARP for gateway MAC"]
    G --> H["Send frame to gateway with destination IP unchanged"]
    H --> I["Router forwards toward destination"]
```

#### Gateway Rules

- The gateway address must be **inside the host's own subnet**. A gateway outside the subnet is unreachable by definition.
- A convention (not a requirement) places the gateway at the first usable address, such as `.1`.
- Each host has one active default gateway for general traffic, though some operating systems and devices allow several, with different behaviors.
- A PLC that only talks to devices in its own subnet does not strictly need a gateway, but configuring the correct one avoids surprises when a SCADA server, engineering laptop, or time server is added in another subnet.
- A **wrong gateway** (or a gateway field left at `0.0.0.0` on a device that must reach other subnets) is among the most common causes of "works locally, fails remotely" problems.

#### Multiple Interfaces and Gateways

A device with two network interfaces (for example, a PLC or industrial PC with one port on a control network and one on a supervisory network) needs care:

- Normally only **one** interface should have a default gateway. The second network is reached through a more specific static route.
- Two default gateways can cause traffic to leave on the wrong interface and fail.

**Example: adding a static route on a Windows engineering workstation or industrial PC**



```
route print
route add 10.20.31.0 mask 255.255.255.0 192.168.50.1 -p
route delete 10.20.31.0
```

`-p` makes the route persistent across reboots. Use `route print` to confirm the table afterward.

#### The Return Path

Communication needs a route in **both** directions.

**Example**

A SCADA server `10.20.30.11/24` talks to a PLC `10.20.31.10/24`.

- The SCADA server sends to its gateway `10.20.30.1`, and the router forwards the packet into `10.20.31.0/24`.
- The PLC must reply to `10.20.30.11`. That address is outside its subnet, so the PLC sends the reply to its **own** default gateway.
- If the PLC's gateway is blank or wrong, the request arrives but the reply is lost. The symptom is a connection that never completes.

```mermaid
sequenceDiagram
    participant S as SCADA 10.20.30.11
    participant R as Router 10.20.30.1 / 10.20.31.1
    participant P as PLC 10.20.31.10
    S->>R: Packet to 10.20.31.10 (via gateway 10.20.30.1)
    R->>P: Forwarded into 10.20.31.0/24
    Note over P: Destination 10.20.30.11 is not local
    P->>R: Reply sent to PLC default gateway 10.20.31.1
    R->>S: Forwarded back to 10.20.30.0/24
```

---

### Inter-Subnet Routing Methods

| Method | Description | Considerations |
| --- | --- | --- |
| Router-on-a-stick | One trunk link to a router, one subinterface per VLAN | Simple, but the single link limits throughput |
| Layer 3 switch with SVIs | Each VLAN has a virtual interface with the gateway address | Hardware routing, common for plant backbones |
| Firewall as the gateway | Firewall interfaces hold the gateway addresses and filter each flow | Preferred where security policy is needed between zones |
| Routed ports | A physical port with an IP address, no VLAN | Used for point-to-point links, often with /30 or /31 subnets |

Routing adds a processing stage and, potentially, jitter. Time-critical cyclic traffic between a controller and its I/O is usually kept inside a single subnet, and routed paths carry supervisory and peer data. [Inference: how much latency routing adds depends on the device and load, so measure it for time-critical applications.]

---

### Protocol Behavior Across Routers

| Protocol or function | Crosses a router? | Notes |
| --- | --- | --- |
| PROFINET RT / IRT cyclic I/O | No | Layer 2 only (EtherType `0x8892`), controller and IO devices must share a broadcast domain |
| PROFINET DCP | No | Layer 2 discovery |
| EtherNet/IP explicit messaging | Yes | TCP port 44818 |
| EtherNet/IP implicit I/O | Yes, with conditions | UDP port 2222. Multicast I/O needs multicast routing, and the multicast TTL on some devices may need adjustment. Check device and vendor guidance |
| Modbus TCP | Yes | TCP port 502 |
| OPC UA | Yes | TCP, default 4840. Endpoint URLs containing IP addresses or host names can interact poorly with NAT |
| S7 communication (ISO-on-TCP) | Yes | TCP port 102 |
| ARP | No | Layer 2 broadcast |
| DHCP and BOOTP discovery | No, unless relayed | Needs a DHCP relay (IP helper) on the router |
| LLDP | No | Link-local |
| ICMP (ping, traceroute) | Yes | Useful for diagnostics, but may be blocked by firewall rules |

**DHCP relay:** a router interface configured with a helper address forwards DHCP broadcasts as unicast to a DHCP server on another subnet and inserts the client's subnet in the `giaddr` field, so the server picks the right address pool.

---

### Network Address Translation (NAT)

#### Why NAT Exists

NAT was introduced to conserve public IPv4 addresses and to connect private networks to the internet. Private ranges defined in RFC 1918 are not routable on the public internet:

| Range | CIDR |
| --- | --- |
| 10.0.0.0 – 10.255.255.255 | 10.0.0.0/8 |
| 172.16.0.0 – 172.31.255.255 | 172.16.0.0/12 |
| 192.168.0.0 – 192.168.255.255 | 192.168.0.0/16 |

In industrial networks NAT has a second, very practical use: letting several identical machines, each using the same internal addresses, coexist on one plant network.

#### Terminology

| Term | Meaning |
| --- | --- |
| Inside local | The address a device actually uses on its own (inside) network |
| Inside global | The address that represents the inside device on the outside network |
| Outside local / outside global | The corresponding terms for devices on the other side |
| Source NAT (SNAT) | Rewrites the source address of packets leaving the inside network |
| Destination NAT (DNAT) | Rewrites the destination address of packets entering, which maps an outside address to an inside host |
| NAT table (translation table) | The router's record of active translations, used to reverse the change on return traffic |

#### NAT Types

| Type | Description | Typical use |
| --- | --- | --- |
| Static NAT (1:1) | One inside address is permanently mapped to one outside address | Machine builders, publishing a single PLC or HMI to the plant network |
| Dynamic NAT | Inside addresses are mapped to addresses taken from a pool | Occasional, when several inside hosts need outside access |
| PAT / NAPT (Port Address Translation, also "NAT overload" or "masquerade") | Many inside addresses share one outside address, distinguished by port numbers | Home and enterprise internet access |
| Port forwarding | A specific outside address and port is mapped to an inside address and port (a form of DNAT) | Reaching a single service, such as a web server on an inside device |
| Source NAT with port forwarding combined | Mixed rules for specific flows | Specialized remote-access cases |

#### PAT (Many-to-One) Operation

With PAT, outgoing connections from many inside devices are rewritten to one outside address and a unique source port. The router records each mapping and reverses it for replies.

**Example**

| Direction | Source | Destination |
| --- | --- | --- |
| Inside, before NAT | 192.168.1.10:50001 | 203.0.113.50:443 |
| After NAT (outside) | 198.51.100.7:61001 | 203.0.113.50:443 |
| Reply from server | 203.0.113.50:443 | 198.51.100.7:61001 |
| Reply after NAT reversal | 203.0.113.50:443 | 192.168.1.10:50001 |

(Addresses shown are documentation examples.)

Because translation entries are created by **outbound** connections, a plain PAT setup blocks unsolicited inbound connections by default. That behavior is a side effect, not a security design. Explicit firewall rules are still required.

#### 1:1 NAT for Machine Builders

OEMs often deliver many copies of the same machine with identical internal addressing, for example PLC `192.168.1.10`, drive `192.168.1.20`, HMI `192.168.1.30`. Connecting two such machines to one plant network would create duplicate IP addresses.

**1:1 NAT** (also called static NAT or "NAT 1:1") places a NAT-capable router or firewall at the machine boundary. Each internal address is presented to the plant network as a unique external address. The machine's internal configuration does not change.

**Example**

| Machine | Device | Inside (machine) address | Outside (plant) address |
| --- | --- | --- | --- |
| Machine 1 | PLC | 192.168.1.10 | 10.20.31.110 |
| Machine 1 | HMI | 192.168.1.30 | 10.20.31.130 |
| Machine 2 | PLC | 192.168.1.10 | 10.20.31.210 |
| Machine 2 | HMI | 192.168.1.30 | 10.20.31.230 |

```mermaid
flowchart LR
    subgraph PLANT["Plant network 10.20.31.0/24"]
        SCADA["SCADA server 10.20.30.11 via plant router"]
    end
    NAT1["NAT router Machine 1 - outside 10.20.31.1xx"]
    NAT2["NAT router Machine 2 - outside 10.20.31.2xx"]
    subgraph M1["Machine 1 internal 192.168.1.0/24"]
        P1["PLC 192.168.1.10"]
        H1["HMI 192.168.1.30"]
    end
    subgraph M2["Machine 2 internal 192.168.1.0/24"]
        P2["PLC 192.168.1.10"]
        H2["HMI 192.168.1.30"]
    end
    SCADA --- NAT1
    SCADA --- NAT2
    NAT1 --- P1
    NAT1 --- H1
    NAT2 --- P2
    NAT2 --- H2
```

How it works for a request from the plant network:

1. SCADA sends a packet to `10.20.31.110` (Machine 1's PLC, plant side).
2. The NAT router receives it, rewrites the destination to `192.168.1.10`, and forwards it into Machine 1.
3. The PLC replies to the SCADA address. The NAT router matches the existing mapping, rewrites the source from `192.168.1.10` to `10.20.31.110`, and sends it to the plant.

For connections initiated **from inside the machine** toward the plant (for example, a PLC sending data to a plant server), the router must also translate the source address. Many 1:1 NAT devices do this automatically using the same mapping, but check the product documentation.

**Advantages**

- No change to machine software, addresses, or tested configuration.
- Conflicts disappear, since each machine is hidden behind unique plant-side addresses.
- Internal machine traffic stays local, and the machine boundary becomes a controlled firewall point.

**Disadvantages and cautions**

- The address a device believes it has differs from the address others use to reach it. Anything that carries an IP address inside the payload can break.
- Each translated device needs a plant-side address to be planned, documented, and kept unique.
- Layer 2 protocols (PROFINET RT, DCP) and broadcast discovery do not cross the NAT router.
- Multicast I/O typically does not pass through the NAT router unless the device explicitly supports multicast routing. [Unverified: support differs per product.]
- Engineering tools that browse the network by broadcast cannot find devices behind the router. Use direct IP entry with the translated address, or a VPN-based tool.
- Troubleshooting is harder because addresses differ on each side. Document the mapping carefully.

#### Protocols Sensitive to NAT

| Protocol or situation | Problem |
| --- | --- |
| Protocols that embed IP addresses in the payload (some CIP messages, OPC UA endpoint descriptions, some vendor protocols) | The embedded address is not rewritten, so the peer may try to connect to the inside address, which is unreachable from outside |
| Multicast or broadcast based I/O and discovery | Not translated and not routed in the typical case |
| IPsec in certain modes | Authentication of headers conflicts with address rewriting, so NAT traversal (NAT-T) is needed |
| Peer-to-peer connections initiated from outside | No translation entry exists, so connections fail unless port forwarding or 1:1 NAT is configured |
| Device that learns peer addresses from the packet payload (for example, some CIP connection paths) | May contact the wrong address after translation |

[Inference: whether a given industrial application works through NAT depends on the stack and on how the application encodes addresses. Test each protocol in the actual configuration before commissioning.]

**Example: OPC UA.** An OPC UA server returns its endpoint URL (for example `opc.tcp://192.168.1.10:4840`) during discovery. A client on the plant side that receives the *inside* address cannot reach it. The usual fixes are to configure the server with the externally reachable address or host name, or to use a DNS name that resolves correctly on each side.

#### NAT and Security

- NAT hides internal addressing but does not authenticate, inspect, or authorize traffic.
- Reachable services (via 1:1 NAT or port forwarding) are exposed to whatever can reach the translated address.
- Treat the NAT boundary as a firewall boundary: apply deny-by-default rules, permit only needed protocols and ports, and log events.
- In a zone-based model such as IEC 62443, a NAT router with a stateful firewall at the machine boundary can act as the conduit control point for that machine's zone.

---

### Firewalls and Routing Together

A router forwards whatever its routing table allows. A **firewall** adds policy. Industrial security routers combine both.

| Concept | Description |
| --- | --- |
| Stateful inspection | Tracks connections so return traffic is allowed automatically and unsolicited traffic is blocked |
| Rule order | Rules are evaluated in order, and the first match wins in most products |
| Deny by default | The final implicit rule blocks anything not explicitly permitted |
| Zones and policies | Rules written between named zones (for example Enterprise, DMZ, Control) |
| Application awareness | Some industrial firewalls understand protocols such as Modbus TCP, EtherNet/IP, and S7, and can allow only specific function codes or services |
| Logging | Permitted and denied flows recorded for review |

**Example firewall policy (conceptual table)**

| Source | Destination | Service | Action |
| --- | --- | --- | --- |
| SCADA 10.20.30.11 | PLC 10.20.31.10 | TCP 44818, UDP 2222 | Allow |
| Engineering VLAN 20 | Control VLAN 31 | TCP 44818, TCP 102, ICMP | Allow |
| Enterprise network | Control VLAN 31 | Any | Deny |
| Control VLAN 31 | Industrial DMZ historian replica | TCP 443 | Allow |
| Any | Any | Any | Deny and log |

---

### Routing Design for Plant Networks

#### Typical Layered Design

```mermaid
flowchart TB
    ENT["Enterprise network"]
    FW1["Enterprise firewall"]
    DMZ["Industrial DMZ"]
    FW2["Plant core firewall and router"]
    CORE["Core Layer 3 switch"]
    ACC1["Cell 1 switch - VLAN 31"]
    ACC2["Cell 2 switch - VLAN 32"]
    ENT --- FW1
    FW1 --- DMZ
    DMZ --- FW2
    FW2 --- CORE
    CORE --- ACC1
    CORE --- ACC2
```

#### Design Guidelines

- Choose the **routing boundary deliberately**: at the cell, at the area, or at the plant core.
- Use **point-to-point links** between routers with small subnets (a /30, or /31 where supported, per RFC 3021).
- Keep a **single, documented default route** toward the plant exit.
- Prefer **summarizable address blocks** (for example one /16 per site, one /24 per VLAN) so a few routes cover many networks.
- Use **static routes** for stable topologies and consider **OSPF** where redundancy or size justifies it.
- Plan **redundant gateways** where an outage of the router would stop production, using a first-hop redundancy protocol such as VRRP (open standard) or HSRP (Cisco) so hosts keep one virtual gateway address.
- Avoid **asymmetric routing** through stateful firewalls, because a firewall that sees only one direction of a flow will usually drop it.
- Keep **time-critical Layer 2 traffic** off routed boundaries.
- Reserve **address space for growth** and document every subnet, gateway, and route.

#### First-Hop Redundancy (VRRP Overview)

VRRP lets two routers share one virtual IP address and virtual MAC address. Hosts use the virtual IP as their default gateway. One router is the **master**, and the other is the **backup**. If the master fails, the backup takes over the virtual address after a short interval.

| Item | Description |
| --- | --- |
| Virtual IP | The gateway address configured on all hosts |
| Priority | Higher priority wins the master election |
| Advertisement interval | How often the master announces itself. The failover time depends on this interval and the configured timers |
| Preemption | Allows a higher-priority router to retake the master role when it returns |

[Inference: failover times from VRRP and HSRP typically range from under a second to a few seconds depending on timers and hardware. Verify against the product documentation and test the actual failover.]

---

### Practical Configuration Examples

#### Linux Router with IP Forwarding and NAT (nftables Example)

A conceptual example for a Linux-based gateway with `eth0` toward the plant and `eth1` toward the machine.



```
sysctl -w net.ipv4.ip_forward=1

nft add table ip nat
nft add chain ip nat prerouting  '{ type nat hook prerouting priority -100; }'
nft add chain ip nat postrouting '{ type nat hook postrouting priority 100; }'

# 1:1 NAT: plant address 10.20.31.110 maps to machine PLC 192.168.1.10
nft add rule ip nat prerouting  ip daddr 10.20.31.110 dnat to 192.168.1.10
nft add rule ip nat postrouting ip saddr 192.168.1.10 oifname "eth0" snat to 10.20.31.110
```

Persistent configuration, firewall filtering rules, and interface addressing are also required. This example only shows the translation logic.

#### Conceptual Router NAT Configuration (Cisco IOS Style)



```
interface GigabitEthernet0/0
 description Plant side
 ip address 10.20.31.5 255.255.255.0
 ip nat outside

interface GigabitEthernet0/1
 description Machine side
 ip address 192.168.1.1 255.255.255.0
 ip nat inside

ip nat inside source static 192.168.1.10 10.20.31.110
ip nat inside source static 192.168.1.30 10.20.31.130
```

Syntax and capabilities differ by vendor and platform.

#### Engineering Workstation Checks



```
ipconfig /all
route print
ping 10.20.31.110
tracert 10.20.31.110
arp -a
```

---

### Code Examples

#### Python: Longest Prefix Match Route Lookup

```python
import ipaddress

routes = [
    ("0.0.0.0/0", "10.20.30.254"),
    ("10.20.0.0/16", "10.20.30.2"),
    ("10.20.31.0/24", "10.20.30.3"),
]

def lookup(dest: str):
    addr = ipaddress.ip_address(dest)
    matches = [
        (ipaddress.ip_network(net), nh)
        for net, nh in routes
        if addr in ipaddress.ip_network(net)
    ]
    if not matches:
        return None
    return max(matches, key=lambda m: m[0].prefixlen)

for d in ["10.20.31.50", "10.20.99.5", "8.8.8.8"]:
    net, nh = lookup(d)
    print(f"{d:12} -> route {net} via {nh}")
```

**Output**



```
10.20.31.50  -> route 10.20.31.0/24 via 10.20.30.3
10.20.99.5   -> route 10.20.0.0/16 via 10.20.30.2
8.8.8.8      -> route 0.0.0.0/0 via 10.20.30.254
```

#### Python: Checking Whether a Host Needs Its Gateway

```python
import ipaddress

def needs_gateway(src_cidr: str, dest_ip: str) -> bool:
    iface = ipaddress.ip_interface(src_cidr)
    return ipaddress.ip_address(dest_ip) not in iface.network

print(needs_gateway("10.20.31.10/24", "10.20.31.100"))
print(needs_gateway("10.20.31.10/24", "10.20.30.11"))
```

**Output**



```
False
True
```

#### Python: Validating Gateway Configuration

```python
import ipaddress

hosts = {
    "PLC-01": ("10.20.31.10/24", "10.20.31.1"),
    "VFD-01": ("10.20.31.100/24", "10.20.32.1"),
    "HMI-01": ("10.20.31.200/24", "0.0.0.0"),
}

for name, (cidr, gw) in hosts.items():
    iface = ipaddress.ip_interface(cidr)
    gw_ip = ipaddress.ip_address(gw)
    if gw_ip == ipaddress.ip_address("0.0.0.0"):
        print(f"{name}: no gateway set (remote subnets unreachable)")
    elif gw_ip not in iface.network:
        print(f"{name}: gateway {gw} is outside {iface.network}")
    else:
        print(f"{name}: gateway {gw} OK")
```

**Output**



```
PLC-01: gateway 10.20.31.1 OK
VFD-01: gateway 10.20.32.1 is outside 10.20.31.0/24
HMI-01: no gateway set (remote subnets unreachable)
```

#### Python: Generating and Checking a 1:1 NAT Mapping Table

```python
import ipaddress
from collections import Counter

inside_hosts = {"PLC": "192.168.1.10", "VFD": "192.168.1.20", "HMI": "192.168.1.30"}
plant_net = ipaddress.ip_network("10.20.31.0/24")

def build_map(machine_index: int):
    base = machine_index * 10 + 100
    return {name: str(plant_net.network_address + base + i)
            for i, name in enumerate(inside_hosts.values())}

mapping = {}
for m in (1, 2, 3):
    for (name, inside), outside in zip(inside_hosts.items(), build_map(m).values()):
        mapping[(m, name)] = (inside, outside)

counts = Counter(o for _, o in mapping.values())
for (m, name), (inside, outside) in mapping.items():
    dup = " DUPLICATE" if counts[outside] > 1 else ""
    print(f"Machine {m} {name}: {inside} -> {outside}{dup}")
```

**Output**



```
Machine 1 PLC: 192.168.1.10 -> 10.20.31.110
Machine 1 VFD: 192.168.1.20 -> 10.20.31.111
Machine 1 HMI: 192.168.1.30 -> 10.20.31.112
Machine 2 PLC: 192.168.1.10 -> 10.20.31.120
Machine 2 VFD: 192.168.1.20 -> 10.20.31.121
Machine 2 HMI: 192.168.1.30 -> 10.20.31.122
Machine 3 PLC: 192.168.1.10 -> 10.20.31.130
Machine 3 VFD: 192.168.1.20 -> 10.20.31.131
Machine 3 HMI: 192.168.1.30 -> 10.20.31.132
```

The generated plan has no duplicates. In a real project, the plant-side addresses should follow the site addressing convention and be recorded in the address documentation.

---

### Commissioning Workflow for a Routed or NATed Connection

1. **Define the requirement:** which devices must talk, in which direction, using which protocols and ports.
2. **Check protocol routability:** confirm none of the needed functions are Layer 2 only or multicast-dependent without routing support.
3. **Plan addresses:** subnets, gateways, translated addresses, and routes. Check for overlaps.
4. **Configure interfaces** and gateways on the router, Layer 3 switch, or firewall.
5. **Add routes** on every device that needs to reach the remote subnet, including return routes.
6. **Configure NAT** (static 1:1 or PAT) and verify the mapping table.
7. **Apply firewall rules** with deny by default, then permit only the documented flows.
8. **Configure DHCP relay** if clients rely on DHCP across the router.
9. **Test in layers:** ping the local gateway, ping across the router, test the application port, then run the real application (I/O connection, SCADA tags, engineering access).
10. **Verify the return path** by checking the remote host's gateway or route.
11. **Test failure behavior:** unplug a link, power-cycle a router, and confirm recovery.
12. **Document and back up:** record the routing table, NAT table, rules, and device configurations.

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Can ping local devices but not other subnets | Missing or wrong default gateway | Check the host gateway is in its own subnet and points to the router |
| Request arrives but no reply (one-way communication) | Missing return route or wrong gateway on the destination device | Check the destination's gateway or static route back to the source |
| `Destination host unreachable` from the router | No route or the next hop is down | Check the routing table and the next-hop reachability |
| `Request timed out` without an ICMP error | Firewall or ACL drop, device offline, or return path problem | Check firewall logs, ACLs, and the destination device |
| Traceroute stops at one hop | Router missing a route, or ICMP blocked | Check the next hop's routing table and filter rules |
| Routing loop (TTL expired in transit) | Two routers pointing at each other | Correct the static routes or dynamic protocol configuration |
| Duplicate address conflicts when connecting identical machines | Same internal addresses on several machines | Use 1:1 NAT at each machine boundary or readdress the machines |
| NAT works for ping but the application fails | Protocol embeds IP addresses or uses multicast or Layer 2 traffic | Check protocol behavior, use the translated address in configuration, or avoid NAT for that function |
| Engineering software cannot browse devices behind a router | Discovery uses broadcast or Layer 2 | Connect by IP address, use a VPN designed for the tool, or connect on the same VLAN |
| PROFINET device not found from another subnet | Layer 2 discovery does not cross routers | Place controller and devices in the same VLAN |
| Intermittent failures through a firewall | Asymmetric routing breaks stateful inspection | Make forward and return paths traverse the same firewall |
| Two gateways on one device cause odd behavior | Multiple default routes on a dual-homed device | Keep one default gateway and use specific static routes for the other network |
| Failover to a backup router fails | Hosts lack the virtual gateway address, or VLAN not on backup | Verify VRRP/HSRP settings and VLANs on all paths |
| Clients in another VLAN get no DHCP lease | Missing DHCP relay or scope | Configure the helper address and a matching scope |
| Mapped address responds, but the wrong device answers | Overlapping NAT mappings or stale ARP | Review the NAT table and clear ARP caches |

**Useful diagnostics**

| Task | Command or tool |
| --- | --- |
| Show host routing table | `route print` (Windows), `ip route` (Linux) |
| Show router routing table | `show ip route` (Cisco style, other vendors differ) |
| Show NAT translations | `show ip nat translations` (Cisco style) |
| Trace the path | `tracert` (Windows), `traceroute` (Linux) |
| Show ARP table | `arp -a` |
| Capture traffic | Wireshark on a mirror port, with filters such as `ip.addr == 10.20.31.110` or `icmp` |

---

### Best Practices

- Choose where routing happens on purpose, and keep tightly coupled Layer 2 traffic inside one VLAN.
- Configure a correct default gateway on every device that must reach other subnets, and verify that the gateway is inside the device's own subnet.
- Always check the **return path**, not just the forward path.
- On dual-homed devices, keep one default gateway and use specific static routes for other networks.
- Use static routes for small, stable topologies and consider dynamic routing for larger or redundant ones.
- Use small point-to-point subnets between routers and summarizable address blocks overall.
- Use first-hop redundancy (VRRP or HSRP) where a gateway outage would stop production.
- Treat every routing boundary as a place to enforce policy, using stateful firewalls and deny-by-default rules.
- Use 1:1 NAT for machine builders delivering identical machines, and test each protocol through the NAT router before shipping.
- Never rely on NAT as a security control.
- Avoid NAT for protocols that embed addresses or depend on multicast or Layer 2 delivery, unless the vendor confirms support.
- Document every subnet, gateway, route, and NAT mapping, and keep configurations backed up with the PLC project files.
- Keep unmanaged hops and unknown routers out of control networks, and control who can add routes or devices.
- Test failover and recovery behavior during commissioning and after changes.

---

**Conclusion**

Routers and Layer 3 devices connect separate IP subnets, default gateways tell each host where to send traffic for remote networks, and NAT adjusts addresses at a boundary to solve overlap or address-sharing problems. A PLC engineer who understands subnet comparison, longest prefix routing, return paths, and the limits of NAT can diagnose most "reachable one way" and "works locally only" faults quickly. Sound designs route at deliberate boundaries, keep non-routable Layer 2 traffic inside a single VLAN, apply stateful firewall policy between zones, test protocols through any translation, and record every address and route so the network stays maintainable as the plant grows.

**Related Topics**

- IP addressing and subnetting
- VLANs and network segmentation
- Managed and unmanaged switches
- Layer 3 switching and SVIs
- Industrial firewalls and access control lists
- Industrial DMZ design
- IEC 62443 zones and conduits
- VRRP and HSRP first-hop redundancy
- OSPF and static routing design
- DHCP relay and reservations
- Multicast routing and IGMP for EtherNet/IP I/O
- VPN and secure remote access for machines
- OPC UA endpoints and NAT considerations
- Network diagnostics with Wireshark