## Agriculture and Off-Highway Vehicles


### Overview and Scope

Agricultural machinery (tractors, combines, sprayers, planters, balers) and other off-highway vehicles (construction, mining, forestry, materials handling) are mobile industrial systems built around embedded networks. Dozens of electronic control units (ECUs) from different manufacturers must cooperate on a machine that changes configuration, because an implement is attached to a tractor for a season or a day. Communication must survive vibration, mud, water jets, wide temperature ranges, and supply-voltage transients. The same networks also move agronomic data, positioning corrections, and diagnostics between the machine and the cloud.

This reference covers:

- The CAN-based foundation (ISO 11898, SAE J1939, ISO 11783 / ISOBUS).
- ISOBUS functional building blocks: Virtual Terminal, Task Controller, Tractor Implement Management, and Sequence Control.
- GNSS positioning and RTK correction transport.
- Task and field data exchange (ISOXML).
- Wireless telematics and fleet data.
- High Speed ISOBUS over Ethernet.
- Functional safety, cybersecurity, and off-highway variants (construction, mining, forestry).
- Design calculations and commissioning practice.

**Key terms used throughout (each defined at first use):**

| Term | Meaning |
| --- | --- |
| CAN | Controller Area Network: a multi-master, message-oriented serial bus with priority-based arbitration (ISO 11898) |
| SAE J1939 | A CAN-based higher-layer protocol family for heavy-duty vehicles, using 29-bit identifiers |
| ISOBUS | The agricultural profile of J1939, standardised as ISO 11783, that connects tractors, implements, and terminals from different vendors |
| PGN | Parameter Group Number: the identifier of a J1939 message type (a defined set of signals) |
| SPN | Suspect Parameter Number: the identifier of a single signal inside a parameter group |
| ECU | Electronic Control Unit: an embedded controller on the network |
| TC | Task Controller: the ISOBUS server that logs data and sends prescriptions to implements |
| VT / UT | Virtual Terminal / Universal Terminal: a shared in-cab display that renders user interfaces uploaded by implements |
| FMIS | Farm Management Information System: office software that plans tasks and receives results |
| RTK | Real-Time Kinematic: carrier-phase GNSS positioning with centimetre-level accuracy using correction data |

### Operating Environment and Requirements

| Concern | Typical requirement | Consequence for the network design |
| --- | --- | --- |
| Plug-and-play across vendors | Any compliant implement works with any compliant tractor and terminal | Open standards (ISO 11783), conformance testing |
| Dynamic topology | Implements are attached and detached frequently | Dynamic address claiming, device discovery |
| Real-time control | 10–100 ms cycles for hydraulics, steering, speed | Priority-based CAN arbitration, bounded bus load |
| Positioning | 2–3 cm RTK pass-to-pass accuracy at 8–20 km/h | Low-latency GNSS and corrected-position messages |
| Environment | Vibration, dust, IP67/IP69K washdown, −40 to +85 °C (varies by equipment class) | Sealed automotive-grade connectors, shielded or twisted cabling |
| Electrical | 12 V or 24 V systems with load dump, cranking dips, and inductive spikes | Transient-tolerant transceivers (ISO 7637-2, ISO 16750-2) |
| EMC | High-current hydraulics, alternators, radios | ISO 14982 (agricultural EMC), CISPR 12 |
| Lifetime | 15–30 years of service, often with mixed-age fleets | Backward compatibility across protocol versions |
| Safety | Operator and bystander protection, autonomous operation | ISO 13849, ISO 25119, ISO 18497 |

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="900" height="450" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="900" height="450" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">Tractor and Implement Network Architecture (svg_diagram)</text>
<rect x="60" y="45" width="250" height="55" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="185" y="68" text-anchor="middle" font-weight="bold" fill="#111111">Farm management / cloud</text>
<text x="185" y="87" text-anchor="middle" fill="#111111">FMIS · ISOXML · APIs</text>
<rect x="340" y="45" width="250" height="55" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="465" y="68" text-anchor="middle" font-weight="bold" fill="#111111">GNSS reference network</text>
<text x="465" y="87" text-anchor="middle" fill="#111111">NTRIP caster · RTCM corrections</text>
<rect x="620" y="45" width="220" height="55" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="730" y="68" text-anchor="middle" font-weight="bold" fill="#111111">OEM telematics portal</text>
<text x="730" y="87" text-anchor="middle" fill="#111111">Fleet · diagnostics · updates</text>
<line x1="185" y1="100" x2="185" y2="130" stroke="#555555" stroke-width="2" />
<line x1="465" y1="100" x2="465" y2="130" stroke="#555555" stroke-width="2" />
<line x1="730" y1="100" x2="730" y2="130" stroke="#555555" stroke-width="2" />
<rect x="60" y="130" width="780" height="40" rx="8" fill="#fff4e5" stroke="#e8590c" />
<text x="450" y="155" text-anchor="middle" font-weight="bold" fill="#111111">Wide-area wireless: LTE / 5G · Wi-Fi · LoRa · satellite</text>
<line x1="245" y1="170" x2="245" y2="210" stroke="#c92a2a" stroke-width="2" stroke-dasharray="6,4" />
<rect x="60" y="210" width="370" height="170" rx="12" fill="#e6fcf5" stroke="#2b8a3e" />
<text x="245" y="230" text-anchor="middle" font-weight="bold" fill="#111111">Tractor</text>
<rect x="75" y="245" width="165" height="55" rx="8" fill="#ffffff" stroke="#2b8a3e" />
<text x="157" y="268" text-anchor="middle" font-weight="bold" fill="#111111">Telematics gateway</text>
<text x="157" y="286" text-anchor="middle" fill="#111111">LTE modem · NTRIP client</text>
<rect x="250" y="245" width="165" height="55" rx="8" fill="#ffffff" stroke="#2b8a3e" />
<text x="332" y="268" text-anchor="middle" font-weight="bold" fill="#111111">GNSS + steering</text>
<text x="332" y="286" text-anchor="middle" fill="#111111">RTK · auto-guidance</text>
<rect x="75" y="312" width="165" height="55" rx="8" fill="#ffffff" stroke="#2b8a3e" />
<text x="157" y="335" text-anchor="middle" font-weight="bold" fill="#111111">Tractor ECU</text>
<text x="157" y="353" text-anchor="middle" fill="#111111">Speed · PTO · hitch · J1939</text>
<rect x="250" y="312" width="165" height="55" rx="8" fill="#ffffff" stroke="#2b8a3e" />
<text x="332" y="335" text-anchor="middle" font-weight="bold" fill="#111111">Virtual Terminal</text>
<text x="332" y="353" text-anchor="middle" fill="#111111">Display · joystick (AUX)</text>
<rect x="470" y="210" width="370" height="170" rx="12" fill="#f3f0ff" stroke="#6741d9" />
<text x="655" y="230" text-anchor="middle" font-weight="bold" fill="#111111">Implement (e.g. sprayer, planter)</text>
<rect x="485" y="245" width="165" height="55" rx="8" fill="#ffffff" stroke="#6741d9" />
<text x="567" y="268" text-anchor="middle" font-weight="bold" fill="#111111">Working set master</text>
<text x="567" y="286" text-anchor="middle" fill="#111111">Object pool · address claim</text>
<rect x="660" y="245" width="165" height="55" rx="8" fill="#ffffff" stroke="#6741d9" />
<text x="742" y="268" text-anchor="middle" font-weight="bold" fill="#111111">Task controller client</text>
<text x="742" y="286" text-anchor="middle" fill="#111111">Device descriptor · rates</text>
<rect x="485" y="312" width="165" height="55" rx="8" fill="#ffffff" stroke="#6741d9" />
<text x="567" y="335" text-anchor="middle" font-weight="bold" fill="#111111">Section valves</text>
<text x="567" y="353" text-anchor="middle" fill="#111111">Boom sections · PWM nozzles</text>
<rect x="660" y="312" width="165" height="55" rx="8" fill="#ffffff" stroke="#6741d9" />
<text x="742" y="335" text-anchor="middle" font-weight="bold" fill="#111111">Sensors</text>
<text x="742" y="353" text-anchor="middle" fill="#111111">Flow · pressure · boom height</text>
<line x1="245" y1="380" x2="245" y2="395" stroke="#555555" stroke-width="2" />
<line x1="655" y1="380" x2="655" y2="395" stroke="#555555" stroke-width="2" />
<rect x="60" y="395" width="780" height="38" rx="8" fill="#f1f3f5" stroke="#495057" />
<text x="450" y="411" text-anchor="middle" font-weight="bold" fill="#111111">ISOBUS backbone: CAN 250 kbit/s, 29-bit identifiers (ISO 11783)</text>
<text x="450" y="426" text-anchor="middle" fill="#111111" font-size="12">Optional High Speed ISOBUS (single-pair Ethernet) for cameras and high-rate control</text>
</svg>

### CAN, SAE J1939, and ISO 11783 Foundations

#### Physical layer

ISO 11783-2 defines the ISOBUS physical layer: a twisted, unshielded four-wire cable (CAN_H, CAN_L, and a pair carrying power for the *terminating bias circuit*, TBC). The bus runs at 250 kbit/s and uses a linear backbone with short stubs. Termination and bias are provided by the TBC located at the tractor end and the implement end. Typical constraints (maximum bus length around 40 m, stubs around 1 m, and around 30 ECUs) are commonly quoted for 250 kbit/s J1939-class networks. [Unverified: exact limits depend on the standard edition and cable class.]

Heavy-duty J1939 networks commonly use 250 kbit/s on the physical layers defined in J1939-11 and J1939-15, while 500 kbit/s is defined for newer applications (J1939-14), and CAN FD in J1939-22. [Unverified: adoption varies by manufacturer.]

#### Data link layer: the 29-bit identifier

Both J1939 and ISOBUS use CAN extended frames. The 29-bit identifier is structured as follows:

| Field | Width | Meaning |
| --- | --- | --- |
| Priority | 3 bits | 0 is highest priority; control messages commonly 3, diagnostics 6 |
| Reserved / Extended Data Page (EDP) | 1 bit | Reserved (0) |
| Data Page (DP) | 1 bit | Selects page 0 or 1 of PGNs |
| PDU Format (PF) | 8 bits | Decides the addressing mode |
| PDU Specific (PS) | 8 bits | Destination address if PF < 240 (PDU1), otherwise group extension (PDU2, broadcast) |
| Source Address (SA) | 8 bits | Address of the sender (0–253 usable, 254 null, 255 global) |

The PGN combines reserved, DP, PF, and (for PDU2 only) PS:

$$\text{PGN} = (\text{EDP} \ll 17) \,|\, (\text{DP} \ll 16) \,|\, (\text{PF} \ll 8) \,|\, \text{PS}_{\text{if PF} \ge 240}$$

Arbitration is bitwise and non-destructive, so the lowest identifier wins. Priority bits sit in the most significant positions, which means a high-priority message always preempts a low-priority one.

#### Example: decoding a J1939 message in Python

```python
def decode_j1939_id(can_id: int) -> dict:
    priority = (can_id >> 26) & 0x7
    edp = (can_id >> 25) & 0x1
    dp = (can_id >> 24) & 0x1
    pf = (can_id >> 16) & 0xFF
    ps = (can_id >> 8) & 0xFF
    sa = can_id & 0xFF
    if pf < 240:                       # PDU1: PS is the destination address
        pgn = (edp \<\< 17) | (dp << 16) | (pf << 8)
        da = ps
    else:                              # PDU2: PS is the group extension (broadcast)
        pgn = (edp << 17) | (dp << 16) | (pf << 8) | ps
        da = None
    return {"priority": priority, "pgn": pgn, "sa": sa, "da": da}

# Electronic Engine Controller 1 (EEC1), PGN 61444 (0xF004)
can_id = 0x0CF00400
data = bytes.fromhex("F0 7D 8C 40 38 00 F0 7D")

info = decode_j1939_id(can_id)
engine_speed = int.from_bytes(data[3:5], "little") * 0.125   # SPN 190, 0.125 rpm/bit
actual_torque = data[2] - 125                                # SPN 513, offset -125 %

print(f"priority={info['priority']} pgn={info['pgn']} (0x{info['pgn']:04X}) sa={info['sa']}")
print(f"engine_speed={engine_speed} rpm, actual_torque={actual_torque} %")
```

**Output**

```plaintext
priority=3 pgn=61444 (0xF004) sa=0
engine_speed=1800.0 rpm, actual_torque=15 %
```

#### Example: bus load at 250 kbit/s

A CAN extended frame with 8 data bytes has 131 bits including the interframe space. The stuffed region (start of frame through CRC) is 118 bits, and the worst-case bit stuffing adds $\lfloor (118 - 1)/4 \rfloor = 29$ bits, giving 160 bits.

At 250 kbit/s the bit time is $t_{bit} = 4\ \mu s$. The frame durations are:

$$t_{nominal} = 131 \times 4\ \mu s = 524\ \mu s \qquad t_{worst} = 160 \times 4\ \mu s = 640\ \mu s$$

If the network carries $f = 500$ frames per second:

$$U_{nominal} = 500 \times 524\ \mu s = 26.2\% \qquad U_{worst} = 500 \times 640\ \mu s = 32\%$$

A common design guideline is to keep sustained bus load below roughly 40–50% so that burst traffic, retransmissions, and diagnostic sessions still meet their deadlines. [Inference: this is an engineering rule of thumb, not a requirement of the standard.]

#### Dynamic address claiming and the NAME

Every ECU has a 64-bit *NAME* that identifies its function and manufacturer, and it claims an 8-bit source address at startup using the address claim message (PGN 60928, 0xEE00). If two ECUs claim the same address, the one with the numerically lower NAME keeps it and the other must claim another address or go silent.

| NAME field | Bits | Notes |
| --- | --- | --- |
| Arbitrary address capable | 1 | Whether the ECU may choose another address after losing |
| Industry group | 3 | 2 = agricultural and forestry equipment |
| Vehicle system instance | 4 |  |
| Vehicle system | 7 |  |
| Reserved | 1 |  |
| Function | 8 | Defines the ECU's role |
| Function instance | 5 |  |
| ECU instance | 3 |  |
| Manufacturer code | 11 | Assigned by SAE |
| Identity number | 21 | Unique serial within the manufacturer |

```python
def make_name(arb, industry, veh_sys_inst, veh_sys, function,
              func_inst, ecu_inst, mfr_code, identity):
    return ((arb << 63) | (industry << 60) | (veh_sys_inst << 56) |
            (veh_sys << 49) | (function << 40) | (func_inst << 35) |
            (ecu_inst << 32) | (mfr_code << 21) | identity)
```

```mermaid
sequenceDiagram
    participant A as ECU A (NAME lower)
    participant B as ECU B (NAME higher)
    participant N as CAN bus
    A-\>\>N: Address Claim for address 0x80
    B->>N: Address Claim for address 0x80
    Note over A,B: Both detect the conflict
    Note over A,B: Lower NAME value wins the address
    B->>N: Address Claim for a new address 0x81 (if arbitrary address capable)
    A->>N: Continues using 0x80
    Note over B: If not capable, B sends Cannot Claim and stays silent
```

#### Transport protocols for messages longer than 8 bytes

| Protocol | PGNs | Max payload | Use |
| --- | --- | --- | --- |
| Transport Protocol (TP), connection mode (RTS/CTS) | TP.CM 60416 (0xEC00), TP.DT 60160 (0xEB00) | 1785 bytes (255 packets × 7 bytes) | Destination-specific transfers |
| TP broadcast announce message (BAM) | Same PGNs | 1785 bytes | Broadcast to all nodes |
| Extended Transport Protocol (ETP) | ETP.CM 51200 (0xC800), ETP.DT 50944 (0xC700) | About 117 MB | Object pool uploads, large files |
| ISO-TP (ISO 15765-2) | Diagnostics addressing | 4095 bytes (classic) | UDS diagnostics and reflashing |

BAM transfers send data packets 50–200 ms apart, so a full 1785-byte BAM transfer takes between $255 \times 50\ \text{ms} = 12.75$ s and $255 \times 200\ \text{ms} = 51$ s. This is one reason large uploads (such as a Virtual Terminal object pool) use connection-mode or extended transport and not broadcast.

#### Diagnostics

The J1939 diagnostic messages (J1939-73) report faults per ECU:

- **DM1** (PGN 65226, 0xFECA) broadcasts active diagnostic trouble codes (DTCs) at 1 Hz while any fault is active. A DTC is encoded as SPN (19 bits), failure mode identifier FMI (5 bits), and occurrence count (7 bits), plus a conversion method bit.
- **DM2** reports previously active DTCs, and DM3/DM11 clear them.
- **DM1 with several DTCs** exceeds 8 bytes and is sent over the transport protocol.

ISO 11783-12 defines ISOBUS diagnostic services, and ISO 14229 (UDS) over ISO 15765 is used for deeper service and reprogramming access in many machines.

### ISOBUS Functional Model

ISOBUS functionality is defined as optional building blocks, so a machine can claim exactly the features it supports. The Agricultural Industry Electronics Foundation (AEF) publishes the functionality definitions and operates the conformance test and certification database.

| Functionality | Role |
| --- | --- |
| Universal Terminal (UT) / Virtual Terminal | The tractor or aftermarket display renders the user interface that each implement describes in an *object pool* (data masks, soft keys, graphics) uploaded over the bus |
| AUX-O / AUX-N | Auxiliary inputs (joystick buttons and axes) mapped to implement functions. AUX-N (new) lets the terminal manage mappings and preferred assignments across devices |
| Tractor ECU (TECU) | Publishes ground speed, wheel speed, PTO, hitch, and lighting information; higher classes accept commands |
| Task Controller Basic (TC-BAS) | Logs totals and values (e.g. total area, total volume) |
| Task Controller Geo-based (TC-GEO) | Applies prescription maps and records position-stamped values |
| Task Controller Section Control (TC-SC) | Switches boom or row sections automatically based on position and coverage |
| Tractor Implement Management (TIM) | Allows the implement to command tractor functions (speed, PTO, hydraulic valves, steering) within safety limits |
| Sequence Control (ISO 11783-14) | Records and replays headland routines (lift, turn off, change gear) |
| File Server (ISO 11783-13) | Shares files such as configuration or logs over the bus |

Two terms matter for any implementation:

- **Working set:** a group of ECUs on one implement that appear to the terminal as a single device, led by a *working set master*.
- **Device Descriptor Object Pool (DDOP):** the structured description of an implement's elements (booms, sections, sensors) and process data, uploaded to the Task Controller. Process data variables are identified by a *Data Dictionary Identifier* (DDI) from the ISO 11783-11 data dictionary.

```mermaid
flowchart TD
    A[Implement powers on] --> B[Address claim on ISOBUS]
    B --> C[Working set master announces itself]
    C --> D[Virtual Terminal assigns working set and requests version]
    D --> E[Implement uploads VT object pool via transport protocol]
    E --> F[Operator interface appears on terminal]
    B --> G[Task Controller detected]
    G --> H[Implement uploads device descriptor object pool]
    H --> I[Task Controller maps process data variables by DDI]
    I --> J{Task started in FMIS or terminal?}
    J -- Yes --> K[Controller sends setpoints and prescription values]
    K --> L[Implement reports actual values and logs data]
    J -- No --> M[Idle, standby messages only]
```

### Task and Field Data

#### ISOXML (ISO 11783-10)

ISO 11783-10 defines an XML-based data interchange format between the FMIS and the Task Controller. A transfer folder contains `TASKDATA.XML` and referenced binary files (time logs, grids with prescription values). Content includes customers, farms, fields, products, devices, tasks, and recorded values.

The example below is illustrative. The attribute letters are defined by ISO 11783-10 and vary by version, so verify against the standard edition in use.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<ISO11783_TaskData VersionMajor="4" VersionMinor="2"
                   ManagementSoftwareManufacturer="ExampleFMIS"
                   ManagementSoftwareVersion="1.0"
                   DataTransferOrigin="1">
  <CTR A="CTR1" B="Example Farm Co"/>
  <FRM A="FRM1" B="Home Farm"/>
  <PFD A="PFD1" C="North Field" D="125000"/>
  <TSK A="TSK1" B="Spray north field" E="CTR1" F="FRM1" G="1">
    <TZN A="0">
      <PDV A="0006" B="3000" C="DET1"/>   <!-- setpoint application rate -->
    </TZN>
    <TLG A="TLG00001" B="TLG00001"/>      <!-- time log file reference -->
  </TSK>
</ISO11783_TaskData>
```

#### Interoperability beyond ISOXML

- Vendor cloud APIs and farm data platforms exchange field boundaries, operations, and yields, usually as REST/JSON.
- The open-source ADAPT framework (from AgGateway) provides a common object model and plugins for converting between formats. [Unverified: plugin coverage varies by vendor and version.]
- Data ownership, portability, and consent are governed by contract and, in the EU, increasingly by data-access legislation. Check the regulations applicable in the target market.

### Positioning and Guidance

#### GNSS and RTK transport

Precision agriculture depends on GNSS receivers that output position at 10–20 Hz. RTK accuracy of about 2–3 cm needs real-time corrections from a base station or network:

- **RTCM 3.x** is the correction message format (multi-constellation MSM messages are common).
- **NTRIP** (Networked Transport of RTCM via Internet Protocol) carries RTCM over HTTP from a *caster* to the tractor's cellular gateway.
- **PPP** and satellite-delivered corrections avoid base stations, with a longer convergence time.
- **Local radio links** (UHF) serve farms without cellular coverage.

GNSS receivers speak NMEA 0183 (GGA, RMC, VTG sentences) over serial links. On a CAN network, NMEA 2000, which is itself derived from J1939 at 250 kbit/s, is the usual vehicle for position data. For example, GNSS Position Data is PGN 129029. NMEA 2000 sends messages larger than 8 bytes with its *fast packet* protocol: the first frame carries 6 data bytes and each following frame carries 7, for a maximum of 223 bytes.

#### Example: latency budget for section control

When a sprayer boom section switches on or off, the position error equals ground speed times the total latency.

$$\Delta x = v \cdot (t_{pos} + t_{proc} + t_{valve})$$

At $v = 18\ \text{km/h} = 5\ \text{m/s}$, with GNSS position age of up to 100 ms (10 Hz), processing of 50 ms, and valve and plumbing delay of 200 ms:

$$\Delta x = 5\ \text{m/s} \times (0.100 + 0.050 + 0.200)\ \text{s} = 1.75\ \text{m}$$

Real systems compensate by shifting the switching point forward by the known latency, so only the uncompensated variation (jitter) remains. This is why implement controllers expose configurable on and off delays per section, and why message timing jitter on the bus matters as much as average latency.

#### Guidance and steering

Auto-steer systems close a control loop of position error, heading error, and steering valve command at 10–50 Hz. Safety concerns include:

- Loss or degradation of RTK (the system must fall back or alert the operator).
- Steering interference detection (operator override).
- Message timeouts: a missed command message must lead to a defined safe state.

### Wireless Connectivity and Telematics

| Link | Typical use | Notes |
| --- | --- | --- |
| LTE / 5G | Telematics, NTRIP corrections, remote support, over-the-air updates | Coverage gaps in rural fields, so buffer data locally |
| Wi-Fi | Implement-to-tractor wireless, farmyard data offload | Short range, easily blocked by metal structures |
| LoRaWAN / NB-IoT / LTE-M | Field sensors, soil moisture, tank levels | Low data rate, long battery life |
| Satellite | Remote areas, corrections, backup telemetry | Higher latency and cost |
| UHF radio | Private RTK base-to-rover links | Licence and range depend on the region |
| Machine-to-machine in-field | Coordinated harvesting, unloading on the move | Standardisation efforts by AEF for wireless in-field communication are ongoing [Unverified] |

A telematics gateway typically reads J1939 and ISOBUS PGNs, filters and aggregates signals, and publishes them to the cloud with MQTT or HTTPS. A simplified payload:

```json
{
  "machine_id": "TRACTOR-0042",
  "timestamp": "2026-10-05T08:15:30Z",
  "position": {"lat": 51.1234, "lon": 10.4321, "fix": "RTK_FIXED"},
  "engine": {"speed_rpm": 1800.0, "torque_pct": 15, "coolant_c": 88},
  "dtc": [{"spn": 110, "fmi": 0, "count": 1}]
}
```

Design rules for gateways: store-and-forward with local buffering, bandwidth-conscious sampling (signals sent on change or at a fixed rate), and strict separation between the vehicle bus and the external network (a gateway with a whitelist of readable PGNs and no unrestricted write path).

### High Speed ISOBUS

Classical ISOBUS at 250 kbit/s cannot carry the camera streams, row-level control, and fast diagnostics that newer machines want. The AEF's High Speed ISOBUS (HSI) project addresses this with Ethernet.

- The AEF organised a cross-industry group of heavy-equipment manufacturers to build the HSI standard, under ISO 23870 in a joint working group across agricultural and other machinery committees. [powerprogress](https://www.powerprogress.com/the-isobus-transformation/8032142.article)
- The architecture uses single-pair Ethernet per IEEE 802.3bp, specifically 1000BASE-T1 Type B at 1 Gb/s up to 40 m. [mydigitalpublication](https://ivt.mydigitalpublication.co.uk/october-2023/page-98)
- The AEF's own analysis concludes that the overall bandwidth and latency requirements cannot be met by a faster CAN bus. [aef-online](https://aef-online.org/about-us/activities/high-speed-isobus.html)
- Targeted uses include row-level planter control, individual sprayer nozzle control, real-time user interface state for every row, remote camera viewing, and faster diagnostics and software updates. [wattagnet](https://www.wattagnet.com/directories/290-agriculture-products/listing/36197-aef-high-speed-isobus-hsi)
- HSI was first demonstrated at the AEF North American Plugfest in 2022. [precisionag](https://www.precisionag.com/market-watch/aef-makes-agtech-history-with-next-generation-isobus/)

The publication status of ISO 23870 was reported as draft in industry articles. [Unverified: check the current status with ISO before relying on specific clauses.] Engineers should expect HSI to coexist with CAN-based ISOBUS, with gateways bridging the two and CAN continuing to carry basic control for many years.

### Off-Highway Variants: Construction, Mining, and Forestry

| Sector | Typical networks | Notes |
| --- | --- | --- |
| Agriculture | ISOBUS (ISO 11783), J1939, NMEA 2000 | Implement interoperability is the dominant requirement |
| Construction (excavators, loaders, cranes) | J1939, CANopen (CiA 301), proprietary CAN | Machine control, grade control with GNSS or total stations |
| Mining and quarry | J1939, CANopen, Ethernet, private LTE or Wi-Fi mesh | Fleet dispatch, autonomous haulage |
| Forestry | J1939 and CANopen, ISO 11783 on some machines | Crane tip control, harvester head measurement |
| Material handling | CANopen, CANopen Safety | Forklifts, telehandlers |

Notes by area:

- **CANopen** (CiA 301) uses 11-bit identifiers, a predefined connection set (SDO, PDO, NMT, heartbeat, emergency), and an object dictionary. It is common in construction and handling equipment. **CANopen Safety** (EN 50325-5) adds a safety protocol for such machines.
- **Telematics data exchange:** ISO 15143 (AEMP) defines worksite and telematics data exchange for earth-moving and mining machinery. [Unverified: parts and scope; verify current edition.]
- **Mining autonomy** typically needs a private LTE or Wi-Fi mesh with high availability, positioning with centimetre-class accuracy, and safety-rated remote stop.

### Functional Safety and Standards

| Standard | Scope |
| --- | --- |
| ISO 13849-1/-2 | Safety-related control systems, performance levels PL a–e |
| ISO 25119 | Agricultural and forestry machinery: Agricultural Performance Levels (AgPL a–e) and Software Requirement Levels (SRL) |
| ISO 19014 | Earth-moving machinery functional safety |
| ISO 18497 | Safety of highly automated agricultural machines |
| ISO 17757 | Autonomous and semi-autonomous machine systems for earth-moving and mining |
| IEC 61508 | Generic functional safety framework |
| ISO 11783 series | ISOBUS (communication, not safety certification in itself) |
| ISO 14982 | Agricultural and forestry EMC test methods |

ISOBUS messages are not safety-rated by themselves. When a safety function depends on communication (for example, TIM commanding the tractor, or an autonomous stop), designers apply the same end-to-end protection principles used elsewhere in industrial safety: sequence counters, timeouts, redundant channels, and plausibility checks, and they define safe states on message loss. [Inference: specific protection mechanisms for TIM safety functions are defined by the implementation and the AEF guidelines, and they should be verified for each project.]

### Cybersecurity

Connected machines combine long lifetimes, remote access, over-the-air updates, and valuable data. Core measures:

1. **Segmentation:** separate the vehicle control networks (powertrain, ISOBUS) from telematics and infotainment by gateways with whitelists.
2. **Authenticated updates:** signed firmware, secure boot, rollback protection.
3. **Protected diagnostics:** authentication for UDS security access and reprogramming.
4. **Key and certificate lifecycle:** provisioning at manufacture, rotation, and revocation over a 20-year life.
5. **Secure remote access:** mutual TLS for cloud connections, least-privilege service access.
6. **Monitoring:** CAN anomaly detection and logging in the gateway.

Applicable frameworks include ISO/SAE 21434 (road vehicle cybersecurity engineering), IEC 62443 for industrial components, and, in some markets, regulatory requirements for radio-equipped products. [Unverified: whether UNECE R155 or other regulations apply depends on the vehicle category and the market.] SAE J1939-91 addresses J1939 network security. [Unverified: verify current status.]

### Design and Commissioning Example

**Example: adding a section-controlled sprayer to an ISOBUS tractor**

1. **Network check:** confirm the tractor's ISOBUS connector provides the TBC, power, and bus. Measure termination (about 60 Ω between CAN_H and CAN_L on a correctly terminated bus with power off).
2. **Address claim:** verify with a CAN logger that the implement claims an address without conflict and that its NAME fields are correct.
3. **Terminal:** check the VT version supported by the tractor display against the implement's object pool, and test the upload time.
4. **Task Controller:** confirm that the DDOP uploads, that DDIs for section state, rate, and total volume are accepted, and that the TC-SC functionality is recognised.
5. **Positioning:** verify the GNSS receiver delivers corrected positions at the required rate, measure position age, and enter antenna offsets and implement geometry.
6. **Latency:** measure section valve on/off delays and enter them in the controller.
7. **Fault testing:** unplug the GNSS, the Task Controller, and a section valve in turn, and confirm defined, safe, and visible behaviour.
8. **Logging:** run a test task and confirm that the exported ISOXML opens correctly in the FMIS.

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Implement not shown on terminal | Address conflict, missing power or termination, version mismatch | CAN logger, check address claim and VT status messages |
| Terminal slow to show implement | Large object pool over BAM or slow transport, bus overload | Measure upload time and bus load |
| Intermittent communication loss | Bad connector, water ingress, wiring stubs too long, ground offset | Measure bus voltage levels, inspect connectors, check differential voltage |
| Bus-off or error frames | Missing or double termination, wrong bit rate, noisy supply | Oscilloscope on CAN_H and CAN_L, check termination resistance |
| Section control overlaps or gaps | Wrong geometry or latency settings, poor GNSS accuracy | Verify antenna offsets, valve delay, and correction status |
| Position jumps or drift | RTK float or fixed loss, correction age, multipath | Check fix type, correction age, and sky view |
| Data missing in FMIS | Task not started, DDI mismatch, export format version | Inspect TASKDATA.XML and the time log |
| DM1 faults appear after attaching an implement | Missing mandatory messages, supply voltage dips | Read DTCs, check power quality |

### Common Pitfalls

- **Overloading the bus** with high-rate telemetry or diagnostic polling on the control network.
- **Wrong or doubled termination** after adding extension harnesses or aftermarket devices.
- **Assuming plug-and-play** without checking the AEF conformance certificates and functionality versions of both sides.
- **Ignoring latency** in section and rate control, which shows up as skips and overlaps.
- **Unprotected gateways** that expose the control bus to the cellular network.
- **Mixed-age fleets** that expose older firmware to new object pools or process data.
- **Connector and harness neglect:** most field faults are mechanical or environmental, not protocol-level.
- **Unclear data ownership and export rules** between OEM clouds and farm software.

**Key Points**

- ISOBUS (ISO 11783) is the J1939-derived CAN profile that lets tractors, implements, and terminals from different vendors work together at 250 kbit/s using 29-bit identifiers, dynamic address claiming, and standard functionalities.
- Priority-based CAN arbitration gives bounded latency, but sustained bus load must stay well below saturation and large transfers must use the right transport protocol.
- The Virtual Terminal, Task Controller, TIM, and Sequence Control give the machine its operator interface, data logging, prescription handling, and automation. The AEF conformance programme checks compatibility.
- RTK GNSS, NTRIP, and NMEA 2000 position data feed guidance and section control, where total latency multiplied by speed determines the position error.
- High Speed ISOBUS uses 1000BASE-T1 Ethernet to carry cameras and high-rate control that CAN cannot support. It is still being standardised.
- Off-highway machines in construction, mining, and forestry share J1939 and CANopen foundations, with sector-specific telematics and safety standards.
- Functional safety (ISO 13849, ISO 25119) and cybersecurity (ISO/SAE 21434, IEC 62443) must be designed in, especially for autonomous operation and remote connectivity.

**Conclusion**

Agricultural and off-highway networks combine the constraints of automotive electronics, industrial automation, and precision positioning in machines that are attached, detached, and reconfigured throughout their lives. Reliable systems come from respecting the CAN timing and load budget, using the standard ISOBUS building blocks and their conformance programme, quantifying position and control latency, protecting the control network from the connected world, and designing for the harsh physical environment. As High Speed ISOBUS, autonomy, and cloud integration mature, gateways and layered architectures will let classical CAN and Ethernet coexist.

**Related Topics**

- ISO 11783 part-by-part deep dive (physical layer, network management, VT, TC, file server)
- SAE J1939 application layer, diagnostics, and J1939-22 (CAN FD)
- CANopen and CANopen Safety in mobile machinery
- Tractor Implement Management (TIM) and automation safety
- ISOXML and ADAPT data integration pipelines
- GNSS RTK, NTRIP, and PPP service design
- Single-pair Ethernet (1000BASE-T1) and High Speed ISOBUS (ISO 23870)
- Functional safety to ISO 25119 and ISO 13849 for mobile machines
- Cybersecurity for connected vehicles (ISO/SAE 21434) and secure OTA updates
- Private LTE/5G and autonomy in mining and construction