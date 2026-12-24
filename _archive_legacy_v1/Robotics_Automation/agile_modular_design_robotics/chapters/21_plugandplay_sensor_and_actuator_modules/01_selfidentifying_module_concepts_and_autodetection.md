## Self-Identifying Module Concepts and Auto-Detection


### Overview

Self-identifying modules are hardware/firmware subsystems designed so that when physically connected to a robotic system, the host controller can automatically determine what the module is, what capabilities it offers, and how to communicate with it — without requiring manual configuration, hardcoded assumptions, or pre-shipped knowledge of exactly which module will be attached. This is the foundational enabling concept behind true plug-and-play modularity in robotics, analogous in spirit to USB device enumeration or PC peripheral plug-and-play, adapted to the constraints of embedded robotic hardware and real-time buses.

### Why Self-Identification Matters for Modular Robotics

**Key Points**

- Without self-identification, a host controller must be pre-configured (at compile time or via manual setup) with exact knowledge of every module that will ever be attached — this defeats much of the practical benefit of a modular architecture, since swapping a module type (e.g., replacing a force sensor with a different force sensor model) requires reflashing or reconfiguring the host.
- Self-identifying modules enable field reconfigurability: a technician can swap a faulty joint module for a spare, or upgrade a sensor module to a newer revision, and the host system adapts automatically rather than requiring firmware changes.
- This concept underlies product lines offering configurable module counts or types (e.g., a modular robot arm sold with interchangeable end-effector modules), where the host controller cannot know at manufacturing time which specific end-effector will eventually be attached.

### Core Components of a Self-Identification Scheme

#### 1. Unique Module Identity Data

Every self-identifying module stores, typically in non-volatile memory (EEPROM, flash, or a dedicated identification IC) onboard the module itself, a structured identity record. A typical minimal identity record includes:

| Field | Purpose |
| --- | --- |
| Vendor/Manufacturer ID | Identifies who produced the module, useful in multi-vendor ecosystems |
| Product/Type ID | Identifies the module's functional type (e.g., "6-axis force/torque sensor") |
| Hardware Revision | Distinguishes physical hardware variants that may have different electrical characteristics |
| Firmware Version | Identifies the onboard firmware version, relevant for compatibility checks |
| Serial Number | Uniquely identifies the individual physical unit, useful for traceability and calibration data association |
| Capability Descriptor | Machine-readable description of what the module can do (see below) |

**Example**

A minimal identity record for a joint actuator module might be encoded as a compact binary structure stored in an onboard EEPROM:



```
[Vendor ID: 2 bytes][Product ID: 2 bytes][HW Rev: 1 byte]
[FW Version: 2 bytes][Serial: 4 bytes][Capability flags: 4 bytes]
```

On power-up or connection, the host reads this structure (e.g., via an I2C EEPROM read, or a dedicated CAN identification message) before attempting any functional communication with the module.

#### 2. Capability Descriptors

Beyond bare identity, a self-identifying module typically also describes what it can do, allowing the host to adapt its behavior without hardcoded per-module-type logic:

- **Interface capabilities:** which communication bus/protocol the module uses, its supported bit rate, and message format version.
- **Functional capabilities:** for a sensor module, what physical quantities it measures, units, resolution, and valid range; for an actuator module, torque/velocity limits, control modes supported (position/velocity/torque), and safety limit values.
- **Calibration data:** module-specific calibration coefficients (e.g., sensor offset/gain, encoder zero-position offset) stored on the module itself so that swapping a module also carries its correct calibration data along with it, rather than requiring the host to store and correctly re-apply per-serial-number calibration data separately.

**[Inference]** Storing calibration data on the module itself (rather than centrally on the host) is a strong practice for field-swappable modules, since it prevents a swapped-in replacement module from silently operating with the previous module's stale calibration values — however, the specific data format and versioning of calibration records needs careful design to remain compatible as module hardware revisions evolve.

### Auto-Detection Mechanisms by Bus Type

#### CAN Bus: Identification via Reserved Messages

```mermaid
sequenceDiagram
    participant Host
    participant Module
    Host->>Module: Broadcast: Identify Request (reserved ID)
    Module->>Host: Response: Vendor/Product/Serial ID
    Host->>Module: Request: Capability Descriptor
    Module->>Host: Response: Capability data (multi-frame if needed)
    Host->>Host: Build runtime device map
```

- A common pattern reserves a specific arbitration ID (or ID range) exclusively for identification/enumeration traffic, separate from the module's normal operational message IDs.
- On host boot or module hot-plug detection, the host broadcasts an identification request; every attached module responds (potentially with a randomized or address-based delay to avoid response collisions) with its identity record, allowing the host to build a runtime map of attached modules before beginning normal operation.

#### I2C/SPI: Identification via Standard Registers

- Many I2C/SPI sensor ICs include a standard "WHO_AM_I" or device ID register at a fixed address, readable by the host without needing to know anything else about the device in advance — a widely used pattern in commercial sensor ICs (IMUs, pressure sensors) that custom modular robotic sensor modules often adopt for consistency with existing sensor conventions.
- For modules with onboard EEPROM identity storage, the host reads a fixed, well-known EEPROM address/register at connection time to retrieve the full identity record, following the same principle as the CAN reserved-ID pattern but using a fixed memory address instead of a reserved message ID.

#### EtherCAT: Standardized Identification via ESI

- EtherCAT slaves are identified through standardized vendor ID and product code fields read directly from the ESC (EtherCAT Slave Controller) hardware during network scan, cross-referenced against an ESI (EtherCAT Slave Information) XML file that describes the device's full capabilities, process data mapping, and configuration parameters.
- This is a more formalized, industry-standardized version of the same self-identification principle — the ESI file essentially serves as an externally-provided (rather than fully self-contained) capability descriptor, requiring the host/engineering tool to have access to the correct ESI file for a given device.

### Auto-Detection Workflow: Host-Side Logic

**Example**

A typical host-side auto-detection and integration sequence for a modular robot arm at power-up:

1. Scan all bus segments for attached modules using the bus-appropriate identification mechanism (CAN broadcast, I2C register read, EtherCAT network scan).
2. For each detected module, retrieve its identity record and capability descriptor.
3. Cross-reference the Vendor/Product ID against an internal or external module database to determine the appropriate driver/interface logic to instantiate for that module type.
4. Validate hardware/firmware revision compatibility — reject or flag modules whose revision falls outside a supported range rather than attempting to communicate using potentially incompatible assumptions.
5. Load or request module-specific calibration data (either from the module itself or from a host-side database keyed by the module's serial number).
6. Register the module's functional interface (e.g., "Joint 3: 1-DOF rotary actuator, torque mode available") into the host's runtime device map, making it available to higher-level motion planning or control software.
7. Only after successful identification and validation does the host begin issuing normal operational commands to the module.

### Handling Unknown or Unsupported Modules

**Key Points**

- A robust auto-detection scheme must explicitly define behavior when a module reports an identity the host does not recognize (e.g., a newer module type released after the host firmware was last updated) — options include refusing to activate the module and raising a diagnostic alert, or, where the capability descriptor is generic enough, falling back to a best-effort generic interface (e.g., treating any module reporting "generic analog sensor" capability flags with basic generic handling even without model-specific logic).
- Firmware/hardware revision mismatches (a module reporting a revision the host's driver logic was not validated against) should generally be flagged rather than silently assumed compatible, since undocumented behavioral differences between hardware revisions are a realistic source of subtle integration bugs. **[Inference]** — the appropriate strictness (hard refusal vs. warning-and-proceed) depends on the safety criticality of the specific module type; a safety-relevant actuator module likely warrants stricter enforcement than a non-critical status LED module.

### Hot-Plug Detection

Beyond identification content, a module must be electrically and/or protocol-detectable as newly connected or removed at runtime, not only at system power-up:

- **Physical detection signal:** Some connector designs include a dedicated presence-detect pin (a short pin that makes contact slightly before or after the main signal pins) allowing the host to electrically detect insertion/removal events independent of the communication protocol itself.
- **Protocol-level detection:** On a shared bus like CAN, module presence can be inferred from the appearance/disappearance of expected periodic heartbeat messages; absence of an expected heartbeat beyond a timeout is treated as a disconnection event.
- **[Inference]** True hot-plug support (safely connecting/disconnecting a module while the system is powered and operating) requires additional electrical design considerations beyond cold-boot auto-detection alone — such as hot-plug-safe connector pin sequencing (ensuring ground/power pins mate before signal pins) — which should be evaluated separately from the identification protocol logic itself if live-swapping is a genuine system requirement.

### Illustration: Self-Identification Data Flow (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300">
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold">Module Self-Identification Flow (svg_diagram)</text>
<rect x="40" y="50" width="160" height="80" fill="none" stroke="black" stroke-width="2" />
<text x="120" y="75" text-anchor="middle" font-size="10">Module</text>
<text x="120" y="95" text-anchor="middle" font-size="9">Onboard EEPROM:</text>
<text x="120" y="110" text-anchor="middle" font-size="9">Vendor/Product/Serial</text>
<text x="120" y="122" text-anchor="middle" font-size="9">Capabilities + Calibration</text>
<line x1="200" y1="90" x2="300" y2="90" stroke="black" stroke-width="2" marker-end="url(#arrow)" />
<text x="250" y="80" text-anchor="middle" font-size="9">Identify Request/Response</text>
<rect x="300" y="50" width="160" height="80" fill="none" stroke="black" stroke-width="2" />
<text x="380" y="75" text-anchor="middle" font-size="10">Host Controller</text>
<text x="380" y="95" text-anchor="middle" font-size="9">Module Database</text>
<text x="380" y="110" text-anchor="middle" font-size="9">Cross-reference &amp;</text>
<text x="380" y="122" text-anchor="middle" font-size="9">Compatibility Check</text>
<line x1="380" y1="130" x2="380" y2="180" stroke="black" stroke-width="2" marker-end="url(#arrow)" />
<rect x="300" y="180" width="160" height="60" fill="lightblue" stroke="black" />
<text x="380" y="205" text-anchor="middle" font-size="9">Runtime Device Map</text>
<text x="380" y="220" text-anchor="middle" font-size="9">(Available to motion</text>
<text x="380" y="232" text-anchor="middle" font-size="9">planning / control)</text>
</svg>

### Design Recommendations

**Key Points**

- Reserve identification/enumeration traffic on a well-known ID, address, or protocol phase distinct from normal operational communication, so identification logic remains simple and does not need to coexist with arbitrary operational message traffic.
- Version the identity/capability descriptor format itself (not just the module hardware/firmware), so that future descriptor format changes can be detected and handled gracefully by older host software rather than being silently misparsed.
- Store calibration and capability data on the module rather than centrally where field-swappability is a design goal, accepting the added onboard non-volatile memory and read logic as a worthwhile tradeoff for reduced field configuration burden.
- Define and test explicit behavior for unknown, incompatible, and absent modules as first-class cases in the auto-detection logic, not as an afterthought — these edge cases are what technicians will actually encounter during field service.

**Related Topics**

- CAN bus identification message design and reserved arbitration ID conventions
- EtherCAT ESI (EtherCAT Slave Information) file structure and network scan procedures
- Hot-plug-safe connector pin sequencing for live module swapping
- On-module calibration data storage formats and versioning strategies
- Capability descriptor schema design for heterogeneous multi-vendor module ecosystems