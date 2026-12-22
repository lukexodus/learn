## Serialization Formats and Schema Evolution


### Overview

**Serialization** (also called marshalling or encoding) converts an in-memory data structure into a byte sequence that can be stored, transmitted, and reconstructed by another process, language, CPU architecture, or software version. **Schema evolution** is the discipline of changing the definition of that data over time while old and new software, old and new stored data, and mixed-version robots continue to interoperate.

In robotics and automation this matters more than in many other fields:

- **Heterogeneous endpoints**: microcontrollers with kilobytes of RAM, real-time controllers, GPU perception nodes, fleet servers, and cloud analytics exchange the same logical data.
- **Mixed versions are the normal state**: fleets are updated gradually, some robots are offline for weeks, vendor firmware lags, and recorded logs must stay readable for years.
- **High data rates and tight budgets**: lidar, camera, and joint streams stress bandwidth, CPU, memory bandwidth, and latency, while hard real-time loops forbid unbounded allocation.
- **Physical consequences**: a misread unit, a silently dropped field, or a reinterpreted number can move an actuator incorrectly.

The decisions fall into two linked questions: **which encoding** to put on the wire, and **how the definition is allowed to change**.

```mermaid
flowchart TD
    A["Application object: C++ struct, Python dataclass, ROS message"] --> B["Data model and schema: fields, types, optionality, units"]
    B --> C["Encoding: bytes of each field (varint, CDR, CBOR, FlatBuffers)"]
    C --> D["Envelope and framing: magic, version, length, CRC"]
    D --> E["Transport: DDS, MQTT, UART, CAN, TCP, shared memory"]
    B -.->|"schema ID or hash"| F["Schema registry or in-band descriptor"]
    F -.-> C
```

**Key Points**

- A **format** couples three separable choices: the data model (what can be expressed), the encoding (how fields become bytes), and the schema mechanism (how both sides agree on meaning). Evolution rules follow from the encoding style: tagged encodings tolerate additions, positional encodings do not unless extra structure is added.
- **Self-describing** formats (JSON, CBOR, MessagePack) carry field names or types in the data and are flexible but larger. **Schema-based** formats (Protocol Buffers, Avro, CDR, FlatBuffers, Cap'n Proto) are compact but need the schema, or a compatible one, at both ends.
- **Zero-copy** formats (FlatBuffers, Cap'n Proto, fixed-layout types) let a reader access fields in place without a parse step, trading size and evolution flexibility for decode latency.
- **Compatibility has direction**: backward (new readers, old data), forward (old readers, new data), or full (both). Rolling upgrades and long-lived logs usually require full compatibility.
- Wire compatibility is not enough. **Semantic compatibility** (units, frames, meaning, enum interpretation) and **source compatibility** (generated API) also break systems, often silently.
- The most dangerous failures are **silent**: a reused field number, a changed unit, or a mismatched schema often decodes "successfully" into wrong values. Detect them with schema identity checks, automated compatibility tests, and defensive validation.
- Treat deserialization as parsing **untrusted input**: bound lengths, depth, and allocations, and validate values after decoding.

---

### Core Concepts

#### Data Model, Schema, Encoding, Framing

| Concept | Definition | Example |
| --- | --- | --- |
| **Data model** | The abstract types and structure of the information | "A joint command has an ID, a position in radians, an optional velocity limit, and a name" |
| **Schema** | A formal description of the data model in some language | `.proto`, `.fbs`, `.capnp`, `.msg`, IDL, Avro JSON, JSON Schema, CDDL |
| **Encoding** | The rule that maps values to bytes | Protobuf wire format, CDR, CBOR |
| **Envelope / framing** | Extra bytes that delimit and identify messages on a byte stream | Length prefix, sync marker, version, CRC |
| **Container** | A file or stream format holding many encoded messages with metadata | MCAP, Avro object container file, rosbag |

#### Classification Axes

| Axis | Options | Consequence |
| --- | --- | --- |
| **Representation** | Text vs. binary | Text is easy to inspect but larger and slower to parse; binary is compact and fast |
| **Self-description** | Names or types in the data vs. external schema | Self-describing data can be read without a schema; schema-based data cannot be decoded reliably without it |
| **Field identification** | Tagged (field number or ID on wire), keyed (name on wire), or positional (order only) | Tagged and keyed allow skipping unknown fields; positional does not |
| **Access model** | Parse into objects vs. in-place access (zero-copy) | In-place access removes decode cost and allocation but constrains layout and mutation |
| **Code generation** | Generated types vs. dynamic/reflective access | Generated code is faster and type-safe; dynamic access suits generic tools (loggers, bridges, visualizers) |
| **Canonical form** | One byte sequence per value vs. many | Needed for signatures, hashing, and byte-for-byte comparison |
| **Memory model** | Dynamic allocation vs. bounded static buffers | Hard real-time and MCU targets need bounded sizes |

#### Evolution Directions

Let $S_w$ be the schema the writer used and $S_r$ the schema the reader uses. A reader resolves $S_w\to S_r$ when decoding.

- **Backward compatible**: a reader using the newer schema can read data written with the older schema.
- **Forward compatible**: a reader using the older schema can read data written with the newer schema.
- **Fully compatible**: both directions hold.
- **Transitive** compatibility requires the property against *all* previous versions, not only the adjacent one.

Naming varies by ecosystem (some registries define "backward" as new consumers reading old data, which matches the definition above), so state the reader/writer roles explicitly in design documents.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" role="img" aria-label="Backward and Forward Compatibility (svg_diagram)">
<title>Backward and Forward Compatibility (svg_diagram)</title>
<rect width="900" height="330" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Backward and Forward Compatibility (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<text x="230" y="62" font-size="14" font-weight="bold">Backward compatible</text>
<rect x="50" y="85" width="150" height="60" rx="6" fill="#e8a33d" stroke="#8a5a00" stroke-width="1.5" />
<text x="125" y="110" font-weight="bold">Writer</text>
<text x="125" y="130">schema v1 (old data)</text>
<rect x="260" y="85" width="150" height="60" rx="6" fill="#4a90d9" stroke="#1f4e79" stroke-width="1.5" />
<text x="335" y="110" font-weight="bold" fill="#ffffff">Reader</text>
<text x="335" y="130" fill="#ffffff">schema v2 (new code)</text>
<line x1="202" y1="115" x2="258" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#ahBF)" />
<text x="230" y="178">New code reads old data</text>
<text x="230" y="198">Missing fields take defaults</text>



```
<text x="670" y="62" font-size="14" font-weight="bold">Forward compatible</text>
<rect x="490" y="85" width="150" height="60" rx="6" fill="#4a90d9" stroke="#1f4e79" stroke-width="1.5" />
<text x="565" y="110" font-weight="bold" fill="#ffffff">Writer</text>
<text x="565" y="130" fill="#ffffff">schema v2 (new data)</text>
<rect x="700" y="85" width="150" height="60" rx="6" fill="#e8a33d" stroke="#8a5a00" stroke-width="1.5" />
<text x="775" y="110" font-weight="bold">Reader</text>
<text x="775" y="130">schema v1 (old code)</text>
<line x1="642" y1="115" x2="698" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#ahBF)" />
<text x="670" y="178">Old code reads new data</text>
<text x="670" y="198">Unknown fields skipped or preserved</text>

<rect x="30" y="236" width="840" height="76" rx="6" fill="#f2f2f2" stroke="#999999" />
<text x="450" y="262" font-weight="bold">Full compatibility = both directions</text>
<text x="450" y="284">Backward-only: upgrade readers first. Forward-only: upgrade writers first. Full: any order.</text>
<text x="450" y="302">Mixed-version fleets and long-lived logs need full compatibility.</text>
```

</g>
</svg>

---

### Encoding Building Blocks

#### Integers and Variable-Length Encoding

Fixed-width integers (`uint32`, `int64`) have constant size, and the byte order must be specified. **Little-endian** is the native order on x86 and most ARM configurations. **Big-endian** ("network byte order") is used by many Internet and some fieldbus protocols. Mixed-endian peers must convert explicitly.

**Varint** (base-128) stores 7 payload bits per byte with the high bit as a continuation flag, so small values use fewer bytes. For a positive value $n$ the encoded size is:

$$\text{bytes}(n)=\left\lceil\frac{\lfloor\log_2 n\rfloor+1}{7}\right\rceil$$

Negative values break the scheme: a two's-complement negative 32-bit value sign-extended to 64 bits needs 10 bytes. **ZigZag** encoding maps small-magnitude signed values to small unsigned values:

$$\text{zz}(n)=(n\ll1)\oplus(n\gg(w-1)),\qquad \text{so } 0,-1,1,-2,2\mapsto0,1,2,3,4$$

where $w$ is the bit width and $\gg$ is an arithmetic shift. Protocol Buffers uses varint for `int32/int64/uint32/uint64/bool/enum` and ZigZag for `sint32/sint64`.

**Example: Varint Sizes**

```python
def varint(n):
    out = bytearray()
    n &= (1 \<\< 64) - 1                  # negative values are sign-extended to 64 bits
    while True:
        b = n & 0x7F
        n \>\>= 7
        if n:
            out.append(b | 0x80)        # continuation bit set
        else:
            out.append(b)
            return bytes(out)

def zigzag(n, bits=32):
    return ((n \<\< 1) ^ (n \>\> (bits - 1))) & ((1 << bits) - 1)

def tag(num, wt):                        # protobuf tag = (field_number << 3) | wire_type
    return varint((num << 3) | wt)

print(f"{'value':<26}{'varint bytes':>13}")
for label, v in [("0", 0), ("127", 127), ("128", 128), ("16383", 16383), ("16384", 16384),
                 ("2^32-1", 2**32-1), ("-1 as int32 (sign-extended)", -1)]:
    print(f"{label:<26}{len(varint(v)):>13}")
print(f"{'-1 as sint32 (zigzag)':<26}{len(varint(zigzag(-1))):>13}")
print("zigzag(0,-1,1,-2,2) =", [zigzag(x) for x in (0, -1, 1, -2, 2)])
print("tag byte for field 1 varint:", tag(1,0).hex(), "| field 15:", tag(15,0).hex(), "| field 16:", tag(16,0).hex(" "))
```

**Output**



```
value                      varint bytes
0                                     1
127                                   1
128                                   2
16383                                 2
16384                                 3
2^32-1                                5
-1 as int32 (sign-extended)          10
-1 as sint32 (zigzag)                 1
zigzag(0,-1,1,-2,2) = [0, 1, 2, 3, 4]
tag byte for field 1 varint: 08 | field 15: 78 | field 16: 80 01
```

Two design rules follow. Store signed quantities that are often negative as `sint` types (or fixed-width), and give the most frequently used fields numbers 1 to 15 so their tag costs one byte.

#### Alignment, Padding, and Layout

Binary layouts often align each primitive to a multiple of its size. Alignment makes in-place access efficient and, on some architectures, is mandatory (an unaligned load may fault on certain microcontrollers). Padding bytes are wasted space and, if left uninitialized in a memory dump, can leak data.

- **CDR (XCDR1)** aligns each primitive to its natural size (up to 8 bytes) relative to the start of the data stream, so `uint32` followed by `double` inserts 4 padding bytes. XCDR2 caps alignment at 4 bytes.
- **Compilers** order struct members as declared, so member order changes `sizeof`.
- **In-memory C structs are not a wire format.** Padding, endianness, and ABI differ across compilers and architectures. If a raw struct image is used anyway (common on MCUs), pin the layout with explicit-width types, `static_assert` on `sizeof` and `offsetof`, explicit byte order, and a version field.

**Example: Struct Layout Effects**

```python
import struct, ctypes

class A(ctypes.Structure):
    _fields_ = [("flag", ctypes.c_uint8), ("value", ctypes.c_double), ("count", ctypes.c_uint32)]
class B(ctypes.Structure):
    _fields_ = [("value", ctypes.c_double), ("count", ctypes.c_uint32), ("flag", ctypes.c_uint8)]
class C(ctypes.Structure):
    _pack_ = 1
    _fields_ = [("flag", ctypes.c_uint8), ("value", ctypes.c_double), ("count", ctypes.c_uint32)]

for cls in (A, B, C):
    offs = {n: getattr(cls, n).offset for n, _ in cls._fields_}
    print(f"{cls.__name__} sizeof={ctypes.sizeof(cls):>2} offsets={offs}")
print("struct '@BdI' =", struct.calcsize("@BdI"), "| '<BdI' =", struct.calcsize("<BdI"))
print("uint32 1 little-endian:", struct.pack("<I", 1).hex(), "| big-endian:", struct.pack(">I", 1).hex())
```

**Output**



```
A sizeof=24 offsets={'flag': 0, 'value': 8, 'count': 16}
B sizeof=16 offsets={'value': 0, 'count': 8, 'flag': 12}
C sizeof=13 offsets={'flag': 0, 'value': 1, 'count': 9}
struct '@BdI' = 20 | '<BdI' = 13
uint32 1 little-endian: 01000000 | big-endian: 00000001
```

Reordering members from `A` to `B` shrinks the struct from 24 to 16 bytes. The packed layout `C` removes padding but places the `double` at offset 1, which can fault or slow down on architectures that do not support unaligned access. Note that Python's `struct` module in native mode ('@BdI') pads between members but does not add trailing padding (20 bytes), while the C compiler pads the struct size up to its alignment (24 bytes), so never use `struct.calcsize` to predict a C `sizeof`.

#### Floating Point, Strings, and Special Types

- **Floats** use IEEE 754 binary32/binary64. Encoding preserves bits exactly, but arithmetic results can differ across platforms and compilers. Reject or handle `NaN` and `±Inf` explicitly at trust boundaries (a velocity command of NaN must never reach a drive). Decide whether `-0.0` matters.
- **Fixed-point or scaled integers** (e.g., encoder ticks plus a scale factor) give cross-vendor determinism and are standard in fieldbus data: a CAN signal described in a DBC file maps raw bits to a physical value by $v=\text{raw}\cdot s+o$ with factor $s$ and offset $o$.
- **Strings** should be UTF-8. Define whether embedded NUL is allowed, and bound the length. CDR strings carry a length that includes the terminating NUL.
- **Optional values**: formats differ in how absence is represented. Proto3 scalars without `optional` use *implicit presence* (zero equals absent, so "not set" and "set to 0" are indistinguishable); `optional`, FlatBuffers tables with defaults, XCDR2 `@optional`, and OPC UA optional fields offer different presence semantics.
- **Unions / oneof** encode one of several alternatives, usually with a discriminator.
- **Time**: use an unambiguous representation (e.g., 64-bit nanoseconds since an epoch, or seconds plus nanoseconds). A signed 32-bit seconds counter overflows in January 2038, and the common ROS 2 `builtin_interfaces/Time` uses an `int32` seconds field [verify in the interface definitions of the distribution in use].
- **Units and frames**: carry them in the schema, field names, or message metadata (SI units by convention, an explicit frame ID), never in tribal knowledge.

---

### Format Catalog

| Format | Encoding style | Schema | In-place access | Evolution mechanism | Typical robotics use |
| --- | --- | --- | --- | --- | --- |
| **JSON** | Text, self-describing | Optional (JSON Schema) | No | Tolerant reader, ad hoc | REST/WebSocket APIs, configuration, web UIs, low-rate MQTT payloads |
| **YAML / TOML** | Text | Optional | No | Ad hoc | Configuration, launch files, parameters |
| **XML** | Text | XSD | No | XSD extension rules | Robot descriptions (URDF, SDF), device descriptions (ESI, GSDML), AutomationML |
| **CBOR** (RFC 8949) | Binary, self-describing | Optional (CDDL, RFC 8610) | No | Tolerant reader | Constrained devices, CoAP, signed payloads (COSE) |
| **MessagePack** | Binary, self-describing | None | No | Tolerant reader | Compact JSON-like RPC and caches |
| **Protocol Buffers** | Tagged binary | `.proto` | No | Field numbers | gRPC, cloud and fleet APIs, MCU via nanopb, visualization and logging tools |
| **Thrift** | Tagged binary | `.thrift` | No | Field IDs | RPC systems |
| **Avro** | Positional binary plus writer schema | JSON schema (required to read) | No | Schema resolution | Data pipelines, log storage, streaming platforms |
| **CDR (XCDR1/XCDR2)** | Positional; tagged for mutable types | IDL, ROS `.msg` | No | DDS-XTypes extensibility kinds | DDS and ROS 2 |
| **FlatBuffers** | Offset-based binary | `.fbs` | Yes | Table fields, vtable | High-rate perception data, game and robotics engines, MCAP payloads |
| **Cap'n Proto** | Pointer-based binary | `.capnp` | Yes | Ordinals, default XOR | IPC, RPC, high-rate data |
| **SBE** | Fixed-layout positional | XML schema | Yes (flyweights) | Version and block length | Low-latency messaging (niche in robotics) |
| **ASN.1 (BER/DER/PER)** | Tagged or positional | ASN.1 module | No | Extension markers | Telecom (5G), V2X, PKI certificates |
| **OPC UA Binary** | Positional with type identifiers | DataType definitions | No | Type extension, optional fields | Industrial interoperability |
| **Fieldbus PDO / DBC** | Bit-packed fixed layout | Object dictionary, ESI, DBC | n/a | Remapping with reconfiguration | CANopen, EtherCAT, CAN signals |
| **MCAP** | Container | Per-channel schema | n/a | Per-channel schema | Logging and replay |

#### Text Formats

**JSON** is ubiquitous and tool-friendly, but several properties bite robotic systems:

- **Number precision**: JSON numbers are arbitrary-precision in the grammar, yet most parsers use IEEE double, which represents integers exactly only up to $2^{53}$. 64-bit IDs and nanosecond timestamps can silently lose precision. Send them as strings or use a binary format.
- **No NaN/Inf**: standard JSON cannot represent them; many libraries emit invalid tokens by default.
- **Binary data** must be base64-encoded, an overhead of $4\lceil n/3\rceil$ bytes (about 33%).
- **Duplicate keys and key order** are implementation-defined, which complicates signing and diffing.
- **No type distinction** between integer and float, and no native timestamp or binary type.

**Example: JSON Representation Pitfalls**

```python
import json, base64, os
big = 2**53 + 1
print("2^53+1 =", big, "| as float64:", int(float(big)), "| preserved:", int(float(big)) == big)
print("json.dumps(NaN):", json.dumps({"x": float("nan")}))
try:
    json.dumps({"x": float("nan")}, allow_nan=False)
except ValueError as e:
    print("allow_nan=False ->", e)
print("duplicate keys, last wins:", json.loads('{"a": 1, "a": 2}'))
raw = os.urandom(3000)
print("base64 overhead:", len(base64.b64encode(raw)), "/", len(raw), "=", round(len(base64.b64encode(raw))/len(raw), 3))
print("0.1+0.2 repr:", json.dumps(0.1 + 0.2))
```

**Output**



```
2^53+1 = 9007199254740993 | as float64: 9007199254740992 | preserved: False
json.dumps(NaN): {"x": NaN}
allow_nan=False -> Out of range float values are not JSON compliant: nan
duplicate keys, last wins: {'a': 2}
base64 overhead: 4000 / 3000 = 1.333
0.1+0.2 repr: 0.30000000000000004
```

The default `NaN` output is not valid JSON, which many other parsers reject. Use `allow_nan=False` at system boundaries. Other languages may handle duplicate keys differently.

**YAML** and **TOML** are for human-edited configuration, not for runtime messages. Never use unsafe YAML loaders (those that can instantiate arbitrary objects) on untrusted input. **XML** persists in standards-driven artifacts (URDF, SDF, ESI, GSDML, AutomationML), where XSD validation is its main strength.

#### Self-Describing Binary Formats

**CBOR** and **MessagePack** encode JSON-like data models in binary with typed major types, native byte strings, and integers up to 64 bits. They keep JSON's flexibility (no schema compiler) with smaller size and faster parsing. CBOR additionally defines deterministic encoding rules (RFC 8949 section 4.2), a schema language (CDDL), and an ecosystem for signing (COSE), which suits constrained devices. Using **array form** (positional) instead of **map form** (names as keys) shrinks size dramatically but reintroduces positional fragility (see the size comparison in the Examples).

#### Tagged Schema-Based Binary: Protocol Buffers

Every field is written as a **tag** `(field_number << 3) | wire_type` followed by its value:

| Wire type | Value | Used for |
| --- | --- | --- |
| 0 VARINT | variable-length integer | `int32/64`, `uint32/64`, `sint32/64`, `bool`, `enum` |
| 1 I64 | 8 bytes little-endian | `fixed64`, `sfixed64`, `double` |
| 2 LEN | length varint + bytes | `string`, `bytes`, embedded messages, packed repeated |
| 5 I32 | 4 bytes little-endian | `fixed32`, `sfixed32`, `float` |
| 3/4 | start/end group | Deprecated |

Properties relevant to architecture:

- Unknown fields are skipped using the wire type, so older readers tolerate additions. Current implementations preserve unknown fields on re-serialization (proto3 since version 3.5), so an intermediate old node can forward messages without destroying new data.
- Proto3 scalar fields equal to their default are omitted. Use `optional` for explicit presence.
- Field **numbers** identify fields, not names, so renaming is wire-safe and renumbering is breaking.
- Serialization is **not canonical**: field order, map order, and unknown-field handling can vary across implementations. Do not sign or hash re-serialized messages. Sign the received bytes.
- Embedded targets use code generators such as **nanopb**, which supports static allocation through size options.

#### Positional Schema-Based Binary: CDR, Avro, SBE

**CDR** (Common Data Representation, used by DDS and ROS 2) writes fields in declaration order with alignment padding and no tags. Decoding requires exactly the same type definition. **XCDR2**, defined with DDS-XTypes, adds extensibility: *appendable* types are prefixed with a delimiter header (a byte length) so a reader can skip trailing data, and *mutable* types add per-member headers carrying a member ID, length, and a must-understand flag.

**Avro** writes values in schema order with no tags (integers as ZigZag varints), so the **writer's schema is required to decode**. Container files embed the writer schema, and streaming systems reference it through a schema ID or fingerprint (the Avro single-object encoding prefixes a magic marker and an 8-byte schema fingerprint). Reading uses **schema resolution**: the reader schema is matched to the writer schema by field name (or alias), promoting types and filling defaults.

**SBE** (Simple Binary Encoding) is a fixed-layout format designed for low-latency messaging, using a block length and a schema version in a header so older readers can skip unknown trailing fields.

#### Zero-Copy Formats

**FlatBuffers** stores a table as a vtable (field offsets) plus data, with all internal references as relative offsets. A reader accesses fields directly in the buffer, with no parsing or allocation. Fields equal to the schema default are omitted, which saves space but makes **defaults part of the wire contract**. Buffers must be run through the library's **verifier** before trusting offsets from untrusted sources.

**Cap'n Proto** uses a pointer-based layout aligned to 8-byte words, again readable in place. Values are stored XORed with their schema default so that all-zero bytes mean "default", and the format offers optional "packing" to compress zero bytes. Libraries enforce traversal and nesting limits against malicious messages.

**Fixed-size plain data types** (a struct of fixed-width members with no pointers) can be placed directly in shared memory and exchanged without any serialization, which is how zero-copy transports such as shared-memory middleware loan messages between processes. Variable-length types (unbounded strings, sequences) generally still need serialization on those paths [version- and middleware-dependent]. Plain data types are also the least evolvable: the layout is the contract.

Zero-copy has costs: larger encodings (alignment and offsets), constrained mutation, awkward construction APIs (build bottom-up), and a hard dependency on a stable layout.

#### Industrial and Robotics-Specific Encodings

- **ROS 1** serialized messages in a simple positional format and checked an **MD5 sum** of the message definition during connection setup, refusing mismatched peers.
- **ROS 2** compiles `.msg`, `.srv`, and `.action` files to IDL types and uses the middleware's CDR serialization, so message definitions behave like final (non-extensible) types in practice. [Inference: the ROS 2 interface conventions do not expose XTypes extensibility annotations to message authors, so additive evolution is generally handled by new type names or by version-managed interface packages.] Newer distributions define type descriptions and a **type hash** (the ROS Interface Hashing Standard, REP 2011) intended to let tools and middleware detect type mismatches. Support and enforcement vary by distribution and RMW implementation.
- **CANopen and EtherCAT** map process variables into PDOs using object dictionary entries. A mapping entry is a 32-bit word packing the object index (16 bits), subindex (8 bits), and bit length (8 bits). The layout is fixed once the network is configured, and remapping requires reconfiguration. Device description files (EDS, ESI) carry the schema.
- **CAN signal databases (DBC)** describe signals by start bit, length, byte order (Intel or Motorola), factor, offset, and unit. Different CAN IDs act as the "message types".
- **OPC UA Binary** serializes structures with type identification through NodeIds and encoding IDs. Structures can include optional fields (signalled by an encoding mask) and unions, and clients can discover type definitions at runtime to decode unknown structures.

#### Container Formats for Logging

**MCAP** is a container for heterogeneous, timestamped messages. Each channel references a schema and states its message encoding (for example CDR with a ROS 2 message definition, Protobuf with a descriptor set, JSON with a JSON Schema, or FlatBuffers). Data is stored in compressed chunks (typically zstd or LZ4) with indexes for random access. Embedding the schema next to the data is what keeps logs decodable years later. Avro container files and columnar formats (Parquet, Arrow) serve analytics pipelines for the same reason.

---

### Schema Definitions for One Record

The following definitions describe the same logical record in several systems. Each defines a joint command with an ID, a position (rad), a velocity (rad/s), and a name.

**Protocol Buffers (proto3)**

```proto
syntax = "proto3";
package robot.v1;

message JointCommand {
  uint32 joint_id = 1;
  double position = 2;   // radians
  double velocity = 3;   // radians per second
  string name     = 4;
  reserved 5, 6;
  reserved "legacy_mode";
}
```

**FlatBuffers**



```
namespace robot;
table JointCommand {
  joint_id:uint32;
  position:double;      // radians
  velocity:double;      // radians per second
  name:string;
}
root_type JointCommand;
```

**Cap'n Proto**



```
@0xb1c2d3e4f5a60718;
struct JointCommand {
  jointId  @0 :UInt32;
  position @1 :Float64;   # radians
  velocity @2 :Float64;   # radians per second
  name     @3 :Text;
}
```

**ROS 2 message (`JointCommand.msg`)**



```
uint32 joint_id
float64 position   # radians
float64 velocity   # radians per second
string name
```

**DDS-XTypes IDL with extensibility annotation**



```
module robot {
  @appendable
  struct JointCommand {
    unsigned long joint_id;
    double position;
    double velocity;
    string name;
  };
};
```

**Avro**

```json
{"type": "record", "name": "JointCommand", "namespace": "robot",
 "fields": [
   {"name": "joint_id", "type": "int"},
   {"name": "position", "type": "double"},
   {"name": "velocity", "type": "double"},
   {"name": "name", "type": "string"}
 ]}
```

---

### Size and Performance Analysis

#### Measured Encoded Size

**Example: Encoding One Record in Nine Ways**

The record is `{joint_id: 3, position: 1.5, velocity: -0.25, name: "elbow"}`. The script uses the `msgpack`, `cbor2`, `fastavro`, and `flatbuffers` Python libraries, plus hand-written Protocol Buffers and CDR encoders (the Protobuf bytes were cross-checked against the official library).

```python
import json, struct, io
import msgpack, cbor2, fastavro, flatbuffers

rec = {"joint_id": 3, "position": 1.5, "velocity": -0.25, "name": "elbow"}

def enc_pb(r):                                     # varint(), tag() defined above
    name = r["name"].encode()
    return (tag(1, 0) + varint(r["joint_id"]) +
            tag(2, 1) + struct.pack("<d", r["position"]) +
            tag(3, 1) + struct.pack("<d", r["velocity"]) +
            tag(4, 2) + varint(len(name)) + name)

def enc_cdr(r):
    buf = bytearray()
    def align(n):
        while len(buf) % n:
            buf.append(0)                          # alignment padding
    align(4); buf += struct.pack("<I", r["joint_id"])
    align(8); buf += struct.pack("<d", r["position"])
    align(8); buf += struct.pack("<d", r["velocity"])
    name = r["name"].encode() + b"\x00"            # CDR string length includes the NUL
    align(4); buf += struct.pack("<I", len(name)) + name
    return b"\x00\x01\x00\x00" + bytes(buf)        # CDR_LE encapsulation header

def enc_fb(r):
    b = flatbuffers.Builder(0)
    s = b.CreateString(r["name"])
    b.StartObject(4)
    b.PrependUint32Slot(0, r["joint_id"], 0)
    b.PrependFloat64Slot(1, r["position"], 0.0)
    b.PrependFloat64Slot(2, r["velocity"], 0.0)
    b.PrependUOffsetTRelativeSlot(3, s, 0)
    b.Finish(b.EndObject())
    return bytes(b.Output())

schema = fastavro.parse_schema({"type": "record", "name": "JointCmd", "fields": [
    {"name": "joint_id", "type": "int"}, {"name": "position", "type": "double"},
    {"name": "velocity", "type": "double"}, {"name": "name", "type": "string"}]})
bio = io.BytesIO(); fastavro.schemaless_writer(bio, schema, rec)

rows = [
    ("JSON (compact, text keys)", json.dumps(rec, separators=(",", ":")).encode()),
    ("MessagePack (map)", msgpack.packb(rec)),
    ("MessagePack (array)", msgpack.packb(list(rec.values()))),
    ("CBOR (map)", cbor2.dumps(rec)),
    ("CBOR (array)", cbor2.dumps(list(rec.values()))),
    ("Protocol Buffers", enc_pb(rec)),
    ("Avro (schemaless)", bio.getvalue()),
    ("CDR (XCDR1, LE, +4 hdr)", enc_cdr(rec)),
    ("FlatBuffers", enc_fb(rec)),
]
print(f"{'format':<28}{'bytes':>6}")
for n, b in rows:
    print(f"{n:<28}{len(b):>6}")
print("protobuf hex:", enc_pb(rec).hex(" "))
print("CDR hex     :", enc_cdr(rec).hex(" "))
```

**Output**



```
format                       bytes
JSON (compact, text keys)       61
MessagePack (map)               58
MessagePack (array)             26
CBOR (map)                      58
CBOR (array)                    26
Protocol Buffers                27
Avro (schemaless)               23
CDR (XCDR1, LE, +4 hdr)         38
FlatBuffers                     56
protobuf hex: 08 03 11 00 00 00 00 00 00 f8 3f 19 00 00 00 00 00 00 d0 bf 22 05 65 6c 62 6f 77
CDR hex     : 00 01 00 00 03 00 00 00 00 00 00 00 00 00 00 00 00 00 f8 3f 00 00 00 00 00 00 d0 bf 06 00 00 00 65 6c 62 6f 77 00
```

Reading the results:

- **Field names dominate self-describing maps.** Map-form CBOR and MessagePack are about as large as JSON because the key strings are repeated in every message, while array form drops to 26 bytes by giving up self-description.
- **Protobuf** spends 1 byte per tag and 1 byte for the small `joint_id`, giving 27 bytes. Reading the hex: `08 03` is field 1 varint 3; `11` is the tag for field 2 (I64), followed by the little-endian double 1.5 (`00 00 00 00 00 00 f8 3f`); `22 05` is field 4 with length 5 followed by `elbow`.
- **Avro** has no tags at all, so it is the smallest (23 bytes), but it cannot be decoded without the writer schema.
- **CDR** pays 4 bytes of encapsulation header and 4 bytes of alignment padding before the first `double` (visible as the run of zero bytes after `03 00 00 00`).
- **FlatBuffers** is larger (56 bytes) because of the vtable, offsets, and alignment; that is the price of zero-parse access. A Cap'n Proto encoding of the same record is of similar magnitude [Inference: about 56 bytes unpacked by hand-derivation, not measured here].

For a **small, frequent** message these size differences matter mostly on constrained links (CAN FD with 64-byte frames, LoRa, serial). For **large, infrequent** payloads, the encoding overhead is negligible compared to payload and compression.

#### CPU, Bandwidth, and Fragmentation

Bandwidth for a stream of $f$ messages per second of size $S$ bytes is:

$$B=8\,f\,S\ \text{bits/s}$$

CPU utilization consumed by serialization at the sender and receiver is:

$$U=f\,(t_{enc}+t_{dec})$$

For example, a 1 kHz control stream with 20 µs of combined encode and decode time consumes $U=1000\cdot20\times10^{-6}=2\%$ of a core, while a 30 Hz stream of 6 MB images with 3 ms of copying per message consumes about 9%, plus significant memory bandwidth. This is why large payloads favor in-place access or shared memory, and small control messages favor simple fixed layouts.

**Fragmentation amplifies loss.** A message larger than the path MTU is split into $k=\lceil S/(MTU-h)\rceil$ fragments (where $h$ is per-fragment header overhead). If any one fragment is lost on a best-effort transport, the whole message is lost:

$$P_{msg\,loss}=1-(1-p)^{k}$$

**Example: Message Loss from Fragmentation**

```python
print(f"{'p(frag lost)':>13}" + "".join(f"{'k='+str(k):>9}" for k in (1, 5, 10, 50)))
for p in (0.001, 0.01, 0.05):
    print(f"{p:>13.3f}" + "".join(f"{1-(1-p)**k:>9.4f}" for k in (1, 5, 10, 50)))
```

**Output**



```
 p(frag lost)      k=1      k=5     k=10     k=50
        0.001   0.0010   0.0050   0.0100   0.0488
        0.010   0.0100   0.0490   0.0956   0.3950
        0.050   0.0500   0.2262   0.4013   0.9231
```

On a 1% per-fragment loss link (a plausible figure for a congested Wi-Fi segment), a 10-fragment message is lost 9.6% of the time and a 50-fragment message about 40% of the time. Encoding choices that shrink messages (arrays instead of maps, fixed-point instead of doubles, compression of image data, decimation) directly reduce loss on lossy links.

#### Compression

General-purpose compressors (zstd, LZ4, deflate) work well on large or repetitive payloads and on log chunks, and poorly on tiny messages, where header overhead and lack of context dominate. Dictionary-based compression, or compressing batches of messages, helps small repetitive messages. Compression adds latency and CPU, so apply it at the link or file level rather than inside a hard real-time loop. Do not compress data and then encrypt or sign it without understanding side-channel implications on attacker-influenced content.

#### Embedded and Real-Time Constraints

- **Bounded memory**: use bounded string and sequence types, and static buffer pools (nanopb size options, micro-CDR with fixed buffers, `zcbor`-style generated CBOR code). Never `malloc` in the real-time path.
- **Deterministic time**: prefer encoders whose runtime depends on message size, not on content (avoid recursive dynamic parsing of untrusted structures on the control core).
- **Flash/RAM footprint**: generated code size matters on small MCUs. Compare the library plus generated code before committing to a format.
- **Endianness and alignment**: handle byte order explicitly and avoid unaligned pointer casts.
- **Throughput versus priority**: serialize outside the highest-priority real-time thread where possible, and hand a ready buffer to the transport.

---

### Schema Evolution

#### Why Mixed Versions Are the Norm

Several populations of software and data coexist:

- Robots updated in waves, plus units that are offline or pinned to a validated release.
- Long-lived recordings and datasets that must be replayed against newer software.
- Third-party components (drives, sensors, cloud services) on independent release cycles.
- Tools (visualizers, bridges, loggers) that decode data they did not generate.

The number of schema versions simultaneously live is roughly:

$$n_{live}\approx\left\lceil\frac{T_{support}}{T_{release}}\right\rceil$$

[Inference: an engineering estimate] where $T_{support}$ is the longest time a version remains deployed or archived and $T_{release}$ the release interval. With $n$ live versions there are $n^2$ writer-reader pairs (including same-version pairs) that can occur at runtime, which is why compatibility must be guaranteed by *construction* (rules and automated checks) rather than by testing every pair by hand.

#### Upgrade Order

| Compatibility guaranteed | Safe upgrade order |
| --- | --- |
| Backward only | Upgrade **readers (consumers) first**, then writers |
| Forward only | Upgrade **writers (producers) first**, then readers |
| Full | Any order |
| Neither | Coordinated simultaneous upgrade (a flag day), or run both versions side by side with translation |

The "neither" case is the default for positional encodings with no extensibility, such as plain CDR messages or fixed struct images, and is the main operational cost of those formats.

#### Change Safety by Format

"Safe" means wire-compatible in both directions when the stated condition holds. [Verify against the specification and implementation in use, since libraries differ in corner cases.]

| Format | Add field | Remove field | Rename field | Reorder fields | Widen type | Change default |
| --- | --- | --- | --- | --- | --- | --- |
| **Protobuf** | Safe (new number) | Safe if number and name are reserved | Wire-safe; breaks JSON mapping and source | Safe (order not on wire) | Conditional (wire-compatible families only) | Conditional (implicit zero default is fixed in proto3) |
| **FlatBuffers** | Safe at end or with explicit `id` | Deprecate only | Wire-safe (names not in binary) | Breaking without explicit ids | Breaking | Breaking (omitted values rely on the default) |
| **Cap'n Proto** | Safe (next ordinal) | Leave the ordinal unused | Safe | Ordinals are explicit and fixed | Mostly breaking | Breaking (default is XORed into stored values) |
| **Avro** | Safe with a default | Safe if the field had a default | Safe with aliases | Safe (matched by name) | Safe for permitted promotions | Mostly safe (defaults apply only when the writer lacks the field) |
| **JSON / CBOR map** | Safe if readers ignore unknown keys | Safe if readers treat the key as optional | Breaking | Safe | Usually safe for numbers | Conditional |
| **CDR / XCDR1 (final)** | Breaking | Breaking | Wire-safe (names not on wire) | Breaking | Breaking | Wire-safe |
| **XCDR2 appendable** | Safe at end | Trailing members only | Wire-safe | Breaking | Breaking | Wire-safe |
| **XCDR2 mutable** | Safe (optional or non-must-understand) | Safe for optional members | Breaking with hash-derived member IDs unless `@id` is explicit | Safe | Conditional (type assignability rules) | Wire-safe |

"Wire-safe" renames can still break source code, generated APIs, JSON mappings, or tooling that uses names, so rename changes need their own review.

#### Protocol Buffers Evolution Rules

- **Never change or reuse a field number**, and never change the meaning of an existing field. When removing a field, add its number and name to `reserved`.
- Adding fields is safe. Old readers skip them (and preserve them on re-serialization in current implementations). New readers see the default when old data lacks them.
- Integer types in the same wire family are interchangeable (`int32`, `uint32`, `int64`, `uint64`, `bool` share varint encoding), but narrowing truncates. `sint32`/`sint64` are compatible with each other but not with the plain integer types. `fixed32`/`sfixed32` and `fixed64`/`sfixed64` form their own pairs. `string` and `bytes` are compatible if the content is valid UTF-8.
- Proto3 enums are open: unknown numeric values are preserved. Code must handle unknown enum values explicitly (typically a "safe" default branch).
- Avoid `required` (proto2): it makes removal impossible without breaking readers.
- Moving existing fields into or out of a `oneof` is generally unsafe. Adding new fields to an existing `oneof` is safe.

**Example: Protobuf Evolution Behaviors (Dynamic Descriptors)**

The script builds message classes from descriptors at run time (no `protoc` needed) and exercises both directions plus two hazards.

```python
from google.protobuf import descriptor_pb2, descriptor_pool, message_factory
T = descriptor_pb2.FieldDescriptorProto
_n = [0]
def make(fields):
    _n[0] += 1
    pkg = f"p{_n[0]}"
    fdp = descriptor_pb2.FileDescriptorProto()
    fdp.name = f"{pkg}.proto"; fdp.package = pkg; fdp.syntax = "proto3"
    m = fdp.message_type.add(); m.name = "JointCmd"
    for fname, num, typ in fields:
        f = m.field.add(); f.name = fname; f.number = num; f.type = typ; f.label = T.LABEL_OPTIONAL
    pool = descriptor_pool.DescriptorPool(); pool.Add(fdp)
    return message_factory.GetMessageClass(pool.FindMessageTypeByName(f"{pkg}.JointCmd"))

V1 = make([("joint_id", 1, T.TYPE_UINT32), ("position", 2, T.TYPE_DOUBLE)])
V2 = make([("joint_id", 1, T.TYPE_UINT32), ("position", 2, T.TYPE_DOUBLE),
           ("effort", 3, T.TYPE_DOUBLE), ("mode", 4, T.TYPE_UINT32)])

# 1. New writer (v2) -> old reader (v1); old node relays; new node reads the relayed bytes
b2 = V2(joint_id=3, position=1.5, effort=12.5, mode=2).SerializeToString()
old = V1(); old.ParseFromString(b2)
print("v2 bytes read by v1 :", old.joint_id, old.position)
back = V2(); back.ParseFromString(old.SerializeToString())
print("after v1 relay, v2  :", back.joint_id, back.position, back.effort, back.mode)

# 2. Old writer (v1) -> new reader (v2): missing fields take defaults
b1 = V1(joint_id=3, position=1.5).SerializeToString()
new = V2(); new.ParseFromString(b1)
print("v1 bytes read by v2 :", new.joint_id, new.position, new.effort, new.mode)

# 3. Hazard: field 2 reused with a different wire type (double -> string)
V3 = make([("joint_id", 1, T.TYPE_UINT32), ("label", 2, T.TYPE_STRING)])
bad = V3(); bad.ParseFromString(b1)
print("v1 bytes read by v3 : joint_id =", bad.joint_id, "| label =", repr(bad.label), "(silent)")

# 4. Hazard: same wire type, different meaning (field 2 position -> velocity)
V4 = make([("joint_id", 1, T.TYPE_UINT32), ("velocity", 2, T.TYPE_DOUBLE)])
sem = V4(); sem.ParseFromString(b1)
print("v1 bytes read by v4 : velocity =", sem.velocity, "(position bytes silently reinterpreted)")

# 5. Narrowing a wire-compatible integer type
W64 = make([("joint_id", 1, T.TYPE_UINT64)]); W32 = make([("joint_id", 1, T.TYPE_UINT32)])
n = W32(); n.ParseFromString(W64(joint_id=2**33 + 5).SerializeToString())
print("uint64 2^33+5 read as uint32 ->", n.joint_id)
```

**Output**



```
v2 bytes read by v1 : 3 1.5
after v1 relay, v2  : 3 1.5 12.5 2
v1 bytes read by v2 : 3 1.5 0.0 0
v1 bytes read by v3 : joint_id = 3 | label = '' (silent)
v1 bytes read by v4 : velocity = 1.5 (position bytes silently reinterpreted)
uint64 2^33+5 read as uint32 -> 5
```

Interpretation (observed with the Python implementation; other implementations may differ in details):

1. Old readers ignore the new fields without error, and an old relay node preserves them (`12.5` and `2` survive the round trip).
2. New readers get defaults for fields absent from old data. The default `0.0` is indistinguishable from a real zero, so such fields need explicit presence (`optional`) or a sentinel when "absent" matters.
3. A field number reused with a different wire type is treated as an unknown field and the new field silently reads as empty. No error is raised.
4. A reused number with the same wire type decodes without any signal: a position is now interpreted as a velocity. This is the canonical **semantic break** and is why reserved numbers exist.
5. Narrowing truncates (`2^33+5` becomes `5`). Widen types only, and validate ranges.

#### Avro Schema Resolution

Avro separates the **writer schema** (used to encode) and the **reader schema** (the application's view). Resolution rules:

- Fields are matched by **name** (or by the reader's `aliases`), so order does not matter.
- A reader field missing from the writer needs a **default**, otherwise resolution fails.
- A writer field missing from the reader is skipped.
- Types may be promoted: `int` to `long`, `float`, `double`; `long` to `float`, `double`; `float` to `double`; `string` and `bytes` interchangeably.
- Enums can declare a default symbol so older readers survive new symbols (supported in newer Avro versions).

**Example: Avro Resolution Cases**

```python
import io
from fastavro import parse_schema, schemaless_writer, schemaless_reader

def rec(fields): return parse_schema({"type": "record", "name": "JointCmd", "fields": fields})
v1 = rec([{"name": "joint_id", "type": "int"}, {"name": "position", "type": "double"}])
v2 = rec([{"name": "joint_id", "type": "int"}, {"name": "position", "type": "double"},
          {"name": "effort", "type": "double", "default": 0.0},
          {"name": "mode", "type": "string", "default": "position"}])
v3 = rec([{"name": "joint_id", "type": "int"}, {"name": "position", "type": "double"},
          {"name": "gain", "type": "double"}])                          # new field, NO default
v4 = rec([{"name": "joint_index", "aliases": ["joint_id"], "type": "long"},  # renamed + promoted
          {"name": "position", "type": "double"}])

def write(schema, r):
    b = io.BytesIO(); schemaless_writer(b, schema, r); return b.getvalue()
def read(data, w, r): return schemaless_reader(io.BytesIO(data), w, r)

d1 = write(v1, {"joint_id": 3, "position": 1.5})
d2 = write(v2, {"joint_id": 3, "position": 1.5, "effort": 12.5, "mode": "torque"})
print("bytes v1 / v2:", len(d1), len(d2))
print("v1 data, reader v2:", read(d1, v1, v2))
print("v2 data, reader v1:", read(d2, v2, v1))
try:
    read(d1, v1, v3)
except Exception as e:
    print("v1 data, reader v3: ERROR", type(e).__name__)
print("v1 data, reader v4 (alias + int->long):", read(d1, v1, v4))
print("v2 bytes decoded with WRONG writer schema (v1):", read(d2, v1, v1))
```

**Output**



```
bytes v1 / v2: 9 24
v1 data, reader v2: {'joint_id': 3, 'position': 1.5, 'effort': 0.0, 'mode': 'position'}
v2 data, reader v1: {'joint_id': 3, 'position': 1.5}
v1 data, reader v3: ERROR SchemaResolutionError
v1 data, reader v4 (alias + int->long): {'joint_id': 3, 'position': 1.5}
v2 bytes decoded with WRONG writer schema (v1): {'joint_id': 3, 'position': 1.5}
```

Resolution works when the writer schema is known and fails loudly when a reader requires a field with no default (reader `v3`). The last line shows the dominant Avro hazard: if the **wrong writer schema** is supplied, decoding can appear to succeed because positional data has no tags. The schema must therefore travel with the data (container file) or be identified reliably (schema ID or fingerprint in the message header, resolved through a registry). In the alias case, the library output shows the field under its old name `joint_id`, which indicates this library version applied the aliasing differently than the reader schema's new field name; verify alias behavior for the specific Avro implementation in use.

#### FlatBuffers and Cap'n Proto Rules

**FlatBuffers**: add fields only at the end of a table (or give every field an explicit `id` attribute so declaration order no longer matters); mark removed fields `deprecated` instead of deleting them; never change a field's type or default; treat `struct` types as permanently frozen (they have no vtable and are fixed-layout); append new enum values and union members at the end. The `flatc --conform` option checks that a new schema is a valid evolution of an old one.

**Cap'n Proto**: each field has an explicit ordinal (`@N`); new fields take the next unused ordinal; ordinals are never reused or renumbered; names can change freely. Type changes are very limited (a few documented upgrades such as turning a list of primitives into a list of structs whose first field has that primitive type). Because stored values are XORed with defaults, never change a default.

#### DDS-XTypes and ROS 2

DDS-XTypes defines three **extensibility kinds**:

| Kind | Encoding | Allowed evolution |
| --- | --- | --- |
| **Final** | Positional, no headers | None |
| **Appendable** | Delimiter header (length) | Add members at the end |
| **Mutable** | Delimiter header plus per-member headers (ID, length, must-understand flag) | Add, remove (if optional), reorder |

Representation identifiers in the encapsulation header differ by kind (plain CDR for final, delimited CDR2 for appendable, parameter-list CDR2 for mutable) [verify the exact identifier values in the DDS-XTypes specification]. Endpoints can negotiate type compatibility through the **type consistency enforcement** and **data representation** QoS policies, and type objects can be exchanged during discovery.

For ROS 2, the practical guidance is:

- Treat message definitions as **immutable after release**. Introduce changes as new message types (or new versioned interface packages) and run both during a migration window.
- Provide **bridges or adapters** between versions, preferably as separate nodes, so core nodes speak one version each.
- Use **type hashes** where the distribution supports them to detect accidental mismatches, and monitor QoS and type-incompatibility events.
- Keep interfaces in dedicated packages with semantic versioning and a changelog, and pin versions across a fleet.

#### Semantic and Behavioral Evolution

A change can be wire-compatible and still be wrong. Common semantic breaks:

| Change | Failure mode | Mitigation |
| --- | --- | --- |
| Unit change (mm to m, degrees to radians) | Actuator moves by a wrong factor with no error | Never change units. Add a new field with the new unit and deprecate the old one. Put units in names or schema annotations. |
| Frame or sign convention change | Mirror-image or offset motion | Include frame IDs. Version the convention. |
| Field repurposed | Old readers apply old meaning to new data | Never repurpose. Reserve the field and add a new one. |
| Enum value meaning changed or reused | Wrong state machine transition | Never reuse enum values. Add new values and handle unknown values safely. |
| Default value changed | Old data reinterpreted | Treat defaults as part of the contract. |
| Optionality changed (optional to required) | Old data rejected or misread | Make requiredness a validation rule in code, not in the wire contract. |
| Range or validation tightened | Previously valid commands rejected | Version the validation rules, and log rejects. |

#### Versioning Strategies

| Strategy | How it works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Additive evolution** within one type | Only add optional fields with safe defaults | No coordination, smooth rollouts | Schema accumulates deprecated fields |
| **Version number in the envelope** | A version byte or field selects a decoder | Simple, explicit | Decoder for every supported version |
| **Schema ID or fingerprint** | A hash or registry ID identifies the exact writer schema | Detects mismatches precisely, enables registry-based resolution | Needs a registry or in-band distribution |
| **New message or topic name per major version** | `Foo`, `FooV2` in parallel | Complete isolation, easy to reason about | Duplicated plumbing, bridges needed |
| **Capability negotiation at connect time** | Peers exchange supported versions and features | Graceful degradation | Connection setup complexity |
| **Tolerant reader** | Readers ignore unknown fields and tolerate missing optional ones | Robust to additive change | Can hide errors if used without validation |
| **Expand and contract (parallel change)** | Add new, run both, migrate, then remove old | Safe for breaking changes in steps | Requires discipline and time |

```mermaid
flowchart LR
    E1["Expand: add new field, keep old field"] --> E2["Dual write: producers fill both fields"]
    E2 --> E3["Migrate readers to the new field"]
    E3 --> E4["Verify: no reader of the old field in the fleet or in archived data"]
    E4 --> E5["Contract: stop writing the old field, reserve its number and name"]
```

#### Process and Tooling

Compatibility is enforced by automation, not by memory:

- **Schema linting and breaking-change detection in CI**: for Protocol Buffers use a breaking-change checker (for example, `buf breaking`, which offers rule sets from wire-only to source-level strictness); for FlatBuffers use `flatc --conform`; for Avro and registries use compatibility modes (backward, forward, full, and their transitive variants, with "backward" as the common default).
- **Golden files**: keep serialized bytes from every released version in the repository and require current code to decode all of them, and require every supported old reader (kept as a pinned build or test harness) to decode current output.
- **Round-trip and relay tests**: decode with an older schema, re-encode, decode with the newer schema, and assert that no data was lost.
- **Property-based and fuzz testing** of decoders against malformed inputs.
- **Schema registry or in-band descriptors** for any data that will be stored longer than the software that wrote it (log files should embed their schemas).
- **Release policy**: document the compatibility guarantee (for example, "full compatibility across the last N releases"), the deprecation period, and the owner approving breaking changes.

The number of compatibility checks grows with the version history: checking a new schema against all $n-1$ prior versions costs $n-1$ checks per release, or $n(n-1)/2$ cumulative pairwise checks, and double that for bidirectional (full) compatibility.

---

### Framing, Envelopes, and Resynchronization

A byte stream (UART, TCP, a serial radio) has no message boundaries, so each message needs framing. Common approaches:

- **Length prefix**: simple, efficient, but a corrupted length derails the stream. Validate the length against a maximum before use.
- **Delimiter with byte stuffing** (SLIP, HDLC-style, **COBS**): a reserved delimiter byte marks boundaries, and the receiver resynchronizes at the next delimiter after corruption. COBS has bounded overhead (at most one extra byte per 254 bytes).
- **Sync marker plus length plus CRC**: the receiver scans for a marker, validates length bounds and checksum, and on failure advances one byte and rescans.

A typical **envelope** carries: a sync marker, a protocol version, a message type (or schema ID), a sequence number, a length, the payload, and a checksum (CRC-16/32 for accidental corruption; a MAC for authenticity).

**Example: Framed Messages with Resynchronization**

```python
import struct, zlib
MAGIC = b"\xA5\x5A"
HDR = struct.Struct("<2sBBHH")          # magic, version, msg_type, seq, payload length = 8 bytes
MAX_PAYLOAD = 1024

def encode(version, mtype, seq, payload):
    hdr = HDR.pack(MAGIC, version, mtype, seq, len(payload))
    return hdr + payload + struct.pack("<I", zlib.crc32(hdr + payload))

def decode_stream(buf):
    i, frames, skipped = 0, [], 0
    while i + HDR.size + 4 <= len(buf):
        if buf[i:i+2] != MAGIC:
            i += 1; skipped += 1; continue
        _, ver, mtype, seq, length = HDR.unpack_from(buf, i)
        end = i + HDR.size + length + 4
        if length > MAX_PAYLOAD or end > len(buf):       # bounds-check before trusting length
            i += 1; skipped += 1; continue
        (crc,) = struct.unpack_from("<I", buf, end - 4)
        if zlib.crc32(buf[i:end-4]) != crc:              # corrupted: resynchronize byte by byte
            i += 1; skipped += 1; continue
        frames.append((ver, mtype, seq, buf[i+HDR.size:end-4]))
        i = end
    return frames, skipped

f1 = encode(1, 10, 1, b"hello")
f2 = bytearray(encode(1, 10, 2, b"world")); f2[10] ^= 0x01     # flip one payload bit
f3 = encode(2, 11, 3, b"\x01\x02\x03")
stream = f1 + b"\x00\x13\xA5" + bytes(f2) + f3                  # frame, garbage, corrupted frame, frame
frames, skipped = decode_stream(stream)
for f in frames: print("frame:", f)
print("skipped bytes:", skipped, "| frame sizes:", len(f1), len(f2), len(f3))
```

**Output**



```
frame: (1, 10, 1, b'hello')
frame: (2, 11, 3, b'\x01\x02\x03')
skipped bytes: 20 | frame sizes: 17 17 15
```

The decoder recovers the two intact frames, discards 3 bytes of garbage and the 17-byte corrupted frame, and never trusts the length field before checking it against `MAX_PAYLOAD` and the buffer end. The version field lets the receiver choose the right decoder, and the sequence number lets higher layers detect missing messages. A CRC detects accidental corruption only, so use a MAC where tampering is a threat.

---

### Security and Robustness

Deserializers parse data produced by components that may be buggy, compromised, or malicious. Defenses:

| Risk | Example | Control |
| --- | --- | --- |
| **Unbounded allocation** | Length field claims gigabytes | Maximum message and field sizes, bounded containers, reject before allocating |
| **Deep recursion** | Nested messages exhaust the stack | Depth limits (libraries set defaults; tune them) |
| **Malicious offsets** in zero-copy formats | Offset points outside the buffer | Run the verifier (FlatBuffers) or enforce traversal and nesting limits (Cap'n Proto) before access |
| **Integer overflow** in size computations | Length times element size wraps | Checked arithmetic |
| **Code execution on load** | Native object deserializers (such as Python `pickle`, language-native Java serialization, unsafe YAML loaders) | Never deserialize untrusted data with these |
| **Invalid values** | NaN or out-of-range velocity | Validate semantic ranges after decoding, before acting |
| **Non-canonical encodings** | Same value, different bytes, breaks signatures | Sign the exact received bytes, or use a deterministic encoding (CBOR deterministic rules, JSON Canonicalization Scheme RFC 8785, ASN.1 DER) |
| **Replay and forgery** | Old valid command re-sent | Authenticate (MAC or signature) and include sequence numbers, timestamps, or nonces |
| **Schema confusion** | Message decoded under the wrong type | Schema ID or hash in the envelope, strict type checks |
| **Information leak** | Uninitialized padding in raw struct images | Zero-initialize structs, or serialize field by field |

Apply validation at the **trust boundary** where bytes enter the system, and keep decoders for untrusted input isolated and fuzz-tested.

---

### Selection Guide

```mermaid
flowchart TD
    S["Choose a format for a link"] --> Q1{"Must a human read or edit the data?"}
    Q1 -->|"Yes"| H["JSON, YAML, or TOML with a schema (JSON Schema, CDDL)"]
    Q1 -->|"No"| Q2{"Hard real-time or MCU with static memory?"}
    Q2 -->|"Yes"| Q3{"One vendor controls both ends and the layout is fixed?"}
    Q3 -->|"Yes"| P["Fixed binary layout or PDO mapping with version byte and CRC"]
    Q3 -->|"No"| M["nanopb, zcbor, or micro-CDR with bounded sizes"]
    Q2 -->|"No"| Q4{"Large payloads read in place at high rate?"}
    Q4 -->|"Yes"| Z["FlatBuffers, Cap'n Proto, or fixed-size types over shared memory"]
    Q4 -->|"No"| Q5{"Many independent teams and long-lived data?"}
    Q5 -->|"Yes"| R["Protobuf or Avro with registry and compatibility checks"]
    Q5 -->|"No"| D["Middleware-native format: CDR with IDL or ROS 2 messages"]
```

| Scenario | Typical choice | Rationale |
| --- | --- | --- |
| MCU to host over UART or CAN FD | nanopb, CBOR with generated code, micro-CDR, or a custom framed layout | Small footprint, bounded memory, CRC and versioning in the envelope |
| Servo drive cyclic data | Fixed PDO or process-image mapping | Deterministic, minimal overhead, fixed by configuration |
| Intra-robot high-rate topics (ROS 2) | Middleware CDR with message definitions; fixed-size types for shared-memory zero-copy | Native ecosystem, tooling, QoS |
| Large sensor payloads (images, point clouds) | Raw buffers with a small typed header, optional compression at the file or link level | Payload dominates; avoid per-element encoding |
| Robot to cloud, many language clients | Protobuf (with gRPC) or JSON over REST | Strong schemas, code generation, widely supported |
| MQTT telemetry | Protobuf or CBOR for compact payloads, JSON for simple dashboards | Choose by payload rate and consumers; always include a sequence number and a schema or version identifier |
| Configuration | YAML, TOML, or JSON validated by a schema | Human-edited, versioned in source control |
| Logging and replay | MCAP with per-channel schemas | Self-contained, indexed, compressed, multi-encoding |
| Analytics pipelines | Avro or Parquet with a registry | Schema resolution, columnar efficiency |
| Plant interoperability | OPC UA, or fieldbus-specific encodings | Standards-based, discoverable types |

Translation between formats adds a design problem of its own. With $n$ systems that each use a different format, point-to-point translators number $n(n-1)$, while a **canonical data model** with one adapter in each direction per system needs $2n$ (6 versus 6 for $n=3$, 20 versus 10 for $n=5$, 90 versus 20 for $n=10$). The canonical model costs an extra hop and must itself be evolved carefully, but it contains the combinatorial growth.

---

### Common Pitfalls

- **Reusing or renumbering tagged fields**: the same bytes decode into different meanings with no error. Reserve retired numbers.
- **Treating a final positional type as extensible**: adding a field to a plain CDR or fixed struct message silently shifts every later field.
- **Assuming "it decoded" means "it is correct"**: positional formats and reused tags can decode wrong data successfully. Add schema identity checks and range validation.
- **Missing presence information**: defaults that equal real values (zero, empty) make "absent" indistinguishable from "set". Use explicit presence where it matters.
- **Changing units, frames, or enum meanings without changing the field**: the worst class of silent failure for physical systems.
- **Changing defaults** in formats where defaults are implicit on the wire (FlatBuffers, Cap'n Proto, proto3).
- **Using the wrong writer schema** (Avro, CDR): no tags means no self-check.
- **Putting names in every message** on constrained links (map-form CBOR or JSON on CAN FD or LoRa).
- **Raw struct dumps across architectures**: padding, alignment, endianness, and ABI differences.
- **Ignoring endianness** when a big-endian fieldbus peer meets little-endian software.
- **Assuming 64-bit integers survive JSON**: IDs and nanosecond timestamps exceed $2^{53}$.
- **Unbounded containers** in real-time paths and in untrusted input.
- **Version-by-convention**: no version or schema ID in the data, so mismatches are discovered by symptoms.
- **Logs without schemas**: data becomes undecodable when the original code is gone.
- **Signing re-serialized data** with non-canonical encodings.
- **Compatibility tested only between adjacent versions** while the fleet runs versions several releases apart.
- **Forgetting source compatibility**: wire-safe renames and type changes still break builds and downstream tools.

---

**Conclusion**

Serialization is where the abstract data model of a robotic system meets bytes, bandwidth, CPU budgets, and the passage of time. The encoding style determines what is cheap (compact positional encodings, in-place zero-copy access, human-readable text) and what is evolvable (tagged and keyed encodings tolerate change, positional and fixed layouts do not without added structure such as XCDR2 extensibility, schema resolution, or explicit versioning). Schema evolution is a process as much as a format feature: define the compatibility guarantee, never reuse identifiers or change meaning, treat defaults, units, and enums as part of the contract, carry schema identity with long-lived data, and enforce all of it with automated breaking-change checks, golden files, and cross-version tests. Systems that combine a deliberately chosen format per link, an envelope with version and integrity information, bounded and validated decoding, and an expand-and-contract migration discipline remain interoperable across mixed-version fleets and decade-long data retention.

**Related Topics**

- Protocol Buffers, gRPC, and `buf` breaking-change policies in robotics fleets
- DDS-XTypes type assignability, `@mutable`/`@appendable` extensibility, and ROS 2 type hashing (REP 2011)
- ROS 2 message design, interface package versioning, and bridging across distributions
- FlatBuffers and Cap'n Proto zero-copy design, verification, and builder patterns
- Shared-memory transports and loaned messages with fixed-size plain data types
- CBOR, CDDL, COSE, and constrained-device codecs (`zcbor`, TinyCBOR)
- MCAP and rosbag2 log design, schema embedding, and long-term data retention
- Schema registries and compatibility modes for streaming data platforms
- Canonicalization, signing, and authenticated message formats (CBOR deterministic encoding, JCS, DER)
- Fieldbus data mapping (CANopen and EtherCAT PDO mapping, DBC signal definitions, OPC UA type systems)
- Fuzzing, verification, and hardening of deserializers
- Compression strategies for telemetry and logs (zstd, LZ4, dictionaries)