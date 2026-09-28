## EtherNet/IP Architecture and CIP over Ethernet


### Overview

EtherNet/IP (Ethernet Industrial Protocol) is an industrial Ethernet protocol developed by ODVA (Open DeviceNet Vendors Association) that implements the Common Industrial Protocol (CIP) over standard TCP/IP and UDP transport. Unlike PROFINET, which bypasses the IP stack for its real-time channel, EtherNet/IP builds its entire communication model — both explicit (configuration/diagnostic) and implicit (cyclic I/O) messaging — on top of standard, unmodified TCP/UDP/IP, making it architecturally one of the more IT-network-friendly industrial Ethernet protocols.

### Key Points

- **CIP as the shared application layer**: CIP is a media-independent application-layer protocol also used by DeviceNet (over CAN) and ControlNet, meaning devices and application logic written for CIP share a common object-oriented data model across these networks — EtherNet/IP is specifically CIP transported over Ethernet/TCP/IP/UDP.
- **Object-oriented device model**: CIP represents device functionality as a collection of **Objects**, each with defined **Attributes** (data), **Services** (methods/actions that can be invoked), and **Behavior** (state model). Common objects include the Identity Object, Assembly Object (bundles I/O data for efficient exchange), and Connection Manager Object.
- **Explicit messaging (TCP)**: Used for non-time-critical, request/response communication such as configuration, parameter reads/writes, and diagnostics. Carried over standard TCP port 44818, using a client-server request/response model.
- **Implicit messaging (UDP)**: Used for time-critical, cyclic I/O data exchange between a Scanner (typically a PLC) and an Adapter (a field device), carried over UDP port 2222, using a producer-consumer model where data is broadcast/multicast at a configured Requested Packet Interval (RPI) rather than requiring per-transaction request/response overhead.
- **Producer-consumer model**: Rather than a strict master-slave polling model, CIP's producer-consumer model allows a device to produce data once, which multiple consumers can subscribe to (via multicast), reducing redundant network traffic when multiple controllers or monitoring devices need the same data.
- **Assembly objects for efficient I/O**: Rather than exchanging each data point as a separate CIP object interaction, devices bundle related I/O data into Assembly Objects, allowing a single cyclic implicit message to carry a device's entire I/O data set efficiently.
- **Reliance on standard Ethernet/IP infrastructure**: Because EtherNet/IP uses standard TCP/UDP/IP throughout (no dedicated non-IP real-time frame type as PROFINET RT uses), it can traverse standard IP routers and does not inherently require switches with any special industrial-protocol awareness — though QoS/802.1p prioritization and CIP Sync/Motion (an added determinism layer) are used in demanding applications.

### CIP Messaging Types Comparison

| Messaging Type | Transport | Purpose | Model |
| --- | --- | --- | --- |
| Explicit Messaging | TCP (port 44818) | Configuration, diagnostics, parameter access | Client-server, request/response |
| Implicit Messaging | UDP (port 2222) | Cyclic I/O data exchange | Producer-consumer, scheduled interval |

### EtherNet/IP Protocol Stack

```mermaid
graph TD
    A[CIP Application Layer<br/>Objects, Services, Assemblies] --> B{Message Type}
    B -->|Explicit Messaging| C[TCP - Port 44818<br/>Configuration/Diagnostics]
    B -->|Implicit Messaging| D[UDP - Port 2222<br/>Cyclic I-O Data]
    C --> E[Standard IP Layer]
    D --> E
    E --> F[Standard Ethernet - Full-Duplex Switched]
```

### CIP Object Model Structure

```mermaid
graph TD
    A[CIP Device] --> B[Identity Object<br/>Vendor ID, Device Type, Serial]
    A --> C[Assembly Object<br/>Bundled I-O Data Sets]
    A --> D[Connection Manager Object<br/>Manages I-O Connections]
    A --> E[Application-Specific Objects<br/>e.g., Motor Control, Analog I-O]
```

### Producer-Consumer vs. Traditional Master-Slave Polling

| Characteristic | Master-Slave Polling | CIP Producer-Consumer |
| --- | --- | --- |
| Data request pattern | Controller actively polls each device | Device produces data at configured interval |
| Multiple consumers of same data | Requires separate polls per consumer | Single multicast production, multiple subscribers |
| Network efficiency for shared data | Lower (redundant polling traffic) | Higher (single production, multicast delivery) |
| Typical use | Simple point-to-point I/O | Systems with multiple controllers/HMIs needing same data |

### Example: I/O Connection Establishment Workflow

1. **Scanner (PLC) initiates an explicit messaging session** with the target Adapter (field device) over TCP to establish initial communication and read the device's Identity Object for verification.
2. **Scanner requests establishment of an I/O connection**, specifying the target Assembly Object instance, the Requested Packet Interval (RPI), and connection type (point-to-point or multicast).
3. **Adapter accepts the connection request**, and the two devices transition to implicit messaging over UDP, exchanging cyclic I/O data at the configured RPI without further per-cycle request overhead.
4. **Connection monitoring**: Both devices monitor for connection timeout (based on a multiple of the RPI); if cyclic data is not received within the timeout window, the connection is flagged as faulted, and configured fault-state behavior (e.g., outputs go to a safe state) is applied. [Inference — exact fault-state behavior is configurable and vendor/application-specific.]

### Configuration Considerations

1. **Select RPI based on application responsiveness needs**: Similar to PROFINET's cycle time concept, RPI should be set based on the actual control loop requirement rather than defaulted to the fastest possible value, to avoid unnecessary network bandwidth consumption.
2. **Plan multicast traffic carefully in switched networks**: Because implicit messaging commonly uses multicast, switches should support IGMP snooping to avoid flooding multicast I/O traffic to all ports unnecessarily.
3. **Reserve TCP port 44818 and UDP port 2222 in firewall/security configurations**: When EtherNet/IP traffic crosses a segmented network boundary (e.g., into a monitoring VLAN), firewall rules must explicitly permit these ports for the protocol to function.
4. **Consider CIP Sync/Motion for high-determinism applications**: Base EtherNet/IP implicit messaging provides good but not IRT-level determinism; CIP Sync (based on IEEE 1588 PTP) and CIP Motion extend the protocol for applications requiring tighter synchronization.

### Conclusion

EtherNet/IP's architecture — building the CIP object model entirely on top of standard TCP/UDP/IP — distinguishes it from PROFINET's approach of bypassing the IP stack for real-time traffic, giving EtherNet/IP strong native compatibility with standard IT networking infrastructure and routability, at the cost of relying on UDP-based implicit messaging (rather than dedicated Layer 2 framing) for its cyclic I/O determinism. The producer-consumer model and object-oriented CIP data structure provide an efficient, extensible foundation shared across ODVA's broader CIP-based network family.

**Related Topics**

- CIP Sync and CIP Motion for Synchronized Applications
- Assembly Object Configuration and I/O Data Mapping
- IGMP Snooping for Multicast Traffic Management
- DeviceNet and ControlNet as Related CIP Networks
- EtherNet/IP Network Security and Firewall Configuration
- Requested Packet Interval (RPI) Tuning and Network Load Planning