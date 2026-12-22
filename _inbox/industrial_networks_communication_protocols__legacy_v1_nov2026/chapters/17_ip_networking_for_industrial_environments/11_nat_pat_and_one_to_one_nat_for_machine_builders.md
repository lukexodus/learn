## NAT, PAT, and One to One NAT for Machine Builders


### Overview and Industrial Relevance

**Network Address Translation (NAT)** rewrites IP addresses (and sometimes transport ports) in packet headers as packets cross a boundary between two address domains. Machine builders (OEMs and system integrators) use it because they ship **identical, pre-validated machines** with **fixed IP addressing**, usually in a private range such as `192.168.0.0/24` or `192.168.1.0/24`. When a plant installs several of these machines, the same subnet and the same host addresses appear many times.

| Problem | Why it occurs | NAT-based remedy |
| --- | --- | --- |
| Duplicate subnets on one plant network | Every machine ships with the same addressing | Translate each machine's inside subnet to a unique plant-facing subnet |
| Hard-coded IPs in PLC programs, HMI projects, drive configs | Changing them means re-validation, re-certification, or software rebuilds | Leave inside addressing untouched and translate at the boundary |
| Plant IT policy forbids foreign address ranges | Plant addressing is centrally managed | Present only plant-assigned addresses to the plant |
| One machine type, many customers with different addressing | OEM wants one standard design | Only the NAT boundary configuration differs per site |
| Remote service by the OEM over VPN to many customers | Overlapping customer subnets collide in the OEM's service network | Translate each customer machine to a unique virtual prefix |
| Limited exposure of machine devices | Plant systems need only a few services | Expose selected addresses or ports, hide the rest |

**Key Points**

- NAT is an **adaptation tool for fixed or overlapping addressing**, not a security control and not a replacement for a proper address plan. Where devices can be re-addressed cheaply and safely, re-addressing is usually cleaner.
- **One-to-one (1:1) NAT** keeps every device individually reachable and suits protocols with fixed ports. **PAT** (Port Address Translation) conserves addresses and suits outbound-initiated traffic.
- Layer 2-only industrial protocols (PROFINET RT, EtherCAT, GOOSE and similar) cannot cross a routed NAT boundary. They stay inside the machine network.
- Several application protocols embed IP addresses or hostnames in their payload. These can break behind NAT even though the headers are translated correctly.
- Syntax, defaults, timers, and feature support vary by vendor, platform, and software version. Examples use Linux nftables/iptables and Cisco IOS-XE style syntax, and should be checked against your device documentation.

### Standards and Terminology

| Document | Subject |
| --- | --- |
| RFC 1918 | Private IPv4 address ranges |
| RFC 6598 | Shared address space `100.64.0.0/10` (carrier-grade NAT) |
| RFC 2663 | NAT terminology and considerations |
| RFC 2993 | Architectural implications of NAT |
| RFC 3022 | Traditional NAT (Basic NAT and NAPT) |
| RFC 3027 | Protocol complications with NAT |
| RFC 3235 | Guidelines for NAT-friendly application design |
| RFC 4787 | NAT behavioral requirements for UDP |
| RFC 5382 | NAT behavioral requirements for TCP |
| RFC 5508 | NAT behavioral requirements for ICMP |
| RFC 3948 | UDP encapsulation of IPsec ESP (NAT traversal) |
| RFC 6296 | IPv6-to-IPv6 Network Prefix Translation (NPTv6) |

**Private IPv4 ranges (RFC 1918)**

| Block | Prefix | Addresses |
| --- | --- | --- |
| 10.0.0.0 to 10.255.255.255 | `10.0.0.0/8` | $2^{24} = 16{,}777{,}216$ |
| 172.16.0.0 to 172.31.255.255 | `172.16.0.0/12` | $2^{20} = 1{,}048{,}576$ |
| 192.168.0.0 to 192.168.255.255 | `192.168.0.0/16` | $2^{16} = 65{,}536$ |

#### Address Terminology

Four terms (Cisco-style, derived from RFC 2663) describe each address from two viewpoints:

| Term | Meaning | Example |
| --- | --- | --- |
| Inside local | Address of an inside host as seen on the inside network | PLC `192.168.1.10` |
| Inside global | Address that represents the inside host to the outside network | `10.20.1.10` |
| Outside local | Address of an outside host as seen from the inside | SCADA `10.20.100.50` (unchanged unless the outside is also translated) |
| Outside global | Real address of the outside host on the outside network | SCADA `10.20.100.50` |

In machine-builder deployments, **inside** is the machine network, and **outside** is the plant network. Some vendors label the machine side "LAN/internal" and the plant side "WAN/external". Check the labeling convention of the product.

### The Overlapping Subnet Problem

A router cannot forward correctly between two interfaces that hold the same subnet, because a destination such as `192.168.1.10` matches both and the forwarding decision is ambiguous. A plant network therefore cannot directly interconnect several machines that all use `192.168.1.0/24`.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="800" height="470" role="img" aria-labelledby="t1 d1">
<title id="t1">Machine Builder NAT Topology (svg_diagram)</title>
<desc id="d1">Three identical machines each use the inside subnet 192.168.1.0/24 behind a NAT router. The plant sees each machine as a unique subnet 10.20.1.0/24, 10.20.2.0/24, and 10.20.3.0/24.</desc>
<rect width="800" height="470" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Machine Builder NAT Topology (svg_diagram)</text>
<rect x="80" y="40" width="640" height="44" rx="6" fill="#eeeeee" stroke="#555555" stroke-width="1.5" />
<text x="400" y="59" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Plant OT Network 10.20.0.0/16 (outside)</text>
<text x="400" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SCADA 10.20.100.50, MES 10.20.100.60, machine-connect VLAN 10.20.0.0/24</text>
<line x1="130" y1="84" x2="130" y2="150" stroke="#555555" stroke-width="2" />
<line x1="400" y1="84" x2="400" y2="150" stroke="#555555" stroke-width="2" />
<line x1="670" y1="84" x2="670" y2="150" stroke="#555555" stroke-width="2" />
<text x="138" y="122" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#111111">outside .101</text>
<text x="408" y="122" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#111111">outside .102</text>
<text x="678" y="122" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#111111">outside .103</text>
<rect x="20" y="150" width="220" height="66" rx="6" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.5" />
<text x="130" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">NAT Router M1</text>
<text x="130" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Out 10.20.0.101 | In 192.168.1.254</text>
<text x="130" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">1:1 NAT 192.168.1.x to 10.20.1.x</text>
<rect x="290" y="150" width="220" height="66" rx="6" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.5" />
<text x="400" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">NAT Router M2</text>
<text x="400" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Out 10.20.0.102 | In 192.168.1.254</text>
<text x="400" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">1:1 NAT 192.168.1.x to 10.20.2.x</text>
<rect x="560" y="150" width="220" height="66" rx="6" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.5" />
<text x="670" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">NAT Router M3</text>
<text x="670" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Out 10.20.0.103 | In 192.168.1.254</text>
<text x="670" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">1:1 NAT 192.168.1.x to 10.20.3.x</text>
<line x1="130" y1="216" x2="130" y2="262" stroke="#2e7d32" stroke-width="2" />
<line x1="400" y1="216" x2="400" y2="262" stroke="#2e7d32" stroke-width="2" />
<line x1="670" y1="216" x2="670" y2="262" stroke="#2e7d32" stroke-width="2" />
<rect x="20" y="262" width="220" height="100" rx="6" fill="#e8f6e8" stroke="#2e7d32" stroke-width="1.5" />
<text x="130" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Machine 1 LAN (inside)</text>
<text x="130" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">192.168.1.0/24</text>
<text x="130" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC .10 HMI .11 Drive .12</text>
<text x="130" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1f5fa8">Plant sees 10.20.1.10 / .11 / .12</text>
<rect x="290" y="262" width="220" height="100" rx="6" fill="#e8f6e8" stroke="#2e7d32" stroke-width="1.5" />
<text x="400" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Machine 2 LAN (inside)</text>
<text x="400" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">192.168.1.0/24</text>
<text x="400" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC .10 HMI .11 Drive .12</text>
<text x="400" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1f5fa8">Plant sees 10.20.2.10 / .11 / .12</text>
<rect x="560" y="262" width="220" height="100" rx="6" fill="#e8f6e8" stroke="#2e7d32" stroke-width="1.5" />
<text x="670" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Machine 3 LAN (inside)</text>
<text x="670" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">192.168.1.0/24</text>
<text x="670" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC .10 HMI .11 Drive .12</text>
<text x="670" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1f5fa8">Plant sees 10.20.3.10 / .11 / .12</text>
<text x="400" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Every machine uses identical inside addressing. Only the NAT boundary differs per machine.</text>
<text x="400" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">The plant core routes each mapped prefix (10.20.n.0/24) to the matching router outside address.</text>
<text x="400" y="436" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Layer 2 traffic (PROFINET RT, EtherCAT) stays inside each machine LAN and is never translated.</text>
</svg>

### How NAT Works

A NAT device keeps a **translation table** (or connection-tracking table) that maps original header fields to translated header fields. For each packet it:

1. Matches the packet against configured rules or an existing translation entry.
2. Rewrites the source address (**SNAT**, source NAT), the destination address (**DNAT**, destination NAT), and, for PAT, the transport ports.
3. Recalculates the IP header checksum and the TCP/UDP checksum (which covers a pseudo-header containing the addresses).
4. Applies the reverse translation to return traffic belonging to the same flow.
5. Routes and forwards the packet.

```mermaid
flowchart TD
    A["Packet received on an interface"] --> B{"Existing translation or connection entry?"}
    B -- "Yes" --> C["Apply stored translation"]
    B -- "No" --> D{"Matches a NAT rule?"}
    D -- "Yes" --> E["Create entry and allocate address and port"]
    E --> C
    D -- "No" --> F["Forward unchanged"]
    C --> G["Rewrite headers and recompute checksums"]
    G --> H["Route lookup and forward"]
    F --> H
```

**Source NAT versus destination NAT**

| Type | Rewrites | Typical trigger | Machine-builder use |
| --- | --- | --- | --- |
| SNAT / masquerade | Source address (and port) | Connection leaving the machine network | Machine devices appear as a plant address |
| DNAT | Destination address (and port) | Connection entering the machine network | Plant clients reach a mapped address or port |
| Twice NAT | Both source and destination | Overlap between inside and outside address ranges | Inside range collides with the real plant range |
| Hairpin (NAT loopback) | Translates traffic that returns to the same inside network | Inside client reaching an inside server through its mapped address | Rare in machine networks |

**Key Points**

- Standard NAT is **connection-oriented**. It needs bidirectional traffic through the same device, so asymmetric routing around a NAT router breaks flows.
- The translation table has finite size and idle timeouts. These matter for long-lived industrial sessions (see Timers and Session Persistence).

### NAT Types

| Type | Mapping | Direction | Address use | Best fit |
| --- | --- | --- | --- | --- |
| Static NAT (1:1) | One inside address to one outside address, permanent | Bidirectional | One outside address per exposed device | Machine devices that must be reachable and keep fixed ports |
| Static network NAT (prefix mapping, NETMAP) | Whole prefix to equally sized prefix, host offset preserved | Bidirectional | One outside prefix per machine | Standard machine template |
| Dynamic NAT | Inside address to an address from a pool, on demand | Mostly outbound | Pool of outside addresses | Rare in industrial networks |
| PAT / NAPT / overload / masquerade | Many inside addresses to one outside address, distinguished by port | Outbound-initiated | One outside address for the machine | Machine acts as a client (OPC UA client, MQTT, NTP, syslog) |
| Port forwarding (static PAT, DNAT) | Outside address and port to inside address and port | Inbound-initiated | One outside address, many ports | One or two services exposed, ports adjustable |
| Twice NAT | Both source and destination rewritten | Both | Variable | Overlap with the plant range |
| NAT64 / NPTv6 | IPv6 translation variants | Varies | Varies | Uncommon in industrial control networks |

### One-to-One (1:1) NAT

#### Concept

In 1:1 NAT every inside address has its own outside address. Outbound packets from an inside device have the source rewritten to the mapped outside address. Inbound packets to the mapped outside address have the destination rewritten to the inside address. The mapping is static and needs no ports to be translated, so **ports and protocols pass through unchanged**.

For **prefix mapping**, inside prefix $P_{\text{in}}$ and outside prefix $P_{\text{out}}$ must have the same length. The host portion (offset) is preserved:

$$A_{\text{out}} = P_{\text{out}} + \left(A_{\text{in}} - P_{\text{in}}\right)$$

Equivalently, with netmask $M$ and bitwise operations:

$$A_{\text{out}} = \left(A_{\text{in}} \land \lnot M\right) \lor P_{\text{out}}$$

**Example: Mapping calculation**

Machine 7, inside prefix `192.168.1.0/24`, outside prefix `10.20.7.0/24`:

| Inside address | Offset | Outside address |
| --- | --- | --- |
| 192.168.1.10 (PLC) | 10 | 10.20.7.10 |
| 192.168.1.11 (HMI) | 11 | 10.20.7.11 |
| 192.168.1.12 (Drive) | 12 | 10.20.7.12 |
| 192.168.1.254 (NAT router, inside) | 254 | not mapped by default |

Keeping the last octet identical ("same host octet") makes documentation, troubleshooting, and training simple. The machine ID appears in the third octet.

**Example: Scripted mapping**

```python
import ipaddress

def map_address(addr, inside_net, outside_net):
    a = ipaddress.ip_address(addr)
    inside = ipaddress.ip_network(inside_net)
    outside = ipaddress.ip_network(outside_net)
    if a not in inside or inside.prefixlen != outside.prefixlen:
        raise ValueError("address not in inside prefix, or prefix lengths differ")
    offset = int(a) - int(inside.network_address)
    return ipaddress.ip_address(int(outside.network_address) + offset)

for machine_id in range(1, 4):
    print(machine_id, map_address("192.168.1.10", "192.168.1.0/24", f"10.20.{machine_id}.0/24"))
```

**Output**



```
1 10.20.1.10
2 10.20.2.10
3 10.20.3.10
```

#### Selective Mapping (Exposure Minimization)

A full prefix map exposes every inside address to the plant, so access control relies entirely on the firewall policy. **Selective 1:1 NAT** maps only the devices that the plant must reach (for example, the PLC and the HMI) and leaves drives, I/O blocks, and safety devices unmapped and therefore unreachable.

| Inside device | Mapped? | Reason |
| --- | --- | --- |
| PLC (192.168.1.10) | Yes, 10.20.n.10 | SCADA/OPC UA access |
| HMI web server (192.168.1.11) | Yes, 10.20.n.11 | Remote diagnostics |
| Drives, I/O, safety devices | No | Not required by plant systems |

#### Sizing the Mapped Prefix

For $H$ exposed hosts, the smallest sufficient mapped prefix has length:

$$L = 32 - \left\lceil \log_{2}\left(H + 2\right) \right\rceil$$

For example, with $H = 20$ the result is $\lceil \log_2 22 \rceil = 5$ host bits, so $L = 27$ (a `/27`, with 30 usable hosts). With the offset-preserving rule, a mapped prefix must still cover the highest inside host number being exposed, so a device at `.200` needs a prefix at least large enough to contain offset 200. Choosing a `/24` per machine keeps this simple.

#### Return Traffic and the Inside Gateway

When a plant client connects through a 1:1 mapping, the PLC must send its replies back through the NAT router. Two designs exist:

| Design | Source address seen by the PLC | Requirement on the PLC | Trade-off |
| --- | --- | --- | --- |
| **DNAT only** | The real plant client address (e.g., `10.20.100.50`) | PLC default gateway must be the NAT router's inside address | PLC logs and IP-based access lists see the true client |
| **DNAT plus inside source NAT** | The router's inside address (`192.168.1.254`) | None, the PLC replies on-link | Simple for devices with no gateway, but the real client identity is hidden from the PLC |

Set the PLC's default gateway to the NAT router's inside address (`192.168.1.254` in these examples) whenever PLC-initiated connections to the plant (OPC UA client, MQTT, NTP, syslog) are also required.

```mermaid
sequenceDiagram
    participant S as SCADA 10.20.100.50
    participant N as NAT Router
    participant P as PLC 192.168.1.10
    participant M as MES 10.20.100.60
    S->>N: Request src 10.20.100.50, dst 10.20.1.10, dport 502
    Note over N: Destination NAT 10.20.1.10 to 192.168.1.10
    N->>P: Request src 10.20.100.50, dst 192.168.1.10, dport 502
    P->>N: Reply src 192.168.1.10, dst 10.20.100.50
    Note over N: Source NAT 192.168.1.10 to 10.20.1.10
    N->>S: Reply src 10.20.1.10, dst 10.20.100.50
    P->>N: PLC initiated, src 192.168.1.10, dst 10.20.100.60, dport 4840
    Note over N: Source NAT 192.168.1.10 to 10.20.1.10
    N->>M: src 10.20.1.10, dst 10.20.100.60, dport 4840
```

#### Making Mapped Addresses Reachable on the Plant Network

The plant network must be able to deliver packets destined for the mapped addresses to the NAT router. There are two common approaches:

| Approach | Description | Notes |
| --- | --- | --- |
| **Routed mapped prefix** | Mapped prefix (e.g., `10.20.1.0/24`) is not on any plant interface. The plant core holds a static route to the router's outside address. | Clean and scalable. Preferred. |
| **Same-subnet mapping** | Mapped addresses lie inside the router's outside subnet. The router answers ARP for them (proxy ARP behavior). | Simple on small networks, but ARP behavior differs by platform and consumes plant-subnet addresses. |

**Example: Plant core static routes (Cisco IOS-XE style)**



```
ip route 10.20.1.0 255.255.255.0 10.20.0.101
ip route 10.20.2.0 255.255.255.0 10.20.0.102
ip route 10.20.3.0 255.255.255.0 10.20.0.103
```

If the plant core runs a dynamic routing protocol such as OSPF (Open Shortest Path First, a link-state interior gateway protocol), these static routes can be redistributed with a prefix filter. The inside prefix (`192.168.1.0/24`) must **never** be advertised into plant routing.

### PAT (Port Address Translation)

#### Concept

PAT (also called NAPT, NAT overload, or masquerade) translates many inside hosts to **one outside address**, distinguishing flows by rewriting the source **port**. The translation is keyed on the connection 5-tuple (protocol, source address, source port, destination address, destination port).

**Example: Outbound PAT entry**

| Direction | Source | Destination |
| --- | --- | --- |
| Original (inside) | 192.168.1.10:49152 | 10.20.100.60:4840 |
| Translated (outside) | 10.20.0.101:49152 | 10.20.100.60:4840 |
| Second inside host | 192.168.1.11:49152 | 10.20.100.60:4840 |
| Translated (outside) | 10.20.0.101:49153 | 10.20.100.60:4840 |

Because both inside hosts used source port 49152, the router assigns a different outside port to the second.

#### Port Capacity

Ports 1024 to 65535 give

$$N_{\text{ports}} = 65535 - 1024 + 1 = 64512$$

assignable ports per protocol. Linux commonly uses a narrower default ephemeral range (`32768` to `60999`), which gives $60999 - 32768 + 1 = 28232$ ports. [Inference] When an implementation can reuse a port for different destination tuples, the maximum number of simultaneous sessions is approximately:

$$S_{\max} \approx N_{\text{ports}} \times N_{\text{dest}}$$

where $N_{\text{dest}}$ is the number of distinct (destination address, destination port, protocol) tuples. Industrial machines normally open few sessions, so port exhaustion is rare, but the capacity of the translation table and the CPU are still platform limits.

#### Inbound Access with Port Forwarding (Static PAT)

PAT creates mappings only for outbound connections. To let the plant start connections inbound, configure **port forwarding** (static PAT), which maps an outside address and port to an inside address and port.

| Outside (plant sees) | Inside (translated to) | Service |
| --- | --- | --- |
| 10.20.0.101:10502 | 192.168.1.10:502 | Modbus TCP to PLC |
| 10.20.0.101:14840 | 192.168.1.10:4840 | OPC UA to PLC |
| 10.20.0.101:8443 | 192.168.1.11:443 | HMI web interface |

This works when the client software lets the operator set the **destination port**. Many industrial clients can do so for Modbus TCP and HTTP, but protocols with fixed well-known ports cannot be remapped by every client (for example, S7 communication on TCP 102, or EtherNet/IP on TCP 44818 and UDP 2222). Fixed-port services that must be reached on more than one inside device need 1:1 NAT.

#### PAT Limitations in Industrial Use

- **Outbound only by default.** No plant system can reach a machine device unless a forward is configured.
- **Broadcast and multicast are not translated.** Device discovery and multicast I/O do not cross.
- **Fixed port numbers.** Protocols that hardcode both source and destination ports (such as EtherNet/IP implicit I/O on UDP 2222) may clash with port allocation, and PAT may alter the source port in ways the peer does not expect.
- **State loss on reboot or failover.** Dynamic mappings disappear, which resets established sessions unless state is synchronized.
- **Identity hiding.** Plant servers see only the single outside address, so they cannot distinguish machine devices behind it.

### Protocol Behavior Through NAT

| Protocol | Port / Layer | 1:1 NAT | PAT with port forwarding | Notes |
| --- | --- | --- | --- | --- |
| Modbus TCP | TCP 502 | Works | Works if the client can set the port | No addresses embedded in the payload |
| Siemens S7 communication | TCP 102 | Works | Limited | Clients typically use the fixed port 102, so multiple devices need 1:1 NAT |
| EtherNet/IP explicit messaging | TCP 44818 | Generally works | Limited | Some CIP identity/socket-address items carry IP addresses in the payload, so displayed addresses may be wrong [verify per vendor] |
| EtherNet/IP implicit I/O (Class 1) | UDP 2222 | Unicast generally works | Poor | Multicast I/O is not translated, so prefer unicast connections across NAT and verify per device |
| PROFINET RT/IRT, DCP | Layer 2 (EtherType 0x8892) | Not applicable | Not applicable | Layer 2 only, never crosses a router; keep controller and devices inside one machine network |
| EtherCAT (native), GOOSE, Sampled Values | Layer 2 | Not applicable | Not applicable | Same as above |
| OPC UA | TCP 4840 | Works only if endpoint URL and certificate match the address the client uses | Same condition | The server returns endpoint URLs in `GetEndpoints`. If they contain the inside address, the client cannot follow them. Use DNS names or configure the server's advertised endpoint [verify per stack] |
| MQTT | TCP 1883 / 8883 | Works | Excellent for outbound (client) use | Machine is the client, so PAT is ideal |
| DNP3, IEC 60870-5-104 | TCP/UDP 20000, TCP 2404 | Works | Works | No embedded addresses |
| HTTP/HTTPS | TCP 80 / 443 | Works | Works | Check absolute URLs, redirects, `Host` header handling, and TLS certificate names |
| SNMP | UDP 161/162 | Works | Works | SNMPv1 traps contain an agent-address field that is not rewritten |
| NTP | UDP 123 | Works | Works for client use | Machine as client behind PAT is the typical case |
| FTP (active or passive) | TCP 20/21 | Needs an application-layer gateway (ALG) | Needs ALG | Addresses and ports are embedded in the control channel |
| BACnet/IP | UDP 47808 | Caution | Poor | Broadcast discovery, and BBMD/forwarded messages carry original addresses in the payload |
| IEEE 1588 PTP | UDP 319 / 320 and Layer 2 | Not recommended | Not recommended | Multicast and timestamp accuracy; use a boundary clock rather than NAT |
| IPsec ESP | IP protocol 50 | Needs NAT traversal (UDP 4500, RFC 3948) | Same | AH is incompatible with NAT because it authenticates the addresses |
| ICMP | IP protocol 1 | Works | Works | Echo identifiers and the embedded headers in ICMP errors are translated by capable NAT devices |

**Key Points**

- NAT breaks only protocols that carry addresses or hostnames **inside the payload**, or that use multicast, broadcast, or Layer 2 delivery.
- Test each application-layer connection end to end through the NAT device. A successful ping proves very little.
- Engineering software that finds devices by broadcast or Layer 2 discovery cannot see devices behind NAT. Connect by explicit IP address, and be aware that some tools compare the project's configured address with the device's real address [verify per tool].

### Machine Builder Architectures

#### Architecture A: Dedicated NAT Router or Firewall per Machine

Each machine has a small industrial router/firewall with one **machine-facing (inside)** port and one **plant-facing (outside)** port. The router handles NAT, firewalling, and optionally VPN. The machine configuration is identical across all machines. Only three site-specific values change: the router's outside address, the mapped prefix, and the firewall rules.

Industrial NAT routers and security appliances commonly offer 1:1 NAT, source NAT/masquerade, and port forwarding. Examples of product families that offer this include Siemens SCALANCE S/SC-600 devices, Moxa EDR/NAT series, Phoenix Contact mGuard devices, and Hirschmann/Belden security routers. Feature sets, licensing, and terminology vary by model and firmware, so verify NAT support before design.

**Example: Standard template parameters**

| Parameter | Machine 1 | Machine 2 | Machine 3 |
| --- | --- | --- | --- |
| Inside prefix | 192.168.1.0/24 | 192.168.1.0/24 | 192.168.1.0/24 |
| Router inside address | 192.168.1.254 | 192.168.1.254 | 192.168.1.254 |
| Router outside address | 10.20.0.101 | 10.20.0.102 | 10.20.0.103 |
| Mapped prefix | 10.20.1.0/24 | 10.20.2.0/24 | 10.20.3.0/24 |

#### Architecture B: NAT on an Industrial Layer 3 Switch

Some industrial Layer 3 switches (for example certain Cisco Industrial Ethernet or Stratix-class platforms) include NAT in specific software feature sets. This removes a device from the machine panel but couples NAT with switching in one failure domain. [Verify] support, licensing, and hardware-acceleration behavior per model and release, since NAT on switch platforms often has restrictions on supported rule types and scale.

#### Architecture C: Multi-Network Machines

A machine may contain several subnets, such as a control network, a vision/robot network, and a safety or drive network. Translate **only** the subnets that the plant must reach, and treat the others as internal and unreachable.

| Machine subnet | Plant access required | NAT treatment |
| --- | --- | --- |
| Control (PLC, HMI) | Yes, SCADA and diagnostics | Selective 1:1 NAT |
| Vision/robot | Occasionally, for service | Port forward through a firewall rule or none |
| Drive/safety | No | No mapping, no route |

#### Architecture D: Remote Service Access (OEM VPN)

An OEM's service center connects to machines at many customers. Every customer's machine uses the same inside prefix, so the OEM's VPN concentrator would see overlapping subnets. Each machine's remote-access gateway applies 1:1 NAT so that every machine appears under a unique virtual prefix in the service network (for example, `172.31.n.0/24` for machine $n$).

- NAT must occur **before** the VPN policy (or tunnel selector) match, so that the selectors use the mapped prefix. Order of operations differs between vendors [verify per platform].
- Use outbound-initiated VPNs from the machine to the OEM where the customer's policy allows it, so no inbound firewall opening is required at the customer site.
- NAT traversal (UDP 4500) is needed when IPsec crosses a PAT device.
- Machine remote access is a security-critical function. Apply authentication, logging, and customer-controlled enablement.

#### Architecture E: Dual-Interface Controllers (No NAT)

Some PLCs provide two separate Ethernet interfaces on different subnets, one for the machine network and one for the plant network. The plant-facing interface carries its own plant-assigned address, so SCADA and OPC UA traffic reaches the controller directly with no translation. Only the controller sits on both networks, so other devices in the machine (HMI, drives) are not reachable by the plant. Many controllers do not forward routed traffic between their two interfaces by default, which is the desired isolation. Verify this behavior in the vendor documentation.

#### Selecting the NAT Type

```mermaid
flowchart TD
    A["Overlapping or fixed machine addressing?"] -->|"No"| B["Route directly with no NAT"]
    A -->|"Yes"| C{"Can devices be re-addressed safely?"}
    C -->|"Yes"| D["Re-address and route directly"]
    C -->|"No"| E{"Who initiates connections?"}
    E -->|"Machine only, outbound"| F["PAT or masquerade"]
    E -->|"Plant initiates to machine"| G{"Fixed ports or several devices?"}
    E -->|"Both directions"| H["One to one NAT"]
    G -->|"Fixed ports or several devices"| H
    G -->|"One or two services with adjustable ports"| I["PAT with port forwarding"]
    F --> J["Add stateful firewall rules and logging"]
    H --> J
    I --> J
```

| Scenario | Recommended | Reason |
| --- | --- | --- |
| Machine reports to MES or MQTT broker, nothing connects in | PAT / masquerade | One outside address, outbound-initiated |
| SCADA polls several PLCs on port 102 or 44818 | 1:1 NAT | Fixed ports require one address per device |
| Remote HMI web access only | Port forward or selective 1:1 | Single service |
| Many identical machines need full service access | 1:1 prefix mapping | Standard template |
| OEM VPN to many customers with identical subnets | 1:1 NAT at the service gateway | Unique virtual prefixes |
| Inside range collides with the real plant range | Twice NAT | Both source and destination need translation |
| Controller has its own plant-facing port | No NAT | Direct addressing |

### Configuration Examples

#### Linux nftables (1:1 NAT with Firewall)

Topology: `eth0` is the plant side (`10.20.0.101/24`), `eth1` is the machine side (`192.168.1.254/24`), and the machine ID is 1.



```
# Enable forwarding (persist via /etc/sysctl.d/)
sysctl -w net.ipv4.ip_forward=1

# Plant default route (plant core is 10.20.0.1)
ip route add default via 10.20.0.1 dev eth0
```



```
# /etc/nftables.conf (verify syntax against your nftables version)
flush ruleset

table ip nat {
    chain prerouting {
        type nat hook prerouting priority dstnat; policy accept;
        iifname "eth0" dnat to ip daddr map { \
            10.20.1.10 : 192.168.1.10, \
            10.20.1.11 : 192.168.1.11 }
    }
    chain postrouting {
        type nat hook postrouting priority srcnat; policy accept;
        oifname "eth0" snat to ip saddr map { \
            192.168.1.10 : 10.20.1.10, \
            192.168.1.11 : 10.20.1.11 }
    }
}

table inet filter {
    chain forward {
        type filter hook forward priority filter; policy drop;
        ct state established,related accept
        # Plant to machine: only SCADA and MES to PLC services
        iifname "eth0" oifname "eth1" ip saddr { 10.20.100.50, 10.20.100.60 } \
            ip daddr 192.168.1.10 tcp dport { 102, 502, 4840 } accept
        # Machine to plant: PLC to MES OPC UA server only
        iifname "eth1" oifname "eth0" ip saddr 192.168.1.10 \
            ip daddr 10.20.100.60 tcp dport 4840 accept
    }
}
```

On Linux the `forward` chain evaluates inbound flows **after** destination NAT, so inbound rules use the **inside** destination address, and outbound flows **before** source NAT, so outbound rules use the **inside** source address. Evaluation order differs on other platforms.

**Alternative: iptables NETMAP (prefix mapping)**



```
iptables -t nat -A PREROUTING  -i eth0 -d 10.20.1.0/24 -j NETMAP --to 192.168.1.0/24
iptables -t nat -A POSTROUTING -o eth0 -s 192.168.1.0/24 -j NETMAP --to 10.20.1.0/24
```

**PAT (masquerade) and port forwarding**



```
# nftables: outbound PAT and one port forward
table ip nat {
    chain prerouting {
        type nat hook prerouting priority dstnat; policy accept;
        iifname "eth0" tcp dport 10502 dnat to 192.168.1.10:502
    }
    chain postrouting {
        type nat hook postrouting priority srcnat; policy accept;
        oifname "eth0" masquerade
    }
}
```

#### Cisco IOS-XE Style

**Example: 1:1 prefix mapping**



```
interface GigabitEthernet0/1
 description Machine LAN (inside)
 ip address 192.168.1.254 255.255.255.0
 ip nat inside
!
interface GigabitEthernet0/2
 description Plant connection (outside)
 ip address 10.20.0.101 255.255.255.0
 ip nat outside
!
ip route 0.0.0.0 0.0.0.0 10.20.0.1
!
! Full prefix mapping
ip nat inside source static network 192.168.1.0 10.20.1.0 /24
!
! Or selective host mappings
ip nat inside source static 192.168.1.10 10.20.1.10
ip nat inside source static 192.168.1.11 10.20.1.11
```

**Example: PAT with a port forward**



```
access-list 10 permit 192.168.1.0 0.0.0.255
ip nat inside source list 10 interface GigabitEthernet0/2 overload
ip nat inside source static tcp 192.168.1.10 502 interface GigabitEthernet0/2 10502
```

**Example: Tuning timeouts (values in seconds)**



```
ip nat translation tcp-timeout 86400
ip nat translation udp-timeout 300
```

**Output (illustrative; formatting varies by platform and version)**



```
Router# show ip nat translations
Pro Inside global        Inside local         Outside local        Outside global
--- 10.20.1.10           192.168.1.10         ---                  ---
--- 10.20.1.11           192.168.1.11         ---                  ---
tcp 10.20.1.10:49152     192.168.1.10:49152   10.20.100.60:4840    10.20.100.60:4840
tcp 10.20.1.10:502       192.168.1.10:502     10.20.100.50:51022   10.20.100.50:51022
```

The first two lines are the static mappings. The `tcp` lines are the dynamic entries for active flows, where the first shows a PLC-initiated OPC UA session and the second shows a SCADA-initiated Modbus session.

#### Generic Industrial Router Web Interface

| Field | Typical setting |
| --- | --- |
| Interface roles | Internal (machine) and external (plant) |
| NAT rule type | 1:1 NAT (or "NETMAP"), source NAT, destination NAT, masquerade |
| Internal network | `192.168.1.0/24` |
| External (mapped) network | `10.20.1.0/24` |
| Firewall policy | Default deny, with explicit rules per source, destination, and port |
| Logging | Enable for dropped traffic and rule changes |

#### Plant Core Routes and Filtering

The plant core must hold routes for each mapped prefix to the matching router outside address (see the static routes above). Add a route filter or ACL so that the inside prefix `192.168.1.0/24` is never advertised or accepted from machine routers.

### Security Considerations

NAT is often mistaken for a firewall. It hides inside addresses, but it does not by itself decide which traffic is permitted.

| Misconception | Reality |
| --- | --- |
| "NAT protects the machine" | A static 1:1 mapping makes every mapped device reachable from anywhere that can route to the mapped address. Only firewall rules restrict access. |
| "Private addresses cannot be reached" | Anyone who can reach the router's outside interface and knows or guesses the mapped addresses can attempt connections. |
| "PAT blocks unsolicited inbound traffic" | It does block unmapped inbound connections, but port forwards open specific paths, and the machine's own outbound connections remain open to abuse by compromised devices. |

**Recommended controls**

- Place a **stateful firewall** with default-deny at the NAT boundary. Allow only the required source addresses, destination addresses, and ports, in both directions.
- Treat each machine network as a **zone** and the NAT router as the **conduit** in the IEC 62443 model. A zone is a group of assets sharing the same security requirements, and a conduit is the controlled communication channel between zones.
- Do not map devices that the plant does not need to reach.
- Disable application-layer gateways (ALGs) that are not required. They inspect and rewrite payloads and add attack surface.
- Do not advertise or accept the inside prefix on plant routing. Filter prefixes at the plant core.
- Use unicast reverse-path filtering on the outside interface where appropriate.
- Secure the NAT router's management plane: no management access from the plant side unless intended, strong credentials, SSH/HTTPS only, SNMPv3, firmware updates, and syslog to a plant collector.
- Log NAT and firewall events. [Inference] Logs of translations allow the true inside device to be identified during an incident, but only if the timestamps are synchronized.
- **Order of operations differs by platform.** On Cisco IOS, an inbound ACL on the outside interface is typically evaluated **before** outside-to-inside translation, so it uses the outside (mapped) addresses. On Linux the filter chain sees the translated address for inbound flows. Check your platform's documentation before writing rules.

### Timers and Session Persistence

NAT entries expire when idle. A long-lived industrial session (OPC UA subscription, S7 connection, Modbus polling that pauses, a historian connection) may sit idle longer than the NAT timeout, so the entry is removed, and the next packet is dropped or reset.

| Platform | TCP established idle timeout | UDP idle timeout |
| --- | --- | --- |
| Cisco IOS (default) | 86400 s (24 h) | 300 s |
| Linux conntrack (default) | 432000 s (5 days) | 30 s, and 120 s for UDP streams |
| RFC guidance | At least 2 h 4 min (RFC 5382) | At least 2 min (RFC 4787) |

Defaults vary by platform and version, so check yours (for example `sysctl net.netfilter.nf_conntrack_tcp_timeout_established` on Linux).

**Mitigations**

- Use **application-level keepalives** (OPC UA session keepalive, polling intervals) shorter than the shortest NAT timeout in the path.
- Enable TCP keepalives with an interval shorter than the NAT timeout. The Linux default `tcp_keepalive_time` is 7200 s, which exceeds some device timeouts.
- Raise the NAT timeout for known long-lived ports where policy allows.
- For UDP cyclic traffic, the periodic data itself refreshes the entry, but verify behavior when the traffic stops and restarts.

**Redundancy and state.** When two NAT routers form a gateway pair using VRRP (Virtual Router Redundancy Protocol, an IETF protocol that shares a virtual IP address between routers), **static 1:1 mappings** continue to work after failover because both routers carry the same static rules. **PAT and other dynamic entries** are lost on failover unless connection state is synchronized (for example with conntrackd on Linux or a vendor's stateful failover feature), so established sessions reset.

### Special Cases

#### Inside Range Overlaps the Plant Range

If the machine's inside prefix collides with a real plant prefix (for example, inside `10.20.5.0/24` while the plant also uses `10.20.5.0/24`), the machine cannot reach those plant hosts because their addresses look local. **Twice NAT** translates the plant-side addresses too, so that the machine sees plant hosts under non-colliding "outside local" addresses. This doubles the number of mappings to document and complicates troubleshooting. Prefer a different inside range if possible.

#### Chained NAT

A machine NAT router behind a plant NAT firewall that in turn sits behind an enterprise NAT creates double or triple translation. Each layer hides the real addresses and adds timeouts and failure points. Where possible, keep the plant network routed and use NAT **only at the machine boundary**.

#### IPv6

IPv6 provides enough addresses that NAT is generally avoided. Where a prefix change is required, **NPTv6 (RFC 6296)** performs a stateless 1:1 prefix translation designed to preserve checksums and the transport-layer end-to-end model. Industrial devices with IPv6 support and machine-builder deployments using it remain less common than IPv4. [Inference] Most machine-level NAT requirements today still concern IPv4.

#### Alternatives to NAT

| Alternative | Description | Trade-off |
| --- | --- | --- |
| Re-addressing | Assign unique addresses per machine | Cleanest result, but needs validation, documentation, and software changes |
| VRF-lite | Virtual Routing and Forwarding: separate routing tables on one router, allowing overlapping prefixes in different VRFs | The plant still needs a way to reach each VRF, and cross-VRF access usually needs NAT or a firewall |
| Layer 2 tunneling or overlay | Extend a VLAN across the plant | Spreads broadcast domains and fault domains, and is hard to secure |
| Dual-homed controller | One interface on the machine network, one on the plant network | Only exposes the controller itself |
| Jump host or protocol gateway | Application-level proxy (OPC UA server/gateway, MQTT bridge) | Strong isolation, but needs application support |
| Dedicated service VLAN | Separate maintenance network per machine | Extra cabling and device ports |

### Verification and Troubleshooting

**Essential commands**



```
# Linux
nft list ruleset
conntrack -L
conntrack -L -p tcp --dport 502
ip route get 10.20.100.50
tcpdump -ni eth0 host 10.20.1.10
tcpdump -ni eth1 host 192.168.1.10
```



```
! Cisco IOS-XE style
show ip nat translations
show ip nat statistics
show ip route 10.20.1.0
clear ip nat translation *       ! use cautiously in production
```

Capture on **both sides** of the NAT device at the same time. Comparing the headers before and after translation shows what actually changed.

**Common Problems**

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Plant cannot reach a mapped address | No route in the plant core to the mapped prefix, firewall rule missing, NAT rule absent, wrong interface role | `show ip route`, translation table, firewall counters |
| Request arrives, no reply | PLC has no default gateway or the wrong one, so replies bypass the NAT router | Inside gateway setting; capture on the inside interface |
| Works one way only | Asymmetric routing around the NAT router, or the return route is missing | Plant routing; traceroute from both ends |
| Connection works, then dies after idle time | NAT or firewall idle timeout shorter than the session idle period | Timeouts; keepalive settings |
| OPC UA connects but then fails | Endpoint URL or certificate contains the inside address or the wrong hostname | `GetEndpoints` response, server endpoint configuration, certificate subject alternative names |
| PLC shows the router address instead of the client address | Inside source NAT in use | NAT design; whether PLC access lists depend on client IP |
| Engineering tool cannot find the device | Discovery uses broadcast or Layer 2 | Connect by explicit IP |
| Cyclic I/O across the boundary fails | Layer 2 protocol, multicast, or low TTL | Protocol type; use unicast; keep I/O inside the machine |
| Intermittent failures under load | Translation table full, CPU exhaustion, port exhaustion | `show ip nat statistics`, `conntrack -C` and `nf_conntrack_max` |
| VPN fails behind PAT | NAT traversal not enabled, or AH in use | UDP 4500 reachability; IPsec mode |
| Inside range unreachable from the plant (expected) but the machine cannot reach some plant hosts | Overlap between the inside range and the real plant range | Compare prefixes; consider twice NAT |
| Duplicate address warnings in the plant | Inside addresses leaked into plant routing or an unmapped device bridged the networks | Route filters; unplanned second connection between networks |

**Systematic Troubleshooting Order**

1. Verify Layer 1 and Layer 2 on both interfaces (link, VLAN, ARP).
2. Verify the plant client has a route to the **mapped** address and that the core delivers it to the NAT router.
3. Verify the NAT rule exists and shows hits (counters, translation table).
4. Verify the firewall permits the flow in the platform's evaluation order.
5. Verify the inside device's address, mask, and default gateway.
6. Capture on both sides and compare the addresses, ports, and flags before and after translation.
7. Check the application protocol for embedded addresses, hostnames, and certificates.
8. Check timers, table usage, and failover state.

### Documentation and Commissioning

Because NAT hides the true addressing from troubleshooting tools, **every mapping must be documented** and kept with the machine documentation.

**Example: NAT mapping record**

| Machine ID | Device | Inside address | Outside (mapped) address | Allowed sources | Allowed ports | Owner |
| --- | --- | --- | --- | --- | --- | --- |
| 007 | PLC | 192.168.1.10 | 10.20.7.10 | 10.20.100.50, 10.20.100.60 | TCP 102, 4840 | Plant automation |
| 007 | HMI web | 192.168.1.11 | 10.20.7.11 | Engineering VLAN | TCP 443 | Maintenance |

**Commissioning checklist**

1. Record the machine ID, outside address, mapped prefix, and inside prefix.
2. Add the plant core route to the mapped prefix and confirm that the inside prefix is not advertised.
3. Verify inbound connectivity per protocol, and not just with ping.
4. Verify outbound connections from the machine (OPC UA to MES, NTP, syslog, MQTT).
5. Confirm firewall default-deny and test a blocked flow.
6. Test idle-timeout behavior for long-lived sessions.
7. Test NAT router reboot and redundancy failover, and observe session recovery.
8. Archive the configuration and mapping table with the machine's handover documentation.

### Design Best Practices

- Keep **one standard inside addressing template** across the machine family, and vary only the NAT boundary per site.
- Choose a mapping convention that carries the machine ID in the address (for example `10.20.<machine-ID>.<host>`), and keep the host octet identical to the inside address.
- Prefer a **routed mapped prefix** with a static route in the plant core over proxy-ARP style mapping.
- Use **1:1 NAT** where fixed-port protocols, multiple devices, or inbound access are required, and **PAT** for outbound-only client traffic.
- Map the minimum set of devices (selective 1:1 NAT) and pair every mapping with firewall rules.
- Never advertise inside prefixes into plant routing, and apply prefix filters at the core.
- Keep Layer 2 industrial protocols inside the machine network.
- Check every application protocol for embedded addresses, hostnames, and certificate identity before committing to NAT.
- Set application keepalives below NAT idle timeouts.
- Avoid chained NAT, and avoid twice NAT unless the overlap makes it unavoidable.
- Use static mappings for redundancy where possible, and synchronize state or accept session resets for dynamic entries.
- Document every mapping, and capture on both sides of the boundary when troubleshooting.
- Treat NAT as a stopgap that enables identical machines, and re-address when a project allows it.

### Practice Exercises

1. Machine 7 uses inside prefix `192.168.1.0/24` with the mapped prefix `10.20.7.0/24`. What outside address represents the PLC at `192.168.1.10`?
2. In exercise 1, a SCADA at `10.20.100.50` connects to the PLC. What source address does the PLC see with (a) DNAT only and (b) DNAT plus inside source NAT?
3. Map `172.16.8.33` from `172.16.8.0/24` to `10.50.3.0/24` using the offset rule.
4. A machine exposes 45 devices through selective 1:1 NAT with offset-preserving mapping. What is the smallest prefix length that provides 45 usable hosts?
5. A machine opens 400 simultaneous TCP sessions to a single plant server on one destination port. Is the default Linux ephemeral range sufficient for PAT?
6. A plant needs to poll three S7 PLCs in one machine over TCP 102, and the client software cannot change the port. Which NAT type applies?
7. An OPC UA client connects through 1:1 NAT, receives `opc.tcp://192.168.1.10:4840` in the endpoint list, and then fails. Why, and what are two fixes?
8. A SCADA connection to a PLC drops after about one hour of inactivity, but it recovers when reopened. What is the likely cause and remedy?
9. A PROFINET controller outside the machine cannot find the machine's IO devices through the NAT router. Explain.

**Answers**

1. $10.20.7.0 + 10 = 10.20.7.10$.
2. (a) The real client address `10.20.100.50`, with the PLC needing a gateway back through the router. (b) The router's inside address `192.168.1.254`.
3. The offset is 33, so the result is `10.50.3.33`.
4. $\lceil \log_2(45+2) \rceil = \lceil 5.55 \rceil = 6$ host bits, so `/26` (62 usable hosts).
5. Yes. The range provides 28,232 ports, which far exceeds 400 sessions.
6. One-to-one NAT, with one mapped address per PLC, since all clients use TCP 102 and port forwarding cannot distinguish the devices.
7. The server advertises its inside address in the endpoint description, which the plant client cannot reach, and the endpoint URL and certificate identity no longer match the address the client uses. Fixes: configure the server to advertise a hostname or the mapped address (using DNS names where each side resolves them correctly), and make sure the server certificate's subject alternative names cover the name used. Alternatively, place an OPC UA gateway or aggregation server in the plant zone.
8. A NAT or firewall idle timeout shorter than the idle period removed the connection state. Reduce the idle gap with keepalives, or increase the timeout for that service.
9. PROFINET device discovery and real-time traffic use Layer 2 frames (EtherType 0x8892), which a router, and therefore NAT, does not forward. The controller and its IO devices must be in the same Layer 2 network inside the machine.

**Key Points**

- NAT lets identical machines with fixed addressing coexist on one plant network by translating at the machine boundary.
- 1:1 NAT preserves per-device reachability and ports and suits fixed-port protocols and bidirectional access. PAT suits outbound client traffic. Port forwarding suits a few adjustable services.
- Offset-preserving prefix mapping, $A_{\text{out}} = P_{\text{out}} + (A_{\text{in}} - P_{\text{in}})$, keeps addresses predictable and documentation simple.
- The plant core must route each mapped prefix to the NAT router, and inside prefixes must never leak into plant routing.
- Protocols with Layer 2 delivery, multicast or broadcast discovery, or addresses embedded in the payload (OPC UA endpoints, BACnet, FTP, some CIP items) need special handling or do not work through NAT.
- NAT is not a security control. Pair it with a default-deny stateful firewall and the IEC 62443 zone and conduit model.
- Idle timeouts, state loss on failover, and table limits are the most common operational problems.

**Conclusion**

NAT gives machine builders a practical way to ship one standard machine design to many sites without changing validated addressing. One-to-one NAT with offset-preserving prefix mapping is the workhorse for bidirectional access and fixed-port industrial protocols, while PAT and port forwarding cover outbound and single-service cases. A robust design routes the mapped prefixes in the plant core, maps only what is needed, validates every application protocol for embedded addressing, enforces access with a stateful firewall, manages session timers and failover state, and documents each mapping, while keeping re-addressing as the long-term goal where feasible.

**Related Topics**

- Static routing and OSPF for routing mapped prefixes in the plant core
- Gateway redundancy with VRRP and HSRP, and stateful NAT failover
- IT/OT DMZ architecture and firewall policy design
- IEC 62443 zones, conduits, and machine-level security
- Remote access and VPN design for OEM service (IPsec, NAT traversal)
- OPC UA endpoint configuration, certificates, and DNS naming
- Stateful firewall connection tracking and timeout tuning
- VRF-lite and overlapping address space designs
- Layer 2 industrial protocol boundaries (PROFINET, EtherCAT, GOOSE)
- IPv6 addressing for industrial networks and NPTv6
- IP address management and documentation for multi-machine plants