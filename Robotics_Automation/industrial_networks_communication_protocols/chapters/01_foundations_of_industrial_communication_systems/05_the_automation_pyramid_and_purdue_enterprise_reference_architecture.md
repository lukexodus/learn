## The Automation Pyramid and Purdue Enterprise Reference Architecture


### Origin and Purpose

The **Purdue Enterprise Reference Architecture (PERA)** was developed at Purdue University in the early 1990s as a model for structuring computer-integrated manufacturing systems. It has since become the de facto reference model for organizing industrial networks into functional layers, and forms the conceptual basis for the "automation pyramid" widely used in industrial network design and, later, in cybersecurity segmentation frameworks such as IEC 62443.

### The Layered Structure

**Key Points**

| Level | Name | Function | Typical Systems |
| --- | --- | --- | --- |
| Level 5 | Enterprise / Business Logistics | Corporate business planning, long-term scheduling | ERP, corporate IT |
| Level 4 | Site Business Planning | Plant-level business and logistics functions | Site ERP modules, scheduling systems |
| Level 3 | Manufacturing Operations Management | Coordinates production workflows, work orders, quality | MES (Manufacturing Execution Systems), historians |
| Level 2 | Supervisory Control | Monitoring and operator interaction with the process | SCADA, HMI |
| Level 1 | Basic Control | Direct control of the physical process | PLCs, DCS controllers, RTUs |
| Level 0 | Physical Process | The actual equipment, sensors, and actuators | Sensors, motors, valves, drives |

Layers are numbered from the physical process upward, with **Level 0 representing the "shop floor"** and **Level 5 representing the "top floor"** — a convention that gives rise to the informal term "top floor to shop floor" for describing data flow across the full stack.

### The Demilitarized Zone (DMZ)

Modern extensions to PERA insert a **DMZ (Demilitarized Zone)** between Level 3 (Manufacturing Operations) and Level 4 (Site Business Planning), reflecting the reality that enterprise IT and industrial OT networks now routinely need to exchange data but should not be directly interconnected.

```mermaid
flowchart TD
    L5[Level 5 - Enterprise Business Logistics]
    L4[Level 4 - Site Business Planning]
    DMZ[DMZ - Demilitarized Zone]
    L3[Level 3 - Manufacturing Operations Management]
    L2[Level 2 - Supervisory Control - SCADA/HMI]
    L1[Level 1 - Basic Control - PLC/DCS]
    L0[Level 0 - Physical Process]

    L5 --> L4
    L4 --> DMZ
    DMZ --> L3
    L3 --> L2
    L2 --> L1
    L1 --> L0
```

The DMZ typically hosts mirrored data historians, patch/antivirus distribution servers, and jump servers for remote access, allowing data to flow between IT and OT without permitting direct, unmediated connections between the two domains.

### Data and Command Flow Direction

- **Upward flow (Level 0 → Level 5)**: Production data, sensor readings, quality metrics, and KPIs aggregate upward, becoming progressively less time-critical and more business-oriented at each level.
- **Downward flow (Level 5 → Level 0)**: Production schedules, recipes, and setpoints flow downward, becoming progressively more time-critical and closer to real-time execution at each level.

### Timing Characteristics by Level

Each layer of the pyramid corresponds to a different order of magnitude in required response time, which is a key reason a single network technology historically could not span the entire stack:

$$\text{Level 0/1 (control)}: \quad t \sim 10^{-3}\ \text{to}\ 10^{-2}\ \text{s}$$



$$\text{Level 2 (supervisory)}: \quad t \sim 10^{-1}\ \text{to}\ 10^{0}\ \text{s}$$



$$\text{Level 3 (MES)}: \quad t \sim 10^{0}\ \text{to}\ 10^{2}\ \text{s}$$



$$\text{Level 4/5 (enterprise)}: \quad t \sim 10^{2}\ \text{s to minutes/hours}$$

### Illustration: The Automation Pyramid (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 440">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Purdue Model Automation Pyramid (svg_diagram)</text>
<polygon points="320,45 440,110 200,110" fill="#dbe9ff" stroke="#2b5797" stroke-width="1.5" />
<text x="320" y="85" text-anchor="middle" font-size="11">Level 5: Enterprise</text>
<polygon points="200,110 440,110 465,165 175,165" fill="#cfe3ff" stroke="#2b5797" stroke-width="1.5" />
<text x="320" y="140" text-anchor="middle" font-size="11">Level 4: Site Business Planning</text>
<rect x="175" y="175" width="290" height="25" fill="#ffe9b0" stroke="#b8860b" stroke-width="1.5" />
<text x="320" y="192" text-anchor="middle" font-size="10">DMZ</text>
<polygon points="150,210 490,210 515,265 125,265" fill="#b9d6ff" stroke="#2b5797" stroke-width="1.5" />
<text x="320" y="240" text-anchor="middle" font-size="11">Level 3: Manufacturing Operations (MES)</text>
<polygon points="125,275 515,275 540,330 100,330" fill="#a2c9ff" stroke="#2b5797" stroke-width="1.5" />
<text x="320" y="305" text-anchor="middle" font-size="11">Level 2: Supervisory Control (SCADA/HMI)</text>
<polygon points="100,340 540,340 565,390 75,390" fill="#8bbcff" stroke="#2b5797" stroke-width="1.5" />
<text x="320" y="368" text-anchor="middle" font-size="11">Level 1: Basic Control (PLC/DCS)</text>
<polygon points="75,400 565,400 590,430 50,430" fill="#6ba8ff" stroke="#2b5797" stroke-width="1.5" />
<text x="320" y="418" text-anchor="middle" font-size="10">Level 0: Physical Process</text>
</svg>

### PERA as a Security Segmentation Model

Beyond describing functional organization, PERA has become foundational to industrial cybersecurity practice, most notably underpinning the **zones and conduits** concept in IEC 62443. Each level (or group of levels) is treated as a security zone, and the connections between them ("conduits") become chokepoints where firewalls, one-way data diodes, or protocol-aware inspection can be applied — concentrating security controls at a manageable number of boundaries rather than attempting to secure every individual device.

### Practical Example: Mapping Real Systems to Purdue Levels

A discrete manufacturing plant might map as follows:

| Purdue Level | Real System Example |
| --- | --- |
| Level 5 | SAP ERP running in a corporate data center |
| Level 4 | Site-level production scheduling application |
| DMZ | Historian mirror server, remote access jump host |
| Level 3 | MES tracking work orders and genealogy |
| Level 2 | SCADA system with operator HMI screens |
| Level 1 | Allen-Bradley or Siemens PLCs controlling conveyor lines |
| Level 0 | Photoelectric sensors, servo motors, pneumatic actuators |

### Criticisms and Evolving Use

[Inference] Some practitioners argue the strict hierarchical PERA model does not fully reflect modern architectures involving cloud-connected edge devices, direct machine-to-cloud telemetry, or IIoT sensors that may bypass intermediate levels entirely. Newer reference models (e.g., those incorporating edge computing and cloud layers) attempt to address this, but PERA remains the most widely referenced baseline for both automation and security architecture as of current industry practice.

### Common Pitfalls

- Treating PERA as a strict, unchangeable network topology rather than a conceptual/functional model; physical network layout does not always mirror the logical layer structure exactly.
- Omitting the DMZ and connecting Level 3 and Level 4 directly, which collapses the primary segmentation boundary between OT and IT.
- Assuming all traffic must flow strictly level-by-level; some architectures include controlled shortcuts (e.g., direct historian access) that must be explicitly secured as their own conduits.

**Related Topics**

- IEC 62443 Security Zones and Conduits
- Manufacturing Execution Systems (MES) Functions
- SCADA System Architecture
- Industrial DMZ Design Patterns
- Industrial versus Commercial Networking Requirements