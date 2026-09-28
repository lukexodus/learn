## Table of Contents: Industrial Networks & Communication Protocols

### Foundations of Industrial Communication Systems

- Purpose and Requirements of Industrial Communication
- Evolution from Point-to-Point Wiring to Networked Automation
- Determinism, Latency, and Jitter in Control Networks
- Industrial versus Commercial Networking Requirements
- The Automation Pyramid and Purdue Enterprise Reference Architecture
- Real-Time Communication Classes and Performance Categories
- Industry 4.0 and IT/OT Convergence Drivers

### Networking Fundamentals for Industrial Systems

- The OSI Reference Model in Industrial Contexts
- The TCP/IP Protocol Suite Fundamentals
- Network Topologies: Bus, Star, Ring, Tree, and Mesh
- Master-Slave, Client-Server, and Producer-Consumer Models
- Switching, Bridging, and Routing Concepts
- Addressing Schemes and Network Identification
- Bandwidth, Throughput, and Capacity Planning

### Physical Layer Technologies and Signaling

- Electrical Signaling Fundamentals and Differential Signaling
- Copper Cabling Types and Standards for Industrial Use
- Fiber Optic Communication in Industrial Environments
- Industrial Connectors and Cabling Standards
- Electromagnetic Interference and Noise Immunity
- Intrinsic Safety and Hazardous Area Considerations
- Power over Ethernet and Power over Data Line

### Serial Communication Standards

- RS-232 Point-to-Point Communication
- RS-422 Differential Signaling Fundamentals
- RS-485 Multidrop Network Design
- 4-20 mA Current Loop Communication
- UART Fundamentals and Frame Structure
- Serial Protocol Error Checking and Flow Control

### Modbus Protocol Family

- Modbus Protocol History and Architecture
- Modbus RTU Frame Structure and Timing
- Modbus ASCII Mode
- Modbus Function Codes and Data Models
- Modbus TCP/IP Encapsulation
- Modbus Addressing and Register Mapping
- Modbus Security Extensions and Limitations
- Modbus Gateways and Protocol Conversion

### PROFIBUS

- PROFIBUS Architecture and Protocol Stack
- PROFIBUS DP for Decentralized Periphery
- PROFIBUS PA and Intrinsic Safety for Process Automation
- Token Passing and Hybrid Access Control
- GSD Files and Device Configuration
- PROFIBUS Diagnostics and Network Analysis
- Migration Strategies from PROFIBUS to PROFINET

### CAN Bus and CANopen

- Controller Area Network Physical and Data Link Layers
- CAN Frame Formats and Bitwise Arbitration
- Error Handling and Fault Confinement in CAN
- CANopen Application Layer and Object Dictionary
- CANopen Communication Objects: PDO, SDO, and NMT
- CAN FD Flexible Data Rate Extensions
- CAN in Industrial versus Automotive Applications

### DeviceNet, ControlNet, and the ODVA Protocol Family

- DeviceNet Architecture and CAN-Based Foundation
- DeviceNet Connection Types and I/O Messaging
- ControlNet Architecture and Deterministic Scheduling
- Common Industrial Protocol (CIP) as the ODVA Foundation
- Producer-Consumer Model in CIP Networks
- Electronic Data Sheets and Network Configuration

### HART and WirelessHART

- HART Protocol Architecture and Frequency Shift Keying
- HART Command Structure and Device Types
- Multidrop and Burst Mode HART Communication
- Device Description Language and Device Integration
- WirelessHART Network Architecture and Mesh Topology
- WirelessHART Security and TDMA Scheduling
- HART-IP and Ethernet Integration

### Foundation Fieldbus

- Foundation Fieldbus H1 Architecture
- Function Blocks and Distributed Control Concepts
- Link Active Scheduler and Deterministic Communication
- Device Description and Capability Files
- Foundation Fieldbus High Speed Ethernet
- Fieldbus Segment Design and Power Considerations

### AS-Interface and Other Legacy Fieldbus Systems

- AS-Interface Architecture and Cable Topology
- AS-Interface Addressing and Master-Slave Cycle
- Interbus Ring Architecture and Summation Frame
- Seriplex and Other Sensor-Actuator Bus Systems
- LonWorks and LonTalk Protocol Architecture
- Comparative Selection Criteria for Legacy Fieldbus Systems

### Industrial Ethernet Fundamentals

- Ethernet Frame Structure and Switching Fundamentals
- Full-Duplex Switched Ethernet in Industrial Networks
- Real-Time Ethernet Classification Schemes
- Industrial Ethernet Hardware Ruggedization Requirements
- VLAN Segmentation in Industrial Networks
- Quality of Service and Traffic Prioritization
- Industrial Ethernet Cabling and Connector Standards

### PROFINET

- PROFINET Architecture and Conformance Classes
- PROFINET RT Real-Time Communication
- PROFINET IRT Isochronous Real-Time Communication
- PROFINET Device Model and GSDML Files
- PROFINET Topology and Media Redundancy Protocol
- PROFINET Diagnostics and Alarm Handling
- PROFIsafe and PROFINET Security Features

### EtherNet/IP

- EtherNet/IP Architecture and CIP over Ethernet
- Implicit and Explicit Messaging
- Device Level Ring Topology
- CIP Sync and Quality of Service
- CIP Safety over EtherNet/IP
- EtherNet/IP Device Configuration and Add-On Instructions

### EtherCAT

- EtherCAT Working Principle and Processing on the Fly
- EtherCAT Frame Structure and Datagram Addressing
- EtherCAT Slave Controller Architecture
- Distributed Clocks and Synchronization
- EtherCAT Network Topology and Redundancy
- Safety over EtherCAT (FSoE)
- EtherCAT Automation Protocol

### Other Real-Time Industrial Ethernet Protocols

- POWERLINK Architecture and Slot Communication Network Management
- SERCOS III Architecture for Motion Control
- CC-Link and CC-Link IE Field Network
- Modbus TCP Real-Time Extensions and Limitations
- Comparative Performance of Real-Time Ethernet Protocols
- Protocol Selection Criteria for Motion and Process Control

### Time-Sensitive Networking (TSN)

- TSN Standards Landscape within IEEE 802.1
- Time Synchronization with IEEE 802.1AS
- Scheduled Traffic with IEEE 802.1Qbv
- Frame Preemption with IEEE 802.1Qbu
- Frame Replication and Elimination for Reliability (802.1CB)
- Stream Reservation and Credit-Based Shaping
- The IEC/IEEE 60802 TSN Profile for Industrial Automation
- Converging OT and IT Traffic on Shared Infrastructure

### Advanced Physical Layer and Single-Pair Ethernet

- Single Pair Ethernet and IEEE 802.3cg (10BASE-T1L)
- Ethernet-APL Architecture and Power Classes
- Intrinsic Safety in Ethernet-APL (2-WISE)
- Ethernet-APL Field Switches and Segment Design
- Migrating from 4-20 mA and Fieldbus to Ethernet-APL
- Protocol Independence and Higher-Layer Support over APL

### OPC, OPC Unified Architecture, and OPC UA FX

- OPC Classic: DA, HDA, and A&E Foundations
- OPC Unified Architecture Information Modeling
- OPC UA Client-Server and Publish-Subscribe Models
- OPC UA Security Model and Certificate Management
- Companion Specifications and Semantic Interoperability
- OPC UA FX Architecture and Scope
- Controller-to-Controller Communication with OPC UA FX
- OPC UA over TSN for Deterministic Field Communication

### MQTT, Sparkplug B, and IIoT Messaging Protocols

- MQTT Publish-Subscribe Architecture and Broker Model
- MQTT Quality of Service Levels and Topic Design
- Sparkplug B Payload Specification and State Management
- Unified Namespace Concepts in IIoT Architectures
- AMQP and Other Lightweight Messaging Protocols
- CoAP for Constrained Device Communication
- Comparing MQTT, OPC UA, and REST for IIoT Integration

### Industrial Wireless Communication

- Wireless Fundamentals: Multipath, Fading, and Interference
- ISA100.11a Architecture and Coexistence
- Industrial Wi-Fi Design and Roaming Considerations
- Bluetooth and Bluetooth Low Energy in Industrial Applications
- Zigbee and Other Low-Power Mesh Protocols
- Wireless Coexistence Management in the Industrial Spectrum
- Site Surveys and RF Planning for Industrial Wireless

### Cellular and Private Wireless Networks for Industry

- 4G LTE for Industrial Connectivity
- 5G Architecture and Network Slicing for Industrial Use Cases
- Private 5G and Non-Public Network Deployment Models
- Ultra-Reliable Low-Latency Communication for Automation
- LPWAN Technologies: LoRaWAN, NB-IoT, and Sigfox
- Cellular Network Security and SIM-Based Authentication
- Hybrid Wired-Wireless Industrial Network Architectures

### Automotive and Mobile Machinery Networks

- CAN Bus in Automotive and Off-Highway Applications
- SAE J1939 Protocol Stack for Commercial Vehicles
- Local Interconnect Network (LIN) for Low-Cost Subsystems
- FlexRay for High-Speed Deterministic Vehicle Networks
- Automotive Ethernet and Backbone Architectures
- Vehicle Diagnostic Protocols: OBD-II and UDS
- ISOBUS for Agricultural Equipment Interoperability

### Building Automation and Facility Networks

- BACnet Architecture and Object-Oriented Data Model
- BACnet/IP and BACnet MS/TP Physical Options
- LonWorks and the Neuron Chip Architecture
- KNX Protocol for Building Control and Home Automation
- DALI for Digital Lighting Control
- Modbus in Building Management System Applications
- Integrating Building Automation with IT Networks

### Power Systems and Utility Communication Protocols

- IEC 61850 Architecture for Substation Automation
- IEC 61850 GOOSE and Sampled Values Messaging
- DNP3 Protocol Architecture and Data Objects
- IEC 60870-5-101 and 104 Telecontrol Protocols
- Modbus in SCADA and Utility Metering Applications
- Smart Grid Communication and Advanced Metering Infrastructure
- Synchrophasor Communication with IEEE C37.118

### Network Architecture, Topology, and Infrastructure Design

- Purdue Model Levels and Zone-Based Network Design
- Industrial Network Segmentation Strategies
- Managed versus Unmanaged Industrial Switches
- Industrial Routers, Gateways, and Protocol Converters
- Media Converters and Mixed-Media Network Design
- Structured Cabling Standards for Industrial Facilities
- Network Documentation and As-Built Standards

### Redundancy, High Availability, and Time Synchronization

- Spanning Tree Protocol and Rapid Spanning Tree in Industrial Networks
- Media Redundancy Protocol for Ring Topologies
- Device Level Ring and Parallel Redundancy Protocol
- High-Availability Seamless Redundancy (HSR)
- Redundant Controller and Network Interface Architectures
- Network Time Protocol Fundamentals
- IEEE 1588 Precision Time Protocol Architecture
- IRIG-B and GPS-Based Time Distribution

### Industrial Network Security and IEC 62443

- Threat Landscape for Operational Technology Networks
- IT and OT Security Differences and Convergence Challenges
- IEC 62443 Series Structure and Scope
- Zones, Conduits, and Security Level Vectors
- Foundational Requirements and Component-Level Security
- Network Segmentation and Demilitarized Zone Architecture
- Industrial Firewalls, VPNs, and Unidirectional Gateways
- Intrusion Detection and Anomaly Detection for OT Networks
- Secure Remote Access to Industrial Control Systems

### Diagnostics, Commissioning, Troubleshooting, and System Integration

- Network Commissioning and Acceptance Testing Procedures
- Protocol Analyzers and Industrial Network Sniffing Tools
- Cable Testing and Physical Layer Diagnostics
- Common Fault Patterns and Root Cause Analysis
- Firmware and Configuration Management Across Devices
- Integration with SCADA, DCS, and Historian Systems
- Integration with Manufacturing Execution Systems and ERP

### Emerging Trends, Standards Bodies, and Professional Practice

- Standards Development Organizations and Industry Consortia
- Industrial Networking Certifications and Career Pathways
- Digital Twins and Network Simulation
- Edge Computing and Fog Architectures in Industrial Networks
- AI-Driven Network Management and Predictive Maintenance
- Convergence Trends: IT/OT, 5G, and Cloud-Native Automation
- Case Studies and Capstone Network Design Projects
