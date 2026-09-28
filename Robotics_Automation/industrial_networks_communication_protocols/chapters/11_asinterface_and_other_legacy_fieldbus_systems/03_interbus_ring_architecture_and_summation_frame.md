## Interbus Ring Architecture and Summation Frame

### Overview

Interbus is a legacy fieldbus protocol, originally developed by Phoenix Contact, distinguished from most other industrial networks discussed in this material by its physical **ring topology** combined with a unique **Summation Frame Telegram** mechanism, in which the entire network's data for every connected device is transmitted as a single, continuously shifting frame that physically passes through every device in sequence during one transmission cycle. This design — sometimes described as treating the whole network as one large, physically distributed shift register — differs fundamentally from the master/slave polling (AS-Interface, HART), bitwise arbitration (CAN-based networks), or scheduled time-slot (ControlNet, Foundation Fieldbus) mechanisms covered elsewhere, making Interbus a structurally distinct approach to deterministic industrial communication.

### Physical Ring Topology

Interbus wires devices into a physical ring: data flows from the master (Bus Controller) out to the first device, through each subsequent device in sequence, and back to the master, with every device functioning as an active repeater that regenerates the signal for the next device in the chain:

```mermaid
flowchart LR
    M["Interbus Master<br/>(Bus Controller)"] -->|"Outgoing ring"| D1["Device 1"]
    D1 --> D2["Device 2"]
    D2 --> D3["Device 3"]
    D3 --> D4["Device 4"]
    D4 -->|"Return ring"| M
```

Because each device actively repeats the signal to the next, Interbus's ring is sometimes described using a forward and return conductor pair, physically forming a closed loop that starts and ends at the master, distinguishing it from a bus topology's linear trunk with passive taps (as used in DeviceNet or Foundation Fieldbus H1) or AS-Interface's topology-free flat cable.

### The Summation Frame Telegram Concept

Interbus's defining data-link mechanism is the **Summation Frame Telegram (SFT)**: rather than the master individually addressing and polling each device in separate transactions (as AS-Interface or HART do), the master transmits a single, continuous frame containing output data for every device concatenated together, and this frame physically shifts through the entire ring in one continuous transmission, with each device extracting its own output data as the frame passes through it and simultaneously inserting its own input data into the frame at the same position:

```mermaid
sequenceDiagram
    participant M as Master
    participant D1 as Device 1
    participant D2 as Device 2
    participant D3 as Device 3
    M->>D1: Summation Frame begins shifting through ring<br/>(contains output data for D1, D2, D3 concatenated)
    D1->>D1: Extracts its own output data segment,<br/>inserts its own input data segment
    D1->>D2: Forwards frame (shifted) to next device
    D2->>D2: Extracts its output data segment,<br/>inserts its input data segment
    D2->>D3: Forwards frame to next device
    D3->>D3: Extracts its output data segment,<br/>inserts its input data segment
    D3->>M: Frame returns to Master, now containing<br/>updated input data from all devices
```

This mechanism is often compared to a large, physically distributed shift register: the entire ring's device population effectively forms one long register, and a single clock-synchronized shift operation moves output data out to every device and input data back to the master simultaneously, rather than requiring separate request/response transactions per device as in a polling-based protocol.

### Why This Differs Fundamentally from Polling-Based Protocols

| Property | Polling-Based (AS-Interface, HART Multidrop) | Interbus Summation Frame |
| --- | --- | --- |
| Transactions per cycle | One request/response pair per device | One continuous frame transmission for the entire ring |
| Master involvement per device | Explicit, separate addressing of each device | Implicit — device position in the ring determines its data segment, no per-device addressing overhead within the cycle |
| Cycle time scaling | Scales with number of devices × per-transaction time | Scales primarily with total data volume (sum of all devices' I/O bit/byte counts) shifted through the ring, not transaction count |
| Physical requirement | Bus/star/tree topology, passive taps | Closed ring topology, active repeating at every device |

Because the Summation Frame's cycle time depends on total data volume rather than per-device transaction overhead, Interbus networks with many simple, low-data-volume devices can achieve favorable cycle times relative to protocols where per-device transaction overhead dominates — a direct consequence of eliminating individual per-device addressing/acknowledgment overhead within the cyclic data exchange. [Inference: exact comparative cycle time performance between Interbus's Summation Frame approach and polling-based alternatives depends heavily on the specific device count, per-device data size, and protocol/hardware generation being compared; this is a structural, mechanism-level distinction rather than a universally quantifiable performance ranking across all possible configurations.]

### Ring Structure and Device Insertion

Because every device in the ring actively participates in forwarding the signal to the next device, a device's physical position in the ring directly determines its position within the Summation Frame's data structure — the frame's bit/byte layout mirrors the physical wiring sequence of devices around the ring:

```mermaid
flowchart TD
    A["Summation Frame Structure<br/>(conceptual layout)"] --> B["Segment for Device 1<br/>(first in physical ring order)"]
    A --> C["Segment for Device 2<br/>(second in physical ring order)"]
    A --> D["Segment for Device 3<br/>(third in physical ring order)"]
    B -.->|"Physical position determines<br/>frame segment position"| E["Device 1 (physical ring position 1)"]
    C -.-> F["Device 2 (physical ring position 2)"]
    D -.-> G["Device 3 (physical ring position 3)"]
```

This tight coupling between physical wiring order and logical frame structure means that, unlike protocols using explicit device addresses independent of physical position (AS-Interface's numeric addressing, DeviceNet's MAC ID), an Interbus device's identity within the data exchange is inherently tied to where it sits in the physical ring — a property that has both configuration implications (the ring's physical wiring sequence must match the configured logical device order) and troubleshooting implications (identifying a data segment's corresponding physical device requires knowing the ring's wiring sequence).

### Sub-Bus and Remote Bus Segments

Interbus supports a hierarchical structure allowing a **remote bus** (the primary ring, often covering longer distances between control cabinets or machine sections) to connect to **local bus** or **sub-bus** segments at individual device locations, extending the Summation Frame concept down to very simple, low-cost sub-devices (such as individual discrete I/O points within a terminal block) without requiring each such simple device to be a full ring-repeating station on the primary remote bus:

```mermaid
flowchart TD
    M["Interbus Master"] --> RB1["Remote Bus Device 1<br/>(e.g., I/O terminal block)"]
    RB1 --> SB1["Sub-Bus:<br/>Individual I/O points"]
    RB1 --> RB2["Remote Bus Device 2"]
    RB2 --> RB3["Remote Bus Device 3"]
    RB3 --> M
```

This layered structure allows Interbus installations to scale from a small number of intelligent remote bus stations down to potentially hundreds of simple discrete I/O points, with the sub-bus segments handling the finest-grained device connections while the remote bus ring carries the aggregated Summation Frame data between major device groupings. [Inference: exact sub-bus electrical and protocol characteristics differ somewhat from the primary remote bus's ring/repeater mechanism, and specific implementation details should be verified against Interbus specification documentation for a particular installation's device mix.]

### Deterministic Timing Characteristics

Because the Summation Frame's total cycle time is calculable directly from the sum of all connected devices' configured I/O data volume (rather than depending on variable per-device transaction overhead or contention-based arbitration), Interbus provides a highly deterministic and easily calculable cycle time for a given, fixed network configuration — a property useful for applications requiring precise, predictable I/O update timing, conceptually sharing the same "deterministic-by-design" philosophy found in ControlNet's CTDMA scheduling and Foundation Fieldbus's LAS-managed Compel Data, though achieved through an entirely different mechanism (data-shifting through a physical ring rather than time-slot allocation).

### Fault Detection via Ring Interruption

Because every device in the ring actively participates in signal forwarding, a single device failure or cable break at any point in the ring directly interrupts the Summation Frame's ability to complete its circuit back to the master, providing an inherent, immediate fault-detection mechanism: the master detects the absence of a complete, valid returning frame and can identify that a fault exists somewhere in the ring, though pinpointing the exact fault location typically requires additional diagnostic mechanisms beyond the basic frame-completion check. [Inference: specific fault-location diagnostic capabilities and their granularity vary by Interbus master/controller implementation and firmware generation; consult specific product documentation for exact fault-isolation capability in a given installation.]

### Historical Context and Current Status

Interbus was a significant industrial fieldbus, particularly in European manufacturing and machine-building applications, during the period when competing fieldbus standards (Profibus, DeviceNet, and later Foundation Fieldbus) were also establishing themselves. [Inference: Interbus's current market position relative to more recently dominant industrial Ethernet-based protocols, and the specific extent of ongoing new-installation adoption versus legacy-system maintenance, is a market-status question that should be verified through current industry sources rather than assumed from protocol specification documents alone, given this is a "legacy fieldbus" context topic.]

**Key Points**

- The Summation Frame Telegram mechanism — a single continuously shifting frame carrying all devices' data through a physical ring — is Interbus's fundamental structural distinction from polling-based, arbitration-based, and time-slot-scheduled fieldbus alternatives.
- A device's position in the Summation Frame's data structure is inherently tied to its physical position in the ring, unlike address-based protocols where logical addressing is independent of physical wiring sequence.
- Cycle time scales with total data volume shifted through the ring rather than per-device transaction count, a direct structural consequence of eliminating individual per-device addressing/acknowledgment overhead.
- The active-repeater ring structure provides inherent, immediate fault detection via frame-completion failure, though exact fault localization requires additional diagnostic capability beyond basic frame monitoring.

### Related Topics

- AS-Interface Architecture and Cable Topology
- AS-Interface Addressing and Master-Slave Cycle
- ControlNet Architecture and Deterministic Scheduling
- Profibus DP and Profibus PA Architecture Comparison
- Link Active Scheduler and Deterministic Communication
- Ring Topology Fault Detection in Industrial Networks