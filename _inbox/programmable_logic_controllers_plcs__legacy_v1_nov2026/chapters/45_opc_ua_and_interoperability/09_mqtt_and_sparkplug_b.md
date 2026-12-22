## MQTT and Sparkplug B


### Introduction and Scope

Message Queuing Telemetry Transport (MQTT) is a lightweight publish/subscribe protocol that runs over TCP. Sparkplug B is an open specification that sits on top of MQTT and defines a fixed topic namespace, a binary payload format, and a state-management model for industrial devices. Together they let Programmable Logic Controllers (PLCs), edge gateways, Supervisory Control and Data Acquisition (SCADA) hosts, historians, and enterprise systems share data without point-to-point polling.

This reference covers:

- MQTT fundamentals: topics, Quality of Service (QoS), retained messages, Last Will and Testament (LWT), sessions, and keep-alive.
- Message cost and timing, including worked bandwidth calculations.
- Plain MQTT for PLCs and where it falls short.
- Sparkplug B: namespace, message types, Protocol Buffers payload, data types, aliases, templates, and the birth/death lifecycle.
- Mapping PLC tags and User-Defined Types (UDTs) to Sparkplug metrics.
- Working Python examples for an edge node and a host application.
- Integration with OPC UA, brokers, redundancy, and security.
- Commissioning, troubleshooting, and best practices.

Specification versions, broker features, and PLC firmware support change over time. Verify details against the current MQTT and Sparkplug documents and the vendor manuals for your products.

**Key Points**

- MQTT decouples publishers from subscribers through a broker, so producers and consumers do not need to know about each other.
- Plain MQTT defines transport only. It does not define topic structure, payload format, data types, or device state, and Sparkplug B fills those gaps.
- Sparkplug B uses report by exception: after an initial birth message that declares every metric, only changed values are published.
- Sequence numbers (`seq`) and birth/death sequence numbers (`bdSeq`) let a host detect lost messages and stale death messages.
- Most Sparkplug traffic runs at QoS 0, so integrity relies on sequence checking and the rebirth mechanism, not on broker acknowledgements.
- Commands (`NCMD`, `DCMD`) are writes into the control system, so they need strict access control and PLC-side validation.
- MQTT and Sparkplug carry data. They do not replace safety functions or deterministic control networks.

---

### Why MQTT for Industrial Data

#### Polling versus Publish/Subscribe

| Aspect | Client/Server Polling (Modbus TCP, OPC UA reads) | Publish/Subscribe (MQTT) |
| --- | --- | --- |
| Connections | Each consumer connects to each data source | Each participant connects only to the broker |
| Scaling with consumers | Source load grows with the number of clients | Source publishes once, the broker fans out |
| Data movement | Consumer asks, source answers | Source publishes when data changes |
| Firewall direction | Consumer opens inbound connections to the plant | Edge opens outbound connections to the broker |
| Discovery | Browse or configuration | Wildcard subscription, plus Sparkplug birth messages |
| Coupling | Tight (addresses, sessions) | Loose (topics) |

#### Where Each Technology Fits

| Technology | Model | Strengths | Typical Weakness |
| --- | --- | --- | --- |
| Modbus TCP | Register polling | Simple, universal | No data types or names, no events |
| OPC UA client/server | Rich address space, browse, read, write, subscribe | Semantics, security, information models | Session per client, more complex on small devices |
| OPC UA PubSub over MQTT | Publisher/subscriber with OPC UA data model | Standard OPC UA semantics over a broker | Less common in the field, tooling varies |
| Plain MQTT | Topics plus arbitrary payload | Very light, widely supported | Every project invents its own payload and state rules |
| MQTT with Sparkplug B | Fixed namespace, protobuf payload, state model | Interoperable plug-and-play between vendors | Flat metric model, protobuf encoding effort on small devices |

---

### MQTT Fundamentals

#### Architecture

An MQTT system has three roles:

- **Broker (server):** accepts connections, authenticates clients, routes messages to matching subscribers, and stores session state and retained messages.
- **Publisher:** a client that sends messages to a topic.
- **Subscriber:** a client that registers topic filters and receives matching messages.

One client can publish and subscribe at the same time. A PLC acting as a Sparkplug edge node does both: it publishes data and subscribes to commands.

#### Standards and Versions

| Version | Status | Notable Features |
| --- | --- | --- |
| MQTT 3.1.1 | OASIS standard, also ISO/IEC 20922 | Clean session, QoS 0/1/2, retained messages, LWT, keep-alive |
| MQTT 5.0 | OASIS standard | Reason codes on acknowledgements, user properties, session expiry, message expiry, shared subscriptions, topic aliases, request/response support, enhanced authentication |

Sparkplug is written around MQTT 3.1.1 semantics. MQTT 5.0 can be used where the Sparkplug session rules (clean start, no session persistence, Will behavior) are respected. Confirm support in the chosen client libraries and broker.

#### Control Packets

| Packet | Direction | Purpose |
| --- | --- | --- |
| CONNECT / CONNACK | Client to broker, broker to client | Open the session, carry credentials, keep-alive, and the Will message |
| PUBLISH | Both | Carry a message on a topic |
| PUBACK | Both | Acknowledge a QoS 1 publish |
| PUBREC / PUBREL / PUBCOMP | Both | The QoS 2 handshake |
| SUBSCRIBE / SUBACK | Client to broker, broker to client | Register topic filters |
| UNSUBSCRIBE / UNSUBACK | Client to broker, broker to client | Remove filters |
| PINGREQ / PINGRESP | Client to broker, broker to client | Keep-alive when idle |
| DISCONNECT | Client to broker (and broker to client in MQTT 5) | Orderly close |
| AUTH | Both (MQTT 5) | Extended authentication exchange |

Typical TCP ports are 1883 (plain) and 8883 (TLS). Broker defaults vary.

#### Topics and Wildcards

A topic is a UTF-8 string with levels separated by `/`, for example `plant1/line3/filler/temperature`. Topics are case-sensitive.

| Wildcard | Meaning | Example Filter | Matches |
| --- | --- | --- | --- |
| `+` | Exactly one level | `plant1/+/filler` | `plant1/line3/filler` |
| `#` | Zero or more trailing levels (must be last) | `plant1/#` | Everything under `plant1` |

Publishers use concrete topics only. Wildcards are valid only in subscription filters. Topics beginning with `$` (for example `$SYS`) are reserved for broker-specific use, and `$share` introduces shared subscriptions in MQTT 5.

#### Quality of Service

QoS applies separately on each hop (publisher to broker, and broker to subscriber). The delivered QoS is the lower of the published QoS and the subscription's granted QoS.

| QoS | Name | Packets per Hop | Guarantee | Duplicates | Typical Use |
| --- | --- | --- | --- | --- | --- |
| 0 | At most once | 1 | None | No | Frequent telemetry where a newer value supersedes an old one |
| 1 | At least once | 2 | Delivered one or more times | Possible | Events, Will messages |
| 2 | Exactly once | 4 | Exactly one delivery per hop | No | Rare, costs more round trips |

#### Retained Messages

The broker stores the last retained message per topic and delivers it immediately to new subscribers. Retained messages are useful for status topics (Sparkplug uses a retained host `STATE` topic). They are not appropriate for time-series data, because a late subscriber would receive an old value as if it were current.

#### Last Will and Testament

A client registers a Will (topic, payload, QoS, retain flag) inside CONNECT. The broker publishes it if the client disconnects without sending DISCONNECT (network loss, crash, keep-alive timeout). A clean DISCONNECT discards the Will in MQTT 3.1.1. Sparkplug depends on the Will to announce an edge node's death.

#### Sessions and Keep-Alive

- **Clean session (3.1.1) / clean start (5.0):** when true, the broker discards any previous session state for the client identifier.
- **Client identifier:** must be unique per connection. If a second client connects with the same identifier, the broker disconnects the first, which can cause a reconnect loop.
- **Keep-alive:** the client promises to send some packet within the interval. The broker may close the connection if nothing arrives within 1.5 times the interval.

---

### Message Cost and Timing

#### PUBLISH Packet Size

For MQTT 3.1.1, the size of a PUBLISH packet is:

$$S_{pub} = 1 + L_{rl} + 2 + L_{topic} + L_{id} + L_{payload}$$

where $L_{rl}$ is the size of the Remaining Length field (1 to 4 bytes), $L_{topic}$ is the topic length in bytes, $L_{id}$ is 2 for QoS 1 and 2 (packet identifier) and 0 for QoS 0, and $L_{payload}$ is the payload length. MQTT 5.0 adds at least one byte for the property length.

**Example**

A QoS 0 publish to a 33-byte topic with a 33-byte payload has a remaining length of $2 + 33 + 33 = 68$ bytes, which fits in a 1-byte length field, so $S_{pub} = 1 + 1 + 68 = 70$ bytes. TCP/IP adds at least 40 bytes of headers per segment, and Transport Layer Security (TLS) adds record overhead, so small messages are dominated by overhead.

#### Failure Detection Time

The broker can take up to 1.5 times the keep-alive interval to notice a silent client:

$$T_{detect,max} \approx 1.5\,T_{ka}$$

**Example**

With $T_{ka} = 30$ s, a dead edge node may go undetected for up to 45 s, after which the broker publishes the Will. Shorter intervals detect faults faster but add traffic and can cause false disconnects on lossy links such as cellular. A longer interval is often used on such links [Inference: the right value depends on the link and the process tolerance].

#### QoS Packet Cost

Each QoS level multiplies control packets: QoS 0 uses 1 packet per hop, QoS 1 uses 2, and QoS 2 uses 4. Over two hops (publisher to broker to subscriber), QoS 1 therefore costs 4 packets per message and QoS 2 costs 8.

---

### Plain MQTT with PLCs

#### Typical Pattern

A PLC (or gateway) publishes tag values as JSON, CSV, or raw text to topics chosen by the project, and subscribes to topics for setpoints or commands.



```
Topic:   plant1/line3/filler01/temperature
Payload: {"ts":"2026-11-15T13:14:15.250Z","v":72.4,"q":"good","u":"degC"}
```

Typical project decisions:

- **Topic hierarchy:** often modeled on the ISA-95 equipment hierarchy (enterprise, site, area, line, cell). Whether this is called a Unified Namespace (UNS) depends on the architecture, and the term describes a design pattern, not a standard.
- **Payload schema:** value, timestamp (UTC), quality, and engineering unit.
- **Publish policy:** on change with a deadband, plus a periodic refresh.
- **Retained messages:** sometimes used for "last known value" topics.

#### Limitations of Plain MQTT

| Gap | Consequence |
| --- | --- |
| No standard payload | Every consumer needs a custom parser per vendor or project |
| No data type information | Numbers, booleans, and strings are ambiguous without a schema |
| No device state | A consumer cannot tell "value unchanged" from "device dead" without custom heartbeats |
| No birth certificate | A late subscriber cannot discover available tags unless values are retained |
| No standard command model | Writes are project-specific |

Sparkplug B addresses these gaps.

#### Publish-on-Change Logic in a PLC

The function block below decides when a value should be published. It combines a deadband, a minimum interval (rate limit), and a maximum interval (refresh). The actual MQTT or Sparkplug call is made by a library or gateway function that the caller invokes when `Publish` is true.



```
FUNCTION_BLOCK FB_PublishOnChange
VAR_INPUT
    Value       : REAL;
    Deadband    : REAL := 0.5;
    MinInterval : TIME := T#1s;      // rate limit
    MaxInterval : TIME := T#60s;     // refresh even if unchanged
END_VAR
VAR_OUTPUT
    Publish     : BOOL;
END_VAR
VAR
    lastSent    : REAL;
    first       : BOOL := TRUE;
    sent        : BOOL;
    tMin        : TON;
    tMax        : TON;
END_VAR

tMin(IN := NOT sent, PT := MinInterval);   // timers restart one scan after a publish
tMax(IN := NOT sent, PT := MaxInterval);
Publish := FALSE;
sent    := FALSE;

IF first THEN
    Publish := TRUE;                       // always send the first value
ELSIF (tMin.Q AND ABS(Value - lastSent) >= Deadband) OR tMax.Q THEN
    Publish := TRUE;
END_IF;

IF Publish THEN
    lastSent := Value;
    first    := FALSE;
    sent     := TRUE;
END_IF;
END_FUNCTION_BLOCK
```

#### PLC Implementation Considerations

- MQTT communication is asynchronous. Run it in a communication task or through vendor function blocks that do not block the control scan.
- TLS and protobuf encoding use CPU and memory. Small controllers may lack native support, and an edge gateway is often used instead.
- Handle connection loss explicitly: reconnect with back-off, keep a bounded buffer, and never let a stale value look current.
- Keep the control program independent of the MQTT link. The PLC must keep controlling when the broker is unreachable.

---

### Sparkplug B Overview

#### What Sparkplug Adds

| Element | Sparkplug Definition |
| --- | --- |
| Topic namespace | `spBv1.0/group_id/message_type/edge_node_id[/device_id]` |
| Payload | Protocol Buffers (protobuf) encoding with typed metrics, timestamps, aliases, properties, templates, and datasets |
| State management | Birth and death certificates, sequence numbers, rebirth requests, and host application state |
| Commands | Standard command messages and Node Control metrics |
| Data semantics | Defined data types and a report-by-exception model |

Sparkplug 3.0 is maintained by the Eclipse Foundation and has also been published as ISO/IEC 20237:2023 [verify the current edition]. An Eclipse Sparkplug Technology Compatibility Kit (TCK) exists for checking implementations. Earlier versions (for example 2.2) differ in details such as the format of the host `STATE` message, so confirm which version each product implements.

#### Terminology

| Term | Meaning |
| --- | --- |
| MQTT Server / Broker | The MQTT broker that routes all messages |
| Edge Node | An MQTT client that connects to the broker, owns a set of metrics, and publishes births, data, and deaths. A PLC, gateway, or RTU can be an edge node. |
| Device | A logical or physical data source behind an edge node (for example a drive, meter, or I/O module). A device has no MQTT connection of its own. |
| Host Application | A consumer such as a SCADA system, historian, or MES. A Primary Host Application is the one an edge node treats as authoritative for state. |
| Group | A logical grouping of edge nodes (for example a site or area), used in the topic namespace |
| Metric | A named, typed data point with a value and timestamp |
| Birth Certificate | The message that declares all metrics when an edge node or device comes online |
| Death Certificate | The message that declares an edge node or device offline |

#### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" aria-label="MQTT and Sparkplug B architecture">
<title>MQTT and Sparkplug B Architecture (svg_diagram)</title>
<rect width="900" height="470" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">MQTT and Sparkplug B Architecture (svg_diagram)</text>
<text x="145" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#7b341e">Edge Nodes and Devices</text>
<text x="755" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#22543d">Host Applications</text>
<rect x="30" y="80" width="230" height="80" rx="8" fill="#fff5e6" stroke="#c05621" stroke-width="2" />
<text x="145" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">PLC with MQTT client</text>
<text x="145" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(Edge Node)</text>
<rect x="30" y="190" width="230" height="80" rx="8" fill="#fff5e6" stroke="#c05621" stroke-width="2" />
<text x="145" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">Edge gateway</text>
<text x="145" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(Edge Node, OPC UA or Modbus in)</text>
<rect x="30" y="300" width="230" height="80" rx="8" fill="#fff5e6" stroke="#c05621" stroke-width="2" />
<text x="145" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">RTU or remote I/O</text>
<text x="145" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(Edge Node with Devices)</text>
<rect x="340" y="130" width="220" height="210" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="450" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a365d">MQTT Broker</text>
<text x="450" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(single or clustered)</text>
<text x="450" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Routes topics, holds</text>
<text x="450" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">retained STATE messages</text>
<text x="450" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">TLS, authentication, ACLs</text>
<text x="450" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Sparkplug aware: optional</text>
<rect x="640" y="80" width="230" height="80" rx="8" fill="#eaf7ee" stroke="#2f855a" stroke-width="2" />
<text x="755" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">SCADA / HMI</text>
<text x="755" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(Primary Host Application)</text>
<rect x="640" y="190" width="230" height="80" rx="8" fill="#eaf7ee" stroke="#2f855a" stroke-width="2" />
<text x="755" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">Historian</text>
<text x="755" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(time-series or SQL database)</text>
<rect x="640" y="300" width="230" height="80" rx="8" fill="#eaf7ee" stroke="#2f855a" stroke-width="2" />
<text x="755" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">MES, analytics, cloud</text>
<text x="755" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(through bridge or gateway)</text>
<line x1="262" y1="120" x2="338" y2="175" stroke="#444444" stroke-width="2" marker-start="url(#ar)" marker-end="url(#ar)" />
<line x1="262" y1="230" x2="338" y2="230" stroke="#444444" stroke-width="2" marker-start="url(#ar)" marker-end="url(#ar)" />
<line x1="262" y1="340" x2="338" y2="290" stroke="#444444" stroke-width="2" marker-start="url(#ar)" marker-end="url(#ar)" />
<line x1="562" y1="175" x2="638" y2="120" stroke="#444444" stroke-width="2" marker-start="url(#ar)" marker-end="url(#ar)" />
<line x1="562" y1="230" x2="638" y2="230" stroke="#444444" stroke-width="2" marker-start="url(#ar)" marker-end="url(#ar)" />
<line x1="562" y1="290" x2="638" y2="340" stroke="#444444" stroke-width="2" marker-start="url(#ar)" marker-end="url(#ar)" />
<text x="450" y="415" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Edge to broker: NBIRTH, DBIRTH, NDATA, DDATA, DDEATH, and NDEATH (sent as the Will message).</text>
<text x="450" y="435" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Broker to edge: NCMD and DCMD commands, plus the Primary Host STATE topic.</text>
<text x="450" y="455" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Hosts subscribe to the spBv1.0 namespace and publish commands and their own STATE.</text>
</svg>

Every participant opens an outbound connection to the broker. Edge nodes never accept inbound connections from hosts, which simplifies firewall rules in the plant.

---

### Topic Namespace and Message Types

#### Topic Structure



```
spBv1.0/group_id/message_type/edge_node_id            (node-level messages)
spBv1.0/group_id/message_type/edge_node_id/device_id  (device-level messages)
spBv1.0/STATE/host_id                                 (Host Application state)
```

| Element | Rule |
| --- | --- |
| `spBv1.0` | Fixed namespace and version token |
| `group_id` | Logical group, such as a site or area |
| `message_type` | One of the types in the table below |
| `edge_node_id` | Unique within the group |
| `device_id` | Unique within the edge node |
| `host_id` | Identifier of the Host Application |

IDs must not contain `+`, `#`, or `/`. They are case-sensitive, so `Line3Gateway` and `line3gateway` are different nodes.

#### Message Types

| Type | Sender | Meaning |
| --- | --- | --- |
| `NBIRTH` | Edge node | Node comes online. Declares all node metrics. |
| `NDEATH` | Broker (as Will) or edge node | Node went offline. |
| `DBIRTH` | Edge node | A device behind the node comes online. Declares all device metrics. |
| `DDEATH` | Edge node | A device went offline. |
| `NDATA` | Edge node | Changed node metrics. |
| `DDATA` | Edge node | Changed device metrics. |
| `NCMD` | Host | Command to a node (for example Rebirth or a metric write). |
| `DCMD` | Host | Command to a device (metric write). |
| `STATE` | Host | Host Application online or offline state. |

**Example topics**



```
spBv1.0/Plant1/NBIRTH/Line3Gateway
spBv1.0/Plant1/DBIRTH/Line3Gateway/Filler01
spBv1.0/Plant1/DDATA/Line3Gateway/Filler01
spBv1.0/Plant1/NCMD/Line3Gateway
spBv1.0/STATE/ScadaHost01
```

#### QoS and Retain Settings

| Message | QoS | Retain |
| --- | --- | --- |
| `NBIRTH` | 0 | false |
| `NDEATH` (Will) | 1 | false |
| `DBIRTH`, `DDEATH` | 0 | false |
| `NDATA`, `DDATA` | 0 | false |
| `NCMD`, `DCMD` | 0 | false |
| `STATE` (Host) | 1 | true |

Birth, data, and command messages are not retained, because a retained data value would present an old reading as current. Sparkplug detects loss with sequence numbers and recovers with a rebirth, so it does not need QoS 1 or 2 on data. The Will uses QoS 1 so subscribers reliably learn of a node's death.

#### Namespace Design Guidance

- Map `group_id` to a logical unit that makes subscriptions easy (site, plant, or area), and `edge_node_id` to the device that holds the MQTT connection (PLC, gateway).
- Use `device_id` for logical equipment behind the node (a drive, a skid, a station).
- Keep IDs short, stable, and free of spaces. Renaming an ID breaks history and subscriptions.
- The Sparkplug namespace is flat (group, node, device). A deep ISA-95 hierarchy usually lives in metric names (for example `Line3/Filler01/Temperature`) or in a separate UNS layer that a host or bridge populates from Sparkplug data [Inference: common practice, not mandated by the specification].

---

### Sparkplug B Payload

#### Protobuf Structure

Sparkplug B payloads are Protocol Buffers messages defined in `sparkplug_b.proto`. The top-level `Payload` message contains:

| Field | Type | Meaning |
| --- | --- | --- |
| `timestamp` | uint64 | Milliseconds since the Unix epoch (UTC) when the message was created |
| `metrics` | repeated Metric | The metrics in this message |
| `seq` | uint64 | Sequence number, 0 to 255, rolling over |
| `uuid` | string | Optional payload type identifier |
| `body` | bytes | Optional opaque data |

Each `Metric` contains:

| Field | Type | Meaning |
| --- | --- | --- |
| `name` | string | Metric name (required in birth messages, optional in data messages when an alias is used) |
| `alias` | uint64 | Short numeric ID for the metric, unique within the node or device |
| `timestamp` | uint64 | Time of the value in milliseconds since the Unix epoch |
| `datatype` | uint32 | Data type code |
| `is_historical` | bool | The value is a stored value, not a live one |
| `is_transient` | bool | The value should not be stored by the host |
| `is_null` | bool | The value is null |
| `metadata` | MetaData | Optional (content type, size, file or multipart information) |
| `properties` | PropertySet | Optional extra properties (such as quality or engineering units) |
| value (oneof) | varies | `int_value`, `long_value`, `float_value`, `double_value`, `boolean_value`, `string_value`, `bytes_value`, `dataset_value`, `template_value`, `extension_value` |

#### Data Types

| Code | Type | Stored in | Notes |
| --- | --- | --- | --- |
| 1 | Int8 | `int_value` |  |
| 2 | Int16 | `int_value` |  |
| 3 | Int32 | `int_value` | Negative values are carried as unsigned two's complement on the wire |
| 4 | Int64 | `long_value` |  |
| 5 | UInt8 | `int_value` |  |
| 6 | UInt16 | `int_value` |  |
| 7 | UInt32 | `int_value` |  |
| 8 | UInt64 | `long_value` |  |
| 9 | Float | `float_value` | 32-bit IEEE 754 |
| 10 | Double | `double_value` | 64-bit IEEE 754 |
| 11 | Boolean | `boolean_value` |  |
| 12 | String | `string_value` |  |
| 13 | DateTime | `long_value` | Milliseconds since the Unix epoch |
| 14 | Text | `string_value` |  |
| 15 | UUID | `string_value` |  |
| 16 | DataSet | `dataset_value` | Table of typed columns and rows |
| 17 | Bytes | `bytes_value` |  |
| 18 | File | `bytes_value` |  |
| 19 | Template | `template_value` | Structured type (UDT) |
| 20, 21 | PropertySet, PropertySetList | (property types) |  |
| 22 to 34 | Array types (Int8Array to DateTimeArray) | `bytes_value` | Packed arrays [verify encoding in the specification] |

For signed types smaller than 64 bits, libraries commonly mask the value to the type's width before storing it in the unsigned field. Confirm how your library handles Int8 and Int16 [Inference].

#### Aliases

A birth message declares each metric with both `name` and `alias`. Data messages can then send only the alias, which shrinks the payload considerably. A host builds an alias-to-name map from the birth message and uses it to resolve later data. If an alias is unknown to the host, the host cannot interpret the data and should request a rebirth.

#### Metric Properties

A `PropertySet` attaches extra information to a metric. Sparkplug defines a `Quality` property (Int32) for value quality, and its allowed code values are listed in the specification [verify the current table]. Implementations commonly also use properties such as `engUnit`, `engLow`, and `engHigh` for engineering unit and range, though not all such names are normative.

#### Templates (UDTs)

A Template is a structured type that groups related metrics, similar to a PLC UDT.

- **Template definition:** sent in the node's birth message with `is_definition = true`, giving the template name and its member metrics (names, types, default values).
- **Template instance:** a metric whose datatype is Template, referencing the definition by `template_ref`, with a value for each member.

This maps well to a motor, valve, or PID loop UDT, so a host can create one typed object per instance and not many unrelated tags.

#### Historical and Transient Data

- `is_historical = true` marks values that were stored while the link was down and are now being forwarded with their original timestamps. Hosts typically route these to history rather than updating the live tag. The store-and-forward policy itself is implementation-defined.
- `is_transient = true` tells the host not to persist the metric (for example a one-shot command result).

---

### Session Lifecycle and State Management

#### Sequence Numbers

Two counters make state tracking work:

| Counter | Where | Behavior |
| --- | --- | --- |
| `seq` | Payload of `NBIRTH`, `DBIRTH`, `NDATA`, `DDATA`, `DDEATH` | Starts at 0 in `NBIRTH`, then increments by 1 per message and wraps from 255 to 0. `NDEATH` carries no `seq`. |
| `bdSeq` | Metric named `bdSeq` in `NBIRTH` and `NDEATH` | Increments (0 to 255, wrapping) for each new MQTT connection. The `NDEATH` Will registered at connect time carries the same value as the `NBIRTH` sent in that session. |

A host expects each message from a node to carry the previous `seq` plus one, modulo 256:

$$seq_{n} = (seq_{n-1} + 1) \bmod 256$$

A mismatch means a message was lost or reordered. A loss of exactly a multiple of 256 consecutive messages would go undetected, which is very unlikely in practice.

The host uses `bdSeq` to discard stale `NDEATH` messages. If a node reconnects quickly, an old session's `NDEATH` might arrive after the new `NBIRTH`. The host should ignore an `NDEATH` whose `bdSeq` does not match the latest `NBIRTH`.

#### Required Birth Content

| Message | Required Metrics |
| --- | --- |
| `NBIRTH` | `bdSeq` and `Node Control/Rebirth` (Boolean), plus all node-level metrics. Optional Node Control metrics include `Node Control/Reboot`, `Node Control/Next Server`, and `Node Control/Scan Rate`. |
| `DBIRTH` | All metrics for the device, each with name, alias, datatype, and current value |
| `NDEATH` | `bdSeq` only |

Data messages may only contain metrics that were declared in the corresponding birth message. A birth message must therefore be complete: every metric the node or device will ever publish.

#### Session Sequence

```mermaid
sequenceDiagram
    participant E as Edge Node
    participant B as MQTT Broker
    participant H as Host Application
    H->>B: CONNECT with Will STATE offline retained
    H->>B: SUBSCRIBE spBv1.0 wildcard
    H->>B: PUBLISH STATE online retained QoS 1
    E->>B: CONNECT with Will NDEATH carrying bdSeq
    E->>B: SUBSCRIBE NCMD, DCMD, host STATE
    B-->>E: Retained host STATE online
    E->>B: NBIRTH seq 0 with bdSeq and metric list
    B-->>H: NBIRTH
    E->>B: DBIRTH seq 1 for each device
    B-->>H: DBIRTH
    loop On change
        E->>B: NDATA or DDATA with next seq
        B-->>H: Data using aliases
    end
    Note over E,B: Network failure and keep-alive expires
    B-->>H: NDEATH published from the Will
    H->>H: Mark node and its metrics stale
```

#### Edge Node State Machine

```mermaid
stateDiagram-v2
    [*] --> Offline
    Offline --> Connecting: Start or retry timer elapsed
    Connecting --> WaitHost: MQTT connected with Will set
    Connecting --> Offline: Failed, back off with jitter
    WaitHost --> Born: Host STATE online or no primary host configured
    WaitHost --> Offline: Wait timeout, try next broker
    Born --> Born: Publish changed metrics
    Born --> Born: Rebirth command received, republish births
    Born --> Offline: Connection lost, broker publishes Will
    Born --> Offline: Primary host STATE offline, disconnect
    Born --> Offline: Graceful stop, publish NDEATH then DISCONNECT
```

When an edge node is configured with a Primary Host Application, it publishes `NBIRTH` only after seeing that host's `STATE` as online. If the host goes offline, the node disconnects and reconnects, possibly to another broker. Check the Primary Application State Management section of the specification for the exact rules.

#### Rebirth

A host publishes an `NCMD` containing `Node Control/Rebirth = true` when it needs fresh state: after detecting a sequence gap, after an unknown alias, after the host itself restarts, or when it never saw the node's birth. The edge node then republishes `NBIRTH` and all `DBIRTH` messages with `seq` reset to 0. A rebirth does not start a new MQTT session, so `bdSeq` does not change.

#### Host Application Message Handling

```mermaid
flowchart TD
    A["Message received on spBv1.0 topic"] --> B{"Message type"}
    B -- NBIRTH --> C["Store bdSeq, reset seq tracker, build alias map, mark node online"]
    B -- DBIRTH --> D["Check seq, build device alias map, mark device online"]
    B -- NDATA or DDATA --> E{"seq equals last seq plus 1 mod 256 and aliases known?"}
    E -- Yes --> F["Resolve aliases, update tags, store history"]
    E -- No --> G["Mark node stale, publish NCMD Rebirth"]
    B -- NDEATH --> H{"bdSeq matches stored bdSeq?"}
    H -- Yes --> I["Mark node and devices offline, set tag quality to stale"]
    H -- No --> J["Ignore stale death message"]
    B -- DDEATH --> K["Check seq, mark device offline"]
```

#### Host STATE Message

In Sparkplug 3.0 a Host Application publishes its state to `spBv1.0/STATE/host_id` as a JSON payload at QoS 1 with the retain flag set:

```json
{"online": true, "timestamp": 1794000000123}
```

The host registers the matching offline message as its MQTT Will with the same topic and QoS and retain settings. The `timestamp` in the online message should equal the timestamp in the Will payload, which lets edge nodes ignore out-of-order state messages. In earlier Sparkplug versions the `STATE` payload was a plain text string (`ONLINE` or `OFFLINE`) and the topic was `STATE/host_id`, so check which version your hosts and nodes implement.

#### Graceful Shutdown

A clean MQTT DISCONNECT discards the Will, so no `NDEATH` would reach the host. An edge node shutting down intentionally should publish its own `NDEATH` (with the current `bdSeq`) before disconnecting.

---

### Report by Exception and Bandwidth

#### Why Births Are Large and Data Is Small

Birth messages carry names, datatypes, and initial values for every metric, so they are large. Data messages carry only changed metrics and use aliases, so they are small. With exception-based reporting, steady-state traffic depends on how many values actually change, not on how many tags exist.

Let $N$ be the number of tags, $s_m$ the bytes per metric, $f_c$ the fraction of tags that change per second, and $T$ the scan interval in seconds. Full polling sends:

$$B_{poll} = \frac{N\,s_m}{T}$$

and report by exception sends approximately:

$$B_{rbe} \approx f_c\,N\,s_m$$

The size of a birth message is approximately the sum over its metrics:

$$S_{birth} \approx \sum_{i=1}^{N} \left(s_{name,i} + s_{meta,i}\right)$$

#### Size Estimation Example

The script below computes sizes from the protobuf wire format: one tag byte per field plus a varint or fixed-size value. It assumes a 33-byte topic, an alias of 500, and a current millisecond timestamp (a 6-byte varint).

```python
TS = 1_794_000_000_000                       # a 2026 timestamp in ms
TOPIC = "spBv1.0/Plant1/NDATA/Line3Gateway"  # 33 bytes

def varint_len(n):
    length = 1
    while n >= 0x80:
        n >>= 7
        length += 1
    return length

def metric_size(alias, value_bytes, name_len=0):
    """Bytes for one Metric inside a Payload: alias, timestamp, datatype, value, optional name, wrapper."""
    inner = (1 + varint_len(alias)) + (1 + varint_len(TS)) + 2 + (1 + value_bytes)
    if name_len:
        inner += 1 + varint_len(name_len) + name_len
    return inner + 1 + varint_len(inner)

def publish_size(payload_len, qos=0):
    remaining = 2 + len(TOPIC.encode()) + (2 if qos else 0) + payload_len
    return 1 + varint_len(remaining) + remaining

def ndata_size(n_metrics, metric_bytes, seq=200):
    payload = (1 + varint_len(TS)) + (1 + varint_len(seq)) + n_metrics * metric_bytes
    return publish_size(payload)

m_dbl, m_bool = metric_size(500, 8), metric_size(500, 1)
m_named = metric_size(500, 8, name_len=30)
print(f"Double metric : {m_dbl} B   Boolean metric: {m_bool} B")
print(f"NDATA with 1 metric    : {ndata_size(1, m_dbl)} B")
print(f"NDATA with 100 metrics : {ndata_size(100, m_dbl)} B")
print(f"NDATA with 2000 metrics: {ndata_size(2000, m_dbl)} B")
print(f"Birth metric (30-char name): {m_named} B -> 2000 metrics = {2000 * m_named} B")
```

**Output**



```
Double metric : 23 B   Boolean metric: 16 B
NDATA with 1 metric    : 70 B
NDATA with 100 metrics : 2348 B
NDATA with 2000 metrics: 46049 B
Birth metric (30-char name): 55 B -> 2000 metrics = 110000 B
```

These sizes are estimates from the wire format. Real sizes vary with alias magnitude, metric properties, and encoder behavior.

#### Traffic Comparison

Assume 2,000 Double tags, a 1 s scan, and 40 bytes of IP and TCP headers per segment (a 1,460-byte maximum segment size). TCP acknowledgements and TLS framing are ignored.

| Scenario | MQTT Messages per Second | Approximate Bytes per Second |
| --- | --- | --- |
| Publish all 2,000 tags every second in one `NDATA` | 1 | 46,049 plus 32 segments × 40 = about 47,300 (about 380 kb/s) |
| 100 changes per second, one `NDATA` per change | 100 | 100 × (70 + 40) = 11,000 |
| 100 changes per second, batched into one `NDATA` per second | 1 | 2,348 plus 2 segments × 40 = about 2,430 |

Report by exception cuts the load by roughly 20 times in this example (about 47 kB/s down to about 2.4 kB/s). Batching changes into one message per scan or publish interval reduces overhead further compared with one message per change.

#### Birth Storms

After a broker restart or a network outage, many edge nodes may reconnect and publish births at the same time. With the 110,000-byte birth from the example above, 500 nodes would send about $500 \times 110{,}000 = 55$ MB. At 100 Mb/s (12.5 MB/s) that takes at least 4.4 s of full link capacity, and the broker and hosts must also process every metric.

Mitigations:

- Randomize reconnect delays (exponential back-off with jitter).
- Keep birth messages lean by declaring only the metrics that hosts need.
- Size broker and host ingest for the reconnect burst, not only for steady state.

---

### Mapping PLC Tags to Sparkplug

#### Data Type Mapping

| PLC Type (IEC 61131-3) | Sparkplug Type | Notes |
| --- | --- | --- |
| BOOL | Boolean |  |
| SINT | Int8 |  |
| INT | Int16 |  |
| DINT | Int32 |  |
| LINT | Int64 |  |
| USINT | UInt8 |  |
| UINT | UInt16 |  |
| UDINT | UInt32 |  |
| ULINT | UInt64 |  |
| REAL | Float |  |
| LREAL | Double |  |
| STRING | String | Check the maximum length and the character encoding |
| TIME | Int64 (milliseconds) | Project convention, since there is no dedicated duration type |
| DATE_AND_TIME | DateTime | Convert to milliseconds since the Unix epoch in UTC |
| UDT / STRUCT | Template | One definition, many instances |

#### Mapping Rules

- **Name:** use a stable path-like name (`Filler01/Temperature`) that follows the plant's naming convention.
- **Alias:** assign unique numeric aliases per node or device, and keep the assignment deterministic so a restart produces the same map.
- **Timestamp:** use the sampling time (UTC), not only the publish time. If the PLC clock is not synchronized, set timestamps at the gateway and document it.
- **Quality:** carry the PLC or driver quality as a `Quality` property or send the metric as null with `is_null` when the source is invalid. Do not republish a stale value as good.
- **Scaling:** scale in the PLC and publish engineering units. Add `engUnit` and range as properties if the host needs them.
- **Writable points:** define a clear list of writable metrics. A host command to a metric must map to a PLC write that is validated (range, mode, interlocks).

#### Where to Run the Sparkplug Edge Node

| Approach | Description | Considerations |
| --- | --- | --- |
| Native in the PLC | PLC firmware or library implements MQTT and Sparkplug | Fewest components, but needs protobuf, TLS, and memory on the PLC. Support varies by model and firmware. |
| Edge gateway | A gateway reads the PLC over OPC UA, EtherNet/IP, Modbus, or S7 and publishes Sparkplug | Works with legacy PLCs, adds a component, needs a tag map |
| Hybrid | PLC publishes simple MQTT (JSON) and a gateway converts to Sparkplug | Light PLC load, conversion layer to maintain |

---

### Python Implementation Examples

The examples use the open-source `paho-mqtt` library (version 2.x callback API) and a Python module generated from `sparkplug_b.proto` (available in the Eclipse Tahu project). Generate it with:

```bash
protoc --python_out=. sparkplug_b.proto
```

The broker address and identifiers are placeholders. These examples are teaching tools for commissioning and testing, not production code: they omit TLS, authentication, a multi-broker list, and persistent state.

#### Edge Node

```python
import random
import threading
import time

import paho.mqtt.client as mqtt
from sparkplug_b_pb2 import Payload   # generated from sparkplug_b.proto

BROKER, PORT = "broker.example.local", 1883
GROUP, NODE, DEVICE = "Plant1", "Line3Gateway", "Filler01"
HOST_ID = "ScadaHost01"

# Sparkplug B datatype codes
INT32, INT64, FLOAT, DOUBLE, BOOLEAN, STRING = 3, 4, 9, 10, 11, 12

# name -> (alias, datatype); aliases are unique within the device
DEVICE_METRICS = {
    "Temperature": (1, DOUBLE),
    "Speed": (2, INT32),
    "Running": (3, BOOLEAN),
}


def now_ms():
    return int(time.time() * 1000)


def add_metric(payload, datatype, value, name=None, alias=None):
    m = payload.metrics.add()
    if name is not None:
        m.name = name
    if alias is not None:
        m.alias = alias
    m.timestamp = now_ms()
    m.datatype = datatype
    if datatype == BOOLEAN:
        m.boolean_value = bool(value)
    elif datatype == INT32:
        m.int_value = int(value) & 0xFFFFFFFF            # two's complement on the wire
    elif datatype == INT64:
        m.long_value = int(value) & 0xFFFFFFFFFFFFFFFF
    elif datatype == FLOAT:
        m.float_value = float(value)
    elif datatype == DOUBLE:
        m.double_value = float(value)
    elif datatype == STRING:
        m.string_value = str(value)
    else:
        raise ValueError(f"datatype {datatype} not handled in this example")
    return m


class EdgeNode:
    def __init__(self):
        self.seq = 0
        self.bd_seq = 0
        self.born = False
        self.lock = threading.RLock()     # one lock keeps seq order equal to publish order
        self.values = {"Temperature": 20.0, "Speed": 1000, "Running": False}
        self.client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=f"{GROUP}.{NODE}")
        self.client.on_connect = self.on_connect
        self.client.on_disconnect = self.on_disconnect
        self.client.on_message = self.on_message

    def topic(self, mtype, device=None):
        base = f"spBv1.0/{GROUP}/{mtype}/{NODE}"
        return f"{base}/{device}" if device else base

    def set_will(self):
        """Register the NDEATH Will carrying the bdSeq of the NEXT session."""
        will = Payload()
        add_metric(will, INT64, self.bd_seq, name="bdSeq")
        self.client.will_set(self.topic("NDEATH"), will.SerializeToString(), qos=1, retain=False)

    def send(self, mtype, payload, device=None, qos=0, reset_seq=False):
        with self.lock:
            if reset_seq:
                self.seq = 0
            payload.timestamp = now_ms()
            payload.seq = self.seq
            self.seq = (self.seq + 1) % 256
            self.client.publish(self.topic(mtype, device), payload.SerializeToString(), qos=qos, retain=False)

    def publish_births(self):
        with self.lock:
            self.born = False
            nbirth = Payload()
            add_metric(nbirth, INT64, self.bd_seq, name="bdSeq")
            add_metric(nbirth, BOOLEAN, False, name="Node Control/Rebirth")
            self.send("NBIRTH", nbirth, reset_seq=True)
            dbirth = Payload()
            for name, (alias, dtype) in DEVICE_METRICS.items():
                add_metric(dbirth, dtype, self.values[name], name=name, alias=alias)
            self.send("DBIRTH", dbirth, device=DEVICE)
            self.born = True
            print(f"Births published (bdSeq={self.bd_seq})")

    def publish_changes(self, new_values):
        with self.lock:
            changed = {k: v for k, v in new_values.items() if self.values.get(k) != v}
            self.values.update(new_values)
            if not changed or not self.born:
                return
            p = Payload()
            for name, v in changed.items():
                alias, dtype = DEVICE_METRICS[name]
                add_metric(p, dtype, v, alias=alias)       # alias only, no name
            self.send("DDATA", p, device=DEVICE)
            print(f"Published DDATA seq={(self.seq - 1) % 256}: {changed}")

    def on_connect(self, client, userdata, flags, reason_code, properties):
        if reason_code.is_failure:
            print(f"Connect failed: {reason_code}")
            return
        client.subscribe([
            (self.topic("NCMD"), 0),
            (f"spBv1.0/{GROUP}/DCMD/{NODE}/+", 0),
            (f"spBv1.0/STATE/{HOST_ID}", 1),
        ])
        # A production node with a Primary Host waits here for STATE online before the birth.
        self.publish_births()

    def on_disconnect(self, client, userdata, flags, reason_code, properties):
        # Every new MQTT session needs a new bdSeq, and the Will must be re-registered before reconnect.
        self.born = False
        self.bd_seq = (self.bd_seq + 1) % 256
        self.set_will()

    def on_message(self, client, userdata, msg):
        if msg.topic == f"spBv1.0/STATE/{HOST_ID}":
            print(f"Host state: {msg.payload.decode()}")    # JSON in Sparkplug 3.0, not protobuf
            return
        p = Payload()
        p.ParseFromString(msg.payload)
        for m in p.metrics:
            if msg.topic == self.topic("NCMD") and m.name == "Node Control/Rebirth" and m.boolean_value:
                print("Rebirth requested by host")
                self.publish_births()
            else:
                # Validate range, mode, and interlocks before writing anything to the PLC.
                print(f"Unhandled command for {m.name or m.alias}")

    def connect(self):
        self.set_will()
        self.client.connect(BROKER, PORT, keepalive=30)
        self.client.loop_start()

    def shutdown(self):
        with self.lock:
            self.born = False
        death = Payload()
        add_metric(death, INT64, self.bd_seq, name="bdSeq")
        info = self.client.publish(self.topic("NDEATH"), death.SerializeToString(), qos=1, retain=False)
        info.wait_for_publish(timeout=5)          # a clean DISCONNECT discards the Will
        self.client.disconnect()
        self.client.loop_stop()


if __name__ == "__main__":
    node = EdgeNode()
    node.connect()
    try:
        while True:
            node.publish_changes({
                "Temperature": round(20 + random.random(), 1),
                "Speed": random.choice([1000, 1001]),
                "Running": True,
            })
            time.sleep(1)
    except KeyboardInterrupt:
        node.shutdown()
```

**Output** (illustrative)



```
Births published (bdSeq=0)
Host state: {"online": true, "timestamp": 1794000000123}
Published DDATA seq=2: {'Temperature': 20.4, 'Speed': 1001, 'Running': True}
Published DDATA seq=3: {'Temperature': 20.9}
Rebirth requested by host
Births published (bdSeq=0)
```

#### Host Application

```python
import json
import time

import paho.mqtt.client as mqtt
from sparkplug_b_pb2 import Payload

BROKER, PORT = "broker.example.local", 1883
HOST_ID = "ScadaHost01"
STATE_TOPIC = f"spBv1.0/STATE/{HOST_ID}"
CONNECT_TS = int(time.time() * 1000)        # the same timestamp goes into the Will and the online message

nodes = {}   # (group, node) -> {"seq", "bd_seq", "online", "aliases": {device_or_None: {alias: name}}}


def metric_value(m):
    kind = m.WhichOneof("value")
    return None if m.is_null or kind is None else getattr(m, kind)


def request_rebirth(client, group, node):
    p = Payload()
    p.timestamp = int(time.time() * 1000)
    m = p.metrics.add()
    m.name = "Node Control/Rebirth"
    m.timestamp = p.timestamp
    m.datatype = 11                          # Boolean
    m.boolean_value = True
    client.publish(f"spBv1.0/{group}/NCMD/{node}", p.SerializeToString(), qos=0, retain=False)
    print(f"Rebirth requested from {group}/{node}")


def seq_ok(st, seq):
    if st["seq"] is None or seq != (st["seq"] + 1) % 256:
        return False
    st["seq"] = seq
    return True


def on_connect(client, userdata, flags, reason_code, properties):
    client.subscribe("spBv1.0/#", qos=0)
    client.publish(STATE_TOPIC, json.dumps({"online": True, "timestamp": CONNECT_TS}), qos=1, retain=True)


def on_message(client, userdata, msg):
    parts = msg.topic.split("/")
    if parts[1] == "STATE":
        return                                # STATE payloads are JSON, not protobuf
    group, mtype, node = parts[1], parts[2], parts[3]
    device = parts[4] if len(parts) > 4 else None
    p = Payload()
    p.ParseFromString(msg.payload)
    st = nodes.setdefault((group, node), {"seq": None, "bd_seq": None, "online": False, "aliases": {}})

    if mtype == "NBIRTH":
        st.update(seq=p.seq, online=True, aliases={None: {}})
        for m in p.metrics:
            if m.name == "bdSeq":
                st["bd_seq"] = m.long_value
            elif m.HasField("alias"):
                st["aliases"][None][m.alias] = m.name
        print(f"{group}/{node} BORN with {len(p.metrics)} metrics")

    elif mtype == "NDEATH":
        bd = next((m.long_value for m in p.metrics if m.name == "bdSeq"), None)
        if bd == st["bd_seq"]:
            st["online"] = False
            print(f"{group}/{node} OFFLINE")
        # otherwise it is a stale death from an older session and is ignored

    elif mtype in ("DBIRTH", "NDATA", "DDATA", "DDEATH"):
        if not seq_ok(st, p.seq):
            request_rebirth(client, group, node)
            return
        if mtype == "DBIRTH":
            st["aliases"][device] = {m.alias: m.name for m in p.metrics if m.HasField("alias")}
            print(f"{group}/{node}/{device} BORN with {len(p.metrics)} metrics")
        elif mtype == "DDEATH":
            print(f"{group}/{node}/{device} OFFLINE")
        else:
            amap = st["aliases"].get(device, {})
            for m in p.metrics:
                if not m.name and m.alias not in amap:
                    request_rebirth(client, group, node)
                    return
                name = m.name or amap[m.alias]
                print(f"{group}/{node}/{device or '-'} {name} = {metric_value(m)}")


client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=HOST_ID)
client.will_set(STATE_TOPIC, json.dumps({"online": False, "timestamp": CONNECT_TS}), qos=1, retain=True)
client.on_connect = on_connect
client.on_message = on_message
client.connect(BROKER, PORT, keepalive=30)
client.loop_forever()
```

**Output** (illustrative)



```
Plant1/Line3Gateway BORN with 2 metrics
Plant1/Line3Gateway/Filler01 BORN with 3 metrics
Plant1/Line3Gateway/Filler01 Temperature = 20.4
Plant1/Line3Gateway/Filler01 Speed = 1001
Rebirth requested from Plant1/Line3Gateway
Plant1/Line3Gateway OFFLINE
```

#### Inspecting Payloads from the Command Line

Sparkplug payloads are binary, so a plain subscriber shows unreadable bytes. Capture one message and decode it with `protoc`:

```bash
mosquitto_sub -h broker.example.local -t 'spBv1.0/Plant1/NBIRTH/Line3Gateway' -C 1 -N > payload.bin
protoc --decode=org.eclipse.tahu.protobuf.Payload sparkplug_b.proto < payload.bin
```

**Output** (illustrative)



```
timestamp: 1794000000123
metrics {
  name: "bdSeq"
  timestamp: 1794000000123
  datatype: 4
  long_value: 0
}
metrics {
  name: "Node Control/Rebirth"
  timestamp: 1794000000123
  datatype: 11
  boolean_value: false
}
seq: 0
```

---

### Commands and Control

#### Command Flow

| Command | Topic | Payload |
| --- | --- | --- |
| Rebirth | `spBv1.0/group_id/NCMD/edge_node_id` | Metric `Node Control/Rebirth` = true |
| Reboot | `spBv1.0/group_id/NCMD/edge_node_id` | Metric `Node Control/Reboot` = true (if the node supports it) |
| Scan rate change | `spBv1.0/group_id/NCMD/edge_node_id` | Metric `Node Control/Scan Rate` (milliseconds, if supported) |
| Switch broker | `spBv1.0/group_id/NCMD/edge_node_id` | Metric `Node Control/Next Server` = true (if supported) |
| Write a node metric | `NCMD` | Metric name or alias with the new value |
| Write a device metric | `spBv1.0/group_id/DCMD/edge_node_id/device_id` | Metric name or alias with the new value |

A command is a request, not a confirmed action. Sparkplug has no command acknowledgement message. The edge node applies the write (if allowed) and the host sees the result as a new value in `NDATA` or `DDATA`.

#### Safe Command Handling

- Treat every command as untrusted input. Validate range, data type, operating mode, interlocks, and permissives in the PLC, not only in the host.
- Use pulse commands for start and stop (set a bit, let the PLC act and clear it) so a command cannot stick if communication drops.
- Confirm the outcome from status feedback metrics, not from the command metric.
- Make the writable metric list explicit. Metrics that must never be written remotely should not be writable.
- Restrict who may publish to `NCMD` and `DCMD` topics at the broker (see the Security section).
- A PLC must define its behavior on loss of the host or broker (hold last values, use local setpoints, or move to a defined safe state). The MQTT link is not a safety function.

---

### Integration with OPC UA

#### Comparison

| Aspect | OPC UA Client/Server | OPC UA PubSub over MQTT | Sparkplug B |
| --- | --- | --- | --- |
| Data model | Rich address space with types, references, and information models | OPC UA data sets and messages | Flat metrics, with templates and properties |
| Discovery | Browse the address space | Metadata messages or configuration | Birth certificates |
| Transport | Binary over TCP, or other bindings | MQTT (also AMQP and UDP-based options) | MQTT |
| Encoding | UA Binary | JSON or UADP | Protocol Buffers |
| State awareness | Session and subscription status | Publisher status and heartbeat messages | Birth, death, sequence numbers, and host state |
| Writes | Standard Write service | Not part of the pub/sub pattern itself | `NCMD` and `DCMD` |
| Typical use | Plant-floor integration, engineering, rich semantics | Standards-based publish/subscribe | Edge-to-SCADA and edge-to-enterprise data movement |

OPC UA and Sparkplug are complementary. OPC UA provides semantics close to the machine, and Sparkplug provides a lightweight, state-aware route to many consumers.

#### Common Integration Patterns

| Pattern | Description |
| --- | --- |
| OPC UA to Sparkplug gateway | An edge gateway reads PLCs through OPC UA and publishes Sparkplug births and data. |
| Native Sparkplug PLC | The PLC itself publishes Sparkplug to the broker. |
| Sparkplug to OPC UA | A host application republishes Sparkplug data through an OPC UA server so legacy clients can browse it. |
| Sparkplug to UNS bridge | A host or bridge converts Sparkplug metrics to hierarchical topics and JSON payloads for analytics and enterprise users. |

#### OPC UA to Sparkplug Mapping

| OPC UA Element | Sparkplug Counterpart |
| --- | --- |
| NodeId or browse path | Metric name |
| Value | Metric value, with a mapped datatype |
| StatusCode | `Quality` property, or null with `is_null` for bad values |
| SourceTimestamp | Metric `timestamp` |
| EngineeringUnits and EURange | Properties such as `engUnit`, `engLow`, `engHigh` (common convention) |
| Structured DataType (UDT) | Template |
| Write service | `NCMD` or `DCMD` |

The mapping loses OPC UA information-model detail (references, methods, rich type hierarchies), so decide up front which semantics must survive the conversion.

---

### Brokers, Scaling, and Availability

#### Broker Selection Criteria

| Criterion | Why It Matters |
| --- | --- |
| MQTT version support | 3.1.1 and 5.0 support for all clients in the system |
| Connection and throughput capacity | Number of edge nodes, messages per second, and the reconnect burst |
| Retained message and Will handling | Required for `STATE` and `NDEATH` behavior |
| TLS and authentication | Mutual TLS, certificate-based identity, and external identity sources |
| Access control granularity | Per-topic publish and subscribe rules |
| Clustering and bridging | High availability and multi-site designs |
| Sparkplug awareness | Some brokers can store and replay birth messages for late-joining subscribers. This is an optional capability, and support varies by product. |
| Observability | Metrics, logs, and tracing of clients and topics |

Commonly used brokers include Eclipse Mosquitto, EMQX, HiveMQ, and VerneMQ, along with cloud-managed services. Features change between versions, so verify them against current documentation [Unverified].

#### Availability Design

- **Clustering:** broker nodes share subscription and session state. Edge nodes connect through a load balancer or DNS name, and reconnect after a node failure.
- **Multiple broker URLs:** edge nodes can hold several broker addresses and fail over, and the `Node Control/Next Server` command lets a host move a node to another broker.
- **Single primary host:** the Primary Host Application model assumes one authoritative host. Load-balancing several consumers with shared subscriptions may split a node's messages across consumers and break sequence checking, so use shared subscriptions for stateless processing only.
- **Multi-site hub-and-spoke:** run a local broker at each site so edge nodes keep working during a WAN outage, and bridge or replicate to a central broker. Preserve topics, QoS, and ordering across the bridge. `NDEATH` Will messages are generated by the broker the node connected to and are forwarded like normal messages.
- **Retained `STATE` messages:** a stale retained `online` message can mislead nodes after a host crash if the Will was not delivered. Clear a stuck retained message by publishing an empty retained payload to the topic.

---

### Security Considerations

- **Transport encryption:** use TLS (typically port 8883) for every connection. Disable plain MQTT outside isolated test networks.
- **Authentication:** prefer mutual TLS with a unique client certificate per edge node. Use username and password only over TLS, and never share one credential across many nodes. Disable anonymous access.
- **Authorization (ACLs):** restrict each edge node to publishing under its own `group_id` and `edge_node_id`, and subscribing only to its own `NCMD` and `DCMD` topics and the host `STATE` topic. Allow only host applications to publish `NCMD`, `DCMD`, and `STATE`.
- **Identity binding:** tie the certificate common name or client identifier to the edge node ID, so one compromised node cannot impersonate another.
- **Command protection:** commands write into control systems. Treat the command path as a high-risk channel, validate in the PLC, and log all commands.
- **Payload confidentiality:** Sparkplug itself does not encrypt payloads. Any subscriber with read access sees every value, so apply topic ACLs.
- **Network segmentation:** place brokers in a controlled zone and follow the IEC 62443 zones and conduits model. Edge nodes initiate outbound connections only.
- **Denial of service:** limit connection rates, maximum packet size, and per-client message rates at the broker.
- **Certificate management:** monitor certificate expiry on brokers, nodes, and hosts, since an expired certificate causes silent disconnects.
- **Time synchronization:** keep clocks accurate (NTP or PTP), because timestamps drive history and the `STATE` timestamp logic.

**Example (Mosquitto, illustrative)**



```
# mosquitto.conf
listener 8883
cafile   /etc/mosquitto/certs/ca.crt
certfile /etc/mosquitto/certs/broker.crt
keyfile  /etc/mosquitto/certs/broker.key
require_certificate true
use_identity_as_username true     # certificate common name becomes the username
allow_anonymous false
acl_file /etc/mosquitto/acl.conf
```



```
# acl.conf
# Edge nodes: certificate CN equals the edge_node_id (pattern lines apply to all users)
pattern write spBv1.0/Plant1/+/%u
pattern write spBv1.0/Plant1/+/%u/+
pattern read  spBv1.0/Plant1/NCMD/%u
pattern read  spBv1.0/Plant1/DCMD/%u/+
pattern read  spBv1.0/STATE/+

# Host application
user scada_host
topic readwrite spBv1.0/#
```

This sketch is a starting point. Tighten the allowed message types per role, and verify the syntax and behavior in the documentation of your broker version.

---

### Commissioning and Testing

| Step | Check | Pass Criteria |
| --- | --- | --- |
| 1 | Network path, DNS, and certificates | Edge node reaches the broker over TLS |
| 2 | Identifier plan | Group, node, and device IDs are unique and documented |
| 3 | Broker ACLs | Each node can publish and subscribe only where intended |
| 4 | Connect and Will | Killing the edge node network produces `NDEATH` within the expected time (up to 1.5 × keep-alive) |
| 5 | `NBIRTH` and `DBIRTH` | Host shows every metric with correct name, type, and unit |
| 6 | Data and aliases | Changed values appear, with correct scaling and timestamps |
| 7 | Sequence numbers | `seq` increments without gaps, and wraps correctly at 255 |
| 8 | Rebirth | An `NCMD` rebirth republishes all births and the host rebuilds its alias map |
| 9 | Host restart | Host recovers state through rebirth, and `STATE` toggles correctly |
| 10 | Broker restart | Edge nodes reconnect with jitter, `bdSeq` increments, and no stale tags remain |
| 11 | Commands | Allowed writes work, out-of-range and unauthorized writes are rejected by the PLC and the broker |
| 12 | Store and forward | Data buffered during an outage arrives with `is_historical` and original timestamps |
| 13 | Load and reconnect burst | Broker and host handle simultaneous births at the planned node count |
| 14 | Documentation | Topic map, metric list, alias assignments, and ACLs are recorded |

Tools that help include MQTT clients such as MQTT Explorer and MQTTX (with Sparkplug decoding where supported), `mosquitto_sub` and `mosquitto_pub`, and the Eclipse Sparkplug TCK for conformance checks.

---

### Troubleshooting

| Symptom | Likely Cause | Suggested Action |
| --- | --- | --- |
| Edge node connects, then repeatedly drops and reconnects | Duplicate client identifier, keep-alive too short for the link, or an ACL or certificate problem | Make every client identifier unique, lengthen keep-alive, check broker logs |
| Host shows node offline right after birth | `bdSeq` mismatch between the Will and `NBIRTH`, or an old `NDEATH` processed late | Increment `bdSeq` per connection, re-register the Will before reconnect, and make the host ignore mismatched deaths |
| Host never shows tags | Host connected after the node and missed the births, subscription too narrow, or ACL blocks reads | Subscribe to `spBv1.0/#`, publish `NCMD` rebirth, check permissions |
| Sequence gap alarms | QoS 0 message loss, overloaded broker or host, two processes using the same node ID, or `seq` not incremented for `DBIRTH` and `DDATA` | Check load, ensure one publisher per node ID, review the `seq` logic |
| Host cannot decode payloads | Payload is not protobuf (JSON on a Sparkplug topic), wrong `.proto` version, or topic and payload mismatch | Decode with `protoc`, verify the proto definition and the topic |
| Values stuck at old readings | Deadband too large, no periodic refresh, alias map stale after rebirth, or quality not conveyed | Review deadbands, add refresh, rebuild the alias map on every birth |
| Many nodes show offline after a broker restart | No reconnect logic, or reconnect storm overloading the broker | Add back-off with jitter, size broker capacity for births |
| Command has no effect | Wrong metric name or alias, metric not writable, PLC rejected the value, or broker ACL blocks the host | Check the birth metric list, PLC validation logic, and ACLs |
| Wrong timestamps in history | Seconds used instead of milliseconds, clock drift, or timezone conversion | Use UTC milliseconds, synchronize clocks |
| Host stays "offline" for a node after a crash | Stale retained `STATE`, or Will not delivered | Clear the retained topic with an empty retained publish, review keep-alive |
| Large birth rejected or truncated | Broker maximum packet size exceeded | Raise the limit or split the node into several devices with smaller births |
| Intermittent loss on cellular | Aggressive keep-alive, poor signal, or NAT timeout | Tune keep-alive for the link, use TLS session resumption where available |

---

### Best Practices and Common Pitfalls

**Best Practices**

- Use Sparkplug B when multiple vendors or applications consume the data, and use plain MQTT only for small closed systems with a documented schema.
- Define the topic and ID plan first, and keep IDs stable.
- Declare every metric in the birth message, with deterministic aliases and clear names.
- Publish engineering-unit values with timestamps and quality, and mark bad data as bad.
- Use deadbands and batching to control traffic, plus a periodic refresh so stale values are noticed.
- Increment `bdSeq` on every new connection, re-register the Will before reconnecting, and publish `NDEATH` before a clean disconnect.
- Randomize reconnect timing, and size the broker and hosts for reconnect bursts.
- Run TLS with unique per-node credentials, and restrict command topics to host applications.
- Validate every remote write inside the PLC, and keep control and safety logic independent of the MQTT link.
- Document metrics, templates, writable points, and ACLs, and test failure cases (broker loss, host restart, network partition) before go-live.

**Common Pitfalls**

- Assuming MQTT QoS guarantees data integrity end to end, when Sparkplug relies on QoS 0 plus sequence checking.
- Using retained messages for telemetry, so late subscribers read old values as current.
- Reusing a client identifier across devices.
- Letting the client library auto-reconnect with the old Will, so `bdSeq` values no longer match.
- Sending data for metrics that were not declared in the birth message.
- Forgetting to reset `seq` to 0 at each `NBIRTH`.
- Treating `STATE` as protobuf when Sparkplug 3.0 uses JSON.
- Publishing one MQTT message per changed tag at high rates.
- Granting every client broad wildcard publish rights.
- Letting the host treat a Sparkplug command as a guaranteed, acknowledged action.
- Using MQTT as part of a safety function.

**Conclusion**

MQTT provides a light, broker-based transport that decouples data producers from consumers. Plain MQTT leaves topic design, payload format, data types, and device state to each project, which makes interoperability costly. Sparkplug B closes those gaps with a fixed namespace, a typed protobuf payload, aliases, templates, and a birth/death state model that uses sequence numbers and rebirth to detect loss. Reliable deployments depend on correct `bdSeq` and `seq` handling, report-by-exception tuning, planning for reconnect bursts, TLS with per-node identity and strict ACLs, and PLC-side validation of every command. OPC UA and Sparkplug complement each other: OPC UA supplies rich semantics near the machine, and Sparkplug moves state-aware data efficiently to many consumers. Check current specifications and product documentation for version-specific behavior.

**Related Topics**

- OPC UA PubSub over MQTT and UADP and JSON message mappings
- Sparkplug 3.0 Primary Application State Management in detail
- Sparkplug templates and UDT design for motors, valves, and PID loops
- MQTT 5.0 features: session expiry, shared subscriptions, topic aliases, and enhanced authentication
- Broker clustering, bridging, and multi-site Sparkplug architectures
- Unified Namespace design and ISA-95 hierarchy mapping
- Edge gateways, protocol conversion, and tag mapping from PLCs
- Store-and-forward design and historical data backfill
- Protobuf encoding on constrained devices (for example nanopb)
- IEC 62443 zones and conduits for MQTT infrastructure
- Time synchronization (NTP and PTP) and timestamp handling
- Sparkplug conformance testing with the Eclipse TCK