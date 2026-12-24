## HART and Fieldbus Protocols

### Overview

HART (Highway Addressable Remote Transducer) and the broader family of fieldbus protocols — Foundation Fieldbus, PROFIBUS PA (previously addressed in the PROFINET/PROFIBUS material) — represent the communication layer connecting field instrumentation (transmitters, positioners, analyzers) to control systems at Purdue Model Level 0/1. Where earlier material in this curriculum addressed sensors and actuators broadly, this material focuses specifically on the communication protocols that carry data and configuration information between smart field devices and the controllers or asset management systems that use them.

### HART Protocol Fundamentals

**Key Points**

- **Hybrid Analog-Digital Signaling**: HART's distinguishing characteristic is that it superimposes a digital signal onto the traditional 4-20mA analog current loop, using frequency-shift keying (FSK) based on the Bell 202 telephone communication standard, allowing digital data to coexist with the primary analog measurement on the same two wires.
- **Backward Compatibility**: This design allows a HART-capable device to be installed in a system that only reads the analog 4-20mA signal (ignoring the digital component entirely) while still providing the option for HART-aware systems to access additional digital information — a deliberate design choice that eased industry adoption without requiring wholesale replacement of existing analog infrastructure.
- **Digital Data Beyond the Primary Measurement**: The HART digital channel allows a smart transmitter to communicate secondary variables, diagnostic status, device identification, and configuration parameters (such as range and damping settings) that a simple analog signal cannot convey, supporting more sophisticated device management and predictive maintenance capability.
- **Multidrop Mode**: HART also supports a multidrop configuration mode, in which multiple HART devices share a single communication pair using pure digital communication (with the analog signal fixed at a constant value), trading the simplicity of single-device analog loops for the ability to network multiple devices over shared wiring — though multidrop mode sees more limited adoption than the standard point-to-point analog-plus-HART configuration. [Unverified: relative adoption rates of multidrop versus standard point-to-point HART configurations vary by industry and are not precisely quantifiable from general sources.]
- **HART Communicators**: Handheld or software-based HART communicator devices allow technicians to interrogate and configure HART field devices directly, connecting to the HART signal at any point along the loop.

### Foundation Fieldbus

**Key Points**

- **Fully Digital Communication**: Unlike HART's hybrid analog-digital approach, Foundation Fieldbus (developed by the Fieldbus Foundation, now part of FieldComm Group) is a fully digital communication protocol, replacing the 4-20mA analog signal entirely with digital data exchange over a shared two-wire bus.
- **Foundation Fieldbus H1 and HSE**: The standard defines a low-speed variant (H1, operating at 31.25 kbit/s, typically used for field device connectivity) and a high-speed Ethernet variant (HSE, High Speed Ethernet, used for backbone/host-level communication), addressing different layers of the overall control system communication hierarchy.
- **Function Block Architecture**: Foundation Fieldbus incorporates a function block programming model directly within field devices, allowing certain control functions (such as PID control) to potentially execute within the field device itself rather than requiring all control logic to reside in a centralized controller — a distributed control capability that goes beyond simple data transmission.
- **Deterministic Bus Scheduling**: Foundation Fieldbus H1 uses a scheduled, deterministic communication approach (link active scheduler) to ensure predictable data delivery timing across all devices sharing the bus, relevant for control applications with defined timing requirements.

### Comparative Positioning of HART and Fieldbus Options

**Key Points**

- **HART's Advantage**: Backward compatibility with existing 4-20mA infrastructure and widespread industry familiarity make HART the most commonly encountered smart field device protocol across process industries, particularly valuable for brownfield (existing facility) instrumentation upgrades where full rewiring is impractical.
- **Foundation Fieldbus and PROFIBUS PA's Advantage**: Fully digital communication provides greater bandwidth for diagnostic data and, in Foundation Fieldbus's case, distributed function block control capability, generally favored in new (greenfield) process automation installations where the infrastructure can be designed around fully digital fieldbus from the outset.
- **WirelessHART as a Wireless Extension**: As discussed in the remote site and wireless architecture material, WirelessHART extends HART's device model to a wireless mesh network topology, providing an option for field device connectivity where running wired infrastructure is impractical or costly.

```mermaid
graph TD
    subgraph HART["HART Protocol"]
        Analog[4-20mA Analog Signal] --> FSK[FSK Digital Overlay]
        FSK --> Comm[HART Communicator: Diagnostics, Configuration]
    end
    subgraph FF["Foundation Fieldbus"]
        H1[H1: Low-Speed Field Bus, 31.25 kbit/s] --> HSE[HSE: High-Speed Ethernet Backbone]
        H1 --> FuncBlock[Function Blocks: Distributed Control Logic]
    end
    Field[Field Transmitter / Positioner] --> HART
    Field --> FF
```

### Security Considerations Specific to HART and Fieldbus Protocols

**Key Points**

- **HART Configuration Access Lacks Strong Authentication**: Because any HART communicator connected to the loop can typically read and write a device's configuration parameters, unauthorized physical access to the HART signal path (which, given the hybrid analog design, is the same wiring carrying the primary process measurement) could allow undetected manipulation of device range, calibration, or alarm threshold settings without necessarily alerting the control system to a change in the underlying instrument's behavior. [Unverified: specific authentication capabilities have evolved across successive HART protocol revisions, including HART 7 with certain enhanced features; current device and communicator documentation should be consulted for a specific deployment's capabilities.]
- **Foundation Fieldbus Bus-Level Access**: Similar to PROFIBUS's serial bus architecture, Foundation Fieldbus's shared two-wire bus means that unauthorized access generally requires physical connection to the bus, providing an implicit, physical-access-dependent protection rather than a protocol-level authentication mechanism.
- **Downstream Consequence Given Level 0/1 Position**: As discussed in the sensors and actuators material, manipulation at this instrumentation communication layer can defeat security controls implemented at every layer above it — a maliciously reconfigured HART transmitter reporting falsified values will cause a PLC or DCS to make process control decisions based on that false input, regardless of how well the PLC or DCS itself is secured.
- **Asset Management System Integration Risk**: Modern HART and Foundation Fieldbus deployments are frequently integrated with centralized asset management software that aggregates device configuration and diagnostic data across a facility; compromise of this centralized asset management system could provide broad visibility into, and in some configurations write access to, field device configurations across the entire facility rather than requiring device-by-device physical access.
- **Multidrop and Networked Configurations Increase Reach**: While standard point-to-point HART limits physical access requirements to a single device's loop, multidrop HART and Foundation Fieldbus's inherently multi-device bus architecture mean that access to one point on the shared communication medium potentially provides reach to multiple devices, increasing the consequence of a single physical access compromise.

### Mitigation Approaches

**Key Points**

- **Physical security for field wiring and junction boxes**: Securing cabinets, junction boxes, and cable runs carrying HART or Foundation Fieldbus communication against unauthorized physical access, consistent with the general field instrumentation physical security principles discussed elsewhere in this curriculum.
- **HART communicator and configuration tool access control**: Restricting physical possession and use of HART communicators to authorized instrumentation technicians, and maintaining configuration change logs where the asset management system or communicator supports logging capability.
- **Asset management system hardening**: Applying the same rigor to centralized HART/Foundation Fieldbus asset management software as to other engineering and configuration systems discussed throughout this curriculum — access control, network segmentation, and patch management — given its aggregated visibility and control across the field device fleet.
- **Configuration baselining for critical field devices**: Maintaining known-good baselines of critical field device configuration parameters (range, calibration, alarm thresholds), enabling detection of unauthorized changes through periodic comparison, particularly for safety-relevant measurement points.
- **Segregating Foundation Fieldbus segments by criticality**: Applying segmentation principles within the fieldbus architecture itself where practical, limiting the number of devices sharing a single bus segment for the most critical process measurements to reduce the consequence scope of a single physical access compromise.

### Conclusion

HART and fieldbus protocols solve the practical problem of extracting rich diagnostic and configuration data from smart field instrumentation, whether through HART's backward-compatible analog-digital hybrid approach or Foundation Fieldbus's fully digital, function-block-capable architecture. Both protocol families share the characteristic, common to serial bus technologies discussed throughout this curriculum, of relying primarily on physical access barriers rather than cryptographic authentication for practical security, a consideration that becomes more significant given these protocols' shared communication medium with the primary process measurement itself and their increasing integration with centralized asset management systems that can extend a single point of compromise across an entire field device fleet.

**Related Topics**

- WirelessHART security architecture as a wireless extension of HART
- Centralized asset management system hardening for field device fleets
- Physical security practices for field instrumentation wiring and junction boxes
- Foundation Fieldbus function block distributed control security implications
- Configuration baselining and change detection for safety-relevant field devices
- HART protocol revision history and evolving authentication capabilities