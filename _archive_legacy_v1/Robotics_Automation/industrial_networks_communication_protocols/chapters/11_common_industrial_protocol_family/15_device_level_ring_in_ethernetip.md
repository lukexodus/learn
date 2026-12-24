## Device Level Ring


### Introduction

Device Level Ring (DLR) is an ODVA-defined Layer 2 protocol that lets EtherNet/IP end devices with embedded two-port switches be wired in a ring topology while providing single-fault tolerance. In normal operation the ring behaves logically as a line: one node, the **active ring supervisor**, blocks traffic on one of its ports so no loop exists. When a cable or node fails, the supervisor detects it, unblocks the port, and the ring becomes a line again, restoring communication typically within a few milliseconds to tens of milliseconds, depending on ring size and device implementation.

**Refresher: EtherNet/IP embedded switch technology.** Many EtherNet/IP devices (I/O blocks, drives, HMIs) contain a small two-port Ethernet switch, letting them be daisy-chained without external switches. A plain daisy chain has no redundancy, because a single break isolates every downstream device.

**Refresher: Layer 2 loops.** Frames circulating in a switched loop are re-forwarded indefinitely, causing broadcast storms. Protocols such as STP/RSTP prevent this by blocking a port. DLR uses a similar principle with a purpose-built, faster mechanism.

### Key Points

- DLR is a **single-ring, single-fault-tolerant** protocol; a second simultaneous fault can partition the ring
- Two roles exist: **ring supervisor** (active and backup) and **ring nodes**
- The active supervisor **blocks one of its ring ports** for normal traffic while still passing DLR protocol frames
- Fault detection uses **Beacon frames** sent from both supervisor ports, plus **Announce frames** and **link-status notification** by ring nodes
- DLR frames use a dedicated EtherType (**0x80E1**) and multicast destination MAC addresses
- Recovery time depends on ring size, beacon interval, and timeout; figures around 3 ms for small rings are commonly quoted with default settings, but should be confirmed per device [Inference: figures vary by vendor and configuration]
- Rings are managed through the **DLR Object (Class 0x47)**
- DLR rings connect to the rest of the network through **redundant gateways** or a switch, which requires additional design

### Architecture

```mermaid
flowchart LR
    SUP["Ring Supervisor - Port 1 forwarding, Port 2 blocked"]
    N1["Ring Node 1"]
    N2["Ring Node 2"]
    N3["Ring Node 3"]
    SUP -- "Port 1" --> N1
    N1 --> N2
    N2 --> N3
    N3 -. "Port 2 - blocked for data, passes DLR frames" .-> SUP
```

| Role | Description |
| --- | --- |
| Active Ring Supervisor | Sends beacons, blocks one port during normal operation, detects faults, and reconfigures the ring |
| Backup Ring Supervisor | Monitors beacons; takes over if the active supervisor fails (highest precedence wins election) |
| Ring Node | Forwards frames between its two ports, reports link faults, and follows the supervisor's state |
| Redundant Gateway | Optional device connecting the ring to an upstream network with redundancy |

A ring must have at least one supervisor-capable device configured as supervisor. Standard ring nodes cannot supervise unless they implement the supervisor function.

### Ring States

| State | Meaning | Supervisor Port Behavior |
| --- | --- | --- |
| Normal (ring intact) | Beacons circulate around the ring | One port blocked for data; the other forwards |
| Fault (ring broken) | Link or node failure detected | Both ports forwarding; network is a line |
| Rapid fault/restore | Transitional handling after detection | Supervisor flushes forwarding tables |

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> Fault: Beacon timeout or link-status frame
    Fault --> Normal: Beacons return on both ports
    Fault --> Fault: Additional faults - ring partitioned
```

### DLR Frame Types

DLR protocol frames use EtherType **0x80E1** and are exchanged between nodes.

| Frame | Sender | Purpose |
| --- | --- | --- |
| Beacon | Active supervisor, from both ring ports | Continuous supervision of ring integrity; carries ring state, precedence, and timing |
| Announce | Active supervisor | Communicates ring state after a fault or restoration |
| Neighbor_Check_Request / Response | Ring nodes | Verify neighbor connectivity after link changes |
| Sign_On | Supervisor | Collects a list of ring participants |
| Link_Status / Neighbor_Status | Ring node | Reports a link failure immediately, accelerating detection |
| Locate_Fault | Supervisor | Assists in identifying where the ring is broken |

Ring nodes forward Beacon frames at the hardware level, without CPU involvement, which keeps latency low.

### Fault Detection and Recovery

DLR uses two detection mechanisms working in parallel:

1. **Beacon timeout.** The supervisor sends beacons out both ports every **beacon interval**. If beacons from one direction stop arriving at the supervisor's opposite port for the **beacon timeout**, the ring is considered broken.
2. **Link-status notification.** A node that detects link loss on one of its ports immediately sends a link-status frame to the supervisor, allowing faster reaction than waiting for a timeout.

Upon fault detection the supervisor:

1. Unblocks its previously blocked port.
2. Sends an Announce frame (and a flush request) so nodes clear stale MAC address tables.
3. Continues sending beacons to detect restoration.

$$T_{recovery} \approx T_{detect} + T_{reconfigure} + T_{flush}$$

Where $T_{detect}$ is bounded by the beacon timeout (or shorter with link-status frames), $T_{reconfigure}$ is the supervisor's port change, and $T_{flush}$ is the time for nodes to relearn MAC addresses.

**Configurable parameters** (DLR Object attributes):

| Parameter | Typical Default | Effect |
| --- | --- | --- |
| Beacon Interval | 400 µs | How often beacons are sent |
| Beacon Timeout | 1960 µs | Time without beacons before declaring a fault |
| Beacon Precedence | 0 to 255 | Election priority among supervisors (higher wins) |
| DLR VLAN ID | 0 | VLAN tagging for DLR frames (0 = untagged) |

Default values are commonly cited in ODVA material but can differ across implementations and specification editions [Unverified: confirm against the current Volume 2 and device manuals].

**Worked example.** With a beacon timeout of 1.96 ms and a supervisor reconfiguration plus flush time under 1 ms, worst-case recovery is around 3 ms, far below typical I/O connection timeouts (for example, an RPI of 10 ms with a multiplier of 4 gives a 40 ms watchdog). Larger rings, slow adapters, or aggressive RPIs shift this margin.

### Supervisor Election

Multiple supervisors may exist for redundancy. Election works as follows:

| Rule | Description |
| --- | --- |
| Precedence | The supervisor with the highest configured precedence becomes active |
| Tie-break | If precedences match, the supervisor with the higher MAC address wins |
| Backup behavior | Backup supervisors do not block ports and stay silent until the active supervisor's beacons stop |

Take care that only the active supervisor blocks a port. A ring with no supervisor has no loop protection and may storm if closed; a ring closed while configured with a supervisor that is not yet active can also loop briefly [Inference: transient behavior depends on device firmware].

### Ring Nodes: Requirements

A DLR-capable node must:

- Contain an embedded two-port switch with hardware forwarding of DLR frames
- Recognize EtherType 0x80E1 and beacon multicast MAC addresses
- Detect link changes and generate link-status frames
- Implement the DLR Object with the appropriate attributes
- Age or flush its MAC table on supervisor command

| Node Type | Ring Support |
| --- | --- |
| Beacon-based node | Reacts to beacons, forwards them in hardware; standard ring node |
| Announce-based node | Uses announce frames for state; older or simplified nodes |
| Supervisor-capable node | Adds beacon generation and port blocking |

Devices without a DLR implementation must not be placed inside a ring, because they may forward or block frames incorrectly.

### Topologies

| Topology | Description | Redundancy |
| --- | --- | --- |
| Linear | Devices daisy-chained, no return path | None |
| Star | Devices connected to a switch | Depends on the switch and uplinks |
| Single ring (DLR) | Devices chained back to the supervisor | Single-fault tolerant |
| Ring of rings via redundant gateways | Multiple DLR rings joined to a backbone | Ring-level plus gateway redundancy |
| Ring plus linear/star branches | Trunk ring with line or star segments | Ring portion only; branches are single points of failure |

```mermaid
flowchart TB
    subgraph BACKBONE["Backbone - Managed Switches"]
        SWA["Switch A"]
        SWB["Switch B"]
    end
    subgraph RING["DLR Ring"]
        GA["Redundant Gateway A"]
        GB["Redundant Gateway B"]
        R1["Node 1"]
        R2["Node 2"]
        R3["Node 3"]
        GA --> R1 --> R2 --> R3 --> GB
    end
    SWA --- GA
    SWB --- GB
    SWA --- SWB
```

### Redundant Gateways

A DLR ring can attach to a wider network through a **redundant gateway** pair: two gateway devices (often managed switches supporting the DLR gateway function) connect the ring to the upstream network, one active at a time.

| Function | Description |
| --- | --- |
| Uplink redundancy | If the active gateway or its uplink fails, the standby takes over |
| Loop prevention | Gateways coordinate so the ring and the upstream network do not form a bridged loop |
| Coordination | Gateways exchange advertisement frames; the standby activates when advertisements stop |

Without gateways, a single uplink switch remains a single point of failure for the entire ring's connection to the controller.

### DLR Object (Class 0x47)

The DLR Object exposes ring configuration and status through CIP.

| Attribute | Name | Description |
| --- | --- | --- |
| 1 | Network Topology | 0 = linear, 1 = ring |
| 2 | Network Status | Normal, ring fault, unexpected loop, partial fault, rapid fault/restore |
| 3 | Ring Supervisor Status | Backup, active, normal node, non-DLR topology |
| 4 | Ring Supervisor Config | Enable, precedence, beacon interval, beacon timeout, VLAN ID |
| 5 | Ring Faults Count | Number of faults since power-up or reset |
| 6 | Last Active Node on Port 1 | IP and MAC address of the closest active node |
| 7 | Last Active Node on Port 2 | Same, for Port 2 |
| 8 | Ring Participants Count | Number of devices in the ring |
| 9 | Ring Participants List | IP and MAC of each participant |
| 10 | Active Supervisor Address | IP and MAC of the current active supervisor |
| 11 | Active Supervisor Precedence | Precedence of the active supervisor |
| 12 | Capability Flags | Announce-based or beacon-based, supervisor capable, redundant gateway capable, and others |

Attribute numbering follows the commonly published layout; verify against the current ODVA specification and the device's EDS or manual [Inference: numbering and available attributes can vary by edition and vendor].

### Example

**Example: Reading DLR status with pycomm3**

The following reads the network status and topology attributes from a DLR-capable device using explicit messaging.

```python
from pycomm3 import CIPDriver, Services

DLR_CLASS = 0x47

NETWORK_STATUS = {
    0: "Normal",
    1: "Ring fault",
    2: "Unexpected loop detected",
    3: "Partial network fault",
    4: "Rapid fault/restore cycle",
}
TOPOLOGY = {0: "Linear", 1: "Ring"}

def read_attr(drv, attr):
    r = drv.generic_message(
        service=Services.get_attribute_single,
        class_code=DLR_CLASS,
        instance=1,
        attribute=attr,
        connected=False,
        unconnected_send=False,
        route_path=False,
        data_type=None,
    )
    if r.error:
        raise RuntimeError(r.error)
    return r.value

with CIPDriver("192.168.1.20") as drv:
    topo = read_attr(drv, 1)[0]
    status = read_attr(drv, 2)[0]
    print("Topology:", TOPOLOGY.get(topo, topo))
    print("Network status:", NETWORK_STATUS.get(status, status))
```

**Output**

```plaintext
Topology: Ring
Network status: Normal
```

Output is illustrative. Decoding depends on the return type handling in the library version, and the meaning of status values should be confirmed against the specification for the device in question.

**Example: Detecting DLR beacon traffic with Scapy**

```python
from scapy.all import sniff, Ether

def show(pkt):
    if pkt.haslayer(Ether) and pkt[Ether].type == 0x80E1:
        print(f"DLR frame src={pkt[Ether].src} dst={pkt[Ether].dst} len={len(pkt)}")

sniff(iface="eth0", prn=show, store=False, count=10, lfilter=lambda p: p.haslayer(Ether) and p[Ether].type == 0x80E1)
```

**Output**

```plaintext
DLR frame src=00:1d:9c:aa:bb:01 dst=01:21:6c:00:00:01 len=60
DLR frame src=00:1d:9c:aa:bb:01 dst=01:21:6c:00:00:01 len=60
```

The destination `01:21:6C:00:00:01` is the beacon multicast address as commonly documented; verify against the current specification [Unverified]. Capturing on a normal NIC may not see frames if the NIC or switch filters unknown EtherTypes.

### Design and Commissioning Guidance

| Practice | Rationale |
| --- | --- |
| Configure at least one supervisor, preferably two with different precedences | Removes the supervisor as a single point of failure |
| Keep all ring devices DLR-capable | Non-DLR devices can break loop prevention |
| Complete ring wiring last | Prevents temporary loops during commissioning |
| Use redundant gateways to the backbone | Avoids an uplink single point of failure |
| Limit ring size to the vendor's recommended maximum (commonly up to 50 nodes) | Recovery time grows with node count [Inference: limit is vendor- and edition-dependent] |
| Keep DLR frames unfiltered on intermediate switches | Ring switches must forward beacons |
| Test by pulling a cable during operation | Verifies recovery time against I/O timeouts |
| Monitor Ring Faults Count and Network Status | Detects marginal cabling before it causes an outage |
| Tune RPIs and timeout multipliers to exceed recovery time | Prevents connection drops during reconfiguration |

$$T_{recovery} < \text{API} \times \text{Multiplier}$$

This inequality summarizes the requirement that ring recovery finishes before any I/O connection watchdog expires, with margin for jitter.

### Comparison with Other Redundancy Mechanisms

| Mechanism | Scope | Recovery Time | Topology | Notes |
| --- | --- | --- | --- | --- |
| DLR | Device level, single ring | Milliseconds | Ring | Requires embedded-switch devices with DLR support |
| RSTP (IEEE 802.1D-2004) | Switch level | Typically hundreds of ms to seconds | Any meshed | Widely supported; slower [Inference: depends on topology and tuning] |
| MRP (IEC 62439-2) | Ring | Tens of ms | Ring | Common in PROFINET networks |
| PRP (IEC 62439-3) | Two parallel LANs | Zero | Dual network | Requires dual-attached nodes |
| HSR (IEC 62439-3) | Ring, frames duplicated | Zero | Ring | Used in substation automation |

### Troubleshooting

| Symptom | Probable Cause | Remedy |
| --- | --- | --- |
| Broadcast storm when the ring is closed | No active supervisor, or a non-DLR device in the ring | Enable a supervisor; replace or remove the device |
| Ring Network Status shows "Ring fault" | Cable break, connector fault, or a powered-off node | Use Locate_Fault or Last Active Node attributes to find the break |
| "Unexpected loop detected" | Second connection outside the ring, or misconfigured gateways | Check for extra links and gateway configuration |
| Frequent "Rapid fault/restore" | Intermittent link, bad cable or SFP | Replace cabling; inspect connectors |
| I/O connections drop when a cable is pulled | Recovery time exceeds watchdog | Raise multiplier or RPI; review supervisor settings |
| Two active supervisors | Same precedence and misconfiguration | Assign distinct precedences |
| Devices in the ring cannot be reached after recovery | Stale MAC tables | Verify nodes flush on the supervisor's command |
| Ring not recognized as a ring | Beacons blocked by a non-participating switch | Remove or replace the intermediate device |

Wireshark filter: `dlr` shows DLR frames, and filtering on `eth.type == 0x80e1` captures the same traffic. Dissector field names can vary by Wireshark version.

### Security and Reliability Considerations

- DLR frames are **unauthenticated**; a rogue device on the ring could send beacons or supervisor frames to disrupt ring state, so physical access control and port security are relevant
- A rogue supervisor with a higher precedence can take over ring control and cause outages, so restrict which devices are configured as supervisors
- DLR provides no protection against a **second fault**, so monitor and repair after the first fault occurs
- Fault tolerance covers link and node failures inside the ring, not failures in the uplink; use redundant gateways where the uplink is critical
- Keep supervisor configuration and precedence documented and change-controlled

### Conclusion

Device Level Ring provides low-cost, fast, single-fault-tolerant redundancy for EtherNet/IP devices with embedded switches. A supervisor blocks one ring port during normal operation, monitors ring health with beacons and link-status frames, and unblocks the port on a fault, keeping recovery within milliseconds and typically below I/O connection timeouts. Successful deployment depends on correct supervisor configuration, exclusive use of DLR-capable nodes, redundant gateways to the backbone, and testing of recovery time against connection timing.

### Related Topics

- DLR Object attributes and CIP-based ring monitoring
- Redundant gateway configuration and behavior
- Beacon-based versus announce-based DLR implementations
- Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR)
- RSTP and MRP ring redundancy compared to DLR
- Requested Packet Interval and Connection Timeout Multiplier tuning for redundant networks
- IGMP snooping behavior during ring reconfiguration
- Embedded switch technology in EtherNet/IP devices
- Network diagnostics with Wireshark and CIP diagnostic objects
- Cabling, connectors, and physical layer considerations for industrial rings