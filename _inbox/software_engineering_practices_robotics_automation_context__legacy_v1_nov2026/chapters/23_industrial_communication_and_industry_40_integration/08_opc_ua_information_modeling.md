## OPC UA Information Modeling


### Overview and Purpose

OPC UA (Open Platform Communications Unified Architecture, IEC 62541) is a platform-independent, service-oriented architecture for industrial data exchange. Its distinguishing feature is not the transport but the **Address Space**: a server publishes a typed, browsable graph of **Nodes** connected by **References**, so a client can discover what a machine contains, what each value means, and which operations are available, without prior hard-coded knowledge of register layouts.

**Information modeling** is the discipline of designing that graph: defining reusable types, naming and structuring instances, attaching semantics (units, ranges, engineering meaning), and packaging the result as a **namespace** that other systems can import. Refresher on **Modbus-style register maps**: a flat table of numbered 16-bit words whose meaning lives only in a separate manual. OPC UA replaces that with self-describing structure.

| Concern | Register-map approach | OPC UA information model |
| --- | --- | --- |
| Meaning of a value | External document | Node attributes, types, `EngineeringUnits`, `EURange` |
| Structure | Implicit by address | Explicit hierarchy via References |
| Reuse | Copy and paste | ObjectTypes, subtyping, companion specifications |
| Discovery | None | Browse, Read of attributes, TranslateBrowsePathsToNodeIds |
| Extensibility | Vendor-specific | Namespaces, new types, new reference types |

**Key Points**

- Everything in the Address Space is a **Node**. Every node has a **NodeId**, a **NodeClass**, a **BrowseName**, and a **DisplayName**.
- There are **eight NodeClasses**: Object, Variable, Method, View, ObjectType, VariableType, ReferenceType, DataType.
- Nodes are connected by **typed, directed References**. The most important are `Organizes`, `HasComponent`, `HasProperty`, `HasTypeDefinition`, and `HasSubtype`.
- **Types** define the shape and **instances** realize it. A client that understands a type understands every instance of it.
- Industry knowledge is packaged as **Companion Specifications** (for example OPC UA for Devices, Machinery, Robotics, PackML) that define standard types in their own namespaces.
- Information modeling and the **security model** are independent. A well-modeled address space still needs authentication, authorization, and encryption configured separately.

### Architecture Context

OPC UA defines a client/server model and a publish/subscribe model. The information model is the same for both. Servers expose the Address Space through services such as Browse, Read, Write, Call, and CreateMonitoredItems.

```mermaid
flowchart TB
    subgraph SRV["OPC UA Server"]
        AS["Address Space: Nodes and References"]
        TYPES["Type system: ObjectTypes, VariableTypes, DataTypes, ReferenceTypes"]
        INST["Instances: Objects, Variables, Methods"]
        NS["Namespace table: URI to index mapping"]
    end
    subgraph CLI["OPC UA Client"]
        BROWSE["Browse and discover"]
        READ["Read, Write, Call"]
        SUB["Subscriptions and MonitoredItems"]
    end
    COMP["Companion specification NodeSet2.xml"] --> TYPES
    TYPES --> INST
    INST --> AS
    NS --> AS
    BROWSE --> AS
    READ --> AS
    SUB --> AS
```

### Nodes, NodeIds, and Namespaces

**NodeId** uniquely identifies a node in a server and has two parts: a **namespace index** (a number local to the server) and an **identifier**.

| Identifier type | Notation example | Typical use |
| --- | --- | --- |
| Numeric | `ns=2;i=1001` | Compact, used by standard nodes (`ns=0;i=2253` is the `Server` object) |
| String | `ns=2;s=Robot1.Axis1.Position` | Human-readable, stable across restarts |
| GUID | `ns=2;g=09087e75-8e5e-499b-954f-f2a9603db28a` | Globally unique, generated |
| Opaque (ByteString) | `ns=2;b=...` | Vendor-specific |

**Namespaces**

- Namespace **0** is the OPC Foundation base namespace and contains the standard types (`BaseObjectType`, `Int32`, `HasComponent`, and so on). Namespace **1** is conventionally the server's own application URI.
- Each namespace is identified by a globally unique **URI** (for example `http://opcfoundation.org/UA/Robotics/`). The numeric namespace index is **server-local and can differ between servers or between restarts**. A client must therefore map by URI through the server's `NamespaceArray` (`ns=0;i=2255`) rather than hard-coding indexes.
- `ExpandedNodeId` carries the namespace URI instead of the index, so it is safe to exchange between systems.
- **BrowseName** is a `QualifiedName` (namespace index plus text) and is the stable programmatic identifier of a node within a model. **DisplayName** is a `LocalizedText` intended for humans and can be translated.

**Design rule:** use string NodeIds derived from the object path for instances that must be stable and recognizable. Use numeric NodeIds for types defined in a NodeSet file so tools can generate them.

### The Eight NodeClasses

| NodeClass | Purpose | Key attributes (beyond the common ones) |
| --- | --- | --- |
| Object | Represents a physical or logical entity (a robot, an axis, a controller) | `EventNotifier` |
| Variable | Holds a value | `Value`, `DataType`, `ValueRank`, `ArrayDimensions`, `AccessLevel`, `UserAccessLevel`, `MinimumSamplingInterval`, `Historizing` |
| Method | A callable function with input and output arguments | `Executable`, `UserExecutable` |
| View | A subset of the Address Space for a purpose | `ContainsNoLoops` |
| ObjectType | Template for Objects | `IsAbstract` |
| VariableType | Template for Variables | `Value`, `DataType`, `IsAbstract` |
| ReferenceType | Defines a kind of relationship | `Symmetric`, `InverseName`, `IsAbstract` |
| DataType | Defines the structure of values | `IsAbstract`, `DataTypeDefinition` |

**Common attributes** on all nodes: `NodeId`, `NodeClass`, `BrowseName`, `DisplayName`, and optionally `Description`, `WriteMask`, `UserWriteMask`.

**AccessLevel** is a bit mask: bit 0 `CurrentRead`, bit 1 `CurrentWrite`, bit 2 `HistoryRead`, bit 3 `HistoryWrite`. A read-only value has `AccessLevel = 1`, read/write has `3`. `UserAccessLevel` is the effective level for the connected user and can be lower.

### References

A Reference is a triple: `(SourceNode, ReferenceType, TargetNode)`. It is stored with the source node and is directional, though many types are browsable in both directions through the inverse name.

```mermaid
flowchart TB
    REF["References (abstract)"] --> HIER["HierarchicalReferences"]
    REF --> NONH["NonHierarchicalReferences"]
    HIER --> ORG["Organizes"]
    HIER --> HASCHILD["HasChild"]
    HIER --> HASEVSRC["HasEventSource"]
    HASCHILD --> AGG["Aggregates"]
    HASCHILD --> HASSUB["HasSubtype"]
    AGG --> HASCOMP["HasComponent"]
    AGG --> HASPROP["HasProperty"]
    NONH --> HASTYPE["HasTypeDefinition"]
    NONH --> HASMOD["HasModellingRule"]
    NONH --> GENERATES["GeneratesEvent"]
    NONH --> HASENC["HasEncoding"]
```

| ReferenceType | Meaning | Typical source to target |
| --- | --- | --- |
| `Organizes` | Folder-style grouping, no ownership | Folder to any node |
| `HasComponent` | The target is a part of the source (an Object, Variable, or Method) | Object to sub-Object, Variable, or Method |
| `HasProperty` | The target is a Property (a descriptive, non-structural Variable) | Any node to Property |
| `HasTypeDefinition` | Links an instance to its type | Object to ObjectType, Variable to VariableType |
| `HasSubtype` | Type inheritance | Subtype to supertype (browsed forward from the supertype) |
| `HasModellingRule` | Marks a type member as Mandatory, Optional, etc. | Type member to ModellingRule |
| `HasEncoding` | Links a DataType to its encodings | DataType to encoding Object |
| `GeneratesEvent` | An ObjectType or Method can generate an EventType | Type to EventType |

**Properties versus component Variables**

A **Property** (`HasProperty`) is a Variable of type `PropertyType` that characterizes its parent (for example `EURange`, `EngineeringUnits`, `Manufacturer`). Properties cannot themselves have Properties. A **DataVariable** (`HasComponent`) is a value that is part of the parent and can have its own Properties (so a measurement can carry its own unit and range). Use a Property for static descriptive facts and a DataVariable for live process values.

**Custom ReferenceTypes** can express domain relationships (such as `Controls` or `IsMountedOn`). Define them as subtypes of an appropriate standard type so generic clients can still traverse them. [Inference] Keep custom reference types rare, because generic tools handle standard hierarchical references best.

### Types, Instances, and Inheritance

An **ObjectType** declares the members (child Objects, Variables, Methods) that every instance has. An **instance** is created from the type, and each member of the instance corresponds to a member declared in the type, linked through the same `BrowseName`.

**Type hierarchy rules**

- All ObjectTypes derive from `BaseObjectType` (`ns=0;i=58`). All VariableTypes derive from `BaseVariableType` (`ns=0;i=62`), usually through `BaseDataVariableType` (`i=63`) or `PropertyType` (`i=68`).
- A subtype **inherits** all members of its supertype and can add members or refine existing ones (for example narrowing a data type or adding a Property to an inherited variable).
- A subtype **cannot remove** inherited members, and a refined member must stay compatible with the original (a client written against the supertype must work with the subtype).
- **Abstract** types (`IsAbstract = true`) cannot be instantiated directly and exist only to be subtyped.
- Subtyping is single inheritance. Multiple capabilities are expressed through composition, and the model can use **interfaces and AddIns** (introduced in specification Part 3 and used by recent companion specifications) to share behavior across unrelated types.

```mermaid
classDiagram
    class BaseObjectType
    class FolderType
    class DeviceType {
        +Manufacturer
        +Model
        +SerialNumber
        +DeviceHealth
    }
    class MotionDeviceType {
        +MotionDeviceCategory
        +AxisCount
    }
    class AxisType {
        +ActualPosition
        +TargetPosition
        +EnableMethod()
    }
    BaseObjectType <|-- FolderType
    BaseObjectType <|-- DeviceType
    DeviceType <|-- MotionDeviceType
    MotionDeviceType *-- AxisType : HasComponent
```

#### Modelling Rules

Every member declared in a type carries a **ModellingRule** that controls what instances must do.

| ModellingRule | Meaning |
| --- | --- |
| `Mandatory` | Every instance must contain this member |
| `Optional` | An instance may contain this member |
| `MandatoryPlaceholder` | Instances contain one or more members matching the pattern (name varies) |
| `OptionalPlaceholder` | Instances may contain zero or more members matching the pattern |
| `ExposesItsArray` | Used for array-valued members that expose each element |

Use `Mandatory` for anything a client must be able to rely on. Make members `Optional` for features not every device supports, and document how a client detects absence (browse for the member). Placeholders model variable-length collections such as a list of axes or tools.

### Designing Variables and VariableTypes

A well-modeled Variable fully describes its value. For analog values, the standard `AnalogItemType` (a subtype of `DataItemType`) adds the Properties below.

| Property | Type | Meaning |
| --- | --- | --- |
| `EURange` | `Range` (Low, High) | Normal operating range in engineering units |
| `EngineeringUnits` | `EUInformation` | Unit, including UNECE unit code, display name, and description |
| `InstrumentRange` | `Range` | Physical range the instrument can measure |
| `Definition` | String | Vendor-specific definition (on `DataItemType`) |
| `ValuePrecision` | Double | Display precision (on `DataItemType`) |

`EngineeringUnits` uses the **UNECE Recommendation 20** unit codes (for example `MTR` for metre, `DD` for degree of angle, `C26` for millisecond), so units are machine-interpretable. The `DataItemType` family also includes `TwoStateDiscreteType` (a boolean with `TrueState` and `FalseState` texts), `MultiStateDiscreteType` (an integer with `EnumStrings`), and `MultiStateValueDiscreteType` (an integer with `EnumValues`).

**Variable quality and timestamps**

Every value is delivered as a `DataValue`:

| Field | Meaning |
| --- | --- |
| `Value` | The variant holding the actual data |
| `StatusCode` | Quality: `Good`, `Uncertain`, or `Bad`, with detailed sub-codes |
| `SourceTimestamp` | Time the value was produced at the source (device or controller) |
| `ServerTimestamp` | Time the server obtained or updated the value |

Consumers must evaluate the `StatusCode`. A value with a `Bad` status must not be used in control or analytics without handling. Design servers to set meaningful sources timestamps from the device when available instead of stamping at read time.

**ValueRank and ArrayDimensions**

| ValueRank | Meaning |
| --- | --- |
| `-3` | Scalar or one-dimensional array |
| `-2` | Any (scalar or array of any dimension) |
| `-1` | Scalar |
| `0` | One or more dimensions |
| `1` | Exactly one dimension (array) |
| `n > 1` | Exactly n dimensions |

### Data Types

**Built-in types:** Boolean, SByte, Byte, Int16, UInt16, Int32, UInt32, Int64, UInt64, Float, Double, String, DateTime, Guid, ByteString, XmlElement, NodeId, ExpandedNodeId, StatusCode, QualifiedName, LocalizedText, ExtensionObject, DataValue, Variant, DiagnosticInfo.

**Custom data types**

| Kind | Description | Use |
| --- | --- | --- |
| Enumeration | Named integer values (`EnumStrings` or `EnumValues`) | States, modes, categories |
| Structure | Record with typed fields, can be nested and subtyped | Poses, tool data, recipes |
| Structure with optional fields | Fields that may be absent, signaled by a bit mask | Sparse configuration records |
| Union | One of several alternative fields at a time | Alternative representations |
| OptionSet | Bit field with named bits | Capability flags, status bits |

Structures travel as **ExtensionObjects**: the value carries an encoding identifier so the receiver can find the matching `DataTypeDefinition`. A client that does not know a custom structure cannot decode it unless it reads the `DataTypeDefinition` attribute from the server (supported by modern SDKs) or loads the NodeSet.

**Design rules for data types**

- Prefer **simple Variables and Properties** for data that clients often read individually. Use structures when fields must be read or written **atomically** (for example the X, Y, Z, A, B, C of a pose that must be consistent).
- Avoid very large structures in frequently monitored values, because every change sends the whole structure.
- Define **enumerations** instead of magic integers, and give each value a stable number that is never reused.
- Mark types that should not be instantiated directly as abstract, and place related structures under a common abstract supertype to ease generic handling.

### Methods and Events

**Methods**

A Method node is owned by an Object (`HasComponent`) and has two optional Properties: `InputArguments` and `OutputArguments` (arrays of `Argument` with name, data type, value rank, description). Clients invoke it using the `Call` service.

- Use methods for **actions with side effects or a defined result** (start a program, acknowledge an alarm, move to a pose), not for simple value writes.
- Return an informative `StatusCode` and, where needed, an output argument that contains a structured result.
- Methods are **synchronous from the call's point of view**. For long-running work, accept the call quickly, then expose progress through variables or events. The **Programs** model and the **State Machine** pattern are standard ways to represent a long-running operation.
- Check authorization in the method implementation, because the `UserExecutable` attribute is the effective permission for the session.

**Events**

Events are transient notifications defined by **EventTypes** (subtypes of `BaseEventType`). A client creates a MonitoredItem on an Object's `EventNotifier` with an event filter that selects fields and conditions.

| BaseEventType field | Meaning |
| --- | --- |
| `EventId` | Unique identifier |
| `EventType` | NodeId of the event type |
| `SourceNode`, `SourceName` | Origin of the event |
| `Time` | When the event occurred |
| `ReceiveTime` | When the server received it |
| `Message` | Localized description |
| `Severity` | 1 to 1000 (higher is more severe) |

**Alarms and Conditions:** `ConditionType` and its subtypes (`AlarmConditionType`, `LimitAlarmType`, `DiscreteAlarmType`) model **stateful** conditions with `Retain`, `EnabledState`, `ActiveState`, `AckedState`, and `ConfirmedState`. Unlike a plain event, a condition persists until acknowledged and cleared, and clients can use `ConditionRefresh` to obtain the current set after a (re)connection.

### State Machines

OPC UA models finite state machines with `StateMachineType` and `FiniteStateMachineType`. The current state is exposed through a `CurrentState` variable (type `StateVariableType`) whose value is a `LocalizedText` and whose `Id` Property holds a stable NodeId. States and transitions are Objects in the type definition (`StateType`, `TransitionType`), and transitions can trigger events (`TransitionEventType`).

Use a state machine for **operating modes** (stopped, running, error), **robot program states**, and **drive power states**. A mode value that is a free-text string forces clients to parse text, while a state machine gives them typed, browsable states and a defined transition set.

### Companion Specifications and the Robotics Context

A **Companion Specification** is a standardized information model for a domain, published as a Part of the OPC UA ecosystem and distributed with a **NodeSet2.xml** file. Using standard types makes data interoperable across vendors, so one client can read different brands of equipment.

| Specification | Namespace focus |
| --- | --- |
| OPC UA for Devices (DI) | Base for all devices: `DeviceType`, identification (`IVendorNameplateType`, `ITagNameplateType`), `TopologyElementType`, parameter sets, `ComponentType`, and firmware update objects |
| OPC UA for Machinery | Machine identification, building blocks, machine state, and the stack-light pattern |
| OPC UA for Robotics | `MotionDeviceSystemType`, `MotionDeviceType`, `ControllerType`, `AxisType`, `PowerTrainType`, `SafetyStateType`, and related types for industrial robots |
| OPC UA for PackML | PackML state model for packaging machines |
| OPC UA for Machine Tools | Machine tools, jobs, and production data |
| OPC UA for IO-Link / AutoID / Weihenstephan and others | Domain-specific devices and standardized content |
| OPC UA for IEC 61131-3 / PLCopen | PLC programs and variables |

[Unverified] Exact type names, versions, and module layouts change between releases of each specification. Check the current NodeSet and specification text before relying on a name.

**Typical structure of a robotics model** (simplified)

```mermaid
flowchart TB
    ROOT["Objects folder"] --> MDS["MotionDeviceSystem: CellRobot1 (MotionDeviceSystemType)"]
    MDS --> MD["MotionDevices"]
    MDS --> CTRL["Controllers"]
    MDS --> SAFE["SafetyStates"]
    MD --> R1["Robot1 (MotionDeviceType)"]
    R1 --> PT["PowerTrains"]
    R1 --> AX["Axes"]
    R1 --> ID["Identification: Manufacturer, Model, SerialNumber"]
    AX --> A1["Axis1 (AxisType)"]
    A1 --> POS["ActualPosition (AnalogItemType, degrees)"]
    CTRL --> C1["Controller1 (ControllerType)"]
    C1 --> MODE["OperationalMode (state machine)"]
```

**Combining standard and custom content**

1. **Reuse first:** instantiate the standard types where they fit. Use the standard identification interfaces so asset systems can find vendor, model, and serial number the same way for every device.
2. **Extend by subtyping:** create a vendor ObjectType in your own namespace that derives from the standard type and adds vendor-specific members. Generic clients still recognize the standard part.
3. **Keep vendor content separate:** your own namespace URI should be stable, globally unique, and versioned (`http://example.com/UA/MyRobotCell/`). Publish a `NamespaceVersion` and `NamespacePublicationDate` through the `NamespaceMetadata` object.
4. **Do not copy standard types** into your namespace. Copies break interoperability because clients identify types by NodeId.

### NodeSet Files and UANodeSet XML

Models are exchanged as **UANodeSet XML** files, called NodeSet2.xml. They list the node definitions, references, and the namespace URIs they use, and tools generate server code from them and import them into servers.

```xml
<?xml version="1.0" encoding="utf-8"?>
<UANodeSet xmlns="http://opcfoundation.org/UA/2011/03/UANodeSet.xsd"
           xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
  <NamespaceUris>
    <Uri>http://example.com/UA/GripperCell/</Uri>
  </NamespaceUris>
  <Models>
    <Model ModelUri="http://example.com/UA/GripperCell/" Version="1.0.0"
           PublicationDate="2025-01-15T00:00:00Z">
      <RequiredModel ModelUri="http://opcfoundation.org/UA/" Version="1.05.03"
                     PublicationDate="2023-12-15T00:00:00Z"/>
    </Model>
  </Models>
  <Aliases>
    <Alias Alias="Boolean">i=1</Alias>
    <Alias Alias="Double">i=11</Alias>
    <Alias Alias="HasComponent">i=47</Alias>
    <Alias Alias="HasProperty">i=46</Alias>
    <Alias Alias="HasSubtype">i=45</Alias>
    <Alias Alias="HasTypeDefinition">i=40</Alias>
  </Aliases>

  <UAObjectType NodeId="ns=1;i=1000" BrowseName="1:GripperType">
    <DisplayName>GripperType</DisplayName>
    <References>
      <Reference ReferenceType="HasSubtype" IsForward="false">i=58</Reference>
      <Reference ReferenceType="HasComponent">ns=1;i=6001</Reference>
      <Reference ReferenceType="HasComponent">ns=1;i=7001</Reference>
    </References>
  </UAObjectType>

  <UAVariable NodeId="ns=1;i=6001" BrowseName="1:GripForce" ParentNodeId="ns=1;i=1000"
              DataType="Double" AccessLevel="3">
    <DisplayName>GripForce</DisplayName>
    <References>
      <Reference ReferenceType="HasTypeDefinition">i=2368</Reference>
      <Reference ReferenceType="HasModellingRule">i=78</Reference>
      <Reference ReferenceType="HasComponent" IsForward="false">ns=1;i=1000</Reference>
    </References>
  </UAVariable>

  <UAMethod NodeId="ns=1;i=7001" BrowseName="1:Close" ParentNodeId="ns=1;i=1000">
    <DisplayName>Close</DisplayName>
    <References>
      <Reference ReferenceType="HasModellingRule">i=78</Reference>
      <Reference ReferenceType="HasComponent" IsForward="false">ns=1;i=1000</Reference>
    </References>
  </UAMethod>
</UANodeSet>
```

In the NodeSet file, namespace indexes are **local to the file**: `ns=1` refers to the first URI in `NamespaceUris`. A server remaps them when it loads the file. `i=2368` is `TwoStateDiscreteType`'s sibling area of standard types, and it is shown only as an illustration of a `HasTypeDefinition` target. [Unverified] Confirm the correct standard NodeIds (for example `i=63` for `BaseDataVariableType`, `i=2368` for `AnalogItemType` in recent base models, and `i=78` for `Mandatory`) in the base NodeSet of the version in use before generating production models.

**Version and compatibility**

- Give every model a `Version` and `PublicationDate`, and list required models with the versions they were built against.
- Treat the **BrowseName and NodeId of released types as a public API**. Adding optional members is generally backward compatible. Removing members, changing a data type incompatibly, or reusing a NodeId is not.
- When a breaking change is needed, create a new type or a new namespace version, and let old and new coexist during migration.

### Modeling Process and Design Guidelines

1. **Collect requirements:** which consumers need what data (control, HMI, MES, analytics), at what rate, and with what semantics.
2. **Check for existing models:** search for a companion specification that already covers the device class. Reuse its types and identification interfaces.
3. **Identify entities and relationships:** list the real-world things (robot, axis, tool, gripper, program) and how they relate (composition, reference, topology).
4. **Define types before instances:** create ObjectTypes with members, modelling rules, and data types. Build instances from them.
5. **Choose structure:** Objects for entities, DataVariables for live values, Properties for static metadata, Methods for actions, Events and Conditions for notifications.
6. **Add semantics:** units, ranges, enumerations, descriptions, and identification data.
7. **Define access and security needs:** read versus write permissions, roles, and method execution rights.
8. **Generate and validate:** produce the NodeSet, load it in a server, browse it with a generic client, and run conformance checks.
9. **Version and document:** publish the NodeSet and a short specification of the model.

**Naming and structure guidelines**

| Guideline | Rationale |
| --- | --- |
| Use PascalCase BrowseNames without spaces | Stable, tool-friendly identifiers |
| Keep `DisplayName` translatable and `BrowseName` fixed | Clients bind to BrowseName, users read DisplayName |
| Keep hierarchies shallow (about 4 to 6 levels) | Easier browsing and path-based access |
| Group collections under a folder or a `HasComponent` collection object | Clear place for placeholders and optional entries |
| Provide a Description on every public node | Self-documenting address space |
| One concept per Variable | Avoid packed strings and bit-packed integers (use OptionSet or enumerations) |
| Expose units on every analog measurement | Enables correct scaling and unit conversion downstream |
| Do not mirror raw PLC tag lists | Model entities, not memory addresses |

### Implementation Examples

**Create a typed model programmatically with `asyncua` (Python)**

This example builds a `GripperType`, instantiates it, and exposes a method. It uses the `asyncua` library. API details vary by library version.

```python
import asyncio
from asyncua import Server, ua


async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/gripper/")
    server.set_server_name("Gripper Cell")

    uri = "http://example.com/UA/GripperCell/"
    idx = await server.register_namespace(uri)

    # --- Type definition ---
    gripper_type = await server.nodes.base_object_type.add_object_type(idx, "GripperType")

    force = await gripper_type.add_variable(idx, "GripForce", 0.0, datatype=ua.NodeId(ua.ObjectIds.Double))
    await force.set_modelling_rule(True)           # Mandatory
    await force.set_writable()
    await force.add_property(idx, "EngineeringUnits", "N")

    state = await gripper_type.add_variable(idx, "IsClosed", False)
    await state.set_modelling_rule(True)

    temperature = await gripper_type.add_variable(idx, "Temperature", 20.0)
    await temperature.set_modelling_rule(False)    # Optional

    # --- Method on the type ---
    async def close_cb(parent, force_target):
        await server.get_node(parent).get_child([f"{idx}:IsClosed"]).write_value(True)
        return [ua.Variant(True, ua.VariantType.Boolean)]

    close_method = await gripper_type.add_method(
        idx, "Close", close_cb,
        [ua.VariantType.Double], [ua.VariantType.Boolean])
    await close_method.set_modelling_rule(True)

    # --- Instance ---
    gripper = await server.nodes.objects.add_object(idx, "Gripper1", objecttype=gripper_type)

    async with server:
        print("Server running, namespace index:", idx)
        while True:
            await asyncio.sleep(1)


if __name__ == "__main__":
    asyncio.run(main())
```

[Unverified] In some `asyncua` versions, `add_method` registers the callback with the instance rather than the type, and callback parameter conventions (for example the argument order and whether the first parameter is a `NodeId`) differ between releases. Check the installed version's documentation and test method invocation against a generic client.

**Browse, read, and call from a client**

```python
import asyncio
from asyncua import Client


async def main():
    async with Client("opc.tcp://localhost:4840/gripper/") as client:
        idx = await client.get_namespace_index("http://example.com/UA/GripperCell/")

        # Locate by browse path, which is independent of NodeId numbering
        gripper = await client.nodes.objects.get_child([f"{idx}:Gripper1"])
        force = await gripper.get_child([f"{idx}:GripForce"])

        dv = await force.read_data_value()
        print("Force:", dv.Value.Value, dv.StatusCode, dv.SourceTimestamp)

        result = await gripper.call_method(f"{idx}:Close", 12.5)
        print("Close result:", result)

        # Walk the structure
        async def walk(node, depth=0, max_depth=3):
            if depth > max_depth:
                return
            bn = await node.read_browse_name()
            nc = await node.read_node_class()
            print("  " * depth + f"{bn.to_string()} [{nc.name}]")
            for child in await node.get_children():
                await walk(child, depth + 1, max_depth)

        await walk(gripper)


asyncio.run(main())
```

**Output** (illustrative)



```
Force: 0.0 StatusCode(Good) 2026-10-04 08:15:22.314000
Close result: True
2:Gripper1 [Object]
  2:GripForce [Variable]
  2:IsClosed [Variable]
  2:Close [Method]
```

**Subscribing to value changes**

```python
import asyncio
from asyncua import Client


class Handler:
    def datachange_notification(self, node, val, data):
        print("Change:", node, val, data.monitored_item.Value.StatusCode)


async def main():
    async with Client("opc.tcp://localhost:4840/gripper/") as client:
        idx = await client.get_namespace_index("http://example.com/UA/GripperCell/")
        force = await client.nodes.objects.get_child([f"{idx}:Gripper1", f"{idx}:GripForce"])
        sub = await client.create_subscription(500, Handler())   # publishing interval, ms
        await sub.subscribe_data_change(force)
        await asyncio.sleep(10)


asyncio.run(main())
```

### Subscriptions, Sampling, and Performance

Refresher on the **subscription model**: a client creates a Subscription (publishing interval, keep-alive count, lifetime count), adds MonitoredItems (sampling interval, queue size, deadband filter), and the server sends batched notifications only when values change. Modeling choices affect this behavior.

| Design choice | Effect |
| --- | --- |
| Atomic structures for related values | One notification carries consistent values, but every change resends the whole structure |
| Many fine-grained Variables | Smaller notifications, but consistency between values is not guaranteed unless sampled together |
| Deadband filter (`AbsoluteDeadband`, `PercentDeadband` on analog items) | Reduces traffic for noisy signals, and `EURange` is required for percent deadband |
| Queue size and discard policy | Keeps intermediate values for fast changes or discards old ones |
| `MinimumSamplingInterval` attribute | Declares the fastest rate the server supports for that variable |
| Event filters | Limit event traffic to selected fields and severities |

**Notification load estimate:** with $N$ monitored items, change probability $p$ per sampling cycle, and a publishing interval $T_{pub}$, the expected number of value notifications per publish is approximately $N \cdot p \cdot \frac{T_{pub}}{T_{sample}}$ (capped by queue sizes). [Inference] This is a planning approximation. Measure real traffic with representative data, because sampling is server-implementation dependent.

**Publish/subscribe (PubSub) mapping:** the same information model can be published through **PubSub** (Part 14) using UADP over UDP or Ethernet, or JSON over MQTT. A `PublishedDataSet` selects Variables, and a `DataSetWriter` and `WriterGroup` define encoding and timing. PubSub does not carry the browse structure, so subscribers need the model (or a metadata message) to interpret the fields.

```mermaid
flowchart LR
    SRC["Information model variables"] --> PDS["PublishedDataSet"]
    PDS --> DSW["DataSetWriter"]
    DSW --> WG["WriterGroup: publishing interval, encoding"]
    WG --> TR["Transport: UDP multicast, Ethernet, MQTT broker"]
    TR --> RG["ReaderGroup"]
    RG --> DSR["DataSetReader"]
    DSR --> TGT["Subscriber variables"]
```

### Security Aspects Related to Modeling

- **Session security** (SecurityMode `Sign` or `SignAndEncrypt`, SecurityPolicy such as `Basic256Sha256` or `Aes128_Sha256_RsaOaep`, X.509 application certificates, and user tokens such as username/password, certificate, or issued token) is configured on the endpoint, not in the model.
- **Authorization** uses attributes such as `AccessLevel`, `UserAccessLevel`, `Executable`, and `UserExecutable`, evaluated per session. Newer specifications also define **role-based permissions** (`RolePermissions`, `UserRolePermissions`, `AccessRestrictions`) on nodes, so write and call rights can be tied to roles like `Operator` or `Engineer`.
- **Model-level hygiene:** expose only what clients need, mark safety-relevant parameters read-only for general roles, and avoid placing secrets (passwords, keys) in any Variable.
- **Methods are powerful:** a method such as `ResetController` or `LoadProgram` should require an appropriate role and should validate arguments, because the server executes it with its own privileges.
- Disable the `None` security policy and anonymous access in production, and keep certificate trust lists managed.
- OPC UA is not a functional-safety mechanism. Safety functions need certified safety hardware or a safety protocol, and the information model can only **report** safety state (for example through `SafetyStateType` in the robotics model).

### Testing and Validation

- **Generic clients:** browse the model with a standard client (such as UaExpert or the open-source tools of the SDKs) to check hierarchy, attributes, and method signatures.
- **Schema validation:** validate NodeSet2.xml against the UANodeSet XSD.
- **Compliance:** the OPC Foundation provides a **Compliance Test Tool (CTT)** and a certification program for servers and clients. Companion specifications often provide additional conformance units.
- **Round-trip tests:** export the address space, re-import it into a second server, and compare structure.
- **Automated checks:** verify that every Mandatory member exists on every instance, that analog variables have `EngineeringUnits` and `EURange`, that BrowseNames are unique among siblings, and that no NodeId collides across namespaces.
- **Behavioral tests:** subscribe and verify status codes under fault (device disconnect should set `Bad_NoCommunication`, not freeze the last value as `Good`), exercise methods with invalid arguments, and test reconnect and `ConditionRefresh` behavior.
- **Interoperability tests:** connect clients built on different SDKs (for example open62541, Eclipse Milo, node-opcua, .NET Standard stack) to detect assumptions that only hold in one implementation.

### Integration with Robotics and Industry 4.0

- **Robot cell aggregation:** an **aggregating server** or an edge gateway connects to controllers and devices, imports their models, and re-exposes them under one address space so MES and analytics have a single endpoint. Map namespace URIs, not indexes, when aggregating.
- **Bridging legacy protocols:** a gateway can present Modbus registers, CANopen objects, or IO-Link process data as a typed model. The recommended approach is to map **raw registers to engineering-unit DataVariables**, attach units and ranges from the device description (a register-map file, an EDS, or an IODD), and set `StatusCode` and timestamps from the read quality. [Inference] This semantic layer is usually where most of the value of an OPC UA gateway lies.
- **Digital twin and analytics:** a typed model with identification, topology, and standardized states can be mirrored into a time-series or graph store. The model's hierarchy and `HasTypeDefinition` references give analytics tools the context (which axis belongs to which robot, which unit a signal uses) without separate mapping tables.
- **Northbound transport options:** client/server for interactive access, PubSub over MQTT for scalable telemetry to cloud brokers, and historical access (`HistoryRead`, or an external historian fed through subscriptions) for trends.
- **Asset Administration Shell (AAS) alignment:** OPC UA information models and AAS submodels both describe assets. Mappings between them exist for certain submodels. [Unverified] Coverage and tooling for these mappings vary by version, so check the current specifications from the standards bodies before designing around them.
- **Skills and capabilities:** recent work models robot and machine **skills** as OPC UA methods plus state machines (invoke, monitor progress, receive result). This enables higher-level orchestration without cell-specific protocols. [Unverified] Standardization of skill models is still evolving.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Hard-coding namespace indexes | Client breaks after server restart or on another server | Resolve indexes by URI from `NamespaceArray` |
| Modeling PLC tags instead of entities | Flat, unreadable address space, no reuse | Define ObjectTypes that reflect real entities |
| Copying standard types into a vendor namespace | Clients do not recognize the type | Subtype the standard type instead |
| Missing units and ranges | Wrong scaling or unusable dashboards | Use `AnalogItemType` with `EngineeringUnits` and `EURange` |
| Ignoring `StatusCode` | Stale or bad values used as good data | Always evaluate quality and set `Bad` on communication loss |
| Stamping `SourceTimestamp` at read time | Misleading time series | Use the device timestamp when available |
| Large structures in fast monitored items | High bandwidth and CPU use | Split into smaller variables or sample selectively |
| Using strings for modes and states | Fragile parsing in clients | Use enumerations or state machines |
| Methods for trivial value writes | Clumsy client logic | Use writable Variables and reserve methods for actions |
| Reusing or changing NodeIds between releases | Existing clients and stored subscriptions break | Treat released NodeIds and BrowseNames as stable API |
| Breaking changes without versioning | Interoperability failures | Version the namespace and keep old types during migration |
| Exposing everything writable | Safety and security risk | Restrict `AccessLevel`, use role permissions, protect methods |
| Using `None` security or anonymous login in production | Unauthorized access | Enforce encrypted endpoints and authenticated users |
| Over-deep or inconsistent hierarchy | Hard to browse and query | Keep structure shallow and consistent across devices |
| Assuming all servers support the same optional features | Client failures | Read `ServerCapabilities`, `OperationLimits`, and supported profiles |

**Conclusion**

OPC UA information modeling turns device data into a self-describing, typed graph: nodes with attributes, references that express structure and inheritance, types that define reusable shapes, and standardized semantics through companion specifications. Robust models reuse standard types first, extend by subtyping in a separate versioned namespace, expose units, ranges, quality, and timestamps with every measurement, represent modes as state machines, and use methods and conditions for actions and alarms. Combined with correct security configuration, NodeSet-based tooling, and thorough testing against generic clients, such models allow robotics and automation systems to exchange meaningful data across vendors and to connect field-level protocols to Industry 4.0 platforms without hand-written mapping tables.

**Related Topics**

- OPC UA Part 14 PubSub and MQTT payload design
- OPC UA security: certificates, trust lists, GDS, and role-based permissions
- OPC UA for Robotics and OPC UA for Machinery companion specifications in depth
- NodeSet tooling, model compilers, and code generation workflows
- Aggregating servers, gateways, and protocol bridging to Modbus, CANopen, and IO-Link
- Alarms and Conditions, Programs, and state machine modeling patterns
- Asset Administration Shell and its relationship to OPC UA information models
- Historical access, time-series storage, and data quality handling
- OPC UA FX (Field eXchange) for controller-to-controller and controller-to-device communication