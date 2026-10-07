## Key Terminology and Acronyms in ICS and OT


### Overview

Industrial cybersecurity draws on a distinct vocabulary that blends control engineering, automation, and security terminology. Precise use of these terms is essential, since imprecise terminology (e.g., conflating SCADA and DCS, or PLC and RTU) frequently leads to miscommunication between IT security personnel and OT engineers. This reference organizes core terminology by functional category.

### Foundational System Types

**Key Points**

- **ICS (Industrial Control System)**: The umbrella term encompassing all systems used to monitor and control industrial processes, including SCADA, DCS, PLCs, and safety systems.
- **OT (Operational Technology)**: Hardware and software that detects or causes changes through direct monitoring and control of physical devices, processes, and events — the broader domain in which ICS operates.
- **SCADA (Supervisory Control and Data Acquisition)**: A control system architecture for monitoring and controlling geographically distributed assets, using centralized data acquisition and supervisory control over remote sites.
- **DCS (Distributed Control System)**: A control system architecture where processing is distributed among multiple controllers located near the equipment they control, typically within a single plant or facility, coordinated by centralized operator workstations.
- **SIS (Safety Instrumented System)**: An independent control system designed specifically to bring a process to a safe state when predefined conditions are violated, separate from the basic process control system.
- **BAS/BMS (Building Automation System / Building Management System)**: Control systems for building infrastructure — HVAC, lighting, physical access — sharing architectural similarities with ICS but a distinct threat model.

### Core Hardware Components

**Key Points**

- **PLC (Programmable Logic Controller)**: A ruggedized industrial computer that executes control logic in a cyclical scan (read inputs, execute logic, write outputs), commonly programmed in Ladder Logic or other IEC 61131-3 languages.
- **RTU (Remote Terminal Unit)**: A microprocessor-controlled device that interfaces with field sensors/actuators and communicates with a central SCADA master, typically over longer-distance or lower-bandwidth links (radio, cellular, leased line) than a PLC's local network.
- **HMI (Human-Machine Interface)**: The software/hardware interface through which operators visualize process data and issue control commands; ranges from small local touchscreens on individual machines to full SCADA supervisory screens.
- **IED (Intelligent Electronic Device)**: A term primarily used in electrical power systems for microprocessor-based devices (protective relays, meters) that can monitor, control, and communicate status of electrical equipment.
- **I/O Module (Input/Output Module)**: Hardware that interfaces a controller with field devices, converting physical signals (4-20mA current loops, digital contacts) into data the controller can process.
- **Historian (Data Historian)**: A specialized database optimized for time-series storage of process data, used for trending, reporting, and post-incident forensic analysis.
- **Engineering Workstation (EWS)**: A computer used by control engineers to configure, program, and maintain PLCs, DCS controllers, and other control system components — frequently a high-value target since compromise grants the ability to alter control logic.

### Communication Protocols

**Key Points**

- **Modbus**: A serial (Modbus RTU) and later Ethernet-based (Modbus TCP) request/response protocol originally developed by Modicon in 1979; widely adopted due to its simplicity but lacking native authentication or encryption.
- **DNP3 (Distributed Network Protocol)**: A protocol developed primarily for electric utility SCADA communications, supporting more sophisticated data typing and time-stamping than Modbus.
- **IEC 60870-5-101/104**: Protocols used predominantly in European and international electric utility SCADA systems, functionally analogous to DNP3's role in North America.
- **Profibus / Profinet**: Fieldbus (Profibus) and Ethernet-based (Profinet) protocols developed by Siemens and the PI (PROFIBUS & PROFINET International) organization, common in European manufacturing automation.
- **EtherNet/IP**: An industrial Ethernet protocol using the Common Industrial Protocol (CIP), predominant in Rockwell Automation/Allen-Bradley environments.
- **OPC (OLE for Process Control) / OPC UA (OPC Unified Architecture)**: A standardized interface for exchanging real-time process data between disparate control systems and IT applications; OPC UA modernizes the original OPC standard with platform independence and built-in security features (authentication, encryption).
- **BACnet**: A protocol specific to building automation systems (HVAC, lighting) analogous to industrial fieldbus protocols but scoped to the BAS/BMS domain.

### Architectural and Segmentation Terminology

**Key Points**

- **Purdue Model (Purdue Enterprise Reference Architecture)**: A hierarchical reference architecture (Levels 0–5) describing the layered structure from physical process up to enterprise IT, foundational to ICS network segmentation design.
- **Zone and Conduit**: Terminology from IEC 62443 describing security zones (groups of assets sharing common security requirements) and conduits (the communication pathways connecting zones), used to scope and apply proportional security controls.
- **Industrial DMZ (IDMZ)**: A buffer network segment (Purdue Level 3.5) that brokers data flow between OT and IT networks without permitting direct connections between the two.
- **Air Gap**: A security measure (increasingly more theoretical than actual in modern environments) in which a network has no physical or logical connection to any other network, particularly the internet.
- **Unidirectional Gateway (Data Diode)**: A hardware device enforcing one-way data flow, typically allowing OT process data out to IT/historian systems while physically preventing any traffic from flowing back into OT.

### Standards, Frameworks, and Regulatory Bodies

**Key Points**

- **IEC 62443**: An international series of standards (evolved from ISA-99) specifically addressing security for industrial automation and control systems, covering organizational, system, and component-level requirements.
- **NIST SP 800-82**: "Guide to Industrial Control Systems (ICS) Security," a U.S. government publication providing overlay guidance for applying broader NIST security controls to ICS environments.
- **NERC CIP (North American Electric Reliability Corporation Critical Infrastructure Protection)**: A mandatory, enforceable set of cybersecurity standards specific to the bulk electric power system in North America.
- **CISA (Cybersecurity and Infrastructure Security Agency)**: The U.S. federal agency responsible for critical infrastructure security coordination, including ICS-specific advisories (continuing the mission formerly associated with ICS-CERT).
- **MITRE ATT&CK for ICS**: A knowledge base of adversary tactics and techniques specifically observed in or applicable to ICS environments, structured analogously to the broader MITRE ATT&CK framework for enterprise IT.

### Common Threat and Incident-Related Terms

**Key Points**

- **Air-Gap Jumping**: Techniques used to bridge an ostensibly isolated network, historically via removable media (as with Stuxnet) or, in research settings, via unconventional side channels. [Inference: side-channel air-gap-jumping techniques are largely demonstrated in academic/research contexts rather than documented widely in real-world ICS incidents.]
- **Living off the Land (in OT context)**: Adversary use of legitimate, pre-existing engineering tools and protocols (e.g., native PLC programming software) to achieve malicious effects, avoiding the need to introduce detectable custom malware.
- **Kinetic Impact / Cyber-Physical Impact**: Consequences of a cyberattack that manifest as physical damage, process disruption, or safety hazard, distinguishing ICS incident impact from purely data-centric IT breach impact.
- **Dwell Time**: The duration an adversary remains undetected within a network after initial compromise; a metric commonly tracked in both IT and OT incident response, though OT environments have historically exhibited longer dwell times due to limited monitoring visibility. [Unverified: specific comparative dwell-time statistics vary by report and methodology and should be sourced from current threat intelligence publications rather than treated as fixed figures.]

### Conclusion

This terminology forms the shared vocabulary necessary for effective communication between security practitioners, control engineers, and organizational leadership in industrial environments. Precision matters in practice: describing a DCS as a "SCADA system," or an RTU as a "PLC," may seem like a minor imprecision but can lead to incorrect assumptions about network architecture, communication protocols, or applicable regulatory frameworks during both security assessments and incident response.

**Related Topics**

- PLC architecture and the control scan cycle in depth
- Modbus and DNP3 protocol structures and security weaknesses
- IEC 62443 zone-and-conduit methodology
- Purdue Enterprise Reference Architecture and network segmentation
- MITRE ATT&CK for ICS: tactics and techniques overview
- OPC UA security model and modernization from legacy OPC