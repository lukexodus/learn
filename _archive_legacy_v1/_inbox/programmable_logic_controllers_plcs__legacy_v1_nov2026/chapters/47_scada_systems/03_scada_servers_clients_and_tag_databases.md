## SCADA Servers, Clients, and Tag Databases


### Introduction and Scope

A Supervisory Control and Data Acquisition (SCADA) system sits above Programmable Logic Controllers (PLCs) and Remote Terminal Units (RTUs). It gathers process data, presents it to operators, raises alarms, archives history, and relays operator commands back to the controllers. Three building blocks make this possible:

- **SCADA servers** acquire, process, store, and distribute data.
- **SCADA clients** present data to humans and accept their commands.
- **Tag databases** define every data point the system knows about, including its source address, data type, scaling, alarm limits, and logging rules.

The PLC executes real-time control. The SCADA layer supervises and does not replace that control. Behavior and terminology differ between vendors (Ignition, WinCC, FactoryTalk View SE, AVEVA, iFIX, and others), so this reference uses vendor-neutral concepts and notes where products commonly differ.

**Key Points**

- Servers own the data. Clients consume it.
- The tag database is the central contract between PLC addresses, operator displays, alarms, and the historian.
- Scan rates, deadbands, and subscription design determine system performance more than raw server hardware does.
- Every tag value should travel with a quality code and a timestamp. A value alone is not enough.
- Redundancy, security zoning, and naming conventions are decided at design time. They are expensive to retrofit.

---

### SCADA System Architecture

A typical SCADA system uses a layered client-server architecture. In the Purdue Enterprise Reference Architecture, the PLC/RTU layer is Level 1, SCADA servers and operator clients sit at Level 2, and the historian, reporting, and Manufacturing Execution System (MES) interfaces sit at Level 3. Business integration is Level 4 and above.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" role="img" aria-label="SCADA client-server architecture">
<title>SCADA Client-Server Architecture (svg_diagram)</title>
<rect width="900" height="560" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">SCADA Client-Server Architecture (svg_diagram)</text>
<rect x="40" y="50" width="820" height="100" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="55" y="72" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a365d">Clients (Operator / Engineering / Remote)</text>
<rect x="55" y="85" width="185" height="50" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="147" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Thick Client</text>
<rect x="255" y="85" width="185" height="50" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="347" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Web / HTML5 Client</text>
<rect x="455" y="85" width="185" height="50" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="547" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Mobile Client</text>
<rect x="655" y="85" width="185" height="50" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="747" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Engineering Station</text>
<line x1="450" y1="152" x2="450" y2="188" stroke="#444444" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="462" y="175" font-family="Arial, sans-serif" font-size="12" fill="#333333">Client-server protocol (TLS recommended)</text>
<rect x="40" y="190" width="820" height="170" rx="8" fill="#eaf7ee" stroke="#2f855a" stroke-width="2" />
<text x="55" y="212" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#22543d">SCADA Server (Primary + Standby Redundant Pair)</text>
<rect x="55" y="225" width="185" height="60" rx="6" fill="#ffffff" stroke="#2f855a" />
<text x="147" y="251" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Data Server</text>
<text x="147" y="269" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(Tag Database)</text>
<rect x="255" y="225" width="185" height="60" rx="6" fill="#ffffff" stroke="#2f855a" />
<text x="347" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Alarm Server</text>
<rect x="455" y="225" width="185" height="60" rx="6" fill="#ffffff" stroke="#2f855a" />
<text x="547" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Historian</text>
<rect x="655" y="225" width="185" height="60" rx="6" fill="#ffffff" stroke="#2f855a" />
<text x="747" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Application / Web Server</text>
<rect x="55" y="297" width="785" height="50" rx="6" fill="#ffffff" stroke="#2f855a" />
<text x="447" y="327" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">I/O Servers: Communication Drivers / OPC UA Client / Protocol Gateways</text>
<line x1="450" y1="362" x2="450" y2="398" stroke="#444444" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="462" y="385" font-family="Arial, sans-serif" font-size="12" fill="#333333">Modbus TCP · EtherNet/IP · S7 · OPC UA · MQTT · DNP3</text>
<rect x="40" y="400" width="820" height="110" rx="8" fill="#fff5e6" stroke="#c05621" stroke-width="2" />
<text x="55" y="422" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#7b341e">Control Layer (PLCs / RTUs)</text>
<rect x="55" y="435" width="185" height="55" rx="6" fill="#ffffff" stroke="#c05621" />
<text x="147" y="467" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">PLC A</text>
<rect x="255" y="435" width="185" height="55" rx="6" fill="#ffffff" stroke="#c05621" />
<text x="347" y="467" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">PLC B</text>
<rect x="455" y="435" width="185" height="55" rx="6" fill="#ffffff" stroke="#c05621" />
<text x="547" y="467" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">RTU / Remote I/O</text>
<rect x="655" y="435" width="185" height="55" rx="6" fill="#ffffff" stroke="#c05621" />
<text x="747" y="467" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Field Devices</text>
<text x="450" y="540" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Tag values flow upward; operator commands and setpoints flow downward</text>
</svg>

---

### SCADA Server Roles

"SCADA server" is a role, not necessarily a single machine. Small systems run every role on one computer. Large systems distribute roles across several machines.

#### I/O Server (Communication Driver Layer)

The I/O server talks to field devices using their native or standard protocols.

- It reads PLC memory, converts raw register data into typed values, and writes commands back.
- It manages connection health, retries, and timeouts.
- It usually exposes device data to the rest of the SCADA system through an internal interface or through OPC.
- It can be a separate process from the main SCADA server, such as an OPC UA server product, a vendor driver service, or a gateway module.

#### Data Server (Real-Time Tag Server)

The data server holds the live, in-memory copy of every tag value and its metadata.

- It applies scaling, deadband, and quality handling.
- It evaluates derived (expression) tags.
- It serves subscribed clients, pushing values when they change.
- It brokers write requests from clients to the I/O layer.

#### Alarm and Event Server

- It evaluates alarm conditions against tag values and limits.
- It tracks alarm state (active, acknowledged, returned to normal, shelved, suppressed).
- It logs alarm and operator events, such as acknowledgements, setpoint changes, and logins, to a database.
- It distributes alarm notifications to clients, annunciators, email, SMS, or pagers.

#### Historian Server

- It records tag values over time using sampling, change-based logging, or both.
- It applies compression (for example, deadband or swinging-door algorithms) to reduce storage.
- It serves trends, reports, and analytics queries.
- Many designs use a dedicated time-series database or a relational database back end.

#### Application, Web, and Reporting Servers

- They host displays for web-based (HTML5) clients.
- They run scheduled scripts, recipe management, batch interfaces, and report generation.
- They provide integration with MES, Enterprise Resource Planning (ERP), and cloud systems through REST, SQL, or message brokers.

#### Engineering and Configuration Server

- It stores project files, tag configuration, display definitions, user and role definitions, and version history.
- It enables controlled change deployment to runtime servers.

**Key Points**

- Keep the I/O server's polling load separate from client-facing load wherever possible.
- Storing alarms and history in a database separate from the real-time data server isolates failures.

---

### Server Deployment Topologies

| Topology | Description | Typical Use | Trade-offs |
| --- | --- | --- | --- |
| Single server | All roles on one machine | Small plants, machine-level SCADA | Simple and cheap, but a single point of failure |
| Distributed servers | Roles split across machines (I/O, alarm, historian, web) | Medium and large plants | Scales better, more components to manage |
| Redundant pair | Primary and standby servers in sync | Critical processes | Higher availability, requires failover design |
| Multi-site hub-and-spoke | Local site SCADA servers feed a central server | Water utilities, pipelines, wind and solar fleets | Local autonomy plus central visibility, needs data-forwarding design |
| Edge plus central/cloud | Edge gateways collect and buffer, central platform aggregates | Distributed assets, Industrial IoT (IIoT) | Resilient to link loss, requires careful tag namespace design |

---

### Communication Drivers and Data Acquisition

#### Data Acquisition Methods

| Method | How It Works | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Cyclic polling | Server requests tag groups at a fixed interval | Simple, predictable | Wastes bandwidth when values are static |
| Subscription (OPC UA) | Client subscribes, server reports only when a monitored item changes | Efficient, supports deadbands | Server must manage subscription state |
| Report by exception (RBE) / unsolicited | Device sends data when a change occurs (for example, DNP3 events) | Very efficient on slow links | Needs device support and event buffering |
| Publish/subscribe (MQTT with Sparkplug B) | Edge nodes publish to a broker, SCADA subscribes | Decoupled, scalable, birth/death state awareness | Requires broker infrastructure and a defined topic namespace |

#### Common Protocols and Drivers

| Protocol | Typical Devices | Notes |
| --- | --- | --- |
| Modbus TCP/RTU | Wide range of PLCs, meters, drives | Register-based with no native tag names or data types. Word and byte order must be configured. |
| EtherNet/IP (CIP) | Allen-Bradley/Rockwell controllers | Supports symbolic tag access by name |
| S7 (S7comm / S7comm-plus) / OPC UA | Siemens S7-300/400/1200/1500 | Access method and security settings vary by CPU family and firmware |
| OPC UA | Many vendors | Platform-independent, secure, with a browseable address space |
| OPC DA (classic) | Legacy systems | Windows DCOM-based and largely replaced by OPC UA |
| DNP3 / IEC 60870-5-104 | RTUs in utilities | Supports timestamped events and unsolicited reporting |
| MQTT / Sparkplug B | Edge gateways, IIoT devices | Defines birth/death certificates and a payload structure |

#### Scan Classes and Polling Groups

Most SCADA platforms let you assign each tag to a scan class (or poll group) with its own interval, for example:

- **Fast (250 ms–500 ms):** motor status, valve positions, critical interlock states
- **Normal (1 s–2 s):** analog process values displayed to operators
- **Slow (5 s–60 s):** temperatures, tank levels, energy totals, diagnostics

**Request Efficiency with Block Reads.** Polling many tags in one request is far more efficient than polling each tag separately. Group contiguous addresses into a few large reads. For Modbus function code 03 (Read Holding Registers), the protocol limits a single request to 125 registers.

$$N_{req} = \left\lceil \frac{N_{reg}}{N_{max}} \right\rceil$$

**Example**

Reading 2,000 contiguous holding registers (1,000 32-bit floats occupy 2,000 registers):

$$N_{req} = \left\lceil \frac{2000}{125} \right\rceil = 16$$

If each request-response round trip takes about 20 ms, one full poll cycle takes roughly $16 \times 20 = 320$ ms. This fits within a 1 s scan class. The estimate ignores device processing variance, which can be larger on slow PLCs [Inference].

#### Update Load Estimation

The worst-case update rate offered by the I/O layer is the sum over scan classes:

$$R = \sum_{i} \frac{N_i}{T_i}$$

where $N_i$ is the number of tags in scan class $i$ and $T_i$ is its interval in seconds.

**Example**

| Scan Class | Tags $N_i$ | Interval $T_i$ | Updates per Second |
| --- | --- | --- | --- |
| Fast | 500 | 0.25 s | 2,000 |
| Normal | 4,500 | 1 s | 4,500 |
| Slow | 5,000 | 5 s | 1,000 |
| **Total** | 10,000 |  | **7,500** |

If deadband filtering suppresses most unchanged values (say 80% [Inference]), the effective downstream rate may fall to roughly 1,500 updates per second.

#### OPC UA Subscription Parameters

An OPC UA client creates a subscription containing monitored items. The main settings are:

- **Publishing interval:** how often the server sends notifications to the client.
- **Sampling interval:** how often the server samples the underlying data source for each monitored item.
- **Queue size:** how many value changes the server buffers per monitored item between publishes.
- **DataChangeFilter:** the trigger condition (status, status and value, or status, value, and timestamp) and an optional deadband (absolute or percent).
- **Keep-alive and lifetime counts:** control how connection loss is detected.

**Sequence: From PLC Value to Operator Display**

```mermaid
sequenceDiagram
    participant PLC
    participant Driver as I/O Driver
    participant TagDB as Tag Database
    participant Alarm as Alarm Engine
    participant Hist as Historian
    participant Client as Operator Client
    Driver->>PLC: Read request (poll or subscription)
    PLC-->>Driver: Raw value
    Driver->>TagDB: Raw value with quality and timestamp
    TagDB->>TagDB: Apply scaling and deadband
    TagDB->>Alarm: Evaluate alarm limits
    TagDB->>Hist: Log value if change or deadband exceeded
    TagDB-->>Client: Push update to subscribed client
    Client->>TagDB: Write setpoint request
    TagDB->>Driver: Forward write
    Driver->>PLC: Write value
    PLC-->>Driver: Acknowledge
```

---

### Server Redundancy and Failover

#### Redundancy Modes

| Mode | Standby State | Failover Behavior | Typical Concern |
| --- | --- | --- | --- |
| Cold | Standby is off or idle, started on demand | Slow takeover, runtime state is rebuilt | Data gap during switchover |
| Warm | Standby is running, partially synchronized | Moderate takeover time | Some state may need refresh |
| Hot | Standby is running and fully synchronized | Fast, near-seamless takeover | Higher cost and complexity |

OPC UA defines its own redundancy support levels (None, Cold, Warm, Hot, Transparent, HotAndMirrored) that a server advertises to clients. Vendor SCADA platforms implement their own redundancy mechanisms that may differ in terminology and behavior.

#### Failover Timing

A simple model for failover time is:

$$T_{failover} = T_{hb} \times N_{miss} + T_{switch}$$

where $T_{hb}$ is the heartbeat interval, $N_{miss}$ is the number of missed heartbeats tolerated before declaring failure, and $T_{switch}$ is the time to promote the standby and reconnect clients.

**Example**

With a 1 s heartbeat, 3 missed beats, and 2 s switchover: $T_{failover} = 1 \times 3 + 2 = 5$ s.

#### Failover Logic

```mermaid
flowchart TD
    A[Primary server active] --> B{Standby receiving heartbeat?}
    B -- Yes --> A
    B -- No, N beats missed --> C{Primary reachable by second path?}
    C -- Yes --> D[Possible network issue, avoid failover and raise alarm]
    C -- No --> E[Standby promotes itself to active]
    E --> F[Clients reconnect to new active server]
    F --> G[Historian forwards buffered data on recovery]
    G --> H[Failed server repaired and rejoins as standby]
    D --> A
```

#### Redundancy Design Considerations

- **Split-brain prevention:** two servers must not both believe they are active. Use a second heartbeat path (for example, a dedicated cross-link or serial link) or a quorum or witness mechanism.
- **Data synchronization:** configuration (tags, displays, users) and runtime state (alarm acknowledgements, shelved alarms) must both stay consistent.
- **PLC connection load:** if both servers poll each PLC, PLC communication load doubles. Some designs let only the active server poll, at the cost of a short data gap on failover.
- **Store-and-forward:** historian data collectors and edge gateways should buffer locally when the server is unreachable and forward data when it returns.
- **Client reconnection:** clients should auto-reconnect to the active server through a virtual address, DNS entry, or a client-side server list.
- **Testing:** failover must be tested under load, including power loss and network partition scenarios.

---

### SCADA Clients

#### Client Types

| Client Type | Description | Typical Use | Considerations |
| --- | --- | --- | --- |
| Thick (fat) client | Installed application on an operator PC | Control room operator stations | Full functionality, requires installation and updates |
| Thin client / terminal session | Display runs on a server, the client shows a remote session (for example, Remote Desktop Services) | Locked-down stations, remote access | Central management, server capacity must be sized |
| Web (HTML5) client | Browser-based display | Remote monitoring, tablets, wide deployment | Zero installation, features can be limited compared to thick clients |
| Mobile client | Phone or tablet app or responsive web display | On-call and field supervisors | Needs strong authentication and often restricted to read-only |
| Engineering/development client | Used to configure tags, displays, and scripts | Engineers and integrators | Should be restricted from production operator networks |

#### How Clients Receive Data

- A client opens a session to the server and opens displays.
- Each display references tags. The client subscribes only to tags on screens currently visible, which reduces server load. Some platforms subscribe to tags on all open screens.
- The server pushes updates when values change. The client does not usually poll the PLC directly.
- Operator actions, such as writing a setpoint or acknowledging an alarm, are sent to the server for validation, permission checks, and forwarding to the I/O layer.

#### Operator Access Control

- **Authentication:** local accounts, directory services (Active Directory/LDAP), or single sign-on.
- **Authorization:** role-based access, where roles map to areas, equipment groups, or tag-level write permissions.
- **Audit:** log each operator write, acknowledgement, and mode change with user name, timestamp, old value, and new value.
- **Electronic signature and reason prompts:** required in regulated industries for critical writes (details depend on the regulation and platform).

#### Client Design Practices That Affect the Tag Layer

- Bind display objects to tags through templates or UDT parameters rather than hard-coding tag paths.
- Avoid heavy scripts that read many tags on a fast timer in the client.
- Prefer server-side calculation for derived values used by many clients.
- Show quality: stale or bad-quality values need a clear visual indicator (for example, a distinct color, a hatch pattern, or a text overlay), not silent display of the last value.
- Limit trend queries over long time ranges to what the historian can serve, using pre-aggregated data where available.

---

### Tag Databases

#### Definition and Role

A tag is a named data point in the SCADA system. It maps a human-readable name to a value source such as a PLC address, an OPC UA node, a calculation, or an internal memory location. The tag database is the collection of all tag definitions. The server keeps it in memory at runtime and persists it in configuration storage.

Every other SCADA function references tags by name:

- Displays bind graphics to tags.
- Alarms attach limits to tags.
- The historian logs selected tags.
- Scripts read and write tags.
- Reports query tag history.

#### Tag Types

| Tag Type | Source of Value | Example |
| --- | --- | --- |
| I/O (device) tag | Read from or written to a PLC/RTU through a driver | `Tank01/Level` mapped to a PLC data block address |
| Memory (internal) tag | Stored only in the SCADA server | Operator-entered setpoint for a report filter |
| Expression / derived tag | Computed from other tags | `Pump01/Flow_Total_m3h = Pump01/FlowA + Pump01/FlowB` |
| Query tag | Value obtained from a database query | Latest batch ID from a SQL table |
| Reference tag | Points to another tag's value | Alias tag in a different folder |
| System tag | Provided by the platform | Server time, driver connection status, client count |
| Document / structured tag (UDT instance) | Group of related member tags | `Motor01` with members `Cmd_Start`, `Sts_Running`, `Speed_PV` |

#### Common Tag Attributes

Attribute names differ between products, but most platforms support the following:

| Attribute | Purpose |
| --- | --- |
| Name and path | Unique identifier within the tag hierarchy |
| Description | Human-readable explanation of the tag |
| Data type | Boolean, integers, floating point, string, date/time |
| Value source / driver | Which connection supplies the value |
| Address / item path | PLC address, symbolic name, or OPC UA node ID |
| Access mode | Read-only, write-only, or read/write |
| Scan class / poll rate | How often the value is acquired |
| Raw range and engineering range | Parameters for linear scaling |
| Engineering units | Display units such as `degC`, `bar`, `m3/h`, `%` |
| Deadband | Minimum change before an update is propagated |
| Alarm configuration | Limits, priority, delays, messages, deadbands |
| History settings | Enable logging, sample mode, historian deadband |
| Security / permissions | Who may read or write the tag |
| Initial value / default | Value used before the first successful read |

#### PLC and SCADA Data Types

| PLC Data Type (IEC 61131-3 style) | Typical SCADA Type | Notes |
| --- | --- | --- |
| BOOL | Boolean | Bit addressing varies by platform |
| SINT / USINT | Int8 / UInt8 | Not all drivers support 8-bit types |
| INT | Int16 | Signed 16-bit |
| UINT / WORD | UInt16 | Check sign handling |
| DINT | Int32 | Two Modbus registers, word order matters |
| REAL | Float4 (32-bit float) | Two registers, byte/word order matters |
| LREAL | Float8 (64-bit float) | Four registers on Modbus |
| STRING | String | Length and encoding are vendor-specific |
| TIME | Int32 (milliseconds) or DateTime | Conversion depends on PLC and driver |

Data type names differ by platform, and mappings can vary by driver and firmware.

#### Modbus Byte and Word Order

Modbus registers are 16 bits. A 32-bit float spans two registers, and devices disagree on word and byte order.

| Order Name | Register 1 Bytes | Register 2 Bytes |
| --- | --- | --- |
| ABCD (big-endian) | A B | C D |
| CDAB (word swap) | C D | A B |
| BADC (byte swap) | B A | D C |
| DCBA (little-endian) | D C | B A |

**Example**

```python
import struct

def regs_to_float(r0: int, r1: int, order: str = "ABCD") -> float:
    """Decode two 16-bit Modbus registers into a 32-bit IEEE-754 float."""
    b = struct.pack(">HH", r0, r1)          # bytes A B C D in register order
    if order == "ABCD":
        data = b
    elif order == "CDAB":
        data = b[2:4] + b[0:2]
    elif order == "BADC":
        data = bytes([b[1], b[0], b[3], b[2]])
    elif order == "DCBA":
        data = b[::-1]
    else:
        raise ValueError("Unknown order")
    return struct.unpack(">f", data)[0]

# 25.5 as float32 is 0x41CC0000
print(regs_to_float(0x41CC, 0x0000, "ABCD"))   # 25.5
print(regs_to_float(0x0000, 0x41CC, "CDAB"))   # 25.5
```

**Output**



```
25.5
25.5
```

#### Quality and Timestamps

Every tag value should carry:

- **Value:** the data itself.
- **Quality:** whether the value can be trusted.
- **Timestamp:** when the value was sampled (source timestamp) or received (server timestamp).

OPC UA encodes quality in a 32-bit StatusCode. The top two bits give the severity:

| Severity Bits | Meaning | Example |
| --- | --- | --- |
| `00` | Good | Normal value |
| `01` | Uncertain | Sensor out of calibration, last usable value |
| `10` | Bad | Communication failure, device failure, configuration error |

Handling guidelines:

- Never let alarm logic treat bad-quality values as valid. Raise a communication or instrument-fault alarm instead.
- Decide, per tag, whether a bad-quality value should freeze the last good value, show a fault indication, or fall back to a substitute value. Document this as a design rule.
- Keep clocks synchronized (NTP, or Precision Time Protocol where sub-millisecond accuracy is required). Without synchronized clocks, event order and trend alignment across PLCs and servers become unreliable.
- SCADA scan times typically cannot resolve fast event sequences. For Sequence of Events (SOE) requirements, timestamp events in the PLC or RTU and transfer the timestamped records to the SCADA system.

#### Scaling and Engineering Units

Analog inputs arrive as raw integers. Linear scaling converts raw counts into engineering units:

$$EU = EU_{lo} + \frac{(Raw - Raw_{lo})\,(EU_{hi} - EU_{lo})}{Raw_{hi} - Raw_{lo}}$$

**Example**

A level transmitter measures 0–5 m on a 4–20 mA loop. The analog input module reports 0–27648 counts for 4–20 mA (a common normalized range on some Siemens analog modules; ranges differ between vendors and module types). For a raw value of 13824:

$$EU = 0 + \frac{(13824 - 0)(5 - 0)}{27648 - 0} = 2.5 \text{ m}$$

```python
def scale_linear(raw, raw_lo, raw_hi, eu_lo, eu_hi, clamp=True):
    """Linearly scale a raw value to engineering units."""
    if raw_hi == raw_lo:
        raise ValueError("raw_hi and raw_lo must differ")
    eu = eu_lo + (raw - raw_lo) * (eu_hi - eu_lo) / (raw_hi - raw_lo)
    if clamp:
        lo, hi = sorted((eu_lo, eu_hi))
        eu = max(lo, min(hi, eu))
    return eu

print(scale_linear(13824, 0, 27648, 0.0, 5.0))   # 2.5
```

**Output**



```
2.5
```

**Where to scale.** There are two common choices, and the design should pick one deliberately:

| Approach | Advantages | Disadvantages |
| --- | --- | --- |
| Scale in the PLC and publish engineering-unit values | One source of truth, PLC logic and SCADA agree, SCADA tag is simple | Requires PLC program discipline |
| Scale in the SCADA tag | Quick to configure, no PLC change | Values can disagree between PLC logic and SCADA, scaling is hidden in two places if PLC also scales |

Most professional guidance prefers scaling in the PLC and exposing engineering-unit values to SCADA. Teams need an agreed convention in either case.

#### Deadband and Exception Reporting

A deadband suppresses updates for small changes (noise). The server propagates a new value only when it differs from the last reported value by more than the deadband:

$$|x_{new} - x_{last}| > D$$

Deadbands may be absolute (in engineering units) or percent of range:

$$D = \frac{p}{100}\,(EU_{hi} - EU_{lo})$$

**Example**

For a 0–100 degC temperature tag with a 0.5 percent deadband, $D = 0.005 \times 100 = 0.5$ degC. A reading moving from 72.0 to 72.3 produces no update. A reading moving from 72.0 to 72.6 does.

Practical guidance:

- Use separate deadbands for display updates, alarm evaluation (to prevent chattering), and historian logging, as the platform allows.
- Do not set deadbands so large that real process movement is hidden.
- Alarm deadbands (hysteresis) matter more than display deadbands, because they decide when an alarm clears.

#### Naming Conventions and Structure

A consistent hierarchical naming scheme makes tags searchable, templatable, and maintainable.



```
Site/Area/Unit/Equipment/Signal
```

Examples:



```
Plant1/Utilities/Boiler02/Pump01/Sts_Running
Plant1/Utilities/Boiler02/Pump01/Speed_PV
Plant1/Utilities/Boiler02/Tank01/Level_PV
```

Guidelines:

- Use ISA-5.1 style instrument tags (for example `LIT-101`, `FIC-210`) where the plant already uses P&ID tag numbers, and keep the SCADA names traceable to them.
- Avoid spaces and special characters that may break scripts, queries, or protocol paths.
- Use consistent suffixes: `_PV` (process value), `_SP` (setpoint), `_CMD`, `_STS`, `_ALM`, `_MODE`.
- Keep names stable. Renaming a tag can break displays, scripts, history continuity, and external integrations.
- Reserve a separate branch for system and diagnostic tags.

#### User-Defined Types (UDTs) and Templates

A UDT (also called a template, object type, or instance type, depending on the platform) defines a reusable structure for equipment such as a motor, valve, or PID loop. The tag database creates one instance per physical device.

Benefits:

- Define alarms, scaling, and history settings once and apply them everywhere.
- Fix a design error once and propagate it to all instances.
- Bind displays to UDT instances with a single parameter.

**Example**

A PLC-side UDT in IEC 61131-3 Structured Text:



```
TYPE UDT_Motor :
STRUCT
    Cmd_Start   : BOOL;   // written by SCADA (pulse), reset by PLC
    Cmd_Stop    : BOOL;   // written by SCADA (pulse), reset by PLC
    Sts_Running : BOOL;   // written by PLC
    Sts_Fault   : BOOL;   // written by PLC
    Mode        : INT;    // 0 = Off, 1 = Manual, 2 = Auto
    Speed_SP    : REAL;   // written by SCADA, validated in PLC
    Speed_PV    : REAL;   // written by PLC
END_STRUCT
END_TYPE
```

The SCADA UDT mirrors the same member names and data types. Instances such as `Motor01` and `Motor02` then map to PLC data block instances with the same member structure. Keeping both sides identical simplifies mapping, bulk import, and troubleshooting.

**Command handling pattern.** To avoid conflicts, define a single writer for each member. Typically SCADA writes `Cmd_*` and `*_SP` members, and the PLC writes `Sts_*` and `*_PV` members. A pulse command pattern has SCADA set `Cmd_Start`, and the PLC logic acts on it and resets it. This avoids stuck commands if communication drops after the write.

#### Watchdog and Heartbeat Tags

Communication health between SCADA and the PLC should be monitored explicitly:

- The PLC increments or toggles a heartbeat tag every second. The SCADA server checks that it keeps changing and raises a communication alarm if it stops.
- SCADA writes its own heartbeat to the PLC. The PLC detects loss of supervision and can move critical equipment to a defined safe state, as required by the process design.
- Driver and connection status system tags supplement these checks.

#### Alarm Configuration in the Tag Database

Typical analog alarm attributes: High-High, High, Low, Low-Low limits, priority, on-delay, off-delay, hysteresis (deadband), message text, and the area used for filtering and routing. Digital tags typically alarm on a state (for example, active when true) with a message and priority.

The ISA-18.2 and IEC 62682 alarm management standards define a lifecycle and state model for alarms. A simplified state machine looks like this:

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> ActiveUnacknowledged: Limit violated
    ActiveUnacknowledged --> ActiveAcknowledged: Operator acknowledges
    ActiveUnacknowledged --> ReturnToNormalUnacknowledged: Value returns to normal
    ActiveAcknowledged --> Normal: Value returns to normal
    ReturnToNormalUnacknowledged --> Normal: Operator acknowledges
    ReturnToNormalUnacknowledged --> ActiveUnacknowledged: Limit violated again
    Normal --> Shelved: Operator shelves
    ActiveUnacknowledged --> Shelved: Operator shelves
    Shelved --> Normal: Unshelve and re-evaluate
```

Alarm design guidance:

- Configure alarms from a documented alarm rationalization, not by adding limits to every tag.
- Use on-delay timers to filter brief spikes and hysteresis to prevent chatter.
- Suppress or shelve alarms by design when equipment is out of service, and track those states.
- Treat bad-quality input as a separate instrument or communication alarm.

#### Historian Configuration in the Tag Database

For each tag to be archived, decide:

- **Logging mode:** periodic (fixed interval), on change (exception), or both.
- **Historian deadband:** the minimum change worth recording.
- **Compression:** the algorithm and tolerance (for example, swinging-door).
- **Retention:** how long to keep raw data and aggregated data.

**Storage Estimation**

$$S = N \times \frac{86400}{T_s} \times B$$

where $N$ is the number of logged tags, $T_s$ is the sampling interval in seconds, and $B$ is the bytes per stored sample.

**Example**

For 10,000 tags logged every 1 s at 16 bytes per sample, with no compression:

$$S = 10000 \times 86400 \times 16 = 13{,}824{,}000{,}000 \text{ bytes} \approx 13.8 \text{ GB per day}$$

Exception-based logging and compression can reduce this substantially, but the reduction depends on process dynamics and settings [Inference]. Real systems also add index and metadata overhead that varies by historian.

#### Tag Import, Export, and Engineering Workflow

Large projects rarely create tags by hand. A typical workflow is:

```mermaid
flowchart LR
    A[I/O list and P&IDs] --> B[PLC tag and UDT design]
    B --> C[PLC address and symbol export]
    C --> D[Tag mapping sheet]
    D --> E[Bulk import into SCADA tag database]
    E --> F[Alarm rationalization]
    F --> G[Historian configuration]
    G --> H[Display binding and testing]
    H --> I[Loop checks and acceptance testing]
```

**Example**

A generic CSV used for bulk tag import (column names are illustrative, and each platform has its own import format):



```
TagPath,DataType,Source,Address,EngUnit,RawLow,RawHigh,EULow,EUHigh,Deadband,ScanClass,AlarmHH,AlarmH,AlarmL,AlarmLL,History
Plant1/Tank01/Level_PV,Float4,PLC1,DB10.DBD0,m,0,27648,0,5,0.01,Normal,4.8,4.5,0.5,0.2,Yes
Plant1/Tank01/Temp_PV,Float4,PLC1,DB10.DBD4,degC,0,27648,0,100,0.5,Slow,95,85,5,2,Yes
Plant1/Pump01/Sts_Running,Boolean,PLC1,DB20.DBX0.0,,,,,,,Fast,,,,,Yes
```

Many platforms also store tags as JSON or XML. The following is an illustrative JSON structure. Property names and values differ across products and versions, so treat it as a pattern and not as a definitive schema for any specific product:

```json
{
  "name": "Level_PV",
  "tagType": "AtomicTag",
  "valueSource": "opc",
  "opcServer": "PLC1_OPCUA",
  "opcItemPath": "ns=3;s=\"DB_Tank01\".\"Level\"",
  "dataType": "Float4",
  "engUnit": "m",
  "engLow": 0,
  "engHigh": 5,
  "deadband": 0.01,
  "historyEnabled": true,
  "alarms": [
    { "name": "High", "mode": "AboveValue", "setpoint": 4.5, "priority": "High" },
    { "name": "Low", "mode": "BelowValue", "setpoint": 0.5, "priority": "Medium" }
  ]
}
```

#### Reading Tags from an OPC UA Server (Client Example)

A Python OPC UA client illustrates how a SCADA client or integration script reads and subscribes to server-side tags. This example uses the open-source `asyncua` library. The server URL and node IDs are placeholders, and the node ID format depends on the server.

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://192.168.1.10:4840"
NODE_ID = 'ns=3;s="DB_Tank01"."Level"'   # placeholder, server-specific

class SubHandler:
    def datachange_notification(self, node, val, data):
        print(f"Data change: {node} -> {val}")

async def main():
    async with Client(url=URL) as client:
        node = client.get_node(NODE_ID)

        # One-off read
        value = await node.read_value()
        print(f"Current value: {value}")

        # Subscription: 500 ms publishing interval
        handler = SubHandler()
        sub = await client.create_subscription(500, handler)
        await sub.subscribe_data_change(node)
        await asyncio.sleep(10)      # run for 10 seconds
        await sub.delete()

asyncio.run(main())
```

**Output** (illustrative)



```
Current value: 2.5
Data change: ns=3;s="DB_Tank01"."Level" -> 2.52
Data change: ns=3;s="DB_Tank01"."Level" -> 2.55
```

Production clients should also configure OPC UA security (message security mode, security policy, application certificates, user authentication) and handle reconnection.

---

### Platform Examples

The terms differ across products. Capabilities and naming also change between versions, so confirm details in current vendor documentation.

| Platform | Server Role | Client Types | Tag Database Concept |
| --- | --- | --- | --- |
| Ignition (Inductive Automation) | Gateway hosts OPC UA, tags, alarms, history, scripting | Designer (engineering), Vision clients, Perspective web sessions | Tag providers containing folders, atomic tags, and UDT instances |
| Siemens WinCC (Professional / Unified) | Runtime server with data manager | Runtime clients, web clients (Unified) | Tags in tag management tied to connections and structure types |
| Rockwell FactoryTalk View SE | HMI server, data servers, alarm services | FactoryTalk View SE clients | Tags from data servers and from HMI server memory tags |
| AVEVA System Platform / InTouch | Application server with object-based model | InTouch clients, web access | Objects and attributes, or tag dictionary in classic InTouch |
| GE iFIX | Process database (PDB) with blocks | iFIX WorkSpace clients | Blocks such as analog input, analog output, digital input, digital output |

---

### Security Considerations

- **Network segmentation:** place SCADA servers in a controlled zone. Use firewalls and a demilitarized zone (DMZ) between control, supervisory, and enterprise networks, following the IEC 62443 zones-and-conduits model.
- **Remote access:** avoid exposing SCADA servers directly. Use VPN or a hardened gateway with multi-factor authentication, or terminal servers in the DMZ.
- **OPC UA security:** prefer `SignAndEncrypt` message security mode with a modern security policy (for example, `Basic256Sha256` or newer), proper certificate management, and a restricted trust list. Avoid security mode `None` outside isolated test networks.
- **Least privilege:** map operator roles to the minimum tags and areas needed. Restrict write permissions to specific tags and users.
- **Write protection:** the PLC should validate setpoints and commands (range checks, interlocks, mode permissives) and must not trust SCADA values blindly.
- **Auditing and monitoring:** keep a tamper-resistant record of configuration changes, logins, and writes, and monitor for unusual write activity.
- **Patching and hardening:** apply patches on a controlled schedule, disable unused services, and use application allow-listing where practical.
- **Backups:** back up tag databases, project files, historian data, and certificates, and test restores.

Security effectiveness depends on correct implementation and ongoing maintenance, so no single control guarantees protection.

---

### Performance, Sizing, and Capacity Planning

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Number of tags | Memory and configuration load | Use UDTs and avoid defining unused tags |
| Scan rates | Network and PLC communication load | Assign slow rates by default, fast rates only where required |
| Number of clients | Server push load and session memory | Use on-demand subscription and web or thin clients where suitable |
| Display complexity | Client CPU and subscription count | Limit tags per display, use templates |
| Scripts and expressions | CPU on server or client | Move heavy logic to the PLC or a dedicated service |
| Historian volume | Disk I/O and storage | Use change-based logging, deadbands, compression, and retention policies |
| Alarm floods | Alarm server and operator overload | Rationalize alarms, apply hysteresis and delays |
| Network quality | Latency and packet loss | Use dedicated VLANs, quality of service (QoS), and managed switches |

Sizing guidance:

- Estimate update load $R$ and historian storage $S$ with the formulas above, then add headroom.
- Test with a realistic simulated load (tags, clients, alarm storms) before commissioning.
- Treat vendor-published capacity figures as upper bounds under specific conditions. Real performance depends on hardware, configuration, and network, so benchmark in your own environment [Unverified].

---

### Commissioning and Testing

1. **Tag audit:** compare the SCADA tag list to the PLC symbol export and the I/O list for name, address, data type, and range.
2. **Communication test:** confirm each driver connection is healthy, check quality codes, and check word and byte order for multi-register values.
3. **Loop checks:** verify each signal end to end from field device to PLC to SCADA display. Force or simulate values at the source and confirm the engineering-unit reading at each stage.
4. **Scaling verification:** test at minimum, midpoint, and maximum values.
5. **Command tests:** verify each write (start, stop, setpoint) reaches the correct PLC address, and that PLC validation logic rejects invalid values.
6. **Alarm tests:** trigger each alarm limit, acknowledge, return to normal, and confirm messages, priorities, and routing.
7. **Historian tests:** confirm values are logged with correct timestamps and that trends match live values.
8. **Failover tests:** disconnect the primary server, network links, and PLC connections, and observe client behavior, alarms, and data continuity.
9. **Security tests:** verify role permissions, audit logging, and that restricted users cannot write protected tags.
10. **Documentation:** record the final tag database, scan classes, and settings for future maintenance.

---

### Troubleshooting

| Symptom | Likely Cause | Suggested Action |
| --- | --- | --- |
| Tag shows bad quality | Driver disconnected, wrong address, device offline | Check connection status, address syntax, network, and PLC mode |
| Value is wrong by a large factor | Incorrect scaling or raw range | Compare raw value and scaling parameters, check module range |
| 32-bit float values look random | Byte or word order mismatch | Try ABCD, CDAB, BADC, and DCBA orders |
| Values update slowly | Scan class too slow, too many tags per poll, or overloaded PLC | Review scan classes, block reads, and PLC communication load |
| Server CPU is high | Heavy scripts, many expression tags, or too many fast subscriptions | Profile scripts and reduce polling or on-change load |
| Alarm chatter | No hysteresis or delay, noisy signal | Add deadband, on-delay, or filter in the PLC |
| Trends have gaps | Historian outage, store-and-forward not enabled, or bad quality periods | Check historian service, buffering configuration, and data quality |
| Clients disconnect on failover | Clients not configured with redundant server address | Configure client server list or virtual address |
| Writes have no effect | Tag is read-only, permission denied, or PLC overwrites the value | Check access mode, user role, and PLC logic ownership of the address |
| Timestamps appear shifted | Clock drift or time zone mismatch | Synchronize clocks (NTP) and verify time zone and UTC handling |

---

### Best Practices

- Design the tag namespace and naming conventions before creating tags.
- Mirror PLC UDTs with SCADA UDTs and keep member names identical.
- Give each tag a single writer to avoid conflicting control.
- Scale in the PLC when possible and document the choice when not.
- Group tags by update need into scan classes, and use block reads for contiguous data.
- Apply deadbands deliberately and distinguish display, alarm, and historian deadbands.
- Show quality visibly on displays, and never ignore bad-quality values in logic.
- Use heartbeat tags in both directions to detect communication loss.
- Rationalize alarms and manage them as a lifecycle, not as an afterthought.
- Plan redundancy, store-and-forward, and failover testing from the start.
- Apply network segmentation, encrypted communication, and least-privilege access.
- Keep tag databases under version control or controlled backups with change records.
- Test with realistic load and failure scenarios before go-live.

**Conclusion**

SCADA servers, clients, and tag databases form the supervisory backbone above PLC control. Servers handle acquisition, processing, alarming, history, and distribution. Clients provide secure operator access across thick, thin, web, and mobile interfaces. The tag database ties these elements together through names, addresses, types, scaling, alarms, and logging rules. Reliable systems come from consistent naming and UDT design, scan classes and deadbands matched to process needs, visible quality handling, tested redundancy, and security that restricts both access and writes.

**Related Topics**

- OPC UA address space modeling and information models
- MQTT and Sparkplug B for IIoT data transport
- Alarm management lifecycle under ISA-18.2 and IEC 62682
- Historian data compression algorithms and time-series storage design
- High Performance HMI and display design principles
- SCADA network architecture and IEC 62443 zones and conduits
- Time synchronization with NTP and Precision Time Protocol
- DNP3 and IEC 60870-5-104 for utility telemetry
- Sequence of Events (SOE) recording and PLC-side timestamping
- Redundant PLC and server architectures
- Edge gateways and store-and-forward data collection
- Recipe management and batch integration with SCADA