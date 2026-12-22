## Schema Evolution and Compatibility


### Overview and Scope

A **schema** is the formal definition of a message or record: its fields, types, identifiers, and defaults. In robotics and automation, schemas change constantly: new sensors add fields, units get corrected, commands gain parameters, and safety features add constraints. Meanwhile the software that reads and writes those messages is never upgraded all at once:

- **Fleets** run mixed software versions during staged OTA (over-the-air) rollouts, and some robots stay offline for weeks.
- **Producers and consumers** (robot, gateway, cloud service, operator UI, analytics) belong to different teams with different release cadences.
- **Recorded data** (logs, bags, datasets) outlives the code that wrote it and must stay readable.
- **Third-party integrations** (customer systems, partner robots) cannot be forced to upgrade.

**Schema evolution** is the discipline of changing schemas while old and new software keep interoperating. **Compatibility** is the property that a given change preserves that interoperation. This reference covers the formal definitions, per-format rules (Protobuf, FlatBuffers, Cap'n Proto, Avro, CDR/DDS-XTypes, JSON/MessagePack), semantic compatibility, rollout strategies, tooling, testing, and governance.

**Key Points**

- Compatibility is directional. "Backward" and "forward" describe who reads whose data, and each implies a different safe upgrade order.
- Wire compatibility (bytes still decode) is necessary but not sufficient. Semantic compatibility (units, frames, meaning of defaults) cannot be checked by schema tools and causes the most dangerous failures.
- Additive-only changes with safe defaults are the foundation. Removals, renames, renumbering, and type changes need multi-step migrations.
- Tagged and keyed formats tolerate evolution. Positional formats (such as `@final` CDR) do not tolerate it at all.
- Automated compatibility checks in CI, transitive across all released versions, catch most structural breaks before they ship.
- Silent misinterpretation is worse than a decode error. Prefer designs that fail loudly on unknown critical content.
- Schema compatibility does not provide functional safety. Safety-relevant message changes need change control, and emergency stop and interlocks must live in the robot's local safety-rated layer.

---

### Foundational Concepts

#### Writer Schema, Reader Schema, and Resolution

Every decode involves two schemas:

- The **writer schema** $W$ was used when the bytes were produced.
- The **reader schema** $R$ is what the consuming code was compiled or configured against.

When $W = R$ nothing special happens. When they differ, the system performs **schema resolution**: matching fields (by tag number, name, vtable slot, or member ID depending on the format), skipping unknown ones, and filling missing ones with defaults. Formats differ in whether the reader even knows $W$:

| Approach | Reader knows $W$? | Example |
| --- | --- | --- |
| Tag-based | No. Tags are in the bytes, so resolution is implicit | Protobuf, FlatBuffers vtables, Cap'n Proto layouts |
| Explicit resolution | Yes. $W$ travels with or is looked up for the data | Avro (schema in file header, or a registry ID in the message) |
| Positional | No. Resolution is impossible, and a mismatch decodes garbage | `@final` CDR without type discovery |

Define $E_W(v)$ as encoding a value $v$ under $W$ and $D_R(b)$ as decoding bytes $b$ under $R$. Say **$R$ can read $W$**, written $W \to R$, when for every valid value $v$ of $W$ the decode $D_R(E_W(v))$ succeeds and agrees with $v$ on all information the two schemas share.

#### Compatibility Directions

For consecutive schema versions $S_n$ (old) and $S_{n+1}$ (new):

| Mode | Definition | Plain meaning |
| --- | --- | --- |
| **Backward** | $S_n \to S_{n+1}$ | New code can read old data |
| **Forward** | $S_{n+1} \to S_n$ | Old code can read new data |
| **Full** | Both | Either side can be upgraded first |
| **Backward transitive** | $S_i \to S_{n+1}$ for all $i \le n$ | New code can read data from every released version |
| **Forward transitive** | $S_{n+1} \to S_i$ for all $i \le n$ | Every released version can read new data |
| **Full transitive** | Both transitive conditions | Any version can read any other |
| **None** | No guarantee | Lockstep deployment required |

The terms are used consistently by schema registries such as Confluent Schema Registry, but some documentation inverts them, so confirm the definition before applying a rule from a given source.

**Upgrade order** follows from the direction:

| Guarantee you have | Safe order | Why |
| --- | --- | --- |
| Backward only | Upgrade **readers (consumers) first**, then writers | New readers must handle old writers still running |
| Forward only | Upgrade **writers (producers) first**, then readers | Old readers must handle new writers |
| Full | Any order | Both mixes are safe |
| Neither | Simultaneous cut-over, or a new topic or endpoint | No safe mixed state exists |

**Archived data** needs backward compatibility (new code reading old files). **Long-lived readers that cannot be upgraded** (embedded firmware, customer integrations) need forward compatibility.

#### Levels of Compatibility

| Level | Question | Checked by |
| --- | --- | --- |
| **Wire (binary)** | Do old bytes still decode in new code and vice versa? | Schema diff tools, round-trip tests |
| **Source (API)** | Does existing application code still compile against regenerated types? | Compiler, API diff tools |
| **Semantic** | Does a decoded value still *mean* the same thing (units, frame, scale, enum meaning)? | Contract tests, golden data, review |
| **Behavioral** | Do receivers react correctly to the new message (ordering, timing, retries, defaults acted upon)? | Integration and replay tests |

A rename is wire-safe but source-breaking. A change from kilometers per hour to meters per second is wire-safe and source-safe but semantically breaking. Only the first two levels can be fully automated.

#### Transitive vs. Non-Transitive Checking

Checking only the latest released version misses breaks that involve older versions. Consider a field removed in one release and its tag reused with a different type in the next: the pair of consecutive versions looks fine, yet data written two releases ago is now misread. With $n$ released versions:

- A **non-transitive** gate performs 1 check per new release (against the latest).
- A **transitive** gate performs $n$ checks per new release (against each prior version).
- An exhaustive all-pairs matrix has $n(n-1)$ ordered pairs, so for $n = 10$ that is 90.

Use transitive checks whenever old data or old software can reappear (archives, offline robots, rollbacks), which is nearly always in robotics.

#### Version Skew in Robotic Fleets

Let $T_{rollout}$ be the time to push a release to the whole fleet, $T_{offline}$ the longest a robot stays offline before reconnecting, and $T_{release}$ the interval between releases. A rough estimate of how many versions run concurrently is:

$$k \approx \left\lceil \frac{T_{rollout} + T_{offline}}{T_{release}} \right\rceil + 1$$

[Inference: a planning heuristic, not a standard formula.] With releases every 4 weeks, a 2-week rollout, and robots that may be offline for 10 weeks: $k = \lceil 12/4 \rceil + 1 = 4$, so the schema discipline must keep four generations interoperable at once. Publishing each robot's software and schema versions in telemetry makes the real value measurable.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" font-family="Helvetica, Arial, sans-serif">
<title>Writer-Reader Compatibility Matrix (svg_diagram)</title>
<rect x="0" y="0" width="800" height="400" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Writer-Reader Compatibility Matrix (svg_diagram)</text>
<text x="400" y="50" text-anchor="middle" font-size="12" fill="#444444">v2 adds optional field speed. v3 adds required field mode with no default.</text>
<text x="400" y="86" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Reader schema version</text>
<text x="280" y="120" text-anchor="middle" font-size="12" fill="#111111">Reader v1</text>
<text x="400" y="120" text-anchor="middle" font-size="12" fill="#111111">Reader v2</text>
<text x="520" y="120" text-anchor="middle" font-size="12" fill="#111111">Reader v3</text>
<text x="40" y="220" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111" transform="rotate(-90 40 220)">Writer schema version</text>
<text x="210" y="165" text-anchor="end" font-size="12" fill="#111111">Writer v1</text>
<text x="210" y="225" text-anchor="end" font-size="12" fill="#111111">Writer v2</text>
<text x="210" y="285" text-anchor="end" font-size="12" fill="#111111">Writer v3</text>
<rect x="220" y="130" width="120" height="60" fill="#d4f0d0" stroke="#333333" />
<text x="280" y="158" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">OK</text>
<text x="280" y="177" text-anchor="middle" font-size="10" fill="#333333">identical</text>
<rect x="340" y="130" width="120" height="60" fill="#d4f0d0" stroke="#333333" />
<text x="400" y="158" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">OK</text>
<text x="400" y="177" text-anchor="middle" font-size="10" fill="#333333">speed missing, optional</text>
<rect x="460" y="130" width="120" height="60" fill="#ffc9c9" stroke="#333333" />
<text x="520" y="158" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">FAIL</text>
<text x="520" y="177" text-anchor="middle" font-size="10" fill="#333333">mode missing, required</text>
<rect x="220" y="190" width="120" height="60" fill="#d4f0d0" stroke="#333333" />
<text x="280" y="218" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">OK</text>
<text x="280" y="237" text-anchor="middle" font-size="10" fill="#333333">speed skipped</text>
<rect x="340" y="190" width="120" height="60" fill="#d4f0d0" stroke="#333333" />
<text x="400" y="218" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">OK</text>
<text x="400" y="237" text-anchor="middle" font-size="10" fill="#333333">identical</text>
<rect x="460" y="190" width="120" height="60" fill="#ffc9c9" stroke="#333333" />
<text x="520" y="218" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">FAIL</text>
<text x="520" y="237" text-anchor="middle" font-size="10" fill="#333333">mode missing, required</text>
<rect x="220" y="250" width="120" height="60" fill="#d4f0d0" stroke="#333333" />
<text x="280" y="278" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">OK</text>
<text x="280" y="297" text-anchor="middle" font-size="10" fill="#333333">speed, mode skipped</text>
<rect x="340" y="250" width="120" height="60" fill="#d4f0d0" stroke="#333333" />
<text x="400" y="278" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">OK</text>
<text x="400" y="297" text-anchor="middle" font-size="10" fill="#333333">mode skipped</text>
<rect x="460" y="250" width="120" height="60" fill="#d4f0d0" stroke="#333333" />
<text x="520" y="278" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">OK</text>
<text x="520" y="297" text-anchor="middle" font-size="10" fill="#333333">identical</text>
<text x="400" y="338" text-anchor="middle" font-size="12" fill="#111111">Backward check v2 to v3 fails (reader v3 cannot read writer v2 data).</text>
<text x="400" y="356" text-anchor="middle" font-size="12" fill="#111111">Forward check v3 to v2 passes (reader v2 reads writer v3 data), so v3 is forward-compatible only.</text>
<text x="400" y="380" text-anchor="middle" font-size="11" fill="#444444">Safe order for a forward-only change: upgrade writers first, readers later.</text>
</svg>

---

### Classifying a Change

#### Mechanisms Behind Tolerance

Two behaviors decide whether a format survives a mismatch: what happens to **unknown fields** (present in the data, absent from the reader's schema) and what happens to **missing fields** (known to the reader, absent from the data).

| Format | Unknown fields | Missing fields |
| --- | --- | --- |
| Protobuf (tagged binary format keyed by field numbers) | Skipped by wire type, and preserved on re-serialization in current runtimes [version-dependent] | Default value, or "unset" for explicit-presence fields |
| FlatBuffers (offset and vtable buffers read in place) | Never looked at by old accessors | Schema default, because the vtable slot is absent or beyond the vtable's size |
| Cap'n Proto (word-aligned in-memory layout with pointers) | Never looked at | Default, because struct section sizes are stored in the pointer and reads past them return defaults |
| Avro (schema-resolved binary format) | Skipped, but only if the reader holds the writer schema | Reader's declared default, otherwise a resolution error |
| CDR `@final` (positional DDS encoding) | No skip mechanism, so decoding goes wrong | No mechanism, so decoding goes wrong |
| CDR `@appendable` / `@mutable` (XCDR2 delimiter and member headers) | Skippable using length headers | Absent, optional, or default depending on the type |
| JSON / MessagePack (keyed maps) | Ignored by tolerant readers | Handled by application code |

#### Change Catalog

| Change | Protobuf | FlatBuffers | Cap'n Proto | Avro | CDR `@final` | CDR `@mutable` | JSON / MessagePack |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Add optional field | Safe | Safe at end or with explicit `id` | Safe, next ordinal | Safe, needs a default for backward | Breaking | Safe | Safe if unknown keys are ignored |
| Add required field | Not in proto3. proto2 `required` breaks old data | Breaking for old data (verifier rejects) | N/A, every field has a default | Breaks backward (no default) | Breaking | Breaks old data | Breaks old data at validation |
| Remove field | Safe if number and name reserved | Deprecate only | Deprecate only | Backward-safe. Forward-safe only if it had a default | Breaking | Safe if the member was optional | Safe if readers tolerate absence |
| Rename field | Wire-safe, breaks JSON and source | Wire-safe, breaks source | Wire-safe, breaks source | Safe via aliases | Wire-safe | Safe with stable `@id` | Breaking (the name is the key) |
| Change field number, ordinal, or position | Breaking | Breaking without explicit `id` | Breaking | Safe (matched by name) | Breaking | Safe (matched by member ID) | Safe |
| Widen numeric type | Wire-compatible within the varint group, old readers may truncate | Breaking | Breaking | Safe promotion (`int` to `long`), backward only | Breaking | Treat as breaking [version-dependent] | Usually safe, library-dependent |
| Change to an unrelated type | Breaking | Breaking | Breaking | Breaking | Breaking | Breaking | Breaking |
| Add enum value | Safe for open enums if readers handle unknown values | Safe if appended | Safe, old readers see an out-of-schema value | Backward-safe. Forward needs an enum default | Wire-safe, readers must tolerate unknown values | Same | Safe if readers tolerate unknown strings |
| Change default value | Risky in proto2. Fixed zero defaults in proto3 | Changes the meaning of absent fields | Breaking, stored values are XORed with the default | Changes the resolved value of absent fields | No defaults on the wire | Same | Risky |

In every format, changing a default changes what existing data means wherever a field is absent, so treat it as a semantic change.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="800" height="260" font-family="Helvetica, Arial, sans-serif">
<title>Compatibility Levels Stack (svg_diagram)</title>
<rect x="0" y="0" width="800" height="260" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Compatibility Levels Stack (svg_diagram)</text>
<rect x="150" y="45" width="500" height="44" fill="#fdf1e0" stroke="#b36b00" stroke-width="1.5" />
<text x="400" y="65" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Behavioral</text>
<text x="400" y="81" text-anchor="middle" font-size="11" fill="#333333">Timing, ordering, retries, actions taken on defaults. Found by replay and integration tests.</text>
<rect x="150" y="95" width="500" height="44" fill="#ffe2bf" stroke="#b36b00" stroke-width="1.5" />
<text x="400" y="115" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Semantic</text>
<text x="400" y="131" text-anchor="middle" font-size="11" fill="#333333">Units, frames, scale, enum meaning. Found by review, contract tests, golden data.</text>
<rect x="150" y="145" width="500" height="44" fill="#eaf6ea" stroke="#2f7d32" stroke-width="1.5" />
<text x="400" y="165" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Source (API)</text>
<text x="400" y="181" text-anchor="middle" font-size="11" fill="#333333">Generated types still compile. Found by the compiler and API diff tools.</text>
<rect x="150" y="195" width="500" height="44" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="1.5" />
<text x="400" y="215" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Wire (binary)</text>
<text x="400" y="231" text-anchor="middle" font-size="11" fill="#333333">Bytes decode in both directions. Found by schema diff tools and round-trip tests.</text>
<text x="95" y="145" text-anchor="middle" font-size="11" fill="#444444" transform="rotate(-90 95 145)">harder to automate</text>
</svg>

---

### Format-Specific Rules

#### Protobuf

Protobuf identifies fields by **field number**, and each wire record is a key (number plus wire type) followed by a value. Decoders skip numbers they do not recognize.

**Safe changes**

- Add a field with a **new, never-used number**.
- Remove a field **and reserve** both its number and name.
- Rename a field (wire-safe, but breaks JSON field names and source code).
- Add values to an enum in proto3 (enums are open: unknown numeric values are preserved, though languages surface them differently).
- Add a member to a `oneof`: old readers treat the new member as an unknown field, leaving the oneof unset.
- Convert between wire-compatible types: `int32`, `uint32`, `int64`, `uint64`, and `bool` share the varint wire type (with truncation and sign hazards). `sint32` and `sint64` pair with each other. `fixed32` with `sfixed32`, `fixed64` with `sfixed64`, and `string` with `bytes` (valid UTF-8 only) also pair.
- Parsers must accept both packed and unpacked encodings of repeated scalars, so switching between them is safe.

**Unsafe changes**

- Reusing or renumbering a field number.
- Changing between incompatible wire types (for example `string` to `int32`).
- Moving existing fields into or out of a `oneof` (subtle rules, so consult the language guide before attempting it).
- Switching singular and `repeated`: only limitedly compatible (last value wins for scalars, merge for messages) and not generally safe for numeric types.
- proto2 `required` fields: adding one breaks old data, and removing one breaks old readers, so avoid them.
- Treating default values as meaningful in proto3: a zero value is omitted from the wire and is indistinguishable from "unset" unless the field is declared `optional`.

Field numbers 1 to 15 cost a 1-byte tag and 16 to 2047 cost 2 bytes, so reserve low numbers for frequent fields at design time. Numbers 19000 to 19999 are reserved for the implementation.

```proto
// v1
message Command {
  int32  id        = 1;
  double max_speed = 2;          // unit was never documented: ambiguity
}

// v2: units made explicit. Same name semantics would be a silent break,
// so the field gets a NEW number and the old one is retired.
message Command {
  reserved 2;
  reserved "max_speed";
  int32           id            = 1;
  double          max_speed_mps = 3;
  optional double deadline_s    = 4;   // explicit presence: absent means "no deadline"
}
```

#### FlatBuffers

FlatBuffers stores tables as a vtable (an array of 16-bit slot offsets) plus inline data and offsets. A slot value of 0, or a slot beyond the vtable's recorded size, means "absent, use the default".

**Safe changes**

- Add new fields **at the end** of a table, or assign explicit `id:` attributes to every field and keep them stable.
- Mark removed fields `(deprecated)`: the slot is retained, and generated code stops exposing it.
- Rename fields (wire-safe).
- Append enum values, and append union members at the end.

**Unsafe changes**

- Removing, reordering, or inserting fields in the middle without explicit `id` values.
- Changing a field's type or an enum's underlying type.
- Changing a default (absent fields silently change meaning).
- Evolving a `struct`: structs are fixed-layout with no vtable and cannot evolve. Use tables for anything that may change.
- Adding `(required)` to a new field: old data lacks it and the verifier rejects the buffer.

```fbs
table Command {
  id: int;
  max_speed: double (deprecated);   // retired, slot preserved
  max_speed_mps: double;            // appended
  deadline_s: double = -1.0;        // explicit sentinel default
}
```

`flatc --conform old.fbs new.fbs` checks that a new schema is a valid evolution of an old one. Untrusted buffers must still be verified before access, since a compatible schema says nothing about a hostile byte string.

#### Cap'n Proto

A Cap'n Proto struct is a fixed-size data section plus a pointer section, and its pointer records both section sizes in 64-bit words. A newer writer can append fields in extra words, and an older reader simply never looks at them. A newer reader looking at older data finds the sections shorter than expected and substitutes defaults for the missing fields.

**Safe changes**

- Add fields with the **next unused ordinal** (`@N`).
- Rename fields.
- Add new types, constants, and interface methods.
- Move an existing field into a new union or group, provided all other members are new (consult the language guide for the exact conditions).

**Unsafe changes**

- Changing or reusing an ordinal, or changing a field's type (with a few documented list and text upgrades).
- Changing a default: stored values are XORed with the default, so existing data decodes to different values.
- Removing a field: keep the ordinal reserved by deprecating or renaming it instead.

Unknown union discriminants and enum values are exposed to old readers as an out-of-schema marker (`_NOT_IN_SCHEMA` in the C++ API) [version-dependent]. A compatibility checker comparable to the Protobuf and FlatBuffers tools was not something I could cite, so plan on ordinal discipline plus review and a custom schema diff [Unverified].

#### Avro

Avro binary data contains no tags, so the reader needs the **writer schema** to decode it. The resolution rules between writer and reader schemas are part of the specification:

- Fields match by **name** (or by the reader field's `aliases`).
- Writer fields absent from the reader schema are skipped.
- Reader fields absent from the writer schema need a **default**, otherwise resolution fails.
- Numeric promotions are allowed: `int` to `long`, `float`, `double`. `long` to `float`, `double`. `float` to `double`. `string` and `bytes` are interchangeable.
- An enum symbol unknown to the reader resolves to the reader enum's default if one is declared, otherwise it is an error.

Compatibility modes map as follows:

| Mode | Allowed changes |
| --- | --- |
| Backward | Delete fields, add fields **with defaults** |
| Forward | Add fields, delete fields **that had defaults** |
| Full | Add or delete fields that have defaults |

The writer schema reaches the reader in one of two ways. Avro container files embed it in the file header. Streaming systems prepend a schema ID (the common Confluent wire format is a zero magic byte plus a 4-byte big-endian schema ID, resolved against a registry). Avro's single-object encoding instead prefixes a 64-bit schema fingerprint.

```json
{
  "type": "record", "name": "Command", "namespace": "robot",
  "fields": [
    {"name": "id", "type": "int"},
    {"name": "speed_limit_mps", "type": "double", "default": 1.0,
     "aliases": ["max_speed_mps"]},
    {"name": "deadline_s", "type": ["null", "double"], "default": null}
  ]
}
```

#### CDR, DDS-XTypes, and ROS 2

CDR (Common Data Representation) is the encoding used by DDS (the OMG Data Distribution Service) and by ROS 2 topics. For `@final` types it writes members in declaration order with no tags, so any structural change breaks decoding silently. The DDS-XTypes specification adds evolvable kinds:

| Extensibility | Allowed evolution | Mechanism |
| --- | --- | --- |
| `@final` | None | Positional encoding |
| `@appendable` | Add members at the end | Delimiter header (relies on XCDR2) |
| `@mutable` | Add, remove, and reorder members | Per-member IDs and headers, with `@optional` and `@must_understand` annotations |

```idl
@mutable
struct Command {
  @id(1) long id;
  @id(3) @optional double max_speed_mps;
  @id(4) @optional double deadline_s;
};
```

Practical points:

- Matching of endpoints has traditionally depended on topic name plus type *name*, so two structurally different types sharing a name can connect and misdecode. XTypes adds type discovery and an assignability check controlled by a type-consistency policy, but behavior depends on the DDS implementation and its configuration.
- ROS 1 detected mismatches with an MD5 sum of the message definition in the connection header. ROS 2 Iron and later compute a type hash (REP 2011, the RIHS hash scheme) and can publish it during discovery [version-dependent: how strictly an RMW enforces it differs].
- ROS 2 message packages are treated as stable within a distribution. The common practice is to add a new message type, or a new topic, rather than change a released one.
- Recordings should carry their schemas. Container formats such as MCAP store a schema and encoding name per channel, which lets a tool read old data with the definition that wrote it.

#### JSON, MessagePack, and Schema Languages

JSON and MessagePack are keyed and self-describing, so evolution is governed by **convention**:

- Use the **tolerant reader** pattern: read only the fields you need, ignore unknown keys, and apply explicit defaults for absent ones.
- Never let leniency erase validation. Reject out-of-range values, unknown enum strings where the meaning is critical, and missing mandatory content.
- JSON Schema and OpenAPI definitions with `additionalProperties: false` (a closed content model) make **every new field a breaking change for validating readers**. Leave content models open on message types that will evolve.
- A field name is the identity, so renames are breaking. Put units and frames in names (`speed_mps`, `pose_frame_id`) so that a semantic change forces a name change.
- Include an explicit `schema_version` integer at the envelope level when the structure itself may change.
- Numeric typing varies between libraries and languages. A JavaScript number cannot hold every 64-bit integer, so avoid depending on width-dependent behavior.

---

### Semantic Compatibility

Wire-level tools cannot see these breaks, and each has caused real field incidents in robotics systems:

| Semantic change | Why tools miss it | Mitigation |
| --- | --- | --- |
| Unit change (km/h to m/s, degrees to radians) | Same type, same field | Encode units in the field name. A unit change takes a new field |
| Frame or convention change (ENU to NED, Z-up to Z-down) | Same numbers, different meaning | Carry an explicit `frame_id`, and document conventions in the schema |
| Quaternion component order (`xyzw` vs `wxyz`) | Four doubles either way | Name the order in the type or field |
| Timestamp epoch or clock source (wall clock to monotonic) | Same integer type | Document the clock and put the source in the schema |
| Enum meaning reassigned | Same numeric value | Never reuse an enum number. Add a new one |
| Default changed | Absent fields change value | Treat defaults as part of the contract |
| Range or scaling changed (0 to 1 to 0 to 100) | Same type | New field, or new message version |
| Array layout changed (row-major vs column-major covariance) | Same element type | Document and version the layout |

**Defaults and fail-safe design.** A numeric default of zero is dangerous when zero means something specific. If an absent `speed_limit` decodes as `0`, a controller might interpret that as "no limit" or as "stop", and which one depends on code, not schema. Choose representations where absence maps to the conservative behavior: an explicit `optional` field with a presence check, or a sentinel documented in the schema, rather than an implicit zero.

**Silent degradation.** If a new field carries a safety-relevant constraint (a geofence, a speed zone), an old reader that skips it will happily execute the command without the constraint. This is the central robotics hazard of forward compatibility, and the next section's *critical extensions* pattern addresses it.

**Hyrum's Law.** Consumers come to depend on observable behavior that the schema never promised: field order in JSON, map iteration order, the exact size of a message, the fact that a field has always been populated. Document guarantees explicitly and test the ones you rely on.

---

### Evolution Strategies

#### Additive-Only Evolution

The default policy. New fields are optional, carry safe defaults, and are ignored by old readers. Nothing is removed or retyped in place. This yields full compatibility for the common case and defers breaking decisions to deliberate steps.

#### Expand, Migrate, Contract

For renames, unit changes, and type changes, use a three-phase "parallel change":

```mermaid
flowchart LR
    S0["State 0: only old field"] --> S1["Expand: add new field, writers dual-write both"]
    S1 --> S2["Migrate: readers prefer new field, fall back to old"]
    S2 --> S3["Verify: telemetry shows no old-only writers or readers"]
    S3 --> S4["Contract: stop writing old field, deprecate and reserve it"]
```

Each phase is separately deployable and separately reversible. Dual-writing must keep both fields consistent (the old field converted to old units). The contract phase happens only after measurement, not after a calendar date alone.

#### Field Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Proposed
    Proposed --> Active: released as optional
    Active --> Deprecated: replacement shipped
    Deprecated --> Removed: all readers migrated
    Removed --> Reserved: number and name retired
    Reserved --> [*]
```

A reserved identifier stays reserved permanently. It stops anyone from reusing a number that old archived data may still carry.

#### Decision Flow for a Proposed Change

```mermaid
flowchart TD
    A[Proposed schema change] --> B{Adds a field or enum value only?}
    B -- yes --> C{New field has a safe default and old readers can ignore it?}
    C -- yes --> OK1[Full compatible, ship]
    C -- no --> EXP[Make it optional first, then expand, migrate, contract]
    B -- no --> D{Removes or renames a field?}
    D -- yes --> E[Deprecate and reserve, keep old field until all readers migrate]
    D -- no --> F{Changes type, number, unit or meaning?}
    F -- yes --> G[Breaking, use a new field or a new message version]
    F -- no --> H[Review semantics, defaults and ordering]
```

#### New Message Type, Topic, or Endpoint

When a change cannot be made compatibly, introduce a new versioned message type, topic, or API path (for example `Command2`, `/cmd_vel_v2`, `/v2/missions`) and run old and new in parallel until the old one retires. This is the only safe option for `@final` CDR types and for fundamental semantic redefinitions.

#### Version Negotiation and Capabilities

When two endpoints can speak multiple versions, negotiate at connection time rather than guessing:

```mermaid
sequenceDiagram
    participant R as Robot
    participant G as Gateway
    R->>G: Hello with min 2, max 4, capabilities
    G->>G: Compute highest common version
    alt common version exists
        G->>R: HelloAck with chosen version and shared capabilities
        R->>G: Messages encoded at the chosen version
    else no overlap
        G->>R: Reject with supported version range
        R->>R: Stay on last known good behavior and report mismatch
    end
```

The highest common version is $v^* = \min(max_L, max_R)$ provided $v^* \ge \max(min_L, min_R)$. Otherwise there is no overlap.

#### Critical Extensions

A tagged format will happily ignore a field it does not understand, which is exactly wrong when the field carries a safety constraint. The pattern, borrowed from protocols with "critical" extension flags: the sender lists the capabilities the receiver **must** understand, and the receiver rejects the whole message if it lacks any of them, instead of executing a partial interpretation. (XTypes offers `@must_understand` on members for the same purpose.)

**Example**

```python
def negotiate(local: dict, remote: dict):
    lo = max(local["min"], remote["min"])
    hi = min(local["max"], remote["max"])
    if lo > hi:
        return None, []
    shared = sorted(set(local["caps"]) & set(remote["caps"]))
    return hi, shared


SUPPORTED = {"geofence.v1", "geofence.v2"}


def accept(msg: dict):
    """Reject, rather than partially execute, a message needing capabilities we lack."""
    missing = sorted(set(msg.get("requires", [])) - SUPPORTED)
    return ("reject", missing) if missing else ("accept", [])


robot   = {"min": 2, "max": 4, "caps": ["geofence.v1", "geofence.v2"]}
gateway = {"min": 3, "max": 6, "caps": ["geofence.v2", "speed_zone.v1"]}

print(negotiate(robot, gateway))
print(negotiate(robot, {"min": 5, "max": 6, "caps": []}))
print(accept({"requires": ["geofence.v2"]}))
print(accept({"requires": ["geofence.v2", "speed_zone.v1"]}))
```

**Output**

```text
(4, ['geofence.v2'])
(None, [])
('accept', [])
('reject', ['speed_zone.v1'])
```

#### Upcasting Stored Data

For durable data (logs, event streams, datasets), convert old records forward through a chain of small, individually tested **upcasters** whenever they are read, instead of keeping every historical decode path in application logic. The semantic change in the first step below (km/h to m/s) is the kind that no wire-level tool detects.

**Example**

```python
LATEST = 3

UPCASTERS = {
    # v1 -> v2: speed unit changed from km/h to m/s, field renamed
    1: lambda m: {
        **{k: v for k, v in m.items() if k != "speed_kmh"},
        "speed_mps": m["speed_kmh"] / 3.6,
        "schema_version": 2,
    },
    # v2 -> v3: frame_id added, defaulting to the documented historical convention
    2: lambda m: {**m, "frame": m.get("frame", "map"), "schema_version": 3},
}


def upcast(msg: dict) -> dict:
    v = msg.get("schema_version")
    if not isinstance(v, int) or v < 1:
        raise ValueError("missing or invalid schema_version")
    if v > LATEST:
        # Newer than this reader: keep everything, flag it, never silently reinterpret
        return {**msg, "_newer_than_reader": True}
    while v < LATEST:
        msg = UPCASTERS[v](msg)
        v = msg["schema_version"]
    return msg


print(upcast({"schema_version": 1, "id": 7, "speed_kmh": 36.0}))
print(upcast({"schema_version": 2, "id": 8, "speed_mps": 2.0}))
print(upcast({"schema_version": 3, "id": 9, "speed_mps": 1.0, "frame": "odom"}))
print(upcast({"schema_version": 4, "id": 10, "speed_mps": 1.0, "frame": "odom", "gps": [1, 2]}))
```

**Output**

```text
{'schema_version': 3, 'id': 7, 'speed_mps': 10.0, 'frame': 'map'}
{'schema_version': 3, 'id': 8, 'speed_mps': 2.0, 'frame': 'map'}
{'schema_version': 3, 'id': 9, 'speed_mps': 1.0, 'frame': 'odom'}
{'schema_version': 4, 'id': 10, 'speed_mps': 1.0, 'frame': 'odom', 'gps': [1, 2], '_newer_than_reader': True}
```

#### Request/Response vs. Publish/Subscribe

| Pattern | Compatibility implication |
| --- | --- |
| **Pub/sub** (many independent producers and consumers, plus recordings) | Both directions occur at once and the set of participants is open-ended. Aim for full, transitive compatibility |
| **RPC** (request and response schemas) | The request flows client to server and the response flows server to client, so the directions are opposite. Upgrading the server first needs backward compatibility on the request and forward compatibility on the response. Full compatibility on both avoids the ordering problem |
| **Stored data** | Backward, transitive, effectively indefinitely |
| **Commands to actuators** | Prefer explicit versioning, critical-extension flags, and rejection of unrecognized commands over lenient best-effort decoding |

---

### Tooling and CI Enforcement

| Concern | Tool or mechanism |
| --- | --- |
| Protobuf breaking changes and lint | `buf lint`, `buf breaking --against '.git#branch=main'` |
| FlatBuffers evolution | `flatc --conform old.fbs new.fbs` |
| Avro, Protobuf, and JSON Schema in streaming systems | Schema registries (Confluent Schema Registry, Apicurio Registry) with per-subject compatibility modes |
| OpenAPI diff | Tools such as `oasdiff` |
| DDS / XTypes | Type assignability checks in the DDS implementation at discovery time, plus type consistency QoS |
| Consumer-driven contracts | Contract-testing tools (for example Pact) for REST and message interfaces |
| Cap'n Proto and CDR/IDL | Custom schema diff and review conventions [Unverified: no standard checker cited here] |

Protobuf compatibility rules in `buf` are grouped into categories. `WIRE` checks bytes only, `WIRE_JSON` adds the JSON mapping, and `FILE` and `PACKAGE` add source-level checks. Pick the strictness your consumers need.

```yaml
# buf.yaml (syntax varies by buf version)
version: v2
modules:
  - path: proto
lint:
  use:
    - STANDARD
breaking:
  use:
    - WIRE_JSON
```

```bash
# CI gate (illustrative)
buf lint
buf breaking --against ".git#branch=origin/main"
flatc --conform schemas/released/command_prev.fbs schemas/command.fbs
```

A schema registry exposes the same idea as an API. Compatibility modes include `BACKWARD` (the usual default, checked against the latest version only), `BACKWARD_TRANSITIVE`, `FORWARD`, `FORWARD_TRANSITIVE`, `FULL`, `FULL_TRANSITIVE`, and `NONE`:

```bash
# Set the policy for a subject
curl -X PUT -H "Content-Type: application/vnd.schemaregistry.v1+json" \
  --data '{"compatibility": "FULL_TRANSITIVE"}' \
  http://registry:8081/config/robot.command-value

# Ask whether a candidate schema is compatible with the latest registered one
curl -X POST -H "Content-Type: application/vnd.schemaregistry.v1+json" \
  --data '{"schema": "{\"type\":\"record\",\"name\":\"Command\",\"fields\":[...]}"}' \
  http://registry:8081/compatibility/subjects/robot.command-value/versions/latest
```

Endpoint paths and defaults can differ by registry product and version, so check your deployment's documentation.

---

### Example: Writing a Compatibility Checker

This model captures the core logic of tag-based compatibility checking. It deliberately ignores nesting, repeated fields, oneofs, enums, and default *values*, so it demonstrates the idea and is not a replacement for `buf breaking`.

**Example**

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Field:
    name: str
    type: str
    required: bool = False      # True means "no default": a reader cannot invent a value


@dataclass
class Schema:
    version: int
    fields: dict                # field number -> Field
    reserved: frozenset = frozenset()


WIRE_GROUPS = [
    {"int32", "uint32", "int64", "uint64", "bool"},   # varint
    {"sint32", "sint64"},                             # ZigZag varint
    {"fixed32", "sfixed32"},
    {"fixed64", "sfixed64"},
    {"string", "bytes"},
]


def compatible_types(a: str, b: str) -> bool:
    return a == b or any(a in g and b in g for g in WIRE_GROUPS)


def check_decode(writer: Schema, reader: Schema):
    """Findings for a reader built from `reader` decoding bytes produced under `writer`.
    Writer fields unknown to the reader are skipped silently, as tagged formats do."""
    errors, warnings = [], []
    for num, rf in reader.fields.items():
        wf = writer.fields.get(num)
        if wf is None:
            if rf.required:
                errors.append(f"field {num} '{rf.name}' is required by the reader but absent from the writer")
            continue
        if not compatible_types(wf.type, rf.type):
            errors.append(f"field {num}: type {wf.type} -> {rf.type} is not wire-compatible")
        elif wf.type != rf.type:
            warnings.append(f"field {num}: type {wf.type} -> {rf.type} is wire-compatible; verify value ranges")
        if wf.name != rf.name:
            warnings.append(f"field {num}: renamed '{wf.name}' -> '{rf.name}' (wire-safe, breaks JSON and source)")
    return errors, warnings


def lint(old: Schema, new: Schema):
    errors, warnings = [], []
    for num in sorted(set(old.reserved) & set(new.fields)):
        errors.append(f"number {num} was reserved in the old schema but is reused by '{new.fields[num].name}'")
    for num, f in old.fields.items():
        if num not in new.fields and num not in new.reserved:
            warnings.append(f"field {num} '{f.name}' removed but not reserved")
    return errors, warnings


def classify(old: Schema, new: Schema):
    b_err, b_warn = check_decode(old, new)      # new reader, old data  = backward
    f_err, f_warn = check_decode(new, old)      # old reader, new data  = forward
    l_err, l_warn = lint(old, new)
    findings = (
        [("backward", "ERROR", m) for m in b_err] + [("backward", "WARN", m) for m in b_warn]
        + [("forward", "ERROR", m) for m in f_err] + [("forward", "WARN", m) for m in f_warn]
        + [("lint", "ERROR", m) for m in l_err] + [("lint", "WARN", m) for m in l_warn]
    )
    return not (b_err or l_err), not (f_err or l_err), findings


def verdict(b: bool, f: bool) -> str:
    return "FULL" if b and f else "BACKWARD only" if b else "FORWARD only" if f else "BREAKING"


def report(label: str, old: Schema, new: Schema) -> None:
    b, f, findings = classify(old, new)
    print(f"{label}\n  backward={'OK' if b else 'FAIL'} forward={'OK' if f else 'FAIL'} -> {verdict(b, f)}")
    for direction, level, msg in findings:
        print(f"    {level:5s} [{direction}] {msg}")


def check_transitive(released: list, new: Schema):
    """The new reader must decode data written under EVERY released version."""
    return [(old.version, check_decode(old, new)[0]) for old in released]


V1 = Schema(1, {1: Field("id", "int32"), 2: Field("x", "double"), 3: Field("frame", "string")})
V2 = Schema(2, {**V1.fields, 4: Field("speed", "double")})
V3 = Schema(3, {**V2.fields, 5: Field("mode", "int32", required=True)})
V4 = Schema(4, {**V2.fields, 1: Field("id", "int64")})
V5 = Schema(5, {**V2.fields, 3: Field("frame", "int32")})
V6 = Schema(6, dict(V1.fields), reserved=frozenset({4}))
V7 = Schema(7, {**V1.fields, 4: Field("yaw", "float")})
V8 = Schema(8, dict(V1.fields))

CASES = [
    ("v1 -> v2: add optional field 'speed'", V1, V2),
    ("v2 -> v3: add required field 'mode'", V2, V3),
    ("v2 -> v4: widen id int32 -> int64", V2, V4),
    ("v2 -> v5: change frame string -> int32", V2, V5),
    ("v2 -> v6: remove 'speed' and reserve number 4", V2, V6),
    ("v2 -> v8: remove 'speed' without reserving", V2, V8),
    ("v6 -> v7: reuse reserved number 4 as 'yaw'", V6, V7),
]
for label, old, new in CASES:
    report(label, old, new)

for ver, errs in check_transitive([V1, V2, V6], V7):
    print(f"v7 reads v{ver} data:", "OK" if not errs else "; ".join(errs))
```

**Output**

```text
v1 -> v2: add optional field 'speed'
  backward=OK forward=OK -> FULL
v2 -> v3: add required field 'mode'
  backward=FAIL forward=OK -> FORWARD only
    ERROR [backward] field 5 'mode' is required by the reader but absent from the writer
v2 -> v4: widen id int32 -> int64
  backward=OK forward=OK -> FULL
    WARN  [backward] field 1: type int32 -> int64 is wire-compatible; verify value ranges
    WARN  [forward] field 1: type int64 -> int32 is wire-compatible; verify value ranges
v2 -> v5: change frame string -> int32
  backward=FAIL forward=FAIL -> BREAKING
    ERROR [backward] field 3: type string -> int32 is not wire-compatible
    ERROR [forward] field 3: type int32 -> string is not wire-compatible
v2 -> v6: remove 'speed' and reserve number 4
  backward=OK forward=OK -> FULL
v2 -> v8: remove 'speed' without reserving
  backward=OK forward=OK -> FULL
    WARN  [lint] field 4 'speed' removed but not reserved
v6 -> v7: reuse reserved number 4 as 'yaw'
  backward=FAIL forward=FAIL -> BREAKING
    ERROR [lint] number 4 was reserved in the old schema but is reused by 'yaw'
v7 reads v1 data: OK
v7 reads v2 data: field 4: type double -> float is not wire-compatible
v7 reads v6 data: OK
```

Three lessons are visible in the output. The v2 to v3 change passes in one direction only, so it dictates an upgrade order. The "FULL" verdict for the int32 to int64 widening still carries a warning, because the forward direction can truncate. The final transitive check shows the real hazard of number reuse: comparing v7 against only its predecessor v6 passes at the decode level, while data written under v2 is misread.

---

### Testing and Verification

- **Golden fixtures per released version**: commit byte-exact or JSON samples of each version (`testdata/pose_v1.bin`, `pose_v2.bin`) and require every current reader to decode them.
- **Cross-version matrix**: old reader with new writer and new reader with old writer, in every language you ship. The writer-reader grid shown earlier is exactly this matrix.
- **Replay of real recordings**: feed archived logs from the oldest supported software through the current pipeline and compare derived outputs, since this exercises semantic compatibility, not just decoding.
- **Round-trip property tests**: generate random valid values under each version, encode, decode under the next version, and assert the shared fields agree.
- **Fuzzing**: mutated and truncated buffers should produce clean errors, never crashes or runaway allocation, regardless of what the schema allows.
- **Canary and staged rollout**: deploy to a small slice of the fleet first, watch decode-error counters, and gate promotion on them.
- **Telemetry**: have every endpoint report its schema and protocol versions, count unknown-field and rejected-message events, and graph version distribution over time. This is the evidence for the "verify" step before removing anything.

```python
import json
import pathlib

import pytest

FIXTURES = sorted(pathlib.Path("testdata").glob("pose_v*.json"))


@pytest.mark.parametrize("path", FIXTURES, ids=lambda p: p.stem)
def test_latest_reader_decodes_every_released_version(path):
    msg = upcast(json.loads(path.read_text()))
    assert msg["schema_version"] == LATEST
    assert "speed_mps" in msg and "frame" in msg
```

---

### Governance and Policy

| Practice | Purpose |
| --- | --- |
| Single source of truth per schema, in version control, with a named owner | Prevents forks and drift |
| Schema changes reviewed like API changes, with a compatibility checklist | Catches semantic breaks tools cannot see |
| Written compatibility policy per interface (for example, "full transitive for telemetry, backward transitive for logs") | Makes the guarantee explicit and testable |
| Deprecation windows with dates and measured exit criteria | Gives consumers time and gives producers evidence |
| Reserved identifiers never recycled | Protects archived data |
| Changelog and migration notes shipped with each schema release | Lets integrators plan upgrades |
| Pinned code-generator and runtime versions | Generated code and library versions must stay compatible |
| Change control and independent review for safety-relevant messages | Compliance obligations depend on application and jurisdiction, so involve a qualified safety engineer |

---

### Common Pitfalls

- Treating "it still decodes" as proof that nothing broke, with no check on units, frames, or defaults.
- Checking compatibility only against the immediately previous version instead of every released one.
- Reusing a retired field number, ordinal, or enum value.
- Renumbering or reordering fields in formats that bind identity to position (`@final` CDR, FlatBuffers without explicit `id`, Cap'n Proto ordinals).
- Using closed content models (`additionalProperties: false`) on messages that are expected to grow.
- Letting an old reader silently ignore a field that carries a safety constraint.
- Letting zero or empty defaults mean "unlimited" or "disabled".
- Making a new field required, which breaks every existing writer and every archived record.
- Changing a default value in place, which rewrites the meaning of all data that omits the field.
- Assuming forward compatibility works because decoding does not fail, when old readers may be silently dropping needed information.
- Upgrading consumers and producers in the wrong order for a one-directional change.
- Removing the old decode path while archives and offline robots still carry old data.
- Skipping schema storage with recordings, which leaves future readers guessing at the definition that wrote them.
- Relying on dual-written fields staying consistent without a test that asserts they agree.

**Conclusion**

Schema evolution succeeds when compatibility is treated as an engineered property with an explicit direction, an enforced policy, and automated gates, not as a hope that "adding fields is usually fine". The reliable pattern is additive changes with conservative defaults, reserved identifiers, transitive checks in CI, expand-migrate-contract for anything that renames or retypes, and measured version telemetry to decide when old paths can finally go. Tools settle wire compatibility. Semantic compatibility (units, frames, defaults) and fail-safe handling of unrecognized critical content depend on design discipline, review, and replay testing, and the robot's own local safety layer must never depend on message evolution going well.

**Related Topics**

- Schema registries, schema fingerprints, and type hashes for runtime mismatch detection
- DDS-XTypes type assignability and type-consistency enforcement in depth
- ROS 2 interface evolution (REP 2011), message type descriptions, and bag/MCAP schema handling
- API versioning strategies for REST (URI, header, and media-type versioning) and gRPC services
- Event sourcing, upcasting, and long-term data migration strategies
- Consumer-driven contract testing and compatibility test matrices
- OTA update orchestration, staged rollouts, and rollback with mixed schema versions
- Capability negotiation and feature flags in robot-to-cloud protocols
- Fuzzing deserializers and hardening against hostile or corrupt input
- Change management for safety-relevant interfaces (functional safety processes)