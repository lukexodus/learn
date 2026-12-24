## RTPS Wire Protocol and Discovery


### Overview

**RTPS (Real-Time Publish-Subscribe)**, published by the Object Management Group (OMG) as **DDSI-RTPS**, is the interoperability wire protocol of the **Data Distribution Service (DDS)**. DDS is a data-centric publish-subscribe middleware standard. Applications exchange typed samples through DataWriters and DataReaders on named Topics, and each exchange is governed by Quality of Service (QoS) policies such as reliability, durability, and deadline. RTPS defines the bytes sent between DDS implementations and the protocols that make endpoints find each other and deliver data reliably. DDSI-RTPS 2.5 is the latest revision I am aware of, so verify the current revision at omg.org.

RTPS was designed around these constraints:

- It runs over **unreliable datagram transports** (UDP/IP is the mandatory baseline), so it supplies its own reliability layer.
- It supports **multicast and unicast** with no broker.
- It must work for both **best-effort sensor streams** and **reliable, ordered, late-joiner-aware state** distribution.
- Different vendors' implementations must **interoperate** at the byte level, including discovery.

**Key Points**

- RTPS has four parts: the **entity model** (Participants, Writers, Readers, history caches), the **message format** (header plus typed submessages), the **behavior** (best-effort and reliable state machines), and the **discovery protocols** (SPDP and SEDP).
- Discovery data and user data use the same mechanism. Discovery messages are ordinary RTPS samples published by built-in endpoints with well-known identifiers.
- RTPS defines transport-agnostic messages. The standard **UDP/IP platform mapping** defines the well-known ports and locator formats. Shared memory, TCP, and TLS transports are vendor extensions.
- RTPS defines behavior and bytes. It does not guarantee bounded latency. Real-time performance depends on the implementation, OS, and network.

### Protocol Layering

```mermaid
flowchart TB
    APP["Application<br/>DDS API: DataWriter, DataReader, QoS"]
    DCPS["DDS layer<br/>Topics, instances, QoS matching, listeners"]
    RTPSB["RTPS behavior<br/>Writer and Reader state machines<br/>best-effort and reliable"]
    DISC["RTPS discovery<br/>SPDP and SEDP built-in endpoints"]
    MSG["RTPS message module<br/>Header, submessages, CDR payloads"]
    PSM["Platform-specific mapping<br/>UDP/IP ports and locators"]
    NET["Network<br/>UDP unicast and multicast<br/>vendor extensions: TCP, shared memory"]

    APP --> DCPS
    DCPS --> RTPSB
    DCPS --> DISC
    RTPSB --> MSG
    DISC --> MSG
    MSG --> PSM
    PSM --> NET
```

### RTPS Entity Model

#### Mapping from DDS

| DDS concept | RTPS concept |
| --- | --- |
| DomainParticipant | RTPS **Participant** (a container of Endpoints with a GUID prefix) |
| DataWriter | RTPS **Writer** (with a `WriterHistoryCache`) |
| DataReader | RTPS **Reader** (with a `ReaderHistoryCache`) |
| Publisher / Subscriber | Optional **groups** (a group GUID can appear in discovery data) |
| Topic | No RTPS entity. The topic name and type name travel in endpoint discovery data. |
| Sample write, dispose, unregister | A **CacheChange** of kind `ALIVE`, `NOT_ALIVE_DISPOSED`, or `NOT_ALIVE_UNREGISTERED` |
| Instance (key) | A 16-byte **InstanceHandle** (key hash) |

#### Endpoint Classes

| RTPS class | Tracks remote peers as | Reliability | Typical use |
| --- | --- | --- | --- |
| **StatelessWriter** | `ReaderLocator` (address only) | Best-effort | SPDP announcements |
| **StatefulWriter** | `ReaderProxy` per matched reader | Best-effort or reliable | SEDP, liveliness, user writers |
| **StatelessReader** | Nothing | Best-effort | SPDP reception from any source |
| **StatefulReader** | `WriterProxy` per matched writer | Best-effort or reliable | SEDP, liveliness, user readers |

Many implementations use stateful endpoints even for best-effort user data, so the classes above describe the specification's model rather than a required code structure.

#### Configurable Endpoint Attributes

| Attribute | Applies to | Meaning |
| --- | --- | --- |
| `topicKind` | Writer, Reader | `NO_KEY` or `WITH_KEY` |
| `reliabilityLevel` | Writer, Reader | `BEST_EFFORT` or `RELIABLE` |
| `unicastLocatorList`, `multicastLocatorList` | Writer, Reader | Addresses on which the endpoint receives traffic |
| `pushMode` | Writer | If true, send new data immediately. If false, announce availability and send only on request. |
| `heartbeatPeriod` | Reliable writer | Interval between periodic HEARTBEATs |
| `nackResponseDelay` | Reliable writer | Delay before answering an ACKNACK with retransmissions |
| `nackSuppressionDuration` | Reliable writer | Window during which new NACKs for just-resent samples are ignored |
| `heartbeatResponseDelay` | Reliable reader | Delay before replying to a HEARTBEAT |
| `heartbeatSuppressionDuration` | Reliable reader | Window during which further HEARTBEATs are ignored |
| `expectsInlineQos` | Reader | Whether the reader requires inline QoS in every DATA |

Default values are implementation-specific, so consult your vendor's documentation.

### Identifiers and Primitive Types

#### GUID

Every Participant and Endpoint has a 16-byte **GUID** (Globally Unique Identifier):

$$\text{GUID} = \underbrace{\text{GuidPrefix}}_{12\ \text{bytes}} \,\|\, \underbrace{\text{EntityId}}_{4\ \text{bytes}}$$

All endpoints in a Participant share the Participant's `GuidPrefix`. How the prefix is generated is vendor-specific (commonly derived from host, process, and a counter), but it must be unique within the domain. A restarted process gets a new prefix, so remote peers see it as a new participant.

The 4-byte `EntityId` is a 3-byte `entityKey` plus a 1-byte `entityKind`. The top two bits of the kind select the namespace (`00` user-defined, `11` built-in, `01` vendor-specific) and the low six bits select the entity type.

| Low bits of kind | Entity type |
| --- | --- |
| `0x01` | Participant |
| `0x02` | Writer with key |
| `0x03` | Writer, no key |
| `0x04` | Reader, no key |
| `0x07` | Reader with key |
| `0x08` / `0x09` | Writer group / Reader group |

#### Well-Known EntityIds

| Built-in endpoint | Writer | Reader |
| --- | --- | --- |
| Participant itself | `00 00 01 c1` | n/a |
| SPDP (participant discovery) | `00 01 00 c2` | `00 01 00 c7` |
| SEDP publications | `00 00 03 c2` | `00 00 03 c7` |
| SEDP subscriptions | `00 00 04 c2` | `00 00 04 c7` |
| SEDP topics (optional, rarely used) | `00 00 02 c2` | `00 00 02 c7` |
| Participant message (liveliness) | `00 02 00 c2` | `00 02 00 c7` |
| Unknown / wildcard | `00 00 00 00` | `00 00 00 00` |

DDS-Security adds secure variants of these endpoints (for authentication handshakes, key exchange, and protected discovery).

#### Other Primitive Types

| Type | Layout | Notes |
| --- | --- | --- |
| `ProtocolVersion` | 2 bytes: major, minor | Receivers accept the same major version. |
| `VendorId` | 2 bytes | Assigned by OMG, for example `0x0101` RTI Connext, `0x0103` OpenDDS, `0x010F` eProsima Fast DDS, `0x0110` Eclipse Cyclone DDS. Verify against the OMG registry. |
| `SequenceNumber_t` | `int32 high` + `uint32 low` (64-bit value) | Per-writer, starts at 1, strictly increasing. `SEQUENCENUMBER_UNKNOWN` is `{-1, 0}`. |
| `SequenceNumberSet` | `bitmapBase` (SN), `numBits` (uint32, at most 256), bitmap words | Bit 0 corresponds to `bitmapBase` and is the **most significant bit** of the first 32-bit word. |
| `FragmentNumberSet` | Same shape, fragment numbers (uint32) | Fragment numbers start at 1. |
| `Count_t` | `int32` | Monotonic per sender per message type, used to detect duplicate or reordered ACKNACK, HEARTBEAT, and NACK_FRAG messages. |
| `Time_t` / `Duration_t` | `int32 seconds` + `uint32 fraction` | Fraction is in units of $2^{-32}$ s. |
| `Locator_t` | `int32 kind`, `uint32 port`, 16-byte address | Kinds: UDPv4 = 1, UDPv6 = 2. Other kinds are vendor-defined. |

A sample is uniquely identified by the pair (writer GUID, sequence number). The size of a `SequenceNumberSet` with $n$ bits is

$$S_{\text{SNSet}} = 12 + 4\left\lceil \frac{n}{32} \right\rceil \ \text{bytes}$$

### Message Format

#### Layout

An **RTPS Message** is one datagram payload: a fixed 20-byte header followed by one or more **submessages**. Each submessage begins on a 4-byte boundary and starts with a 4-byte submessage header.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 360" width="860" height="360" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>RTPS Message Layout (svg_diagram)</title>
<rect x="1" y="1" width="858" height="358" rx="12" fill="#fafafa" stroke="#999" />
<text x="430" y="26" text-anchor="middle" font-weight="bold" font-size="15" fill="#222">RTPS Message Layout (svg_diagram)</text>
<text x="430" y="46" text-anchor="middle" fill="#555">One RTPS Message = Header + one or more Submessages, carried in a single datagram</text>

<text x="30" y="76" font-weight="bold" fill="#222">Message</text>

<rect x="30" y="84" width="170" height="44" rx="6" fill="`#e8f1fb`" stroke="`#3b78c2`" />

<text x="115" y="104" text-anchor="middle" font-weight="bold" fill="#222">Header</text>

<text x="115" y="120" text-anchor="middle" font-size="11" fill="#555">20 bytes</text>

<rect x="210" y="84" width="130" height="44" rx="6" fill="`#fff4e0`" stroke="`#d08a1f`" />

<text x="275" y="104" text-anchor="middle" font-weight="bold" fill="#222">INFO_TS</text>

<text x="275" y="120" text-anchor="middle" font-size="11" fill="#555">source timestamp</text>

<rect x="350" y="84" width="260" height="44" rx="6" fill="`#e9f7ec`" stroke="`#2e8b57`" />

<text x="480" y="104" text-anchor="middle" font-weight="bold" fill="#222">DATA</text>

<text x="480" y="120" text-anchor="middle" font-size="11" fill="#555">sample, or key plus status</text>

<rect x="620" y="84" width="210" height="44" rx="6" fill="`#f3f3d8`" stroke="`#a0a030`" />

<text x="725" y="104" text-anchor="middle" font-weight="bold" fill="#222">HEARTBEAT</text>

<text x="725" y="120" text-anchor="middle" font-size="11" fill="#555">optional piggyback</text>

<text x="30" y="156" font-weight="bold" fill="#222">Header fields</text>

<rect x="30" y="164" width="110" height="40" rx="6" fill="`#ffffff`" stroke="`#3b78c2`" />

<text x="85" y="182" text-anchor="middle" fill="#222">'RTPS'</text>

<text x="85" y="197" text-anchor="middle" font-size="11" fill="#555">4 B</text>

<rect x="140" y="164" width="120" height="40" rx="6" fill="`#ffffff`" stroke="`#3b78c2`" />

<text x="200" y="182" text-anchor="middle" fill="#222">ProtocolVersion</text>

<text x="200" y="197" text-anchor="middle" font-size="11" fill="#555">2 B</text>

<rect x="260" y="164" width="90" height="40" rx="6" fill="`#ffffff`" stroke="`#3b78c2`" />

<text x="305" y="182" text-anchor="middle" fill="#222">VendorId</text>

<text x="305" y="197" text-anchor="middle" font-size="11" fill="#555">2 B</text>

<rect x="350" y="164" width="240" height="40" rx="6" fill="`#ffffff`" stroke="`#3b78c2`" />

<text x="470" y="182" text-anchor="middle" fill="#222">GuidPrefix of sending participant</text>

<text x="470" y="197" text-anchor="middle" font-size="11" fill="#555">12 B</text>

<text x="30" y="232" font-weight="bold" fill="#222">Submessage header and DATA body</text>

<rect x="30" y="240" width="44" height="44" rx="4" fill="`#fff4e0`" stroke="`#d08a1f`" />

<text x="52" y="259" text-anchor="middle" font-size="11" fill="#222">id</text>

<text x="52" y="274" text-anchor="middle" font-size="10" fill="#555">1 B</text>

<rect x="74" y="240" width="44" height="44" rx="4" fill="`#fff4e0`" stroke="`#d08a1f`" />

<text x="96" y="259" text-anchor="middle" font-size="11" fill="#222">flags</text>

<text x="96" y="274" text-anchor="middle" font-size="10" fill="#555">1 B</text>

<rect x="118" y="240" width="86" height="44" rx="4" fill="`#fff4e0`" stroke="`#d08a1f`" />

<text x="161" y="257" text-anchor="middle" font-size="10" fill="#222">octetsTo</text>

<text x="161" y="270" text-anchor="middle" font-size="10" fill="#222">NextHeader</text>

<text x="161" y="281" text-anchor="middle" font-size="9" fill="#555">2 B</text>

<rect x="204" y="240" width="64" height="44" rx="4" fill="`#e9f7ec`" stroke="`#2e8b57`" />

<text x="236" y="257" text-anchor="middle" font-size="10" fill="#222">extra</text>

<text x="236" y="270" text-anchor="middle" font-size="10" fill="#222">Flags</text>

<text x="236" y="281" text-anchor="middle" font-size="9" fill="#555">2 B</text>

<rect x="268" y="240" width="80" height="44" rx="4" fill="`#e9f7ec`" stroke="`#2e8b57`" />

<text x="308" y="257" text-anchor="middle" font-size="10" fill="#222">octetsTo</text>

<text x="308" y="270" text-anchor="middle" font-size="10" fill="#222">InlineQos</text>

<text x="308" y="281" text-anchor="middle" font-size="9" fill="#555">2 B</text>

<rect x="348" y="240" width="76" height="44" rx="4" fill="`#e9f7ec`" stroke="`#2e8b57`" />

<text x="386" y="260" text-anchor="middle" font-size="11" fill="#222">readerId</text>

<text x="386" y="274" text-anchor="middle" font-size="10" fill="#555">4 B</text>

<rect x="424" y="240" width="76" height="44" rx="4" fill="`#e9f7ec`" stroke="`#2e8b57`" />

<text x="462" y="260" text-anchor="middle" font-size="11" fill="#222">writerId</text>

<text x="462" y="274" text-anchor="middle" font-size="10" fill="#555">4 B</text>

<rect x="500" y="240" width="76" height="44" rx="4" fill="`#e9f7ec`" stroke="`#2e8b57`" />

<text x="538" y="260" text-anchor="middle" font-size="11" fill="#222">writerSN</text>

<text x="538" y="274" text-anchor="middle" font-size="10" fill="#555">8 B</text>

<rect x="576" y="240" width="100" height="44" rx="4" fill="`#f3f3d8`" stroke="`#a0a030`" />

<text x="626" y="260" text-anchor="middle" font-size="11" fill="#222">inlineQos</text>

<text x="626" y="274" text-anchor="middle" font-size="10" fill="#555">optional (Q flag)</text>

<rect x="676" y="240" width="154" height="44" rx="4" fill="`#e8f1fb`" stroke="`#3b78c2`" />

<text x="753" y="260" text-anchor="middle" font-size="11" fill="#222">serializedPayload</text>

<text x="753" y="274" text-anchor="middle" font-size="10" fill="#555">4 B encapsulation + data</text>

<line x1="30" y1="294" x2="204" y2="294" stroke="#d08a1f" stroke-width="2" />
<text x="117" y="310" text-anchor="middle" font-size="11" fill="#8a5a00">Submessage header (4 B)</text>
<line x1="204" y1="294" x2="830" y2="294" stroke="#2e8b57" stroke-width="2" />
<text x="517" y="310" text-anchor="middle" font-size="11" fill="#1e6b41">DATA submessage body</text>
<text x="430" y="340" text-anchor="middle" font-size="11" fill="#555">Endianness is set per submessage by flag bit E. Submessages start on 4-byte boundaries.</text>
</svg>

#### Message Header

| Offset | Size | Field | Notes |
| --- | --- | --- | --- |
| 0 | 4 | Magic | ASCII `R`, `P`, `T`, `S` |
| 4 | 2 | ProtocolVersion | For example `2.3` |
| 6 | 2 | VendorId | Identifies the sending implementation |
| 8 | 12 | GuidPrefix | Participant that sent the message |

#### Submessage Header

| Offset | Size | Field | Notes |
| --- | --- | --- | --- |
| 0 | 1 | `submessageId` | Kind of submessage |
| 1 | 1 | `flags` | Bit 0 (`E`) = 1 means little-endian. Remaining bits are kind-specific. |
| 2 | 2 | `octetsToNextHeader` | Body length. If 0 and the kind is neither `PAD` nor `INFO_TS`, the submessage extends to the end of the message. |

Receivers skip submessages they do not understand using `octetsToNextHeader`. This makes the protocol forward-compatible within a major version.

#### Submessage Catalog

| ID | Name | Direction | Purpose |
| --- | --- | --- | --- |
| `0x01` | `PAD` | any | Alignment padding |
| `0x06` | `ACKNACK` | Reader to Writer | Acknowledges received samples and requests missing ones |
| `0x07` | `HEARTBEAT` | Writer to Reader | Announces the range of available sequence numbers |
| `0x08` | `GAP` | Writer to Reader | Declares sequence numbers irrelevant (filtered, overwritten, expired) |
| `0x09` | `INFO_TS` | Writer to Reader | Source timestamp for following submessages |
| `0x0C` | `INFO_SRC` | any | Overrides the source for following submessages (used by routers and bridges) |
| `0x0D` | `INFO_REPLY_IP4` | Writer to Reader | Reply locator (IPv4 only, legacy) |
| `0x0E` | `INFO_DST` | any | Specifies the destination participant (`GuidPrefix`) |
| `0x0F` | `INFO_REPLY` | Writer to Reader | Reply locator lists |
| `0x12` | `NACK_FRAG` | Reader to Writer | Requests missing fragments |
| `0x13` | `HEARTBEAT_FRAG` | Writer to Reader | Announces available fragments of a sample |
| `0x15` | `DATA` | Writer to Reader | Carries a sample, or a key plus status for dispose/unregister |
| `0x16` | `DATA_FRAG` | Writer to Reader | Carries one or more fragments of a large sample |
| `0x30` to `0x34` | `SEC_BODY`, `SEC_PREFIX`, `SEC_POSTFIX`, `SRTPS_PREFIX`, `SRTPS_POSTFIX` | any | DDS-Security protection wrappers |

IDs `0x80` to `0xFF` are reserved for vendor-specific submessages.

#### Receiver State and Submessage Order

A receiver processes submessages in order and keeps interpreter state (source version, vendor, GUID prefix, destination GUID prefix, reply locators, timestamp). `INFO_*` submessages **modify state for the submessages that follow them**. For example, an `INFO_TS` stamps the next DATA, and an `INFO_DST` restricts the following submessages to one participant. This is why a typical message looks like `INFO_TS`, `DATA`, optional `HEARTBEAT`.

#### DATA

| Field | Size | Notes |
| --- | --- | --- |
| `extraFlags` | 2 | Reserved |
| `octetsToInlineQos` | 2 | Bytes from after this field to the start of inline QoS (or payload if none). Normally 16. |
| `readerId` | 4 | Target reader, or `ENTITYID_UNKNOWN` for all matching readers |
| `writerId` | 4 | Source writer |
| `writerSN` | 8 | Sequence number |
| `inlineQos` | variable | `ParameterList`, present if flag `Q` |
| `serializedPayload` | variable | Present if flag `D` or `K` |

| Flag bit | Mask | Meaning |
| --- | --- | --- |
| `E` | `0x01` | Little-endian |
| `Q` | `0x02` | Inline QoS present |
| `D` | `0x04` | Data present (serialized sample) |
| `K` | `0x08` | Key present (serialized key only) |
| `N` | `0x10` | Non-standard payload (RTPS 2.4 and later) |

`D` and `K` are mutually exclusive in a conforming message. A dispose or unregister is typically sent either as `K` with the serialized key, or with no payload and an inline QoS carrying `PID_KEY_HASH` and `PID_STATUS_INFO`.

#### DATA_FRAG

`DATA_FRAG` has the same first fields as `DATA` followed by `fragmentStartingNum` (uint32), `fragmentsInSubmessage` (uint16), `fragmentSize` (uint16), and `sampleSize` (uint32). Flags are `E` (`0x01`), `Q` (`0x02`), and `K` (`0x04`). There is no `D` flag because payload bytes are always present. Fixed overhead is 36 bytes including the submessage header.

#### HEARTBEAT

| Field | Size | Notes |
| --- | --- | --- |
| `readerId`, `writerId` | 4 + 4 | `readerId` may be `ENTITYID_UNKNOWN` to address all readers |
| `firstSN`, `lastSN` | 8 + 8 | Range of samples still available in the writer's history |
| `count` | 4 | Monotonic count |

The HEARTBEAT submessage is 32 bytes including its header. If the writer has nothing available, `lastSN = firstSN - 1`.

| Flag | Mask | Meaning |
| --- | --- | --- |
| `E` | `0x01` | Little-endian |
| `F` (Final) | `0x02` | Set: the reader need not answer unless it is missing samples. Cleared: the reader must answer with an ACKNACK, even if it has everything. |
| `L` (Liveliness) | `0x04` | The heartbeat asserts writer liveliness and does not solicit acknowledgement. |

A sample with sequence number below `firstSN` can no longer be recovered, so a reader treats it as lost (`SAMPLE_LOST` in DDS terms).

#### ACKNACK

| Field | Size | Notes |
| --- | --- | --- |
| `readerId`, `writerId` | 4 + 4 |  |
| `readerSNState` | $12 + 4\lceil n/32 \rceil$ | `bitmapBase` = first sequence number **not yet** received. Everything below it is acknowledged. Each set bit marks a missing sequence number. |
| `count` | 4 |  |

The submessage size is $28 + 4\lceil n/32 \rceil$ bytes for $n$ bitmap bits. Setting `numBits = 0` produces a pure positive acknowledgement. The `F` flag (`0x02`) indicates whether a response from the writer is required, and exact usage is defined by the reader state machine and varies somewhat across implementations.

A missing-sample request for sequence number 2 with `bitmapBase = 2` has `numBits = 1` and bitmap word `0x80000000`, since bit 0 is the most significant bit.

#### GAP

`GAP` carries `readerId`, `writerId`, `gapStart` (a sequence number), and `gapList` (a `SequenceNumberSet`). All sequence numbers from `gapStart` up to `gapList.bitmapBase - 1`, plus the set bits in `gapList`, are declared irrelevant. A writer sends GAP when samples were removed from its history (overwritten, lifespan-expired), when a writer-side content filter excluded them for that reader, or when otherwise irrelevant to that reader. It lets the reader advance without waiting for retransmissions that will never come.

#### INFO_TS, INFO_DST, INFO_SRC

| Submessage | Body | Flags |
| --- | --- | --- |
| `INFO_TS` | `Time_t timestamp` (8 B), omitted if `I` set | `E`, `I` (`0x02`, invalidate: following submessages have no timestamp) |
| `INFO_DST` | `GuidPrefix` (12 B) | `E` |
| `INFO_SRC` | 4 unused, `ProtocolVersion`, `VendorId`, `GuidPrefix` | `E` |
| `INFO_REPLY` | Unicast locator list, optional multicast locator list | `E`, `M` (`0x02`, multicast list present) |

#### NACK_FRAG and HEARTBEAT_FRAG

`HEARTBEAT_FRAG` carries `readerId`, `writerId`, `writerSN`, `lastFragmentNum`, and `count`. `NACK_FRAG` carries `readerId`, `writerId`, `writerSN`, a `FragmentNumberSet` of missing fragments, and `count`. Both have only the `E` flag.

#### Serialized Payload and Encapsulation

The payload begins with a 4-byte **encapsulation header**: a 2-byte representation identifier plus a 2-byte options field. The low bits of the options field indicate how many padding bytes the serializer appended at the end.

| Identifier | Meaning |
| --- | --- |
| `0x0000` / `0x0001` | `CDR_BE` / `CDR_LE` (XCDR1 plain) |
| `0x0002` / `0x0003` | `PL_CDR_BE` / `PL_CDR_LE` (XCDR1 parameter list, used for discovery data and mutable types) |
| `0x0010` / `0x0011` | `CDR2_BE` / `CDR2_LE` (XCDR2 final) |
| `0x0012` / `0x0013` | `D_CDR2_BE` / `D_CDR2_LE` (XCDR2 delimited, appendable types) |
| `0x0014` / `0x0015` | `PL_CDR2_BE` / `PL_CDR2_LE` (XCDR2 parameter list, mutable types) |

**CDR (Common Data Representation)** aligns each primitive to its natural size relative to the start of the data stream (XCDR1 aligns 8-byte values to 8, XCDR2 caps alignment at 4). Field ordering therefore affects wire size.

#### ParameterList, Inline QoS, and Key Hash

A **ParameterList** is a sequence of (`pid` uint16, `length` uint16, value padded to 4 bytes) entries ended by `PID_SENTINEL` (`0x0001`). Two bits of the `pid` have special meaning:

- Bit 14 (`0x4000`) is the **must-understand** flag. A receiver that does not recognize such a parameter must reject the entire data item.
- Bit 15 (`0x8000`) marks **vendor-specific** parameters, which other vendors may ignore.

Unrecognized ordinary parameters are skipped, which is how discovery data remains interoperable across revisions.

Common inline QoS parameters:

| Parameter | Role |
| --- | --- |
| `PID_KEY_HASH` (`0x0070`) | 16-byte instance identifier: the big-endian CDR key if it fits in 16 bytes (zero-padded), otherwise its MD5 hash. Lets readers identify the instance without deserializing. |
| `PID_STATUS_INFO` (`0x0071`) | 4-byte field whose last byte carries flags: `DISPOSED` (`0x01`), `UNREGISTERED` (`0x02`), `FILTERED` (`0x04`) |
| `PID_TOPIC_NAME` (`0x0005`), `PID_TYPE_NAME` (`0x0007`) | Sometimes included for readers that cannot rely on discovery |

#### Worked Example: Decoding a Real Message

This 76-byte message carries one best-effort sample of a keyless type with the fields `int32 id` and `double value`. The values are illustrative.

| Offset | Bytes | Field | Meaning |
| --- | --- | --- | --- |
| 0 | `52 54 50 53` | Magic | `RTPS` |
| 4 | `02 03` | ProtocolVersion | 2.3 |
| 6 | `01 0f` | VendorId | `0x010F` |
| 8 | `01 0f 7a 3c 00 00 12 34 00 00 00 01` | GuidPrefix | Sending participant |
| 20 | `09` | submessageId | `INFO_TS` |
| 21 | `01` | flags | `E` set (little-endian) |
| 22 | `08 00` | octetsToNextHeader | 8 |
| 24 | `a0 f1 e2 68` | seconds | `0x68E2F1A0` |
| 28 | `00 00 00 40` | fraction | `0x40000000`, which is 0.25 s |
| 32 | `15` | submessageId | `DATA` |
| 33 | `05` | flags | `E` and `D` set |
| 34 | `28 00` | octetsToNextHeader | 40 |
| 36 | `00 00` | extraFlags |  |
| 38 | `10 00` | octetsToInlineQos | 16 |
| 40 | `00 00 00 00` | readerId | `ENTITYID_UNKNOWN` |
| 44 | `00 00 12 03` | writerId | Key `000012`, kind `0x03` (user writer, no key) |
| 48 | `00 00 00 00` | writerSN high | 0 |
| 52 | `2a 00 00 00` | writerSN low | 42 |
| 56 | `00 01 00 00` | Encapsulation | `CDR_LE`, options 0 |
| 60 | `07 00 00 00` | `id` | 7 |
| 64 | `00 00 00 00` | padding | Aligns the double to 8 within the CDR stream |
| 68 | `00 00 00 00 00 00 f8 3f` | `value` | 1.5 |

**Example**

A minimal Python parser for the structure above. It is a teaching sketch and does not handle security wrappers, inline QoS contents, or malformed input.

```python
import struct

SUBMESSAGES = {
    0x01: "PAD", 0x06: "ACKNACK", 0x07: "HEARTBEAT", 0x08: "GAP",
    0x09: "INFO_TS", 0x0C: "INFO_SRC", 0x0D: "INFO_REPLY_IP4",
    0x0E: "INFO_DST", 0x0F: "INFO_REPLY", 0x12: "NACK_FRAG",
    0x13: "HEARTBEAT_FRAG", 0x15: "DATA", 0x16: "DATA_FRAG",
    0x30: "SEC_BODY", 0x31: "SEC_PREFIX", 0x32: "SEC_POSTFIX",
    0x33: "SRTPS_PREFIX", 0x34: "SRTPS_POSTFIX",
}
ENCAPSULATIONS = {
    b"\x00\x00": "CDR_BE", b"\x00\x01": "CDR_LE",
    b"\x00\x02": "PL_CDR_BE", b"\x00\x03": "PL_CDR_LE",
    b"\x00\x10": "CDR2_BE", b"\x00\x11": "CDR2_LE",
    b"\x00\x12": "D_CDR2_BE", b"\x00\x13": "D_CDR2_LE",
    b"\x00\x14": "PL_CDR2_BE", b"\x00\x15": "PL_CDR2_LE",
}


def parse_rtps(msg: bytes) -> None:
    if len(msg) < 20 or msg[:4] != b"RTPS":
        raise ValueError("not an RTPS message")
    print(f"RTPS {msg[4]}.{msg[5]} vendor=0x{msg[6:8].hex()} "
          f"guid_prefix={msg[8:20].hex()}")
    off = 20
    while off + 4 <= len(msg):
        sid, flags = msg[off], msg[off + 1]
        endian = "<" if flags & 0x01 else ">"
        (length,) = struct.unpack_from(endian + "H", msg, off + 2)
        body_off = off + 4
        # length 0 means "extends to end of message", except PAD and INFO_TS
        if length == 0 and sid not in (0x01, 0x09):
            length = len(msg) - body_off
        body = msg[body_off:body_off + length]
        line = f"  {SUBMESSAGES.get(sid, hex(sid)):<10} flags=0x{flags:02x} len={length}"

        if sid == 0x09 and not flags & 0x02:            # INFO_TS, I flag clear
            sec, frac = struct.unpack_from(endian + "iI", body, 0)
            line += f" time={sec + frac / 2**32:.3f}s"
        elif sid == 0x15:                                # DATA
            (octets_to_qos,) = struct.unpack_from(endian + "H", body, 2)
            hi, lo = struct.unpack_from(endian + "iI", body, 12)
            line += (f" reader={body[4:8].hex()} writer={body[8:12].hex()}"
                     f" sn={(hi \<\< 32) | lo}")
            payload = body[4 + octets_to_qos:]
            if flags & 0x02:                             # Q flag
                line += " inlineQos=yes"
            elif flags & 0x0C:                           # D or K flag
                encap = ENCAPSULATIONS.get(payload[:2], payload[:2].hex())
                line += f" encap={encap} payload_bytes={len(payload) - 4}"
        print(line)
        off = body_off + length


raw = bytes.fromhex(
    "52545053 0203 010f 010f7a3c0000123400000001"        # header
    "09 01 0800 a0f1e268 00000040"                       # INFO_TS
    "15 05 2800 0000 1000 00000000 00001203 00000000 2a000000"  # DATA fixed part
    "00010000 07000000 00000000 000000000000f83f"        # payload
)
parse_rtps(raw)
```

**Output**

```text
RTPS 2.3 vendor=0x010f guid_prefix=010f7a3c0000123400000001
  INFO_TS    flags=0x01 len=8 time=1759703456.250s
  DATA       flags=0x05 len=40 reader=00000000 writer=00001203 sn=42 encap=CDR_LE payload_bytes=16
```

#### Wire Overhead

For a DATA message preceded by an `INFO_TS`, with $s$ bytes of serialized data, the RTPS message is

$$S_{\text{RTPS}} = \underbrace{20}_{\text{header}} + \underbrace{12}_{\text{INFO\_TS}} + \underbrace{24}_{\text{DATA fixed}} + \underbrace{4}_{\text{encapsulation}} + s = 60 + s$$

On IPv4/UDP, add 28 bytes, giving $88 + s$ bytes per datagram. A piggybacked HEARTBEAT adds 32 bytes, and an `INFO_DST` adds 16. For small control samples (tens of bytes), protocol overhead dominates. Batching several submessages in one datagram (supported by some vendors) amortizes the 20-byte header and the UDP/IP cost.

### UDP/IP Transport Mapping

#### Well-Known Ports

The standard UDP/IP mapping derives port numbers from the **domain ID** $D$ and a per-host **participant ID** $P$:

$$\begin{aligned}
\text{port}_{\text{discovery, multicast}} &= PB + DG \cdot D + d_0 \\
\text{port}_{\text{discovery, unicast}} &= PB + DG \cdot D + d_1 + PG \cdot P \\
\text{port}_{\text{user, multicast}} &= PB + DG \cdot D + d_2 \\
\text{port}_{\text{user, unicast}} &= PB + DG \cdot D + d_3 + PG \cdot P
\end{aligned}$$

The default parameters are $PB = 7400$, $DG = 250$, $PG = 2$, $d_0 = 0$, $d_1 = 10$, $d_2 = 1$, $d_3 = 11$. The default discovery multicast group is `239.255.0.1`.

| Domain $D$ | Participant $P$ | Discovery multicast | Discovery unicast | User multicast | User unicast |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 7400 | 7410 | 7401 | 7411 |
| 0 | 1 | 7400 | 7412 | 7401 | 7413 |
| 1 | 0 | 7650 | 7660 | 7651 | 7661 |
| 5 | 2 | 8650 | 8664 | 8651 | 8665 |

Consequences of these formulas:

- The highest usable domain ID with default parameters is 232, because ports are 16-bit.
- Each participant on a host claims the next free `participantId`, found by trying to bind its unicast ports. With default parameters this allows roughly 120 participants per host per domain (IDs 0 to 119) before ranges overlap the next domain.
- A firewall must allow the whole UDP range for the domain, for example `udp portrange 7400-7649` for domain 0.
- Operating systems may use ephemeral ports in overlapping ranges, so very high domain IDs can collide with other traffic. Lower domain IDs are safer for portability.

#### Locators and Multicast

Each endpoint advertises **unicast** and optionally **multicast locator lists** (address, port, kind) in discovery data, and peers send to those. Two locator sets exist per participant:

- **Metatraffic locators** receive discovery (SPDP and SEDP) and liveliness traffic.
- **Default locators** receive user data, used by endpoints that do not list their own.

Multicast reduces sender load when many readers receive the same data. On Wi-Fi, multicast is often sent at a low basic rate, buffered by access points until the DTIM interval, or dropped, so unicast is generally preferable on wireless links.

#### Message Size

An IPv4 UDP payload can reach at most 65507 bytes. Larger limits are set per implementation (a configured maximum message size). Samples larger than that limit use `DATA_FRAG` (see Fragmentation). Keeping messages below the path MTU avoids IP-level fragmentation, where the loss of one IP fragment discards the whole datagram.

### Reliability Protocol

#### Best-Effort

A best-effort writer sends `DATA` and keeps no per-reader state. A best-effort reader accepts what arrives and detects gaps by sequence number but never requests repair. Out-of-order or older samples are discarded when they have a lower sequence number than one already accepted.

#### Reliable: Message Exchange

A reliable writer retains samples in its history cache, advertises its available range using HEARTBEAT, and retransmits what readers report missing in ACKNACK.

```mermaid
sequenceDiagram
    participant W as StatefulWriter (ReaderProxy)
    participant R as StatefulReader (WriterProxy)
    W-\>\>R: INFO_TS + DATA sn=1
    W-xR: DATA sn=2 (lost in network)
    W->>R: DATA sn=3 + piggyback HEARTBEAT first=1 last=3
    Note over R: Gap at sn=2 detected, wait heartbeatResponseDelay
    R->>W: ACKNACK base=2 numBits=1 bitmap=0x80000000 (missing sn=2)
    Note over W: Wait nackResponseDelay, mark sn=2 REQUESTED
    W->>R: DATA sn=2 (retransmit)
    W->>R: HEARTBEAT first=1 last=3
    R->>W: ACKNACK base=4 numBits=0 (all received)
    Note over W: sn 1 to 3 ACKNOWLEDGED, removable from history
```

Key behaviors:

1. A reliable reader does **not** request repair as soon as it sees a gap. It responds to a HEARTBEAT, after `heartbeatResponseDelay`. Some implementations send NACKs earlier as an optimization.
2. A writer may append a HEARTBEAT to the last DATA of a burst (**piggyback**), so the tail of a burst is acknowledged promptly.
3. `HEARTBEAT` with `F` clear requires an answer, even if the reader has everything. This lets a writer learn that a reader is caught up.
4. `HEARTBEAT` with `F` set is only a periodic hint, and readers answer only if they are missing data.
5. Duplicate or old control messages are discarded by comparing `count` values.
6. If `pushMode` is false, the writer sends only HEARTBEATs and transmits data in response to ACKNACKs.

#### Writer-Side Change State per Reader

The writer tracks each cache change separately for each matched reliable reader.

```mermaid
stateDiagram-v2
    [*] --> UNSENT: change added to writer history
    UNSENT --> UNACKNOWLEDGED: DATA sent to this reader
    UNACKNOWLEDGED --> REQUESTED: ACKNACK lists sequence number as missing
    REQUESTED --> UNDERWAY: retransmitted after nackResponseDelay
    UNDERWAY --> UNACKNOWLEDGED: nackSuppressionDuration elapsed
    UNACKNOWLEDGED --> ACKNOWLEDGED: ACKNACK base moves past sequence number
    UNDERWAY --> ACKNOWLEDGED: ACKNACK base moves past sequence number
    ACKNOWLEDGED --> [*]: removable from history for this reader
```

A change may be removed from the history only after **all** matched reliable readers have acknowledged it (or when history replacement under `KEEP_LAST` evicts it). A slow or disconnected reliable reader therefore holds samples in the writer's cache. With `KEEP_ALL` this eventually exhausts resource limits and blocks `write()`, and with `KEEP_LAST` it causes the oldest unacknowledged samples to be overwritten and lost to that reader (the writer then announces them via a higher `firstSN` or a GAP).

#### Timing Parameters

| Parameter | Increase it to | Cost of increasing |
| --- | --- | --- |
| `heartbeatPeriod` (writer) | Reduce control traffic | Slower detection of lost tail samples |
| `heartbeatResponseDelay` (reader) | Stagger many readers' replies and avoid ACKNACK storms | Slower repair |
| `nackResponseDelay` (writer) | Aggregate several NACKs into one retransmission burst | Slower repair |
| `nackSuppressionDuration` (writer) | Avoid duplicate retransmissions while repair data is still in flight | Slower reaction to a lost retransmission |

An approximate model of worst-case repair latency for a lost tail sample is [Inference]

$$L_{\text{repair}} \lesssim T_{\text{hb}} + D_{\text{hbresp}} + D_{\text{nackresp}} + 2\tau$$

where $T_{\text{hb}}$ is the heartbeat period (the time until the next HEARTBEAT reveals the loss), $D_{\text{hbresp}}$ and $D_{\text{nackresp}}$ are the response delays, and $\tau$ is the one-way network delay. Samples lost in the middle of a burst are usually detected sooner, because later DATA expose the gap and a piggybacked HEARTBEAT arrives.

Steady-state control overhead for a writer with $R$ reliable readers using unicast is approximately

$$B_{\text{ctl}} \approx \frac{R}{T_{\text{hb}}}\left(S_{\text{HB}} + S_{\text{ACK}}\right)$$

where $S_{\text{HB}}$ and $S_{\text{ACK}}$ are the on-wire sizes of a HEARTBEAT and ACKNACK datagram. Multicast heartbeats reduce the HEARTBEAT term to $1/T_{\text{hb}}$ per writer, but each reader still replies individually.

#### Best-Effort vs Reliable

| Aspect | Best-effort | Reliable |
| --- | --- | --- |
| Control messages | None | HEARTBEAT, ACKNACK, GAP |
| Writer state | Optional | History retained until acknowledged |
| Recovery | None | Retransmission of cached samples |
| Latency under loss | Unchanged, but samples are lost | Increases by repair latency |
| Suitable for | Lidar, camera, high-rate state | Commands, configuration, events, discovery |
| Over lossy Wi-Fi with large samples | Preferred | Can amplify load with retransmissions |

### Fragmentation

A sample whose serialized size exceeds the configured fragment size is split into **fragments**, numbered from 1. Each carries `sampleSize` and `fragmentSize`, so the reader can allocate a reassembly buffer on the first fragment.

$$N_{\text{frag}} = \left\lceil \frac{s_{\text{ser}}}{F} \right\rceil$$

Here $s_{\text{ser}}$ is the serialized size including the encapsulation header and $F$ is the fragment size. To avoid IP fragmentation on a path with MTU 1500, IPv4/UDP, an RTPS header, and an `INFO_TS`, the fragment size must satisfy

$$F \le 1500 - 28 - 20 - 12 - 36 = 1404\ \text{bytes}$$

Implementations often choose a somewhat smaller value for headroom (extra submessages, security overhead, tunnels).

```mermaid
sequenceDiagram
    participant W as Writer
    participant R as Reader
    Note over W: Sample sn=7 is 5000 B and fragmentSize=1344, so 4 fragments
    W->>R: DATA_FRAG sn=7 fragment 1 of 4
    W->>R: DATA_FRAG sn=7 fragment 2 of 4
    W-xR: DATA_FRAG sn=7 fragment 3 of 4 (lost)
    W->>R: DATA_FRAG sn=7 fragment 4 of 4
    W->>R: HEARTBEAT_FRAG sn=7 lastFragmentNum=4
    R->>W: NACK_FRAG sn=7 missing fragment 3
    W->>R: DATA_FRAG sn=7 fragment 3 of 4
    Note over R: Sample reassembled. HEARTBEAT and ACKNACK still handle sample-level acknowledgement.
```

Reliable fragment repair works at fragment granularity, so a single lost fragment costs one small retransmission instead of the whole sample. A sample is delivered only when **all** its fragments arrive, so large samples over lossy links have a high effective loss probability. With independent per-fragment loss probability $p$:

$$P_{\text{sample loss}} = 1 - (1-p)^{N_{\text{frag}}}$$

For $p = 0.01$ and $N_{\text{frag}} = 100$ (about 140 kB), this is roughly 63 percent without repair.

### Discovery

#### Overview

Endpoints must learn who else exists, which topics and types they use, and how to reach them, with no central registry. RTPS specifies this as the **Discovery Module**, which has two protocols working in sequence. The mandatory baseline implementation is the **Simple Discovery Protocol (SDP)**:

| Phase | Name | Discovers | Delivery |
| --- | --- | --- | --- |
| Participant Discovery Protocol (PDP) | **SPDP** | Other participants in the same domain | Best-effort, periodic, multicast and/or unicast peers |
| Endpoint Discovery Protocol (EDP) | **SEDP** | The Writers and Readers inside each discovered participant | Reliable, durable, point-to-point |

Discovery messages are RTPS samples exchanged by **built-in endpoints** with fixed EntityIds. Because their EntityIds are fixed and well known, two participants can talk to each other's built-in endpoints before exchanging any other information.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 400" width="860" height="400" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Built-in Discovery Endpoints (svg_diagram)</title>
<rect x="1" y="1" width="858" height="398" rx="12" fill="#fafafa" stroke="#999" />
<text x="430" y="26" text-anchor="middle" font-weight="bold" font-size="15" fill="#222">Built-in Discovery Endpoints (svg_diagram)</text>
<text x="430" y="46" text-anchor="middle" fill="#555">Announcers on Participant A feed detectors on Participant B. The same pairing exists in the reverse direction.</text>
<rect x="20" y="60" width="300" height="310" rx="10" fill="#f0f6fd" stroke="#3b78c2" />
<text x="170" y="82" text-anchor="middle" font-weight="bold" fill="#1d4f8a">Participant A (announcers)</text>
<rect x="540" y="60" width="300" height="310" rx="10" fill="#eef8f1" stroke="#2e8b57" />
<text x="690" y="82" text-anchor="middle" font-weight="bold" fill="#1e6b41">Participant B (detectors)</text>
<rect x="30" y="96" width="280" height="50" rx="6" fill="#fff4e0" stroke="#d08a1f" />
<text x="170" y="116" text-anchor="middle" font-weight="bold" fill="#222">SPDPbuiltinParticipantWriter</text>
<text x="170" y="134" text-anchor="middle" font-size="11" fill="#555">EntityId 00 01 00 c2, best-effort</text>
<rect x="550" y="96" width="280" height="50" rx="6" fill="#e9f7ec" stroke="#2e8b57" />
<text x="690" y="116" text-anchor="middle" font-weight="bold" fill="#222">SPDPbuiltinParticipantReader</text>
<text x="690" y="134" text-anchor="middle" font-size="11" fill="#555">EntityId 00 01 00 c7</text>
<line x1="310" y1="121" x2="548" y2="121" stroke="#444" stroke-width="1.5" marker-end="url(#dp)" />
<text x="430" y="114" text-anchor="middle" font-size="11" fill="#333">DATA(p) participant data</text>
<rect x="30" y="166" width="280" height="50" rx="6" fill="#fff4e0" stroke="#d08a1f" />
<text x="170" y="186" text-anchor="middle" font-weight="bold" fill="#222">SEDPbuiltinPublicationsWriter</text>
<text x="170" y="204" text-anchor="middle" font-size="11" fill="#555">EntityId 00 00 03 c2, reliable</text>
<rect x="550" y="166" width="280" height="50" rx="6" fill="#e9f7ec" stroke="#2e8b57" />
<text x="690" y="186" text-anchor="middle" font-weight="bold" fill="#222">SEDPbuiltinPublicationsReader</text>
<text x="690" y="204" text-anchor="middle" font-size="11" fill="#555">EntityId 00 00 03 c7</text>
<line x1="310" y1="191" x2="548" y2="191" stroke="#444" stroke-width="1.5" marker-end="url(#dp)" />
<text x="430" y="184" text-anchor="middle" font-size="11" fill="#333">DATA(w) one per DataWriter</text>
<rect x="30" y="236" width="280" height="50" rx="6" fill="#fff4e0" stroke="#d08a1f" />
<text x="170" y="256" text-anchor="middle" font-weight="bold" fill="#222">SEDPbuiltinSubscriptionsWriter</text>
<text x="170" y="274" text-anchor="middle" font-size="11" fill="#555">EntityId 00 00 04 c2, reliable</text>
<rect x="550" y="236" width="280" height="50" rx="6" fill="#e9f7ec" stroke="#2e8b57" />
<text x="690" y="256" text-anchor="middle" font-weight="bold" fill="#222">SEDPbuiltinSubscriptionsReader</text>
<text x="690" y="274" text-anchor="middle" font-size="11" fill="#555">EntityId 00 00 04 c7</text>
<line x1="310" y1="261" x2="548" y2="261" stroke="#444" stroke-width="1.5" marker-end="url(#dp)" />
<text x="430" y="254" text-anchor="middle" font-size="11" fill="#333">DATA(r) one per DataReader</text>
<rect x="30" y="306" width="280" height="50" rx="6" fill="#fff4e0" stroke="#d08a1f" />
<text x="170" y="326" text-anchor="middle" font-weight="bold" fill="#222">BuiltinParticipantMessageWriter</text>
<text x="170" y="344" text-anchor="middle" font-size="11" fill="#555">EntityId 00 02 00 c2, reliable</text>
<rect x="550" y="306" width="280" height="50" rx="6" fill="#e9f7ec" stroke="#2e8b57" />
<text x="690" y="326" text-anchor="middle" font-weight="bold" fill="#222">BuiltinParticipantMessageReader</text>
<text x="690" y="344" text-anchor="middle" font-size="11" fill="#555">EntityId 00 02 00 c7</text>
<line x1="310" y1="331" x2="548" y2="331" stroke="#444" stroke-width="1.5" marker-end="url(#dp)" />
<text x="430" y="324" text-anchor="middle" font-size="11" fill="#333">liveliness assertions (WLP)</text>
<text x="430" y="388" text-anchor="middle" font-size="11" fill="#555">Which built-in endpoints exist is advertised in the builtinEndpointSet field of the SPDP data.</text>
</svg>

#### Discovery Sequence

```mermaid
sequenceDiagram
    participant A as Participant A
    participant N as Network (multicast and unicast peers)
    participant B as Participant B
    Note over A,B: Phase 1 - SPDP (best-effort, periodic)
    A->>N: DATA(p) announce GUID, locators, lease, builtin endpoint set
    N->>B: DATA(p) delivered
    Note over B: Create ParticipantProxy for A and pair its SEDP endpoints
    B->>A: DATA(p) announce (multicast, or unicast reply to speed up)
    Note over A: Create ParticipantProxy for B and pair its SEDP endpoints
    Note over A,B: Phase 2 - SEDP (reliable, TRANSIENT_LOCAL, KEEP_ALL)
    A->>B: HEARTBEAT from SEDP publications writer
    B->>A: ACKNACK requests the history
    A->>B: DATA(w) one per local DataWriter
    B->>A: DATA(r) one per local DataReader
    Note over A,B: Each side matches locally on topic name, type, partition, QoS
    A->>B: DATA user samples
    Note over A,B: Steady state - periodic SPDP refresh keeps the lease alive
```

#### SPDP: Participant Discovery

A participant periodically sends a `DATA(p)` sample from its SPDP writer to:

- the standard **multicast** group and well-known discovery port for its domain, and/or
- a configured list of **initial peers** (unicast addresses, with ports derived from the domain and a range of participant IDs).

The `DATA(p)` payload is a ParameterList (`PL_CDR`). The key of the sample is the participant GUID.

| Parameter | PID | Content |
| --- | --- | --- |
| `PID_PROTOCOL_VERSION` | `0x0015` | Protocol version supported |
| `PID_VENDORID` | `0x0016` | Vendor identity |
| `PID_PARTICIPANT_GUID` | `0x0050` | Participant GUID |
| `PID_DEFAULT_UNICAST_LOCATOR` | `0x0031` | Where to send user data by default |
| `PID_DEFAULT_MULTICAST_LOCATOR` | `0x0048` | Default multicast address for user data |
| `PID_METATRAFFIC_UNICAST_LOCATOR` | `0x0032` | Where to send discovery and liveliness traffic |
| `PID_METATRAFFIC_MULTICAST_LOCATOR` | `0x0033` | Multicast address for discovery traffic |
| `PID_PARTICIPANT_LEASE_DURATION` | `0x0002` | How long the participant stays valid without a refresh |
| `PID_BUILTIN_ENDPOINT_SET` | `0x0058` | Bit set of built-in endpoints the participant provides |
| `PID_PARTICIPANT_MANUAL_LIVELINESS_COUNT` | `0x0034` | Counter for manual liveliness |
| `PID_BUILTIN_ENDPOINT_QOS` | `0x0077` | Built-in endpoint QoS flags |
| `PID_ENTITY_NAME` | `0x0062` | Human-readable name (optional) |
| `PID_USER_DATA` | `0x002c` | Application opaque data (optional) |
| `PID_DOMAIN_ID`, `PID_DOMAIN_TAG` | `0x000f`, `0x4014` | Domain identity checks (newer revisions). The tag has the must-understand bit set. |

DDS-Security adds identity and permissions tokens and security info parameters. PID values come from the DDSI-RTPS parameter table, so verify them against your target revision.

The **builtinEndpointSet** is a 32-bit bit field. Bits 0 to 5 denote the participant, publications, and subscriptions announcer/detector pairs, bits 10 and 11 the participant message (liveliness) writer and reader, and additional bits denote optional topic and secure endpoints. A remote participant creates proxies only for endpoints the set advertises, which allows partial implementations to coexist.

#### Participant Lifecycle and Lease

Each SPDP announcement carries a `leaseDuration`. A remote participant is considered lost when no announcement arrives within that period:

$$t_{\text{now}} - t_{\text{last SPDP}} > T_{\text{lease}} \;\Rightarrow\; \text{remove participant and all its endpoints}$$

A cleanly shutting-down participant sends a `DATA(p)` with `DISPOSED`/`UNREGISTERED` status so peers remove it immediately. A **crashed** process sends nothing, so peers keep its endpoints until the lease expires. This is why a lease that is too long leaves stale "ghost" endpoints after crashes, and one that is too short removes healthy participants during network hiccups. As an engineering heuristic, announce at least 2 to 3 times per lease so a single lost datagram does not expire the lease [Inference]:

$$T_{\text{announce}} \le \frac{T_{\text{lease}}}{k},\quad k \ge 2$$

Many implementations also send a short **initial burst** of announcements at startup (several announcements a fraction of a second apart) to speed up first contact, because the periodic interval can be many seconds.

```mermaid
stateDiagram-v2
    [*] --> Unknown
    Unknown --> Discovered: first valid SPDP DATA(p) received
    Discovered --> Matching: SEDP endpoints paired
    Matching --> Active: remote endpoints exchanged and matched
    Active --> Active: SPDP refresh extends the lease
    Active --> Lost: lease expired with no SPDP
    Active --> Removed: DATA(p) with dispose or unregister
    Lost --> Discovered: SPDP resumes and a new proxy is created
    Lost --> [*]: remote endpoints removed and unmatched
    Removed --> [*]
```

#### SEDP: Endpoint Discovery

After SPDP, each participant pairs its SEDP endpoints with the built-in endpoints of the remote participant. SEDP endpoints are **reliable, stateful, `TRANSIENT_LOCAL`, and `KEEP_ALL`**. Because they are durable, a participant that joins late receives the full history of the remote participant's endpoints through the normal reliable-writer HEARTBEAT and ACKNACK exchange.

Each local DataWriter is published as `DATA(w)` (DiscoveredWriterData) on the publications writer, and each DataReader as `DATA(r)` (DiscoveredReaderData) on the subscriptions writer. Payloads are again ParameterLists:

| Parameter | PID | Content |
| --- | --- | --- |
| `PID_ENDPOINT_GUID` | `0x005a` | Endpoint GUID (the sample key) |
| `PID_PARTICIPANT_GUID` | `0x0050` | Owning participant |
| `PID_TOPIC_NAME` | `0x0005` | Topic name |
| `PID_TYPE_NAME` | `0x0007` | Registered type name |
| `PID_UNICAST_LOCATOR`, `PID_MULTICAST_LOCATOR` | `0x002f`, `0x0030` | Endpoint-specific receive locators (otherwise participant defaults apply) |
| `PID_EXPECTS_INLINE_QOS` | `0x0043` | Reader requires inline QoS |
| `PID_RELIABILITY` | `0x001a` | Reliability QoS |
| `PID_DURABILITY` | `0x001d` | Durability QoS |
| `PID_DEADLINE` | `0x0023` | Deadline QoS |
| `PID_LATENCY_BUDGET` | `0x0027` | Latency budget QoS |
| `PID_LIVELINESS` | `0x001b` | Liveliness QoS |
| `PID_OWNERSHIP` / `PID_OWNERSHIP_STRENGTH` | `0x001f` / `0x0006` | Ownership QoS |
| `PID_DESTINATION_ORDER` | `0x0025` | Destination order QoS |
| `PID_PRESENTATION` | `0x0021` | Presentation QoS |
| `PID_PARTITION` | `0x0029` | Partition names |
| `PID_TIME_BASED_FILTER` | `0x0004` | Reader filter |
| `PID_DATA_REPRESENTATION` | `0x0073` | Supported serialization formats (XTypes) |
| `PID_TYPE_INFORMATION` | `0x0075` | Type identifiers for XTypes assignability |

Parameters that are absent take the DDS default for that policy.

#### Matching

RTPS delivers the information, and the **DDS layer performs the match** locally on each side. A local writer and a remote reader are matched when all of these hold:

1. Topic names are equal and types are compatible (same type name, or XTypes assignability using `PID_TYPE_INFORMATION`).
2. Their partitions overlap.
3. Their Requested/Offered QoS policies are compatible (for example offered reliability at least the requested level).
4. Security permissions allow the pairing, if DDS-Security is enabled.

A successful match creates a `ReaderProxy` on the writer and a `WriterProxy` on the reader. User data then flows. Matching is evaluated independently by both sides, so a mismatch can appear on one side only if the sides disagree about the result.

Endpoints that were discovered but not matched remain visible in discovery traffic, which is why a mismatch in QoS or partition looks like "discovered but silent".

#### Type Discovery

With XTypes, `PID_TYPE_INFORMATION` carries compact type identifiers (hashes). If a receiver does not already know the remote type, it retrieves the full type description using the **TypeLookup service**, a built-in request/reply service. Type lookup is optional, and implementations differ in how much of XTypes they support.

#### Writer Liveliness Protocol (WLP)

Liveliness QoS (how a writer proves it is alive) is carried by the participant-message built-in endpoints and by HEARTBEATs:

| Liveliness kind | Mechanism |
| --- | --- |
| `AUTOMATIC` | The participant periodically sends a participant-message sample marking an automatic update. |
| `MANUAL_BY_PARTICIPANT` | A participant-message sample marking a manual update is sent when any manual-by-participant writer asserts liveliness. |
| `MANUAL_BY_TOPIC` | The writer sends a HEARTBEAT with the `L` flag set. |

Some implementations also treat any received data from a writer, or SPDP refresh, as evidence of liveliness.

#### Discovery Scalability

With $N$ participants announcing every $T_{\text{announce}}$, the total number of SPDP datagrams received across the domain is

$$M_{\text{SPDP}} \approx \frac{N(N-1)}{T_{\text{announce}}}\ \text{messages/s}$$

For example, $N = 50$ and $T_{\text{announce}} = 3\,\text{s}$ gives about 817 receptions per second domain-wide, or about 16 per second per participant. SPDP datagrams are a few hundred bytes (more with security tokens or property lists).

SEDP cost is driven by endpoints. If participant $i$ owns $E_i$ endpoints, every other participant receives all of them:

$$M_{\text{SEDP}} \approx (N-1)\sum_{i=1}^{N} E_i \ \text{DATA submessages}$$

plus HEARTBEAT and ACKNACK overhead. As an illustration, 10 participants with 100 endpoints each (a ROS 2 application with many nodes and services in one process can approach this) means each participant ingests about 900 endpoint announcements of a few hundred bytes each at startup. Matching work grows with the number of writer-reader pairs per topic, $O(W \times R)$. Startup storms, slow convergence, and high CPU at launch are the typical symptoms of too many participants or endpoints.

Mitigations:

| Technique | Effect |
| --- | --- |
| One participant per process | Fewer SPDP senders and fewer proxy relationships |
| Domain and partition separation | Unrelated systems do not discover each other (domains isolate discovery, partitions only isolate matching) |
| Unicast initial peers instead of multicast | Required on networks without multicast and avoids multicast flooding |
| Discovery server (vendor-specific) | Participants register with a server that relays discovery data, replacing all-to-all announcements with client-server traffic |
| Static discovery | Preconfigured endpoint information skips SEDP for fixed deployments |
| Discovery range limits (localhost only, subnet only) | Restrict the scope of announcements |

#### Discovery Configuration Examples

Behavior and element names are vendor-specific and version-dependent, so verify them against your release.

**Example**

Fast DDS profile with a unicast initial peer, a lease, and an announcement period:

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<dds xmlns="http://www.eprosima.com">
  <profiles>
    <participant profile_name="unicast_peers_profile" is_default_profile="true">
      <rtps>
        <builtin>
          <discovery_config>
            <discoveryProtocol>SIMPLE</discoveryProtocol>
            <leaseDuration><sec>20</sec></leaseDuration>
            <leaseAnnouncement><sec>5</sec></leaseAnnouncement>
          </discovery_config>
          <initialPeersList>
            <locator>
              <udpv4>
                <address>192.168.1.20</address>
              </udpv4>
            </locator>
          </initialPeersList>
        </builtin>
      </rtps>
    </participant>
  </profiles>
</dds>
```

Cyclone DDS configuration with multicast disabled and explicit peers:

```xml
<CycloneDDS xmlns="https://cdds.io/config">
  <Domain id="any">
    <General>
      <AllowMulticast>false</AllowMulticast>
    </General>
    <Discovery>
      <Peers>
        <Peer address="192.168.1.20"/>
        <Peer address="192.168.1.21"/>
      </Peers>
      <ParticipantIndex>auto</ParticipantIndex>
    </Discovery>
  </Domain>
</CycloneDDS>
```

Selecting these in a ROS 2 environment (behavior may vary by distribution and RMW):

```bash
# Fast DDS
export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
export FASTRTPS_DEFAULT_PROFILES_FILE=$HOME/unicast_peers.xml

# Cyclone DDS
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
export CYCLONEDDS_URI=file://$HOME/cyclonedds.xml
```

#### Alternative Discovery Mechanisms

| Mechanism | Description | Notes |
| --- | --- | --- |
| **Simple Discovery (SDP)** | SPDP plus SEDP, described above | Standardized and interoperable |
| **Discovery server / cloud discovery** | Clients connect to one or more servers that aggregate and relay discovery data | Vendor-specific protocol layered on RTPS concepts. Servers and clients must come from the same vendor. |
| **Static discovery** | Remote endpoints and locators are configured in advance | No discovery traffic, but changes require redeployment |
| **Routing services / bridges** | Forward selected topics between domains or across networks and rewrite locators | Used for WAN, NAT, and Wi-Fi-to-wired separation |

#### Discovery and Security

With DDS-Security enabled, SPDP data still announces the participant (optionally protected), and then participants run an **authentication handshake** over the `ParticipantStatelessMessage` endpoints and exchange keys over the `ParticipantVolatileMessageSecure` endpoints. Secure variants of the SEDP endpoints protect endpoint announcements, and `SEC_PREFIX`/`SEC_BODY`/`SEC_POSTFIX` and `SRTPS_PREFIX`/`SRTPS_POSTFIX` submessages wrap protected submessages or whole messages. Matching additionally requires that the permissions grant both sides access. Security adds startup handshake latency and CPU cost.

### Interoperability

| Aspect | Guidance |
| --- | --- |
| **Protocol version** | Receivers accept messages with the same major version. Unknown submessage kinds are skipped via `octetsToNextHeader`. |
| **Vendor-specific data** | Vendor-specific parameter IDs (bit 15) and submessages (`0x80`+) can be ignored by other vendors. Parameters with the must-understand bit (bit 14) cannot be silently ignored. |
| **Built-in endpoint set** | Only features advertised in `builtinEndpointSet` are used, so a minimal vendor can interoperate with a rich one. |
| **XTypes support** | Type information, data representation, and assignability checks vary in coverage and can cause mismatches between vendors. |
| **QoS defaults** | Defaults differ across vendors and frameworks (for example, reader and writer default reliability). Specify QoS explicitly. |
| **Optional features** | Shared memory, TCP, durability service, discovery server, and batching are generally not interoperable between vendors. |
| **Testing** | Test every vendor and version pairing in your deployment with a packet capture, not just API-level checks. |

### Troubleshooting

#### Capturing and Reading Traffic

Wireshark decodes RTPS on the standard ports. Use a capture filter such as `udp portrange 7400-7649` for domain 0, and the display filter `rtps`. For non-default ports, use "Decode As" and select RTPS. Display-filter field names (for example `rtps.sm.id`) can differ across Wireshark versions. Useful views include the RTPS submessage types over time, SPDP rates per source, and ACKNACK or HEARTBEAT loops that never converge.

```mermaid
flowchart TD
    A["Endpoints not communicating"] --> B{"SPDP seen in capture<br/>from the remote participant?"}
    B -- No --> C["Check domain ID, multicast, firewall UDP range, network interface selection, initial peers"]
    B -- Yes --> D{"SEDP DATA(w) and DATA(r)<br/>exchanged?"}
    D -- No --> E["Metatraffic unicast ports blocked, or advertised locators unreachable (NAT, Docker, multi-NIC)"]
    D -- Yes --> F{"Matched status raised<br/>on both sides?"}
    F -- No --> G["QoS incompatibility, partition mismatch, type mismatch, or security denial"]
    F -- Yes --> H{"User DATA seen on the wire?"}
    H -- No --> I["User unicast ports blocked, default locators wrong, or writer not publishing"]
    H -- Yes --> J{"HEARTBEAT and ACKNACK loop healthy?"}
    J -- No --> K["Lost ACKNACK, asymmetric path, firewall, or response delays too large"]
    J -- Yes --> L["Application issue, reader history, or resource limits"]
```

#### Symptom Table

| Symptom | Likely cause | Diagnostic |
| --- | --- | --- |
| Peers never appear | Different domain ID, multicast disabled or filtered, firewall blocking the port range, wrong interface | Check SPDP traffic on the expected port and group |
| Participants appear but endpoints do not | Metatraffic unicast ports blocked, or advertised locator unreachable | Compare locators in the SPDP data to what is routable |
| Discovery works one way only | Asymmetric multicast or firewall rules | Capture on both hosts |
| Endpoints discovered but no data | Incompatible QoS, partition, or type | DDS incompatibility statuses, endpoint discovery data |
| Locator is a container-internal address | Container bridge networking advertising private IPs | Use host networking, restrict interfaces, or use explicit locators or a discovery server |
| Wrong interface advertised | Multi-homed robot (Ethernet, Wi-Fi, VPN) | Whitelist the intended interface |
| Slow startup with many nodes | SPDP and SEDP storm | Reduce participants, use unicast peers or discovery server |
| Ghost participants after a crash | Crash sends no unregister, so the lease must expire | Shorten lease, accepting more risk of false expiry |
| Late joiner misses reliable samples | Durability or history settings, or samples past `firstSN` | Check DURABILITY and HISTORY depth |
| Many repeated ACKNACKs and retransmissions | Lossy link, response delays too small, many readers | Raise response delays, use `BEST_EFFORT` for bulk data |
| Large samples drop on Wi-Fi | IP fragmentation, or too many fragments for the loss rate | Reduce fragment and message size, or use a different transport |

### Tuning Guidance

- Keep each message below the path MTU, and use middleware-level fragmentation for large samples.
- Use `BEST_EFFORT` with shallow history for high-rate bulk sensor data. Use `RELIABLE` for commands, configuration, and events.
- Choose `heartbeatPeriod` and response delays from the required recovery latency, accepting extra control traffic when they are short.
- On wireless links, prefer unicast peers or a discovery server over multicast.
- Reduce participant count per host and endpoint count per participant to shrink discovery cost.
- Set the participant lease and announcement period from how quickly crashes must be detected versus how bursty the network is.
- Capture representative traffic during failure injection (unplugging cables, killing processes, restarting nodes) and verify behavior on the real network.

### Robotics and ROS 2 Notes

- In ROS 2, the middleware layer (RMW) maps a ROS context to one DDS participant, and topics, services, and actions become DDS topics and endpoints. Services use request and reply topics. Because every publisher, subscription, service, and parameter interface is an endpoint, endpoint counts grow quickly in large applications.
- `ROS_DOMAIN_ID` selects the DDS domain ID, which determines the UDP ports described above. Newer ROS 2 distributions use `ROS_AUTOMATIC_DISCOVERY_RANGE` and `ROS_STATIC_PEERS` for discovery scope, replacing the deprecated `ROS_LOCALHOST_ONLY`. Check your distribution's documentation.
- The `ros2` command-line daemon is itself a participant that performs discovery.
- Fleets on shared Wi-Fi often need unicast peers, per-robot domains or partitions, or a discovery server plus a routing bridge to the cloud.
- Mixing RMW implementations on one network works at the RTPS level for basic topics, but QoS defaults, XTypes behavior, and optional transports can differ, so verify each combination.

**Conclusion**

RTPS makes DDS interoperable by standardizing the bytes on the wire, the reliability behavior, and the discovery handshake. The essential facts for a robotics architect are:

- An RTPS message is a 20-byte header plus typed submessages. `DATA` carries samples, `HEARTBEAT` and `ACKNACK` implement reliability, `GAP` skips irrelevant samples, and `DATA_FRAG` with its companions handles large samples.
- Samples are identified by (writer GUID, sequence number), and reliable delivery is bounded by the writer's history and the timing parameters.
- Discovery is two-stage. SPDP announces participants through best-effort messages on well-known ports, and SEDP exchanges endpoints, types, and QoS reliably before the DDS layer matches locally.
- Domain IDs and participant IDs determine UDP ports, so firewalls, containers, multi-homed hosts, and Wi-Fi are the most common real-world discovery failures.
- Discovery cost grows with the number of participants and endpoints, so keep participant counts low and use unicast peers or a discovery server for large or wireless deployments.

**Related Topics**

- DDS Quality of Service policies and Requested/Offered matching rules
- DDS-XTypes: type evolution, assignability, and the TypeLookup service
- DDS-Security: authentication handshake, governance, permissions, and protected discovery
- Discovery Server topologies and DDS routers for WAN and multi-network deployments
- Shared-memory and zero-copy transports and their relationship to RTPS locators
- RTPS reliability tuning on lossy wireless links
- DDS-XRCE and micro-ROS for microcontrollers
- DDS-TSN and traffic shaping for deterministic Ethernet
- Packet capture and analysis workflows for RTPS traffic
- ROS 2 RMW layer, discovery environment variables, and QoS compatibility tooling