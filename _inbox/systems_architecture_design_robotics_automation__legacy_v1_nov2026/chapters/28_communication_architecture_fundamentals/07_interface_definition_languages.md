## Interface Definition Languages


### Overview

An **Interface Definition Language (IDL)** is a declarative, implementation-neutral notation for describing the *contract* between software components: the data types they exchange, the operations they expose, and (in richer IDLs) the quality-of-service, extensibility, and semantic annotations attached to those exchanges. An IDL file is not executable. It is a **schema** that a tool chain (the *IDL compiler* or *code generator*) transforms into language-specific artifacts: data structures, serializers/deserializers, client stubs, server skeletons, and sometimes documentation or validation code.

In robotics and automation, a single system routinely mixes:

- C/C++ firmware on microcontrollers (real-time motor drives, safety controllers),
- C++ or Rust on embedded Linux (perception, motion planning),
- Python for orchestration, simulation, and research tooling,
- Java/C#/TypeScript in fleet management, MES/SCADA, and operator UIs,
- PLCs and field devices that speak fieldbus or OPC UA.

An IDL is the mechanism that keeps these heterogeneous participants consistent without hand-writing (and hand-maintaining) serialization code for every pair of languages.

**Key Points**

- An IDL separates **interface specification** from **implementation language** and **transport**.
- The schema is the single source of truth; generated code is a derived artifact.
- IDLs differ along four axes: **type system richness**, **encoding** (wire format), **interaction model** (pub/sub, RPC, both), and **evolution rules** (how schemas change without breaking deployed nodes).
- Behavior details (alignment, default handling, compatibility checks) are specific to each IDL and tool version; verify against the tool documentation for the version in use.

### Why IDLs Matter in Robotics and Automation

| Concern | How an IDL addresses it |
| --- | --- |
| **Polyglot teams and platforms** | One schema generates bindings for C, C++, Python, Java, Rust, etc. |
| **Binary compatibility across architectures** | The IDL's encoding defines endianness, alignment, and field layout independent of compiler ABI. |
| **Long lifecycle** | Industrial plants run for 10–30 years; schema evolution rules allow partial upgrades. |
| **Determinism** | Bounded types (bounded strings/sequences) enable static memory allocation. |
| **Integration and certification** | A machine-readable contract supports interface control documents, review, and traceability. |
| **Tooling** | Linting, breaking-change detection, documentation generation, mock/stub creation, record/replay tooling. |
| **Security** | A strict schema gives a validation boundary for untrusted input at network edges. |

Without an IDL, teams typically fall back on hand-packed structs (`memcpy` of a C struct onto the wire), ad-hoc JSON, or undocumented binary layouts. These fail silently when compilers change padding, when a field is added, or when a big-endian node joins the network.

### Core Concepts

#### Schema, Compiler, Generated Code, Runtime

An IDL ecosystem has four cooperating pieces:

1. **Schema files**: `.idl`, `.proto`, `.msg`, `.fbs`, `.thrift`, `.capnp`, `.avsc`, `.asn`, XML message definitions, etc.
2. **IDL compiler**: parses the schema, builds an abstract syntax tree and type model, and emits code via per-language back-ends (plugins).
3. **Generated code**: type definitions plus serialization logic (and RPC stubs where applicable).
4. **Runtime library**: the transport/encoding support code that generated code links against (for example a DDS implementation, the gRPC runtime, or the ROS 2 client library).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Helvetica, Arial, sans-serif" font-size="13">
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#1f2937">IDL Code Generation Pipeline (svg_diagram)</text>
<rect x="20" y="130" width="130" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="85" y="160" text-anchor="middle" fill="#1e3a8a" font-weight="bold">Schema</text>
<text x="85" y="180" text-anchor="middle" fill="#1e3a8a">.idl / .proto / .msg</text>
<rect x="210" y="130" width="130" height="70" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="275" y="160" text-anchor="middle" fill="#78350f" font-weight="bold">IDL Compiler</text>
<text x="275" y="180" text-anchor="middle" fill="#78350f">parse + type model</text>
<rect x="420" y="50" width="150" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="495" y="80" text-anchor="middle" fill="#14532d">C / C++ bindings</text>
<rect x="420" y="140" width="150" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="495" y="170" text-anchor="middle" fill="#14532d">Python bindings</text>
<rect x="420" y="230" width="150" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="495" y="260" text-anchor="middle" fill="#14532d">Java / Rust / C# ...</text>
<rect x="620" y="130" width="120" height="70" rx="8" fill="#fce7f3" stroke="#be185d" />
<text x="680" y="160" text-anchor="middle" fill="#831843" font-weight="bold">Runtime</text>
<text x="680" y="180" text-anchor="middle" fill="#831843">encode + transport</text>
<line x1="150" y1="165" x2="208" y2="165" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="340" y1="155" x2="418" y2="78" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="340" y1="165" x2="418" y2="165" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="340" y1="175" x2="418" y2="252" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="570" y1="75" x2="618" y2="155" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="570" y1="165" x2="618" y2="165" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="570" y1="255" x2="618" y2="178" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<text x="380" y="315" text-anchor="middle" fill="#4b5563">One schema, many language bindings, one wire contract</text>
</svg>

#### Anatomy of an IDL

Most IDLs share a common vocabulary:

| Construct | Purpose | Examples |
| --- | --- | --- |
| **Primitive types** | Fixed-width numerics, booleans, characters | `int32`, `float64`, `uint8`, `boolean` |
| **Enumerations** | Named integer constants | joint control modes, fault codes |
| **Aggregates (struct/message/table)** | Named collections of typed fields | `JointState`, `Pose` |
| **Collections** | Variable- or fixed-length arrays, sequences, maps | `sequence<T>`, `repeated T`, `float64[7]` |
| **Unions / oneof** | Exactly one of several alternatives | command variants |
| **Optional fields** | Presence-tracked fields | `optional` (proto3), `@optional` (OMG IDL) |
| **Modules / packages / namespaces** | Naming scope and versioning boundary | `robot.v1` |
| **Services / operations** | Request/response (and streaming) interactions | RPC methods, ROS services |
| **Annotations / options** | Metadata affecting codegen, keys, extensibility, QoS | `@key`, `@final`, `[deprecated=true]` |
| **Constants** | Named compile-time values | `const double MAX_VELOCITY = 2.0` |

#### Interaction Models

IDLs generally serve one or both of two communication styles:

- **Data-centric / message-centric (publish–subscribe)**: the IDL defines *topics' data types*. Participants publish and subscribe without direct knowledge of each other. Examples: OMG IDL with DDS, ROS 2 `.msg`, MAVLink messages, LCM.
- **Service-centric (RPC)**: the IDL defines *operations* with request and response types, optionally streaming. Examples: gRPC with Protocol Buffers, Apache Thrift, CORBA IDL, ROS 2 `.srv` and `.action`.

Some ecosystems provide both (ROS 2 provides topics, services, and actions on a common type-definition layer).

### Taxonomy of Interface Definition Languages

#### 1. OMG IDL (CORBA / DDS Family)

The Object Management Group's IDL originated with CORBA and is now the type-definition language for **DDS** (Data Distribution Service) through the **DDS-XTypes** specification. Current OMG IDL (version 4.x) supports modules, structs, unions, enums, bitsets, bitmasks, sequences (bounded and unbounded), maps, and annotations.

Distinguishing traits:

- **Extensibility kinds** via DDS-XTypes: `@final`, `@appendable`, `@mutable`, controlling how type evolution is handled on the wire.
- **Keys** (`@key`) identify *instances* within a topic, giving the data-centric model its notion of "which robot / which joint" without extra plumbing.
- **Bounded types** (`string<32>`, `sequence<T, 16>`) support fixed-footprint middleware.
- **Language mappings** are standardized for C, C++, Java, Python, and others.
- Implementations ship generators, for example Fast DDS-Gen (`fastddsgen`) for eProsima Fast DDS and `idlc` for Eclipse Cyclone DDS.

#### 2. ROS Message Definitions (`.msg`, `.srv`, `.action`)

ROS uses a deliberately small, line-oriented IDL. Each line is `type name [= default]`.

In **ROS 2**, `.msg`, `.srv`, and `.action` files are converted to `.idl` (OMG IDL) by `rosidl_adapter`, and the `rosidl` generator packages then emit C, C++, and Python types plus *type support* code that binds to the selected DDS-based middleware (RMW). Because of this layering, ROS 2 messages inherit DDS-style CDR serialization with the default middleware implementations.

ROS 2 additions relevant to design:

- **Bounded** strings and arrays: `string<=32`, `float64[<=7]`.
- **Type hashing** (REP 2011, introduced in later ROS 2 distributions) allows type-version mismatches to be detected between endpoints. [Version-dependent: availability and behavior depend on the ROS 2 distribution and RMW.]
- ROS 2 supports using `.idl` files directly alongside `.msg`.

#### 3. Protocol Buffers (`.proto`)

Google's Protocol Buffers define messages (and, with gRPC, services). Wire format is a compact tag-length-value binary encoding.

Distinguishing traits:

- **Field numbers** (not names) identify fields on the wire, which gives robust backward/forward compatibility when rules are followed.
- `reserved` statements retire field numbers and names permanently.
- Default values are not transmitted (proto3 implicit presence); `optional` restores explicit presence tracking.
- **gRPC** layers unary, server-streaming, client-streaming, and bidirectional-streaming RPC on HTTP/2.
- Strong ecosystem tooling (for example `buf` for linting and breaking-change detection).
- Widely used in fleet management, cloud robotics backends, and in eCAL-style data-sharing frameworks.

#### 4. FlatBuffers and Cap'n Proto (Zero-Copy Formats)

These IDLs are designed so that serialized data can be **read in place** without a parse/unpack step.

- **FlatBuffers** (`.fbs`): `table` types are extensible via vtables (fields can be added at the end, deprecated rather than removed); `struct` types are fixed-layout and not evolvable. Originally designed for games, popular where deserialization cost or allocation matters.
- **Cap'n Proto** (`.capnp`): data is laid out as it is on the wire ("infinity times faster" marketing aside, the key property is no separate encode/decode pass). Field ordinals (`@0`, `@1`) govern evolution. Includes an RPC system with promise pipelining.

Zero-copy decoding can reduce CPU use and latency for large messages (point clouds, images) and for memory-constrained targets. [Inference] The benefit depends on message size, access patterns, and whether all fields are actually touched; benchmark with representative data.

#### 5. Apache Thrift and Apache Avro

- **Thrift** (`.thrift`): combined IDL and RPC framework with pluggable protocols (binary, compact, JSON) and transports. Field IDs drive evolution, similar to Protocol Buffers.
- **Avro** (`.avsc` JSON schemas or Avro IDL `.avdl`): the schema travels with, or is referenced by, the data, and **reader/writer schema resolution** reconciles differences at decode time. Common in logging, telemetry pipelines, and data lakes behind robot fleets, often paired with a schema registry.

#### 6. ASN.1

Abstract Syntax Notation One is a long-standing, formally specified schema notation with multiple encoding rules (BER, DER, PER, XER, OER). It is prevalent in telecommunications, V2X, and security standards (X.509). In automation it appears wherever those standards touch the system (for example certificates, some V2X/vehicle communication stacks).

#### 7. Domain-Specific Interface and Device Descriptions

Several industrial and robotics standards define interface descriptions in XML or similar formats. They function as IDL equivalents within their domains, though they are tightly bound to a specific protocol:

| Description format | Domain | What it describes |
| --- | --- | --- |
| **MAVLink XML dialects** | UAVs/drones, small robots | Message IDs, fields, enums; generators emit C/Python/other |
| **OPC UA NodeSet2 XML / information models** | Industrial interoperability | Object types, variables, methods, reference types; companion specifications build on them |
| **EtherCAT ESI (XML)** | EtherCAT slaves | PDO mapping, object dictionary, device identity |
| **CANopen EDS / DCF** | CAN-based devices | Object dictionary entries |
| **CAN DBC** | CAN networks | Signals, scaling, message framing |
| **PROFINET GSDML** | PROFINET devices | Device capabilities and module configuration |
| **IO-Link IODD** | Sensors/actuators on IO-Link | Parameters and process data |
| **AutomationML** | Plant engineering data exchange | Topology and interface data (CAEX-based) |
| **AsyncAPI / OpenAPI** | Event-driven / REST APIs | Channels, operations, payload schemas for HTTP/MQTT/WebSocket |
| **W3C WoT Thing Description** | Web of Things | Properties, actions, events of a device |

These are distinct from general-purpose IDLs in that they usually describe a *device or protocol profile* rather than generating arbitrary application types, but the architectural role (machine-readable contract, tool-driven configuration) is the same.

### Comparison Table

| Feature | OMG IDL (DDS) | ROS 2 msg | Protobuf/gRPC | FlatBuffers | Cap'n Proto | Avro | Thrift |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Primary model | Pub/sub (data-centric) | Pub/sub + services + actions | RPC + messages | Messages (RPC via gRPC) | Messages + RPC | Messages (data records) | RPC + messages |
| Wire encoding | CDR (XCDR1/XCDR2), XML/JSON options | CDR (via DDS RMW) | Varint/TLV | Offset-based, in-place | In-place segments | Compact binary, schema-driven | Binary/compact/JSON |
| Zero-copy read | No (implementation-dependent features exist for shared memory) | No by default | No | Yes | Yes | No | No |
| Bounded types | Yes | Yes | No native bounds (validate in code) | Fixed arrays in structs | Fixed-size lists via convention | No | No |
| Evolution mechanism | Extensibility kinds (`@final/@appendable/@mutable`) | Type hash detects mismatch; generally rebuild together | Field numbers, `reserved` | vtable fields, deprecate | Ordinals | Schema resolution | Field IDs |
| Keys / instances | `@key` | Not a language-level concept | N/A | N/A | N/A | N/A | N/A |
| Best fit | Real-time distributed control | ROS 2 applications | Services, cloud, fleet APIs | Large/embedded payloads | Low-latency IPC | Telemetry/logging pipelines | Polyglot RPC |

### Type System Design for Robotics

#### Fixed-Width, Explicit Units

Use fixed-width numeric types and encode units in field names or documentation, because the IDL carries no unit semantics:

```idl
// Units: SI. position [rad], velocity [rad/s], effort [N*m]
struct JointState {
  @key unsigned short joint_index;
  double position_rad;
  double velocity_rad_s;
  double effort_nm;
};
```

Prefer SI units and a documented convention (for example the ROS REP 103 conventions for units and coordinate frames when working in ROS 2 ecosystems).

#### Time Representation

Represent time as an explicit, fixed-width structure and state the clock source:

- `int64 stamp_ns` (nanoseconds since a documented epoch), or
- `int32 sec` + `uint32 nanosec` (the ROS `builtin_interfaces/Time` convention).

Always document whether the clock is wall time (PTP/NTP-disciplined), monotonic, or simulation time. Mixing clock domains is a frequent source of integration faults.

#### Bounded Versus Unbounded

Unbounded strings and sequences require dynamic allocation on deserialize. For hard or firm real-time paths:

- Use bounded types (`sequence<T, N>`, `string<N>`, `float64[<=N]`).
- Choose bounds from the physical system (for example 7 joints for a 7-DoF arm; allow headroom).
- Treat bound violations as protocol errors, not as truncation.

#### Enumerations and Unknown Values

Design enums so an *unrecognized value* can be handled safely:

- In proto3, enums are open: reserve value `0` as `*_UNSPECIFIED` and write consumer code that has a safe default branch.
- Never reuse a retired numeric value for a new meaning.

#### Optional Versus Sentinel Values

Prefer explicit presence (`optional`) over sentinel values like `-1` or `NaN` for "not measured." Sentinels are acceptable only when documented and consistently handled across all consumers. Floating-point `NaN` has implementation-dependent comparison and serialization pitfalls in some stacks, so test it end-to-end if used.

#### Unions / `oneof` for Commands

```proto
message Command {
  oneof payload {
    JointPositionCommand joint_position = 1;
    JointVelocityCommand joint_velocity = 2;
    CartesianTwistCommand cartesian_twist = 3;
    StopCommand stop = 4;
  }
}
```

A tagged union makes illegal states unrepresentable and gives the receiver an explicit dispatch point.

### Worked Examples

#### Example 1: OMG IDL for DDS

```idl
// JointState.idl
module robot {
  module msg {

    @final
    struct JointState {
      @key unsigned short joint_index;   // 0..N-1
      double position_rad;
      double velocity_rad_s;
      double effort_nm;
    };

    @appendable
    struct ArmStatus {
      unsigned long long stamp_ns;
      sequence<JointState, 7> joints;    // bounded at 7 for a 7-DoF arm
      boolean estop_active;
    };

  };
};
```

Generate bindings with an implementation-specific tool, for example:

```bash
# Fast DDS-Gen (eProsima); flags may differ between versions
fastddsgen -replace JointState.idl
```

The generator emits C++ type definitions, CDR serialization (PubSubTypes), and, for typical configurations, type-object registration. Exact output files vary by tool version.

#### Example 2: ROS 2 Message, Service, and Action Definitions

`msg/JointCommand.msg`:

```text
# Command for a 7-DoF arm. SI units.
builtin_interfaces/Time stamp
string<=32 controller_name
float64[<=7] position       # rad
float64[<=7] velocity       # rad/s
float64 max_effort 10.0     # N*m, default value
```

`srv/SetPayload.srv`:

```text
# Request
float64 mass_kg
float64[3] center_of_mass_m
---
# Response
bool accepted
string<=128 reason
```

`action/MoveToPose.action`:

```text
# Goal
geometry_msgs/PoseStamped target
float64 max_velocity
---
# Result
bool success
float64 final_position_error_m
---
# Feedback
float64 distance_remaining_m
```

Build integration (CMake, ament):

```cmake
find_package(rosidl_default_generators REQUIRED)
find_package(builtin_interfaces REQUIRED)
find_package(geometry_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/JointCommand.msg"
  "srv/SetPayload.srv"
  "action/MoveToPose.action"
  DEPENDENCIES builtin_interfaces geometry_msgs
)
```

**Output** (conceptually): generated `robot_interfaces::msg::JointCommand` (C++), `robot_interfaces.msg.JointCommand` (Python), C structs for `rclc`/micro-ROS use, and middleware type support libraries. Package layout and generated file names depend on the ROS 2 distribution.

#### Example 3: Protocol Buffers and gRPC

`robot.proto`:

```proto
syntax = "proto3";

package robot.v1;

import "google/protobuf/duration.proto";

enum ControlMode {
  CONTROL_MODE_UNSPECIFIED = 0;
  CONTROL_MODE_POSITION = 1;
  CONTROL_MODE_VELOCITY = 2;
  CONTROL_MODE_TORQUE = 3;
}

message JointState {
  uint32 joint_index = 1;
  double position_rad = 2;
  double velocity_rad_s = 3;
  double effort_nm = 4;
}

message MoveToRequest {
  repeated double target_position_rad = 1;     // one entry per joint
  double max_velocity_rad_s = 2;
  optional google.protobuf.Duration timeout = 3;
  ControlMode mode = 4;
}

message MoveToResponse {
  bool success = 1;
  string message = 2;
  reserved 5, 6;             // retired fields
  reserved "legacy_status";  // retired name
}

message StreamStateRequest {
  uint32 rate_hz = 1;
}

service ArmController {
  rpc MoveTo(MoveToRequest) returns (MoveToResponse);                  // unary
  rpc StreamState(StreamStateRequest) returns (stream JointState);     // server streaming
}
```

Generate Python bindings:

```bash
python -m grpc_tools.protoc -I. --python_out=. --grpc_python_out=. robot.proto
```

Client usage:

```python
import grpc
import robot_pb2
import robot_pb2_grpc

with grpc.insecure_channel("192.168.1.20:50051") as channel:
    stub = robot_pb2_grpc.ArmControllerStub(channel)

    reply = stub.MoveTo(
        robot_pb2.MoveToRequest(
            target_position_rad=[0.0, -0.5, 0.0, -1.2, 0.0, 0.9, 0.0],
            max_velocity_rad_s=0.5,
            mode=robot_pb2.CONTROL_MODE_POSITION,
        ),
        timeout=5.0,   # always set a deadline on robot-facing calls
    )
    print(reply.success, reply.message)

    for state in stub.StreamState(robot_pb2.StreamStateRequest(rate_hz=50)):
        print(state.joint_index, state.position_rad)
```

Use `insecure_channel` only on isolated development networks; production deployments should use TLS/mTLS (see the security section).

#### Example 4: FlatBuffers

`pose.fbs`:

```text
namespace robot;

struct Vec3 { x:double; y:double; z:double; }     // fixed layout, not evolvable
struct Quat { x:double; y:double; z:double; w:double; }

table Pose {
  stamp_ns:long;
  position:Vec3;
  orientation:Quat;
  frame_id:string;
  covariance:[double];     // optional, may be absent
}

root_type Pose;
```

```bash
flatc --cpp --python pose.fbs
```

Readers access fields directly from the received buffer. Tables can gain new fields appended at the end; fields are deprecated instead of removed.

#### Example 5: Cap'n Proto

```text
@0xdbb9ad1f14bf0b36;

struct Pose {
  stampNs @0 :Int64;
  x       @1 :Float64;
  y       @2 :Float64;
  theta   @3 :Float64;
}

interface Navigator {
  goTo @0 (target :Pose) -> (accepted :Bool);
}
```

### Wire Encoding: What the IDL Compiles To

#### Protocol Buffers Encoding

Each field is encoded as a **key** followed by a value. The key is:

$$\text{key} = (\text{field\_number} \ll 3)\ |\ \text{wire\_type}$$

Wire types include 0 (varint), 1 (64-bit fixed), 2 (length-delimited), and 5 (32-bit fixed). Varints use 7 payload bits per byte with the high bit as a continuation flag.

Example: `uint32 joint_index = 1;` with value 150:

- key = $(1 \ll 3)\ |\ 0 = 8$ → `0x08`
- 150 = `0b1001_0110` → low 7 bits `0010110` with continuation → `0x96`, remaining bits `0000001` → `0x01`
- Encoded bytes: `08 96 01` (3 bytes)

#### CDR Encoding (DDS / ROS 2)

Common Data Representation serializes fields in declaration order and **aligns each primitive to its natural boundary** relative to the start of the serialized payload (after the encapsulation header). Alignment padding is inserted as needed. Under classic XCDR1, 8-byte types align to 8; XCDR2 caps maximum alignment at 4 bytes, which changes padding and sizes. [Version-dependent: the data representation actually used depends on the implementation and negotiated settings.]

#### Size Comparison Example

Consider `JointState { uint32 id; double position; double velocity; }` with `id = 5`, `position = 1.5`, `velocity = 0.0`.

| Encoding | Layout | Size |
| --- | --- | --- |
| **Protobuf (proto3)** | `08 05` (id) + `11` + 8 bytes (position); `velocity = 0.0` is the default and is omitted | 2 + 9 = **11 bytes** |
| **CDR (XCDR1)** | id at offset 0–3, 4 bytes padding, position at 8–15, velocity at 16–23 | **24 bytes** payload (+ 4-byte encapsulation header) |
| **CDR (XCDR2)** | id at 0–3, position at 4–11 (alignment capped at 4), velocity at 12–19 | **20 bytes** payload (+ header) |

Protobuf is compact for sparse or small-integer data; CDR has predictable fixed offsets for fixed-size types. Neither is universally "smaller" or "faster"; the result depends on the data.

#### Bandwidth Budgeting

A schema-aware size estimate feeds directly into network design. For an `ArmStatus`-like message carrying 7 `JointState` elements in CDR (XCDR1):

- Payload: 4 bytes (sequence length) + first element 20 bytes (4-byte id at offset 4, double already aligned at 8) + 6 × 24 bytes = **168 bytes**; plus a 4-byte header gives **172 bytes**.
- At 1 kHz: $172 \times 1000 = 172{,}000\ \text{B/s} \approx 1.38\ \text{Mbit/s}$ before transport headers (RTPS/UDP/IP/Ethernet), which add per-packet overhead.

This is a rough estimate; actual traffic includes discovery, heartbeats/acknowledgments for reliable QoS, and framing.

### Code Generation Pipeline in a ROS 2 Stack

```mermaid
flowchart LR
    A[".msg / .srv / .action files"] --> B["rosidl_adapter"]
    B --> C[".idl (OMG IDL)"]
    C --> D["rosidl_generator_c / cpp / py"]
    C --> E["rosidl_typesupport_* (per RMW)"]
    D --> F["Language-specific types"]
    E --> G["CDR serialization glue"]
    F --> H["Application nodes"]
    G --> I["RMW implementation (DDS)"]
    H --> I
```

### Schema Evolution and Compatibility

Deployed fleets rarely upgrade atomically. The IDL's evolution rules determine whether mixed versions interoperate.

#### Compatibility Terminology

- **Backward compatible**: new readers can read data written by old writers.
- **Forward compatible**: old readers can read data written by new writers.
- **Fully compatible**: both.

#### Protocol Buffers Change Safety

| Change | Safe? | Notes |
| --- | --- | --- |
| Add a new field with a new number | Yes | Old readers ignore unknown fields (unknown fields are retained by most runtimes) |
| Remove a field | Yes, if you `reserve` its number and name | Never reuse the number |
| Rename a field | Wire-safe, source-breaking | Breaks generated code, JSON mappings |
| Change a field's type | Generally **no** | A few type pairs are wire-compatible (for example `int32`/`int64`/`bool` varints) but semantics may differ |
| Change field number | **No** | Treated as a different field |
| Reorder fields in the file | Yes | Wire format uses numbers, not order |
| Add an enum value | Yes | Consumers must tolerate unknown values |

#### DDS-XTypes Extensibility

| Kind | Meaning | Evolution |
| --- | --- | --- |
| `@final` | Fixed layout, no evolution | Any change breaks compatibility; smallest and simplest encoding |
| `@appendable` | Members may be appended at the end | Old and new types can interoperate for added trailing members |
| `@mutable` | Members identified by ID; add, remove, reorder allowed (with `@id`) | Most flexible; larger encoding with per-member headers |

Choose `@final` only for types that are truly frozen (for example a fixed hardware register block); choose `@appendable` or `@mutable` for application-level data expected to evolve. The assignability rules for type matching are defined in the DDS-XTypes specification; consult it and your implementation's documentation for exact behavior.

#### ROS 2 Practices

- Treat message packages as **public APIs**. Put interfaces in dedicated `*_interfaces` or `*_msgs` packages so that implementation changes do not force interface rebuilds.
- Deploy nodes built against the **same interface package version** within a deployment domain unless you have verified cross-version behavior for your distribution and RMW.
- Use ROS 2's type hash and related type-description facilities (where available in your distribution) to detect mismatches early rather than diagnosing garbled data later.

#### Avro Schema Resolution

Avro compares the **writer schema** (used to encode) and **reader schema** (used to decode), resolving fields by name with defaults for missing fields. A schema registry with a configured compatibility mode (backward, forward, full, or transitive variants) enforces policy at publish time.

### Real-Time and Embedded Considerations

#### Memory Allocation

| Concern | Guidance |
| --- | --- |
| Dynamic allocation in the control loop | Avoid; use bounded types and preallocated message pools |
| Deserialization into pre-sized buffers | Prefer generators/runtimes that support fixed-capacity containers (for example micro-ROS and `rclc` use static or preallocated sequences) |
| Large payloads (images, point clouds) | Consider zero-copy formats or shared-memory transports to avoid copies |
| Strings | Bound them; avoid strings in high-rate control messages (use enums or IDs) |

#### Serialization Cost in the Timing Budget

Account for serialization and deserialization in the end-to-end latency budget:

$$L_{\text{total}} = L_{\text{sample}} + L_{\text{serialize}} + L_{\text{transport}} + L_{\text{deserialize}} + L_{\text{process}}$$

For control loops with tight periods (for example a 1 ms loop), measure $L_{\text{serialize}}$ and $L_{\text{deserialize}}$ on the target hardware with representative messages. [Unverified: relative speed claims between encodings vary widely with implementation, message shape, compiler, and CPU; benchmark in your environment.]

#### Microcontroller Targets

- **micro-ROS** brings ROS 2 interfaces to microcontrollers using generated C types and the Micro XRCE-DDS protocol through an agent.
- **nanopb** (Protocol Buffers for embedded C) and **Embedded Proto** are options for small devices using `.proto` schemas; they typically require size options (max lengths) to avoid heap use.
- **MAVLink** generators emit header-only C with fixed message layouts for constrained flight controllers and small robots.

#### Determinism of Layout

For shared-memory or DMA-based transfers, understand that a generated language-level struct may differ from the serialized layout. Do not cast received bytes to a struct unless the IDL explicitly defines that layout (for example FlatBuffers `struct`, or a purpose-built fixed-layout type) and you have verified endianness and alignment on all participating targets.

### Interface Contract Design Guidelines

**Key Points**

- **Version the package/namespace** from day one (`robot.v1`) so breaking changes can ship side by side as `v2`.
- **One concept per message**: avoid "god messages" that mix high-rate state and rarely changing configuration; they force every consumer to pay for every field.
- **Separate rates**: split fast control signals, medium-rate state, and slow configuration/diagnostics into distinct topics/messages.
- **Make intent explicit**: include a header or stamp, a source/frame identifier, and a sequence or health indicator where consumers must detect staleness or loss.
- **Prefer additive change**: add fields rather than altering semantics of existing ones; deprecate before removal and keep a documented deprecation window.
- **Document semantics in the schema**: units, frames, valid ranges, rates, and error behavior belong in comments the generator can propagate to documentation.
- **Design for unknowns**: unknown enum values, missing optional fields, and unrecognized union alternatives must have defined handling.
- **Keep commands idempotent where possible**: with retries over lossy networks, repeated delivery should not cause repeated motion.

#### Anti-Patterns

| Anti-pattern | Problem |
| --- | --- |
| Passing JSON or opaque `bytes` blobs inside typed messages | Defeats schema validation and tooling; moves the contract into undocumented code |
| Reusing field numbers or enum values | Silent misinterpretation by older nodes |
| Using `float` for large timestamps or cumulative counters | Precision loss (a 32-bit float cannot represent nanosecond epoch values) |
| Exposing internal class layouts as the wire contract | Couples the wire format to implementation refactors |
| Unbounded sequences on real-time paths | Hidden allocations and unpredictable latency |
| Encoding state-machine transitions as free-form strings | Typos, localization issues, no compile-time checking |
| Giant monolithic IDL package shared by every subsystem | Rebuild coupling and version lock-step across unrelated components |

### Governance, Tooling, and CI

#### Linting and Breaking-Change Detection

Automate schema review in continuous integration:

```bash
# Protocol Buffers with buf
buf lint
buf breaking --against '.git#branch=main'
```

Equivalent practices for other ecosystems:

- Run a custom or third-party compatibility checker for `.msg`/`.idl` files comparing against the last released tag.
- For Avro, enforce compatibility in the schema registry.
- Keep generated code out of version control when feasible, or enforce reproducible generation (pinned compiler versions) so diffs reflect schema changes only.

#### Schema as Documentation

Generate interface control documents from schema comments (for example using proto documentation plugins, or Doxygen/Sphinx integrations for ROS interfaces). Include in each interface:

1. Purpose and producer/consumer roles
2. Units, frames, and coordinate conventions
3. Nominal rate and acceptable latency
4. QoS expectations (reliability, durability, deadline)
5. Failure semantics (what a consumer does on stale or missing data)

#### Record and Replay

A schema-aware recording format (for example MCAP, used with ROS 2 and also supporting Protobuf, FlatBuffers, and JSON schemas) stores the schema alongside messages, making logs self-describing and decodable years later without the original source tree. This is a practical reason to keep schemas accessible and versioned.

### Security and Safety Considerations

- **Treat deserialized input as untrusted** at network boundaries. A well-formed schema prevents type confusion but does not validate *semantic* ranges (for example a joint velocity of 1e9 rad/s). Add explicit range and sanity checks before commands reach actuators.
- **Bound resource use**: enforce maximum message sizes, nesting depth, and collection lengths to mitigate resource-exhaustion attacks (bounded types help; for unbounded formats configure runtime limits).
- **Authenticate and encrypt** transports (TLS/mTLS for gRPC; DDS-Security or SROS 2 for DDS/ROS 2; OPC UA security modes). The IDL itself provides no confidentiality or authentication.
- **Fuzz generated parsers**: schema-driven fuzzing of deserializers is a practical way to discover crashes in less common code paths.
- **Functional safety**: for safety-rated functions (for example those following IEC 61508 or ISO 13849 principles), standard IDL tool chains are generally not safety-qualified by default. Safety communication typically uses protocols with defined safety layers (for example Safety over EtherCAT/FSoE, PROFIsafe, CIP Safety) with their own black-channel mechanisms. [Inference: whether a specific IDL generator can be used within a safety lifecycle depends on tool qualification and the assessment of the project.]
- **Schema confusion**: include a schema/type identifier or hash in messages or session setup where a mismatch could cause hazardous behavior, so mismatched peers fail closed.

### Choosing an IDL: Decision Guide

```mermaid
flowchart TD
    A{"Primary interaction model?"} -->|"Pub/sub, real-time, QoS control"| B["OMG IDL / DDS or ROS 2 messages"]
    A -->|"Request/response, cloud or fleet APIs"| C{"Streaming or low-overhead needed?"}
    A -->|"Large payloads, zero-copy"| D["FlatBuffers or Cap'n Proto"]
    A -->|"Telemetry/log pipelines"| E["Avro + schema registry"]
    C -->|"Yes"| F["Protobuf + gRPC"]
    C -->|"No, simple HTTP/REST"| G["OpenAPI"]
    B --> H{"Already in ROS 2 ecosystem?"}
    H -->|"Yes"| I["Use .msg/.srv/.action (or .idl)"]
    H -->|"No"| J["Use OMG IDL with chosen DDS vendor"]
```

Practical selection criteria:

| Criterion | Guidance |
| --- | --- |
| Existing ecosystem | Align with the dominant framework (ROS 2 → `.msg`/`.idl`; cloud services → Protobuf/gRPC) to reduce bridging |
| Real-time needs | Prefer bounded types, QoS-aware middleware (DDS), or zero-copy |
| Hardware constraints | Check generator support for the target language and heap-free operation |
| Team skills and tooling | Mature lint/breaking-change tooling reduces long-term risk |
| Interoperability with third parties | Use the standard the partner already supports (OPC UA information models, MAVLink dialects, ASN.1 for telecom/V2X) |
| Longevity | Favor open specifications with multiple implementations for 10+ year deployments |

### Bridging Between IDL Domains

Real systems frequently combine several IDLs. Common integration patterns:

- **Edge gateway translation**: a node subscribes to ROS 2 topics and republishes as Protobuf over gRPC or MQTT for cloud services. Keep the mapping code small, explicit, and tested; generate mapping tables or tests from the schemas where possible.
- **OPC UA to ROS 2/DDS bridges**: map OPC UA information model variables and methods to topics and services. Mapping semantics (such as sampling vs. subscription behavior, timestamp sources) require careful definition.
- **Canonical data model**: define an internal vendor-neutral model, then generate per-protocol adapters. This adds one translation layer but isolates the system from changes in any single external protocol.

Pitfalls when bridging: loss of information when the target type system is weaker (for example no unsigned 64-bit in some JSON consumers, precision loss for large integers), differing timestamp semantics, and duplicated or reordered delivery.

### Testing Strategies

| Test type | Purpose |
| --- | --- |
| **Round-trip tests** | Serialize → deserialize and compare, for representative and boundary values (min/max, empty collections, maximum bounds) |
| **Golden-file tests** | Store canonical serialized bytes produced by a known version; verify that newer builds still decode them (backward compatibility) |
| **Cross-language interop tests** | Encode in language A, decode in language B, across the actual generator versions in use |
| **Cross-version tests** | Run old and new generated code against each other to validate the declared compatibility |
| **Bound and malformed-input tests** | Oversized sequences, truncated buffers, invalid enum values, unknown union tags |
| **Property-based/fuzz tests** | Randomly generated messages and mutated bytes to find crashes or divergence |

Example golden-file test sketch (Python with Protobuf):

```python
import pathlib
import robot_pb2

def test_decodes_v1_golden_message():
    data = pathlib.Path("tests/golden/joint_state_v1.bin").read_bytes()
    msg = robot_pb2.JointState()
    msg.ParseFromString(data)
    assert msg.joint_index == 5
    assert abs(msg.position_rad - 1.5) < 1e-12
```

### Conclusion

Interface Definition Languages turn communication contracts into versioned, machine-checked artifacts. In robotics and automation they provide the common ground between real-time firmware, embedded Linux, cloud services, and plant-floor systems. The central design decisions are the **interaction model** (pub/sub vs. RPC), the **encoding** (self-describing, compact, aligned, or zero-copy), the **type system** (bounded types, optional fields, unions), and the **evolution policy** (field numbers, extensibility kinds, compatibility checks in CI). Pairing a well-chosen IDL with disciplined schema governance, bounded types on real-time paths, explicit semantics (units, frames, clocks), and security controls at network boundaries yields interfaces that remain maintainable across long industrial lifecycles.

### Related Topics

**Related Topics**

- Data Distribution Service (DDS) and RTPS wire protocol
- DDS-XTypes type assignability and type discovery
- ROS 2 interfaces: messages, services, actions, and QoS profiles
- Serialization formats: CDR, Protocol Buffers wire format, FlatBuffers, Cap'n Proto
- gRPC streaming, deadlines, and flow control for robot services
- OPC UA information modeling and companion specifications
- Schema registries and compatibility policies
- Publish–subscribe vs. request–response communication patterns
- Zero-copy and shared-memory transports
- Time synchronization and timestamp semantics (PTP, monotonic vs. wall-clock)
- Message security: DDS-Security, SROS 2, TLS/mTLS
- Gateway and bridge architecture across protocol domains
- Record/replay formats (MCAP) and schema-embedded logging