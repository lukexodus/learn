## Local Interconnect Network (LIN) for Low-Cost Subsystems

### Overview

Local Interconnect Network (LIN) is a low-cost, single-wire serial protocol designed to complement CAN in automotive and mobile machinery networks, standardized under ISO 17987. LIN targets non-critical, low-bandwidth subsystems — door modules, seat control, mirror actuators, HVAC actuators, wiper control, lighting — where CAN's dual-wire differential transceiver cost and bandwidth are unnecessary overkill. LIN's defining design goal is minimizing per-node hardware cost, achieved by tolerating lower bus speed, single-wire signaling, and a simplified, single-master arbitration-free architecture.

### Physical Layer

**Key Points**

- Single-wire bus referenced to vehicle ground/battery, typically using standard UART-compatible hardware (a LIN transceiver sits atop a conventional UART) rather than a dedicated differential transceiver, which is the primary source of LIN's cost advantage over CAN
- Maximum bus speed is 20 kbps, several orders of magnitude slower than CAN's typical 500 kbps to 1 Mbps, reflecting LIN's intended use for slow-changing signals (switch positions, motor commands, temperature setpoints) rather than high-rate control loops
- Bus length is typically limited to under 40 meters with up to 16 nodes per segment (practical limits driven by signal propagation and bit-timing tolerance rather than a hard protocol ceiling)
- Uses a recessive/dominant signaling convention similar in concept to CAN (idle high, driven low), but single-ended rather than differential, making it inherently more susceptible to common-mode noise — an accepted tradeoff given LIN's non-critical application scope

### Single-Master, Multiple-Slave Architecture

```mermaid
flowchart LR
    M[LIN Master] -->|Header: Break + Sync + PID| S1[Slave 1: Door Switch]
    M -->|Header| S2[Slave 2: Mirror Motor]
    M -->|Header| S3[Slave 3: Seat Position Sensor]
    S1 -.Response.-> M
    S2 -.Response.-> M
    S3 -.Response.-> M
```

**Key Points**

- Unlike CAN's multi-master bit-wise arbitration, LIN uses a strict single-master/multiple-slave model: the master node exclusively initiates every transaction, and slaves only ever respond to a master-issued header, never initiating communication independently
- This eliminates the need for arbitration logic entirely, simplifying slave-node silicon and firmware — another significant contributor to per-node cost reduction versus CAN
- The master is commonly a body control module, gateway ECU, or a CAN-to-LIN bridge, effectively making LIN networks a "sub-bus" hanging off a higher-level CAN backbone in typical vehicle architectures
- Because slaves never arbitrate for the bus, LIN provides fully deterministic timing for scheduled transactions, an advantage even though absolute bandwidth is low

### Frame Structure

A LIN frame consists of a **header** (sent by the master) followed by a **response** (sent by the addressed slave, or by the master itself for master-to-slave data):

| Segment | Sent By | Contents |
| --- | --- | --- |
| Break | Master | Signals start of new frame (dominant for ≥13 bit times) |
| Sync Byte | Master | Fixed value (0x55), allows slave clock synchronization |
| Protected Identifier (PID) | Master | 6-bit frame ID + 2 parity bits identifying the frame/message |
| Data | Slave (or Master) | 1-8 bytes of payload |
| Checksum | Slave (or Master) | Classic or enhanced checksum covering data (and PID, in enhanced mode) |

**Key Points**

- The **Sync Byte** (0x55, alternating bit pattern 01010101) allows slave nodes with less precise internal oscillators to synchronize their bit timing to the master for the duration of the frame, permitting slaves to use cheaper, less accurate clock sources (e.g., internal RC oscillators rather than crystal oscillators)
- The **Protected Identifier** includes two parity bits calculated over the 6-bit frame ID, providing basic header integrity checking independent of the response checksum
- **Classic checksum** covers only the data bytes; **enhanced checksum** (the more commonly recommended mode in LIN 2.x) additionally covers the PID, providing marginally stronger error detection
- Frame IDs are statically configured system-wide (unlike J1939's dynamic address claiming), consistent with LIN's role in fixed, low-complexity subnetworks where nodes are not expected to be hot-swapped or dynamically reconfigured in the field

### Node Configuration and the LIN Description File (LDF)

**Key Points**

- A **LIN Description File (LDF)**, a standardized text-based configuration format, formally describes a LIN network's nodes, frame schedule, signal encoding, and diagnostic parameters, serving a role analogous to a DBC file in CAN development
- The **schedule table**, defined in the LDF, specifies the master's fixed polling sequence — which frame headers are sent in which order and at what interval — since slaves never initiate transactions, correct system operation depends entirely on the master's schedule covering all required data exchanges within their required update-rate tolerances
- **Node Capability Files (NCF)** describe an individual slave node's supported signals and frames independent of the full system LDF, useful when integrating a slave module across multiple vehicle programs with different overall network configurations

### LIN Diagnostics and Transport Layer

**Key Points**

- LIN 2.x incorporates a diagnostic and transport layer aligned with the broader automotive diagnostic model (conceptually related to, though distinct from, the ISO 15765/UDS stack used on CAN), supporting multi-frame diagnostic requests and responses over the same 8-byte-per-frame payload constraint
- Node configuration services allow reassigning a slave's NAD (Node Address, used at the diagnostic/transport layer distinct from the frame ID scheme) and other parameters, supporting manufacturing-line configuration flexibility even though the frame IDs themselves remain statically scheduled at runtime
- **Sleep and wake-up mechanisms** are explicitly defined: the master can command the bus to sleep to reduce quiescent current draw (important for battery-powered vehicle systems during parked/off states), and any node (including slaves) can issue a wake-up signal to resume bus activity, such as when a door handle switch is triggered while the vehicle is off

### Typical Application Partitioning: LIN vs. CAN

```mermaid
flowchart TB
    subgraph CANBUS["CAN Backbone (High-Speed)"]
        ECU1[Engine ECU]
        ECU2[Transmission ECU]
        GW[Gateway/Body Control Module]
    end
    subgraph LINSEG1["LIN Segment: Door Module"]
        LM1[LIN Master in BCM]
        S1[Window Motor]
        S2[Mirror Actuator]
        S3[Door Lock Actuator]
    end
    subgraph LINSEG2["LIN Segment: Seat Module"]
        LM2[LIN Master in Seat ECU]
        S4[Seat Position Motor]
        S5[Seat Heater]
    end
    GW --- LM1
    GW --- LM2
```

**Key Points**

- LIN segments are typically organized around a physical/functional zone (a door, a seat, an HVAC panel), with the gateway/BCM acting as both a CAN node and the LIN master for that zone's subnet
- This partitioning reduces the number of expensive CAN transceivers required across the vehicle: a single gateway CAN node can aggregate many simple LIN slave actuators and sensors that would otherwise each require their own CAN interface
- [Inference] The choice of which signals go on LIN versus CAN is generally driven by update-rate requirements and safety criticality: window position and seat memory settings tolerate LIN's slower, non-deterministic-relative-to-CAN update cadence, whereas powertrain and chassis control signals requiring tight synchronization remain on CAN

### Off-Highway and Mobile Machinery Context

**Key Points**

- While LIN's origins and dominant deployment are in passenger automotive body electronics, off-highway and mobile machinery manufacturers have adopted LIN in analogous low-cost subsystem roles: operator seat controls, auxiliary lighting panels, HVAC actuators in cab environments, and simple sensor aggregation
- Off-highway LIN networks are less standardized industry-wide compared to J1939's dominance at the primary control-bus level; LIN usage in this sector is more often an OEM-internal design choice for cost reduction in non-critical subsystems rather than a cross-manufacturer interoperability standard
- [Unverified] The precise extent of LIN adoption varies significantly by off-highway OEM and equipment category, and design engineers should consult manufacturer-specific network architecture documentation rather than assuming a universal off-highway LIN convention

### Example: Simplified LIN Frame Timing Calculation

At the default 19.2 kbps and an 8-byte enhanced-checksum frame:

$$T_{frame} \approx T_{header} + T_{response}$$



$$T_{header} = 13T_{bit}(break) + T_{bit}(break\ delimiter) + 10T_{bit}(sync) + 10T_{bit}(PID)$$



$$T_{response} = 10T_{bit} \times (N_{data} + 1_{checksum})$$

With $T_{bit} = 1/19200 \approx 52.1\mu s$, an 8-byte response frame requires roughly $10 \times 9 \times 52.1\mu s \approx 4.7ms$ for the response segment alone, illustrating why LIN is unsuitable for signals requiring millisecond-level update rates.

**Key Points**

- This bit-time-driven latency is the direct consequence of LIN's design tradeoff: cost minimization via slow UART-based hardware, in exchange for update rates acceptable only for slowly changing physical states (switch positions, motor endpoints, temperature readings)

### Related Topics

- LIN Description File (LDF) Syntax and Schedule Table Design
- CAN-to-LIN Gateway Design Patterns in Body Control Modules
- ISO 17987 LIN Diagnostic and Transport Layer in Depth
- FlexRay as a Higher-Bandwidth Alternative for Safety-Critical Domains
- Automotive Network Topology Design: Domain Partitioning Strategies
- Low-Power Wake-Up Architectures Across LIN, CAN, and Automotive Ethernet