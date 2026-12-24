## The Automation Pyramid and Levels of Control


### Overview

The automation pyramid (also called the automation hierarchy or, in its more modern form, the Purdue Enterprise Reference Architecture) is a conceptual model describing how industrial control and information systems are organized into layered levels, from physical field devices at the bottom to enterprise business systems at the top. Each level has a characteristic time scale, function, and typical technology, and data generally flows upward as aggregated information while commands flow downward as control instructions. Understanding this model is foundational to understanding where PLCs sit relative to HMI/SCADA, MES, and ERP systems, and why industrial network architecture is commonly segmented the way it is.

### The Classic Five/Six-Level Model

**Level 0 — Field Level (Process/Sensors and Actuators)**

The physical layer: sensors (limit switches, proximity sensors, thermocouples, pressure transmitters, encoders) and actuators (motors, valves, solenoids, drives) that directly interact with the physical process or machine.

- Time scale: microseconds to milliseconds
- Communication: discrete wiring (4–20 mA, 0–10 V, digital I/O) or low-level fieldbus (IO-Link, AS-Interface)
- No "intelligence" in the classical sense — this level produces raw signals and accepts raw commands

**Level 1 — Control Level (PLCs, PACs, DCS Controllers, Drives)**

The layer where real-time control logic executes: PLCs, PACs, DCS controllers, and drive controllers read Level 0 signals and compute outputs.

- Time scale: milliseconds to tens of milliseconds (deterministic scan cycles)
- Function: discrete sequencing, interlocking, PID control, motion control
- This is the layer where relay-logic-derived ladder programming and the PLC scan cycle model operate directly

**Level 2 — Supervisory Level (HMI/SCADA)**

Human-Machine Interface and Supervisory Control and Data Acquisition systems that provide operators visibility into and limited control over Level 1 controllers across a work cell, line, or plant area.

- Time scale: seconds
- Function: operator visualization, alarm management, trending, setpoint adjustment, local data logging (historians)
- HMI is typically scoped to a single machine or line; SCADA typically aggregates across multiple PLCs/RTUs over a wider geographic or plant area

**Level 3 — Manufacturing Operations Level (MES)**

Manufacturing Execution Systems coordinate production across an entire plant or facility, bridging real-time control data and business-level planning.

- Time scale: minutes to shifts
- Function: production scheduling, work order dispatch, quality management, genealogy/traceability, OEE (Overall Equipment Effectiveness) tracking, material and labor tracking
- Draws data upward from Level 2 systems and PLCs; consumes production orders from Level 4

**Level 4 — Business Planning and Logistics Level (ERP)**

Enterprise Resource Planning systems handle plant-wide and enterprise-wide business functions.

- Time scale: days to months
- Function: order management, supply chain planning, financials, procurement, high-level production planning
- Historically isolated from the plant floor by design (for security and reliability reasons); increasingly integrated with MES and even directly with plant data under Industry 4.0 initiatives

**Level 5 (sometimes included) — Enterprise/Cloud Level**

In extended and modernized versions of the model, a fifth level represents cloud-based enterprise analytics, multi-site business intelligence, and corporate-wide systems spanning multiple plants or the entire organization.

```mermaid
flowchart TB
    L4["Level 4: ERP — Business Planning<br/>(days to months)"]
    L3["Level 3: MES — Manufacturing Operations<br/>(minutes to shifts)"]
    L2["Level 2: HMI/SCADA — Supervisory<br/>(seconds)"]
    L1["Level 1: PLC/PAC/DCS — Control<br/>(milliseconds)"]
    L0["Level 0: Sensors/Actuators — Field<br/>(microseconds)"]

    L4 -->|"production orders"| L3
    L3 -->|"aggregated production data"| L4
    L3 -->|"schedules, setpoints"| L2
    L2 -->|"production/quality data"| L3
    L2 -->|"setpoints, commands"| L1
    L1 -->|"status, process values"| L2
    L1 -->|"control signals"| L0
    L0 -->|"raw sensor data"| L1

    subgraph Pyramid["Automation Pyramid (svg_diagram)"]
        L4
        L3
        L2
        L1
        L0
    end
```

### The Purdue Enterprise Reference Architecture (PERA)

The Purdue Model, developed in the early 1990s at Purdue University as part of broader enterprise reference architecture research, formalized a similar layered structure and became especially influential in industrial cybersecurity practice, where it is used to define network security zones and conduits between levels.

**Purdue Model zone structure (commonly used in an industrial cybersecurity context):**

| Zone | Levels | Description |
| --- | --- | --- |
| Enterprise Zone | Level 4–5 | Business systems, ERP, corporate IT, often internet-facing |
| Demilitarized Zone (DMZ) | Between 3 and 4 | Buffer zone isolating IT and OT networks; hosts data historians, patch servers, jump hosts accessible from both sides without direct IT-to-OT traffic |
| Manufacturing Zone / Industrial Zone | Level 0–3 | Operational Technology (OT): PLCs, HMI/SCADA, MES, field devices |

This zone model underlies the common cybersecurity recommendation of segmenting IT (business) networks from OT (operational/control) networks via a DMZ, rather than allowing direct connectivity between ERP-level systems and PLC-level control networks — a practice formalized in standards such as IEC 62443.

### Data and Command Flow Characteristics

- **Upward flow (data)**: Raw signals aggregate and abstract as they move up — Level 0's raw voltage becomes Level 1's engineering-unit process value, becomes Level 2's trend/alarm, becomes Level 3's production metric (e.g., units produced per shift), becomes Level 4's business KPI (e.g., order fulfillment rate).
- **Downward flow (commands)**: Business decisions abstract downward into increasingly concrete instructions — an ERP production order becomes an MES work order, becomes an HMI/SCADA setpoint change, becomes a PLC control action, becomes a physical actuator movement.
- **Time-scale mismatch is fundamental**: A core architectural reason for layering rather than flattening these systems is that Level 1 must respond in milliseconds regardless of whether Level 4 systems are available or responsive; higher levels are explicitly not permitted to be in the real-time control loop.

### Why This Matters for PLC Engineering

- **Determinism boundary**: PLCs (Level 1) are the lowest layer expected to guarantee deterministic, bounded-time response; everything above assumes and depends on that guarantee rather than participating in it directly.
- **Network segmentation rationale**: Understanding which level a device sits at explains standard industrial network design practice — control-level traffic (Level 0–1) is typically isolated on dedicated industrial networks separate from supervisory (Level 2) and business (Level 3–4) traffic.
- **Failure isolation**: The layered design is intended so that an MES or ERP outage does not halt Level 1 control — a PLC continues executing its last-loaded logic and interlocks independent of whether higher-level systems are reachable.
- **Industry 4.0 tension**: Modern IIoT and Industry 4.0 initiatives push toward flattening or bypassing strict pyramid layering (e.g., PLC data going directly to cloud analytics via OPC UA or MQTT), which improves data accessibility but requires deliberate cybersecurity and architectural safeguards to preserve the isolation properties the pyramid model was originally designed to provide.

[Inference] The automation pyramid is a conceptual/reference model rather than a rigid mandatory architecture; real deployments frequently merge, skip, or reorder levels (e.g., small facilities without a formal MES, or modern architectures where Level 1 devices publish directly to a Level 4/5 cloud analytics platform), so it is best understood as a framework for reasoning about system responsibilities rather than a prescriptive topology every plant must implement exactly.

**Related Topics**

- Purdue Model zones and conduits in industrial cybersecurity (IEC 62443)
- IT/OT network segmentation and DMZ architecture
- MES functions: OEE, genealogy, scheduling, quality management
- OPC UA and MQTT as Industry 4.0 alternatives to strict pyramid layering
- HMI versus SCADA: scope and architectural differences
- Data historians and their role between Level 2 and Level 3/4