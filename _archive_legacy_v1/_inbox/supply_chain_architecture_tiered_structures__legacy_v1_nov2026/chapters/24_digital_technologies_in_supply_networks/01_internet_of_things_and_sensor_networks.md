## Internet of Things and Sensor Networks


### Overview

The **Internet of Things (IoT)** is a network of physical objects (sensors, tags, trackers, machines and vehicles) that sense, identify, compute and communicate over networks, often with little human involvement. A **sensor network** is a set of spatially distributed sensing nodes that cooperatively collect data about a physical environment and forward it to one or more collection points. In supply networks, the physical world is where value is created and lost, so IoT is the bridge between what actually happens to goods and equipment and the digital records that planning, compliance and customer systems rely on.

**Refresher: tiered supply chain.** Suppliers are ranked by distance from the brand owner: Tier-1 supplies the OEM directly, Tier-2 supplies Tier-1, and so on to raw materials (Tier-N). Digital maturity, connectivity and budgets differ widely between tiers, which shapes every IoT design choice.

**Refresher: Digital Product Passport (DPP).** A DPP is a structured digital record of a product, reachable through a data carrier and a unique identifier. Sensor-derived data (for example, state of health or storage conditions) can feed its dynamic parts.

#### The Sensing-to-Action Value Chain

1. **Sense:** measure a physical quantity or read an identity (temperature, shock, location, tag ID).
2. **Connect:** move the reading across a radio or wired link.
3. **Process at the edge:** validate, filter and aggregate close to the source.
4. **Ingest and store:** land the data in a platform with identity, time and context.
5. **Interpret:** detect events, predict failures, assess compliance.
6. **Act:** alert, reroute, adjust a machine, update a record, release or quarantine a batch.

**Key Points**

- IoT value comes from *closing the loop* to a decision or record, not from collecting data.
- Connectivity choice is driven by power, range, mobility, data volume and who owns the infrastructure; no single technology fits every tier.
- Sensor data is only as trustworthy as its calibration, identification, time stamping and security.
- Standards for identification, messaging and event exchange make multi-tier data sharing feasible.
- Security and regulation (device cybersecurity rules, product regulation) are now design inputs, not afterthoughts.

### Use Cases in Supply Networks

| Domain | Typical measurements | Sensors and tags | Decisions enabled |
| --- | --- | --- | --- |
| Cold chain | Temperature, humidity, door open, location | Data loggers, BLE or cellular trackers, sensor-enabled tags | Batch release, excursion alerts, spoilage claims |
| Asset and container tracking | Position, geofence events, motion | GNSS trackers, BLE beacons, RAIN RFID, satellite trackers | ETA, theft detection, dwell-time analysis |
| Condition monitoring in transit | Shock, tilt, vibration, light exposure | Accelerometers, tilt switches, light sensors | Damage attribution, handling process improvement |
| Warehouse and yard | Item presence, dock activity, environment | RAIN RFID readers, cameras, UWB or BLE real-time location | Inventory accuracy, automated receiving, labor planning |
| Manufacturing (Tier-1 to Tier-N plants) | Vibration, current, pressure, cycle counts | Industrial sensors, PLC data, edge gateways | Predictive maintenance, OEE, quality traceability |
| Raw material origin (agriculture, mining) | Soil moisture, weather, weight, location | LPWAN and satellite sensors, scales | Provenance records, yield and quality forecasts |
| Returnable and reusable assets | Location, fill state, cycles | Tags and trackers on pallets, crates, kegs | Loss reduction, pooling optimization |
| Products in use (circularity) | Usage, state of health, faults | Embedded sensors and telematics | Maintenance, resale value, end-of-life routing |
| Energy and emissions metering | Power, fuel, process emissions | Smart meters, flow sensors | Footprint data for upstream customers |

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" role="img">
<title>IoT and Sensor Network Layered Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="520" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">IoT and Sensor Network Layered Architecture (svg_diagram)</text>
<rect x="20" y="55" width="770" height="60" rx="8" fill="#f1e6ff" stroke="#5b2a99" />
<text x="405" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Application and business integration</text>
<text x="405" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">ERP, WMS, TMS, EPCIS events, passports, alerts, dashboards</text>
<rect x="20" y="125" width="770" height="60" rx="8" fill="#e6f0ff" stroke="#1f4e99" />
<text x="405" y="150" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Platform and analytics</text>
<text x="405" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Message broker, time-series store, digital twin, rules, machine learning</text>
<rect x="20" y="195" width="770" height="60" rx="8" fill="#e3f6e8" stroke="#1d6b34" />
<text x="405" y="220" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Edge and gateway</text>
<text x="405" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Protocol translation, validation, aggregation, store-and-forward, local control</text>
<rect x="20" y="265" width="770" height="60" rx="8" fill="#fff4d6" stroke="#8a6d00" />
<text x="405" y="290" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Connectivity</text>
<text x="405" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">BLE, Wi-Fi, LoRaWAN, NB-IoT, LTE-M, 5G, satellite, industrial Ethernet</text>
<rect x="20" y="335" width="770" height="60" rx="8" fill="#ffe6e6" stroke="#a02020" />
<text x="405" y="360" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Perception</text>
<text x="405" y="380" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Sensors, RFID and NFC tags, trackers, actuators, machine controllers</text>
<rect x="805" y="55" width="75" height="340" rx="8" fill="#e8e8e8" stroke="#444444" />
<text x="843" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111" transform="rotate(-90 843 225)">Security, identity, and device lifecycle</text>
<rect x="20" y="415" width="250" height="62" rx="8" fill="#e3f6e8" stroke="#1d6b34" />
<text x="145" y="440" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Tier-N sites</text>
<text x="145" y="460" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Low-power sensors, LPWAN or satellite</text>
<rect x="285" y="415" width="250" height="62" rx="8" fill="#e6f0ff" stroke="#1f4e99" />
<text x="410" y="440" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Tier-1 plants and hubs</text>
<text x="410" y="460" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Machine data, MQTT or OPC UA, gateways</text>
<rect x="550" y="415" width="240" height="62" rx="8" fill="#f1e6ff" stroke="#5b2a99" />
<text x="670" y="440" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">OEM and shared platform</text>
<text x="670" y="460" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Aggregated events, twins, analytics</text>

<text x="450" y="505" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">The same layers appear at every tier, with different technologies chosen per site</text>

</svg>

### Sensor and Device Fundamentals

#### Common Sensor Types

| Quantity | Sensing principle | Key specifications | Supply chain note |
| --- | --- | --- | --- |
| Temperature | Thermistor, RTD, thermocouple, digital IC | Accuracy, resolution, response time, range | Placement (core versus ambient) matters as much as sensor accuracy |
| Humidity | Capacitive polymer | Accuracy, hysteresis, drift | Condensation and contamination degrade readings |
| Pressure | Piezoresistive, MEMS | Range, accuracy, temperature compensation | Pallet loads, vacuum packaging, process lines |
| Shock and vibration | MEMS accelerometer | Range (g), bandwidth, noise | High sample rates; edge processing often needed |
| Location | GNSS, cellular or Wi-Fi positioning, UWB | Accuracy, time to first fix, power | GNSS needs sky view and costs energy |
| Light and door state | Photodiode, magnetic switch | Threshold, debounce | Tamper and unauthorized-opening evidence |
| Gas (for example ethylene, VOC) | Electrochemical, metal oxide | Selectivity, drift, warm-up | Produce ripening and spoilage detection |
| Weight | Load cell | Capacity, linearity, creep | Fill levels, inventory counting |
| Electrical load | Current transformer | Accuracy class, sampling | Equipment state, energy use |

#### Resolution and Quantization

An analog-to-digital converter with $N$ bits and reference voltage $V_{ref}$ resolves steps of:

$$\text{LSB} = \frac{V_{ref}}{2^{N}}$$

**Example.** A 12-bit converter with $V_{ref} = 3.3$ V:

$$\text{LSB} = \frac{3.3}{4096} \approx 0.806 \text{ mV}$$

With a temperature sensor producing 10 mV per °C, the quantization step corresponds to roughly $0.806/10 \approx 0.08$ °C. **Output:** resolution is about 0.08 °C, but resolution is not accuracy; calibration error, noise and placement usually dominate.

#### Sampling and Data Volume

- Slow-changing quantities (temperature in a warehouse) need only minutes-level sampling.
- Fast phenomena (vibration, shocks) must satisfy the Nyquist condition $f_s \ge 2 f_{max}$, which usually pushes computation to the edge.
- Raw data volume per day for one node: $V = f_s \times b \times 86400$ bytes, where $b$ is bytes per sample. A 1 Hz sensor with 8 bytes per sample produces $1 \times 8 \times 86400 = 691{,}200$ bytes per day, which is trivial on a mains-powered gateway but large for a battery-powered LPWAN node limited to small messages.

#### Calibration and Traceability

- Calibrate against reference standards at defined intervals, with records that show traceability to national standards (for example, calibration laboratories accredited to ISO/IEC 17025).
- Record sensor identity, calibration date, uncertainty and firmware version in the device metadata so a reading can be defended later.
- For food and pharmaceutical transport, relevant temperature recorder and monitoring requirements are set by sector regulations and standards, so confirm which apply to your lanes.

#### Power Budget and Battery Life

Average current for a duty-cycled node:

$$I_{avg} = \frac{I_{active}\, t_{active} + I_{sleep}\, t_{sleep}}{T}, \qquad L = \frac{C}{I_{avg}}$$

**Example.** A tracker draws 40 mA for 2 s every 600 s and 5 µA (0.005 mA) while sleeping for the remaining 598 s, with a 2400 mAh battery:

$$I_{avg} = \frac{40 \times 2 + 0.005 \times 598}{600} = \frac{82.99}{600} \approx 0.138 \text{ mA}$$



$$L = \frac{2400}{0.138} \approx 17{,}350 \text{ h} \approx 723 \text{ days} \approx 2.0 \text{ years}$$

**Output:** about two years under ideal assumptions. Cold temperatures, battery self-discharge, retries on weak links and cellular attach overhead can cut this substantially, so derate and measure in the field.

Design levers: lower the reporting rate, batch uploads, use event-triggered wake-ups, choose lower-power radios, and use energy harvesting where practical.

### Identification Technologies

Identification links a physical item to its digital record. It is often more valuable than any single sensor reading.

| Technology | Power | Typical range | Sensing | Notes |
| --- | --- | --- | --- | --- |
| 1D and 2D barcodes (including QR) | None | Line of sight | No | Lowest cost; needs optical read |
| NFC | Passive | Centimeters | Some chips | Phone-readable; good for consumer and service interactions |
| RAIN RFID (UHF) | Passive | Meters | Sensor-enabled variants exist | Reads without line of sight, bulk reading |
| Bluetooth LE tags and beacons | Battery or harvested | Tens of meters | Yes | Smartphone and gateway readable |
| Active RFID and UWB real-time location | Battery | Tens of meters | Optional | Precise indoor positioning, higher cost |

Key facts on RFID and identification:

- RAIN RFID refers to passive UHF RFID that follows the GS1 EPC UHF Gen2 protocol, which is also incorporated into the ISO/IEC 18000-63 air interface standard. A newer Gen2v3 protocol was introduced to operate more effectively in crowded RFID environments.
- ISO/IEC 18000-65:2026 extends the 18000-63 foundation to RFID systems with streaming sensors operating in the 860 to 930 MHz range, covering uses such as continuous temperature capture for cold chain monitoring and equipment monitoring.
- GS1 Digital Link encodes identifiers as web-resolvable addresses. One source describes release 1.7.0 as ratified in August 2026, with link types for items such as a product passport, sustainability information and service instructions. The same source notes that the EU ecodesign regulation does not mandate GS1, and that a QR code or Data Matrix with a Digital Link address is the primary carrier, with RFID and NFC as additions. [Unverified] Confirm the current version and carrier rules in the GS1 and EU publications.
- GS1 and the RAIN Alliance have published a joint position on RAIN RFID as a candidate carrier for passports, and practitioners stress that the same identifier should be encoded consistently across RFID and 2D carriers so that every carrier resolves to the same record.

### Connectivity

#### Technology Landscape

Values below are indicative and vary with implementation, spectrum, environment and configuration.

| Technology | Typical range | Typical data rate | Power | Mobility | Infrastructure | Best for |
| --- | --- | --- | --- | --- | --- | --- |
| BLE | 10 to 100 m | Up to about 1 to 2 Mbps (PHY) | Very low | Through gateways | Own gateways or phones | Tags, beacons, short-range asset sensing |
| Wi-Fi | 30 to 100 m indoors | High | Moderate to high | Roaming within site | Existing access points | Powered devices, rich data |
| Thread, Zigbee, other mesh | 10 to 100 m per hop | Low | Low | Fixed | Border routers | Building and plant sensor meshes |
| LoRaWAN | Several km | Roughly 0.3 to 50 kbps | Very low | Limited | Own or shared gateways | Static or slowly moving sensors, wide areas |
| NB-IoT | Operator coverage | Tens of kbps | Very low | Low | Operator network | Stationary, deep-indoor meters and sensors |
| LTE-M | Operator coverage | Up to about 1 Mbps | Low | Good | Operator network | Mobile trackers, moderate data |
| 5G RedCap | Operator coverage | Tens to over 100 Mbps | Moderate | Good | Operator or private 5G | Video, wearables, industrial sensors with higher rates |
| Satellite IoT | Global | Small messages | Low to moderate | Good | Satellite operator | Remote assets, sea and rural regions |
| RAIN RFID | A few meters | Tag ID and small data | None for the tag | N/A | Fixed or handheld readers | Item-level identification |
| Industrial Ethernet or fieldbus | Cable length | High | Mains | Fixed | Plant network | Deterministic machine control |

#### Selection Logic

```mermaid
flowchart TD
    A["Define asset, data, and lifetime needs"] --> B{"Asset moves across regions?"}
    B -->|"Yes"| C{"Reliable cellular coverage on routes?"}
    B -->|"No"| D{"Mains power and dense indoor site?"}
    C -->|"Yes"| E["LTE-M or NB-IoT; 5G RedCap if higher throughput needed"]
    C -->|"No"| F["Satellite IoT or hybrid cellular and satellite"]
    D -->|"Yes"| G["Wi-Fi, BLE, or wired industrial Ethernet"]
    D -->|"No"| H{"Can you deploy and maintain gateways?"}
    H -->|"Yes"| I["LoRaWAN or other unlicensed low-power wide-area network"]
    H -->|"No"| J["Operator-provided cellular low-power wide-area service"]
```

#### Cellular Low-Power Wide-Area and Satellite

- NB-IoT and LTE-M were both standardized in 3GPP Release 13 and have evolved through later releases. One review found NB-IoT best for large-scale stationary deployments and LTE-M better for higher-throughput mobile applications, with LTE-M offering lower latency but failing at weaker signal levels where NB-IoT keeps working.
- 3GPP completed an IoT non-terrestrial network standard in 2022, enabling LTE-M and NB-IoT to operate over satellite links, which suits mobile uses such as fleet management and maritime container tracking that need both terrestrial and satellite coverage.

#### LoRaWAN

- LoRaWAN is an open low-power wide-area protocol whose specification set from the LoRa Alliance comprises the core specification, regional parameters and a certification program.
- The LoRa Alliance reported 125 million LoRaWAN end devices deployed globally in early 2026.
- Satellite-capable LoRaWAN has progressed: European regulators approved satellite-to-low-power-device communications in 2025, and the 2026 roadmap includes satellite discovery enhancements for off-the-shelf end devices and features for migrating devices between networks. The alliance roadmap has also targeted carrying barcodes and electronic product codes over LoRaWAN for identification.
- [Inference] LoRaWAN suits static or slowly moving sensors on fixed, remote assets better than mobile assets needing terrestrial fallback.

#### Ambient IoT and Battery-Free Sensing

Ambient IoT is an emerging class of ultra-low-power devices that harvest energy or backscatter signals.

- 3GPP studied ambient IoT in Release 18 (use cases and deployment scenarios) and Release 19 (radio solutions), then began a work item that focuses on indoor inventory and command use cases. Release 20 extends this to device types with higher peak powers.
- These devices target data rates of a few hundred bits and power in the microwatt range, below the segment served by NB-IoT and RedCap.
- A Release 19 specification for ambient IoT device radio transmission and reception (TS 38.191) was listed at version 19.3.0 in June 2026, and an architecture specification (TS 23.369) was listed at its first Release 20 version in the same month. [Unverified] Third-party listings summarize the 3GPP record, so confirm stage and content on the official 3GPP site.
- In some designs, base stations transmit an energizing signal and devices reply with frequency-shifted backscatter, while an IEEE 802.11 task group is working on a more local ambient protocol. The standards are still early, so mainstream use beyond passive RFID may take time.
- [Inference] For planning, treat ambient IoT as complementary to RAIN RFID for item-level visibility, with timing dependent on chipsets, network support and operator roadmaps.

#### Link Budget Basics

Received power and free-space path loss (FSPL) for distance $d$ in km and frequency $f$ in MHz:

$$P_{rx} = P_{tx} + G_{tx} + G_{rx} - L_{path}, \qquad \text{FSPL(dB)} = 20\log_{10}(d) + 20\log_{10}(f) + 32.44$$

**Example.** A LoRa uplink at 868 MHz over 5 km with 14 dBm transmit power (ignoring antenna gains):

$$\text{FSPL} = 13.98 + 58.77 + 32.44 \approx 105.2 \text{ dB}$$



$$P_{rx} \approx 14 - 105.2 = -91.2 \text{ dBm}$$

Against a gateway sensitivity of about $-137$ dBm at the slowest data rate, the idealized margin is roughly $45.8$ dB. **Output:** large margin in free space, but real urban and indoor paths add tens of dB of obstruction, fading and building-penetration loss, so always validate with a site survey.

#### Wireless Sensor Network Mechanisms

For multi-hop sensor networks, typical techniques include:

- **Topologies:** star (one hop to a gateway), star-of-stars (LoRaWAN), tree and mesh (multi-hop, self-healing).
- **Low-power IP stack:** 6LoWPAN header compression, RPL routing for low-power and lossy networks, and CoAP for constrained request-response.
- **Medium access:** duty-cycled MAC with scheduled slots (for example TSCH) to balance latency, reliability and energy.
- **Time synchronization** to support slot scheduling and meaningful timestamps.
- **In-network aggregation:** combine or filter readings before forwarding to cut traffic.
- **Energy balancing:** nodes near the sink forward more traffic and die first (the energy hole problem), so rotate roles or add relays. The first-node-death lifetime is $T_{net} = \min_i (E_i / P_i)$, where $E_i$ is remaining energy and $P_i$ is average power of node $i$.

### Protocols and Data Architecture

#### Messaging and Interface Protocols

| Protocol | Pattern | Strength | Typical use |
| --- | --- | --- | --- |
| MQTT (OASIS, ISO/IEC 20922) | Publish-subscribe | Light, supports unreliable links, retained and last-will messages | Telemetry from gateways and devices |
| Sparkplug (ISO/IEC 20237) | MQTT profile for industrial data | Standard topics, payloads and state | Plant-floor to platform integration |
| CoAP | Request-response (UDP) | Constrained devices | Low-power IP sensors |
| LwM2M | Device management | Remote configuration, firmware, monitoring | Fleet management |
| OPC UA (IEC 62541) | Client-server and pub-sub | Rich information models, security | Machine and automation data |
| AMQP, HTTP and REST | Queues, request-response | Enterprise integration | Platform and business system interfaces |

- MQTT by itself does not define a topic namespace or payload encoding, which can hurt interoperability. Sparkplug adds an operational-technology-oriented topic namespace, a payload definition for industrial process variables, and session state management for supervisory systems. Its 3.0 specification was published as an international standard known as ISO/IEC 20237, with the Eclipse Foundation retaining stewardship.
- Payload formats: compact binary (for low-bandwidth links), CBOR, Protocol Buffers, JSON, and SenML for sensor measurement lists.
- Semantics: model devices and observations with shared vocabularies (for example, W3C Web of Things thing descriptions, the SOSA/SSN observation ontology) or digital twin submodels, so data from different suppliers is comparable.

**Example** (MQTT topic hierarchy following a site, area, line and asset structure; names are illustrative):

```text
supplier-a/plant-07/line-3/oven-2/temperature
supplier-a/plant-07/line-3/oven-2/state
supplier-a/plant-07/warehouse/zone-b/humidity
```

**Example** (Python publisher using the paho-mqtt library; broker address and credentials are placeholders, and API details vary by library version):

```python
import json, time
import paho.mqtt.client as mqtt

client = mqtt.Client(client_id="oven-2-gw")
client.username_pw_set("device-oven-2", "REPLACE_WITH_SECRET")
client.tls_set()  # use TLS with the system trust store
client.will_set("supplier-a/plant-07/line-3/oven-2/state", "offline", qos=1, retain=True)
client.connect("broker.example.com", 8883, keepalive=60)
client.loop_start()

reading = {"ts": int(time.time()), "temperature_c": 182.4, "unit": "CEL"}
client.publish("supplier-a/plant-07/line-3/oven-2/temperature",
               json.dumps(reading), qos=1)
client.loop_stop()
client.disconnect()
```

#### Compact Binary Payloads

Low-power wide-area links limit message size, so payloads are packed in bytes and decoded in the platform.

**Example** (5-byte uplink: temperature in 0.01 °C as a signed 16-bit value, humidity in 0.5 percent steps, battery as an offset byte, and a flags byte; the layout is illustrative):

```python
import struct

def decode(hexstr: str) -> dict:
    raw = bytes.fromhex(hexstr)
    temp_raw, rh_raw, batt_raw, flags = struct.unpack(">hBBB", raw)
    return {
        "temperature_c": temp_raw / 100,
        "humidity_pct": rh_raw * 0.5,
        "battery_mv": 2000 + batt_raw * 10,
        "shock": bool(flags & 0x01),
        "door_open": bool(flags & 0x02),
    }

print(decode("08FC6E8201"))
```

**Output:**

```text
{'temperature_c': 23.0, 'humidity_pct': 55.0, 'battery_mv': 3300, 'shock': True, 'door_open': False}
```

#### Edge Processing

- **Validate and clean:** reject impossible values, debounce, apply calibration offsets.
- **Aggregate and compress:** send min, max, mean and standard deviation per interval, plus raw data only on events.
- **Detect events locally:** threshold or model-based triggers that wake the radio.
- **Store and forward:** buffer during outages and replay in order with original timestamps.
- **Local control:** keep safety-critical or latency-critical actions on site rather than in the cloud.
- **Time:** timestamp at the source when possible, distinguish device time from receipt time, and track clock drift.

#### Platform Concerns

- **Ingestion:** broker or stream platform with authentication, back-pressure and deduplication.
- **Storage:** time-series store with retention tiers (raw, downsampled, archived).
- **Device registry and twin:** identity, metadata, last known state, desired configuration.
- **Rules and stream processing:** windowed aggregation, event detection, enrichment with shipment or batch context.
- **Idempotency and late data:** handle duplicates and out-of-order arrivals with event time and watermarks.

**Example** (SQL to find shipments with at least three out-of-range readings for a 2 to 8 °C product; table and column names are illustrative):

```sql
SELECT shipment_id,
       MIN(ts) AS first_excursion,
       MAX(ts) AS last_excursion,
       COUNT(*) AS readings_out_of_range
FROM sensor_readings
WHERE temperature_c > 8.0 OR temperature_c < 2.0
GROUP BY shipment_id
HAVING COUNT(*) >= 3;
```

#### Beyond Simple Thresholds: Mean Kinetic Temperature

A time-in-range count ignores how severe an excursion is. Mean kinetic temperature (MKT) weights warm periods more heavily because degradation rates grow exponentially with temperature:

$$T_{MKT} = \frac{\Delta H / R}{-\ln\left(\dfrac{1}{n}\sum_{i=1}^{n} e^{-\Delta H/(R\,T_i)}\right)}$$

with temperatures $T_i$ in kelvin and $\Delta H/R \approx 10{,}000$ K as a commonly used default for pharmaceutical storage assessment.

**Example.** Four equally spaced readings: 5, 5, 5 and 25 °C.

```python
import math

def mkt_c(temps_c, dh_over_r=10000.0):
    ks = [t + 273.15 for t in temps_c]
    mean_exp = sum(math.exp(-dh_over_r / k) for k in ks) / len(ks)
    return dh_over_r / (-math.log(mean_exp)) - 273.15

print(round(mkt_c([5, 5, 5, 25]), 1))
```

**Output:**

```text
15.1
```

The arithmetic mean is 10.0 °C, but MKT is about 15.1 °C, reflecting the disproportionate impact of the warm reading. Acceptance criteria and assumptions must follow the product's regulatory and quality requirements.

### Linking Sensor Data to Supply Chain Events

Raw telemetry becomes useful when tied to identity (what item or shipment), place and business context.

- EPCIS 2.0, a GS1 standard adopted as ISO/IEC 19987:2024, lets disparate applications create and share visibility event data within and across enterprises, so partners gain a shared view of physical or digital objects in business context.
- EPCIS 2.0 events can carry sensor information alongside the what, when, where and why dimensions, so a condition summary travels with the custody or location event.
- Practitioner material on passports describes this pattern directly: tag-based identity feeds an EPCIS event log, and sensor-enabled capture of conditions such as temperature adds to what a passport reflects, which makes the carrier and identifier consistency across tags and 2D codes a deployment risk.

**Example** (EPCIS 2.0 style event with a sensor summary; structure and vocabulary are illustrative, so verify against the specification and its JSON-LD context):

```json
{
  "@context": ["https://ref.gs1.org/standards/epcis/2.0.0/epcis-context.jsonld"],
  "type": "EPCISDocument",
  "schemaVersion": "2.0",
  "creationDate": "2026-11-08T10:00:00Z",
  "epcisBody": {
    "eventList": [
      {
        "type": "ObjectEvent",
        "eventTime": "2026-11-08T09:30:00Z",
        "eventTimeZoneOffset": "+00:00",
        "epcList": ["urn:epc:id:sscc:0614141.1234567890"],
        "action": "OBSERVE",
        "bizStep": "transporting",
        "sensorElementList": [
          {
            "sensorMetadata": {
              "startTime": "2026-11-08T09:00:00Z",
              "endTime": "2026-11-08T09:30:00Z",
              "deviceID": "urn:epc:id:giai:4012345.LOGGER-0042"
            },
            "sensorReport": [
              {
                "type": "gs1:Temperature",
                "uom": "CEL",
                "minValue": 4.8,
                "maxValue": 7.9,
                "meanValue": 6.4
              }
            ]
          }
        ]
      }
    ]
  }
}
```

### Security, Safety and Regulation

#### Threats

| Threat | Example | Controls |
| --- | --- | --- |
| Device impersonation | Cloned tracker reports false position | Unique device identity, secure element, mutual authentication |
| Tampering of readings | Logger data altered after the fact | Signed readings or batches, tamper-evident hardware |
| Firmware compromise | Malicious update on gateways | Secure boot, signed over-the-air updates, rollback protection |
| Eavesdropping | Interception of location or process data | Encryption in transit (TLS, DTLS, link-layer keys) |
| Credential exposure | Default or shared passwords | Per-device credentials, rotation, no hard-coded secrets |
| Denial of service | Jamming, flooding the broker | Rate limiting, redundancy, anomaly detection |
| Physical access | Theft of a gateway to extract keys | Hardened hardware, key isolation, remote revocation |
| Privacy | Tracking of drivers or workers via location data | Data minimization, purpose limits, access control |

#### Design Practices

- Give every device a unique, hardware-protected identity and provision keys at manufacture or onboarding rather than relying on shared secrets.
- Use secure boot and signed firmware updates, and plan the full lifecycle (onboarding, update, revocation, decommissioning).
- Segment sensor and gateway networks from business systems, and in plants apply zone and conduit thinking, where zones group assets with similar security needs and conduits are the controlled paths between them.
- Authenticate and encrypt at the application layer (for example MQTT over TLS) and at the link layer where the radio protocol provides keys.
- Sign sensor readings or batches at the edge when the data will support compliance claims or disputes.
- Monitor device behavior (heartbeat, firmware version, traffic patterns) and be able to quarantine devices remotely.

#### Regulatory Context (as of 8 November 2026)

Dates and scope can change and vary by product; verify with official sources.

- **EU Radio Equipment Directive cybersecurity delegated act.** Delegated Regulation (EU) 2022/30 makes cybersecurity, personal data protection and fraud-prevention requirements mandatory for internet-connectable radio equipment placed on the EU market from 1 August 2025. These requirements correspond to essential requirements 3.3(d), (e) and (f), and the harmonized EN 18031 series (parts 1 to 3) supports them. They cover mechanisms such as access control, authentication, secure update, secure storage and secure communication.
- **EU Cyber Resilience Act.** It covers a broader set of products with digital elements, with reporting duties for actively exploited vulnerabilities from 11 September 2026 and most other obligations from 11 December 2027, so sensor and gateway makers should plan vulnerability handling and software transparency beyond the radio-focused rules.
- **Sector rules.** Food, pharmaceutical and transport regulations may impose monitoring and record-keeping requirements that determine accuracy, calibration and retention.

### Data Quality and Trust

| Issue | Cause | Mitigation |
| --- | --- | --- |
| Drift | Sensor aging, contamination | Scheduled calibration, redundant sensors, drift detection |
| Outliers and spikes | Electrical noise, radio glitches | Range checks, median filters, plausibility rules |
| Gaps | Coverage loss, battery depletion | Store-and-forward, gap flags, expected-interval monitoring |
| Wrong context | Tag attached to wrong item or lane | Scan-based association events, geofence and time consistency checks |
| Time errors | Unsynchronized clocks | GNSS or network time, source and receipt timestamps |
| Unit mix-ups | Inconsistent conventions | Mandatory units in schema, controlled code lists |
| Spoofing | Fabricated reports | Device authentication, signed data, cross-source checks |

Record the *uncertainty* and *quality flags* with every measurement, not only the value, so downstream users can judge fitness for purpose.

### IoT Across Tiers

#### Challenges Specific to Tiered Structures

- **Ownership:** who owns the sensors, the data and the right to share it, especially on shared or returnable assets?
- **Heterogeneity:** Tier-N sites may have no network, while Tier-1 plants have mature automation.
- **Cost and capability:** smaller suppliers cannot afford bespoke platforms.
- **Confidentiality:** raw machine data may reveal process know-how, so share conditions and events, not recipes.
- **Interoperability:** each tier's devices and platforms use different formats and identifiers.

#### Patterns That Work

| Tier | Typical conditions | Suitable approach |
| --- | --- | --- |
| Tier-N (farm, mine, small workshop) | Remote, limited power, little IT | Low-power sensors with LPWAN or satellite links, hosted dashboards, simple event reporting |
| Tier-2 | Basic plant systems, some automation | Gateway at the site, standard event formats, managed integration service |
| Tier-1 | Mature OT and IT | Direct MQTT or OPC UA integration, standard event APIs to the OEM, local analytics |
| OEM and shared platform | Enterprise systems | Multi-tenant ingestion, twin and analytics, partner-specific views and data-sharing agreements |

- Share *events and aggregates* upward (shipment conditions, batch conformity, machine availability) rather than raw streams.
- Standardize the identification (consistent identifiers on tags and carriers), the event schema and the units, and let each tier choose its own connectivity.
- Use a shared platform or service provider so smaller suppliers can participate without running infrastructure, with contracts that cover data use, retention and portability.

### Deployment and Operations

- **Survey and plan:** RF site survey, gateway placement, power and mounting, coverage verification under real conditions (metal, liquids, stacked pallets).
- **Provision at scale:** zero-touch onboarding with pre-provisioned identities, automatic registration and configuration templates.
- **Manage the fleet:** heartbeat monitoring, battery and signal dashboards, remote configuration and over-the-air updates with staged rollout.
- **Plan the lifecycle:** battery replacement logistics, device recovery for reusable trackers, end-of-life handling and recycling.
- **Account for technology sunsets:** operator network retirements, vendor discontinuation and certification changes can strand devices, so prefer standards-based, multi-source components.
- **Define service levels:** data completeness, latency and alert response times per use case.

**Total cost of ownership** per tracked asset per year:

$$C_{yr} = \frac{C_{hw}}{L} + C_{conn} + C_{platform} + C_{ops}$$

**Example.** A tracker costing 30 € over a 5-year life, with 3 € per year connectivity, 1.5 € per year platform share and 2 € per year operations:

$$C_{yr} = \frac{30}{5} + 3 + 1.5 + 2 = 12.5 \text{ €}$$

**Output:** about 12.5 € per asset per year. Compare against avoided loss, dwell time and claims to judge return.

### Implementation Walkthrough: Cold Chain Across Three Tiers

Scenario: a temperature-sensitive product moves from a Tier-2 ingredient producer through a Tier-1 manufacturer to an OEM distribution center.

1. **Define requirements.** Required range, tolerated excursion rules, record retention, who needs alerts, and which regulations apply.
2. **Identify.** Assign serialized identifiers to shipments, pallets or cases, and encode them consistently in 2D codes and, where justified, RFID tags.
3. **Choose sensors.** Calibrated loggers or sensor-enabled tags with documented accuracy, placed at representative points (core and ambient), and with calibration records.
4. **Select connectivity per leg.** Cellular or satellite trackers for transport, gateways in warehouses (BLE, Wi-Fi or LPWAN), RFID readers at dock doors.
5. **Edge logic.** Validate readings, compute interval summaries, trigger alerts on threshold breach, buffer during dead zones.
6. **Transport data.** Publish telemetry over MQTT with TLS, with last-will and retained status, and assign per-device credentials.
7. **Ingest and enrich.** Link telemetry to shipment and batch through association events, store raw and downsampled data.
8. **Evaluate conditions.** Compute time-out-of-range and MKT, flag excursions, and attach evidence (readings, sensor identity, calibration reference).
9. **Publish events.** Emit custody and condition events in a standard event format, with access controls per partner.
10. **Act.** Quarantine suspect batches, notify carriers, update the passport or batch record, and trigger corrective action.
11. **Review.** Analyze excursions by lane and handler, adjust packaging, routes and sensor placement, and re-validate periodically.

### Common Pitfalls

- Deploying sensors without a clear decision or action that will use the data.
- Ignoring calibration and placement, then treating readings as authoritative.
- Choosing a radio technology from a datasheet range figure without a field survey.
- Underestimating battery drain from retries, cold temperatures and positioning fixes.
- Using proprietary payloads and identifiers that lock data to one vendor.
- Inconsistent identifiers across RFID, 2D codes and databases, breaking the link between item and record.
- Treating devices as set-and-forget: no firmware updates, no credential rotation, no decommissioning.
- Moving all raw data to the cloud when edge filtering would cut cost and latency.
- Sharing raw telemetry across tiers without confidentiality controls.
- Neglecting regulatory obligations for radio equipment and connected products.

### Maturity Roadmap

1. **Visibility pilot:** identify high-value assets or lanes, deploy a small sensor set, and measure data quality and benefit.
2. **Standardize:** agree on identifiers, event formats, units and security baselines across partners.
3. **Scale connectivity:** add gateways and services for each tier, automate provisioning and fleet management.
4. **Integrate decisions:** connect events to ERP, warehouse and transport systems and automate responses.
5. **Optimize:** apply analytics (predictive maintenance, dwell-time optimization, quality prediction) and feed results back into design.
6. **Ecosystem:** share trusted, standards-based events across tiers, integrate with product passports and explore emerging options such as satellite-connected and ambient IoT devices.

Specifications, release dates, regulatory deadlines and performance values change over time and vary by product and region; verify against current primary sources and field test before committing to a design.

**Conclusion**

IoT and sensor networks give supply networks a continuous, objective view of goods, equipment and environments. The architecture that works is layered: reliable sensing and identification, connectivity matched to each site and asset, edge processing for robustness, a platform that ties readings to identity and context, and standards-based events that other tiers can use. Success depends as much on calibration, data quality, security and lifecycle management as on the radios and sensors themselves, and emerging technologies such as satellite-capable LPWAN, streaming-sensor RFID and ambient IoT widen the options for reaching the least-connected tiers.

**Related Topics**

- RAIN RFID, NFC and Bluetooth LE tag deployment and read-rate engineering
- LoRaWAN network design, regional parameters and satellite extensions
- NB-IoT, LTE-M, 5G RedCap and satellite IoT connectivity selection
- Ambient IoT and energy-harvesting sensor design
- MQTT, Sparkplug and OPC UA integration patterns
- EPCIS 2.0 event modeling with sensor data
- Edge computing and TinyML for sensor analytics
- Digital twins and device registries for supply networks
- IoT device security: secure boot, over-the-air updates and RED and CRA compliance
- Cold chain validation, calibration and mean kinetic temperature assessment