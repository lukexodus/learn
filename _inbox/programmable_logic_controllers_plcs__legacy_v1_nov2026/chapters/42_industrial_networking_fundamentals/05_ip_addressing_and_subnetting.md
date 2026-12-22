## IP Addressing and Subnetting


### Introduction and Industrial Context

Modern PLC systems rely on Ethernet and the Internet Protocol (IP) to connect controllers, remote I/O, drives, HMIs, SCADA servers, historians, and engineering workstations. Protocols such as EtherNet/IP, Modbus TCP, PROFINET (for its IP-based services), OPC UA, and S7 communication all depend on correct IP configuration.

An incorrectly assigned IP address or subnet mask is one of the most common causes of commissioning delays. Typical symptoms include a PLC that cannot be reached, a drive that drops out of an I/O scan, and a duplicate address that knocks two devices offline.

This topic covers IPv4 addressing, binary math, subnet masks, CIDR notation, subnetting, VLSM, routing decisions, ARP, vendor-specific assignment methods, plant addressing design, NAT, and troubleshooting.

> Vendor behavior, factory defaults, and tool menus differ by model and firmware. Always confirm against the manufacturer's documentation for the exact hardware in use.

**Key Points**

- An IP address identifies a network interface, not a device. A PLC with two Ethernet ports on separate networks has two IP addresses.
- The subnet mask (or prefix length) determines which part of the address identifies the network and which part identifies the host.
- Two devices communicate directly only if they are in the same subnet. Otherwise, traffic must go through a default gateway (a router or Layer 3 switch).
- Plant addressing should be planned, documented, and consistent before commissioning begins.

---

### IPv4 Address Structure

An IPv4 address is a 32-bit number, written as four 8-bit groups (octets) in dotted-decimal notation. Each octet ranges from 0 to 255.

Every IPv4 address has two logical parts:

- **Network portion:** identifies the subnet.
- **Host portion:** identifies the interface within that subnet.

The subnet mask marks the boundary. Mask bits set to 1 cover the network portion, and bits set to 0 cover the host portion.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="780" height="250" font-family="monospace">
<rect x="0" y="0" width="780" height="250" fill="#ffffff" />
<text x="390" y="22" font-size="16" text-anchor="middle" fill="#111111" font-weight="bold">IPv4 Address Structure: 192.168.10.77/26 (svg_diagram)</text>
<text x="105" y="52" font-size="13" text-anchor="middle" fill="#111111">Octet 1 = 192</text>
<text x="295" y="52" font-size="13" text-anchor="middle" fill="#111111">Octet 2 = 168</text>
<text x="485" y="52" font-size="13" text-anchor="middle" fill="#111111">Octet 3 = 10</text>
<text x="675" y="52" font-size="13" text-anchor="middle" fill="#111111">Octet 4 = 77</text>
<rect x="20" y="60" width="170" height="50" fill="#cfe3ff" stroke="#111111" />
<rect x="210" y="60" width="170" height="50" fill="#cfe3ff" stroke="#111111" />
<rect x="400" y="60" width="170" height="50" fill="#cfe3ff" stroke="#111111" />
<rect x="590" y="60" width="42.5" height="50" fill="#cfe3ff" stroke="#111111" />
<rect x="632.5" y="60" width="127.5" height="50" fill="#ffd9b3" stroke="#111111" />
<text x="105" y="92" font-size="20" text-anchor="middle" fill="#111111">11000000</text>
<text x="295" y="92" font-size="20" text-anchor="middle" fill="#111111">10101000</text>
<text x="485" y="92" font-size="20" text-anchor="middle" fill="#111111">00001010</text>
<text x="611.25" y="92" font-size="20" text-anchor="middle" fill="#111111">01</text>
<text x="696.25" y="92" font-size="20" text-anchor="middle" fill="#111111">001101</text>
<rect x="20" y="130" width="612.5" height="30" fill="#9cc2ff" stroke="#111111" />
<rect x="632.5" y="130" width="127.5" height="30" fill="#ffbf80" stroke="#111111" />
<text x="326" y="150" font-size="14" text-anchor="middle" fill="#111111">Network portion (26 bits)</text>
<text x="696" y="150" font-size="14" text-anchor="middle" fill="#111111">Host (6 bits)</text>
<text x="20" y="195" font-size="14" fill="#111111">Mask: 11111111.11111111.11111111.11000000 = 255.255.255.192</text>
<text x="20" y="220" font-size="14" fill="#111111">Network address: 192.168.10.64 Broadcast: 192.168.10.127</text>
</svg>

---

### Binary and Dotted-Decimal Conversion

Each octet is the sum of its bit positions. From left to right, the place values are:

| Bit position | 7 | 6 | 5 | 4 | 3 | 2 | 1 | 0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Value | 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |

**Example**

Convert `192.168.10.20` to binary:

| Octet | Decimal | Binary | Working |
| --- | --- | --- | --- |
| 1 | 192 | 11000000 | 128 + 64 |
| 2 | 168 | 10101000 | 128 + 32 + 8 |
| 3 | 10 | 00001010 | 8 + 2 |
| 4 | 20 | 00010100 | 16 + 4 |

**Output**

`11000000.10101000.00001010.00010100`

The valid decimal values for a contiguous subnet mask octet are 0, 128, 192, 224, 240, 248, 252, 254, and 255. A mask must be a run of 1s followed by a run of 0s.

---

### Address Classes (Historical) and CIDR

Early IPv4 divided the address space into fixed classes. Classful addressing is obsolete for routing, but its terminology still appears in older PLC documentation and tool dialogs.

| Class | First octet range | Default mask | Default prefix | Typical use |
| --- | --- | --- | --- | --- |
| A | 1–126 | 255.0.0.0 | /8 | Very large networks |
| B | 128–191 | 255.255.0.0 | /16 | Medium networks |
| C | 192–223 | 255.255.255.0 | /24 | Small networks |
| D | 224–239 | n/a | n/a | Multicast |
| E | 240–255 | n/a | n/a | Reserved |

**Classless Inter-Domain Routing (CIDR)** replaced classes. CIDR expresses the network boundary as a prefix length, written `address/prefix`. For example, `192.168.10.0/26` means the first 26 bits are the network portion. Any prefix length from /0 to /32 is allowed, so a subnet can be sized to fit a production cell instead of being forced into /8, /16, or /24.

---

### Subnet Masks and Prefix Length

A subnet mask is a 32-bit value with a contiguous run of 1s followed by 0s. The prefix length is the count of 1 bits.

**Subnet Reference Table**

| Prefix | Subnet mask | Block size (last changing octet) | Total addresses | Usable hosts |
| --- | --- | --- | --- | --- |
| /8 | 255.0.0.0 | n/a | 16,777,216 | 16,777,214 |
| /16 | 255.255.0.0 | n/a | 65,536 | 65,534 |
| /22 | 255.255.252.0 | 4 (3rd octet) | 1,024 | 1,022 |
| /23 | 255.255.254.0 | 2 (3rd octet) | 512 | 510 |
| /24 | 255.255.255.0 | 256 | 256 | 254 |
| /25 | 255.255.255.128 | 128 | 128 | 126 |
| /26 | 255.255.255.192 | 64 | 64 | 62 |
| /27 | 255.255.255.224 | 32 | 32 | 30 |
| /28 | 255.255.255.240 | 16 | 16 | 14 |
| /29 | 255.255.255.248 | 8 | 8 | 6 |
| /30 | 255.255.255.252 | 4 | 4 | 2 |
| /31 | 255.255.255.254 | 2 | 2 | 2 (point-to-point, RFC 3021) |
| /32 | 255.255.255.255 | 1 | 1 | 1 (single host route) |

---

### Network Address, Broadcast Address, and Usable Range

Within any subnet:

- **Network address:** all host bits are 0. It identifies the subnet itself and cannot be assigned to a device.
- **Broadcast address:** all host bits are 1. Frames sent to it reach every host in the subnet, and it cannot be assigned to a device.
- **Usable host range:** everything between the two.

Finding the network address uses a bitwise AND of the IP address and the mask.

**Example**

PLC address `192.168.10.77`, mask `255.255.255.192` (/26). Only the fourth octet needs working out:

|  | Fourth octet (binary) | Decimal |
| --- | --- | --- |
| IP address | 01001101 | 77 |
| Mask | 11000000 | 192 |
| AND result | 01000000 | 64 |

**Output**

- Network address: `192.168.10.64`
- Broadcast address: `192.168.10.127` (host bits all 1: 64 + 63)
- Usable range: `192.168.10.65` – `192.168.10.126`
- Usable hosts: 62

---

### Special-Purpose Addresses

| Range | Purpose | Industrial relevance |
| --- | --- | --- |
| 10.0.0.0/8 | Private (RFC 1918) | Common for large plant networks |
| 172.16.0.0/12 (172.16.0.0–172.31.255.255) | Private (RFC 1918) | Mid-size and OEM networks |
| 192.168.0.0/16 | Private (RFC 1918) | Machine-level and small networks |
| 127.0.0.0/8 | Loopback | Testing the local TCP/IP stack (`127.0.0.1`) |
| 169.254.0.0/16 | Link-local (APIPA) | Appears when a PC fails to get a DHCP lease |
| 224.0.0.0/4 | Multicast | Used by implicit I/O in some protocols |
| 0.0.0.0 | "This host" / unconfigured | Often means a device has no IP assigned |
| 255.255.255.255 | Limited broadcast | Used by BOOTP/DHCP discovery |

Private ranges are not routable on the public internet. Control networks normally use them and reach outside networks only through firewalls or NAT.

---

### Subnetting Mathematics

For a prefix length $p$, the number of host bits is $h = 32 - p$.

$$N_{hosts} = 2^{h} - 2$$

The subtraction of 2 removes the network and broadcast addresses.

When $b$ bits are borrowed from the host portion to create subnets:

$$N_{subnets} = 2^{b}$$

The block size in the octet where the mask changes is:

$$\text{block size} = 256 - m$$

Here $m$ is the mask value in that octet. For a /26 mask, $m = 192$, so the block size is 64 and subnets start at 0, 64, 128, and 192.

**Subnetting Procedure**

1. Determine the number of hosts required per subnet and add growth headroom. Include the gateway, switches, and laptop connection points.
2. Choose the smallest $h$ where $2^{h} - 2 \geq$ the required hosts.
3. Compute the prefix: $p = 32 - h$.
4. Compute the block size and list the subnet boundaries.
5. Document the network address, usable range, broadcast, and gateway for each.

---

### Worked Examples

#### Example 1: Splitting One Network into Four Production Cells

**Requirement:** Divide `192.168.10.0/24` into four equal subnets, one per cell, each needing no more than 50 devices.

- Need 50 hosts, so $h = 6$ (since $2^{6} - 2 = 62$) and the prefix is /26.
- Borrowed bits: $b = 26 - 24 = 2$, giving $2^{2} = 4$ subnets.

**Output**

| Cell | Network | Usable range | Broadcast |
| --- | --- | --- | --- |
| 1 | 192.168.10.0/26 | .1 – .62 | .63 |
| 2 | 192.168.10.64/26 | .65 – .126 | .127 |
| 3 | 192.168.10.128/26 | .129 – .190 | .191 |
| 4 | 192.168.10.192/26 | .193 – .254 | .255 |

#### Example 2: Identifying the Subnet of a Host with a Non-Octet Boundary

**Requirement:** Find the network, broadcast, and range for `172.16.45.130/20`.

- Mask: /20 = `255.255.240.0`.
- The third octet is where the mask changes: $45 = 00101101_2$ and $240 = 11110000_2$.
- AND result: $00100000_2 = 32$.

**Output**

- Network address: `172.16.32.0`
- Broadcast address: `172.16.47.255` (third octet host bits all 1: $00101111_2 = 47$)
- Usable range: `172.16.32.1` – `172.16.47.254`
- Usable hosts: $2^{12} - 2 = 4094$

#### Example 3: Same Subnet or Not?

| Device | IP | Mask |
| --- | --- | --- |
| PLC | 192.168.1.10 | 255.255.255.0 |
| Drive | 192.168.1.200 | 255.255.255.0 |
| HMI | 192.168.2.5 | 255.255.255.0 |

- PLC and Drive share the network `192.168.1.0/24`, so they communicate directly.
- The HMI is in `192.168.2.0/24`, so a router (the default gateway) is needed between it and the PLC.

**Mask mismatch pitfall:** If the drive were configured with `255.255.0.0` instead, the drive would consider the PLC local, while the PLC would apply its own mask when evaluating the drive. Such asymmetric configurations cause intermittent or one-way communication, and each device must be checked individually.

---

### Variable-Length Subnet Masking (VLSM)

VLSM allows different subnets within one address block to use different prefix lengths, so address space is not wasted. The usual approach is to allocate the largest requirement first, then work down.

**Example**

Allocate from `10.10.0.0/24` for the following requirements:

| Segment | Hosts needed | Prefix chosen | Reason |
| --- | --- | --- | --- |
| SCADA and server zone | 100 | /25 (126 hosts) | $2^{7} - 2 = 126$ |
| Line A | 50 | /26 (62 hosts) | $2^{6} - 2 = 62$ |
| Line B | 25 | /27 (30 hosts) | $2^{5} - 2 = 30$ |
| Router link 1 | 2 | /30 | $2^{2} - 2 = 2$ |
| Router link 2 | 2 | /30 | $2^{2} - 2 = 2$ |

**Output**

| Segment | Network | Usable range | Broadcast |
| --- | --- | --- | --- |
| SCADA and server zone | 10.10.0.0/25 | .1 – .126 | .127 |
| Line A | 10.10.0.128/26 | .129 – .190 | .191 |
| Line B | 10.10.0.192/27 | .193 – .222 | .223 |
| Router link 1 | 10.10.0.224/30 | .225 – .226 | .227 |
| Router link 2 | 10.10.0.228/30 | .229 – .230 | .231 |

The block `10.10.0.232` – `10.10.0.255` (24 addresses) remains free for future use. Allocated space: $128 + 64 + 32 + 4 + 4 = 232$ addresses.

---

### How Devices Decide Where to Send Traffic

Before transmitting, every IP host compares the destination address against its own network using its own subnet mask.

```mermaid
flowchart TD
    A["Source device builds packet for destination IP"] --> B["Compute: source IP AND source mask"]
    B --> C["Compute: destination IP AND source mask"]
    C --> D{"Results equal?"}
    D -- "Yes: same subnet" --> E["ARP for destination MAC"]
    D -- "No: different subnet" --> F{"Default gateway configured?"}
    F -- "Yes" --> G["ARP for gateway MAC and send frame to gateway"]
    F -- "No" --> H["Packet cannot be sent - destination unreachable"]
    E --> I["Send frame directly to destination"]
```

Consequently, a PLC that needs to reach a SCADA server in another subnet must have a correct default gateway. A PLC that only talks to local I/O does not strictly need one, though setting it correctly is good practice.

---

### Address Resolution Protocol (ARP)

IP addresses are Layer 3, while Ethernet delivers frames using Layer 2 MAC addresses. ARP maps an IP address to a MAC address:

1. The sender broadcasts an ARP request: "Who has 192.168.10.20?"
2. The device owning that address replies with its MAC address.
3. The sender caches the mapping in its ARP table and uses it for later frames.

Two ARP behaviors matter in industrial settings:

- **Duplicate address symptoms:** Two devices with the same IP answer ARP requests inconsistently, so communication works intermittently. The ARP table on a PC (`arp -a`) may show a MAC address that changes.
- **Address conflict detection (ACD):** Some devices implement RFC 5227 probing at startup and flag a conflict when another device already uses the address. Support varies by vendor and firmware.

---

### IP Addressing on PLC Platforms

Each vendor provides several ways to set a device's IP address. The table gives common methods; menu names and defaults vary by software version.

| Platform | Common assignment methods |
| --- | --- |
| Rockwell Automation (Logix, PowerFlex, Point I/O adapters) | RSLinx or FactoryTalk Linx network browsing, BOOTP/DHCP server utility, module rotary switches or display (module dependent), Studio 5000 module properties |
| Siemens (S7-1200, S7-1500, ET 200) | TIA Portal device configuration, "Accessible devices" and online assignment of the IP address, PROFINET DCP assignment from the controller |
| Schneider Electric (Modicon) | Control Expert or EcoStruxure Control Expert configuration, DHCP/BOOTP, FDR service (model dependent) |
| Omron (NJ/NX, CJ) | Sysmac Studio built-in Ethernet settings, CX-Programmer/CX-One tools |
| Mitsubishi (MELSEC iQ-R/iQ-F) | GX Works3 parameter settings, engineering tools |
| Modbus TCP devices | Device web page, front-panel display, vendor configuration utility |

**PROFINET specifics:** A PROFINET device is identified primarily by its *NameOfStation* (device name). The IO controller assigns the IP address, mask, and gateway to each IO device at startup using the Discovery and Configuration Protocol (DCP), based on the project configuration. If the device name does not match the project, the device is not found and the connection fails.

**Common application protocol ports** (useful when configuring firewalls and diagnosing traffic):

| Protocol | Transport and port |
| --- | --- |
| Modbus TCP | TCP 502 |
| EtherNet/IP explicit messaging | TCP 44818 |
| EtherNet/IP implicit I/O | UDP 2222 |
| S7 communication (ISO-on-TCP) | TCP 102 |
| OPC UA | TCP 4840 (default discovery port) |
| PROFINET RT I/O | Layer 2, EtherType 0x8892 (not IP-based) |

---

### Static, BOOTP, and DHCP Assignment

| Method | How it works | Industrial considerations |
| --- | --- | --- |
| Static (manual) | Address is typed into the device | Most predictable. Requires accurate documentation. The address survives a power cycle |
| BOOTP | Device broadcasts a request containing its MAC address. A server replies with an address | Many devices ship from the factory with BOOTP enabled. Often used for first-time commissioning, then converted to static |
| DHCP | Server leases an address, with mask, gateway, and options | Acceptable for HMIs and laptops. For controllers, use DHCP reservations (MAC-to-IP binding) so the address never changes |
| DHCP Option 82 | Switch inserts port information into the request. The server assigns the address based on the switch port | Enables replace-a-device-without-configuration workflows. Requires compatible switches and servers |

**Best practice:** Controllers, remote I/O, and drives should not receive unpredictable addresses. Use static assignment or DHCP reservations, and keep the plan in a central record.

---

### Designing a Plant Addressing Plan

A good plan is hierarchical and predictable, so that an address tells a technician where a device lives.

**Example scheme:** `10.<site>.<VLAN or zone>.<device>`

| VLAN | Subnet | Purpose |
| --- | --- | --- |
| 10 | 10.20.10.0/24 | Network infrastructure management |
| 30 | 10.20.30.0/24 | Site operations (SCADA, historian) |
| 31 | 10.20.31.0/24 | Cell 1 control network |
| 32 | 10.20.32.0/24 | Cell 2 control network |

**Example last-octet convention within a cell** (an example convention, not a standard):

| Last octet | Use |
| --- | --- |
| .1 | Default gateway |
| .2 – .9 | Switches and network infrastructure |
| .10 – .99 | PLCs and controllers |
| .100 – .199 | Drives, remote I/O, and field devices |
| .200 – .239 | HMIs and operator panels |
| .240 – .254 | Reserved for commissioning laptops and temporary use |

```mermaid
flowchart TB
    subgraph OPS["Site operations - 10.20.30.0/24"]
        HIST["Historian 10.20.30.10"]
        SCADA["SCADA server 10.20.30.11"]
    end
    FW["Industrial firewall or Layer 3 switch"]
    subgraph CELL1["Cell 1 - 10.20.31.0/24 - gateway .1"]
        PLC1["PLC 10.20.31.10"]
        VFD1["Drive 10.20.31.100"]
        RIO1["Remote I/O 10.20.31.101"]
    end
    subgraph CELL2["Cell 2 - 10.20.32.0/24 - gateway .1"]
        PLC2["PLC 10.20.32.10"]
        VFD2["Drive 10.20.32.100"]
    end
    HIST --- FW
    SCADA --- FW
    FW --- PLC1
    FW --- PLC2
    PLC1 --- VFD1
    PLC1 --- RIO1
    PLC2 --- VFD2
```

**Design guidelines**

- Keep time-critical control traffic (I/O connections) within a single subnet where possible. Routing adds latency, and some real-time protocols are Layer 2 only.
- Size each subnet with growth headroom, commonly 25–50% spare addresses.
- Align subnets with VLANs and security zones, one subnet per VLAN.
- Reserve address blocks for future cells and keep ranges contiguous so they can be summarized in firewall rules.
- Record every assignment (IP, MAC, name, location, owner) in a controlled document or IPAM tool.

---

### Network Address Translation (NAT) for Machine Builders

Machine builders often deliver many identical machines, each configured with the same internal addresses (for example `192.168.1.10` for the PLC). Connecting several identical machines to one plant network would create address conflicts.

**1:1 NAT** solves this by presenting each machine's internal addresses to the plant network as unique external addresses, without reconfiguring the machine's internal devices.

| Machine | Internal PLC address | Plant-side (translated) address |
| --- | --- | --- |
| Machine 1 | 192.168.1.10 | 10.20.31.110 |
| Machine 2 | 192.168.1.10 | 10.20.31.120 |
| Machine 3 | 192.168.1.10 | 10.20.31.130 |

The translation is performed by a NAT-capable router or firewall at the machine boundary. Some protocols that embed IP addresses in their payload, or that use multicast, can be sensitive to NAT, so test the specific application protocols in use. [Inference: behavior depends on the protocol stack and the NAT device capabilities.]

---

### Multicast and IGMP

Some industrial protocols, notably EtherNet/IP implicit (produced/consumed) I/O, can use multicast addresses (typically from administratively scoped ranges such as `239.192.0.0/16`) so that one producer can send data to many consumers.

Without control, switches forward multicast traffic out every port, which can flood the network. **IGMP snooping** lets a switch learn which ports have receivers and forward multicast only there. An **IGMP querier** is required on the network for snooping to keep membership information current. Configuration requirements vary by switch and protocol, so confirm them in the vendor documentation.

---

### Code Examples

#### Python: Calculating Subnet Properties

```python
import ipaddress

net = ipaddress.ip_network("172.16.45.130/20", strict=False)
print(net.network_address)
print(net.netmask)
print(net.broadcast_address)
print(net.num_addresses - 2)
```

**Output**



```
172.16.32.0
255.255.240.0
172.16.47.255
4094
```

#### Python: Splitting a Network

```python
import ipaddress

for sn in ipaddress.ip_network("192.168.10.0/24").subnets(new_prefix=26):
    hosts = list(sn.hosts())
    print(sn, hosts[0], hosts[-1], sn.broadcast_address)
```

**Output**



```
192.168.10.0/26 192.168.10.1 192.168.10.62 192.168.10.63
192.168.10.64/26 192.168.10.65 192.168.10.126 192.168.10.127
192.168.10.128/26 192.168.10.129 192.168.10.190 192.168.10.191
192.168.10.192/26 192.168.10.193 192.168.10.254 192.168.10.255
```

#### Python: Validating a Device List

```python
import ipaddress
from collections import Counter

devices = {
    "PLC-01": "192.168.10.10/26",
    "VFD-01": "192.168.10.20/26",
    "HMI-01": "192.168.10.30/26",
    "RIO-01": "192.168.10.70/26",
    "VFD-02": "192.168.10.20/26",
}

expected = ipaddress.ip_network("192.168.10.0/26")
counts = Counter(ipaddress.ip_interface(v).ip for v in devices.values())

for name, cidr in devices.items():
    iface = ipaddress.ip_interface(cidr)
    in_subnet = iface.ip in expected
    dup = counts[iface.ip] > 1
    print(f"{name:8} {str(iface.ip):15} in_cell_subnet={in_subnet} duplicate={dup}")
```

**Output**



```
PLC-01   192.168.10.10   in_cell_subnet=True duplicate=False
VFD-01   192.168.10.20   in_cell_subnet=True duplicate=True
HMI-01   192.168.10.30   in_cell_subnet=True duplicate=False
RIO-01   192.168.10.70   in_cell_subnet=False duplicate=False
VFD-02   192.168.10.20   in_cell_subnet=True duplicate=True
```

`RIO-01` falls in `192.168.10.64/26`, a different subnet from the rest of the cell. `VFD-01` and `VFD-02` share the same address.

#### Siemens SCL: Setting a Remote IPv4 Address for an Open User Communication Connection

The `TCON_IP_v4` structure holds the connection parameters. The interface hardware identifier is project specific.

```pascal
"connParams".InterfaceId := 64;            // hardware ID of the PROFINET interface (project specific)
"connParams".ID := W#16#1;                 // connection ID
"connParams".ConnectionType := 11;         // 11 = TCP
"connParams".ActiveEstablished := TRUE;    // this CPU initiates the connection
"connParams".RemoteAddress.ADDR[1] := 192;
"connParams".RemoteAddress.ADDR[2] := 168;
"connParams".RemoteAddress.ADDR[3] := 10;
"connParams".RemoteAddress.ADDR[4] := 20;
"connParams".RemotePort := 2000;
"connParams".LocalPort := 0;
```

#### Rockwell Logix: MSG Instruction Path Through an Ethernet Module



```
1, 1, 2, 192.168.10.20, 1, 0
```

This path means: backplane port 1, slot 1 (the local Ethernet module), Ethernet port 2, remote module at IP `192.168.10.20`, backplane port 1, slot 0 (the remote CPU). Slot numbers depend on the actual chassis layout.

---

### IPv6 in Industrial Networks

IPv6 uses 128-bit addresses written in hexadecimal groups, for example `fd00:20::10`. Its subnetting follows the same prefix concept, with /64 being the standard subnet size.

In control environments, IPv4 still dominates. IPv6 support in controllers, I/O modules, and drives varies by vendor, protocol, and firmware, so verify support for each device before planning a deployment. [Inference: most existing plants today run IPv4-only control networks, with IPv6 appearing mainly at the IT/OT boundary and in newer product generations.]

---

### Troubleshooting

**Common Commands (Windows engineering workstation)**



```
ipconfig /all
ping 192.168.10.10
arp -a
tracert 10.20.30.11
```

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Ping to a PLC times out | Wrong subnet, wrong mask, or the device has no IP | Compare the PC address and mask with the PLC. Check cabling and link lights |
| Intermittent connection loss, ARP entry changes | Duplicate IP address | Disconnect suspects one at a time. Compare MAC addresses in `arp -a` |
| Can reach local devices but not other subnets | Missing or wrong default gateway | Verify the gateway is in the same subnet and that the router has a route back |
| One-way communication | Mask mismatch between devices, or missing return route | Check each device's mask individually |
| PC shows `169.254.x.x` | No DHCP lease obtained | Check DHCP service, VLAN, and cable. Or assign a static address |
| PROFINET device not found | Device name mismatch or wrong IP assignment | Rename the device to match the project. Reassign via DCP |
| I/O connection faults after replacing a device | New device has a different or default IP | Assign the planned address, or use DHCP/BOOTP reservation |
| Multicast I/O floods the network | IGMP snooping or querier not configured | Enable IGMP snooping and a querier on the network |

**Packet captures:** A tool such as Wireshark can confirm ARP exchanges, duplicate address replies, BOOTP/DHCP requests, and which devices are actually transmitting. Capture from a mirror port on a managed switch to avoid disturbing production traffic.

---

### Best Practices

- Plan the entire address space before installing equipment, and document it.
- Use one subnet per VLAN and one VLAN per function or security zone.
- Give controllers and I/O static addresses or DHCP reservations.
- Standardize the gateway address (for example `.1`) and last-octet ranges per device type.
- Avoid the factory-default addresses on production networks, since many products from the same vendor share them.
- Leave growth room in every subnet.
- Avoid mixing different masks on devices that share a segment.
- Label devices physically with their IP address and name.
- Back up device configurations, including network parameters, after commissioning.
- Use firewalls or Layer 3 boundaries between IT and OT networks, and between safety-critical cells and the rest of the plant.

---

**Conclusion**

IP addressing and subnetting underpin every Ethernet-based PLC architecture. A strong grasp of binary conversion, masks, CIDR, network and broadcast boundaries, and the same-subnet decision lets a technician diagnose most communication faults quickly. A documented, hierarchical addressing plan, combined with deliberate use of VLANs, gateways, and NAT where needed, keeps the control network maintainable as the plant grows.

**Related Topics**

- VLANs and 802.1Q trunking
- Managed switches and IGMP snooping configuration
- Layer 3 switching and inter-VLAN routing
- DHCP servers, reservations, and Option 82
- Network segmentation and the Purdue model
- IEC 62443 zones and conduits
- Industrial firewalls and NAT configuration
- EtherNet/IP, PROFINET, and Modbus TCP protocol fundamentals
- OPC UA connectivity
- Network diagnostics with Wireshark
- Ring redundancy protocols (RSTP, MRP, DLR)
- IPv6 fundamentals for OT networks