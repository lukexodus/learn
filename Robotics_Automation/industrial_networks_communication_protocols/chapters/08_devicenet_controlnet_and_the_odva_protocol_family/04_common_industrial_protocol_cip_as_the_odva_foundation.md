## Common Industrial Protocol (CIP) as the ODVA Foundation


### Overview

The Common Industrial Protocol (CIP) is the shared application-layer object model underlying every network in the ODVA protocol family — DeviceNet, ControlNet, and EtherNet/IP. CIP defines a single, consistent way to represent device data, exchange it in real time, and configure devices remotely, entirely independent of which physical/data-link transport carries the messages. This abstraction is what allows a CIP-conformant device's data model to remain conceptually identical whether it communicates over CAN-based DeviceNet, CTDMA-based ControlNet, or standard Ethernet-based EtherNet/IP; only the underlying transport mapping changes.

### CIP's Layered Position

```mermaid
flowchart TD
    A["CIP Application Layer<br/>(Object Model: Classes, Instances, Attributes, Services)"] --> B["CIP Transport Mapping"]
    B --> C["DeviceNet: CAN Data Link<br/>(Bitwise Arbitration)"]
    B --> D["ControlNet: CTDMA<br/>(Scheduled Time Slots)"]
    B --> E["EtherNet/IP: Standard Ethernet<br/>(TCP/IP + UDP/IP encapsulation)"]
```

Because CIP itself carries no assumptions about the underlying medium's access method, timing guarantees, or maximum frame size, each transport mapping defines how CIP's messages are fragmented, addressed, and scheduled for that specific medium — DeviceNet fragments CIP messages into 8-byte CAN frames using its fragmentation protocol, ControlNet places them into scheduled or unscheduled time slots, and EtherNet/IP encapsulates them within TCP or UDP packets.

### The CIP Object Model

CIP organizes all device functionality into **Objects**, each an instance of a **Class**, addressed by three components:

| Addressing Component | Description |
| --- | --- |
| Class ID | Identifies the object type (e.g., Identity Object, Assembly Object, AC/DC Drive Object) |
| Instance ID | Identifies a specific instance of that class within the device (Instance 0 typically holds class-level attributes) |
| Attribute ID | Identifies a specific data value or property within that instance |

Each object additionally exposes a set of **Services** — defined operations that can be invoked on it, such as `Get_Attribute_Single`, `Set_Attribute_Single`, or `Reset`. This Class/Instance/Attribute/Service model is conceptually parallel to CANopen's Index/Sub-index Object Dictionary addressing, but organized as an object-oriented class hierarchy with defined behaviors (services) rather than a flat indexed value table.

### Required CIP Objects

Every CIP-conformant device, regardless of transport network, must implement a baseline set of objects:

| Object | Class ID | Purpose |
| --- | --- | --- |
| Identity Object | 0x01 | Vendor ID, device type, product code, serial number, device status |
| Message Router Object | 0x02 | Routes incoming explicit messages to the appropriate target object |
| Connection Manager Object | 0x06 | Manages establishment and teardown of I/O and explicit Connections |
| Assembly Object | 0x04 | Aggregates data from multiple objects/attributes into a single addressable block for efficient I/O exchange |

The Assembly Object is particularly significant for I/O performance: rather than exchanging each data point as a separate connection, a device's Assembly Object packs multiple related attributes (e.g., all discrete input bits, or a drive's speed feedback plus status word) into one contiguous data block, transmitted as a single I/O connection — directly reducing the number of connections and messages needed for a given amount of process data.

### Application-Specific (Device Profile) Objects

Beyond the required baseline, CIP defines standardized **Device Profiles** — object sets specific to a device class, ensuring interoperable behavior across vendors implementing the same profile:

| Device Profile | Governs |
| --- | --- |
| AC/DC Drive | Speed/torque control objects for motor drives |
| Discrete I/O | Standard object structure for digital input/output modules |
| Position Controller | Motion control axis objects |
| Semiconductor | Process objects specific to semiconductor manufacturing equipment |

This mirrors the role CANopen's device profiles (CiA 401, 402, 404, etc.) play within the CANopen ecosystem — both systems standardize a device-class's object structure so that a controller can interoperate with drives, I/O modules, or sensors from different vendors without vendor-specific programming, provided all devices conform to the same profile.

### Implicit versus Explicit Messaging

CIP defines two fundamental messaging categories, both transport-independent in concept though implemented differently per network:

| Messaging Type | Confirmation | Typical Content | Transport Mapping Example |
| --- | --- | --- | --- |
| Implicit (I/O) | Unconfirmed, real-time | Cyclic or event-driven process data via pre-established Connections | DeviceNet Group 1/2 identifiers; ControlNet scheduled slots; EtherNet/IP UDP/IP multicast or unicast |
| Explicit | Confirmed request/response | Configuration, diagnostics, one-time parameter access | DeviceNet Group 2/3 identifiers; ControlNet unscheduled slots; EtherNet/IP TCP/IP |

This Implicit/Explicit split is the conceptual ancestor of the same real-time-versus-configuration distinction found throughout industrial fieldbus design — directly comparable to CANopen's PDO (unconfirmed, real-time) versus SDO (confirmed, addressable) distinction, despite the two protocol families being independently developed.

### Connection Objects and the Connection Manager

All CIP data exchange, whether Implicit or Explicit, flows through a **Connection** — a logical, pre-established communication relationship between a producer and consumer, managed by each device's Connection Manager Object. A Connection encapsulates:

- The Class/Instance/Attribute (or Assembly Object instance) being exchanged
- The production trigger (cyclic, change-of-state, application-triggered, etc.)
- Timing parameters (Requested Packet Interval, timeout multipliers)
- The specific transport-layer addressing needed on the underlying network (a CAN identifier for DeviceNet, a scheduled slot for ControlNet, a UDP multicast group for EtherNet/IP)

```mermaid
sequenceDiagram
    participant App as Application (Controller)
    participant CM as Connection Manager Object
    participant Dev as Target Device
    App->>CM: Forward_Open request (Class/Instance, RPI, connection type)
    CM->>Dev: Establish Connection Object instance
    Dev-->>CM: Forward_Open response (connection established)
    CM-->>App: Connection ID returned for ongoing I/O use
    Note over App,Dev: Subsequent Implicit I/O data flows using the established Connection
```

The `Forward_Open`/`Forward_Close` service pair, defined by the Connection Manager Object, is the transport-independent mechanism for establishing and tearing down Connections — the same conceptual operation regardless of whether the resulting Connection will ultimately run over CAN, CTDMA, or Ethernet.

### Electronic Data Sheets (EDS Files)

CIP devices are typically described to configuration and engineering tools via an **Electronic Data Sheet (EDS)** — a standardized text file listing a device's supported objects, parameters, and I/O Assembly configurations. EDS files serve a role analogous to CANopen's Electronic Data Sheet (also called EDS in CANopen, though a distinct file format) or Device Description files, allowing generic configuration tools to present a vendor-specific device's parameters without requiring custom software for every device model.

### CIP Safety and CIP Motion Extensions

Beyond the base CIP object model, ODVA defines specialized CIP extensions for particular application domains:

- **CIP Safety** — adds safety-rated communication objects and a black-channel safety protocol layered over standard CIP transports, enabling functional-safety-rated I/O (e.g., emergency stops, safety-rated drives) to coexist with standard control traffic on the same physical network.
- **CIP Motion** — extends CIP with objects and services specifically for coordinated, synchronized multi-axis motion control, typically deployed over EtherNet/IP given its higher bandwidth and lower jitter characteristics compared to DeviceNet. [Inference: while CIP Motion is most commonly associated with EtherNet/IP deployments in current industrial practice, the underlying object model is transport-layer-independent per CIP's general design philosophy.]

**Key Points**

- CIP is the invariant application-layer contract across DeviceNet, ControlNet, and EtherNet/IP; only the transport mapping changes between networks.
- The Class/Instance/Attribute/Service addressing model, combined with required objects like Identity, Message Router, Connection Manager, and Assembly, forms the baseline every CIP device must implement.
- The Implicit/Explicit messaging split is architecturally the same real-time-versus-configuration separation found in CANopen's PDO/SDO model, arrived at independently within a different protocol family.
- Connections, established via Forward_Open, are the fundamental transport-independent abstraction underlying all CIP data exchange.

### Related Topics

- DeviceNet Architecture and CAN-Based Foundation
- DeviceNet Connection Types and I/O Messaging
- ControlNet Architecture and Deterministic Scheduling
- EtherNet/IP and CIP over Standard Ethernet
- CIP Safety and Black-Channel Safety Communication
- CANopen Application Layer and Object Dictionary