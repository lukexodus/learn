## PROFINET Architecture and Conformance Classes


### Overview

PROFINET (Process Field Net) is an open industrial Ethernet standard, developed by PROFIBUS & PROFINET International (PI) and standardized within IEC 61158/IEC 61784, that layers real-time communication capability directly onto standard Ethernet infrastructure. Its architecture is defined around a device model (I/O Controller, I/O Device, I/O Supervisor), a communication channel structure (RT, IRT, and standard TCP/IP), and a set of Conformance Classes that specify the minimum feature set a device must implement to claim compliance at a given performance tier.

### Key Points

- **Device roles**: PROFINET defines three primary functional roles — the **I/O Controller** (typically a PLC, responsible for exchanging cyclic process data with I/O Devices), the **I/O Device** (a field device such as a remote I/O module, drive, or sensor interface, which is configured and controlled by an I/O Controller), and the **I/O Supervisor** (an engineering/diagnostic tool, such as a PC-based configuration station, used for commissioning and troubleshooting).
- **Three communication channels**: PROFINET traffic operates across three parallel channels on the same physical network — **TCP/UDP/IP** (standard, non-time-critical communication: parameterization, diagnostics, engineering access), **RT (Real-Time)** (cyclic process data using a dedicated EtherType `0x8892` frame that bypasses the standard IP stack for lower latency), and **IRT (Isochronous Real-Time)** (a scheduled, time-slotted channel for applications requiring microsecond-level determinism, such as motion control).
- **GSD files**: Device capabilities and configuration parameters are described in a General Station Description (GSD) file, an XML-based file format (GSDML) that engineering tools use to integrate a device into a PROFINET project without vendor-specific configuration software.
- **Conformance Classes (CC)**: PI defines Conformance Classes that bundle specific feature requirements (topology detection, redundancy support, security features, synchronization) into named tiers, allowing device manufacturers to certify against a known feature baseline and integrators to select devices matching their application's requirements.
- **Netload Class**: A related but distinct specification (Netload Class I/II/III) that characterizes how well a device's communication stack tolerates network load from non-PROFINET traffic sharing the same network, relevant when integrating PROFINET devices into converged IT/OT networks.

### Conformance Class Overview

| Conformance Class | Typical Application | Real-Time Channel | Key Required Features |
| --- | --- | --- | --- |
| **CC-A** | Basic process/factory automation, non-time-critical I/O | RT | Basic RT communication, no mandatory topology detection |
| **CC-B** | Standard factory automation with diagnostics/topology needs | RT | Topology detection (LLDP-based neighbor discovery), SNMP support |
| **CC-C** | High-precision motion control, synchronized drives | IRT | Isochronous real-time, hardware-based time synchronization, deterministic switch scheduling |
| **CC-D** [Unverified — CC-D specification details are less consistently documented across sources and should be verified against current PI specification documents] | TSN-based convergence scenarios | RT/IRT over TSN | Time-Sensitive Networking integration |

Exact feature requirements per class should be verified against the current PI (PROFIBUS & PROFINET International) specification, as conformance class definitions have evolved across PROFINET specification versions. [Inference — general tiering logic described is representative of established PROFINET documentation but specific mandatory-feature checklists should be confirmed against the authoritative PI specification for the version in use.]

### Communication Channel Architecture

```mermaid
graph TD
    A[PROFINET Device Network Stack] --> B[TCP/UDP/IP Channel<br/>Parameterization, Diagnostics, Engineering Access]
    A --> C[RT Channel<br/>EtherType 0x8892<br/>Cyclic Process Data]
    A --> D[IRT Channel<br/>Time-Slotted, Isochronous<br/>Motion Control Sync]
    B --> E[Standard Ethernet Switch Handling]
    C --> F[Priority-Based Fast-Path Processing]
    D --> G[Scheduled Time-Slice Processing<br/>Sub-microsecond Jitter]
```

### Device Role Interaction Model

```mermaid
graph LR
    SUP[I/O Supervisor<br/>Engineering/Diagnostic Tool] -.->|Commissioning, Diagnostics| CTRL[I/O Controller<br/>e.g., PLC]
    CTRL -->|Cyclic Process Data<br/>RT/IRT Channel| DEV1[I/O Device<br/>Remote I/O]
    CTRL -->|Cyclic Process Data<br/>RT/IRT Channel| DEV2[I/O Device<br/>Drive/Servo]
    SUP -.->|Diagnostics, Parameterization| DEV1
```

### Example: Selecting a Conformance Class for an Application

1. **Application: Palletizing conveyor with basic sensor/actuator I/O, no synchronized motion.** → CC-A or CC-B is typically sufficient; CC-B adds topology detection useful for maintenance diagnostics.
2. **Application: Multi-axis synchronized servo motion (e.g., packaging machine with cam-profile-synchronized axes).** → CC-C is required, since only the IRT channel provides the deterministic, low-jitter timing needed for axis synchronization.
3. **Application: Greenfield line integrating PROFINET with a converged TSN backbone alongside other TSN-aware protocols.** → CC-D (or TSN-integrated profiles) would be the relevant target, subject to device/vendor support maturity. [Inference — TSN-integrated PROFINET adoption maturity varies by vendor and should be verified against current product availability.]

### GSD/GSDML Role in Architecture

- GSDML files describe a device's **modules**, **submodules**, **parameters**, and **supported Conformance Class**, allowing PROFINET engineering tools (e.g., TIA Portal for Siemens-based systems) to auto-populate configuration options.
- The GSD file is vendor-supplied and must match the exact firmware/hardware revision of the device to ensure the engineering tool presents accurate configuration options.

### Conclusion

PROFINET's architecture separates concerns across three parallel communication channels — standard IP-based, RT, and IRT — allowing a single physical network to simultaneously carry engineering traffic, time-critical process data, and (where required) sub-microsecond synchronized motion data. The Conformance Class system provides a structured way for integrators to match device capability to application requirements, from basic factory I/O (CC-A/B) through high-precision motion control (CC-C) and TSN-based convergence scenarios (CC-D).

**Related Topics**

- PROFINET RT vs. IRT Timing Mechanisms in Detail
- GSDML File Structure and Device Description
- PROFINET Topology Detection via LLDP
- PROFINET Network Redundancy (MRP, System Redundancy)
- PROFINET Netload Classes and Converged Network Integration
- Time-Sensitive Networking Integration with PROFINET