## PROFINET Device Discovery with DCP

### Overview

The **Discovery and Configuration Protocol (DCP)** is the PROFINET Layer 2 protocol used to find devices on a network and to read or assign their basic identity and IP settings. It runs directly on Ethernet with Ethertype `0x8892`, so it works before a device has an IP address. DCP is specified in IEC 61158 and IEC 61784-2 (CPF 3) and maintained by PROFIBUS & PROFINET International (PI). It is mandatory for every PROFINET IO-Device.

**Key Points**

- DCP operates on Layer 2, without IP, and is limited to a single broadcast domain (it is not routed).
- Devices are identified by **NameOfStation**, a unique DNS-conformant name, and not by IP address.
- The IO-Controller uses DCP Identify to find a device by name, and DCP Set to assign its IP settings.
- The IO-Supervisor (engineering tool) uses DCP to scan the network, assign names, signal devices, and reset settings.
- DCP has no authentication. Anyone with access to the broadcast domain can read or change device names and IP settings, which is a security consideration.

### Role in the Commissioning Sequence

```mermaid
flowchart TD
    A[Device powers up: no name or IP] --> B[Supervisor: DCP Identify All]
    B --> C[Supervisor: DCP Set NameOfStation]
    C --> D[Controller: DCP Identify by name]
    D --> E[Controller: DCP Set IP address, mask, gateway]
    E --> F[Controller: DCE/RPC Connect over UDP/IP]
    F --> G[Cyclic data exchange]
```

A device that has not been named is found only by MAC address. Once named, the controller can locate it through its engineered NameOfStation, and IP assignment follows.

### Frame Structure

DCP frames are standard Ethernet frames. An optional VLAN tag may be present.

| Field | Size | Description |
| --- | --- | --- |
| Destination MAC | 6 bytes | Multicast `01:0E:CF:00:00:00` for Identify requests, or unicast for other services |
| Source MAC | 6 bytes | Sender address |
| Ethertype | 2 bytes | `0x8892` |
| Frame ID | 2 bytes | Selects the DCP message type (see below) |
| Service ID | 1 byte | Get, Set, Identify, Hello |
| Service Type | 1 byte | Request, Response Success, Response Unsupported |
| Xid | 4 bytes | Transaction identifier matching responses to requests |
| Response Delay Factor | 2 bytes | Randomises response timing for Identify (see below) |
| DCP Data Length | 2 bytes | Length of the block section |
| DCP Blocks | Variable | Option/Suboption blocks |

#### Frame IDs

| Frame ID | Use |
| --- | --- |
| `0xFEFC` | DCP Hello request |
| `0xFEFD` | DCP Get/Set |
| `0xFEFE` | DCP Identify request (multicast) |
| `0xFEFF` | DCP Identify response (unicast) |

[Unverified] Confirm exact Frame ID assignments against the specification edition in use.

### DCP Services

| Service | Service ID | Function |
| --- | --- | --- |
| **Get** | 3 | Read a specific option from one device (unicast) |
| **Set** | 4 | Write options to one device (unicast) |
| **Identify** | 5 | Find devices by filter or all devices (multicast) |
| **Hello** | 6 | Device announces itself at startup |

#### Identify

- **Identify All:** the request carries an "All" selector, and every DCP-capable device responds.
- **Identify with filter:** the request carries a NameOfStation (or other filter option), and only matching devices respond.
- Responses are unicast to the requester and carry the device's properties (name, IP, vendor and device ID, role, and others).

Because many devices may answer an Identify All simultaneously, a **Response Delay Factor** is used. Each responding device waits a pseudo-random time derived from its MAC address and the delay factor, which spreads responses and prevents overload on the requester's link. The response delay is computed in units of 10 ms [Unverified] confirm the exact delay computation against the specification.

#### Get and Set

- **Get** retrieves a single option value from a known device.
- **Set** changes one or more options. A Set can carry a **Control** block with a qualifier that says whether the change is stored permanently (survives power cycle) or is temporary.

#### Hello

A device may send a Hello request at startup, to announce its presence to a controller. It is optional and used together with the controller's Hello-based startup, which shortens connection establishment [Unverified] support is device-dependent.

### DCP Block Structure

DCP data is organised as **blocks** identified by an **Option** and a **Suboption**.

| Field | Size |
| --- | --- |
| Option | 1 byte |
| Suboption | 1 byte |
| DCP Block Length | 2 bytes |
| Block Info / Qualifier | 2 bytes (depending on block type) |
| Block Data | Variable, padded to an even length |

#### Option and Suboption Overview

| Option | Name | Suboptions (examples) |
| --- | --- | --- |
| 1 | **IP** | 1 MAC address, 2 IP parameter (address, mask, gateway), 3 Full IP suite |
| 2 | **Device properties** | 1 Manufacturer specific (type of station), 2 NameOfStation, 3 Device ID (Vendor ID and Device ID), 4 Device Role, 5 Device Options, 6 Alias name, 7 Device Instance |
| 3 | **DHCP** | Client identifier and other DHCP options |
| 4 | **Reserved** |  |
| 5 | **Control** | 1 Start Transaction, 2 End Transaction, 3 Signal, 4 Response, 5 Reset Factory Settings, 6 Reset to Factory |
| 6 | **Device Initiative** | 1 Device Initiative (Hello) |
| 255 | **All Selector** | 255 All |

[Unverified] Suboption numbering differs between specification editions and vendor extensions. Use a protocol analyser with the PROFINET dissector for exact values in a given environment.

### Key DCP Properties

| Property | Purpose |
| --- | --- |
| **NameOfStation** | Unique name of the device. Up to 240 characters, following DNS label rules (lowercase letters, digits, hyphens, and dots as separators) |
| **IP parameter** | IP address, subnet mask, and default gateway |
| **Device ID** | Vendor ID and Device ID, allowing the tool to match the device with its GSDML file |
| **Device Role** | Bit field that indicates the roles supported: IO-Device, IO-Controller, IO-Multidevice, IO-Supervisor |
| **Alias name** | Composed from LLDP data (port ID and chassis ID of the neighbour), used in topology-based naming |
| **Device Options** | List of options and suboptions the device supports |

#### NameOfStation Rules

- Lowercase letters, digits, hyphens, and periods only [Unverified] some engineering tools accept a broader character set and convert it.
- Labels are separated by periods, and a label must not start or end with a hyphen.
- The name must not resemble an IPv4 address (for example `n.n.n.n`) and must not start with `port-xyz` or `port-xyz-abcde` patterns, which are reserved for alias names.
- The name must be unique within the network.

### Sequence Diagrams

#### Scanning the Network

```mermaid
sequenceDiagram
    participant S as IO-Supervisor
    participant D1 as IO-Device 1
    participant D2 as IO-Device 2
    S->>D1: Identify Request (multicast, All Selector, Xid=0x1001)
    S->>D2: Identify Request (same multicast frame)
    D1-->>S: Identify Response (name, IP, MAC, Device ID, role) after delay
    D2-->>S: Identify Response after different delay
```

#### Naming and Addressing a Device

```mermaid
sequenceDiagram
    participant S as IO-Supervisor
    participant D as IO-Device (unnamed)
    S->>D: Set Request (NameOfStation = "io-station-01", permanent)
    D-->>S: Set Response (success)
    S->>D: Set Request (IP 192.168.0.11, 255.255.255.0, gateway 0.0.0.0)
    D-->>S: Set Response (success)
    S->>D: Identify Request filtered by "io-station-01"
    D-->>S: Identify Response (confirms name and IP)
```

#### Controller Startup

```mermaid
sequenceDiagram
    participant C as IO-Controller
    participant D as IO-Device
    C->>D: Identify Request (filter: NameOfStation from project)
    D-->>C: Identify Response (MAC, current IP or 0.0.0.0)
    alt IP differs from engineered value
        C->>D: Set Request (IP suite)
        D-->>C: Set Response
    end
    C->>D: DCE/RPC Connect (UDP/IP)
```

### IP Address Assignment Options

| Method | Description |
| --- | --- |
| **DCP Set** | Controller or supervisor writes the IP suite. Default for most PROFINET systems |
| **DHCP** | Device acts as DHCP client. The controller sets the DHCP option through DCP, and the IP comes from a DHCP server |
| **Stored locally** | The address is stored permanently in the device by a previous permanent Set |
| **Topology-based** | The name is assigned automatically from LLDP neighbourhood data (see below) |

The engineering configuration usually defines the IP address, and the controller assigns it at every startup through DCP Set, so a factory-reset or replaced device is brought into service without manual configuration.

### Topology-Based Device Replacement

With **topology-based addressing** (available from Conformance Class B), a replacement device with no name can be given its name automatically.

1. The controller knows the engineered topology (which neighbour is at which port).
2. The unnamed replacement device sends LLDP frames identifying its neighbour and port.
3. The device (or the controller) builds an **alias name** from the neighbour's port ID and chassis ID.
4. The controller finds the device using the alias name, assigns the NameOfStation from the project, and continues with IP assignment and connection.

Advantages: no engineering tool or removable medium is needed to replace a failed device. This requires LLDP support and a correct physical topology.

### Control Options

| Function | Purpose |
| --- | --- |
| **Signal** | Makes the device flash an LED (or a similar indicator) for about 3 seconds, so it can be located physically |
| **Reset to Factory / Reset Communication Parameter** | Clears stored name and IP settings and returns communication parameters to default. Scope differs between devices [Unverified] |
| **Start / End Transaction** | Groups several Set operations so they are applied together [Unverified] optional and device-dependent |

### Example: Decoding a DCP Identify Response (Pseudo-Code)

```python
# Conceptual illustration. Real dissection should use a maintained library or Wireshark.
import struct

def parse_dcp_blocks(data):
    blocks = []
    pos = 0
    while pos + 4 <= len(data):
        option, suboption, length = struct.unpack(">BBH", data[pos:pos + 4])
        value = data[pos + 4:pos + 4 + length]
        blocks.append((option, suboption, value))
        pos += 4 + length
        if length % 2:      # blocks are padded to even length
            pos += 1
    return blocks

sample = bytes.fromhex("0202000d0069006f002d0073007400") # illustrative only
```

**Output (illustrative decoding of a name block)**

```plaintext
Option 2, Suboption 2 (NameOfStation): "io-station-01"
Option 1, Suboption 2 (IP parameter): 192.168.0.11 / 255.255.255.0 / 0.0.0.0
Option 2, Suboption 3 (Device ID): Vendor 0x002A, Device 0x0001
Option 2, Suboption 4 (Device Role): IO-Device
```

[Inference] The block layout above is simplified. The block info field precedes data in most response blocks, and real parsing must consider it.

### Timing and Response Delay

For an Identify request, each device selects a delay in a range based on the Response Delay Factor. This spreads answers over time, so the number of responses per unit time stays manageable.

For a request with a Response Delay Factor $F$ in units of 10 ms, the response is delayed by a pseudo-random value $t_{d}$ with:

$$0 \le t_{d} < F \cdot 10\ ms$$

**Example:** $F = 20$ gives a maximum delay of $200\ ms$. A network scan with 100 devices spreads roughly 100 responses over 200 ms, on average one every 2 ms. The scanner should wait longer than this maximum before concluding that a scan is complete, and it typically repeats the Identify request a few times to collect late or lost responses [Inference].

### Security Considerations

- DCP has no authentication or encryption, so any station in the broadcast domain can rename or re-address a device, or reset it to factory state.
- A rogue Set can cause an AR to abort, since the controller can no longer find the device by name or reach its IP address.
- Mitigations include network segmentation, port security on switches, physical access control, and disabling or restricting DCP write access where the device offers this (for example a DCP read-only mode) [Unverified] availability depends on device and specification version.
- Follow defence-in-depth practice such as IEC 62443, and treat the automation network as a protected zone.
- DCP is not forwarded by routers, which limits exposure to the local broadcast domain, and firewalls should not pass Ethertype `0x8892` across zone boundaries.

### Troubleshooting

| Symptom | Probable cause | Action |
| --- | --- | --- |
| Device not found by scan | Different VLAN or subnet segment, switch blocking multicast, device not powered or not linked | Check connectivity, VLAN configuration, and multicast forwarding |
| Device found, but controller cannot connect | NameOfStation differs from project | Compare names, correct the name with DCP Set |
| Two devices with same name | Cloned configuration or repeated assignment | Rename one device, and verify uniqueness with an Identify All |
| IP address reverts after restart | Set was temporary, not permanent | Repeat Set with the permanent option, or let the controller assign the IP at each startup |
| Duplicate IP addresses | Manual assignment errors or DHCP conflict | Scan network, reassign addresses, and use a single assignment method |
| Name assignment rejected | Name contains invalid characters or resembles reserved patterns | Use a DNS-conformant lowercase name |
| Scan finds only some devices | Response delay collisions, lost frames, or scan ended too early | Repeat the scan and extend the timeout |
| Replacement device not named automatically | LLDP disabled, wrong physical port, topology not engineered | Verify wiring, LLDP, and topology in the project |

**Tools**

- **Wireshark** with the PROFINET dissector, filter `pn_dcp`, shows Identify, Get, and Set frames and their blocks.
- **Engineering tools** offer a network scan ("accessible devices") that uses Identify All.
- **Vendor utilities** and open-source tools implement DCP for scanning and naming.

**Behaviour may vary** by device firmware, engineering tool, and specification edition. Consult the device manual and PI documents.

### Common Pitfalls

- **Assuming DCP crosses routers:** DCP works only inside one Layer 2 domain, so scanning from a different subnet fails.
- **Using upper-case or special characters** in NameOfStation and then wondering why the controller does not find the device.
- **Confusing NameOfStation with the GSDML device name:** the GSDML `DNS_CompatibleName` is only a proposed default.
- **Relying on temporary Set** for names or addresses that must survive a power cycle.
- **Managed switches filtering multicast** and hiding devices from Identify All.
- **Forgetting security:** leaving DCP write access open on a network reachable from IT or remote access zones.

### Conclusion

DCP is the foundation of PROFINET device commissioning. It lets engineering tools and controllers discover devices, read their identity, assign the NameOfStation, and set IP parameters, all at Layer 2 and before any IP connectivity exists. Together with LLDP for neighbourhood detection, it enables topology-based device replacement and fast startup. Its lack of authentication makes network segmentation and access control essential in production plants.

**Related Topics**

- LLDP and topology detection in PROFINET
- NameOfStation rules and naming conventions
- DCE/RPC connection establishment (Connect, Control, Release)
- Topology-based device replacement and alias names
- PROFINET security concept and IEC 62443 zones
- Wireshark analysis of DCP traffic
- DHCP usage in PROFINET networks
- GSDML file and DNS-compatible names