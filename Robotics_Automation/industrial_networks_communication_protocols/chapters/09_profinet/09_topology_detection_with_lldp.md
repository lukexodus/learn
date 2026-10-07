## Topology Detection with LLDP

### Overview

The **Link Layer Discovery Protocol (LLDP)**, defined in IEEE 802.1AB, lets each Ethernet station announce its identity and port information to its directly connected neighbours. PROFINET uses LLDP, extended with PROFINET-specific organisationally specific TLVs, to learn which device port is cabled to which neighbour port. From this information engineering tools and controllers can build a topology view, compare it with the engineered topology, and support **topology-based device replacement**. PROFINET's use of LLDP is defined in IEC 61158 and IEC 61784-2 (CPF 3) and maintained by PROFIBUS & PROFINET International (PI).

**Key Points**

- LLDP operates on Layer 2 with Ethertype `0x88CC` and is **link-local**: frames are sent to a reserved multicast address and are never forwarded by bridges.
- Every PROFINET IO-Device and every port of a device runs its own LLDP agent, because each port has its own neighbour.
- LLDP conveys **who** the neighbour is (Chassis ID), **which port** (Port ID), and **how long** the information is valid (TTL).
- PROFINET adds TLVs for **line delay**, **port status**, **MRP** information, **PTCP** status, and **chassis MAC**.
- LLDP support is mandatory in devices of **Conformance Class B** and above.
- LLDP has no authentication, so the data should be treated as informational and not as a security control.

### Role in PROFINET

| Function | How LLDP contributes |
| --- | --- |
| **Topology discovery** | Each port reports its peer, allowing a complete neighbour graph to be assembled |
| **Topology comparison** | The controller compares real neighbours with the engineered port interconnections |
| **Topology-based device replacement** | A replacement device is identified by the neighbour and port it is attached to |
| **Cable length and delay data** | Line delay values feed IRT schedule verification and PTCP |
| **Diagnostics** | Missing or mismatching neighbours produce diagnosis and alarms |

```mermaid
flowchart LR
    C[IO-Controller port 1] --- D1A[Device A port 1]
    D1A --- D1B[Device A port 2]
    D1B --- D2A[Device B port 1]
    D2A --- D2B[Device B port 2]
    D2B --- D3A[Device C port 1]
    Note1[Each cable segment: both ends send LLDP and learn the peer]
```

### LLDP Frame Structure

An LLDP frame is a standard Ethernet frame carrying a sequence of **Type-Length-Value (TLV)** elements.

| Field | Size | Description |
| --- | --- | --- |
| Destination MAC | 6 bytes | `01:80:C2:00:00:0E` (nearest-bridge group address), not forwarded by bridges |
| Source MAC | 6 bytes | MAC address of the sending port |
| Ethertype | 2 bytes | `0x88CC` |
| LLDPDU | Variable | Ordered list of TLVs |

Each TLV starts with a 16-bit header:

| Field | Size |
| --- | --- |
| TLV Type | 7 bits |
| TLV Length | 9 bits |
| TLV Value | 0 to 511 bytes |

#### Mandatory TLVs

| TLV | Type | Content |
| --- | --- | --- |
| **Chassis ID** | 1 | Identifies the device. PROFINET uses the NameOfStation (subtype "locally assigned") |
| **Port ID** | 2 | Identifies the sending port. PROFINET uses a name such as `port-001` (subtype "locally assigned") |
| **Time To Live (TTL)** | 3 | Validity of the information in seconds |
| **End of LLDPDU** | 0 | Terminates the frame |

#### Optional Standard TLVs

| TLV | Type | Use in PROFINET |
| --- | --- | --- |
| Port Description | 4 | Human-readable port label |
| System Name | 5 | Device name |
| System Description | 6 | Device description text |
| System Capabilities | 7 | For example bridge or station capabilities |
| Management Address | 8 | IP address for management access |
| Organisationally Specific | 127 | Carries PROFINET and IEEE 802.3 extensions |

#### PROFINET Organisationally Specific TLVs

PROFINET TLVs use the PI organisationally unique identifier (OUI `00:0E:CF`) and a subtype.

| Subtype | Name | Content |
| --- | --- | --- |
| 1 | **LLDP_PNIO_DELAY** | Port delays: RX and TX delay values (local and remote), line delay, and cable delay |
| 2 | **LLDP_PNIO_PORTSTATUS** | RTClass2 port status and RTClass3 port status, and related flags |
| 3 | **LLDP_PNIO_ALIAS** | Alias name of the port [Unverified] usage varies between editions |
| 4 | **LLDP_PNIO_MRPPORTSTATUS** | MRP domain UUID and MRP port status |
| 5 | **LLDP_PNIO_CHASSIS_MAC** | MAC address of the chassis |
| 6 | **LLDP_PNIO_PTCPSTATUS** | PTCP master source MAC, domain UUID, IRData UUID, and PTCP timing information |

[Unverified] Subtype numbers and field layouts should be confirmed against the specification edition in use, and can be checked with the Wireshark PROFINET dissector.

The device also usually sends IEEE 802.3 organisationally specific TLVs (OUI `00:12:0F`), such as MAC/PHY configuration and status (auto-negotiation, speed, duplex) and maximum frame size.

### Frame Transmission Behaviour

LLDP transmission is governed by timers defined in IEEE 802.1AB.

| Parameter | Meaning | Typical PROFINET value |
| --- | --- | --- |
| **Message TX Interval** | Time between regular LLDP frames | 5 s in many PROFINET devices [Unverified] |
| **Message TX Hold Multiplier** | Multiplier used to compute TTL | Device specific |
| **Fast transmission** | Short burst of frames after a link comes up | Enabled at link-up |
| **Reinit delay** | Minimum delay before reinitialising after disable | Standard default |

The TTL carried in each frame is:

$$TTL = \text{TxInterval} \cdot \text{HoldMultiplier}$$

**Example:** with a transmit interval of $5\ s$ and a hold multiplier of $4$, the TTL is:

$$TTL = 5 \cdot 4 = 20\ s$$

A receiver deletes stored neighbour data when the TTL expires without a refresh, or immediately when it receives a frame with $TTL = 0$ (sent when a port shuts down). PROFINET devices additionally transmit an LLDP frame **at link-up**, so a neighbour is learned quickly and does not have to wait for the next regular interval.

### Neighbour Information Model

Each port maintains a small **remote table** with the last data received from its peer.

| Stored item | Source TLV |
| --- | --- |
| Peer chassis identifier (NameOfStation) | Chassis ID |
| Peer port identifier | Port ID |
| Peer MAC address of chassis | LLDP_PNIO_CHASSIS_MAC |
| Peer delay values | LLDP_PNIO_DELAY |
| Peer port state | LLDP_PNIO_PORTSTATUS |
| Peer PTCP and MRP status | LLDP_PNIO_PTCPSTATUS, LLDP_PNIO_MRPPORTSTATUS |
| Expiry time | TTL |

This information is exposed through the **port submodules** (subslot `0x8001`, `0x8002`, and so on) as standard records, and through the **LLDP MIB** via SNMP. A controller, supervisor, or network management system reads it from every device and assembles the network graph.

### Building the Topology Graph

```mermaid
flowchart TD
    A[Read neighbour table of every device: record data or SNMP] --> B[For each local port: peer chassis ID and peer port ID]
    B --> C[Create an edge between local port and peer port]
    C --> D[Verify both ends agree: A.port2 sees B.port1 and B.port1 sees A.port2]
    D --> E[Merge edges into a graph]
    E --> F[Compare with engineered topology]
```

**Example: reconstructing edges**

```python
# Conceptual illustration only. Data would come from record reads or SNMP.
neighbours = {
    ("plc-01", "port-001"): ("io-01", "port-001"),
    ("io-01", "port-001"): ("plc-01", "port-001"),
    ("io-01", "port-002"): ("drive-01", "port-001"),
    ("drive-01", "port-001"): ("io-01", "port-002"),
}

edges = set()
for local, peer in neighbours.items():
    if neighbours.get(peer) == local:          # both ends agree
        edges.add(frozenset((local, peer)))

for edge in sorted(edges, key=lambda e: sorted(e)):
    a, b = sorted(edge)
    print(f"{a[0]}:{a[1]} <-> {b[0]}:{b[1]}")
```

**Output**

```plaintext
io-01:port-001 <-> plc-01:port-001
drive-01:port-001 <-> io-01:port-002
```

Requiring both ends to agree filters out stale entries, for example after a cable was moved and only one side has updated its table.

### Topology Comparison

The engineering project contains the intended **port interconnections**. At startup and at runtime, the controller compares the real neighbours with them.

| Result | Meaning | Typical consequence |
| --- | --- | --- |
| **Match** | Real peer equals engineered peer | Normal operation |
| **Peer mismatch** | A different device or port is connected | Diagnosis, and in IRT (RT_CLASS_3) the AR may fail |
| **Peer missing** | No neighbour detected where one was engineered | Diagnosis alarm, possibly a cable or device fault |
| **Unexpected peer** | A neighbour exists where none was engineered | Informational or diagnosis, depending on configuration |

Topology mismatch is detected through the **peer identification** data in the port submodules, and it is reported by diagnosis entries against the port submodule. For RT_CLASS_3 IRT, matching topology is essential, because the communication schedule is computed from the engineered cabling.

### Topology-Based Device Replacement

LLDP enables a replaced device to be commissioned without an engineering tool or a stored configuration medium.

```mermaid
sequenceDiagram
    participant N as Neighbour device (named)
    participant R as Replacement device (no name)
    participant C as IO-Controller
    R->>N: LLDP (chassis ID: none or default, port ID)
    N->>R: LLDP (chassis ID: neighbour name, port ID)
    R->>R: Build alias name from neighbour chassis ID and port ID
    C->>R: DCP Identify (alias name of expected position)
    R-->>C: DCP Identify Response
    C->>R: DCP Set NameOfStation (from project)
    C->>R: DCP Set IP suite
    C->>R: RPC Connect
```

1. The controller knows the engineered neighbour and port for every device.
2. The replacement device has no NameOfStation and learns its neighbour through LLDP.
3. It forms an **alias name** from the neighbour's port ID and chassis ID, in the form `<port-id>.<chassis-id>`, for example `port-001.plc-01`.
4. The controller finds the unnamed device through the alias name that matches the engineered position, assigns the NameOfStation and IP address by DCP, and establishes the AR.

**Requirements**

- The replacement device and its neighbour both support LLDP (Conformance Class B or above).
- The engineered topology is loaded in the controller, and the cabling is restored to the original ports.
- The replacement device has factory settings, meaning no stored name.
- The controller is configured to support device replacement without exchangeable medium [Unverified] the setting name varies between engineering tools.

### Line Delay and Synchronisation Data

LLDP_PNIO_DELAY carries the delays needed for IRT planning and PTCP.

| Value | Meaning |
| --- | --- |
| **Port RX delay (local and remote)** | Delay between the cable connector and the internal reference point on reception |
| **Port TX delay (local and remote)** | Delay on transmission |
| **Line delay** | Propagation delay of the cable between the two ports |
| **Cable delay** | Delay portion attributed to the cable only |

The propagation delay of a copper cable is approximately determined by the signal velocity, commonly cited as around two thirds of the speed of light:

$$T_{cable} \approx \frac{L}{v}, \quad v \approx 2 \cdot 10^{8}\ \text{m/s}$$

**Example:** a $100\ m$ cable gives:

$$T_{cable} \approx \frac{100}{2 \cdot 10^{8}} = 500\ ns$$

This is a fraction of the interval budget of a $250\ \mu s$ IRT cycle but significant for the sub-microsecond synchronisation accuracy that PTCP aims for. [Inference] Measured line delay also includes PHY latency, so the total value differs from the pure cable figure.

### SNMP and the LLDP MIB

Network management systems can read the same neighbour information through SNMP.

| MIB | Content |
| --- | --- |
| **LLDP-MIB (IEEE 802.1AB)** | Local system data and the remote table (`lldpRemTable`) with chassis ID, port ID, and other TLV content |
| **LLDP-EXT-PNO-MIB** | PROFINET-specific extensions such as delays and port status [Unverified] naming varies |
| **IF-MIB and others** | Interface state and counters |

Conformance Class B and above requires SNMP support, so a management system can discover topology across PROFINET devices and standard switches without using PROFINET record services.

### Interaction with Other PROFINET Functions

| Function | Dependency on LLDP |
| --- | --- |
| **DCP alias names** | Built from LLDP neighbour data |
| **Topology-based replacement** | Requires LLDP at both ends of each link |
| **IRT planning and RT_CLASS_3** | Uses delays and peer identification to validate the schedule |
| **PTCP** | Uses line delay values and status |
| **MRP** | LLDP_PNIO_MRPPORTSTATUS provides ring port state information |
| **Diagnosis** | Peer mismatch and link change generate diagnosis entries |

### Standard Switches and LLDP

- LLDP frames use a destination address that bridges must not forward, so each link is discovered independently.
- A **managed switch** that supports LLDP appears as a node in the topology, and it can be a neighbour of PROFINET devices. Its ports are reported with the switch's own chassis and port identifiers.
- An **unmanaged switch** that does not implement LLDP is invisible in the topology. Some unmanaged switches forward the LLDP multicast address illegally, which can produce incorrect neighbour data [Inference] behaviour depends on the product.
- For topology-based replacement to work, the neighbours must be devices whose identifiers match the engineering data.

### Troubleshooting

| Symptom | Probable cause | Action |
| --- | --- | --- |
| No neighbour shown on a port | LLDP disabled, unmanaged switch or non-LLDP device on the link, link down | Check link state, LLDP settings, and neighbour capabilities |
| Topology mismatch diagnosis after commissioning | Wrong cabling, swapped ports | Compare real neighbours with the project and correct the wiring |
| Replacement device not named automatically | Neighbour lacks LLDP, wrong port used, or device not in factory state | Verify port, LLDP, and factory reset |
| Stale neighbour after cable change | TTL not yet expired and no link-down event handled | Wait for TTL expiry, or check that the peer sends TTL 0 on shutdown |
| Neighbour data inconsistent between the two ends | Non-compliant switch forwarding LLDP frames | Replace or reconfigure the switch |
| IRT AR fails at startup | Peer mismatch on an RT_CLASS_3 link | Match the physical topology to the engineered one |
| Wrong cable length reported | Delay values not measured or default values used | Check that PTCP delay measurement is active |

**Tools**

- **Wireshark** with the display filter `lldp` shows Chassis ID, Port ID, TTL, and PROFINET TLVs.
- **Engineering tool topology view** shows the real topology, the engineered topology, and their comparison.
- **SNMP browsers** read the LLDP MIB from devices and switches.

**Behaviour may vary** by device firmware, engineering tool, and specification edition. Consult the device manual and PI documents.

### Security Considerations

- LLDP frames are unauthenticated, and a rogue station can send forged neighbour information, which may confuse topology comparison or trigger a spurious alias name assignment.
- Physical access control and switch port security limit exposure, since LLDP frames only travel across a single link.
- Disable LLDP on ports that face untrusted networks, where the device allows it, keeping in mind that some PROFINET functions depend on it [Unverified] the options depend on the device.

### Common Pitfalls

- **Assuming unmanaged switches take part in topology detection:** they are transparent, or they may distort results.
- **Cabling that differs from the engineering project:** this is the most frequent reason for topology diagnosis and IRT startup failures.
- **Renaming devices without updating the project:** the Chassis ID is the NameOfStation, so a rename changes what neighbours see.
- **Replacing a device on a different port or next to a different neighbour:** topology-based naming then assigns the wrong or no name.
- **Testing replacement with a device that is not in factory state:** a stored name prevents alias-based discovery.
- **Ignoring the requirement that both ends agree:** one-sided entries indicate stale data or a faulty link.

### Conclusion

LLDP gives PROFINET a per-link, Layer 2 mechanism for learning who is connected to whom. Chassis and Port IDs identify the neighbour, and PROFINET-specific TLVs add delay, port status, MRP, and PTCP information. From these data, tools build and verify the network topology, controllers detect cabling deviations, IRT planning obtains the delay values it needs, and DCP can derive alias names that make tool-free device replacement possible. Because LLDP is unauthenticated and link-local, it should be combined with sound physical and network security practice.

**Related Topics**

- IEEE 802.1AB LLDP protocol details and TLV encoding
- DCP alias names and topology-based device replacement
- PTCP and line delay measurement
- Port and interface submodules and their records
- SNMP and the LLDP MIB
- MRP ring diagnostics and port status
- PROFINET IRT engineering and topology requirements
- Wireshark analysis of LLDP frames