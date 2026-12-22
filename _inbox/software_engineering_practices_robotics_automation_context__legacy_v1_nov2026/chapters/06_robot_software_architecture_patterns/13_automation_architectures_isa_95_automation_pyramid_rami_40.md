## Automation Architectures (ISA 95, Automation Pyramid, RAMI 4.0)


### Overview and Scope

Industrial automation architectures are reference models that describe how devices, controllers, supervisory systems, manufacturing operations software, and enterprise systems are organized and how information flows between them. Three models dominate the literature and practice:

- **The Automation Pyramid** is a widely used layered picture of a plant, from field devices at the bottom to enterprise planning at the top.
- **ISA-95 (IEC 62264)** is a formal standard family that defines the boundary and information exchange between enterprise (business) systems and manufacturing control systems, including a functional hierarchy, an activity model for manufacturing operations management, and object models for exchanged data.
- **RAMI 4.0 (Reference Architectural Model Industrie 4.0, DIN SPEC 91345 and IEC PAS 63088)** is a three-dimensional reference model that extends the hierarchy with a life-cycle axis and a layered architecture axis, and introduces the **Asset Administration Shell (AAS)** as the digital representation of an asset.

For robotics, these models define where a robot cell, an AMR fleet manager, or a robot controller sits in a plant's software landscape, which systems issue work orders to robots, and how robot data flows back to MES, ERP, and analytics.

**Key Points**

- These models are **reference architectures**, not implementations. They give shared vocabulary and boundaries, and real plants deviate from them.
- The classic pyramid assumes strict, vertical, hierarchical data flow. Modern designs (Industrie 4.0, IIoT, unified namespace) deliberately loosen this to allow direct, service-oriented, lateral communication.
- ISA-95 is the most useful of the three for **integration boundaries** (ERP ↔ MES ↔ control). RAMI 4.0 is the most useful for **describing assets and life cycles** in a technology-neutral way.
- Robots span multiple levels: a robot controller is Level 1 to 2 equipment, a robot cell supervisor is Level 2, an AMR fleet manager is often Level 3 (or Level 2/3 boundary), and the task source is Level 3/4.

### Terminology

| Term | Meaning |
| --- | --- |
| PLC | Programmable Logic Controller: deterministic, cyclic industrial controller |
| DCS | Distributed Control System: process-industry control platform |
| SCADA | Supervisory Control and Data Acquisition: supervisory monitoring and control layer |
| HMI | Human-Machine Interface |
| MES | Manufacturing Execution System: manages and records production operations |
| MOM | Manufacturing Operations Management: the broader ISA-95 term covering production, maintenance, quality, and inventory operations |
| ERP | Enterprise Resource Planning: business planning and logistics |
| WMS | Warehouse Management System |
| OT / IT | Operational Technology (plant floor) versus Information Technology (enterprise) |
| Asset | Any object of value to an organization: a machine, robot, document, software, or person |
| AAS | Asset Administration Shell: standardized digital representation of an asset, composed of submodels |
| Submodel | A structured, semantically defined subset of asset information (for example, nameplate, technical data, operational data) |
| OPC UA | Open Platform Communications Unified Architecture: platform-independent industrial communication standard with an information model |
| B2MML | Business To Manufacturing Markup Language: XML implementation of ISA-95 object models |
| UNS | Unified Namespace: a single shared, event-driven data hub for enterprise-wide state |

### The Automation Pyramid

The classic automation pyramid (often drawn with five levels) arranges functions by time scale and scope.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" font-family="sans-serif" font-size="13">
<title>Automation Pyramid (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Automation Pyramid (svg_diagram)</text>
<polygon points="380,44 470,44 500,104 260,104 290,44" fill="#eef4ff" stroke="#3b6fd4" />
<text x="380" y="70" text-anchor="middle" font-weight="bold">Level 4: Enterprise / ERP</text>
<text x="380" y="88" text-anchor="middle">Planning, orders, finance</text>
<polygon points="260,110 500,110 530,170 230,170" fill="#eefaf0" stroke="#2e9a4d" />
<text x="380" y="136" text-anchor="middle" font-weight="bold">Level 3: MES / MOM</text>
<text x="380" y="154" text-anchor="middle">Scheduling, tracking, quality</text>
<polygon points="230,176 530,176 560,236 200,236" fill="#fff6ea" stroke="#d98a1f" />
<text x="380" y="202" text-anchor="middle" font-weight="bold">Level 2: SCADA / HMI / Cell Supervisor</text>
<text x="380" y="220" text-anchor="middle">Supervisory control, visualization</text>
<polygon points="200,242 560,242 590,302 170,302" fill="#f8eefa" stroke="#9a3dbd" />
<text x="380" y="268" text-anchor="middle" font-weight="bold">Level 1: PLC / Robot Controller / DCS</text>
<text x="380" y="286" text-anchor="middle">Real-time control loops</text>
<polygon points="170,308 590,308 620,368 140,368" fill="#fdeeee" stroke="#c94a4a" />
<text x="380" y="334" text-anchor="middle" font-weight="bold">Level 0: Field Devices</text>
<text x="380" y="352" text-anchor="middle">Sensors, actuators, drives, I/O</text>
<text x="70" y="90" text-anchor="middle" font-size="12">Days to months</text>
<text x="70" y="156" text-anchor="middle" font-size="12">Hours to days</text>
<text x="70" y="222" text-anchor="middle" font-size="12">Seconds to hours</text>
<text x="70" y="288" text-anchor="middle" font-size="12">Milliseconds to s</text>
<text x="70" y="354" text-anchor="middle" font-size="12">Micro to milliseconds</text>
<line x1="700" y1="360" x2="700" y2="60" stroke="#555" stroke-width="2" />
<text x="716" y="210" font-size="12" transform="rotate(90 716 210)" text-anchor="middle">Scope and abstraction increase</text>
<text x="380" y="410" text-anchor="middle" font-size="12">Time scale shortens and determinism increases toward the bottom</text>
</svg>

**Level summary**

| Level | Typical Systems | Time Scale | Robotics Example |
| --- | --- | --- | --- |
| 4 | ERP, SCM, business planning | Days to months | Production orders, demand forecast |
| 3 | MES/MOM, WMS, quality, historian | Hours to days | Dispatching pick jobs, work-order release |
| 2 | SCADA, HMI, cell supervisor | Seconds to hours | Robot cell supervision, AMR fleet monitoring |
| 1 | PLC, DCS, robot controller, motion controller | Milliseconds to seconds | Robot joint control, conveyor interlocks |
| 0 | Sensors, actuators, drives | Microseconds to milliseconds | Encoders, motors, safety scanners |

**Strengths and limits**

- The pyramid is easy to teach, and it maps neatly to organizational responsibility (plant engineering versus IT).
- It encourages rigid point-to-point, vertical integration. Data has to traverse each layer, adding latency, custom integration cost, and information loss.
- It fits poorly with cloud analytics, edge computing, and peer-to-peer device communication, which is why RAMI 4.0 and UNS-style approaches emerged.

### ISA-95 (IEC 62264)

ISA-95 defines the interface between enterprise and control systems. It consists of models, terminology, and object models rather than a product. The standard family is published as ANSI/ISA-95 and as IEC 62264 (with multiple parts; part numbering and scope should be checked against the current edition).

**Core ideas**

1. **Functional hierarchy model.** Levels 0 to 4, as in the pyramid, but with formal definitions. Level 0 is the physical process, Level 1 sensing and actuation, Level 2 monitoring and control, Level 3 manufacturing operations management, Level 4 business planning and logistics.
2. **Functional enterprise-control interface.** The boundary between Level 4 and Level 3 is the main integration point defined by the standard.
3. **Activity models of Manufacturing Operations Management.** Four operations categories: **production**, **maintenance**, **quality**, and **inventory**, each with generic activities (detailed scheduling, dispatching, execution management, resource management, definition management, data collection, tracking, analysis).
4. **Object models.** Standardized information categories exchanged between Level 4 and Level 3: **personnel, equipment, material, physical assets, process segments, product definitions, production schedules, production capabilities, and production performance**.
5. **Equipment hierarchy.** A role-based physical model: enterprise, site, area, work center (for example, production line, production unit, storage zone), work unit (for example, cell, process unit), and equipment module levels, with variations by production type (batch, continuous, discrete).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="13">
<title>ISA-95 Equipment Hierarchy (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">ISA-95 Equipment Hierarchy (svg_diagram)</text>
<rect x="270" y="40" width="220" height="36" fill="#eef4ff" stroke="#3b6fd4" rx="4" />
<text x="380" y="63" text-anchor="middle">Enterprise</text>
<rect x="270" y="90" width="220" height="36" fill="#eef4ff" stroke="#3b6fd4" rx="4" />
<text x="380" y="113" text-anchor="middle">Site</text>
<rect x="270" y="140" width="220" height="36" fill="#eefaf0" stroke="#2e9a4d" rx="4" />
<text x="380" y="163" text-anchor="middle">Area</text>
<rect x="270" y="190" width="220" height="36" fill="#eefaf0" stroke="#2e9a4d" rx="4" />
<text x="380" y="213" text-anchor="middle">Work Center (line, unit, zone)</text>
<rect x="270" y="240" width="220" height="36" fill="#fff6ea" stroke="#d98a1f" rx="4" />
<text x="380" y="263" text-anchor="middle">Work Unit (e.g. robot cell)</text>
<rect x="270" y="290" width="220" height="30" fill="#fff6ea" stroke="#d98a1f" rx="4" />
<text x="380" y="310" text-anchor="middle">Equipment Module (robot, gripper)</text>
<line x1="380" y1="76" x2="380" y2="90" stroke="#555" stroke-width="2" />
<line x1="380" y1="126" x2="380" y2="140" stroke="#555" stroke-width="2" />
<line x1="380" y1="176" x2="380" y2="190" stroke="#555" stroke-width="2" />
<line x1="380" y1="226" x2="380" y2="240" stroke="#555" stroke-width="2" />
<line x1="380" y1="276" x2="380" y2="290" stroke="#555" stroke-width="2" />
</svg>

**Generic ISA-95 activity flow between Level 4 and Level 3**

```mermaid
sequenceDiagram
    participant ERP as Level 4: ERP
    participant MES as Level 3: MES/MOM
    participant SUP as Level 2: Cell Supervisor
    participant RC as Level 1: Robot Controller
    ERP->>MES: Production Schedule (orders, quantities, due dates)
    MES->>MES: Detailed scheduling and dispatching
    MES->>SUP: Work order / job (recipe, parameters)
    SUP->>RC: Program selection, start command
    RC-->>SUP: Status, cycle data, alarms
    SUP-->>MES: Production performance (counts, times, scrap)
    MES-->>ERP: Production Performance report (actuals, consumption)
    Note over ERP,MES: ISA-95 object models define the payloads exchanged at this boundary
```

**Example: Simplified ISA-95-Style Production Schedule (JSON)**

B2MML is the XML implementation of ISA-95 objects. The following JSON conveys the same information model in a simplified form. It is illustrative and not schema-valid B2MML.

```json
{
  "productionSchedule": {
    "id": "PS-2026-09-29-001",
    "startTime": "2026-09-30T06:00:00Z",
    "endTime": "2026-09-30T14:00:00Z",
    "productionRequests": [
      {
        "id": "PR-1001",
        "segmentRequirements": [
          {
            "processSegmentId": "PalletizeBoxes",
            "equipmentRequirement": {
              "equipmentClassId": "RobotCell",
              "equipmentId": "Area2/Line3/Cell1"
            },
            "materialRequirement": {
              "materialDefinitionId": "BOX-A12",
              "quantity": 480,
              "unitOfMeasure": "each"
            },
            "priority": 2
          }
        ]
      }
    ]
  }
}
```

**Example: Mapping a Job to an Equipment Hierarchy Path**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class EquipmentPath:
    enterprise: str
    site: str
    area: str
    work_center: str
    work_unit: str

    def uri(self) -> str:
        return "/".join(
            [self.enterprise, self.site, self.area,
             self.work_center, self.work_unit]
        )

@dataclass
class WorkOrder:
    order_id: str
    process_segment: str
    quantity: int
    target: EquipmentPath

def dispatch(order: WorkOrder, registry: dict[str, dict]) -> dict:
    """Resolve an ISA-95-style work order to a concrete robot cell endpoint."""
    cell = registry.get(order.target.uri())
    if cell is None:
        raise LookupError(f"No equipment registered at {order.target.uri()}")
    return {
        "endpoint": cell["endpoint"],
        "command": "START_JOB",
        "payload": {
            "orderId": order.order_id,
            "segment": order.process_segment,
            "quantity": order.quantity,
        },
    }

registry = {
    "AcmeCorp/Plant1/Area2/Line3/Cell1": {
        "endpoint": "opc.tcp://cell1.plant1.local:4840"
    }
}
order = WorkOrder(
    "PR-1001", "PalletizeBoxes", 480,
    EquipmentPath("AcmeCorp", "Plant1", "Area2", "Line3", "Cell1"),
)
print(dispatch(order, registry))
```

**Output**



```
{'endpoint': 'opc.tcp://cell1.plant1.local:4840', 'command': 'START_JOB', 'payload': {'orderId': 'PR-1001', 'segment': 'PalletizeBoxes', 'quantity': 480}}
```

**Key Points**

- ISA-95 keeps **business logic** (what to make, when) separate from **control logic** (how to make it), and the Level 3/4 interface carries schedules, capabilities, and performance.
- The equipment hierarchy is a **role-based** model, so the same physical robot can be modeled at different levels depending on the plant's structure.
- Adopt the object model vocabulary even if the transport is not B2MML: many MES and robotics integrations use JSON, OPC UA, or MQTT with ISA-95-aligned semantics.
- The ISA-95 family also has parts concerning transactions and messaging (with a related standard, ISA-95 Part 5) and API guidance in newer editions. Check the current publications for details.

### RAMI 4.0 (Reference Architectural Model Industrie 4.0)

RAMI 4.0 was proposed in Germany (Plattform Industrie 4.0, VDI/VDE, ZVEI) and is specified in DIN SPEC 91345 and IEC PAS 63088. It is a cube with three axes that let any asset be located and described in a technology-neutral way.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" font-family="sans-serif" font-size="13">
<title>RAMI 4.0 Three-Axis Model (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">RAMI 4.0 Three-Axis Model (svg_diagram)</text>
<rect x="120" y="60" width="440" height="270" fill="#f4f6fa" stroke="#555" />
<line x1="120" y1="60" x2="180" y2="30" stroke="#555" />
<line x1="560" y1="60" x2="620" y2="30" stroke="#555" />
<line x1="180" y1="30" x2="620" y2="30" stroke="#555" />
<line x1="620" y1="30" x2="620" y2="300" stroke="#555" />
<line x1="560" y1="330" x2="620" y2="300" stroke="#555" />
<text x="340" y="52" text-anchor="middle" font-weight="bold">Layers (vertical axis)</text>
<rect x="120" y="60" width="440" height="42" fill="#eef4ff" stroke="#3b6fd4" />
<text x="340" y="86" text-anchor="middle">Business</text>
<rect x="120" y="102" width="440" height="42" fill="#e6f0ff" stroke="#3b6fd4" />
<text x="340" y="128" text-anchor="middle">Functional</text>
<rect x="120" y="144" width="440" height="42" fill="#eefaf0" stroke="#2e9a4d" />
<text x="340" y="170" text-anchor="middle">Information</text>
<rect x="120" y="186" width="440" height="42" fill="#e4f6e8" stroke="#2e9a4d" />
<text x="340" y="212" text-anchor="middle">Communication</text>
<rect x="120" y="228" width="440" height="42" fill="#fff6ea" stroke="#d98a1f" />
<text x="340" y="254" text-anchor="middle">Integration</text>
<rect x="120" y="270" width="440" height="60" fill="#fdeeee" stroke="#c94a4a" />
<text x="340" y="304" text-anchor="middle">Asset</text>
<text x="340" y="356" text-anchor="middle" font-weight="bold">Hierarchy Levels (horizontal axis)</text>
<text x="340" y="376" text-anchor="middle" font-size="12">Product, Field Device, Control Device, Station, Work Centers, Enterprise, Connected World</text>
<text x="640" y="170" font-weight="bold" transform="rotate(90 640 170)" text-anchor="middle">Life Cycle and Value Stream</text>
<text x="660" y="170" font-size="12" transform="rotate(90 660 170)" text-anchor="middle">Type and Instance: Development, Maintenance/Usage, Production, Maintenance</text>
</svg>

**The three axes**

1. **Layers (vertical).** Six layers describe an asset from physical reality up to its business role:
   - **Asset:** the physical thing (machine, robot, document, person).
   - **Integration:** the boundary between physical and digital (sensors, actuators, HMI, RFID).
   - **Communication:** standardized data access and transport (for example OPC UA, fieldbus, Ethernet-based protocols).
   - **Information:** data, its meaning, and its integrity (data models, events, rules).
   - **Functional:** formal description of functions and services, and the platform for horizontal integration.
   - **Business:** business processes, rules, and contractual/legal aspects.
2. **Life Cycle and Value Stream (horizontal, right).** Based on IEC 62890. Distinguishes **Type** (the design of a product or robot model, from development to maintenance) from **Instance** (an individual manufactured item, from production to maintenance). This split is what allows a robot's type-level data sheet to be distinct from the specific unit's serial number, calibration, and usage history.
3. **Hierarchy Levels (horizontal, left).** Extends ISA-95 / IEC 62264 with **Product** at the bottom and **Connected World** at the top, and it renames the upper levels (Field Device, Control Device, Station, Work Centers, Enterprise). Field and Control Devices correspond roughly to pyramid Levels 0 and 1, Station and Work Centers to Levels 2 and 3, and Enterprise to Level 4.

**Mapping the pyramid to RAMI 4.0 hierarchy levels**

| Automation Pyramid | ISA-95 Level | RAMI 4.0 Hierarchy Level |
| --- | --- | --- |
| (Product being made) | n/a | Product |
| Level 0 field devices | 0 | Field Device |
| Level 1 PLC, robot controller | 1 | Control Device |
| Level 2 SCADA/cell supervisor | 2 | Station |
| Level 3 MES/MOM | 3 | Work Centers |
| Level 4 ERP | 4 | Enterprise |
| (Outside the enterprise: suppliers, customers, partner systems) | n/a | Connected World |

Exact correspondences vary by author and application, so treat this mapping as approximate.

### Asset Administration Shell (AAS)

The **Asset Administration Shell** is the concrete building block that implements the "digital twin of an asset" idea within RAMI 4.0 / Industrie 4.0. The specification is maintained by the Industrial Digital Twin Association (IDTA) and is aligned with IEC 63278.

**Structure**

- An **AAS** identifies one asset (via a globally unique identifier) and references its **submodels**.
- A **submodel** is a semantically defined collection of properties, operations, files, and references. Standard submodel templates exist (for example Digital Nameplate, Technical Data, Handover Documentation, Carbon Footprint). Check the IDTA registry for the current list.
- **Semantic identifiers** (for example ECLASS or IEC CDD identifiers) attach meaning to each property so that different vendors' data can be interpreted uniformly.
- AAS can exist as **Type 1** (serialized file, for example JSON, XML, or AASX packages), **Type 2** (an instance exposed via a runtime API over HTTP/REST), or **Type 3** (proactive, peer-to-peer AAS that can participate in negotiations via the I4.0 language). Type numbering and terminology have changed between specification versions, so verify against the version in use.

**Example: Minimal AAS-Style Description of a Robot (JSON, simplified)**

This is a simplified illustration, not a schema-valid AAS. The real JSON serialization uses `modelType`, `idShort`, `semanticId`, and `submodelElements` in specified forms.

```json
{
  "assetAdministrationShells": [
    {
      "idShort": "Robot_AMR_0007",
      "id": "urn:acme:robot:amr:0007",
      "assetInformation": {
        "assetKind": "Instance",
        "globalAssetId": "urn:acme:asset:amr:0007",
        "assetType": "urn:acme:type:amr-x200"
      },
      "submodels": [
        {"type": "ModelReference", "value": "urn:acme:sm:nameplate:0007"},
        {"type": "ModelReference", "value": "urn:acme:sm:operational-data:0007"}
      ]
    }
  ],
  "submodels": [
    {
      "idShort": "OperationalData",
      "id": "urn:acme:sm:operational-data:0007",
      "submodelElements": [
        {"idShort": "BatteryLevel", "modelType": "Property",
         "valueType": "xs:double", "value": "0.82"},
        {"idShort": "PayloadMaxKg", "modelType": "Property",
         "valueType": "xs:double", "value": "300"}
      ]
    }
  ]
}
```

**Example: Reading an AAS Property over REST (Type 2 style)**

```python
import requests
from urllib.parse import quote
import base64

def b64url(s: str) -> str:
    return base64.urlsafe_b64encode(s.encode()).decode().rstrip("=")

BASE = "https://aas.plant1.local/api/v3.0"
submodel_id = "urn:acme:sm:operational-data:0007"

# Submodel identifiers are base64url-encoded in AAS API paths
url = f"{BASE}/submodels/{b64url(submodel_id)}/submodel-elements/BatteryLevel/$value"
resp = requests.get(url, timeout=2.0)
resp.raise_for_status()
print("Battery level:", resp.json())
```

The path structure follows the IDTA AAS Part 2 API conventions (exact endpoints and version prefixes depend on the server and specification version, so consult the implementation's documentation).

### Communication Technologies Across the Models

| Technology | Level/Layer Focus | Notes |
| --- | --- | --- |
| Fieldbus (PROFIBUS, DeviceNet, etc.) | Levels 0 to 1 | Legacy, deterministic |
| Industrial Ethernet (PROFINET, EtherNet/IP, EtherCAT, POWERLINK) | Levels 0 to 2 | Real-time capable, often with dedicated hardware or scheduling |
| TSN (Time-Sensitive Networking) | Levels 0 to 3 | Deterministic Ethernet features on standard switches |
| OPC UA | Levels 1 to 4 | Information-model-based, secure, platform-independent. OPC UA Robotics companion specification defines robot models. OPC UA PubSub supports one-to-many messaging |
| MQTT / Sparkplug B | Levels 2 to 4 | Lightweight pub/sub, common in UNS and IIoT |
| AMQP, Kafka | Levels 3 to 4 | Enterprise messaging and streaming |
| REST/HTTP, GraphQL, gRPC | Levels 3 to 4 | Service APIs, AAS APIs |
| VDA 5050 (over MQTT) | Levels 2 to 3 | AGV/AMR fleet interface |
| ROS 2 (DDS) | Levels 1 to 2 | Robot-internal and cell-level middleware, typically bridged to OPC UA or MQTT for the upper levels |

**Bridging robotics into the automation stack**

Robots commonly run ROS 2 or a vendor controller, while plants use PLCs and OPC UA. A gateway maps between them, for example a node that exposes ROS 2 state as OPC UA variables and accepts OPC UA method calls as ROS 2 actions.

**Example: Exposing Robot State via OPC UA (Python, asyncua)**

```python
import asyncio
from asyncua import Server

async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/robot-cell")
    idx = await server.register_namespace("urn:acme:robot-cell")

    cell = await server.nodes.objects.add_object(idx, "RobotCell1")
    state = await cell.add_variable(idx, "State", "IDLE")
    job_count = await cell.add_variable(idx, "CompletedJobs", 0)
    await state.set_writable(False)

    async def start_job(parent, order_id):
        # Bridge point: translate to a ROS 2 action goal or a vendor API call
        await state.write_value("RUNNING")
        return [order_id]

    from asyncua import ua
    await cell.add_method(
        idx, "StartJob", start_job,
        [ua.VariantType.String], [ua.VariantType.String]
    )

    async with server:
        while True:
            await asyncio.sleep(1)

asyncio.run(main())
```

Notes: security policies, certificates, and authentication must be configured for production. The example runs with default (unsecured) settings, so it is only suitable for development. The method-handler signature can vary with the asyncua version.

### Beyond the Pyramid: Unified Namespace and Modern Patterns

The pyramid's strict layering has been challenged by several trends:

- **Unified Namespace (UNS).** A single event-driven hub (commonly an MQTT broker, possibly with Sparkplug B) where every system publishes current state under a hierarchical topic tree that often mirrors the ISA-95 equipment hierarchy, for example `enterprise/site/area/line/cell/robot1/state`. Consumers subscribe to what they need instead of building point-to-point integrations. [Inference] It reduces integration count from $O(n^2)$ point-to-point links to $O(n)$ connections to the hub.
- **IIoT platforms and edge computing.** Data flows from Level 0/1 devices directly to edge gateways and cloud analytics, bypassing intermediate layers.
- **Service-oriented and microservice architectures.** Functions previously bound to a level (scheduling, traceability) can be deployed as services on shared infrastructure.
- **Software-defined and virtualized PLC/control.** Control logic can run in containers or on virtual runtimes, blurring Level 1 and Level 2 hardware boundaries.
- **NAMUR Open Architecture (NOA)** and similar approaches add a secondary, read-mostly monitoring channel alongside the core control path.
- **Purdue Model.** A related enterprise/industrial control reference model used mainly for security zoning. It closely resembles the pyramid and is often used to define network segmentation.

**Example: UNS-Style Topic Design and Publishing**

```python
import json
import time
import paho.mqtt.client as mqtt

def topic(enterprise, site, area, line, cell, device, leaf):
    return "/".join([enterprise, site, area, line, cell, device, leaf])

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="robot-gw-01")
client.tls_set()  # production: configure CA, client certificate
client.connect("uns-broker.plant1.local", 8883)
client.loop_start()

t = topic("acme", "plant1", "area2", "line3", "cell1", "robot1", "state")
payload = {
    "timestamp": time.time(),
    "state": "RUNNING",
    "orderId": "PR-1001",
    "cycleTimeS": 12.4,
    "batteryPct": None,
}
# Retained so late subscribers get the latest state immediately
client.publish(t, json.dumps(payload), qos=1, retain=True)
time.sleep(1)
client.loop_stop()
```

Note: the `paho-mqtt` callback API version argument depends on the installed release (2.x requires it, 1.x does not).

### Security Zoning (IEC 62443)

Automation architectures are commonly paired with **IEC 62443** for industrial cybersecurity.

- **Zones and conduits.** Group assets with similar security requirements into zones, and control the communication paths (conduits) between them. Robot cells, MES servers, and enterprise systems typically occupy different zones.
- **Security levels (SL 1 to 4).** Target and capability levels describe resistance to increasingly capable attackers.
- **Demilitarized zone (DMZ).** A buffer network between IT (Levels 4 and above) and OT (Levels 3 and below) hosts brokers, historians, and proxies. Direct connections between enterprise and control networks are avoided.
- **Least privilege and authenticated sessions.** OPC UA security modes (Sign, SignAndEncrypt) and application certificates, MQTT TLS with per-client ACLs, and AAS API authorization.
- **Robot-specific concerns.** Remote maintenance channels, vendor cloud connections, and ROS 2/DDS traffic need explicit zone assignment. Segment safety-rated networks from general traffic, and never rely on the IT network for safety functions.

### Comparing the Three Models

| Aspect | Automation Pyramid | ISA-95 / IEC 62264 | RAMI 4.0 |
| --- | --- | --- | --- |
| Nature | Informal conceptual layering | Formal standard family | Reference architecture model (DIN SPEC 91345, IEC PAS 63088) |
| Primary focus | Functional layering by time scale | Enterprise-to-control integration and MOM activities | Asset description across layers, life cycle, and hierarchy |
| Dimensions | 1 (levels) | 1 hierarchy plus activity and object models | 3 (layers, life cycle, hierarchy) |
| Data flow assumption | Vertical | Mostly vertical at the L3/L4 interface | Any-to-any, service-oriented |
| Digital representation | None specified | Object models (B2MML) | Asset Administration Shell with submodels |
| Typical users | Plant engineers, educators | MES/ERP integrators | Industrie 4.0 architects, device vendors, standards bodies |
| Robotics relevance | Locates controllers, cells, fleets | Defines jobs, capabilities, performance exchange | Defines robot digital twin and life-cycle data |

### Applying the Models to a Robotic Deployment

**Scenario:** an intralogistics site with AMRs and a robotic palletizing cell.

1. **Model the equipment hierarchy** (ISA-95) as Enterprise → Site → Area (Warehouse) → Work Center (Palletizing Line) → Work Unit (Palletizing Cell) → Equipment Module (robot arm, gripper, AMR).
2. **Allocate systems to levels.** Motor drives and safety scanners at Level 0. Robot controller and PLC at Level 1. Cell supervisor, SCADA, and AMR fleet manager at Level 2 (or Level 3 boundary). WMS/MES at Level 3. ERP at Level 4.
3. **Choose interfaces at each boundary.**
   - Level 4 ↔ Level 3: ISA-95 object models (B2MML/JSON) over REST or message broker.
   - Level 3 ↔ Level 2: job orders via OPC UA methods, MQTT, or VDA 5050 (for AMRs).
   - Level 2 ↔ Level 1: fieldbus or industrial Ethernet, OPC UA, or robot vendor interfaces (with ROS 2 bridging if used).
4. **Define asset descriptions** (RAMI 4.0 / AAS) for each robot: nameplate, technical data, maintenance history, and operational data submodels, separating type-level and instance-level information.
5. **Publish state to a UNS** with topics mirroring the equipment hierarchy, and expose selected AAS data to analytics and maintenance systems.
6. **Apply security zoning** (IEC 62443) with a DMZ between IT and OT and least-privilege conduits.
7. **Define degraded behavior.** If Level 3 or 4 is unreachable, the cell continues on the last released work order and buffers results. Safety functions stay independent of all upper levels.

**Example: Traceable Layer Allocation as Configuration**

```yaml
site: plant1
equipmentHierarchy:
  area: warehouse
  workCenter: palletizing-line-3
  workUnit: cell-1
systems:
  - name: erp
    level: 4
    interface: rest-json
  - name: mes
    level: 3
    interface: mqtt-uns
  - name: amr-fleet-manager
    level: 2
    interface: vda5050-mqtt
  - name: cell-supervisor
    level: 2
    interface: opcua
  - name: robot-controller
    level: 1
    interface: profinet
  - name: safety-scanner
    level: 0
    interface: safety-io   # independent of upper levels
securityZones:
  - name: enterprise-it
    members: [erp]
  - name: dmz
    members: [uns-broker, historian-proxy]
  - name: plant-ot
    members: [mes, amr-fleet-manager, cell-supervisor]
  - name: cell-control
    members: [robot-controller, safety-scanner]
```

### Design Trade-offs and Decision Guide

| Situation | Suggested Direction |
| --- | --- |
| Integrating ERP/MES with shop-floor systems | Use ISA-95 object models and equipment hierarchy for vocabulary and boundaries |
| Multi-vendor equipment needing standardized digital descriptions | Adopt AAS submodels and semantic identifiers (RAMI 4.0) |
| Many systems needing shared, real-time state | Consider a UNS with a hierarchical topic tree aligned to ISA-95 |
| Legacy plant with fixed vertical integration | Keep the pyramid, and add an edge or DMZ layer for analytics instead of rewiring everything |
| Robot fleets from several vendors | VDA 5050 or Open-RMF style interoperability at the Level 2/3 boundary |
| Regulated or safety-critical environments | Keep safety and hard real-time at Levels 0 to 1, and apply IEC 62443 zoning |

### Common Pitfalls

1. **Treating a reference model as a specification.** The models do not prescribe products or protocols, so an architecture still needs concrete interface definitions.
2. **Rigid layer-hopping.** Forcing all data through every level adds latency and mapping work. Use a hub such as a UNS, or controlled bypasses, where appropriate.
3. **Confusing levels with organizations.** A robot fleet manager may be IT-owned yet logically Level 2. Draw boundaries by function and time scale, not by team.
4. **Ignoring the type/instance split.** Mixing model-level specifications with unit-level history leads to inconsistent digital twins.
5. **Inconsistent semantics.** Without shared identifiers (ECLASS, IEC CDD, or a site dictionary), integrations pass data that different systems interpret differently.
6. **Exposing OT directly to IT or the internet.** Skipping the DMZ and zoning is a common cause of incidents.
7. **Coupling safety to upper levels.** Safety functions that depend on MES, cloud, or fleet software cannot be assumed available.
8. **Over-modeling.** Modeling every screw as an AAS or ISA-95 object burdens the project. Model what integration and operations need.
9. **Version drift.** ISA-95, OPC UA companion specifications, and AAS specifications evolve, so pin versions and record them in interface contracts.
10. **Unmanaged time synchronization.** Cross-level event correlation, OEE calculations, and traceability rely on consistent clocks (NTP or PTP).

**Conclusion**

The automation pyramid gives a simple picture of how control and information layers stack, ISA-95 formalizes the enterprise-to-control interface and its information objects, and RAMI 4.0 generalizes the view with a life-cycle axis, a layered architecture axis, and the Asset Administration Shell as a standardized digital twin of each asset. In robotics deployments, they help decide where a robot controller, cell supervisor, and fleet manager sit, what a work order to a robot contains, how robot data reaches MES and analytics, and how security zones are drawn. A pragmatic architecture uses ISA-95 for boundaries and vocabulary, AAS for asset semantics, OPC UA and MQTT for transport, a DMZ and IEC 62443 zoning for security, and keeps real-time control and safety independent of the upper levels.

**Related Topics**

- ISA-95 Part 2 object models and B2MML schemas
- OPC UA information modeling and the OPC UA for Robotics companion specification
- Asset Administration Shell submodel templates (IDTA) and AAS APIs
- Unified Namespace design with MQTT and Sparkplug B
- IEC 62443 zones, conduits, and security levels
- Purdue Model and OT network segmentation
- VDA 5050 and Open-RMF for AMR fleet integration
- Manufacturing Execution Systems and MOM (ISA-95 Part 3 activity models)
- Time-Sensitive Networking and deterministic industrial Ethernet
- Digital twins and ROS 2 to OPC UA gateway design