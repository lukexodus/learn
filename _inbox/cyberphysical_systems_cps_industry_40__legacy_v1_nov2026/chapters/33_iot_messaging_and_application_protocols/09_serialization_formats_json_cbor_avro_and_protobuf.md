## Serialization Formats: JSON, CBOR, Avro, and Protobuf


### Overview

**Serialization** converts an in-memory data structure into a sequence of bytes for transmission or storage. **Deserialization** reverses the process. Every IoT message, whether an MQTT payload, a CoAP body, a Kafka record, or a gRPC call, carries bytes whose meaning depends on an agreed encoding. In Cyber-Physical Systems (CPS) and Industry 4.0, the choice of encoding affects:

- **Bandwidth and cost:** cellular, LPWAN, and satellite links bill or limit by volume and airtime.
- **Energy:** radio transmit time is proportional to bytes sent, which matters for battery-powered nodes.
- **CPU, RAM, and flash:** microcontrollers may have tens of kilobytes of RAM and cannot run a heavy parser.
- **Interoperability:** devices, gateways, cloud services, and analytics tools in different languages must agree on structure.
- **Evolvability:** devices stay in the field for years while backends change, so schemas must evolve without breaking deployed firmware.
- **Security:** parsers process untrusted input and are a common attack surface. Signatures require stable byte representations.

This item covers four formats that span the design space:

| Format | Style | Schema | Typical IoT Role |
| --- | --- | --- | --- |
| **JSON** | Text, self-describing | Optional (JSON Schema) | REST APIs, configuration, debugging, cloud-facing events |
| **CBOR** | Binary, self-describing | Optional (CDDL) | Constrained devices, CoAP, LwM2M, COSE security |
| **Avro** | Binary, schema-required | Required (JSON schema) | Streaming pipelines, data lakes, Kafka |
| **Protobuf** | Binary, schema-required, tagged fields | Required (`.proto`) | RPC, device telemetry, Sparkplug B payloads |

**Key Points**

- **Self-describing** formats (JSON, CBOR) embed structure in the bytes, so a reader can decode without a schema. **Schema-based** formats (Avro, Protobuf) omit most structural information from the bytes and rely on a shared schema, which makes them smaller and strongly typed.
- No format is universally best. The right choice depends on device constraints, ecosystem, evolution needs, and tooling.
- Size alone rarely decides the matter. Transport headers, TLS, and batching often matter as much as payload encoding.

### Foundational Concepts

#### Design Dimensions

| Dimension | Question | Consequence |
| --- | --- | --- |
| Text vs. binary | Can a human read the bytes? | Text eases debugging. Binary saves bytes and parse time. |
| Self-describing vs. schema-based | Do bytes carry field names and types? | Self-describing tolerates unknown data. Schema-based is compact but needs schema distribution. |
| Field identification | By name (JSON, CBOR text keys), by number (Protobuf, CBOR integer keys), or by position (Avro)? | Positional encoding is smallest. Numbered fields allow sparse messages and safe evolution. |
| Schema evolution | Can writers and readers have different schema versions? | Governs rolling upgrades of firmware and services. |
| Determinism | Does the same value always yield the same bytes? | Required for hashing, signing, caching, and deduplication. |
| Streaming | Can data be encoded or decoded incrementally? | Matters for memory-limited devices and large payloads. |
| Code generation | Do you compile schemas into code? | Type safety and speed against build complexity. |

#### Compatibility Terminology

Schema registries and compatibility checkers use these terms:

- **Backward compatible:** a reader using the *new* schema can read data written with the *old* schema.
- **Forward compatible:** a reader using the *old* schema can read data written with the *new* schema.
- **Full compatible:** both directions hold.

For fleets of field devices that are rarely updated, **forward compatibility** (old firmware tolerates new backend messages) and **backward compatibility** (new backends tolerate old firmware messages) both matter, and full compatibility is the safest target.

#### Encoded Size Comparison

All four formats encode the same reading below. This record is used throughout the item:

`{ t: 1759766400000 (int64 epoch ms), id: 17, v: 23.5, ok: true }`

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" font-family="Arial, Helvetica, sans-serif">
<title>Encoded Size of One Sensor Reading (svg_diagram)</title>
<rect width="900" height="400" fill="#ffffff" />
<text x="450" y="32" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">Encoded Size of One Sensor Reading (svg_diagram)</text>
<text x="450" y="54" text-anchor="middle" font-size="12" fill="#444444">Payload bytes only (no transport headers, no schema or registry framing)</text>
<line x1="220" y1="75" x2="220" y2="335" stroke="#333333" stroke-width="1.5" />
<text x="210" y="112" text-anchor="end" font-size="13" fill="#1a1a1a">JSON (compact)</text>
<rect x="220" y="90" width="414" height="32" fill="#ef9a9a" stroke="#b71c1c" />
<text x="642" y="112" font-size="13" font-weight="bold" fill="#1a1a1a">46 B</text>
<text x="210" y="162" text-anchor="end" font-size="13" fill="#1a1a1a">CBOR (text keys)</text>
<rect x="220" y="140" width="225" height="32" fill="#ffcc80" stroke="#e65100" />
<text x="453" y="162" font-size="13" font-weight="bold" fill="#1a1a1a">25 B</text>
<text x="210" y="212" text-anchor="end" font-size="13" fill="#1a1a1a">CBOR (integer keys)</text>
<rect x="220" y="190" width="171" height="32" fill="#fff59d" stroke="#f9a825" />
<text x="399" y="212" font-size="13" font-weight="bold" fill="#1a1a1a">19 B</text>
<text x="210" y="262" text-anchor="end" font-size="13" fill="#1a1a1a">Protobuf</text>
<rect x="220" y="240" width="144" height="32" fill="#a5d6a7" stroke="#2e7d32" />
<text x="372" y="262" font-size="13" font-weight="bold" fill="#1a1a1a">16 B</text>
<text x="210" y="312" text-anchor="end" font-size="13" fill="#1a1a1a">Avro (binary datum)</text>
<rect x="220" y="290" width="108" height="32" fill="#90caf9" stroke="#1565c0" />
<text x="336" y="312" font-size="13" font-weight="bold" fill="#1a1a1a">12 B</text>
<text x="450" y="365" text-anchor="middle" font-size="12" fill="#1a1a1a">CBOR assumes shortest-form (half-precision) float. Float32 adds 2 B, float64 adds 6 B.</text>
<text x="450" y="383" text-anchor="middle" font-size="12" fill="#1a1a1a">Avro and Protobuf need the schema out of band. Sizes vary with data and encoder settings.</text>
</svg>

### JSON

#### Characteristics

JSON (JavaScript Object Notation) is specified by RFC 8259 and ECMA-404. It is a UTF-8 text format with six value types: object, array, string, number, boolean, and null.

**Strengths**

- Universally supported in languages, browsers, databases, and cloud services.
- Human-readable, with trivial debugging using `curl`, logs, and message tools.
- Self-describing, so consumers can ignore unknown fields.
- Natural fit for REST and HTTP APIs, configuration files, and document stores.

**Weaknesses**

- Verbose: field names repeat in every message, and numbers are text.
- No binary type. Binary data is typically Base64-encoded, which expands $n$ bytes to $4\lceil n/3 \rceil$ bytes (about 33% overhead).
- Numbers have no declared precision. Many parsers (including JavaScript) decode numbers as IEEE-754 doubles, so integers above $2^{53}$ lose precision.
- `NaN` and `Infinity` are not valid JSON, which is awkward for sensors that report invalid readings.
- Duplicate object keys have undefined behavior, which can produce parser-differential bugs.
- No comments, no native timestamp type, and no standard schema inside the data itself.

#### Common Extensions and Ecosystem

| Item | Purpose |
| --- | --- |
| **JSON Schema** (e.g., draft 2020-12) | Declarative validation of structure and constraints. |
| **JSON Lines / NDJSON** | One JSON value per line, suited to streaming and log shipping. |
| **JCS (RFC 8785)** | JSON Canonicalization Scheme: sorted keys and deterministic number formatting for hashing and signing. |
| **I-JSON (RFC 7493)** | A restricted profile that improves interoperability (for example, limits number ranges and forbids duplicate keys). |
| **SenML JSON (RFC 8428)** | Sensor Measurement Lists, a standard JSON representation for time-stamped sensor readings. |
| **JSON Web Signature/Token (JWS/JWT)** | Signed and encrypted JSON structures. |

**Example**

```json
{"t":1759766400000,"id":17,"v":23.5,"ok":true}
```

Validated by a JSON Schema:

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "type": "object",
  "required": ["t", "id", "v", "ok"],
  "properties": {
    "t":  {"type": "integer", "minimum": 0},
    "id": {"type": "integer", "minimum": 0, "maximum": 4294967295},
    "v":  {"type": "number"},
    "ok": {"type": "boolean"}
  },
  "additionalProperties": false
}
```

A SenML JSON record (RFC 8428) carrying one base name, base time, and two measurements:

```json
[
  {"bn": "urn:dev:mac:0024e8fffe1a2b3c:", "bt": 1759766400, "bu": "Cel", "n": "temp", "v": 23.5},
  {"n": "door", "vb": true, "t": 2}
]
```

#### Practical Guidance

- Use compact output (no whitespace) in production. Pretty-print only for logs.
- Send timestamps as integers (epoch milliseconds) or RFC 3339 strings, and document the unit. Nanosecond epoch values exceed $2^{53}$, so send them as strings or as separate seconds and nanoseconds fields.
- Use `string`-encoded decimals when exactness matters, or scale to integers (for example, centi-degrees).
- Embedded parsers include tokenizers such as jsmn and small libraries such as cJSON and ArduinoJson. Streaming and tokenizing parsers reduce RAM use compared with building a full in-memory tree.
- Compression (gzip, zstd) reduces repetitive JSON substantially on large messages but is inefficient on very small ones. Dictionary-based zstd can help for small, similar messages.

### CBOR

#### Characteristics

CBOR (Concise Binary Object Representation) is specified in RFC 8949 (STD 94, which obsoletes RFC 7049). It uses the JSON data model, extended with byte strings, tags, and distinct integer and float widths, in a compact binary encoding that is self-describing and needs no schema.

**Strengths**

- Compact and easy to implement in small parsers, with libraries available for constrained devices (TinyCBOR, QCBOR, zcbor, nanocbor) and for most languages.
- Native binary byte strings (no Base64).
- Map keys may be any type, including small integers, which gives most of the size savings of schemas without losing self-description.
- Extensible through **tags** (semantic labels on values), for example timestamps and big numbers.
- Basis of IETF IoT security and management standards: COSE (CBOR Object Signing and Encryption), CWT (CBOR Web Tokens), and SenML CBOR.
- Supports streaming through indefinite-length items.

**Weaknesses**

- Field names (when used as text keys) still repeat in every message.
- Not human-readable without tooling, although a diagnostic notation exists for documentation.
- Encoders differ in default choices (float width, key order), so output is not canonical unless you use deterministic encoding rules.

#### Initial Byte and Major Types

Every CBOR data item starts with one byte: the top 3 bits are the **major type** and the low 5 bits are **additional information**.

| Major Type | Meaning | Example |
| --- | --- | --- |
| 0 | Unsigned integer | `0x11` = 17 |
| 1 | Negative integer ($-1-n$) | `0x20` = -1 |
| 2 | Byte string | `0x43 01 02 03` |
| 3 | Text string (UTF-8) | `0x61 74` = "t" |
| 4 | Array | `0x82 01 02` = [1, 2] |
| 5 | Map | `0xA4 ...` = 4 key/value pairs |
| 6 | Tag | `0xC1 ...` = epoch time |
| 7 | Simple values and floats | `0xF5` = true, `0xF9` = half float |

Additional information values: 0-23 hold the value or length directly, 24 means one following byte, 25 two bytes, 26 four bytes, 27 eight bytes, and 31 means indefinite length (for streaming) in applicable types.

#### Byte-Level Walkthrough

The record from above, encoded with text keys (25 bytes):

```text
A4                      map(4)
  61 74                 "t"
  1B 00 00 01 99 BA 40 4C 00   uint64 1759766400000
  62 69 64              "id"
  11                    17
  61 76                 "v"
  F9 4D E0              float16 23.5
  62 6F 6B              "ok"
  F5                    true
```

The same record with integer keys (`1`=t, `2`=id, `3`=v, `4`=ok) takes 19 bytes:

```text
A4 01 1B 00 00 01 99 BA 40 4C 00 02 11 03 F9 4D E0 04 F5
```

The float encoding depends on the encoder. Half precision (`F9`, 3 bytes) is used only when it represents the value exactly, which holds for 23.5. Single precision (`FA`, 5 bytes) and double precision (`FB`, 9 bytes) are the alternatives, so the same record is 27 bytes with float32 and 31 with float64.

#### Tags, Deterministic Encoding, and Schema

| Tag | Meaning |
| --- | --- |
| 0 | Date/time as RFC 3339 text string |
| 1 | Epoch-based date/time (integer or float seconds) |
| 2 / 3 | Positive / negative bignum |
| 4 | Decimal fraction (exponent and mantissa) |
| 24 | Embedded CBOR data item in a byte string |
| 55799 | Self-described CBOR (magic marker) |

- **Deterministic encoding (RFC 8949, section 4.2):** shortest-form integers and floats, definite lengths only, and map keys sorted bytewise by their encoded form. Use it before hashing or signing without COSE.
- **CDDL (RFC 8610)** describes CBOR (and JSON) structures for validation and documentation:

```text
reading = {
  t:  uint,
  id: uint .size 4,
  v:  float,
  ok: bool,
  ? unit: tstr,
}
```

#### SenML CBOR

SenML defines integer labels for CBOR so that records stay small. Examples of RFC 8428 labels: base version `-1`, base name `-2`, base time `-3`, base unit `-4`, name `0`, unit `1`, value `2`, string value `3`, boolean value `4`, time `6`. The `application/senml+cbor` Content-Format in CoAP is 112 (and `application/senml+json` is 110). CoAP Content-Format identifiers are IANA-registered numbers, so verify against the registry.

**Example (Embedded C with TinyCBOR)**

```c
#include <cbor.h>
#include <stdbool.h>
#include <stdint.h>

/* Returns encoded length, or 0 on error. */
size_t encode_reading_cbor(uint8_t *buf, size_t len,
                           int64_t t, uint32_t id, float v, bool ok)
{
    CborEncoder enc, map;
    CborError err = CborNoError;

    cbor_encoder_init(&enc, buf, len, 0);
    err |= cbor_encoder_create_map(&enc, &map, 4);
    err |= cbor_encode_text_stringz(&map, "t");  err |= cbor_encode_int(&map, t);
    err |= cbor_encode_text_stringz(&map, "id"); err |= cbor_encode_uint(&map, id);
    err |= cbor_encode_text_stringz(&map, "v");  err |= cbor_encode_float(&map, v);
    err |= cbor_encode_text_stringz(&map, "ok"); err |= cbor_encode_boolean(&map, ok);
    err |= cbor_encoder_close_container(&enc, &map);

    if (err != CborNoError) {
        return 0; /* includes CborErrorOutOfMemory when the buffer is too small */
    }
    return cbor_encoder_get_buffer_size(&enc, buf);
}
```

**Output**

```text
27 bytes: A4 61 74 1B 00 00 01 99 BA 40 4C 00 62 69 64 11 61 76 FA 41 BC 00 00 62 6F 6B F5
```

This encoder writes a 32-bit float (`FA`), giving 27 bytes rather than the 25 bytes of the shortest-form encoding.

### Apache Avro

#### Characteristics

Avro defines data with a **JSON-based schema** and serializes data in a compact binary form that contains **no field names or tags**. The encoded bytes are simply each field's value in schema order, so a reader must know the **writer's schema** to decode them. Avro was designed for data pipelines where schemas evolve and data is stored long-term, and it is widely used with Kafka and Hadoop-style data lakes.

**Strengths**

- Very compact binary encoding with no per-field overhead.
- First-class **schema evolution** through reader/writer schema resolution, defaults, aliases, and type promotion.
- Dynamic use is easy (no code generation required), and code generation is optional.
- Rich types (records, enums, arrays, maps, unions, fixed) and **logical types** (decimal, UUID, date, time, timestamp).
- Standard container file format with embedded schema and block compression.

**Weaknesses**

- The schema must be available at read time, which requires distribution (a registry, an embedded header, or a container file).
- Fields are positional, so a message cannot omit a field and the whole record is always encoded.
- Smaller embedded and MCU ecosystem than Protobuf or CBOR [Inference]. Check library availability for your target.
- Schema resolution adds decoding overhead when reader and writer schemas differ.

#### Schema

```json
{
  "type": "record",
  "name": "Reading",
  "namespace": "com.acme.telemetry",
  "fields": [
    {"name": "t",  "type": {"type": "long", "logicalType": "timestamp-millis"}},
    {"name": "id", "type": "int"},
    {"name": "v",  "type": "float"},
    {"name": "ok", "type": "boolean"}
  ]
}
```

#### Binary Encoding Rules

| Type | Encoding |
| --- | --- |
| `null` | Zero bytes |
| `boolean` | One byte, `0x00` or `0x01` |
| `int`, `long` | Zigzag-encoded variable-length integer |
| `float` / `double` | 4 / 8 bytes, little-endian IEEE-754 |
| `bytes`, `string` | Length as a `long`, followed by bytes (UTF-8 for strings) |
| `record` | Fields concatenated in schema order |
| `enum` | Index of the symbol as an `int` |
| `array` | Blocks of (count, items...), terminated by a zero count |
| `map` | Blocks of (count, string key/value pairs...), terminated by a zero count |
| `union` | Branch index as a `long`, followed by the value |
| `fixed` | Raw bytes of the declared size |

Zigzag mapping makes small negative and positive integers short: $\text{zigzag}(n) = (n \ll 1) \oplus (n \gg 63)$ for 64-bit values (with an arithmetic right shift), giving $0 \to 0$, $-1 \to 1$, $1 \to 2$, $-2 \to 3$. A variable-length integer then stores 7 bits per byte, using $\lceil b/7 \rceil$ bytes for $b$ significant bits.

**Byte-level walkthrough** (12 bytes):

```text
80 B0 82 A4 B7 66   long t = 1759766400000 (zigzag 3519532800000, 6 bytes)
22                  int  id = 17 (zigzag 34)
00 00 BC 41         float v = 23.5 (little-endian)
01                  boolean ok = true
```

#### Schema Resolution and Evolution

When the writer's and reader's schemas differ, Avro resolves them using these rules:

| Situation | Rule |
| --- | --- |
| Field in writer, absent in reader | Skipped (ignored). |
| Field in reader, absent in writer | Reader's `default` is used. A missing default is an error. |
| Field renamed | Use `aliases` on the reader's field or type. |
| Numeric type change | Promotion allowed: `int` to `long`/`float`/`double`, `long` to `float`/`double`, `float` to `double`. |
| `string` vs. `bytes` | Interconvertible. |
| Enum symbol unknown to reader | Error, unless the reader's enum defines a `default` symbol (available in newer Avro versions). |
| Union changes | A writer's branch must match some branch in the reader's union. |

Evolved schema adding an optional field with a default:

```json
{
  "type": "record",
  "name": "Reading",
  "namespace": "com.acme.telemetry",
  "fields": [
    {"name": "t",  "type": {"type": "long", "logicalType": "timestamp-millis"}},
    {"name": "id", "type": "int"},
    {"name": "v",  "type": "float"},
    {"name": "ok", "type": "boolean"},
    {"name": "unit", "type": ["null", "string"], "default": null}
  ]
}
```

Because of the `default`, readers using this schema can still decode old data (backward compatible). Putting `"null"` first in the union is required for a `null` default.

#### Distributing Schemas

| Mechanism | Description |
| --- | --- |
| **Object Container File** | Header with magic bytes `Obj` + version, a metadata map holding `avro.schema` and `avro.codec`, a 16-byte sync marker, then data blocks. Codecs include `null`, `deflate`, `snappy`, `zstandard`, `bzip2`, and `xz`. |
| **Single-Object Encoding** | A two-byte marker `C3 01`, an 8-byte CRC-64-AVRO fingerprint of the schema, then the binary datum (10 bytes of overhead). |
| **Schema registry framing** (Confluent wire format) | One magic byte `0x00`, a 4-byte big-endian schema ID, then the Avro datum (5 bytes of overhead). The ID resolves to a schema stored in a registry service. |

A **schema registry** is a service that stores versioned schemas, assigns each an ID, and enforces compatibility rules when new versions are registered.

```mermaid
sequenceDiagram
    participant P as Producer
    participant R as Schema Registry
    participant B as Broker or Topic
    participant C as Consumer
    P->>R: Register writer schema under subject
    R-->>P: Schema ID (for example 42)
    P->>B: Publish magic byte, schema ID, Avro bytes
    C->>B: Fetch record
    C->>R: Get schema by ID 42 (cached after first call)
    R-->>C: Writer schema
    C->>C: Resolve writer schema against reader schema and decode
```

### Protocol Buffers

#### Characteristics

Protocol Buffers (Protobuf) define messages in `.proto` files. A compiler (`protoc`, or tools such as Buf) generates language-specific classes. Data is encoded as a sequence of **tagged fields**: each field has a number and wire type, so a message can omit fields and readers can skip unknown ones.

**Strengths**

- Compact and fast with generated code, and the same schema serves many languages.
- Safe evolution through stable field numbers, with unknown fields tolerated.
- Backbone of gRPC, and used for the Sparkplug B payload (an Eclipse specification that defines the MQTT payload for industrial devices).
- Embedded implementations exist, notably **nanopb** (small C library, static allocation) and **micropb** for Rust. Many languages and tooling for linting and breaking-change detection (Buf) are available.

**Weaknesses**

- Requires a compile step and generated code in every consumer.
- Not self-describing: without the schema, you can only guess at the field meanings.
- Serialization is not canonical across implementations or versions, so do not hash or sign re-serialized messages.
- Version-specific language features vary: proto2, proto3, and the newer **Editions** (starting with Edition 2023) coexist [version-dependent], so check your toolchain.

#### Schema

```proto
syntax = "proto3";

package acme.telemetry.v1;

message Reading {
  int64  t  = 1;   // epoch milliseconds
  uint32 id = 2;
  float  v  = 3;
  bool   ok = 4;
}
```

#### Wire Format

Each field is encoded as a **tag** (a varint) followed by the value:

$$\text{tag} = (\text{field\_number} \ll 3) \;|\; \text{wire\_type}$$

| Wire Type | Value | Used For |
| --- | --- | --- |
| VARINT | 0 | `int32`, `int64`, `uint32`, `uint64`, `sint32`, `sint64`, `bool`, `enum` |
| I64 | 1 | `fixed64`, `sfixed64`, `double` |
| LEN | 2 | `string`, `bytes`, embedded messages, packed repeated fields |
| I32 | 5 | `fixed32`, `sfixed32`, `float` |

(Wire types 3 and 4 were the deprecated "group" start and end markers.)

**Byte-level walkthrough** (16 bytes):

```text
08                    tag: field 1, VARINT
80 98 81 D2 9B 33     t = 1759766400000 (6-byte varint)
10                    tag: field 2, VARINT
11                    id = 17
1D                    tag: field 3, I32
00 00 BC 41           v = 23.5 (little-endian float32)
20                    tag: field 4, VARINT
01                    ok = true
```

Key encoding behaviors:

- **Varints** use 7 bits per byte (least significant group first) with a continuation bit.
- **Negative `int32`/`int64` values** are sign-extended and always take 10 bytes. Use `sint32`/`sint64` (zigzag) when values are often negative.
- **Field numbers 1-15** fit a one-byte tag, so assign them to frequent fields. Numbers 16-2047 need two bytes.
- **Default values are not transmitted** in proto3 for implicit-presence scalars. A reader cannot tell "zero" from "unset" unless the field is declared `optional` (explicit presence) or wrapped in a message.
- **Repeated scalar fields** are packed by default in proto3 (one tag, one length, then values).
- **Unknown fields** are preserved by current implementations when re-serializing [version-dependent for older releases].

#### Evolution Rules

| Change | Safe? | Notes |
| --- | --- | --- |
| Add a new field with a new number | Yes | Old readers skip it. New readers see a default for old data. |
| Remove a field | Yes, with care | Mark the number and name `reserved` so it is never reused. |
| Reuse a field number or change its meaning | **No** | Causes silent data corruption. |
| Rename a field | Wire-safe | Breaks the JSON mapping and source compatibility. |
| Change type within a compatible family (`int32`, `uint32`, `int64`, `uint64`, `bool`) | Conditionally | Values may truncate. |
| Change `int32` to `sint32` | **No** | Different wire encoding of the same bits. |
| Add an enum value | Yes | In proto3, enums are open: unknown values are kept as numbers. |

```proto
syntax = "proto3";

package acme.telemetry.v1;

message Reading {
  reserved 5;
  reserved "legacy_flag";

  int64  t  = 1;
  uint32 id = 2;
  float  v  = 3;
  bool   ok = 4;
  optional string unit = 6;
}
```

#### Tooling: Breaking-Change Detection

Buf can fail a CI build if a schema change breaks wire or source compatibility.

```yaml
# buf.yaml
version: v2
lint:
  use:
    - STANDARD
breaking:
  use:
    - FILE
```

```bash
buf lint
buf breaking --against '.git#branch=main'
```

**Example (Embedded C with nanopb)**

```c
#include <pb_encode.h>
#include <stdbool.h>
#include <stdint.h>
#include "reading.pb.h"   /* generated by nanopb from reading.proto */

size_t encode_reading_pb(uint8_t *buf, size_t len,
                         int64_t t, uint32_t id, float v, bool ok)
{
    Reading msg = Reading_init_zero;
    msg.t = t;
    msg.id = id;
    msg.v = v;
    msg.ok = ok;

    pb_ostream_t stream = pb_ostream_from_buffer(buf, len);
    if (!pb_encode(&stream, Reading_fields, &msg)) {
        return 0; /* inspect PB_GET_ERROR(&stream) */
    }
    return stream.bytes_written;
}
```

For fields with variable length (strings, repeated fields), nanopb uses an options file (for example `Reading.name max_size:16`) so the generated struct has fixed storage and no heap allocation is needed.

### Side-by-Side Comparison

| Property | JSON | CBOR | Avro | Protobuf |
| --- | --- | --- | --- | --- |
| Encoding | UTF-8 text | Binary | Binary | Binary |
| Self-describing | Yes | Yes | No (needs writer schema) | No (needs schema) |
| Schema language | JSON Schema (optional) | CDDL (optional) | Avro JSON schema (required) | `.proto` (required) |
| Field identification | Name | Name or integer key | Position | Field number |
| Native binary type | No (Base64) | Yes | Yes (`bytes`, `fixed`) | Yes (`bytes`) |
| Optional or missing fields | Omit key | Omit key | Union with `null` and default | Omit field |
| Evolution mechanism | Ignore unknown keys | Ignore unknown keys | Writer/reader resolution, defaults, aliases | Stable field numbers, unknown-field skipping |
| Size (sample record) | 46 B | 25 B (19 B integer keys) | 12 B | 16 B |
| Human-readable | Yes | No (diagnostic notation) | No | No (text format exists) |
| Code generation | Optional | Optional | Optional | Typical |
| Deterministic output | JCS needed | Deterministic profile | Deterministic for a given schema (map order aside) | Not guaranteed |
| Constrained-device support | Moderate (tokenizers) | Excellent | Limited [Inference] | Good (nanopb, micropb) |
| Typical protocols | HTTP/REST, MQTT, OPC UA JSON | CoAP, LwM2M, COSE | Kafka, data lakes | gRPC, Sparkplug B, MQTT |

#### Where Each Format Appears in IoT Protocols

| Protocol or Ecosystem | Formats Used |
| --- | --- |
| **MQTT** | Payload is opaque bytes. MQTT 5 adds a Payload Format Indicator (0 = unspecified bytes, 1 = UTF-8) and a Content Type property (a MIME string) to describe it. |
| **CoAP** | Content-Format numbers identify the payload: for example 50 (JSON), 60 (CBOR), 110 (SenML JSON), 112 (SenML CBOR). |
| **LwM2M** | TLV, SenML JSON, and SenML CBOR in version 1.1 (see the OMA specification for the exact list per version). |
| **OPC UA** | UA Binary, UA JSON, and XML encodings, and UADP binary and JSON message mappings for PubSub. |
| **Sparkplug B** | Protobuf payloads on MQTT topics. |
| **Kafka** | Any bytes. Avro, Protobuf, and JSON Schema are common with a schema registry. |
| **gRPC** | Protobuf by default. |
| **HTTP REST** | Mainly JSON, with CBOR or Protobuf used for efficiency. |

No universally registered media type exists for Protobuf or raw Avro, so conventions such as `application/x-protobuf` vary. Define your own convention explicitly in the API contract.

### Bandwidth, Energy, and Cost

#### Formulas

Monthly payload volume for $N$ devices sending $f$ messages per second of $b$ bytes for $T$ seconds:

$$V = N \cdot f \cdot b \cdot T$$

Time on air for $b$ bytes at link rate $R$ (bits per second), ignoring headers and preamble:

$$t_{air} = \frac{8b}{R}$$

Transmit energy per message is approximately $E = P_{tx} \cdot t_{air}$, so fewer bytes directly mean less radio energy. Real links add fixed per-packet overhead (preamble, MAC, IP/UDP or TCP, TLS), so batching can matter more than shaving bytes.

#### Worked Example

One device sends one reading every 10 seconds ($f = 0.1$ messages/s) for 30 days ($T = 2{,}592{,}000$ s), which is 259,200 messages:

| Format | Bytes per Message | Per Device per Month | 10,000 Devices per Month |
| --- | --- | --- | --- |
| JSON | 46 | 11.9 MB | 119.2 GB |
| CBOR (text keys) | 25 | 6.5 MB | 64.8 GB |
| Protobuf | 16 | 4.1 MB | 41.5 GB |
| Avro | 12 | 3.1 MB | 31.1 GB |

These figures are payload only. Transport framing and protocol headers add to every message, and Avro in a registry-framed deployment adds 5 bytes.

At an IEEE 802.15.4 data rate of 250 kbit/s, $t_{air}$ for the JSON record is $8 \times 46 / 250{,}000 \approx 1.47$ ms, and for the Protobuf record $8 \times 16 / 250{,}000 \approx 0.51$ ms (payload only).

#### Reducing Bytes Beyond Format Choice

- **Batch** multiple readings per message to amortize headers.
- Use **delta encoding** for timestamps and slowly-changing values, and **fixed-point integers** instead of floats where precision is known.
- Use **integer keys** (CBOR, Protobuf field numbers) or positional encoding (Avro) instead of repeated text field names.
- Choose float width deliberately: `float32` carries about 7 decimal digits, while `float64` carries about 15-16.
- Compress larger batches (zstd or deflate), not single tiny messages.

### Schema Design for CPS Data

| Concern | Guidance |
| --- | --- |
| **Time** | Carry the *event time* from the source. Pick one unit (epoch ms is common), use a 64-bit integer, and keep clock sync (NTP or PTP) in mind. |
| **Units** | Declare units explicitly (SI or UCUM codes) in the schema or in a field. Never rely on convention. |
| **Quality** | Include a quality or status code (good, uncertain, bad). OPC UA, the industrial interoperability standard, uses status codes this way, and consumers can then filter unreliable readings. |
| **Invalid values** | JSON cannot carry `NaN`. Use a quality flag and an absent value. Binary formats can carry NaN but downstream tools may not handle it. |
| **Decimals** | Use scaled integers, Avro `decimal` logical type, or strings when exactness matters. |
| **Identifiers** | Use stable asset IDs. Avoid embedding mutable names. |
| **Enums** | Plan for unknown values. Protobuf proto3 keeps unknown enum numbers, Avro needs a reader-side `default` symbol. |
| **Optionality** | Define whether "absent", "null", and "zero" differ. Protobuf `optional` and Avro unions make this explicit. |
| **Versioning** | Put a major version in topic or package names (`acme.telemetry.v1`) and evolve compatibly within a version. |

### Security Considerations

- **Resource limits:** enforce maximum message size, nesting depth, and element counts. Hostile inputs can declare huge lengths (CBOR length headers, Protobuf `LEN` fields, Avro length prefixes) or nest deeply (JSON, CBOR) to exhaust memory or stack.
- **Prefer static allocation** on microcontrollers (nanopb with `max_size`, fixed buffers) to avoid heap exhaustion.
- **Memory-safe or fuzzed parsers:** fuzz decoders and use well-maintained libraries. Parser bugs are a classic remote-exploit vector.
- **Canonicalization for signatures:** sign **bytes**, not objects. Options are JWS over JSON (or JCS-canonicalized JSON), COSE over CBOR (or deterministic CBOR), or an envelope where the serialized Protobuf or Avro bytes are carried in a `bytes` field next to a signature.
- **Duplicate keys and parser differentials:** JSON parsers may disagree on duplicate keys or number handling, so validate and normalize at trust boundaries.
- **Untrusted schemas:** accepting a writer schema from an untrusted source (Avro) can enable resource abuse. Resolve schemas from a trusted registry.
- **Decompression bombs:** cap decompressed size when using compressed containers or payloads.

### Hands-On Comparison

The following Python script encodes the sample record in all four formats and prints the sizes. It requires `cbor2`, `fastavro`, and `protobuf` plus a compiled `reading_pb2` module.

`reading.proto` (compile with `protoc --python_out=. reading.proto`):

```proto
syntax = "proto3";

package acme.telemetry.v1;

message Reading {
  int64  t  = 1;
  uint32 id = 2;
  float  v  = 3;
  bool   ok = 4;
}
```

`compare.py`:

```python
import io
import json

import cbor2
import fastavro

import reading_pb2

record = {"t": 1759766400000, "id": 17, "v": 23.5, "ok": True}

# JSON (compact separators)
json_bytes = json.dumps(record, separators=(",", ":")).encode("utf-8")

# CBOR (canonical mode requests deterministic, shortest-form encoding)
cbor_bytes = cbor2.dumps(record, canonical=True)

# Avro (schemaless datum: no header, schema must be known to the reader)
schema = fastavro.parse_schema({
    "type": "record",
    "name": "Reading",
    "namespace": "com.acme.telemetry",
    "fields": [
        {"name": "t",  "type": "long"},
        {"name": "id", "type": "int"},
        {"name": "v",  "type": "float"},
        {"name": "ok", "type": "boolean"},
    ],
})
buf = io.BytesIO()
fastavro.schemaless_writer(buf, schema, record)
avro_bytes = buf.getvalue()

# Protobuf
pb_bytes = reading_pb2.Reading(t=record["t"], id=record["id"],
                               v=record["v"], ok=record["ok"]).SerializeToString()

for name, data in [("JSON", json_bytes), ("CBOR", cbor_bytes),
                   ("Avro", avro_bytes), ("Protobuf", pb_bytes)]:
    print(f"{name:9s} {len(data):3d} bytes  {data.hex()}")

# Round-trip checks
assert json.loads(json_bytes) == record
assert cbor2.loads(cbor_bytes) == record
assert fastavro.schemaless_reader(io.BytesIO(avro_bytes), schema) == record
decoded = reading_pb2.Reading.FromString(pb_bytes)
assert (decoded.t, decoded.id, decoded.v, decoded.ok) == (
    record["t"], record["id"], record["v"], record["ok"])
```

**Output**

```text
JSON       46 bytes  7b2274223a313735393736363430303030302c226964223a31372c2276223a32332e352c226f6b223a747275657d
CBOR       25 bytes  a461741b00000199ba404c0062696411617 6f94de062 6f6bf5
Avro       12 bytes  80b082a4b76622 0000bc4101
Protobuf   16 bytes  088098 81d29b33 1011 1d0000bc41 2001
```

The hex strings above are shown with spaces added for readability, and a real run prints them without spaces. The CBOR size of 25 bytes assumes the encoder emits the shortest-form float. Encoders that default to float32 or float64 produce 27 or 31 bytes, and behavior may vary by library version.

### Choosing a Format

```mermaid
flowchart TD
    A["Need a wire format"] --> B{"Human readability or browser and REST compatibility required?"}
    B -- Yes --> C["JSON with JSON Schema (consider JCS if signing)"]
    B -- No --> D{"Constrained device or CoAP, LwM2M, COSE ecosystem?"}
    D -- Yes --> E{"Schema fixed at build time and bytes are extremely scarce?"}
    E -- Yes --> F["Protobuf with nanopb, or CBOR with integer keys"]
    E -- No --> G["CBOR with CDDL, self-describing and flexible"]
    D -- No --> H{"Streaming pipeline or data lake with evolving schemas?"}
    H -- Yes --> I["Avro with a schema registry"]
    H -- No --> J{"RPC or polyglot services?"}
    J -- Yes --> K["Protobuf, with Buf for breaking-change checks"]
    J -- No --> L["Compare JSON and Protobuf by tooling and team skills"]
```

#### Scenario Guidance

| Scenario | Reasonable Choice | Rationale |
| --- | --- | --- |
| Battery sensor over LPWAN, firmware rarely updated | Protobuf (nanopb) or CBOR with integer keys | Minimal bytes, small code, evolution safety. |
| CoAP-based constrained network with standard interoperability | CBOR (SenML CBOR) | Matches standard Content-Formats and COSE security. |
| Plant telemetry into Kafka and a lake | Avro (or Protobuf) with a registry | Compatibility enforcement and compact storage. |
| Public REST API for dashboards and integrators | JSON | Ubiquitous tooling and debuggability. |
| Industrial MQTT interop with existing Sparkplug B systems | Protobuf (Sparkplug B payload) | Required by the specification. |
| Signed configuration or firmware manifest | CBOR with COSE, or JSON with JWS | Standard canonicalization and signing. |
| Edge-to-cloud gateway bridging many device formats | Normalize to one canonical schema (Avro or Protobuf) | Single contract downstream. |

### Testing and Governance

- **Round-trip tests:** `decode(encode(x)) == x` for typical and edge values (min, max, NaN, empty, unicode, large lists).
- **Golden files:** store known-good encoded bytes in the repository and verify that every language implementation decodes them. This catches cross-language differences.
- **Compatibility in CI:** run a schema registry compatibility check, `buf breaking`, or a JSON Schema diff on every schema change.
- **Fuzzing:** fuzz decoders, especially on devices that parse remote input.
- **Versioning policy:** define which compatibility mode applies per topic or API, and require review for changes that break it.
- **Documentation:** publish schemas with units, ranges, and semantics, since the bytes alone do not explain them.

### Best Practices and Anti-Patterns

**Key Points**

- Treat the schema as the contract and manage it like code: versioned, reviewed, and tested.
- Never reuse Protobuf field numbers, and never remove Avro fields without defaults on the reader side.
- Choose float and integer widths intentionally, and carry units and quality explicitly.
- Put frequent Protobuf fields in numbers 1-15.
- Use deterministic or canonical encoding only when you hash or sign, and sign bytes at the trust boundary.
- Use integer-keyed CBOR or Protobuf where text field names dominate payload size.
- Avoid sending Base64-encoded binary inside JSON on constrained links.
- Avoid parsing unbounded untrusted input without limits.
- Avoid choosing a format for size alone. Measure on your real payloads, link, and device.
- Avoid mixing several encodings on one topic or endpoint without a declared content type or version.

**Conclusion**

JSON, CBOR, Avro, and Protobuf occupy different points between readability, compactness, flexibility, and governance. JSON maximizes reach and debuggability, CBOR brings JSON's data model to constrained devices and IETF IoT standards, Avro excels where schemas evolve across data pipelines, and Protobuf combines compact tagged fields with strong tooling for RPC and device telemetry. Robust CPS architectures usually combine them deliberately: compact binary at the device edge, a canonical schema-governed format in the streaming backbone, and JSON at human- and web-facing boundaries.

**Related Topics**

- MessagePack, FlatBuffers, Cap'n Proto, and Other Binary Formats
- CBOR Object Signing and Encryption (COSE) and CBOR Web Tokens
- SenML and Semantic Interoperability (SDF, W3C Web of Things Thing Descriptions)
- JSON Schema, CDDL, and Schema Validation Pipelines
- Schema Registries and Compatibility Policies
- Sparkplug B Payload Design
- CoAP Content-Formats and Block-Wise Transfer
- OPC UA Encodings and PubSub Message Mappings
- Columnar Formats for Time-Series Data (Parquet, Arrow)
- Payload Compression and Delta Encoding for Telemetry
- Fuzz Testing and Hardening of Embedded Parsers