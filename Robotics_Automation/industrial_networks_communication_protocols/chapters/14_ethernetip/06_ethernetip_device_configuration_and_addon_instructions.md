## EtherNet/IP Device Configuration and Add-On Instructions

### Overview

EtherNet/IP device configuration and Add-On Instructions (AOIs) together define how field devices are integrated into a controller project and how the resulting device data and logic are packaged for reuse. Device configuration establishes the CIP connection parameters and data mapping between a controller and an EtherNet/IP device, while Add-On Instructions (a Rockwell Automation-originated but now broadly recognized concept in EtherNet/IP engineering practice) encapsulate device-specific logic and data structures into reusable, standardized blocks.

### Key Points

- **EDS files as the device description mechanism**: EtherNet/IP devices are described using Electronic Data Sheet (EDS) files, an ASCII text-based format (analogous in purpose to PROFINET's GSDML but structurally distinct) that declares a device's CIP objects, parameters, Assembly Object instances, and connection types, allowing engineering tools to recognize and configure the device.
- **EDS file registration and vendor sourcing**: EDS files are provided by device vendors and must be registered/imported into the engineering tool's device catalog before the device can be added to a project; ODVA also maintains conformance testing that verifies a vendor's EDS file and device behavior match.
- **Connection configuration during device addition**: When adding an EtherNet/IP device to a controller project, the engineer configures the CIP connection type (e.g., Exclusive Owner, Input Only, Listen Only), the target Assembly Object instances for input/output/configuration data, and the Requested Packet Interval (RPI).
- **Add-On Instructions (AOIs)**: Reusable, encapsulated logic blocks that bundle device-specific control logic, data structures, and parameters into a single, standardized instruction that can be dropped into controller logic — reducing engineering time and ensuring consistent implementation of a given device type (e.g., a standardized AOI for a specific drive model handling its start/stop/fault-reset logic and status interpretation).
- **AOI structure**: An AOI typically defines its own local tags (internal working data), input/output parameters (the interface exposed to the calling logic), and encapsulated logic (ladder logic, structured text, or function block logic implementing the device's control behavior) — presenting a clean, reusable interface to the broader application program.
- **Vendor-supplied vs. custom AOIs**: Device vendors frequently supply pre-built AOIs alongside EDS files for their devices (e.g., a drive manufacturer's AOI handling standard drive control/status words), while integrators may also develop custom AOIs to standardize logic patterns across a plant or machine family for devices lacking vendor-supplied AOIs or requiring site-specific behavior.
- **Configuration Assembly vs. I/O Assembly**: Beyond cyclic I/O data (I/O Assembly), many EtherNet/IP devices support a Configuration Assembly, allowing device-specific configuration parameters to be set during connection establishment (via explicit messaging as part of the Forward Open sequence) rather than requiring separate post-connection parameter writes.

### EDS File vs. GSDML Comparison

| Characteristic | EtherNet/IP EDS | PROFINET GSDML |
| --- | --- | --- |
| File format | ASCII text-based | XML-based |
| Governing body | ODVA | PI (PROFIBUS & PROFINET International) |
| Declares | CIP objects, Assembly instances, parameters | Modules/submodules, slots, parameters |
| Vendor/device identification | Vendor ID + Product Code + Device Type | Vendor ID + Device ID |

### Device Configuration and AOI Integration Workflow

```mermaid
graph TD
    A[Vendor Provides EDS File] --> B[Import EDS into Engineering Tool Catalog]
    B --> C[Add Device to Controller Project]
    C --> D[Configure CIP Connection<br/>Assembly Instances, Connection Type, RPI]
    D --> E[Device I-O Data Mapped to Controller Tags]
    E --> F[Add-On Instruction Wraps Device Tags<br/>Encapsulated Control Logic]
    F --> G[AOI Instance Used in Application Program]
```

### AOI Internal Structure

```mermaid
graph LR
    A[AOI Input Parameters<br/>e.g., Start Command, Speed Setpoint] --> B[Encapsulated Logic<br/>Ladder/Structured Text/Function Block]
    B --> C[AOI Output Parameters<br/>e.g., Running Status, Fault Code]
    B --> D[Local Tags<br/>Internal Working Data, Not Exposed]
```

### Example: Configuring a Drive Using Vendor EDS and AOI

1. **Obtain and import the drive's EDS file** into the controller engineering software's device catalog, verifying it matches the drive's exact model and firmware revision.
2. **Add the drive to the project**, selecting the appropriate connection type (typically Exclusive Owner for a controller that owns the I/O connection) and confirming the Assembly Object instances for the drive's standard I/O data set.
3. **Configure the RPI** based on the application's control loop requirements, balancing responsiveness against network bandwidth consumption.
4. **Import and instantiate the vendor-supplied AOI** for the drive, mapping the AOI's input/output parameters to the device's mapped I/O tags, and use the AOI instance within application logic (e.g., calling the AOI to command start/stop and read status) rather than manipulating raw I/O bits directly.
5. **Validate mapped data and AOI behavior** during commissioning, confirming status bits, fault codes, and control commands behave as expected against the device's actual physical response.

### Configuration Considerations

1. **Keep EDS files and AOIs version-matched to device firmware**: As with GSDML, using an outdated EDS file or AOI version against newer device firmware can result in missing parameters or incorrect data interpretation.
2. **Standardize AOI usage across similar device types**: Using consistent AOIs for the same device class across a plant improves maintainability and reduces the risk of inconsistent logic implementations by different engineers.
3. **Document custom AOI logic thoroughly**: Since AOIs encapsulate logic that may not be immediately visible when browsing the top-level application program, clear internal documentation within the AOI is important for future troubleshooting and modification.
4. **Verify connection type matches the application's control ownership needs**: Selecting an incorrect connection type (e.g., Listen Only when exclusive control is needed) can result in the device not accepting output commands as expected.

### Conclusion

EDS files and Add-On Instructions together form the practical engineering workflow for integrating EtherNet/IP devices into a controller application — EDS files provide the device description needed for connection configuration, while AOIs encapsulate the resulting device data and control logic into reusable, standardized building blocks. This combination parallels PROFINET's GSDML-driven engineering workflow in purpose, while reflecting EtherNet/IP's CIP-centric object model and the broader Rockwell Automation-originated AOI convention now common across EtherNet/IP engineering practice.

**Related Topics**

- EDS File Structure and CIP Object Declaration
- Assembly Object Configuration for I/O and Configuration Data
- Add-On Instruction Development Best Practices
- Connection Type Selection (Exclusive Owner, Input Only, Listen Only)
- Vendor Device Certification and ODVA Conformance Testing
- EtherNet/IP Commissioning and Device Replacement Workflows