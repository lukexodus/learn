## Foundation Fieldbus H1 Architecture


### Overview

Foundation Fieldbus H1 is a digital, all-fieldbus communication protocol designed to fully replace the 4-20 mA analog current loop in process control applications, rather than overlay digital data onto an analog signal as HART does. H1 operates at 31.25 kbit/s and is specifically engineered to support **control-in-the-field**: distributing control algorithms (PID loops, for example) directly into intelligent field devices rather than requiring all control computation to happen centrally in a DCS or PLC. This architectural choice — pushing function blocks and scheduled communication down to the device level — is H1's most distinguishing characteristic relative to both HART and simpler discrete fieldbuses.

### H1 Within the Broader Foundation Fieldbus Architecture

```mermaid
flowchart TD
    A["Host System / DCS"] --> B["H1 to Host Interface<br/>(Linking Device or H1 Card)"]
    B --> C["H1 Segment<br/>31.25 kbit/s, up to 32 devices (device-power-dependent)"]
    C --> D["Field Device 1<br/>(Transmitter with AI Function Block)"]
    C --> E["Field Device 2<br/>(Positioner with PID + AO Function Blocks)"]
    C --> F["Field Device 3<br/>(Transmitter with AI Function Block)"]
    D -.->|"Control-in-the-field:<br/>AI data consumed directly by PID on Device 2"| E
```

Higher-bandwidth Foundation Fieldbus variants (historically HSE, High Speed Ethernet, operating at Ethernet speeds) exist to bridge multiple H1 segments and provide host-level connectivity, but H1 itself is specifically the field-level, device-to-device segment where control-in-the-field logic actually executes.

### Physical Layer

| Property | Specification |
| --- | --- |
| Signaling | Manchester-encoded digital signal (voltage-based, not FSK) |
| Bit rate | 31.25 kbit/s |
| Topology | Bus (trunk-and-spur), tree, or point-to-point; often a combination within one segment |
| Maximum devices per segment | Up to 32, though typically fewer (commonly 12-16) when devices are bus-powered, due to current draw limits |
| Cable | Twisted, shielded pair; maximum segment length depends on cable type and power configuration (commonly cited around 1900 m for standard cable without repeaters) |
| Termination | Two 100Ω terminators required at the physical extremes of the segment |
| Device power | Devices can be bus-powered (drawing power from the same twisted pair) or separately powered, with bus-powered configurations limiting the number of devices per segment based on total current budget |

[Inference: exact maximum cable length and device count figures depend on specific cable gauge, power supply capacity, device power draw, and whether intrinsic safety barriers are used; the values above are commonly cited representative figures rather than universal constants for every configuration.]

### The Function Block Model

H1's application layer is built around **Function Blocks** — standardized, modular units of control functionality that can be interconnected to build a control strategy, with each block's location (which physical device it executes on) determined by where it is instantiated rather than fixed to a central controller:

| Function Block | Purpose |
| --- | --- |
| AI (Analog Input) | Reads and conditions a sensor measurement, presenting it as a standardized process value with status |
| AO (Analog Output) | Drives an analog output to a final control element (e.g., a valve positioner) |
| PID | Executes proportional-integral-derivative control calculation |
| DI/DO (Discrete Input/Output) | Reads or drives a discrete (binary) signal |
| Signal Selector, Arithmetic, etc. | Additional standardized blocks for signal conditioning and calculation |

```mermaid
flowchart LR
    A["AI Block<br/>(Transmitter Device)"] -->|"Published on schedule"| B["PID Block<br/>(Positioner Device)"]
    B -->|"Published on schedule"| C["AO Block<br/>(Positioner Device, same device as PID)"]
    C --> D["Final Control Element<br/>(Valve)"]
```

Because the AI block (on a transmitter) and the PID/AO blocks (on a valve positioner) can reside on two entirely different physical field devices, the control loop executes without any data needing to pass through a central host controller at all during normal scheduled operation — the host system's role shifts to configuration, monitoring, and exception handling rather than continuous real-time control computation.

### Publisher/Subscriber Data Exchange

H1 uses a **Publisher/Subscriber** model for cyclic function block data exchange, conceptually similar in spirit to the producer-consumer pattern seen in CIP-based networks and CANopen's PDO mechanism, but implemented through H1's own scheduled communication mechanism (detailed below) rather than a native broadcast-and-filter bus arbitration scheme.

### The Link Active Scheduler (LAS)

Because H1 is a shared, multi-drop digital bus without CAN-style bitwise arbitration, it requires an explicit media access control mechanism to determine which device transmits when. This role is filled by the **Link Active Scheduler (LAS)** — a device on the segment (often, but not necessarily, the host interface/linking device) responsible for maintaining a precise, pre-configured communication schedule and issuing time-based permissions to transmit:

```mermaid
sequenceDiagram
    participant LAS as Link Active Scheduler
    participant D1 as Device 1 (AI Block)
    participant D2 as Device 2 (PID/AO Blocks)
    LAS->>D1: Compel Data (scheduled time slot for AI block)
    D1->>D1: Publish AI output
    D1-->>D2: Multicast publish (subscribers receive directly)
    Note over LAS,D2: LAS advances to next scheduled slot
    LAS->>D2: Compel Data (scheduled time slot for PID block)
    D2->>D2: Execute PID using previously received AI value, publish output
    D2-->>D2: AO block consumes PID output internally
```

The LAS issues **Compel Data (CD)** messages to devices at precisely scheduled times, instructing each device to publish its function block output at that moment; subscribing devices, already configured to expect that publication, receive the multicast data directly. Between scheduled cyclic communications, the LAS also grants **token**-based access for unscheduled, non-time-critical communication (such as diagnostics, alarm reporting, or configuration access) during otherwise idle bus time.

### Scheduled versus Unscheduled Communication

| Communication Type | Mechanism | Typical Content |
| --- | --- | --- |
| Scheduled (cyclic) | LAS-issued Compel Data at precise, repeating times | Function block inputs/outputs required for control loop execution |
| Unscheduled (acyclic) | Token-passed access during time not consumed by scheduled communication | Alarms, trend data, configuration changes, diagnostic queries |

This split mirrors, at a conceptual level, the same real-time-versus-configuration distinction found throughout industrial networking (CANopen's PDO/SDO, CIP's Implicit/Explicit messaging, ControlNet's scheduled/unscheduled time slots), though H1 achieves it through LAS-managed time-slot scheduling and token passing rather than bitwise arbitration or CTDMA.

### Live List and Backup LAS

The LAS maintains a **Live List** — the set of devices currently recognized as active participants on the segment — updated as devices join or leave. To avoid a single point of failure, any device capable of becoming LAS can be configured as a **Backup Link Active Scheduler**, monitoring the active LAS's operation and assuming the role automatically if the primary LAS fails, preserving the segment's scheduled communication without requiring manual intervention. [Inference: the specific failover detection timing and handoff mechanism are defined in the Foundation Fieldbus H1 data link layer specification and may have configurable parameters depending on the host/device vendor's implementation.]

### System Management and Device Addressing

H1 devices are addressed using node addresses assigned during commissioning, with a device's **Physical Device (PD) Tag** and node address together identifying it uniquely on the segment. A **System Management** function within each device handles node address assignment (including a well-known default address range for un-commissioned devices), time synchronization with the LAS, and function block scheduling configuration receipt — providing the device-side counterpart to the LAS's segment-wide coordination role.

### Comparison with HART's Approach

| Property | Foundation Fieldbus H1 | HART |
| --- | --- | --- |
| Signal type | Fully digital (Manchester encoding) | Hybrid: analog 4-20 mA + FSK digital overlay |
| Control location | Control-in-the-field via Function Blocks | Control resides centrally in host system; HART is primarily used for monitoring/configuration in Point-to-Point mode |
| Media access | LAS-scheduled time slots + token passing | Master/slave polling (or FSK collision-avoidance in dual-master scenarios) |
| Backward compatibility with analog loops | None — H1 is a full digital replacement | Full — HART is explicitly designed to coexist with unmodified 4-20 mA signaling |

This contrast reflects the two protocols' differing design philosophies: HART prioritized backward-compatible retrofit onto existing analog infrastructure, while Foundation Fieldbus H1 prioritized a clean-sheet digital architecture enabling distributed control functionality not achievable within HART's analog-compatible constraints.

**Key Points**

- H1's defining architectural feature is control-in-the-field: Function Blocks can execute control logic directly on field devices, with the host system's real-time control role reduced to configuration and monitoring.
- The Link Active Scheduler provides H1's media access control, using precisely timed Compel Data messages for scheduled cyclic data and token passing for unscheduled acyclic communication.
- Backup LAS capability prevents the scheduling function itself from being a single point of failure for the segment's control loops.
- H1's fully digital, non-backward-compatible design trades HART's analog-retrofit flexibility for deeper control distribution capability.

### Related Topics

- Foundation Fieldbus Function Blocks and Control-in-the-Field
- Foundation Fieldbus HSE (High Speed Ethernet) Architecture
- Link Active Scheduler Failover and Backup LAS Configuration
- HART Protocol Architecture and Frequency Shift Keying
- ControlNet Architecture and Deterministic Scheduling
- Device Description Language and Device Integration