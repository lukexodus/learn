## Serialization and Track and Trace Requirements

### Overview

Serialization assigns a unique identifier to each individual saleable unit of a pharmaceutical product — typically at the smallest package level — enabling that unit to be tracked as it moves through the supply chain. Track and trace extends this by recording custody transfers at each supply chain node, creating a verifiable chain of ownership from manufacturer to dispensing point. These systems exist primarily to combat counterfeit and diverted product and to enable rapid, targeted recalls.

### Core Data Elements

**Key Points**

- **GTIN (Global Trade Item Number)**: identifies the specific product, including strength, dosage form, and package configuration
- **Serial Number**: unique per individual package instance, randomized rather than sequential in most modern schemes to prevent counterfeiters from predicting valid numbers
- **Lot/Batch Number**: links the unit to its manufacturing batch record for traceability and recall purposes
- **Expiration Date**: encoded to support both compliance and automated inventory management

These four elements together are commonly referred to as the minimum serialization dataset, typically encoded in a 2D Data Matrix barcode on the package.

### Encoding Structure

```mermaid
flowchart TD
    A[2D Data Matrix
Barcode - svg_diagram] --> B[GTIN]
    A --> C[Serial Number]
    A --> D[Lot Number]
    A --> E[Expiration Date]
    B --> F[Scan at Any
Supply Chain Node]
    C --> F
    D --> F
    E --> F
    F --> G[Query Central or
Distributed Repository]
    G --> H[Verify Authenticity
and Custody History]
```

### Major Regulatory Frameworks

| Framework | Jurisdiction | Core Requirement | Serialization Level |
| --- | --- | --- | --- |
| DSCSA (Drug Supply Chain Security Act) | United States | Unit-level traceability, interoperable electronic tracing by trading partners | Unit of sale |
| EU FMD (Falsified Medicines Directive) | European Union | Unique identifier verification at dispensing, tamper-evident features | Unit of sale, verified at point of dispense |
| Health Canada / other national schemes | Various | Vary by jurisdiction; some mandate serialization, others require it only for specific product classes | Varies |

[Unverified] Specific compliance deadlines and enforcement discretion periods for DSCSA provisions have shifted over the life of the statute, so current enforcement status should be confirmed against FDA's latest guidance rather than assumed from the original statutory timeline.

### DSCSA Structural Model (U.S.)

The U.S. approach is built around **interoperable, electronic, unit-level traceability** across trading partners, moving from lot-level (early implementation phase) to unit-level exchange of transaction data.

```mermaid
flowchart LR
    MFR[Manufacturer] -->|Transaction History,
Transaction Information,
Transaction Statement| WHOLESALER[Wholesale
Distributor]
    WHOLESALER -->|T3 Data| DISPENSER[Dispenser /
Pharmacy]
    MFR -.->|Verification Request| REPO[EPCIS-based
Data Exchange]
    WHOLESALER -.->|Verification Request| REPO
    DISPENSER -.->|Verification Request| REPO
```

**Key Points**

- "T3" data (Transaction History, Transaction Information, Transaction Statement) must accompany product as it changes ownership.
- EPCIS (Electronic Product Code Information Services), a GS1 standard, is the predominant data exchange format used to communicate serialized event data between trading partners.
- Verification obligations require trading partners to be able to confirm a product's unique identifier against the data received from the manufacturer or repackager, supporting detection of suspect or illegitimate product.

### EU FMD Structural Model

The EU model centers on a **decommissioning-at-dispense** architecture using a centralized-but-distributed repository system.

```mermaid
flowchart TD
    MFR[Manufacturer] -->|Uploads Serial Numbers
at Point of Release| EUHUB[EU Hub]
    EUHUB --> NMVS1[National Medicines
Verification System - Country A]
    EUHUB --> NMVS2[National Medicines
Verification System - Country B]
    WHOLESALER[Wholesaler] -.->|Optional Verification| NMVS1
    PHARMACY[Pharmacy] -->|Scan and Decommission
at Dispensing| NMVS1
```

Unlike the U.S. model's emphasis on chain-of-custody transaction records, the EU model emphasizes a single verification-and-decommissioning event: once a pack is scanned and decommissioned at the point of dispensing (or earlier, if removed from the supply chain for another reason), its unique identifier is marked as used and cannot be dispensed again.

### Aggregation and Hierarchical Packaging

Serialization typically extends beyond the smallest saleable unit to encompass packaging hierarchy, enabling efficient scanning at higher levels without unpacking.

```mermaid
flowchart TD
    ITEM[Individual Unit
e.g. Vial or Bottle] --> BUNDLE[Bundle/Inner Pack]
    BUNDLE --> CASE[Case]
    CASE --> PALLET[Pallet]
```

**Example**

A distribution center receiving a pallet does not need to scan each individual unit serial number if aggregation data links the pallet's identifier to the case identifiers within it, and each case's identifier to the individual unit identifiers within it — scanning the pallet identifier alone allows the system to infer and verify all units nested beneath it, provided the aggregation hierarchy was correctly recorded at the point of packing.

### Supply Chain Integration Points

| Node | Typical Serialization Activity |
| --- | --- |
| Manufacturing/Packaging Line | Print-and-verify unique identifier application; line-level data capture and aggregation |
| Contract Packager | Must integrate with sponsor's serialization data repository, often via CDMO-provided or third-party Level 3/4 serialization systems |
| Wholesale Distributor | Verification of received product identifiers; transaction data exchange |
| Repackager | Decommissioning of original identifier, application of new identifier tied back to original |
| Dispenser/Pharmacy | Point-of-dispense verification and/or decommissioning, depending on jurisdiction |

### System Architecture Levels (Common Industry Model)

Serialization implementations are frequently described using a four-level architecture:

1. **Level 1**: Enterprise-level serialization management system (master data, business rules, regulatory reporting)
2. **Level 2**: Site/line management system coordinating multiple lines within a facility
3. **Level 3**: Line controller managing individual packaging line equipment (printers, vision systems, rejection mechanisms)
4. **Level 4**: Individual equipment control (the printer or camera itself)

[Inference] This layered model is widely used across serialization technology vendors, though exact terminology and level boundaries can vary somewhat between vendor implementations.

### Common Structural Pitfalls

- Treating serialization as a packaging-line IT project in isolation rather than an end-to-end data architecture spanning manufacturing, CDMO partners, distributors, and dispensers
- Underestimating aggregation data integrity requirements — a broken parent-child link in the packaging hierarchy can force downstream partners to disaggregate and rescan, eliminating the efficiency benefit
- Assuming a single global serialization approach satisfies all markets, when jurisdictional differences (unit-level chain-of-custody vs. decommission-at-dispense models) require materially different data exchange and repository architecture
- Insufficient contractual clarity with CDMOs and contract packagers regarding who owns and transmits serialization data to the sponsor's system of record

**Related Topics**

- GS1 standards (GTIN, SSCC, EPCIS) underlying most serialization implementations
- DSCSA interoperability requirements and Verification Router Service (VRS) architecture
- EU FMD National Medicines Verification System (NMVS) technical implementation
- Contract packager serialization data integration models
- Anti-counterfeiting technologies beyond serialization (tamper-evident packaging, forensic markers)
- Recall management workflows leveraging serialized traceability data