## Asset Administration Shell structure and submodels


### Overview

The Asset Administration Shell (AAS) is the standardized digital representation of an asset within the Industry 4.0 ecosystem, developed and maintained by the Industrial Digital Twin Association (IDTA), building on earlier work by Plattform Industrie 4.0 and ZVEI. Its core purpose is to serve as an interoperability layer: the AAS provides a technology-independent, standardized structure for describing an asset's properties, capabilities, data, and functions, enabling digital twins built by different vendors, tools, and organizations to exchange information consistently. The Asset Administration Shell helps implement digital twins for Industry 4.0 and creates interoperability across the solutions of different suppliers — addressing precisely the interoperability challenge that arises when composing digital twins across organizational and vendor boundaries, as discussed under system-of-systems digital twin modeling.

### AAS Core Concept

The Asset Administration Shell consists of a number of **submodels**, within which all the information and functionalities of a given asset — including its features, characteristics, properties, statuses, parameters, measurement data, and capabilities — can be described. The AAS allows for use across different communication channels and applications, serving as the standardized link between physical objects and the connected, digital, distributed information world.

```mermaid
flowchart TD
    AAS["AssetAdministrationShell<br/>(represents the entire digital<br/>twin envelope of one asset)"] --> SM1[Submodel:<br/>Technical Data]
    AAS --> SM2[Submodel:<br/>Digital Nameplate]
    AAS --> SM3[Submodel:<br/>Predictive Maintenance]
    AAS --> SM4[Submodel:<br/>Simulation Models]
    SM1 --> SE1[SubmodelElement:<br/>Property]
    SM1 --> SE2[SubmodelElement:<br/>File]
    SM1 --> SE3[SubmodelElementCollection]
    SM3 --> SE4[SubmodelElement:<br/>Property]
    SM3 --> SE5[SubmodelElement:<br/>Operation]
```

### Metamodel Structure

The structure of the AAS is formally specified by a technology-independent **metamodel** (published as Part 1 of the AAS specification series), which defines the class hierarchy governing how submodels and their contents are organized:

- **AssetAdministrationShell class**: Represents the entire AAS of a single asset at the highest level of the structure; it can include multiple submodels, each addressing a distinct aspect of the asset.
- **Submodel class**: Each submodel describes a specific set of attributes or a specific functional aspect of the asset — for example, one submodel might describe technical data, another the asset's digital nameplate, another its predictive maintenance status. An asset's full AAS is composed of potentially many such submodels, each independently defined and independently updatable.
- **SubmodelElement class**: An abstract class representing the individual attributes that make up a submodel's contents — concrete subtypes include properties (simple typed values), files, operations (callable functions), and submodel element collections (nested groupings of further submodel elements) — providing the structural building blocks from which any submodel's specific content is assembled.

Because the AAS must represent an asset's information across its entire lifecycle, it must be capable of representing many distinct content types, including properties, modeled functions, parameters, an overview of integrated components, data generated during manufacturing or simulation, and descriptive information such as usage instructions and technical specifications — this breadth of required content types is precisely what motivates the flexible, extensible submodel/submodel-element structure rather than a single fixed schema.

### Serialization and Technology Independence

The AAS metamodel is defined independently of any specific implementation technology, with the structure mapped onto several concrete technology-specific serialization formats — including XML, JSON, and RDF — allowing the same conceptual AAS structure to be exchanged and processed across different software environments and toolchains without being tied to a single proprietary format.

### Interaction Patterns

The AAS specification defines multiple distinct patterns for how systems interact with an Asset Administration Shell, reflecting different deployment and integration needs:

- **File exchange**: The AAS and its contents are packaged and exchanged as a self-contained file, useful for offline transfer, archival, or situations without persistent network connectivity between systems.
- **Server-client interaction**: A dedicated AAS server hosts the shell and exposes it via a defined API, with client applications querying and interacting with it over a network connection — the pattern most relevant for live, operationally integrated digital twins.
- **Peer-to-peer interaction**: AAS instances interact directly with one another without a centralized server intermediary, relevant for more distributed or decentralized digital twin architectures.

### The AASX Package File Format

**Part 5** of the AAS specification series defines the **AASX Package File Format**, the standardized file-exchange format for AAS instances. This format was originally defined as part of the broader Part 1 metamodel document before being split into its own dedicated specification, reflecting the format's importance as a distinct, independently versioned component of the overall AAS specification ecosystem. The specification series follows Semantic Versioning (semver) conventions for tracking changes across releases.

### Submodel Templates: Standardizing Common Content

While the AAS metamodel defines the *structural* rules for submodels, the *actual content* of commonly needed submodels (what properties a "predictive maintenance" submodel should contain, for instance) is standardized separately through **Submodel Templates**, published individually by IDTA as their own specification documents. This separation allows the core metamodel to remain stable while the ecosystem of domain-specific submodel content continues to expand. Representative published or in-development submodel templates include:

| Submodel Template | Purpose |
| --- | --- |
| Digital Nameplate for Industrial Equipment | Standardized identification/labeling data for an asset |
| Generic Frame for Technical Data | General-purpose technical specification data for industrial equipment |
| Handover Documentation | Documentation transferred with an asset at handover (manuals, certificates) |
| Time Series Data | Standardized structure for representing time-series sensor or operational data |
| Provision of Simulation Models | Structure for referencing or embedding simulation model artifacts associated with an asset |
| Hierarchical Structures enabling Bills of Material | Representing multi-level assembly/component structure (BOM) |
| Functional Safety for Safety-Relevant Devices | Safety-related data for devices with functional safety requirements |
| Reliability | Reliability-related data and metrics for an asset |
| Predictive Maintenance | Standardized structure for predictive maintenance-related data and status |
| Control Component Type / Instance | Type-level and instance-level descriptions of control components |
| Process Parameters (Type / Instance) | Type-level and instance-level process parameter data |
| Production Calendar | Standardized production scheduling/calendar data |

Each submodel template specification document is designed to be concise, giving only the minimal information necessary for applying that particular submodel template in practice, while deeper conceptual descriptions, structural definitions, and mapping details are deliberately left to the core metamodel and related foundational specification documents rather than repeated in each template.

### Example: Simplified AAS Submodel Structure (Conceptual JSON)

```json
{
  "assetAdministrationShell": {
    "idShort": "RobotArm_Unit_047",
    "assetInformation": {
      "assetKind": "Instance",
      "globalAssetId": "urn:example:robot-arm:unit047"
    },
    "submodels": [
      {
        "idShort": "TechnicalData",
        "semanticId": "urn:idta:submodel:generic-frame-technical-data",
        "submodelElements": [
          { "idShort": "MaxPayload_kg", "modelType": "Property", "value": "10.0" },
          { "idShort": "ReachRadius_mm", "modelType": "Property", "value": "1300" },
          { "idShort": "DatasheetPDF", "modelType": "File", "value": "/docs/robotarm_datasheet.pdf" }
        ]
      },
      {
        "idShort": "PredictiveMaintenance",
        "semanticId": "urn:idta:submodel:predictive-maintenance",
        "submodelElements": [
          { "idShort": "RemainingUsefulLife_hours", "modelType": "Property", "value": "1420" },
          { "idShort": "LastMaintenanceDate", "modelType": "Property", "value": "2026-08-14" },
          { "idShort": "TriggerMaintenanceRequest", "modelType": "Operation" }
        ]
      }
    ]
  }
}
```

**Key Points**:

- The `semanticId` field on each submodel references a standardized identifier (typically drawn from an IDTA submodel template specification) rather than relying on the `idShort` name alone, allowing different systems to programmatically recognize that two submodels — even with different display names — represent the same standardized semantic content, which is central to the AAS's interoperability goal.
- The `Operation` submodel element type (`TriggerMaintenanceRequest`) illustrates that a submodel is not limited to static data — it can also expose callable functions, allowing the AAS to serve as an actionable interface into the asset's associated services, not merely a passive data description.
- This is a deliberately simplified illustrative structure; the actual AAS metamodel and JSON serialization defined in the formal IDTA specifications include considerably more structural detail (identifiers, versioning, administrative information, qualifiers, and reference/semantic-ID handling) than shown here. [Unverified] Exact field names and structure should be confirmed against the current official IDTA Part 1 (Metamodel) and Part 2 (API) specifications before implementation, since the specification is actively maintained and versioned.

### Recent Application: EU Digital Product Passport (DPP)

A significant recent application of the AAS submodel framework is the **EU Digital Product Passport (DPP)**, a regulatory requirement introduced under the Ecodesign for Sustainable Products framework. The Asset Administration Shell is positioned as giving industry a structured, interoperable, and future-proof path to DPP compliance, with IDTA delivering the specifications and tools intended to make that compliance path practical. The **Digital Battery Passport** — mandatory from February 2027 — is described as the DPP's first live regulation, and IDTA has already delivered seven Submodel Template Specifications (the IDTA 02035 series) covering every data point required for battery passport compliance, conformant with the relevant DIN DKE technical specification. A complete implementation guideline, co-developed with the Catena-X automotive data ecosystem initiative, has also been made available, explicitly positioned as a blueprint applicable to future product groups covered under the broader EU ESPR regulatory framework. [Unverified] As DPP regulatory requirements and their associated implementation timelines are subject to ongoing regulatory and standards development, current requirements should be verified against the latest official EU and IDTA sources before compliance planning.

### Relevance to Robotics and Digital Twin Interoperability

For robotics and automation digital twins specifically, the AAS submodel structure provides a standardized way to expose exactly the kind of information a digital twin needs to interoperate with other systems in a facility or supply chain:

- **Technical Data and Digital Nameplate submodels**: Provide standardized identification and specification data for a robot or automated equipment unit, enabling automated asset discovery and inventory management across a facility.
- **Simulation Model submodels**: Directly relevant to digital twin virtual model management, providing a standardized structure for referencing or embedding the simulation models associated with a physical robot asset — connecting the AAS framework to the broader model fidelity and virtual model concerns discussed elsewhere in digital twin architecture.
- **Predictive Maintenance and Reliability submodels**: Provide a standardized interface for exposing the outputs of a robot's predictive maintenance digital twin services to other systems (e.g., an enterprise maintenance management system) without requiring custom point-to-point integration for each pairing of systems.
- **Hierarchical Structures / Bill of Materials submodels**: Relevant for representing a robot's or work cell's component/assembly structure in a standardized way, supporting twin-of-twins composition patterns where individual component-level AAS instances need to be assembled into a system-level representation.
- **Control Component Type/Instance submodels**: Provide standardized structure specifically for describing control components, directly relevant to representing a robot's controller and control architecture within its AAS.

### Common Pitfalls

- **Treating the AAS as a single fixed schema rather than an extensible framework**: The AAS metamodel defines structural rules, while actual submodel content is defined by a growing, independently versioned ecosystem of submodel templates; assuming there is one canonical "the AAS schema" rather than a composable set of submodels misunderstands the framework's design.
- **Omitting semantic IDs and relying on naming conventions alone**: Using only human-readable `idShort` names without properly populated `semanticId` references undermines the core interoperability benefit the AAS is designed to provide, since automated systems cannot reliably recognize semantically equivalent submodels across different naming conventions without them.
- **Confusing submodel template specification versions**: Because submodel templates (like the Generic Frame for Technical Data, which has progressed through multiple versions) are independently versioned and updated over time, integrating against an outdated template version while a counterpart system uses a newer version can silently produce interoperability failures.
- **Assuming AAS implementation guarantees regulatory compliance automatically**: While the AAS provides a structured pathway to requirements such as the EU Digital Product Passport, actual compliance depends on correctly implementing the specific required submodel templates and data points for a given regulatory context, not merely on adopting the AAS framework in general.
- **Underestimating the breadth of the specification series**: The AAS specification is not a single document but a multi-part series (metamodel, API, data specification, package file format, and numerous submodel templates); implementers should consult the specific relevant parts rather than assuming a single document provides complete guidance.

### Related Topics

- Digital twin reference architectures
- Twin-of-twins and system-of-systems modeling
- Predictive maintenance using digital twin services
- Interoperability standards for industrial digital twins (OPC UA, AutomationML)
- ISO 23247 digital twin manufacturing framework
- EU Digital Product Passport and Ecodesign for Sustainable Products (ESPR) regulation
- Model fidelity tradeoffs: physics-based, data-driven, and hybrid twins
- Bill of materials and hierarchical asset structure representation