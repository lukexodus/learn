## Safety over EtherCAT (FSoE)

### Overview

Fail Safe over EtherCAT (FSoE) is the functional safety communication protocol defined by EtherCAT Technology Group (ETG) for transmitting safety-relevant data across a standard EtherCAT network. It is a "black channel" protocol: the safety data is tunneled through the standard, non-safe EtherCAT fieldbus without requiring any modification to the underlying EtherCAT master, switches, or cabling. FSoE is standardized in ETG.5100 and certified to meet **SIL 3** (Safety Integrity Level 3) per IEC 61508 and **PLe** (Performance Level e) per ISO 13849-1.

FSoE is the EtherCAT-specific implementation of the broader **openSAFETY**-competing family of fieldbus safety protocols, conceptually parallel to PROFIsafe (PROFINET/PROFIBUS), CIP Safety (EtherNet/IP), and CC-Link Safety.

### Key Points

- **Black channel principle**: The standard EtherCAT transport layer (master, slaves, cables, switches) is treated as an unreliable "black channel." All safety integrity is achieved end-to-end between safety-capable devices, independent of the transport's own reliability.
- **Coexistence**: Safety (FSoE) and standard (non-safe) process data can be transmitted over the same EtherCAT frame simultaneously, interleaved with standard motion/IO data.
- **Certification body**: TÜV certifies the FSoE protocol stack itself; device manufacturers implement conformant stacks and undergo their own device-level certification.
- **Master/Slave roles**: In FSoE terminology, the safety controller (e.g., a Safety PLC) acts as the **FSoE Master**, and safety I/O devices (safety sensors, E-stops, safety-rated drives) act as **FSoE Slaves**. This is a logical safety-protocol role distinct from the underlying EtherCAT master/slave roles.

### Black Channel Architecture

Because the black channel may introduce errors, EtherCAT's standard cyclic data exchange is not inherently trusted for safety purposes. FSoE layers safety measures on top to detect the following fault classes, as required by IEC 61784-3 (functional safety communication profiles):

| Fault Type | Description | FSoE Countermeasure |
| --- | --- | --- |
| Repetition | Old message repeated | Sequence number / consecutive numbering |
| Loss | Message not delivered | Watchdog timeout |
| Insertion | Message inserted from another source | Unique connection ID (per Master-Slave pair) |
| Resequencing | Wrong order delivery | Sequence number |
| Corruption | Data altered in transit | CRC (two independent CRCs) |
| Delay | Message arrives too late | Watchdog timer, timestamp/time expectation |
| Masquerade | Non-safety node impersonates safety node | Connection ID + CRC1/CRC2 combination |
| Addressing error | Message to wrong node | Connection ID |

```mermaid
flowchart LR
    subgraph SafetyLayer["Safety Layer (FSoE)"]
        SM["FSoE Master (Safety PLC)"]
        SS["FSoE Slave (Safety I/O Device)"]
    end
    subgraph BlackChannel["Black Channel (Standard EtherCAT)"]
        ECM["EtherCAT Master"]
        SW["EtherCAT Switches/Junctions"]
        ECS["EtherCAT Slave Controller"]
    end
    SM -->|"FSoE Container (embedded in cyclic PDO)"| ECM
    ECM --> SW --> ECS
    ECS -->|"FSoE Container extracted"| SS
    SS -.->|"Safety Response"| ECS
    ECS -.-> SW -.-> ECM -.-> SM
```

### FSoE Frame Structure

An FSoE telegram is carried inside the process data (PDO) of the standard EtherCAT frame. It does not use a separate physical channel — it is a data structure embedded within cyclic data. A typical FSoE frame consists of:

- **Command byte**: Indicates frame type (Process Data, Connection state, Reset, etc.) and toggles.
- **Safety Process Data**: The actual safe input/output data (1 to many bytes, application-dependent).
- **CRC_0 (CRC1)**: First checksum, computed over Command + Data, catching general transmission errors.
- **Connection ID**: Unique identifier per FSoE connection, preventing masquerade/insertion faults.
- **CRC_1 (CRC2)**: Second checksum, computed over Data + Connection ID, providing an independent verification path (required for SIL 3 — a single CRC is treated as insufficient for the fault model).

This two-CRC, dual-channel-equivalent construction gives FSoE a comparable diagnostic coverage to hardwired dual-channel safety circuits, without physically duplicating wiring.

```mermaid
flowchart TD
    A["Command Byte"] --> B["Safety Process Data (1..N bytes)"]
    B --> C["CRC_0 / CRC1"]
    C --> D["Connection ID"]
    D --> E["CRC_1 / CRC2"]
    E --> F["Embedded into Standard EtherCAT PDO"]
```

### Connection Establishment & State Machine

Each FSoE Master-Slave pair maintains an independent logical safety connection, established through a defined state machine per the FSoE specification:

1. **Reset** — Initial/fault-recovery state; no valid safety data exchanged.
2. **Session** — Master and Slave exchange session keys / connection parameters to establish the unique Connection ID.
3. **Connection** — Parameters (watchdog time, safety address) are verified and locked in.
4. **Parameter** — Safety-relevant parameters (e.g., configured watchdog, CRC seed) are transferred and validated.
5. **Data** — Normal cyclic safe data exchange occurs; this is the operational state.

If any fault is detected (CRC mismatch, watchdog expiry, sequence error), the connection transitions back to **Reset**, and all safety outputs are forced to their safe state (typically de-energized/OFF) until the connection is re-established.

```mermaid
stateDiagram-v2
    [*] --> Reset
    Reset --> Session : Start connection
    Session --> Connection : Session keys exchanged
    Connection --> Parameter : Address/watchdog verified
    Parameter --> Data : Parameters validated
    Data --> Reset : Fault detected (CRC/watchdog/sequence error)
    Parameter --> Reset : Validation failure
    Connection --> Reset : Timeout
```

### Watchdog & Timing

Each FSoE connection has a configurable **watchdog time**, set during commissioning based on the safety function's required response time (informed by the machine's risk assessment and stop-time calculations). If a valid, fresh safety frame is not received within this window, the connection faults to Reset and outputs go to their safe state. Typical watchdog values range from single-digit milliseconds to a few hundred milliseconds, depending on the EtherCAT cycle time and the application's Safety Function Response Time (SFRT) budget.

### Safety Process Data Objects

FSoE devices expose their safety data via standard **PDO mapping**, identical in mechanism to standard EtherCAT slaves, but the mapped objects are flagged as safety-relevant in the device's **ESI (EtherCAT Slave Information)** file. Configuration tools (e.g., TwinCAT Safety Editor, Sysmac Studio Safety, TIA Portal for compatible ecosystems) read these ESI definitions to build the safety logic program and automatically generate the FSoE connection parameters, including the Connection ID and CRC seeds — this automated generation is itself a safety-relevant step, since manual duplication of Connection IDs across connections would defeat the anti-masquerade protection.

### Example: Configuring an FSoE Safety Connection (Typical Workflow)

```text
1. Import Slave ESI file containing <FSoE> safety module definitions
2. Add safety slave device to EtherCAT network topology in engineering tool
3. Tool auto-assigns unique FSoE Connection ID (or user confirms auto-generated ID)
4. Map safety process data (e.g., E-Stop input, Safe Torque Off output) 
   to Safety PLC's safety application program
5. Configure Watchdog Time (e.g., 50 ms) based on SFRT calculation
6. Download safety project; CRC of safety program is validated against 
   Safety PLC firmware
7. Perform safety acceptance test (forced I/O verification, response 
   time measurement)
8. Lock/seal safety project (checksum-protected against modification)
```

### Typical Applications

- **Safe Torque Off (STO)** and **Safe Stop 1/2 (SS1/SS2)** on EtherCAT-networked servo drives, eliminating hardwired STO relay wiring.
- **Safety light curtains / laser scanners** reporting muting and object-detection status directly over the fieldbus.
- **E-stop pushbuttons and safety door interlocks** wired to distributed safety I/O terminals (e.g., Beckhoff EL69xx, Omron, etc.) rather than a dedicated safety relay network.
- **Safe motion functions**: Safely Limited Speed (SLS), Safe Direction (SDI), Safe Position — commonly used in robotics and CNC applications where FSoE frames carry safe encoder position data alongside standard motion PDOs.

### Comparison with Related Safety Fieldbus Protocols

| Protocol | Base Fieldbus | SIL Rating | Standard |
| --- | --- | --- | --- |
| FSoE | EtherCAT | SIL 3 | ETG.5100 / IEC 61784-3-12 |
| PROFIsafe | PROFINET/PROFIBUS | SIL 3 | IEC 61784-3-3 |
| CIP Safety | EtherNet/IP, DeviceNet | SIL 3 | IEC 61784-3-2 |
| openSAFETY | POWERLINK (bus-agnostic) | SIL 3 | IEC 61784-3-13 |
| CC-Link IE Safety | CC-Link IE | SIL 3 | IEC 61784-3 |

[Inference] The specific watchdog and CRC seed values in the example workflow above are illustrative; actual values must be derived from a documented risk assessment and the specific safety device's certified operating parameters, as these are application- and device-dependent.

### Conclusion

FSoE provides a certified, SIL 3/PLe-capable means of transmitting safety-critical I/O and motion data over the same physical EtherCAT network used for standard control traffic, avoiding parallel hardwired safety circuits while maintaining rigorous fault detection (repetition, loss, insertion, resequencing, corruption, delay, masquerade, addressing errors) through sequence numbering, dual CRCs, and unique connection IDs. Its black-channel design means the integrity of the safety function does not depend on the EtherCAT transport being inherently safe — only on the FSoE protocol layer itself.

**Related Topics**

- EtherCAT Distributed Clocks and synchronization mechanisms
- Safe Torque Off (STO) implementation on EtherCAT servo drives
- ETG.5100 FSoE specification details and conformance testing
- PROFIsafe protocol comparison and interoperability considerations
- Safety PLC programming per IEC 61508 / IEC 62061 / ISO 13849-1
- EtherCAT Slave Information (ESI) file structure and safety module definitions
- Risk assessment and Safety Function Response Time (SFRT) calculation methodology
- Safe motion functions (SLS, SDI, SLP) in servo drive applications