## Remote Site and WAN Connectivity


### Purpose and Scope

Remote site and wide-area network (WAN) connectivity links geographically dispersed industrial assets (pump stations, wellheads, substations, pipelines, wind and solar farms, water and wastewater facilities, rail wayside equipment, remote plants) to central control rooms, regional operations centers, and enterprise systems. The design problem is to carry control, telemetry, safety-related, video, voice, engineering, and remote-access traffic across links that are slower, less reliable, more expensive, and less trusted than a plant LAN.

Remote industrial connectivity differs from campus and plant design in several ways:

- **Link characteristics vary by orders of magnitude.** Serial radio and narrowband links operate at a few kbit/s, while carrier Ethernet and fiber provide hundreds of Mbit/s or more.
- **Links are often provided by third parties** (carriers, utilities, satellite operators) whose service levels, outage behavior, and maintenance windows are outside the operator's control.
- **Sites are unattended.** Failure recovery, remote diagnostics, and out-of-band management must work without a technician on site.
- **Latency and loss are higher and more variable**, which interacts with polling cycles, TCP behavior, and protocol timeouts.
- **Power is constrained at some sites** (solar, battery, cellular-only), which drives device selection and traffic minimization.
- **Security exposure is greater.** The WAN crosses networks the operator does not own, and remote sites may have limited physical security.
- **Lifecycle is long.** Remote installations are expensive to revisit, so equipment and carrier technology choices must tolerate technology sunsets (for example, retirement of legacy cellular generations and leased-line services).

**Key Points**

- Start from the application requirement (data volume, polling or reporting rate, latency tolerance, availability target) and choose the WAN technology that meets it, not the reverse.
- Use report-by-exception protocols and local processing at remote sites to reduce WAN load.
- Design each remote site as a self-sufficient security zone with a defined conduit back to the center, terminated at a controlled aggregation point.
- Build in link diversity (two carriers, or two technologies) for important sites, and verify that the two paths do not share a common failure point.
- Account for encapsulation overhead, TCP behavior over high-latency links, and carrier-specific limits such as data caps and idle timeouts.
- Provide out-of-band management and monitoring so that failed links can be diagnosed and repaired remotely.
- Plan lifecycle risk: carrier technology retirement, firmware support, and spare-part logistics.

---

### Remote Site Architecture Patterns

#### Common Topologies

| Topology | Description | Typical use | Considerations |
| --- | --- | --- | --- |
| Point-to-point | Dedicated link between one remote site and the control center | Critical single sites, pipeline compressor stations | Simple and predictable, but costly at scale. |
| Hub-and-spoke | Many remote sites connect to one or more central aggregation points | SCADA with a master station, water utilities, oil and gas | Aggregation point is a concentration of risk. Needs redundancy and capacity sizing. |
| Dual-hub (redundant hub-and-spoke) | Each remote connects to two aggregation points in different locations | High-availability SCADA | Doubles tunnels and routing state. Supports disaster recovery. |
| Partial or full mesh | Remote sites connect directly to each other | Peer-to-peer exchange (for example, substation to substation protection signaling) | Operationally complex. Used where latency or autonomy requires it. |
| Multipoint radio (point-to-multipoint) | One master radio communicates with many remote radios | Legacy telemetry, polling-based SCADA | Shared medium. Poll cycle depends on number of remotes. |
| Ring (carrier or private fiber) | Remote sites on a fiber ring with protection switching | Utility and transport networks | Fast recovery. Requires physical diversity. |
| Hybrid | Combination of the above across regions | Large geographically distributed enterprises | Needs consistent addressing, routing, and security policy. |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" role="img">
<title>(svg_diagram) Hub-and-Spoke Remote Site WAN with Dual Aggregation</title>
<rect x="0" y="0" width="900" height="340" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">(svg_diagram) Hub-and-Spoke Remote Site WAN with Dual Aggregation</text>
<rect x="330" y="50" width="240" height="70" fill="#a8d0f0" stroke="#333" />
<text x="450" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Control Center</text>
<text x="450" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">SCADA masters, historian, IDMZ</text>
<rect x="150" y="150" width="160" height="55" fill="#f4c27a" stroke="#333" />
<text x="230" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Aggregation Hub A</text>
<text x="230" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">VPN concentrator, firewall</text>
<rect x="590" y="150" width="160" height="55" fill="#f4c27a" stroke="#333" />
<text x="670" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Aggregation Hub B</text>
<text x="670" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">VPN concentrator, firewall</text>
<line x1="400" y1="120" x2="260" y2="150" stroke="#333" />
<line x1="500" y1="120" x2="640" y2="150" stroke="#333" />
<rect x="20" y="260" width="130" height="55" fill="#b5e0b0" stroke="#333" />
<text x="85" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Remote Site 1</text>
<text x="85" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Cellular + radio</text>
<rect x="190" y="260" width="130" height="55" fill="#b5e0b0" stroke="#333" />
<text x="255" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Remote Site 2</text>
<text x="255" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Carrier Ethernet</text>
<rect x="360" y="260" width="130" height="55" fill="#b5e0b0" stroke="#333" />
<text x="425" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Remote Site 3</text>
<text x="425" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Satellite</text>
<rect x="530" y="260" width="130" height="55" fill="#b5e0b0" stroke="#333" />
<text x="595" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Remote Site 4</text>
<text x="595" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Fiber</text>
<rect x="700" y="260" width="130" height="55" fill="#b5e0b0" stroke="#333" />
<text x="765" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Remote Site 5</text>
<text x="765" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Cellular (dual SIM)</text>
<line x1="230" y1="205" x2="85" y2="260" stroke="#333" />
<line x1="230" y1="205" x2="255" y2="260" stroke="#333" />
<line x1="230" y1="205" x2="425" y2="260" stroke="#333" />
<line x1="670" y1="205" x2="425" y2="260" stroke="#999" stroke-dasharray="6,4" />
<line x1="670" y1="205" x2="595" y2="260" stroke="#333" />
<line x1="670" y1="205" x2="765" y2="260" stroke="#333" />
<line x1="670" y1="205" x2="255" y2="260" stroke="#999" stroke-dasharray="6,4" />
<text x="450" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Solid: primary tunnel. Dashed: backup tunnel to the second hub.</text>
</svg>

#### Typical Remote Site Contents

A remote site generally contains:

- A **field controller** (RTU, PLC, or small DCS node) with local I/O.
- A **local network** (unmanaged or managed switch, possibly a ring) for controllers, HMIs, cameras, and instruments.
- A **WAN edge device** (router, cellular gateway, radio, or firewall) that terminates the carrier link and VPN.
- **Power systems** (mains with battery or UPS, or solar with battery) and monitoring.
- **Out-of-band access** (cellular modem or console server) for management.
- **Physical security** (door contacts, cameras, intrusion detection) reporting through the same WAN.

Treat the remote site as a security zone with a single, controlled conduit to the center. Avoid designs where field devices connect individually to the WAN with no local policy point.

---

### WAN Technology Options

#### Technology Comparison

| Technology | Typical bandwidth | Typical latency | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Private fiber (owned or leased dark fiber) | 1 to 100 Gbit/s | Under 5 ms regional | High capacity, low latency, full control | Capital cost, right-of-way, long build time |
| Carrier Ethernet / MPLS VPN (carrier-managed) | 1 Mbit/s to 10 Gbit/s | 5 to 50 ms | SLA-backed, QoS classes, private routing | Recurring cost, availability limited by carrier footprint |
| Leased line and legacy TDM (T1/E1, serial) | 64 kbit/s to a few Mbit/s | Low | Deterministic | Being retired in many regions; verify carrier plans [availability varies by region] |
| Broadband internet (cable, DSL, fiber access) | 10 Mbit/s to 1 Gbit/s | 10 to 60 ms | Low cost, widely available | No guaranteed SLA, shared infrastructure, requires VPN |
| Cellular (LTE, 5G) | 1 to several hundred Mbit/s | 30 to 100 ms typical | Fast deployment, wide coverage | Variable capacity, coverage dependent, data caps, carrier NAT |
| LPWAN and narrowband cellular (LTE-M, NB-IoT) | Tens to hundreds of kbit/s | 100 ms to seconds | Low power, small messages | Very low bandwidth, limited payload and update rate |
| Licensed narrowband radio (VHF, UHF, 900 MHz, 450 MHz) | 4.8 to 100+ kbit/s | Tens to hundreds of ms | Operator-owned, no recurring fee | Spectrum licensing, shared medium, low throughput |
| Unlicensed radio (ISM 900 MHz, 2.4 and 5 GHz) | 100 kbit/s to hundreds of Mbit/s | Low | Low cost, flexible | Interference, no protection, line-of-sight constraints |
| Microwave point-to-point | 10 Mbit/s to several Gbit/s | Low (sub-ms to a few ms) | Backbone-grade capacity without fiber | Licensing, alignment, weather fade, line of sight |
| Satellite (GEO) | 1 to 100+ Mbit/s | 500 to 700 ms round trip | Coverage anywhere | High latency, rain fade, cost per bit |
| Satellite (LEO) | 10 to 200+ Mbit/s | 20 to 80 ms | Lower latency than GEO, broad coverage | Service terms vary, terminal power and sky view requirements [varies by provider] |
| Power line carrier (PLC) | kbit/s to Mbit/s | Variable | Reuses utility lines | Utility-specific, noise sensitive |

The figures are representative ranges, and actual values depend on provider, configuration, and conditions.

#### Selection Criteria

| Criterion | Questions to answer |
| --- | --- |
| Data volume | How many bytes per day does each site send and receive? Is video included? |
| Latency tolerance | Does any function (protection, interlock, closed-loop control) require tight, bounded delay? |
| Availability target | What is the allowed annual downtime? What is the consequence of loss? |
| Coverage | Which technologies physically reach the site? |
| Power | Is mains power available, or must the link run on a small solar and battery system? |
| Cost model | Capital vs recurring cost, per-megabyte billing, number of sites. |
| Security and ownership | Must the operator own the medium? Is carrier trust acceptable? |
| Lifecycle | Is the technology scheduled for retirement? Are devices supported for the asset lifetime? |
| Scalability | How many sites will join, and at what rate? |
| Operations | Who maintains the link, and what is the repair time? |

---

### Traffic Characteristics and Capacity Planning

#### Typical Remote Traffic Classes

| Class | Example | Pattern | Sensitivity |
| --- | --- | --- | --- |
| Control and protection signaling | Teleprotection, interlocks, SIS status | Small, time-critical, possibly event driven | Very high (latency and availability) |
| Telemetry and SCADA polling or reporting | DNP3, IEC 60870-5-104, Modbus, OPC UA | Periodic or by exception | High |
| Alarms and events | Alarm and SOE records | Bursty | High |
| Historian backfill | Buffered data after outages | Large bursts | Medium (can be rate-limited) |
| Remote engineering and programming | PLC project download, configuration | Large, interactive | Medium |
| Video and physical security | CCTV, access control | Continuous high bandwidth | Medium, often limited to event clips |
| Voice and push-to-talk | VoIP, radio over IP | Constant small packets | High for jitter |
| Management and monitoring | SNMP, syslog, NTP | Small, periodic | Low to medium |
| Patching and firmware | Software updates | Large, infrequent | Low (scheduled) |

#### Polling Cycle Calculation

For a master station polling remote sites over a shared or serial medium, the poll cycle time grows with the number of sites. For $N$ remotes, each requiring a request and response exchange:

$$T_{cycle} = \sum_{i=1}^{N} \left( t_{req,i} + t_{turn,i} + t_{resp,i} + t_{gap} \right)$$

where $t_{req}$ and $t_{resp}$ are the transmission times, $t_{turn}$ is the remote's processing (and radio turnaround) time, and $t_{gap}$ is the inter-message gap. The transmission time of $L$ bytes on a link of rate $C$ bit/s with $b$ bits per byte on the wire (10 for asynchronous serial with start and stop bits) is:

$$t = \frac{L \cdot b}{C}$$

**Example**

A 9600 bit/s licensed radio polls 40 remotes. Each request is 12 bytes and each response is 60 bytes, at 10 bits per byte. Radio turnaround and processing are 80 ms per exchange, and inter-message gap is 20 ms:

- Request: $12 \times 10 / 9600 = 12.5$ ms.
- Response: $60 \times 10 / 9600 = 62.5$ ms.
- Per remote: $12.5 + 80 + 62.5 + 20 = 175$ ms.
- Cycle for 40 remotes: $40 \times 175 = 7{,}000$ ms = 7 seconds.

If each remote must update at least every 5 seconds, the design fails. Options include splitting the system across two radio channels (halving the cycle to 3.5 s), using report-by-exception to reduce traffic, or moving to a higher-rate radio.

#### Report by Exception

Exception-based reporting (DNP3 unsolicited responses and event polling, IEC 60870-5-104 spontaneous transmission, MQTT Sparkplug-style publication on change, OPC UA subscriptions with deadband) sends data only when values change beyond a threshold, plus periodic integrity updates. The load becomes:

$$B_{avg} = \frac{n_{events} \cdot L_{event} \cdot 8}{T_{window}} + \frac{L_{integrity} \cdot 8}{T_{integrity}}$$

**Example**

A remote site generates an average of 3 events per minute, each 40 bytes on the wire after overhead, plus a 400-byte integrity poll every 15 minutes:

$$B_{avg} = \frac{3 \times 40 \times 8}{60} + \frac{400 \times 8}{900} = 16 + 3.6 \approx 19.6 \;\text{bit/s}$$

This is orders of magnitude below a cyclic polling design that moves all points every few seconds. The design must still handle **event bursts** (storms of alarms during an upset), so the link and the protocol must buffer and prioritize events appropriately.

#### Overhead and Efficiency

WAN capacity must be derated for encapsulation overhead. For small packets, tunnel overhead can be a large fraction of each frame:

$$\eta = \frac{L_{payload}}{L_{payload} + L_{overhead}}$$

| Encapsulation | Approximate added bytes per packet |
| --- | --- |
| IPv4 + TCP headers | 40 |
| IPv4 + UDP headers | 28 |
| IPsec ESP tunnel mode (typical) | 50 to 80 (varies with cipher, authentication, and padding) |
| GRE | 24 (plus IPsec if protected) |
| PPP/serial framing | A few bytes per frame |
| MPLS label | 4 per label |
| VXLAN | About 50 |
| Cellular radio and carrier overhead | Variable |

**Example**

A DNP3 response with 30 bytes of application data over TCP and IPsec tunnel mode (about 40 + 60 = 100 bytes of overhead):

$$\eta = \frac{30}{30 + 100} \approx 0.23$$

Only 23 percent of the bytes on the carrier link are application data. On a 64 kbit/s link, effective application throughput is roughly 15 kbit/s. Include this derating in all sizing for narrowband links [values approximate; measure on the actual platform].

#### TCP Behavior over WAN Links

TCP throughput of a single connection is limited by the window size and round-trip time:

$$\text{Throughput}_{max} \approx \frac{W}{RTT}$$

The bandwidth-delay product determines the window needed to fill the link:

$$\text{BDP} = C \times RTT$$

**Example**

A 5 Mbit/s GEO satellite link with a 600 ms RTT has a BDP of $5 \times 10^{6} \times 0.6 / 8 = 375{,}000$ bytes. With a classic 64 KB window and no window scaling, a single TCP session achieves at most $65{,}536 \times 8 / 0.6 \approx 874$ kbit/s, about 17 percent of the link. Enabling window scaling, using performance-enhancing proxies, or running multiple sessions improves utilization. Chatty protocols that need many round trips (for example, some file transfer or remote desktop operations) are further slowed by latency.

Additional WAN-specific TCP behaviors:

- **Slow start and retransmission timeouts** make short, bursty sessions inefficient on lossy links.
- **Packet loss** on radio and satellite links is misread by TCP as congestion, reducing throughput.
- **Keepalives** and idle timeouts in carrier NAT devices (cellular gateways) can silently drop long-idle sessions. Configure application or tunnel keepalives at an interval shorter than the carrier's NAT timeout [timeouts vary by carrier].

#### Capacity Formula

Required WAN capacity per site, with growth and utilization ceiling:

$$C_{req} = \frac{(B_{ctrl} + B_{telem} + B_{bulk} + B_{video} + B_{mgmt}) \cdot (1 + g)}{\rho_{target} \cdot \eta}$$

where $\eta$ is the efficiency factor, $g$ the growth allowance, and $\rho_{target}$ the allowed utilization (commonly 50 to 70 percent on shared WAN links as a planning heuristic [design practice, not a standard]).

For a hub aggregating $S$ sites, the aggregate must account for **simultaneous peaks** (for example, a regional power outage causing many sites to report events and back-fill at once):

$$C_{hub} \geq \rho_{sim} \cdot \sum_{s=1}^{S} B_{peak,s}$$

with $\rho_{sim}$ between the statistical coincidence factor and 1.0. Use 1.0 for fail-safe sizing of critical aggregation links.

---

### Protocols for Remote Telemetry

| Protocol | Transport | Characteristics | WAN suitability |
| --- | --- | --- | --- |
| DNP3 (IEEE 1815) | Serial, TCP, UDP | Event buffering, unsolicited responses, time-stamped events, secure authentication option | Excellent for low-bandwidth and unreliable links |
| IEC 60870-5-101 / 104 | Serial (101), TCP (104) | Spontaneous transmission, general interrogation, time-tagged events | Widely used in power systems |
| Modbus RTU / TCP | Serial / TCP | Simple polling, no native event buffering or timestamps | Poor for WAN unless wrapped by a gateway |
| OPC UA | TCP, HTTPS, PubSub over UDP or MQTT | Subscriptions, deadband, secure by design | Good over adequate links; verbose in discovery and session setup |
| MQTT and Sparkplug | TCP (TLS) | Publish/subscribe, small headers, store-and-forward via broker, last-will messages | Very good for constrained and intermittent links |
| IEC 61850 MMS / R-GOOSE / R-SV | TCP / UDP routed | Substation to control center, routable GOOSE and SV variants | Used for utility WAN, requires careful latency and security design |
| EtherNet/IP and PROFINET | Ethernet | Real-time cyclic I/O | Not designed for WAN; keep within the local site |
| HART-IP, BACnet/IP | TCP/UDP | Asset management and building systems | Typically bridged by gateways |
| SNMP, syslog, NTP | UDP | Monitoring and time | Small; use secure variants where available |

Design implications:

- **Do not extend real-time cyclic Ethernet protocols across a WAN.** Terminate them at the local controller and exchange data through supervisory protocols (DNP3, IEC 104, OPC UA, MQTT).
- Prefer protocols with **timestamped local event buffering**, so data is not lost during link outages and chronology is preserved.
- Use **store-and-forward** at the remote site (RTU buffering, edge gateway, local historian) so outages cause delayed data, not lost data.
- Use **protocol-appropriate timeouts** that exceed worst-case WAN latency plus retransmission, so transient delays do not cause false communication failures.

---

### Remote Site Local Design

#### Autonomy

A remote site should continue safe operation when the WAN is down:

- Local control logic runs on the field controller, with setpoints and alarms stored locally.
- Safety functions do not depend on the WAN.
- Local HMI or a local indication panel gives technicians visibility during a visit.
- Data is **buffered** (RTU event log, edge gateway storage) for the duration of the longest expected outage, with capacity calculated from the data rate:

$$V_{buffer} = B_{avg} \cdot T_{outage,max} / 8$$

**Example**

An edge gateway records 25 kbit/s of telemetry and video-event metadata. To buffer a 72-hour outage:

$$V_{buffer} = \frac{25{,}000 \times 72 \times 3600}{8} = 810{,}000{,}000 \;\text{bytes} \approx 810 \;\text{MB}$$

Storage of a few GB, with a retention policy that discards the lowest-priority data first, is adequate. Confirm that the backfill after reconnection does not exceed link capacity (see the historian catch-up calculation in related topics).

#### Local Network and Addressing

- Use a **non-overlapping, hierarchical IP scheme** across all sites so routes summarize at the hub. Reserve a block per site (for example, a `/24` or `/23` out of a regional `/16`).
- Use **NAT only where necessary** (for example, identical OEM skids). Prefer routed designs, because NAT complicates diagnostics and some protocols.
- Keep **VLAN scope local**. Never extend Layer 2 across the WAN, because broadcast, spanning-tree, and failure domains would span sites. Use Layer 3 routing between sites.
- Keep **multicast local** unless a documented requirement exists.

#### Power and Environment

- Size the WAN edge device and radios for the **site's power budget**, including peak transmit current for cellular and radio modems.
- Select **wide-temperature, industrial-rated** equipment, and consider surge and lightning protection on antenna and power lines.
- Provide **battery runtime** at least equal to the link and equipment restoration target, and monitor battery state over the WAN.

---

### Redundancy and Link Diversity

#### Levels of Redundancy

| Level | Technique | Protects against |
| --- | --- | --- |
| Device | Redundant routers, power supplies | Hardware failure |
| Link | Two physical links to the same carrier | Single link or cable fault |
| Carrier | Two carriers or services | Provider outage |
| Technology | Different media (for example, fiber + cellular, or radio + satellite) | Common-cause failures such as cable cuts or regional carrier outages |
| Path | Physically diverse routes | Backhoe cuts, shared conduit, shared tower |
| Site | Dual aggregation hubs | Hub failure or disaster |

**Verify true diversity.** Two services from different carriers can still share a conduit, a central office, a tower, or the same upstream backbone. Request route maps and shared-risk-group information, and design for the failure of the shared element. Two cellular SIMs on the same tower, or on two carriers that share the same infrastructure, provide limited protection against local tower outages [verify with the carriers].

#### Failover Mechanisms

| Mechanism | Description | Notes |
| --- | --- | --- |
| Dynamic routing (BGP, OSPF) | Routers reroute on neighbor loss | BGP is common with carrier services. Tune timers. Use BFD for fast detection. |
| Static routes with tracking | IP SLA or probes withdraw the primary route when a target is unreachable | Simple, widely used at small sites. |
| VPN dead-peer detection (DPD) | Detects a failed tunnel and switches to a backup | Tune detection time against the application timeout. |
| SD-WAN | Application-aware path selection across multiple links | Useful for hybrid links. Validate against industrial protocol sensitivity. |
| Dual SIM / carrier failover on cellular gateway | Switches SIM or carrier on signal or connectivity loss | Reconnection time can be tens of seconds. |
| Link aggregation | Combines parallel links | Same-carrier use. |
| Bidirectional Forwarding Detection (BFD) | Sub-second link failure detection | Reduces routing convergence time. |

**Design rule:** the failover time must be shorter than the application's communication timeout, or the application will declare a failure and generate alarms or control actions before the backup path takes over:

$$t_{detect} + t_{converge} + t_{rebuild} < T_{app,timeout}$$

where $t_{rebuild}$ includes the time to re-establish VPN tunnels and application sessions.

**Example**

A DNP3 master declares a station offline after 30 seconds without response. A primary cellular link failure is detected through DPD in 20 seconds, followed by 15 seconds to bring up the backup tunnel and re-establish TCP. The total of 35 seconds exceeds the timeout, generating a spurious communication-loss alarm. Reducing DPD to 8 seconds and using a pre-established standby tunnel brings failover under 15 seconds.

#### Availability Calculation

For a site with two independent links of availability $A_1$ and $A_2$ in a parallel arrangement:

$$A_{sys} = 1 - (1 - A_1)(1 - A_2)$$

**Example**

Two links, each with 99.5 percent availability:

$$A_{sys} = 1 - (0.005)(0.005) = 0.999975 = 99.9975\%$$

This corresponds to about 13 minutes of downtime per year, versus about 43.8 hours for a single link. The calculation assumes **independent** failures. Shared failure causes (common power, common tower, same carrier backbone, the same edge router) reduce real availability, so the result is an upper bound, and the single points of failure (the edge device, power) must also be included in a series calculation.

---

### Security Architecture for Remote Connectivity

#### Zone and Conduit Model

Under IEC 62443, the remote site is a zone, the WAN is an untrusted conduit, and the central aggregation point is the entry to the control center zones. Design principles:

- **Encrypt and authenticate** all traffic that crosses a network the operator does not control.
- **Terminate tunnels in a controlled aggregation zone** (a remote-site DMZ or the industrial DMZ), not directly inside the control network.
- **Use default-deny firewalling** at both ends. Permit only the specific protocols, ports, and endpoints required.
- **Avoid direct internet exposure** of any control device. Do not port-forward to PLCs or RTUs.
- **Apply least privilege** to remote access accounts, and use multi-factor authentication.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="900" height="260" role="img">
<title>(svg_diagram) Remote Site Secure Connectivity Zones</title>
<rect x="0" y="0" width="900" height="260" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">(svg_diagram) Remote Site Secure Connectivity Zones</text>
<rect x="20" y="60" width="230" height="150" fill="#b5e0b0" stroke="#333" />
<text x="135" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Remote Site Zone</text>
<text x="135" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">RTU / PLC, local HMI</text>
<text x="135" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Edge gateway, local buffer</text>
<text x="135" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Firewall + VPN router</text>
<text x="135" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Out-of-band modem</text>
<rect x="320" y="90" width="260" height="90" fill="#e8b0b0" stroke="#333" />
<text x="450" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Untrusted WAN</text>
<text x="450" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Carrier, internet, radio, satellite</text>
<text x="450" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Encrypted tunnel (IPsec / TLS)</text>
<rect x="650" y="60" width="230" height="150" fill="#a8d0f0" stroke="#333" />
<text x="765" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Control Center</text>
<text x="765" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">VPN concentrator in DMZ</text>
<text x="765" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Firewall, IDS, monitoring</text>
<text x="765" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">SCADA masters, historian</text>
<text x="765" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Remote access broker</text>
<line x1="250" y1="135" x2="320" y2="135" stroke="#333" />
<line x1="580" y1="135" x2="650" y2="135" stroke="#333" />
<text x="450" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Conduits: only documented protocols and endpoints permitted at each boundary</text>
</svg>

#### Encryption Options

| Mechanism | Layer | Typical use | Notes |
| --- | --- | --- | --- |
| IPsec (IKEv2) site-to-site | 3 | Remote site to hub tunnels | Mature, interoperable. Overhead matters on narrowband links. |
| IPsec with GRE or DMVPN-style overlay | 3 | Dynamic mesh among many sites | Supports routing protocols over tunnels. |
| TLS / DTLS for the application | 4 to 7 | MQTT over TLS, OPC UA SecureChannel, DNP3 Secure Authentication with TLS | Protects the specific application, independent of the network. |
| OpenVPN, WireGuard | 3 | Lightweight tunnels on small gateways | WireGuard is lean, but confirm device and compliance support. |
| MACsec (IEEE 802.1AE) | 2 | Link encryption on carrier Ethernet or between switches | Protects Layer 2 hop by hop. |
| Private APN / private cellular | Carrier | Cellular traffic kept off the public internet | Reduces exposure. Does not replace encryption. |
| CIP Security, OPC UA security, DNP3-SA | Application | Device and message authentication | Complements network encryption. |

Select cryptographic algorithms and key lengths according to the applicable standard and the organization's policy, and plan for key and certificate lifecycle (enrollment, renewal, revocation) across potentially thousands of unattended devices. Automated certificate management is a significant operational factor.

#### Remote Access for People and Vendors

- Route engineering and vendor access through a **jump host or privileged access management (PAM) system** in the DMZ, with multi-factor authentication, session recording, and time-limited credentials.
- Do not leave **always-on vendor VPNs** that terminate directly in the control zone.
- Restrict engineering protocol access (programming ports) to named engineering workstations or the jump host.
- Log and forward access events to monitoring.

#### Monitoring and Detection

- Collect firewall, VPN, and device logs centrally, and monitor for tunnel flaps, new devices, and unusual traffic.
- Use passive OT network monitoring at the aggregation point to baseline protocols and flag anomalies.
- Monitor **cellular data usage** to detect abnormal traffic (misconfiguration, compromise, or runaway polling).

---

### Quality of Service and Traffic Management

On shared WAN links, classify and prioritize traffic so critical signals pass first.

| Class | Example traffic | Treatment |
| --- | --- | --- |
| Real-time and protection | Teleprotection, interlocks | Strict priority, small bandwidth guarantee |
| Control and telemetry | DNP3, IEC 104, OPC UA subscriptions | High priority with guaranteed bandwidth |
| Voice and push-to-talk | VoIP | Priority queue, low jitter |
| Management | SNMP, syslog, NTP | Medium priority |
| Video | CCTV | Policed or event-driven, lower priority |
| Bulk | Backfill, file transfer, patches | Low priority, rate-limited, scheduled |

Mechanisms:

- **Classification and marking** (DSCP) at the site edge, with a documented trust boundary.
- **Carrier QoS classes** on MPLS or carrier Ethernet. The marking must match what the carrier honors, and mismatches silently discard markings.
- **Shaping** at the site edge to the committed rate, so the carrier does not drop bursts unpredictably.
- **Policing and rate limits** on video and bulk traffic.
- **Application-level throttling** of backfill, so catch-up after an outage does not starve live data.

QoS is ineffective across the public internet and on links where markings are stripped. For those links, shape and prioritize at the edge, and size capacity conservatively.

**Example**

A 2 Mbit/s carrier Ethernet access circuit has a committed information rate (CIR) of 2 Mbit/s. A router shapes outbound traffic to 1.9 Mbit/s, assigning 20 percent to the priority class (telemetry and control), 30 percent to video, and the remainder to default and bulk. Backfill is limited to 500 kbit/s through a policer. The shaper prevents the carrier from policing drops, and the priority class retains guaranteed service during congestion.

---

### Time Synchronization and Latency Considerations

- **Time-stamped events** (sequence-of-events recording) require synchronized clocks. Use GPS-disciplined clocks at the site or secure NTP/PTP from the center, noting that WAN delay asymmetry degrades NTP accuracy over variable-latency links such as cellular and satellite.
- **Protection and fast-control signals** over WAN require engineered, bounded-latency paths (dedicated fiber, MPLS-TP, or SDH/OTN-style services) and are not suited to best-effort links.
- **Latency budget** for a remote function includes the WAN round trip, encryption processing, protocol timeouts, and polling cycles. Apply the same budgeting principles used for local networks, adding WAN transit and variability.

$$t_{WAN,oneway} = t_{prop} + t_{ser} + t_{queue} + t_{crypto}$$

Propagation delay in fiber is about 5 µs per km, so a 1000 km route contributes roughly 5 ms one-way. GEO satellite adds about 250 ms one-way due to the orbital distance (about 36,000 km up and down). Cellular and radio add scheduling and access delays that vary with load and signal quality.

---

### Cellular Connectivity Specifics

Cellular is the most common remote-site WAN for small and medium installations.

| Topic | Guidance |
| --- | --- |
| Industrial cellular router or gateway | Use industrial-rated hardware with dual SIM, firewall, VPN, watchdog, and remote management. |
| Antenna and signal | Use external, properly mounted antennas, and survey signal strength and quality (RSRP, RSRQ, SINR for LTE) before deployment. Consider MIMO and directional antennas at the cell edge. |
| Carrier selection | Compare coverage at each site per carrier. Use multi-carrier SIMs or eSIM profiles where redundancy matters. |
| APN and addressing | A **private APN** with static or private IP addresses allows mobile-terminated connections (the center initiating to the site) without exposing devices to the internet. Public dynamic addresses behind carrier-grade NAT usually permit only device-initiated connections. |
| Connection model | With CGNAT, the site initiates and maintains a tunnel to the hub, and the center communicates through the tunnel. Configure keepalives below the carrier NAT timeout. |
| Data plans | Choose pooled data plans, monitor usage, and set alerts and caps. Aggressive polling or video can exhaust plans. |
| Technology lifecycle | Confirm the carrier's technology roadmap. Older cellular generations are retired on carrier-defined schedules, and devices locked to retired bands stop working [check current carrier notices for each region]. |
| Latency and jitter | Variable. Measure on site over time, and avoid latency-critical control over cellular. |
| Private 5G and CBRS or local spectrum | Operator-controlled cellular for large sites, with options for URLLC features where supported [availability and maturity vary]. |
| Watchdog and reboot | Configure periodic connectivity checks that restart the modem or switch SIM on failure. |

---

### Satellite Connectivity Specifics

| Topic | GEO | LEO |
| --- | --- | --- |
| Round-trip latency | About 500 to 700 ms | About 20 to 80 ms (varies by provider and routing) |
| Typical use | Remote SCADA, offshore, rural | Remote broadband, backup, video, higher-rate telemetry |
| Weather | Rain fade at Ku and Ka bands | Similar fade effects, mitigated by satellite handoff and diversity |
| Terminal | Fixed dish, aligned once | Phased-array or tracking dish with sky view requirements |
| Power | Moderate | Higher in some terminals, verify against site power [varies by terminal] |
| Pricing | Often per-megabyte or tiered | Subscription tiers, varies |

Design guidance:

- Choose **protocols tolerant of latency** (DNP3 with unsolicited reporting, MQTT, store-and-forward) over chatty polling.
- Use **TCP acceleration** or performance-enhancing proxies where appropriate, noting that they interact with encryption (IPsec encrypts TCP headers, preventing proxy optimization unless the proxy terminates the tunnel).
- Account for **handoff and brief interruptions** on LEO links, and tune session timeouts accordingly.
- Verify provider terms regarding **static addressing, inbound connections, and acceptable use** for industrial telemetry.

---

### Radio and Microwave Specifics

#### Licensed and Unlicensed Radio

- Perform **path analysis** (line of sight, Fresnel zone clearance, fade margin) before deployment.
- Calculate the **link budget**:

$$P_{rx} = P_{tx} + G_{tx} + G_{rx} - L_{path} - L_{cable} - L_{misc}$$

and require a **fade margin** (commonly 10 to 30 dB depending on availability target) above the receiver sensitivity:

$$FM = P_{rx} - S_{rx}$$

- Free-space path loss is:

$$L_{fs}\,(\text{dB}) = 20 \log_{10}(d_{km}) + 20 \log_{10}(f_{MHz}) + 32.44$$

**Example**

A 10 km path at 900 MHz:

$$L_{fs} = 20\log_{10}(10) + 20\log_{10}(900) + 32.44 = 20 + 59.08 + 32.44 = 111.5 \;\text{dB}$$

With transmit power of 30 dBm (1 W), antenna gains of 10 dBi at each end, and cable losses of 2 dB per end:

$$P_{rx} = 30 + 10 + 10 - 111.5 - 4 = -65.5 \;\text{dBm}$$

If receiver sensitivity at the chosen data rate is -100 dBm, the fade margin is $-65.5 - (-100) = 34.5$ dB, which is generous for a clear path. Real paths include terrain, vegetation, and multipath, so site surveys and tools supplement the calculation [idealized free-space model].

- In **multipoint** systems, repeaters and the shared medium affect cycle time and reliability. A repeater on a store-and-forward basis can halve the throughput of the channel.
- Plan **frequency coordination**, licensing, and interference management. Unlicensed bands carry no interference protection.
- Use **encryption** supported by the radio, plus an end-to-end tunnel where possible.

#### Microwave Backhaul

- Provide **path redundancy** (hot-standby radios, space or frequency diversity) for critical backbone hops.
- Account for rain fade at higher frequencies in the availability calculation.
- Monitor link quality through the radio's management interface and over the network.

---

### Remote Management and Operations

| Capability | Practice |
| --- | --- |
| Out-of-band access | Provide a second, independent path (cellular modem, console server, LTE failover) to reach the site edge device when the primary WAN fails. Keep it secured with the same controls as the primary path. |
| Zero-touch provisioning | Use pre-staged configurations, certificates, and secure enrollment, so a site device can be installed by field personnel and configured remotely. |
| Configuration management | Store configurations in version control, with automated backup and drift detection. |
| Monitoring | Track link status, signal quality, throughput, latency, packet loss, tunnel state, battery and power state, and device health (SNMP, streaming telemetry, or MQTT). |
| Alarming | Alarm on loss of communication, degraded quality, and unexpected failover events. Distinguish WAN failure from site failure. |
| Firmware management | Stage updates, test on a representative subset, schedule updates during low-impact windows, and ensure rollback capability. Large updates over narrowband links need rate-limiting and resumable transfers. |
| Spares and logistics | Keep spares, preconfigured replacements, and documentation. Consider travel time to the site in the maintenance plan. |
| Documentation | Maintain circuit IDs, carrier contacts, SIM and APN records, IP plans, antenna details, and site diagrams in a managed system. |

**Example: Secure remote edge router (illustrative, Cisco IOS-style, syntax varies by platform)**



```
! Tunnel to Hub A with tracking and backup route
interface Tunnel0
 description To-HubA
 ip address 10.250.0.12 255.255.255.0
 tunnel source Cellular0/1/0
 tunnel destination 198.51.100.10
 tunnel protection ipsec profile OT-PROFILE
!
ip sla 10
 icmp-echo 10.250.0.1 source-interface Tunnel0
 frequency 15
ip sla schedule 10 life forever start-time now
!
track 10 ip sla 10 reachability
!
ip route 10.12.0.0 255.255.0.0 10.250.0.1 track 10
ip route 10.12.0.0 255.255.0.0 10.251.0.1 200
```

The primary route to the control center follows the Hub A tunnel while the probe succeeds. If the probe fails, the floating static route (administrative distance 200) through the Hub B tunnel takes over. Probe frequency, tunnel rebuild time, and application timeouts must be tuned together per the failover rule above.

---

### Regulatory and Standards Context

| Area | Relevance |
| --- | --- |
| IEC 62443 | Zones, conduits, security levels, and secure remote access requirements for industrial systems. |
| NERC CIP (North America, bulk electric system) | Requirements for electronic security perimeters, remote access, and encrypted communications for applicable assets. |
| NIS2 and national critical infrastructure rules (EU and others) | Risk management and reporting obligations for essential entities. |
| TSA pipeline security directives (US) | Cybersecurity requirements for pipeline operators [verify current requirements]. |
| Water and wastewater sector guidance (for example, AWWA, EPA) | Cybersecurity practices for water utilities [verify current requirements]. |
| Spectrum regulations (FCC, Ofcom, ETSI, and national regulators) | Licensing, power limits, and band usage for radio links. |
| IEEE 1815 (DNP3), IEC 60870-5-104, IEC 62351 | Protocol and security specifications for telemetry in power systems. |

Regulatory obligations depend on sector and jurisdiction. Confirm applicable requirements with compliance specialists, and treat the table as orientation and not as legal guidance.

---

### Design Methodology

```mermaid
flowchart TD
    A[Define remote site functions and criticality] --> B[Quantify data volumes, update rates, and latency needs]
    B --> C[Survey available WAN technologies per site]
    C --> D[Select primary and backup technologies]
    D --> E[Choose telemetry protocols and local autonomy model]
    E --> F[Design addressing, routing, and tunnel topology]
    F --> G[Design security zones, conduits, and remote access]
    G --> H[Size capacity with overhead, peaks, and growth]
    H --> I[Define QoS and traffic shaping]
    I --> J{Failover time within application timeouts?}
    J -- No --> K[Tune detection, standby tunnels, or change topology]
    K --> F
    J -- Yes --> L[Plan out-of-band management and monitoring]
    L --> M[Pilot site, measure link behavior over time]
    M --> N[Roll out with zero-touch provisioning]
    N --> O[Operate, monitor, and manage lifecycle]
```

Procedure:

1. **Define functions and criticality.** For each site, list required functions, consequence of communication loss, and required availability and recovery time.
2. **Quantify traffic.** Calculate steady-state load, peak and backfill load, and latency needs per class, including overhead.
3. **Survey connectivity.** Evaluate carrier coverage, fiber availability, radio path feasibility, satellite visibility, and power at each site.
4. **Select technologies.** Choose primary and backup links with real diversity, and match to the capacity and latency requirements.
5. **Choose protocols and autonomy.** Use report-by-exception telemetry, local buffering, and local control. Keep real-time Ethernet protocols local.
6. **Design addressing and routing.** Allocate non-overlapping blocks, select static or dynamic routing, and define the tunnel overlay.
7. **Design security.** Define zones and conduits, tunnel termination, firewall policy, identity and certificate management, and remote access paths.
8. **Size capacity and QoS.** Apply derating, peak coincidence, growth, and class-based policies.
9. **Verify failover.** Compare detection, convergence, and rebuild times with application timeouts.
10. **Plan operations.** Include out-of-band access, monitoring, configuration management, spares, and lifecycle review.
11. **Pilot and measure.** Run a pilot site over weeks to capture variability in latency, loss, and throughput, including worst-case weather and load periods.
12. **Roll out and review.** Deploy with standard templates, then review performance and carrier changes periodically.

---

### Worked Example: Water Utility with 60 Remote Pump Stations

**Requirements.** A water utility operates 60 pump stations spread over 200 km. Each station has one PLC/RTU with about 300 monitored points. Operators need data updated within 10 seconds for critical points, alarms within 5 seconds, and daily historian data. Stations have mains power with battery backup. The utility must keep operating pumps locally if communications fail, and requires 99.9 percent annual communication availability for critical stations (about 8.8 hours of downtime per year).

**Step 1: Traffic estimate.**

Using DNP3 over TCP with unsolicited event reporting and a 15 minute integrity poll:

- Events: average 6 per minute per station, 60 bytes on the wire including DNP3, TCP, and IP: $6 \times 60 \times 8 / 60 = 48$ bit/s.
- Integrity poll: 300 points, about 1,800 bytes per poll every 900 s: $1{,}800 \times 8 / 900 = 16$ bit/s.
- Add IPsec overhead (about 60 bytes per packet) and TCP acknowledgments. Assume an efficiency factor $\eta = 0.4$ for small packets:



  $$B_{avg,site} = \frac{48 + 16}{0.4} = 160 \;\text{bit/s}$$
- Alarm storm peak (a regional power failure): 200 events per minute per station for 10 minutes, 60 bytes each: $200 \times 60 \times 8 / 60 = 1{,}600$ bit/s, derated: $1{,}600 / 0.4 = 4{,}000$ bit/s per station.

Per-site peak is about 4 kbit/s, which is trivial for any link except the narrowest. Because 60 sites may all alarm at once:

$$B_{hub,peak} = 60 \times 4{,}000 = 240{,}000 \;\text{bit/s} = 0.24 \;\text{Mbit/s}$$

Remote engineering sessions (PLC program downloads of 20 MB over a limited time) set the bulk sizing rather than telemetry.

**Step 2: Technology selection.**

| Site group | Count | Primary | Backup |
| --- | --- | --- | --- |
| Within carrier fiber/Ethernet footprint | 15 | Carrier Ethernet (10 Mbit/s) | LTE |
| Cellular coverage with good signal | 35 | LTE (private APN) from carrier A | LTE from carrier B (dual SIM) |
| Remote, poor cellular | 6 | Licensed 450 MHz radio to a hilltop repeater | LEO satellite |
| Very remote | 4 | LEO satellite | Licensed radio where feasible |

All sites carry only supervisory traffic at low rates, so even constrained links suit telemetry. The 20 MB downloads over a 64 kbit/s-class effective link would take:

$$t = \frac{20 \times 10^{6} \times 8}{64{,}000 \times 0.4} \approx 6{,}250 \;\text{s} \approx 104 \;\text{minutes}$$

Large downloads on narrowband sites are scheduled and resumable, or performed during site visits.

**Step 3: Topology and routing.**

Two aggregation hubs (primary control center and disaster recovery site), each with VPN concentrators. Each station builds two IPsec tunnels, one to each hub. Address plan: regional `/16` blocks with a `/24` per station, summarizing at the hubs. Dynamic routing (BGP over tunnels, or static with tracking for small gateways) selects the active hub. The SCADA master communicates with all stations through the active hub, and fails over as a group.

**Step 4: Security.**

Tunnels terminate in a DMZ at each hub. A firewall permits DNP3 (TCP 20000) from SCADA masters to station RTUs, NTP from the time server, and SNMP from the monitoring system, and denies everything else. Engineering access goes through a PAM jump host with MFA and session recording. DNP3 Secure Authentication is enabled where RTUs support it. Private APN and IPsec protect cellular traffic. Certificates are enrolled through an automated process, with renewal alarms.

**Step 5: Failover timing.**

The master declares a station offline after 60 seconds of silence. Tunnel DPD is set to 10 seconds (3 retries at 3 second intervals), standby tunnel pre-established, route convergence 5 seconds. Total failover under 25 seconds, within the 60 second timeout. Unsolicited reporting with event buffering ensures that events during the failover are delivered afterward with original timestamps.

**Step 6: Availability.**

For a station with LTE carrier A (99.5 percent) and carrier B (99.5 percent), assuming 80 percent independence due to shared towers, the effective parallel availability is lower than the idealized 99.9975 percent. Assuming a conservative model with a common-cause unavailability of 0.1 percent:

$$A_{sys} \approx 1 - \left( 0.001 + (0.005)(0.005) \right) \approx 0.998975 \approx 99.90\%$$

This sits at the 99.9 percent target with little margin [illustrative assumption]. For the most critical stations, add a technology-diverse third path (radio or LEO satellite) to remove the common-cause term.

**Step 7: Local autonomy and buffering.**

Each RTU buffers 10,000 events (several days at average rates, hours at storm rates) and continues local pump control. A local HMI provides on-site visibility. Station batteries provide 8 hours of runtime for the RTU and communications.

**Conclusion of the example.** The telemetry load is tiny, so capacity is not the constraint. The design effort goes to link diversity, failover timing relative to application timeouts, secure unattended operation, certificate lifecycle, and handling alarm storms and bulk transfers on constrained links.

---

### Common Pitfalls

- Choosing a WAN technology on cost alone without verifying coverage, latency, and lifecycle.
- Extending Layer 2 or real-time Ethernet protocols (EtherNet/IP I/O, PROFINET) across the WAN.
- Ignoring encapsulation overhead and TCP behavior on narrowband and high-latency links.
- Using chatty polling over cellular or satellite, exhausting data plans and links.
- Assuming two links are independent when they share a tower, conduit, carrier backbone, or power source.
- Failover time longer than application timeouts, producing false alarms or control actions.
- Carrier NAT idle timeouts silently dropping sessions with no keepalives.
- Exposing devices directly to the internet or leaving vendor VPNs always on inside the control zone.
- Overlapping IP addressing between sites, preventing routing or forcing NAT workarounds.
- No out-of-band access, so a failed primary link forces a site visit.
- No local autonomy or buffering, causing data loss and control dependence on the WAN.
- Undersizing for event storms, backfill after outages, and large engineering downloads.
- QoS markings that the carrier does not honor, or that are stripped on internet paths.
- Neglecting certificate and key lifecycle for large fleets of unattended devices.
- Ignoring carrier technology retirement and device support lifecycles.
- Poor documentation of circuits, SIMs, antennas, and addressing, which slows troubleshooting.

---

### Design Checklist

1. Define each site's functions, criticality, availability target, and allowed outage behavior.
2. Quantify steady-state, peak, backfill, bulk, video, and management traffic per site, with overhead derating.
3. Select WAN technologies per site based on coverage, bandwidth, latency, power, cost, and lifecycle.
4. Provide link diversity with verified path and carrier independence for critical sites.
5. Use report-by-exception protocols with local buffering, local control, and store-and-forward.
6. Keep real-time Ethernet protocols and Layer 2 domains local to the site.
7. Allocate a hierarchical, non-overlapping IP plan with route summarization.
8. Terminate encrypted tunnels in a DMZ or aggregation zone, and enforce default-deny policy at both ends.
9. Control remote access through a jump host or PAM with MFA, logging, and time-limited access.
10. Verify failover and recovery times against application timeouts, including tunnel rebuild.
11. Configure QoS, shaping, and rate limits that match carrier behavior.
12. Provide out-of-band management, monitoring, configuration backup, and zero-touch provisioning.
13. Size hub capacity for coincident peaks and backfill.
14. Pilot, measure over time, and review carrier and device lifecycle regularly.

---

**Conclusion**

Remote site and WAN connectivity design balances application needs against the constraints of low-bandwidth, high-latency, third-party, and exposed links. Robust designs keep control local and autonomous, move only the necessary supervisory data across the WAN using exception-based protocols with store-and-forward, and protect that data with encrypted tunnels terminating in controlled aggregation zones. Link diversity, tested failover timing, careful capacity derating for overhead and peaks, secure remote access, and out-of-band operations determine real-world availability, while certificate management, spares, documentation, and technology lifecycle planning sustain the system over decades of unattended operation.

**Related Topics**

- Industrial DMZ Design
- IEC 62443 Zones, Conduits, and Secure Remote Access
- DNP3 and IEC 60870-5-104 Telemetry Design
- MQTT and Sparkplug for Constrained Links
- OPC UA over WAN and PubSub Brokers
- IPsec, DMVPN, and SD-WAN for Industrial Sites
- Private Cellular, Private APN, and 5G for Industrial Use
- Satellite Communications for SCADA (GEO and LEO)
- Licensed and Unlicensed Radio Link Engineering
- Microwave and Fiber Backhaul Design
- Bandwidth and Traffic Load Estimation
- Latency Budget and Update Rate Calculation
- IP Addressing Plans for Industrial Sites
- Secure Remote Access and Privileged Access Management
- Time Synchronization over WAN (NTP, PTP, GNSS)
- Edge Computing and Local Historians at Remote Sites