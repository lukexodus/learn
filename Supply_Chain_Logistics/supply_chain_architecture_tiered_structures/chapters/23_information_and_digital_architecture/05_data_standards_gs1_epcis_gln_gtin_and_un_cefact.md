## Data Standards: GS1, EPCIS, GLN, GTIN, and UN CEFACT


### Definition and Scope

Data standards for identification and traceability provide the common vocabulary and structural rules that allow independent organizations across a multi-tier supply chain to unambiguously identify products, locations, and logistics units, and to exchange event-level traceability data in a mutually interpretable format. GS1 is the dominant global standards body for product and location identification; EPCIS is its associated event-data traceability standard; GLN and GTIN are two of GS1's core identifier types; and UN/CEFACT is a separate, complementary standards body focused on trade facilitation and electronic business document standardization. Together these standards provide the semantic foundation without which the master data management, cross-tier visibility, and integration pattern concepts addressed elsewhere in this domain cannot function reliably across organizational boundaries.

### GS1: Global Standards Organization Overview

GS1 is the global standards organization maintaining a common identification and barcoding language for trade, serving member companies across a large number of countries, with standards underpinning retail, healthcare, and logistics operations globally. GS1 defines a family of identification keys (GS1 ID Keys), data carriers (barcode symbologies and RFID/EPC), and data exchange standards (including EPCIS), forming an integrated system rather than a single isolated standard.

**GS1 Identification Key Family**

GS1 defines twelve distinct identification keys for different object types, of which the most relevant to multi-tier supply chain architecture include:

| GS1 Key | Identifies | Primary Use Context |
| --- | --- | --- |
| GTIN | Trade items (products at any packaging level) | Item master data, as addressed in master data management for suppliers, items, and locations |
| GLN | Parties and physical/functional locations | Location master data, supplier identification |
| SSCC | Logistic units (pallets, cases, shipments) | Shipment tracking, warehouse and transportation execution |
| GRAI/GIAI | Returnable assets and individual assets | Asset tracking, reusable packaging/container tracking relevant to closed-loop supply chains |
| GDTI | Documents | Document-level traceability |
| GSIN/GINC | Shipments and consignments | Cross-tier logistics event tracking |

### GTIN (Global Trade Item Number)

**Definition and Structure**

The GTIN is the unique numeric key identifying a trade item — anything priced, ordered, invoiced, or subject to regulated distribution — from a single retail unit to a wholesale case or shipper. GTINs have structured lengths (for example, 12, 13, or 14 digits) and, together with other GS1 identifiers — GLN for locations, SSCC for logistics units, and application identifiers (AIs) for variable data such as lot, series, and expiration — form the backbone of label content and scan-based processes. [sgsystemsglobal](https://sgsystemsglobal.com/ro/?p=15829)

**Composition**

The core of the system is the GTIN, composed of a GS1 company prefix, an item reference, and a check digit. [sgsystemsglobal](https://sgsystemsglobal.com/ro/?p=15829)

**Application Identifiers (AIs)**

Application identifiers provide a standardized dictionary for variable data, so that when a scanner reads a combination such as GTIN, lot, expiration, and serial number, systems can parse and validate the content consistently according to barcode validation rules. This standardized AI dictionary is what allows GTIN-identified items to carry lot, expiration, and serial-level traceability data relevant to the obsolescence and shelf-life concerns addressed in inventory obsolescence and write-down exposure. [sgsystemsglobal](https://sgsystemsglobal.com/ro/?p=15829)

### GLN (Global Location Number)

**Definition**

The GLN (Global Location Number) identifies legal entities, facilities, and functional locations. GLN extends GS1 identification beyond products to the location master data domain addressed in master data management for suppliers, items, and locations, providing a globally unique identifier for any physical node, legal entity, or functional location within a multi-tier network — a manufacturing plant, a distribution center, a supplier hub, or even a specific dock door or department within a facility. [sgsystemsglobal](https://sgsystemsglobal.com/no/?p=15829)

**Role in Cross-Tier Location Master Data**

Because GLN is a globally administered, non-proprietary numbering scheme, it provides a shared location identifier that multiple independent organizations across a tier boundary can reference consistently, addressing the cross-tier identifier alignment challenge noted in master data management, where the same physical location or entity might otherwise carry inconsistent internal identifiers across different organizations' systems.

### SSCC (Serial Shipping Container Code)

**Definition**

The SSCC (Serial Shipping Container Code) uniquely identifies pallets and cases. SSCC provides unit-level identification for a specific physical logistics unit (a particular pallet or shipping container as a unique instance), distinct from GTIN, which identifies a product type rather than a specific physical instance. [sgsystemsglobal](https://sgsystemsglobal.com/no/?p=15829)

### EPCIS (Electronic Product Code Information Services)

**Definition and Purpose**

EPCIS/CBV is a standard that helps track objects, answering five key questions: what, where, when, why, and how. EPCIS is the GS1 standard specifically addressing event-level traceability — recording discrete supply chain events (an item was received, shipped, transformed, or observed at a specific location and time) in a structured, interoperable format that multiple parties across a multi-tier network can both produce and consume. [edicomgroup](https://edicomgroup.com/it/centro-di-apprendimento/gs1)

**EPCIS 2.0 Capabilities**

Version 2.0 expands its capabilities with support for sensors and IoT, JSON/JSON-LD formats, and REST APIs. This evolution directly connects EPCIS to the integration pattern discussion addressed in integration patterns: EDI, API, iPaaS, and event driven architecture — EPCIS 2.0's native REST API and JSON support allows it to integrate naturally with modern API-based and event-driven integration architectures, rather than being confined to older XML-based exchange formats alone. [edicomgroup](https://edicomgroup.com/it/centro-di-apprendimento/gs1)

**The Five EPCIS Dimensions**

- **What** — the object(s) involved in the event, typically identified via GTIN, SSCC, or serialized instance identifiers
- **Where** — the location, typically identified via GLN
- **When** — the event timestamp
- **Why** — the business context/step (e.g., "shipping," "receiving," "commissioning")
- **How** — the disposition or additional event context (e.g., "in transit," "sold," "damaged")

```mermaid
flowchart LR
    A[Physical Event: Shipment Received] --> B[EPCIS Event Record]
    B --> C["WHAT: GTIN/SSCC identifiers"]
    B --> D["WHERE: GLN of receiving location"]
    B --> E["WHEN: Timestamp"]
    B --> F["WHY: Business step - receiving"]
    B --> G["HOW: Disposition - in stock"]
    B --> H[Published to Trading Partners via API/EPCIS Repository]
```

### Combined Identifier and Event Architecture

The EPCIS traceability standard, together with GTIN, application identifiers, SSCC, and GLN, enables hierarchical, event-based traceability that makes recall simulation and release verification faster and more defensible, with fewer reconciliation steps needed in WMS, MES, and ERP. [sgsystemsglobal](https://sgsystemsglobal.com/fi/?p=15829)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 400" font-family="Arial, sans-serif">
<text x="430" y="28" text-anchor="middle" font-size="17" font-weight="bold">GS1 Identifier and EPCIS Event Architecture (svg_diagram)</text>
<rect x="40" y="70" width="160" height="60" rx="6" fill="#dbe9f4" stroke="#2c6e91" stroke-width="2" />
<text x="120" y="95" text-anchor="middle" font-size="12" font-weight="bold">GTIN</text>
<text x="120" y="112" text-anchor="middle" font-size="10">Product identity</text>
<rect x="230" y="70" width="160" height="60" rx="6" fill="#d9f0dd" stroke="#2c8a4a" stroke-width="2" />
<text x="310" y="95" text-anchor="middle" font-size="12" font-weight="bold">GLN</text>
<text x="310" y="112" text-anchor="middle" font-size="10">Location/party identity</text>
<rect x="420" y="70" width="160" height="60" rx="6" fill="#f4ead9" stroke="#a1731e" stroke-width="2" />
<text x="500" y="95" text-anchor="middle" font-size="12" font-weight="bold">SSCC</text>
<text x="500" y="112" text-anchor="middle" font-size="10">Logistics unit identity</text>
<rect x="610" y="70" width="180" height="60" rx="6" fill="#f4d9df" stroke="#a12c4a" stroke-width="2" />
<text x="700" y="95" text-anchor="middle" font-size="12" font-weight="bold">Application Identifiers</text>
<text x="700" y="112" text-anchor="middle" font-size="10">Lot, serial, expiry</text>
<rect x="230" y="220" width="380" height="90" rx="6" fill="#e6e0f4" stroke="#5b3ea1" stroke-width="2" />
<text x="420" y="255" text-anchor="middle" font-size="13" font-weight="bold">EPCIS Event Record</text>
<text x="420" y="275" text-anchor="middle" font-size="10">What / Where / When / Why / How</text>
<text x="420" y="292" text-anchor="middle" font-size="10">JSON/JSON-LD, REST API (EPCIS 2.0)</text>
<line x1="120" y1="130" x2="330" y2="220" stroke="#333" stroke-width="1.5" marker-end="url(#a8)" />
<line x1="310" y1="130" x2="380" y2="220" stroke="#333" stroke-width="1.5" marker-end="url(#a8)" />
<line x1="500" y1="130" x2="460" y2="220" stroke="#333" stroke-width="1.5" marker-end="url(#a8)" />
<line x1="700" y1="130" x2="520" y2="220" stroke="#333" stroke-width="1.5" marker-end="url(#a8)" />
</svg>

### GDSN (Global Data Synchronisation Network)

GDSN is GS1's network for synchronizing standardized item master attributes between trading partners, providing shared infrastructure for publishing and subscribing to product data rather than requiring fully bespoke bilateral item master reconciliation between every pair of trading partners — directly addressing the cross-tier master data synchronization challenge discussed in master data management for suppliers, items, and locations.

### Data Carriers: Barcodes and RFID/EPC

**Barcode Symbologies**

1D and 2D barcodes (EAN/UPC, ITF-14, GS1-128, GS1 DataBar; GS1 DataMatrix, GS1 QR, GS1 DotCode) serve as data carriers, with 2D symbols able to encode multiple attributes (lot, expiration, serial number) in a single symbol. [edicomgroup](https://edicomgroup.com/it/centro-di-apprendimento/gs1)

**RFID/EPC**

RFID/EPC is used when scan-free reads or real-time inventories are required. RFID-based EPC (Electronic Product Code) tagging extends GTIN-based identification to enable automated, non-line-of-sight reading, particularly relevant for high-velocity warehouse and distribution center operations addressed in the core system landscape's WMS discussion. [edicomgroup](https://edicomgroup.com/it/centro-di-apprendimento/gs1)

### UN/CEFACT (United Nations Centre for Trade Facilitation and Electronic Business)

**Scope and Purpose**

UN/CEFACT is a United Nations body focused on developing international standards for trade facilitation and electronic business, operating in a complementary but distinct space from GS1: while GS1 standards focus primarily on product/location identification and traceability event data, UN/CEFACT standards focus more heavily on standardized electronic business document structures and cross-border trade facilitation semantics, including the customs and regulatory documentation intersecting with the cross-border waste shipment frameworks addressed in the reverse supply chain domain.

**Core UN/CEFACT Contributions**

- Core Component Library (CCL) — a library of standardized data semantics for business documents, intended to provide a common data modeling foundation that multiple document standards (including certain EDI implementations) can draw upon
- Cross-Industry Invoice (CII) and related standardized electronic business document schemas
- Trade facilitation recommendations addressing customs, transport, and regulatory documentation harmonization across international trade

**Relationship to GS1 and EDI Standards**

UN/CEFACT and GS1 standards are not competing alternatives but address different layers of the same overall interoperability problem: GS1 standards (GTIN, GLN, EPCIS) provide the identification and event-level traceability foundation, while UN/CEFACT standards provide document-level and cross-border trade facilitation semantics — both can coexist within the same integration architecture, with EDI transaction sets (as addressed in integration patterns: EDI, API, iPaaS, and event driven architecture) sometimes referencing GS1 identifiers within UN/CEFACT-aligned or ANSI X12/EDIFACT document structures.

### Comparative Framework

| Standard | Governing Body | Primary Function | Relationship to Other Standards |
| --- | --- | --- | --- |
| GTIN | GS1 | Product/trade item identification | Foundational identifier referenced across EPCIS, EDI, master data |
| GLN | GS1 | Location and party identification | Foundational identifier for location master data and EPCIS "where" |
| SSCC | GS1 | Logistics unit identification | Used in shipping/ASN transactions and EPCIS "what" for aggregated units |
| EPCIS | GS1 | Event-level traceability data exchange | Consumes GTIN/GLN/SSCC as identifiers within its event structure |
| GDSN | GS1 | Item master data synchronization network | Synchronizes GTIN-identified product attributes across trading partners |
| UN/CEFACT | UN body | Trade document standardization and facilitation | Complementary to GS1; addresses document/customs semantics rather than identification |

### Application Across Supply Chain Tiers

**Tier 2/Tier 1 Component Identification**

GTIN-based component identification, combined with lot and serial-level application identifiers, provides the traceability foundation supporting the engineering change order and obsolescence management concerns addressed in inventory obsolescence and write-down exposure, since a specific component lot's design revision status can be traced precisely rather than inferred.

**Cross-Tier Location Visibility**

GLN adoption across a multi-tier network provides the shared location identification foundation that the visibility levels addressed in inventory visibility across tiers depend on — particularly for control tower or shared platform visibility architectures aggregating data from multiple independently-operated tier facilities.

**Regulatory and Cross-Border Compliance**

GTIN, GLN, and UN/CEFACT-aligned trade document standards jointly support the documentation and traceability requirements addressed in waste regulation and cross-border waste shipments, where accurate, standardized identification of material, origin location, and destination is a prerequisite for Basel Convention PIC documentation and customs compliance.

### Key Points

- GS1 is the dominant global standards organization for supply chain identification, maintaining a family of identification keys (GTIN for products, GLN for locations/parties, SSCC for logistics units) alongside data carrier standards (barcodes, RFID/EPC) and the EPCIS event-traceability standard.
- GTIN identifies trade items through a structured numeric key (company prefix, item reference, check digit), extended by application identifiers that standardize variable data such as lot, expiration, and serial number.
- GLN provides globally unique location and party identification, directly supporting the location master data domain and enabling consistent cross-tier location identification.
- EPCIS answers the what/where/when/why/how of a supply chain event, with EPCIS 2.0 adding native JSON/JSON-LD and REST API support that aligns it with modern API-based and event-driven integration architectures.
- UN/CEFACT operates as a complementary standards body focused on trade document structure and cross-border trade facilitation, addressing a different layer of interoperability than GS1's identification and event-traceability focus, with both capable of coexisting within the same integration architecture.

**Related Topics**

- Master Data Management for Suppliers, Items, and Locations
- Integration Patterns: EDI, API, iPaaS, and Event Driven Architecture
- Inventory Visibility Across Tiers
- Waste Regulation and Cross Border Waste Shipments
- GS1 Global Data Synchronisation Network (GDSN) Implementation
- RFID/EPC Adoption in Warehouse and Distribution Center Operations