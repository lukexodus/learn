## Real Time Location and Telematics


Real-time location and telematics give a supply network a continuous digital record of where physical assets are and what condition they are in. A tiered supply structure arranges suppliers by their distance from the brand owner or OEM: Tier-1 suppliers sell directly to the OEM, Tier-2 suppliers sell to Tier-1, Tier-3 suppliers sell to Tier-2, and so on back to raw materials. Between tiers, goods move on trucks, trailers, containers, rail cars, and returnable racks. Inside each tier, they move through yards, warehouses, and production lines. Real Time Location Systems (RTLS) cover the local, high-precision layer and telematics covers the wide-area layer. Together they replace "where is it probably?" with "where is it now, how is it, and when will it arrive?"

### Scope and Definitions

- **Real Time Location System (RTLS):** infrastructure (anchors, readers, gateways) plus tags that continuously estimate the position of assets, people, or vehicles, typically inside a facility, yard, or campus.
- **Telematics:** the combination of telecommunications and informatics. A device on a vehicle or machine collects position, engine, sensor, and driver-behavior data and transmits it over cellular or satellite links to a cloud platform.
- **Checkpoint tracking:** an identification technology (barcode or RFID) records a location only when an object passes a known read point.

| Dimension | RTLS | Telematics | Checkpoint tracking |
| --- | --- | --- | --- |
| Coverage | Building, yard, campus | Road, rail, sea, air (wide area) | Fixed read points only |
| Position update | Continuous (sub-second to seconds) | Periodic (seconds to hours) | Event-driven |
| Typical accuracy | Centimeters to a few meters | Meters (GNSS) | Zone-level |
| Infrastructure | Anchors, gateways, tags | Onboard device plus cellular or satellite | Scanners, portals |
| Core output | Asset position, proximity, zone | Position, speed, vehicle and sensor data | Identity plus time and place |
| Typical use | Tool, WIP, forklift, yard tracking | Fleet, trailer, container visibility | Dock receiving, shipping |

**Key Points**

- RTLS answers "where inside this site," telematics answers "where on the network," and checkpoint tracking answers "did it pass this point."
- Real deployments combine all three. Telematics brings a shipment to the gate, yard RTLS places it at a dock door, and barcode or RFID scans confirm content.
- Visibility is only valuable when location events are tied to business identifiers (shipment ID, SSCC, asset ID, purchase order) and shared with the next tier.

### Positioning Principles

#### Global Navigation Satellite Systems (GNSS)

GNSS is the family of satellite constellations (GPS, Galileo, GLONASS, BeiDou, plus regional systems) that lets a receiver compute its position from timing signals. Each satellite transmits its position and a precise timestamp, and the receiver measures a **pseudorange** to each satellite:

$$\rho_i = \sqrt{(x-x_i)^2 + (y-y_i)^2 + (z-z_i)^2} + c\,\delta t$$

There are four unknowns: the receiver coordinates $x, y, z$ and the receiver clock bias $\delta t$. At least four satellites are therefore needed for a 3D fix. The receiver linearizes around an initial guess and solves by least squares:

$$\Delta\mathbf{x} = (G^{T}G)^{-1}G^{T}\Delta\boldsymbol{\rho}$$

where $G$ is the geometry matrix of unit line-of-sight vectors. Satellite geometry sets how pseudorange errors scale into position error. The dilution of precision (DOP) captures this:

$$\sigma_{pos} \approx \text{DOP}\times\sigma_{UERE}$$

**Example**

With a user equivalent range error $\sigma_{UERE} = 3\ \text{m}$ (illustrative) and $\text{HDOP} = 1.5$, the horizontal error is about $1.5 \times 3 = 4.5\ \text{m}$ (1σ). Poor geometry (high DOP) or a blocked sky inflates this.

| Technique | Typical result | Notes |
| --- | --- | --- |
| Standalone GNSS | A few meters in open sky | Degrades in urban canyons, tunnels, and under cover |
| Multi-constellation, multi-frequency (for example L1/L5) | Better multipath and ionospheric handling | Common in newer receivers |
| Differential GNSS / SBAS | Sub-meter to meter | Uses regional correction services |
| RTK (real-time kinematic) | Centimeter-level | Needs a nearby base station or network corrections (for example via NTRIP) |
| PPP (precise point positioning) | Decimeter-level after convergence | Needs correction streams and convergence time |
| Assisted GNSS (A-GNSS) | Faster time to first fix | Downloads ephemeris over the network |
| Dead reckoning (IMU plus wheel speed) | Bridges short GNSS outages | Error grows with time since last fix |

Telematics devices on vehicles usually fuse GNSS with an inertial measurement unit (IMU) and the vehicle's speed signal so position continues through tunnels and short signal losses.

#### Ranging and Multilateration

Local RTLS technologies estimate distances or angles between a tag and fixed anchors at known positions, then solve for the tag position.

| Method | Measured quantity | Principle | Sensitivity |
| --- | --- | --- | --- |
| RSSI | Received signal strength | Path-loss model converts power to distance | Very sensitive to multipath, body shadowing, orientation |
| ToF / TWR | Round-trip time | Distance $= c \times$ flight time | Needs precise clocks; robust in good conditions |
| TDoA | Time difference at multiple anchors | Intersection of hyperbolas | Needs anchor time synchronization |
| AoA / AoD | Phase difference across antenna array | Direction of arrival or departure | Needs antenna arrays; calibration |
| Fingerprinting | Signal map matched to a surveyed database | Pattern matching | Requires survey and re-survey after changes |

**RSSI path-loss model**

$$\text{RSSI}(d) = \text{RSSI}(d_0) - 10\,n\,\log_{10}\!\left(\frac{d}{d_0}\right) + X_\sigma$$

Here $n$ is the path-loss exponent (about 2 in free space, often 2.5 to 4 indoors) and $X_\sigma$ is zero-mean shadowing noise. Inverting it gives the estimated distance:

$$d = d_0 \cdot 10^{\frac{\text{RSSI}(d_0)-\text{RSSI}}{10\,n}}$$

**Example**

With $\text{RSSI}(1\ \text{m}) = -59\ \text{dBm}$, $n = 2.5$, and a measured $-80\ \text{dBm}$:

$$d = 10^{\frac{-59-(-80)}{25}} = 10^{0.84} \approx 6.9\ \text{m}$$

A shadowing standard deviation of several dB changes this estimate by a large factor, which is why RSSI ranging gives coarse results.

**Time-of-flight ranging**

Radio waves travel about $0.2998\ \text{m/ns}$, so 1 ns of timing error is roughly 30 cm of range error. Single-sided two-way ranging (SS-TWR) estimates flight time as:

$$t_{prop} = \frac{T_{round}-T_{reply}}{2}$$

**Example**

If $T_{round} = 300.040\ \mu\text{s}$ and $T_{reply} = 300.000\ \mu\text{s}$, then $t_{prop} = 20\ \text{ns}$ and $d \approx 6.0\ \text{m}$.

SS-TWR is sensitive to clock offset between the two devices. The flight-time error is approximately $\tfrac{1}{2}T_{reply}(e_A - e_B)$ for fractional clock errors $e_A, e_B$. With $T_{reply} = 300\ \mu\text{s}$ and a 20 ppm relative offset, the error is $0.5 \times 300\times10^{-6} \times 20\times10^{-6} = 3\ \text{ns}$, about 0.9 m. Double-sided TWR (DS-TWR) cancels most of this error:

$$\hat{t}_{prop} = \frac{T_{r1}T_{r2} - T_{d1}T_{d2}}{T_{r1}+T_{r2}+T_{d1}+T_{d2}}$$

where $T_{r1}, T_{r2}$ are the two round-trip times and $T_{d1}, T_{d2}$ the two reply delays.

**Trilateration by linearization**

Given anchors $(x_i, y_i)$ and distances $d_i$, subtracting one circle equation from the others removes the quadratic terms and leaves linear equations.

**Example**

Anchors are at $A_1=(0,0)$, $A_2=(10,0)$, $A_3=(0,10)$, with measured distances $d_1 = 5$, $d_2 = \sqrt{65}$, $d_3 = \sqrt{45}$.

- Circle 1: $x^2 + y^2 = 25$
- Circle 2 minus circle 1: $-20x + 100 = 65 - 25 \Rightarrow x = 3$
- Circle 3 minus circle 1: $-20y + 100 = 45 - 25 \Rightarrow y = 4$

The tag is at $(3, 4)$. With more than three anchors or noisy distances, the system is solved by weighted least squares.

#### Fusion, Filtering and Map Matching

Raw position fixes are noisy. A **Kalman filter** combines a motion model with measurements. For a constant-velocity model with state $\mathbf{x}=[p, v]^T$:

$$\hat{\mathbf{x}}_{k|k-1} = F\hat{\mathbf{x}}_{k-1}, \qquad F=\begin{bmatrix}1 & \Delta t\\ 0 & 1\end{bmatrix}$$



$$K_k = P_{k|k-1}H^T\left(HP_{k|k-1}H^T+R\right)^{-1}, \qquad \hat{\mathbf{x}}_k = \hat{\mathbf{x}}_{k|k-1}+K_k\left(z_k-H\hat{\mathbf{x}}_{k|k-1}\right)$$

- **Particle filters** handle non-linear or multi-modal cases, such as indoor maps with walls.
- **Map matching** snaps vehicle fixes to the road network, using road geometry and heading. It also resolves parallel roads and ramps.
- **Sensor fusion** adds IMU, wheel odometry, barometer (floor level), and magnetometer data.

#### Accuracy Metrics

| Metric | Meaning |
| --- | --- |
| CEP50 (circular error probable) | Radius of the circle containing 50% of fixes |
| R95 | Radius containing 95% of fixes |
| 2DRMS | $2\sqrt{\sigma_x^2+\sigma_y^2}$, containing roughly 95% to 98% of fixes depending on error shape |
| Precision vs. accuracy | Precision is repeatability. Accuracy is closeness to truth. |
| Availability / TTFF | Fraction of time a valid fix exists, and time to first fix |

For circular Gaussian error with per-axis standard deviation $\sigma$, $\text{CEP50} \approx 1.1774\sigma$ and $R95 \approx 2.4477\sigma$.

**Key Points**

- GNSS is the default outdoor layer. Local radio (UWB, BLE, Wi-Fi) fills the indoor and yard layer where GNSS is unavailable or too coarse.
- Always specify accuracy as a statistic (CEP50, R95) together with the environment it was measured in.
- Filtering and fusion improve usable accuracy more cheaply than adding anchors, but they cannot remove systematic errors such as severe multipath.

### Positioning Technology Landscape

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" role="img" aria-label="Typical positioning accuracy by technology (svg_diagram)">
<title>Typical Positioning Accuracy by Technology (svg_diagram)</title>
<rect width="900" height="440" fill="#ffffff" />
<g font-family="Arial, Helvetica, sans-serif">
<text x="450" y="28" font-size="16" font-weight="bold" fill="#111111" text-anchor="middle">Typical Positioning Accuracy by Technology (svg_diagram)</text>
<text x="450" y="46" font-size="11" font-style="italic" fill="#444444" text-anchor="middle">Illustrative typical ranges on a log scale; real results vary with environment and configuration</text>
<line x1="260" y1="54" x2="260" y2="358" stroke="#dddddd" />
<line x1="364" y1="54" x2="364" y2="358" stroke="#dddddd" />
<line x1="468" y1="54" x2="468" y2="358" stroke="#dddddd" />
<line x1="572" y1="54" x2="572" y2="358" stroke="#dddddd" />
<line x1="676" y1="54" x2="676" y2="358" stroke="#dddddd" />
<line x1="780" y1="54" x2="780" y2="358" stroke="#dddddd" />
<text x="250" y="77" font-size="12" fill="#111111" text-anchor="end">RTK / PPP GNSS</text>
<rect x="260" y="62" width="73" height="20" rx="3" fill="#355c9a" />
<text x="339" y="77" font-size="11" fill="#111111">1–5 cm</text>
<text x="250" y="111" font-size="12" fill="#111111" text-anchor="end">UWB (IEEE 802.15.4z)</text>
<rect x="364" y="96" width="50" height="20" rx="3" fill="#2e8b57" />
<text x="420" y="111" font-size="11" fill="#111111">10–30 cm</text>
<text x="250" y="145" font-size="12" fill="#111111" text-anchor="end">BLE angle-of-arrival</text>
<rect x="437" y="130" width="63" height="20" rx="3" fill="#2e8b57" />
<text x="506" y="145" font-size="11" fill="#111111">0.5–2 m</text>
<text x="250" y="179" font-size="12" fill="#111111" text-anchor="end">Wi-Fi RTT (FTM)</text>
<rect x="468" y="164" width="50" height="20" rx="3" fill="#2e8b57" />
<text x="524" y="179" font-size="11" fill="#111111">1–3 m</text>
<text x="250" y="213" font-size="12" fill="#111111" text-anchor="end">GNSS (standalone)</text>
<rect x="499" y="198" width="73" height="20" rx="3" fill="#355c9a" />
<text x="578" y="213" font-size="11" fill="#111111">2–10 m</text>
<text x="250" y="247" font-size="12" fill="#111111" text-anchor="end">BLE RSSI proximity</text>
<rect x="518" y="232" width="54" height="20" rx="3" fill="#2e8b57" />
<text x="578" y="247" font-size="11" fill="#111111">3–10 m</text>
<text x="250" y="281" font-size="12" fill="#111111" text-anchor="end">UHF RFID portal</text>
<rect x="468" y="266" width="104" height="20" rx="3" fill="#b8860b" />
<text x="578" y="281" font-size="11" fill="#111111">zone-level</text>
<text x="250" y="315" font-size="12" fill="#111111" text-anchor="end">LoRaWAN TDoA</text>
<rect x="603" y="300" width="104" height="20" rx="3" fill="#8b4a8b" />
<text x="713" y="315" font-size="11" fill="#111111">20–200 m</text>
<text x="250" y="349" font-size="12" fill="#111111" text-anchor="end">Cellular Cell-ID / E-CID</text>
<rect x="676" y="334" width="104" height="20" rx="3" fill="#8b4a8b" />
<text x="786" y="349" font-size="11" fill="#111111">100 m–1 km+</text>
<line x1="260" y1="362" x2="780" y2="362" stroke="#444444" stroke-width="1.5" />
<text x="260" y="380" font-size="11" fill="#111111" text-anchor="middle">1 cm</text>
<text x="364" y="380" font-size="11" fill="#111111" text-anchor="middle">10 cm</text>
<text x="468" y="380" font-size="11" fill="#111111" text-anchor="middle">1 m</text>
<text x="572" y="380" font-size="11" fill="#111111" text-anchor="middle">10 m</text>
<text x="676" y="380" font-size="11" fill="#111111" text-anchor="middle">100 m</text>
<text x="780" y="380" font-size="11" fill="#111111" text-anchor="middle">1 km</text>
<text x="520" y="398" font-size="12" fill="#111111" text-anchor="middle">Typical horizontal position error (log scale) (svg_diagram)</text>
<rect x="200" y="410" width="12" height="12" fill="#355c9a" />
<text x="218" y="421" font-size="11" fill="#111111">Satellite (GNSS)</text>
<rect x="360" y="410" width="12" height="12" fill="#2e8b57" />
<text x="378" y="421" font-size="11" fill="#111111">Local radio infrastructure</text>
<rect x="560" y="410" width="12" height="12" fill="#b8860b" />
<text x="578" y="421" font-size="11" fill="#111111">Checkpoint / zone</text>
<rect x="720" y="410" width="12" height="12" fill="#8b4a8b" />
<text x="738" y="421" font-size="11" fill="#111111">Wide-area network</text>
</g>
</svg>

| Technology | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| GNSS | Satellite timing signals | Global, no site infrastructure | Needs sky view; poor indoors; spoofing and jamming risk |
| UWB (IEEE 802.15.4z, commonly channels near 6.5 and 8 GHz) | Wideband pulses; ToF ranging or TDoA; secure ranging via scrambled timestamp sequence | Decimeter-level accuracy; good multipath resistance | Anchor infrastructure cost; regional regulatory differences |
| BLE RSSI | Beacon signal strength | Cheap tags; long battery life; phone-compatible | Coarse; noisy |
| BLE direction finding (Bluetooth 5.1 and later) | Angle of arrival or departure from antenna arrays | Sub-meter to meter accuracy possible | Needs array-capable locators and calibration |
| BLE Channel Sounding (Bluetooth Core 6.0) | Phase-based ranging and round-trip timing | Standardized secure ranging | [Unverified: product availability and field accuracy vary] |
| Wi-Fi | RSSI fingerprinting; round-trip time (IEEE 802.11mc FTM); IEEE 802.11az | Reuses existing access points | Meter-level at best; tag power consumption |
| Active RFID (for example ISO/IEC 18000-7 at 433 MHz) and ISO/IEC 24730 RTLS series | Battery tags beaconing to readers | Long range (tens of meters or more); rugged | Higher tag cost; coarse unless dense |
| Passive UHF RFID | Read events at portals and zones | No battery; very low tag cost | Zone-level only; needs read points |
| LoRaWAN geolocation | TDoA across gateways | Low power; wide area; low data rate | Tens to hundreds of meters |
| Cellular (Cell-ID, E-CID, 5G NR positioning in 3GPP Release 16 and later) | Network-based timing and angle measurements | Uses existing network | Accuracy depends on deployment [Unverified: field performance varies] |
| Computer vision / LiDAR SLAM | Cameras or scanners with mapping | Positions untagged objects and robots | Compute cost; lighting; privacy concerns |
| Ultrasound / infrared | Room-level signals | Room or bay precision | Line of sight; limited range |

**Selection guide**

| Use case | Typical choice |
| --- | --- |
| Over-the-road truck tracking | GNSS plus cellular telematics control unit (TCU) |
| Unpowered trailer or container | Battery GNSS tracker over LTE-M or NB-IoT, with sleep and low reporting frequency |
| Returnable racks and totes (open loop) | Low-cost BLE, LoRaWAN, or cellular trackers, plus RFID at checkpoints |
| Yard slot-level positioning | GNSS with geofences; UWB or BLE where bay-level accuracy is needed |
| Indoor tools, WIP, kits | UWB for sub-meter; BLE for room or zone level |
| Forklift and pedestrian safety | UWB proximity zones |
| Cold chain | Sensor loggers or tags with BLE, cellular, or LoRaWAN uplink |
| Heavy equipment | OEM telematics data exchanged through standard APIs |

**Battery-life example**

A BLE beacon transmits an advertisement of about 1 ms duration at 8 mA once per second and sleeps at 1 µA between transmissions:

$$I_{avg} = \frac{8\ \text{mA}\times 1\ \text{ms}}{1000\ \text{ms}} + 0.001\ \text{mA} = 0.009\ \text{mA}$$

A 220 mAh coin cell gives $220/0.009 \approx 24{,}400\ \text{h} \approx 2.8$ years. Derating to 70% usable capacity gives about 2 years. This is hypothetical and ignores temperature, self-discharge, and cell chemistry.

### Telematics Architecture

#### Telematics Control Unit

A **telematics control unit (TCU)** is the onboard device. Typical building blocks:

- **GNSS receiver** with an antenna and often an IMU for dead reckoning and harsh-event detection.
- **Cellular modem** (LTE-M, NB-IoT, LTE Cat 1/4, or 5G). Satellite modules are added for remote regions.
- **Vehicle interfaces:** CAN bus (SAE J1939, ISO 15765, and OBD-II/SAE J1979 for light vehicles), plus I/O for ignition, doors, and PTO (power take-off). Heavy-vehicle trailers use the ISO 11992 tractor-trailer interface.
- **Local short-range radios** (BLE, Wi-Fi) for sensors, driver identification, and configuration.
- **Memory and store-and-forward buffer** to hold data during coverage gaps.
- **Secure element** or protected storage for device identity and keys.

#### Vehicle and Equipment Data Sources

| Source | Standard or interface | Typical data |
| --- | --- | --- |
| Light-vehicle diagnostics | OBD-II (SAE J1979) | Diagnostic trouble codes, speed, RPM |
| Heavy-vehicle bus | SAE J1939; truck-OEM FMS-standard interface | Engine hours, fuel level, axle weight, PTO |
| Tractor-trailer link | ISO 11992 | Brake and trailer status |
| Driver-hours recording | Tachograph (EU) or ELD (US) | Driving and rest times |
| Heavy equipment | ISO 15143-3 (AEMP telematics data exchange) | Location, hours, fuel, fault data |
| Trailer and cargo sensors | BLE or wired sensors | Door, temperature, tire pressure, load |

Many OEMs also provide cloud APIs for their own factory-installed telematics. Choosing between aftermarket TCUs and OEM data feeds is a core architecture decision, and mixed fleets often use both.

#### Connectivity Options

| Option | Strengths | Limitations |
| --- | --- | --- |
| LTE Cat 1 / Cat 4 / 5G | High bandwidth; mature coverage | Higher power and modem cost |
| LTE-M | Low power; mobility support; good coverage | Moderate throughput |
| NB-IoT | Very low power; deep indoor coverage | Low throughput; limited mobility; variable availability by country |
| Satellite (GEO/LEO IoT) | Coverage at sea and in remote areas | Higher cost; latency and power vary |
| LoRaWAN | Low power; private network possible | Low data rate; gateway coverage needed |
| Wi-Fi / Ethernet | High bandwidth inside facilities | Local only |

International logistics often needs multi-network SIMs or eSIM roaming profiles. Roaming charges and network sunsets (such as retirement of older 2G/3G networks) are practical considerations that vary by country.

#### Reporting Strategy and Data Volume

Devices sample position often (for example 1 Hz) but transmit selectively to save data, power, and cost. Common triggers are:

- **Time:** a report every $T$ seconds while moving, a slower heartbeat while parked.
- **Distance:** a report after $D$ meters traveled.
- **Heading change ("corner pegging"):** a report when heading changes by more than $\theta$.
- **Event:** ignition on/off, geofence crossing, door open, temperature threshold, harsh braking.

**Example**

A 120-byte message every 30 seconds is 2,880 messages per day, or $2{,}880 \times 120 = 345{,}600\ \text{B} \approx 0.33\ \text{MiB}$ per vehicle per day. For 10,000 vehicles:

$$345{,}600 \times 10{,}000 = 3.456\times 10^{9}\ \text{B} \approx 3.5\ \text{GB/day}$$

or about 104 GB over 30 days. Protocol overhead (TLS, headers) comes on top [Inference: often a significant fraction for small messages]. Batching and compact encodings (for example binary or CBOR) cut this.

#### Example Message Payload

```json
{
  "deviceId": "TCU-004512",
  "assetId": "urn:epc:id:giai:0614141.TRL884",
  "ts": "2026-11-08T08:12:30Z",
  "seq": 88231,
  "lat": 14.5995,
  "lon": 120.9842,
  "speedKph": 62.4,
  "headingDeg": 184,
  "hdop": 0.9,
  "fixType": "3D",
  "ignition": true,
  "odometerKm": 412883.2,
  "engineHours": 9821.5,
  "temperatureC": 4.6,
  "doorOpen": false,
  "battMv": 12610
}
```

A device timestamp, a sequence number, and a quality indicator (`hdop`, `fixType`) let the platform order messages, detect gaps, and discard poor fixes.

### Platform Architecture and Event Processing

```mermaid
flowchart LR
    subgraph EDGE["Edge: Assets and Vehicles"]
        A1["GNSS TCU on truck or trailer"]
        A2["BLE and UWB tags on pallets, totes, tools"]
        A3["Sensors: temperature, door, shock"]
    end
    subgraph NET["Connectivity"]
        B1["Cellular: LTE-M, NB-IoT, 4G, 5G"]
        B2["Satellite"]
        B3["Gateways and anchors: Wi-Fi, Ethernet, LoRaWAN"]
    end
    subgraph PLAT["Cloud Platform"]
        C1["Ingestion: MQTT or HTTPS"]
        C2["Stream processing: dedupe, order, map-match, stop detection"]
        C3[("Time-series and event store")]
        C4["Geofence and ETA engine"]
    end
    subgraph APPS["Business Systems and Partners"]
        D1["TMS, YMS, WMS, MES"]
        D2["Control tower dashboards"]
        D3["Partner APIs: EDI 214, EPCIS, webhooks"]
    end
    A1 --> B1
    A1 --> B2
    A2 --> B3
    A3 --> A1
    B1 --> C1
    B2 --> C1
    B3 --> C1
    C1 --> C2
    C2 --> C3
    C2 --> C4
    C4 --> D1
    C3 --> D2
    C4 --> D3
```

**Processing stages**

1. **Ingestion:** devices publish over MQTT, CoAP, LwM2M, or HTTPS with TLS or DTLS. Brokers authenticate each device by certificate or token.
2. **De-duplication and ordering:** use the device sequence number and event time. Handle late and out-of-order data with event-time windows and watermarks, because store-and-forward devices deliver old data after reconnecting.
3. **Quality filtering:** drop fixes with high HDOP, too few satellites, or impossible speed between consecutive points.
4. **Map matching and enrichment:** snap to roads, attach shipment IDs, driver, and trailer associations, and join with master data (site GLNs, appointment windows).
5. **Event detection:** geofence enter/exit, stops, idling, harsh events, route deviations, and sensor threshold violations.
6. **ETA computation:** predict arrival and update continuously.
7. **Distribution:** push events to TMS, WMS, ERP, and partner systems, and expose query APIs and dashboards.

#### Geofencing

A **geofence** is a virtual boundary around a site, route corridor, or zone. Two common forms:

- **Circular:** center and radius, using the great-circle (haversine) distance:

$$d = 2R\arcsin\sqrt{\sin^2\!\left(\frac{\Delta\varphi}{2}\right)+\cos\varphi_1\cos\varphi_2\sin^2\!\left(\frac{\Delta\lambda}{2}\right)}$$

with $R \approx 6{,}371\ \text{km}$ (mean Earth radius), latitudes $\varphi$, and longitudes $\lambda$ in radians.

- **Polygon:** a point is inside if a ray cast from it crosses the polygon boundary an odd number of times (ray casting). This handles irregular yards and plant footprints.

Design rules:

- Make the geofence larger than the expected position error. A 5 to 10 m GNSS error will cause false crossings on a 10 m fence.
- Use **hysteresis**: a smaller enter radius and a larger exit radius, so a vehicle drifting at the edge does not generate repeated enter/exit events.
- Require a **minimum dwell** or consecutive confirmed fixes before declaring arrival.
- Model docks and yards in layers: a wide "approaching" fence, a "site" fence, and small "dock door" or "bay" zones.

#### Stop Detection and Dwell

A stop is typically declared when speed stays below a small threshold (for example 2 km/h) and positions stay within a small radius (for example 50 m) for a minimum time (for example 5 minutes). Dwell and detention time at a facility are computed as:

$$t_{dwell} = t_{exit} - t_{enter}$$

#### ETA Estimation

A simple ETA combines remaining distance, expected speed, regulated rest, and facility wait:

$$ETA = t_{now} + \sum_i \frac{d_i}{\bar{v}_i} + t_{rest} + t_{queue}$$

**Example**

A truck has 330 km remaining and an expected average speed of 66 km/h, so driving time is $330/66 = 5.0\ \text{h}$. Under the EU driving-time rules, a 45-minute break is required after 4.5 hours of cumulative driving [verify current regulation and the driver's remaining hours]. Assuming the driver has no accumulated driving time and a 30-minute expected dock queue:

$$ETA = t_{now} + 5.0 + 0.75 + 0.5 = t_{now} + 6.25\ \text{h}$$

Production systems add live traffic, historical speed profiles by road segment and time of day, weather, and the driver's remaining hours of service. Advanced systems output a distribution or confidence interval rather than a single time.

### Implementation Example: Geofence Events and Dwell Time

The following Python module implements a circular geofence with hysteresis and produces enter and exit events with dwell time. The test pings move along a single meridian so the distances are easy to verify (0.001° of latitude is about 111.2 m).

```python
import math

EARTH_RADIUS_M = 6_371_000.0


def haversine_m(lat1, lon1, lat2, lon2):
    """Great-circle distance in meters between two points (spherical model)."""
    p1, p2 = math.radians(lat1), math.radians(lat2)
    dphi = p2 - p1
    dlmb = math.radians(lon2 - lon1)
    a = math.sin(dphi / 2) ** 2 + math.cos(p1) * math.cos(p2) * math.sin(dlmb / 2) ** 2
    return 2 * EARTH_RADIUS_M * math.asin(math.sqrt(a))


class CircularGeofence:
    """Circular geofence with hysteresis: enter at enter_m, exit only beyond exit_m."""

    def __init__(self, name, lat, lon, enter_m, exit_m):
        assert exit_m >= enter_m
        self.name, self.lat, self.lon = name, lat, lon
        self.enter_m, self.exit_m = enter_m, exit_m
        self.inside = False
        self.entered_at = None

    def update(self, ts_s, lat, lon):
        d = haversine_m(self.lat, self.lon, lat, lon)
        event = None
        if not self.inside and d <= self.enter_m:
            self.inside, self.entered_at = True, ts_s
            event = {"type": "ENTER", "dwell_s": None}
        elif self.inside and d > self.exit_m:
            self.inside = False
            event = {"type": "EXIT", "dwell_s": ts_s - self.entered_at}
        return d, event


if __name__ == "__main__":
    LAT, LON = 14.5995, 120.9842
    gate = CircularGeofence("Tier-1 Plant Gate", LAT, LON, enter_m=500, exit_m=550)
    pings = [(0, 0.0060), (60, 0.0040), (120, 0.0010), (180, -0.0048), (240, -0.0050)]
    for t, dlat in pings:
        d, ev = gate.update(t, LAT + dlat, LON)
        line = f"t={t:>3}s  dist={d:6.1f} m  inside={gate.inside!s:<5}"
        if ev:
            line += f"  {ev['type']}"
            if ev["dwell_s"] is not None:
                line += f" dwell={ev['dwell_s']}s"
        print(line)
```

**Output**



```
t=  0s  dist= 667.2 m  inside=False
t= 60s  dist= 444.8 m  inside=True   ENTER
t=120s  dist= 111.2 m  inside=True 
t=180s  dist= 533.7 m  inside=True 
t=240s  dist= 556.0 m  inside=False  EXIT dwell=180s
```

At $t=180$ s the vehicle is 533.7 m away. That is outside the 500 m enter radius but inside the 550 m exit radius, so no exit event fires and flapping is avoided. The spherical Earth model differs from the WGS84 ellipsoid by a small fraction of a percent, which is negligible for geofences of this size. Behavior in production also depends on fix quality, reporting interval, and clock handling, so test with real traces.

### Condition Monitoring and Cold Chain

Telematics devices and tags can carry sensors so that location and condition are recorded together.

| Sensor | Purpose |
| --- | --- |
| Temperature and humidity | Cold chain compliance, pharma and food safety |
| Door / light | Detect unauthorized opening or tampering |
| Shock / tilt | Rough handling or tip-over of sensitive freight |
| Pressure and tire monitoring | Safety and efficiency |
| Weight / load | Payload verification and load-sharing |
| Fuel level | Consumption and theft detection |

**Mean kinetic temperature (MKT)** summarizes temperature excursions as a single equivalent isothermal value that reflects the Arrhenius dependence of degradation:

$$T_K = \frac{\Delta H/R}{-\ln\left(\dfrac{\sum_{i=1}^{n} e^{-\Delta H/(R\,T_i)}}{n}\right)}$$

where $T_i$ are the recorded temperatures in kelvin, $\Delta H$ is the activation energy (commonly 83.144 kJ/mol as a default), and $R$ is the gas constant. Excursion rules are typically specified by the product's labeled storage conditions, so apply the limits defined by the manufacturer or regulator rather than generic thresholds.

**Example**

A logger records every 5 minutes with an alarm limit of 8 °C. Seven consecutive readings above 8 °C span 30 minutes from first to last. The alert should fire after the first confirmed breach (after allowing for sensor noise), not after the trip ends, so corrective action is possible.

### Real-Time Visibility in Tiered Supply Structures

**Refreshers:** an **advance ship notice (ASN)** is an electronic message announcing a shipment's contents before arrival. **EPCIS (Electronic Product Code Information Services)** is a GS1 standard for capturing and sharing supply chain events (what, when, where, why). A **control tower** is a central visibility function that aggregates events and exceptions across partners and modes.

#### Data Sources by Transport Mode

| Mode | Typical location and status source | Notes |
| --- | --- | --- |
| Road | TCU or ELD telematics, driver mobile app, trailer trackers | Highest-frequency data; privacy considerations |
| Rail | Railcar GNSS trackers, railroad event feeds, AEI RFID readers (North America) | Event feeds are often milestone-based |
| Ocean | AIS (vessel transponders), carrier milestone events, container IoT devices | Container identified by ISO 6346 number |
| Air | Flight status, ADS-B, ULD (unit load device) trackers, airline cargo messages | Milestone-oriented |
| Last mile | Driver mobile apps with GNSS | Proof of delivery |
| Yard and plant | Gate OCR, geofences, UWB or BLE RTLS | Door and slot assignment |

Standards such as EDI 214 (shipment status message in ANSI X12) or EDIFACT IFTSTA carry status milestones. Container shipping and air cargo data models (DCSA track-and-trace events, IATA ONE Record) are developing API-based alternatives. Standards adoption varies by carrier and region.

#### Roles by Tier

| Tier | Typical flows | Location and telematics use | Typical challenge |
| --- | --- | --- | --- |
| Tier-3 (raw materials) | Bulk by rail, tanker, barge | Railcar and tanker GNSS, bulk-lot sensors | Low connectivity; mixed ownership of equipment |
| Tier-2 (components) | Milk runs, regional trucking | Fleet telematics, in-plant WIP and tool RTLS | Small suppliers with limited IT |
| Tier-1 (modules) | Just-in-time (JIT) and just-in-sequence (JIS) deliveries | Precise ETA to the dock, yard slot management, returnable rack tracking | ETA accuracy; dock congestion |
| OEM | Line-side delivery, outbound vehicles | Gate geofences, yard RTLS, finished-goods tracking | High volumes; many carriers |
| Distribution and retail | Cross-dock, store replenishment | Trailer tracking, door-level RTLS, cold-chain monitoring | Temperature compliance; dwell time |

#### Propagating Location Events Across Tiers

```mermaid
sequenceDiagram
    participant T2 as Tier-2 Carrier TCU
    participant P as Visibility Platform
    participant T1 as Tier-1 WMS and Dock Scheduler
    participant OEM as OEM Line-Side Scheduler
    T2->>P: Position, speed, temperature every 30 s
    P->>P: Map-match, update ETA, evaluate geofences
    P->>T1: ETA update webhook when change exceeds 15 min
    T1->>T1: Re-plan dock slot and kitting
    T1->>OEM: Revised ASN ETA via EDI or API
    P->>T1: Geofence ENTER at plant gate
    T1->>OEM: Arrival event for sequenced delivery
```

Each tier consumes the event relevant to its decision. The Tier-1 plant rebooks a dock slot, and the OEM adjusts line sequencing. Upstream tiers usually need only milestone events and ETAs, not the carrier's full breadcrumb trail.

#### Sharing Location Events with EPCIS

A geofence arrival can be published as an EPCIS 2.0 event that links the location observation to the logistic unit's SSCC (Serial Shipping Container Code), with an attached sensor reading:

```json
{
  "@context": ["https://ref.gs1.org/standards/epcis/2.0.0/epcis-context.jsonld"],
  "type": "EPCISDocument",
  "schemaVersion": "2.0",
  "creationDate": "2026-11-08T08:15:00Z",
  "epcisBody": {
    "eventList": [
      {
        "type": "ObjectEvent",
        "eventTime": "2026-11-08T08:14:52Z",
        "eventTimeZoneOffset": "+00:00",
        "epcList": ["urn:epc:id:sscc:0614141.1234567890"],
        "action": "OBSERVE",
        "bizStep": "arriving",
        "disposition": "in_progress",
        "readPoint": { "id": "urn:epc:id:sgln:0614141.07346.1234" },
        "bizLocation": { "id": "urn:epc:id:sgln:0614141.07346.0" },
        "sensorElementList": [
          {
            "sensorMetadata": { "time": "2026-11-08T08:14:50Z" },
            "sensorReport": [
              { "type": "gs1:Temperature", "value": 4.6, "uom": "CEL" }
            ]
          }
        ]
      }
    ]
  }
}
```

Validate events against the current EPCIS and Core Business Vocabulary specifications before exchanging them with partners. Field usage and agreed vocabularies can differ by trading-partner profile.

#### Impact on Inventory Buffers

Better visibility reduces uncertainty in transit time. The standard safety-stock formula with demand variability $\sigma_D$ (per day) and lead-time variability $\sigma_L$ (days) is:

$$SS = z\sqrt{\bar{L}\,\sigma_D^2 + \bar{D}^2\sigma_L^2}$$

**Example**

Take $z = 1.65$ (about 95% service level), $\bar{D} = 100$ units/day, $\sigma_D = 20$, $\bar{L} = 5$ days, and $\sigma_L = 1.5$ days:

$$SS = 1.65\sqrt{5(400) + 10{,}000(2.25)} = 1.65\sqrt{24{,}500} \approx 258\ \text{units}$$

If proactive re-planning with live ETAs cuts effective $\sigma_L$ to 1.0 day (an assumption):

$$SS = 1.65\sqrt{2{,}000 + 10{,}000} = 1.65\sqrt{12{,}000} \approx 181\ \text{units}$$

That is a reduction of about 77 units (about 30%). The real effect depends on whether the extra information is actually acted on.

**Multi-tier visibility challenges**

- **Sub-tier gaps:** Tier-2 and Tier-3 suppliers often lack telematics. Common bridges are carrier-provided feeds, driver apps, low-cost battery trackers, and manual milestone entry.
- **Identity linkage:** a location event is only useful if the vehicle or tracker is linked to the shipment, PO, and SSCC. Record those associations at loading.
- **Data ownership:** the carrier, shipper, and receiver may each own part of the data. Contracts should define sharing, retention, and permitted use.
- **Confidentiality:** do not expose a Tier-2's customer or routing details to unrelated parties. Share event-level data on a need-to-know basis.
- **Time and location reference alignment:** use UTC timestamps and shared location identifiers (GLNs or coded site IDs) so events align across systems.

### In-Facility RTLS Use Cases

| Use case | What is tracked | Typical technology | Value |
| --- | --- | --- | --- |
| Yard management | Trailers, containers, tractors | GNSS tags; geofenced slots; gate OCR | Fewer search times; faster turns; detention evidence |
| Dock scheduling | Truck arrival and door occupancy | Geofence plus door sensors | Auto check-in; reduced queueing |
| Work-in-process (WIP) tracking | Bins, carriers, kits | UWB, BLE, or RFID zones | Real-time progress; less line stoppage |
| Tool and fixture tracking | Calibrated tools, dies, jigs | BLE or UWB tags | Reduced search time; calibration compliance |
| Forklift and pedestrian safety | Vehicles and people | UWB proximity zones | Collision warnings; speed limiting in zones |
| Autonomous mobile robots (AMRs) | Robots and loads | LiDAR SLAM, UWB, or visual markers | Navigation and fleet coordination |
| Returnable asset loops | Racks, pallets, totes | BLE, LoRaWAN, cellular, RFID | Loss reduction; pool optimization |

### Standards and Regulatory Landscape

| Area | Reference | Relevance |
| --- | --- | --- |
| UWB | IEEE 802.15.4z | Secure ranging and high-accuracy positioning |
| Bluetooth | Bluetooth Core 5.1 (direction finding), 6.0 (Channel Sounding) | Angle- and distance-based indoor positioning |
| Wi-Fi positioning | IEEE 802.11mc (FTM), 802.11az | Round-trip-time ranging |
| RTLS air interfaces and API | ISO/IEC 24730 series | Standardized RTLS definitions |
| Active RFID | ISO/IEC 18000-7 | 433 MHz active tags |
| Vehicle buses | SAE J1939, SAE J1979, ISO 15765, ISO 11992 | Reading vehicle and trailer data |
| Equipment telematics exchange | ISO 15143-3 | Standard data exchange for earth-moving and mining equipment |
| Event sharing | GS1 EPCIS and CBV 2.0 | Cross-company event visibility |
| Driver hours | EU tachograph regulations (including smart tachographs); US FMCSA electronic logging device rules (49 CFR Part 395) | Compliance data that doubles as location data |
| Vehicle cybersecurity | ISO/SAE 21434, UNECE R155 and R156 | Primarily for vehicle manufacturers; informs aftermarket device design |
| Industrial security | IEC 62443 | Security for industrial and plant networks |
| Radio regulation | National and regional spectrum rules (for example UWB power limits, UHF channel plans) | Deployment legality varies by country |

Regulatory dates and scope change over time, so verify current requirements for each jurisdiction before deployment.

### Security, Privacy and Governance

**Security threats and mitigations**

| Threat | Mitigation |
| --- | --- |
| GNSS jamming | Multi-constellation and multi-frequency receivers, IMU fallback, jamming detection and alerting |
| GNSS spoofing | Plausibility checks (jump in position or time), receiver authentication features where available, cross-check with cellular or Wi-Fi positioning |
| Device cloning or impersonation | Per-device certificates, secure element, mutual TLS |
| Data interception | TLS or DTLS everywhere; encrypted local radio links |
| Vehicle bus attacks via the TCU | Read-only CAN access where possible, isolation or gateway filtering, least-privilege command sets |
| Unsigned firmware | Signed over-the-air (OTA) updates with rollback protection |
| Tracker tampering or theft | Tamper switches, backup battery, "device offline" and power-disconnect alerts |
| API abuse | OAuth 2.0 with scoped tokens, rate limits, audit logs |

**Privacy and workforce considerations**

- Position data tied to a driver or employee is generally personal data under regimes such as the EU GDPR and many national laws. Define lawful basis, purpose, retention, and access controls, and consult counsel for the specific jurisdiction.
- Some jurisdictions require worker or works-council consultation before tracking staff. Consider "privacy mode" outside working hours, data minimization (share milestone events instead of full trails), and coarse-grained location for partners.
- Document who can see what: carrier, shipper, customer, and sub-tier suppliers should have different views.

### Deployment Methodology, KPIs and ROI

**Phased approach**

1. **Define use cases and decisions:** which decisions will use the data (dock planning, recovery, safety stock, detention claims)? Set target accuracy and latency per use case.
2. **Select technology by layer:** vehicle and trailer telematics, yard and indoor RTLS, and sensor needs. Check mixed-fleet and OEM-data options.
3. **Site and route survey:** map coverage (cellular, satellite), metal structures, interference, anchor locations, and mounting points. For indoor RTLS, test anchor geometry and calibrate.
4. **Pilot:** a limited fleet or zone, with ground-truth comparison (surveyed reference points) to measure accuracy statistics.
5. **Integrate:** TMS, YMS, WMS, MES, ERP, and partner APIs. Define identifiers (shipment, asset, location) and master-data ownership.
6. **Roll out and train:** installation quality checks, driver and dispatcher training, exception playbooks.
7. **Operate and improve:** monitor device health, battery levels, data gaps, and KPI trends. Revisit geofences and ETA models.

**Core KPIs**

| KPI | Definition |
| --- | --- |
| Location accuracy | CEP50 and R95 versus surveyed ground truth |
| Update latency | Time from measurement to availability in the business system |
| Device availability | Share of expected reports received, by device |
| ETA accuracy | $MAE = \frac{1}{n}\sum_i \lvert ETA_i - ATA_i \rvert$ (actual time of arrival $ATA$) |
| On-time in-full (OTIF) | Deliveries on time and complete divided by total deliveries |
| Dwell / detention time | Average and distribution of $t_{exit}-t_{enter}$ at sites |
| Asset utilization | Productive time divided by available time |
| Geofence event quality | Precision and recall of enter/exit events versus audited truth |
| Cold-chain compliance | Shipments with no excursion divided by total monitored shipments |
| Search time and asset loss | Time spent looking for assets; assets lost per year |

**ROI example (hypothetical figures)**

A carrier deploys telematics on 200 vehicles:

- Hardware: $150 per unit, so $30,000 one-time.
- Service: $25 per vehicle per month, so $200 \times 25 \times 12 = \$60{,}000$ per year.
- Fuel and idling savings: 4% of $18,000 annual fuel per vehicle, so $200 \times 18{,}000 \times 0.04 = \$144{,}000$ per year.
- Recovered detention charges: $40,000 per year.
- Annual benefit: $184,000. Annual net benefit after service: $184{,}000 - 60{,}000 = \$124{,}000$.

$$\text{Payback on hardware} = \frac{30{,}000}{184{,}000/12 - 5{,}000} \approx 2.9\ \text{months}$$

These numbers are illustrative. Real business cases should include installation labor, integration, change management, data-plan costs, and the share of benefits that depends on behavior change.

### Troubleshooting and Failure Modes

| Symptom | Likely causes | Remedies |
| --- | --- | --- |
| Position jumps or "teleporting" | Multipath, low satellite count, poor antenna placement, spoofing | Filter on HDOP, satellite count, and plausible speed; improve antenna mounting; enable multi-constellation |
| Vehicle shows in the wrong place at stops | GNSS drift while stationary | Freeze position when speed is near zero and ignition is off; apply stop-detection logic |
| Repeated enter/exit events at a site boundary | Fence smaller than position error; no hysteresis | Enlarge fence; use separate enter and exit radii; require consecutive fixes |
| Missing data from some trailers | Sleep mode, low battery, coverage gaps, antenna shielded by metal | Adjust wake schedule; use external antennas; store-and-forward buffering; battery health alerts |
| Out-of-order or duplicated messages | Store-and-forward upload, retries | Use sequence numbers and event-time processing; idempotent ingestion |
| ETA frequently wrong | Static speed assumptions, no traffic or rest-time model, stale position data | Use historical speed profiles, live traffic, hours-of-service, and facility wait models |
| Indoor positions drift or flip between zones | Anchor geometry, reflective surfaces, tag orientation | Re-survey and recalibrate; add anchors; tune filters; verify tag mounting |
| Tags die early | Reporting rate too high; cold temperatures; poor batteries | Reduce update rate; use motion-triggered reporting; select appropriate cell chemistry |
| Sensor alarms with no real excursion | Sensor placement near doors or cooling vents; calibration drift | Reposition sensors; calibrate regularly; apply alert confirmation logic |
| Partner cannot match events to shipments | Missing or inconsistent identifiers | Enforce shipment, SSCC, and location ID associations at load and at gate |

**Key Points**

- Treat every location as a measurement with uncertainty. Carry quality fields (HDOP, fix type, estimated error) through the pipeline and use them in decisions.
- Test accuracy and battery life in the real environment (metal trailers, cold storage, dense yards), not just on a bench.
- Measure geofence and ETA performance against audited truth, and tune them continuously.

### Best Practices and Common Pitfalls

- Start from the decision to be improved, then choose the data resolution needed. Not every use case needs seconds-level updates or centimeter accuracy.
- Layer technologies: wide-area telematics, yard-level geofences, and indoor RTLS or checkpoint scans only where the extra precision pays off.
- Associate each tracker with a business identifier at the moment of loading, and record the association as an event.
- Use open identifiers and standards (GS1 keys, EPCIS, ISO interfaces) so data survives vendor or partner changes.
- Design for intermittent connectivity: buffering, retries, and idempotent processing.
- Share only the data a partner needs, and agree on retention and permitted uses up front.
- Plan for device lifecycle: provisioning, battery replacement, firmware updates, and decommissioning.
- Common pitfalls: geofences smaller than position error, ignoring clock and timezone handling, relying on RSSI alone for precise indoor location, deploying trackers without identity linkage, and building dashboards no one uses to take action.

**Conclusion**

Real-time location and telematics turn the physical movement of goods, vehicles, and assets across a tiered supply network into timely, shareable data. GNSS and cellular telematics cover the wide-area layer. UWB, BLE, Wi-Fi, and RFID cover the yard and the plant floor. Value depends on end-to-end design: appropriate positioning technology for each layer, quality-aware data pipelines, geofencing and ETA logic tuned to real operations, identity linkage to shipments and logistic units, secure and privacy-conscious data sharing between tiers, and KPIs that tie the data to decisions such as dock planning, safety stock, and exception handling.

**Related Topics**

- GNSS receiver design, RTK, and PPP correction services
- UWB, BLE direction finding, and indoor positioning system design
- Yard management systems and dock appointment scheduling
- Transportation management systems (TMS) and multimodal visibility platforms
- ETA prediction models and machine learning for transit-time estimation
- Cold-chain monitoring, pharmaceutical logistics, and mean kinetic temperature
- IoT connectivity for logistics (LTE-M, NB-IoT, LoRaWAN, satellite IoT)
- EPCIS 2.0 and event-based multi-tier traceability
- Hours-of-service regulation, tachographs, and electronic logging devices
- Data privacy, GDPR, and governance for fleet and worker location data
- Cybersecurity for telematics devices and vehicle networks
- Control towers and supply chain digital twins