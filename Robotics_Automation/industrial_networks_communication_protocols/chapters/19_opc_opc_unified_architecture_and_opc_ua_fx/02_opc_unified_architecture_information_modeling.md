## OPC Unified Architecture Information Modeling

### Overview

Information modeling is the central architectural innovation of OPC Unified Architecture (OPC UA), providing a standardized, extensible, object-oriented framework for representing not just raw data values (as OPC Classic's item-based model did) but the **meaning, structure, relationships, and behavior** of the underlying industrial systems and data those values describe. Where OPC Classic exposed data as flat, loosely-typed items identified by string IDs, OPC UA's information model represents data as a network of interconnected **Nodes** — each with defined types, attributes, and relationships to other nodes — enabling both generic OPC UA clients and domain-specific applications to discover, navigate, and semantically interpret the structure and meaning of the data a server exposes, rather than requiring out-of-band documentation or vendor-specific knowledge to understand what a given data point represents.

### Key Points

- **Node-based address space**: OPC UA represents everything a server exposes — data variables, methods, events, and the types/relationships connecting them — as **Nodes** within a single, unified **Address Space**, replacing OPC Classic's separate, fragmented DA/HDA/A&E interfaces with one consistent model.
- **Object-oriented type system**: OPC UA supports defining custom **Object Types**, **Variable Types**, and **Data Types**, with instances of these types populating the address space, and type hierarchies supporting inheritance — allowing standardized, reusable representations of common industrial concepts (a "Pump" type, a "Motor" type) to be defined once and instantiated many times.
- **References connect nodes semantically**: Nodes are connected via typed **References** (e.g., HasComponent, HasProperty, Organizes, HasTypeDefinition) that convey the semantic relationship between two nodes, not merely a structural link — enabling clients to programmatically understand, for example, that a given Variable is a *component of* a given Object, not merely associated with it in some undefined way.
- **Companion Specifications standardize domain models**: Industry-specific and vendor-neutral information models — built using OPC UA's core modeling framework — are published as **Companion Specifications** (e.g., for robotics, machine tools, analyzers, and many other domains), providing standardized, interoperable semantic models for specific industry verticals rather than requiring every vendor to invent its own representation of common domain concepts.

### The Address Space and Node Model

OPC UA's entire information model is expressed as a single, interconnected **Address Space** — a graph structure composed of **Nodes** connected by **References**. Every element a server exposes, from a simple numeric process value to a complex piece of equipment's full structural representation, exists as one or more nodes within this graph.

```mermaid
flowchart TD
    A["Object: Pump1"] -->|"HasComponent"| B["Variable: Pump1.Speed"]
    A -->|"HasComponent"| C["Variable: Pump1.Status"]
    A -->|"HasProperty"| D["Property: Pump1.SerialNumber"]
    A -->|"HasTypeDefinition"| E["ObjectType: PumpType"]
    A -->|"HasComponent"| F["Method: Pump1.Start()"]
```

**Node Classes**: OPC UA defines a fixed set of standard node classes, each serving a distinct modeling purpose:

| Node Class | Purpose |
| --- | --- |
| Object | Represents a real-world or logical entity (a device, a system, a folder organizing other nodes) |
| Variable | Represents a data value, with an associated data type, value, and quality/timestamp metadata analogous to OPC Classic's item model but more richly typed |
| Method | Represents a callable function/operation a client can invoke on the server (e.g., Start(), Reset()) |
| ObjectType | Defines a reusable type/template for Objects (e.g., a "PumpType" defining what components, properties, and methods any Pump instance should have) |
| VariableType | Defines a reusable type/template for Variables |
| ReferenceType | Defines a type of semantic relationship that can connect two nodes |
| DataType | Defines the structure of values a Variable can hold (built-in types like Int32/Boolean, or custom structured types) |
| View | Defines a filtered subset of the full address space, useful for presenting a simplified or role-specific navigation structure to certain clients |

### References: Encoding Semantic Relationships

A defining strength of OPC UA's information model, relative to OPC Classic's flat item lists, is that **References** between nodes carry explicit semantic meaning rather than being simple, untyped pointers. Common standard reference types include:

- **HasComponent**: Indicates that one node is a structural/functional part of another (e.g., a Motor Object HasComponent a Speed Variable).
- **HasProperty**: Indicates a descriptive, typically static characteristic of a node (e.g., a Device Object HasProperty a SerialNumber).
- **Organizes**: Indicates a hierarchical/organizational grouping relationship, commonly used to build browsable folder-like structures within the address space.
- **HasTypeDefinition**: Connects an instance node to the ObjectType or VariableType it was instantiated from, allowing clients to discover an instance's type and, from that type, understand its expected structure.
- **HasSubtype**: Connects a type to its parent type in a type hierarchy, supporting inheritance (e.g., a "CentrifugalPumpType" HasSubtype relationship to a more general "PumpType").

Because reference types are themselves nodes within the address space (of ReferenceType node class) and can be organized into their own type hierarchy, OPC UA allows vendors and Companion Specification authors to define new, domain-specific reference types when the standard set does not adequately express a needed relationship, while still allowing generic clients to fall back to a reference's supertype (e.g., recognizing an unfamiliar specific reference type as at least a more general "Aggregates" or "HasChild"-style relationship) for basic navigation even without domain-specific knowledge of that reference type.

### Object-Oriented Type System and Instantiation

OPC UA's type system allows a server to define custom types once and instantiate them repeatedly, mirroring object-oriented programming concepts applied to industrial information modeling:

```mermaid
flowchart TD
    A["ObjectType: PumpType"] -->|"HasSubtype"| B["ObjectType: CentrifugalPumpType"]
    A -->|"defines"| C["Component: SpeedVariable (template)"]
    A -->|"defines"| D["Component: StatusVariable (template)"]
    B -->|"HasTypeDefinition"| E["Instance: Pump1 (svg_diagram)"]
    B -->|"HasTypeDefinition"| F["Instance: Pump2"]
    E -->|"HasComponent"| G["Pump1.Speed"]
    F -->|"HasComponent"| H["Pump2.Speed"]
```

**Type Inheritance**: A subtype (e.g., CentrifugalPumpType) inherits all components, properties, and methods defined on its supertype (PumpType), while being able to add additional, more specific components of its own — allowing a Companion Specification to define a general equipment category type, with specific vendors or sub-domains extending that type with additional vendor- or variant-specific detail, while remaining discoverable and navigable by clients that only understand the general supertype.

**Instances**: Actual data-producing entities in the running system (Pump1, Pump2) are instances of a given ObjectType, connected to that type definition via a HasTypeDefinition reference — allowing a generic client to discover, at runtime, not just that "Pump1" exists and has some variables, but that Pump1 is specifically a CentrifugalPumpType instance, and therefore (by consulting the type definition) what components, methods, and structure a client should expect to find on it, even without prior, out-of-band knowledge of that specific pump.

### Companion Specifications: Standardized Domain Models

**Companion Specifications** are formally published, vendor-neutral OPC UA information models developed collaboratively (often through joint working groups between the OPC Foundation and industry-specific organizations) for specific industrial domains, defining standardized ObjectTypes, VariableTypes, and reference structures for common equipment and concepts within that domain. This allows, for example, all machine tool vendors adopting a machine tool Companion Specification to expose their equipment's data using the same standardized type structure, so a generic monitoring or MES application built against that Companion Specification can interoperate with machine tools from multiple different vendors without vendor-specific custom integration work for each one.

```mermaid
flowchart TD
    A["OPC UA Core Information Model Framework"] --> B["Companion Specification: Domain A"]
    A --> C["Companion Specification: Domain B"]
    A --> D["Companion Specification: Domain C"]
    B --> E["Vendor 1 Device (Domain A)"]
    B --> F["Vendor 2 Device (Domain A)"]
    C --> G["Vendor 3 Device (Domain B)"]
```

[Inference] The specific set of published and actively maintained Companion Specifications continues to expand over time as new industry working groups develop and publish domain models; the current, complete list of available Companion Specifications and their maturity/adoption status should be verified against current OPC Foundation documentation rather than assumed static, since this is an actively growing area of the OPC UA ecosystem.

### Variables, Data Types, and Attributes

Every OPC UA Node, regardless of class, carries a defined set of standard **Attributes** (NodeId, BrowseName, DisplayName, Description, and class-specific attributes such as a Variable's Value, DataType, and AccessLevel), providing a consistent baseline of self-descriptive metadata across the entire address space. Variable nodes specifically carry a **DataType** attribute referencing either a built-in scalar type (Boolean, Int32, Float, String, DateTime, and others) or a custom, structured DataType defined within the address space (or a Companion Specification), allowing complex, multi-field data structures to be represented as a single, strongly-typed Variable value rather than requiring decomposition into many separate flat items as OPC Classic's model would have required.

### Address Space Navigation and Discovery

A key practical benefit of OPC UA's information model is that a **generic client with no prior knowledge of a specific server's content** can still meaningfully discover and navigate that server's address space at runtime, using standardized Browse and Read services to:

1. Start from a well-known root node (the Objects folder, by convention).
2. Browse outward via References to discover child nodes and their relationships.
3. Read each node's Attributes (BrowseName, DisplayName, NodeClass) to understand what it represents.
4. Follow HasTypeDefinition references to discover an instance's type, and from there, its full expected structure.
5. Read Variable values, invoke Methods, or subscribe to data changes and events, using the semantic understanding gained through this discovery process.

This self-describing, browsable model is a fundamental architectural departure from OPC Classic, where a client typically needed prior, out-of-band knowledge (vendor documentation, configuration files) of exactly which item ID strings existed and what they meant, since OPC Classic's flat item namespace provided minimal built-in semantic self-description.

### Comparison: OPC Classic Items vs. OPC UA Information Model

| Aspect | OPC Classic (DA/HDA/A&E) | OPC UA Information Model |
| --- | --- | --- |
| Data representation | Flat items, identified by string IDs | Typed Nodes within a connected graph Address Space |
| Relationships between data points | Not natively modeled (implicit, external documentation needed) | Explicit, typed References with semantic meaning |
| Type system | Minimal (basic value type per item) | Full object-oriented type system with inheritance |
| Self-description/discoverability | Limited; typically requires out-of-band documentation | Extensive; generic clients can browse and interpret structure at runtime |
| Domain-specific standardization | Not addressed by the core specifications | Companion Specifications provide standardized domain models |
| Coverage of DA/HDA/A&E-equivalent data | Three separate specifications/interfaces | Unified within a single information model and service set |

### Example: Simplified Information Model Fragment

```text
ObjectType: TankType
  Components:
    - LevelVariable (DataType: Double, Engineering Unit: meters)
    - TemperatureVariable (DataType: Double, Engineering Unit: Celsius)
    - HighLevelAlarm (Event Notifier)
  Methods:
    - ResetAlarm()

Instance: Tank1
  HasTypeDefinition -> TankType
  HasComponent -> Tank1.Level (current value: 4.2)
  HasComponent -> Tank1.Temperature (current value: 68.5)
  HasComponent -> Tank1.HighLevelAlarm

Instance: Tank2
  HasTypeDefinition -> TankType
  HasComponent -> Tank2.Level (current value: 7.8)
  HasComponent -> Tank2.Temperature (current value: 71.2)
  HasComponent -> Tank2.HighLevelAlarm
```

[Inference] This example illustrates the general structural pattern of OPC UA type definition and instantiation; actual production information models, particularly those built against published Companion Specifications, typically involve considerably more detailed type hierarchies, standardized engineering unit representations, and additional metadata beyond this simplified illustration.

### Conclusion

OPC UA's information modeling framework — built around a unified, typed, self-describing Node and Reference-based Address Space — represents the core architectural advance distinguishing OPC UA from OPC Classic's fragmented, flat, item-based DA/HDA/A&E model. By supporting object-oriented type definitions, semantic reference relationships, and standardized industry Companion Specifications, OPC UA enables generic clients to discover and meaningfully interpret the structure and meaning of a server's exposed data at runtime, and enables vendor-neutral, cross-vendor interoperability for common industrial equipment categories in a way OPC Classic's minimal, documentation-dependent item model could not achieve.

**Related Topics**

- OPC UA Companion Specifications for specific industry domains
- OPC UA services: Browse, Read, Write, Subscribe/MonitoredItem mechanisms
- OPC UA Nodeset files and address space import/export
- Comparison of OPC Classic DA/HDA/A&E with unified OPC UA services
- OPC UA security model and platform independence
- OPC UA FX (Field eXchange) and extension of the information model to field-level devices