## Automation Pyramid and Control Layers


### Overview

The **automation pyramid** is a hierarchical reference model that partitions an industrial enterprise into functional layers, from physical sensors and actuators at the bottom to enterprise business planning at the top. Each layer has distinct responsibilities, time horizons, data volumes, software technologies, and engineering practices. The model is formalized in **ISA-95 / IEC 62264** (enterprise-control system integration) and, for network segmentation, in the **Purdue Enterprise Reference Architecture (PERA)**, commonly called the **Purdue Model**.

For software engineers in robotics and automation, the pyramid answers practical questions:

- Where does a given piece of software run (robot controller, PLC, edge gateway, server, cloud)?
- What timing guarantees does it need (hard real-time vs. best-effort)?
- Which protocols and interfaces connect it to adjacent layers?
- Which security zone does it belong to, and what testing and deployment practices fit that layer?

**Key Points**

- Lower layers are fast, deterministic, small in data scope, and safety-critical. Upper layers are slower, data-rich, and business-oriented.
- Control authority flows **down** (setpoints, recipes, work orders). Process data and events flow **up** (measurements, alarms, production counts).
- The pyramid is a conceptual reference, not a mandatory physical architecture. Modern systems (edge computing, OPC UA, MQTT, software-defined automation) blur its boundaries.

### The Layers at a Glance (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" role="img" font-family="Helvetica, Arial, sans-serif">
<title>Automation Pyramid (svg_diagram)</title>
<text x="450" y="28" font-size="18" font-weight="bold" text-anchor="middle" fill="#222222">Automation Pyramid (svg_diagram)</text>
<polygon points="320,50 380,120 260,120" fill="#f4b6b6" stroke="#444444" />
<polygon points="260,120 380,120 440,190 200,190" fill="#f8d6a8" stroke="#444444" />
<polygon points="200,190 440,190 500,260 140,260" fill="#f6efa6" stroke="#444444" />
<polygon points="140,260 500,260 560,330 80,330" fill="#bfe3b4" stroke="#444444" />
<polygon points="80,330 560,330 620,400 20,400" fill="#a9d2f0" stroke="#444444" />
<text x="320" y="102" font-size="13" text-anchor="middle" fill="#222222">L4 ERP</text>
<text x="320" y="160" font-size="14" text-anchor="middle" fill="#222222">L3 MES / MOM</text>
<text x="320" y="228" font-size="14" text-anchor="middle" fill="#222222">L2 SCADA / HMI</text>
<text x="320" y="300" font-size="14" text-anchor="middle" fill="#222222">L1 PLC / DCS / Robot Controller</text>
<text x="320" y="370" font-size="14" text-anchor="middle" fill="#222222">L0 Sensors / Actuators / Drives</text>
<g font-size="12" fill="#222222">
<text x="650" y="90">Business planning: days to months</text>
<text x="650" y="158">Production operations: minutes to shifts</text>
<text x="650" y="226">Supervision and visualization: 100 ms to s</text>
<text x="650" y="298">Real-time control: about 1 ms to 100 ms</text>
<text x="650" y="368">Physical process: microseconds to ms</text>
</g>
<g stroke="#888888" stroke-dasharray="4,3">
<line x1="385" y1="95" x2="645" y2="85" />
<line x1="420" y1="155" x2="645" y2="153" />
<line x1="480" y1="225" x2="645" y2="221" />
<line x1="540" y1="295" x2="645" y2="293" />
<line x1="600" y1="365" x2="645" y2="363" />
</g>
</svg>

### Layer-by-Layer Description

#### Level 0: Field Level (Process)

The physical process and the devices that interact with it.

- **Sensors**: encoders, proximity sensors, load cells, thermocouples, vision sensors, LiDAR, force/torque sensors.
- **Actuators**: servo and stepper motors, pneumatic and hydraulic valves, contactors, grippers.
- **Smart field devices**: intelligent drives, IO-Link devices, smart transmitters with embedded firmware.

Typical interfaces: 4–20 mA, 0–10 V, digital I/O (24 V DC), **IO-Link**, **HART**, and fieldbus devices.

Software at this level is usually **vendor firmware**. Application engineers configure it (parameters, tuning, commissioning tools) rather than program it from scratch, although firmware engineers working on custom devices apply embedded software practices.

#### Level 1: Direct Control

Executes deterministic control logic against Level 0 I/O.

- **PLC** (Programmable Logic Controller): discrete and sequence control, programmed with IEC 61131-3 languages.
- **DCS controllers**: continuous process control with integrated engineering.
- **Robot controllers**: trajectory planning, kinematics, servo loops (vendor-specific languages such as KRL, RAPID, or URScript, or ROS 2 based control stacks).
- **Motion controllers / CNC**: coordinated multi-axis motion, interpolation.
- **Safety controllers**: SIL/PL-rated logic for E-stop, light curtains, safe torque off (STO), speed monitoring.
- **RTUs** (Remote Terminal Units): remote or distributed field sites.

Characteristics:

- Cyclic execution with a **scan cycle** typically from sub-millisecond to tens of milliseconds [typical range; depends on hardware and program size].
- Deterministic behavior and bounded jitter.
- Local autonomy: continues operating safely if upper layers are lost.

#### Level 2: Supervisory Control

Provides operator visibility and area-level coordination.

- **HMI** (Human-Machine Interface): local operator panels.
- **SCADA** (Supervisory Control and Data Acquisition): data acquisition, alarming, trending, and setpoint management across many controllers.
- **Data historians**: time-series storage (e.g., OSIsoft PI/AVEVA PI, InfluxDB, Timescale-based solutions).
- **Cell/area controllers**: coordinate several machines or robots in a production cell.
- **Batch/recipe management** per ISA-88 at the equipment level.

Characteristics: update rates of roughly 100 ms to seconds, soft real-time, event/alarm-centric, tag-based data model.

#### Level 3: Manufacturing Operations Management (MES / MOM)

Manages **what is produced, when, and how**, within a site.

- Production scheduling and dispatching
- Work order execution, genealogy, and traceability
- Quality management (SPC, inspection results)
- Maintenance management interfaces (CMMS)
- Performance analysis (**OEE**, downtime reasons)
- Material tracking and labor management

ISA-95 Part 3 defines generic activity models for these functions. Interfaces are typically database- or service-based (SQL, REST, message queues, B2MML/XML).

#### Level 4: Business Planning and Logistics (ERP)

Enterprise-level planning.

- ERP systems (e.g., SAP, Oracle): orders, inventory, procurement, finance
- Supply chain management, demand planning, product lifecycle management (PLM)

Time horizon: days to months. Interfaces are business-document oriented (production orders, material masters, confirmations).

#### The Purdue Model Extension

The Purdue Model, widely used in industrial cybersecurity, extends the structure:

| Purdue Level | Name | Typical Content |
| --- | --- | --- |
| 5 | Enterprise network | Corporate IT, cloud services |
| 4 | Site business planning | ERP, business systems |
| 3.5 | Industrial DMZ | Jump hosts, data diodes, historian replicas, patch servers |
| 3 | Site operations | MES, historian, engineering workstations |
| 2 | Area supervisory control | SCADA, HMI |
| 1 | Basic control | PLC, DCS, robot controllers |
| 0 | Process | Sensors, actuators |

The **industrial DMZ (Level 3.5)** is a security construct that mediates all IT/OT traffic so that no direct connections cross between enterprise and control networks.

### Data and Control Flow

```mermaid
flowchart TB
    subgraph L4["Level 4: Business Planning"]
        ERP["ERP: production orders, inventory"]
    end
    subgraph L3["Level 3: Operations Management"]
        MES["MES/MOM: scheduling, genealogy, OEE"]
        HIST["Historian"]
    end
    subgraph L2["Level 2: Supervisory Control"]
        SCADA["SCADA / HMI"]
        CELL["Cell controller"]
    end
    subgraph L1["Level 1: Direct Control"]
        PLC["PLC"]
        RC["Robot controller"]
        SAFE["Safety controller"]
    end
    subgraph L0["Level 0: Field"]
        SENS["Sensors"]
        ACT["Actuators / Drives"]
    end

    ERP -->|"production order"| MES
    MES -->|"work order, recipe"| CELL
    CELL -->|"setpoints, commands"| PLC
    CELL -->|"program select, start"| RC
    SCADA -->|"setpoints, operator commands"| PLC
    PLC -->|"outputs"| ACT
    RC -->|"servo commands"| ACT
    SAFE -->|"safe torque off"| ACT
    SENS -->|"inputs"| PLC
    SENS -->|"inputs"| RC
    SENS -->|"safety inputs"| SAFE
    PLC -->|"tags, alarms"| SCADA
    SCADA -->|"process data"| HIST
    HIST -->|"production counts, quality"| MES
    MES -->|"confirmations"| ERP
```

**Control authority flows down; information flows up.** A Level 3 work order becomes a recipe and parameter set at Level 2, which becomes setpoints and sequence commands at Level 1, which become electrical signals at Level 0.

### Timing and Characteristics by Layer

| Layer | Typical Cycle / Latency | Determinism | Data Model | Typical Failure Impact |
| --- | --- | --- | --- | --- |
| L0 | µs to ms | Hardware-defined | Raw signals | Physical hazard, product damage |
| L1 | ~1 to 100 ms | Hard real-time | Variables, I/O images | Machine stop, safety event |
| L2 | ~100 ms to seconds | Soft real-time | Tags, alarms, trends | Loss of visibility, manual operation |
| L3 | Seconds to hours | Best effort | Orders, lots, events | Production disruption |
| L4 | Hours to months | Best effort | Business documents | Planning inaccuracies |

These ranges are typical and vary by industry, vendor, and application.

A common approximation for the worst-case response of a PLC-based control loop from a physical input change to the corresponding output reaction is:

$$T_{resp,max} \approx T_{in} + 2\,T_{scan} + T_{out}$$

where $T_{in}$ is the input module filter and update delay, $T_{scan}$ is the PLC scan cycle time, and $T_{out}$ is the output module update delay. The factor of two accounts for the case where the input changes just after it was sampled in the current scan. Actual figures depend on the specific controller, I/O architecture, and fieldbus cycle time.

### Communication Technologies Across Layers

| Boundary | Common Technologies |
| --- | --- |
| L0 ↔ L1 | Discrete/analog wiring, IO-Link, PROFIBUS, PROFINET, EtherCAT, EtherNet/IP, CANopen, Modbus |
| L1 ↔ L1 | PROFINET IO controller-to-controller, EtherNet/IP, OPC UA PubSub, Powerlink |
| L1 ↔ L2 | OPC UA, S7 comm, EtherNet/IP (CIP), Modbus TCP, MQTT with Sparkplug B |
| L2 ↔ L3 | OPC UA, SQL/ODBC, REST/HTTPS, message brokers (MQTT, AMQP), file/XML (B2MML) |
| L3 ↔ L4 | Web services, IDoc/BAPI (SAP), REST, message queues, B2MML/ISA-95 messages |

**OPC UA** (IEC 62541) is the main vendor-neutral interoperability standard crossing L1 to L3. It provides an information model, client/server and publish/subscribe communication, and built-in security (certificates, signing, encryption).

### Software Engineering Practices by Layer

| Concern | L1 (Control) | L2 (Supervisory) | L3/L4 (Operations/Business) |
| --- | --- | --- | --- |
| Languages | IEC 61131-3 (LD, FBD, ST, SFC, IL), IEC 61499, vendor robot languages, C/C++ for motion | HMI scripting, Python, C#, JavaScript | Java, C#, Python, SQL, enterprise platforms |
| Runtime | PLC runtime, RTOS | Windows/Linux servers, edge nodes | Servers, containers, cloud |
| Testing | Simulation (PLCSIM, digital twin), unit tests for function blocks, FAT/SAT | Tag-database tests, alarm tests, HMI walkthroughs | Unit, integration, contract, performance tests |
| Versioning | Project export to text (PLCopen XML), Git with vendor tooling | Git, configuration export | Git, trunk-based development |
| Deployment | Controlled download, change management, often with downtime windows | Staged rollout | CI/CD, blue-green deployments |
| Safety/Compliance | IEC 61508, ISO 13849, IEC 62061 | IEC 62443 | IEC 62443, GxP/21 CFR Part 11 where applicable |

#### Design Principles

1. **Keep safety logic isolated.** Safety functions run on certified safety controllers and are not dependent on upper layers.
2. **Preserve local autonomy.** Lower layers must continue operating safely when upper layers fail or network links drop.
3. **Separate concerns by timescale.** Do not place millisecond-critical logic in a layer scheduled by a non-real-time OS.
4. **Use explicit interfaces.** Define interface contracts (tag lists, information models, message schemas) between layers.
5. **Avoid cross-layer shortcuts.** For example, an ERP system writing directly to PLC registers bypasses validation and traceability.
6. **Design for degraded modes.** Define behavior for lost communication, stale data, and partial failures.

### Example: Level 1 Control Logic (IEC 61131-3 Structured Text)

A conveyor motor controller with start/stop seal-in logic, emergency stop, a fault latch, and a status structure exposed to Level 2.

```iecst
TYPE ConveyorStatus :
STRUCT
    Running     : BOOL;
    Fault       : BOOL;
    RemoteMode  : BOOL;
    SpeedActual : REAL;   // m/s, from drive feedback
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_Conveyor
VAR_INPUT
    StartPB      : BOOL;   // physical start button
    StopPB       : BOOL;   // NC contact: TRUE when not pressed
    EStopOK      : BOOL;   // from safety controller: TRUE when safe
    RemoteStart  : BOOL;   // command from Level 2
    RemoteStop   : BOOL;
    ModeRemote   : BOOL;   // selector: TRUE = remote
    OverloadOK   : BOOL;   // motor protection, NC contact
    SpeedFb      : REAL;
END_VAR
VAR_OUTPUT
    MotorContactor : BOOL;
    Status         : ConveyorStatus;
END_VAR
VAR
    RunLatch  : BOOL;
    FaultLatch: BOOL;
    StartCmd  : BOOL;
    StopCmd   : BOOL;
    ResetCmd  : BOOL;
    StartTmr  : TON;
END_VAR

// Select command source
StartCmd := (StartPB AND NOT ModeRemote) OR (RemoteStart AND ModeRemote);
StopCmd  := NOT StopPB OR (RemoteStop AND ModeRemote);

// Fault detection: overload, or not running at speed after start timeout
StartTmr(IN := RunLatch AND SpeedFb < 0.1, PT := T#3S);
IF NOT OverloadOK OR StartTmr.Q THEN
    FaultLatch := TRUE;
END_IF;

// Reset requires explicit command and healthy conditions
ResetCmd := StartPB AND NOT ModeRemote AND OverloadOK AND EStopOK;
IF ResetCmd AND NOT RunLatch THEN
    FaultLatch := FALSE;
END_IF;

// Seal-in run logic
RunLatch := (StartCmd OR RunLatch) AND NOT StopCmd AND EStopOK AND NOT FaultLatch;

// Outputs
MotorContactor := RunLatch;
Status.Running     := RunLatch;
Status.Fault       := FaultLatch;
Status.RemoteMode  := ModeRemote;
Status.SpeedActual := SpeedFb;
END_FUNCTION_BLOCK
```

**Notes**

- The e-stop condition here only gates the standard (non-safety) logic. The actual hazardous energy removal must be performed by a certified safety function (e.g., safe torque off), not by this logic alone.
- Syntax details (e.g., how TON instances are called, struct handling) vary slightly between vendor IDEs. Verify against the target platform.

### Example: Level 2 Data Acquisition with OPC UA (Python)

A supervisory-layer client that subscribes to Level 1 tags and forwards changes to a historian or message broker.

```python
import asyncio
from asyncua import Client

ENDPOINT = "opc.tcp://plc-line1.plant.local:4840"
NODE_IDS = {
    "running": "ns=3;s=Line1.Conveyor.Status.Running",
    "fault":   "ns=3;s=Line1.Conveyor.Status.Fault",
    "speed":   "ns=3;s=Line1.Conveyor.Status.SpeedActual",
}

class ChangeHandler:
    """Called by asyncua when a monitored item changes."""
    def __init__(self, names):
        self.names = names  # node id string -> tag name

    def datachange_notification(self, node, val, data):
        tag = self.names.get(node.nodeid.to_string(), str(node.nodeid))
        # Forward to historian / broker here (store-and-forward recommended)
        print(f"{tag} = {val}")

async def main():
    async with Client(url=ENDPOINT) as client:
        nodes = {k: client.get_node(v) for k, v in NODE_IDS.items()}
        names = {n.nodeid.to_string(): k for k, n in nodes.items()}

        handler = ChangeHandler(names)
        sub = await client.create_subscription(500, handler)  # 500 ms publishing interval
        await sub.subscribe_data_change(list(nodes.values()))

        while True:
            await asyncio.sleep(1)

if __name__ == "__main__":
    asyncio.run(main())
```

Production implementations should add: certificate-based security policies, reconnection with backoff, quality/timestamp handling (source timestamps from the PLC), and bounded buffering.

### Example: Level 3 ↔ Level 2 Work Order Interface

An illustrative JSON work order (an alternative to ISA-95 B2MML XML) that MES passes to a cell controller:

```json
{
  "workOrderId": "WO-2026-004512",
  "productId": "GEARBOX-A12",
  "quantity": 250,
  "recipe": {
    "id": "RCP-ASSY-07",
    "version": "3.2",
    "parameters": {
      "screwTorqueNm": 12.5,
      "robotProgram": "ASSEMBLE_A12",
      "visionJob": "INSPECT_A12_V2"
    }
  },
  "priority": 2,
  "scheduledStart": "2026-10-03T14:00:00Z"
}
```

The cell controller validates the recipe version, translates parameters to Level 1 tags (for instance by writing a torque setpoint and selecting the robot program), executes the sequence, and reports confirmations back (good count, scrap count, timestamps, serial numbers).

### Pattern: Store-and-Forward at Layer Boundaries

Network links between layers can fail. A common pattern ensures no data loss and preserves lower-layer autonomy:

```python
import sqlite3, json, time

class OutboxBuffer:
    """Durable local queue between Level 2 and Level 3."""
    def __init__(self, path="outbox.db"):
        self.db = sqlite3.connect(path)
        self.db.execute(
            "CREATE TABLE IF NOT EXISTS outbox("
            "id INTEGER PRIMARY KEY AUTOINCREMENT, ts REAL, payload TEXT)")
        self.db.commit()

    def put(self, event: dict):
        self.db.execute("INSERT INTO outbox(ts, payload) VALUES (?, ?)",
                        (time.time(), json.dumps(event)))
        self.db.commit()

    def drain(self, send, batch=100):
        rows = self.db.execute(
            "SELECT id, payload FROM outbox ORDER BY id LIMIT ?", (batch,)).fetchall()
        for row_id, payload in rows:
            if not send(json.loads(payload)):   # send returns False on failure
                break                            # keep remaining events for retry
            self.db.execute("DELETE FROM outbox WHERE id = ?", (row_id,))
            self.db.commit()
```

Receivers should be **idempotent** (deduplicate by event ID), since retries can deliver the same event more than once.

### Robotics Context

In robotic cells the pyramid maps as follows:

- **L0**: encoders, joint torque sensors, grippers, vision cameras, safety scanners.
- **L1**: robot controller (servo loops, kinematics, trajectory execution), PLC for cell I/O, safety PLC.
- **L2**: cell supervisor, HMI, ROS 2 nodes for perception and task coordination (when not part of hard real-time control), fleet manager for AMRs/AGVs.
- **L3**: MES dispatches work orders, tracks serial numbers and quality data, integrates with warehouse management.
- **L4**: ERP provides production orders and consumes confirmations.

Typical integration patterns:

- PLC as the cell master, with the robot controller exchanging handshake bits (e.g., `ProgramSelect`, `Start`, `InPosition`, `Done`, `Fault`) over PROFINET, EtherNet/IP, or EtherCAT.
- ROS 2 as a Level 2 software layer that uses OPC UA or a driver bridge to interact with Level 1 devices, while time-critical servo loops remain in the vendor controller or in a real-time control stack such as `ros2_control` running on a real-time-capable OS [behavior depends on the real-time configuration and hardware].
- Fleet management for mobile robots interfacing upward with MES for transport tasks, with local navigation autonomy at the robot level.

### Security Considerations

**IEC 62443** structures industrial security around **zones** (groups of assets with common security requirements) and **conduits** (controlled communication paths between zones).

- Map pyramid levels to zones. All inter-zone traffic passes through conduits with firewalls, protocol filtering, or data diodes.
- Insert the industrial DMZ between enterprise and operations networks.
- Apply least privilege for engineering workstations and remote access (jump hosts, multi-factor authentication).
- Use OPC UA security modes (`SignAndEncrypt`) with managed certificates instead of anonymous access.
- Treat PLC program downloads as controlled change operations with authentication and audit logging.
- Maintain asset inventories and patch processes appropriate to OT constraints (limited downtime windows, vendor validation).

### Limitations and Evolution of the Model

The strict hierarchical pyramid has recognized limitations:

| Limitation | Evolution / Response |
| --- | --- |
| Rigid vertical data path adds latency and integration cost | **Unified Namespace (UNS)**: a central MQTT-based data hub where all layers publish and subscribe to a shared topic hierarchy |
| Device-level data can't easily reach analytics or cloud | **Edge computing** and **IIoT gateways** that publish directly to analytics platforms |
| Hardware-bound control software limits flexibility | **Software-defined automation**, virtual PLCs, containerized control workloads, IEC 61499 event-driven function blocks |
| Proprietary vendor stacks hinder interoperability | **OPC UA**, **Asset Administration Shell** (Industry 4.0), standardized companion specifications |
| Multi-dimensional view needed beyond hierarchy | **RAMI 4.0** (Reference Architectural Model Industrie 4.0), which combines hierarchy levels, lifecycle/value stream, and architecture layers |

Even in these evolved architectures, the pyramid's core insight remains valid: **different functions have different timing, safety, and scope requirements**, and software structure should reflect this.

### Common Pitfalls

- **Placing time-critical logic in the wrong layer**: for example, interlocking decisions in a SCADA script instead of the PLC.
- **Direct database access to control tags** from business applications, bypassing validation.
- **Ignoring data semantics**: raw tag names without units, scaling, or quality flags cause misinterpretation upstream.
- **Tight coupling to vendor-specific address layouts**: use abstraction layers or information models.
- **Missing degraded-mode design**: no defined behavior when MES or network is unavailable.
- **Flat networks** that connect enterprise IT directly to controllers.
- **Neglecting time synchronization** (NTP/PTP), which breaks event ordering and traceability across layers.

### Design Checklist

1. Identify which layer each software component belongs to and document the rationale.
2. Define timing requirements and verify the chosen runtime can meet them.
3. Specify interface contracts (tags, information models, message schemas, versioning) at every boundary.
4. Isolate safety functions and document their independence from standard control.
5. Define behavior for communication loss, stale data, and restart.
6. Assign zones and conduits and define permitted flows.
7. Plan testing at each layer: unit/simulation, integration, FAT, SAT.
8. Establish version control and change management appropriate to the layer.

**Conclusion**

The automation pyramid and its associated control layers give engineers a shared vocabulary and structural framework for decomposing industrial software systems. Level 0 and Level 1 deliver deterministic, safety-conscious physical control. Level 2 provides supervision and operator interaction. Level 3 coordinates production operations. Level 4 aligns production with business planning. Effective software engineering in this domain depends on respecting each layer's timing, reliability, and security characteristics, defining explicit interfaces between layers, and adopting modern integration technologies (OPC UA, MQTT, edge computing, software-defined control) without losing the separation of concerns the pyramid represents.

**Related Topics**

- ISA-95 / IEC 62264 object models and B2MML
- ISA-88 batch control and the physical, procedural, and process models
- IEC 61131-3 programming languages and PLC software architecture
- IEC 61499 distributed function-block architecture
- OPC UA information modeling and companion specifications
- MQTT, Sparkplug B, and the Unified Namespace
- IEC 62443 zones, conduits, and industrial DMZ design
- RAMI 4.0 and the Asset Administration Shell
- Virtual PLCs and software-defined automation
- Digital twins and virtual commissioning
- MES/MOM architecture and OEE calculation
- Cell controllers and robot-PLC integration patterns