## DeviceNet and ControlNet

### Overview

DeviceNet and ControlNet are earlier-generation industrial network standards developed under the CIP (Common Industrial Protocol) family, predating EtherNet/IP as the primary means of implementing CIP communication before Ethernet-based industrial networking became dominant. Both remain present in legacy installations and are documented here primarily for maintenance, troubleshooting, and migration context rather than as recommended choices for new system designs.

### Shared CIP Foundation

As covered under EtherNet/IP fundamentals, DeviceNet, ControlNet, and EtherNet/IP all implement the same underlying **Common Industrial Protocol (CIP)** application layer — the object model, services, and data structuring concepts (objects, instances, attributes, assemblies) are common across all three, differing primarily in their physical/data-link layer transport.

```mermaid
flowchart TD
    A[Common Industrial Protocol - CIP] --> B[DeviceNet - over CAN physical layer]
    A --> C[ControlNet - over dedicated coaxial/fiber physical layer]
    A --> D[EtherNet/IP - over standard Ethernet]
```

---

## DeviceNet

### Physical Layer and Topology

DeviceNet is built on the **Controller Area Network (CAN)** physical and data-link layer — the same underlying bus technology widely used in automotive electronics — adapted for industrial device-level networking. It uses a trunk-and-drop-line topology: a main trunk cable runs the length of the network, with individual devices connected via shorter drop cables branching from the trunk.

```mermaid
flowchart LR
    A[Trunk Cable] --- B[Drop Line to Device 1]
    A --- C[Drop Line to Device 2]
    A --- D[Drop Line to Device 3]
    A --- E[120 ohm Termination - one end]
    A --- F[120 ohm Termination - other end]
```

**Combined power and data cabling:** A distinctive feature of DeviceNet is that its standard cable carries both network data (a twisted pair) and DC power (a separate twisted pair, typically 24VDC) within the same cable jacket, allowing simple field devices to draw operating power directly from the network cable itself rather than requiring separate power wiring, subject to the network power supply's current capacity.

**Termination:** As with other differential-signaling bus topologies, 120Ω termination resistors are required at each physical end of the trunk line to prevent signal reflections.

### Node Addressing and Baud Rate

Each DeviceNet node is assigned a unique **MAC ID** (0–63), and the network operates at one of three standard baud rates (125, 250, or 500 kbit/s), with maximum trunk cable length decreasing as baud rate increases — a general relationship consistent with other differential serial bus standards covered elsewhere in this material.

### Communication Model

DeviceNet uses CAN's native **producer/consumer** messaging model with priority-based arbitration — rather than a strict master/slave polling sequence, any node can attempt to transmit when the bus is idle, with message priority (encoded in the CAN identifier) determining which message wins arbitration if multiple nodes attempt to transmit simultaneously. This allows more flexible communication patterns than pure polling, including:

- **Polled I/O:** A master explicitly requests data from each slave in sequence, similar in concept to Modbus RTU or PROFIBUS DP polling.
- **Change-of-state (COS):** A device transmits data only when its value changes, reducing unnecessary bus traffic compared to continuous polling.
- **Cyclic:** A device transmits its data at a fixed configured interval regardless of whether the value has changed.
- **Strobed:** A master broadcasts a single strobe message, and all configured slaves respond in a coordinated sequence.

[Inference] The choice among these communication modes for a given device involves a trade-off between bus bandwidth utilization and data currency/responsiveness, and the specific modes supported vary by device, so device documentation should be consulted to determine which modes a given DeviceNet product supports.

### EDS Files and Configuration

Like other CIP-based networks, DeviceNet devices are described via **EDS (Electronic Data Sheet)** files, imported into PLC/scanner configuration software to establish the device's I/O data structure and configurable parameters — the same file format and purpose described under EtherNet/IP fundamentals, reflecting the shared CIP heritage.

### Typical Applications

DeviceNet was historically popular for connecting simple, lower-bandwidth field devices — photoelectric and proximity sensors, pneumatic valve manifolds, simple discrete I/O blocks, and operator interface push-button stations — where its combined power/data cabling and relatively simple device-level networking offered installation and wiring cost advantages over discrete point-to-point wiring of each device.

---

## ControlNet

### Physical Layer and Design Goals

ControlNet was designed to provide deterministic, high-speed, and highly reliable communication for control-level (PLC-to-PLC, PLC-to-high-performance-I/O) applications — a higher performance tier than DeviceNet's device-level focus. It uses RG-6 coaxial cable (or fiber optic media for extended distance/EMI immunity) rather than the twisted-pair approach of DeviceNet or PROFIBUS.

### Time Division Multiple Access (TDMA) Scheduling

ControlNet's defining architectural feature is its use of a **Concurrent Time Domain Multiple Access (CTDMA)** scheme, dividing network time into a fixed **Network Update Time (NUT)** interval, itself subdivided into:

- **Scheduled portion:** Reserved time slots for deterministic, repeating, time-critical data — guaranteeing that scheduled data is delivered within a known, bounded time regardless of other network activity.
- **Unscheduled portion:** Remaining bandwidth within each NUT available for non-time-critical, event-driven, or as-needed messaging (such as programming/configuration traffic) on a contention basis.
- **Guard band:** A brief period ensuring all nodes have synchronized time reference before the next NUT cycle begins.

```mermaid
flowchart LR
    A[Network Update Time - NUT cycle] --> B[Scheduled Portion - Deterministic Time Slots]
    A --> C[Unscheduled Portion - Contention-Based Messaging]
    A --> D[Guard Band - Synchronization]
```

This scheduling approach gives ControlNet a defining characteristic relative to earlier CAN-based (DeviceNet) or polling-based (PROFIBUS) networks: **deterministic, repeatable data delivery timing** independent of overall network loading, which was a key design motivation for control-critical applications such as PLC-to-PLC data sharing and redundant/high-availability configurations.

### Redundant Media

ControlNet natively supports dual, redundant coaxial cable paths — devices can be connected to both an "A" and "B" cable, with the network automatically using whichever path is functioning if one is damaged or disconnected, providing physical media redundancy without requiring a separate ring-topology protocol layer as used in some Ethernet-based redundancy schemes.

### Node Addressing and Keeper Function

Each ControlNet node has a configured node address, and the network relies on a distributed **Network Access/Keeper** function among capable devices to maintain the network's schedule configuration — the specific device holding "keeper" responsibility can vary, with redundant keeper-capable devices able to take over the function if the active keeper is removed from the network, supporting network configuration resilience.

### Typical Applications

ControlNet was historically used for PLC-to-PLC communication requiring deterministic timing, connection to high-performance/high-density remote I/O racks, and other control-tier applications where the guaranteed timing characteristics justified its more specialized (and comparatively costly) coaxial/fiber infrastructure compared to the simpler twisted-pair approaches of device-level networks.

---

### DeviceNet vs. ControlNet Comparison

| Aspect | DeviceNet | ControlNet |
| --- | --- | --- |
| Physical layer | CAN-based twisted pair | RG-6 coaxial or fiber |
| Network tier | Device-level (sensors, actuators, simple I/O) | Control-level (PLC-to-PLC, high-performance I/O) |
| Timing determinism | Priority-based arbitration, not strictly deterministic | Deterministic via scheduled TDMA time slots |
| Power over cable | Yes, integrated in standard cable | No |
| Media redundancy | Not inherent to the standard | Native dual-cable redundancy support |
| Relative cost | Lower | Higher |

### Current Status and Migration Context

Both DeviceNet and ControlNet have been substantially superseded by EtherNet/IP for new industrial control system designs, as Ethernet-based infrastructure has come to offer comparable or superior performance, greater bandwidth, and the ability to leverage widely available, cost-competitive commercial networking hardware, while still preserving the same underlying CIP application-layer compatibility for device data access. [Inference] Given their legacy status, ongoing use of DeviceNet and ControlNet in industry is likely concentrated in existing installed systems where replacement is not yet economically or operationally justified, rather than in new system specifications, though the specific prevalence in any given industry sector is not something that can be stated with precision without current market data.

**Related Topics:**

- EtherNet/IP Fundamentals
- Common Industrial Protocol (CIP) Object Model in Depth
- Serial Communication Using RS-232 and RS-485
- Industrial Network Redundancy Strategies
- PROFIBUS and PROFINET
- Legacy Fieldbus Migration Planning