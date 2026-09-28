## Implicit and Explicit Messaging

### Overview

Implicit and Explicit messaging are the two fundamental CIP (Common Industrial Protocol) communication mechanisms used within EtherNet/IP, each optimized for a different communication need — explicit messaging for flexible, self-describing, non-time-critical request/response transactions, and implicit messaging for efficient, low-overhead, time-critical cyclic data exchange. Understanding the distinction is foundational to configuring, troubleshooting, and optimizing any EtherNet/IP network.

### Key Points

- **Explicit messaging — general-purpose, self-describing**: Explicit messages carry both the data and a description of what to do with it (the CIP Service Code, Class, Instance, and Attribute being addressed), making each message self-contained and interpretable without prior configuration agreement between sender and receiver. This flexibility comes at the cost of higher per-message overhead.
- **Explicit messaging transport and use cases**: Carried over TCP (port 44818), used for device configuration, parameter reads/writes, firmware updates, diagnostic queries, and any interaction where flexibility and self-description matter more than raw throughput or determinism.
- **Implicit messaging — pre-configured, minimal overhead**: Implicit messages contain only the raw data payload; the meaning of that data (which Assembly Object, which attributes, what format) is established once during connection setup, so each subsequent cyclic message need not re-describe its content, substantially reducing per-message overhead.
- **Implicit messaging transport and use cases**: Carried over UDP (port 2222), used exclusively for cyclic, time-critical I/O data exchange between a Scanner (controller) and Adapter (field device) at a configured Requested Packet Interval (RPI).
- **Connection-oriented nature of implicit messaging**: Unlike explicit messaging's per-transaction request/response model, implicit messaging requires an established CIP Connection (created via an explicit messaging Forward Open service request) before cyclic data can flow — the connection defines the Assembly Object instance, RPI, and connection type up front.
- **Trigger mechanism differences**: Explicit messages are typically triggered by application logic (e.g., a PLC program explicitly requesting a parameter read) or by engineering tool actions (e.g., a configuration download), while implicit messages flow automatically and continuously once the connection is established, without per-cycle application intervention.
- **Reliability characteristics**: Explicit messaging, riding on TCP, benefits from TCP's built-in retransmission and ordered delivery guarantees. Implicit messaging, riding on UDP, does not have built-in retransmission — instead, CIP's own connection timeout mechanism (based on a multiple of the RPI) detects lost cyclic data and flags the connection as faulted rather than relying on transport-layer retransmission, since retransmitting old cyclic data would be meaningless for real-time control.

### Explicit vs. Implicit Messaging Comparison

| Characteristic | Explicit Messaging | Implicit Messaging |
| --- | --- | --- |
| Transport protocol | TCP (port 44818) | UDP (port 2222) |
| Data self-description | Yes (Service/Class/Instance/Attribute in each message) | No (meaning pre-negotiated at connection setup) |
| Per-message overhead | Higher | Lower |
| Typical use | Configuration, diagnostics, parameter access | Cyclic I/O data exchange |
| Connection model | Per-transaction request/response | Persistent connection (Forward Open), then automatic cyclic flow |
| Reliability mechanism | TCP retransmission/ordering | CIP connection timeout (no retransmission) |
| Timing characteristic | Non-deterministic, as-needed | Deterministic-interval (RPI-based) |

### Messaging Flow Comparison

```mermaid
graph TD
    subgraph "Explicit Messaging (TCP)"
    A1[Application Requests Parameter Read] --> A2[TCP Request Sent<br/>Service/Class/Instance/Attribute]
    A2 --> A3[Target Device Processes Request]
    A3 --> A4[TCP Response Returned]
    end
    subgraph "Implicit Messaging (UDP)"
    B1[Forward Open Request via Explicit Messaging] --> B2[CIP Connection Established<br/>Assembly, RPI Defined]
    B2 --> B3[Cyclic UDP Data Flows Automatically<br/>at Configured RPI]
    B3 -.->|Continues without re-request| B3
    end
```

### Connection Establishment Sequence (Forward Open)

```mermaid
graph LR
    A[Scanner sends Forward Open<br/>Explicit Message, TCP] --> B[Adapter validates request<br/>Assembly, RPI, connection type]
    B --> C{Request Valid?}
    C -->|Yes| D[Connection Established<br/>Implicit UDP data begins flowing]
    C -->|No| E[Forward Open Rejected<br/>Error response returned via TCP]
```

### Example: Distinguishing Message Types in a Typical Session

1. **Commissioning phase**: An engineer uses explicit messaging (via engineering software) to read a drive's Identity Object and write initial configuration parameters (e.g., motor nameplate data) — flexible, infrequent, non-time-critical.
2. **Connection setup**: The PLC issues a Forward Open explicit message to establish an I/O connection with the drive, specifying the Assembly Object instance for the drive's standard I/O data and the desired RPI (e.g., 10 ms).
3. **Runtime operation**: Once established, the drive's speed feedback and status data flow to the PLC via implicit UDP messaging every 10 ms automatically; the PLC's speed command similarly flows to the drive via implicit messaging — no explicit request is issued per cycle.
4. **Ad hoc diagnostic query**: If a fault occurs, the engineer or PLC program may issue an explicit message to read detailed fault diagnostic attributes from the drive's fault object — a one-off, self-described request layered alongside the ongoing implicit cyclic exchange.

### Configuration Considerations

1. **Size RPI appropriately for the application**: Since implicit messaging is connection-based and continuous, an unnecessarily aggressive RPI consumes network bandwidth continuously for the life of the connection, unlike explicit messaging's as-needed nature.
2. **Avoid using explicit messaging for time-critical data**: Because explicit messaging is request/response over TCP with non-deterministic timing, it should not be used as a substitute for implicit messaging when cyclic, predictable-latency I/O exchange is required.
3. **Monitor for excessive explicit messaging load**: A large number of frequent explicit messaging requests (e.g., an HMI polling many parameters rapidly via explicit messaging) can consume controller CPU/connection resources; where high-frequency access to the same data is needed, establishing an implicit I/O connection is typically more efficient.
4. **Account for connection limits**: Controllers and devices have finite limits on the number of simultaneous CIP connections (both explicit sessions and implicit I/O connections) they can support, which should be verified against expected network scale during design. [Inference — specific connection limits are device/controller-model-specific and should be verified against vendor documentation.]

### Conclusion

Explicit and implicit messaging serve complementary roles within EtherNet/IP: explicit messaging provides the flexible, self-describing communication needed for configuration and diagnostics, while implicit messaging provides the low-overhead, connection-based cyclic exchange needed for real-time I/O. Correctly distinguishing which mechanism a given communication need calls for — and configuring RPI and connection parameters accordingly — is fundamental to both network performance and application responsiveness in an EtherNet/IP deployment.

**Related Topics**

- Forward Open/Forward Close CIP Connection Management
- Assembly Object Configuration for Implicit I/O Data
- CIP Connection Limits and Controller Resource Planning
- EtherNet/IP Diagnostic and Parameter Access via Explicit Messaging
- Requested Packet Interval (RPI) Tuning and Network Load Planning
- TCP vs. UDP Reliability Characteristics in Industrial Protocols