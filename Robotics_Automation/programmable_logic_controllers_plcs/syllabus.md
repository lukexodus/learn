## Table of Contents: Programmable Logic Controllers (PLCs)

### Foundations and History of Industrial Automation

- Relay logic and hard-wired control panels
- Origins of the PLC and the Modicon 084
- Evolution from relay ladder logic to modern PLCs
- PLCs versus PACs, DCS, and embedded controllers
- The automation pyramid and levels of control
- Industries and applications of PLCs
- Overview of major PLC manufacturers
- Advantages of programmable control over hard-wired logic

### PLC Hardware Architecture

- Central processing unit fundamentals
- Power supply sizing and selection
- Chassis, racks, and backplanes
- Modular, compact, and integrated PLC form factors
- Discrete input and output modules
- Analog input and output modules
- Special function and intelligent I/O modules
- Memory types and memory organization
- The scan cycle and program execution order

### Electrical and Wiring Fundamentals for PLCs

- Sourcing versus sinking I/O wiring
- AC versus DC input and output circuits
- Wiring discrete input and output devices
- Wiring analog sensors and 4-20mA current loops
- Grounding, shielding, and electrical noise immunity
- Control panel layout and enclosure design
- Wire numbering and panel documentation standards
- Electrical safety standards for control systems

### Number Systems and Data Representation

- Binary, octal, and hexadecimal number systems
- Binary coded decimal
- Signed integers and two's complement representation
- Floating-point real number representation
- Boolean logic and truth tables
- PLC data types: BOOL, INT, DINT, REAL, STRING
- Arrays, structures, and user-defined data types

### IEC 61131-3 Programming Languages Overview

- History and purpose of the IEC 61131-3 standard
- The five standard programming languages
- Program organization units: programs, functions, function blocks
- Variable declarations, scope, and naming
- Choosing a language for the task at hand
- Portability and vendor implementation differences

### Ladder Logic Programming

- Ladder diagram fundamentals: rails, rungs, contacts, coils
- Normally open and normally closed contacts
- Output coils, latches, and unlatches
- Series and parallel logic branches
- Rung ordering and scan sequence effects
- Boolean logic implementation in ladder diagrams
- Rising-edge and falling-edge detection instructions
- Internal memory bits and flags
- Common ladder logic pitfalls and best practices

### Function Block Diagram Programming

- Function block diagram fundamentals
- Standard function blocks for logic, timing, and counting
- Creating and instantiating custom function blocks
- Signal flow and connection rules
- Combining function block diagrams with other languages
- Function block diagram use cases in process control

### Structured Text Programming

- Structured text syntax fundamentals
- Expressions, operators, and assignment statements
- Conditional statements: IF and CASE
- Loop constructs: FOR, WHILE, and REPEAT
- Structured text for complex math and data processing
- Calling functions and function blocks from structured text
- Structured text coding standards and readability

### Instruction List and Sequential Function Chart Programming

- Instruction list and statement list fundamentals
- Stack-based execution and IL operators
- Sequential function chart steps, transitions, and actions
- Grafcet notation and origins
- Parallel and alternative branching in sequential function charts
- Using sequential function charts for batch and sequential processes
- Converting between sequential function charts and other languages

### Timers, Counters, and Sequencing

- On-delay and off-delay timers
- Retentive and accumulating timers
- Up-counters, down-counters, and up/down counters
- Cascading timers and counters
- One-shot and pulse logic
- Sequencer instructions and state machine design
- Practical timing and counting applications

### Data Handling and Math Instructions

- Move, copy, and data transfer instructions
- Arithmetic instructions: add, subtract, multiply, divide
- Comparison instructions
- Logical and bitwise instructions
- Data conversion instructions
- Array and table manipulation
- Shift registers and FIFO/LIFO stacks
- String handling instructions

### Program Control and Structuring

- Jump and label instructions
- Subroutines and subroutine calls
- Master control relay instructions
- Program organization: main routines, subroutines, and tasks
- Structured programming principles for PLC applications
- Modular and reusable code design
- User-defined function blocks and add-on instructions
- Program documentation and commenting standards

### Analog I/O and Signal Processing

- Analog signal fundamentals: voltage and current loops
- Analog-to-digital and digital-to-analog conversion
- Scaling raw values to engineering units
- Signal filtering and noise reduction
- Resolution, accuracy, and calibration
- Thermocouple and RTD temperature inputs
- Analog output control of actuators

### Process Control and PID

- Open-loop versus closed-loop control
- Proportional, integral, and derivative control theory
- PID tuning methods
- PID instructions across PLC platforms
- Cascade, ratio, and feedforward control
- Anti-windup and bumpless transfer
- On/off bang-bang control
- Practical process control case studies

### Sensors, Actuators, and Field Devices

- Discrete sensors: limit switches and proximity sensors
- Sensing technologies: inductive, capacitive, ultrasonic, and optical
- Encoders and position feedback devices
- Pressure, temperature, level, and flow sensors
- Solenoid valves and pneumatic actuators
- Hydraulic actuators and control
- Relays, contactors, and solid-state relays
- Selecting and specifying field devices

### Motor Control Fundamentals

- Three-phase induction motor theory
- Manual, magnetic, and reduced-voltage motor starters
- Overload protection and motor circuit sizing
- Start-stop, jog, and forward-reverse control circuits
- Interlocking and safety in motor control circuits
- Soft starters
- Motor control center organization

### Variable Frequency Drives and Servo Control

- Variable frequency drive operating principles
- VFD parameter configuration
- PLC-to-VFD communication and control
- Dynamic and regenerative braking methods
- Servo motor and drive fundamentals
- Motion control instructions and motion profiles
- Closed-loop positioning and feedback
- Electronic gearing and cam profiles

### PLC Communication Protocols

- Serial communication fundamentals: RS-232, RS-422, RS-485
- Modbus RTU and Modbus TCP
- Profibus DP and Profibus PA
- Profinet
- EtherNet/IP and the Common Industrial Protocol
- DeviceNet and ControlNet
- CANopen
- Selecting a communication protocol for an application

### Industrial Networking and Ethernet

- Industrial Ethernet fundamentals
- Network topologies: star, ring, and daisy chain
- Managed versus unmanaged industrial switches
- VLANs and network segmentation
- Time-Sensitive Networking
- Ring redundancy and media redundancy protocols
- Wireless industrial communication
- Industrial network troubleshooting tools

### HMI Design and Integration

- HMI hardware types: panel-mount, industrial PC, and mobile
- HMI software and tag database configuration
- Screen navigation and hierarchy design
- Alarming and event logging
- Trending and historical data display
- High-performance HMI design principles
- User access levels and HMI security
- PLC-to-HMI communication configuration

### SCADA Systems

- SCADA architecture and components
- Master terminal units and remote terminal units
- SCADA versus DCS versus PLC-based control
- Historian databases and data logging
- Alarm management in SCADA systems
- Redundancy and failover in SCADA architectures
- SCADA in utilities and remote monitoring
- Common SCADA software platforms

### Functional Safety and Safety PLCs

- Functional safety concepts and terminology
- Risk assessment and hazard analysis
- IEC 61508 and the safety lifecycle
- IEC 62061 and ISO 13849 for machinery safety
- Safety Integrity Levels and Performance Levels
- Safety PLCs and safety-rated I/O
- Safety instrumented systems and IEC 61511
- Emergency stop circuits and safety relays
- Light curtains, safety mats, and interlocks

### Industrial Control System Cybersecurity

- OT versus IT security fundamentals
- The Purdue Model for industrial networks
- IEC 62443 standard overview
- Network segmentation, zones, and conduits
- Firewalls, DMZs, and secure remote access
- PLC-specific vulnerabilities and hardening
- Patch management in OT environments
- Incident response for industrial control systems

### Siemens PLC Platform

- Siemens SIMATIC product family overview
- The TIA Portal software environment
- S7-1200 and S7-1500 hardware and programming
- Siemens data blocks and memory areas
- PLCSIM simulation
- Siemens communication: Profinet and the S7 protocol
- Migrating legacy S5 and S7-300/400 programs

### Rockwell Automation PLC Platform

- Allen-Bradley product family overview
- Studio 5000 and RSLogix software environments
- ControlLogix, CompactLogix, and MicroLogix hardware
- Tag-based programming and controller organization
- Add-On Instructions
- EtherNet/IP configuration in Studio 5000
- FactoryTalk View HMI integration

### Other Major PLC Platforms

- Mitsubishi Electric FX and iQ-R series
- Omron CP and NX series with Sysmac Studio
- Schneider Electric Modicon and EcoStruxure
- ABB AC500 series
- CODESYS as a vendor-independent runtime
- Comparing platform ecosystems and selection criteria

### Programming Best Practices and Software Engineering

- Naming conventions and tag organization
- Version control for PLC programs
- Code review and peer review practices
- Simulation and offline testing
- Commissioning and startup procedures
- Documentation standards: P&IDs, I/O lists, and wiring diagrams
- Change management on live systems
- Backup and disaster recovery for PLC programs

### Troubleshooting and Diagnostics

- Systematic troubleshooting methodology
- Using status indicators and diagnostic displays
- Force and override functions and their risks
- Fault codes and error handling
- Online monitoring and cross-reference tools
- Common hardware failure modes
- Common wiring and grounding faults
- Preventive and predictive maintenance for PLC systems

### Batch Processing and Sequential Control

- The ISA-88 batch control standard
- Recipe management
- Phase logic and state models
- Interlocks and permissives
- Alarm rationalization
- Sequential operation of multi-step processes
- Batch reporting and genealogy

### Industry 4.0, IIoT, and Emerging Technologies

- The Industrial Internet of Things
- OPC UA architecture and information modeling
- MQTT and Sparkplug B for IIoT messaging
- Edge computing and edge-capable PLCs
- Digital twins in automation
- Cloud connectivity for industrial data
- Predictive maintenance using PLC-generated data
- Artificial intelligence and machine learning at the edge
- Soft PLCs and virtualized control

### Robotics and Advanced Automation Integration

- PLC-to-robot controller communication
- Coordinating robots and PLCs in a work cell
- Machine vision system integration
- Machine safety in robotic work cells
- Conveyor tracking and pick-and-place applications
- Collaborative robots in PLC-controlled cells
- Robot cell layout and cycle time optimization

### Project Lifecycle, Career, and Certification

- The automation project lifecycle from specification to commissioning
- Reading and creating P&IDs and electrical schematics
- Cost estimation and system specification
- Vendor and platform selection criteria
- Professional certifications in industrial automation
- Career paths in industrial automation
- Continuing education and staying current with automation technology
