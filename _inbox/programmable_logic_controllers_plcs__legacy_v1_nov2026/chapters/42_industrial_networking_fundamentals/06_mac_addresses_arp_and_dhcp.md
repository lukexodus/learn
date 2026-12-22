## MAC Addresses, ARP, and DHCP


### Introduction and Industrial Context

Every Ethernet-connected PLC, remote I/O block, drive, HMI, and engineering workstation relies on three cooperating mechanisms to exchange data on a local network:

- **MAC addresses** identify a network interface at Layer 2 (Data Link). Ethernet switches forward frames using them.
- **Address Resolution Protocol (ARP)** maps a known IPv4 address to the MAC address needed to deliver a frame on the local segment.
- **Dynamic Host Configuration Protocol (DHCP)** automatically provides an IPv4 address, subnet mask, default gateway, and other parameters to a device that asks for them. Its predecessor, **BOOTP**, is still common in industrial products.

A refresher on a concept these mechanisms depend on: an **IPv4 address** is a 32-bit Layer 3 identifier, and a **subnet mask** defines which bits identify the network and which identify the host. A device compares a destination address with its own network using the mask to decide whether to deliver directly or through a default gateway.

In practice, these topics explain many field problems: a replacement drive that does not return to the I/O scan, a PLC that answers pings intermittently because of a duplicate address, a laptop that shows a `169.254.x.x` address, or a commissioning tool that cannot find a device with a blank IP address.

> Vendor behavior, factory defaults, and menu names differ by model and firmware. Confirm details in the manufacturer's documentation for the exact hardware in use.

**Key Points**

- A MAC address is bound to the network interface hardware and has local significance on a Layer 2 segment. An IP address is logical and can be reassigned.
- ARP operates only inside a single broadcast domain. It is never routed.
- DHCP and BOOTP use broadcasts, so a server must be on the same segment as the client, or a relay agent must forward the requests.
- Controllers, remote I/O, and drives need predictable addresses. Use static assignment or DHCP reservations rather than random leases.

---

### MAC Addresses

#### Structure

A MAC address is a 48-bit (6-byte) identifier, written as six hexadecimal pairs, for example `00:1D:9C:C8:4A:2F` or `00-1D-9C-C8-4A-2F`.

| Field | Size | Meaning |
| --- | --- | --- |
| OUI (Organizationally Unique Identifier) | First 24 bits (3 bytes) | Assigned by the IEEE to a manufacturer |
| NIC-specific portion | Last 24 bits (3 bytes) | Assigned by the manufacturer to the individual interface |

Two bits in the first byte have special meaning:

| Bit | Name | Value 0 | Value 1 |
| --- | --- | --- | --- |
| Bit 0 (least significant bit of the first byte) | Individual/Group (I/G) | Unicast | Multicast or broadcast |
| Bit 1 | Universal/Local (U/L) | Universally administered (burned-in) | Locally administered |

**Example**

For the address `00:1D:9C:C8:4A:2F`, the first byte is `0x00` = `00000000`.

- I/G bit = 0, so the address is unicast.
- U/L bit = 0, so the address is universally administered.
- OUI = `00-1D-9C`. This prefix can be looked up in the public IEEE registry to identify the manufacturer.

For `01:00:5E:xx:xx:xx`, the first byte `0x01` = `00000001` has the I/G bit set. This is the IPv4 multicast MAC range.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 230" width="760" height="230" font-family="monospace">
<rect x="0" y="0" width="760" height="230" fill="#ffffff" />
<text x="380" y="24" font-size="16" text-anchor="middle" fill="#111111" font-weight="bold">48-bit MAC Address Layout: 00:1D:9C:C8:4A:2F (svg_diagram)</text>
<rect x="20" y="50" width="120" height="50" fill="#cfe3ff" stroke="#111111" />
<rect x="140" y="50" width="120" height="50" fill="#cfe3ff" stroke="#111111" />
<rect x="260" y="50" width="120" height="50" fill="#cfe3ff" stroke="#111111" />
<rect x="380" y="50" width="120" height="50" fill="#ffd9b3" stroke="#111111" />
<rect x="500" y="50" width="120" height="50" fill="#ffd9b3" stroke="#111111" />
<rect x="620" y="50" width="120" height="50" fill="#ffd9b3" stroke="#111111" />
<text x="80" y="82" font-size="22" text-anchor="middle" fill="#111111">00</text>
<text x="200" y="82" font-size="22" text-anchor="middle" fill="#111111">1D</text>
<text x="320" y="82" font-size="22" text-anchor="middle" fill="#111111">9C</text>
<text x="440" y="82" font-size="22" text-anchor="middle" fill="#111111">C8</text>
<text x="560" y="82" font-size="22" text-anchor="middle" fill="#111111">4A</text>
<text x="680" y="82" font-size="22" text-anchor="middle" fill="#111111">2F</text>
<rect x="20" y="110" width="360" height="30" fill="#9cc2ff" stroke="#111111" />
<rect x="380" y="110" width="360" height="30" fill="#ffbf80" stroke="#111111" />
<text x="200" y="130" font-size="14" text-anchor="middle" fill="#111111">OUI (24 bits) - manufacturer</text>
<text x="560" y="130" font-size="14" text-anchor="middle" fill="#111111">NIC-specific (24 bits) - interface</text>
<text x="20" y="175" font-size="13" fill="#111111">First byte bit 0 (I/G): 0 = unicast, 1 = multicast/broadcast</text>
<text x="20" y="198" font-size="13" fill="#111111">First byte bit 1 (U/L): 0 = burned-in (universal), 1 = locally administered</text>
</svg>

#### Special MAC Addresses

| Address | Purpose |
| --- | --- |
| `FF:FF:FF:FF:FF:FF` | Layer 2 broadcast. Delivered to every device in the broadcast domain |
| `01:00:5E:00:00:00` – `01:00:5E:7F:FF:FF` | IPv4 multicast range |
| `33:33:xx:xx:xx:xx` | IPv6 multicast range |
| `01:80:C2:00:00:00` – `01:80:C2:00:00:0F` | Reserved for bridge protocols such as spanning tree and LLDP, normally not forwarded by switches |
| `01:0E:CF:00:00:00` range | Used by PROFINET DCP multicast [Unverified: confirm the exact addresses against the PROFINET specification for the version in use] |

**IPv4 multicast to MAC mapping:** The low-order 23 bits of the multicast IP address are copied into the low-order 23 bits of the MAC `01:00:5E:00:00:00`. For example, `239.192.1.5` maps to `01:00:5E:40:01:05`. Because 5 bits of the IP address are dropped, 32 different IP multicast groups share each MAC address.

#### How Switches Use MAC Addresses

A managed or unmanaged Ethernet switch maintains a **MAC address table** (also called the CAM table or forwarding database):

1. When a frame arrives, the switch records the **source MAC** against the **ingress port**.
2. It looks up the **destination MAC**. If found, the frame goes out only that port.
3. If the destination is unknown, broadcast, or (without snooping) multicast, the frame is flooded out all other ports in the same VLAN.
4. Table entries expire after an aging time (commonly 300 seconds by default, though this varies by switch).

```mermaid
flowchart TD
    A["Frame arrives on switch port"] --> B["Learn: source MAC -> ingress port"]
    B --> C{"Destination MAC type?"}
    C -- "Broadcast or unknown unicast" --> D["Flood to all other ports in VLAN"]
    C -- "Known unicast" --> E{"Destination port equals ingress port?"}
    E -- "Yes" --> F["Filter - drop frame"]
    E -- "No" --> G["Forward out the learned port only"]
    C -- "Multicast" --> H{"IGMP snooping enabled?"}
    H -- "Yes" --> I["Forward to ports with joined receivers"]
    H -- "No" --> D
```

#### Ethernet Frame Context

An Ethernet II frame carries the MAC addresses at the start of the frame.

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Destination MAC | 6 | Intended receiver |
| Source MAC | 6 | Sender |
| EtherType | 2 | Upper protocol: `0x0800` IPv4, `0x0806` ARP, `0x86DD` IPv6, `0x8892` PROFINET, `0x88CC` LLDP |
| Payload | 46–1500 | Data |
| Frame Check Sequence | 4 | CRC-32 error check |

If an 802.1Q VLAN tag is present, a 4-byte tag is inserted after the source MAC.

#### MAC Addresses in Industrial Practice

- **Device labels:** Most PLC CPUs, communication modules, and drives print the MAC address on a label. Record it at installation, since it is the key to BOOTP/DHCP assignment.
- **Multiple interfaces:** A controller with two Ethernet ports on separate networks has a separate MAC address for each interface. Devices with an internal switch (for example, a two-port I/O adapter) usually present a single MAC address for the device even though there are two physical ports. This varies by product.
- **Replacing hardware:** A replacement module has a new MAC address. Any process keyed to the old MAC (a DHCP reservation, a BOOTP table entry, a security filter) must be updated, unless the system identifies devices by name or switch port instead.
- **Port security:** Managed switches can lock a port to specific MAC addresses, which blocks unauthorized devices but also blocks a legitimate replacement until the configuration is updated.
- **MAC flapping:** If the same MAC appears on two different ports in rapid succession, the switch logs a flap. Typical causes are a network loop, a duplicate MAC, or a redundant device pair misconfigured.

---

### Address Resolution Protocol (ARP)

#### Purpose

IP addressing is a Layer 3 function, but Ethernet delivers frames using Layer 2 addresses. When a host knows the destination IP address but not the MAC address, it uses ARP (RFC 826) to discover it.

ARP operates only within one broadcast domain. For a destination in another subnet, the host ARPs for the **default gateway's** MAC address and sends the frame there. The router performs its own ARP on the next network.

#### ARP Packet Structure

| Field | Size (bytes) | Typical value |
| --- | --- | --- |
| Hardware type | 2 | 1 (Ethernet) |
| Protocol type | 2 | `0x0800` (IPv4) |
| Hardware address length | 1 | 6 |
| Protocol address length | 1 | 4 |
| Operation | 2 | 1 = request, 2 = reply |
| Sender MAC | 6 | Sender's MAC address |
| Sender IP | 4 | Sender's IP address |
| Target MAC | 6 | `00:00:00:00:00:00` in a request |
| Target IP | 4 | The IP address being resolved |

An ARP packet is carried directly in an Ethernet frame with EtherType `0x0806`.

#### ARP Exchange

**Example**

A laptop (`192.168.10.50`, MAC `AA:AA:AA:AA:AA:01`) wants to reach a PLC (`192.168.10.10`, MAC `BB:BB:BB:BB:BB:10`) on the same /24 network.

```mermaid
sequenceDiagram
    participant L as Laptop 192.168.10.50
    participant S as Switch
    participant P as PLC 192.168.10.10
    L->>S: ARP request broadcast - Who has 192.168.10.10? Tell 192.168.10.50
    S->>P: Flooded to all ports in VLAN
    P->>L: ARP reply unicast - 192.168.10.10 is at BB:BB:BB:BB:BB:10
    Note over L: Caches IP to MAC mapping in ARP table
    L->>P: IP packet in Ethernet frame to BB:BB:BB:BB:BB:10
```

**Output (ARP request, simplified)**

| Field | Value |
| --- | --- |
| Ethernet destination | `FF:FF:FF:FF:FF:FF` |
| Ethernet source | `AA:AA:AA:AA:AA:01` |
| Operation | 1 (request) |
| Sender MAC / IP | `AA:AA:AA:AA:AA:01` / `192.168.10.50` |
| Target MAC / IP | `00:00:00:00:00:00` / `192.168.10.10` |

**Output (ARP reply, simplified)**

| Field | Value |
| --- | --- |
| Ethernet destination | `AA:AA:AA:AA:AA:01` |
| Ethernet source | `BB:BB:BB:BB:BB:10` |
| Operation | 2 (reply) |
| Sender MAC / IP | `BB:BB:BB:BB:BB:10` / `192.168.10.10` |
| Target MAC / IP | `AA:AA:AA:AA:AA:01` / `192.168.10.50` |

#### The ARP Cache

Each host stores resolved mappings in an **ARP cache (ARP table)** so it does not need to broadcast before every frame.

- Entries are either **dynamic** (learned, and expire after a timeout that varies by operating system and device, often on the order of minutes) or **static** (manually configured, not aged out).
- Many PLCs and embedded devices have a small ARP table. [Inference: very large flat networks with many peers could exceed the table size on constrained devices, causing repeated ARP traffic or lost connections. Check the device documentation for limits.]

**Viewing and managing the ARP cache on a Windows engineering workstation**



```
arp -a
arp -d 192.168.10.10
arp -s 192.168.10.10 BB-BB-BB-BB-BB-10
netsh interface ip delete arpcache
```

- `arp -a` lists the cache.
- `arp -d` deletes an entry, which is useful after replacing a device that keeps its old IP address but now has a new MAC address.
- `arp -s` adds a static entry (it typically needs an elevated command prompt).

**Output (example)**



```
Interface: 192.168.10.50 --- 0x5
  Internet Address      Physical Address      Type
  192.168.10.10         bb-bb-bb-bb-bb-10     dynamic
  192.168.10.255        ff-ff-ff-ff-ff-ff     static
  224.0.0.22            01-00-5e-00-00-16     static
```

#### Gratuitous ARP and Address Conflict Detection

A **gratuitous ARP** is an ARP request or reply in which the sender and target IP addresses are the same (the device announces its own address). It is used to:

- Update neighbors' caches after an address or MAC change (for example, after a redundant controller pair switches over).
- Detect duplicate addresses.

**ARP Probe and Announce (RFC 5227):** Before using an address, a compliant device sends ARP probes with a sender IP of `0.0.0.0` asking whether anyone owns the address. If a reply arrives, the address is in use, and the device flags a conflict. After a successful probe it sends announcements. Support and behavior vary by vendor and firmware, and many industrial devices show a conflict through a diagnostic LED, a fault code, or a log entry.

#### Duplicate IP Address Symptoms

When two devices share an IP address, both reply to ARP requests, so the requester's cache flips between two MAC addresses.

- Connections drop and reconnect without an obvious pattern.
- Pings succeed and fail unpredictably.
- `arp -a` shows the MAC address for the same IP changing over time.
- PLC and I/O modules may report a duplicate IP fault.

**Finding the conflicting device:**

1. Clear the ARP cache, ping the address, and record the MAC address returned.
2. Compare it with the labeled MAC addresses of known devices.
3. Look up the OUI to identify the manufacturer.
4. If needed, check the switch MAC address table to find the port.

#### ARP Security Considerations

ARP has no authentication, so any device on the segment can claim any IP address (**ARP spoofing**, also called ARP poisoning). An attacker, or a misconfigured device, can redirect or intercept traffic. Mitigations in industrial networks include:

- Network segmentation (VLANs) to limit the broadcast domain.
- **Dynamic ARP Inspection (DAI)** on managed switches, which validates ARP packets against a trusted binding table (often built from DHCP snooping). Availability depends on the switch.
- Port security and disabling unused ports.
- Static ARP entries for critical pairs, balanced against the maintenance burden.

#### ARP Broadcast Considerations

ARP requests are broadcasts, and every host in the VLAN processes them. In very large flat networks, or when a faulty device generates excessive ARP traffic, broadcast load can degrade controller performance. Keeping control subnets reasonably sized (see the IP addressing and subnetting topic) limits the effect.

---

### Dynamic Host Configuration Protocol (DHCP)

#### Purpose

DHCP (RFC 2131, with options defined in RFC 2132) automatically delivers network configuration to clients. A DHCP server can supply:

| Parameter | DHCP option number |
| --- | --- |
| Subnet mask | 1 |
| Router (default gateway) | 3 |
| DNS servers | 6 |
| Domain name | 15 |
| NTP servers | 42 |
| Lease time | 51 |
| DHCP message type | 53 |
| Server identifier | 54 |
| Requested IP address | 50 |
| Client identifier | 61 |
| Relay agent information (Option 82) | 82 |

DHCP uses UDP. The server listens on port 67 and the client uses port 68.

#### DORA Process

A new client obtains a lease through four messages, often called **DORA**.

| Step | Message | Direction | Delivery |
| --- | --- | --- | --- |
| 1 | **D**iscover | Client to network | Broadcast (`255.255.255.255`), source `0.0.0.0` |
| 2 | **O**ffer | Server to client | Broadcast or unicast, contains the proposed address and options |
| 3 | **R**equest | Client to network | Broadcast, accepts one offer and informs other servers |
| 4 | **A**cknowledge | Server to client | Confirms the lease and the options |

```mermaid
sequenceDiagram
    participant C as Client - device with no IP
    participant S as DHCP Server
    C->>S: DHCPDISCOVER (broadcast)
    S->>C: DHCPOFFER (proposed IP, mask, gateway, lease time)
    C->>S: DHCPREQUEST (broadcast, accepts the offer)
    S->>C: DHCPACK (lease confirmed)
    Note over C: Client configures its interface and starts the lease timers
```

#### Lease Timers

| Timer | Default fraction of lease | Behavior |
| --- | --- | --- |
| T1 (renewal) | 50% | Client unicasts a request to the original server to extend the lease |
| T2 (rebinding) | 87.5% | If renewal failed, client broadcasts to any server |
| Expiry | 100% | Client must stop using the address and restart discovery |

If the lease is 8 hours (28,800 seconds), T1 occurs at 4 hours and T2 at 7 hours.

$$T_1 = 0.5 \times L \qquad T_2 = 0.875 \times L$$

Here $L$ is the lease duration. Long leases (days) suit stable environments. For a plant floor with fixed equipment, reservations are usually better than long dynamic leases.

#### Additional DHCP Messages

| Message | Purpose |
| --- | --- |
| DHCPNAK | Server refuses a request (for example, the address is no longer valid for that network) |
| DHCPDECLINE | Client rejects an offered address, typically after detecting a conflict by ARP probe |
| DHCPRELEASE | Client gives up its lease |
| DHCPINFORM | Client with a static address requests other configuration parameters only |

#### DHCP Relay

DHCP discovery is a broadcast, which does not cross routers. A **DHCP relay agent** (also called an IP helper), usually configured on the router or Layer 3 switch interface facing the clients, forwards the request as a unicast to a configured DHCP server and inserts the client's subnet in the `giaddr` field. The server uses `giaddr` to select the correct address pool. This lets one central server serve many VLANs.

```mermaid
flowchart LR
    subgraph V31["Cell 1 VLAN 31 - 10.20.31.0/24"]
        C1["Client with no IP"]
    end
    R["Layer 3 switch with DHCP relay - 10.20.31.1"]
    subgraph V10["Server VLAN"]
        D["DHCP Server"]
    end
    C1 -- "Broadcast DISCOVER" --> R
    R -- "Unicast to server, giaddr = 10.20.31.1" --> D
    D -- "OFFER from pool for 10.20.31.0/24" --> R
    R -- "Forwarded to client" --> C1
```

#### DHCP Reservations

A **reservation** (static lease) binds a specific MAC address (or client identifier) to a specific IP address in the server configuration. The device still uses DHCP, but always receives the same address.

**Example** (conceptual server table, not tied to a specific product)

| Device | MAC | Reserved IP | Pool |
| --- | --- | --- | --- |
| PLC-01 | `BB:BB:BB:BB:BB:10` | 10.20.31.10 | Cell 1 |
| VFD-01 | `CC:CC:CC:CC:CC:64` | 10.20.31.100 | Cell 1 |
| HMI-01 | `DD:DD:DD:DD:DD:C8` | 10.20.31.200 | Cell 1 |

**Recommended pool layout** (an example convention): reserve the low part of the subnet for fixed devices and give only the high part to a small dynamic pool for laptops and visitors. Exclude the gateway and all statically assigned addresses from the dynamic range to prevent duplicates.

#### DHCP Option 82 (Relay Agent Information)

A switch or relay can insert **Option 82** into a client's request. It carries a **circuit ID** (typically the switch port or VLAN) and a **remote ID** (typically the switch identity). A compatible DHCP server can assign the address based on the **switch port** rather than the MAC address.

This supports replace-without-configuration workflows: when a failed device is swapped for a new one in the same port, the server issues the same address to the new device even though its MAC address is different. It requires switches and servers that support Option 82, and the devices must use DHCP or BOOTP. Support varies by vendor.

---

### BOOTP in Industrial Devices

**BOOTP (RFC 951)** is the earlier protocol from which DHCP was derived. DHCP is backward compatible with BOOTP clients, and many DHCP servers answer BOOTP requests.

| Aspect | BOOTP | DHCP |
| --- | --- | --- |
| Address assignment | Static mapping by MAC address, no lease | Dynamic leases plus reservations |
| Typical use | First-time commissioning of industrial devices | General clients and managed device addressing |
| Lease expiry | None | Yes |
| Options | Limited vendor extensions | Rich option set |
| Ports | UDP 67/68 | UDP 67/68 |

Many industrial products ship with BOOTP or DHCP enabled and no address, so they send requests at power-up and wait for a reply. After assigning an address through a BOOTP/DHCP tool, the usual practice is to **disable BOOTP/DHCP on the device and store a static address**. If left enabled, a device may request a new address after every power cycle and could receive a different one if the server configuration changes. Behavior depends on the device and firmware.

---

### Vendor Workflows for Initial IP Assignment

| Platform | Typical first-time addressing approach |
| --- | --- |
| Rockwell Automation (EtherNet/IP modules, drives, I/O adapters) | A BOOTP/DHCP server utility lists requests by MAC address, and the engineer assigns an address. Some modules have rotary switches that set the last octet. After assignment, disable BOOTP/DHCP to keep the address static |
| Siemens (S7-1200/1500, ET 200) | Devices are located by MAC address using PROFINET DCP in TIA Portal ("Accessible devices") and an IP address is assigned online. For PROFINET IO devices, the IO controller assigns the IP address at startup based on the configured device name |
| Schneider Electric (Modicon) | Address set in the engineering software, or a DHCP/BOOTP server provides it by MAC address or device name. A Faulty Device Replacement (FDR) service can restore settings to a replacement device (model dependent) |
| Omron (NJ/NX) | IP settings configured through Sysmac Studio, or a BOOTP-capable server is used for supported devices (model dependent) |
| Generic Modbus TCP devices | Front-panel display, web page, vendor utility, or DHCP reservation |

**PROFINET DCP note:** The **Discovery and Configuration Protocol (DCP)** is a Layer 2 protocol (EtherType `0x8892`) that lets an engineering tool or IO controller find devices by MAC address, read their name and IP settings, and set the device name and IP parameters. It does not use ARP or DHCP for that exchange, and it works even when the device has no IP address.

**Example workflow: commissioning a new drive with BOOTP**

1. Connect the engineering laptop and the drive to the same switch and VLAN.
2. Power on the drive. It sends BOOTP/DHCP requests containing its MAC address.
3. Match the MAC address in the server utility to the label on the drive.
4. Assign the planned address, for example `10.20.31.100`, mask `255.255.255.0`, gateway `10.20.31.1`.
5. Confirm with `ping 10.20.31.100`.
6. Disable BOOTP/DHCP in the device's network settings so the address is stored statically.
7. Record the MAC, IP, name, location, and owner in the address documentation.

---

### Putting It Together: Life of a Packet

A laptop in Cell 1 reaches a SCADA server in another subnet.

1. The laptop checks the destination against its own subnet using its mask and finds it is remote.
2. It looks up the **default gateway's** MAC in its ARP cache, and ARPs for it if missing.
3. It sends an Ethernet frame with the **gateway's MAC** as the destination and the **server's IP** as the IP destination.
4. The gateway removes the Layer 2 header, routes the packet, ARPs for the server (or the next hop) on the outgoing network if needed, and builds a new frame.
5. The server replies by the reverse process.

**Key idea:** the destination IP address stays the same end to end, while the source and destination MAC addresses change at every Layer 3 hop.

---

### Code Examples

#### Python: Parsing MAC Address Properties

```python
def mac_info(mac: str) -> dict:
    cleaned = mac.replace(":", "").replace("-", "").lower()
    if len(cleaned) != 12 or any(c not in "0123456789abcdef" for c in cleaned):
        raise ValueError("Invalid MAC address")
    first = int(cleaned[:2], 16)
    return {
        "normalized": ":".join(cleaned[i:i + 2] for i in range(0, 12, 2)),
        "oui": cleaned[:6],
        "multicast": bool(first & 0x01),
        "locally_administered": bool(first & 0x02),
    }

for m in ["00-1D-9C-C8-4A-2F", "01:00:5E:40:01:05", "02:AA:BB:CC:DD:EE"]:
    print(m, mac_info(m))
```

**Output**



```
00-1D-9C-C8-4A-2F {'normalized': '00:1d:9c:c8:4a:2f', 'oui': '001d9c', 'multicast': False, 'locally_administered': False}
01:00:5E:40:01:05 {'normalized': '01:00:5e:40:01:05', 'oui': '01005e', 'multicast': True, 'locally_administered': False}
02:AA:BB:CC:DD:EE {'normalized': '02:aa:bb:cc:dd:ee', 'oui': '02aabb', 'multicast': False, 'locally_administered': True}
```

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

print(multicast_mac("239.192.1.5"))
print(multicast_mac("224.0.0.251"))
```

**Output**



```
01:00:5e:40:01:05
01:00:5e:00:00:fb
```

#### Python: Computing DHCP Lease Timers

```python
def lease_timers(lease_seconds: int) -> dict:
    return {
        "T1_renew_s": int(lease_seconds * 0.5),
        "T2_rebind_s": int(lease_seconds * 0.875),
        "expiry_s": lease_seconds,
    }

print(lease_timers(28800))
```

**Output**



```
{'T1_renew_s': 14400, 'T2_rebind_s': 25200, 'expiry_s': 28800}
```

#### Python: Auditing a Device Inventory for Address Conflicts

```python
from collections import defaultdict

inventory = [
    ("PLC-01", "bb:bb:bb:bb:bb:10", "10.20.31.10"),
    ("VFD-01", "cc:cc:cc:cc:cc:64", "10.20.31.100"),
    ("VFD-02", "cc:cc:cc:cc:cc:65", "10.20.31.100"),
    ("HMI-01", "dd:dd:dd:dd:dd:c8", "10.20.31.200"),
    ("HMI-02", "dd:dd:dd:dd:dd:c8", "10.20.31.201"),
]

by_ip, by_mac = defaultdict(list), defaultdict(list)
for name, mac, ip in inventory:
    by_ip[ip].append(name)
    by_mac[mac].append(name)

for ip, names in by_ip.items():
    if len(names) > 1:
        print(f"Duplicate IP {ip}: {names}")
for mac, names in by_mac.items():
    if len(names) > 1:
        print(f"Duplicate MAC {mac}: {names}")
```

**Output**



```
Duplicate IP 10.20.31.100: ['VFD-01', 'VFD-02']
Duplicate MAC dd:dd:dd:dd:dd:c8: ['HMI-01', 'HMI-02']
```

The duplicate MAC likely points to a data-entry error in the inventory (a copied row), since genuine duplicate hardware MAC addresses are rare. Verify against the physical labels.

#### Example ISC DHCP Server Configuration (Linux)

This is a conceptual example. Syntax differs for other DHCP server products.



```
subnet 10.20.31.0 netmask 255.255.255.0 {
    option routers 10.20.31.1;
    option subnet-mask 255.255.255.0;
    default-lease-time 28800;
    max-lease-time 86400;

    # Small dynamic pool for laptops and visitors
    range 10.20.31.240 10.20.31.254;

    host plc-01 {
        hardware ethernet bb:bb:bb:bb:bb:10;
        fixed-address 10.20.31.10;
    }
    host vfd-01 {
        hardware ethernet cc:cc:cc:cc:cc:64;
        fixed-address 10.20.31.100;
    }
}
```

#### Example Switch DHCP Relay and Snooping Configuration (Cisco IOS style)

Command names and availability differ between vendors and models. Confirm against the switch documentation.



```
interface Vlan31
 ip address 10.20.31.1 255.255.255.0
 ip helper-address 10.20.10.5

ip dhcp snooping
ip dhcp snooping vlan 31
ip arp inspection vlan 31

interface GigabitEthernet1/0/1
 description Uplink to DHCP server and core
 ip dhcp snooping trust
 ip arp inspection trust
```

---

### Diagnostics and Troubleshooting

#### Common Commands (Windows engineering workstation)



```
ipconfig /all
ipconfig /release
ipconfig /renew
arp -a
ping 10.20.31.10
getmac /v
```

#### Troubleshooting Table

| Symptom | Likely cause | Action |
| --- | --- | --- |
| PC shows `169.254.x.x` | DHCP request got no answer (APIPA fallback) | Check cable, VLAN, DHCP service, relay configuration, and pool exhaustion |
| Device sends BOOTP/DHCP requests but gets no address | No server on the segment, or no entry for its MAC | Check the BOOTP/DHCP utility for the request, check the MAC against the label, check relay settings |
| Device has the wrong or unexpected IP after power cycle | BOOTP/DHCP left enabled and a different address was issued | Assign the address once, then disable BOOTP/DHCP and store a static address |
| Replaced device does not rejoin the I/O scan | New MAC does not match the reservation, or device has factory defaults | Update the reservation, use Option 82 port-based assignment, or assign the planned IP |
| ARP entry shows the wrong MAC after hardware swap | Stale ARP cache entry | Run `arp -d <ip>` or wait for the entry to age out |
| Intermittent connectivity and an ARP entry that changes | Duplicate IP address | Identify the MAC addresses involved and correct one device |
| Two DHCP servers hand out different addresses | Rogue or second DHCP server | Use DHCP snooping on managed switches to permit offers only from trusted ports |
| Clients on another VLAN get no lease | Missing or wrong relay (IP helper) configuration | Verify helper address, routing to the server, and a matching scope for the relay's subnet |
| Ping works from some hosts but not others | VLAN, mask, or gateway mismatch | Compare each host's address and mask, and check the VLAN on the switch port |
| PROFINET device not found by IP | Name or DCP assignment problem | Use the engineering tool's device scan by MAC, then set the name and IP address |

#### Packet Capture Guidance

A packet analyzer such as Wireshark helps confirm exactly what is on the wire. Capture from a mirror (SPAN) port on a managed switch to avoid disturbing production traffic.

| Goal | Example display filter |
| --- | --- |
| Show ARP traffic only | `arp` |
| Show ARP replies | `arp.opcode == 2` |
| Detect duplicate IP replies | `arp.duplicate-address-detected` |
| Show DHCP and BOOTP | `bootp` |
| Filter DHCP by message type (1 = Discover) | `dhcp.option.dhcp == 1` |
| Show PROFINET DCP | `pn_dcp` |
| Show traffic for a specific MAC | `eth.addr == bb:bb:bb:bb:bb:10` |

---

### Best Practices

- Record the MAC address, IP address, device name, location, and owner for every device at installation, and keep the record under change control.
- Use static addressing or DHCP reservations for controllers, remote I/O, drives, and other fixed equipment.
- After first-time BOOTP/DHCP assignment, disable the protocol on devices that should keep a fixed address.
- Keep a small, separate dynamic pool for laptops and visitors, and exclude statically assigned addresses from it.
- Place the DHCP server in a protected network zone, and use DHCP relay with correct scopes for each VLAN.
- Enable DHCP snooping on managed switches to block rogue DHCP servers, and consider Dynamic ARP Inspection where the switches support it.
- Keep control subnets and broadcast domains of reasonable size, aligned to VLANs.
- Consider Option 82 or name-based assignment where fast device replacement matters, after verifying vendor support.
- Document the procedure for replacing a device so that technicians update MAC-based bindings or follow the port-based process.
- Use port security thoughtfully, since it blocks both unauthorized devices and unregistered replacements.
- Never leave a laptop running an unmanaged DHCP server connected to a production network.

---

**Conclusion**

MAC addresses, ARP, and DHCP form the foundation of local communication on an industrial Ethernet network. MAC addresses identify interfaces and drive switch forwarding, ARP bridges the gap between logical IP addresses and physical MAC addresses on a segment, and DHCP (together with BOOTP) provides a controlled way to deliver addressing information. Understanding how they interact makes it possible to commission devices reliably, replace hardware quickly, and diagnose duplicate addresses, lease failures, and stale cache problems efficiently. Pairing these protocols with documented reservations, segmentation, and switch-level protections keeps a PLC network predictable and secure.

**Related Topics**

- IPv4 addressing and subnetting
- VLANs and 802.1Q trunking
- Managed switch features (port security, DHCP snooping, Dynamic ARP Inspection)
- IGMP snooping and multicast for implicit I/O
- PROFINET device naming and DCP
- EtherNet/IP device commissioning and BOOTP/DHCP tools
- Faulty Device Replacement (FDR) and device configuration backup
- Layer 3 switching and DHCP relay
- Network Address Translation for machine builders
- DNS and NTP in industrial networks
- IEC 62443 zones and conduits
- Network diagnostics with Wireshark