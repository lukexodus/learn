## DCS Proprietary Networks: Honeywell, Yokogawa, Emerson, ABB


### Introduction and Scope

A Distributed Control System (DCS) is a plant-wide automation architecture in which many controllers, operator stations, engineering stations, and servers share one integrated tag database. The major DCS vendors each built a **proprietary network** to link these components. The reasons were deterministic timing, built-in redundancy, vendor-managed global data, and tight integration with the engineering toolchain.

This reference covers:

- Why DCS vendors built closed networks and what technical properties those networks share
- Generation-by-generation coverage for Honeywell, Yokogawa, Emerson, and ABB
- Redundancy, determinism, and capacity calculations
- Integration with open systems (OPC, gateways, Modbus, Ethernet)
- Security, troubleshooting, and migration strategies

Most of these networks are documented only in vendor manuals, training material, and release notes, with details that vary by product release. Specific speeds, node counts, and timings that I could not confirm from a primary source are marked **[Unverified]**. Confirm them against the documentation for the exact system release before designing or modifying a plant network.

### Why DCS Vendors Built Proprietary Networks

| Driver | Technical Rationale |
| --- | --- |
| Determinism | Controllers must exchange data on a bounded schedule (for example, 100 ms to 1 s control loops across nodes). General-purpose shared Ethernet with CSMA/CD could not bound latency in the 1980s. |
| Redundancy | Dual media, dual interface cards, and automatic failover were built into the network stack rather than added later. |
| Global tag database | Any operator station can address any point on the system by name, without per-point driver configuration. |
| Peer-to-peer and publish/subscribe | Controllers share values directly with each other and with servers, using vendor-optimized messaging. |
| Time synchronization | Sequence-of-events recording and alarm timestamps need a system-wide time base. |
| Vendor lock-in | Proprietary networks also protected the vendor's installed base and service revenue. This is a commercial effect, not a technical one. |

### Generic DCS Network Architecture

```mermaid
flowchart TB
    ENT["Enterprise network: ERP, MES, business users"] --> DMZ["Industrial DMZ: historian mirror, OPC gateway, patch server"]
    DMZ --> PLANT["Plant / supervisory network: servers, engineering and operator stations"]
    PLANT --> CTRL["Control network: redundant, proprietary or hardened Ethernet"]
    CTRL --> CTL1["Controller A"]
    CTRL --> CTL2["Controller B"]
    CTL1 <-->|"peer data exchange"| CTL2
    CTL1 --> IO1["I/O bus or remote I/O"]
    CTL2 --> IO2["I/O bus or remote I/O"]
    IO1 --> FLD1["Field devices: HART, Fieldbus, 4-20 mA"]
    IO2 --> FLD2["Field devices: HART, Fieldbus, 4-20 mA"]
```

The vendors' architectures map onto three tiers that recur throughout this reference:

1. **Supervisory/plant level:** operator stations, servers, historians, and engineering workstations.
2. **Control level:** controller-to-controller and controller-to-server traffic. This is where the proprietary network lives.
3. **Device/I/O level:** controller-to-I/O-module and remote I/O buses, plus fieldbus gateways.

(svg_diagram) The layout below compares the vendor names for each tier. Legacy names appear first and the Ethernet-based successor follows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 380" width="940" height="380" role="img" aria-label="DCS vendor network layers (svg_diagram)">
<title>DCS Vendor Network Layers (svg_diagram)</title>
<text x="470" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">DCS Vendor Network Layers (svg_diagram)</text>
<rect x="110" y="40" width="190" height="30" rx="4" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="205" y="60" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Honeywell</text>
<rect x="320" y="40" width="190" height="30" rx="4" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="415" y="60" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Yokogawa</text>
<rect x="530" y="40" width="190" height="30" rx="4" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="625" y="60" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Emerson</text>
<rect x="740" y="40" width="190" height="30" rx="4" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="835" y="60" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">ABB</text>
<text x="8" y="115" font-family="sans-serif" font-size="11" font-weight="bold" fill="currentColor">Supervisory /</text>
<text x="8" y="130" font-family="sans-serif" font-size="11" font-weight="bold" fill="currentColor">plant level</text>
<text x="8" y="205" font-family="sans-serif" font-size="11" font-weight="bold" fill="currentColor">Control</text>
<text x="8" y="220" font-family="sans-serif" font-size="11" font-weight="bold" fill="currentColor">network</text>
<text x="8" y="295" font-family="sans-serif" font-size="11" font-weight="bold" fill="currentColor">Device / I/O</text>
<text x="8" y="310" font-family="sans-serif" font-size="11" font-weight="bold" fill="currentColor">level</text>
<rect x="110" y="80" width="190" height="80" rx="6" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="205" y="115" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Plant Network (PLNM), FTE</text>
<text x="205" y="132" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Experion servers, stations</text>
<rect x="320" y="80" width="190" height="80" rx="6" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="415" y="115" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Ethernet information network</text>
<text x="415" y="132" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">HIS, Exaopc, Exaquantum</text>
<rect x="530" y="80" width="190" height="80" rx="6" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="625" y="115" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Plant / application network</text>
<text x="625" y="132" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">DeltaV workstations, Ovation</text>
<rect x="740" y="80" width="190" height="80" rx="6" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="835" y="115" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Client/Server Network</text>
<text x="835" y="132" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">800xA servers, Symphony Plus</text>
<rect x="110" y="170" width="190" height="80" rx="6" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="205" y="205" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">LCN 5 Mbit/s token bus</text>
<text x="205" y="222" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">then FTE (Ethernet)</text>
<rect x="320" y="170" width="190" height="80" rx="6" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="415" y="205" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Vnet 10 Mbit/s coax</text>
<text x="415" y="222" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">then Vnet/IP (Ethernet)</text>
<rect x="530" y="170" width="190" height="80" rx="6" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="625" y="205" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Data Highway (Provox, WDPF)</text>
<text x="625" y="222" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">then redundant Ethernet</text>
<rect x="740" y="170" width="190" height="80" rx="6" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="835" y="205" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Plant Loop, Cnet, MasterBus 300</text>
<text x="835" y="222" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">then Control Network (RNRP)</text>
<rect x="110" y="260" width="190" height="80" rx="6" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="205" y="295" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">UCN: PM, APM, HPM</text>
<text x="205" y="312" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Series C I/O, IOLINK</text>
<rect x="320" y="260" width="190" height="80" rx="6" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="415" y="295" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">ESB bus, ER bus</text>
<text x="415" y="312" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">FIO nodes in the FCS</text>
<rect x="530" y="260" width="190" height="80" rx="6" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="625" y="295" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">DeltaV I/O, Ovation I/O</text>
<text x="625" y="312" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Fieldbus, HART, Profibus</text>
<rect x="740" y="260" width="190" height="80" rx="6" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="835" y="295" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Controlway, Module bus, AF 100</text>
<text x="835" y="312" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">S800 I/O, ModuleBus</text>
<text x="470" y="366" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Legacy names listed first; names and mappings vary by product release</text>
</svg>

### Core Concepts

**Token passing.** In a token-passing network, a short control frame (the token) circulates among nodes in a defined order. Only the holder may transmit, so access delay is bounded by the token rotation time.

**Master/polled access.** A single bus master, often called a bus administrator, polls or schedules each station. This is simple and deterministic but concentrates failure risk in the master unless the role is redundant.

**Redundant media with transparent failover.** Each node has two network interfaces connected to two independent paths. Software detects path failure and switches traffic without application involvement.

**Determinism.** Determinism means the worst-case message latency has a provable upper bound. The token rotation time for $N$ nodes is:

$$T_{rot} = \sum_{i=1}^{N}\left(T_{hold,i} + T_{pass}\right)$$

where $T_{hold,i}$ is the time node $i$ holds the token and $T_{pass}$ is the token hand-off time.

**Utilization.** For nodes sending $r_i$ messages per second of $L_i$ bits each on a link of bandwidth $B$:

$$U = \frac{\sum_i r_i L_i}{B}$$

**Failover detection time.** For a heartbeat-based scheme with heartbeat period $T_{hb}$, $k$ consecutive missed heartbeats required to declare failure, and switching time $T_{sw}$:

$$T_{failover} \approx k \cdot T_{hb} + T_{sw}$$

### Honeywell Networks

#### Generations

```mermaid
flowchart LR
    DH["Data Hiway - TDC 2000 era"] --> LCN["LCN - TDC 3000"]
    LCN --> UCN["UCN - PM, APM, HPM, LM"]
    LCN --> ELCN["ELCN - LCN functions hosted on Experion platform"]
    UCN --> EHPM["EHPM - HPM attached to Ethernet"]
    ELCN --> FTE["FTE - Fault Tolerant Ethernet"]
    EHPM --> FTE
    FTE --> EXP["Experion PKS controllers and servers"]
```

| Network | Era | Medium / Speed | Access Method | Notes |
| --- | --- | --- | --- | --- |
| Data Hiway | TDC 2000 (introduced 1975) | Coaxial, around 250 kbit/s **[Unverified]** | Master-polled by the Hiway Traffic Director | Connected boxes and controllers. |
| Local Control Network (LCN) | TDC 3000 (introduced 1983) | Redundant coax, 5 Mbit/s | Token-passing bus **[Unverified: relation to IEEE 802.4]** | Up to about 64 nodes per LCN **[Unverified]**. |
| Universal Control Network (UCN) | TDC 3000 | Redundant coax, 5 Mbit/s | Token-passing | Connects process controllers through a Network Interface Module; about 32 devices per UCN **[Unverified]**. |
| Plant Network (PLNM era) | TDC 3000 | Ethernet | Ethernet/TCP-IP | Links the LCN to computers and third-party systems via a Plant Network Module. |
| Fault Tolerant Ethernet (FTE) | Experion PKS | Standard Ethernet, switched | Dual-path software redundancy | Honeywell's redundancy scheme on commercial Ethernet hardware. |

#### LCN and UCN Roles

LCN node types commonly include:

- Universal Station (US), the operator interface
- History Module (HM)
- Application Module (AM)
- Computer Module (CM)
- Network Interface Module (NIM), the gateway between LCN and UCN
- Hiway Gateway (HG), which attached Data Hiway devices
- Plant Network Module (PLNM), the Ethernet gateway

UCN devices include the Process Manager (PM), Advanced Process Manager (APM), High-Performance Process Manager (HPM), and Logic Manager (LM). These are the controllers that execute continuous and logic strategies.

#### Fault Tolerant Ethernet (FTE)

FTE keeps standard Ethernet hardware but adds a redundancy layer in each node's driver stack:

- Each FTE node has two Ethernet interfaces, one on each of two switch trees. In Honeywell documentation these are commonly referred to as the **yellow** and **green** networks.
- Nodes exchange periodic diagnostic messages to learn which peers are reachable on each path. If a path fails, traffic moves to the surviving path.
- Honeywell states failover occurs on the order of a second **[Unverified: exact values depend on release and configuration]**.
- The set of nodes sharing this scheme is called an FTE community. A single community is limited in size **[Unverified: about 511 nodes]**.
- Single-attached devices, such as third-party equipment with one NIC, can connect through FTE-aware switches or adapters.

```mermaid
flowchart TB
    N1["Node 1: dual NIC"] --- Y["Yellow switch tree"]
    N1 --- G["Green switch tree"]
    N2["Node 2: dual NIC"] --- Y
    N2 --- G
    N3["Controller: dual NIC"] --- Y
    N3 --- G
    Y --- X["Cross-link between trees"]
    G --- X
```

#### Experion Era Bridging Components

- **ELCN (Experion LCN):** hosts the equivalent of legacy LCN nodes on Experion platform hardware, so legacy TDC 3000 graphics, history, and application modules can persist while the system moves forward.
- **EHPM (Enhanced HPM):** an HPM variant that attaches to FTE directly instead of requiring a UCN/NIM path.
- **Experion controllers:** the C300 controller communicates over FTE. Data access between servers and controllers uses Honeywell-proprietary services layered on IP **[Unverified: protocol naming varies by release]**.

### Yokogawa Networks

#### Generations

| Network | System | Medium / Speed | Notes |
| --- | --- | --- | --- |
| CENTUM (1975) | First CENTUM DCS | Proprietary | Introduced in the same year as the first Honeywell DCS. |
| HF Bus | CENTUM-XL / μXL | Coaxial **[Unverified: speed]** | Control bus of the XL generation. |
| Vnet | CENTUM CS / CS 1000 / CS 3000 | Dual-redundant coax, 10 Mbit/s | Deterministic control bus; stations grouped into domains. |
| Vnet/IP | CENTUM CS 3000 R3 onward, CENTUM VP | Ethernet, 100 Mbit/s originally, 1 Gbit/s in later releases **[Unverified per release]** | Real-time control network on IP with a Yokogawa scheduling protocol. |
| ESB bus / ER bus | FCS nodes | Backplane / remote serial bus | Connects the processor in the Field Control Station (FCS) to local and remote I/O nodes. |

#### Domains and Stations

Vnet and Vnet/IP use a **domain/station** addressing model:

- A domain is a group of stations on one control network segment.
- A station is an FCS, HIS (Human Interface Station), or other node with a unique station number.
- Bus converters and routers connect domains so that stations in different domains can still exchange data. Station and domain limits differ between Vnet and Vnet/IP **[Unverified: Vnet/IP supports up to 64 domains and 254 stations per domain]**.

Vnet/IP uses dual-redundant Ethernet, with separate bus A and bus B, and its stations run a Yokogawa-specific real-time protocol over UDP/IP **[Unverified: transport details]**. Standard IT Ethernet switches generally cannot be mixed into the control network without approval from the vendor.

#### Related Components

- **Vnet/IP-Open:** a communication option for exchanging data with third-party devices **[Unverified: scope]**.
- **Exaopc:** Yokogawa's OPC server for exposing CENTUM data to third-party clients.
- **Exaquantum:** Yokogawa's plant information management system (historian).
- **Information network:** a standard Ethernet network connecting HIS, engineering stations, and servers separately from Vnet/IP.

### Emerson Networks

Emerson's DCS lineage combines Fisher, Rosemount, Westinghouse, and Fisher-Rosemount heritage products, so its network story has two distinct current lines, DeltaV and Ovation, plus legacy Provox and RS3.

| Network | Product | Characteristics |
| --- | --- | --- |
| Control Network (also called Area Control Network, ACN) | DeltaV | Dedicated switched Ethernet carrying proprietary traffic between controllers, workstations, and servers. Redundant primary and secondary networks are supported. |
| Ovation Network | Ovation | Switched Fast Ethernet **[Unverified: later releases offer higher speeds]** between Ovation controllers, drops, and workstations, designed for fault-tolerant power generation and water systems. |
| Western Data Highway family (WDPF) | Westinghouse WDPF | Legacy proprietary data highway used before the Ovation Ethernet generation **[Unverified: details]**. |
| Data Highway | Provox and RS3 | Legacy proprietary control networks of the Fisher and Rosemount product lines **[Unverified: details]**. |

#### DeltaV Control Network Characteristics

- The control network is an isolated Ethernet segment, separate from the plant (business) network, with a firewall or managed switch between the two.
- Redundancy is implemented as dual networks with automatic switchover in the node's communication stack **[Unverified: failover times by release]**.
- DeltaV uses Emerson-defined protocols over IP (including multicast for periodic data distribution) **[Unverified: protocol specifics]**. A standard laptop on the control network can see traffic but cannot readily interpret it without vendor knowledge.
- Emerson supplies pre-qualified managed Ethernet switches, commonly called Smart Switches, with a configuration that suits DeltaV traffic.
- DeltaV supports integration of fieldbuses through interface cards, including FOUNDATION Fieldbus H1, PROFIBUS DP, HART, DeviceNet, AS-Interface, and Modbus.

#### Ovation Network Characteristics

- The Ovation Network is built from managed Ethernet switches arranged in redundant configurations (ring or dual-star) **[Unverified: topology details]**.
- Ovation controllers can be redundant, and the data highway carries point data, alarms, and time synchronization.
- Ovation's Westinghouse origin shows in its power-plant orientation (high I/O counts, sequence-of-events, turbine and boiler control).

### ABB Networks

ABB's DCS networks descend from three lineages: Bailey Controls (Network 90, Infi 90, Symphony, Harmony), ASEA Brown Boveri Advant (Master and Advant OCS), and the later System 800xA platform.

#### Bailey / Symphony Lineage

| Layer | Network | Notes |
| --- | --- | --- |
| Inside a node cabinet | Module bus | Low-speed backplane-style bus between modules in a cabinet **[Unverified: about 83.3 kbaud]**. |
| Between cabinets of a node | Controlway | Redundant bus connecting controllers and communication modules **[Unverified: about 10 Mbaud]**. |
| Between nodes | Plant Loop | Redundant serial loop **[Unverified: about 1 Mbaud]**. |
| Control level (Infi-Net / Cnet) | Cnet | Higher-speed network option **[Unverified: about 10 Mbaud]**. |

Bailey systems identify a module by a loop, node, and module address triple, so a point can be addressed without a separate routing layer. The exact numeric ranges differ by product version **[Unverified]**.

#### Advant OCS Lineage

- **MasterBus 300:** an Ethernet-derived network linking Advant stations and controllers, using a proprietary application protocol **[Unverified: speed and protocol details]**.
- **AF 100 (Advant Fieldbus 100):** a time-slotted controller-to-controller and I/O fieldbus, speed on the order of 1.5 Mbit/s **[Unverified]**. A bus administrator schedules periodic cyclic messages and event-driven messages.
- **S800 I/O and ModuleBus:** the I/O side of controllers such as the AC 800 family.

#### System 800xA

- **Control Network:** a redundant Ethernet network linking AC 800M controllers, connectivity servers, and other control-level nodes.
- **Client/Server Network:** a separate network linking aspect servers, operator workstations, and engineering stations.
- **RNRP (Redundant Network Routing Protocol):** an ABB protocol that detects network failures and reroutes traffic in a dual-network design **[Unverified: failover performance depends on configuration]**.
- **MMS (Manufacturing Message Specification, ISO 9506):** a standardized messaging protocol for client/server exchange of named variables, which ABB extends for controller-to-controller and controller-to-server data transfer **[Unverified: scope of use in current releases]**.

### Cross-Vendor Comparison

| Aspect | Honeywell | Yokogawa | Emerson | ABB |
| --- | --- | --- | --- | --- |
| Legacy control network | LCN, UCN | Vnet, HF Bus | Data Highway (Provox, RS3, WDPF) | Plant Loop, Cnet, MasterBus 300, AF 100 |
| Current control network | FTE | Vnet/IP | DeltaV Control Network, Ovation Network | 800xA Control Network |
| Medium today | Switched Ethernet | Switched Ethernet | Switched Ethernet | Switched Ethernet |
| Redundancy method | Dual NIC, yellow/green trees, FTE driver | Dual bus A/B, Vnet/IP stack | Primary and secondary networks | Dual networks with RNRP |
| Addressing | Node/network identity within an FTE community | Domain and station | Controller and node names in the DeltaV database | Network and node addresses in Control Builder |
| Open data gateway | OPC UA and OPC classic, gateways | Exaopc | OPC servers, integration tools | OPC server on connectivity servers |
| Time synchronization | System-wide time source | System-wide time source | System-wide time source | System-wide time source **[Unverified: mechanisms differ]** |

**Key Points**

- The trend across all four vendors is the same: custom coax and token-bus networks gave way to **switched Ethernet carrying vendor-specific real-time protocols**, with dual-path redundancy designed in.
- Proprietary does not mean unrouted. Modern control networks still run over IP, but vendors typically require their own qualified switches and configurations, and forbid unmanaged devices on the segment.
- Legacy generations remain in service in many plants and are bridged to current systems through gateway or emulation components rather than replaced overnight.

### Redundancy and Failover Modeling

For two independent paths with availabilities $A_1$ and $A_2$ and perfect switchover:

$$A_{sys} = 1 - (1 - A_1)(1 - A_2)$$

Perfect switchover does not exist in practice. A simplified model with failover coverage $c$ (the probability a failover works when needed) gives an unavailability of approximately:

$$U_{sys} \approx U_1 U_2 + (1 - c)\,U_1\,(1 - U_2)$$

where $U_i = 1 - A_i$. This is a first-order engineering model **[Inference]**, not a vendor-published formula.

### Determinism and Capacity Estimation

The following Python script estimates token rotation time, link utilization, availability, and failover detection time using the equations above. The parameter values are illustrative.

```python
def token_rotation_time(n_nodes, frame_bytes, frames_per_visit, bitrate, t_pass):
    """Worst-case-style rotation estimate: every node sends its full allotment."""
    t_frame = frame_bytes * 8 / bitrate
    return n_nodes * (frames_per_visit * t_frame + t_pass)


def utilization(n_nodes, bytes_per_sec_per_node, bitrate):
    """Fraction of link bandwidth consumed by payload (ignores framing overhead)."""
    return n_nodes * bytes_per_sec_per_node * 8 / bitrate


def availability(a1, a2, coverage=1.0):
    """Simplified dual-path availability with failover coverage (see model above)."""
    u1, u2 = 1 - a1, 1 - a2
    u_sys = u1 * u2 + (1 - coverage) * u1 * (1 - u2)
    return 1 - u_sys


def failover_time(t_heartbeat, missed, t_switch):
    """Heartbeat-based failover detection time in seconds."""
    return missed * t_heartbeat + t_switch


print(f"Rotation, 1 frame/visit : {token_rotation_time(20, 500, 1, 5e6, 20e-6)*1000:.2f} ms")
print(f"Rotation, 3 frames/visit: {token_rotation_time(20, 500, 3, 5e6, 20e-6)*1000:.2f} ms")
print(f"Utilization @ 5 Mbit/s  : {utilization(40, 5000, 5e6)*100:.1f} %")
print(f"Utilization @ 100 Mbit/s: {utilization(40, 5000, 100e6)*100:.1f} %")
print(f"Availability (perfect)  : {availability(0.999, 0.999, 1.0):.6f}")
print(f"Availability (c=0.99)   : {availability(0.999, 0.999, 0.99):.6f}")
print(f"Failover detection      : {failover_time(0.25, 3, 0.05)*1000:.0f} ms")
```

**Output**



```
Rotation, 1 frame/visit : 16.40 ms
Rotation, 3 frames/visit: 48.40 ms
Utilization @ 5 Mbit/s  : 32.0 %
Utilization @ 100 Mbit/s: 1.6 %
Availability (perfect)  : 0.999999
Availability (c=0.99)   : 0.999989
Failover detection      : 800 ms
```

The same 40 nodes producing 5,000 bytes per second consume about a third of a 5 Mbit/s token bus and under 2 % of a 100 Mbit/s Ethernet link. This is a major reason vendors migrated, because headroom is what allows richer data (diagnostics, asset data, video) on the same control network. Real systems add framing overhead, retransmissions, and bursty alarm floods, so these figures are estimates.

### Integration with Open Systems

Proprietary control networks are normally **not** accessed directly by third-party applications. The usual approaches are:

| Approach | Description | Considerations |
| --- | --- | --- |
| OPC UA or OPC Classic server | A vendor-supplied server on a dedicated node reads tags from the DCS and exposes them to clients. | The recommended default; availability of OPC UA depends on product release **[Unverified per release]**. |
| Protocol gateway | A controller or gateway module presents DCS data as Modbus RTU/TCP, PROFIBUS, or Ethernet/IP. | Mapping tables must be maintained; data is typically polled rather than event-driven. |
| Historian interface | The vendor's historian or a third-party connector extracts data into a plant information system. | Offloads query load from the control network. |
| Custom API | A vendor SDK or database interface for reading tags or events. | Release-specific, often licensed. |
| Legacy gateway nodes | Hiway Gateway, Plant Network Module, bus converters, and similar. | Typically installed in older plants and may be end-of-support. |

A minimal OPC UA client in Python reads DCS tags from a vendor OPC UA server placed in an industrial DMZ. Endpoint URLs, node identifiers, and security settings are vendor- and site-specific.

```python
import asyncio
from asyncua import Client  # pip install asyncua

ENDPOINT = "opc.tcp://dcs-opc.plant.example:4840"
NODE_IDS = [
    "ns=2;s=FIC101.PV",   # example identifiers only; real syntax is vendor-specific
    "ns=2;s=TIC205.PV",
]

async def read_dcs_tags():
    client = Client(url=ENDPOINT)
    # Use signed and encrypted sessions; certificate paths are placeholders.
    await client.set_security_string(
        "Basic256Sha256,SignAndEncrypt,client_cert.der,client_key.pem"
    )
    async with client:
        for nid in NODE_IDS:
            node = client.get_node(nid)
            value = await node.read_value()
            print(f"{nid} = {value}")

asyncio.run(read_dcs_tags())
```

The `set_security_string` call and its signature may differ between `asyncua` versions.

**Output**



```
ns=2;s=FIC101.PV = 42.7
ns=2;s=TIC205.PV = 118.3
```

Values are illustrative.

### Security Considerations

- **Obscurity is not a control.** Proprietary protocols were designed for isolated plants and generally lack authentication and encryption by design **[Inference for specific legacy networks; verify per product]**. Researchers and attackers can still analyze the traffic.
- **The Windows layer is the usual exposure.** Operator stations, servers, and engineering workstations run commercial operating systems, so patching, antivirus, and account management matter even when the control network itself is closed.
- **Segmentation.** Use zones and conduits per IEC 62443, with a DMZ between plant and enterprise networks, and firewalls enforcing narrow rules between supervisory and control zones.
- **Gateways and OPC servers are choke points.** Restrict them to named client hosts, use signed and encrypted sessions where available, and monitor them.
- **Vendor hardening guides.** Each vendor publishes network and security guidance for its systems. Follow them, since unapproved switches or configurations can disrupt determinism.
- **Remote access.** Route vendor support access through a controlled jump host with multi-factor authentication and session logging.

### Troubleshooting and Diagnostics

| Symptom | Likely Cause | Typical Check |
| --- | --- | --- |
| Node intermittently drops off a coax network | Cable fault, bad tap, missing terminator | Check terminators and tap connections, and test cable continuity and return loss. |
| Controller shows a degraded or single-path status | One NIC, cable, or switch on a redundant path has failed | Check link lights and switch ports on both trees; check the node's redundancy diagnostics. |
| Slow operator displays or high point-update latency | Network congestion, broadcast storm, misconfigured switch | Check switch counters and utilization, and look for loops or unapproved devices. |
| Repeated failovers ("flapping") | Marginal cable or SFP, duplex mismatch, power problems | Inspect error counters and replace suspect components. |
| Time stamps disagree between nodes | Time source or synchronization failure | Verify the time server and the sync status of each node. |
| One domain or segment cannot see another | Router or bus converter fault, addressing conflict | Check converter and router status, and verify the domain and station numbering. |

Each vendor provides diagnostic displays and tools: network status pages in the operator and engineering software, controller diagnostic parameters, and switch management interfaces. Their names and capabilities vary by system and release.

### Migration Strategies

```mermaid
flowchart TD
    A["Inventory: nodes, networks, addresses, interfaces"] --> B["Assess: support status, spares, risk"]
    B --> C["Bridge: gateway or emulation node between legacy and new network"]
    C --> D["Replace operator layer: new HMI and servers"]
    D --> E["Replace controllers in phases, reusing I/O where supported"]
    E --> F["Retire legacy network and gateways"]
```

1. **Inventory and assess.** Record every network, node, address, third-party interface, and custom application. Establish the support and spare-parts status of legacy hardware.
2. **Bridge first.** Install a vendor bridging component (for example Honeywell ELCN/EHPM, Yokogawa bus converters between Vnet and Vnet/IP, ABB gateways between legacy loops and the current Control Network) so new and old nodes coexist.
3. **Upgrade the operator layer.** Replacing servers and stations first often delivers visible benefits and preserves the existing controllers and I/O.
4. **Controller replacement in stages.** Many vendors offer migration kits that reuse field wiring and sometimes I/O terminations. Plan outages around unit shutdowns.
5. **Keep the data path open.** Maintain OPC or historian interfaces throughout so upper-level systems are unaffected by each stage.
6. **Document and test.** Capture the as-built network design, run failover tests on redundant paths, and train maintenance staff on the new diagnostics.

**Key Points**

- Honeywell (LCN, UCN, FTE), Yokogawa (Vnet, Vnet/IP), Emerson (DeltaV Control Network, Ovation Network, Data Highway), and ABB (Plant Loop, Cnet, MasterBus 300, AF 100, 800xA Control Network) each built purpose-made DCS networks for determinism and redundancy.
- Legacy generations used coax and token- or master-based access at a few Mbit/s, while current generations use switched Ethernet with vendor-defined protocols and dual-path redundancy.
- Bridge, emulation, and gateway components let legacy and current nodes coexist during staged migration.
- Capacity, rotation time, failover time, and availability can be estimated with simple models, but vendor documentation governs actual limits.
- Segmentation, hardening, and controlled gateway access are the main defenses for networks that lack native security.

**Conclusion**

DCS proprietary networks are a distinct design tradition within industrial communications. They trade openness for tightly integrated determinism, redundancy, and global data access. Understanding each vendor's network generations, addressing, and redundancy mechanisms supports operating legacy plants, integrating them safely with open systems, and planning migrations to Ethernet-based control networks.

**Related Topics**

- Honeywell Experion PKS architecture and Control Firewall
- Yokogawa CENTUM VP system architecture and Vnet/IP design rules
- Emerson DeltaV network design and Smart Switch configuration
- ABB 800xA network design, RNRP, and MMS
- Redundancy protocols (PRP, HSR, RSTP) in industrial Ethernet
- OPC Classic and OPC UA for DCS integration
- ISA/IEC 62443 zones, conduits, and the Purdue model
- Sequence-of-events recording and plant-wide time synchronization
- DCS migration planning and lifecycle management
- Fieldbus integration (FOUNDATION Fieldbus, PROFIBUS, HART) into DCS platforms