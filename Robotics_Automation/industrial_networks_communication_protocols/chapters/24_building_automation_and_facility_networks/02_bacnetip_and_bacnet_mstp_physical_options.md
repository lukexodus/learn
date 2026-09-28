## BACnet/IP and BACnet MS/TP Physical Options

### Overview

BACnet's application layer is deliberately decoupled from its data link and physical layer, allowing the same object-oriented services (ReadProperty, WriteProperty, COV, alarming) to run over multiple underlying network technologies. **BACnet/IP** and **BACnet MS/TP** are the two most widely deployed physical/data-link options in current building automation practice, each suited to a different tier of the network hierarchy: BACnet/IP for high-bandwidth backbone and supervisory-level communication, MS/TP for cost-sensitive field-level controller networks.

### BACnet MS/TP: Master-Slave/Token-Passing

**Key Points**

- MS/TP operates over **RS-485** differential serial wiring, typically at baud rates from 9600 bps up to 115200 bps (76800 bps is a common practical default in many installations), using a twisted-pair, multi-drop bus topology
- Devices are classified as **Master** nodes (which can initiate communication and participate in token passing) or **Slave** nodes (which can only respond to a master's request and never hold the token) — most modern field controllers implement master functionality, with pure slave devices being comparatively rare in current practice
- Access to the bus is arbitrated via a **token-passing** scheme: only the node currently holding the token may initiate a transaction, and the token is passed sequentially around the logical ring of master nodes based on each node's configured MAC address, ensuring collision-free, deterministic bus access without CSMA-style contention

### MS/TP Token Passing Mechanics

```mermaid
sequenceDiagram
    participant NodeA as Master Node (MAC 3)
    participant NodeB as Master Node (MAC 7)
    participant NodeC as Master Node (MAC 12)
    NodeA->>NodeA: Holds token, performs pending transactions
    NodeA->>NodeB: Pass Token (to Next Station)
    NodeB->>NodeB: Holds token, performs pending transactions (or passes immediately if none)
    NodeB->>NodeC: Pass Token
    NodeC->>NodeC: Holds token, performs pending transactions
    NodeC->>NodeA: Pass Token (wraps back to lowest active MAC)
```

**Key Points**

- Each master node maintains a **Next_Station** value, tracking the MAC address of the next node it believes holds a valid position in the token ring; nodes periodically poll for new masters joining the network within a defined address range to keep the ring current as devices are added or removed
- **Max_Master** and **Max_Info_Frames** are key configuration parameters: Max_Master bounds the highest MAC address the token-passing algorithm will search when polling for new stations (a smaller value reduces token-rotation search overhead on networks that will never grow beyond a known device count), and Max_Info_Frames limits how many data frames a node may send during a single token holding period before it must pass the token onward, preventing any one node from monopolizing bus time
- [Inference] Poor tuning of these parameters — particularly leaving Max_Master unnecessarily high on a small, fixed network — is a commonly cited cause of degraded MS/TP network responsiveness in field troubleshooting, since the token-passing algorithm spends more time searching for nonexistent stations in the unused address range

### MS/TP Physical Wiring Considerations

**Key Points**

- Standard practice specifies a daisy-chained (not star-wired) RS-485 topology with termination resistors (typically 120 ohm) installed only at the two physical ends of the trunk, mirroring general RS-485 best practice to avoid signal reflections that degrade communication reliability
- Typical maximum segment length is commonly cited around 1200 meters (4000 feet) at lower baud rates, with practical achievable distance decreasing at higher baud rates and depending on cable quality, shielding, and installed EMI conditions — actual limits should be verified against the specific controller manufacturer's documentation and applicable cable specifications
- A shared reference/common conductor alongside the two RS-485 differential signal wires is standard practice to maintain a common ground reference across all nodes, reducing susceptibility to common-mode voltage differences across a long field wiring run
- Star topologies, stub lengths beyond a few feet, and mid-span termination are widely cited causes of intermittent communication failures on MS/TP segments, given RS-485's sensitivity to impedance discontinuities

### BACnet/IP: Encapsulation over UDP/IP

**Key Points**

- BACnet/IP encapsulates the BACnet Network Layer PDU inside a UDP datagram (conventionally on port 47808, i.e., 0xBAC0 in hex — a frequently cited mnemonic for the standard port assignment), riding atop standard Ethernet/IP infrastructure rather than requiring dedicated field wiring
- This allows BACnet/IP devices to use standard structured cabling, switches, and (where appropriate network segmentation is in place) existing IT network infrastructure, in contrast to MS/TP's dedicated RS-485 field wiring requirement
- Because BACnet/IP relies on UDP broadcasts for key services (Who-Is/I-Am discovery, unconfirmed COV notifications in some configurations), and standard IP routers do not forward broadcast traffic across subnet boundaries, multi-subnet BACnet/IP deployments require additional architectural elements to preserve full network-wide visibility

### BACnet Broadcast Management Device (BBMD)

```mermaid
flowchart LR
    subgraph SubnetA["IP Subnet A"]
        DevA1[Device A1]
        DevA2[Device A2]
        BBMD_A[BBMD A]
    end
    subgraph SubnetB["IP Subnet B"]
        DevB1[Device B1]
        BBMD_B[BBMD B]
    end
    DevA1 -->|Local Broadcast| BBMD_A
    BBMD_A <-->|BDT: Unicast Tunnel| BBMD_B
    BBMD_B -->|Re-broadcast Locally| DevB1
```

**Key Points**

- A **BBMD (BACnet Broadcast Management Device)** captures local broadcast traffic on its own IP subnet and forwards it as a unicast message to peer BBMDs on other subnets (per a configured **Broadcast Distribution Table, BDT**), where each receiving BBMD re-broadcasts the message locally — effectively simulating a single flat broadcast domain across multiple routed IP subnets
- Every BBMD must maintain a consistent BDT listing all peer BBMDs in the network for broadcast distribution to function correctly network-wide; a misconfigured or incomplete BDT is a common cause of devices being "invisible" to discovery from certain subnets while remaining reachable from others
- **Foreign Device Registration (FDR)** is a related mechanism allowing a BACnet/IP device on a subnet without its own BBMD (or a device needing broadcast visibility despite being outside the standard subnet structure, such as over a VPN) to register with a remote BBMD, which then treats that device as if it belonged to the BBMD's local broadcast domain for distribution purposes

### Comparative Characteristics

| Characteristic | BACnet/IP | BACnet MS/TP |
| --- | --- | --- |
| Physical Medium | Ethernet/IP (standard structured cabling) | RS-485 twisted pair |
| Typical Bandwidth | 100 Mbps+ (Ethernet-dependent) | 9600 bps – 115200 bps |
| Access Method | Standard IP/UDP (no bus arbitration needed) | Token-passing among masters |
| Typical Network Tier | Backbone, supervisory controllers | Field-level controllers (VAV, unit controllers) |
| Broadcast Handling | Requires BBMD across subnets | Native to shared RS-485 bus |
| Relative Device Cost | Higher (Ethernet PHY, IP stack) | Lower (simple UART/RS-485 transceiver) |
| Typical Segment Length | LAN-dependent (effectively unlimited via routing) | ~1200 m per segment (baud-dependent) |

**Key Points**

- [Inference] The cost differential between Ethernet and RS-485 physical interfaces is a primary reason MS/TP remains prevalent for high-volume, cost-sensitive field controllers (VAV boxes, individual zone/unit controllers) even as BACnet/IP dominates backbone and higher-level supervisory communication, rather than BACnet/IP fully displacing MS/TP at every network tier

### Bridging MS/TP and BACnet/IP: The Router Function

```mermaid
flowchart TB
    subgraph MSTP["MS/TP Field Segment (Network Number 101)"]
        VAV1[VAV Controller 1]
        VAV2[VAV Controller 2]
    end
    Router[BACnet Router]
    subgraph IPBackbone["BACnet/IP Backbone (Network Number 1)"]
        SUP[Supervisory Controller]
        WS[Workstation/BAS Front End]
    end
    VAV1 --- Router
    VAV2 --- Router
    Router --- SUP
    Router --- WS
```

**Key Points**

- A **BACnet Router** forwards Network-Layer PDUs between an MS/TP segment and a BACnet/IP (or other) segment, each assigned a distinct **Network Number**; combined with each device's MAC address, this forms the full BACnet network-layer address used to route messages correctly across the mixed-media topology
- Routers typically also perform some degree of traffic filtering/segmentation, and many implementations combine router functionality with a BBMD in a single physical device, since a facility's MS/TP-to-IP gateway point is often also the natural point for managing broadcast distribution to the rest of the IP backbone
- Correct Network Number assignment across the facility (ensuring no two physically distinct segments share the same Network Number, and that routers are configured with accurate routing table information) is a standard commissioning task, with misconfiguration being a common source of message routing failures or duplicate-network warnings in multi-segment installations

### Practical Deployment Pattern



```
[VAV Controllers - MS/TP, RS-485] 
|
   [MS/TP Trunk 1] --- [Router/BBMD 1] ---+
|
   [MS/TP Trunk 2] --- [Router/BBMD 2] ---+--- [IP Backbone Switch] --- [Supervisory Controllers]
|                                    |
   [MS/TP Trunk 3] --- [Router/BBMD 3] ---+                          [BAS Workstation / Head-End]
```

**Key Points**

- This layered pattern — multiple MS/TP trunks, each terminating at a router/BBMD device, feeding a shared IP backbone — is a widely used reference architecture in mid-to-large commercial building BAS deployments, balancing MS/TP's field-level cost efficiency against BACnet/IP's backbone-level bandwidth and standard IT-infrastructure compatibility
- Segmenting MS/TP trunks by floor or mechanical zone (rather than running one very long trunk across an entire facility) is common practice, both for practical wiring reasons and to limit the token-rotation time and fault domain of any single RS-485 segment

### Related Topics

- BACnet Broadcast Distribution Table (BDT) Configuration and Foreign Device Registration
- BACnet/SC as a Secure Alternative Data Link Option
- RS-485 Physical Layer Best Practices and Troubleshooting
- BACnet Network Number and Router Commissioning Procedures
- BACnet/IP Network Segmentation for BAS Cybersecurity
- MS/TP Token Ring Performance Tuning (Max_Master, Max_Info_Frames)