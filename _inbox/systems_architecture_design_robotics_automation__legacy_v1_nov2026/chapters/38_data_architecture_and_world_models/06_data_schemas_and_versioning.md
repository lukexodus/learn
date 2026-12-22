## Data Schemas and Versioning


### Overview

A **schema** is a formal, machine-checkable description of data: field names, types, units, coordinate frames, optionality, valid ranges, and meaning. **Versioning** is the discipline of changing schemas over time without silently corrupting the producers, consumers, stored data, and people that depend on them.

Robotics and automation systems make this harder than in typical web software:

- **Data outlives code.** Recordings, event logs, maps, calibrations, and ML datasets are read years after the software that wrote them has been replaced.
- **Fleets are heterogeneous.** Robots update at different times, and some are offline for weeks. Producers and consumers of the same interface routinely run different releases.
- **Stacks are polyglot.** Real-time C++ or Rust, Python tooling, web dashboards, and cloud analytics all must agree on the same data.
- **Physical meaning matters.** A field's unit, frame, sign convention, or angle range is part of the contract, yet most serialization formats cannot express it. The Mars Climate Orbiter was lost in 1999 after one software component produced impulse values in pound-force seconds while another expected newton-seconds. That is a schema-semantics failure.
- **Mismatches can be unsafe.** A misinterpreted velocity limit or a stale field layout can cause physical motion, so interfaces need fail-safe handling for version mismatch.

**Key Points**

- A schema covers both *structure* (what the bytes look like) and *semantics* (what the values mean). Tools check structure well and semantics poorly, so semantics need conventions, metadata, and review.
- Compatibility is directional: *backward* (new readers, old data), *forward* (old readers, new data), or *full*. The direction determines the safe rollout order.
- Never mutate a released schema. Add, deprecate, and replace, and keep every released definition readable forever, because data written under it still exists.
- Carry a schema identity (ID, hash, or version) with data, either per stream/file or per record, so that any reader can resolve the writer's schema.
- Treat schema changes like API changes: review them, lint them, diff them automatically in CI, and test them against archived data.

### Schema Layers in a Robotic System

A single robot uses many schemas that evolve at different speeds and under different owners.

| Layer | Artifact | Consumers | Change Pressure | Typical Tools |
| --- | --- | --- | --- | --- |
| **Message / wire schema** | Inter-process messages, services, actions | Nodes in the same or other processes | Medium, high blast radius | ROS 2 interfaces, Protobuf, FlatBuffers, DDS IDL |
| **Recording schema** | Schemas embedded in log files | Replay, debugging, analytics | Must stay readable indefinitely | MCAP schema records, rosbag2 metadata |
| **Event schema** | Envelope plus typed payloads | Audit, alerting, projections | Medium, long-lived | Protobuf, Avro, JSON Schema, CloudEvents-style envelopes |
| **Storage schema** | Tables, columns, partitions | Queries, dashboards, ML | Medium | SQL migrations, Parquet/Arrow, Iceberg |
| **API schema** | Fleet management and operator APIs | UIs, integrations, other services | Public contract | OpenAPI, gRPC |
| **Configuration / parameter schema** | Mission configs, tuning parameters | Operators, deployment tooling | Frequent, human-authored | JSON Schema, YAML, ROS 2 parameter descriptors |
| **World-model / domain schema** | Entity types, attributes, relations, taxonomies | Planners, behaviors, analytics | Slow but semantically significant | Ontologies, entity definitions, label maps |
| **ML / dataset schema** | Features, labels, annotations | Training and evaluation pipelines | Tied to taxonomy and sensors | Arrow/Parquet schemas, dataset manifests |

### Schema Definition Technologies

| Technology | Definition Language | Encoding | Self-Describing Data | Evolution Model | Typical Robotics Use |
| --- | --- | --- | --- | --- | --- |
| **ROS 2 interfaces** | `.msg`, `.srv`, `.action` (IDL-derived) | CDR via DDS | No, definition is external or embedded by recorders | No field-level evolution, change by new type or new distro | ROS 2 topics, services, actions |
| **OMG IDL / DDS-XTypes** | IDL | XCDR1 / XCDR2 | Via type objects | Extensibility kinds: final, appendable, mutable | DDS-native systems |
| **Protocol Buffers** | `.proto` | Tagged binary | Needs descriptors | Field numbers, `reserved`, unknown-field preservation | Cross-language messaging, events, gRPC |
| **FlatBuffers** | `.fbs` | Offset/vtable, zero-copy | Needs schema (binary `.bfbs`) | Append fields, deprecate instead of remove | Large payloads, low-latency access |
| **Cap'n Proto** | `.capnp` | Zero-copy | Needs schema | Ordinals, append-only evolution | Local IPC |
| **Apache Avro** | JSON schema | Compact binary, no tags | Writer schema required to decode | Resolution by name, defaults, aliases | Streaming pipelines, registries |
| **JSON + JSON Schema** | JSON Schema | Text | Structure yes, types loosely | Validation rules, open or closed objects | Config, REST, low-rate events |
| **Parquet / Arrow** | Schema in file metadata | Columnar | Yes | Add columns, merge on read, ID-based in table formats | Analytics, ML datasets |
| **SQL DDL** | DDL | Relational | Via catalog | Migrations | Edge databases, fleet databases |
| **OpenAPI** | YAML/JSON | HTTP + JSON | Spec document | Versioned paths or media types | Fleet and operator APIs |

### Schema Design Principles

Good evolution starts with good initial design. Most painful migrations trace back to missing units, ambiguous semantics, or fields that bundled unrelated concerns.

| Concern | Guideline | Pitfall Avoided |
| --- | --- | --- |
| **Units** | Use SI units and encode them in names (`speed_mps`, `yaw_rad`, `effort_nm`). The ROS convention document REP 103 standardizes meters, radians, seconds, and kilograms. | Silent unit mismatches |
| **Coordinate frames** | Include a `frame_id` for any spatial quantity and document handedness and axis conventions. | `map` vs. `odom` confusion |
| **Orientation** | Use unit quaternions with a documented component order (ROS uses x, y, z, w). Avoid Euler angles in interfaces unless required. | Gimbal lock, order mix-ups |
| **Time** | Persist `int64` nanoseconds since the Unix epoch (UTC) with a documented clock domain. Distinguish acquisition time from publish time. | Float precision loss, ambiguous stamps |
| **Identifiers** | Use stable opaque IDs (UUID/ULID), never array indices or display names. | Identity breakage across versions |
| **Enums** | Reserve value `0` as `UNKNOWN`/`UNSPECIFIED`. Treat unknown values as a handled case. | Crashes on new values |
| **Optionality** | Distinguish "absent", "unknown", and "zero" through explicit presence or a documented sentinel. | `0.0` read as a measurement |
| **Collections** | Prefer bounded sequences where real-time allocation matters (ROS 2 supports bounded forms such as `float64[<=10]`). | Unbounded allocation in control loops |
| **Atomic groups** | Keep values that must be consistent together (position and orientation of one pose) in one message. | Torn reads across topics |
| **Booleans vs. enums** | Use an enum when a third state could ever exist (`UNKNOWN`, `DEGRADED`). | Breaking change from `bool` to enum |
| **Field naming** | Name by meaning, not by current use, and avoid abbreviations that will mislead later. | Costly renames |
| **Documentation** | Document every field: unit, frame, range, rate, and what absence means. | Semantics living in someone's head |

**Numeric representation of time.** A 64-bit float cannot hold epoch nanoseconds exactly. A float64 has a 53-bit significand, so integers above $2^{53} \approx 9.0 \times 10^{15}$ lose exactness. Epoch nanoseconds in 2026 are about $1.8 \times 10^{18}$, which lies in $[2^{60}, 2^{61})$, where the spacing between adjacent floats is:

$$\Delta = 2^{60-52} = 256\ \text{ns}$$

Epoch time as float64 *seconds* (about $1.8 \times 10^{9}$, in $[2^{30}, 2^{31})$) has spacing $2^{30-52} = 2^{-22}$ s, roughly 0.24 µs. Both are acceptable for some uses but wrong for exact deduplication, joins, or ordering of high-rate samples. Also note that the ROS 2 `builtin_interfaces/Time` type stores `sec` as a signed 32-bit integer, which overflows in January 2038 if used as an absolute epoch time. Persisted records should use their own 64-bit representation.

#### Semantic changes that structure checks cannot detect

| Silent Change | Example | Defense |
| --- | --- | --- |
| Unit change | `yaw` from degrees to radians | Rename the field (`yaw_rad`), bump the major version |
| Frame change | Pose now expressed in `odom` instead of `map` | Carry `frame_id`, treat a frame change as breaking |
| Quaternion order | x, y, z, w vs. w, x, y, z | Name and document the order, test with known rotations |
| Angle range | $[-\pi, \pi]$ vs. $[0, 2\pi)$ | Document and validate the range |
| Enum renumbering | `1=OPEN` becomes `1=CLOSED` | Never renumber, add new values only |
| Timestamp meaning | Acquisition time becomes publish time | Separate fields for each |
| Sign convention | Positive effort flips direction | Treat as breaking with a new field name |
| Covariance layout | Row-major vs. column-major ordering | Document layout, and validate symmetry |

**Key Points**

- Encode units and frames in field names or schema metadata, because most IDLs have no native place for them.
- Any change to the *meaning* of an existing field is a breaking change, even if bytes and types are identical.
- Prefer adding a new, differently named field over reinterpreting an old one.

### Compatibility Theory

Let $\mathcal{I}(S)$ be the set of values valid under schema $S$. Let $\rho_{W \to R}$ be the **resolution function** that a reader using schema $R$ applies to data written with schema $W$. The function may be partial: it can fail for some inputs.

- **Backward compatible** ($S_{new}$ against $S_{old}$): a reader on the new schema can read old data, meaning $\rho_{S_{old} \to S_{new}}$ is total on $\mathcal{I}(S_{old})$.
- **Forward compatible**: a reader on the old schema can read new data, meaning $\rho_{S_{new} \to S_{old}}$ is total on $\mathcal{I}(S_{new})$.
- **Full compatible**: both hold.
- **Transitive** variants require the property against *all* prior versions, not only the immediate predecessor. Backward-transitive over versions $S_1, \dots, S_n$ requires $\rho_{S_i \to S_n}$ to be total for every $i < n$.

Totality is necessary but not sufficient. A resolution can succeed structurally yet be semantically wrong (reading degrees as radians), so the real requirement also includes preservation of meaning:

$$\mathrm{meaning}\big(\rho_{W \to R}(d)\big) = \mathrm{meaning}(d)$$

This cannot be mechanically verified in general, which is why review, naming conventions, and semantic validation remain necessary.

#### Direction determines rollout order

| Compatibility Mode | Guarantee | Upgrade First | Typical Use |
| --- | --- | --- | --- |
| **Backward** | New readers read old data | Consumers (readers) | Archives, event stores, most pipelines |
| **Forward** | Old readers read new data | Producers (writers) | Producers that must move ahead of slow consumers |
| **Full** | Both directions | Any order | Rolling fleet updates with mixed versions |
| **Transitive (any of the above)** | Holds across every prior version | Same as base mode | Long-lived data, wide version windows |
| **None** | No guarantee | Coordinated lock-step | Major-version cutovers with explicit migration |

Registries such as the Confluent Schema Registry default to non-transitive backward checking. Defaults vary by product and version.

**Cost of checking.** Non-transitive checking validates each new version against one predecessor. Transitive checking validates each new version against all earlier ones, giving $\binom{n}{2} = n(n-1)/2$ cumulative pair checks after $n$ versions. That is cheap for schema counts in the dozens.

### Change Safety by Format

Wire-level safety depends on the format. This table summarizes common changes. Always confirm against the specific library version and run a breaking-change tool.

| Change | Protobuf | Avro | JSON Schema (open objects) | ROS 2 `.msg` (CDR) |
| --- | --- | --- | --- | --- |
| **Add optional field with default** | Safe. Old readers skip the unknown field, new readers see the default when absent. | New readers need a default (backward). Old readers skip the field (forward). | Safe if consumers ignore unknown properties | Breaking (positional encoding) |
| **Add mandatory field with no default** | No `required` in proto3, so readers must tolerate absence. | Breaks backward compatibility | Breaks validation of old data if added to `required` | Breaking |
| **Remove field** | Safe if the number and name are `reserved` | Backward safe. Forward safe only if the removed field had a default. | Safe only if the field was optional | Breaking |
| **Rename field** | Wire-safe, but breaks JSON mapping and source code | Safe with `aliases` | Breaking | Wire layout unchanged, but source-breaking and changes the type description |
| **Reorder fields** | Safe | Safe (resolved by name) | Safe | Breaking |
| **Widen numeric type** | Limited (wire-compatible integer families, with truncation risk) | Safe via promotion (`int` to `long` to `float` to `double`) | Often safe (`integer` to `number`) | Breaking |
| **Incompatible type change** | Breaking | Breaking | Breaking | Breaking |
| **Add enum value** | Safe if readers handle unknown values | Safe only if the reader's enum declares a default symbol | Safe if readers tolerate unknown values | Wire-safe (constants are plain integers), readers must tolerate unknown values |
| **Change unit or meaning** | Silent break | Silent break | Silent break | Silent break |

### Format-Specific Evolution Mechanics

#### Protocol Buffers

Rules that keep Protobuf schemas evolvable:

1. **Field numbers are the identity.** Never reuse or renumber a field. When retiring a field, `reserve` both its number and its name.
2. **Never change a field's type** except among documented wire-compatible families, and avoid even those where truncation is possible.
3. **Use numbers 1 to 15 for frequently populated fields**, since their tag fits in one byte.
4. **Make the zero enum value `UNSPECIFIED`** and prefix enum values with the enum name to avoid scope collisions.
5. **Use `optional` for explicit presence** (stable from protobuf 3.15) when "unset" must be distinguishable from the default.
6. **Be careful with `oneof`.** Adding new fields to a oneof is typically manageable, but moving existing fields into an existing oneof is unsafe.
7. **Version the package** (`robot.pose.v1`) so a breaking redesign can coexist as `v2`.
8. **JSON names matter** if messages are ever serialized to JSON, because renaming then becomes breaking.

**Example**

```proto
// robot/pose/v1/pose.proto  (initial release)
syntax = "proto3";
package robot.pose.v1;

message Pose2D {
  double x_m     = 1;
  double y_m     = 2;
  double yaw_rad = 3;
  float  confidence = 4;
}
```

```proto
// robot/pose/v1/pose.proto  (compatible evolution)
syntax = "proto3";
package robot.pose.v1;

enum PoseQuality {
  POSE_QUALITY_UNSPECIFIED = 0;
  POSE_QUALITY_GOOD        = 1;
  POSE_QUALITY_DEGRADED    = 2;
}

message Pose2D {
  reserved 4;                    // retired: 'confidence' (float), replaced by yaw_std_rad
  reserved "confidence";

  double x_m     = 1;
  double y_m     = 2;
  double yaw_rad = 3;

  string      frame_id    = 5;   // empty string means "map" by documented convention
  optional double yaw_std_rad = 6;   // explicit presence: unset means "not estimated"
  PoseQuality quality     = 7;
}
```

Old readers decode new data and ignore fields 5 to 7. New readers decode old data and see defaults for them, so the documented meaning of the default ("empty `frame_id` means `map`") becomes part of the contract.

Breaking-change detection is automated by the `buf` tool, which compares a schema against a previous revision under a chosen rule category (`FILE`, `PACKAGE`, `WIRE_JSON`, or `WIRE`, from strictest to loosest):

```bash
buf lint
buf breaking --against '.git#branch=main'
```

Configuration file syntax varies across `buf` versions, so verify it against the version you install.

#### Apache Avro

Avro encodes without field tags, so a reader must have the **writer's schema** to decode, and then resolves it against its own **reader schema**. Resolution rules include:

- Fields are matched **by name** (or by `aliases` on the reader schema), so order is irrelevant.
- A reader field missing from the writer data takes its **default**, or resolution fails if none exists.
- A writer field missing from the reader schema is **skipped**.
- Type promotion is allowed: `int` to `long`, `float`, `double`; `long` to `float`, `double`; `float` to `double`; and `string` and `bytes` are interchangeable.
- An enum can declare a `default` symbol so readers accept unknown writer symbols.

**Example**

```json
{
  "type": "record",
  "name": "JointState",
  "namespace": "robot.telemetry",
  "fields": [
    {"name": "stamp_ns", "type": "long"},
    {"name": "position_rad", "aliases": ["pos"],
     "type": {"type": "array", "items": "double"}},
    {"name": "effort_nm",
     "type": ["null", {"type": "array", "items": "double"}],
     "default": null}
  ]
}
```

Here `position_rad` was previously named `pos` (the alias lets new readers resolve old data), and `effort_nm` was added with a `null` default. Avro defines a *Parsing Canonical Form* and fingerprint algorithms (including the 64-bit CRC-64-AVRO "Rabin" fingerprint), which give schemas a stable identity regardless of formatting or documentation differences.

#### JSON and JSON Schema

JSON has no built-in schema, so compatibility is defined by validation rules. The key design choice is **open vs. closed objects**:

| Policy | Mechanism | Benefit | Cost |
| --- | --- | --- | --- |
| **Closed** | `"additionalProperties": false` | Catches typos in human-authored config | Old validators reject data from newer writers |
| **Open** | Extra properties allowed | Forward-compatible by default | Typos pass silently |

A practical split: closed schemas for human-authored configuration, open (or `unevaluatedProperties` controlled) schemas for machine-to-machine messages.

**Example**

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://example.com/schemas/mission-config/1.2.0.json",
  "title": "MissionConfig",
  "type": "object",
  "required": ["schema_version", "max_speed_mps"],
  "properties": {
    "schema_version": {"type": "string", "pattern": "^1\\.[0-9]+\\.[0-9]+$"},
    "max_speed_mps":  {"type": "number", "exclusiveMinimum": 0, "maximum": 2.0},
    "safety_margin_m": {"type": "number", "minimum": 0, "default": 0.3}
  },
  "additionalProperties": false
}
```

Note that JSON Schema `default` is an annotation. Whether a validator or application applies it varies, so apply defaults explicitly in code.

JSON has no representation for `NaN` or infinity in the standard grammar, so "unknown" floating-point values need an explicit encoding (`null`, a flag, or a sentinel).

#### ROS 2 interfaces

ROS 2 messages are serialized with CDR, a positional encoding without field tags, so **any change to the field list is a wire-breaking change** for a given type name. Practices:

1. **Treat a released message as immutable.** Core ROS packages change interfaces only across distribution releases.
2. **Introduce a new type** for a new shape (for example `GripperStateV2`, or a new package version) and run a **bridge node** that converts between them while both are in use.
3. **Use constants for enums** and bounded sequences for real-time safety.
4. **Know your distribution's type-identity support.** REP 2011 ("Evolving Message Types") defines a type description and a **type hash** (rendered with an `RIHS01_` prefix) so endpoints can detect definition mismatches. Availability and enforcement depend on the ROS 2 distribution and RMW implementation, so verify them for your deployment.

**Example**

```plaintext
# robot_msgs/msg/GripperState.msg   (v1, released, never edited)
std_msgs/Header header
float32 opening_m
bool holding
```

```plaintext
# robot_msgs/msg/GripperStateV2.msg   (new type)
uint8 MODE_UNKNOWN=0
uint8 MODE_OPEN=1
uint8 MODE_CLOSED=2
uint8 MODE_GRASPING=3

std_msgs/Header header
float32 opening_m
bool holding
float32 force_n        # NaN means "not measured"
uint8 mode             # one of MODE_*
```

```python
import rclpy
from rclpy.node import Node
from robot_msgs.msg import GripperState, GripperStateV2


class GripperStateUpgrader(Node):
    """Republishes legacy GripperState as GripperStateV2 so new consumers see one type."""

    def __init__(self):
        super().__init__("gripper_state_upgrader")
        self._pub = self.create_publisher(GripperStateV2, "gripper/state_v2", 10)
        self.create_subscription(GripperState, "gripper/state", self._on_legacy, 10)

    def _on_legacy(self, old: GripperState):
        new = GripperStateV2()
        new.header = old.header            # preserve the original acquisition stamp
        new.opening_m = old.opening_m
        new.holding = old.holding
        new.force_n = float("nan")         # v1 never measured force
        new.mode = GripperStateV2.MODE_UNKNOWN
        self._pub.publish(new)


def main():
    rclpy.init()
    rclpy.spin(GripperStateUpgrader())


if __name__ == "__main__":
    main()
```

Preserve the original header stamp when bridging. Restamping with the current time destroys the acquisition time that downstream fusion and logging depend on.

ROS 1 shipped bag migration rules for converting recorded messages between definitions. [Inference] ROS 2's standard tooling offers less of a one-size-fits-all equivalent, so teams typically write custom converters or rely on self-describing recordings. Check the current rosbag2 tooling for your distribution.

#### FlatBuffers and Cap'n Proto

Both provide zero-copy access and tolerate append-only evolution:

- **FlatBuffers:** add new fields **at the end** of a table (or assign explicit `id:` attributes), mark removed fields `deprecated` instead of deleting them, and never change a field's type. A 4-character `file_identifier` can tag buffer types.
- **Cap'n Proto:** fields have ordinals and new fields get higher ordinals. Never reorder or reuse ordinals.

#### Parquet, Arrow, and table formats

Plain Parquet resolves columns by **name** (field IDs are optional). Adding a column is safe if readers merge schemas across files, for example DuckDB's `union_by_name`, where columns missing from older files are read as `NULL`:

```sql
SELECT * FROM read_parquet('lake/telemetry/*/*.parquet', union_by_name = true);
```

Renames and type changes are fragile under name-based resolution. **Table formats** such as Apache Iceberg track columns by unique IDs, which makes add, drop, rename, reorder, and type widening safe operations in the table metadata instead of rewrites of the data files.

### Versioning Strategies

| Strategy | Example | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Semantic versioning of the schema package** | `robot_msgs 2.3.1` | Human-readable, expresses compatibility intent | Depends on correct human judgment |
| **Namespaced major versions** | `robot.pose.v1`, `robot.pose.v2` | Incompatible versions coexist | Duplicated definitions |
| **Monotonic ID per subject** | Registry ID `17` | Simple, compact on the wire | Carries no compatibility meaning |
| **Content hash / fingerprint** | SHA-256 of canonical schema | Immutable, unambiguous identity | Opaque, no ordering |
| **Calendar versioning** | `2026.10` | Conveys age | Says nothing about compatibility |

A content-derived identity is formalized as:

$$\mathrm{id}(S) = H\big(\mathrm{canon}(S)\big)$$

where $\mathrm{canon}$ strips documentation and formatting so equivalent schemas yield equal IDs. Hashes and human versions complement each other, since the hash answers "exactly which definition" and the semantic version answers "how does it relate to the previous one".

#### Mapping change types to semantic versions

| Version Bump | Change Type | Examples |
| --- | --- | --- |
| **MAJOR** | Breaking (wire or semantic) | Remove or rename a field, change type, unit, frame, or meaning, renumber enum values |
| **MINOR** | Additive and compatible | New optional field, new message type, new enum value (readers must handle unknowns) |
| **PATCH** | No behavior change | Documentation, comments, clarified wording that does not alter meaning |

#### Where to carry the version

| Location | Cost | Best For |
| --- | --- | --- |
| **Per stream or channel** (topic metadata, MCAP channel/schema record) | Paid once per stream | High-rate telemetry |
| **Per file** (MCAP, Parquet footer) | Paid once per file | Recordings, datasets |
| **Per record** (`schema_version` or schema ID field) | Bytes on every record | Low-rate events, persisted state, config |
| **In the endpoint path or media type** (`/v2/missions`) | Free | HTTP and RPC APIs |
| **Release manifest** | Paid once per release | Pinning every interface version of a software build |

A **release manifest** (an "interface bill of materials") lists the schema version or hash of every interface in a software build. Storing it in the run catalog lets you answer "what did this robot's data mean at the time it was recorded" without guesswork.

### Schema Registries and Self-Describing Data

A **schema registry** is a service or repository that stores immutable schemas, assigns identities, and enforces a compatibility policy at registration time. Robots also need **offline resolution**, so the registry's contents are bundled into releases rather than fetched at runtime.

(svg_diagram) The following diagram shows how schemas flow from source to edge and cloud.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" role="img" aria-label="Schema Lifecycle and Registry Architecture (svg_diagram)">
<title>Schema Lifecycle and Registry Architecture (svg_diagram)</title>
<rect width="800" height="440" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Schema Lifecycle and Registry Architecture (svg_diagram)</text>
<rect x="20" y="50" width="160" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="100" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Schema source</text>
<text x="100" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">repository (Git)</text>
<rect x="215" y="50" width="160" height="70" rx="8" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="295" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">CI: lint and</text>
<text x="295" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">breaking-change check</text>
<rect x="410" y="50" width="160" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="490" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Schema registry</text>
<text x="490" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">IDs, subjects, policy</text>
<rect x="605" y="50" width="175" height="70" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="1.5" />
<text x="692" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Signed release bundle</text>
<text x="692" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">schemas and software</text>
<line x1="180" y1="85" x2="215" y2="85" stroke="#37474f" stroke-width="1.5" marker-end="url(#arw)" />
<line x1="375" y1="85" x2="410" y2="85" stroke="#37474f" stroke-width="1.5" marker-end="url(#arw)" />
<line x1="570" y1="85" x2="605" y2="85" stroke="#37474f" stroke-width="1.5" marker-end="url(#arw)" />
<path d="M490,120 L490,150 L200,150 L200,180" fill="none" stroke="#37474f" stroke-width="1.5" marker-end="url(#arw)" />
<text x="345" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">resolve by ID</text>
<line x1="692" y1="120" x2="692" y2="180" stroke="#37474f" stroke-width="1.5" marker-end="url(#arw)" />
<text x="684" y="156" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">bundled at release</text>
<rect x="20" y="180" width="360" height="210" rx="10" fill="#f5f5f5" stroke="#546e7a" stroke-width="2" />
<text x="200" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Cloud and analytics</text>
<rect x="40" y="215" width="150" height="55" rx="6" fill="#ffffff" stroke="#546e7a" />
<text x="115" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Ingest gateway</text>
<text x="115" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">resolve schema by ID</text>
<rect x="210" y="215" width="150" height="55" rx="6" fill="#ffffff" stroke="#546e7a" />
<text x="285" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Upcaster and</text>
<text x="285" y="256" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">translation layer</text>
<rect x="40" y="290" width="150" height="55" rx="6" fill="#ffffff" stroke="#546e7a" />
<text x="115" y="313" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Warehouse tables</text>
<text x="115" y="331" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">versioned migrations</text>
<rect x="210" y="290" width="150" height="55" rx="6" fill="#ffffff" stroke="#546e7a" />
<text x="285" y="313" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Analytics and ML</text>
<text x="285" y="331" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">readers</text>
<rect x="420" y="180" width="360" height="210" rx="10" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="600" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Robot (edge)</text>
<rect x="440" y="215" width="150" height="55" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="515" y="247" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Producer nodes</text>
<rect x="610" y="215" width="150" height="55" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="685" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Local schema cache</text>
<text x="685" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">bundled, offline-first</text>
<rect x="440" y="290" width="150" height="55" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="515" y="313" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Recorder</text>
<text x="515" y="331" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">embeds schemas in MCAP</text>
<rect x="610" y="290" width="150" height="55" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="685" y="313" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Consumer nodes</text>
<text x="685" y="331" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">resolve writer schema</text>
<line x1="420" y1="285" x2="380" y2="285" stroke="#37474f" stroke-width="1.5" marker-end="url(#arw)" />
<text x="400" y="420" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Records carry a schema ID or embed their schema, so old data stays readable</text>
</svg>

#### Registration and resolution flow

```mermaid
sequenceDiagram
    participant CI as Build and CI
    participant R as Schema Registry
    participant W as Writer at runtime
    participant S as Bus or Storage
    participant C as Consumer
    CI->>R: register(subject, schema)
    R->>R: compatibility check against prior versions
    alt compatible
        R-->>CI: schema_id
    else incompatible
        R-->>CI: reject with diff
    end
    W->>S: record = schema_id + payload
    C->>S: read record
    C->>R: fetch(schema_id), cached after first use
    R-->>C: writer schema
    C->>C: resolve writer schema to reader schema
```

A widely used wire convention (Confluent format) prefixes each message with a magic byte and a 4-byte schema ID before the payload. Avro's single-object encoding instead prefixes a 2-byte marker and an 8-byte schema fingerprint. For file formats, embedding the schema in the file (MCAP, Parquet, Avro container files) removes the need for a live registry.

**Registry requirements**

1. **Immutability.** A registered schema never changes. Corrections are new versions.
2. **Subject strategy.** Decide whether a subject is a topic, a record type, or both, and be consistent.
3. **Per-subject compatibility policy**, with the default set to a transitive mode for archival data.
4. **Offline operation.** Bundle schemas with the release and cache aggressively. A robot must never depend on a registry round trip to decode its own sensor stream.
5. **Access control and audit.** Only CI should register schemas, and every registration should be traceable to a commit.
6. **Retention forever.** Delete a schema only when you can prove no data referencing it remains anywhere.

#### Self-describing recordings

MCAP is an open container for timestamped, multi-channel logs. Each channel references a **schema record** (name, encoding, and definition bytes) embedded in the file, with well-known encodings including `ros2msg`, `ros2idl`, `protobuf`, `flatbuffer`, and `jsonschema`. A reader therefore needs no access to the original source tree to decode an old recording, which is the strongest defense against schema loss. Pair it with a recorded software build ID and release manifest for complete provenance.

### Rolling Updates and Fleet Compatibility

During a fleet update, robots, fleet services, and analytics run different releases simultaneously. Define a **version window** $k$, the maximum number of releases by which any two interacting components may differ. Interfaces must then be pairwise compatible across every version inside the window, which is equivalent to transitive compatibility over $k+1$ consecutive releases.

For deprecation, the minimum period during which both old and new forms must be supported is:

$$T_{dual} \ge T_{rollout} + T_{lag}$$

where $T_{rollout}$ is the time to deploy a release across the fleet and $T_{lag}$ is the longest time a robot may remain on an older release (offline units, maintenance windows, customer-controlled updates). Persisted data adds a second constraint: **readers must handle any version for as long as the data is retained**, which usually means years.

| Practice | Purpose |
| --- | --- |
| **Canary robots first** | Detect incompatibilities on a small subset before wide rollout |
| **Capability flags** | Producers advertise features, consumers opt in, enabling gradual behavior changes without schema breaks |
| **Feature flags decoupled from schema** | Roll back behavior without rolling back data formats |
| **Version telemetry** | Publish each robot's release manifest so the fleet service knows which versions exist |
| **Pinned compatibility matrix** | Declare which release pairs are supported and block unsupported ones in deployment tooling |

### Migration Patterns

#### Decision flow for a proposed change

```mermaid
flowchart TD
    A[Proposed schema change] --> B{Changes meaning or units of an existing field}
    B -->|yes| X[Breaking: add a new field or new major version, never reuse the old field]
    B -->|no| C{Removes or renames a field, or changes its type}
    C -->|yes| X
    C -->|no| D{Adds a field}
    D -->|yes| E{Safe default exists and readers ignore unknown fields}
    E -->|yes| M[Minor: compatible in both directions]
    E -->|no| X
    D -->|no| F{Documentation or comments only}
    F -->|yes| P[Patch]
    F -->|no| R[Manual design review]
```

#### Expand, migrate, contract

The **parallel change** (expand/contract) pattern turns a breaking change into a sequence of compatible steps.

```mermaid
flowchart LR
    P0[Phase 0 - only v1 exists] --> P1[Phase 1 Expand - add v2, readers accept both]
    P1 --> P2[Phase 2 Migrate - writers emit v2, backfill or upcast old data]
    P2 --> P3[Phase 3 Contract - remove v1 reads after fleet and archives are covered]
```

| Phase | Producers | Consumers | Data |
| --- | --- | --- | --- |
| **Expand** | Still write v1 (or dual-write both) | Upgraded to read v1 and v2 | Archives unchanged |
| **Migrate** | Switch to v2 | Read both | Backfill, or upcast on read |
| **Contract** | v2 only | v2 only (v1 reader code retained only for archives) | Old data converted or upcaster kept permanently |

#### Upcasting and the stepwise chain

An **upcaster** is a pure function converting a record from version $i$ to version $i+1$. Composing upcasters stepwise converts any old version to the current one:

$$\hat{u}_{i \to j} = u_{j-1} \circ u_{j-2} \circ \cdots \circ u_{i}$$

Stepwise composition needs only $n-1$ functions for $n$ versions, versus $n(n-1)/2$ for direct all-pairs converters. Reading a version-$i$ record into the latest version costs $n - i$ applications. If that cost matters for large archives, run a one-time batch backfill that rewrites old data in the current version while preserving the originals.

Other migration patterns:

| Pattern | Description | Use When |
| --- | --- | --- |
| **Bridge / adapter node** | Converts between old and new message types at runtime | Live systems with mixed versions |
| **Dual publishing** | Producer emits both versions for the dual-support period | Consumers cannot all upgrade at once |
| **Upcast on read** | Original data stays immutable, readers convert | Event stores, archives |
| **Lazy migration** | Convert records when they are next touched | Mutable state stores |
| **Batch backfill** | Rewrite stored data in the new schema | Analytics tables with frequent scans |
| **Shadow validation** | Run the new reader against production data, compare against the old reader's results | High-risk changes |
| **Big-bang cutover** | Everything changes at once | Last resort, needs coordinated downtime |

### Worked Example: Registry with Compatibility Check and Upcasters

The following dependency-free script implements a minimal schema registry. It enforces a backward-compatibility rule, rejects a unit-and-name change, accepts that change only when a migration function (upcaster) is supplied, and converts old records stepwise.

**Example**

```python
import math

# Schemas as plain dictionaries: field -> {"type", "unit", optional "default"}
FIELDS_V1 = {
    "x":   {"type": "float", "unit": "m"},
    "y":   {"type": "float", "unit": "m"},
    "yaw": {"type": "float", "unit": "deg"},
}
FIELDS_V2 = {  # breaking: renamed and changed unit
    "x":       {"type": "float", "unit": "m"},
    "y":       {"type": "float", "unit": "m"},
    "yaw_rad": {"type": "float", "unit": "rad"},
}
FIELDS_V3 = {  # compatible: only adds fields that have defaults
    **FIELDS_V2,
    "frame_id": {"type": "string", "unit": None, "default": "map"},
    "std_xy":   {"type": "float", "unit": "m", "default": None},
}


def backward_problems(old, new):
    """Can a reader on `new` read data written with `old`?"""
    problems = []
    for name, spec in new.items():
        if name not in old:
            if "default" not in spec:
                problems.append(f"new field '{name}' has no default")
        elif (spec["type"], spec["unit"]) != (old[name]["type"], old[name]["unit"]):
            problems.append(f"field '{name}' changed type or unit")
    return problems


class Registry:
    def __init__(self):
        self.schemas = {}     # id -> fields
        self.upcasters = {}   # id -> function converting data of id to id + 1

    def register(self, fields, upcaster=None):
        new_id = len(self.schemas) + 1
        if new_id > 1:
            problems = backward_problems(self.schemas[new_id - 1], fields)
            if problems and upcaster is None:
                raise ValueError(f"rejected: {'; '.join(problems)}")
            if upcaster is not None:
                self.upcasters[new_id - 1] = upcaster
        self.schemas[new_id] = fields
        return new_id

    def upgrade(self, record, target_id):
        sid, data = record["schema_id"], dict(record["data"])
        if sid > target_id:
            raise ValueError(f"reader v{target_id} cannot read newer v{sid}")
        while sid < target_id:
            if sid in self.upcasters:
                data = self.upcasters[sid](data)          # explicit migration step
            else:                                          # compatible step
                nxt = self.schemas[sid + 1]
                data = {k: data.get(k, spec.get("default")) for k, spec in nxt.items()}
            sid += 1
        return data


def v1_to_v2(d):
    return {"x": d["x"], "y": d["y"], "yaw_rad": math.radians(d["yaw"])}


reg = Registry()
print("registered v", reg.register(FIELDS_V1))

try:
    reg.register(FIELDS_V2)                 # no upcaster supplied
except ValueError as e:
    print(e)

print("registered v", reg.register(FIELDS_V2, upcaster=v1_to_v2))
print("registered v", reg.register(FIELDS_V3))

old_record = {"schema_id": 1, "data": {"x": 1.0, "y": 2.0, "yaw": 90.0}}
upgraded = reg.upgrade(old_record, target_id=3)
print({k: (round(v, 4) if isinstance(v, float) else v) for k, v in upgraded.items()})

try:
    reg.upgrade({"schema_id": 3, "data": upgraded}, target_id=1)
except ValueError as e:
    print(e)
```

**Output**

```plaintext
registered v 1
rejected: new field 'yaw_rad' has no default
registered v 2
registered v 3
{'x': 1.0, 'y': 2.0, 'yaw_rad': 1.5708, 'frame_id': 'map', 'std_xy': None}
reader v1 cannot read newer v3
```

Design notes:

- The unit lives in the schema model here, which is why the `yaw` to `yaw_rad` change was detectable. Most IDLs do not carry units, so naming conventions and schema annotations must play this role.
- A failed registration does not consume an ID, because the schema is stored only after all checks pass.
- The old reader cannot read v3 data because the chain contains a breaking step. This is the expected outcome for a major version change.
- Production registries implement richer rule sets (nested types, unions, enums, aliases), so use a real implementation for those formats.

### Event Schema Evolution

Events are immutable facts, typically wrapped in an envelope carrying `event_id`, `type`, `schema_version`, source, timestamps, and a typed `payload`. Because stored events are never edited, the schema must evolve around them.

Rules:

1. **Never rewrite stored events** as part of a routine change. Prefer **upcasting on read**. If a physical rewrite is unavoidable, archive the originals.
2. **Add only optional payload fields** within a version. A change in meaning requires a new event type or a new `schema_version`.
3. **Upcasters are pure functions** with no clock reads or I/O, so replay is deterministic.
4. **Do not invent data.** When a new version needs information the old events never captured, use an explicit unknown (`null`) and document it.
5. **Keep every upcaster for as long as events exist**, and test each against stored fixtures.

**Example**

```python
UPCASTERS = {}  # (event_type, from_version) -> function(payload) -> payload


def upcaster(event_type, from_version):
    def register(fn):
        UPCASTERS[(event_type, from_version)] = fn
        return fn
    return register


@upcaster("task.state_changed", 1)
def _tsc_v1_to_v2(payload):
    # v1 recorded only the new state. v2 records the transition (from, to).
    rest = {k: v for k, v in payload.items() if k != "state"}
    return {"from": None, "to": payload["state"], **rest}   # 'from' was never captured


def upcast(event):
    ev = dict(event)
    while (ev["type"], ev["schema_version"]) in UPCASTERS:
        ev["payload"] = UPCASTERS[(ev["type"], ev["schema_version"])](ev["payload"])
        ev["schema_version"] += 1
    return ev


print(upcast({"type": "task.state_changed", "schema_version": 1,
              "payload": {"task_id": "pick-17", "state": "GRASPING"}}))
```

**Output**

```plaintext
{'type': 'task.state_changed', 'schema_version': 2, 'payload': {'from': None, 'to': 'GRASPING', 'task_id': 'pick-17'}}
```

The `from` field is `None` because the v1 event never recorded it, which is correct behavior for an upcaster. Downstream projections must treat that field as optional.

### Database and Storage Schema Migration

| Approach | Description | Notes |
| --- | --- | --- |
| **Versioned migration scripts** | Ordered, immutable scripts applied once, with the applied version recorded | Flyway, Liquibase, Alembic, Atlas |
| **Embedded version counter** | A version stored inside the database | SQLite `PRAGMA user_version` |
| **Expand/contract DDL** | Add nullable or defaulted columns first, backfill, then drop old columns later | Safest for zero-downtime changes |
| **Schema-on-read merge** | Read many file versions and merge columns | Parquet with `union_by_name`, Spark `mergeSchema` |
| **ID-tracked table formats** | Metadata tracks columns by ID | Iceberg-style renames without rewrites |

SQLite supports `ADD COLUMN` (a `NOT NULL` column needs a non-null default), `RENAME COLUMN` since version 3.25, and `DROP COLUMN` since version 3.35. Other changes (type changes, constraint changes) require the documented create-new-table, copy, drop, rename procedure.

**Example**

```python
import sqlite3

MIGRATIONS = [
    # version 1
    ["CREATE TABLE events (seq INTEGER PRIMARY KEY, t_ns INTEGER NOT NULL, "
     "type TEXT NOT NULL, payload TEXT NOT NULL)"],
    # version 2 (expand): add a defaulted column, no table rewrite needed
    ["ALTER TABLE events ADD COLUMN schema_version INTEGER NOT NULL DEFAULT 1"],
    # version 3: add a supporting index
    ["CREATE INDEX ix_events_type_time ON events (type, t_ns)"],
]


def migrate(db):
    current = db.execute("PRAGMA user_version").fetchone()[0]
    for target, statements in enumerate(MIGRATIONS, start=1):
        if target <= current:
            continue
        db.execute("BEGIN")
        try:
            for stmt in statements:
                db.execute(stmt)
            db.execute(f"PRAGMA user_version = {target}")
            db.execute("COMMIT")
        except Exception:
            db.execute("ROLLBACK")
            raise
    return db.execute("PRAGMA user_version").fetchone()[0]


db = sqlite3.connect(":memory:", isolation_level=None)  # manual transaction control
print("version after first run:", migrate(db))
print("version after second run:", migrate(db))
```

**Output**

```plaintext
version after first run: 3
version after second run: 3
```

Design notes:

- Each migration runs inside one transaction together with the version bump, so a power loss leaves either the old state or the new state, never a half-applied one.
- Migration scripts are **append-only**. Never edit a script that has shipped.
- Back up the database (or copy the file) before migrating on a robot, and define the rollback story. Many migrations are not reversible, so rollback often means restoring the backup.
- Time-series databases add their own constraints. Some enforce a single type per field within a measurement or shard, and some restrict altering compressed storage. Behavior varies by product and version, so check the vendor documentation.

### Configuration and Parameter Schemas

Configuration is the schema humans touch most, so it needs the strictest validation.

- **Validate at startup and fail fast.** Reject unknown keys in human-authored configuration (closed schema) and report the exact path of each error.
- **Carry a `schema_version`** and migrate old configs through explicit, tested functions instead of silently tolerating them.
- **Keep defaults in one place** (the schema or one defaults module), not scattered across code.
- **Record the effective configuration hash** in the run catalog so every recording can be tied to the settings that produced it.
- **Separate secrets** from configuration and keep them out of recordings.
- **Declare ranges and types for runtime parameters.** ROS 2 parameter descriptors support type, description, read-only flags, and integer or floating-point ranges, which lets the runtime reject invalid updates.
- **Use safe parsers.** Load YAML with a safe loader (for example `yaml.safe_load` in Python) and never evaluate configuration content as code.

**Example**

```yaml
# mission_config.yaml
schema_version: "1.2.0"
max_speed_mps: 1.2
safety_margin_m: 0.3
zones:
  - id: dock_a
    kind: charging
    polygon_map_m: [[0.0, 0.0], [2.0, 0.0], [2.0, 1.5], [0.0, 1.5]]
```

Changes to *limits* (speed, force, safety margins) deserve additional controls beyond schema validity: review, signing, and a record of who changed what and when.

### World Model and Domain Schema Governance

A **world model** is the system's structured, time-varying representation of itself and its environment (entities, attributes, relations, geometry, uncertainty). Its schema changes slowly but has large semantic consequences, because planners, behaviors, and learned models all depend on it.

**Example** (illustrative notation, not a specific tool's syntax)

```yaml
entity_type: TrackedObject
schema_version: 3
attributes:
  object_id:            {type: string, format: ulid, required: true, immutable: true}
  class_label:          {type: enum, vocabulary: "taxonomy/v7", required: true}
  pose_map:             {type: Pose3D, frame: map, unit: "m, unit quaternion (x,y,z,w)", required: true}
  pose_covariance:      {type: "float64[36]", layout: row-major, required: false}
  first_seen_ns:        {type: int64, unit: ns, clock: utc}
  last_seen_ns:         {type: int64, unit: ns, clock: utc}
  existence_confidence: {type: float64, range: [0.0, 1.0]}
```

Governance concerns specific to world models:

| Concern | Guideline |
| --- | --- |
| **Stable identity** | Entity IDs must survive schema and software upgrades. Never derive an ID from a label or array position. |
| **Taxonomy versions** | Class vocabularies are schemas. Version them (`taxonomy/v7`) and store the version with every label and dataset. |
| **Label migrations** | A mapping from old to new labels is a function. Renames and merges are invertible only in limited cases, and a **split** (for example `person` into `adult` and `child`) cannot be inferred for old data. Keep the original labels. |
| **Artifacts** | Maps, calibrations, and models are versioned artifacts identified by content hash and recorded with each run. |
| **Uncertainty fields** | Estimates should carry stamps, frames, and covariance or confidence. Changing an estimator's semantics changes the meaning of those fields, so treat it as a schema change. |
| **Historical queries** | Store the schema version in effect with each record so that history can be reinterpreted correctly. Systems that keep both *when a fact was true* and *when it was recorded* (bitemporal storage) need the schema version on both axes. |
| **Dataset reproducibility** | A dataset manifest should pin the schema versions, taxonomy, sensor calibration, and software build used to produce it. |

### Semantic Validation

Structural validation (types, required fields) is necessary but insufficient. Add **semantic validation** at trust boundaries: ingest gateways, operator inputs, network receivers, and file loaders.

| Check | Condition |
| --- | --- |
| **Finite values** | No unexpected `NaN` or $\pm\infty$ (unless documented as "unknown") |
| **Range** | $x_{min} \le x \le x_{max}$ |
| **Unit quaternion** | $\left\lvert\, \lVert q \rVert_2 - 1 \,\right\rvert \le \epsilon_q$ |
| **Covariance** | Symmetric ($\Sigma = \Sigma^{\top}$) and positive semi-definite ($\lambda_{\min}(\Sigma) \ge -\epsilon$) |
| **Timestamp sanity** | $t_{evt} \le t_{ingest} + \delta_{skew}$ and not older than a retention bound |
| **Monotonic sequence** | Per-source sequence numbers increase without unexplained gaps |
| **Referential integrity** | Referenced IDs and frames exist |
| **Enum membership** | Values are known, or explicitly routed to an "unknown" handler |

The tolerances $\epsilon_q$, $\epsilon$, and $\delta_{skew}$ are design parameters that depend on sensor quality and precision requirements.

Where to validate:

- **At boundaries, thoroughly.** Parse into trusted internal types once, so downstream code does not re-check.
- **In control loops, minimally.** Use cheap, bounded checks (finite, range) that cannot allocate or block, and escalate to a fault state on failure.

### Version Negotiation and Fail-Safe Behavior

When two components must agree on an interface, an explicit handshake is safer than assuming compatibility.

```mermaid
sequenceDiagram
    participant A as Node A
    participant B as Node B
    A->>B: hello(interface, schema_hash, supported_versions, capabilities)
    B-->>A: accept(version) or reject(reason)
    alt accepted
        A->>B: messages at negotiated version
    else rejected
        A->>A: enter safe state, raise fault event
    end
```

Practices:

- **Fail closed.** On unrecognized or mismatched versions for motion-related or safety-related interfaces, refuse to operate, hold a safe state, and emit a fault event, instead of guessing.
- **Negotiate the highest mutually supported version**, and log the result.
- **Advertise capabilities** rather than inferring them from version numbers.
- **Surface mismatches loudly.** Publish interface hashes in diagnostics so operators see the mismatch before it causes behavior problems.
- **Version external APIs explicitly** (`/v1/`, `/v2/`) and support old versions through the documented deprecation window.

### Governance and Lifecycle

Every schema moves through a lifecycle. Old definitions are never deleted, because data written under them still exists.

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Active: review, CI pass, publish
    Active --> Active: compatible revision (minor or patch)
    Active --> Deprecated: successor published
    Deprecated --> Sunset: no producers remain
    Sunset --> Archived: retention window elapsed
    Archived --> [*]
```

| State | Meaning | Obligations |
| --- | --- | --- |
| **Draft** | Under design, not yet used in production | Free to change |
| **Active** | In production use | Changes must pass compatibility checks |
| **Deprecated** | Superseded, still produced or consumed | Announce, dual-support for $T_{dual}$, warn in logs |
| **Sunset** | No producers remain | Readers kept for existing data |
| **Archived** | Definition retained read-only | Needed to decode historical data and recordings |

**Governance checklist**

1. **Ownership.** Every schema has a named owner or team (for example via code-owner rules), and changes require owner review.
2. **Linting.** Enforce naming, mandatory documentation, unit suffixes, enum zero values, and forbidden constructs.
3. **Automated diff.** Every pull request shows a human-readable schema diff and the compatibility verdict.
4. **Changelog.** Each version records what changed, why, and what migration is required.
5. **Contracts beyond types.** Document rate, latency expectations, QoS, ordering, and semantics of absence, since a type alone does not define behavior.
6. **Consumer-driven contract tests.** Consumers publish the subset of fields they rely on, and producers verify they still satisfy them.
7. **Generated documentation** from the schema source, kept in sync by CI.

### Testing and CI

| Test | Purpose |
| --- | --- |
| **Breaking-change detection** | Compare each change to the last released schema with a tool (for example `buf breaking` for Protobuf, registry compatibility APIs for Avro) |
| **Golden fixtures** | Keep serialized bytes for every released version and verify the current reader decodes each one |
| **Round-trip tests** | `decode(encode(x)) == x` for representative and boundary values, ideally with property-based testing |
| **Cross-version matrix** | Test writers × readers across the supported version window, which is $n^2$ combinations for $n$ versions (reduced when transitive compatibility is guaranteed) |
| **Upcaster tests** | Each upcaster is tested with fixtures for every historical version, and its output is validated against the target schema |
| **Archive replay** | Periodically decode a sample of old recordings with current tooling |
| **Fuzzing** | Feed malformed and truncated buffers to decoders to confirm they fail safely |
| **Semantic validation tests** | Known quaternions, unit conversions, and frame transforms |
| **Migration rehearsal** | Apply database migrations to a copy of production-shaped data, including interrupted-migration scenarios |

**Example**

```python
import pathlib
import pytest

FIXTURES = sorted(pathlib.Path("tests/golden/pose").glob("v*.bin"))


@pytest.mark.parametrize("path", FIXTURES, ids=lambda p: p.stem)
def test_current_reader_decodes_every_released_version(path):
    msg = decode_pose(path.read_bytes())    # decode_pose: the project's current decoder
    assert abs(msg.yaw_rad) <= 3.1416       # semantic check, not only structural
```

```yaml
name: schema-checks
on: [pull_request]
jobs:
  schemas:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      # Install a pinned version of buf with your preferred method.
      - run: buf lint
      - run: buf breaking --against '.git#branch=origin/main'
      - run: pytest tests/golden -q
```

### Performance Considerations

| Format | Size Characteristics | Access Characteristics | Notes |
| --- | --- | --- | --- |
| **CDR (ROS 2)** | Compact, alignment padding | Fast to serialize | No evolution support |
| **Protobuf** | Compact (varints, tag overhead) | Parse step required | Strong evolution |
| **FlatBuffers / Cap'n Proto** | Larger (offsets, alignment) | Zero-copy field access | Good for large payloads and shared memory |
| **Avro** | Very compact (no tags) | Resolution step per writer/reader pair | Needs the writer schema |
| **JSON** | Largest | Slowest to parse | Human-readable |

[Inference] Relative speed and size depend heavily on message shape, library, and language, so benchmark with your own messages before choosing a format for high-rate streams.

General guidance:

- **Resolve once, cache.** Compute the writer-to-reader resolution plan per schema pair, never per message.
- **Carry identity once per stream or file** instead of repeating schemas in each record.
- **Avoid per-message version fields on high-rate streams.** Use channel or file metadata.
- **Keep large payloads out of evolving envelopes.** Reference bulk data (images, point clouds) by handle or store it in a format designed for it.
- **Allocation-free decoding matters in real-time loops.** Prefer fixed or bounded types, and do heavier validation outside the control path.
- **Registry lookups must never be on the hot path.** Cache locally and bundle schemas.

### Security and Safety

**Security**

- Treat all deserialization of external data as untrusted input. Enforce maximum sizes, nesting depth, and element counts, and use decoders designed for hostile input.
- Never use formats that can execute code on load (for example Python `pickle` for data exchange).
- Protect the registry and release bundles with authentication, signing, and audit logs. A tampered schema can cause a reader to misinterpret every record.
- Sign or checksum archived recordings and schema bundles so integrity can be verified years later.
- Treat camera, audio, and location schemas as personal-data schemas, and record retention and redaction rules in their metadata.

**Safety**

- Interfaces that influence motion, force, or safety state deserve the strictest versioning: final (non-extensible) types where possible, explicit handshakes, and fail-closed behavior on mismatch.
- Safety functions should not depend on a registry, a schema negotiation service, or any non-safety-rated component being reachable at runtime.
- Applicable functional-safety standards depend on robot type and jurisdiction, so consult them when classifying interfaces.

### Anti-Patterns

| Anti-Pattern | Problem | Remedy |
| --- | --- | --- |
| **Editing a released schema in place** | Breaks stored data and deployed readers | Add new versions, never mutate |
| **Reusing a field number or name** | Old data decodes as the wrong field | `reserved` retired identifiers |
| **Reinterpreting an existing field** | Silent semantic break | New field name, major bump |
| **Missing units and frames** | Mismatches no tool can catch | Unit-suffixed names, `frame_id` |
| **Float64 epoch timestamps** | Loss of nanosecond precision | `int64` nanoseconds |
| **Closed enums with no unknown handling** | Crash on new values | `UNKNOWN = 0`, default branches |
| **Required-by-default fields** | Every new field becomes breaking | Optional with documented defaults |
| **No schema stored with data** | Unreadable archives | Self-describing containers, retained schemas |
| **Registry required at runtime on the robot** | Fails offline | Bundle schemas, cache |
| **Version number as the only identity** | Two different schemas can share a label | Pair semantic version with content hash |
| **Compatibility checks only against the previous version** | A skipped release breaks old data | Transitive checks across the support window |
| **Silent best-effort decoding on mismatch** | Wrong data is used as if valid | Fail closed, emit diagnostics |
| **Deleting old schemas or upcasters** | Historical data becomes unreadable | Archive permanently |
| **Mixing taxonomy versions in one dataset** | Corrupts training and evaluation | Pin taxonomy version in the dataset manifest |
| **Hand-edited migrations on production** | Irreproducible state | Versioned, tested migration scripts |

### Design Checklist

1. Inventory the schema layers (wire, recording, event, storage, API, config, world model, dataset) and name an owner for each.
2. Design for evolution from the start: units, frames, stable IDs, unknown-capable enums, explicit optionality, bounded collections.
3. Choose formats whose evolution model fits each layer, and avoid formats without field identity for long-lived data.
4. Define the compatibility mode (backward, forward, full, transitive) per interface and derive the rollout order from it.
5. Give every schema an immutable identity (hash plus semantic version) and carry it per stream, file, or record as appropriate.
6. Make recordings self-describing, bundle schemas into releases, and publish a release manifest per build.
7. Automate breaking-change detection, linting, golden-fixture tests, and cross-version tests in CI.
8. Plan every breaking change as expand, migrate, contract, with a dual-support period of at least $T_{rollout} + T_{lag}$.
9. Keep upcasters and old schema definitions for as long as data exists.
10. Validate semantics at trust boundaries, fail closed on version mismatch, and keep safety functions independent of schema infrastructure.

**Conclusion**

Data schemas and versioning give robotic systems a stable vocabulary that survives software releases, heterogeneous fleets, and years-old recordings. The core principles are consistent across technologies. Treat released schemas as immutable. Make structure and semantics explicit through units, frames, and documented meaning. Choose compatibility directions deliberately and let them dictate rollout order. Give every schema a durable identity, and make data self-describing. Migrate through compatible steps with preserved originals, and fail closed when versions cannot be reconciled. Format-specific behaviors described here (Protobuf, Avro, JSON Schema, ROS 2 type hashes, MCAP encodings, `buf`, SQLite, Iceberg, and registry defaults) change across releases, so verify them against the documentation of the versions you deploy.

**Related Topics**

- ROS 2 interface design, REP 103 conventions, and REP 2011 type descriptions and hashes
- Protobuf, FlatBuffers, Cap'n Proto, and Avro encoding internals
- DDS-XTypes extensibility kinds and type discovery
- MCAP schema encodings and self-describing recordings
- Schema registries: subjects, compatibility policies, and offline distribution
- Event sourcing: upcasters, snapshots, and projections
- Table formats and lakehouse schema evolution (Iceberg, Delta Lake, Parquet)
- Database migration tooling and zero-downtime change patterns
- Bitemporal modeling and schema versions in historical queries
- Ontologies, taxonomies, and label-map management for ML datasets
- Consumer-driven contract testing and API versioning for fleet services
- Release engineering for fleets: canary rollouts, version windows, and compatibility matrices
- Functional safety and fail-safe interface design for robot software
- Time representation, clock domains, and numeric precision in interfaces