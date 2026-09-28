## Hybrid Wired-Wireless Industrial Network Architectures


### Overview

Hybrid wired-wireless industrial architectures combine deterministic wired fieldbuses and Ethernet backbones with wireless segments (Wi-Fi, private cellular/5G, mesh radio, or low-power WAN) to extend connectivity to mobile assets, hard-to-wire locations, and rapidly reconfigurable production cells. The central engineering challenge is preserving the determinism, latency guarantees, and reliability of the wired core while accommodating the variable latency, jitter, and availability characteristics inherent to any wireless medium.

These architectures are increasingly common in discrete manufacturing (mobile robots, AGVs/AMVs), process industries (tank farms, remote wellheads), and brownfield retrofits where pulling new cable is cost-prohibitive.

### Reference Architecture Layers

```mermaid
flowchart TB
    subgraph L1["Field Level"]
        S1[Sensors/Actuators]
        AGV[Mobile Robots/AGVs]
    end
    subgraph L2["Wireless Access Layer"]
        WAP[Wi-Fi 6/6E Access Points]
        PC[Private 5G/LTE Small Cells]
        MESH[Industrial Mesh Radio]
    end
    subgraph L3["Wired Backbone"]
        SW[Industrial Ethernet Switches]
        RT[Deterministic Routers/TSN Bridges]
    end
    subgraph L4["Control and Supervisory"]
        PLC[PLC/DCS Controllers]
        SCADA[SCADA/MES]
    end
    S1 --> SW
    AGV -.wireless.-> WAP
    AGV -.wireless.-> PC
    WAP --> SW
    PC --> SW
    MESH --> SW
    SW --> RT
    RT --> PLC
    RT --> SCADA
```

**Key Points**

- The wired backbone typically carries the highest-determinism traffic (safety interlocks, motion control synchronization), while wireless segments carry supervisory, telemetry, or mobile-asset traffic with more latency tolerance
- Gateways at the wired/wireless boundary perform protocol translation (e.g., PROFINET to PROFINET-over-WLAN, or Modbus TCP over a cellular APN) and often enforce QoS marking or traffic shaping to protect the wired core from wireless-induced congestion
- Time-Sensitive Networking (TSN) bridges increasingly extend synchronized scheduling concepts toward wireless segments, though full end-to-end TSN over Wi-Fi/5G remains an active standardization area rather than a mature, universally deployed capability

### Common Topology Patterns

**1. Wireless Extension of a Wired Backbone**

A wired Ethernet ring or star backbone terminates at access points/gateways that bridge to Wi-Fi or private cellular for mobile or hard-to-wire endpoints. This is the most common retrofit pattern.

**2. Wireless Redundant Path**

Wireless serves as a failover path for a primarily wired network segment, activated only when wired link failure is detected. This pattern trades cost (dual infrastructure) for resilience against cable damage, a common concern in harsh or high-vibration environments.

**3. Wireless-First with Wired Aggregation**

Distributed sensors communicate wirelessly (mesh, LPWAN, or private cellular) to nearby aggregation points, which then connect via wired uplink to the plant backbone. Common in large-area process plants (tank farms, pipelines) where wiring density would be prohibitive.

**4. Segmented Dual-Stack (IT/OT over Shared Radio)**

A single private 5G or Wi-Fi infrastructure carries both OT (control/telemetry) and IT (video, guest, analytics) traffic, isolated via VLANs, network slicing, or SSIDs, converging onto a common wired core that maintains the segmentation downstream.

### Latency and Determinism Considerations

**Key Points**

- Wired industrial Ethernet (PROFINET IRT, EtherCAT) achieves sub-millisecond, jitter-bounded cycle times suitable for closed-loop motion control
- Wi-Fi 6/6E with OFDMA and target wake time (TWT) can achieve single-digit-millisecond latencies with improved determinism over legacy Wi-Fi, but typically remains one to two orders of magnitude less deterministic than wired TSN
- Private 5G URLLC (Ultra-Reliable Low-Latency Communication) profiles target 1 ms air-interface latency with 99.999% reliability as a design goal, positioning 5G as viable for some closed-loop applications, though achieved performance depends heavily on RF conditions, cell loading, and core network configuration
- [Inference] For hard real-time closed-loop control (sub-millisecond, tightly synchronized multi-axis motion), wired EtherCAT/PROFINET IRT remains the more proven choice as of current industrial practice, with wireless (including 5G URLLC) better suited to supervisory control, AGV navigation commands, and soft real-time loops with cycle times in the tens-of-milliseconds range or slower
- Applications should classify control loops by tolerance to jitter and packet loss before assigning them to a wireless segment; mission-critical safety functions (E-stop, safety interlocks) are conventionally kept on wired, hardwired, or dedicated safety-rated wireless (e.g., certified safety-over-wireless systems) rather than best-effort wireless links

### Gateway and Protocol Bridging Patterns

Bridging wired fieldbus/Ethernet protocols to wireless segments requires a gateway that handles both media-access differences and protocol semantics:

**Example: Modbus TCP over Cellular Backhaul**



```
[Remote RTU] --RS-485/Modbus RTU--> [Protocol Gateway] --Modbus TCP over Cellular APN--> [VPN Concentrator] --> [SCADA Historian]
```

**Key Points**

- The protocol gateway performs serial-to-TCP conversion and typically buffers/queues data during cellular signal loss, replaying on reconnect to avoid data gaps — a critical resilience feature absent from naive pass-through bridges
- A dedicated VPN tunnel (IPsec or WireGuard) terminating at a concentrator is standard practice to protect Modbus TCP, which has no native authentication or encryption, when traversing any public cellular network
- APN-level segmentation (a private APN dedicated to OT traffic) prevents the RTU's traffic from co-mingling with public internet traffic even before the VPN layer, providing defense in depth

### Network Segmentation and the Purdue Model in Hybrid Contexts

Hybrid architectures must still respect layered segmentation principles (commonly referenced via the Purdue Enterprise Reference Architecture, a hierarchical model separating enterprise IT from control system levels):

- Wireless access points and private cellular small cells are generally positioned at or below Level 3 (site operations), with strict firewall/VLAN boundaries preventing direct wireless-to-enterprise traffic flow
- A dedicated DMZ (demilitarized zone) is standard practice at the boundary where wireless gateways aggregate traffic before it enters the historian/MES layer, mirroring standard wired DMZ practice between Level 3 and Level 4
- Wireless segments, by nature of broadcasting a detectable signal, introduce an additional external attack surface (rogue AP, jamming, deauthentication attacks) that has no equivalent in a fully wired topology, and hybrid architectures should include wireless intrusion detection (WIDS) as a complement to standard OT network monitoring

### Redundancy and Failover Design

```mermaid
flowchart LR
    A[Field Device] -->|Primary: Wired Ethernet| B[Switch A]
    A -.->|Backup: Private LTE| C[Cellular Gateway]
    B --> D[Redundant Ring/Backbone]
    C --> D
    D --> E[SCADA/Historian]
```

**Key Points**

- Failover logic typically monitors wired link state (e.g., via Ethernet ring protocols such as MRP — Media Redundancy Protocol) and activates the wireless path only on detected wired failure, minimizing steady-state reliance on the less deterministic medium
- Dual-SIM or multi-carrier cellular gateways add a second layer of redundancy within the wireless backup path itself, protecting against single-carrier outages
- Failback behavior (returning to wired once restored) should include hysteresis/delay to avoid rapid oscillation ("flapping") between paths if the wired link is intermittently unstable

### Security Considerations Specific to Hybrid Topologies

**Key Points**

- Every wireless entry point is an additional attack surface not present in a fully wired design; each AP, small cell, or mesh radio node should be treated as untrusted until authenticated, mirroring zero-trust principles rather than assuming physical plant perimeter security is sufficient
- Mutual authentication (802.1X/EAP for Wi-Fi, SIM-based AKA for cellular) at the wireless edge should be paired with encryption continuing into the wired segment where the data is sensitive (e.g., IPsec tunnel terminating at the SCADA historian rather than just at the local AP)
- Rogue access point detection and RF spectrum monitoring are additional operational disciplines required in hybrid environments that pure wired networks do not need
- Physical security of wireless gateway hardware (often mounted in less-monitored outdoor or remote locations for coverage reasons) should include tamper detection, as compromise of an edge gateway can expose the credentials bridging into the wired core

### Example Vendor-Neutral Configuration Snippet (VLAN + QoS at Wireless-Wired Boundary)



```
! Example switch configuration segmenting wireless AP traffic
interface GigabitEthernet0/1
 description Uplink-to-WiFi6-AP
 switchport mode trunk
 switchport trunk allowed vlan 10,20
 spanning-tree portfast trunk
!
vlan 10
 name OT-WIRELESS-CONTROL
vlan 20
 name OT-WIRELESS-TELEMETRY
!
class-map match-any OT-CRITICAL
 match vlan 10
policy-map WIRELESS-QOS
 class OT-CRITICAL
  priority percent 40
 class class-default
  bandwidth remaining percent 60
```

**Key Points**

- Separating control-plane-adjacent wireless traffic (VLAN 10) from bulk telemetry (VLAN 20) at the switch boundary allows QoS policy to protect latency-sensitive flows from being starved by high-volume sensor telemetry sharing the same physical wireless infrastructure
- [Unverified] Exact QoS command syntax varies significantly across switch vendors (Cisco IOS shown illustratively); production configurations should be validated against the specific industrial switch platform's documentation

### Design Checklist for Hybrid Deployments

- Classify each control loop and data flow by latency/jitter tolerance before assigning it to wired or wireless transport
- Maintain safety-critical and hard-real-time motion control on wired (or certified safety-rated wireless) links only
- Enforce segmentation (VLAN/APN/slice) between wireless-carried OT traffic and any IT/guest traffic sharing the same radio infrastructure
- Implement store-and-forward buffering at wireless gateways to tolerate transient link loss without data gaps
- Apply encryption/VPN independent of the wireless link's native security, since many legacy fieldbus protocols carried over the top (Modbus, DNP3) have no native protection
- Include wireless-specific monitoring (WIDS, spectrum analysis, signal quality trending) alongside conventional network monitoring tools
- Design explicit failover and failback logic with hysteresis to avoid path oscillation

**Next Steps**

- Time-Sensitive Networking (TSN) Extensions for Wireless Media
- Wi-Fi 6/6E Deployment Patterns for Industrial Environments
- Network Segmentation and the Purdue Model in Depth
- VPN and IPsec Tunneling over Cellular Backhaul
- Industrial Wireless Intrusion Detection Systems (WIDS)
- AGV/AMR Fleet Connectivity Architectures