## Table of Contents: Industrial Cybersecurity

### Foundations of Industrial Cybersecurity

- Operational technology versus information technology
- History and evolution of industrial control systems
- Critical infrastructure sectors overview
- IT and OT convergence
- Key terminology and acronyms in ICS and OT
- Why availability and safety outweigh confidentiality in OT

### Industrial Control System Components

- Programmable Logic Controllers
- Remote Terminal Units
- Distributed Control Systems
- Supervisory Control and Data Acquisition systems
- Human Machine Interfaces
- Sensors, actuators, and field instrumentation
- Engineering workstations and data historians
- Safety Instrumented Systems

### Industrial Network Architecture

- Purdue Enterprise Reference Architecture
- ISA-95 architecture model
- Network levels from enterprise to field devices
- Zones and conduits concept
- Industrial demilitarized zone design
- Remote site and wireless network architecture

### Industrial Communication Protocols

- Modbus RTU and Modbus TCP
- DNP3
- EtherNet/IP and the Common Industrial Protocol
- PROFINET and PROFIBUS
- OPC and OPC UA
- IEC 61850 for substation automation
- HART and fieldbus protocols
- BACnet for building automation
- Insecure by design protocol weaknesses

### Secure Protocols and Cryptography for OT

- DNP3 Secure Authentication
- OPC UA security model and certificates
- TLS and VPN use in industrial networks
- Public key infrastructure for OT devices
- Network layer encryption with MACsec
- Key management on resource constrained devices

### ICS Threat Landscape

- Threat actor categories and motivations
- Nation state and APT campaigns against critical infrastructure
- Ransomware impacts on OT operations
- Insider threats in industrial environments
- Supply chain and third party attack vectors
- Exploitation of internet exposed OT devices

### ICS Malware Case Studies

- Stuxnet and centrifuge sabotage
- Havex and ICS reconnaissance campaigns
- BlackEnergy2 and the Ukraine grid attacks
- Industroyer and CrashOverride
- Triton and Trisis safety system manipulation
- Industroyer2
- Pipedream and Incontroller
- FrostyGoop and Fuxnet

### ICS Attack Frameworks and Models

- The ICS Cyber Kill Chain
- MITRE ATT&CK for ICS
- The Diamond Model applied to OT intrusions
- Mapping adversary progression to the Purdue model
- Consequence based attack path analysis

### Standards, Regulations, and Frameworks

- IEC 62443 series overview and structure
- NIST SP 800-82 Guide to ICS Security
- NIST Cybersecurity Framework in OT contexts
- NERC CIP standards for the electric sector
- ISO/IEC 27001 alignment with OT
- The EU NIS2 Directive
- The EU Cyber Resilience Act
- TSA pipeline and rail security directives

### IEC 62443 In Depth

- IEC 62443-2-1 security program requirements
- IEC 62443-2-4 service provider requirements
- IEC 62443-3-2 risk assessment and system partitioning
- IEC 62443-3-3 system security requirements and security levels
- IEC 62443-4-1 secure product development lifecycle
- IEC 62443-4-2 component technical security requirements
- Security levels, maturity levels, and security protection ratings

### Risk Assessment and Management

- Asset inventory and discovery methodologies
- Qualitative and quantitative risk assessment
- Threat modeling for industrial systems
- Business impact analysis for OT processes
- Consequence driven cyber informed engineering
- Vulnerability scoring adapted for OT
- Third party and vendor risk assessment

### Network Segmentation and Defense in Depth

- Implementing zones and conduits
- Firewall design for control networks
- Industrial demilitarized zones in practice
- Unidirectional gateways and data diodes
- Micro-segmentation in OT networks
- Secure remote access architecture
- Jump hosts and engineering access control

### Zero Trust and Secure by Design for OT

- Zero trust principles applied to OT
- Limits of zero trust for safety critical functions
- Cyber informed engineering principles
- Engineering based and inherently secure controls
- Secure by design product development
- Fail-safe and fail-secure design

### Identity and Access Management for OT

- Role-based access control in industrial systems
- Privileged access management for engineering workstations
- Multi-factor authentication in legacy environments
- Vendor and third party remote access governance
- Physical access control integration
- Credential hygiene on embedded devices

### Vulnerability and Patch Management

- Passive versus active OT asset discovery
- Monitoring CISA ICS advisories and alerts
- The OT:ICEFALL research and insecure by design findings
- Patch management in continuous operation environments
- Compensating controls for unpatchable systems
- Configuration and change management
- Legacy and end of life system risk handling

### Security Monitoring and Threat Detection

- Passive network monitoring for OT traffic
- ICS aware intrusion detection systems
- Behavioral baselining and anomaly detection
- SIEM integration with OT log sources
- OT specific threat intelligence
- Deception technology and OT honeypots
- Closing the visibility gap across the IT and OT boundary

### Incident Response and Recovery

- ICS incident response planning and playbooks
- Defining roles and authority across OT, IT, and engineering
- Digital forensics on embedded and legacy devices
- Evidence preservation without disrupting operations
- Safe shutdown and failover procedures
- Business continuity and disaster recovery for OT
- Tabletop exercises and OT specific drills

### Safety and Security Convergence

- Functional safety and cybersecurity overlap
- IEC 61511 and Safety Instrumented Systems
- Safety Integrity Levels and cyber risk
- Cyber-physical consequence analysis
- The Triton attack on safety controllers

### ICS Penetration Testing and Red Teaming

- Safety considerations for testing live environments
- ICS specific penetration testing methodology
- Testing in lab and digital twin environments
- Purple teaming across IT and OT boundaries
- Reporting and remediation prioritization for OT findings

### Sector-Specific Industrial Cybersecurity

- Electric power generation, transmission, and distribution
- Oil and gas upstream, midstream, and downstream
- Water and wastewater treatment systems
- Manufacturing and discrete process industries
- Transportation, rail, and maritime systems
- Building automation and smart facilities
- Pharmaceutical and food and beverage production

### IIoT, Cloud, and Emerging Technology Security

- Industrial Internet of Things architecture and risk
- Cloud connectivity for historian and analytics data
- Edge computing security in industrial settings
- Digital twin and simulation security
- Private wireless and 5G in industrial environments
- AI and machine learning applications in OT defense
- Autonomous and AI driven threats to industrial systems

### Governance, Risk, and Compliance

- Building an OT cybersecurity governance program
- Policy and procedure development for OT
- Security awareness training for operations staff
- Maturity models and OT security metrics
- Compliance auditing across ICS standards
- Cyber incident disclosure and regulatory reporting obligations
- Cyber insurance considerations for OT risk
- Executive and board level OT risk communication

### Hands-On Labs and Practical Skills

- Building a home ICS test lab
- ICS simulation platforms and virtual PLCs
- Packet analysis of industrial protocols
- Configuring and validating network segmentation
- Simulated ICS incident response exercises
- ICS focused capture the flag challenges

### Career Development and Certification

- Industrial cybersecurity career roles and paths
- GIAC GICSP and GRID certifications
- ISA and IEC 62443 Cybersecurity Certificate Program
- CISSP and CISM with an OT specialization
- Building a professional portfolio
- Professional communities and industry conferences
