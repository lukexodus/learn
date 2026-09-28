## PROFINET Device Model and GSDML Files

### Overview

The PROFINET device model defines the structural framework by which field devices expose their I/O data, parameters, and diagnostic capabilities to engineering tools and I/O Controllers. GSDML (General Station Description Markup Language) is the XML-based file format that formally describes a device according to this model, enabling vendor-neutral engineering tool integration without requiring device-specific configuration software.

### Key Points

- **Modular device model**: PROFINET devices are structured hierarchically as a **Device**, containing one or more **Slots**, each of which can hold a **Module**, which in turn can contain **Submodules**. This mirrors the physical modularity of devices like modular remote I/O racks, where each slot corresponds to a physical or virtual card position.
- **Slots and subslots**: A **Slot** represents a mounting position (physical or logical) within a device; a **Subslot** allows further subdivision within a module (e.g., a module with multiple channels, each represented as a subslot). Slot 0 is conventionally reserved for the device's head/interface module itself.
- **Modules and submodules carry the actual I/O data definitions**: Each module/submodule defines the input and output data it exchanges cyclically (its data structure, byte length) as well as any acyclic parameters it accepts (configuration values written during device parameterization).
- **GSDML as the machine-readable device description**: A GSDML file is an XML document, validated against a PI-published XML schema, that declares a device's supported modules/submodules, their I/O data structures, parameter ranges, supported Conformance Class, diagnostic alarm types, and identification data (vendor ID, device ID).
- **Vendor ID and Device ID**: Every PROFINET device carries a unique combination of Vendor ID (assigned by PI to the manufacturer) and Device ID (assigned by the vendor to the specific device type), used by engineering tools and controllers to positively identify device type during commissioning and GSDML matching.
- **I&M (Identification & Maintenance) data**: A standardized set of data records (I&M0 through I&M4) that PROFINET devices maintain, including order number, serial number, hardware/firmware revision, and installation date/location — enabling consistent asset tracking and diagnostics across vendors.
- **GSDML versioning and device firmware alignment**: A GSDML file corresponds to a specific device firmware/hardware revision; using a mismatched GSDML version (e.g., an older GSDML with newer device firmware) can result in the engineering tool presenting incomplete or incorrect module/parameter options.

### Device Model Hierarchy

```mermaid
graph TD
    A[PROFINET Device] --> B[Slot 0 - Device Head/Interface Module]
    A --> C[Slot 1 - Module]
    A --> D[Slot 2 - Module]
    C --> E[Subslot 1 - Submodule<br/>Channel-Level I/O Data]
    C --> F[Subslot 2 - Submodule<br/>Channel-Level I/O Data]
    D --> G[Subslot 1 - Submodule<br/>I/O Data + Parameters]
```

### GSDML File Content Structure

| Section | Content |
| --- | --- |
| Device Identity | Vendor ID, Device ID, device family, order number |
| Device Access Point (DAP) | Base device definition, supported slot structure, Conformance Class |
| Module Definitions | Available modules, their slot compatibility, I/O data length/structure |
| Submodule Definitions | Channel-level data structures nested within modules |
| Parameter Records | Configurable parameters, valid ranges, default values, data types |
| Diagnostic Alarms | Supported alarm types and associated diagnostic text |
| Graphics/Icons | Device and module icons for engineering tool visualization |

### Example: GSDML-Driven Engineering Workflow

1. **Vendor provides a GSDML file** matching the exact device order number and firmware revision being deployed.
2. **Engineering tool imports the GSDML** (e.g., via a GSD management function in TIA Portal or a comparable engineering environment), parsing the XML to populate a device catalog entry with available modules and parameters.
3. **Engineer drags the device into the project topology**, selecting specific modules for each slot based on the physical hardware configuration (e.g., a modular I/O rack with digital input, digital output, and analog input cards in slots 1–3).
4. **Engineer configures acyclic parameters** (e.g., analog input range, filter time constants) using the parameter definitions declared in the GSDML, with the tool enforcing valid ranges as specified in the file.
5. **Project is compiled and downloaded**, generating the actual cyclic I/O data mapping and parameterization telegrams sent to the device during startup, based entirely on the GSDML-declared structure.

### Common GSDML-Related Issues

| Issue | Cause | Resolution Approach |
| --- | --- | --- |
| Device not recognized in engineering tool catalog | GSDML not imported, or corrupted file | Re-import correct GSDML from vendor |
| Incorrect/missing module options in configuration | GSDML version mismatch with device firmware | Obtain GSDML matching exact firmware revision |
| Parameter values rejected during download | Parameter value outside GSDML-declared valid range | Verify configured value against GSDML parameter definition |
| Device identified but with wrong default module set | Incorrect Device Access Point (DAP) variant selected | Reselect correct DAP matching physical device variant |

[Inference — specific troubleshooting steps and error message wording vary by engineering tool vendor and version.]

### Conclusion

The PROFINET device model's slot/subslot/module/submodule hierarchy provides a consistent, vendor-neutral structure for describing how a device organizes its I/O data and parameters, while GSDML files serve as the formal, machine-readable declaration of that structure for any given device. Correct GSDML file management — ensuring version alignment with device firmware and accurate vendor/device identification — is a routine but critical commissioning task, since mismatches are a common source of engineering tool configuration errors.

**Related Topics**

- PROFINET Identification & Maintenance (I&M) Data Records
- Device Access Point (DAP) Variants and Selection
- PROFINET Commissioning and Device Replacement Workflows
- Vendor ID/Device ID Registration and PI Certification Process
- Acyclic Parameterization and Record Data Exchange
- PROFINET Diagnostic Alarm Types and Handling