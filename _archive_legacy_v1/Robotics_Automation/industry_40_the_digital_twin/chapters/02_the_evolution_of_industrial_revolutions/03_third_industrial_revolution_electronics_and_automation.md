## Third Industrial Revolution: Electronics and Automation


### Overview

The Third Industrial Revolution, conventionally dated from approximately the late 1950s/1960s through the early 2000s, is characterized by the introduction of electronics, digital computing, and programmable automation into industrial processes. Building upon the electrified, mass-production factory established during the Second Industrial Revolution, this period introduced the capability for machines to execute programmable, reconfigurable logic rather than fixed mechanical sequences — a foundational shift often referred to as the "Digital Revolution." Within the four-revolution framing used throughout this curriculum, this period is designated **Industry 3.0**.

```mermaid
timeline
    title Third Industrial Revolution -- Key Milestones (svg_diagram)
    1947 : Transistor invented (Bell Labs)
    1954 : First industrial robot concept patented (Devol)
    1958 : Integrated circuit invented
    1961 : Unimate -- first industrial robot deployed (GM)
    1968 : First PLC (Modicon 084)
    1969 : ARPANET -- early packet-switched networking
    1971 : First microprocessor (Intel 4004)
    1970s-80s : Widespread PLC and CNC adoption
```

### Defining Characteristics

**Key Points**

- **Electronics integration:** The invention of the transistor (1947) and subsequent integrated circuit (1958) enabled compact, reliable electronic control systems to replace bulkier and less reliable electromechanical relay-based control logic.
- **Programmable automation:** Unlike fixed mechanical automation (cams, gears, hardwired relay logic), programmable controllers allowed the same physical equipment to execute different control sequences through software/logic changes rather than physical reconfiguration.
- **Computing integration:** Mainframe and, later, minicomputers and early personal computers were progressively integrated into industrial planning, control, and business management functions.
- **Networking foundations:** Early computer networking technologies (originating from research initiatives such as ARPANET) established the conceptual and technical foundation for the pervasive connectivity that would later become central to Industry 4.0.

### The Programmable Logic Controller (PLC)

**Origin:** The PLC is widely regarded as the signature control technology of the Third Industrial Revolution. It emerged from a specific industrial need: General Motors sought a replacement for relay-based control panels, which were expensive, time-consuming, and error-prone to reconfigure whenever a production line changed (a common occurrence given evolving automotive model years).

**Key Points**

- **Modicon 084 (1968–1969):** Widely credited as the first commercially successful PLC, developed in response to General Motors' specification for a solid-state alternative to relay logic panels.
- **Ladder logic programming:** Early PLCs were programmed using **ladder logic**, a graphical programming notation deliberately designed to visually resemble electrical relay-ladder diagrams, easing the transition for electricians and technicians already familiar with relay-based control systems.
- **Reconfigurability advantage:** A production line's control logic could be modified by reprogramming the PLC rather than physically rewiring relay panels, dramatically reducing the time and cost of production line changeovers — a direct technical enabler of manufacturing flexibility.
- **Reliability improvement:** Solid-state electronic components in PLCs offered substantially improved reliability and reduced maintenance burden relative to the mechanical contacts and wiring of relay-based systems, which were prone to physical wear and contact failure.

```mermaid
flowchart LR
    subgraph Relay["Relay-Based Control (svg_diagram)"]
        R1[Physical Relay Panel] --> R2[Hardwired Logic]
        R2 --> R3[Reconfiguration Requires Rewiring]
    end
    subgraph PLCsys["PLC-Based Control"]
        P1[Solid-State Controller] --> P2[Software Logic -- Ladder Diagram]
        P2 --> P3[Reconfiguration via Reprogramming]
    end
```

### Industrial Robotics

**Key Points**

- **Conceptual origin:** George Devol patented the concept of a programmable robotic manipulator ("Unimate") in the 1950s (patent filed 1954, granted 1961), introducing the concept of a reprogrammable robotic arm rather than a fixed-function machine.
- **First industrial deployment:** The Unimate robot was deployed at a General Motors plant in 1961, primarily for die-casting and spot-welding tasks, marking the first significant industrial application of programmable robotics.
- **CNC machining:** Computer Numerical Control (CNC) technology, evolving from earlier numerical control (NC) systems developed in the 1950s, enabled precision machine tools to execute complex, programmable cutting and shaping operations from digital instructions rather than manual operator control or fixed mechanical templates.
- **Expansion through the 1970s-80s:** Industrial robotics and CNC technology saw widespread adoption across automotive and precision manufacturing sectors during this period, establishing automation as a mainstream production technology rather than an experimental novelty.

### Computing and Information Systems

**Key Points**

- **Mainframe-era business systems:** Early computerized systems for inventory management, production scheduling, and financial record-keeping began replacing manual and electromechanical record-keeping methods within large industrial enterprises.
- **Material Requirements Planning (MRP):** Software systems for calculating production and purchasing schedules based on production forecasts and bill-of-materials data emerged during this period, representing an early precursor to modern ERP (Enterprise Resource Planning) systems.
- **Microprocessor emergence:** The introduction of the microprocessor (Intel 4004, 1971) enabled compact, low-cost embedded computing, which progressively found its way into industrial instrumentation and control devices throughout the 1970s and 1980s.
- **Early networking:** While full internet-scale connectivity was not yet pervasive in industrial settings during this period, early computer networking research (ARPANET and related packet-switching developments) established foundational protocols and concepts that would later enable the IIoT connectivity central to Industry 4.0.

### Automation's Impact on Production Flexibility

A key technical distinction between Third Industrial Revolution automation and prior mechanization is the shift from **fixed automation** to **programmable automation**:

| Characteristic | Fixed (Mechanical) Automation | Programmable Automation |
| --- | --- | --- |
| **Reconfiguration method** | Physical retooling/rewiring | Software reprogramming |
| **Changeover cost** | High (labor and downtime intensive) | Substantially lower |
| **Suitability** | High-volume, low-variety production | Adaptable to moderate product variety |
| **Control logic storage** | Embodied in physical mechanism | Stored as software/firmware |

This shift toward programmability is a direct conceptual precursor to the **flexible manufacturing systems** and **reconfigurable production** capabilities central to Industry 4.0's mass customization objectives, though Third Industrial Revolution automation remained substantially more rigid and less data-integrated than modern cyber-physical systems.

### Relevance to the Industry 4.0 Framework

The Third Industrial Revolution's central contribution to the broader industrial evolution narrative is the introduction of **programmability** as a distinct axis of industrial capability, separate from raw mechanization or power infrastructure. This established the technical foundation — PLCs, embedded computing, early networking — upon which Industry 4.0's cyber-physical systems are directly built. Where Industry 3.0 achieved automation of individual machines and processes largely in isolation, Industry 4.0's distinguishing characteristic is the **networked integration** of these previously isolated programmable systems into a connected, data-sharing whole, enabled by IIoT connectivity and cloud/edge computing infrastructure unavailable during the Third Industrial Revolution's timeframe.

```mermaid
flowchart LR
    A["Industry 3.0 (svg_diagram): Isolated Programmable Automation (PLCs, CNC, Robots)"] --> B["Industry 4.0: Networked, Data-Integrated Cyber-Physical Systems"]
```

### Common Misconceptions

- **Misconception:** The Third Industrial Revolution and Industry 4.0 both primarily concern "automation," making the distinction between them a matter of degree rather than kind.

  **Clarification:** While automation is present in both periods, the defining technical distinction is connectivity and data integration: Industry 3.0 automated individual machines and processes largely in isolation from one another, whereas Industry 4.0's central innovation is networking those systems together with real-time data exchange and higher-level analytical decision-making.
- **Misconception:** Industrial robots and PLCs emerged simultaneously as a unified automation package.

  **Clarification:** While both are signature Third Industrial Revolution technologies, they emerged from distinct origins (robotics from manipulator/die-casting applications, PLCs from relay-replacement specifications) and were adopted along somewhat independent, though overlapping, timelines through the 1960s–1980s.

### Related Topics

- Fourth Industrial Revolution: cyber-physical systems and connectivity (Industry 4.0 core definition)
- PLC programming languages and ladder logic in depth
- History of industrial robotics and modern collaborative robots (cobots)
- Material Requirements Planning (MRP) and ERP system evolution
- CNC machining principles and modern applications