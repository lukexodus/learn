## Building Automation and Smart Infrastructure


### Prerequisites

Building automation applies industrial networking to comfort, energy, safety and services across one or many buildings. These building blocks are needed first.

| Prerequisite | One-line refresher | Why it is needed here |
| --- | --- | --- |
| **HVAC basics** | An air handling unit (AHU) conditions air, variable air volume (VAV) boxes deliver it to zones, and chillers and boilers supply cooling and heating water. | Most building control points belong to these systems. |
| **Feedback control (PID)** | A controller compares a measurement with a setpoint and adjusts an output (valve, damper, fan speed) to reduce the error. | Loops run in controllers, and the network carries setpoints and status. |
| **Multi-drop serial (RS-485)** | Many devices share one twisted pair, with only one transmitting at a time. | BACnet MS/TP and Modbus RTU use it. |
| **Ethernet, VLAN, multicast and broadcast** | Switched LAN, logical network separation, and one-to-many delivery. | BACnet/IP and KNXnet/IP depend on broadcast or multicast behavior. |
| **Object and property data models** | A device exposes typed objects, each with named properties. | BACnet, OPC UA and semantic models all follow this idea. |
| **TLS and certificates** | Encrypted transport with certificates that authenticate each side. | Secure building protocols (BACnet/SC, OPC UA, MQTT over TLS) depend on them. |
| **Low-power wireless** | Battery or energy-harvesting radios trade data rate for range and lifetime. | Retrofits and sensors use them. |
| **Publish/subscribe and polling** | Polling asks repeatedly, subscription sends changes. | Traffic volume and latency differ greatly between them. |

**Learning path.** We need the single-zone control loop first because every other building function (scheduling, energy optimization, fault detection) adjusts or observes such loops. We need the field and automation protocols second, because they carry the loop's setpoints and measurements. IP backbone design, semantic data models and cloud analytics come third, since they assume trustworthy point data. Security, resilience and commissioning come last because they constrain all earlier choices.

**Checkpoint:** A zone temperature loop has a time constant of several minutes. Must the PID calculation run over the network? No. The controller computes the loop locally, and the network only carries setpoints, schedules and monitoring data. A network outage should not stop temperature control.

### Concrete Example: One Office Building, One Morning

Follow a commercial office building from 05:00 to 09:00.

1. **Schedule and optimum start.** The supervisory controller sees that occupancy begins at 08:00. It computes a start time from the current zone temperature and the learned warm-up rate. Time scale: seconds to minutes.
2. **Plant start.** The boiler or chiller controller receives a request, checks interlocks (flow, pressure, safeties) and starts the plant. Time scale: seconds.
3. **Air side.** The AHU controller starts the supply fan, opens outside-air dampers according to economizer logic and modulates coil valves. Time scale: 1–10 s control loops.
4. **Zones.** VAV controllers on an MS/TP trunk hold zone temperature and airflow, reading local sensors and following setpoints from the supervisory layer. Time scale: seconds.
5. **Lighting.** DALI or KNX lighting groups switch on by schedule, with daylight and occupancy sensors trimming output. Time scale: sub-second for user actions.
6. **Access and security.** Card readers report badge events to the access control server over OSDP and IP. Time scale: under a second.
7. **Metering and analytics.** Energy meters report over Modbus or M-Bus every 15 minutes, and the platform compares consumption with a baseline.
8. **Alarms and demand response.** A utility event may request load reduction. The energy management system adjusts setpoints within comfort limits. Time scale: seconds to minutes.
9. **Life safety.** The fire alarm system works independently, and the building automation system only monitors it through a gateway.

**What the example reveals.** One building runs control loops, scheduling, lighting, security, metering, analytics, energy markets and life safety. These use different protocols, time scales and criticality levels. Integration therefore means connecting systems without making any one of them depend on the others for its core function.

### Domain Overview

| Term | Meaning |
| --- | --- |
| Building automation system (BAS), also building management system (BMS) | Controls and monitors HVAC, lighting and other systems in a building |
| Smart building | A building that adds integrated data, analytics and occupant services to its BAS |
| Smart infrastructure | Connected public or shared systems: campuses, districts, street lighting, EV charging, water, tunnels, transport hubs |

| Subsystem | Typical technologies |
| --- | --- |
| HVAC | BACnet (MS/TP, IP, SC), Modbus, LonWorks (legacy) |
| Lighting | DALI-2, KNX, PoE lighting, wireless mesh (Zigbee, Thread, BLE) |
| Electrical and energy metering | Modbus, M-Bus, DLMS/COSEM, BACnet |
| Access control and security | OSDP, IP readers, ONVIF cameras |
| Fire and life safety | Dedicated panels, standards such as NFPA 72 and EN 54, monitoring gateways |
| Vertical transport | Vendor controllers with BACnet or Modbus monitoring gateways |
| EV charging | OCPP, ISO 15118 |
| Renewables and storage | Modbus (for example SunSpec), IEEE 2030.5, OpenADR |
| Street and outdoor lighting | Luminaire controllers over LoRaWAN, RF mesh or cellular, with sockets such as NEMA or Zhaga |
| Water and utilities | SCADA protocols, Modbus, DNP3, LPWAN meters |

### Core Principles

**Key Points**

- **Loops run locally.** Controllers must keep controlling when the network or supervisory server fails.
- **Life safety is separate.** Fire and smoke control follow code and listed equipment. Building automation monitors them but does not replace them.
- **Open protocols reduce lock-in.** BACnet, KNX, DALI, Modbus and OPC UA allow multi-vendor systems, but only if conformance and naming are managed.
- **Data needs meaning.** Point names and semantic models allow analytics to be reused across buildings.
- **IT and OT converge, and risk follows.** Building networks share cabling and sometimes switches with IT, so segmentation and security are essential.
- **Choose protocols by medium and role.** Field buses, IP backbones, wireless sensors and cloud links have different strengths.
- **Measure what you control.** Control quality cannot exceed sensor accuracy and placement.
- **Commissioning is part of the design.** An uncommissioned system rarely performs as designed.

### System Architecture

| Level | Examples | Typical interfaces |
| --- | --- | --- |
| Management | BMS server, operator workstations, analytics, energy management, cloud | BACnet/IP or SC, OPC UA, MQTT, REST |
| Backbone | Building IP network, firewalls, VLANs | Ethernet, IP |
| Automation | Supervisory controllers, AHU and plant controllers, gateways | BACnet, Modbus, KNXnet/IP |
| Field bus | MS/TP trunks, KNX TP, DALI lines, Modbus RTU, wireless | RS-485, twisted pair, 802.15.4 |
| Field devices | Sensors, actuators, luminaires, meters, readers | Analog, digital, bus-attached |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Building Automation Layered Architecture (svg_diagram)</text>
<rect x="20" y="36" width="860" height="78" fill="#eef3fb" stroke="#7a8fb3" />
<text x="30" y="52" font-weight="bold" fill="#1d3557">Management Level</text>
<rect x="30" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="110" y="80" text-anchor="middle" fill="#111111">BMS server /</text>
<text x="110" y="96" text-anchor="middle" fill="#111111">operator workstations</text>
<rect x="200" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="280" y="80" text-anchor="middle" fill="#111111">Analytics, FDD,</text>
<text x="280" y="96" text-anchor="middle" fill="#111111">digital twin</text>
<rect x="370" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="450" y="80" text-anchor="middle" fill="#111111">Energy management</text>
<text x="450" y="96" text-anchor="middle" fill="#111111">demand response</text>
<rect x="540" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="620" y="80" text-anchor="middle" fill="#111111">CMMS and</text>
<text x="620" y="96" text-anchor="middle" fill="#111111">IT systems</text>
<rect x="710" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="790" y="80" text-anchor="middle" fill="#111111">Cloud / remote</text>
<text x="790" y="96" text-anchor="middle" fill="#111111">portfolio platform</text>
<rect x="20" y="130" width="860" height="32" fill="#fff4e0" stroke="#b9822f" />
<text x="450" y="151" text-anchor="middle" fill="#111111">IP backbone: BACnet/IP or BACnet/SC, OPC UA, MQTT, Modbus TCP (VLANs, IEC 62443 zones)</text>
<rect x="20" y="178" width="860" height="78" fill="#eef8f0" stroke="#6f9c7a" />
<text x="30" y="194" font-weight="bold" fill="#1b4332">Automation Level</text>
<rect x="30" y="204" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="110" y="222" text-anchor="middle" fill="#111111">Supervisory controllers</text>
<text x="110" y="238" text-anchor="middle" fill="#111111">and gateways</text>
<rect x="200" y="204" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="280" y="222" text-anchor="middle" fill="#111111">AHU and plant DDC</text>
<text x="280" y="238" text-anchor="middle" fill="#111111">controllers</text>
<rect x="370" y="204" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="450" y="222" text-anchor="middle" fill="#111111">Lighting gateways</text>
<text x="450" y="238" text-anchor="middle" fill="#111111">(DALI, KNX)</text>
<rect x="540" y="204" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="620" y="222" text-anchor="middle" fill="#111111">Access control and</text>
<text x="620" y="238" text-anchor="middle" fill="#111111">video servers</text>
<rect x="710" y="204" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="790" y="222" text-anchor="middle" fill="#111111">Fire alarm panel</text>
<text x="790" y="238" text-anchor="middle" fill="#111111">(monitoring gateway)</text>
<rect x="20" y="272" width="860" height="78" fill="#f6eefb" stroke="#8a6aa8" />
<text x="30" y="288" font-weight="bold" fill="#3b2457">Field Bus Level</text>
<rect x="30" y="298" width="160" height="42" fill="#ffffff" stroke="#3b2457" />
<text x="110" y="316" text-anchor="middle" fill="#111111">BACnet MS/TP trunks</text>
<text x="110" y="332" text-anchor="middle" fill="#111111">(VAV, fan coils)</text>
<rect x="200" y="298" width="160" height="42" fill="#ffffff" stroke="#3b2457" />
<text x="280" y="316" text-anchor="middle" fill="#111111">KNX TP and</text>
<text x="280" y="332" text-anchor="middle" fill="#111111">DALI lines</text>
<rect x="370" y="298" width="160" height="42" fill="#ffffff" stroke="#3b2457" />
<text x="450" y="316" text-anchor="middle" fill="#111111">Modbus RTU / M-Bus</text>
<text x="450" y="332" text-anchor="middle" fill="#111111">(meters, drives)</text>
<rect x="540" y="298" width="160" height="42" fill="#ffffff" stroke="#3b2457" />
<text x="620" y="316" text-anchor="middle" fill="#111111">Wireless: Zigbee,</text>
<text x="620" y="332" text-anchor="middle" fill="#111111">Thread, BLE, LoRaWAN</text>
<rect x="710" y="298" width="160" height="42" fill="#ffffff" stroke="#3b2457" />
<text x="790" y="316" text-anchor="middle" fill="#111111">PoE lighting and</text>
<text x="790" y="332" text-anchor="middle" fill="#111111">sensor networks</text>
<rect x="20" y="366" width="860" height="78" fill="#fdecec" stroke="#b36a6a" />
<text x="30" y="382" font-weight="bold" fill="#5c1a1a">Field Devices</text>
<rect x="30" y="392" width="160" height="42" fill="#ffffff" stroke="#5c1a1a" />
<text x="110" y="410" text-anchor="middle" fill="#111111">Temperature, humidity,</text>
<text x="110" y="426" text-anchor="middle" fill="#111111">CO2, occupancy sensors</text>
<rect x="200" y="392" width="160" height="42" fill="#ffffff" stroke="#5c1a1a" />
<text x="280" y="410" text-anchor="middle" fill="#111111">Valves, dampers,</text>
<text x="280" y="426" text-anchor="middle" fill="#111111">actuators, VFDs</text>
<rect x="370" y="392" width="160" height="42" fill="#ffffff" stroke="#5c1a1a" />
<text x="450" y="410" text-anchor="middle" fill="#111111">Luminaires and</text>
<text x="450" y="426" text-anchor="middle" fill="#111111">daylight sensors</text>
<rect x="540" y="392" width="160" height="42" fill="#ffffff" stroke="#5c1a1a" />
<text x="620" y="410" text-anchor="middle" fill="#111111">Energy, water, gas</text>
<text x="620" y="426" text-anchor="middle" fill="#111111">meters</text>
<rect x="710" y="392" width="160" height="42" fill="#ffffff" stroke="#5c1a1a" />
<text x="790" y="410" text-anchor="middle" fill="#111111">Readers, cameras,</text>
<text x="790" y="426" text-anchor="middle" fill="#111111">EV chargers</text>
<line x1="450" y1="114" x2="450" y2="130" stroke="#444444" stroke-width="2" />
<line x1="450" y1="162" x2="450" y2="178" stroke="#444444" stroke-width="2" />
<line x1="450" y1="256" x2="450" y2="272" stroke="#444444" stroke-width="2" />
<line x1="450" y1="350" x2="450" y2="366" stroke="#444444" stroke-width="2" />
</svg>

### Protocol Landscape

| Protocol or technology | Medium and role | Typical use |
| --- | --- | --- |
| BACnet (ISO 16484-5, ASHRAE 135) | MS/TP (RS-485), IP, Secure Connect | HVAC and general building control |
| Modbus RTU / TCP | RS-485 or Ethernet | Meters, drives, boilers, chillers, inverters |
| KNX (ISO/IEC 14543-3, EN 50090) | Twisted pair, IP, RF, with KNX Secure | Lighting, blinds, room control (strong in Europe) |
| LonWorks (ISO/IEC 14908) | Twisted pair, IP tunneling | Legacy installations |
| DALI / DALI-2 (IEC 62386), D4i | Two-wire digital lighting bus | Luminaire control and data |
| OSDP | RS-485 with secure channel | Readers to access control panels |
| M-Bus (EN 13757) | Two-wire bus or wireless | Utility and heat meters |
| Zigbee, Thread, BLE Mesh | IEEE 802.15.4 or Bluetooth | Wireless sensors and lighting |
| Matter | Application layer over IP (Thread, Wi-Fi, Ethernet) | Mostly residential devices [Inference: commercial adoption is less mature, so verify device and ecosystem support] |
| LoRaWAN | Sub-GHz LPWAN | Outdoor lighting, remote metering, environmental sensors |
| OPC UA | TCP, secured sessions | Plant and equipment integration |
| MQTT | TCP, broker-based | Telemetry to platforms and cloud |
| OCPP, ISO 15118 | WebSocket (OCPP), vehicle-to-charger communication | EV charging |
| OpenADR, IEEE 2030.5 | Web-based | Demand response and distributed energy resources |

### BACnet in Depth

#### Object Model

A BACnet device exposes **objects**, each with **properties**. An object identifier combines a 10-bit object type and a 22-bit instance number.

| Object | Typical use |
| --- | --- |
| Device | Identity and capabilities of the device |
| Analog Input / Output / Value | Sensors, analog outputs, setpoints |
| Binary Input / Output / Value | Status, commands, modes |
| Multi-state Input / Output / Value | Modes with several states |
| Schedule, Calendar | Weekly schedules and exception days |
| Trend Log | Time-series storage in the controller |
| Notification Class | Alarm routing |
| Life Safety Point / Zone | Monitoring of life safety systems |

Important properties include `Present_Value`, `Status_Flags`, `Out_Of_Service`, `Units`, `COV_Increment` and, for commandable objects, `Priority_Array` and `Relinquish_Default`.

#### Priority Array

Commandable objects hold 16 prioritized command slots. The present value is the value at the highest-priority non-empty slot, or the relinquish default if all are empty.

| Priority | Typical meaning |
| --- | --- |
| 1 | Manual life safety |
| 2 | Automatic life safety |
| 5 | Critical equipment control |
| 6 | Minimum on/off |
| 8 | Manual operator |
| 9–16 | Application-defined, with 16 being lowest |

**Example:** the BMS writes a setpoint of $22.0\ ^\circ\text{C}$ at priority 16. An operator overrides with $24.0\ ^\circ\text{C}$ at priority 8. The present value is $24.0\ ^\circ\text{C}$. When the operator relinquishes priority 8, the value returns to $22.0\ ^\circ\text{C}$.

#### Key Services

| Service | Purpose |
| --- | --- |
| Who-Is / I-Am | Device discovery |
| ReadProperty / ReadPropertyMultiple | Read one or many properties |
| WriteProperty | Write a value, optionally with a priority |
| SubscribeCOV | Request a notification when a value changes |
| ConfirmedEventNotification | Alarm and event delivery |

#### Data Links

| Data link | Medium | Characteristics |
| --- | --- | --- |
| MS/TP | RS-485 | Token passing between master nodes, low cost, typical rates 9.6 to 115.2 kbit/s |
| BACnet/IP | UDP, port 47808 (0xBAC0) | Broadcast-based discovery, needs BBMDs across subnets |
| BACnet/SC | WebSocket over TLS 1.3 | Secure, hub-and-spoke |

[Unverified] MS/TP segment length and device count limits depend on cable, transceivers and baud rate. Typical designs use about 32 unit loads per segment with repeaters for more, so verify against the product documentation.

#### BACnet/IP Discovery and BBMDs

BACnet/IP discovery uses broadcasts, which do not cross IP routers. A **BACnet Broadcast Management Device (BBMD)** forwards broadcasts between subnets using a Broadcast Distribution Table. Devices outside the BBMD network can join as **foreign devices** by registering with a BBMD.

**Example: the global Who-Is broadcast**

```text
81 0B 00 0C   01 20 FF FF 00 FF   10 08
BVLC          NPDU                APDU
```

- `81 0B 00 0C`: BACnet/IP type, Original-Broadcast-NPDU, length 12 bytes.
- `01 20 FF FF 00 FF`: version 1, control with destination present, global broadcast network `FFFF`, zero-length destination address, hop count 255.
- `10 08`: unconfirmed request, service 8 (Who-Is).

**Example: minimal Who-Is scanner (Python standard library)**

Behavior varies by operating system and network configuration. Binding to port 47808 can conflict with another BACnet stack on the same host, and limited broadcast may not cross VLANs, so use a subnet-directed broadcast address where needed.

```python
import socket
import struct
import time

BACNET_PORT = 47808
WHO_IS = bytes.fromhex("810b000c0120ffff00ff1008")   # BVLC + NPDU + Who-Is

def parse_i_am(pkt: bytes):
    if len(pkt) < 6 or pkt[0] != 0x81 or pkt[1] not in (0x0A, 0x0B):
        return None
    i = 4                                   # skip the BVLC header
    control = pkt[i + 1]
    i += 2                                  # skip NPDU version and control
    if control & 0x80:                      # network layer message, not an APDU
        return None
    if control & 0x20:                      # destination specifier present
        i += 3 + pkt[i + 2]
    if control & 0x08:                      # source specifier present
        i += 3 + pkt[i + 2]
    if control & 0x20:                      # hop count follows the addresses
        i += 1
    if pkt[i] != 0x10 or pkt[i + 1] != 0x00:   # unconfirmed request, I-Am
        return None
    i += 2
    if pkt[i] != 0xC4:                      # application tag 12, length 4: object identifier
        return None
    oid = struct.unpack(">I", pkt[i + 1:i + 5])[0]
    return oid >> 22, oid & 0x3FFFFF        # object type, instance number

def main():
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    sock.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)
    sock.bind(("", BACNET_PORT))
    sock.settimeout(0.5)
    sock.sendto(WHO_IS, ("255.255.255.255", BACNET_PORT))
    seen = {}
    end = time.time() + 3.0
    while time.time() < end:
        try:
            pkt, addr = sock.recvfrom(1500)
            result = parse_i_am(pkt)
        except (socket.timeout, IndexError):
            continue
        if result and result[0] == 8:       # object type 8 = Device
            seen[result[1]] = addr[0]
    for instance, ip in sorted(seen.items()):
        print(f"Device {instance} at {ip}")

main()
```

**Output** (example)

```text
Device 1001 at 192.168.1.10
Device 2001 at 192.168.1.20
```

#### BACnet Secure Connect

BACnet Secure Connect (BACnet/SC) is defined in Annex AB of the standard. It was introduced by addendum 135-2016bj, has been part of the standard since the 2020 edition, and carries BACnet over WebSocket connections wrapped in TLS 1.3, with X.509 certificates authenticating both ends of each connection. Each node opens an outbound connection to a hub, which forwards messages to the other nodes, and a hub is reached through a wss:// address rather than an IP and UDP port pair. Mutual TLS authentication is performed when a secure WebSocket connection is established. A later addendum added a required cipher suite profile so that implementations interoperate. [What BACnet Secure Connect Is +3](https://docs.chipkin.com/protocols/bacnet/secure-connect/)

Because only the data link layer changes, BACnet/SC can be bridged to existing networks. It complements the existing data links, including BACnet/IP and MS/TP, so existing networks can be connected to it through routing. A failover hub is recommended so the hub is not a single point of failure. [Unverified] One vendor document describes 135-2024 as the current edition, so confirm the current edition and port conventions with ASHRAE and your products. [emr-online](https://www.emr-online.com/?p=10717)[comconsult](https://comconsult.com/?p=61699)

```mermaid
flowchart TD
    HUB["BACnet/SC primary hub"]
    FHUB["Failover hub"]
    N1["Supervisory controller node"]
    N2["Chiller plant controller node"]
    N3["Operator workstation node"]
    RTR["Router node to MS/TP"]
    MSTP["MS/TP trunk with VAV controllers"]
    N1 --> HUB
    N2 --> HUB
    N3 --> HUB
    RTR --> HUB
    N1 -.-> FHUB
    N2 -.-> FHUB
    N3 -.-> FHUB
    RTR -.-> FHUB
    RTR --> MSTP
```

| Aspect | MS/TP | BACnet/IP | BACnet/SC |
| --- | --- | --- | --- |
| Medium | RS-485 | Ethernet, UDP 47808 | Ethernet, WebSocket over TLS |
| Discovery | Token and polling | Broadcast, BBMD across subnets | Through hub connections |
| Security | None built in | None built in | Mutual TLS with certificates |
| Typical role | Zone and terminal controllers | Supervisory and plant controllers | New secure backbones, bridged to the others |

### Timing Classes and Protocol Selection

| Timing class | Typical requirement | Function | Technologies |
| --- | --- | --- | --- |
| Life safety response | Per code and listing | Alarm initiation, smoke control | Dedicated listed systems, hard-wired circuits |
| User-perceived actions | Roughly sub-second | Light switching, door unlock | DALI, KNX, OSDP, IP |
| Local control loops | 1–10 s sample times | Zone temperature, duct pressure | Controller firmware |
| Supervisory data | 1–60 s | Status, setpoints, COV updates | BACnet, OPC UA, Modbus TCP |
| Alarms | Seconds | Equipment faults, comfort alarms | BACnet event services, MQTT |
| Metering and trending | 1–15 min | Energy and environmental logs | Modbus, M-Bus, Trend Logs |
| Demand response | Seconds to minutes | Load shedding | OpenADR, IEEE 2030.5 |
| Analytics | Hours to days | Fault detection, optimization | MQTT, REST, databases |

[Unverified] The figures are typical engineering ranges rather than guaranteed values, and they vary by product, configuration and local code.

### Field Bus and Device Networks

#### BACnet MS/TP

Master nodes pass a token, and the holder may send frames and poll. A frame has an 8-byte header (preamble `55 FF`, frame type, destination, source, 2-byte length, header CRC), data, and a 2-byte data CRC.

**Polling time example (assumptions):** ReadProperty request about 20 bytes and response about 27 bytes on the wire, 10 bits per byte (8N1), 38,400 baud:

$$t_{point} = \frac{(20 + 27) \times 10}{38400} \approx 12.2\ \text{ms}$$

For 40 points: $40 \times 12.2\ \text{ms} \approx 0.49\ \text{s}$ of pure transmit time, before token passing and device turnaround. ReadPropertyMultiple and COV subscriptions reduce this load. Byte counts are approximate and vary with object IDs and property encoding.

#### Modbus RTU

Modbus RTU frames are separated by a silent interval of at least 3.5 character times. At 19,200 baud with 8E1 framing, a character is 11 bits, so:

$$t_{char} = \frac{11}{19200} \approx 573\ \mu s, \qquad 3.5\,t_{char} \approx 2.0\ \text{ms}$$

**Polling example:** reading 10 holding registers needs an 8-byte request and a 25-byte response, so $33 \times 11 = 363$ bits:

$$\frac{363}{19200} \approx 18.9\ \text{ms}$$

Adding two silent intervals gives about 23 ms plus device processing time. Polling 20 meters therefore takes at least about 0.46 s.

**Example: building a request and decoding a float (Python)**

Register maps differ by device, including word order for 32-bit values and whether addresses start at 0 or 1. Always check the vendor's map.

```python
import struct

def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

def read_holding_request(slave: int, start: int, count: int) -> bytes:
    pdu = struct.pack(">BBHH", slave, 0x03, start, count)
    return pdu + struct.pack("<H", crc16_modbus(pdu))    # CRC is sent low byte first

print(read_holding_request(1, 0, 2).hex(" ").upper())
print(struct.unpack(">f", bytes.fromhex("43668000"))[0])   # two registers 0x4366, 0x8000
```

**Output**

```text
01 03 00 00 00 02 C4 0B
230.5
```

#### KNX

| Item | Detail |
| --- | --- |
| Twisted pair (TP1) | 9600 bit/s, bus-powered devices |
| Addressing | Individual addresses for devices, group addresses for functions (3-level form: 5-bit main, 3-bit middle, 8-bit sub) |
| KNXnet/IP | Tunneling and routing over IP, UDP port 3671, routing multicast address 224.0.23.12 |
| KNX Secure | Data Secure (telegram protection) and IP Secure (secure IP communication) |

[Unverified] A typical TP1 telegram takes on the order of 15 to 25 ms including acknowledgment, so a busy line handles tens of telegrams per second. Avoid designs that send telegram storms from a single sensor.

#### DALI

DALI is a two-wire lighting bus at 1200 bit/s with up to 64 short addresses, 16 groups and 16 scenes per line. A forward frame has 19 bit times (start, 8 address, 8 data, stop):

$$t_{frame} = \frac{19}{1200} \approx 15.8\ \text{ms}$$

Commanding 64 devices individually takes at least $64 \times 15.8\ \text{ms} \approx 1.0\ \text{s}$, whereas a broadcast, group or scene command reaches all devices in one frame. This is why groups and scenes are used for simultaneous changes.

The DALI dimming curve maps level $n$ (1 to 254) to light output:

$$\text{output}(\%) = 10^{\frac{n-1}{253/3}-1}$$

For $n = 128$: exponent $= \frac{127}{84.33} - 1 \approx 0.506$, so output $\approx 3.2\%$. Level 1 gives $0.1\%$ and level 254 gives $100\%$.

#### PoE Lighting and Sensors

IEEE 802.3bt Type 3 provides up to 60 W at the switch port (about 51 W at the device), and Type 4 up to 90 W (about 71.3 W at the device). **Budget example:** 24 luminaires at 20 W each need $24 \times 20 = 480\ \text{W}$, and adding a 15% allowance for cable loss and margin gives $480 \times 1.15 = 552\ \text{W}$ of switch power budget.

#### Wireless

| Technology | Characteristics |
| --- | --- |
| Zigbee and Thread | IEEE 802.15.4 at 2.4 GHz, 250 kbit/s, 16 channels (11 to 26), mesh networking. Thread carries IPv6 |
| BLE Mesh | Bluetooth-based mesh for lighting and sensors |
| EnOcean | Energy-harvesting sensors and switches |
| LoRaWAN | Long-range, low-rate, sub-GHz, with regional duty-cycle or dwell-time rules |
| Wi-Fi | High rate, higher power, shared with occupant traffic |

**LoRaWAN airtime example:** SF7, 125 kHz, coding rate 4/5, 8-symbol preamble, explicit header, CRC on, 20-byte application payload plus 13 bytes of LoRaWAN overhead (33-byte PHY payload):

$$T_{sym} = \frac{2^7}{125000} = 1.024\ \text{ms}$$



$$N_{payload} = 8 + \left\lceil \frac{8 \times 33 - 4 \times 7 + 28 + 16}{4 \times 7} \right\rceil \times 5 = 8 + 10 \times 5 = 58\ \text{symbols}$$



$$T_{air} = (12.25 + 58) \times 1.024\ \text{ms} \approx 71.9\ \text{ms}$$

Under a 1% duty cycle, the minimum interval is about $71.9 / 0.01 \approx 7.2\ \text{s}$, or roughly 500 uplinks per hour. [Unverified] Duty-cycle limits and channel plans depend on region and regulation.

### Control Fundamentals Carried Over the Network

#### Loop Placement

Run feedback loops in the controller closest to the sensor and actuator. The network carries setpoints, enable commands, schedules, overrides and monitoring. A loop closed over a network inherits its delay and failure modes.

**Example: PI controller with anti-windup (IEC 61131-3 Structured Text).** Behavior varies by runtime.

```iecst
FUNCTION_BLOCK FB_PI
VAR_INPUT
    Enable  : BOOL;
    SP, PV  : REAL;
    Kp      : REAL := 2.0;
    Ti_s    : REAL := 120.0;   // integral time in seconds, 0 disables the integral term
    Ts_s    : REAL := 1.0;     // sample period in seconds
    OutMin  : REAL := 0.0;
    OutMax  : REAL := 100.0;
    Reverse : BOOL := FALSE;   // TRUE for cooling: output rises when PV is above SP
END_VAR
VAR_OUTPUT
    Out : REAL;
END_VAR
VAR
    err, p, i : REAL;
    satHigh, satLow : BOOL;
END_VAR

IF NOT Enable THEN
    i := 0.0;
    Out := OutMin;
    RETURN;
END_IF

IF Reverse THEN err := PV - SP; ELSE err := SP - PV; END_IF
p := Kp * err;

satHigh := (p + i) >= OutMax AND err > 0.0;
satLow  := (p + i) <= OutMin AND err < 0.0;
IF NOT (satHigh OR satLow) AND Ti_s > 0.0 THEN
    i := i + Kp * err * Ts_s / Ti_s;     // integrate only when not saturating further
END_IF

Out := LIMIT(OutMin, p + i, OutMax);
END_FUNCTION_BLOCK
```

With $K_p = 2$, error $1.5\ \text{K}$, $T_i = 120\ \text{s}$ and $T_s = 1\ \text{s}$, the proportional term is $3\ \%$ and the integral term grows by $2 \times 1.5 \times 1/120 = 0.025\ \%$ per scan.

#### Optimum Start

$$t_{preheat} = \frac{T_{target} - T_{zone}}{\dot{T}_{rate}}$$

**Example:** zone at $17\ ^\circ\text{C}$, target $21\ ^\circ\text{C}$, learned heating rate $2.5\ \text{K/h}$:

$$t_{preheat} = \frac{21 - 17}{2.5} = 1.6\ \text{h} = 96\ \text{min}$$

For occupancy at 08:00 the start time is 06:24.

#### Zone Modes

```mermaid
stateDiagram-v2
    [*] --> Unoccupied
    Unoccupied --> WarmUp : Optimum start time reached
    WarmUp --> Occupied : Schedule becomes occupied
    Unoccupied --> Occupied : Occupancy detected
    Unoccupied --> Override : Tenant override requested
    Override --> Unoccupied : Override timer expired
    Occupied --> Standby : No motion for timeout
    Standby --> Occupied : Motion detected
    Occupied --> Unoccupied : Schedule becomes unoccupied
    Standby --> Unoccupied : Schedule becomes unoccupied
```

Mode names and transitions vary by product and sequence. ASHRAE Guideline 36 publishes high-performance sequences of operation for HVAC systems as a common reference.

#### Thermal Calculations

Air-side heat flow with $\rho = 1.2\ \text{kg/m}^3$ and $c_p = 1.006\ \text{kJ/(kg·K)}$:

$$Q = \rho\,\dot{V}\,c_p\,\Delta T$$

**Example:** $\dot{V} = 0.5\ \text{m}^3/\text{s}$, $\Delta T = 10\ \text{K}$ gives $Q = 1.2 \times 0.5 \times 1.006 \times 10 \approx 6.04\ \text{kW}$.

Water-side with $\dot{m} \approx 20\ \text{kg/s}$ (about 20 L/s), $c_p = 4.186\ \text{kJ/(kg·K)}$, $\Delta T = 5.5\ \text{K}$:

$$Q = 20 \times 4.186 \times 5.5 \approx 460\ \text{kW}$$

With a chiller electrical input of $92\ \text{kW}$, $COP = 460.5/92 \approx 5.0$. If the two temperature sensors each have $\pm 0.25\ \text{K}$ error, the worst-case $\Delta T$ error is $0.5\ \text{K}$, which is $0.5/5.5 \approx 9\%$ of the measured difference. Sensor accuracy and placement therefore limit the quality of any energy calculation.

#### Demand-Controlled Ventilation

For a space with CO₂ generation $G$ and outside-air flow $Q$, the steady-state indoor excess over outdoors is $G/Q$.

**Example (assumptions):** 20 people at $0.0052\ \text{L/s}$ each give $G = 0.104\ \text{L/s}$. With $Q = 200\ \text{L/s}$ and outdoor $420\ \text{ppm}$:

$$C_{in} = 420 + \frac{0.104}{200} \times 10^6 = 420 + 520 = 940\ \text{ppm}$$

Halving the airflow to $100\ \text{L/s}$ raises the result to $1460\ \text{ppm}$. [Unverified] Generation rates and acceptable levels depend on activity, standards and jurisdiction.

### Traffic Efficiency: Polling versus Change of Value

**Example (assumptions):** 1000 points, a 10 s interval.

- **Polling:** 100 bytes per request and response exchange gives $\frac{1000 \times 100 \times 8}{10} = 80\ \text{kbit/s}$.
- **COV:** if 2% of points change per interval, 20 notifications of 80 bytes give $\frac{20 \times 80 \times 8}{10} = 1.28\ \text{kbit/s}$.

COV is about 60 times lighter in this scenario, but subscriptions have lifetimes and must be renewed, and `COV_Increment` must be tuned to avoid noise-driven traffic.

**Trend storage.** For 5000 points sampled every 15 minutes, there are $96 \times 365 = 35{,}040$ samples per point per year, or $175.2$ million samples. At 16 bytes per sample this is about $2.8\ \text{GB/year}$.

### Semantic Data Models

Raw point names such as `AHU1_DAT` need human interpretation. **Semantic models** describe what a point is and how equipment relates.

| Approach | Idea |
| --- | --- |
| Project Haystack | Tags on entities, for example `point`, `sensor`, `discharge`, `air`, `temp` |
| Brick Schema | RDF ontology with classes and relationships, queried with SPARQL |
| ASHRAE Standard 223 | A formal standard for machine-readable semantic models of building systems |

ASHRAE Standard 223 aims to define formal knowledge concepts and a method for applying them to build interoperable, machine-readable semantic frameworks for building automation and control data and other building system information. The BACnet committee worked with Project Haystack and the Brick initiative to combine their tagging and modeling concepts into this effort. [Unverified] Confirm the current publication status, edition and tooling in ASHRAE's documents before basing a project on it. [bacnet](https://bacnet.org/news/first-advisory-public-review)[ashrae](https://www.ashrae.org/news/esociety/ashrae-bacnet-committee-works-with-other-organizations-on-new-standard)

**Example: a small Brick model (Turtle) and query (SPARQL).** Class names follow Brick 1.x conventions and should be checked against the version in use.

```turtle
@prefix brick: <https://brickschema.org/schema/Brick#> .
@prefix bldg:  <urn:example-building#> .

bldg:AHU1         a brick:Air_Handling_Unit ;
                  brick:feeds bldg:VAV_2_14 .
bldg:VAV_2_14     a brick:VAV ;
                  brick:hasPoint bldg:VAV_2_14_ZNT .
bldg:VAV_2_14_ZNT a brick:Zone_Air_Temperature_Sensor .
```

```sparql
PREFIX brick: <https://brickschema.org/schema/Brick#>
SELECT ?vav ?sensor WHERE {
  ?ahu brick:feeds ?vav .
  ?vav a brick:VAV ;
       brick:hasPoint ?sensor .
  ?sensor a brick:Zone_Air_Temperature_Sensor .
}
```

A semantic model lets one analytics rule ("find VAV boxes whose zone temperature stays above setpoint") run across buildings without per-site point mapping.

### Lighting, Security and Life Safety Integration

**Lighting.** DALI-2 and D4i luminaires and sensors can report energy and diagnostics. Group, scene and broadcast commands avoid slow per-device sequences. Emergency lighting has its own testing and regulatory requirements.

**Access control.** OSDP runs on RS-485 between readers and controllers, with an optional encrypted secure channel, and is preferred over legacy Wiegand wiring. Doors must fail in a safe state defined by code (for example fire egress), independent of the network.

**Video.** Cameras use ONVIF and RTSP streaming. **Storage example:** a $4\ \text{Mbit/s}$ stream is $0.5\ \text{MB/s}$, or $43.2\ \text{GB/day}$ per camera. For 100 cameras over 30 days that is $43.2 \times 100 \times 30 = 129.6\ \text{TB}$, with an aggregate stream of $400\ \text{Mbit/s}$. Motion-based recording and lower bitrates change this considerably.

**Fire and life safety.** Fire alarm systems follow codes and are installed as listed, independent systems. A building automation system may monitor them through a gateway, and BACnet reserves its two highest priorities for life safety. Any control of smoke dampers or fan modes during a fire must follow the applicable code and the authority having jurisdiction. Requirements vary by jurisdiction.

### Smart Infrastructure and Campus Scale

| Domain | Technologies | Design point |
| --- | --- | --- |
| EV charging | OCPP over WebSocket, ISO 15118, load management | Charger-to-backend sessions over IP, with local load limits that work when the backend is unreachable |
| Street and outdoor lighting | Luminaire controllers over LoRaWAN, RF mesh or cellular | Low data rate, many nodes, schedule stored locally |
| District energy and metering | M-Bus, DLMS/COSEM, Modbus, OPC UA | Consistent time stamps and meter identity |
| Water and wastewater | SCADA protocols, Modbus, DNP3 | Remote stations with store-and-forward |
| Tunnels and transport hubs | Ventilation and lighting controls, SCADA, video | High availability and safety interlocks |
| Campus integration | Fiber backbone, OPC UA, MQTT, semantic models | Common naming and data platform across buildings |

**Example: OCPP 1.6J message framing.** OCPP-J sends JSON arrays over WebSocket: `[2, id, action, payload]` for a call, `[3, id, payload]` for a result, `[4, id, code, description, details]` for an error. [Unverified] Message fields differ between OCPP versions (for example 2.0.1), so confirm against the version in use.

```json
[2, "19223201", "BootNotification",
  {"chargePointVendor": "ExampleVendor", "chargePointModel": "AC-22"}]
```

```json
[3, "19223201",
  {"status": "Accepted", "currentTime": "2026-10-05T08:00:00.000Z", "interval": 300}]
```

### Network Design

| Practice | Detail |
| --- | --- |
| Separate OT from corporate IT | Dedicated VLANs for BAS, lighting, security video, metering and wireless, with firewalled conduits between them |
| Structured cabling | Switches in riser or floor closets, fiber risers between them, and rings or dual uplinks where availability matters |
| Broadcast control | Keep BACnet/IP broadcast domains small, and use BBMDs deliberately or move to BACnet/SC |
| Addressing | Static or reserved DHCP addresses for controllers, and a documented device-instance numbering plan |
| Time | NTP for controllers and servers so schedules, logs and alarms line up |
| Power | UPS for network closets that serve controllers, with PoE budgets sized for peak load |
| Serial segments | Proper RS-485 termination, biasing, shield grounding at one point, and documented device addresses |
| Wireless | Survey for 2.4 GHz interference, and plan gateways and repeaters before deploying battery sensors |

| Protocol | Transport details |
| --- | --- |
| BACnet/IP | UDP 47808 |
| BACnet/SC | WebSocket over TLS, often TCP 443 or a configured port |
| KNXnet/IP | UDP 3671, multicast 224.0.23.12 |
| Modbus TCP | TCP 502 |
| OPC UA | TCP 4840 (default) |
| MQTT | TCP 1883 (plain), 8883 (TLS) |
| RTSP | TCP/UDP 554 |
| NTP | UDP 123 |
| SNMP | UDP 161/162 |

### Cybersecurity

| Risk | Mitigation |
| --- | --- |
| Unauthenticated protocols (BACnet/IP, Modbus TCP, KNXnet/IP) | Isolate on segmented networks, restrict access by firewall, and use BACnet/SC, KNX Secure, OPC UA security or TLS tunnels where supported |
| Default or shared credentials | Change defaults, use unique accounts, centralize authentication where possible |
| Internet exposure | [Inference] Building controllers exposed to the internet are frequently discovered by scanning services, so avoid direct exposure and use VPN or zero-trust gateways for remote access |
| Vendor and contractor access | Time-limited, logged sessions through a controlled gateway |
| Certificate management | Track expiry, rotate on schedule, and keep controller clocks correct because certificate validity depends on time |
| Firmware and patching | Inventory devices, plan maintenance windows, and prefer signed firmware |
| Physical access | Lock controller cabinets and unused switch ports |
| Segmentation | Apply IEC 62443 zones and conduits between BAS, IT, tenants and public networks |

### Reliability, Availability and Resilience

**Design for independence.** Controllers keep schedules and loops running if the supervisory server or network fails. Define fail-safe positions for valves, dampers and fans, and use sensible relinquish defaults.

**Redundancy options:** BMS server failover, dual hubs for BACnet/SC, ring or dual-uplink network topologies, redundant plant controllers for critical plants, and UPS-backed network closets.

$$A = \frac{MTBF}{MTBF + MTTR}$$

**Example:** server $A = 0.999$, network $A = 0.9995$, controller $A = 0.9998$.

- **Supervision availability** (all three needed to see and command the building): $0.999 \times 0.9995 \times 0.9998 \approx 0.9983$.
- **Control availability** (the controller continues running local loops): about $0.9998$, because the loop does not depend on the server or network.

This difference is the argument for local control and for degraded modes that keep comfort and safety working during supervisory outages.

### Analytics, Fault Detection and KPIs

| Analytics idea | Example rule |
| --- | --- |
| Simultaneous heating and cooling | Heating and cooling valves both open beyond a threshold for a sustained period |
| Stuck or leaking damper | Commanded position and airflow, or mixed-air temperature, do not agree |
| Sensor drift | A sensor disagrees with redundant or model-estimated values |
| Setpoint hunting | Output oscillates with a repeating period |
| Schedule errors | Equipment runs outside occupied hours |

| KPI | Meaning |
| --- | --- |
| Energy use intensity (EUI) | Annual energy per floor area |
| Plant efficiency (COP, kW/ton) | Cooling output per electrical input |
| Comfort | Share of occupied time within a temperature band |
| Air quality | CO₂ and other indoor air measurements |
| Alarm rate | Alarms per day, used to find nuisance alarms |
| Data availability | Share of expected samples received |

**Example:** a 20,000 m² building using $3.0\ \text{GWh/year}$ has $EUI = 3{,}000{,}000 / 20{,}000 = 150\ \text{kWh/(m}^2\text{·year)}$.

### Common Failure Modes and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| MS/TP devices drop or the token is lost | Missing termination or biasing, reflections, duplicate MAC addresses, ground differences | Termination, biasing, device addresses, shield grounding, error counters |
| BACnet/IP devices not discovered across subnets | No BBMD, wrong BDT, blocked UDP 47808 | BBMD configuration, firewall rules, foreign device registration |
| Duplicate device instance | Cloned configurations | Instance numbering plan, Who-Is results |
| Broadcast flooding | Large flat network, misconfigured BBMD loops | Broadcast counts, BBMD topology |
| Modbus reads give nonsense | Wrong baud, parity, register offset or word order | Serial settings, vendor map, test with known values |
| BACnet/SC nodes refuse to connect | Expired or untrusted certificates, clock errors, wrong hub address | Certificate chain and dates, controller time, hub URI |
| KNX line sluggish or errors | Telegram storm, excessive bus load | Telegram monitor, group address design |
| DALI commissioning conflicts | Duplicate addresses, wiring faults | Address assignment, bus voltage |
| Wireless sensors intermittent | 2.4 GHz interference, weak mesh paths | Spectrum survey, gateway placement |
| PoE devices reboot | Switch power budget exceeded | Budget per switch and per port |
| Schedules misfire | Clock drift, daylight-saving handling | NTP status, schedule time zone settings |
| Alarm floods | No deadbands or delays | Alarm limits, delay times, event routing |

### Commissioning Workflow

1. **Design review:** point list, sequences of operation, network drawings, naming standard and semantic tags.
2. **Network and power checks:** cable tests, switch configuration, VLANs, PoE budgets, time sources.
3. **Device configuration:** addresses, device instances, object names, units, schedules, trend logs.
4. **Point-to-point verification:** each sensor reading and each actuator command is verified at the device.
5. **Integration testing:** supervisory reads and writes, COV, alarms, gateways to meters, lighting and security.
6. **Functional performance testing:** sequences under normal, fault, degraded and loss-of-communication conditions.
7. **Security checks:** credentials, certificates, firewall rules, remote access.
8. **Handover:** as-built documentation, backups, training and a plan for seasonal tuning.
9. **Post-occupancy tuning:** review trends and alarms across seasons and adjust.

### Design Checklist

1. Keep control loops in controllers and use the network for setpoints, schedules and monitoring.
2. Treat life safety as a separate, listed system, monitored but not replaced by the BAS.
3. Choose protocols by medium and role, and avoid unnecessary protocol conversions.
4. Use secure data links (BACnet/SC, KNX Secure, OPC UA security, TLS) where the product set supports them.
5. Segment BAS networks from corporate IT and tenant networks, with firewalled conduits.
6. Size serial segments, PoE budgets, broadcast domains and trend storage from calculated numbers.
7. Prefer COV and multi-property reads to constant single-point polling.
8. Define fail-safe states and degraded modes for every actuator and for supervisory loss.
9. Apply a consistent naming scheme and a semantic model from the start.
10. Plan certificate lifetimes, firmware updates and vendor access procedures.
11. Specify and perform functional testing, not only point-to-point checks.
12. Document addresses, device instances, VLANs and recovery steps before handover.

### Emerging Directions

- [Inference] Secure transports such as BACnet/SC are likely to grow as organizations tighten network policy, since they work through enterprise firewalls without broadcast infrastructure.
- [Inference] Semantic standards such as ASHRAE 223, together with Brick and Haystack, may reduce the cost of integrating analytics across buildings.
- [Inference] Single-pair Ethernet may reach more field-level devices over time, though adoption depends on product availability.
- [Speculation] Digital twins and edge analytics could take on more optimization tasks, with local controllers keeping a safe fallback.
- [Inference] Grid-interactive buildings that respond to price or carbon signals increase the importance of demand-response protocols and reliable metering.

### Knowledge Checkpoints

1. **Why should a zone temperature PID loop not depend on the network?** A network or server outage would stop control. Controllers run loops locally and use the network for setpoints and monitoring.
2. **A BACnet analog value has a priority-16 value of 22.0, a priority-8 value of 24.0 and a priority-5 value of 20.0. What is the present value?** $20.0$. Priority 5 is the highest-priority slot that holds a value.
3. **How long does a single Modbus RTU read of 10 registers take at 19,200 baud, 8E1, ignoring device delay and silent intervals?** $33 \text{ bytes} \times 11 \text{ bits} = 363\ \text{bits}$, and $363 / 19200 \approx 18.9\ \text{ms}$.
4. **Why do DALI scenes and groups matter for large rooms?** A forward frame takes about $15.8\ \text{ms}$, so individually commanding 64 devices takes about a second, while a group, scene or broadcast frame reaches many devices at once.
5. **An air stream of $0.8\ \text{m}^3/\text{s}$ is heated by $12\ \text{K}$. How much heat is transferred?** $Q = 1.2 \times 0.8 \times 1.006 \times 12 \approx 11.6\ \text{kW}$.
6. **What problem does BACnet/SC address that BACnet/IP does not?** It adds authenticated, encrypted communication over WebSocket and TLS with certificates, and replaces broadcast-based discovery and BBMD management with hub connections.
7. **If supervision availability is $0.9983$, why can control availability be higher?** Local control does not depend on the server or network, so only the controller and field devices affect it.

**Conclusion**

Building automation and smart infrastructure combine long-lived, multi-vendor systems with low-bandwidth control networks, IP backbones, wireless sensors and cloud analytics. The consistent design method is to keep loops local, separate life safety from comfort and energy control, select protocols by medium and role, secure and segment every link, give data a semantic structure, and commission against defined failure conditions. A building that keeps comfort and safety working during network loss, and that can be understood by analytics without manual point mapping, is the target.

**Related Topics**

- BACnet MS/TP wiring, biasing and troubleshooting
- BACnet/SC hub, node and certificate management
- BBMD design and BACnet routing
- Modbus register mapping and polling optimization
- KNX group address design and KNX Secure
- DALI-2, D4i and emergency lighting
- OSDP, access control architecture and door fail-safe design
- ISO 16484 series and building automation conformance testing
- ASHRAE Guideline 36 sequences of operation
- Brick Schema, Project Haystack and ASHRAE 223 modeling
- Fault detection and diagnostics rule design
- Demand response with OpenADR and IEEE 2030.5
- OCPP and ISO 15118 for EV charging infrastructure
- LoRaWAN and LPWAN design for outdoor and utility sensing
- IEC 62443 zone and conduit design for buildings
- Commissioning standards and functional performance testing