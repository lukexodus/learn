## HART Command Structure and Device Types

### Overview

HART's command structure organizes all device interaction into a numbered set of request/response operations, tiered by scope of standardization, while its device typing model (driven largely by Device Description Language files) allows a single host system to interoperate with instruments from many vendors without custom per-device software. This reference details the command tiers, the request/response transaction format, key Universal and Common Practice commands, and how HART classifies devices by function and revision capability.

### Command Tier Structure

HART commands are grouped into three numbered ranges, each with a distinct interoperability guarantee:

| Command Class | Number Range | Interoperability Guarantee |
| --- | --- | --- |
| Universal Commands | 0-30 | Every HART-certified device, regardless of vendor or type, must support these |
| Common Practice Commands | 32-121 | Standardized behavior when implemented, but implementation is optional per device |
| Device-Specific Commands | 128-253 | Vendor-defined; behavior is not standardized and requires device-specific documentation (typically supplied via the device's DD file) |

This tiering directly determines what a generic HART host can reliably do with an unknown device out of the box (Universal Commands only) versus what requires either optional-feature detection (Common Practice) or vendor-specific integration (Device-Specific).

### Key Universal Commands

| Command # | Name | Function |
| --- | --- | --- |
| 0 | Read Unique Identifier | Returns manufacturer ID, device type, and the device's unique 38-bit identifier |
| 1 | Read Primary Variable | Returns the PV value and its engineering unit code |
| 2 | Read Loop Current and Percent of Range | Returns the analog loop current and PV as percent of configured range |
| 3 | Read Dynamic Variables and Loop Current | Returns PV, SV, TV, QV (the four standard dynamic variables) plus loop current |
| 6 | Write Polling Address | Sets the device's short-frame polling address (used for Multidrop configuration) |
| 12 | Read Message | Returns a user-configurable 24-character message field |
| 13 | Read Tag, Descriptor, Date | Returns device tag, long descriptor text, and configuration date |
| 20 | Read Long Tag | Returns an extended (32-character) device tag, added in later HART revisions |

### Key Common Practice Commands

| Command # | Name | Function |
| --- | --- | --- |
| 33 | Read Transmitter Variables | Reads specific device variables by code, beyond the fixed PV/SV/TV/QV slots |
| 34 | Write Damping Value | Configures signal damping (response smoothing) time constant |
| 35 | Write Range Values | Sets the upper/lower range values corresponding to 4 mA and 20 mA |
| 36/37 | Set Upper/Lower Range Value | Sets range endpoint to the current applied input (calibration-style range-setting) |
| 38 | Reset Configuration Changed Flag | Clears the device's "configuration changed" status flag after a host has acknowledged a change |
| 40 | Enter/Exit Fixed Current Mode | Forces the loop current to a fixed value, typically for loop testing/calibration |
| 42 | Perform Device Reset | Initiates a device reset |
| 48 | Read Additional Device Status | Returns extended diagnostic status beyond the basic response status byte |

### Request/Response Transaction Structure

Every HART command exchange follows the same basic request/response pattern, with the response always including a two-byte status field indicating command execution result and device health:

```mermaid
sequenceDiagram
    participant Host as Master (Host System)
    participant Dev as Field Device
    Host->>Dev: Command Frame (Address, Command #, Byte Count, Data)
    Dev->>Dev: Validate command, execute if applicable
    Dev-->>Host: Response Frame (Address, Command #, Byte Count,<br/>Response Code, Device Status, Data, Checksum)
```

**Response status byte structure (two bytes, response code + device status):**

| Byte | Content |
| --- | --- |
| Response Code | 0 = command executed successfully; non-zero values indicate specific error conditions (e.g., invalid selection, parameter too large, command not implemented) |
| Device Status | Bit-mapped flags: device malfunction, configuration changed, cold start, more status available, loop current fixed/saturated |

The Device Status byte's bit-mapped health flags allow a host system to detect device-level conditions (such as "configuration changed since last acknowledged" or "device malfunction") on every single response, without needing a separate diagnostic poll — a lightweight, always-present health-monitoring mechanism layered into ordinary command traffic.

### Device Description Language (DDL) and DD Files

Beyond the numbered command set itself, HART relies on **Device Description (DD) files**, written in the standardized Device Description Language, to describe a specific device's parameters, menu structure, units, and valid ranges to a host system — conceptually parallel to the role EDS files play for CIP devices or CANopen. A DD file allows a generic HART host (a DCS engineering workstation, an Asset Management System, or a handheld communicator) to present a device's full parameter set, including Device-Specific Commands, using vendor-supplied structure and text, without requiring the host vendor to write custom integration software for every field device model.

```mermaid
flowchart TD
    A["Device Manufacturer authors DD file<br/>(device parameters, menus, units, valid ranges)"] --> B["DD file registered with FieldComm Group"]
    B --> C["Host system / handheld loads DD file<br/>from local library or online registry"]
    C --> D["Host presents device parameters<br/>using DD-defined structure, without custom code"]
```

[Inference: the specific registration and distribution process for DD files, and the degree to which modern host systems rely on DD versus newer descriptor formats such as FDI (Field Device Integration) packages, has evolved since HART's original introduction and should be verified against current FieldComm Group documentation for a given deployment.]

### Device Types by Communication Role

HART devices are also functionally classified by their role in a communication exchange, independent of the command tiers above:

| Device Role | Description |
| --- | --- |
| Field Device (Slave) | The instrument itself (transmitter, positioner, actuator) — responds to commands, never initiates |
| Primary Master | Typically the control system (DCS/PLC) performing regular cyclic polling |
| Secondary Master | Handheld communicator or configuration tool used intermittently |

### Dynamic Variables

HART standardizes access to up to four "dynamic variables" per device via fixed slot codes, regardless of the underlying physical measurement, providing a consistent addressing scheme across different instrument types:

| Slot | Typical Content (device-dependent) |
| --- | --- |
| PV (Primary Variable) | The main measured/controlled process value (e.g., pressure for a pressure transmitter) |
| SV (Secondary Variable) | A secondary measurement (e.g., sensor temperature) |
| TV (Tertiary Variable) | A third measurement, if applicable |
| QV (Quaternary Variable) | A fourth measurement, if applicable |

Because PV/SV/TV/QV are fixed slots rather than a variable-length list, a device with more than four measurements of interest must expose the remainder via Common Practice Command 33 (Read Transmitter Variables) using variable codes, rather than through the basic dynamic variable read commands.

### Device Revision and Capability Negotiation

A host system determines a connected device's capabilities primarily through Command 0 (Read Unique Identifier), which returns the device's HART protocol revision, device type code, and manufacturer ID — allowing the host to select the correct DD file and determine which Common Practice and Device-Specific commands the device is likely to support before attempting to use them. [Inference: hosts that lack the exact matching DD file may fall back to generic Universal-Command-only interaction, or use a closely related DD as an approximation, depending on the specific host software's fallback behavior.]

**Key Points**

- Command tiering (Universal/Common Practice/Device-Specific) is the mechanism that guarantees baseline interoperability while still permitting vendor-specific extension.
- Every HART response carries a standardized two-byte status field, providing lightweight, always-on device health signaling independent of any dedicated diagnostic command.
- DD files, not the command numbers alone, are what let a generic host present a rich, vendor-specific configuration interface without custom per-device software.
- The fixed PV/SV/TV/QV dynamic variable slots provide a consistent baseline addressing scheme across instrument types, with Command 33 required for devices exposing more than four variables.

### Related Topics

- HART Protocol Architecture and Frequency Shift Keying
- WirelessHART Mesh Network Architecture and Security
- Electronic Data Sheets and Network Configuration
- HART Multidrop Network Configuration
- FieldComm Group FDI (Field Device Integration) Packages
- Comparison of HART, Foundation Fieldbus, and Profibus PA