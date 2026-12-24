## Interface and Message Design Guidelines


### Scope and Motivation

In ROS 2, an interface is the contract between independently developed nodes. It consists of message (`.msg`), service (`.srv`), and action (`.action`) types, plus the topic, service, and action names that use them, the parameters, the Quality of Service (QoS) policies, the coordinate frames, the units, and the timing semantics. Interface decisions are the hardest to reverse in a robotics codebase. Nodes, drivers, simulators, recorded data (bag files), dashboards, and third-party tools all depend on them, and a careless field change can silently break all of those consumers.

This reference covers:

- The interface definition language and its type system
- Choosing between topics, services, actions, and parameters
- Naming, units, frames, time, and special-value conventions
- Reuse of standard interface packages
- Message granularity, structure, size, and real-time suitability
- Service and action design patterns
- QoS as part of the contract
- Interface evolution, versioning, and compatibility
- Packaging, documentation, and testing of interfaces
- Anti-patterns and a review checklist

Behavior described here may vary by ROS 2 distribution and RMW (middleware) implementation. Verify details against the documentation of the distribution you target.

### Core Terminology

| Term | Definition |
| --- | --- |
| Interface | A message, service, or action type definition. |
| Message (`.msg`) | A typed data structure published and subscribed on a topic (one-to-many streaming). |
| Service (`.srv`) | A typed request/response pair for short-lived remote procedure calls. |
| Action (`.action`) | A typed goal/result/feedback triple for long-running, cancelable tasks. |
| IDL | Interface Definition Language. ROS 2 converts `.msg`, `.srv`, and `.action` files to OMG IDL (`.idl`) internally via `rosidl_adapter`, and `.idl` files can also be used directly. |
| `rosidl` | The ROS 2 interface pipeline that generates C, C++, Python, and type-support code from definitions. |
| CDR | Common Data Representation, the serialization format ROS 2 RMW layers typically use on the wire. |
| Bounded type | A string or sequence with a declared maximum size (for example `string<=64` or `float64[<=10]`). |
| Fixed-size (plain) type | A type with no strings or variable-length sequences, so its serialized and in-memory sizes are constant. |
| QoS | Quality of Service policies (reliability, durability, history, depth, deadline, liveliness) attached to publishers and subscribers. |
| Type hash | A hash of a type's description (the RIHS format, specified in REP 2011) used to identify interface versions. Introduced in newer distributions. |
| REP | ROS Enhancement Proposal. Conventions cited below include REP 103 (units and coordinates), REP 105 (coordinate frames), and REP 117 (distance sensor semantics). |

### Interface Contract Anatomy

An interface's contract is wider than its `.msg` file. Everything in the following table needs to be specified and documented, or consumers will guess.

| Contract element | Examples | Where to document |
| --- | --- | --- |
| Type definition | Fields, constants, defaults | The interface file, with `#` comments |
| Endpoint names | `/planner/status`, `/map/reset` | Package README and launch files |
| QoS | Reliability, durability, depth | Package README |
| Units and conventions | SI units, radians, frame orientation | Field comments |
| Frames | `frame_id` meaning, TF dependencies | Field comments and README |
| Timing | Nominal rate, latency, timestamp meaning | README |
| Semantics | Preconditions, side effects, error behavior | README and comments |

### Choosing the Communication Primitive

| Need | Primitive | Rationale |
| --- | --- | --- |
| Continuous or periodic data (sensor streams, state, commands) | Topic | Many-to-many, decoupled, supports QoS tuning |
| Quick query or command with an immediate answer | Service | Request/response, bounded duration |
| Long-running task with progress and cancellation | Action | Goal handle, feedback, result, cancel |
| Node configuration that changes rarely | Parameter | Typed, declared, introspectable, reconfigurable |
| One-time static data every late joiner needs | Topic with `transient_local` durability | Latest sample is retained for late subscribers |

```mermaid
flowchart TD
    A[Need to exchange information] --> B{Continuous stream of data?}
    B -->|yes| T[Topic]
    B -->|no| C{Node configuration?}
    C -->|yes| P[Parameter]
    C -->|no| D{Finishes quickly and predictably?}
    D -->|yes| S[Service]
    D -->|no| E{Needs progress or cancellation?}
    E -->|yes| AC[Action]
    E -->|no| S2[Service with explicit timeout, or Action]
```

Guidelines:

- Do not use a service for work that can take an unbounded time. Clients block or time out, and there is no cancellation.
- Do not use topics to emulate request/response by pairing "command" and "response" topics, unless you need many-to-many semantics or a streaming reply. Services and actions provide correlation for free.
- Do not use a service to stream data by calling it at high frequency. Use a topic.
- Parameters are for configuration, not for runtime data exchange.

### Interface Definition Language Reference

#### Built-in Types

| `.msg` type | C++ type | Python type | Notes |
| --- | --- | --- | --- |
| `bool` | `bool` | `bool` | Avoid combinations of booleans that allow illegal states |
| `int8`, `int16`, `int32`, `int64` | `int8_t` ... `int64_t` | `int` | Signed integers |
| `uint8`, `uint16`, `uint32`, `uint64` | `uint8_t` ... `uint64_t` | `int` | Unsigned integers |
| `float32` | `float` | `float` | Use for bulk data (point clouds, images) |
| `float64` | `double` | `float` | Default for physical quantities and timestamps |
| `string` | `std::string` | `str` | UTF-8 text; prefer bounded variants where size matters |
| `wstring` | `std::u16string` | `str` | Rarely used; limited ecosystem support |
| `byte`, `char` | `uint8_t` | `bytes`/`int` | Legacy types; prefer `uint8` or `int8` |

#### Arrays and Sequences

| Syntax | Meaning | C++ mapping |
| --- | --- | --- |
| `float64[3] xyz` | Fixed-size array | `std::array<double, 3>` |
| `float64[] values` | Unbounded sequence | `std::vector<double>` |
| `float64[<=10] values` | Bounded sequence (max 10 elements) | `std::vector<double>`, bound enforced by the type support layer |
| `string<=64 name` | Bounded string | `std::string`, bound enforced by the type support layer |
| `string<=16[<=8] names` | Bounded sequence of bounded strings | `std::vector<std::string>` |

#### Constants, Defaults, and Comments

```text
# Constants: TYPE NAME=value  (name is UPPER_CASE)
uint8 STATE_UNKNOWN=0
uint8 STATE_IDLE=1

# Fields: TYPE name [default]  (name is lower_snake_case)
uint8 state 0
float32 tolerance 0.1
string<=64 label "none"

# Nested types: package_name/TypeName (msg subfolder is implicit)
geometry_msgs/Pose pose
builtin_interfaces/Duration elapsed
```

Constants and defaults generate language-level constants and initial values. In C++ and Python, constants are accessed through the type (`PlannerStatus::STATE_IDLE` in C++ and `PlannerStatus.STATE_IDLE` in Python).

#### Service and Action Files

A service has two sections separated by `---`:

```text
# Request fields
---
# Response fields
```

An action has three sections:

```text
# Goal
---
# Result
---
# Feedback
```

Generated artifacts:

| Definition | Generated types (conceptual) |
| --- | --- |
| `Foo.msg` | `pkg/msg/Foo` |
| `Foo.srv` | `pkg/srv/Foo`, `Foo_Request`, `Foo_Response` (newer distributions also generate a service event type for introspection) |
| `Foo.action` | `pkg/action/Foo`, goal, result, and feedback types, plus `Foo_SendGoal`, `Foo_GetResult`, and `Foo_FeedbackMessage` wrapper types |

### Naming Conventions

The ROS 2 interface definition rules require the following:

| Entity | Rule | Example |
| --- | --- | --- |
| Package | `lowercase_with_underscores`, starts with a letter | `acme_amr_interfaces` |
| Message / service / action type | `UpperCamelCase`, alphanumeric | `PlannerStatus`, `ResetMap`, `NavigateToPose` |
| Field | `lowercase_with_underscores`, starts with a letter, no trailing or consecutive underscores | `planning_duration` |
| Constant | `UPPER_CASE_WITH_UNDERSCORES` | `STATE_PLANNING` |

Practical guidelines beyond the syntax rules:

- **Messages are nouns** (`BatteryState`, `PlannerStatus`). **Services and actions are verb phrases** (`ResetMap`, `GetPlan`, `NavigateToPose`).
- Do not repeat the message name in field names. `BatteryState.voltage` is better than `BatteryState.battery_voltage`.
- Avoid names that collide with language keywords (`class`, `from`, `lambda`, `new`, `default`). Generators may mangle or reject them, and behavior varies [Unverified].
- Use a consistent constant prefix per enumeration (`STATE_`, `MODE_`, `RESULT_`, `ERROR_`).
- Suffix with `Stamped` only for messages that wrap an unstamped type with a `Header`, following the `geometry_msgs` convention (`PoseStamped`).
- Prefer unambiguous names over abbreviations (`distance_remaining`, not `dist_rem`).
- Unit suffixes (`_m`, `_s`, `_rad`) are optional when you follow the REP 103 SI defaults and document units in comments. Use a suffix whenever a field deviates from SI (for example `heading_deg`), though avoiding non-SI fields is better.

### Reusing Standard Interfaces

Reuse before inventing. Standard packages give you tooling support (RViz, `rosbag2`, `tf2`, Nav2, MoveIt, plotting tools), shared semantics, and a lower maintenance burden.

| Package | Typical contents |
| --- | --- |
| `builtin_interfaces` | `Time`, `Duration` |
| `std_msgs` | `Header`, primitive wrappers, `MultiArray` types |
| `geometry_msgs` | `Point`, `Vector3`, `Quaternion`, `Pose`, `Transform`, `Twist`, `Wrench`, stamped and covariance variants |
| `sensor_msgs` | `Image`, `CameraInfo`, `PointCloud2`, `LaserScan`, `Imu`, `JointState`, `BatteryState`, `NavSatFix` |
| `nav_msgs` | `Odometry`, `Path`, `OccupancyGrid`, `MapMetaData` |
| `diagnostic_msgs` | `DiagnosticArray`, `DiagnosticStatus`, `KeyValue` |
| `action_msgs` | `GoalStatus`, `GoalInfo`, `CancelGoal` |
| `std_srvs` | `Trigger`, `SetBool`, `Empty` |
| `trajectory_msgs`, `visualization_msgs`, `lifecycle_msgs` | Trajectories, markers, lifecycle management |

Guidelines:

- **Wrap, do not copy.** Embed `geometry_msgs/PoseStamped pose` instead of copying `x`, `y`, `theta` fields. Consumers can pass the nested message directly to existing libraries.
- **Do not use primitive wrappers for production APIs.** Messages such as `std_msgs/Float64` carry no semantic meaning, so the topic name is the only documentation. Define a semantic message or use a `sensor_msgs` type. This convention is widely followed but not enforced.
- **Use `Pose` or `Transform` for 3D poses and `Quaternion` for orientation.** Do not publish Euler angles as the primary representation, because they have singularities and ambiguous conventions.
- **Distinguish `Point` from `Vector3`.** `Point` is a position and `Vector3` is a free vector. Using the right one lets TF-aware code transform the data correctly.
- **Extend by composition.** If a standard message lacks one field, define a new message that contains the standard message plus the extra field.

### Message Design Guidelines

#### Units, Coordinates, and Conventions

REP 103 defines the standard units and coordinate conventions:

| Quantity | Unit |
| --- | --- |
| Length | meter |
| Mass | kilogram |
| Time | second |
| Angle | radian |
| Frequency | hertz |
| Angular velocity | radian per second |

Body frames are right-handed with $x$ forward, $y$ left, $z$ up. Standard frame names (`map`, `odom`, `base_link`) are defined in REP 105.

- Use SI units in every field unless there is an overriding reason. If you must deviate, state the unit in both the field name and a comment.
- Document the units and the valid range of every numeric field.
- Never encode units inside a string value.

#### Header, Frames, and Timestamps

`std_msgs/Header` contains `builtin_interfaces/Time stamp` and `string frame_id`. Use it when the data belongs to a coordinate frame at a specific time.

- Define whether `stamp` is the acquisition time (typical for sensors) or the computation or command time, and document it.
- Define the meaning of `frame_id`, including when it may be empty.
- For a message with many elements sharing a frame and time (a point cloud, a path, an array of detections), use one header for the whole message. Do not repeat per-element headers unless elements truly differ.
- ROS 2 `Header` has no sequence number. If you need loss detection or ordering, add an explicit counter field such as `uint32 sequence`.

Timestamps as floating-point seconds lose precision. A `float64` has a 52-bit fraction. For a Unix-epoch value near $1.7 \times 10^9$ s, which lies in $[2^{30}, 2^{31})$, the spacing between adjacent representable values is:

$$\Delta t = 2^{30-52} = 2^{-22} \approx 2.4 \times 10^{-7}\ \text{s}$$

For `float32`, the same calculation gives $2^{30-23} = 128$ s. Use `builtin_interfaces/Time` (`int32 sec`, `uint32 nanosec`) for timestamps and `builtin_interfaces/Duration` for intervals.

#### Orientation Representation

A unit quaternion $q = (x, y, z, w)$ must satisfy:

$$\lVert q \rVert = \sqrt{x^2 + y^2 + z^2 + w^2} = 1$$

State in the message documentation whether consumers can assume normalization. The default `geometry_msgs/Quaternion` initializes to $(0, 0, 0, 0)$, which is not a valid rotation. Producers must set `w = 1` for the identity rotation.

#### Enumerations and State

ROS interface files have no `enum` keyword. The conventional pattern is integer constants:

```text
uint8 STATE_UNKNOWN=0
uint8 STATE_IDLE=1
uint8 STATE_PLANNING=2
uint8 STATE_EXECUTING=3
uint8 STATE_FAILED=4
uint8 state 0
```

- Reserve `0` for an unknown or unset value so a default-initialized message is never mistaken for a valid state.
- Prefer one enumerated field over several booleans (`is_moving`, `is_stopped`, `is_paused`). Multiple booleans allow contradictory combinations.
- Use the narrowest integer type that fits, but leave room for growth. `uint8` is usually enough for a state and `uint16` or `uint32` for error codes.
- Consumers must handle unknown values gracefully, because a newer producer may emit a code an older consumer does not recognize.

#### Optional Fields and Special Values

ROS 2 interface definitions have no optional fields or unions. Common patterns:

| Pattern | Example | Trade-off |
| --- | --- | --- |
| Presence flag | `bool has_goal` plus `geometry_msgs/Pose goal` | Simple, but the data field is always serialized |
| Bounded array of at most one | `geometry_msgs/Pose[<=1] goal` | Compact when absent, but less obvious to readers |
| NaN sentinel | `float64 temperature_c` documented as NaN when unavailable | Natural for floats, but consumers must check |
| Negative sentinel | Covariance element `[0] = -1` meaning "no estimate" | Established in `sensor_msgs/Imu`, but must be documented |
| Separate messages | `PlannerStatus` and `PlannerGoalStatus` | Cleanest, at the cost of more types |

Whatever you choose, document the sentinel. For range sensors, REP 117 defines `NaN`, `+Inf`, and `-Inf` semantics for invalid and out-of-range readings. Follow that REP rather than inventing alternatives.

#### Covariance

Standard pose and twist messages store a $6 \times 6$ covariance as a row-major `float64[36]`, ordered $(x, y, z, \text{rot}_x, \text{rot}_y, \text{rot}_z)$. The element for row $i$, column $j$ is at index $6i + j$. Follow the same layout in custom messages so that estimators and visualizers can interoperate.

#### Granularity and Cohesion

Design messages around data that is produced together and consumed together.

- **Group fields that must be mutually consistent.** `nav_msgs/Odometry` carries pose and twist together because they come from the same estimator at the same instant.
- **Separate data with different rates.** `sensor_msgs/Image` changes at the frame rate, while `CameraInfo` (calibration) changes rarely. Bundling them wastes bandwidth.
- **Separate static from dynamic data.** Publish static data once with `transient_local` durability instead of resending it every cycle.
- **Avoid "kitchen sink" messages.** If a consumer needs 3 of 40 fields, the message is probably two or three messages.
- **Avoid deep nesting.** Two or three levels of nested messages are usually enough. Deeper structures are hard to read and slow to construct.

#### State Messages Versus Event Messages

| Style | Description | Design implication |
| --- | --- | --- |
| State (snapshot) | Each message describes the full current state | Late joiners and lost messages are harmless; compatible with `transient_local` |
| Event (delta) | Each message describes a change | Requires reliable delivery and ordered processing; a late joiner cannot reconstruct state |

Prefer full-state messages for anything late joiners or dashboards might consume. Use events only for true occurrences (a button press, a fault trigger) and make them self-describing, including a timestamp.

#### Arrays of Structures Versus Parallel Arrays

| Approach | Example | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Array of structures | `Detection[] detections` | Self-describing and hard to desynchronize | More per-element overhead; less cache-friendly |
| Parallel arrays | `JointState`: `name[]`, `position[]`, `velocity[]`, `effort[]` | Compact; efficient for numeric processing | Length invariants must be documented and validated |

Default to arrays of structures for clarity. Choose parallel arrays for large numeric payloads or to match an established convention such as `sensor_msgs/JointState`. When you do, document that arrays have equal length (or may be empty) and validate this in consumers.

#### Strings and Structured Data

- Do not tunnel structured data through strings (JSON, YAML, comma-separated values). That bypasses type checking, introspection tools, bag-file tooling, and schema evolution mechanisms.
- Free-form text is appropriate for human-readable diagnostics and log-like fields. Put machine-readable information in typed fields.
- Use bounded strings (`string<=N`) when the size must be limited for real-time or embedded use.

### Size, Performance, and Real-Time Suitability

#### Serialization and Bandwidth

A topic's data rate for unicast delivery is approximately:

$$B = f \cdot S \cdot N_{\text{sub}}$$

where $f$ is the publish rate in Hz, $S$ is the serialized message size in bytes, and $N_{\text{sub}}$ is the number of remote subscribers. Multicast and shared-memory transports change this relationship, so measure on your actual RMW configuration.

**Example**

An uncompressed `rgb8` image at $1280 \times 720$ and 30 Hz:

$$S \approx 1280 \cdot 720 \cdot 3 = 2{,}764{,}800\ \text{bytes}, \qquad B = 30 \cdot 2{,}764{,}800 \approx 82.9\ \text{MB/s} \approx 664\ \text{Mbit/s}$$

per subscriber, before protocol overhead. A point cloud of 100,000 points at 16 bytes per point (four `float32` fields) and 10 Hz is $1.6\ \text{MB} \times 10 = 16\ \text{MB/s}$, or $128$ Mbit/s.

**Output**

These numbers show why raw high-rate sensor data should use compression (for example, image transport plugins), downsampling, region-of-interest cropping, or same-host transports. Do not rely on a network link to absorb them.

#### Type Classes and Zero-Copy Eligibility

| Class | Definition | Consequence |
| --- | --- | --- |
| Fixed-size (plain) | Only fixed-size fields, with no strings or unbounded or bounded sequences | Constant size; eligible for loaned-message and shared-memory zero-copy paths on RMW implementations that support them |
| Bounded | Contains bounded sequences or strings | Maximum size known; allows preallocation in real-time systems |
| Unbounded | Contains `string` or `T[]` | May allocate dynamically during serialization and deserialization |

- For control-loop or hard-real-time messages, prefer fixed-size types. If variable content is necessary, bound it.
- A bounded type is not the same as a fixed-size type. Zero-copy loaning generally requires fixed size [Unverified: confirm for your RMW and version].
- Bounded sequence limits are enforced by the type support layer. The generated C++ field is still a `std::vector`, so do not assume the container itself prevents overflow.
- Small messages published at high rates are cheaper to handle than occasional large ones. Large samples are fragmented at the DDS transport layer, and under best-effort delivery losing one fragment can lose the whole sample. Exact behavior depends on the RMW and its configuration.

#### Field Ordering and Types

- Choose `float32` for bulk data where precision is secondary (point clouds, images) and `float64` for physical quantities and anything accumulated or integrated.
- CDR aligns primitives to their natural size, so ordering fields from largest to smallest can reduce padding. The effect is usually small [Inference: measure before optimizing]. Prefer readability unless profiling shows a hot path.
- Do not use `uint64` and `int64` where `int32` suffices for large arrays.

### QoS as Part of the Interface

QoS is not carried in the message type, but incompatible QoS between publisher and subscriber prevents communication. Document the intended QoS with every topic.

| Data class | Typical profile | Reasoning |
| --- | --- | --- |
| High-rate sensor stream | `best_effort`, `volatile`, small depth (ROS 2 provides a sensor-data profile) | Prefer freshness; losing a sample is acceptable |
| Robot state or status | `reliable`, `volatile`, small depth | Consumers need dependable updates |
| Latest-value configuration or static data (maps, calibration) | `reliable`, `transient_local`, depth 1 | Late joiners receive the last sample |
| Commands | `reliable`, `volatile`, small depth | Commands should not be lost |
| Events | `reliable`, larger depth | Avoid missing occurrences |

These profiles are guidance, not mandates. Pair the profile with deadline or liveliness policies where staleness detection matters. Publishers offering a weaker QoS than a subscriber requests (for example, a best-effort publisher and a reliable subscriber) will not connect.

### Service Design Guidelines

- **Keep calls short and bounded.** A service handler should respond quickly. Move anything long-running to an action.
- **Return outcomes in the response.** A `bool success` plus `string message` pattern (as in `std_srvs/Trigger`) is the minimum. A machine-readable result code is better for programmatic handling.
- **Define error semantics explicitly.** State which failures are communicated in the response body and which should be treated as transport failures (timeouts, unavailable servers).
- **Make operations idempotent when practical.** Clients may retry on timeout, and a repeated call should not corrupt state.
- **Document preconditions and side effects.** State what must be true before the call and what changes afterward.
- **Use specific services over generic ones.** `std_srvs/Empty` and `SetBool` are convenient for prototypes, but custom types document intent and can grow.
- **Avoid giant requests and responses.** Large payloads are better exchanged through topics or files referenced by name.
- **Use names that describe operations.** `GetPlan`, `ResetMap`, and `SetMode` are clear. `Request` or `Process` are not.

**Example**

```text
# acme_amr_interfaces/srv/ResetMap.srv
# Clears the occupancy map held by the mapping node.
# Precondition: none. Idempotent: yes.

# Request
bool keep_static_layers false   # If true, only dynamic obstacle layers are cleared.
---
# Response
uint8 RESULT_OK=0
uint8 RESULT_BUSY=1             # A map update is in progress; retry later.
uint8 RESULT_FAILED=2           # See message for details.

uint8 result_code
string<=128 message             # Human-readable detail; may be empty on success.
```

### Action Design Guidelines

An action uses three services and two topics under the hood:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-label="Action interface decomposition (svg_diagram)">
<title>Action Interface Decomposition (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Action Interface Decomposition (svg_diagram)</text>
<rect x="30" y="50" width="150" height="250" rx="8" fill="#bfdbfe" stroke="#1e40af" />
<text x="105" y="180" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Action Client</text>
<rect x="580" y="50" width="150" height="250" rx="8" fill="#bbf7d0" stroke="#166534" />
<text x="655" y="180" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Action Server</text>
<line x1="182" y1="105" x2="578" y2="105" stroke="#374151" stroke-width="2" marker-end="url(#actarrow)" />
<text x="380" y="97" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">send_goal (service): goal in, accepted flag out</text>
<line x1="182" y1="155" x2="578" y2="155" stroke="#374151" stroke-width="2" marker-end="url(#actarrow)" />
<text x="380" y="147" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">cancel_goal (service)</text>
<line x1="182" y1="205" x2="578" y2="205" stroke="#374151" stroke-width="2" marker-end="url(#actarrow)" />
<text x="380" y="197" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">get_result (service): final status and result</text>
<line x1="578" y1="250" x2="182" y2="250" stroke="#374151" stroke-width="2" marker-end="url(#actarrow)" />
<text x="380" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">feedback (topic): progress updates</text>
<line x1="578" y1="285" x2="182" y2="285" stroke="#374151" stroke-width="2" marker-end="url(#actarrow)" />
<text x="380" y="277" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">status (topic): goal status array</text>
<text x="380" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Arrows point from sender to receiver</text>
</svg>

Design guidelines:

- **Goal.** Put everything the server needs to start the task in the goal, and include tolerances and options with sensible defaults. The framework assigns a goal UUID, so do not add your own unless the application needs a separate correlation key.
- **Result.** Always include a machine-readable outcome code and, if useful, a short message. The framework reports a terminal status (succeeded, aborted, canceled) separately, and the result contents on failure are whatever the server fills in. Design the result so it is meaningful in failure and cancellation cases too, such as reporting partial progress or the final pose reached.
- **Feedback.** Use it for periodic progress (percentage, remaining distance, current stage), not for bulk data or anything critical. Throttle feedback to a sensible rate.
- **Rejection.** A goal rejection carries no reason string in the standard protocol. If clients need to know why a goal was rejected, provide a validation service or use a result code on a separate path.
- **Cancellation.** Decide what cancellation means (stop in place, return to home, finish the current step) and document it.
- **Concurrency.** Specify whether the server accepts one goal at a time, queues goals, or preempts the active goal.
- **Naming.** Name the action for the operation (`NavigateToPose`, `FollowPath`, `Dock`).

**Example**

```text
# acme_amr_interfaces/action/NavigateToPose.action
# Drives the robot to a target pose. Single active goal; a new goal preempts the current one.

# Goal
geometry_msgs/PoseStamped pose          # Target pose; frame_id must be a valid TF frame.
float32 xy_goal_tolerance 0.1           # meters
float32 yaw_goal_tolerance 0.1          # radians
---
# Result
uint8 RESULT_SUCCESS=0
uint8 RESULT_BLOCKED=1                  # Path blocked, no recovery succeeded.
uint8 RESULT_TIMEOUT=2
uint8 RESULT_INVALID_GOAL=3
uint8 RESULT_INTERNAL_ERROR=4

uint8 result_code
string<=128 message
geometry_msgs/PoseStamped final_pose    # Last known pose, valid on success, abort, and cancel.
---
# Feedback
geometry_msgs/PoseStamped current_pose
builtin_interfaces/Duration elapsed_time
float32 distance_remaining              # meters; NaN if unknown
```

### Interface Evolution and Compatibility

ROS 2 has no built-in message migration mechanism. Treat each interface as a published API.

| Change | Safe? | Notes |
| --- | --- | --- |
| Adding, removing, reordering, or retyping a field | No | Changes the wire format and the type hash. [Inference: RMW layers use plain CDR without type-extensibility support, so do not assume mixed-version peers interoperate.] |
| Adding a constant | Mostly yes | Constants are not serialized, but the type description and hash change, so tooling may notice |
| Changing documented semantics (units, frames, meaning of a code) | No | Silent breakage; worse than a visible type change |
| Renaming a field | No | Breaks source compatibility and changes the type description |
| Changing default values | Source-level only | Does not change the wire format, but may change behavior |
| Adding a new message type | Yes | Does not affect existing consumers |

Strategies:

1. **Get the contract right early.** Review interfaces before widespread adoption.
2. **Introduce a new type instead of mutating an old one.** For example, create `PlannerStatus2` or place the new definition in a new package with a versioned name, and keep the old type through a deprecation period.
3. **Provide a translator node** that republishes old-type data in the new type during migration.
4. **Document deprecation.** Mark deprecated fields and types in comments and the changelog, and state the removal version.
5. **Use distribution-specific branches.** Release interface packages on per-distribution branches so each branch can keep a stable API.
6. **Be aware of type hashes.** REP 2011 defines type descriptions and hashes (RIHS) for detecting mismatched type versions. Newer distributions expose them in discovery information, for example in verbose topic info. Whether a mismatch blocks communication depends on the distribution and RMW [Unverified].
7. **Plan for recorded data.** Bag files store messages in the type's serialized form, so changing a type can make old recordings hard to replay without conversion tooling.

Use semantic versioning on the interface package. Any breaking change bumps the MAJOR version.

### Packaging Interfaces

Place interfaces in a dedicated package with no executable code, so consumers depend on the contract without pulling in implementations.

```text
acme_amr_interfaces/
├── CMakeLists.txt
├── package.xml
├── README.md
├── msg/
│   └── PlannerStatus.msg
├── srv/
│   └── ResetMap.srv
└── action/
    └── NavigateToPose.action
```

`CMakeLists.txt`:

```cmake
cmake_minimum_required(VERSION 3.8)
project(acme_amr_interfaces)

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(builtin_interfaces REQUIRED)
find_package(std_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(action_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/PlannerStatus.msg"
  "srv/ResetMap.srv"
  "action/NavigateToPose.action"
  DEPENDENCIES builtin_interfaces std_msgs geometry_msgs action_msgs
)

ament_export_dependencies(rosidl_default_runtime)

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()
endif()

ament_package()
```

`package.xml` essentials:

```xml
<buildtool_depend>ament_cmake</buildtool_depend>
<buildtool_depend>rosidl_default_generators</buildtool_depend>

<depend>builtin_interfaces</depend>
<depend>std_msgs</depend>
<depend>geometry_msgs</depend>
<depend>action_msgs</depend>

<exec_depend>rosidl_default_runtime</exec_depend>
<member_of_group>rosidl_interface_packages</member_of_group>
```

Guidelines:

- Depend only on other interface packages (and `rosidl` tooling). Do not depend on `rclcpp` or `rclpy`.
- Do not create cycles between interface packages. Place shared types in a lower-level package.
- To use generated C++ types inside the same package that defines them, link with the type-support target:

```cmake
rosidl_get_typesupport_target(cpp_typesupport_target ${PROJECT_NAME} "rosidl_typesupport_cpp")
target_link_libraries(my_target "${cpp_typesupport_target}")
```

- Prefer a separate package even for small projects, since splitting later forces a breaking namespace change.

#### Using Generated Types

```cpp
#include "acme_amr_interfaces/msg/planner_status.hpp"

using acme_amr_interfaces::msg::PlannerStatus;

PlannerStatus msg;
msg.header.stamp = node->now();
msg.state = PlannerStatus::STATE_PLANNING;
```

```python
from acme_amr_interfaces.msg import PlannerStatus

msg = PlannerStatus()
msg.header.stamp = node.get_clock().now().to_msg()
msg.state = PlannerStatus.STATE_PLANNING
```

### Documentation and Tooling

Every field comment becomes the primary documentation for consumers. Write comments that state units, frame, range, special values, and who sets the value.

Inspection commands:

```bash
ros2 interface list
ros2 interface package acme_amr_interfaces
ros2 interface show acme_amr_interfaces/msg/PlannerStatus
ros2 interface proto acme_amr_interfaces/msg/PlannerStatus
ros2 topic info /planner/status --verbose
```

`ros2 interface proto` prints a default-initialized example you can paste into `ros2 topic pub` or `ros2 service call`. Verbose topic info shows QoS and, in newer distributions, type hashes.

The package README should list, for each interface and endpoint, the type, QoS, rate, units, frame conventions, and error behavior:

| Endpoint | Kind | Type | QoS | Rate | Notes |
| --- | --- | --- | --- | --- | --- |
| `/planner/status` | Topic (published) | `acme_amr_interfaces/msg/PlannerStatus` | reliable, volatile, depth 5 | 2 Hz | State snapshot; `stamp` is the computation time |
| `/map/reset` | Service | `acme_amr_interfaces/srv/ResetMap` | default | on demand | Idempotent |
| `/navigate_to_pose` | Action | `acme_amr_interfaces/action/NavigateToPose` | default | on demand | Preempts the active goal |

Testing practices:

- Build the interface package in a clean CI environment on every supported distribution.
- Round-trip test serialization in the consuming package: construct a message, serialize and deserialize it, and compare.
- Write contract tests that check documented invariants (equal array lengths, normalized quaternions, valid state constants).
- Add a CI check that fails when an existing interface file changes without a version bump or an explicit approval [Inference: implement with a diff script or review rule; no standard tool is mandated].
- Test with large and empty arrays and with boundary values to confirm bounds and sentinel behavior.

### Worked Example: Redesigning a Status Message

**Example**

An initial design from a prototype:

```text
# BEFORE: PlannerInfo.msg
string status                 # "ok", "failed", "planning", sometimes "PLANNING"
float32 time                  # seconds? since when?
float32[] data                # x1,y1,x2,y2,... flattened path
string json_config            # parameters as JSON
bool has_goal
float64 goal_x
float64 goal_y
float64 goal_theta_deg
bool is_ok
bool is_failed
```

Problems:

| Issue | Consequence |
| --- | --- |
| String status with inconsistent values | Brittle comparisons; no way to enumerate valid states |
| `float32 time` with no reference | Ambiguous meaning; precision loss; no standard timestamp |
| Flattened `data` array | Undocumented layout; no frame; unusable by RViz |
| JSON in a string | No type checking; invisible to introspection |
| Separate goal fields with degrees | Reinvents `Pose`; non-SI angle unit |
| `is_ok` and `is_failed` | Allows both true or both false |

A redesign:

```text
# AFTER: acme_amr_interfaces/msg/PlannerStatus.msg
# Snapshot of the global planner's state. Published at about 2 Hz.
# header.stamp: time the status was computed. header.frame_id: unused (empty).
std_msgs/Header header

uint8 STATE_UNKNOWN=0
uint8 STATE_IDLE=1
uint8 STATE_PLANNING=2
uint8 STATE_EXECUTING=3
uint8 STATE_FAILED=4
uint8 state 0

# Error code, 0 means no error. Codes are defined by the planner package README.
uint16 error_code 0
string<=128 error_message               # Empty when error_code is 0.

# Duration of the most recent planning attempt.
builtin_interfaces/Duration planning_duration

# Active goal; empty when state is IDLE or UNKNOWN, one element otherwise.
geometry_msgs/PoseStamped[<=1] active_goal

# Current path in the frame given by path.header.frame_id; empty if none.
nav_msgs/Path path
```

Changes and their rationale:

1. Enumerated `state` with an `UNKNOWN` default replaces the free-form string and the two booleans.
2. A `Header` and `Duration` replace the ambiguous float time.
3. Standard `PoseStamped` and `nav_msgs/Path` replace the flattened array and separate goal fields. This brings frames, SI units, and RViz support.
4. A bounded array of at most one element models the optional goal.
5. Parameters are removed from the message and exposed as ROS parameters.

Verification:

```bash
colcon build --packages-select acme_amr_interfaces
source install/setup.bash
ros2 interface show acme_amr_interfaces/msg/PlannerStatus
```

**Output**

Abbreviated output of `ros2 interface show` (comments omitted):

```text
std_msgs/Header header
uint8 STATE_UNKNOWN=0
uint8 STATE_IDLE=1
uint8 STATE_PLANNING=2
uint8 STATE_EXECUTING=3
uint8 STATE_FAILED=4
uint8 state 0
uint16 error_code 0
string<=128 error_message
builtin_interfaces/Duration planning_duration
geometry_msgs/PoseStamped[<=1] active_goal
nav_msgs/Path path
```

### Anti-Patterns

| Anti-pattern | Problem | Remedy |
| --- | --- | --- |
| Primitive wrapper messages (`Float64`) for APIs | No semantic meaning, no units, no frame | Define or reuse a semantic message |
| Structured data in `string` (JSON, CSV) | No type safety or introspection | Use typed fields |
| Euler angles as the primary orientation | Singularities, ambiguous conventions | `Quaternion` or `Pose` |
| Float seconds for timestamps | Precision loss, no standard semantics | `builtin_interfaces/Time` and `Duration` |
| Several booleans encoding one state | Illegal combinations | A single enumerated field |
| No unknown value in an enumeration | Default-initialized message looks valid | Reserve `0` for unknown |
| Undocumented units, frames, or sentinels | Consumers guess incorrectly | Comment every field; follow REP 103, REP 105, and REP 117 |
| Mixed-rate data in one message | Wasted bandwidth | Split static, slow, and fast data |
| Delta-only state messages | Late joiners cannot reconstruct state | Publish full-state snapshots |
| Services for long-running work | Blocking clients and no cancellation | Use an action |
| Command/response topic pairs | Manual correlation | Use a service or action |
| Result messages meaningless on failure | Clients cannot diagnose problems | Include a result code and partial outcome |
| Interfaces inside node packages | Consumers inherit node dependencies | Dedicated interface package |
| Mutating a published type in place | Silent incompatibility | New type name or package and a deprecation period |
| Unbounded arrays in real-time paths | Dynamic allocation in the control loop | Bounded or fixed-size types |
| Per-element headers in large arrays | Overhead and redundancy | One header for the whole message |
| Undocumented QoS expectations | Publishers and subscribers fail to connect | Document QoS with each endpoint |
| Giant messages at high rates | Bandwidth saturation, fragmentation | Compression, downsampling, or shared memory |

### Interface Review Checklist

- Is the primitive right (topic, service, action, or parameter)?
- Does a standard interface already cover this data?
- Are type, field, and constant names consistent with the ROS 2 naming rules?
- Are all units SI, or explicitly named and documented where they are not?
- Are `frame_id` and `stamp` semantics defined?
- Are orientations quaternions, and is normalization documented?
- Do enumerations reserve `0` for unknown, with consumers tolerating unknown values?
- Are optional fields and sentinels explicit and documented?
- Does each message contain only data that is produced and consumed together?
- Are state messages full snapshots, with events used only for true occurrences?
- Are sizes bounded where real-time behavior matters, and are bandwidth estimates acceptable?
- Are service calls short and idempotent where possible, with explicit result codes?
- Do action results stay meaningful on abort and cancel, and are concurrency and cancel semantics documented?
- Are QoS expectations documented for each topic?
- Are interfaces in a dedicated package with no cyclic dependencies?
- Is there a versioning and deprecation policy, and does CI build the interfaces on all supported distributions?

**Key Points**

- An interface is a contract that includes names, QoS, units, frames, timing, and semantics, not just the `.msg` file.
- Choose the right primitive: topics for streams, services for short calls, actions for long-running cancelable tasks, parameters for configuration.
- Reuse standard messages by wrapping them. Follow REP 103 units and conventions, use `builtin_interfaces/Time` and `Duration`, and prefer quaternions.
- Model state with enumerated constants (reserving `0` for unknown), explicit optional-field patterns, and documented sentinel values.
- Design messages for cohesion: separate fast from slow data, prefer full-state snapshots, and avoid strings that carry structured data.
- Consider size and boundedness from the start. Estimate bandwidth with $B = f \cdot S \cdot N_{\text{sub}}$ and use fixed-size or bounded types where determinism or zero-copy matters.
- Give services and actions explicit result codes, make results meaningful on failure, and document preemption and cancellation.
- Treat every wire-level or semantic change as breaking. Introduce new types, deprecate old ones, and version the interface package.
- Keep interfaces in dedicated, logic-free packages, and document and test them as a public API.

**Conclusion**

Good interface design is mostly about discipline: reusing standard types, stating units and frames, choosing the right communication primitive, and keeping messages small, cohesive, and self-describing. Because many components and recorded datasets depend on these contracts, getting them right early and changing them deliberately is far cheaper than repairing a widely adopted interface later. A dedicated interface package, thorough field documentation, QoS guidance, versioning rules, and CI checks turn these guidelines into repeatable team practice.

**Related Topics**

- QoS profile design and compatibility debugging
- Package design and repository organization for interface packages
- REP 103, REP 105, and REP 117 in depth
- Type descriptions, type hashes (REP 2011), and interface introspection
- Service introspection and action debugging tools
- Zero-copy transport, loaned messages, and shared-memory RMW configuration
- Message filters and time synchronization across topics
- Bag file schema evolution and replay of legacy recordings
- `generate_parameter_library` and parameter schema design
- micro-ROS constraints on bounded message types
- Custom serialization, compression, and image or point-cloud transport plugins
- Interface bridging between ROS 2 and other middleware