## WirelessHART Overview


### Introduction

WirelessHART is a wireless mesh networking protocol for process automation, standardized as part of the HART Communication Foundation (HCF) HART 7 specification (released September 2007) and later adopted as IEC 62591. It extends the Highway Addressable Remote Transducer (HART) protocol, which superimposes a digital signal on a 4–20 mA analog current loop, into the wireless domain. It reuses the HART command set, device description (DD/EDD) technology, and application layer, so existing asset-management tools, host systems, and technician skills carry over to wireless instruments.

**Key Points**

- Operates in the 2.4 GHz ISM band (IEEE 802.15.4-2006 compliant radio, channels 11–25; channel 26 is not used).
- Uses time-synchronized, channel-hopping TDMA medium access (TSMP-derived) for deterministic, collision-free communication.
- Self-organizing, self-healing mesh topology with redundant paths.
- Security is mandatory: AES-128 encryption, message integrity codes (MIC), and a join-key/session-key hierarchy.
- Typical update rates range from 1 second to 60 minutes; suited to monitoring and slow control, not fast closed-loop control.
- Reported reliability in the field is typically above 99% for well-designed networks (actual results vary with plant layout, interference, and network design).

### Background and Motivation

Wired instrumentation in process plants (refineries, chemical plants, pipelines, power generation) is expensive largely because of cabling, conduit, cable trays, marshalling, and commissioning labor. Many measurement points (corrosion, vibration, tank levels, safety showers, remote wellheads) are left unmonitored because wiring them is not economical.

WirelessHART targets these needs:

- Lower installation cost for monitoring points.
- Access to hard-to-reach or hazardous locations.
- Retrofit of legacy plants without re-cabling.
- Unified diagnostics through the same HART tooling.

### Relationship to the HART Family

| Aspect | Wired HART (4–20 mA + FSK) | WirelessHART |
| --- | --- | --- |
| Physical medium | Copper loop | 2.4 GHz radio |
| Modulation | Bell 202 FSK (1200/2200 Hz) | O-QPSK DSSS (IEEE 802.15.4) |
| Data rate | 1200 bps | 250 kbps (raw radio rate) |
| Topology | Point-to-point / multidrop | Mesh (also star-mesh) |
| Power | Loop-powered | Battery, energy harvesting, or line power |
| Access method | Master/slave polling | TDMA with channel hopping |
| Application layer | HART commands | Same HART commands (plus wireless-specific commands) |
| Standard | IEC 61158 (Type 20), HART 5–7 | HART 7, IEC 62591 |

**Note:** WirelessHART commands are HART Universal, Common Practice, and Device-Specific commands, with additional network-management commands (in the 768–1023 range and others) for joining, link/superframe configuration, and diagnostics.

### Network Architecture

A WirelessHART network consists of the following components:

**Network Components**

- **Field Devices:** Wireless sensors and actuators that measure or act on the process. Every field device must be able to route packets for its neighbors (except devices explicitly configured as non-routing, which the standard permits in limited cases).
- **Gateway:** Connects the wireless network to the plant's wired network (Ethernet, Modbus, OPC UA, etc.) and to host systems. It acts as the bridge between the wireless side and the host side.
- **Network Manager:** A software entity (usually embedded in the gateway, though it may be separate) responsible for network formation, scheduling, routing, bandwidth allocation, and health monitoring. It is the "brain" of the network.
- **Security Manager:** Generates, stores, and distributes cryptographic keys (join keys, network keys, session keys). Usually co-located with the gateway/network manager.
- **Access Points:** Gateway radios that provide the gateway's connection points into the wireless mesh. Multiple access points improve throughput and provide redundancy.
- **Handheld / Adapter Devices:** A handheld is a portable configuration tool; a WirelessHART adapter retrofits a wired HART device with a wireless interface (e.g., screwed onto a 4–20 mA/HART transmitter).
- **Router Devices:** Dedicated routers (line-powered, no sensor) sometimes deployed to reinforce coverage.

### Diagram: Logical Architecture

```mermaid
flowchart TD
    Host["Host Application / DCS / Asset Manager"] --- GW["Gateway"]
    GW --- NM["Network Manager"]
    GW --- SM["Security Manager"]
    GW --- AP1["Access Point 1"]
    GW --- AP2["Access Point 2"]
    AP1 --- F1["Field Device 1"]
    AP1 --- F2["Field Device 2"]
    AP2 --- F3["Field Device 3"]
    F1 --- F2
    F2 --- F4["Field Device 4"]
    F3 --- F4
    F4 --- F5["Field Device 5"]
    F5 --- AD["Adapter + Wired HART Device"]
    HH["Handheld"] -.-> F1
```

### Protocol Stack

WirelessHART follows a layered model loosely aligned with the OSI reference model (layers 1, 2, 3, 4, and 7 are defined).

| Layer | WirelessHART Function |
| --- | --- |
| Application (7) | HART command-oriented protocol; device commands, response codes, data types |
| Transport (4) | Reliable end-to-end delivery with acknowledgement, optional block transfer, auto-segmentation |
| Network (3) | Graph and source routing, mesh forwarding, session-based security |
| Data Link (2) | TDMA, time slots (10 ms), channel hopping, superframes, links, MAC-level ACK, CRC-16, MIC |
| Physical (1) | IEEE 802.15.4-2006 2.4 GHz DSSS, O-QPSK, 250 kbps, 15 channels |

### Physical Layer

- **Frequency band:** 2.4–2.4835 GHz ISM.
- **Channels:** 15 channels (11–25) spaced 5 MHz apart, each 2 MHz wide. Individual channels can be blacklisted.
- **Modulation:** Offset QPSK with direct-sequence spread spectrum (DSSS).
- **Raw data rate:** 250 kbps.
- **Maximum packet size:** 127 bytes at the physical layer (payload available to upper layers is smaller after headers, security overhead, and MIC).
- **Transmit power:** Configurable, commonly between −10 dBm and +10 dBm; regulatory limits and intrinsic safety requirements influence the maximum used.
- **Receiver sensitivity:** Typically around −85 dBm or better (device specific).
- **Range:** Line-of-sight ranges of up to about 250 m are commonly cited for outdoor use; in dense plants, effective hop distances are typically much shorter (tens of meters) and vary with obstructions.

### Data Link Layer: TDMA and Channel Hopping

The data link layer is the core of WirelessHART's determinism.

#### Time Slots

Time is divided into fixed **10 ms slots**. Within a single slot, a complete transaction takes place: the transmitter sends a packet, the receiver returns an acknowledgement (ACK), and both then idle until the next slot. Network-wide time synchronization keeps all devices aligned to within about 1 ms. Devices correct clock drift using timing information carried in ACK frames.

#### Absolute Slot Number (ASN)

Every slot has a global **Absolute Slot Number**, a counter that started at network formation and increments every 10 ms. It is used to determine channel selection and superframe positioning.

#### Superframes and Links

- **Superframe:** A repeating collection of slots with a fixed cycle length. A device may participate in several superframes with different lengths (fast for high-rate data, slow for low-rate data).
- **Link:** A scheduled communication opportunity, defined by: superframe, slot offset, channel offset, neighbor, and link type (transmit, receive, or shared/contention).
- **Shared links:** Used for join requests, advertisements, and network-management traffic, where CSMA-like back-off may be applied to reduce collisions.

#### Channel Hopping

The physical channel used in each slot is computed as:

$$\text{Channel} = \text{HopTable}\left[(\text{ASN} + \text{ChannelOffset}) \bmod N_{ch}\right]$$

where $N_{ch}$ is the number of enabled channels (up to 15) and the hop table is the ordered list of usable channels. This produces:

- Frequency diversity (resilience to narrowband interference and multipath fading).
- Coexistence with Wi-Fi and Bluetooth, especially when channels overlapping strong interferers are blacklisted.

**Note:** Because each link is defined by a (slot, channel offset) pair, multiple transmissions can occur in the same slot on different channel offsets, enabling spatial and frequency reuse.

#### Frame Structure (Conceptual)

```plaintext
Data-link PDU (conceptual layout):
+-------------+-----------+------------------+-----------+-------+
| PHY header  | DLL header| Network/Transport| Payload   |  MIC  | CRC-16
| (preamble,  | (addresses| headers +        | (HART     | (4 B) |
|  length)    |  seq, etc)| security fields  |  command) |       |
+-------------+-----------+------------------+-----------+-------+
```

The exact field layout is defined by the HCF specifications; the representation above is conceptual.

### Network Layer: Routing

WirelessHART supports two routing mechanisms:

**Graph Routing**

- The Network Manager defines directed graphs that list the neighbors to which a device may forward a packet for a given destination.
- Multiple next-hop options provide path redundancy: if one link fails, the device retries via another neighbor in the graph.
- Graph routing is the primary mechanism for normal process data.

**Source Routing**

- The full route is embedded in the packet header as an ordered list of nodes.
- It provides no built-in redundancy (a single failed hop breaks delivery) and is mainly used for diagnostics, network-manager-to-device commands, and troubleshooting.

**Routing Behaviors**

- **Uplink graph:** Paths from devices toward the gateway.
- **Downlink graph:** Paths from the gateway toward devices.
- **Broadcast graph:** Used to distribute network-wide messages.
- **Retries:** A device retransmits over the same link, then alternates to a redundant link on a different path/channel, improving delivery probability.

### Transport Layer

- Provides end-to-end acknowledged and unacknowledged delivery between the gateway and the field device.
- Supports auto-segmented transfer for payloads larger than a single packet.
- Reliability tracked via sequence numbers and timeouts at the transport level.

### Application Layer

The application layer uses HART commands. Key concepts:

- **Universal commands** (e.g., Command 0: Read Unique Identifier; Command 1: Read Primary Variable).
- **Common-practice commands** supported by many devices.
- **Device-specific commands** for vendor features.
- **Wireless-specific commands** used for network join, superframe/link configuration, neighbor health, and power reporting.
- **Burst mode:** Devices publish process data periodically without being polled, which is the most common WirelessHART operating mode and is efficient for battery devices.
- **Event notification:** Devices can report alarms or status changes asynchronously.
- **Device Description (DD/EDD/FDI):** Same descriptor technologies as wired HART make integration into asset-management systems straightforward.

### Network Formation and Device Joining

The join procedure is:

1. **Network advertisement:** The gateway and already-joined devices send advertisement packets containing network ID, time synchronization information, and join-related parameters.
2. **Listening:** A new device powers up and listens on channels to discover advertisements and synchronize its clock.
3. **Join request:** The device sends a join request (encrypted with its **join key**) to the Network Manager via an advertising neighbor.
4. **Authentication:** The Network Manager and Security Manager verify the request using the device's join key and device identity.
5. **Provisioning:** The Network Manager allocates a network address (nickname), sets up superframes and links, and defines the graphs the device uses.
6. **Session establishment:** Session keys are created for gateway-device and network-manager-device communication.
7. **Operation:** The device begins sending data per its publishing schedule.

Devices are typically pre-provisioned with the **Network ID** and **Join Key** by a handheld communicator (via a wired maintenance port or infrared/HART connection) or through an over-the-air provisioning process.

### Security Model

Security is not optional in WirelessHART. Core elements:

| Mechanism | Description |
| --- | --- |
| AES-128 | Block cipher used in CCM* mode for encryption and authentication |
| MIC | Message Integrity Code appended to packets to detect tampering |
| Join Key | Shared secret used to authenticate a device to the network at join time |
| Network Key | Shared key used at the data-link layer for hop-by-hop authentication |
| Session Keys | Unique per device pair (e.g., gateway–device, network manager–device) for end-to-end protection |
| Nonce | Built from ASN and source address to prevent replay |
| Key rotation | Keys can be updated periodically by the Security Manager |

**Two authentication levels**

- **Hop-by-hop (data link):** Each hop verifies the packet using the Network Key, so foreign or unauthenticated devices cannot inject traffic.
- **End-to-end (network/transport):** Session keys authenticate and encrypt the payload between endpoints, so intermediate routers cannot read or modify the application data.

**Security Considerations**

- Join keys should be unique per device and stored securely; default or shared join keys weaken the model.
- Physical access to devices and handhelds remains a risk, since keys are stored on them.
- Denial-of-service through jamming is not preventable by cryptography; channel hopping and blacklisting reduce (but do not eliminate) its effect.

### Power Management

Battery-powered devices dominate WirelessHART deployments. Design features supporting long battery life:

- **Scheduled communication:** The radio wakes only for assigned slots, spending most time in sleep.
- **Configurable publish interval:** Slower update rates dramatically extend battery life.
- **Energy-aware routing:** Routing graphs can favor line-powered or well-powered neighbors to relay traffic.
- **Power supply options:** Primary lithium thionyl chloride cells (multi-year life is typical), energy harvesting (solar, thermal, vibration) with storage, or line power for routers.

A useful first-order model for average current is:

$$I_{avg} = \frac{I_{tx} t_{tx} + I_{rx} t_{rx} + I_{sleep} t_{sleep}}{T}$$

where $T$ is the update period and each $t$ term is the time spent in the respective state per period. Battery life is then approximately:

$$L \approx \frac{C_{battery}}{I_{avg}}$$

Real battery life additionally depends on temperature, self-discharge, and the number of neighbors routed through the device (results vary by device and deployment).

**Example**

A device with a 19 Ah battery, a 1 s update rate, and an average current of 100 µA yields:

$$L \approx \frac{19\ \text{Ah}}{100\ \mu\text{A}} = \frac{19}{0.0001}\ \text{h} = 190{,}000\ \text{h} \approx 21.7\ \text{years}$$

This is an idealized figure; practical lifetimes are far shorter because of derating, routing load, and self-discharge, and the average current at a 1 s update rate is typically much higher than 100 µA.

### Timing, Latency, and Throughput

- **Slot duration:** 10 ms.
- **Update rate:** Configurable from 1 s up to 3600 s (1 h) per the standard's usual range; faster rates consume more bandwidth and energy.
- **Latency:** Increases per hop; each hop adds at least one slot of delay, and typical multi-hop latencies range from tens of milliseconds to a few seconds depending on schedule design. [Inference] Real values depend on scheduling and hop count.
- **Network capacity:** Limited by the number of available slots and channels. Common commercial gateways support on the order of 100 or more devices per network, with larger figures achieved using multiple access points (vendor specific).

The theoretical slot capacity per second per channel offset is:

$$N_{slots/s} = \frac{1}{0.010\ \text{s}} = 100\ \text{slots/s}$$

With up to 15 channels usable simultaneously, the raw upper bound is $15 \times 100 = 1500$ link opportunities per second, before protocol overhead, retries, and management traffic.

### Coexistence and Interference

The 2.4 GHz band is crowded (Wi-Fi, Bluetooth, microwave ovens, other 802.15.4 networks such as ISA100.11a). Mitigation techniques:

- **Channel hopping** over up to 15 channels.
- **Channel blacklisting** to avoid persistently noisy channels.
- **Mesh redundancy** so a degraded link is bypassed.
- **Low duty cycle**, since devices transmit only in short scheduled bursts.
- **Site survey / spectrum analysis** before deployment.
- **Antenna placement and polarization** choices.

Both WirelessHART and ISA100.11a are based on IEEE 802.15.4 and can share the environment, but they are not interoperable at the protocol level.

### Deployment and Design Guidelines

**Design Steps**

1. **Define requirements:** Measurement points, update rates, latency tolerance, criticality.
2. **Site survey:** Identify obstructions (tanks, steel structures, pipe racks), interference sources, and hazardous areas.
3. **Gateway placement:** Central, elevated, with clear paths and possibly multiple access points.
4. **Ensure connectivity density:** Design so each device has at least three neighbors (a commonly cited rule of thumb; typically, one of those should be a path directly to the gateway or an access point) to provide path redundancy.
5. **Add routers where needed:** Line-powered routers strengthen sparse areas.
6. **Provision devices:** Set Network ID and Join Key; verify on the gateway.
7. **Commission and verify:** Check signal quality (RSSI), path stability, and reliability statistics in the Network Manager.
8. **Monitor continuously:** Track battery status, neighbor counts, packet-loss trends.

**Common Practices**

- Place devices with strong signal reserve rather than at the marginal edge.
- Avoid mounting antennas flush against metal.
- Keep the gateway's network within manageable size and split large plants into multiple networks.
- Use a consistent, documented tag and Network ID scheme.

### Typical Applications

- Tank level, temperature, and pressure monitoring.
- Corrosion and erosion monitoring.
- Vibration and condition monitoring of rotating equipment.
- Steam trap and valve position monitoring.
- Safety shower and eyewash station alarms.
- Wellhead and remote-site telemetry.
- Environmental and emission monitoring.
- Asset health diagnostics of legacy HART devices via adapters.

**Not Recommended For**

- Safety-critical trips (SIL-rated functions) requiring guaranteed low latency, although wireless can be used for related monitoring.
- Fast closed-loop control with tight timing constraints, such as sub-second loops, because of multi-hop latency and update-rate limits. [Inference] Some slow supervisory or non-critical control loops with update intervals of several seconds have been implemented successfully.

### Comparison with Other Wireless Industrial Standards

| Feature | WirelessHART | ISA100.11a | Wi-Fi (802.11) | Bluetooth LE |
| --- | --- | --- | --- | --- |
| Standard | IEC 62591 | IEC 62734 | IEEE 802.11 | Bluetooth SIG |
| PHY | 802.15.4 | 802.15.4 | 802.11 | BLE PHY |
| Topology | Mesh | Mesh / star | Infrastructure | Star / mesh (Mesh profile) |
| Access method | TDMA + hopping | TDMA + hopping (flexible) | CSMA/CA | Connection events |
| Determinism | High | High | Low–medium | Medium |
| Application layer | HART | Multiple (HART, others) | IP-based | GATT |
| Typical use | Process monitoring | Process monitoring / control | High-bandwidth | Short-range, low power |

### Example: Configuring a Publishing Device

The following is a conceptual example (values illustrative; consult the device and gateway documentation for actual procedures).

**Example**

1. Connect a handheld to the device and set:
   - Network ID: `12345`
   - Join Key: `DEADBEEF-CAFEBABE-01234567-89ABCDEF` (128-bit, example only)
   - Tag: `TT-101`
2. Power on the device within range of the gateway.
3. On the gateway, confirm the device appears under "Joined Devices."
4. Set the publish (burst) rate to 4 seconds for Command 3 (Read Dynamic Variables and Loop Current).
5. Verify neighbors and signal quality.

**Output**

```plaintext
Device: TT-101          Status: Operational
Neighbors: 4            Reliability (24h): 99.7 %
Publish rate: 4 s       Battery: Good (est. 6.5 y)
Path stability: 96 %    Join time: 00:03:12
```

The output above is illustrative of typical gateway diagnostics; the exact display and metrics differ across vendors.

### Integration with Host Systems

The gateway exposes data to plant systems via:

- **Modbus TCP/RTU** register mapping.
- **OPC UA / OPC DA** servers.
- **HART-IP** for HART-aware asset-management applications.
- **EtherNet/IP, PROFINET, or Foundation Fieldbus HSE** in some vendor gateways.
- **Web interface** for configuration and diagnostics.
- **FDI/EDD** packages enabling device integration into control systems.

### Diagnostics and Troubleshooting

**Common Symptoms and Checks**

| Symptom | Possible Causes | Actions |
| --- | --- | --- |
| Device fails to join | Wrong Network ID/Join Key, out of range, gateway not accepting joins | Verify credentials, move closer, enable join mode |
| Low reliability | Interference, few neighbors, obstructions | Add routers, blacklist channels, relocate antennas |
| Short battery life | High update rate, heavy routing load, low temperature | Reduce rate, rebalance routing, use larger battery |
| High latency | Many hops, congested schedule | Add access points, redesign topology |
| Frequent path changes | Marginal links | Improve signal strength, add redundancy |

**Diagnostic Metrics to Monitor**

- Received Signal Strength Indicator (RSSI) per neighbor.
- Path stability and packet success rate.
- Number of neighbors and graph membership.
- Battery voltage and estimated remaining life.
- Join/leave events and time-sync status.

### Standards and Governance

- **HART Communication Foundation (HCF)** originally developed and maintained the specification, now part of the FieldComm Group.
- **IEC 62591:** International standard for WirelessHART (industrial networks — wireless communication network and communication profiles).
- **IEC 61158 / IEC 61784:** Broader fieldbus standards families that include HART-related profiles.
- **IEEE 802.15.4:** Underlying radio standard.

### Advantages and Limitations

**Advantages**

- Substantially reduced wiring and installation effort.
- Backward-compatible with HART tools and workflows.
- Strong, mandatory security.
- Self-healing mesh improves resilience.
- Interoperability certified through FieldComm Group testing.

**Limitations**

- Limited bandwidth and update rate compared to wired networks.
- Latency accumulates with hop count.
- Shared 2.4 GHz band exposes it to interference.
- Battery replacement is required over the device lifetime.
- Not suitable for high-speed or safety-critical control.

### Key Terms

| Term | Meaning |
| --- | --- |
| ASN | Absolute Slot Number, the global slot counter |
| Superframe | Repeating group of time slots |
| Link | A scheduled (slot, channel offset, neighbor) communication opportunity |
| Graph | Set of directed paths for redundant routing |
| Nickname | Short network address assigned at join |
| Burst mode | Periodic unsolicited publishing of process data |
| Join Key | Credential authorizing a device to join |
| MIC | Message Integrity Code |

**Conclusion**

WirelessHART brings the HART application model to a secure, time-synchronized, channel-hopping mesh network built on IEEE 802.15.4 radios. It enables cost-effective monitoring and slow control in locations where wiring is impractical, while preserving compatibility with existing HART devices, tools, and practices. Success depends on sound network design (adequate neighbor density, gateway placement), interference management, and realistic expectations about update rates and latency. Behavior and performance figures cited here can vary by vendor implementation, plant environment, and specification revision.

**Related Topics**

- HART Protocol Fundamentals (4–20 mA with FSK signaling)
- HART-IP and HART Command Structure
- ISA100.11a and Comparison with WirelessHART
- IEEE 802.15.4 Physical and MAC Layers
- Time-Synchronized Channel Hopping (TSCH) and 6TiSCH
- Wireless Site Surveys and Spectrum Analysis
- Industrial Wireless Security and Key Management
- WirelessHART Adapters and Retrofit Strategies
- Gateway Integration via Modbus and OPC UA
- Battery Life Estimation and Energy Harvesting
- FDI and EDD Device Integration