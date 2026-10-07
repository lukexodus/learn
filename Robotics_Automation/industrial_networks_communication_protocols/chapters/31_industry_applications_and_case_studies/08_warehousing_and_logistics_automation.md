## Warehousing and Logistics Automation


### Prerequisites

Warehouse automation applies industrial networking to a large, distributed, 24/7 material flow. These building blocks are needed first.

| Prerequisite | One-line refresher | Why it is needed here |
| --- | --- | --- |
| **Client/server messaging** | One party requests, another responds (REST, OPC UA read, Modbus TCP). | Warehouse software layers exchange commands and confirmations this way. |
| **Publish/subscribe messaging** | Producers publish to named topics on a broker, and subscribers receive them (MQTT). | Mobile robot fleets and telemetry commonly use it. |
| **Cyclic vs. acyclic communication** | Cyclic is fixed-period process data. Acyclic is on-demand parameters and diagnostics. | Conveyor I/O is cyclic, while configuration and recipes are acyclic. |
| **Determinism and jitter** | Determinism means a message arrives within a bounded time. Jitter is the variation in that time. | Divert and merge decisions depend on worst-case response, not the average. |
| **PLC scan cycle** | A PLC repeats read inputs, execute logic, write outputs. | Scan time adds to network update time in every reaction-time budget. |
| **Incremental encoder** | A sensor that emits pulses proportional to shaft rotation, used to measure belt position and speed. | Item tracking is built on encoder counts. |
| **VLAN and multicast** | A VLAN is a logically separate Layer 2 network. Multicast sends one stream to many receivers. | Segmentation and multicast control are required for large facilities. |
| **Wireless LAN roaming** | A client moves between access points and re-associates. | Mobile robots roam continuously. |
| **Barcode and RFID identification** | Optical or radio reads that bind a physical item to a digital identity. | Every routing decision starts with an identity read. |
| **Safety black channel** | A safety protocol layer (CIP Safety, PROFIsafe, FSoE) that detects errors on a standard network. | Safety functions share cabling with control traffic. |

**Learning path.** We need encoder-based tracking first because every later concept (diverts, merges, hand-offs) depends on knowing where an item is. We need routing and the warehouse software hierarchy second, because they decide where an item should go. We then add mobile robots and wireless, which bring pub/sub messaging and roaming. Last come integration, safety, security and resilience, which assume all the earlier pieces work.

**Checkpoint:** A sorter reads a barcode 0.5 m before a divert, and the belt moves at 2 m/s. How long does the control system have to decide? The answer is $0.5 / 2 = 0.25\ \text{s}$. If the routing reply takes longer than that in the worst case, the item misses its divert.

### Concrete Example: One Order Through a Fulfillment Center

Follow a customer order for three items in an e-commerce fulfillment center.

1. **Order intake.** The Order Management System (OMS) sends the order to the Warehouse Management System (WMS) by REST/JSON or EDI. Time scale: seconds.
2. **Allocation and release.** The WMS reserves inventory and releases pick tasks to the warehouse execution layer (WES/WCS). Time scale: seconds.
3. **Retrieval.** The WES/WCS sends transport orders to the shuttle AS/RS controller, which fetches totes. Time scale: hundreds of milliseconds for the command, minutes for execution.
4. **Conveyance.** Totes ride a conveyor network. At each merge or divert, a scanner reads the tote barcode, the PLC asks the WCS for a destination, and the PLC latches the encoder count. Time scale: 10–300 ms per decision.
5. **Goods-to-person picking.** A tote arrives at a pick station, a pick-to-light display guides the operator, and the operator confirms each pick. Time scale: human, with sub-second system response.
6. **Packing and labeling.** A pack station weighs and labels the carton, and a carrier label is requested from a shipping service over HTTPS.
7. **Sortation.** A dimension-weight-scan (DWS) tunnel identifies the parcel, and a sorter diverts it to the carrier chute at a computed encoder count.
8. **Outbound.** Mobile robots or tuggers move pallets to dock doors. The WMS sends an Advance Shipping Notice (ASN) and a Transportation Management System (TMS) takes over.

**What the example reveals.** Six different demands share one facility:

- Business messaging (seconds to hours).
- Orchestration and state management (hundreds of milliseconds to seconds).
- Real-time equipment control (milliseconds).
- Wireless mobility (hundreds of milliseconds, with roaming).
- Identification and tracking (every item, every decision point).
- Safety (independent of everything else).

### Domain Overview

| Facility or system type | Primary purpose | Typical automation |
| --- | --- | --- |
| Distribution center | Replenish stores or customers with cases and pallets | Pallet and case conveyors, pallet AS/RS, palletizing, AMRs/AGVs |
| E-commerce fulfillment center | Pick small orders to individual customers | Goods-to-person, shuttles or cube grids, put walls, sorters |
| Cross-dock | Transfer goods between trucks with minimal storage | Sorters, dock automation, dock scheduling |
| Parcel hub | Sort high volumes by destination | High-speed sorters, DWS, induction automation |
| Cold chain facility | Store and move temperature-controlled goods | Freezer-rated equipment, environmental monitoring |
| Manufacturing intralogistics | Feed production lines | AMRs/AGVs, line-side buffers, kitting |

### Core Principles

**Key Points**

- **Layered responsibility.** The WMS decides what to do, the WES/WCS decides how and when, and PLCs execute in real time.
- **Tracking is the foundation.** Identity, location and time must be consistent for every item (tote, carton, pallet).
- **Decisions have deadlines.** A routing answer that arrives late is worse than a safe default answer that arrives on time.
- **Subsystem autonomy.** Each equipment controller must keep running safely when higher layers or the network fail.
- **Wired for fixed, wireless for mobile.** Fixed equipment belongs on cable. Wireless is reserved for devices that must move.
- **Safety is local.** Safety functions must not depend on the warehouse software or the wireless link.
- **Modularity.** Zones, aisles and cells should be independently commissioned, replaced and expanded.

### System Architecture and Software Layers

| Layer | Examples of function | Decision horizon | Typical interfaces |
| --- | --- | --- | --- |
| ERP/OMS/TMS | Orders, purchasing, carrier planning | Minutes to days | REST, SOAP, EDI, message brokers, SFTP |
| WMS | Inventory, locations, receiving, wave and task creation | Seconds to hours | REST, message queues, database interfaces |
| WES | Orchestration across subsystems, workload balancing | Seconds to minutes | REST, message queues, OPC UA |
| WCS | Routing, tracking, equipment commands | 10 ms to seconds | TCP sockets, OPC UA, fieldbus gateways |
| Equipment controllers | Sorter PLC, crane controller, fleet manager, robot controller | Milliseconds to seconds | PROFINET, EtherNet/IP, EtherCAT, MQTT, vendor APIs |
| Field devices | Sensors, drives, scanners, safety I/O | Microseconds to milliseconds | IO-Link, AS-Interface, CANopen, fieldbus |

Terminology and layer boundaries vary by vendor. Some products merge WES and WCS functions, and some WMS products include execution features.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="900" height="520" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Warehouse Automation Layered Architecture (svg_diagram)</text>
<rect x="20" y="36" width="860" height="78" fill="#eef3fb" stroke="#7a8fb3" />
<text x="30" y="52" font-weight="bold" fill="#1d3557">Business Layer - REST / EDI / message broker</text>
<rect x="30" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="110" y="87" text-anchor="middle" fill="#111111">ERP</text>
<rect x="200" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="280" y="87" text-anchor="middle" fill="#111111">OMS</text>
<rect x="370" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="450" y="87" text-anchor="middle" fill="#111111">TMS</text>
<rect x="540" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="620" y="87" text-anchor="middle" fill="#111111">Carrier services</text>
<rect x="710" y="62" width="160" height="42" fill="#ffffff" stroke="#1d3557" />
<text x="790" y="87" text-anchor="middle" fill="#111111">Supplier / customer EDI</text>
<rect x="20" y="130" width="860" height="78" fill="#eef8f0" stroke="#6f9c7a" />
<text x="30" y="146" font-weight="bold" fill="#1b4332">Warehouse Software Layer</text>
<rect x="30" y="156" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="110" y="181" text-anchor="middle" fill="#111111">WMS</text>
<rect x="200" y="156" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="280" y="181" text-anchor="middle" fill="#111111">WES</text>
<rect x="370" y="156" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="450" y="181" text-anchor="middle" fill="#111111">WCS</text>
<rect x="540" y="156" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="620" y="181" text-anchor="middle" fill="#111111">Dashboards / Historian</text>
<rect x="710" y="156" width="160" height="42" fill="#ffffff" stroke="#1b4332" />
<text x="790" y="181" text-anchor="middle" fill="#111111">Emulation / Digital twin</text>
<rect x="20" y="224" width="860" height="32" fill="#fff4e0" stroke="#b9822f" />
<text x="450" y="245" text-anchor="middle" fill="#111111">Redundant industrial Ethernet backbone + enterprise-grade wireless LAN (IEC 62443 zones and conduits)</text>
<rect x="20" y="272" width="860" height="92" fill="#f6eefb" stroke="#8a6aa8" />
<text x="30" y="288" font-weight="bold" fill="#3b2457">Subsystem Controllers</text>
<rect x="30" y="298" width="160" height="56" fill="#ffffff" stroke="#3b2457" />
<text x="110" y="321" text-anchor="middle" fill="#111111">Conveyor / Sorter</text>
<text x="110" y="337" text-anchor="middle" fill="#111111">PLCs</text>
<rect x="200" y="298" width="160" height="56" fill="#ffffff" stroke="#3b2457" />
<text x="280" y="321" text-anchor="middle" fill="#111111">AS/RS, Shuttle,</text>
<text x="280" y="337" text-anchor="middle" fill="#111111">Crane controllers</text>
<rect x="370" y="298" width="160" height="56" fill="#ffffff" stroke="#3b2457" />
<text x="450" y="321" text-anchor="middle" fill="#111111">AMR / AGV</text>
<text x="450" y="337" text-anchor="middle" fill="#111111">Fleet manager</text>
<rect x="540" y="298" width="160" height="56" fill="#ffffff" stroke="#3b2457" />
<text x="620" y="321" text-anchor="middle" fill="#111111">Pick station /</text>
<text x="620" y="337" text-anchor="middle" fill="#111111">Robot cell controllers</text>
<rect x="710" y="298" width="160" height="56" fill="#ffffff" stroke="#3b2457" />
<text x="790" y="321" text-anchor="middle" fill="#111111">Dock / Truck loading</text>
<text x="790" y="337" text-anchor="middle" fill="#111111">controllers</text>
<rect x="20" y="380" width="860" height="124" fill="#fdecec" stroke="#b36a6a" />
<text x="30" y="396" font-weight="bold" fill="#5c1a1a">Field Level</text>
<rect x="30" y="406" width="160" height="88" fill="#ffffff" stroke="#5c1a1a" />
<text x="110" y="430" text-anchor="middle" fill="#111111">Motorized rollers,</text>
<text x="110" y="446" text-anchor="middle" fill="#111111">zone controllers,</text>
<text x="110" y="462" text-anchor="middle" fill="#111111">drives, encoders,</text>
<text x="110" y="478" text-anchor="middle" fill="#111111">photoeyes</text>
<rect x="200" y="406" width="160" height="88" fill="#ffffff" stroke="#5c1a1a" />
<text x="280" y="430" text-anchor="middle" fill="#111111">Barcode / RFID</text>
<text x="280" y="446" text-anchor="middle" fill="#111111">readers, scan tunnels,</text>
<text x="280" y="462" text-anchor="middle" fill="#111111">DWS, cameras</text>
<rect x="370" y="406" width="160" height="88" fill="#ffffff" stroke="#5c1a1a" />
<text x="450" y="430" text-anchor="middle" fill="#111111">Mobile robots</text>
<text x="450" y="446" text-anchor="middle" fill="#111111">(onboard safety lidar,</text>
<text x="450" y="462" text-anchor="middle" fill="#111111">Wi-Fi or private 5G)</text>
<rect x="540" y="406" width="160" height="88" fill="#ffffff" stroke="#5c1a1a" />
<text x="620" y="430" text-anchor="middle" fill="#111111">Safety I/O</text>
<text x="620" y="446" text-anchor="middle" fill="#111111">(light curtains, E-stops,</text>
<text x="620" y="462" text-anchor="middle" fill="#111111">door interlocks)</text>
<text x="620" y="478" text-anchor="middle" fill="#111111">PROFIsafe / CIP Safety / FSoE</text>
<rect x="710" y="406" width="160" height="88" fill="#ffffff" stroke="#5c1a1a" />
<text x="790" y="430" text-anchor="middle" fill="#111111">Pick-to-light,</text>
<text x="790" y="446" text-anchor="middle" fill="#111111">put-to-light,</text>
<text x="790" y="462" text-anchor="middle" fill="#111111">operator terminals</text>
<line x1="450" y1="114" x2="450" y2="130" stroke="#444444" stroke-width="2" />
<line x1="450" y1="208" x2="450" y2="224" stroke="#444444" stroke-width="2" />
<line x1="450" y1="256" x2="450" y2="272" stroke="#444444" stroke-width="2" />
<line x1="450" y1="364" x2="450" y2="380" stroke="#444444" stroke-width="2" />
</svg>

### Timing Classes and Protocol Selection

| Timing class | Typical requirement | Typical function | Candidate technologies |
| --- | --- | --- | --- |
| Hard real-time motion | Cycle about 0.25–4 ms | Crane, shuttle and robot axes | EtherCAT, PROFINET IRT, CIP Motion, SERCOS III, POWERLINK |
| Fast I/O and tracking | About 1–20 ms | Photoeyes, roller drives, divert actuators | PROFINET RT, EtherNet/IP, EtherCAT, Modbus TCP, CANopen, AS-Interface, IO-Link |
| Safety | Budgeted per risk assessment | E-stops, guards, light curtains | PROFIsafe, CIP Safety, FSoE |
| Identification events | About 10–200 ms | Scanner to PLC/WCS reads | TCP/IP ASCII, EtherNet/IP, PROFINET, OPC UA |
| Routing decisions | About 20–500 ms | PLC to WCS destination request | TCP sockets, OPC UA, REST (non-critical paths only) |
| Mobile robot dispatch and status | About 100 ms–1 s | Orders, state, instant actions | MQTT/JSON, REST, WebSocket over Wi-Fi or private 5G |
| WMS/WES orchestration | About 0.1–10 s | Task release, confirmations | REST, message queues |
| Business exchange | Seconds to hours | ASN, orders, inventory | EDI, REST, SFTP, EPCIS |

[Unverified] The figures in this table are typical engineering ranges, not guaranteed values. Actual values vary by vendor hardware, topology and configuration, so verify against device datasheets and the project specification.

### Facility Network Design

#### Environmental and Physical Constraints

| Constraint | Consequence |
| --- | --- |
| Large footprint (hundreds of meters) | Twisted-pair Ethernet channels are limited to 100 m, so use distributed switch cabinets linked by fiber. |
| Freezer or cold areas (can be well below 0 °C) | Choose cables, connectors and enclosures rated for the temperature. |
| Moving parts (cranes, shuttles, rotating sorters) | Use energy chains with flex-rated cable, or contactless data links (vendor-specific). |
| Electrical noise (drives, motor power supplies) | Use shielded cable, proper grounding and separation from power cabling. |
| Distributed 24 V DC for roller conveyors | Plan voltage drop, protection and power-network segmentation. |
| Power over Ethernet for scanners, cameras, access points | Size switch power budgets and use UPS-backed supply where required. |

#### Topology Options

| Topology | Use | Redundancy mechanism | Note |
| --- | --- | --- | --- |
| Line | Within an equipment module | None | One break splits the segment. |
| Ring of switches | Plant backbone and conveyor zones | MRP (IEC 62439-2), DLR (ODVA), RSTP (IEEE 802.1D/802.1Q) | RSTP generally recovers more slowly than MRP or DLR. |
| Star | Cabinet to remote I/O | Optional dual-homing | Simplifies diagnostics. |
| Parallel redundancy | Critical zero-recovery links | PRP/HSR (IEC 62439-3) | Duplicates frames at the cost of cabling. |

[Unverified] MRP recovery time depends on the configured profile and device support, commonly in the tens to hundreds of milliseconds. Verify with the specific switches and ring size.

#### Example VLAN Plan

| VLAN | Purpose | Example subnet (illustrative) |
| --- | --- | --- |
| 10 | Real-time I/O and controllers | 10.10.10.0/24 |
| 20 | Safety I/O (if separated) | 10.10.20.0/24 |
| 30 | Scanners and identification | 10.10.30.0/24 |
| 40 | Vision and cameras | 10.10.40.0/24 |
| 50 | Supervisory (WCS, SCADA, HMI) | 10.10.50.0/24 |
| 60 | Robot fleet servers and brokers | 10.10.60.0/24 |
| 70 | Wireless robots and handhelds (separate SSIDs) | 10.10.70.0/24 |
| 80 | DMZ and remote access | 10.10.80.0/24 |
| 99 | Network management | 10.10.99.0/24 |

#### Ports and Identifiers for Troubleshooting

| Protocol | Transport |
| --- | --- |
| PROFINET RT/IRT | EtherType `0x8892` (Layer 2) |
| EtherCAT | EtherType `0x88A4` (Layer 2) |
| PTP (IEEE 1588) | UDP 319/320, or EtherType `0x88F7` (Layer 2) |
| EtherNet/IP explicit | TCP 44818 |
| EtherNet/IP implicit I/O | UDP 2222 |
| Modbus TCP | TCP 502 |
| OPC UA binary | TCP 4840 (default) |
| MQTT | TCP 1883 (plain), 8883 (TLS) |
| AMQP | TCP 5672 (plain), 5671 (TLS) |
| HTTPS | TCP 443 |
| NTP | UDP 123 |
| SNMP | UDP 161/162 |

**Multicast control.** EtherNet/IP implicit I/O and some camera streams use multicast. Enable IGMP snooping with a querier on each VLAN that carries multicast. Without it, multicast floods every port.

**Time synchronization.** Use NTP across servers and controllers so logs and events from different layers can be ordered. Use PTP where motion or sorter timestamps need sub-millisecond agreement.

### Conveyors and Sortation

#### Control Architectures

| Architecture | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Centralized PLC with remote I/O | One PLC reads all zone I/O over a fieldbus | Simple logic ownership | Large scan loads and single point of failure |
| Distributed zone controllers | Each zone has its own controller that coordinates with neighbors | Scalable, resilient to central failure | More devices to configure and diagnose |
| Hybrid | Local zone logic with a supervisory PLC | Balanced | Needs clear responsibility boundaries |

#### Tracking Methods

| Method | Principle | Weakness |
| --- | --- | --- |
| Encoder tracking | Item position equals latched count at the scan plus counts since then | Slip and encoder error accumulate |
| Zone tracking | Photoeye block/clear sequences move an item record from zone to zone | Items touching or stacking confuse the records |
| License-plate tracking | A tracking record keyed by tote or carton ID follows the item through every decision point | Depends on a successful identity read |

Item identity must be associated with a physical event. The standard technique is to latch the encoder count at the read event, so network and processing latency do not corrupt the position.

#### Decision Points: Destination Request Flow

At every merge or divert:

1. A scanner reads the item identity.
2. The PLC asks the WCS for a destination (a **destination request**).
3. The WCS answers within a time budget.
4. The PLC schedules the divert at a future encoder count.
5. If the answer is late, missing or the read failed, the PLC applies a safe default (for example, recirculation) and raises an exception.

#### Sorter Types

| Sorter | Divert principle | Timing consideration |
| --- | --- | --- |
| Tilt-tray | Tray tilts at the chute | Chute position tied to tray tracking |
| Cross-belt | Small belt on each carrier moves the item sideways | Per-carrier control and synchronization |
| Sliding-shoe | Shoes push items diagonally off the belt | Shoe actuation timed to item position |
| Pop-up wheel or roller | Wheels rise and deflect the item | Short actuation window and precise timing |

#### Worked Calculations

**Sorter throughput.**

$$\text{items/h} = \frac{3600 \cdot v}{p} \cdot \eta$$

where $v$ is belt speed (m/s), $p$ is item pitch including gap (m), and $\eta$ is utilization efficiency.

**Example:** $v = 2.0\ \text{m/s}$, $p = 0.6\ \text{m}$, $\eta = 0.85$:

$$\frac{3600 \times 2.0}{0.6} \times 0.85 = 12{,}000 \times 0.85 = 10{,}200\ \text{items/h}$$

**Minimum scan-to-decision distance.** The destination must be known before the item reaches the decision point:

$$d_{min} = v \cdot t_{resp,max}$$

**Example:** $v = 2.0\ \text{m/s}$ and a worst-case response (scan, network, WCS, PLC) of $0.3\ \text{s}$ gives $d_{min} = 0.6\ \text{m}$. A scanner placed closer than that to the divert causes late-reply items to take the default route.

**Divert lead in encoder counts.** A divert actuator takes time to physically act, so the command must be issued early:

$$N_{lead} = \frac{v \cdot t_{act}}{r}$$

where $t_{act}$ is actuator delay and $r$ is the encoder resolution in mm per count.

**Example:** $v = 2000\ \text{mm/s}$, $t_{act} = 0.040\ \text{s}$, $r = 0.5\ \text{mm/count}$:

$$N_{lead} = \frac{2000 \times 0.040}{0.5} = 160\ \text{counts}$$

#### Example: WCS Destination-Request Handler (Python)

The telegram format is illustrative. Real sorter and scanner interfaces define their own framing, fields and handshakes.

```python
import asyncio

STX, ETX = b"\x02", b"\x03"
SEP = "|"
DEFAULT_DEST = "RECIRC"        # fail-safe: send the item around the loop again
RESPONSE_BUDGET_S = 0.250      # worst-case time the PLC can wait for a reply

# Stand-in for the routing lookup. Real systems query a database or service.
ROUTES = {"00306141419999999995": "CHUTE_12", "TOTE000123": "PACK_STATION_3"}

async def lookup_destination(barcode: str) -> str:
    await asyncio.sleep(0.01)  # simulates a query to a routing service
    return ROUTES.get(barcode, DEFAULT_DEST)

def parse_frame(frame: bytes):
    # Illustrative telegram: STX "REQ|<scanner_id>|<barcode>" ETX
    parts = frame.decode("ascii", errors="replace").split(SEP)
    if len(parts) == 3 and parts[0] == "REQ":
        return parts[1], parts[2]
    return None

async def handle_client(reader, writer):
    try:
        while True:
            raw = await reader.readuntil(ETX)          # waits for a complete frame
            parsed = parse_frame(raw.lstrip(STX).rstrip(ETX))
            if parsed is None:
                continue                               # a real system would log malformed frames
            scanner_id, barcode = parsed
            if barcode in ("", "NOREAD"):
                dest = DEFAULT_DEST
            else:
                try:
                    dest = await asyncio.wait_for(lookup_destination(barcode), RESPONSE_BUDGET_S)
                except asyncio.TimeoutError:
                    dest = DEFAULT_DEST
            reply = f"DST{SEP}{scanner_id}{SEP}{barcode}{SEP}{dest}".encode("ascii")
            writer.write(STX + reply + ETX)
            await writer.drain()
    except (asyncio.IncompleteReadError, ConnectionResetError):
        pass
    finally:
        writer.close()

async def main():
    server = await asyncio.start_server(handle_client, "0.0.0.0", 9100)
    async with server:
        await server.serve_forever()

asyncio.run(main())
```

**Output** (example exchange; control characters omitted)

```text
-> REQ|SCN-04|TOTE000123
<- DST|SCN-04|TOTE000123|PACK_STATION_3
-> REQ|SCN-04|NOREAD
<- DST|SCN-04|NOREAD|RECIRC
```

#### Example: Accumulation Zone Logic (IEC 61131-3 Structured Text)

This is a simplified singulation-release zone. Real designs add product length handling, minimum gaps, ramp control and neighbor-handshake timing, and behavior varies by runtime.

```iecst
FUNCTION_BLOCK FB_AccumZone
VAR_INPUT
    Enable          : BOOL;   // zone healthy and in automatic mode
    PE_Here         : BOOL;   // photoeye at the downstream end of this zone (TRUE = product present)
    DownstreamClear : BOOL;   // next zone is empty or ready to receive
    UpstreamRunning : BOOL;   // upstream zone is delivering product into this zone
END_VAR
VAR_OUTPUT
    RunRoller       : BOOL;   // command to the motorized roller
    Jam             : BOOL;   // product present while running for too long
END_VAR
VAR
    tFilter  : TON;           // photoeye debounce
    tRunOn   : TOF;           // keeps the roller running briefly after the request ends
    tJam     : TON;
    occupied : BOOL;
    wantRun  : BOOL;
END_VAR

tFilter(IN := PE_Here, PT := T#30MS);
occupied := tFilter.Q;

// Release a held product when downstream can accept it.
// Receive a product when upstream is delivering one into an empty zone.
wantRun := Enable AND ((occupied AND DownstreamClear)
                       OR (NOT occupied AND UpstreamRunning));

tRunOn(IN := wantRun, PT := T#400MS);
RunRoller := Enable AND tRunOn.Q;

tJam(IN := RunRoller AND occupied, PT := T#8S);
Jam := tJam.Q;
END_FUNCTION_BLOCK
```

### Storage Systems

| System | Description | Communication notes |
| --- | --- | --- |
| Unit-load crane AS/RS | Crane runs in an aisle and handles pallets | Crane PLC with drives, positioning sensors and safety; WCS sends transport orders |
| Mini-load / tote crane | Crane for totes or cartons | Similar to unit-load cranes at smaller scale |
| Multi-level shuttle | Shuttle per level with vertical lifts | High cyclic traffic inside the system, order messages from WCS |
| Vertical lift module / carousel | Enclosed storage with an access opening | Typically a PLC with a station interface |
| Cube / grid storage robots | Robots drive on a grid above stacked bins | [Unverified] Radio protocols between robots and controller are commonly vendor-specific. |

**Layer responsibility.** The WMS chooses storage locations and inventory. The WCS issues a transport order (source, destination, load ID). The crane or shuttle controller plans motion, positions precisely and confirms completion.

**Positioning and data links.** Cranes use absolute encoders, laser distance meters or barcode-position readers, connected by fieldbus. [Unverified] Optical data links and slotted waveguides are used on some crane and shuttle installations to carry data between moving and fixed parts, with availability depending on the vendor.

**Single-command cycle time (simplified model).** Using the mid-aisle, mid-height location as the representative case, and ignoring acceleration:

$$t_{travel} = \max\left(\frac{x}{v_x}, \frac{y}{v_y}\right), \qquad t_{cycle} = 2\,t_{travel} + t_{handling}$$

**Example:** aisle length $60\ \text{m}$, rack height $20\ \text{m}$, $v_x = 3\ \text{m/s}$, $v_y = 1\ \text{m/s}$, handling (load and unload) $12\ \text{s}$. The representative location is $x = 30\ \text{m}$, $y = 10\ \text{m}$:

$$t_{travel} = \max(10, 10) = 10\ \text{s}, \quad t_{cycle} = 20 + 12 = 32\ \text{s}$$



$$\frac{3600}{32} \approx 112\ \text{cycles/h}$$

[Inference] Real systems differ because acceleration, dual-command cycles and slot distribution change the result. Treat this as a first-pass estimate.

### Mobile Robots (AGV and AMR)

| Type | Navigation | Typical use |
| --- | --- | --- |
| AGV | Fixed guidance (magnetic tape, wire, reflectors) or laser triangulation | Predictable, repetitive routes |
| AMR | Mapping and localization with onboard sensors | Flexible routes, mixed traffic |
| Autonomous forklift | Pallet-handling vehicles with onboard navigation | Pallet moves and dock loading |
| Tugger / cart mover | Pulls or carries carts | Line-side supply |

#### Software Roles

- **Fleet manager:** mission assignment, traffic management, charging, map management.
- **Onboard controller:** localization, local planning, obstacle handling, safety.
- **Infrastructure integration:** doors, elevators, conveyors, chargers, dock stations.
- **Interface to the WES/WCS:** transport orders and status.

#### Interoperability Standards

VDA 5050 2.0.0 was published in February 2022 and added a factsheet through which a vehicle declares its required and optional parameters to the control system in advance. One vendor article reports that version 3.0 was published in March 2026. [Unverified] Confirm the current version and message schema in the official VDA/VDMA repository before implementing, because field names and behavior can differ between versions. [powerprogress](https://www.powerprogress.com/news/vda-5050-2.0.0-for-agvs-is-launched/8018127.article)[bluebotics](https://bluebotics.com/blog/vda-5050-explained-agv-communication-standard)

- **VDA 5050 transport:** JSON messages over MQTT, using topics of the form `interfaceName/majorVersion/manufacturer/serialNumber/topic`. In 2.0.0 the topics are `order`, `instantActions`, `state`, `visualization`, `connection` and `factsheet`.
- [Unverified] The MassRobotics AMR Interoperability Standard is an open specification using JSON messages over WebSocket for robot identity and status reporting. Confirm the current version and scope with MassRobotics.
- **Open-RMF** is an open-source, ROS 2-based framework for coordinating robots from multiple vendors.
- Many vendors also expose their own REST or WebSocket APIs.

**Example: simplified VDA 5050 state message** (2.0.0-style, illustrative; consult the specification for mandatory fields)

```json
{
  "headerId": 8421,
  "timestamp": "2026-10-05T08:30:01.250Z",
  "version": "2.0.0",
  "manufacturer": "ExampleRobotics",
  "serialNumber": "AMR-017",
  "orderId": "ORD-20261005-0042",
  "orderUpdateId": 0,
  "lastNodeId": "PICKUP_STATION_A",
  "lastNodeSequenceId": 0,
  "driving": true,
  "operatingMode": "AUTOMATIC",
  "nodeStates": [
    { "nodeId": "DROP_STATION_B", "sequenceId": 2, "released": true }
  ],
  "edgeStates": [
    { "edgeId": "E1", "sequenceId": 1, "released": true }
  ],
  "actionStates": [
    { "actionId": "a2", "actionStatus": "WAITING" }
  ],
  "agvPosition": {
    "x": 20.1, "y": 9.4, "theta": 1.57,
    "mapId": "warehouse1", "positionInitialized": true
  },
  "batteryState": { "batteryCharge": 76.0, "charging": false },
  "errors": [],
  "safetyState": { "eStop": "NONE", "fieldViolation": false }
}
```

#### Wireless Design

| Concern | Practice |
| --- | --- |
| Coverage and capacity | Run an RF survey and plan access-point density for the robot count and traffic. Repeat the survey after racking layout changes. |
| Roaming | Use fast roaming features: IEEE 802.11r (fast transition), 802.11k (neighbor reports), 802.11v (BSS transition management). Verify client support. |
| Band | Prefer 5 GHz or 6 GHz where supported to avoid 2.4 GHz congestion. |
| Interference | Metal racking causes multipath and shadowing. Dynamic channel changes (for example after radar detection on DFS channels) can interrupt links. |
| Security | Prefer WPA2/WPA3-Enterprise with 802.1X and certificate-based authentication over shared passwords. |
| QoS | Use wireless QoS (WMM) to prioritize robot traffic where the infrastructure supports it. |
| Alternative radio | [Inference] Private 5G is used in some facilities, based on industry trends rather than a single verifiable benchmark. |

#### Worked Calculations

**Fleet sizing.**

$$N = \frac{\lambda \cdot T_c}{3600 \cdot A}$$

where $\lambda$ is tasks per hour, $T_c$ is the average cycle time per task in seconds (loaded travel, empty return, hand-offs), and $A$ is the fraction of time robots are available for tasks (excluding charging and faults).

**Example:** $\lambda = 600\ \text{tasks/h}$, $T_c = 240\ \text{s}$, $A = 0.85$:

$$N = \frac{600 \times 240}{3600 \times 0.85} = \frac{40}{0.85} \approx 47.06 \Rightarrow 48\ \text{robots}$$

This ignores congestion, which usually requires additional margin or simulation.

**Stopping distance (for sizing protective fields).**

$$s = v \cdot t_r + \frac{v^2}{2a}$$

**Example:** $v = 1.5\ \text{m/s}$, $t_r = 0.3\ \text{s}$, $a = 0.5\ \text{m/s}^2$:

$$s = 1.5 \times 0.3 + \frac{1.5^2}{2 \times 0.5} = 0.45 + 2.25 = 2.70\ \text{m}$$

The real protective field must be set from the vehicle's measured stopping performance and the applicable standard, with tolerances.

**State-message bandwidth.** Assuming a $2\ \text{KB}$ state message at $1\ \text{Hz}$ for $100$ robots:

$$100 \times 2048 \times 8 = 1{,}638{,}400\ \text{bit/s} \approx 1.6\ \text{Mbit/s}$$

The message size and rate are assumptions. Real values depend on the order length and the vendor's update rate.

**Link outage distance.** A robot travelling at $1.5\ \text{m/s}$ during a $1\ \text{s}$ wireless outage moves $1.5\ \text{m}$ without fleet-manager updates. Robots therefore need local autonomy and defined behavior on link loss.

#### Conveyor-to-Robot Hand-off

A robot and a fixed conveyor must agree on who owns the load at each moment. A common handshake (signal names vary by vendor):

| Step | Signal | Driven by |
| --- | --- | --- |
| 1 | Robot arrived at station | Robot or fleet manager |
| 2 | Station ready to receive or release | Station PLC |
| 3 | Transfer request | Robot |
| 4 | Transfer active (rollers running) | Station PLC and robot |
| 5 | Load present or cleared confirmed by sensor | Station PLC |
| 6 | Transfer complete | Robot and station PLC |
| 7 | Robot departs | Robot |

Each step needs a timeout and a defined fault state so a lost signal does not leave a load half-transferred.

### Goods-to-Person, Pick and Put Systems

**Goods-to-person (GTP)** stations bring inventory totes to a stationary operator or robot instead of sending the picker through the aisles. A **put wall** (put-to-light) lets an operator place items into order slots indicated by lights.

| Component | Function | Typical interface |
| --- | --- | --- |
| Station port and tote buffer | Presents totes to the picker | PLC and conveyor control |
| Pick-to-light / put-to-light | Indicates quantity and location | Ethernet or serial bus, often vendor-specific |
| Scanner and display | Confirms the item and shows task data | TCP or fieldbus to the WCS/WES |
| Robotic pick cell | Picks items with a robot and vision | Robot controller, vision over Ethernet, WES API |

**Event messages between station and WES (illustrative):**

| Event | Direction | Meaning |
| --- | --- | --- |
| Tote arrived | Station to WES | The tote is at the pick port |
| Pick task | WES to station | Item, quantity and target slot |
| Pick confirm | Station to WES | The quantity was picked |
| Short pick | Station to WES | The tote had less than required |
| Tote release | Station to WES | The station is done with the tote |

**Buffer sizing (Little's Law).**

$$L = \lambda \cdot W$$

**Example:** 10 stations, each consuming one tote every $12\ \text{s}$, so $\lambda = 10/12 \approx 0.833\ \text{totes/s}$. To ride through a $60\ \text{s}$ retrieval disruption:

$$L = 0.833 \times 60 \approx 50\ \text{totes}$$

### Identification and Tracking

| Technology | Standard / format | Notes |
| --- | --- | --- |
| Linear barcode | Code 128, GS1-128 | Laser or camera readers |
| 2D code | GS1 DataMatrix, QR | Camera-based readers, higher data density |
| HF RFID | ISO/IEC 15693 | Short range, tote-level |
| UHF RFID | EPC Gen2 (ISO/IEC 18000-63) | Pallet-level, portal reads |
| Dimension-weight-scan (DWS) | Combined dimensioning, weighing and scanning | Parcel and carton processing |
| Indoor positioning | UWB, BLE | Locating vehicles, people or assets |

**Integration of readers.** Readers commonly send data by raw TCP/IP ASCII, EtherNet/IP, PROFINET or OPC UA. OPC UA defines a companion specification for auto-identification devices (OPC 30140, confirm the number in the OPC Foundation catalog).

**Identification keys (GS1).** GTIN identifies a product type, GLN identifies a location or party, and SSCC (Serial Shipping Container Code) is an 18-digit identifier for a logistics unit such as a pallet or carton. SSCC appears as Application Identifier `00` in a GS1-128 barcode.

**SSCC check digit.** The GS1 check digit uses weights of 3 and 1 alternating from the rightmost payload digit:

$$C = \left(10 - \left(\sum_i w_i d_i \bmod 10\right)\right) \bmod 10$$

**Example:** payload `30614141999999999` (extension digit, company prefix, serial reference; 17 digits).

- Digits at odd positions (weight 3): $3, 6, 4, 4, 9, 9, 9, 9, 9$, sum $62$, times 3 is $186$.
- Digits at even positions (weight 1): $0, 1, 1, 1, 9, 9, 9, 9$, sum $39$.
- Total $225$, $225 \bmod 10 = 5$, so $C = (10 - 5) \bmod 10 = 5$.

```python
def gs1_check_digit(payload: str) -> int:
    """GS1 mod-10 check digit: weights 3,1,3,1... from the rightmost payload digit."""
    total = sum(int(d) * (3 if i % 2 == 0 else 1)
                for i, d in enumerate(reversed(payload)))
    return (10 - total % 10) % 10

payload = "30614141999999999"
print(payload + str(gs1_check_digit(payload)))
```

**Output**

```text
306141419999999995
```

**Read-quality metrics.** The first-read rate (share of items read on the first attempt) and no-read rate directly drive recirculation and manual handling. Track them per scanner.

**Event data.** GS1 EPCIS records supply-chain events (what, where, when, why). [Unverified] Version 2.0 added JSON/JSON-LD bindings and REST-style interfaces, so confirm details against the current GS1 documentation.

### Dock, Yard and Transport Integration

| Message family | Purpose | Examples |
| --- | --- | --- |
| X12 | North American EDI | 850 Purchase Order, 856 Advance Ship Notice, 940 Warehouse Shipping Order, 945 Warehouse Shipping Advice, 943/944 Stock Transfer advices, 846 Inventory Advice |
| UN/EDIFACT | International EDI | ORDERS, DESADV (despatch advice), RECADV (receiving advice), INVRPT (inventory report) |
| REST/JSON | Carrier and shipping services | Label creation, rate lookup, tracking |
| MQTT/REST | Telematics and sensors | Vehicle position, trailer temperature |

**Dock and yard automation.** Typical functions are dock door scheduling, trailer check-in with license-plate or RFID recognition, automated trailer loading and unloading, and dock-door status through PLC signals. Cold chain monitoring uses temperature and humidity sensors reporting by BLE, LoRaWAN or Wi-Fi to an MQTT or REST gateway.

### Integration Patterns and Messaging

**Common WMS-to-WES/WCS integrations:**

| Style | Notes |
| --- | --- |
| REST/JSON | Simple request/response, good for commands and queries |
| Message queue (AMQP, Kafka, JMS) | Decouples producers and consumers, buffers during outages |
| TCP sockets with fixed-length telegrams | Legacy but still common for equipment |
| Database or file interfaces | Legacy, higher latency |

**Reliability patterns:**

- **Acknowledgment and timeout.** Every command needs an explicit accept or reject and a timeout.
- **Idempotency.** A retried command must not create a duplicate action. Use unique order and message IDs.
- **Sequence numbers.** Detect lost or reordered messages.
- **Reconciliation.** Periodically compare inventory and tracking state between layers to correct drift.
- **Store and forward.** Buffer messages when a link is down and replay in order afterward.

**Example: transport order and confirmation (illustrative)**

```json
{
  "messageId": "7c1f-0001",
  "type": "TRANSPORT_ORDER",
  "orderId": "TO-20261005-1187",
  "loadId": "TOTE000123",
  "source": "ASRS-A/AISLE-03/L12/X045",
  "destination": "GTP-PORT-07",
  "priority": 5,
  "createdAt": "2026-10-05T08:30:00Z"
}
```

```json
{
  "messageId": "7c1f-0002",
  "type": "TRANSPORT_CONFIRM",
  "orderId": "TO-20261005-1187",
  "loadId": "TOTE000123",
  "status": "COMPLETED",
  "location": "GTP-PORT-07",
  "completedAt": "2026-10-05T08:31:42Z"
}
```

**Order lifecycle across layers**

```mermaid
sequenceDiagram
    participant OMS
    participant WMS
    participant WES as WES and WCS
    participant PLC as Equipment PLC
    participant SCN as Scanner
    OMS->>WMS: Customer order
    WMS->>WES: Release pick tasks
    WES->>PLC: Transport order with tote ID and destination
    PLC-->>WES: Accepted
    SCN->>PLC: Tote barcode read
    PLC->>WES: Destination request with tote ID and scanner ID
    alt Reply within time window
        WES-->>PLC: Destination
        PLC->>PLC: Latch encoder count and queue divert
    else Timeout or no-read
        PLC->>PLC: Apply default route and recirculate
        PLC->>WES: Exception event
    end
    PLC->>WES: Arrival confirmation
    WES->>WMS: Task complete
    WMS->>OMS: Order status
```

**Transport order states (representative model)**

```mermaid
stateDiagram-v2
    [*] --> Created
    Created --> Released : Validated
    Released --> Assigned : Resource allocated
    Assigned --> InProgress : Equipment accepted
    InProgress --> Completed : Destination confirmed
    InProgress --> Failed : Fault or timeout
    Failed --> Released : Retry
    Failed --> Cancelled : Operator cancels
    Created --> Cancelled : Cancel
    Released --> Cancelled : Cancel
    Assigned --> Cancelled : Cancel
    Completed --> [*]
    Cancelled --> [*]
```

State names and transitions vary by product. The principle is that every order has exactly one state, and every transition is caused by an acknowledged event.

### Safety

| Hazard area | Typical protective measure |
| --- | --- |
| AS/RS aisles | Fenced aisle access with interlocked doors, safe mode switching for maintenance |
| Conveyor nip points and transfers | Guards, pull-cords, E-stops |
| Pallet in/out stations | Light curtains with muting |
| Robot cells | Fencing or protective fields, safety-rated stop |
| Shared AMR zones | Onboard safety laser scanners, speed limits, zone management |

**Safety communication.** Safety functions run over CIP Safety (EtherNet/IP), PROFIsafe (PROFINET) or FSoE (EtherCAT) on the standard network, or through hard-wired safety relays. The black channel detects corruption, loss, delay, repetition and misrouting.

**Representative standards** (verify current editions and regional variants): ISO 12100 (risk assessment), ISO 13849-1 and IEC 62061 (functional safety of controls), ISO 13855 (positioning of safeguards), EN 619 (continuous handling equipment), EN 528 (rail-dependent storage and retrieval equipment), ISO 3691-4 and ANSI/RIA R15.08 (driverless trucks and mobile robots), ISO 10218 (industrial robots).

**Wireless is not a safety channel for vehicle protection.** Onboard scanners and emergency stops act locally. Wireless links carry missions and status, and the vehicle must reach a safe state on link loss.

### Cybersecurity and Segmentation

The IEC 62443 model groups assets into **zones** and controls traffic between them through **conduits**.

| Practice | Warehouse application |
| --- | --- |
| Segment by function | Separate VLANs for control, safety, scanners, vision, supervisory, robots, wireless |
| DMZ | Place historian, remote-access gateways and integration servers between enterprise and operations networks |
| Vendor remote access | Use a gateway with authenticated, logged, time-limited sessions instead of open VPN into the control network |
| Secure protocols | Use OPC UA security modes (sign and encrypt) and MQTT over TLS with client certificates |
| Wireless | Use 802.1X with certificates for robots and handhelds, and separate SSIDs and VLANs per device class |
| Hardening | Disable unused ports, change default credentials, back up controller and server configurations |
| Availability planning | Treat the WMS, WCS and broker as critical assets, and define degraded modes for their loss |

### Reliability, Availability and Degraded Modes

$$A = \frac{MTBF}{MTBF + MTTR}$$

**Example:** $MTBF = 2000\ \text{h}$, $MTTR = 4\ \text{h}$:

$$A = \frac{2000}{2004} \approx 0.998$$

**Series chain.** If a flow needs all subsystems to work, multiply their availabilities. A sorter ($0.995$), induction ($0.99$) and WCS ($0.999$):

$$A_{total} = 0.995 \times 0.99 \times 0.999 \approx 0.984$$

**Parallel redundancy.** Two independent units each with $A = 0.99$:

$$A = 1 - (1 - 0.99)^2 = 0.9999$$

**Degraded modes to define explicitly:**

| Failure | Defined behavior |
| --- | --- |
| WMS unavailable | WCS continues tasks already released and queues confirmations |
| WCS unavailable | PLCs apply default routing (for example recirculate or divert to manual lanes) |
| Scanner failure | Route to a manual-read lane or use backup scanners |
| Network ring break | Ring protocol restores connectivity, and alarms report the topology change |
| Wireless loss | Robots stop or hold safely by configuration, and fleet manager marks them as unreachable |
| Power loss | UPS for controllers, switches and servers, with controlled shutdown |

### Monitoring and KPIs

| KPI | Meaning |
| --- | --- |
| Throughput | Units, cases or lines processed per hour |
| Order cycle time | Time from order release to shipment-ready |
| Pick accuracy | Share of picks without errors |
| First-read rate | Share of items identified on the first read |
| Recirculation rate | Share of items sent around again |
| Jam rate | Jams per operating hour or per item |
| System availability | Operating time as a fraction of scheduled time |
| Network health | Packet loss, latency, ring topology changes, roaming events, port errors |

Collect network and equipment data by SNMP, syslog, OPC UA or MQTT, and keep timestamps synchronized.

### Common Failure Modes and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Items missed at diverts | Scanner too close to the divert, late reply, encoder slip | Compare minimum distance with worst-case response time, check encoder and belt slip |
| High recirculation | Low first-read rate or late routing replies | Review scanner alignment and lighting, WCS response times |
| Duplicate or lost tasks | Missing idempotency or acknowledgments | Review message IDs, retries and logs |
| Intermittent device drops on a ring | Cable or connector degradation, topology changes | Switch event logs, port error counters |
| Robots stop when roaming | Slow handover, weak coverage, channel changes | Site survey, fast roaming settings, access-point logs |
| Whole network slows | Multicast flooding or large image traffic | IGMP snooping and querier, VLAN separation for vision |
| Inventory mismatch between layers | Lost confirmations or manual interventions | Reconciliation reports, message sequence gaps |
| Safety trip without visible cause | Safety watchdog timeout from network disturbance | Safety diagnostic buffer, cabling, network load |

### Commissioning and Testing Workflow

1. **Network verification:** test links, label ports, verify ring closure and VLANs.
2. **Device configuration:** assign names and addresses, load device description files (GSD, EDS, ESI).
3. **I/O checkout:** test every sensor and actuator individually.
4. **Safety validation:** test each safety function and record measured stopping times.
5. **Subsystem testing:** conveyors, sorters, cranes, robots and stations each run standalone.
6. **Emulation:** test WMS/WES/WCS logic against emulated equipment before site integration.
7. **Integration testing:** run real items through full routes, including failure and default-route cases.
8. **Load and endurance testing:** run at target throughput, then inject failures (server restart, link break, scanner outage).
9. **Handover:** document IP plans, VLANs, message specifications, degraded modes and recovery procedures.

### Emerging Directions

- [Inference] Wider adoption of open interoperability standards for mobile robots (VDA 5050 and similar) is likely, based on current industry activity.
- [Inference] Private 5G may see more use for robot connectivity in large sites, though results depend on site, spectrum and device support.
- [Speculation] Digital twins and simulation may become standard for validating routing and fleet behavior before go-live.
- [Inference] Time-Sensitive Networking and OPC UA PubSub may reduce reliance on proprietary real-time networks over time.

### Design Checklist

1. Classify each function by timing class (motion, tracking, safety, routing, dispatch, business).
2. Place scanners at least $v \cdot t_{resp,max}$ upstream of each decision point, with margin.
3. Define a safe default for every late, missing or failed decision.
4. Keep safety functions local and independent of wireless and warehouse software.
5. Use fiber between distant cabinets and plan for the cable length limit of twisted pair.
6. Enable IGMP snooping with a querier wherever multicast is used.
7. Use idempotent, acknowledged messages with unique IDs between software layers.
8. Plan wireless with a survey, fast roaming and certificate-based authentication.
9. Size fleets, buffers and bandwidth with explicit assumptions, and add margin for congestion.
10. Define and test degraded modes for every critical dependency.
11. Segment the network into IEC 62443 zones and control remote access.
12. Document IP plans, VLANs, message formats and recovery procedures before commissioning.

### Knowledge Checkpoints

1. **A scanner sits before a divert. Belt speed is 1.5 m/s and the worst-case routing response is 400 ms. What is the minimum scan-to-divert distance?** $d_{min} = 1.5 \times 0.4 = 0.6\ \text{m}$.
2. **How many encoder counts of lead are needed for $v = 2.5\ \text{m/s}$, $t_{act} = 60\ \text{ms}$, $r = 0.5\ \text{mm/count}$?** $N = \frac{2500 \times 0.060}{0.5} = 300$ counts.
3. **How many robots are needed for 300 tasks/h, a 300 s cycle and 90% availability?** $N = \frac{300 \times 300}{3600 \times 0.9} \approx 27.8$, so 28 robots, before congestion margin.
4. **A sorter ($0.99$), induction ($0.995$) and WCS ($0.998$) are all required for flow. What is the combined availability?** $0.99 \times 0.995 \times 0.998 \approx 0.983$.
5. **Why should vehicle protection not depend on the wireless link?** Wireless links have variable latency and can drop. Onboard safety scanners and emergency stops act locally, so the vehicle reaches a safe state regardless of the link.
6. **Why does the PLC latch the encoder count at the barcode read instead of using a timer?** The latch captures position at the physical event, which removes network and processing latency from the position calculation.

**Conclusion**

Warehousing and logistics automation combines business messaging, orchestration software, real-time equipment control, wireless mobility, identification and safety in one distributed system. The consistent design method is to assign each function to a layer and timing class, give every decision a deadline and a safe default, track items with encoder-latched position and reliable identification, and keep safety local. Cables serve fixed equipment and wireless serves mobile equipment, with segmented networks, acknowledged idempotent messaging and tested degraded modes underneath.

**Related Topics**

- Conveyor zone control with CANopen, AS-Interface and IO-Link
- Sorter tracking and encoder-based divert algorithms
- AS/RS crane control and shuttle system communication
- VDA 5050 message flows, factsheets and instant actions
- MassRobotics interoperability and Open-RMF fleet coordination
- Enterprise Wi-Fi design, roaming and RF surveys for robots
- Private 5G for intralogistics
- OPC UA for auto-identification devices and machinery
- GS1 identifiers, SSCC and EPCIS event capture
- EDI message mapping (X12 and EDIFACT) for warehouse flows
- Functional safety for AMRs, cranes and robot cells (ISO 3691-4, ISO 13849-1)
- IEC 62443 zone and conduit design for logistics sites
- Warehouse emulation and digital twin commissioning
- Slotting, wave planning and warehouse KPI analytics