## Serialization Formats (CDR, Protobuf, FlatBuffers, Cap'n Proto, MessagePack)


### Overview and Scope

Serialization turns an in-memory data structure into a byte sequence that can be transmitted, stored, or shared across processes, languages, and CPU architectures. Deserialization reverses it. Robotics and automation systems depend on this layer because they mix:

- **Languages and platforms**: C++ control loops, Python tooling, Rust services, browser dashboards, and microcontrollers with different byte orders and alignment rules.
- **Very different message profiles**: tiny 100–1000 Hz state and command messages, and multi-megabyte camera frames and point clouds.
- **Long-lived data**: logs and recordings that must remain readable after the software that wrote them has changed.
- **Constrained and untrusted links**: lossy radio, shared buses, and network peers whose input must never be trusted blindly.

This reference covers five widely used formats:

| Format | One-line description |
| --- | --- |
| **CDR** (Common Data Representation) | OMG binary encoding used by DDS (Data Distribution Service, the OMG publish/subscribe middleware standard) and its RTPS wire protocol. It is the default payload encoding for ROS 2 (Robot Operating System 2) topics, services, and actions. |
| **Protocol Buffers (Protobuf)** | Google's schema-based, tagged-field binary format with varint integers. It is the standard payload for gRPC (a Protobuf-based RPC framework). |
| **FlatBuffers** | Schema-based, zero-copy format whose buffers are read in place through offsets and vtables. |
| **Cap'n Proto** | Schema-based, zero-copy format whose wire layout is the in-memory layout (word-aligned structs and pointers), with a built-in RPC system. |
| **MessagePack** | Schemaless, self-describing "binary JSON" with compact type-prefixed values. |

**Key Points**

- No format wins on every axis. The usual trade-offs are size, encode/decode CPU cost, access cost, schema evolution, tooling, and interoperability.
- CDR is chosen by ecosystem (DDS/ROS 2), not on its technical merits. Protobuf is the default for service APIs. FlatBuffers and Cap'n Proto suit large payloads that are read partially or memory-mapped. MessagePack suits dynamic, loosely typed, or browser-facing data.
- Schema evolution rules differ per format. Breaking them corrupts data silently, because most of these formats do not carry enough information to detect a mismatch.
- Serialized bytes from the network are untrusted input. Bounds, nesting depth, and allocation limits must be enforced, or verification must be performed, before use.
- Compactness matters less than it seems for small messages, because transport headers can exceed the payload, but it dominates for high-rate streams on constrained links.
- Format overhead is negligible next to the payload for large sensor blobs. Copy count and memory layout matter more there.

---

### Foundational Concepts

#### Design Axes

| Axis | Question | Spectrum |
| --- | --- | --- |
| Schema | Must both sides share a type definition? | Schemaless (MessagePack) to schema-required (the other four) |
| Self-description | Can a reader parse the bytes without the schema? | MessagePack: structure yes, meaning only by convention. Protobuf: field numbers and wire types, but no names or exact types |
| Decode vs. access | Is there a parse step that builds objects? | Parse into objects (CDR, Protobuf, MessagePack) vs. read in place (FlatBuffers, Cap'n Proto) |
| Field identification | How does a reader find a field? | By position (final CDR), by tag number (Protobuf), by vtable slot (FlatBuffers), by fixed layout offset (Cap'n Proto), by key string or position (MessagePack) |
| Evolution | Can old and new software interoperate after a schema change? | Strict lockstep (final CDR) to well-supported add/deprecate rules (Protobuf, FlatBuffers, Cap'n Proto) |
| Determinism | Do equal values always produce equal bytes? | Needed for hashing, signing, caching, and deduplication. Most formats are not canonical by default |
| Framing | Do the bytes delimit themselves? | MessagePack values and Cap'n Proto framed messages do. Raw Protobuf, FlatBuffers, and CDR payloads need an outer length |

#### Alignment, Endianness, and Padding

- **Alignment**: some formats place a value at an offset divisible by its size, inserting padding bytes. For offset $o$ and alignment $a$:

$$pad(o, a) = (a - (o \bmod a)) \bmod a$$

For example, a `double` (8-byte alignment) following a 4-byte integer at offset 4 needs $pad(4, 8) = 4$ bytes of padding.

- **Endianness**: CDR records its byte order in a header so receivers swap when needed. Protobuf, FlatBuffers, and Cap'n Proto fix little-endian. MessagePack fixes big-endian.
- **Padding contents** are usually zero but are generally not guaranteed. Never hash or sign bytes that were re-serialized by a different implementation and assume identical padding.

#### Variable-Length Integers

Protobuf stores integers in base-128 groups, 7 data bits per byte, least-significant group first, with the high bit as a continuation flag. For $v \ge 1$ the encoded length is:

$$n = \left\lceil \frac{\lfloor \log_2 v \rfloor + 1}{7} \right\rceil$$

For $v = 150$, $\lfloor \log_2 150 \rfloor + 1 = 8$ bits, so $n = \lceil 8/7 \rceil = 2$ bytes. Small magnitudes are cheap, but a high-entropy 64-bit value can need 10 bytes.

**ZigZag encoding** maps signed integers to unsigned ones so small negatives stay small (32-bit, arithmetic right shift):

$$zz(n) = (n \ll 1) \oplus (n \gg 31), \qquad n = (z \gg 1) \oplus -(z \,\&\, 1)$$

#### Bandwidth Budget

For message size $S$ bytes at rate $f$ Hz, the payload bandwidth is $B = 8 f S$ bits per second. A 40-byte message at 200 Hz needs $8 \times 200 \times 40 = 64{,}000$ bps. A 100,000-point cloud at 16 bytes per point and 10 Hz needs $16 \times 10^5 \times 10 \times 8 = 128$ Mbps. For the first case, transport headers (UDP/IP, RTPS, TLS records) can match or exceed the payload [Inference: depends on the stack], while in the second the serialization overhead is a rounding error.

---

### Reference Message and Wire Size Comparison

All five formats below encode the same logical message, so their layouts can be compared directly:

| Field | Type | Value |
| --- | --- | --- |
| `id` | 32-bit signed integer | 150 |
| `x` | 64-bit float | 1.5 |
| `frame` | UTF-8 string | `"map"` |
| `deltas` | sequence of 32-bit signed integers | `[1, -1, 300]` |

| Encoding | Bytes | Notes |
| --- | --- | --- |
| JSON (compact UTF-8, text baseline) | 52 | Field names and decimal text repeated every message |
| MessagePack | 40 | Keys travel with each message, values use the smallest integer form |
| Protobuf | 23 | Numeric tags, varints, no names |
| CDR XCDR1 (final type, little-endian) | 44 | 40 payload + 4 header, includes 4 padding bytes |
| CDR XCDR2 (final type, little-endian) | 40 | 36 payload + 4 header, maximum alignment is 4 |
| Cap'n Proto (unpacked, one segment, framed) | 72 | 64 bytes without the 8-byte segment table |
| FlatBuffers | roughly 60–72 [Inference] | Root offset, vtable, table, string, vector, plus alignment padding. Exact size depends on builder behavior |

These sizes apply only to this message. Rankings change with data: large `double` arrays cost about 8 bytes per element in Protobuf (packed), CDR, FlatBuffers, and Cap'n Proto alike, while MessagePack spends an extra tag byte per element unless the array is stored as a binary blob.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 390" width="800" height="390" font-family="Helvetica, Arial, sans-serif">
<title>Wire Size Comparison for the Pose Message (svg_diagram)</title>
<rect x="0" y="0" width="800" height="390" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Wire Size Comparison for the Pose Message (svg_diagram)</text>
<text x="400" y="44" text-anchor="middle" font-size="11" fill="#444444">Bar width is proportional to byte count (8 px per byte)</text>
<text x="10" y="89" font-size="12" fill="#111111">Protobuf</text>
<rect x="160" y="70" width="24" height="28" fill="#cfe3ff" stroke="#333333" />
<text x="172" y="89" text-anchor="middle" font-size="10" fill="#111111">id</text>
<rect x="184" y="70" width="72" height="28" fill="#d4f0d0" stroke="#333333" />
<text x="220" y="89" text-anchor="middle" font-size="10" fill="#111111">x</text>
<rect x="256" y="70" width="40" height="28" fill="#ffe2bf" stroke="#333333" />
<text x="276" y="89" text-anchor="middle" font-size="10" fill="#111111">frame</text>
<rect x="296" y="70" width="48" height="28" fill="#e6d7ff" stroke="#333333" />
<text x="320" y="89" text-anchor="middle" font-size="10" fill="#111111">deltas</text>
<text x="352" y="89" font-size="12" fill="#111111">23 B</text>
<text x="10" y="139" font-size="12" fill="#111111">MessagePack</text>
<rect x="160" y="120" width="8" height="28" fill="#dddddd" stroke="#333333" />
<rect x="168" y="120" width="40" height="28" fill="#cfe3ff" stroke="#333333" />
<text x="188" y="139" text-anchor="middle" font-size="10" fill="#111111">id</text>
<rect x="208" y="120" width="88" height="28" fill="#d4f0d0" stroke="#333333" />
<text x="252" y="139" text-anchor="middle" font-size="10" fill="#111111">x</text>
<rect x="296" y="120" width="80" height="28" fill="#ffe2bf" stroke="#333333" />
<text x="336" y="139" text-anchor="middle" font-size="10" fill="#111111">frame</text>
<rect x="376" y="120" width="104" height="28" fill="#e6d7ff" stroke="#333333" />
<text x="428" y="139" text-anchor="middle" font-size="10" fill="#111111">deltas</text>
<text x="488" y="139" font-size="12" fill="#111111">40 B</text>
<text x="10" y="189" font-size="12" fill="#111111">CDR (XCDR2)</text>
<rect x="160" y="170" width="32" height="28" fill="#dddddd" stroke="#333333" />
<text x="176" y="189" text-anchor="middle" font-size="10" fill="#111111">hdr</text>
<rect x="192" y="170" width="32" height="28" fill="#cfe3ff" stroke="#333333" />
<text x="208" y="189" text-anchor="middle" font-size="10" fill="#111111">id</text>
<rect x="224" y="170" width="64" height="28" fill="#d4f0d0" stroke="#333333" />
<text x="256" y="189" text-anchor="middle" font-size="10" fill="#111111">x</text>
<rect x="288" y="170" width="64" height="28" fill="#ffe2bf" stroke="#333333" />
<text x="320" y="189" text-anchor="middle" font-size="10" fill="#111111">frame</text>
<rect x="352" y="170" width="128" height="28" fill="#e6d7ff" stroke="#333333" />
<text x="416" y="189" text-anchor="middle" font-size="10" fill="#111111">deltas</text>
<text x="488" y="189" font-size="12" fill="#111111">40 B</text>
<text x="10" y="239" font-size="12" fill="#111111">CDR (XCDR1)</text>
<rect x="160" y="220" width="32" height="28" fill="#dddddd" stroke="#333333" />
<text x="176" y="239" text-anchor="middle" font-size="10" fill="#111111">hdr</text>
<rect x="192" y="220" width="32" height="28" fill="#cfe3ff" stroke="#333333" />
<text x="208" y="239" text-anchor="middle" font-size="10" fill="#111111">id</text>
<rect x="224" y="220" width="32" height="28" fill="#ffc9c9" stroke="#333333" />
<text x="240" y="239" text-anchor="middle" font-size="10" fill="#111111">pad</text>
<rect x="256" y="220" width="64" height="28" fill="#d4f0d0" stroke="#333333" />
<text x="288" y="239" text-anchor="middle" font-size="10" fill="#111111">x</text>
<rect x="320" y="220" width="64" height="28" fill="#ffe2bf" stroke="#333333" />
<text x="352" y="239" text-anchor="middle" font-size="10" fill="#111111">frame</text>
<rect x="384" y="220" width="128" height="28" fill="#e6d7ff" stroke="#333333" />
<text x="448" y="239" text-anchor="middle" font-size="10" fill="#111111">deltas</text>
<text x="520" y="239" font-size="12" fill="#111111">44 B</text>
<text x="10" y="289" font-size="12" fill="#111111">Cap'n Proto (unpacked)</text>
<rect x="160" y="270" width="64" height="28" fill="#dddddd" stroke="#333333" />
<text x="192" y="289" text-anchor="middle" font-size="10" fill="#111111">seg hdr</text>
<rect x="224" y="270" width="64" height="28" fill="#dddddd" stroke="#333333" />
<text x="256" y="289" text-anchor="middle" font-size="10" fill="#111111">root ptr</text>
<rect x="288" y="270" width="64" height="28" fill="#cfe3ff" stroke="#333333" />
<text x="320" y="289" text-anchor="middle" font-size="10" fill="#111111">id</text>
<rect x="352" y="270" width="64" height="28" fill="#d4f0d0" stroke="#333333" />
<text x="384" y="289" text-anchor="middle" font-size="10" fill="#111111">x</text>
<rect x="416" y="270" width="128" height="28" fill="#dddddd" stroke="#333333" />
<text x="480" y="289" text-anchor="middle" font-size="10" fill="#111111">pointers</text>
<rect x="544" y="270" width="64" height="28" fill="#ffe2bf" stroke="#333333" />
<text x="576" y="289" text-anchor="middle" font-size="10" fill="#111111">frame</text>
<rect x="608" y="270" width="128" height="28" fill="#e6d7ff" stroke="#333333" />
<text x="672" y="289" text-anchor="middle" font-size="10" fill="#111111">deltas</text>
<text x="744" y="289" font-size="12" fill="#111111">72 B</text>
<rect x="160" y="325" width="14" height="14" fill="#cfe3ff" stroke="#333333" />
<text x="180" y="337" font-size="11" fill="#111111">id</text>
<rect x="230" y="325" width="14" height="14" fill="#d4f0d0" stroke="#333333" />
<text x="250" y="337" font-size="11" fill="#111111">x</text>
<rect x="300" y="325" width="14" height="14" fill="#ffe2bf" stroke="#333333" />
<text x="320" y="337" font-size="11" fill="#111111">frame</text>
<rect x="390" y="325" width="14" height="14" fill="#e6d7ff" stroke="#333333" />
<text x="410" y="337" font-size="11" fill="#111111">deltas</text>
<rect x="480" y="325" width="14" height="14" fill="#dddddd" stroke="#333333" />
<text x="500" y="337" font-size="11" fill="#111111">header, framing, pointer</text>
<rect x="650" y="325" width="14" height="14" fill="#ffc9c9" stroke="#333333" />
<text x="670" y="337" font-size="11" fill="#111111">padding</text>
<text x="160" y="362" font-size="10" fill="#444444">Protobuf and MessagePack segments include each field's tag or key. CDR and Cap'n Proto segments include length prefixes.</text>
<text x="160" y="376" font-size="10" fill="#444444">The Cap'n Proto id segment includes 4 unused bytes in its 8-byte word.</text>
</svg>

---

### CDR (Common Data Representation)

#### Background and Variants

CDR was defined by the OMG for CORBA and is the serialization used by DDS's wire protocol, RTPS (Real-Time Publish-Subscribe). ROS 2 builds on DDS-family middleware, so its topic, service, and action payloads are CDR bytes. The DDS-XTypes specification standardizes two variants:

- **XCDR1**: the classic encoding (also called PLAIN_CDR), with alignment up to 8 bytes. Mutable types use a parameter-list form (PL_CDR).
- **XCDR2**: a newer encoding with a maximum alignment of 4 bytes, plus delimiter headers for appendable and mutable types.

ROS 2 implementations commonly use XCDR1 for plain message types [Inference: depends on the RMW (ROS middleware) implementation and version].

#### Encoding Rules (Final Types)

For a type declared `@final` (no evolution), the encoding is the members written in declaration order with no tags:

| Element | Encoding |
| --- | --- |
| Primitives | Fixed width, aligned to their own size (up to the variant's maximum), relative to the start of the payload after the encapsulation header |
| Boolean, octet, char | 1 byte |
| String | 4-byte unsigned length that includes the terminating NUL, then the bytes, then the NUL |
| Sequence | 4-byte unsigned element count, then the elements |
| Fixed-size array | Elements only, no count |
| Struct | Members in order. Padding is inserted only before a member that needs alignment |
| Union | Discriminator, then the selected member |

- **Encapsulation header** (4 bytes): a 2-byte big-endian *representation identifier* followed by 2 bytes of options. For XCDR1, `00 00` is big-endian and `00 01` is little-endian. For XCDR2 plain types, `00 06` is big-endian and `00 07` is little-endian. Receivers byte-swap if the writer's order differs from their own.
- **Extensibility** (XTypes): `@final` means exact lockstep. `@appendable` allows adding members at the end (XCDR2 adds a 4-byte length header, DHEADER, in front of the struct). `@mutable` allows reordering, adding, and removing members through per-member identifiers (PL_CDR variants).

The default extensibility for IDL types under XTypes is not `@final`, so declare it explicitly when you depend on a byte layout.

#### Schema (OMG IDL and the ROS Equivalent)

```idl
module robot {
  @final
  struct Pose {
    long id;
    double x;
    string frame;
    sequence<long> deltas;
  };
};
```

```text
# ROS 2 .msg equivalent (converted to IDL by the build tooling)
int32 id
float64 x
string frame
int32[] deltas
```

#### Worked Layout (XCDR1, Little-Endian)

| Offset (after header) | Bytes | Meaning |
| --- | --- | --- |
| 0–3 | `96 00 00 00` | `id` = 150 |
| 4–7 | `00 00 00 00` | Padding so the `double` lands on an 8-byte boundary |
| 8–15 | `00 00 00 00 00 00 f8 3f` | `x` = 1.5 (IEEE-754 little-endian) |
| 16–19 | `04 00 00 00` | String length 4 (3 characters + NUL) |
| 20–23 | `6d 61 70 00` | `"map"` and NUL |
| 24–27 | `03 00 00 00` | Sequence length 3 |
| 28–39 | `01 00 00 00 ff ff ff ff 2c 01 00 00` | 1, −1, 300 |

Under XCDR2 the 4-byte padding disappears because `double` aligns to 4, giving a 36-byte payload. Under `@appendable` with XCDR2, a 4-byte DHEADER holding the body length precedes the members, so the payload is 40 bytes and the representation identifier is the delimited form.

**Example**

```python
import struct


class CdrWriter:
    """Illustrative little-endian writer for final types. Not a complete CDR implementation."""

    def __init__(self, xcdr2: bool = False):
        self.max_align = 4 if xcdr2 else 8      # XCDR1 aligns up to 8, XCDR2 up to 4
        self.header = b"\x00\x07\x00\x00" if xcdr2 else b"\x00\x01\x00\x00"
        self.buf = bytearray()                  # alignment origin is the start of this buffer

    def _align(self, size: int) -> None:
        a = min(size, self.max_align)
        self.buf.extend(b"\x00" * ((-len(self.buf)) % a))

    def u32(self, v: int) -> None:
        self._align(4)
        self.buf += struct.pack("<I", v)

    def i32(self, v: int) -> None:
        self._align(4)
        self.buf += struct.pack("<i", v)

    def f64(self, v: float) -> None:
        self._align(8)
        self.buf += struct.pack("<d", v)

    def string(self, s: str) -> None:
        raw = s.encode("utf-8") + b"\x00"       # the length counts the NUL terminator
        self.u32(len(raw))
        self.buf += raw

    def seq_i32(self, items) -> None:
        self.u32(len(items))
        for v in items:
            self.i32(v)

    def finish(self) -> bytes:
        return self.header + bytes(self.buf)


class CdrReader:
    """Matching reader with bounds checks. Handles only the two little-endian identifiers."""

    def __init__(self, data: bytes):
        rep_id = int.from_bytes(data[0:2], "big")
        if rep_id == 0x0001:
            self.max_align = 8
        elif rep_id == 0x0007:
            self.max_align = 4
        else:
            raise ValueError(f"unsupported representation id {rep_id:#06x}")
        self.data = memoryview(data)[4:]
        self.pos = 0

    def _take(self, fmt: str, size: int):
        self.pos += (-self.pos) % min(size, self.max_align)
        if self.pos + size > len(self.data):
            raise ValueError("truncated payload")
        (v,) = struct.unpack_from(fmt, self.data, self.pos)
        self.pos += size
        return v

    def u32(self): return self._take("<I", 4)
    def i32(self): return self._take("<i", 4)
    def f64(self): return self._take("<d", 8)

    def string(self) -> str:
        n = self.u32()
        if n == 0 or self.pos + n > len(self.data):
            raise ValueError("bad string length")
        raw = bytes(self.data[self.pos:self.pos + n])
        self.pos += n
        if raw[-1] != 0:
            raise ValueError("missing NUL terminator")
        return raw[:-1].decode("utf-8")

    def seq_i32(self):
        n = self.u32()
        if n * 4 > len(self.data) - self.pos:    # reject absurd counts before allocating
            raise ValueError("sequence length exceeds buffer")
        return [self.i32() for _ in range(n)]


def read_pose(blob: bytes) -> dict:
    r = CdrReader(blob)
    return {"id": r.i32(), "x": r.f64(), "frame": r.string(), "deltas": r.seq_i32()}


def grouped(b: bytes) -> str:
    h = b.hex()
    return " ".join(h[i:i + 8] for i in range(0, len(h), 8))


for xcdr2 in (False, True):
    w = CdrWriter(xcdr2)
    w.i32(150); w.f64(1.5); w.string("map"); w.seq_i32([1, -1, 300])
    blob = w.finish()
    print(f"XCDR{2 if xcdr2 else 1}: {len(blob)} bytes")
    print(grouped(blob))
    assert read_pose(blob) == {"id": 150, "x": 1.5, "frame": "map", "deltas": [1, -1, 300]}
```

**Output**

```text
XCDR1: 44 bytes
00010000 96000000 00000000 00000000 0000f83f 04000000 6d617000 03000000 01000000 ffffffff 2c010000
XCDR2: 40 bytes
00070000 96000000 00000000 0000f83f 04000000 6d617000 03000000 01000000 ffffffff 2c010000
```

#### CDR in ROS 2

```python
from geometry_msgs.msg import Point
from rclpy.serialization import deserialize_message, serialize_message

raw = serialize_message(Point(x=1.0, y=2.0, z=3.0))   # bytes, including the 4-byte header
msg = deserialize_message(raw, Point)
```

For three `float64` fields this typically yields 28 bytes: header `00 01 00 00` followed by three little-endian doubles [Inference: header bytes and size can vary by middleware and version]. In C++, `rclcpp::Serialization<T>` and `rclcpp::SerializedMessage` provide the equivalent API, and generic subscriptions can receive raw serialized bytes without deserializing. Recording tools such as rosbag2 store these serialized bytes unchanged, inside either an SQLite3 file or an MCAP container (a log container format that tags each channel with its message encoding, such as `cdr`, `protobuf`, `flatbuffer`, or `json`).

#### Strengths, Limits, and Pitfalls

- **Strengths**: no per-field overhead for final types, universal support in DDS stacks, and mature code generators (eProsima Fast-CDR, Cyclone DDS, and others).
- **No self-description**: a reader with the wrong type definition decodes garbage with no error. Check type names and, where available, type hashes or descriptions at discovery time.
- **Padding contents are not guaranteed**, so do not rely on byte equality across implementations.
- **Hostile lengths**: a sequence or string length field can claim gigabytes. Validate against remaining bytes before allocating, as the reader above does.
- **Not a general-purpose archive format on its own**: store the schema alongside recordings (as MCAP does).

---

### Protocol Buffers (Protobuf)

#### Wire Format

A Protobuf message is a sequence of *key-value records*. Each record starts with a varint key:

$$key = (field\_number \ll 3) \;\mathrm{OR}\; wire\_type$$

| Wire type | Name | Used for |
| --- | --- | --- |
| 0 | VARINT | `int32`, `int64`, `uint32`, `uint64`, `sint32`, `sint64`, `bool`, enums |
| 1 | I64 | `fixed64`, `sfixed64`, `double` |
| 2 | LEN | `string`, `bytes`, embedded messages, packed repeated fields (a varint length, then the bytes) |
| 5 | I32 | `fixed32`, `sfixed32`, `float` |
| 3, 4 | Group start/end | Deprecated |

Behaviors to know:

- Negative `int32` and `int64` values encode as 10-byte varints (sign-extended to 64 bits). Use `sint32`/`sint64` when negatives are common.
- Repeated scalar fields are *packed* by default in proto3: one LEN record containing the concatenated elements.
- In proto3, scalar fields have *implicit presence* by default: a value equal to the type's default (0, empty string) is omitted from the wire and cannot be distinguished from "unset". Declare a field `optional` to get explicit presence.
- Records may appear in any order, and when the same non-repeated field appears more than once the last value wins. Concatenating two serialized messages therefore *merges* them. This is why streams need an outer length prefix.
- Unknown fields are skipped by parsers and, in current implementations (since 3.5), preserved on re-serialization [version-dependent].
- `oneof` models alternatives, `map<K,V>` is encoded as repeated key-value entry messages with unspecified ordering, and well-known types such as `Timestamp` (int64 seconds plus int32 nanoseconds) and `Duration` exist.
- Newer toolchains are moving from `syntax = "proto3"` toward *Protobuf Editions*, which replace the syntax declaration with per-feature settings [version-dependent: check the current release notes].

#### Schema

```proto
syntax = "proto3";
package robot.v1;

message Pose {
  int32 id = 1;
  double x = 2;
  string frame = 3;
  repeated sint32 deltas = 4;   // packed, ZigZag-encoded

  reserved 5, 6;                 // retired numbers must never be reused
  reserved "legacy_flag";
}
```

#### Worked Encoding

| Bytes | Meaning |
| --- | --- |
| `08 96 01` | Key for field 1 (varint), value 150 = `0x96 0x01` |
| `11` + `00 00 00 00 00 00 f8 3f` | Key for field 2 (64-bit), the double 1.5 |
| `1a 03 6d 61 70` | Key for field 3 (LEN), length 3, `"map"` |
| `22 04 02 01 d8 04` | Key for field 4 (LEN), length 4, packed ZigZag varints: 1→`02`, −1→`01`, 300→600→`d8 04` |

**Example**

```python
import struct


def varint(n: int) -> bytes:
    out = bytearray()
    while True:
        byte = n & 0x7F
        n >>= 7
        if n:
            out.append(byte | 0x80)
        else:
            out.append(byte)
            return bytes(out)


def zigzag32(n: int) -> int:
    return ((n \<\< 1) ^ (n \>\> 31)) & 0xFFFFFFFF


def tag(field: int, wire_type: int) -> bytes:
    return varint((field << 3) | wire_type)


def encode_pose(id_: int, x: float, frame: str, deltas: list[int]) -> bytes:
    out = bytearray()
    if id_ != 0:                                        # proto3 omits implicit-presence defaults
        out += tag(1, 0) + varint(id_ & 0xFFFFFFFFFFFFFFFF)   # negatives become 10-byte varints
    if x != 0.0:
        out += tag(2, 1) + struct.pack("<d", x)
    if frame:
        raw = frame.encode("utf-8")
        out += tag(3, 2) + varint(len(raw)) + raw
    if deltas:
        packed = b"".join(varint(zigzag32(d)) for d in deltas)
        out += tag(4, 2) + varint(len(packed)) + packed
    return bytes(out)


def read_varint(buf: bytes, pos: int):
    shift = result = 0
    while True:
        if pos >= len(buf):
            raise ValueError("truncated varint")
        b = buf[pos]
        pos += 1
        result |= (b & 0x7F) << shift
        if not b & 0x80:
            return result, pos
        shift += 7
        if shift > 63:
            raise ValueError("varint too long")


def decode_pose(buf: bytes) -> dict:
    msg, pos = {"id": 0, "x": 0.0, "frame": "", "deltas": []}, 0

    def take(n: int, at: int) -> bytes:
        if at + n > len(buf):
            raise ValueError("truncated field")
        return buf[at:at + n]

    while pos < len(buf):
        key, pos = read_varint(buf, pos)
        field, wt = key >> 3, key & 7
        if wt == 0:
            val, pos = read_varint(buf, pos)
        elif wt == 1:
            val, pos = take(8, pos), pos + 8
        elif wt == 5:
            val, pos = take(4, pos), pos + 4
        elif wt == 2:
            n, pos = read_varint(buf, pos)
            val, pos = take(n, pos), pos + n
        else:
            raise ValueError(f"unsupported wire type {wt}")
        if field == 1:
            v = val & 0xFFFFFFFF
            msg["id"] = v - (1 << 32) if v >= (1 \<\< 31) else v
        elif field == 2:
            msg["x"] = struct.unpack("<d", val)[0]
        elif field == 3:
            msg["frame"] = val.decode("utf-8")
        elif field == 4:
            p = 0
            while p < len(val):
                z, p = read_varint(val, p)
                msg["deltas"].append((z \>\> 1) ^ -(z & 1))
        # any other field number falls through: unknown fields are skipped
    return msg


enc = encode_pose(150, 1.5, "map", [1, -1, 300])
print(enc.hex(), len(enc))
print(decode_pose(enc))
newer = enc + tag(6, 0) + varint(1)                     # a "future" field this reader does not know
print(decode_pose(newer) == decode_pose(enc))
```

**Output**

```text
08960111000000000000f83f1a036d617022040201d804 23
{'id': 150, 'x': 1.5, 'frame': 'map', 'deltas': [1, -1, 300]}
True
```

With generated code the same message is built as follows. The module path depends on how `protoc` is invoked, and serialized bytes are expected to match for this message because implementations typically write fields in field-number order, which is not guaranteed:

```bash
protoc -I proto --python_out=gen proto/robot/v1/pose.proto
```

```python
from robot.v1 import pose_pb2

p = pose_pb2.Pose(id=150, x=1.5, frame="map", deltas=[1, -1, 300])
data = p.SerializeToString()
q = pose_pb2.Pose.FromString(data)
```

`protoc --decode_raw < message.bin` prints the tag-and-value structure of any serialized message without the schema, which is useful for debugging.

#### Schema Evolution Rules

- Add fields with **new** numbers. Old readers skip them, and new readers see defaults when old writers omit them.
- **Never reuse** a field number or change its meaning. Retire it with `reserved` (numbers and names).
- Renaming a field is wire-safe, but it breaks the JSON mapping and source code that uses the old name.
- Some type changes are wire-compatible with caveats: `int32`, `uint32`, `int64`, `uint64`, and `bool` share the varint wire type (with truncation and sign hazards). `sint32` and `sint64` are interchangeable with each other but not with plain integers. `fixed32`/`sfixed32` and `fixed64`/`sfixed64` pair up. `string` and `bytes` are compatible only for valid UTF-8 content.
- Automate checks: `buf lint` and `buf breaking --against '.git#branch=main'` detect breaking schema changes in CI.

#### Strengths, Limits, and Pitfalls

- **Strengths**: excellent evolution story, broad language support, gRPC integration, and mature tooling. Small embedded targets can use compact C implementations such as nanopb.
- **Parse cost**: decoding allocates and populates objects. Arena allocation (C++) and newer runtimes reduce this but do not eliminate it.
- **Not canonical**: map ordering, unknown-field handling, and implementation differences mean serialized bytes are not a stable hash or signature input. A deterministic-serialization mode exists in some runtimes but is not guaranteed to be stable across versions or languages [version-dependent].
- **Message size limits**: implementations cap messages (2 GiB is the hard limit) and gRPC applies its own smaller defaults. Bulk sensor data should use chunking or a side channel.
- **Recursion limits** protect against deeply nested malicious input, typically around 100 levels by default in the reference implementations [version-dependent].
- **Framing**: use a length prefix (for example, varint-delimited writes) when putting multiple messages on a stream.

---

### FlatBuffers

#### Concept and Layout

FlatBuffers serializes data into a buffer that can be accessed directly, with no parsing step. A reader gets a pointer to the root table and follows offsets to fields on demand. Key structural elements:

- **Root offset**: the buffer begins with a 32-bit unsigned offset to the root table.
- **Table**: starts with a signed 32-bit offset to its **vtable**, followed by inline scalar fields and 32-bit offsets to strings, vectors, and other tables. Offsets are relative and point forward.
- **vtable**: a small array of 16-bit values giving the vtable size, the table size, and the in-table offset of each field slot. A slot value of 0 means the field is absent, and the accessor returns the schema default. Identical vtables are shared (deduplicated) by the builder.
- **struct**: a fixed-layout aggregate stored inline with no vtable and no presence information. It cannot evolve.
- **String**: 32-bit length, bytes, NUL terminator. **Vector**: 32-bit length followed by elements.
- Buffers are little-endian on the wire. The builder fills the buffer from the end toward the start, so children are written before their parents.

```text
(conceptual layout)
root uoffset32 ---> table
table  : [soffset32 to vtable][inline scalars and uoffsets to children ...]
vtable : [vtable_bytes u16][table_bytes u16][slot0 u16][slot1 u16][slot2 u16][slot3 u16]
string : [length u32][bytes ...][0x00]
vector : [length u32][element ...]
```

Fields equal to their default are not stored unless the builder is told to force defaults, which keeps sparse tables small and also means a reader cannot tell "absent" from "explicitly default" without checking the vtable.

#### Schema

```fbs
namespace robot;

enum Mode : byte { Idle = 0, Moving = 1, Fault = 2 }

struct Vec3 { x: float; y: float; z: float; }   // fixed layout, no evolution

table Pose {
  id: int;
  x: double;
  frame: string;
  deltas: [int];
}

root_type Pose;
// file_identifier "POSE";   // optional 4-byte tag stored at offset 4
```

Other schema features: `union` (a type-tag field plus an offset field), `(required)` on strings, vectors, and tables, `(deprecated)`, explicit field `id:` attributes, and `(key)` on a table field to allow binary search in sorted vectors.

**Example**

```bash
flatc --cpp --gen-mutable pose.fbs
```

```cpp
#include "pose_generated.h"
#include <vector>

// Writing
flatbuffers::FlatBufferBuilder fbb(128);
auto frame  = fbb.CreateString("map");                    // children first
std::vector<int32_t> d{1, -1, 300};
auto deltas = fbb.CreateVector(d);
auto pose   = robot::CreatePose(fbb, 150, 1.5, frame, deltas);
robot::FinishPoseBuffer(fbb, pose);
const uint8_t* buf = fbb.GetBufferPointer();
size_t size = fbb.GetSize();

// Reading untrusted bytes: verify first, then access in place
flatbuffers::Verifier verifier(buf, size);
if (!robot::VerifyPoseBuffer(verifier)) {
  // reject the message
}
const robot::Pose* p = robot::GetPose(buf);
int32_t id = p->id();
double x = p->x();
if (p->frame()) { std::string f = p->frame()->str(); }     // string fields may be null
if (p->deltas()) { for (auto v : *p->deltas()) { /* ... */ } }
```

Generated names and options (for example, enum naming and the Object API with `--gen-object-api`) vary with `flatc` version and flags.

**Output**

```text
size   : implementation-dependent, roughly 60-72 bytes for this message
id     : 150
x      : 1.5
frame  : map
deltas : 1 -1 300
```

For inspection and conformance work, `flatc --binary` builds buffers from JSON text and `flatc --json` converts buffers back. `flatc --conform old.fbs new.fbs` checks that a new schema remains compatible with the old one.

#### Schema Evolution Rules

- Add new table fields **only at the end** of the declaration, or give every field an explicit `id` and keep them stable.
- **Never remove** a field. Mark it `(deprecated)` so its slot is retained.
- Do not change a field's type or default value for deployed data. Neither is safe in general.
- Renaming is wire-safe. Reordering without explicit `id` values is not.
- Enums: append new values and do not renumber.

#### Strengths, Limits, and Pitfalls

- **Strengths**: no decode step, random access, memory-mappable files, small code size, and many language bindings. `XAsNumpy`-style accessors in the Python bindings expose vectors without copying.
- **Verification is mandatory for untrusted data.** Without a verifier, a malicious buffer can direct reads out of bounds. The C++ verifier enforces limits such as maximum nesting depth and number of tables (defaults vary by version).
- **Alignment**: the buffer start must satisfy the alignment of the types it contains on platforms that fault on unaligned access. Copy into aligned storage if bytes arrive at arbitrary offsets.
- **Mutation** is limited to in-place scalar overwrites with the generated mutators. Structural changes require rebuilding.
- **Builder discipline**: strings and vectors must be created before the table that references them, and no nested table construction may be interleaved.
- **Not canonical**: vtable sharing and builder ordering can make equal data produce different bytes.
- **FlexBuffers**, the schemaless sibling in the same project, trades the schema for a self-describing layout.

---

### Cap'n Proto

#### Concept and Layout

Cap'n Proto's wire layout is designed so that the in-memory representation of a message *is* the serialized form. Everything is aligned to 8-byte **words**.

- **Message** = one or more **segments** (contiguous word arrays). The framing begins with a *segment table*: a 32-bit value equal to the segment count minus one, then one 32-bit size (in words) per segment, padded to a word boundary.
- **Struct** = a fixed-size *data section* (scalars, packed in ordinal order with holes filled) followed by a *pointer section* (one 64-bit pointer per pointer-typed field).
- **Pointers** are 64-bit words. The low 2 bits select the kind: 0 struct, 1 list, 2 far (to another segment), 3 capability (RPC reference). For a struct pointer, bits 2–31 hold a signed word offset, bits 32–47 the data-section size in words, and bits 48–63 the pointer-section size. For a list pointer, bits 2–31 hold the offset, bits 32–34 the element-size code, and bits 35–63 the element count.
- **Defaults are XORed in**: a field's stored value is XORed with its default, so zero-filled memory reads as the schema defaults and unused regions compress well.
- **Packing** (optional) compresses a message word by word: each 8-byte word is prefixed by a tag byte whose bits mark which bytes are non-zero, and only those bytes follow. Runs of all-zero or all-nonzero words are further run-length encoded.

#### Schema

```capnp
@0xb7f5a1c3d2e4f601;           # unique 64-bit file ID (top bit set)

using Cxx = import "/capnp/c++.capnp";
$Cxx.namespace("robot");

struct Pose {
  id @0 :Int32;
  x @1 :Float64;
  frame @2 :Text;
  deltas @3 :List(Int32);
}
```

Each field has an **ordinal** (`@N`) that defines its position in the layout and must never change. Schemas also support `enum`, `union`, `group`, generics, constants, and interfaces for RPC.

#### Worked Layout (Unpacked, Single Segment)

| Word | Bytes (little-endian) | Meaning |
| --- | --- | --- |
| segment table | `00 00 00 00 08 00 00 00` | Segment count − 1 = 0, segment 0 holds 8 words |
| 0 | `00 00 00 00 02 00 02 00` | Root struct pointer: offset 0, 2 data words, 2 pointer words |
| 1 | `96 00 00 00 00 00 00 00` | `id` = 150 in the low half, unused high half |
| 2 | `00 00 00 00 00 00 f8 3f` | `x` = 1.5 |
| 3 | `05 00 00 00 22 00 00 00` | `frame`: list pointer, offset +1 word, byte elements, count 4 (includes NUL) |
| 4 | `05 00 00 00 1c 00 00 00` | `deltas`: list pointer, offset +1 word, 4-byte elements, count 3 |
| 5 | `6d 61 70 00 00 00 00 00` | `"map"`, NUL, padding to a word |
| 6 | `01 00 00 00 ff ff ff ff` | `deltas[0]`, `deltas[1]` |
| 7 | `2c 01 00 00 00 00 00 00` | `deltas[2]`, padding |

This layout is derived from the encoding rules and assumes the builder allocates the text before the list [Inference: object placement depends on allocation order]. Confirm byte-exact output with the `capnp` tool or by dumping `messageToFlatArray` for your schema.

**Example**

```bash
capnp compile -oc++ pose.capnp
```

```cpp
#include <capnp/message.h>
#include <capnp/serialize.h>
#include <capnp/serialize-packed.h>
#include "pose.capnp.h"

// Writing
capnp::MallocMessageBuilder message;
robot::Pose::Builder pose = message.initRoot<robot::Pose>();
pose.setId(150);
pose.setX(1.5);
pose.setFrame("map");
auto deltas = pose.initDeltas(3);
deltas.set(0, 1);
deltas.set(1, -1);
deltas.set(2, 300);

kj::Array<capnp::word> words = capnp::messageToFlatArray(message);   // framed bytes
auto bytes = words.asBytes();                                         // 72 bytes for this message

// Reading with explicit limits for untrusted input
capnp::ReaderOptions opts;
opts.traversalLimitInWords = 1024 * 1024;   // bounds total work per message
opts.nestingLimit = 32;
capnp::FlatArrayMessageReader reader(words.asPtr(), opts);
robot::Pose::Reader r = reader.getRoot<robot::Pose>();
double x = r.getX();
```

For compact transport, `capnp::writePackedMessageToFd` and `capnp::PackedFdMessageReader` apply and remove the packing step. API names and header organization vary across versions. The `capnp decode` and `capnp encode` commands convert between binary and text for debugging.

**Output**

```text
framed size (unpacked) : 72 bytes (8-byte segment table + 8 words)
id     : 150
x      : 1.5
frame  : map
deltas : 1 -1 300
```

#### Schema Evolution Rules

- Add new fields with the **next unused ordinal**. Ordinals are assigned in declaration order and may not be skipped or reused.
- Do not change a field's type or ordinal. Renaming is wire-safe, and a few type upgrades are allowed by the specification (for example, a list of primitives to a list of structs), so consult the language guide before relying on one.
- Old readers ignore fields they do not know, and new readers see defaults for fields that old writers never wrote, because the data section is zero-padded.
- Treat removal as deprecation: rename the field and stop using it.

#### Strengths, Limits, and Pitfalls

- **Strengths**: no encode/decode step, random access, optional packing, a defined canonical form (suitable for hashing and signing; helper availability varies by implementation), and a capability-based RPC system with promise pipelining.
- **Space**: fixed layouts cost bytes for absent or zero fields unless packed. Packing costs CPU and removes the ability to read in place.
- **Security**: set the traversal and nesting limits. A malicious message can make a reader do far more work than its byte size suggests, and the traversal limit exists to bound that.
- **Ecosystem**: reference implementations exist for C++, and community implementations vary in completeness and RPC support across other languages [Inference]. Check your target language.
- **Alignment**: word-aligned reads require an 8-byte aligned buffer on strict platforms.

---

### MessagePack

#### Format

MessagePack encodes JSON-like values (nil, booleans, integers, floats, strings, binary blobs, arrays, maps) plus application-defined extension types. Each value begins with a type-and-length byte, and multi-byte numbers are big-endian.

| Prefix | Meaning |
| --- | --- |
| `00`–`7f` | Positive fixint (0–127) |
| `80`–`8f` | Fixmap (0–15 entries) |
| `90`–`9f` | Fixarray (0–15 elements) |
| `a0`–`bf` | Fixstr (0–31 bytes) |
| `c0`, `c2`, `c3` | nil, false, true |
| `c4`–`c6` | bin8, bin16, bin32 (raw bytes) |
| `c7`–`c9` | ext8, ext16, ext32 |
| `ca`, `cb` | float32, float64 |
| `cc`–`cf` | uint8, uint16, uint32, uint64 |
| `d0`–`d3` | int8, int16, int32, int64 |
| `d4`–`d8` | fixext1, 2, 4, 8, 16 |
| `d9`–`db` | str8, str16, str32 |
| `dc`, `dd` | array16, array32 |
| `de`, `df` | map16, map32 |
| `e0`–`ff` | Negative fixint (−32 to −1) |

- Writers normally choose the smallest representation for an integer, but readers must accept any valid encoding.
- `str` (UTF-8 text) and `bin` (raw bytes) are distinct types in the current specification. Older libraries that predate this split need explicit flags to keep them apart.
- **Extension types**: type codes 0–127 are application-defined and −128 to −1 are reserved for the specification. Code −1 is the standard *timestamp* extension (4-, 8-, or 12-byte forms).
- Map keys may be any type, but many libraries restrict keys to strings by default for safety and interoperability.
- There is no schema, so field meaning, units, and evolution are conventions. A common convention is a string-keyed map where readers ignore unknown keys. A positional array is smaller but fragile.

**Example**

```python
import json
import struct
from dataclasses import dataclass

import msgpack

pose = {"id": 150, "x": 1.5, "frame": "map", "deltas": [1, -1, 300]}

packed = msgpack.packb(pose, use_bin_type=True)
print(packed.hex(), len(packed))
print(len(json.dumps(pose, separators=(",", ":")).encode("utf-8")))
assert msgpack.unpackb(packed, raw=False) == pose


@dataclass
class Vec3:
    x: float
    y: float
    z: float


def default(obj):
    if isinstance(obj, Vec3):
        return msgpack.ExtType(1, struct.pack(">3d", obj.x, obj.y, obj.z))
    raise TypeError(f"cannot serialize {type(obj)!r}")


def ext_hook(code, data):
    if code == 1:
        return Vec3(*struct.unpack(">3d", data))
    return msgpack.ExtType(code, data)


blob = msgpack.packb({"p": Vec3(1.0, 2.0, 3.0)}, default=default, use_bin_type=True)
print(msgpack.unpackb(blob, ext_hook=ext_hook, raw=False))

# Hardened decoding for untrusted input
safe = msgpack.Unpacker(max_buffer_size=1_000_000, max_array_len=10_000, max_map_len=1_000,
                        max_str_len=65_536, max_bin_len=1_000_000, raw=False)
safe.feed(packed)
print(list(safe))
```

**Output**

```text
84a26964cc96a178cb3ff8000000000000a56672616d65a36d6170a664656c7461739301ffcd012c 40
52
{'p': Vec3(x=1.0, y=2.0, z=3.0)}
[{'id': 150, 'x': 1.5, 'frame': 'map', 'deltas': [1, -1, 300]}]
```

Decoding the first output line: `84` (map, 4 entries), `a2 69 64` (`"id"`), `cc 96` (uint8 150), `a1 78` (`"x"`), `cb 3ff8000000000000` (float64 1.5), `a5 66 72 61 6d 65` (`"frame"`), `a3 6d 61 70` (`"map"`), `a6 64 65 6c 74 61 73` (`"deltas"`), `93` (array of 3), `01`, `ff` (−1), `cd 01 2c` (uint16 300). Library options and defaults (such as `use_bin_type` and `strict_map_key`) vary across versions, so check the installed release.

#### Strengths, Limits, and Pitfalls

- **Strengths**: no code generation, trivial to adopt in dynamic languages and browsers, streaming-friendly (values are self-delimiting), and compact relative to JSON.
- **Repeated keys** make small maps larger than schema-based formats. Positional arrays or a key-to-integer dictionary agreed out of band reduce this at the cost of robustness.
- **Numeric arrays** cost a tag byte per element (a `float64` takes 9 bytes). Pack large numeric arrays into a `bin` or `ext` blob and document the element type, byte order, and shape.
- **Type fidelity**: JavaScript numbers cannot hold all 64-bit integers exactly, and implementations differ in how they map integers, floats, `str`, and `bin`.
- **No canonical form**: map ordering and integer-width choices can differ between writers. Related formats such as CBOR (RFC 8949) define deterministic encoding rules if you need them.
- **Resource limits** on array, map, string, and buffer sizes should always be set when decoding untrusted data.

---

### Comparison Matrix

| Attribute | CDR | Protobuf | FlatBuffers | Cap'n Proto | MessagePack |
| --- | --- | --- | --- | --- | --- |
| Schema required | Yes (IDL or ROS `.msg`) | Yes (`.proto`) | Yes (`.fbs`) | Yes (`.capnp`) | No |
| Self-describing | No | Partially (tags and wire types) | No | No | Yes (types, not meaning) |
| Byte order | Declared in header | Little-endian | Little-endian | Little-endian | Big-endian |
| Integer encoding | Fixed, aligned | Varint, ZigZag, or fixed | Fixed | Fixed | Variable by magnitude |
| Decode step | Yes | Yes | No (verify, then access) | No (set limits, then access) | Yes |
| Random field access | No | No | Yes | Yes | No |
| Field lookup | Position, or member ID when mutable | Tag number | vtable slot | Fixed offset | Key string or position |
| Evolution support | By extensibility kind | Strong | Append and deprecate | Append with ordinals | By convention |
| Canonical form | No | No | No | Defined | No |
| Built-in RPC | No (DDS services layered on top) | gRPC (separate project) | Via gRPC integration | Yes | Third-party |
| Typical home | DDS, ROS 2 | Service APIs, storage | Games, large read-mostly data, embedded | Local IPC, RPC systems | Dynamic data, web clients |

#### Evolution Cheat Sheet

| Operation | CDR (final) | Protobuf | FlatBuffers | Cap'n Proto | MessagePack (string-keyed maps) |
| --- | --- | --- | --- | --- | --- |
| Add a field | Breaking | Safe (new number) | Safe at end or with `id` | Safe (next ordinal) | Safe if readers ignore unknown keys |
| Remove a field | Breaking | Safe if number is reserved | Deprecate only | Deprecate only | Safe if readers tolerate absence |
| Rename a field | Safe on wire | Safe on wire | Safe on wire | Safe on wire | Breaking (the name is the key) |
| Reorder fields | Breaking | Safe | Breaking without explicit `id` | Breaking (ordinals fix layout) | Safe |
| Change a type | Breaking | Limited, see compatibility groups | Breaking | Mostly breaking | Reader-dependent |

---

### Selection Guide

```mermaid
flowchart TD
    A[New data stream] --> B{Must interoperate with DDS or ROS 2 peers?}
    B -- yes --> CDR[CDR through the middleware type support]
    B -- no --> C{Schema known and enforced by both ends?}
    C -- no --> MP[MessagePack or CBOR]
    C -- yes --> D{Large payloads read partially or memory mapped?}
    D -- yes --> E{Need RPC or capability model?}
    E -- yes --> CP[Cap'n Proto]
    E -- no --> FB[FlatBuffers]
    D -- no --> F{Broad language support and strict evolution needed?}
    F -- yes --> PB[Protobuf]
    F -- no --> G[Re-check constraints or use the simplest option]
```

| Scenario | Typical choice | Reason |
| --- | --- | --- |
| ROS 2 topics, services, actions | CDR via the RMW layer | Required for DDS interoperability, with generated type support |
| Recording and replay | CDR payloads in MCAP (or SQLite3), or another encoding tagged in MCAP | Container stores schema and encoding per channel |
| Cloud-to-robot and fleet APIs | Protobuf over gRPC | Strong evolution rules, tooling, and language coverage |
| Browser dashboards, scripting | MessagePack or JSON | No code generation, easy debugging |
| High-rate local IPC or memory-mapped data | FlatBuffers or Cap'n Proto | In-place access avoids per-message decode |
| Microcontrollers | nanopb (Protobuf), CBOR, or CDR through micro-ROS | Small footprint, no dynamic allocation options |
| Camera images, point clouds | A thin envelope plus raw bytes | Overhead is irrelevant, copy count dominates |
| Shared memory between processes on one host | Fixed-size plain structs with no serialization | Zero serialization cost, but layout and versioning are your responsibility |

Practical guidance:

- Use one format per boundary and convert explicitly at gateways, with tests. Mixing formats inside one boundary multiplies the compatibility matrix.
- Keep a single source of truth for each schema and pin the code generator version, since generated code and runtime library versions must stay compatible.
- Choose tagged or evolvable formats at boundaries between independently deployed components, and lockstep formats such as final CDR only where both sides are always upgraded together.

---

### Pipeline, Framing, and Validation

```mermaid
flowchart LR
    S[Schema IDL] --> CG[Code generator]
    CG --> W[Writer code]
    CG --> R[Reader code]
    P[Producer object] --> W
    W --> BYTES[(Wire bytes)]
    BYTES --> FR[Framing and size limit]
    FR --> V[Validate bounds and depth]
    V --> R
    R --> C[Consumer object or view]
```

**Framing**

| Format | Delimiting on a byte stream |
| --- | --- |
| CDR | Not self-delimiting. DDS/RTPS carries the payload length in its submessage header |
| Protobuf | Not self-delimiting, and concatenation merges messages. Add a length prefix |
| FlatBuffers | Not self-delimiting. Use a size-prefixed finish call or an outer length |
| Cap'n Proto | Segment table in the framing defines the message size |
| MessagePack | Values are self-delimiting, and a streaming unpacker consumes consecutive values |

**Untrusted-input checklist**

1. **Cap the total message size** before allocating or parsing.
2. **Bound nesting depth and element counts** (recursion limits, traversal limits, array and map limits).
3. **Validate offsets and lengths against the buffer** before use. FlatBuffers needs the verifier, Cap'n Proto relies on its checked readers plus limits, and a hand-written CDR reader needs the checks shown earlier.
4. **Validate semantics after decoding**: ranges, units, finite floats, and enum values. Parsing success does not mean the message is safe to act on.
5. **Authenticate and integrity-protect the transport** or the message, since none of these formats provide it. When signing, sign the bytes as sent rather than re-serialized values, unless you use a canonical form.
6. **Reject type mismatches early** using a type name, schema ID, hash, or file identifier carried alongside the payload.

For commands that move actuators, serialization validity is only the first gate. Enforce limits and stop conditions in the robot's local safety-rated control layer, independent of any message format.

---

### Testing and Compatibility Practice

- **Golden files**: store byte-exact fixtures for each schema version and test that current readers decode them and that current writers reproduce them where determinism is expected.
- **Round-trip property tests**: generate random valid values, encode, decode, and compare.
- **Cross-version matrix**: test old reader with new writer and new reader with old writer, in every language you ship.
- **Fuzzing**: feed random and mutated bytes to decoders (libFuzzer, AFL++, Hypothesis) to find crashes, hangs, and allocation blow-ups.
- **Schema linting in CI**: `buf breaking` for Protobuf and `flatc --conform` for FlatBuffers. Cap'n Proto and CDR/IDL need review conventions or custom checks.

```python
from hypothesis import given, strategies as st

INT32 = st.integers(-2**31, 2**31 - 1)


def test_pose_golden():
    expected = "08960111000000000000f83f1a036d617022040201d804"
    assert encode_pose(150, 1.5, "map", [1, -1, 300]).hex() == expected


@given(INT32, st.floats(allow_nan=False), st.text(max_size=32), st.lists(INT32, max_size=16))
def test_pose_roundtrip(i, x, s, d):
    assert decode_pose(encode_pose(i, x, s, d)) == {"id": i, "x": x, "frame": s, "deltas": d}
```

#### Benchmark Methodology

Performance claims such as "zero-copy is faster" or "varints are slower" depend on data shape, language runtime, allocator, and CPU, so measure your own workload:

- Measure **encode**, **decode**, and **field access** separately. For zero-copy formats the decode cost is near zero, but access involves bounds checks and pointer chasing, and the advantage narrows when every field is read [Inference].
- Use realistic payloads (real recordings or representative generators), warm up, pin CPU frequency and affinity where possible, and report percentiles rather than means.
- Track serialized size both raw and after a general-purpose compressor (for example, zstd or LZ4), since ratios differ by format.
- Include the middleware or transport in an end-to-end latency test, because copies and queuing often outweigh format differences.

```python
import json
import timeit

import msgpack

record = {"id": 150, "x": 1.5, "frame": "map", "deltas": [1, -1, 300]}
N = 200_000
codecs = [
    ("json", lambda o: json.dumps(o, separators=(",", ":")).encode(), json.loads),
    ("msgpack", msgpack.packb, lambda b: msgpack.unpackb(b, raw=False)),
]
for name, enc, dec in codecs:
    blob = enc(record)
    t_enc = timeit.timeit(lambda: enc(record), number=N) / N * 1e6
    t_dec = timeit.timeit(lambda: dec(blob), number=N) / N * 1e6
    print(f"{name:8s} size={len(blob):4d} B  enc={t_enc:7.2f} us  dec={t_dec:7.2f} us")
```

Sizes are deterministic (52 and 40 bytes here), and the timing columns depend entirely on your hardware and Python build.

---

### Common Pitfalls

- Treating a decoded value as valid because parsing succeeded, with no range, unit, or finiteness checks.
- Reusing Protobuf field numbers, reordering FlatBuffers fields without explicit `id` values, or changing Cap'n Proto ordinals.
- Assuming CDR peers share a type definition. A mismatch decodes silently into wrong values.
- Concatenating Protobuf messages on a stream without length prefixes.
- Hashing or signing non-canonical serialized bytes.
- Reading FlatBuffers from untrusted sources without running the verifier, or reading Cap'n Proto without traversal limits.
- Accessing zero-copy buffers after the backing memory is freed or reused, or on misaligned addresses.
- Using MessagePack arrays of floats for bulk data instead of a typed binary blob.
- Mixing `str` and `bin` semantics between MessagePack libraries and languages.
- Relying on timestamps, units, and coordinate frames being implied. Put them in the schema (for example, an int64 nanosecond field and an explicit frame identifier).
- Forgetting that padding bytes and default-valued fields can differ between implementations when comparing raw bytes.

**Conclusion**

Serialization format choice is a boundary-by-boundary engineering decision. CDR is the practical choice wherever DDS or ROS 2 is the transport, and it demands disciplined type management because it carries no field metadata. Protobuf offers the strongest combination of compactness, tooling, and evolution rules for service APIs and stored data. FlatBuffers and Cap'n Proto remove the decode step for large or read-mostly payloads at the cost of stricter validation and layout discipline, with Cap'n Proto adding RPC and a canonical form. MessagePack minimizes setup for dynamic and browser-facing data but pushes schema semantics onto convention. Whatever the choice, define schemas in one place, test evolution in CI, bound every decoder against hostile input, and keep safety-critical behavior in the robot's local control layer rather than in message parsing.

**Related Topics**

- DDS QoS policies, RTPS framing, and DDS-XTypes type assignability
- ROS 2 type descriptions, type hashes, loaned messages, and shared-memory transports (iceoryx)
- MCAP container format and schema/message encoding registration
- gRPC streaming, deadlines, and Protobuf service design
- CBOR (RFC 8949) and deterministic encoding for signed or hashed messages
- Apache Avro, Thrift, and SBE (Simple Binary Encoding) as alternative schema-based formats
- Schema registries and compatibility enforcement in CI (`buf`, `flatc --conform`)
- Compression for telemetry and logs (zstd, LZ4) and delta or quantized encodings
- Fuzzing and sanitizer-based testing of deserializers
- Message authentication and encryption (TLS, DTLS, SROS 2) for serialized traffic