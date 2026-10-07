## AutomationML for Engineering Data Exchange

### Overview

AutomationML (Automation Markup Language, standardized as **IEC 62714**) is a neutral, XML-based data exchange format designed to preserve heterogeneous engineering information across the entire lifecycle of a production system — from mechanical design, through electrical/electronics engineering, to control logic and behavior simulation. Unlike a monolithic single-format standard, AutomationML is deliberately a **container format** that combines several existing, independently standardized sub-formats rather than reinventing them.

Its core motivation addresses a persistent problem in plant and machine engineering: different disciplines (mechanical, electrical, controls, simulation) use specialized, incompatible tools (CAD systems, PLC programming environments, robotics simulators), and data is repeatedly lost, manually re-entered, or desynchronized when handed between tools and vendors. AutomationML exists to be the neutral intermediate format that lets these tools exchange data without one vendor's tool controlling the schema.

### Key Points

- **Container, not monolith**: AutomationML combines CAEX (topology), COLLADA (3D geometry), and PLCopen XML (logic) under a single umbrella rather than defining a new geometry or logic format from scratch.
- **Object-oriented topology**: Plant/machine structure is represented as a hierarchical network of objects with interfaces and relations, closely mirroring how engineers already think about mechatronic systems.
- **Role-Class / Interface-Class libraries**: Reusable, standardized libraries of object definitions (e.g., a "Motor" role class) allow semantic consistency across projects and vendors.
- **Vendor-neutral and royalty-free**: Maintained by the AutomationML e.V. association as an open standard, avoiding lock-in to a specific CAD or engineering vendor.
- **Strong fit for Digital Twin engineering-phase data**: Where OPC UA typically governs runtime data exchange, AutomationML governs engineering-phase (design-time) data exchange — the twin's initial construction, not its live operation.

### Architecture

AutomationML's architecture rests on four integrated components, each handling a distinct aspect of engineering data:

```mermaid
graph TD
    A[AutomationML Container - .aml file] --> B[CAEX: Topology and Object Hierarchy]
    A --> C[COLLADA: 3D Geometry and Kinematics]
    A --> D[PLCopen XML: Logic and Behavior]
    A --> E[Additional References: Charts, Documents, Other XML]
    B --> F[InstanceHierarchy]
    B --> G[RoleClassLibrary]
    B --> H[InterfaceClassLibrary]
    B --> I[SystemUnitClassLibrary]
```

#### CAEX (Computer Aided Engineering Exchange) — IEC 62424

CAEX is the structural backbone of AutomationML. It defines the **object-oriented plant topology** using four principal library/hierarchy concepts:

- **InstanceHierarchy (IH)**: The actual instantiated structure of a specific plant or machine — e.g., "Line3 > Station2 > RobotArm_01". This is the concrete "as-built" or "as-designed" data.
- **SystemUnitClassLibrary (SUC)**: Reusable class templates for complete mechatronic units (e.g., a reusable "ConveyorModule" that bundles motor, sensor, and frame definitions together). Analogous to a class in object-oriented programming, from which instances are derived.
- **RoleClassLibrary (RC)**: Defines abstract *roles* an object can play (e.g., "Actuator", "Sensor", "SafetyDevice") independent of vendor-specific implementation. Role classes carry semantic meaning without carrying geometry or logic.
- **InterfaceClassLibrary (IC)**: Defines standardized connection points and their semantics (e.g., a "Signal Interface" or "Mechanical Interface"), enabling formal, machine-readable descriptions of how objects connect to one another.

Each object (InternalElement in CAEX terminology) can carry **Attributes** (typed properties like Weight or MaxSpeed) and **ExternalInterfaces** (connection points referencing the Interface Class Library).

#### COLLADA — Geometry and Kinematics

Rather than defining a new 3D format, AutomationML references **COLLADA** (COLLAborative Design Activity, ISO/PAS 17506) for 3D geometry, kinematic chains, and physical appearance. This means CAD-derived geometry, joint constraints, and kinematic structures (critical for simulating a robot's reachable envelope in a digital twin) travel alongside the topology data rather than requiring separate export/import steps.

#### PLCopen XML — Logic and Behavior

For control logic, AutomationML embeds or references **PLCopen XML**, which is the standard interchange format for IEC 61131-3 programming languages (Ladder Diagram, Structured Text, Function Block Diagram, etc.). This allows a digital twin's behavioral model to carry the actual control program logic, not just a black-box behavioral approximation.

### Example: Minimal CAEX/AutomationML Structure (XML Excerpt)

```xml
<?xml version="1.0" encoding="utf-8"?>
<CAEXFile FileName="ConveyorStation.aml" SchemaVersion="2.15">
  <SourceInformation SourceApplication="ExampleCAD" />

  <InterfaceClassLib Name="AutomationMLInterfaceClassLib">
    <InterfaceClass Name="AutomationMLBaseInterface" />
  </InterfaceClassLib>

  <RoleClassLib Name="AutomationMLBaseRoleClassLib">
    <RoleClass Name="Actuator" />
    <RoleClass Name="Sensor" />
  </RoleClassLib>

  <InstanceHierarchy Name="Plant1">
    <InternalElement Name="ConveyorStation" ID="ie-001">
      <InternalElement Name="Motor_01" ID="ie-002">
        <RoleRequirements RefBaseRoleClassPath="AutomationMLBaseRoleClassLib/Actuator" />
        <Attribute Name="RatedSpeed" AttributeDataType="xs:double">
          <Value>1500</Value>
        </Attribute>
        <ExternalInterface
          Name="PowerInterface"
          RefBaseClassPath="AutomationMLInterfaceClassLib/AutomationMLBaseInterface" />
      </InternalElement>

      <InternalElement Name="ProximitySensor_01" ID="ie-003">
        <RoleRequirements RefBaseRoleClassPath="AutomationMLBaseRoleClassLib/Sensor" />
        <Attribute Name="DetectionRange_mm" AttributeDataType="xs:double">
          <Value>50</Value>
        </Attribute>
      </InternalElement>
    </InternalElement>
  </InstanceHierarchy>
</CAEXFile>
```

**Output**

This excerpt describes a `ConveyorStation` object containing a `Motor_01` (tagged with the `Actuator` role and a `RatedSpeed` attribute) and a `ProximitySensor_01` (tagged with the `Sensor` role). A tool importing this `.aml` file — say, a digital twin simulation environment — can programmatically discover that this station contains an actuator and a sensor, read their engineering attributes, and (via referenced COLLADA files) load their 3D geometry, without any manual re-entry of this data.

### Relevance to Digital Twins

AutomationML's role in digital twin workflows is concentrated on the **engineering and commissioning phases**, complementing runtime protocols like OPC UA:

1. **Engineering-to-Simulation Handoff**: A mechanical engineer's CAD layout, an electrical engineer's wiring/signal definitions, and a controls engineer's PLC logic can all be exported to `.aml` and imported directly into a simulation tool (e.g., for building a virtual commissioning model), avoiding manual re-modeling of geometry or re-entry of I/O mappings.
2. **Virtual Commissioning**: Because AutomationML can carry actual PLCopen-formatted control logic alongside kinematic and geometric data, a simulation environment can execute the real control program against a simulated mechanical model before the physical machine exists — a core practice in digital twin-driven commissioning.
3. **Standardized Semantic Handoff between OPC UA and AutomationML**: A joint working group between the OPC Foundation and AutomationML e.V. has defined mappings so that AutomationML's engineering-time Role Classes can be consistently reflected as OPC UA information models at runtime, reducing the "semantic gap" between design-time and run-time twin representations.

[Inference] In practice, the degree to which a given toolchain fully round-trips AutomationML data (rather than only partially importing geometry while dropping logic or attribute data) varies significantly by vendor and AutomationML version support, so validation against the specific tools in a pipeline is generally necessary before relying on full-fidelity exchange.

### Comparison: AutomationML vs OPC UA in the Digital Twin Lifecycle

| Aspect | AutomationML | OPC UA |
| --- | --- | --- |
| Primary phase | Engineering / design-time | Operation / run-time |
| Data nature | Static file-based exchange (`.aml`) | Live, continuously updated data stream |
| Content | Topology, geometry, kinematics, logic | Process values, alarms, events, commands |
| Typical use | CAD-to-simulation handoff, virtual commissioning | Real-time monitoring, control, telemetry |
| Format basis | XML container (CAEX + COLLADA + PLCopen XML) | Binary/XML/JSON over TCP, HTTPS, or PubSub |

### SVG Diagram: Engineering Data Handoff Across Disciplines (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320" font-family="sans-serif">
<text x="400" y="25" text-anchor="middle" font-size="17" font-weight="bold">AutomationML Cross-Discipline Data Flow (svg_diagram)</text>
<rect x="40" y="60" width="150" height="60" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="115" y="85" text-anchor="middle" font-size="12" font-weight="bold">Mechanical CAD</text>
<text x="115" y="102" text-anchor="middle" font-size="10">Geometry / Kinematics</text>
<rect x="40" y="150" width="150" height="60" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="115" y="175" text-anchor="middle" font-size="12" font-weight="bold">Electrical Design</text>
<text x="115" y="192" text-anchor="middle" font-size="10">Signals / Interfaces</text>
<rect x="40" y="240" width="150" height="60" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="115" y="265" text-anchor="middle" font-size="12" font-weight="bold">Controls Engineering</text>
<text x="115" y="282" text-anchor="middle" font-size="10">PLC Logic (IEC 61131-3)</text>
<rect x="320" y="140" width="180" height="90" rx="8" fill="#f3e8ff" stroke="#7c3aed" stroke-width="2" />
<text x="410" y="170" text-anchor="middle" font-size="13" font-weight="bold">AutomationML</text>
<text x="410" y="190" text-anchor="middle" font-size="11">.aml Container</text>
<text x="410" y="207" text-anchor="middle" font-size="10">(CAEX + COLLADA + PLCopen)</text>
<rect x="600" y="140" width="170" height="90" rx="8" fill="#fee2e2" stroke="#dc2626" stroke-width="2" />
<text x="685" y="175" text-anchor="middle" font-size="12" font-weight="bold">Digital Twin /</text>
<text x="685" y="192" text-anchor="middle" font-size="12" font-weight="bold">Simulation Tool</text>
<line x1="190" y1="90" x2="320" y2="170" stroke="#333" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="190" y1="180" x2="320" y2="185" stroke="#333" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="190" y1="270" x2="320" y2="200" stroke="#333" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="500" y1="185" x2="600" y2="185" stroke="#333" stroke-width="2" marker-end="url(#a2)" />
</svg>

### Common Pitfalls in Digital Twin Integration

- **Treating `.aml` as a single monolithic parse target**: Because it is a container format, tooling must correctly dereference embedded or externally-linked COLLADA and PLCopen XML files; a naive parser reading only the CAEX topology will silently miss geometry and logic.
- **Ignoring Role Class semantics**: Importing only geometry/topology while discarding Role Class assignments loses the semantic layer that lets a twin generically reason about "this is an Actuator" versus needing hardcoded, per-project logic.
- **Version mismatch across the toolchain**: AutomationML has evolved (notably major schema and modeling refinements between versions), and mismatched schema versions between exporting and importing tools can cause partial or failed imports.
- **Assuming full round-trip fidelity**: Exporting from Tool A, editing in Tool B, and re-importing to Tool A can lose vendor-specific extensions not covered by the base standard, unless both tools' AutomationML implementations are carefully validated against each other.

### Related Topics

- CAEX (IEC 62424) object-oriented topology modeling in depth
- COLLADA geometry/kinematics interchange for 3D digital twin assets
- PLCopen XML and IEC 61131-3 logic portability
- OPC UA companion specification mappings from AutomationML Role Classes
- Virtual commissioning workflows using combined AutomationML + OPC UA pipelines
- Asset Administration Shell (AAS) as a complementary runtime information model to AutomationML's design-time model