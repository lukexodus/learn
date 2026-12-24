## Schema Registries and Data Models


### Overview

A **data model** defines the structure, meaning, and constraints of the information that systems exchange or store: entities, attributes, relationships, datatypes, units, and cardinalities. A **schema** is the machine-readable encoding of a data model in a specific notation (for example, Avro, Protobuf, JSON Schema, OMG IDL, XSD, or an OPC UA NodeSet). A **schema registry** is a versioned, access-controlled service that stores schemas, assigns them stable identifiers, enforces compatibility rules as they evolve, and lets producers and consumers resolve the exact schema that describes a given payload.

In robotics and automation architectures, many independently released components exchange data: robot controllers, fleet managers, MES/ERP systems, PLCs, edge gateways, cloud analytics, and digital twins. Their release cycles differ (a robot in the field may run firmware that is years old), so the data contracts between them must be explicit, versioned, and checked automatically. Schema registries and disciplined data modeling provide that mechanism.

**Key Points**

- A schema describes *structure*; a data model also captures *semantics* (units, frames, timestamps, valid ranges). Both are needed for interoperability.
- A registry decouples the *definition* of a schema from the *payload*: messages carry a compact schema reference (ID or fingerprint) rather than the full schema.
- Compatibility modes (backward, forward, full, and transitive variants) turn "don't break consumers" from a convention into an enforced rule.
- Registry behavior, REST endpoints, and compatibility semantics differ across products and versions; verify against the documentation of the product in use.
- Robots with intermittent connectivity need locally cached or bundled schemas, since a registry lookup cannot sit in a hard real-time or offline path.

### Data Modeling Layers

| Level | Purpose | Typical Artifacts |
| --- | --- | --- |
| Conceptual | Business and domain concepts and relationships, independent of technology | Glossaries, entity-relationship diagrams, ontologies |
| Logical | Entities, attributes, keys, constraints, independent of a specific serialization | UML class models, canonical data models, AAS submodel templates |
| Physical | Concrete schema for a format or storage engine | Avro, Protobuf, JSON Schema, IDL, SQL DDL, OPC UA NodeSet |

#### Canonical Model vs Per-Interface Models

- **Canonical data model**: one shared logical model that all systems map to. It reduces the number of mappings from $O(n^2)$ (point-to-point) to $O(n)$ (each system to the canonical model), but it creates a governance bottleneck and can force lowest-common-denominator semantics.
- **Bounded contexts** (domain-driven design): each domain owns its model, and translation happens at explicit boundaries through *anti-corruption layers* or mapping services.
- A common compromise: a small canonical core (identifiers, timestamps, units, frames, quantities, events) shared everywhere, with domain-specific extension schemas.

#### Modeling Conventions That Prevent Integration Defects

| Concern | Recommended Convention |
| --- | --- |
| Units | SI units in the schema, documented per field; or explicit unit metadata (for example, QUDT identifiers) |
| Time | Explicit timebase (UTC, TAI, or monotonic), explicit resolution (ms, µs, ns), and timezone-free instants |
| Identifiers | Stable, globally unique IDs (UUID or namespaced IRIs); never reuse retired IDs |
| Reference frames | A `frame_id` or equivalent for every pose or vector quantity |
| Nullability | Represent "unknown" explicitly (nullable or optional) rather than with sentinel values such as -1 |
| Enumerations | Include an explicit `UNKNOWN` or default symbol so older readers survive new values |
| Quality and provenance | Include source, quality code, and confidence where data may be stale or estimated |
| Naming | One naming convention (for example, `snake_case`), documented abbreviations |

### Schema Languages and Serialization Formats

| Format | Schema Language | Schema Carried in Payload? | Evolution Mechanism | Typical Use |
| --- | --- | --- | --- | --- |
| JSON | JSON Schema | No | Optional properties, open or closed content models | REST APIs, configuration, task requests |
| Apache Avro | Avro schema (JSON) | Schema ID or fingerprint (registry), or full schema in container files | Writer/reader schema resolution, defaults, aliases | Kafka telemetry, data lakes |
| Protocol Buffers | `.proto` | No | Field numbers, `reserved`, optional fields | gRPC, Sparkplug B payloads, telemetry |
| FlatBuffers / Cap'n Proto | `.fbs` / `.capnp` | No | Append-only field IDs | Low-latency, zero-copy access |
| OMG IDL with CDR (DDS, ROS 2) | IDL 4.x (ROS 2 `.msg` generates IDL) | Type information in discovery (DDS-XTypes), version-dependent | Extensibility kinds (final, appendable, mutable) | Real-time pub/sub |
| CBOR | CDDL | No | CDDL choices, optional keys | Constrained devices |
| XML | XSD | No | Optional elements, namespaces | Legacy enterprise, AutomationML (CAEX) |
| OPC UA | NodeSet2 XML, DataTypeDefinition attributes | Servers expose type definitions at runtime | Namespace and model versioning | Machine-to-system integration |

#### Self-Describing Mechanisms Without a Registry

Some ecosystems embed or serve schema information natively:

- **OPC UA** servers expose type metadata (such as `DataTypeDefinition`) in the address space, so clients can browse and decode structures dynamically. OPC UA PubSub uses dataset metadata messages for similar purposes.
- **MQTT Sparkplug B** publishes birth certificates (NBIRTH, DBIRTH) listing metrics, datatypes, and aliases, acting as in-band schema announcements over a Protobuf payload.
- **DDS-XTypes** supports type discovery and assignability checking between publishers and subscribers.
- **ROS 2** distributes type descriptions and type hashes in newer distributions so that mismatched message definitions can be detected at discovery time. Details and availability are distribution-dependent. [Unverified for specific distributions]

A schema registry complements these mechanisms where messages traverse brokers, data lakes, and long-term storage in which type negotiation at connection time is not available.

### Schema Registry Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 520" width="780" height="520" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Schema Registry Reference Architecture (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Schema Registry Reference Architecture (svg_diagram)</text>
<rect x="40" y="45" width="700" height="75" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="390" y="68" text-anchor="middle" font-weight="bold">Producers</text>
<text x="390" y="92" text-anchor="middle">Robot controllers | Edge gateways | PLC bridges | Fleet managers</text>
<text x="390" y="110" text-anchor="middle">Serialize with schema ID or fingerprint</text>
<rect x="40" y="135" width="700" height="95" fill="#eaf7ec" stroke="#2f855a" />
<text x="390" y="158" text-anchor="middle" font-weight="bold">Schema Registry Service</text>
<text x="390" y="182" text-anchor="middle">Subjects and versions | Global schema IDs | Compatibility checker</text>
<text x="390" y="204" text-anchor="middle">REST API | Access control | Audit log | Metadata and tags</text>
<rect x="40" y="245" width="700" height="75" fill="#fff6e5" stroke="#c05621" />
<text x="390" y="268" text-anchor="middle" font-weight="bold">Transport and Storage</text>
<text x="390" y="292" text-anchor="middle">Kafka / MQTT / AMQP / DDS bridges | Object store | Time-series DB | Data lake</text>
<text x="390" y="310" text-anchor="middle">Payload = [schema reference][encoded data]</text>
<rect x="40" y="335" width="700" height="75" fill="#fdecec" stroke="#c53030" />
<text x="390" y="358" text-anchor="middle" font-weight="bold">Consumers</text>
<text x="390" y="382" text-anchor="middle">Analytics | Digital twin | MES / ERP | Dashboards | ML pipelines</text>
<text x="390" y="400" text-anchor="middle">Resolve schema by ID, cache locally, decode</text>
<rect x="40" y="425" width="700" height="75" fill="#f3f0fa" stroke="#6b46c1" />
<text x="390" y="448" text-anchor="middle" font-weight="bold">Governance and CI/CD</text>
<text x="390" y="472" text-anchor="middle">Schema repository (Git) | Lint and breaking-change checks | Contract tests</text>
<text x="390" y="490" text-anchor="middle">Promotion: dev, staging, production registries</text>
</svg>

#### Core Concepts

| Concept | Description |
| --- | --- |
| Schema | The definition text (for example, an Avro record definition) |
| Subject | A named scope under which schema versions evolve (for example, `telemetry.robot-state-value`) |
| Version | A sequential version number of a schema within a subject |
| Schema ID | A global identifier for a registered schema, embedded in payloads |
| Compatibility level | The rule applied when a new version is registered under a subject |
| Reference | A dependency from one schema on another (for example, a shared `Pose` type) |
| Normalization / fingerprint | Canonical form used to detect semantically identical schemas |

#### Producer and Consumer Interaction

```mermaid
sequenceDiagram
    participant P as Producer
    participant R as Schema Registry
    participant B as Broker or Storage
    participant C as Consumer
    P->>R: Register schema (subject, schema text)
    R->>R: Check compatibility vs prior versions
    R-->>P: Schema ID (or rejection)
    P->>P: Serialize record with schema ID prefix
    P->>B: Publish [ID][payload]
    B-->>C: Deliver [ID][payload]
    C->>C: Look up ID in local cache
    C->>R: Fetch schema by ID (cache miss only)
    R-->>C: Schema text
    C->>C: Deserialize using writer schema and reader schema
```

#### Wire Formats

A payload must identify its schema compactly. Two widely used framings:

- **Confluent-style framing**: 1 magic byte (`0x00`) + 4-byte big-endian schema ID + serialized payload.
- **Avro single-object encoding**: 2-byte marker (`0xC3 0x01`) + 8-byte CRC-64-AVRO fingerprint of the schema's Parsing Canonical Form + payload. The consumer resolves the fingerprint to a schema through a registry or local store.

Framing overhead fraction for payload size $p$ bytes and header size $h$ bytes:

$$\rho = \frac{h}{h+p}$$

For a 5-byte header and a 60-byte telemetry record, $\rho = 5/65 \approx 7.7\%$. At high message rates or on constrained links, this overhead and the encoding density of the chosen format matter more than the registry itself.

#### Subject Naming Strategies

| Strategy | Subject Derived From | Effect |
| --- | --- | --- |
| Topic name | Topic name plus `-key` or `-value` | One schema evolution line per topic; mixed record types per topic are not allowed |
| Record name | Fully qualified record name | Same schema evolves consistently across topics; supports multiple event types per topic |
| Topic and record name | Both | Per-topic evolution of each record type |

Choose based on whether event types are modeled as separate topics or multiplexed on a single topic (for example, `RobotStateChanged` and `TaskAssigned` on one ordered topic to preserve cross-event ordering).

#### Registry Products and Ecosystem

| Product | Notes |
| --- | --- |
| Confluent Schema Registry | Avro, Protobuf, JSON Schema; REST API; de facto reference for Kafka ecosystems |
| Apicurio Registry | Open source; supports Avro, Protobuf, JSON Schema, OpenAPI, AsyncAPI and others; provides a Confluent-compatible API mode |
| Karapace | Open-source, Confluent-API-compatible registry |
| AWS Glue Schema Registry | Integrated with AWS streaming and analytics services |
| Azure Schema Registry (Event Hubs) | Integrated with Azure messaging |
| Buf Schema Registry | Protobuf-focused module registry with breaking-change detection |

Feature sets, licensing, and API compatibility change over time; confirm current capabilities before selecting a product. [Unverified]

### Compatibility Semantics

Let $S_n$ denote the schema at version $n$, and let $\mathrm{dec}(d;\,W \to R)$ denote decoding bytes $d$ written with writer schema $W$ using reader schema $R$.

| Mode | Guarantee | Typical Upgrade Order |
| --- | --- | --- |
| BACKWARD | Consumers using $S_{n+1}$ can read data written with $S_n$ | Upgrade consumers first |
| FORWARD | Consumers using $S_n$ can read data written with $S_{n+1}$ | Upgrade producers first |
| FULL | Both BACKWARD and FORWARD with the immediately previous version | Any order |
| BACKWARD_TRANSITIVE | $S_{n+1}$ reads data from *all* earlier versions | Required when old data persists (data lakes, replay) |
| FORWARD_TRANSITIVE | All earlier schemas read data from $S_{n+1}$ | Required when old consumers persist (field robots) |
| FULL_TRANSITIVE | Both, against all versions | Strictest |
| NONE | No check | Development only |

Formally, BACKWARD_TRANSITIVE requires:

$$\forall\, k < n+1:\; \forall d \in L(S_k):\; \mathrm{dec}(d;\,S_k \to S_{n+1}) \text{ is defined}$$

where $L(S_k)$ is the set of byte strings producible under schema $S_k$.

**Selection guidance for robotics deployments**

- Long-lived fleets with infrequent firmware updates imply old *producers* and old *consumers* coexist for extended periods: prefer FULL_TRANSITIVE for shared telemetry and command schemas.
- Event-sourced stores and data lakes that replay history from the beginning require BACKWARD_TRANSITIVE at minimum.
- Safety-relevant command schemas deserve the strictest mode plus explicit versioned topics.

#### Avro Evolution Rules (Writer/Reader Resolution)

| Change | BACKWARD | FORWARD | Notes |
| --- | --- | --- | --- |
| Add field with default | Yes | Yes | Safest change |
| Add field without default | No | Yes | New reader cannot fill missing field from old data |
| Remove field that has a default | Yes | Yes |  |
| Remove field without default | Yes | No | Old reader expects the field |
| Rename field | No | No | Use `aliases` on the reader side to bridge, which supports backward reading |
| Widen numeric type (int to long, float to double) | Yes | No | Type promotion works reader-wider |
| Add enum symbol | Yes | No | Old reader fails on unknown symbol unless the enum declares a default symbol |
| Remove enum symbol | No | Yes | Old data may contain the removed symbol |
| Add member to union | Yes | No |  |

#### Protobuf Evolution Rules

- Never change or reuse a field number. When removing a field, add its number and name to `reserved`.
- Adding a new field with a fresh number is compatible in both directions; unknown fields are preserved or ignored by older readers (behavior varies slightly across language runtimes and versions).
- Changing a field's type is safe only within wire-compatible groups (for example, among certain varint-encoded integer types) and carries semantic risk; treat as breaking by default.
- Avoid `required` (proto2); it prevents safe removal.
- Enums should start with a zero-valued `UNSPECIFIED` symbol so default values are explicit.

#### JSON Schema Evolution

JSON Schema compatibility depends on whether the content model is open or closed:

- With `additionalProperties: false` (or `unevaluatedProperties: false`), adding a property is a *forward-incompatible* change, because old validators reject payloads with the new property.
- With open content models, adding optional properties is generally compatible in both directions, but tightening constraints (smaller `maximum`, new `required`, narrower `enum`) is breaking for producers or consumers depending on direction.
- Because JSON Schema constraints are expressive (`oneOf`, `if/then/else`, patterns), automated compatibility checking is inherently approximate. Registries implement documented subsets of rules. [Unverified for specific products]

### Worked Examples

#### Example 1: Avro Schema for Robot State

```json
{
  "type": "record",
  "name": "RobotState",
  "namespace": "com.example.robotics",
  "doc": "Periodic robot state. Poses are in the map frame, SI units.",
  "fields": [
    {"name": "robot_id", "type": "string", "doc": "Globally unique robot identifier"},
    {"name": "x_m", "type": "double", "doc": "X position, meters"},
    {"name": "y_m", "type": "double", "doc": "Y position, meters"},
    {"name": "yaw_rad", "type": "double", "doc": "Heading, radians"},
    {"name": "battery_soc", "type": "double", "doc": "State of charge, 0.0 to 1.0"},
    {"name": "timestamp_us", "type": "long", "doc": "UTC microseconds since Unix epoch"}
  ]
}
```

**Version 2** adds an operating mode and an optional payload mass, both with defaults:

```json
{
  "type": "record",
  "name": "RobotState",
  "namespace": "com.example.robotics",
  "fields": [
    {"name": "robot_id", "type": "string"},
    {"name": "x_m", "type": "double"},
    {"name": "y_m", "type": "double"},
    {"name": "yaw_rad", "type": "double"},
    {"name": "battery_soc", "type": "double"},
    {"name": "timestamp_us", "type": "long"},
    {"name": "mode",
     "type": {"type": "enum", "name": "Mode",
              "symbols": ["UNKNOWN", "IDLE", "MOVING", "CHARGING", "FAULT"],
              "default": "UNKNOWN"},
     "default": "UNKNOWN"},
    {"name": "payload_kg", "type": ["null", "double"], "default": null}
  ]
}
```

#### Example 2: Registering and Checking Compatibility (REST)

```bash
# Set the compatibility level for the subject
curl -X PUT -H "Content-Type: application/vnd.schemaregistry.v1+json" \
  --data '{"compatibility": "FULL_TRANSITIVE"}' \
  http://registry.example.com:8081/config/telemetry.robot-state-value

# Test the candidate schema against the latest registered version
curl -X POST -H "Content-Type: application/vnd.schemaregistry.v1+json" \
  --data '{"schema": "{\"type\":\"record\",\"name\":\"RobotState\",...}"}' \
  http://registry.example.com:8081/compatibility/subjects/telemetry.robot-state-value/versions/latest

# Register the schema
curl -X POST -H "Content-Type: application/vnd.schemaregistry.v1+json" \
  --data '{"schema": "{\"type\":\"record\",\"name\":\"RobotState\",...}"}' \
  http://registry.example.com:8081/subjects/telemetry.robot-state-value/versions

# Retrieve by global ID
curl http://registry.example.com:8081/schemas/ids/1
```

**Output** (typical shapes; exact fields vary by registry product and version):



```
{"is_compatible":true}
{"id":2}
{"schema":"{\"type\":\"record\",\"name\":\"RobotState\",...}"}
```

#### Example 3: Producer with a Registry-Aware Serializer (Python)

```python
from confluent_kafka import Producer
from confluent_kafka.schema_registry import SchemaRegistryClient
from confluent_kafka.schema_registry.avro import AvroSerializer
from confluent_kafka.serialization import SerializationContext, MessageField

sr = SchemaRegistryClient({"url": "http://registry.example.com:8081"})

with open("robot_state_v2.avsc") as f:
    schema_str = f.read()

serializer = AvroSerializer(
    sr,
    schema_str,
    conf={
        "auto.register.schemas": False,  # production: register through CI, not at runtime
        "use.latest.version": True,
    },
)

producer = Producer({"bootstrap.servers": "broker.example.com:9092"})
topic = "telemetry.robot-state"

record = {
    "robot_id": "amr07", "x_m": 12.4, "y_m": 3.1, "yaw_rad": 1.57,
    "battery_soc": 0.82, "timestamp_us": 1790000000000000,
    "mode": "MOVING", "payload_kg": 120.0,
}

producer.produce(
    topic=topic,
    key="amr07",
    value=serializer(record, SerializationContext(topic, MessageField.VALUE)),
)
producer.flush()
```

Disabling runtime auto-registration prevents a misconfigured robot or service from silently publishing a new schema version outside the review process.

#### Example 4: Demonstrating Writer/Reader Resolution

```python
import io
from fastavro import parse_schema, schemaless_writer, schemaless_reader

v1 = parse_schema({
    "type": "record", "name": "RobotState", "namespace": "com.example.robotics",
    "fields": [
        {"name": "robot_id", "type": "string"},
        {"name": "x_m", "type": "double"},
        {"name": "y_m", "type": "double"},
        {"name": "battery_soc", "type": "double"},
    ],
})

v2 = parse_schema({
    "type": "record", "name": "RobotState", "namespace": "com.example.robotics",
    "fields": [
        {"name": "robot_id", "type": "string"},
        {"name": "x_m", "type": "double"},
        {"name": "y_m", "type": "double"},
        {"name": "battery_soc", "type": "double"},
        {"name": "mode", "type": {"type": "enum", "name": "Mode",
                                  "symbols": ["UNKNOWN", "IDLE", "MOVING"],
                                  "default": "UNKNOWN"},
         "default": "UNKNOWN"},
        {"name": "payload_kg", "type": ["null", "double"], "default": None},
    ],
})

old_message = {"robot_id": "amr07", "x_m": 1.0, "y_m": 2.0, "battery_soc": 0.9}

buf = io.BytesIO()
schemaless_writer(buf, v1, old_message)   # written by an old producer
buf.seek(0)

# New consumer reads old data: BACKWARD compatibility
print(schemaless_reader(buf, v1, v2))

# Old consumer reads new data: FORWARD compatibility (extra fields ignored)
new_message = {**old_message, "mode": "MOVING", "payload_kg": 120.0}
buf2 = io.BytesIO()
schemaless_writer(buf2, v2, new_message)
buf2.seek(0)
print(schemaless_reader(buf2, v2, v1))
```

**Output** (library formatting may differ slightly):



```
{'robot_id': 'amr07', 'x_m': 1.0, 'y_m': 2.0, 'battery_soc': 0.9, 'mode': 'UNKNOWN', 'payload_kg': None}
{'robot_id': 'amr07', 'x_m': 1.0, 'y_m': 2.0, 'battery_soc': 0.9}
```

#### Example 5: Protobuf Schema with Safe Evolution

```protobuf
syntax = "proto3";
package robotics.v1;

message TaskCommand {
  reserved 3, 5;
  reserved "legacy_priority", "old_zone";

  string task_id = 1;
  string robot_id = 2;
  // field 3 retired
  Priority priority = 4;
  // field 5 retired
  optional double deadline_unix_s = 6;
  repeated string waypoint_ids = 7;
}

enum Priority {
  PRIORITY_UNSPECIFIED = 0;
  PRIORITY_LOW = 1;
  PRIORITY_NORMAL = 2;
  PRIORITY_HIGH = 3;
}
```

```bash
# Detect breaking changes against the main branch in CI
buf lint
buf breaking --against '.git#branch=main'
```

#### Example 6: JSON Schema for a Task Request

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://schemas.example.com/robotics/task-request/1.2.0",
  "title": "TaskRequest",
  "type": "object",
  "required": ["task_id", "category", "requested_at"],
  "properties": {
    "task_id": {"type": "string", "format": "uuid"},
    "category": {"enum": ["patrol", "delivery", "clean", "UNKNOWN"]},
    "requested_at": {"type": "string", "format": "date-time"},
    "priority": {"type": "integer", "minimum": 0, "maximum": 9, "default": 5},
    "places": {"type": "array", "items": {"type": "string"}, "minItems": 1}
  },
  "additionalProperties": true
}
```

Open content (`additionalProperties: true`) lets old validators tolerate additive evolution; the trade-off is weaker detection of typos in field names.

#### Example 7: Envelope with CloudEvents Attributes

```json
{
  "specversion": "1.0",
  "id": "b7a3c2d1-6a0e-4a39-9d4e-0f0b2a9c1e11",
  "source": "urn:site:plant1:fleet:a:amr07",
  "type": "com.example.robotics.robot-state.v2",
  "time": "2026-10-06T08:15:00Z",
  "datacontenttype": "application/avro",
  "dataschema": "https://registry.example.com/subjects/telemetry.robot-state-value/versions/2",
  "data_base64": "AAAAAAI..."
}
```

An envelope standardizes routing and provenance attributes (`type`, `source`, `time`, `dataschema`) independently of the payload schema, which simplifies gateways and event routers.

### Schema Evolution Strategies

| Strategy | Description | Use When |
| --- | --- | --- |
| Additive-only evolution | Add optional fields with defaults; never remove or retype | Default policy for shared contracts |
| Expand and contract | Add the new field, migrate all producers and consumers, then remove the old field in a later release | A breaking change is unavoidable |
| Versioned topics or endpoints | Publish `robot-state.v1` and `robot-state.v2` in parallel and retire v1 later | Semantic changes that cannot be expressed compatibly |
| Upcasting | A translation stage converts old versions to the latest version before processing | Event-sourced systems and replay |
| Tolerant reader | Consumers ignore unknown fields and handle unknown enum values gracefully | Always, as a defensive baseline |
| Deprecation policy | Mark fields deprecated, announce a sunset date, monitor usage, then remove | Governance for shared domains |

**Semantic Versioning for Schemas**

- MAJOR: breaking change (new subject or topic version required).
- MINOR: backward and forward compatible additions.
- PATCH: documentation or metadata changes that do not affect the wire format.

Registry version numbers are sequential integers; maintaining a semantic version in schema metadata or the `$id` provides human-meaningful signals alongside them.

### Edge, Offline, and Real-Time Considerations

- **Local schema cache**: consumers and gateways cache schemas by ID or fingerprint; since registered schemas are immutable once assigned an ID, caches never need invalidation for existing IDs.
- **Bundled schemas**: ship the schemas a robot needs inside its software release so it can encode and decode without contacting a registry. Verify at build time that bundled schemas match registry content (compare fingerprints).
- **Registry availability**: a registry outage should not stop message flow for already-cached schemas; design producers to fail closed on unknown schemas in safety-relevant paths and fail open (buffer or drop with alarm) for non-critical telemetry.
- **Multi-site and multi-registry**: schema IDs are only unique *within* a registry. When data crosses registries (plant to cloud), prefer content-derived identifiers (fingerprints) or a single authoritative registry with replication. Replication and linking features vary by product. [Unverified]
- **Real-time paths**: do not perform registry lookups in control loops. Resolve types at startup or discovery time, and use fixed-layout or generated bindings in the loop.
- **Constrained devices**: Protobuf, CBOR, or FlatBuffers with precompiled bindings avoid on-device schema parsing.

### Governance and Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> InReview: pull request
    InReview --> Draft: changes requested
    InReview --> Active: compatibility and lint checks pass, approved
    Active --> Deprecated: successor published
    Deprecated --> Retired: sunset date reached, usage at zero
    Retired --> [*]
```

**Recommended practices**

1. **Schema-as-code**: store schemas in Git; review changes by pull request, with a named owner per schema (a CODEOWNERS-style rule).
2. **CI gates**: run linting, compatibility checks against the registry (or against `main`), and example-payload validation on every change.
3. **Registration through pipelines only**: grant registry write permission to the CI service identity, not to individual applications.
4. **Environment promotion**: dev, staging, and production registries, with identical schemas registered in the same order so IDs and versions stay predictable. [Inference: ID equality across registries is not guaranteed by all products]
5. **Data contracts**: pair each schema with documented semantics, SLAs (freshness, completeness), ownership, and a deprecation policy; specifications such as the Open Data Contract Standard provide templates.
6. **Contract testing**: consumer-driven tests replay representative payloads from every supported version through current consumers.
7. **Observability**: track schema ID usage per topic and per producer version, to know when an old schema can be retired.
8. **Soft delete first**: prefer deprecating versions over hard deletion; hard deletion can break replay and audits.
9. **Security**: authenticate and authorize registry access (mutual TLS, OAuth, or API keys), restrict write operations, and keep an audit trail of every registration and configuration change.

### Mapping Between Data Models

Heterogeneous standards (OPC UA, Asset Administration Shell, ROS 2 messages, VDA 5050, vendor APIs) rarely align one-to-one. Practical mapping approaches:

- **Declarative mapping tables** (YAML or JSON) from source fields to target fields with unit conversions and enum maps, stored and versioned like schemas.
- **Gateway services** that implement the mapping and publish canonical-schema messages.
- **Semantic links**: annotate schema fields with ontology or dictionary identifiers (for example, an ECLASS or QUDT identifier in a custom schema property) so that mappings can be generated or validated automatically.
- **Lossiness tracking**: document which source fields have no target counterpart, and which target fields are synthesized.

**Example: mapping table fragment**

```yaml
mapping: vendorx-amr-state-to-robot-state-v2
source_schema: vendorx.AmrStatus/3
target_schema: com.example.robotics.RobotState/2
fields:
  - target: robot_id
    source: serial
  - target: x_m
    source: pos.x_mm
    transform: "value / 1000.0"
  - target: battery_soc
    source: battery.percent
    transform: "value / 100.0"
  - target: mode
    source: state
    enum_map: {RUN: MOVING, STBY: IDLE, CHG: CHARGING, ERR: FAULT}
    default: UNKNOWN
```

### Failure Modes and Mitigations

| Failure Mode | Effect | Mitigation |
| --- | --- | --- |
| Incompatible schema deployed | Consumers crash or drop messages | Compatibility gate in CI; transitive modes; disable runtime auto-registration |
| Registry outage | New schemas cannot be resolved | Local caches, bundled schemas, high-availability deployment |
| Schema ID mismatch across registries | Payloads decode with the wrong schema | Single authoritative registry or fingerprint-based identifiers |
| Field reuse with changed meaning | Silent semantic corruption | Never reuse field names or numbers; version on semantic change |
| Unit or frame mismatch | Plausible but wrong values | Unit and frame conventions in the schema; validation ranges; contract tests |
| Unknown enum value | Decoder failure | Default or `UNKNOWN` symbol; tolerant reader |
| Overly permissive schemas | Garbage data accepted | Constraints and validation at ingestion; quarantine topics |
| Schema sprawl | Duplicate or divergent models | Registry search and tagging; shared core types through references |
| Clock or timebase ambiguity | Misordered events | Explicit timebase in the model; source and ingest timestamps |

### Evaluation Metrics

| Dimension | Metric |
| --- | --- |
| Contract stability | Rate of breaking-change rejections, number of emergency schema rollbacks |
| Adoption | Fraction of topics and interfaces with a registered schema |
| Quality | Fraction of messages failing validation; size of quarantine topic |
| Evolution health | Number of live schema versions per subject; time to retire deprecated versions |
| Performance | Registry lookup latency (cache miss), cache hit ratio, serialization throughput |
| Efficiency | Average payload size and framing overhead $\rho$ per format |

### Conclusion

Data models capture what information means; schemas encode that meaning in an enforceable form; and schema registries make the encoding discoverable, versioned, and safe to evolve across independently deployed robots, services, and enterprise systems. A robust design chooses a serialization format suited to each path (compact binary for telemetry, JSON for APIs, native type systems in real-time middleware), adopts transitive compatibility rules matching the longevity of deployed components, ships schemas with edge software for offline operation, and governs schema changes through code review, automated checks, and explicit deprecation.

**Related Topics**

- Avro, Protobuf, and FlatBuffers Encoding Internals
- DDS-XTypes Type Assignability and ROS 2 Message Evolution
- OPC UA Information Models and Companion Specifications
- AsyncAPI and OpenAPI Contract-First Design
- CloudEvents and Event Envelope Design
- Data Contracts and Data Mesh Governance
- Contract Testing and Consumer-Driven Contracts
- Semantic Annotation of Schemas with Ontologies and Dictionaries
- Event Sourcing, Replay, and Upcasting
- Edge Schema Distribution and Offline Operation