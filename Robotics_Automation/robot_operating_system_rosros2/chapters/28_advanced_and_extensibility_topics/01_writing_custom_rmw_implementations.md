## Writing Custom RMW Implementations

### Overview

RMW (ROS Middleware) is the abstraction layer in ROS 2's architecture that decouples the core client library (`rcl`, and by extension `rclcpp`/`rclpy`) from any specific middleware implementation. Writing a custom RMW implementation means providing a concrete implementation of the RMW interface that allows ROS 2 to run over a middleware other than the standard DDS vendors (Fast DDS, Cyclone DDS, Connext) — for example, a custom transport for specialized hardware, a non-DDS protocol like Zenoh, or a purpose-built middleware for a constrained environment. This is an advanced extensibility topic relevant to middleware developers rather than typical application-level ROS 2 development.

### The RMW Abstraction Layer

```mermaid
flowchart TD
    A[Application Code] --> B[rclcpp / rclpy]
    B --> C[rcl - Common C API]
    C --> D[rmw - Abstract Interface]
    D --> E1[rmw_fastrtps_cpp]
    D --> E2[rmw_cyclonedds_cpp]
    D --> E3[rmw_connextdds]
    D --> E4[Custom RMW Implementation]
    E1 --> F1[Fast DDS]
    E2 --> F2[Cyclone DDS]
    E3 --> F3[RTI Connext]
    E4 --> F4[Custom Middleware / Transport]
```

The RMW layer defines a stable C API (function signatures, data structures) that `rcl` calls into for every middleware-dependent operation: node creation, publisher/subscriber creation, message publish/take, service call/response, QoS policy application, and discovery/graph introspection. Any middleware implementing this interface can be selected at runtime via the `RMW_IMPLEMENTATION` environment variable, without requiring changes to application code written against `rclcpp`/`rclpy`.

### Why Write a Custom RMW

- **Non-DDS middleware integration**: Bridging ROS 2 onto a fundamentally different pub/sub or messaging technology (e.g., Zenoh, a project which has an active RMW implementation effort within the ROS 2 ecosystem) rather than working within DDS's protocol assumptions.
- **Specialized hardware transport**: Extremely resource-constrained or hardware-specific transports (custom backplane buses, proprietary radio links) that don't map naturally onto any existing DDS vendor's transport options.
- **Research and experimentation**: Academic or research contexts exploring alternative middleware designs (different discovery mechanisms, novel QoS models) benefit from a working RMW implementation as a testbed within the existing ROS 2 ecosystem rather than building an entirely separate framework.
- **Licensing or certification requirements**: Some domains (e.g., certain safety-critical or export-controlled contexts) may require middleware from a specific vendor or with specific certification properties not met by existing RMW implementations.

### Core RMW Interface Responsibilities

A conforming RMW implementation must provide functions covering several functional areas, typically organized as a shared library exposing a defined C symbol set that `rcl` dynamically loads at runtime:

- **Node and context management**: `rmw_create_node`, `rmw_destroy_node`, `rmw_init`, `rmw_shutdown` — lifecycle management for participants in the middleware's communication domain.
- **Publisher/subscriber operations**: `rmw_create_publisher`, `rmw_publish`, `rmw_create_subscription`, `rmw_take` — the core pub/sub data path.
- **Service/client operations**: `rmw_create_service`, `rmw_send_response`, `rmw_create_client`, `rmw_send_request`, `rmw_take_response` — request/response semantics.
- **QoS mapping**: Translating ROS 2's abstract QoS policy struct (`rmw_qos_profile_t` — reliability, durability, history, depth, deadline, liveliness) onto whatever concepts the underlying middleware supports, including deciding how to handle QoS policies the middleware cannot natively express.
- **Graph introspection**: `rmw_get_node_names`, `rmw_count_publishers`, `rmw_count_subscribers`, and related functions supporting `ros2 node list`, `ros2 topic info`, and similar CLI/API introspection tools.
- **Serialization**: `rmw_serialize`/`rmw_deserialize`, converting between the in-memory ROS 2 message representation and the middleware's wire format (which may or may not be CDR, depending on the underlying transport).
- **Event handling**: QoS event callbacks (`rmw_event_t` and related), covering deadline missed, liveliness lost, and similar DDS-inherited QoS event concepts that a non-DDS middleware may need to synthesize or approximate.

### Reference Implementations as Templates

Existing open-source RMW implementations (`rmw_fastrtps_cpp`, `rmw_cyclonedds_cpp`) serve as the practical reference for the interface's expected behavior, since the formal specification is expressed primarily through the header files and the reference implementations' conformance to ROS 2's test suite rather than a fully independent prose specification. A new implementation typically studies one of these as a structural template, particularly for:

- How `rmw_qos_profile_t` fields are expected to map onto middleware-specific configuration.
- Expected error handling and return code conventions (`rmw_ret_t` values) across the interface.
- How the implementation's internal type-support mechanism integrates with `rosidl`-generated message code (since messages are generated per-interface-package independent of any specific RMW, and the RMW must know how to serialize/access their generated in-memory layout).

### Type Support and rosidl Integration

ROS 2 messages are generated by `rosidl` from `.msg`/`.srv`/`.action` definitions into language-specific structures, independent of any particular RMW. A custom RMW must integrate with this generated code via the `rosidl_typesupport` mechanism — a per-RMW-implementation "typesupport" library that knows how to introspect and serialize the generated message structures for that specific middleware's wire format:

```mermaid
flowchart LR
    A[.msg Definition] --> B[rosidl_generate_interfaces]
    B --> C[Generated C/C++ Struct]
    C --> D[rosidl_typesupport_introspection]
    D --> E[Custom RMW Typesupport Library]
    E --> F[Middleware-Specific Serialization]
```

This is a substantial part of the implementation effort: a new RMW generally needs a corresponding `rosidl_typesupport_<rmw_name>` package capable of generating or interpreting the serialization code for every message type used by applications running on it, either via code generation (as Fast DDS/Cyclone DDS's typesupport packages do, generating CDR serialization code per message type) or via runtime introspection.

### Build System Integration

A custom RMW implementation integrates into the `ament_cmake`/`colcon` build ecosystem as an ordinary ROS 2 package, but requires specific `package.xml` metadata (the `rmw_implementation` group dependency) so that `rclcpp`/`rclpy` and the `ros2` CLI tools recognize it as a selectable middleware:

```xml
<package format="3">
  <name>rmw_custom_impl</name>
  <buildtool_depend>ament_cmake</buildtool_depend>
  <depend>rmw</depend>
  <depend>rosidl_typesupport_interface</depend>
  <member_of_group>rmw_implementation_packages</member_of_group>
</package>
```

Selecting the implementation at runtime:

```bash
export RMW_IMPLEMENTATION=rmw_custom_impl
ros2 run my_package my_node
```

### Testing and Conformance

- **`rmw` interface test suite**: The ROS 2 core repositories include a shared test suite exercising the RMW interface's expected behavior (publisher/subscriber creation, QoS handling, graph introspection) that a new implementation should pass to be considered functionally conformant.
- **Cross-vendor interoperability testing**: Since ROS 2 applications should ideally work unmodified regardless of which RMW is selected, testing common application patterns (standard demos, `talker`/`listener` examples) against the new implementation validates baseline compatibility.
- **QoS fidelity testing**: Because not all middleware naturally supports the full DDS-derived QoS policy set, testing should explicitly identify which QoS policies the new implementation fully supports, partially supports, or cannot support, and document this clearly for users rather than silently ignoring unsupported policies.

### Design Decisions Specific to Non-DDS Middleware

When the underlying middleware is not DDS-based (e.g., a Zenoh-style pub/sub system or a custom transport), several RMW-layer design decisions require particular care:

- **Discovery mapping**: DDS's discovery protocol has specific semantics (participant/endpoint discovery, built-in discovery topics) that a non-DDS middleware's own discovery mechanism must be mapped onto, or an equivalent discovery layer built specifically for RMW purposes.
- **QoS policy approximation**: Policies like `DEADLINE`, `LIVELINESS`, and `DURABILITY` are DDS-specific concepts; a non-DDS middleware's RMW must either implement equivalent behavior itself (adding complexity within the RMW layer) or explicitly document these policies as unsupported.
- **Wire format**: DDS implementations typically use CDR (Common Data Representation) as their serialization format; a non-DDS RMW is free to choose its own wire format, but must ensure `rmw_serialize`/`rmw_deserialize` correctly round-trip ROS 2 message data through whatever format it selects.

### Common Pitfalls

- Underestimating the scope of `rosidl_typesupport` integration — treating RMW implementation as solely a transport/pub-sub problem while overlooking the substantial serialization/type-support code generation work required for every message type used by applications.
- Incomplete QoS support without clear documentation, leading application developers to assume a QoS policy is honored when the implementation silently ignores or approximates it.
- Skipping the shared RMW interface test suite and discovering interface non-conformance only when specific `rclcpp`/`rclpy` features (introspection tools, certain QoS event callbacks) fail unpredictably in downstream applications.
- Tight coupling between the RMW implementation and a specific application's message types, rather than building a general-purpose implementation capable of handling arbitrary `rosidl`-generated interfaces.

**Related Topics**

- DDS QoS Policies Deep Dive
- `rosidl` and Message Type Generation
- Zenoh as an Alternative ROS 2 Middleware
- Latency and Throughput Optimization
- SROS2 and DDS-Security Architecture
- ROS 2 Client Library Architecture (`rcl`, `rclcpp`, `rclpy`)
- Multi-RMW Interoperability Testing