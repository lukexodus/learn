## Mining and Heavy Equipment


### Prerequisites

Mining and heavy equipment networking combines vehicle buses, wide-area wireless, hazardous-area practice and fixed-plant automation. These building blocks are needed first.

| Prerequisite | One-line refresher | Why it is needed here |
| --- | --- | --- |
| **CAN bus** | A multi-master serial bus where frames carry an identifier. Lower identifiers win arbitration, and classical frames carry up to 8 data bytes. | Engines, transmissions, brakes and payload systems on heavy machines talk over CAN. |
| **Application layer on top of CAN** | Defines what identifier bits and data bytes mean (SAE J1939, CANopen). | Without it, raw frames are unreadable. |
| **Latency, jitter and determinism** | Latency is delay, jitter is its variation, and determinism means a bounded worst case. | Autonomy, remote operation and collision avoidance all depend on bounded delay. |
| **Radio link budget** | The accounting of transmit power, antenna gain, path loss and receiver sensitivity. | Pit and tunnel networks live or die on link margin. |
| **GNSS and RTK positioning** | Satellite positioning, improved to centimeter level by streamed corrections from a nearby base station. | Machine location drives dispatch, autonomy and proximity awareness. |
| **Publish/subscribe and client/server messaging** | MQTT uses a broker and topics. OPC UA uses sessions and an information model. | Telemetry and integration use both. |
| **Functional safety** | Risk-based design of safety functions with a required performance level (PL) or safety integrity level (SIL). | Stopping a 400-tonne machine is a safety function. |
| **Intrinsic safety** | Limiting electrical energy so a circuit cannot ignite an explosive atmosphere. | Underground coal and gassy mines restrict the equipment that can be used. |
| **Ring redundancy** | A fiber or copper ring where a break is detected and traffic reroutes the other way. | Site backbones and conveyor lines use rings. |

**Learning path.** We need CAN and its application layers first because every machine-level data item, fault and control command is carried on them. We need radio link budgets and positioning second, because mobile equipment has no cable and depends on both. Autonomy, remote operation and collision awareness come third, since they combine bus data, wireless and positioning under a strict deadline. Safety, hazardous areas, security and availability come last, because they constrain every earlier choice.

**Checkpoint:** On a 250 kbit/s CAN bus, why does an extended frame take roughly 0.5 to 0.64 ms? A frame is about 131 to 160 bits, and each bit lasts $1/250000 = 4\ \mu s$, so $131 \times 4 = 524\ \mu s$ and $160 \times 4 = 640\ \mu s$.

### Concrete Example: One Haul Truck Cycle

Follow one autonomous haul truck through a single cycle in an open-pit mine.

1. **Assignment.** The fleet management system (dispatch) assigns the truck a route to Shovel 3. Time scale: seconds.
2. **Onboard control.** The truck's engine, transmission, brakes and payload system exchange data over CAN (J1939). Time scale: 10–100 ms.
3. **Positioning.** A GNSS receiver gets RTK corrections streamed from a base station network and fuses them with inertial and wheel data. Time scale: 10–100 ms.
4. **Driving.** The autonomy system follows the route, publishes position and state to dispatch every second, and broadcasts position for nearby vehicles. Time scale: 100 ms to 1 s.
5. **Loading.** The truck spots at the shovel. Loading starts, and payload is measured.
6. **Hauling.** The truck carries the load up the ramp. Wireless coverage changes as it moves, and the truck roams between access points or radio cells.
7. **Dumping.** The truck is routed to the crusher, and the bay status comes from the crusher's PLC network.
8. **Return.** The truck returns empty. Fault codes, fuel and tire data go to telematics.

**What the example reveals.** Six different networks and demands meet on one machine:

- A vehicle bus for control and diagnostics.
- A positioning service with continuous corrections.
- A site wireless network with roaming.
- A dispatch and data layer.
- A safety layer that works even when the wireless link fails.
- Fixed-plant networks at the crusher and conveyors.

### Domain Overview

| Segment | Examples | Networking character |
| --- | --- | --- |
| Surface (open-pit) mining | Haul trucks, shovels, excavators, drills, dozers | Wide area, moving infrastructure, GNSS available, line-of-sight limits from benches |
| Underground hard-rock mining | Load-haul-dump (LHD) machines, drill jumbos, trucks | Tunnels, no GNSS, leaky feeder or mesh, remote operation |
| Underground coal mining | Continuous miners, longwall systems, shuttle cars | Explosive atmosphere rules, certified (permissible) equipment, personnel tracking |
| Processing plant | Crushers, mills, conveyors, thickeners, pumps | Conventional industrial Ethernet and fieldbus |
| Quarries and aggregates | Loaders, crushers, trucks | Smaller scale, similar to surface mining |
| Construction and earth-moving | Excavators, dozers, graders, compactors | CAN-based machine control, telematics, GNSS grade control |

**Environmental constraints**

| Constraint | Consequence |
| --- | --- |
| Dust, vibration and shock | Use sealed, vibration-rated connectors and enclosures, and watch for connector fretting and corrosion. |
| Temperature extremes | Select hardware rated for the site range. |
| Terrain and benches | Radio shadows are common, so use elevated and relocatable nodes. |
| Moving work face | Infrastructure must be relocated as the pit or heading advances. |
| Blasting | Cables and nodes need protection, and radio use near initiation systems needs control. |
| Explosive atmospheres | Equipment must be certified for the zone (intrinsically safe, flameproof or permissible). |
| Remote location | Limited backhaul, limited skilled staff on site, long repair times. |

### Core Principles

**Key Points**

- **Machine buses are not site networks.** Keep vehicle CAN networks isolated and gateway only the data that needs to leave the machine.
- **The network follows the work.** Coverage must move with shovels, drills and headings.
- **Safety is onboard and local.** Collision protection, emergency stop and safe-state behavior must not depend on the wireless link.
- **Every link has a loss behavior.** Define in advance what each machine does when the link, the positioning or a heartbeat is lost.
- **Position is time-sensitive.** A position message that is 300 ms old at 11 m/s describes a place the vehicle left 3.3 m ago.
- **Plan for the radio, not the diagram.** Link budgets, terrain and clearance decide coverage, not line drawings.
- **Hazardous-area rules constrain equipment first.** Underground gassy mines limit what may be installed before bandwidth is considered.
- **Availability is production.** Network outages stop autonomous and remote equipment, so redundancy is a productivity decision.

### Site Network Architecture

| Layer | Examples | Typical technologies |
| --- | --- | --- |
| Operations and enterprise | Fleet management, remote operations center, mine planning, maintenance | IP networks, REST, message brokers |
| Site core | Servers, time services, RTK correction service, DMZ | Fiber rings, Layer 3 switching, OPC UA, MQTT |
| Wireless access | Pit and tunnel coverage | Private LTE/5G, Wi-Fi mesh, point-to-point microwave, leaky feeder |
| Mobile equipment | Trucks, shovels, drills, dozers, light vehicles | On-machine CAN/J1939, CANopen and Ethernet |
| Fixed plant | Crushers, conveyors, pumps, ventilation, power | PROFINET, EtherNet/IP, Modbus, DNP3, IEC 61850 |
| Safety and positioning | Collision awareness, geofencing, RTK, personnel tags | Dedicated radios, safety-rated controllers, UWB or RFID |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 510" width="900" height="510" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="900" height="510" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Mining Site Network Architecture (svg_diagram)</text>
<rect x="20" y="36" width="860" height="78" fill="#eef3fb" stroke="#7a8fb3" />
<text x="30" y="52" font-weight="bold" fill="#1d3557">Operations and Enterprise</text>
<rect x="30" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="110" y="80" text-anchor="middle" fill="#111111">Fleet management</text>
<text x="110" y="96" text-anchor="middle" fill="#111111">(dispatch)</text>
<rect x="200" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="280" y="80" text-anchor="middle" fill="#111111">Remote operations</text>
<text x="280" y="96" text-anchor="middle" fill="#111111">center</text>
<rect x="370" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="450" y="80" text-anchor="middle" fill="#111111">Mine planning /</text>
<text x="450" y="96" text-anchor="middle" fill="#111111">grade control</text>
<rect x="540" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="620" y="80" text-anchor="middle" fill="#111111">Maintenance /</text>
<text x="620" y="96" text-anchor="middle" fill="#111111">CMMS</text>
<rect x="710" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="790" y="80" text-anchor="middle" fill="#111111">Historian /</text>
<text x="790" y="96" text-anchor="middle" fill="#111111">analytics</text>
<rect x="20" y="130" width="860" height="78" fill="#eef8f0" stroke="#6f9c7a" />
<text x="30" y="146" font-weight="bold" fill="#1b4332">Site Core - redundant fiber ring, DMZ, time and positioning services</text>
<rect x="30" y="156" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="110" y="174" text-anchor="middle" fill="#111111">Servers and gateways</text>
<text x="110" y="190" text-anchor="middle" fill="#111111">OPC UA / MQTT</text>
<rect x="200" y="156" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="280" y="174" text-anchor="middle" fill="#111111">RTK base network</text>
<text x="280" y="190" text-anchor="middle" fill="#111111">NTRIP caster</text>
<rect x="370" y="156" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="450" y="174" text-anchor="middle" fill="#111111">Time servers</text>
<text x="450" y="190" text-anchor="middle" fill="#111111">NTP / PTP</text>
<rect x="540" y="156" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="620" y="174" text-anchor="middle" fill="#111111">Firewall / DMZ</text>
<text x="620" y="190" text-anchor="middle" fill="#111111">IEC 62443 conduits</text>
<rect x="710" y="156" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="790" y="174" text-anchor="middle" fill="#111111">Voice and video</text>
<text x="790" y="190" text-anchor="middle" fill="#111111">gateways</text>
<rect x="20" y="224" width="860" height="32" fill="#fff4e0" stroke="#b9822f" />
<text x="450" y="245" text-anchor="middle" fill="#111111">Wireless access: private LTE/5G, Wi-Fi mesh, microwave links; underground: leaky feeder, mesh, small cells</text>
<rect x="20" y="272" width="540" height="100" fill="#f6eefb" stroke="#8a6aa8" />
<text x="30" y="288" font-weight="bold" fill="#3b2457">Mobile Equipment (onboard CAN / J1939 + Ethernet)</text>
<rect x="30" y="298" width="160" height="62" fill="#ffffff" stroke="#3b2457" />
<text x="110" y="322" text-anchor="middle" fill="#111111">Autonomous</text>
<text x="110" y="338" text-anchor="middle" fill="#111111">haul trucks</text>
<rect x="200" y="298" width="160" height="62" fill="#ffffff" stroke="#3b2457" />
<text x="280" y="322" text-anchor="middle" fill="#111111">Shovels, excavators,</text>
<text x="280" y="338" text-anchor="middle" fill="#111111">drills (tele-remote)</text>
<rect x="370" y="298" width="160" height="62" fill="#ffffff" stroke="#3b2457" />
<text x="450" y="322" text-anchor="middle" fill="#111111">Dozers, loaders,</text>
<text x="450" y="338" text-anchor="middle" fill="#111111">light vehicles</text>
<rect x="580" y="272" width="300" height="100" fill="#f6eefb" stroke="#8a6aa8" />
<text x="590" y="288" font-weight="bold" fill="#3b2457">Fixed Plant (fieldbus and Ethernet)</text>
<rect x="590" y="298" width="135" height="62" fill="#ffffff" stroke="#3b2457" />
<text x="657" y="322" text-anchor="middle" fill="#111111">Crusher and</text>
<text x="657" y="338" text-anchor="middle" fill="#111111">conveyor PLCs</text>
<rect x="740" y="298" width="130" height="62" fill="#ffffff" stroke="#3b2457" />
<text x="805" y="322" text-anchor="middle" fill="#111111">Pumps, ventilation,</text>
<text x="805" y="338" text-anchor="middle" fill="#111111">substations</text>
<rect x="20" y="388" width="860" height="100" fill="#fdecec" stroke="#b36a6a" />
<text x="30" y="404" font-weight="bold" fill="#5c1a1a">Safety and Positioning Services</text>
<rect x="30" y="414" width="160" height="62" fill="#ffffff" stroke="#5c1a1a" />
<text x="110" y="438" text-anchor="middle" fill="#111111">Collision</text>
<text x="110" y="454" text-anchor="middle" fill="#111111">awareness</text>
<rect x="200" y="414" width="160" height="62" fill="#ffffff" stroke="#5c1a1a" />
<text x="280" y="438" text-anchor="middle" fill="#111111">Geofence /</text>
<text x="280" y="454" text-anchor="middle" fill="#111111">exclusion zones</text>
<rect x="370" y="414" width="160" height="62" fill="#ffffff" stroke="#5c1a1a" />
<text x="450" y="438" text-anchor="middle" fill="#111111">GNSS RTK + IMU</text>
<text x="450" y="454" text-anchor="middle" fill="#111111">positioning</text>
<rect x="540" y="414" width="160" height="62" fill="#ffffff" stroke="#5c1a1a" />
<text x="620" y="438" text-anchor="middle" fill="#111111">Personnel tags</text>
<text x="620" y="454" text-anchor="middle" fill="#111111">UWB / RFID</text>
<rect x="710" y="414" width="160" height="62" fill="#ffffff" stroke="#5c1a1a" />
<text x="790" y="438" text-anchor="middle" fill="#111111">Emergency stop /</text>
<text x="790" y="454" text-anchor="middle" fill="#111111">remote stop</text>
<line x1="450" y1="114" x2="450" y2="130" stroke="#444444" stroke-width="2" />
<line x1="450" y1="208" x2="450" y2="224" stroke="#444444" stroke-width="2" />
<line x1="450" y1="256" x2="450" y2="272" stroke="#444444" stroke-width="2" />
<line x1="730" y1="256" x2="730" y2="272" stroke="#444444" stroke-width="2" />
<line x1="450" y1="372" x2="450" y2="388" stroke="#444444" stroke-width="2" />
</svg>

### Timing Classes and Protocol Selection

| Timing class | Typical requirement | Typical function | Candidate technologies |
| --- | --- | --- | --- |
| Machine control | 1–100 ms | Engine, transmission, hydraulics, braking | CAN (J1939, CANopen), CAN FD |
| Safety | Budgeted per risk assessment | Emergency stop, protective stops, collision response | Safety-rated controllers, hard-wired circuits, CANopen Safety |
| Perception and sensing | 10–100 ms | LiDAR, radar, cameras, IMU | Onboard Ethernet, PTP time sync |
| Proximity broadcast | 100 ms–1 s | Vehicle-to-vehicle position exchange | Dedicated radios, private LTE/5G |
| Teleoperation | Round trip about 100–300 ms | Remote control of excavators, drills, loaders | Private LTE/5G, Wi-Fi, fiber to fixed machines |
| Dispatch and status | 1–10 s | Routes, positions, states, payloads | MQTT/JSON, REST, vendor protocols |
| Plant control | 5–100 ms | Conveyors, crushers, pumps | PROFINET, EtherNet/IP, Modbus, DNP3 |
| Power protection | A few ms | Substation trip signals | IEC 61850 GOOSE |
| Telematics and analytics | Seconds to hours | Health, fuel, utilization | Cellular, satellite, MQTT, REST |

[Unverified] The figures are typical engineering ranges rather than guaranteed values. They vary by machine, vendor, topology and configuration, so verify against project specifications.

### On-Machine Networks

#### CAN and SAE J1939

SAE J1939 is the widely used application layer for heavy-duty vehicles and off-highway machines. It uses 29-bit CAN identifiers divided into fields.

| Field | Bits | Meaning |
| --- | --- | --- |
| Priority | 3 | 0 is highest priority |
| Extended data page / data page | 1 + 1 | Select the PGN page |
| PDU format (PF) | 8 | Below 240 means destination-specific (PDU1). 240 and above means broadcast (PDU2) |
| PDU specific (PS) | 8 | Destination address (PDU1) or group extension (PDU2) |
| Source address (SA) | 8 | Identifies the sending controller |

A **Parameter Group Number (PGN)** identifies a message type. A **Suspect Parameter Number (SPN)** identifies one signal inside it. A physical value is:

$$\text{value} = \text{raw} \times \text{resolution} + \text{offset}$$

| PGN (decimal / hex) | Name | Content examples |
| --- | --- | --- |
| 61444 / 0xF004 | EEC1, Electronic Engine Controller 1 | Engine speed (SPN 190), torque values |
| 65262 / 0xFEEE | ET1, Engine Temperature 1 | Coolant temperature (SPN 110) |
| 65265 / 0xFEF1 | CCVS1, Cruise Control / Vehicle Speed | Wheel-based vehicle speed |
| 65226 / 0xFECA | DM1, Active Diagnostic Trouble Codes | SPN, failure mode (FMI), occurrence count, lamp status |
| 59904 / 0xEA00 | Request PGN | Ask another controller to send a PGN |
| 60928 / 0xEE00 | Address Claimed | Dynamic address arbitration |

Messages longer than 8 bytes use the J1939 transport protocol, which supports up to 1785 bytes. [Unverified] Bit rates and maximum bus lengths depend on the J1939 sub-standard in use (for example 250 kbit/s or 500 kbit/s variants), so confirm with the machine documentation.

**Example: decoding a J1939 identifier and engine speed (Python)**

Behavior of CAN libraries varies by operating system and interface.

```python
def decode_j1939_id(can_id: int):
    sa  = can_id & 0xFF
    ps  = (can_id >> 8) & 0xFF
    pf  = (can_id >> 16) & 0xFF
    dp  = (can_id >> 24) & 0x01
    edp = (can_id >> 25) & 0x01
    pri = (can_id >> 26) & 0x07
    if pf < 240:                       # PDU1: PS is a destination address
        pgn = (edp << 17) | (dp << 16) | (pf << 8)
        da = ps
    else:                              # PDU2: PS is a group extension (broadcast)
        pgn = (edp << 17) | (dp << 16) | (pf << 8) | ps
        da = None
    return pri, pgn, sa, da

def engine_speed_rpm(data: bytes):
    raw = data[3] | (data[4] << 8)     # SPN 190: bytes 4-5, little-endian
    return None if raw >= 0xFB00 else raw * 0.125   # 0xFB00 and above: error or not available

can_id = 0x0CF00400
data = bytes([0xFF, 0xFF, 0xFF, 0x40, 0x1F, 0xFF, 0xFF, 0xFF])
print(decode_j1939_id(can_id))
print(engine_speed_rpm(data))
```

**Output**

```text
(3, 61444, 0, None)
1000.0
```

The raw value is $0x1F40 = 8000$, and $8000 \times 0.125 = 1000\ \text{rpm}$.

#### CAN Bus Load

A 29-bit-identifier frame with 8 data bytes is about 131 bits including interframe space. Bit stuffing can add up to about $\lfloor 117/4 \rfloor = 29$ bits in the worst case, giving about 160 bits.

$$\text{load} = \frac{\text{frames/s} \times \text{bits/frame}}{\text{bit rate}}$$

**Example:** 30 messages at 10 Hz and 10 messages at 50 Hz give $300 + 500 = 800\ \text{frames/s}$. At 250 kbit/s:

$$\text{nominal} = \frac{800 \times 131}{250000} \approx 41.9\%, \qquad \text{worst case} = \frac{800 \times 160}{250000} = 51.2\%$$

[Unverified] Many design guidelines keep sustained load well below saturation, with targets that vary by organization and standard.

#### CANopen, CAN FD and Ethernet

| Technology | Role on heavy equipment |
| --- | --- |
| CANopen (CiA 301, EN 50325-4) | Configurable device profiles for mobile machine controls and I/O, with CANopen Safety available for safety functions |
| CAN FD | Faster data phase and larger frames for growing data volumes |
| Automotive and industrial Ethernet | Cameras, LiDAR, radar and gateways, where PTP (IEEE 802.1AS) can distribute time |

**Troubleshooting tip (termination).** With power off, measure the resistance between CAN_H and CAN_L. About $60\ \Omega$ indicates two $120\ \Omega$ terminators in parallel. About $120\ \Omega$ suggests one terminator is missing, and about $40\ \Omega$ suggests three.

### Site Wireless and Backbone Networks

| Technology | Typical role | Strengths | Limits |
| --- | --- | --- | --- |
| Private LTE/5G | Pit-wide coverage with mobility | Managed handover, SIM-based authentication, quality-of-service features | Requires spectrum or licence arrangements and core network operation |
| Wi-Fi mesh | Mobile nodes on trailers, temporary coverage | Low cost, easy to relocate | Multi-hop capacity loss, roaming behavior depends on clients |
| Point-to-point microwave | Backhaul between towers, remote machines | High throughput over distance | Needs line of sight and alignment |
| Fiber | Core and fixed-plant backbone | High capacity, immunity to RF noise | Cable damage risk from machinery and blasting |
| Trunked or digital voice radio (for example TETRA, DMR) | Voice and low-rate data | Mature, wide coverage | Low data rates |
| Satellite | Backhaul for remote sites, backup | Works anywhere | Latency and cost |

[Inference] Private LTE and 5G are widely discussed for mining because of mobility and managed handover, but suitability depends on site, spectrum and device support.

#### Link Budget Calculations

Free-space path loss with distance $d$ in km and frequency $f$ in MHz:

$$FSPL(\text{dB}) = 20\log_{10}(d) + 20\log_{10}(f) + 32.44$$

Received power:

$$P_r = P_t + G_t + G_r - FSPL - L$$

**Example:** a 5 km link at 5000 MHz:

$$FSPL = 20\log_{10}(5) + 20\log_{10}(5000) + 32.44 \approx 13.98 + 73.98 + 32.44 = 120.4\ \text{dB}$$

With $P_t = 30\ \text{dBm}$, $G_t = G_r = 17\ \text{dBi}$ and $L = 4\ \text{dB}$:

$$P_r = 30 + 17 + 17 - 120.4 - 4 = -60.4\ \text{dBm}$$

If the receiver needs $-82\ \text{dBm}$ for the chosen rate (an assumption), the fade margin is $-60.4 - (-82) = 21.6\ \text{dB}$.

**First Fresnel zone radius** at the midpoint of a link (distances in km, frequency in GHz, radius in meters):

$$r = 17.32\sqrt{\frac{d_1 d_2}{f\,d}}$$

For $d_1 = d_2 = 2.5\ \text{km}$, $d = 5\ \text{km}$ and $f = 5\ \text{GHz}$, $r = 17.32\sqrt{6.25/25} = 8.66\ \text{m}$. A common practice keeps at least 60% of this radius clear, about $5.2\ \text{m}$, of benches and terrain.

#### Mobility Calculations

A truck at 40 km/h moves at $40/3.6 \approx 11.11\ \text{m/s}$.

- **Handover gap:** a 100 ms handover covers $11.11 \times 0.1 \approx 1.1\ \text{m}$.
- **Doppler shift** at 5 GHz: $f_d = \frac{v}{c}f = \frac{11.11}{3\times10^8} \times 5\times10^9 \approx 185\ \text{Hz}$.

**Multi-hop mesh capacity.** [Inference] When all hops share one radio channel, end-to-end throughput falls roughly as $T/n$ for $n$ hops, so a 100 Mbit/s link over 3 hops delivers about 33 Mbit/s. Separate backhaul radios and fiber-fed nodes reduce this penalty.

#### Radio Frequency Safety Near Blasting

[Unverified] Radio transmitters near electric detonators and explosives can pose an initiation risk, and industry guidance (for example the IME SLP-20 safety guide) gives minimum safe distances based on transmitter power and frequency. Follow the explosives supplier's instructions and local regulations when placing antennas and operating radios near blast areas.

### Underground Mining Communications

| Technology | Description | Notes |
| --- | --- | --- |
| Fiber backbone with ring protection | Main trunk through shafts and drifts | Needs mechanical protection and flame-retardant jackets where required |
| Leaky feeder (radiating cable) | Coaxial cable that radiates along its length | Used for voice and some data in tunnels |
| Wi-Fi mesh or access points in drifts | Wireless coverage by nodes along headings | Needs relocation as headings advance |
| Underground LTE/5G small cells | Cellular coverage in tunnels | Requires fiber feed and power |
| Through-the-earth (TTE) | Low-frequency signalling through rock for emergencies | Low data rate |
| Tracking tags (RFID, UWB, BLE) | Personnel and vehicle location | Resolution depends on reader density |

For underground coal mines, the US MINER Act of 2006 requires post-accident two-way communications and electronic tracking. Equipment in gassy areas must be certified (intrinsically safe, flameproof or permissible, depending on the jurisdiction and zone).

**Positioning without GNSS.** Underground machines use LiDAR-based localization, inertial and wheel odometry, mapped features and UWB or tag readers, because satellite signals do not reach.

### Positioning and Time

| Topic | Practice |
| --- | --- |
| GNSS RTK | A base station measures its own error and streams corrections to rovers, giving centimeter-level accuracy in good conditions [Unverified: actual accuracy depends on geometry, correction age and environment] |
| Correction delivery | NTRIP streams RTCM corrections over TCP/IP from a caster, so the same wireless network that carries dispatch also carries corrections |
| Correction age | Link loss makes corrections stale, and the receiver degrades from RTK fixed to float to standalone |
| GNSS receiver output | Often NMEA 0183 sentences or binary vendor messages |
| Time distribution | NTP across servers and logs, PTP (IEEE 1588 / 802.1AS) for sensor fusion on machines |
| Backup positioning | Inertial navigation, wheel odometry and LiDAR localization bridge short GNSS outages |

[Inference] GNSS jamming or interference can degrade or deny positioning, so autonomy and safety logic should treat loss or degradation of position quality as a defined fault.

**Position age error.** A position message that is $t$ old describes where a vehicle was, with an error of $\Delta x = v \cdot t$. At $v = 11.11\ \text{m/s}$ and $t = 0.3\ \text{s}$, $\Delta x = 3.33\ \text{m}$.

### Autonomous Haulage and Machine Automation

ISO 17757:2019 gives safety requirements for autonomous and semi-autonomous machines and their systems in earth-moving and mining, covering the machines as well as associated systems and infrastructure, hardware and software, for surface and underground use. It does not cover remote control capability, which falls under ISO 15817, nor function-specific automated features unless they form part of such a system. The 2017 edition is withdrawn. General safety requirements for mobile earth-moving and mining machines, and for operators on the machine, are given by other standards such as ISO 20474 and ISO 19296. [Unverified] Confirm current editions and any regional adoption before applying any standard. [ISO 17757:2019 +2](https://scc-ccn.ca/standardsdb/standards/8168598)

**Typical architecture**

| Component | Function |
| --- | --- |
| Fleet management system | Assigns routes, destinations, speed limits and priorities |
| Autonomy supervisor | Maintains the site map, exclusion zones and traffic rules |
| Onboard autonomy controller | Localization, planning, perception, motion control |
| Onboard safety systems | Obstacle detection, emergency stop, brake and steering monitoring |
| Wireless network | Carries routes, status and corrections |
| Interfaces to fixed equipment | Crusher bays, loading units, fuel and service stations |

[Inference] Cross-vendor interoperability for autonomous haulage is limited in practice and proprietary interfaces are common. Check current industry initiatives for the equipment in use.

**Haul cycle message flow**

```mermaid
sequenceDiagram
    participant FMS as Fleet management
    participant TRK as Autonomous truck
    participant SHV as Shovel
    participant CRU as Crusher
    FMS->>TRK: Route and destination: shovel 3
    loop Every second
        TRK-->>FMS: Position, speed and state
    end
    TRK->>SHV: Position broadcast for proximity awareness
    SHV-->>FMS: Truck spotted and loading started
    TRK-->>FMS: Loaded with payload value
    FMS->>TRK: Route to crusher with speed limits
    FMS->>CRU: Reserve dump bay
    CRU-->>FMS: Bay ready
    TRK-->>FMS: Arrived and dumping
    TRK-->>FMS: Dump complete and empty
```

**Link-loss behavior (representative state model)**

```mermaid
stateDiagram-v2
    [*] --> Autonomous
    Autonomous --> Degraded : Heartbeat missed
    Degraded --> Autonomous : Link restored within hold time
    Degraded --> ControlledStop : Hold time expired
    Autonomous --> ControlledStop : Geofence or perception fault
    Autonomous --> EmergencyStop : E-stop or collision imminent
    Degraded --> EmergencyStop : E-stop or collision imminent
    ControlledStop --> EmergencyStop : E-stop
    ControlledStop --> SafeStopped : At rest and parking brake applied
    EmergencyStop --> SafeStopped : At rest
    SafeStopped --> ManualRecovery : Authorized reset
    ManualRecovery --> Autonomous : Checks passed and handback
```

State names and transitions vary by vendor. The principle is that every loss condition maps to a defined, tested outcome.

**Link-loss stopping distance**

$$s = v \cdot t_{detect} + \frac{v^2}{2a}$$

**Example:** $v = 11.11\ \text{m/s}$ (40 km/h), heartbeat loss detected after $t_{detect} = 1.0\ \text{s}$, controlled deceleration $a = 2.0\ \text{m/s}^2$:

$$s = 11.11 \times 1.0 + \frac{11.11^2}{2 \times 2.0} \approx 11.11 + 30.86 = 41.97\ \text{m}$$

The values are illustrative. Real deceleration depends on load, grade, surface and brake condition, and must be established through testing and the safety case.

**Cost of an outage.** A truck carrying $220\ \text{t}$ on a 24-minute cycle moves $220/24 \approx 9.17\ \text{t/min}$, or $550\ \text{t/h}$. If a 10-minute network outage halts 60 trucks:

$$60 \times 550 \times \frac{10}{60} = 5{,}500\ \text{t not moved}$$

These figures are assumptions chosen to show scale.

### Remote Operation and Teleoperation

Remote operation places an operator in a control room to run excavators, drills, loaders or underground machines. Remote-control capability for earth-moving machinery sits under its own standard (ISO 15817, as noted above), separate from autonomy.

**Illustrative latency budget**

| Stage | Time |
| --- | --- |
| Camera capture | 15 ms |
| Video encode | 20 ms |
| Network, machine to control room | 30 ms |
| Decode and render | 25 ms |
| Display | 10 ms |
| **Video path total** | **100 ms** |
| Operator input sampling | 5 ms |
| Network, control room to machine | 30 ms |
| Actuation | 5 ms |
| **Control path total** | **40 ms** |
| **Glass-to-action total** | **140 ms** |

At 3 m/s a machine moves $3 \times 0.14 = 0.42\ \text{m}$ during that time, and at 11.11 m/s it moves $1.56\ \text{m}$.

[Unverified] Acceptable teleoperation latency depends on machine speed, task, camera design and operator experience.

**Bandwidth.** Six cameras at $4\ \text{Mbit/s}$ each give $24\ \text{Mbit/s}$ per machine. Five simultaneously remote machines need $5 \times 24 = 120\ \text{Mbit/s}$ of uplink, plus overhead such as 20%, giving $144\ \text{Mbit/s}$.

**Practices:** use prioritized quality-of-service for control and video, keep a machine-local stop that does not depend on the link, and fall back to a safe state when control frames stop arriving.

### Collision Awareness and Proximity Detection

| Technology | How it works | Notes |
| --- | --- | --- |
| GNSS plus vehicle-to-vehicle radio | Vehicles broadcast position, speed and heading, and each calculates risk | Needs GNSS and a dedicated or shared radio |
| Radar | Detects objects ahead and around | Works in dust and rain |
| LiDAR and cameras | Detect and classify obstacles | Dust, fog and glare reduce performance |
| UWB or RFID tags | Identify people and vehicles at short range | Works where GNSS fails, such as underground |

ISO 21815 addresses collision awareness and avoidance for earth-moving machinery. [Unverified] Confirm the current parts and editions.

**Alert distance (conceptual).**

$$d_{alert} \ge v_{rel} \cdot (t_{latency} + t_{reaction}) + s_{stop}$$

**Example:** closing speed 20 m/s, system latency 0.3 s, operator reaction 1.5 s, stopping distance 40 m:

$$d_{alert} \ge 20 \times (0.3 + 1.5) + 40 = 76\ \text{m}$$

The values are illustrative. A real system is designed from measured machine performance and a documented risk assessment.

### Fixed Plant: Crushing, Conveying, Dewatering and Power

| Area | Typical protocols | Notes |
| --- | --- | --- |
| Crushers, mills, thickeners | PROFINET, EtherNet/IP, Modbus TCP | Conventional industrial Ethernet, PLC and drives |
| Overland and underground conveyors | PROFINET, EtherNet/IP, fiber rings | Long distances, distributed I/O along the belt, pull-cord safety |
| Pumping and dewatering | Modbus, DNP3, IEC 60870-5-104 | Remote stations over radio or fiber |
| Ventilation | PLC networks, sensors, variable-speed drives | Airflow and gas sensing, ventilation-on-demand systems |
| Electrical substations | IEC 61850 (GOOSE, MMS), DNP3 | GOOSE carries protection signals in a few milliseconds |
| Hoists | Redundant PLCs, safety-rated controllers | High safety integrity, strict stopping requirements |
| Process instruments | HART, PROFIBUS PA, Ethernet-APL | Ethernet-APL for hazardous process areas [Unverified: confirm availability for the intended zone] |

**Conveyor start and stop sequencing.** A conveyor line starts in the direction opposite to material flow (discharge end first) and stops from the feed end so belts clear. Pre-start warning horns and interlocks are standard. The following is a simplified Structured Text sketch. It is not a safety function: emergency stops and pull-cords must be implemented with safety-rated or hard-wired circuits, and behavior varies by runtime.

```iecst
PROGRAM ConveyorSequence
VAR_INPUT
    StartCmd, StopCmd, ResetCmd : BOOL;
    EStopOK, PullCordOK         : BOOL;   // status from the safety system
    C1_SpeedOK, C2_SpeedOK, C3_SpeedOK : BOOL;   // belt-speed confirmation
END_VAR
VAR_OUTPUT
    Horn : BOOL;
    C1_Run, C2_Run, C3_Run : BOOL;       // C1 = feed, C3 = discharge
END_VAR
VAR
    State : INT := 0;   // 0 stopped, 1 warning, 2 start C3, 3 start C2, 4 start C1,
                        // 5 running, 6 stop C1, 7 stop C2, 8 fault
    tWarn, tS3, tS2, tS1 : TON;
    tDrain1, tDrain2     : TON;
END_VAR

tWarn(IN := (State = 1), PT := T#10S);
tS3(IN := (State = 2), PT := T#20S);      // timeout waiting for belt speed
tS2(IN := (State = 3), PT := T#20S);
tS1(IN := (State = 4), PT := T#20S);
tDrain1(IN := (State = 6), PT := T#45S);  // time for C2 to clear after C1 stops
tDrain2(IN := (State = 7), PT := T#45S);

IF NOT (EStopOK AND PullCordOK) AND State <> 0 THEN
    State := 8;                           // loss of the safety chain
END_IF

CASE State OF
    0: C1_Run := FALSE; C2_Run := FALSE; C3_Run := FALSE; Horn := FALSE;
       IF StartCmd AND EStopOK AND PullCordOK THEN State := 1; END_IF
    1: Horn := TRUE;
       IF tWarn.Q THEN Horn := FALSE; State := 2; END_IF
    2: C3_Run := TRUE;
       IF C3_SpeedOK THEN State := 3; ELSIF tS3.Q THEN State := 8; END_IF
    3: C2_Run := TRUE;
       IF C2_SpeedOK THEN State := 4; ELSIF tS2.Q THEN State := 8; END_IF
    4: C1_Run := TRUE;
       IF C1_SpeedOK THEN State := 5; ELSIF tS1.Q THEN State := 8; END_IF
    5: IF StopCmd THEN State := 6; END_IF
    6: C1_Run := FALSE;
       IF tDrain1.Q THEN State := 7; END_IF
    7: C2_Run := FALSE;
       IF tDrain2.Q THEN State := 0; END_IF   // C3 stops on entering state 0
    8: C1_Run := FALSE; C2_Run := FALSE; C3_Run := FALSE; Horn := FALSE;
       IF ResetCmd AND EStopOK AND PullCordOK THEN State := 0; END_IF
END_CASE
END_PROGRAM
```

### Telematics, Condition Monitoring and Data Integration

**Data path.** Machine ECUs publish on CAN. A telematics gateway reads selected signals and sends them over site wireless, cellular or satellite to a data platform.

| Data | Source | Use |
| --- | --- | --- |
| Engine, fuel and hours | J1939 | Utilization, fuel efficiency, service planning |
| Fault codes (DM1) | J1939 | Maintenance planning |
| Payload and cycle data | Onboard payload system | Production tracking |
| Tire pressure and temperature | Tire monitoring system | Safety and cost control |
| Vibration, temperature, oil condition | Condition sensors | Predictive maintenance |
| Position and state | GNSS, controllers | Dispatch, safety, auditing |

**Telematics data exchange standard.** ISO 15143-3 defines worksite telematics data exchange for earth-moving machinery, with roots in the AEMP 2.0 specification. [Unverified] Confirm the current edition and data format with the equipment vendor.

**MQTT telemetry example (Python, `paho-mqtt` 2.x).** Client API details differ between library versions.

```python
import json
import time
import paho.mqtt.client as mqtt

BROKER = "broker.mine.example"
BASE = "site1/pit/haul/HT-214"

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="HT-214")
client.tls_set(ca_certs="ca.pem", certfile="ht214.pem", keyfile="ht214.key")
client.will_set(f"{BASE}/status", json.dumps({"online": False}), qos=1, retain=True)
client.connect(BROKER, 8883, keepalive=15)
client.loop_start()
client.publish(f"{BASE}/status", json.dumps({"online": True}), qos=1, retain=True)

while True:
    msg = {
        "ts": time.time(),
        "lat": -23.3611, "lon": 119.7353,
        "speed_kph": 38.2,
        "payload_t": 218.4,
        "engine_rpm": 1650,
        "coolant_c": 89,
    }
    client.publish(f"{BASE}/telemetry", json.dumps(msg), qos=1)
    time.sleep(1)
```

Quality of service 1 can deliver duplicates, so consumers should tolerate repeats. A retained status message and a last-will message let the platform distinguish a quiet machine from an offline one. For long outages, add local buffering and ordered replay.

**OPC UA and Sparkplug B.** OPC UA suits plant integration with information models, and MQTT with Sparkplug B suits telemetry with birth and death state messages.

### Safety and Hazardous Areas

**Representative standards** (verify current editions and regional variants):

| Standard | Topic |
| --- | --- |
| ISO 17757 | Autonomous and semi-autonomous machine system safety (earth-moving and mining) |
| ISO 15817 | Remote operator control of earth-moving machinery |
| ISO 19296, ISO 20474 | General safety requirements for mining and earth-moving machinery |
| ISO 21815 | Collision awareness and avoidance for earth-moving machinery [Unverified: edition and parts] |
| ISO 19014 | Functional safety of machine control systems for earth-moving machinery [Unverified: parts and scope] |
| ISO 13849-1, IEC 62061 | Functional safety of machinery controls |
| IEC 60079 series, ATEX, IECEx | Equipment for explosive atmospheres |
| IEC 62443 | Industrial cybersecurity |

**Intrinsic safety (entity concept).** For an intrinsically safe loop, the associated apparatus (barrier) outputs must stay within the field device's input limits, and the cable's capacitance and inductance must fit within the allowance:

$$U_o \le U_i,\quad I_o \le I_i,\quad P_o \le P_i,\quad C_o \ge C_i + C_{cable},\quad L_o \ge L_i + L_{cable}$$

**Illustrative example (not a certificate):**

| Parameter | Barrier output | Field device input | Check |
| --- | --- | --- | --- |
| Voltage | $U_o = 12\ \text{V}$ | $U_i = 15\ \text{V}$ | $12 \le 15$ passes |
| Current | $I_o = 150\ \text{mA}$ | $I_i = 200\ \text{mA}$ | $150 \le 200$ passes |
| Power | $P_o = 0.9\ \text{W}$ | $P_i = 1.3\ \text{W}$ | $0.9 \le 1.3$ passes |
| Capacitance | $C_o = 500\ \text{nF}$ | $C_i = 10\ \text{nF}$ plus 300 m of cable at 200 pF/m ($60\ \text{nF}$) | $500 \ge 70$ passes |
| Inductance | $L_o = 5\ \text{mH}$ | $L_i = 100\ \mu\text{H}$ plus 300 m at $1\ \mu\text{H/m}$ ($300\ \mu\text{H}$) | $5 \ge 0.4$ passes |

Real installations use the values on the equipment certificates and follow the installation standard (for example IEC 60079-14).

**Safety principles for networked machines:**

- Safety functions run on safety-rated controllers or hard-wired circuits, not on the best-effort wireless network.
- Every wireless-dependent function has a defined behavior on link loss.
- Remote stop and emergency stop paths are tested periodically and after configuration changes.
- Personnel tags, geofences and exclusion zones are part of the documented safety case.

### Cybersecurity

| Practice | Mining application |
| --- | --- |
| Zones and conduits (IEC 62443) | Separate machine, plant, wireless, safety, corporate and vendor zones |
| DMZ | Place historians, remote-access gateways and integration servers between operations and corporate networks |
| Strong wireless authentication | Use certificate-based 802.1X for Wi-Fi, and SIM or certificate authentication for LTE/5G |
| Encrypted protocols | Use OPC UA sign-and-encrypt and MQTT over TLS with client certificates |
| Vendor access | Provide controlled, logged, time-limited remote sessions for OEM autonomy and support teams |
| Remote-site hardening | Lock physical ports, disable unused services, protect radio and tower equipment |
| Recovery | Keep offline backups of controller configurations, maps and autonomy settings, and rehearse restoration |

[Inference] Because a dispatch or autonomy outage can halt production, availability and recovery planning deserve the same attention as confidentiality.

### Reliability, Availability and Capacity Planning

$$A = \frac{MTBF}{MTBF + MTTR}$$

**Series chain.** Three wireless nodes in series, each with $A = 0.995$:

$$A_{series} = 0.995^3 \approx 0.985$$

That is about $(1 - 0.985075) \times 8760 \approx 131\ \text{h/year}$ of unavailability.

**Parallel redundancy.** Two independent paths, each with $A = 0.985075$:

$$A = 1 - (1 - 0.985075)^2 \approx 0.99978$$

That is about $2\ \text{h/year}$ of unavailability.

**Illustrative capacity plan**

| Traffic | Assumption | Load |
| --- | --- | --- |
| 60 trucks, telemetry and dispatch | 200 kbit/s each | $60 \times 0.2 = 12\ \text{Mbit/s}$ |
| 10 remote-operated machines | 24 Mbit/s each | $240\ \text{Mbit/s}$ |
| 20 drills, data and status | 1 Mbit/s each | $20\ \text{Mbit/s}$ |
| RTK corrections | Small per rover | Small, but needs low latency |
| Software updates and bulk logs | Scheduled | Burst, schedule off-peak |

All entries are assumptions. Measure real traffic during commissioning and size each cell or link for the busiest area, not the site average.

**Redundancy measures:** dual fiber paths and rings, spare trailer-mounted nodes, redundant core servers and brokers, backup power at towers and the core, local store-and-forward on machines, and overlapping radio coverage in critical zones.

### Common Failure Modes and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Intermittent CAN errors or bus-off | Termination wrong, wiring damage, connector fretting | Resistance test (about $60\ \Omega$), error counters, connector condition |
| Garbled or missing J1939 data | Wrong PGN or SPN decoding, address conflicts | Compare with the vendor's data dictionary, check Address Claimed messages |
| Trucks stop at coverage edges | Weak signal, handover failure | Drive test, check overlap and handover thresholds |
| Throughput drops far from the node | Mesh multi-hop sharing | Check hop count, add fiber-fed nodes or separate backhaul radios |
| RTK fix lost frequently | Stale corrections, multipath, obstructed sky | Check NTRIP link, correction age, antenna placement |
| Remote operation lag or jitter | Network congestion, encoder settings | Measure one-way delay, prioritize traffic, review video settings |
| Network outage after blasting or digging | Cable or fiber damage | Check ring status, OTDR trace, protect routes |
| Telemetry gaps | Broker or link backlog, expired credentials | Broker logs, retained status messages, certificate validity |
| Time-related log mismatches | NTP or PTP drift | Check time server status and offsets |

### Commissioning Workflow

1. **Site survey and link budget:** model coverage from terrain data, then verify with test transmitters.
2. **Core and backbone:** install the fiber ring, core switching, time services and security zones.
3. **Wireless rollout:** install nodes, test handover and capacity along haul roads and in work areas.
4. **Positioning:** commission base stations, NTRIP service and monitoring of correction quality.
5. **Machine integration:** verify gateways, CAN data mapping, onboard networks and safety systems.
6. **Safety validation:** test stops, geofences, proximity alerts and link-loss behavior under controlled conditions.
7. **Staged autonomy or remote trials:** start with limited zones, then expand.
8. **Failure testing:** break links, disconnect nodes, remove corrections and verify defined behavior.
9. **Handover:** document IP plans, radio plans, safe-state logic, procedures and spares.

### Design Checklist

1. Separate on-machine buses from site networks and gateway only required data.
2. Build link budgets and Fresnel clearance checks for every long link, and verify them on site.
3. Plan coverage for where the work will be, not just where it is.
4. Define behavior for loss of link, heartbeat, positioning and corrections on every autonomous or remote machine.
5. Keep emergency stops, proximity response and protective stops independent of wireless links.
6. Calculate stopping distances, position age errors and latency budgets from measured data.
7. Use ring or dual-path fiber for the core, and protect it from machinery and blasting.
8. Confirm certification requirements for every device placed in classified or gassy areas.
9. Control radio use near blast areas according to explosives guidance.
10. Segment networks into IEC 62443 zones and control vendor access.
11. Design for availability with redundant paths, spares and local buffering.
12. Document protocols, data dictionaries, addresses and recovery procedures before commissioning.

### Knowledge Checkpoints

1. **Decode the J1939 identifier `0x18FEF100`.** Priority $=6$, PF $=0xFE\ (254 \ge 240)$ so it is PDU2, PS $=0xF1$, giving PGN $0xFEF1 = 65265$ (CCVS1), source address $0$.
2. **Compute the link margin for a 3 km, 5.8 GHz link with $P_t = 27\ \text{dBm}$, $G_t = G_r = 14\ \text{dBi}$, 3 dB losses and $-80\ \text{dBm}$ sensitivity.** $FSPL \approx 9.54 + 75.27 + 32.44 = 117.25\ \text{dB}$, $P_r \approx 55 - 3 - 117.25 = -65.25\ \text{dBm}$, margin $\approx 14.75\ \text{dB}$.
3. **A truck at 50 km/h detects link loss after 0.8 s and then decelerates at 2.5 m/s². How far does it travel?** $v = 13.89\ \text{m/s}$, so $s = 13.89 \times 0.8 + \frac{13.89^2}{2 \times 2.5} \approx 11.11 + 38.58 = 49.7\ \text{m}$.
4. **What is the worst-case load of 600 frames/s at 500 kbit/s with 160-bit frames?** $\frac{600 \times 160}{500000} = 19.2\%$.
5. **Why should collision-stopping logic not depend on the site wireless link?** Wireless latency varies and links drop, so the response must be local to the machine so that it still works when the link fails.
6. **Two wireless hops each with $A = 0.99$ are in series. What is the availability, and how does a second independent path change it?** Series: $0.99^2 = 0.9801$. With two such paths in parallel: $1 - (1 - 0.9801)^2 = 1 - 0.000396 \approx 0.9996$.

**Conclusion**

Mining and heavy equipment networking joins vehicle buses, site-wide wireless, positioning, autonomy, remote operation, fixed-plant automation and hazardous-area practice under one overriding rule: safety and production must survive loss of any single link. The consistent design method is to isolate machine networks, size wireless links with link budgets, convert latency into distance, define a tested safe state for every loss condition, keep safety functions local, and engineer redundancy where an outage stops production.

**Related Topics**

- SAE J1939 diagnostics (DM1, DM2) and transport protocols
- CANopen device profiles and CANopen Safety for mobile machinery
- CAN FD and automotive Ethernet for perception sensors
- Private LTE and 5G network design for open-pit and underground mines
- Wi-Fi mesh planning and trailer-mounted node deployment
- RTK correction networks and NTRIP configuration
- Underground communications: leaky feeder, mesh and TTE
- Autonomous haulage safety cases (ISO 17757)
- Teleoperation design: video, latency and haptics
- Collision awareness and proximity detection (ISO 21815)
- Intrinsic safety and explosive atmosphere equipment (IEC 60079)
- IEC 61850 for mine electrical protection
- Conveyor control and monitoring networks
- ISO 15143-3 telematics and fleet data integration
- IEC 62443 zone and conduit design for mining operations