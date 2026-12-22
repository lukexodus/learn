## Table of Contents: Industrial Networks & Communication Protocols

### Industrial Automation Landscape and Architecture

- Automation Pyramid and Functional Levels
- ISA-95 Enterprise Control Integration Model
- Purdue Enterprise Reference Architecture
- PLC, DCS, SCADA, RTU, and HMI Roles
- Sensors, Actuators, Drives, and Field Devices
- Discrete, Process, Batch, and Hybrid Manufacturing
- Control Loops, Scan Cycles, and Timing Domains
- Real-Time Classes: Hard, Firm, and Soft
- Industry 4.0 and the Industrial Internet of Things
- IT and OT Convergence
- Evolution from Point to Point Wiring to Fieldbus to Industrial Ethernet
- Industrial vs Enterprise Network Requirements
- Standards Bodies and Consortia: IEC, ISO, IEEE, ISA, IETF, PI, ODVA, ETG, OPC Foundation

### Electrical and Signal Fundamentals for Communication

- Voltage, Current, Resistance, and Impedance
- Differential vs Single Ended Signaling
- Decibels, Gain, and Attenuation
- Frequency, Bandwidth, and Fourier Analysis Basics
- Transmission Line Theory and Characteristic Impedance
- Reflections, Termination, and Impedance Matching
- Noise Sources: Thermal, Crosstalk, EMI, and RFI
- Common Mode and Differential Mode Noise
- Ground Loops and Potential Equalization
- Galvanic Isolation and Optocouplers
- Surge, ESD, and Lightning Protection
- Shielding Principles and Shield Termination
- Multimeter and Oscilloscope Fundamentals

### Data Communication Principles

- Bits, Bytes, Baud, and Symbol Rate
- Throughput, Goodput, Latency, and Jitter
- Line Coding: NRZ, NRZI, Manchester, MLT-3, 4B5B, 8B10B
- Modulation Basics: ASK, FSK, PSK, QAM
- Multiplexing: TDM, FDM, CDM
- Synchronous vs Asynchronous Transmission
- Simplex, Half Duplex, and Full Duplex Operation
- Error Detection: Parity, Checksum, LRC, CRC
- Error Correction: FEC and ARQ
- Framing and Delimiting Techniques
- Media Access Methods: CSMA/CD, CSMA/CA, Token Passing, Polling, TDMA
- Communication Models: Master/Slave, Client/Server, Producer/Consumer, Publish/Subscribe
- Cyclic, Acyclic, Polled, and Event Driven Exchange
- Network Topologies: Bus, Star, Ring, Tree, Mesh, Daisy Chain
- Endianness and Data Representation
- Data Types, Scaling, and Engineering Units

### Network Models and Protocol Concepts

- OSI Seven Layer Model
- TCP/IP Model
- Reduced Three Layer Fieldbus Model
- Encapsulation, Headers, and Protocol Data Units
- Mapping Industrial Protocols to Layers
- Services, Primitives, and Service Access Points
- Connection Oriented vs Connectionless Communication
- Segmentation, Fragmentation, and Reassembly
- Addressing Schemes: MAC, IP, Node, and Station Addresses
- Timeouts, Retries, and Watchdogs
- Reading Protocol Specifications and Timing Diagrams

### Industrial Physical Media and Cabling

- Twisted Pair Construction: UTP, FTP, STP, SF/UTP
- Cable Categories: Cat5e, Cat6, Cat6A, Cat7, Cat8
- Industrial Cable Classes: Fixed, Flexible, Drag Chain, Torsion, Robot
- PROFINET Cable Types A, B, and C
- Coaxial and Twinaxial Cable
- Fiber Optic Fundamentals: Multimode and Single Mode
- Fiber Grades OM1 to OM5, OS1, and OS2
- Polymer Optical Fiber and Hard Clad Silica
- Fiber Connectors: LC, SC, ST, SC-RJ, MPO
- Copper Connectors: RJ45, M12 A, D, and X Coded, M8, 7/8 Inch, D-Sub
- Push Pull and IP67 Connector Systems
- Attenuation, NEXT, FEXT, Return Loss, and Propagation Delay
- Link Length Limits and Channel Models
- Environmental Ratings: IP, NEMA, Temperature, Vibration, Chemical, UV
- Hazardous Location Classifications: ATEX, IECEx, Class and Division, Zones
- Cabling Standards: ISO/IEC 11801, ISO/IEC 24702, TIA-568, TIA-1005, IEC 61918
- Hybrid Cables, Power over Ethernet, and Combined Power and Data
- Media Converters and SFP Transceivers
- Cable Routing, Segregation, and Bend Radius
- Cable Marking and Labeling Practices

### Analog Signaling, Discrete I/O, and HART

- Current Loop Signaling: 4 to 20 mA
- Voltage Signals: 0 to 10 V and Variants
- Two Wire, Three Wire, and Four Wire Transmitters
- Discrete I/O: Sinking, Sourcing, NPN, and PNP
- Relay and Solid State Outputs
- Thermocouple and RTD Signal Conditioning
- Pulse, Frequency, and PWM Signals
- Analog to Digital Conversion and Resolution
- Signal Isolators and Intrinsically Safe Barriers
- HART Protocol Fundamentals
- HART FSK Physical Layer
- HART Point to Point and Multidrop Modes
- HART Command Structure: Universal, Common Practice, Device Specific
- HART Device Descriptions and DTMs
- HART-IP

### Serial Communication Standards and Practice

- RS-232 Electrical and Mechanical Specification
- RS-422 Differential Signaling
- RS-485 Multidrop Networks
- 20 mA Current Loop Communication
- UART Frame Format: Start, Data, Parity, and Stop Bits
- Baud Rate Selection and Cable Length Tradeoffs
- DTE, DCE, and Null Modem Wiring
- Hardware and Software Flow Control: RTS/CTS, DTR/DSR, XON/XOFF
- RS-485 Termination, Biasing, and Fail Safe Design
- RS-485 Grounding and Isolation
- RS-485 Topology Rules, Stubs, and Node Limits
- Repeaters, Line Drivers, and Converters
- Serial to Ethernet Device Servers
- Virtual Serial Ports and COM Port Redirection
- Serial Line Analyzers and Breakout Tools

### Fieldbus Concepts, Standards, and Device Integration

- Fieldbus Motivation and Benefits
- IEC 61158 Fieldbus Standard Structure
- IEC 61784 Communication Profile Families
- Fieldbus Physical Layer Types
- Data Link Layer Services and Bus Arbitration
- Application Layer Services
- Cyclic vs Acyclic Fieldbus Services
- Device Profiles and Application Profiles
- Device Description Files: GSD, GSDML, EDS, ESI, IODD, CDD
- FDT and DTM Technology
- Electronic Device Description Language
- Field Device Integration
- Engineering Tools and Configuration Workflows
- Fieldbus Selection Criteria
- Fieldbus Market History and Consolidation

### Modbus Protocol Family

- Modbus History and Specification Structure
- Modbus Data Model: Coils, Discrete Inputs, Input Registers, Holding Registers
- Modbus Addressing Conventions and Register Maps
- Modbus RTU Framing, CRC, and Timing
- Modbus ASCII Framing and LRC
- Modbus TCP Frame and MBAP Header
- Modbus Function Codes
- Modbus Exception Responses
- Multi Register Data Types, Byte Order, and Word Order
- Modbus Diagnostic Functions
- Modbus RTU to TCP Gateways
- Modbus over UDP and Other Transports
- Modbus Plus Overview
- Modbus TCP Security Protocol with TLS
- Polling Strategies and Performance Optimization
- Multi Client Considerations in Modbus TCP
- Modbus Device Profiles for Meters, Drives, and Sensors
- Modbus Simulators and Troubleshooting

### PROFIBUS

- PROFIBUS Architecture and Variants: DP, PA, FMS
- RS-485 Physical Layer, Connectors, and Cabling
- Transmission Speeds and Segment Lengths
- Token Passing and Master/Slave Bus Access
- PROFIBUS Telegram Formats
- DP-V0 Cyclic Data Exchange
- DP-V1 Acyclic Services and Alarms
- DP-V2 Isochronous Mode and Slave to Slave Communication
- GSD Files and Configuration
- Bus Parameters: Slot Time, Target Rotation Time, Station Delay
- Address Assignment and Slave State Machine
- Bus Termination, Repeaters, and Segment Design
- Fiber Optic PROFIBUS and Optical Links
- PROFIBUS Diagnostics: Standard, Extended, and Channel
- PROFIBUS Profiles: PROFIsafe, PROFIdrive, Encoder, Ident
- PROFIBUS Installation Guidelines and Commissioning
- PROFIBUS Testers, Analyzers, and Signal Quality Measurement
- PROFIBUS to PROFINET Migration and Proxy Integration

### Process Automation Fieldbuses and Hazardous Area Communication

- PROFIBUS PA and MBP Transmission
- PROFIBUS PA Profile for Process Instruments
- FOUNDATION Fieldbus H1 Physical Layer
- FOUNDATION Fieldbus Link Active Scheduler and Link Master
- FOUNDATION Fieldbus Function Blocks and Control in the Field
- FOUNDATION Fieldbus Device Descriptions
- FOUNDATION Fieldbus HSE
- Fieldbus Segment Design: Trunk, Spur, Power, and Voltage Drop
- Segment Couplers, Terminators, and Surge Protection
- Intrinsic Safety Fundamentals and the Entity Concept
- FISCO and FNICO Models
- Hazardous Area Protection Methods: Intrinsic Safety, Flameproof, Increased Safety, Pressurization
- Remote I/O in Hazardous Areas
- Fieldbus Physical Layer Diagnostics and Segment Checkers
- Device Health and NAMUR NE107 Diagnostics

### CAN Bus and CAN Based Protocols

- CAN History and ISO 11898
- CAN Physical Layer: High Speed, Low Speed, and Fault Tolerant
- CAN Bit Timing, Sample Point, and Synchronization
- CAN Frame Types: Data, Remote, Error, Overload
- Identifiers, Arbitration, and Message Priority
- CAN Error Detection, Fault Confinement, and Bus Off Recovery
- CAN FD
- CAN XL
- CAN Cabling, Termination, and Topology
- CANopen Architecture and Object Dictionary
- CANopen Communication Objects: NMT, SYNC, EMCY, PDO, SDO
- CANopen Heartbeat and Node Guarding
- CANopen Device Profiles: CiA 401 and CiA 402
- CANopen EDS and DCF Files
- DeviceNet Architecture, Power, and Media
- SAE J1939
- CAN Analyzers and Troubleshooting

### Sensor and Actuator Level Networks

- Sensor and Actuator Network Requirements
- AS-Interface Architecture and Topology
- AS-Interface Profiles, Addressing, and Data Exchange
- AS-Interface Safety at Work
- IO-Link Architecture: Master, Device, and Port Classes
- IO-Link Process Data, On Request Data, and Events
- IO-Link Device Description IODD
- IO-Link Parameterization and Data Storage
- IO-Link Safety
- IO-Link Integration with Fieldbus, PLC, and OPC UA
- Encoder Interfaces: SSI, BiSS, EnDat, HIPERFACE
- Resolver and Sin/Cos Interfaces
- Smart Sensors and Sensor Hubs
- Industrial Identification Interfaces: RFID Readers and Code Readers
- Machine Vision Interfaces: GigE Vision, GenICam, USB3 Vision, Camera Link, CoaXPress

### Legacy and Proprietary Industrial Protocols

- Allen-Bradley DF1, Data Highway Plus, and Remote I/O
- ControlNet Architecture
- INTERBUS Ring Architecture
- CC-Link Classic Fieldbus
- Siemens MPI, PPI, and S7 Communication
- Omron Host Link
- Mitsubishi MELSEC MC Protocol
- GE SNP
- Schneider Uni-Telway and Legacy Telemecanique Protocols
- DCS Proprietary Networks: Honeywell, Yokogawa, Emerson, ABB
- Reverse Engineering of Undocumented Protocols
- Legacy Network Migration and Obsolescence Planning

### Ethernet Fundamentals for Industrial Use

- IEEE 802.3 Standard Family Overview
- Ethernet Frame Format and EtherTypes
- MAC Addressing and OUIs
- CSMA/CD and Collision Domains
- Full Duplex Operation and Auto Negotiation
- Ethernet Media Variants: 10BASE-T, 100BASE-TX, 1000BASE-T, 100BASE-FX, 1000BASE-SX, 1000BASE-LX
- Multi Gigabit Ethernet: 2.5G, 5G, 10G, and Higher
- Ethernet Flow Control and Pause Frames
- Energy Efficient Ethernet Considerations
- Hubs, Bridges, and Switches
- Unicast, Multicast, and Broadcast Traffic
- MTU and Jumbo Frames
- Ethernet Error Types: CRC, Runts, Giants, Late Collisions
- Ethernet OAM and Link Fault Signaling
- LLDP Neighbor Discovery

### Switching, VLANs, and Layer 2 Services

- Switch Forwarding: MAC Learning, Aging, and Flooding
- Store and Forward vs Cut Through Switching
- VLANs and 802.1Q Tagging
- Access, Trunk, and Hybrid Ports
- Priority Code Point and 802.1p Class of Service
- Spanning Tree Family: STP, RSTP, MSTP
- Root Bridge Selection, Edge Ports, and BPDU Guard
- Link Aggregation: LACP and IEEE 802.1AX
- Port Mirroring and SPAN
- Storm Control and Rate Limiting
- IGMP Snooping and Multicast Filtering
- Port Security and MAC Filtering
- IEEE 802.1X Port Based Access Control
- DHCP Snooping and Dynamic ARP Inspection
- Layer 2 Queuing and Scheduling
- Switch Management: CLI, Web, SNMP, NETCONF
- Switch Configuration Backup and Templates
- Forwarding Latency and Switch Performance Metrics

### IP Networking for Industrial Environments

- IPv4 Addressing, Subnetting, and CIDR
- Private Addressing and Plant IP Plans
- IPv6 Fundamentals and Industrial Adoption
- ARP and Neighbor Discovery
- ICMP and Diagnostic Tools
- TCP Operation: Handshake, Windowing, Retransmission
- UDP Operation and Use Cases
- Ports, Sockets, and Well Known Industrial Port Numbers
- Routing Fundamentals: Static Routes, OSPF, and Routing Basics
- Gateway Redundancy: VRRP and HSRP
- NAT, PAT, and One to One NAT for Machine Builders
- DHCP, BOOTP, and DHCP Option 82
- DNS and Name
