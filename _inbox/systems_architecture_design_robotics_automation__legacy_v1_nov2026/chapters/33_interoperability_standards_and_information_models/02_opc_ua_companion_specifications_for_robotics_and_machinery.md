## OPC UA Companion Specifications for Robotics and Machinery


### Overview

An **OPC UA companion specification** is a standardized *information model* that sits on top of the generic OPC UA base specification. The base standard supplies the **Address Space** meta-model, a graph of typed Nodes (Objects, Variables, Methods, ObjectTypes, VariableTypes, ReferenceTypes, DataTypes, Views) joined by typed References. It also supplies services, security, and encodings. A companion specification adds the **domain vocabulary**: which ObjectTypes a "robot" or a "machine" must expose, which Properties are mandatory, and how identification, state, and operation are represented.

Without a companion specification, two vendors can both expose a robot through OPC UA and still model it incompatibly, so a client needs vendor-specific integration code. With one, a generic client can find the equipment, identify it, read its state, and interpret the data without per-vendor mapping.

This topic covers two complementary companion specifications used in robotics and automation system architectures:

| Specification | Identifier | Namespace URI | Scope |
| --- | --- | --- | --- |
| **OPC UA for Machinery**, Part 1: Basic Building Blocks | OPC 40001-1 | `http://opcfoundation.org/UA/Machinery/` | Cross-domain building blocks for any machine: identification, discovery, state, operation mode, counters, monitoring |
| **OPC UA for Robotics**, Part 1: Vertical Integration | OPC 40010-1 | `http://opcfoundation.org/UA/Robotics/` | Robot-specific model: motion device systems, manipulators, axes, motors, gears, controllers, safety states |

**Key Points**

- The two specifications are **layered**: Machinery supplies generic building blocks, and Robotics supplies a robot-specific model that can be combined with them. The Robotics specification includes an informative annex on usage together with the Machinery building blocks. The Robotics specification lists an informative annex covering its use with OPC 40001-1 Machinery Part 1 Basic Building Blocks. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-40010-1/a-2)
- Each companion specification is delivered as a **document**, a **NodeSet2 XML** file, and one or more **Profiles/Facets** that define conformance.
- Companion specifications are normally loaded into a server as additional **namespaces** next to namespace 0, and clients resolve them by **NamespaceUri**, never by hard-coded NamespaceIndex.

[Version-dependent] Release numbers, publication dates, and member-level details change over time. The details below reflect the registry state found when this material was prepared, and the specification text on the OPC Foundation reference site is authoritative.

---

### Companion Specification Mechanics

#### Layered Information-Model Stack

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Companion Specification Layering (svg_diagram)</title>
<rect x="0" y="0" width="780" height="420" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Companion Specification Layering (svg_diagram)</text>
<rect x="120" y="50" width="540" height="56" fill="#fde2c8" stroke="#8a4b08" />
<text x="390" y="74" text-anchor="middle" font-weight="bold" fill="#111111">Vendor / Application Model</text>
<text x="390" y="94" text-anchor="middle" fill="#111111">Vendor subtypes, extra Methods, proprietary diagnostics (own namespace)</text>
<rect x="120" y="116" width="260" height="70" fill="#cfe8ff" stroke="#1f4e79" />
<text x="250" y="142" text-anchor="middle" font-weight="bold" fill="#111111">Robotics (OPC 40010-1)</text>
<text x="250" y="162" text-anchor="middle" fill="#111111">MotionDeviceSystem, MotionDevice,</text>
<text x="250" y="178" text-anchor="middle" fill="#111111">Controller, Axis, Motor, Gear</text>
<rect x="400" y="116" width="260" height="70" fill="#d9f2d9" stroke="#2d6a2d" />
<text x="530" y="142" text-anchor="middle" font-weight="bold" fill="#111111">Machinery (OPC 40001-1)</text>
<text x="530" y="162" text-anchor="middle" fill="#111111">Identification, Machines folder,</text>
<text x="530" y="178" text-anchor="middle" fill="#111111">ItemState, OperationMode, Counters</text>
<rect x="120" y="196" width="540" height="56" fill="#fff2cc" stroke="#7f6000" />
<text x="390" y="220" text-anchor="middle" font-weight="bold" fill="#111111">Foundation Models</text>
<text x="390" y="240" text-anchor="middle" fill="#111111">Devices (DI), State Machines, Data Access, Alarms and Conditions</text>
<rect x="120" y="262" width="540" height="56" fill="#e2e3e5" stroke="#41464b" />
<text x="390" y="286" text-anchor="middle" font-weight="bold" fill="#111111">OPC UA Base Specification (Namespace 0)</text>
<text x="390" y="306" text-anchor="middle" fill="#111111">Address Space model, BaseObjectType, FolderType, References, Services</text>
<rect x="120" y="328" width="540" height="40" fill="#f8d7da" stroke="#842029" />
<text x="390" y="353" text-anchor="middle" fill="#111111">Transport, Encoding, Security (UA TCP / HTTPS / PubSub, X.509)</text>

<text x="390" y="395" text-anchor="middle" fill="`#111111`">Each layer lives in its own NamespaceUri and references types of the layers below it.</text>

</svg>

#### Anatomy of a Companion Specification

| Element | Purpose |
| --- | --- |
| **Specification document** | Use cases, informal model description, normative type tables, conformance requirements |
| **NodeSet2 XML** (`Opc.Ua.<Name>.NodeSet2.xml` by convention) | Machine-readable definition of all ObjectTypes, VariableTypes, DataTypes, ReferenceTypes, and instance declarations |
| **Namespace URI + Model Version** | Globally unique model identity, e.g. `http://opcfoundation.org/UA/Machinery/` |
| **Profiles / Facets / Conformance Units** | Define what a server must implement to claim conformance to the model |
| **Dependencies** | Other namespaces the model builds on (for example the Devices model and the State Machines model) |

The reference registry and the OPC Foundation's published NodeSet repositories are the places to obtain current NodeSet files. Servers load NodeSets in **dependency order** (base namespaces first).

#### Reuse Patterns Used by Both Specifications

- **Single type inheritance**: OPC UA ObjectTypes have exactly one supertype. Cross-cutting capabilities are therefore attached through **composition** rather than multiple inheritance.
- **AddIn pattern**: a reusable ObjectType (for example a state machine type) is instantiated inside a parent Object with a standardized BrowseName, adding a capability to that Object. The Machinery specification describes adding its state machine types to a machine Object via this AddIn concept. The base specification provides a `HasAddIn` ReferenceType (a subtype of `HasComponent`) for this purpose [available in newer specification releases]. [opcfoundation](https://reference.opcfoundation.org/search?q=Addin)
- **Interfaces**: newer base releases allow ObjectTypes to declare interfaces (via `HasInterface`) that contribute InstanceDeclarations, which gives a restricted form of multiple inheritance.
- **Finite state machines**: a state machine is modeled as an Object of `FiniteStateMachineType`, with a `CurrentState` Variable whose value is a `LocalizedText`, plus `LastTransition`. Both machine-state building blocks in Machinery are subtypes of the base `FiniteStateMachineType` defined in OPC 10000-16. [opcfoundation](https://reference.opcfoundation.org/search?q=Addin)
- **Facets**: modular conformance units, so a small embedded server can implement only the identification facet while a full machine controller implements state, counters, and monitoring.

---

### OPC UA for Machinery (OPC 40001-1)

#### Purpose

Machinery Part 1 defines **building blocks** that apply across machine types, so that companion specifications for specific machines (injection molding, machine tools, packaging, robots, and so on) share the same approach to identification, discovery, and basic operational data. It covers use cases such as machine identification and nameplate, finding all machines in a server, component identification, finding all identifiable components of a machine, machinery item state, operation mode, operation counters, and lifetime counters. [opcfoundation](https://opcfoundation.org/developer-tools/documents/view/213)

#### Release Status

Release 1.00 appeared in September 2020 and 1.01 in February 2021; a March 2022 release added the machinery item state and operation mode blocks, and a June 2023 release added the operation and lifetime counters. Version 1.04.0, dated 8 May 2025, was the most recent released version found in the registry and adds server facets for monitoring, machinery equipment, and notifications. Later revisions also introduced a "Monitoring" building block for status, health, and related information, a "MachineryEquipment" building block for temporary equipment depending on job order, and a "Notifications" building block for conditions such as prognosis or abnormal states. [OPC 40001-1 Machinery Basic Building Blocks +2](https://jp.opcfoundation.org/developer-tools/documents/view/213)

#### Building Blocks

| Building Block | Use Case | Typical Content |
| --- | --- | --- |
| **Machine Identification** | Nameplate of the machine | Manufacturer, Model, ProductCode, SerialNumber, ProductInstanceUri, YearOfConstruction, software/hardware revision, location (exact set depends on release) |
| **Machines folder** | Discover all machines on a server | A well-known Object under `Objects` that organizes each machine Object |
| **Component Identification** | Nameplate for sub-components (drive, gripper, sensor) | Same style of identification Properties on components |
| **Components** | Discover identifiable components of a machine | Object organizing a machine's component Objects |
| **MachineryItemState** | Coarse run-state for monitoring | State machine with states such as `NotAvailable`, `OutOfService`, `NotExecuting`, `Executing` |
| **MachineryOperationMode** | What the machine is currently being used for | State machine with modes such as `None`, `Processing`, `Setup`, `Maintenance` |
| **Operation Counter** | Preventive maintenance | Cycle counts and operating hours |
| **Lifetime Counter** | Preventive maintenance | Remaining or consumed lifetime for wear parts |
| **Monitoring**, **MachineryEquipment**, **Notifications** | Health reporting, job-dependent equipment, event-style messages | Newer blocks (see release status) |

State and mode names above are those commonly documented for the specification; consult the NodeSet for the exact enumeration of the release in use.

#### Address Space Organization

A dedicated `MachineryBuildingBlocks` folder holds the building block type definitions, such as the item state, operation mode, operation counter, and lifetime counter. Instances follow the pattern below. [opcfoundation](https://reference.opcfoundation.org/search?q=MachineryOperationMode)

```mermaid
flowchart TD
    Objects["Objects (i=85)"] -->|Organizes| Machines["Machines (Machinery ns)"]
    Machines -->|Organizes| M1["MyMachine"]
    M1 -->|HasAddIn / HasComponent| Ident["Identification : MachineIdentificationType"]
    M1 -->|HasComponent| Comps["Components"]
    M1 -->|HasAddIn / HasComponent| IS["MachineryItemState : MachineryItemState_StateMachineType"]
    M1 -->|HasAddIn / HasComponent| OM["MachineryOperationMode : MachineryOperationModeStateMachineType"]
    Comps -->|Organizes| C1["Gripper1 (ComponentIdentification)"]
    Comps -->|Organizes| C2["Drive1 (ComponentIdentification)"]
    IS -->|HasComponent| CS["CurrentState (LocalizedText)"]
    OM -->|HasComponent| CS2["CurrentState (LocalizedText)"]
```

[Version-dependent] The exact BrowseNames and whether `HasAddIn` or `HasComponent` links a building block to the machine depend on the release and on the server's implementation. Clients should locate nodes by BrowsePath and tolerate both.

#### KPI Derivation from State and Mode

The combination of item state and operation mode lets a client compute standardized equipment KPIs without vendor knowledge. An informative annex of the specification shows how combinations of item state, operation mode, and a high-level condition state can be mapped to elements of ISO 22400-2 and to SEMI E10 categories. [opcfoundation](https://reference.opcfoundation.org/search?q=MachineryOperationMode)

A simplified illustration (not the normative ISO 22400 definition [Inference: simplified for teaching]):

$$U = \frac{t_{Executing}}{t_{observed}}$$



$$A = 1 - \frac{t_{OutOfService}}{t_{observed}}$$

where $t_{state}$ is the accumulated time a machine's `MachineryItemState.CurrentState` spent in that state during the observation window $t_{observed}$. To obtain these times, a client subscribes to `CurrentState`, timestamps each change, and integrates durations. Gaps in the subscription (connection loss) must be handled explicitly, for example by using historical access or by marking the interval as unknown.

#### Server Facets (Conformance)

The specification defines facets for machine identification (read-only and writable), component identification (including mandatory and writable variants), machinery state, operation counter, lifetime counter, monitoring, machinery equipment, and notifications. A device declares which facets it supports, and a client or integrator uses that declaration to know what to expect. [opcfoundation](https://reference.opcfoundation.org/Machinery)

---

### OPC UA for Robotics (OPC 40010-1)

#### Purpose and Scope

Part 1 of the Robotics specification describes a motion device system and is meant to cover current and future robotic systems, including industrial robots, mobile robots, several control units, and peripheral devices that do not have their own OPC UA server. It focuses on asset management and condition monitoring, covering configuration and runtime data of a running motion device system and its components such as manipulators, axes, motors, controllers, and software. [opcfoundation](https://opcfoundation.org/developer-tools/specifications-opc-ua-information-models/opc-unified-architecture-for-robotics/)[opcfoundation](https://opcfoundation.org/developer-tools/specifications-opc-ua-information-models/opc-unified-architecture-for-robotics/)

The specification started as a joint effort of the OPC Foundation and the VDMA. An early draft was published as VDMA specification number 40010 in 2018. [processonline](https://processonline.com.au/content/industrial-networks-buses/news/opc-ua-machine-vision-and-robotics-specifications-released-1185216497)

#### Release Status

Release 1.02 of Part 1, published on 8 September 2025, is listed as the current version under the namespace `http://opcfoundation.org/UA/Robotics/`. Release 1.02 corrected figures and references, removed some `IsConnectedTo` references from motor and gear types, added a profile for using Robotics together with Machinery identification, and added remote-operation capabilities through AddIns and state machines for system and task control. [opcfoundation](https://reference.opcfoundation.org/v104/Robotics/docs/)[opcfoundation](https://opcfoundation.org/developer-tools/specifications-opc-ua-information-models/opc-unified-architecture-for-robotics/)

Further parts of the series were announced as planned. A 2020 article described Part 2 as still under deliberation with details not yet public. [Unverified] The current publication status and scope of any later parts should be checked in the OPC Foundation registry before relying on them. [itmedia](https://monoist.itmedia.co.jp/mn/articles/2008/19/news001.html)

#### Core Type Model

The table of contents of Part 1 starts its ObjectType definitions with `MotionDeviceSystemType` and `MotionDeviceType`, and defines additional ReferenceTypes, EventTypes, and DataTypes. The following summary describes the model at an architectural level. Member-level details vary by release. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-40010-1/a-2)

| Type | Role |
| --- | --- |
| `MotionDeviceSystemType` | Top-level container for a complete motion system: its motion devices, controllers, and safety information |
| `MotionDeviceType` | A manipulator or motion device (for example an articulated arm), with axes, power trains, motion profile, and flange/tool information |
| `ControllerType` | The robot controller: identification, power-on and energy information, operating mode, software/components |
| `AxisType` | A single joint axis with position, speed, and related runtime data |
| `MotorType`, `GearType`, `PowerTrainType` | Drive-train components associated with axes |
| `SafetyStateType` | Reported safety status such as emergency stop and protective stop states |
| System/task control types (added for remote operation) | State machines for starting, stopping, and supervising operation remotely |

```mermaid
flowchart TD
    MDS["MotionDeviceSystem : MotionDeviceSystemType"] -->|HasComponent| MD["MotionDevices"]
    MDS -->|HasComponent| CT["Controllers"]
    MDS -->|HasComponent| SS["SafetyStates"]
    MD -->|Organizes| R1["Manipulator1 : MotionDeviceType"]
    R1 -->|HasComponent| Axes["Axes"]
    R1 -->|HasComponent| PT["PowerTrains"]
    Axes -->|Organizes| A1["Axis1 : AxisType"]
    PT -->|Organizes| P1["PowerTrain1 : PowerTrainType"]
    P1 -->|HasComponent| Mot["Motor1 : MotorType"]
    P1 -->|HasComponent| Gear["Gear1 : GearType"]
    P1 -.->|IsConnectedTo| A1
    CT -->|Organizes| C1["Controller1 : ControllerType"]
    R1 -.->|IsDrivenBy / controller association| C1
```

[Version-dependent] The folder names, association reference types, and the way the controller is related to the motion device are release-specific. The figure shows the architectural shape, so verify exact structure against the NodeSet of the release in use.

#### Facets and Conformance

The specification defines a Robotics Base Server Facet, a Robotics MDS Operation Server Facet, a Robotics AM Extended Server Facet, and a Robotics CM Extended Server Facet. [Inference] "MDS" refers to the motion device system, and the AM and CM extended facets correspond to the asset-management and condition-monitoring extensions that the scope description emphasizes. This reading follows from the scope text, but the expansion of the abbreviations should be confirmed in the specification. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-40010-1/a-2)

| Facet | Intended Meaning |
| --- | --- |
| Base Server Facet | Minimum robotics model exposure |
| MDS Operation Server Facet | Adds operation-oriented capabilities (remote operation) |
| AM Extended Server Facet | Extended asset-management data |
| CM Extended Server Facet | Extended condition-monitoring data |

#### Remote Operation

Beyond read-only monitoring, release 1.02 adds state machines for system and task control through the AddIn mechanism. This allows a client to start, stop, or supervise robot tasks through standardized Methods and states instead of vendor-specific interfaces. Any remote-operation capability moves the integration from passive monitoring to **command authority**, so it must be paired with strict authorization, role-based permissions, and a safety assessment (see Design Considerations).

---

### Combining Robotics and Machinery

A robot in a production cell is both a *machine* (it must be discoverable, identifiable, and report its operational state like any machine) and a *robot* (it has axes, a controller, and safety states). The two specifications are designed so that one server can expose both views of the same equipment.

| Concern | Provided by |
| --- | --- |
| "Which machines does this server host?" | Machinery `Machines` folder |
| "Who made it, what is its serial number?" | Machinery identification (and the Robotics profile for using Robotics with Machinery identification) |
| "Is it running or out of service, and in what mode?" | Machinery item state and operation mode |
| "How many cycles, how much wear?" | Machinery operation and lifetime counters |
| "What axes, motors, gears, and controller does it have?" | Robotics type model |
| "Is an emergency stop active?" | Robotics safety state information |

```mermaid
flowchart LR
    subgraph Cell["Robot Cell Server"]
        Machines["Machines folder"] --> RobotM["Robot1 (machine view)"]
        RobotM --> Id["Identification"]
        RobotM --> State["ItemState / OperationMode"]
        RobotM --> MDS["MotionDeviceSystem (robot view)"]
        MDS --> Dev["MotionDevice, Axes, Controller"]
    end
    MES["MES / Condition Monitoring Client"] -->|"browse Machines, subscribe to state"| Cell
    Analytics["Edge / Cloud Analytics"] -->|"asset and wear data"| Cell
```

#### System Architecture Pattern

In a multi-vendor cell, the typical architecture places an **aggregating server** (or gateway) in front of the individual controllers.

1. Each controller or PLC exposes its own OPC UA server, or a gateway wraps a proprietary interface.
2. The aggregating server imports the Machinery and Robotics NodeSets and **normalizes** vendor-specific data into those types.
3. Upper-level clients (MES, SCADA, analytics) see one `Machines` folder with uniform structure.
4. Security is enforced at the aggregation boundary and at each downstream connection.

---

### Practical Examples

#### Example: Loading Companion NodeSets into a Server (Python, asyncua)

```python
import asyncio
from asyncua import Server

async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/cell/")

    # Load NodeSets in dependency order (base/foundation models first).
    # File names follow the common Opc.Ua.<Name>.NodeSet2.xml convention;
    # the exact set of required dependencies depends on the model versions.
    await server.import_xml("Opc.Ua.Di.NodeSet2.xml")
    await server.import_xml("Opc.Ua.Machinery.NodeSet2.xml")
    await server.import_xml("Opc.Ua.Robotics.NodeSet2.xml")

    # Namespace indices are assigned at import time: always resolve by URI
    machinery_idx = await server.get_namespace_index(
        "http://opcfoundation.org/UA/Machinery/")
    robotics_idx = await server.get_namespace_index(
        "http://opcfoundation.org/UA/Robotics/")
    print("Machinery ns index:", machinery_idx, "Robotics ns index:", robotics_idx)

    async with server:
        await asyncio.sleep(3600)

asyncio.run(main())
```

**Notes**: Loading a NodeSet only defines *types*. A conforming server must also create **instances** (a machine Object with identification, state, and so on) and bind their Variables to live controller data. Library behavior and API details may vary by version.

#### Example: Generic Client Discovering Machines

```python
import asyncio
from asyncua import Client

MACHINERY_URI = "http://opcfoundation.org/UA/Machinery/"

async def main():
    async with Client("opc.tcp://localhost:4840/cell/") as client:
        m_idx = await client.get_namespace_index(MACHINERY_URI)

        # Well-known entry point for all machines
        machines = await client.nodes.objects.get_child([f"{m_idx}:Machines"])

        for machine in await machines.get_children():
            name = await machine.read_browse_name()
            print("Machine:", name.Name, machine.nodeid)

            # Read identification Properties, if the server exposes them
            try:
                ident = await machine.get_child([f"{m_idx}:Identification"])
                for prop in await ident.get_properties():
                    pn = await prop.read_browse_name()
                    print("   ", pn.Name, "=", await prop.read_value())
            except Exception as exc:
                print("   no Identification object:", exc)

            # Read current machine state, if the state building block is present
            try:
                state = await machine.get_child(
                    [f"{m_idx}:MachineryItemState", "0:CurrentState"])
                print("    ItemState:", (await state.read_value()).Text)
            except Exception:
                print("    no MachineryItemState exposed")

asyncio.run(main())
```

**Output** (illustrative; values and structure depend on the server)

```plaintext
Machine: Robot1 ns=3;i=5001
    Manufacturer = Example Robotics GmbH
    SerialNumber = R1-000123
    ProductInstanceUri = urn:example:robots:R1-000123
    ItemState: Executing
```

#### Example: Subscribing to State for KPI Calculation

```python
import asyncio, time
from asyncua import Client

class StateHandler:
    def __init__(self):
        self.durations = {}
        self.current = None
        self.since = None

    def datachange_notification(self, node, val, data):
        now = time.monotonic()
        if self.current is not None:
            self.durations[self.current] = (
                self.durations.get(self.current, 0.0) + now - self.since)
        self.current, self.since = val.Text, now

async def main():
    handler = StateHandler()
    async with Client("opc.tcp://localhost:4840/cell/") as client:
        m_idx = await client.get_namespace_index(
            "http://opcfoundation.org/UA/Machinery/")
        machines = await client.nodes.objects.get_child([f"{m_idx}:Machines"])
        machine = (await machines.get_children())[0]
        cs = await machine.get_child(
            [f"{m_idx}:MachineryItemState", "0:CurrentState"])

        sub = await client.create_subscription(500, handler)
        await sub.subscribe_data_change(cs)
        await asyncio.sleep(600)
        print(handler.durations)

asyncio.run(main())
```

This uses the server's reported value changes. The client's clock measures durations, so a production implementation should prefer the **source timestamp** of each `DataValue` to avoid skew caused by network delay.

#### Example: Instance Fragment in NodeSet2 Style

```xml
<UAObject NodeId="ns=1;i=5001" BrowseName="1:Robot1" ParentNodeId="ns=1;i=5000">
  <DisplayName>Robot1</DisplayName>
  <References>
    <!-- Typed by a vendor subtype of a standard type; ns indices map via NamespaceUris -->
    <Reference ReferenceType="HasTypeDefinition">ns=1;i=1001</Reference>
    <!-- Registered in the Machinery Machines folder -->
    <Reference ReferenceType="Organizes" IsForward="false">ns=1;i=5000</Reference>
  </References>
</UAObject>
```

The `NamespaceUris` table in the same file maps the file-local index `1` (and others) to full URIs. A loader remaps them to the runtime namespace table.

---

### Design Considerations

**Key Points**

- **Start from the building blocks.** Implement Machinery identification and the `Machines` entry point first. Even a minimal server then becomes discoverable by generic clients. Add state, counters, and robotics-specific data in stages according to the facets claimed.
- **Subtype, do not fork.** Vendor extensions should be **subtypes** of standard types in a vendor namespace, so standard clients still recognize the Object through its supertype.
- **Separate view from data source.** The Address Space is a *view* of the equipment. Keep a mapping layer between controller internals (tags, fieldbus objects, proprietary APIs) and the OPC UA model, so the model survives controller replacement.
- **Resolve by URI and BrowsePath.** Clients should use `TranslateBrowsePathsToNodeIds` with NamespaceUri-qualified BrowseNames, never fixed NodeIds.
- **Use subscriptions for state and counters.** Poll only slowly-changing identification data, and use deadband filters for continuous values such as axis positions.
- **Real-time limits.** The client/server model is not a hard-real-time channel. Cyclic motion control stays on the controller's real-time network, and OPC UA exposes supervisory, asset, and condition data. For deterministic cyclic exchange, PubSub over Ethernet or TSN is the intended mechanism [behavior and achievable cycle times depend on the implementation].
- **Safety boundary.** Safety state information that is *reported* through OPC UA is informational. Safety functions themselves (emergency stop, protective stop) must not depend on the OPC UA connection. Any remote start/stop or task-control capability requires a documented risk assessment and authorization design.
- **Security by default.** Use signed and encrypted channels, trusted certificates, user authentication, and role-based permissions. Restrict write and Method-call rights on control-related nodes more tightly than read rights.
- **Version management.** Record the model versions (Machinery and Robotics) a server implements, and test clients against older and newer versions, because type members, facets, and enumeration values evolve.

**Common pitfalls**

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Hard-coded NamespaceIndex or NodeId | Breaks after restart or on another server | Resolve via NamespaceUri and BrowsePath |
| Loading NodeSets in wrong order | Import errors for unresolved types | Load dependencies first |
| Exposing only a flat tag list | No semantic interoperability | Instantiate the standard types |
| Claiming a facet without implementing all mandatory members | Conformance and client failures | Validate with the conformance tooling for the facet |
| Treating `CurrentState` text as a stable key | Localization or label changes break logic | Compare by the state's NodeId or number, not display text |
| Allowing remote task control without authorization design | Operational and safety risk | Role-based permissions and risk assessment |
| Modeling a robot only as Robotics or only as Machinery | Reduced discoverability or reduced detail | Expose both views and link them as the specifications describe |

#### Verification and Testing

- Validate that the NodeSet imports cleanly and that instances reference the correct types.
- Use a generic OPC UA client or browser to confirm that a client with no vendor knowledge can find the `Machines` folder, read identification, and see state.
- Use the OPC Foundation's compliance tooling and the facet/profile definitions for formal conformance claims [tool availability and scope vary by membership and release].

---

### Conclusion

Companion specifications turn OPC UA from a generic data-access mechanism into a **semantic interoperability layer**. The Machinery specification supplies cross-domain building blocks (identification, discovery, state, operation mode, counters, monitoring) that let any client treat heterogeneous equipment uniformly. The Robotics specification adds a robot-specific model of motion device systems, axes, drive trains, controllers, and safety information, with optional remote-operation capabilities. Used together through the AddIn and facet mechanisms, they allow a robot to appear in the Address Space as both a discoverable machine and a richly described robotic system, which reduces integration effort in multi-vendor cells and supports monitoring, maintenance, and analytics use cases.

---

**Related Topics**

- OPC UA Devices (DI) Model and Nameplate Interfaces
- OPC UA State Machines and Finite State Machine Types
- OPC UA Information Modeling and NodeSet2 Authoring
- AddIn Pattern and Interfaces in OPC UA Modeling
- OPC UA for Machine Vision and Skill-Based Control Models
- Machinery Job Management and Result Transfer Models
- Companion Specifications for Machine Tools, Packaging (PackML), and Plastics Machinery
- OPC UA Profiles, Facets, and Conformance Testing
- Role-Based Access Control and Security for Remote Operation
- Aggregating Servers, Gateways, and Edge-to-Cloud Architectures
- OPC UA PubSub for Cyclic Data Exchange