## Device Description and Capability Files

### Overview

Foundation Fieldbus devices are described to host configuration systems through two distinct but complementary file types: the **Device Description (DD)**, authored in the same Device Description Language shared with HART and Profibus PA, and the **Capability File (CFF)**, a Foundation-Fieldbus-specific file describing a device's Function Block resource requirements before the device is even physically connected to a segment. Understanding the distinction and interaction between these two file types is essential for correctly commissioning and configuring an H1 segment, since each serves a purpose the other cannot fulfill.

### Why Two Separate File Types Are Needed

A DD file describes what a device's parameters, menus, and methods look like once queried live — but a host engineering tool often needs to plan a control strategy's Function Block allocation across devices before those devices are physically present or communicating on the segment (for example, during offline configuration design). The Capability File exists specifically to answer static, pre-connection questions — which Function Blocks does this device model support, and what execution timing resources does each block require — that a live DD-based query cannot answer until the device is actually on the bus and responding.

```mermaid
flowchart TD
    A["Device Description (DD)<br/>Live device parameter/menu structure"] --> B["Used when device is physically connected<br/>and communicating on the segment"]
    C["Capability File (CFF)<br/>Static Function Block resource description"] --> D["Used for offline control strategy design<br/>before device is physically connected"]
    B --> E["Both converge at commissioning:<br/>offline-designed strategy deployed to live device"]
    D --> E
```

### Device Description (DD) Content for Foundation Fieldbus

Foundation Fieldbus DD files follow the same DDL structure described for HART devices, describing:

| DD Content Category | Description |
| --- | --- |
| Function Block Parameters | Each block's configurable parameters, valid ranges, engineering units, default values |
| Transducer Block Parameters | Device-specific calibration, sensor type selection, and hardware-related settings |
| Resource Block Parameters | Device identity, health status, and mode-coordination settings |
| Methods | Structured procedures (e.g., a sensor trim/calibration sequence) presented to the user in a defined step sequence |
| Menus | Hierarchical organization of the device's full parameter set for host display |

Because Foundation Fieldbus devices implement the standardized Resource Block, Transducer Block, and process-control Function Blocks described in the Function Block architecture, a Foundation Fieldbus DD file's structure closely parallels this three-tier block organization, describing each block type's parameters in the context of its role within the overall device model.

### Capability File (CFF) Content

A Capability File is a structured text file (typically following a defined Foundation Fieldbus CFF syntax) describing, for a specific device model, the static resource information needed to plan a control strategy before the device is connected:

| CFF Content Category | Description |
| --- | --- |
| Supported Function Block types | Which block types (AI, AO, PID, etc.) this device model can instantiate |
| Block execution time | The typical/maximum execution time each block type requires, needed for Macrocycle scheduling calculations |
| Number of block instances | How many instances of a given block type the device can simultaneously host (e.g., a device might support only one PID block but multiple AI blocks) |
| Transducer Block options | Available Transducer Block types/configurations for the device's specific sensor or actuator hardware |
| Link Active Scheduler capability | Whether this device model is capable of acting as LAS or Backup LAS |

**Representative CFF structure (illustrative):**

```plaintext
[Device]
  Manufacturer = "ExampleVendor"
  Device_Type = "0xABCD"
  Device_Revision = 1

[Block_AI]
  Block_Tag_Default = "AI-1"
  Execution_Time = 45   $ microseconds, illustrative
  Max_Instances = 4

[Block_PID]
  Block_Tag_Default = "PID-1"
  Execution_Time = 60
  Max_Instances = 1

[LAS_Capable]
  Value = TRUE
```

[Inference: exact CFF syntax, field naming, and structure follow the Fieldbus Foundation's published Capability File specification, which should be consulted directly for byte-exact formatting; the structure above illustrates the general content categories rather than a certified-compliant file.]

### Using Capability Files in Offline Control Strategy Design

```mermaid
sequenceDiagram
    participant Eng as Engineer (Host Configuration Tool)
    participant CFF as Capability File Library
    participant Design as Control Strategy Design Workspace
    Eng->>CFF: Select device model for a planned segment position
    CFF-->>Eng: Return supported blocks, execution times, instance limits
    Eng->>Design: Instantiate Function Blocks (AI, PID, AO) per CFF-declared capability
    Design->>Design: Calculate required Macrocycle length<br/>using declared block execution times
    Note over Eng,Design: Strategy validated against device capability<br/>before any physical device is connected
```

This offline design capability is particularly valuable for large or complex projects, where control strategies must often be engineered, reviewed, and even partially validated well before field devices are physically installed and commissioned — the Capability File allows this planning to proceed using accurate, vendor-specific resource data rather than generic assumptions about block execution timing.

### Convergence at Commissioning

Once a physical device is connected to the segment and communicating, the host system uses the device's live responses (validated against its DD file) to confirm that the actual connected device matches the Capability File assumptions used during offline design — verifying device type, revision, and available block instances align with what was planned:

```mermaid
flowchart TD
    A["Offline: Control strategy designed<br/>using Capability File assumptions"] --> B["Device physically connected to segment"]
    B --> C["Host queries live device<br/>(Resource Block identity, DD-described parameters)"]
    C --> D{"Device identity/revision<br/>matches CFF assumptions?"}
    D -->|Yes| E["Deploy scheduled Function Block configuration<br/>to live device"]
    D -->|No| F["Host flags mismatch;<br/>engineer must reconcile CFF vs. actual device"]
```

A mismatch at this stage — for example, a device revision that supports fewer PID block instances than the Capability File used during design assumed — requires the engineer to reconcile the discrepancy, either by updating the design to match the actual device's capability or by installing a device matching the original Capability File assumptions.

### File Registration and Distribution

Like HART DD files, Foundation Fieldbus DD and Capability Files are typically registered with the Fieldbus Foundation (now part of FieldComm Group following industry consolidation) to ensure a centralized, vendor-independent repository that host configuration tools can draw from, rather than relying solely on files bundled with a specific device shipment. [Inference: current registration processes and the degree of consolidation between Foundation Fieldbus's historical registration process and FieldComm Group's broader device description infrastructure should be verified against current FieldComm Group documentation, as organizational and process details have evolved since Foundation Fieldbus's original introduction.]

### Comparison with HART's Single-File Model

| Aspect | HART | Foundation Fieldbus |
| --- | --- | --- |
| Live parameter/menu description | DD file | DD file (same DDL heritage) |
| Pre-connection resource planning | Not typically required (HART lacks control-in-the-field's offline scheduling need) | Capability File (CFF) — specifically needed due to Macrocycle scheduling requirements |
| Reason for the difference | HART's host-centric control model does not require offline Function Block execution timing planning | Foundation Fieldbus's control-in-the-field model requires knowing block execution timing before deployment to calculate a valid Macrocycle |

This difference directly traces back to the two protocols' differing control architectures: because HART does not distribute control algorithms into field devices with a shared, precisely scheduled communication cycle, it has no equivalent need for a static, pre-connection resource-planning file analogous to the Capability File — HART's DD file alone suffices for its host-centric integration model.

**Key Points**

- DD files describe live, queryable device parameter/menu structure; Capability Files describe static, pre-connection Function Block resource requirements — the two serve distinct, complementary purposes.
- Capability Files exist specifically because Foundation Fieldbus's control-in-the-field model requires Macrocycle scheduling calculations that depend on knowing block execution timing before a device is physically connected.
- Commissioning involves reconciling offline Capability-File-based design assumptions against the actual connected device's live-reported identity and capability.
- HART's simpler, host-centric control model has no equivalent need for a Capability-File-style pre-connection resource planning document.

### Related Topics

- Foundation Fieldbus H1 Architecture
- Function Blocks and Distributed Control Concepts
- Link Active Scheduler and Deterministic Communication
- Device Description Language and Device Integration
- Electronic Data Sheets and Network Configuration
- Comparison of HART, Foundation Fieldbus, and Profibus PA