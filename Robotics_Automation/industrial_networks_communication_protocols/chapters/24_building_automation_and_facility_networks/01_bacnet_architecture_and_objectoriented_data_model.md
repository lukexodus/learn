## BACnet Architecture and Object-Oriented Data Model


### Overview

BACnet (Building Automation and Control Networks), standardized as ISO 16484-5 and ASHRAE 135, is the dominant open protocol for interoperable building automation systems, encompassing HVAC, lighting control, fire detection, access control, and building energy management. Its defining architectural contribution is an **object-oriented data model**: every controllable or monitorable point in a building system is represented as a standardized object with defined properties, allowing devices from different manufacturers to expose functionally equivalent data in a consistent, self-describing structure regardless of the underlying vendor implementation.

### The Object-Oriented Data Model

**Key Points**

- Every piece of data or functionality in a BACnet device — a temperature sensor reading, a damper position command, a schedule, a trend log — is represented as a **BACnet Object**, uniquely identified within a device by an **Object Identifier** combining an Object Type and an Instance Number
- Each object exposes a defined set of **Properties**, standardized per object type, that together describe its current state, configuration, and behavior; properties are read and written using standardized services rather than vendor-specific register maps (a direct contrast to protocols like Modbus, where register meanings require external documentation)
- This model means a BACnet client can discover, interpret, and interact with an unfamiliar device's data points using only the standard's published object/property definitions, without needing vendor-specific configuration files, provided the device correctly implements the standard

### Standard Object Types

| Object Type | Purpose |
| --- | --- |
| Analog Input (AI) | Represents a read-only analog value (e.g., a temperature sensor) |
| Analog Output (AO) | Represents a controllable analog value (e.g., a valve position command) |
| Analog Value (AV) | A general-purpose analog value, often used for setpoints or calculated values |
| Binary Input (BI) | A read-only two-state value (e.g., a status contact) |
| Binary Output (BO) | A controllable two-state value (e.g., a fan start/stop command) |
| Binary Value (BV) | A general-purpose two-state value |
| Multi-State Input/Output/Value | Values with more than two discrete states (e.g., a fan speed selector) |
| Schedule | Defines time-based property value changes (occupied/unoccupied schedules) |
| Calendar | Defines special dates (holidays) referenced by schedules |
| Trend Log | Stores historical samples of another object's property over time |
| Device | A mandatory object present in every BACnet device, describing the device itself |
| Notification Class | Defines alarm routing and notification behavior |
| Loop | Represents a control loop (e.g., PID) for advanced control applications |

**Key Points**

- The **Device object** is mandatory in every compliant BACnet device and serves as the entry point for device discovery, exposing properties such as the device's vendor identifier, application software version, and the list of objects it contains
- The distinction between Input, Output, and Value variants of Analog/Binary/Multi-State objects reflects the physical role: Inputs are read-only from the field, Outputs drive physical actuators (and support priority-based command arbitration), and Values are general-purpose data points not directly tied to physical I/O

### Core Object Properties

**Key Points**

- **Present_Value**: the most fundamental property on most object types, representing the object's current value (a temperature reading, a command state, etc.)
- **Status_Flags**: a standardized 4-bit flag set (In_Alarm, Fault, Overridden, Out_Of_Service) present on most objects, giving any client a consistent way to assess an object's health without needing type-specific status interpretation logic
- **Reliability**: indicates whether the underlying physical sensor/actuator data can be trusted (e.g., detecting an open or shorted sensor circuit), distinct from Status_Flags' more general alarm/fault indication
- **Out_Of_Service**: when set, decouples Present_Value from the physical input/output, allowing an operator or test tool to manually force a value for testing or commissioning without physical field interference

### The Priority Array and Command Prioritization

```mermaid
flowchart TB
    P1["Priority 1: Manual Life Safety"]
    P2["Priority 2: Automatic Life Safety"]
    P3["Priority 3-7: (Reserved/Available)"]
    P4["Priority 8: Manual Operator"]
    P5["Priority 9-15: (Available for BAS Logic)"]
    P6["Priority 16: Default Value"]
    P1 --> RESULT[Present_Value = Highest Active Non-Null Priority]
    P2 --> RESULT
    P4 --> RESULT
    P6 --> RESULT
```

**Key Points**

- Commandable objects (typically Outputs) implement a **Priority Array** of 16 slots, each of which can independently hold a command value or remain null (uncommanded); the effective Present_Value is determined by the highest-priority (lowest-numbered) slot currently holding a non-null value
- This mechanism allows multiple systems or operators to simultaneously "vote" on a commandable point without conflict — a life-safety override at Priority 1 will take precedence over a normal operator command at Priority 8, and both take precedence below Priority 16's Relinquish_Default value, which acts as the fallback when no other priority is active
- The standard reserves specific priority levels for defined purposes (notably Priority 1 for manual life-safety and Priority 6 conventionally used for minimum on/off/value constraints in some implementations), while other levels are available for general building automation logic, giving system integrators a structured yet flexible arbitration scheme

### Services: How Clients Interact with Objects

**Key Points**

- **ReadProperty / WriteProperty**: the fundamental services for reading or writing a single property of a single object, the most commonly used services in routine BAS operation
- **ReadPropertyMultiple / WritePropertyMultiple**: batch variants allowing multiple properties (potentially across multiple objects) to be read or written in a single request, reducing network overhead compared to repeated single-property calls
- **Who-Is / I-Am**: device discovery services; a client broadcasts Who-Is and compliant devices respond with I-Am, announcing their Device Object Identifier and network address, forming the basis of automatic network discovery
- **Who-Has / I-Have**: object discovery services, allowing a client to locate which device contains an object with a given name or identifier
- **Change of Value (COV) Subscription**: allows a client to subscribe to an object and receive unsolicited notifications only when its value changes by more than a defined increment, reducing polling overhead compared to continuous ReadProperty polling
- **Alarm and Event services (AcknowledgeAlarm, ConfirmedEventNotification)**: support standardized alarm generation, routing, and operator acknowledgment workflows tied to Notification Class objects

### Network Layer and Data Link Options

**Key Points**

- BACnet's application and network layers are transport-agnostic, supporting multiple data link options historically and currently: **BACnet/IP** (encapsulated over UDP/IP, the dominant modern deployment choice), **BACnet MS/TP** (Master-Slave/Token-Passing over RS-485, common for lower-cost field-level controllers), **BACnet Ethernet** (direct 802.3 framing, largely legacy), and **BACnet/SC (Secure Connect)**, a newer TLS-based secure transport addressing cybersecurity gaps in earlier data link options
- **BACnet/IP** uses a **BACnet Broadcast Management Device (BBMD)** to handle broadcast message distribution across IP subnets (since UDP broadcasts do not natively cross routed IP boundaries), a necessary architectural element for multi-subnet BACnet/IP deployments to maintain device discovery and COV notification behavior across the full network
- **MS/TP** networks use a token-passing scheme over RS-485 to arbitrate access among typically lower-cost, lower-bandwidth field controllers (VAV boxes, unit controllers), commonly bridged to a BACnet/IP backbone via a router device
- Interoperability between different data link types is achieved via **BACnet routers**, which forward network-layer messages between, for example, an MS/TP field segment and an IP backbone, using BACnet's own network-layer addressing (Network Number + MAC address) independent of the underlying data link technology

### BACnet/SC: Secure Connect

**Key Points**

- BACnet/SC, a more recent addition to the standard, replaces the historically unencrypted, unauthenticated nature of BACnet/IP and MS/TP communication with a TLS-based, certificate-authenticated architecture, using a hub-and-spoke or direct-connection topology over standard WebSocket/TLS transport
- This addresses a widely recognized security gap in legacy BACnet deployments, where BACnet/IP traffic traveling in plaintext over building networks (and, in poorly segmented installations, potentially reachable from broader IT networks) presented a meaningful attack surface for unauthorized monitoring or control
- [Unverified] The pace and extent of BACnet/SC adoption across the installed base of building automation equipment varies significantly by vendor and project vintage; legacy BACnet/IP and MS/TP networks remain widespread, and current security posture for a specific facility should be assessed against its actual deployed data link technology rather than assumed to include BACnet/SC by default

### Example: Reading an Analog Input's Present_Value



```
Service: ReadProperty
Object Identifier: Analog Input, Instance 3 (AI:3)
Property Identifier: Present_Value

Request:  BACnet-Confirmed-Request (ReadProperty)
          objectIdentifier = (analog-input, 3)
          propertyIdentifier = present-value

Response: BACnet-Confirmed-ComplexACK
          objectIdentifier = (analog-input, 3)
          propertyIdentifier = present-value
          propertyValue = REAL 21.7   (e.g., degrees Celsius)
```

**Key Points**

- This request/response pattern, using standardized object and property identifiers rather than a vendor-specific register address, is the practical mechanism underlying BACnet's cross-vendor interoperability claim: any compliant client library can construct this exact request against any compliant AI object on any manufacturer's device

### Integration and System Design Considerations

- **BACnet Testing Laboratory (BTL) certification** provides third-party verification that a device correctly implements its claimed **BIBBs (BACnet Interoperability Building Blocks)** and **device profile** (e.g., B-AAC, B-BC), giving integrators a documented basis for interoperability expectations beyond a vendor's self-declared conformance
- **PICS (Protocol Implementation Conformance Statement)** documents, published by device manufacturers, declare exactly which object types, properties, and services a specific device supports, since the BACnet standard permits considerable implementation flexibility (not every device implements every optional object type or service) and PICS review is a standard step in multi-vendor system integration planning
- Large multi-vendor BAS integrations commonly combine MS/TP field segments (cost-sensitive VAV/unit-level controllers) with a BACnet/IP backbone connecting building-level and campus-level supervisory controllers, with routers and BBMDs architected to maintain full network-wide discovery and alarm/COV propagation

**Next Steps**

- BACnet/SC Deployment and Certificate Management Architecture
- BTL Certification, BIBBs, and Device Profiles in Depth
- Modbus versus BACnet: Protocol Comparison for Building Automation
- KNX and LonWorks as Alternative Building Automation Protocols
- Building Automation Network Segmentation and Cybersecurity Hardening
- Trend Logging, Alarm Management, and Historical Data Architecture in BAS