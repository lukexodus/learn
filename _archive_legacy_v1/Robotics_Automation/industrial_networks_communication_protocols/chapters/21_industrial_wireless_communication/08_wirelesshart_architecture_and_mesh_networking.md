## WirelessHART Architecture and Mesh Networking


### Overview

WirelessHART (IEC 62591) is the wireless extension of the HART (Highway Addressable Remote Transducer) protocol, standardized by the HART Communication Foundation (HCF) in HART 7 (2007) and ratified as IEC 62591. It is a secure, time-synchronized, self-organizing mesh network designed for process automation: monitoring, diagnostics, and non-critical control in plants where wiring is costly or impractical.

**Key Points**

- Operates in the 2.4 GHz ISM band (IEEE 802.15.4-2006 compatible radio, channels 11-25, 15 channels used).
- Uses Time Division Multiple Access (TDMA) with channel hopping, a scheme known as Time Synchronized Mesh Protocol (TSMP) lineage, for deterministic, collision-free communication.
- Every device is a router; there is no distinction between "routing" and "leaf" nodes.
- Centralized network management by a Network Manager, with built-in AES-128 security.
- Preserves HART application-layer commands, so existing HART tooling (DDs, EDDL, FDT/DTM, FDI) remains usable.

---

### Protocol Stack

WirelessHART implements a subset of the OSI model, with a custom data link, network, and transport layer on top of the 802.15.4 PHY.

| OSI Layer | WirelessHART Layer | Function |
| --- | --- | --- |
| 7 Application | Command-oriented HART application layer | HART commands/responses, device-specific data, burst mode, event notification |
| 4 Transport | Transport layer | End-to-end reliability, acknowledged/unacknowledged service, block transfer, auto-segmentation |
| 3 Network | Network layer | Graph and source routing, session management, end-to-end security (session keys) |
| 2 Data Link | Data link layer | TDMA superframes, slots, links, channel hopping, blacklisting, hop-by-hop MIC, time sync |
| 1 Physical | IEEE 802.15.4-2006 2.4 GHz DSSS O-QPSK | 250 kbps, 10 dBm max (typ. 0 dBm), channels 11-25 |

**Physical layer parameters**

| Parameter | Value |
| --- | --- |
| Frequency band | 2.400-2.4835 GHz |
| Modulation | O-QPSK with DSSS |
| Data rate | 250 kbps |
| Channels used | 15 (channels 11-25; channel 26 excluded) |
| Max PHY payload | 127 bytes |
| Transmit power | Up to +10 dBm (regional limits apply) |
| Channel spacing | 5 MHz |

---

### Network Architecture

A WirelessHART network consists of several logical components.

#### Components

- **Field Devices**: Wireless sensors/actuators (transmitters, valve positioners, discrete switches). Every field device participates in routing.
- **Adapters**: Retrofit devices that attach to wired HART devices (4-20 mA + HART) and make them wireless, often powered by the loop or a battery.
- **Gateway**: Bridges the wireless network to the host/plant network (Modbus, OPC UA, EtherNet/IP, HART-IP, etc.). Provides the access point(s) to the mesh.
- **Access Points**: Radio interfaces on the gateway that connect the mesh to the wired backbone. Multiple access points increase throughput and provide redundancy.
- **Network Manager**: The central intelligence. Forms the network, assigns routes, builds the schedule, manages bandwidth, and monitors health. Typically embedded in the gateway.
- **Security Manager**: Distributes and manages encryption keys (join, network, session keys). Typically co-located with the Network Manager/gateway.
- **Handheld / Maintenance Devices**: Used for commissioning, such as setting Network ID and Join Key.
- **Process Automation Controller / Host Application**: Consumes the process data.

```mermaid
flowchart TD
    HOST[Host / DCS / Historian] --- GW[Gateway]
    GW --- NM[Network Manager]
    GW --- SM[Security Manager]
    GW --- AP1[Access Point 1]
    GW --- AP2[Access Point 2]
    AP1 --- D1[Field Device 1]
    AP1 --- D2[Field Device 2]
    AP2 --- D3[Field Device 3]
    D1 --- D2
    D1 --- D4[Field Device 4]
    D2 --- D4
    D2 --- D5[Adapter + Wired HART Device]
    D3 --- D5
    D4 --- D6[Field Device 6]
    D5 --- D6
```

#### Architecture Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>WirelessHART Network Topology (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold">WirelessHART Network Topology (svg_diagram)</text>
<rect x="40" y="45" width="640" height="50" fill="#e8eef7" stroke="#345" rx="6" />
<text x="360" y="75" text-anchor="middle">Host / DCS / Asset Management (Wired Plant Network)</text>
<rect x="270" y="115" width="180" height="55" fill="#fff3cd" stroke="#885" rx="6" />
<text x="360" y="137" text-anchor="middle" font-weight="bold">Gateway</text>
<text x="360" y="155" text-anchor="middle">Network Mgr + Security Mgr</text>
<line x1="360" y1="95" x2="360" y2="115" stroke="#345" stroke-width="2" />
<rect x="150" y="205" width="110" height="34" fill="#d4edda" stroke="#252" rx="5" />
<text x="205" y="226" text-anchor="middle">Access Point 1</text>
<rect x="460" y="205" width="110" height="34" fill="#d4edda" stroke="#252" rx="5" />
<text x="515" y="226" text-anchor="middle">Access Point 2</text>
<line x1="330" y1="170" x2="205" y2="205" stroke="#345" stroke-width="2" />
<line x1="390" y1="170" x2="515" y2="205" stroke="#345" stroke-width="2" />
<circle cx="110" cy="310" r="24" fill="#cfe2ff" stroke="#246" />
<text x="110" y="314" text-anchor="middle">D1</text>
<circle cx="230" cy="340" r="24" fill="#cfe2ff" stroke="#246" />
<text x="230" y="344" text-anchor="middle">D2</text>
<circle cx="350" cy="310" r="24" fill="#cfe2ff" stroke="#246" />
<text x="350" y="314" text-anchor="middle">D3</text>
<circle cx="470" cy="340" r="24" fill="#cfe2ff" stroke="#246" />
<text x="470" y="344" text-anchor="middle">D4</text>
<circle cx="590" cy="310" r="24" fill="#cfe2ff" stroke="#246" />
<text x="590" y="314" text-anchor="middle">D5</text>
<g stroke="#888" stroke-width="1.5" stroke-dasharray="5,3">
<line x1="205" y1="239" x2="110" y2="286" />
<line x1="205" y1="239" x2="230" y2="316" />
<line x1="515" y1="239" x2="470" y2="316" />
<line x1="515" y1="239" x2="590" y2="286" />
<line x1="134" y1="310" x2="326" y2="310" />
<line x1="254" y1="340" x2="446" y2="340" />
<line x1="374" y1="310" x2="446" y2="330" />
<line x1="494" y1="340" x2="566" y2="318" />
<line x1="110" y1="334" x2="206" y2="340" />
<line x1="230" y1="316" x2="340" y2="332" />
</g>
<text x="360" y="400" text-anchor="middle" fill="#555">Dashed lines: redundant wireless mesh links between devices</text>
</svg>

---

### Data Link Layer: TDMA and Channel Hopping

The data link layer is the core of WirelessHART determinism and reliability.

#### Time Slots

- Time is divided into fixed **10 ms slots**.
- A slot accommodates one transmission (up to 127-byte PHY packet) and its acknowledgement (ACK), with guard times.
- All devices maintain network-wide time synchronization, typically within ±1 ms, via time-stamped ACKs that carry clock correction information.

#### Superframes

A **superframe** is a repeating collection of time slots. Multiple superframes of different lengths can coexist in a network.

- Superframe length is measured in slots, for example 100 slots = 1 s.
- Superframes allow different update rates (for example 1 s, 4 s, 16 s, 60 s) to coexist.
- The Network Manager can activate or deactivate superframes dynamically.

#### Links

A **link** is the assignment of a specific slot (offset within a superframe) and channel offset to a device pair and a direction.

A link is defined by:

- Superframe ID and slot number
- Channel offset
- Neighbor (peer device)
- Link options: Transmit, Receive, Shared
- Link type: Normal, Advertisement (join), Discovery

**Dedicated links** are assigned to a single transmitter; **shared (contention) links** allow multiple transmitters and use a CSMA-like backoff for retries and joining.

#### Channel Hopping

The physical channel for each transmission is computed as:

$$ch = \text{ActiveChannels}[(ASN + \text{channelOffset}) \bmod N_{ch}]$$

where $ASN$ is the **Absolute Slot Number**, a 5-byte counter of slots since network start, $channelOffset$ is the link's assigned offset, and $N_{ch}$ is the number of active channels (up to 15).

**Key Points**

- Channel hopping provides frequency diversity against narrowband interference and multipath fading.
- Multiple links can occur in the same slot on different channels (spatial/frequency reuse), increasing network capacity.
- **Channel blacklisting** removes persistently poor channels (for example those overlapping with Wi-Fi) from the hop sequence.

```mermaid
sequenceDiagram
    participant A as Device A (TX)
    participant B as Device B (RX)
    Note over A,B: 10 ms slot, channel = f(ASN, offset)
    A->>B: Data packet (DLPDU)
    B-->>A: ACK (includes time correction)
    Note over A,B: A adjusts clock from ACK timestamp
```

---

### Network Layer and Routing

#### Graph Routing

The primary routing mechanism. The Network Manager defines **graphs**: directed sets of paths with at least two neighbors per node where possible, giving path diversity.

- Each packet carries a **Graph ID**.
- A device forwards a packet to any neighbor listed in that graph, trying alternatives upon failure.
- Typically one **upstream graph** (toward the gateway) and multiple **downstream graphs**.
- Automatic retries on alternate paths provide resilience without Network Manager involvement for each packet.

#### Source Routing

- The packet header contains the explicit ordered list of hops.
- Used for diagnostics, one-off paths, and special messages (for example to reach a specific device).
- Less resilient since there is no alternative path; typically used sparingly.

#### Superframe-Level Retries

A typical transmission policy is:

1. First attempt on the preferred neighbor and dedicated link.
2. Second attempt on the same or a different neighbor.
3. Third attempt on a shared link or alternate path.

This yields high end-to-end reliability even with per-hop packet loss.

**Example: End-to-end reliability**

If each hop has packet success probability $p = 0.9$ per attempt and there are $k = 3$ independent attempts per hop, the per-hop success probability is:

$$P_{hop} = 1 - (1 - p)^k = 1 - 0.1^3 = 0.999$$

For a 4-hop path:

$$P_{e2e} = P_{hop}^4 \approx 0.996$$

Behavior in real deployments varies, since attempts are not perfectly independent (interference is often correlated). [Inference]

---

### Network Formation and Joining

#### Join Process

1. **Provisioning**: Device is configured with the **Network ID** and **Join Key** (via handheld, HART DD, or infrared/wired interface).
2. **Listening**: Device scans channels for **advertisement** packets from neighbors (already-joined devices or access points).
3. **Join request**: Device sends a join request to the Network Manager through the advertising neighbor, encrypted with the Join Key.
4. **Authentication**: The Security Manager verifies the join request and, if accepted, issues the **Network Key** and a **Session Key** set.
5. **Resource allocation**: Network Manager sends the device its superframes, links, and graphs.
6. **Operational**: Device begins publishing process data and acting as a router.

```mermaid
sequenceDiagram
    participant New as New Device
    participant Nb as Advertising Neighbor
    participant NM as Network Manager
    participant SM as Security Manager
    New->>New: Listen for advertisements
    Nb-->>New: Advertisement (Network ID, timing)
    New->>Nb: Join request (encrypted with Join Key)
    Nb->>NM: Forward join request
    NM->>SM: Authenticate device
    SM-->>NM: Approved + keys
    NM-->>New: Join response (Network Key, session keys)
    NM-->>New: Superframes, links, graphs
    New->>NM: Operational (health reports, data)
```

#### Self-Organization and Self-Healing

- Devices continually measure neighbor link quality (RSSI, packet success rate) and report it in **health reports** and **neighbor discovery** messages.
- The Network Manager recalculates routes and schedules when links degrade or devices leave.
- New devices extend coverage with minimal manual planning.

---

### Network Manager Functions

| Function | Description |
| --- | --- |
| Configuration | Manages network ID, device list, join policies |
| Schedule management | Allocates slots/channels to links and superframes |
| Route management | Builds and updates graphs and source routes |
| Communication service assignment | Allocates bandwidth for publish rates, bursts, events, and client/server requests |
| Health monitoring | Collects statistics (packet loss, latency, battery, neighbor RSSI) |
| Redundancy | Supports redundant Network Manager/gateway pairs (vendor dependent) |

**Update Rates**

Devices publish at configurable rates, typically from 1 s to 60 min. Faster rates consume more slots and battery life.

---

### Communication Types

- **Publish (Burst)**: Periodic unsolicited process data, the dominant traffic type.
- **Event Notification**: Asynchronous alerts triggered by conditions (alarm thresholds, diagnostics).
- **Client/Server (Request/Response)**: Host-initiated HART commands for configuration/diagnostics.
- **Block Transfer**: Large data movement (for example firmware or large parameter sets) using transport-layer segmentation.

**Priority levels** (from highest to lowest): Command, Process Data, Normal, Alarm priority classes allow the scheduler and queues to favor critical messages. [Unverified: exact priority ordering names as implemented may vary by vendor]

---

### Security

Security is mandatory in WirelessHART and cannot be disabled.

| Layer | Mechanism | Key |
| --- | --- | --- |
| Data link | Hop-by-hop authentication using AES-128 CCM* MIC (message integrity code), 4 bytes | Network Key |
| Network | End-to-end authentication and encryption between device and gateway/Network Manager | Session Key |
| Join | Authenticates joining devices | Join Key |

**Key Points**

- **Join Key**: Pre-provisioned secret per device (or per network), used only for join.
- **Network Key**: Shared by all devices in the network, authenticates data link packets so that unauthorized devices cannot inject traffic.
- **Session Keys**: Unique per device pair (for example device-to-gateway, device-to-Network Manager), providing end-to-end confidentiality and integrity.
- **Nonce-based protection**: Packet nonces include the ASN and source address, mitigating replay attacks.
- **Key rotation**: Network and session keys can be rotated by the Security Manager.

**Example: Key hierarchy**

```plaintext
Join Key (per device/network)
|-- used to authenticate join request/response
Network Key (network-wide)
|-- hop-by-hop MIC (data link layer)
Session Keys (per peer pair)
|-- end-to-end encryption + MIC (network layer)
```

---

### Power Management

- Devices are typically battery powered (for example lithium thionyl chloride cells) with target lifetimes of several years, depending on update rate and routing role.
- TDMA enables devices to sleep between scheduled slots.
- Routing load increases consumption; devices near the gateway typically carry more forwarded traffic and may drain faster. [Inference]
- Power-saving options include slower update rates, reducing redundant neighbors, and energy-harvesting or line-powered devices for key routing nodes.

**Estimating duty cycle**

If a device is active (TX/RX) in $n$ slots per superframe of $N$ slots, the radio duty cycle is approximately:

$$D = \frac{n}{N}$$

For $n = 3$ and $N = 100$ (1 s superframe), $D = 3\%$. Actual consumption also depends on listen windows, guard times, and sleep current.

---

### Latency and Capacity Considerations

- Per-hop latency is bounded by schedule design: a packet waits for its next assigned link.
- A well-designed schedule allows multi-hop packets to traverse in successive slots (a "pipeline"), but this is not guaranteed in all configurations.
- Network capacity scales with the number of access points, available channels, and slot reuse.
- The 250 kbps radio and 10 ms slot give modest aggregate throughput; WirelessHART targets monitoring and slow control, not high-speed control loops.

**Practical limits** (vendor- and version-dependent):

| Metric | Typical Order of Magnitude |
| --- | --- |
| Fastest update rate | ~1 s |
| Devices per gateway | Up to roughly 100 (vendor dependent) |
| Hops to gateway | Commonly 3-5 recommended |
| Coexistence | Works alongside Wi-Fi and Bluetooth via hopping and blacklisting |

[Unverified: exact device-count and hop-count limits differ across vendors and releases]

---

### Deployment and Design Guidelines

**Example: Planning a plant deployment**

1. **Survey**: Identify device locations, obstructions (tanks, pipe racks), and interference sources (Wi-Fi APs).
2. **Gateway/AP placement**: Place access points at elevated, central locations with line of sight to multiple devices.
3. **Redundancy**: Ensure every device can reach at least 3 neighbors (including the gateway) for path diversity.
4. **Routing nodes**: Add line-powered or dedicated routing devices in sparse areas to avoid single points of failure.
5. **Update rates**: Match rates to process dynamics; avoid over-polling.
6. **Security**: Use unique Join Keys per device or per site, protect the Network Manager and gateway, and segment the wired side.
7. **Monitoring**: Track path stability, packet delivery ratio, and battery levels via Network Manager diagnostics.

**Common issues**

- **Weak neighborhoods**: Devices with only one neighbor lose resilience.
- **Gateway bottleneck**: Too many devices through a single access point increases latency.
- **Interference**: Persistent Wi-Fi overlap addressed by channel blacklisting or relocating access points.
- **Battery imbalance**: Devices near the gateway carry the most traffic.

---

### Interoperability and Integration

- **HART commands**: Wireless devices expose standard HART Universal, Common Practice, and Device-Specific commands, plus Wireless-specific commands (Commands 769-799 range for network/join/health management). [Unverified: exact command numbering should be checked against the HCF HART 7 specification]
- **Gateway protocols**: Modbus TCP/RTU, OPC UA/OPC DA, EtherNet/IP, PROFINET, HART-IP, and vendor-specific interfaces.
- **Device description**: EDD/DD, FDT/DTM, or FDI packages define device parameters for host tools.
- **Compared with ISA100.11a**: Both use 802.15.4 PHY with TDMA and channel hopping. ISA100.11a supports IPv6/6LoWPAN, flexible routing, and multiple protocols, while WirelessHART is HART-specific and mandates a single, tightly specified stack.

---

### Comparison with Other Industrial Wireless Technologies

| Feature | WirelessHART | ISA100.11a | Wi-Fi (802.11) | Zigbee |
| --- | --- | --- | --- | --- |
| Standard | IEC 62591 | IEC 62734 | IEEE 802.11 | IEEE 802.15.4 + Zigbee Alliance |
| Topology | Mesh | Mesh/star/hybrid | Star | Mesh/star/tree |
| Medium access | TDMA + hopping | TDMA + hopping | CSMA/CA | CSMA/CA (beacon optional) |
| Determinism | High | High | Low | Low |
| Security | Mandatory AES-128 | AES-128 | WPA2/WPA3 | AES-128 |
| Typical use | Process monitoring | Process monitoring/control | Mobile/high-bandwidth | Building/home automation |

---

### Troubleshooting Checklist

- **Device won't join**: Verify Network ID, Join Key, and that an advertising neighbor is within range; check access point active and Network Manager join mode enabled.
- **Poor path stability**: Review neighbor RSSI and path failure counts; add routing devices or relocate access points.
- **High latency**: Check update rates, graph hop counts, and access point load.
- **Frequent rejoin**: Inspect time synchronization, battery voltage, and interference.
- **Reading diagnostics**: Use the gateway web UI or HART Commands for neighbor health (for example per-neighbor RSSI, packets sent/failed).

---

### Conclusion

WirelessHART combines IEEE 802.15.4 radios with a purpose-built TDMA data link, channel hopping, graph-based mesh routing, and mandatory layered security, orchestrated by a centralized Network Manager. This yields a self-organizing, self-healing wireless network that integrates with existing HART infrastructure and suits process monitoring and non-critical control in industrial environments.

**Related Topics**

- ISA100.11a Architecture and Comparison
- IEEE 802.15.4 PHY and MAC Fundamentals
- TSCH (Time Slotted Channel Hopping) and 6TiSCH
- WirelessHART Security Manager and Key Management
- HART Protocol Command Structure and Burst Mode
- Wireless Network Planning and Site Surveys
- Coexistence with Wi-Fi and Bluetooth in 2.4 GHz
- Gateway Integration with OPC UA and Modbus
- Energy Harvesting and Battery Life Estimation for Field Devices