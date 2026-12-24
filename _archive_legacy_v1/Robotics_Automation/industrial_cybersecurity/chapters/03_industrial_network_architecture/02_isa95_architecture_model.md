## ISA-95 Architecture Model

### Overview

ISA-95 (formally ANSI/ISA-95, and internationally standardized as IEC 62264) is an international standard for developing automated interfaces between enterprise business systems and manufacturing control systems. Where the Purdue Model provides a broad, network-oriented hierarchy for the entire industrial enterprise, ISA-95 focuses more specifically and formally on the boundary and data exchange between Level 3 (site operations/manufacturing execution) and Level 4 (business planning/logistics), defining standardized data models, terminology, and functional structures that different vendors' systems can implement consistently.

### The ISA-95 Functional Hierarchy

**Key Points**

- ISA-95 defines a hierarchy of functional levels that maps closely to, and largely informed, the corresponding levels of the Purdue Model:
  - **Level 0 – The actual physical production process**
  - **Level 1 – Sensing and manipulating the production process** (equivalent to Purdue's basic control layer)
  - **Level 2 – Monitoring, supervisory control, and automated control of the production process** (equivalent to Purdue's area supervisory control layer)
  - **Level 3 – Manufacturing Operations Management**, encompassing work flow and recipe control needed to produce the desired end product, including maintaining records and optimizing production
  - **Level 4 – Business Planning and Logistics**, encompassing the business-related activities needed to manage a manufacturing organization, including establishing basic plant production schedules, material use, shipping, and inventory levels
- ISA-95's primary contribution is not the hierarchy itself (which parallels Purdue closely) but the **detailed functional and data models specifically for the Level 3/Level 4 interface**, standardizing what information should flow between manufacturing operations and business systems and in what structured format.

### Manufacturing Execution Systems and the Level 3 Domain

**Key Points**

- **Manufacturing Execution Systems (MES)** are the primary system category occupying ISA-95's Level 3, responsible for functions including production scheduling execution, resource allocation and tracking, work order dispatching, quality management, and production data collection.
- ISA-95 Part 3 specifically defines the **Manufacturing Operations Management (MOM)** model, breaking Level 3 functionality into four operational categories: **production operations**, **maintenance operations**, **quality operations**, and **inventory operations** — each with defined activity models describing how work is scheduled, dispatched, tracked, and analyzed.
- This structured decomposition allows organizations to evaluate and integrate MES products against a consistent functional reference regardless of the specific vendor implementation, reducing the customization burden traditionally required to connect disparate manufacturing and business systems.

### The B2MML Data Exchange Standard

**Key Points**

- **B2MML (Business To Manufacturing Markup Language)** is an XML-based implementation of the ISA-95 data models, developed by the World Batch Forum (now part of MESA International), providing a concrete, machine-readable schema for exchanging the standardized ISA-95 information objects (such as production schedules, production performance, and material definitions) between business and manufacturing systems.
- Common ISA-95/B2MML information objects include **Personnel**, **Equipment**, **Material**, and **Process Segment** definitions, along with transactional objects like **Production Schedule**, **Production Performance**, and **Production Capability**, providing a standardized vocabulary that reduces ambiguity in system-to-system integration projects.
- By providing this standardized schema, B2MML reduces the need for bespoke, point-to-point integration logic between each specific MES and ERP system pairing, instead allowing both sides of an integration to conform to a common, well-documented data structure.

```mermaid
graph TD
    subgraph L4["Level 4 - Business Planning and Logistics"]
        ERP[ERP System]
    end
    subgraph Interface["ISA-95 / B2MML Interface"]
        Schema[Standardized Data Models: Production Schedule, Performance, Material, Personnel]
    end
    subgraph L3["Level 3 - Manufacturing Operations Management"]
        MES[MES: Production, Maintenance, Quality, Inventory Operations]
    end
    ERP <-->|B2MML XML Exchange| Schema
    Schema <--> MES
    MES --> L2[Level 2 - Supervisory Control]
```

### Security Implications of the ISA-95 Interface

**Key Points**

- **A concentrated, well-defined data exchange boundary**: Because ISA-95 formalizes what data should cross the Level 3/Level 4 boundary and in what structure, it provides security architects with a clearer basis for defining allowlisted data flows and detecting anomalous exchanges, compared to an unstructured, ad hoc integration where "whatever the last engineer configured" defines the actual data path.
- **MES as a high-value integration and pivot point**: Because MES systems sit at the natural convergence point between OT-adjacent Level 2/3 systems and IT-adjacent Level 4 systems, and because they often require broad connectivity to both domains to fulfill their functional role, MES platforms warrant security scrutiny comparable to that applied to data historians in the general Purdue Model discussion — including careful placement relative to the industrial DMZ.
- **XML-based integration surface considerations**: As with any XML-processing interface, B2MML-based integrations should be implemented with standard secure XML processing practices (protection against XML external entity attacks, schema validation, input sanitization) since the interface itself represents a parsed-data attack surface analogous to other structured-data exchange formats. [Inference: this is a general secure-development consideration applicable to any XML-based integration rather than an ISA-95-specific vulnerability; no widely documented ISA-95/B2MML-specific exploit pattern is established in public literature as of the available information.]
- **Standardization aiding, not replacing, security architecture**: Adopting ISA-95/B2MML standardizes the data model and format of the Level 3/Level 4 exchange, but does not by itself enforce network segmentation, authentication, or encryption — those controls must still be layered on top of the standardized interface, typically via the same industrial DMZ brokering pattern used more generally at this architectural boundary.

### Relationship Between ISA-95 and Broader ICS Security Frameworks

**Key Points**

- ISA-95 is a **functional and data-integration standard**, distinct in purpose from IEC 62443, which is a **security-specific standard**; the two are complementary rather than overlapping — ISA-95 defines what data should move and how it's structured, while IEC 62443's zone-and-conduit methodology defines how to secure the pathways along which that data moves.
- Security practitioners working in manufacturing environments benefit from understanding ISA-95 primarily because it explains the legitimate business rationale and expected data flow patterns behind Level 3/Level 4 connectivity — knowledge that directly informs what "normal" traffic and data exchange should look like when designing monitoring and anomaly detection for that boundary.

### Conclusion

ISA-95 addresses a specific, often underappreciated piece of the industrial architecture puzzle: the standardized, structured exchange of production and business data across the Level 3/Level 4 boundary that the Purdue Model identifies but does not itself define in operational detail. For security practitioners, understanding ISA-95 and its B2MML implementation provides valuable context for what legitimate MES-to-ERP data flows should look like, supporting more precise anomaly detection and access control design at a boundary that — much like the historian discussed elsewhere in this curriculum — frequently serves as a primary bridge between OT and IT domains.

**Related Topics**

- Manufacturing Execution System (MES) architecture and security hardening
- B2MML schema structure and secure XML processing practices
- Purdue Model Level 3/Level 4 boundary and Industrial DMZ integration
- IEC 62443 zone-and-conduit methodology as a complementary security framework
- Production scheduling and quality management data flow security
- MOM (Manufacturing Operations Management) functional model in depth