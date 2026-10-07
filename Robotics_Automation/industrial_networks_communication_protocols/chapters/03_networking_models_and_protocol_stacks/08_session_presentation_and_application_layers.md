## Session, Presentation, and Application Layers


The upper three layers of the OSI (Open Systems Interconnection) reference model, defined in ISO/IEC 7498-1, sit above the Transport layer. Layer 5 (Session) manages dialogues between applications, Layer 6 (Presentation) manages data representation and transformation, and Layer 7 (Application) provides network services to application processes. In the TCP/IP model, these three layers are collapsed into a single Application layer, and in industrial networks the functions of all three are frequently implemented inside one protocol (for example Modbus, EtherNet/IP with CIP, PROFINET, OPC UA, MQTT, DNP3, and IEC 60870-5-104).

**Key Points**

- OSI Layers 5, 6, and 7 handle dialogue control, data syntax, and application services respectively.
- TCP/IP has no separate Session or Presentation layer; those functions are either absorbed into the application protocol or omitted.
- Industrial protocols are usually best analyzed by mapping their features onto these three functions rather than expecting three distinct software modules.
- Real deployments often violate strict layering for determinism and efficiency (for example, cyclic I/O protocols that carry data with minimal framing).

### Position in the Protocol Stack

```mermaid
flowchart TB
    subgraph OSI["OSI Model"]
        L7["Layer 7: Application"]
        L6["Layer 6: Presentation"]
        L5["Layer 5: Session"]
        L4["Layer 4: Transport"]
        L3["Layer 3: Network"]
        L2["Layer 2: Data Link"]
        L1["Layer 1: Physical"]
        L7 --> L6 --> L5 --> L4 --> L3 --> L2 --> L1
    end
    subgraph TCPIP["TCP/IP Model"]
        A["Application (Layers 5-7 combined)"]
        T["Transport"]
        I["Internet"]
        N["Network Access (Layers 1-2 combined)"]
        A --> T --> I --> N
    end
    L7 -.-> A
    L6 -.-> A
    L5 -.-> A
    L4 -.-> T
    L3 -.-> I
    L2 -.-> N
    L1 -.-> N
```

### Layer 5: Session Layer

#### Purpose

The Session layer establishes, manages, and terminates dialogues (sessions) between cooperating application entities. A session is a long-lived logical association that can span multiple transport connections, or several sessions can be multiplexed over one transport connection.

#### Core Functions

| Function | Description |
| --- | --- |
| Session establishment | Negotiates parameters and creates the association between two application entities |
| Dialogue control | Determines who may transmit: simplex, half-duplex (two-way alternate), or full-duplex (two-way simultaneous) |
| Token management | Uses tokens to control which side may perform certain operations (data token, release token, synchronize-minor token, major/activity token) |
| Synchronization | Inserts checkpoints (synchronization points) into the data stream so a dialogue can be resumed after failure |
| Activity management | Divides a dialogue into logical units (activities) that can be interrupted, resumed, or discarded |
| Session release | Orderly (negotiated) or abrupt (abort) termination of the session |
| Exception reporting | Reports session-level errors to the upper layers |

#### Synchronization Points

The OSI Session service defines two kinds of checkpoints:

- **Minor synchronization points** mark positions within a dialogue unit; the user may resynchronize back to a minor point in the current unit.
- **Major synchronization points** delimit dialogue units; once a major point is confirmed, data before it cannot be retransmitted or rolled back.

If a 100 MB file transfer fails at 80 MB, and a minor synchronization point was confirmed at 75 MB, the transfer can restart from 75 MB rather than from zero.

#### Session-Like Mechanisms in Industrial Protocols

Industrial protocols rarely implement a standalone OSI Session layer, but they contain equivalent mechanisms:

| Protocol | Session-like mechanism |
| --- | --- |
| Modbus TCP | No session; each request/response transaction is independent, matched by a Transaction Identifier in the MBAP header. The TCP connection provides the only persistent association |
| EtherNet/IP (CIP) | EtherNet/IP encapsulation uses a **Register Session** command that returns a Session Handle used in subsequent encapsulated commands; CIP connections (Forward Open) add connected messaging with timeouts |
| OPC UA | Explicit **SecureChannel** (secure conversation) and **Session** objects: CreateSession and ActivateSession services, with authentication tokens and session timeouts |
| PROFINET | Application Relationships (AR) and Communication Relationships (CR) established by the connect service between IO Controller and IO Device |
| MQTT | Persistent sessions via the Clean Session flag (MQTT 3.1.1) or Clean Start plus Session Expiry Interval (MQTT 5.0); keep-alive PINGREQ/PINGRESP; the broker stores subscriptions and queued QoS 1/2 messages |
| DNP3 | Sessions are largely stateless at the application level; link-layer confirmations and application-layer confirmations provide reliability; unsolicited responses require enabling |
| IEC 60870-5-104 | STARTDT/STOPDT commands activate and deactivate data transfer on an established TCP connection; the t1, t2, t3 timers supervise the association |

**Example: EtherNet/IP Register Session (conceptual encapsulation exchange)**

```text
Client -> Server:  Command = 0x0065 (RegisterSession)
                   Session Handle = 0x00000000
                   Data: Protocol Version = 1, Options = 0

Server -> Client:  Command = 0x0065
                   Session Handle = 0x0A1B2C3D   (assigned by the server)
                   Status = 0x00000000 (success)

Subsequent requests (SendRRData / SendUnitData) carry Session Handle = 0x0A1B2C3D
```

The server assigns the Session Handle; the value shown is illustrative.

### Layer 6: Presentation Layer

#### Purpose

The Presentation layer ensures that information sent by the application layer of one system can be read by the application layer of another, by handling data syntax, encoding, transformation, and optionally compression and encryption.

#### Core Functions

- **Abstract vs. transfer syntax negotiation**: The abstract syntax describes data types independent of representation; the transfer syntax defines the actual bit-level encoding on the wire. Layer 6 negotiates a mutually supported transfer syntax.
- **Character encoding conversion**: For example ASCII, EBCDIC, UTF-8, UTF-16.
- **Data type and byte-order conversion**: Endianness, integer widths, floating-point formats.
- **Serialization and deserialization** (marshalling and unmarshalling) of structured data.
- **Compression**: Reducing payload size.
- **Encryption and decryption**: Confidentiality and integrity (in practice frequently implemented at other layers such as TLS at the Transport/Session boundary).

#### Abstract Syntax Notation One (ASN.1)

ASN.1 (ITU-T X.680 series) is the classic OSI presentation-layer notation. It describes data structures abstractly, and encoding rules produce the wire format:

| Encoding rule | Characteristics |
| --- | --- |
| BER (Basic Encoding Rules) | Tag-Length-Value (TLV), flexible, self-describing |
| DER (Distinguished Encoding Rules) | Deterministic subset of BER, used for X.509 certificates |
| PER (Packed Encoding Rules) | Compact, bit-oriented, uses schema knowledge |
| XER (XML Encoding Rules) | XML representation |

**Example: ASN.1 definition and BER encoding**

```asn1
SensorReading ::= SEQUENCE {
    sensorId    INTEGER (0..65535),
    value       INTEGER,
    valid       BOOLEAN
}
```

For `sensorId = 5`, `value = 300`, `valid = TRUE`, BER produces (hexadecimal):

```text
30 0B                  -- SEQUENCE, length 11
   02 01 05            -- INTEGER, length 1, value 5
   02 02 01 2C         -- INTEGER, length 2, value 300 (0x012C)
   01 01 FF            -- BOOLEAN, length 1, TRUE
```

The total is 2 + 3 + 4 + 3 = 12 bytes: a 2-byte SEQUENCE header plus a 10-byte body. The length octet `0B` should therefore read `0A` (10 body bytes). Correct encoding:

```text
30 0A 02 01 05 02 02 01 2C 01 01 FF
```

#### Byte Order and Data Representation in Industrial Protocols

| Protocol | Representation |
| --- | --- |
| Modbus | Big-endian for 16-bit registers; the order of 32-bit values spanning two registers (word order) is **not standardized** and varies by device vendor |
| EtherNet/IP and CIP | Little-endian |
| PROFINET | Big-endian (network byte order) for most protocol fields; cyclic IO data layout is defined by the device's GSD/GSDML |
| OPC UA Binary | Little-endian, with a defined built-in type system |
| DNP3 | Little-endian |
| IEC 60870-5-104 | Little-endian for information object addresses and values |
| MQTT | Big-endian for length fields; payload is opaque to the protocol |

**Example: Reading a 32-bit float from two Modbus registers (Python)**

```python
import struct

# Two 16-bit holding registers read from a device
regs = [0x41C8, 0x0000]   # Example values

# Big-endian word order ("ABCD")
raw = struct.pack(">HH", regs[0], regs[1])
value_abcd = struct.unpack(">f", raw)[0]
print(value_abcd)          # 25.0

# Word-swapped ("CDAB") -- common variant, device-dependent
raw = struct.pack(">HH", regs[1], regs[0])
value_cdab = struct.unpack(">f", raw)[0]
print(value_cdab)          # a different (usually wrong) value if the device uses ABCD
```

**Output**

```text
25.0
5.9e-41   (approximate; denormal value shown for illustration)
```

Word order must be confirmed from the device's documentation or by testing; behavior varies by vendor.

#### Serialization Formats in Industrial and IIoT Systems

| Format | Type | Typical use |
| --- | --- | --- |
| OPC UA Binary | Binary, typed | OPC UA client/server and PubSub (UADP) |
| JSON | Text | MQTT payloads, REST APIs, OPC UA JSON encoding |
| Protocol Buffers | Binary, schema-based | gRPC, custom telemetry |
| Sparkplug B (Protobuf payload over MQTT) | Binary, schema-based | Industrial MQTT with defined topic namespace and state management |
| CBOR | Binary, self-describing | Constrained devices |
| XML | Text | AutomationML, PLCopen XML, OPC UA XML encoding, device descriptions |

#### Security at the Presentation Function

Encryption, if treated as a presentation function, appears as follows:

- **TLS / DTLS** wrapping TCP/UDP (for OPC UA over HTTPS, MQTT over TLS on port 8883, Modbus/TCP Security on port 802).
- **OPC UA message security** (Sign, SignAndEncrypt) applied at the UA SecureChannel level, independent of the underlying transport.
- **DNP3 Secure Authentication (SAv5/SAv6)** providing challenge-response authentication (integrity/authentication rather than encryption).

### Layer 7: Application Layer

#### Purpose

The Application layer is the interface between network services and the application process. It provides services such as file transfer, remote data access, messaging, directory services, and network management. It is not the user application itself (such as a SCADA HMI), but the protocol services that application uses.

#### OSI Application Layer Structure

The OSI application layer is divided into:

- **ACSE** (Association Control Service Element): establishes and releases application associations.
- **CASE** (Common Application Service Elements): includes ROSE (Remote Operations Service Element) and RTSE (Reliable Transfer Service Element).
- **SASE** (Specific Application Service Elements): FTAM (file transfer), VT (virtual terminal), MMS (Manufacturing Message Specification), and others.

MMS (ISO 9506) is directly relevant to industrial systems and forms the basis of IEC 61850 client/server communication in substation automation.

#### Common Application-Layer Protocols

| Domain | Protocols |
| --- | --- |
| General IT | HTTP/HTTPS, FTP, SFTP, SSH, DNS, DHCP, SNMP, NTP, SMTP, Syslog |
| Fieldbus/Industrial Ethernet | Modbus, EtherNet/IP (CIP), PROFINET, EtherCAT, POWERLINK, BACnet, CC-Link IE |
| Supervisory/Telecontrol | DNP3, IEC 60870-5-101/104, IEC 61850 (MMS, GOOSE, Sampled Values) |
| IIoT/Integration | OPC UA, MQTT, AMQP, CoAP, Sparkplug |

#### Application-Layer Service Models

| Model | Description | Examples |
| --- | --- | --- |
| Client/Server (request/response) | Client initiates requests; server responds | Modbus, OPC UA Read/Write/Call, CIP explicit messaging |
| Publish/Subscribe | Producers publish to a broker or multicast group; subscribers receive by topic or data set | MQTT, OPC UA PubSub, DDS |
| Producer/Consumer | Data is produced once and consumed by multiple nodes | CIP implicit (I/O) messaging |
| Cyclic I/O exchange | Fixed-period exchange of process data | PROFINET RT/IRT, EtherCAT, EtherNet/IP implicit |
| Report-by-exception / event-driven | Only changes are transmitted | DNP3 unsolicited responses, IEC 104 spontaneous transmission |

#### Example: Modbus Application Data Unit (Read Holding Registers)

Modbus is a pure application-layer protocol: it defines function codes and data models, and relies entirely on lower layers for transport.

Request over Modbus/TCP (function code 0x03, read 2 registers starting at address 0x006B from unit 1):

```text
MBAP Header:
  Transaction ID  : 00 01
  Protocol ID     : 00 00
  Length          : 00 06
  Unit ID         : 01
PDU:
  Function Code   : 03
  Start Address   : 00 6B
  Quantity        : 00 02

Frame: 00 01 00 00 00 06 01 03 00 6B 00 02
```

Response:

```text
00 01 00 00 00 07 01 03 04 02 2B 00 00
                         ^  ^^^^^ ^^^^^
|  Reg 107 = 0x022B (555), Reg 108 = 0x0000
                         Byte count = 4
```

The Length field (`00 07`) counts the Unit ID, function code, byte count, and 4 data bytes: 1 + 1 + 1 + 4 = 7.

#### Example: MQTT Publish (Python, paho-mqtt)

```python
import json
import paho.mqtt.client as mqtt

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="press-01")
client.tls_set()                                   # Presentation/security function: TLS
client.connect("broker.plant.example", 8883, keepalive=60)   # Session: keep-alive
client.loop_start()

payload = json.dumps({"temp_c": 71.4, "state": "RUN"})       # Presentation: JSON serialization
client.publish("plant/line1/press01/telemetry", payload, qos=1, retain=False)  # Application service
```

This snippet shows all three upper-layer functions in a few lines: serialization (Presentation), keep-alive and client identity (Session), and topic-based publish semantics (Application). Parameter availability may vary across paho-mqtt versions.

#### Example: OPC UA Read (Python, asyncua)

```python
import asyncio
from asyncua import Client

async def main():
    async with Client(url="opc.tcp://192.168.10.20:4840") as client:
        node = client.get_node("ns=2;s=Line1.Press01.Temperature")
        value = await client.read_value()  # placeholder replaced below
        print(value)

asyncio.run(main())
```

Corrected read call (the node object performs the read):

```python
        value = await node.read_value()
```

**Output**

```text
71.4
```

The example assumes a reachable server exposing this node identifier; the address and NodeId are illustrative.

### Mapping Industrial Protocols to the Upper Layers

| Protocol | Session function | Presentation function | Application function |
| --- | --- | --- | --- |
| Modbus/TCP | TCP connection only; Transaction ID for matching | Big-endian 16-bit registers; no type system | Function codes (0x01, 0x03, 0x06, 0x10, ...) |
| EtherNet/IP | Register Session; CIP connections (Forward Open) | CIP data types, little-endian; EPATH encoding | CIP objects and services; explicit and implicit messaging |
| PROFINET | Application Relationship establishment | GSDML-defined IO data layout; big-endian | IO data, alarms, record data (acyclic read/write) |
| OPC UA | SecureChannel and Session services | UA Binary/JSON/XML encodings; built-in types | Attribute, Method, Subscription, Browse services |
| MQTT | Persistent session, keep-alive, will message | Payload opaque (JSON, Protobuf, Sparkplug B) | Publish, subscribe, retained messages, QoS levels |
| DNP3 | Data-link and application confirmation | Object/variation encoding, little-endian | Read, select-before-operate, unsolicited responses |
| IEC 61850 | MMS association (ACSE) | ASN.1 BER encoding of MMS PDUs | MMS services; GOOSE and SV bypass upper layers and map directly to Ethernet |

The last row illustrates a deliberate layering shortcut: GOOSE and Sampled Values are mapped directly onto Ethernet (EtherType 0x88B8 and 0x88BA respectively) to achieve low latency, skipping the Session and Transport layers.

### SVG Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="Arial, Helvetica, sans-serif">
<text x="320" y="24" font-size="16" font-weight="bold" text-anchor="middle">Upper OSI Layers and Their Functions (svg_diagram)</text>
<rect x="40" y="45" width="560" height="60" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="60" y="70" font-size="14" font-weight="bold">Layer 7: Application</text>
<text x="60" y="92" font-size="12">Services for applications: Modbus FCs, CIP services, OPC UA Read/Call, MQTT Publish</text>
<rect x="40" y="115" width="560" height="60" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="60" y="140" font-size="14" font-weight="bold">Layer 6: Presentation</text>
<text x="60" y="162" font-size="12">Data syntax: ASN.1 BER, UA Binary, JSON, Protobuf, byte order, encryption</text>
<rect x="40" y="185" width="560" height="60" fill="#fef3c7" stroke="#78350f" stroke-width="2" />
<text x="60" y="210" font-size="14" font-weight="bold">Layer 5: Session</text>
<text x="60" y="232" font-size="12">Dialogue control: Register Session, UA Session, MQTT persistent session, sync points</text>
<rect x="40" y="255" width="560" height="30" fill="#f3f4f6" stroke="#374151" stroke-width="2" />
<text x="320" y="275" font-size="12" text-anchor="middle">Layer 4: Transport (TCP / UDP)</text>
</svg>

### Troubleshooting and Analysis

| Symptom | Likely upper-layer cause | Diagnostic approach |
| --- | --- | --- |
| Garbled numeric values | Byte-order or word-order mismatch; wrong data type (signed vs. unsigned, scaling) | Capture traffic in Wireshark and compare raw registers with device documentation |
| Connection succeeds, requests rejected | Session not registered, session timed out, or authentication failure | Inspect session-establishment messages and status codes |
| Intermittent disconnects | Keep-alive or watchdog timeout too short; broker session expiry | Compare configured timeouts with observed network latency and jitter |
| Cannot decode payload | Unknown serialization (for example Sparkplug B Protobuf treated as JSON) | Identify payload encoding from topic namespace or protocol specification |
| TLS or secure channel failure | Certificate trust, clock skew, unsupported security policy | Check certificate chains, system time, and supported security policies on both ends |
| Exception response (Modbus) | Illegal function (01), illegal data address (02), illegal data value (03) | Verify function code and register map |

### Design Considerations

- Prefer protocols with explicit type systems (OPC UA) when semantic interoperability across vendors is required; simple protocols (Modbus) push interpretation burden onto the integrator.
- Decide where security is enforced (transport-level TLS versus protocol-native security) and ensure it is not double-applied or omitted.
- Set session and keep-alive timers consistently across clients, brokers, and firewalls; stateful firewalls may drop idle connections sooner than application timeouts.
- For deterministic control traffic, favor cyclic I/O protocols over polling-based request/response.
- Document endianness, scaling factors, and units in the interface specification; behavior may vary between device firmware versions.

**Conclusion**

The Session, Presentation, and Application layers define how industrial devices establish dialogues, agree on data formats, and expose services. Although the TCP/IP model merges them, analyzing industrial protocols through these three functions clarifies where problems arise: session lifecycle and timeouts, data encoding and byte order, and service semantics. Mastering this decomposition is essential for protocol selection, interoperability engineering, and troubleshooting.

**Related Topics**

- OSI vs. TCP/IP model comparison and protocol mapping
- Transport layer behavior (TCP vs. UDP) for industrial protocols
- ASN.1 encoding rules in depth (BER, DER, PER)
- OPC UA security architecture (SecureChannel, certificates, user tokens)
- MQTT 5.0 features and Sparkplug B specification
- Industrial cybersecurity (IEC 62443) applied to application-layer protocols
- Wireshark dissection of Modbus, CIP, PROFINET, and MQTT
- IEC 61850 communication profiles (MMS, GOOSE, Sampled Values)