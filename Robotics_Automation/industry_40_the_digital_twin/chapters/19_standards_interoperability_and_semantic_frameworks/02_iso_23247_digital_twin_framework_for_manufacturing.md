## ISO 23247 Digital Twin Framework for Manufacturing


### Conceptual Overview

ISO 23247, formally titled "Automation systems and integration — Digital twin framework for manufacturing," is a multi-part international standard developed by ISO/TC 184/SC 4 that provides a vendor-neutral, manufacturing-specific reference framework for digital twins. Unlike RAMI 4.0, which is a broad classification map spanning the whole Industrie 4.0 domain, ISO 23247 is narrowly scoped and concrete: it defines a reference architecture, domain and entity models, and information exchange requirements specifically for representing manufacturing observable elements — physical resources, processes, personnel, and materials on a factory floor — as digital twins, independent of any single vendor's platform or proprietary data model.

The standard is structured as a series of parts, each addressing a distinct aspect of the framework, published incrementally by ISO over several years rather than as a single monolithic document. The core reference architecture (Part 2) and general overview (Part 1) established the framework's foundational vocabulary in the early 2020s; more recent parts extend the framework into areas — the digital thread across the product lifecycle, and formal digital twin composition patterns — that had previously been addressed only informally or by other standards efforts.

### Key Points

- **Manufacturing-specific scope**: Unlike general-purpose digital twin standards or broad frameworks like RAMI 4.0, ISO 23247 is explicitly scoped to observable manufacturing elements — equipment, processes, personnel, materials, and manufacturing information systems on a shop floor.
- **Domain-based and entity-based reference models**: ISO 23247-2 provides a reference architecture for the digital twin in manufacturing including a reference model from a domain and entity point of view, and a functional view specifying functional entities supported by the entity-based reference model.
- **Multi-part structure**: The standard is organized into distinct parts — overview and general principles, reference architecture, digital representation of manufacturing elements, information exchange, digital thread, and digital twin composition — each independently published and citable.
- **Vendor and platform neutrality**: A central goal is enabling interoperability among digital twins developed by different parties, such as vendors, solution providers, and in-house developers, rather than assuming a single implementation platform.
- **Formalized composition patterns (Part 6)**: The standard identifies three kinds of digital twin composition — integrated, unified, and federated — and specifies requirements and step-by-step implementation guidelines for each kind, providing a structured, standardized vocabulary for the multi-twin federation patterns covered elsewhere in this curriculum.
- **Digital thread emphasis (Part 5)**: A dedicated part specifies how a digital thread enables the creation, connectivity, management, and maintenance of manufacturing digital twins across the product life cycle, including design, planning, production, and testing.

### The ISO 23247 Part Structure

```mermaid
flowchart TD
    P1["Part 1: Overview and general principles"]
    P2["Part 2: Reference architecture"]
    P3["Part 3: Digital representation of manufacturing elements"]
    P4["Part 4: Information exchange"]
    P5["Part 5: Digital thread for digital twin"]
    P6["Part 6: Digital twin composition"]
    P1 --> P2
    P2 --> P3
    P2 --> P4
    P3 --> P5
    P4 --> P5
    P2 --> P6
    P5 --> P6
```

| Part | Focus |
| --- | --- |
| Part 1 | Overview, general principles, and terminology for the framework |
| Part 2 | Reference architecture: domain-based and entity-based reference models, functional view |
| Part 3 | Digital representation of manufacturing elements (how observable manufacturing elements are modeled) |
| Part 4 | Information exchange requirements between the physical and digital twin environments |
| Part 5 | Digital thread: lifecycle connectivity, management, and maintenance of manufacturing digital twins |
| Part 6 | Digital twin composition: integrated, unified, and federated composition patterns |

### Domain-Based Reference Model

ISO 23247-2's domain-based reference model divides the digital twin environment for manufacturing into distinct functional domains, reflecting a separation between where physical manufacturing actually happens and where its digital representation, coordination, and cross-system integration occur.

```mermaid
flowchart TD
    subgraph OED["Observable Manufacturing Elements (Physical Domain)"]
        A1[Personnel]
        A2[Equipment]
        A3[Material]
        A4[Process]
        A5[Facility]
        A6[Environment]
        A7[Product]
        A8[Supporting Documents]
    end
    subgraph DTD["Digital Twin Domain"]
        B1[Device Communication Entity]
        B2[Digital Twin Entity]
        B3[User Entity]
    end
    subgraph CED["Cross-System Entities"]
        C1[Cross-system access & integration]
    end
    OED -->|sensed/actuated via| B1
    B1 -->|data exchange| B2
    B2 -->|access/control| B3
    B2 <--> C1
```

The **Observable Manufacturing Elements (OME)** domain represents the physical shop-floor reality being twinned — personnel, equipment, materials, processes, facilities, environment, products, and supporting documents. The **Digital Twin domain** hosts the actual digital twin functionality — device communication (interfacing with physical sensors/actuators), the digital twin entity itself (models, simulations, data), and the user entity (interfaces for human interaction). The **Cross-System Entities** domain addresses integration with other enterprise systems (MES, ERP, PLM) outside the digital twin framework itself.

### Entity-Based Reference Model and Functional View

Complementing the domain view, ISO 23247-2 provides a functional view specifying functional entities supported by the entity-based reference model — decomposing the Digital Twin domain into more granular functional building blocks responsible for specific capabilities:

```mermaid
flowchart LR
    A[Device Communication Entity] -->|raw data| B[Digital Twin Entity]
    B --> C[Application & Service Sub-Entity]
    B --> D[Resource Access & Interchange Sub-Entity]
    C -->|simulation, analytics, visualization| E[User Entity]
    D -->|standardized data access| F[Cross-System Entities: MES/ERP/PLM]
```

- **Device Communication Entity**: Responsible for acquiring data from and sending commands to observable manufacturing elements — functionally analogous to the sensor-to-twin data pipeline and edge gateway layer discussed elsewhere in this curriculum, but framed within ISO 23247's own vocabulary.
- **Digital Twin Entity**: The core digital representation — hosting the twin's models, data, and services, further decomposed into an application/service sub-entity (analytics, simulation, visualization logic) and a resource access/interchange sub-entity (standardized data access mechanisms).
- **User Entity**: The interface through which human users interact with, query, and control the digital twin.

### Digital Thread (Part 5)

The digital thread is the connective concept spanning ISO 23247's later parts: it enables the creation, connectivity, management, and maintenance of manufacturing digital twins across the product life cycle, including design, planning, production, and testing. Where a single digital twin instance represents a snapshot of interconnected models and data at a point in the product lifecycle, the digital thread is the mechanism that links and maintains traceability across twins and data artifacts as a product moves from design through manufacturing to in-service operation.

```mermaid
flowchart LR
    A[Design Phase: CAD models, specifications] -->|digital thread| B[Planning Phase: process plans, tooling]
    B -->|digital thread| C[Production Phase: manufacturing execution data]
    C -->|digital thread| D[Testing Phase: quality/inspection data]
    D -->|digital thread| E[In-Service Phase: operational digital twin]
    A -.->|traceability maintained throughout| E
```

This lifecycle-spanning traceability is what allows a manufacturing digital twin to answer questions that span the full product history — for example, tracing an in-service failure back through production process parameters to a specific design tolerance — rather than treating each lifecycle phase's data as isolated.

### Digital Twin Composition (Part 6)

Part 6 formalizes the composition patterns for combining multiple digital twins — a standardized vocabulary directly relevant to the multi-twin federation and twin-of-twins concepts covered earlier in this curriculum. The standard specifies digital twin compositions in manufacturing by defining principles, describing methodologies, and providing use-case examples of digital twin communication, aggregation and interoperation, identifying three kinds of digital twin composition:

| Composition Type | Description (per ISO 23247-6) |
| --- | --- |
| Integrated | Digital twins are combined into a tightly coupled composite, typically within a single implementation or platform boundary |
| Unified | Digital twins are combined under a common, shared data/semantic model, providing a consistent unified view despite originating from different sources |
| Federated | Digital twins retain independent ownership, models, and governance while exposing defined interfaces for the composite twin to interoperate with them |

```mermaid
flowchart TD
    A[Digital Twin Composition per ISO 23247-6] --> B[Integrated: tightly coupled, single-platform composite]
    A --> C[Unified: shared semantic/data model across sources]
    A --> D[Federated: independent ownership, defined interoperation interfaces]
```

This taxonomy provides structured requirements and step-by-step implementation guidelines for each kind, intended to support interoperability among digital twins developed by different parties, such as vendors, solution providers, and in-house developers — directly formalizing, within an ISO standard, the same composition spectrum (from tightly coupled to loosely federated) discussed under multi-twin federation and twin-of-twins architecture.

### Relationship to Other Standards

| Standard | Relationship to ISO 23247 |
| --- | --- |
| RAMI 4.0 (DIN SPEC 91345) | Broader classification framework; ISO 23247 provides manufacturing-specific concrete reference architecture that can be located within RAMI 4.0's cube |
| Asset Administration Shell (AAS) | Complementary standard for asset-level digital representation; often used alongside ISO 23247's entity model as an implementation mechanism |
| ISA-95 / IEC 62264 | ISO 23247's Observable Manufacturing Elements domain draws on similar manufacturing operations concepts as ISA-95's equipment hierarchy |
| Digital Twin Definition Language (DTDL) | A vendor-specific (Microsoft) modeling language; ISO 23247 provides the vendor-neutral conceptual reference architecture that such languages can implement |

[Inference] Because ISO 23247's later parts (5 and 6) were only recently published, industry adoption and tooling support for the digital thread and formal composition taxonomy they define is likely still maturing relative to the more established Parts 1-4; practical implementations as of this writing more commonly reference the core reference architecture (Part 2) than the newer parts.

### Practical Application Example: Mapping a Factory Digital Twin to ISO 23247

```mermaid
flowchart TD
    A[CNC Machine on shop floor] -->|Observable Manufacturing Element: Equipment| B[Device Communication Entity: OPC UA connection to machine controller]
    B --> C[Digital Twin Entity: machine health model, cycle-time simulation]
    C --> D[Application/Service Sub-Entity: predictive maintenance analytics]
    C --> E[Resource Access Sub-Entity: standardized query API]
    E --> F[Cross-System Entity: MES pulls machine status for scheduling]
    D --> G[User Entity: maintenance dashboard]
```

This mapping exercise — placing a concrete physical asset and its digital counterpart into ISO 23247's domain and entity vocabulary — is representative of how the standard is applied in practice: not as a rigid implementation mandate, but as a shared reference vocabulary that helps different teams and vendors describe their digital twin architecture in mutually intelligible terms.

### Common Pitfalls

- **Confusing ISO 23247 with a specific software product or platform**: The standard defines reference models and vocabulary, not a deployable implementation; any actual digital twin platform is an implementation that can be described using, but is not equivalent to, the standard itself.
- **Treating all parts as equally mature**: Parts 1-4 have been established since the early 2020s with more accumulated implementation experience; the more recently published Parts 5 and 6 represent newer, less battle-tested extensions to the framework.
- **Overlooking the domain/entity distinction**: Conflating the domain-based reference model (Observable Manufacturing Elements, Digital Twin domain, Cross-System Entities) with the entity-based functional view (Device Communication, Digital Twin, User entities) can lead to imprecise use of the standard's own vocabulary when documenting an architecture.
- **Assuming composition patterns are mutually exclusive in practice**: Real deployments may combine integrated, unified, and federated composition patterns at different levels of a twin-of-twins hierarchy rather than adopting a single pattern uniformly throughout.

### Related Topics

- Multi-twin federation and twin-of-twins (concrete formalization via ISO 23247-6 composition patterns)
- Reference Architecture Model Industrie 4.0 (RAMI 4.0)
- Asset Administration Shell (AAS) and IEC 63278
- ISA-95 / IEC 62264 equipment hierarchy
- Digital Twin Definition Language (DTDL) and vendor-specific twin modeling
- Sensor-to-twin data pipelines (implementation of the Device Communication Entity)